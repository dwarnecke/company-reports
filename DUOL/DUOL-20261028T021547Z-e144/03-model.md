# DUOL — Model

**Valuation date:** October 27, 2026.  
**Evidence cutoff:** October 27, 2026, 21:40 CDT.  
**Security:** Duolingo, Inc. Class A common stock, Nasdaq ticker DUOL.  
**Units:** USD millions except per-share values and percentages. **F** = sourced fact; **D** = derived amount; **J** = judgment.

Full annual schedules, evidence, assumptions, and calculations are saved in [model.md](/C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/DUOL-20261028T021547Z-e144/model.md). The reproducible PowerShell model is [model_calc.ps1](/C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/DUOL-20261028T021547Z-e144/model_calc.ps1).

No market quote, consensus estimate, rating, price target, or reverse DCF enters the model. No new evidence contradicts the Weigh outcomes or probabilities.

## Valuation result

| ID | Outcome | Probability | PV P1–P10 owner cash | PV terminal/recovery | Excess assets | Equity value | Per share | Weighted contribution |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | Learning platform | 0.15 J | 3,061.289 D | 6,697.847 D | 1,166.559 | 10,925.696 | **$215.497** | $32.325 |
| O2 | Language compounder | 0.46 J | 2,162.935 D | 4,183.031 D | 1,166.559 | 7,512.525 | **$148.176** | $68.161 |
| O3 | Reach ceiling | 0.27 J | 744.253 D | 798.448 D | 1,166.559 | 2,709.260 | **$53.437** | $14.428 |
| O4 | Franchise erosion | 0.11 J | (5.524) D | 28.746 D | 1,166.559 | 1,189.781 | **$23.467** | $2.581 |
| O5 | Wind-down | 0.01 J | (319.589) D | 251.626 D recovery | — | (67.963) unfloored | **$0.000** | $0.000 |
| **Scenario value** | Probability-weighted representative paths | **1.00** |  |  |  |  | **$117.495** | **$117.495** |

## Common method

Each period ends October 27: P1 in 2027 through P10 in 2036. Cash is received at period end. The model uses:

- Discount rate `r = 9.19%`.
- Constant diluted shares of **50.7 million**.
- No buyback accretion or net new borrowing.
- No interest income on excess assets.
- **$1,166.559 million** of excess assets added once to O1–O4.
- SBC remains an expense and is not added back.

The owner-cash bridge is:

```text
normalized net income attributable to common
+ D&A
- capex
- working-capital investment
- other identified reinvestment
= owner cash
```

The June 30, 2026 operating balance sheet begins at:

```text
Operating NWC = AR 130.979 + deferred cost 102.689 + prepaid 20.873
              - deferred revenue 505.102 - AP 16.196 - accrued 55.429
              = -322.186

Other net operating assets = PP&E 42.619 + intangibles 27.598
                           + goodwill 35.335 + ROU asset 74.830
                           - lease liability 86.136
                           = 94.246

Operating invested capital = operating cash 250.000
                           + NWC (-322.186)
                           + other net operating assets 94.246
                           = 22.060
```

Source: [Duolingo Q2 2026 Form 10-Q, pp. 5–6 and Note 5](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053603/duol-20260630.htm), retrieved October 27, 2026.

## Period 1 timing

FY2026 guidance implies Q4 revenue of:

```text
1,207.000 - 590.421 - 302.000 = 314.579
```

The remaining 65 days after the valuation date contribute:

```text
314.579 × 65 / 92 = 222.257
```

P1 then includes Q1–Q3 2027 and 27 days of Q4 2027.

| P1 bridge | Remaining Q4 2026 | Q1 2027 | Q2 2027 | Q3 2027 | First 27 days Q4 | P1 revenue |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 222.257 | 349.840 | 357.129 | 364.417 | 113.365 | **1,407.008** |
| O2 | 222.257 | 333.548 | 340.497 | 347.446 | 108.086 | **1,351.835** |
| O3 | 222.257 | 307.348 | 313.751 | 320.154 | 99.596 | **1,263.105** |
| O4 | 222.257 | 274.240 | 279.953 | 285.666 | 88.867 | **1,150.983** |
| O5 | 222.257 | 210.259 | 214.640 | 219.020 | 68.134 | **934.310** |

Management guided FY2026 revenue to $1.207 billion, Q3 revenue to $302 million, FY adjusted EBITDA margin to 26.5%, gross margin to 71.6%, SBC to approximately 15% of revenue, and tax to 23%–25%. Adjusted EBITDA is not owner cash because it adds back SBC. [Q2 2026 shareholder letter, pp. 9–10](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053299/q2fy26duolingo6-30x26share.htm).

Q2 annualized comparisons are revenue $1,193.816 million, normalized owner cash $84.986 million or 7.12%, capex $38.520 million, and D&A $16.988 million.

| Metric | O1 | O2 | O3 | O4 | O5 | Guidance/run rate |
|---|---:|---:|---:|---:|---:|---|
| P1 revenue | 1,407.008 | 1,351.835 | 1,263.105 | 1,150.983 | 934.310 | FY26 1,207; Q2 annualized 1,193.816 |
| Owner-cash margin | 9.27% | 8.77% | 6.46% | 0.63% | (12.84%) | Q2 normalized 7.12% |
| Capex | 42.210 | 37.851 | 31.578 | 20.718 | 25.000 | Q2 annualized 38.520 |
| D&A | 20.402 | 19.602 | 18.315 | 16.114 | 12.000 | Q2 annualized 16.988 |
| Tax | 35.457 | 34.066 | 27.283 | 5.525 | 0 | 23%–25% |

O1 and O2 revenue exceed the Q2 annualized run rate by 17.9% and 13.2%, respectively, because those mechanisms continue user and paid-conversion growth. O5 is 21.7% below the run rate because its catastrophic mechanism starts in P1.

