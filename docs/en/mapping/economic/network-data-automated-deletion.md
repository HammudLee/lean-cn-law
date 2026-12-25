# Network Data Security Regulation Article 24: Automated Collection, Deletion/Anonymization and Exception Handling

Module `CnLaw.Semantics.Economic.NetworkData.AutomatedCollectionDeletion`; namespace `CnLaw.Semantics.NetworkData.AutomatedCollectionDeletion`.

This topic verifies Article 24 of the Network Data Security Regulation (State Council Order No. 790, promulgated 24 September 2024, effective 1 January 2025, corpus `network_data_security_regulation`): deletion/anonymization after unavoidable non-necessary automated collection, collection without valid consent or account cancellation, and stopping other processing where the statutory retention period has not expired or deletion is technically impossible.

| Check | Three-valued equality and boundaries |
| --- | --- |
| Three triggers, deletion/anonymization, and exception fallback | `art24_exact` states the complete three-valued formula; `art24_edges` covers no-trigger, deletion/anonymization, exception fallback, non-compliance and undetermined boundaries |

Trigger, exception and performance requirements are tracked with `FactStatus`; collection necessity, consent, retention period and technical impossibility are external facts.
