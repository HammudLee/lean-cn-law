# Civil Code Articles 353–357 · Disposition of construction land use rights and attached buildings

[Civil Code of the PRC](https://www.court.gov.cn/zixun/xiangqing/233181.html), adopted 28 May 2020, effective 1 January 2021 (`cn_03_001`).

Test authority, writing, the agreed term, the duty to apply for registration of a change and the scope of joint disposition separately.

## Ten years remaining

For the same starting point, a ten-year term meets a ten-year cap while eleven years exceeds it. The theorem `term_boundary` checks equality and the next unit for any remaining term. Establish both terms before comparison. Do not encode unknown terms as zero or convert calendar years to fixed day counts.

## Gift and mortgage

A gift of the land use right requires a written contract and an application to register the change. Article 356 includes attached buildings, structures and ancillary facilities. In the opposite direction, a gift of a building includes the land use right within the occupied area under Article 357. Unresolved boundaries remain open.

A mortgage alone also requires writing under Article 354. The theorem `mortgage_scope` checks that mortgage falls outside the lists in Articles 355–357. Article 397 governs joint mortgage and Article 402 deals with registration. Neither is claimed as covered here.

[Provisions and proofs](../../mapping/civil-commercial/civil-construction-land.md)
