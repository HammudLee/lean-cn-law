import CnLaw.Kernel.Basic
import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.LegalModel.Builders
import CnLaw.Kernel.Organization

/-!
# 《网络数据安全管理条例》第六十三至六十四条：核心数据特别规则与施行日期

《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，
已入库 `network_data_security_regulation`）第六十三至六十四条。核心数据处理按国家有关规定执行；
施行日期以 YYYYMMDD 整数边界判断。
-/

namespace CnLaw.Semantics.NetworkData.CoreDataAndCommencement
open CnLaw CnLaw.Organization

@[legal_source] def art63Source : LawSource.SourceText where
  provision := ⟨.registered "network_data_security_regulation", "2024-09-24", ArticleId.ordinary 63, "1"⟩
  quotation := "第六十三条　开展核心数据的网络数据处理活动，按照国家有关规定执行。"

@[legal_source] def art64Source : LawSource.SourceText where
  provision := ⟨.registered "network_data_security_regulation", "2024-09-24", ArticleId.ordinary 64, "1"⟩
  quotation := "第六十四条　本条例自2025年1月1日起施行。"

@[legal_model] structure CoreDataActivityFacts where
  conductsCoreDataActivity : FactStatus
  compliesNationalRules : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art63Compliance : LegalModel (CoreDataActivityFacts → FactStatus) :=
  ⟨{ source := art63Source
     methods := [.literal, .systematic]
     conclusion := "开展核心数据的网络数据处理活动的，按照国家有关规定执行。"
     scopeNote := "只核是否开展核心数据处理活动及是否按国家有关规定执行；核心数据认定与具体国家规定由外部依据核定。"
     externalFacts := ["是否开展核心数据的网络数据处理活动，是否按照国家有关规定执行。"] },
   fun f =>
     f.conductsCoreDataActivity.not.or f.compliesNationalRules⟩

theorem art63_exact (f : CoreDataActivityFacts) :
    art63Compliance.expected f =
      f.conductsCoreDataActivity.not.or f.compliesNationalRules := rfl

theorem art63_established_iff (f : CoreDataActivityFacts) :
    art63Compliance.expected f = .established ↔
      f.conductsCoreDataActivity = .negated ∨ f.compliesNationalRules = .established := by
  rw [art63_exact]
  simp only [FactStatus.or_eq_established_iff, FactStatus.not_eq_established_iff]

theorem art63_negated_iff (f : CoreDataActivityFacts) :
    art63Compliance.expected f = .negated ↔
      f.conductsCoreDataActivity = .established ∧ f.compliesNationalRules = .negated := by
  rw [art63_exact]
  simp only [FactStatus.or_eq_negated_iff, FactStatus.not_eq_negated_iff]

theorem art63_edges :
    art63Compliance.expected ⟨.negated, .negated⟩ = .established ∧
    art63Compliance.expected ⟨.established, .established⟩ = .established ∧
    art63Compliance.expected ⟨.established, .negated⟩ = .negated ∧
    art63Compliance.expected ⟨.established, .undetermined⟩ = .undetermined := by
  decide

@[legal_model] def regulationEffectiveDate : Nat := 20250101

@[legal_model] def regulationInForceOn (ymd : Nat) : Bool :=
  decide (regulationEffectiveDate ≤ ymd)

@[legal_model] def art64Commencement : LegalModel (Nat → Bool) :=
  ⟨{ source := art64Source
     methods := [.literal]
     conclusion := "本条例自 2025 年 1 月 1 日起施行；之前未施行，当日及之后已施行。"
     scopeNote := "只核整条例施行日期边界，不涉及个案溯及力或特别过渡条款。"
     externalFacts := ["待核公历日期（YYYYMMDD 整数）。"] },
   regulationInForceOn⟩

theorem art64_in_force_iff (ymd : Nat) :
    art64Commencement.expected ymd = true ↔ 20250101 ≤ ymd := by
  unfold art64Commencement regulationInForceOn regulationEffectiveDate
  exact decide_eq_true_iff

theorem art64_cliff_concrete :
    art64Commencement.expected 20241231 = false ∧
    art64Commencement.expected 20250101 = true := by
  decide

@[legal_model, legal_non_action] inductive CoreDataCommencementNormClause where
  | art63CoreDataRule
  | art64Commencement
  deriving DecidableEq, Repr

@[legal_model] def art63Clause : LegalModel (List CoreDataCommencementNormClause) :=
  art63Compliance.withExpected [.art63CoreDataRule]
    "第63条：开展核心数据处理活动按国家有关规定执行。"
    "对照第63条原文投影；实体判断见 art63Compliance。"

@[legal_model] def art64Clause : LegalModel (List CoreDataCommencementNormClause) :=
  art64Commencement.withExpected [.art64Commencement]
    "第64条：本条例自2025年1月1日起施行。"
    "对照第64条原文投影；日期边界见 art64Commencement。"

@[legal_model] def art63ClauseMapping : LegalModel.EnumerationMapping art63Clause :=
  art63Clause.mapSingleExplicit "开展核心数据的网络数据处理活动，按照国家有关规定执行。" [.art63CoreDataRule]

@[norm_projection] def art63Projection : LegalModel.EnumerationProjection art63Clause :=
  { relation := .duty
    actor := "开展核心数据网络数据处理活动的处理者"
    decode := fun text =>
      if text == "按照国家有关规定执行" then some [.art63CoreDataRule] else none }

@[legal_model] def art64ClauseMapping : LegalModel.EnumerationMapping art64Clause :=
  art64Clause.mapSingleExplicit "本条例自2025年1月1日起施行。" [.art64Commencement]

@[norm_projection] def art64Projection : LegalModel.EnumerationProjection art64Clause :=
  { relation := .effect
    actor := "本条例"
    decode := fun text =>
      if text == "本条例自2025年1月1日起施行" then some [.art64Commencement] else none }

end CnLaw.Semantics.NetworkData.CoreDataAndCommencement
