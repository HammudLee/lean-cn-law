import CnLaw.Kernel.Basic
import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.LegalModel.Builders
import CnLaw.Kernel.Organization

/-!
# 《网络数据安全管理条例》第四十条：网络平台第三方产品服务与预装应用设备义务

《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，
已入库 `network_data_security_regulation`）第四十条。只核本条规定的主体义务与责任触发要件；
第三方是否违法违约、是否造成用户损害、责任分担与保险事项由外部事实或法律另行核定。
-/

namespace CnLaw.Semantics.NetworkData.ThirdPartyPlatformDuties
open CnLaw CnLaw.Organization

@[legal_source] def art40Source : LawSource.SourceText where
  provision := ⟨.registered "network_data_security_regulation", "2024-09-24", ArticleId.ordinary 40, "1"⟩
  quotation := "第四十条　网络平台服务提供者应当通过平台规则或者合同等明确接入其平台的第三方产品和服务提供者的网络数据安全保护义务，督促第三方产品和服务提供者加强网络数据安全管理。\n\n预装应用程序的智能终端等设备生产者，适用前款规定。\n\n第三方产品和服务提供者违反法律、行政法规的规定或者平台规则、合同约定开展网络数据处理活动，对用户造成损害的，网络平台服务提供者、第三方产品和服务提供者、预装应用程序的智能终端等设备生产者应当依法承担相应责任。\n\n国家鼓励保险公司开发网络数据损害赔偿责任险种，鼓励网络平台服务提供者、预装应用程序的智能终端等设备生产者投保。"

@[legal_model] structure ThirdPartyPlatformFacts where
  isNetworkPlatformProvider : FactStatus
  isPreinstalledDeviceProducer : FactStatus
  clarifiesThirdPartySecurityDuties : FactStatus
  supervisesThirdPartySecurity : FactStatus
  deriving DecidableEq, Repr

/-- 第40条第一、二款主体：网络平台服务提供者，或预装应用程序的智能终端等设备生产者。 -/
@[legal_model] def art40Subject (f : ThirdPartyPlatformFacts) : FactStatus :=
  f.isNetworkPlatformProvider.or f.isPreinstalledDeviceProducer

/-- 第40条第一、二款合规：主体不适用时不触发；适用时须明确第三方数据安全义务并督促其加强管理。 -/
@[legal_model] def art40Compliance : LegalModel (ThirdPartyPlatformFacts → FactStatus) :=
  ⟨{ source := art40Source
     methods := [.literal, .systematic]
     conclusion := "网络平台服务提供者以及预装应用程序的智能终端等设备生产者，应通过平台规则或合同等明确第三方产品服务提供者的网络数据安全保护义务，并督促其加强网络数据安全管理。"
     scopeNote := "只核第一、二款的主体范围与明确义务、督促两项行为；第三方违法违约、用户损害、责任分担及第四款鼓励保险不并入本合规判断。"
     externalFacts := ["是否属于网络平台服务提供者或预装应用程序的智能终端等设备生产者，是否通过规则合同明确义务，是否督促第三方加强管理。"] },
   fun f => (art40Subject f).not.or
     (f.clarifiesThirdPartySecurityDuties.and f.supervisesThirdPartySecurity)⟩

theorem art40Subject_exact (f : ThirdPartyPlatformFacts) :
    art40Subject f = f.isNetworkPlatformProvider.or f.isPreinstalledDeviceProducer := rfl

theorem art40_exact (f : ThirdPartyPlatformFacts) :
    art40Compliance.expected f =
      (f.isNetworkPlatformProvider.or f.isPreinstalledDeviceProducer).not.or
        (f.clarifiesThirdPartySecurityDuties.and f.supervisesThirdPartySecurity) := rfl

theorem art40_established_iff (f : ThirdPartyPlatformFacts) :
    art40Compliance.expected f = .established ↔
      (f.isNetworkPlatformProvider = .negated ∧ f.isPreinstalledDeviceProducer = .negated) ∨
      (f.clarifiesThirdPartySecurityDuties = .established ∧
       f.supervisesThirdPartySecurity = .established) := by
  rw [art40_exact]
  simp only [FactStatus.or_eq_established_iff, FactStatus.not_eq_established_iff,
    FactStatus.or_eq_negated_iff, FactStatus.and_eq_established_iff]

theorem art40_negated_iff (f : ThirdPartyPlatformFacts) :
    art40Compliance.expected f = .negated ↔
      (f.isNetworkPlatformProvider = .established ∨
       f.isPreinstalledDeviceProducer = .established) ∧
      (f.clarifiesThirdPartySecurityDuties = .negated ∨
       f.supervisesThirdPartySecurity = .negated) := by
  rw [art40_exact]
  simp only [FactStatus.or_eq_negated_iff, FactStatus.not_eq_negated_iff,
    FactStatus.or_eq_established_iff, FactStatus.and_eq_negated_iff]

