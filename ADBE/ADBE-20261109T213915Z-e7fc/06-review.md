# Adobe Inc. (ADBE) — Review

The final outcome values and probabilities reproduce without correction. The probability-weighted fair value remains **$351.99 per share**.

One earlier baseline correction was wrong: Refute used the cash-flow reconciliation amount of $1,582 million for nine-month SBC, while Adobe’s compensation footnote reports **$1,584 million of SBC expense**. TTM SBC expense is therefore **$2,073 million**, not $2,071 million. This does not affect valuation because SBC remains expensed in net income and is not added back.

## Review constants and checks

- Valuation date: **November 9, 2026**
- Equity hurdle: **9.29% = 4.88% Treasury yield + 4.41% implied ERP**
- Diluted shares: **389.7 million**
- Excess assets: **$2,299 million**
- Opening debt: **$6,363 million**
- Opening invested capital: **$15,828 million**
- Financing share: **40.20090978%**
- Schedule units: **USD millions except per-share values, rates and shares**
- Probability sum: **1.000000000**
- Weighted value from full-precision outcome values: **$351.988665**
- Weighted value from displayed two-decimal outcome values: **$351.986750**
- Both round to **$351.99**.

The independent PowerShell calculation is in [06-review-audit.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261109T213915Z-e7fc/workings/06-review-audit.ps1:1), SHA-256 `4199958452C3030E10025EF24707EC513B8EA6676699A49582A7E48E8B307A86`. It passed the required `100 + 25 − 10 = 115` test.

## Applied-finding verification

- **R1—rate:** Treasury’s November 9 row reports a 4.88% nominal ten-year par yield, and Damodaran reports a 4.41% November 1 trailing-12-month adjusted-payout ERP. Thus `0.0488 + 0.0441 = 0.0929`. This correction remains supported. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” table header and 11/09/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran Online, “Equity Risk Premiums,” November 1, 2026 line](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm). Retrieved November 9, 2026, 16:56 CST.

- **R2—Topaz invested capital:** Adobe disclosed approximately $340 million of primarily cash consideration and subsequently confirmed completion. Treating the cash outflow as an acquired operating asset, rather than reducing both excess cash and invested capital, remains internally correct. Derived invested capital is `$11,764 + $6,363 − $2,299 = $15,828 million`; derived `L = $6,363 / $15,828 = 40.20090978%`. [Adobe Q3 FY2026 Form 10-Q, balance sheet and Note 13](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm); [Adobe, “Adobe completes acquisition of Topaz Labs,” September 23, 2026](https://blog.adobe.com/en/publish/2026/09/23/adobe-completes-acquisition-of-topaz-labs). Retrieved November 9, 2026, 16:56 CST.

- **R3—explicit reinvestment:** The correction restored the outcome definitions—A 1.5%, B 1.0%, C/D 0.5%, and E 0% of revenue—rather than introducing a new factual assumption. The definitions remain present in the [Weigh outcome table](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261109T213915Z-e7fc/02-weigh.md:254).

- **R4—period-one timing:** Adobe’s Q4 targets are $6.80–$6.85 billion total revenue, $4.665–$4.695 billion Creative & Marketing Professionals subscription revenue, and $1.93–$1.95 billion Business Professionals & Consumers subscription revenue. The rebuilt schedule continues to use the midpoints and only future receipts after the valuation date. [Adobe Q3 FY2026 Exhibit 99.1, “Financial Targets,” pp. 1 and 8](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm). Retrieved November 9, 2026, 16:56 CST.

- **R5—SBC baseline:** This finding is reversed. Note 9 reports $1,584 million of nine-month FY2026 SBC expense, while the cash-flow statement contains a separate $1,582 million reconciliation adjustment. The policy calls for SBC expense. [Adobe Q3 FY2026 Form 10-Q, Note 9, “Compensation Costs,” pp. 18–19, and cash-flow statement p. 8](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm); [Adobe FY2025 Form 10-K, cash-flow statement and stock-compensation note](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm). Retrieved November 9, 2026, 16:56 CST.

- **R9—RONIC characterization:** The prior code calculated terminal investment from an imposed `g / RONIC` rate and then divided incremental NOPAT by that same investment. Withdrawing the claim that this was an independent balance-sheet validation remains correct. See the original formula in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261109T213915Z-e7fc/workings/03-model-dcf.ps1:230).

