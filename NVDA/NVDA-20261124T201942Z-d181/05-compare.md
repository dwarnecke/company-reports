# NVDA compare

## Conclusion

The corrected probability-weighted fair value is **$142.65 per share**, up **$16.86** from the refute stage’s $125.80. One outside discrepancy is confirmed and applied:

- The most-likely O1 platform-standard path omitted NVIDIA’s November 17 outlook for approximately **75% FY2028 revenue growth**. Aligning O1 period 1 with that primary guidance raises O1 from **$211.85 to $260.01** per share.

Outcomes and probabilities remain unchanged. Management’s outlook is a forward-looking assumption, not a fact about future revenue, so it belongs only in O1. O2–O6 continue to represent the distinct ways the outlook can fail.

“**S**” means sourced, “**D**” derived, and “**J**” judgment. Calculations are in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261124T201942Z-d181/workings/05-compare-consensus.ps1).

## Source-quality ranking

| Quality | Source type | Sources used | Treatment |
|---|---|---|---|
| A | Primary company, filing, or government evidence | NVIDIA/SEC results and CFO commentary; NVIDIA earnings-call transcript; NVIDIA board release; Treasury; Damodaran | Decides factual corrections and model constants |
| B | Direct institutional analyst research | Morningstar Equity Research; DBS Group Research | Used to identify discrepancies and valuation conventions, never as model inputs |
| C | Licensed consensus feed through a publisher | S&P Global Market Intelligence through StockAnalysis | Consensus cross-check only |
| D | Aggregators or transparent independent research | Tenet/Intrinio/FMP; TON618 Capital | Consensus construction or diagnostic bridge only |
| E | Blogs, forums, and AI summaries without a sufficiently disclosed method | None used | Rejected as evidence |

## Date and method alignment

The run is dated **November 24, 2026** and uses:

- Ten annual periods ending each November 24, followed by a perpetuity.
- Owner cash flow to equity with SBC expensed, constant diluted shares of **24.186 billion**, and excess assets added separately.
- `r = 9.32%`, comprising the November 24 Treasury ten-year par yield of 4.91% and Damodaran’s November 1 implied ERP of 4.41%.
- A corrected refute-stage value of $125.80 before this comparison.

The outside views do not share that basis:

- **Consensus:** Tenet’s November 23 panel uses fiscal years ending in January and an unspecified “Street basis.” Its implied share count declines from 24.31 billion in FY2027 to 23.18 billion in FY2029. Revenue, net income, and EPS were therefore time-rebased and EPS was recalculated at 24.186 billion shares. [O3]
- **Morningstar:** Its November 18 view was a **$250 fair value**, wide moat, and very-high uncertainty, using a proprietary FCFF/WACC DCF. Its current detailed discount rate, forecast path, and projected share count were not disclosed. It also preceded Huang’s November 23 reinstatement. [O1, P3]
- **TON618:** Its November 17 value was **$170.43**, using probability-weighted FCFF, midyear discounting, explicit forecasts through FY2033, 4% terminal growth, 24.186 billion shares, and a cost of equity beginning at 13.2% and fading toward 11.6% in its base and bull cases. [O5]
- **DBS:** Its November 23 **$200 target** was 13 times CY2027 forecast adjusted EPS. That is a one-year multiple target, not an intrinsic-value DCF. The report still described leadership succession as a risk, indicating that its analysis did not fully reflect the November 23 reinstatement. [O2, P3]

## Applied correction C1

NVIDIA’s November 17 prepared remarks raised its FY2028 outlook to approximately **75% revenue growth** from 70%, “off what is now a higher fiscal 2027 base.” The same remarks guided Q4 FY2027 revenue to $130 billion for a 14-week quarter. [P1]

The original O1 period 1 was $560 billion. After its ten-week Q4 stub, it implied only $578 billion annualized for the following 42 weeks—materially below the latest company outlook without an O1-specific explanation.

The correction is:

- Guided FY2027 revenue = $293.681B reported nine-month revenue + $130.000B Q4 guide = **$423.681B D**.
- Guided FY2028 revenue = $423.681B × 1.75 = **$741.442B D**.
- O1 period 1 = $130B × 10/14 + $741.442B × 42/52 = **$691.714B D**.
- The original 515:45 Compute/Graphics mix is retained, producing **$636.130B Compute** and **$55.584B Graphics J**. This is close to Q3’s reported $106.0B:$9.8B segment mix. [P2]
- O1’s remaining growth, margin, reinvestment, financing, terminal-return, and recovery assumptions are unchanged.

The resulting values are:

| Item | Before | After | Change |
|---|---:|---:|---:|
| O1 period-1 revenue | $560.000B | **$691.714B** | +$131.714B |
| O1 period-1 net income | $286.446B | **$354.613B** | +$68.167B |
| O1 per-share value | $211.85 | **$260.01** | +$48.16 |
| Probability-weighted value | $125.80 | **$142.65** | **+$16.86** |

