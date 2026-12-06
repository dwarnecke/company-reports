# 06 — Review | Moderna, Inc. (MRNA)

The independent rebuild reproduced all five outcome values and all 17 entries in Refute’s change log. Review corrected the revenue definition used for the asset-sale prepayment in Vaccine Retrenchment. The contractual minimum governs both modeled sales, so the correction has a **$0.00 per-share effect**. Compare adopted no valuation changes.

## Recalculation

The November 30, 2026 rebuild used Model’s operating drivers and recalculated revenue, expenses, taxes, reinvestment, borrowing and owner cash flow. It rechecked the reported trailing figures of **$2,525 million revenue, −$2,930 million EBIT and −$2,789 million net income**, along with **$257 million D&A, $185 million capex, $464 million SBC and −$216 million working-capital investment**. The guidance midpoint implies **$485.8 million** of Q4 revenue. The opening cash bridge reproduced **$7,752.12 million** of estimated excess assets before the contingent legal payment, using the existing collection-timing judgment. [Moderna FY2023 Form 10-K, Consolidated Statements of Cash Flows](https://www.sec.gov/Archives/edgar/data/1682852/000168285224000015/mrna-20231231.htm), [Moderna FY2025 Form 10-K, pp. 103 and 107](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), [Moderna September 2026 Form 10-Q, Part I Item 1 and Notes 10–11 and 15](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Moderna November 6 earnings release, 2026 Financial Framework](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm)

The model discounts cash at each November year-end from 2027 through 2036. Treasury’s **4.93%** plus Damodaran’s **4.62%** gives **9.55%**, and repeated multiplication reproduced the P10 discount divisor of **2.48956700**. All 40 base operating balance sheets reconciled. P11 reinvestment recomputed as `g / R × NOPAT` in each going concern, with `R = r`. After fixed financing costs and finite tax savings, the terminal present values were **$6,545.97 million A, $1,442.38 million B, $1,323.07 million C and $249.58 million D**. Refute and Review both calculated **$22.76182984, $13.53582639, $14.41076763 and $3.23240438** per share, respectively. E’s **$2,400 million** of modeled assets against **$5,150 million** of claims gave **−$3.71180355** per share before the floor and **$0.00** in common recovery. [U.S. Treasury, November 30 daily par curve, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, December 1 implied ERP update, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Review PowerShell rebuild](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261201T022936Z-e000/workings/06-review-valuation.ps1)

## Applied findings checked

- **R1–R2.** The amended Ares agreement supports the commitment-fee windows and actual/360 accrual. The filings support the November 24, 2031 term maturity and March 1, 2032 convertible maturity. Capitalizing fixed after-tax interest at `r` reproduced Refute’s terminal financing adjustment. The sequential effects were **−$0.04700** and **+$0.52172** per weighted share. [Moderna and Ares, Amendment No. 1, §§2.8 and 2.11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm), [Moderna November 16 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/mrna-20261109.htm), [Moderna September 2026 Form 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)
- **R3.** The agreement supports the sweep on qualifying proceeds under D’s assumed sale and reinvestment terms. Its **−$0.00662** effect reproduced. Section 2.14(a) and the defined terms specify product revenue for the most recent four fiscal quarters with financials delivered or due. Refute used total period revenue. Review uses modeled product sales as the proxy for that four-quarter base. Even counting every dollar of modeled other revenue as qualifying product royalties leaves the percentage threshold below **$5 million** in both sale periods. [Moderna and Ares, Amendment No. 1, §§1.1 and 2.14(a)](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm)
- **R4–R5.** The filings support nonexpiring NOL balances and a schedule in which most R&D credits begin expiring in 2030. The federal carryforward and utilization provisions support the finite tax calculations. The recent-credit amounts remain a judgment based on the change in disclosed balances because individual vintages are undisclosed. The rebuilt effects were **+$0.60458** and **+$0.01936** per weighted share. [Moderna FY2025 Form 10-K, Note 14](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), [Moderna FY2024 Form 10-K, Income Taxes](https://www.sec.gov/Archives/edgar/data/1682852/000168285225000022/mrna-20241231.htm), [26 USC §172(a)–(b)](https://uscode.house.gov/us/usc/119-118/t26/s172/), [26 USC §39(a)](https://uscode.house.gov/us/usc/119-124/t26/s39/)
- **R6.** The sponsors reported **14.2% versus 13.4% grade 3–5 treatment-related adverse events**. FDA guidance distinguishes severity grading from regulatory seriousness. The wording correction had **$0.00** valuation effect. [Merck and Moderna, October 2026 INTerpath-001 results, safety paragraph](https://www.merck.com/news/merck-and-moderna-will-present-results-from-landmark-phase-3-interpath-001-trial-for-intismeran-autogene-plus-keytruda-pembrolizumab-at-esmo-2026-presidential-symposium/), [FDA ICH E2A, section II.B](https://www.fda.gov/media/71188/download#page=7)

Sources were reopened on November 30, 2026, Central time. The corrected portion of D’s financing schedule follows, in USD millions.

| Period | Modeled product sales proxy | 0.25% of proxy | Applicable threshold | Qualifying proceeds | Mandatory prepayment |
|---|---:|---:|---:|---:|---:|
| P3 | $1,639.80 | $4.10 | $5.00 | $200.00 | $195.00 |
| P4 | $1,259.82 | $3.15 | $5.00 | $150.00 | $145.00 |

The probabilities sum to **1.000000000**. A–C use 0.05 increments and D–E qualify for 0.01 increments. The printed values produce **$14.8911** before rounding, and the full-precision values produce **$14.89000117**. Both round to the same cent. The final JSON parsed as a five-object array with the three specified fields, and its names, probabilities and values matched the outcome table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Multi-Tumor Oncology | 0.25 | $22.76 |
| B | Melanoma Franchise | 0.45 | $13.54 |
| C | Contracted Vaccines | 0.20 | $14.41 |
| D | Vaccine Retrenchment | 0.07 | $3.23 |
| E | Creditor Restructuring | 0.03 | $0.00 |

**Weighted fair value — $14.89 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute R3 used total revenue in D’s disposition-threshold formula, so Review substituted the modeled product revenue proxy required by the agreement’s definition. [Ares amendment, §§1.1 and 2.14(a)](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm) | Confirmed, applied | $0.00 |

## Change log

No fix changed a probability or per-share value.

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| D | $2.97 | $3.51 | $3.23 | $3.36 |

```json
[
  {"name": "Multi-Tumor Oncology", "probability": 0.25, "fair_value": 22.76},
  {"name": "Melanoma Franchise", "probability": 0.45, "fair_value": 13.54},
  {"name": "Contracted Vaccines", "probability": 0.20, "fair_value": 14.41},
  {"name": "Vaccine Retrenchment", "probability": 0.07, "fair_value": 3.23},
  {"name": "Creditor Restructuring", "probability": 0.03, "fair_value": 0.00}
]
```