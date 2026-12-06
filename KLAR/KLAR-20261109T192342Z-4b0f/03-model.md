**Constants —** `r = 0.0486 + 0.0441 = 0.0927` (9.27%): 4.86% U.S. Treasury nominal 10-year par yield, observed November 6, 2026 ([Treasury, “Daily Treasury Par Yield Curve Rates,” 10 Yr column and 11/06/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)); plus 4.41% Damodaran implied U.S. ERP, November 1, 2026, trailing 12 months with adjusted payout ([Damodaran, “Equity Risk Premiums,” November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)). Valuation date: November 9, 2026. Diluted shares: 379.360221 million. Excess assets: $0. `L = $735m corporate debt / $3,402m operating invested capital = 21.604938%`. Schedules are USD millions except per-share values, users in millions, GMV/user in dollars, and stated percentages. Sources were retrieved November 9, 2026 at 14:12 CST.

All forecast values below are derived representative paths, not sourced forecasts. “Fact” identifies a filing or other primary-source figure; “derived” identifies reproduced arithmetic; “judgment” identifies an assumption. The decimal-arithmetic model, including balance-sheet and owner-cash reconciliation tests, is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261109T192342Z-4b0f/workings/03-model-dcf.ps1).

## Opening balance sheet and timing

The June 30, 2026 operating invested-capital bridge is:

- Net operating financial assets: consumer receivables $9,753 + cash/securities/other financial assets $5,791 − deposits and asset-linked funding $12,690 = $2,854.
- Operating working capital: $1,179 operating assets − $1,674 operating liabilities = $(495).
- PPE and intangibles: $379; goodwill: $664.
- Invested capital: $2,854 − $495 + $379 + $664 = $3,402.
- Corporate debt is senior unsecured bonds $399 + subordinated liabilities $179 + commercial paper $92 + leases $65 = $735. Warehouse, financial-institution, derivative, deposit and securitization funding are tied to operating financial assets and are treated as operating liabilities.

These are facts and derived amounts from Klarna’s [H1 2026 interim report, balance sheet and Notes 4–10](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm), pp. 4 and 10–19. The report identifies the $573 warehouse facility, $372 financial-institution liabilities, $399 senior bonds, $179 subordinated liabilities, $92 commercial paper and $72 derivatives in Note 8; leases are $65 in Note 9.

No balance sheet later than June 30 was available. The model rolls the June balances to November 9 using the FY26 guidance midpoints of $150 billion GMV and $4.12 billion revenue, the June operating ratios, and net fixed assets of $360 million. This produces opening invested capital of $3,499.3 million and opening corporate debt of $756.0 million. The $97.3 million intervening investment and associated cash flows remain inside the opening operating balance sheet; none is counted as a post-valuation receipt or excess cash. Period 1 begins November 10, 2026.

### Period 1 construction

Period 1 covers the twelve months ending November 9, 2027. The revenue allocation is a seasonality judgment informed by management’s statement that Q4 should be its strongest transaction-margin quarter. All cash is valued at the period end.

| Outcome | Nov. 10–Dec. 31, 2026 | Q1 2027 | Q2 2027 | Q3 2027 | Oct. 1–Nov. 9, 2027 | Total |
|---|---:|---:|---:|---:|---:|---:|
| Weight | 17% | 22% | 23% | 25% | 13% | 100% |
| O1 Commerce Network | 867.4 | 1,122.5 | 1,173.5 | 1,275.5 | 663.3 | 5,102.2 |
| O2 Funded Compounder | 822.7 | 1,064.6 | 1,113.0 | 1,209.8 | 629.1 | 4,839.2 |
| O3 Checkout Utility | 727.5 | 941.5 | 984.3 | 1,069.8 | 556.3 | 4,279.4 |
| O4 Regulated Retrenchment | 588.4 | 761.4 | 796.0 | 865.2 | 449.9 | 3,461.0 |
| O5 Capital Break | 515.4 | 667.0 | 697.3 | 758.0 | 394.1 | 3,031.8 |

FY26 guidance is GMV $149–151 billion, revenue $4.08–4.16 billion, TMD $1.62–1.65 billion and adjusted operating income $280–300 million, or 6.9–7.2% of revenue. Management guided Q3 revenue to $940–980 million and said signed PSP launches and large merchants should support Q4. These are facts from Klarna’s [Q2 2026 earnings release, slides 9–10](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/q22026earningsrelease.htm).

The latest-quarter comparisons are derived as follows:

- Revenue excluding the $69 million back-book/forward-flow gain: `(1,042 − 69) × 4 = $3,892m`.
- Adjusted operating margin excluding the gain and related $46 million fair-value cost: `(91 − 69 + 46) / (1,042 − 69) = 6.99%`.
- Capex: `(H1 $16 − Q1 $8) × 4 = $32m`.
- D&A excluding the reconciliation’s impairment/one-off amounts: Q2 $23 × 4 = $92m.
- Reported Q2 tax rate was 66.7%; no credible normalized ex-one-off quarterly rate can be derived because profitable jurisdictions incurred tax while losses elsewhere received no deferred-tax asset.

