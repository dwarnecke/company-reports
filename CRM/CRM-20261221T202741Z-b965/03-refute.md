# Salesforce refutation

**December 21, 2026 · NYSE CRM · Revised probability-weighted fair value of $219.81 per share, down from $224.69.** The debt and interest reconciliation reduced value by $4.86 per share. Awards assumed in the Rune acquisition reduced it by another $0.02. The evidence supported retaining all six outcome probabilities.

Financial amounts are in USD billions unless stated otherwise. Forecasts, probabilities and recoveries are judgments. Reconciliations and rebased comparisons are derived. Sources were retrieved December 21, 2026.

## Challenge

The premortem tested two opposing failures. In the upside failure, Salesforce keeps control of permissions and record updates even when users work in rival interfaces, and lower inference costs make that volume profitable. In the downside failure, those interfaces take the paid work, migration tools make seat losses permanent, and acquisitions leave Salesforce with less flexibility to respond. I recorded the independent findings before reviewing outside valuations. [Premortem](/C:/Users/Dylan/projects/company-reports/CRM/CRM-20261221T202741Z-b965/workings/03-refute-premortem.md), [Independent findings](/C:/Users/Dylan/projects/company-reports/CRM/CRM-20261221T202741Z-b965/workings/03-refute-independent-findings.md)

### Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome that covers it or finding |
|---|---|---|---|
| External interfaces send more paid work to Salesforce than forecast | Most paid attach stays inside Salesforce products | Copilotforce can update supported records under existing Salesforce permissions. Accenture is its initial deployment partner. [Salesforce, Copilotforce, Features and Availability](https://www.salesforce.com/ap/news/press-releases/2026/11/19/ph-salesforce-and-microsoft-announce-copilotforce-bringing-salesforce-customer-context-and-sales-workflows-to-microsoft-copilot/?bc=OTH) | B |
| Cheaper inference raises contribution, or allowances and supplier fees absorb the gains | Usage and gross profit rise together | AWS reduced listed inference prices for some models. Salesforce leaves initial Headless production actions unmetered and requires 30 days’ written notice to start charging. [AWS, Bedrock pricing announcement](https://aws.amazon.com/about-aws/whats-new/2026/07/openai-gpt-terra-luna-pricing-bedrock/), [Salesforce Help, Headless metering](https://help.salesforce.com/s/articleView?id=005360285&language=en_US&type=1) | F5. Ordinary unit-cost variation conditions A and B. |
| Competing agents displace seats, then cheaper migration takes the underlying workflow | Switching costs preserve renewals and pricing | Microsoft’s migration tool moves supported data. Workflow rules, process flows and Apex still require separate migration work. [Microsoft Learn, Salesforce to Dynamics 365 migration overview](https://learn.microsoft.com/en-us/dynamics365/dynamics-365-activate/migrate-salesforce-to-dynamics-365-overview) | C |
| Government buyers consolidate on a certified CRM and pay for more workflows | Government purchasing remains contestable | The Army consolidated Salesforce license orders at negotiated rates. Both Salesforce Government Cloud Plus and Azure Government with Dynamics have high-impact FedRAMP listings. [U.S. Army, enterprise license award](https://www.army.mil/article-amp/287706/peo_enterprise_awards_army_wide_ela_for_crm_software), [FedRAMP, Salesforce](https://marketplace.fedramp.gov/products/FR2003061248/), [FedRAMP, Azure Government](https://www.fedramp.gov/marketplace/products/F1603087869/) | F8 |
| Acquisition restraint improves cash generation, or repeated deals exhaust financing capacity | Management can fund acquisitions and keep refinancing available | The completed ASR, debt maturities, pending Cresta payment and committed revolver make the cash demands observable. Future repurchases remain discretionary. [Salesforce Q3 FY27 10-Q, Notes 5, 8, 9 and 14](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000260/crm-20261031.htm) | E if retrenchment and refinancing fail. F covers Braze-specific failure. |
| A permissions or data failure stops deployments and then weakens collections | Renewal and collection behavior holds | Salesforce’s response to the Drift incident shows how third-party access can interrupt customer workflows. [Salesforce Security, third-party app incident response](https://security.salesforce.com/security-bulletin/ongoing-security-response-to-third-party-app-incident/) | D, with E taking precedence if the capital structure fails |
| Anthropic shares become saleable early and finance debt reduction | Realization and timing of excess assets | The IPO established a public quote. Salesforce disclosed lockups of up to one year and gave no position quantity or tax basis. [Anthropic 424B4, cover and Principal and Selling Stockholders](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm), [Salesforce Q3 FY27 10-Q, Note 14](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000260/crm-20261031.htm) | F12 |
| Operating forecasts prove broadly right, but common gets less cash per share | Terminal interest tracks sales and the award ledger is current | Opening principal, borrowing and coupons give a different interest path. Rune’s December filing adds an identifiable share claim. [Salesforce Q3 FY27 10-Q, Notes 5 and 8](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000260/crm-20261031.htm), [Salesforce Rune S-8 and Exhibit 107](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000262/0001108524-26-000262-index.htm) | F1 and F2 |

### Independent rebuild

I rebuilt revenue from seats, price and mix, paid work, data consumption and acquired sales. I then rebuilt service costs, operating expenses including SBC, taxes, fixed and purchased assets, deferred commissions, working capital and debt. The balance sheet balanced in every period, and the original formulas reproduced all six prior values to the cent. In E, $27.0B of sales × 6.5% cash EBITDA margin × 6.0, plus $8.0B of asset proceeds and less $40.03B of debt and $2.0B of other claims and administration, gives **−$23.50B** for common before the zero floor. The recovery inputs are judgments. [PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/CRM/CRM-20261221T202741Z-b965/workings/03-refute-rebuild.ps1)

The December 21 cutoff leaves 41 of 92 days in FY27 Q4. FY27 guidance and nine-month actuals imply Q4 revenue of $12.217B, EBIT of $1.930B and operating cash flow of $6.067B. The implied revenue is within the directly guided $12.14B–$12.29B range. Q3 revenue annualized was $46.520B. Period 1 exceeds that run rate by $3.11B–$5.33B across going concerns, reflecting the stronger guided Q4, FY28 organic growth and deal annualization. No FY28 guidance was available to check those increments. The opening cash bridge retains the estimated intervening operating cash and the deduction for the dividend owed to December 17 record holders. [Salesforce Q3 FY27 release, Guidance](https://investor.salesforce.com/news/news-details/2026/Salesforce-Delivers-Record-Third-Quarter-Fiscal-2027-Results/default.aspx), [Salesforce Q3 FY27 10-Q, statements and MD&A](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000260/crm-20261031.htm), [Salesforce December dividend declaration](https://investor.salesforce.com/news/news-details/2026/Salesforce-Announces-Quarterly-Dividend-15a69c32c/default.aspx)

| ID | P1 revenue | P5 revenue | Deviation from research | P10 revenue | Deviation from research |
|---|---:|---:|---:|---:|---:|
| A | 51.014 | 67.259 | +1.91% | 90.642 | +0.71% |
| B | 51.846 | 78.132 | +2.81% | 127.972 | +2.38% |
| C | 49.626 | 47.285 | +2.79% | 52.072 | +0.14% |
| D | 50.908 | 50.951 | −9.02% | 69.721 | −5.78% |
| F | 50.286 | 65.415 | +2.21% | 88.086 | +1.25% |

The two moats remain outcome-dependent. **M1, embedded workflows**, survives where permissions, validation and cross-system writes still need to be reproduced and tested. **M2, the native extension channel**, survives where partners need Salesforce’s technical access to execute those writes. Copilotforce validates demand for that access while showing that a rival can own the user interface. The evidence supports residual profits in C, whose terminal EBIT margin is 21.8% and whose return on new capital equals the 9.60% discount rate. Salesforce’s derived FY24–FY26 book ROIC rose from 7.4% to 11.7%. That brackets D’s 11.5% near the recent result. A/F’s 13% requires better utilization and selling efficiency. B’s 15% depends on reusable, profitable paid execution and remains the least verified return. Adobe’s higher book return shows what mature software can earn on a different capital base. Public cohort economics cannot establish B’s incremental return. [Microsoft Learn, migration limitations](https://learn.microsoft.com/en-us/dynamics365/dynamics-365-activate/migrate-salesforce-to-dynamics-365-overview), [Salesforce, Copilotforce governance](https://www.salesforce.com/ap/news/press-releases/2026/11/19/ph-salesforce-and-microsoft-announce-copilotforce-bringing-salesforce-customer-context-and-sales-workflows-to-microsoft-copilot/?bc=OTH), [Salesforce FY26 10-K, statements and acquisition notes](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), [Adobe FY26 results, full-year financial statements](https://www.sec.gov/Archives/edgar/data/796343/000079634326000177/adbeex991q426.htm)

The classification still works when causes coincide. E follows impairment of the capital structure, D a material trust failure, C loss of workflow control, and B the emergence of a scaled paid-work business. Braze clearance separates the remaining A and F paths. Management can stop buybacks or discretionary acquisitions before a funding problem becomes E. The December 15 Braze HSR filing supports F as a distinct contingency. I found no verifiable post-cutoff issuer filing that settles an outcome. The December 3 shelf registration establishes financing capacity to issue securities, while the completed Rune deal was pre-cutoff and belongs in the opening share bridge. [Braze December 15 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1676238/000095010326019315/dp258665_8k.htm), [Salesforce December 3 S-3, prospectus cover](https://www.sec.gov/Archives/edgar/data/1108524/000162828026076867/salesforce-sx3asr.htm), [Salesforce Rune S-8, Explanatory Note](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000262/forms-8xruneequityplan.htm)

## Outside views

| Source and quality | Basis and alignment | Test against primary evidence |
|---|---|---|
| **Penmark Research, December 1.** Detailed independent DCF with a disclosed equity bridge. | November 30 values of **$150.10 bear**, $243.15 base and $313.31 bull. The base uses after-SBC unlevered cash flow through FY36, a 9.51% WACC, 3.0% terminal growth and 791.6M shares. Rolling at its 10.61% cost of equity, deducting the December dividend and using this run’s denominator gives $143.36, $232.50 and $299.70. | The bear shares C’s mechanism but assumes a milder value loss. Its 9.5% attrition and 32% FY31 adjusted margin are forecasts. Salesforce reports roughly 8% attrition on a narrower scope, and the migration evidence supports a viable downside without establishing Penmark’s severity or weight. [Penmark, Exhibits 51 and 57](https://penmarkresearch.com/reports/crm-initiation-2026-12-01/read), [Salesforce Q3 FY27 10-Q, MD&A attrition](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000260/crm-20261031.htm) |
| **Upside Brief, November.** A shareholder newsletter with public scenario endpoints and limited reconciliation. | Its **$607** highest case is a November 2031 price. Discounting that endpoint at this run’s 9.60%, using November month-end, gives **$385.76** before interim dividends. The public note does not disclose a comparable diluted share bridge or scenario DCF rate. | The governance premise is credible and the endpoint falls near B. The newsletter's 35% cash-margin premise is sensitive to cash-flow definition. Filed trailing operating cash less capex was $14.443B, or $10.607B after deducting operating SBC, before other reinvestment. [Upside Brief, What I think CRM is worth](https://upsidebrief.substack.com/p/salesforce-crm-agents-still-need), [Salesforce Q3 FY27 10-Q and FY26 10-K, cash-flow statements](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000260/crm-20261031.htm), [FY26 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm) |
| **Aardvark Labs, December 3.** Independent post-earnings research with explicit multiples and earnings adjustments. | Its 12-month bear is **$156–$172**, base $234–$250 and bull $281–$312. The scenarios use FY28 clean adjusted EPS of about $15.60 on 805M shares. It supplies no DCF discount rate. | The report identifies real Q4 slowing and limited disclosure of paid AI economics. Its FY28 estimate excludes Braze, and its adjusted earnings and modeled buyback denominator differ from this run’s owner cash flow and constant economic share count. [Aardvark, What Changes in the Model and scenario table](https://research.aardvarklabs.co/research/crm/earnings/2027-fq3/crm-2027-fq3-recap), [Salesforce Q3 FY27 release, Guidance and GAAP reconciliation](https://investor.salesforce.com/news/news-details/2026/Salesforce-Delivers-Record-Third-Quarter-Fiscal-2027-Results/default.aspx) |

## Corrections and workings

**F1.** I retained the prescribed first terminal-year cash flow and Gordon value, then reconciled the subsequent interest stream. At terminal entry, let \(D_0\) be opening debt, \(b\) first-year borrowing, \(c\) the coupon and \(\tau\) the tax rate. Opening debt in terminal year \(k\) is \(D_0+b[(1+g)^{k-1}-1]/g\). The adjustment to the Gordon value is \(-(1-\tau)c(b-gD_0)/[r(r-g)]\). For B, the first $9.312B of borrowing increases $89.537B of opening debt by 10.4%, versus 3.75% growth in operations. A direct annual debt and tax roll verified the closed form. This keeps the original operating margins, terminal reinvestment and first terminal-year cash flow. The discount rate remains **9.60%**, with **4.98%** from the December 18 official 10-year par observation and **4.62%** from the December 1 adjusted-payout ERP. December 18 was the latest numerical Treasury observation I could verify. Excess assets remain $12.806B and \(L\) remains 62.5020%. [U.S. Treasury, daily par yield curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612), [Damodaran, Equity Risk Premiums, December 1](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

**F2.** The Rune S-8 identifies 66,994 assumed options at a $16.80 weighted exercise price and 34,762 assumed restricted units. Using the existing $227.75 award reference and its 85% restricted-unit vesting proxy adds about **91,600 economic share equivalents**. The revised denominator is **831.192M estimated diluted shares**. Rune’s transaction price, funding mix and acquired revenue remain undisclosed, so the identifiable award claim is the quantified correction. [Salesforce Rune S-8, Explanatory Note](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000262/forms-8xruneequityplan.htm), [Salesforce Rune Exhibit 107, options and restricted-unit rows](https://d18rn0p25nwr6d.cloudfront.net/CIK-0001108524/d3f4136d-ea87-4df4-802a-4bb08bdf6feb.pdf)

### Changed terminal schedules

| ID | Terminal yr | Opening debt | NOPAT | Interest | Net income | Net investment | Net borrowing | First owner cash flow | Gordon value | Interest adjustment | Corrected terminal value | PV of terminal | PV of explicit cash flows |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 11 | 48.538 | 20.295 | 2.475 | 18.414 | 5.074 | 3.171 | 16.511 | 260.016 | −10.133 | 249.883 | 99.915 | 59.656 |
| B | 21 | 89.537 | 59.595 | 4.566 | 56.125 | 14.899 | 9.312 | 50.538 | 863.900 | −41.096 | 822.804 | 131.548 | 151.396 |
| C | 11 | 46.328 | 8.812 | 2.687 | 6.770 | 2.065 | 1.291 | 5.996 | 81.574 | −1.553 | 80.021 | 31.996 | 23.813 |
| D | 11 | 46.757 | 13.484 | 2.572 | 11.530 | 3.518 | 2.199 | 10.211 | 154.706 | −5.250 | 149.455 | 59.759 | 25.352 |
| F | 11 | 46.105 | 19.429 | 2.351 | 17.642 | 4.857 | 3.036 | 15.820 | 249.140 | −9.775 | 239.364 | 95.709 | 58.835 |

### Findings

| ID | Type | Finding and source | Disposition | Signed effect per share |
|---|---|---|---|---:|
| F1 | Calculation error | The original perpetuity understates interest on post-terminal borrowing. The opening-debt roll verifies the adjustment. | Confirmed | −$4.86 |
| F2 | Assumption | Rune closed December 1. Its assumed awards were absent from the share count, and consideration and acquired sales are undisclosed. [Salesforce closing announcement](https://www.salesforce.com/news/stories/salesforce-signs-definitive-agreement-to-acquire-rune-technologies/?bc=OTH), [S-8 and Exhibit 107](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000262/0001108524-26-000262-index.htm) | Partly confirmed, awards applied | −$0.02 |
| F3 | Calculation error | The fiscal cutoff reconciles to guidance and every P5/P10 deviation is within 25%. [Salesforce Q3 FY27 release, Guidance](https://investor.salesforce.com/news/news-details/2026/Salesforce-Delivers-Record-Third-Quarter-Fiscal-2027-Results/default.aspx) | Rejected | |
| F4 | Assumption | Migration removes some friction. Complex rules and permissioned writes still support residual M1 and conditional M2. [Microsoft Learn, migration limitations](https://learn.microsoft.com/en-us/dynamics365/dynamics-365-activate/migrate-salesforce-to-dynamics-365-overview) | Partly confirmed, C covers erosion | |
| F5 | Assumption | Bundled and initially unmetered activity leaves paid attach and direct serving contribution uncertain. [Salesforce Help, Headless metering](https://help.salesforce.com/s/articleView?id=005360285&language=en_US&type=1) | Partly confirmed, A/B/C span the evidenced mechanisms | |
| F6 | Assumption | Historical returns and retained workflow economics support conditional above-rate returns. B has the greatest evidence gap. [Salesforce FY26 10-K, statements and acquisitions](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm), [Adobe FY26 results, financial statements](https://www.sec.gov/Archives/edgar/data/796343/000079634326000177/adbeex991q426.htm) | Rejected as a basis to revise \(R\) | |
| F7 | Assumption | Braze’s HSR reset is a live contingency. The Salesforce shelf gives no evidence of incremental funded debt. [Braze 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1676238/000095010326019315/dp258665_8k.htm), [Salesforce S-3, prospectus cover](https://www.sec.gov/Archives/edgar/data/1108524/000162828026076867/salesforce-sx3asr.htm) | Rejected as a basis to change a case | |
| F8 | Assumption | The Army agreement supports public-sector access. Rival certification defeats the exclusivity claim. [U.S. Army, license award](https://www.army.mil/article-amp/287706/peo_enterprise_awards_army_wide_ela_for_crm_software), [FedRAMP, Azure Government](https://www.fedramp.gov/marketplace/products/F1603087869/) | Rejected as a moat addition | |
| F9 | Outside discrepancy | Penmark’s transparent DCF uses a milder bear than C. Its attrition and margin forecasts do not establish different odds for the same erosion mechanism. [Penmark, Exhibits 51 and 57](https://penmarkresearch.com/reports/crm-initiation-2026-12-01/read) | Partly confirmed | |
| F10 | Outside discrepancy | Upside Brief’s publicly visible model lacks a full cash and share bridge. The record-control thesis supports B’s mechanism. [Upside Brief, valuation section](https://upsidebrief.substack.com/p/salesforce-crm-agents-still-need) | Partly confirmed | |
| F11 | Outside discrepancy | Aardvark’s post-earnings model identifies real guidance pressure. Its adjusted EPS multiples leave the owner-cash-flow disagreement unresolved. [Aardvark, model changes and scenarios](https://research.aardvarklabs.co/research/crm/earnings/2027-fq3/crm-2027-fq3-recap) | Partly confirmed | |
| F12 | Outside discrepancy | Falkster’s shareholder blog estimates the Anthropic holding using a third-party share count. The prospectus confirms the IPO price and provides no basis to verify that quantity. [Falkster, stake estimate](https://falkster.com/blog/anthropic-ipo-day-why-i-still-bet-on-salesforce), [Anthropic 424B4, Principal and Selling Stockholders](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) | Rejected as a basis to re-mark the stake | |
| F13 | Outside discrepancy | Secondary reports give a November S&P cut to A/stable. The issuer term sheet establishes March’s A+/negative rating and coupons. A later agency release and a new funded coupon were unavailable for verification. [TIKR report via Yahoo Finance](https://finance.yahoo.com/markets/stocks/articles/salesforce-sinks-p-cuts-rating-134950835.html), [Salesforce March pricing term sheet, ratings and coupons](https://www.sec.gov/Archives/edgar/data/1108524/000119312526102739/d115311dfwp.htm) | Partly confirmed as a reported update | |

### Workings

| Outcome | Modeled value | Independently rebuilt on original basis | Recomputed value |
|---|---:|---:|---:|
| A | $212.28 | $212.28 | $207.39 |
| B | $363.76 | $363.76 | $355.82 |
| C | $83.31 | $83.31 | $82.55 |
| D | $120.34 | $120.34 | $117.80 |
| E | $0.00 | $0.00 | $0.00 |
| F | $206.06 | $206.06 | $201.34 |

### Consensus

For periods ending December 21, 2027 and December 21, 2028, I took the succeeding fiscal-year consensus and replaced 41/92 of its Q4 with the corresponding portion of the preceding Q4. The provider’s FY29 quarterly series ends in Q3, so FY29 Q4 is the residual of its annual estimate less the first three quarters. The published quarterly and annual panels can reflect different contributor sets. EPS below divides net income by 831.192M shares in every series. This is a date and denominator diagnostic. [MarketScreener, Salesforce projected annual and quarterly income statements](https://www.marketscreener.com/quote/stock/SALESFORCE-INC-12180/finances/), [PowerShell consensus bridge](/C:/Users/Dylan/projects/company-reports/CRM/CRM-20261221T202741Z-b965/workings/03-refute-consensus.ps1)

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Rebased consensus | 50.066 | 7.453 | $8.97 |
| 1 | Weighted model | 50.463 | 5.074 | $6.11 |
| 1 | A Paid Attach | 51.014 | 5.499 | $6.62 |
| 2 | Rebased consensus | 54.593 | 8.883 | $10.69 |
| 2 | Weighted model | 55.174 | 5.741 | $6.91 |
| 2 | A Paid Attach | 56.131 | 6.722 | $8.09 |

Weighted sales exceed consensus by $0.40B and $0.58B, while weighted net income trails by $2.38B and $3.14B. A accounts for much of the difference on its own. It carries SBC, purchase amortization and integration costs, and excludes strategic-investment gains. The weighted series also includes B’s early buildout and the weaker C and D paths. The consensus provider does not disclose analyst-level treatment of unclosed deals, recurring adjustments or portfolio gains, so the earnings gap cannot be allocated precisely among those lines. [Salesforce Q3 FY27 10-Q, statement of operations and Notes 3, 6, 7 and 9](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000260/crm-20261031.htm)

### Sensitivities

The first peak-margin period is P20 in B and P10 in the other going concerns. The no-new-borrowing sensitivity refinances existing principal.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | $246.87 | $178.62 | $189.48 | $225.90 |
| B | $446.63 | $292.39 | $325.79 | $413.70 |
| C | $92.89 | $74.32 | $74.81 | $93.40 |
| D | $140.39 | $101.27 | $105.49 | $140.81 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |
| F | $239.18 | $173.76 | $185.78 | $219.33 |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.50 → 0.50 | $212.28 → $207.41 |
| F1 | B | 0.25 → 0.25 | $363.76 → $355.85 |
| F1 | C | 0.15 → 0.15 | $83.31 → $82.56 |
| F1 | D | 0.04 → 0.04 | $120.34 → $117.82 |
| F1 | F | 0.05 → 0.05 | $206.06 → $201.36 |
| F2 | A | 0.50 → 0.50 | $207.41 → $207.39 |
| F2 | B | 0.25 → 0.25 | $355.85 → $355.82 |
| F2 | C | 0.15 → 0.15 | $82.56 → $82.55 |
| F2 | D | 0.04 → 0.04 | $117.82 → $117.80 |
| F2 | F | 0.05 → 0.05 | $201.36 → $201.34 |

**Weighted fair value: $219.81 per share.** The printed probabilities sum to 1.00. The displayed scenario values recompute to $219.8115 before final rounding. [PowerShell verification](/C:/Users/Dylan/projects/company-reports/CRM/CRM-20261221T202741Z-b965/workings/03-refute-verify.ps1)

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Paid Attach | 0.50 | $207.39 |
| B | Workflow Expansion | 0.25 | $355.82 |
| C | Portable Workflows | 0.15 | $82.55 |
| D | Trust Failure | 0.04 | $117.80 |
| E | Liquidity Restructuring | 0.01 | $0.00 |
| F | Braze Blocked | 0.05 | $201.34 |

```json
[
  {"name": "Paid Attach", "probability": 0.50, "fair_value": 207.39},
  {"name": "Workflow Expansion", "probability": 0.25, "fair_value": 355.82},
  {"name": "Portable Workflows", "probability": 0.15, "fair_value": 82.55},
  {"name": "Trust Failure", "probability": 0.04, "fair_value": 117.80},
  {"name": "Liquidity Restructuring", "probability": 0.01, "fair_value": 0.00},
  {"name": "Braze Blocked", "probability": 0.05, "fair_value": 201.34}
]
```