Cash generated or spent between June 30 and October 27, 2026 is treated as past. The June 30 excess-asset figure is not rolled forward because no September balance sheet was filed by the valuation date and the Animade purchase consideration was undisclosed.

## Historical basis

| Fiscal year | Revenue | Gross margin | Operating margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 250.772 | 72.41% | (23.93%) | 1.09% | 2.47% | (10.13%) | 16.27% |
| 2022 | 369.495 | 73.09% | (17.64%) | 1.32% | 2.74% | (9.62%) | 19.98% |
| 2023 | 531.109 | 73.24% | (2.50%) | 1.34% | 2.58% | (6.62%) | 17.93% |
| 2024 | 748.024 | 72.78% | 8.37% | 1.45% | 2.83% | (9.46%) | 14.77% |
| 2025 | 1,037.589 | 72.23% | 13.07% | 1.39% | 2.64% | (5.11%) | 13.25% |

Sources: [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm), pp. 76 and 83–87 and Notes 6, 7 and 10; [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000156208825000042/duol-20241231.htm), pp. 82–86; [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000156208823000052/duol-20221231.htm), financial statements and notes.

Q2 2026 reported 140.6 million MAU, 58.7 million DAU, 12.7 million paid subscribers, $258.035 million subscription revenue, $21.052 million advertising revenue, $10.109 million DET revenue, and $8.002 million IAP revenue. Derived starting economics are:

```text
Subscription ARPP = 258.035 × 4 / 12.7 = $81.271
Ad yield           = 21.052 × 4 / (140.6 - 12.7) = $0.658/free MAU
DET volume         = 10.109 × 4 / $70 = 0.578m tests
IAP yield          = 8.002 × 4 / 140.6 = $0.228/MAU
```

## Assumption register

| Assumption | Values | Evidence and uncertainty |
|---|---|---|
| Subscription revenue | Average paid subscribers × annual ARPP | Q2 totals are facts; average subscriber treatment is a judgment because cohorts are undisclosed. |
| Advertising | Free MAU × annual ad yield | Formula follows company disclosure; future yields are judgments. |
| DET | Tests × net revenue per test | Current $70 price is sourced; volumes and future prices are judgments. |
| Tax | 24% | Midpoint of FY2026 guidance; excess-cash interest excluded. |
| Gross/operating margin | O1 71.5%→75.0% and 10.5%→27.4%; O2 71.5%→74.0% and 10.5%→24.2%; O3 71.0%→72.0% and 9.0%→14.0%; O4 69.0%→65.0% and 2.0%→1.0% | Anchored to historical margins and each outcome mechanism. |
| D&A/revenue | O1 1.45%→1.50%; O2 1.45%→1.40%; O3 1.45%→1.40%; O4 1.40%→1.00% | Five-year history was 1.09%–1.45%. |
| Capex/revenue | O1 3.0%→4.0%; O2 2.8%→3.5%; O3 2.5%→4.468%; O4 1.8%→1.131% | History was 2.47%–2.83%. O3 terminal intensity forces RONIC down to `r`. |
| WC investment | Factor × revenue change | Fades the historical subscription-funded cash source. |
| SBC/revenue | O1 15%→8%; O2 15%→9%; O3 15%→11%; O4 15%→12% | History 13%–20%; FY2026 guide about 15%. No addback. |
| Other reinvestment | Zero | No acquisition is required by a modeled path. |
| Terminal growth | O1/O2 3.0%; O3 2.5%; O4 1.0% | Judgments within approximately two points of P10 growth. |
| Discount rate | **9.19%** | 4.99% Treasury plus 4.20% implied ERP. |
| Shares | **50.7 million** | Q2 diluted securities; held constant. |

## Partition tests

The outcomes are tested in this order:

1. **O5:** bankruptcy, creditor-led restructuring, liquidation, dissolution, sale principally for creditors, or permanent cessation.
2. **O1:** at three consecutive period ends including P10, non-language reaches at least 20% of DAU, 15% of bookings and 15% of revenue, with positive aggregate subject gross profit at P10.
3. **O4:** rolling three-period core-language DAU and subscription-booking drawdowns both reach at least 15%, are caused principally by rivalry, substitution, quality, or brand damage, and fail to recover within 5% of peak by P10.
4. **O2:** at P10, core DAU and real monetization yield are at least their P5 levels, revenue and owner cash exceed P5, and owner-cash margin is at least 15%.
5. **O3:** residual future after earlier tests fail.

## O1 — Learning platform

P1–P5 revenue CAGR is **20.87%**, P6–P10 is **10.66%**, and P10 owner-cash margin is **19.04%**.

### Drivers and segment revenue