The underlying Q2 facts are in the [Q2 earnings release, slides 8 and 12 and cash-flow statement](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/q22026earningsrelease.htm). Q1 capex is in the [Q1 2026 earnings release, cash-flow statement](https://www.sec.gov/Archives/edgar/data/2003292/000162828026034877/exhibitno992q126earnings.htm).

| Outcome | Line | Period 1 | FY26 guidance | Q2 annualized, excluding one-off where possible | Period-1 target or signed-contract evidence |
|---|---|---:|---:|---:|---|
| O1 | Revenue | 5,102.2 | 4,080–4,160 | 3,892 | No committed revenue; signed PSP launches and Apple program support the driver path |
| O1 | Adjusted operating margin | 9.24% | 6.9–7.2% | 6.99% | No P1 target |
| O1 | Capex | 61.2 | None | 32 | No target |
| O1 | D&A | 112.2 | None | 92 | No target |
| O1 | Tax rate | 20.0% | None | 66.7% reported; not normalized | No target |
| O2 | Revenue | 4,839.2 | 4,080–4,160 | 3,892 | No committed revenue; signed distribution and offloading capacity condition the path |
| O2 | Adjusted operating margin | 8.38% | 6.9–7.2% | 6.99% | No P1 target |
| O2 | Capex | 53.2 | None | 32 | No target |
| O2 | D&A | 106.5 | None | 92 | No target |
| O2 | Tax rate | 18.0% | None | 66.7% reported; not normalized | No target |
| O3 | Revenue | 4,279.4 | 4,080–4,160 | 3,892 | No committed revenue |
| O3 | Adjusted operating margin | 6.82% | 6.9–7.2% | 6.99% | No P1 target |
| O3 | Capex | 38.5 | None | 32 | No target |
| O3 | D&A | 94.1 | None | 92 | No target |
| O3 | Tax rate | 15.0% | None | 66.7% reported; not normalized | No target |
| O4 | Revenue | 3,461.0 | 4,080–4,160 | 3,892 | Retrenchment mechanism overrides operating target |
| O4 | Adjusted operating margin | 3.76% | 6.9–7.2% | 6.99% | Retrenchment mechanism |
| O4 | Capex | 20.8 | None | 32 | Remediation-only investment judgment |
| O4 | D&A | 83.1 | None | 92 | Existing asset-base runoff |
| O4 | Tax rate | 0% | None | 66.7% reported; not normalized | No benefit recognized on forecast losses |
| O5 | Revenue | 3,031.8 | 4,080–4,160 | 3,892 | Capital/funding-break mechanism |
| O5 | Adjusted operating margin | 1.26% | 6.9–7.2% | 6.99% | Capital/funding-break mechanism |
| O5 | Capex | 15.2 | None | 32 | Essential spending only |
| O5 | D&A | 75.8 | None | 92 | Asset-base runoff |
| O5 | Tax rate | 0% | None | 66.7% reported; not normalized | No benefit recognized on losses |

O1–O3 exceed the FY26 revenue midpoint because P1 is predominantly calendar 2027 rather than FY26. O1 and O2 also exceed the ex-one-off Q2 annualized run rate by more than 10% because their mechanisms assume continued active-user growth, greater spend per consumer, live PSP distribution, membership/card adoption and Apple financing. O4 and O5 are more than 10% below the run rate because forced product contraction and funding withdrawal are their defining mechanisms. Capex and D&A differences reflect each path’s scale and reinvestment state, while tax rates normalize away the unusable Q2 consolidated rate.

## O1 — Commerce Network

Representative mechanism: active consumers rise from 122 million to 234.5 million, GMV reaches $397.8 billion, direct commerce revenue reaches $2.41 billion, and direct products supply 26.9% of TMD at P10. P10 owner cash is 11.1% of revenue, inside the Weigh-stage 8–12% range.

Value is $32.65 per share; with net borrowing set to zero it is $31.62.

| P | End | Users | GMV | Core revenue | Direct revenue | Revenue | TMD | Pre-interest op. | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 136.6 | 176,400.0 | 4,692.2 | 409.9 | 5,102.2 | 2,040.9 | 229.6 | 49.1 | 36.1 | 129.1 |
| 2 | 2028-11-09 | 151.7 | 205,594.2 | 5,407.1 | 606.7 | 6,013.8 | 2,525.8 | 421.0 | 53.3 | 77.2 | 272.4 |
| 3 | 2029-11-09 | 166.8 | 236,330.5 | 6,144.6 | 834.2 | 6,978.8 | 3,070.7 | 697.9 | 56.3 | 141.2 | 479.5 |
| 4 | 2030-11-09 | 180.2 | 265,446.5 | 6,822.0 | 1,081.1 | 7,903.1 | 3,635.4 | 987.9 | 59.0 | 213.6 | 691.5 |
| 5 | 2031-11-09 | 192.8 | 293,968.7 | 7,437.4 | 1,349.6 | 8,787.0 | 4,129.9 | 1,274.1 | 62.0 | 290.9 | 894.8 |
| 6 | 2032-11-09 | 204.4 | 320,955.0 | 7,959.7 | 1,634.9 | 9,594.6 | 4,605.4 | 1,535.1 | 65.1 | 367.5 | 1,073.7 |
| 7 | 2033-11-09 | 214.6 | 345,427.8 | 8,393.9 | 1,931.3 | 10,325.1 | 5,059.3 | 1,755.3 | 66.1 | 422.3 | 1,235.9 |
| 8 | 2034-11-09 | 223.2 | 366,429.8 | 8,794.3 | 2,120.1 | 10,914.4 | 5,457.2 | 1,855.4 | 66.5 | 447.2 | 1,308.9 |
| 9 | 2035-11-09 | 229.9 | 384,216.3 | 9,029.1 | 2,298.6 | 11,327.7 | 5,663.9 | 1,948.4 | 67.1 | 470.3 | 1,377.0 |
| 10 | 2036-11-09 | 234.5 | 397,779.2 | 9,268.3 | 2,414.9 | 11,683.2 | 5,841.6 | 2,009.5 | 67.2 | 485.6 | 1,421.7 |

| P | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Invested capital | Common capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 129.1 | 112.2 | 61.2 | (56.3) | 521.3 | 89.4 | (195.5) | 845.5 | 3,913.4 | 2,842.9 |
| 2 | 272.4 | 126.3 | 78.2 | (70.2) | 475.4 | 77.1 | (7.5) | 922.6 | 4,270.4 | 3,122.8 |
| 3 | 479.5 | 139.6 | 97.7 | (66.4) | 469.4 | 78.0 | 196.4 | 1,000.6 | 4,631.5 | 3,405.9 |
| 4 | 691.5 | 150.2 | 118.5 | (52.9) | 402.7 | 68.8 | 442.0 | 1,069.4 | 4,949.7 | 3,655.3 |
| 5 | 894.8 | 158.2 | 140.6 | (40.0) | 394.6 | 72.8 | 630.7 | 1,142.2 | 5,286.7 | 3,919.5 |
| 6 | 1,073.7 | 172.7 | 163.1 | (24.7) | 213.4 | 38.7 | 933.4 | 1,180.9 | 5,465.7 | 4,059.9 |
| 7 | 1,235.9 | 180.7 | 175.5 | (10.5) | 149.1 | 28.8 | 1,131.3 | 1,209.7 | 5,599.2 | 4,164.5 |
| 8 | 1,308.9 | 185.5 | 191.0 | (47.1) | 90.3 | 10.5 | 1,270.8 | 1,220.2 | 5,647.8 | 4,202.6 |
| 9 | 1,377.0 | 192.6 | 203.9 | (33.1) | 25.1 | 0.7 | 1,374.3 | 1,220.9 | 5,651.2 | 4,205.2 |
| 10 | 1,421.7 | 198.6 | 216.1 | (28.4) | 164.2 | 33.1 | 1,301.6 | 1,254.0 | 5,804.4 | 4,325.4 |

P1 bridge, subject to rounding: `129.1 + 112.2 − 61.2 − (−56.3) − 521.3 + 89.4 = −195.5`.

| P | Capital pass | Retrench pass | Direct TMD share | Owner-cash margin | CET1 buffer, pp | Issuance | P5 lead | O1 final | O2 final |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 13.1% | (3.8)% | 7.0 | 0% | 0 | 0 | 0 |
| 2 | 0 | 0 | 15.6% | (0.1)% | 6.5 | 0% | 0 | 0 | 0 |
| 3 | 0 | 0 | 17.7% | 2.8% | 6.0 | 0% | 0 | 0 | 0 |
| 4 | 0 | 0 | 19.3% | 5.6% | 5.5 | 0% | 0 | 0 | 0 |
| 5 | 0 | 0 | 21.2% | 7.2% | 5.0 | 0% | 1 | 0 | 0 |
| 6 | 0 | 0 | 23.1% | 9.7% | 4.5 | 0% | 0 | 0 | 0 |
| 7 | 0 | 0 | 24.8% | 11.0% | 4.2 | 0% | 0 | 0 | 0 |
| 8 | 0 | 0 | 25.3% | 11.6% | 4.0 | 0% | 0 | 0 | 0 |
| 9 | 0 | 0 | 26.4% | 12.1% | 4.0 | 0% | 0 | 0 | 0 |
| 10 | 0 | 0 | 26.9% | 11.1% | 4.0 | 0% | 0 | 1 | 0 |

Terminal year: revenue $12,033.7; common NI $1,464.5; D&A $204.6; capex $222.6; working-capital investment $(28.0); other reinvestment $176.6; net borrowing $36.0; owner cash $1,333.9; invested capital $5,971.0. Terminal growth is 3.0%; reinvestment rate is 8.9%; `g / reinvestment rate = 33.6%`, and the incremental balance-sheet return is 32.8%.

Valuation: equity PV $12,384.4 million; terminal value at P10 $21,274.7 million; $32.65 per share.

## O2 — Funded Compounder

The core checkout and financing franchise remains dominant. Users reach 212.8 million, GMV $325.1 billion and direct products 16.7% of TMD. Deposit and forward-flow funding contain owner capital needs. P10 owner cash is 8.1% of revenue.

Value is $19.14 per share; with net borrowing set to zero it is $18.71.

| P | End | Users | GMV | Core revenue | Direct revenue | Revenue | TMD | Pre-interest op. | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 134.2 | 169,950.0 | 4,503.7 | 335.5 | 4,839.2 | 1,911.5 | 169.4 | 49.1 | 21.6 | 84.1 |
| 2 | 2028-11-09 | 146.3 | 190,802.9 | 5,018.1 | 409.6 | 5,427.7 | 2,198.2 | 298.5 | 50.5 | 49.6 | 182.1 |
| 3 | 2029-11-09 | 158.0 | 212,249.1 | 5,518.5 | 505.5 | 6,024.0 | 2,500.0 | 451.8 | 50.4 | 84.3 | 299.0 |
| 4 | 2030-11-09 | 169.0 | 232,784.2 | 5,959.3 | 608.5 | 6,567.8 | 2,791.3 | 591.1 | 49.4 | 119.2 | 402.8 |
| 5 | 2031-11-09 | 179.2 | 252,920.0 | 6,373.6 | 716.7 | 7,090.3 | 3,084.3 | 744.5 | 48.8 | 160.0 | 514.4 |
| 6 | 2032-11-09 | 188.1 | 270,877.4 | 6,717.8 | 827.8 | 7,545.6 | 3,320.1 | 867.7 | 48.6 | 196.6 | 599.9 |
| 7 | 2033-11-09 | 195.7 | 287,346.7 | 7,040.0 | 939.2 | 7,979.2 | 3,550.7 | 957.5 | 47.3 | 227.5 | 658.7 |
| 8 | 2034-11-09 | 202.5 | 301,864.9 | 7,274.9 | 1,053.1 | 8,328.0 | 3,747.6 | 1,041.0 | 45.7 | 248.8 | 721.5 |
| 9 | 2035-11-09 | 208.6 | 315,584.7 | 7,479.4 | 1,168.1 | 8,647.5 | 3,934.6 | 1,080.9 | 45.4 | 258.9 | 750.7 |
| 10 | 2036-11-09 | 212.8 | 325,115.3 | 7,607.7 | 1,234.0 | 8,841.7 | 4,067.2 | 1,105.2 | 45.0 | 265.1 | 768.7 |

| P | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Invested capital | Common capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 84.1 | 106.5 | 53.2 | (27.4) | 290.9 | 45.4 | (80.8) | 801.5 | 3,709.7 | 2,683.2 |
| 2 | 182.1 | 116.7 | 65.1 | (53.9) | 222.1 | 25.2 | 90.7 | 826.7 | 3,826.3 | 2,774.7 |
| 3 | 299.0 | 126.5 | 78.3 | (46.3) | 147.3 | 11.4 | 257.6 | 838.1 | 3,879.1 | 2,816.0 |
| 4 | 402.8 | 134.6 | 91.9 | (37.4) | 98.7 | 4.0 | 388.2 | 842.1 | 3,897.7 | 2,830.6 |
| 5 | 514.4 | 141.8 | 106.4 | (39.1) | 124.1 | 10.7 | 475.5 | 852.8 | 3,947.2 | 2,869.4 |
| 6 | 599.9 | 147.1 | 120.7 | (30.4) | 21.1 | (7.7) | 627.9 | 845.1 | 3,911.5 | 2,841.4 |
| 7 | 658.7 | 151.6 | 131.7 | (26.5) | (19.4) | (14.2) | 710.4 | 830.8 | 3,845.5 | 2,789.7 |
| 8 | 721.5 | 154.1 | 141.6 | (16.8) | 4.1 | (5.5) | 741.3 | 825.4 | 3,820.3 | 2,769.9 |
| 9 | 750.7 | 155.7 | 151.3 | (12.7) | (19.7) | (7.9) | 779.5 | 817.4 | 3,783.6 | 2,741.1 |
| 10 | 768.7 | 159.2 | 159.2 | (0.2) | 70.9 | 15.3 | 713.3 | 832.7 | 3,854.2 | 2,796.5 |

P1 bridge: `84.1 + 106.5 − 53.2 − (−27.4) − 290.9 + 45.4 = −80.8`.

| P | Capital pass | Retrench pass | Direct TMD share | Owner-cash margin | CET1 buffer, pp | Issuance | P5 lead | O1 final | O2 final |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 9.7% | (1.7)% | 7.0 | 0% | 0 | 0 | 0 |
| 2 | 0 | 0 | 10.2% | 1.7% | 6.5 | 0% | 0 | 0 | 0 |
| 3 | 0 | 0 | 11.1% | 4.3% | 6.0 | 0% | 0 | 0 | 0 |
| 4 | 0 | 0 | 12.0% | 5.9% | 5.5 | 0% | 0 | 0 | 0 |
| 5 | 0 | 0 | 12.8% | 6.7% | 5.0 | 0% | 0 | 0 | 0 |
| 6 | 0 | 0 | 13.7% | 8.3% | 4.5 | 0% | 0 | 0 | 0 |
| 7 | 0 | 0 | 14.5% | 8.9% | 4.0 | 0% | 0 | 0 | 0 |
| 8 | 0 | 0 | 15.5% | 8.9% | 3.5 | 0% | 0 | 0 | 0 |
| 9 | 0 | 0 | 16.3% | 9.0% | 3.0 | 0% | 0 | 0 | 0 |
| 10 | 0 | 0 | 16.7% | 8.1% | 3.0 | 0% | 0 | 0 | 1 |

Terminal year: revenue $9,107.0; common NI $792.1; D&A and capex each $163.9; working-capital investment $(23.9); other reinvestment $117.6; net borrowing $20.3; owner cash $718.6; invested capital $3,948.0. Terminal growth is 3.0%; reinvestment rate 9.3%; implied return on new capital 32.3%; incremental balance-sheet return 31.9%.

Valuation: equity PV $7,260.6 million; terminal value at P10 $11,461.3 million; $19.14 per share.

## O3 — Checkout Utility

Klarna retains checkout distribution but direct consumer monetization remains modest and funding becomes less capital-efficient. Users reach 169.5 million and GMV $223.5 billion, but P10 owner cash is only 1.3% of revenue. It fails O1 and O2 tests and is assigned to the residual.

Value is $0.28 per share. With net borrowing set to zero the unfloored value is $(0.23), reported as $0.

| P | End | Users | GMV | Core revenue | Direct revenue | Revenue | TMD | Pre-interest op. | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 128.1 | 157,500.0 | 3,984.8 | 294.6 | 4,279.4 | 1,583.4 | 64.2 | 50.7 | 2.0 | (1.3) |
| 2 | 2028-11-09 | 134.5 | 165,375.0 | 4,117.8 | 322.8 | 4,440.6 | 1,643.0 | 88.8 | 51.4 | 6.4 | 17.8 |
| 3 | 2029-11-09 | 139.9 | 172,850.0 | 4,217.5 | 349.7 | 4,567.3 | 1,712.7 | 114.2 | 50.4 | 12.1 | 38.0 |
| 4 | 2030-11-09 | 145.5 | 180,662.8 | 4,317.8 | 378.2 | 4,696.1 | 1,784.5 | 140.9 | 51.1 | 18.8 | 56.8 |
| 5 | 2031-11-09 | 150.6 | 188,855.8 | 4,438.1 | 406.5 | 4,844.7 | 1,841.0 | 169.6 | 52.2 | 25.8 | 77.0 |
| 6 | 2032-11-09 | 155.1 | 196,466.7 | 4,558.0 | 434.3 | 4,992.3 | 1,897.1 | 199.7 | 53.4 | 33.6 | 97.7 |
| 7 | 2033-11-09 | 159.7 | 204,384.3 | 4,639.5 | 463.3 | 5,102.8 | 1,964.6 | 204.1 | 54.8 | 35.8 | 98.2 |
| 8 | 2034-11-09 | 163.7 | 211,588.9 | 4,718.4 | 491.2 | 5,209.6 | 2,031.8 | 218.8 | 56.2 | 39.0 | 108.0 |
| 9 | 2035-11-09 | 167.0 | 217,978.9 | 4,730.1 | 517.7 | 5,247.9 | 2,046.7 | 225.7 | 58.5 | 40.1 | 111.3 |
| 10 | 2036-11-09 | 169.5 | 223,461.0 | 4,759.7 | 542.5 | 5,302.2 | 2,067.8 | 238.6 | 59.6 | 43.0 | 120.1 |

| P | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Invested capital | Common capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1.3) | 94.1 | 38.5 | (8.6) | 166.7 | 22.1 | (81.7) | 778.2 | 3,601.8 | 2,598.7 |
| 2 | 17.8 | 97.7 | 44.4 | (10.5) | 49.7 | (3.0) | 28.8 | 775.1 | 3,587.7 | 2,587.6 |
| 3 | 38.0 | 98.2 | 54.8 | (5.8) | 159.6 | 23.9 | (48.6) | 799.0 | 3,698.1 | 2,674.2 |
| 4 | 56.8 | 101.0 | 65.7 | (5.6) | 174.8 | 29.0 | (48.3) | 827.9 | 3,832.2 | 2,779.3 |
| 5 | 77.0 | 101.7 | 77.5 | (7.2) | 186.5 | 33.5 | (44.5) | 861.4 | 3,987.2 | 2,900.8 |
| 6 | 97.7 | 104.8 | 89.9 | (6.5) | 190.4 | 36.5 | (34.7) | 897.9 | 4,156.1 | 3,033.2 |
| 7 | 98.2 | 104.6 | 97.0 | (1.9) | 188.2 | 38.6 | (41.8) | 936.5 | 4,334.7 | 3,173.2 |
| 8 | 108.0 | 106.8 | 104.2 | 4.1 | 179.5 | 39.1 | (33.9) | 975.6 | 4,515.7 | 3,315.1 |
| 9 | 111.3 | 105.0 | 107.6 | 11.7 | 66.7 | 17.5 | 47.7 | 993.1 | 4,596.7 | 3,378.6 |
| 10 | 120.1 | 106.0 | 111.3 | 5.1 | 56.6 | 14.5 | 67.6 | 1,007.6 | 4,663.7 | 3,431.1 |

