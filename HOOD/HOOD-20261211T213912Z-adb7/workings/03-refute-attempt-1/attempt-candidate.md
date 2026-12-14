# Robinhood Markets refutation

**Corrected fair value as of December 11, 2026 is $30.41 per Nasdaq Class A share**, up from $30.39. An independent rebuild reproduced the original six values. I then corrected operating-cash interest, refinancing interest, one trading-volume input, and the placement of a one-point probability adjustment. The six operating paths still cover the evidence.

## Findings

I rebuilt the model from the stated drivers and reported history before opening outside analyst work. The rebuild matched the original period cash flows, explicit present values, terminal values, and period-8 ratio-freeze results to the precision tested. The corrected run reconciles the owner cash flow identity and the balance sheet in all 50 going-concern periods. All sources cited below were retrieved December 11, 2026. [Independent PowerShell reconstruction](/C:/Users/Dylan/projects/company-reports/HOOD/HOOD-20261211T213912Z-adb7/workings/03-refute-audit.ps1)

**Starting figures and timing.** The filed quarters reproduce trailing revenue of **$5.082 billion**, operating income of **$2.320 billion**, and common net income of **$1.984 billion**. The latest official 10-year nominal par observation I could verify was **4.93% on December 10**. Damodaran’s **December 1** trailing-12-month adjusted-payout premium was **4.62%**, giving \(r=9.55\%\). September parent financing debt of $2.172 billion divided by $10.537 billion of invested capital gives \(L=20.6130777\%\). The share roll-forward starts at 900.491 million Class A and B shares on the October 21 cover date and adds estimated net dilution to reach **912.225 million Class A equivalents**. The **$1.613 billion** excess-asset estimate retains $4.500 billion of operating liquidity, adds $384 million of fund stakes, and deducts $100 million of disclosed subsequent repurchases. A December parent cash bridge and point-in-time diluted count remain unavailable. The preliminary buyback update says repurchases exceeded $100 million. [Robinhood Q3 Form 10-Q, cover, balance sheet, Notes 4, 11 and 14](https://investors.robinhood.com/static-files/466e36e8-49f5-42be-ba40-e32c0e3fff7c) · [Robinhood FY2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1783879/000178387926000023/hood-20251231.htm) · [Robinhood November repurchase update, p. 1](https://investors.robinhood.com/static-files/13e8fd24-c586-4e2d-93fc-877e9383a5b8#page=1) · [Treasury December nominal par curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612) · [Federal Reserve H.15, 10-year row and note 9](https://www.federalreserve.gov/releases/h15/) · [Damodaran, December implied ERP](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

**First period and cycle.** Period 1 combines 20 days of Q4 2026 and 345 days of 2027. The corrected Q4 bridge is **$1.38815 billion** of revenue against **$1.424 billion** in Q3. October and November event volume supports the stronger event run rate, while the corresponding crypto volumes support the lower crypto run rate. The expense bridge gives **$2.712 billion** for FY2026 on the company’s adjusted expense-plus-SBC basis, inside its **$2.675–$2.750 billion** range. November’s December 10 release was already reflected in the forecast. The P2 trough cuts options volume about 25% and crypto volume about 51% across the going concerns, with additional routing pressure in O5. The depth has historical anchors. Its exact placement in P2 remains a modeling judgment. [Robinhood Q3 results, Financial Outlook and reconciliation](https://investors.robinhood.com/news-releases/news-release-details/robinhood-reports-third-quarter-2026-results) · [Robinhood October Operating Data, total trading volumes](https://investors.robinhood.com/static-files/25cdc600-ea94-4cb6-87a5-717e1d4c3112#page=2) · [Robinhood November Operating Data, pp. 1–2](https://investors.robinhood.com/static-files/be628ecb-5488-4f6d-807a-583d29ec27c7) · [Robinhood FY2022 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/1783879/000178387923000045/hood-20221231.htm) · [Coinbase FY2023 Form 10-K, trading volumes and transaction revenue](https://www.sec.gov/Archives/edgar/data/1679788/000167978824000022/coin-20231231.htm)

**Outcomes and moats.** Capital failure and a U.S. routing reset take precedence. The remaining four paths arise from two distinct questions, whether sports contracts retain broad access and whether customers consolidate their primary investment balances at Robinhood. The routing precedent and the clearing stress case support keeping separate low-probability outcomes. Webull’s five-year holding requirement and competing IRA match rule out a Robinhood-specific barrier from that mechanism. The contractual retention and expense still belong in the forecast. The Treasury appointment gives Robinhood initial access to the Trump Accounts distribution channel. The available appointment and customer terms establish launch access and leave renewal economics uncertain. Each outcome therefore keeps \(R=r\). [SEC Order Competition Rule withdrawal](https://www.sec.gov/rules-regulations/2025/06/order-competition-rule) · [EU Regulation 2024/791, Article 39a](https://eur-lex.europa.eu/eli/reg/2024/791/oj) · [House Financial Services Committee, *GameStopped*, clearing collateral findings](https://democrats-financialservices.house.gov/uploadedfiles/6.22_hfsc_gs.report_hmsmeetbp.irm.nlrf.pdf) · [Robinhood IRA Match FAQ, transfer and withdrawal terms](https://robinhood.com/us/en/support/articles/ira-match-faq/) · [Webull Premium Benefits, IRA match terms](https://www.webull.com/help/faq/11063-Benefits-with-Premium) · [Treasury BNY designation and Robinhood launch role](https://home.treasury.gov/news/press-releases/sb0433/) · [Robinhood Trump Account customer agreement, successor terms](https://cdn.robinhood.com/assets/robinhood/legal/trump_account_customer_agreement.pdf)

**Legal exposures.** The Supreme Court granted review on November 13 in *Robinhood Markets v. Sodha* on a limited Section 11 omissions question. The grant belongs in the going-concern legal risks. The record leaves liability and damages unresolved, so it supplies no defensible cash charge. The December 1 SEC order concerns administration of the existing Fair Fund. For sports access, the opposing appellate preliminary-relief decisions and the CFTC’s final rule preserve both durable access and durable restriction as live paths. The rule takes effect February 8, 2027. I found no other valuation-changing release or filing after the valuation cut-off in the sources available on December 11. [Supreme Court docket 25-944, November 13 and 25 entries](https://www.supremecourt.gov/docket/docketfiles/html/public/25-944.html) · [Robinhood Q3 Form 10-Q, Note 16](https://investors.robinhood.com/static-files/466e36e8-49f5-42be-ba40-e32c0e3fff7c#page=52) · [SEC Release 34-107018](https://www.sec.gov/files/litigation/admin/2026/34-107018.pdf) · [Third Circuit, *Flaherty*, conclusion](https://www2.ca3.uscourts.gov/opinarch/251922p.pdf) · [Ninth Circuit, *Assad*, conclusion](https://cdn.ca9.uscourts.gov/datastore/opinions/2026/08/28/25-7516.pdf) · [Federal Register, CFTC final rule, dates and §40.11](https://www.govinfo.gov/content/pkg/FR-2026-12-09/pdf/2026-25000.pdf#page=1) · [Robinhood SEC filing index](https://investors.robinhood.com/financials/sec-filings)

## Corrections and recheck

- **F1. Operating-cash interest.** The original O1 P1 interest calculation used a synthetic average cash balance of about $4.549 billion. Its own opening and closing operating balances average $4.683 billion. I used the average of the modeled balances in each year, including the $250 million P2 liquidity buffer when active. The correction flows through revenue, taxes, reinvestment, and borrowing. [Independent reconstruction, cash and interest calculations](/C:/Users/Dylan/projects/company-reports/HOOD/HOOD-20261211T213912Z-adb7/workings/03-refute-audit.ps1)
- **F2. Refinancing reserve.** In O4 and O5 the P2 balance sheet sets aside about $32 million and $74 million, respectively, for convertible repayment. The prior model charged 71 days of refinancing expense on the full $2.200 billion. The correction applies the reserve at the October 1, 2029 maturity and charges interest on the refinanced balance. [Robinhood Q3 Form 10-Q, Note 11, convertible notes](https://investors.robinhood.com/static-files/466e36e8-49f5-42be-ba40-e32c0e3fff7c) · [Independent reconstruction, financing schedule](/C:/Users/Dylan/projects/company-reports/HOOD/HOOD-20261211T213912Z-adb7/workings/03-refute-audit.ps1)
- **F3. October equity volume.** The prior calculation used the $325 billion release headline. I used the $325.5 billion trading-table observation, consistent with the precision of the other monthly inputs. It adds $60,500 to the Q4 revenue bridge and about $13,152 to each P1 revenue forecast. [Robinhood October Operating Data, equity row](https://investors.robinhood.com/static-files/25cdc600-ea94-4cb6-87a5-717e1d4c3112#page=2)
- **F6. Probability increments.** The 14% Secondary Brokerage weight carried the one-point offset for capital failure. Moving one point from Routing Reset to Secondary Brokerage puts the ordinary outcomes on five-point increments and keeps the finer weights within the two uncommon outcomes. This is the smallest change that satisfies the probability rule while retaining 1% for capital failure. The probability of broad sports access conditional on solvency and ordinary routing economics remains about 63%. [Original research, Outcomes](/C:/Users/Dylan/projects/company-reports/HOOD/HOOD-20261211T213912Z-adb7/01-research.md) · [Probability and JSON recheck](/C:/Users/Dylan/projects/company-reports/HOOD/HOOD-20261211T213912Z-adb7/workings/03-refute-recheck.ps1)

The owner cash calculation expenses SBC, deducts working-capital and other investment, and nets asset-matched funding against its operating asset. The O3 P4 shortfall of **$148 million** is financed by existing owners under the fixed-share convention. O1’s P2 owner cash is higher despite lower earnings because working capital releases about **$360 million**, followed by **$2.285 billion** of reinvestment in P3. P5-to-P10 incremental operating profit per added dollar of revenue is **$0.46, $0.32, $0.38, $0.05 and $0.24** in O1 through O5. Slower fee and spread yields absorb most of O4’s incremental scale benefit. The capped-call and principal repayment treatment remains a model assumption. [Robinhood Q3 Form 10-Q, Notes 7, 11 and 14](https://investors.robinhood.com/static-files/466e36e8-49f5-42be-ba40-e32c0e3fff7c) · [Revised detailed schedules](/C:/Users/Dylan/projects/company-reports/HOOD/HOOD-20261211T213912Z-adb7/workings/03-refute-revised-schedules.md)

All P5 and P10 revenues are inside the 25% tolerance. P10 growth runs from **4.24% to 5.19%**, within two percentage points of \(g=3.25\%\). The P8 freeze was rebuilt using each outcome’s operating margin, D&A, capex and working-capital ratios. Terminal reinvestment uses **34.0314% of terminal NOPAT**. The prior FY2025 **18.5%** return uses average book equity as a capital proxy and reflects a strong trading year. It supplies no incremental-return benchmark for a higher \(R\). O6’s modeled residual is **−$0.6128 per share**, floored at zero. [Robinhood FY2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1783879/000178387926000023/hood-20251231.htm) · [Independent model recheck](/C:/Users/Dylan/projects/company-reports/HOOD/HOOD-20261211T213912Z-adb7/workings/03-refute-audit.ps1)

### Revised schedules

USD billions. Periods end December 11 of 2027 through 2036. Each cell gives **revenue / common net income / owner cash flow**.

| Period | O1 | O2 | O3 | O4 | O5 |
|---:|---:|---:|---:|---:|---:|
| 1 | 6.167 / 2.153 / 1.383 | 6.080 / 2.117 / 1.557 | 6.119 / 2.135 / 1.421 | 6.027 / 2.092 / 1.600 | 6.027 / 2.093 / 1.600 |
| 2 | 4.888 / 1.408 / 1.692 | 4.741 / 1.346 / 1.845 | 4.663 / 1.303 / 1.664 | 4.506 / 1.235 / 1.850 | 3.830 / 0.862 / 1.639 |
| 3 | 6.675 / 2.224 / 0.387 | 5.921 / 1.890 / 1.423 | 5.738 / 1.780 / 0.338 | 4.925 / 1.435 / 1.306 | 4.362 / 1.118 / 0.945 |
| 4 | 8.522 / 2.801 / 0.223 | 6.974 / 2.155 / 0.980 | 7.133 / 2.137 / −0.148 | 5.441 / 1.475 / 0.718 | 4.983 / 1.215 / 0.190 |
| 5 | 10.263 / 3.415 / 0.864 | 7.955 / 2.475 / 1.318 | 8.456 / 2.550 / 0.284 | 5.899 / 1.580 / 0.832 | 5.582 / 1.388 / 0.372 |
| 6 | 11.781 / 3.929 / 0.944 | 8.629 / 2.646 / 1.919 | 9.418 / 2.806 / 0.293 | 6.161 / 1.593 / 1.200 | 6.062 / 1.476 / 0.655 |
| 7 | 13.285 / 4.431 / 1.457 | 9.211 / 2.771 / 2.057 | 10.378 / 3.059 / 0.551 | 6.361 / 1.579 / 1.192 | 6.493 / 1.538 / 0.724 |
| 8 | 14.715 / 4.896 / 1.936 | 9.755 / 2.876 / 2.168 | 11.295 / 3.291 / 0.791 | 6.546 / 1.556 / 1.170 | 6.902 / 1.587 / 0.778 |
| 9 | 15.674 / 5.138 / 3.251 | 10.086 / 2.907 / 2.368 | 12.043 / 3.429 / 1.628 | 6.674 / 1.520 / 1.181 | 7.207 / 1.605 / 0.991 |
| 10 | 16.455 / 5.412 / 4.267 | 10.530 / 3.045 / 2.477 | 12.668 / 3.629 / 2.608 | 6.957 / 1.592 / 1.145 | 7.535 / 1.690 / 1.155 |

Closing balances below give **assets / operating liabilities / gross parent debt / common equity**. Each balance also includes $0.077 billion of minority equity. The detailed schedule includes the revenue, tax, SBC and reinvestment lines. [Revised detailed schedules](/C:/Users/Dylan/projects/company-reports/HOOD/HOOD-20261211T213912Z-adb7/workings/03-refute-revised-schedules.md)

| Period | O1 | O2 | O3 | O4 | O5 |
|---:|---:|---:|---:|---:|---:|
| 1 | 64.632 / 51.513 / 2.400 / 10.643 | 62.890 / 50.035 / 2.345 / 10.432 | 64.186 / 51.136 / 2.385 / 10.587 | 62.354 / 49.583 / 2.328 / 10.366 | 62.354 / 49.583 / 2.328 / 10.366 |
| 2 | 55.567 / 42.804 / 2.326 / 10.360 | 52.430 / 40.204 / 2.216 / 9.933 | 54.655 / 42.059 / 2.292 / 10.227 | 51.162 / 39.135 / 2.200 / 9.750 | 50.238 / 38.372 / 2.200 / 9.588 |
| 3 | 78.006 / 62.929 / 2.803 / 12.196 | 63.220 / 50.405 / 2.337 / 10.400 | 73.999 / 59.588 / 2.666 / 11.668 | 59.281 / 47.123 / 2.202 / 9.880 | 58.525 / 46.515 / 2.171 / 9.761 |
| 4 | 99.318 / 80.995 / 3.472 / 14.774 | 73.028 / 58.733 / 2.642 / 11.575 | 93.021 / 75.732 / 3.259 / 13.953 | 65.734 / 52.621 / 2.399 / 10.638 | 67.176 / 53.876 / 2.437 / 10.786 |
| 5 | 120.563 / 99.026 / 4.135 / 17.325 | 82.790 / 67.038 / 2.942 / 12.732 | 111.997 / 91.853 / 3.848 / 16.219 | 72.156 / 58.101 / 2.593 / 11.385 | 75.810 / 61.229 / 2.701 / 11.803 |
| 6 | 145.699 / 120.403 / 4.910 / 20.310 | 89.072 / 72.404 / 3.131 / 13.460 | 133.297 / 109.987 / 4.500 / 18.733 | 75.657 / 61.107 / 2.695 / 11.778 | 82.876 / 67.261 / 2.914 / 12.624 |
| 7 | 170.818 / 141.775 / 5.682 / 23.284 | 95.309 / 77.741 / 3.317 / 14.174 | 154.590 / 128.121 / 5.152 / 21.241 | 79.130 / 64.092 / 2.795 / 12.165 | 89.916 / 73.276 / 3.125 / 13.437 |
| 8 | 195.895 / 163.123 / 6.451 / 26.244 | 101.525 / 83.066 / 3.501 / 14.882 | 175.860 / 146.241 / 5.801 / 23.741 | 82.596 / 67.073 / 2.895 / 12.551 | 96.943 / 79.284 / 3.336 / 14.247 |
| 9 | 212.008 / 176.861 / 6.940 / 28.130 | 106.356 / 87.217 / 3.641 / 15.421 | 191.255 / 159.367 / 6.269 / 25.542 | 85.664 / 69.714 / 2.983 / 12.890 | 102.332 / 83.899 / 3.495 / 14.860 |
| 10 | 221.176 / 184.586 / 7.238 / 29.275 | 110.866 / 91.013 / 3.788 / 15.989 | 199.507 / 166.332 / 6.534 / 26.564 | 89.256 / 72.744 / 3.099 / 13.336 | 106.660 / 87.554 / 3.634 / 15.395 |

| ID | P5 revenue / research | P10 revenue / research | P10 operating margin | Terminal NOPAT | Terminal investment | Terminal owner cash | Terminal value | Explicit PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 10.263 / 11.000 | 16.455 / 19.000 | 46.37% | 5.949 | 2.024 | 3.978 | 63.137 | 9.063 |
| O2 | 7.955 / 8.000 | 10.530 / 11.500 | 40.72% | 3.343 | 1.138 | 2.239 | 35.543 | 10.836 |
| O3 | 8.456 / 9.000 | 12.668 / 15.000 | 40.93% | 4.042 | 1.375 | 2.653 | 42.110 | 5.623 |
| O4 | 5.899 / 6.500 | 6.957 / 8.500 | 32.89% | 1.784 | 0.607 | 1.161 | 18.423 | 7.888 |
| O5 | 5.582 / 6.000 | 7.535 / 8.000 | 32.61% | 1.916 | 0.652 | 1.226 | 19.464 | 5.949 |

## Outside views

1. **Primary filings, regulators and venue records.** California’s December 2 complaint against the Kalshi entities was absent from the original research. The complaint seeks an injunction, restitution and other relief. I added it to the evidence for restricted distribution in O3 and O4. The filing itself leaves actual market access, Robinhood’s California sports volume, and venue substitution unresolved. Robinhood discloses multiple routing venues and the Crypto.com agreement. The evidence supports the existing restriction mechanism and supplies no defensible separate cash charge or probability move. [California DOJ, complaint, caption and prayer for relief](https://oag.ca.gov/system/files/attachments/press-docs/kalshi.pdf) · [Robinhood Q3 Form 10-Q, Note 6, revenue and routing agreement](https://investors.robinhood.com/static-files/466e36e8-49f5-42be-ba40-e32c0e3fff7c)
2. **Named sell-side work reported second-hand.** Piper Sandler’s December 9 **$110** target is a 12-month view. The public coverage identifies softer retail trading as a concern and describes the analyst’s more favorable view of the subsequent opportunity. The public material leaves the target’s diluted denominator, cash flows and discount rate undisclosed. A December date adjustment alone cannot put it on the same basis as the model’s ten-year owner cash flows and perpetuity. The issuer’s latest volume report supports differentiated paths for options, events and crypto. It leaves the subsequent trading cycle open. [TheStreet, December 10 reporting on Piper Sandler](https://www.thestreet.com/crypto/investing/131-year-old-investment-bank-sees-48-upside-for-robinhood) · [TipRanks, Moley rating and 12-month target](https://www.tipranks.com/experts/analysts/patrick-moley) · [Robinhood November Operating Data, trading volumes](https://investors.robinhood.com/static-files/be628ecb-5488-4f6d-807a-583d29ec27c7)
3. **Financial data aggregators.** MarketScreener supplies fiscal-year estimates and quarterly stubs for the consensus comparison. Its free cash flow series lacks the reconciliation needed to compare with normalized common owner cash after expense for SBC and operating capital investment. Stock Analysis displays **$22.552 billion** of standardized debt and **900.49 million** filing-date shares. The 10-Q identifies the **$19.480 billion** line as securities loaned and the **$2.660 billion** long-term borrowing line as $2.172 billion of parent convertible carrying value plus $488 million of card ABS. The outside share count is basic. The filing also distinguishes **$2.000 billion** of derived trailing consolidated net income from **$1.984 billion** attributable to common. These are measurement differences. [MarketScreener, projected income statement and cash flow](https://www.marketscreener.com/quote/stock/ROBINHOOD-MARKETS-INC-125228571/finances/) · [Stock Analysis, September balance sheet and additional metrics](https://stockanalysis.com/stocks/hood/financials/balance-sheet/) · [Robinhood Q3 Form 10-Q, cover, financial statements and Note 11](https://investors.robinhood.com/static-files/466e36e8-49f5-42be-ba40-e32c0e3fff7c)
4. **Independent commentary.** Beating the Bull’s October 12 **$110** weighted estimate applies 31–46× multiples to 2027 EPS over a stated one-to-two-year holding horizon. It predates the Q3 filing and supplies no comparable discount rate or owner-cash forecast. Its sports-access and product-rollout cases map to paths already investigated. The Q3 release and November operating data verify growth in contract activity. The court and venue records leave durable access and economics open. I excluded blog and AI summaries with no reproducible inputs. [Beating the Bull, October report, pp. 7 and 9](https://beatingthebull.com/reports/HOOD_Robinhood_Report_October_2026.pdf#page=9) · [Robinhood Q3 results, transaction revenue](https://investors.robinhood.com/news-releases/news-release-details/robinhood-reports-third-quarter-2026-results)

**Consensus bridge.** I used MarketScreener’s annual revenue estimates of **$5.316 / $6.879 / $7.990 billion** and its common-income proxies of **$1.924 / $2.699 / $3.279 billion** for FY2026–28. Its September quarterly earnings row uses the company’s $468 million attributable result. I derived Q4 2026 by deducting filed nine-month results, used the published Q4 2027 estimate, and derived Q4 2028 as annual consensus less the first three quarterly estimates. Each December stub uses 20 of 92 days. EPS divides rebased earnings by 912.225 million shares. The probability-weighted model assigns no operating forecast to O6. [MarketScreener, annual and quarterly projected income statements](https://www.marketscreener.com/quote/stock/ROBINHOOD-MARKETS-INC-125228571/finances/) · [Robinhood Q3 Form 10-Q, nine-month operations](https://investors.robinhood.com/static-files/466e36e8-49f5-42be-ba40-e32c0e3fff7c#page=13) · [Consensus bridge calculation](/C:/Users/Dylan/projects/company-reports/HOOD/HOOD-20261211T213912Z-adb7/workings/03-refute-consensus.ps1)

The P2 earnings gap is the largest. Consensus implies a rebased **53.3%** operating margin in P2 against **37.9%** in O1, while revenue rises in consensus and falls in the model’s downturn. Share-count basis is zero after alignment. The public estimates do not disclose forward investment marks, excess-cash income, or normalization and tax detail sufficient to isolate the earnings-basis adjustment. The filed $107 million nine-month deconsolidation gain is already outside the rebased interval. The table therefore shows scale and the combined basis plus margin residual. Current trading data and historical cycle evidence support keeping a downturn in the forecast, with calendar placement uncertain. [MarketScreener, projected EBIT and net income](https://www.marketscreener.com/quote/stock/ROBINHOOD-MARKETS-INC-125228571/finances/) · [Robinhood Q3 Form 10-Q, statements of operations and cash flows](https://investors.robinhood.com/static-files/466e36e8-49f5-42be-ba40-e32c0e3fff7c#page=15)

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | Cash interest used a synthetic average that differed from modeled opening and closing cash. [Independent calculation](/C:/Users/Dylan/projects/company-reports/HOOD/HOOD-20261211T213912Z-adb7/workings/03-refute-audit.ps1) | Confirmed, applied | +$0.00716 |
| F2 | Calculation error | O4 and O5 charged refinance interest on principal covered by their repayment reserves. [Q3 Form 10-Q, Note 11](https://investors.robinhood.com/static-files/466e36e8-49f5-42be-ba40-e32c0e3fff7c) | Confirmed, applied | +$0.00006 |
| F3 | Calculation error | The October trading-volume bridge used the rounded headline equity figure in place of the detailed observation. [October operating data, equity row](https://investors.robinhood.com/static-files/25cdc600-ea94-4cb6-87a5-717e1d4c3112#page=2) | Confirmed, applied | +$0.00001 |
| F4 | Assumption | Webull’s competing match and five-year holding condition defeat the firm-specific IRA moat claim. [Webull Premium IRA terms](https://www.webull.com/help/faq/11063-Benefits-with-Premium) | Confirmed, applied | $0.00 |
| F5 | Assumption | The November 13 grant adds an unresolved IPO litigation exposure to the going concerns. [Supreme Court docket 25-944](https://www.supremecourt.gov/docket/docketfiles/html/public/25-944.html) | Confirmed, applied | $0.00 |
| F6 | Assumption | The 14% ordinary outcome put the one-point offset in an outcome eligible for five-point steps. [Original research outcomes](/C:/Users/Dylan/projects/company-reports/HOOD/HOOD-20261211T213912Z-adb7/01-research.md) | Confirmed, applied | +$0.01668 |
| F7 | Outside discrepancy | TheStreet’s second-hand sell-side coverage identifies additional state enforcement that the California complaint verifies. [TheStreet](https://www.thestreet.com/crypto/investing/131-year-old-investment-bank-sees-48-upside-for-robinhood) · [California DOJ complaint](https://oag.ca.gov/system/files/attachments/press-docs/kalshi.pdf) | Partly confirmed, applied to legal evidence | $0.00 |
| F8 | Outside discrepancy | MarketScreener’s aggregated earnings and sales estimates imply a materially stronger P2 operating path, with no primary evidence establishing its cycle timing. [MarketScreener, projected income statements](https://www.marketscreener.com/quote/stock/ROBINHOOD-MARKETS-INC-125228571/finances/) | Rejected as a forecast correction | $0.00 |
| F9 | Outside discrepancy | Stock Analysis’s standardized debt and basic shares measure different items from parent financing debt and point-in-time diluted shares. [Stock Analysis, balance sheet](https://stockanalysis.com/stocks/hood/financials/balance-sheet/) · [Q3 Form 10-Q](https://investors.robinhood.com/static-files/466e36e8-49f5-42be-ba40-e32c0e3fff7c) | Rejected as a starting-balance correction | $0.00 |
| F10 | Outside discrepancy | Piper Sandler’s reported sell-side target has a 12-month horizon and no public owner-cash bridge. [TheStreet’s reporting](https://www.thestreet.com/crypto/investing/131-year-old-investment-bank-sees-48-upside-for-robinhood) | Rejected as a valuation correction | $0.00 |
| F11 | Outside discrepancy | Beating the Bull’s independent October estimate capitalizes 2027 EPS at scenario-specific multiples. [October report, p. 9](https://beatingthebull.com/reports/HOOD_Robinhood_Report_October_2026.pdf#page=9) | Rejected as a valuation correction | $0.00 |

### Workings

| Outcome | Modeled value | Independently recomputed before corrections |
|---|---:|---:|
| O1 Broad Platform | $39.4969 | $39.4969 |
| O2 Trading Destination | $29.2901 | $29.2901 |
| O3 Wealth Migration | $26.4670 | $26.4670 |
| O4 Secondary Brokerage | $18.5200 | $18.5200 |
| O5 Routing Reset | $16.8521 | $16.8521 |
| O6 Capital Failure | $0.0000 | $0.0000 |

### Consensus

| Period | Series | Revenue, $bn | Net income, $bn | EPS |
|---|---|---:|---:|---:|
| 1 | Rebased consensus | 6.807 | 2.662 | $2.918 |
| 1 | Probability-weighted model | 6.052 | 2.109 | $2.312 |
| 1 | O1 Broad Platform | 6.167 | 2.153 | $2.360 |
| 2 | Rebased consensus | 7.901 | 3.218 | $3.528 |
| 2 | Probability-weighted model | 4.665 | 1.313 | $1.439 |
| 2 | O1 Broad Platform | 4.888 | 1.408 | $1.544 |

### Gaps

Consensus less O1, USD billions. Calculated before rounding.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1 | +0.5086 | Not computable in full. Share-count basis $0. | +0.2236 | Not separately computable. Basis plus margin +0.2851. |
| 2 | +1.8098 | Not computable in full. Share-count basis $0. | +0.8679 | Not separately computable. Basis plus margin +0.9419. |

### Sensitivities

USD per share. The last column holds the P8 operating margin, capex, D&A and working-capital ratios.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P8 |
|---|---:|---:|---:|---:|
| O1 | $46.78 | $33.93 | $35.30 | $39.83 |
| O2 | $33.66 | $25.91 | $27.24 | $29.68 |
| O3 | $31.22 | $22.84 | $23.39 | $26.83 |
| O4 | $20.83 | $16.73 | $17.43 | $18.97 |
| O5 | $19.16 | $15.08 | $15.58 | $17.12 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Broad Platform | 0.40 | $39.50 |
| O2 | Trading Destination | 0.20 | $29.30 |
| O3 | Wealth Migration | 0.20 | $26.47 |
| O4 | Secondary Brokerage | 0.15 | $18.53 |
| O5 | Routing Reset | 0.04 | $16.86 |
| O6 | Capital Failure | 0.01 | $0.00 |

**Weighted fair value is $30.41 per share.** The printed table sums to a probability of **1.00** and a weighted value of **$30.4079** before rounding. The full-precision model gives **$30.4094745**. The parsed JSON matches the table. [Final recheck](/C:/Users/Dylan/projects/company-reports/HOOD/HOOD-20261211T213912Z-adb7/workings/03-refute-recheck.ps1)

### Change log

The sequence below uses unrounded values between steps. Several corrections are smaller than a cent per outcome.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | O1 | 0.40 → 0.40 | $39.50 → $39.50 |
| F1 | O2 | 0.20 → 0.20 | $29.29 → $29.30 |
| F1 | O3 | 0.20 → 0.20 | $26.47 → $26.47 |
| F1 | O4 | 0.14 → 0.14 | $18.52 → $18.53 |
| F1 | O5 | 0.05 → 0.05 | $16.85 → $16.86 |
| F2 | O4 | 0.14 → 0.14 | $18.53 → $18.53 |
| F2 | O5 | 0.05 → 0.05 | $16.86 → $16.86 |
| F3 | O1 | 0.40 → 0.40 | $39.50 → $39.50 |
| F3 | O2 | 0.20 → 0.20 | $29.30 → $29.30 |
| F3 | O3 | 0.20 → 0.20 | $26.47 → $26.47 |
| F3 | O4 | 0.14 → 0.14 | $18.53 → $18.53 |
| F3 | O5 | 0.05 → 0.05 | $16.86 → $16.86 |
| F6 | O4 | 0.14 → 0.15 | $18.53 → $18.53 |
| F6 | O5 | 0.05 → 0.04 | $16.86 → $16.86 |

```json
[
  {"name": "Broad Platform", "probability": 0.40, "fair_value": 39.50},
  {"name": "Trading Destination", "probability": 0.20, "fair_value": 29.30},
  {"name": "Wealth Migration", "probability": 0.20, "fair_value": 26.47},
  {"name": "Secondary Brokerage", "probability": 0.15, "fair_value": 18.53},
  {"name": "Routing Reset", "probability": 0.04, "fair_value": 16.86},
  {"name": "Capital Failure", "probability": 0.01, "fair_value": 0.00}
]
```