# 《网络数据安全管理条例》第五十九条：从轻、减轻或者不予处罚情形

模块 `CnLaw.Semantics.Economic.NetworkData.PenaltyMitigation`，命名空间 `CnLaw.Semantics.NetworkData.PenaltyMitigation`。

本专题依据《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，已入库 `network_data_security_regulation`）第五十九条，核验网络数据处理者主动消除或减轻危害后果、违法行为轻微及时改正且无危害后果，或初次违法危害后果轻微及时改正三类法定情形的资格判断。

| 核验项 | 资格判断 | 主要定理 |
| --- | --- | --- |
| 三类法定情形之一成立时，依照行政处罚法从轻、减轻或不予处罚 | 任一情形成立即具备资格；三项均明确否定的不具备资格；无否定但有待核事项时保持未定 | `art59_exact`、`art59_established_iff`、`art59_negated_iff` |

模型以 `FactStatus` 记录三类事实；从轻、减轻或不予处罚的具体种类与幅度依《行政处罚法》及相关裁量规则另行处理。
