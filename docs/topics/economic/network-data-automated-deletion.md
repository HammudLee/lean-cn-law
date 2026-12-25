# 《网络数据安全管理条例》第24条删除、匿名化与例外处理边界

[English](../../en/topics/economic/network-data-automated-deletion.md) · [Lean 模型](../../../CnLaw/Semantics/Economic/NetworkData/AutomatedCollectionDeletion.lean) · [映射分片](../../mapping/economic/network-data-automated-deletion.md)

《网络数据安全管理条例》（国务院令第 790 号，2025-01-01 施行）第24条规定无法避免采集非必要个人信息、未依法取得同意或注销账号时，处理者应删除或匿名化；法定保存期限未届满或技术上难以删除、匿名化时，应停止除存储和必要安全保护外的处理。本专题以三值 `FactStatus` 给出完整判定公式与边界。

## 模型边界

- 三类触发任一成立时，原则上须删除或匿名化；法定保存期限未届满或技术困难时，转为停止其他处理。
- 触发不存在时不要求本项删除或例外停止；各事实待核时保持未定。
- 自动采集必要性、同意是否合法、保存期限与技术困难由外部事实核定。
