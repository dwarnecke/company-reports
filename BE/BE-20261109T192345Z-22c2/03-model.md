Constants — \(r=0.0486\) (Treasury nominal 10-year par yield, Nov. 6, 2026) \(+0.0420\) (Damodaran trailing-12-month adjusted-payout implied U.S. ERP, Oct. 1, 2026) \(=\mathbf{0.0906}\); valuation date Nov. 9, 2026; diluted shares 325.188689 million; excess assets $1,486.702 million; \(L=\$2,661.444/\$3,107.619=\mathbf{85.6425\%}\), where invested capital is debt-like claims $2,661.444 + common equity $1,932.877 − excess cash $1,486.702; schedules are USD millions except per-share amounts, percentages and MW.

# Bloom Energy Corporation — Model stage

## Result

The probability-weighted scenario value is **$45.72 per share**. This is a scenario value, not a statistical expectation or a market-price-based result. No market quotation, analyst target or reverse DCF entered the assumptions.

| Outcome | Probability | Value/share | Zero-new-borrowing value | \(r-100\) bp | \(r+100\) bp | P5 ratios held in terminal |
|---|---:|---:|---:|---:|---:|---:|
| O1 Power Platform | 40% | **$95.28** | $79.35 | $113.54 | $82.18 | $103.13 |
| O2 Contract Harvest | 35% | **$20.42** | $15.86 | $22.23 | $19.03 | $22.07 |
| O3 Permission Bottleneck | 14% | **$3.28** | $1.79 | $3.08 | $3.43 | $0.00 |
| O4 Execution Impairment | 8% | **$0.00** | $0.00 | $0.00 | $0.00 | $0.00 |
| O5 Restructuring | 3% | **$0.00** | $0.00 | $0.00 | $0.00 | N/A |

O3’s rate sensitivity is inverted because its terminal owner cash is negative: a lower discount rate increases the present value of the perpetual funding burden.

All calculations are reproduced with decimal arithmetic in [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/BE/BE-20261109T192345Z-22c2/workings/03-model-dcf.ps1>). The script’s arithmetic test and final execution passed at 14:18 CST on Nov. 9, 2026.

## Primary evidence

All sources were retrieved Nov. 9, 2026.

