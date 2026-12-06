# NTLA — model-stage DCF

**Valuation date:** 2026-10-29. **Security:** Intellia Therapeutics, Inc. common stock, ticker NTLA, Nasdaq Global Market. **Units:** USD millions except patients, rates and per-share amounts. Periods are twelve months from the valuation date: P1 ends 2027-10-29 and P10 ends 2036-10-29.

Displayed amounts are rounded; [model-calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/NTLA-20261029T235003Z-e52c/model-calc.ps1) retains full PowerShell decimal precision.

**Evidence labels:** **Fact** is stated by a primary source; **Derived** is reproduced arithmetic from sourced facts or stated assumptions; **Judgment** is an explicit model choice. Market quotes, analyst estimates/targets/ratings, consensus and reverse DCF are excluded.

## Findings

- **Derived:** probability-weighted scenario value is **$12.3081 per share**. This is a scenario value, not a statistical expectation.
- The representative values are O1 $26.0886, O2 $10.4350, O3 $5.9222, O4 $12.0936, O5 $0 and O6 $0.
- No model-stage primary evidence contradicts a Weigh outcome or warrants a probability change. Probabilities remain 27%, 32%, 8%, 12%, 12% and 9%, summing to exactly 1.000000000000.
- **Prominent financing finding:** O1/O2 require $554.899 million of owner-funded negative owner cash through P2; O3 requires $1,844.249 million through P5; O5 requires $2,227.368 million through P10. This contradicts a literal no-outside-funding operating plan—management guided existing resources only into 2028, excluding lonvo revenue. Under the required convention, shortfalls are owner-funded at the hurdle without changing shares. Real-world funding would likely involve dilution, licensing or additional debt. [Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652130/000119312526337952/ntla-20260630.htm), MD&A “Liquidity and Capital Resources”; [September 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1652130/000119312526383645/d110798d8k.htm), Item 1.01.
- No structural moat was established in Research. Each continuing outcome therefore reaches P10 revenue growth near 2%, a terminal reinvestment rate of 32.679739%, and an implied return on new capital exactly equal to the 9.18% hurdle.

## Timing, excess assets and calculation convention

Research found $550.237 million of June 30 pro-forma excess assets before post-June cash use. The valuation-date catch-up is:

`$455.151 TTM normalized owner burn × 121 / 365 = $150.885674`

`valuation-date excess assets = $550.237 − $150.885674 = $399.351326`

This is a **Derived/Judgment** estimate because the September-quarter filing was not available by the valuation date. It avoids valuing cash likely spent between June 30 and October 29. The September $75 million debt draw and its cash receipt cancel in net excess assets; the debt remains in the operating financing schedule.

Core equations:

- `owner cash = NI attributable common + D&A − capex − Δ operating WC − other reinvestment`; SBC remains an expense.
- `TV10 = owner cash10 × (1 + g) / (r − g)`.
- `equity = PV(owner cash1…10 + TV10) + valuation-date excess assets`.
- Shares are fixed at 152.931 million.
- `r = 9.18%`; `g = 3.00%`.
- The $75 million debt is refinanced at P5 with zero net borrowing. Debt issuance/repayment, acquisitions and dividends are not separate forecast lines.
- Interest income on excess assets is removed from forecast income; excess assets are added once.
- Operating leases remain in operating expense and are not deducted again as debt.

## Period 1 construction

P1 covers 2026-10-30 through 2027-10-29. The components are **Judgments** tied to management’s H1-2027 launch target.

| P1 component | Remaining Q4 2026 | Q1 2027 | Q2 2027 | Q3 2027 | Oct. 1–29, 2027 | P1 total |
|---|---:|---:|---:|---:|---:|---:|
| Collaboration revenue, all IDs | 5.0 | 7.5 | 7.5 | 7.5 | 2.5 | 30.0 |
| HAE starts, O1/O2/O4 | 0 | 0 | 20 | 30 | 10 | 60 |
| HAE revenue at $1.5m/start | 0 | 0 | 30.0 | 45.0 | 15.0 | 90.0 |
| Cash R&D + G&A + SBC | 80.0 | 116.0 | 116.0 | 116.0 | 37.0 | 465.0 |
| D&A | 1.5 | 2.25 | 2.25 | 2.25 | 0.75 | 9.0 |
| Capex | 0.8 | 1.2 | 1.2 | 1.2 | 0.6 | 5.0 |

Management gave no quantitative revenue, margin, capex, D&A or tax guidance. It said cash could fund operations into 2028, explicitly excluding lonvo revenue, and targeted a U.S. launch in H1 2027 if approved. [Q2 results Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1652130/000119312526336772/ntla-ex99_1.htm), pp. 1–4.

