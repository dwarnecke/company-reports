**Corrected fair value for PulteGroup is $101.84 per NYSE common share as of December 4, 2026**, down from $105.19. The October dividend reduced excess cash by $14.719 million. The moat review reduced the terminal return on new capital in A and B from 12.00% to 9.70%. The operating forecasts and outcome probabilities survived the challenge.

## Independent findings

**F1. The October dividend had already been paid.** The model assigned $48 million to Q4 dividends, then deducted only \(65/92\) of that amount before December 4. Pulte’s Q3 statement of equity records $48.632 million declared, and the company set October 2 as the payment date. The next dividend, announced in November, was payable January 5, 2027. Deducting the full October amount reduces estimated December 4 unrestricted cash from $1,731.308 million to $1,716.589 million and excess cash from $1,231.308 million to $1,216.589 million. The $500 million operating cash reserve and all operating cash flows are unchanged. [PulteGroup, Q3 2026 Form 10-Q, statement of shareholders’ equity](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [PulteGroup, September dividend announcement, payment date](https://newsroom.pultegroupinc.com/270497-pultegroup-announces-quarterly-cash-dividend-of-0-26-per-share/), [PulteGroup, November dividend announcement, payment date](https://newsroom.pultegroupinc.com/274829-pultegroup-increases-quarterly-cash-dividend-by-4-to-0-27-per-share/)

**F2. The terminal return premium exceeded the evidence for the moat.** Existing site control protects specific projects until lots are sold, options expire or nearby substitutes become available. Del Webb’s larger developments can spread amenity costs over more homes, and local density can improve scheduling. Pulte describes numerous competitors in each local market, while Toll Brothers and Lennar already offer comparable active-adult amenities. Active-adult buyers were 22% of Pulte’s FY2025 closings, and Pulte does not break out their invested capital or returns. The evidence supports local operating advantages and the margins in A and B. It falls short of establishing a durable barrier across enough of Homebuilding to justify a 2.30-point premium on consolidated incremental capital after P10. Damodaran’s 14.91% sector return and Pulte’s historical returns measure returns earned on existing capital. The corrected model uses \(R=r=9.70\%\) in A and B. [PulteGroup, FY2025 Form 10-K, Item 1, homebuilding strategy and competition](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), [Toll Brothers, Florida Regency communities](https://www.tollbrothers.com/regency/Florida), [Lennar, active-adult communities and amenities](https://www.lennar.com/productsandservices/activeadult), [Damodaran, January 2026 Margins and ROC, U.S. Homebuilding row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html)

**The outcomes remain distinct.** A depends on replenishing the existing franchise. B requires profitable replication in additional markets, for which the Utah opening is evidence of a mechanism and mature cohort economics remain unverified. C requires loss of local economics through an industry recovery. D requires a break in funding. A broad housing downturn belongs within the going concerns. Land financing, resale competition, insurance costs and mortgage attachment fit the existing possibilities. The September cash and revolver position make D a tail, while the prior crash and warehouse and covenant exposure support retaining it. I found no evidence strong enough to change the weights. I checked EDGAR and company releases through December 4. Pulte’s December 3 release scheduled Q4 results for January 28, 2027. It supplied no new operating results. [PulteGroup, Explore by Del Webb Utah announcement, project description](https://pultegroup.com/investor-relations/news/news-details/2026/Explore-by-Del-Webb-Expands-into-Utah-with-New-Community-Near-Park-City/default.aspx), [PulteGroup, Q3 2026 Form 10-Q, Notes 2 and 4](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [PulteGroup, FY2011 Form 10-K, Items 6–8](https://www.sec.gov/Archives/edgar/data/822416/000082241612000010/phm-12312011x10k.htm), [SEC EDGAR, PulteGroup filings](https://www.sec.gov/edgar/browse/?CIK=0000822416), [PulteGroup, December 3 earnings-release schedule](https://newsroom.pultegroupinc.com/277296-pultegroup-s-fourth-quarter-2026-earnings-release-and-webcast-conference-call-scheduled-for-january-28-2027/)

### Rebuild and economics checks

I rebuilt the forecasts in PowerShell from the literal operating inputs and filings, using a separate implementation for regional backlog conversion, cost lines, working-capital balances, financing, owner cash flow and discounting. I compared schedules only after rebuilding them. The four original values reproduced to the cent. All 30 annual operating balance sheets balanced before rounding, and the rebuilt revenue, EBIT, net income, owner cash flow, debt and equity matched the prior schedules within $0.000001 million. D’s $5,731 million recovery against $5,964 million of claims gives an unfloored value of −$0.87 per share. [Independent rebuild](/C:/Users/Dylan/projects/company-reports/PHM/PHM-20261204T205445Z-8377/workings/03-refute-rebuild.ps1)

- **Starting inputs.** The December 3 Treasury row shows 5.08%, the latest official row I could verify at the valuation cutoff. Damodaran’s December 1 adjusted-payout premium is 4.62%, giving \(r=0.0970\). Pulte’s 184.086754 million October 15 basic shares plus 1.205 million of Q3 incremental dilution give 185.291754 million. The exact December 4 share count is unavailable. September financing debt of $1,808.896 million divided by $13,908.733 million of adjusted invested capital gives \(L=13.0054693\%\). The warehouse borrowings are already associated with the mortgage assets. [U.S. Treasury, Daily Treasury Par Yield Curve, December 3 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026-05-15&page=24&type=daily_treasury_yield_curve), [Damodaran, December 1 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text), [PulteGroup, Q3 2026 Form 10-Q, cover, balance sheet, EPS and Notes 2 and 4](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm)
- **Guidance and size.** The Q4 bridge uses 7,250 closings and $555,000 ASP, inside management’s 7,000–7,500 and $550,000–$560,000 ranges. P1 includes 27 days of Q4 and 338 days of FY2027. Its 23,887–24,435 closings are below the Q3 annualized pace of 27,504 and reflect weaker absorption and conversion. September backlog was up 4%, giving evidence in the other direction. The P5/P10 revenue differences versus research were −0.79%/+2.64% in A, −0.40%/+2.64% in B and +0.78%/+1.14% in C. None triggered a size correction. [PulteGroup, Q3 2026 Form 10-Q, Homebuilding operating data](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm), [PulteGroup, October 22 earnings call, prepared outlook](https://pultegroup.com/investor-relations/events-and-presentations/events/event-details/2026/PulteGroup-Inc-Q3-2026-Earnings-Conference-Call/default.aspx)
- **Margins and reinvestment.** From P5 to P10, each additional revenue dollar earns 9.4¢ of EBIT in A and 13.2¢ in B, while aggregate EBIT falls by 6.0¢ per added revenue dollar in C. The corresponding increases in operating capital are $6.30 billion, $9.50 billion and $2.32 billion. Dividing the after-tax EBIT changes by those capital additions gives 7.59%, 12.52% and −3.64%. These transition economics test the growth paths. Terminal investment is separately calculated as \((g/R)\times\text{NOPAT}\). B’s larger openings consume capital ahead of closings and produce negative owner flows in P3 and P4. Pulte’s reported inventory and option deposits support the direction of the funding requirement. The speed of P1’s modeled inventory release remains uncertain, as does the split between regional lot and direct construction costs. [PulteGroup, Q3 2026 Form 10-Q, Note 2 and MD&A cash flows](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm)
- **Cash-flow policy and fade.** The rebuild kept SBC in expense, charged interest on opening parent debt and funded losses without adding shares. It reproduced the P5 ratio freeze by holding operating margin, capex, D&A and working-capital balances relative to sales through P10. The corrected sensitivity below applies that same freeze with the revised terminal return and excess cash. [Validation script](/C:/Users/Dylan/projects/company-reports/PHM/PHM-20261204T205445Z-8377/workings/03-refute-validation.ps1)

## Corrections applied

The independent corrections were fixed before reading outside estimates. Going-concern annual operating schedules stay as reproduced. The changed terminal and opening excess-cash schedules are below, in USD millions. C’s terminal schedule is included to show the revised equity bridge. [Pre-outside findings](/C:/Users/Dylan/projects/company-reports/PHM/PHM-20261204T205445Z-8377/workings/03-refute-pre-outside.md), [Rebuilt values](/C:/Users/Dylan/projects/company-reports/PHM/PHM-20261204T205445Z-8377/workings/03-refute-values.csv)

| ID | P11 NOPAT | \(R\) | P11 net investment before → after | P11 net borrowing | P11 owner cash flow | Terminal value | PV of terminal value | PV of P1–P10 | Excess assets |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 2,896.537 | 9.70% | 603.445 → 746.530 | 97.090 | 2,114.789 | 29,372.071 | 11,637.730 | 7,231.268 | 1,216.589 |
| B | 4,565.782 | 9.70% | 951.205 → 1,176.748 | 153.042 | 3,369.879 | 46,803.870 | 18,544.515 | 7,950.403 | 1,216.589 |
| C | 1,155.553 | 9.70% | 297.823 → 297.823 | 38.733 | 803.338 | 11,157.478 | 4,420.789 | 5,411.079 | 1,216.589 |

## Outside views and consensus

I ranked sources by whether their underlying inputs could be verified. All online sources were retrieved December 4, 2026.

1. **Primary filings and company guidance.** These control dated shares, debt, trailing financials and Q4 guidance. FY2025 revenue of $17,311.953 million plus 9M2026 revenue of $11,365.375 million less 9M2025 revenue of $12,701.205 million yields TTM revenue of **$15,976.123 million**. Reported September debt was $1,808.896 million of notes payable and $383.245 million of Financial Services debt. Those amounts reconcile to the model’s starting figures after its stated classifications. [PulteGroup, FY2025 Form 10-K, consolidated operations](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), [PulteGroup, Q3 2026 Form 10-Q, cover, statements and Note 4](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm)
2. **Original analyst research.** Zacks’ publicly available June 16, 2025 report gives FY2026 revenue of $17.717 billion and EPS of $12.12, with a six-to-twelve-month target. Its estimate vintage predates the intervening results and guidance. No current broker model with a disclosed owner cash-flow schedule, share basis and discount rate was available. [Zacks Investment Research, June 16, 2025 PulteGroup report, p. 1](https://public.fidelityresearch.com/NationalFinancialNet/Api/PDF?doctag=PHM_20250616&feedID=7127&versionTag=1)
3. **Consensus aggregators and broker relays.** MarketScreener’s directly opened December 4 close page provides sales and net income by fiscal year and for Q4 2026. Its contributor dates, share forecasts and income adjustments are undisclosed. StockAnalysis attributes its estimates to S&P Global Market Intelligence, labels its EPS non-GAAP adjusted and limits later-year details in the public view. Its published $132.41 target is a one-year target with no shared cash-flow basis, share denominator or discount rate. The revenue and earnings diagnostics below use MarketScreener’s financial rows. [MarketScreener, Projected Income Statement and Quarterly Results, December 4 close snapshot](https://www.marketscreener.com/quote/stock/PULTEGROUP-INC-14003/finances/), [StockAnalysis, PHM forecast, EPS basis and data sources](https://stockanalysis.com/stocks/phm/forecast/)
4. **Independent web research.** MCH’s October 29 page shows a $115 DCF using five years, 10% WACC and an 11× terminal FCF multiple. It lists 191 million shares and $16.8 billion of trailing revenue. On its own equity numerator, changing only the denominator gives $118.54. The underlying trailing revenue and share date differ from the filings above, and the published enterprise-style DCF does not disclose enough to translate its result into this run’s ten-year owner cash-flow valuation. [MCH Analysis, October 29 PulteGroup research, valuation and assumptions](https://www.mchanalysis.com/research/phm-research-2026.html)
5. **AI commentary.** Bags Capital described inventory and the relationship between buybacks and cash generation as central risks, both covered by the existing operating and funding paths. Its statement that Pulte Mortgage financed about 85% of all Q3 closings mixes denominators. The filing gives 4,438 originations and 6,876 closings, or **64.5%** of total closings. Pulte’s reported capture rate applies to eligible mortgage opportunities and excludes cash sales. [Bags Capital, October 22 committee review, opening analysis](https://press.bagscapital.ai/insights/phm-committee-review-2026-10-22/), [PulteGroup, Q3 2026 Form 10-Q, Homebuilding and Financial Services operating data](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm)

The consensus splice uses the same date weights as the model. P1 uses \(27/92\) of Q4 2026 and \(338/365\) of FY2027. P2 uses \(27/365\) of FY2027 and \(339/366\) of FY2028. The published inputs were revenue/net income of $4,162m/$468.8m for Q4 2026, $15,603m/$1,692m for FY2027 and $16,544m/$1,963m for FY2028. The direct December 4 page differed from a cached revenue table, so I used the directly opened snapshot. Rebased EPS divides rebased income by 185.291754 million shares. The probability-weighted operating series is conditional on the 95% going-concern probability. A full weighted operating forecast is not computable because D has a recovery waterfall without P1 or P2 operating earnings. [MarketScreener, annual and quarterly projected income statements](https://www.marketscreener.com/quote/stock/PULTEGROUP-INC-14003/finances/), [Consensus calculation](/C:/Users/Dylan/projects/company-reports/PHM/PHM-20261204T205445Z-8377/workings/03-refute-consensus.ps1)

Consensus implies higher sales in both periods and a higher net margin during the P2 trough. The published line items lack contributor-level adjustments and quarter-specific operating drivers. Share count has zero effect on net income and is handled in rebased EPS. A standalone basis adjustment and the resulting pure margin effect are not computable. The gap table shows the measurable scale effect and the combined remainder. The outside diagnostics did not change the corrected DCF.

## Final tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The pre-valuation cash bridge prorated a dividend already paid October 2. [PulteGroup dividend announcement](https://newsroom.pultegroupinc.com/270497-pultegroup-announces-quarterly-cash-dividend-of-0-26-per-share/) | Confirmed, applied | −$0.0755 |
| F2 | Assumption | A and B’s portfolio-wide terminal return premium exceeded the evidence from site rights, active-adult footprint and rival entry. [PulteGroup FY2025 10-K, Item 1](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm), [Toll Brothers Regency](https://www.tollbrothers.com/regency/Florida), [Lennar active adult](https://www.lennar.com/productsandservices/activeadult) | Partly confirmed, applied | −$3.2770 |
| F3 | Assumption | New community replication, local erosion and financing failure remain separately evidenced mechanisms. [PulteGroup Utah opening](https://pultegroup.com/investor-relations/news/news-details/2026/Explore-by-Del-Webb-Expands-into-Utah-with-New-Community-Near-Park-City/default.aspx), [PulteGroup Q3 10-Q](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm) | Rejected | — |
| F4 | Assumption | The Q4 bridge fits guidance and every P5/P10 sales variance is below 3%. [PulteGroup October 22 outlook](https://pultegroup.com/investor-relations/events-and-presentations/events/event-details/2026/PulteGroup-Inc-Q3-2026-Earnings-Conference-Call/default.aspx), [Independent rebuild](/C:/Users/Dylan/projects/company-reports/PHM/PHM-20261204T205445Z-8377/workings/03-refute-rebuild.ps1) | Rejected | — |
| F5 | Outside discrepancy | MarketScreener, a consensus aggregator, implies higher P1 and P2 earnings on a partly undisclosed basis. [Projected income statements](https://www.marketscreener.com/quote/stock/PULTEGROUP-INC-14003/finances/) | Rejected | — |
| F6 | Outside discrepancy | MCH, an independent web publisher, uses an earlier financial basis and a five-year WACC and terminal-multiple DCF. [October 29 report](https://www.mchanalysis.com/research/phm-research-2026.html) | Rejected | — |
| F7 | Outside discrepancy | Bags Capital, AI commentary, describes eligible mortgage capture as the share of all closings financed. [Committee review](https://press.bagscapital.ai/insights/phm-committee-review-2026-10-22/), [PulteGroup Q3 10-Q, Financial Services](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm) | Rejected | — |
| F8 | Outside discrepancy | StockAnalysis, a broker-data relay, provides a one-year target with unavailable valuation inputs. [PHM analyst forecasts](https://stockanalysis.com/stocks/phm/forecast/) | Rejected | — |

### Workings

| Outcome | Modeled value | Independently recomputed before corrections |
|---|---:|---:|
| A | $112.18 | $112.18 |
| B | $155.46 | $155.46 |
| C | $59.71 | $59.71 |
| D | $0.00 | $0.00, with −$0.87 unfloored |

### Consensus

USD millions except EPS. Model rows reflect the final assumptions.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | MarketScreener, rebased | 15,670.26 | 1,704.42 | $9.20 |
| P1 | Probability-weighted A–C, conditional | 13,883.38 | 1,324.54 | $7.15 |
| P1 | A, most likely | 13,889.25 | 1,330.42 | $7.18 |
| P2 | MarketScreener, rebased | 16,477.74 | 1,943.35 | $10.49 |
| P2 | Probability-weighted A–C, conditional | 12,007.57 | 715.67 | $3.86 |
| P2 | A, most likely | 12,046.93 | 732.71 | $3.95 |

### Gaps

Consensus less A, USD millions. The combined remainder is the balancing difference at displayed precision.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +374.00 | Not computable. $0 share-count effect on income. | +170.60 | Not computable separately. Combined basis and margin remainder +203.40. |
| P2 | +1,210.64 | Not computable. $0 share-count effect on income. | +269.49 | Not computable separately. Combined basis and margin remainder +941.15. |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P5 |
|---|---:|---:|---:|---:|
| A | $124.54 | $95.69 | $103.92 | $118.42 |
| B | $174.81 | $129.78 | $142.07 | $158.13 |
| C | $66.01 | $54.53 | $58.17 | $68.27 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Local Franchise | 0.65 | $108.40 |
| B | Community Replication | 0.15 | $149.56 |
| C | Land Advantage Erodes | 0.15 | $59.63 |
| D | Liquidity Break | 0.05 | $0.00 |

**Weighted fair value is $101.84 per share.** The printed values recompute to $101.8385 before cent rounding. The probabilities sum to exactly 1.00, and the JSON parses and matches the table. [Final validation](/C:/Users/Dylan/projects/company-reports/PHM/PHM-20261204T205445Z-8377/workings/03-refute-validation.ps1)

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.65 → 0.65 | $112.18 → $112.10 |
| F1 | B | 0.15 → 0.15 | $155.46 → $155.38 |
| F1 | C | 0.15 → 0.15 | $59.71 → $59.63 |
| F2 | A | 0.65 → 0.65 | $112.10 → $108.40 |
| F2 | B | 0.15 → 0.15 | $155.38 → $149.56 |

```json
[
  {"name": "Local Franchise", "probability": 0.65, "fair_value": 108.40},
  {"name": "Community Replication", "probability": 0.15, "fair_value": 149.56},
  {"name": "Land Advantage Erodes", "probability": 0.15, "fair_value": 59.63},
  {"name": "Liquidity Break", "probability": 0.05, "fair_value": 0.00}
]
```