P1 bridge: `−1.3 + 94.1 − 38.5 − (−8.6) − 166.7 + 22.1 = −81.7`.

| P | Capital pass | Retrench pass | Direct TMD share | Owner-cash margin | CET1 buffer, pp | Issuance | P5 lead | O1 final | O2 final |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 8.4% | (1.9)% | 6.0 | 0% | 0 | 0 | 0 |
| 2 | 0 | 0 | 8.8% | 0.6% | 5.5 | 0% | 0 | 0 | 0 |
| 3 | 0 | 0 | 9.2% | (1.1)% | 5.0 | 0% | 0 | 0 | 0 |
| 4 | 0 | 0 | 9.5% | (1.0)% | 4.5 | 0% | 0 | 0 | 0 |
| 5 | 0 | 0 | 9.9% | (0.9)% | 4.0 | 0% | 0 | 0 | 0 |
| 6 | 0 | 0 | 10.3% | (0.7)% | 3.5 | 0% | 0 | 0 | 0 |
| 7 | 0 | 0 | 10.6% | (0.8)% | 3.0 | 0% | 0 | 0 | 0 |
| 8 | 0 | 0 | 10.9% | (0.7)% | 2.8 | 0% | 0 | 0 | 0 |
| 9 | 0 | 0 | 11.4% | 0.9% | 2.5 | 0% | 0 | 0 | 0 |
| 10 | 0 | 0 | 11.8% | 1.3% | 2.5 | 0% | 0 | 0 | 0 |