- **U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” Nov. 6 row, 10-year column: 4.86%, retrieved 14:04 CST.** [Treasury daily rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- **Aswath Damodaran, “Damodaran Online,” ERP panel: Oct. 1, 2026 adjusted-payout implied ERP 4.20%, retrieved 14:05 CST.** [Damodaran homepage](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- **Bloom Energy, Q3 2026 Form 10-Q, filed Oct. 22, 2026:** balance sheets and statements of operations/cash flows; Notes 3, 7–10 and 12; MD&A revenue, margin, tax, liquidity and performance-guarantee sections, retrieved 14:06 CST. [SEC filing](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm).
- **Bloom Energy, 2025 Form 10-K:** MD&A “Manufacturing Production Capacity Expansion,” financial statements, Notes 2, 8, 10 and 15, and Item 1 “Intellectual Property,” retrieved 14:11 CST. [SEC filing](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm).
- **Bloom Energy, Q2 2026 Form 10-Q:** cash-flow statement and PP&E note used to derive standalone Q3 capex and D&A, retrieved 14:08 CST. [SEC filing](https://www.sec.gov/Archives/edgar/data/1664703/000162828026050325/be-20260630.htm).
- **Bloom Energy, “Reports Record Third Quarter 2026 Financial Results and Raises Full Year 2026 Guidance,” guidance and GAAP/non-GAAP tables, retrieved 14:06 CST.** [Company release](https://investor.bloomenergy.com/press-releases/press-release-details/2026/Bloom-Energy-Reports-Record-Third-Quarter-2026-Financial-Results-and-Raises-Full-Year-2026-Guidance/default.aspx).
- **Federal Reserve Bank of New York, “SOFR Averages and Index,” Nov. 6 row: 30-day average 3.91294%, retrieved 14:10 CST.** [New York Fed](https://www.newyorkfed.org/markets/reference-rates/sofr-averages-and-index).
- **Bloom/Oracle, Nebius, AEP/Google, NTT DATA and Brookfield primary announcements and filings:** [Oracle/Bloom agreement](https://investor.bloomenergy.com/press-releases/press-release-details/2026/Bloom-Energy-and-Oracle-Expand-Strategic-Partnership-to-Deploy-up-to-2-8-GW-to-Accelerate-AI-Infrastructure-Build-Out/), [Nebius filed agreement](https://www.sec.gov/Archives/edgar/data/1513845/000110465926064092/nbis-20260331xex99d2.htm), [AEP/Google project](https://pr.aep.com/news/releases/read/12314/AEP-Advances-Innovative-Energy-Solution-for-Google-with-702MW-of-Bloom-Fuel-Cells), [NTT DATA agreement](https://www.nttdata.com/en-us/news/2026/ntt-data-announces-agreement-with-bloom-energy), and [Brookfield Q4 2025 letter](https://bip.brookfield.com/bip/reports-filings/letters-unitholders/bip-q4-2025-letter-unitholders), retrieved 13:54–14:00 CST.

## Calculation and timing conventions

- P1 covers Nov. 10, 2026–Nov. 9, 2027; each subsequent period ends one year later through P10 on Nov. 9, 2036.
- Owner cash is common net income after interest, tax, minority claims and SBC expense, plus D&A, less capex, working-capital investment and other identified reinvestment, plus net borrowing.
- SBC remains in operating expense. It is shown for transparency but is not added back.
- Excess-cash interest is excluded. Q3 interest income was $22.129 million; forecast non-operating income is zero.
- Shares remain 325.188689 million with no buyback accretion.
- Owners fund negative owner cash at \(r\), with no change in shares.
- Operating leases remain operating claims; their expense stays in margins and their liabilities are not also treated as debt.
- Acquisitions and dividends are not separate forecast items.
- Terminal value is period-11 owner cash divided by \(r-g\), discounted from P10. Equity value is explicit-period PV + terminal-value PV + excess assets.
- Common equity is floored at zero, but unfloored values are disclosed.
- The Sept. 30 balance sheet precedes the valuation date by 40 days. Because no Nov. 9 balance sheet exists, Oct. 1–Nov. 9 operating-asset changes are estimated as 40/365 of each outcome’s P1 movement. They are treated as already funded through the $1.0 billion operating-cash buffer, not as future owner receipts. Debt and excess cash remain at the latest filed amounts; this is a judgment and limitation.

### Opening operating balance sheet

| Line | Amount | Status |
|---|---:|---|
| Net operating working capital | $919.451 | Derived from AR, contract assets, inventory, deferred costs and prepaids less payables, warranty/accruals and customer deposits |
| PP&E, net | 539.726 | Sourced fact |
| Other operating capital | 1,648.442 | Derived reconciliation amount |
| Invested capital | **3,107.619** | Derived |
| Debt plus financing obligations | 2,661.444 | Derived from $2,476.449 formal debt and $184.995 financing obligations |
| Operating common equity | **446.175** | Derived |

“Other operating capital” reconciles invested capital and includes the minimum operating-cash balance, vendor/capital advances, operating lease net assets and liabilities, customer-consideration assets and other operating balances. Only modeled net additions roll forward; this avoids separately counting the same starting assets.

## Assumption register

| ID | Definition and units | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| A1 | Equity hurdle | 9.06% all periods | All | 4.86% Treasury + 4.20% ERP; sourced facts and derived sum |
| A2 | Incremental debt share \(L\) | 85.6425% of net investment | O1–O4; O5 only P1–P2 | Mandated latest-balance-sheet calculation. High because excess cash is removed from invested capital; zero-borrowing sensitivity shows dependence |
| A3 | Existing-debt interest | 1.1310% P1–P4 | All | Q3 total interest expense $7.525 × 4 ÷ $2,661.444 debt-like claims |
| A4 | Sustainable refinancing rate | 6.16294% from P5 | O1–O4 | Nov. 6 30-day SOFR 3.91294% + top disclosed revolver spread 2.25%. Judgment: this is a sustainable-rate proxy, not a committed term refinancing |
| A5 | Product revenue driver | Accepted MW × $m/MW | All operating paths | 2023 product revenue $975.245 million ÷ 268 MW = $3.639 million/MW. Bloom no longer discloses current accepted MW, creating material uncertainty |
| A6 | Product price path | O1 $3.65→$3.35m/MW; O2 $3.65→$3.34m; O3 $3.55→$3.30m; O4 $3.40→$3.22m; O5 $3.40→$2.70m before event | P1–P10 | Judgments anchored to 2023 unit revenue; discounts distinguish external/internal impairment |
| A7 | Installation revenue | 5%–7% of product in O1–O3; 8%–10% O4; 8%–15% O5 | P1–P10 | 9M2026 installation/product ratio was 6.1%; 2023 was 9.5%. Large customers increasingly use third-party installers |
| A8 | Service driver | Opening service-equivalent base 1,800 MW; average-period base × $0.095m–$0.140m/MW | All | The opening base is a calibration judgment: 1,800 × $0.140m approximates annualized 9M2026 service revenue. Bloom does not disclose a current capacity denominator |
| A9 | Stream margins | Outcome-specific, producing consolidated gross margins shown below | All | 9M2026 product/installation/service/electricity margins were 36.5%/(9.3)%/16.7%/26.9%; 2021–2025 history establishes volatility |
| A10 | Opex and SBC | Opex includes SBC; SBC fades from 5.5%–7.5% initially to 3.5%–5.0% where operations continue | All | TTM SBC/revenue 5.69%; Q3 SBC $60.109 million. Fade is a judgment, with no SBC add-back |
| A11 | Capex and D&A | Outcome-specific percentages shown in schedules | All | Historical capex/revenue ranged 2.8%–9.7%; Q3 annualized capex was $613.948 million. Bloom estimates $100–$150 million per incremental GW to 5 GW |
| A12 | Operating working capital | Ending NWC as percentage of revenue; O1 18.0%→10.5%, O2 19.0%→17.0%, O3 22.0%→18.0%, O4 25.0%→20.0%; O5 rises to 120% before event | All | Opening NWC $919.451 million; 9M2026 contract assets, inventory and deposits each moved by hundreds of millions. Outcome ratios are judgments |
| A13 | Other reinvestment | P1: 3.0% O1/O5, 2.0% O2, 1.0% O3, 2.5% O4; fades to 0.3%–0.5% in continuing paths | All | 9M2026 other-long-term-asset cash use was $274.668 million; vendor advances reached $327.014 million; includes net supplier advances and JV commitments |
| A14 | Taxes | O1 1%→26%; O2 1%→26%; O3 1%→8%; no benefit on losses | All | Federal NOLs were $2.3 billion at Dec. 31, 2025; Q3 effective tax was below 1%. Timing of NOL utilization and valuation-allowance release is uncertain |
| A15 | NCI | 0.1% of revenue in O1–O3; zero O4/O5 | All | 9M2026 NCI income was $4.309 million. Forecast is a simplifying judgment |
| A16 | Terminal growth | 3.0% O1; 2.5% O2/O3; 2.0% O4 | Operating outcomes | Nominal-growth judgments below the current 10-year Treasury yield |
| A17 | O5 recovery | Zero common recovery at P5 | O5 | Judgment: negative owner funding, $2.66 billion debt-like claims and failed 2030 refinancing leave no supported common recovery |
| A18 | Moat-supported terminal return | Only O1 earns RONIC above \(r\) | O1 | Research classified the approximately 380 U.S. and 252 international issued patents plus trade secrets as structural protected IP. Service switching costs are time-boxed and are faded before terminal value |

## Period 1

The latest-quarter annualized comparison excludes the identified $3.143 million Q3 asset impairment from gross profit. It does not remove ordinary capacity-expansion capex.

Common benchmarks:

- FY2026 guidance: revenue $4.4–$4.6 billion and non-GAAP gross margin approximately 34%.
- Q3 annualized: revenue $4,943.348 million; normalized GAAP gross margin 34.01%; capex $613.948 million; D&A $55.220 million; tax $3.268 million.
- Signed-program evidence: Oracle’s initial 1.2 GW is described as contracted; Nebius provides approximately 250 MW guaranteed and 328 MW installed capacity in phases; NTT DATA says initial 900 MW-program shipments begin in 2027. These are capacity/contract facts, not annual revenue guidance.
- Manufacturing target: 2 GW run-rate capacity by year-end 2026; each additional GW to 5 GW estimated at $100–$150 million.

### O1 P1 comparison

| Line | O1 P1 | Guidance | Q3 annualized, normalized | P1 management target/signed contract |
|---|---:|---:|---:|---|
| Revenue | $6,003.550 | FY2026 $4,400–$4,600 | $4,943.348 | Oracle/Nebius plus initial NTT shipments |
| Gross margin | 33.5% GAAP | ~34% non-GAAP | 34.01% GAAP | No P1 target |
| Capex | $600.355 | None | $613.948 | 2 GW completion; $100–$150m per incremental GW |
| D&A | 90.053 | None | 55.220 | None |
| Tax | 10.490 | None | 3.268 | None |

Revenue comprises $818.435 million for the Nov. 10–Dec. 31 portion of the Q4 midpoint and $5,185.115 million for Jan. 1–Nov. 9, 2027, implying a $6,046.540 million full-2027 run rate.

### O2 P1 comparison

| Line | O2 P1 | Guidance | Q3 annualized, normalized | P1 management target/signed contract |
|---|---:|---:|---:|---|
| Revenue | $5,215.750 | FY2026 $4,400–$4,600 | $4,943.348 | Partial Oracle/Nebius/NTT conversion |
| Gross margin | 32.3% | ~34% non-GAAP | 34.01% | No P1 target |
| Capex | $417.260 | None | $613.948 | Existing expansion completed; slower follow-on additions |
| D&A | 78.236 | None | 55.220 | None |
| Tax | 7.688 | None | 3.268 | None |

Revenue comprises $818.435 million of future Q4 midpoint and $4,397.315 million for 2027, implying a $5,127.860 million full-year run rate.

### O3 P1 comparison

| Line | O3 P1 | Guidance | Q3 annualized, normalized | P1 management target/signed contract |
|---|---:|---:|---:|---|
| Revenue | $3,773.650 | FY2026 $4,400–$4,600 | $4,943.348 | Signed programs delayed externally |
| Gross margin | 26.6% | ~34% non-GAAP | 34.01% | No P1 target |
| Capex | $188.683 | None | $613.948 | Expansion curtailed after delays |
| D&A | 75.473 | None | 55.220 | None |
| Tax | 1.994 | None | 3.268 | None |

Revenue comprises $818.435 million of future Q4 midpoint and $2,955.215 million for 2027, implying a $3,446.177 million full-year run rate.

### O4 P1 comparison

| Line | O4 P1 | Guidance | Q3 annualized, normalized | P1 management target/signed contract |
|---|---:|---:|---:|---|
| Revenue | $3,659.800 | FY2026 $4,400–$4,600 | $4,943.348 | Internal failure disrupts signed programs |
| Gross margin | 18.8% | ~34% non-GAAP | 34.01% | No P1 target |
| Capex | $256.186 | None | $613.948 | Remediation replaces growth investment |
| D&A | 73.196 | None | 55.220 | None |
| Tax | 0 | None | 3.268 | Losses produce no modeled benefit |

Revenue comprises $818.435 million of future Q4 midpoint and $2,841.365 million for 2027, implying a $3,313.413 million full-year run rate.

### O5 P1 comparison

| Line | O5 P1 | Guidance | Q3 annualized, normalized | P1 management target/signed contract |
|---|---:|---:|---:|---|
| Revenue | $3,285.600 | FY2026 $4,400–$4,600 | $4,943.348 | Severe execution and financing deterioration |
| Gross margin | 13.0% | ~34% non-GAAP | 34.01% | No P1 target |
| Capex | $197.136 | None | $613.948 | Only essential spending |
| D&A | 65.712 | None | 55.220 | None |
| Tax | 0 | None | 3.268 | No tax benefit modeled |

Revenue comprises $818.435 million of future Q4 midpoint and $2,467.165 million for 2027, implying a $2,877.046 million full-year run rate.

### P1 deviation justifications

- O1 revenue is 33.4% above the FY2026 midpoint and 21.4% above the Q3 run rate because P1 contains most of calendar 2027 and the O1 mechanism assumes Oracle/Nebius ramping plus initial NTT deliveries. O2 is 15.9% above guidance but only 5.5% above the current run rate.
- O3–O5 are 16.1%–27.0% below the guidance midpoint because their defining external, internal or financing failure begins during 2027. This does not claim FY2026 guidance is missed; the $818.435 million future-Q4 component remains tied to the guidance midpoint.
- O2–O5 margins move more than 10% from the normalized Q3 rate because contract mix, underutilization, remediation and service costs are their causal mechanisms.
- O2–O5 capex is more than 10% below the Q3 run rate because the $613.948 million annualized figure reflects a quarter of unusually heavy capacity investment. O1 maintains essentially that run rate.
- D&A rises more than 10% in every outcome because recently installed manufacturing assets and capital advances begin depreciating. The uncertainty is material because Bloom has not supplied a forecast depreciation schedule.
- Taxes differ substantially from the Q3 run rate because domestic NOL utilization and the transition toward a normalized 26% rate depend on each path’s cumulative income.

# O1 Power Platform

Multiple named programs become operating references, manufacturing reaches at least 5 GW, and repeat orders diversify the customer base. Accepted volume rises from 1,450 MW to 4,600 MW. P10 owner cash is $2,382.5 million, or 11.49% of revenue.

## Income schedule

| P/end | MW | Product | Install | Service | Electricity | Revenue | Gross margin | Opex | SBC included | Operating income | Interest | Tax | NCI | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-11-09 | 1,450 | 5,292.5 | 317.6 | 353.5 | 40.0 | 6,003.6 | 33.5% | 930.6 | 330.2 | 1,079.1 | 30.1 | 10.5 | 6.0 | 1,032.5 |
| P2 2028-11-09 | 2,100 | 7,581.0 | 454.9 | 602.0 | 40.0 | 8,677.9 | 34.5% | 1,301.7 | 451.2 | 1,691.3 | 38.2 | 16.5 | 8.7 | 1,627.9 |
| P3 2029-11-09 | 2,700 | 9,639.0 | 530.1 | 938.0 | 40.0 | 11,147.1 | 35.6% | 1,616.3 | 546.2 | 2,348.6 | 49.6 | 229.9 | 11.1 | 2,058.0 |
| P4 2030-11-09 | 3,300 | 11,649.0 | 582.5 | 1,338.6 | 40.0 | 13,610.1 | 36.1% | 1,905.4 | 626.1 | 3,013.8 | 60.1 | 531.7 | 13.6 | 2,408.4 |
| P5 2031-11-09 | 3,800 | 13,300.0 | 665.0 | 1,802.0 | 40.0 | 15,807.0 | 36.5% | 2,213.0 | 679.7 | 3,556.2 | 377.1 | 794.8 | 15.8 | 2,368.5 |
| P6 2032-11-09 | 4,100 | 14,227.0 | 711.4 | 2,304.8 | 40.0 | 17,283.2 | 36.4% | 2,506.1 | 691.3 | 3,783.5 | 418.7 | 874.8 | 17.3 | 2,472.7 |
| P7 2033-11-09 | 4,300 | 14,792.0 | 739.6 | 2,824.8 | 40.0 | 18,396.4 | 35.9% | 2,759.5 | 699.1 | 3,854.0 | 448.7 | 885.4 | 18.4 | 2,501.5 |
| P8 2034-11-09 | 4,400 | 15,004.0 | 750.2 | 3,347.5 | 40.0 | 19,141.7 | 35.4% | 2,967.0 | 689.1 | 3,803.6 | 473.8 | 865.7 | 19.1 | 2,444.9 |
| P9 2035-11-09 | 4,500 | 15,210.0 | 760.5 | 3,926.0 | 40.0 | 19,936.5 | 34.7% | 3,090.2 | 697.8 | 3,835.9 | 499.8 | 867.4 | 19.9 | 2,448.8 |
| P10 2036-11-09 | 4,600 | 15,410.0 | 770.5 | 4,517.5 | 40.0 | 20,738.0 | 34.2% | 3,214.4 | 725.8 | 3,870.8 | 525.7 | 869.7 | 20.7 | 2,454.7 |

## Owner-cash bridge and operating balance sheet

| P | Common NI | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | End NWC | End PP&E | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 1,032.5 | 90.1 | 600.4 | 143.5 | 180.1 | 833.9 | 714.2 | 912.8 | 1,080.6 | 1,106.0 | 4,034.9 | 3,375.6 | 659.2 |
| P2 | 1,627.9 | 173.6 | 781.0 | 394.6 | 173.6 | 1,175.6 | 1,006.8 | 1,459.1 | 1,475.2 | 1,713.4 | 5,210.5 | 4,382.5 | 828.0 |
| P3 | 2,058.0 | 278.7 | 891.8 | 308.3 | 167.2 | 1,088.6 | 932.3 | 1,901.7 | 1,783.5 | 2,326.5 | 6,299.1 | 5,314.8 | 984.3 |
| P4 | 2,408.4 | 408.3 | 952.7 | 258.0 | 136.1 | 938.5 | 803.7 | 2,273.7 | 2,041.5 | 2,870.9 | 7,237.6 | 6,118.5 | 1,119.1 |
| P5 | 2,368.5 | 521.6 | 1,027.5 | 171.5 | 110.6 | 787.9 | 674.8 | 2,255.4 | 2,213.0 | 3,376.7 | 8,025.5 | 6,793.3 | 1,232.2 |
| P6 | 2,472.7 | 604.9 | 1,037.0 | 33.8 | 103.7 | 569.6 | 487.8 | 2,390.9 | 2,246.8 | 3,808.8 | 8,595.1 | 7,281.1 | 1,314.0 |
| P7 | 2,501.5 | 643.9 | 1,067.0 | (39.2) | 92.0 | 475.9 | 407.5 | 2,433.2 | 2,207.6 | 4,231.9 | 9,071.0 | 7,688.7 | 1,382.3 |
| P8 | 2,444.9 | 670.0 | 1,071.9 | (6.3) | 95.7 | 491.4 | 420.9 | 2,374.3 | 2,201.3 | 4,633.9 | 9,562.4 | 8,109.5 | 1,452.8 |
| P9 | 2,448.8 | 697.8 | 1,096.5 | (8.3) | 99.7 | 490.1 | 419.8 | 2,378.4 | 2,193.0 | 5,032.6 | 10,052.5 | 8,529.3 | 1,523.2 |
| P10 | 2,454.7 | 725.8 | 1,140.6 | (15.5) | 103.7 | 502.9 | 430.7 | 2,382.5 | 2,177.5 | 5,447.4 | 10,555.4 | 8,960.0 | 1,595.4 |

## Terminal value and valuation

| Terminal input/result | Amount |
|---|---:|
| Growth \(g\) | 3.0% |
| P10 revenue growth | 4.02% |
| Terminal revenue | $21,360.1 |
| Gross margin | 34.2% |
| Common net income | 2,520.3 |
| D&A / capex | 747.6 / 1,174.8 |
| WC investment / other reinvestment | 65.3 / 106.8 |
| Net investment | 599.3 |
| Net borrowing | 513.3 |
| Terminal owner cash | **2,434.3** |
| Reinvestment rate | 20.3% |
| \(g/\)reinvestment rate | **14.8%** |
| Balance-sheet incremental return | **14.3%** |
| PV explicit owner cash | 12,622.5 |
| Terminal value / PV terminal value | 40,169.9 / 16,875.1 |
| Excess assets | 1,486.7 |
| Equity value | **30,984.3** |
| Per-share value | **$95.28** |

The 14.8% terminal return exceeds \(r=9.06\%\) but is below the derived, unadjusted TTM NOPAT return of 16.11%. It rests only on Bloom’s structural protected-IP portfolio. The service switching-cost benefit is faded: service gross margin declines from 24% around P5 to 20% at P10. Holding P5 ratios in terminal value produces $103.13 per share, so the base fade reduces value.

## Partition tests

| Test | Threshold | Forecast observables | Pass |
|---|---|---|---:|
| O5 trigger | Filed distress event | 0 in P1–P10 | 0 |
| O4 cause/persistence | ≥750 MW internally impaired or damages >$750m, plus lasting test | Internal delay/damages 0; mature MW 4,500; pre-financing owner-cash margin 9.8% | 0 |
| O3 external block | P5 named <1,500 MW and external delay ≥750 MW | Named MW: 700, 1,600, 2,500, 3,400, 4,200, 5,000, 5,800, 6,600, 7,400, 8,200; external delay 100 throughout | 0 |
| O1 P5 platform | Named ≥3,000; ≥3 groups; manufacturing ≥5 GW | P5: 4,200 MW; 4 groups; 5.2 GW | 1 |
| O1 repeat orders | ≥2 unrelated customers | 0, 1, 1, 2, 2, 2, 3, 3, 3, 3 | 1 |
| O1 mature test | P8–P10 MW ≥2,500; concentration ≤40% | 4,500 MW average; 35.0% concentration | 1 |
| Assigned outcome | Ordered rule | O1 | **1** |

# O2 Contract Harvest

Important programs execute, but capacity remains concentrated and does not become a 5 GW multi-customer platform. Product margins remain near current levels, while declining volume and service mix reduce consolidated margin to 28.0%. P10 owner cash is $243.2 million, or 4.21% of revenue.

## Income schedule

| P/end | MW | Product | Install | Service | Electricity | Revenue | Gross margin | Opex | SBC included | Operating income | Interest | Tax | NCI | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-11-09 | 1,250 | 4,562.5 | 273.8 | 339.5 | 40.0 | 5,215.8 | 32.3% | 886.7 | 302.5 | 798.9 | 30.1 | 7.7 | 5.2 | 755.9 |
| P2 2028-11-09 | 1,450 | 5,220.0 | 313.2 | 521.0 | 40.0 | 6,094.2 | 32.1% | 1,036.0 | 341.3 | 921.9 | 35.0 | 8.9 | 6.1 | 871.9 |
| P3 2029-11-09 | 1,500 | 5,325.0 | 319.5 | 714.0 | 40.0 | 6,398.5 | 31.8% | 1,087.7 | 345.5 | 945.4 | 40.5 | 9.0 | 6.4 | 889.5 |
| P4 2030-11-09 | 1,400 | 4,900.0 | 294.0 | 897.8 | 40.0 | 6,131.8 | 31.3% | 1,042.4 | 318.9 | 875.6 | 43.8 | 41.6 | 6.1 | 784.0 |
| P5 2031-11-09 | 1,300 | 4,498.0 | 269.9 | 1,062.6 | 40.0 | 5,870.5 | 30.7% | 998.0 | 293.5 | 803.8 | 243.8 | 67.2 | 5.9 | 486.9 |
| P6 2032-11-09 | 1,250 | 4,287.5 | 257.3 | 1,212.3 | 40.0 | 5,797.0 | 30.2% | 985.5 | 278.3 | 763.8 | 249.7 | 102.8 | 5.8 | 405.5 |
| P7 2033-11-09 | 1,200 | 4,080.0 | 244.8 | 1,350.4 | 40.0 | 5,715.2 | 29.6% | 971.6 | 262.9 | 722.7 | 256.4 | 116.6 | 5.7 | 344.0 |
| P8 2034-11-09 | 1,175 | 3,971.5 | 238.3 | 1,478.9 | 40.0 | 5,728.7 | 29.1% | 973.9 | 252.1 | 695.3 | 261.0 | 112.9 | 5.7 | 315.7 |
| P9 2035-11-09 | 1,150 | 3,864.0 | 231.8 | 1,612.5 | 40.0 | 5,748.3 | 28.6% | 977.2 | 241.4 | 666.8 | 266.6 | 104.1 | 5.7 | 290.4 |
| P10 2036-11-09 | 1,125 | 3,757.5 | 225.5 | 1,754.7 | 40.0 | 5,777.6 | 28.0% | 982.2 | 231.1 | 636.9 | 273.7 | 94.4 | 5.8 | 263.0 |

## Owner-cash bridge and operating balance sheet

| P | Common NI | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | End NWC | End PP&E | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 755.9 | 78.2 | 417.3 | 63.7 | 104.3 | 507.0 | 434.2 | 683.1 | 991.0 | 915.9 | 3,671.1 | 3,095.7 | 575.4 |
| P2 | 871.9 | 121.9 | 426.6 | 166.9 | 91.4 | 563.0 | 482.2 | 791.1 | 1,157.9 | 1,220.6 | 4,234.1 | 3,577.9 | 656.2 |
| P3 | 889.5 | 160.0 | 383.9 | 57.8 | 64.0 | 345.8 | 296.1 | 839.9 | 1,215.7 | 1,444.6 | 4,579.9 | 3,874.0 | 705.9 |
| P4 | 784.0 | 171.7 | 337.2 | (112.0) | 42.9 | 96.5 | 82.6 | 770.2 | 1,103.7 | 1,610.1 | 4,676.3 | 3,956.6 | 719.7 |
| P5 | 486.9 | 164.4 | 293.5 | (47.0) | 29.4 | 111.5 | 95.5 | 470.9 | 1,056.7 | 1,739.3 | 4,787.8 | 4,052.1 | 735.7 |
| P6 | 405.5 | 162.3 | 278.3 | (13.2) | 23.2 | 125.9 | 107.8 | 387.4 | 1,043.5 | 1,855.2 | 4,913.7 | 4,159.9 | 753.8 |
| P7 | 344.0 | 160.0 | 274.3 | (43.3) | 17.1 | 88.1 | 75.5 | 331.4 | 1,000.2 | 1,969.5 | 5,001.9 | 4,235.4 | 766.5 |
| P8 | 315.7 | 160.4 | 275.0 | (26.3) | 17.2 | 105.5 | 90.3 | 300.5 | 973.9 | 2,084.1 | 5,107.3 | 4,325.7 | 781.6 |
| P9 | 290.4 | 161.0 | 275.9 | 3.3 | 17.2 | 135.5 | 116.1 | 270.9 | 977.2 | 2,199.1 | 5,242.9 | 4,441.8 | 801.1 |
| P10 | 263.0 | 161.8 | 277.3 | 5.0 | 17.3 | 137.9 | 118.1 | 243.2 | 982.2 | 2,314.6 | 5,380.8 | 4,559.9 | 820.9 |

## Terminal value and valuation

| Terminal input/result | Amount |
|---|---:|
| \(g\) / P10 revenue growth | 2.5% / 0.51% |
| Terminal revenue | $5,922.1 |
| Gross margin | 28.0% |
| Common net income | 269.2 |
| D&A / capex | 165.8 / 284.3 |
| WC investment / other reinvestment | 24.6 / 17.8 |
| Net investment / net borrowing | 160.8 / 137.7 |
| Terminal owner cash | **246.2** |
| Reinvestment rate | 33.3% |
| Flow / balance-sheet RONIC | **7.5% / 7.3%** |
| PV explicit / PV terminal | 3,575.8 / 1,576.4 |
| Equity value / per share | **$6,638.8 / $20.42** |

Terminal returns are below \(r\); no moat-based excess return is assumed. The P10 growth rate is 1.99 points from \(g\), satisfying the approximate two-point fade test. Holding P5 ratios produces $22.07 per share.

## Partition tests

| Test | Threshold | Forecast observables | Pass |
|---|---|---|---:|
| O5 trigger | Filed distress event | 0 throughout | 0 |
| O4 cause | Internal impairment threshold | Internal delay/damages 0 | 0 |
| O3 external block | P5 named <1,500 and external delay ≥750 | P5 named 2,200; external delay 500 | 0 |
| O1 P5 platform | Named ≥3,000, ≥3 groups, ≥5 GW | 2,200 MW, 2 groups, 3.5 GW | 0 |
| O1 repeats | ≥2 | One repeat customer at P10 | 0 |
| O1 mature test | ≥2,500 MW and ≤40% concentration | 1,150 MW; 45.3% | 0 |
| Assigned outcome | Residual after higher-priority tests | O2 | **1** |

# O3 Permission Bottleneck

Externally caused permitting, infrastructure, construction or customer-financing delays keep P5 named capacity below 1.5 GW. Bloom survives as a smaller supplier but refinancing costs leave terminal common owner cash slightly negative.

## Income schedule

| P/end | MW | Product | Install | Service | Electricity | Revenue | Gross margin | Opex | SBC included | Operating income | Interest | Tax | NCI | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-11-09 | 900 | 3,195.0 | 223.7 | 315.0 | 40.0 | 3,773.7 | 26.6% | 773.6 | 226.4 | 229.5 | 30.1 | 2.0 | 3.8 | 193.6 |
| P2 2028-11-09 | 750 | 2,625.0 | 183.8 | 415.1 | 38.0 | 3,261.9 | 23.8% | 717.6 | 202.2 | 58.0 | 30.8 | 0.3 | 3.3 | 23.6 |
| P3 2029-11-09 | 650 | 2,242.5 | 157.0 | 490.8 | 36.0 | 2,926.2 | 21.5% | 673.0 | 187.3 | (45.0) | 30.8 | 0 | 2.9 | (78.8) |
| P4 2030-11-09 | 600 | 2,040.0 | 142.8 | 550.0 | 34.0 | 2,766.8 | 20.3% | 650.2 | 177.1 | (88.2) | 30.3 | 0 | 2.8 | (121.3) |
| P5 2031-11-09 | 650 | 2,197.0 | 153.8 | 613.1 | 32.0 | 2,995.8 | 20.9% | 689.0 | 185.7 | (63.3) | 161.1 | 0 | 3.0 | (227.3) |
| P6 2032-11-09 | 750 | 2,520.0 | 176.4 | 687.0 | 30.0 | 3,413.4 | 22.3% | 750.9 | 204.8 | 10.0 | 161.3 | 0 | 3.4 | (154.8) |
| P7 2033-11-09 | 850 | 2,839.0 | 198.7 | 770.0 | 30.0 | 3,837.7 | 23.6% | 805.9 | 218.7 | 98.7 | 165.1 | 0 | 3.8 | (70.2) |
| P8 2034-11-09 | 900 | 2,988.0 | 209.2 | 858.4 | 30.0 | 4,085.6 | 24.1% | 837.5 | 220.6 | 146.7 | 169.4 | 0 | 4.1 | (26.7) |
| P9 2035-11-09 | 920 | 3,045.2 | 213.2 | 955.7 | 30.0 | 4,244.0 | 24.1% | 848.8 | 220.7 | 174.8 | 172.7 | 0.1 | 4.2 | (2.3) |
| P10 2036-11-09 | 940 | 3,102.0 | 217.1 | 1,062.6 | 30.0 | 4,411.7 | 23.9% | 882.3 | 220.6 | 170.9 | 177.3 | 0 | 4.4 | (10.8) |

## Owner-cash bridge and operating balance sheet

| P | Common NI | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | End NWC | End PP&E | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 193.6 | 75.5 | 188.7 | (79.5) | 37.7 | 71.5 | 61.2 | 183.4 | 830.2 | 665.3 | 3,185.9 | 2,722.7 | 463.2 |
| P2 | 23.6 | 81.5 | 130.5 | (80.0) | 32.6 | 1.6 | 1.3 | 23.4 | 750.2 | 714.3 | 3,187.4 | 2,724.0 | 463.4 |
| P3 | (78.8) | 87.8 | 87.8 | (77.2) | 23.4 | (53.8) | (46.1) | (71.1) | 673.0 | 714.3 | 3,133.6 | 2,677.9 | 455.7 |
| P4 | (121.3) | 96.8 | 69.2 | (64.3) | 16.6 | (75.4) | (64.6) | (110.4) | 608.7 | 686.6 | 3,058.2 | 2,613.4 | 444.9 |
| P5 | (227.3) | 104.9 | 74.9 | 20.4 | 15.0 | 5.5 | 4.7 | (228.1) | 629.1 | 656.6 | 3,063.7 | 2,618.0 | 445.7 |
| P6 | (154.8) | 102.4 | 102.4 | 53.6 | 17.1 | 70.6 | 60.5 | (164.9) | 682.7 | 656.6 | 3,134.3 | 2,678.5 | 455.8 |
| P7 | (70.2) | 115.1 | 134.3 | 46.5 | 15.4 | 81.0 | 69.4 | (81.9) | 729.2 | 675.8 | 3,215.3 | 2,747.9 | 467.4 |
| P8 | (26.7) | 122.6 | 163.4 | 6.2 | 16.3 | 63.4 | 54.3 | (35.8) | 735.4 | 716.7 | 3,278.8 | 2,802.2 | 476.5 |
| P9 | (2.3) | 127.3 | 169.8 | 28.5 | 17.0 | 87.9 | 75.3 | (14.9) | 763.9 | 759.1 | 3,366.7 | 2,877.5 | 489.2 |
| P10 | (10.8) | 132.4 | 176.5 | 30.2 | 17.6 | 92.0 | 78.8 | (24.0) | 794.1 | 803.2 | 3,458.7 | 2,956.3 | 502.4 |

## Terminal value and valuation

| Terminal input/result | Amount |
|---|---:|
| \(g\) / P10 revenue growth | 2.5% / 3.95% |
| Terminal revenue | $4,522.0 |
| Common NI / owner cash | $(11.5) / $(23.5) |
| D&A / capex | 135.7 / 180.9 |
| WC / other reinvestment | 19.9 / 18.1 |
| Reinvestment rate | 51.6% |
| Flow / balance-sheet RONIC | 4.8% / 4.7% |
| PV explicit / PV terminal | $(270.3) / $(150.3) |
| Equity value / per share | **$1,066.0 / $3.28** |

The negative terminal value reflects ongoing owner funding after interest. Current excess assets more than offset the modeled operating liability, leaving positive equity value. P10 growth is 1.45 points from \(g\). P5 ratios held in terminal make the unfloored result negative, so that sensitivity floors at zero.

## Partition tests

| Test | Threshold | Forecast observables | Pass |
|---|---|---|---:|
| O5 trigger | Filed distress event | 0 throughout | 0 |
| O4 cause | Internal impairment threshold | Internal delay/damages 0 | 0 |
| O3 P5 block | Named <1,500 and external delay ≥750 | Named 1,200 MW; external delay 1,250 MW | 1 |
| O3 mature volume | P8–P10 <1,250 MW | 920 MW | 1 |
| O1 platform | P5 and mature tests | P5 manufacturing 2.4 GW; no repeat orders | 0 |
| Assigned outcome | Ordered rule | O3 | **1** |

# O4 Execution Impairment

Bloom-specific production, service or product failure causes more than 750 MW of delayed/cancelled capacity and more than $750 million of cumulative damages by P5. Operations recover to a small positive operating margin by P10, but interest and reinvestment keep common owner cash negative.

## Income schedule

| P/end | MW | Product | Install | Service | Electricity | Revenue | Gross margin | Opex | SBC included | Operating income | Interest | Tax | NCI | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-11-09 | 900 | 3,060.0 | 244.8 | 315.0 | 40.0 | 3,659.8 | 18.8% | 878.4 | 237.9 | (189.8) | 30.1 | 0 | 0 | (219.9) |
| P2 2028-11-09 | 650 | 2,112.5 | 190.1 | 393.3 | 35.0 | 2,730.9 | 9.3% | 764.6 | 191.2 | (510.6) | 32.7 | 0 | 0 | (543.3) |
| P3 2029-11-09 | 450 | 1,395.0 | 139.5 | 429.0 | 30.0 | 1,993.5 | (1.7)% | 637.9 | 149.5 | (672.0) | 32.3 | 0 | 0 | (704.3) |
| P4 2030-11-09 | 400 | 1,200.0 | 120.0 | 440.0 | 25.0 | 1,785.0 | (4.2)% | 606.9 | 133.9 | (681.4) | 31.0 | 0 | 0 | (712.4) |
| P5 2031-11-09 | 450 | 1,372.5 | 137.3 | 464.6 | 25.0 | 1,999.4 | 1.9% | 639.8 | 140.0 | (602.3) | 162.8 | 0 | 0 | (765.1) |
| P6 2032-11-09 | 550 | 1,705.0 | 153.5 | 517.1 | 25.0 | 2,400.6 | 8.7% | 696.2 | 156.0 | (487.5) | 162.3 | 0 | 0 | (649.7) |
| P7 2033-11-09 | 650 | 2,047.5 | 163.8 | 596.7 | 25.0 | 2,833.0 | 14.4% | 736.6 | 170.0 | (328.7) | 165.0 | 0 | 0 | (493.7) |
| P8 2034-11-09 | 780 | 2,480.4 | 198.4 | 686.4 | 25.0 | 3,390.2 | 18.1% | 813.7 | 186.5 | (200.1) | 169.5 | 0 | 0 | (369.7) |
| P9 2035-11-09 | 840 | 2,688.0 | 215.0 | 789.6 | 25.0 | 3,717.6 | 19.2% | 780.7 | 193.3 | (66.9) | 175.6 | 0 | 0 | (242.5) |
| P10 2036-11-09 | 840 | 2,704.8 | 216.4 | 899.5 | 25.0 | 3,845.6 | 19.9% | 730.7 | 192.3 | 33.1 | 179.5 | 0 | 0 | (146.3) |

## Owner-cash bridge and operating balance sheet

| P | Common NI | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | End NWC | End PP&E | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | (219.9) | 73.2 | 256.2 | (4.0) | 91.5 | 270.5 | 231.6 | (258.7) | 915.0 | 742.8 | 3,407.7 | 2,893.1 | 514.6 |
| P2 | (543.3) | 81.9 | 109.2 | (150.3) | 81.9 | (41.1) | (35.2) | (537.4) | 764.6 | 770.1 | 3,366.6 | 2,857.9 | 508.7 |
| P3 | (704.3) | 79.7 | 39.9 | (166.6) | 69.8 | (136.7) | (117.1) | (684.7) | 598.1 | 730.2 | 3,229.9 | 2,740.8 | 489.1 |
| P4 | (712.4) | 89.3 | 17.9 | (98.3) | 53.6 | (116.1) | (99.4) | (695.7) | 499.8 | 658.8 | 3,113.8 | 2,641.4 | 472.4 |
| P5 | (765.1) | 80.0 | 30.0 | 0 | 40.0 | (10.0) | (8.5) | (763.7) | 499.8 | 608.8 | 3,103.9 | 2,632.9 | 471.0 |
| P6 | (649.7) | 84.0 | 48.0 | 52.3 | 36.0 | 52.3 | 44.8 | (657.2) | 552.1 | 572.8 | 3,156.2 | 2,677.7 | 478.5 |
| P7 | (493.7) | 85.0 | 70.8 | 71.1 | 28.3 | 85.3 | 73.0 | (505.9) | 623.3 | 558.7 | 3,241.4 | 2,750.7 | 490.7 |
| P8 | (369.7) | 101.7 | 101.7 | 88.7 | 27.1 | 115.8 | 99.2 | (386.3) | 711.9 | 558.7 | 3,357.3 | 2,849.9 | 507.4 |
| P9 | (242.5) | 111.5 | 130.1 | 31.6 | 22.3 | 72.5 | 62.1 | (252.9) | 743.5 | 577.2 | 3,429.7 | 2,912.0 | 517.8 |
| P10 | (146.3) | 115.4 | 153.8 | 25.6 | 19.2 | 83.3 | 71.3 | (158.3) | 769.1 | 615.7 | 3,513.0 | 2,983.3 | 529.7 |

## Terminal value and valuation

| Terminal input/result | Amount |
|---|---:|
| \(g\) / P10 revenue growth | 2.0% / 3.44% |
| Terminal revenue | $3,922.6 |
| Common NI / owner cash | $(150.1) / $(160.7) |
| Reinvestment rate | 226.4% |
| Flow / balance-sheet RONIC | 0.9% / 0.9% |
| PV explicit / PV terminal | $(3,245.4) / $(956.3) |
| Excess assets | 1,486.7 |
| Unfloored equity / share | **$(2,715.0) / $(8.35)** |
| Reported value | **$0.00 per share** |

The equity floor binds. The negative value records the owner funding needed to avoid O5 rather than assuming it disappears.

## Partition tests

| Test | Threshold | Forecast observables | Pass |
|---|---|---|---:|
| O5 trigger | Filed distress event | 0 throughout | 0 |
| O4 cause | Internal delay ≥750 MW or damages >$750m | P5 delay 1,200 MW; damages $950m | 1 |
| O4 lasting test | P8–P10 MW <1,000 or pre-financing margin <3% | 820 MW; margin (9.6)% | 1 |
| O3 external block | External delay ≥750 MW | External delay 0 | 0 |
| O1 platform | Scale, repeats and concentration | All fail | 0 |
| Assigned outcome | Ordered rule | O4 | **1** |

# O5 Restructuring

This is a recovery analysis. P1–P4 represent pre-event funding requirements. Refinancing becomes unavailable from P3, and the filed restructuring/default trigger occurs in P5 when the 2030 notes must be resolved. Common recovery is zero.

## Pre-event operating schedule

| P/end | MW | Revenue | Gross margin | Opex | SBC included | Operating income | Interest | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-11-09 | 800 | 3,285.6 | 13.0% | 985.7 | 230.0 | (557.7) | 30.1 | (587.8) |
| P2 2028-11-09 | 550 | 2,264.9 | 0.0% | 815.4 | 169.9 | (815.3) | 32.9 | (848.2) |
| P3 2029-11-09 | 350 | 1,522.6 | (13.5)% | 685.1 | 121.8 | (890.3) | 33.8 | (924.0) |
| P4 2030-11-09 | 200 | 973.0 | (27.6)% | 583.8 | 77.8 | (852.3) | 33.8 | (886.1) |
| P5–P10 | 0 | 0 | N/A | 0 | 0 | 0 | 0 | 0 |

## Pre-event owner cash and recovery

| P | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | (587.8) | 65.7 | 197.1 | 59.0 | 98.6 | 247.5 | (629.3) |
| P2 | (848.2) | 67.9 | 67.9 | 33.5 | 56.6 | 77.2 | (861.2) |
| P3 | (924.0) | 60.9 | 15.2 | 46.6 | 30.5 | 0 | (955.4) |
| P4 | (886.1) | 48.7 | 4.9 | 101.8 | 9.7 | 0 | (953.8) |
| P5 common recovery |  |  |  |  |  |  | **0** |

PV of pre-event owner cash is $(2,711.8) million. After adding current excess assets, unfloored equity is $(1,225.1) million, or $(3.77) per share. The common-equity floor therefore produces **$0.00**.

## Partition tests

| Test | Threshold | Forecast observable | Pass |
|---|---|---|---:|
| O5 trigger | Filed distress/default/restructuring | 0, 0, 0, 0, 1, 1, 1, 1, 1, 1 | 1 |
| Assignment priority | O5 is absorbing | Trigger in P5 | **1** |

## Limitations and findings

- The principal model uncertainty is physical volume. Bloom stopped disclosing accepted MW after 2023, so every outcome’s volume path is a judgment anchored to contracts, manufacturing capacity and 2023 unit revenue.
- The 85.6425% financing share is mechanically required by the policy but is aggressive. The latest balance sheet was temporarily shaped by $2.5 billion of 0% convertible debt and corresponding cash. O1 loses $15.93 per share and O2 $4.56 per share when future net borrowing is set to zero.
- Announced capacity is not accounting backlog. At Sept. 30, Bloom disclosed $661.2 million of product/installation performance obligations, expected principally within one to two years, versus multi-gigawatt frameworks.
- Customer deposits are operating liabilities and are already netted against contract assets in NWC. They are not also treated as debt.
- O3 has positive operating income late in the forecast but negative common owner cash because refinancing interest exceeds operating profit. That is internally consistent with a surviving but weak operating outcome.
- O4 and O5 retain their weigh-stage probabilities even though their representative common values floor at zero. A valuation result is not evidence for changing an outcome or probability.
- No outcome or probability changed. This stage introduces the first per-share values, so there is no before-to-after change-log entry.

The probability-weighted calculation is:

\[
0.40(95.28)+0.35(20.42)+0.14(3.28)+0.08(0)+0.03(0)
=\mathbf{\$45.72\ per\ share}
\]

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Power Platform | 40% | **$95.28** |
| O2 | Contract Harvest | 35% | **$20.42** |
| O3 | Permission Bottleneck | 14% | **$3.28** |
| O4 | Execution Impairment | 8% | **$0.00** |
| O5 | Restructuring | 3% | **$0.00** |