# Review

No review-stage model error was found. The refute-corrected valuations reproduce exactly, all applied findings remain supported, probabilities sum to 1, and the final JSON parses and matches the cents-rounded outcome table. Compare made no model changes.

All financial-statement and schedule amounts below are USD millions except per-share values. Valuation date: November 11, 2026.

## Recomputed changed schedules

Only R8 changed forecast cash flows. It allocates the model’s $1 million full-Q4 tax estimate between elapsed and future portions:

- Future tax: `$1 × 51 / 92 = $0.554347826087`
- Period-1 present value: `$0.554347826087 / 1.0939 = $0.506762799238`
- Effect per share: `-$0.506762799238 / 961.776919 = -$0.000526902642`

The $1 million tax input remains a labeled model judgment, not company guidance. Opendoor’s actual Q4 guidance covers revenue, contribution profit direction, adjusted EBITDA and SBC, but does not provide tax guidance. [Opendoor, “Third Quarter 2026 Financial Results,” Exhibit 99.1, “Guide Posts—Q4 2026 Outlook,” retrieved November 11, 2026 at 18:12 CT](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm).

Period 1 ends November 11, 2027. Every amount in this table is derived.

| ID | Revenue | Tax before | Tax after | Net income before | Net income after | Owner cash before | Owner cash after | PV owner cash before | PV owner cash after |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 3,475.000000 | 0.000000 | 0.554348 | -615.999993 | -616.554341 | -571.450523 | -572.004870 | -522.397406 | -522.904169 |
| B | 4,600.000000 | 0.000000 | 0.554348 | -556.749993 | -557.304341 | -554.738366 | -555.292713 | -507.119815 | -507.626578 |
| C | 4,955.000000 | 0.000000 | 0.554348 | -514.624993 | -515.179341 | -529.370698 | -529.925046 | -483.929699 | -484.436462 |

No baseline figure, capex, D&A, working-capital assumption or terminal schedule changed.

## Valuation reconstruction

Formula: `unfloored equity = PV explicit owner cash + PV terminal value + $483 excess assets − $110.905764537315 post-balance-sheet adjustment`.

| ID | PV explicit | Terminal value at P10 | PV terminal | Unfloored equity | Recomputed/share | Refute/share | Difference |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | -861.728667 | 1,727.653235 | 704.174598 | 214.540166 | 0.223066452930 | 0.223066452930 | 0.000000000000 |
| B | -842.049848 | 2,818.734320 | 1,148.888600 | 678.932987 | 0.705915242188 | 0.705915242188 | 0.000000000000 |
| C | -56.960885 | 5,214.167380 | 2,125.243737 | 2,440.377087 | 2.537362915361 | 2.537362915361 | 0.000000000000 |

Controlled Runoff was also rechecked because R4 changed its description. Its unfloored value remains `-$1.536311358579` per share, so the common-equity floor still produces `$0.00`. Its periods 1–5 owner-cash margins reproduce at `-26.6885%`, `-31.1583%`, `-39.5587%`, `-54.2043%` and `-88.7147%`, supporting the corrected “deeply negative runoff cash flow” description.

## Applied-finding checks

- **R1—calculation error:** The pre-fade diagnostic was independently rerun with the corrected capex formula. The nonzero diagnostic changes reproduce as A: `$1.369483549093 → $1.544523710065` (`+$0.175040160972`) and C: `$1.308343821944 → $1.304051181767` (`-$0.004292640176`). It does not alter base-case outcome values.

