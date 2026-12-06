# Refutation

The corrected probability-weighted fair value is **$148.70 per share**, versus the model’s $148.35. Four calculation corrections increase the unrounded weighted value from **$148.3526 to $148.7012**, a net **+$0.3486 per share**. The outcomes, probabilities, moats, forecast paths, and terminal margins withstand refutation and remain unchanged.

`S` denotes sourced, `D` derived, and `J` judgment. Monetary amounts are USD millions unless stated otherwise. The independent decimal recomputation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/VRT/VRT-20261124T202027Z-4589/workings/04-refute-recompute.ps1).

## Findings and evidence

### Baseline and arithmetic

The repeated-multiplication check gives `100 / 1.10 / 1.10 = 82.64462810`. The trailing baseline was independently reconstructed as FY2025 plus nine months 2026 less nine months 2025:

| Line | Independent calculation | Result |
|---|---:|---:|
| Revenue | 10,229.9 + 10,236.6 − 7,349.9 | **13,116.6 D** |
| Operating income | 1,829.7 + 2,061.8 − 1,249.8 | **2,641.7 D** |
| Net income | 1,332.8 + 1,652.4 − 887.2 | **2,098.0 D** |
| D&A | 308.6 + 331.4 − 220.3 | **419.7 D** |
| Capex | 220.0 + 425.0 − 126.7 | **518.3 D** |
| Working-capital investment | −(339.3 + 540.5 − (−166.7)) | **−1,046.5 D** |
| SBC | 45.9 + 50.5 − 38.7 | **57.7 D** |

