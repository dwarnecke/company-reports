# Berkshire Hathaway Inc. — Refute stage

**Security:** Berkshire Hathaway Inc. Class B common stock, NYSE **BRK.B**  
**Valuation date:** **November 9, 2026**  
**Corrected probability-weighted scenario value:** **$358.57 per Class B-equivalent share**, down from **$444.85**.

Four findings are applied:

1. The model used October’s 4.20% ERP even though Damodaran had published a newer November 1 value of 4.41%. The hurdle rate is **9.27%, not 9.06%**.
2. BHFC’s $18.181 billion of senior unsecured, Berkshire-guaranteed notes are financial debt, not operating liabilities.
3. O4, O5, O6 and O8 assumed consolidated margin expansion unsupported by operating evidence or the identified moats.
4. From P6, businesses classified as having no moat were still assigned growth above each outcome’s terminal rate.

Probabilities, outcome definitions and the partition remain unchanged.

## Sources and verification scope

Primary sources were rechecked November 9, 2026 through 14:47 CST:

- [Berkshire September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm), accession 0001193125-26-452412: consolidated statements, pp. 2–7; Note 2, pp. 8–9; Note 16, pp. 18–19; MD&A, pp. 33–49.
- [Berkshire 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1067983/000119312526083899/brka-20251231.htm), consolidated statements, MD&A and Notes 5, 6, 16 and 26.
- [Berkshire November 9, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452530/brka-20261107.htm), Items 2.02 and 9.01. It only furnishes the November 7 earnings release and adds no later operating guidance.
- [BHE September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1081316/000108131626000026/bhe-20260930.htm), Note 10, liquidity and capital resources, capital expenditures pp. 40–43, and credit-rating disclosures.
- [Treasury Daily Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 6, 2026 row.
- [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 and prior-month entries.
- Outside coverage, including the [Associated Press November 7 earnings report](https://apnews.com/article/815275690be3053d772802d97415ff26), emphasized the same buyback and GEICO issues already captured by the outcomes. It supplied no contrary primary fact used in the corrections.

No filing published after the valuation date was available. The same-day Berkshire 10-Q, 8-K, and BHE filing were included in this review.

## Findings and corrections

### R1 — The hurdle rate used a stale ERP

The model used Damodaran’s October 1 adjusted-payout TTM ERP of 4.20%. Damodaran’s current primary page shows that the newest published observation was **4.41% on November 1, 2026**, with 4.20% identified as the prior month. Treasury’s newest nominal ten-year par yield remained **4.86% on November 6**.

Thus:

\[
r=0.0486+0.0441=\mathbf{0.0927}
\]

This is a calculation-input error, not a change caused by the valuation result. Correcting it reduces the weighted value by **$13.13 per share**.

### R2 — BHFC notes are debt, not operating funding

The 10-Q calls BHFC’s obligations **senior unsecured notes**, says they are fully and unconditionally guaranteed by Berkshire, and describes Berkshire’s guarantee as absolute and irrevocable. The notes fund a portion of manufactured-home loans and leased equipment, but they are not deposits, warehouse facilities, securitizations, customer funds, or liabilities contractually extinguished as the assets run off. They therefore do not meet the policy exception for operating funding. [Berkshire 10-Q, Note 16, pp. 18–19](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm).

Corrected financing inputs, all derived:

| Input | Modeled | Corrected |
|---|---:|---:|
| Financial debt | $112.602bn | **$130.783bn** |
| Invested capital | $667.035bn | **$685.216bn** |
| \(L\) | 16.880973% | **19.086390%** |
| Loan/lease reinvestment per dollar of revenue growth | 7.673511% | **12.065933%** |
| Opening debt rate | 4.03% | **4.156504%** |

The corrected opening rate is annualized Q3 interest expense of $1.359 billion divided by $130.783 billion debt. Because BHFC interest had previously remained inside operating margin, $603.903 million of disclosed annual coupon cost is added back to EBIT before the corrected interest charge is deducted. The $603.903 million is derived from the Note 16 currency-specific balances and rates.

The resulting weighted effect is **−$4.09 per share**.

### R3 — Consolidated margin expansion outran the evidence

The model raised terminal EBIT margins to 19.0% in O4, 17.5% in O5 and O8, and 21.0% in O6. The research found structural barriers in insurance capacity and funding, BNSF’s network, regulated utilities and pipelines—but not in manufacturing, service, McLane or Pilot. It did not quantify a mechanism capable of raising the entire group’s margin by 3–7 percentage points.

Contrary primary evidence includes:

- Manufacturing plus service and retailing earned an **8.5% pretax margin** in 9M2026. [Berkshire 10-Q, MD&A pp. 41–44](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm).
- OxyChem earned $192 million pretax on $3.9 billion revenue after acquisition, a derived **4.92% reported-period margin**. Taylor Morrison’s owner cash is not separately disclosed.
- GEICO’s Q3 combined ratio was already 91.4%; O6’s terminal 92.5 does not itself provide incremental margin expansion.
- BNSF’s 9M operating ratio was **64.932%**, derived from $12.591 billion expense and $19.391 billion revenue. Improving it to the modeled 62.4% adds only about **0.176 percentage point** to consolidated margin at O6’s P10 BNSF revenue share. [Berkshire 10-Q, MD&A pp. 34 and 39–40](https://www.sec.gov/Archives/edgar/data/1067983/000119312526452412/brka-20260930.htm).

The applied effective-EBIT-margin ceilings are labeled judgments:

| Outcome | Corrected ceiling | Basis |
|---|---:|---|
| O4 Acquisition expansion | 14.500% | P1 margin; initial acquisitions do not support group-wide expansion |
| O5 Share retirement | 14.300% | Corrected operating run rate; no operating-margin mechanism in the outcome |
| O6 Operating modernization | 15.175% | 15.0% P1 assumption plus the quantified BNSF contribution |
| O8 Decentralized continuity | 14.500% | P1 margin; no distinct margin-expansion mechanism |

The exact replacement values are judgments, so their valuation effects are estimates. The weighted reduction is **$66.33 per share**.

### R4 — No-moat businesses received above-terminal growth

From P6, manufacturing, service, McLane, Pilot and corporate revenue retained positive growth spreads even though research classified them as having no demonstrated moat. In O3 and O4 the acquisition-related boosts had ended, but the components continued above the outcome’s terminal growth rate.

The correction caps each of those components at its outcome’s terminal growth rate beginning in P6. Insurance, BNSF and BHE retain their separately modeled paths because research identified current structural barriers there. This lowers the weighted value by **$2.74 per share**.

## Challenges not applied

### Working capital

The model uses working-capital investment equal to 6% of incremental revenue. Historical consolidated ratios ranged from a 1.53% source to a 0.69% use of revenue, and the figures include insurer float. The assumption is weak, but the evidence does not support a single replacement ratio. A signed effect cannot be computed without separate paths for insurance float, inventories, receivables and customer financing.

### Excess assets

The $150 billion operating minimum is a judgment, not a disclosed requirement. Berkshire’s disclosed repurchase floor is only $30 billion, but it is not evidence that all cash above $30 billion is distributable after insurance capital, claims, subsidiary restrictions and acquisition liquidity.

Using $30 billion solely as a mechanical upper bound would add $120 billion, or **+$56.48 per share** to O1–O8 and **+$56.20 weighted**. It is not applied.

### O0 recovery

Zero common recovery in Group fracture is not established by primary evidence. Conversely, $761.4 billion of reported equity does not establish a positive recovery after the modeled compound shock and intervention. If a supportable O0 recovery of \(x\) per share were later established, its weighted effect would be \(0.005x\). No value is applied.

### Utility evidence

The stand-alone BHE filing reports $11.221 billion of forecast 2026 capital expenditures, investment-grade PacifiCorp debt ratings, multiple financing sources, and an inability to estimate additional wildfire losses. [BHE September 2026 Form 10-Q, capital resources, capex and Note 10](https://www.sec.gov/Archives/edgar/data/1081316/000108131626000026/bhe-20260930.htm). This strengthens both sides of the existing Utility retrenchment rationale but does not contradict its probability or modeled mechanism.

## Independent calculation checks

The recomputation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/BRK-B/BRK-B-20261109T192345Z-577c/workings/04-refute-recompute.ps1). It uses decimal arithmetic, states inputs at the top, and independently rebuilds revenue, earnings, owner cash, financing, discounting and terminal value.

### Trailing twelve months

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 371,444 | 301,130 | 277,212 | **395,362** |
| Net income attributable | 66,968 | 57,885 | 47,769 | **77,084** |
| D&A | 13,476 | 10,693 | 9,927 | **14,242** |
| Capex | 20,927 | 16,137 | 14,725 | **22,339** |
| Working-capital investment | (1,355) | 3,604 | 719 | **1,530** |
| Net borrowing | 3,026 | (96) | 452 | **2,478** |

Unnormalized owner cash reproduces exactly:

\[
77{,}084+14{,}242-22{,}339-1{,}530+2{,}478
=\mathbf{69{,}935}
\]

Normalized net income:

\[
77{,}084-34{,}345+4{,}500+1{,}555-849
=\mathbf{47{,}945}
\]

Normalized owner cash:

\[
47{,}945+14{,}242-22{,}339-1{,}530+2{,}478
=\mathbf{40{,}796}
\]

These are derived amounts from the cited filings, not forecasts.

### Original schedule reproduction

Before applying corrections:

- All ten annual rows for revenue, EBIT, interest, tax, net income, D&A, capex, working capital, other reinvestment, borrowing, owner cash, invested capital, debt, equity and present value reproduced with **zero decimal difference**.
- Every reported per-share value reproduced within substantially less than one cent.
- Probability sum reproduced as **1.000000000000**.
- Every corrected operating balance sheet has a **zero balance error**.

Thus R1 is the only rate/input calculation error. R2–R4 are assumption findings rather than arithmetic mistakes.

### Corrected period 1 and owner-cash bridges

USD billions except margins:

| ID | Revenue | EBIT margin | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 410.6 | 12.647% | 37.9 | 14.4 | 20.5 | (0.2) | (0.4) | 1.1 | **33.4** |
| O2 | 420.6 | 13.344% | 40.5 | 14.7 | 21.0 | 0.4 | 0.8 | 1.4 | **34.5** |
| O3 | 434.0 | 13.639% | 43.0 | 15.6 | 26.0 | 1.2 | 24.4 | 6.9 | **13.8** |
| O4 | 439.3 | 14.500% | 47.8 | 15.8 | 26.4 | 1.5 | 25.1 | 7.1 | **17.7** |
| O5 | 425.9 | 14.300% | 45.5 | 15.3 | 23.9 | 0.7 | 1.5 | 2.0 | **36.8** |
| O6 | 430.5 | 15.140% | 49.6 | 15.5 | 25.0 | 1.0 | 2.0 | 2.4 | **39.5** |
| O7 | 420.6 | 13.944% | 43.6 | 14.7 | 21.9 | 0.4 | 0.8 | 1.6 | **36.9** |
| O8 | 425.9 | 14.500% | 46.2 | 15.3 | 23.9 | 0.7 | 1.5 | 2.0 | **37.5** |

Each owner-cash figure is:

\[
NI+D\&A-Capex-WC-Other+Net\ borrowing
\]

The corrected latest-quarter annualized comparison is $413.9 billion revenue, approximately 14.28% EBIT margin after the BHFC interest add-back, $22.0 billion capex and $14.3 billion D&A.

O1’s margin is more than 10% below the run rate because insurance contraction is its defining mechanism. O3/O4 capex and O4 D&A exceed the run rate by more than 10% because those outcomes explicitly add controlled businesses and separately record acquisition investment. O6 capex is higher because modernization requires additional operating investment. Berkshire gives no consolidated revenue, margin, D&A or tax guidance; the current BNSF/BHE capex evidence was also checked.

### Corrected terminal checks

USD billions except percentages and per-share values:

| ID | Terminal revenue | EBIT margin | Owner cash | Reinvestment | \(g/\)reinvestment return | NOPAT/terminal IC | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|
| O0 | 237.8 | 2.254% | 1.3 | (2.1) | — | 0.85% | **$0.00** |
| O1 | 464.8 | 10.630% | 25.5 | 10.9 | 7.32% | 5.14% | **$241.15** |
| O2 | 527.8 | 11.714% | 31.7 | 14.5 | 8.44% | 6.37% | **$286.85** |
| O3 | 673.4 | 11.090% | 37.5 | 19.0 | 9.42% | 6.31% | **$276.21** |
| O4 | 746.5 | 14.500% | 56.5 | 30.3 | 11.13% | 8.43% | **$395.04** |
| O5 | 604.1 | 14.300% | 47.3 | 21.2 | 11.69% | 8.20% | **$376.90** |
| O6 | 657.5 | 15.175% | 51.6 | 30.2 | 10.97% | 8.98% | **$418.89** |
| O7 | 552.6 | 14.009% | 44.8 | 15.6 | 12.19% | 7.74% | **$349.91** |
| O8 | 616.9 | 14.500% | 49.5 | 21.7 | 11.85% | 8.45% | **$387.81** |

The corrected hurdle is 9.27%. O1 and O2 marginal terminal returns are below it. O3 is approximately equal. O4–O8 retain marginal returns above the hurdle, but their balance-sheet NOPAT returns remain below it. Their remaining excess marginal returns rest on the structural insurance, rail, regulated-utility and pipeline barriers identified in research—not on the corrected no-moat components.

The time-boxed IAG arrangement and Northern Powergrid settlement are not used to justify terminal returns.

### Fade test

The independent calculation exactly reproduces the model’s P5-ratios-held sensitivity:

| ID | Modeled value | P5 ratios held | Difference |
|---|---:|---:|---:|
| O1 | 247.97 | 236.56 | (11.41) |
| O2 | 296.49 | 321.39 | 24.90 |
| O3 | 295.18 | 382.51 | 87.33 |
| O4 | 588.27 | 859.94 | 271.67 |
| O5 | 475.70 | 470.58 | (5.12) |
| O6 | 611.53 | 647.45 | 35.91 |
| O7 | 362.75 | 353.47 | (9.28) |
| O8 | 483.88 | 503.55 | 19.67 |

The large O3/O4 differences mainly arise because the sensitivity carries P5 growth—5% and 6%—into perpetuity. Those rates exceed the long-run terminal anchors, so the sensitivity demonstrates terminal dependence but is not a defensible replacement valuation.

### Partition and probabilities

The corrected schedules continue to reach their assigned tests at the same periods:

| Outcome | First pass |
|---|---|
| O0 | P2 |
| O1 | P4 |
| O2 | P4 |
| O3 | P5 |
| O4 | P5 |
| O5 | P5 |
| O6 | P8 |
| O7 | P10 |
| O8 | P10 residual |

A0–A7 priority removes overlaps, and O8 receives every future that fails the higher-priority conditions. Cross-cutting shocks are assigned to the first business mechanism they cause. No omitted mechanism or pairwise overlap was found that justifies changing an outcome or probability.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | The model used the October 1 ERP of 4.20%, although Damodaran’s newest November 1 adjusted-payout TTM ERP was 4.41%. Correct \(r\) is 9.27%. | Confirmed | Yes | O1 −$4.14; O2 −$5.76; O3 −$7.60; O4 −$21.13; O5 −$14.08; O6 −$21.18; O7 −$8.83; O8 −$14.42; O0 $0; **weighted −$13.13**, exact calculation correction |
| **R2** | Assumption | BHFC’s $18.181bn senior unsecured, Berkshire-guaranteed notes do not qualify as operating liabilities. Use debt $130.783bn, IC $685.216bn and \(L=19.086390\%\). | Confirmed | Yes | O1 −$1.75; O2 −$2.79; O3 −$4.80; O4 −$6.06; O5 −$4.12; O6 −$4.81; O7 −$3.32; O8 −$4.30; O0 $0; **weighted −$4.09 estimate** |
| **R3** | Assumption | O4/O5/O6/O8 consolidated margins rose without a quantified moat or operating mechanism capable of producing the increase. Current acquired-business and segment evidence is materially weaker. Apply effective margin ceilings of 14.5%, 14.3%, 15.175% and 14.5%. | Partly confirmed | Yes | O4 −$151.93; O5 −$79.81; O6 −$165.95; O8 −$76.07; other outcomes $0; **weighted −$66.33 estimate** |
| **R4** | Assumption | From P6, businesses research classified as having no moat grew above their outcomes’ terminal rates. Cap manufacturing, service, McLane, Pilot and corporate growth at terminal \(g\). | Confirmed | Yes | O1 −$0.92; O2 −$1.09; O3 −$6.58; O4 −$14.12; O5 −$0.79; O6 −$0.70; O7 −$0.70; O8 −$1.28; O0 $0; **weighted −$2.74 estimate** |
| **R5** | Assumption | Working capital at 6% of incremental revenue is not supported by volatile consolidated history that includes insurer float. | Unresolved | No | Cannot compute without an evidence-based path separating float, receivables, inventory and customer financing |
| **R6** | Assumption | The $150bn operating-cash minimum is judgmental; the disclosed $30bn repurchase floor is not a distributable-cash test. | Unresolved | No | O1–O8 **+$56.48 each**, weighted **+$56.20 upper bound** if only $30bn were retained; O0 $0 |
| **R7** | Assumption | O0’s zero common recovery is unsupported, but no positive recovery is supportable either. | Unresolved | No | If recovery were \(x\), O0 effect is \(+x\) and weighted effect \(+0.005x\); no sourced \(x\) exists |
| **R8** | Outside discrepancy | The stand-alone BHE filing adds capex, rating and wildfire detail but supports rather than contradicts the existing Utility retrenchment mechanism. | Rejected | No | $0 for every outcome and weighted value |
| **R9** | Assumption | Pairwise overlap and coverage tests do not reveal a partition defect; priority A0–A7 plus O8 residual remains exclusive and exhaustive. | Rejected | No | $0 for every outcome and weighted value |
| **R10** | Calculation error | Independent row-by-row reconstruction reproduced the baseline, original schedules, discounting, terminal values, fade sensitivities and probability sum. No additional arithmetic error was found. | Rejected | No | $0 for every outcome and weighted value |

## Workings

| Outcome | Modeled value | Recomputed corrected value |
|---|---:|---:|
| O0 Group fracture | $0.00 | **$0.00** |
| O1 Insurance contraction | $247.97 | **$241.15** |
| O2 Utility retrenchment | $296.49 | **$286.85** |
| O3 Acquisition overreach | $295.18 | **$276.21** |
| O4 Acquisition expansion | $588.27 | **$395.04** |
| O5 Share retirement | $475.70 | **$376.90** |
| O6 Operating modernization | $611.53 | **$418.89** |
| O7 Liquidity reserve | $362.75 | **$349.91** |
| O8 Decentralized continuity | $483.88 | **$387.81** |
| **Probability-weighted** | **$444.85** | **$358.57** |

## Change log

Probabilities are unchanged in every row.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 6.5% → 6.5% | $247.97 → $243.83 |
| R1 | O2 | 7.5% → 7.5% | $296.49 → $290.74 |
| R1 | O3 | 6.0% → 6.0% | $295.18 → $287.59 |
| R1 | O4 | 11.0% → 11.0% | $588.27 → $567.14 |
| R1 | O5 | 11.0% → 11.0% | $475.70 → $461.62 |
| R1 | O6 | 12.0% → 12.0% | $611.53 → $590.35 |
| R1 | O7 | 18.0% → 18.0% | $362.75 → $353.93 |
| R1 | O8 | 27.5% → 27.5% | $483.88 → $469.46 |
| R2 | O1 | 6.5% → 6.5% | $243.83 → $242.07 |
| R2 | O2 | 7.5% → 7.5% | $290.74 → $287.95 |
| R2 | O3 | 6.0% → 6.0% | $287.59 → $282.78 |
| R2 | O4 | 11.0% → 11.0% | $567.14 → $561.08 |
| R2 | O5 | 11.0% → 11.0% | $461.62 → $457.51 |
| R2 | O6 | 12.0% → 12.0% | $590.35 → $585.54 |
| R2 | O7 | 18.0% → 18.0% | $353.93 → $350.61 |
| R2 | O8 | 27.5% → 27.5% | $469.46 → $465.16 |
| R3 | O4 | 11.0% → 11.0% | $561.08 → $409.15 |
| R3 | O5 | 11.0% → 11.0% | $457.51 → $377.70 |
| R3 | O6 | 12.0% → 12.0% | $585.54 → $419.59 |
| R3 | O8 | 27.5% → 27.5% | $465.16 → $389.08 |
| R4 | O1 | 6.5% → 6.5% | $242.07 → $241.15 |
| R4 | O2 | 7.5% → 7.5% | $287.95 → $286.85 |
| R4 | O3 | 6.0% → 6.0% | $282.78 → $276.21 |
| R4 | O4 | 11.0% → 11.0% | $409.15 → $395.04 |
| R4 | O5 | 11.0% → 11.0% | $377.70 → $376.90 |
| R4 | O6 | 12.0% → 12.0% | $419.59 → $418.89 |
| R4 | O7 | 18.0% → 18.0% | $350.61 → $349.91 |
| R4 | O8 | 27.5% → 27.5% | $389.08 → $387.81 |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O0 | Group fracture | 0.5% | **$0.00** |
| O1 | Insurance contraction | 6.5% | **$241.15** |
| O2 | Utility retrenchment | 7.5% | **$286.85** |
| O3 | Acquisition overreach | 6.0% | **$276.21** |
| O4 | Acquisition expansion | 11.0% | **$395.04** |
| O5 | Share retirement | 11.0% | **$376.90** |
| O6 | Operating modernization | 12.0% | **$418.89** |
| O7 | Liquidity reserve | 18.0% | **$349.91** |
| O8 | Decentralized continuity | 27.5% | **$387.81** |
| **Probability-weighted scenario value** |  | **100.0%** | **$358.57** |