# Network Data Security Regulation Article 15: Customer Due Diligence of Banks and Non-Bank Payment Institutions

Module `CnLaw.Semantics.Economic.NetworkData.CustomerDueDiligence`; namespace `CnLaw.Semantics.NetworkData.CustomerDueDiligence`.

This topic verifies Article 15 of the Network Data Security Regulation (State Council Order No. 790, promulgated 24 September 2024, effective 1 January 2025, corpus `network_data_security_regulation`): banks and non-bank payment institutions must establish customer due diligence, identify beneficial owners, and take risk management measures when opening accounts, providing payment/settlement services or during the business relationship.

| Check | Compliance rule | Main theorems |
| --- | --- | --- |
| Establish due diligence, identify beneficial owners and take risk measures when institution/service trigger holds | Not applicable absent trigger; when triggered, all three must be established; any explicit negation is non-compliance; undetermined facts remain undetermined | `art15_exact`, `art15_established_iff`, `art15_negated_iff` |

Trigger and three duties are tracked with `FactStatus`. Procedures, beneficial-owner identification standards and adequacy are external.
