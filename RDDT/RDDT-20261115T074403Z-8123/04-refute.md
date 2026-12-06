# Refutation result

Two material defects are applied. The corrected probability-weighted value is **$106.50 per share**, down **$5.92** from $112.42.

- The model did not consistently implement the revenue and owner-cash endpoints fixed in the weigh stage, most materially in O3. Restoring them reduces weighted value by **$2.11**.
- Operating cash was frozen at $600m even though that minimum had been derived from 4.049 months of cash operating costs. Rolling the same coverage ratio with each outcome reduces weighted value by a further estimated **$3.82**.

I found no basis to change the outcomes, probabilities, hurdle rate, debt treatment, diluted share count or competitive-advantage classifications. The calculations are reproduced in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261115T074403Z-8123/workings/04-refute-recompute.ps1).

## Findings

### R1 — The model silently changed the weigh-stage economics

The weigh stage fixed the following representative endpoints:

| Outcome | Weigh-stage period-5 revenue | Modeled period-5 revenue | Weigh-stage period-10 revenue | Modeled period-10 revenue | Required owner-cash margins, P5 / P10 | Modeled margins, P5 / P10 |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 6,212.841 | 6,191.787 | 9,128.702 | 9,108.003 | 27% / 28% | 27.82% / 28.30% |
| O2 | 4,752.625 | 4,879.671 | 6,065.687 | 6,131.051 | 21% / 22% | 21.70% / 22.16% |
| O3 | 6,772.209 | 7,303.265 | 10,906.710 | 11,375.204 | 30% / 32% | 30.29% / 31.99% |
| O4 | 2,843.250 | 2,919.648 | 3,296.106 | 3,336.375 | 7% / 10% | 7.74% / 9.97% |

The model was required to retain those outcome paths absent new evidence. No new evidence was cited for these deviations, and O3’s period-5 revenue was 7.84% above its retained endpoint.

Correction:

- Period 1 remains unchanged because it was constructed from the remaining guided quarter and the outcome’s 2027 quarterly assumptions.
- Advertising and other-revenue proportions are preserved.
- Revenue is interpolated to the exact retained period-5 and period-10 endpoints.
- Operating margins are adjusted smoothly so the fixed-cash calculation reaches the retained owner-cash margins exactly at periods 5 and 10.

This correction changes value as follows:

| Outcome | Original | Endpoint-corrected | Effect |
|---|---:|---:|---:|
| O1 | $158.89 | $157.32 | **−$1.57** |
| O2 | $87.65 | $85.97 | **−$1.68** |
| O3 | $211.39 | $202.84 | **−$8.55** |
| O4 | $33.23 | $32.76 | **−$0.47** |
| Probability-weighted | $112.42 | $110.31 | **−$2.11** |

### R2 — Operating cash did not roll with the operating balance sheet

The research stage set the $600m minimum operating balance from:

\[
600 \div (2{,}180.838-385.772-16.879)\times12
=\mathbf{4.049068\ months}
\]

The model then held operating cash at exactly $600m in every period, even when revenue approached $11bn and cash operating costs grew materially. This left the operating-balance-sheet roll incomplete and overstated distributable owner cash.

There is no company-disclosed minimum-cash formula. The correction is therefore an estimate, but carrying forward the research stage’s own 4.049-month methodology is better supported than a scale-independent $600m balance. Reddit’s filing identifies seasonality, working-capital needs, substantial cloud commitments and the need to maintain sufficient liquidity, but does not specify a fixed target. ([Reddit Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), liquidity discussion pp. 31–32 and Notes 8–9.)

For each period:

\[
\text{Required operating cash}
=0.337422330\times
(\text{costs and expenses}-\text{SBC}-\text{D\&A})
\]

The annual change is other identified reinvestment in the owner-cash bridge.

