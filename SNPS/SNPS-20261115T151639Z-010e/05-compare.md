# SNPS — Compare

The outside review produces **no model, outcome or probability change**. The corrected probability-weighted value remains **$226.71 per share**.

The largest apparent disagreement—outside adjusted EPS versus modeled net income—is primarily an accounting-basis difference: consensus excludes acquired-intangible amortization and SBC, while the policy requires both to remain expenses in normalized net income. Amortization is subsequently added back through D&A in owner cash; SBC is not. Outside fair values rely on inaccessible assumptions or market-multiple terminals unsupported by primary evidence.

Classification: **S** = sourced fact, **D** = derived amount, **J** = judgment. Dollar figures are USD millions unless stated otherwise. Sources were retrieved November 15, 2026, approximately 10:30 CST.

## Comparison basis

- Valuation date: **November 15, 2026** (S, PowerShell `Get-Date`).
- Corrected scenario value entering this stage: **$226.713318 per share** (D).
- Common hurdle: **9.56% = 5.15% Treasury + 4.41% implied ERP** (D), from the [Treasury Daily Par Yield Curve, November 13 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Damodaran, Equity Risk Premiums, November 1 trailing-12-month adjusted-payout series](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Diluted shares: **190.684646 million** (D/J), from 191.636646 million August 24 cover shares, less the 1.735 million initial ASR delivery, plus 0.783 million latest-quarter common-equivalent dilution. See [Synopsys July 2026 Form 10-Q, cover](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm) and [October 5 Form 8-K Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/883241/000119312526413359/d830308dex991.htm), lines describing the initial delivery.
- Excess assets: **$2,107.669 million**, unchanged from the refute-stage correction.
- Period 1 ends November 15, 2027 and comprises 350 days of FY2027 plus 15 days of FY2028. Period 2 comprises 350 days of FY2028 plus 15 days of FY2029.
- No analyst rating, target price, market quote or reverse DCF entered any assumption.

Calculations reproduce in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/SNPS/SNPS-20261115T151639Z-010e/workings/05-compare-consensus.ps1).

## Source quality and coverage

| Rank | Source class | Sources and use | Limitation |
|---:|---|---|---|
| 1 | Primary company, SEC and partner records | Synopsys filings, Investor Day targets, Amazon/OpenAI/TSMC/Infineon announcements and NVIDIA partnership terms. These alone may change the model. | Partnership releases usually omit revenue timing, costs and margins. |
| 2 | Established independent research | Morningstar’s August 27 company report and September 8 fair-value article. | The detailed report and valuation method were subscriber-only/HTTP 403. |
| 3 | Original sell-side | Morgan Stanley was available only through a Hilo “report interpretation.” | The original report and model were inaccessible; no sell-side figure was adopted. |
| 4 | Data aggregators | QDD, StockAnalysis and PerpEquities supplied dated consensus diagnostics. | Broker contributions, adjustment definitions and detailed cash-flow forecasts are unavailable. |
| 5 | Transparent blog/model | MCH disclosed its 9% rate, five-year horizon and 26× terminal multiple. | Inputs were set June 27; balance-sheet data were dated October 31, 2025; its underlying FCF schedule was not fully reproducible. |
| 6 | Practitioner/social discussion | Reddit surfaced IP-mix, monopoly and AI-substitution theses. | Unverified and sometimes explicitly AI-assisted; used only to identify questions. |

