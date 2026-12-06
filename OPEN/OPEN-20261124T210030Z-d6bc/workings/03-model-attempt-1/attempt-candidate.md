**Constants —** `r = 0.0932 = 0.0491 + 0.0441` **D**: 4.91% nominal 10-year par yield on November 24, 2026 **S** ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 10-year column, November 24 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) plus 4.41% November 1, 2026 implied U.S. ERP, trailing 12 months with adjusted payout **S** ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 24, 2026; constant gross diluted exposure 1,346.426719 million shares **D/J**; excess assets $537.364 million **D/J**; financing-debt share `L = 704 / (704 + 592) = 0.5432098765` **D/J**; terminal `g = 4.00%` **J**; Opendoor trailing ROIC proxy `(−640 − 98) / 311.5 = −236.92%` **D**; units are USD millions except per-share amounts, percentages and transaction counts. All sources were retrieved November 24, 2026.

`S` means directly sourced, `D` derived, and `J` judgment. The calculations are reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261124T210030Z-d6bc/workings/03-model-dcf.ps1). It uses decimal arithmetic, repeated division for discount factors, verifies that $100 discounted twice at 10% equals $82.644628…, checks probabilities sum to one, and throws if any balance sheet does not reconcile.

## Outcome schedules

Periods end annually on November 24: P1 is November 24, 2027, through P10 on November 24, 2036. P1 combines 37/92 of Q4 2026 and 328/365 of FY2027.

Opendoor reports one segment. “Principal” and “services” below are model allocations, not reported segments. Principal revenue is modeled homes sold multiplied by average resale price; services comprise the residual title, escrow, mortgage, brokerage and shared-upside revenue. “Operating income” is economic operating income after reclassifying inventory-facility interest as operating. SBC remains an expense.

### O1 — Scaled platform, probability 0.25

P1 uses the derived $1,030.4 million Q4 revenue floor and a $5.2 billion FY2027 scenario run rate. Homes sold then grow faster than the housing market, attached services grow faster than principal sales, and economic operating margin reaches 7%.

#### Revenue and income schedule

| Period | Homes sold | Service transactions | Principal revenue | Service revenue | Total revenue | Growth | Operating margin | Operating income | Property financing | SBC | Financing interest | Cash tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 13,294.75 | 8,478.79 | 4,985.53 | 101.75 | 5,087.28 | — | (12.00%) | (610.47) | 152.62 | 356.11 | 8.54 | — | (619.01) |
| P2 | 15,288.96 | 10,598.49 | 5,905.36 | 131.00 | 6,036.36 | 18.66% | (5.00%) | (301.82) | 162.98 | 301.82 | 9.65 | — | (311.46) |
| P3 | 17,123.64 | 12,718.19 | 6,812.43 | 161.91 | 6,974.34 | 15.54% | — | — | 167.38 | 278.97 | 10.42 | — | (10.42) |
| P4 | 18,836.00 | 14,625.92 | 7,718.48 | 191.79 | 7,910.26 | 13.42% | 3.00% | 237.31 | 174.03 | 237.31 | 64.33 | 8.65 | 164.33 |
| P5 | 20,342.88 | 16,381.03 | 8,586.03 | 221.24 | 8,807.28 | 11.34% | 5.00% | 440.36 | 176.15 | 220.18 | 68.08 | 18.61 | 353.67 |
| P6 | 21,563.45 | 17,855.32 | 9,374.23 | 248.39 | 9,622.62 | 9.26% | 6.00% | 577.36 | 173.21 | 192.45 | 69.80 | 25.38 | 482.18 |
| P7 | 22,425.99 | 19,105.20 | 10,041.68 | 273.75 | 10,315.43 | 7.20% | 6.50% | 670.50 | 175.36 | 206.31 | 72.86 | 29.88 | 567.76 |
| P8 | 23,098.77 | 20,060.46 | 10,653.22 | 296.06 | 10,949.28 | 6.14% | 7.00% | 766.45 | 175.19 | 218.99 | 73.26 | 34.66 | 658.53 |
| P9 | 23,560.75 | 20,662.27 | 11,192.27 | 314.09 | 11,506.36 | 5.09% | 7.00% | 805.45 | 172.60 | 230.13 | 75.37 | 36.50 | 693.57 |
| P10 | 23,796.36 | 20,868.89 | 11,643.32 | 326.75 | 11,970.07 | 4.03% | 7.00% | 837.90 | 179.55 | 239.40 | 77.29 | 38.03 | 722.59 |

