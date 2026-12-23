import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《民法典》第353至357条 · 建设用地使用权处分和房地联动

《中华人民共和国民法典》于 2020 年 5 月 28 日通过，2021 年 1 月 1 日施行。
法源见 corpus/civil_code_property.md。
分开判断处分权限、书面合同要求、约定期限上限、申请变更登记义务以及土地与建筑物一并处分的范围。
-/

namespace CnLaw.Semantics.CivilCommercial.Property.ConstructionLandDisposition

open CnLaw CnLaw.Organization

/-- 第353条。除法律另有规定外，建设用地使用权人可依法处分该权利。 -/
@[legal_model] structure AuthorityFacts where
  /-- 处分人是建设用地使用权人。 -/
  holder : FactStatus
  /-- 拟将该权利转让、互换、出资或赠与。 -/
  fourModes : FactStatus
  /-- 拟抵押该权利。 -/
  mortgage : FactStatus
  /-- 法律另有规定排除本项一般权限。 -/
  special : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art353Authority : LegalModel (AuthorityFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 353 "1"
       "建设用地使用权人有权将建设用地使用权转让、互换、出资、赠与或者抵押，但是法律另有规定的除外。"
     methods := [.literal]
     conclusion := "除法律另有规定外，建设用地使用权人可依法处分该权利。"
     scopeNote := "只核本条列举的五种方式。未确定有无例外时，不能推定没有例外。"
     externalFacts := ["处分人是建设用地使用权人", "拟将该权利转让、互换、出资或赠与", "拟抵押该权利", "法律另有规定排除本项一般权限"] },
   fun f => (f.holder.and (f.fourModes.or f.mortgage)).and f.special.not⟩

theorem art353_authority_established_iff (f : AuthorityFacts) :
    art353Authority.expected f = .established ↔
      (f.holder = .established ∧ (f.fourModes = .established ∨ f.mortgage = .established)) ∧ f.special =
        .negated := by
  unfold art353Authority
  simp only [FactStatus.and_eq_established_iff, FactStatus.or_eq_established_iff,
        FactStatus.not_eq_established_iff]

theorem art353_authority_negated_iff (f : AuthorityFacts) :
    art353Authority.expected f = .negated ↔
      (f.holder = .negated ∨ (f.fourModes = .negated ∧ f.mortgage = .negated)) ∨ f.special = .established := by
  unfold art353Authority
  simp only [FactStatus.and_eq_negated_iff, FactStatus.or_eq_negated_iff, FactStatus.not_eq_negated_iff]

example :
    art353Authority.expected ⟨.established, .established, .negated, .negated⟩ = .established ∧
    art353Authority.expected ⟨.established, .negated, .established, .negated⟩ = .established ∧
    art353Authority.expected ⟨.established, .established, .negated, .established⟩ = .negated ∧
    art353Authority.expected ⟨.established, .negated, .established, .undetermined⟩ = .undetermined ∧
    art353Authority.expected ⟨.established, .negated, .negated, .negated⟩ = .negated ∧
    art353Authority.expected ⟨.negated, .established, .negated, .negated⟩ = .negated := by
  decide

/-- 第354条。五种处分均要求当事人以书面形式订立相应合同。 -/
@[legal_model] structure WritingFacts where
  /-- 建设用地使用权发生转让、互换、出资或赠与。 -/
  fourModes : FactStatus
  /-- 以建设用地使用权抵押。 -/
  mortgage : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art354Writing : LegalModel (WritingFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 354 "1"
       "建设用地使用权转让、互换、出资、赠与或者抵押的，当事人应当采用书面形式订立相应的合同。使用期限由当事人约定，但是不得超过建设用地使用权的剩余期限。"
     methods := [.literal]
     conclusion := "五种处分均要求当事人以书面形式订立相应合同。"
     scopeNote := "仅核书面要求是否适用，未采用书面形式的法律后果另核。"
     externalFacts := ["建设用地使用权发生转让、互换、出资或赠与", "以建设用地使用权抵押"] },
   fun f => f.fourModes.or f.mortgage⟩

theorem art354_writing_established_iff (f : WritingFacts) :
    art354Writing.expected f = .established ↔
      f.fourModes = .established ∨ f.mortgage = .established := by
  unfold art354Writing
  simp only [FactStatus.or_eq_established_iff]

