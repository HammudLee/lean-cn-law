import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization
import CnLaw.Semantics.Constitution.StateInstitutions.Organizations

/-!
# 《民法典》第224至232条 · 动产交付、物权取得与处分登记

《中华人民共和国民法典》于 2020 年 5 月 28 日通过，2021 年 1 月 1 日施行。
法源见 corpus/civil_code_property.md。
各项判断以同一核查时点为准。分别核对动产交付规则、对抗限制、其他物权变动原因和处分登记障碍。
-/

namespace CnLaw.Semantics.CivilCommercial.Property.DeliveryAndAcquisition

open CnLaw CnLaw.Organization

/-- 第224条。一般情形下，动产物权设立或转让自交付时生效。 -/
@[legal_model] structure DeliveryFacts where
  /-- 涉及动产物权设立或转让。 -/
  movable : FactStatus
  /-- 截至核查时已完成法律要求的交付。 -/
  delivered : FactStatus
  /-- 法律对本次生效时点另有规定。 -/
  exceptionApplies : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art224Delivery : LegalModel (DeliveryFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 224 "1"
       "动产物权的设立和转让，自交付时发生效力，但是法律另有规定的除外。"
     methods := [.literal]
     conclusion := "一般情形下，动产物权设立或转让自交付时生效。"
     scopeNote := "其余生效要件另核。适用特别规定时只排除这条一般路径。"
     externalFacts := ["涉及动产物权设立或转让", "截至核查时已完成法律要求的交付", "法律对本次生效时点另有规定"] },
   fun f => (f.movable.and f.delivered).and f.exceptionApplies.not⟩

theorem art224_delivery_established_iff (f : DeliveryFacts) :
    art224Delivery.expected f = .established ↔
      (f.movable = .established ∧ f.delivered = .established) ∧ f.exceptionApplies = .negated := by
  unfold art224Delivery
  simp only [FactStatus.and_eq_established_iff, FactStatus.not_eq_established_iff]

theorem art224_delivery_negated_iff (f : DeliveryFacts) :
    art224Delivery.expected f = .negated ↔
      (f.movable = .negated ∨ f.delivered = .negated) ∨ f.exceptionApplies = .established := by
  unfold art224Delivery
  simp only [FactStatus.and_eq_negated_iff, FactStatus.not_eq_negated_iff]

example :
    art224Delivery.expected ⟨.established, .established, .negated⟩ = .established ∧
    art224Delivery.expected ⟨.established, .established, .established⟩ = .negated ∧
    art224Delivery.expected ⟨.established, .established, .undetermined⟩ = .undetermined ∧
    art224Delivery.expected ⟨.established, .negated, .negated⟩ = .negated ∧
    art224Delivery.expected ⟨.negated, .established, .negated⟩ = .negated := by
  decide

/-- 第225条。特殊动产物权变动未经登记，不得对抗善意第三人。 -/
@[legal_model] structure OppositionBarFacts where
  /-- 涉及船舶、航空器或机动车等特殊动产的物权变动。 -/
  special : FactStatus
  /-- 该变动已登记。 -/
  registered : FactStatus
  /-- 相对人属于本条保护的善意第三人。 -/
  protectedParty : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art225OppositionBar : LegalModel (OppositionBarFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 225 "1"
       "船舶、航空器和机动车等的物权的设立、变更、转让和消灭，未经登记，不得对抗善意第三人。"
     methods := [.literal]
     conclusion := "特殊动产物权变动未经登记，不得对抗善意第三人。"
     scopeNote := "只核本条的对抗障碍。第三人资格另核，排除障碍也不保证对抗成功。"
     externalFacts := ["涉及船舶、航空器或机动车等特殊动产的物权变动", "该变动已登记", "相对人属于本条保护的善意第三人"] },
   fun f => (f.special.and f.registered.not).and f.protectedParty⟩

theorem art225_opposition_bar_established_iff (f : OppositionBarFacts) :
    art225OppositionBar.expected f = .established ↔
      (f.special = .established ∧ f.registered = .negated) ∧ f.protectedParty = .established := by
  unfold art225OppositionBar
  simp only [FactStatus.and_eq_established_iff, FactStatus.not_eq_established_iff]