Terminal year: revenue $5,434.7; common NI $123.6; D&A $108.7; capex $114.1; working-capital investment $(13.3); other reinvestment $110.0; net borrowing $22.1; owner cash $43.5; invested capital $4,765.9. Terminal growth is 2.5%; reinvestment rate is 64.8%; implied return on new capital is 3.9%, and incremental balance-sheet return is 4.3%, both below `r`.

Valuation: equity PV $104.5 million; terminal value at P10 $643.0 million; $0.28 per share.

## O4 — Regulated Retrenchment

A regulator, funding partner or credit constraint forces material product/geographic contraction. Revenue falls below $2.4 billion before stabilizing, operating funding falls to 55% of modeled financial assets, and common owners supply the shortfall. P10 owner cash is −2.2% of revenue, within the Weigh-stage −4% to 2% range.

Unfloored value is $(8.34) per share; the common-equity floor produces $0. With net borrowing set to zero the unfloored value is $(8.67), also reported as $0.

| P | End | Users | GMV | Core revenue | Direct revenue | Revenue | TMD | Pre-interest op. | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 119.6 | 141,120.0 | 3,245.8 | 215.2 | 3,461.0 | 1,038.3 | (138.4) | 56.7 | 0 | (205.5) |
| 2 | 2028-11-09 | 113.6 | 128,701.4 | 2,844.3 | 181.7 | 3,026.0 | 756.5 | (242.1) | 68.2 | 0 | (319.4) |
| 3 | 2029-11-09 | 106.8 | 118,559.8 | 2,513.5 | 160.2 | 2,673.6 | 588.2 | (320.8) | 88.0 | 0 | (416.9) |
| 4 | 2030-11-09 | 102.5 | 113,817.4 | 2,310.5 | 153.7 | 2,464.2 | 616.1 | (246.4) | 92.9 | 0 | (346.7) |
| 5 | 2031-11-09 | 100.4 | 112,656.4 | 2,230.6 | 150.7 | 2,381.3 | 666.8 | (166.7) | 90.4 | 0 | (264.2) |
| 6 | 2032-11-09 | 100.4 | 113,783.0 | 2,218.8 | 150.7 | 2,369.4 | 710.8 | (118.5) | 88.2 | 0 | (213.8) |
| 7 | 2033-11-09 | 101.5 | 116,070.0 | 2,240.2 | 162.3 | 2,402.5 | 744.8 | (96.1) | 83.7 | 0 | (187.0) |
| 8 | 2034-11-09 | 103.0 | 118,989.2 | 2,272.7 | 164.8 | 2,437.5 | 780.0 | 0 | 80.6 | 0 | (87.9) |
| 9 | 2035-11-09 | 104.5 | 121,981.8 | 2,293.3 | 167.2 | 2,460.5 | 812.0 | 24.6 | 81.4 | 0 | (64.2) |
| 10 | 2036-11-09 | 105.6 | 123,817.6 | 2,290.6 | 168.9 | 2,459.5 | 836.2 | 49.2 | 82.3 | 0 | (40.5) |

