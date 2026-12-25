# Third-Party Platform and Preinstalled-App Device Duty Boundaries under Article 40 of the Network Data Security Regulation

[Chinese](../../../topics/economic/network-data-third-party-platform.md) · [Lean model](../../../CnLaw/Semantics/Economic/NetworkData/ThirdPartyPlatformDuties.lean) · [Mapping shard](../../mapping/economic/network-data-third-party-platform.md)

Article 40 of the Network Data Security Regulation (State Council Order No. 790, effective 1 January 2025) requires network platform providers and smart-terminal device producers with preinstalled apps to specify third-party product/service providers' data-security duties through platform rules or contracts and to supervise their management. When a third party violates law or agreement in data processing and harms users, the relevant subjects bear corresponding liability according to law. This topic checks subject, duty and liability-trigger requirements with three-valued `FactStatus`.

## Model boundaries

- Paragraphs 1–2: the duty is not triggered for non-platforms and non-preinstalled-device producers; for subjects, both specifying duties and supervising management must be established, and any explicit negation means non-compliance.
- Paragraph 3: liability is triggered when violation and user harm are both established; any explicit negation means no trigger; otherwise the result remains undetermined.
- External facts: liable subjects, fault, causation, damages, violation and harm are assessed externally or under other law. The paragraph 4 insurance encouragement is not a mandatory duty.
