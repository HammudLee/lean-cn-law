# 《网络数据安全管理条例》第二十五条：个人信息转移请求条件与提供途径义务

模块 `CnLaw.Semantics.Economic.NetworkData.PersonalInfoTransfer`，命名空间 `CnLaw.Semantics.NetworkData.PersonalInfoTransfer`。

本专题依据《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，已入库 `network_data_security_regulation`）第二十五条，核验四项转移请求条件均满足时网络数据处理者提供访问、获取途径的义务。

| 核验项 | 合规判断 | 主要定理 |
| --- | --- | --- |
| 身份可验证、信息来自本人同意或合同、技术可行、不损害他人合法权益四项条件满足时提供转移途径 | 条件未触发时不适用；条件成立而明确未提供途径即不合规；无明确否定但有待核事项时保持未定 | `art25_exact`、`art25_established_iff`、`art25_negated_iff` |

模型以 `FactStatus` 记录各项条件与提供途径；明显超出合理范围时可按成本收取必要费用的第二款为授权性规定，不在本合规模型内。
