# UNH — Stage Compare

## Conclusion

No outside discrepancy warrants a model or probability change. The Refute-stage values remain:

- Probability-weighted value: **$286.31 per share**
- Highest-probability outcome: **O2 Selective normalization, 44%, $344.04 per share**

Current consensus primarily disagrees about the timing of margin recovery, not period-2 economics. After removing identifiable Street-basis items, consensus implies a **4.2347%** period-1 common margin versus O2’s **3.9173%**, but by period 2 the respective margins are **4.6551%** and **4.6562%**. Consensus supplies no capex, working-capital, other-reinvestment or financing schedule with which to replace the ten-year owner-cash path.

Morningstar’s July 2026 **$475** fair value and the BYU Silver Fund’s April 2026 valuation are methodologically incomplete for bridging to this run. Their disclosed conclusions do not establish a primary-source error in the model.

Figures below are marked:

- **S** — sourced fact
- **D** — derived from stated inputs
- **J** — judgment

## Comparison basis

The valuation date remains **November 15, 2026**. The comparison begins with the Refute-corrected **$286.306248** weighted value and holds constant:

- 901.023 million diluted shares
- 9.56% equity hurdle
- $200 million excess assets
- the policy owner-cash bridge
- Refute-stage outcome definitions and probabilities

Period 1 ends November 15, 2027, and period 2 ends November 15, 2028. To match the model’s convention:

\[
P1=\frac{46}{365}FY26+\frac{319}{365}FY27
\]

\[
P2=\frac{46}{365}FY27+\frac{319}{365}FY28
\]

These weights sum to exactly 1. The calculations, decimal test and source inputs are reproduced in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/UNH/UNH-20261115T074123Z-7ed9/workings/05-compare-consensus.ps1).

### Consensus source and alignment

Tenet’s November 13 consensus table supplies the only current accessible set containing revenue, EPS and net income together:

| Fiscal year | Revenue | Net income | EPS | Implied shares |
|---|---:|---:|---:|---:|
| 2026E | $448.3bn | $18.8bn | $20.60 | 912.621m |
| 2027E | $463.1bn | $20.8bn | $23.43 | 887.751m |
| 2028E | $487.8bn | $23.9bn | $27.18 | 879.323m |

