import CnLaw.Kernel.Basic
import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.LegalModel.Builders
import CnLaw.Kernel.Organization

/-!
# 《网络数据安全管理条例》第二十三条：个人行使个人信息权利请求的受理与便捷途径

《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，
已入库 `network_data_security_regulation`）第二十三条。只核个人请求查阅、复制、更正、补充、
删除、限制处理、注销账号、撤回同意时处理者的受理、便捷途径与不得不合理限制义务。
-/

namespace CnLaw.Semantics.NetworkData.PersonalInfoRights
open CnLaw CnLaw.Organization

@[legal_source] def art23Source : LawSource.SourceText where
  provision := ⟨.registered "network_data_security_regulation", "2024-09-24", ArticleId.ordinary 23, "1"⟩
  quotation := "第二十三条　个人请求查阅、复制、更正、补充、删除、限制处理其个人信息，或者个人注销账号、撤回同意的，网络数据处理者应当及时受理，并提供便捷的支持个人行使权利的方法和途径，不得设置不合理条件限制个人的合理请求。"

@[legal_model] structure PersonalInfoRightsFacts where
  individualExercisesRights : FactStatus
  timelyAcceptsRequest : FactStatus
  providesConvenientMethods : FactStatus
  setsUnreasonableConditions : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art23Compliance : LegalModel (PersonalInfoRightsFacts → FactStatus) :=
  ⟨{ source := art23Source
     methods := [.literal]
     conclusion := "个人请求查阅、复制、更正、补充、删除、限制处理其个人信息，或者注销账号、撤回同意的，网络数据处理者应及时受理、提供便捷方法途径，不得设置不合理条件限制合理请求。"
     scopeNote := "只核个人行使权利请求、及时受理、便捷方法途径与不得不合理限制；请求真实性、合理限制认定与具体受理期限由外部事实核定。"
     externalFacts := ["个人是否提出查阅复制更正补充删除限制处理或注销撤回同意请求，是否及时受理，是否提供便捷方法途径，是否设置不合理条件。"] },
   fun f =>
     f.individualExercisesRights.not.or
       (f.timelyAcceptsRequest.and
         (f.providesConvenientMethods.and f.setsUnreasonableConditions.not))⟩

theorem art23_exact (f : PersonalInfoRightsFacts) :
    art23Compliance.expected f =
      f.individualExercisesRights.not.or
        (f.timelyAcceptsRequest.and
          (f.providesConvenientMethods.and f.setsUnreasonableConditions.not)) := rfl

theorem art23_established_iff (f : PersonalInfoRightsFacts) :
    art23Compliance.expected f = .established ↔
      f.individualExercisesRights = .negated ∨
      (f.timelyAcceptsRequest = .established ∧
       f.providesConvenientMethods = .established ∧
       f.setsUnreasonableConditions = .negated) := by
  rw [art23_exact]
  simp only [FactStatus.or_eq_established_iff, FactStatus.not_eq_established_iff,
    FactStatus.and_eq_established_iff, FactStatus.not_eq_established_iff, and_assoc]

theorem art23_negated_iff (f : PersonalInfoRightsFacts) :
    art23Compliance.expected f = .negated ↔
      f.individualExercisesRights = .established ∧
      (f.timelyAcceptsRequest = .negated ∨
       f.providesConvenientMethods = .negated ∨
       f.setsUnreasonableConditions = .established) := by
  rw [art23_exact]
  simp only [FactStatus.or_eq_negated_iff, FactStatus.not_eq_negated_iff,
    FactStatus.and_eq_negated_iff, FactStatus.not_eq_negated_iff, and_assoc]

theorem art23_edges :
    art23Compliance.expected ⟨.negated, .negated, .negated, .established⟩ = .established ∧
    art23Compliance.expected ⟨.established, .established, .established, .negated⟩ = .established ∧
    art23Compliance.expected ⟨.established, .established, .negated, .negated⟩ = .negated ∧
    art23Compliance.expected ⟨.established, .established, .established, .established⟩ = .negated ∧
    art23Compliance.expected ⟨.established, .undetermined, .established, .negated⟩ = .undetermined := by
  decide

@[legal_model, legal_non_action] inductive PersonalInfoRightsNormClause where
  | art23RightsRequestHandling
  deriving DecidableEq, Repr

@[legal_model] def art23Clause : LegalModel (List PersonalInfoRightsNormClause) :=
  art23Compliance.withExpected [.art23RightsRequestHandling]
    "第23条：个人行使个人信息权利请求时，处理者应及时受理、提供便捷途径且不得不合理限制。"
    "对照第23条原文投影；实体判断见 art23Compliance。"

@[legal_model] def art23ClauseMapping : LegalModel.EnumerationMapping art23Clause :=
  art23Clause.mapSingleExplicit "个人请求查阅、复制、更正、补充、删除、限制处理其个人信息，或者个人注销账号、撤回同意的，网络数据处理者应当及时受理，并提供便捷的支持个人行使权利的方法和途径，不得设置不合理条件限制个人的合理请求。" [.art23RightsRequestHandling]

@[norm_projection] def art23Projection : LegalModel.EnumerationProjection art23Clause :=
  { relation := .duty
    actor := "网络数据处理者"
    decode := fun text =>
      if text == "应当及时受理，并提供便捷的支持个人行使权利的方法和途径，不得设置不合理条件限制个人的合理请求" then some [.art23RightsRequestHandling] else none }

end CnLaw.Semantics.NetworkData.PersonalInfoRights