#### Owner cash flow and operating balance sheet

Cash is held at $837.364 million. Each row satisfies `cash + NWC + net fixed/other = financing debt + book equity`.

| Period | D&A | Capex | Working-capital investment | Other reinvestment | Net borrowing | Owner cash flow | Ending NWC | Net fixed/other | Financing debt | Book equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 50.87 | 61.05 | 131.98 | 25.44 | 91.04 | (695.57) | 406.98 | 146.61 | 795.04 | 595.92 |
| P2 | 60.36 | 72.44 | 75.93 | 30.18 | 64.20 | (365.45) | 482.91 | 188.87 | 859.24 | 649.90 |
| P3 | 69.74 | 76.72 | 75.04 | 27.90 | 59.70 | (60.63) | 557.95 | 223.74 | 918.94 | 700.11 |
| P4 | 79.10 | 79.10 | 74.87 | 23.73 | 53.56 | 119.29 | 632.82 | 247.47 | 972.50 | 745.15 |
| P5 | 88.07 | 88.07 | 27.72 | 17.61 | 24.63 | 332.96 | 660.55 | 265.08 | 997.13 | 765.86 |
| P6 | 96.23 | 96.23 | 61.15 | 19.25 | 43.67 | 445.46 | 721.70 | 284.33 | 1,040.80 | 802.59 |
| P7 | 103.15 | 103.15 | 0.38 | 10.32 | 5.81 | 562.88 | 722.08 | 294.64 | 1,046.62 | 807.47 |
| P8 | 109.49 | 109.49 | 44.37 | 10.95 | 30.05 | 633.26 | 766.45 | 305.59 | 1,076.66 | 832.74 |
| P9 | 115.06 | 115.06 | 39.00 | 11.51 | 27.43 | 670.51 | 805.45 | 317.10 | 1,104.10 | 855.81 |
| P10 | 119.70 | 119.70 | 32.46 | 11.97 | 24.13 | 702.29 | 837.90 | 329.07 | 1,128.23 | 876.11 |

#### Terminal value and valuation

P11 revenue is $12,448.87, operating income $871.42, and NOPAT $653.57. Because O1 is the outcome in which the data/know-how and cost/scale moat becomes structural, `R = 14%`, above `r` but well below the Carvana benchmark. Reinvestment is `4% / 14% = 28.57%` of NOPAT, or $186.73; terminal borrowing is $101.44. After $79.98 of refinancing interest and normalized tax, P11 net income is $594.33 and owner cash flow $509.04.

`TV = 509.04 / (9.32% − 4.00%) = $9,568.34`.

| Component | Value |
|---|---:|
| PV of P1–P10 owner cash flow | $770.16 |
| PV of terminal value | $3,925.01 |
| Excess assets | $537.36 |
| Equity value | $5,232.53 |
| Unfloored/floored value per share | **$3.886** |

The terminal value supplies 75.0% of equity value before excess assets. The result therefore requires both sustained 7% economic operating margin and durable above-cost returns.

### O2 — Cyclical merchant, probability 0.45

P1 uses a $4.6 billion FY2027 scenario run rate. Volume grows moderately, but no moat is retained. Economic operating margin reaches only 1.5%, reflecting a viable cash-offer product whose efficiency gains are competed away or periodically lost to stale inventory.

#### Revenue and income schedule

