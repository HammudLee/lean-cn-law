## Civil Code Arts. 147, 148 and 151: material mistake, party fraud and manifest unfairness as grounds for revocation

The [Civil Code of the PRC](https://www.npc.gov.cn/npc/c30834/202006/75ba6483b8344591abd07917e1d25cc8.shtml) (adopted 2020-05-28, effective 2021-01-01, `cn_03_001`), Articles 147, 148 and 151: material mistake, fraud by one party, and manifest unfairness as grounds for revocation. Third-party fraud (Article 149), duress (Article 150) and revocation periods (Article 152) are covered by the existing `ThirdPartyFraudVoidable`, `DuressRevocableWindow` and `CivilTimeLimits` modules and are not duplicated here.

Module `CnLaw.Semantics.CivilCommercial.GeneralProvisions.VoidableGrounds` · namespace `CnLaw.Semantics.CivilCommercial.VoidableGrounds`.

| Provision | Conditions, consequences and limits | Proofs |
| --- | --- | --- |
| Article 147 (material mistake) | A misunderstanding, materiality of the mistake, and the act being based on that mistake must all hold for the actor's right of revocation. | `art147_mistake_iff`, `art147_mistake_edges` |
| Article 148 (party fraud) | Fraud by one party, causing the other to act against true intent, and performance of the juristic act must all hold for the defrauded party's right of revocation. | `art148_party_fraud_iff`, `art148_party_fraud_edges` |
| Article 151 (manifest unfairness) | Taking advantage of the other party's distress or lack of judgment, manifest unfairness at formation, and performance of the juristic act must all hold; either distress or lack of judgment suffices. | `art151_unfairness_iff`, `art151_unfairness_edges` |

**Outside this module.** The object and materiality of mistake, fraudulent intent and causation, acting against true intent, findings of distress/lack of judgment/manifest unfairness, burden of proof, revocation procedure, the Article 152 period and consequences after revocation (Article 155 et seq.) are external norms or adjudicator findings.

**Scope note.** The module states only the statutory elements and the resulting right of revocation for the three grounds; it does not assess restitution, compensation or fault liability after revocation, does not expand Article 151's “other circumstances” beyond the listed examples, and leaves third-party fraud, duress and limitation periods outside. None of these are stated as legislative defects.

**Verification.** `lake build CnLaw.Semantics.CivilCommercial.GeneralProvisions.VoidableGrounds`; `python scripts/check_semantics_conformance.py --base origin/main` reports 0 structural issues for this module; `python scripts/semantic_mutation_check.py --file CnLaw/Semantics/CivilCommercial/GeneralProvisions/VoidableGrounds.lean --check-downstream` kills 8/8 exhaustive mutants (0 survived); `#print axioms` for its public theorems uses only `propext`, `Classical.choice` and `Quot.sound`.

**Citation check.** All quotations were checked verbatim against `corpus/civil_code_general.md`; national coverage entries are in [`data/semantic_coverage/civil-voidable-grounds.json`](../../../../data/semantic_coverage/civil-voidable-grounds.json).