theorem art354_writing_negated_iff (f : WritingFacts) :
    art354Writing.expected f = .negated ↔
      f.fourModes = .negated ∧ f.mortgage = .negated := by
  unfold art354Writing
  simp only [FactStatus.or_eq_negated_iff]

example :
    art354Writing.expected ⟨.established, .negated⟩ = .established ∧
    art354Writing.expected ⟨.negated, .established⟩ = .established ∧
    art354Writing.expected ⟨.negated, .negated⟩ = .negated ∧
    art354Writing.expected ⟨.negated, .undetermined⟩ = .undetermined ∧
    art354Writing.expected ⟨.established, .undetermined⟩ = .established ∧
    art354Writing.expected ⟨.undetermined, .established⟩ = .established := by
  decide

/-- 两个期限须已查明，按同一起点、同一精确单位表示。 -/
@[legal_model] structure TermFacts where
  /-- 当事人约定的使用期限。 -/
  agreed : Nat
  /-- 对应建设用地使用权的剩余期限。 -/
  remaining : Nat
  deriving DecidableEq, Repr

@[legal_model] def art354Term : LegalModel (TermFacts → FactStatus) :=
  ⟨{ art354Writing.reading with
     conclusion := "约定的使用期限不得超过建设用地使用权的剩余期限。"
     scopeNote := "限于本条五种处分，期限已按同一口径查明。只核上限，不判断约定的其他效力。"
     externalFacts := ["约定使用期限", "建设用地使用权剩余期限"] },
   fun f => FactStatus.ofBool (decide (f.agreed ≤ f.remaining))⟩

theorem art354_term_established_iff (f : TermFacts) :
    art354Term.expected f = .established ↔ f.agreed ≤ f.remaining := by
  unfold art354Term
  simp only [FactStatus.ofBool_eq_established_iff, decide_eq_true_eq]

theorem art354_term_negated_iff (f : TermFacts) :
    art354Term.expected f = .negated ↔ f.remaining < f.agreed := by
  unfold art354Term
  simp only [FactStatus.ofBool_eq_negated_iff, decide_eq_false_iff_not, Nat.not_le]

theorem term_boundary (n : Nat) :
    art354Term.expected ⟨n, n⟩ = .established ∧
    art354Term.expected ⟨n + 1, n⟩ = .negated := by
  rw [art354_term_established_iff, art354_term_negated_iff]
  exact ⟨Nat.le_refl n, Nat.lt_succ_self n⟩

example :
    art354Term.expected ⟨9, 10⟩ = .established ∧
    art354Term.expected ⟨10, 10⟩ = .established ∧
    art354Term.expected ⟨11, 10⟩ = .negated := by
  decide

/-- 第355条。建设用地使用权转让、互换、出资或赠与的，应当申请变更登记。 -/
@[legal_model] structure ChangeApplicationFacts where
  /-- 建设用地使用权发生转让或互换。 -/
  assignOrExchange : FactStatus
  /-- 建设用地使用权用于出资或赠与。 -/
  contributeOrGive : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art355ChangeApplication : LegalModel (ChangeApplicationFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 355 "1"
       "建设用地使用权转让、互换、出资或者赠与的，应当向登记机构申请变更登记。"
     methods := [.literal]
     conclusion := "建设用地使用权转让、互换、出资或赠与的，应当申请变更登记。"
     scopeNote := "只核本条的申请义务。抵押登记另查，申请与登记完成分开。"
     externalFacts := ["建设用地使用权发生转让或互换", "建设用地使用权用于出资或赠与"] },
   fun f => f.assignOrExchange.or f.contributeOrGive⟩

theorem art355_change_application_established_iff (f : ChangeApplicationFacts) :
    art355ChangeApplication.expected f = .established ↔
      f.assignOrExchange = .established ∨ f.contributeOrGive = .established := by
  unfold art355ChangeApplication
  simp only [FactStatus.or_eq_established_iff]

theorem art355_change_application_negated_iff (f : ChangeApplicationFacts) :
    art355ChangeApplication.expected f = .negated ↔
      f.assignOrExchange = .negated ∧ f.contributeOrGive = .negated := by
  unfold art355ChangeApplication
  simp only [FactStatus.or_eq_negated_iff]

example :
    art355ChangeApplication.expected ⟨.established, .negated⟩ = .established ∧
    art355ChangeApplication.expected ⟨.negated, .established⟩ = .established ∧
    art355ChangeApplication.expected ⟨.negated, .negated⟩ = .negated ∧
    art355ChangeApplication.expected ⟨.undetermined, .negated⟩ = .undetermined ∧
    art355ChangeApplication.expected ⟨.established, .undetermined⟩ = .established := by
  decide

