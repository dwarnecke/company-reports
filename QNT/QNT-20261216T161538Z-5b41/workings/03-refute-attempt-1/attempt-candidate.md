# Quantinuum refutation

**Corrected probability-weighted fair value is $1.83 per Nasdaq Class A share, up from $1.71.** The main change is recognizing the initial **$56 million Commerce funding tranche** in the four going-concern outcomes. Applying the UK group loss allowance produces a smaller increase. The five outcomes and their probabilities are unchanged.

## Findings

### Independent rebuild

I rebuilt the 60 annual periods from the original revenue, cost and capital drivers, re-keyed the opening inputs from the filings, and calculated owner cash flow, discounts and terminal values independently. Before corrections, the model reproduced **$1.7083051541 per share**. The opening share count reconciles to **45,555,575 Class A shares + 220,260,482 exchangeable units + 5,896,971 award shares = 271,713,028 Class A equivalents**. The awards include gross option dilution under the model’s stated convention. Opening excess assets reproduce at **$1,685.248 million** before the separately valued Commerce right. The financed license is **$59.952 million**. Dividing it by **$1,147.648 million** of invested capital gives `L = 0.052239014053089449…`. The original report copied the last digits incorrectly. Its script used the correct ratio. [Quantinuum, September 2026 Form 10-Q, cover, balance sheet and Notes 7, 11, 12 and 16](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) · [Quantinuum, December 11 Form 424B3, Description of Capital Stock](https://www.sec.gov/Archives/edgar/data/2110105/000162828026078680/quantinuum-424b3.htm)

The Treasury’s latest published observation at the valuation timestamp was **4.84% on December 15, 2026**. Damodaran’s December 1 adjusted-payout premium was **4.62%**. Their decimal sum is **0.0946**. I reproduced the **77-day** cash bridge, the **15-day** 2026 revenue stub and the **350-day** 2027 portion of period 1. FY2026 guidance less filed nine-month revenue implies **$8.715 million to $11.715 million** for Q4, against **$9.050 million** in Q3. The model uses **$10.215 million** in Q4 and **$70.1 million** in calendar 2027, consistent with management’s stated expectation of more than 100% growth in 2027 from the revised base. After the hardware acceptance and stub adjustments, period-1 revenue is **$69.542 million**, operating loss is **$494.681 million** and owner cash outflow is **$526.523 million**. The acceptance and paid-usage assumptions remain estimates. [U.S. Treasury, December 15 nominal par curve, 10-year column](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve) · [Damodaran, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Quantinuum, November 5 release, results and outlook](https://www.sec.gov/Archives/edgar/data/2110105/000162828026071000/q32026earningspressrelease.htm) · [Quantinuum, Q3 call transcript, CFO outlook, p. 8](https://ir.quantinuum.com/static-files/a15ce86a-3077-4bc1-acf4-604b5d2aad88#page=8)

The largest difference between rebuilt and research-sized revenue in periods 5 and 10 is **+0.318%**, for B in period 5. I reproduced the ratio holds from period 15 in A and B and period 8 in C and D. Opening debt earns the modeled coupon, recurring SBC remains an expense, and owner cash flow uses investment and net borrowing as specified. The terminal calculation uses `g / R = 0.030 / 0.0946`, or **31.7125% of NOPAT**. The resulting terminal net investments are **$268.160 million, $43.515 million, $3.138 million and $3.687 million** for A–D. Every operating balance sheet balances through the base and sensitivity runs within **$0.000001 million**. Probabilities sum to **1.00** exactly. [Independent reconstruction and checks](C:/Users/Dylan/projects/company-reports/QNT/QNT-20261216T161538Z-5b41/workings/03-refute-recompute.ps1)

### Outcomes, moats and economics

The outcomes still have distinct qualifying events. A and B separate a sustained competitive advantage from commercial qualification under competition. C requires competitors to qualify while Quantinuum falls short. D requires industry-wide production demand to remain limited. E takes precedence when financing failure ends independent operations. Earlier qualification, faster delivery and greater government procurement can increase results inside the applicable path. DARPA’s October Stage C selections establish credible competing approaches. Quantinuum’s November statement establishes Stage B work and Stage C discussions. The issuer newsroom, EDGAR and DARPA records reviewed on December 16 showed no subsequent announcement that settled a branch. The evidence supports retaining the existing probabilities. [DARPA, October 7 final-stage selections](https://www.darpa.mil/news/2026/four-more-teams-enter-quantum-benchmarking-initiative-final-stage) · [Quantinuum, Q3 release, government programs](https://www.sec.gov/Archives/edgar/data/2110105/000162828026071000/q32026earningspressrelease.htm) · [Quantinuum newsroom](https://ir.quantinuum.com/news-events/press-releases) · [SEC filing index](https://www.sec.gov/edgar/browse/?CIK=0002110105&owner=exclude)

The AERO agreement gives Quantinuum a six-year exclusion on that supplier’s ion traps for quantum computing, running to about **March 2032**. Other fabrication paths and architectures remain available. Integrated trapped-ion operating know-how supports a current capability advantage in tested workloads. Rival error-correction results and the absence of matched commercial cost, uptime and throughput evidence limit its durability. The model gives **`R = r`** in every outcome. The modeled FY2024 and FY2025 book returns of **−15.88%** and **−17.74%** give no basis to raise terminal returns. Operating margins still depend on delivery economics, costs and competition in each case. [Quantinuum, December Form 424B3, AERO agreement and audited financial statements](https://www.sec.gov/Archives/edgar/data/2110105/000162828026078680/quantinuum-424b3.htm) · [Quantinuum researchers, real-time decoding experiment](https://arxiv.org/abs/2612.02257) · [Google Quantum AI, below-threshold error correction](https://www.nature.com/articles/s41586-024-08449-y)

From periods 5 to 10, each additional dollar of modeled sales adds **$0.38 of EBIT in A** and **$0.53 in B**. B’s incremental figure includes the reduction in cash R&D from **$285 million to $180 million**. Its period-10 margin is still **−10.0%**. C and D produce **$4.76 and $1.45 of incremental EBIT per sales dollar**, respectively, because their forecasts remove prototype capacity and large fixed cost budgets. These rates depend on executing the specific retrenchment assumed in each branch. The original no-fade test for D falls from **$1.435 to $0.420 per share**, showing the consequence of retaining period-8 cost and investment ratios. A and B require about **$3.1 billion and $3.2 billion** beyond opening excess cash before recognizing the initial Commerce tranche. The filings establish prior access to equity financing, with no commitment to provide those future amounts. The owner-funding convention makes that cost visible in current equity value. Published usage data and cloud list prices also leave the model’s paid capacity, utilization and delivery-cost assumptions unverified. These gaps constrain confidence in the paths without supporting a specific replacement figure. [Quantinuum, September Form 10-Q, Liquidity and MD&A cost categories](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) · [AWS, Braket reservations and per-shot pricing](https://aws.amazon.com/braket/pricing/) · [IBM Quantum, access pricing](https://www.ibm.com/quantum/products)

### Outside research, read after the internal audit

I ranked company, customer and regulator records first for facts and commitments. The highest-quality outside forecast I could inspect was **Mirae Asset Securities’ original November 3 report**. Its FY2027 and FY2028 revenue estimates are **$92 million and $209 million**, with net losses of **$380 million and $343 million**. Its later forecast reaches about **42% operating margin in 2035**, versus A’s **7.8%** in the year ending December 16, 2035. Mirae’s note shows the difference arising from much greater recurring demand and faster operating leverage. Its forecast includes **$77 million and $65 million** of net nonoperating income in FY2027 and FY2028, so the earnings comparison also has a cash-flow basis difference. The source supplies no owner-cash-flow valuation bridge on this run’s share count and discount rate. Neither booked revenue nor customer spending commitments establish the stronger 2035 economics. The higher-adoption path is already represented within A. [Mirae Asset Securities, November 3 quantum-industry report, pp. 48–51](https://img.securities.miraeasset.com/ezrlink/report/154/20260929085004357_ko.pdf#page=48)

Hilo’s **secondary summary of Morgan Stanley’s August 12 research** describes **$2.5 billion** of 2030 revenue, a **12×** forward EV/sales multiple and a **15.1%** discount rate. At the comparable December 2030 endpoint, this run’s highest branch has **$319.2 million** of revenue. The outside figure rests on a **$10 billion** infrastructure market and **25%** company share. Its discounted sales multiple leaves reinvestment, SBC, future financing and the share bridge unobservable. I checked the strongest commercialization version against the issuer’s Sol and Apollo milestones and HPE’s own integration announcement. HPE is collaborating with eight companies across architectures, and its announcement describes testbeds and interoperability. This supports the partner distribution already in B and supplies no committed volumes for a separate path. [Hilo, August 12 Morgan Stanley report interpretation, valuation and scenarios](https://www.xxquant.com/en/institution/institutional-research/6b6a97585d8f85c48444ac3841a45af7) · [Quantinuum, Q3 release, roadmap](https://www.sec.gov/Archives/edgar/data/2110105/000162828026071000/q32026earningspressrelease.htm) · [HPE, June 15 hybrid collaboration announcement](https://www.hpe.com/us/en/newsroom/press-release/2026/06/hpe-advances-quantum-computing-at-scale-with-expanded-industry-collaborations.html)

MarketScreener and Stock Analysis rank below the original research for methodology but provide useful consensus snapshots. **Sikuli’s independent December 3 note** uses 2028 revenue multiples of **20×–60×**, forward cash and about **270 million shares**. Its statement of zero debt omits the financed license that this run already includes. Its **$46** weighted estimate uses a sales-multiple basis and a different valuation date. **A.L. Capital Advisory’s December 7 AI-assisted page** displays **$71** using **100% broker targets**. Its separately described five-year earnings calculation uses **10.52%** and contributes zero weight to that displayed number. Stock Analysis’s **$72.31** broker mean is a one-year target. None supplies a common owner-cash-flow, dilution and discounting bridge. These prices did not enter the DCF. [MarketScreener, financial forecasts](https://www.marketscreener.com/quote/stock/QUANTINUUM-INC-209670296/finances/) · [Stock Analysis, forecast, dates and methodology](https://stockanalysis.com/stocks/qnt/forecast/) · [Sikuli, December 3 note, valuation and share basis](https://sikulicapital.com/research/QNT_report) · [A.L. Capital Advisory, assumptions, blend weights and disclosures](https://alcapitaladvisory.com/research/equities/qnt.html) · [Quantinuum, September Form 10-Q, balance sheet and Note 7](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm)

### Consensus rebasing and earnings gaps

The consensus diagnostic uses MarketScreener’s quarterly estimates and weights the bordering Q4s by **15/92 and 77/92**. FY2028 less the disclosed first three quarters gives an implied Q4 of **$122.63 million revenue** and **−$104.40 million net income**. That splice is approximate. For FY2027 the published quarterly figures already sum to **$1.63 million less revenue** and **$23.30 million less loss** than the published annual estimates. Period-2 rebased revenue of **$259.43 million** is over twice the model’s highest **$125.55 million**. September RPO supports **$70.07 million** over the first twelve months and **$53.34 million** over the following twelve months, derived. The remaining outside growth requires future orders and conversion. Sol’s scheduled second-half 2027 launch and access commitments make additional turnover plausible, but the primary record gives insufficient support for importing the consensus acceleration. [MarketScreener, annual and quarterly projected income statements](https://www.marketscreener.com/quote/stock/QUANTINUUM-INC-209670296/finances/) · [Quantinuum, September Form 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) · [Quantinuum, Q3 release, Sol schedule](https://www.sec.gov/Archives/edgar/data/2110105/000162828026071000/q32026earningspressrelease.htm)

Consensus EPS below is the rebased vendor net income divided by **271.713028 million** shares. It is a mechanical diagnostic. The vendor’s published EPS series cannot be independently put on this share basis because it gives no forecast share denominator or reconciliation to its net-income series. Its historical September-quarter loss of **$16.95 million** is attributable to the listed parent. The filing reports a **$117.851 million** consolidated loss, including **$100.899 million** allocated to noncontrolling interests. The filing also reports **$14.324 million** of Q3 net interest income, largely from invested cash. Those items establish basis differences worth testing, while the forward consensus gives no amounts that can be allocated to them. Stock Analysis expressly labels its EPS estimates adjusted. The gaps table computes the scale component at D’s net margin, and reports the residual basis and margin together. The probability-weighted forecast is shown both as the **95% subtotal** and conditional on the four going concerns. E has a recovery schedule and supplies no period-1 or period-2 income statement, so a full-outcome operating mean is not computable from the modeled schedules. [MarketScreener, projected statements and per-share ratios](https://www.marketscreener.com/quote/stock/QUANTINUUM-INC-209670296/finances/) · [Stock Analysis, Forecast Financials note](https://stockanalysis.com/stocks/qnt/forecast/) · [Quantinuum, September Form 10-Q, statement of operations, MD&A Interest Income and Note 15](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm)

## Corrections

**F1. Debt-share transcription.** The report now uses `0.052239014053089449…`. Forecasts and values already used that computed fraction.

**F2. UK loss allowance.** HMRC permits up to a **£5 million** annual group deductions allowance, then generally permits carried-forward losses to shelter 50% of eligible profit above that allowance. The model had capped use at 50% from the first dollar. I applied the allowance to the existing single UK tax pool, using the latest published Bank of England rate at review time, **$1.2841 per pound on December 15**, giving **$6.4205 million**. Actual group allocation and qualifying loss balances remain uncertain. The revised schedule uses UK losses earlier and exhausts them earlier in A. Normalized terminal taxes are unchanged. The model continues to exclude the finite post-horizon loss benefit in branches with residual losses. [HMRC, CTM05010, restriction and worked example](https://www.gov.uk/hmrc-internal-manuals/company-taxation-manual/ctm05010) · [HMRC, CTM05140, group allocation](https://www.gov.uk/hmrc-internal-manuals/company-taxation-manual/ctm05140) · [Bank of England, December 15, USD per pound](https://www.bankofengland.co.uk/boeapps/database/Rates.asp?into=GBP)

Only the following explicit operating rows changed. Amounts are corrected USD millions. Tax changes net income, owner cash flow and its present value by the corresponding amount. Balance-sheet and terminal lines recompute to their previous values.

| ID | Period | Cash tax | Net income to common | Owner cash flow | PV of owner cash flow |
|---|---:|---:|---:|---:|---:|
| A | 9 | 11.808 | 188.364 | −26.247 | −11.636 |
| A | 10 | 35.450 | 539.981 | 322.858 | 130.755 |
| A | 11 | 81.611 | 579.077 | 305.751 | 113.125 |
| A | 12 | 158.347 | 581.883 | 317.972 | 107.479 |
| A | 13 | 175.848 | 645.783 | 390.691 | 120.646 |
| A | 14 | 193.615 | 710.652 | 463.801 | 130.844 |
| A | 15 | 211.516 | 776.013 | 536.838 | 138.360 |
| A | 16 | 224.812 | 824.559 | 583.999 | 137.507 |
| A | 17 | 235.679 | 864.234 | 630.059 | 135.531 |
| A | 18 | 244.213 | 895.393 | 667.251 | 131.127 |
| A | 19 | 251.476 | 916.836 | 694.388 | 124.666 |
| A | 20 | 253.608 | 803.091 | 652.842 | 107.078 |
| B | 15 | 0.648 | 16.402 | −60.206 | −15.517 |
| B | 16 | 2.429 | 48.863 | −17.056 | −4.016 |
| B | 17 | 4.692 | 82.529 | 15.773 | 3.393 |
| B | 18 | 7.006 | 116.941 | 49.401 | 9.708 |
| B | 19 | 9.370 | 152.105 | 83.825 | 15.049 |
| B | 20 | 9.519 | 154.319 | 105.543 | 17.311 |
| D | 10 | 0.500 | 8.551 | 6.649 | 2.693 |

**F3. Commerce funding.** The integrated award and share agreement made the first **$56 million** available around the award date without the milestone tests attached to the later **$32 million and $12 million** tranches. Cash can be used only against approved eligible costs and is subject to return and compliance terms. The September filing reported zero draws. The original model counted the legally issued Commerce shares and charged the full research spending in every going-concern path, while assigning zero value to the initial funding right. I credit its use at the end of **period 2** in A–D, conditional on continued eligible research, with both later tranches still at zero modeled value. Period 2 is a timing judgment. The present value is **$46.739 million** per surviving branch. It enters the equity bridge separately from cash on hand and owner operating cash flow. E receives zero credit. [Quantinuum, September Form 10-Q, Note 11, award conditions and equity accounting](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) · [Quantinuum, December Form 424B3, Government Transaction risk factors](https://www.sec.gov/Archives/edgar/data/2110105/000162828026078680/quantinuum-424b3.htm)

| ID | Revised explicit cash-flow PV | Terminal PV | Opening excess assets | Commerce right PV | Unfloored equity |
|---|---:|---:|---:|---:|---:|
| A | −1,919.724 | 1,454.838 | 1,685.248 | 46.739 | 1,267.100 |
| B | −3,061.451 | 221.114 | 1,685.248 | 46.739 | −1,108.350 |
| C | −1,143.200 | 17.232 | 1,685.248 | 46.739 | 606.019 |
| D | −1,318.711 | 23.291 | 1,685.248 | 46.739 | 436.567 |

The full calculations give **$1.8295831** weighted per share. The printed outcome values recompute to **$1.8300** with a probability sum of **1.00**. The JSON parsed and matched all five rows. [Independent audit schedules](C:/Users/Dylan/projects/company-reports/QNT/QNT-20261216T161538Z-5b41/workings/03-refute-audit-schedules.txt) · [Consensus and JSON verification](C:/Users/Dylan/projects/company-reports/QNT/QNT-20261216T161538Z-5b41/workings/03-refute-results.txt)

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The printed debt-share suffix differs from the ratio already used by the model. [September Form 10-Q, balance sheet and Note 7](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) | Confirmed, applied | $0.00000 |
| F2 | Assumption | Applying the UK 50% loss cap from the first dollar omits the group deductions allowance. [HMRC CTM05010 and CTM05140](https://www.gov.uk/hmrc-internal-manuals/company-taxation-manual/ctm05140) | Confirmed, applied | +$0.00087 |
| F3 | Assumption | The initial Commerce tranche is available for eligible costs independently of the later milestone payments, with timing still uncertain. [September Form 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) | Partly confirmed, applied | +$0.12041 |
| F4 | Assumption | The latest issuer and DARPA records support separate qualification, competitive advantage, research demand and distress branches, with no newly resolved outcome. [DARPA selections](https://www.darpa.mil/news/2026/four-more-teams-enter-quantum-benchmarking-initiative-final-stage) · [Issuer releases](https://ir.quantinuum.com/news-events/press-releases) | Rejected | — |
| F5 | Assumption | The AERO contract and published error-correction evidence support only limited durability, consistent with terminal `R` equal to `r`. [December Form 424B3](https://www.sec.gov/Archives/edgar/data/2110105/000162828026078680/quantinuum-424b3.htm) · [Google Quantum AI](https://www.nature.com/articles/s41586-024-08449-y) | Rejected | — |
| F6 | Assumption | Period-1 growth is supported by the disclosed outlook and RPO, while public prices and funding disclosures give insufficient evidence to replace the model’s cost and capacity paths. [Q3 outlook](https://ir.quantinuum.com/static-files/a15ce86a-3077-4bc1-acf4-604b5d2aad88#page=8) · [Q3 Form 10-Q, Note 13 and Liquidity](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) | Rejected | — |
| F7 | Outside discrepancy | MarketScreener, consensus aggregator, implies materially faster period-2 revenue growth than the disclosed procurement and delivery evidence establishes. [MarketScreener forecasts](https://www.marketscreener.com/quote/stock/QUANTINUUM-INC-209670296/finances/) · [Q3 Form 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) | Rejected | — |
| F8 | Outside discrepancy | MarketScreener and Stock Analysis, aggregators, publish earnings series on different or undisclosed bases that do not reconcile to fully distributed normalized income. [MarketScreener figures](https://www.marketscreener.com/quote/stock/QUANTINUUM-INC-209670296/finances/) · [Stock Analysis basis](https://stockanalysis.com/stocks/qnt/forecast/) · [Q3 Form 10-Q, Note 15](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) | Rejected | — |
| F9 | Outside discrepancy | Mirae Asset Securities, original sell-side research, forecasts faster recurring adoption and a 42% 2035 margin that buyer and pricing disclosures do not substantiate. [Mirae, pp. 48–51](https://img.securities.miraeasset.com/ezrlink/report/154/20260929085004357_ko.pdf#page=48) | Rejected | — |
| F10 | Outside discrepancy | Hilo, a secondary sell-side summary, uses a much larger 2030 revenue path and a discounted sales multiple, and the partner evidence supports channel access without a separate committed-scale outcome. [Hilo summary](https://www.xxquant.com/en/institution/institutional-research/6b6a97585d8f85c48444ac3841a45af7) · [HPE partner announcement](https://www.hpe.com/us/en/newsroom/press-release/2026/06/hpe-advances-quantum-computing-at-scale-with-expanded-industry-collaborations.html) | Rejected | — |
| F11 | Outside discrepancy | Sikuli, independent research, uses a forward sales multiple and omits the license obligation in its no-debt description, while A.L. Capital, AI-assisted commentary, displays a broker target blend. [Sikuli valuation](https://sikulicapital.com/research/QNT_report) · [A.L. Capital methodology](https://alcapitaladvisory.com/research/equities/qnt.html) · [Q3 Form 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm) | Rejected | — |

## Workings

These compare the original model with the independent rebuild **before** applying F2 and F3. B and E show raw equity per share alongside the floor.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A · Platform Leader | $4.487 | $4.487208 |
| B · Competitive Utility | $0.000, raw −$4.254 | $0.000000, raw −$4.254464 |
| C · Rival Displacement | $2.058 | $2.058351 |
| D · Research Niche | $1.435 | $1.434602 |
| E · Financial Distress | $0.000, raw −$0.120 | $0.000000, raw −$0.119722 |

## Consensus

USD millions except EPS. Periods 1 and 2 end December 16, 2027 and 2028.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Consensus, rebased diagnostic | 63.26 | −686.03 | −$2.52 |
| 1 | Probability-weighted forecast subtotal, 0.95 coverage | 66.07 | −475.55 | −$1.75 |
| 1 | Weighted model conditional on going concern | 69.54 | −500.58 | −$1.84 |
| 1 | D · Research Niche, most likely | 69.54 | −500.58 | −$1.84 |
| 2 | Consensus, rebased diagnostic | 259.43 | −624.14 | −$2.30 |
| 2 | Probability-weighted forecast subtotal, 0.95 coverage | 100.98 | −432.80 | −$1.59 |
| 2 | Weighted model conditional on going concern | 106.29 | −455.58 | −$1.68 |
| 2 | D · Research Niche, most likely | 95.00 | −386.66 | −$1.42 |

## Gaps

Consensus less D, in USD millions. Scale uses D’s net margin. The residual equals the gap less scale on unrounded figures.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1 | −185.45 | Not computable. The vendor gives no forecast NCI, SBC or investment-income bridge. | +45.25 | Not separately computable. Combined basis and margin residual **−230.70**. |
| 2 | −237.48 | Not computable. The same missing bridge is compounded by the implied Q4 2028 splice. | −669.27 | Not separately computable. Combined basis and margin residual **+431.80**. |

## Sensitivities

Floored USD per share. B is included because its unfloored value changed.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $6.83 | $3.11 | $4.50 | $6.27 |
| B | $0.00 | $0.00 | $0.00 | $0.00 |
| C | $2.15 | $2.30 | $2.23 | $1.68 |
| D | $1.51 | $1.70 | $1.60 | $0.59 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Platform Leader | 0.20 | $4.66 |
| B | Competitive Utility | 0.25 | $0.00 |
| C | Rival Displacement | 0.15 | $2.23 |
| D | Research Niche | 0.35 | $1.61 |
| E | Financial Distress | 0.05 | $0.00 |

**Weighted fair value · $1.83 per Class A share**

## Change log

Values are floored and rounded to cents. B’s unfloored value moves from **−$4.25** to **−$4.08** across the two applied changes. F2 moves A and D by less than a cent and F3 moves B’s raw value while leaving its floor binding.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F2 | A | 0.20 → 0.20 | $4.49 → $4.49 |
| F2 | B | 0.25 → 0.25 | $0.00 → $0.00 |
| F2 | D | 0.35 → 0.35 | $1.43 → $1.43 |
| F3 | A | 0.20 → 0.20 | $4.49 → $4.66 |
| F3 | B | 0.25 → 0.25 | $0.00 → $0.00 |
| F3 | C | 0.15 → 0.15 | $2.06 → $2.23 |
| F3 | D | 0.35 → 0.35 | $1.43 → $1.61 |

```json
[
  {"name": "Platform Leader", "probability": 0.20, "fair_value": 4.66},
  {"name": "Competitive Utility", "probability": 0.25, "fair_value": 0.00},
  {"name": "Rival Displacement", "probability": 0.15, "fair_value": 2.23},
  {"name": "Research Niche", "probability": 0.35, "fair_value": 1.61},
  {"name": "Financial Distress", "probability": 0.05, "fair_value": 0.00}
]
```