| Outcome | Operating cash P1 | P5 | P10 | Terminal | Corrected P5 owner margin | Corrected P10 owner margin |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 770.967 | 1,101.724 | 1,614.100 | 1,678.664 | 25.66% | 27.04% |
| O2 | 710.587 | 962.564 | 1,220.824 | 1,257.449 | 19.92% | 21.20% |
| O3 | 781.265 | 1,124.001 | 1,759.566 | 1,829.949 | 28.83% | 31.03% |
| O4 | 689.653 | 776.763 | 857.179 | 878.609 | 6.99% | 9.33% |

Incremental effect after applying R1:

| Outcome | Before R2 | Corrected value | R2 effect, estimate |
|---|---:|---:|---:|
| O1 | $157.32 | **$151.91** | **−$5.41** |
| O2 | $85.97 | **$82.89** | **−$3.09** |
| O3 | $202.84 | **$196.83** | **−$6.00** |
| O4 | $32.76 | **$31.26** | **−$1.50** |
| Probability-weighted | $110.31 | **$106.50** | **−$3.82** |

### Findings not applied

#### Terminal economic reinvestment remains unmeasurable

The original terminal-return arithmetic was correct, but the reported 103%–176% returns used only capital recognized on Reddit’s balance sheet. R&D, sales and marketing, cloud infrastructure and community/moderator supply are largely expensed.

Adding scaled operating cash lowers the corrected implied terminal returns:

| Outcome | Corrected `g ÷ reinvestment rate` | Corrected balance-sheet return | `r` |
|---|---:|---:|---:|
| O1 | 86.08% | 82.77% | 9.56% |
| O2 | 66.52% | 64.59% | 9.56% |
| O3 | 95.72% | 92.04% | 9.56% |
| O4 | 29.38% | 28.66% | 9.56% |

These remain accounting returns rather than reliable economic returns. The filings do not provide the maintenance/growth split needed to capitalize the omitted investment. No additional correction can be sourced without inventing that split.

#### Period-6 reacceleration is weakly supported

O1 growth rises from 7.52% in period 5 to 10.07% in period 6, while O3 rises from 11.52% to 12.57%, before fading. That shape was chosen to meet the period-10 endpoint while approaching terminal growth; it was not linked to a contract, cohort or dated product rollout.

This is a genuine weakness, but primary evidence does not determine a better annual distribution. It is therefore unresolved and not applied.

#### Pre-valuation cash remains an estimate

The model added $136.833m of estimated October 1–November 15 owner cash to excess assets. No actual post-quarter cash-flow or repurchase disclosure exists. Removing the full estimate would reduce every outcome and the weighted value by approximately **$0.66 per share**, but there is no evidence that zero is more accurate, so the estimate is retained.

## Independent verification

### Hurdle rate

The cited inputs remain correct:

\[
5.15\%+4.41\%=\mathbf{9.56\%}
\]

Treasury’s newest observation before the Sunday valuation date was 5.15% on November 13, 2026. ([U.S. Treasury, 11/13/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)) Damodaran reported 4.41% on November 1 for the trailing-12-month adjusted-payout ERP. ([Damodaran, ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm))

No correction is required.

### TTM baseline and bridge

Each line was independently re-entered from the annual and interim filings:

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 2,202.506 | 2,363.273 | 1,476.899 | **3,088.880** |
| Net income | 529.721 | 740.093 | 278.118 | **991.696** |
| D&A | 15.948 | 12.728 | 11.797 | **16.879** |
| Capex | 6.706 | 3.453 | 3.542 | **6.617** |
| Working-capital investment | 169.581 | 105.723 | 101.275 | **174.029** |

The interim working-capital figures were independently reconstructed from receivables, prepaid/other assets, payables and accrued liabilities. ([Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), cash-flow statement p. 11.)

\[
991.696+16.879-6.617-174.029=\mathbf{827.929}
\]

The research-stage baseline and owner-cash bridge are correct.

### Period-1 schedules

The period-1 revenue construction reproduces the model exactly:

