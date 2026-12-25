# 《网络数据安全管理条例》第十五条：银行及非银行支付机构客户尽职调查义务

模块 `CnLaw.Semantics.Economic.NetworkData.CustomerDueDiligence`，命名空间 `CnLaw.Semantics.NetworkData.CustomerDueDiligence`。

本专题依据《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，已入库 `network_data_security_regulation`）第十五条，核验银行及非银行支付机构在开户、支付结算及业务关系存续期间建立客户尽职调查制度、识别受益所有人、采取风险管理措施三项义务。

| 核验项 | 合规判断 | 主要定理 |
| --- | --- | --- |
| 机构身份与服务/关系触发时，建立尽调制度、识别受益所有人、采取风险管理措施 | 未触发时不适用；触发时三项均成立才合规；任一明确否定即不合规；事实待核保持未定 | `art15_exact`、`art15_established_iff`、`art15_negated_iff` |

模型以 `FactStatus` 记录触发与三项义务；具体尽调程序、受益所有人识别标准与风险管理充分性由外部依据核定。
