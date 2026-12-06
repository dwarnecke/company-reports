# ADNT — Stage 3: Model

Figures are USD millions except per-share amounts. Forecasts and valuations are derived from sourced facts and stated judgments; negative values are shown in parentheses.

**Constants —** `r = 9.3200% = 4.9100%` nominal 10-year Treasury par yield on 24 November 2026 ([U.S. Treasury, Daily Treasury Par Yield Curve, 11/24/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), retrieved 24 November 2026) `+ 4.4100%` implied U.S. equity-risk premium on 1 November 2026, trailing 12 months with adjusted payout ([Aswath Damodaran, Data Update 1](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP (Nov 1, 2026)” entry, retrieved 24 November 2026); valuation date `24 November 2026`; diluted shares `76.300629m`; excess assets `$60.00m`; debt share `L = 55.3779%`; units USD millions except per share.

## A — Program renewal

Probability retained from Weigh: **0.60**.

Period 1 combines 310 days of FY2027 and 55 days of FY2028. It produces revenue of $14,930.25, modeled adjusted EBITDA including equity income of $921.29, cash tax of $110.04 and capex of $313.36. These fall within management’s FY2027 ranges of $14.8–$15.0 billion revenue, $900–$925 adjusted EBITDA, $105–$115 cash tax and $300–$325 capex. The resulting $141.57 owner cash flow includes $81.45 of modeled net borrowing; owner cash flow before borrowing is $60.12 because this valuation deducts affiliate retention, restructuring cash and minority earnings that company-defined FCF does not present identically.

All forecast figures below are **[D/J]**.

### Revenue and operating-income schedule

“EBIT including equity” equals EBIT from consolidated operations plus equity income and is the numerator used for the displayed operating margin.

| P | Period end | Americas | EMEA | Asia | Eliminations | Revenue | EBIT ex equity | Equity income | EBIT incl. equity |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 7,158.70 | 4,552.32 | 3,293.65 | (74.43) | 14,930.25 | 521.24 | 72.56 | 593.80 |
| 2 | 2028-11-24 | 7,266.08 | 4,506.80 | 3,425.40 | (75.99) | 15,122.29 | 565.86 | 72.59 | 638.44 |
| 3 | 2029-11-24 | 7,411.40 | 4,506.80 | 3,562.42 | (77.40) | 15,403.21 | 606.34 | 72.40 | 678.73 |
| 4 | 2030-11-24 | 7,559.63 | 4,529.33 | 3,687.10 | (78.88) | 15,697.18 | 621.18 | 72.99 | 694.17 |
| 5 | 2031-11-24 | 7,710.82 | 4,574.62 | 3,797.71 | (80.42) | 16,002.74 | 630.39 | 73.61 | 704.00 |
| 6 | 2032-11-24 | 7,865.04 | 4,631.81 | 3,902.15 | (81.99) | 16,317.00 | 635.05 | 74.24 | 709.29 |
| 7 | 2033-11-24 | 8,022.34 | 4,701.28 | 3,999.70 | (83.62) | 16,639.71 | 633.43 | 74.88 | 708.31 |
| 8 | 2034-11-24 | 8,182.79 | 4,783.56 | 4,089.70 | (85.28) | 16,970.76 | 627.97 | 76.37 | 704.34 |
| 9 | 2035-11-24 | 8,346.44 | 4,879.23 | 4,171.49 | (86.99) | 17,310.18 | 620.15 | 77.90 | 698.04 |
| 10 | 2036-11-24 | 8,513.37 | 4,976.81 | 4,254.92 | (88.73) | 17,656.38 | 613.04 | 79.45 | 692.49 |

### Income to common

SBC remains in operating expense and is not added back.

| P | Interest | Financing fees | Cash tax | NCI income | Net income to common | SBC expense |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 182.50 | 14.93 | 110.04 | 79.13 | 207.20 | 32.85 |
| 2 | 188.80 | 15.12 | 102.83 | 78.64 | 253.05 | 33.27 |
| 3 | 190.32 | 15.40 | 108.17 | 78.56 | 286.28 | 33.89 |
| 4 | 191.24 | 15.70 | 109.77 | 78.49 | 298.98 | 34.53 |
| 5 | 192.49 | 16.00 | 109.69 | 78.41 | 307.40 | 35.21 |
| 6 | 193.46 | 16.32 | 108.44 | 78.32 | 312.75 | 35.90 |
| 7 | 194.57 | 16.64 | 105.55 | 78.21 | 313.33 | 36.61 |
| 8 | 195.70 | 16.97 | 103.83 | 78.07 | 309.78 | 37.34 |
| 9 | 196.86 | 17.31 | 101.49 | 77.90 | 304.48 | 38.08 |
| 10 | 198.11 | 17.66 | 99.32 | 79.45 | 297.95 | 38.84 |

### Owner-cash-flow schedule

`Net investment = capex − D&A + working-capital investment + other reinvestment`.

`Owner cash flow = net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 327.49 | 313.36 | 60.07 | 101.14 | 147.09 | 81.45 | 141.57 | 0.914746 | 129.50 |
| 2 | 335.90 | 332.05 | (33.87) | 73.15 | 35.43 | 19.62 | 237.24 | 0.836760 | 198.51 |
| 3 | 341.47 | 345.52 | (25.75) | 43.10 | 21.39 | 11.85 | 276.74 | 0.765422 | 211.82 |
| 4 | 344.75 | 343.88 | (3.15) | 33.25 | 29.24 | 16.19 | 285.93 | 0.700167 | 200.20 |
| 5 | 347.59 | 340.02 | (3.27) | 33.40 | 22.56 | 12.50 | 297.33 | 0.640475 | 190.43 |
| 6 | 349.50 | 337.19 | 4.71 | 33.56 | 25.97 | 14.38 | 301.16 | 0.585871 | 176.44 |
| 7 | 351.35 | 339.02 | 4.84 | 33.72 | 26.23 | 14.52 | 301.63 | 0.535923 | 161.65 |
| 8 | 351.90 | 340.05 | 4.97 | 34.09 | 27.21 | 15.07 | 297.64 | 0.490234 | 145.91 |
| 9 | 351.50 | 341.08 | 5.09 | 34.47 | 29.14 | 16.14 | 291.48 | 0.448439 | 130.71 |
| 10 | 353.91 | 342.86 | 5.19 | 34.86 | 29.00 | 16.06 | 285.01 | 0.410208 | 116.91 |

### Operating balance-sheet roll-forward

Operating cash is held at the opening operating-cash-to-revenue ratio. Excess cash is outside this schedule and added separately to equity value.

| P | Operating cash | Operating assets | Operating liabilities | Net operating capital | Debt incl. pension | NCI capital | Common invested equity | Operating margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 787.46 | 8,740.00 | 4,296.91 | 4,443.09 | 2,506.45 | 381.00 | 1,555.63 | 3.98% |
| 2 | 797.59 | 8,767.47 | 4,343.96 | 4,423.51 | 2,526.07 | 381.00 | 1,516.44 | 4.22% |
| 3 | 812.41 | 8,832.70 | 4,412.79 | 4,419.91 | 2,537.92 | 381.00 | 1,500.99 | 4.41% |
| 4 | 827.91 | 8,918.96 | 4,484.81 | 4,434.15 | 2,554.11 | 381.00 | 1,499.03 | 4.42% |
| 5 | 844.03 | 9,001.38 | 4,559.67 | 4,441.71 | 2,566.61 | 381.00 | 1,494.10 | 4.40% |
| 6 | 860.60 | 9,089.35 | 4,636.67 | 4,452.68 | 2,580.99 | 381.00 | 1,490.69 | 4.35% |
| 7 | 877.62 | 9,179.64 | 4,715.73 | 4,463.91 | 2,595.51 | 381.00 | 1,487.39 | 4.26% |
| 8 | 895.08 | 9,272.95 | 4,796.84 | 4,476.11 | 2,610.58 | 381.00 | 1,484.53 | 4.15% |
| 9 | 912.98 | 9,370.25 | 4,879.99 | 4,490.26 | 2,626.72 | 381.00 | 1,482.54 | 4.03% |
| 10 | 931.24 | 9,469.07 | 4,964.81 | 4,504.26 | 2,642.78 | 381.00 | 1,480.48 | 3.92% |

Every annual balance check was zero to less than $0.000001 million.

### Terminal value and outcome value

Period-11 NOPAT is $550.02. With `g = 2.00%`, `R = r = 9.32%`, 21.4592% of NOPAT is reinvested: $118.03. Period-11 net income to common is $305.95; after net investment and debt financing, owner cash flow is $253.28.

| Component | Value |
|---|---:|
| Terminal value at period 10 | 3,460.18 |
| PV of periods 1–10 | 1,662.10 |
| PV of terminal value | 1,419.39 |
| Excess cash | 60.00 |
| Equity value | 3,141.49 |
| Unfloored value per share | **$41.17** |
| Floored value per share | **$41.17** |

## B — Buyer squeeze

Probability retained from Weigh: **0.35**.

Period-1 revenue of $14,833.62, cash tax of $110.07 and capex of $311.31 remain within guidance. Modeled adjusted EBITDA including equity income is $885.49, below management’s $900–$925 range. That departure is deliberate: B assumes the adverse pricing, mix and program-loss mechanism begins during FY2027 rather than management’s awards and recovery proceeding as planned. Owner cash flow before $94.15 of borrowing is only $1.91.

The operating balance sheet remains positive, so this is modeled as the required going concern. Nevertheless, the owner-cash-flow valuation is negative before applying limited liability. This is a tension in the Weigh-stage outcome rather than grounds to change its probability at this stage.

### Revenue and operating-income schedule

| P | Period end | Americas | EMEA | Asia | Eliminations | Revenue | EBIT ex equity | Equity income | EBIT incl. equity |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 7,115.62 | 4,518.02 | 3,273.92 | (73.94) | 14,833.62 | 486.74 | 69.72 | 556.45 |
| 2 | 2028-11-24 | 6,902.15 | 4,246.94 | 3,273.92 | (72.12) | 14,350.89 | 344.88 | 61.71 | 406.59 |
| 3 | 2029-11-24 | 6,764.11 | 4,034.59 | 3,241.18 | (70.20) | 13,969.68 | 200.24 | 53.08 | 253.33 |
| 4 | 2030-11-24 | 6,696.46 | 3,873.21 | 3,208.77 | (68.89) | 13,709.55 | 73.85 | 45.24 | 119.09 |
| 5 | 2031-11-24 | 6,696.46 | 3,757.01 | 3,208.77 | (68.31) | 13,593.94 | 38.20 | 40.78 | 78.98 |
| 6 | 2032-11-24 | 6,729.95 | 3,681.87 | 3,224.81 | (68.18) | 13,568.45 | 68.64 | 40.71 | 109.35 |
| 7 | 2033-11-24 | 6,797.25 | 3,645.05 | 3,257.06 | (68.50) | 13,630.87 | 109.90 | 40.89 | 150.79 |
| 8 | 2034-11-24 | 6,899.21 | 3,645.05 | 3,305.92 | (69.25) | 13,780.93 | 160.87 | 41.34 | 202.21 |
| 9 | 2035-11-24 | 7,037.19 | 3,681.50 | 3,372.04 | (70.45) | 14,020.28 | 215.51 | 42.06 | 257.57 |
| 10 | 2036-11-24 | 7,177.93 | 3,755.13 | 3,439.48 | (71.86) | 14,300.68 | 261.08 | 42.90 | 303.98 |

### Income to common

| P | Interest | Financing fees | Cash tax | NCI income | Net income to common | SBC expense |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 182.50 | 14.83 | 110.07 | 77.13 | 171.92 | 32.63 |
| 2 | 189.79 | 14.35 | 103.33 | 68.88 | 30.24 | 31.57 |
| 3 | 192.76 | 13.97 | 97.79 | 60.07 | (111.26) | 30.73 |
| 4 | 211.59 | 13.71 | 93.22 | 52.10 | (251.53) | 30.16 |
| 5 | 220.65 | 13.59 | 89.72 | 46.22 | (291.21) | 29.91 |
| 6 | 214.42 | 13.57 | 86.84 | 43.42 | (248.90) | 29.85 |
| 7 | 209.51 | 13.63 | 84.51 | 40.89 | (197.76) | 29.99 |
| 8 | 205.77 | 13.78 | 82.69 | 41.34 | (141.37) | 30.32 |
| 9 | 203.30 | 14.02 | 84.12 | 42.06 | (85.93) | 30.84 |
| 10 | 202.86 | 14.30 | 85.80 | 42.90 | (41.89) | 31.46 |

### Owner-cash-flow schedule

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 329.04 | 311.31 | 80.34 | 107.40 | 170.01 | 94.15 | 96.06 | 0.914746 | 87.87 |
| 2 | 339.42 | 246.16 | 61.13 | 101.60 | 69.47 | 38.47 | (0.76) | 0.836760 | (0.64) |
| 3 | 348.30 | 203.32 | 59.56 | 88.58 | 3.15 | 1.75 | (112.67) | 0.765422 | (86.24) |
| 4 | 358.94 | 181.94 | 32.80 | 75.83 | (68.36) | (37.86) | (221.02) | 0.700167 | (154.75) |
| 5 | 347.15 | 188.98 | (31.23) | 64.27 | (125.13) | (69.29) | (235.37) | 0.640475 | (150.75) |
| 6 | 327.11 | 197.19 | (27.98) | 59.25 | (98.65) | (54.63) | (204.88) | 0.585871 | (120.03) |
| 7 | 312.55 | 208.50 | (25.33) | 54.31 | (75.06) | (41.57) | (164.26) | 0.535923 | (88.03) |
| 8 | 300.59 | 224.57 | (23.21) | 49.47 | (49.76) | (27.56) | (119.17) | 0.490234 | (58.42) |
| 9 | 290.25 | 244.30 | (7.56) | 44.72 | (8.78) | (4.86) | (82.01) | 0.448439 | (36.78) |
| 10 | 283.26 | 265.29 | (7.01) | 45.02 | 20.03 | 11.09 | (50.82) | 0.410208 | (20.85) |

Negative net borrowing represents debt repayment as shrinking working capital and low capex release capital.

### Operating balance-sheet roll-forward

| P | Operating cash | Operating assets | Operating liabilities | Net operating capital | Debt incl. pension | NCI capital | Common invested equity | Operating margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 782.36 | 8,739.25 | 4,273.24 | 4,466.01 | 2,519.15 | 381.00 | 1,565.86 | 3.75% |
| 2 | 756.90 | 8,581.75 | 4,126.27 | 4,455.49 | 2,557.62 | 381.00 | 1,516.86 | 2.83% |
| 3 | 736.80 | 8,380.36 | 3,991.72 | 4,388.64 | 2,559.37 | 381.00 | 1,448.27 | 1.81% |
| 4 | 723.08 | 8,148.44 | 3,888.16 | 4,260.28 | 2,521.51 | 381.00 | 1,357.77 | 0.87% |
| 5 | 716.98 | 7,918.72 | 3,833.57 | 4,085.15 | 2,452.22 | 381.00 | 1,251.93 | 0.58% |
| 6 | 715.64 | 7,741.94 | 3,800.45 | 3,941.49 | 2,397.58 | 381.00 | 1,162.91 | 0.81% |
| 7 | 718.93 | 7,627.79 | 3,801.36 | 3,826.43 | 2,356.02 | 381.00 | 1,089.41 | 1.11% |
| 8 | 726.84 | 7,564.07 | 3,822.39 | 3,741.67 | 2,328.46 | 381.00 | 1,032.21 | 1.47% |
| 9 | 739.47 | 7,566.55 | 3,863.66 | 3,702.89 | 2,323.60 | 381.00 | 998.29 | 1.84% |
| 10 | 754.26 | 7,621.07 | 3,928.16 | 3,692.92 | 2,334.69 | 381.00 | 977.23 | 2.13% |

Every annual balance check was zero to less than $0.000001 million.

### Terminal value and outcome value

Period-11 NOPAT is $238.16 and terminal net investment is $51.11. Because interest, jurisdictional cash taxes and minority income absorb the remaining operating profit, period-11 net income to common is negative $39.67 and owner cash flow is negative $62.47.

| Component | Value |
|---|---:|
| Terminal value at period 10 | (853.42) |
| PV of periods 1–10 | (628.62) |
| PV of terminal value | (350.08) |
| Excess cash | 60.00 |
| Unfloored equity value | (918.70) |
| Unfloored value per share | **$(12.04)** |
| Limited-liability floor | **$0.00** |

The zero is not an assumption that B automatically enters restructuring. It means the modeled going concern fails to earn enough for common shareholders after financing and reinvestment claims. Outcome C remains separately caused by an actual failure to refinance and a change in creditor claims.

## C — Financial restructuring

Probability retained from Weigh: **0.05**.

The middle recovery case assumes the restructuring is resolved in period 5, around the 2031 maturity concentration. It uses current balance-sheet assets because an orderly ten-year going-concern forecast is inconsistent with C’s cause.

### Recovery schedule

| Asset or claim | Book amount | Recovery assumption | Recovery/claim |
|---|---:|---:|---:|
| Cash | 860 | 100% | 860.00 |
| Receivables | 1,975 | 85% | 1,678.75 |
| Inventory | 690 | 50% | 345.00 |
| Other current assets | 495 | 25% | 123.75 |
| PP&E | 1,401 | 40% | 560.40 |
| Affiliate investments | 267 | 50% | 133.50 |
| Assets held for sale | 20 | 50% | 10.00 |
| Other noncurrent assets | 986 | 20% | 197.20 |
| Goodwill and intangibles | 2,098 | 0% | 0.00 |
| **Gross recovery** |  |  | **3,908.60** |
| Operating liabilities |  |  | (4,353.00) |
| Gross debt and pension |  |  | (2,456.00) |
| Redeemable and ordinary NCI |  |  | (381.00) |
| **Total senior/NCI claims** |  |  | **(7,190.00)** |
| **Unfloored residual at event date** |  |  | **(3,281.40)** |

At the period-5 discount factor of 0.640475, the present unfloored residual is negative $2,101.65, or negative $27.54 per share. Common recovery is therefore floored at **$0.00 per share**. No administrative, professional, wind-down or customer-disruption costs were deducted, making the recovery assumptions optimistic for common; the zero is consequently robust to that omission.

## Material assumptions

### Forecast paths

Percentages in the following sequences run from periods 1 through 10 unless stated otherwise.

- **Period-1 revenue bridge, A and B [D/J].** FY2027 begins at management’s $14.9 billion midpoint. Regional judgments are Americas −3%, EMEA −4% and Asia +4% from FY2026; eliminations make the total equal guidance. The final 55 days use A’s FY2028 regional changes of +1%/0%/+4%, or B’s −3%/−5%/0%. This follows the outlook while recognizing that management did not provide a regional revenue forecast. Evidence: S1 and S2.

- **A segment growth after period 1 [J].** Americas: `1.5%, 2.0%, 2.0%, 2.0%, 2.0%, 2.0%, 2.0%, 2.0%, 2.0%`; EMEA: `−1.0%, 0%, 0.5%, 1.0%, 1.25%, 1.5%, 1.75%, 2.0%, 2.0%`; Asia: `4.0%, 4.0%, 3.5%, 3.0%, 2.75%, 2.5%, 2.25%, 2.0%, 2.0%`. This represents successful program renewal, a smaller viable EMEA business and Asia outgrowth fading to the 2% terminal rate. Evidence: S1–S2.

- **B segment growth after period 1 [J].** Americas: `−3.0%, −2.0%, −1.0%, 0%, 0.5%, 1.0%, 1.5%, 2.0%, 2.0%`; EMEA: `−6.0%, −5.0%, −4.0%, −3.0%, −2.0%, −1.0%, 0%, 1.0%, 2.0%`; Asia: `0%, −1.0%, −1.0%, 0%, 0.5%, 1.0%, 1.5%, 2.0%, 2.0%`. This implements program attrition, EMEA exits and Chinese-local-OEM economics that do not replace legacy programs. Evidence: S1, S6 and S7.

- **A segment adjusted-EBITDA margins excluding equity income [J].** Americas: `5.745%, 6.0%, 6.2%, 6.1%, 6.0%, 5.9%, 5.8%, 5.65%, 5.5%, 5.4%`; EMEA: `2.660%, 3.0%, 3.4%, 3.7%, 3.9%, 4.0%, 3.9%, 3.8%, 3.7%, 3.6%`; Asia: `12.342%, 12.3%, 12.0%, 11.7%, 11.4%, 11.1%, 10.9%, 10.7%, 10.45%, 10.2%`. Corporate expense is 0.604% in P1 and 0.60% thereafter. Equity income fades from 0.486% to 0.45% of revenue. The paths allow restructuring benefits but no protected long-run excess margin. Evidence: S1, S6 and S7.

- **B segment adjusted-EBITDA margins excluding equity income [J].** Americas: `5.640%, 5.3%, 4.8%, 4.2%, 4.0%, 4.0%, 4.1%, 4.25%, 4.4%, 4.5%`; EMEA: `2.434%, 1.5%, 0.5%, 0%, 0%, 0.25%, 0.5%, 0.8%, 1.2%, 1.5%`; Asia: `12.064%, 10.5%, 9.0%, 7.5%, 6.5%, 6.5%, 6.7%, 7.0%, 7.25%, 7.5%`. Corporate expense rises from 0.61% to 0.68% before fading to 0.65%; equity income falls from 0.47% to 0.30% of revenue. Evidence: Adient’s EMEA impairment/restructuring and local-OEM mix disclosures in S1, and transition/price-down evidence in S6–S7.

### Reinvestment and balance sheet

- **D&A ratios [D/J].** A uses Americas `1.70–1.73%` before settling at 1.68%, EMEA `2.35–2.40%` before settling at 2.10%, and Asia `3.00%` before settling at 2.50%. B initially uses 1.72%/2.40%/3.00%, rises during contraction to 1.90%/3.00%/3.60%, then settles at 1.75%/2.00%/2.40%. These are anchored to FY2026 segment depreciation and amortization of $125/$112/$96. Evidence: S1, Note 17 pp.96–100.

- **Capex ratios [D/J].** A uses Americas `2.00%, 2.10%, 2.15%` before fading to 1.90%; EMEA `2.40%, 2.50%, 2.55%` before fading to 2.10%; and Asia `1.85%, 1.95%, 2.00%` before fading to 1.80%. B cuts the respective ratios as low as 1.40%, 1.20% and 1.30%, then restores them toward 1.70%, 1.80% and 2.20%. FY2026 segment capex was $139/$114/$58, while total capex was $311. Evidence: S1, cash-flow statement p.60 and Note 17.

- **Working capital [D/J].** Net operating working capital as a percentage of revenue is A: `2.05%, 1.80%, 1.60%, 1.55%, then 1.50%`; B: `2.20%, 2.70%, 3.20%, 3.50%, 3.30%, 3.10%, 2.90%, 2.70%, 2.60%, 2.50%`. The opening amount is $246. The B path assumes poor tooling collections and customer/supplier terms before contraction releases cash. FY2026 broad operating working capital was an $83 release, but trade working capital was a $97 use, demonstrating that no single reported year is a reliable run rate. Evidence: S1, pp.45–46 and 60–61.

- **Other reinvestment [J].** Affiliate earnings retained are 25% in A and 35% in B. Restructuring cash is A: `$83, $55, $25, then $15 annually`; B: `$83, $80, $70, $60, $50, $45, $40, $35, $30, $30`. FY2026 restructuring cash was $83, and current plans run through FY2028. Evidence: S1, Note 15 pp.88–89.

- **Intangibles and other balance-sheet items [D/J].** Amortization is `$45, $40, $35, $30, $25, $20, $15, $10, $7, $5`. PP&E rolls by capex less depreciation; affiliate investment grows by retained equity income. Goodwill of $1,808, other noncurrent operating assets of $1,006, noncurrent operating liabilities of $639 and NCI capital of $381 are held constant. Any B goodwill impairment would reduce book equity but would be noncash and not alter the DCF.

- **Operating cash [J].** Minimum operating cash is $800 at the valuation date, 5.274% of FY2026 revenue, and the same revenue ratio is rolled forward. Pro-forma cash is $860 after the November $25 note redemption and $1 premium; excess cash is therefore $60. No value is assigned to trapped or unavailable cash beyond this judgment. Evidence: S1, balance sheet p.59 and Note 9 pp.74–76.

### Tax, minorities and SBC

- **Tax [D/J].** A applies tax rates from 28% to 25% to positive consolidated taxable income, subject to revenue-based cash-tax floors of `0.737%, 0.68%, 0.62%, 0.58%, 0.55%, 0.52%, then 0.50%`. B uses 30% through P4, fading to 27%, with floors of `0.742%, 0.72%, 0.70%, 0.68%, 0.66%, 0.64%, 0.62%, then 0.60%`. These floors put P1 at management’s $110 midpoint. They reflect taxes in profitable jurisdictions despite consolidated losses: FY2026 cash tax was $127, the effective rate was 63.9%, and $8.2 billion of $9.2 billion of NOLs was valuation-allowanced. Evidence: S1, Note 16 pp.90–94; S2 p.3.

- **Minority income [D/J].** NCI income is 0.53% of revenue in A, fading to 0.45%; in B it falls from 0.52% to 0.30%. It is removed in arriving at net income to common. FY2026 dividends to NCI were $92, compared with $80 of equity income and substantial consolidated-JV earnings; public disclosure does not permit an affiliate-by-affiliate cash schedule. Evidence: S1, pp.60–61 and Note 17.

- **SBC [D/J].** SBC is 0.22% of revenue in both outcomes, close to FY2026’s $34 on $15,168 of revenue. It is already included in the operating margins and is never added back. Evidence: S1, cash-flow statement p.60.

### Financing

- **Opening financing [S/D].** Pro-forma gross interest-bearing principal is $2,358; carrying borrowings are $2,327; the pension financing liability is $98. Opening net operating capital is $4,379, so `L = ($2,327 + $98) / $4,379 = 55.3779%`. Evidence: S1, balance sheet p.59, Notes 9 and 14.

- **Interest [D/J].** Opening cash interest is management’s $182.5 midpoint, giving a 7.7396% rate on gross debt. Financing fees are 0.10% of revenue. A refinances existing debt at that rate. B adds 75 basis points from P4 and 125 basis points from P5 onward to reflect refinancing after operating deterioration. The B spread is a judgment, not a current lender quote.

- **Borrowing [D/J].** Each outcome borrows `L × net investment`. Negative net investment causes repayment. Existing maturities are assumed refinanced in A and B. In the “without new borrowing” sensitivity, positive borrowing is set to zero while repayments remain. Owners fund any residual shortfall at `r` without new shares.

- **Liability classification [D/J].** Operating leases and supplier-finance obligations are operating and embedded in operating assets, payables and other liabilities. Finance leases and other interest-bearing borrowings are financing. The pension liability is financing. Other employee, tax and ordinary-course liabilities are operating. Supplier financing is therefore not counted as debt independently of its associated working-capital asset.

### Terminal assumptions

- **Long-term growth `g = 2.00%` [J].** Both outcomes reach 2% segment growth by P10. The rate is anchored to the Federal Reserve’s 2.0% longer-run PCE inflation projection rather than an assumption of real market-share gain. Evidence: S5.

- **Moat and `R` [J].** Neither outcome has a moat beyond period 10. A’s JIT incumbency must be repeatedly re-won; B loses it. Therefore `R = r = 9.3200%` in both outcomes, and period-11 reinvestment is `g/R = 21.4592%` of NOPAT.

- **Past ROIC [D/J].** Normalized FY2026 NOPAT is approximately $394.64: normalized EBIT excluding equity income of $437 taxed at 28%, plus $80 equity income. Dividing by average FY2025–26 invested capital of $4,444 gives an approximate normalized ROIC of **8.88%**, below `r`. Restructuring normalization and the treatment of equity income make this an analytical comparison rather than a reported metric.

- **Share count [D/J].** The fixed 76.300629 million count is the Research-stage diluted proxy, as required by the stage instruction. It starts with 74.790776 million outstanding shares and applies the treasury-stock method to disclosed awards. The proxy is approximate because the filing does not disclose the exact share-settled portion, PSU attainment or post-year-end activity. The quoted share price used by Research solely for treasury-stock dilution is not used to set any forecast or valuation input.

### Recovery assumptions

C’s asset haircuts are judgments rather than observed bids. Current operating liabilities, gross debt, pension and NCI claims are deducted at full book value. No separate value is assigned to goodwill, brands, workforce or program relationships because distress undermines the reliability required of a JIT supplier. Conversely, omitting restructuring and administrative claims favors common shareholders.

### Evidence register

- **S1 — Adient plc, [Annual Report on Form 10-K for the fiscal year ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), filed 13 November 2026.** Relevant locations: consolidated statements pp.57–61; regional results pp.40–43; liquidity and working capital pp.43–46; balance sheet p.59; debt Note 9 pp.74–76; share compensation Note 12 pp.82–83; pension Note 14 pp.87–88; restructuring Note 15 pp.88–89; tax Note 16 pp.90–94; segment information Note 17 pp.96–100. Retrieved 24 November 2026.

- **S2 — Adient plc, [“Adient reports fourth quarter and full-year 2026 results, including full-year FCF of $222M; Provides FY 2027 outlook”](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf), 4 November 2026.** Relevant locations: FY2027 revenue, adjusted EBITDA, equity income, cash interest, cash tax, capex and FCF outlook p.3; FCF reconciliations pp.14–15. Retrieved 24 November 2026.

- **S3 — U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).** Relevant location: 24 November 2026 row, 10-year column; methodology notes below table. Retrieved 24 November 2026.

- **S4 — Aswath Damodaran, NYU Stern, [Data Update 1 and Implied Equity Risk Premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).** Relevant location: “Implied ERP (Nov 1, 2026) = 4.41% (Trailing 12 months, with adjusted payout).” Retrieved 24 November 2026.

- **S5 — Board of Governors of the Federal Reserve System, [Summary of Economic Projections, September 16, 2026](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm).** Relevant location: Table 1, PCE inflation, longer-run projection of 2.0%. Retrieved 24 November 2026.

- **S6 — Lear Corporation, [Form 10-Q for the quarter ended October 3, 2026](https://www.sec.gov/Archives/edgar/data/842162/000084216226000092/lear-20261003.htm).** Relevant location: MD&A p.44, Seating adjusted margin of 5.5% and effects of new business, platform production, commercial recoveries, price reductions and restructuring. Retrieved 24 November 2026.

- **S7 — Magna International Inc., [Third Quarter Report 2026](https://www.magna.com/docs/default-source/financial-disclosures/2026/q3/magna_q3-2026-report.pdf?Status=Master).** Relevant locations: Seating Systems pp.13–14, including 2.2% adjusted EBIT margin, program transition, price concessions and launch costs. Retrieved 24 November 2026.

The decimal model and its inputs are reproducible in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261124T210039Z-7cfa/workings/03-model-dcf.ps1:1). It uses repeated decimal division for discount factors, passed a known 75.00 decimal-arithmetic check and produced zero balance-sheet differences within $0.000001 million.

## Required tables

| Persistence: ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| A | 3.92% | Between Lear Seating’s 5.5% and Magna Seating’s 2.2%; competitive-supplier midpoint judgment (S6–S7) | None; program captivity remains time-boxed | 9.3200% | None; set equal to `r` |
| B | 2.13% | Magna Seating’s 2.2% adjusted EBIT margin during program-transition and launch pressure (S7) | None | 9.3200% | None; set equal to `r` |

For both A and B: `r = R = 9.3200%`, normalized past ROIC is approximately `8.88%`, `g = 2.00%`, and period-11 NOPAT reinvestment is `21.4592%`.

| Sensitivities: ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $46.67 | $36.81 | $35.81 | $47.08 |
| B | $0.00 *(unfloored $(14.02))* | $0.00 *(unfloored $(10.56))* | $0.00 *(unfloored $(14.01))* | $0.00 *(unfloored $(22.59))* |
| C | $0.00 *(unfloored $(28.84))* | $0.00 *(unfloored $(26.32))* | Not applicable | Not applicable |

The ratio sensitivity holds margin, capex, D&A and working-capital ratios at P3 for A and P4 for B. Discount-rate sensitivities continue to set terminal `R` equal to the varied `r`.

| Outcome table: ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Program renewal | 0.60 | **$41.17** |
| B | Buyer squeeze | 0.35 | **$0.00** |
| C | Financial restructuring | 0.05 | **$0.00** |
|  | **Probability-weighted fair value** | **1.00** | **$24.70** |

## Findings

The model’s probability-weighted fair value is **$24.70 per share**. All modeled common-equity value comes from Program renewal. Buyer squeeze can remain an accounting going concern with positive book equity while producing no economic residual for common shareholders, and the restructuring recovery is also zero under asset haircuts that are favorable to common. The result is therefore unusually dependent on whether Adient repeatedly renews economically adequate programs and converts the associated earnings into cash after restructuring, minority and financing claims.