| P | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Invested capital | Common capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (205.5) | 83.1 | 20.8 | 158.8 | 118.2 | 46.4 | (373.9) | 802.4 | 3,714.1 | 2,686.7 |
| 2 | (319.4) | 75.7 | 15.1 | 104.0 | 530.1 | 123.9 | (769.0) | 926.3 | 4,287.6 | 3,136.3 |
| 3 | (416.9) | 72.2 | 13.4 | 81.7 | 465.7 | 105.5 | (799.8) | 1,031.9 | 4,776.1 | 3,519.3 |
| 4 | (346.7) | 69.0 | 17.2 | 37.2 | 160.4 | 31.5 | (461.0) | 1,063.4 | 4,922.0 | 3,633.6 |
| 5 | (264.2) | 66.7 | 23.8 | 4.1 | 221.3 | 39.4 | (407.4) | 1,102.8 | 5,104.6 | 3,776.8 |
| 6 | (213.8) | 64.0 | 30.8 | 0.6 | 90.7 | 12.5 | (259.3) | 1,115.4 | 5,162.7 | 3,822.3 |
| 7 | (187.0) | 62.5 | 38.4 | (1.7) | 192.5 | 36.0 | (317.7) | 1,151.4 | 5,329.5 | 3,953.1 |
| 8 | (87.9) | 60.9 | 48.7 | (1.7) | 69.7 | 12.1 | (131.6) | 1,163.5 | 5,385.3 | 3,996.8 |
| 9 | (64.2) | 61.5 | 56.6 | (1.2) | 63.1 | 12.3 | (108.9) | 1,175.8 | 5,442.3 | 4,041.5 |
| 10 | (40.5) | 61.5 | 63.9 | 0 | 16.0 | 4.0 | (55.0) | 1,179.8 | 5,460.8 | 4,056.0 |

