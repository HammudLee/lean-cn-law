# Network Data Security Regulation Article 8: Prohibition of Illegal Network Data Processing Activities

Module `CnLaw.Semantics.Economic.NetworkData.IllegalDataActivities`; namespace `CnLaw.Semantics.NetworkData.IllegalDataActivities`.

This topic verifies Article 8 of the Network Data Security Regulation (State Council Order No. 790, promulgated 24 September 2024, effective 1 January 2025, corpus `network_data_security_regulation`): prohibitions on using network data for illegal activities, illegally obtaining data, and illegally selling or providing data to others.

| Check | Compliance rule | Main theorems |
| --- | --- | --- |
| Prohibit illegal use, theft/illegal acquisition, illegal sale or provision | Compliance requires all three not to occur; any explicit occurrence is non-compliance; undetermined facts remain undetermined | `art8_exact`, `art8_established_iff`, `art8_negated_iff` |

The three prohibited activities are tracked with `FactStatus`; illegality, acquisition method and sale/provision are external facts.
