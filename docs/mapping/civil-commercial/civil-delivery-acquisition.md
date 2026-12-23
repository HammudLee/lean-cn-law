## 《民法典》第224至232条 · 动产交付、物权取得与处分登记

[《中华人民共和国民法典》](https://www.court.gov.cn/zixun/xiangqing/233181.html)（`cn_03_001`，2020 年 5 月 28 日通过，2021 年 1 月 1 日施行）。

模块 `CnLaw.Semantics.CivilCommercial.Property.DeliveryAndAcquisition` · 命名空间 `CnLaw.Semantics.CivilCommercial.Property.DeliveryAndAcquisition`。

各项判断以同一核查时点为准。分别核对动产交付规则、对抗限制、其他物权变动原因和处分登记障碍。

| 条款 | 判断对象与适用边界 | 证明 |
| --- | --- | --- |
| 第224条 | 一般情形下，动产物权设立或转让自交付时生效。其余生效要件另核。适用特别规定时只排除这条一般路径。 | `art224_delivery_established_iff`, `art224_delivery_negated_iff` |
| 第225条 | 特殊动产物权变动未经登记，不得对抗善意第三人。只核本条的对抗障碍。第三人资格另核，排除障碍也不保证对抗成功。 | `art225_opposition_bar_established_iff`, `art225_opposition_bar_negated_iff` |
| 第226条 | 权利人事先已占有动产的，物权自民事法律行为生效时发生效力。事后才取得占有不满足此项前提。 | `art226_prior_possession_established_iff`, `art226_prior_possession_negated_iff` |
| 第227条 | 第三人先占有动产时，交付义务人可用转让返还原物请求权代替交付。核对是否已完成这一替代方式。只提出返还请求不能代替转让请求权。 | `art227_substitution_established_iff`, `art227_substitution_negated_iff` |
| 第228条 | 转让动产物权并约定由出让人继续占有时，物权自该约定生效时发生效力。单有继续占有事实不能替代双方约定。 | `art228_retained_possession_established_iff`, `art228_retained_possession_negated_iff` |
| 第229条 | 直接导致物权变动的法律文书或征收决定等自生效时引起变动。只确认原有权利、未改变物权关系的文书不触发本条。 | `art229_instrument_established_iff`, `art229_instrument_negated_iff` |
| 第230条 | 因继承取得物权的，取得时点为继承开始时。继承人资格、遗产范围与放弃继承等另核，后续处分登记不参与本项判断。 | `art230_inheritance_established_iff`, `art230_inheritance_negated_iff` |
| 第231条 | 因事实行为设立或消灭物权，以事实行为成就为准。开工本身不能证明建造已经成就，具体成就标准另核。 | `art231_factual_act_established_iff`, `art231_factual_act_negated_iff` |
| 第232条 | 处分依本节享有的不动产物权，依法需要登记而未登记的，不发生物权效力。只核处分的物权效力障碍，不判断合同效力，也不倒推原物权不存在。 | `art232_disposition_bar_established_iff`, `art232_disposition_bar_negated_iff` |