P1 bridge: `−205.5 + 83.1 − 20.8 − 158.8 − 118.2 + 46.4 = −373.9`.

| P | Capital pass | Retrench pass | Direct TMD share | Owner-cash margin | CET1 buffer, pp | Issuance | P5 lead | O1 final | O2 final |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 7.3% | (10.8)% | 5.0 | 0% | 0 | 0 | 0 |
| 2 | 0 | 1 | 8.4% | (25.4)% | 3.0 | 0% | 0 | 0 | 0 |
| 3 | 0 | 1 | 9.5% | (29.9)% | 1.0 | 5% | 0 | 0 | 0 |
| 4 | 0 | 1 | 8.7% | (18.7)% | 1.0 | 10% | 0 | 0 | 0 |
| 5 | 0 | 1 | 7.9% | (17.1)% | 1.5 | 15% | 0 | 0 | 0 |
| 6 | 0 | 1 | 7.4% | (10.9)% | 2.0 | 15% | 0 | 0 | 0 |
| 7 | 0 | 1 | 7.6% | (13.2)% | 2.2 | 15% | 0 | 0 | 0 |
| 8 | 0 | 1 | 7.4% | (5.4)% | 2.5 | 15% | 0 | 0 | 0 |
| 9 | 0 | 1 | 7.2% | (4.4)% | 2.5 | 15% | 0 | 0 | 0 |
| 10 | 0 | 1 | 7.1% | (2.2)% | 2.5 | 15% | 0 | 0 | 0 |

Terminal year: revenue $2,496.4; common NI $(40.1); D&A $62.4; capex $64.9; working-capital investment $(1.8); other reinvestment $73.6; net borrowing $16.0; owner cash $(98.4); invested capital $5,535.0. Terminal growth is 1.5%. The mechanical reinvestment rate is −145.0% and `g/reinvestment` is −1.0%; neither is economically meaningful while common income remains negative. Incremental balance-sheet return is 0.6%.

Valuation: equity PV $(3,165.5) million; terminal value at P10 $(1,266.0) million; unfloored $(8.34), reported $0 per share.

## O5 — Capital Break

The path assumes funding withdrawal, CET1 deterioration and more than 20% emergency issuance culminate in a formal capital event at P3. P1 and P2 owner shortfalls are funded by common owners. At P3, operating runoff belongs to the resolution estate and common recovery is zero.

The zero-recovery judgment is supported by the creditor hierarchy: Klarna’s Tier 2 instruments are senior to CET1 and AT1 but junior to depositors and unsubordinated liabilities ([Klarna 2025 Form 20-F, Note 16, pp. F-40–F-41](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm)). The model’s unfloored value is $(4.40) per share; the reported value is $0. With no net borrowing, unfloored value is $(5.09), also floored at $0.

| P | End | Users | GMV | Core revenue | Direct revenue | Revenue | TMD | Pre-interest op. | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 115.9 | 131,100.0 | 2,858.0 | 173.9 | 3,031.8 | 848.9 | (242.5) | 68.0 | 0 | (319.7) |
| 2 | 2028-11-09 | 98.5 | 98,062.8 | 1,774.9 | 98.5 | 1,873.5 | 337.2 | (299.8) | 117.9 | 0 | (423.2) |
| 3 | 2029-11-09 | 69.0 | 54,915.2 | 713.9 | 34.5 | 748.4 | 37.4 | (224.5) | 192.9 | 0 | (419.7) |
| 4–10 | 2030–2036 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