| P/end | MAU | Paid | Paid/MAU | ARPP | Ad yield | DET tests/price | Subscription | Ads | DET | IAP | Other | Revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1/2027 | 158.000 | 15.010 | 9.50% | 81.5 | 0.70 | 0.610/71 | 1,223.315 | 100.093 | 43.310 | 34.760 | 5.530 | **1,407.008** |
| P2/2028 | 184.860 | 18.486 | 10.00% | 82.0 | 0.75 | 0.650/72 | 1,515.852 | 124.781 | 46.800 | 41.594 | 6.840 | **1,735.866** |
| P3/2029 | 214.286 | 22.714 | 10.60% | 82.8 | 0.80 | 0.700/73 | 1,880.745 | 153.257 | 51.100 | 49.286 | 8.357 | **2,142.746** |
| P4/2030 | 246.429 | 27.600 | 11.20% | 83.6 | 0.86 | 0.750/74 | 2,307.364 | 188.193 | 55.500 | 57.911 | 10.104 | **2,619.071** |
| P5/2031 | 276.000 | 32.568 | 11.80% | 84.5 | 0.92 | 0.800/75 | 2,751.996 | 223.957 | 60.000 | 66.240 | 11.868 | **3,114.061** |
| P6/2032 | 303.600 | 37.343 | 12.30% | 85.3 | 0.98 | 0.850/76 | 3,185.341 | 260.932 | 64.600 | 74.382 | 13.662 | **3,598.917** |
| P7/2033 | 328.000 | 41.984 | 12.80% | 86.1 | 1.04 | 0.900/77 | 3,614.822 | 297.457 | 69.300 | 82.000 | 15.416 | **4,078.995** |
| P8/2034 | 348.000 | 45.936 | 13.20% | 87.0 | 1.10 | 0.950/78 | 3,996.432 | 332.270 | 74.100 | 88.740 | 17.052 | **4,508.594** |
| P9/2035 | 365.000 | 49.640 | 13.60% | 87.9 | 1.16 | 1.000/79 | 4,363.356 | 365.818 | 79.000 | 94.900 | 18.615 | **4,921.689** |
| P10/2036 | 373.200 | 51.502 | 13.80% | 88.8 | 1.22 | 1.050/80 | 4,573.342 | 392.472 | 84.000 | 98.898 | 19.780 | **5,168.492** |

### Income and owner cash

| P | Growth | GM | Operating income | Tax | Net income | D&A | Capex | WC investment | Owner cash | OC margin | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 16.57% | 71.50% | 147.736 | 35.457 | 112.279 | 20.402 | 42.210 | (40.002) | **130.472** | 9.27% | 211.051 |
| P2 | 23.37% | 72.00% | 220.455 | 52.909 | 167.546 | 25.170 | 55.548 | (65.772) | **202.940** | 11.69% | 251.701 |
| P3 | 23.44% | 72.50% | 321.412 | 77.139 | 244.273 | 31.284 | 72.853 | (77.307) | **280.011** | 13.07% | 299.984 |
| P4 | 22.23% | 73.00% | 453.099 | 108.744 | 344.355 | 38.500 | 94.287 | (90.502) | **379.071** | 14.47% | 353.575 |
| P5 | 18.90% | 73.50% | 610.356 | 146.485 | 463.871 | 46.088 | 118.334 | (89.098) | **480.723** | 15.44% | 404.828 |
| P6 | 15.57% | 74.00% | 791.762 | 190.023 | 601.739 | 53.624 | 143.957 | (87.274) | **598.680** | 16.64% | 431.870 |
| P7 | 13.34% | 74.30% | 970.801 | 232.992 | 737.809 | 61.185 | 163.160 | (81.613) | **717.447** | 17.59% | 448.689 |
| P8 | 10.53% | 74.60% | 1,154.200 | 277.008 | 877.192 | 67.629 | 180.344 | (68.736) | **833.213** | 18.48% | 450.859 |
| P9 | 9.16% | 74.80% | 1,294.404 | 310.657 | 983.747 | 73.825 | 196.868 | (61.964) | **922.669** | 18.75% | 442.952 |
| P10 | 5.01% | 75.00% | 1,416.167 | 339.880 | 1,076.287 | 77.527 | 206.740 | (37.020) | **984.095** | 19.04% | 413.479 |

### Balance-sheet roll and present value

| P | NWC | Other operating assets | Invested capital | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|
| P1 | (362.188) | 116.055 | 3.867 | 1.092 | 119.491 |
| P2 | (427.959) | 146.432 | (31.527) | 1.192 | 170.216 |
| P3 | (505.266) | 188.002 | (67.265) | 1.302 | 215.093 |
| P4 | (595.768) | 243.788 | (101.980) | 1.421 | 266.679 |
| P5 | (684.866) | 316.034 | (118.832) | 1.552 | 309.728 |
| P6 | (772.140) | 406.367 | (115.774) | 1.695 | 353.263 |
| P7 | (853.754) | 508.342 | (95.412) | 1.850 | 387.712 |
| P8 | (922.490) | 621.057 | (51.433) | 2.021 | 412.376 |
| P9 | (984.454) | 744.099 | 9.645 | 2.206 | 418.216 |
| P10 | (1,021.474) | 873.311 | 101.837 | 2.409 | 408.515 |

### Partition tests

| P | Non-language DAU/bookings/revenue | Subject GP | O5 | O1 pass | O4 pass | O2 P10 pass |
|---|---:|---:|---:|---:|---:|---:|
| P1 | 10%/8%/7% | 70.421 | 0 | 0 | 0 | — |
| P2 | 13%/10%/9% | 112.484 | 0 | 0 | 0 | — |
| P3 | 16%/12%/11% | 170.884 | 0 | 0 | 0 | — |
| P4 | 19%/14%/13% | 248.550 | 0 | 0 | 0 | — |
| P5 | 22%/16%/15% | 343.325 | 0 | 0 | 0 | — |
| P6 | 25%/18%/17% | 452.744 | 0 | 0 | 0 | — |
| P7 | 27%/20%/19% | 575.832 | 0 | 1 | 0 | — |
| P8 | 29%/22%/21% | 706.316 | 0 | 1 | 0 | — |
| P9 | 31%/24%/23% | 846.727 | 0 | 1 | 0 | — |
| P10 | 33%/26%/25% | 969.092 | 0 | **1** | 0 | **1** |

The O1 path also satisfies O2. The ordered partition assigns it to O1 because O1 is tested first.

### Terminal and valuation