theorem art225_opposition_bar_negated_iff (f : OppositionBarFacts) :
    art225OppositionBar.expected f = .negated ↔
      (f.special = .negated ∨ f.registered = .established) ∨ f.protectedParty = .negated := by
  unfold art225OppositionBar
  simp only [FactStatus.and_eq_negated_iff, FactStatus.not_eq_negated_iff]

example :
    art225OppositionBar.expected ⟨.established, .negated, .established⟩ = .established ∧
    art225OppositionBar.expected ⟨.established, .established, .established⟩ = .negated ∧
    art225OppositionBar.expected ⟨.established, .negated, .undetermined⟩ = .undetermined ∧
    art225OppositionBar.expected ⟨.established, .negated, .negated⟩ = .negated ∧
    art225OppositionBar.expected ⟨.established, .undetermined, .established⟩ = .undetermined := by
  decide

/-- 第226条。权利人事先已占有动产的，物权自民事法律行为生效时发生效力。 -/
@[legal_model] structure PriorPossessionFacts where
  /-- 动产物权设立或转让前权利人已占有该动产。 -/
  alreadyHeld : FactStatus
  /-- 相关民事法律行为已生效。 -/
  actEffective : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art226PriorPossession : LegalModel (PriorPossessionFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 226 "1"
       "动产物权设立和转让前，权利人已经占有该动产的，物权自民事法律行为生效时发生效力。"
     methods := [.literal]
     conclusion := "权利人事先已占有动产的，物权自民事法律行为生效时发生效力。"
     scopeNote := "事后才取得占有不满足此项前提。"
     externalFacts := ["动产物权设立或转让前权利人已占有该动产", "相关民事法律行为已生效"] },
   fun f => f.alreadyHeld.and f.actEffective⟩

theorem art226_prior_possession_established_iff (f : PriorPossessionFacts) :
    art226PriorPossession.expected f = .established ↔
      f.alreadyHeld = .established ∧ f.actEffective = .established := by
  unfold art226PriorPossession
  simp only [FactStatus.and_eq_established_iff]

theorem art226_prior_possession_negated_iff (f : PriorPossessionFacts) :
    art226PriorPossession.expected f = .negated ↔
      f.alreadyHeld = .negated ∨ f.actEffective = .negated := by
  unfold art226PriorPossession
  simp only [FactStatus.and_eq_negated_iff]

example :
    art226PriorPossession.expected ⟨.established, .established⟩ = .established ∧
    art226PriorPossession.expected ⟨.established, .negated⟩ = .negated ∧
    art226PriorPossession.expected ⟨.negated, .established⟩ = .negated ∧
    art226PriorPossession.expected ⟨.established, .undetermined⟩ = .undetermined ∧
    art226PriorPossession.expected ⟨.undetermined, .established⟩ = .undetermined := by
  decide

/-- 第227条。第三人先占有动产时，交付义务人可用转让返还原物请求权代替交付。 -/
@[legal_model] structure SubstitutionFacts where
  /-- 动产物权设立或转让前第三人已占有该动产。 -/
  thirdPartyHeld : FactStatus
  /-- 拟转让请求权者负有交付义务。 -/
  obligor : FactStatus
  /-- 已将请求该第三人返还原物的权利有效转让给受让人。 -/
  claimAssigned : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art227Substitution : LegalModel (SubstitutionFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 227 "1"
       "动产物权设立和转让前，第三人占有该动产的，负有交付义务的人可以通过转让请求第三人返还原物的权利代替交付。"
     methods := [.literal]
     conclusion := "第三人先占有动产时，交付义务人可用转让返还原物请求权代替交付。"
     scopeNote := "核对是否已完成这一替代方式。只提出返还请求不能代替转让请求权。"
     externalFacts := ["动产物权设立或转让前第三人已占有该动产", "拟转让请求权者负有交付义务", "已将请求该第三人返还原物的权利有效转让给受让人"] },
   fun f => (f.thirdPartyHeld.and f.obligor).and f.claimAssigned⟩

