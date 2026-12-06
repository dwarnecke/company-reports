# SFM refutation — corrected research and model

The probability-weighted scenario value falls from **$54.68 to $50.52 per share**. The main error was the revenue engine: it credited every new store immediately with the chain-wide average sales rate even though management targets only $13 million of first-year sales and four years of maturation. Three smaller timing and tax corrections partly offset that reduction.

The original DCF arithmetic itself reproduces exactly. The changes arise from incorrect or incomplete inputs and disclosures, not discount-factor arithmetic.

All amounts are USD millions except per-share values, percentages and store counts. Facts, derived amounts and judgments are identified below.

## Findings

### R1 — new stores were modeled at mature-chain productivity

The original engine calculated revenue from average store count multiplied by chain-average AUV. Its FY2026 normalized AUV was approximately **$18.44 million**, and therefore a newly opened store effectively received that productivity immediately.

Management’s July investor presentation instead states:

- approximately **$13 million first-year sales**;
- **20%–25% cumulative growth over the next four years**;
- approximately **8% year-five store EBITDA margin**; and
- approximately **$3.8 million cash investment per store**.

That produces only $15.60–$16.25 million of year-five sales before later comparable-store growth, materially below the chain average. The old method therefore overstated O1–O3 growth and obscured the maturation embedded in older cohorts. [Sprouts Farmers Market, “Investor Presentation,” July 2026, slides 14–16](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000036/sfm-ex993.htm).

I replaced the aggregate calculation with explicit store vintages:

- filed gross openings of 16, 30, 33, 37 and an inferred 43 for FY2022–FY2026;
- a calibrated pre-2022 core;
- $13 million first-year sales and 22.5% four-year maturation in O1–O3;
- $11.05 million first-year sales and 10% maturation in O4, a judgment consistent with that outcome’s failed-cohort mechanism; and
- each outcome’s comparable-sales path only after the relevant maturation period.

This is a confirmed assumption defect. Its weighted effect is **–$3.89 per share**. O4 moves upward by $0.35 because explicit maturation of existing young stores more than offsets its lower future-cohort assumptions.

### R2 — period-one working capital began from the wrong date

Period one begins November 15, 2026, but the model applied its working-capital factor to the change from the September 27 reported TTM revenue. I rolled revenue forward seven weeks:

\[
9{,}108.394 + 1{,}207.560 - (2{,}148.691 \times 7/13)
= 9{,}158.967
\]

The $1,207.560 addition is half of the guided 14-week fourth quarter; the removed amount is seven-thirteenths of FY2025’s fourth quarter. This correction increases the weighted value by **$0.04 per share**.

### R3 — shares and excess cash used inconsistent dates

The model used:

- September 27 cash of $228.664 million; but
- October 26 cover-page shares outstanding, which already reflected a known post-quarter repurchase.

The 10-Q discloses that Sprouts repurchased approximately 0.5 million shares for **$30 million**, excluding excise tax, between September 27 and October 26. Once the October 26 share count is used, that known cash expenditure must also be removed. [Sprouts Farmers Market, Q3 2026 Form 10-Q, cover, balance sheet and Note 7](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm).

Corrected excess assets are:

\[
228.664 - 125.000\text{ minimum operating cash} - 30.000
= 73.664
\]

The $125 million minimum remains the research-stage judgment. The undisclosed excise-tax amount is not estimated. The correction is **–$0.323378 per share** in every outcome.

### R4 — O4 discarded a usable tax loss