| Outcome | Revenue | Operating margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| O1 | 4,196.277 | 30.00% | 14.687 | 23.080 | 62.944 |
| O2 | 3,797.885 | 29.00% | 13.293 | 20.888 | 55.069 |
| O3 | 4,335.941 | 31.00% | 17.344 | 26.016 | 107.531 |
| O4 | 3,326.096 | 23.00% | 6.652 | 18.294 | 0 |

These correctly include only half of guided Q4 2026 after the valuation date. The remaining differences from Q3 annualized rates are outcome assumptions, not arithmetic errors. Q4 guidance remains $1.000–$1.030bn of revenue and $480–$510m of adjusted EBITDA. ([Q3 shareholder letter](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000114/exhibit992q326.htm), p. 11.)

### Discounting, terminal values and original model reproduction

Using the original assumptions without either correction reproduces the published model values:

| Outcome | Published model | Independent same-assumption recomputation | Difference before rounding |
|---|---:|---:|---:|
| O1 | $158.89 | $158.888044 | $(0.001956) |
| O2 | $87.65 | $87.648940 | $(0.001060) |
| O3 | $211.39 | $211.388981 | $(0.001019) |
| O4 | $33.23 | $33.230893 | $0.000893 |
| Weighted | $112.42 | $112.421309 | $0.001309 |

The Gordon values, decimal discount factors and per-share division are correct.

The original pre-fade sensitivities also reproduce:

| Outcome | Recomputed no-fade value | Held growth |
|---|---:|---:|
| O1 | $167.631512 | 10.0680% |
| O2 | $86.745195 | 4.9656% |
| O3 | $220.940232 | 11.5177% |
| O4 | $28.336148 | 1.0166% |

### Corrected valuation components

| Outcome | Explicit owner-cash PV | Terminal owner cash | Terminal value | Terminal PV | Operating value | Excess assets | Corrected equity value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 9,849.488 | 2,621.162 | 47,143.207 | 18,919.031 | 28,768.519 | 2,570.265 | 31,338.784 |
| O2 | 6,249.353 | 1,353.496 | 20,632.564 | 8,280.050 | 14,529.403 | 2,570.265 | 17,099.668 |
| O3 | 12,018.160 | 3,604.674 | 64,832.268 | 26,017.824 | 38,035.984 | 2,570.265 | 40,606.249 |
| O4 | 2,066.010 | 318.968 | 4,517.962 | 1,813.102 | 3,879.113 | 2,570.265 | 6,449.378 |

Every corrected income statement and invested-capital roll has a zero recomputation residual at the script’s decimal precision.

## Outcome and moat review

The outcome set remains valid:

- O1 and O2 are separated by whether direct/app identity or external search remains the principal discovery mechanism.
- O3 is mutually exclusive through its requirement that non-ad revenue reach at least 15% by period 5.
- O4 captures operating impairment without default or liquidation.
- A separate default outcome remains unsupported by no funded debt, $3.033bn of September 30 cash and securities and positive cash generation.
- Current contribution and moderation evidence does not support a separate community-collapse outcome.

The probabilities have evidence and contrary evidence and sum to exactly 1.00. Subjectivity alone is not a defect.

The moat classification also survives challenge:

- Reddit has one reportable segment, so the community network effect and corpus/access mechanism were correctly assigned to the whole company.
- The community network effect has a current barrier in existing communities, accumulated conversations, contribution and volunteer-governance practices. Low switching costs, multi-homing, AI substitution and moderator power were already identified as erosion channels.
- The structured-corpus/live-access item is correctly outcome-dependent rather than structural. Reddit controls the live platform and authorized API, while public crawling, scraping, expiry of the two major licenses and regulation are explicit end conditions.
- The Google and OpenAI contracts themselves were correctly rejected as durable moats.
- O1, O2 and O4 terminal returns rely on the community network effect. O3 additionally requires the corpus/access barrier to remain effective. No excess return rests solely on a partnership or product-merit claim.

