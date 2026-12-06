# Johnson & Johnson (NYSE: JNJ) — Compare stage

**Valuation date:** 2026-10-27. **Security:** Johnson & Johnson common stock, $1 par value, NYSE: JNJ. **Currency:** USD; financial amounts are $ billions unless stated.

## Conclusion

No outside disagreement warrants changing the Refute-stage outcomes, probabilities, or **$104.38 per-share** scenario value.

The largest outside valuation difference is methodological. Morningstar’s current **$190** fair value assumes a wide moat, a **7.2%** cost of capital, and midteens or higher returns on invested capital. Its last accessible full report also used a 20-year fade and declining share count. This run uses the policy-mandated **9.19% equity hurdle**, constant diluted shares, and no structural moat after P10.

Changing only the closest comparable Morningstar equity discount rate raises this run’s value by **$34.02/share**, but primary evidence does not permit that substitution. Extending the horizon from P10 to P20 without granting excess returns changes value by **$0.00**. The moat assumption—not the horizon label—is the remaining unquantified difference.

Time-aligned consensus is modestly above the model on revenue but materially above it on net income and EPS. That earnings gap is not a clean forecast disagreement: consensus excludes intangible amortization and special items, while the policy model begins with net income attributable to common and retains amortization. J&J explicitly declines to provide forward GAAP guidance. No supportable adjusted-to-GAAP bridge exists for P1 or P2, so the consensus gap is not adopted.

Outside price targets and the market quote were excluded from the DCF. Full current sell-side reports were inaccessible, creating a disclosed coverage gap.

Full-precision calculations are in [compare_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/JNJ-20261028T021547Z-0357/compare_calc.ps1); its control returned `2 + 3 = 5`.

## Outside-source coverage and quality

1. **Primary evidence—highest weight.** The Q3 2026 10-Q, earnings release, company announcements, trial records, Treasury data, and 2025 10-K determine whether an outside claim changes the model.
2. **Morningstar—high-quality independent research.** Its April 2026 article provides the current fair value, moat thesis, growth view, and cost of capital. The accessible detailed report is from July 2025, so its stage assumptions and share count are diagnostic rather than current facts.
3. **Sell-side research—potentially high quality but incompletely accessible.** Stifel’s Firefly/Sail discussion was available through a secondary excerpt. Full UBS, RBC, Wells Fargo, Leerink, and other reports were unavailable.
4. **Consensus aggregators—medium quality.** Tenet reports collection dates, contributor counts, ranges, and basis caveats; StockAnalysis identifies S&P Global Market Intelligence as its provider. Neither supplies a forward GAAP reconciliation.
5. **Automated models, blogs, and student research—low weight.** Their disclosures are useful for identifying conventions, but their values rely partly on market multiples, price targets, stale inputs, or unsupported terminal returns.

## P1 and P2 consensus comparison

