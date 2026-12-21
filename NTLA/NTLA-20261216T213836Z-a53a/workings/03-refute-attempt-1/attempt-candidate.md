# Intellia Therapeutics — refutation

**Corrected probability-weighted fair value is $8.20 per share as of December 16, 2026, down from $8.83.** The independent rebuild reproduced the prior value before corrections. Removing the unsupported terminal return premium in the HAE-led cases reduced weighted value by **$0.03**. Carrying terminal borrowing into future interest reduced it by another **$0.60**. The operating forecasts, eight outcomes, and their probabilities are unchanged.

## Findings

### Futures and operating claims

I wrote the six 2036 stories before searching and completed the primary-source challenge and independent valuation before opening analyst research. The primary-source review ran through the valuation date. I found no subsequent Intellia filing or release in that window that changed an outcome. [Pre-search futures](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261216T213836Z-a53a/workings/03-refute-futures.md) · [SEC, Intellia filing history](https://www.sec.gov/edgar/browse/?CIK=1652130) · [Intellia, press releases](https://ir.intelliatx.com/press-releases)

The competitor evidence is strongest against broad uptake, particularly in patients already controlled on chronic therapy. Europe’s Dawnzera authorization permits dosing every two months in eligible attack-free patients. Pharvaris reported positive pivotal results for oral deucrictibant prophylaxis, and Alnylam is targeting a 2030 CM launch for nucresiran if its pivotal program and regulatory review succeed. These alternatives can reach the same patients through different mechanisms. The model already allows for a slow or uneconomic direct HAE launch, ATTR uptake below the addressable market, and lower realized prices. The new evidence strengthens those mechanisms without establishing a better numerical estimate for price, uptake or probability. [EMA, Dawnzera EPAR, use and efficacy](https://www.ema.europa.eu/en/medicines/human/EPAR/dawnzera) · [Pharvaris, CHAPTER-3 pivotal results](https://ir.pharvaris.com/news-releases/news-release-details/pharvaris-announces-positive-topline-data-chapter-3-pivotal) · [Alnylam, Q3 2026 release, TRITON-CM enrollment and launch timing](https://investors.alnylam.com/press-release?id=db6ecd67-f517-425f-ab01-177f9e4aab44)

A later safety restriction is possible even after approval. FDA’s Elevidys decision demonstrates that a serious postmarketing signal can narrow a marketed gene therapy’s label. Elevidys uses a different technology. Intellia’s relevant evidence is the severe liver event in the nex-z program, the resulting hold and the revised trial controls. The existing cases give that risk operating consequences through narrower commercial use, failure of a pivotal program or loss of financing. I found no product-specific evidence for adding a separate delayed-withdrawal probability. Likewise, the adverse Broad priority decision supports the patent-blockade path, while the pending appeal and the distinction between priority and enforceable exclusion support keeping it a low-probability event. [FDA, Elevidys revised indication and boxed warning](https://www.fda.gov/news-events/press-announcements/fda-approves-new-safety-warning-and-revised-indication-limits-use-elevidys-following-reports-fatal) · [Intellia, March 2 Form 8-K, MAGNITUDE hold lift](https://www.sec.gov/Archives/edgar/data/1652130/000119312526084309/d101756d8k.htm) · [Intellia, September Form 10-Q, IP risk factors](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm)

The outcome partition holds. CM success, PN-only success, a self-sustaining direct HAE launch, a licensed HAE niche, funding failure and a binding rights blockade change what the company can do. Ordinary variations in net price and uptake stay inside those outcomes. E’s financing is demanding, but the path explicitly requires a binding strategic bridge. OrbiMed’s conditional tranches provide no evidence that this bridge is assured. The credit agreement also redacts individual commitment expiry dates, so the public evidence cannot settle the quarterly profile of the 0.50% undrawn fee. The probability judgments remain unchanged. [Intellia, September Form 10-Q, Note 10 and liquidity discussion](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm) · [OrbiMed credit agreement, commitment definitions and §8.4](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-ex10_1.htm)

### Reproduction and economic checks

I rebuilt annual sales from paid patients and prices, then recalculated costs, working capital, capex, D&A, tax, debt and owner cash flow. I reproduced the balance-sheet identity for every forecast year and reproduced the original P6-ratio sensitivities. The explicit cash-flow calculation keeps SBC in expense. The two recovery cases also reproduced, including F’s **−$0.27** unfloored value and H’s **$0.19** discounted equity recovery. [Independent PowerShell rebuild](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261216T213836Z-a53a/workings/03-refute-recompute.ps1) · [Full recomputation and balance checks](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261216T213836Z-a53a/workings/03-refute-recomputed.json)

- **Opening figures.** September liquid assets were $156.098 million cash plus $318.012 million current and $140.697 million noncurrent marketable securities, or **$614.807 million**. The bridge reproduced estimated December cash of **$527.877 million** and **$460.859 million** of excess assets after adding $7.982 million of Kyverna and retaining $75 million operating cash. Reported debt was **$75 million face** and **$73.731 million carrying value**, which reproduces `L = 73.731 / 135.516`. The October basic count, September unvested awards and disclosed later grants reproduce **146.943090 million** modeled shares. The cash bridge and diluted count remain estimates because December bank balances and a complete December award roll-forward were unavailable. [Intellia, September Form 10-Q, cover, balance sheet and Notes 8–11](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm) · [Intellia, November Form S-3ASR, Description of Capital Stock](https://www.sec.gov/Archives/edgar/data/1652130/000119312526470525/d150437ds3asr.htm)
- **Rate and timing.** `0.0490 + 0.0462 = 0.0952` exactly. The official Treasury page still did not expose the same-day row in the retrieved view. Two reproductions of that series show 4.90% on December 16, and Damodaran directly reports the December 1 adjusted-payout premium of 4.62%. P1 uses 15/92 of Q4 2026 and 350/365 of FY2027. Its $7.8 million quarterly collaboration assumption is anchored to the latest $7.163 million, with $83.346 million R&D and $46.142 million G&A providing the expense check. Management’s guidance covers launch timing and liquidity into 2028. P1 paid starts and launch expenses are judgments within those constraints. [Treasury, daily nominal curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612) · [GlobalCharts, December 16 curve](https://globalcharts.com/markets/bonds/) · [Arcane, December 16 Treasury observation](https://arcane.markets/markets/rates) · [Damodaran, December 1 ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Intellia, Q3 release, financial results and outlook](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-announces-third-quarter-2026-financial)
- **Scale and reinvestment.** Recomputed P5/P10 revenue in USD millions was A **726.4/370.8**, B **1,916.3/1,715.3**, C **846.4/483.3**, D **45.5/29.25**, E **908.0/1,344.5**, and G **120.0/112.5**. The largest gap against research’s size was A’s P10 revenue, 11.7% below $420 million. No gap exceeded 25%. Margins move with case-specific trial exits, field costs, unit costs and partner participation. The mature working-capital assumptions remain consistent with a specialty-drug payment window, though neither net payment terms nor commercial manufacturing yield is available for Intellia. The original terminal reinvestment formula was correct at its original `R`. The unsupported return input and the financing roll-forward were the errors that affected value. [Intellia, September Form 10-Q, Note 7, manufacturing risks and liquidity](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm) · [Catalyst, FY2025 Form 10-K, Note 2, product payment terms](https://www.sec.gov/Archives/edgar/data/1369568/000119312526071525/cprx-20251231.htm)

## Corrections

**F1. Remove the terminal return premium in A and C.** HAE remains large enough to matter in both paths, and the issued U.S. claims retain a narrow barrier to copying. The claims do not prevent competition from other ways of controlling HAE, and their indicated term ends around 2041. Intellia’s historical operations have yet to show a positive commercial return. The broad pharmaceutical benchmark does not establish that Intellia’s next dollar of incremental capital will earn 12% in perpetuity. I set `R` to **9.52%** and raise terminal reinvestment from **20.83% to 26.26% of NOPAT** in A and C. The margin paths stay intact. Weighted effect **−$0.03**. [USPTO patent 12,781,209, bibliographic record and claims](https://patents.google.com/patent/US12781209B2/en) · [Intellia, FY2025 Form 10-K, statements of operations and segment information](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm) · [Damodaran, U.S. biotech and pharmaceutical return-on-capital benchmarks](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html)

**F2. Carry terminal borrowing into future interest.** In B, P10 debt is **$128.44 million** and P11 borrowing is **$50.08 million**. At a 10% coupon, interest therefore goes from **$12.84 million in P11 to $17.85 million in P12**. Growing P11 owner cash flow mechanically at 2.5% implies only **$13.16 million** of P12 interest. The valuation credited the borrowing but capitalized too little of its future cost.

I retained the P11 owner cash calculation and the required `(g/R) × NOPAT` reinvestment. With P10 debt `D`, P11 net borrowing `B`, debt cost `i` and normalized tax rate `t`, the additional financing reconciliation at P10 is:

\[
-\frac{i(1-t)(B-gD)}{r(r-g)}
\]

This discounts the difference between interest on the actual rolling debt balance and interest implicit in the original growing cash flow. I also recalculated finite tax-shield use using that debt path. An explicit post-P10 roll-forward through P400 independently reproduced the reconciliation. Weighted effect **−$0.60**. D has neither terminal debt nor new terminal borrowing, so its value is unchanged. [Independent terminal roll-forward and geometric check](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261216T213836Z-a53a/workings/03-refute-recompute.ps1)

Only the terminal schedules below changed. First-year interest remains tied to opening debt. The debt adjustment is at P10. The final two columns are present values at December 16, 2026. All amounts are USD millions.

| ID | R | P11 NOPAT | P11 net investment | P11 borrowing | P11 interest | P11 owner CF | P10 Gordon amount before debt adjustment | P10 debt adjustment | PV of corrected terminal value | PV of finite post-P10 tax savings |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 9.52% | 66.23 | 17.39 | 9.46 | 10.30 | 50.57 | 720.43 | −77.30 | 259.04 | 54.05 |
| B | 9.52% | 350.49 | 92.04 | 50.08 | 12.84 | 298.90 | 4,257.81 | −525.96 | 1,503.11 | 0.00 |
| C | 9.52% | 73.20 | 19.22 | 10.46 | 10.15 | 56.82 | 809.41 | −88.89 | 290.21 | 58.11 |
| E | 9.52% | 213.54 | 56.08 | 30.51 | 11.10 | 179.65 | 2,559.12 | −311.25 | 905.39 | 110.72 |
| G | 9.52% | 16.20 | 4.25 | 2.31 | 7.20 | 8.86 | 126.19 | −5.77 | 48.50 | 15.21 |

## Outside views and consensus

I ranked the sources by what they establish. **First**, Intellia’s SEC filings, regulators and original trial results settle reported assets, debt, shares and clinical status. **Second**, dated sell-side research is useful for identifying commercial disagreements. The accessible Barclays evidence was reporting on the note, with its forecast model unavailable. **Third**, dated S&P Global consensus distributed by Simply Wall St and the detailed MarketScreener financial tables provide period estimates. Investing.com and Benzinga provide target distributions, with different analyst samples. **Fourth**, the independent Seeking Alpha article provides an identifiable commercial thesis but limited accessible valuation detail. **Fifth**, ClearThesis’s automated summary provides leads, with funding claims checked against the issuer filing. [Intellia, September Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm) · [The Fly, Barclays initiation](https://www.tipranks.com/news/the-fly/barclays-starts-intellia-at-underweight-on-expected-commercial-headwinds-thefly-news) · [Simply Wall St, Future Growth](https://simplywall.st/stocks/us/pharmaceuticals-biotech/nasdaq-ntla/intellia-therapeutics/future) · [MarketScreener, Projected Income Statement](https://www.marketscreener.com/quote/stock/INTELLIA-THERAPEUTICS-INC-27506682/finances/) · [Seeking Alpha, Aquilina article](https://seekingalpha.com/article/4976185-intellia-therapeutics-a-strong-drug-already-priced-for-its-launch) · [ClearThesis, NTLA updates](https://www.clearthesis.ai/updates/NTLA)

- **Sell-side valuation.** Barclays’s October 6 initiation carried an $8 target and emphasized established HAE and ATTR therapies and slow adoption of expensive treatments. September target actions after FDA filing acceptance ranged from Wedbush’s $13 to H.C. Wainwright’s $25 and Citizens’ $30. Investing.com’s 18-analyst 12-month average was $22.78. These figures differ in publication date, analyst sample and horizon from the December 16 present value. The public excerpts provide no common share bridge, cash-flow convention, discount rate or comparable outcome probabilities. The Barclays commercial objection is substantive and already appears in D and the conditional uptake assumptions in A, B and C. The spread in targets does not identify which operating assumption to change. [The Fly, Barclays initiation rationale](https://www.tipranks.com/news/the-fly/barclays-starts-intellia-at-underweight-on-expected-commercial-headwinds-thefly-news) · [Benzinga, dated analyst actions](https://www.benzinga.com/quote/ntla/price-targets) · [Investing.com, 12-month target panel](https://www.investing.com/equities/intellia-therapeutics-inc-consensus-estimates)
- **Independent valuation and financing.** Aquilina reports an $11.41 fair value, a slow HAE ramp and possible 2027–28 dilution. The accessible excerpt does not establish its valuation date, horizon, discount rate, cash-flow basis or denominator. Its dilution concern is economically relevant in B and E, where owners fund sizeable shortfalls. The model treats those contributions as cash outflows while holding shares constant under the requested policy. Separately, the ClearThesis claim that funding will likely be needed *before* the first launch is unsupported by management’s Q3 outlook, which placed the planned U.S. HAE launch in Q1 2027 and cash runway at least into 2028, excluding launch receipts and later draws. The outlook remains management’s estimate. [Seeking Alpha, Aquilina article, summary](https://seekingalpha.com/article/4976185-intellia-therapeutics-a-strong-drug-already-priced-for-its-launch) · [ClearThesis, Barclays and funding update](https://www.clearthesis.ai/updates/NTLA) · [Intellia, Q3 2026 release, Cash Position](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-announces-third-quarter-2026-financial)
- **Consensus financing.** MarketScreener reports **$274 million forecast FY2026 net cash**. Extending only the model’s remaining Q4 cash run rate from December 16 to December 31 gives roughly **$436 million** of unrestricted cash and securities less face debt. The primary observation is September’s **$539.807 million** on that basis. The outside projection lacks a bridge to actual cash, debt and reinvestment at year-end. Its forecast cash-flow line also lacks a reconciliation to owner cash flow after SBC and net borrowing. The gap remains unresolved as a forecast. [MarketScreener, Forecast Balance Sheet and Cash Flow Forecast](https://www.marketscreener.com/quote/stock/INTELLIA-THERAPEUTICS-INC-27506682/finances/) · [Intellia, September Form 10-Q, balance sheet and Note 10](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm)

For the consensus diagnostic, I used the **December 15** S&P Global series, with MarketScreener’s matching annual revenue and net income figures and its quarterly detail. P1 adds 15/92 of Q4 2026 to FY2027 and removes 15/92 of Q4 2027. P2 includes 15/92 of Q4 2027 and 351/366 of FY2028, using daily allocation for FY2028 because the December-quarter breakout was unavailable. EPS uses **146.943090 million** shares. That rebasing changes EPS presentation and leaves net income unchanged. The unconditional model revenue and earnings averages are **not computable** because F and H carry 8% probability and have recovery waterfalls instead of annual income statements. The operating-path average below reweights the six forecast paths by their combined 92% probability. [Simply Wall St, December 15 forecast vintage](https://simplywall.st/stocks/us/pharmaceuticals-biotech/nasdaq-ntla/intellia-therapeutics/future) · [MarketScreener, annual and quarterly income statement estimates](https://www.marketscreener.com/quote/stock/INTELLIA-THERAPEUTICS-INC-27506682/finances/) · [Consensus rebasing and gap calculations](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261216T213836Z-a53a/workings/03-refute-consensus.ps1)

The gap is **consensus minus A**. Basis is the observable difference in aggregate income below EBIT. Its interest component is **+$3.05 million in P1** and **+$10.64 million in P2**. The remaining **+$7.09 million** and **−$10.97 million** are measurable below-EBIT differences, but their allocation to investment income, taxes, other items or differences in the contributing analyst samples is **not computable**. Scale applies A’s net margin to the revenue gap. A’s negative net margin gives the scale term a positive sign. The margin residual reflects the much larger operating loss consensus projects at the lower revenue level. Neither the vendor earnings lines nor issuer guidance establishes which paid-start or commercial-cost assumptions generated the consensus projections. [MarketScreener, annual and quarterly EBIT, interest and net income rows](https://www.marketscreener.com/quote/stock/INTELLIA-THERAPEUTICS-INC-27506682/finances/)

## Final tables

### Futures

| Angle | Story | Strongest evidence today, cited | Outcome that covers it or finding ID |
|---|---|---|---|
| Trend | By 2036 the collaboration stream has faded and continued development spending forced Intellia to choose between a small commercial franchise and an exit. | Nine-month collaboration revenue fell to $29.870 million from $44.654 million while net loss reached $330.350 million. [Intellia Form 10-Q, nine-month income statement and Note 7](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm) | A and D if HAE supports a smaller business, F if neither asset nor funding can support continuation. |
| Downside | Payers fund a small HAE subgroup and the ATTR benefit–risk profile disappoints, leaving a distressed sponsor and little for common equity. | Aetna uses eligibility controls for marketed HAE treatments, and FDA lifted Intellia’s ATTR hold with added safeguards. FDA has subsequently narrowed eligibility for a different marketed gene therapy after a safety signal. [Aetna, HAE policy](https://www.aetna.com/cpb/medical/data/700_799/0782.html) · [Intellia March 2 Form 8-K](https://www.sec.gov/Archives/edgar/data/1652130/000119312526084309/d101756d8k.htm) · [FDA, Elevidys revised label](https://www.fda.gov/news-events/press-announcements/fda-approves-new-safety-warning-and-revised-indication-limits-use-elevidys-following-reports-fatal) | D or F, with G if PN remains financeable. |
| Attacker | Less frequent or oral chronic HAE drugs win the better-controlled patients, while an established ATTR supplier improves its offering before nex-z achieves scale. | Dawnzera’s European label and Pharvaris’s positive oral prophylaxis trial, plus Alnylam’s reported TRITON-CM enrollment expansion. [EMA, Dawnzera](https://www.ema.europa.eu/en/medicines/human/EPAR/dawnzera) · [Pharvaris, CHAPTER-3](https://ir.pharvaris.com/news-releases/news-release-details/pharvaris-announces-positive-topline-data-chapter-3-pivotal) · [Alnylam, Q3 2026 release](https://investors.alnylam.com/press-release?id=db6ecd67-f517-425f-ab01-177f9e4aab44) | D and E, with penetration and net-price effects inside A, B and C. F3. |
| Break | An enforceable IP block or closure of the financing bridge leaves Intellia unable to carry the two lead programs. | Broad prevailed on remand at the PTAB and the decision is on appeal. The disclosed loan has secured claims and tightly conditioned delayed draws. [Intellia Form 10-Q, IP risk factors and Note 10](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm) | H for a binding IP block, F for financing failure. F4. |
| Upside | Durable HAE results support wider reimbursement and nex-z proves a clinically meaningful cardiovascular benefit, producing two franchises. | HAELO randomized results, FDA priority review and a CM trial designed around hard cardiovascular outcomes. [HAELO, NEJM Results](https://www.nejm.org/doi/full/10.1056/NEJMoa2600931) · [Intellia, priority-review release](https://ir.intelliatx.com/node/12886) · [MAGNITUDE registry](https://clinicaltrials.gov/study/NCT06128629) | B. |
| Other | Public purchasers use outcomes-based payment to make one-time treatment easier to fund, or a rights partner takes over a viable niche. | CMS has invited manufacturers in other indications to apply to its expanded cell and gene therapy access framework. Regional HAE rights have been transferred commercially in an established product. [CMS, CGT model expansion](https://www.cms.gov/priorities/innovation/innovation-insight-cgt-access-model-builds-initial-success-new-therapies-be-added-following) · [BioCryst, European rights transfer](https://ir.biocryst.com/news-releases/news-release-details/biocryst-announces-sale-european-orladeyor-berotralstat-business) | Contract terms condition A–C, while D covers the rights transfer. F5. |

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | The issued HAE claims and Intellia’s prerevenue returns do not establish the 12% terminal return used in A and C. [U.S. patent 12,781,209](https://patents.google.com/patent/US12781209B2/en) · [Intellia FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm) | Confirmed | −$0.03 |
| F2 | Calculation error | The Gordon cash flow credited continuing terminal borrowing without carrying the resulting debt into subsequent interest. [Prior model and independent roll-forward](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261216T213836Z-a53a/workings/03-refute-recompute.ps1) | Confirmed | −$0.60 |
| F3 | Assumption | Wider rival availability is evidence of competitive pressure but does not establish a separate company outcome or a different point estimate for uptake. [EMA, Dawnzera](https://www.ema.europa.eu/en/medicines/human/EPAR/dawnzera) · [Alnylam, Q3 2026](https://investors.alnylam.com/press-release?id=db6ecd67-f517-425f-ab01-177f9e4aab44) | Rejected | — |
| F4 | Assumption | Public patent, clinical and loan terms do not establish a binding platform block or a different timing or probability of funding failure. [Intellia Form 10-Q, Note 10 and risk factors](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm) | Rejected | — |
| F5 | Assumption | CMS’s expanded contract framework establishes a possible access mechanism but no awarded Intellia agreement or independently financeable new franchise. [CMS, CGT model expansion](https://www.cms.gov/priorities/innovation/innovation-insight-cgt-access-model-builds-initial-success-new-therapies-be-added-following) | Rejected | — |
| F6 | Outside discrepancy | S&P Global consensus via Simply Wall St and MarketScreener, dated data aggregators, shows lower revenue and greater losses than A in both periods. [Simply Wall St, forecasts](https://simplywall.st/stocks/us/pharmaceuticals-biotech/nasdaq-ntla/intellia-therapeutics/future) · [MarketScreener, Projected Income Statement](https://www.marketscreener.com/quote/stock/INTELLIA-THERAPEUTICS-INC-27506682/finances/) | Rejected | — |
| F7 | Outside discrepancy | MarketScreener, a data aggregator, projects $274 million FY2026 net cash without an underlying bridge that substantiates a change to the December cash estimate. [MarketScreener, Forecast Balance Sheet](https://www.marketscreener.com/quote/stock/INTELLIA-THERAPEUTICS-INC-27506682/finances/) | Rejected | — |
| F8 | Outside discrepancy | Barclays’s sell-side coverage via The Fly identifies real commercial headwinds, while the dated broker targets and Investing.com’s aggregate lack the inputs for an aligned present-value comparison. [The Fly, Barclays initiation](https://www.tipranks.com/news/the-fly/barclays-starts-intellia-at-underweight-on-expected-commercial-headwinds-thefly-news) · [Investing.com, consensus targets](https://www.investing.com/equities/intellia-therapeutics-inc-consensus-estimates) | Rejected | — |
| F9 | Outside discrepancy | Aquilina’s independent Seeking Alpha analysis gives $11.41 and highlights dilution, with valuation inputs unavailable in the public excerpt and owner funding already charged in this model. [Seeking Alpha, article summary](https://seekingalpha.com/article/4976185-intellia-therapeutics-a-strong-drug-already-priced-for-its-launch) | Rejected | — |
| F10 | Outside discrepancy | ClearThesis’s automated summary suggests prelaunch financing is needed, whereas Intellia’s filing projects runway beyond the planned launch without additional draws. [ClearThesis, funding update](https://www.clearthesis.ai/updates/NTLA) · [Intellia, Q3 Cash Position](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-announces-third-quarter-2026-financial) | Rejected | — |

### Workings

The recomputed column is the independent replication **before** applying F1 and F2. Values are floored for comparison.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — HAE Franchise | $5.87 | $5.87 |
| B — Dual Franchise | $18.83 | $18.83 |
| C — Neuropathy Addition | $5.69 | $5.69 |
| D — Licensed Niche | $0.26 | $0.26 |
| E — ATTR Rescue | $6.29 | $6.29 |
| F — Funding Failure | $0.00 | $0.00 |
| G — Neuropathy Refocus | $1.17 | $1.17 |
| H — Patent Blockade | $0.19 | $0.19 |

### Consensus

Revenue and net income are USD millions. EPS uses the fixed model share count.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | Re-based S&P Global consensus | 84.03 | −443.68 | −$3.02 |
| P1 | Probability-weighted model, all outcomes | Not computable | Not computable | Not computable |
| P1 | Probability-weighted model, conditional on operating paths | 118.98 | −380.31 | −$2.59 |
| P1 | A, highest-probability outcome | 136.23 | −377.56 | −$2.57 |
| P2 | Re-based S&P Global consensus | 214.48 | −357.24 | −$2.43 |
| P2 | Probability-weighted model, all outcomes | Not computable | Not computable | Not computable |
| P2 | Probability-weighted model, conditional on operating paths | 291.45 | −226.54 | −$1.54 |
| P2 | A, highest-probability outcome | 344.09 | −203.52 | −$1.39 |

### Gaps

Consensus minus A, in USD millions. The basis column is the aggregate below-EBIT difference. Detailed attribution beyond the published interest component is not computable.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | −66.1 | +10.1 | +144.7 | −220.9 |
| P2 | −153.7 | −0.3 | +76.7 | −230.1 |

### Sensitivities

USD per share after both corrections. Frozen ratios use P6 margin, capex, D&A and working capital. The no-new-borrowing run permits refinancing of existing principal.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $6.18 | $5.09 | $5.52 | $6.92 |
| B | $20.03 | $15.19 | $16.92 | $18.07 |
| C | $6.01 | $4.84 | $5.30 | $7.01 |
| E | $6.89 | $4.25 | $5.16 | $2.70 |
| G | $1.22 | $1.11 | $1.15 | $1.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | HAE Franchise | 0.35 | $5.59 |
| B | Dual Franchise | 0.30 | $17.38 |
| C | Neuropathy Addition | 0.10 | $5.37 |
| D | Licensed Niche | 0.06 | $0.26 |
| E | ATTR Rescue | 0.08 | $5.43 |
| F | Funding Failure | 0.06 | $0.00 |
| G | Neuropathy Refocus | 0.03 | $1.16 |
| H | Patent Blockade | 0.02 | $0.19 |

The printed probabilities sum to **1.00** and their products with the printed per-share values sum to **$8.1961**. The bare JSON handoff was checked against the table.

**Weighted fair value — $8.20 per share**

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.35 → 0.35 | $5.87 → $5.80 |
| F1 | C | 0.10 → 0.10 | $5.69 → $5.62 |
| F2 | A | 0.35 → 0.35 | $5.80 → $5.59 |
| F2 | B | 0.30 → 0.30 | $18.83 → $17.38 |
| F2 | C | 0.10 → 0.10 | $5.62 → $5.37 |
| F2 | E | 0.08 → 0.08 | $6.29 → $5.43 |
| F2 | G | 0.03 → 0.03 | $1.17 → $1.16 |

```json
[
  {"name": "HAE Franchise", "probability": 0.35, "fair_value": 5.59},
  {"name": "Dual Franchise", "probability": 0.30, "fair_value": 17.38},
  {"name": "Neuropathy Addition", "probability": 0.10, "fair_value": 5.37},
  {"name": "Licensed Niche", "probability": 0.06, "fair_value": 0.26},
  {"name": "ATTR Rescue", "probability": 0.08, "fair_value": 5.43},
  {"name": "Funding Failure", "probability": 0.06, "fair_value": 0.00},
  {"name": "Neuropathy Refocus", "probability": 0.03, "fair_value": 1.16},
  {"name": "Patent Blockade", "probability": 0.02, "fair_value": 0.19}
]
```