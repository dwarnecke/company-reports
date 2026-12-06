# UNH — Refute

**Valuation date: November 15, 2026.**

The prior **$295.15 per-share probability-weighted scenario value was overstated**. Two applied findings reduce it to **$286.31**, a **$8.85-per-share** correction:

- A terminal-value calculation error reduces the weighted value by **$5.32**.
- The unsupported use of company-wide moats to justify O1’s 12% terminal return on new capital reduces it by another **$3.52**.

Outcome definitions and probabilities remain unchanged.

Notation: **F** = sourced fact; **D** = derived amount; **J** = judgment or estimate. Monetary amounts are USD millions unless stated otherwise.

## Findings

### R1 — Gordon terminal values begin before owner cash reaches stable growth

The model computed:

\[
TV_{10}=\frac{FCFE_{11}}{r-g}
\]

That formula requires owner cash after period 11 to grow immediately at \(g\). But the model separately set:

\[
Investment_{11}=\frac{g}{RONIC}\times NOPAT_{10}
\]

and rolled debt at \(L\) times that investment. Consequently, period-11 invested-capital growth differs materially from \(g\). Interest, debt and owner cash therefore do not enter the assumed steady state in period 11.

I independently rebuilt every segment statement, common-income calculation, owner-cash bridge and balance sheet from the disclosed drivers. Before correcting the terminal tail, the independent Gordon values matched the modeled values to six decimals. I then rolled revenue, NOPAT, investment, debt, interest and owner cash through year 500; by then owner-cash growth had converged to \(g\), with the remaining value capitalized only at that point.

| Outcome | Terminal \(g\) | Period-11 invested-capital growth | Period-10 average operating return | Modeled value | Exact-tail value | Correction |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 3.50% | 5.671% | 19.445% | $512.06 | $503.48 | **-$8.58** |
| O2 | 3.50% | 5.485% | 14.981% | $351.50 | $344.04 | **-$7.46** |
| O3 | 3.00% | 3.623% | 9.662% | $157.83 | $155.81 | **-$2.02** |
| O4 | 3.00% | 3.648% | 10.336% | $177.87 | $175.70 | **-$2.17** |
| O5 | 1.50% | 1.041% | 4.165% | $14.35 | $15.56 | **+$1.21** |

The probability-weighted effect is **-$5.32 per share**. This is a reproduced calculation error, not a change in assumptions.

The operating balance sheets themselves are sound: the largest independently reproduced balance error was less than \(2\times10^{-23}\) million.

### R2 — Two claimed company-wide moats do not support O1’s terminal excess return

The earlier research classified national health-plan scale and captive internal distribution as terminal moats. That classification does not satisfy the policy’s required evidence of a protected economic benefit:

- UnitedHealthcare’s short-duration insurance contracts generally have one-year terms and can be cancelled with at least 30 days’ notice. The filing documents scale, licences, capital and infrastructure, but does not establish a comparative lower unit cost or price premium that existing scaled rivals cannot match. Scale and membership are results, not evidence of the benefit mechanism. [UnitedHealth, 2025 Form 10-K, Note 2—Policy Acquisition Costs](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm).
- Optum’s affiliate revenues are recorded at management’s estimate of fair value and eliminated on consolidation. Large affiliate volume therefore does not by itself create consolidated profit or prove savings relative to outside procurement. [UnitedHealth, 2025 Form 10-K, Note 15—Segment Financial Information, lines 2515–2542](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm).

This does not establish that scale or integration have no strategic value. It means the evidence does not qualify them as terminal moats under the specified test.

| Item | Earlier classification | Corrected classification | Where it now enters |
|---|---|---|---|
| National health-plan scale | Efficient-scale moat, UnitedHealthcare | **Not a moat—result/capability claim**; barrier to a new entrant is present, but the protected lower-cost or price benefit against scaled rivals is not established | O1/O2 probability and operating-margin evidence |
| Captive internal distribution | Distribution/ecosystem moat, whole company | **Not a moat—affiliate volume is eliminated internal transfer activity; consolidated benefit is not measured** | O1 probability and separation risk |
| Installed Insight workflows | Switching-cost moat | Retained; multi-year contracts and migration disruption provide a present barrier | Optum Insight |
| Rx purchasing/processing scale | Efficient-scale moat with regulatory erosion | Retained in O1; client migration and 2028 regulation remain erosion channels | Optum Rx |

