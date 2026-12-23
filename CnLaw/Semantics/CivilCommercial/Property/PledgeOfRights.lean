import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《民法典》第440至446条 · 权利质押的设立、处分和价款处理

《中华人民共和国民法典》于 2020 年 5 月 28 日通过，2021 年 1 月 1 日施行。
法源见 corpus/civil_code_property.md。
先核处分权限及权利类别，再核交付或登记。出质后分别判断处分限制与所得价款用途。
-/

namespace CnLaw.Semantics.CivilCommercial.Property.PledgeOfRights

open CnLaw CnLaw.Organization

/-- 第440条。有处分权且属于列举范围或有法定兜底依据的权利可出质。 -/
@[legal_model] structure EligibilityFacts where
  /-- 债务人或第三人对该权利有处分权。 -/
  authority : FactStatus
  /-- 属于前三项凭证类权利或第六项现有或将有的应收账款。 -/
  listed : FactStatus
  /-- 属于第四或第五项所列基金份额、股权或知识产权中的财产权。 -/
  restrictedClass : FactStatus
  /-- 该项权利可转让。 -/
  transferable : FactStatus
  /-- 属于法律或行政法规规定可出质的其他财产权利。 -/
  otherBasis : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art440Eligibility : LegalModel (EligibilityFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 440 "1"
       "债务人或者第三人有权处分的下列权利可以出质：
（一）汇票、本票、支票；
（二）债券、存款单；
（三）仓单、提单；
（四）可以转让的基金份额、股权；
（五）可以转让的注册商标专用权、专利权、著作权等知识产权中的财产权；
（六）现有的以及将有的应收账款；
（七）法律、行政法规规定可以出质的其他财产权利。"
     methods := [.literal]
     conclusion := "有处分权且属于列举范围或有法定兜底依据的权利可出质。"
     scopeNote := "第四、五项还要核对可转让性。第七项依据限于法律、行政法规。"
     externalFacts := ["债务人或第三人对该权利有处分权", "属于前三项凭证类权利或第六项现有或将有的应收账款", "属于第四或第五项所列基金份额、股权或知识产权中的财产权", "该项权利可转让", "属于法律或行政法规规定可出质的其他财产权利"] },
   fun f => f.authority.and ((f.listed.or (f.restrictedClass.and f.transferable)).or f.otherBasis)⟩

theorem art440_eligibility_established_iff (f : EligibilityFacts) :
    art440Eligibility.expected f = .established ↔
      f.authority = .established ∧ ((f.listed = .established ∨ (f.restrictedClass = .established ∧
        f.transferable = .established)) ∨ f.otherBasis = .established) := by
  unfold art440Eligibility
  simp only [FactStatus.and_eq_established_iff, FactStatus.or_eq_established_iff]

theorem art440_eligibility_negated_iff (f : EligibilityFacts) :
    art440Eligibility.expected f = .negated ↔
      f.authority = .negated ∨ ((f.listed = .negated ∧ (f.restrictedClass = .negated ∨ f.transferable =
        .negated)) ∧ f.otherBasis = .negated) := by
  unfold art440Eligibility
  simp only [FactStatus.and_eq_negated_iff, FactStatus.or_eq_negated_iff]

example :
    art440Eligibility.expected ⟨.established, .established, .negated, .negated, .negated⟩ = .established ∧
    art440Eligibility.expected ⟨.established, .negated, .established, .established, .negated⟩ = .established ∧
    art440Eligibility.expected ⟨.established, .negated, .established, .negated, .negated⟩ = .negated ∧
    art440Eligibility.expected ⟨.established, .negated, .established, .undetermined, .negated⟩ = .undetermined ∧
    art440Eligibility.expected ⟨.established, .negated, .negated, .negated, .established⟩ = .established ∧
    art440Eligibility.expected ⟨.negated, .established, .established, .established, .established⟩ = .negated ∧
    art440Eligibility.expected ⟨.established, .undetermined, .negated, .established, .established⟩ = .established := by
  decide

/-- 第441条。本条列举的七类权利有凭证时以交付质权人为准，无凭证时以出质登记为准。 -/
@[legal_model] structure PublicityFacts where
  /-- 该项权利有权利凭证。 -/
  certificate : FactStatus
  /-- 权利凭证已交付质权人。 -/
  delivered : FactStatus
  /-- 已办理出质登记。 -/
  registered : FactStatus
  /-- 法律另有规定。 -/
  special : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art441Publicity : LegalModel (PublicityFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 441 "1"
       "以汇票、本票、支票、债券、存款单、仓单、提单出质的，质权自权利凭证交付质权人时设立；没有权利凭证的，质权自办理出质登记时设立。法律另有规定的，依照其规定。"
     methods := [.literal]
     conclusion := "本条列举的七类权利有凭证时以交付质权人为准，无凭证时以出质登记为准。"
     scopeNote := "仅核一般设立时点。法律另有规定时另查。凭证状态待核时，仅在两种路径同向时取其共同结果。"
     externalFacts := ["该项权利有权利凭证", "权利凭证已交付质权人", "已办理出质登记", "法律另有规定"] },
   fun f => (((f.certificate.and f.delivered).or (f.certificate.not.and f.registered)).or
        (f.delivered.and f.registered)).and f.special.not⟩

theorem art441_publicity_established_iff (f : PublicityFacts) :
    art441Publicity.expected f = .established ↔
      (((f.certificate = .established ∧ f.delivered = .established) ∨ (f.certificate = .negated ∧
        f.registered = .established)) ∨ (f.delivered = .established ∧ f.registered = .established))
        ∧ f.special = .negated := by
  unfold art441Publicity
  simp only [FactStatus.and_eq_established_iff, FactStatus.or_eq_established_iff,
        FactStatus.not_eq_established_iff]

