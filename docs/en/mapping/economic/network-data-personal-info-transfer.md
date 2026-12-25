# Network Data Security Regulation Article 25: Personal Information Transfer Request Conditions and Pathway Duty

Module `CnLaw.Semantics.Economic.NetworkData.PersonalInfoTransfer`; namespace `CnLaw.Semantics.NetworkData.PersonalInfoTransfer`.

This topic verifies Article 25 of the Network Data Security Regulation (State Council Order No. 790, promulgated 24 September 2024, effective 1 January 2025, corpus `network_data_security_regulation`): when all four transfer-request conditions are met, the network data handler must provide a pathway for the designated other handler to access and obtain the personal information.

| Check | Compliance rule | Main theorems |
| --- | --- | --- |
| Identity verifiable, data from consent or contract, technical feasibility, and no harm to others; when all are met, provide the transfer pathway | Not applicable when conditions are not triggered; explicit failure to provide after trigger is non-compliance; undetermined facts remain undetermined | `art25_exact`, `art25_established_iff`, `art25_negated_iff` |

Conditions and pathway provision are tracked with `FactStatus`. The second paragraph allowing necessary cost-based fees for manifestly unreasonable request volumes is discretionary and outside this compliance model.
