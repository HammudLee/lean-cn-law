## Civil Code Articles 224–232 · Delivery, acquisition and registration of a disposition

[Civil Code of the PRC](https://www.court.gov.cn/zixun/xiangqing/233181.html), adopted 28 May 2020, effective 1 January 2021 (`cn_03_001`).

Module `CnLaw.Semantics.CivilCommercial.Property.DeliveryAndAcquisition` · namespace `CnLaw.Semantics.CivilCommercial.Property.DeliveryAndAcquisition`.

Each test uses a specified time of inquiry. Delivery, protection against third parties, other grounds of acquisition and registration of a later disposition are separate questions.

| Provision | Conditions and limits | Proofs |
| --- | --- | --- |
| Art. 224 | For creation or transfer of a movable right, delivery triggers the ordinary timing rule unless a special law governs. Check other requirements separately. | `art224_delivery_established_iff`, `art224_delivery_negated_iff` |
| Art. 225 | An unregistered change involving a special movable cannot be invoked against a protected good-faith third party. Removing this bar alone does not establish priority. | `art225_opposition_bar_established_iff`, `art225_opposition_bar_negated_iff` |
| Art. 226 | If the right holder already possessed the movable before creation or transfer, the operative event is the legal act taking effect. Later possession does not qualify. | `art226_prior_possession_established_iff`, `art226_prior_possession_negated_iff` |
| Art. 227 | Where a third party held the movable beforehand, the delivery obligor may substitute an effective assignment of the return claim. Merely demanding return does not complete that route. | `art227_substitution_established_iff`, `art227_substitution_negated_iff` |
| Art. 228 | For a transfer, the operative event is the agreement on the transferor retaining possession taking effect. Continued possession alone does not suffice. | `art228_retained_possession_established_iff`, `art228_retained_possession_negated_iff` |
| Art. 229 | A qualifying instrument or expropriation decision must itself change the right and have taken effect. Mere confirmation of existing title is insufficient. | `art229_instrument_established_iff`, `art229_instrument_negated_iff` |
| Art. 230 | With inheritance entitlement verified for this asset, acquisition takes effect when succession starts. Check eligibility, the estate and renunciation separately. | `art230_inheritance_established_iff`, `art230_inheritance_negated_iff` |
| Art. 231 | A qualifying factual act that creates or extinguishes a right must be complete. Starting work alone does not show completion. | `art231_factual_act_established_iff`, `art231_factual_act_negated_iff` |
| Art. 232 | For an immovable right held under this section, missing registration required by law bars the proprietary effect of the disposition. This says nothing about the contract or original acquisition. | `art232_disposition_bar_established_iff`, `art232_disposition_bar_negated_iff` |
