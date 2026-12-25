# Personal Information Duty Boundaries under Articles 26–27 of the Network Data Security Regulation

[Chinese](../../../topics/economic/network-data-personal-info-audit.md) · [Lean model](../../../CnLaw/Semantics/Economic/NetworkData/PersonalInfoAudit.lean) · [Mapping shard](../../mapping/economic/network-data-personal-info-audit.md)

Articles 26–27 of the Network Data Security Regulation (State Council Order No. 790, effective 1 January 2025) govern reporting of a domestic institution or representative by overseas handlers and periodic personal-information compliance audits. This topic checks each requirement with three-valued `FactStatus`; undetermined facts are never reported as negation.

## Model boundaries

- Article 26: the literal reporting duty is not triggered when personal information is not processed overseas or no domestic institution or representative is established/designated; once triggered, reporting the institution's name or representative's name and contact details is required, and explicit non-reporting is non-compliance.
- Article 27: the literal audit duty is not triggered when no personal information is processed; a processor must conduct periodic audits covering compliance with laws and administrative regulations.
- External facts: whether a domestic institution or representative is required, completeness of reporting and administration notification, audit method and period, and professional qualifications are assessed externally. Penalties are outside this topic.