Compare applied no discrepancies, so it introduced no additional schedules or values to recompute.

## Corrected touched baseline

| Line | Latest fiscal year | Current YTD | Prior-year YTD | TTM |
|---|---:|---:|---:|---:|
| SBC expense | 1,942 | 1,584 | 1,453 | **2,073** |

The TTM figure is derived as `$1,942 + $1,584 − $1,453 = $2,073 million`. The separately reported cash-flow reconciliation would produce $2,071 million, but it is not the expense measure requested by the baseline.

## Recomputed changed schedules

Negative working-capital investment denotes a cash release; negative net borrowing denotes repayment.

### A — AI Platform

| Period end | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 28,924.81 | 7,750.82 | 867.74 | 347.10 | (295.48) | 433.87 | (153.67) | 7,979.41 | 7,301.13 |
| 2028-11-09 | 32,661.56 | 9,137.35 | 947.19 | 424.60 | (373.68) | 489.92 | (163.35) | 9,380.33 | 7,853.39 |
| 2029-11-09 | 36,792.75 | 10,640.05 | 1,030.20 | 515.10 | (413.12) | 551.89 | (151.29) | 10,865.09 | 8,323.24 |
| 2030-11-09 | 41,102.33 | 12,147.55 | 1,109.76 | 616.53 | (430.96) | 616.53 | (123.68) | 12,331.53 | 8,643.61 |
| 2031-11-09 | 45,124.15 | 13,624.23 | 1,173.23 | 676.86 | (402.18) | 676.86 | (89.12) | 13,756.80 | 8,822.98 |
| 2032-11-09 | 49,105.74 | 14,981.44 | 1,276.75 | 736.59 | (398.16) | 736.59 | (81.10) | 15,102.08 | 8,862.46 |
| 2033-11-09 | 52,963.30 | 16,260.19 | 1,324.08 | 741.49 | (385.76) | 794.45 | (69.91) | 16,364.19 | 8,786.81 |
| 2034-11-09 | 56,608.34 | 17,309.61 | 1,415.21 | 792.52 | (364.50) | 849.13 | (55.51) | 17,392.17 | 8,544.97 |
| 2035-11-09 | 59,950.79 | 18,254.04 | 1,498.77 | 779.36 | (334.25) | 899.26 | (62.07) | 18,346.37 | 8,247.57 |
| 2036-11-09 | 62,902.47 | 19,068.68 | 1,572.56 | 817.73 | (295.17) | 943.54 | (42.80) | 19,132.34 | 7,869.80 |

### B — Workflow Franchise

