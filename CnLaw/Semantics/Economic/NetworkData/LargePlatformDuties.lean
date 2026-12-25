import CnLaw.Kernel.Basic
import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.LegalModel.Builders
import CnLaw.Kernel.Organization

/-!
# 《网络数据安全管理条例》第四十四至四十六条：大型网络平台服务提供者义务

《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，
已入库 `network_data_security_regulation`）第四十四至四十六条。只核条文列明的合规状态；
报告内容是否完整、跨境措施是否健全、具体活动是否构成禁止行为等由外部事实核定。
-/

namespace CnLaw.Semantics.NetworkData.LargePlatformDuties
open CnLaw CnLaw.Organization

@[legal_source] def art44Source : LawSource.SourceText where
  provision := ⟨.registered "network_data_security_regulation", "2024-09-24", ArticleId.ordinary 44, "1"⟩
  quotation := "第四十四条　大型网络平台服务提供者应当每年度发布个人信息保护社会责任报告，报告内容包括但不限于个人信息保护措施和成效、个人行使权利的申请受理情况、主要由外部成员组成的个人信息保护监督机构履行职责情况等。"

@[legal_source] def art45Source : LawSource.SourceText where
  provision := ⟨.registered "network_data_security_regulation", "2024-09-24", ArticleId.ordinary 45, "1"⟩
  quotation := "第四十五条　大型网络平台服务提供者跨境提供网络数据，应当遵守国家数据跨境安全管理要求，健全相关技术和管理措施，防范网络数据跨境安全风险。"

@[legal_source] def art46Source : LawSource.SourceText where
  provision := ⟨.registered "network_data_security_regulation", "2024-09-24", ArticleId.ordinary 46, "1"⟩
  quotation := "第四十六条　大型网络平台服务提供者不得利用网络数据、算法以及平台规则等从事下列活动：\n（一）通过误导、欺诈、胁迫等方式处理用户在平台上产生的网络数据；\n（二）无正当理由限制用户访问、使用其在平台上产生的网络数据；\n（三）对用户实施不合理的差别待遇，损害用户合法权益；\n（四）法律、行政法规禁止的其他活动。"

@[legal_model] structure SocialResponsibilityReportFacts where
  isLargePlatformProvider : FactStatus
  annualReportPublished : FactStatus
  reportsProtectionMeasures : FactStatus
  reportsRightsRequests : FactStatus
  reportsIndependentSupervision : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art44Compliance : LegalModel (SocialResponsibilityReportFacts → FactStatus) :=
  ⟨{ source := art44Source
     methods := [.literal]
     conclusion := "大型网络平台服务提供者应每年发布个人信息保护社会责任报告，报告包括个人信息保护措施与成效、个人行使权利申请受理情况、外部成员为主的个人信息保护监督机构履职情况。"
     scopeNote := "只核年度报告发布与三类法定报告内容；报告具体表述、真实性与完整性由外部核定。"
     externalFacts := ["是否属于大型网络平台服务提供者，是否每年发布报告，报告是否包括法定三类内容。"] },
   fun f =>
     f.isLargePlatformProvider.not.or
       (f.annualReportPublished.and
         (f.reportsProtectionMeasures.and
           (f.reportsRightsRequests.and f.reportsIndependentSupervision)))⟩

theorem art44_exact (f : SocialResponsibilityReportFacts) :
    art44Compliance.expected f =
      f.isLargePlatformProvider.not.or
        (f.annualReportPublished.and
          (f.reportsProtectionMeasures.and
            (f.reportsRightsRequests.and f.reportsIndependentSupervision))) := rfl

theorem art44_established_iff (f : SocialResponsibilityReportFacts) :
    art44Compliance.expected f = .established ↔
      f.isLargePlatformProvider = .negated ∨
      (f.annualReportPublished = .established ∧
       f.reportsProtectionMeasures = .established ∧
       f.reportsRightsRequests = .established ∧
       f.reportsIndependentSupervision = .established) := by
  simp [art44Compliance, FactStatus.or_eq_established_iff,
    FactStatus.and_eq_established_iff, FactStatus.not_eq_established_iff, and_assoc]

theorem art44_negated_iff (f : SocialResponsibilityReportFacts) :
    art44Compliance.expected f = .negated ↔
      f.isLargePlatformProvider = .established ∧
      (f.annualReportPublished = .negated ∨
       f.reportsProtectionMeasures = .negated ∨
       f.reportsRightsRequests = .negated ∨
       f.reportsIndependentSupervision = .negated) := by
  simp [art44Compliance, FactStatus.or_eq_negated_iff,
    FactStatus.and_eq_negated_iff, FactStatus.not_eq_negated_iff, and_assoc, or_assoc]

theorem art44_edges :
    art44Compliance.expected ⟨.negated, .negated, .negated, .negated, .negated⟩ = .established ∧
    art44Compliance.expected ⟨.established, .established, .established, .established, .established⟩ = .established ∧
    art44Compliance.expected ⟨.established, .established, .established, .negated, .established⟩ = .negated ∧
    art44Compliance.expected ⟨.established, .undetermined, .established, .established, .established⟩ = .undetermined := by
  decide