The source labels the estimates “Street basis,” warns that comparisons to filed GAAP figures cross bases, and describes its share figures as directional. It reports 17–20 revenue estimates and 14–18 EPS estimates for 2026–2028. **S** [Tenet Investing, “The full consensus, year by year,” FY26E–FY28E table](https://tenetinvesting.com/stock/UNH/analyst).

QDD reports broadly similar but not identical estimates—2026–2028 revenue of $448.641bn, $463.345bn and $488.513bn, with normalized EPS of $20.60, $23.44 and $27.23. **S** [QDD Research, “Consensus estimates and implied multiples,” 2026–2028 rows](https://www.qddresearch.com/us/unh/). Yahoo’s accessible result likewise differs slightly. This provider dispersion reinforces that consensus is an outside estimate set, not a primary-source fact.

All EPS figures in the required comparison table are recalculated from consensus net income using the run’s fixed **901.023 million** shares. Buyback accretion embedded in Street EPS therefore does not enter the comparison.

### Street-to-model earnings basis

UnitedHealth’s adjusted EPS excludes intangible amortization, portfolio actions and specified restructuring items. It does not add back SBC. Its Q3 reconciliation projected approximately $1.405 billion of 2026 intangible amortization. **S** [UnitedHealth, Q3 2026 earnings release, non-GAAP reconciliation, pp. 15–16](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm).

The 2025 Form 10-K estimated intangible amortization of $1.257 billion for 2027 and $1.178 billion for 2028. **S** [UnitedHealth, 2025 Form 10-K, Note 6, lines 2013–2022](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm).

At the model’s 21% normalized tax rate, the identifiable basis differences are:

- Period 1 amortization: **$1,007.8 million after tax**. **D**
- Period 2 amortization: **$938.5 million after tax**. **D**
- Income on $200 million of excess assets at 5.15%, after 21% tax: **$8.1 million per period**. **D**

Other Street adjustments are not published by period and cannot be isolated. Consequently, “consensus less known basis” is only a partial GAAP alignment, not a fully reconstructed GAAP or owner-cash estimate.

## What the disagreement means

For period 1, Street net income exceeds O2 by **$2.305 billion**. Identifiable basis explains $1.016 billion. O2 actually has **$4.472 billion more revenue**, which reduces the earnings gap by $175 million at O2’s margin. The remaining **$1.464 billion** is a residual dominated by faster outside margin recovery, although undisclosed Street adjustments may also be inside it.

For period 2, Street net income exceeds O2 by $632 million before basis alignment. After identifiable basis, O2 is approximately **$315 million higher** despite having $6.639 billion more revenue. The aligned margins are essentially identical: 4.6551% versus 4.6562%.

Management said its $20.50 adjusted 2026 EPS guidance was a base for growth, that contemporaneous 2027 consensus might understate the opportunity, and that the lower end of its 13%–16% long-term adjusted-EPS range was a reasonable 2027 starting point. **S** [UnitedHealth, Q3 2026 prepared remarks, pp. 1 and 7–8](https://docs.publicnow.com/viewDoc?filename=38871%5CEXT%5C35AC05B308EA224D40BF784F0224BA524632C149_9BDD73A9D7966DBE8FA2E783D3C1760A29F4C657.PDF). Current consensus now calls for 13.7% 2027 EPS growth, but that includes adjusted earnings and a falling implied share count. It therefore does not establish a contradiction with the model’s constant-share owner-cash convention.

## Outside valuation research

### Morningstar

Morningstar raised its fair value estimate to **$475** on July 16, 2026, following Q2 results. It rated UNH narrow moat with high uncertainty. **S** [Morningstar, “UnitedHealth Earnings: Strength Across the Board Boosts 2026 Outlook,” key metrics and conclusion](https://www.morningstar.com/stocks/unitedhealth-earnings-strength-across-board-boosts-2026-outlook).

Morningstar’s general methodology uses:

- a five- to ten-year explicit financial forecast;
- free cash flow to the firm and WACC;
- a second-stage fade of RONIC toward cost of capital;
- excess cash, debt and share count in its equity bridge;
- at least ten years of expected excess returns for a narrow-moat rating.

**S** [Morningstar, *Equity Research Methodology*, pp. 2–7](https://www.morningstar.com/content/dam/marketing/shared/research/methodology/705988Morningstar_Equity_Research_Methodology.pdf).

The public UNH note does not disclose its company-specific WACC, exact explicit horizon, Stage II duration, RONIC path, share count or detailed financial statements. Its FCFF/WACC convention also differs from this run’s policy-mandated common-owner-cash/equity-hurdle convention. The $475 estimate is therefore an unresolved outside disagreement, not a model input.

Morningstar’s issuer-level narrow-moat rating does not reinstate the Refute-stage whole-company moat assumption. Primary evidence still fails to quantify a protected consolidated benefit from UHC scale or affiliate distribution. Optum affiliate transactions are recorded at management-estimated fair value and eliminated on consolidation, while current customer and membership losses demonstrate that scale has not prevented attrition. **S** [UnitedHealth, 2025 Form 10-K, Note 15](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm); [Q3 2026 earnings release, pp. 4–5 and 12–14](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm).

### BYU Silver Fund

The student-fund report dated its valuation April 1, 2026. It combined DCF, TEV/EBITDA and P/E values at one-third each, producing a $348.34 one-year target and $455.63 five-year target. Its DCF component was stated as $518.182 billion, but no discount rate, terminal growth, terminal RONIC or cash-flow schedule was disclosed. The report also used 906 million shares. **S** [BYU Silver Fund, *UnitedHealth Group Investment Report*, Figures 1, 4 and 7](https://silverfund.byu.edu/pdfs/investment-memos-2026/UNH/UNH%20Investment%20Report.pdf).

The report is internally inconsistent: its table labels $348.34 the one-year target and $274.19 the current price, while the adjacent narrative calls $348.34 the current price. Its 2026–2029 operating projections also predate the latest quarter and current consensus. Its price targets are not used in the DCF.

Changing only the model’s denominator from 901.023 million to the report’s stale 906 million would reduce the weighted value by **$1.57 per share**, to $284.73. **D** The current primary evidence supports the run’s valuation-date count, so this diagnostic is not applied.

### Practitioner discussion

Bearish practitioner discussion highlighted membership losses, weak Optum growth and a possible value near $232. This is low-quality outside research but surfaced a testable operating issue. [Practitioner discussion, “UNH is a Value Trap”](https://www.reddit.com/r/ValueInvesting/comments/1qogqze/unh_is_a_value_trap/).

Primary evidence partly confirms the operating concern:

- UnitedHealthcare served 1.8 million fewer people year over year.
- Medicare Advantage membership declined 935,000 from year-end.
- Employer & Individual lost 165,000 members in Q3 from employer attrition.
- Optum Health revenue declined 10%.
- Optum Rx scripts declined to 393 million from 414 million, including losses at UHC and other customers.

**S** [UnitedHealth, Q3 2026 earnings release, pp. 4–5 and 14](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm).

These facts were already represented by O2’s selective contraction and by O3/O5 downside mechanisms. They do not establish the widespread voluntary retention failure required for O5, and the practitioner valuation provides no reproducible owner-cash schedule.

## Coverage and limitations

Sources were retrieved November 15, 2026, approximately 03:02–03:12 CST.

Quality ranking:

1. **Primary:** SEC filings, company earnings schedules and regulator records. These determine whether a discrepancy is adopted.
2. **Professional independent research:** Morningstar. Its conclusion and general method are available, but the UNH-specific model is locked.
3. **Consensus aggregators:** Tenet, QDD and Yahoo. Useful for estimate ranges but not primary evidence; providers differ and the Street earnings basis is incompletely specified.
4. **Student fund:** BYU Silver Fund. It discloses its method weights and headline values but omits core DCF assumptions and contains an internal price-label inconsistency.
5. **Practitioner forums:** useful only as leads.

Current full sell-side models were not publicly accessible. This is a coverage gap: the aggregate consensus can be compared, but individual analysts’ reinvestment, medical-cost, capital and terminal assumptions cannot be audited.

No material new revenue-bearing partnership, distribution agreement or placement contract was found in the latest filing, earnings materials or company announcement archive. The disclosed rural-hospital payment, doula, behavioral-health, prior-authorization and pharmacy-transparency initiatives contain operating commitments but no incremental revenue or owner-cash amount.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | Current Street consensus from Tenet, a data aggregator, implies P1/P2 net income of $20.548bn/$23.509bn versus O2’s $18.243bn/$22.877bn. UNH’s primary reconciliation confirms that Street-adjusted earnings can exclude intangible amortization; identifiable basis is $1.016bn/$0.947bn. After that adjustment, the disagreement is principally faster P1 margin recovery and disappears by P2. Consensus supplies no capex, working-capital, other-reinvestment or borrowing path. | Partly confirmed | No | Cannot compute for O1–O6 or weighted value: two years of adjusted net income do not define policy owner cash or a ten-year terminal path. |
| C2 | Outside discrepancy | Morningstar, professional independent research, estimated $475 on July 16, using a proprietary DCF and a narrow-moat/high-uncertainty assessment. Its public UNH note omits the exact WACC, explicit horizon, Stage II fade, share count and forecast statements. | Unresolved | No | Cannot compute for O1–O6 or weighted value without Morningstar’s UNH-specific cash flows, WACC and fade assumptions. |
| C3 | Outside discrepancy | Morningstar’s issuer-level narrow moat and BYU’s scale/vertical-integration claims would support broader excess returns than Refute finding R2 allows. Primary evidence shows affiliate transactions at estimated fair value and eliminated on consolidation, alongside current employer, MA and external Rx losses. These outside labels do not establish a protected whole-company benefit. | Rejected | No | Reinstating the superseded 12% whole-company O1 terminal RONIC would add **+$20.73 to O1** and **+$3.52 weighted**, estimates; O2–O6 $0.00. |
| C4 | Outside discrepancy | BYU Silver Fund, a student report, produced a $348.34 blended one-year target from equal DCF, TEV/EBITDA and P/E weights, but disclosed no discount rate or terminal assumptions and inconsistently described $348.34 as both target and current price. Its assumptions predate the current quarter. | Unresolved | No | Cannot compute: the outside DCF and multiple components cannot be aligned one convention at a time without their forecast cash flows, rates and terminal calculations. |
| C5 | Outside discrepancy | BYU used 906 million shares, whereas the valuation-date diluted count is 901.023 million. The outside count is stale rather than evidence against the current primary-supported count. | Rejected | No | At 906m shares: O1 **-$2.65**, O2 **-$1.89**, O3 **-$0.86**, O4 **-$0.97**, O5 **-$0.09**, O6 $0.00; weighted **-$1.57**, exact denominator diagnostics. |
| C6 | Outside discrepancy | Low-quality practitioner discussion alleged severe membership and Optum deterioration. Q3 primary evidence partly confirms membership contraction and lower Optum Health revenue/Rx scripts, but those facts already condition O2, O3 and O5 and do not show the widespread retention failure required for O5. | Partly confirmed | No | O1–O6 and weighted **$0.00 incremental** because the verified operating facts were already modeled; the forum’s valuation effect is not reproducible. |

## Consensus

USD millions except EPS. “Weighted model” is unconditional: O6’s 0.5% restructuring path contributes zero revenue and common income rather than being renormalized away.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 2027-11-15 | Street consensus, date/share rebased **D** | $461,234.8 | $20,547.9 | $22.81 |
| 2027-11-15 | Consensus less identifiable basis **D** | $461,234.8 | $19,532.0 | $21.68 |
| 2027-11-15 | Probability-weighted model **D** | $458,839.4 | $16,662.5 | $18.49 |
| 2027-11-15 | O2 Selective normalization **D** | $465,706.4 | $18,243.0 | $20.25 |
| 2028-11-15 | Street consensus, date/share rebased **D** | $484,687.1 | $23,509.3 | $26.09 |
| 2028-11-15 | Consensus less identifiable basis **D** | $484,687.1 | $22,562.7 | $25.04 |
| 2028-11-15 | Probability-weighted model **D** | $476,790.5 | $19,652.9 | $21.81 |
| 2028-11-15 | O2 Selective normalization **D** | $491,326.5 | $22,877.4 | $25.39 |

## Gaps

Gap sign is Street consensus minus O2 common net income. Scale equals the revenue difference multiplied by O2’s common net margin. Margin is the exact residual.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| 2027-11-15 | **+$2,304.9m** | **+$1,015.9m**: $1,007.8m after-tax intangible amortization plus $8.1m excess-asset income | **-$175.2m**, using O2’s 3.9173% margin | **+$1,464.2m residual**; pure operating margin is not separately computable because the Street adjustment basket is incomplete |
| 2028-11-15 | **+$631.9m** | **+$946.6m**: $938.5m after-tax intangible amortization plus $8.1m excess-asset income | **-$309.1m**, using O2’s 4.6562% margin | **-$5.5m residual**; pure operating margin is not separately computable |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| 2027 earnings acceleration and 13%–16% adjusted-EPS target | O1; condition in O2 | Already weighed. Current consensus calls for 13.7% FY27 EPS growth; management described the lower end as a reasonable starting point. Both include adjusted earnings and buyback effects inconsistent with the policy owner-cash/share convention. | A literal adoption would increase early adjusted earnings, but the owner-cash effect is not computable without capex, working capital and other reinvestment. |
| Medical trend, repricing and reserve quality | O2; conditions O1/O3/O5 | Already weighed. Q3 MCR was 88.4% and benefited from $610m of favorable development, while filings say medical intensity and unit costs remain elevated. | No change; sustained current-year cost performance without favorable development remains the resolving evidence. |
| Optum Health recovery | O1; conditions O2/O5 | Already weighed. Q3 GAAP/adjusted margins were 3.2%/2.6%; revenue fell 10%, and the 6%–8% objective remains a 2028 target. | Reaching the target with disclosed cohort returns would favor O1; current evidence does not establish it. |
| Employer attrition, MA contraction and external Rx script loss | O2/O5; conditions O3 | **Under-argued previously.** Q3 disclosed 165,000 employer attrition, 935,000 MA contraction and Rx script losses at UHC and other customers. | Would increase O5 only if 2027–2030 renewals show widespread voluntary losses; current evidence supports selective contraction in O2. |
| Medicare rates, Stars and risk coding | O3; conditions O1/O2 | Already weighed. At least 69% of members were in 4+ Star plans, but the filing says 2027 MA funding remains below forward medical trend. | No change. Payment-year 2028 Stars revenue and final audit/legal outcomes remain decisive. |
| PBM transparent fee model and 100% rebate pass-through | O3; possible O4 | Already weighed. Company commitment becomes effective January 1, 2028; customer economics and margin impact remain undisclosed. | A durable lower Rx margin belongs in O3; an ownership remedy belongs in O4. |
| Prior-authorization, rural-payment and benefit reforms | O5; condition in O2 | **Under-argued as a commercial topic.** Company committed to cut prior authorization volume 30%, accelerate payments to 1,500 rural hospitals, and expand doula/behavioral benefits, but disclosed no retention or profit effect. | Would reduce O5 only after measurable renewal, access, appeal and provider-satisfaction improvement. |
| Breakup, DOJ and vertical-integration remedies | O4; conditions O3/O6 | Already weighed. No new enacted separation requirement or final parent-level remedy was identified. | No change. Enactment, final judgment or consent order remains the trigger. |
| New partnerships, distribution or material contracts | O1/O2 if found | **Absent.** Current filings and announcements disclose product initiatives and $10.2bn of remaining performance obligations, but no new material partner or placement contract with separately disclosed economics. | No effect without a signed contract, revenue amount and retention economics. |

## Bridge

These are diagnostics only and are not applied.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar $475 DCF | Discount rate/WACC | — | Exact UNH WACC and capital structure assumptions are undisclosed; FCFF/WACC also differs from the mandated FCFE/equity-hurdle convention. |
| Morningstar $475 DCF | Explicit horizon | — | General methodology permits five to ten years; the UNH-specific horizon is not disclosed. |
| Morningstar $475 DCF | Terminal RONIC and moat fade | — | Narrow moat means excess returns are expected for at least ten years, not that they end at year 10. UNH’s Stage II duration and RONIC path are undisclosed. |
| Morningstar $475 DCF | Share count | — | UNH-specific diluted share count is not disclosed in the public note. |
| BYU blended target | Share count: 901.023m → 906m | **-$1.57 weighted**, to $284.73 | Recomputable; rejected as stale. Outcome effects are given in C5. |
| BYU blended target | Equal one-third DCF, TEV/EBITDA and P/E weighting | — | Outside discount rate, terminal assumptions, forecast-to-valuation timing and selected multiples are absent. |
| BYU DCF component | Explicit forecast through 2029 | — | No terminal value, discount rate or owner-cash/FCFF bridge is disclosed, so shortening this run’s ten-year schedule cannot be isolated. |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated compounding | 17.0% **J** | **$482.74 D** |
| O2 | Selective normalization | 44.0% **J** | **$344.04 D** |
| O3 | Public-program squeeze | 22.0% **J** | **$155.81 D** |
| O4 | Forced separation | 10.0% **J** | **$175.70 D** |
| O5 | Trust-led erosion | 6.5% **J** | **$15.56 D** |
| O6 | Parent restructuring | 0.5% **J** | **$0.00 D** |
| **Weighted** |  | **100.0%** | **$286.31 D** |

## Change log

No C finding was applied. Probabilities, outcome values and the **$286.31** weighted value remain unchanged.