/-- 第356条。处分建设用地使用权时，该土地上的建筑物、构筑物及附属设施随同处分。 -/
@[legal_model] structure BuildingsFacts where
  /-- 建设用地使用权发生转让、互换、出资或赠与。 -/
  landDisposition : FactStatus
  /-- 所核建筑物、构筑物或附属设施附着于该土地。 -/
  attached : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art356Buildings : LegalModel (BuildingsFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 356 "1"
       "建设用地使用权转让、互换、出资或者赠与的，附着于该土地上的建筑物、构筑物及其附属设施一并处分。"
     methods := [.literal]
     conclusion := "处分建设用地使用权时，该土地上的建筑物、构筑物及附属设施随同处分。"
     scopeNote := "限于本条四种方式。抵押另依第397条核对，不因本条未列抵押就允许分离抵押。"
     externalFacts := ["建设用地使用权发生转让、互换、出资或赠与", "所核建筑物、构筑物或附属设施附着于该土地"] },
   fun f => f.landDisposition.and f.attached⟩

theorem art356_buildings_established_iff (f : BuildingsFacts) :
    art356Buildings.expected f = .established ↔
      f.landDisposition = .established ∧ f.attached = .established := by
  unfold art356Buildings
  simp only [FactStatus.and_eq_established_iff]

theorem art356_buildings_negated_iff (f : BuildingsFacts) :
    art356Buildings.expected f = .negated ↔
      f.landDisposition = .negated ∨ f.attached = .negated := by
  unfold art356Buildings
  simp only [FactStatus.and_eq_negated_iff]

example :
    art356Buildings.expected ⟨.established, .established⟩ = .established ∧
    art356Buildings.expected ⟨.established, .negated⟩ = .negated ∧
    art356Buildings.expected ⟨.negated, .established⟩ = .negated ∧
    art356Buildings.expected ⟨.established, .undetermined⟩ = .undetermined ∧
    art356Buildings.expected ⟨.undetermined, .established⟩ = .undetermined ∧
    art356Buildings.expected ⟨.negated, .undetermined⟩ = .negated := by
  decide

/-- 第357条。处分地上建筑物等时，其占用范围内的建设用地使用权随同处分。 -/
@[legal_model] structure LandFacts where
  /-- 建筑物、构筑物或附属设施发生转让、互换、出资或赠与。 -/
  buildingDisposition : FactStatus
  /-- 待核建设用地使用权位于所处分对象占用范围内。 -/
  occupied : FactStatus
  deriving DecidableEq, Repr

@[legal_model] def art357Land : LegalModel (LandFacts → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_001", "2021-01-01"⟩ 357 "1"
       "建筑物、构筑物及其附属设施转让、互换、出资或者赠与的，该建筑物、构筑物及其附属设施占用范围内的建设用地使用权一并处分。"
     methods := [.literal]
     conclusion := "处分地上建筑物等时，其占用范围内的建设用地使用权随同处分。"
     scopeNote := "限于本条四种方式。不能仅凭同属一个地块推及占用范围以外的部分。"
     externalFacts := ["建筑物、构筑物或附属设施发生转让、互换、出资或赠与", "待核建设用地使用权位于所处分对象占用范围内"] },
   fun f => f.buildingDisposition.and f.occupied⟩

theorem art357_land_established_iff (f : LandFacts) :
    art357Land.expected f = .established ↔
      f.buildingDisposition = .established ∧ f.occupied = .established := by
  unfold art357Land
  simp only [FactStatus.and_eq_established_iff]

theorem art357_land_negated_iff (f : LandFacts) :
    art357Land.expected f = .negated ↔
      f.buildingDisposition = .negated ∨ f.occupied = .negated := by
  unfold art357Land
  simp only [FactStatus.and_eq_negated_iff]

example :
    art357Land.expected ⟨.established, .established⟩ = .established ∧
    art357Land.expected ⟨.established, .negated⟩ = .negated ∧
    art357Land.expected ⟨.negated, .established⟩ = .negated ∧
    art357Land.expected ⟨.undetermined, .established⟩ = .undetermined ∧
    art357Land.expected ⟨.established, .undetermined⟩ = .undetermined ∧
    art357Land.expected ⟨.negated, .undetermined⟩ = .negated := by
  decide