| Line | Outcome P1 | Guidance | Latest quarter annualized | P1 target/contract | Difference justification |
|---|---:|---|---:|---|---|
| Revenue, O1/O2/O4 | 120.0 | No quantitative guide | 30.636 | H1-2027 launch; no price or order disclosed | 291.7% above run rate because the successful path adds 60 starts × $1.5m. This is a judgment. |
| Revenue, O3/O5/O6 | 30.0 | Same | 30.636 | Lonvo does not launch | 2.1% below run rate. |
| EBIT margin, O1/O2/O4 | (304.0%) | No guide | (1,472.255%) | Commercial infrastructure underway | Product gross profit improves the ratio while launch/R&D spending remains. |
| EBIT margin, O3/O5/O6 | (1,480.0%) | No guide | (1,472.255%) | No launch | Within 0.5% of the run-rate percentage. |
| Capex | 5.0 | No guide | 3.776 | Tech Square fit-out; landlord allowance disclosed | 32.4% above run rate for launch/lab readiness. |
| D&A | 9.0 | No guide | 8.568 | No quantified target | 5.0% above run rate. |
| Cash tax | 0 | No guide | 0 | $1,671.3m federal NOL at 2025 year-end | Losses and NOLs support zero P1 tax. |

The annualized figures are **Derived**: Q2 revenue $7.659 × 4; EBIT loss $112.760 / $7.659; H1 capex $1.888 × 2; H1 D&A $4.284 × 2. [Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652130/000119312526337952/ntla-20260630.htm), statements of operations and cash flows.

## Historical anchors

| Fiscal period | Revenue | EBIT margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 33.053 | (810.37%) | (810.49%) | 20.85% | 38.59% | 70.03% | 142.22% |
| 2022 | 52.121 | (879.04%) | (909.78%) | 14.53% | 26.01% | 109.58% | 175.36% |
| 2023 | 36.275 | (1,420.51%) | (1,326.51%) | 24.74% | 38.55% | 151.05% | 369.54% |
| 2024 | 57.877 | (923.10%) | (896.77%) | 17.77% | 9.98% | (14.48%) | 266.55% |
| 2025 | 67.671 | (651.67%) | (609.85%) | 14.43% | 1.67% | 76.68% | 118.54% |
| TTM 2026-06-30 | 59.506 | (711.66%) | (672.16%) | 15.26% | 3.43% | 60.27% | 114.10% |

Revenue-based ratios are mechanically extreme for a pre-product-revenue company. Period 1 therefore uses absolute expense run rates; commercial-stage ratios are labeled judgments.

## Assumption register