O4 produces a $49.739 million period-one pretax loss, but the model charged tax on all $83.720 million of period-two pretax income. Section 172 permits post-2017 NOLs to be carried forward; the deduction is generally limited to 80% of taxable income. Here, the $49.739 million loss is below 80% of period-two taxable income and can therefore be fully used. [U.S. Government Publishing Office, 26 U.S.C. §172(a)(2) and (b)(1)(A)](https://www.govinfo.gov/content/pkg/USCODE-2024-title26/pdf/USCODE-2024-title26-subtitleA-chap1-subchapB-partVI-sec172.pdf).

Recognizing the carryforward adds **$0.11 to O4** and **$0.01 to the weighted value**. The effect is an estimate because valuation periods do not coincide exactly with Sprouts’ fiscal tax years.

### R5 — TTM owner cash omitted operating-lease and other operating timing

The original TTM bridge was arithmetically correct for its stated inputs, but incomplete. Net income contains straight-line lease expense, so the indirect cash-flow reconciliation’s operating-lease asset amortization and lease-liability cash movement must be included together to reach cash rent.

Derived TTM corrections are:

- operating-lease asset amortization:  
  $146.599 + $121.171 − $107.866 = **$159.904**;
- operating-lease liability cash effect:  
  $(166.206) + $(102.885) − $(123.680) = **$(145.411)**;
- net lease timing: **+$14.493**;
- other operating assets and long-term liabilities: **+$2.342**.

Corrected TTM owner cash is therefore **$287.156 million**, or **3.153% of revenue**, versus $270.321 million and 2.968% previously. [Sprouts FY2025 Form 10-K, Consolidated Statements of Cash Flows, p. 58](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm); [Q3 2026 Form 10-Q, Consolidated Statements of Cash Flows, p. 7](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm).

I applied this to the reported baseline. I did not force it into the DCF because future cash rent, straight-line expense and lease commencements are not disclosed by outcome. A supported per-share effect cannot be computed without inventing a lease schedule.

### R6 — the reported terminal return used the wrong numerator

The model’s “balance-sheet return” disclosure used net-income growth rather than NOPAT growth. Recomputed terminal incremental returns on operating capital are:

| Outcome | Terminal NOPAT return on new capital | Hurdle |
|---|---:|---:|
| O1 | 8.675% | 9.560% |
| O2 | 8.691% | 9.560% |
| O3 | 8.702% | 9.560% |
| O4 | 8.671% | 9.560% |

The same values result from the change in the operating invested-capital roll because its change equals net investment. All are below `r`; therefore no terminal excess return depends on a moat. The correction changes disclosure, not value.

### R7 — the model did not contain a full balance sheet

The schedules rolled:

- PP&E;
- operating working capital;
- constant other operating capital;
- invested capital; and
- financing debt.

They did not separately roll cash, lease assets and liabilities, retained earnings, equity or all other assets and liabilities. The model’s identities pass, but calling this a complete balance sheet was incorrect. It is now labeled a **net operating-capital roll**. The disclosure correction has no value effect.

### R8 — a later pleading appears in outside docket metadata

Outside docket indices now identify an amended complaint filed November 10, 2026, document 37, in the securities case. The actual pleading was not available for review, so its allegations, class scope and claimed damages could not be verified. The Q3 filing still says a loss cannot be estimated.

This corrects the prior statement that no later pleading had been identified, but it does not support a probability or value change. The lead remains unresolved. [DocketNexus, Sprouts Farmers Market docket activity, event dated November 10, 2026](https://docketnexus.com/party/sprouts-farmers-market-inc/?activity=all) (outside, non-primary source).

### R9 — most of the financing rate is undisclosed

The opening financing balance is $133.086 million, of which $118.555 million is a finance obligation. Note 4 lists no contractual rate for that obligation. The model’s opening 7.6% rate was taken from lease information and applied to the entire balance.

That is weak evidence, but no primary source supplies a better replacement rate. The $600 million revolver was undrawn and carried SOFR plus 0.95% at the reported leverage, but that is not necessarily the finance obligation’s rate. The finding remains unresolved and unapplied rather than replacing one unsupported estimate with another. [Q3 2026 Form 10-Q, Note 4](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm).

## Outcome, probability and moat challenge

The outcomes remain distinct mechanisms:

- O1 requires a measurable loyalty, personalization and retail-media contribution.
- O2 is unit-led expansion without a loyalty moat.
- O3 requires permanent price investment to restore traffic, with a corresponding margin transfer.
- O4 represents failure of the traffic intervention spreading into new-store cohorts and forcing retrenchment.

O2 and O3 can produce similar revenue in individual years, but their causal mechanisms and observable evidence differ: new-store resilience versus price-funded traffic recovery. O4 is an operating retrenchment, not a default tail. The cash balance, undrawn revolver and positive later owner cash do not support adding a restructuring or liquidation outcome.

The probabilities remain **20% / 40% / 30% / 10%**. The new-store modeling correction changes the economics within each outcome, not the evidence supporting their relative probabilities.

The research-stage classification of **no established moat** also survives review:

- no exclusive assortment, supplier access or distribution channel was found;
- loyalty has not demonstrated captive demand or inaccessible data advantage;
- private label and the smaller prototype remain product or process merits;
- large competitors possess greater purchasing and logistics scale; and
- new-store return targets are management targets, not barriers.

Competitive erosion channels remain customer price sensitivity, rival imitation, supplier concentration, broader rival scale, food-safety and shrink execution, and failure of loyalty to generate incremental contribution. Because corrected terminal NOPAT returns are below `r`, no reportable segment needs a moat to support the terminal calculation.

## Evidence record

All sources were retrieved November 15, 2026, at approximately 02:54 CST.

| Publisher and document | Precise locator | Use |
|---|---|---|
| [SEC/Sprouts, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm) | Cover; pp. 4–7; Notes 4, 5 and 7; MD&A pp. 22–32 | Shares, cash, debt, financial statements, repurchase, store count, capex and operating evidence |
| [SEC/Sprouts, FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm) | Statements of income and cash flows; p. 58; store-opening table | Annual baseline, lease reconciliation and historical cohorts |
| [SEC/Sprouts, Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000037/sfm-20260628.htm) | Statements of income and cash flows | Standalone Q3 capex and D&A run-rate derivation |
| [SEC/Sprouts, July 2026 investor presentation](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000036/sfm-ex993.htm) | Slides 14–16 and 22 | New-store maturation, cash investment and loyalty claims |
| [SEC/Sprouts, Q3 2026 earnings presentation](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000059/sfm-ex992.htm) | Slide 10 | FY2026 guidance and 53rd-week contribution |
| [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | November 13, 2026 row, 10-year column | 5.15% Treasury rate |
| [Aswath Damodaran, Data Update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | November 1, 2026 implied ERP paragraph | 4.41% trailing-12-month adjusted-payout ERP |
| [GPO, 26 U.S.C. §172](https://www.govinfo.gov/content/pkg/USCODE-2024-title26/pdf/USCODE-2024-title26-subtitleA-chap1-subchapB-partVI-sec172.pdf) | §172(a)(2), (b)(1)(A) | O4 loss carryforward |
| [DocketNexus, Sprouts docket activity](https://docketnexus.com/party/sprouts-farmers-market-inc/?activity=all) | November 10, 2026, document 37 | Unverified outside lead concerning amended complaint |

No period exists after the November 15 valuation date. The latest financial filing reviewed remains the Q3 Form 10-Q filed October 28, 2026.

## Constants and baseline

**Constants:** `r = 5.15% Treasury (November 13, 2026) + 4.41% ERP (November 1, 2026) = 9.56%`; valuation date **November 15, 2026**; security **Sprouts Farmers Market, Inc. common stock, ticker SFM, Nasdaq Global Select Market**; diluted shares **92.770635 million**; corrected excess assets **$73.664 million**; opening financing debt **$133.086 million**; opening operating invested capital **$1,558.750 million**; `L = 8.537995%`. Schedule units are USD millions.

Diluted shares are derived as 92.232635 million October 26 shares plus 0.538 million Q3 award dilution. Shares are held constant.

### TTM recheck

| Line | FY2025 | 39 weeks 2026 | 39 weeks 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 8,806.159 | 6,959.703 | 6,657.468 | **9,108.394** |
| Net income attributable to common | 523.670 | 406.340 | 433.845 | **496.165** |
| D&A | 157.722 | 137.671 | 116.003 | **179.390** |
| Cash capex | 248.267 | 284.210 | 176.081 | **356.396** |
| Working-capital investment | (14.591) | 39.365 | (23.242) | **48.016** |
| Finance-principal repayment | 1.017 | 0.598 | 0.793 | **0.822** |
| Lease timing adjustment | — | — | — | **14.493** |
| Other operating adjustment | — | — | — | **2.342** |

Corrected owner cash:

\[
496.165 + 179.390 - 356.396 - 48.016 - 0.822
+ 14.493 + 2.342
= \mathbf{287.156}
\]

SBC remains expensed inside net income and is not added back.

## Period-one tests

The latest-quarter annualized run rates are:

- revenue: $2,304.720 × 4 = **$9,218.880**;
- EBIT margin: $152.785 / $2,304.720 = **6.63%**;
- cash capex: ($284.210 − $189.907) × 4 = **$377.212**;
- D&A: ($137.671 − $89.951) × 4 = **$190.880**; and
- tax rate: $37.945 / $151.366 = **25.07%**.

| Outcome | P1 revenue / difference from run rate | P1 EBIT margin / difference | P1 capex / difference | P1 D&A / difference | P1 cash tax |
|---|---:|---:|---:|---:|---:|
| O1 | 9,889.43 / +7.27% | 5.25% / −20.85% | 349.06 / −7.46% | 199.33 / +4.43% | 25% |
| O2 | 9,733.99 / +5.59% | 5.07% / −23.56% | 326.10 / −13.55% | 196.22 / +2.80% | 25% |
| O3 | 9,583.29 / +3.95% | 4.63% / −30.21% | 287.18 / −23.87% | 193.21 / +1.22% | 25% |
| O4 | 9,306.69 / +0.95% | (0.43)% / not meaningful | 205.43 / −45.54% | 195.78 / +2.57% | zero on loss |

There is no company guide for the full twelve months ending November 15, 2027. Each outcome includes the same $1,207.560 million guided seven-week FY2026 stub.

The margin deviations are intentional outcome assumptions: affordability investment depresses O1–O3 relative to Q3, while O4 includes an initial retrenchment charge. Lower O2–O4 capex reflects slower openings after the guided FY2026 stub; O1 remains closest to management’s approximately 10% unit-growth ambition. D&A remains within 5% of the run rate in every outcome.

### Period-one owner-cash bridges

| Outcome | Net income | + D&A | − Capex | − Working capital | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 381.57 | 199.33 | (349.06) | (73.05) | 19.02 | **177.81** |
| O2 | 362.36 | 196.22 | (326.10) | (57.50) | 16.00 | **190.98** |
| O3 | 324.97 | 193.21 | (287.18) | (33.95) | 10.92 | **207.97** |
| O4 | (49.74) | 195.78 | (205.43) | (7.39) | 1.46 | **(65.33)** |

## Corrected annual schedules

### O1 — Engagement Flywheel

| Period | End date | Revenue | EBIT | Interest | Cash tax | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 9,889.43 | 518.87 | 10.11 | 127.19 | 381.57 | 199.33 | 349.06 | 73.05 | 19.02 | **177.81** |
| 2 | 2028-11-15 | 10,935.72 | 678.01 | 11.03 | 166.75 | 500.24 | 218.71 | 415.56 | 104.63 | 25.74 | **224.51** |
| 3 | 2029-11-15 | 12,073.13 | 820.97 | 12.27 | 202.18 | 606.53 | 235.43 | 446.71 | 113.74 | 27.75 | **309.26** |
| 4 | 2030-11-15 | 13,289.11 | 956.82 | 13.36 | 235.86 | 707.59 | 252.49 | 478.41 | 121.60 | 29.67 | **389.75** |
| 5 | 2031-11-15 | 14,538.29 | 1,075.83 | 14.35 | 265.37 | 796.11 | 268.96 | 508.84 | 124.92 | 31.15 | **462.46** |
| 6 | 2032-11-15 | 15,795.57 | 1,137.28 | 15.45 | 280.46 | 841.37 | 287.48 | 537.05 | 125.73 | 32.04 | **498.12** |
| 7 | 2033-11-15 | 17,028.71 | 1,174.98 | 16.42 | 289.64 | 868.92 | 306.52 | 561.95 | 123.31 | 32.34 | **522.52** |
| 8 | 2034-11-15 | 18,197.55 | 1,201.04 | 17.20 | 295.96 | 887.88 | 323.92 | 582.32 | 116.88 | 32.04 | **544.63** |
| 9 | 2035-11-15 | 19,162.32 | 1,207.23 | 18.14 | 297.27 | 891.81 | 337.26 | 594.03 | 96.48 | 30.16 | **568.72** |
| 10 | 2036-11-15 | 19,887.93 | 1,193.28 | 19.06 | 293.55 | 880.66 | 348.04 | 596.64 | 72.56 | 27.42 | **586.92** |

### O2 — Store Resilience

| Period | End date | Revenue | EBIT | Interest | Cash tax | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 9,733.99 | 493.27 | 10.11 | 120.79 | 362.36 | 196.22 | 326.10 | 57.50 | 16.00 | **190.98** |
| 2 | 2028-11-15 | 10,525.05 | 589.40 | 10.81 | 144.65 | 433.95 | 210.50 | 378.90 | 79.11 | 21.13 | **207.57** |
| 3 | 2029-11-15 | 11,399.05 | 683.94 | 11.74 | 168.05 | 504.15 | 222.28 | 398.97 | 87.40 | 22.55 | **262.61** |
| 4 | 2030-11-15 | 12,320.79 | 763.89 | 12.53 | 187.84 | 563.52 | 234.09 | 418.91 | 92.17 | 23.65 | **310.18** |
| 5 | 2031-11-15 | 13,279.65 | 836.62 | 13.20 | 205.85 | 617.56 | 245.67 | 438.23 | 95.89 | 24.63 | **353.75** |
| 6 | 2032-11-15 | 14,245.75 | 868.99 | 13.98 | 213.75 | 641.26 | 259.27 | 455.86 | 96.61 | 25.03 | **373.09** |
| 7 | 2033-11-15 | 15,172.08 | 895.15 | 14.63 | 220.13 | 660.39 | 273.10 | 470.33 | 92.63 | 24.75 | **395.27** |
| 8 | 2034-11-15 | 16,020.97 | 913.20 | 15.12 | 224.52 | 673.55 | 285.17 | 480.63 | 84.89 | 23.94 | **417.15** |
| 9 | 2035-11-15 | 16,764.42 | 922.04 | 15.74 | 226.58 | 679.73 | 295.05 | 494.55 | 74.35 | 23.38 | **429.27** |
| 10 | 2036-11-15 | 17,391.57 | 921.75 | 16.40 | 226.34 | 679.02 | 304.35 | 504.36 | 62.71 | 22.43 | **438.73** |

### O3 — Margin Repair

| Period | End date | Revenue | EBIT | Interest | Cash tax | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 9,583.29 | 443.40 | 10.11 | 108.32 | 324.97 | 193.21 | 287.18 | 33.95 | 10.92 | **207.97** |
| 2 | 2028-11-15 | 10,129.94 | 506.50 | 10.44 | 124.01 | 372.04 | 202.60 | 324.16 | 43.73 | 14.11 | **220.86** |
| 3 | 2029-11-15 | 10,742.68 | 558.62 | 10.91 | 136.93 | 410.78 | 212.71 | 333.02 | 49.02 | 14.46 | **255.90** |
| 4 | 2030-11-15 | 11,400.06 | 615.60 | 11.22 | 151.10 | 453.29 | 222.30 | 342.00 | 52.59 | 14.71 | **295.71** |
| 5 | 2031-11-15 | 12,055.94 | 663.08 | 11.42 | 162.91 | 488.74 | 231.47 | 349.62 | 52.47 | 14.57 | **332.69** |
| 6 | 2032-11-15 | 12,667.17 | 671.36 | 11.71 | 164.91 | 494.74 | 240.68 | 361.01 | 48.90 | 14.45 | **339.95** |
| 7 | 2033-11-15 | 13,217.28 | 674.08 | 11.90 | 165.55 | 496.64 | 248.48 | 370.08 | 44.01 | 14.14 | **345.17** |
| 8 | 2034-11-15 | 13,711.59 | 671.87 | 11.98 | 164.97 | 494.91 | 253.66 | 377.07 | 39.54 | 13.91 | **345.88** |
| 9 | 2035-11-15 | 14,132.14 | 664.21 | 12.22 | 163.00 | 488.99 | 257.20 | 381.57 | 33.64 | 13.49 | **344.48** |
| 10 | 2036-11-15 | 14,480.73 | 651.63 | 12.51 | 159.78 | 479.35 | 260.65 | 390.98 | 27.89 | 13.51 | **334.64** |

### O4 — Format Retrenchment

| Period | End date | Revenue | EBIT | Interest | Cash tax | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 9,306.69 | (39.62) | 10.11 | — | (49.74) | 195.78 | 205.43 | 7.39 | 1.46 | **(65.33)** |
| 2 | 2028-11-15 | 9,347.44 | 93.47 | 9.75 | 8.50 | 75.22 | 214.99 | 168.25 | 2.04 | (3.82) | **116.11** |
| 3 | 2029-11-15 | 9,308.84 | 186.18 | 9.02 | 44.29 | 132.87 | 214.10 | 139.63 | (1.93) | (6.52) | **202.75** |
| 4 | 2030-11-15 | 9,268.91 | 259.53 | 8.07 | 62.86 | 188.59 | 203.92 | 157.57 | (2.00) | (4.13) | **232.81** |
| 5 | 2031-11-15 | 9,286.01 | 325.01 | 7.32 | 79.42 | 238.26 | 195.01 | 185.72 | 0.85 | (0.72) | **245.98** |
| 6 | 2032-11-15 | 9,395.16 | 357.02 | 6.92 | 87.52 | 262.57 | 192.60 | 206.69 | 5.46 | 1.67 | **244.69** |
| 7 | 2033-11-15 | 9,554.57 | 382.18 | 6.66 | 93.88 | 281.64 | 191.09 | 229.31 | 7.97 | 3.94 | **239.40** |
| 8 | 2034-11-15 | 9,731.23 | 398.98 | 6.50 | 98.12 | 294.36 | 191.71 | 248.15 | 8.83 | 5.57 | **234.66** |
| 9 | 2035-11-15 | 9,901.41 | 415.86 | 6.53 | 102.33 | 307.00 | 191.10 | 262.39 | 8.51 | 6.81 | **234.01** |
| 10 | 2036-11-15 | 10,058.45 | 422.45 | 6.66 | 103.95 | 311.84 | 191.11 | 271.58 | 7.85 | 7.54 | **231.07** |

## Terminal and valuation checks

| Outcome | Terminal revenue | EBIT margin | D&A | Capex | WC investment | Net investment | Owner cash | NOPAT RONIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 20,385.13 | 6.00% | 356.74 | 564.93 | 49.72 | 257.91 | 666.15 | 8.675% |
| O2 | 17,826.36 | 5.30% | 311.96 | 467.33 | 43.48 | 198.85 | 513.61 | 8.691% |
| O3 | 14,842.75 | 4.50% | 267.17 | 378.61 | 28.96 | 140.41 | 362.65 | 8.702% |
| O4 | 10,309.91 | 4.20% | 195.89 | 274.66 | 12.57 | 91.35 | 235.94 | 8.671% |

Terminal growth remains 2.5%. Terminal owner reinvestment is set so the implied equity return on new capital equals `r`; after grossing up for `L`, the NOPAT return measured on total new operating capital is below `r`.

| Outcome | PV of periods 1–10 | Terminal value at P10 | PV of terminal | Excess assets | Equity value | Per share | Net borrowing zero | Hold P5 ratios |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2,459.68 | 9,435.55 | 3,786.58 | 73.66 | 6,319.92 | **68.12** | 66.99 | 82.08 |
| O2 | 1,976.39 | 7,274.92 | 2,919.50 | 73.66 | 4,969.55 | **53.57** | 52.66 | 60.51 |
| O3 | 1,815.50 | 5,136.74 | 2,061.42 | 73.66 | 3,950.59 | **42.58** | 42.03 | 51.22 |
| O4 | 1,085.16 | 3,341.96 | 1,341.16 | 73.66 | 2,499.98 | **26.95** | 26.93 | 28.11 |
| Probability-weighted | — | — | — | — | — | **50.52** | — | **58.80** |

“Holding P5 ratios” freezes the period-five unit growth, comps, margins, D&A and capex assumptions through period ten and into the terminal year. It is a sensitivity, not a corrected forecast. O4’s version remains economically unreliable because frozen capex falls below D&A while growth remains positive.

## Arithmetic reproduction

Using the original model’s stated assumptions, I independently reproduced:

| Outcome | Published model | Independent reproduction | Difference |
|---|---:|---:|---:|
| O1 | 77.85 | 77.852706 | $0.00 |
| O2 | 57.66 | 57.660669 | $0.00 |
| O3 | 44.56 | 44.560365 | $0.00 |
| O4 | 26.78 | 26.782058 | $0.00 |
| Weighted | 54.68 | 54.681124 | $0.00 |

The probability total is exactly 1. The repeated-decimal discount factors, owner-cash bridges, debt roll and operating-capital identities all pass.

Reproducible workings: [04-refute-dcf.ps1](C:/Users/Dylan/projects/company-reports/SFM/SFM-20261115T074405Z-cc6d/workings/04-refute-dcf.ps1), SHA-256 `AF7A277978741A139D8FC81EFD194FE6F5E49E8120743F4287C56188C7397951`. The script begins with all inputs, uses `[decimal]` arithmetic and prints `ALL_CONTROLS=PASS`.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | Aggregate AUV gave new stores mature productivity immediately, contrary to management’s $13m first-year sales and 20%–25% four-year maturation targets. Replace with explicit vintages. | Confirmed | Yes | O1 **−$9.45**, O2 **−$3.82**, O3 **−$1.69**, O4 **+$0.35**; weighted **−$3.89**, estimates |
| R2 | Calculation error | P1 working capital began from Sep. 27 TTM revenue rather than estimated Nov. 15 TTM revenue of $9,158.967m. | Confirmed | Yes | O1 **+$0.05**, O2 **+$0.05**, O3 **+$0.04**, O4 **+$0.02**; weighted **+$0.04**, estimates |
| R3 | Calculation error | Oct. 26 shares incorporated a disclosed $30m post-quarter repurchase, but excess cash remained at Sep. 27. | Confirmed | Yes | **−$0.32** each outcome and weighted; exact before undisclosed excise tax |
| R4 | Calculation error | O4 failed to carry its P1 tax loss into P2 despite §172. | Confirmed | Yes | O1–O3 **$0.00**; O4 **+$0.11**; weighted **+$0.01**, estimates |
| R5 | Calculation error | TTM owner cash omitted +$14.493m lease timing and +$2.342m other operating timing; baseline rises $270.321m→$287.156m. | Confirmed | Yes, baseline only | Cannot compute by outcome: future lease expense, cash rent and commencements are not disclosed |
| R6 | Calculation error | Terminal return disclosure used net income rather than NOPAT. Correct NOPAT RONIC is 8.67%–8.70%, below `r`. | Confirmed | Yes, disclosure | **$0.00** all outcomes and weighted |
| R7 | Assumption | The schedule was labeled a full balance sheet but only rolls net operating capital and debt. | Confirmed | Yes, disclosure | **$0.00** all outcomes and weighted |
| R8 | Outside discrepancy | Outside docket metadata identifies a Nov. 10 amended complaint, but the pleading and damages could not be inspected. | Unresolved | No | Cannot compute; no verified allegations, damages or accounting estimate |
| R9 | Assumption | The 7.6% opening debt rate is not directly supported for the $118.555m finance obligation; Note 4 reports no rate. | Unresolved | No | Cannot compute because a supported replacement rate is unavailable |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Engagement Flywheel | $77.85 | **$68.12** |
| O2 — Store Resilience | $57.66 | **$53.57** |
| O3 — Margin Repair | $44.56 | **$42.58** |
| O4 — Format Retrenchment | $26.78 | **$26.95** |
| Probability-weighted | $54.68 | **$50.52** |

## Change log

Values are sequential, so each row begins from the preceding applied correction.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 20% → 20% | $77.85 → $68.40 |
| R1 | O2 | 40% → 40% | $57.66 → $53.84 |
| R1 | O3 | 30% → 30% | $44.56 → $42.87 |
| R1 | O4 | 10% → 10% | $26.78 → $27.14 |
| R1 | Weighted | 100% → 100% | $54.68 → $50.79 |
| R2 | O1 | 20% → 20% | $68.40 → $68.45 |
| R2 | O2 | 40% → 40% | $53.84 → $53.89 |
| R2 | O3 | 30% → 30% | $42.87 → $42.91 |
| R2 | O4 | 10% → 10% | $27.14 → $27.16 |
| R2 | Weighted | 100% → 100% | $50.79 → $50.83 |
| R3 | O1 | 20% → 20% | $68.45 → $68.12 |
| R3 | O2 | 40% → 40% | $53.89 → $53.57 |
| R3 | O3 | 30% → 30% | $42.91 → $42.58 |
| R3 | O4 | 10% → 10% | $27.16 → $26.84 |
| R3 | Weighted | 100% → 100% | $50.83 → $50.51 |
| R4 | O4 | 10% → 10% | $26.84 → $26.95 |
| R4 | Weighted | 100% → 100% | $50.51 → $50.52 |
| R5 | Baseline | — | TTM owner cash $270.321m → $287.156m; outcome values not computable |
| R6 | All outcomes | Unchanged | No value change; corrected terminal-return disclosure |
| R7 | All outcomes | Unchanged | No value change; relabeled operating-capital roll |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Engagement Flywheel | 20% | **$68.12** |
| O2 | Store Resilience | 40% | **$53.57** |
| O3 | Margin Repair | 30% | **$42.58** |
| O4 | Format Retrenchment | 10% | **$26.95** |
|  | **Probability-weighted scenario value** | **100%** | **$50.52** |