| Period | Homes sold | Service transactions | Principal revenue | Service revenue | Total revenue | Growth | Operating margin | Operating income | Property financing | SBC | Financing interest | Cash tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 11,885.70 | 7,580.16 | 4,457.14 | 90.96 | 4,548.10 | — | (14.00%) | (636.73) | 136.44 | 318.37 | 8.54 | — | (645.28) |
| P2 | 12,479.98 | 8,186.58 | 4,820.39 | 101.19 | 4,921.58 | 8.21% | (8.00%) | (393.73) | 137.80 | 246.08 | 9.46 | — | (403.18) |
| P3 | 12,979.18 | 8,677.77 | 5,163.61 | 110.47 | 5,274.08 | 7.16% | (4.00%) | (210.96) | 137.13 | 210.96 | 9.71 | — | (220.67) |
| P4 | 13,368.56 | 9,111.66 | 5,478.07 | 119.48 | 5,597.55 | 6.13% | (1.00%) | (55.98) | 134.34 | 167.93 | 57.23 | — | (113.21) |
| P5 | 13,769.61 | 9,476.13 | 5,811.68 | 127.99 | 5,939.67 | 6.11% | 0.50% | 29.70 | 130.67 | 148.49 | 58.34 | — | (28.64) |
| P6 | 14,045.01 | 9,760.41 | 6,105.75 | 135.78 | 6,241.53 | 5.08% | 1.00% | 62.42 | 124.83 | 156.04 | 59.28 | 0.16 | 2.97 |
| P7 | 14,325.91 | 9,955.62 | 6,414.71 | 142.65 | 6,557.36 | 5.06% | 1.25% | 81.97 | 124.59 | 131.15 | 58.89 | 1.15 | 21.92 |
| P8 | 14,540.80 | 10,104.95 | 6,706.25 | 149.13 | 6,855.39 | 4.55% | 1.50% | 102.83 | 123.40 | 137.11 | 59.66 | 2.16 | 41.01 |
| P9 | 14,686.20 | 10,206.00 | 6,976.52 | 155.14 | 7,131.66 | 4.03% | 1.50% | 106.97 | 128.37 | 142.63 | 60.37 | 2.33 | 44.28 |
| P10 | 14,833.07 | 10,308.06 | 7,257.67 | 161.40 | 7,419.07 | 4.03% | 1.50% | 111.29 | 133.54 | 148.38 | 60.99 | 2.51 | 47.78 |

#### Owner cash flow and operating balance sheet

| Period | D&A | Capex | Working-capital investment | Other reinvestment | Net borrowing | Owner cash flow | Ending NWC | Net fixed/other | Financing debt | Book equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 40.93 | 36.38 | 134.33 | 9.10 | 75.44 | (708.71) | 409.33 | 115.55 | 779.44 | 582.80 |
| P2 | 44.29 | 39.37 | 33.61 | 9.84 | 20.93 | (420.79) | 442.94 | 120.47 | 800.37 | 600.40 |
| P3 | 47.47 | 42.19 | 31.73 | 5.27 | 17.23 | (235.17) | 474.67 | 120.47 | 817.61 | 614.90 |
| P4 | 50.38 | 44.78 | 29.11 | 5.60 | 15.81 | (126.51) | 503.78 | 120.47 | 833.42 | 628.19 |
| P5 | 53.46 | 47.52 | 30.79 | — | 13.50 | (39.99) | 534.57 | 114.53 | 846.92 | 639.55 |
| P6 | 56.17 | 49.93 | (4.04) | — | (5.58) | 7.67 | 530.53 | 108.29 | 841.33 | 634.85 |
| P7 | 59.02 | 52.46 | 26.84 | — | 11.02 | 12.65 | 557.38 | 101.73 | 852.35 | 644.12 |
| P8 | 61.70 | 54.84 | 25.33 | — | 10.04 | 32.57 | 582.71 | 94.88 | 862.39 | 652.56 |
| P9 | 64.18 | 57.05 | 23.48 | — | 8.88 | 36.81 | 606.19 | 87.74 | 871.27 | 660.03 |
| P10 | 66.77 | 59.35 | 24.43 | — | 9.24 | 40.01 | 630.62 | 80.33 | 880.51 | 667.80 |

#### Terminal value and valuation

P11 revenue is $7,715.83, operating income $115.74 and NOPAT $86.80. With no terminal moat, `R = r = 9.32%`; reinvestment is therefore 42.92% of NOPAT, or $37.25. P11 net income is $40.58, borrowing $20.24, owner cash flow $23.56, and terminal value $442.83.

| Component | Value |
|---|---:|
| PV of P1–P10 owner cash flow | $(1,234.42) |
| PV of terminal value | $181.65 |
| Excess assets | $537.36 |
| Unfloored equity value | $(515.40) |
| Unfloored value per share | $(0.383) |
| Floored value per share | **$0.000** |

This does not predict immediate insolvency. It means the owners’ assumed no-dilution funding of early losses has a larger present cost than the mature low-margin franchise and excess cash combined.

### O3 — Asset-light pivot, probability 0.20

