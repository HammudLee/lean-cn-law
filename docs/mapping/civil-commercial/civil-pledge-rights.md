## 《民法典》第440至446条 · 权利质押的设立、处分和价款处理

[《中华人民共和国民法典》](https://www.court.gov.cn/zixun/xiangqing/233181.html)（`cn_03_001`，2020 年 5 月 28 日通过，2021 年 1 月 1 日施行）。

模块 `CnLaw.Semantics.CivilCommercial.Property.PledgeOfRights` · 命名空间 `CnLaw.Semantics.CivilCommercial.Property.PledgeOfRights`。

先核处分权限及权利类别，再核交付或登记。出质后分别判断处分限制与所得价款用途。

| 条款 | 判断对象与适用边界 | 证明 |
| --- | --- | --- |
| 第440条 | 有处分权且属于列举范围或有法定兜底依据的权利可出质。第四、五项还要核对可转让性。第七项依据限于法律、行政法规。 | `art440_eligibility_established_iff`, `art440_eligibility_negated_iff` |
| 第441条 | 本条列举的七类权利有凭证时以交付质权人为准，无凭证时以出质登记为准。仅核一般设立时点。法律另有规定时另查。凭证状态待核时，仅在两种路径同向时取其共同结果。 | `art441_publicity_established_iff`, `art441_publicity_negated_iff` |
| 第442条 | 相应日期先于主债权到期的，质权人可兑现或提货。同日不属于先于。兑取后如何处理另核。 | `art442_early_collection_established_iff`, `art442_early_collection_negated_iff` |
| 第442条 | 提前兑取后，可与出质人协议用所得价款或货物提前清偿债务或提存。协议针对处置用途，不把协议作为前项提前兑取的条件。 | `art442_early_arrangement_established_iff`, `art442_early_arrangement_negated_iff` |
| 第443条 | 基金份额或股权质权自出质登记时设立。仅核本条设立时点，基础事实及出质资格另核。 | `art443_equity_registration_established_iff`, `art443_equity_registration_negated_iff` |
| 第443条 | 基金份额或股权出质后，未经双方协商同意不得转让。同意待核时不能直接认定未经同意。双方同意只排除本款限制。 | `art443_equity_restriction_established_iff`, `art443_equity_restriction_negated_iff` |
| 第443条 | 出质人应将所得价款向质权人提前清偿债务或提存。只判断价款处理义务是否触发。双方同意处分不免除此项义务。 | `art443_equity_proceeds_established_iff`, `art443_equity_proceeds_negated_iff` |
| 第444条 | 知识产权中的财产权质权自出质登记时设立。仅核本条设立时点，基础事实及出质资格另核。 | `art444_ip_registration_established_iff`, `art444_ip_registration_negated_iff` |
| 第444条 | 知识产权中的财产权出质后，未经双方协商同意不得转让或许可他人使用。同意待核时不能直接认定未经同意。双方同意只排除本款限制。 | `art444_restriction_established_iff`, `art444_restriction_negated_iff` |
| 第444条 | 出质人应将所得价款向质权人提前清偿债务或提存。只判断价款处理义务是否触发。双方同意处分不免除此项义务。 | `art444_ip_proceeds_established_iff`, `art444_ip_proceeds_negated_iff` |
| 第445条 | 应收账款质权自出质登记时设立。仅核本条设立时点，基础事实及出质资格另核。 | `art445_receivable_registration_established_iff`, `art445_receivable_registration_negated_iff` |
| 第445条 | 应收账款出质后，未经双方协商同意不得转让。同意待核时不能直接认定未经同意。双方同意只排除本款限制。 | `art445_receivable_restriction_established_iff`, `art445_receivable_restriction_negated_iff` |
| 第445条 | 出质人应将所得价款向质权人提前清偿债务或提存。只判断价款处理义务是否触发。双方同意处分不免除此项义务。 | `art445_receivable_proceeds_established_iff`, `art445_receivable_proceeds_negated_iff` |
| 第446条 | 权利质权除适用本节外，还适用本章第一节有关规定。关联性须逐条核对，不将动产质权的交付要求一概套用于登记设立的质权。 | `art446_supplement_established_iff`, `art446_supplement_negated_iff` |
