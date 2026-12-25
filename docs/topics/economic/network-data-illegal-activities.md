# 《网络数据安全管理条例》第8条非法数据处理禁止边界

[English](../../en/topics/economic/network-data-illegal-activities.md) · [Lean 模型](../../../CnLaw/Semantics/Economic/NetworkData/IllegalDataActivities.lean) · [映射分片](../../mapping/economic/network-data-illegal-activities.md)

《网络数据安全管理条例》（国务院令第 790 号，2025-01-01 施行）第8条规定任何个人、组织不得利用网络数据从事非法活动，不得窃取或以其他非法方式获取网络数据，不得非法出售或非法向他人提供网络数据。本专题以三值 `FactStatus` 核验三类禁止。

## 模型边界

- 三类行为均明确未发生才合规；任一明确发生即不合规；无明确发生但有待核事项时保持未定。
- 行为非法性、获取方式及出售/提供非法性由外部依据核定。