theorem art227_substitution_established_iff (f : SubstitutionFacts) :
    art227Substitution.expected f = .established ↔
      (f.thirdPartyHeld = .established ∧ f.obligor = .established) ∧ f.claimAssigned = .established := by
  unfold art227Substitution
  simp only [FactStatus.and_eq_established_iff]

theorem art227_substitution_negated_iff (f : SubstitutionFacts) :
    art227Substitution.expected f = .negated ↔
      (f.thirdPartyHeld = .negated ∨ f.obligor = .negated) ∨ f.claimAssigned = .negated := by
  unfold art227Substitution
  simp only [FactStatus.and_eq_negated_iff]

example :
    art227Substitution.expected ⟨.established, .established, .established⟩ = .established ∧
    art227Substitution.expected ⟨.established, .established, .negated⟩ = .negated ∧
    art227Substitution.expected ⟨.established, .established, .undetermined⟩ = .undetermined ∧
    art227Substitution.expected ⟨.established, .negated, .established⟩ = .negated ∧
    art227Substitution.expected ⟨.negated, .established, .established⟩ = .negated := by
  decide

/-- 第228条。转让动产物权并约定由出让人继续占有时，物权自该约定生效时发生效力。 -/
@[legal_model] structure RetainedPossessionFacts where
  /-- 本次为动产物权转让。 -/
  transfer : FactStatus
  /-- 双方约定由出让人继续占有该动产。 -/
  continued : FactStatus
  /-- 继续占有的约定已生效。 -/
  agreementEffective : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art228RetainedPossession : LegalModel (RetainedPossessionFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 228 "1"
       "动产物权转让时，当事人又约定由出让人继续占有该动产的，物权自该约定生效时发生效力。"
     methods := [.literal]
     conclusion := "转让动产物权并约定由出让人继续占有时，物权自该约定生效时发生效力。"
     scopeNote := "单有继续占有事实不能替代双方约定。"
     externalFacts := ["本次为动产物权转让", "双方约定由出让人继续占有该动产", "继续占有的约定已生效"] },
   fun f => (f.transfer.and f.continued).and f.agreementEffective⟩

theorem art228_retained_possession_established_iff (f : RetainedPossessionFacts) :
    art228RetainedPossession.expected f = .established ↔
      (f.transfer = .established ∧ f.continued = .established) ∧ f.agreementEffective = .established := by
  unfold art228RetainedPossession
  simp only [FactStatus.and_eq_established_iff]

theorem art228_retained_possession_negated_iff (f : RetainedPossessionFacts) :
    art228RetainedPossession.expected f = .negated ↔
      (f.transfer = .negated ∨ f.continued = .negated) ∨ f.agreementEffective = .negated := by
  unfold art228RetainedPossession
  simp only [FactStatus.and_eq_negated_iff]

example :
    art228RetainedPossession.expected ⟨.established, .established, .established⟩ = .established ∧
    art228RetainedPossession.expected ⟨.established, .established, .negated⟩ = .negated ∧
    art228RetainedPossession.expected ⟨.established, .established, .undetermined⟩ = .undetermined ∧
    art228RetainedPossession.expected ⟨.established, .negated, .established⟩ = .negated ∧
    art228RetainedPossession.expected ⟨.negated, .established, .established⟩ = .negated := by
  decide

/-- 第229条。直接导致物权变动的法律文书或征收决定等自生效时引起变动。 -/
@[legal_model] structure InstrumentFacts where
  /-- 属于人民法院、仲裁机构的法律文书或人民政府征收决定等法定依据。 -/
  qualifying : FactStatus
  /-- 该依据的内容直接导致所涉物权变动。 -/
  changesRight : FactStatus
  /-- 该文书或决定等已生效。 -/
  effective : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art229Instrument : LegalModel (InstrumentFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 229 "1"
       "因人民法院、仲裁机构的法律文书或者人民政府的征收决定等，导致物权设立、变更、转让或者消灭的，自法律文书或者征收决定等生效时发生效力。"
     methods := [.literal]
     conclusion := "直接导致物权变动的法律文书或征收决定等自生效时引起变动。"
     scopeNote := "只确认原有权利、未改变物权关系的文书不触发本条。"
     externalFacts := ["属于人民法院、仲裁机构的法律文书或人民政府征收决定等法定依据", "该依据的内容直接导致所涉物权变动", "该文书或决定等已生效"] },
   fun f => (f.qualifying.and f.changesRight).and f.effective⟩