theorem art40_edges :
    art40Compliance.expected ⟨.negated, .negated, .negated, .negated⟩ = .established ∧
    art40Compliance.expected ⟨.established, .negated, .established, .established⟩ = .established ∧
    art40Compliance.expected ⟨.negated, .established, .established, .established⟩ = .established ∧
    art40Compliance.expected ⟨.established, .negated, .negated, .established⟩ = .negated ∧
    art40Compliance.expected ⟨.undetermined, .negated, .negated, .established⟩ = .undetermined := by
  decide

@[legal_model] structure ThirdPartyLiabilityFacts where
  thirdPartyViolatesLawOrAgreement : FactStatus
  causesUserHarm : FactStatus
  deriving DecidableEq, Repr

/-- 第40条第三款：第三方违法违约处理数据且对用户造成损害时，触发相应责任。 -/
@[legal_model] def art40LiabilityTrigger :
    LegalModel (ThirdPartyLiabilityFacts → FactStatus) :=
  ⟨{ source := art40Source
     methods := [.literal, .systematic]
     conclusion := "第三方产品和服务提供者违反法律、行政法规规定或平台规则、合同约定开展网络数据处理活动，对用户造成损害的，网络平台服务提供者、第三方及预装设备生产者应依法承担相应责任。"
     scopeNote := "只核违法违约与用户损害两项触发要件；责任主体范围、归责原则、过错、因果关系与赔偿数额另依法核定。"
     externalFacts := ["第三方是否违反法律法规或平台规则、合同约定，是否对用户造成损害。"] },
   fun f => f.thirdPartyViolatesLawOrAgreement.and f.causesUserHarm⟩

theorem art40LiabilityTrigger_exact (f : ThirdPartyLiabilityFacts) :
    art40LiabilityTrigger.expected f =
      f.thirdPartyViolatesLawOrAgreement.and f.causesUserHarm := rfl

theorem art40LiabilityTrigger_established_iff (f : ThirdPartyLiabilityFacts) :
    art40LiabilityTrigger.expected f = .established ↔
      f.thirdPartyViolatesLawOrAgreement = .established ∧
      f.causesUserHarm = .established := by
  simp [art40LiabilityTrigger, FactStatus.and_eq_established_iff]

theorem art40LiabilityTrigger_negated_iff (f : ThirdPartyLiabilityFacts) :
    art40LiabilityTrigger.expected f = .negated ↔
      f.thirdPartyViolatesLawOrAgreement = .negated ∨
      f.causesUserHarm = .negated := by
  simp [art40LiabilityTrigger, FactStatus.and_eq_negated_iff]

theorem art40LiabilityTrigger_edges :
    art40LiabilityTrigger.expected ⟨.established, .established⟩ = .established ∧
    art40LiabilityTrigger.expected ⟨.negated, .established⟩ = .negated ∧
    art40LiabilityTrigger.expected ⟨.established, .undetermined⟩ = .undetermined := by
  decide

@[legal_model, legal_non_action] inductive ThirdPartyPlatformNormClause where
  | art40PlatformDuty
  | art40LiabilityTrigger
  deriving DecidableEq, Repr

@[legal_model] def art40Clause : LegalModel (List ThirdPartyPlatformNormClause) :=
  art40Compliance.withExpected [.art40PlatformDuty, .art40LiabilityTrigger]
    "第40条：平台及预装设备生产者明确第三方数据安全义务并督促管理；第三方违法违约致用户损害时依法承担相应责任。"
    "对照第40条原文投影；实体判断见 art40Compliance 与 art40LiabilityTrigger。"

@[legal_model] def art40ClauseMapping : LegalModel.EnumerationMapping art40Clause :=
  art40Clause.mapSingleExplicit "网络平台服务提供者应当通过平台规则或者合同等明确接入其平台的第三方产品和服务提供者的网络数据安全保护义务，督促第三方产品和服务提供者加强网络数据安全管理。\n\n预装应用程序的智能终端等设备生产者，适用前款规定。\n\n第三方产品和服务提供者违反法律、行政法规的规定或者平台规则、合同约定开展网络数据处理活动，对用户造成损害的，网络平台服务提供者、第三方产品和服务提供者、预装应用程序的智能终端等设备生产者应当依法承担相应责任。\n\n国家鼓励保险公司开发网络数据损害赔偿责任险种，鼓励网络平台服务提供者、预装应用程序的智能终端等设备生产者投保。" [.art40PlatformDuty, .art40LiabilityTrigger]

@[norm_projection] def art40Projection : LegalModel.EnumerationProjection art40Clause :=
  { relation := .duty
    paragraphRelations := [.duty, .duty]
    actor := "网络平台服务提供者、预装应用程序的智能终端等设备生产者、第三方产品和服务提供者"
    decode := fun text =>
      if text == "明确第三方产品和服务提供者的网络数据安全保护义务，督促第三方加强网络数据安全管理" ||
         text == "第三方违反法律、行政法规规定或者平台规则、合同约定开展网络数据处理活动，对用户造成损害的，依法承担相应责任" then
        some [.art40PlatformDuty, .art40LiabilityTrigger]
      else none }

end CnLaw.Semantics.NetworkData.ThirdPartyPlatformDuties