The FY2029 diagnostic is particularly weak: the [PerpEquities consensus table](https://perpequities.com/stocks/snps-perp/financials), “Outlook—Consensus estimates,” reports only **one** EPS contributor for FY2029. It is retained solely for Period 2’s 15-day tail.

## Consensus alignment

Annual inputs:

| Fiscal year | Revenue | Adjusted EPS | Evidence |
|---|---:|---:|---|
| FY2027 | 11,026 | $18.71 | [QDD Research, “Estimates and valuation,” 2027 row](https://www.qddresearch.com/us/snps/) (S) |
| FY2028 | 12,536 | $22.99 | Same table, 2028 row (S) |
| FY2029 | 14,600 | $28.61 | [PerpEquities, “Outlook—Consensus estimates,” FY2029 row](https://perpequities.com/stocks/snps-perp/financials); one contributor (S) |

StockAnalysis independently labels its forecast EPS as **non-GAAP adjusted** and identifies S&P Global Market Intelligence as its forecast source. See [StockAnalysis, “Financial Forecast” and data-source notes](https://stockanalysis.com/stocks/snps/forecast/). QDD describes historical EPS as normalized. Broker-level adjustment policies remain inaccessible, so treating the series as company-style adjusted EPS is a diagnostic judgment, not a sourced fact.

Rebasing formulas:

- Period 1 series: `(350 × FY2027 + 15 × FY2028) / 365`.
- Period 2 series: `(350 × FY2028 + 15 × FY2029) / 365`.
- Rebased consensus net income: `rebased EPS × 190.684646 shares`.
- Probability-weighted model series: sum of each outcome’s line multiplied by its unchanged probability.

Management’s current primary guidance is FY2027 revenue of **$11.1–$11.2 billion**, GAAP EPS of **$8.16–$8.61**, non-GAAP EPS of **$19.04–$19.12**, and 190–192 million diluted shares. The reconciliation identifies acquired amortization of $1.540–$1.550 billion, SBC of $960–$980 million and restructuring of $50–$100 million. See [Synopsys, “2026 Investor Day,” FY2027 target and reconciliation tables](https://news.synopsys.com/2026-09-30-Synopsys-Details-Growth-Strategy-and-Long-term-Financial-Model-at-2026-Investor-Day).

### Net-income gap construction

O3 already normalizes restructuring and applies the guided 18% tax rate. Therefore restructuring is not a basis difference between consensus and O3. The model-comparable known FY2027 basis is:

- Acquired amortization: `$1,545 × 82% × 350/365 = $1,214.836` (D).
- SBC: `$970 × 82% × 350/365 = $762.712` (D).
- Known basis total: **$1,977.548** (D).

The full company adjusted-EPS reconciliation would produce $1,955.562 over 350 days, but that includes restructuring and an undisaggregated tax-adjustment line and therefore is not the correct model-comparable basis.

Period 1’s remaining $112.144 residual includes the unavailable 15-day FY2028 amortization/SBC basis and any genuine margin difference. It cannot be labeled entirely as margin. For Period 2, no primary FY2028–FY2029 reconciliation exists, so basis and margin cannot be separated.

## Outside valuation diagnostics

### MCH

[MCH Analysis, “DCF—explicit-period cash flows”](https://www.mchanalysis.com/research/snps-research-2026.html) reports a **$416** DCF using a 9.0% rate, five explicit years and a 26× final-year FCF terminal, with 84% of enterprise value in the terminal. It also charges SBC through one year of 2.5% dilution rather than expensing it in FCF.

Applying only its disclosed valuation conventions sequentially to this run’s owner-cash paths gives:

1. Change 9.56% to 9.0%: **$226.71 → $247.94**, or **+$21.22**.
2. Shorten the explicit forecast to five years while retaining Gordon: **$247.94 → $248.98**, or **+$1.04**.
3. Replace Gordon with 26× Period-5 policy owner cash: **$248.98 → $331.52**, or **+$82.54**.

The remaining **$84.48** to MCH’s $416 cannot be reproduced. Its undisclosed detailed FCF schedule, different SBC/share convention, stale balance sheet and different FCF definition prevent a valid residual bridge. None of these conventions is primary evidence supporting a model change.

### Morningstar

Morningstar published a **$520 fair-value estimate**, wide-moat rating and High uncertainty assessment. See [Morningstar, “11 New 4-Star Stocks This Week,” Synopsys section](https://www.morningstar.com/stocks/11-new-4-star-stocks-this-week-3) and [“Synopsys Is a Foundational Piece of the Semiconductor Industry”](https://www.morningstar.com/company-reports/1497710-synopsys-is-a-foundational-piece-of-the-semiconductor-industry). The detailed method, discount rate, horizon, terminal return and share count were inaccessible, so no convention bridge is possible.

## New-topic review

Two primary announcements were not explicitly isolated in the earlier outside-topic table:

- Synopsys and TSMC disclosed certified A14 flows, agentic workflows, expanded advanced-node IP and multi-die enablement. The release contains technical milestones but no contract revenue or margin economics. See [Synopsys/TSMC, September 23 announcement](https://investor.synopsys.com/news/news-details/2026/Synopsys-and-TSMC-Partner-to-Accelerate-AI-Systems-Innovation-with-Agentic-AI-and-Advanced-Design/default.aspx), “New collaborations” and “Providing a Foundation” sections.
- Synopsys and Infineon expanded their automotive virtual-prototyping collaboration with an AURIX RC1 VDK. The announcement contains potential customer cost savings but no Synopsys contract amount, price or adoption commitment. See [Synopsys/Infineon, November 10 release](https://news.synopsys.com/2026-11-10-Synopsys-Advances-Virtual-Development-of-Next-Generation-Automotive-and-Physical-AI-Applications-with-Infineon-AURIX-TM-RC1-Microcontroller-Family?asPDF=1), PDF p. 1, “What’s New” and “A Closer Look.”

Both condition O1/O3 but do not support changing their paths or probabilities.

The retail claim that the Ansys combination and NVIDIA relationship create a “monopoly” is contradicted by primary evidence: NVIDIA expressly says its Synopsys partnership is **not exclusive** and NVIDIA continues to work with the broader EDA ecosystem. See [NVIDIA, “NVIDIA and Synopsys Announce Strategic Partnership,” Joint Development section](https://nvidianews.nvidia.com/news/nvidia-and-synopsys-announce-strategic-partnership-to-revolutionize-engineering-and-design).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | **Adjusted consensus is not comparable to policy net income.** QDD reports FY2027/FY2028 normalized EPS of $18.71/$22.99; [StockAnalysis, Financial Forecast](https://stockanalysis.com/stocks/snps/forecast/) expressly labels the series non-GAAP adjusted. [Synopsys’ FY2027 reconciliation](https://news.synopsys.com/2026-09-30-Synopsys-Details-Growth-Strategy-and-Long-term-Financial-Model-at-2026-Investor-Day) identifies acquired amortization and SBC that consensus excludes but the model expenses. Recommendation: retain the policy basis and use consensus only diagnostically. | Rejected as a model correction | No | O1–O5 and weighted: not computable as a counterfactual because adjusted EPS supplies no D&A, capex, working-capital, financing or terminal path; actual applied effect $0. |
| C2 | Outside discrepancy | **The Period-2 revenue diagnostic is $12,620.822 versus O3’s $12,121.878 and the weighted model’s $12,048.789.** QDD supplies FY2028; the FY2029 tail comes from one contributor at [PerpEquities, Outlook](https://perpequities.com/stocks/snps-perp/financials). Management’s [Investor Day objectives](https://news.synopsys.com/2026-09-30-Synopsys-Details-Growth-Strategy-and-Long-term-Financial-Model-at-2026-Investor-Day) support mid-teens growth as a prospective objective, already represented in O1/O2, but do not establish this precise path. | Partly confirmed; exact path unsupported | No | O1–O5 and weighted: not computable because consensus supplies no segment mix, owner-cash margin, reinvestment or terminal path; actual applied effect $0. |
| C3 | Outside discrepancy | **A secondary Morgan Stanley interpretation reports FY2027/FY2028 revenue of $10,755/$11,891 and EPS of $17.96/$20.18**, below current primary FY2027 revenue guidance of $11,100–$11,200. See [Hilo Research interpretation, “Key data”](https://www.xxquant.com/en/institution/institutional-research/b2afe89198d212a7133b4f79eb7e50ff). The original sell-side report is inaccessible and the secondary source does not explain the below-guidance path. Recommendation: do not adopt. | Unresolved coverage gap | No | O1–O5 and weighted: not computable; no original cash-flow schedule or representative-path assumptions. Actual applied effect $0. |
| C4 | Outside discrepancy | **Morningstar’s $520 fair value exceeds the corrected weighted value by $293.29**, but its detailed report and method were inaccessible. The public [September 8 article](https://www.morningstar.com/stocks/11-new-4-star-stocks-this-week-3) supplies only fair value, moat and uncertainty. Recommendation: disclose the gap without treating it as evidence. | Unresolved coverage gap | No | O1–O5 and weighted: not computable because rate, horizon, terminal return, share count and forecast schedule are unavailable. Actual applied effect $0. |
| C5 | Outside discrepancy | **MCH’s $416 DCF uses 9.0%, five years and 26× final-year FCF**, versus this run’s 9.56%, ten years and Gordon terminal. [MCH’s DCF section](https://www.mchanalysis.com/research/snps-research-2026.html) discloses those conventions, while its balance-sheet section uses October 31, 2025 data. Recommendation: retain only the convention bridge as a diagnostic. | Rejected as a model correction | No | Diagnostic total effect: O1 **+$117.19**, O2 **+$114.29**, O3 **+$118.03**, O4 **+$85.72**, O5 **+$31.91**, weighted **+$104.81** to $331.52. Residual to MCH’s $416 is not reproducible. Actual applied effect $0. |
| C6 | Outside discrepancy | **A retail thesis calls the combined platform a monopoly and NVIDIA’s investment validation of an exclusive moat.** The claim appears in the [Reddit investment thesis](https://www.reddit.com/r/u_Geospatial_Madan/comments/1s8rtkv/synopsys_snps_investment_thesis/). [NVIDIA’s primary announcement](https://nvidianews.nvidia.com/news/nvidia-and-synopsys-announce-strategic-partnership-to-revolutionize-engineering-and-design), Joint Development section, expressly states the arrangement is not exclusive. Recommendation: reject exclusivity and leave the existing switching-cost/ecosystem moat classification unchanged. | Rejected | No | O1–O5 and weighted: counterfactual monopoly effect not computable; actual applied effect $0. |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-15 | Adjusted consensus (D) | 11,088.055 | 3,601.249 | $18.885890 |
| P1 ending 2027-11-15 | Probability-weighted model (D) | 11,066.270 | 1,415.476 | $7.423123 |
| P1 ending 2027-11-15 | O3 Durable franchise (D) | 11,140.389 | 1,518.692 | $7.964416 |
| P2 ending 2028-11-15 | Adjusted consensus; one-contributor FY2029 tail (D) | 12,620.822 | 4,427.880 | $23.220959 |
| P2 ending 2028-11-15 | Probability-weighted model (D) | 12,048.789 | 1,691.686 | $8.871644 |
| P2 ending 2028-11-15 | O3 Durable franchise (D) | 12,121.878 | 1,793.219 | $9.404106 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 consensus less O3 | +2,082.558 | +1,977.548 known FY2027 basis: amortization +1,214.836 and SBC +762.712; FY2028 15-day basis unavailable | −7.134 | +112.144 residual; not pure margin because it includes the unavailable FY2028 basis |
| P2 consensus less O3 | +2,634.662 | Not computable: no primary FY2028–FY2029 reconciliation | +73.810 | Not separately computable; combined basis-plus-margin residual +2,560.852 |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| AI agent monetization versus tool/seat substitution | O1 / O5 | Already weighed. [OpenAI agreement](https://investor.synopsys.com/news/news-details/2026/OpenAI-and-Synopsys-Announce-GPT-Synopsys-Frontier-Intelligence-to-Revolutionize-Chip-Design/default.aspx) confirms licenses, revenue sharing and joint go-to-market, but no economics. | Higher agent/platform adoption strengthens O1; bypass of paid tools strengthens O5. No change without observable revenue. |
| Application-optimized IP and Amazon repeatability | O2 | Already weighed. [Amazon announcement](https://investor.synopsys.com/news/news-details/2026/Synopsys-and-Amazon-Announce-Strategic-Multi-year-IP-Agreement-for-Custom-Silicon-Collaboration-Also-Extends-to-Cloud-and-AI-Powered-Engineering/default.aspx) confirms a multi-year $1B+ license-plus-royalty agreement and Amazon as lead customer. | Additional signed AOIP customers with disclosed economics would increase O2’s path or probability. |
| Ansys integration and cost/revenue synergies | O1 / O4 | Already weighed; outside commentary continues to identify commercial adoption and integration delivery as decisive. | Demonstrated cross-sell and reported synergy savings favor O1; missed milestones or customer disruption favor O4. |
| TSMC A14, multi-die and agentic-flow enablement | O1 / O3 | **Absent as a separately named topic.** Primary September 23 release confirms certifications and tape-outs but no revenue terms. | Conditions O1/O3; no quantitative adoption. |
| Infineon AURIX RC1 VDK | O1 / O3 | **New after the earlier outside-topic review.** Primary November 10 release confirms availability and integration into Infineon’s ecosystem but no contract economics. | Conditions S&A/automotive adoption; no model change. |
| NVIDIA partnership exclusivity | O1 / O3 | Under-argued outside. Primary NVIDIA release says the partnership is nonexclusive. | Exclusive treatment is rejected; existing ecosystem benefits remain. |
| China restrictions and local EDA substitution | O2 / O5 | Already weighed. Outside sell-side interpretation continues to flag export controls and localization. | Tighter restrictions or verified local share loss favor O5; renewed IP demand favors O2. |
| Automotive and industrial recovery | O1 / O3 / O4 | Under-argued; outside sell-side identifies it as upside, but no current primary quantified recovery path was found. | Would raise S&A growth if reported in segment results; no present change. |
| Share repurchases and activist pressure | Funding/capital allocation, not an outcome | Primary October 5 8-K confirms the $1B ASR. Policy holds shares constant and gives no buyback accretion. | No valuation effect under the required share convention. |
| Terminal multiple or market re-rating | None | Present in sell-side and MCH price-target methods, but it is a valuation convention rather than a business mechanism. | Never enters the DCF or outcome probability. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| MCH $416 DCF | Starting corrected model: 9.56%, ten-year Gordon | $226.71 starting value | — |
| MCH $416 DCF | Change rate only: 9.56% → 9.0% | +$21.22 → $247.94 | — |
| MCH $416 DCF | Then shorten explicit horizon: ten years → five years, retaining Gordon | +$1.04 → $248.98 | — |
| MCH $416 DCF | Then replace Gordon with 26× Period-5 policy owner cash | +$82.54 → $331.52 | MCH’s FCF differs from policy owner cash |
| MCH $416 DCF | Residual from $331.52 to stated $416 | — | +$84.48 residual: underlying FCF schedule, SBC/share treatment, current balance sheet and detailed net-debt bridge unavailable |
| Morningstar $520 fair value | No convention could be changed | — | Discount rate, explicit horizon, terminal return, moat life, shares and forecast schedule inaccessible |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Converged platform | 20% | $355.05 |
| O2 | IP royalty engine | 18% | $276.12 |
| O3 | Durable franchise | 37% | $218.15 |
| O4 | Integration overreach | 17% | $125.17 |
| O5 | Toolchain commoditization | 8% | $50.09 |
| **Weighted** | **Scenario value** | **100%** | **$226.71** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| None—no outside discrepancy met the primary-evidence standard for adoption | — | Unchanged | Unchanged |