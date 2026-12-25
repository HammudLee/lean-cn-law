import CnLaw.Kernel.Basic
import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.LegalModel.Builders
import CnLaw.Kernel.Organization

/-!
# 《网络数据安全管理条例》第二十五条：个人信息转移请求条件与提供途径义务

《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，
已入库 `network_data_security_regulation`）第二十五条。只核四项条件均满足时为个人指定其他
网络数据处理者提供访问、获取途径的义务；超出合理范围收费规则为授权性规定，不在合规判断内。
-/

namespace CnLaw.Semantics.NetworkData.PersonalInfoTransfer
open CnLaw CnLaw.Organization

@[legal_source] def art25Source : LawSource.SourceText where
  provision := ⟨.registered "network_data_security_regulation", "2024-09-24", ArticleId.ordinary 25, "1"⟩
  quotation := "第二十五条　对符合下列条件的个人信息转移请求，网络数据处理者应当为个人指定的其他网络数据处理者访问、获取有关个人信息提供途径：\n（一）能够验证请求人的真实身份；\n（二）请求转移的是本人同意提供的或者基于合同收集的个人信息；\n（三）转移个人信息具备技术可行性；\n（四）转移个人信息不损害他人合法权益。\n\n请求转移个人信息次数等明显超出合理范围的，网络数据处理者可以根据转移个人信息的成本收取必要费用。"

@[legal_model] structure PersonalInfoTransferFacts where
  verifiesRequesterIdentity : FactStatus
  dataProvidedByConsentOrContract : FactStatus
  transferTechnicallyFeasible : FactStatus
  doesNotHarmOthers : FactStatus
  providesAccessPathway : FactStatus
  deriving DecidableEq, Repr

/-- 第二十五条第一段四项条件全部成立时触发提供转移途径义务。 -/
@[legal_model] def art25Trigger (f : PersonalInfoTransferFacts) : FactStatus :=
  f.verifiesRequesterIdentity.and
    (f.dataProvidedByConsentOrContract.and
      (f.transferTechnicallyFeasible.and f.doesNotHarmOthers))

@[legal_model] def art25Compliance : LegalModel (PersonalInfoTransferFacts → FactStatus) :=
  ⟨{ source := art25Source
     methods := [.literal]
     conclusion := "个人信息转移请求同时满足身份可验证、信息来自本人同意或合同、技术可行且不损害他人合法权益的，网络数据处理者应为个人指定的其他网络数据处理者访问、获取有关个人信息提供途径。"
     scopeNote := "只核第一段四项条件与提供途径义务；明显超出合理范围时可按成本收取必要费用的第二款为授权性规定，不在本合规模型内。"
     externalFacts := ["能否验证请求人真实身份，信息是否来自本人同意或合同，技术是否可行，是否不损害他人合法权益，是否提供访问获取途径。"] },
   fun f => (art25Trigger f).not.or f.providesAccessPathway⟩

theorem art25Trigger_exact (f : PersonalInfoTransferFacts) :
    art25Trigger f =
      f.verifiesRequesterIdentity.and
        (f.dataProvidedByConsentOrContract.and
          (f.transferTechnicallyFeasible.and f.doesNotHarmOthers)) := rfl

theorem art25_exact (f : PersonalInfoTransferFacts) :
    art25Compliance.expected f = (art25Trigger f).not.or f.providesAccessPathway := rfl

theorem art25_established_iff (f : PersonalInfoTransferFacts) :
    art25Compliance.expected f = .established ↔
      (f.verifiesRequesterIdentity = .negated ∨
       f.dataProvidedByConsentOrContract = .negated ∨
       f.transferTechnicallyFeasible = .negated ∨
       f.doesNotHarmOthers = .negated) ∨
      f.providesAccessPathway = .established := by
  rw [art25_exact, art25Trigger_exact]
  simp only [FactStatus.or_eq_established_iff, FactStatus.not_eq_established_iff,
    FactStatus.and_eq_negated_iff, or_assoc]

theorem art25_negated_iff (f : PersonalInfoTransferFacts) :
    art25Compliance.expected f = .negated ↔
      f.verifiesRequesterIdentity = .established ∧
      f.dataProvidedByConsentOrContract = .established ∧
      f.transferTechnicallyFeasible = .established ∧
      f.doesNotHarmOthers = .established ∧
      f.providesAccessPathway = .negated := by
  rw [art25_exact, art25Trigger_exact]
  simp only [FactStatus.or_eq_negated_iff, FactStatus.not_eq_negated_iff,
    FactStatus.and_eq_established_iff, and_assoc]

theorem art25_edges :
    art25Compliance.expected ⟨.negated, .established, .established, .established, .negated⟩ = .established ∧
    art25Compliance.expected ⟨.established, .established, .established, .established, .established⟩ = .established ∧
    art25Compliance.expected ⟨.established, .established, .established, .established, .negated⟩ = .negated ∧
    art25Compliance.expected ⟨.established, .undetermined, .established, .established, .negated⟩ = .undetermined := by
  decide

@[legal_model, legal_non_action] inductive PersonalInfoTransferNormClause where
  | art25TransferPathway
  deriving DecidableEq, Repr

@[legal_model] def art25Clause : LegalModel (List PersonalInfoTransferNormClause) :=
  art25Compliance.withExpected [.art25TransferPathway]
    "第25条：符合四项条件的个人信息转移请求，处理者应为个人指定的其他处理者提供访问获取途径。"
    "对照第25条原文投影；实体判断见 art25Compliance。"

@[legal_model] def art25ClauseMapping : LegalModel.EnumerationMapping art25Clause :=
  art25Clause.mapSingleExplicit "对符合下列条件的个人信息转移请求，网络数据处理者应当为个人指定的其他网络数据处理者访问、获取有关个人信息提供途径：" [.art25TransferPathway]

@[norm_projection] def art25Projection : LegalModel.EnumerationProjection art25Clause :=
  { relation := .duty
    actor := "网络数据处理者"
    decode := fun text =>
      if text == "应当为个人指定的其他网络数据处理者访问、获取有关个人信息提供途径" then some [.art25TransferPathway] else none }

end CnLaw.Semantics.NetworkData.PersonalInfoTransfer
