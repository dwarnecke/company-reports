# TSLA Outside Comparison

No outside discrepancy warrants a model correction. The six outcomes, probabilities, and probability-weighted value remain unchanged at **$73.51 per share** as of **November 15, 2026**.

The most important apparent disagreement—consensus earnings far above the model—is substantially a measurement-basis difference. Published consensus EPS is normalized/non-GAAP, while the model forecasts GAAP net income after SBC. Period-1 consensus revenue is actually 0.4% below the highest-probability outcome.

All monetary figures are USD millions except per-share amounts.

## Scope and source quality

Sources were ranked as follows:

1. **Tesla SEC filings, proxy, and shareholder update:** primary evidence controlling every model decision.
2. **Tesla-compiled sell-side consensus:** a primary company publication of third-party estimates, though not Tesla guidance.
3. **Morningstar:** independent analyst research with a documented DCF methodology, but the current Tesla-specific model inputs are not publicly disclosed.
4. **ARK Invest:** detailed practitioner model and useful alternative upside thesis, but it is a target-date simulation, not a current DCF fair value; ARK discloses its investment conflict and model bias.
5. **Hargreaves Lansdown:** practitioner research useful for identifying timing and execution questions.
6. **QDD Research, Trefis, and StockAnalysis:** aggregators. QDD supplies the only freely accessible consistent 2026–2028 revenue/EPS series, but gives neither analyst counts nor named data sources, so it has lower evidentiary weight.

Tesla’s October 19 consensus names 23 contributing sell-side firms, but their underlying reports and long-range models were not publicly accessible. The current full Morningstar Tesla report was also inaccessible. These are coverage gaps, not reasons to infer their assumptions. [S3, S7]

## Consensus alignment

QDD reports the following fiscal-year mean estimates:

| Fiscal year | Revenue | Normalized EPS |
|---|---:|---:|
| 2026 | 107,545 | $1.68 |
| 2027 | 119,995 | $2.11 |
| 2028 | 139,620 | $2.75 |

These are sourced facts from the aggregator. Tesla’s own October 19 company-compiled consensus provides a useful near-term check: 2026 revenue of $107,130 million, GAAP EPS of $0.90, and non-GAAP EPS of $1.69. That supports interpreting QDD’s $1.68 as normalized rather than GAAP EPS. [S3–S5]

The model periods end each November 15. Consensus was rebased as follows:

\[
P1\ revenue
=0.5(107{,}545-78{,}669)
+\frac{319}{365}(119{,}995)
=119{,}310.342
\]

The first term represents the remaining half of Q4 2026; $78,669 million is Tesla’s reported nine-month revenue. [S1]

Tesla reported 2026 quarterly non-GAAP net income of $1,453 million, $1,153 million and $1,697 million, totaling $4,303 million through September. [S2]

\[
\begin{aligned}
Q4\ normalized\ NI
&=1.68(3{,}545.986249)-4{,}303\\
&=1{,}654.257
\end{aligned}
\]

\[
\begin{aligned}
P1\ normalized\ NI
&=0.5(1{,}654.257)
+\frac{319}{365}[2.11(3{,}545.986249)]\\
&=7{,}366.219
\end{aligned}
\]

\[
P2\ revenue
=\frac{46}{365}(119{,}995)
+\frac{319}{365}(139{,}620)
=137{,}146.712
\]

\[
P2\ normalized\ NI
=\frac{46}{365}[2.11(3{,}545.986249)]
+\frac{319}{365}[2.75(3{,}545.986249)]
=9{,}465.452
\]

These are derived amounts, not sourced company forecasts. EPS is rebased onto the model’s constant 3,545.986249 million diluted shares.

QDD’s 2027–2028 estimates are less secure than its 2026 estimates. For example, Trefis reports 2027 consensus revenue of $121.8 billion and non-GAAP EPS of $2.02, versus QDD’s $120.0 billion and $2.11. Consensus should therefore be read as a diagnostic point, not a single authoritative forecast. [S4, S5]

## Earnings-gap decomposition

Against O3 Industrial Expansion, the highest-probability outcome:

- P1 consensus revenue is only $514 million, or 0.4%, lower.
- P2 consensus revenue is $9,154 million, or 7.2%, higher.
- The much larger net-income differences compare normalized consensus with GAAP model earnings.

Tesla’s latest-quarter normalization bridge was:

| Q3 2026 item | Effect on normalized versus GAAP NI |
|---|---:|
| SBC, net of tax | +982 |
| Digital-asset unrealized gain | −224 |
| SpaceX investment unrealized loss | +108 |
| Certain tax items | +44 |
| **Total basis difference** | **+910** |

Annualizing that quarter gives an estimated **$3,640 million basis component**. This is a derived run-rate estimate, not a forecast. [S2]

Using that estimate:

\[
Gap=Basis+Scale+Margin\ residual
\]

| Period | Consensus normalized NI less O3 GAAP NI | Basis estimate | Scale | Margin residual |
|---|---:|---:|---:|---:|
| P1 | 4,241 | 3,640 | (13) | 614 |
| P2 | 4,747 | 3,640 | 337 | 769 |

Scale applies the revenue difference at O3’s modeled GAAP net margin. The “margin” column is a residual and also absorbs any error from extending the latest-quarter basis adjustment into future years. Because neither QDD nor the contributing analysts publish future GAAP/non-GAAP reconciliations, a definitive basis-versus-margin split cannot be established.

The evidence therefore does not support raising O3’s GAAP margin merely to match normalized EPS consensus.

## Major outside disagreements

### Morningstar

Morningstar raised its fair value estimate to **$475** from $450, citing higher FSD adoption and lower near- and medium-term capex; it assigns Tesla a narrow moat and very-high uncertainty rating. [S7]

The raw difference from this run’s $73.505211 value is **+$401.494789 per share**, but this is not attributable to a single convention:

- Morningstar does not publish the Tesla-specific WACC in the accessible article.
- Its current Tesla cash-flow schedules, share count, FSD revenue, capex, Stage II duration and terminal RONIC are unavailable.
- Morningstar’s general methodology uses five to ten explicit years, followed by a moat-dependent RONIC fade and then a perpetuity, discounting FCFF at WACC. This run uses ten explicit owner-cash periods and a direct terminal value discounted at the prescribed 9.56% equity hurdle. [S8]

The corrected model’s own rate sensitivities are:

| Diagnostic | Weighted value | Effect |
|---|---:|---:|
| `r − 100 bp` | 90.36 | +16.85 |
| Central `r = 9.56%` | 73.51 | — |
| `r + 100 bp` | 61.34 | −12.16 |

These are model sensitivities, not a Morningstar bridge. Morningstar’s $475 cannot be reconstructed without its Tesla-specific operating and valuation inputs.

### ARK Invest

ARK’s October 2026 model projects, for 2031:

- 10.2 million vehicles sold;
- 8.1 million Robotaxis;
- $753 billion ride-hail net revenue;
- approximately one million external Optimus robots and $212 billion of Optimus revenue;
- $1.449 trillion total revenue and a 61% EBITDA margin;
- approximately 80% of enterprise value from Robotaxi. [S9]

This is a legitimate alternative upside thesis, but the primary evidence does not yet establish those scale economics. Tesla currently discloses 10.2 million cumulative vehicle deliveries, 1.74 million active FSD subscriptions, almost two million cumulative unsupervised Robotaxi miles, and Optimus in early production ramp with no installed annual capacity disclosed. It has not disclosed Robotaxi utilization, revenue per mile, intervention expense, fleet gross profit, external Optimus orders, price, useful life or customer payback. [S2]

ARK’s output is a 2031 target-date value derived from a simulation and cash-flow-yield framework, not a present-value DCF. It was therefore not inserted into or reverse-engineered through this model.

### Shares outstanding

QDD displays 3,953 million shares outstanding. That approximates Tesla’s 3,952.730153 million voting shares but includes 423.743904 million CEO award shares that remained unearned. The policy count subtracts those shares and adds 17 million other potentially dilutive securities:

\[
3{,}952.730153-423.743904+17.000
=3{,}545.986249\text{ million}
\]

Tesla’s proxy states that none of the 12 CEO tranches had been earned at the proxy date. [S11]