theorem art229_instrument_established_iff (f : InstrumentFacts) :
    art229Instrument.expected f = .established ↔
      (f.qualifying = .established ∧ f.changesRight = .established) ∧ f.effective = .established := by
  unfold art229Instrument
  simp only [FactStatus.and_eq_established_iff]

theorem art229_instrument_negated_iff (f : InstrumentFacts) :
    art229Instrument.expected f = .negated ↔
      (f.qualifying = .negated ∨ f.changesRight = .negated) ∨ f.effective = .negated := by
  unfold art229Instrument
  simp only [FactStatus.and_eq_negated_iff]

example :
    art229Instrument.expected ⟨.established, .established, .established⟩ = .established ∧
    art229Instrument.expected ⟨.established, .negated, .established⟩ = .negated ∧
    art229Instrument.expected ⟨.established, .established, .negated⟩ = .negated ∧
    art229Instrument.expected ⟨.established, .undetermined, .established⟩ = .undetermined ∧
    art229Instrument.expected ⟨.negated, .established, .established⟩ = .negated := by
  decide

/-- 第230条。因继承取得物权的，取得时点为继承开始时。 -/
@[legal_model] structure InheritanceFacts where
  /-- 本案当事人就该物权具备继承取得的实体条件。 -/
  inherits : FactStatus
  /-- 该继承已经开始。 -/
  started : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art230Inheritance : LegalModel (InheritanceFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 230 "1"
       "因继承取得物权的，自继承开始时发生效力。"
     methods := [.literal]
     conclusion := "因继承取得物权的，取得时点为继承开始时。"
     scopeNote := "继承人资格、遗产范围与放弃继承等另核，后续处分登记不参与本项判断。"
     externalFacts := ["本案当事人就该物权具备继承取得的实体条件", "该继承已经开始"] },
   fun f => f.inherits.and f.started⟩

theorem art230_inheritance_established_iff (f : InheritanceFacts) :
    art230Inheritance.expected f = .established ↔
      f.inherits = .established ∧ f.started = .established := by
  unfold art230Inheritance
  simp only [FactStatus.and_eq_established_iff]

theorem art230_inheritance_negated_iff (f : InheritanceFacts) :
    art230Inheritance.expected f = .negated ↔
      f.inherits = .negated ∨ f.started = .negated := by
  unfold art230Inheritance
  simp only [FactStatus.and_eq_negated_iff]

example :
    art230Inheritance.expected ⟨.established, .established⟩ = .established ∧
    art230Inheritance.expected ⟨.established, .negated⟩ = .negated ∧
    art230Inheritance.expected ⟨.negated, .established⟩ = .negated ∧
    art230Inheritance.expected ⟨.established, .undetermined⟩ = .undetermined ∧
    art230Inheritance.expected ⟨.undetermined, .established⟩ = .undetermined := by
  decide

/-- 第231条。因事实行为设立或消灭物权，以事实行为成就为准。 -/
@[legal_model] structure FactualActFacts where
  /-- 属于合法建造、拆除房屋等事实行为。 -/
  qualifying : FactStatus
  /-- 该事实行为足以设立或消灭物权。 -/
  createsOrEnds : FactStatus
  /-- 该事实行为已成就。 -/
  completed : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art231FactualAct : LegalModel (FactualActFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 231 "1"
       "因合法建造、拆除房屋等事实行为设立或者消灭物权的，自事实行为成就时发生效力。"
     methods := [.literal]
     conclusion := "因事实行为设立或消灭物权，以事实行为成就为准。"
     scopeNote := "开工本身不能证明建造已经成就，具体成就标准另核。"
     externalFacts := ["属于合法建造、拆除房屋等事实行为", "该事实行为足以设立或消灭物权", "该事实行为已成就"] },
   fun f => (f.qualifying.and f.createsOrEnds).and f.completed⟩