theorem art441_publicity_negated_iff (f : PublicityFacts) :
    art441Publicity.expected f = .negated ↔
      (((f.certificate = .negated ∨ f.delivered = .negated) ∧ (f.certificate = .established ∨ f.registered
        = .negated)) ∧ (f.delivered = .negated ∨ f.registered = .negated)) ∨ f.special =
        .established := by
  unfold art441Publicity
  simp only [FactStatus.and_eq_negated_iff, FactStatus.or_eq_negated_iff, FactStatus.not_eq_negated_iff]

example :
    art441Publicity.expected ⟨.established, .established, .negated, .negated⟩ = .established ∧
    art441Publicity.expected ⟨.established, .negated, .established, .negated⟩ = .negated ∧
    art441Publicity.expected ⟨.negated, .negated, .established, .negated⟩ = .established ∧
    art441Publicity.expected ⟨.negated, .established, .negated, .negated⟩ = .negated ∧
    art441Publicity.expected ⟨.undetermined, .negated, .established, .negated⟩ = .undetermined ∧
    art441Publicity.expected ⟨.undetermined, .negated, .negated, .negated⟩ = .negated ∧
    art441Publicity.expected ⟨.undetermined, .established, .established, .negated⟩ = .established ∧
    art441Publicity.expected ⟨.established, .established, .established, .established⟩ = .negated ∧
    art441Publicity.expected ⟨.established, .established, .established, .undetermined⟩ = .undetermined := by
  decide

/-- 第442条。相应日期先于主债权到期的，质权人可兑现或提货。 -/
@[legal_model] structure EarlyCollectionFacts where
  /-- 质权人持有本条七类权利之一的质权。 -/
  covered : FactStatus
  /-- 对应兑现日或提货日严格早于主债权到期日。 -/
  earlier : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art442EarlyCollection : LegalModel (EarlyCollectionFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 442 "1"
       "汇票、本票、支票、债券、存款单、仓单、提单的兑现日期或者提货日期先于主债权到期的，质权人可以兑现或者提货，并与出质人协议将兑现的价款或者提取的货物提前清偿债务或者提存。"
     methods := [.literal]
     conclusion := "相应日期先于主债权到期的，质权人可兑现或提货。"
     scopeNote := "同日不属于先于。兑取后如何处理另核。"
     externalFacts := ["质权人持有本条七类权利之一的质权", "对应兑现日或提货日严格早于主债权到期日"] },
   fun f => f.covered.and f.earlier⟩

theorem art442_early_collection_established_iff (f : EarlyCollectionFacts) :
    art442EarlyCollection.expected f = .established ↔
      f.covered = .established ∧ f.earlier = .established := by
  unfold art442EarlyCollection
  simp only [FactStatus.and_eq_established_iff]

theorem art442_early_collection_negated_iff (f : EarlyCollectionFacts) :
    art442EarlyCollection.expected f = .negated ↔
      f.covered = .negated ∨ f.earlier = .negated := by
  unfold art442EarlyCollection
  simp only [FactStatus.and_eq_negated_iff]

example :
    art442EarlyCollection.expected ⟨.established, .established⟩ = .established ∧
    art442EarlyCollection.expected ⟨.established, .negated⟩ = .negated ∧
    art442EarlyCollection.expected ⟨.negated, .established⟩ = .negated ∧
    art442EarlyCollection.expected ⟨.established, .undetermined⟩ = .undetermined := by
  decide

/-- 第442条。提前兑取后，可与出质人协议用所得价款或货物提前清偿债务或提存。 -/
@[legal_model] structure EarlyArrangementFacts where
  /-- 质权人已依本条提前兑现或提货。 -/
  collected : FactStatus
  /-- 质权人与出质人已就该用途达成协议。 -/
  agreed : FactStatus
  /-- 用所得价款或货物提前清偿债务。 -/
  repayment : FactStatus
  /-- 将所得价款或货物提存。 -/
  deposit : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art442EarlyArrangement : LegalModel (EarlyArrangementFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 442 "1"
       "汇票、本票、支票、债券、存款单、仓单、提单的兑现日期或者提货日期先于主债权到期的，质权人可以兑现或者提货，并与出质人协议将兑现的价款或者提取的货物提前清偿债务或者提存。"
     methods := [.literal]
     conclusion := "提前兑取后，可与出质人协议用所得价款或货物提前清偿债务或提存。"
     scopeNote := "协议针对处置用途，不把协议作为前项提前兑取的条件。"
     externalFacts := ["质权人已依本条提前兑现或提货", "质权人与出质人已就该用途达成协议", "用所得价款或货物提前清偿债务", "将所得价款或货物提存"] },
   fun f => (f.collected.and f.agreed).and (f.repayment.or f.deposit)⟩

theorem art442_early_arrangement_established_iff (f : EarlyArrangementFacts) :
    art442EarlyArrangement.expected f = .established ↔
      (f.collected = .established ∧ f.agreed = .established) ∧ (f.repayment = .established ∨ f.deposit =
        .established) := by
  unfold art442EarlyArrangement
  simp only [FactStatus.and_eq_established_iff, FactStatus.or_eq_established_iff]

theorem art442_early_arrangement_negated_iff (f : EarlyArrangementFacts) :
    art442EarlyArrangement.expected f = .negated ↔
      (f.collected = .negated ∨ f.agreed = .negated) ∨ (f.repayment = .negated ∧ f.deposit = .negated) := by
  unfold art442EarlyArrangement
  simp only [FactStatus.and_eq_negated_iff, FactStatus.or_eq_negated_iff]

