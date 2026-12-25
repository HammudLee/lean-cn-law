# 《网络数据安全管理条例》第二十六至二十七条：境外代表信息报送与个人信息合规审计

模块 `CnLaw.Semantics.Economic.NetworkData.PersonalInfoAudit`，命名空间 `CnLaw.Semantics.NetworkData.PersonalInfoAudit`。

本专题依据《网络数据安全管理条例》（国务院令第 790 号，2024-09-24 公布，2025-01-01 施行，已入库 `network_data_security_regulation`）第二十六至二十七条，核验境外处理者境内机构或代表信息报送与个人信息合规审计义务。

| 条文 | 合规判断 | 主要定理 |
| --- | --- | --- |
| 第二十六条 | 境外网络数据处理者处理境内自然人个人信息，并依个保法第五十三条设立境内专门机构或指定代表的，应将机构名称或代表姓名、联系方式等报送所在地设区的市级网信部门。 | `art26_exact`、`art26_established_iff`、`art26_negated_iff` |
| 第二十七条 | 网络数据处理者应定期自行或委托专业机构对其处理个人信息遵守法律、行政法规情况进行合规审计。 | `art27_exact`、`art27_established_iff`、`art27_negated_iff` |

模型以 `FactStatus` 记录各要件：全部成立才合规，任一明确否定即不合规，无否定但有事项待核时保持未定。是否应设机构或代表、报送内容是否完整、审计周期与专业机构资质由外部事实核定；本专题不处理行政处罚。