| Period end | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 28,502.51 | 7,568.37 | 855.08 | 285.03 | (253.25) | 285.03 | (216.39) | 7,890.25 | 7,219.56 |
| 2028-11-09 | 31,060.05 | 8,440.49 | 900.74 | 341.66 | (255.75) | 310.60 | (202.71) | 8,742.01 | 7,318.98 |
| 2029-11-09 | 33,555.08 | 9,298.73 | 939.54 | 402.66 | (249.50) | 335.55 | (181.24) | 9,568.33 | 7,329.84 |
| 2030-11-09 | 36,161.48 | 10,162.56 | 976.36 | 433.94 | (260.64) | 361.61 | (177.47) | 10,426.54 | 7,308.34 |
| 2031-11-09 | 38,623.97 | 10,951.85 | 1,042.85 | 463.49 | (246.25) | 386.24 | (176.63) | 11,214.58 | 7,192.52 |
| 2032-11-09 | 40,881.47 | 11,596.29 | 1,103.80 | 490.58 | (225.75) | 408.81 | (172.93) | 11,853.52 | 6,956.09 |
| 2033-11-09 | 43,074.88 | 12,136.80 | 1,163.02 | 516.90 | (219.34) | 430.75 | (174.76) | 12,396.75 | 6,656.48 |
| 2034-11-09 | 45,178.25 | 12,641.65 | 1,219.81 | 542.14 | (210.34) | 451.78 | (175.37) | 12,902.51 | 6,339.15 |
| 2035-11-09 | 47,165.44 | 13,104.07 | 1,273.47 | 565.99 | (198.72) | 471.65 | (174.69) | 13,363.93 | 6,007.73 |
| 2036-11-09 | 49,010.59 | 13,517.58 | 1,323.29 | 588.13 | (184.52) | 490.11 | (172.69) | 13,774.46 | 5,665.92 |

### C — Professional Erosion

| Period end | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 28,001.60 | 6,954.29 | 840.05 | 280.02 | (203.16) | 140.01 | (250.53) | 7,326.95 | 6,704.14 |
| 2028-11-09 | 28,797.71 | 6,808.27 | 863.93 | 287.98 | (79.61) | 143.99 | (205.66) | 7,114.19 | 5,956.14 |
| 2029-11-09 | 28,826.77 | 6,354.35 | 893.63 | 317.09 | (2.91) | 144.13 | (175.00) | 6,614.66 | 5,067.18 |
| 2030-11-09 | 28,679.36 | 5,867.38 | 917.74 | 315.47 | 14.74 | 143.40 | (178.54) | 6,132.96 | 4,298.81 |
| 2031-11-09 | 28,708.10 | 5,762.09 | 918.66 | 315.79 | (2.87) | 143.54 | (185.81) | 6,038.48 | 3,872.80 |
| 2032-11-09 | 29,036.12 | 5,829.96 | 929.16 | 319.40 | (32.80) | 145.18 | (199.95) | 6,127.39 | 3,595.78 |
| 2033-11-09 | 29,617.74 | 6,072.61 | 918.15 | 325.80 | (58.16) | 148.09 | (201.98) | 6,373.05 | 3,422.04 |
| 2034-11-09 | 30,393.02 | 6,361.56 | 942.18 | 334.32 | (77.53) | 151.97 | (214.44) | 6,680.55 | 3,282.23 |
| 2035-11-09 | 31,233.90 | 6,671.36 | 937.02 | 343.57 | (84.09) | 156.17 | (209.59) | 6,983.13 | 3,139.25 |
| 2036-11-09 | 32,271.05 | 7,031.28 | 968.13 | 354.98 | (103.72) | 161.36 | (223.32) | 7,363.47 | 3,028.85 |

### D — Document Displacement

| Period end | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 27,936.57 | 7,154.17 | 838.10 | 279.37 | (196.66) | 139.68 | (247.52) | 7,522.36 | 6,882.93 |
| 2028-11-09 | 28,971.42 | 7,074.76 | 869.14 | 289.71 | (103.49) | 144.86 | (216.30) | 7,396.51 | 6,192.50 |
| 2029-11-09 | 29,570.09 | 6,867.00 | 887.10 | 295.70 | (59.87) | 147.85 | (202.38) | 7,168.04 | 5,491.09 |
| 2030-11-09 | 30,058.49 | 6,625.62 | 931.81 | 330.64 | (48.84) | 150.29 | (200.89) | 6,924.45 | 4,853.60 |
| 2031-11-09 | 30,576.53 | 6,624.74 | 947.87 | 336.34 | (51.80) | 152.88 | (205.21) | 6,929.99 | 4,444.57 |
| 2032-11-09 | 31,348.82 | 6,844.78 | 971.81 | 344.84 | (77.23) | 156.74 | (220.08) | 7,172.15 | 4,208.88 |
| 2033-11-09 | 32,292.40 | 7,164.87 | 968.77 | 355.22 | (94.36) | 161.46 | (219.68) | 7,491.64 | 4,022.66 |
| 2034-11-09 | 33,340.63 | 7,514.92 | 1,000.22 | 366.75 | (104.82) | 166.70 | (229.78) | 7,856.73 | 3,860.10 |
| 2035-11-09 | 34,365.94 | 7,892.93 | 1,030.98 | 378.03 | (102.53) | 171.83 | (234.63) | 8,241.95 | 3,705.15 |
| 2036-11-09 | 35,493.86 | 8,303.50 | 1,064.82 | 390.43 | (112.79) | 177.47 | (245.11) | 8,668.10 | 3,565.49 |