In O1, Optum Insight and Optum Rx provide **27.714%** of period-10 modeled segment EBIT (D). I therefore revised the terminal return to an EBIT-weighted estimate:

\[
27.714\%\times12.0\%+72.286\%\times9.56\%=10.236\%
\]

This is a **J** estimate: qualifying segments retain the prior 12% return, while the remainder fades to the 9.56% hurdle.

The resulting O1 terminal reinvestment rate becomes **34.192%**, other reinvestment becomes **2.176% of terminal revenue**, and the exact-tail value falls from **$503.48 to $482.74**. The effect is **-$20.73 for O1** and **-$3.52 weighted**.

### R3 — “100% deposit-funded loan growth” is contradicted by the cash-flow evidence

The model’s assumption register said 100% of modeled Optum Bank loan growth was funded by operating deposits because the existing deposit balance exceeded the loan balance. Stock coverage does not establish incremental funding.

- In 2025, net loan originations were **$2.815 billion**, while customer funds administered provided only **$0.366 billion**. [UnitedHealth, 2025 Form 10-K, cash-flow discussion and statement, lines 1031–1045 and 1510–1513](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm).
- In the first nine months of 2026, net loan originations were **$2.232 billion**, while customer funds administered declined by **$0.743 billion**. [UnitedHealth, Q3 2026 Form 10-Q, cash-flow statement p. 6 and MD&A cash table p. 24](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf).

The research-stage TTM bridge was the correct side of this contradiction: it deducted the **$2.759 billion** TTM ordinary-loan investment. The model’s aggregate “other reinvestment” schedule did not contain a separately identifiable loan-growth line, so the erroneous funding statement had no reproducible numerical effect. It is removed from the assumption register; future loan investment remains included in aggregate other reinvestment unless an operating-liability funding flow is separately modeled.

### Findings not applied

#### Interest-rate path

The starting rate is supported: Q3 annualized interest expense was approximately 5.18% of September debt. The longer-run 5.6%–7.0% outcome rates remain judgments rather than filing-derived refinancing rates.

At September 30, long-term debt and financing obligations had a **$71.391 billion carrying value but $63.481 billion fair value**, indicating market rates above portions of the legacy coupon structure. That does not identify a sustainable weighted refinancing rate or spread for each outcome. [UnitedHealth, Q3 2026 Form 10-Q, Note 3, p. 10](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf). The objection remains unresolved and is not applied.

#### Q4 guidance bridge

The model converted rounded adjusted EPS and rounded diluted shares into a Q4 common-income floor. That is necessarily approximate; exact adjusted nine-month common income and the eventual full-year diluted denominator were not provided. Using a 901–906 million share range indicates a valuation effect within approximately **±$0.03 per share**, so no correction is warranted.

#### O6 recovery

The independently reproduced O6 value is **-$14.09 per share before the common-equity floor and $0 after it**. Zero common recovery remains an explicit judgment. The filings establish restricted regulated capital and parent refinancing dependence, but not a restructuring waterfall or asset recovery. Any supported common recovery would only raise O6 and the weighted value; it cannot presently be quantified.

#### November independent review

