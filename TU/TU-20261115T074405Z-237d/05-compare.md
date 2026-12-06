# TELUS — Compare

No outside discrepancy warrants changing the refute-adjusted model. The outcomes, probabilities and C$20.32 probability-weighted scenario value remain unchanged.

The principal outside differences are:

- Consensus has C$39 million more adjusted net income than O1 in period 1 but C$115 million less in period 2.
- Morningstar’s August C$20 fair value is numerically near the model but lacks public assumptions, so it neither validates nor changes the model.
- Simply Wall St’s displayed C$33.93 DCF relies on June-quarter data and cannot be aligned with TELUS’s subsequent dividend, guidance and impairment reset.
- BofA’s free-cash-flow and monetization concerns are supported by primary evidence, but those mechanisms were already incorporated in O1, O2, O4 and O5.

All online sources were retrieved November 15, 2026 at approximately 03:59 CT. Amounts are C$ millions except per-share amounts and EPS. **S** denotes a sourced fact, **D** a derived amount and **J** a judgment.

## Comparison basis

- **Security:** TELUS Corporation common shares traded on the NYSE as TU; valuation remains in Canadian dollars on the same common-share class.
- **Valuation date:** November 15, 2026.
- **Diluted shares:** 1,615 million.
- **Discount rate:** 9.56%.
- **Forecast periods:** November 16 through November 15, with period-end cash timing.
- **Cash-flow basis:** normalized net income attributable to common plus D&A, less capex, working-capital investment and other reinvestment, plus net borrowing. SBC remains expensed.
- **Refute-adjusted value:** C$20.320884 per share, with probabilities totaling exactly 1.000000000000.
- Outside ratings, targets and market prices were excluded from the selection of assumptions. No reverse DCF was performed.

The calculation is reproduced in [05-compare-telus.ps1](C:/Users/Dylan/projects/company-reports/TU/TU-20261115T074405Z-237d/workings/05-compare-telus.ps1). Its decimal check was `2 + 3 = 5`.

## Source quality and coverage

| Source | Quality | Date alignment and use |
|---|---|---|
| TELUS SEC filings, Q3 MD&A, releases and presentations | Primary, highest | Controls reported results, guidance, transactions, capital structure and management commitments through November 6, 2026. |
| Morningstar equity-research note | Direct analyst research | Useful for identifying the Digital and Health thesis; its public note omits the valuation schedule, rate and terminal assumptions. |
| QDD Research and StockAnalysis | Data aggregators | Used for consensus. QDD supplies the complete 2026–2028 table but does not identify the underlying estimate provider; StockAnalysis identifies S&P Global as its source but exposes only part of the series publicly. |
| Simply Wall St and GLS Equity | Formula-based aggregators/blogs | Useful only as method diagnostics; their company-specific inputs are incomplete or stale. |
| Investing.com/The Fly summaries of BofA | Secondhand sell-side summaries, low quality | Used only to identify the FCF-reset and monetization topics. The original BofA report was inaccessible. |
| Call transcripts, trade press, forums and customer discussion | Practitioner or secondary evidence | Used as leads. Material claims were checked against TELUS filings or company announcements. |

The principal coverage gaps are the inaccessible full sell-side reports, Morningstar’s detailed valuation model, and the underlying analyst-by-analyst consensus submissions.

## Consensus alignment

