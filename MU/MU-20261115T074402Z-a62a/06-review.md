# Review — Micron Technology

The corrected valuation remains **$1,008.18 per share**. All four outcome values, discounting, terminal values, probabilities, change-log effects, and balance-sheet identities reproduce.

One memorandum-only error was fixed: Refute finding R6 confused cash-flow reconciliation add-backs with SBC expense. The correct SBC expense history is the original Research series. This correction has **no valuation effect**.

All amounts below are USD millions except per-share values.

## Constants and baseline recheck

`r = 5.15% Treasury (November 13, 2026) + 4.41% implied ERP (November 1, 2026) = 9.56%`; valuation date **November 15, 2026**; diluted shares **1,147.423212 million**; excess assets **$59,139.896 million**; `L = 6.068808737%`; terminal growth **3.00%**. The rate inputs remain supported by the [Treasury Daily Par Yield Curve, November 13 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Damodaran’s November 1 implied-ERP data box](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Repeated decimal multiplication gives a period-10 discount factor of **2.4918404750976889743**.

The FY2026 owner-cash baseline was independently rechecked:

- Net capex: `30,712 − 3,316 = 27,396`.
- Working-capital investment: `25,206 + 2,017 − 8,707 − 3,141 − 9,633 + 388 = 6,130`.
- Owner cash: `84,969 + 9,503 − 27,396 − 6,130 − 1,046 − 10,043 = 49,857`.

The underlying figures are sourced facts from Micron’s [FY2026 Form 10-K, Consolidated Statements of Cash Flows, pp. 69–70](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm); net capex, working capital and owner cash are derived amounts.

Excess assets reproduce as:

`69,519.760 − 559.864 stub borrowing − 9,820 tax-payable reserve = 59,139.896`.

The tax reserve is supported by [FY2026 Form 10-K, Note 18, p. 90](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm), which identifies $9.82 billion of income taxes payable within other noncurrent liabilities.

## Independent value recomputation

| Outcome | Compare-stage value | Recomputed value | Difference | PV P1–P10 cash | PV terminal | Excess assets |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 1,632.8811412568 | 1,632.881141256825 | +0.000000000025 | 1,066,485.306 | 747,980.521 | 59,139.896 |
| O2 | 952.0077290039 | 952.007729003918 | +0.000000000018 | 555,076.767 | 478,139.104 | 59,139.896 |
| O3 | 439.2573817063 | 439.257381706306 | +0.000000000006 | 149,806.490 | 295,067.730 | 59,139.896 |
| O4 | 190.4979039222 | 190.497903922243 | +0.000000000043 | 44,370.708 | 115,071.113 | 59,139.896 |

All owner-cash, segment-revenue, invested-capital and debt roll-forward residuals were zero at decimal precision.

## Changed schedule: O1 Contracted scarcity

Only O1’s operating schedule changed in Refute. O2–O4 retained their schedules and changed solely through the common excess-asset corrections. Displayed figures are rounded to the nearest million; calculations used unrounded decimals.

### Income schedule

| Period end | Revenue | Gross margin | Opex/revenue | Operating income | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 297,286 | 84.0% | 4.50% | 236,342 | 233 | 35,416 | 200,693 |
| 2028-11-15 | 341,567 | 80.0% | 5.00% | 256,175 | 420 | 38,363 | 217,392 |
| 2029-11-15 | 387,121 | 76.0% | 5.20% | 274,082 | 609 | 41,021 | 232,452 |
| 2030-11-15 | 432,562 | 72.0% | 5.50% | 287,654 | 805 | 43,027 | 243,821 |
| 2031-11-15 | 474,718 | 68.0% | 5.80% | 295,275 | 1,014 | 47,082 | 247,179 |
| 2032-11-15 | 513,084 | 62.4% | 6.44% | 287,122 | 1,207 | 45,746 | 240,169 |
| 2033-11-15 | 547,764 | 56.8% | 7.08% | 272,348 | 1,376 | 46,065 | 224,907 |
| 2034-11-15 | 577,268 | 51.2% | 7.72% | 250,996 | 1,543 | 42,407 | 207,046 |
| 2035-11-15 | 602,419 | 45.6% | 8.36% | 224,341 | 1,706 | 40,074 | 182,561 |
| 2036-11-15 | 625,656 | 40.0% | 9.00% | 193,953 | 1,861 | 34,577 | 157,516 |

### Owner-cash and balance-sheet schedule

| Period | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 200,693 | 13,081 | 65,106 | 7,178 | 1,189 | 3,665 | 143,966 | 145,730 | 8,844 |
| 2 | 217,392 | 18,786 | 68,313 | 3,985 | 1,366 | 3,330 | 165,844 | 200,609 | 12,175 |
| 3 | 232,452 | 23,227 | 69,682 | 4,100 | 1,548 | 3,162 | 183,511 | 252,712 | 15,337 |
| 4 | 243,821 | 28,117 | 73,536 | 4,090 | 1,514 | 3,096 | 195,895 | 303,734 | 18,433 |
| 5 | 247,179 | 33,230 | 75,955 | 3,794 | 1,662 | 2,924 | 201,923 | 351,914 | 21,357 |
| 6 | 240,169 | 38,994 | 82,093 | 4,479 | 1,744 | 2,993 | 193,839 | 401,237 | 24,350 |
| 7 | 224,907 | 44,917 | 87,642 | 4,286 | 1,808 | 2,963 | 179,051 | 450,056 | 27,313 |
| 8 | 207,046 | 50,800 | 92,363 | 3,928 | 1,847 | 2,873 | 162,580 | 497,395 | 30,186 |
| 9 | 182,561 | 56,627 | 96,387 | 3,619 | 1,867 | 2,746 | 140,060 | 542,641 | 32,932 |
| 10 | 157,516 | 62,566 | 100,105 | 3,529 | 1,877 | 2,606 | 117,177 | 585,586 | 35,538 |

The post-period-5 fade remains a modeling judgment. Its sourced trigger is that Micron expects the September 2026 remaining performance obligations to be fully recognized within five years; the filing also cautions that RPO is not necessarily indicative of total future contract revenue. [Micron FY2026 Form 10-K, Note 16, Revenue and Customer Contract Liabilities, p. 88](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

## Terminal recheck

| ID | Revenue | Operating margin | Net income | D&A | Capex | WC investment | Other | Net investment | Net borrowing | Owner cash | Undiscounted terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 644,425 | 31.0% | 162,166 | 64,443 | 103,108 | 1,877 | 1,933 | 42,476 | 2,578 | 122,268 | 1,863,848 |
| O2 | 412,901 | 31.0% | 103,723 | 41,290 | 66,064 | 1,203 | 1,239 | 27,215 | 1,652 | 78,159 | 1,191,446 |
| O3 | 243,531 | 32.0% | 63,311 | 24,353 | 38,965 | 709 | 731 | 16,052 | 974 | 48,233 | 735,262 |
| O4 | 203,759 | 22.0% | 36,114 | 19,357 | 36,677 | 593 | 509 | 18,422 | 1,118 | 18,810 | 286,739 |

## Applied-finding audit

| Finding | Recheck result |
|---|---|
| R1 | FY2026 owner cash independently reproduced at $49,857; primary values remain unchanged. |
| R2 | The $559.864 stub borrowing removal reproduces **−$0.487931805 per share** for every outcome and weighted value. |
| R3 | The $9.82 billion reserve reproduces **−$8.558306907 per share** for every outcome and weighted value. This remains a face-value estimate/conservative bound. |
| R4 | O1’s post-contract fade reproduces **−$621.506804360** for O1 and **−$186.452041308** weighted. O2–O4 are unchanged. |
| R5 | Correctly holding period-5 ratios through periods 6–11 changes the sensitivity by O1 **+$62.75**, O2 **+$8.73**, O3 **−$47.44**, O4 **−$41.79**, and weighted **+$11.35**. Primary values remain unchanged. |
| R6 | Not supported as written and corrected by V1 below. The cash-flow reconciliation values are not SBC expense. |

The value-changing transitions in the Refute change log all reproduce; Compare adopted no further discrepancies. Probabilities remained unchanged.

## SBC correction

Micron’s compensation footnotes report expense—not the different cash-flow reconciliation amounts—as follows:

| Fiscal year | Correct SBC expense | Refute R6 amount | SBC expense/revenue |
|---|---:|---:|---:|
| 2022 | 496 | 514 | 1.61% |
| 2023 | 557 | 596 | 3.58% |
| 2024 | 821 | 833 | 3.27% |
| 2025 | 975 | 972 | 2.61% |
| 2026 | 1,282 | 1,333 | 0.96% |

The 2024–2026 amounts are in [Micron FY2026 Form 10-K, Note 14, “Stock-based Compensation Expense,” p. 85](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm). The earlier amounts are confirmed in the corresponding tables in the [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/723125/000072312524000027/mu-20240829.htm) and [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/723125/000072312523000054/mu-20230831.htm).

Sources were reopened and retrieved on **November 15, 2026 at 03:10:33 CST**. The full decimal recomputation is in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/MU/MU-20261115T074402Z-a62a/workings/06-review-final.ps1).

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Contracted scarcity | 30% | $1,632.88 |
| O2 | Orderly normalization | 45% | $952.01 |
| O3 | Contract unwind | 17% | $439.26 |
| O4 | Micron displacement | 8% | $190.50 |

**Weighted fair value: $1,008.18**

Exact computation: `$1,008.181407632662`; the cent-rounded outcome table independently gives `$1,008.1827`, also **$1,008.18**. Probability sum is exactly **1.00**. The JSON parses, contains exactly the required fields, and matches the table.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute R6 treated cash-flow reconciliation add-backs of $514m, $596m, $833m, $972m and $1,333m as SBC expense. Micron’s compensation footnotes show expense of $496m, $557m, $821m, $975m and $1,282m; the Research-stage series was correct. R6 is reversed from confirmed/applied to rejected/not applied. | Confirmed | Yes | O1–O4 $0.00; weighted $0.00, exact. Memorandum history only; the DCF already expenses SBC through net income |

```json
[
  {"name": "Contracted scarcity", "probability": 0.30, "fair_value": 1632.88},
  {"name": "Orderly normalization", "probability": 0.45, "fair_value": 952.01},
  {"name": "Contract unwind", "probability": 0.17, "fair_value": 439.26},
  {"name": "Micron displacement", "probability": 0.08, "fair_value": 190.50}
]
```