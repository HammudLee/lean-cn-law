import CnLaw.Kernel.Basic
import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.LegalModel.Builders
import CnLaw.Kernel.Organization

/-!
# 《网络数据安全管理条例》第二十四条：自动化采集、未同意或注销账号后的删除、匿名化与例外处理

《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，
已入库 `network_data_security_regulation`）第二十四条。只核三类触发、删除或匿名化、
以及法定保存期限未届满或技术难以实现时停止其他处理三项要件；具体技术和保存期限由外部核定。
-/

namespace CnLaw.Semantics.NetworkData.AutomatedCollectionDeletion
open CnLaw CnLaw.Organization

@[legal_source] def art24Source : LawSource.SourceText where
  provision := ⟨.registered "network_data_security_regulation", "2024-09-24", ArticleId.ordinary 24, "1"⟩
  quotation := "第二十四条　因使用自动化采集技术等无法避免采集到非必要个人信息或者未依法取得个人同意的个人信息，以及个人注销账号的，网络数据处理者应当删除个人信息或者进行匿名化处理。法律、行政法规规定的保存期限未届满，或者删除、匿名化处理个人信息从技术上难以实现的，网络数据处理者应当停止除存储和采取必要的安全保护措施之外的处理。"

@[legal_model] structure AutomatedDeletionFacts where
  unavoidableNonNecessaryCollection : FactStatus
  collectedWithoutConsent : FactStatus
  accountCancelled : FactStatus
  retentionPeriodNotExpired : FactStatus
  deletionTechnicallyImpossible : FactStatus
  deletedOrAnonymized : FactStatus
  stoppedExceptStorageAndSecurity : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art24Trigger (f : AutomatedDeletionFacts) : FactStatus :=
  f.unavoidableNonNecessaryCollection.or (f.collectedWithoutConsent.or f.accountCancelled)

@[legal_model] def art24Exception (f : AutomatedDeletionFacts) : FactStatus :=
  f.retentionPeriodNotExpired.or f.deletionTechnicallyImpossible

@[legal_model] def art24Compliance : LegalModel (AutomatedDeletionFacts → FactStatus) :=
  ⟨{ source := art24Source
     methods := [.literal, .systematic]
     conclusion := "自动化采集无法避免非必要信息、未依法取得同意或注销账号时，应删除或匿名化；法定保存期限未届满或技术上难以删除、匿名化的，应停止除存储和必要安全保护外的处理。"
     scopeNote := "只核三类触发、删除/匿名化与法定保存期或技术困难例外的替代义务；自动采集必要性、保存期限及技术困难由外部事实核定。"
     externalFacts := ["是否无法避免采集非必要信息，是否未依法取得同意，是否注销账号，保存期限是否未届满，删除匿名化是否技术困难，是否删除匿名化，是否停止其他处理。"] },
   fun f =>
     (art24Trigger f).not.or
       (((art24Exception f).not.and f.deletedOrAnonymized).or
         ((art24Exception f).and f.stoppedExceptStorageAndSecurity))⟩

theorem art24Trigger_exact (f : AutomatedDeletionFacts) :
    art24Trigger f =
      f.unavoidableNonNecessaryCollection.or (f.collectedWithoutConsent.or f.accountCancelled) := rfl

theorem art24Exception_exact (f : AutomatedDeletionFacts) :
    art24Exception f = f.retentionPeriodNotExpired.or f.deletionTechnicallyImpossible := rfl

theorem art24_exact (f : AutomatedDeletionFacts) :
    art24Compliance.expected f =
      (art24Trigger f).not.or
        (((art24Exception f).not.and f.deletedOrAnonymized).or
          ((art24Exception f).and f.stoppedExceptStorageAndSecurity)) := rfl

theorem art24_edges :
    art24Compliance.expected ⟨.negated, .negated, .negated, .established, .negated, .negated, .negated⟩ = .established ∧
    art24Compliance.expected ⟨.established, .negated, .negated, .negated, .negated, .established, .negated⟩ = .established ∧
    art24Compliance.expected ⟨.established, .negated, .negated, .established, .negated, .negated, .established⟩ = .established ∧
    art24Compliance.expected ⟨.established, .negated, .negated, .negated, .negated, .negated, .negated⟩ = .negated ∧
    art24Compliance.expected ⟨.established, .negated, .negated, .undetermined, .negated, .established, .negated⟩ = .undetermined := by
  decide

@[legal_model, legal_non_action] inductive AutomatedDeletionNormClause where
  | art24DeletionAndFallback
  deriving DecidableEq, Repr

@[legal_model] def art24Clause : LegalModel (List AutomatedDeletionNormClause) :=
  art24Compliance.withExpected [.art24DeletionAndFallback]
    "第24条：三类触发时删除或匿名化；法定保存期限未届满或技术困难时停止其他处理。"
    "对照第24条原文投影；实体判断见 art24Compliance。"

@[legal_model] def art24ClauseMapping : LegalModel.EnumerationMapping art24Clause :=
  art24Clause.mapSingleExplicit "因使用自动化采集技术等无法避免采集到非必要个人信息或者未依法取得个人同意的个人信息，以及个人注销账号的，网络数据处理者应当删除个人信息或者进行匿名化处理。法律、行政法规规定的保存期限未届满，或者删除、匿名化处理个人信息从技术上难以实现的，网络数据处理者应当停止除存储和采取必要的安全保护措施之外的处理。" [.art24DeletionAndFallback]

@[norm_projection] def art24Projection : LegalModel.EnumerationProjection art24Clause :=
  { relation := .duty
    actor := "网络数据处理者"
    decode := fun text =>
      if text == "应当删除个人信息或者进行匿名化处理" then some [.art24DeletionAndFallback]
      else if text == "应当停止除存储和采取必要的安全保护措施之外的处理" then some [.art24DeletionAndFallback]
      else none }

end CnLaw.Semantics.NetworkData.AutomatedCollectionDeletion
