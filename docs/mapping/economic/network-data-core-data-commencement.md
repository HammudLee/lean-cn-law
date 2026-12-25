# 《网络数据安全管理条例》第六十三至六十四条：核心数据特别规则与施行日期

模块 `CnLaw.Semantics.Economic.NetworkData.CoreDataAndCommencement`，命名空间 `CnLaw.Semantics.NetworkData.CoreDataAndCommencement`。

本专题依据《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，已入库 `network_data_security_regulation`）第六十三至六十四条，核验核心数据处理按国家有关规定执行及整条例施行日期边界。

| 条文 | 核验判断 | 主要定理 |
| --- | --- | --- |
| 第六十三条 | 开展核心数据网络数据处理活动的，按国家有关规定执行；未开展时不触发。 | `art63_exact`、`art63_established_iff`、`art63_negated_iff` |
| 第六十四条 | 本条例自2025年1月1日起施行；2024-12-31未施行，2025-01-01已施行。 | `art64_in_force_iff`、`art64_cliff_concrete` |

模型以 `FactStatus` 记录核心数据处理与合规状态，日期以 `YYYYMMDD` 整数比较；具体国家规定与个案溯及力由外部核查。
