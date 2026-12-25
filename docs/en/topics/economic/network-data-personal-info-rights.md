# Personal Information Rights Request Boundaries under Article 23 of the Network Data Security Regulation

[Chinese](../../../topics/economic/network-data-personal-info-rights.md) · [Lean model](../../../CnLaw/Semantics/Economic/NetworkData/PersonalInfoRights.lean) · [Mapping shard](../../mapping/economic/network-data-personal-info-rights.md)

Article 23 of the Network Data Security Regulation (State Council Order No. 790, effective 1 January 2025) requires a network data handler to accept promptly, provide convenient methods and avoid unreasonable conditions restricting reasonable requests when an individual seeks access, copying, correction, supplementation, deletion, restriction of processing, account cancellation or withdrawal of consent. This topic checks the request and duties with three-valued `FactStatus`.

## Model boundaries

- The literal duty is not triggered when no individual rights request is made; when triggered, prompt acceptance, convenient methods and the absence of unreasonable conditions must all be established for compliance.
- Any explicit violation is non-compliance; undetermined facts remain undetermined.
- Authenticity of requests, what constitutes an unreasonable condition, and specific handling periods are external facts.
