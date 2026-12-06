# QXO review

**Final probability-weighted fair value is $4.98 per NYSE common share as of November 30, 2026.** The independent rebuild reproduced all four published outcome values. I corrected one gross-profit reporting error in the frozen-ratio sensitivity. The correction has a **$0.00** effect on weighted fair value.

## Recalculation and source checks

I rebuilt the operating forecasts from their drivers, checked every annual balance sheet, and recalculated the terminal cash flows and common-share claims. W1 and W2 reproduced at **$9.330282** and **$4.840012** per share. W3 reproduced at **−$0.553040** before the floor. W4 reproduced at **−$5.686644** before the floor, using period-4 gross recovery of **$7,159.91 million** against **$16,508.55 million** of prior claims and costs. Both zero values in the final table are after the floor.

The discount rate reproduces exactly at **9.34%**, from Treasury’s November 30 10-year par yield of **4.93%** and Damodaran’s November 1 adjusted-payout premium of **4.41%**. Periods 1 and 10 end on November 30, 2027 and 2036. The period-10 discount divisor is **2.442253246330497**. Terminal net investment reproduces at **$479.55 million, $327.86 million and $186.08 million** for W1–W3 using `(g/R) × NOPAT`. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

I reopened the recorded sources on November 30 and checked the applied findings.

- **R1.** The original quarterly comparative reproduces **$12,065.1 million** of reported trailing sales, **$891.3 million** of D&A and **$438.1 million** of trade working-capital investment. The full-perimeter sales bridge independently reproduces **$17,664.1 million**. R1 changes the historical bridge and has zero valuation effect. [QXO Q3 2025 Form 10-Q, statements of operations and cash flows and Note 7](https://www.sec.gov/Archives/edgar/data/1236275/000162828025050298/qxo-20250930.htm), [QXO FY2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1236275/000162828026012601/qxo-20251231.htm), [QXO Q3 2026 Form 10-Q, consolidated statements and Note 3](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm), [QXO May 18, 2026 Form 8-K, Exhibit 99.5, FY2025 pro forma](https://www.sec.gov/Archives/edgar/data/1236275/000110465926062863/tm2612209d8_ex99-5.htm)
- **R2–R6.** The straight-line amortization policy, scheduled term and lease principal, preferred terms, debt roll and unused revolver fee support the corrections. Their sequential weighted effects reproduce at **−$0.001016, −$0.000515, +$0.199635, +$0.058510 and −$0.003790** per share. All ten refute change-log rows match the recomputed before-and-after values. [QXO FY2025 Form 10-K, Note 2, Intangible Assets](https://www.sec.gov/Archives/edgar/data/1236275/000162828026012601/qxo-20251231.htm), [QXO Q3 2026 Form 10-Q, Notes 2, 7 and 10–11](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm)
- **R7–R8.** W3’s forecast-generated interest carryforward adds **$9.40 million** of present value and leaves common equity at the zero floor. The frozen-ratio test holds period-6 book operating margin, D&A, capex and working capital as percentages of sales. The gross-profit line now reconciles to the EBITDA used in that test. [IRS, Instructions for Form 8990, Carryforward of Disallowed Business Interest](https://www.irs.gov/instructions/i8990), [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/QXO/QXO-20261130T210958Z-ae65/workings/04-refute-recompute.ps1:168)
- **C12.** The court opinion and Beacon filing establish the fleet liability exposure. QXO’s spokesperson reported full insurance coverage for the settlement. The separate gross-verdict stress reproduces a **−$0.0405** per-share effect. The applied risk condition carries **$0.00** of valuation effect, consistent with all four compare log rows. [Utah Court of Appeals, *Madsen v. Beacon Roofing Supply*, ¶¶2, 15 and 34–35](https://law.justia.com/cases/utah/court-of-appeals-published/2024/20230392-ca.html), [Beacon Q1 2023 Form 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/1124941/000112494123000022/becn-20230331.htm), [FreightWaves, April 29, QXO response on insurance coverage](https://www.freightwaves.com/news/latest-trucking-nuclear-verdict-81-million-this-time-in-utah)

The four probabilities sum to **1.00** exactly and each is a multiple of 0.05. Multiplying the **printed** values by their probabilities gives **$4.9770**, which rounds to **$4.98**. The final JSON parsed as four objects with exactly the required fields and matched the table. [06-review-rebuild.ps1](C:/Users/Dylan/projects/company-reports/QXO/QXO-20261130T210958Z-ae65/workings/06-review-rebuild.ps1), [06-review-baseline.ps1](C:/Users/Dylan/projects/company-reports/QXO/QXO-20261130T210958Z-ae65/workings/06-review-baseline.ps1)

## Corrected frozen-ratio schedule

Gross profit in USD millions. W1 period 10 illustrates the fix. Gross profit is **$8,281.81 million**, the sum of **$3,452.13 million** in EBITDA and **$4,829.68 million** in operating costs. The old line showed **$8,277.07 million**. The sensitivity already used the correct EBITDA.

| ID | Period 7 | Period 8 | Period 9 | Period 10 |
|---|---:|---:|---:|---:|
| W1 | 7,484.84 | 7,785.01 | 8,044.86 | 8,281.81 |
| W2 | 6,000.21 | 6,165.86 | 6,329.55 | 6,492.93 |
| W3 | 4,720.28 | 4,813.69 | 4,909.93 | 5,008.10 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Integrated Platform | 0.30 | $9.33 |
| W2 | Local Operators | 0.45 | $4.84 |
| W3 | Local Share Loss | 0.20 | $0.00 |
| W4 | Creditor Restructuring | 0.05 | $0.00 |

**Weighted fair value $4.98 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Periods 7–10 of the frozen-ratio schedule carried the original gross profit after resetting EBITDA to the frozen margin in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/QXO/QXO-20261130T210958Z-ae65/workings/04-refute-recompute.ps1:168). | Confirmed, applied | $0.00 |

## Change log

No probability or per-share value required a correction.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| W1 | $11.36 | $7.86 | $9.00 | $9.28 |
| W2 | $5.90 | $4.03 | $4.63 | $4.82 |
| W3 | $0.00 | $0.00 | $0.00 | $0.00 |

```json
[
  {"name": "Integrated Platform", "probability": 0.30, "fair_value": 9.33},
  {"name": "Local Operators", "probability": 0.45, "fair_value": 4.84},
  {"name": "Local Share Loss", "probability": 0.20, "fair_value": 0.00},
  {"name": "Creditor Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```