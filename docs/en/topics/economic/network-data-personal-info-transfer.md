# Personal Information Transfer Request Boundaries under Article 25 of the Network Data Security Regulation

[Chinese](../../../topics/economic/network-data-personal-info-transfer.md) · [Lean model](../../../CnLaw/Semantics/Economic/NetworkData/PersonalInfoTransfer.lean) · [Mapping shard](../../mapping/economic/network-data-personal-info-transfer.md)

Article 25 of the Network Data Security Regulation (State Council Order No. 790, effective 1 January 2025) requires a network data handler to provide a pathway for the individual's designated other handler to access and obtain the relevant personal information when all four transfer-request conditions are met. This topic checks the conditions and duty with three-valued `FactStatus`.

## Model boundaries

- The pathway duty is triggered when all four conditions are established; any explicit failure of a condition means the literal duty is not triggered; undetermined facts remain undetermined.
- When triggered, explicit failure to provide the pathway is non-compliance; explicit provision is compliance; actual access and acquisition remain external facts.
- The second paragraph allowing necessary cost-based fees for manifestly unreasonable request volumes is discretionary and outside the compliance judgment.