- **R3—assumption:** Reclassifying the integrated-workflow claim from a durable process moat remains supported. The company labels the cost curve illustrative and states that task mix changed and measured throughput does not measure AI-attributable savings. [Opendoor, “3Q 2026 Supplemental Earnings Presentation,” pp. 10–12, retrieved November 11, 2026 at 18:12 CT](https://investor.opendoor.com/static-files/4c63383d-5815-45e9-8d97-f220167d951b). Terminal implied returns on new capital remain A `9.3900%`, B `9.0637%`, C `9.3900%`, D `3.4225%`, and E/F `0%`, none above the `9.39%` hurdle; valuation effect remains zero.

- **R4—assumption/transcription:** Controlled Runoff’s former positive margin description contradicted its schedule. The revised description is supported by the reproduced negative owner-cash margins above; its zero equity value is unchanged.

- **R8—calculation error:** The future Q4 tax allocation and `-$0.000526902642` effect on each of A, B and C reproduce. The probability-weighted effect is `-$0.000252913268`. D, E and F remain below zero before applying the common-equity floor.

Opendoor’s reported Q3 figures—3.7% GAAP gross margin, 3.3% contribution margin and a $53 million current-period inventory valuation adjustment—also remain consistent with not treating recent operational gains as demonstrated terminal process power. This is a classification judgment based on the company’s reported figures. [Opendoor, “3Q 2026 Supplemental Earnings Presentation,” p. 17, retrieved November 11, 2026 at 18:12 CT](https://investor.opendoor.com/static-files/4c63383d-5815-45e9-8d97-f220167d951b).

## Integrity checks

- Internal probabilities: `1.000000000000`
- Internal weighted value using unrounded outcomes: `$0.435071301501 → $0.44`
- Weighted value using the final cents-rounded table: `$0.435600000000 → $0.44`
- Six unique IDs; all have a name, probability and value.
- JSON parses as a bare six-object array, contains exactly the five required fields and matches the table.
- All applied refute changes appear in the prior change log; Compare adopted no discrepancy.
- Reproducible calculation: [06-review-final.ps1](/C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261111T225602Z-3971/workings/06-review-final.ps1:1), SHA-256 `DD4E0FA199D2E138B45BFD6767920DE171E04D85FE4A3F9200AE6FD4B293C0E8`.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Fee Platform | 0.18 | $0.22 |
| B | Integrated Hybrid | 0.20 | $0.71 |
| C | Underwriting Scale | 0.10 | $2.54 |
| D | Marginal Survivor | 0.26 | $0.00 |
| E | Controlled Runoff | 0.18 | $0.00 |
| F | Restructuring | 0.08 | $0.00 |

**Weighted fair value: $0.44**

**Ledger:** No rows. No error required fixing, and no larger unsupported applied change was identified.

```json
[
  {"id":"A","name":"Fee Platform","description":"Listing, mortgage, title, escrow and other fee services become primary, principal inventory shrinks, and stabilized owner cash margin reaches 5% to 8% with little working-capital investment.","probability":0.18,"fair_value":0.22},
  {"id":"B","name":"Integrated Hybrid","description":"Cash and Cash Now, More Later remain material alongside growing fee services, facilities remain available, and stabilized owner cash margin reaches 1.5% to 3%.","probability":0.20,"fair_value":0.71},
  {"id":"C","name":"Underwriting Scale","description":"Principal underwriting remains dominant while data and execution lift contribution margin to roughly 6% to 7% and owner cash margin to 2% to 3% with workable financing.","probability":0.10,"fair_value":2.54},
  {"id":"D","name":"Marginal Survivor","description":"The mixed business survives with intermittent contribution coverage and recurring funding needs but no durable economics, leaving normalized owner cash around negative 1% to positive 0.5%.","probability":0.26,"fair_value":0.00},
  {"id":"E","name":"Controlled Runoff","description":"Principal acquisition is wound down without default, inventory sales repay asset debt, and deeply negative runoff cash flow plus an undersized fee business leave common equity at zero.","probability":0.18,"fair_value":0.00},
  {"id":"F","name":"Restructuring","description":"A housing or inventory loss combines with adverse regulation or unavailable funding, causing default or restructuring and no recovery for current common equity.","probability":0.08,"fair_value":0.00}
]
```