| Item | Amount |
|---|---:|
| P11 revenue/growth | 5,323.546 / 3.00% |
| Operating margin/net income | 27.40% / 1,108.575 |
| D&A/capex/WC investment | 79.853 / 212.942 / (23.258) |
| Reinvestment | 109.830 |
| Owner cash | 998.745 |
| Terminal value | 16,134.812 |
| PV P1–P10/PV terminal | 3,061.289 / 6,697.847 |
| Enterprise/excess assets/equity | 9,759.137 / 1,166.559 / 10,925.696 |
| **Per share** | **$215.497** |

Terminal reinvestment is 10.20% of net income, implying `3.00% / 10.20% = 29.40%` RONIC. This return above `r` rests only on the structural brand/trust and progress/habit switching-cost moats.

## O2 — Language compounder

P1–P5 revenue CAGR is **15.24%**, P6–P10 is **8.10%**, and P10 owner-cash margin is **17.01%**.

### Drivers and segment revenue

| P/end | MAU | Paid | Paid/MAU | ARPP | Ad yield | DET tests/price | Subscription | Ads | DET | IAP | Other | Revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1/2027 | 155.000 | 14.415 | 9.30% | 81.5 | 0.68 | 0.590/71 | 1,174.823 | 95.598 | 41.890 | 34.100 | 5.425 | **1,351.835** |
| P2/2028 | 176.700 | 17.140 | 9.70% | 82.2 | 0.72 | 0.620/72 | 1,408.900 | 114.883 | 44.640 | 38.874 | 6.361 | **1,613.658** |
| P3/2029 | 198.000 | 19.998 | 10.10% | 82.9 | 0.76 | 0.650/73 | 1,657.834 | 135.282 | 47.450 | 43.956 | 7.326 | **1,891.848** |
| P4/2030 | 217.800 | 22.869 | 10.50% | 83.6 | 0.80 | 0.680/74 | 1,911.848 | 155.945 | 50.320 | 48.787 | 8.276 | **2,175.177** |
| P5/2031 | 235.200 | 25.637 | 10.90% | 84.3 | 0.84 | 0.710/75 | 2,161.182 | 176.033 | 53.250 | 53.155 | 9.173 | **2,452.793** |
| P6/2032 | 251.700 | 28.190 | 11.20% | 85.0 | 0.88 | 0.740/76 | 2,396.184 | 196.688 | 56.240 | 57.388 | 10.068 | **2,716.568** |
| P7/2033 | 266.800 | 30.682 | 11.50% | 85.7 | 0.92 | 0.770/77 | 2,629.447 | 217.229 | 59.290 | 61.364 | 10.939 | **2,978.269** |
| P8/2034 | 280.100 | 33.052 | 11.80% | 86.4 | 0.96 | 0.800/78 | 2,855.676 | 237.166 | 62.400 | 64.983 | 11.764 | **3,231.989** |
| P9/2035 | 291.300 | 34.956 | 12.00% | 87.1 | 1.00 | 0.830/79 | 3,044.668 | 256.344 | 65.570 | 68.164 | 12.526 | **3,447.272** |
| P10/2036 | 298.300 | 36.393 | 12.20% | 87.8 | 1.04 | 0.860/80 | 3,195.270 | 272.384 | 68.800 | 70.399 | 13.125 | **3,619.978** |

### Income and owner cash

| P | Growth | GM | Operating income | Tax | Net income | D&A | Capex | WC investment | Owner cash | OC margin | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 12.00% | 71.50% | 141.943 | 34.066 | 107.876 | 19.602 | 37.851 | (28.967) | **118.594** | 8.77% | 202.775 |
| P2 | 19.37% | 72.00% | 203.321 | 48.797 | 154.524 | 23.398 | 46.796 | (52.365) | **183.490** | 11.37% | 233.980 |
| P3 | 17.24% | 72.40% | 278.102 | 66.744 | 211.357 | 27.432 | 56.755 | (52.856) | **234.890** | 12.42% | 264.859 |
| P4 | 14.98% | 72.80% | 365.430 | 87.703 | 277.727 | 31.323 | 67.430 | (53.833) | **295.451** | 13.58% | 293.649 |
| P5 | 12.76% | 73.20% | 463.578 | 111.259 | 352.319 | 35.320 | 78.489 | (49.971) | **359.121** | 14.64% | 318.863 |
| P6 | 10.75% | 73.50% | 548.747 | 131.699 | 417.048 | 38.847 | 89.647 | (47.479) | **413.727** | 15.23% | 325.988 |
| P7 | 9.63% | 73.80% | 640.328 | 153.679 | 486.649 | 42.291 | 101.261 | (44.489) | **472.169** | 15.85% | 327.610 |
| P8 | 8.52% | 74.00% | 733.662 | 176.079 | 557.583 | 45.571 | 113.120 | (40.595) | **530.629** | 16.42% | 323.199 |
| P9 | 6.66% | 74.00% | 817.003 | 196.081 | 620.923 | 48.262 | 120.655 | (32.292) | **580.822** | 16.85% | 327.491 |
| P10 | 5.01% | 74.00% | 876.035 | 210.248 | 665.786 | 50.680 | 126.699 | (25.906) | **615.673** | 17.01% | 325.798 |

### Balance sheet and PV

| P | NWC | Other operating assets | Invested capital | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|
| P1 | (351.153) | 112.496 | 11.343 | 1.092 | 108.612 |
| P2 | (403.518) | 135.894 | (17.624) | 1.192 | 153.903 |
| P3 | (456.374) | 165.217 | (41.156) | 1.302 | 180.433 |
| P4 | (510.206) | 201.325 | (58.881) | 1.421 | 207.852 |
| P5 | (560.177) | 244.495 | (65.683) | 1.552 | 231.380 |
| P6 | (607.657) | 295.294 | (62.362) | 1.695 | 244.128 |
| P7 | (652.146) | 354.264 | (47.882) | 1.850 | 255.163 |
| P8 | (692.741) | 421.813 | (20.928) | 2.021 | 262.620 |
| P9 | (725.033) | 494.205 | 19.172 | 2.206 | 263.268 |
| P10 | (750.939) | 570.225 | 69.286 | 2.409 | 255.577 |

