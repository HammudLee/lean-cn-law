## 《民法典》第353至357条 · 建设用地使用权处分和房地联动

[《中华人民共和国民法典》](https://www.court.gov.cn/zixun/xiangqing/233181.html)（`cn_03_001`，2020 年 5 月 28 日通过，2021 年 1 月 1 日施行）。

模块 `CnLaw.Semantics.CivilCommercial.Property.ConstructionLandDisposition` · 命名空间 `CnLaw.Semantics.CivilCommercial.Property.ConstructionLandDisposition`。

分开判断处分权限、书面合同要求、约定期限上限、申请变更登记义务以及土地与建筑物一并处分的范围。

| 条款 | 判断对象与适用边界 | 证明 |
| --- | --- | --- |
| 第353条 | 除法律另有规定外，建设用地使用权人可依法处分该权利。只核本条列举的五种方式。未确定有无例外时，不能推定没有例外。 | `art353_authority_established_iff`, `art353_authority_negated_iff` |
| 第354条 | 五种处分均要求当事人以书面形式订立相应合同。仅核书面要求是否适用，未采用书面形式的法律后果另核。 | `art354_writing_established_iff`, `art354_writing_negated_iff` |
| 第354条 | 同一起点、同一单位的约定期限可等于剩余期限，多一个单位即超限。 | `art354_term_established_iff`, `art354_term_negated_iff`, `term_boundary` |
| 第355条 | 建设用地使用权转让、互换、出资或赠与的，应当申请变更登记。只核本条的申请义务。抵押登记另查，申请与登记完成分开。 | `art355_change_application_established_iff`, `art355_change_application_negated_iff` |
| 第356条 | 处分建设用地使用权时，该土地上的建筑物、构筑物及附属设施随同处分。限于本条四种方式。抵押另依第397条核对，不因本条未列抵押就允许分离抵押。 | `art356_buildings_established_iff`, `art356_buildings_negated_iff` |
| 第357条 | 处分地上建筑物等时，其占用范围内的建设用地使用权随同处分。限于本条四种方式。不能仅凭同属一个地块推及占用范围以外的部分。 | `art357_land_established_iff`, `art357_land_negated_iff` |