@[legal_model] structure CrossBorderDataFacts where
  isLargePlatformProvider : FactStatus
  providesCrossBorderData : FactStatus
  compliesCrossBorderRequirements : FactStatus
  soundTechnicalMeasures : FactStatus
  soundManagementMeasures : FactStatus
  preventsCrossBorderRisk : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art45Compliance : LegalModel (CrossBorderDataFacts → FactStatus) :=
  ⟨{ source := art45Source
     methods := [.literal]
     conclusion := "大型网络平台服务提供者跨境提供网络数据，应遵守国家数据跨境安全管理要求，健全相关技术和管理措施，防范网络数据跨境安全风险。"
     scopeNote := "只核跨境提供数据时的合规要求、技术与管理措施及风险防范；具体跨境条件与安全评估另依相关规范核验。"
     externalFacts := ["是否属于大型网络平台服务提供者，是否跨境提供网络数据，是否遵守国家跨境安全管理要求，技术和管理措施是否健全，是否防范跨境安全风险。"] },
   fun f =>
     f.isLargePlatformProvider.not.or
       (f.providesCrossBorderData.not.or
         (f.compliesCrossBorderRequirements.and
           (f.soundTechnicalMeasures.and
             (f.soundManagementMeasures.and f.preventsCrossBorderRisk))))⟩

theorem art45_exact (f : CrossBorderDataFacts) :
    art45Compliance.expected f =
      f.isLargePlatformProvider.not.or
        (f.providesCrossBorderData.not.or
          (f.compliesCrossBorderRequirements.and
            (f.soundTechnicalMeasures.and
              (f.soundManagementMeasures.and f.preventsCrossBorderRisk)))) := rfl

theorem art45_established_iff (f : CrossBorderDataFacts) :
    art45Compliance.expected f = .established ↔
      f.isLargePlatformProvider = .negated ∨
      f.providesCrossBorderData = .negated ∨
      (f.compliesCrossBorderRequirements = .established ∧
       f.soundTechnicalMeasures = .established ∧
       f.soundManagementMeasures = .established ∧
       f.preventsCrossBorderRisk = .established) := by
  simp [art45Compliance, FactStatus.or_eq_established_iff,
    FactStatus.and_eq_established_iff, FactStatus.not_eq_established_iff, and_assoc, or_assoc]

theorem art45_negated_iff (f : CrossBorderDataFacts) :
    art45Compliance.expected f = .negated ↔
      f.isLargePlatformProvider = .established ∧
      f.providesCrossBorderData = .established ∧
      (f.compliesCrossBorderRequirements = .negated ∨
       f.soundTechnicalMeasures = .negated ∨
       f.soundManagementMeasures = .negated ∨
       f.preventsCrossBorderRisk = .negated) := by
  simp [art45Compliance, FactStatus.or_eq_negated_iff,
    FactStatus.and_eq_negated_iff, FactStatus.not_eq_negated_iff, and_assoc, or_assoc]

theorem art45_edges :
    art45Compliance.expected ⟨.negated, .established, .negated, .negated, .negated, .negated⟩ = .established ∧
    art45Compliance.expected ⟨.established, .negated, .negated, .negated, .negated, .negated⟩ = .established ∧
    art45Compliance.expected ⟨.established, .established, .established, .established, .established, .established⟩ = .established ∧
    art45Compliance.expected ⟨.established, .established, .established, .negated, .established, .established⟩ = .negated ∧
    art45Compliance.expected ⟨.established, .established, .undetermined, .established, .established, .established⟩ = .undetermined := by
  decide

@[legal_model] structure LargePlatformProhibitedFacts where
  misleadingFraudCoercionProcessing : FactStatus
  restrictsUserAccessWithoutCause : FactStatus
  unreasonableDifferentialTreatment : FactStatus
  otherProhibitedActivity : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art46Compliance : LegalModel (LargePlatformProhibitedFacts → FactStatus) :=
  ⟨{ source := art46Source
     methods := [.literal]
     conclusion := "大型网络平台服务提供者不得利用网络数据、算法以及平台规则从事误导欺诈胁迫处理用户数据、无正当理由限制用户访问使用平台数据、不合理差别待遇损害用户权益或其他法定禁止活动。"
     scopeNote := "只核第四十六条列举禁止活动是否发生；是否构成其他法律、行政法规禁止活动及用户权益损害程度由外部核定。"
     externalFacts := ["是否通过误导欺诈胁迫处理用户数据，是否无正当理由限制访问使用，是否实施不合理差别待遇，是否从事其他法定禁止活动。"] },
   fun f =>
     f.misleadingFraudCoercionProcessing.not.and
       (f.restrictsUserAccessWithoutCause.not.and
         (f.unreasonableDifferentialTreatment.not.and f.otherProhibitedActivity.not))⟩

theorem art46_exact (f : LargePlatformProhibitedFacts) :
    art46Compliance.expected f =
      f.misleadingFraudCoercionProcessing.not.and
        (f.restrictsUserAccessWithoutCause.not.and
          (f.unreasonableDifferentialTreatment.not.and f.otherProhibitedActivity.not)) := rfl

