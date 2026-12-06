# QNT refute — Quantinuum Inc.

**Valuation date:** November 24, 2026.  
**Units:** USD millions except per-share amounts. `(S)` = sourced, `(D)` = derived, `(J)` = judgment.

## Findings

Four findings were confirmed and applied. The corrected probability-weighted value is **$4.000873 per diluted economic share, reported as $4.00**, versus the model’s unrounded $4.008009 and reported $4.01.

### R1 — Software captivity does not pass the current-moat test

The model described Nexus workflow captivity as demonstrated in O1 and used it to support `R = 12%` in O3. The evidence establishes portability and activity, not captivity:

- The prospectus says the software stack works across third-party hardware and identifies TKET as open-source. It also warns that open-source distribution lowers technological barriers and can permit competitors to copy or modify software. This supports the possibility of a software business but weakens the claimed switching barrier. ([Quantinuum final prospectus](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), Business p.153 and “Our Software Stack”; Risk Factors pp.80–81, retrieved 2026-11-24.)
- Management reported Nexus adoption by 215 organizations and tenfold growth in job submissions, but disclosed no paying-customer count, renewal rate, net revenue retention, migration cost or standalone software margin. ([Quantinuum Q3 2026 release](https://www.sec.gov/Archives/edgar/data/2110105/000162828026071000/q32026earningspressrelease.htm), “Software,” p.2, retrieved 2026-11-24.)

Accordingly:

- O1 retains `R = 12%`. Its broad-platform cause leaves existing field-exclusive DRS rights and QCCD patents/engineering know-how relevant to a business in which hardware remains approximately 40% of period-10 revenue. Those barriers exist today, span a large enough part of O1 and are independently sufficient to gate the Keysight-based `R`. Nexus captivity is removed from O1’s moat description.
- O3 has **no established moat beyond period 10**, so `R` changes from 12% to `r = 9.33%`. This does not redefine O3: independently successful third-party software remains distinct from O4’s small residual licensing/support business. Its resolution remains separately reported recurring software/security revenue, third-party-hardware usage and retention around 2029–2030.

For O3, period-11 NOPAT remains $27.981m, but `g/R` increases from 33.333% to 42.8725%. Period-11 net investment rises from $9.327m to $11.996m, owner cash flow falls from $14.159m to $11.638m, and terminal value falls from $265.644m to $218.355m. Present value of the terminal falls from $108.869m to $89.489m, reducing O3 from **$5.240058 to $5.168698 per share**. The probability-weighted effect is **negative $0.007136 per share**, or negative $0.01 rounded.

### R2 — The pre-fade sensitivity reverted to the base terminal margin

The model correctly held each outcome’s period-7 operating margin, D&A/revenue, capex/revenue and NWC/revenue ratios through periods 8–10, but its terminal calculation then used the original period-10 margin. That reverses the margin freeze at period 11. The inconsistency is visible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/QNT/QNT-20261124T201948Z-947e/workings/03-model-dcf.ps1:150), where the explicit-period ratio index is frozen, and line 221, where terminal EBIT uses `Margin[9]`.

The corrected sensitivity carries the period-7 margin into period 11:

- O1: 14%, not 22%.
- O2: 2%, not 8%.
- O3: 14%, not 18%.
- O4: negative 5%, not 2%.

Terminal net investment still follows the required `(g/R) × NOPAT` formula; terminal capex, D&A and NWC are therefore not separately forecast. The correction changes only sensitivities, not base-case outcome values or weighted value.

### R3 — O5 omitted a filed receivable

The liquidation’s $83.124m receivable/operating-asset base equals accounts receivable, inventory, current and non-current lease investment, other current assets and other assets—but omits the separately reported **$0.336m due from related parties**. ([Quantinuum 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), Part I, Item 1, Condensed Consolidated Balance Sheets, p.3, retrieved 2026-11-24.)

Applying the same 50% recovery rate increases recovery by $0.168m. Unfloored recovery at failure changes from negative $174.822m to negative $174.654m, and discounted unfloored value changes from negative $0.450530 to negative $0.450097 per share. The common-equity floor remains **$0.00**, so weighted value is unchanged.

### R4 — TTM D&A was copied incorrectly in the model text

TTM D&A is:

`$29.775m FY2025 + $27.868m 9M 2026 − $22.442m 9M 2025 = $35.201m (D)`

—not $35.425m as stated once in the model’s D&A-assumption discussion. The inputs come from the audited FY2025 cash-flow statement and the 2026 interim cash-flow statement. ([Quantinuum final prospectus](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), Consolidated Statements of Cash Flows, F-9; [Quantinuum 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), cash-flow statement p.6; both retrieved 2026-11-24.)

The forecast D&A ratios were direct scenario judgments rather than formulas based on the misstated amount, so no valuation changes.

## Corrections and independent checks

### Trailing baseline and owner cash flow

The baseline independently reproduces the research figures:

| Line | Recomputed TTM |
|---|---:|
| Revenue | $29.308 |
| Operating income | $(830.446) |
| Net income | $(904.083) |
| D&A | $35.201 |
| Capex | $68.761 |
| Working-capital investment | $28.378 |
| SBC included in earnings | $484.699 |
| Other reinvestment | $69.952 |
| Cash from operations | $(293.326) |

Reported owner cash flow before borrowing is:

`-$904.083 + $35.201 − $68.761 − $28.378 − $69.952 = -$1,035.973m (D)`

Normalizing only the extinguished $104.815m warrant-remeasurement loss gives **negative $931.158m (D)**. SBC remains an expense and is not added back. No further adjustment was made for public-company costs, litigation recovery or the service-provider settlement because the evidence does not reliably separate their recurring and period-specific components.

### Discount rate, timing and financing

The discount rate remains correct:

- 4.92% nominal 10-year Treasury par yield on November 23, 2026. ([U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 23 row, “10 Yr” column, retrieved 2026-11-24.)
- 4.41% November 1, 2026 implied U.S. ERP, trailing 12 months with adjusted payout. ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), line headed “Implied ERP on November 1, 2026,” retrieved 2026-11-24.)

