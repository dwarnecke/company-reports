# Amazon.com, Inc. — Review stage

No correction is required. The independently rebuilt DCF reproduces every Refute-stage outcome, the applied findings, the $232.54 weighted fair value, and the final JSON. Compare adopted no subsequent changes, so no schedules changed and none are reprinted.

## Independent recomputation

The review rebuilt all five outcomes directly from their segment-growth, margin, reinvestment, financing and terminal drivers without importing the earlier calculation scripts. Inputs remained `r = 9.56%`, `g = 3.50%`, tax rate `21%`, diluted shares `10,945.138 million`, and debt share `L = 43.100208%`.

Periods 2–10 use the corrected rolling-year construction: 46/365 of the preceding fiscal year plus 319/365 of the following fiscal year. USD millions except per-share values.

| Outcome | Explicit-period PV | Terminal cash | Terminal value | PV of terminal value | Excess assets | Equity value | Exact per-share value | Earlier-stage value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 AI platform scale | 1,013,331 | 370,884 | 6,120,193 | 2,456,093 | 342,321 | 3,811,746 | 348.2592485 | **$348.26** |
| O2 Capacity digestion | 697,181 | 244,736 | 4,038,541 | 1,620,706 | 342,321 | 2,660,208 | 243.0492766 | **243.05** |
| O3 Cloud commoditization | 417,692 | 109,561 | 1,807,933 | 725,541 | 342,321 | 1,485,554 | 135.7273008 | **135.73** |
| O4 Regulatory unbundling | 364,045 | 99,218 | 1,637,254 | 657,046 | 342,321 | 1,363,412 | 124.5678097 | **124.57** |
| O5 Counterparty rupture | 228,015 | 95,011 | 1,567,832 | 629,186 | 195,024 | 1,052,225 | 96.1362796 | **96.14** |

All unfloored equity values are positive, so the common-equity floor does not bind.

The reproducible decimal-arithmetic calculation and JSON validation are in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/AMZN/AMZN-20261115T074123Z-cb87/workings/06-review-recompute.ps1:64).

## Applied-finding check

| Finding | Independently reproduced effect | Review conclusion |
|---|---|---|
| R1 — rolling-period timing | O1 +$3.331833; O2 +$0.681172; O3 −$0.838649; O4 −$0.393147; O5 −$3.136874; weighted **+$0.814035** | Matches the Refute-stage effects. |
| R2 — terminal working capital | O1 +$2.740369; O2 +$1.398516; O3 +$0.210960; O4 $0.000000; O5 +$0.209114; weighted **+$1.359964** | Matches. The formula preserves period-10 working-capital investment per incremental revenue dollar. |
| R3 — O3 terminal return | O3 **−$5.639456**; weighted **−$0.845918** | Matches. Only O3’s AWS incremental return was limited to `r`. |
| R4 — D&A balance-sheet label | Base-value effect **$0.00** for every outcome | Matches. Aggregate invested capital and cash flow were unchanged. |
| R5 — pre-fade sensitivity | O1 $399.58; O2 $267.82; O3 $142.23; O4 $134.18; O5 $82.95; weighted **$257.68** | All corrected sensitivity values reproduce. Base-value effect remains $0.00. |

### Source and change-rule check

- R1 and R5 are reproduced calculation errors in the prior schedules, not external assumptions.
- R2 is internally reproducible, while Amazon’s cash-flow statements support treating the applicable operating-asset and liability movements as changes in working capital. See Amazon’s [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm), cash-flow statement pp. 3–4, and [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm), cash-flow statement pp. 36–37.
- R3 remains consistent with O3’s defining commoditization mechanism. The CMA evidence identifies AWS market power and switching/interoperability barriers, while its actions target their erosion; Anthropic’s disclosed AWS and Google/Broadcom arrangements establish observable multicloud procurement. See the [CMA cloud-services investigation](https://www.gov.uk/cma-cases/cloud-services-market-investigation), final report §§7–9 and Appendices H–J; [CMA March–October 2026 actions update](https://assets.publishing.service.gov.uk/media/6ad1cb60e5db84746b4796d1/Update_on_cloud_actions_-_covering_March_to_October_2026.pdf), pp. 2–3; Anthropic’s [Google and Broadcom compute agreement](https://www.anthropic.com/news/google-broadcom-partnership-compute) and [Amazon compute collaboration](https://www.anthropic.com/news/anthropic-amazon-compute). Once O3 ends the named AWS moat, the model policy does not permit an unsupported AWS return above `r`.
- R4 remains supported by Amazon’s broader cash-flow D&A definition and its separate PP&E disclosure: Q3 2026 Form 10-Q, cash-flow statement p. 3 and Note 8 pp. 25–26; 2025 Form 10-K, cash-flow statement p. 36 and Note 3 p. 54.
- Each applied change therefore remains either a reproduced calculation error or a sourced assumption correction allowed by the policy’s change rule.

Source locations were rechecked November 15, 2026 at 03:15 CST. The previously recorded R6 private-asset recovery limitation remains unresolved and unapplied; it is not duplicated as a Review-stage finding.

## Consistency checks

- Probabilities total exactly `1.00`, within `1e-9`.
- Full-precision weighted value: `232.5431560463`, rounding to **$232.54**.
- Weighted value from the displayed two-decimal outcomes: `232.5446`, also rounding to **$232.54**.
- The Refute change log contains every changed outcome: R1 and R2 cover O1–O5; R3 covers O3; R4 and R5 record their zero base-value effects.
- Compare adopted no discrepancies and therefore required no additional change-log entries.
- The final JSON parses as five objects, contains exactly `name`, `probability`, and `fair_value`, and matches the outcome table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI platform scale | 30% | $348.26 |
| O2 | Capacity digestion | 35% | $243.05 |
| O3 | Cloud commoditization | 15% | $135.73 |
| O4 | Regulatory unbundling | 12% | $124.57 |
| O5 | Counterparty rupture | 8% | $96.14 |

Weighted fair value: **$232.54 per share**

Ledger: ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect

No Review-stage rows. Nothing required fixing, and no larger unsupported applied change was identified.

```json
[
  {"name": "AI platform scale", "probability": 0.30, "fair_value": 348.26},
  {"name": "Capacity digestion", "probability": 0.35, "fair_value": 243.05},
  {"name": "Cloud commoditization", "probability": 0.15, "fair_value": 135.73},
  {"name": "Regulatory unbundling", "probability": 0.12, "fair_value": 124.57},
  {"name": "Counterparty rupture", "probability": 0.08, "fair_value": 96.14}
]
```