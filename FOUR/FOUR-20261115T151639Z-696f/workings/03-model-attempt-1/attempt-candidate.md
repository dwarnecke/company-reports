Constants — `r = 9.56% = 5.15%` U.S. Treasury nominal 10-year par yield observed November 13, 2026 + `4.41%` Damodaran implied U.S. ERP observed November 1, 2026, trailing 12 months with adjusted payout; valuation date November 15, 2026; diluted common shares `77.841368 million`; excess assets `$742 million`; `L = $5,539m debt / $6,548m operating invested capital = 84.5907147%`; schedules are USD millions except volume in USD billions, yields in basis points and per-share values.

# Shift4 Payments — Model stage

All sources were retrieved November 15, 2026, between 09:55 and 10:05 CST. `[S]` is a sourced fact, `[D]` a derived figure and `[J]` a judgment. All calculations reproduce in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261115T151639Z-696f/workings/03-model-dcf.ps1), SHA-256 `0904BDBA3F336B513B26B136470E3E4FBDEFCB15196A8C1E43CF55A398399A40`. The script verifies decimal arithmetic with `1.10 × 1.10 = 1.21`, uses repeated decimal multiplication for discount factors and reproduces the probability sum as exactly `1.00`.

The Treasury input is from the [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 13 row, 10-year column. The ERP is from [Aswath Damodaran, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 update. `[S]`

## Result and model-stage conflict with Weigh sizing

The probability-weighted scenario value is **$85.05 per share**. With net borrowing set to zero in every operating outcome, it is **$61.47**. This is a scenario-weighted valuation, not an empirical expectation, market-price comparison or reverse DCF.

The detailed financing rule changes the provisional owner-cash sizing used in Weigh. The Weigh stage assumed outcome-specific debt repayment. The Model policy instead requires the latest balance-sheet debt share, `L`, unless lender evidence supports another share. No filing supplies outcome-specific lender shares, so O1–O4 use `84.5907%` of net investment. Early acquired-intangible amortization produces debt repayment, but later positive net investment produces borrowing.

| Outcome | Weigh policy owner cash, Y5 / Y10 | Model policy owner cash, Y5 / Y10 | Model net borrowing, Y5 / Y10 | Disposition |
|---|---:|---:|---:|---|
| O1 Integrated Flywheel | 548 / 934 | **745.7 / 1,260.6** | **111.1 / 315.5** | Outcome and 23% probability retained; financing path replaced by required `L` calculation |
| O2 Federated Durability | 400 / 540 | **456.6 / 696.5** | **82.4 / 277.7** | Outcome and 44% probability retained |
| O3 TFS Reset | 240 / 324 | **164.7 / 416.0** | **44.1 / 252.8** | Outcome and 10% probability retained |
| O4 Core Erosion | 124 / 192 | **16.8 / 223.0** | **27.4 / 200.6** | Outcome and 20% probability retained |
| O5 Capital Restructuring | Current common materially impaired | **$0 recovery** | None | Outcome and 3% probability retained |

The change is a reproduced policy calculation, not new evidence about outcome probabilities.

## Common starting point and capital structure

TTM GRLNF is `$2,431m`: payments GRLNF `$1,489m`, TFS `$483m` and subscription/other `$459m`. TTM payment volume is `$237bn`; therefore the payment spread is `62.8270 bps`. Network fees are `$2,493m`, or `105.1899 bps` of volume. Gross revenue is `$4,924m`. `[D]`

These amounts derive from FY2025 plus 9M2026 less 9M2025. The latest filing reports Q3 volume of `$61bn`, GRLNF of `$648m`, gross revenue of `$1,319m`, and nine-month GRLNF of `$1,821m`. [Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), KPI and non-GAAP reconciliation, pp. 31–32; [Q3 shareholder letter](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm), slides 17–19. `[S/D]`

### Opening operating balance sheet and `L`

| Component | September 30, 2026 amount | Classification |
|---|---:|---|
| Minimum operating cash | 500 | `[J]`, research-stage minimum |
| Operating NWC: AR + prepaid − AP − accrued | `740 + 127 − 648 − 270 = (51)` | `[D]` |
| Net productive/reinvestment assets | `265 + 42 + 55 + 2,764 + 109 = 3,235` | `[D]` |
| Goodwill | 2,739 | `[S]` |
| Other net operating assets | `(720−710) + (589−458) + (78−37) − (16+41) = 125` | `[D]` |
| **Operating invested capital** | **6,548** | `[D]` |
| Principal debt | 5,539 | `[S]` |
| **Debt share `L`** | **84.5907147%** | `[D]` |

Balance-sheet inputs are from [Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), balance sheet, p. 4. Settlement assets and liabilities are netted because the filing says settlement cash is normally paid to merchants within days. `[S/D]`

The debt instruments were `$633m` of 2027 converts at 0.90%, `$1,990m` Term Loan B at 6.35%, `$1,650m` senior notes at 6.90% effective and `$1,266m` euro notes at 5.55% effective. The company reported covenant compliance and `$4,821m` due after 2030. [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), Note 5, pp. 12–13. `[S]`

The model uses 5.8% interest in period 1, 6.0% through period 5 and 6.25% thereafter. This approximates refinancing the low-coupon 2027 converts and 2032–2033 instruments at the current term-loan/note economics. Because `$742m` excess cash is separately added to common value, it cannot also repay the 2027 notes; the model therefore refinances them. This differs from management’s plan to use earmarked cash but prevents double-counting that cash. `[J]`

### Common equity claims

| Item | Amount | Treatment |
|---|---:|---|
| Excess cash | +742 | Added to every outcome |
| Preferred claim | `(1,025.3296)` | 10.253296m shares × $100 liquidation preference |
| TRA liability | `(227)` | Separate financing claim |
| Cash contingent liabilities | `(15)` | Filing fair value; maximum was $48m |
| Net separately valued adjustment | **(525.3296)** | `[D]` |

The preferred receives 6% cumulative dividends and mandatorily converts May 1, 2028. Because the policy fixes the research-stage diluted common count at `77.841368m`, the preferred is represented as a separate claim rather than additional common shares; `$61m` and `$29m` of preferred dividends are also charged in periods 1 and 2. [Series A prospectus](https://www.sec.gov/Archives/edgar/data/1794669/000119312525111674/d914743d424b5.htm), “Dividends” and “Mandatory Conversion”; [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), liquidity obligations. `[S/D/J]`

The share count is `74.943944m` Class A shares outstanding October 31 plus `2.897424m` unvested RSUs/PRSUs at September 30. [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), cover page and Note 13. It is held constant, with no buyback accretion. `[S/D]`

## Assumption register

| Assumption | Definition and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Economic revenue | Payments GRLNF = volume × spread ÷ 10; TFS and subscription added directly; gross revenue adds network fees at 105.1899 bps | O1–O4 | `[D]` from TTM filing inputs. Network yield is held constant because it is principally pass-through; mix changes remain uncertain |
| Period-1 management framework | FY2026 GRLNF midpoint `$2,455m`; illustrative 2027 midpoint `$2,614.575m = 2,455 × 1.065` | All | FY2026 guide `$2.45–2.46bn`; management called mid- to high-single-digit 2027 organic growth a framework, not formal guidance. [Q3 shareholder letter](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm), slide 12; [Q3 call transcript](https://stockanalysis.com/stocks/four/transcripts/726138-q3-2026/), prepared remarks and Q&A lines 181–199 |
| Normalized EBITDA | Includes SBC and recurring integration expense; excludes genuinely nonrecurring revaluation, extinguishment and disposal items | O1–O4 | TTM GAAP EBITDA was `$934m`, 38.42% of GRLNF; Q3 GAAP/adjusted margins were 40.3%/47.8%. Filing warns excluded costs may recur. [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), pp. 32–33 |
| SBC | Included in expense, never added back; ratios fade from 3.6%–4.0% in P1 to 2.6%–3.3% in P10 | O1–O4 | TTM SBC `$91m`, 3.74% of GRLNF; Q3 filing recognized `$66m` in nine months. `[S/D/J]` |
| D&A | P1 19.2%, 19.7%, 22.8%, 21.2% of GRLNF for O1–O4; fades to 7.5%–9.5% by P10 | O1–O4 | Filing estimates amortization of `$336m`, `$292m`, `$247m`, and `$197m` in 2027–2030, before equipment/PPE depreciation. [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), Note 12, p. 17 |
| Capex | 11.0%–13.0% of GRLNF across the forecast | O1–O4 | Historical capex was 5.19%–5.60% of gross revenue in 2023–2025 and approximately 11%–14.5% of GRLNF. Capex includes leased equipment, capitalized software and PP&E. [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466924000007/four-20231231.htm), cash flows; [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), cash flows |
| Working capital | 3.0% of change in gross revenue; 3.5% in O3 | O1–O4 | TTM operating WC investment was `$28m`; management said Q3 benefited from about `$20m` of Q4 timing. High TFS refund balances make this volatile. [Q3 call transcript](https://stockanalysis.com/stocks/four/transcripts/726138-q3-2026/), lines 163–180 |
| Other reinvestment | Capitalized CAC, residual buyouts and sponsor deposits; P1 3.7%–4.0% of GRLNF, terminal 3.0%–5.0% | O1–O4 | TTM amounts were `$76m + $11m + $2m = $89m`, 3.66% of GRLNF. `[D/J]` |
| Tax | 26% initially, fading to 25%; no tax benefit recorded on forecast losses | O1–O4 | Company guidance assumes 26%. [Q3 shareholder letter](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm), slide 12 footnote. Real foreign mix and NOL usage remain uncertain |
| NCI | 2% of positive consolidated NI | O1–O4 | 9M2026 NCI was `$1m` on `$76m` consolidated NI; Q3 was `$2m` on `$40m`. [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), income statement, p. 5. `[S/J]` |
| Financing | Net borrowing = `84.5907147% × net investment` | O1–O4 | Required use of latest debt/invested-capital share; no filing supplies outcome-specific lender shares |
| Terminal growth | O1/O2 4.0%; O3 3.5%; O4 3.0% | O1–O4 | September 2026 FOMC medians were 2.0% longer-run real GDP growth and 2.0% PCE inflation. [Federal Reserve, September 2026 SEP](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), Table 1. O3/O4 are below the 4% nominal benchmark because their mechanisms permanently impair part of the franchise |
| Acquisitions | No acquisition cash flow or separate contribution | All | Paramount was pending: `$143m` initial cash plus up to `$174m` contingent. No audited standalone cash flow was supplied. [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), MD&A “Pending Acquisition,” p. 24 |
| Post-balance-sheet cash | September 30 balances used as November 15 proxy; period 1 includes only post-November 15 receipts | All | No later balance sheet exists. Unreported October 1–November 15 cash generation, repurchases and WC movements are assumed to net to zero, preserving research’s `$742m` excess asset. `[J]` |
| O5 recovery | Current common recovery zero after restructuring | O5 | Debt, preferred and TRA claims are senior to common; the zero is a judgment, not a sourced bankruptcy recovery |

## Period 1: timing and management comparisons

Period 1 ends November 15, 2027. The FY2026 midpoint implies Q4 GRLNF of `$634m = 2,455 − 1,821`; 46 of 92 Q4 days remain after the valuation date, contributing `$317m`. The balance comprises Q1–Q3 2027 and the first 46 days of Q4 2027, using 2026 quarterly seasonality.

| Outcome | Rest of Q4 2026 | Q1 2027 | Q2 2027 | Q3 2027 | First 46 days Q4 2027 | Period-1 GRLNF |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 317.0 | 615.6 | 699.7 | 726.7 | 355.5 | **2,714.5** |
| O2 | 317.0 | 590.9 | 671.6 | 697.4 | 341.2 | **2,618.0** |
| O3 | 317.0 | 480.4 | 546.1 | 567.1 | 277.4 | **2,188.0** |
| O4 | 317.0 | 524.0 | 595.6 | 618.5 | 302.6 | **2,357.8** |
| O5 | 317.0 | 386.8 | 439.6 | 456.5 | 223.3 | **1,823.3** |

### O1 period 1

| Metric | Outcome model | Company guidance | Q3 annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Gross revenue / GRLNF | 5,554.6 / **2,714.5** | Gross not guided / 2,450–2,460 | 5,276 / 2,592 | 2027 organic framework midpoint 2,614.6; `$70m` 2027 Global Blue EBITDA-synergy target |
| Normalized EBITDA margin | **40.5%** | 45%–46% adjusted | 40.3% GAAP / 47.8% adjusted | Medium-term path to low-50s adjusted margin, not a P1 target |
| Capex | **301.3** | None | 252 | None |
| D&A | **521.2** | None | 516 | Filed 2027 amortization 336 before depreciation |
| Tax | **66.8; 26% of PBT** | 26% assumption | 26 expense / 66 PBT = 39.4% | 26% |

### O2 period 1

| Metric | Outcome model | Company guidance | Q3 annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Gross revenue / GRLNF | 5,352.9 / **2,618.0** | Gross not guided / 2,450–2,460 | 5,276 / 2,592 | 2,614.6 illustrative framework |
| Normalized EBITDA margin | **39.0%** | 45%–46% adjusted | 40.3% GAAP / 47.8% adjusted | Low-50s adjusted only over medium term |
| Capex | **285.4** | None | 252 | None |
| D&A | **515.7** | None | 516 | 336 filed amortization before depreciation |
| Tax | **47.8; 26%** | 26% | 39.4% Q3 | 26% |

### O3 period 1

| Metric | Outcome model | Company guidance | Q3 annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Gross revenue / GRLNF | 4,712.6 / **2,188.0** | Gross not guided / 2,450–2,460 | 5,276 / 2,592 | 2,614.6 framework; not achieved under TFS reset |
| Normalized EBITDA margin | **30.0%** | 45%–46% adjusted | 40.3% GAAP / 47.8% adjusted | Synergy target fails |
| Capex | **245.1** | None | 252 | None |
| D&A | **498.9** | None | 516 | Filed amortization remains despite revenue reset |
| Tax | **0** because PBT is negative | 26% | 39.4% Q3 | No modeled loss benefit |

### O4 period 1

| Metric | Outcome model | Company guidance | Q3 annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Gross revenue / GRLNF | 4,934.9 / **2,357.8** | Gross not guided / 2,450–2,460 | 5,276 / 2,592 | 2027 framework not achieved |
| Normalized EBITDA margin | **25.0%** | 45%–46% adjusted | 40.3% GAAP / 47.8% adjusted | Low-50s target rejected in this mechanism |
| Capex | **259.4** | None | 252 | None |
| D&A | **499.8** | None | 516 | Acquired amortization persists |
| Tax | **0** because PBT is negative | 26% | 39.4% Q3 | No modeled loss benefit |

### O5 period 1

| Metric | Outcome model | Company guidance | Q3 annualized run rate | Management target or signed contract |
|---|---:|---:|---:|---|
| Gross revenue / GRLNF | 3,693.0 / **1,823.3** | Gross not guided / 2,450–2,460 | 5,276 / 2,592 | All operating targets fail |
| Normalized EBITDA margin | **12.0%** | 45%–46% adjusted | 40.3% GAAP / 47.8% adjusted | Not applicable |
| Capex | **182.3** | None | 252 | Emergency curtailment |
| D&A | **401.1** | None | 516 | Lower asset additions but substantial legacy amortization |
| Tax | **0** | 26% | 39.4% Q3 | No modeled loss benefit |

O1 is 10.57% above the FY2026 midpoint and O2 is 6.64% above it because period 1 extends almost eleven months into 2027. O1 is only 3.82% above the illustrative 2027 framework and represents the retained cross-sell outcome; O2 is 0.13% above it.

O1/O2 capex is 19.6%/13.2% above the Q3 annualized rate, reflecting hardware and software investment accompanying higher volume; both remain within the historical 11%–14.5% of GRLNF range.

O3 is 15.59% below the Q3 run rate and 16.32% below the 2027 framework because its mechanism removes roughly half of current TFS revenue and associated contribution. O4 revenue is within 10% but margin is materially below the run rate because merchant incentives, support and CAC do not fall with pricing. O5 is roughly 30% below the run rate/framework; its capex and D&A are also more than 10% below run rate because the restructuring mechanism curtails investment and asset additions. O3–O5 record no tax benefit because pre-tax income is negative.

Paramount is shown as a signed outside topic but excluded from every period-1 figure: neither the pending purchase price nor an unsupported contribution is counted.

# O1 — Integrated Flywheel

Central drivers are continued volume expansion, stable-to-rising payment spreads, realized Shift4 One/Global Blue cross-sell and gradual normalized-margin expansion. Period-10 GRLNF is `$5,453.3m`; value is **$168.18 per share**, or **$136.66** with net borrowing set to zero.

### Revenue schedule

| P / end date | Volume | Spread bps | Payments GRLNF | TFS | Subscription | Total GRLNF | Gross revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 270.0 | 63.5 | 1,714.5 | 530.0 | 470.0 | 2,714.5 | 5,554.6 |
| 2 / 2028-11-15 | 299.7 | 63.7 | 1,909.1 | 593.6 | 517.0 | 3,019.7 | 6,172.2 |
| 3 / 2029-11-15 | 329.7 | 63.9 | 2,106.6 | 653.0 | 563.5 | 3,323.1 | 6,790.9 |
| 4 / 2030-11-15 | 359.3 | 64.1 | 2,303.4 | 711.7 | 608.6 | 3,623.7 | 7,403.6 |
| 5 / 2031-11-15 | 388.1 | 64.3 | 2,495.4 | 768.7 | 651.2 | 3,915.3 | 7,997.6 |
| 6 / 2032-11-15 | 419.1 | 64.4 | 2,699.2 | 830.2 | 700.1 | 4,229.4 | 8,638.3 |
| 7 / 2033-11-15 | 450.6 | 64.4 | 2,901.7 | 892.4 | 749.1 | 4,543.1 | 9,282.7 |
| 8 / 2034-11-15 | 482.1 | 64.3 | 3,100.0 | 954.9 | 797.7 | 4,852.6 | 9,923.9 |
| 9 / 2035-11-15 | 513.4 | 64.2 | 3,296.3 | 1,017.0 | 845.6 | 5,158.9 | 10,559.8 |
| 10 / 2036-11-15 | 544.3 | 64.0 | 3,483.2 | 1,078.0 | 892.1 | 5,453.3 | 11,178.3 |

### Income and owner-cash schedule

Common NI is after tax, 2% NCI on positive consolidated NI, and preferred dividends of `$61m/$29m` in P1/P2.

| P | EBITDA | D&A | EBIT | Interest | Tax | Common NI | Capex | WC investment | Other reinvestment | Net borrowing | Pre-financing OCF | Policy OCF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,099.4 | 521.2 | 578.2 | 321.3 | 66.8 | 125.3 | 301.3 | 18.9 | 100.4 | (85.0) | 225.8 | **140.8** |
| 2 | 1,268.3 | 513.3 | 754.9 | 327.2 | 111.2 | 281.2 | 332.2 | 18.5 | 108.7 | (45.6) | 335.1 | **289.5** |
| 3 | 1,445.5 | 491.8 | 953.7 | 324.5 | 160.5 | 459.4 | 362.2 | 18.6 | 116.3 | 4.5 | 454.1 | **458.6** |
| 4 | 1,630.7 | 463.8 | 1,166.8 | 324.8 | 210.5 | 618.9 | 391.4 | 18.4 | 123.2 | 58.5 | 549.8 | **608.3** |
| 5 | 1,808.9 | 438.5 | 1,370.3 | 328.3 | 260.5 | 765.9 | 422.9 | 17.8 | 129.2 | 111.1 | 634.6 | **745.7** |
| 6 | 1,979.4 | 422.9 | 1,556.4 | 340.5 | 304.0 | 893.7 | 456.8 | 19.2 | 135.3 | 159.4 | 705.3 | **864.7** |
| 7 | 2,144.4 | 413.4 | 1,730.9 | 358.9 | 343.0 | 1,008.5 | 495.2 | 19.3 | 140.8 | 204.7 | 766.5 | **971.2** |
| 8 | 2,305.0 | 407.6 | 1,897.4 | 371.7 | 381.4 | 1,121.4 | 528.9 | 19.2 | 145.6 | 242.0 | 835.3 | **1,077.3** |
| 9 | 2,460.8 | 407.6 | 2,053.2 | 386.8 | 416.6 | 1,224.9 | 567.5 | 19.1 | 154.8 | 282.3 | 891.1 | **1,173.4** |
| 10 | 2,606.7 | 409.0 | 2,197.7 | 404.4 | 448.3 | 1,318.0 | 599.9 | 18.6 | 163.6 | 315.5 | 945.0 | **1,260.6** |

### Operating balance sheet

| P | Operating cash | NWC | Productive/reinvestment assets | Goodwill | Other net operating assets | Invested capital | Debt | Equity/other funding |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 500 | (32.1) | 3,115.6 | 2,739 | 125 | 6,447.5 | 5,454.0 | 993.5 |
| 2 | 500 | (13.6) | 3,043.1 | 2,739 | 125 | 6,393.5 | 5,408.3 | 985.2 |
| 3 | 500 | 5.0 | 3,029.8 | 2,739 | 125 | 6,398.8 | 5,412.8 | 986.0 |
| 4 | 500 | 23.4 | 3,080.5 | 2,739 | 125 | 6,467.9 | 5,471.3 | 996.7 |
| 5 | 500 | 41.2 | 3,194.1 | 2,739 | 125 | 6,599.3 | 5,582.4 | 1,016.9 |
| 6 | 500 | 60.4 | 3,363.2 | 2,739 | 125 | 6,787.7 | 5,741.7 | 1,045.9 |
| 7 | 500 | 79.8 | 3,585.9 | 2,739 | 125 | 7,029.6 | 5,946.4 | 1,083.2 |
| 8 | 500 | 99.0 | 3,852.8 | 2,739 | 125 | 7,315.8 | 6,188.4 | 1,127.3 |
| 9 | 500 | 118.1 | 4,167.5 | 2,739 | 125 | 7,649.5 | 6,470.8 | 1,178.7 |
| 10 | 500 | 136.6 | 4,521.9 | 2,739 | 125 | 8,022.5 | 6,786.3 | 1,236.2 |

# O2 — Federated Durability

Core payments, TFS and acquired businesses remain durable, but cross-sell stays below the integrated outcome. Period-10 GRLNF is `$4,136.0m`; value is **$92.34 per share**, or **$64.57** with net borrowing set to zero.

### Revenue schedule

| P / end date | Volume | Spread bps | Payments GRLNF | TFS | Subscription | Total GRLNF | Gross revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 260.0 | 63.0 | 1,638.0 | 510.0 | 470.0 | 2,618.0 | 5,352.9 |
| 2 / 2028-11-15 | 279.5 | 63.0 | 1,760.9 | 540.6 | 493.5 | 2,795.0 | 5,735.0 |
| 3 / 2029-11-15 | 299.1 | 63.0 | 1,884.1 | 570.3 | 518.2 | 2,972.6 | 6,118.5 |
| 4 / 2030-11-15 | 318.5 | 63.0 | 2,006.6 | 598.8 | 541.5 | 3,146.9 | 6,497.3 |
| 5 / 2031-11-15 | 337.6 | 63.0 | 2,127.0 | 625.8 | 565.9 | 3,318.6 | 6,870.0 |
| 6 / 2032-11-15 | 355.2 | 62.9 | 2,234.0 | 657.1 | 594.2 | 3,485.3 | 7,221.3 |
| 7 / 2033-11-15 | 372.9 | 62.8 | 2,342.0 | 688.6 | 622.7 | 3,653.3 | 7,576.1 |
| 8 / 2034-11-15 | 390.5 | 62.7 | 2,448.2 | 719.6 | 650.7 | 3,818.5 | 7,925.7 |
| 9 / 2035-11-15 | 407.6 | 62.6 | 2,551.8 | 750.6 | 678.7 | 3,981.0 | 8,269.0 |
| 10 / 2036-11-15 | 423.9 | 62.5 | 2,649.6 | 780.6 | 705.8 | 4,136.0 | 8,595.5 |

### Income and owner-cash schedule

| P | EBITDA | D&A | EBIT | Interest | Tax | Common NI | Capex | WC investment | Other reinvestment | Net borrowing | Pre-financing OCF | Policy OCF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,021.0 | 515.7 | 505.3 | 321.3 | 47.8 | 72.4 | 285.4 | 12.9 | 96.9 | (102.1) | 193.1 | **91.0** |
| 2 | 1,112.4 | 491.9 | 620.5 | 326.2 | 76.5 | 184.4 | 307.4 | 11.5 | 103.4 | (58.9) | 254.0 | **195.1** |
| 3 | 1,203.9 | 466.7 | 737.2 | 322.7 | 105.7 | 302.6 | 330.0 | 11.5 | 110.0 | (12.9) | 317.9 | **305.0** |
| 4 | 1,293.4 | 440.6 | 852.8 | 321.9 | 132.7 | 390.2 | 352.5 | 11.4 | 119.6 | 36.2 | 347.4 | **383.6** |
| 5 | 1,380.5 | 414.8 | 965.7 | 324.1 | 160.4 | 471.6 | 375.0 | 11.2 | 126.1 | 82.4 | 374.1 | **456.6** |
| 6 | 1,460.3 | 393.8 | 1,066.5 | 334.5 | 183.0 | 538.0 | 397.3 | 10.5 | 135.9 | 126.8 | 388.1 | **514.9** |
| 7 | 1,538.0 | 376.3 | 1,161.7 | 350.7 | 202.8 | 596.1 | 423.8 | 10.6 | 142.5 | 169.7 | 395.5 | **565.2** |
| 8 | 1,611.4 | 362.8 | 1,248.6 | 361.3 | 221.8 | 652.2 | 446.8 | 10.5 | 152.7 | 209.1 | 405.0 | **614.1** |
| 9 | 1,684.0 | 350.3 | 1,333.6 | 374.3 | 239.8 | 705.1 | 473.7 | 10.3 | 159.2 | 247.8 | 412.1 | **659.9** |
| 10 | 1,749.5 | 343.3 | 1,406.3 | 389.8 | 254.1 | 747.1 | 496.3 | 9.8 | 165.4 | 277.7 | 418.8 | **696.5** |

### Operating balance sheet

| P | Operating cash | NWC | Productive/reinvestment assets | Goodwill | Other net operating assets | Invested capital | Debt | Equity/other funding |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 500 | (38.1) | 3,101.5 | 2,739 | 125 | 6,427.4 | 5,436.9 | 990.4 |
| 2 | 500 | (26.7) | 3,020.4 | 2,739 | 125 | 6,357.8 | 5,378.1 | 979.7 |
| 3 | 500 | (15.2) | 2,993.7 | 2,739 | 125 | 6,342.5 | 5,365.2 | 977.3 |
| 4 | 500 | (3.8) | 3,025.1 | 2,739 | 125 | 6,385.3 | 5,401.4 | 983.9 |
| 5 | 500 | 7.4 | 3,111.4 | 2,739 | 125 | 6,482.8 | 5,483.9 | 999.0 |
| 6 | 500 | 17.9 | 3,250.8 | 2,739 | 125 | 6,632.8 | 5,610.7 | 1,022.1 |
| 7 | 500 | 28.6 | 3,440.8 | 2,739 | 125 | 6,833.4 | 5,780.4 | 1,053.0 |
| 8 | 500 | 39.1 | 3,677.6 | 2,739 | 125 | 7,080.6 | 5,989.5 | 1,091.1 |
| 9 | 500 | 49.3 | 3,960.2 | 2,739 | 125 | 7,373.6 | 6,237.3 | 1,136.2 |
| 10 | 500 | 59.1 | 4,278.7 | 2,739 | 125 | 7,701.8 | 6,515.0 | 1,186.8 |

# O3 — TFS Reset

TFS suffers a structural initial reset while core payments remain durable. Period-10 GRLNF is `$3,218.0m`; value is **$38.81 per share**, or **$16.29** with net borrowing set to zero.

### Revenue schedule

| P / end date | Volume | Spread bps | Payments GRLNF | TFS | Subscription | Total GRLNF | Gross revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 240.0 | 62.0 | 1,488.0 | 250.0 | 450.0 | 2,188.0 | 4,712.6 |
| 2 / 2028-11-15 | 252.0 | 62.0 | 1,562.4 | 262.5 | 472.5 | 2,297.4 | 4,948.2 |
| 3 / 2029-11-15 | 264.6 | 62.0 | 1,640.5 | 275.6 | 496.1 | 2,412.3 | 5,195.6 |
| 4 / 2030-11-15 | 277.8 | 62.0 | 1,722.5 | 289.4 | 520.9 | 2,532.9 | 5,455.4 |
| 5 / 2031-11-15 | 291.7 | 62.0 | 1,808.7 | 303.9 | 547.0 | 2,659.5 | 5,728.1 |
| 6 / 2032-11-15 | 303.4 | 61.9 | 1,878.0 | 316.0 | 568.9 | 2,762.9 | 5,954.2 |
| 7 / 2033-11-15 | 315.5 | 61.8 | 1,950.0 | 328.7 | 591.6 | 2,870.2 | 6,189.2 |
| 8 / 2034-11-15 | 328.1 | 61.7 | 2,024.7 | 341.8 | 615.3 | 2,981.8 | 6,433.5 |
| 9 / 2035-11-15 | 341.3 | 61.6 | 2,102.2 | 355.5 | 639.9 | 3,097.6 | 6,687.5 |
| 10 / 2036-11-15 | 354.9 | 61.5 | 2,182.8 | 369.7 | 665.5 | 3,218.0 | 6,951.4 |

### Income and owner-cash schedule

| P | EBITDA | D&A | EBIT | Interest | Tax | Common NI | Capex | WC investment | Other reinvestment | Net borrowing | Pre-financing OCF | Policy OCF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 656.4 | 498.9 | 157.5 | 321.3 | 0 | (224.7) | 245.1 | (7.4) | 87.5 | (146.9) | (51.0) | **(198.0)** |
| 2 | 723.7 | 471.0 | 252.7 | 323.5 | 0 | (99.8) | 261.9 | 8.2 | 94.2 | (90.2) | 6.8 | **(83.4)** |
| 3 | 796.0 | 441.4 | 354.6 | 318.1 | 9.3 | 26.6 | 279.8 | 8.7 | 101.3 | (43.7) | 78.3 | **34.6** |
| 4 | 873.8 | 415.4 | 458.5 | 315.5 | 35.7 | 105.1 | 298.9 | 9.1 | 108.9 | 1.3 | 103.6 | **104.8** |
| 5 | 944.1 | 393.6 | 550.5 | 315.6 | 58.7 | 172.7 | 319.1 | 9.5 | 117.0 | 44.1 | 120.6 | **164.7** |
| 6 | 1,008.4 | 367.5 | 641.0 | 323.5 | 79.4 | 233.3 | 337.1 | 7.9 | 124.3 | 86.2 | 131.5 | **217.6** |
| 7 | 1,076.3 | 344.4 | 731.9 | 336.9 | 98.8 | 290.4 | 355.9 | 8.2 | 132.0 | 128.4 | 138.6 | **267.0** |
| 8 | 1,148.0 | 322.0 | 825.9 | 344.9 | 120.3 | 353.6 | 375.7 | 8.6 | 140.1 | 171.2 | 151.2 | **322.4** |
| 9 | 1,223.6 | 300.5 | 923.1 | 355.6 | 141.9 | 417.1 | 396.5 | 8.9 | 148.7 | 214.5 | 163.5 | **378.0** |
| 10 | 1,287.2 | 289.6 | 997.6 | 369.0 | 157.1 | 462.0 | 418.3 | 9.2 | 160.9 | 252.8 | 163.2 | **416.0** |

### Operating balance sheet

| P | Operating cash | NWC | Productive/reinvestment assets | Goodwill | Other net operating assets | Invested capital | Debt | Equity/other funding |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 500 | (58.4) | 3,068.7 | 2,739 | 125 | 6,374.3 | 5,392.1 | 982.2 |
| 2 | 500 | (50.2) | 2,953.8 | 2,739 | 125 | 6,267.7 | 5,301.9 | 965.8 |
| 3 | 500 | (41.5) | 2,893.5 | 2,739 | 125 | 6,216.0 | 5,258.2 | 957.8 |
| 4 | 500 | (32.4) | 2,885.9 | 2,739 | 125 | 6,217.5 | 5,259.5 | 958.1 |
| 5 | 500 | (22.9) | 2,928.5 | 2,739 | 125 | 6,269.6 | 5,303.5 | 966.1 |
| 6 | 500 | (14.9) | 3,022.4 | 2,739 | 125 | 6,371.5 | 5,389.7 | 981.8 |
| 7 | 500 | (6.7) | 3,165.9 | 2,739 | 125 | 6,523.2 | 5,518.0 | 1,005.2 |
| 8 | 500 | 1.8 | 3,359.8 | 2,739 | 125 | 6,725.6 | 5,689.2 | 1,036.4 |
| 9 | 500 | 10.7 | 3,604.5 | 2,739 | 125 | 6,979.2 | 5,903.7 | 1,075.4 |
| 10 | 500 | 20.0 | 3,894.1 | 2,739 | 125 | 7,278.0 | 6,156.5 | 1,121.5 |

# O4 — Core Erosion

Payment volume grows slowly, spreads decline and fixed support/CAC requirements delay margin recovery. Period-10 GRLNF is `$2,741.7m`; value is **$9.29 per share**. With net borrowing set to zero, the unfloored result is negative and the reported value is **$0**.

### Revenue schedule

| P / end date | Volume | Spread bps | Payments GRLNF | TFS | Subscription | Total GRLNF | Gross revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 245.0 | 59.5 | 1,457.8 | 480.0 | 420.0 | 2,357.8 | 4,934.9 |
| 2 / 2028-11-15 | 249.9 | 59.0 | 1,474.4 | 492.0 | 415.8 | 2,382.2 | 5,010.9 |
| 3 / 2029-11-15 | 254.9 | 58.5 | 1,491.2 | 504.3 | 415.8 | 2,411.3 | 5,092.5 |
| 4 / 2030-11-15 | 260.0 | 58.0 | 1,508.0 | 516.9 | 417.9 | 2,442.8 | 5,177.7 |
| 5 / 2031-11-15 | 265.2 | 57.5 | 1,524.9 | 529.8 | 422.1 | 2,476.8 | 5,266.4 |
| 6 / 2032-11-15 | 271.0 | 57.2 | 1,550.3 | 543.1 | 427.1 | 2,520.5 | 5,371.5 |
| 7 / 2033-11-15 | 277.3 | 57.0 | 1,580.4 | 556.7 | 433.1 | 2,570.2 | 5,486.7 |
| 8 / 2034-11-15 | 283.9 | 56.8 | 1,612.7 | 570.6 | 440.0 | 2,623.3 | 5,609.8 |
| 9 / 2035-11-15 | 291.0 | 56.6 | 1,647.2 | 584.8 | 448.0 | 2,679.9 | 5,741.1 |
| 10 / 2036-11-15 | 298.3 | 56.5 | 1,685.3 | 599.5 | 456.9 | 2,741.7 | 5,879.4 |

### Income and owner-cash schedule

| P | EBITDA | D&A | EBIT | Interest | Tax | Common NI | Capex | WC investment | Other reinvestment | Net borrowing | Pre-financing OCF | Policy OCF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 589.4 | 499.8 | 89.6 | 321.3 | 0 | (292.7) | 259.4 | 0.3 | 94.3 | (123.4) | (146.8) | **(270.2)** |
| 2 | 619.4 | 464.5 | 154.8 | 324.9 | 0 | (199.1) | 266.8 | 2.3 | 97.7 | (82.7) | (101.3) | **(184.0)** |
| 3 | 651.0 | 429.2 | 221.8 | 320.0 | 0 | (98.1) | 274.9 | 2.4 | 101.3 | (42.8) | (47.5) | **(90.3)** |
| 4 | 684.0 | 398.2 | 285.8 | 317.4 | 0 | (31.6) | 283.4 | 2.6 | 105.0 | (6.1) | (24.4) | **(30.5)** |
| 5 | 718.3 | 371.5 | 346.7 | 317.0 | 7.4 | 21.8 | 292.3 | 2.7 | 109.0 | 27.4 | (10.5) | **16.8** |
| 6 | 768.7 | 347.8 | 420.9 | 324.0 | 24.2 | 71.2 | 302.5 | 3.2 | 113.4 | 60.2 | 0.0 | **60.3** |
| 7 | 822.5 | 326.4 | 496.0 | 335.7 | 40.1 | 117.8 | 316.1 | 3.5 | 118.2 | 94.2 | 6.4 | **100.7** |
| 8 | 878.8 | 306.9 | 571.9 | 341.6 | 57.6 | 169.2 | 327.9 | 3.7 | 123.3 | 125.2 | 21.3 | **146.4** |
| 9 | 929.9 | 281.4 | 648.5 | 349.4 | 74.8 | 219.8 | 343.0 | 3.9 | 128.6 | 164.3 | 25.6 | **189.9** |
| 10 | 973.3 | 260.5 | 712.8 | 359.7 | 88.3 | 259.6 | 356.4 | 4.1 | 137.1 | 200.6 | 22.4 | **223.0** |

### Operating balance sheet

| P | Operating cash | NWC | Productive/reinvestment assets | Goodwill | Other net operating assets | Invested capital | Debt | Equity/other funding |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 500 | (50.7) | 3,088.8 | 2,739 | 125 | 6,402.1 | 5,415.6 | 986.5 |
| 2 | 500 | (48.4) | 2,988.8 | 2,739 | 125 | 6,304.4 | 5,332.9 | 971.5 |
| 3 | 500 | (45.9) | 2,935.7 | 2,739 | 125 | 6,253.8 | 5,290.1 | 963.7 |
| 4 | 500 | (43.4) | 2,925.9 | 2,739 | 125 | 6,246.6 | 5,284.0 | 962.5 |
| 5 | 500 | (40.7) | 2,955.7 | 2,739 | 125 | 6,278.9 | 5,311.4 | 967.5 |
| 6 | 500 | (37.6) | 3,023.7 | 2,739 | 125 | 6,350.1 | 5,371.6 | 978.5 |
| 7 | 500 | (34.1) | 3,131.7 | 2,739 | 125 | 6,461.6 | 5,465.9 | 995.7 |
| 8 | 500 | (30.4) | 3,275.9 | 2,739 | 125 | 6,609.5 | 5,591.0 | 1,018.5 |
| 9 | 500 | (26.5) | 3,466.2 | 2,739 | 125 | 6,803.7 | 5,755.3 | 1,048.4 |
| 10 | 500 | (22.3) | 3,699.3 | 2,739 | 125 | 7,040.9 | 5,956.0 | 1,085.0 |

# O5 — Capital Restructuring

This outcome is valued on its failure mechanism rather than a going-concern terminal DCF. GRLNF resets to 75% of the starting base, margins contract, borrowing access is unavailable and current owners fund the shortfall until a restructuring at the end of period 5.

| P / end date | GRLNF | EBITDA | D&A | Interest | Common NI | Capex | WC investment | Other reinvestment | Net borrowing | Current-owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 1,823.3 | 218.8 | 401.1 | 360.0 | (603.4) | 182.3 | (36.9) | 72.9 | 0 | **(420.6)** | (383.9) |
| 2 / 2028-11-15 | 1,823.3 | 182.3 | 364.7 | 387.7 | (599.1) | 164.1 | 0 | 72.9 | 0 | **(471.4)** | (392.7) |
| 3 / 2029-11-15 | 1,823.3 | 145.9 | 328.2 | 443.1 | (625.4) | 145.9 | 0 | 63.8 | 0 | **(506.9)** | (385.5) |
| 4 / 2030-11-15 | 1,823.3 | 109.4 | 291.7 | 498.5 | (680.8) | 127.6 | 0 | 54.7 | 0 | **(571.4)** | (396.6) |
| 5 / 2031-11-15 | 1,823.3 | 72.9 | 255.3 | 553.9 | (736.2) | 109.4 | 0 | 45.6 | 0 | **(635.9)** | (402.9) |

The recapitalized business is referenced at GRLNF of `$1,859.7m`, `$1,896.9m`, `$1,934.8m`, `$1,973.5m`, and `$2,013.0m` in periods 6–10, but the representative mechanism assigns current common a zero share.

PV of pre-event owner funding is `(1,961.6)`. Adding excess assets and subtracting preferred, TRA and contingent claims gives an unfloored value of `(2,486.9)`, or `(31.95)` per share. The common-equity floor binds, so reported value is **$0**.

## Terminal economics

Terminal year is period 11, the twelve months ending November 15, 2037.

| Item | O1 | O2 | O3 | O4 |
|---|---:|---:|---:|---:|
| Terminal growth | 4.0% | 4.0% | 3.5% | 3.0% |
| Gross revenue | 11,625.5 | 8,939.3 | 7,194.7 | 6,055.8 |
| GRLNF | 5,671.5 | 4,301.5 | 3,330.6 | 2,824.0 |
| Normalized EBITDA margin | 47.8% | 42.3% | 40.0% | 35.5% |
| D&A | 425.4 | 357.0 | 299.8 | 268.3 |
| Capex | 623.9 | 516.2 | 433.0 | 367.1 |
| WC investment | 13.4 | 10.3 | 8.5 | 5.3 |
| Other reinvestment | 170.1 | 172.1 | 166.5 | 141.2 |
| Net investment | 382.1 | 341.5 | 308.3 | 245.3 |
| Net borrowing | 323.2 | 288.9 | 260.8 | 207.5 |
| Terminal common NI | 1,368.2 | 775.7 | 476.1 | 266.1 |
| Pre-financing owner cash | 986.1 | 434.1 | 167.8 | 20.7 |
| Policy owner cash | **1,309.3** | **723.0** | **428.6** | **228.3** |
| Terminal NOPAT | 1,714.0 | 1,096.7 | 774.4 | 550.7 |
| Reinvestment rate | 22.29% | 31.14% | 39.81% | 44.55% |
| Implied marginal return, `g / reinvestment rate` | **17.95%** | **12.85%** | **8.79%** | **6.73%** |
| Balance-sheet ROIC | **20.87%** | **13.93%** | **10.42%** | **7.69%** |
| Terminal invested capital | 8,404.6 | 8,043.4 | 7,586.3 | 7,286.3 |
| Terminal value | 23,548.4 | 13,004.1 | 7,071.9 | 3,479.5 |

O1’s and O2’s marginal returns exceed `r`. The supporting named moats are the research-stage **Global Blue regulatory and reimbursement standing** and **TFS distribution/ecosystem control**, both classified structural, plus outcome-dependent installed-workflow switching costs. O1 additionally requires those barriers to support cross-selling payment, DCC and TFS products through the installed merchant/customs network. O2 assumes a smaller excess return because the businesses remain mostly federated.

The time-boxed SkyTab contract lock-in is not used to justify terminal excess returns. O3’s marginal return is below `r`; its 10.42% balance-sheet ROIC reflects returns on legacy installed assets, not an assumed excess return on new capital. O4 earns below `r` on both measures.

Period-10 GRLNF growth is 5.71%, 3.89%, 3.89% and 2.31% for O1–O4, respectively—each within approximately two percentage points of terminal growth.

## Valuation bridge and sensitivities

| Outcome | PV periods 1–10 | PV terminal | PV operations | Excess assets | Preferred + TRA + contingent claims | Unfloored common value | Per share | Per share, zero net borrowing |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 4,166.2 | 9,450.2 | 13,616.4 | 742.0 | (1,267.3) | 13,091.1 | **168.18** | **136.66** |
| O2 | 2,494.6 | 5,218.7 | 7,713.3 | 742.0 | (1,267.3) | 7,187.9 | **92.34** | **64.57** |
| O3 | 708.4 | 2,838.0 | 3,546.5 | 742.0 | (1,267.3) | 3,021.1 | **38.81** | **16.29** |
| O4 | (147.6) | 1,396.3 | 1,248.7 | 742.0 | (1,267.3) | 723.4 | **9.29** | **0.00 floor** |
| O5 | (1,961.6) | 0 | (1,961.6) | 742.0 | (1,267.3) | (2,486.9) | **0.00 floor** | **0.00** |

### Rate and fade sensitivity

“Hold pre-fade” fixes periods 6–10 at period-5 growth, normalized EBITDA, D&A, capex and other-reinvestment ratios, while retaining the same terminal growth rate.

| Outcome | `r − 100 bp` | Base 9.56% | `r + 100 bp` | Ratios held at period 5 | Zero net borrowing |
|---|---:|---:|---:|---:|---:|
| O1 | 212.20 | **168.18** | 137.78 | 157.76 | 136.66 |
| O2 | 116.75 | **92.34** | 75.46 | 85.76 | 64.57 |
| O3 | 51.03 | **38.81** | 30.17 | 22.09 | 16.29 |
| O4 | 14.80 | **9.29** | 5.35 | 0.00 floor | 0.00 floor |
| O5 | 0.00 | **0.00** | 0.00 | 0.00 | 0.00 |
| **Probability-weighted** | **108.24** | **85.05** | **68.98** | **76.23** | **61.47** |

The high terminal-value share and large difference between the base and zero-borrowing values are material limitations. They result from the required constant `L`, not from an assumption that new debt is costless: the model charges interest on opening debt each year and rolls debt to preserve `L`.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 — First forward DCF; required `L` financing replaces Weigh’s provisional debt-repayment sizing | O1 | 23% → 23% | Not set → **$168.18** |
| M2 — First forward DCF; required `L` financing replaces provisional sizing | O2 | 44% → 44% | Not set → **$92.34** |
| M3 — TFS-reset forecast includes two loss years, tax floor and required financing | O3 | 10% → 10% | Not set → **$38.81** |
| M4 — Early owner funding and terminal below-hurdle returns modeled explicitly | O4 | 20% → 20% | Not set → **$9.29** |
| M5 — Current common recovery set to zero after owner-funded pre-event losses | O5 | 3% → 3% | Not set → **$0.00** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Flywheel | 23% | **$168.18** |
| O2 | Federated Durability | 44% | **$92.34** |
| O3 | TFS Reset | 10% | **$38.81** |
| O4 | Core Erosion | 20% | **$9.29** |
| O5 | Capital Restructuring | 3% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$85.05** |