### Partition tests

| P | Non-language DAU/bookings/revenue | Core DAU | Real yield | O1 pass | O4 pass | O2 P10 pass |
|---|---:|---:|---:|---:|---:|---:|
| P1 | 7.0%/5.0%/4.0% | 60.543 | 8.568 | 0 | 0 | — |
| P2 | 7.5%/5.5%/4.5% | 69.138 | 8.985 | 0 | 0 | — |
| P3 | 8.0%/6.0%/5.0% | 77.600 | 9.408 | 0 | 0 | — |
| P4 | 8.5%/6.5%/5.5% | 85.494 | 9.835 | 0 | 0 | — |
| P5 | 9.0%/7.0%/6.0% | 92.462 | 10.265 | 0 | 0 | — |
| P6 | 9.5%/7.5%/6.5% | 99.088 | 10.614 | 0 | 0 | — |
| P7 | 10.0%/8.0%/7.0% | 105.173 | 10.965 | 0 | 0 | — |
| P8 | 10.5%/8.5%/7.5% | 110.303 | 11.319 | 0 | 0 | — |
| P9 | 11.0%/9.0%/8.0% | 114.592 | 11.589 | 0 | 0 | — |
| P10 | 11.5%/9.5%/8.5% | 117.214 | 11.861 | 0 | 0 | **1** |

O2 passes because P10 core DAU and yield exceed P5, revenue and owner cash exceed P5, and owner-cash margin is 17.01%.

### Terminal and valuation

| Item | Amount |
|---|---:|
| P11 revenue/growth | 3,728.577 / 3.00% |
| Operating margin/net income | 24.20% / 685.760 |
| D&A/capex/WC investment | 52.200 / 130.500 / (16.290) |
| Reinvestment | 62.010 |
| Owner cash | 623.750 |
| Terminal value | 10,076.732 |
| PV P1–P10/PV terminal | 2,162.935 / 4,183.031 |
| Enterprise/excess assets/equity | 6,345.966 / 1,166.559 / 7,512.525 |
| **Per share** | **$148.176** |

Terminal reinvestment is 9.31% of net income, implying **32.21% RONIC**. The terminal excess return rests on the same structural brand/trust and stored-progress/habit switching costs.

## O3 — Reach ceiling

P1–P5 revenue CAGR is **5.01%**, P6–P10 is **0.83%**, and P10 owner-cash margin is **7.65%**.

### Drivers and segment revenue

| P/end | MAU | Paid | Paid/MAU | ARPP | Ad yield | DET tests/price | Subscription | Ads | DET | IAP | Other | Revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1/2027 | 150.000 | 13.500 | 9.00% | 81.0 | 0.67 | 0.570/70 | 1,093.500 | 91.455 | 39.900 | 33.000 | 5.250 | **1,263.105** |
| P2/2028 | 163.500 | 14.552 | 8.90% | 81.2 | 0.72 | 0.575/70 | 1,181.582 | 107.243 | 40.250 | 35.153 | 5.723 | **1,369.950** |
| P3/2029 | 173.300 | 15.250 | 8.80% | 81.4 | 0.78 | 0.580/71 | 1,241.383 | 123.279 | 41.180 | 36.393 | 6.066 | **1,448.300** |
| P4/2030 | 180.200 | 15.677 | 8.70% | 81.5 | 0.84 | 0.585/71 | 1,277.708 | 138.199 | 41.535 | 36.941 | 6.307 | **1,500.690** |
| P5/2031 | 185.600 | 15.962 | 8.60% | 81.6 | 0.90 | 0.590/72 | 1,302.467 | 152.675 | 42.480 | 37.120 | 6.496 | **1,541.237** |
| P6/2032 | 190.000 | 15.960 | 8.40% | 81.7 | 0.96 | 0.595/72 | 1,303.932 | 167.078 | 42.840 | 37.050 | 6.650 | **1,557.550** |
| P7/2033 | 192.000 | 15.936 | 8.30% | 81.8 | 1.02 | 0.600/73 | 1,303.565 | 179.585 | 43.800 | 36.480 | 6.720 | **1,570.150** |
| P8/2034 | 194.000 | 15.908 | 8.20% | 81.9 | 1.08 | 0.605/73 | 1,302.865 | 192.339 | 44.165 | 35.890 | 6.790 | **1,582.050** |
| P9/2035 | 196.000 | 15.876 | 8.10% | 82.0 | 1.14 | 0.610/74 | 1,301.832 | 205.341 | 45.140 | 35.280 | 6.860 | **1,594.453** |
| P10/2036 | 198.000 | 15.840 | 8.00% | 82.1 | 1.20 | 0.615/74 | 1,300.464 | 218.592 | 45.510 | 34.650 | 6.930 | **1,606.146** |

### Income and owner cash

