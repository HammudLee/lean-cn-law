## Civil Code Articles 353–357 · Disposition of construction land use rights and attached buildings

[Civil Code of the PRC](https://www.court.gov.cn/zixun/xiangqing/233181.html), adopted 28 May 2020, effective 1 January 2021 (`cn_03_001`).

Module `CnLaw.Semantics.CivilCommercial.Property.ConstructionLandDisposition` · namespace `CnLaw.Semantics.CivilCommercial.Property.ConstructionLandDisposition`.

Test authority, writing, the agreed term, the duty to apply for registration of a change and the scope of joint disposition separately.

| Provision | Conditions and limits | Proofs |
| --- | --- | --- |
| Art. 353 | A holder may dispose of the right by transfer, exchange, capital contribution or gift, or mortgage, subject to statutory exceptions. Do not assume that an unverified exception is absent. | `art353_authority_established_iff`, `art353_authority_negated_iff` |
| Art. 354 | A written contract is required for transfer, exchange, capital contribution or gift, and for mortgage. The consequences of a failure to use writing are separate. | `art354_writing_established_iff`, `art354_writing_negated_iff` |
| Art. 354 | With a common start and unit, equality satisfies the cap. One unit more exceeds it. | `art354_term_established_iff`, `art354_term_negated_iff`, `term_boundary` |
| Art. 355 | For transfer, exchange, capital contribution or gift of the land use right, the parties must apply for registration of the change. Application and completion differ. Check mortgage registration separately. | `art355_change_application_established_iff`, `art355_change_application_negated_iff` |
| Art. 356 | For transfer, exchange, capital contribution or gift of the land use right, include the buildings, structures and ancillary facilities attached to that land. Check mortgages under Article 397 separately. | `art356_buildings_established_iff`, `art356_buildings_negated_iff` |
| Art. 357 | For transfer, exchange, capital contribution or gift of a building, structure or ancillary facility, include the land use right within the occupied area. Do not infer coverage of the whole parcel. | `art357_land_established_iff`, `art357_land_negated_iff` |