The inputs agree with Vertiv’s FY2025 statements and nine-month 2026 statements. [Vertiv Holdings Co., 2025 Form 10-K, statements of earnings and cash flows, pp. 60 and 63](https://www.sec.gov/Archives/edgar/data/1674101/000167410126000008/vrt-20251231.htm), retrieved 2026-11-24; [Vertiv Holdings Co., Q3 2026 Form 10-Q, statements of earnings and cash flows, pp. 2 and 5](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), retrieved 2026-11-24.

Before applying corrections, the independent model produced **$214.5844, $110.7687, $94.3889, and $48.8970** for O1–O4, respectively. Each rounds to the model-stage value. Thus the original owner-cash-flow, discounting, and terminal schedules are reproducible; the errors below concern inputs or timing rather than unexplained model drift.

### R1 — Period-1 revenue timing

The model used:

`FY2026 revenue × 37/365 + FY2027 revenue × 328/365`

for the year beginning 2026-11-24. That treats the final 37 days of FY2026 at the full-year daily average. The available fourth-quarter guidance is the relevant rate for those 37 days. Vertiv guided to approximately **$4,413 million for Q4** and **$14,650 million for FY2026**. [Vertiv Holdings Co., “Vertiv Reports Strong Third Quarter 2026,” fourth-quarter and full-year guidance, lines 15–23 and guidance table pp. 1–2](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067707/q32026exhibit991vrt10282026.htm), retrieved 2026-11-24.

The corrected formula is:

`Q4 midpoint residual of $4,413.4 × 37/92 + FY2027 revenue × 328/365`

with Q4 allocated among regions using Q3 segment mix because no segment-level Q4 guidance exists. This adds **$289.9 million** to P1 revenue in every outcome:

| ID | P1 revenue before | P1 revenue corrected | Owner cash flow before | Owner cash flow corrected |
|---|---:|---:|---:|---:|
| O1 | 17,962.8 | **18,252.6** | 2,603.6 | **2,648.2** |
| O2 | 17,079.1 | **17,369.0** | 2,312.0 | **2,354.0** |
| O3 | 13,741.1 | **14,031.0** | 1,041.9 | **1,067.3** |
| O4 | 13,239.8 | **13,529.7** | 558.9 | **574.7** |

Weighted effect: **+$0.0970 per share**.

### R2 — Omitted non-marketable investment

Vertiv reported **$33.1 million** carrying value of non-marketable equity securities: $15.0 million initial cost plus an $18.1 million upward adjustment. The adjustment was recognized as non-operating income, and the forecast excludes that income. The investment should therefore be included with excess investments rather than omitted. The Level 3 carrying amount is used as a judgment proxy for value; no independent market price exists. [Vertiv Holdings Co., Q3 2026 Form 10-Q, Note 9 “Nonrecurring fair value measurements of non-marketable securities,” pp. 19–20, lines 832–843](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), retrieved 2026-11-24.

Weighted effect: **+$0.0834 per share**.

### R3 — Declared dividend liability

On November 13, Vertiv declared a **$0.10 quarterly dividend**, payable December 17 to shareholders of record at the close of the November 24 valuation date. It is a committed claim against the cash included in excess assets. [Vertiv Holdings Co., Form 8-K dated November 13, 2026, Item 7.01, lines 52–54](https://www.sec.gov/Archives/edgar/data/1674101/000162828026073564/vrt-20261113.htm), retrieved 2026-11-24.

Using the latest disclosed **385.060421 million basic shares outstanding** gives a **$38.506 million D/J** liability. The exact record-date share count is not yet disclosed, but potential dilution is not entitled to the dividend until shares are issued. [Vertiv Holdings Co., Q3 2026 Form 10-Q, cover p. 1](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), retrieved 2026-11-24.

Weighted effect: **−$0.0971 per share**.

Consequently, corrected excess assets are:

`$1,543.000 + $33.100 − $38.506 = $1,537.594 million D/J`.

The $1,543.0 million starting amount already subtracts the disclosed $1.45 billion post-quarter UIG payment, minimum operating cash, and existing contingent consideration. Vertiv confirmed the UIG cash payment and stated that its acquisition accounting remained incomplete. [Vertiv Holdings Co., Q3 2026 Form 10-Q, Note 3 subsequent event, lines 493–499](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm), retrieved 2026-11-24.

### R4 — Valuation-date Treasury yield

The model used the November 23 10-year par yield of 4.92%. Treasury’s table now contains the November 24 valuation-date row, whose 10-year yield is **4.91%**. [U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates,” table header and 11/24/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), retrieved 2026-11-24.

Damodaran’s newest monthly trailing-12-month adjusted-payout ERP remains **4.41% as of November 1, 2026**. [Aswath Damodaran, NYU Stern, “Equity Risk Premiums,” November 2026 update line](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved 2026-11-24.

Therefore:

`r = 0.0491 + 0.0441 = 0.0932`, or **9.3200% D**, not 9.3300%.

For O2 and O4, where no period-10 moat survives, `R` also changes to 9.32% under the model policy. Weighted effect: **+$0.2652 per share**.

### Outcomes and probabilities

No outcome or probability correction is supported.

- O1 and O2 are not merely optimistic and pessimistic versions of the same cause. They are the required separate cases for whether customer captivity, integration know-how, and service scale continue to protect broad equipment economics.
- O3 has a distinct timing cause: customer projects and backlog delivery are deferred while the underlying moat survives. Vertiv explicitly says orders can be cancelled or rescheduled and that backlog is not necessarily indicative of future sales. [Vertiv Holdings Co., 2025 Form 10-K, Item 1 backlog and Item 1A, lines 265–266 and 509–536](https://www.sec.gov/Archives/edgar/data/1674101/000167410126000008/vrt-20251231.htm), retrieved 2026-11-24.
- O4 requires a company-specific quality, delivery, fixed-price, or integration failure that breaks reliability-based captivity. The filing identifies penalties, delivery commitments, and fixed-price risks but reports no material current failure. [Vertiv Holdings Co., 2025 Form 10-K, Item 1A, lines 533–560](https://www.sec.gov/Archives/edgar/data/1674101/000167410126000008/vrt-20251231.htm), retrieved 2026-11-24.
- O5 is properly separate because it is creditor-controlled distress rather than a more severe going-concern forecast.

The probabilities total exactly **1.00**. Current order growth and Q3 execution support O1/O2, while cancellable backlog, customer advances, competitive capacity, and contract risks provide explicit contrary evidence for O3–O5. No rationale is absent or internally contradictory, so probabilities remain **0.45/0.30/0.15/0.09/0.01**.

### Moats and terminal return

The moat classifications remain defensible, but conditional rather than absolute. Vertiv reports customer involvement from planning through service, relationships spanning decades, approximately 5,000 field-service engineers, and more than 300 service centers. It also identifies reliability, price, service, and relationships as the bases of competition and names several large global rivals. [Vertiv Holdings Co., 2025 Form 10-K, Item 1 “Customers,” “Competition,” and “Customer Service and Support,” lines 327–365](https://www.sec.gov/Archives/edgar/data/1674101/000167410126000008/vrt-20251231.htm), retrieved 2026-11-24.

Accordingly:

- O1 and O3 may use a return on new capital above `r` because their causal definitions require the whole-company customer/service/know-how barriers to survive.
- O2 and O4 correctly use `R=r`; a physically extant service network alone is not large enough to protect broad terminal equipment economics when customer captivity or reliability has failed.
- UIG, NVIDIA participation, market growth, spending, and product quality are not independently counted as moats.

The **15.70% R** benchmark for O1/O3 is Damodaran’s January 2026 normalized ten-year ROIC for U.S. electrical equipment. [Damodaran, “Return on Capital by Sector (US),” Electrical Equipment row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html), retrieved 2026-11-24. Damodaran defines ROIC as the return on existing assets or projects, so it is an imperfect proxy for marginal return. [Damodaran, “Financial Ratios and Measures,” Return on Capital definition](https://pages.stern.nyu.edu/adamodar/New_Home_Page/definitions.html), retrieved 2026-11-24. That limitation does not prove the model’s explicitly benchmarked new-capital assumption wrong, particularly because the prompt permits a peer or benchmark rather than requiring directly observed marginal project returns.

### Margins, reinvestment, and terminal identities

The terminal margins are not contradicted by current company or peer economics. Vertiv’s Q4 midpoint implies a **24.33% GAAP operating margin D** from $1,073.6 million operating profit and approximately $4,413 million sales. [Vertiv Q3 2026 release, GAAP Q4 reconciliation, lines 577–585](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067707/q32026exhibit991vrt10282026.htm), retrieved 2026-11-24. Eaton reported 29.8% Electrical Americas and 25.3% overall segment margins, while nVent reported an 18.6% GAAP operating margin and 22.1% adjusted margin. [Eaton, “Third Quarter 2026 Results,” business-segment results](https://www.eaton.com/us/en-us/company/news-insights/news-releases/2026/eaton-reports-record-third-quarter-2026-results.html), retrieved 2026-11-24; [nVent, Q3 2026 earnings release, pp. 1–2](https://www.sec.gov/Archives/edgar/data/1720635/000162828026068391/q32026nvtpressrelease.htm), retrieved 2026-11-24.

Thus O1’s 23.5%, O2’s 18%, O3’s 20%, and O4’s 16% period-10 margins remain supported as judgments. The moat test gates `R`, not these margins.

Each terminal investment was independently calculated from period-11 NOPAT:

| ID | P11 NOPAT | R | `g/R` share of NOPAT | P11 net investment |
|---|---:|---:|---:|---:|
| O1 | 8,352.8 | 15.70% | 25.4777% | **2,128.1** |
| O2 | 4,508.7 | 9.32% | 42.9185% | **1,935.0** |
| O3 | 3,576.1 | 15.70% | 25.4777% | **911.1** |
| O4 | 2,071.6 | 9.32% | 42.9185% | **889.1** |

These equal `(g/R) × P11 NOPAT`; none uses historical balance-sheet ROIC in the formula.

Every annual balance sheet balances to zero, all segment revenue totals add to consolidated revenue, and every owner-cash-flow row satisfies:

`NI + D&A − capex − WC investment − other reinvestment + net borrowing`.

SBC remains an expense and is never added back. Interest is charged on opening debt; shares remain fixed at 392.682064 million as required. No going-concern outcome requires debt to fall below zero or an unmodeled owner contribution.

The held-ratio sensitivities confirm rather than refute the fades. In O3 and O4, holding the P3 failure-state ratios permanently produces lower values than the modeled recovery; that is the intended distinction between temporary and persistent impairment.

### Distress and remaining limitations

O5 was independently rebuilt:

- Original recovery assets: **$9,205.2**
- Original claims: **$11,963.8**
- Original unfloored common recovery: **−$2,758.6**
- Corrected recovery assets including the non-marketable investment: **$9,238.3**
- Corrected claims including the dividend: **$12,002.3**
- Corrected unfloored common recovery: **−$2,764.0**
- Floored common value: **$0.00 per share**

The principal remaining limitations do not support another correction:

- The $450 million minimum operating-cash balance is a judgment, not a disclosed requirement.
- Q4 operating cash generation since September 30 is unavailable and is not forecast as an excess asset.
- The purchase consideration for King Environmental was not disclosed, so neither its cash cost nor acquired assets can be inserted reliably.
- The exact November 24 dividend share count and current fully diluted point-in-time share count are unavailable.
- The UIG earnout remains scenario-dependent and is modeled through reinvestment rather than deducted at its maximum contractual amount.
- The Level 3 non-marketable investment may ultimately realize above or below its $33.1 million carrying amount.

## Corrections

The corrected constants are:

- Valuation date: **2026-11-24 S**
- `r`: **9.3200% D** = 4.91% Treasury + 4.41% ERP
- Diluted shares: **392.682064 million S/J**
- Excess assets: **$1,537.594 million D/J**
- `L`: **34.94300714% D**
- Long-term growth: **4.00% J**
- Probabilities: unchanged
- Forecast paths and period-10 margins: unchanged

The staged weighted-value reconciliation is:

| Stage | Weighted value |
|---|---:|
| Model, unrounded | $148.3526 |
| Correct P1 bridge | $148.4496 |
| Add non-marketable investment | $148.5331 |
| Subtract declared dividend | $148.4360 |
| Use valuation-date 9.32% discount rate | **$148.7012** |

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | P1 used the FY2026 average for the remaining 37 days instead of Vertiv’s Q4 guidance run rate; Vertiv Q3 2026 release, fourth-quarter/full-year guidance, retrieved 2026-11-24. | Confirmed; applied | **+$0.0970/share** |
| R2 | Calculation error | Excess assets omitted $33.1m of non-marketable equity investments; Vertiv Q3 2026 10-Q, Note 9 pp. 19–20, retrieved 2026-11-24. | Confirmed; applied | **+$0.0834/share** |
| R3 | Calculation error | Excess assets did not recognize the declared $0.10 dividend; Vertiv November 13, 2026 Form 8-K Item 7.01 and Q3 10-Q cover, retrieved 2026-11-24. | Confirmed; applied using latest basic shares | **−$0.0971/share** |
| R4 | Calculation error | Treasury’s valuation-date row reports a 4.91% 10-year yield rather than the prior day’s 4.92%; Treasury daily par-yield table, 11/24/2026 row, retrieved 2026-11-24. | Confirmed; applied | **+$0.2652/share** |
| R5 | Assumption | The outcomes might overlap or omit a supported alternative, but the 10-K separately supports competitive, backlog-timing, execution, and distress mechanisms. | Rejected | $0.0000 |
| R6 | Assumption | The O1/O3 moat and 15.70% R might be invalid; service scale and customer relationships exist, and 15.70% is a confirmed sector benchmark, though only a proxy for marginal return. | Rejected | $0.0000 |
| R7 | Assumption | Period-10 margins and fades might exceed sustainable benchmarks; current Vertiv GAAP guidance and Eaton/nVent margins encompass the modeled range. | Rejected | $0.0000 |
| R8 | Calculation error | Residual errors might remain in the TTM baseline, owner cash flow, discounting, terminal reinvestment, totals, balance sheets, or O5 waterfall; independent recomputation reproduced the model and all identities passed. | Rejected | $0.0000 |
| R9 | Assumption | Unknown Q4 cash generation, King consideration, minimum cash, or point-in-time dilution might prove excess assets wrong; available primary evidence does not establish a signed net correction. | Rejected; retained as limitation | $0.0000 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Integrated standard | $214.58 | **$215.08** |
| O2 — Competitive diffusion | $110.77 | **$111.01** |
| O3 — Order digestion | $94.39 | **$94.64** |
| O4 — Execution breach | $48.90 | **$49.03** |
| O5 — Financial distress | $0.00 | **$0.00** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $265.54 | $180.56 | $198.87 | $217.69 |
| O2 | $130.13 | $96.91 | $96.29 | $123.24 |
| O3 | $115.96 | $80.03 | $87.89 | $82.28 |
| O4 | $57.57 | $42.74 | $42.69 | $28.71 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated standard | 0.45 | **$215.08** |
| O2 | Competitive diffusion | 0.30 | **$111.01** |
| O3 | Order digestion | 0.15 | **$94.64** |
| O4 | Execution breach | 0.09 | **$49.03** |
| O5 | Financial distress | 0.01 | **$0.00** |
|  | **Probability-weighted fair value** | **1.00** | **$148.70** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.45 → 0.45 | $214.58 → $214.69 |
| R1 | O2 | 0.30 → 0.30 | $110.77 → $110.87 |
| R1 | O3 | 0.15 → 0.15 | $94.39 → $94.48 |
| R1 | O4 | 0.09 → 0.09 | $48.90 → $48.97 |
| R2 | O1 | 0.45 → 0.45 | $214.69 → $214.77 |
| R2 | O2 | 0.30 → 0.30 | $110.87 → $110.95 |
| R2 | O3 | 0.15 → 0.15 | $94.48 → $94.56 |
| R2 | O4 | 0.09 → 0.09 | $48.97 → $49.06 |
| R3 | O1 | 0.45 → 0.45 | $214.77 → $214.68 |
| R3 | O2 | 0.30 → 0.30 | $110.95 → $110.85 |
| R3 | O3 | 0.15 → 0.15 | $94.56 → $94.47 |
| R3 | O4 | 0.09 → 0.09 | $49.06 → $48.96 |
| R4 | O1 | 0.45 → 0.45 | $214.68 → $215.08 |
| R4 | O2 | 0.30 → 0.30 | $110.85 → $111.01 |
| R4 | O3 | 0.15 → 0.15 | $94.47 → $94.64 |
| R4 | O4 | 0.09 → 0.09 | $48.96 → $49.03 |