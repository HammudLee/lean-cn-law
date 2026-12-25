# 《网络数据安全管理条例》第15条客户尽职调查边界

[English](../../en/topics/economic/network-data-customer-diligence.md) · [Lean 模型](../../../CnLaw/Semantics/Economic/NetworkData/CustomerDueDiligence.lean) · [映射分片](../../mapping/economic/network-data-customer-diligence.md)

《网络数据安全管理条例》（国务院令第 790 号，2025-01-01 施行）第15条规定银行业金融机构、非银行支付机构在开户、提供支付结算及业务关系存续期间应建立客户尽职调查制度、识别受益所有人、采取相应风险管理措施。本专题以三值 `FactStatus` 核验该义务。

## 模型边界

- 非相关机构或未触发服务/关系时不适用；触发时三项义务均成立才合规。
- 任一明确否定即不合规；无明确否定但有待核事项时保持未定。
- 具体尽调程序、受益所有人识别标准与风险管理充分性由外部依据核定。
