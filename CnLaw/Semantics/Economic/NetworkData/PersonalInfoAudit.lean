import CnLaw.Kernel.Basic
import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.LegalModel.Builders
import CnLaw.Kernel.Organization

/-!
# 《网络数据安全管理条例》第二十六至二十七条：境外代表信息报送与个人信息合规审计

《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，
已入库 `network_data_security_regulation`）第二十六至二十七条。只核条文列明的合规状态；
境外处理者是否应设境内机构/代表、报送内容是否完整、审计是否定期及覆盖法定事项由外部事实核定。
-/

namespace CnLaw.Semantics.NetworkData.PersonalInfoAudit
open CnLaw CnLaw.Organization

@[legal_source] def art26Source : LawSource.SourceText where
  provision := ⟨.registered "network_data_security_regulation", "2024-09-24", ArticleId.ordinary 26, "1"⟩
  quotation := "第二十六条　中华人民共和国境外网络数据处理者处理境内自然人个人信息，依照《中华人民共和国个人信息保护法》第五十三条规定在境内设立专门机构或者指定代表的，应当将有关机构的名称或者代表的姓名、联系方式等报送所在地设区的市级网信部门；网信部门应当及时通报同级有关主管部门。"

@[legal_source] def art27Source : LawSource.SourceText where
  provision := ⟨.registered "network_data_security_regulation", "2024-09-24", ArticleId.ordinary 27, "1"⟩
  quotation := "第二十七条　网络数据处理者应当定期自行或者委托专业机构对其处理个人信息遵守法律、行政法规的情况进行合规审计。"

@[legal_model] structure OverseasRepresentativeFacts where
  overseasProcessorHandlesDomesticPersonalInfo : FactStatus
  designatesDomesticInstitutionOrRepresentative : FactStatus
  reportsNameAndContact : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art26Compliance : LegalModel (OverseasRepresentativeFacts → FactStatus) :=
  ⟨{ source := art26Source
     methods := [.literal]
     conclusion := "境外网络数据处理者处理境内自然人个人信息并依个保法第五十三条在境内设立专门机构或指定代表的，应将机构名称或代表姓名、联系方式等报送所在地设区的市级网信部门。"
     scopeNote := "只核境外处理、设立机构或指定代表与报送名称/联系方式等要件；是否应设机构/代表、报送内容完整性及网信部门通报另核。"
     externalFacts := ["是否境外处理者处理境内自然人个人信息，是否设立专门机构或指定代表，是否报送名称/姓名/联系方式等。"] },
   fun f =>
     (f.overseasProcessorHandlesDomesticPersonalInfo.and
       f.designatesDomesticInstitutionOrRepresentative).not.or f.reportsNameAndContact⟩

theorem art26_exact (f : OverseasRepresentativeFacts) :
    art26Compliance.expected f =
      (f.overseasProcessorHandlesDomesticPersonalInfo.and
        f.designatesDomesticInstitutionOrRepresentative).not.or f.reportsNameAndContact := rfl

theorem art26_established_iff (f : OverseasRepresentativeFacts) :
    art26Compliance.expected f = .established ↔
      (f.overseasProcessorHandlesDomesticPersonalInfo = .negated ∨
       f.designatesDomesticInstitutionOrRepresentative = .negated) ∨
      f.reportsNameAndContact = .established := by
  simp [art26Compliance, FactStatus.or_eq_established_iff,
    FactStatus.and_eq_negated_iff, FactStatus.not_eq_established_iff]

theorem art26_negated_iff (f : OverseasRepresentativeFacts) :
    art26Compliance.expected f = .negated ↔
      f.overseasProcessorHandlesDomesticPersonalInfo = .established ∧
      f.designatesDomesticInstitutionOrRepresentative = .established ∧
      f.reportsNameAndContact = .negated := by
  simp [art26Compliance, FactStatus.or_eq_negated_iff,
    FactStatus.and_eq_established_iff, FactStatus.not_eq_negated_iff, and_assoc]

theorem art26_edges :
    art26Compliance.expected ⟨.negated, .established, .negated⟩ = .established ∧
    art26Compliance.expected ⟨.established, .established, .established⟩ = .established ∧
    art26Compliance.expected ⟨.established, .established, .negated⟩ = .negated ∧
    art26Compliance.expected ⟨.established, .undetermined, .negated⟩ = .undetermined := by
  decide

