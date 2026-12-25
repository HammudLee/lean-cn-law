# Network Data Security Regulation Article 40: Third-Party Platform Products/Services and Preinstalled-App Device Duties

Module `CnLaw.Semantics.Economic.NetworkData.ThirdPartyPlatformDuties`; namespace `CnLaw.Semantics.NetworkData.ThirdPartyPlatformDuties`.

This topic verifies Article 40 of the Network Data Security Regulation (State Council Order No. 790, promulgated 24 September 2024, effective 1 January 2025, corpus `network_data_security_regulation`): platform and preinstalled-app device duties toward third-party providers and the liability trigger when a third party violates law or agreement and harms users.

| Check | Compliance / trigger rule | Main theorems |
| --- | --- | --- |
| Paragraphs 1–2: platform and preinstalled-app device producers specify third-party data-security duties and supervise management | Not triggered for non-subjects; for subjects, both requirements must be established | `art40_exact`, `art40_established_iff`, `art40_negated_iff` |
| Paragraph 3: third party violates law or agreement in data processing and causes user harm | Both requirements must be established to trigger the liability requirement | `art40LiabilityTrigger_exact`, `art40LiabilityTrigger_established_iff`, `art40LiabilityTrigger_negated_iff` |

Each requirement is tracked with `FactStatus`. Violation, harm, liable subjects, attribution and damages are external facts or determined by law. The paragraph 4 insurance encouragement is not merged into mandatory compliance.
