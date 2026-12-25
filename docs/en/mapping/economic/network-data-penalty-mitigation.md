# Network Data Security Regulation Article 59: Mitigating or Waiving Penalties

Module `CnLaw.Semantics.Economic.NetworkData.PenaltyMitigation`; namespace `CnLaw.Semantics.NetworkData.PenaltyMitigation`.

This topic verifies Article 59 of the Network Data Security Regulation (State Council Order No. 790, promulgated 24 September 2024, effective 1 January 2025, corpus `network_data_security_regulation`): eligibility where the handler proactively eliminates or mitigates harm, commits a minor violation and timely corrects it without harm, or commits a first violation with minor harm and timely correction.

| Check | Eligibility rule | Main theorems |
| --- | --- | --- |
| Eligibility for mitigated/reduced/waived penalty where any of the three statutory circumstances is established | Eligible if any circumstance is established; not eligible if all three are negated; undetermined when no negation exists but a circumstance is undetermined | `art59_exact`, `art59_established_iff`, `art59_negated_iff` |

The three circumstances are tracked with `FactStatus`; the specific type and degree of mitigation, reduction or waiver are handled under the Administrative Penalty Law and discretion rules.
