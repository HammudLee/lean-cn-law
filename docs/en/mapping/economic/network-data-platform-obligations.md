# Network Data Security Regulation Articles 41–42: App Distribution Verification and Automated Push Opt-out

Module `CnLaw.Semantics.Economic.NetworkData.PlatformObligations`; namespace `CnLaw.Semantics.NetworkData.PlatformObligations`.

This topic verifies Articles 41–42 of the Network Data Security Regulation (State Council Order No. 790, promulgated 24 September 2024, effective 1 January 2025, corpus `network_data_security_regulation`). The Lean model is `CnLaw.Semantics.NetworkData.PlatformObligations`.

| Article | Compliance rule | Main theorems |
| --- | --- | --- |
| 41 | An app-distribution network platform must establish app verification rules and conduct network-data-security verification; upon finding non-compliance with laws, administrative regulations or mandatory national standards, it must take measures such as warning, refusing distribution, suspending distribution or terminating distribution. | `art41_exact`, `art41_established_iff`, `art41_negated_iff` |
| 42 | A network platform making automated-decision information pushes to individuals must provide an easy-to-understand, accessible and operable opt-out option for personalized recommendations, refusal of pushes, and deletion of personal-feature user tags. | `art42_exact`, `art42_established_iff`, `art42_negated_iff` |

Each compliance duty is tracked with `FactStatus`: established only when all requirements are established, negated when any requirement is negated, and undetermined when no requirement is negated but at least one is undetermined. Non-compliance findings, measure choices, automated-push status and usability are external facts. Administrative penalties and civil liability are outside this topic.