No operating filing or announcement dated after the November 15 valuation date exists. SEC’s company page showed the latest operating filing as the October 30 10-Q; later filings through November 10 were ownership or insider filings. ([SEC EDGAR, Reddit entity page](https://www.sec.gov/edgar/browse/?CIK=1713445))

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The model did not implement the retained weigh-stage revenue and owner-cash endpoints and disclosed no new evidence for changing them. Restore period-5/10 endpoints while preserving period 1 and modeled revenue mix. | Confirmed | Yes | O1 −$1.57; O2 −$1.68; O3 −$8.55; O4 −$0.47; weighted **−$2.11**, exact under the disclosed endpoint interpolation |
| R2 | Assumption | Operating cash was fixed at $600m although that amount had been derived from 4.049 months of cash operating costs. Roll the same coverage ratio and treat increases as other reinvestment. The filing supports the need for operating liquidity but does not disclose an exact formula. | Partly confirmed | Yes | O1 −$5.41; O2 −$3.09; O3 −$6.00; O4 −$1.50; weighted **−$3.82**, estimate |
| R3 | Assumption | Terminal accounting returns omit expensed R&D, marketing, cloud capacity and community supply. Corrected mechanical returns remain 29%–96%, but the missing economic-capital split is undisclosed. | Partly confirmed | No | Cannot compute for any outcome or the weighted value because maintenance versus growth investment is not disclosed |
| R4 | Assumption | O1 and O3 reaccelerate in period 6 without a dated contract, cohort or product trigger. The shape is weakly supported, but primary evidence does not identify a replacement path. | Unresolved | No | Cannot compute: evidence does not determine an alternative annual distribution |
| R5 | Assumption | The $136.833m October 1–November 15 excess-cash addition is estimated from Q4 guidance; actual cash generation and repurchases are not reported. | Unresolved | No | If removed entirely: O1/O2/O3/O4 and weighted **−$0.66**, estimate; not incorporated |
| R6 | Assumption | Proposed reclassification of the community network and corpus/access items as non-moats. Current network and platform/API barriers exist, while erosion and expiry conditions were already identified. | Rejected | No | O1–O4 $0.00; weighted $0.00 |
| R7 | Assumption | Proposed additional default, moderator-collapse or regulatory outcomes. Liquidity rejects default; current contribution rejects standalone collapse; regulation cuts across existing outcomes. | Rejected | No | O1–O4 $0.00; weighted $0.00 |
| R8 | Calculation error | Independent checks of TTM inputs, `r`, period-1 timing, discount factors, terminal values, probability sum and original per-share division reproduced the model. | Rejected | No | O1–O4 $0.00; weighted $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Direct Destination | $158.89 | **$151.91** |
| O2 Search Symbiosis | $87.65 | **$82.89** |
| O3 Data Utility | $211.39 | **$196.83** |
| O4 Extracted Forum | $33.23 | **$31.26** |
| Probability-weighted | $112.42 | **$106.50** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Direct Destination | 34% | **$151.91** |
| O2 | Search Symbiosis | 31% | **$82.89** |
| O3 | Data Utility | 11% | **$196.83** |
| O4 | Extracted Forum | 24% | **$31.26** |
| **Total** | **Probability-weighted scenario value** | **100%** | **$106.50** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 34% → 34% | $158.89 → $157.32 |
| R1 | O2 | 31% → 31% | $87.65 → $85.97 |
| R1 | O3 | 11% → 11% | $211.39 → $202.84 |
| R1 | O4 | 24% → 24% | $33.23 → $32.76 |
| R1 | Weighted | 100% → 100% | $112.42 → $110.31 |
| R2 | O1 | 34% → 34% | $157.32 → $151.91 |
| R2 | O2 | 31% → 31% | $85.97 → $82.89 |
| R2 | O3 | 11% → 11% | $202.84 → $196.83 |
| R2 | O4 | 24% → 24% | $32.76 → $31.26 |
| R2 | Weighted | 100% → 100% | $110.31 → $106.50 |