### E — Dual Displacement

| Period end | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 27,284.21 | 5,713.56 | 873.09 | 245.56 | (131.42) | — | (305.11) | 6,167.41 | 5,643.16 |
| 2028-11-09 | 26,107.22 | 4,638.68 | 887.65 | 208.86 | 117.70 | — | (225.56) | 4,974.21 | 4,164.50 |
| 2029-11-09 | 24,400.94 | 3,555.98 | 878.43 | 195.21 | 170.63 | — | (206.07) | 3,862.51 | 2,958.89 |
| 2030-11-09 | 22,876.27 | 2,785.11 | 869.30 | 183.01 | 152.47 | — | (214.60) | 3,104.33 | 2,175.94 |
| 2031-11-09 | 21,891.28 | 2,323.11 | 875.65 | 175.13 | 98.50 | — | (242.02) | 2,683.11 | 1,720.82 |
| 2032-11-09 | 21,373.96 | 2,269.66 | 854.96 | 170.99 | 51.73 | — | (254.16) | 2,647.73 | 1,553.79 |
| 2033-11-09 | 21,135.44 | 2,333.27 | 845.42 | 169.08 | 23.85 | — | (262.30) | 2,723.45 | 1,462.37 |
| 2034-11-09 | 21,106.01 | 2,421.11 | 823.13 | 168.85 | 2.94 | — | (261.85) | 2,810.61 | 1,380.88 |
| 2035-11-09 | 21,283.53 | 2,616.95 | 808.77 | 170.27 | (17.75) | — | (263.82) | 3,009.38 | 1,352.86 |
| 2036-11-09 | 21,464.49 | 2,816.07 | 794.19 | 171.72 | (18.10) | — | (257.51) | 3,199.12 | 1,315.91 |

### Terminal schedules and values

| ID | Terminal revenue | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Terminal value | PV terminal | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 64,789.54 | 1,619.74 | 842.26 | (188.71) | 7,191.29 | 6,225.11 | 2,502.55 | 15,926.08 | 253,196.80 | 104,148.72 | **189,703.69** | **486.794164** |
| B | 50,480.91 | 1,362.98 | 605.77 | (147.03) | 5,328.02 | 4,423.77 | 1,778.40 | 11,289.82 | 179,488.46 | 73,829.90 | 144,123.50 | **369.831924** |
| C | 33,077.83 | 992.33 | 363.86 | (80.68) | 2,648.37 | 1,939.22 | 779.58 | 6,060.40 | 89,254.73 | 36,713.60 | 81,379.82 | **208.826836** |
| D | 36,381.20 | 1,091.44 | 400.19 | (88.73) | 3,059.95 | 2,279.97 | 916.57 | 7,161.35 | 105,469.00 | 43,383.10 | 92,909.09 | **238.411838** |
| E | 21,679.14 | 802.13 | 173.43 | (21.46) | 1,075.16 | 425.00 | 170.85 | 2,601.59 | 31,382.26 | 12,908.62 | 38,936.74 | **99.914657** |

A’s full-precision equity value is $189,703.685794 million, which rounds to **$189,703.69 million**. Refute displayed $189,703.68 million, although its underlying per-share calculation was correct.

