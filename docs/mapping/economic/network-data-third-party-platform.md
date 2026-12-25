# 《网络数据安全管理条例》第四十条：网络平台第三方产品服务与预装应用设备义务

模块 `CnLaw.Semantics.Economic.NetworkData.ThirdPartyPlatformDuties`，命名空间 `CnLaw.Semantics.NetworkData.ThirdPartyPlatformDuties`。

本专题依据《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，已入库 `network_data_security_regulation`）第四十条，核验平台及预装应用设备生产者对第三方产品服务提供者的数据安全管理义务与第三方违法违约致害的责任触发。

| 核验项 | 合规/触发判断 | 主要定理 |
| --- | --- | --- |
| 第一、二款：平台及预装应用设备生产者明确第三方数据安全义务并督促管理 | 不属主体时不触发；属主体时两项均成立才合规 | `art40_exact`、`art40_established_iff`、`art40_negated_iff` |
| 第三款：第三方违法违约处理数据且造成用户损害 | 两项均成立时触发相应责任要件 | `art40LiabilityTrigger_exact`、`art40LiabilityTrigger_established_iff`、`art40LiabilityTrigger_negated_iff` |

模型以 `FactStatus` 记录各要件；第三方违法违约、用户损害、责任主体范围、归责与赔偿数额由外部事实或法律另行核定；第四款鼓励保险不并入强制合规判断。
