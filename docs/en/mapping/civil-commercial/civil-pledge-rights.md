## Civil Code Articles 440–446 · Pledging rights, disposal and proceeds

[Civil Code of the PRC](https://www.court.gov.cn/zixun/xiangqing/233181.html), adopted 28 May 2020, effective 1 January 2021 (`cn_03_001`).

Module `CnLaw.Semantics.CivilCommercial.Property.PledgeOfRights` · namespace `CnLaw.Semantics.CivilCommercial.Property.PledgeOfRights`.

Check authority and the type of right before delivery or registration. Test restrictions after the pledge separately from duties concerning proceeds.

| Provision | Conditions and limits | Proofs |
| --- | --- | --- |
| Art. 440 | Authority is required. Items 1–3 cover the listed instruments. Item 6 includes existing and future receivables. Items 4 and 5 require transferability. Other property rights need a law or administrative regulation allowing a pledge. | `art440_eligibility_established_iff`, `art440_eligibility_negated_iff` |
| Art. 441 | For the seven listed instruments, use delivery to the pledgee with a certificate and registration without one. If certificate status is unknown, retain agreement between both tests. Special laws displace this rule. | `art441_publicity_established_iff`, `art441_publicity_negated_iff` |
| Art. 442 | For the seven listed instruments the pledgee may redeem or collect goods if the relevant date strictly precedes maturity of the main claim. Equal dates do not qualify. | `art442_early_collection_established_iff`, `art442_early_collection_negated_iff` |
| Art. 442 | For proceeds or goods collected early, the agreed arrangement must be early payment or deposit. Agreement concerns application of the assets, not the initial collection. | `art442_early_arrangement_established_iff`, `art442_early_arrangement_negated_iff` |
| Art. 443 | For eligible fund units or equity, the pledge takes effect on registration. Eligibility and underlying facts require separate verification. | `art443_equity_registration_established_iff`, `art443_equity_registration_negated_iff` |
| Art. 443 | After a pledge of fund units or equity, transfer is barred unless both parties agree. Unknown consent cannot establish lack of consent. | `art443_equity_restriction_established_iff`, `art443_equity_restriction_negated_iff` |
| Art. 443 | Proceeds from transfer of pledged fund units or equity must go to early payment to the pledgee or deposit. Consent does not waive this duty. | `art443_equity_proceeds_established_iff`, `art443_equity_proceeds_negated_iff` |
| Art. 444 | For eligible pecuniary IP rights, the pledge takes effect on registration. Eligibility and underlying facts require separate verification. | `art444_ip_registration_established_iff`, `art444_ip_registration_negated_iff` |
| Art. 444 | After a pledge of pecuniary IP rights, transfer or licensing is barred unless both parties agree. Unknown consent cannot establish lack of consent. | `art444_restriction_established_iff`, `art444_restriction_negated_iff` |
| Art. 444 | Proceeds from transfer or licensing of pledged pecuniary IP rights must go to early payment to the pledgee or deposit. Consent does not waive this duty. | `art444_ip_proceeds_established_iff`, `art444_ip_proceeds_negated_iff` |
| Art. 445 | For eligible receivables, the pledge takes effect on registration. Eligibility and underlying facts require separate verification. | `art445_receivable_registration_established_iff`, `art445_receivable_registration_negated_iff` |
| Art. 445 | After a pledge of receivables, transfer is barred unless both parties agree. Unknown consent cannot establish lack of consent. | `art445_receivable_restriction_established_iff`, `art445_receivable_restriction_negated_iff` |
| Art. 445 | Proceeds from transfer of pledged receivables must go to early payment to the pledgee or deposit. Consent does not waive this duty. | `art445_receivable_proceeds_established_iff`, `art445_receivable_proceeds_negated_iff` |
| Art. 446 | Apply relevant rules of Section 1 in addition to this section. Determine relevance individually. Do not impose delivery on all registered pledges. | `art446_supplement_established_iff`, `art446_supplement_negated_iff` |
