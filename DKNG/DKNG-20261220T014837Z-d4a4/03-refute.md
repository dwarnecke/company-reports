**DraftKings’ probability-weighted fair value is $19.08 per Nasdaq Class A share as of December 19, 2026, down from $20.56.** The independent rebuild reproduced all seven original values to the cent. The principal correction is to charge interest on the debt whose proceeds the terminal model distributes to shareholders. The evidence did not support changing any operating outcome, probability, or revenue size.

## Evidence and working

**Terminal financing.** The prior model grew interest at 3% after period 11, even though its first year of terminal borrowing increased debt by 3.7% to 12.6%. It correctly charged the first year’s coupon on opening debt. In later years, interest must also reflect the borrowing already credited to owners. In E, for example, period-10 debt is $4,776m and period-11 borrowing is $602m. At the assumed 6% coupon, that borrowing adds about $36m to the following year’s interest before commitment fees. Growing the first year’s interest at 3% adds only about $9m.

The rebuild keeps `g`, `R`, `L`, opening debt and coupon assumptions. It compounds net borrowing at `g`, rolls opening debt, charges its coupon, and recalculates interest deductibility and finite tax carryforwards. The terminal schedule expresses those cash flows as an equivalent first-year amount for use in the same perpetuity formula. This correction reduces the weighted value by **$1.48469 per share**. The model still gives credit for funding at the prescribed `L`. The signed credit agreement provides no commitment to that amount of perpetual borrowing. [DraftKings September 2026 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm), [August 2026 credit agreement amendment](https://www.sec.gov/Archives/edgar/data/1883685/000110465926100812/tm2623632d1_ex10-1.htm), [IRS business-interest limitation, Topic C](https://www.irs.gov/newsroom/questions-and-answers-about-the-limitation-on-the-deduction-for-business-interest-expense)

**Numerical precision.** Some PowerShell calls selected the integer overload of `Math.Max`. For example, `[math]::Max(28,33.67)` returns `34`, while `[math]::Max(28.0,33.67)` preserves `33.67`. I corrected the affected technology, tax and equity calculations and reran every going concern. The separate weighted effect was **+$0.00012 per share**. [Independent rebuild](03-refute-rebuild.ps1)

**Operating and probability checks.** The independent engine rebuilt product revenue, cost lines, working capital, amortization, cash taxes and tranches from the filing inputs and driver assumptions. Period-5 revenue differences versus research for S/C/E/D/T/M are **+7.8% / +0.7% / 0.0% / +7.3% / +4.1% / +8.1%**. Period-10 differences are **+1.1% / +0.5% / −1.6% / 0.0% / −0.1% / +1.2%**. Modeled calendar FY2027 revenue and adjusted EBITDA are $7.26bn/$771m in S and $7.55bn/$755m in E, against guidance of $7.35bn–$7.75bn and $800m–$1,000m. The 12-day FY2026 stub reflects December football seasonality. S assumes more limited Predictions access than guidance, and E carries greater operating and acquisition costs. The quarterly filing and business update support a wide range for realized Predictions contribution. The last verified issuer results and checked court dockets disclosed no subsequent binding change as of the Chicago cutoff. [DraftKings Q3 release, fiscal guidance](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000039/q326-prx8kexx991.htm), [Q3 business update, pp. 2–4 and 8–11](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf), [issuer filing register](https://ir.aboutdraftkings.com/financials/sec-filings/default.aspx), [New Jersey docket](https://www.supremecourt.gov/docket/docketfiles/html/public/26-299.html), [Nevada docket](https://www.supremecourt.gov/docket/docketfiles/html/public/26-344.html)

The outcome tests support keeping E and D separate. Both permit broad federal access, but different operators capture the order flow. T requires a fiscal change, M requires the loss of a concession, and R requires failed financing or a distressed exchange. A severe nationwide affordability regime would be a distinct cause. The primary U.S. evidence is a proposed federal bill, a Massachusetts rule for player-selected limits and pending claims. That is insufficient to assign a separate nationwide outcome. New Hampshire’s limited award still qualifies as a time-boxed moat. ESPN’s exclusive official placement belongs in the business record, but the economics and expiry are private. Its predecessor’s early termination shows that exclusivity alone can fail to earn an attractive return. None of the going concerns earns a terminal `R` above **9.60%**. Positive operating margins remain possible at that return. [New Hampshire lottery RFI, contract term](https://govtribe.com/file/government-file/rfi-lottery-2026-02-0-dot-pdf), [ESPN agreement, November 2025](https://espnpressroom.com/press-release/espn-and-draftkings-enter-multi-year-agreement/), [PENN FY2025 10-K, Interactive and ESPN termination](https://www.sec.gov/Archives/edgar/data/921738/000092173826000008/penn-20251231.htm), [Massachusetts 205 CMR 255](https://www.mass.gov/doc/205-cmr-255-play-management/download), [SAFE Bet Act sponsors](https://www.blumenthal.senate.gov/newsroom/press/release/blumenthal-and-tonko-reintroduce-safe-bet-act-addressing-sports-gambling)

### Outside views

I recorded the challenge findings before reading the valuation opinions or consensus. All sources below were retrieved December 19, 2026, Chicago time.

| Outside view | Comparison with this run | Primary-source test |
|---|---|---|
| **Morningstar, $39 fair value.** October 30 data in its November *Equity Best Ideas* report. | A bullish analyst case based on a narrow moat, growth in Predictions and resilience of the sportsbook. The issuer excerpt gives a 2030 industry outlook but omits its cash-flow horizon, share count and discount rate. It predates the November guidance reset. | DraftKings’ core sportsbook growth and exchange fee disclosures support the opportunity. Flutter’s competing pricing, rewards, market-making and product investment weaken the inference that DraftKings can protect those returns. E already values substantial exchange success. [Morningstar, pp. 2 and 11](https://arc2.morningstar.com.au/Document/Preview/291869#page=11), [DraftKings Q3 update](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf), [Flutter Q3 exhibit](https://www.sec.gov/Archives/edgar/data/1635327/000119312526446166/d141532dex991.htm) |
| **Stock Analyza, $6.55 bear / $25.98 base / $42.44 bull.** November 11 report with a November 10 price date. | The most transparent published low case I found. Uses 505.5m shares, 11%, cash flow after SBC, a DCF fading through 2036, and a separate 2029 exit-multiple check. Its 30% bull margin is adjusted EBITDA. Its bear combines persistent Predictions spending, higher taxes and weaker growth. | The company did target at least 30% long-run **adjusted EBITDA**, while November guidance implied roughly 12% for FY2027 at the midpoint. That leaves a substantial execution gap to the bull. The bear’s tax and exchange mechanisms already drive T and D. Combining them in an outside case does not establish that the combination deserves more weight. The filing also shows term amortization before the convertible maturity, despite the report’s suggestion that no payments were due. [Stock Analyza, valuation and scenarios](https://stockanalyza.com/analysis/dkng/), [DraftKings Investor Day, pp. 63–67](https://s21.q4cdn.com/869500724/files/doc_presentations/2026/03/DraftKings-2026-Investor-Day-Final.pdf#page=63), [DraftKings 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm) |
| **Simply Wall St, $58.19 automated DCF.** December 5 article. | The published article does not disclose enough about owner cash flow, the forecast horizon, share count or discount rate to reconcile this figure to the December 19 run. | The article’s opportunity is the same growth and margin recovery tested in C and E. The company’s disclosures substantiate the growth initiative and the cash cost, but provide no evidence for adopting the automated value or a larger case. [Simply Wall St, December 5 DCF discussion](https://simplywall.st/stocks/us/consumer-services/nasdaq-dkng/draftkings/news/draftkings-dkng-guidance-reset-puts-undervalued-narrative-to/amp), [DraftKings Q3 business update](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf) |

### Corrected schedules

USD millions, rounded. The annual row lists **owner cash flow from P1 through P10**. The terminal schedule shows actual period-11 interest and owner cash flow separately from their valuation equivalents. The excess-asset bridge remains **$714.154m**. No new R schedule is needed. Its independently recomputed unfloored value is **−$1.65 per share**, yielding zero for common.

| ID | Corrected annual owner cash flow, P1–P10 |
|---|---|
| S | 66.3 / 28.5 / 395.8 / 637.0 / 877.9 / 1046.2 / 1173.5 / 1174.0 / 1102.6 / 1141.0 |
| C | 52.4 / −12.1 / 318.4 / 525.1 / 701.5 / 949.1 / 1159.2 / 1342.9 / 1275.1 / 1388.6 |
| E | 28.9 / 50.4 / 494.9 / 856.0 / 1227.5 / 1505.7 / 1544.2 / 1624.9 / 1740.5 / 1765.8 |
| D | −147.5 / −257.6 / 1.1 / 148.4 / 276.7 / 393.7 / 483.3 / 572.8 / 624.1 / 678.0 |
| T | 17.2 / −215.0 / −95.9 / −111.3 / −159.0 / −44.9 / 47.2 / 143.8 / 185.3 / 226.7 |
| M | 66.3 / 27.5 / 392.4 / 633.6 / 874.4 / 1042.2 / 1168.9 / 1173.9 / 1099.1 / 1137.4 |

| ID | P11 opening debt / net borrowing | P11 cash interest / cash tax / owner CF | Equivalent interest / tax / owner CF | PV P1–10 | PV terminal |
|---|---|---|---|---:|---:|
| S | 3243 / 386 | 197 / 395 / 1157 | 378 / 351 / 1021 | 4106 | 6184 |
| C | 4151 / 473 | 243 / 483 / 1414 | 453 / 431 / 1256 | 4004 | 7607 |
| E | 4776 / 602 | 289 / 619 / 1815 | 575 / 549 / 1598 | 5745 | 9683 |
| D | 2728 / 216 | 193 / 57 / 725 | 291 / 154 / 530 | 1231 | 3212 |
| T | 2781 / 103 | 183 / 16 / 266 | 196 / 39 / 230 | −174 | 1392 |
| M | 3233 / 385 | 196 / 394 / 1153 | 376 / 349 / 1017 | 4090 | 6162 |

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome or finding |
|---|---|---|---|
| A national contract exchange adds sports distribution, then outside brokers deepen its liquidity. | Sports growth is limited by existing state sportsbook licenses. | DKeX has posted pricing and a launched exchange. The federal rule defines a review process, while court disputes remain live. [DKeX fee filing](https://www.cftc.gov/filings/orgrules/rules10192634651.pdf), [CFTC final rule](https://www.govinfo.gov/content/pkg/FR-2026-12-09/html/2026-25000.htm) | E |
| Rival exchanges win straight bets, then higher acquisition costs weaken sportsbook and casino cross-sell. | Better wagering mix and scale will offset competition. | Kalshi supplies exchange, clearing and custody infrastructure to independent tribal apps. Flutter reports higher media competition and limited observed sportsbook substitution so far. [Kalshi tribal distribution announcement](https://news.kalshi.com/p/kalshi-four-tribes-pokketrades-sovereign-edge-greenville-air-markets), [Flutter Q3 exhibit](https://www.sec.gov/Archives/edgar/data/1635327/000119312526446166/d141532dex991.htm) | D |
| Large states legalize online casino and DraftKings acquires players through existing sportsbook accounts. | State access expands slowly and each casino launch requires a full acquisition cycle. | Maine’s rulemaking demonstrates a route to authorization, with tribal terms limiting direct access. Maryland’s issue paper documents an active policy question. [Maine rulemaking](https://www.maine.gov/dps/gcu/I-Gaming/I-Gaming-Rulemaking), [Maryland 2027 legislative issue papers](https://dls.maryland.gov/pubs/prod/RecurRpt/Issue_papers_2027_Legislative_Session.pdf#page=39) | C |
| Affordability checks or product restrictions reduce spending by high-frequency customers. | Wagering remains scalable wherever a license survives. | The UK has a staged assessment program. Massachusetts lets users select limits, and U.S. federal requirements remain proposed. DraftKings discloses related consumer suits. [UK Gambling Commission](https://www.gamblingcommission.gov.uk/news/article/commission-to-introduce-financial-risk-assessments-in-staged-approach), [Massachusetts rule](https://www.mass.gov/doc/205-cmr-255-play-management/download), [DraftKings 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm) | F5 |
| States retain taxation power or renegotiate access, causing operators to retreat from marginal markets. | Today’s tax and concession economics persist. | Illinois per-wager taxation and New Hampshire’s multi-operator solicitation establish distinct routes. [Illinois Tax Handbook, Sports Wagering](https://www.ilga.gov/commission/lru/TaxHandbook2026.pdf#page=152), [New Hampshire RFI](https://govtribe.com/file/government-file/rfi-lottery-2026-02-0-dot-pdf) | T / M |
| Cash burn overlaps a closed 2028 financing market, or transferable assets surprise on the upside after a filing. | Debt can be rolled and the same licenses or economics survive a transfer. | The note maturity and priority are verifiable. Cash burn, a buyer’s proceeds and transfer approvals are uncertain. [DraftKings 10-Q, Notes 5 and 13](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm) | R |
| Borrowing boosts terminal distributions, then its coupons consume cash in subsequent years. | Interest can grow at the operating rate while outstanding debt grows faster. | The independently rebuilt debt roll reconciles the loan balance with the future coupons. [Independent rebuild](03-refute-rebuild.ps1) | F1 |

## Findings

| ID | Type | Finding and source | Disposition | Signed effect per share on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | Terminal interest omitted the later coupons associated with borrowing already credited to equity. Rebuilt from the original debt and cash-flow rules. | Confirmed | **−$1.48469** |
| F2 | Calculation error | Integer overloads rounded several model inputs and equity before display. Reproduced directly in PowerShell. | Confirmed | **+$0.00012** |
| F3 | Assumption | Direct issuer retail pricing is 2 cents in the main $0.30–$0.94 band and lower at extremes. The exchange fee schedule is separate. Retained price, volume mix and third-party liquidity fees remain unverified. [DraftKings retail fee disclosure](https://myaccount.draftkings.com/documents/fee-disclosure?product=predict), [DKeX wholesale filing](https://www.cftc.gov/filings/orgrules/rules10192634652.pdf) | Partly confirmed | |
| F4 | Assumption | The baseline omitted ESPN’s named exclusive rights. The contract protects the designated placements, while price, expiry and incremental rent are undisclosed. [ESPN announcement](https://espnpressroom.com/press-release/espn-and-draftkings-enter-multi-year-agreement/) | Partly confirmed | |
| F5 | Assumption | Affordability mandates could create a separate U.S. demand shock. The UK implementation, U.S. proposals and state voluntary rules do not establish a broad U.S. mandatory outcome or its magnitude. [UK Gambling Commission](https://www.gamblingcommission.gov.uk/news/article/commission-to-introduce-financial-risk-assessments-in-staged-approach), [Massachusetts rule](https://www.mass.gov/doc/205-cmr-255-play-management/download) | Partly confirmed | |
| F6 | Assumption | Mixed state and federal enforcement, rival distribution and the 2028 New Hampshire expiry do not invalidate the existing branch logic or weights. [Federal rule](https://www.govinfo.gov/content/pkg/FR-2026-12-09/html/2026-25000.htm), [NH lottery RFI](https://govtribe.com/file/government-file/rfi-lottery-2026-02-0-dot-pdf) | Rejected | |
| F7 | Assumption | Weak historical returns support `R = r`, while competitive costs still permit margin recovery. Credit terms and transfer evidence do not require a different default probability or recovery. [DraftKings FY2025 10-K, operations and cash flows](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm), [credit agreement](https://www.sec.gov/Archives/edgar/data/1883685/000110465926100812/tm2623632d1_ex10-1.htm) | Rejected | |
| F8 | Assumption | The discount inputs were corroborated, the cutoff search found no verified material subsequent change, and all revenue-size checks passed. [Treasury row reproduction](https://grantbishop.com/figures/ust-10y-par-2026-12-18), [Damodaran premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | Rejected | |
| F9 | Outside discrepancy | Morningstar’s $39 estimate is dated analyst research with a useful business thesis and incomplete public valuation inputs. Its moat conclusion does not justify adding terminal rent. [Morningstar, pp. 2 and 11](https://arc2.morningstar.com.au/Document/Preview/291869#page=11) | Rejected | |
| F10 | Outside discrepancy | Stock Analyza’s $6.55–$42.44 range is a transparent independent comparison. Its combined downside and ambitious adjusted-EBITDA upside have no compelling primary evidence for a new outcome or weight. [Stock Analyza scenarios](https://stockanalyza.com/analysis/dkng/) | Rejected | |
| F11 | Outside discrepancy | Simply Wall St’s $58.19 estimate is an automated value with insufficient public assumptions to transfer into this valuation. [December 5 DCF discussion](https://simplywall.st/stocks/us/consumer-services/nasdaq-dkng/draftkings/news/draftkings-dkng-guidance-reset-puts-undervalued-narrative-to/amp) | Rejected | |

## Workings

The control column reproduces the prior method from independently built cash flows. The corrected column applies F1 and F2.

| Outcome | Modeled value | Independent control | Corrected value |
|---|---:|---:|---:|
| S | $21.69 | $21.69 | $20.18 |
| C | $24.36 | $24.36 | $22.60 |
| E | $32.00 | $32.00 | $29.60 |
| D | $10.30 | $10.30 | $9.46 |
| T | $3.66 | $3.66 | $3.54 |
| M | $21.62 | $21.62 | $20.11 |
| R | $0.00 | $0.00 | $0.00 |

## Consensus

MarketScreener’s snapshot shows calendar FY2026–28 revenue of **$6,455m / $7,547m / $8,453m** and net income of **−$466.4m / $197.9m / $569.6m**. I rebased each period by adding the prior year’s final 12/92 of Q4 and subtracting the current year’s equivalent slice. FY2028 Q4 is the annual estimate less the three available quarter estimates. EPS uses net income divided by **545.378090m** shares. The operating model is weighted conditional on the 98% going-concern mass because R has a recovery schedule rather than an operating income forecast. [MarketScreener, annual and quarterly projected income statements, December 18 close snapshot](https://www.marketscreener.com/quote/stock/DRAFTKINGS-INC-61175285/finances/)

| Period | Series | Revenue, $m | Net income, $m | EPS |
|---|---|---:|---:|---:|
| 1 | Street consensus, rebased | 7,497.2 | 158.4 | $0.29 |
| 1 | Weighted model, conditional on going concern | 7,259.1 | 19.3 | $0.04 |
| 1 | State-Led Growth | 7,229.4 | 64.7 | $0.12 |
| 2 | Street consensus, rebased | 8,422.9 | 575.4 | $1.06 |
| 2 | Weighted model, conditional on going concern | 7,235.4 | (36.3) | −$0.07 |
| 2 | State-Led Growth | 7,197.7 | 27.8 | $0.05 |

Period 1’s earnings gap reflects lower Predictions monetization and higher relative launch expense in the modeled paths. Period 2 also contains the wagering downturn and the cost of refinancing the convertible. The gap is a diagnostic. The consensus table does not expose comparable economic scenarios or a recession assumption.

## Sensitivities

USD per share. Rate changes also change `R`. The no-new-borrowing column refinances existing principal and sets incremental net borrowing to zero. Peak ratios apply from the first peak, P9 in E and P10 in the other going concerns.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| S | 23.30 | 17.68 | 17.45 | 20.18 |
| C | 26.39 | 19.59 | 18.78 | 22.60 |
| E | 34.42 | 25.74 | 24.80 | 29.79 |
| D | 10.90 | 8.26 | 8.21 | 9.46 |
| T | 4.10 | 3.08 | 2.81 | 3.54 |
| M | 23.22 | 17.62 | 17.39 | 20.11 |
| R | 0.00 | 0.00 | 0.00 | 0.00 |

## Change log

Additional precision shows why F2 affects the calculations without changing any displayed outcome by a cent.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | S | 0.35 → 0.35 | 21.691374 → 20.178662 |
| F1 | C | 0.15 → 0.15 | 24.359248 → 22.599001 |
| F1 | E | 0.20 → 0.20 | 31.997985 → 29.595982 |
| F1 | D | 0.15 → 0.15 | 10.295610 → 9.455825 |
| F1 | T | 0.08 → 0.08 | 3.659846 → 3.542497 |
| F1 | M | 0.05 → 0.05 | 21.618030 → 20.108985 |
| F2 | S | 0.35 → 0.35 | 20.178662 → 20.177956 |
| F2 | C | 0.15 → 0.15 | 22.599001 → 22.599443 |
| F2 | E | 0.20 → 0.20 | 29.595982 → 29.597433 |
| F2 | D | 0.15 → 0.15 | 9.455825 → 9.455731 |
| F2 | T | 0.08 → 0.08 | 3.542497 → 3.542993 |
| F2 | M | 0.05 → 0.05 | 20.108985 → 20.108672 |

**Weighted fair value: $19.08 per share.** The probabilities sum to 1.00. The displayed outcome values give $19.0807 before rounding, and the full-precision schedules give $19.078920. The JSON values reproduce the displayed result.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| S | State-Led Growth | 0.35 | $20.18 |
| C | Casino Legalization | 0.15 | $22.60 |
| E | Exchange Breakthrough | 0.20 | $29.60 |
| D | Exchange Displacement | 0.15 | $9.46 |
| T | Tax Squeeze | 0.08 | $3.54 |
| M | Concession Reset | 0.05 | $20.11 |
| R | Debt Restructuring | 0.02 | $0.00 |

```json
[
  {"name": "State-Led Growth", "probability": 0.35, "fair_value": 20.18},
  {"name": "Casino Legalization", "probability": 0.15, "fair_value": 22.60},
  {"name": "Exchange Breakthrough", "probability": 0.20, "fair_value": 29.60},
  {"name": "Exchange Displacement", "probability": 0.15, "fair_value": 9.46},
  {"name": "Tax Squeeze", "probability": 0.08, "fair_value": 3.54},
  {"name": "Concession Reset", "probability": 0.05, "fair_value": 20.11},
  {"name": "Debt Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```