# AVGO refutation

The corrected probability-weighted fair value remains **$301.257 per share D** as of November 24, 2026. I reproduced no valuation error. I did confirm:

1. Filed operating working capital was understated by **$0.622 billion D** because accrued interest was treated as an operating liability.
2. The historical D&A presentation includes up to **$0.138 billion D** of operating-lease ROU or other non-acquisition amortization that should not be added back to owner cash flow.

Both corrections affect the historical or operating-balance-sheet presentation, but neither changes forecast cash flow, probabilities, sensitivities or fair value.

`S` denotes sourced, `D` derived and `J` judgment. The independent decimal calculation is in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261124T202025Z-1389/workings/04-refute-audit.ps1).

## Findings and tests

### Trailing baseline and owner cash flow

The filed TTM baseline was independently rebuilt as FY2025 plus nine months FY2026 less nine months FY2025:

| Item | Calculation | Result |
|---|---|---:|
| Revenue | $63.887 + $71.089 − $45.872 | $89.104bn D |
| Operating income | $25.484 + $35.306 − $17.976 | $42.814bn D |
| Net income | $23.126 + $29.747 − $14.608 | $38.265bn D |
| Accounting D&A | ($8.201 + $0.574) + ($6.047 + $0.484) − ($6.116 + $0.426) | $8.764bn D |
| Acquisition-intangible amortization plus depreciation | ($8.062 + $5.942 − $6.010) + $0.632 | $8.626bn D |
| Maximum ROU/other difference | $8.764 − $8.626 | $0.138bn D |
| Capex | $0.623 + $1.013 − $0.386 | $1.250bn D |
| Current working-capital investment | $4.882 + $9.996 − $3.860 | $11.018bn D |
| Other long-term operating investment | Cash-flow-statement operating balances | $0.287bn D |
| SBC | $7.568 + $6.287 − $5.373 | $8.482bn D |

Sources are Broadcom’s [2025 Form 10-K, statements pp. 49–51, lease Note pp. 67–68 and segment Note pp. 84–85](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf) and [Q3 FY2026 Form 10-Q, cash flows p. 5 and segment Note 9 pp. 19–20](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm), retrieved November 24, 2026.

Because leases are classified as operating, their expense remains in net income and ROU amortization should not also be added back. Broadcom does not split ROU amortization from other non-acquisition amortization, so **$0.138 billion is an upper bound**, not a precisely identified ROU amount. I conservatively excluded it from the historical owner-cash-flow bridge:

- Reported net income: **$38.265bn S**
- Plus valuation D&A: **$8.626bn D**
- Less capex: **$1.250bn D**
- Less current working-capital investment: **$11.018bn D**
- Less other operating investment: **$0.287bn D**
- Owner cash flow before borrowing: **$34.336bn D**
- Policy net investment: `$1.250 − $8.626 + $11.018 + $0.287 = $3.929bn D`
- Policy net borrowing: `42.56704673% × $3.929 = $1.672bn D`
- Policy owner cash flow: **$36.008bn D**

The $1.672 billion is the model’s prescribed debt-share convention, not reported historical net borrowing.

Forecast D&A was separately anchored to the filed acquisition-intangible amortization schedule plus depreciation on capital investment. It therefore already functions as D&A excluding operating ROU amortization. No forecast adjustment was reproduced.

### Working-capital classification

The model calculated filed operating NWC as:

`$13.707 AR + $4.523 inventory + $9.968 other current assets − $4.000 payables − $1.506 compensation − $13.080 other current liabilities = $9.612bn D`.

Broadcom’s other-current-liability table shows that the $13.080 billion includes **$0.622 billion of interest payable**, which belongs with financing debt. Correct operating NWC is therefore:

`$13.707 + $4.523 + $9.968 − $4.000 − $1.506 − ($13.080 − $0.622) = $10.234bn D`.

Source: [Q3 FY2026 Form 10-Q, balance sheet p. 2 and Note 3 “Other Current Liabilities” table, HTML lines 568–572](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm), retrieved November 24, 2026.

Consequences:

- Estimated Q4 working-capital investment becomes **$2.47268bn D**, not $3.09468 billion.
- Opening operating capital becomes **$141.36188bn D**, not $141.98388 billion.
- Opening forecast NWC remains the separately estimated **$12.70668bn J**.
- Forecast owner cash flow is unchanged because its first-period working-capital investment starts from that $12.70668 billion estimate.
- Owners’ financing is $0.622 billion lower in every operating-balance-sheet row. Debt, interest, borrowing and equity value do not change.