UnitedHealth’s November 2026 company-sponsored review reported favorable findings about medical-policy development and oversight. This is contrary evidence to a broad governance-failure thesis, but it supplies no customer-retention, provider-access, appeal or renewal data that would resolve O5. [UnitedHealth Group, *Independent Review Program: November 2026 Update*](https://www.unitedhealthgroup.com/investors/standards/reviews.html). It does not change the outcome probability.

## Outcome and probability challenge

The six outcomes remain distinct because the Weigh-stage dominance order removes overlapping tails:

1. Parent default or restructuring → O6.
2. Otherwise, binding separation → O4.
3. Otherwise, dominant government-program/PBM compression → O3.
4. Otherwise, dominant voluntary trust erosion → O5.
5. Otherwise, sustained integrated compounding → O1.
6. Remaining continuing-business paths → O2.

Macroeconomic conditions, medical-cost inflation, cyber recurrence, Star ratings and provider consolidation remain cross-cutting conditions rather than separate outcomes. The probabilities sum to exactly **1.000** using decimal arithmetic.

No filing or announcement published after the valuation date was available because the valuation date and review date are both November 15, 2026. The latest SEC/company items through that date included the November 9 director appointment, November 4 dividend announcement and November independent-review update; none changes an operating outcome or cash-flow path. [UnitedHealth press-release archive](https://www.unitedhealthgroup.com/newsroom/press-releases.html); [November 9 Form 8-K](https://www.sec.gov/Archives/edgar/data/731766/000073176626000274/unh-20261103.htm).

## Corrections and independent recomputation

### TTM baseline

The baseline was independently re-derived from the latest annual and interim statements and remains correct.

| Line | FY 2025 | 9M 2026 | 9M 2025 | TTM calculation | TTM |
|---|---:|---:|---:|---|---:|
| Revenue | 447,567 | 336,447 | 334,352 | 447,567 + 336,447 − 334,352 | **449,662** |
| Common net income | 12,056 | 15,874 | 12,046 | 12,056 + 15,874 − 12,046 | **15,884** |
| D&A | 4,361 | 3,142 | 3,244 | 4,361 + 3,142 − 3,244 | **4,259** |
| Capex | 3,622 | 2,421 | 2,674 | 3,622 + 2,421 − 2,674 | **3,369** |
| Working-capital investment | (2,282) | (4,327) | (2,777) | (2,282) + (4,327) − (2,777) | **(3,832)** |

Sources: [UnitedHealth 2025 Form 10-K, consolidated statements and cash flows](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm); [UnitedHealth Q3 2026 Form 10-Q, statements pp. 1–6](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf).

The owner-cash bridge also reproduces:

| Component | Calculation | Amount |
|---|---|---:|
| Acquisition reinvestment | 4,509 + 1,538 − 4,436 | 1,611 |
| Ordinary-loan reinvestment | 2,815 + 2,232 − 2,288 | 2,759 |
| Cyber provider-loan recovery | 1,680 + 282 − 1,543 | (419) |
| Other identified reinvestment | 1,611 + 2,759 − 419 | **3,951** |
| Net borrowing | 726 − 3,075 − 2,438 | **(4,787)** |
| Unnormalized owner cash | 15,884 + 4,259 − 3,369 − (−3,832) − 3,951 − 4,787 | **11,868** |

The pretax normalization remains **$1.901 billion**:

\[
799\ cyber+2{,}600\ restructuring-648\ gains-850\ excess\ reserve\ development
\]

After 21% tax, normalized common income is **$17,385.79 million** and normalized owner cash is **$13,369.79 million**. The $850 million reserve adjustment is a **J** normalization against the historical median; the other components are filing facts.

### Rate, shares, excess assets and financing

The common hurdle is correctly calculated:

\[
r=5.15\%+4.41\%=9.56\%
\]

- **5.15%:** Treasury nominal 10-year par yield on November 13, 2026, the newest available observation. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, November 13 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- **4.41%:** Damodaran trailing-12-month adjusted-payout implied U.S. ERP dated November 1, 2026. [Damodaran, *Equity Risk Premiums*, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

Other constants also reproduce:

- Diluted-share proxy: **901.023 million** = 896.023 million October 30 cover shares plus approximately 5 million latest-quarter equivalents (D).
- Excess assets: **$200 million**, the stated judgment of $1.2 billion parent-available cash less $1.0 billion operating minimum.
- Debt: **$74.331 billion**.
- Invested capital: **$178.260 billion**.
- \(L=74{,}331/178{,}260=\mathbf{41.6981\%}\).

### Period-1 tests

| Outcome | Revenue | Common net margin | Capex/revenue | D&A/revenue | Tax |
|---|---:|---:|---:|---:|---:|
| O1 | 480,508 | 4.467% | 0.850% | 0.960% | 21.0% |
| O2 | 465,706 | 3.917% | 0.820% | 0.960% | 21.0% |
| O3 | 443,738 | 2.808% | 0.750% | 0.950% | 21.0% |
| O4 | 465,706 | 3.905% | 0.820% | 0.960% | 21.0% |
| O5 | 431,526 | 1.522% | 0.600% | 0.950% | 21.0% |

The Q3 annualized comparators are revenue **$450.776 billion**, adjusted common margin **3.753%**, capex **0.762%**, D&A **0.952%** and reported tax **22.2%**. Management supplied no consolidated period-1 revenue or margin target; 2026 adjusted EPS guidance was at least $20.50. [UnitedHealth, Q3 2026 earnings release, pp. 8–16](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm).

The modeled differences exceeding 10% remain causally identified:

- O1 margin is approximately 19% above the Q3 rate and capex 11.5% above it, consistent with that outcome’s repricing, Optum improvement and investment mechanism.
- O3 margin is approximately 25% below the Q3 rate because its public-program/PBM compression begins during period 1.
- O5 margin is approximately 59% below the run rate and capex 21% below it because customer loss and spending retrenchment define that outcome.

Period 1 correctly contains 46 remaining 2026 days and 319 days of the outcome-specific 2027 path. Post-September 30 investment was rolled into valuation-date debt and invested capital; pre-valuation owner cash was not counted as a future DCF receipt.

### Fade sensitivity and schedule checks

The independent period-5 hold computations exactly reproduce the model’s sensitivity values:

| Outcome | Modeled period-5 hold | Independent period-5 hold |
|---|---:|---:|
| O1 | $575.44 | $575.44 |
| O2 | $370.56 | $370.56 |
| O3 | $144.64 | $144.64 |
| O4 | $143.93 | $143.93 |
| O5 | $(3.61) unfloored / $0 floored | $(3.61) unfloored / $0 floored |

All ten annual schedules, owner-cash bridges, debt rolls, discount factors and balance-sheet totals otherwise reproduce. O6 independently gives **-$14.0892 unfloored and $0 floored**.

The complete reproducible calculation is in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/UNH/UNH-20261115T074123Z-7ed9/workings/04-refute-audit.ps1), SHA-256 `4DCA4082AF2BA644800865B0028AE5B5A5D96BE32B27868C9EF92CD0B0421AF3`.

## Source scope

All sources below were retrieved November 15, 2026, approximately 02:41–02:58 CST.

The five annual financial-statement sets and latest interim filing were rechecked:

- [UnitedHealth 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm), Item 8, consolidated statements and Notes 2, 8 and 15.
- [UnitedHealth 2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/731766/000073176625000063/unh-20241231.htm), Item 8 and Notes 6, 7 and 12–14.
- [UnitedHealth 2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/731766/000073176624000081/unh-20231231.htm), Item 8 and segment information.
- [UnitedHealth 2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/731766/000073176623000008/unh-20221231.htm), Item 8, cash flows and business-combination note.
- [UnitedHealth 2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/731766/000073176622000008/unh-20211231.htm), Item 8 and notes.
- [UnitedHealth Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/731766/000073176626000266/0000731766-26-000266-index.htm), cover, statements, Notes 3–9 and MD&A.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The terminal formula capitalized period-11 owner cash as though it immediately grew at \(g\), although the stated reinvestment/debt recurrence produced period-11 invested-capital growth of 5.671%, 5.485%, 3.623%, 3.648% and 1.041% for O1–O5. Independent reconstruction matched every original Gordon value before rolling the tail to stable growth. Correct by explicitly rolling the stated terminal policy until owner cash converges to \(g\). | Confirmed | Yes | O1 **-$8.58**; O2 **-$7.46**; O3 **-$2.02**; O4 **-$2.17**; O5 **+$1.21**; O6 $0.00; weighted **-$5.32**. Exact calculation effects. |
| R2 | Assumption | The claimed UHC scale and captive-distribution moats do not evidence the required protected consolidated benefit. Insurance contracts are typically annual/cancellable on 30 days; internal Optum sales are at management-estimated fair value and eliminated. [2025 10-K, Notes 2 and 15](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm). Reclassify both as outcome evidence and limit O1’s above-hurdle terminal return to Insight and Rx’s 27.714% EBIT share. | Confirmed | Yes | O1 **-$20.73 estimate**; O2–O6 $0.00; weighted **-$3.52 estimate**. |
| R3 | Assumption | The model’s 100% deposit-funded loan-growth statement is contradicted by 2025 net loan investment of $2.815bn versus $0.366bn customer-fund inflow and 9M26 loan investment of $2.232bn versus a $0.743bn customer-fund outflow. [2025 10-K cash flows](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm); [Q3 2026 10-Q pp. 6 and 24](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf). Remove the funding claim; retain loans inside aggregate other reinvestment. | Confirmed | Yes | **$0.00 as modeled** for O1–O5 and weighted value because the schedule contained no separate loan-growth or deposit-funding term. The standalone economic effect cannot be isolated from aggregate reinvestment. |
| R4 | Assumption | Starting interest expense is supported, but terminal refinancing rates are not derived from a lender quote or filing yield. September long-term debt fair value was $63.481bn versus $71.391bn carrying value. [Q3 2026 10-Q, Note 3 p. 10](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf). A sustainable outcome-specific refinancing spread cannot be recovered from that aggregate disclosure. | Unresolved | No | Sign and amount cannot be computed without a maturity-matched borrowing-rate path for each outcome. |
| R5 | Assumption | The Q4 guidance bridge multiplies rounded adjusted EPS by rounded share counts; exact adjusted common earnings and the full-year diluted denominator were not disclosed. The bridge is approximate rather than a reproduced error. [Q3 2026 earnings release pp. 8–16](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm). | Partly confirmed | No | O1–O5 and weighted value approximately **±$0.03 bound**; O6 $0.00. Sign indeterminate. |
| R6 | Assumption | O6’s zero common recovery is not established by a restructuring waterfall. The filings establish restricted regulated capital and refinancing dependence, but not recovery values. [2025 10-K, Note 10—Regulated Subsidiaries](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm); [Q3 2026 10-Q, liquidity pp. 24–25](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf). | Unresolved | No | O6 effect would be **+\(Recovery/901.023\)** per share and weighted effect 0.5% of that; no finite evidence-based recovery can be computed. |
| R7 | Outside discrepancy | The November company-sponsored medical-policy review is favorable evidence about policy governance omitted from the earlier outside-topic discussion, but it reports no retention, access, appeal or renewal outcomes. [UnitedHealth, *Independent Review Program: November 2026 Update*](https://www.unitedhealthgroup.com/investors/standards/reviews.html). | Partly confirmed | No | Cannot compute for O5 or weighted value because the review supplies no observable cash-flow or retention measure. |
| R8 | Assumption | The objection that O3–O6 have overlapping downside tails is rejected. The stated dominance hierarchy assigns restructuring first, then separation, public-program compression, trust erosion, compounding and finally the residual continuing path. | Rejected | No | O1–O6 and weighted value **$0.00**. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Integrated compounding | $512.06 | **$482.74** |
| O2 — Selective normalization | $351.50 | **$344.04** |
| O3 — Public-program squeeze | $157.83 | **$155.81** |
| O4 — Forced separation | $177.87 | **$175.70** |
| O5 — Trust-led erosion | $14.35 | **$15.56** |
| O6 — Parent restructuring | $0.00 | **$0.00** |
| **Probability-weighted value** | **$295.15** | **$286.31** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated compounding | 17.0% | **$482.74** |
| O2 | Selective normalization | 44.0% | **$344.04** |
| O3 | Public-program squeeze | 22.0% | **$155.81** |
| O4 | Forced separation | 10.0% | **$175.70** |
| O5 | Trust-led erosion | 6.5% | **$15.56** |
| O6 | Parent restructuring | 0.5% | **$0.00** |
| **Weighted** |  | **100.0%** | **$286.31** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 17.0% → 17.0% | $512.06 → $503.48 |
| R1 | O2 | 44.0% → 44.0% | $351.50 → $344.04 |
| R1 | O3 | 22.0% → 22.0% | $157.83 → $155.81 |
| R1 | O4 | 10.0% → 10.0% | $177.87 → $175.70 |
| R1 | O5 | 6.5% → 6.5% | $14.35 → $15.56 |
| R1 | Weighted | 100.0% → 100.0% | $295.15 → $289.83 |
| R2 | O1 | 17.0% → 17.0% | $503.48 → $482.74 |
| R2 | Weighted | 100.0% → 100.0% | $289.83 → $286.31 |
| R3 | O1–O5 | Unchanged | Unchanged; funding disclosure corrected, no separate modeled loan term |
| R3 | Weighted | 100.0% → 100.0% | $286.31 → $286.31 |