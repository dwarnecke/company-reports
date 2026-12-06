Constants — `r = 0.0486 + 0.0441 = 0.0927` (9.27%): U.S. Treasury nominal 10-year par yield 4.86% on 2026-11-06, [Daily Treasury Par Yield Curve Rates, 11/06/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); Damodaran implied U.S. ERP 4.41% on 2026-11-01, trailing 12 months with adjusted payout, [Equity Risk Premiums, current-month entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm); valuation date 2026-11-09; diluted shares 110.731025 million; corrected excess assets $681.837 million; `L = $0 funded debt / $3,021.314 million invested capital = 0`; schedules are USD millions except per-share values.

All sources were retrieved on 2026-11-09 at approximately 14:13 CST. Figures described as “derived” were calculated in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/LULU/LULU-20261109T192343Z-e9c5/workings/03-model-dcf.ps1).

# Model basis and corrections

## Rate correction

Damodaran’s page now reports a November 1 ERP of 4.41%, superseding the previously observed October figure of 4.20%. Therefore the final hurdle is 9.27%, not 9.06%. This rate alone discounts every outcome and is used for terminal value; sensitivities use only 8.27% and 10.27%.

## Excess-assets correction

Research’s $800.637 million excess-assets estimate combined August 2 cash with an August 28 share count. That was inconsistent because the latest 10-Q says that, after August 2 and through August 28, lululemon repurchased 1.0 million shares for $118.8 million. The corrected amount is:

\[
1{,}389.737\ cash-500.000\ minimum\ operating\ cash-89.100\ tax\ constraint-118.800\ subsequent\ repurchase
=\mathbf{681.837}
\]

