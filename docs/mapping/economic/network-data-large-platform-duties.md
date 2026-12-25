# 《网络数据安全管理条例》第四十四至四十六条：大型网络平台服务提供者义务

模块 `CnLaw.Semantics.Economic.NetworkData.LargePlatformDuties`，命名空间 `CnLaw.Semantics.NetworkData.LargePlatformDuties`。

本专题依据《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，已入库 `network_data_security_regulation`）第四十四至四十六条，核验年度社会责任报告、跨境数据安全措施与禁止活动三类义务。

| 条文 | 合规判断 | 主要定理 |
| --- | --- | --- |
| 第四十四条 | 大型平台应每年发布个人信息保护社会责任报告，列明保护措施与成效、个人权利申请受理情况、主要由外部成员组成的监督机构履职情况。 | `art44_exact`、`art44_established_iff`、`art44_negated_iff` |
| 第四十五条 | 大型平台跨境提供网络数据，应遵守国家数据跨境安全管理要求，健全技术和管理措施，防范跨境安全风险。 | `art45_exact`、`art45_established_iff`、`art45_negated_iff` |
| 第四十六条 | 大型平台不得利用网络数据、算法和平台规则实施误导欺诈胁迫处理数据、无正当理由限制访问使用、不合理差别待遇或其他法定禁止活动。 | `art46_exact`、`art46_established_iff`、`art46_negated_iff` |

模型以 `FactStatus` 记录各要件：全部成立才合规，任一明确否定即不合规，无否定但有事项待核时保持未定。具体报告质量、跨境条件、差别待遇与其他禁止活动均由外部事实核定；本专题不处理行政处罚或民事责任。
