# 《网络数据安全管理条例》第23条个人行使权利请求边界

[English](../../en/topics/economic/network-data-personal-info-rights.md) · [Lean 模型](../../../CnLaw/Semantics/Economic/NetworkData/PersonalInfoRights.lean) · [映射分片](../../mapping/economic/network-data-personal-info-rights.md)

《网络数据安全管理条例》（国务院令第 790 号，2025-01-01 施行）第23条规定个人请求查阅、复制、更正、补充、删除、限制处理、注销账号或撤回同意时，网络数据处理者应及时受理、提供便捷方法途径且不得不合理限制。本专题以三值 `FactStatus` 核验请求与义务。

## 模型边界

- 未提出个人权利请求时字面义务不触发；提出请求时，及时受理、便捷途径与不得不合理限制三项均成立才合规。
- 任一明确违反即不合规；无明确违反但有待核事项时保持未定。
- 请求真实性、何种条件属不合理限制与具体受理期限由外部事实核定。