example :
    art442EarlyArrangement.expected ⟨.established, .established, .established, .negated⟩ = .established ∧
    art442EarlyArrangement.expected ⟨.established, .established, .negated, .established⟩ = .established ∧
    art442EarlyArrangement.expected ⟨.established, .negated, .established, .negated⟩ = .negated ∧
    art442EarlyArrangement.expected ⟨.established, .established, .negated, .negated⟩ = .negated ∧
    art442EarlyArrangement.expected ⟨.established, .undetermined, .established, .negated⟩ = .undetermined := by
  decide

/-- 第443条。基金份额或股权质权自出质登记时设立。 -/
@[legal_model] structure EquityRegistrationFacts where
  /-- 出质标的为可出质的基金份额或股权。 -/
  covered : FactStatus
  /-- 已就该权利办理出质登记。 -/
  registered : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art443EquityRegistration : LegalModel (EquityRegistrationFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 443 "1"
       "以基金份额、股权出质的，质权自办理出质登记时设立。"
     methods := [.literal]
     conclusion := "基金份额或股权质权自出质登记时设立。"
     scopeNote := "仅核本条设立时点，基础事实及出质资格另核。"
     externalFacts := ["出质标的为可出质的基金份额或股权", "已就该权利办理出质登记"] },
   fun f => f.covered.and f.registered⟩

theorem art443_equity_registration_established_iff (f : EquityRegistrationFacts) :
    art443EquityRegistration.expected f = .established ↔
      f.covered = .established ∧ f.registered = .established := by
  unfold art443EquityRegistration
  simp only [FactStatus.and_eq_established_iff]

theorem art443_equity_registration_negated_iff (f : EquityRegistrationFacts) :
    art443EquityRegistration.expected f = .negated ↔
      f.covered = .negated ∨ f.registered = .negated := by
  unfold art443EquityRegistration
  simp only [FactStatus.and_eq_negated_iff]

example :
    art443EquityRegistration.expected ⟨.established, .established⟩ = .established ∧
    art443EquityRegistration.expected ⟨.established, .negated⟩ = .negated ∧
    art443EquityRegistration.expected ⟨.negated, .established⟩ = .negated ∧
    art443EquityRegistration.expected ⟨.established, .undetermined⟩ = .undetermined ∧
    art443EquityRegistration.expected ⟨.undetermined, .established⟩ = .undetermined := by
  decide

/-- 第443条。基金份额或股权出质后，未经双方协商同意不得转让。 -/
@[legal_model] structure EquityRestrictionFacts where
  /-- 基金份额或股权已经出质。 -/
  pledged : FactStatus
  /-- 出质人拟转让已出质的权利。 -/
  transfer : FactStatus
  /-- 出质人与质权人已协商同意本次处分。 -/
  consent : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art443EquityRestriction : LegalModel (EquityRestrictionFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 443 "2"
       "基金份额、股权出质后，不得转让，但是出质人与质权人协商同意的除外。出质人转让基金份额、股权所得的价款，应当向质权人提前清偿债务或者提存。"
     methods := [.literal]
     conclusion := "基金份额或股权出质后，未经双方协商同意不得转让。"
     scopeNote := "同意待核时不能直接认定未经同意。双方同意只排除本款限制。"
     externalFacts := ["基金份额或股权已经出质", "出质人拟转让已出质的权利", "出质人与质权人已协商同意本次处分"] },
   fun f => (f.pledged.and f.transfer).and f.consent.not⟩

theorem art443_equity_restriction_established_iff (f : EquityRestrictionFacts) :
    art443EquityRestriction.expected f = .established ↔
      (f.pledged = .established ∧ f.transfer = .established) ∧ f.consent = .negated := by
  unfold art443EquityRestriction
  simp only [FactStatus.and_eq_established_iff, FactStatus.not_eq_established_iff]

theorem art443_equity_restriction_negated_iff (f : EquityRestrictionFacts) :
    art443EquityRestriction.expected f = .negated ↔
      (f.pledged = .negated ∨ f.transfer = .negated) ∨ f.consent = .established := by
  unfold art443EquityRestriction
  simp only [FactStatus.and_eq_negated_iff, FactStatus.not_eq_negated_iff]

example :
    art443EquityRestriction.expected ⟨.established, .established, .negated⟩ = .established ∧
    art443EquityRestriction.expected ⟨.established, .established, .established⟩ = .negated ∧
    art443EquityRestriction.expected ⟨.established, .established, .undetermined⟩ = .undetermined ∧
    art443EquityRestriction.expected ⟨.established, .negated, .negated⟩ = .negated ∧
    art443EquityRestriction.expected ⟨.negated, .established, .negated⟩ = .negated := by
  decide

/-- 第443条。出质人应将所得价款向质权人提前清偿债务或提存。 -/
@[legal_model] structure EquityProceedsFacts where
  /-- 基金份额或股权已经出质。 -/
  pledged : FactStatus
  /-- 出质人已因转让该权利取得价款。 -/
  proceeds : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art443EquityProceeds : LegalModel (EquityProceedsFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 443 "2"
       "基金份额、股权出质后，不得转让，但是出质人与质权人协商同意的除外。出质人转让基金份额、股权所得的价款，应当向质权人提前清偿债务或者提存。"
     methods := [.literal]
     conclusion := "出质人应将所得价款向质权人提前清偿债务或提存。"
     scopeNote := "只判断价款处理义务是否触发。双方同意处分不免除此项义务。"
     externalFacts := ["基金份额或股权已经出质", "出质人已因转让该权利取得价款"] },
   fun f => f.pledged.and f.proceeds⟩