Tenet’s October 21, 2026 panel reports FY2026/FY2027/FY2028 revenue of **$101.2B/$107.9B/$116.7B**, net income of **$27.1B/$28.3B/$33.8B**, and EPS of **$11.11/$11.60/$13.97**. FY2028 EPS has only five contributors ([Tenet, “full consensus” table](https://tenetinvesting.com/stock/JNJ/analyst)).

P1 uses 68/98 of the FY2026 fourth-quarter consensus stub plus the model’s FY2027 fraction. P2 uses the remaining FY2027 fourth quarter plus the corresponding FY2028 fraction. The FY2026 stub is isolated using J&J’s reported 9M26 adjusted net income of **$20.034B** and adjusted EPS of **$8.19** ([Q3 release, reconciliation table](https://www.investor.jnj.com/investor-news/news-details/2026/Johnson--Johnson-reports-Q3-2026-results-raises-2026-guidance/default.aspx)).

| Twelve months ending | Model revenue | Consensus revenue | Model net income | Consensus net income | Model EPS | Consensus EPS | Interpretation |
|---|---:|---:|---:|---:|---:|---:|---|
| **P1: 2027-10-26** | $105.333B | $106.378B | $21.350B | $27.994B adjusted | **$8.72** | **$11.49 adjusted** | Revenue is 1.0% below consensus. The $6.644B/$2.77 earnings gap lacks a forward GAAP bridge. |
| **P2: 2028-10-26** | $109.821B | $115.080B | $22.100B | $32.788B adjusted | **$9.03** | **$13.53 adjusted** | Revenue is 4.6% below consensus. The $10.687B/$4.51 gap also reflects basis differences and thin FY2028 coverage. |

J&J’s reconciliation demonstrates the size and instability of the basis difference: 9M26 reported net income was **$10.979B**, while adjusted net income was **$20.034B** after excluding $3.014B of amortization, $4.755B of litigation, and other specified items ([Q3 release, GAAP reconciliation](https://www.investor.jnj.com/investor-news/news-details/2026/Johnson--Johnson-reports-Q3-2026-results-raises-2026-guidance/default.aspx)). Neither adjusted consensus net income nor EPS can replace the owner-cash bridge.

## Main disagreements

### Morningstar’s wide moat and $190 value

Morningstar raised fair value to **$190**, expected mid-single-digit five-year top- and bottom-line growth and broadly flat margins, and classified J&J as wide moat based on pharmaceutical IP and device switching costs. It expected midteens or higher ROIC against a 7.2% cost of capital ([Morningstar, “Why This Popular Core Stock Is a Sell”](https://www.morningstar.com/stocks/why-this-popular-core-stock-is-sell)).

The accessible detailed report used a **7.5% cost of equity, 7.2% WACC, 3.5% Stage II EBI growth, 20% Stage II investment, year-20 perpetuity, and 2,407M projected shares** ([Morningstar report, p. 14](https://invest.firstrade.com/ms/equity_reports/sr/2025/0P0000032S_20250716_RT.pdf)). Its methodology gives wide-moat companies a 10–15-year or longer fade before RONIC reaches WACC.

Primary evidence does not support importing that moat life:

- DARZALEX and TREMFYA have named 2029–2032 patent boundaries.
- Orthopaedics—the clearest physician-training switching-cost example—is being separated.
- No filing quantifies a durable price premium, retention advantage, or lower unit cost for the retained device franchises.

Installed workflows can support O1/O2 probabilities without supporting structural excess terminal returns.

### Automated cash-flow models

Fundamentalytics starts with **$21.1B of FCFF**, grows it 6.9% and 6.7% in the next two years, fades to 2.5%, and discounts at 8.5% ([Fundamentalytics valuation method](https://fundamentalytics.com/stocks/jnj/)). That is not the policy owner cash. J&J’s approximately $21B company “free cash flow” is CFO less capex and does not separately deduct acquired IP, capitalized milestones, or accrued legal-liability payments.

The Refute-stage owner-cash baseline is **$17.509B** and separately deducts the talc reserve. Substituting the outside aggregate would erase those differences and mix FCFF with an equity-cash convention.

Fair Price Index blends DCF, peer multiples, and analyst targets. MCH uses an exit-multiple terminal value and reports that P/E explains 77% of its Monte Carlo variance. The Henry Fund’s September 2024 report uses a 6.66% WACC and **43.17% continuing ROIC**. These conventions are not supported by current primary operating evidence.

## Discrepancies

| Source (quality) | Disagreement | Disposition | Evidence | Per-share effect and direction | Applied |
|---|---|---|---|---|---|
| Morningstar, April 2026 plus July 2025 detailed report (**high-quality; detailed report stale**) | $190 fair value; wide moat; 7.2% WACC/7.5% cost of equity; 20-year fade; declining shares. | **Reject rate and structural-moat adoption; diagnostic only.** | Treasury plus ERP require 9.19%. Patent boundaries and the Orthopaedics separation do not establish 20-year excess returns for JNJ common. | Rate only: **+$34.02** using 7.5% equity rate. Mechanical 7.2% WACC: **+$42.61**, but WACC is not the owner-equity-cash rate. Share count only: **+$1.80**. Moat effect is positive but not supportably computable. | **No** |
| Morningstar product forecasts (**high-quality research; current figures reproduced by a secondary site**) | Tremfya $16B, Icotyde $7B, Inlexzo $3B peak sales; 6.4% 2025–30 revenue CAGR ([StockVane, Morningstar section](https://www.stockvane.com/quote/jnj/valuation/)). | **Unresolved.** | Product status is primary evidence, but no primary source establishes peak sales or paid access. | Positive for O1/O2; not computable without timing, margins, attrition, and reinvestment. | **No** |
| Tenet/S&P Global consensus (**medium-quality aggregator**) | P1/P2 adjusted EPS of $11.49/$13.53 versus modeled $8.72/$9.03; higher revenue. | **Unresolved; reject substitution.** | Consensus excludes amortization and special items. J&J provides no forward GAAP bridge. | Upward, but no valid DCF effect can be calculated because earnings basis and related reinvestment are missing. | **No** |
| Stifel excerpt (**sell-side; full report inaccessible**) | $0.08 Firefly and $1.28 Sail 2027 adjusted-EPS dilution. | **Already incorporated.** | Firefly’s announcement confirms $1B consideration, a Q3 2026 IPR&D charge, and $0.08 2027 dilution ([J&J transaction announcement](https://www.investor.jnj.com/investor-news/news-details/2026/Johnson--Johnson-Completes-Acquisition-of-Firefly-Bio-Inc--to-Advance-Next-Generation-Oncology-Innovation/default.aspx)); Sail amounts are filed. | **$0 incremental**. The model already includes elevated P1/P2 reinvestment, and Refute excluded Sail’s unquoted interest from excess assets. | **No new application** |
| Fundamentalytics (**automated DCF**) | Approximately $180 from $21.1B FCFF, 8.5% discount rate, and high cash growth. | **Reject.** | Cash flow omits the policy’s separate acquired-IP and legal-liability treatment and uses a firm-cash/WACC convention. | Rate-only mechanical effect: **+$11.59**. Cash-definition effect is upward but not separately computable. | **No** |
| [Henry Fund, September 2024](https://henryfund.tippie.uiowa.edu/sites/henryfund.tippie.uiowa.edu/files/2025-09/f24_JNJ.pdf), pp. 31–32 (**student research; stale**) | $167 DCF, 6.66% WACC, 6.9% cost of equity, and 43.17% terminal ROIC. | **Reject.** | Inputs predate material acquisitions, transactions, current talc settlement, guidance, and the Orthopaedics plan. Terminal ROIC lacks a structural moat. | Cost-of-equity-only effect: **+$52.36**. Its 2,533M shares alone produce **−$3.48**. | **No** |
| [Fair Price Index](https://www.fairpriceindex.com/stock/JNJ/reports/2026-10-17) and [MCH](https://www.mchanalysis.com/research/jnj-research-2026.html) (**automated/blog research**) | Values driven partly by current multiples, targets, or exit multiples. | **Reject.** | FPI weights DCF 50%, relative value 30%, and analyst targets 20%; MCH says P/E drives 77% of Monte Carlo variance. | Upward but not a separable owner-cash effect. | **No** |
| Current sell-side reports (**coverage gap**) | Full assumptions, schedules, and methods unavailable. | **Unresolved coverage gap.** | Only ratings, targets, and selected summaries were accessible through the [S&P Global aggregation](https://stockanalysis.com/stocks/jnj/forecast/). | Not computable. | **No** |

## Topics

| Topic | Mapped outcome | Evidence status | Effect if adopted |
|---|---|---|---|
| 2027 patent and price-negotiation burden versus replacement launches | O1/O2/O3 | **Already weighed.** Q3 filings identify STELARA/OPSUMIT erosion and marketed renewal growth. | Stronger replacement raises O1/O2; persistent erosion raises O3. |
| Morningstar peak forecasts for Tremfya, Icotyde, and Inlexzo | O1/O2/O3 | **Under-argued and unverified.** | Adoption would raise renewal revenue and O1/O2 probability/value but requires paid-access and reinvestment evidence. |
| Device switching costs and distribution | Terminal economics, O1–O4 | **Under-argued.** The clearest cited example is Orthopaedics, which is being separated. | Would lengthen excess-return fade; not adopted. |
| Firefly and Sail spending and dilution | O1/O2/O3 | **Already weighed.** Transaction amounts and structures are official or filed. | Success enlarges renewal; exercise and R&D reduce near-term cash. |
| MedTech weakness, Abiomed/Impella, PFA competition, and OTTAVA placements | O2/O4 | **Already weighed.** Q3 MedTech grew 2.5%, with both weak and growing franchises. | Prolonged multi-platform weakness drives O4; uneven recovery remains O2. |
| Orthopaedics separation and December 2026 investor event | O2/O4 and P1 calibration | **Already weighed; future event absent at valuation date.** | Terms and stranded costs may alter O2/O4 when disclosed. |
| Talc execution and claimant participation | All; O5 only upon capital failure | **Already weighed and corrected.** Refute deducted the after-tax present-value reserve. | Payment timing affects annual cash, not current value unless the reserve changes. |
| Milvexian LIBREXIA Phase 3 | O1/O3 | **Missing previously.** LIBREXIA-STROKE is Phase 3, enrollment complete, with an October 15, 2026 trial end, but no posted results ([J&J trial record](https://clinicaltrials.jnj.com/en/study-detail/NCT05702034)). | Positive efficacy/safety would enlarge renewal; failure contributes to O3. No results means no probability change. |
| October ICOTYDE and TREMFYA data | O1/O2/O3 | **Previously broad, but specifically under-argued.** J&J reported sustained ICOTYDE responses without new safety signals and positive TREMFYA fistula-remission findings ([ICOTYDE](https://www.investor.jnj.com/investor-news/news-details/2026/New-Johnson--Johnson-ICOTYDE-icotrokinra-long-term-data-demonstrate-robust-2-year-results-in-the-treatment-of-adults-and-adolescents-with-plaque-psoriasis/default.aspx); [TREMFYA](https://www.investor.jnj.com/investor-news/news-details/2026/New-TREMFYA-guselkumab-study-shows-consistent-perianal-fistula-remission-across-key-Crohns-disease-patient-subgroups/default.aspx)). | Supports product merit but lacks incremental paid volume, price, or approval evidence needed to change probability. |
| Pricing, IRA/MFP, macro, tariffs, and supply shocks | Conditions O1–O3 | **Already weighed as cross-cutting conditions.** | Affect net price and margins; do not form separate outcomes. |

Milvexian is the only newly identified topic. It is contingent pipeline evidence and fits the existing renewal-versus-erosion partition. It creates no overlap and leaves the partition mutually exclusive and jointly exhaustive.

## Bridge

The bridge begins with **$104.38** and changes one convention at a time. None is applied.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar | Equity discount rate `9.19% → 7.50%` | **+$34.02 → $138.40** | — |
| Morningstar | Mechanical use of FCFF WACC `9.19% → 7.20%` in the equity-cash schedule | **+$42.61 → $146.99** | Conceptually mismatched; shown only to locate the rate gap. |
| Morningstar | Diluted shares `2,448.6M → 2,407M` | **+$1.80 → $106.18** | Policy requires constant research-stage diluted shares. |
| Morningstar | Explicit horizon `P10 → P20`, retaining 2.5% growth and RONIC equal to the discount rate | **$0.00 → $104.38** | Horizon length alone creates no value. |
| Morningstar | Maintain wide-moat excess RONIC through year 20 | — | No supported post-P10 NOPAT, investment, or moat-benefit schedule exists. |
| Morningstar | Change owner cash to FCFF and subtract debt | — | Updated FCFF schedules and legal/IP cash treatment are unavailable. |
| Fundamentalytics | Mechanical discount-rate change `9.19% → 8.50%` | **+$11.59 → $115.97** | Its rate is WACC and its $21.1B FCFF is not policy owner cash. |
| Henry Fund | Equity discount rate `9.19% → 6.90%` | **+$52.36 → $156.73** | Its 43.17% continuing ROIC is unsupported. |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| No outside discrepancy was supported by primary evidence strongly enough to alter an outcome, probability, or cash-flow value. | O1–O5 | **Unchanged** | **Unchanged** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Innovation Compounding | 25% | **$138.42** |
| O2 | Managed Renewal | 45% | **$103.43** |
| O3 | Exclusivity Squeeze | 20% | **$76.68** |
| O4 | Platform Dislocation | 9% | **$87.71** |
| O5 | Capital Failure | 1% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$104.38** |