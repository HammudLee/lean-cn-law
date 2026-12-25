import CnLaw.Kernel.Basic
import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.LegalModel.Builders
import CnLaw.Kernel.Organization

/-!
# 《网络数据安全管理条例》第十五条：银行业金融机构与非银行支付机构客户尽职调查

《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，
已入库 `network_data_security_regulation`）第十五条。只核开户、支付结算及业务关系存续期间，
建立客户尽职调查制度、识别受益所有人、采取风险管理措施三项义务；具体尽调标准由外部依据核定。
-/

namespace CnLaw.Semantics.NetworkData.CustomerDueDiligence
open CnLaw CnLaw.Organization

@[legal_source] def art15Source : LawSource.SourceText where
  provision := ⟨.registered "network_data_security_regulation", "2024-09-24", ArticleId.ordinary 15, "1"⟩
  quotation := "第十五条　银行业金融机构、非银行支付机构为客户开立银行账户、支付账户及提供支付结算服务，和与客户业务关系存续期间，应当建立客户尽职调查制度，依法识别受益所有人，采取相应风险管理措施，防范银行账户、支付账户等被用于电信网络诈骗活动。"

@[legal_model] structure CustomerDueDiligenceFacts where
  isBankOrPaymentInstitution : FactStatus
  serviceOrRelationshipActive : FactStatus
  establishesDueDiligenceSystem : FactStatus
  identifiesBeneficialOwners : FactStatus
  takesRiskManagementMeasures : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art15Trigger (f : CustomerDueDiligenceFacts) : FactStatus :=
  f.isBankOrPaymentInstitution.and f.serviceOrRelationshipActive

@[legal_model] def art15Compliance : LegalModel (CustomerDueDiligenceFacts → FactStatus) :=
  ⟨{ source := art15Source
     methods := [.literal, .systematic]
     conclusion := "银行业金融机构、非银行支付机构在开户、提供支付结算服务及业务关系存续期间，应建立客户尽职调查制度、依法识别受益所有人并采取相应风险管理措施。"
     scopeNote := "只核机构身份、服务/关系触发与三项义务；具体尽调程序、受益所有人识别标准与风险管理充分性由外部依据核定。"
     externalFacts := ["是否为银行业金融机构或非银行支付机构，是否开户提供支付结算或业务关系存续，是否建立尽调制度，是否识别受益所有人，是否采取风险管理措施。"] },
   fun f =>
     (art15Trigger f).not.or
       (f.establishesDueDiligenceSystem.and
         (f.identifiesBeneficialOwners.and f.takesRiskManagementMeasures))⟩

theorem art15Trigger_exact (f : CustomerDueDiligenceFacts) :
    art15Trigger f = f.isBankOrPaymentInstitution.and f.serviceOrRelationshipActive := rfl

theorem art15_exact (f : CustomerDueDiligenceFacts) :
    art15Compliance.expected f =
      (art15Trigger f).not.or
        (f.establishesDueDiligenceSystem.and
          (f.identifiesBeneficialOwners.and f.takesRiskManagementMeasures)) := rfl

theorem art15_established_iff (f : CustomerDueDiligenceFacts) :
    art15Compliance.expected f = .established ↔
      (f.isBankOrPaymentInstitution = .negated ∨ f.serviceOrRelationshipActive = .negated) ∨
      (f.establishesDueDiligenceSystem = .established ∧
       f.identifiesBeneficialOwners = .established ∧
       f.takesRiskManagementMeasures = .established) := by
  rw [art15_exact, art15Trigger_exact]
  simp only [FactStatus.or_eq_established_iff, FactStatus.not_eq_established_iff,
    FactStatus.and_eq_negated_iff, FactStatus.and_eq_established_iff, and_assoc, or_assoc]

theorem art15_negated_iff (f : CustomerDueDiligenceFacts) :
    art15Compliance.expected f = .negated ↔
      (f.isBankOrPaymentInstitution = .established ∧ f.serviceOrRelationshipActive = .established) ∧
      (f.establishesDueDiligenceSystem = .negated ∨
       f.identifiesBeneficialOwners = .negated ∨
       f.takesRiskManagementMeasures = .negated) := by
  rw [art15_exact, art15Trigger_exact]
  simp only [FactStatus.or_eq_negated_iff, FactStatus.not_eq_negated_iff,
    FactStatus.and_eq_established_iff, FactStatus.and_eq_negated_iff, or_assoc]

theorem art15_edges :
    art15Compliance.expected ⟨.negated, .established, .negated, .negated, .negated⟩ = .established ∧
    art15Compliance.expected ⟨.established, .negated, .negated, .negated, .negated⟩ = .established ∧
    art15Compliance.expected ⟨.established, .established, .established, .established, .established⟩ = .established ∧
    art15Compliance.expected ⟨.established, .established, .established, .negated, .established⟩ = .negated ∧
    art15Compliance.expected ⟨.established, .established, .undetermined, .established, .established⟩ = .undetermined := by
  decide

@[legal_model, legal_non_action] inductive CustomerDueDiligenceNormClause where
  | art15CustomerDueDiligence
  deriving DecidableEq, Repr

@[legal_model] def art15Clause : LegalModel (List CustomerDueDiligenceNormClause) :=
  art15Compliance.withExpected [.art15CustomerDueDiligence]
    "第15条：银行及非银行支付机构在开户、支付结算及业务关系存续期间履行三项客户尽调义务。"
    "对照第15条原文投影；实体判断见 art15Compliance。"

@[legal_model] def art15ClauseMapping : LegalModel.EnumerationMapping art15Clause :=
  art15Clause.mapSingleExplicit "银行业金融机构、非银行支付机构为客户开立银行账户、支付账户及提供支付结算服务，和与客户业务关系存续期间，应当建立客户尽职调查制度，依法识别受益所有人，采取相应风险管理措施，防范银行账户、支付账户等被用于电信网络诈骗活动。" [.art15CustomerDueDiligence]

@[norm_projection] def art15Projection : LegalModel.EnumerationProjection art15Clause :=
  { relation := .duty
    actor := "银行业金融机构、非银行支付机构"
    decode := fun text =>
      if text == "应当建立客户尽职调查制度，依法识别受益所有人，采取相应风险管理措施，防范银行账户、支付账户等被用于电信网络诈骗活动" then
        some [.art15CustomerDueDiligence]
      else none }

end CnLaw.Semantics.NetworkData.CustomerDueDiligence
