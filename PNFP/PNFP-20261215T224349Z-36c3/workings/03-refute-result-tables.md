## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The partial-quarter bridge blended loan mark interest and BHG fees twice in P1. Model driver script and Pinnacle December 8-K exhibit, slides 7–10. | Confirmed, applied | +$0.0012 |
| F2 | Assumption | Late-period acquisition amortization left less carrying value than the remaining life of Pinnacle’s wealth customer intangible implies. Pinnacle Q3 10-Q, Notes 2 and 6. | Confirmed, applied | +$0.1168 |
| F3 | Calculation error | The original perpetuity grew finite loan-mark income and purchase-accounting amortization indefinitely. Pinnacle Q3 10-Q, Note 6, and Q3 earnings presentation, slide 24. | Confirmed, applied | +$0.1302 |
| F4 | Calculation error | The resolution used the carrying value of preferred stock for the senior liquidation claim. Pinnacle January 2026 S-3ASR, Description of Capital Stock. | Confirmed, applied | +$0.0000 |
| F5 | Outside discrepancy | The Goldman coverage summary from Investing.com, an AI-assisted media lead, flagged a $600m bank-note issue missing from the model, confirmed in Pinnacle’s Nov. 18 8-K, Item 8.01 and Exhibit 4.1. | Confirmed, applied | −$0.8660 |
| F6 | Assumption | The tested objection that A, B, C and D overlap economically or omit a currently supported distinct path is unsupported by the December deck, Q3 10-Q Note 3 or the FDIC resolution precedent. | Rejected | — |
| F7 | Assumption | Protected excess returns lack evidence in deposit competition, adviser distribution and BHG placement, as shown by Fed Order 2025-20, the Chase expansion and Pinnacle’s Q3 and Raymond James disclosures. | Rejected | — |
| F8 | Assumption | The claim that margin recovery requires unsupported cost cuts fails because a lower credit provision drives most of the rebound, consistent with the FDIC’s loss and revenue evidence and Pinnacle’s provision disclosures. | Rejected | — |
| F9 | Outside discrepancy | Moody’s January primary credit opinion cited an end-2027 CET1 expectation above 11%, while the issuer’s October presentation states a 10.25% objective. | Rejected | — |
| F10 | Outside discrepancy | Morgan Stanley and Centerview’s filed mid-2025 advisory analyses used standalone franchises, capital distributions and exit multiples on a shorter horizon. Pinnacle–Synovus S-4, standalone dividend analyses. | Rejected | — |
| F11 | Outside discrepancy | Goldman’s forward core EPS, high-teens tangible return and multiple-based target reported by Investing.com, an AI-assisted media summary, use earnings and return definitions distinct from the DCF. | Rejected | — |
| F12 | Outside discrepancy | QDD’s normalized EPS and Simply Wall St’s rounded earnings estimates, both aggregators, leave material period-2 margin and basis differences without a forecast reconciliation. | Rejected | — |
| F13 | Outside discrepancy | Undervaluable’s automated DCF uses legacy dilution and unlevered cash flow, with an enterprise-value bridge that does not reconcile on its own displayed inputs. | Rejected | — |
| F14 | Outside discrepancy | QDD’s aggregator debt field reports zero despite the parent notes documented in Pinnacle’s May prospectus and the Q3 10-Q. | Rejected | — |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $113.3430 | $113.3430 |
| B | $70.0948 | $70.0948 |
| C | $102.4010 | $102.4010 |
| D | $0.0000 | $0.0000, unfloored −$11.2276 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Consensus, standardized adjusted | 5.5331 | 1.7555 | $11.5704 |
| 1 | Probability-weighted model | 5.4530 | 1.5427 | $10.1678 |
| 1 | A, Franchise Compounds | 5.5840 | 1.6285 | $10.7333 |
| 2 | Consensus, standardized adjusted | 5.9687 | 1.9679 | $12.9702 |
| 2 | Probability-weighted model | 5.7028 | 1.5600 | $10.2817 |
| 2 | A, Franchise Compounds | 5.9389 | 1.7398 | $11.4667 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| 1 | +127.00 | +64.54 identified | −14.85 | +77.31 residual |
| 2 | +228.11 | 0.00 identified | +8.72 | +219.39 residual |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $131.52 | $98.01 | $106.11 | $113.37 |
| B | $79.97 | $61.17 | $65.58 | $72.07 |
| C | $119.02 | $88.29 | $95.53 | $102.49 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Franchise Compounds | 0.65 | $112.72 |
| B | Franchise Leakage | 0.25 | $69.47 |
| C | BHG Funding Break | 0.09 | $101.78 |
| D | Regulatory Resolution | 0.01 | $0.00 |

**Weighted fair value $99.80 per share.**

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.65 → 0.65 | $113.34 → $113.34 |
| F1 | B | 0.25 → 0.25 | $70.09 → $70.10 |
| F1 | C | 0.09 → 0.09 | $102.40 → $102.40 |
| F2 | A | 0.65 → 0.65 | $113.34 → $113.46 |
| F2 | B | 0.25 → 0.25 | $70.10 → $70.21 |
| F2 | C | 0.09 → 0.09 | $102.40 → $102.52 |
| F3 | A | 0.65 → 0.65 | $113.46 → $113.59 |
| F3 | B | 0.25 → 0.25 | $70.21 → $70.35 |
| F3 | C | 0.09 → 0.09 | $102.52 → $102.65 |
| F4 | D | 0.01 → 0.01 | $0.00 → $0.00 (unfloored −$11.23 → −$11.20) |
| F5 | A | 0.65 → 0.65 | $113.59 → $112.72 |
| F5 | B | 0.25 → 0.25 | $70.35 → $69.47 |
| F5 | C | 0.09 → 0.09 | $102.65 → $101.78 |
| F5 | D | 0.01 → 0.01 | $0.00 → $0.00 (unfloored −$11.20 → −$11.48) |
