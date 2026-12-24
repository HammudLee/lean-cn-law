# Platform Obligation Boundaries under Articles 41–42 of the Network Data Security Regulation

[Chinese](../../../topics/economic/network-data-platform-obligations.md) · [Lean model](../../../CnLaw/Semantics/Economic/NetworkData/PlatformObligations.lean) · [Mapping shard](../../mapping/economic/network-data-platform-obligations.md)

Articles 41–42 of the Network Data Security Regulation (State Council Order No. 790, effective 1 January 2025) govern app-distribution verification and opt-out rights for automated personalized pushes. This topic checks each duty with three-valued `FactStatus`; undetermined facts are never reported as negation.

## Model boundaries

- Article 41: establishing verification rules and conducting network-data-security verification must both be established, and either no non-compliant app is found or a statutory measure is taken; any explicit negation means non-compliance, otherwise the result remains undetermined.
- Article 42: the literal duty is not triggered when no automated personalized push is made; when such pushes occur, the opt-out option, refusal function and tag-deletion function must all be established; any explicit negation means non-compliance.
- External facts: non-compliance findings, measure choices, automated-push status and usability are assessed externally. Penalties and civil liability are outside this topic.