| ID | Definition | Value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| A1 | Discount rate / terminal growth | r 9.18%; g 3.00% | All/O1–O3 | r fixed by Research. g is below CBO’s 2.7%–5.1% two-thirds nominal-GDP range through 2036. [CBO](https://www.cbo.gov/publication/62105), Fig. 2-8. |
| A2 | Shares / excess assets | 152.931m / 399.351 | All | Shares fixed; excess assets include the P0 burn adjustment. |
| A3 | HAE net revenue/start | $1.500m P1, +2% annually | O1/O2/O4 | Judgment. It equals 2.18 years of the $689,052 annualized Takhzyro Medicare comparator and 68% of CASGEVY’s $2.2m WAC; neither establishes lonvo price or coverage. |
| A4 | HAE starts | 60, 250, 450, 600, 650, 600, 550, 500, 450, 450 | O1/O2; O4 through P2 | Judgment. Cumulative 4,560 equals 65.14% of the company-estimated 7,000 treated U.S. patients. |
| A5 | ATTR economic revenue/start | $0.900m in P4, +2% annually | O1/O3 | Judgment. Equivalent gross price is $1.2m before Regeneron’s approximately 25% profit share. |
| A6 | ATTR starts | 0, 0, 0, 100, 350, 700, 1,000, 1,200, 1,250, 1,250 | O1/O3 | Judgment. Cumulative 5,850 equals 1.17%–2.34% of the company-estimated 250k–500k ATTRwt-CM population. |
| A7 | Collaboration revenue | 30, 25, 20, 15, then 10 annually | O1/O2/O4 | Judgment anchored to the Q2 annualized run rate. |
| A8 | COGS | 12% of product revenue | O1–O3 | Judgment; no Intellia commercial history exists. |
| A9 | P1 expenses | cash R&D 270; G&A 130; SBC 65; D&A 9 | All | Judgment anchored to Q2 annualized operating expense. SBC is not added back. |
| A10 | Mature expense ratios | O1 R&D 27%→25%, G&A 23%→22%; O2 29%→25%, 26%→24%; O3 32%→28%, 24%→21%; SBC 5%→3% | O1–O3 | Judgment. O3 retains $200m R&D/$100m G&A floors during P4–P5 launch. |
| A11 | D&A/capex/NWC | D&A 2%; capex 4%→3%; NWC 5% of revenue | O1–O3 | Judgment. Opening normalized NWC is −17.375; net PP&E $15.058m. |
| A12 | Other reinvestment | 8% revenue O1/O2; 10% O3 through P9 | O1–O3 | Judgment. P10 is balanced so `g / reinvestment rate = r`. |
| A13 | Tax | 21%; NOL utilization limited to 80%; full 21% at P10 | O1–O3 | Finite NOLs receive no perpetual terminal value. |
| A14 | Existing debt | $75 principal; 9.96569% proxy; $7.474 annual interest | All | Contract is one-month SOFR plus 6.15%, with 3% floor; due 2031-09-04 and refinanced with no net borrowing. |
| A15 | O4 transfer | $2,000 enterprise value less 5% costs; $500 CVR | O4 | Judgment, not a pending deal. Representative mechanism is a stock change of control. |
| A16 | O5 contraction | Revenue 30→5; R&D 270→50; G&A 130→40; SBC 65→8 | O5 | Judgment; no terminal value. |
| A17 | O6 resolution/recovery | Creditor event P2; zero common recovery | O6 | Judgment. The facility has first-priority liens over substantially all assets/IP. |

## O1 — Dual Franchise (27%)

Lonvo launches in H1 2027; an ATTR product launches in P4; both pass the P9/P10 viability test. P10 owner-cash margin is 18.89%.

### Driver and income schedule

| P/end date | HAE starts | HAE rev. | ATTR starts | ATTR rev. | Collab. | Revenue | COGS | R&D | G&A | SBC | D&A | EBIT | Tax | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1/2027-10-29 | 60 | 90.0 | 0 | 0.0 | 30 | 120.0 | 10.8 | 270.0 | 130.0 | 65.0 | 9.0 | (364.8) | 0.0 | (372.3) |
| P2/2028-10-29 | 250 | 382.5 | 0 | 0.0 | 25 | 407.5 | 45.9 | 280.0 | 150.0 | 65.0 | 12.0 | (145.4) | 0.0 | (152.9) |
| P3/2029-10-29 | 450 | 702.3 | 0 | 0.0 | 20 | 722.3 | 84.3 | 290.0 | 170.0 | 65.0 | 15.0 | 98.0 | 3.8 | 86.7 |
| P4/2030-10-29 | 600 | 955.1 | 100 | 90.0 | 15 | 1,060.1 | 125.4 | 286.2 | 243.8 | 53.0 | 21.2 | 330.4 | 13.6 | 309.4 |
| P5/2031-10-29 | 650 | 1,055.4 | 350 | 321.3 | 10 | 1,386.7 | 165.2 | 374.4 | 318.9 | 62.4 | 27.7 | 438.0 | 18.1 | 412.4 |
| P6/2032-10-29 | 600 | 993.7 | 700 | 655.5 | 10 | 1,659.1 | 197.9 | 439.7 | 373.3 | 66.4 | 33.2 | 548.7 | 22.7 | 518.5 |
| P7/2033-10-29 | 550 | 929.1 | 1,000 | 955.1 | 10 | 1,894.2 | 226.1 | 492.5 | 416.7 | 72.0 | 37.9 | 649.0 | 26.9 | 614.6 |
| P8/2034-10-29 | 500 | 861.5 | 1,200 | 1,169.0 | 10 | 2,040.5 | 243.7 | 520.3 | 448.9 | 71.4 | 40.8 | 715.4 | 29.7 | 678.2 |
| P9/2035-10-29 | 450 | 790.9 | 1,250 | 1,242.1 | 10 | 2,043.0 | 244.0 | 510.7 | 449.5 | 65.4 | 40.9 | 732.6 | 150.4 | 574.7 |
| P10/2036-10-29 | 450 | 806.7 | 1,250 | 1,266.9 | 10 | 2,083.6 | 248.8 | 520.9 | 458.4 | 62.5 | 41.7 | 751.3 | 156.2 | 587.6 |

Annual interest is $7.474.

### Owner-cash bridge and operating balance sheet

| P | NI common | +D&A | −capex | −ΔNWC | −other reinv. | Owner cash | NWC | Net PP&E | Development ledger | Owner funding | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | (372.3) | 9.0 | 5.0 | 23.4 | 0.0 | (391.6) | 6.0 | 11.1 | 3,063.0 | 391.6 | 3,105.0 |
| P2 | (152.9) | 12.0 | 8.0 | 14.4 | 0.0 | (163.2) | 20.4 | 7.1 | 3,343.0 | 554.9 | 3,395.4 |
| P3 | 86.7 | 15.0 | 12.0 | 15.7 | 0.0 | 74.0 | 36.1 | 4.1 | 3,633.0 | 554.9 | 3,698.1 |
| P4 | 309.4 | 21.2 | 42.4 | 16.9 | 84.8 | 186.5 | 53.0 | 25.3 | 4,004.0 | 554.9 | 4,107.3 |
| P5 | 412.4 | 27.7 | 55.5 | 16.3 | 110.9 | 257.4 | 69.3 | 53.0 | 4,489.3 | 554.9 | 4,636.7 |
| P6 | 518.5 | 33.2 | 63.0 | 13.6 | 132.7 | 342.3 | 83.0 | 82.9 | 5,061.7 | 554.9 | 5,252.5 |
| P7 | 614.6 | 37.9 | 68.2 | 11.8 | 151.5 | 421.0 | 94.7 | 113.2 | 5,705.7 | 554.9 | 5,938.6 |
| P8 | 678.2 | 40.8 | 69.4 | 7.3 | 163.2 | 479.1 | 102.0 | 141.7 | 6,389.3 | 554.9 | 6,658.1 |
| P9 | 574.7 | 40.9 | 65.4 | 0.1 | 163.4 | 386.6 | 102.1 | 166.2 | 7,063.5 | 554.9 | 7,356.9 |
| P10 | 587.6 | 41.7 | 62.5 | 2.0 | 171.1 | 393.7 | 104.2 | 187.1 | 7,755.5 | 554.9 | 8,071.8 |

The non-GAAP development ledger equals the opening accumulated-deficit magnitude plus forecast cash R&D and identified other reinvestment. It prevents expensed R&D disappearing from the ROIC denominator and does not change owner cash.

### Partition tests

Thresholds: creditor resolution (`CR`) and strategic transfer (`ST`) are tested first. A franchise requires active authorization and direct contribution above zero at P9 and P10. Direct contribution is a judgmental 73% of program revenue after 12% COGS and 15% directly attributable commercial/post-approval activity.

| P | CR | ST | HAE authorization/direct cash | Other authorization/direct cash | O1 Pass |
|---|---:|---:|---:|---:|---:|
| P1 | 0 | 0 | 1 / 65.7 | 0 / 0 | 0 |
| P2 | 0 | 0 | 1 / 279.2 | 0 / 0 | 0 |
| P3 | 0 | 0 | 1 / 512.7 | 0 / 0 | 0 |
| P4 | 0 | 0 | 1 / 697.2 | 1 / 65.7 | 0 |
| P5 | 0 | 0 | 1 / 770.4 | 1 / 234.5 | 0 |
| P6 | 0 | 0 | 1 / 725.4 | 1 / 478.5 | 0 |
| P7 | 0 | 0 | 1 / 678.2 | 1 / 697.2 | 0 |
| P8 | 0 | 0 | 1 / 628.9 | 1 / 853.4 | 0 |
| P9 | 0 | 0 | 1 / 577.3 | 1 / 906.7 | 0 |
| P10 | 0 | 0 | 1 / 588.9 | 1 / 924.9 | 1 |

PV of operations is $3,590.404. Adding excess assets gives equity of $3,989.756, or **$26.0886/share**. TV is $6,561.017; PV of TV is $2,726.089.

## O2 — HAE Franchise (32%)

Lonvo remains viable; no other program passes the P9/P10 test. P10 owner-cash margin is 17.44%.

### Driver and income schedule

| P/end date | HAE starts | HAE rev. | Collab. | Revenue | COGS | R&D | G&A | SBC | D&A | EBIT | Tax | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1/2027-10-29 | 60 | 90.0 | 30 | 120.0 | 10.8 | 270.0 | 130.0 | 65.0 | 9.0 | (364.8) | 0.0 | (372.3) |
| P2/2028-10-29 | 250 | 382.5 | 25 | 407.5 | 45.9 | 280.0 | 150.0 | 65.0 | 12.0 | (145.4) | 0.0 | (152.9) |
| P3/2029-10-29 | 450 | 702.3 | 20 | 722.3 | 84.3 | 290.0 | 170.0 | 65.0 | 15.0 | 98.0 | 3.8 | 86.7 |
| P4/2030-10-29 | 600 | 955.1 | 15 | 970.1 | 114.6 | 281.3 | 252.2 | 48.5 | 19.4 | 254.0 | 10.4 | 236.2 |
| P5/2031-10-29 | 650 | 1,055.4 | 10 | 1,065.4 | 126.6 | 298.3 | 271.7 | 47.9 | 21.3 | 299.5 | 12.3 | 279.8 |
| P6/2032-10-29 | 600 | 993.7 | 10 | 1,003.7 | 119.2 | 271.0 | 250.9 | 40.1 | 20.1 | 302.3 | 12.4 | 282.4 |
| P7/2033-10-29 | 550 | 929.1 | 10 | 939.1 | 111.5 | 244.2 | 230.1 | 35.7 | 18.8 | 298.9 | 12.2 | 279.2 |
| P8/2034-10-29 | 500 | 861.5 | 10 | 871.5 | 103.4 | 222.2 | 209.2 | 30.5 | 17.4 | 288.8 | 11.8 | 269.5 |
| P9/2035-10-29 | 450 | 790.9 | 10 | 800.9 | 94.9 | 200.2 | 192.2 | 25.6 | 16.0 | 271.9 | 11.1 | 253.3 |
| P10/2036-10-29 | 450 | 806.7 | 10 | 816.7 | 96.8 | 204.2 | 196.0 | 24.5 | 16.3 | 278.9 | 57.0 | 214.4 |

### Owner-cash bridge and balance sheet

| P | NI common | +D&A | −capex | −ΔNWC | −other reinv. | Owner cash | NWC | Net PP&E | Development ledger | Owner funding | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | (372.3) | 9.0 | 5.0 | 23.4 | 0.0 | (391.6) | 6.0 | 11.1 | 3,063.0 | 391.6 | 3,105.0 |
| P2 | (152.9) | 12.0 | 8.0 | 14.4 | 0.0 | (163.2) | 20.4 | 7.1 | 3,343.0 | 554.9 | 3,395.4 |
| P3 | 86.7 | 15.0 | 12.0 | 15.7 | 0.0 | 74.0 | 36.1 | 4.1 | 3,633.0 | 554.9 | 3,698.1 |
| P4 | 236.2 | 19.4 | 38.8 | 12.4 | 77.6 | 126.8 | 48.5 | 23.5 | 3,991.9 | 554.9 | 4,088.9 |
| P5 | 279.8 | 21.3 | 42.6 | 4.8 | 85.2 | 168.5 | 53.3 | 44.8 | 4,375.4 | 554.9 | 4,498.5 |
| P6 | 282.4 | 20.1 | 38.1 | (3.1) | 80.3 | 187.2 | 50.2 | 62.8 | 4,726.7 | 554.9 | 4,864.7 |
| P7 | 279.2 | 18.8 | 33.8 | (3.2) | 75.1 | 192.3 | 47.0 | 77.9 | 5,046.0 | 554.9 | 5,195.8 |
| P8 | 269.5 | 17.4 | 29.6 | (3.4) | 69.7 | 191.0 | 43.6 | 90.1 | 5,338.0 | 554.9 | 5,496.6 |
| P9 | 253.3 | 16.0 | 25.6 | (3.5) | 64.1 | 183.2 | 40.0 | 99.7 | 5,602.2 | 554.9 | 5,767.0 |
| P10 | 214.4 | 16.3 | 24.5 | 0.8 | 63.0 | 142.4 | 40.8 | 107.8 | 5,869.5 | 554.9 | 6,043.1 |

### Partition tests

| P | CR | ST | HAE authorization/direct cash | Other authorization/direct cash | O2 Pass |
|---|---:|---:|---:|---:|---:|
| P1 | 0 | 0 | 1 / 65.7 | 0 / 0 | 0 |
| P2 | 0 | 0 | 1 / 279.2 | 0 / 0 | 0 |
| P3 | 0 | 0 | 1 / 512.7 | 0 / 0 | 0 |
| P4 | 0 | 0 | 1 / 697.2 | 0 / 0 | 0 |
| P5 | 0 | 0 | 1 / 770.4 | 0 / 0 | 0 |
| P6 | 0 | 0 | 1 / 725.4 | 0 / 0 | 0 |
| P7 | 0 | 0 | 1 / 678.2 | 0 / 0 | 0 |
| P8 | 0 | 0 | 1 / 628.9 | 0 / 0 | 0 |
| P9 | 0 | 0 | 1 / 577.3 | 0 / 0 | 0 |
| P10 | 0 | 0 | 1 / 588.9 | 0 / 0 | 1 |

PV of operations is $1,196.486; equity is $1,595.837, or **$10.4350/share**. TV is $2,373.480; PV of TV is $986.176.

## O3 — Other Franchise (8%)

Lonvo does not launch, but an ATTR/non-HAE program launches in P4. Absolute expense floors prevent low first-launch-year revenue from creating a spurious margin. P10 owner-cash margin is 17.67%.

### Driver and income schedule

| P/end date | Other starts | Other rev. | Collab. | Revenue | COGS | R&D | G&A | SBC | D&A | EBIT | Tax | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1/2027-10-29 | 0 | 0.0 | 30 | 30.0 | 0.0 | 270.0 | 130.0 | 65.0 | 9.0 | (444.0) | 0.0 | (451.5) |
| P2/2028-10-29 | 0 | 0.0 | 25 | 25.0 | 0.0 | 280.0 | 150.0 | 65.0 | 12.0 | (482.0) | 0.0 | (489.5) |
| P3/2029-10-29 | 0 | 0.0 | 20 | 20.0 | 0.0 | 290.0 | 170.0 | 65.0 | 15.0 | (520.0) | 0.0 | (527.5) |
| P4/2030-10-29 | 100 | 90.0 | 15 | 105.0 | 10.8 | 200.0 | 100.0 | 30.0 | 10.0 | (245.8) | 0.0 | (253.3) |
| P5/2031-10-29 | 350 | 321.3 | 10 | 331.3 | 38.6 | 200.0 | 100.0 | 30.0 | 10.0 | (47.3) | 0.0 | (54.7) |
| P6/2032-10-29 | 700 | 655.5 | 10 | 665.5 | 78.7 | 199.6 | 153.1 | 26.6 | 13.3 | 194.2 | 7.8 | 178.9 |
| P7/2033-10-29 | 1,000 | 955.1 | 10 | 965.1 | 114.6 | 284.7 | 217.1 | 36.7 | 19.3 | 292.7 | 12.0 | 273.2 |
| P8/2034-10-29 | 1,200 | 1,169.0 | 10 | 1,179.0 | 140.3 | 341.9 | 259.4 | 41.3 | 23.6 | 372.6 | 15.3 | 349.8 |
| P9/2035-10-29 | 1,250 | 1,242.1 | 10 | 1,252.1 | 149.1 | 356.8 | 269.2 | 40.1 | 25.0 | 411.9 | 17.0 | 387.4 |
| P10/2036-10-29 | 1,250 | 1,266.9 | 10 | 1,276.9 | 152.0 | 357.5 | 268.2 | 38.3 | 25.5 | 435.4 | 89.9 | 338.0 |

### Owner-cash bridge and balance sheet

| P | NI common | +D&A | −capex | −ΔNWC | −other reinv. | Owner cash | NWC | Net PP&E | Development ledger | Owner funding | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | (451.5) | 9.0 | 5.0 | 18.9 | 0.0 | (466.3) | 1.5 | 11.1 | 3,063.0 | 466.3 | 3,100.5 |
| P2 | (489.5) | 12.0 | 8.0 | (0.3) | 0.0 | (485.2) | 1.3 | 7.1 | 3,343.0 | 951.6 | 3,376.3 |
| P3 | (527.5) | 15.0 | 12.0 | (0.3) | 0.0 | (524.2) | 1.0 | 4.1 | 3,633.0 | 1,475.8 | 3,663.0 |
| P4 | (253.3) | 10.0 | 8.0 | 4.3 | 10.5 | (266.0) | 5.3 | 2.1 | 3,843.5 | 1,741.8 | 3,875.8 |
| P5 | (54.7) | 10.0 | 13.3 | 11.3 | 33.1 | (102.4) | 16.6 | 5.3 | 4,076.6 | 1,844.2 | 4,123.5 |
| P6 | 178.9 | 13.3 | 25.3 | 16.7 | 66.5 | 83.6 | 33.3 | 17.3 | 4,342.8 | 1,844.2 | 4,418.3 |
| P7 | 273.2 | 19.3 | 34.7 | 15.0 | 96.5 | 146.3 | 48.3 | 32.7 | 4,724.0 | 1,844.2 | 4,830.0 |
| P8 | 349.8 | 23.6 | 40.1 | 10.7 | 117.9 | 204.7 | 59.0 | 49.2 | 5,183.8 | 1,844.2 | 5,317.0 |
| P9 | 387.4 | 25.0 | 40.1 | 3.7 | 125.2 | 243.5 | 62.6 | 64.3 | 5,665.9 | 1,844.2 | 5,817.7 |
| P10 | 338.0 | 25.5 | 38.3 | 1.2 | 98.4 | 225.6 | 63.8 | 77.0 | 6,121.8 | 1,844.2 | 6,287.7 |

### Partition tests

| P | CR | ST | HAE authorization/direct cash | Other authorization/direct cash | O3 Pass |
|---|---:|---:|---:|---:|---:|
| P1 | 0 | 0 | 0 / 0 | 0 / 0 | 0 |
| P2 | 0 | 0 | 0 / 0 | 0 / 0 | 0 |
| P3 | 0 | 0 | 0 / 0 | 0 / 0 | 0 |
| P4 | 0 | 0 | 0 / 0 | 1 / 65.7 | 0 |
| P5 | 0 | 0 | 0 / 0 | 1 / 234.5 | 0 |
| P6 | 0 | 0 | 0 / 0 | 1 / 478.5 | 0 |
| P7 | 0 | 0 | 0 / 0 | 1 / 697.2 | 0 |
| P8 | 0 | 0 | 0 / 0 | 1 / 853.4 | 0 |
| P9 | 0 | 0 | 0 / 0 | 1 / 906.7 | 0 |
| P10 | 0 | 0 | 0 / 0 | 1 / 924.9 | 1 |

PV of operations is $506.330; equity is $905.681, or **$5.9222/share**. TV is $3,760.522; PV of TV is $1,562.489. Large pre-launch negative flows explain why O3 is worth less than O2 despite higher terminal revenue.

## O4 — Strategic Transfer (12%)

Lonvo launches; a clean stock change of control closes at P2. Enterprise value is $2,000 less 5% transaction costs, with a $500 regulatory CVR in P4. These are judgments anchored to completed transactions, not evidence of a pending Intellia deal.

| P/end date | Revenue | EBIT | NI common | Operating owner cash | Transfer/CVR | Total owner receipt | NWC | Net PP&E | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1/2027-10-29 | 120.0 | (364.8) | (372.3) | (391.6) | 0 | (391.6) | 6.0 | 11.1 | 3,105.0 |
| P2/2028-10-29 | 407.5 | (145.4) | (152.9) | (163.2) | 1,900.0 | 1,736.8 | 20.4 | 7.1 | 3,395.4 |
| P3/2029-10-29 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| P4/2030-10-29 | 0 | 0 | 0 | 0 | 500.0 | 500.0 | 0 | 0 | 0 |
| P5–P10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

CR is zero throughout. ST is zero at P1 and one from P2 onward; O4 Pass is correspondingly zero, then one. Product tests are not reached after the ordered transfer test. The forecast therefore does not overlap O1/O2 even though lonvo operated before closing.

PV of receipts is $1,450.136. Equity is $1,849.487, or **$12.0936/share**. No terminal value is assigned.

## O5 — Subscale Survival (12%)

No product is viable, no clean transfer or creditor event occurs, and owners continuously fund contraction. Revenue is residual collaboration/milestone income. No terminal value is assigned.

| P/end date | Revenue | R&D | G&A | SBC | D&A | EBIT | NI common | Capex | ΔNWC | Owner cash | Owner funding | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1/2027-10-29 | 30 | 270 | 130 | 65 | 9 | (444) | (451.5) | 5 | 18.9 | (466.3) | 466.3 | 3,100.5 |
| P2/2028-10-29 | 25 | 220 | 110 | 50 | 8 | (363) | (370.5) | 4 | (0.3) | (366.2) | 832.6 | 3,316.3 |
| P3/2029-10-29 | 20 | 180 | 90 | 40 | 7 | (297) | (304.5) | 3 | (0.3) | (300.2) | 1,132.8 | 3,492.0 |
| P4/2030-10-29 | 15 | 140 | 75 | 30 | 6 | (236) | (243.5) | 2 | (0.3) | (239.2) | 1,372.0 | 3,628.7 |
| P5/2031-10-29 | 10 | 110 | 65 | 25 | 5 | (195) | (202.5) | 2 | (0.3) | (199.2) | 1,571.2 | 3,738.5 |
| P6/2032-10-29 | 10 | 90 | 60 | 20 | 4 | (164) | (171.5) | 1 | 0.0 | (168.5) | 1,739.7 | 3,828.5 |
| P7/2033-10-29 | 8 | 75 | 55 | 15 | 4 | (141) | (148.5) | 1 | (0.1) | (145.4) | 1,885.1 | 3,903.4 |
| P8/2034-10-29 | 8 | 65 | 50 | 12 | 3 | (122) | (129.5) | 1 | 0.0 | (127.5) | 2,012.6 | 3,968.4 |
| P9/2035-10-29 | 5 | 55 | 45 | 10 | 3 | (108) | (115.5) | 1 | (0.2) | (113.3) | 2,125.9 | 4,023.2 |
| P10/2036-10-29 | 5 | 50 | 40 | 8 | 2 | (95) | (102.5) | 1 | 0.0 | (101.5) | 2,227.4 | 4,073.2 |

Partition variables are CR=0, ST=0, HAE authorization/contribution=0/0 and other authorization/contribution=0/0 throughout. O5 Pass is zero through P9 and one at P10 as the ordered residual. The path remains solvent only through the policy’s owner-funding convention.

Operating PV is negative $1,596.610. After excess assets, unfloored equity is negative $1,197.259, or negative $7.8288/share. The floor binds: **$0/share**.

## O6 — Creditor Resolution (9%)

No product launches; burn and the secured covenant structure lead to creditor resolution at P2. Common recovery is zero as a judgment.

| P/end date | Revenue | R&D | G&A | SBC | D&A | EBIT | NI common | Capex | ΔNWC | Pre-event owner cash | Common recovery |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1/2027-10-29 | 30 | 270 | 130 | 65 | 9 | (444) | (451.5) | 5 | 18.9 | (466.3) | 0 |
| P2/2028-10-29 | 15 | 150 | 90 | 30 | 6 | (261) | (268.5) | 2 | (0.8) | (263.7) | 0 |
| P3–P10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

CR is zero at P1 and one from P2; O6 Pass follows the same path. The ordered creditor test stops later product/transfer tests. Cumulative owner-funded shortfall before resolution is $730.074.

PV of pre-event owner cash is negative $648.378. After excess assets, unfloored equity is negative $249.027, or negative $1.6284/share. The floor binds: **$0/share**.

## Terminal economics and sensitivities

| Outcome | P10 revenue | P10 growth | EBIT margin | Owner-cash margin | D&A | Capex | NWC | Other reinv. | Net reinvestment | Reinvestment rate | Implied return | Ledger ROIC | TV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2,083.620 | 1.990% | 36.058% | 18.893% | 41.672 | 62.509 | 104.181 | 171.095 | 193.964 | 32.679739% | 9.18% | 7.353% | 6,561.017 |
| O2 | 816.687 | 1.975% | 34.147% | 17.437% | 16.334 | 24.501 | 40.834 | 63.039 | 71.997 | 32.679739% | 9.18% | 3.646% | 2,373.480 |
| O3 | 1,276.933 | 1.984% | 34.094% | 17.670% | 25.539 | 38.308 | 63.847 | 98.385 | 112.396 | 32.679739% | 9.18% | 5.470% | 3,760.522 |

`Net reinvestment = capex − D&A + ΔNWC + other reinvestment`.

All terminal new-capital returns equal r; all ledger ROICs are below r. Historical operating and owner returns were negative, so Intellia has no positive historical ROIC benchmark. Patent/regulatory advantages are outcome-dependent and their excess-return support ends by P10.

The pre-fade sensitivity holds the P7 owner-cash margin for P8–P10 and terminal cash while preserving revenue and r.

| Outcome | 8.18% | 9.18% central | 10.18% | P7 ratios held |
|---|---:|---:|---:|---:|
| O1 | 32.1295 | 26.0886 | 21.7622 | 29.5391 |
| O2 | 12.6665 | 10.4350 | 8.8276 | 11.5271 |
| O3 | 9.0790 | 5.9222 | 3.7343 | 4.1381 |
| O4 | 12.3351 | 12.0936 | 11.8603 | N/A |
| O5 | 0 | 0 | 0 | N/A |
| O6 | 0 | 0 | 0 | N/A |

## Pairwise and coverage check

No representative forecast satisfies another outcome’s ordered tests. O4 has an operating lonvo path before P2, but the earlier transfer test absorbs it. O6 is absorbed by the creditor test. At P10, O1 has two viable franchises, O2 only HAE, O3 only other, and O5 neither. Together with O4/O6, every future is assigned once.

## Source register

Sources were retrieved 2026-10-29, 18:55–20:40 CDT.

- **Intellia 2025 Form 10-K**, filed 2026-02-26. [SEC filing](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm). Locators: cover; Item 1, pp. 7–10; Item 7; financial statements pp. F-2–F-6; Notes 9–14.
- **Intellia Q2 2026 Form 10-Q**, filed 2026-08-06. [SEC filing](https://www.sec.gov/Archives/edgar/data/1652130/000119312526337952/ntla-20260630.htm). Locators: pp. 3–6; Notes 3, 8, 9 and 10; MD&A pp. 21–28.
- **Intellia Q2 2026 results**, Exhibit 99.1. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/1652130/000119312526336772/ntla-ex99_1.htm). Locators: pp. 1–4, launch readiness, H1-2027 target, runway and expenses.
- **Intellia HAELO results Form 8-K.** [SEC filing](https://www.sec.gov/Archives/edgar/data/1652130/000119312526179401/d138980d8k.htm). Locators: Item 7.01 and results table.
- **Intellia BLA acceptance announcement**, 2026-09-08. [Company announcement](https://ir.intelliatx.com/node/12886). Locators: Priority Review, 2027-03-10 PDUFA and advisory-committee status.
- **Intellia debt facility Form 8-K**, 2026-09-04. [SEC filing](https://www.sec.gov/Archives/edgar/data/1652130/000119312526383645/d110798d8k.htm). Locator: Item 1.01.
- **NIH ClinicalTrials.gov, MAGNITUDE, NCT06128629.** [Study record](https://clinicaltrials.gov/study/NCT06128629). Locators: enrollment, arms, outcomes and dates.
- **Pricing comparators:** CMS [October 2026 Part B payment-limit file](https://www.cms.gov/files/zip/october-2026-medicare-part-b-payment-limit-files-final.zip), row J0593; FDA [Takhzyro label](https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/761090s020lbl.pdf), §2; Vertex [CASGEVY launch exhibit](https://investors.vrtx.com/static-files/f05de03d-1710-4474-a0a5-e9c473db5e81), pricing paragraph.
- **Transaction anchors:** Lilly [Verve acquisition](https://investor.lilly.com/news-releases/news-release-details/lilly-acquire-verve-therapeutics-advance-one-time-treatments); AstraZeneca [Amolyt acquisition](https://www.astrazeneca.com/media-centre/press-releases/2024/acquisition-of-amolyt-pharma-completed.html); Novartis [Regulus acquisition](https://www.novartis.com/news/media-releases/novartis-completes-acquisition-regulus-therapeutics).
- **Congressional Budget Office, “The Budget and Economic Outlook: 2026 to 2036.”** [Report](https://www.cbo.gov/publication/62105). Locators: Economic Outlook, Fig. 2-8 and Appendix D.
- **Federal Reserve Bank of New York, SOFR Averages and Index.** [Data](https://www.newyorkfed.org/markets/reference-rates/sofr-averages-and-index). Locator: 2026-10-09 30-day average.
- **Hurdle inputs:** Treasury [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value=2026), 2026-10-29; Damodaran [Implied ERP data](https://pages.stern.nyu.edu/~adamodar/pc/implpr.html), 2026-10-01.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Dual Franchise | 27% | $26.0886 |
| O2 | HAE Franchise | 32% | $10.4350 |
| O3 | Other Franchise | 8% | $5.9222 |
| O4 | Strategic Transfer | 12% | $12.0936 |
| O5 | Subscale Survival | 12% | $0.0000 |
| O6 | Creditor Resolution | 9% | $0.0000 |
| **Total/scenario value** |  | **100%** | **$12.3081** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| First representative DCF; no probability-changing evidence | O1 | 27% → 27% | Not set → $26.0886 |
| First representative DCF; no probability-changing evidence | O2 | 32% → 32% | Not set → $10.4350 |
| First representative DCF; explicit launch-cost floors retained | O3 | 8% → 8% | Not set → $5.9222 |
| First event-receipt valuation; consideration is a judgment, not a pending deal | O4 | 12% → 12% | Not set → $12.0936 |
| Negative unfloored value; common-equity floor binds | O5 | 12% → 12% | Not set → $0.0000 |
| Zero common recovery judgment; common-equity floor binds | O6 | 9% → 9% | Not set → $0.0000 |