Constants — `r = 9.5600% = 5.1500%` U.S. Treasury nominal 10-year par yield on 2026-11-13 ([Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.4100%` Damodaran implied U.S. ERP on 2026-11-01, trailing 12 months with adjusted payout ([Damodaran, homepage ERP banner](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date `2026-11-15`; diluted shares `185.291754m`; excess assets `$369.902m`; `L = 12.44514345% = $1,808.896m` homebuilding debt ÷ `$14,534.955m` invested capital (`$13,095.961m` equity + debt − excess assets); schedules are USD millions except homes, percentages and per-share values.

# PulteGroup (PHM) — Model

All filing amounts are sourced facts; forecast assumptions are labeled judgments; calculated schedules and values are derived. Sources were retrieved through 2026-11-15 02:31 CST. No market quote, analyst estimate, consensus forecast, price target or reverse DCF entered the model. O1–O5 and their probabilities are unchanged from Weigh.

The owner-cash bridge in every operating outcome is:

`NI attributable to common + D&A − capex − working-capital investment − other identified reinvestment + net borrowing`.

SBC remains expensed in SG&A and is not added back.

## Starting point

### TTM segment drivers

Derived as FY2025 + nine months 2026 − nine months 2025. Regional revenue and closings come from Pulte’s reportable-segment tables. [PulteGroup 2025 Form 10-K, MD&A pp. 27–30](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm); [Q3 2026 Form 10-Q, MD&A pp. 27–33](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

| Segment | TTM closings | TTM revenue | Derived ASP |
|---|---:|---:|---:|
| Northeast | 1,406 | 1,008.224 | $717,100 |
| Southeast | 5,462 | 2,805.110 | $513,600 |
| Florida | 7,446 | 4,218.466 | $566,500 |
| Midwest | 4,698 | 2,562.411 | $545,400 |
| Texas | 3,998 | 1,477.518 | $369,600 |
| West | 4,786 | 3,377.764 | $705,800 |
| Other homebuilding/reconciliation | — | 155.444 | — |
| Financial Services | — | 369.138 | $13,280 revenue per home closing |
| **Total** | **27,796** | **15,976.123** | — |

### Historical ratio envelope

| Fiscal year | Net margin | Home-sale gross margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | 14.17% | 26.81% | 0.53% | 0.51% | 8.51% | 0.27% |
| 2022 | 16.36% | 30.10% | 0.70% | 0.44% | 13.97% | 0.27% |
| 2023 | 16.20% | 29.29% | 0.57% | 0.50% | 4.24% | 0.30% |
| 2024 | 17.18% | 28.91% | 0.66% | 0.50% | 9.34% | 0.30% |
| 2025 | 12.82% | 26.29% | 0.71% | 0.65% | 4.22% | 0.32% |

Sources: PulteGroup’s [2021](https://www.sec.gov/Archives/edgar/data/822416/000082241622000007/phm-20211231.htm), [2022](https://www.sec.gov/Archives/edgar/data/822416/000082241623000007/phm-20221231.htm), [2023](https://www.sec.gov/Archives/edgar/data/822416/000082241624000010/phm-20231231.htm), [2024](https://www.sec.gov/Archives/edgar/data/822416/000082241625000007/phm-20241231.htm), and [2025](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm) Forms 10-K, consolidated statements, cash-flow statements and Homebuilding segment tables.

### Opening operating balance sheet

| Line | Amount | Classification |
|---|---:|---|
| House and land inventory | 14,090.509 | Sourced fact |
| Mortgage loans AFS | 433.947 | Sourced fact |
| Less mortgage warehouse debt | (383.245) | Operating, asset-linked funding |
| Net mortgage asset | 50.702 | Derived |
| Other operating assets less operating liabilities | 393.744 | Derived residual |
| **Invested capital** | **14,534.955** | Derived |
| Homebuilding debt | (1,808.896) | Financial debt |
| **Operating common capital** | **12,726.059** | Derived |

The warehouse facility funds 88.31608468% of the filed mortgage-loan asset and is therefore netted against that asset rather than treated as financial debt. Its 5.61% cost remains inside the Financial Services margin. Pulte normally sells originated loans within 30 days. [Q3 2026 Form 10-Q, balance sheet p. 3; Note 4 pp. 16–17; Financial Services MD&A pp. 32–33](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

## Assumption register

Sequences run from P1 through P10. All outcome sequences are judgments sized to the retained Weigh mechanisms; the supporting current facts are Q3’s 24.8% reported gross margin, 10.3% SG&A, 10.4% incentives, 6% lower orders, 13% lower orders per community, 4% higher backlog, 55% optioned lots, and 8,000 optioned lots abandoned. [Q3 release, operating results](https://www.sec.gov/Archives/edgar/data/822416/000082241626000041/ex991earningspr9302026.htm); [Q3 2026 Form 10-Q, MD&A pp. 24–35](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

| ID | Driver | P1→P10 assumption |
|---|---|---|
| O1 | Closing growth | 4.0%, 5.0%, 5.0%, 5.0%, 4.5%, 4.0%, 3.5%, 3.0%, 2.5%, 2.0% |
| O1 | ASP growth | 1.7%, 2.0%, 2.0%, 2.0%, 1.8%, 1.6%, 1.4%, 1.2%, 1.2%, 1.5% |
| O1 | Reported-equivalent home gross margin | 25.8%, 27.0%, 28.0%, 28.5%, 28.5%, 27.0%, 25.5%, 24.0%, 22.0%, 19.5% |
| O1 | SG&A/home revenue | 10.2%, 9.8%, 9.4%, 9.0%, 8.8%, 9.0%, 9.5%, 10.0%, 10.3%, 10.7% |
| O1 | Invested capital/revenue | 90%, 89%, 87%, 85%, 83%, 82%, 82%, 82%, 83%, 84% |
| O2 | Closing growth | 0.5%, 1.5%, 2.0%, 2.5%, 2.5%, 2.0%, 1.5%, 1.0%, 1.0%, 0.5% |
| O2 | ASP growth | 0.3%, 0.5%, 0.7%, 1.0%, 1.0%, 1.0%, 1.2%, 1.5%, 1.5%, 2.0% |
| O2 | Reported-equivalent home gross margin | 24.5%, 24.8%, 25.0%, 25.2%, 25.0%, 24.0%, 23.0%, 22.0%, 21.0%, 20.0% |
| O2 | SG&A/home revenue | 10.4%, 10.2%, 10.0%, 9.8%, 9.6%, 10.0%, 10.25%, 10.5%, 10.75%, 11.0% |
| O2 | Invested capital/revenue | 91%, 91%, 90%, 89%, 88%, 87%, 86%, 85%, 85%, 85% |
| O3 | Closing growth | 8.0%, 6.0%, 5.0%, 4.0%, 3.5%, 3.0%, 2.0%, 1.5%, 1.0%, 0.5% |
| O3 | ASP growth | (7.5%), (3.0%), (1.0%), 0%, 0.5%, 1.0%, 1.5%, 1.5%, 1.5%, 2.0% |
| O3 | Reported-equivalent home gross margin | 22.0%, 20.5%, 20.0%, 20.5%, 21.0%, 21.0%, 20.5%, 20.0%, 19.5%, 19.0% |
| O3 | SG&A/home revenue | 10.6%, 10.0%, 9.5%, 9.0%, 8.7%, 9.0%, 9.5%, 10.0%, 10.5%, 11.0% |
| O3 | Invested capital/revenue | 92%, 91.5%, 90%, 88%, 86%, 85%, 84%, 83%, 82%, 81% |
| O4 | Closing growth | (10%), (8%), (3%), 0%, 2%, 3%, 3%, 2%, 1%, 0% |
| O4 | ASP growth | (2%), (1%), 0%, 1%, 1%, 1%, 1%, 1%, 1%, 2% |
| O4 | Reported-equivalent home gross margin | 18.0%, 16.0%, 15.5%, 17.0%, 19.0%, 20.0%, 20.5%, 21.0%, 21.0%, 21.0% |
| O4 | SG&A/home revenue | 12.5%, 13.0%, 13.0%, 13.0%, 12.5%, 12.5%, 12.5%, 12.5%, 12.6%, 12.6% |
| O4 | Invested capital/revenue | 97.9%, 102%, 101.5%, 100%, 99%, 99%, 99%, 98.5%, 98.5%, 98.5% |

Common assumptions:

| Assumption | Value and definition | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| P1 regional variation | Applied to global P1 closing/ASP growth. O1 closing adjustments: Northeast −1 point, Florida +2, Texas −0.5; O2: Northeast −2.5, Southeast −0.5, Florida +1.5, Midwest +0.5, Texas −0.5, West −1.5; O3: Northeast −1, Florida +2, Midwest +1, West −1; O4: Northeast/West −2, Florida +2, Texas −1. ASP modifiers are within ±0.5 point. | O1–O4 | Latest segment results show relative strength in Florida/Midwest and weakness in Northeast, Texas and West; precise continuation is uncertain. |
| Financial Services revenue per closing | Starts at TTM $13,280. Growth: O1 2%, 2%, 2%, 2%, 1.8%, 1.6%, 1.4%, 1.2%, 1.2%, 1.5%; O2 1%, 1%, 1%, 1.2%, 1.2%, 1.2%, 1.2%, 1.5%, 1.5%, 2%; O3 −4%, −1%, 0%, 0.5%, 1%, 1%, 1.5%, 1.5%, 1.5%, 2%; O4 −2%, −1%, 0%, then 1% through P9 and 2% in P10. | O1–O4 | Q3 mortgage capture was 85%; revenue remains tied to closings and loan size. |
| Financial Services PBT margin | O1 35%→38%→35%; O2 34%→35%→33%; O3 30%→32%; O4 20%→28%. | O1–O4 | FY2025 margin 40.7%; YTD2026 34.6%. Mortgage-sale disruption remains the main uncertainty. |
| Other Homebuilding revenue | 1.0% of regional home revenue through P5; 0.9% thereafter. Gross margin 10%. | O1–O4 | TTM other revenue was about 1% of home revenue; land-sale timing is volatile. |
| Interest presentation | Add 0.75% of home revenue to reported-equivalent gross profit, then charge interest on opening financial debt. | O1–O4 | Q3 YTD capitalized-interest expense was $81.979m, or 0.747% of home revenue. This avoids burying financing inside gross margin. [Q3 10-Q, Note 2, pp. 10–11](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm). |
| Debt rate | 5.75% in P1–P4; 6.25% on the refinancing path in P5–P10. | O1–O4 | Filed fixed-rate debt averages 5.75%; maturities occur in 2031–2036. The refinancing premium is a judgment. |
| Capex/revenue | O1 0.78% fading to 0.60%; O2 0.70% to 0.60%; O3 0.60% around 0.58%–0.60%; O4 0.45% to 0.60%. | O1–O4 | Historical range 0.53%–0.71%; O1 initially includes faster community and systems investment. |
| D&A/revenue | O1 0.70% to 0.60%; O2 0.67% to 0.60%; O3 0.65% to 0.60%; O4 0.75% to 0.60%. | O1–O4 | Historical range 0.44%–0.65%; O4’s D&A initially lags retrenchment. |
| Tax | 24.5% P1, 25.0% thereafter. | O1–O4 | Management guided Q4 to approximately 24.5% absent discrete items; longer-run rate allows for credit expiration. |
| SBC | 0.32% of revenue, contained in SG&A; no addback. | O1–O4 | FY2025 ratio was 0.32%. |
| Working capital | Ending invested capital equals the outcome IC/revenue ratio. WC investment is the residual after capex−D&A and net-mortgage-asset reinvestment. | O1–O4 | This captures inventory, land options, unconsolidated investments and operating liabilities. It is the largest modeling uncertainty. |
| Net borrowing | `12.44514345% × net investment`; negative investment causes proportional debt repayment. | O1–O4 | Filed revolver had $1.4bn availability and covenant compliance; no evidence supports a different lender-provided share in an operating outcome. |
| Terminal growth | 2.5% O1–O3; 2.0% O4. | O1–O4 | Judgment anchored to the Federal Reserve’s 2% longer-run inflation objective and modest real housing/population growth. [Federal Reserve, Statement on Longer-Run Goals, pp. 1–2](https://www.federalreserve.gov/monetarypolicy/files/FOMC_LongerRunGoals.pdf); [Census, 2023 National Population Projections, Tables 1 and 13](https://www.census.gov/data/tables/2023/demo/popproj/2023-summary-tables.html). |
| Shares and excess assets | 185.291754m shares held constant; $369.902m excess cash added once; cash income excluded. | All | No buyback accretion. Shortfalls are funded by owners and discounted at `r`. |
| O5 recovery | P1 owner funding of $1.5bn; P2 liquidation at 50% inventory recovery, 50% unconsolidated-investment recovery, 25% other-asset recovery, zero goodwill/intangible/DTA recovery, and $1.5bn wind-down cost. | O5 | Labeled judgment; inventory-recovery sensitivity is 40%–60%. |

## Period 1

Period 1 runs from 2026-11-15 through 2027-11-15. It contains 46/92 of Q4 2026, all of Q1–Q3 2027, and 46/92 of Q4 2027. Q4 2026 uses the company’s midpoint of 7,250 closings at $555,000 ASP plus the TTM ratio of ancillary revenue. The 2027 quarterly allocation—22%, 25%, 25%, 28%—is a seasonality judgment. Pulte states that fourth-quarter closings and cash flow are normally seasonally higher. [Q3 2026 call, prepared remarks on guidance and seasonality](https://stockanalysis.com/stocks/phm/transcripts/712426-q3-2026/).

| ID | Remainder Q4 2026 | Q1–Q3 2027 | First 46 days Q4 2027 | P1 revenue | Implied FY2027 |
|---|---:|---:|---:|---:|---:|
| O1 | 2,080.178 | 12,481.458 | 2,426.950 | 16,988.587 | 17,335.358 |
| O2 | 2,080.178 | 11,730.077 | 2,280.848 | 16,091.104 | 16,291.774 |
| O3 | 2,080.178 | 11,691.082 | 2,273.266 | 16,044.527 | 16,237.614 |
| O4 | 2,080.178 | 10,045.224 | 1,953.238 | 14,078.640 | 13,951.700 |
| O5 | N/M—restructuring | N/M | N/M | N/M | N/M |

Period-1 comparison:

| Line | Company guidance or derived proxy | Latest Q3 annualized, excluding identified one-offs | Management target/contract | O1 | O2 | O3 | O4 | O5 |
|---|---:|---:|---|---:|---:|---:|---:|---|
| Revenue | 16,641.428 annualized Q4 total-revenue proxy | 15,895.384 | Q4 community count +3%–5%; no signed revenue contract | 16,988.587 | 16,091.104 | 16,044.527 | 14,078.640 | N/M |
| Home-sale gross margin | 24.25% Q4 midpoint | 25.47%, excluding $26m Q3 land impairments | 60% dirt-sale/build-to-order mix by end-2027 | 25.80% | 24.50% | 22.00% | 18.00% | N/M |
| Capex | No guidance | 91.696 | None | 132.511 | 112.638 | 96.267 | 63.354 | N/M |
| D&A | No guidance | 106.764 | None | 118.920 | 107.810 | 104.289 | 105.590 | N/M |
| Tax rate | 24.50% | 24.50% normalized | No separate target | 24.50% | 24.50% | 24.50% | 24.50% | N/M |

The filed balance sheet ends September 30, 2026. Because no November 15 balance sheet exists, the model holds September 30 debt, invested capital and excess cash at the valuation date. Cash generated or spent from October 1 through November 15 is assumed retained inside the $1.0bn operating-cash balance and is not added as a second receipt or excess asset. This is a judgment and a timing limitation.

# Outcome schedules

## O1 — Mix-led compounding

P1–P5 captures mix, build-to-order and community advantages. From P6 onward the margin and SG&A advantages fade because the research classified controlled sites and large active-adult communities as time-boxed. Derived value: **$115.25/share**; with net borrowing set to zero: **$111.63/share**.

### Income and owner-cash schedule

| P | End date | Closings | Revenue | Gross | Operating home gross | SG&A | FS PBT | Interest | Pretax | Tax | NI | D&A | Capex | WC inv. | Other inv. | Borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 29,023 | 16,988.587 | 25.80% | 4,362.467 | 1,675.976 | 137.598 | 104.012 | 2,736.509 | 670.445 | 2,066.064 | 118.920 | 132.511 | 737.886 | 3.296 | 93.933 | 1,405.224 |
| 2 | 2028-11-15 | 30,474 | 18,194.776 | 27.00% | 4,883.375 | 1,724.579 | 151.578 | 109.413 | 3,218.559 | 804.640 | 2,413.919 | 127.363 | 141.919 | 885.233 | 3.834 | 112.457 | 1,622.754 |
| 3 | 2029-11-15 | 31,998 | 19,486.605 | 28.00% | 5,418.567 | 1,771.636 | 166.850 | 115.879 | 3,716.749 | 929.187 | 2,787.562 | 132.509 | 146.150 | 742.249 | 4.106 | 94.583 | 2,122.148 |
| 4 | 2030-11-15 | 33,597 | 20,870.154 | 28.50% | 5,904.212 | 1,816.681 | 183.526 | 121.317 | 4,169.925 | 1,042.481 | 3,127.443 | 137.743 | 150.265 | 769.365 | 4.398 | 97.854 | 2,439.013 |
| 5 | 2031-11-15 | 35,109 | 22,201.879 | 28.50% | 6,280.959 | 1,889.656 | 195.236 | 137.983 | 4,470.030 | 1,117.508 | 3,352.523 | 142.092 | 150.973 | 674.815 | 4.233 | 85.614 | 2,750.208 |
| 6 | 2032-11-15 | 36,514 | 23,436.704 | 27.00% | 6,296.369 | 2,042.066 | 203.580 | 143.334 | 4,334.970 | 1,083.743 | 3,251.228 | 147.651 | 152.339 | 781.853 | 3.997 | 98.384 | 2,559.074 |
| 7 | 2033-11-15 | 37,792 | 24,596.586 | 25.50% | 6,250.788 | 2,262.190 | 210.807 | 149.482 | 4,071.353 | 1,017.838 | 3,053.515 | 152.499 | 154.958 | 944.954 | 3.690 | 118.366 | 2,220.778 |
| 8 | 2034-11-15 | 38,925 | 25,638.498 | 24.00% | 6,143.253 | 2,482.122 | 216.767 | 156.880 | 3,743.356 | 935.839 | 2,807.517 | 156.395 | 158.959 | 848.489 | 3.315 | 106.327 | 2,059.477 |
| 9 | 2035-11-15 | 39,899 | 26,594.813 | 22.00% | 5,857.455 | 2,651.947 | 221.772 | 163.526 | 3,286.927 | 821.732 | 2,465.195 | 159.569 | 162.228 | 1,044.425 | 3.043 | 130.690 | 1,545.758 |
| 10 | 2036-11-15 | 40,697 | 27,533.610 | 19.50% | 5,397.825 | 2,852.184 | 223.223 | 171.694 | 2,621.160 | 655.290 | 1,965.870 | 165.202 | 165.202 | 1,051.551 | 2.987 | 131.239 | 1,042.571 |

### Segment revenue

| P | Northeast | Southeast | Florida | Midwest | Texas | West | Other HB | Financial Services |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,059.240 | 2,966.909 | 4,561.005 | 2,710.211 | 1,550.640 | 3,583.132 | 164.311 | 393.138 |
| 2 | 1,134.446 | 3,177.559 | 4,884.837 | 2,902.636 | 1,660.736 | 3,837.534 | 175.977 | 421.050 |
| 3 | 1,214.992 | 3,403.166 | 5,231.660 | 3,108.723 | 1,778.648 | 4,109.999 | 188.472 | 450.945 |
| 4 | 1,301.256 | 3,644.791 | 5,603.108 | 3,329.442 | 1,904.932 | 4,401.809 | 201.853 | 482.962 |
| 5 | 1,384.289 | 3,877.365 | 5,960.642 | 3,541.894 | 2,026.486 | 4,682.689 | 214.734 | 513.780 |
| 6 | 1,462.696 | 4,096.979 | 6,298.253 | 3,742.507 | 2,141.266 | 4,947.916 | 204.207 | 542.880 |
| 7 | 1,535.084 | 4,299.738 | 6,609.954 | 3,927.724 | 2,247.237 | 5,192.789 | 214.313 | 569.747 |
| 8 | 1,600.111 | 4,481.875 | 6,889.951 | 4,094.102 | 2,342.430 | 5,412.755 | 223.391 | 593.882 |
| 9 | 1,659.795 | 4,649.049 | 7,146.947 | 4,246.812 | 2,429.803 | 5,614.651 | 231.724 | 616.034 |
| 10 | 1,718.385 | 4,813.161 | 7,399.234 | 4,396.724 | 2,515.575 | 5,812.848 | 239.903 | 637.780 |

### Operating balance sheet

| P | Inventory | Net mortgage asset | Other net operating assets | Invested capital | Debt | Operating common capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 14,788.024 | 53.998 | 447.706 | 15,289.728 | 1,902.829 | 13,386.899 |
| 2 | 15,486.019 | 57.832 | 649.500 | 16,193.351 | 2,015.286 | 14,178.065 |
| 3 | 16,020.110 | 61.938 | 871.298 | 16,953.347 | 2,109.868 | 14,843.478 |
| 4 | 16,551.978 | 66.336 | 1,121.317 | 17,739.631 | 2,207.723 | 15,531.909 |
| 5 | 17,178.692 | 70.569 | 1,178.298 | 18,427.559 | 2,293.336 | 16,134.223 |
| 6 | 17,924.797 | 74.566 | 1,218.734 | 19,218.097 | 2,391.720 | 16,826.377 |
| 7 | 18,811.895 | 78.256 | 1,279.049 | 20,169.201 | 2,510.086 | 17,659.115 |
| 8 | 19,856.980 | 81.571 | 1,085.017 | 21,023.568 | 2,616.413 | 18,407.155 |
| 9 | 20,855.116 | 84.614 | 1,133.966 | 22,073.695 | 2,747.103 | 19,326.592 |
| 10 | 21,857.860 | 87.601 | 1,182.772 | 23,128.233 | 2,878.342 | 20,249.891 |

Terminal: revenue `$28,221.951m`; reported home gross margin `19.5%`; NI `$2,012.084m`/`7.13%`; D&A and capex `$169.332m` each; WC investment `$576.016m`; other reinvestment `$2.190m`; total reinvestment `$578.206m`; net borrowing `$71.959m`; owner cash `$1,505.837m`. Reinvestment/NOPAT is `26.93%`, giving `g/reinvestment = 9.28%`; the invested-capital roll gives `9.06%`, both below `r`.

Valuation: explicit PV `$12,425.056m` + terminal PV `$8,559.592m` + excess assets `$369.902m` = equity `$21,354.551m`, or **$115.25/share**. Sensitivities: `r−100 bp $131.07`; `r+100 bp $103.16`; holding P5 ratios through P10 and terminal gives `$198.82`.

## O2 — Price discipline

The path maintains margins initially but removes excess returns after P5. Derived value: **$92.59/share**; zero-net-borrowing value: **$90.46/share**.

### Income and owner-cash schedule

| P | End date | Closings | Revenue | Gross | Operating home gross | SG&A | FS PBT | Interest | Pretax | Tax | NI | D&A | Capex | WC inv. | Other inv. | Borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 27,916 | 16,091.104 | 24.50% | 3,929.167 | 1,618.350 | 127.309 | 104.012 | 2,349.675 | 575.670 | 1,774.005 | 107.810 | 112.638 | 102.394 | 0.728 | 13.434 | 1,679.490 |
| 2 | 2028-11-15 | 28,335 | 16,416.033 | 24.80% | 4,055.665 | 1,619.091 | 132.430 | 104.784 | 2,480.093 | 620.023 | 1,860.070 | 108.346 | 111.629 | 291.109 | 1.293 | 36.798 | 1,601.183 |
| 3 | 2029-11-15 | 28,901 | 16,862.739 | 25.00% | 4,198.344 | 1,630.425 | 138.407 | 106.900 | 2,615.730 | 653.933 | 1,961.798 | 109.608 | 111.294 | 234.596 | 1.592 | 29.604 | 1,753.527 |
| 4 | 2030-11-15 | 29,624 | 17,457.961 | 25.20% | 4,380.094 | 1,654.139 | 143.569 | 108.602 | 2,777.800 | 694.450 | 2,083.350 | 111.731 | 113.477 | 357.349 | 2.026 | 44.942 | 1,767.172 |
| 5 | 2031-11-15 | 30,364 | 18,074.195 | 25.00% | 4,499.544 | 1,677.500 | 148.924 | 120.855 | 2,867.588 | 716.897 | 2,150.691 | 113.867 | 115.675 | 363.797 | 2.102 | 45.762 | 1,828.746 |
| 6 | 2032-11-15 | 30,972 | 18,602.902 | 24.00% | 4,455.414 | 1,800.167 | 153.726 | 123.715 | 2,701.459 | 675.365 | 2,026.094 | 115.338 | 117.198 | 275.489 | 1.884 | 34.751 | 1,781.612 |
| 7 | 2033-11-15 | 31,436 | 19,108.529 | 23.00% | 4,391.602 | 1,895.323 | 155.648 | 125.887 | 2,542.682 | 635.671 | 1,907.012 | 116.562 | 118.473 | 245.260 | 1.640 | 30.965 | 1,689.166 |
| 8 | 2034-11-15 | 31,751 | 19,589.109 | 22.00% | 4,312.491 | 1,990.380 | 157.250 | 127.822 | 2,368.599 | 592.150 | 1,776.449 | 117.535 | 119.494 | 213.890 | 1.558 | 27.057 | 1,586.099 |
| 9 | 2035-11-15 | 32,068 | 20,081.775 | 21.00% | 4,226.623 | 2,089.020 | 158.834 | 129.513 | 2,184.413 | 546.103 | 1,638.310 | 120.491 | 120.491 | 417.169 | 1.598 | 52.116 | 1,271.660 |
| 10 | 2036-11-15 | 32,229 | 20,585.827 | 20.00% | 4,133.506 | 2,191.256 | 160.391 | 132.770 | 1,987.799 | 496.950 | 1,490.849 | 123.515 | 123.515 | 426.810 | 1.635 | 53.321 | 1,115.725 |

### Segment revenue

| P | Northeast | Southeast | Florida | Midwest | Texas | West | Other HB | Financial Services |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 991.024 | 2,813.525 | 4,324.349 | 2,595.799 | 1,478.996 | 3,357.362 | 155.611 | 374.438 |
| 2 | 1,010.918 | 2,870.007 | 4,411.161 | 2,647.910 | 1,508.686 | 3,424.761 | 158.734 | 383.855 |
| 3 | 1,038.355 | 2,947.899 | 4,530.880 | 2,719.774 | 1,549.632 | 3,517.709 | 163.042 | 395.447 |
| 4 | 1,074.957 | 3,051.812 | 4,690.593 | 2,815.646 | 1,604.257 | 3,641.709 | 168.790 | 410.198 |
| 5 | 1,112.849 | 3,159.389 | 4,855.937 | 2,914.898 | 1,660.807 | 3,770.079 | 174.740 | 425.498 |
| 6 | 1,146.457 | 3,254.802 | 5,002.586 | 3,002.928 | 1,710.963 | 3,883.935 | 162.015 | 439.216 |
| 7 | 1,177.618 | 3,343.268 | 5,138.556 | 3,084.547 | 1,757.467 | 3,989.501 | 166.419 | 451.154 |
| 8 | 1,207.235 | 3,427.351 | 5,267.791 | 3,162.124 | 1,801.667 | 4,089.837 | 170.604 | 462.500 |
| 9 | 1,237.597 | 3,513.549 | 5,400.276 | 3,241.651 | 1,846.979 | 4,192.696 | 174.895 | 474.132 |
| 10 | 1,268.661 | 3,601.739 | 5,535.823 | 3,323.016 | 1,893.338 | 4,297.933 | 179.285 | 486.033 |

### Operating balance sheet

| P | Inventory | Net mortgage asset | Other net operating assets | Invested capital | Debt | Operating common capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 14,160.561 | 51.430 | 430.914 | 14,642.905 | 1,822.330 | 12,820.574 |
| 2 | 14,444.834 | 52.723 | 441.033 | 14,938.590 | 1,859.129 | 13,079.461 |
| 3 | 14,673.824 | 54.316 | 448.325 | 15,176.465 | 1,888.733 | 13,287.732 |
| 4 | 15,022.287 | 56.342 | 458.957 | 15,537.585 | 1,933.675 | 13,603.911 |
| 5 | 15,377.083 | 58.443 | 469.766 | 15,905.292 | 1,979.436 | 13,925.855 |
| 6 | 15,661.454 | 60.327 | 462.744 | 16,184.525 | 2,014.187 | 14,170.338 |
| 7 | 15,902.223 | 61.967 | 469.145 | 16,433.335 | 2,045.152 | 14,388.183 |
| 8 | 16,112.604 | 63.526 | 474.613 | 16,650.742 | 2,072.209 | 14,578.534 |
| 9 | 16,517.835 | 65.123 | 486.550 | 17,069.508 | 2,124.325 | 14,945.184 |
| 10 | 16,932.433 | 66.758 | 498.762 | 17,497.953 | 2,177.645 | 15,320.308 |

Terminal: revenue `$21,100.473m`; gross `20.0%`; NI `$1,528.110m`/`7.24%`; D&A and capex `$126.603m`; WC investment `$435.780m`; other reinvestment `$1.669m`; total reinvestment `$437.449m`; net borrowing `$54.441m`; owner cash `$1,145.103m`. Reinvestment/NOPAT is `26.83%`; `g/reinvestment = 9.32%`; balance-sheet RONIC `9.09%`, below `r`.

Valuation: explicit PV `$10,277.800m` + terminal PV `$6,509.078m` + excess assets `$369.902m` = `$17,156.780m`, or **$92.59/share**. Sensitivities: `r−100 bp $104.71`; `r+100 bp $83.32`; P5 ratios held thereafter `$127.79`.

## O3 — Volume-first reset

Lower ASP and margin buy volume and improve turns, but the model still requires positive working-capital investment. Derived value: **$78.73/share**; zero-net-borrowing value: **$76.55/share**.

### Income and owner-cash schedule

| P | End date | Closings | Revenue | Gross | Operating home gross | SG&A | FS PBT | Interest | Pretax | Tax | NI | D&A | Capex | WC inv. | Other inv. | Borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 30,154 | 16,044.527 | 22.00% | 3,527.398 | 1,643.535 | 115.329 | 104.012 | 1,910.686 | 468.118 | 1,442.568 | 104.289 | 96.267 | 231.932 | 2.100 | 28.127 | 1,244.685 |
| 2 | 2028-11-15 | 31,963 | 16,505.132 | 20.50% | 3,387.736 | 1,594.229 | 121.026 | 105.629 | 1,824.847 | 456.212 | 1,368.635 | 105.633 | 95.730 | 348.526 | 2.608 | 42.467 | 1,069.871 |
| 3 | 2029-11-15 | 33,561 | 17,161.321 | 20.00% | 3,438.692 | 1,574.341 | 129.196 | 108.071 | 1,902.048 | 475.512 | 1,426.536 | 108.116 | 99.536 | 348.803 | 2.771 | 42.686 | 1,126.229 |
| 4 | 2030-11-15 | 34,903 | 17,849.977 | 20.50% | 3,662.414 | 1,551.140 | 137.249 | 110.525 | 2,155.233 | 538.808 | 1,616.425 | 110.670 | 103.530 | 267.301 | 2.630 | 32.705 | 1,386.339 |
| 5 | 2031-11-15 | 36,125 | 18,569.391 | 21.00% | 3,899.188 | 1,559.675 | 145.787 | 122.180 | 2,381.047 | 595.262 | 1,785.785 | 113.273 | 109.559 | 262.653 | 2.758 | 32.569 | 1,556.658 |
| 6 | 2032-11-15 | 37,209 | 19,299.087 | 21.00% | 4,056.325 | 1,678.479 | 154.070 | 124.216 | 2,424.485 | 606.121 | 1,818.364 | 115.795 | 115.795 | 431.986 | 2.562 | 54.080 | 1,437.896 |
| 7 | 2033-11-15 | 37,953 | 19,980.345 | 20.50% | 4,102.973 | 1,834.270 | 159.509 | 127.596 | 2,317.993 | 579.498 | 1,738.495 | 119.882 | 119.882 | 376.931 | 2.334 | 47.200 | 1,406.429 |
| 8 | 2034-11-15 | 38,522 | 20,584.251 | 20.00% | 4,127.527 | 1,989.170 | 164.330 | 130.546 | 2,190.044 | 547.511 | 1,642.533 | 123.506 | 123.506 | 299.369 | 2.069 | 37.514 | 1,378.609 |
| 9 | 2035-11-15 | 38,908 | 21,101.945 | 19.50% | 4,129.374 | 2,141.157 | 168.463 | 132.890 | 2,042.142 | 510.536 | 1,531.607 | 126.612 | 126.612 | 216.893 | 1.774 | 27.213 | 1,340.154 |
| 10 | 2036-11-15 | 39,102 | 21,631.604 | 19.00% | 4,128.502 | 2,299.419 | 172.691 | 134.591 | 1,885.997 | 471.499 | 1,414.498 | 129.790 | 129.790 | 216.189 | 1.815 | 27.131 | 1,223.624 |

### Segment revenue

| P | Northeast | Southeast | Florida | Midwest | Texas | West | Other HB | Financial Services |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 992.496 | 2,802.305 | 4,315.491 | 2,583.551 | 1,468.062 | 3,343.142 | 155.050 | 384.430 |
| 2 | 1,020.484 | 2,881.330 | 4,437.188 | 2,656.407 | 1,509.461 | 3,437.419 | 159.423 | 403.421 |
| 3 | 1,060.793 | 2,995.142 | 4,612.456 | 2,761.335 | 1,569.085 | 3,573.197 | 165.720 | 423.592 |
| 4 | 1,103.225 | 3,114.948 | 4,796.955 | 2,871.789 | 1,631.848 | 3,716.124 | 172.349 | 442.739 |
| 5 | 1,147.547 | 3,240.091 | 4,989.672 | 2,987.163 | 1,697.408 | 3,865.420 | 179.273 | 462.817 |
| 6 | 1,193.793 | 3,370.667 | 5,190.756 | 3,107.545 | 1,765.813 | 4,021.196 | 167.848 | 481.468 |
| 7 | 1,235.934 | 3,489.651 | 5,373.990 | 3,217.242 | 1,828.147 | 4,163.144 | 173.773 | 498.464 |
| 8 | 1,273.290 | 3,595.126 | 5,536.419 | 3,314.483 | 1,883.402 | 4,288.975 | 179.025 | 513.530 |
| 9 | 1,305.313 | 3,685.544 | 5,675.660 | 3,397.842 | 1,930.770 | 4,396.843 | 183.528 | 526.446 |
| 10 | 1,338.077 | 3,778.051 | 5,818.119 | 3,483.128 | 1,979.232 | 4,507.204 | 188.134 | 539.659 |

### Operating balance sheet

| P | Inventory | Net mortgage asset | Other net operating assets | Invested capital | Debt | Operating common capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,954.541 | 52.802 | 753.621 | 14,760.965 | 1,837.023 | 12,923.941 |
| 2 | 14,029.214 | 55.411 | 1,017.572 | 15,102.196 | 1,879.490 | 13,222.706 |
| 3 | 14,086.207 | 58.181 | 1,300.800 | 15,445.189 | 1,922.176 | 13,523.013 |
| 4 | 14,132.609 | 60.811 | 1,514.559 | 15,707.979 | 1,954.881 | 13,753.099 |
| 5 | 14,341.841 | 63.569 | 1,564.266 | 15,969.676 | 1,987.449 | 13,982.227 |
| 6 | 14,733.319 | 66.131 | 1,604.774 | 16,404.224 | 2,041.529 | 14,362.695 |
| 7 | 15,060.324 | 68.465 | 1,654.700 | 16,783.490 | 2,088.729 | 14,694.760 |
| 8 | 15,316.605 | 70.535 | 1,697.788 | 17,084.928 | 2,126.244 | 14,958.684 |
| 9 | 15,497.898 | 72.309 | 1,733.388 | 17,303.595 | 2,153.457 | 15,150.138 |
| 10 | 15,677.858 | 74.124 | 1,769.618 | 17,521.599 | 2,180.588 | 15,341.011 |

Terminal: revenue `$22,172.394m`; gross `19.0%`; NI `$1,451.112m`/`6.55%`; D&A and capex `$133.034m`; WC investment `$436.187m`; other reinvestment `$1.853m`; total reinvestment `$438.040m`; net borrowing `$54.515m`; owner cash `$1,067.587m`. Reinvestment/NOPAT `28.20%`; `g/reinvestment = 8.87%`; balance-sheet RONIC `8.65%`.

Valuation: explicit PV `$8,150.127m` + terminal PV `$6,068.455m` + excess assets `$369.902m` = `$14,588.484m`, or **$78.73/share**. Sensitivities: `r−100 bp $89.84`; `r+100 bp $70.27`; P5 ratios held thereafter `$100.65`.

## O4 — Land-cycle retrenchment

The first three periods release working capital but repay debt proportionately; owner-cash margins are 9.1%, 7.4% and 5.4%, within the Weigh transition range. The smaller platform remains capital intensive. Derived value: **$47.73/share**; zero-net-borrowing value: **$46.87/share**.

### Income and owner-cash schedule

| P | End date | Closings | Revenue | Gross | Operating home gross | SG&A | FS PBT | Interest | Pretax | Tax | NI | D&A | Capex | WC inv. | Other inv. | Borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 25,002 | 14,078.640 | 18.00% | 2,553.203 | 1,702.135 | 65.077 | 104.012 | 825.750 | 202.309 | 623.442 | 105.590 | 63.354 | (703.721) | (6.009) | (93.583) | 1,281.825 |
| 2 | 2028-11-15 | 23,001 | 12,822.825 | 16.00% | 2,077.409 | 1,612.317 | 59.272 | 98.630 | 438.136 | 109.534 | 328.602 | 92.324 | 57.703 | (665.099) | (3.987) | (87.577) | 944.731 |
| 3 | 2029-11-15 | 22,311 | 12,438.141 | 15.50% | 1,954.935 | 1,563.948 | 63.244 | 93.595 | 372.666 | 93.167 | 279.500 | 85.823 | 62.191 | (429.716) | (1.221) | (56.572) | 677.497 |
| 4 | 2030-11-15 | 22,311 | 12,562.522 | 17.00% | 2,156.744 | 1,579.587 | 69.683 | 90.342 | 568.648 | 142.162 | 426.486 | 82.913 | 65.325 | (44.998) | 0.395 | (7.740) | 480.937 |
| 5 | 2031-11-15 | 22,758 | 12,941.910 | 19.00% | 2,472.230 | 1,564.703 | 77.770 | 97.714 | 900.101 | 225.025 | 675.075 | 82.828 | 71.181 | 260.412 | 1.204 | 31.109 | 456.215 |
| 6 | 2032-11-15 | 23,440 | 13,450.447 | 20.00% | 2,702.082 | 1,627.760 | 84.015 | 99.658 | 1,070.399 | 267.600 | 802.799 | 83.393 | 76.668 | 508.521 | 1.656 | 62.655 | 362.003 |
| 7 | 2033-11-15 | 24,144 | 13,992.500 | 20.50% | 2,878.710 | 1,693.359 | 90.638 | 103.574 | 1,184.607 | 296.152 | 888.455 | 85.354 | 81.157 | 539.108 | 1.722 | 66.785 | 418.608 |
| 8 | 2034-11-15 | 24,626 | 14,415.074 | 21.00% | 3,035.427 | 1,744.498 | 93.376 | 107.748 | 1,289.116 | 322.279 | 966.837 | 86.490 | 85.049 | 346.371 | 1.343 | 43.094 | 663.659 |
| 9 | 2035-11-15 | 24,873 | 14,704.817 | 21.00% | 3,096.439 | 1,793.799 | 95.252 | 110.442 | 1,300.263 | 325.066 | 975.198 | 88.229 | 88.229 | 284.476 | 0.921 | 35.518 | 725.319 |
| 10 | 2036-11-15 | 24,873 | 14,998.913 | 21.00% | 3,158.368 | 1,829.675 | 97.157 | 112.662 | 1,326.258 | 331.564 | 994.693 | 89.993 | 89.993 | 288.750 | 0.935 | 36.052 | 741.060 |

### Segment revenue

| P | Northeast | Southeast | Florida | Midwest | Texas | West | Other HB | Financial Services |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 865.056 | 2,474.107 | 3,822.774 | 2,260.047 | 1,282.116 | 2,912.984 | 136.171 | 325.386 |
| 2 | 787.893 | 2,253.417 | 3,481.782 | 2,058.450 | 1,167.751 | 2,653.146 | 124.024 | 296.361 |
| 3 | 764.256 | 2,185.814 | 3,377.329 | 1,996.697 | 1,132.719 | 2,573.551 | 120.304 | 287.471 |
| 4 | 771.899 | 2,207.672 | 3,411.102 | 2,016.664 | 1,144.046 | 2,599.287 | 121.507 | 290.345 |
| 5 | 795.210 | 2,274.344 | 3,514.118 | 2,077.567 | 1,178.596 | 2,677.785 | 125.176 | 299.114 |
| 6 | 827.257 | 2,366.000 | 3,655.737 | 2,161.293 | 1,226.094 | 2,785.700 | 117.199 | 311.168 |
| 7 | 860.596 | 2,461.350 | 3,803.063 | 2,248.393 | 1,275.505 | 2,897.964 | 121.922 | 323.708 |
| 8 | 886.586 | 2,535.683 | 3,917.915 | 2,316.295 | 1,314.026 | 2,985.482 | 125.604 | 333.484 |
| 9 | 904.406 | 2,586.650 | 3,996.665 | 2,362.852 | 1,340.437 | 3,045.490 | 128.129 | 340.187 |
| 10 | 922.494 | 2,638.383 | 4,076.599 | 2,410.109 | 1,367.246 | 3,106.400 | 130.691 | 346.991 |

### Operating balance sheet

| P | Inventory | Net mortgage asset | Other net operating assets | Invested capital | Debt | Operating common capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12,255.375 | 44.693 | 1,482.921 | 13,782.989 | 1,715.313 | 12,067.676 |
| 2 | 11,410.244 | 40.706 | 1,628.332 | 13,079.282 | 1,627.735 | 11,451.547 |
| 3 | 11,067.937 | 39.485 | 1,517.291 | 12,624.713 | 1,571.164 | 11,053.549 |
| 4 | 11,057.110 | 39.880 | 1,465.533 | 12,562.522 | 1,563.424 | 10,999.098 |
| 5 | 11,265.858 | 41.084 | 1,505.549 | 12,812.491 | 1,594.533 | 11,217.958 |
| 6 | 11,589.652 | 42.740 | 1,683.551 | 13,315.943 | 1,657.188 | 11,658.755 |
| 7 | 11,921.246 | 44.462 | 1,886.867 | 13,852.575 | 1,723.973 | 12,128.602 |
| 8 | 12,141.708 | 45.805 | 2,011.335 | 14,198.848 | 1,767.067 | 12,431.781 |
| 9 | 12,385.756 | 46.726 | 2,051.763 | 14,484.244 | 1,802.585 | 12,681.659 |
| 10 | 12,633.471 | 47.660 | 2,092.798 | 14,773.929 | 1,838.637 | 12,935.293 |

Terminal: revenue `$15,298.891m`; gross `21.0%`; NI `$1,014.587m`/`6.63%`; D&A and capex `$91.793m`; WC investment `$294.525m`; other reinvestment `$0.953m`; total reinvestment `$295.479m`; net borrowing `$36.773m`; owner cash `$755.881m`. Reinvestment/NOPAT `26.84%`; `g/reinvestment = 7.45%`; balance-sheet RONIC `7.30%`.

Valuation: explicit PV `$4,461.230m` + terminal PV `$4,012.467m` + excess assets `$369.902m` = `$8,843.600m`, or **$47.73/share**. Sensitivities: `r−100 bp $54.36`; `r+100 bp $42.67`; P5 ratios held thereafter `$39.04`.

## O5 — Financing break

O5 is valued on a restructuring/liquidation mechanism rather than forecast statements.

| Item | Amount | Type |
|---|---:|---|
| P1 owner funding shortfall | (1,500.000) | Judgment; discounted at `r` |
| Inventory proceeds at 50% | 7,045.255 | Derived from $14,090.509m |
| Operating cash and restricted cash | 1,038.125 | Sourced balance-sheet amounts |
| Net mortgage asset | 50.702 | Derived |
| Unconsolidated investments at 50% | 70.871 | Judgment |
| Other assets at 25% | 575.760 | Judgment |
| Gross recoverable assets | 8,780.712 | Derived |
| Operating liabilities | (3,196.804) | Sourced facts |
| Homebuilding debt | (1,808.896) | Sourced fact |
| Wind-down cost | (1,500.000) | Judgment |
| **P2 common recovery** | **2,275.012** | Derived |
| PV of P1 funding | (1,369.113) | Derived |
| PV of P2 recovery | 1,895.307 | Derived |
| Excess assets added once | 369.902 | Research-stage amount |
| **Equity value** | **896.096** | Derived |
| **Unfloored/floored value per share** | **$4.84 / $4.84** | Floor does not bind |

There is no forecast net borrowing, so the zero-net-borrowing value is also **$4.84**. Inventory recovery of 40% produces a negative unfloored value and a reported value of **$0**; 60% produces **$11.17/share**. Rate sensitivities are `$4.96` at `r−100 bp` and `$4.72` at `r+100 bp`.

The tail remains possible because the mortgage repurchase facility matures in August 2027 and senior-note refinancing begins in 2031. Contrary evidence is strong: Pulte had $1.4bn of revolver capacity, covenant compliance, low homebuilding leverage and no senior-note maturity before 2031. [Q3 2026 Form 10-Q, Note 4 pp. 16–17 and liquidity pp. 34–35](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

## Required justifications and limitations

- O1 P1 revenue is 2.09% above the derived Q4 annualized guidance proxy. The outcome assumes 4% global closing growth, higher Florida growth, 1.7% ASP growth, backlog conversion and the higher-value mix that exceeded 60% in Q3. This is still only 6.9% above the Q3 annualized revenue run rate.
- O1 P1 gross margin is 6.4% above the Q4 guidance midpoint but only 1.3% above the Q3 margin excluding the identified land impairment. The additional support is the end-2027 target of 60% dirt-sale/build-to-order mix, which management says normally earns the highest margin. [Q3 call Q&A, lines discussing the 60/40 target](https://stockanalysis.com/stocks/phm/transcripts/712426-q3-2026/).
- O1 P1 capex is 44.5% above the Q3 annualized rate and D&A is 11.4% above it. These are outcome-specific judgments for faster community expansion; the capex ratio is 0.78% of revenue, only modestly above the five-year 0.53%–0.71% range.
- O2 P1 capex is 22.8% above the Q3 annualized rate, but its 0.70% revenue ratio equals the high end of filed history.
- O3 P1 gross margin is 13.6% below the Q3 run rate excluding impairments. That is the defining volume-first mechanism: lower price and mortgage incentives are assumed finally to create incremental absorption. Management presently says additional discounting is often price-inelastic, which is why O3 retains only an 18% probability.
- O4 P1 revenue is 11.4% below the Q3 annualized run rate, gross margin is about 29% below the adjusted run rate, and capex is 30.9% lower. Those deviations implement the retained retrenchment mechanism: lower starts and land spend, option abandonment, impairment and deliberate platform contraction.
- Pulte has not issued detailed 2027 closings, land-spend or margin guidance. Consequently, the P1 component allocations after Q4 2026 and every P2–P10 driver remain judgments.
- The forecast assumes no acquisitions or dividends as separate cash flows and no buyback accretion. Every shortfall is an owner flow discounted at `r` without issuing additional shares.
- The P5-ratio sensitivity shows why terminal fade matters. Research found no company-wide brand, purchasing, data or process moat sufficient to protect excess returns against leading public builders. Controlled sites and active-adult community investment are time-boxed and therefore fade inside P6–P10. Terminal RONIC is consequently below `r` in every outcome; no terminal excess-return moat is assumed.
- Working capital is the largest uncertainty. Pulte does not disclose forward land-vintage margins, capital by buyer group, or enough data to separate future land-option deposits and unconsolidated investment from other operating working capital.
- Mechanical model checks passed for all 40 operating periods: owner-cash bridge, invested-capital roll, debt roll and probability sum.

No outcome or probability changed, so there is no change-log row; these are the first per-share values assigned to the retained outcomes.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Mix-led compounding | 20% | **$115.25** |
| O2 | Price discipline | 48% | **$92.59** |
| O3 | Volume-first reset | 18% | **$78.73** |
| O4 | Land-cycle retrenchment | 13% | **$47.73** |
| O5 | Financing break | 1% | **$4.84** |
| **Probability-weighted scenario value** |  | **100%** | **$87.92** |