# Network Data Security Regulation Article 63: Special Rules for Core Data Network Processing

Module `CnLaw.Semantics.Economic.NetworkData.CoreDataRule`; namespace `CnLaw.Semantics.NetworkData.CoreDataRule`.

This topic verifies Article 63 of the Network Data Security Regulation (State Council Order No. 790, promulgated 24 September 2024, effective 1 January 2025, corpus `network_data_security_regulation`): core-data network processing activities must follow relevant national rules.

| Article | Check | Main theorems |
| --- | --- | --- |
| 63 | Not triggered absent core-data processing; when triggered, compliance requires following relevant national rules, and explicit non-compliance is a violation; undetermined facts remain undetermined. | `art63_exact`, `art63_established_iff`, `art63_negated_iff` |

Core-data activity and compliance are tracked with `FactStatus`; core-data identification and specific national rules are external.