| P | Growth | GM | Operating income | Tax | Net income | D&A | Capex | WC investment | Owner cash | OC margin | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 4.65% | 71.00% | 113.679 | 27.283 | 86.396 | 18.315 | 31.578 | (8.416) | **81.550** | 6.46% | 189.466 |
| P2 | 8.46% | 71.20% | 139.735 | 33.536 | 106.199 | 19.864 | 36.989 | (16.027) | **105.101** | 7.67% | 202.753 |
| P3 | 5.72% | 71.40% | 165.106 | 39.625 | 125.481 | 21.000 | 42.001 | (10.969) | **115.449** | 7.97% | 210.003 |
| P4 | 3.62% | 71.60% | 189.087 | 45.381 | 143.706 | 21.610 | 46.521 | (7.335) | **126.129** | 8.40% | 213.098 |
| P5 | 2.70% | 71.80% | 212.691 | 51.046 | 161.645 | 22.194 | 52.402 | (5.271) | **136.708** | 8.87% | 215.773 |
| P6 | 1.06% | 72.00% | 219.615 | 52.708 | 166.907 | 22.273 | 57.629 | (2.121) | **133.671** | 8.58% | 210.269 |
| P7 | 0.81% | 72.00% | 219.821 | 52.757 | 167.064 | 22.296 | 62.806 | (1.512) | **128.066** | 8.16% | 204.120 |
| P8 | 0.76% | 72.00% | 219.905 | 52.777 | 167.128 | 22.307 | 66.446 | (1.428) | **124.416** | 7.86% | 197.756 |
| P9 | 0.78% | 72.00% | 221.629 | 53.191 | 168.438 | 22.322 | 70.156 | (1.364) | **121.969** | 7.65% | 191.334 |
| P10 | 0.73% | 72.00% | 224.860 | 53.967 | 170.894 | 22.486 | 71.759 | (1.169) | **122.791** | 7.65% | 176.676 |

### Balance sheet and PV

| P | NWC | Other operating assets | Invested capital | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|
| P1 | (330.602) | 107.509 | 26.907 | 1.092 | 74.686 |
| P2 | (346.628) | 124.633 | 28.005 | 1.192 | 88.154 |
| P3 | (357.597) | 145.633 | 38.036 | 1.302 | 88.684 |
| P4 | (364.932) | 170.545 | 55.613 | 1.421 | 88.733 |
| P5 | (370.203) | 200.753 | 80.550 | 1.552 | 88.080 |
| P6 | (372.324) | 236.109 | 113.785 | 1.695 | 78.875 |
| P7 | (373.836) | 276.619 | 152.783 | 1.850 | 69.208 |
| P8 | (375.264) | 320.758 | 195.495 | 2.021 | 61.576 |
| P9 | (376.628) | 368.592 | 241.964 | 2.206 | 55.284 |
| P10 | (377.798) | 417.865 | 290.067 | 2.409 | 50.973 |

### Partition tests

| P | Non-language DAU/bookings/revenue | Core DAU drawdown | Core booking drawdown | Real yield | O1 | O4 | O2 |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 6.0%/4.0%/3.0% | 0.00% | 0.00% | 8.266 | 0 | 0 | — |
| P2 | 6.5%/4.5%/3.5% | 0.00% | 0.00% | 8.226 | 0 | 0 | — |
| P3 | 7.0%/5.0%/4.0% | 0.00% | 0.00% | 8.196 | 0 | 0 | — |
| P4 | 7.5%/5.5%/4.5% | 0.00% | 0.00% | 8.157 | 0 | 0 | — |
| P5 | 8.0%/6.0%/5.0% | 0.00% | 0.00% | 8.118 | 0 | 0 | — |
| P6 | 8.5%/6.5%/5.5% | 0.00% | 0.64% | 7.998 | 0 | 0 | — |
| P7 | 9.0%/7.0%/6.0% | 0.77% | 1.42% | 7.960 | 0 | 0 | — |
| P8 | 9.5%/7.5%/6.5% | 1.57% | 2.21% | 7.922 | 0 | 0 | — |
| P9 | 10.0%/8.0%/7.0% | 2.39% | 3.04% | 7.884 | 0 | 0 | — |
| P10 | 10.5%/8.5%/7.5% | 3.23% | 3.88% | 7.847 | 0 | 0 | **0** |

O1 fails on subject scale. O4 fails because drawdowns stay below 15% and lack the required rival-cause condition. O2 fails because core DAU, yield, owner cash and owner-cash margin fail their tests. O3 therefore receives the residual.

### Terminal and valuation

| Item | Amount |
|---|---:|
| P11 revenue/growth | 1,646.300 / 2.50% |
| Operating margin/net income | 14.00% / 175.166 |
| D&A/capex/WC investment | 23.048 / 73.553 / (4.015) |
| Reinvestment | 46.489 |
| Owner cash | 128.677 |
| Terminal value | 1,923.426 |
| PV P1–P10/PV terminal | 744.253 / 798.448 |
| Enterprise/excess assets/equity | 1,542.701 / 1,166.559 / 2,709.260 |
| **Per share** | **$53.437** |

Terminal reinvestment is 27.20% of net income, so `2.50% / 27.20% = 9.19%`. No return above `r` is assumed.

## O4 — Franchise erosion

P1–P5 revenue CAGR is **−4.16%**, P6–P10 is **−3.23%**, and P10 owner-cash margin is **0.58%**.

### Drivers and segment revenue