theorem art231_factual_act_established_iff (f : FactualActFacts) :
    art231FactualAct.expected f = .established ↔
      (f.qualifying = .established ∧ f.createsOrEnds = .established) ∧ f.completed = .established := by
  unfold art231FactualAct
  simp only [FactStatus.and_eq_established_iff]

theorem art231_factual_act_negated_iff (f : FactualActFacts) :
    art231FactualAct.expected f = .negated ↔
      (f.qualifying = .negated ∨ f.createsOrEnds = .negated) ∨ f.completed = .negated := by
  unfold art231FactualAct
  simp only [FactStatus.and_eq_negated_iff]

example :
    art231FactualAct.expected ⟨.established, .established, .established⟩ = .established ∧
    art231FactualAct.expected ⟨.established, .established, .negated⟩ = .negated ∧
    art231FactualAct.expected ⟨.established, .undetermined, .established⟩ = .undetermined ∧
    art231FactualAct.expected ⟨.negated, .established, .established⟩ = .negated ∧
    art231FactualAct.expected ⟨.established, .negated, .established⟩ = .negated := by
  decide

/-- 第232条。处分依本节享有的不动产物权，依法需要登记而未登记的，不发生物权效力。 -/
@[legal_model] structure DispositionBarFacts where
  /-- 所处分的不动产物权依第229至231条享有。 -/
  sectionRight : FactStatus
  /-- 法律要求为此次处分办理登记。 -/
  required : FactStatus
  /-- 此次处分已依法登记。 -/
  registered : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art232DispositionBar : LegalModel (DispositionBarFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 232 "1"
       "处分依照本节规定享有的不动产物权，依照法律规定需要办理登记的，未经登记，不发生物权效力。"
     methods := [.literal]
     conclusion := "处分依本节享有的不动产物权，依法需要登记而未登记的，不发生物权效力。"
     scopeNote := "只核处分的物权效力障碍，不判断合同效力，也不倒推原物权不存在。"
     externalFacts := ["所处分的不动产物权依第229至231条享有", "法律要求为此次处分办理登记", "此次处分已依法登记"] },
   fun f => (f.sectionRight.and f.required).and f.registered.not⟩

theorem art232_disposition_bar_established_iff (f : DispositionBarFacts) :
    art232DispositionBar.expected f = .established ↔
      (f.sectionRight = .established ∧ f.required = .established) ∧ f.registered = .negated := by
  unfold art232DispositionBar
  simp only [FactStatus.and_eq_established_iff, FactStatus.not_eq_established_iff]

theorem art232_disposition_bar_negated_iff (f : DispositionBarFacts) :
    art232DispositionBar.expected f = .negated ↔
      (f.sectionRight = .negated ∨ f.required = .negated) ∨ f.registered = .established := by
  unfold art232DispositionBar
  simp only [FactStatus.and_eq_negated_iff, FactStatus.not_eq_negated_iff]

example :
    art232DispositionBar.expected ⟨.established, .established, .negated⟩ = .established ∧
    art232DispositionBar.expected ⟨.established, .established, .established⟩ = .negated ∧
    art232DispositionBar.expected ⟨.established, .established, .undetermined⟩ = .undetermined ∧
    art232DispositionBar.expected ⟨.established, .negated, .negated⟩ = .negated ∧
    art232DispositionBar.expected ⟨.negated, .established, .negated⟩ = .negated := by
  decide

/-- 固定为依法须登记的继承房产处分。即使登记待核，原取得仍可独立确定。 -/
theorem inheritance_and_later_disposition (f : InheritanceFacts) (registered : FactStatus)
    (h : art230Inheritance.expected f = .established) :
    art232DispositionBar.expected ⟨art230Inheritance.expected f, .established, registered⟩ =
      registered.not := by
  rw [h]
  cases registered <;> decide

