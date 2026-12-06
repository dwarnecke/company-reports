# Intel Corporation (INTC) — Review

**Final weighted fair value is $25.87 per share as of November 30, 2026.** The independent recomputation matched Refute and Compare. Review corrected one period-10 balance-sheet allocation in B, C and D. The offsetting entries leave owner cash flow, terminal value and per-share values at their reproduced amounts.

## Recalculation and source checks

I rebuilt A–D from the operating drivers, including the period-1 fiscal stubs, opening cash and debt, ten annual owner cash flows and terminal reinvestment. The recomputed values were **$36.650236, $25.111636, $24.625194 and $5.969406**, respectively. E’s $13 billion shortfall to prior claims in period 4 discounts to **−$1.672276 per share** before the zero common-equity floor. Every annual operating balance sheet balanced. At the **9.34%** discount rate, the unrounded weighted value is **$25.865386**. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30, 2026, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Damodaran, Equity Risk Premiums, November 1, 2026, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [06-review-recompute.ps1](/C:/Users/Dylan/projects/company-reports/INTC/INTC-20261130T211345Z-1e20/workings/06-review-recompute.ps1)

I reopened the sources for every applied finding on November 30. The reproduced weighted effects below are sequential and in dollars per share.

- **R1 −$0.0433 and R2 +$0.1805.** Intel’s Q4 guidance gives $4.90 billion of GAAP operating expense, including $0.50 billion of SBC. The filing and FASB cash-flow treatment support removing capitalized interest from guidance-based capex when full interest is charged separately. The $0.264 billion quarterly adjustment uses the filed Q3 amount as a forecast proxy. [Intel, Q3 2026 Earnings Release, p. 15, operating-expense reconciliation](https://www.sec.gov/Archives/edgar/data/50863/000005086326000188/q326earningsrelease.htm), [Intel, Q3 2026 Form 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), [FASB, Statement No. 95, paragraph 17(c) and footnote 7](https://storage.fasb.org/aop_fas95.pdf#page=7)
- **R3 −$0.0024 and R4 +$0.0306.** The Altera note supports separating the $0.169 billion current payable from the $0.046 billion long-term payable and the $0.500 billion receipt due by December 31, 2027. The tax note supports the $7.4 billion current and $2.5 billion long-term receivable split. The model’s period-end cash dates are estimates based on those classifications. The recalculated November 30 excess assets are **$44.769890 billion**. [Intel, Q3 2026 Form 10-Q, Notes 7 and 9](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)
- **R5 −$0.2774 and R6 $0.0000.** Intel’s disclosed foundry costs and customer volumes support removing the incremental foundry return premium from A and B. The retained 11.00% in A–C is a judgment about qualified x86 workloads, with industry ROIC as a benchmark. D uses 9.34%. I reproduced the pre-fade sensitivities using the frozen operating ratios through P10 and `(g/R) × P11 NOPAT` for terminal investment. [Intel, Q3 2026 Form 10-Q, MD&A pp. 31 and 34–35](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), [Microsoft, Azure collaboration, system-level commitments](https://news.microsoft.com/source/2026/11/18/microsoft-and-intel-deepen-collaboration-to-deliver-differentiated-azure-infrastructure/), [Damodaran, Return on Capital by Sector, January 2026 U.S. Semiconductor row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html), [04-refute.md](/C:/Users/Dylan/projects/company-reports/INTC/INTC-20261130T211345Z-1e20/04-refute.md)
- **C1 $0.0000.** SpaceX confirms Intel’s participation in Terafab and says individual projects require separate agreements. This supports Compare’s treatment of the partnership as a conditional prospect in B. The rebuild gives it the same $25.11 value and 0.45 probability. [SpaceX, Form 424B4, pp. 154–155](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm), [05-compare.md](/C:/Users/Dylan/projects/company-reports/INTC/INTC-20261130T211345Z-1e20/05-compare.md)

The five probabilities sum to **1.00 exactly** and follow Weigh’s permitted increments. All 18 numerical rows in the Refute change log reproduce to the cent and Compare’s C1 entry has zero numerical effect. The printed outcomes independently yield **$25.8656**, which rounds to **$25.87**. The JSON parsed as a bare five-object array with exactly the requested fields and matches the printed table.

## Corrected schedule

In P10, the model calculated intangible amortization before updating the case-specific licensing amount. I moved the existing amortization formula after the licensing adjustment. The revised entries use the same total D&A and reconcile to the same operating capital. A still reaches the amortization cap and has no schedule change. Amounts below are USD billions. [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/INTC/INTC-20261130T211345Z-1e20/workings/04-refute-recompute.ps1:169)

| ID | P10 intangible amortization, before → after | P10 PP&E, before → after | P10 other net operating assets, before → after | P10 operating capital |
|---|---:|---:|---:|---:|
| B | 0.700 → 0.671 | 155.624 → 155.595 | 17.380 → 17.409 | 191.338 |
| C | 0.700 → 0.693 | 112.276 → 112.269 | 17.401 → 17.409 | 147.569 |
| D | 0.700 → 0.494 | 100.398 → 100.192 | 17.203 → 17.409 | 132.483 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Merchant Foundry | 0.25 | $36.65 |
| B | Selective Integration | 0.45 | $25.11 |
| C | Outsourced Roadmap | 0.20 | $24.63 |
| D | Franchise Erosion | 0.08 | $5.97 |
| E | Financial Restructuring | 0.02 | $0.00 |

**Weighted fair value: $25.87 per share**

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Period-10 amortization used the preliminary licensing amount, overstating PP&E and understating other net operating assets by equal amounts in B, C and D. [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/INTC/INTC-20261130T211345Z-1e20/workings/04-refute-recompute.ps1:169) | Confirmed, applied | $0.00 |

### Change log

No probability or per-share value changes.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| B | $28.47 | $22.60 | $22.96 | $28.15 |
| C | $27.68 | $22.32 | $23.29 | $27.49 |
| D | $5.80 | $6.10 | $5.79 | $4.36 |

```json
[
  {"name": "Merchant Foundry", "probability": 0.25, "fair_value": 36.65},
  {"name": "Selective Integration", "probability": 0.45, "fair_value": 25.11},
  {"name": "Outsourced Roadmap", "probability": 0.20, "fair_value": 24.63},
  {"name": "Franchise Erosion", "probability": 0.08, "fair_value": 5.97},
  {"name": "Financial Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```