| P/end | MAU | Paid | Paid/MAU | ARPP | Ad yield | DET tests/price | Subscription | Ads | DET | IAP | Other | Revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1/2027 | 143.000 | 12.441 | 8.70% | 80.0 | 0.65 | 0.550/69 | 995.280 | 84.863 | 37.950 | 28.600 | 4.290 | **1,150.983** |
| P2/2028 | 140.000 | 12.040 | 8.60% | 79.8 | 0.64 | 0.540/69 | 960.792 | 81.894 | 37.260 | 27.720 | 4.130 | **1,111.796** |
| P3/2029 | 136.000 | 11.560 | 8.50% | 79.6 | 0.63 | 0.530/69 | 920.176 | 78.397 | 36.570 | 26.656 | 3.944 | **1,065.743** |
| P4/2030 | 132.000 | 11.088 | 8.40% | 79.4 | 0.62 | 0.520/69 | 880.387 | 74.965 | 35.880 | 25.608 | 3.762 | **1,020.603** |
| P5/2031 | 128.000 | 10.624 | 8.30% | 79.2 | 0.61 | 0.510/68 | 841.421 | 71.599 | 34.680 | 24.576 | 3.584 | **975.860** |
| P6/2032 | 124.000 | 10.168 | 8.20% | 79.0 | 0.60 | 0.500/68 | 803.272 | 68.299 | 34.000 | 23.560 | 3.410 | **932.541** |
| P7/2033 | 121.000 | 9.801 | 8.10% | 78.8 | 0.59 | 0.490/68 | 772.319 | 65.607 | 33.320 | 22.748 | 3.267 | **897.261** |
| P8/2034 | 118.000 | 9.440 | 8.00% | 78.6 | 0.58 | 0.480/68 | 741.984 | 62.965 | 32.640 | 21.948 | 3.127 | **862.664** |
| P9/2035 | 116.000 | 9.164 | 7.90% | 78.4 | 0.57 | 0.470/68 | 718.458 | 60.897 | 31.960 | 21.344 | 3.016 | **835.674** |
| P10/2036 | 115.500 | 9.125 | 7.90% | 78.2 | 0.56 | 0.460/68 | 713.536 | 59.570 | 31.280 | 20.790 | 2.888 | **828.064** |

### Income and owner cash

| P | Growth | GM | Operating income | Tax | Net income | D&A | Capex | WC investment | Owner cash | OC margin | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | (4.64%) | 69.00% | 23.020 | 5.525 | 17.495 | 16.114 | 20.718 | 5.602 | **7.289** | 0.63% | 172.648 |
| P2 | (3.40%) | 68.50% | 11.118 | 2.668 | 8.450 | 15.009 | 19.456 | 3.919 | **0.084** | 0.01% | 166.769 |
| P3 | (4.14%) | 68.00% | 0.000 | 0.000 | 0.000 | 13.855 | 18.118 | 4.145 | **(8.408)** | (0.79%) | 157.730 |
| P4 | (4.24%) | 67.50% | 2.041 | 0.490 | 1.551 | 12.758 | 16.840 | 4.063 | **(6.594)** | (0.65%) | 149.008 |
| P5 | (4.38%) | 67.00% | 3.903 | 0.937 | 2.967 | 11.710 | 15.614 | 3.579 | **(4.516)** | (0.46%) | 140.524 |
| P6 | (4.44%) | 66.50% | 5.595 | 1.343 | 4.252 | 10.724 | 13.988 | 3.466 | **(2.477)** | (0.27%) | 132.421 |
| P7 | (3.78%) | 66.00% | 7.178 | 1.723 | 5.455 | 9.870 | 12.562 | 2.470 | **0.294** | 0.03% | 125.617 |
| P8 | (3.86%) | 65.50% | 4.313 | 1.035 | 3.278 | 9.058 | 11.215 | 2.076 | **(0.954)** | (0.11%) | 116.460 |
| P9 | (3.13%) | 65.00% | 8.357 | 2.006 | 6.351 | 8.357 | 10.028 | 1.349 | **3.330** | 0.40% | 108.638 |
| P10 | (0.91%) | 65.00% | 8.281 | 1.987 | 6.293 | 8.281 | 9.369 | 0.381 | **4.825** | 0.58% | 99.368 |

### Balance sheet and PV

| P | NWC | Other operating assets | Invested capital | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|
| P1 | (316.584) | 98.850 | 32.266 | 1.092 | 6.676 |
| P2 | (312.666) | 103.297 | 40.631 | 1.192 | 0.070 |
| P3 | (308.521) | 107.560 | 49.039 | 1.302 | (6.459) |
| P4 | (304.458) | 111.643 | 57.184 | 1.421 | (4.639) |
| P5 | (300.879) | 115.546 | 64.667 | 1.552 | (2.910) |
| P6 | (297.413) | 118.810 | 71.397 | 1.695 | (1.462) |
| P7 | (294.944) | 121.502 | 76.558 | 1.850 | 0.159 |
| P8 | (292.868) | 123.658 | 80.790 | 2.021 | (0.472) |
| P9 | (291.518) | 125.330 | 83.811 | 2.206 | 1.510 |
| P10 | (291.138) | 126.418 | 85.280 | 2.409 | 2.003 |

Negative owner cash is funded by owners at `r`, without changing the share count.

### Partition tests

| P | Core DAU drawdown | Core booking drawdown | Rival-cause flag | O1 | O4 | O2 |
|---|---:|---:|---:|---:|---:|---:|
| P1 | 2.56% | 1.65% | 1 | 0 | 0 | — |
| P2 | 6.98% | 5.27% | 1 | 0 | 0 | — |
| P3 | 11.96% | 9.47% | 1 | 0 | 0 | — |
| P4 | 17.92% | 13.57% | 1 | 0 | 0 | — |
| P5 | 23.68% | 17.58% | 1 | 0 | 0 | — |
| P6 | 29.23% | 21.49% | 1 | 0 | 0 | — |
| P7 | 34.04% | 24.68% | 1 | 0 | **1** | — |
| P8 | 38.69% | 27.80% | 1 | 0 | **1** | — |
| P9 | 42.69% | 30.24% | 1 | 0 | **1** | — |
| P10 | 45.89% | 30.87% | 1 | 0 | **1** | 0 |

The rolling O4 test passes from P7 through P10, and neither core measure approaches the within-5%-of-peak recovery condition.

### Terminal and valuation

| Item | Amount |
|---|---:|
| P11 revenue/growth | 836.344 / 1.00% |
| Operating margin/net income | 1.00% / 6.356 |
| D&A/capex/WC investment | 8.363 / 9.462 / (0.414) |
| Reinvestment | 0.685 |
| Owner cash | 5.671 |
| Terminal value | 69.248 |
| PV P1–P10/PV terminal | (5.524) / 28.746 |
| Enterprise/excess assets/equity | 23.222 / 1,166.559 / 1,189.781 |
| **Per share** | **$23.467** |

