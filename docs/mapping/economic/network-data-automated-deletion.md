# 《网络数据安全管理条例》第二十四条：自动化采集、未同意或注销账号后的删除与例外处理

模块 `CnLaw.Semantics.Economic.NetworkData.AutomatedCollectionDeletion`，命名空间 `CnLaw.Semantics.NetworkData.AutomatedCollectionDeletion`。

本专题依据《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，已入库 `network_data_security_regulation`）第二十四条，核验自动化采集非必要信息、未依法取得同意或注销账号后的删除/匿名化义务，以及法定保存期限未届满或技术困难时的停止处理义务。

| 核验项 | 三态等式与边界 |
| --- | --- |
| 三类触发与删除/匿名化、法定保存期未届满或技术困难时的停止处理 | `art24_exact` 给出完整三态判定公式；`art24_edges` 覆盖不触发、删除/匿名化、例外停止处理、不合规与待定边界 |

模型以 `FactStatus` 记录各触发、例外与履行要件；自动采集必要性、同意、保存期限及技术困难由外部事实核定。