example :
    art230Inheritance.expected ⟨.established, .established⟩ = .established ∧
    art232DispositionBar.expected ⟨.established, .established, .negated⟩ = .established := by
  decide

/-- 第224条的物权变动类型。 -/
@[legal_model, legal_non_action] inductive DeliveryEffect where
  | creation | transfer
  deriving DecidableEq, Repr

@[legal_model] def DeliveryEffectTerms : LegalModel (List DeliveryEffect) :=
  ⟨{ art224Delivery.reading with
     conclusion := "第224条的物权变动类型。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.creation, .transfer]⟩

@[legal_model] def DeliveryEffectTermsMap : LegalModel.EnumerationMapping DeliveryEffectTerms :=
  { entries :=
      [("设立", [.creation]),
       ("转让", [.transfer])] }

example :
    DeliveryEffectTermsMap.decode "设立" = some [.creation] ∧
    DeliveryEffectTermsMap.decode "转让" = some [.transfer] := by
  decide

/-- 第225条例举的动产。 -/
@[legal_model, legal_non_action] inductive SpecialMovable where
  | vessel | aircraft | motorVehicle
  deriving DecidableEq, Repr

@[legal_model] def SpecialMovableTerms : LegalModel (List SpecialMovable) :=
  ⟨{ art225OppositionBar.reading with
     conclusion := "第225条例举的动产。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.vessel, .aircraft, .motorVehicle]⟩

@[legal_model] def SpecialMovableTermsMap : LegalModel.EnumerationMapping SpecialMovableTerms :=
  { entries :=
      [("船舶", [.vessel]),
       ("航空器", [.aircraft]),
       ("机动车", [.motorVehicle])] }

example :
    SpecialMovableTermsMap.decode "船舶" = some [.vessel] ∧
    SpecialMovableTermsMap.decode "航空器" = some [.aircraft] ∧
    SpecialMovableTermsMap.decode "机动车" = some [.motorVehicle] := by
  decide

/-- 第225条的物权变动类型。 -/
@[legal_model, legal_non_action] inductive SpecialChange where
  | creation | variation | transfer | extinction
  deriving DecidableEq, Repr

@[legal_model] def SpecialChangeTerms : LegalModel (List SpecialChange) :=
  ⟨{ art225OppositionBar.reading with
     conclusion := "第225条的物权变动类型。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.creation, .variation, .transfer, .extinction]⟩

@[legal_model] def SpecialChangeTermsMap : LegalModel.EnumerationMapping SpecialChangeTerms :=
  { entries :=
      [("设立", [.creation]),
       ("变更", [.variation]),
       ("转让", [.transfer]),
       ("消灭", [.extinction])] }

example :
    SpecialChangeTermsMap.decode "设立" = some [.creation] ∧
    SpecialChangeTermsMap.decode "变更" = some [.variation] ∧
    SpecialChangeTermsMap.decode "转让" = some [.transfer] ∧
    SpecialChangeTermsMap.decode "消灭" = some [.extinction] := by
  decide

/-- 第229条例举的机构。 -/
@[legal_model, legal_non_action] inductive InstrumentOrigin where
  | court | arbitralBody | government
  deriving DecidableEq, Repr

@[legal_model] def InstrumentOriginTerms : LegalModel (List InstrumentOrigin) :=
  ⟨{ art229Instrument.reading with
     conclusion := "第229条例举的机构。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.court, .arbitralBody, .government]⟩

@[legal_model] def InstrumentOriginTermsMap : LegalModel.EnumerationMapping InstrumentOriginTerms :=
  { entries :=
      [("人民法院", [.court]),
       ("仲裁机构", [.arbitralBody]),
       ("人民政府", [.government])] }

/-- 第229条的法院指人民法院这一机关类别，不预设法院层级或具体管辖。 -/
@[legal_model, legal_organization_use] def instrumentOriginRefs :
    OrganizationReferences InstrumentOriginTermsMap :=
  ⟨fun
    | .court => some (.organizationType CnLaw.Semantics.OrganizationAuthority.peopleCourtType)
    | .arbitralBody | .government => none⟩

example :
    instrumentOriginRefs.referent .court =
      some (.organizationType CnLaw.Semantics.OrganizationAuthority.peopleCourtType) := rfl

example :
    InstrumentOriginTermsMap.decode "人民法院" = some [.court] ∧
    InstrumentOriginTermsMap.decode "仲裁机构" = some [.arbitralBody] ∧
    InstrumentOriginTermsMap.decode "人民政府" = some [.government] := by
  decide

/-- 第229条的物权变动类型。 -/
@[legal_model, legal_non_action] inductive InstrumentEffect where
  | creation | variation | transfer | extinction
  deriving DecidableEq, Repr

@[legal_model] def InstrumentEffectTerms : LegalModel (List InstrumentEffect) :=
  ⟨{ art229Instrument.reading with
     conclusion := "第229条的物权变动类型。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.creation, .variation, .transfer, .extinction]⟩

@[legal_model] def InstrumentEffectTermsMap : LegalModel.EnumerationMapping InstrumentEffectTerms :=
  { entries :=
      [("设立", [.creation]),
       ("变更", [.variation]),
       ("转让", [.transfer]),
       ("消灭", [.extinction])] }

example :
    InstrumentEffectTermsMap.decode "设立" = some [.creation] ∧
    InstrumentEffectTermsMap.decode "变更" = some [.variation] ∧
    InstrumentEffectTermsMap.decode "转让" = some [.transfer] ∧
    InstrumentEffectTermsMap.decode "消灭" = some [.extinction] := by
  decide

/-- 第231条的两类效果。 -/
@[legal_model, legal_non_action] inductive FactualEffect where
  | creation | extinction
  deriving DecidableEq, Repr

@[legal_model] def FactualEffectTerms : LegalModel (List FactualEffect) :=
  ⟨{ art231FactualAct.reading with
     conclusion := "第231条的两类效果。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.creation, .extinction]⟩

@[legal_model] def FactualEffectTermsMap : LegalModel.EnumerationMapping FactualEffectTerms :=
  { entries :=
      [("设立", [.creation]),
       ("消灭", [.extinction])] }

example :
    FactualEffectTermsMap.decode "设立" = some [.creation] ∧
    FactualEffectTermsMap.decode "消灭" = some [.extinction] := by
  decide

/-- 第231条例举的事实行为。 -/
@[legal_model, legal_non_action] inductive FactualExample where
  | construction | demolition
  deriving DecidableEq, Repr

@[legal_model] def FactualExampleTerms : LegalModel (List FactualExample) :=
  ⟨{ art231FactualAct.reading with
     conclusion := "第231条例举的事实行为。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.construction, .demolition]⟩

@[legal_model] def FactualExampleTermsMap : LegalModel.EnumerationMapping FactualExampleTerms :=
  { entries :=
      [("合法建造", [.construction]),
       ("拆除房屋", [.demolition])] }

example :
    FactualExampleTermsMap.decode "合法建造" = some [.construction] ∧
    FactualExampleTermsMap.decode "拆除房屋" = some [.demolition] := by
  decide

-- 核对条款定位及辅助依据。
example :
    [art224Delivery.reading,
     art225OppositionBar.reading,
     art226PriorPossession.reading,
     art227Substitution.reading,
     art228RetainedPossession.reading,
     art229Instrument.reading,
     art230Inheritance.reading,
     art231FactualAct.reading,
     art232DispositionBar.reading].map
      (fun r => ((r.source.provision.article.base, r.source.provision.paragraph),
        r.supporting.map (fun s => (s.source.provision.article.base, s.source.provision.paragraph)))) =
      [((224, "1"), []),
       ((225, "1"), []),
       ((226, "1"), []),
       ((227, "1"), []),
       ((228, "1"), []),
       ((229, "1"), []),
       ((230, "1"), []),
       ((231, "1"), []),
       ((232, "1"), [])] := rfl

end CnLaw.Semantics.CivilCommercial.Property.DeliveryAndAcquisition