Using QDD’s 3,953 million as the DCF denominator would reduce the weighted value by $7.57 per share, but the filing evidence supports retaining the policy count.

## Outcome and topic assessment

No new mechanism requires another outcome:

- Higher FSD adoption and lower capex are conditions within O1 and O3, not a new business state.
- ARK’s Robotaxi and Optimus scale assumptions map directly to O1 and O2.
- Energy demand from data centers remains inside O3 and O4. Tesla reported its highest energy order rate and backlog and opened 50 GWh of Texas capacity, but Q3 energy revenue still fell 16%, partly from lower Megapack ASP and tariff refunds. [S1, S2]
- Lower capex timing does not eliminate reinvestment risk. Tesla still guides to more than $20 billion of 2026 capex, while ARK assumes approximately $225 billion of cumulative AI infrastructure spending by 2031. [S1, S9]
- A SpaceX combination remains a cross-cutting condition. Tesla has formed a disinterested special committee to examine arrangements including a business combination, but there is no definitive agreement, exchange ratio, financing structure or committee recommendation. [S1]
- Hargreaves Lansdown’s view that material autonomy benefits remain two to three years away and robotics benefits later still is already represented by the outcomes’ resolution dates and does not contradict their probabilities. [S10]

No probability rationale is missing or contradicted by the new evidence. Probabilities continue to sum to exactly 1.00.

## Source register

All sources were retrieved **November 15, 2026 at approximately 03:08 CST**.