@[legal_model] structure PersonalInfoAuditFacts where
  processesPersonalInfo : FactStatus
  periodicAuditConducted : FactStatus
  auditCoversLegalCompliance : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art27Compliance : LegalModel (PersonalInfoAuditFacts → FactStatus) :=
  ⟨{ source := art27Source
     methods := [.literal]
     conclusion := "网络数据处理者处理个人信息的，应定期自行或委托专业机构对处理个人信息遵守法律、行政法规情况进行合规审计。"
     scopeNote := "只核是否处理个人信息、是否定期开展审计及审计是否覆盖守法合规情况；审计方式、专业机构资质与周期适当性由外部核定。"
     externalFacts := ["是否处理个人信息，是否定期开展合规审计，审计是否覆盖个人信息处理遵守法律行政法规情况。"] },
   fun f =>
     f.processesPersonalInfo.not.or
       (f.periodicAuditConducted.and f.auditCoversLegalCompliance)⟩

theorem art27_exact (f : PersonalInfoAuditFacts) :
    art27Compliance.expected f =
      f.processesPersonalInfo.not.or
        (f.periodicAuditConducted.and f.auditCoversLegalCompliance) := rfl

theorem art27_established_iff (f : PersonalInfoAuditFacts) :
    art27Compliance.expected f = .established ↔
      f.processesPersonalInfo = .negated ∨
      (f.periodicAuditConducted = .established ∧ f.auditCoversLegalCompliance = .established) := by
  simp [art27Compliance, FactStatus.or_eq_established_iff,
    FactStatus.and_eq_established_iff, FactStatus.not_eq_established_iff]

theorem art27_negated_iff (f : PersonalInfoAuditFacts) :
    art27Compliance.expected f = .negated ↔
      f.processesPersonalInfo = .established ∧
      (f.periodicAuditConducted = .negated ∨ f.auditCoversLegalCompliance = .negated) := by
  simp [art27Compliance, FactStatus.or_eq_negated_iff,
    FactStatus.and_eq_negated_iff, FactStatus.not_eq_negated_iff]

theorem art27_edges :
    art27Compliance.expected ⟨.negated, .negated, .negated⟩ = .established ∧
    art27Compliance.expected ⟨.established, .established, .established⟩ = .established ∧
    art27Compliance.expected ⟨.established, .established, .negated⟩ = .negated ∧
    art27Compliance.expected ⟨.established, .undetermined, .established⟩ = .undetermined := by
  decide

@[legal_model, legal_non_action] inductive PersonalInfoAuditNormClause where
  | art26RepresentativeReport
  | art27ComplianceAudit
  deriving DecidableEq, Repr

@[legal_model] def art26Clause : LegalModel (List PersonalInfoAuditNormClause) :=
  art26Compliance.withExpected [.art26RepresentativeReport]
    "第26条：境外处理者设立境内机构或指定代表的，应报送名称/姓名、联系方式等。"
    "对照第26条原文投影；实体判断见 art26Compliance。"

@[legal_model] def art27Clause : LegalModel (List PersonalInfoAuditNormClause) :=
  art27Compliance.withExpected [.art27ComplianceAudit]
    "第27条：网络数据处理者应定期开展或委托专业机构开展个人信息合规审计。"
    "对照第27条原文投影；实体判断见 art27Compliance。"

@[legal_model] def art26ClauseMapping : LegalModel.EnumerationMapping art26Clause :=
  art26Clause.mapSingleExplicit "中华人民共和国境外网络数据处理者处理境内自然人个人信息，依照《中华人民共和国个人信息保护法》第五十三条规定在境内设立专门机构或者指定代表的，应当将有关机构的名称或者代表的姓名、联系方式等报送所在地设区的市级网信部门；网信部门应当及时通报同级有关主管部门。" [.art26RepresentativeReport]

@[norm_projection] def art26Projection : LegalModel.EnumerationProjection art26Clause :=
  { relation := .duty
    actor := "境外网络数据处理者"
    decode := fun text =>
      if text == "应当将有关机构的名称或者代表的姓名、联系方式等报送所在地设区的市级网信部门" then some [.art26RepresentativeReport] else none }

@[legal_model] def art27ClauseMapping : LegalModel.EnumerationMapping art27Clause :=
  art27Clause.mapSingleExplicit "网络数据处理者应当定期自行或者委托专业机构对其处理个人信息遵守法律、行政法规的情况进行合规审计。" [.art27ComplianceAudit]

@[norm_projection] def art27Projection : LegalModel.EnumerationProjection art27Clause :=
  { relation := .duty
    actor := "网络数据处理者"
    decode := fun text =>
      if text == "应当定期自行或者委托专业机构对其处理个人信息遵守法律、行政法规的情况进行合规审计" then some [.art27ComplianceAudit] else none }

end CnLaw.Semantics.NetworkData.PersonalInfoAudit
