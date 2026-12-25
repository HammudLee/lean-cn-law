# 《网络数据安全管理条例》第二十三条：个人行使个人信息权利请求的处理义务

模块 `CnLaw.Semantics.Economic.NetworkData.PersonalInfoRights`，命名空间 `CnLaw.Semantics.NetworkData.PersonalInfoRights`。

本专题依据《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，已入库 `network_data_security_regulation`）第二十三条，核验个人请求查阅、复制、更正、补充、删除、限制处理、注销账号或撤回同意时，网络数据处理者的受理、便捷途径与不得不合理限制义务。

| 核验项 | 合规判断 | 主要定理 |
| --- | --- | --- |
| 个人行使权利请求时及时受理、提供便捷方法途径、不得设置不合理条件限制合理请求 | 请求不触发时不适用；请求成立后三项要求均满足才合规；任一明确违反即不合规；无否定但有待核事项时保持未定 | `art23_exact`、`art23_established_iff`、`art23_negated_iff` |

模型以 `FactStatus` 记录请求与各项义务；请求真实性、合理限制与具体受理期限由外部事实核定。
