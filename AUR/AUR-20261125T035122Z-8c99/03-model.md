# Aurora Innovation, Inc. — Model stage

**Constants:** `r = 9.32% = 4.91%` U.S. Treasury nominal 10-year par yield dated November 24, 2026 ([Treasury daily curve, November 24 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41%` Damodaran implied U.S. equity-risk premium dated November 1, 2026, trailing 12 months with adjusted payout ([ERP page, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date `2026-11-24`; diluted AUR Class A-equivalent shares `2,164.918445m`; excess assets `$611.543478m`; `L = $0 debt / $785m invested capital = 0`; units are USD millions except per-share values, percentages and truck counts.

All linked sources were retrieved November 24, 2026. Forecast figures are derived from the stated sourced and judgment inputs. Displayed schedules are rounded; the valuation uses unrounded `[decimal]` arithmetic and repeated-multiplication discount factors. The reproducible calculation is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261125T035122Z-8c99/workings/03-model-dcf.ps1).

## Return and terminal framework

Aurora’s approximate historical TTM ROIC is `-$1,005m / (($785m + $696m) / 2) = -135.72%`. This is a derived pre-commercial measure using operating income and operating invested capital, not a normalized return.

| Outcome | `r` | Approx. past ROIC | Terminal `R` | Period-11 NOPAT reinvested, `g/R` |
|---|---:|---:|---:|---:|
| O1 Durable platform | 9.32% | (135.72%) | 15.00% | 16.6667% |
| O2 Competitive supplier | 9.32% | (135.72%) | 9.32% | 26.8240% |
| O3 Stalled niche | 9.32% | (135.72%) | 9.32% | 26.8240% |

Terminal growth is 2.50%. O1’s 15% return is above `r` because that outcome includes the research stage’s post-period-10 data, validation, workflow and scale moat. It remains well below the January 2026 lease-and-R&D-adjusted after-tax ROIC of 29.32% for system/application software and close to trucking’s 15.06% normalized ten-year ROIC; O2 and O3 have no enduring moat, so `R = r`. ([Damodaran, Return on Capital by Sector, headings and Software/Trucking rows](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html))

## O1 — Durable platform, probability 0.25

This outcome assumes Aurora turns the production system into repeatable validated deployments, DaaS scales broadly, and accumulated operating data, route-validation tools, customer workflows and fixed-cost scale become durable barriers.

### Operating schedule

SBC is included in R&D and SG&A and is shown only as a memorandum line; it is not added back. “Trucks T/D” means average TaaS/DaaS trucks. Revenue is the sole reportable Aurora Driver segment, separated into valuation driver rows.

| P | End date | Trucks T/D | Revenue T/D | Total revenue | Gross margin | R&D | SG&A | SBC included | Operating income | Operating margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 250 / 600 | 100.0 / 127.5 | 227.5 | 5% | 850 | 200 | 220 | (1,038.6) | (456.5%) |
| 2 | 2028-11-24 | 450 / 3,000 | 180.0 / 637.5 | 817.5 | 30% | 900 | 250 | 240 | (904.8) | (110.7%) |
| 3 | 2029-11-24 | 500 / 12,000 | 200.0 / 2,550.0 | 2,750.0 | 48% | 950 | 350 | 260 | 20.0 | 0.7% |
| 4 | 2030-11-24 | 500 / 28,000 | 200.0 / 5,950.0 | 6,150.0 | 60% | 1,050 | 500 | 275 | 2,140.0 | 34.8% |
| 5 | 2031-11-24 | 500 / 45,000 | 200.0 / 9,562.5 | 9,762.5 | 62% | 1,400 | 750 | 290 | 3,902.8 | 40.0% |
| 6 | 2032-11-24 | 500 / 65,000 | 200.0 / 13,812.5 | 14,012.5 | 63% | 1,900 | 1,050 | 300 | 5,877.9 | 41.9% |
| 7 | 2033-11-24 | 500 / 82,000 | 200.0 / 17,425.0 | 17,625.0 | 64% | 2,200 | 1,250 | 310 | 7,830.0 | 44.4% |
| 8 | 2034-11-24 | 500 / 96,000 | 200.0 / 20,400.0 | 20,600.0 | 64% | 2,400 | 1,400 | 320 | 9,384.0 | 45.6% |
| 9 | 2035-11-24 | 500 / 106,000 | 200.0 / 22,525.0 | 22,725.0 | 64% | 2,500 | 1,550 | 330 | 10,494.0 | 46.2% |
| 10 | 2036-11-24 | 500 / 110,500 | 200.0 / 23,481.3 | 23,681.3 | 64% | 2,600 | 1,650 | 340 | 10,906.0 | 46.1% |

Period 1 covers November 24, 2026 through November 24, 2027. Its $227.5m revenue is close to management’s greater-than-$200m FY2027 target but retains the revised six-week production delay. Periods 2–4 assume validation and DaaS deployment catch up: gross margin moves from 30% to management’s approximately 60% 2030 aspiration. Periods 5–7 spread hardware service, remote support and validation costs across the fleet. Periods 8–10 fade to a sustainable 64% gross margin, 11.0% R&D/revenue and 7.0% SG&A/revenue. Period-10 growth is 4.21%, 1.71 percentage points above `g`.

### Owner-cash-flow schedule

Normalized net income excludes investment income and derivative remeasurement. Other reinvestment and net borrowing are zero in every period.

| P | Cash tax | Normalized NI to common | D&A | Capex | Working-capital investment | Owner cash flow | Ending federal NOL |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.0 | (1,038.6) | 80 | 300 | 31.1 | (1,289.7) | 3,726.6 |
| 2 | 0.0 | (904.8) | 125 | 250 | 23.6 | (1,053.4) | 4,631.4 |
| 3 | 1.0 | 19.0 | 160 | 180 | 77.3 | (78.3) | 4,615.4 |
| 4 | 107.0 | 2,033.0 | 170 | 60 | 136.0 | 2,007.0 | 2,903.4 |
| 5 | 249.8 | 3,652.9 | 180 | 68 | 144.5 | 3,620.4 | 0.0 |
| 6 | 1,469.5 | 4,408.4 | 190 | 90 | 170.0 | 4,338.4 | 0.0 |
| 7 | 1,957.5 | 5,872.5 | 200 | 105 | 144.5 | 5,823.0 | 0.0 |
| 8 | 2,346.0 | 7,038.0 | 210 | 110 | 119.0 | 7,019.0 | 0.0 |
| 9 | 2,623.5 | 7,870.5 | 220 | 115 | 85.0 | 7,890.5 | 0.0 |
| 10 | 2,726.5 | 8,179.5 | 230 | 120 | 38.3 | 8,251.3 | 0.0 |

### Operating balance sheet

Operating cash remains at $250m. Current/other operating assets and liabilities exclude financial investments and the derivative liability. Positive owner cash flow is distributed; negative owner cash flow is contributed by owners at `r`, without issuing shares. The operating-equity residual therefore rolls consistently with normalized income and those contributions/distributions.

| P | Operating cash | Current/other op. assets | Net PP&E | ROU asset | Acquired intangible | Total op. assets | Current/other op. liabilities | Lease liability | Total op. liabilities | Debt | Operating equity | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 250 | 22.8 | 470.7 | 80 | 555.3 | 1,378.8 | 13.7 | 80 | 93.7 | 0 | 1,285.1 | 0 |
| 2 | 250 | 81.8 | 657.4 | 80 | 493.6 | 1,562.8 | 49.1 | 80 | 129.1 | 0 | 1,433.7 | 0 |
| 3 | 250 | 275.0 | 739.1 | 80 | 431.9 | 1,776.0 | 165.0 | 80 | 245.0 | 0 | 1,531.0 | 0 |
| 4 | 250 | 615.0 | 690.8 | 80 | 370.2 | 2,006.0 | 369.0 | 80 | 449.0 | 0 | 1,557.0 | 0 |
| 5 | 250 | 976.3 | 640.5 | 80 | 308.5 | 2,255.3 | 585.8 | 80 | 665.8 | 0 | 1,589.5 | 0 |
| 6 | 250 | 1,401.3 | 602.2 | 80 | 246.8 | 2,580.3 | 840.8 | 80 | 920.8 | 0 | 1,659.5 | 0 |
| 7 | 250 | 1,762.5 | 568.9 | 80 | 185.1 | 2,846.5 | 1,057.5 | 80 | 1,137.5 | 0 | 1,709.0 | 0 |
| 8 | 250 | 2,060.0 | 530.6 | 80 | 123.4 | 3,044.0 | 1,236.0 | 80 | 1,316.0 | 0 | 1,728.0 | 0 |
| 9 | 250 | 2,272.5 | 487.3 | 80 | 61.7 | 3,151.5 | 1,363.5 | 80 | 1,443.5 | 0 | 1,708.0 | 0 |
| 10 | 250 | 2,368.1 | 439.0 | 80 | 0.0 | 3,137.1 | 1,420.9 | 80 | 1,500.9 | 0 | 1,636.3 | 0 |

### O1 value

Period-11 NOPAT is $8,383.9875m. At `g = 2.5%` and `R = 15%`, period-11 net investment is `$8,383.9875m × 2.5% / 15% = $1,397.33125m`; owner cash flow is $6,986.65625m and terminal value is `$6,986.65625m / (9.32% − 2.5%) = $102,443.6400m`.

| Component | Value |
|---|---:|
| PV, periods 1–10 | $17,629.4216m |
| PV, terminal value | $42,023.1662m |
| Excess assets | $611.5435m |
| Unfloored equity value | $60,264.1313m |
| Floored equity value | $60,264.1313m |
| Value per share | **$27.8367** |

## O2 — Competitive supplier, probability 0.35

Autonomous trucking is commercially adopted, but Aurora remains one of several viable suppliers. OEM and fleet multi-sourcing limits price and gross margin; no moat persists beyond period 10.

### Operating schedule

| P | End date | Trucks T/D | Revenue T/D | Total revenue | Gross margin | R&D | SG&A | SBC included | Operating income | Operating margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 225 / 400 | 90.0 / 85.0 | 175.0 | (5%) | 850 | 200 | 220 | (1,058.8) | (605.0%) |
| 2 | 2028-11-24 | 400 / 1,800 | 160.0 / 382.5 | 542.5 | 20% | 900 | 250 | 235 | (1,041.5) | (192.0%) |
| 3 | 2029-11-24 | 500 / 5,500 | 200.0 / 1,168.8 | 1,368.8 | 35% | 950 | 320 | 245 | (790.9) | (57.8%) |
| 4 | 2030-11-24 | 500 / 12,000 | 200.0 / 2,550.0 | 2,750.0 | 45% | 1,000 | 400 | 255 | (162.5) | (5.9%) |
| 5 | 2031-11-24 | 500 / 19,000 | 200.0 / 4,037.5 | 4,237.5 | 48% | 1,050 | 500 | 265 | 484.0 | 11.4% |
| 6 | 2032-11-24 | 500 / 27,000 | 200.0 / 5,737.5 | 5,937.5 | 50% | 1,100 | 600 | 275 | 1,268.8 | 21.4% |
| 7 | 2033-11-24 | 500 / 35,000 | 200.0 / 7,437.5 | 7,637.5 | 50% | 1,150 | 700 | 285 | 1,968.8 | 25.8% |
| 8 | 2034-11-24 | 500 / 41,000 | 200.0 / 8,712.5 | 8,912.5 | 50% | 1,200 | 800 | 290 | 2,456.3 | 27.6% |
| 9 | 2035-11-24 | 500 / 44,000 | 200.0 / 9,350.0 | 9,550.0 | 50% | 1,200 | 850 | 295 | 2,725.0 | 28.5% |
| 10 | 2036-11-24 | 500 / 45,800 | 200.0 / 9,732.5 | 9,932.5 | 50% | 1,200 | 850 | 300 | 2,916.3 | 29.4% |

Period 1 is below management’s FY2027 target because this outcome assumes the production delay and competitive customer conversion have a longer effect. Gross margin reaches only 45% in period 4 and 50% from period 6: fleets, OEMs and hardware/service partners retain more of the customer savings. Operating breakeven occurs in period 5. Period-10 growth is 4.01%, 1.51 points above `g`; R&D is 12.1%, SG&A 8.6% and capex 0.8% of revenue.

### Owner-cash-flow schedule

Other reinvestment and net borrowing are zero throughout.

| P | Cash tax | Normalized NI to common | D&A | Capex | Working-capital investment | Owner cash flow | Ending federal NOL |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.0 | (1,058.8) | 75 | 250 | 30.8 | (1,264.5) | 3,746.8 |
| 2 | 0.0 | (1,041.5) | 115 | 220 | 18.4 | (1,164.9) | 4,788.3 |
| 3 | 0.0 | (790.9) | 150 | 160 | 41.3 | (842.3) | 5,579.2 |
| 4 | 0.0 | (162.5) | 165 | 70 | 69.1 | (136.6) | 5,741.7 |
| 5 | 24.2 | 459.8 | 175 | 45 | 74.4 | 515.4 | 5,354.5 |
| 6 | 63.4 | 1,205.3 | 185 | 55 | 85.0 | 1,250.3 | 4,339.5 |
| 7 | 98.4 | 1,870.3 | 195 | 65 | 85.0 | 1,915.3 | 2,764.5 |
| 8 | 122.8 | 2,333.4 | 205 | 72 | 63.8 | 2,402.7 | 799.5 |
| 9 | 481.4 | 2,243.6 | 215 | 77 | 31.9 | 2,349.7 | 0.0 |
| 10 | 729.1 | 2,187.2 | 225 | 80 | 19.1 | 2,313.1 | 0.0 |

### Operating balance sheet

| P | Operating cash | Current/other op. assets | Net PP&E | ROU asset | Acquired intangible | Total op. assets | Current/other op. liabilities | Lease liability | Total op. liabilities | Debt | Operating equity | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 250 | 19.3 | 425.7 | 80 | 555.3 | 1,330.3 | 10.5 | 80 | 90.5 | 0 | 1,239.8 | 0 |
| 2 | 250 | 59.7 | 592.4 | 80 | 493.6 | 1,475.7 | 32.6 | 80 | 112.6 | 0 | 1,363.1 | 0 |
| 3 | 250 | 150.6 | 664.1 | 80 | 431.9 | 1,576.6 | 82.1 | 80 | 162.1 | 0 | 1,414.4 | 0 |
| 4 | 250 | 302.5 | 630.8 | 80 | 370.2 | 1,633.5 | 165.0 | 80 | 245.0 | 0 | 1,388.5 | 0 |
| 5 | 250 | 466.1 | 562.5 | 80 | 308.5 | 1,667.1 | 254.3 | 80 | 334.3 | 0 | 1,332.9 | 0 |
| 6 | 250 | 653.1 | 494.2 | 80 | 246.8 | 1,724.1 | 356.3 | 80 | 436.3 | 0 | 1,287.9 | 0 |
| 7 | 250 | 840.1 | 425.9 | 80 | 185.1 | 1,781.1 | 458.3 | 80 | 538.3 | 0 | 1,242.9 | 0 |
| 8 | 250 | 980.4 | 354.6 | 80 | 123.4 | 1,788.4 | 534.8 | 80 | 614.8 | 0 | 1,173.6 | 0 |
| 9 | 250 | 1,050.5 | 278.3 | 80 | 61.7 | 1,720.5 | 573.0 | 80 | 653.0 | 0 | 1,067.5 | 0 |
| 10 | 250 | 1,092.6 | 195.0 | 80 | 0.0 | 1,617.6 | 596.0 | 80 | 676.0 | 0 | 941.6 | 0 |

### O2 value

Period-11 NOPAT is $2,241.8672m. With no enduring moat, `R = r = 9.32%`; period-11 net investment is $601.3592m, owner cash flow is $1,640.5080m and terminal value is $24,054.3690m.

| Component | Value |
|---|---:|
| PV, periods 1–10 | $2,397.8217m |
| PV, terminal value | $9,867.2865m |
| Excess assets | $611.5435m |
| Unfloored equity value | $12,876.6517m |
| Floored equity value | $12,876.6517m |
| Value per share | **$5.9479** |

## O3 — Stalled niche, probability 0.25

Repeated production, route, partner or customer-conversion constraints confine Aurora to a small DaaS fleet. It survives by retrenching, not by building a moat.

### Operating schedule

| P | End date | Trucks T/D | Revenue T/D | Total revenue | Gross margin | R&D | SG&A | SBC included | Operating income | Operating margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 100 / 140 | 40.0 / 29.8 | 69.8 | (20%) | 800 | 180 | 200 | (994.0) | (1,425.0%) |
| 2 | 2028-11-24 | 150 / 350 | 60.0 / 74.4 | 134.4 | (10%) | 650 | 150 | 180 | (813.4) | (605.3%) |
| 3 | 2029-11-24 | 200 / 700 | 80.0 / 148.8 | 228.8 | 0% | 500 | 130 | 160 | (630.0) | (275.4%) |
| 4 | 2030-11-24 | 225 / 1,200 | 90.0 / 255.0 | 345.0 | 10% | 400 | 110 | 140 | (475.5) | (137.8%) |
| 5 | 2031-11-24 | 200 / 1,800 | 80.0 / 382.5 | 462.5 | 20% | 320 | 90 | 120 | (317.5) | (68.6%) |
| 6 | 2032-11-24 | 150 / 2,300 | 60.0 / 488.8 | 548.8 | 25% | 260 | 75 | 100 | (197.8) | (36.0%) |
| 7 | 2033-11-24 | 100 / 2,700 | 40.0 / 573.8 | 613.8 | 30% | 220 | 65 | 90 | (100.9) | (16.4%) |
| 8 | 2034-11-24 | 50 / 2,900 | 20.0 / 616.3 | 636.3 | 32% | 190 | 60 | 80 | (46.4) | (7.3%) |
| 9 | 2035-11-24 | 25 / 3,000 | 10.0 / 637.5 | 647.5 | 33% | 170 | 55 | 70 | (11.3) | (1.7%) |
| 10 | 2036-11-24 | 0 / 3,125 | 0.0 / 664.1 | 664.1 | 34% | 160 | 50 | 65 | 15.8 | 2.4% |

Negative early gross margin follows Aurora’s actual negative TTM gross profit and assumes insufficient utilization to spread hardware and support costs. The company winds down capital-intensive TaaS while cutting R&D and overhead. A narrowly positive period-10 margin is achieved through retrenchment, not pricing power. Period-10 growth is 2.56%, approximately equal to `g`, but R&D remains 24.1% of revenue and capex 2.7%.

### Owner-cash-flow schedule

Other reinvestment and net borrowing are zero throughout.

| P | Cash tax | Normalized NI to common | D&A | Capex | Working-capital investment | Owner cash flow | Ending federal NOL |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.0 | (994.0) | 70 | 180 | 26.2 | (1,130.1) | 3,682.0 |
| 2 | 0.0 | (813.4) | 95 | 120 | 3.9 | (842.3) | 4,495.4 |
| 3 | 0.0 | (630.0) | 110 | 80 | 5.7 | (605.7) | 5,125.4 |
| 4 | 0.0 | (475.5) | 110 | 40 | 7.0 | (412.5) | 5,600.9 |
| 5 | 0.0 | (317.5) | 105 | 25 | 7.1 | (244.6) | 5,918.4 |
| 6 | 0.0 | (197.8) | 95 | 20 | 5.2 | (128.0) | 6,116.2 |
| 7 | 0.0 | (100.9) | 85 | 18 | 3.9 | (37.8) | 6,217.1 |
| 8 | 0.0 | (46.4) | 75 | 18 | 1.4 | 9.3 | 6,263.5 |
| 9 | 0.0 | (11.3) | 65 | 18 | 0.7 | 35.0 | 6,274.8 |
| 10 | 0.8 | 15.0 | 65 | 18 | 1.0 | 61.0 | 6,262.2 |

### Operating balance sheet

| P | Operating cash | Current/other op. assets | Net PP&E | ROU asset | Acquired intangible | Total op. assets | Current/other op. liabilities | Lease liability | Total op. liabilities | Debt | Operating equity | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 250 | 9.1 | 360.7 | 80 | 555.3 | 1,255.1 | 4.9 | 80 | 84.9 | 0 | 1,170.2 | 0 |
| 2 | 250 | 17.5 | 447.4 | 80 | 493.6 | 1,288.5 | 9.4 | 80 | 89.4 | 0 | 1,199.1 | 0 |
| 3 | 250 | 29.7 | 479.1 | 80 | 431.9 | 1,270.7 | 16.0 | 80 | 96.0 | 0 | 1,174.7 | 0 |
| 4 | 250 | 44.9 | 470.8 | 80 | 370.2 | 1,215.9 | 24.2 | 80 | 104.2 | 0 | 1,111.7 | 0 |
| 5 | 250 | 60.1 | 452.5 | 80 | 308.5 | 1,151.1 | 32.4 | 80 | 112.4 | 0 | 1,038.8 | 0 |
| 6 | 250 | 71.3 | 439.2 | 80 | 246.8 | 1,087.3 | 38.4 | 80 | 118.4 | 0 | 968.9 | 0 |
| 7 | 250 | 79.8 | 433.9 | 80 | 185.1 | 1,028.8 | 43.0 | 80 | 123.0 | 0 | 905.8 | 0 |
| 8 | 250 | 82.7 | 438.6 | 80 | 123.4 | 974.7 | 44.5 | 80 | 124.5 | 0 | 850.2 | 0 |
| 9 | 250 | 84.2 | 453.3 | 80 | 61.7 | 929.2 | 45.3 | 80 | 125.3 | 0 | 803.9 | 0 |
| 10 | 250 | 86.3 | 468.0 | 80 | 0.0 | 884.3 | 46.5 | 80 | 126.5 | 0 | 757.8 | 0 |

### O3 value

Period-11 NOPAT is $12.1318m. At `R = r`, net investment is $3.2542m, owner cash flow is $8.8776m and terminal value is $130.1699m. The present value of that small terminal business and excess assets does not repay the capital consumed before viability.

| Component | Value |
|---|---:|
| PV, periods 1–10 | $(2,697.5950)m |
| PV, terminal value | $53.3967m |
| Excess assets | $611.5435m |
| Unfloored equity value | **$(2,032.6548)m** |
| Unfloored value per share | **$(0.9389)** |
| Floored equity value | $0 |
| Value per share | **$0.0000** |

## O4 — Funding failure, probability 0.15

This outcome is a restructuring, distressed sale or liquidation rather than a going concern. Failure occurs at the end of period 2 after liquid assets have been consumed by continued development and wind-down costs.

| Recovery item at failure | Amount | Status and basis |
|---|---:|---|
| Remaining cash/investments | $0m | Judgment: consumed before failure under this outcome’s cause |
| IP, data and software proceeds | $100m | Judgment |
| PP&E and other recoveries | $50m | Judgment |
| Lease, employee, supplier and wind-down claims | $(350)m | Judgment |
| Net common recovery before floor | **$(200)m** | Derived |
| Present value at 9.32%, period 2 | **$(167.3519)m** | Derived |
| Unfloored per share | **$(0.0773)** | Derived |
| Common-equity floor | **$0.0000 per share** | Common shareholders cannot have a negative recovery |

The exact proceeds are not established by a primary Aurora disclosure. The relevant comparable is Embark: despite more than 1.5 million autonomous highway miles, it was acquired for approximately $71m of equity value. That supports a low strategic recovery but does not establish Aurora’s precise liquidation proceeds. ([Embark, May 25, 2023 Exhibit 99.1, transaction terms and operating-mile discussion](https://www.sec.gov/Archives/edgar/data/1827980/000110465923064697/tm2316862d2_ex99-1.htm))

## Material assumptions and evidence

`S` denotes sourced, `D` derived and `J` judgment. No value or operating assumption is taken from Aurora’s stock price, analyst estimates or price targets.

| Assumption and value | Outcomes | Status | Evidence, calculation and limitation |
|---|---|---|---|
| Discount rate `9.32%` | All | S/D | Treasury’s November 24, 2026 nominal 10-year par yield is 4.91%; Damodaran’s November 1, 2026 trailing-12-month adjusted-payout ERP is 4.41%. Added as decimals without rounding. |
| One-period discount factor | All | D | Repeated multiplication of `1 / 1.0932`; no floating-point power function. The script first checks the known decimal calculation `10 + 5 − 3 = 12`. |
| Period 1 is Nov. 24, 2026–Nov. 24, 2027 | O1–O3 | D/J | It combines the remainder of FY2026 with most of FY2027 rather than extrapolating TTM revenue. Aurora reduced FY2026 revenue to approximately $9m, moved the greater-than-200-truck milestone to February 2027 and retained its greater-than-1,000 exit-2027 objective. [Q3 shareholder letter, p. 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm) |
| TaaS revenue `$0.400m` per average truck; DaaS `$0.2125m` | O1–O3 | S/D | Management’s approximately 200,000 TaaS miles at $2/mile and 250,000 DaaS miles at $0.85/mile. [Investor day, slides 40–41](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm) Utilization and pricing are management targets, not contracted backlog. |
| TaaS capped at 500 trucks; DaaS is the growth vehicle | O1–O3 | S/J | Management describes TaaS capacity as no more than 500 and DaaS as capable of tens of thousands of trucks. O1 reaches 110,500 average DaaS trucks by period 10; O2 45,800; O3 3,125. [Investor day, slides 40–41](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm) |
| Revenue turn through 2030 | O1–O3 | J | O1 reaches $6.15bn in period 4, consistent with an average fleet below management’s greater-than-30,000 exit fleet but near its greater-than-$5bn 2030 target. O2 reaches $2.75bn because competition slows deployments. O3 reaches $345m because validation and customer conversion remain recurrent bottlenecks. [Investor day, slides 42–45](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm) |
| Gross-margin paths | O1–O3 | J | O1: 5% to 64%; O2: −5% to 50%; O3: −20% to 34%. Aurora’s TTM gross profit was negative, while management targets run-rate gross breakeven near 500 trucks and approximately 60% in 2030. [Q3 10-Q, statements of operations and MD&A](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm); [investor day, slides 42–45](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm) |
| R&D, SG&A and period-10 margins | O1–O3 | J | O1 period-10 R&D/revenue is 11.0%, SG&A 7.0%; O2 12.1% and 8.6%; O3 24.1% and 7.5%. Management’s 2030 targets are revenue/R&D of 7× and SG&A at 7% of revenue. O1 assumes the structural moat supports higher mature margins; O2 retains competitive pricing pressure; O3 cannot spread engineering costs. [Investor day, slide 44](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm) |
| SBC remains an expense | O1–O3 | J/S | SBC ranges from $220m to $340m in O1, $220m to $300m in O2 and $200m down to $65m in O3. It is embedded in operating expenses and never added back. TTM SBC was $208m. [Q3 10-Q, Note 6 and cash-flow statement](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) |
| Capex | O1–O3 | J | O1 front-loads $300m/$250m/$180m for Aurora-owned deployment, then falls below 1% of revenue as DaaS customers own trucks. O2 follows the same model at lower scale. O3 retains higher capex/revenue because a small fleet cannot fully shift infrastructure. Management targets capex below 1% of 2030 revenue. [Investor day, slides 41 and 44](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000082/auroraanalystinvestorday.htm) |
| D&A and acquired-intangible amortization | O1–O3 | D/J | D&A includes straight-line amortization of the $617m acquired intangible at $61.7m annually through period 10 plus PP&E depreciation. Opening balances come from the September 2026 balance sheet. Useful life and PP&E depreciation are judgments because Aurora does not disclose a ten-year forecast. [Q3 10-Q, balance sheet and intangible note](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) |
| Net operating working capital at 4%/5%/6% of revenue | O1/O2/O3 | J | Asset/liability ratios are 10%/6%, 11%/6% and 13%/7%, respectively. Aurora invoices are generally due in 30 days and DaaS is intended to be asset-light. [Q3 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) These ratios are below the January 2026 system/application-software NWC/revenue benchmark of 10.05%, reflecting customer-owned trucks and recurring per-mile billing. [Damodaran, Working Capital Ratios, Software row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/wcdata.html) |
| Other reinvestment `0` | O1–O3 | S/J | Aurora’s research baseline found no TTM acquisitions, purchased intangibles or capitalized software/R&D. All forecast R&D is expensed. Future acquisitions are not assumed because none is required by the weigh-stage outcomes. |
| Combined normalized tax rate `25%` | O1–O3 | J/S | The federal statutory rate is 21%; 4 points are allowed for state tax. Aurora reported no current tax expense and a full valuation allowance. [2025 10-K, Note 11—Income Taxes](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm); [IRS Publication 542, “Figuring Tax—Tax Rates”](https://www.irs.gov/publications/p542) |
| Opening federal NOL `$2,688m`; 80% positive-income limitation | O1–O3 | S/D | Aurora disclosed $2,688m federal and $3,142m state NOLs at December 31, 2025 and said post-2017 federal NOLs can offset only 80% of taxable income. [2025 10-K, risk factor and Note 11](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm) Only the federal NOL is modeled; omitting the unreported 2026 increase and state NOLs is conservative. Section 382 and state limitations remain unknown. |
| Normalized NI uses cash tax | O1–O3 | D/J | Forecast NI is operating income less interest and modeled cash tax. Investment income, derivative fair-value changes and deferred-tax accounting are excluded. The terminal period applies the full 25% rate because finite NOLs cannot permanently shelter a perpetuity. |
| Reported liquidity `$1,034m` | All | S | September 30 cash and equivalents were $141m and investments $893m. Restricted cash of $17m was outside this total and is not treated as excess. [Q3 10-Q, Note 4](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) |
| Post-quarter cash use `$149.456522m` | All | J/D | `$250m Q4 guidance × 55/92 days`. Aurora reported the $250m expectation in its Q3 letter. No subsequent balance sheet or issuance was available, so linear use and no post-quarter equity issuance are assumptions. [Q3 shareholder letter, p. 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm) |
| Minimum operating cash `$250m` | All | J | Approximately one quarter of the $1,012m TTM cost-of-revenue, R&D and SG&A base. The figure is rounded and could understate the liquidity buffer required during a production ramp. |
| Derivative liability `$23m` | All | S | Treated as a non-operating claim and subtracted from excess assets. Its fair-value changes are excluded from forecast earnings. [Q3 10-Q, balance sheet and derivative-liability note](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) |
| Excess assets `$611.543478m` | All | D | `$1,034m − $149.456522m estimated post-quarter use − $250m operating cash − $23m derivative liability`. Income on these assets is excluded from normalized earnings. |
| Debt `$0`; L = 0` | All | S/D | September 30 interest-bearing debt was zero. Operating invested capital is `$189m PP&E + $81m ROU + $617m intangible + ($31m + $55m − $100m − $8m NWC) − $80m lease liability = $785m`; therefore `L = 0/785 = 0`. [Q3 10-Q, balance sheet](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) |
| Leases are operating | O1–O3 | J | Lease rent remains in operating expenses; the model holds an $80m ROU asset and $80m lease liability as facilities are renewed. No pension liability was identified. Because `L=0`, net borrowing is zero in all cases. |
| Diluted shares `2,164.918445m` | All | S/D | Latest actual Class A plus B shares of 2,020.447857m, plus 109m unvested RSUs, 30.470588m treasury-stock-method option dilution and 5m earnout shares; expired warrants are excluded. [Q3 10-Q, cover and Notes 5–6](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm); [Form 25-NSE for AUROW](https://www.sec.gov/Archives/edgar/data/1828108/000135445726001046/0001354457-26-001046-index.htm). The valuation-date quote is used only for treasury-stock-method dilution, never as a valuation input. |
| Terminal growth `g = 2.50%` | O1–O3 | J | Below a nominal economy combining the Fed’s 2% long-run inflation objective with CBO’s projected 1.8% average 2027–2036 real growth. This avoids assuming permanent market-share gains. [Federal Reserve, July 2026 Statement on Longer-Run Goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm); [CBO, 2026–2036 outlook, Figure 2-1](https://www.cbo.gov/publication/62105) |
| O1 terminal `R = 15%` | O1 | J/benchmark | Requires the outcome’s structural data, validation, workflow and scale barriers. It is well below software’s 29.32% lease-and-R&D-adjusted after-tax ROIC and approximately trucking’s 15.06% normalized ROIC. If those barriers fail, O1 becomes O2 and `R` falls to `r`. |
| O2/O3 terminal `R = r` | O2/O3 | Rule/D | Neither outcome has a moat beyond period 10; therefore new investment earns only the discount rate. |
| Funding-failure recovery | O4 | J | Failure at period 2; $150m gross asset proceeds against $350m claims and wind-down costs. Exact Aurora distress proceeds, contractual priorities and severance costs are undisclosed. |
| Probabilities `0.25/0.35/0.25/0.15` | All | J | Retained unchanged from the weigh stage. No new evidence contradicts the four outcome causes. Probabilities do not use analyst targets, consensus or the stock price. |

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| O1 | 46.05% | 64% gross margin; R&D 11.0%, SG&A 7.0% and capex 0.5% of revenue; broad DaaS deployment spreads validation, hardware-service and remote-support costs | Structural accumulated-data/validation know-how, customer workflows and fleet-scale cost advantage | 15.00% | Damodaran January 2026: software system/application lease-and-R&D-adjusted after-tax ROIC 29.32%; trucking normalized ROIC 15.06% |
| O2 | 29.36% | 50% gross margin under multi-sourcing and price competition; R&D 12.1%, SG&A 8.6%, capex 0.8% | None | 9.32% | None at `r` |
| O3 | 2.38% | 34% gross margin after TaaS exit and severe retrenchment; R&D remains 24.1% of revenue | None | 9.32% | None at `r` |

## Sensitivities

Per-share values are floored at zero. “Pre-fade” holds period-7 operating margin, capex/revenue, D&A/revenue and working-capital/revenue through periods 8–10 and the terminal calculation. O1’s `R` remains 15%; O2/O3 use the sensitivity discount rate as `R`. No-borrowing values equal base because `L=0`.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $33.9975 | $23.2954 | $27.8367 | $27.0039 |
| O2 | $7.1473 | $5.0018 | $5.9479 | $5.2864 |
| O3 | $0.0000 | $0.0000 | $0.0000 | $0.0000 |
| O4 | $0.0000 | $0.0000 | $0.0000 | N/A |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Durable platform | 0.25 | $27.8367 |
| O2 | Competitive supplier | 0.35 | $5.9479 |
| O3 | Stalled niche | 0.25 | $0.0000 |
| O4 | Funding failure | 0.15 | $0.0000 |
| **Probability-weighted** | **Model-stage fair value** | **1.00** | **$9.0409** |