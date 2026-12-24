# 《网络数据安全管理条例》第四十一至四十二条：应用程序分发核验与自动化推送选择权

模块 `CnLaw.Semantics.Economic.NetworkData.PlatformObligations`，命名空间 `CnLaw.Semantics.NetworkData.PlatformObligations`。

本专题依据《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，已入库 `network_data_security_regulation`）第四十一至四十二条，核验应用分发平台与自动化决策推送两类合规义务。模型位于 `CnLaw.Semantics.NetworkData.PlatformObligations`。

| 条文 | 合规判断 | 主要定理 |
| --- | --- | --- |
| 第四十一条 | 应用分发平台应建立应用核验规则并开展网络数据安全相关核验；发现应用不符合规定或强制性国家标准时，应采取警示、不予分发、暂停分发或终止分发等措施。 | `art41_exact`、`art41_established_iff`、`art41_negated_iff` |
| 第四十二条 | 通过自动化决策向个人推送信息的网络平台服务提供者，应设置易于理解、便于访问和操作的个性化推荐关闭选项，并提供拒绝接收推送、删除个人特征用户标签等功能。 | `art42_exact`、`art42_established_iff`、`art42_negated_iff` |

模型以 `FactStatus` 记录各项义务：全部成立才合规；任一明确否定即不合规；无明确否定但有待核事项时保持未定。应用是否不合规、具体措施选择、推送是否自动化及功能是否易于理解便于操作均由外部事实核定；本专题不处理行政处罚或民事责任。
