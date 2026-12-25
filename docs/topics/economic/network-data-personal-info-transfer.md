# 《网络数据安全管理条例》第25条个人信息转移请求边界

[English](../../en/topics/economic/network-data-personal-info-transfer.md) · [Lean 模型](../../../CnLaw/Semantics/Economic/NetworkData/PersonalInfoTransfer.lean) · [映射分片](../../mapping/economic/network-data-personal-info-transfer.md)

《网络数据安全管理条例》（国务院令第 790 号，2025-01-01 施行）第25条规定符合四项条件的个人信息转移请求，网络数据处理者应为个人指定的其他网络数据处理者访问、获取相关信息提供途径。本专题以三值 `FactStatus` 核验条件与义务。

## 模型边界

- 四项条件全部成立时触发提供途径义务；任一项明确不成立时字面义务不触发；事实待核保持未定。
- 触发时明确未提供途径即不合规；明确提供即合规；是否实际访问获取成功由外部事实核定。
- 明显超出合理范围时可按成本收取必要费用的第二款为授权性规定，不并入合规判断。