P1 uses a $3.8 billion FY2027 run rate. Principal home volume contracts while modeled service transactions grow. Reported revenue initially falls because service fees replace gross home-sale proceeds; NWC and property-financing requirements decline.

#### Revenue and income schedule

| Period | Homes sold | Service transactions | Principal revenue | Service revenue | Total revenue | Growth | Operating margin | Operating income | Property financing | SBC | Financing interest | Cash tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 9,802.74 | 12,763.98 | 3,676.03 | 153.17 | 3,829.19 | — | (16.00%) | (612.67) | 114.88 | 344.63 | 8.54 | — | (621.21) |
| P2 | 7,842.19 | 17,231.38 | 3,029.05 | 212.98 | 3,242.03 | (15.33%) | (10.00%) | (324.20) | 81.05 | 259.36 | 8.90 | — | (333.10) |
| P3 | 6,273.75 | 22,400.79 | 2,495.93 | 285.18 | 2,781.11 | (14.22%) | (5.00%) | (139.06) | 55.62 | 166.87 | 8.76 | — | (147.81) |
| P4 | 5,332.69 | 28,000.98 | 2,185.19 | 367.17 | 2,552.36 | (8.23%) | (1.00%) | (25.52) | 38.29 | 127.62 | 49.58 | — | (75.10) |
| P5 | 4,799.42 | 33,601.18 | 2,025.67 | 453.82 | 2,479.49 | (2.85%) | 2.00% | 49.59 | 24.79 | 99.18 | 48.85 | 0.04 | 0.70 |
| P6 | 4,415.47 | 38,641.36 | 1,919.53 | 537.55 | 2,457.08 | (0.90%) | 3.50% | 86.00 | 17.20 | 73.71 | 48.64 | 1.87 | 35.49 |
| P7 | 4,194.69 | 42,505.50 | 1,878.26 | 609.05 | 2,487.30 | 1.23% | 4.50% | 111.93 | 12.44 | 62.18 | 48.43 | 3.18 | 60.33 |
| P8 | 4,068.85 | 45,480.88 | 1,876.57 | 671.23 | 2,547.79 | 2.43% | 5.00% | 127.39 | 10.19 | 50.96 | 48.08 | 3.97 | 75.34 |
| P9 | 4,028.16 | 47,300.11 | 1,913.53 | 719.02 | 2,632.55 | 3.33% | 5.00% | 131.63 | 7.90 | 52.65 | 48.24 | 4.17 | 79.22 |
| P10 | 4,028.16 | 47,773.12 | 1,970.94 | 748.00 | 2,718.94 | 3.28% | 5.00% | 135.95 | 8.16 | 54.38 | 48.42 | 4.38 | 83.15 |

#### Owner cash flow and operating balance sheet

| Period | D&A | Capex | Working-capital investment | Other reinvestment | Net borrowing | Owner cash flow | Ending NWC | Net fixed/other | Financing debt | Book equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 45.95 | 68.93 | (6.96) | 38.29 | 29.50 | (646.02) | 268.04 | 172.27 | 733.50 | 544.17 |
| P2 | 38.90 | 58.36 | (73.52) | 32.42 | (11.76) | (323.21) | 194.52 | 224.14 | 721.74 | 534.28 |
| P3 | 33.37 | 41.72 | (55.47) | 22.25 | (13.51) | (136.45) | 139.06 | 254.73 | 708.23 | 522.92 |
| P4 | 28.08 | 33.18 | (36.96) | 12.76 | (10.37) | (66.38) | 102.09 | 272.60 | 697.86 | 514.20 |
| P5 | 27.27 | 29.75 | (15.31) | 7.44 | (2.93) | 3.17 | 86.78 | 282.52 | 694.93 | 511.74 |
| P6 | 24.57 | 27.03 | (13.07) | 4.91 | (3.10) | 38.09 | 73.71 | 289.89 | 691.83 | 509.13 |
| P7 | 24.87 | 24.87 | (11.53) | 2.49 | (4.91) | 64.46 | 62.18 | 292.37 | 686.92 | 505.00 |
| P8 | 25.48 | 25.48 | 1.51 | 2.55 | 2.21 | 73.49 | 63.69 | 294.92 | 689.13 | 506.86 |
| P9 | 26.33 | 26.33 | 2.12 | 2.63 | 2.58 | 77.05 | 65.81 | 297.56 | 691.71 | 509.03 |
| P10 | 27.19 | 27.19 | 2.16 | 2.72 | 2.65 | 80.92 | 67.97 | 300.27 | 694.36 | 511.25 |

