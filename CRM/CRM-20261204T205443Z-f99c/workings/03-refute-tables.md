# Salesforce Refute tables
December 4, 2026. USD billions unless stated otherwise.
 
## Findings
 
| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | P1 cash flow counted acquired Braze operating working capital as an operating cash movement. Salesforce October 10-Q, cash-flow statement, and Braze July 10-Q, balance sheet. | Confirmed | −$0.21 |
| F2 | Calculation error | The D fade stress let a carrying-value limit override the P5 D&A ratio. Original model script and independent replay. | Confirmed | +$0.00 |
| F3 | Assumption | The coexistence and paid-execution cases would duplicate one another if Salesforce charged third-party agents on a single basis. Salesforce December 2 agency pricing announcement. | Rejected | — |
| F4 | Assumption | The group terminal return premium would lack support if the record and permission switching barrier applied only to a small part of the business. October 10-Q, Accenture Copilotforce, and Microsoft Dynamics 365 Activate. | Rejected | — |
| F5 | Outside discrepancy | Morningstar professional equity research values a longer unlevered forecast with older capitalization inputs. February equity analyst report, pp. 16 and 20. | Rejected | — |
| F6 | Outside discrepancy | MCH automated independent research uses $28 billion of net debt and roughly 780 million diluted shares in its five-year DCF. Model Appendix and October 10-Q. | Rejected | — |
| F7 | Outside discrepancy | BofA sell-side research quoted by Kiplinger cited AI monetization signals that could favor paid execution. December 3 coverage and Salesforce December 2 pricing and results release. | Rejected | — |
| F8 | Outside discrepancy | MarketScreener aggregator earnings exceed the most likely case after date alignment, with publicly unavailable accounting inputs. Projected Income Statement. | Rejected | — |

## Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| A | $216.36 | $216.15 |
| B | $322.77 | $322.56 |
| C | $92.99 | $92.76 |
| D | $66.53 | $66.29 |
| E | $0.00 | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | Rebased consensus | 49.849 | 7.391 | $9.17 |
| P1 | Probability-weighted model, conditional on going concern | 50.444 | 6.491 | $8.05 |
| P1 | A, most likely | 50.434 | 6.557 | $8.14 |
| P2 | Rebased consensus | 54.517 | 9.035 | $11.21 |
| P2 | Probability-weighted model, conditional on going concern | 54.416 | 6.866 | $8.52 |
| P2 | A, most likely | 54.695 | 7.479 | $9.28 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +0.83326850 | Not computable | −0.07600223 | Not computable separately. Basis and margin together +0.90927073 |
| P2 | +1.55516665 | Not computable | −0.02437833 | Not computable separately. Basis and margin together +1.57954498 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $254.27 | $188.01 | $192.50 | $199.29 |
| B | $385.15 | $276.56 | $284.21 | $275.30 |
| C | $105.38 | $83.18 | $77.71 | $70.49 |
| D | $75.34 | $59.44 | $53.61 | $49.78 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core customer record retained, shared AI economics | 0.55 | $216.15 |
| B | Salesforce becomes the paid execution layer | 0.25 | $322.56 |
| C | Competitive displacement | 0.15 | $92.76 |
| D | Sustained trust impairment | 0.04 | $66.29 |
| E | Credit restructuring | 0.01 | $0.00 |

Weighted fair value $216.09.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.55 → 0.55 | $216.36 → $216.15 |
| F1 | B | 0.25 → 0.25 | $322.77 → $322.56 |
| F1 | C | 0.15 → 0.15 | $92.99 → $92.76 |
| F1 | D | 0.04 → 0.04 | $66.53 → $66.29 |
