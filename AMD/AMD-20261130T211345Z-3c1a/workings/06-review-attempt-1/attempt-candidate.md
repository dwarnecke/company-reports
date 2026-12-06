# AMD valuation review · November 30, 2026

**Final fair value is $421.58 per Nasdaq common share.** All six outcome values, all 13 entries in Refute’s change log, and all 20 sensitivities reproduced to the cent. Compare made no valuation changes. Review corrected two source references with no effect on the calculation.

I reran the original Model engine from its segment drivers and applied Refute’s corrections in order. The check covered the opening balance, annual owner cash flows, operating balance-sheet rolls, and period-11 reinvestment and terminal value in A–E. Period 1 uses **26/91 of Q4 FY2026 plus 339/364 of FY2027**. The discount rate is **9.34%**, the sum of Treasury’s November 30 nominal 10-year par yield of **4.93%** and Damodaran’s November 1 adjusted-payout implied premium of **4.41%**. The P10 discount divisor is **2.442253246330**. F’s $21.90 billion of proceeds against $24.75 billion of senior claims produces an unfloored value of **−$1.296395 per share** and a final value of **$0.00**. [Review calculation script](/C:/Users/Dylan/projects/company-reports/AMD/AMD-20261130T211345Z-3c1a/workings/06-review-valuation.ps1) · [AMD FY2025 Form 10-K, fiscal-year policy][K] · [U.S. Treasury, November 30 row, 10 Yr column][TSY] · [Damodaran, November 1 trailing-12-month adjusted-payout ERP][ERP]

- **R1, ZT earn-out.** AMD’s $348 million carrying amount belongs outside operating capital. Sanmina’s $261 million fair-value mark for the same contract brings excess assets to **$12.409608 billion**. The resulting funded-debt share is **$7.125 billion ÷ $61.248 billion = 11.633033%**. The weighted effect reproduces at **+$0.21 per share**. Even receipt of the $450 million contractual maximum leaves F’s common recovery at zero. [AMD Q3 Form 10-Q, Note 5][Q] · [Sanmina FY2026 Form 10-K, Note 16][SAN]
- **R2, coupon timing.** Filed maturities support switching from each original coupon to the case refinancing rate on its due date. The March 24, 2028 note splits P2 into **114/360** at its original coupon and **246/360** at the refinancing rate. The weighted effect reproduces at **−$0.01 per share**. [AMD March 2025 prospectus supplement, Description of Notes][D25] · [AMD August 2026 prospectus supplement, Description of Notes][D26] · [Xilinx May 2020 Form 8-K, Item 1.01][XL] · [AMD FY2025 Form 10-K, Note 9][K]
- **R3, terminal returns.** The cross-license’s five-year patent capture window and patent-expiry provision do not establish a company-wide barrier beyond P10. Intel’s modular Xeon architecture supports Refute’s conclusion on chiplet reuse. AMD’s extended FPGA lifecycles support durable Embedded qualifications, whose projected scale is too small to carry a company-wide premium in B–D. Recomputing period-11 investment as \(g/R\) times NOPAT with **\(R=9.34\%\)** in B–D reproduces **−$5.58 per share**. [AMD–Intel Patent Cross License, §§1.11, 1.28 and 5.1][X86] · [Intel Xeon architecture briefing, modular architecture][XEON] · [AMD FPGA lifecycle announcement, family availability][FPGA]
- **R4, historical normalization.** Removing the **$65 million FY2024 loss** and **$67 million FY2025 recovery** reproduces normalized EBIT of **$2.151 billion** and **$4.067 billion**, including the other existing adjustments. The weighted valuation effect is **$0.00**. [AMD FY2025 Form 10-K, consolidated cash flows, segment reconciliation and restructuring note][K]

The probabilities sum to **1.000000000** and satisfy Weigh’s permitted increments. The printed outcome values produce **$421.58140000** when multiplied by their displayed probabilities. The unrounded model produces **$421.579226975**. Both round to **$421.58**. The final JSON parses as a bare six-object array and matches the names, probabilities, and cent-rounded values below. Sources were retrieved November 30, 2026.

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Qualified Platform | 0.25 | $854.63 |
| B | Merchant Supplier | 0.35 | $382.07 |
| C | Financing Bottleneck | 0.15 | $175.37 |
| D | Accelerator Displacement | 0.15 | $198.45 |
| E | Host Migration | 0.08 | $226.58 |
| F | Credit Restructuring | 0.02 | $0.00 |

**Weighted fair value · $421.58 per share**

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare’s opening source label called Sanmina’s annual filing a Form 10-Q, so the $261 million earn-out reference is corrected to the FY2026 Form 10-K, Note 16. [Sanmina filing cover and Note 16][SAN] | Confirmed, applied | $0.00 |
| V2 | Calculation error | Compare’s share-count paragraph cited Note 12 for employee dilution, so the reference for the 25 million shares is corrected to AMD’s Q3 Form 10-Q, Note 13. [AMD Q3 Form 10-Q, Earnings Per Share][Q] | Confirmed, applied | $0.00 |

### Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

[K]: https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm
[Q]: https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm
[SAN]: https://www.sec.gov/Archives/edgar/data/897723/000089772326000048/sanm-20261003.htm
[TSY]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve
[ERP]: https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm
[D25]: https://www.sec.gov/Archives/edgar/data/2488/000119312525052170/d896271d424b5.htm
[D26]: https://ir.amd.com/financial-information/sec-filings/content/0001193125-26-352628/d173126d424b5.htm
[XL]: https://www.sec.gov/Archives/edgar/data/743988/000162828020008031/xilinx8-k5192020.htm
[X86]: https://www.sec.gov/Archives/edgar/data/2488/000119312509236705/dex102.htm
[XEON]: https://download.intel.com/newsroom/2023/data-center-hpc/Hot_Chips_23_Granite_Rapids_Sierra_Forest_Xeon_Press_Briefing.pdf#page=5
[FPGA]: https://www.amd.com/en/blogs/2024/amd-supports-new-long-lifecycle-fpga-designs-thro.html

```json
[
  {"name": "Qualified Platform", "probability": 0.25, "fair_value": 854.63},
  {"name": "Merchant Supplier", "probability": 0.35, "fair_value": 382.07},
  {"name": "Financing Bottleneck", "probability": 0.15, "fair_value": 175.37},
  {"name": "Accelerator Displacement", "probability": 0.15, "fair_value": 198.45},
  {"name": "Host Migration", "probability": 0.08, "fair_value": 226.58},
  {"name": "Credit Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```