### Outcomes and probabilities

The six outcomes remain distinct under the weigh-stage rules:

- O1 requires a new cross-customer strategic standard. It is not merely the high-demand tail of O2, which assumes execution of existing customer-specific programs without a new barrier.
- O3 requires loss of a silicon or networking generation; O4 requires failure of VCF customer captivity. These are different competitive mechanisms.
- O5 is a customer-credit or financing loss Broadcom survives. O6 shares the initial financing trigger but must remain separate because it entails default or restructuring.
- Recession, supply disruption, AI regulation and simultaneous moat failures remain conditions or joint tails, not separately probable outcomes.

Google’s agreement covers future TPU generations and related rack components through 2031, while OpenAI describes its Broadcom program as multigenerational. Conversely, Marvell identifies customer internal design and repeated design-win competition as material risks, while Nutanix identifies both VMware migration demand and the cost and operational obstacles to migration. These primary sources support both the central and adverse branches without contradicting their probability rationales. Sources: Broadcom’s [April 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1730168/000119312526144028/d87999d8k.htm); [Broadcom/OpenAI multigeneration announcement](https://investors.broadcom.com/news-releases/news-release-details/openai-and-broadcom-unveil-llm-optimized-intelligence-processor); Marvell’s [Q2 FY2027 Form 10-Q, Item 1A](https://www.sec.gov/Archives/edgar/data/1835632/000183563226000025/mrvl-20260801.htm); and Nutanix’s [FY2026 Form 10-K, Item 1A, lines 826–835](https://www.sec.gov/Archives/edgar/data/1618732/000119312526394793/ntnx-20260731.htm), all retrieved November 24, 2026.

The probabilities independently sum to **1.00 D**. No rationale is missing or contradicted sufficiently to change one.

### Moat and return-on-capital test

| Outcome | Moat supporting `R > r` | Segment able to carry it | Challenge and conclusion |
|---|---|---|---|
| O1 | Outcome-dependent cross-customer custom-compute/Ethernet standard, reusable IP and software captivity | Both semiconductor and software | The new strategic position is not proven today, but creation of that position is O1’s defining cause. `R=20.53% J` equals, rather than exceeds, the semiconductor normalized benchmark. No correction. |
| O2 | Reusable semiconductor IP, specialty know-how and mainframe captivity | Semiconductor was $59.435bn D of TTM revenue; software $29.669bn D | AI design-ins remain contestable, but the return relies on broader reusable IP and installed-base barriers. `R=16% J` is materially below sector benchmarks. No correction. |
| O3 | Remaining specialty semiconductor IP and mainframe captivity after a lost design | Both remaining segments | The displaced program’s moat is expressly removed. `R=13% J` is a severe haircut to benchmarks. No correction. |
| O4 | Semiconductor IP and mainframe captivity; VCF captivity is removed | Semiconductor supplies $305bn J of $334bn J P10 revenue | The failed VCF moat does not support `R`; the dominant semiconductor business does. `R=15% J` remains below its benchmark. No correction. |
| O5 | Surviving technical IP and mainframe barriers | Both remaining operating segments | Financing is expressly excluded as a moat. `R=12% J` is only 267 basis points over `r`. No correction. |

Broadcom’s filed business descriptions establish design integration, patents, specialty manufacturing and installed software; competitor filings establish that future design wins remain contestable. Damodaran’s January 2026 data show normalized ten-year ROIC of **20.53% S** for semiconductors and **22.95% S** for system/application software. Source: [Return on Capital by Sector](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html), semiconductor and software rows, retrieved November 24, 2026.

The moat test gates `R`, not margins. No outcome’s margin was preserved merely because a moat survives.

### Period 1, fade and terminal economics

Broadcom guided Q4 FY2026 revenue to **$34.8bn S**, including **$21.7bn S** of AI revenue. The annualized consolidated run rate is therefore **$139.2bn D**. Source: [Broadcom Q3 FY2026 results, “Fourth Quarter Fiscal Year 2026 Business Outlook”](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial), retrieved November 24, 2026.

| ID | P1 revenue | Versus annualized guide | P10 growth | P10 margin | `R` | P11 NOPAT reinvested, `g/R` |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $167.2bn J | +20.11% D | 3.57% D | 50.0% J | 20.53% J | 17.05% D |
| O2 | $166.9bn J | +19.90% D | 3.67% D | 46.0% J | 16.00% J | 21.88% D |
| O3 | $159.7bn J | +14.73% D | 3.93% D | 38.0% J | 13.00% J | 26.92% D |
| O4 | $162.2bn J | +16.52% D | 3.41% D | 41.0% J | 15.00% J | 23.33% D |
| O5 | $134.0bn J | −3.74% D | 4.04% D | 38.0% J | 12.00% J | 29.17% D |

The positive P1 departures in O1–O4 are large, but they were disclosed as outcome judgments based on program ramps, not represented as management guidance. O5’s lower revenue follows its separate financing-unwind cause. No primary source provides annual customer dollars that would prove these scenario middles wrong.

Every P10 growth rate is within 0.54 percentage points of terminal `g=3.50% J`. Damodaran’s January 2026 after-tax operating-margin observations convert at a 21% tax rate to pretax benchmarks of approximately **43.87% D** for semiconductors and **41.29% D** for software. O3–O5 are at or below these benchmarks; O2’s modest premium and O1’s larger premium correspond to their respective surviving or newly formed barriers. Source: [Margin/ROIC by Sector](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html), retrieved November 24, 2026.

### Discounting and arithmetic

The discount rate was reproduced exactly:

- Nominal ten-year Treasury par yield: **4.92% S**, November 23, 2026, from the [Treasury daily curve, “10 Yr” column and 11/23 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Damodaran trailing-12-month adjusted-payout implied U.S. ERP: **4.41% S**, November 1, 2026, from [Damodaran Online, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- `r = 0.0492 + 0.0441 = 0.0933 D`.

Both sources were retrieved November 24, 2026. The known check produced `100 / 1.10 = 90.909090909091`.

The independent rebuild:

- Accumulated discount denominators through repeated decimal multiplication.
- Recomputed interest on opening debt.
- Recomputed net borrowing and owner cash flow in every period.
- Recomputed each terminal investment as exactly `(g/R) × P11 NOPAT`.
- Recomputed terminal borrowing and owner cash flow.
- Recomputed all four sensitivities.
- Found zero balance-sheet identity error to twelve decimals and zero terminal-formula error to twelve decimals.

The resulting values match the model to the displayed $0.001 per share.

### SBC, debt, cash and recovery tests

SBC remains in GAAP operating expense and is never added back. The forecast ratio falls to 3%, but absolute SBC remains substantial—e.g., $17.430 billion in O1 P10—so the model does not assume it disappears. The latest filing reported $18.221 billion of unrecognized compensation over 2.9 years. Source: [Q3 FY2026 Form 10-Q, Note 7 pp. 17–18](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).

Opening debt of **$57.167bn J**, valuation-date cash of **$31.5bn J**, minimum operating cash of **$5.29445bn J**, excess assets of **$27.20555bn D**, and diluted shares of **4.887bn J** remain estimates because FY2026 ended before the valuation date but was not yet reported. Every $1 billion error in excess assets changes value by approximately **$0.205 per share D**. These were already labeled judgments; no available primary source proves a different November 24 balance.

O6’s recovery arithmetic also reproduces:

- Recoverable assets: **$123.500bn J/D**
- Claims: **$162.167bn J/D**
- Common residual: **−$38.667bn D**
- Unfloored common value: **−$7.912 per share D**
- Floored value: **$0.000**

The recovery inputs remain judgments, particularly the $70 billion operating-business sale value and $75 billion aggregate AI claim. The October filing confirms a maximum residual-support exposure of approximately $43 billion but does not reconcile it fully with the August structure or purchase commitments. Sources: [Broadcom October 2026 Form 8-K, Item 2.03](https://www.sec.gov/Archives/edgar/data/1730168/000119312526434271/d148323d8k.htm) and [Anthropic Form 424B4, financing lines 4946–5038 and lease assignment lines 14585–14628](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm), retrieved November 24, 2026.

### Information after the valuation date

The retrieval date and valuation date are both November 24, 2026, so no post-valuation interval has elapsed. Broadcom had announced that Q4 and FY2026 results would be released on December 9, 2026; that filing was not available on the valuation date. Source: Broadcom, [“Broadcom Inc. to Announce Fourth Quarter and Fiscal Year 2026 Financial Results”](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announce-fourth-quarter-and-fiscal-year-2026), opening announcement, retrieved November 24, 2026. No later evidence changes an outcome or cash bridge.

## Corrections applied

1. **Operating NWC:** corrected from **$9.612bn D** to **$10.234bn D** by removing $0.622 billion of interest payable from operating liabilities. Estimated Q4 working-capital investment becomes **$2.473bn D**, and opening operating capital becomes **$141.362bn D**. Forecast values are unchanged.

2. **Historical valuation D&A:** corrected from accounting D&A of **$8.764bn D** to a conservative owner-cash-flow amount of **$8.626bn D**. The excluded $0.138 billion is the maximum combined ROU/other difference identifiable from the filings. Forecast values are unchanged because forecast D&A was already built from acquisition-intangible amortization plus depreciation.

No outcome, probability, terminal assumption, sensitivity or per-share value changed.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Filed operating NWC was understated by $0.622bn because interest payable was included as an operating liability; Q3 FY2026 10-Q, balance sheet p. 2 and Note 3 “Other Current Liabilities.” | Confirmed; applied | +$0.000/share |
| R2 | Assumption | Accounting D&A includes a maximum $0.138bn of operating ROU/other amortization that should not be added back to owner cash flow; 2025 10-K pp. 51, 67–68 and 84–85, and Q3 FY2026 10-Q pp. 5 and 19–20. | Partly confirmed; applied to TTM bridge | +$0.000/share |
| R3 | Assumption | O1 and O2 might appear to be high and middle tails of the same AI-demand story, but O1 requires a new cross-customer standard while O2 assumes only existing design-in execution; Google 8-K Item 8.01 and Broadcom/OpenAI multigeneration release. | Rejected | — |
| R4 | Assumption | Returns on new capital above `r` might rest on failed or undersized moats, but every going-concern outcome retains a large semiconductor or software barrier and uses `R` below or equal to sector normalized benchmarks; Broadcom 10-K Item 1 and Damodaran sector ROIC data. | Rejected | — |
| R5 | Assumption | P1 might mechanically extrapolate guidance, but each departure is outcome-specific and disclosed; Broadcom Q3 FY2026 release gives $34.8bn Q4 revenue guidance but no annual customer-program dollars. | Rejected | — |
| R6 | Calculation error | Independent decimal recomputation found no error in owner cash flow, discount timing, terminal reinvestment, terminal value, recovery waterfall, totals or sensitivities. | Rejected | — |
| R7 | Assumption | New information might invalidate an outcome, but no post-valuation interval existed and FY2026 results were scheduled for December 9; Broadcom FY2026 results announcement. | Rejected | — |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $521.735 | $521.735 |
| O2 | $318.530 | $318.530 |
| O3 | $125.045 | $125.045 |
| O4 | $247.077 | $247.077 |
| O5 | $144.385 | $144.385 |
| O6 | $0.000 | $0.000 |
| **Probability-weighted** | **$301.257** | **$301.257** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $631.130 | $444.245 | $495.449 | $558.366 |
| O2 | $380.460 | $274.482 | $299.394 | $346.621 |
| O3 | $147.562 | $109.031 | $116.274 | $114.763 |
| O4 | $296.212 | $212.218 | $230.526 | $228.361 |
| O5 | $174.232 | $123.263 | $131.476 | $124.526 |
| O6 | $0.000 | $0.000 | $0.000 | $0.000 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Open Standard | 0.20 J | $521.735 D |
| O2 | Design-In Harvest | 0.45 J | $318.530 D |
| O3 | Silicon Displacement | 0.15 J | $125.045 D |
| O4 | Software Escape | 0.10 J | $247.077 D |
| O5 | Financing Unwind | 0.07 J | $144.385 D |
| O6 | Restructuring | 0.03 J | $0.000 D |
| **Probability-weighted** | **Fair value** | **1.00 D** | **$301.257 D** |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|
| R1 | O1 | 0.20 -> 0.20 | $521.74 -> $521.74 |
| R1 | O2 | 0.45 -> 0.45 | $318.53 -> $318.53 |
| R1 | O3 | 0.15 -> 0.15 | $125.05 -> $125.05 |
| R1 | O4 | 0.10 -> 0.10 | $247.08 -> $247.08 |
| R1 | O5 | 0.07 -> 0.07 | $144.39 -> $144.39 |
| R2 | O1 | 0.20 -> 0.20 | $521.74 -> $521.74 |
| R2 | O2 | 0.45 -> 0.45 | $318.53 -> $318.53 |
| R2 | O3 | 0.15 -> 0.15 | $125.05 -> $125.05 |
| R2 | O4 | 0.10 -> 0.10 | $247.08 -> $247.08 |
| R2 | O5 | 0.07 -> 0.07 | $144.39 -> $144.39 |