| P | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Common receipt | Debt | Invested capital | Common capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (319.7) | 75.8 | 15.2 | 262.4 | 845.6 | 226.3 | (1,140.7) | 982.3 | 4,546.7 | 3,339.4 |
| 2 | (423.2) | 56.2 | 5.6 | 186.3 | 278.2 | 89.4 | (747.8) | 1,071.7 | 4,960.7 | 3,663.9 |
| 3 | (419.7) | 29.9 | 1.5 | 93.6 | (1,515.2) | (313.3) | 0 recovery | 758.5 | 3,510.7 | 2,527.2 |
| 4–10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — | — | — |

P1 operating bridge: `−319.7 + 75.8 − 15.2 − 262.4 − 845.6 + 226.3 = −1,140.7`. At P3 the operating bridge is replaced by the resolution waterfall.

| P | Capital pass | Retrench pass | Direct TMD share | Owner-cash/common-receipt margin | CET1 buffer, pp | Issuance |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 5.1% | (37.6)% | 3.0 | 0% |
| 2 | 0 | 1 | 7.3% | (39.9)% | 0.0 | 10% |
| 3 | 1 | 1 | 23.0% | 0% recovery | (5.0) | 25% |
| 4–10 | 1 | 1 | 0% | 0% | (5.0) | 25% |

O5 also meets the retrenchment condition, but capital break is tested first and is absorbing, so there is no overlap under the partition priority.

Valuation: equity PV $(1,670.3) million; no terminal value; unfloored $(4.40), reported $0 per share.

## Assumption register and justifications

Klarna reports one operating segment, so “core” and “direct” are model product-driver decompositions rather than reported segments. Core revenue equals GMV multiplied by transaction/service, interest and normal-course sale-gain take rates. Direct revenue equals active users multiplied by modeled direct ARPU for memberships, card, advertising and commerce services.

| Assumption | Values and outcomes | Evidence | Status and uncertainty |
|---|---|---|---|
| Active users and GMV/user | O1 growth fades from 12%/5% to 2%/1.5%; O2 10%/3% to 2%/1%; O3 5%/0% to 1.5%/1%; O4 contracts before stabilization; O5 collapses | Q2 had 120m active users, $36.6bn GMV and 18% GMV growth; Fair Financing grew 82% | Judgment; user engagement and product mix are central uncertainties |
| Core take rates | Combined P1 core rates: O1 2.66%, O2 2.65%, O3 2.53%, O4 2.30%, O5 2.18%; generally fade thereafter | FY26 reported take guidance 2.74–2.75%, 2.84–2.85% excluding accounting presentation change | Judgment derived around guidance and outcome mechanisms |
| Direct ARPU | O1 $3.00→$10.30; O2 $2.50→$5.80; O3 $2.30→$3.20; O4 $1.80→$1.60 | Advertising was $190m in 2025; Q2 memberships reached 2m and subscription revenue grew more than 600% | Judgment; company does not disclose combined direct-product revenue |
| TMD margin | O1 40%→50%; O2 39.5%→46%; O3 37%→39%; O4 30%→34%; O5 28%→5% | Q2 TMD was $446m, 42.8% of revenue; mature ex-U.S. markets approximately 60% | Derived judgment, outcome-specific |
| Pre-interest operating margin | O1 4.5%→17.2%; O2 3.5%→12.5%; O3 1.5%→4.5%; O4 −4%→2%; O5 −8%, −16%, −30% | Q2 reported operating margin 2.6% and adjusted margin 8.7%; adjusted margin excludes D&A, SBC and restructuring | Judgment; deposit/securitization funding costs remain inside operating margin |
| D&A/capex | O1 2.2%/1.2% of revenue to 1.7%/1.85%; O2 2.2%/1.1% to 1.8%/1.8%; O3 2.2%/0.9% to 2.0%/2.1%; O4 2.4%/0.6% to 2.5%/2.6% | Filed D&A ratios: 8.51%, 9.97%, 6.72%, 3.56%, 2.28% for 2022–TTM; capex: 5.51%, 3.73%, 1.60%, 0.85%, 0.79% | Derived from filings; future ratios are judgments |
| SBC | Remains an expense; no add-back. Ratios fade O1 3.2%→2.0%, O2 3.4%→2.3%, O3 3.8%→3.0%, O4 4.0%→3.5% | Filed SBC/revenue: 2.94%, 1.89%, 3.27%, 4.47%, 3.44% for 2022–TTM | Judgment; expense is embedded in pre-interest operating profit |
| Working capital | Balance ratio moves from −12.26% opening to O1 −8%, O2 −9%, O3 −10%, O4 −5% | Historical annual investment/revenue was 26.3%, −8.0%, −4.3%, 4.9%, and TTM 8.0%, showing volatility | Judgment; model rolls the balance, not a fixed cash-flow ratio |
| Receivable duration | Approximately 25 days opening; O1 reaches 30, O2 23, O3 24, O4 22 | June credit assets $9,753m against TTM GMV $141,696m derive 25.123 days; 2025 contractual WAL was 39 days | Derived balance-sheet duration; off-balance-sheet sales explain the difference from contractual WAL |
| Operating funding | Opening 81.64% of modeled financial assets; P10 O1/O2 86%, O3 78%, O4 55% | Deposits funded 90% of lending in 2025; Q2 forward-flow SPVs held $3.9bn sold receivables; German agreement commits up to €900m over 24 months; July SRT transferred risk on $518m | Judgment applied to asset-linked liabilities; funding cost remains in margin |
| Corporate borrowing share | `L=21.604938%` for every path until O5 resolution | User policy and opening operating balance sheet | Derived; no filing evidence supports a different corporate-debt share by operating outcome |
| Corporate refinancing rates | O1/O2 6.5%→5.5%; O3 6.7%→6.0%; O4 7.5% stressed path; O5 9%→18% | Senior notes mature 2026–28 and pay STIBOR +1.6% to +2.5%; H1 commercial paper issued at 2.20–2.71% | Judgment incorporating longer-term/refinancing spread; interest is charged to opening debt each period |
| NCI claim | 0.3% of revenue | H1 NCI was $11m; AT1 coupons were $5m per quarter and AT1 is reported as NCI | Judgment approximating AT1/NCI claims |
| Tax | Profitable paths rise toward 24–25%; losses receive no benefit | Q2 effective rate 66.7% arose because profitable jurisdictions incurred tax while losses elsewhere lacked recognized DTAs; 2025–23 tax note shows unstable consolidated rates | Judgment based on jurisdictional normalization |
| Terminal growth | O1/O2 3.0%, O3 2.5%, O4 1.5%; O5 none | Nominal mature-business judgments; not inferred from market price | Judgment |
| Shares and issuance | 379.360221m held constant; no buyback accretion | 379.160066m June shares plus 0.200155m Q2 incremental dilution, [H1 report Notes 13 and 17](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm) | Derived; conditional out-of-the-money instruments excluded as in Research |
| Excess assets | Zero | Liquid balances support deposits, regulatory liquidity, operating credit and settlement activity; mandatory and pledged amounts are unavailable | Research-stage judgment |
| Google award | Excluded from all outcomes | First-instance $2.1bn judgment is appealed, contingent, subject to litigation-funder/former-owner shares and tax, and was not recognized | Fact from [H1 report Note 18, pp. 29–30](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm) |
| O5 common recovery | Zero at P3 | Deposits, unsecured debt, Tier 2 and AT1/CET1 hierarchy leave common last in a capital-break resolution | Judgment supported by contractual hierarchy |