- **S1 — Primary:** Tesla, Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm), statements and MD&A pp. 5, 33–38; Note 14 pp. 27–28; Item 5 p. 41.
- **S2 — Primary:** Tesla, Inc., [Q3 2026 Quarterly Update](https://assets-ir.tesla.com/tesla-contents/IR/TSLA-Q3-2026-Update.pdf), operational summary pp. 3, 5–8; outlook; financial summary; GAAP-to-non-GAAP reconciliation.
- **S3 — Company compilation of sell-side estimates:** Tesla Investor Relations, [Q3 2026 Earnings Consensus](https://ir.tesla.com/press-release/earnings-consensus-third-quarter-2026), October 19, 2026, P&L and EPS tables.
- **S4 — Data aggregator:** QDD Research, [Tesla Inc. Quant Stock Report](https://www.qddresearch.com/us/tsla/), November 13, 2026, “Estimates and valuation” and “Estimate revisions” tables.
- **S5 — Data aggregator:** Trefis, [Tesla data and forecasts](https://www.trefis.com/data/companies/TSLA), “Revenue Growth” and “Earnings” tables and footnote 1 identifying non-GAAP consensus.
- **S6 — Data aggregator:** StockAnalysis, [Tesla Stock Forecast](https://stockanalysis.com/stocks/tsla/forecast/), revenue and EPS forecast tables; S&P Global source disclosure; updated November 13, 2026.
- **S7 — Independent analyst research:** Morningstar, Seth Goldstein, [Tesla Earnings: Shares Fall on Slower Deliveries Growth Outlook; Raising Valuation](https://www.morningstar.com/stocks/tesla-earnings-shares-fall-slower-deliveries-growth-outlook-raising-valuation), October 22, 2026, Key Metrics and earnings assessment.
- **S8 — Methodology:** Morningstar, [Equity Analyst Report—Research Methodology for Valuing Companies](https://developer.morningstar.com/content/hidden-from-navigation/morningstar-company-report-advisor.pdf), pp. 20–21, Stages I–III and WACC convention.
- **S9 — Investment-manager research:** ARK Invest, Tasha Keeney and Daniel Maguire, [ARK’s Expected Share Price for Tesla in 2031](https://www.ark-invest.com/articles/valuation-models/arks-expected-share-price-for-tesla-in-2031), October 19, 2026, “Example Base, Bear, Bull Output,” Robotaxi, Optimus, AI Infrastructure and model-disclosure sections.
- **S10 — Practitioner research:** Hargreaves Lansdown, Matt Britzman, [Tesla Q3 Results: Making Progress, Costs in Focus](https://www.hl.co.uk/shares/share-research/tesla-q3-results-making-progress-costs-in-focus), October 22, 2026, operating outlook and ESG-risk sections.
- **S11 — Primary:** Tesla, Inc., [2026 Definitive Proxy Statement](https://www.sec.gov/Archives/edgar/data/1318605/000110465926116700/tm267596-1_def14a.htm), pp. 69 and 75–77; October 13 record date, CEO award and voting treatment.

Calculations reproduce in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/TSLA/TSLA-20261115T074405Z-fde3/workings/05-compare-consensus.ps1:1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | QDD’s normalized consensus implies P1/P2 NI of $7.37B/$9.47B versus O3 GAAP NI of $3.13B/$4.72B. Tesla’s reconciliation confirms normalized earnings exclude SBC, digital-asset and SpaceX marks, and certain tax items. P1 revenue is only 0.4% below O3. Do not substitute normalized EPS for GAAP model earnings. QDD is an aggregator; Tesla’s reconciliation is primary. [S2–S5] | Partly confirmed | No | Applied effect: O1–O6 and weighted **$0.00**. Hypothetical value effect cannot be computed from two years of normalized EPS without GAAP adjustments, capex, working capital and other reinvestment. |
| **C2** | Outside discrepancy | QDD displays 3,953M shares; the proxy supports 3,545.986249M under the policy after excluding 423.743904M unearned CEO shares and adding 17M potentially dilutive shares. Reject QDD’s basic/outstanding count as the valuation denominator. QDD is an aggregator; the proxy is primary. [S4, S11] | Rejected | No | If used: O1 **−$18.41**; O2 **−$8.72**; O3 **−$2.99**; O4 **−$1.77**; O5 **−$0.11**; O6 $0; weighted **−$7.57**. |
| **C3** | Outside discrepancy | Morningstar’s $475 fair value, narrow moat, higher FSD adoption and lower capex differ materially from the run. Its general DCF method is disclosed, but its Tesla WACC, cash flows, Stage II fade, RONIC and share count are not. Morningstar is high-quality independent secondary research. [S7, S8] | Unresolved | No | O1–O6 and weighted applied effect **$0.00**. The hypothetical effect by convention cannot be computed; the undivided outside-value gap is **+$401.49**, not an attributable effect. |
| **C4** | Outside discrepancy | ARK’s 2031 base case assumes 8.1M Robotaxis, roughly 1M external Optimus units, $1.449T revenue and 61% EBITDA margin. Primary evidence establishes early deployments and installed capabilities, not those unit economics. ARK is detailed practitioner research with a disclosed conflict and a target-date rather than present-value method. [S2, S9] | Unresolved | No | O1–O6 and weighted applied effect **$0.00**. Hypothetical effect cannot be computed without annual GAAP income, reinvestment, financing and discount schedules. |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, ending Nov. 15, 2027 | Probability-weighted model, GAAP | 120,114 | 2,937 | $0.83 |
| P1, ending Nov. 15, 2027 | O3 Industrial Expansion, GAAP | 119,825 | 3,126 | $0.88 |
| P1, ending Nov. 15, 2027 | Rebased consensus, normalized | 119,310 | 7,366 | $2.08 |
| P2, ending Nov. 15, 2028 | Probability-weighted model, GAAP | 131,259 | 5,021 | $1.42 |
| P2, ending Nov. 15, 2028 | O3 Industrial Expansion, GAAP | 127,992 | 4,719 | $1.33 |
| P2, ending Nov. 15, 2028 | Rebased consensus, normalized | 137,147 | 9,465 | $2.67 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | **+4,241** consensus normalized less O3 GAAP | **+3,640 estimate**, latest-quarter normalization gap annualized | **−13 derived** | **+614 residual** |
| P2 | **+4,747** consensus normalized less O3 GAAP | **+3,640 estimate**, latest-quarter normalization gap annualized | **+337 derived** | **+769 residual** |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| FSD adoption and paid software | O1, O3 | Already weighed. Tesla reports more than 75% North American attach and 1.74M active subscriptions, while retail FSD remains supervised. Morningstar assumes higher adoption. [S2, S7] | Higher O1/O3 software revenue and margin; no change because long-term conversion and churn are undisclosed. |
| Robotaxi scale and economics | O1 | Already weighed but outside scale is under-argued. ARK assumes 8.1M Robotaxis and $753B 2031 ride-hail revenue; Tesla does not disclose utilization, revenue per mile or fleet gross profit. [S2, S9] | Would materially increase O1’s path and potentially its probability, but cannot be adopted or valued from current primary evidence. |
| Optimus external commercialization | O2 | Already weighed. Production-quality units and early ramp exist, but no capacity, customer, external order, price or useful-life data is disclosed. [S2] | ARK’s scale would increase O2 growth, margin and probability; evidence remains prospective. |
| Energy and data-center demand | O3, O4 | Already weighed. Highest order rate/backlog and 50 GWh Texas capacity support demand; Q3 energy revenue fell 16% and ASP/tariff effects complicate economics. [S1, S2] | Faster backlog conversion would favor O3/O4; no new probability evidence. |
| Automotive backlog and battery constraint | O3, O5 | Already weighed. Four-year-high backlog and battery-constrained production coexist with a 2% Q3 delivery decline. [S2] | Sustained pricing and utilization would favor O3 over O5; one quarter does not settle durability. |
| Capex timing and Terafab | All; especially O5/O6 | Already weighed. Morningstar sees lower near-term capex; Tesla still guides above $20B for 2026; ARK assumes approximately $225B cumulative AI infrastructure spending by 2031. [S1, S7, S9] | Lower capex would improve owner cash; an AI spending surge would increase reinvestment and impairment risk. No quantified long-term company schedule exists. |
| SpaceX combination | Cross-cutting condition in O1–O6 | Corrected in Refute finding R3. The special committee is primary evidence, but transaction terms remain absent. [S1] | Could affect every outcome; no separable outcome or value is possible without transaction terms. |
| Autonomy safety and regulation | O1; conditions O3/O5 | Already weighed. Unsupervised mileage is rising, but supervised retail FSD remains distinct and regulatory approvals remain decisive. [S2] | Broader approvals favor O1; adverse safety findings favor O3/O5. No new decisive ruling was found. |
| CEO dependence and award dilution | All | Already weighed. Hargreaves identifies key-person risk; all 423.744M CEO award shares remained unearned at the proxy date. [S10, S11] | Earned tranches would alter future dilution, but the current policy count remains supported. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar $475 fair value | Raw outside-value difference from $73.505211 | **+$401.49**, diagnostic only | This is not attributable to one convention. |
| Morningstar DCF | Discount rate: FCFF/WACC versus 9.56% owner-cash equity hurdle | Morningstar-specific effect **not computable**. Model-only `r−100 bp`: +$16.85; `r+100 bp`: −$12.16 | Tesla-specific WACC is not disclosed. |
| Morningstar DCF | Explicit horizon and Stage II fade | Not computable | Tesla’s Stage I length, fade duration, growth, reinvestment and RONIC schedules are unavailable. |
| Morningstar DCF | Narrow-moat life and terminal RONIC | Not computable | The rating is disclosed, but the Tesla-specific moat-fade years and terminal inputs are not. |
| Morningstar DCF | Share count | Not computable | Current Tesla report does not disclose the valuation share count. |
| Morningstar DCF | Higher FSD adoption and lower capex | Not computable | The current article gives no annual adoption, revenue, margin or capex schedules. |
| ARK 2031 model | Target-date enterprise value/cash-flow-yield simulation | Not bridged into the DCF | It is a 2031 target-date output, not a current fair value, and lacks a compatible annual owner-cash discount schedule. |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Autonomous Network | 30% | **$178.82** |
| O2 | Robotics Scale | 8% | **$84.73** |
| O3 | Industrial Expansion | 37% | **$29.00** |
| O4 | Energy Pivot | 13% | **$17.23** |
| O5 | Capital Impairment | 10% | **$1.09** |
| O6 | Funding Failure | 2% | **$0.00** |

Probability total: **1.00**. Probability-weighted scenario value: **$73.51 per share**.

## Change log

No outside discrepancy was adopted.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| _None_ | — | — | — |