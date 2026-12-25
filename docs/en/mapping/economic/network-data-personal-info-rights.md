# Network Data Security Regulation Article 23: Handling Personal Information Rights Requests

Module `CnLaw.Semantics.Economic.NetworkData.PersonalInfoRights`; namespace `CnLaw.Semantics.NetworkData.PersonalInfoRights`.

This topic verifies Article 23 of the Network Data Security Regulation (State Council Order No. 790, promulgated 24 September 2024, effective 1 January 2025, corpus `network_data_security_regulation`): when an individual requests access, copying, correction, supplementation, deletion, restriction of processing, account cancellation or withdrawal of consent, the network data handler must accept promptly, provide convenient methods and avoid unreasonable conditions restricting reasonable requests.

| Check | Compliance rule | Main theorems |
| --- | --- | --- |
| Prompt acceptance, convenient methods, and no unreasonable conditions when an individual exercises rights | Not applicable when no request is made; once triggered, all three requirements must be met; any explicit violation is non-compliance; undetermined facts remain undetermined | `art23_exact`, `art23_established_iff`, `art23_negated_iff` |

Requests and duties are tracked with `FactStatus`. Authenticity of requests, what is unreasonable, and specific handling periods are external facts.
