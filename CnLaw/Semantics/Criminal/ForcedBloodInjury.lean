import CnLaw.Kernel.Basic
import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.LegalModel.Builders
import CnLaw.Kernel.Organization

/-!
# 刑法第333条第2款 × 第234条：强迫卖血致轻伤字面法定刑倒挂

草稿：下一刑法候选项目，待交互轮查重、编译并推送 PR。
法源（《中华人民共和国刑法》2020 修正，`cn_08_001`）：
- 第333条第1款后段：以暴力、威胁方法强迫他人出卖血液的，处五年以上十年以下有期徒刑，并处罚金。
- 第333条第2款：有前款行为，对他人造成伤害的，依照本法第二百三十四条的规定定罪处罚。
- 第234条第1款：故意伤害他人身体的，处三年以下有期徒刑、拘役或者管制。
-/

namespace CnLaw.Semantics.Criminal.ForcedBloodInjury
open CnLaw CnLaw.Organization

@[legal_source] def art333p1Source : LawSource.SourceText where
  provision := ⟨.registered "cn_08_001", "2023-12-29", ArticleId.ordinary 333, "1"⟩
  quotation := "以暴力、威胁方法强迫他人出卖血液的，处五年以上十年以下有期徒刑，并处罚金。"

@[legal_source] def art333p2Source : LawSource.SourceText where
  provision := ⟨.registered "cn_08_001", "2023-12-29", ArticleId.ordinary 333, "2"⟩
  quotation := "有前款行为，对他人造成伤害的，依照本法第二百三十四条的规定定罪处罚。"

@[legal_source] def art234p1Source : LawSource.SourceText where
  provision := ⟨.registered "cn_08_001", "2023-12-29", ArticleId.ordinary 234, "1"⟩
  quotation := "故意伤害他人身体的，处三年以下有期徒刑、拘役或者管制。"

@[legal_auxiliary "强迫卖血结果分级，仅用于比较字面法定刑区间"]
inductive ForcedBloodOutcome where
  | noInjury
  | minorInjury
  | seriousInjury
  deriving DecidableEq, Repr

/-- 字面定罪下法定刑月数区间：未致伤适用第333条第1款；轻伤转致第234条第1款；重伤转致第234条第2款前段（3–10年）。 -/
@[legal_model] def literalMonthsRange : LegalModel (ForcedBloodOutcome → Nat × Nat) :=
  ⟨{ source := art333p1Source
     methods := [.literal, .systematic]
     supporting :=
       [⟨art333p2Source, .relatedProvision, "第333条第2款对造成伤害整体转致第234条。"⟩,
        ⟨art234p1Source, .relatedProvision, "第234条第1款轻伤法定刑最高三年。"⟩]
     conclusion := "未致伤强迫卖血为五年以上十年以下；造成轻伤按第333条第2款字面转致第234条第1款，最高三年；两者在轻伤处形成倒挂。"
     scopeNote := "只做字面法定刑区间比较；不决定解释论上是否限制转致或从一重处断。"
     externalFacts := ["是否造成伤害及伤害等级。"] },
   fun outcome =>
     match outcome with
     | .noInjury => (60, 120)
     | .minorInjury => (0, 36)
     | .seriousInjury => (36, 120)⟩

theorem art333_exact (o : ForcedBloodOutcome) :
    literalMonthsRange.expected o =
      (match o with
      | .noInjury => (60, 120)
      | .minorInjury => (0, 36)
      | .seriousInjury => (36, 120)) := rfl

theorem art333_minor_injury_ceiling_below_no_injury_floor :
    (literalMonthsRange.expected .minorInjury).2 <
      (literalMonthsRange.expected .noInjury).1 := by
  decide


@[legal_model, legal_non_action] inductive ForcedBloodNormClause where
  | art333p1ForcedBlood
  deriving DecidableEq, Repr

@[legal_model] def art333p1Clause : LegalModel (List ForcedBloodNormClause) :=
  literalMonthsRange.withExpected [.art333p1ForcedBlood]
    "第333条第1款：以暴力威胁强迫他人出卖血液的法定刑为五年以上十年以下。"
    "对照第333条第1款原文投影；区间比较见 literalMonthsRange。"

@[legal_model] def art333p1ClauseMapping : LegalModel.EnumerationMapping art333p1Clause :=
  art333p1Clause.mapSingleExplicit "以暴力、威胁方法强迫他人出卖血液的，处五年以上十年以下有期徒刑，并处罚金。" [.art333p1ForcedBlood]

@[norm_projection] def art333p1Projection : LegalModel.EnumerationProjection art333p1Clause :=
  { relation := .penalty
    actor := "强迫他人出卖血液者"
    decode := fun text =>
      if text == "以暴力、威胁方法强迫他人出卖血液的，处五年以上十年以下有期徒刑，并处罚金" then some [.art333p1ForcedBlood] else none }

end CnLaw.Semantics.Criminal.ForcedBloodInjury