Terminal reinvestment is 10.88% of net income, implying RONIC of **9.19%**, equal to `r`.

## O5 — Wind-down

The catastrophic mechanism begins in P1 and creditor-led liquidation occurs in P2.

| P/end | Status | Revenue | Net income | D&A | Capex | WC investment | Owner cash | Event | Senior claims |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1/2027 | Going concern | 934.310 | (95.000) | 12.000 | 25.000 | 12.000 | **(120.000)** | 0 | 0 |
| P2/2028 | Liquidation | 400.000 | (215.000) | 8.000 | 15.000 | 28.000 | **(250.000)** | **1** | **700.000** |
| P3–P10 | Ceased | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 700.000 |

### Recovery

| Recovery item at P2 | Amount |
|---|---:|
| June 30 unrestricted cash and investments | 1,416.559 F |
| Liabilities and wind-down claims | (700.000) J |
| Liquidation, legal, impairment and administrative reserve | (416.559) J |
| **Common recovery** | **300.000 J** |

```text
PV pre-event owner cash = -120 / 1.0919 - 250 / 1.0919²
                        = -319.589

PV common recovery      = 300 / 1.0919²
                        = 251.626

Unfloored equity value  = -67.963
Unfloored per share     = -$1.340
Reported per share      = max(0, -$1.340)
                        = $0.000
```

The equity floor binds. The $300 million recovery is a judgment, not a sourced liquidation appraisal.

## Terminal fade and sensitivity

| Outcome | Terminal growth | P10 OC margin | Reinvestment rate | Implied RONIC | `r` | Structural-moat support |
|---|---:|---:|---:|---:|---:|---|
| O1 | 3.00% | 19.04% | 10.20% | 29.40% | 9.19% | Brand/trust and progress/habit switching costs |
| O2 | 3.00% | 17.01% | 9.31% | 32.21% | 9.19% | Brand/trust and progress/habit switching costs |
| O3 | 2.50% | 7.65% | 27.20% | 9.19% | 9.19% | None required |
| O4 | 1.00% | 0.58% | 10.88% | 9.19% | 9.19% | None; moats eroded |
| O5 | — | — | — | — | 9.19% | No terminal value |

| Outcome | $/share at 8.19% | Central 9.19% | $/share at 10.19% | P5 ratios held through P10 |
|---|---:|---:|---:|---:|
| O1 | 259.837 | **215.497** | 183.788 | 216.135 |
| O2 | 176.038 | **148.176** | 128.211 | 145.553 |
| O3 | 58.694 | **53.437** | 49.537 | 58.253 |
| O4 | 23.604 | **23.467** | 23.366 | 22.657 |
| O5 | 0.000 | **0.000** | 0.000 | — |

## Limitations

- Duolingo does not disclose subject revenue, subject bookings, or regular subject DAUs. O1’s subject ledger is a forecast judgment defining what the company’s internal results would need to show.
- Average subscribers, ARPP, ad yield, DET volume, and IAP yield are modeled from Q2 totals; family plans and cohort churn make paid/MAU imperfect.
- The operating balance sheet is a valuation roll-forward, not a complete GAAP balance-sheet forecast.
- The 24% tax rate excludes the 2025 valuation-allowance release and future discrete SBC tax effects.
- Q3 2026 results were scheduled after the valuation date and are not used.
- The June 30 excess-asset balance has a date mismatch because the September balance sheet and Animade consideration were unavailable.
- O1 and O2 terminal RONIC is high partly because R&D and SBC are expensed and subscription working capital is negative. Only the named structural moats support those excess returns.

## Sources

All sources were retrieved October 27, 2026.

- [SEC, Duolingo Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053603/duol-20260630.htm), cover; pp. 5–9, 15–20 and 22–34.
- [Duolingo Q2 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053299/q2fy26duolingo6-30x26share.htm), pp. 3–11.
- [SEC, Duolingo 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm), pp. 17–18, 26–27, 76 and 83–87; Notes 6, 7 and 10.
- [SEC, Duolingo 2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000156208825000042/duol-20241231.htm), pp. 62 and 82–86.
- [SEC, Duolingo 2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000156208823000052/duol-20221231.htm), financial statements and notes.
- [Duolingo Q4/FY2025 shareholder letter](https://duolingo.gcs-web.com/static-files/4e5b1c62-7afd-4a48-b5bf-b91000fe12f2), pp. 8–10.
- [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), October 27, 2026 row, 10-year column.
- [Aswath Damodaran, implied ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), October 1, 2026 TTM adjusted-payout ERP.
- [Duolingo English Test, current price](https://blog.englishtest.duolingo.com/duolingo-english-test-readiness/).

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Forward DCF built from the retained mechanism | O1 | 0.15 → 0.15 | n/a → **$215.497** |
| Forward DCF built from the retained mechanism | O2 | 0.46 → 0.46 | n/a → **$148.176** |
| Forward DCF built from the retained mechanism | O3 | 0.27 → 0.27 | n/a → **$53.437** |
| Forward DCF built from the retained mechanism | O4 | 0.11 → 0.11 | n/a → **$23.467** |
| Liquidation/recovery modeled; equity floor binds | O5 | 0.01 → 0.01 | n/a → **$0.000** |

| Outcome table: ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Learning platform | 0.15 | **$215.497** |
| O2 | Language compounder | 0.46 | **$148.176** |
| O3 | Reach ceiling | 0.27 | **$53.437** |
| O4 | Franchise erosion | 0.11 | **$23.467** |
| O5 | Wind-down | 0.01 | **$0.000** |
| **Probability-weighted scenario value** |  | **1.00** | **$117.495** |