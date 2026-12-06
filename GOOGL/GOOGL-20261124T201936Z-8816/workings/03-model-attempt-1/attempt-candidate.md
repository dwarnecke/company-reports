# Alphabet Inc. (GOOGL) — Model

**Constants:** `r = 9.33% D = 4.92% S` nominal 10-year Treasury par yield dated November 23, 2026 ([U.S. Treasury, Daily Treasury Par Yield Curve, 11/23/2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41% S` implied US equity-risk premium dated November 1, 2026, trailing 12 months with adjusted payout ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date `2026-11-24 S` from the shell; diluted shares `12.368bn S`; excess assets `USD327.037bn D/J`; debt share `L = 31.2685% D`; units below are `USD billions`, except per-share values in USD and rates. All sources were retrieved November 24, 2026.

`S` means sourced, `D` derived, and `J` judgment. Exact calculations use `[decimal]` arithmetic and repeated multiplication for discount factors in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261124T201936Z-8816/workings/03-model-dcf.ps1). The known-value check passed: `1/(1+10%)² = 0.826446`.

The schedules use:

- `NI common = operating income − interest − tax − preferred dividends`. Securities gains and interest income are excluded.
- `Owner CF = NI common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.
- `Net borrowing = L × (capex − D&A + working-capital investment + other reinvestment)`.
- Operating invested capital increases by net investment; debt increases by net borrowing; the equity-funding balance is the balancing amount. Excess assets remain outside that operating balance sheet.
- Negative owner cash flow is an owner contribution at period end, discounted at `r`, without issuing shares.
- The common base discount factors for periods 1–10 are `0.914662, 0.836607, 0.765212, 0.699911, 0.640182, 0.585550, 0.535580, 0.489875, 0.448070, 0.409833`.

## O1 — Embedded AI

| P | End | Services | Cloud | Other | Revenue | OI | SBC expense | NI common | D&A | Capex | WC inv. | Other reinv. | Borrow | Owner CF | Invested capital | Debt | Equity funding |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 417.7 | 135.1 | 2.0 | 554.8 | 169.2 | 38.8 | 130.8 | 41.6 | 210.8 | 27.7 | 5.5 | 63.3 | (8.3) | 605.9 | 201.0 | 404.8 |
| 2 | 2028-11-24 | 459.5 | 175.6 | 2.5 | 637.6 | 200.4 | 41.4 | 153.8 | 57.4 | 210.4 | 19.1 | 6.4 | 55.8 | 31.1 | 784.4 | 256.9 | 527.5 |
| 3 | 2029-11-24 | 500.9 | 217.8 | 3.0 | 721.6 | 230.6 | 43.3 | 176.9 | 75.8 | 202.1 | 18.0 | 7.2 | 47.4 | 72.7 | 935.9 | 304.2 | 631.7 |
| 4 | 2030-11-24 | 540.9 | 261.3 | 3.4 | 805.7 | 259.4 | 46.7 | 199.0 | 88.6 | 185.3 | 16.1 | 8.1 | 37.8 | 115.9 | 1,056.8 | 342.0 | 714.8 |
| 5 | 2031-11-24 | 578.8 | 303.1 | 3.9 | 885.8 | 284.3 | 49.6 | 217.8 | 93.0 | 168.3 | 13.3 | 7.1 | 29.9 | 152.1 | 1,152.5 | 371.9 | 780.5 |
| 6 | 2032-11-24 | 613.5 | 342.5 | 4.2 | 960.3 | 307.0 | 51.9 | 235.1 | 96.0 | 153.7 | 11.5 | 7.7 | 24.0 | 182.3 | 1,229.3 | 396.0 | 833.3 |
| 7 | 2033-11-24 | 647.3 | 376.8 | 4.6 | 1,028.7 | 327.4 | 53.5 | 250.7 | 97.7 | 144.0 | 10.3 | 7.2 | 19.9 | 206.9 | 1,293.1 | 415.9 | 877.1 |
| 8 | 2034-11-24 | 679.6 | 406.9 | 4.9 | 1,091.4 | 346.2 | 54.6 | 265.3 | 98.2 | 131.0 | 8.7 | 7.6 | 15.4 | 231.5 | 1,342.2 | 431.3 | 910.9 |
| 9 | 2035-11-24 | 710.2 | 431.4 | 5.1 | 1,146.7 | 359.3 | 57.3 | 275.3 | 97.5 | 126.1 | 8.0 | 8.0 | 14.0 | 244.5 | 1,386.9 | 445.2 | 941.6 |
| 10 | 2036-11-24 | 738.6 | 450.8 | 5.3 | 1,194.7 | 374.4 | 59.7 | 287.0 | 95.6 | 119.5 | 8.4 | 8.4 | 12.7 | 259.1 | 1,427.5 | 458.0 | 969.6 |

Period 11 has NOPAT of `315.4`, NI of `298.7`, net investment of `90.1`, net borrowing of `28.2`, and owner cash flow of `236.8`. With `R=14.00%` and `g/R=28.57%`, terminal value is `4,442.3`. PV of periods 1–10 is `799.3`; PV of terminal value is `1,820.6`; adding excess assets gives common equity of `2,946.9`, or **$238.27 per share**. Unfloored and floored values are both $238.27.

## O2 — Agent Displacement

| P | End | Services | Cloud | Other | Revenue | OI | SBC expense | NI common | D&A | Capex | WC inv. | Other reinv. | Borrow | Owner CF | Invested capital | Debt | Equity funding |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 395.2 | 125.8 | 1.8 | 522.8 | 127.3 | 36.6 | 96.9 | 39.2 | 177.7 | 15.7 | 4.2 | 49.5 | (12.0) | 561.7 | 187.2 | 374.5 |
| 2 | 2028-11-24 | 395.2 | 157.2 | 2.1 | 554.5 | 119.5 | 38.8 | 88.8 | 49.9 | 144.2 | 5.5 | 4.4 | 32.6 | 17.1 | 666.0 | 219.8 | 446.2 |
| 3 | 2029-11-24 | 375.4 | 185.5 | 2.3 | 563.3 | 103.8 | 39.4 | 75.5 | 56.3 | 101.4 | (5.6) | 4.5 | 13.7 | 45.3 | 709.9 | 233.6 | 476.4 |
| 4 | 2030-11-24 | 349.1 | 211.5 | 2.5 | 563.1 | 91.1 | 36.6 | 65.3 | 56.3 | 67.6 | (5.6) | 3.9 | 3.0 | 58.7 | 719.5 | 236.6 | 482.9 |
| 5 | 2031-11-24 | 324.7 | 232.6 | 2.7 | 560.0 | 83.6 | 34.7 | 59.1 | 50.4 | 50.4 | (2.8) | 3.9 | 0.4 | 58.3 | 720.6 | 236.9 | 483.7 |
| 6 | 2032-11-24 | 308.4 | 251.3 | 2.8 | 562.5 | 83.5 | 33.8 | 59.0 | 45.0 | 45.0 | 0.0 | 3.9 | 1.2 | 56.3 | 724.6 | 238.1 | 486.4 |
| 7 | 2033-11-24 | 299.2 | 266.3 | 2.9 | 568.5 | 86.4 | 33.0 | 61.3 | 42.6 | 45.5 | 1.7 | 4.0 | 2.7 | 55.5 | 733.1 | 240.8 | 492.3 |
| 8 | 2034-11-24 | 296.2 | 279.6 | 3.1 | 578.9 | 90.5 | 32.4 | 64.6 | 40.5 | 46.3 | 2.9 | 4.1 | 4.0 | 55.8 | 745.8 | 244.8 | 501.0 |
| 9 | 2035-11-24 | 302.1 | 292.2 | 3.2 | 597.5 | 98.3 | 32.9 | 70.7 | 41.8 | 47.8 | 4.2 | 4.2 | 4.5 | 60.9 | 760.2 | 249.3 | 510.9 |
| 10 | 2036-11-24 | 314.2 | 303.9 | 3.3 | 621.4 | 106.7 | 34.2 | 77.3 | 43.5 | 49.7 | 4.4 | 4.4 | 4.7 | 67.1 | 775.1 | 253.9 | 521.1 |

Period 11 has NOPAT of `89.9`, NI of `80.6`, net investment of `38.5`, net borrowing of `12.0`, and owner cash flow of `54.1`. With no company-wide moat large enough to carry terminal economics, `R=r=9.33%`; `g/R=42.87%`. Terminal value is `1,015.8`. PV of periods 1–10 is `261.3`; PV of terminal value is `416.3`; equity is `1,004.6`, or **$81.23 per share**. No floor binds.

## O3 — Compute Platform

| P | End | Services | Cloud | Other | Revenue | OI | SBC expense | NI common | D&A | Capex | WC inv. | Other reinv. | Borrow | Owner CF | Invested capital | Debt | Equity funding |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 406.4 | 158.4 | 1.9 | 566.8 | 155.5 | 42.5 | 119.7 | 42.5 | 238.0 | 45.3 | 8.5 | 78.0 | (51.7) | 652.7 | 215.7 | 437.0 |
| 2 | 2028-11-24 | 430.8 | 237.6 | 2.3 | 670.7 | 179.9 | 47.0 | 136.6 | 60.4 | 254.9 | 40.2 | 10.1 | 76.5 | (31.6) | 897.5 | 292.2 | 605.3 |
| 3 | 2029-11-24 | 448.1 | 320.7 | 2.6 | 771.5 | 205.2 | 50.1 | 155.0 | 84.9 | 254.6 | 30.9 | 11.6 | 66.3 | 9.2 | 1,109.7 | 358.6 | 751.1 |
| 4 | 2030-11-24 | 457.0 | 400.9 | 3.0 | 860.9 | 226.7 | 53.4 | 170.5 | 103.3 | 241.1 | 25.8 | 11.2 | 54.6 | 50.4 | 1,284.4 | 413.2 | 871.2 |
| 5 | 2031-11-24 | 461.6 | 481.1 | 3.3 | 946.0 | 254.4 | 56.8 | 191.0 | 113.5 | 227.0 | 23.6 | 11.4 | 46.4 | 88.9 | 1,433.0 | 459.7 | 973.3 |
| 6 | 2032-11-24 | 470.8 | 558.1 | 3.5 | 1,032.4 | 283.2 | 59.9 | 212.6 | 123.9 | 216.8 | 20.6 | 11.4 | 39.1 | 126.8 | 1,557.9 | 498.7 | 1,059.2 |
| 7 | 2033-11-24 | 485.0 | 630.6 | 3.7 | 1,119.3 | 311.4 | 61.6 | 234.0 | 128.7 | 201.5 | 16.8 | 11.2 | 31.5 | 164.8 | 1,658.6 | 530.2 | 1,128.4 |
| 8 | 2034-11-24 | 501.9 | 693.7 | 3.9 | 1,199.5 | 337.7 | 63.6 | 254.2 | 131.9 | 191.9 | 14.4 | 12.0 | 27.0 | 194.9 | 1,745.0 | 557.2 | 1,187.8 |
| 9 | 2035-11-24 | 522.0 | 742.2 | 4.1 | 1,268.4 | 361.1 | 63.4 | 272.1 | 126.8 | 177.6 | 12.7 | 12.7 | 23.8 | 219.8 | 1,821.1 | 581.0 | 1,240.1 |
| 10 | 2036-11-24 | 542.9 | 779.4 | 4.3 | 1,326.5 | 379.2 | 66.3 | 286.0 | 119.4 | 159.2 | 13.3 | 13.3 | 20.7 | 240.4 | 1,887.4 | 601.8 | 1,285.7 |

Period 11 has NOPAT of `319.5`, NI of `297.5`, net investment of `91.3`, net borrowing of `28.5`, and owner cash flow of `234.8`. The outcome-dependent Cloud/TPU moat supports `R=14.00%`, giving `g/R=28.57%`. Terminal value is `4,405.1`. PV of periods 1–10 is `480.5`; PV of terminal value is `1,805.4`; equity is `2,612.9`, or **$211.26 per share**. No floor binds.

## O4 — Capacity Trap

| P | End | Services | Cloud | Other | Revenue | OI | SBC expense | NI common | D&A | Capex | WC inv. | Other reinv. | Borrow | Owner CF | Invested capital | Debt | Equity funding |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 414.0 | 144.4 | 1.8 | 560.2 | 143.2 | 42.0 | 109.8 | 42.0 | 235.3 | 39.2 | 5.6 | 74.4 | (53.9) | 641.4 | 212.2 | 429.3 |
| 2 | 2028-11-24 | 451.2 | 195.0 | 2.1 | 648.3 | 143.0 | 51.9 | 106.9 | 58.3 | 259.3 | 32.4 | 6.5 | 75.0 | (58.0) | 881.3 | 287.2 | 594.1 |
| 3 | 2029-11-24 | 487.3 | 233.9 | 2.3 | 723.6 | 140.7 | 57.9 | 102.9 | 79.6 | 246.0 | 21.7 | 7.2 | 61.1 | (31.4) | 1,076.7 | 348.3 | 728.4 |
| 4 | 2030-11-24 | 521.4 | 257.3 | 2.5 | 781.3 | 138.6 | 58.6 | 99.6 | 101.6 | 195.3 | 7.8 | 7.8 | 34.2 | 24.4 | 1,186.1 | 382.5 | 803.6 |
| 5 | 2031-11-24 | 552.7 | 267.6 | 2.7 | 823.0 | 146.1 | 57.6 | 104.4 | 115.2 | 123.5 | (16.5) | 4.1 | (1.3) | 107.3 | 1,182.0 | 381.2 | 800.8 |
| 6 | 2032-11-24 | 583.1 | 273.0 | 2.8 | 858.9 | 175.1 | 55.8 | 128.0 | 111.7 | 85.9 | (8.6) | 2.6 | (9.9) | 149.8 | 1,150.2 | 371.2 | 778.9 |
| 7 | 2033-11-24 | 612.3 | 281.2 | 2.9 | 896.4 | 212.9 | 53.8 | 158.9 | 98.6 | 71.7 | 0.0 | 2.7 | (7.6) | 175.6 | 1,126.0 | 363.7 | 762.3 |
| 8 | 2034-11-24 | 639.8 | 292.4 | 3.1 | 935.3 | 243.1 | 54.2 | 183.7 | 84.2 | 74.8 | 4.7 | 2.8 | (0.6) | 185.0 | 1,124.1 | 363.1 | 761.0 |
| 9 | 2035-11-24 | 665.4 | 304.1 | 3.2 | 972.7 | 269.2 | 53.5 | 204.8 | 77.8 | 77.8 | 6.8 | 2.9 | 3.0 | 198.1 | 1,133.8 | 366.1 | 767.7 |
| 10 | 2036-11-24 | 692.1 | 316.3 | 3.3 | 1,011.6 | 287.6 | 55.6 | 219.6 | 75.9 | 80.9 | 7.1 | 3.0 | 4.7 | 209.2 | 1,149.0 | 370.9 | 778.1 |

Negative borrowing in periods 5–8 represents repayment of `L` times negative net investment as the overbuilt asset base runs down.

Period 11 has NOPAT of `242.3`, NI of `228.8`, net investment of `80.8`, net borrowing of `25.3`, and owner cash flow of `173.3`. Search and YouTube survive, but infrastructure does not earn a moat return; the surviving consumer moat supports a reduced `R=12.00%`, so `g/R=33.33%`. Terminal value is `3,250.9`. PV of periods 1–10 is `410.8`; PV of terminal value is `1,332.3`; equity is `2,070.2`, or **$167.38 per share**. No floor binds.

## O5 — Court Unbundling

| P | End | Services | Cloud | Other | Revenue | OI | SBC expense | NI common | D&A | Capex | WC inv. | Other reinv. | Borrow | Owner CF | Invested capital | Debt | Equity funding |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 402.7 | 130.4 | 1.8 | 535.0 | 142.4 | 37.4 | 109.1 | 40.1 | 192.6 | 21.4 | 5.3 | 56.0 | (14.1) | 582.6 | 193.7 | 388.8 |
| 2 | 2028-11-24 | 414.8 | 167.0 | 2.1 | 583.8 | 143.8 | 40.9 | 108.2 | 52.5 | 181.0 | 11.7 | 5.8 | 45.6 | 7.9 | 728.5 | 239.4 | 489.1 |
| 3 | 2029-11-24 | 406.5 | 200.4 | 2.3 | 609.2 | 139.5 | 39.6 | 103.6 | 64.0 | 158.4 | 6.1 | 6.1 | 33.3 | 30.4 | 835.1 | 272.7 | 562.4 |
| 4 | 2030-11-24 | 394.3 | 230.4 | 2.5 | 627.2 | 135.6 | 38.9 | 99.9 | 69.0 | 131.7 | 0.0 | 6.3 | 21.6 | 52.4 | 904.1 | 294.3 | 609.8 |
| 5 | 2031-11-24 | 386.4 | 258.1 | 2.7 | 647.1 | 135.8 | 38.8 | 99.2 | 67.9 | 110.0 | 1.9 | 5.8 | 15.6 | 65.0 | 953.9 | 309.9 | 644.1 |
| 6 | 2032-11-24 | 386.4 | 281.3 | 2.8 | 670.5 | 140.0 | 38.9 | 102.1 | 67.0 | 93.9 | 3.4 | 5.4 | 11.1 | 77.7 | 989.5 | 321.0 | 668.5 |
| 7 | 2033-11-24 | 394.1 | 301.0 | 2.9 | 698.0 | 149.3 | 38.4 | 109.2 | 62.8 | 83.8 | 4.9 | 5.6 | 9.8 | 87.6 | 1,020.9 | 330.8 | 690.1 |
| 8 | 2034-11-24 | 405.9 | 319.0 | 3.1 | 728.0 | 158.0 | 38.6 | 116.0 | 61.9 | 72.8 | 5.1 | 5.1 | 6.6 | 101.4 | 1,042.0 | 337.4 | 704.6 |
| 9 | 2035-11-24 | 422.2 | 335.0 | 3.2 | 760.3 | 167.4 | 38.0 | 123.3 | 60.8 | 68.4 | 5.3 | 5.3 | 5.7 | 110.8 | 1,060.2 | 343.1 | 717.1 |
| 10 | 2036-11-24 | 439.1 | 348.4 | 3.3 | 790.7 | 174.8 | 39.5 | 129.1 | 59.3 | 63.3 | 5.5 | 5.5 | 4.7 | 118.8 | 1,075.3 | 347.8 | 727.5 |

Period 11 has NOPAT of `147.3`, NI of `134.6`, net investment of `53.5`, net borrowing of `16.7`, and owner cash flow of `97.8`. YouTube and residual search-quality advantages support `R=11.00%`; `g/R=36.36%`. Terminal value is `1,834.4`. PV of periods 1–10 is `335.7`; PV of terminal value is `751.8`; equity is `1,414.5`, or **$114.37 per share**. No floor binds.

## O6 — Autonomy Network

| P | End | Services | Cloud | Other | Revenue | OI | SBC expense | NI common | D&A | Capex | WC inv. | Other reinv. | Borrow | Owner CF | Invested capital | Debt | Equity funding |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 414.0 | 130.4 | 2.8 | 547.2 | 163.6 | 41.0 | 126.3 | 41.0 | 213.4 | 27.4 | 10.9 | 65.9 | (18.5) | 614.0 | 203.6 | 410.4 |
| 2 | 2028-11-24 | 451.2 | 167.0 | 4.7 | 622.9 | 189.1 | 43.6 | 144.5 | 56.1 | 218.0 | 24.9 | 12.5 | 62.3 | 7.5 | 813.3 | 265.9 | 547.4 |
| 3 | 2029-11-24 | 487.3 | 203.7 | 7.5 | 698.5 | 212.7 | 45.4 | 162.0 | 69.9 | 216.5 | 21.0 | 12.6 | 56.4 | 38.1 | 993.5 | 322.3 | 671.3 |
| 4 | 2030-11-24 | 521.4 | 240.4 | 11.3 | 773.1 | 233.5 | 47.9 | 177.4 | 85.0 | 208.7 | 19.3 | 12.4 | 48.6 | 70.6 | 1,148.9 | 370.8 | 778.1 |
| 5 | 2031-11-24 | 552.7 | 276.4 | 15.8 | 844.9 | 254.9 | 50.7 | 192.9 | 92.9 | 194.3 | 16.9 | 12.7 | 41.0 | 102.9 | 1,279.9 | 411.8 | 868.1 |
| 6 | 2032-11-24 | 583.1 | 309.6 | 20.5 | 913.2 | 272.6 | 53.0 | 205.8 | 95.9 | 182.6 | 16.4 | 12.8 | 36.3 | 126.1 | 1,395.9 | 448.1 | 947.8 |
| 7 | 2033-11-24 | 612.3 | 340.5 | 25.0 | 977.9 | 289.7 | 53.8 | 218.3 | 97.8 | 166.2 | 14.7 | 12.7 | 30.0 | 152.5 | 1,491.7 | 478.0 | 1,013.7 |
| 8 | 2034-11-24 | 639.8 | 367.8 | 29.0 | 1,036.7 | 305.5 | 54.9 | 230.0 | 98.5 | 155.5 | 12.4 | 12.4 | 25.6 | 173.7 | 1,573.6 | 503.6 | 1,070.0 |
| 9 | 2035-11-24 | 665.4 | 389.8 | 31.9 | 1,087.2 | 321.6 | 54.4 | 242.1 | 97.8 | 141.3 | 10.9 | 12.0 | 20.7 | 196.6 | 1,639.9 | 524.4 | 1,115.6 |
| 10 | 2036-11-24 | 692.1 | 407.4 | 33.5 | 1,133.0 | 335.6 | 56.6 | 252.7 | 96.3 | 124.6 | 11.3 | 11.3 | 15.9 | 217.7 | 1,690.9 | 540.3 | 1,150.6 |

Period 11 has NOPAT of `282.7`, NI of `263.0`, net investment of `80.8`, net borrowing of `25.3`, and owner cash flow of `207.5`. The combined core-platform and mature autonomous-network moat supports `R=14.00%`; `g/R=28.57%`. Terminal value is `3,893.2`. PV of periods 1–10 is `551.7`; PV of terminal value is `1,595.6`; equity is `2,474.4`, or **$200.06 per share**. No floor binds.

## O7 — Structural Split recovery

This is valued as common-share recovery rather than an eighth going-concern DCF. O1’s operating cash-flow PV of `2,619.9` is treated as the realizable value of the separated operating businesses. A `15% J` reduction for separation taxes, duplicated functions, stranded infrastructure and execution leakage produces operating recovery of `2,226.9`. Adding net excess assets of `327.0` gives common recovery of `2,553.9`, or **$206.49 per share**. The unfloored value is also $206.49.

The 15% deduction is a judgment, not a quoted transaction cost. A balance-sheet liquidation would materially understate the value of Search, YouTube, Cloud and their internally developed intangible assets; conversely, using O1 without separation leakage would ignore the cause of O7.

# Material assumptions

## Common assumptions

| Assumption | Value and outcomes | Evidence and treatment |
|---|---|---|
| Period-one calendar bridge | All going-concern outcomes: 38/365 of a common Q4-2026 annual run rate plus 327/365 of an outcome-specific 2027 rate. Common Q4 annual rates are Services `393.2`, Cloud `144.0`, Other Bets `1.6`. | Q3 annualized revenue was about `510.3`; Services revenue grew 11%, Cloud 103%, and management expected Q4 Services comparisons to become harder, TPU sales to scale, Cloud margins to face third-party-compute pressure, and 2027 capex to increase significantly. [Alphabet Q3 call, CFO outlook and segment discussion](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/). The exact bridge rates are judgments rather than guidance. |
| Segment starting point | TTM Services `376.341 D`, Cloud `93.169 D`, Other Bets `1.535 D`; the immaterial `0.053` hedging gain is excluded from forecast segment revenue. | FY2025 plus 9M26 minus 9M25 from [Alphabet Q3 2026 Form 10-Q, Note 15, pp. 41–43](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) and the 2025 Form 10-K. |
| Tax | `19.0% J`, applied to positive pretax income in all periods and outcomes. No tax benefit is modeled for negative pretax income. | Q3/9M26 effective rates were 18.2%/19.0%; FY2025 was 16.8%; statutory federal rate was 21%; FY2025 cash taxes were `21.526`, or 13.6% of pretax income. Most disclosed NOLs and credits were considered unlikely to be realized, so none is separately used. [Q3 10-Q, Note 14](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm); [2025 10-K, Note 14, pp. 83–85](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm). |
| Interest and investment income | Cash interest `4.50% J` on opening gross debt; existing debt is refinanced. No interest income, equity gains or other investment income is forecast. | Debt effective rates range from below 1% to above 7%; Q3 2026 issuances had weighted coupons around 5.55%–5.82%; Waymo’s loan is term SOFR plus 5.25%. Nine-month interest expense was `2.778`, plus `1.0` capitalized. Securities gains of `127.282` and interest income of `4.579` are explicitly removed. [Q3 10-Q, Notes 6–7](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm). |
| Preferred financing | Common NI deducts `1.203125` in periods 1–2 and `0.601563` in period 3; no dividend thereafter. The `19.250` liquidation/conversion claim is deducted from excess assets. | 385m depositary shares at $50 liquidation preference imply `19.250`; dividends are 6.25%, and mandatory conversion is around May 15, 2029. This is a conservative proxy for the value transferred on conversion because final conversion and capped-call offsets are unknown. [Q3 10-Q, Note 11, pp. 35–37](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm). |
| Share count | `12.368bn S`, held constant. | Latest Q3 diluted weighted-average shares, [Q3 10-Q, Note 12, pp. 38–40](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm). This avoids assuming further equity issuance, as instructed. |
| SBC | Expensed within segment and corporate margins; never added back to owner cash flow. Outcome-specific ratios are listed below. | Alphabet reported Q3 SBC of `8.7` and 9M26 SBC of `23.9`, with `61.8` unrecognized over 2.8 years. [Q3 10-Q, Note 13, p. 40](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm). |
| Invested capital and borrowing | Opening operating invested capital `403.339 D = 126.118 debt + 677.549 equity − 400.328 cash and investments`. `L=126.118/403.339=31.2685%`. Gross opening debt for interest is `137.707`, including post-quarter debt. | September debt and equity are sourced from the Q3 balance sheet and Note 6. Each period borrows or repays `L × net investment`. Lender availability is uncertain, so the required no-borrowing sensitivity is shown. |
| Post-quarter cash | Add `11.5886 D`: €6bn November notes translated at `1.0981` plus the $5bn Waymo loan. The same amount is added to opening debt. | [Alphabet November 5, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1652044/000119312526449835/d174184d8k.htm); [Federal Reserve H.10, November 23 release, November 20 euro row](https://www.federalreserve.gov/releases/h10/current/); Waymo loan in Q3 10-Q Note 6. No undisclosed use of the proceeds before November 24 is assumed. |
| Excess assets | `327.037 D/J = 265.098 cash/marketable + 135.230 nonmarketable + 11.589 post-quarter cash − 11.777 minimum cash − 27.833 deferred tax − 12.219 long-term tax payable − 13.800 accrued legal claims − 19.250 preferred claim`. | Balance-sheet amounts and accrued claims are sourced from [Q3 10-Q, balance sheet, Notes 3 and 11, and MD&A pp. 56–57](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm). Minimum cash is `2.5% J` of TTM revenue. No separately identifiable trapped-cash deduction is available; tax claims are deducted instead. |
| Liability classification | Operating leases, deferred revenue, accounts payable, accrued expenses and any immaterial pension obligations are operating. Debt and the Waymo term loan are financing. Preferred stock is a separate common-equity claim. | Operating lease assets and liabilities are reported together and lease expense is already in operating costs. Waymo’s borrowing is a term loan, not a warehouse facility tied to a specific financial asset. Uncommenced leases are reflected through capex and operating-cost paths. |
| Long-run growth | `g=4.00% J`: 2.0% longer-run real GDP plus 2.0% longer-run PCE inflation. | [Federal Reserve, September 16, 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm). Alphabet is global, so this is a nominal-dollar benchmark rather than a company forecast. |
| Past ROIC | `32.03% D = 159.476 normalized TTM operating income × (1−19%) / 403.339 ending invested capital`. | TTM operating income was adjusted for `2.5` of identified legal charges. Ending, rather than average, capital makes this a directional benchmark. |
| Terminal mechanics | Period-11 investment equals `(g/R) × NOPAT`; terminal owner CF equals NI minus investment plus `L × investment`; terminal value equals owner CF divided by `r−g`. | Required model convention. A moat outcome uses one `R` above `r`; O2 uses `R=r`. Rate sensitivities preserve the base `R−r` spread. |

## Outcome-specific operating assumptions

All sequences are percentages. Revenue growth sequences cover periods 2–10 because period 1 is built from the explicit calendar bridge. Margin, reinvestment and SBC sequences cover periods 1–10. “Other margin” can be below negative 100% because Other Bets has very small revenue and large fixed losses.

### O1 Embedded AI

- FY2027 annual rates used in the period-one bridge: Services `420.591`, Cloud `134.060`, Other Bets `2.042`.
- P2–P10 revenue growth: Services `[10, 9, 8, 7, 6, 5.5, 5, 4.5, 4]`; Cloud `[30, 24, 20, 16, 13, 10, 8, 6, 4.5]`; Other `[25, 20, 15, 12, 10, 8, 6, 5, 4]`.
- Segment margins: Services `[40.5, 40.5, 40.4, 40.3, 40.2, 40.1, 40, 40, 40, 40]`; Cloud `[30, 32, 33, 33, 32, 31, 30, 29, 28, 28]`; Other `[-500, -350, -250, -180, -120, -70, -30, 0, 5, 10]`; corporate cost/revenue `[5.5, 5.2, 5, 4.8, 4.6, 4.4, 4.2, 4, 4, 4]`.
- Reinvestment ratios: capex `[38, 33, 28, 23, 19, 16, 14, 12, 11, 10]`; D&A `[7.5, 9, 10.5, 11, 10.5, 10, 9.5, 9, 8.5, 8]`; WC `[5, 3, 2.5, 2, 1.5, 1.2, 1, 0.8, 0.7, 0.7]`; other reinvestment `[1, 1, 1, 1, 0.8, 0.8, 0.7, 0.7, 0.7, 0.7]`; SBC `[7, 6.5, 6, 5.8, 5.6, 5.4, 5.2, 5, 5, 5]`.
- Evidence: Q3 Services margin was 40.7%; Search revenue grew 12%, but AI Mode monetized below conventional Search. Cloud’s 36.2% Q3 margin preceded expected third-party-compute pressure. The path is therefore a judgment that monetization catches up while near-term infrastructure spending fades. [Alphabet Q3 call](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/).

### O2 Agent Displacement

- FY2027 rates: Services `395.386`, Cloud `123.660`, Other `1.870`.
- P2–P10 growth: Services `[0, -5, -7, -7, -5, -3, -1, 2, 4]`; Cloud `[25, 18, 14, 10, 8, 6, 5, 4.5, 4]`; Other `[15, 10, 8, 6, 5, 5, 4, 4, 4]`.
- Margins: Services `[36, 32, 27, 23, 20, 19, 19, 20, 21, 22]`; Cloud `[26, 27, 27, 26, 25, 24, 23, 22, 22, 22]`; Other `[-600, -500, -400, -300, -220, -160, -110, -80, -60, -40]`; corporate cost `[7, 7, 6.8, 6.5, 6, 5.5, 5, 4.8, 4.6, 4.5]`.
- Reinvestment: capex `[34, 26, 18, 12, 9, 8, 8, 8, 8, 8]`; D&A `[7.5, 9, 10, 10, 9, 8, 7.5, 7, 7, 7]`; WC `[3, 1, -1, -1, -0.5, 0, 0.3, 0.5, 0.7, 0.7]`; other `[0.8, 0.8, 0.8, 0.7, 0.7, 0.7, 0.7, 0.7, 0.7, 0.7]`; SBC `[7, 7, 7, 6.5, 6.2, 6, 5.8, 5.6, 5.5, 5.5]`.
- Evidence: management directly acknowledged lower AI Mode monetization, while the final search judgment requires data access and syndication. This is a judgment that interface displacement persists long enough to shrink Services before a smaller business stabilizes. [Alphabet Q3 call](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/); [DOJ/U.S. District Court, Search Final Judgment, Sections III–VI](https://www.justice.gov/atr/media/1421546/dl).

### O3 Compute Platform

- FY2027 rates: Services `407.988`, Cloud `160.059`, Other `1.956`.
- P2–P10 growth: Services `[6, 4, 2, 1, 2, 3, 3.5, 4, 4]`; Cloud `[50, 35, 25, 20, 16, 13, 10, 7, 5]`; Other `[20, 15, 12, 10, 8, 6, 5, 4.5, 4]`.
- Margins: Services `[39, 37, 35, 33, 32, 32, 32, 32, 32, 32]`; Cloud `[28, 30, 32, 33, 34, 34, 34, 34, 34, 34]`; Other `[-550, -400, -300, -220, -150, -100, -60, -30, 0, 5]`; corporate cost `[6.5, 6.2, 6, 5.8, 5.5, 5.2, 5, 4.8, 4.6, 4.5]`.
- Reinvestment: capex `[42, 38, 33, 28, 24, 21, 18, 16, 14, 12]`; D&A `[7.5, 9, 11, 12, 12, 12, 11.5, 11, 10, 9]`; WC `[8, 6, 4, 3, 2.5, 2, 1.5, 1.2, 1, 1]`; other `[1.5, 1.5, 1.5, 1.3, 1.2, 1.1, 1, 1, 1, 1]`; SBC `[7.5, 7, 6.5, 6.2, 6, 5.8, 5.5, 5.3, 5, 5]`.
- Evidence: Cloud grew 103%, backlog was `560.8`, and management expected a meaningful 2027 TPU ramp, but TPU revenue, margin and working capital are undisclosed. AWS generated a 38.6% nine-month operating margin and Microsoft Intelligent Cloud about 41.3%, supporting the possibility—but not certainty—of a durable 34% terminal Cloud margin. [Alphabet Q3 10-Q, Notes 2 and 15](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm); [Amazon Q3 2026 10-Q, Note 8, pp. 23–24](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm); [Microsoft FY2026 10-K, Item 7, Intelligent Cloud](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm).

### O4 Capacity Trap

- FY2027 rates: Services `416.389`, Cloud `144.460`, Other `1.870`.
- P2–P10 growth: Services `[9, 8, 7, 6, 5.5, 5, 4.5, 4, 4]`; Cloud `[35, 20, 10, 4, 2, 3, 4, 4, 4]`; Other `[15, 10, 8, 6, 5, 5, 4, 4, 4]`.
- Margins: Services `[40, 40, 39.5, 39, 39, 39, 39, 39, 39, 39]`; Cloud `[18, 10, 4, -2, -5, 0, 8, 14, 18, 20]`; Other `[-650, -550, -450, -350, -250, -180, -120, -80, -40, 0]`; corporate cost `[6.5, 7, 7, 6.5, 6, 5.5, 5, 4.8, 4.5, 4.5]`.
- Reinvestment: capex `[42, 40, 34, 25, 15, 10, 8, 8, 8, 8]`; D&A `[7.5, 9, 11, 13, 14, 13, 11, 9, 8, 7.5]`; WC `[7, 5, 3, 1, -2, -1, 0, 0.5, 0.7, 0.7]`; other `[1, 1, 1, 1, 0.5, 0.3, 0.3, 0.3, 0.3, 0.3]`; SBC `[7.5, 8, 8, 7.5, 7, 6.5, 6, 5.8, 5.5, 5.5]`.
- Evidence: Alphabet reported `924.4` of material purchase commitments, including `802.1` for infrastructure, inventory, energy and content, plus `130.5` of uncommenced leases. This path assumes those commitments produce underutilization rather than a demand collapse in consumer products. [Alphabet Q3 10-Q, Note 10 and MD&A pp. 56–57](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

### O5 Court Unbundling

- FY2027 rates: Services `403.787`, Cloud `128.861`, Other `1.870`.
- P2–P10 growth: Services `[3, -2, -3, -2, 0, 2, 3, 4, 4]`; Cloud `[28, 20, 15, 12, 9, 7, 6, 5, 4]`; Other `[15, 10, 8, 6, 5, 5, 4, 4, 4]`.
- Margins: Services `[37, 34, 31, 29, 28, 28, 29, 30, 30, 30]`; Cloud `[28, 29, 29, 28, 27, 26, 25, 24, 24, 24]`; Other `[-600, -500, -400, -300, -220, -160, -110, -80, -50, -30]`; corporate cost `[6, 6, 5.8, 5.7, 5.6, 5.5, 5.3, 5.2, 5, 5]`.
- Reinvestment: capex `[36, 31, 26, 21, 17, 14, 12, 10, 9, 8]`; D&A `[7.5, 9, 10.5, 11, 10.5, 10, 9, 8.5, 8, 7.5]`; WC `[4, 2, 1, 0, 0.3, 0.5, 0.7, 0.7, 0.7, 0.7]`; other `[1, 1, 1, 1, 0.9, 0.8, 0.8, 0.7, 0.7, 0.7]`; SBC `[7, 7, 6.5, 6.2, 6, 5.8, 5.5, 5.3, 5, 5]`.
- Evidence: search remedies restrict exclusivity and tying while requiring data access and syndication; ad-tech remedies require interoperability and constrain self-preferencing. Revenue and margins fall as those measures take effect, but consumer demand and YouTube remain. [Search Final Judgment](https://www.justice.gov/atr/media/1421546/dl); [DOJ, ad-tech ordered relief](https://www.justice.gov/opa/pr/department-justice-again-wins-substantial-relief-against-google).

### O6 Autonomy Network

- FY2027 rates: Services `416.389`, Cloud `128.861`, Other `2.898`.
- P2–P10 growth: Services `[9, 8, 7, 6, 5.5, 5, 4.5, 4, 4]`; Cloud `[28, 22, 18, 15, 12, 10, 8, 6, 4.5]`; Other `[70, 60, 50, 40, 30, 22, 16, 10, 5]`.
- Margins: Services `[40, 40, 39.8, 39.5, 39.2, 39, 39, 39, 39, 39]`; Cloud `[30, 31, 31, 30, 30, 29, 28, 27, 27, 27]`; Other `[-300, -150, -70, -25, -5, 5, 10, 15, 18, 20]`; corporate cost `[6, 5.8, 5.6, 5.4, 5.2, 5, 4.8, 4.6, 4.5, 4.5]`.
- Reinvestment: capex `[39, 35, 31, 27, 23, 20, 17, 15, 13, 11]`; D&A `[7.5, 9, 10, 11, 11, 10.5, 10, 9.5, 9, 8.5]`; WC `[5, 4, 3, 2.5, 2, 1.8, 1.5, 1.2, 1, 1]`; other `[2, 2, 1.8, 1.6, 1.5, 1.4, 1.3, 1.2, 1.1, 1]`; SBC `[7.5, 7, 6.5, 6.2, 6, 5.8, 5.5, 5.3, 5, 5]`.
- Evidence: Waymo had more than 300m autonomous miles and operations in 15 major US cities, but revenue per ride, fleet utilization, insurance, city contribution and capex remain undisclosed. The path is therefore deliberately probability-weighted in the prior stage rather than inferred from present revenue. [Alphabet Q3 call, Pichai prepared remarks](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/).

## Limitations and findings

- Every forward growth, margin and reinvestment path is a judgment. No stock price, analyst target, consensus estimate or reverse DCF was used.
- Period-one capex ranges from `177.7` to `238.0`, consistent with management’s `195–205` FY2026 guidance and statement that 2027 capex would increase significantly, but management had not provided 2027 dollars.
- Alphabet does not disclose segment capex, working capital, D&A, maintenance capex or Cloud services-versus-TPU-system revenue. Consolidated ratios are therefore applied to segment-derived revenue.
- TTM D&A is incomplete because Q4-2025 intangible amortization is not separately disclosed. Forecast D&A ratios are judgments informed by rising PPE and management’s warning about higher depreciation.
- Nonmarketable securities are carried at reported value and are concentrated in a small number of investments. Deducting total deferred-tax liabilities does not reproduce security-by-security tax basis.
- The fixed 4.5% debt cost ignores future yield-curve changes. Existing maturities are assumed refinanced, as required.
- The fixed debt share can overstate lender willingness in O2 or O4. The no-borrowing sensitivity quantifies this.
- Operating leases are treated as operating, so neither lease liabilities nor lease principal are added to debt. This avoids double counting rent already embedded in margins.
- The preferred claim treatment is conservative: it deducts the conversion claim and pre-conversion dividends while holding diluted shares fixed. Actual conversion and capped-call settlement could differ.
- Post-quarter loan and note proceeds are assumed still held on the valuation date because no intervening use was disclosed.
- O7’s 15% recovery haircut is not observable from a comparable forced separation.
- The base probability-weighted result is **$179.72 per share**, before the refute, compare and review stages.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| O1 | 31.34% | Alphabet normalized TTM operating margin `33.85% D`; Meta FoA Q3 margin 27% after unusually high costs ([Meta Q3 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm)) | Search query/quality scale and YouTube creator-audience network | 14.00% | Alphabet normalized past ROIC `32.03% D`; 14% is a conservative fraction of that benchmark |
| O2 | 17.17% | Meta consolidated Q3 margin 20%; model assumes materially weaker Search economics | None large enough; YouTube survives but does not carry company-wide terminal returns | 9.33% | None—set equal to `r` |
| O3 | 28.59% | AWS 9M26 margin `38.60% D`; Microsoft Intelligent Cloud FY26 margin `41.35% D` | Mature Cloud/TPU workload, software and lifecycle-cost moat | 14.00% | Alphabet normalized past ROIC `32.03%`; AWS and Microsoft demonstrate durable high cloud margins, though not segment ROIC |
| O4 | 28.43% | Alphabet FY2025 operating margin `32.03% D`; lower model margin reflects stranded compute cost | Search and YouTube survive; infrastructure itself has no moat | 12.00% | Alphabet normalized past ROIC `32.03%`, discounted for capital misallocation |
| O5 | 22.11% | Meta consolidated Q3 margin 20%; lower than Alphabet history after distribution/ad-tech erosion | YouTube and residual search-quality advantages | 11.00% | Alphabet normalized past ROIC `32.03%`, heavily discounted for remedy-driven loss of barriers |
| O6 | 29.62% | Alphabet normalized TTM margin `33.85%`; Other Bets reaches a 20% segment margin only after scale | Search/YouTube plus an outcome-dependent autonomous safety, regulatory and density network | 14.00% | Alphabet normalized past ROIC `32.03%`; no present Waymo ROIC is disclosed |

## Sensitivities

“Ratios held” keeps period-3 segment margins, corporate-cost ratio, capex, D&A and working-capital ratios through periods 4–10; revenue growth and other-reinvestment paths remain unchanged. Rate sensitivities preserve each outcome’s base `R−r` spread.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $289.85 | $202.36 | $212.52 | $201.63 |
| O2 | $91.56 | $73.51 | $70.26 | $76.70 |
| O3 | $261.34 | $176.63 | $181.95 | $146.35 |
| O4 | $203.69 | $141.84 | $144.40 | $65.59 |
| O5 | $134.33 | $100.10 | $98.14 | $95.06 |
| O6 | $244.63 | $169.16 | $174.41 | $152.06 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Embedded AI | 0.35 | **$238.27** |
| O2 | Agent Displacement | 0.20 | **$81.23** |
| O3 | Compute Platform | 0.15 | **$211.26** |
| O4 | Capacity Trap | 0.15 | **$167.38** |
| O5 | Court Unbundling | 0.08 | **$114.37** |
| O6 | Autonomy Network | 0.05 | **$200.06** |
| O7 | Structural Split | 0.02 | **$206.49** |