# PANW · 07 Review

**Final probability-weighted fair value is $61.78 per diluted share as of December 1, 2026.** I moved one month of Centripetal judgment interest into the opening balance, corrected Refute’s description of remaining CyberArk severance cash, and corrected the reported effect of its amortization finding. The timing fix increases the unrounded weighted value by **$0.00002498 per share**. Every outcome keeps its probability and its value to the cent.

## Rebuild and source checks

I rebuilt A–D from the segment, cost and reinvestment inputs, and E from its recovery assumptions. Before the Review fixes, all five values reproduced Refute and Compare to four decimal places. The rebuild ties each annual operating balance sheet to debt plus equity, and owner cash flow to net income less net investment plus net borrowing. It discounts cash at each December period end and recomputes terminal investment as `g / R × NOPAT`. The discount test `121 / (1.10 × 1.10) = 100` passed. The script also verified all **19** Refute and Compare change-log entries against the independently computed values. [07-review-dcf.ps1](</C:/Users/Dylan/projects/company-reports/PANW/PANW-20261202T040959Z-b5bc/workings/07-review-dcf.ps1>)

The December 1 Treasury **10-year par yield of 5.06%** and Damodaran’s **4.62%** trailing-12-month adjusted-payout premium give **9.68%** exactly. The filed trailing bridge reproduces **$12.451 billion** of revenue, **$482 million** of operating income and **$455 million** of net income. Opening excess assets remain **$8.304 billion**, the valuation share count remains **838 million**, and `L` remains **8.658202862%**. E’s modeled recovery is **−$3.540 billion**, or **−$2.919103 per share** discounted from P4 before the zero equity floor. Sources were reopened December 1, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve CMT Rates, December 1, 10-year column](https://home.treasury.gov/?trk=article-ssr-frontend-pulse_little-text-block), [Aswath Damodaran, December 1 implied equity risk premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [PANW FY2026 10-K, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000023/panw-20260731.htm), [PANW October 2026 10-Q, cover, statements and Notes 9 and 16](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm)

- **R1 · Receivables.** The filing confirms a **$73 million** federal receivable and a separate **$81 million** Israeli R&D credit asset. Israel’s Innovation Authority confirms the conditional cash-grant route from the fourth tax year. The retained P2 and P4 realization dates are model judgments. The weighted effect reproduces at **+$0.133187**. [PANW October 10-Q, Notes 14–15](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm), [Israel Innovation Authority, R&D tax reform, utilization and cash-grant provisions](https://innovationisrael.org.il/2026-tax-reform-corporations/)
- **R2 · Severance.** The October filing supports paying the **$12 million** accrued liability through P1 working capital, reproducing **−$0.012476**. Refute’s explanation misread the **$60 million** total plan estimate as a cash budget. The company had recognized **$49 million** through July, including **$17 million** of equity compensation, and another **$4 million** in the October quarter. That leaves **$7 million** of estimated expense and **up to $19 million** of remaining cash, including the opening accrual. The corrected allocation fits inside the existing P1 integration budget. [PANW FY2026 10-K, Note 8, CyberArk acquisition and severance](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000023/panw-20260731.htm), [PANW October 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm)
- **R3 · Judgment interest.** The filing confirms the **$153 million** October accrual and **$2 million** quarterly interest charge. Federal law supports interest through payment. Refute’s modeled **$177.666667 million** P3 payment reproduces, as does the original **−$0.022179** weighted effect. Review moves the **$0.666667 million** November accrual into the December 1 opening liability. P1 recognizes **$8 million** of interest. The total P3 cash payment stays at **$177.666667 million** under the retained accrual and settlement assumptions. [PANW October 10-Q, Note 10, Centripetal litigation](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm), [28 U.S.C. §1961(a)–(b)](https://www.govinfo.gov/content/pkg/USCODE-2024-title28/html/USCODE-2024-title28-partV-chap125-sec1961.htm)
- **R4 · Finite amortization.** The filing confirms **$6.869 billion** of scheduled legacy amortization. Under the existing allocation, B and C have **$138 million** remaining in P11, producing a **$11.986 million** present value under the retained 24% tax assumption. The correction to the perpetuity reproduces at **+$0.685163211** per share. Refute printed **+$0.685164** because it subtracted weighted values already rounded to six decimals. [PANW October 10-Q, Note 8, future amortization schedule](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm), [05-refute-dcf.ps1, bridge calculation](</C:/Users/Dylan/projects/company-reports/PANW/PANW-20261202T040959Z-b5bc/workings/05-refute-dcf.ps1>)
- **R5 · Secure compute return.** Fortinet’s filed operating income, IP gain and average assets reproduce the **15.64554%** recurring benchmark. Protected businesses account for **56.5920%** of D’s modeled positive EBIT. Combining that share at the benchmark with the remainder at 9.68% gives **12.3435%**, supporting Refute’s **12.30%** input. CoreWeave’s published competing services support the treatment of compute. The weighted effect reproduces at **−$0.066449**. [Fortinet FY2025 10-K, Item 8, statements of operations and balance sheets](https://www.sec.gov/Archives/edgar/data/1262039/000126203926000007/ftnt-20251231.htm), [CoreWeave, Forge post-training prices](https://coreweave.com/forge-pricing/post-training), [CoreWeave, Dedicated Inference](https://coreweave.com/products/coreweave-forge/dedicated-inference)
- **C1 · Post-quantum migration.** The OMB procurement timetable, NCSC assessment, PANW offering and NIST’s list of participating vendors support a demand condition across A–D. These sources give no paid award volumes or attach prices that would differentiate the outcome probabilities. Compare’s applied effect reproduces at **$0.000000**. [OMB, M-26-15, §3](https://www.whitehouse.gov/wp-content/uploads/2026/06/M-26-15-execution-of-the-migration-to-post-quantum-cryptography.pdf#page=2), [NCSC, December 1 statement](https://www.ncsc.gov.uk/sites/default/files/2026-12/NCSC-statement-on-recent-post-quantum-cryptography-research_0.pdf#page=1), [PANW, Quantum-Safe Security authorization](https://www.paloaltonetworks.com/blog/2026/09/fedramp-moderate-authorization-for-palo-alto-networks-quantum-safe-security/), [NIST NCCoE, project collaborators, p. 15](https://www.nccoe.nist.gov/sites/default/files/2026-03/NCCoE%20Project%20Portfolio%20Webinar%20Slides%20February%202026.pdf#page=15)

## Corrected schedules

After the November accrual, December 1 opening operating capital is **$22.199556 billion**, comprising **$1.930000 billion** of debt and **$20.269556 billion** of operating equity. Moving the accrual increases P1 net income and other investment by the same amount. P1 net borrowing rises by **$57,721** in each going concern under the model’s debt-share rule. The extra opening debt then raises interest slightly from P2 onward. Revised P1 net income and EPS in the Compare diagnostic are **$445.968 million and $0.5322** for A and **$373.853 million and $0.4461** on a probability-weighted basis. [07-review-dcf.ps1, November accrual, owner cash flow and terminal calculations](</C:/Users/Dylan/projects/company-reports/PANW/PANW-20261202T040959Z-b5bc/workings/07-review-dcf.ps1>)

| ID | P1 net income, $bn | P1 other investment, $bn | P1 net borrowing, $bn | P1 owner cash, $bn | Terminal value, $bn | PV of terminal value, $bn | Refute and Compare value | Reviewed value before cent rounding |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 0.445967880 | 4.703904900 | −0.082351290 | −3.185247348 | 182.539856408 | 28.761323631 | $93.94577296 | $93.94580328 |
| B | 0.391109803 | 4.654742560 | −0.077398670 | −3.292354284 | 45.956442663 | 18.241980460 | $42.19973235 | $42.19975704 |
| C | 0.140579456 | 4.692015172 | −0.059414353 | −3.732614513 | 11.168258626 | 4.433135896 | $14.14947355 | $14.14948669 |
| D | 0.416556159 | 4.704024200 | −0.048265879 | −3.574251325 | 178.481405540 | 28.121866468 | $81.25482274 | $81.25484765 |

The final probabilities sum exactly to **1.00** and follow Weigh’s increments. The five displayed values give an exact weighted sum of **$61.7850**. Rounding to the nearest cent with ties to even gives **$61.78**, the same cent as rounding the full-precision **$61.78359557**. The JSON parses as a five-object array with exactly the requested keys and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Suite consolidation | 0.40 | $93.95 |
| B | Core retention | 0.35 | $42.20 |
| C | Rival migration | 0.15 | $14.15 |
| D | Secure compute | 0.09 | $81.25 |
| E | Financial restructuring | 0.01 | $0.00 |

**Weighted fair value: $61.78 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute R3 placed the November Centripetal accrual in P1 despite the December 1 forecast start. [PANW October 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm), [05-refute-dcf.ps1, judgment accrual](</C:/Users/Dylan/projects/company-reports/PANW/PANW-20261202T040959Z-b5bc/workings/05-refute-dcf.ps1>) | Confirmed, applied | +$0.00002498 |
| V2 | Calculation error | Refute R2 used total plan cost to estimate remaining cash and omitted previously recognized equity compensation. [PANW FY2026 10-K, Note 8](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000023/panw-20260731.htm), [PANW October 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm) | Confirmed, applied | $0.00000000 |
| V3 | Calculation error | Refute R4’s bridge subtracted rounded totals, displaying +$0.685164 instead of +$0.685163. [05-refute-dcf.ps1, bridge calculation](</C:/Users/Dylan/projects/company-reports/PANW/PANW-20261202T040959Z-b5bc/workings/05-refute-dcf.ps1>) | Confirmed, applied | $0.00000000 |

## Change log

V1 changes the unrounded values shown above. The entries below show values to the cent.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| V1 | A | 0.40 → 0.40 | $93.95 → $93.95 |
| V1 | B | 0.35 → 0.35 | $42.20 → $42.20 |
| V1 | C | 0.15 → 0.15 | $14.15 → $14.15 |
| V1 | D | 0.09 → 0.09 | $81.25 → $81.25 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $114.448962 | $79.310560 | $93.057600 | $93.642599, P10 |
| B | $49.650271 | $36.840071 | $41.523988 | $39.385672, P5 |
| C | $15.461926 | $13.114581 | $13.911658 | $12.327143, P5 |
| D | $100.468892 | $67.696660 | $79.805932 | $82.648259, P10 |

```json
[
  {"name": "Suite consolidation", "probability": 0.40, "fair_value": 93.95},
  {"name": "Core retention", "probability": 0.35, "fair_value": 42.20},
  {"name": "Rival migration", "probability": 0.15, "fair_value": 14.15},
  {"name": "Secure compute", "probability": 0.09, "fair_value": 81.25},
  {"name": "Financial restructuring", "probability": 0.01, "fair_value": 0.00}
]
```