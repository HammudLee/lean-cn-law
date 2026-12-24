import CnLaw.Kernel.Basic
import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.LegalModel.Builders
import CnLaw.Kernel.Organization

/-!
# 刑法第37条之一 × 第76条：职业禁止缓刑考验期满起算点

草稿：待交互轮编译、补文档与推送 PR。
法源原文（《中华人民共和国刑法》2020 修正，`cn_08_001`）：
- 第三十七条之一第一款：因利用职业便利实施犯罪，或者实施违背职业要求的特定义务的犯罪被判处刑罚的，人民法院可以根据犯罪情况和预防再犯罪的需要，禁止其自刑罚执行完毕之日或者假释之日起从事相关职业，期限为三年至五年。
- 第七十六条：对宣告缓刑的犯罪分子，在缓刑考验期限内，依法实行社区矫正，如果没有本法第七十七条规定的情形，缓刑考验期满，原判的刑罚就不再执行，并公开予以宣告。
-/

namespace CnLaw.Semantics.Criminal.Sentencing.OccupationalBan
open CnLaw CnLaw.Organization

@[legal_source] def art37_1Source : LawSource.SourceText where
  provision := ⟨.registered "cn_08_001", "2023-12-29", ArticleId.inserted 37 1, "1"⟩
  quotation := "因利用职业便利实施犯罪，或者实施违背职业要求的特定义务的犯罪被判处刑罚的，人民法院可以根据犯罪情况和预防再犯罪的需要，禁止其自刑罚执行完毕之日或者假释之日起从事相关职业，期限为三年至五年。"

@[legal_source] def art76Source : LawSource.SourceText where
  provision := ⟨.registered "cn_08_001", "2023-12-29", ArticleId.ordinary 76, "1"⟩
  quotation := "对宣告缓刑的犯罪分子，在缓刑考验期限内，依法实行社区矫正，如果没有本法第七十七条规定的情形，缓刑考验期满，原判的刑罚就不再执行，并公开予以宣告。"

@[legal_auxiliary "刑罚执行终止形态分类，仅用于比较第37条之一起算事实与第76条缓刑考验期满效果"]
inductive PenalExecutionEnd where
  | prisonTermServed
  | paroleGranted
  | probationPeriodCompleted
  deriving DecidableEq, Repr

/-- 第37条之一字面起算点：仅刑罚执行完毕、假释；缓刑考验期满无起算点。 -/
@[legal_model] def occupationalBanStartModel : LegalModel (PenalExecutionEnd → Nat → Option Nat) :=
  ⟨{ source := art37_1Source
     methods := [.literal, .systematic]
     supporting := [⟨art76Source, .relatedProvision, "第76条规定缓刑考验期满原判刑罚不再执行。"⟩]
     conclusion := "第37条之一字面起算点仅列刑罚执行完毕之日与假释之日；第76条缓刑考验期满后原判刑罚不再执行，因而不落入该两条字面起算点。"
     scopeNote := "只比较第37条之一字面起算点与第76条缓刑考验期满效果；缓刑期间违反禁止令等另依第77条处理。"
     externalFacts := ["宣告的是刑罚执行完毕、假释还是缓刑考验期满，以及相应日期。"] },
   fun kind endDay =>
     match kind with
     | .prisonTermServed => some endDay
     | .paroleGranted => some endDay
     | .probationPeriodCompleted => none⟩

/-- 职业禁止期限三年至五年（含本数）。 -/
@[legal_model] def occupationalBanTermModel : LegalModel (Nat → Bool) :=
  ⟨{ source := art37_1Source
     methods := [.literal]
     conclusion := "职业禁止期限为三年至五年，含本数。"
     scopeNote := "只核期限年数区间；起算日与个案必要性另核。"
     externalFacts := ["法院宣告的职业禁止期限年数。"] },
   fun years => decide (3 ≤ years ∧ years ≤ 5)⟩

theorem occupationalBanStart_exact (kind : PenalExecutionEnd) (endDay : Nat) :
    occupationalBanStartModel.expected kind endDay =
      match kind with
      | .prisonTermServed => some endDay
      | .paroleGranted => some endDay
      | .probationPeriodCompleted => none := rfl

theorem occupationalBanTerm_exact (years : Nat) :
    occupationalBanTermModel.expected years = decide (3 ≤ years ∧ years ≤ 5) := rfl

/-- 第37条之一字面起算点缺失反例与合法期限边界。 -/
theorem art37_1_probation_start_missing (day : Nat) :
    occupationalBanStartModel.expected .probationPeriodCompleted day = none ∧
    occupationalBanStartModel.expected .prisonTermServed day = some day ∧
    occupationalBanStartModel.expected .paroleGranted day = some day := by
  exact ⟨rfl, rfl, rfl⟩

theorem art37_1_term_range_iff (years : Nat) :
    occupationalBanTermModel.expected years = true ↔ 3 ≤ years ∧ years ≤ 5 := by
  simp [occupationalBanTermModel]


@[legal_model, legal_non_action] inductive OccupationalBanNormClause where
  | art37_1ProbationStart
  deriving DecidableEq, Repr

@[legal_model] def art37_1Clause : LegalModel (List OccupationalBanNormClause) :=
  occupationalBanStartModel.withExpected [.art37_1ProbationStart]
    "第37条之一：职业禁止自刑罚执行完毕或者假释之日起算，缓刑考验期满字面未列起算点。"
    "对照第37条之一原文投影；起算效果判断见 occupationalBanStartModel。"

@[legal_model] def art37_1ClauseMapping : LegalModel.EnumerationMapping art37_1Clause :=
  art37_1Clause.mapSingleExplicit "因利用职业便利实施犯罪，或者实施违背职业要求的特定义务的犯罪被判处刑罚的，人民法院可以根据犯罪情况和预防再犯罪的需要，禁止其自刑罚执行完毕之日或者假释之日起从事相关职业，期限为三年至五年。" [.art37_1ProbationStart]

@[norm_projection] def art37_1Projection : LegalModel.EnumerationProjection art37_1Clause :=
  { relation := .duty
    actor := "人民法院"
    decode := fun text =>
      if text == "禁止其自刑罚执行完毕之日或者假释之日起从事相关职业" then some [.art37_1ProbationStart] else none }

end CnLaw.Semantics.Criminal.Sentencing.OccupationalBan