theorem art443_equity_proceeds_established_iff (f : EquityProceedsFacts) :
    art443EquityProceeds.expected f = .established ↔
      f.pledged = .established ∧ f.proceeds = .established := by
  unfold art443EquityProceeds
  simp only [FactStatus.and_eq_established_iff]

theorem art443_equity_proceeds_negated_iff (f : EquityProceedsFacts) :
    art443EquityProceeds.expected f = .negated ↔
      f.pledged = .negated ∨ f.proceeds = .negated := by
  unfold art443EquityProceeds
  simp only [FactStatus.and_eq_negated_iff]

example :
    art443EquityProceeds.expected ⟨.established, .established⟩ = .established ∧
    art443EquityProceeds.expected ⟨.established, .negated⟩ = .negated ∧
    art443EquityProceeds.expected ⟨.negated, .established⟩ = .negated ∧
    art443EquityProceeds.expected ⟨.established, .undetermined⟩ = .undetermined ∧
    art443EquityProceeds.expected ⟨.undetermined, .established⟩ = .undetermined := by
  decide

/-- 第443条列举的权益类别。 -/
@[legal_model, legal_non_action] inductive Participation where
  | fundUnit | equity
  deriving DecidableEq, Repr

@[legal_model] def ParticipationTerms : LegalModel (List Participation) :=
  ⟨{ art443EquityRegistration.reading with
     conclusion := "第443条列举的权益类别。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.fundUnit, .equity]⟩

@[legal_model] def ParticipationTermsMap : LegalModel.EnumerationMapping ParticipationTerms :=
  { entries :=
      [("基金份额", [.fundUnit]),
       ("股权", [.equity])] }

example :
    ParticipationTermsMap.decode "基金份额" = some [.fundUnit] ∧
    ParticipationTermsMap.decode "股权" = some [.equity] := by
  decide

/-- 第443条所得价款的法定用途。 -/
@[legal_model, legal_non_action] inductive EquityPayment where
  | prepayment | deposit
  deriving DecidableEq, Repr

@[legal_model] def EquityPaymentTerms : LegalModel (List EquityPayment) :=
  ⟨{ art443EquityProceeds.reading with
     conclusion := "第443条所得价款的法定用途。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.prepayment, .deposit]⟩

@[legal_model] def EquityPaymentTermsMap : LegalModel.EnumerationMapping EquityPaymentTerms :=
  { entries :=
      [("提前清偿债务", [.prepayment]),
       ("提存", [.deposit])] }

example :
    EquityPaymentTermsMap.decode "提前清偿债务" = some [.prepayment] ∧
    EquityPaymentTermsMap.decode "提存" = some [.deposit] := by
  decide

/-- 第444条。知识产权中的财产权质权自出质登记时设立。 -/
@[legal_model] structure IpRegistrationFacts where
  /-- 出质标的为可出质的注册商标专用权、专利权、著作权等知识产权中的财产权。 -/
  covered : FactStatus
  /-- 已就该权利办理出质登记。 -/
  registered : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art444IpRegistration : LegalModel (IpRegistrationFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 444 "1"
       "以注册商标专用权、专利权、著作权等知识产权中的财产权出质的，质权自办理出质登记时设立。"
     methods := [.literal]
     conclusion := "知识产权中的财产权质权自出质登记时设立。"
     scopeNote := "仅核本条设立时点，基础事实及出质资格另核。"
     externalFacts := ["出质标的为可出质的注册商标专用权、专利权、著作权等知识产权中的财产权", "已就该权利办理出质登记"] },
   fun f => f.covered.and f.registered⟩

theorem art444_ip_registration_established_iff (f : IpRegistrationFacts) :
    art444IpRegistration.expected f = .established ↔
      f.covered = .established ∧ f.registered = .established := by
  unfold art444IpRegistration
  simp only [FactStatus.and_eq_established_iff]

theorem art444_ip_registration_negated_iff (f : IpRegistrationFacts) :
    art444IpRegistration.expected f = .negated ↔
      f.covered = .negated ∨ f.registered = .negated := by
  unfold art444IpRegistration
  simp only [FactStatus.and_eq_negated_iff]

example :
    art444IpRegistration.expected ⟨.established, .established⟩ = .established ∧
    art444IpRegistration.expected ⟨.established, .negated⟩ = .negated ∧
    art444IpRegistration.expected ⟨.negated, .established⟩ = .negated ∧
    art444IpRegistration.expected ⟨.established, .undetermined⟩ = .undetermined ∧
    art444IpRegistration.expected ⟨.undetermined, .established⟩ = .undetermined := by
  decide

/-- 第444条。知识产权中的财产权出质后，未经双方协商同意不得转让或许可他人使用。 -/
@[legal_model] structure RestrictionFacts where
  /-- 知识产权中的财产权已经出质。 -/
  pledged : FactStatus
  /-- 出质人拟转让已出质的权利。 -/
  transfer : FactStatus
  /-- 出质人拟许可他人使用已出质的权利。 -/
  license : FactStatus
  /-- 出质人与质权人已协商同意本次处分。 -/
  consent : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art444Restriction : LegalModel (RestrictionFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 444 "2"
       "知识产权中的财产权出质后，出质人不得转让或者许可他人使用，但是出质人与质权人协商同意的除外。出质人转让或者许可他人使用出质的知识产权中的财产权所得的价款，应当向质权人提前清偿债务或者提存。"
     methods := [.literal]
     conclusion := "知识产权中的财产权出质后，未经双方协商同意不得转让或许可他人使用。"
     scopeNote := "同意待核时不能直接认定未经同意。双方同意只排除本款限制。"
     externalFacts := ["知识产权中的财产权已经出质", "出质人拟转让已出质的权利", "出质人拟许可他人使用已出质的权利", "出质人与质权人已协商同意本次处分"] },
   fun f => (f.pledged.and (f.transfer.or f.license)).and f.consent.not⟩

theorem art444_restriction_established_iff (f : RestrictionFacts) :
    art444Restriction.expected f = .established ↔
      (f.pledged = .established ∧ (f.transfer = .established ∨ f.license = .established)) ∧ f.consent =
        .negated := by
  unfold art444Restriction
  simp only [FactStatus.and_eq_established_iff, FactStatus.or_eq_established_iff,
        FactStatus.not_eq_established_iff]

theorem art444_restriction_negated_iff (f : RestrictionFacts) :
    art444Restriction.expected f = .negated ↔
      (f.pledged = .negated ∨ (f.transfer = .negated ∧ f.license = .negated)) ∨ f.consent = .established := by
  unfold art444Restriction
  simp only [FactStatus.and_eq_negated_iff, FactStatus.or_eq_negated_iff, FactStatus.not_eq_negated_iff]

example :
    art444Restriction.expected ⟨.established, .established, .negated, .negated⟩ = .established ∧
    art444Restriction.expected ⟨.established, .negated, .established, .negated⟩ = .established ∧
    art444Restriction.expected ⟨.established, .negated, .established, .established⟩ = .negated ∧
    art444Restriction.expected ⟨.established, .negated, .established, .undetermined⟩ = .undetermined ∧
    art444Restriction.expected ⟨.established, .negated, .negated, .negated⟩ = .negated ∧
    art444Restriction.expected ⟨.negated, .established, .established, .negated⟩ = .negated := by
  decide

/-- 第444条。出质人应将所得价款向质权人提前清偿债务或提存。 -/
@[legal_model] structure IpProceedsFacts where
  /-- 知识产权中的财产权已经出质。 -/
  pledged : FactStatus
  /-- 出质人已因转让或许可他人使用该权利取得价款。 -/
  proceeds : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art444IpProceeds : LegalModel (IpProceedsFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 444 "2"
       "知识产权中的财产权出质后，出质人不得转让或者许可他人使用，但是出质人与质权人协商同意的除外。出质人转让或者许可他人使用出质的知识产权中的财产权所得的价款，应当向质权人提前清偿债务或者提存。"
     methods := [.literal]
     conclusion := "出质人应将所得价款向质权人提前清偿债务或提存。"
     scopeNote := "只判断价款处理义务是否触发。双方同意处分不免除此项义务。"
     externalFacts := ["知识产权中的财产权已经出质", "出质人已因转让或许可他人使用该权利取得价款"] },
   fun f => f.pledged.and f.proceeds⟩

theorem art444_ip_proceeds_established_iff (f : IpProceedsFacts) :
    art444IpProceeds.expected f = .established ↔
      f.pledged = .established ∧ f.proceeds = .established := by
  unfold art444IpProceeds
  simp only [FactStatus.and_eq_established_iff]

theorem art444_ip_proceeds_negated_iff (f : IpProceedsFacts) :
    art444IpProceeds.expected f = .negated ↔
      f.pledged = .negated ∨ f.proceeds = .negated := by
  unfold art444IpProceeds
  simp only [FactStatus.and_eq_negated_iff]

example :
    art444IpProceeds.expected ⟨.established, .established⟩ = .established ∧
    art444IpProceeds.expected ⟨.established, .negated⟩ = .negated ∧
    art444IpProceeds.expected ⟨.negated, .established⟩ = .negated ∧
    art444IpProceeds.expected ⟨.established, .undetermined⟩ = .undetermined ∧
    art444IpProceeds.expected ⟨.undetermined, .established⟩ = .undetermined := by
  decide

/-- 第444条例举的知识产权。 -/
@[legal_model, legal_non_action] inductive IntellectualAsset where
  | trademark | patent | copyright
  deriving DecidableEq, Repr

@[legal_model] def IntellectualAssetTerms : LegalModel (List IntellectualAsset) :=
  ⟨{ art444IpRegistration.reading with
     conclusion := "第444条例举的知识产权。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.trademark, .patent, .copyright]⟩

@[legal_model] def IntellectualAssetTermsMap : LegalModel.EnumerationMapping IntellectualAssetTerms :=
  { entries :=
      [("注册商标专用权", [.trademark]),
       ("专利权", [.patent]),
       ("著作权", [.copyright])] }

example :
    IntellectualAssetTermsMap.decode "注册商标专用权" = some [.trademark] ∧
    IntellectualAssetTermsMap.decode "专利权" = some [.patent] ∧
    IntellectualAssetTermsMap.decode "著作权" = some [.copyright] := by
  decide

/-- 第444条限制的两种处分方式。 -/
@[legal_model, legal_non_action] inductive RestrictedUse where
  | transfer | licensing
  deriving DecidableEq, Repr

@[legal_model] def RestrictedUseTerms : LegalModel (List RestrictedUse) :=
  ⟨{ art444Restriction.reading with
     conclusion := "第444条限制的两种处分方式。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.transfer, .licensing]⟩

@[legal_model] def RestrictedUseTermsMap : LegalModel.EnumerationMapping RestrictedUseTerms :=
  { entries :=
      [("转让", [.transfer]),
       ("许可他人使用", [.licensing])] }

example :
    RestrictedUseTermsMap.decode "转让" = some [.transfer] ∧
    RestrictedUseTermsMap.decode "许可他人使用" = some [.licensing] := by
  decide

/-- 第444条所得价款的法定用途。 -/
@[legal_model, legal_non_action] inductive IpPayment where
  | prepayment | deposit
  deriving DecidableEq, Repr

@[legal_model] def IpPaymentTerms : LegalModel (List IpPayment) :=
  ⟨{ art444IpProceeds.reading with
     conclusion := "第444条所得价款的法定用途。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.prepayment, .deposit]⟩

@[legal_model] def IpPaymentTermsMap : LegalModel.EnumerationMapping IpPaymentTerms :=
  { entries :=
      [("提前清偿债务", [.prepayment]),
       ("提存", [.deposit])] }

example :
    IpPaymentTermsMap.decode "提前清偿债务" = some [.prepayment] ∧
    IpPaymentTermsMap.decode "提存" = some [.deposit] := by
  decide

/-- 第445条。应收账款质权自出质登记时设立。 -/
@[legal_model] structure ReceivableRegistrationFacts where
  /-- 出质标的为可出质的应收账款。 -/
  covered : FactStatus
  /-- 已就该权利办理出质登记。 -/
  registered : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art445ReceivableRegistration : LegalModel (ReceivableRegistrationFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 445 "1"
       "以应收账款出质的，质权自办理出质登记时设立。"
     methods := [.literal]
     conclusion := "应收账款质权自出质登记时设立。"
     scopeNote := "仅核本条设立时点，基础事实及出质资格另核。"
     externalFacts := ["出质标的为可出质的应收账款", "已就该权利办理出质登记"] },
   fun f => f.covered.and f.registered⟩

theorem art445_receivable_registration_established_iff (f : ReceivableRegistrationFacts) :
    art445ReceivableRegistration.expected f = .established ↔
      f.covered = .established ∧ f.registered = .established := by
  unfold art445ReceivableRegistration
  simp only [FactStatus.and_eq_established_iff]

theorem art445_receivable_registration_negated_iff (f : ReceivableRegistrationFacts) :
    art445ReceivableRegistration.expected f = .negated ↔
      f.covered = .negated ∨ f.registered = .negated := by
  unfold art445ReceivableRegistration
  simp only [FactStatus.and_eq_negated_iff]

example :
    art445ReceivableRegistration.expected ⟨.established, .established⟩ = .established ∧
    art445ReceivableRegistration.expected ⟨.established, .negated⟩ = .negated ∧
    art445ReceivableRegistration.expected ⟨.negated, .established⟩ = .negated ∧
    art445ReceivableRegistration.expected ⟨.established, .undetermined⟩ = .undetermined ∧
    art445ReceivableRegistration.expected ⟨.undetermined, .established⟩ = .undetermined := by
  decide

/-- 第445条。应收账款出质后，未经双方协商同意不得转让。 -/
@[legal_model] structure ReceivableRestrictionFacts where
  /-- 应收账款已经出质。 -/
  pledged : FactStatus
  /-- 出质人拟转让已出质的权利。 -/
  transfer : FactStatus
  /-- 出质人与质权人已协商同意本次处分。 -/
  consent : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art445ReceivableRestriction : LegalModel (ReceivableRestrictionFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 445 "2"
       "应收账款出质后，不得转让，但是出质人与质权人协商同意的除外。出质人转让应收账款所得的价款，应当向质权人提前清偿债务或者提存。"
     methods := [.literal]
     conclusion := "应收账款出质后，未经双方协商同意不得转让。"
     scopeNote := "同意待核时不能直接认定未经同意。双方同意只排除本款限制。"
     externalFacts := ["应收账款已经出质", "出质人拟转让已出质的权利", "出质人与质权人已协商同意本次处分"] },
   fun f => (f.pledged.and f.transfer).and f.consent.not⟩

theorem art445_receivable_restriction_established_iff (f : ReceivableRestrictionFacts) :
    art445ReceivableRestriction.expected f = .established ↔
      (f.pledged = .established ∧ f.transfer = .established) ∧ f.consent = .negated := by
  unfold art445ReceivableRestriction
  simp only [FactStatus.and_eq_established_iff, FactStatus.not_eq_established_iff]

theorem art445_receivable_restriction_negated_iff (f : ReceivableRestrictionFacts) :
    art445ReceivableRestriction.expected f = .negated ↔
      (f.pledged = .negated ∨ f.transfer = .negated) ∨ f.consent = .established := by
  unfold art445ReceivableRestriction
  simp only [FactStatus.and_eq_negated_iff, FactStatus.not_eq_negated_iff]

example :
    art445ReceivableRestriction.expected ⟨.established, .established, .negated⟩ = .established ∧
    art445ReceivableRestriction.expected ⟨.established, .established, .established⟩ = .negated ∧
    art445ReceivableRestriction.expected ⟨.established, .established, .undetermined⟩ = .undetermined ∧
    art445ReceivableRestriction.expected ⟨.established, .negated, .negated⟩ = .negated ∧
    art445ReceivableRestriction.expected ⟨.negated, .established, .negated⟩ = .negated := by
  decide

/-- 第445条。出质人应将所得价款向质权人提前清偿债务或提存。 -/
@[legal_model] structure ReceivableProceedsFacts where
  /-- 应收账款已经出质。 -/
  pledged : FactStatus
  /-- 出质人已因转让该权利取得价款。 -/
  proceeds : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art445ReceivableProceeds : LegalModel (ReceivableProceedsFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 445 "2"
       "应收账款出质后，不得转让，但是出质人与质权人协商同意的除外。出质人转让应收账款所得的价款，应当向质权人提前清偿债务或者提存。"
     methods := [.literal]
     conclusion := "出质人应将所得价款向质权人提前清偿债务或提存。"
     scopeNote := "只判断价款处理义务是否触发。双方同意处分不免除此项义务。"
     externalFacts := ["应收账款已经出质", "出质人已因转让该权利取得价款"] },
   fun f => f.pledged.and f.proceeds⟩

theorem art445_receivable_proceeds_established_iff (f : ReceivableProceedsFacts) :
    art445ReceivableProceeds.expected f = .established ↔
      f.pledged = .established ∧ f.proceeds = .established := by
  unfold art445ReceivableProceeds
  simp only [FactStatus.and_eq_established_iff]

theorem art445_receivable_proceeds_negated_iff (f : ReceivableProceedsFacts) :
    art445ReceivableProceeds.expected f = .negated ↔
      f.pledged = .negated ∨ f.proceeds = .negated := by
  unfold art445ReceivableProceeds
  simp only [FactStatus.and_eq_negated_iff]

example :
    art445ReceivableProceeds.expected ⟨.established, .established⟩ = .established ∧
    art445ReceivableProceeds.expected ⟨.established, .negated⟩ = .negated ∧
    art445ReceivableProceeds.expected ⟨.negated, .established⟩ = .negated ∧
    art445ReceivableProceeds.expected ⟨.established, .undetermined⟩ = .undetermined ∧
    art445ReceivableProceeds.expected ⟨.undetermined, .established⟩ = .undetermined := by
  decide

/-- 第445条所得价款的法定用途。 -/
@[legal_model, legal_non_action] inductive ReceivablePayment where
  | prepayment | deposit
  deriving DecidableEq, Repr

@[legal_model] def ReceivablePaymentTerms : LegalModel (List ReceivablePayment) :=
  ⟨{ art445ReceivableProceeds.reading with
     conclusion := "第445条所得价款的法定用途。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.prepayment, .deposit]⟩

@[legal_model] def ReceivablePaymentTermsMap : LegalModel.EnumerationMapping ReceivablePaymentTerms :=
  { entries :=
      [("提前清偿债务", [.prepayment]),
       ("提存", [.deposit])] }

example :
    ReceivablePaymentTermsMap.decode "提前清偿债务" = some [.prepayment] ∧
    ReceivablePaymentTermsMap.decode "提存" = some [.deposit] := by
  decide

/-- 第446条。权利质权除适用本节外，还适用本章第一节有关规定。 -/
@[legal_model] structure SupplementFacts where
  /-- 所涉担保属于权利质权。 -/
  rightsPledge : FactStatus
  /-- 所核对的本章第一节规定与本案有关。 -/
  relevant : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art446Supplement : LegalModel (SupplementFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 446 "1"
       "权利质权除适用本节规定外，适用本章第一节的有关规定。"
     methods := [.literal]
     conclusion := "权利质权除适用本节外，还适用本章第一节有关规定。"
     scopeNote := "关联性须逐条核对，不将动产质权的交付要求一概套用于登记设立的质权。"
     externalFacts := ["所涉担保属于权利质权", "所核对的本章第一节规定与本案有关"] },
   fun f => f.rightsPledge.and f.relevant⟩

theorem art446_supplement_established_iff (f : SupplementFacts) :
    art446Supplement.expected f = .established ↔
      f.rightsPledge = .established ∧ f.relevant = .established := by
  unfold art446Supplement
  simp only [FactStatus.and_eq_established_iff]

theorem art446_supplement_negated_iff (f : SupplementFacts) :
    art446Supplement.expected f = .negated ↔
      f.rightsPledge = .negated ∨ f.relevant = .negated := by
  unfold art446Supplement
  simp only [FactStatus.and_eq_negated_iff]

example :
    art446Supplement.expected ⟨.established, .established⟩ = .established ∧
    art446Supplement.expected ⟨.established, .negated⟩ = .negated ∧
    art446Supplement.expected ⟨.negated, .established⟩ = .negated ∧
    art446Supplement.expected ⟨.established, .undetermined⟩ = .undetermined := by
  decide

/-- 第440条所列出质人。 -/
@[legal_model, legal_non_action] inductive Pledgor where
  | debtor | thirdParty
  deriving DecidableEq, Repr

@[legal_model] def PledgorTerms : LegalModel (List Pledgor) :=
  ⟨{ art440Eligibility.reading with
     conclusion := "第440条所列出质人。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.debtor, .thirdParty]⟩

@[legal_model] def PledgorTermsMap : LegalModel.EnumerationMapping PledgorTerms :=
  { entries :=
      [("债务人", [.debtor]),
       ("第三人", [.thirdParty])] }

example :
    PledgorTermsMap.decode "债务人" = some [.debtor] ∧
    PledgorTermsMap.decode "第三人" = some [.thirdParty] := by
  decide

/-- 第440条第六项两类应收账款。 -/
@[legal_model, legal_non_action] inductive ReceivableTime where
  | existing | future
  deriving DecidableEq, Repr

@[legal_model] def ReceivableTimeTerms : LegalModel (List ReceivableTime) :=
  ⟨{ art440Eligibility.reading with
     conclusion := "第440条第六项两类应收账款。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.existing, .future]⟩

@[legal_model] def ReceivableTimeTermsMap : LegalModel.EnumerationMapping ReceivableTimeTerms :=
  { entries :=
      [("现有的", [.existing]),
       ("将有的", [.future])] }

example :
    ReceivableTimeTermsMap.decode "现有的" = some [.existing] ∧
    ReceivableTimeTermsMap.decode "将有的" = some [.future] := by
  decide

/-- 本款所列七类权利。 -/
@[legal_model, legal_non_action] inductive PublicityInstrument where
  | bill | note | cheque | bond | depositCertificate | warehouseReceipt | billOfLading
  deriving DecidableEq, Repr

@[legal_model] def PublicityInstrumentTerms : LegalModel (List PublicityInstrument) :=
  ⟨{ art441Publicity.reading with
     conclusion := "本款所列七类权利。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.bill, .note, .cheque, .bond, .depositCertificate, .warehouseReceipt, .billOfLading]⟩

@[legal_model] def PublicityInstrumentTermsMap : LegalModel.EnumerationMapping PublicityInstrumentTerms :=
  { entries :=
      [("汇票", [.bill]),
       ("本票", [.note]),
       ("支票", [.cheque]),
       ("债券", [.bond]),
       ("存款单", [.depositCertificate]),
       ("仓单", [.warehouseReceipt]),
       ("提单", [.billOfLading])] }

example :
    PublicityInstrumentTermsMap.decode "汇票" = some [.bill] ∧
    PublicityInstrumentTermsMap.decode "本票" = some [.note] ∧
    PublicityInstrumentTermsMap.decode "支票" = some [.cheque] ∧
    PublicityInstrumentTermsMap.decode "债券" = some [.bond] ∧
    PublicityInstrumentTermsMap.decode "存款单" = some [.depositCertificate] ∧
    PublicityInstrumentTermsMap.decode "仓单" = some [.warehouseReceipt] ∧
    PublicityInstrumentTermsMap.decode "提单" = some [.billOfLading] := by
  decide

/-- 本款所列七类权利。 -/
@[legal_model, legal_non_action] inductive CollectionInstrument where
  | bill | note | cheque | bond | depositCertificate | warehouseReceipt | billOfLading
  deriving DecidableEq, Repr

@[legal_model] def CollectionInstrumentTerms : LegalModel (List CollectionInstrument) :=
  ⟨{ art442EarlyCollection.reading with
     conclusion := "本款所列七类权利。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.bill, .note, .cheque, .bond, .depositCertificate, .warehouseReceipt, .billOfLading]⟩

@[legal_model] def CollectionInstrumentTermsMap : LegalModel.EnumerationMapping CollectionInstrumentTerms :=
  { entries :=
      [("汇票", [.bill]),
       ("本票", [.note]),
       ("支票", [.cheque]),
       ("债券", [.bond]),
       ("存款单", [.depositCertificate]),
       ("仓单", [.warehouseReceipt]),
       ("提单", [.billOfLading])] }

example :
    CollectionInstrumentTermsMap.decode "汇票" = some [.bill] ∧
    CollectionInstrumentTermsMap.decode "本票" = some [.note] ∧
    CollectionInstrumentTermsMap.decode "支票" = some [.cheque] ∧
    CollectionInstrumentTermsMap.decode "债券" = some [.bond] ∧
    CollectionInstrumentTermsMap.decode "存款单" = some [.depositCertificate] ∧
    CollectionInstrumentTermsMap.decode "仓单" = some [.warehouseReceipt] ∧
    CollectionInstrumentTermsMap.decode "提单" = some [.billOfLading] := by
  decide

/-- 第442条两种协议用途。 -/
@[legal_model, legal_non_action] inductive CollectionUse where
  | payment | deposit
  deriving DecidableEq, Repr

@[legal_model] def CollectionUseTerms : LegalModel (List CollectionUse) :=
  ⟨{ art442EarlyArrangement.reading with
     conclusion := "第442条两种协议用途。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.payment, .deposit]⟩

@[legal_model] def CollectionUseTermsMap : LegalModel.EnumerationMapping CollectionUseTerms :=
  { entries :=
      [("提前清偿债务", [.payment]),
       ("提存", [.deposit])] }

example :
    CollectionUseTermsMap.decode "提前清偿债务" = some [.payment] ∧
    CollectionUseTermsMap.decode "提存" = some [.deposit] := by
  decide

/-- 凭证存否待核且两种公示结果相反时，不任选一种结论。 -/
theorem publicity_disagreement (d r : FactStatus) (hne : d ≠ r) :
    art441Publicity.expected ⟨.undetermined, d, r, .negated⟩ = .undetermined := by
  cases d <;> cases r <;> first | decide | exact (hne rfl).elim

/-- 双方同意许可，出质人实际取得许可价款时，仍应按本款处理。 -/
example :
    art444Restriction.expected ⟨.established, .negated, .established, .established⟩ = .negated ∧
    art444IpProceeds.expected ⟨.established, .established⟩ = .established := by
  decide

-- 核对条款定位及辅助依据。
example :
    [art440Eligibility.reading,
     art441Publicity.reading,
     art442EarlyCollection.reading,
     art442EarlyArrangement.reading,
     art443EquityRegistration.reading,
     art443EquityRestriction.reading,
     art443EquityProceeds.reading,
     art444IpRegistration.reading,
     art444Restriction.reading,
     art444IpProceeds.reading,
     art445ReceivableRegistration.reading,
     art445ReceivableRestriction.reading,
     art445ReceivableProceeds.reading,
     art446Supplement.reading].map
      (fun r => ((r.source.provision.article.base, r.source.provision.paragraph),
        r.supporting.map (fun s => (s.source.provision.article.base, s.source.provision.paragraph)))) =
      [((440, "1"), []),
       ((441, "1"), []),
       ((442, "1"), []),
       ((442, "1"), []),
       ((443, "1"), []),
       ((443, "2"), []),
       ((443, "2"), []),
       ((444, "1"), []),
       ((444, "2"), []),
       ((444, "2"), []),
       ((445, "1"), []),
       ((445, "2"), []),
       ((445, "2"), []),
       ((446, "1"), [])] := rfl

end CnLaw.Semantics.CivilCommercial.Property.PledgeOfRights
