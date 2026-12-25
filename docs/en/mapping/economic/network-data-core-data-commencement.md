# Network Data Security Regulation Articles 63–64: Core Data Special Rules and Commencement Date

Module `CnLaw.Semantics.Economic.NetworkData.CoreDataAndCommencement`; namespace `CnLaw.Semantics.NetworkData.CoreDataAndCommencement`.

This topic verifies Articles 63–64 of the Network Data Security Regulation (State Council Order No. 790, promulgated 24 September 2024, effective 1 January 2025, corpus `network_data_security_regulation`): core-data processing follows national rules, and the Regulation's commencement-date boundary.

| Article | Check | Main theorems |
| --- | --- | --- |
| 63 | Core-data network processing activities are conducted under relevant national rules; not triggered absent such activity. | `art63_exact`, `art63_established_iff`, `art63_negated_iff` |
| 64 | The Regulation takes effect on 1 January 2025; not in force on 31 December 2024 and in force on 1 January 2025. | `art64_in_force_iff`, `art64_cliff_concrete` |

Core-data activity and compliance are tracked with `FactStatus`; dates use `YYYYMMDD` integer comparison. Specific national rules and retroactivity are external.
