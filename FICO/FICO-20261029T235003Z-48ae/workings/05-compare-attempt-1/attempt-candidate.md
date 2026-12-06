Completed the comparison. No outside discrepancy met the primary-evidence rule for changing the model, so the scenario value remains **$425.50 per share**.

Full analysis, source ledger, precise locators and limitations: [compare.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/FICO-20261029T235003Z-48ae/compare.md). Reproducible calculations: [compare_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/FICO-20261029T235003Z-48ae/compare_calc.ps1).

Sources were retrieved through **2026-10-29 20:52 CDT**.

## Main findings

- Morningstar’s reported **$780** fair value assumes narrow moat and approximately 10% five-year revenue growth. Its moat downgrade is already reflected in Refute’s terminal-RONIC correction; it causes no further change. The accessible report does not disclose enough segment, reinvestment, discount-rate or share-count detail to reproduce its growth case. [Morningstar report summary](https://sg.finance.yahoo.com/research/reports/MS_0P00000232_AnalystReport_1792623331000/), [republished valuation excerpt](https://www.stockvane.com/quote/fico/valuation/).
- Current consensus is materially above the probability-weighted model. On the closest reproducible adjusted basis, P1 EPS is **$43.73 versus $48.71** consensus and P2 is **$43.76 versus $56.65**. This is unresolved because FICO has not guided FY2027–28 and consensus does not disclose the required segment, margin, SBC and reinvestment schedules. [FICO investor-page estimates](https://investors.fico.com/stock-information), Analyst Forecasts—EPS table.
- Fitch’s RMBS methodology currently benefits Classic FICO because its probability-of-default model was trained on Classic-FICO history. That is a real near-term adoption friction, but not a structural moat: FHFA has published alternative-score histories and Fitch is reportedly developing score translations. [Fitch criteria](https://assets.fitchratings.com/downloadFile?reportType=report&sfReport=false&slug=structured-finance%2Fus-rmbs-rating-criteria-30-04-2026), pp. 5–7; [FHFA policy](https://www.fhfa.gov/policy/credit-scores), July 1 update and interim FAQs.
- Milliman’s FICO-commissioned study found stronger FICO 10T fit statistics in most tested samples, but expressly did not estimate approval, pricing or underwriting effects. That is product merit, not demonstrated paid adoption or a barrier. [Milliman report](https://media.milliman.com/v1/media/edge/images/millimaninc5660-milliman6442-prod27d5-0001/media/Milliman/PDFs/2026-Articles/5-18-26_FICO-Score-10T-VantageScore-4-analysis-credit-mortgage-first-time-homebuyers.pdf), pp. 2 and 8–10.
- VantageScore 5.0 extends the competitive question into auto and unsecured lending, but disclosed production adoption is insufficient to change an outcome probability. [VantageScore release](https://vantagescore.com/resources/knowledge-center/press_releases/vantagescore-launches-all-new-5-0-credit-score-model-delivering-industry-leading-predictive-performance-based-on-post-pandemic-consumer-data-and-novel-attributes), availability and Patelco sections.

The partition remains unchanged: test O5’s capital-break conditions first, then retained-score status and Platform renewal. The resulting 2×2 operating outcomes uniquely assign every non-O5 future.

### Forward earnings comparison

Consensus net income is derived as consensus EPS multiplied by the model’s constant 21.630635 million shares. Model adjusted income equals GAAP net income plus after-tax SBC; forecast excess tax benefits are unavailable.

| Path / basis | P1/FY2027 adjusted NI, USDm | Adjusted EPS | P2/FY2028 adjusted NI, USDm | Adjusted EPS |
|---|---:|---:|---:|---:|
| O1 Dual-engine renewal | 1,056.108 | 48.825 | 1,158.348 | 53.551 |
| O2 Score-funded plateau | 1,013.978 | 46.877 | 1,069.816 | 49.458 |
| O3 Software-led pivot | 872.849 | 40.352 | 809.855 | 37.440 |
| O4 Franchise contraction | 799.408 | 36.957 | 669.557 | 30.954 |
| Operating-outcome blend | **945.891** | **43.729** | **946.468** | **43.756** |
| Investor-page consensus | **1,053.628** | **48.710** | **1,225.375** | **56.650** |
| Model gap | **−107.737** | **−4.981** | **−278.907** | **−12.894** |

## Discrepancies

| Source (quality) | Disagreement | Disposition | Evidence | Per-share effect and direction | Applied |
|---|---|---|---|---:|---|
| Morningstar Oct. 21 (independent research; full report inaccessible) | $780 fair value, narrow moat, 10% five-year growth | Reject value/growth; moat already reflected | Primary adoption evidence supports limited durability; outside schedules are undisclosed | Reported gap **+$354.50** is not a model effect; incremental moat effect **$0.00** | No new application |
| Morningstar preferred-program note | Flat $10 price may be offset by reduced waterfalling | Unresolved | [FICO’s $10 announcement](https://investors.fico.com/news-releases/news-release-details/fico-holds-mortgage-score-pricing-10-lenders-enrolled-preferred) does not disclose enrollment or resulting paid share | Not computable; positive to O1/O2 if retained pulls increase | No |
| BYU Silver Fund (student fund) | $816.16 one-year target; 11.89% WACC; 2.5% terminal growth | Reject as input | Predates September–October adoption evidence and uses a 90% multiples/10% DCF blend | Rate-only diagnostic **−$122.95**; growth-only **+$1.47** | No |
| FICO investor-page consensus (aggregator) | FY2027/28 adjusted EPS 48.71/56.65 versus model 43.73/43.76 | Unresolved | No primary FY2027–28 guidance or analyst schedules | Earnings gaps **−$4.98/−$12.89**; full valuation effect unavailable | No |
| Seeking Alpha (practitioner) | $770.59, 30% FCF margin, strong moat and buyback support | Reject | FCF definition and schedules inaccessible; buyback accretion conflicts with constant shares | Reported gap **+$345.09** is not a causal effect | No |
| Milliman (commissioned practitioner) | FICO 10T more predictive in most samples | Unresolved as adoption; reject as moat | Study does not establish pricing, paid share or broad production adoption | Not computable | No |
| Charlie Wang Research (practitioner) | Six adoption gates and 15% hurdle | Adoption-gate concept already included; reject hurdle | Partition already tests paid share and price; policy fixes `r` at 9.18% | No new effect | No |
| Fitch methodology plus trade report | Classic-FICO history slows private-label substitution | Adopt as topic, not probability | Current criteria support friction; historical datasets and translation work make it time-boxed | Positive O1/O2 near term; unquantifiable | Topic only |
| Social-media Synchrony claim | Synchrony allegedly moved exclusively to Vantage | Reject | Synchrony’s 10-K establishes use for credit monitoring, not exclusive underwriting | **$0.00** | No |

## Topics

| Topic | Mapped outcome | Evidence status | Effect if adopted |
|---|---|---|---|
| Broad Vantage eligibility, aligned fees, Rocket default and UWM score shopping | O3/O4; inverse conditions O1/O2 | Already weighed | Lower FICO paid share and realized price |
| $10 Preferred Program and waterfalling | O1/O2 | Already weighed; terms under-argued | Retention may offset flat price |
| Rating-agency dependence on Classic history | O1/O2 near term | Missing previously; added | Slows private-label substitution temporarily |
| FICO 10T comparative performance | O1/O2 | Under-argued; commissioned evidence | Helps only if converted into paid production share |
| VantageScore 5.0 in cards, auto and unsecured credit | O3/O4 | Missing previously; added | Extends competition beyond mortgages |
| Direct-license/performance-fee model | O1/O2 | Already weighed | Changes price and take rate |
| Platform ARR/DBNRR versus legacy migration | Separates O1/O3 from O2/O4 | Already weighed | Determines whether Software becomes a second engine |
| Workforce reduction and AI execution | All operating outcomes | Savings remain unresolved | Higher margins or weaker execution |
| FY2027–28 consensus earnings | Most consistent with O1 near term | Added as diagnostic; no primary guidance | Would raise early owner cash if a full path supported it |
| Benchmark “language” and moat double-counting | O1/O2 | Corrected in Refute | No terminal excess return without beyond-P10 evidence |
| Bi-merge, tri-merge and score shopping | Score outcomes | Already weighed | Fewer paid pulls favor O3/O4 |
| Political, antitrust and differentiated-pricing risk | All score outcomes | Already weighed | Price constraints favor O3/O4 |
| Debt, ASR and refinancing | O5 and all owner-cash margins | Already weighed | Defined capital break assigns O5 |
| Mortgage cycle, cyber and macro | Cross-cutting | Already weighed | Changes tested economics, not outcome identity |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar $780 | Narrow-moat life: no terminal RONIC above `r` after P10 | **$0.00** | Rate, shares, horizon and detailed schedules undisclosed |
| Morningstar $780 | Five-year revenue CAGR 10% versus model blend 2.61% | — | Segment mix, margins and reinvestment unavailable |
| BYU targets | Discount rate 9.18% → 11.89% | **−$122.95**, to **$302.54** | Mixes WACC with after-interest owner cash |
| BYU targets | All outcome terminal growth → 2.5% | **+$1.47**, to **$426.97** | Standalone DCF result and shares undisclosed |
| BYU targets | Five-year target horizon | — | Target date is not a disclosed DCF horizon |
| Seeking Alpha $770.59 | 30% FCF margin and buyback support | — | FCF bridge, rate, growth, horizon and shares unavailable |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Dual-engine renewal | 29% | $684.34 |
| O2 | Score-funded plateau | 24% | $557.69 |
| O3 | Software-led pivot | 18% | $299.96 |
| O4 | Franchise contraction | 24% | $163.33 |
| O5 | Capital restructuring | 5% | $0.00 |
|  | **Scenario value** | **100%** | **$425.50** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| No Compare-stage discrepancy met the primary-evidence rule for adoption | O1–O5 | **Unchanged** | **Unchanged** |