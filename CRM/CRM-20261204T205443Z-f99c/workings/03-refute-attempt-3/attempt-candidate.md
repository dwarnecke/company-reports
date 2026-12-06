# Salesforce refutation

The corrected probability-weighted fair value is **$216.09 per Salesforce common share** as of December 4, 2026, down **$0.21** from the model. The original forecast counted Braze’s acquired working capital as an operating cash inflow. A second error affected only the pre-fade sensitivity for sustained trust impairment. The primary evidence supports retaining the five outcomes and their probabilities.

Figures are in USD billions except per-share amounts, share counts and rates. Filed and published figures are identified as such. Forecasts, scenario probabilities and estimated closing balances are judgments. Calculations are derived from the stated inputs. Sources were retrieved December 4, 2026.

## Findings

**F1. Braze’s acquired working capital was counted in operating cash flow.** Salesforce’s October balance sheet excludes Braze, while projected P1 closing working capital includes it. The original model took the full difference as an operating cash movement, even though part arrives with the acquisition. Salesforce’s filed cash-flow statement explicitly excludes business combinations from changes in operating assets and liabilities. Braze’s latest available balance sheet put current operating working capital at **−$267.919 million**, calculated from $112.474 million of receivables plus $47.089 million of prepaid and other current assets, less $1.535 million of payables, $79.231 million of accrued and other current liabilities and $346.716 million of deferred revenue. The July balance is a proxy for closing. Braze scheduled its October results for December 8. The eventual purchase allocation and comparable balances for Cresta and Listen remain unavailable. [Salesforce October 10-Q, cash-flow statement and Note 13](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000260/crm-20261031.htm), [Braze July 10-Q, balance sheets](https://www.sec.gov/Archives/edgar/data/1676238/000167623826000040/brze-20260731.htm), [Braze merger proxy, closing conditions](https://www.sec.gov/Archives/edgar/data/1676238/000114036126045933/ny20084397x2_defm14a.htm), [Braze reporting-date announcement](https://investors.braze.com/news/news-details/2026/Braze-To-Report-Fiscal-Third-Quarter-2027-Results/default.aspx)

**F2. The D fade test failed to hold its D&A ratio.** The original code specified the P5 ratio, then capped amortization at the finite-lived asset balance. That cap clipped D’s D&A late in the stress. I reclassified $19.829 million from modeled goodwill to the finite-lived asset pool within the sensitivity so the stipulated D&A could run without a negative asset balance. This is a noncash stress calculation. At the original acquisition treatment, D’s sensitivity moves from $50.01 to $50.02. With both corrections applied, it moves from $49.77 to **$49.78**. The base-case effect is zero. [Original DCF](/C:/Users/Dylan/projects/company-reports/CRM/CRM-20261204T205443Z-f99c/workings/02-model-dcf.ps1), [Independent rebuild](/C:/Users/Dylan/projects/company-reports/CRM/CRM-20261204T205443Z-f99c/workings/03-refute-independent.ps1)

### Outcomes and moats

**F3. The outcomes represent different operating causes.** The test for A versus B is who gets paid as agents move from individual assistance to autonomous execution. Salesforce’s December terms allow personal-agent access at no extra charge on covered editions and separately meter autonomous enterprise work. Accenture’s Copilotforce rollout illustrates how a major customer can keep the Salesforce record while placing the interface elsewhere. C requires actual migration and replacement at renewals. Microsoft’s migration preview makes that economically possible, while its discovery of custom objects, workflows and integrations shows where migration work remains. D requires sensitive customers to exit because trust or procurement rules force the decision. Cloudflare’s incident disclosure demonstrates an exposure channel, with the scale of lasting attrition still a judgment. E requires sustained cash impairment and a failure to refinance even after spending cuts. An ordinary slowdown or failed acquisition can occur within the going-concern paths. [Salesforce, December 2 agent pricing, personal and enterprise access](https://www.salesforce.com/news/stories/agents-pricing-packaging-update/), [Accenture, Copilotforce deployment](https://newsroom.accenture.com/blogs/2026/accenture-serves-as-design-and-implementation-partner-for-copilotforce-which-microsoft-and-salesforce-announced-today), [Microsoft, Dynamics 365 Activate, Salesforce migration preview](https://www.microsoft.com/en-us/dynamics-365/blog/business-leader/2026/09/09/accelerate-your-move-to-agentic-business-applications-with-dynamics-365-activate/), [Cloudflare, Salesloft Drift incident findings](https://blog.cloudflare.com/response-to-salesloft-drift-incident/)

**F4. The terminal return premium depends on installed workflows and permissions.** In A and B, replacing embedded records, permissions, automations and integrations takes work at the customer. That barrier has no fixed legal expiry and can survive P10 if Salesforce keeps the underlying record. Sales and Service alone account for about 36% of A’s P10 sales and 28% of B’s, with related permissions extending into data and application workflows. Migration tools, rival bundles and sustained procurement exits can erode the barrier. C and D receive a terminal return of **9.70%**, equal to `r`. For A and B, **13.00%** is a judgment anchored by Salesforce’s derived **11.8%** FY26 acquisition-inclusive ROIC and checked against Damodaran’s **22.95%** normalized industry figure. The industry benchmark covers companies with different acquisition and capital profiles. The pricing policy gives no independent reason to raise terminal returns. [Salesforce FY26 10-K, financial statements and acquisition notes](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), [Damodaran, January 2026 U.S. sector returns, System & Application Software row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html), [Microsoft, Dynamics 365 Activate, discovery and migration](https://www.microsoft.com/en-us/dynamics-365/blog/business-leader/2026/09/09/accelerate-your-move-to-agentic-business-applications-with-dynamics-365-activate/)

The October filing includes a November 24 Backpage class complaint and a November 30 denial of reconsideration in stayed litigation. These preserve an unresolved legal exposure. The filing does not establish damages or the procurement exits required for D. The public filing and release check through December 4 found no material post-cutoff development. [Salesforce October 10-Q, Note 12 and Part II Item 1](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000260/crm-20261031.htm), [SEC, Salesforce filing index](https://www.sec.gov/edgar/browse/?CIK=1108524&owner=exclude)

### Independent numerical checks

- **Rate, shares and opening capital.** The latest available official 10-year nominal par yield was **5.08%** on December 3. Damodaran’s December 1 implied U.S. premium, trailing 12 months with adjusted payout, was **4.62%**. Their decimal sum is **0.0970**. The November 27 cover count of 796 million basic shares plus the Q4 guidance spread of 10 million between diluted and basic shares gives an estimated **806 million diluted shares**. Opening financing debt at book value is $39.295 billion plus $0.560 billion of finance leases. Dividing by derived operating invested capital of $62.172180 billion gives `L = 0.641042344019463…`. The forecast rolls face debt and finance leases and charges opening interest. [U.S. Treasury, December par yields, December 3 row](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve), [Damodaran, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Salesforce October 10-Q, cover, balance sheet and Notes 6 and 8](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000260/crm-20261031.htm), [Salesforce December 2 results, Q4 EPS reconciliation](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000258/crm-q3fy27xexhibit991.htm)
- **Cash and funding.** Excess assets of **$13.603842 billion** reconcile to $7.326 billion of October cash and marketable securities, less $1.900 billion for the disclosed Listen payment and a $0.906180 billion operating reserve, plus $9.084022 billion of estimated after-tax strategic investments. The 78% private-portfolio realization and tax basis are estimates. Actual December 4 ordinary cash movements and realizable proceeds on individual stakes were unavailable. SBC stays in operating costs. Operating leases stay in operating capital and finance leases in debt. D’s P3 EBIT covers about **1.11×** interest. The filed $5 billion undrawn revolver and covenant compliance support current access, while funding in D later remains conditional on lenders and the model’s owner-funding convention. [Salesforce October 10-Q, balance sheet, Notes 5, 6, 8 and 13, and Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000260/crm-20261031.htm)
- **P1 timing.** P1 ends December 4, 2027. It includes 58 of 92 days at the **$12.215 billion** Q4 guidance midpoint, or **$7.701 billion**, plus 307 days of forecast FY28 business. The FY27 revenue guide is $46.25–$46.40 billion. Its 20% GAAP operating margin guide implies about $1.930 billion of full-quarter Q4 operating income after $7.335 billion through October. P1 revenue is **$50.43 billion in A, $51.09 billion in B, $49.56 billion in C and $49.87 billion in D**, with margins of 19.71%–20.21%. The revenue premium to the mechanically annualized Q3 run rate of $46.52 billion reflects the seasonal stub, subsequent offering growth and $0.83 billion of modeled Braze and Cresta revenue. Q3’s GAAP margin was 22.8%. [Salesforce December 2 results, Financial Highlights and Outlook](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000258/crm-q3fy27xexhibit991.htm), [Salesforce October 10-Q, operating statements and Note 13](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000260/crm-20261031.htm)
- **Scale, margins and reinvestment.** Recomputed P5/P10 revenue against the research anchors is **67.34/85.08 versus 68/86** for A, **84.97/122.67 versus 82/130** for B, **49.60/50.99 versus 52/50** for C, and **38.16/43.67 versus 45/48** for D. The largest miss is D’s P5 revenue, 15.2% below the anchor. From P5 to P10, A earns $7.24 billion of incremental EBIT on $17.74 billion of incremental sales and $5.47 billion of added operating capital. B earns $17.13 billion on $37.69 billion of sales and $14.28 billion of added capital. Those results depend on sales and marketing falling from 31.2% to 29.3% of sales in A and 29.4% to 26.0% in B, with B still spending 32% of usage revenue on delivery. Microsoft’s $105 monthly Sales Enterprise list price and AWS’s usage-based contact-center pricing support continued price and delivery pressure. They cannot establish Salesforce’s realized renewal discounts or unit costs. C’s margin recovers from 14.62% in P5 to 21.82% in P10 as the sales and development organization shrinks. D’s rises from 14.92% to 21.04% as remediation subsides. P10 revenue growth ranges from 2.10% to 4.09%, within about two points of `g = 3.00%`. [Microsoft, Dynamics 365 Sales pricing, Enterprise plan](https://www.microsoft.com/en-us/dynamics-365/products/sales/pricing), [AWS, Amazon Connect pricing, usage rates](https://aws.amazon.com/products/connect/customer/pricing/)
- **Owner cash and terminal checks.** I rebuilt the operating paths from the volume, price and cost inputs and filed opening balances. I recalculated owner cash as normalized net income less net investment plus net borrowing, then discounted at each December 4 period end by repeated decimal multiplication. All 40 annual and four terminal operating balances passed. The P11 investment checks use `(g / R) × NOPAT`, giving 23.08% of NOPAT for A and B and 30.93% for C and D. The instructed Gordon formula grows P11 owner cash at 3%. A separate debt roll beyond P11 at fixed coupons would produce different interest growth, because P11 borrowing does not equal 3% of P10 debt. The perpetuity therefore retains the specified owner-cash capitalization convention. In E, the $1.80 billion recovery cash-flow base divided by `r`, plus $5.00 billion of assets, falls short of $40.06 billion of financing claims and $2.30 billion of other priority claims and costs. Discounted from P4, the unfloored common value is **−$16.11 per share**.

### Outside views

I completed the primary-source challenge and independent rebuild before reading outside views. I ranked the issuer filings first for financial facts, Morningstar’s published analyst model next for a valuation with disclosed mechanics, attributed sell-side commentary for the operating thesis, MarketScreener for consensus inputs, and MCH’s automated report for its disclosed alternative model.

- **F5. Morningstar, professional equity research.** Its February 2026 report republishes a December 3, 2025 firm-cash-flow DCF using **8.8% WACC**, a fade to perpetuity in year 20, **959 million** projected diluted shares, and $8.433 billion of debt. The report displays **$325** per share, dated May 29, 2025, while its December DCF bridge of $291.282 billion divided by 959 million shares implies **$303.74**. The report does not reconcile those two dated outputs. This run uses October 2026 balances, ten explicit years of owner cash, 806 million shares and a 9.70% equity rate. The published stages lack the annual owner-cash path needed to restate Morningstar’s result on those terms. Its customer-switching thesis fits A and B. Its longer fade gives no primary evidence about how quickly Salesforce can increase paid autonomous usage. [Morningstar, Salesforce Equity Analyst Report, pp. 1, 6, 16 and 20](https://invest.firstrade.com/ms/equity_reports/sr/2026/0P000004T1_20260211_RT.pdf)
- **F6. MCH Analysis, automated independent research.** Its December 3 run uses five fiscal years of unlevered FCF, 9.0% WACC, 2% annual SBC dilution and an 8× exit multiple to obtain **$191**. Its separate 2.5% Gordon check gives **$325**. The $191 bridge uses $28 billion of April net debt and roughly 780 million diluted shares. October principal debt less filed cash and marketable securities is **$32.174 billion** before finance leases, the November cover count is 796 million basic shares and the modeled diluted count is 806 million. October TTM revenue is **$45.309 billion**, while MCH’s segment estimate uses $42.8 billion. Holding its rounded $177 billion EV fixed and replacing only net debt and shares gives **$179.68**. The rest of the gap reflects different cash flows, forecasting dates and terminal rules. Its AI displacement and monetization cases map to C and B. Its recession case applies within the continuing-business outcomes. [MCH Analysis, Salesforce, Balance Sheet & Liquidity, Model Appendix and Assumption Register](https://www.mchanalysis.com/research/crm-research-2026.html), [Salesforce October 10-Q, cover, balance sheet and Debt](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000260/crm-20261031.htm)
- **F7. BofA Securities, sell-side research quoted by Kiplinger.** The December 3 coverage cites higher revenue per user and longer deals as signs of AI monetization. The public excerpt lacks the analyst’s cash-flow basis, share count and discount assumptions, so its target cannot be put on this DCF’s basis. Salesforce reported **14% cRPO growth** and disclosed separate pricing for autonomous enterprise work. Those disclosures support pursuing B. They do not isolate paid autonomous executions from renewals, deal duration, Informatica or personal access. The research possibilities table already includes this adoption path. [Kiplinger, December 3 market coverage, Tal Liani comments](https://www.kiplinger.com/investing/stocks/dow-snaps-winning-streak-as-salesforce-nvidia-tumble-stock-market-today), [Salesforce December 2 results, Financial Highlights](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000258/crm-q3fy27xexhibit991.htm), [Salesforce December 2 agent pricing, enterprise metering](https://www.salesforce.com/news/stories/agents-pricing-packaging-update/)
- **F8. MarketScreener, consensus aggregator.** The date bridge uses FY28 and FY29 annual revenue/net income of **50.549/7.847** and **55.309/9.257**, and FY27 and FY28 Q4 pairs of **12.229/1.240** and **13.339/1.964**. For both periods, I add `58/92 × (preceding Q4 − ending Q4)` to the fiscal-year estimate. FY29 Q4 is undisclosed, so I use FY28’s Q4 share of its fiscal year separately for sales and net income, implying **14.595/2.317**. Rebased EPS divides net income by 806 million shares. The operating model’s weighted comparison is conditional on the 99% going-concern probability because E projects only a recovery. The known A–D contributions to the full weighted forecast are **49.939/6.426** in P1 and **53.872/6.797** in P2, plus 1% of E’s undisclosed operating figures. [MarketScreener, Projected Income Statement, annual and quarterly net sales and net income](https://www.marketscreener.com/quote/stock/SALESFORCE-INC-12180/finances/)

Consensus net income exceeds A in both periods even though rebased revenue is lower. The scale line prices that revenue difference at A’s net margin. Changing the share denominator has **zero** net-income effect. The model excludes investment income, and the $3.653 billion of filed nine-month strategic gains precedes P1. The public consensus does not disclose how much investment income, SBC, financing or related tax it includes during P1 or P2. Its displayed EBIT and net-income series also lack a common reconciliation. The remaining gap is consequently measurable only as basis and margin combined. [MarketScreener, Projected Income Statement](https://www.marketscreener.com/quote/stock/SALESFORCE-INC-12180/finances/), [Salesforce October 10-Q, operating statement and Note 5](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000260/crm-20261031.htm)

## Corrections and recheck

F1 increases P1 working-capital investment and goodwill by **$267.919 million** each, holding the modeled net purchase outlay fixed. Applying `L` increases P1 borrowing by **$171.747 million** and reduces P1 owner cash by **$96.172 million**. From P2 through P10, opening interest rises annually by **$9.704 million** in A and B, **$11.078 million** in C and **$12.194 million** in D. Net income and owner cash each fall by 77.5% of those amounts in P2–P3 and 77% thereafter, including P11. Against the original schedule, closing operating capital, debt and book equity are higher by $267.919 million, $171.747 million and $96.172 million respectively throughout the explicit forecast.

| ID | P1 WC investment | P1 net borrowing | P1 owner cash | P1 closing operating capital | P1 closing debt | P1 closing book equity |
|---|---:|---:|---:|---:|---:|---:|
| A | −1.1259 | 4.4120 | 4.0868 | 70.9546 | 44.4720 | 26.4827 |
| B | −1.3315 | 4.4061 | 4.0595 | 70.9456 | 44.4661 | 26.4794 |
| C | −0.7027 | 4.6043 | 3.6693 | 71.2547 | 44.6643 | 26.5904 |
| D | −0.9492 | 4.4935 | 3.7592 | 71.0819 | 44.5535 | 26.5284 |

| ID | P11 NOPAT | P11 net investment | P11 net borrowing | P11 net income | P11 owner cash | Explicit cash PV | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 19.5259 | 4.5060 | 2.8885 | 17.5481 | 15.9306 | 66.4003 | 94.2088 |
| B | 31.4241 | 7.2517 | 4.6487 | 29.1384 | 26.5354 | 89.4550 | 156.9222 |
| C | 8.8236 | 2.7289 | 1.7494 | 6.6780 | 5.6985 | 27.4619 | 33.6990 |
| D | 7.2883 | 2.2541 | 1.4450 | 5.0044 | 4.1953 | 15.0190 | 24.8094 |

The independent rerun first reproduced all five original values to the cent and then reproduced all four changed values from the corrected drivers. The pre-fade test holds the P5 operating margin, capex, D&A and working-capital ratios through the explicit horizon after applying F2. The terminal calculation uses the required `g / R` investment charge. F2 changes only the D sensitivity, so it has no base-value change-log row. The five probabilities sum to **1.00**, are in the permitted increments, and match the parsed JSON. The exact weighted sum of the printed prices is **$216.0881**. Weighting the unrounded prices gives $216.0848417. The reported cent uses the printed-table convention. [Independent rebuild](/C:/Users/Dylan/projects/company-reports/CRM/CRM-20261204T205443Z-f99c/workings/03-refute-independent.ps1), [Final table and JSON checks](/C:/Users/Dylan/projects/company-reports/CRM/CRM-20261204T205443Z-f99c/workings/03-refute-final-check.ps1)

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The P1 cash bridge counted Braze’s acquired working capital as an operating movement, contrary to the treatment in Salesforce’s October 10-Q cash-flow statement and the balances in Braze’s July 10-Q. | Confirmed, applied | −$0.21 |
| F2 | Calculation error | The original DCF’s carrying-value cap overrode the P5 D&A ratio in D’s fade test, as reproduced in the independent rebuild. | Confirmed, applied | +$0.00 |
| F3 | Assumption | Merging A and B would erase the two monetization paths evidenced by Salesforce’s December agent pricing and Accenture’s Copilotforce deployment. | Rejected | — |
| F4 | Assumption | Removing the A and B terminal premium on the premise that the switching barrier is too small would disregard the installed workflows and permissions documented by Salesforce and Microsoft. | Rejected | — |
| F5 | Outside discrepancy | Morningstar’s professional equity research uses older capitalization inputs and a longer unlevered fade, as disclosed in its February analyst report. | Rejected | — |
| F6 | Outside discrepancy | MCH’s automated independent research uses $28 billion of net debt and roughly 780 million diluted shares in its Model Appendix, compared with the October 10-Q and this run’s 806 million share estimate. | Rejected | — |
| F7 | Outside discrepancy | BofA’s sell-side commentary quoted by Kiplinger points to improving AI monetization, which Salesforce’s December pricing and results support as a possibility already represented by B. | Rejected | — |
| F8 | Outside discrepancy | MarketScreener’s aggregator forecast implies higher net income in both rebased periods, with its Projected Income Statement providing insufficient detail to attribute the residual to operating margin. | Rejected | — |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $216.36 | $216.15 |
| B | $322.77 | $322.56 |
| C | $92.99 | $92.76 |
| D | $66.53 | $66.29 |
| E | $0.00 | $0.00 |

### Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | Rebased consensus | 49.849 | 7.391 | $9.17 |
| P1 | Probability-weighted model, conditional on going concern | 50.444 | 6.491 | $8.05 |
| P1 | A, most likely | 50.434 | 6.557 | $8.14 |
| P2 | Rebased consensus | 54.517 | 9.035 | $11.21 |
| P2 | Probability-weighted model, conditional on going concern | 54.416 | 6.866 | $8.52 |
| P2 | A, most likely | 54.695 | 7.479 | $9.28 |

### Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +0.8333 | Not computable | −0.0760 | Not computable separately. Basis and margin together +0.9093 |
| P2 | +1.555 | Not computable | −0.024 | Not computable separately. Basis and margin together +1.579 at displayed precision |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $254.27 | $188.01 | $192.50 | $199.29 |
| B | $385.15 | $276.56 | $284.21 | $275.30 |
| C | $105.38 | $83.18 | $77.71 | $70.49 |
| D | $75.34 | $59.44 | $53.61 | $49.78 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core customer record retained, shared AI economics | 0.55 | $216.15 |
| B | Salesforce becomes the paid execution layer | 0.25 | $322.56 |
| C | Competitive displacement | 0.15 | $92.76 |
| D | Sustained trust impairment | 0.04 | $66.29 |
| E | Credit restructuring | 0.01 | $0.00 |

**Weighted fair value $216.09 per share.**

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.55 → 0.55 | $216.36 → $216.15 |
| F1 | B | 0.25 → 0.25 | $322.77 → $322.56 |
| F1 | C | 0.15 → 0.15 | $92.99 → $92.76 |
| F1 | D | 0.04 → 0.04 | $66.53 → $66.29 |

```json
[
  {"name": "Core customer record retained, shared AI economics", "probability": 0.55, "fair_value": 216.15},
  {"name": "Salesforce becomes the paid execution layer", "probability": 0.25, "fair_value": 322.56},
  {"name": "Competitive displacement", "probability": 0.15, "fair_value": 92.76},
  {"name": "Sustained trust impairment", "probability": 0.04, "fair_value": 66.29},
  {"name": "Credit restructuring", "probability": 0.01, "fair_value": 0.00}
]
```