QDD’s current table reports the following annual revenue and normalized EPS estimates in Canadian dollars. StockAnalysis independently shows FY2026 revenue around C$20.1 billion and adjusted EPS of C$0.69, but its November 10 snapshot has a different FY2027 headline EPS, confirming some provider dispersion. [QDD Research, “Estimates and valuation,” 2026–2028 rows](https://www.qddresearch.com/can/t/); [StockAnalysis, “Financial Forecast,” lines 137–187 and source note lines 227–228](https://stockanalysis.com/quote/tsx/T/forecast/).

| Fiscal year | Revenue, S | Adjusted EPS, S | Net income on 1,615m shares, D |
|---|---:|---:|---:|
| 2026 | 20,118 | 0.69 | 1,114.350 |
| 2027 | 20,170 | 0.73 | 1,178.950 |
| 2028 | 20,344 | 0.84 | 1,356.600 |

The consensus periods were rebased as follows:

- **Period 1:** 46/365 of FY2026 plus 319/365 of FY2027.
- **Period 2:** 46/365 of FY2027 plus 320/366 of leap-year FY2028.
- Consensus net income is **derived**, not directly published: rebased adjusted EPS × 1,615 million shares.

This adjusted basis is closer to the model’s normalized net income than GAAP consensus would be: the model excludes impairment and restructuring expense from normalized income while charging restructuring cash separately in owner cash flow. Consensus is still not owner cash because its capex, working capital, other reinvestment and financing assumptions are unavailable.

## What the differences mean

In period 1, consensus revenue is C$48 million below O1, but adjusted net income is C$39 million higher. At O1’s 5.598% net margin, the revenue difference explains negative C$2.7 million; the remaining positive C$42.0 million is an inseparable combination of margin and basis differences.

In period 2, consensus revenue is C$192 million below O1 and adjusted net income is C$115 million lower. Scale explains negative C$13.6 million at O1’s 7.064% margin; basis plus margin explains the remaining negative C$101.3 million.

These differences do not support a correction:

- The aggregator does not disclose segment revenue, D&A, finance income, interest, tax, restructuring adjustments or reinvestment.
- TELUS has not issued 2027 guidance; management said it would provide it with fourth-quarter results in February. [StockAnalysis, TELUS Q3 call transcript, concluding guidance discussion](https://stockanalysis.com/quote/tsx/T/transcripts/722359-q3-2026/).
- A two-period earnings estimate cannot establish periods 3–10, terminal economics or owner-cash conversion.

## Outside disagreements investigated

### Digital and Health weakness

Morningstar cut its fair value to C$20 on August 3, principally because it expected weaker TELUS Digital and Health performance. It cited Digital revenue contraction, sub-10% margins and client losses, plus slower Health growth. [Morningstar Canada, “Telus Earnings: Non-Telecom Businesses Drive Horrid Results and Outlook,” Key Metrics and “What We Thought,” lines 49–75](https://global.morningstar.com/en-ca/stocks/telus-earnings-non-telecom-businesses-drive-horrid-results-outlook).

Later primary evidence supports the operating concern:

- Digital Q3 revenue was C$737 million versus C$821 million, and adjusted EBITDA was C$62 million versus C$67 million.
- Health lives covered fell to 154.5 million from 160.6 million; Q3 adjusted EBITDA margin declined to 17.3% from 18.4%.
- Management said hyperscale-client work was being automated faster than replacement AI demand was scaling.

[TELUS, Q3 2026 MD&A, §§5.5–5.6, pp. 25–29](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-2.htm).

The model already represents this evidence through O1’s Health monetization, O3’s requirement for signed customer-backed AI contracts and O4’s Digital automation/Health weakness. Morningstar’s fair-value schedule is unavailable, so its C$20 result is not an adoptable assumption.

### Free cash flow and monetization

A secondhand BofA summary said the firm reduced its 2028 FCF estimate by about 30% and identified monetization execution, cost savings and capex as the decisive debate. [Investing.com, “BofA cuts Telus stock rating on lower cash flow outlook,” August 4, 2026, paragraphs 2–7](https://www.investing.com/news/analyst-ratings/bofa-cuts-telus-stock-rating-on-lower-cash-flow-outlook-93CH-4833727).

Primary evidence confirms the reset in direction:

- TELUS reduced 2026 FCF guidance from C$2.45 billion to approximately C$1.8 billion.
- It delayed the 3.0× leverage target from year-end 2027 to year-end 2028.
- The new plan explicitly depends on organic cash generation, lower capital intensity, the dividend reset and asset monetizations.

[TELUS, FY2025 results and original 2026 targets](https://www.telus.com/en/about/news-and-events/media-releases/telus-reports-strong-and-industry-leading-operational-and-financial-results-for-the-fourth-quarter-and-full-year-2025); [TELUS, Q2 2026 release, “Dividend Reset and Financial Policies” and “2026 Financial Outlook”](https://assets.ctfassets.net/fltupc9ltp8m/3KvDmEmGVUDgr7aFIavStc/3b9906c65cf459c7cc92e86ff70e3d4b/TELUS_Q2_2026_News_Release.pdf).

This is not a new discrepancy: the model starts from the C$1.8 billion guidance, does not assume the former minimum-10% FCF growth target, and separates successful monetization, organic repair, erosion and funding stress.

### Cost savings

Analysts questioned whether the C$900 million savings target was predominantly operating cost or capex. Management clarified that the target is a December 2028 monthly run rate annualized, is roughly 50/50 capex and EBITDA, includes C$150 million of implementation investment and has line of sight to C$250 million of capex efficiencies. Approximately 80% relates to core telecom and 20% to the platform businesses. [StockAnalysis, TELUS Q3 call transcript, RBC Q&A lines 230–243](https://stockanalysis.com/quote/tsx/T/transcripts/722359-q3-2026/).

The model already treats the target as mixed margin and reinvestment improvement rather than adding C$900 million to earnings. O2 requires delivery without material customer loss; O4 captures savings absorbed by pricing, service remediation or restructuring.

### Fair-value methods

Morningstar’s C$20 public note provides neither its rate nor its cash-flow schedule. Simply Wall St’s displayed C$33.93 DCF identifies a DCF method but reports company-analysis data through October 5 and financial data only through June 30—before the Q3 Health impairment and transformation plan. [Simply Wall St, “TELUS Valuation,” lines 47–60 and data-status lines 322–350](https://simplywall.st/stocks/ca/telecom/tsx-t/telus-shares/valuation).

Simply Wall St’s published methodology uses a two-stage, ten-year levered-FCFE model, which matches this run’s explicit horizon but not necessarily its drivers. [Simply Wall St model documentation, “10 year cash flow forecast”](https://github.com/SimplyWallSt/Company-Analysis-Model/blob/master/MODEL.markdown).

An older January 2026 Simply Wall St TELUS analysis disclosed a 7.08% discount rate. Changing only the current model’s 9.56% rate to 7.08% raises the weighted value by C$11.29, but that is a diagnostic of rate sensitivity—not support for a lower rate. The 7.08% observation predates the dividend cut, two impairments, lower guidance and the November Treasury/ERP observations. [Yahoo Finance/Simply Wall St, “Is TELUS Pricing Reflecting DCF Upside And Telecom Competition Risks,” methodology and assumptions](https://finance.yahoo.com/news/telus-tsx-t-pricing-reflecting-221122405.html).

## Findings tables

### Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | QDD’s normalized consensus produces P1 revenue/NI of C$20,163.4m/C$1,170.8m and P2 revenue/NI of C$20,329.1m/C$1,334.7m after date/share rebasing. Against O1, NI differs by +C$39.3m and −C$114.8m. The source supplies no segment, margin, tax, interest or reinvestment assumptions, and another aggregator shows FY2027 estimate dispersion. Recommendation: retain as a two-period diagnostic. | Unresolved | No | Cannot compute for O1–O5 or weighted value without inventing periods 3–10, owner-cash conversion and outcome mapping. |
| **C2** | Outside discrepancy | Morningstar’s August C$20 fair value rests principally on weaker Digital and Health. Q3 primary evidence confirms the operating weakness, but those mechanisms already sit in O1/O3/O4 and the public note omits the valuation schedule and assumptions. | Partly confirmed | No | Cannot compute by outcome or weighted value because rate, cash flows, horizon details and terminal assumptions are unavailable. The C$0.32 difference between published fair value and model value is not an assumption effect. |
| **C3** | Outside discrepancy | Simply Wall St displays a C$33.93 ten-year DCF, but its disclosed company data stop at October 5 and financial data at June 30, before the Q3 Health impairment and transformation disclosures. Company-specific rate, growth, cash-flow and share inputs are unavailable. | Rejected as an aligned comparator | No | Current-method effect cannot be computed. An older 7.08% rate substituted alone gives an **estimate** of O1 +C$12.361; O2 +C$12.540; O3 +C$13.246; O4 +C$7.611; O5 C$0; weighted +C$11.290. This is not the current outside model and is not applied. |
| **C4** | Outside discrepancy | BofA’s secondhand thesis says lower FCF and delayed monetization undermine the prior case. TELUS’s primary disclosures confirm the guidance reset and delayed leverage target, but the refute-adjusted model already uses the revised guidance and makes monetization conditional. | Rejected as a remaining discrepancy | No | O1–O5 and weighted value: C$0.00 incremental effect; the evidence was already embedded before Compare. |

### Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1, ending 2027-11-15 | Outside adjusted consensus | 20,163.447 D | 1,170.809 D | 0.724959 D |
| 1, ending 2027-11-15 | Probability-weighted model | 20,136.281 D | 1,025.378 D | 0.634909 D |
| 1, ending 2027-11-15 | O1, highest-probability outcome | 20,211.097 D | 1,131.512 D | 0.700627 D |
| 2, ending 2028-11-15 | Outside adjusted consensus | 20,329.076 D | 1,334.678 D | 0.826426 D |
| 2, ending 2028-11-15 | Probability-weighted model | 20,344.146 D | 1,253.583 D | 0.776212 D |
| 2, ending 2028-11-15 | O1, highest-probability outcome | 20,521.067 D | 1,449.507 D | 0.897528 D |

### Gaps

Gap is outside adjusted consensus net income minus O1 net income.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1 | **+39.297 D** | Not computable: neither QDD nor its underlying provider publishes the adjusted-NI reconciliation, finance income or forecast share calculation. | **−2.668 D**, using O1’s 5.598470% net margin | Not separately computable. Basis plus margin is **+41.964 D**, which completes the identity with scale. |
| 2 | **−114.829 D** | Not computable for the same reason. | **−13.561 D**, using O1’s 7.063509% net margin | Not separately computable. Basis plus margin is **−101.268 D**, which completes the identity with scale. |

### Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Health, Agriculture and real-estate monetization | O1; conditions O4/O5 | **Already weighed.** Active processes exist, but no signed perimeter, price, taxes or retained ownership are disclosed. | Successful signed transactions support O1; delay or weak proceeds raise O4/O5. |
| PureFibre minority/equitization transaction | O1; conditions O2/O3 | **Already weighed.** Management discusses retaining control while bringing in capital. | Would change sale proceeds, minority claims and debt, not recurring revenue alone. |
| C$900m savings composition | O2; failure conditions O4 | **Already weighed.** Q3 Q&A clarifies roughly 50/50 capex and EBITDA, C$150m implementation investment and C$250m capex line of sight. | Full net delivery without service damage supports O2; nominal savings offset by costs or churn support O4. |
| Wireless stabilization versus regional competition | O2/O4 | **Already weighed.** Q3 mobile revenue rose 1%, ARPU was C$57.22 and churn was 1.01%; management conditions continued strength on a stable market. | Persistent stabilization supports O2; renewed pricing pressure supports O4. |
| Digital client automation | O3/O4 | **Already weighed.** Q3 external revenue declined and management says automation is outrunning replacement AI demand. | Signed replacement work supports O3; continued ramp-downs support O4. |
| AI pipeline and customer-backed infrastructure | O3 | **Already weighed.** Rimouski is sold out, but the C$1bn pipeline is not backlog and C$500m is cumulative revenue. | Only signed value, utilization and customer-funded capex alter O3’s path or probability. |
| Health demand and sale value | O1/O4 | **Already weighed.** Lives covered fell 4%, margins weakened and the recoverable amount remains an accounting estimate, not a transaction price. | A signed price and retained perimeter determine O1; continued churn and weak margins support O4. |
| FCF reset and delayed leverage target | O1/O2/O4/O5 | **Already weighed.** 2026 FCF guidance is C$1.8bn and the 3× target moved to 2028. | Further slippage would lower O1/O2 and raise O4/O5; no new slippage is evidenced. |
| Collective agreement covering more than 3,000 employees | O2/O4 | **Missing from the prior outside-topic table.** TELUS announced ratification on November 2, but the accessible announcement does not disclose wage, outsourcing or restructuring terms. [TELUS Newsroom, November 2 listing](https://www.telus.com/en/about/newsroom). | Material wage or restructuring restrictions would reduce net savings; absent terms, no path or probability change is supportable. |
| AST SpaceMobile integration | O2/O3/O4 | **Missing.** The October 5 announcement confirms a successful network integration test but discloses no launch date, economics or committed revenue. [TELUS/AST SpaceMobile announcement, “Expanding the reach”](https://www.telus.com/en/about/news-and-events/media-releases/TELUS-and-astspacemobile-successfully-complete-first-satellite-to-smartphone-integration-test-on-the-telus-network). | Commercial contracts could add rural coverage revenue or lower terrestrial expansion needs; a test alone has no modeled effect. |
| Norton scam-protection bundle | O2/O4 | **Missing but not material on current evidence.** It is included with new data plans and costs C$3 monthly for eligible existing-plan customers, but partner costs, adoption and retention are undisclosed. [TELUS/Norton announcement, launch and pricing sections](https://www.telus.com/en/about/news-and-events/media-releases/TELUS-and-Norton-team-up-to-bring-advanced-scam-protection-to-Canadians-across-calls-texts-and-emails-included-at-no-extra-cost-with-new-mobility-data-plans). | Demonstrated ARPU or churn improvement would support O2; unsupported product merit does not. |
| Customer-service effects of cost cutting | O2/O4 | **Under-argued but mixed.** Forums contain severe complaints, while Q3 churn improved and a 60,000-evaluation Newsweek/Statista survey included TELUS and Koodo among recognized providers. [TELUS, customer-service survey description, lines 29–36](https://www.telus.com/en/about/news-and-events/media-releases/TELUS-and-Koodo-Included-in-Newsweek-Canadas-Best-Customer-Service-2027-List). | A filed deterioration in churn, complaints or service costs would support O4; anecdotes and an award do not change assumptions. |
| Board transformation expertise | O1–O3 | **New announcement, not an outcome mechanism.** Marc Allera and Bill Thomas join in 2027 with telecom-transformation and audit/risk backgrounds. [TELUS board announcement, lines 27–33](https://www.telus.com/en/about/news-and-events/media-releases/telus-appoints-marc-allera-and-bill-thomas-to-board-of-directors). | Only executed transactions, savings and risk controls affect the outcomes; appointments alone have no effect. |
| Cybersecurity incident | O3–O5 | **Already weighed.** No quantified material misuse or loss has subsequently been disclosed. | A quantified retention, remediation or liability effect would enter margins and possibly funding risk. |

### Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---|---|
| Morningstar, C$20 fair value dated August 3, 2026 | None—the public note does not disclose a convention that can be substituted independently. | Not computable | Discount rate, explicit horizon, terminal return, moat fade, detailed cash flows and share count. |
| Simply Wall St current displayed C$33.93 two-stage FCFE | Explicit horizon: ten years → ten years | **C$0.00** | Current company-specific discount rate, terminal growth, forecast FCFE and denominator. |
| Earlier Simply Wall St TELUS analysis, 7.08% disclosed rate | Discount rate only: 9.56% → 7.08%; current drivers otherwise held unchanged | O1 **+12.361**; O2 **+12.540**; O3 **+13.246**; O4 **+7.611**; O5 **0.000**; weighted **+11.290**, all D estimates | It does not reproduce that outside fair value because the outside cash flows, terminal assumptions and denominator are unavailable; the observation is also pre-reset. |
| GLS Equity DCF, displayed value 20.44 for NYSE TU | No isolated convention disclosed beyond “projected free cash flows discounted at cost of capital.” [GLS Equity, “Nine valuation models for TU”](https://glsequity.com/stocks/tu/) | Not computable | Currency conversion convention, cash-flow forecasts, rate, horizon, terminal growth and diluted shares. |

### Change log

No discrepancy was adopted; therefore, there are no Compare-stage change-log rows.

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Asset-led refocus | 36% | **C$22.24** |
| O2 | Cost-led repair | 32% | **C$22.81** |
| O3 | AI infrastructure scale | 11% | **C$24.47** |
| O4 | Competitive erosion | 18% | **C$12.91** |
| O5 | Funding restructuring | 3% | **C$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **C$20.32** |