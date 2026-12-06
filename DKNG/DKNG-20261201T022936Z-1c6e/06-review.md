# DraftKings Inc. (Nasdaq: DKNG) — Review

**Final fair value is $17.49 per Class A share as of November 30, 2026.** The independent recomputation reproduced all five outcome values, the applied valuation changes and the reported sensitivities. Review corrected two presentation errors with zero effect on fair value.

## Recalculation and source checks

I rebuilt the November-ending periods from the product drivers, then recomputed debt, taxes, operating working capital, owner cash flow and terminal value using decimal arithmetic. The discount rate is **9.55%**, comprising the Treasury’s **4.93%** November 30 nominal 10-year par yield and Damodaran’s **4.62%** adjusted-payout premium, labeled December 1 and available on November 30. Cash is discounted at each period end. The year-10 discount factor is **0.4016762751**. The model uses **536.420 million** diluted shares and **$586.311 million** of excess assets after Compare’s adjustment. All 40 going-concern balance sheets and owner cash-flow totals reconciled within **$0.000000001 million**. [U.S. Treasury, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Damodaran, December 1 adjusted-payout premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Independent recomputation](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261201T022936Z-1c6e/workings/06-review-recompute.ps1)

The independent Refute-to-Compare values were **$26.31 → $26.28** for A, **$11.16 → $11.14** for B, **$23.21 → $23.18** for C and **$3.31 → $3.29** for D. Each matches the corresponding published value and change log. E’s discounted recovery recomputed to **−$2.44** per share before the equity floor and **$0.00** after it. The full-precision weighted value is **$17.48921164**. The printed outcome values independently weight to **$17.487**, which also rounds to **$17.49**. The probabilities total **1.000000000000**, meet Weigh’s step rules, and match the parsed JSON. [Refute](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261201T022936Z-1c6e/04-refute.md) · [Compare](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261201T022936Z-1c6e/05-compare.md) · [Table and JSON checks](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261201T022936Z-1c6e/workings/06-review-tables.ps1)