#### Terminal value and valuation

P11 revenue is $2,827.69, operating income $141.38 and NOPAT $106.04. No moat is credited, so `R = r = 9.32%`; terminal reinvestment is $45.51, or 42.92% of NOPAT. P11 net income is $69.58, borrowing $24.72, owner cash flow $48.80, and terminal value $917.22.

| Component | Value |
|---|---:|
| PV of P1–P10 owner cash flow | $(849.66) |
| PV of terminal value | $376.25 |
| Excess assets | $537.36 |
| Unfloored equity value | $63.96 |
| Unfloored/floored value per share | **$0.048** |

The small positive value depends on cash released from shrinking inventory and the eventual 5% service-led margin. It is highly sensitive to both assumptions.

### O4 — Capital restructuring, probability 0.10

This is valued by common-shareholder recovery rather than DCF.

| Liquidation component | Assumption | Recovery |
|---|---:|---:|
| Estimated valuation-date unrestricted cash | 100% | $837.36 |
| Restricted cash | 100% | $98.00 |
| Inventory | 80% of $2,568 | $2,054.40 |
| Other assets | 50% of $164 | $82.00 |
| Gross proceeds |  | $3,071.76 |
| Reported liabilities | 100% | $(3,148.00) |
| Wind-down costs | 5% of inventory | $(128.40) |
| Unfloored common recovery |  | **$(204.64)** |
| Unfloored per share |  | **$(0.152)** |
| Floored per share |  | **$0.000** |

The inventory and other-asset haircuts and wind-down costs are judgments. A recapitalization rather than liquidation could leave existing common holders a negotiated option value, but no evidence supports a positive middle-case recovery once senior liabilities and transition costs are recognized.

## Material assumptions and evidence

### Revenue, cost and reinvestment paths