The $118.8 million and 1.0 million shares are sourced facts; $681.837 million is derived. [SEC, Q2 2026 Form 10-Q, Note 9, “Subsequent to August 2,” lines 616–620](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

No Q3 filing existed by the valuation date even though Q3 had ended. Consequently:

- Q3 and the first seven days of current Q4 are past and excluded from period-1 receipts.
- The known $118.8 million repurchase is deducted.
- Unknown Q3 operating cash, additional repurchases, working-capital movements and capex are not guessed into excess cash. This leaves the current cash value incomplete; its direction is indeterminate.
- Opening PP&E is estimated at $2,116.6 million from August 2 PP&E of $2,046.363 million, the $690 million midpoint of management’s updated fiscal-2026 capex range, H1 capex of $277.056 million, and the annualized Q2 D&A run rate of $569.328 million.
- Other opening operating balances remain at August 2 because no later balance sheet was available.

## Shares and leverage

Diluted shares are held constant at 110.731025 million: 105.594064 million common shares outstanding on August 28, 5.115961 million exchangeable shares, and 0.021 million incremental diluted securities. There is no buyback accretion.

Latest invested capital is derived as:

\[
708.275\ NWC+2{,}046.363\ PP\&E-194.050\ net\ lease\ liability+460.726\ other\ net\ operating\ assets
=3{,}021.314
\]

The August 2 balance sheet had no funded borrowings; the $600 million revolver was undrawn except for $6.3 million of letters of credit and guarantees. Therefore `L=0` in every outcome. [SEC, Q2 2026 Form 10-Q, balance sheet and Notes 4, 10 and 11; “Liquidity Outlook”](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

Net borrowing is consequently zero even when net investment is positive. Interest on funded debt is also zero. Operating lease funding remains in the operating balance sheet and its cost remains within operating margin.

## Period-1 construction

The fiscal-2026 revenue midpoint is $10,425 million. H1 actual revenue was $4,887.234 million and Q3 guidance midpoint was $2,305 million, leaving derived Q4 revenue of:

\[
10{,}425-4{,}887.234-2{,}305=\mathbf{3{,}232.766}
\]

Period 1 comprises:

\[
84/91\times current\ Q4+
(2026\ Q1+Q2+Q3+7/91\times Q4)\times outcome\ growth
\]

Q1 and Q2 regional amounts come from the two 2026 10-Q segment tables. Q3 is allocated using H1 regional shares, and the seasonally large Q4 using fiscal-2025 regional shares; both allocations are judgments because management provided only consolidated guidance. [SEC, Q1 2026 Form 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000078/lulu-20260503.htm); [SEC, Q2 2026 Form 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm); [lululemon, Q2 2026 results, “2026 Outlook”](https://corporate.lululemon.com/newsroom/press-releases/2026/09-03-2026-210528733).

## Latest-quarter run rates

These are derived from Q2 and exclude the non-recurring $134.5 million tariff refund:

| Line | Q2 input | Annualized run rate |
|---|---:|---:|
| Revenue | $2,415.631 | $9,662.524 |
| Normalized operating margin | `(453.653−134.500)/2,415.631` | 13.2% |
| Capex | `277.056 H1−127.380 Q1` | $598.704 |
| D&A | `277.667 H1−135.335 Q1` | $569.328 |
| Tax rate | Reported Q2 rate | 29.6% |

The refund’s amount, placement in cost of goods sold and related $4.1 million of interest are sourced facts. [lululemon, Q2 2026 results, operating tables and footnote 1](https://corporate.lululemon.com/newsroom/press-releases/2026/09-03-2026-210528733); [SEC, Q2 2026 Form 10-Q, MD&A “Import Tariffs” and Note 12](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

# Assumption register

All forecast assumptions are judgments selected from primary evidence; outside estimates, ratings, price targets, the market quote and reverse-DCF results were not used.

### Segment revenue growth

Percentages are P1 through P10. They combine comparable sales, pricing, store additions, mix and currency because the company does not disclose sufficient units or ASPs to split those drivers.

| Outcome | Americas | China Mainland | Rest of World | Evidence and uncertainty |
|---|---|---|---|---|
| O1 | 0, 3, 5, 5, 4.5, 4, 3.7, 3.4, 3.2, 3 | 8, 9, 8, 7, 6, 5, 4.5, 4, 3.5, 3 | 6, 8, 7, 6, 5, 4.5, 4, 3.7, 3.4, 3 | Judgment: product renewal reverses current Americas weakness. Contrary evidence is Q2 Americas comps of −12%. |
| O2 | −4, −2, −1, 0, 0, 0.5, 1, 1.5, 2, 2.5 | 15, 14, 12, 10, 8, 7, 6, 5, 4, 3 | 10, 12, 10, 9, 8, 7, 6, 5, 4, 3 | Judgment: store-led international growth survives weak current comps. Current China and ROW revenue growth exceeded comps, showing a material store contribution. |
| O3 | −8, −6, −5, −4, −3, −2, −1, 0, 1, 2 | 0, 0, 1, 1, 1, 1.5, 2, 2.5, 3, 3 | −2, −1, 0, 0, 1, 1.5, 2, 2.5, 3, 3 | Judgment: demand and store productivity contract before stabilizing. |
| O4 | −15, −25, then zero after event | −10, −25, then zero | −10, −25, then zero | Judgmental central distress path; restructuring occurs at P2. |

Q2 sourced facts: Americas revenue −8% and comps −12%; China revenue +4% but −2% constant currency and −8% constant-currency comps; ROW revenue +5%, +6% constant currency and −3% constant-currency comps. [SEC, Q2 2026 Form 10-Q, MD&A “Market Conditions and Trends”](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

### Segment operating margins and corporate expense

| Outcome | Americas margin P1→P10 | China margin P1→P10 | ROW margin P1→P10 | Corporate expense/revenue P1→P10 |
|---|---|---|---|---|
| O1 | 28, 29, 30, 31, 32, 32.5, 33, 33, 33, 33% | 38.5, 38.5, 38.2, 38, 37.8, 37.6, 37.4, 37.2, 37, 37% | 20.5, 21, 22, 22.5, 23, 23, 22.8, 22.5, 22.2, 22% | 14, 13.7, 13.4, 13, 12.7, 12.4, 12, 11.7, 11.4, 11.2% |
| O2 | 27, 26.5, 26, 25.5, then 25% | 39, 39, 38.8, 38.5, 38, 37.5, 37, 36.5, 36, 36% | 20, 20.5, 21, 22, 22.5, then 23% | 14.2, 14, 13.7, 13.5, 13.2, 12.7, 12.2, 11.8, 11.4, 11% |
| O3 | 25, 23, 21, 20, 19, 18, 17, 16.5, 16, 16% | 36, 34, 32, 31, 30, 29, 28, 28, 28, 28% | 18, 16, 14, 13, then 12% | 15, 14.5, 14, 13.5, 13, 12.5, 12, 11.8, 11.6, 11.5% |
| O4 | 10, −10%, then event | 15, 0%, then event | 0, −15%, then event | 20, 22%, then event |

Fiscal-2025 sourced segment margins were approximately 32.6% Americas, 40.0% China and 23.1% ROW. The modeled margins include SBC and all ordinary segment expenses. Corporate expense is modeled separately, consistently with the filing’s segment presentation. [SEC, fiscal-2025 Form 10-K, Note 24](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm); [SEC, Q2 2026 Form 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

### Reinvestment and other assumptions

| Assumption | O1 | O2 | O3 | O4 | Evidence / uncertainty |
|---|---|---|---|---|---|
| Gross margin P1→P10 | 55→58% | 54.5→55% | 52→50%, trough 48% | 42%, 30%, event | History was 55.4%–59.2% in FY2021–25. Current refund-adjusted Q2 margin was about 54.9%. Judgment thereafter. |
| D&A/revenue P1→P10 | 5.1→4.3% | 5.2→4.5% | 5.2→4.4% | 5.5%, 6% | FY2021–25 range 3.6%–4.5%; current annualized D&A is 5.9% of Q2 annualized revenue. |
| Capex/revenue P1→P10 | 6.5, 6.5, 6.3, 6.1, 6.0, 6.5, 7.2, 7.9, 8.6, 9.2% | 7, 7, 6.8, 6.6, 6.4, 6.8, 7.4, 8, 8.5, 8.8% | 4.5, 4, 3.5, 3.2, 3, 3.2, 3.8, 4.5, 5.3, 6.2% | 3%, 1% | FY2021–25 range 6.1%–7.9%. Management’s Q2 call updated fiscal-2026 capex to approximately $680–$700 million. Later high ratios prevent unsupported perpetual excess returns. [Company Q2 webcast archive, CFO prepared remarks](https://event.choruscall.com/mediaframe/webcast.html?webcastid=2KMzwoVZ). |
| NWC/revenue P1→P10 | 6.3→5% | 6.8→6% | 5.5→4% | 4%, then liquidation | August 2 operating NWC was $708.275 million, 6.4% of TTM revenue. Historical annual investment was volatile; the TTM release is not extrapolated. |
| Net lease asset less liability/revenue | −1.75→−1.5% | −1.8→−2% | −1.5→−0.5% | −1%, then zero | Based on the August 2 net lease liability of $194.050 million. Change is “other identified reinvestment”; lease expense remains in margins. |
| Tax rate | 30→28% | 30→27% | 30→28% | 0% on losses | Q2 and guidance were approximately 30%; fiscal-2025 was 29.5%. International mix is the main judgmental reason for later reductions. |
| SBC/revenue | 0.8→0.7% | 0.8→0.7% | 0.7→0.6% | 0.5%, 0.3% | FY2021–25 range 0.56%–1.11%. SBC stays inside operating expense and net income and is never added back. |
| Net borrowing | Zero | Zero | Zero | Zero | `L=0`; distress lenders are not assumed to provide financing unsupported by a committed facility or covenant evidence. |
| Terminal growth | 3.0% | 3.0% | 3.0% | None | Judgment below CBO’s roughly 3.8% nominal economic-growth combination: 1.8% real growth and 2% PCE inflation. [CBO, *Budget and Economic Outlook: 2026–2036*, economic outlook](https://www.cbo.gov/publication/62105); [Federal Reserve, longer-run 2% inflation goal](https://www.federalreserve.gov/monetarypolicy/monetary-policy-strategy-tools-and-communications-statement-on-longer-run-goals-monetary-policy-strategy-2025.htm). |

Research found only an outcome-dependent brand moat, not a demonstrated permanent structural moat. Accordingly, every terminal return on new capital is at or below `r`; no perpetual excess-return assumption rests on store count, scale or current margin.

# O1 — Product Renewal

Central mechanism: the product and brand reset restores positive Americas comparable sales, normalizes full-price selling and preserves the brand moat. Revenue reaches $15.555 billion in P10; gross margin reaches 58.0%; owner-cash margin remains 10.1% after the deliberately high terminal reinvestment fade.

## Period-1 comparison

| Line | O1 P1 | Company guidance | Latest quarter annualized, normalized | Active P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | $10,601.9 | FY26 $10,350–$10,500 | $9,662.5 | None |
| Operating margin | 14.7% | Q3 oral guide approximately 6.5%; no comparable 12-month guide | 13.2% | None |
| Capex | $689.1 | FY26 approximately $680–$700 | $598.7 | None |
| D&A | $540.7 | Not provided | $569.3 | None |
| Tax rate | 30.0% | Approximately 30% | 29.6% | None |

Operating margin is 11.4% above the normalized Q2 run rate because the outcome assumes product renewal, some corporate leverage and no repeat tariff-refund distortion. Capex is 15.1% above the quarterly annualization but lies inside management’s full-year range and reflects a full twelve-month period.

## Operating and cash-flow schedule

| P | End date | Americas | China | ROW | Revenue | Gross profit | GM | Operating income | OM | Tax | Net income | SBC | D&A | Capex | ΔNWC | Other reinv. | Borrow | Owner cash | OCFM | DF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 7,049.7 | 1,921.4 | 1,630.8 | 10,601.9 | 5,831.0 | 55.0% | 1,563.7 | 14.7% | 469.1 | 1,094.6 | 84.8 | 540.7 | 689.1 | −40.4 | 8.5 | 0 | 978.0 | 9.2% | .9152 | 895.0 |
| 2 | 2028-11-09 | 7,261.2 | 2,094.3 | 1,761.2 | 11,116.7 | 6,225.4 | 56.0% | 1,758.9 | 15.8% | 527.7 | 1,231.2 | 88.9 | 567.0 | 722.6 | 21.3 | −9.0 | 0 | 1,063.3 | 9.6% | .8375 | 890.5 |
| 3 | 2029-11-09 | 7,624.2 | 2,261.9 | 1,884.5 | 11,770.6 | 6,709.3 | 57.0% | 1,988.6 | 16.9% | 586.6 | 1,402.0 | 94.2 | 588.5 | 741.5 | 17.0 | −9.1 | 0 | 1,241.1 | 10.5% | .7665 | 951.2 |
| 4 | 2030-11-09 | 8,005.5 | 2,420.2 | 1,997.6 | 12,423.2 | 7,205.5 | 58.0% | 2,235.8 | 18.0% | 648.4 | 1,587.4 | 99.4 | 608.7 | 757.8 | 14.3 | −7.6 | 0 | 1,431.6 | 11.5% | .7014 | 1,004.2 |
| 5 | 2031-11-09 | 8,365.7 | 2,565.4 | 2,097.5 | 13,028.6 | 7,621.7 | 58.5% | 2,474.5 | 19.0% | 705.2 | 1,769.3 | 97.7 | 625.4 | 781.7 | 9.1 | −6.4 | 0 | 1,610.3 | 12.4% | .6419 | 1,033.7 |
| 6 | 2032-11-09 | 8,700.3 | 2,693.7 | 2,191.9 | 13,585.9 | 7,947.7 | 58.5% | 2,659.9 | 19.6% | 744.8 | 1,915.1 | 101.9 | 638.5 | 883.1 | 17.6 | −5.2 | 0 | 1,658.2 | 12.2% | .5875 | 974.2 |
| 7 | 2033-11-09 | 9,022.2 | 2,814.9 | 2,279.5 | 14,116.7 | 8,244.1 | 58.4% | 2,855.8 | 20.2% | 799.6 | 2,056.2 | 98.8 | 649.4 | 1,016.4 | 15.1 | −4.5 | 0 | 1,678.6 | 11.9% | .5376 | 902.5 |
| 8 | 2034-11-09 | 9,329.0 | 2,927.5 | 2,363.9 | 14,620.3 | 8,523.7 | 58.3% | 2,988.9 | 20.4% | 836.9 | 2,152.0 | 102.3 | 657.9 | 1,155.0 | 12.6 | −3.7 | 0 | 1,646.0 | 11.3% | .4920 | 809.9 |
| 9 | 2035-11-09 | 9,627.5 | 3,029.9 | 2,444.2 | 15,101.7 | 8,789.2 | 58.2% | 3,119.2 | 20.7% | 873.4 | 2,245.8 | 105.7 | 664.5 | 1,298.7 | 10.4 | −3.1 | 0 | 1,604.2 | 10.6% | .4503 | 722.4 |
| 10 | 2036-11-09 | 9,916.4 | 3,120.8 | 2,517.6 | 15,554.8 | 9,021.8 | 58.0% | 3,238.8 | 20.8% | 906.9 | 2,332.0 | 108.9 | 668.9 | 1,431.0 | −7.6 | 0.8 | 0 | 1,576.6 | 10.1% | .4121 | 649.7 |

Interest expense is zero in every row. SBC is disclosed but remains inside operating income and net income.

## Operating balance sheet

| P | NWC | PP&E | Net lease asset/(liability) | Other net operating assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 667.9 | 2,265.0 | −185.5 | 460.7 | 3,208.1 | 0 |
| 2 | 689.2 | 2,420.6 | −194.5 | 460.7 | 3,376.0 | 0 |
| 3 | 706.2 | 2,573.6 | −203.6 | 460.7 | 3,537.0 | 0 |
| 4 | 720.5 | 2,722.7 | −211.2 | 460.7 | 3,692.8 | 0 |
| 5 | 729.6 | 2,879.1 | −217.6 | 460.7 | 3,851.8 | 0 |
| 6 | 747.2 | 3,123.6 | −222.8 | 460.7 | 4,108.8 | 0 |
| 7 | 762.3 | 3,490.6 | −227.3 | 460.7 | 4,486.4 | 0 |
| 8 | 774.9 | 3,987.7 | −231.0 | 460.7 | 4,992.3 | 0 |
| 9 | 785.3 | 4,622.0 | −234.1 | 460.7 | 5,633.9 | 0 |
| 10 | 777.7 | 5,384.2 | −233.3 | 460.7 | 6,389.3 | 0 |

## Partition tests

“Renewal pass” requires no distress, two consecutive positive Americas comps, a product-led renewal flag, two consecutive gross margins of at least 57%, and OCF margin of at least 10%.

| P | Distress | Americas comp | Two positive | Product flag | GM | GM two-year pass | OCFM | Renewal pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | −4.0% | 0 | 0 | 55.0% | 0 | 9.2% | 0 |
| 2 | 0 | 1.0% | 0 | 1 | 56.0% | 0 | 9.6% | 0 |
| 3 | 0 | 3.0% | 1 | 1 | 57.0% | 0 | 10.5% | 0 |
| 4 | 0 | 4.0% | 1 | 1 | 58.0% | 1 | 11.5% | 1 |
| 5 | 0 | 4.0% | 1 | 1 | 58.5% | 1 | 12.4% | 1 |
| 6 | 0 | 3.5% | 1 | 1 | 58.5% | 1 | 12.2% | 1 |
| 7 | 0 | 3.2% | 1 | 1 | 58.4% | 1 | 11.9% | 1 |
| 8 | 0 | 3.0% | 1 | 1 | 58.3% | 1 | 11.3% | 1 |
| 9 | 0 | 3.0% | 1 | 1 | 58.2% | 1 | 10.6% | 1 |
| 10 | 0 | 3.0% | 1 | 1 | 58.0% | 1 | 10.1% | 1 |

| P | Intl share | Intl comp | Two positive | China/ROW profitable | Intl OI increase | Americas OI decline | Offset | Positive OCF years | Pivot gate | Pivot final | Assigned |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 33.5% | 0.0% | 0 | 1 | 0.0 | 0.0 | 1 | 1 | 0 | 0 | Residual |
| 2 | 34.7% | 4.0% | 0 | 1 | 102.1 | 0.0 | 1 | 2 | 0 | 0 | Residual |
| 3 | 35.2% | 5.0% | 1 | 1 | 204.6 | 0.0 | 1 | 3 | 0 | 0 | Residual |
| 4 | 35.6% | 5.0% | 1 | 1 | 295.1 | 0.0 | 1 | 4 | 0 | 0 | Residual |
| 5 | 35.8% | 4.5% | 1 | 1 | 378.1 | 0.0 | 1 | 5 | 0 | 0 | **O1** |
| 6 | 36.0% | 4.0% | 1 | 1 | 442.9 | 0.0 | 1 | 6 | 0 | 0 | O1 |
| 7 | 36.1% | 3.5% | 1 | 1 | 498.5 | 0.0 | 1 | 7 | 0 | 0 | O1 |
| 8 | 36.2% | 3.0% | 1 | 1 | 546.9 | 0.0 | 1 | 8 | 0 | 0 | O1 |
| 9 | 36.2% | 3.0% | 1 | 1 | 589.7 | 0.0 | 1 | 9 | 0 | 0 | O1 |
| 10 | 36.2% | 3.0% | 1 | 1 | 634.5 | 0.0 | 1 | 10 | 0 | 0 | **O1** |

The raw renewal condition first passes in P4; the partition checkpoint assigns O1 at P5 and confirms it again at P10.

## Terminal and valuation

| Terminal-year item | Value |
|---|---:|
| Revenue | $16,021.4 |
| Gross / operating margin | 58.0% / 20.8% |
| Net income | $2,401.9 |
| D&A / capex | $688.9 / $1,474.0 |
| NWC / ΔNWC | $801.1 / $23.3 |
| Other reinvestment | −$7.0 |
| Net investment | $801.4 |
| Owner cash | $1,600.5 |
| Invested capital | $7,190.7 |
| Reinvestment rate, net investment/net income | 33.4% |
| `g / reinvestment rate` | 9.0% |
| Incremental NI / incremental invested capital | 8.7% |
| Terminal value | $25,527.0 |

Both terminal-return measures are below `r=9.27%`. The high late-period capex is deliberate: without a demonstrated structural moat, the model does not capitalize the historical 31.6% return screen into perpetuity.

| Valuation item | Value |
|---|---:|
| PV of P1–P10 owner cash | $8,833.3 |
| PV of terminal value | $10,519.4 |
| Excess assets | $681.8 |
| Equity value | $20,034.5 |
| Per share | **$180.93** |
| Per share with net borrowing set to zero | **$180.93** |
| At `r−100 bp` / `r+100 bp` | $213.81 / $157.03 |
| P5 ratios held through P10 and terminal | $214.53 |

# O2 — International Pivot

Central mechanism: Americas remains weak, while China and ROW expansion, profitable stores and corporate leverage make international markets the majority of revenue. P10 international share is 49.4%; international operating-income growth more than offsets Americas deterioration.

## Period-1 comparison

| Line | O2 P1 | Company guidance | Latest quarter annualized, normalized | Active P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | $10,544.5 | FY26 $10,350–$10,500 | $9,662.5 | None |
| Operating margin | 14.0% | Q3 approximately 6.5%; no comparable 12-month guide | 13.2% | None |
| Capex | $738.1 | FY26 approximately $680–$700 | $598.7 | None |
| D&A | $548.3 | Not provided | $569.3 | None |
| Tax rate | 30.0% | Approximately 30% | 29.6% | None |

Capex is 7.0% above the guidance midpoint and 23.3% above the latest-quarter annualization. This is required by the outcome’s international-store, distribution and technology expansion mechanism.

## Operating and cash-flow schedule

| P | End date | Americas | China | ROW | Revenue | Gross profit | GM | Operating income | OM | Tax | Net income | SBC | D&A | Capex | ΔNWC | Other reinv. | Borrow | Owner cash | OCFM | DF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 6,852.1 | 2,015.4 | 1,677.1 | 10,544.5 | 5,746.7 | 54.5% | 1,474.1 | 14.0% | 442.2 | 1,031.9 | 84.4 | 548.3 | 738.1 | 8.8 | 4.2 | 0 | 829.1 | 7.9% | .9152 | 758.8 |
| 2 | 2028-11-09 | 6,715.0 | 2,297.5 | 1,878.3 | 10,890.8 | 5,935.5 | 54.5% | 1,535.8 | 14.1% | 453.1 | 1,082.8 | 87.1 | 566.3 | 762.4 | 45.3 | −11.7 | 0 | 853.1 | 7.8% | .8375 | 714.5 |
| 3 | 2029-11-09 | 6,647.9 | 2,573.2 | 2,066.2 | 11,287.2 | 6,208.0 | 55.0% | 1,614.4 | 14.3% | 468.2 | 1,146.2 | 90.3 | 575.6 | 767.5 | 50.3 | −13.0 | 0 | 917.0 | 8.1% | .7665 | 702.8 |
| 4 | 2030-11-09 | 6,647.9 | 2,830.5 | 2,252.1 | 11,730.5 | 6,475.2 | 55.2% | 1,696.8 | 14.5% | 483.6 | 1,213.2 | 93.8 | 586.5 | 774.2 | 43.6 | −14.3 | 0 | 996.2 | 8.5% | .7014 | 698.8 |
| 5 | 2031-11-09 | 6,647.9 | 3,057.0 | 2,432.3 | 12,137.1 | 6,736.1 | 55.5% | 1,768.8 | 14.6% | 495.3 | 1,273.5 | 97.1 | 594.7 | 776.8 | 29.7 | −14.0 | 0 | 1,075.8 | 8.9% | .6419 | 690.6 |
| 6 | 2032-11-09 | 6,681.1 | 3,271.0 | 2,602.5 | 12,554.6 | 6,967.8 | 55.5% | 1,901.0 | 15.1% | 522.8 | 1,378.3 | 94.2 | 602.6 | 853.7 | 17.9 | −8.3 | 0 | 1,117.6 | 8.9% | .5875 | 656.6 |
| 7 | 2033-11-09 | 6,747.9 | 3,467.2 | 2,758.7 | 12,973.8 | 7,200.5 | 55.5% | 2,021.5 | 15.6% | 545.8 | 1,475.7 | 97.3 | 609.8 | 960.1 | 4.2 | −8.4 | 0 | 1,129.6 | 8.7% | .5376 | 607.3 |
| 8 | 2034-11-09 | 6,849.1 | 3,640.6 | 2,896.6 | 13,386.3 | 7,402.6 | 55.3% | 2,127.7 | 15.9% | 574.5 | 1,553.2 | 100.4 | 615.8 | 1,070.9 | 2.1 | −8.3 | 0 | 1,104.3 | 8.2% | .4920 | 543.3 |
| 9 | 2035-11-09 | 6,986.1 | 3,786.2 | 3,012.5 | 13,784.8 | 7,609.2 | 55.2% | 2,231.0 | 16.2% | 602.4 | 1,628.6 | 96.5 | 620.3 | 1,171.7 | −14.3 | −8.0 | 0 | 1,099.4 | 8.0% | .4503 | 495.1 |
| 10 | 2036-11-09 | 7,160.8 | 3,899.8 | 3,102.9 | 14,163.4 | 7,789.9 | 55.0% | 2,349.8 | 16.6% | 634.4 | 1,715.4 | 99.1 | 637.4 | 1,246.4 | −46.2 | −7.6 | 0 | 1,160.1 | 8.2% | .4121 | 478.1 |

## Operating balance sheet

| P | NWC | PP&E | Net lease asset/(liability) | Other net operating assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 717.0 | 2,306.4 | −189.8 | 460.7 | 3,294.3 | 0 |
| 2 | 762.4 | 2,502.4 | −201.5 | 460.7 | 3,524.0 | 0 |
| 3 | 812.7 | 2,694.3 | −214.5 | 460.7 | 3,753.2 | 0 |
| 4 | 856.3 | 2,882.0 | −228.7 | 460.7 | 3,970.3 | 0 |
| 5 | 886.0 | 3,064.0 | −242.7 | 460.7 | 4,168.0 | 0 |
| 6 | 903.9 | 3,315.1 | −251.1 | 460.7 | 4,428.7 | 0 |
| 7 | 908.2 | 3,665.4 | −259.5 | 460.7 | 4,774.8 | 0 |
| 8 | 910.3 | 4,120.6 | −267.7 | 460.7 | 5,223.8 | 0 |
| 9 | 896.0 | 4,671.9 | −275.7 | 460.7 | 5,753.0 | 0 |
| 10 | 849.8 | 5,281.0 | −283.3 | 460.7 | 6,308.2 | 0 |

## Partition tests

| P | Distress | Americas comp | Two positive | Product flag | GM | GM two-year pass | OCFM | Renewal pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | −6.0% | 0 | 0 | 54.5% | 0 | 7.9% | 0 |
| 2 | 0 | −4.0% | 0 | 0 | 54.5% | 0 | 7.8% | 0 |
| 3 | 0 | −3.0% | 0 | 0 | 55.0% | 0 | 8.1% | 0 |
| 4 | 0 | −2.0% | 0 | 0 | 55.2% | 0 | 8.5% | 0 |
| 5 | 0 | −1.0% | 0 | 0 | 55.5% | 0 | 8.9% | 0 |
| 6 | 0 | −1.0% | 0 | 0 | 55.5% | 0 | 8.9% | 0 |
| 7 | 0 | 0.0% | 0 | 0 | 55.5% | 0 | 8.7% | 0 |
| 8 | 0 | 0.0% | 0 | 0 | 55.3% | 0 | 8.2% | 0 |
| 9 | 0 | 0.5% | 0 | 0 | 55.2% | 0 | 8.0% | 0 |
| 10 | 0 | 1.0% | 1 | 0 | 55.0% | 0 | 8.2% | 0 |

| P | Intl share | Intl comp | Two positive | China/ROW profitable | Intl OI increase | Americas OI decline | Offset | Positive OCF years | Pivot gate | Pivot final | Assigned |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 35.0% | −2.0% | 0 | 1 | 0.0 | 0.0 | 1 | 1 | 0 | 0 | Residual |
| 2 | 38.3% | 2.0% | 0 | 1 | 159.7 | 70.6 | 1 | 2 | 0 | 0 | Residual |
| 3 | 41.1% | 4.0% | 1 | 1 | 310.9 | 121.6 | 1 | 3 | 0 | 0 | Residual |
| 4 | 43.3% | 5.0% | 1 | 1 | 463.8 | 154.8 | 1 | 4 | 0 | 0 | Residual |
| 5 | 45.2% | 5.0% | 1 | 1 | 587.5 | 188.1 | 1 | 5 | 1 | 0 | O2 candidate |
| 6 | 46.8% | 4.0% | 1 | 1 | 703.8 | 179.8 | 1 | 6 | 1 | 0 | O2 candidate |
| 7 | 48.0% | 4.0% | 1 | 1 | 796.0 | 163.1 | 1 | 7 | 1 | 0 | O2 candidate |
| 8 | 48.8% | 3.0% | 1 | 1 | 873.6 | 137.8 | 1 | 8 | 1 | 0 | O2 candidate |
| 9 | 49.3% | 3.0% | 1 | 1 | 934.5 | 103.5 | 1 | 9 | 1 | 0 | O2 candidate |
| 10 | 49.4% | 2.5% | 1 | 1 | 996.2 | 59.9 | 1 | 10 | 1 | 1 | **O2** |

## Terminal and valuation

| Terminal-year item | Value |
|---|---:|
| Revenue | $14,588.3 |
| Gross / operating margin | 55.0% / 16.6% |
| Net income | $1,766.8 |
| D&A / capex | $656.5 / $1,283.8 |
| NWC / ΔNWC | $875.3 / $25.5 |
| Other reinvestment | −$8.5 |
| Net investment | $644.3 |
| Owner cash | $1,122.5 |
| Invested capital | $6,952.5 |
| Reinvestment rate | 36.5% |
| `g / reinvestment rate` | 8.2% |
| Balance-sheet return on new capital | 8.0% |
| Terminal value | $17,903.0 |

| Valuation item | Value |
|---|---:|
| PV of P1–P10 owner cash | $6,345.8 |
| PV of terminal value | $7,377.6 |
| Excess assets | $681.8 |
| Equity value | $14,405.2 |
| Per share | **$130.09** |
| Per share with net borrowing set to zero | **$130.09** |
| At `r−100 bp` / `r+100 bp` | $153.14 / $113.34 |
| P5 ratios held through P10 and terminal | $149.01 |

# O3 — Managed Retreat

Central mechanism: continued brand erosion causes a prolonged Americas contraction and international growth never offsets the loss. The company remains solvent, releases working capital and reduces early capex, but later must reinvest to sustain even 3% terminal growth. P10 owner-cash margin is only 2.7%.

## Period-1 comparison

| Line | O3 P1 | Company guidance | Latest quarter annualized, normalized | Active P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | $10,006.6 | FY26 $10,350–$10,500 | $9,662.5 | None |
| Operating margin | 10.9% | Q3 approximately 6.5%; no comparable 12-month guide | 13.2% | None |
| Capex | $450.3 | FY26 approximately $680–$700 | $598.7 | None |
| D&A | $520.3 | Not provided | $569.3 | None |
| Tax rate | 30.0% | Approximately 30% | 29.6% | None |

Revenue is 4.0% below the guidance midpoint because this path assumes the guided deterioration persists into the following fiscal year. Operating margin is 17.4% below the normalized run rate, and capex is 34.7% below guidance and 24.8% below the run rate, reflecting store-project deferrals and retrenchment.

## Operating and cash-flow schedule

| P | End date | Americas | China | ROW | Revenue | Gross profit | GM | Operating income | OM | Tax | Net income | SBC | D&A | Capex | ΔNWC | Other reinv. | Borrow | Owner cash | OCFM | DF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 6,654.4 | 1,814.0 | 1,538.2 | 10,006.6 | 5,203.4 | 52.0% | 1,092.5 | 10.9% | 327.8 | 764.8 | 70.0 | 520.3 | 450.3 | −157.9 | 44.0 | 0 | 948.8 | 9.5% | .9152 | 868.3 |
| 2 | 2028-11-09 | 6,255.2 | 1,814.0 | 1,522.8 | 9,591.9 | 4,796.0 | 50.0% | 908.3 | 9.5% | 272.5 | 635.8 | 67.1 | 508.4 | 383.7 | −118.7 | 35.0 | 0 | 844.2 | 8.8% | .8375 | 707.0 |
| 3 | 2029-11-09 | 5,942.4 | 1,832.1 | 1,522.8 | 9,297.3 | 4,555.7 | 49.0% | 745.8 | 8.0% | 223.7 | 522.0 | 65.1 | 502.1 | 325.4 | −59.7 | 22.1 | 0 | 736.3 | 7.9% | .7665 | 564.3 |
| 4 | 2030-11-09 | 5,704.7 | 1,850.5 | 1,522.8 | 9,077.9 | 4,357.4 | 48.0% | 687.0 | 7.6% | 199.2 | 487.8 | 63.5 | 490.2 | 290.5 | −26.9 | 20.3 | 0 | 694.1 | 7.6% | .7014 | 486.9 |
| 5 | 2031-11-09 | 5,533.6 | 1,869.0 | 1,538.0 | 8,940.5 | 4,291.5 | 48.0% | 634.4 | 7.1% | 184.0 | 450.4 | 58.1 | 473.8 | 268.2 | −14.2 | 10.0 | 0 | 660.1 | 7.4% | .6419 | 423.8 |
| 6 | 2032-11-09 | 5,422.9 | 1,897.0 | 1,561.1 | 8,881.0 | 4,262.9 | 48.0% | 603.5 | 6.8% | 169.0 | 434.5 | 57.7 | 461.8 | 284.2 | −11.1 | 9.3 | 0 | 613.9 | 6.9% | .5875 | 360.7 |
| 7 | 2033-11-09 | 5,368.7 | 1,934.9 | 1,592.3 | 8,895.9 | 4,314.5 | 48.5% | 578.0 | 6.5% | 161.8 | 416.2 | 53.4 | 444.8 | 338.0 | 9.4 | 8.8 | 0 | 504.7 | 5.7% | .5376 | 271.3 |
| 8 | 2034-11-09 | 5,368.7 | 1,983.3 | 1,632.1 | 8,984.1 | 4,402.2 | 49.0% | 576.9 | 6.4% | 161.5 | 415.4 | 53.9 | 431.2 | 404.3 | 12.2 | −0.4 | 0 | 430.5 | 4.8% | .4920 | 211.8 |
| 9 | 2035-11-09 | 5,422.4 | 2,042.8 | 1,681.1 | 9,146.2 | 4,527.4 | 49.5% | 580.3 | 6.3% | 162.5 | 417.8 | 54.9 | 420.7 | 484.7 | 15.3 | −0.8 | 0 | 339.3 | 3.7% | .4503 | 152.8 |
| 10 | 2036-11-09 | 5,530.8 | 2,104.1 | 1,731.5 | 9,366.4 | 4,683.2 | 50.0% | 604.7 | 6.5% | 169.3 | 435.4 | 56.2 | 412.1 | 580.7 | 18.0 | −1.1 | 0 | 250.0 | 2.7% | .4121 | 103.0 |

## Operating balance sheet

| P | NWC | PP&E | Net lease asset/(liability) | Other net operating assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 550.4 | 2,046.5 | −150.1 | 460.7 | 2,907.5 | 0 |
| 2 | 431.6 | 1,921.8 | −115.1 | 460.7 | 2,699.1 | 0 |
| 3 | 371.9 | 1,745.2 | −93.0 | 460.7 | 2,484.8 | 0 |
| 4 | 345.0 | 1,545.5 | −72.6 | 460.7 | 2,278.5 | 0 |
| 5 | 330.8 | 1,339.8 | −62.6 | 460.7 | 2,068.8 | 0 |
| 6 | 319.7 | 1,162.2 | −53.3 | 460.7 | 1,889.4 | 0 |
| 7 | 329.1 | 1,055.5 | −44.5 | 460.7 | 1,800.9 | 0 |
| 8 | 341.4 | 1,028.5 | −44.9 | 460.7 | 1,785.7 | 0 |
| 9 | 356.7 | 1,092.5 | −45.7 | 460.7 | 1,864.2 | 0 |
| 10 | 374.7 | 1,261.1 | −46.8 | 460.7 | 2,049.7 | 0 |

## Partition tests

| P | Distress | Americas comp | Two positive | Product flag | GM | GM two-year pass | OCFM | Renewal pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | −10.0% | 0 | 0 | 52.0% | 0 | 9.5% | 0 |
| 2 | 0 | −8.0% | 0 | 0 | 50.0% | 0 | 8.8% | 0 |
| 3 | 0 | −7.0% | 0 | 0 | 49.0% | 0 | 7.9% | 0 |
| 4 | 0 | −6.0% | 0 | 0 | 48.0% | 0 | 7.6% | 0 |
| 5 | 0 | −5.0% | 0 | 0 | 48.0% | 0 | 7.4% | 0 |
| 6 | 0 | −4.0% | 0 | 0 | 48.0% | 0 | 6.9% | 0 |
| 7 | 0 | −3.0% | 0 | 0 | 48.5% | 0 | 5.7% | 0 |
| 8 | 0 | −2.0% | 0 | 0 | 49.0% | 0 | 4.8% | 0 |
| 9 | 0 | −1.0% | 0 | 0 | 49.5% | 0 | 3.7% | 0 |
| 10 | 0 | 0.0% | 0 | 0 | 50.0% | 0 | 2.7% | 0 |

| P | Intl share | Intl comp | Two positive | China/ROW profitable | Intl OI increase | Americas OI decline | Offset | Positive OCF years | Pivot gate | Pivot final | Assigned |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 33.5% | −4.0% | 0 | 1 | 0.0 | 0.0 | 1 | 1 | 0 | 0 | O3 |
| 2 | 34.8% | −3.0% | 0 | 1 | −69.5 | 224.9 | 0 | 2 | 0 | 0 | O3 |
| 3 | 36.1% | −2.0% | 0 | 1 | −130.4 | 415.7 | 0 | 3 | 0 | 0 | O3 |
| 4 | 37.2% | −2.0% | 0 | 1 | −158.3 | 522.7 | 0 | 4 | 0 | 0 | O3 |
| 5 | 38.1% | −1.0% | 0 | 1 | −184.7 | 612.2 | 0 | 5 | 0 | 0 | O3 |
| 6 | 38.9% | −1.0% | 0 | 1 | −192.4 | 687.5 | 0 | 6 | 0 | 0 | O3 |
| 7 | 39.7% | 0.0% | 0 | 1 | −197.0 | 750.9 | 0 | 7 | 0 | 0 | O3 |
| 8 | 40.2% | 0.0% | 0 | 1 | −178.7 | 777.8 | 0 | 8 | 0 | 0 | O3 |
| 9 | 40.7% | 1.0% | 0 | 1 | −156.2 | 796.0 | 0 | 9 | 0 | 0 | O3 |
| 10 | 41.0% | 1.0% | 1 | 1 | −133.0 | 778.7 | 0 | 10 | 1 | 0 | **O3** |

O3 reaches the international-share and comp gateway only in P10, but fails the operating-income offset and 8% owner-cash-margin tests. It therefore remains the solvent residual and does not overlap O2.

## Terminal and valuation

| Terminal-year item | Value |
|---|---:|
| Revenue | $9,647.4 |
| Gross / operating margin | 50.0% / 6.5% |
| Net income | $448.5 |
| D&A / capex | $424.5 / $598.1 |
| NWC / ΔNWC | $385.9 / $11.2 |
| Other reinvestment | −$1.4 |
| Net investment | $183.5 |
| Owner cash | $265.0 |
| Invested capital | $2,233.2 |
| Reinvestment rate | 40.9% |
| `g / reinvestment rate` | 7.3% |
| Balance-sheet return on new capital | 7.1% |
| Terminal value | $4,226.0 |

| Valuation item | Value |
|---|---:|
| PV of P1–P10 owner cash | $4,149.9 |
| PV of terminal value | $1,741.5 |
| Excess assets | $681.8 |
| Equity value | $6,573.3 |
| Per share | **$59.36** |
| Per share with net borrowing set to zero | **$59.36** |
| At `r−100 bp` / `r+100 bp` | $65.53 / $54.72 |
| P5 ratios held through P10 and terminal | $85.44 |

# O4 — Financial Restructuring

Central mechanism: an accelerating demand and margin collapse produces negative owner cash, no covenant-supported lender financing, and a restructuring by P2. Remaining operating assets pass to the creditor estate and common recovery is zero as a labeled judgment.

## Period-1 comparison

| Line | O4 P1 | Company guidance | Latest quarter annualized, normalized | Active P1 target/contract |
|---|---:|---:|---:|---|
| Revenue | $9,433.9 | FY26 $10,350–$10,500 | $9,662.5 | None |
| Operating margin | −10.6% | Q3 approximately 6.5%; no comparable 12-month guide | 13.2% | None |
| Capex | $283.0 | FY26 approximately $680–$700 | $598.7 | None |
| D&A | $518.9 | Not provided | $569.3 | None |
| Tax rate | 0% | Approximately 30% on taxable income | 29.6% | None |

Revenue is 9.5% below the guidance midpoint, and capex is 59.0% below guidance and 52.7% below the run rate. These differences are intrinsic to the distress mechanism: projects are cancelled, gross margin collapses through markdowns and deleverage, and no tax benefit is recognized on losses.

## Restructuring schedule

| P | End date | Americas | China | ROW | Revenue | Gross profit | GM | Operating income | OM | Tax | Net income | D&A | Capex | ΔNWC | Other reinv. | Borrow | Owner cash | DF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 6,308.6 | 1,679.8 | 1,445.5 | 9,433.9 | 3,962.2 | 42.0% | −1,004.0 | −10.6% | 0 | −1,004.0 | 518.9 | 283.0 | −330.9 | 99.7 | 0 | −536.9 | .9152 | −491.4 |
| 2 | 2028-11-09 | 4,731.4 | 1,259.8 | 1,084.2 | 7,075.4 | 2,122.6 | 30.0% | −2,192.4 | −31.0% | 0 | −2,192.4 | 424.5 | 70.8 | −377.4 | 94.3 | 0 | −1,555.6 | .8375 | −1,302.8 |
| 3 | 2029-11-09 | 0 | 0 | 0 | 0 | 0 | — | 0 | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | .7665 | 0 |
| 4 | 2030-11-09 | 0 | 0 | 0 | 0 | 0 | — | 0 | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | .7014 | 0 |
| 5 | 2031-11-09 | 0 | 0 | 0 | 0 | 0 | — | 0 | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | .6419 | 0 |
| 6 | 2032-11-09 | 0 | 0 | 0 | 0 | 0 | — | 0 | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | .5875 | 0 |
| 7 | 2033-11-09 | 0 | 0 | 0 | 0 | 0 | — | 0 | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | .5376 | 0 |
| 8 | 2034-11-09 | 0 | 0 | 0 | 0 | 0 | — | 0 | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | .4920 | 0 |
| 9 | 2035-11-09 | 0 | 0 | 0 | 0 | 0 | — | 0 | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | .4503 | 0 |
| 10 | 2036-11-09 | 0 | 0 | 0 | 0 | 0 | — | 0 | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | .4121 | 0 |

P1 invested capital is $2,624.5 million. At the P2 event it is transferred to the creditor estate; the common operating balance sheet is zero thereafter. There is no terminal value.

## Partition tests

| P | Distress | Americas comp | Product | GM | OCFM | Renewal pass | Intl share | Intl comp | China/ROW profitable | Pivot final | Assigned |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0 | −18% | 0 | 42% | −5.7% | 0 | 33.1% | −12% | 0 | 0 | Provisional residual |
| 2 | 1 | −30% | 0 | 30% | −22.0% | 0 | 33.1% | −25% | 0 | 0 | **O4** |
| 3 | 1 | — | 0 | — | — | 0 | — | — | 0 | 0 | O4 |
| 4 | 1 | — | 0 | — | — | 0 | — | — | 0 | 0 | O4 |
| 5 | 1 | — | 0 | — | — | 0 | — | — | 0 | 0 | O4 |
| 6 | 1 | — | 0 | — | — | 0 | — | — | 0 | 0 | O4 |
| 7 | 1 | — | 0 | — | — | 0 | — | — | 0 | 0 | O4 |
| 8 | 1 | — | 0 | — | — | 0 | — | — | 0 | 0 | O4 |
| 9 | 1 | — | 0 | — | — | 0 | — | — | 0 | 0 | O4 |
| 10 | 1 | — | 0 | — | — | 0 | — | — | 0 | 0 | O4 |

Because distress is tested first, no later operating test can reassign this path.

## Valuation

| Valuation item | Value |
|---|---:|
| PV of pre-event owner cash | −$1,794.2 |
| Common recovery | $0 |
| Excess assets added once | $681.8 |
| Unfloored common value | −$1,112.4 |
| Unfloored per share | −$10.05 |
| Reported per share after common-equity floor | **$0.00** |
| With net borrowing set to zero | **$0.00** |
| At `r−100 bp` / `r+100 bp` | $0.00 / $0.00 |

# Owner-cash bridges

Each bridge is net income attributable to common, already after interest and SBC, plus D&A, less capex, working-capital investment and other reinvestment, plus net borrowing.

| Outcome, P1 | Net income | + D&A | − Capex | − ΔNWC | − Other reinvestment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,094.6 | 540.7 | −689.1 | +40.4 | −8.5 | 0 | **978.0** |
| O2 | 1,031.9 | 548.3 | −738.1 | −8.8 | −4.2 | 0 | **829.1** |
| O3 | 764.8 | 520.3 | −450.3 | +157.9 | −44.0 | 0 | **948.8** |
| O4 | −1,004.0 | 518.9 | −283.0 | +330.9 | −99.7 | 0 | **−536.9** |

Rounding explains differences of up to $0.1 million between displayed components and totals.

# Partition confirmation and model checks

The partition remains unchanged from Weigh:

1. Test distress first; any bankruptcy, restructuring, liquidation, distressed sale, missed ordinary obligation, going-concern warning or coercive capital raise assigns O4.
2. If not O4, test the product-renewal conditions at P5 and again at P10; passing assigns O1.
3. If not O1 or O4, test the international-pivot gateway at P5 and full offset/cash tests at P10; passing assigns O2.
4. Every solvent residual is O3.

Cross-cutting macroeconomic, regulatory, tariff, cyber and international shocks are assigned according to their resulting operating path. The precedence eliminates overlap, and O3 absorbs every solvent future failing O1 and O2, making the four outcomes jointly exhaustive.

The calculation script verified:

- probability sum equals exactly 1.000000000;
- every period’s segment revenues sum to consolidated revenue;
- every owner-cash bridge reconciles;
- `L=0` produces zero net borrowing in all periods;
- terminal returns on new capital do not exceed `r`;
- probabilities and outcome definitions remain unchanged from Weigh.

The probability-weighted scenario value is:

\[
0.30(180.93)+0.42(130.09)+0.26(59.36)+0.02(0)
=\mathbf{\$124.35\ per\ share}
\]

This is a probability-weighted representative-path value, not a statistical expectation. This stage creates the first per-share values, so there is no prior model value to record in a change log.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Product Renewal | 30.0% | **$180.93** |
| O2 | International Pivot | 42.0% | **$130.09** |
| O3 | Managed Retreat | 26.0% | **$59.36** |
| O4 | Financial Restructuring | 2.0% | **$0.00** |