- **R1–R2, tax credits and capitalized SBC.** The old formula depleted credits before applying its modeled cash-tax floor. The revised formula preserves credits to the extent they provide no current cash savings. The filings also reproduce **$25.207 million** of trailing capitalized SBC, or **0.393394%** of trailing revenue. The weighted effects reproduce at **+$0.00076** and **−$0.40359** per share. [Original model tax calculation](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261201T022936Z-1c6e/workings/03-model-fcfe.ps1) · [DraftKings FY2025 Form 10-K, Notes 11–12](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm) · [DraftKings Q3 2026 Form 10-Q, p. 6, noncash investing disclosure](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm)
- **R3–R5, revolver, terminal return and tax losses.** The signed revolver expires August 25, 2031. Fanatics’ competing distribution and DKeX’s continuing liquidity incentives support setting A’s terminal return to **9.55%**. In D, the filed indefinite federal loss pool supports a finite shield under the modeled taxable income and statutory **80%** limit. Its final present value is **$148.309 million**. Actual use depends on taxable income and ownership restrictions. The three weighted effects reproduce at **−$0.11635**, **−$0.20813** and **+$0.02763** per share, in application order. [DraftKings August 25 Form 8-K, Item 1.01, revolver](https://www.sec.gov/Archives/edgar/data/1883685/000110465926100812/tm2623632d1_8k.htm) · [Fanatics, September 2 unified app release](https://investor.fanatics.com/news/news-details/2026/Fanatics-Introduces-Fanatics-Sports--Casino-One-App-for-Fans-to-Bet-Trade-or-Play-2026-VUe73ivE2v/default.aspx) · [DKeX, submission 26-33, p. 4](https://www.cftc.gov/filings/orgrules/rules10192634689.pdf#page=4) · [DraftKings FY2025 Form 10-K, Note 12](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm) · [26 U.S.C. §172(a)–(b)](https://uscode.house.gov/us/usc/119-120/t26/s172/)
- **R6–R7, term installments and refinancing costs.** Note 5 supports modeled quarterly principal payments of **$1.50 million** and **$1.75 million**. Applying the recorded fee rates to the remaining principal reproduces **$13.9875 million** and **$12.7753 million** of projected refinancing charges. The refinancing fees remain estimates based on historical terms. The weighted effects reproduce at **−$0.06323** and **−$0.06633** per share. [DraftKings Q3 2026 Form 10-Q, Note 5, Term B‑1 and Term B‑2](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm)
- **R8 and C2, regulatory and league evidence.** The Fourth Circuit ruling and CFTC interpretation support the additions to the access rationale. The NBA’s preferred rival rights and DraftKings’ agreement support the added competition and eligible-product conditions in A and B. Both findings had zero numerical effect. [Fourth Circuit, *KalshiEX v. Martin*, No. 25-1892, pp. 2 and 5–6](https://www.ca4.uscourts.gov/opinions/251892.P.pdf) · [CFTC, impartial-access release 9323-26](https://www.cftc.gov/PressRoom/PressReleases/9323-26) · [NBA, October 26 release, Preferred Exchanges and Authorized Operators](https://www.nba.com/news/nba-establishes-integrity-framework-and-commercial-partnerships-for-prediction-markets)
- **C1, fourth-quarter advocacy.** The issuer excluded **$12.825 million** of Q3 advocacy and related legal expense from adjusted EBITDA. The D.C. fiscal statement documents continued legislative activity in Q4. Compare uses the Q3 amount as a Q4 estimate. The issuer has not disclosed the actual Q4 expense. The modeled **60% / 40%** split reduces opening excess cash by **$7.695 million** and period-1 EBIT by **$5.130 million**. The weighted effect reproduces at **−$0.02088**. [DraftKings Q3 2026 Form 10-Q, adjusted EBITDA reconciliation and footnote 5](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm) · [D.C. Office of the Chief Financial Officer, November 18 fiscal impact statement, pp. 1–2](https://app.cfo.dc.gov/services/fiscal_impact/pdf/spring09/FIS%20Internet%20Gaming%20and%20Consumer%20Protection%20Act.pdf)

## Corrected consensus gap display

Amounts are in U.S. millions. Three decimal places make the displayed components sum exactly. The combined residual still contains basis items that the vendor data cannot isolate.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1 | −44.726 | Share normalization 0.000. Other basis not computable. | +7.478 | Standalone margin not computable. Combined basis and margin −52.204. |
| 2 | +18.427 | Share normalization 0.000. Other basis not computable. | +35.912 | Standalone margin not computable. Combined basis and margin −17.485. |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Exchange Franchise | 0.15 | $26.28 |
| B | Rival Venues | 0.25 | $11.14 |
| C | Licensed Core | 0.45 | $23.18 |
| D | License Erosion | 0.10 | $3.29 |
| E | Financial Restructuring | 0.05 | $0.00 |

**Weighted fair value: $17.49**

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | calculation error | Compare’s two-decimal gap components differed from their displayed totals by $0.01 million in each period and now reconcile at three decimals. [Compare, Gaps](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261201T022936Z-1c6e/05-compare.md) | Confirmed, applied | $0.00 |
| V2 | calculation error | Refute’s terminal explanation mislabeled `(g / R) × NOPAT` as invested capital, while its schedules correctly use the result as period-11 net investment. [Refute, Corrections](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261201T022936Z-1c6e/04-refute.md) | Confirmed, applied | $0.00 |

### Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---|---|---|---|

```json
[
  {"name": "Exchange Franchise", "probability": 0.15, "fair_value": 26.28},
  {"name": "Rival Venues", "probability": 0.25, "fair_value": 11.14},
  {"name": "Licensed Core", "probability": 0.45, "fair_value": 23.18},
  {"name": "License Erosion", "probability": 0.10, "fair_value": 3.29},
  {"name": "Financial Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```