| Assumption | Value or path | Outcomes | Basis |
|---|---|---|---|
| P1 Q4 stub | Q4 2025 revenue $736 **D**; Q4 2026 floor $1,030.4 = $736 × 1.40 **D**; 37/92 stub = $414.84 **D** | O1–O3 | Management expects Q4 revenue to grow at least 40% year over year and adjusted EBITDA loss of $70–85 million. Q4 2025 revenue is FY2025 less nine-month revenue. [S2, Q4 Outlook; S3, statements of operations.] |
| FY2027 scenario revenue | O1 $5,200; O2 $4,600; O3 $3,800 **J** | As indicated | No FY2027 company guidance exists. These figures operationalize the unchanged weigh-stage paths and are not analyst estimates. |
| Initial revenue mix | Principal share: O1 98%, O2 98%, O3 96%; initial home price $0.375 million; service fee proxy $0.012 million **J** | O1–O3 | TTM revenue per home was approximately $0.375 million. The company does not disclose service revenue, attachment or fee per transaction. |
| Home-price growth | 3% annually after P1 **J** | O1–O3 | Below the 4% nominal terminal economy and used as a common price assumption so outcome differences arise mainly from units and business mix. |
| Home-unit growth, P2–P10 | O1: 15%, 12%, 10%, 8%, 6%, 4%, 3%, 2%, 1%; O2: 5%, 4%, 3%, 3%, 2%, 2%, 1.5%, 1%, 1%; O3: −20%, −20%, −15%, −10%, −8%, −5%, −3%, −1%, 0% **J** | By outcome | O1 implements successful scale; O2 follows moderate cyclical growth; O3 deliberately exits principal ownership. |
| Service-transaction growth, P2–P10 | O1: 25%, 20%, 15%, 12%, 9%, 7%, 5%, 3%, 1%; O2: 8%, 6%, 5%, 4%, 3%, 2%, 1.5%, 1%, 1%; O3: 35%, 30%, 25%, 20%, 15%, 10%, 7%, 4%, 1% **J** | By outcome | Cash Now, More Later uses less capital, while mortgage activity grew from a small base; neither standalone revenue nor margin is disclosed. [S2, Management Objectives.] |
| Service-fee growth | 3% annually **J** | O1–O3 | Common nominal-price assumption; not company guidance. |
| Operating margin | O1: −12%, −5%, 0%, 3%, 5%, 6%, 6.5%, 7%, 7%, 7%; O2: −14%, −8%, −4%, −1%, 0.5%, 1%, 1.25%, 1.5%, 1.5%, 1.5%; O3: −16%, −10%, −5%, −1%, 2%, 3.5%, 4.5%, 5%, 5%, 5% **J** | By outcome | Margins include inventory financing as operating expense and SBC. O1’s 7% is below Carvana’s 9.04% nine-month operating margin; O2 and O3 are judgments because no clean home-iBuying or Opendoor service-segment benchmark exists. |
| SBC/revenue, P1–P10 | O1: 7%, 5%, 4%, 3%, 2.5%, then 2%; O2: 7%, 5%, 4%, 3%, 2.5%, 2.5%, then 2%; O3: 9%, 8%, 6%, 5%, 4%, 3%, 2.5%, then 2% **J** | By outcome | Q3 SBC was $108 million, and $466 million of market-award expense remained over approximately 2.2 years. The fade assumes the present award cycle ends but normal equity compensation continues. SBC is never added back. [S1, Note 10, stock compensation.] |
| Property-financing expense/revenue | O1 fades 3.0% to 1.5%; O2 3.0% to 1.8%; O3 3.0% to 0.3% **J** | By outcome | TTM property financing was $98 million **D**, or 2.92% of TTM revenue; Q3 was $34 million. O1 gains facility/turnover efficiency, O2 remains inventory-intensive, and O3 repays facilities as principal inventory shrinks. [S1, adjusted EBITDA reconciliation; S3, same.] |
| D&A/revenue | O1 1.0%; O2 0.9%; O3 1.2% fading to 1.0% **J** | By outcome | TTM D&A was $35 million, 1.04% of revenue **D**. |
| Capex/revenue | O1 1.2% fading to 1.0%; O2 0.8%; O3 1.8% fading to 1.0% **J** | By outcome | TTM capex was only 0.48% of revenue **D**. O1 and O3 require additional automation and service-stack development. |
| Other reinvestment/revenue | O1 0.5% fading to 0.1%; O2 0.2% fading to zero; O3 1.0% fading to 0.1% **J** | By outcome | TTM acquisitions and nonmarketable investments were 0.45% of revenue **D**. O3 needs the largest early product, compliance and distribution investment. |
| Net operating working capital/revenue | O1 8.0% fading to 7.0%; O2 9.0% fading to 8.5%; O3 7.0% fading to 2.5% **J** | By outcome | September net operating working capital was $275 million **D**, 8.18% of TTM revenue. O3 releases inventory equity while O2 remains capital intensive. |
| Fade convention | P1–P5 are the explicit transition; P6–P10 fade toward terminal ratios. P10 revenue growth is 4.03%, 4.03% and 3.28% | O1–O3 | Each is within two percentage points of `g = 4%`. |

### Cash, balance sheet and financing

The September 30 operating balance sheet is reconstructed as follows:

- Net operating working capital: `inventory 2,568 + escrow 14 + other current assets 30 + restricted cash 98 − accounts payable 71 − asset-backed debt 2,364 = $275 million` **D**.
- Net fixed and other operating assets: `PPE 25 + ROU assets 9 + goodwill 7 + intangibles 5 + other assets 74 − operating lease liabilities 8 − other liabilities 1 = $111 million` **D**.
- Financing debt: convertible carrying value $698 plus $6 interest payable = $704 million **D/J**. The filing does not disaggregate the interest payable, so treating all $6 million as financing is a conservative classification judgment.
- Reported equity was $592 million. [S1, Part I, Item 1 balance sheet and Note 5.]

Asset-backed facilities are classified as operating because they exist to finance specific inventory, are secured by that inventory and restricted cash, and are generally nonrecourse outside the borrowing entities. Their debt is netted against inventory and their interest is charged within economic operating income. Senior/mezzanine borrowing availability changes with collateral value and age, which is why headline facility capacity is not modeled as free financing. [S1, Note 5, “Asset-backed Debt,” borrowing-base and nonrecourse provisions.]

Leases and other liabilities are operating. No material pension obligation was disclosed. Convertibles and related interest are financing.