The correction is limited to O1 because management explicitly said its outlook depends on demand, supply, data-center readiness, and customer access to capital. O2–O6 are the causal alternatives in which one or more of those conditions fail. [P1]

## Consensus comparison

### Rebase

Tenet’s November 23 consensus reported:

- Q4 FY2027 revenue **$130.8B** and EPS **$2.88**.
- FY2028 revenue **$726.0B** and net income **$397.0B**.
- FY2029 revenue **$936.5B** and net income **$506.4B**. [O3]

S&P Global data published through StockAnalysis separately showed FY2028 revenue of $726.02B and adjusted EPS of $16.61 as of November 24. [O4]

The date rebase is:

- Period 1 = 10/14 of Q4 FY2027 + 42/52 of FY2028.
- Period 2 = 10/52 of FY2028 + 42/52 of FY2029.
- Q4 net income = $2.88 × 24.186B shares.
- Every displayed EPS = rebased net income ÷ 24.186B shares.

This assumes revenue and earnings accrue uniformly within each fiscal year, apart from the separately identified 14-week Q4.

After C1, consensus period-1 revenue is **$11.901B below** O1, but consensus net income is **$15.795B above** O1. Period-2 consensus exceeds O1 by **$72.633B revenue** and **$82.444B net income**. The probability-weighted model is lower because O2–O6 explicitly include displacement, capital-cycle, regulatory, and restructuring paths.

Tenet discloses that its estimates use a “Street basis,” but not the adjustments used by each analyst. NVIDIA’s own non-GAAP basis includes SBC from FY2027 onward, excludes equity-security gains and losses, and makes smaller acquisition, legal, and other adjustments. The model similarly expenses SBC and excludes excess-asset income, but it separately charges debt interest. [P2, O3]

Consequently, the consensus/model basis difference cannot be isolated. To preserve arithmetic without inventing a basis estimate, the gap table allocates zero to basis and puts the entire unallocated basis-plus-margin residual in the margin column. This is bookkeeping, not a conclusion that the true basis difference is zero.

## Outside views settled

### Morningstar

Morningstar’s November 18 view assigns NVIDIA a **wide moat**, very-high uncertainty, and $250 fair value. It says customers are highly dependent on NVIDIA today but have incentives to reduce that dependence. [O1]

That does not contradict the outcome structure:

- O1 gives the present CUDA/full-stack barrier structural persistence.
- O2 preserves it only for heterogeneous and merchant workloads.
- O3 and O4 give no company-wide terminal moat.
- O5 preserves a geographically weakened moat.

Morningstar’s single base-case moat cannot establish that the barrier survives in every future. Its fair value also predates Huang’s reinstatement, while the model’s O5 already incorporates the continuing investigation and compliance oversight. No further moat or probability change is applied.

### TON618 Capital

TON618’s $170.43 value uses different conventions rather than identifying a factual error:

- 13.2% explicit-period cost of equity, fading toward 11.6% in its base and bull cases.
- 4% terminal growth.
- Midyear discounting and an explicit forecast ending in FY2033.
- Bear/base/bull terminal operating margins of 40%/50%/55%.
- Terminal returns on new capital of 15%/30%/40%.
- Bear/base/bull weights of 30%/45%/25%. [O5]

Changing this run’s rate to a flat 13.2% reduces its value by **$51.87** per share; changing only terminal growth to 4% raises it by **$5.05**. Neither convention is applied: the stage policy fixes `r`, while 4% is simply an alternative long-run nominal-growth judgment.

TON618’s bear case also treats customer-financing failure, guarantees, and commitment losses as a major downside. Those mechanisms are already separately represented by O4 and O6. NVIDIA’s primary disclosure says the $32B neocloud commitments are conditional, the $118B maximum guarantees activate in phases, and no guarantee payments had occurred by October 25. This evidence does not establish a higher O4/O6 probability. [P2]

### DBS

DBS recognized the 75% outlook, secured supply, customer-funding dependency, and deployment-readiness risk. Its operating evidence helped expose C1, but its $200 target is based on 13 times CY2027 forecast adjusted EPS. [O2]

A forward multiple embeds an unstated terminal growth, return, risk, and market-pricing convention. It cannot be converted into the owner-cash-flow DCF one assumption at a time without making the multiple itself a valuation input, which the stage rules prohibit.

## Limitations