Thus `r = 0.0492 + 0.0441 = 0.0933`.

The period-1 bridge is also correct: 37/92 of implied Q4 2026 revenue plus 328/365 of each outcome’s FY2027 judgment. The $32.5m guidance midpoint less $22.285m of nine-month revenue produces a $10.215m implied fourth quarter and a $4.108m post-valuation stub. No FY2027 company guidance was disclosed, so the rest remains explicitly judgmental.

The following calculations were reproduced without correction:

- Estimated valuation-date cash use: $59.355m.
- Excess assets: $1,776.759m.
- Invested capital: $1,147.648m.
- Financing debt: $63.926m.
- `L = 5.570175%`.
- Diluted economic shares: 271.590237m.
- Probabilities: 1.00 exactly.

Actual November 24 cash remains unavailable; the 55-day average-burn bridge and $100m minimum cash are judgments rather than reported balances.

### Independent outcome recomputation

The explicit forecasts, owner cash flows, discount factors and operating balance sheets were rebuilt from the stated drivers. The original formulas reproduce all four modeled going-concern values before applying R1. Every annual balance sheet and owner-capital roll closes with a maximum error below $0.000001m.

| ID | P1 revenue | P1 owner CF | PV P1–P10 | P11 NOPAT | `g/R` | P11 net investment | P11 owner CF | PV terminal | Equity value | Corrected/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $58.026 | $(414.550) | $(902.507) | $178.395 | 33.333% | $59.465 | $115.114 | $885.132 | $1,759.385 | $6.478 |
| O2 | $44.547 | $(358.933) | $(879.208) | $10.828 | 42.872% | $4.642 | $0.828 | $6.368 | $903.919 | $3.328 |
| O3 | $40.053 | $(251.654) | $(462.480) | $27.981 | 42.872% | $11.996 | $11.638 | $89.489 | $1,403.768 | $5.169 |
| O4 | $32.864 | $(192.712) | $(345.852) | $0.491 | 42.872% | $0.210 | $(5.338) | $(41.044) | $1,389.863 | $5.117 |

The ten-period discount factors were built by repeated decimal division. Terminal net investment was independently checked against `(g/R) × NOPAT` in every outcome.

### Margin and return benchmarks

The period-10 margins remain defensible as labeled judgments:

- O1’s 22% equals IBM Infrastructure’s 2025 segment profit margin.
- O2’s 8% is below IBM Consulting’s 11.7% and Keysight’s 16.3% GAAP operating margin.
- O3’s 18% lies near Keysight and below IBM Software’s 33.1%.
- O4’s 2% remains an unsupported-by-peer but clearly labeled subscale-remnant judgment.

([IBM 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/51143/000005114326000010/ibm-20251231_d2.htm), Item 7 segment results, pp.17–23; [Keysight 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1601046/000114036126002385/ny20058135x4_ars.pdf), Item 7 pp.36–39 and balance sheet p.59; retrieved 2026-11-24.)

Keysight’s derived 2025 ROIC remains 12.04%:

`$876m × (1 − 20%) / average[($5,881m + $2,534m − $1,873m), ($5,105m + $1,790m − $1,796m)] = 12.04%`

This supports the magnitude of O1’s 12% `R`; it does not establish customer captivity in O3.

### Outcome and probability challenge

The outcome set remains mutually exclusive at the cause level:

- O1 requires broad economically useful platform adoption.
- O2 requires narrow procurement-led sovereign and scientific survival.
- O3 requires an independently successful software/security pivot after hardware loses.
- O4 requires architectural displacement with only a rationalized remnant.
- O5 requires loss of a financeable operating path.

O3 and O4 are not merely different numerical tails: independent software adoption is a separate causal path from residual licensing/support. O5 separately covers default/liquidation. Acquisition, recession, capital-market closure and a quantum-industry contraction remain conditions within outcomes rather than additional operating outcomes.

Each probability has both supporting and contrary evidence, and no post-valuation evidence contradicts their rationales. As of retrieval on November 24, the SEC entity page still listed the November 10 Form 10-Q as the latest company filing excluding insider transactions, while Quantinuum’s investor-relations page listed the November 10 RIKEN announcement as its latest release. ([SEC company page](https://www.sec.gov/edgar/browse/?CIK=0002110105&owner=exclude); [Quantinuum press releases](https://ir.quantinuum.com/news-events/press-releases), retrieved 2026-11-24.) Probabilities therefore remain unchanged.

The independent calculation record is [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/QNT/QNT-20261124T201948Z-947e/workings/04-refute-recompute.ps1:1).

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | The model treated software-workflow captivity as demonstrated in O1 and durable in O3, but the prospectus describes portable/open-source tooling and the Q3 release supplies activity without paid retention or switching-cost evidence. | Confirmed, applied | **-$0.0071/share**, rounded **-$0.01** |
| R2 | Calculation error | The explicit pre-fade sensitivity froze period-7 ratios but terminal EBIT reverted to the base period-10 margin in the model script. | Confirmed, applied | $0.0000/share; sensitivities only |
| R3 | Calculation error | O5’s operating-asset base omitted the $0.336m due-from-related-parties receivable reported on the September 30 balance sheet. | Confirmed, applied | $0.0000/share after equity floor |
| R4 | Calculation error | TTM D&A is $35.201m, not the $35.425m copied into one model assumption sentence, based on the FY2025 and 2026 interim cash-flow statements. | Confirmed, applied | $0.0000/share |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Platform leader | $6.48 | $6.48 |
| O2 Sovereign specialist | $3.33 | $3.33 |
| O3 Software survivor | $5.24 | **$5.17** |
| O4 Modality displaced | $5.12 | $5.12 |
| O5 Capital failure | $0.00 | $0.00 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $7.64 | $5.71 | $6.40 | **$4.93** |
| O2 | $3.29 | $3.37 | $3.33 | **$3.13** |
| O3 | **$5.25** | **$5.11** | **$5.15** | **$5.04** |
| O4 | $5.08 | $5.15 | $5.11 | **$5.07** |
| O5 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform leader | 0.20 | $6.48 |
| O2 | Sovereign specialist | 0.35 | $3.33 |
| O3 | Software survivor | 0.10 | **$5.17** |
| O4 | Modality displaced | 0.20 | $5.12 |
| O5 | Capital failure | 0.15 | $0.00 |

**Corrected probability-weighted value: $4.00 per diluted economic share.**

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O3 base | 0.10 → 0.10 | $5.24 → **$5.17** |
| R1 | O3, `r − 100 bp` | 0.10 → 0.10 | $5.39 → **$5.25** |
| R1 | O3, `r + 100 bp` | 0.10 → 0.10 | $5.14 → **$5.11** |
| R1 | O3, no borrowing | 0.10 → 0.10 | $5.23 → **$5.15** |
| R1 | O3, pre-fade sensitivity before R2 | 0.10 → 0.10 | $5.21 → **$5.14** |
| R2 | O1, pre-fade sensitivity | 0.20 → 0.20 | $6.19 → **$4.93** |
| R2 | O2, pre-fade sensitivity | 0.35 → 0.35 | $3.29 → **$3.13** |
| R2 | O3, pre-fade sensitivity after R1 | 0.10 → 0.10 | $5.14 → **$5.04** |
| R2 | O4, pre-fade sensitivity | 0.20 → 0.20 | $5.11 → **$5.07** |
| R3 | O5 unfloored recovery | 0.15 → 0.15 | -$0.45 → -$0.45; floored $0.00 → $0.00 |