| Assumption | Value | Outcomes | Basis |
|---|---:|---|---|
| Valuation-date cash | $837.364 **D/J** | O1–O4 | Starts with September 30 cash of $910 and estimates 55/92 of Q4 cash use: adjusted EBITDA loss midpoint $77.5 + property financing $36 + other interest $4 + capex $4 = $72.636. Inventory financing and inventory are net operating items. Actual post-quarter purchases, repayments and equity activity are unavailable. |
| Minimum operating cash | $300 **J** | O1–O3 | Approximately two years of the Q3 $37 million quarterly fixed-operating-cost run rate; restricted cash is excluded separately. [S2, Management Objectives.] |
| Excess assets | $837.364 − $300 = $537.364 **D/J** | O1–O3 | Added at valuation date. Interest income is removed from forecast earnings. |
| Opening model equity | $519.364 **D** | O1–O3 | Cash $837.364 + NWC $275 + net fixed/other $111 − debt $704. This is reported equity reduced by estimated post-quarter cash use. |
| Debt share `L` | 54.32098765% **D/J** | O1–O3 | $704 financing debt divided by $704 debt plus $592 reported equity. Operating inventory facilities are excluded. |
| New borrowing | `L × net investment`; negative investment repays debt **J** | O1–O3 | Implements the required constant financing share. The no-new-borrowing sensitivity sets this to zero. |
| Existing financing interest | 1.2139% effective weighted rate through P3; 7% from P4 **D/J** | O1–O3 | The $59 million 2030-A carrying amount has a 9.48% effective rate; the $639 million 2030-B amount has a 0.45% rate. Both mature in 2030. A 7% refinancing rate thereafter is judgment, broadly equal to the 2030-A coupon. [S1, Note 5.] |
| Owner shortfalls | Funded at `r`, no share issuance | O1–O3 | Negative owner cash flow is included in the DCF; share count stays constant. |
| Share denominator | 1,346.426719 million **D/J** | O1–O4 | Gross price-independent exposure from common shares, awards, options, warrants, ESPP shares and convertible underliers. GAAP diluted shares were only 958.163 million because anti-dilutive and contingent instruments were excluded during losses. This gross denominator ignores treasury-stock proceeds, capped calls, vesting and possible cash settlement; it is conservative and partly double-counts convertibles treated as debt. [S1, cover and Note 13.] |

### Taxes, terminal growth and returns

| Assumption | Value | Outcomes | Basis |
|---|---:|---|---|
| Initial federal NOL | $3.0 billion **S** | O1–O3 | December 31, 2025 federal NOL; state NOL was $2.4 billion. [S3, Note 16.] |
| Normal tax rate | 25% **J** | O1–O3 | Approximately 21% federal plus state/local tax. The filing carried a full valuation allowance, so losses receive no modeled tax benefit. |
| NOL use | Up to 80% of positive pretax income; losses increase the modeled NOL **D/J** | O1–O3 | Post-2017 NOL use is limited to 80% of taxable income. This yields approximately a 5% cash tax rate while sufficient NOL remains. Section 382 limitations are not quantified and could reduce use. [S3, Note 16.] |
| Terminal tax | 25% without NOL benefit **J** | O1–O3 | A perpetual business cannot rely indefinitely on finite tax attributes. |
| Terminal growth `g` | 4.00% **J** | O1–O3 | Simple sum of the Federal Reserve’s September 2026 longer-run 2.0% real GDP and 2.0% PCE inflation medians. [S4, Table 1.] |
| O1 return on new capital `R` | 14.00%; reinvests 28.57% of NOPAT **J** | O1 | O1 alone assumes a structural data/scale moat. Carvana’s nine-month operating margin was 9.04%, while an annualized after-tax ROIC proxy was 26.56%: annualized $1,975 million operating income × 79%, divided by debt plus equity less cash. The 14% assumption substantially haircuts that benchmark because homes are less fungible and liquid than vehicles. [S5, Part I, Item 1.] |
| O2/O3 `R` | 9.32% = `r`; reinvest 42.92% of NOPAT | O2, O3 | Neither outcome has a terminal moat. |
| Opendoor past ROIC | −236.92% **D** | Comparison | TTM published operating loss $640 million plus $98 million reclassified property financing, divided by $311.5 million average net operating invested capital. No tax benefit is credited because of the valuation allowance. The extreme negative figure reflects the small net operating-capital base after inventory debt is netted, not a forecast. |