/-- 按本条原文区分处分类型。 -/
@[legal_model, legal_non_action] inductive AuthorityScope where
  | transfer | exchange | contribution | gift | mortgage
  deriving DecidableEq, Repr

@[legal_model] def AuthorityScopeTerms : LegalModel (List AuthorityScope) :=
  ⟨{ art353Authority.reading with
     conclusion := "按本条原文区分处分类型。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.transfer, .exchange, .contribution, .gift, .mortgage]⟩

@[legal_model] def AuthorityScopeTermsMap : LegalModel.EnumerationMapping AuthorityScopeTerms :=
  { entries :=
      [("转让", [.transfer]),
       ("互换", [.exchange]),
       ("出资", [.contribution]),
       ("赠与", [.gift]),
       ("抵押", [.mortgage])] }

example :
    AuthorityScopeTermsMap.decode "转让" = some [.transfer] ∧
    AuthorityScopeTermsMap.decode "互换" = some [.exchange] ∧
    AuthorityScopeTermsMap.decode "出资" = some [.contribution] ∧
    AuthorityScopeTermsMap.decode "赠与" = some [.gift] ∧
    AuthorityScopeTermsMap.decode "抵押" = some [.mortgage] := by
  decide

/-- 按本条原文区分处分类型。 -/
@[legal_model, legal_non_action] inductive WritingScope where
  | transfer | exchange | contribution | gift | mortgage
  deriving DecidableEq, Repr

@[legal_model] def WritingScopeTerms : LegalModel (List WritingScope) :=
  ⟨{ art354Writing.reading with
     conclusion := "按本条原文区分处分类型。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.transfer, .exchange, .contribution, .gift, .mortgage]⟩

@[legal_model] def WritingScopeTermsMap : LegalModel.EnumerationMapping WritingScopeTerms :=
  { entries :=
      [("转让", [.transfer]),
       ("互换", [.exchange]),
       ("出资", [.contribution]),
       ("赠与", [.gift]),
       ("抵押", [.mortgage])] }

example :
    WritingScopeTermsMap.decode "转让" = some [.transfer] ∧
    WritingScopeTermsMap.decode "互换" = some [.exchange] ∧
    WritingScopeTermsMap.decode "出资" = some [.contribution] ∧
    WritingScopeTermsMap.decode "赠与" = some [.gift] ∧
    WritingScopeTermsMap.decode "抵押" = some [.mortgage] := by
  decide

/-- 按本条原文区分处分类型。 -/
@[legal_model, legal_non_action] inductive ApplicationScope where
  | transfer | exchange | contribution | gift
  deriving DecidableEq, Repr

@[legal_model] def ApplicationScopeTerms : LegalModel (List ApplicationScope) :=
  ⟨{ art355ChangeApplication.reading with
     conclusion := "按本条原文区分处分类型。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.transfer, .exchange, .contribution, .gift]⟩

@[legal_model] def ApplicationScopeTermsMap : LegalModel.EnumerationMapping ApplicationScopeTerms :=
  { entries :=
      [("转让", [.transfer]),
       ("互换", [.exchange]),
       ("出资", [.contribution]),
       ("赠与", [.gift])] }

example :
    ApplicationScopeTermsMap.decode "转让" = some [.transfer] ∧
    ApplicationScopeTermsMap.decode "互换" = some [.exchange] ∧
    ApplicationScopeTermsMap.decode "出资" = some [.contribution] ∧
    ApplicationScopeTermsMap.decode "赠与" = some [.gift] := by
  decide

/-- 按本条原文区分处分类型。 -/
@[legal_model, legal_non_action] inductive BuildingScope where
  | transfer | exchange | contribution | gift
  deriving DecidableEq, Repr

@[legal_model] def BuildingScopeTerms : LegalModel (List BuildingScope) :=
  ⟨{ art356Buildings.reading with
     conclusion := "按本条原文区分处分类型。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.transfer, .exchange, .contribution, .gift]⟩

@[legal_model] def BuildingScopeTermsMap : LegalModel.EnumerationMapping BuildingScopeTerms :=
  { entries :=
      [("转让", [.transfer]),
       ("互换", [.exchange]),
       ("出资", [.contribution]),
       ("赠与", [.gift])] }

example :
    BuildingScopeTermsMap.decode "转让" = some [.transfer] ∧
    BuildingScopeTermsMap.decode "互换" = some [.exchange] ∧
    BuildingScopeTermsMap.decode "出资" = some [.contribution] ∧
    BuildingScopeTermsMap.decode "赠与" = some [.gift] := by
  decide

/-- 按本条原文区分处分类型。 -/
@[legal_model, legal_non_action] inductive LandScope where
  | transfer | exchange | contribution | gift
  deriving DecidableEq, Repr

@[legal_model] def LandScopeTerms : LegalModel (List LandScope) :=
  ⟨{ art357Land.reading with
     conclusion := "按本条原文区分处分类型。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.transfer, .exchange, .contribution, .gift]⟩

@[legal_model] def LandScopeTermsMap : LegalModel.EnumerationMapping LandScopeTerms :=
  { entries :=
      [("转让", [.transfer]),
       ("互换", [.exchange]),
       ("出资", [.contribution]),
       ("赠与", [.gift])] }

example :
    LandScopeTermsMap.decode "转让" = some [.transfer] ∧
    LandScopeTermsMap.decode "互换" = some [.exchange] ∧
    LandScopeTermsMap.decode "出资" = some [.contribution] ∧
    LandScopeTermsMap.decode "赠与" = some [.gift] := by
  decide

/-- 本条列举的地上物。 -/
@[legal_model, legal_non_action] inductive Attachment where
  | building | structure | facility
  deriving DecidableEq, Repr

@[legal_model] def AttachmentTerms : LegalModel (List Attachment) :=
  ⟨{ art356Buildings.reading with
     conclusion := "本条列举的地上物。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.building, .structure, .facility]⟩

@[legal_model] def AttachmentTermsMap : LegalModel.EnumerationMapping AttachmentTerms :=
  { entries :=
      [("建筑物", [.building]),
       ("构筑物", [.structure]),
       ("附属设施", [.facility])] }

example :
    AttachmentTermsMap.decode "建筑物" = some [.building] ∧
    AttachmentTermsMap.decode "构筑物" = some [.structure] ∧
    AttachmentTermsMap.decode "附属设施" = some [.facility] := by
  decide

/-- 本条列举的地上物。 -/
@[legal_model, legal_non_action] inductive OccupiedObject where
  | building | structure | facility
  deriving DecidableEq, Repr

@[legal_model] def OccupiedObjectTerms : LegalModel (List OccupiedObject) :=
  ⟨{ art357Land.reading with
     conclusion := "本条列举的地上物。"
     scopeNote := "只核所列词项，不据此排除其他情形。"
     externalFacts := [] },
   [.building, .structure, .facility]⟩

@[legal_model] def OccupiedObjectTermsMap : LegalModel.EnumerationMapping OccupiedObjectTerms :=
  { entries :=
      [("建筑物", [.building]),
       ("构筑物", [.structure]),
       ("附属设施", [.facility])] }

example :
    OccupiedObjectTermsMap.decode "建筑物" = some [.building] ∧
    OccupiedObjectTermsMap.decode "构筑物" = some [.structure] ∧
    OccupiedObjectTermsMap.decode "附属设施" = some [.facility] := by
  decide

/-- 单独设定抵押时，仅比较第354条的书面要求和第355至357条的列举范围。 -/
theorem mortgage_scope (attached occupied : FactStatus) :
    art354Writing.expected ⟨.negated, .established⟩ = .established ∧
    art355ChangeApplication.expected ⟨.negated, .negated⟩ = .negated ∧
    art356Buildings.expected ⟨.negated, attached⟩ = .negated ∧
    art357Land.expected ⟨.negated, occupied⟩ = .negated := by
  cases attached <;> cases occupied <;> decide

-- 核对条款定位及辅助依据。
example :
    [art353Authority.reading,
     art354Writing.reading,
     art354Term.reading,
     art355ChangeApplication.reading,
     art356Buildings.reading,
     art357Land.reading].map
      (fun r => ((r.source.provision.article.base, r.source.provision.paragraph),
        r.supporting.map (fun s => (s.source.provision.article.base, s.source.provision.paragraph)))) =
      [((353, "1"), []),
       ((354, "1"), []),
       ((354, "1"), []),
       ((355, "1"), []),
       ((356, "1"), []),
       ((357, "1"), [])] := rfl

end CnLaw.Semantics.CivilCommercial.Property.ConstructionLandDisposition