- The 75% outlook is management’s forward-looking estimate, subject to the risks NVIDIA lists; it is not treated as a certainty or applied to probability-weighted revenue.
- The O1 Compute/Graphics allocation preserves the prior model mix because management gave only consolidated FY2028 guidance.
- Consensus combines changing analyst panels and unspecified Street adjustments. Tenet notes that more than one-third of the FY2028/FY2029 panel changes between those years. [O3]
- The fiscal rebase assumes uniform intra-year revenue and earnings. Analyst quarterly forecasts beyond Q1 FY2028 were insufficient to construct a finer calendar bridge.
- Morningstar did not disclose the refreshed forecast path or discount rate underlying its current $250 value, so its fair value cannot be numerically reconstructed.
- The TON618 rate bridge uses 13.2% in every period because this model requires one rate. It does not reproduce TON618’s later rate convergence or midyear timing.
- Outside targets, consensus, and the stock price remain excluded from the DCF.

## Sources

- **P1 — NVIDIA/Bloomberg, “Final Transcript: NVIDIA Corp,” November 17, 2026.** Exact locations: prepared remarks, page 2, FY2028 revenue growth raised to approximately 75%; page 6, Q4 revenue guidance and reaffirmed FY2028 outlook; pages 7–9, management discussion of supply, demand and margin assumptions. Retrieved November 24, 2026. [Transcript](https://s201.q4cdn.com/141608511/files/content_files/NVDA-3Q27-Earnings-Transcript.pdf)
- **P2 — NVIDIA/SEC, “CFO Commentary on Third Quarter Fiscal 2027 Results,” Exhibit 99.2.** Exact locations: Q3 Summary; Revenue by Reportable Segments; Commitments; Additional Commitments; Guarantees; Outlook; Non-GAAP Measures and reconciliation. Retrieved November 24, 2026. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)
- **P3 — NVIDIA, “NVIDIA Board Reinstates Jensen Huang as President, CEO and Board Director,” November 23, 2026.** Exact locations: immediate reinstatement; continuing independent investigation; National Security and Export Control Committee; Chief Compliance Officer search. Retrieved November 24, 2026. [Announcement](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Board-Reinstates-Jensen-Huang-as-President-CEO-and-Board-Director/default.aspx)
- **P4 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates.”** Exact location: November 24, 2026 row, ten-year column, 4.91%. Retrieved November 24, 2026. [Treasury](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)
- **P5 — Aswath Damodaran, “Damodaran Online Home Page.”** Exact location: implied ERP on November 1, 2026, 4.41%, trailing 12 months with adjusted payout. Retrieved November 24, 2026. [Damodaran](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)
- **O1 — Morningstar Equity Research, “Nvidia: Unsere Einschätzung zur Aktie nach den Quartalszahlen,” November 18, 2026, and NVIDIA stock report.** Exact locations: key metrics showing $250 fair value, wide moat and very-high uncertainty; post-Q3 discussion of the $740B/75% implied outlook; stock-report “Morningstar’s Take” and DCF methodology. Retrieved November 24, 2026. [Post-earnings note](https://global.morningstar.com/de/aktien/nvidia-unsere-einschtzung-zur-aktie-nach-den-quartalszahlen-2), [stock report](https://00215-prod-alb.eci0254d.eas.morningstar.com/uk/stockreport/default.aspx?ClientFund=0&CurrencyId=BAS&Id=0P000003RE&SecurityToken=0P000003RE%5D3%5D0%5DE0WWE%24%24ALL&tab=0&vw=sum)
- **O2 — DBS Group Research, “Nvidia,” November 23, 2026.** Exact locations: Investment Overview, 75% FY2028 outlook, customer funding and deployment risk, and $200 target pegged to 13 times CY2027 forecast P/E. Retrieved November 24, 2026. [DBS research](https://www.dbs.com.sg/treasures-private-client/aics/investment-strategy/templatedata/article/generic/data/en/GR/US/NVDA_US.xml)
- **O3 — Tenet Investing, “NVIDIA Earnings Forecast: EPS & Revenue Estimates.”** Exact locations: “Next quarter” Q4 revenue/EPS panel; “Where the growth comes from”; “Coverage, and the gap to the filing”; full FY2027–FY2031 consensus table; source attribution to Intrinio and Financial Modeling Prep. Consensus dated November 23, 2026; retrieved November 24, 2026. [Consensus](https://tenetinvesting.com/stock/NVDA/analyst)
- **O4 — StockAnalysis, “NVIDIA Stock Forecast & Analyst Price Targets.”** Exact locations: Financial Forecast; FY2027 and FY2028 revenue/EPS; non-GAAP basis notice; S&P Global Market Intelligence attribution and November 24 update date. Retrieved November 24, 2026. [Forecast](https://stockanalysis.com/stocks/nvda/forecast/)
- **O5 — TON618 Capital, “NVIDIA — Priced for One More Year,” November 17, 2026.** Exact locations: “What it is worth”; stage table; rate construction; sensitivity table; and Method paragraph describing FCFF, timing, horizon, terminal growth, share count and discount rates. Retrieved November 24, 2026. [Research](https://ton618capital.com/ton618-research/nvda-q3-update/)

## Required ending tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | DBS direct sell-side research (quality B) and Tenet consensus (quality D) exposed that O1’s $578B following-42-week run rate omitted NVIDIA’s primary 75% FY2028 outlook. [P1, O2–O3] | **Confirmed — applied to O1** | **+$16.86** |
| C2 | Outside discrepancy | Tenet consensus (quality D), cross-checked against S&P data through StockAnalysis (quality C), has higher period-1 and period-2 Street-basis earnings than O1 after C1. [O3–O4] | Rejected as a further correction; basis is undisclosed and period-2 estimates are future judgments with wide ranges | — |
| C3 | Outside discrepancy | Morningstar direct institutional research (quality B) assigns a wide moat and $250 fair value, while the model credits a terminal moat only in O1, O2 and O5. [O1] | Rejected; Morningstar also recognizes customer incentives to substitute, and a single base case does not disprove outcome-dependent moat failure | — |
| C4 | Outside discrepancy | TON618’s transparent independent model (quality D) values NVIDIA at $170.43 using 13.2% explicit-period equity cost, 4% terminal growth, midyear timing and different terminal economics. [O5] | Rejected; these are method conventions rather than sourced errors, and `r` is fixed by stage policy | — |
| C5 | Outside discrepancy | DBS direct sell-side research (quality B) values its $200 target at 13 times CY2027 adjusted EPS. [O2] | Rejected; a one-year target multiple is not an owner-cash-flow valuation input | — |
| C6 | Outside discrepancy | TON618 and Morningstar emphasize financed-demand and partnership risk, suggesting that commitments or guarantees might deserve more downside weight. [O1, O5] | Rejected; O4/O6 already isolate those causes, while primary evidence shows conditional activation and no guarantee payments to date. [P2] | — |

### Consensus

USD billions except per-share figures.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Consensus, rebased Street basis | $679.813 | $370.408 | $15.31 |
| 1 | Probability-weighted model | 556.270 | 266.870 | 11.03 |
| 1 | Most likely O1 | 691.714 | 354.613 | 14.66 |
| 2 | Consensus, rebased Street basis | 896.019 | 485.362 | 20.07 |
| 2 | Probability-weighted model | 598.668 | 259.294 | 10.72 |
| 2 | Most likely O1 | 823.387 | 402.918 | 16.66 |

### Gaps

Positive gap means consensus net income exceeds O1. The zero basis allocation is not a claim that the true basis difference is zero; the margin column contains the unallocated basis-plus-margin residual so the displayed amounts add.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| 1 | **+$15.795B** | $0.000B allocated; **not computable** | **−$6.101B** | **+$21.896B residual**, including uncomputed basis |
| 2 | **+$82.444B** | $0.000B allocated; **not computable** | **+$35.542B** | **+$46.902B residual**, including uncomputed basis |

### Bridge

Every numeric effect begins independently from the corrected **$142.65** probability-weighted value and is not applied to the model.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar $250 DCF | Current proprietary FCFF/WACC method | — | Refreshed revenue path, discount rate, reinvestment, horizon detail and projected share count are undisclosed |
| TON618 $170.43 FCFF | Flat 13.2% discount rate instead of 9.32%; diagnostic value $90.79 | **−$51.87** | Does not reproduce its later fade toward 11.6% or midyear timing |
| TON618 $170.43 FCFF | Terminal growth 4.0% instead of 3.5%; diagnostic value $147.70 | **+$5.05** | — |
| TON618 $170.43 FCFF | 24.186B shares and SBC expensed | **+$0.00** | Same conventions as this run |
| TON618 $170.43 FCFF | Explicit through FY2033, midyear timing, outcome-specific terminal margins and 15%/30%/40% terminal returns | — | Its cases do not map one-for-one onto O1–O6, and the run has no fractional-year discount factors |
| DBS $200 target | Replace DCF with 13 times CY2027 adjusted EPS | — | A forward market multiple cannot be introduced without abandoning the run’s cash-flow basis |

### Sensitivities

Only O1 changed.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | **$312.03** | **$223.14** | **$252.15** | **$331.89** |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform standard | 0.35 | **$260.01** |
| O2 | Workload bifurcation | 0.30 | $112.55 |
| O3 | Open-stack displacement | 0.15 | $49.10 |
| O4 | Capital-cycle reset | 0.10 | $32.46 |
| O5 | Regulatory fragmentation | 0.09 | $80.81 |
| O6 | Commitment restructuring | 0.01 | $0.00 |
|  | **Probability-weighted fair value** | **1.00** | **$142.65** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| C1 | O1 | 0.35 → 0.35 | **$211.85 → $260.01** |