# Aurora Innovation, Inc. — Compare stage

## Conclusion

No outside discrepancy warrants changing the refute-stage outcomes, probabilities, or values. The probability-weighted fair value remains **$8.4833 per AUR share**.

Current analyst consensus assumes a slower initial revenue ramp than the most-likely O2 outcome, followed by a faster second-period ramp. Its forecast losses remain substantial. The differences cannot be cleanly attributed to operating margins because the consensus provider does not disclose forecast investment income, derivative remeasurement, or detailed expense lines.

Morningstar’s **$15 fair value** is based on a DCF, approximately **12.5% WACC**, no current moat, successful long-term scaling, and approximately **$2 billion of future equity funding**. Applying only its higher discount rate to this run reduces the weighted diagnostic value from $8.4833 to **$5.3216**. The remaining **$9.6784** difference to Morningstar’s value must therefore arise from its undisclosed cash-flow trajectory, fade, financing, or share-count treatment; it cannot be reproduced without importing the outside valuation as an input.

All sources were retrieved November 24, 2026. Figures are marked **S** for sourced, **D** for derived, and **J** for judgment. Calculations are reproducible in [05-compare-audit.ps1](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261125T035122Z-8c99/workings/05-compare-audit.ps1).

## Source ranking and comparability

1. **Primary evidence:** Aurora’s SEC filings, shareholder letters, and furnished investor presentation. These settle share count, actual financial results, liquidity, financing capacity, and management’s stated milestones.
2. **Independent analyst research:** Morningstar’s named-analyst report, with a disclosed DCF framework and discount rate. The official public abstract confirms the report and date, but its detailed numerical report is paywalled; the $15 value and detailed assumptions are available through secondary reproductions.
3. **Sell-side research:** Named analysts and firms, but only rating and target summaries were publicly accessible. The underlying forecasts and valuation methods were unavailable.
4. **Consensus aggregators:** Simply Wall St, StockAnalysis/S&P Global, and QDD. These are useful for dated consensus diagnostics but not primary evidence.
5. **Blogs, short reports, forums, and AI summaries:** Used only as leads or to locate inaccessible research, never to settle company facts.

The outside figures were aligned as follows:

- Valuation date: November 24, 2026.
- Model periods: November 25 to the following November 24, rather than calendar fiscal years.
- Cash-flow basis: this run’s owner cash flow versus outside GAAP net income or free cash flow.
- Shares: 2,164.918445 million diluted Class A-equivalent shares.
- Discount rate: this run’s 9.32%, compared separately with Morningstar’s approximately 12.5%.
- Horizon: this run has ten explicit annual periods; Morningstar’s general methodology uses a five- to ten-year first stage followed by fade and residual stages, but its AUR-specific stage lengths are undisclosed. ([Morningstar, “Fair Value Estimate”](https://www.morningstar.com/investing-terms/fair-value-estimate), definition and DCF description; [Morningstar, *Equity Research Methodology*](https://www.morningstar.com/content/dam/marketing/shared/research/methodology/705988Morningstar_Equity_Research_Methodology.pdf), “Determining Fair Value” and three-stage framework; retrieved November 24, 2026.)

## Consensus comparison

### Source and rebase

Simply Wall St reported the following calendar-year consensus, last confirmed November 19 from 12 analysts:

- FY2026 revenue **$9.1m** and net loss **$976.9m**.
- FY2027 revenue **$150.0m** and net loss **$1,018.0m**.
- FY2028 revenue **$803.5m** and net loss **$772.9m**.

These are sourced figures. ([Simply Wall St, “Aurora Innovation: Future growth,” FY Dec. 2026–2028 tables](https://simplywall.st/stocks/us/software/nasdaq-aur/aurora-innovation/future), retrieved November 24, 2026.)

The rebase is derived:

- Period 1 uses `37/365 × FY2026 + 328/365 × FY2027`.
- Period 2 uses `37/365 × FY2027 + 329/366 × FY2028`.
- Rebased EPS equals rebased net income divided by this run’s 2,164.918445 million diluted shares; outside EPS was not carried over because it uses a different denominator.

The probability-weighted model includes all four outcomes. O4 contributes zero operating revenue and net income because it has no going-concern operating schedule; its negative recovery cash flow remains in valuation rather than forecast net income.

### What the differences mean

For period 1, rebased consensus revenue is $135.7m versus O2’s $175.0m. Aurora’s latest primary evidence supports neither figure precisely:

- Nine-month 2026 revenue was $6m and the revised FY2026 outlook was approximately $9m.
- The 200-truck milestone moved to the end of February 2027.
- Management retained the target of more than 1,000 driverless trucks by the end of 2027.
- The September investor presentation had targeted approximately $200m of FY2027 revenue, but the October update did not expressly reaffirm that revenue number after the production delay.

([Aurora, Q3 2026 shareholder letter, “From the desk of our CFO,” p. 12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/0001828108-26-000092.pdf); [Aurora, September 23 investor presentation, “Path to Scaled Economics”](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/0001828108-26-000082.pdf); retrieved November 24, 2026.)

For period 2, rebased consensus revenue is $737.5m versus O2’s $542.5m. Management has not published a precise FY2028 revenue target. Its primary claim is positive free cash flow on a run-rate basis exiting 2028, which is not equivalent to positive full-year net income or a specified revenue amount. Thus the consensus does not prove O2’s period-2 ramp wrong.

The latest actual quarterly operating loss was $257m, including $54m of SBC. That establishes the current cost scale but does not determine its future decline. ([Aurora, Q3 shareholder letter, p. 12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/0001828108-26-000092.pdf), retrieved November 24, 2026.)

### Net-income gap

The net-income gap is consensus minus O2. The required scale calculation applies O2’s net margin to the revenue difference:

`scale = (consensus revenue − O2 revenue) × O2 net margin`.

This produces unusual signs because Aurora’s near-term costs are predominantly fixed and O2’s modeled net margins are deeply negative. It is a mechanical decomposition, not a claim that lower revenue improves earnings.

Basis, denoted `B`, is not computable. Consensus net income may include investment income and derivative-liability remeasurement, whereas this run removes excess-asset income and normalizes derivative marks. The aggregator discloses no forecast for either item. Historically these are material: nine-month 2026 other income was $44m and derivative remeasurement was a $4m expense. ([Aurora Q3 Form 10-Q, statement of operations and MD&A, pp. 5 and 20](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/0001828108-26-000094.pdf), retrieved November 24, 2026.)

The margin component is therefore stated algebraically so the three pieces still sum exactly:

- P1: `$44.9163m = B + $237.6622m + (−$192.7459m − B)`.
- P2: `$243.5402m = B − $374.3205m + ($617.8607m − B)`.

## Share-count discrepancy

QDD and market-data sites report approximately **2,020m shares outstanding**, which is appropriate for market capitalization but not for this run’s diluted valuation denominator. ([QDD, “Aurora Innovation Stock Report,” key data](https://www.qddresearch.com/us/aur/), retrieved November 24, 2026.)

The primary filing reports 1,730,329,427 Class A and 290,118,430 Class B shares outstanding on October 21, totaling **2,020.447857m**. It also reports 109m unvested RSUs, 77m options, and 5m earnout shares excluded from GAAP diluted EPS because Aurora was loss-making. ([Aurora Q3 Form 10-Q, cover and Notes 6, 7 and 10](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/0001828108-26-000094.pdf), retrieved November 24, 2026.)

This run’s derived denominator remains:

`2,020.447857m issued + 109m RSUs + 30.470588m treasury-stock-method options + 5m earnout shares = 2,164.918445m`.

The outside figure is therefore a different share-count basis, not evidence of a model error.

## Morningstar valuation

Morningstar’s October 29 report maintained a **$15 per-share fair value**. Its published/reproduced assumptions include:

- a proprietary DCF;
- approximately 12.5% WACC;
- a no-moat rating;
- negative near-term free cash flow and profitability beginning around 2029;
- $5bn revenue around 2031 rather than management’s 2030 target;
- autonomous trucks reaching 40% of U.S. semitruck miles by 2040 with Aurora retaining a strong share;
- approximately $2bn of additional equity funding during 2026–2028;
- downside and upside values of approximately $2.50 and $40.

The official report page confirms the named analyst and October 29 report, while the detailed values are available through third-party reproductions; that access limitation reduces confidence in the precise bridge inputs. ([Morningstar, Seth Goldstein, “Aurora Innovation Earnings: Shares Fall Following Near-Term Guidance Cut; Maintaining Valuation,” October 29, 2026](https://www.morningstar.com/company-reports/1505622-aurora-innovation-earnings-shares-fall-following-near-term-guidance-cut-maintaining-valuation); [BeStock, AUR report, Morningstar fair value field](https://www.bestock.tv/stocks/aur/); [reproduced Morningstar report text](https://www.reddit.com/r/AURstock/comments/1xk0fdi/weekend_discussion_thread/); retrieved November 24, 2026.)

Morningstar’s success premise is contained within the existing outcome set:

- Its base case is a successful competitive/no-moat path between O1’s faster scale and O2’s slower scale.
- Its upside is a tail of O1 rather than a distinct cause.
- Its downside is a slower-profitability tail of O2 or O3, depending on whether commercial scale is ultimately reached.
- Its financing warning is already represented by O4 and the funding conditions within the going-concern outcomes.

Thus it identifies no missing cause-distinct outcome.

### Discount-rate bridge

Starting from $8.4833, changing only the discount rate from 9.32% to 12.5% and keeping `R = r` for a no-moat company produces:

- O1: $16.3089 per share.
- O2: $3.5552.
- O3 and O4: $0.
- Probability-weighted value: **$5.3216**, an effect of **−$3.1618**.

The no-moat convention itself has no further effect because refute finding R3 already set every terminal `R` equal to `r`.

Morningstar’s $2bn equity-funding assumption cannot be translated into a share count without the timing and issue prices. Using the current stock price, an analyst target, or a desired value would violate the run’s rules. This run also requires owners to fund shortfalls at `r` without issuing shares, so the difference remains a diagnostic limitation rather than a correction.

Aurora’s primary filings nevertheless establish that external equity funding is a real condition: it used $554m of operating cash in the first nine months of 2026, sold 39m shares for $270m net, stated that it expects opportunistic additional capital raises, and reset its ATM capacity to $1bn. ([Aurora Q3 Form 10-Q, Note 5 and “Liquidity and Capital Resources,” pp. 12 and 20–25](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000094/0001828108-26-000094.pdf), retrieved November 24, 2026.) That evidence was already present in the weigh and refute stages and does not supply a better probability than the existing 15% O4 probability.

## Sell-side and other views

StockAnalysis reported a November consensus target of **$11.55**, with individual published targets ranging from **$3.59 to $18**. Recent named targets included Canaccord at $17, Northland at $10, Morgan Stanley at $18, Needham at $10 and Cantor Fitzgerald at $11. These are sourced outside views but their public summaries do not disclose cash-flow definitions, discount rates, horizons, dilution, or scenario probabilities. ([StockAnalysis, “Aurora Innovation Stock Forecast,” “Price Target” and “Latest Forecasts”](https://stockanalysis.com/stocks/aur/forecast/), data sourced to S&P Global and TipRanks and last updated October 29, retrieved November 24, 2026.)

Cantor’s public summary cited the retained more-than-1,000-truck objective and approximately $200m of 2027 revenue, but those are management targets rather than an independent valuation method. ([The Fly/TipRanks, “Aurora Innovation price target lowered to $11 from $12 at Cantor Fitzgerald,” October 29, 2026](https://www.tipranks.com/news/the-fly/aurora-innovation-price-target-lowered-to-11-from-12-at-cantor-fitzgerald-thefly-news), retrieved November 24, 2026.)

Because the targets lack methods, no bridge is possible and none affects the outcomes or valuation.

A dated short report argued that scaling would require $2bn–$3bn and cause 20%–28% dilution. The funding amount is directionally consistent with Aurora’s continuing cash consumption and equity issuance, but its dilution percentage depends on future issue prices and timing and therefore is not established by primary evidence. The author disclosed a short position, further lowering its evidentiary weight. ([Bleecker Street Research, “Aurora Innovation: Highway Robbery,” financing section](https://www.bleeckerstreetresearch.com/research/aurora-innovation-aur), retrieved November 24, 2026.)

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | QDD, a secondary data aggregator, uses about 2,020m outstanding shares, but Aurora’s Q3 10-Q cover and Notes 6–10 show that this excludes RSUs, treasury-stock-method option dilution and earnout shares included in the 2,164.918445m valuation denominator. | Rejected | $0.0000 |
| C2 | Outside discrepancy | Simply Wall St’s analyst-consensus aggregation forecasts a slower P1 and faster P2 revenue ramp than O2, but Aurora’s Q3 letter and investor-day presentation provide milestones rather than evidence proving either modeled period wrong. | Rejected | $0.0000 |
| C3 | Outside discrepancy | Morningstar’s high-quality named-analyst DCF values AUR at $15 using a no-moat, successful-scaling path and about 12.5% WACC, but its detailed cash-flow and fade schedules are undisclosed and the primary evidence cannot establish its long-term adoption or market-share assumptions. | Rejected | $0.0000 |
| C4 | Outside discrepancy | Morningstar and a conflicted short report expect roughly $2bn or more of equity funding; Aurora’s Q3 10-Q confirms additional funding risk, but the run requires fixed shares and the outside sources provide no issue timing or price with which to calculate dilution. | Rejected | $0.0000 |
| C5 | Outside discrepancy | S&P Global/TipRanks sell-side targets summarized by StockAnalysis range from $3.59 to $18, but their methods, horizons, cash-flow bases and dilution assumptions are unavailable, so they cannot be reconciled or adopted. | Rejected | $0.0000 |

## Consensus

USD millions except EPS. All figures are derived after rebasing; EPS uses 2,164.918445m shares.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1: Nov. 25, 2026–Nov. 24, 2027 | Consensus, rebased | $135.7170 | $(1,013.8337) | $(0.4683) |
| P1: Nov. 25, 2026–Nov. 24, 2027 | Probability-weighted model | 135.5625 | (878.7063) | (0.4059) |
| P1: Nov. 25, 2026–Nov. 24, 2027 | Most-likely O2 | 175.0000 | (1,058.7500) | (0.4890) |
| P2: Nov. 25, 2027–Nov. 24, 2028 | Consensus, rebased | 737.4773 | (797.9598) | (0.3686) |
| P2: Nov. 25, 2027–Nov. 24, 2028 | Probability-weighted model | 427.8438 | (794.0719) | (0.3668) |
| P2: Nov. 25, 2027–Nov. 24, 2028 | Most-likely O2 | 542.5000 | (1,041.5000) | (0.4811) |

## Gaps

Consensus minus O2, USD millions. `B` is the basis component that cannot be computed from disclosed consensus data.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---:|
| P1 | $44.9163 | `B`: not computable; forecast investment income and derivative marks are undisclosed | $237.6622 | `$(192.7459) − B` |
| P2 | $243.5402 | `B`: not computable; forecast investment income and derivative marks are undisclosed | $(374.3205) | `$617.8607 − B` |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Morningstar $15 DCF | Discount rate 9.32% → 12.5%; no-moat terminal `R` moves with `r` | $(3.1618) | — |
| Morningstar $15 DCF | No-moat treatment | $0.0000 | AUR-specific fade length and Stage II assumptions are undisclosed |
| Morningstar $15 DCF | Approximately $2bn equity funding during 2026–2028 | — | Issuance dates, prices and resulting share count |
| Morningstar $15 DCF | Strong long-term adoption, $5bn revenue around 2031 and positive FCF around 2029 | — | Annual revenue, margin, reinvestment and working-capital schedules |
| Morningstar $15 DCF | Arithmetic residual from the rate-only $5.3216 diagnostic to $15 | $9.6784 | Cannot allocate among operating path, fade, financing and dilution |
| Sell-side targets | No stated valuation method | — | Discount rate, horizon, cash-flow basis, scenario weighting and share count |

## Sensitivities

No outcome was changed at this stage.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| — | — | — | — | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Durable platform | 0.25 | $25.5348 |
| O2 | Competitive supplier | 0.35 | $5.9989 |
| O3 | Stalled niche | 0.25 | $0.0000 |
| O4 | Funding failure | 0.15 | $0.0000 |
| **Probability-weighted** | **Corrected fair value** | **1.00** | **$8.4833** |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|
| None | — | No change | No change |