The July SRT and Apple program are documented in [Klarna’s H1 interim report, Note 18](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm). Apple’s program runs 12–36 months and pays Klarna a partner fee, but no volume or revenue commitment is disclosed. Consequently, neither agreement is inserted as contracted revenue.

## Terminal and valuation sensitivities

P10 revenue growth has faded to 3.1% for O1, 2.2% for O2, 1.0% for O3 and approximately zero for O4—each within roughly two percentage points of terminal growth.

O1 and O2 produce returns on new capital above `r`. The support is limited to the structural moats previously classified in Research:

- Klarna’s Swedish/EEA banking and regulatory standing permits consumer deposits and passported services.
- Deposit funding is protected by the banking licence and deposit-guarantee framework and historically funded 90% of lending at a 2.4% average cost.
- Proprietary transaction and repayment data from approximately 3.4 million daily transactions improve real-time underwriting.

The supporting facts appear in the [2025 Form 20-F, pp. 151, 157 and 199](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm). These advantages can erode through regulatory intervention, deposit repricing or flight, rival data accumulation, underwriting failure, and customer substitution. O3’s terminal return is below `r`; O4 remains loss-making. No excess return rests on brand, market size, management quality or an unprotected product claim.

| Outcome | `r − 100bp` | Base `r` | `r + 100bp` | P5 ratios held through terminal | Net borrowing zero | Unfloored zero-borrow value |
|---|---:|---:|---:|---:|---:|---:|
| O1 Commerce Network | $40.36 | $32.65 | $27.10 | $28.28 | $31.62 | $31.62 |
| O2 Funded Compounder | $23.36 | $19.14 | $16.09 | $16.69 | $18.71 | $18.71 |
| O3 Checkout Utility | $0.47 | $0.28 | $0.14 | $0.45 | $0.00 | $(0.23) |
| O4 Regulated Retrenchment | $0.00 | $0.00 | $0.00 | $0.00 | $0.00 | $(8.67) |
| O5 Capital Break | $0.00 | $0.00 | $0.00 | $0.00 | $0.00 | $(5.09) |

The P5-ratio sensitivity retains the modeled revenue-driver fade but holds P5 take, operating, reinvestment, funding and working-capital ratios thereafter. The rate sensitivities change only `r`; operating paths and terminal growth remain unchanged.

## Partition reconciliation

Tests are applied in this order to the complete path:

1. O5 if a capital break, resolution, payment default, coercive restructuring, distressed sale, uncured CET1 breach or more than 20% formal restoration dilution occurs.
2. O4 if no O5 and a binding regulator/credit/funding/partner constraint forces a material exit or sustained owner-cash impairment and contraction.
3. O1 if no earlier condition and, at P10, direct products are at least 25% of average P9–P10 TMD, average P8–P10 owner-cash margin is at least 5%, and post-P3 issuance does not exceed 10%.
4. O2 if O1 fails, average P8–P10 owner-cash margin is at least 4%, CET1 buffer is at least two percentage points at P9 and P10, and issuance is at most 10%.
5. O3 is the residual.

O1 passes its final test; O2 passes the O2 test but not O1; O3 fails both and is the residual; O4 passes retrenchment beginning P2; O5 passes capital break at P3. O5’s simultaneous retrenchment flag creates no overlap because capital break is tested first and is absorbing. Together the paths cover every future under the Weigh-stage rule.

No new primary evidence contradicts an outcome or its probability, so all probabilities are retained. The probability sum is exactly 1.000000000. The probability-weighted scenario value is **$12.25 per share**; it is a scenario value, not a market-implied or statistical expectation. Change log: none—this stage calculates the outcomes’ first per-share values without changing their definitions or probabilities.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Commerce Network | 15% | $32.65 |
| O2 | Funded Compounder | 38% | $19.14 |
| O3 | Checkout Utility | 30% | $0.28 |
| O4 | Regulated Retrenchment | 14% | $0.00 |
| O5 | Capital Break | 3% | $0.00 |