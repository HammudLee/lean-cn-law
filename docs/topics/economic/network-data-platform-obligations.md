# 《网络数据安全管理条例》第41–42条的平台义务边界

[English](../../en/topics/economic/network-data-platform-obligations.md) · [Lean 模型](../../../CnLaw/Semantics/Economic/NetworkData/PlatformObligations.lean) · [映射分片](../../mapping/economic/network-data-platform-obligations.md)

《网络数据安全管理条例》（国务院令第 790 号，2025-01-01 施行）第41至42条规定应用分发核验与自动化推荐推送选择权。本专题用三值 `FactStatus` 逐项核验，不把待核事实写成否定。

## 模型边界

- 第41条：建立核验规则与开展网络数据安全核验两项均成立，且未发现不合规应用或已采取法定措施时合规；任一明确否定即不合规；无否定而有一项待核时保持待定。
- 第42条：不开展自动化个性化推送时字面义务不触发；开展推送时，关闭选项、拒绝接收功能与删除个人特征标签功能均成立才合规；任一明确否定即不合规。
- 外部核定：应用是否不合规、措施选择、推送是否自动化、关闭选项是否易理解便于操作等由外部事实核定；处罚与民事责任不在本专题范围。
