# 《网络数据安全管理条例》第十条：产品服务标准、安全缺陷补救告知与24小时报告

模块 `CnLaw.Semantics.Economic.NetworkData.ProductDefectRemedy`，命名空间 `CnLaw.Semantics.NetworkData.ProductDefectRemedy`。

本专题依据《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，已入库 `network_data_security_regulation`）第十条，核验产品服务符合强制性国家标准、发现安全缺陷漏洞后的补救告知报告以及涉国安公益时24小时内报告的义务。

| 核验项 | 三态等式与边界 |
| --- | --- |
| 强制标准符合、发现缺陷立即补救与告知报告、涉国安公益24小时内报告 | `art10_exact` 给出完整三态公式；`art10_edges` 覆盖不提供产品服务、无缺陷、补救告知报告、24小时报告、不合规与待定边界 |

模型以 `FactStatus` 记录各项事实；标准适用、缺陷漏洞与危害认定由外部依据核定。
