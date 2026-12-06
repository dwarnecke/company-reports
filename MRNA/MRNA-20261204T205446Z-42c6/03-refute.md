# Moderna (MRNA) valuation audit

**Corrected probability-weighted fair value is $15.51 per common share**, down from $16.25. The two changes are the contractual fees on undrawn credit and a later commercial ramp for intismeran in lung cancer. The five outcome probabilities are unchanged.

## Findings and evidence

### Independent rebuild

I rebuilt revenue, operating costs, cash taxes, working capital, debt, owner cash flow and terminal value from the driver vectors and filed starting balances. The rebuild reproduced all five original values and reconciled all 40 annual operating balance sheets. The original probability-weighted sum of the printed prices was $16.2515. The audit and final validation are runnable from the working folder. [03-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261204T205446Z-42c6/workings/03-refute-audit.ps1) · [03-refute-recheck.ps1](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261204T205446Z-42c6/workings/03-refute-recheck.ps1)

- **Starting figures.** September cash and investments sum to $7,976 million, carrying debt to $3,549 million and contractual principal to $3,600 million. The October 30 cover count of 404.620975 million basic shares plus the 24 million Q3 award effect reproduces the 428.620975 million valuation denominator. The award effect is a quarterly proxy. The December 4 excess balance of $7,534.261 million reproduces from the Q4 interpolation, $500 million reserve and $100 million availability haircut. December 4 cash was estimated. [Moderna Q3 2026 Form 10-Q, cover, balance sheet, Notes 11 and 16](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)
- **Timing and rate.** The rest-of-2026 stub is $142.57 million and the modeled 2027 stub is $2,629.89 million, producing P1 revenue of $2,772.46 million. The embedded FY2026 figure of $2,332.8 million is within the company’s guidance. Annualizing the $1,313 million September quarter would overstate the seasonal run rate. Annual cash flows are discounted at period end. The December 3 Treasury par yield of 5.08% in the attributed republication plus Damodaran’s December 1 premium of 4.62% gives \(r=9.70\%\). The Treasury data view did not expose a December 4 official observation. The independently verifiable Federal Reserve December 3 release shows 5.07% for December 2. [Moderna Q3 release, results and outlook](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm) · [Treasury daily curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612) · [ARCANE, December 3 Treasury curve](https://www.arcane.markets/markets/rates) · [Federal Reserve H.15, December 3 release](https://www.federalreserve.gov/releases/h15/?_bhlid=fedcd0f26f4582b74e3a347489114a5ff2bc0c79&trk=article-ssr-frontend-pulse_little-text-block) · [Damodaran, monthly implied premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)
- **Terminal economics and funding.** Using \(g/R=0.025/0.097=25.7732\%\), terminal net investment independently recalculates to $195.54 million for A, $467.28 million for B, $233.87 million for C and $29.16 million for D. The base uses the documented credit capacity in place of mechanical borrowing at the book debt share of 121.96%. SBC remains in earnings, and the full owner-funded shortfall remains in cash flow. The revised B path consumes about $9.55 billion in cumulative negative owner cash flow through P6 after its modeled draw. That is about $2.01 billion more than opening excess assets. The assumed owner funding and successful refinancing are material conditions of B. The filing establishes the credit terms and available commitments. It cannot establish future willingness to fund the full gap. [Moderna November 2026 Form 8-K, Items 1.01 and 2.03](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/mrna-20261109.htm)

### What failed the evidence test

**The Ares commitment fee was too flat.** The original model charged $8 million in each of P1–P3. The amended agreement specifies 0.50%, 1.00% and 1.50% steps on average daily undrawn commitments and an actual/360 basis. Applying the November anniversaries and the November 24, 2029 termination produces $4.8625 million, $9.4500 million and $13.3125 million in A, C and D. B’s modeled draw lowers its P3 fee to $7.3958 million. Its sensitivity with no draw retains the fee on the full commitment. [Ares amendment, Exhibit 10.1, §2.11(a) and (c)](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm) · [Moderna Form 8-K, commitment termination dates](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/mrna-20261109.htm)

**B’s lung launch was too early for its middle case.** The original P4 included 6,000 lung-cancer starts by December 4, 2030. Merck estimates June 25, 2030 for primary completion of the lead Phase 3 INTerpath-002 trial. The other reviewed resected NSCLC Phase 3 study, INTerpath-009, has a May 2033 primary completion estimate. The metastatic squamous study with a July 2029 primary completion estimate is Phase 2. FDA’s priority goal for original applications is six months from filing, before allowing for any time from clinical analysis to filing or from approval to commercial delivery. Earlier interim results could accelerate the path. P5 better represents the first material sales year conditional on success. [Merck, INTerpath-002 trial dates](https://www.msdclinicaltrials.com/trial/nct06077760/) · [Merck, INTerpath-009 trial dates](https://www.msdclinicaltrials.com/trial/nct06623422/) · [Merck, INTerpath-013 phase and trial dates](https://www.msdclinicaltrials.com/trial/nct07221474/) · [FDA FY2025 PDUFA performance report, p. 17, priority review goal](https://www.fda.gov/media/191112/download#page=17)

**The legal barrier needed narrower wording.** Moderna and GSK granted each other infectious-disease patent licenses on October 28, 2026, with no payments required for the licenses. The relevant patents therefore do less to keep GSK out. Domestic vaccine procurement still has a term-limited barrier through contracts and site qualification. The corrected moat description retains \(R=r\) everywhere. The date and scope of the FDA’s December 2 quality-control initiative also matter. It starts by reviewing COVID mRNA vaccine experience and expressly distinguishes the risk context of targeted immunotherapy. The notice supplied no revised approval timeline or quantified incremental cost. I found no subsequent public filing through the December 4 audit that established either. [Moderna Q3 release, GSK settlement](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm) · [Australian National Audit Office, Moderna preparedness agreement and expiry](https://www.anao.gov.au/work/performance-audit/covid-19-phase-3-management-sovereign-health-capability-procurements) · [FDA CBER, December 2 quality-control initiative](https://www.fda.gov/vaccines-blood-biologics/whats-new-biologics/cber-takes-steps-strengthen-regulatory-oversight-quality-control-emerging-technologies) · [Moderna SEC filings](https://investors.modernatx.com/sec-filings)

The outcome split held up. A and B differ in whether a large new indication reaches commercial use. C and D differ in whether repeat respiratory placement replaces the lost COVID scale when oncology contributes little. E isolates failure to fund the business. I considered a lung success with weak melanoma uptake and a standalone success from a different pipeline asset. The first is an economic variant of B’s large-indication mechanism. The second remains a prospect in the possibilities table, with early evidence and no verified commercial scale. The revised lung timing changes the cash flows conditional on success. It does not provide an observed change in the chance of that success. [Merck, October 2026 INTerpath results and program](https://www.merck.com/news/merck-and-moderna-will-present-results-from-landmark-phase-3-interpath-001-trial-for-intismeran-autogene-plus-keytruda-pembrolizumab-at-esmo-2026-presidential-symposium/) · [Moderna November Analyst Day, clinical and commercial programs](https://www.nasdaq.com/press-release/moderna-outlines-next-phase-growth-analyst-day-2026-11-12)

### Outside views

I ranked SEC filings, regulatory records and sponsor trial records first for verifiable facts. Direct, named equity research came next for forecasts, followed by press reports of broker notes and consensus aggregators. I gave blogs and AI summaries no evidentiary weight. I opened the outside research after recording the internal findings. [03-refute-internal.md](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261204T205446Z-42c6/workings/03-refute-internal.md)

- **Morningstar Equity Research, November 12.** Its published fair value was $212 per share, using a ten-year explicit forecast and a no-moat rating. It added about $200 million of annual COVID revenue to its own prior forecast, increased its oncology opportunity estimates and expected profit in 2029 conditional on a successful melanoma launch and broader flu sales in 2027. The public note gives neither the precise MRNA share denominator nor enough discount-rate, cash-flow and terminal inputs to rebase the $212 onto this owner-cash-flow DCF. Its earlier profit date and greater pipeline contribution are substantive differences. At Moderna’s December 3 conference, 2027 flu execution and intismeran filing and launch preparation were still plans. The sponsor’s disclosed mRNA-2808 result was four responses among 11 heavily pretreated patients in an ongoing Phase 1/2 study. These facts keep an earlier launch and additional products in the possibilities, with insufficient evidence to change the conditional schedules or probabilities. Morningstar also described a $950 million litigation expense. The filed split was $876 million of expense and a $74 million licensed asset, with $950 million subsequently paid. [Morningstar, November 12 Moderna equity research](https://global.morningstar.com/de/aktien/moderna-unsere-einschtzung-zur-aktie-nach-den-quartalszahlen) · [Moderna December 3 conference transcript, management remarks](https://stockanalysis.com/stocks/mrna/transcripts/808107-piper-sandler-38th-annual-healthcare-conference/) · [Moderna November Analyst Day, mRNA-2808](https://www.nasdaq.com/press-release/moderna-outlines-next-phase-growth-analyst-day-2026-11-12) · [Moderna Q3 10-Q, Note 12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)
- **Broker notes and financial commentary.** The December 3 coverage of Deutsche Bank reported a $175 target and skepticism that the melanoma result would translate broadly. The same coverage cited a $305 Piper Sandler target and a $102 J.P. Morgan target. The broker models, valuation dates underlying their cash flows, detailed horizons, share counts and discount rates were unavailable. These targets cannot be put on the audit’s basis. The article’s quoted provider TTM gross margin of roughly negative 42% also has an unclear calculation basis. The filings yield $2,525 million of TTM revenue and $1,818 million of cost of sales, or **positive 28.0%** gross margin on the filed basis. [Investing.com, December 3 report of broker views and InvestingPro data](https://www.investing.com/news/analyst-ratings/moderna-stock-rating-cut-to-sell-by-deutsche-bank-on-valuation-concerns-93CH-5064671) · [Moderna FY2025 Form 10-K, operations](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm) · [Moderna Q3 Form 10-Q, nine-month operations](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)
- **MarketScreener consensus.** I used its annual and quarterly income-statement estimates as a diagnostic. P1 uses 27/92 of forecast Q4 2026, Q1–Q3 2027 and 65/92 of Q4 2027. P2 uses the remainder of Q4 2027 and FY2028 less the estimated last 27 days. The source ends its quarterly estimates at Q4 2027, so I applied each metric’s 2027 quarterly pattern to estimate its Q4 2028 share. P2 is therefore an approximate rebase. EPS is rebased net income divided by 428.620975 million shares. The weighted model in the table is conditional on A–D, using their relative probabilities out of 0.95. An unconditional P1/P2 earnings forecast is unavailable because E has a recovery waterfall and no annual income statement. [MarketScreener, Moderna financials, projected annual and quarterly income statements](https://www.marketscreener.com/quote/stock/MODERNA-INC-47437573/finances/)

The exact basis adjustment is **not computable** from public consensus. For transparency, the observable below-EBIT difference comprises **+$337.56 million** of net non-operating difference and **−$29.01 million** of tax and other below-pretax difference in P1, totaling **+$308.55 million**. In P2 those components are **+$376.03 million** and **−$162.48 million**, totaling **+$213.55 million**. They come from the provider’s EBIT, pretax and net income lines and the audit’s financing and tax lines. They combine differences in accounting basis and expected economics. The provider’s historical labeled *Interest Paid* line even shows +$306 million for FY2025, when Moderna filed $314 million of interest income and $8 million of other net expense. That label cannot isolate interest on excess assets. The gaps table shows both the supported scale calculation and the margin-plus-basis residual. [MarketScreener, projected income statements](https://www.marketscreener.com/quote/stock/MODERNA-INC-47437573/finances/) · [Moderna FY2025 Form 10-K, consolidated statement of operations](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm)

## Corrections and changed schedules

F1 replaces the flat fee in A–D. F2 moves B’s first material lung sales to P5 and phases volume through 12, 34, 57, 81, 97 and 102 thousand starts in P5–P10. Its P5 revenue is now $4.598 billion, **14.5% below** the $5.378 billion original size, and its P10 revenue remains $10.670 billion. The other size checks are unchanged and within the 25% band. B’s P10 growth is 3.51%, within two points of \(g=2.5\%\).

**B — Multi-Tumor Adoption.** The operating path still requires material melanoma commercialization and a broad additional lung indication. The revised middle case starts meaningful lung sales in the year ending December 4, 2031. **Resolved by** pivotal results, authorization, coverage and demonstrated capacity in a material nonmelanoma indication, assessed through December 2033.

### A, C and D — financing and owner cash flow lines revised by F1

Amounts are USD millions. Operating income, capex, working capital and closing balance sheets retain the original values for these cases.

| Case | Period | Commitment fee | Interest including fee | Net income to common | Owner cash flow |
|---|---:|---:|---:|---:|---:|
| A, C and D | 1 | 4.86 | 55.74 | -1,864.31 | -1,873.19 |
| A | 2 | 9.45 | 60.33 | -1,592.76 | -1,648.63 |
| A | 3 | 13.31 | 64.19 | -1,143.67 | -1,229.30 |
| C | 2 | 9.45 | 60.33 | -1,098.61 | -1,254.49 |
| C | 3 | 13.31 | 64.19 | -648.55 | -791.19 |
| D | 2 | 9.45 | 60.33 | -765.38 | -768.90 |
| D | 3 | 13.31 | 64.19 | -56.51 | 5.51 |

### B — revised operating, financing and investment schedule

Amounts are USD millions, except lung starts in thousands. The $400 million draw in P2 is included in owner cash flow. Other investment is $10/$15/$20 million in P1–P3 and $25 million each year thereafter.

| P | Lung starts | Revenue | Oncology revenue equivalent | EBIT | Interest | Cash tax | NI | D&A | Capex | Δ working capital | Owner cash flow |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 2,772.46 | 0 | -1,788.57 | 55.74 | 20.00 | -1,864.31 | 237.96 | 255.00 | -18.16 | -1,873.19 |
| 2 | 0 | 2,925.00 | 180 | -1,682.43 | 60.33 | 20.00 | -1,762.76 | 240.37 | 325.00 | -0.70 | -1,461.68 |
| 3 | 0 | 3,065.00 | 420 | -1,596.98 | 92.20 | 20.00 | -1,709.17 | 251.61 | 415.00 | -7.98 | -1,884.58 |
| 4 | 0 | 3,517.00 | 780 | -1,517.84 | 84.80 | 20.00 | -1,622.64 | 272.70 | 550.00 | 17.36 | -1,942.31 |
| 5 | 12 | 4,598.00 | 1,800 | -1,109.36 | 84.80 | 20.00 | -1,214.16 | 307.33 | 650.00 | 62.25 | -1,644.08 |
| 6 | 34 | 6,145.00 | 3,240 | -70.40 | 204.92 | 20.00 | -295.32 | 348.81 | 670.00 | 98.91 | -740.42 |
| 7 | 57 | 7,636.00 | 4,680 | 788.08 | 250.00 | 40.02 | 498.06 | 387.67 | 610.00 | 93.35 | 157.38 |
| 8 | 81 | 9,248.00 | 6,180 | 1,764.04 | 250.00 | 112.61 | 1,401.43 | 415.46 | 550.00 | 110.35 | 1,131.55 |
| 9 | 97 | 10,308.00 | 7,140 | 2,287.32 | 250.00 | 148.26 | 1,889.05 | 433.42 | 657.97 | 56.44 | 1,583.06 |
| 10 | 102 | 10,670.00 | 7,440 | 2,319.75 | 250.00 | 153.94 | 1,915.81 | 461.69 | 887.57 | 16.05 | 1,448.88 |

| B changed balance periods | Closing working capital | Operating invested capital | Financing debt | Operating equity |
|---|---:|---:|---:|---:|
| P4 | 135.52 | 3,507.88 | 4,000.00 | -492.12 |
| P5 | 197.77 | 3,937.80 | 4,000.00 | -62.20 |
| P6 | 296.69 | 4,382.90 | 4,000.00 | 382.90 |
| P7 | 390.04 | 4,723.58 | 4,000.00 | 723.58 |
| P8 | 500.39 | 4,993.47 | 4,000.00 | 993.47 |
| P9 | 556.88 | 5,310.57 | 4,000.00 | 1,310.57 |
| P10 | 578.93 | 5,769.37 | 4,000.00 | 1,769.37 |

The corrected explicit cash-flow PV is **−$3,346.33 million in A, −$5,265.53 million in B, −$2,063.09 million in C and −$3,244.09 million in D**. Terminal PVs remain $2,079.44 million, $6,356.70 million, $2,686.97 million and $150.63 million. I recomputed the four sensitivities from the corrected drivers, including holding P8 margin, capex, D&A and working-capital ratios. The final checks confirmed all balance sheets, the fade, the probability sum and the JSON. [03-refute-recheck.txt](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261204T205446Z-42c6/workings/03-refute-recheck.txt)

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | The flat undrawn-credit fee conflicts with the stepped rates and actual/360 accrual in the filed Ares amendment. [Exhibit 10.1, §2.11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/moderna-firstamendmentexec.htm) | Confirmed, applied | -$0.0045 |
| F2 | Assumption | B’s initial lung sales assumed a compressed approval and launch window after the lead Phase 3 study’s estimated primary completion. [Merck trial dates](https://www.msdclinicaltrials.com/trial/nct06077760/) · [FDA review goals](https://www.fda.gov/media/191112/download#page=17) | Partly confirmed, applied | -$0.7400 |
| F3 | Assumption | The GSK infectious-disease cross-license narrows the legal exclusion available against that rival. [Moderna Q3 release](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm) | Confirmed, applied to moat description | $0.0000 |
| F4 | Assumption | FDA’s updated mRNA quality-control review supplies no new quantitative hurdle or approval delay for this forecast. [FDA CBER notice](https://www.fda.gov/vaccines-blood-biologics/whats-new-biologics/cber-takes-steps-strengthen-regulatory-oversight-quality-control-emerging-technologies) | Rejected | — |
| F5 | Assumption | A replacement for the selected Treasury input could not be established from a newer accessible official observation. [Treasury daily rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612) | Rejected | — |
| F6 | Outside discrepancy | Morningstar’s direct equity research assumes earlier profit and more pipeline value, while the available company and trial evidence leaves those commercial differences unresolved. [Morningstar research](https://global.morningstar.com/de/aktien/moderna-unsere-einschtzung-zur-aktie-nach-den-quartalszahlen) · [Moderna Analyst Day](https://www.nasdaq.com/press-release/moderna-outlines-next-phase-growth-analyst-day-2026-11-12) | Rejected | — |
| F7 | Outside discrepancy | Investing.com’s secondary reporting of broker targets provides insufficient cash-flow, horizon, discount-rate and share-count inputs for a DCF reconciliation. [Broker coverage](https://www.investing.com/news/analyst-ratings/moderna-stock-rating-cut-to-sell-by-deutsche-bank-on-valuation-concerns-93CH-5064671) | Rejected | — |
| F8 | Outside discrepancy | The external FY2026 settlement expense and TTM gross-margin figures fail to reconcile to the filed expense, intangible and reported cost-of-sales lines. [Morningstar direct research](https://global.morningstar.com/de/aktien/moderna-unsere-einschtzung-zur-aktie-nach-den-quartalszahlen) · [Investing.com secondary coverage](https://www.investing.com/news/analyst-ratings/moderna-stock-rating-cut-to-sell-by-deutsche-bank-on-valuation-concerns-93CH-5064671) · [Moderna Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) | Rejected | — |
| F9 | Outside discrepancy | MarketScreener’s consensus aggregator implies a larger P1 loss and a smaller P2 loss than A after time rebasing, with the exact accounting-basis difference unobservable. [Projected income statements](https://www.marketscreener.com/quote/stock/MODERNA-INC-47437573/finances/) | Rejected as a valuation change | — |

## Workings

Like-for-like reruns before applying F1 and F2, in USD per share.

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| A — Melanoma Franchise | $14.63 | $14.63 |
| B — Multi-Tumor Adoption | $23.07 | $23.07 |
| C — Respiratory Diversification | $19.04 | $19.04 |
| D — Seasonal Runoff | $10.37 | $10.37 |
| E — Financial Restructuring | $0.00 | $0.00, unfloored −$2.48 |

## Consensus

| Period | Series | Revenue, USD m | Net income, USD m | EPS on 428.621m shares |
|---|---|---:|---:|---:|
| P1, ends Dec. 4, 2027 | MarketScreener, quarterly rebased | 2,560.80 | -1,988.05 | -$4.64 |
| P1 | Probability-weighted model, conditional on going concern | 2,772.46 | -1,864.31 | -$4.35 |
| P1 | Most likely outcome, A | 2,772.46 | -1,864.31 | -$4.35 |
| P2, ends Dec. 4, 2028 | MarketScreener, approximate rebase | 3,625.57 | -1,138.19 | -$2.66 |
| P2 | Probability-weighted model, conditional on going concern | 2,851.05 | -1,402.82 | -$3.27 |
| P2 | Most likely outcome, A | 2,925.00 | -1,592.76 | -$3.72 |

## Gaps

Gap is consensus net income less A. Scale applies A’s net margin to the revenue difference. The below-EBIT bridge in parentheses is a diagnostic proxy, with its two measurable components shown above.

| Period | Net income gap, USD m | Basis | Scale, USD m | Margin |
|---|---:|---|---:|---|
| P1 | -123.74 | Not computable separately. Below-EBIT proxy **+308.55**. | +142.33 | Not computable separately. Margin plus unidentified basis **−266.07**. With the proxy, margin residual **−574.62**. |
| P2 | +454.57 | Not computable separately. Below-EBIT proxy **+213.55**. | -381.48 | Not computable separately. Margin plus unidentified basis **+836.05**. With the proxy, margin residual **+622.50**. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P8 |
|---|---:|---:|---:|---:|
| A | $15.58 | $13.86 | $14.62 | $15.19 |
| B | $23.20 | $17.74 | $19.88 | $17.78 |
| C | $20.42 | $17.91 | $19.03 | $19.53 |
| D | $10.21 | $10.50 | $10.36 | $10.53 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Melanoma Franchise | 0.35 | $14.62 |
| B | Multi-Tumor Adoption | 0.25 | $20.12 |
| C | Respiratory Diversification | 0.20 | $19.03 |
| D | Seasonal Runoff | 0.15 | $10.36 |
| E | Financial Restructuring | 0.05 | $0.00 |

**Weighted fair value is $15.51 per share.** The probabilities sum to 1.00 and the weighted sum of the printed prices is $15.5070.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.35 → 0.35 | $14.63 → $14.62 |
| F1 | B | 0.25 → 0.25 | $23.07 → $23.08 |
| F1 | C | 0.20 → 0.20 | $19.04 → $19.03 |
| F1 | D | 0.15 → 0.15 | $10.37 → $10.36 |
| F2 | B | 0.25 → 0.25 | $23.08 → $20.12 |

```json
[
  {"name": "Melanoma Franchise", "probability": 0.35, "fair_value": 14.62},
  {"name": "Multi-Tumor Adoption", "probability": 0.25, "fair_value": 20.12},
  {"name": "Respiratory Diversification", "probability": 0.20, "fair_value": 19.03},
  {"name": "Seasonal Runoff", "probability": 0.15, "fair_value": 10.36},
  {"name": "Financial Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```