### F — Solvency Failure

| Period end | Owner contribution | Discount factor | Present value |
|---|---:|---:|---:|
| 2027-11-09 | (2,000.00) | 0.91499680 | (1,829.99) |
| 2028-11-09 | (1,000.00) | 0.83721914 | (837.22) |

Unfloored value is **−$6.844272 per share**; the common-equity floor produces **$0.00**.

## Partition and change-log audit

All R1–R4 change-log rows exist for A–F, and their final entries match the outcome table. R5 and R9 correctly show no valuation change.

Testing all 16 combinations of solvency, professional-franchise failure, document-franchise failure and AI-test status produced exactly one assignment for every combination:

1. Solvency events assign F first.
2. The two franchise flags assign C, D or E.
3. Futures with neither failure assign A when the AI test passes.
4. All remaining futures assign B.

Thus the outcomes remain mutually exclusive and jointly exhaustive. No probability changed. The previously reported terminal-reinvestment discontinuity, partly narrative causal tests, and F recovery uncertainty remain the Refute stage’s unresolved R6, R8 and R10 findings; this Review adds no duplicate ledger rows for them.

The JSON parses successfully, contains six unique IDs, uses numeric probabilities and fair values, and matches the final table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | AI Platform | 0.270 | **$486.79** |
| B | Workflow Franchise | 0.460 | **$369.83** |
| C | Professional Erosion | 0.150 | **$208.83** |
| D | Document Displacement | 0.055 | **$238.41** |
| E | Dual Displacement | 0.060 | **$99.91** |
| F | Solvency Failure | 0.005 | **$0.00** |
|  | **Probability-weighted scenario value** | **1.000000000** | **$351.99** |

**Weighted fair value: $351.99 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute R5 used the $1,582m cash-flow reconciliation adjustment as nine-month SBC expense. Adobe’s Note 9 reports $1,584m of expense; TTM SBC is corrected from $2,071m to **$2,073m**. | Confirmed | Yes | Exact: A–F $0.00; weighted $0.00 because SBC remained expensed and was not added back |
| V2 | Calculation error | Refute’s terminal table displayed A equity value as $189,703.68m. Full precision is $189,703.685794m, correctly displayed here as **$189,703.69m**; the underlying per-share calculation was already correct. | Confirmed | Yes | Exact: A–F $0.00; weighted $0.00 |

```json
[
  {
    "id": "A",
    "name": "AI Platform",
    "description": "Paid Firefly, Acrobat AI, enterprise agents, credits and freemium conversion become incremental engines while both customer franchises remain healthy.",
    "probability": 0.270,
    "fair_value": 486.79
  },
  {
    "id": "B",
    "name": "Workflow Franchise",
    "description": "Adobe’s installed workflows retain customers and AI preserves relevance without becoming a separately dominant revenue engine.",
    "probability": 0.460,
    "fair_value": 369.83
  },
  {
    "id": "C",
    "name": "Professional Erosion",
    "description": "Competing creative, marketing and agentic workflows structurally erode professional seats, pricing or retention while document demand survives.",
    "probability": 0.150,
    "fair_value": 208.83
  },
  {
    "id": "D",
    "name": "Document Displacement",
    "description": "Chatbots, browsers, office suites and free interfaces structurally displace paid document workflows while professional creation and marketing remain intact.",
    "probability": 0.055,
    "fair_value": 238.41
  },
  {
    "id": "E",
    "name": "Dual Displacement",
    "description": "Both professional and document franchises lose paid workflow control to general agents and vertically integrated platforms.",
    "probability": 0.060,
    "fair_value": 99.91
  },
  {
    "id": "F",
    "name": "Solvency Failure",
    "description": "Adobe cannot fund operations or refinance and enters default, distressed restructuring, bankruptcy or liquidation.",
    "probability": 0.005,
    "fair_value": 0.00
  }
]
```