theorem art46_established_iff (f : LargePlatformProhibitedFacts) :
    art46Compliance.expected f = .established ↔
      f.misleadingFraudCoercionProcessing = .negated ∧
      f.restrictsUserAccessWithoutCause = .negated ∧
      f.unreasonableDifferentialTreatment = .negated ∧
      f.otherProhibitedActivity = .negated := by
  simp [art46Compliance, FactStatus.and_eq_established_iff,
    FactStatus.not_eq_established_iff, and_assoc]

theorem art46_negated_iff (f : LargePlatformProhibitedFacts) :
    art46Compliance.expected f = .negated ↔
      f.misleadingFraudCoercionProcessing = .established ∨
      f.restrictsUserAccessWithoutCause = .established ∨
      f.unreasonableDifferentialTreatment = .established ∨
      f.otherProhibitedActivity = .established := by
  simp [art46Compliance, FactStatus.and_eq_negated_iff,
    FactStatus.not_eq_negated_iff, and_assoc, or_assoc]

theorem art46_edges :
    art46Compliance.expected ⟨.negated, .negated, .negated, .negated⟩ = .established ∧
    art46Compliance.expected ⟨.established, .negated, .negated, .negated⟩ = .negated ∧
    art46Compliance.expected ⟨.negated, .undetermined, .negated, .negated⟩ = .undetermined := by
  decide

@[legal_model, legal_non_action] inductive LargePlatformNormClause where
  | art44Report
  | art45CrossBorder
  | art46Prohibition
  deriving DecidableEq, Repr

@[legal_model] def art44Clause : LegalModel (List LargePlatformNormClause) :=
  art44Compliance.withExpected [.art44Report]
    "第44条：大型平台每年发布个人信息保护社会责任报告并列明法定内容。"
    "对照第44条原文投影；实体判断见 art44Compliance。"

@[legal_model] def art45Clause : LegalModel (List LargePlatformNormClause) :=
  art45Compliance.withExpected [.art45CrossBorder]
    "第45条：大型平台跨境提供网络数据应遵守要求、健全技术管理措施并防范风险。"
    "对照第45条原文投影；实体判断见 art45Compliance。"

@[legal_model] def art46Clause : LegalModel (List LargePlatformNormClause) :=
  art46Compliance.withExpected [.art46Prohibition]
    "第46条：大型平台不得利用数据、算法及平台规则从事四类禁止活动。"
    "对照第46条原文投影；实体判断见 art46Compliance。"

@[legal_model] def art44ClauseMapping : LegalModel.EnumerationMapping art44Clause :=
  art44Clause.mapSingleExplicit "大型网络平台服务提供者应当每年度发布个人信息保护社会责任报告，报告内容包括但不限于个人信息保护措施和成效、个人行使权利的申请受理情况、主要由外部成员组成的个人信息保护监督机构履行职责情况等。" [.art44Report]

@[norm_projection] def art44Projection : LegalModel.EnumerationProjection art44Clause :=
  { relation := .duty
    actor := "大型网络平台服务提供者"
    decode := fun text =>
      if text == "应当每年度发布个人信息保护社会责任报告，报告内容包括但不限于个人信息保护措施和成效、个人行使权利的申请受理情况、主要由外部成员组成的个人信息保护监督机构履行职责情况等" then some [.art44Report] else none }

@[legal_model] def art45ClauseMapping : LegalModel.EnumerationMapping art45Clause :=
  art45Clause.mapSingleExplicit "大型网络平台服务提供者跨境提供网络数据，应当遵守国家数据跨境安全管理要求，健全相关技术和管理措施，防范网络数据跨境安全风险。" [.art45CrossBorder]

@[norm_projection] def art45Projection : LegalModel.EnumerationProjection art45Clause :=
  { relation := .duty
    actor := "大型网络平台服务提供者"
    decode := fun text =>
      if text == "应当遵守国家数据跨境安全管理要求，健全相关技术和管理措施，防范网络数据跨境安全风险" then some [.art45CrossBorder] else none }

@[legal_model] def art46ClauseMapping : LegalModel.EnumerationMapping art46Clause :=
  art46Clause.mapSingleExplicit "大型网络平台服务提供者不得利用网络数据、算法以及平台规则等从事下列活动：\n（一）通过误导、欺诈、胁迫等方式处理用户在平台上产生的网络数据；\n（二）无正当理由限制用户访问、使用其在平台上产生的网络数据；\n（三）对用户实施不合理的差别待遇，损害用户合法权益；\n（四）法律、行政法规禁止的其他活动。" [.art46Prohibition]

@[norm_projection] def art46Projection : LegalModel.EnumerationProjection art46Clause :=
  { relation := .prohibition
    actor := "大型网络平台服务提供者"
    decode := fun text =>
      if text == "不得利用网络数据、算法以及平台规则等从事下列活动" then some [.art46Prohibition] else none }

end CnLaw.Semantics.NetworkData.LargePlatformDuties