### Liquidation assumptions

Inventory recovery of 80%, other-asset recovery of 50%, and wind-down cost equal to 5% of inventory are judgments. The balance-sheet inputs are sourced from the September 30 filing. Inventory had only recently expanded to $2.568 billion, and cohort resale economics were unresolved; neither book value nor the severe haircut can be verified before those homes sell.

### Sensitivity construction

- Discount-rate sensitivities change `r` by exactly 100 basis points. For O2 and O3, `R` changes with `r` because they have no moat; O1’s benchmark-based 14% return stays fixed.
- “Without new borrowing” holds existing debt outstanding and refinanced but sets borrowing on new investment to zero.
- “Ratios held at the pre-fade year” holds P5 operating margin, capex/revenue, D&A/revenue and NWC/revenue through P10. Other reinvestment follows the base path, and terminal reinvestment continues to use `g/R`.
- Bracketed sensitivity figures below are unfloored. Reported values outside brackets are floored at zero.

## Sources and limitations

All sources were retrieved November 24, 2026.

- **S1 — U.S. Securities and Exchange Commission:** [Opendoor Technologies Inc., Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm), cover; Part I, Item 1, Condensed Consolidated Balance Sheets and Statements of Operations; Notes 5, 10 and 13; Item 2, liquidity, adjusted EBITDA reconciliation and property-financing disclosures.
- **S2 — Opendoor Technologies Inc.:** [“Opendoor Reports Third Quarter 2026 Financial Results”](https://investor.opendoor.com/news-releases/news-release-details/opendoor-reports-third-quarter-2026-financial-results), November 5, 2026, “Management Objectives,” Q3 Key Highlights and “Q4 2026 Outlook.”
- **S3 — U.S. Securities and Exchange Commission:** [Opendoor Technologies Inc., 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm), Part II, Items 7–8; adjusted EBITDA reconciliation; Note 16, income taxes and NOLs.
- **S4 — Federal Reserve:** [September 16, 2026 FOMC Projections Materials](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), Table 1, longer-run real GDP and PCE inflation medians.
- **S5 — U.S. Securities and Exchange Commission:** [Carvana Co., Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1690820/000169082026000067/cvna-20260930.htm), Part I, Item 1, balance sheet and nine-month statement of operations.
- **S6 — U.S. Department of the Treasury:** [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 24, 2026 row, 10-year column.
- **S7 — Aswath Damodaran, NYU Stern:** [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 implied ERP, trailing 12 months with adjusted payout.

Principal limitations are the absence of company product-level revenue and margin, lack of FY2027 guidance, unknown post-September inventory transactions, uncertain ROAD Act implementation, no cohort-level economics for the 2026 inventory build, and the price- and vesting-sensitive share denominator. The service transaction schedule is therefore a modeling proxy, not a claim about reported customers.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R and NOPAT reinvestment | Benchmark or peer for R |
|---|---:|---|---|---|---|
| O1 | 7.00% | Carvana nine-month operating margin 9.04%; haircut for less-fungible, slower-turning homes | Outcome-specific structural data/know-how plus cost/scale moat | 14.00%; `g/R = 28.57%` | Carvana annualized after-tax ROIC proxy 26.56% |
| O2 | 1.50% | Judgment: positive ordinary-market contribution economics but no demonstrated durable consolidated margin | None | 9.32% = `r`; `g/R = 42.92%` | None at `r` |
| O3 | 5.00% | Judgment: service-led economics are undisclosed and no clean directly comparable segment exists | None | 9.32% = `r`; `g/R = 42.92%` | None at `r` |

## Sensitivities

Per-share values; bracketed amounts are unfloored where the reported value is zero.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $4.990 | $3.135 | $3.269 | $2.618 |
| O2 | $0.000 [$(0.364)] | $0.000 [$(0.394)] | $0.000 [$(0.518)] | $0.000 [$(0.766)] |
| O3 | $0.124 | $0.000 [$(0.006)] | $0.000 [$(0.096)] | $0.000 [$(0.373)] |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scaled platform | 0.25 | $3.886 |
| O2 | Cyclical merchant | 0.45 | $0.000 |
| O3 | Asset-light pivot | 0.20 | $0.048 |
| O4 | Capital restructuring | 0.10 | $0.000 |
| **Probability-weighted** |  | **1.00** | **$0.981** |