# Moderna refutation

The prior $33.00 probability-weighted value was wrong. Correcting three applied issues reduces it to **$28.21 per share**:

- Wrong ERP month and hurdle rate: **−$0.99**
- Terminal reinvestment introduced after P10 instead of faded into P7–P10: **−$0.83**
- Convertible debt extinguished without paying principal while also counting conversion shares: **−$2.97**

The independent same-assumption recomputation matched every original outcome value before correction, so these differences are attributable to identified inputs and assumptions rather than arithmetic drift.

## Findings

### R1 — The model used the previous month’s ERP

The Treasury input was correct: the November 9, 2026 nominal ten-year par yield was 4.88%. Damodaran, however, reported a November 1 implied ERP of **4.41%** and labeled 4.20% as the previous month. The required rate was therefore:

`r = 0.0488 + 0.0441 = 0.0929`, not 0.0908.

These are sourced facts; the sum is derived. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” 11/09/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran Online, ERP section, November 1, 2026 observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Sequential per-share effects: O1 −$2.37; O2 −$0.53; O3 −$0.80; O4 −$0.33; O5 +$0.03; O6 +$0.01; weighted −$0.99. O5 and O6 increase because much of their value consists of current excess assets less future negative cash flows, whose present value falls when the rate rises.

### R2 — Capex did not fade to terminal reinvestment inside the forecast

The original model’s P10-to-terminal capex jumps were:

- O1: $0.680bn to $1.430bn
- O2: $0.380bn to $0.546bn
- O3: $0.460bn to $0.724bn
- O4: $0.280bn to $0.369bn
- O5: $0.080bn to approximately $0.118bn

That contradicts the requirement to fade capex within P1–P10. I corrected it by linearly fading P7–P10 capex from the P6 amount to the P10 reinvestment required by `NOPAT × g / 9.29%`, with the same working-capital ratios and no invented “other reinvestment.”

| Outcome | Corrected capex P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|
| O1 | 0.723 | 0.945 | 1.168 | 1.390 |
| O2 | 0.389 | 0.438 | 0.488 | 0.537 |
| O3 | 0.477 | 0.555 | 0.632 | 0.710 |
| O4 | 0.270 | 0.300 | 0.330 | 0.360 |
| O5 | 0.090 | 0.100 | 0.110 | 0.120 |

This is a correction judgment rather than a sourced forecast. Sequential effects: O1 −$1.97; O2 −$0.45; O3 −$0.68; O4 −$0.23; O5 −$0.10; O6 $0.00; weighted −$0.83.

A consequential result is that the corrected P10 zero-borrowing owner-cash margins are 12.1%, 7.5%, 9.9%, 7.0% and −0.2% for O1–O5. O1–O3 are below their weigh-stage ranges of 18%–25%, 8%–15% and 10%–18%. The commercial mechanisms and partition remain intact, but the previous outcome economics could not simultaneously support those cash margins, a P10 capex fade and terminal RONIC no greater than the hurdle rate. I retained the outcomes and probabilities and corrected their representative values.

### R3 — The convertible was treated inconsistently

The model assumed:

- 14 million initial conversion shares in the denominator;
- removal of the $2.958bn carrying amount in P6;
- no corresponding principal repayment; and
- no benefit from the $329 million capped calls.

The filing instead says:

- conversion was not permitted as of September 30, 2026;
- the initial conversion price is $210.58;
- the notes may be settled in cash, shares or both only upon conversion;
- capped calls are intended to reduce conversion dilution; and
- absent earlier conversion, redemption or repurchase, **$3.000bn principal is payable in cash in March 2032**.

These are sourced facts. [Moderna Q3 2026 Form 10-Q, Note 11, pp. 25–27, and Risk Factors, pp. 44–46](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

For the representative paths I therefore:

- use 428.620975 million shares: 404.620975 million cover-page shares plus 24 million Q3 incremental equity awards;
- exclude the conditional 14 million convertible shares;
- include the $3.000bn principal payment in P6 net borrowing; and
- remove the note liability after payment.

Cash settlement is a judgment; the payment obligation absent conversion is sourced. The current excess assets remain added once, so the future principal payment must also enter once. Sequential effects: O1 −$2.06; O2 −$3.36; O3 −$3.31; O4 −$3.59; O5 −$3.92; O6 less than +$0.01; weighted −$2.97.

### R4 — Rate sensitivities changed terminal economics

The original ±100bp sensitivities recalculated terminal reinvestment using the sensitivity rate. That changed both discounting and operating economics. A rate sensitivity should hold terminal RONIC and reinvestment at the corrected base assumption and vary only the discount rate.

The corrected weighted sensitivities are:

| Rate | Correct value | Value using flawed sensitivity formula | Correction |
|---|---:|---:|---:|
| 8.29% | $33.56 | $33.18 | +$0.39 |
| 10.29% | $24.44 | $24.63 | −$0.20 |

This has no effect on the base $28.21 value.

### R5 — The opening NOL is stale, but cannot be corrected reliably

The model uses the $4.1bn federal NOL disclosed at December 31, 2025. The nine-month 2026 filing reports a $1.930bn consolidated pretax loss and continued global valuation allowance, but does not provide the federal taxable-income bridge, permanent differences or updated federal NOL. [2025 Form 10-K, Note 14, pp. 137–139](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm); [Q3 2026 Form 10-Q, Note 14, pp. 30–31](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

The opening NOL may therefore be understated, which would be an upward valuation correction, but its amount cannot be derived from the disclosed consolidated loss. The finding remains unresolved and unapplied.

### R6 — The prior moat durability statement was partly wrong

The research correctly reported projected U.S. patent protection for approved COVID and RSV products through approximately 2041, but then classified every moat as non-structural beyond P10. P10 ends November 9, 2036; under the policy’s definition, issued U.S. patents operating through 2041 are **structural**, though still subject to invalidation, design-around and legal challenge. European protection projected to 2036 remains time-boxed. [Moderna 2025 Form 10-K, “Intellectual Property,” pp. 27–30](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm).

Corrected classification:

| Item | Bucket | Benefit | Barrier | End condition | Durability |
|---|---|---|---|---|---|
| Issued U.S. patents covering approved COVID and RSV products | Protected IP | Potentially preserved price and product demand | Issued product and platform claims | Projected 2041 expiry, invalidation or design-around | **Structural** |
| Corresponding European patents | Protected IP | Same | Granted European claims | Projected 2036 expiry, revocation or design-around | **Time-boxed** |

No value is added: the model assumes terminal RONIC equal to `r`, and the filings do not disclose patent-level profit, geographic contribution or the magnitude of protected excess returns. The applied classification correction therefore has a $0.00 modeled effect, with unquantifiable possible upside.

## Recomputed foundations

Constants — `r = 4.88% + 4.41% = 9.29%`; valuation date November 9, 2026; diluted shares 428.620975 million; excess assets $5.976bn; `L = $3.549bn debt / $4.410bn invested capital = 80.476190476%`; schedules are USD billions except shares and per-share amounts.

### TTM baseline

| Line | FY2025 | 9M 2026 | 9M 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 1,944 F | 1,847 F | 1,266 F | **2,525 D** |
| Net income attributable to common | (2,822) F | (1,963) F | (1,996) F | **(2,789) D** |
| D&A | 215 F | 190 F | 148 F | **257 D** |
| Capex | 192 F | 146 F | 153 F | **185 D** |
| Working-capital investment | (233) F | 1,279 F | 1,326 F | **(280) D** |

`F` means sourced fact; `D` means derived. Sources are the [2025 Form 10-K, statements of operations and cash flows, pp. 102–108](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm) and [Q3 2026 Form 10-Q, statements of operations and cash flows, pp. 6–11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

Mechanical TTM owner cash remains:

`−2,789 + 257 − 185 − (−280) + 3,600 = $1,163 million`.

It is not normalized owner cash: the result is dominated by $3.6bn of borrowing and contains settlement and manufacturing one-offs.

### Period 1 check

The guidance range re-derives as `$1.944bn × 1.15–1.25 = $2.236–$2.430bn`, midpoint $2.333bn. Implied Q4 revenue is `$2.333bn − $1.847bn = $0.486bn`; 52 of the quarter’s 92 days contribute `$0.275bn` to P1. [Moderna Q3 2026 earnings release, “2026 Financial Framework,” pp. 1–2](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm).

The Q3 comparison also rechecks:

- Revenue: `$1.313bn × 4 = $5.252bn`
- Capex: `($146m nine-month − $99m six-month) × 4 = $188m`
- D&A: `($190m − $122m) × 4 = $272m`
- Normalized margin: `($162m − $62m investment interest − $33m favorable R&D revision) / $1.313bn = 5.1%`

The six P1 forecasts remain supportable as cross-period constructions, not annualized Q3 forecasts:

| Outcome | Revenue | Net margin | Capex | D&A | Result |
|---|---:|---:|---:|---:|---|
| O1 | 3.250 | (43.7%) | 0.250 | 0.250 | No error |
| O2 | 3.100 | (46.5%) | 0.220 | 0.250 | No error |
| O3 | 2.950 | (56.2%) | 0.220 | 0.250 | No error |
| O4 | 3.000 | (49.3%) | 0.200 | 0.250 | No error |
| O5 | 2.680 | (62.5%) | 0.120 | 0.240 | No error |
| O6 | 2.650 | (77.1%) | 0.150 | 0.250 | No error |

The $5.976bn excess-asset balance remains a September 30 estimate. The unreported October 1–November 9 cash movement cannot be established, so no change is applied.

## Corrected outcome calculations

### Owner cash by period

The bridge in every period is:

`net income + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

P6 includes the $3.000bn convertible principal payment.

| Outcome | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | (1.454) | (0.819) | (0.069) | 0.355 | 0.944 | (1.319) | 2.308 | 2.522 | 2.368 | 2.550 |
| O2 | (1.456) | (0.797) | (0.116) | 0.299 | 0.576 | (2.296) | 0.764 | 0.727 | 0.700 | 0.677 |
| O3 | (1.682) | (1.295) | (0.867) | (0.395) | 0.067 | (2.483) | 0.932 | 1.123 | 1.155 | 1.078 |
| O4 | (1.469) | (0.921) | (0.478) | (0.078) | 0.173 | (2.721) | 0.364 | 0.408 | 0.437 | 0.449 |
| O5 | (1.633) | (1.146) | (0.743) | (0.420) | (0.198) | (3.101) | 0.001 | 0.020 | 0.013 | (0.004) |
| O6 | (2.035) | (1.949) | (1.771) | (1.597) | — | — | — | — | — | — |

### P10 owner-cash bridge

| Outcome | Net income | D&A | Capex | ΔWC | Other | Net borrowing | Owner cash | Margin without borrowing |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2.745 | 0.420 | (1.390) | (0.026) | — | 0.802 | **2.550** | 12.1% |
| O2 | 0.724 | 0.300 | (0.537) | (0.005) | — | 0.194 | **0.677** | 7.5% |
| O3 | 1.150 | 0.350 | (0.710) | (0.010) | — | 0.297 | **1.078** | 9.9% |
| O4 | 0.479 | 0.210 | (0.360) | (0.004) | — | 0.124 | **0.449** | 7.0% |
| O5 | (0.005) | 0.120 | (0.120) | 0.001 | — | — | **(0.004)** | (0.2%) |

### Terminal calculation

| Outcome | Revenue | EBIT margin | D&A | Capex | ΔWC | Net investment | Owner cash | PV terminal value | RONIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 14.904 | 27.0% | 0.433 | 1.407 | 0.022 | 0.996 | 2.657 | 17.373 | 9.29% |
| O2 | 6.633 | 14.7% | 0.309 | 0.541 | 0.010 | 0.241 | 0.585 | 3.823 | 9.29% |
| O3 | 8.158 | 18.3% | 0.361 | 0.715 | 0.014 | 0.369 | 0.921 | 6.025 | 9.29% |
| O4 | 4.790 | 13.0% | 0.216 | 0.366 | 0.004 | 0.154 | 0.389 | 2.546 | 9.29% |
| O5 | 1.764 | 0.2% | 0.118 | 0.118 | (0.001) | (0.001) | 0.003 | 0.012 | 9.29% |

### Valuation bridge

| Outcome | PV P1–P10 | PV terminal | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|
| O1 | 2.604 | 17.373 | 5.976 | 25.953 | **$60.55** |
| O2 | (1.496) | 3.823 | 5.976 | 8.302 | **$19.37** |
| O3 | (2.964) | 6.025 | 5.976 | 9.037 | **$21.08** |
| O4 | (3.244) | 2.546 | 5.976 | 5.277 | **$12.31** |
| O5 | (5.249) | 0.012 | 5.976 | 0.739 | **$1.72** |
| O6 | (5.970) | — | 5.976 | 0.006 | **$0.01** |

Corrected rate sensitivities:

| Outcome | 8.29% | Base 9.29% | 10.29% |
|---|---:|---:|---:|
| O1 | 73.64 | 60.55 | 51.23 |
| O2 | 22.15 | 19.37 | 17.42 |
| O3 | 25.39 | 21.08 | 18.07 |
| O4 | 13.97 | 12.31 | 11.19 |
| O5 | 1.34 | 1.72 | 2.09 |
| O6 | 0.00 | 0.01 | 0.30 |
| **Weighted** | **33.56** | **28.21** | **24.44** |

The counterintuitive positive high-rate sensitivity in O5/O6 reflects discounting of large negative pre-event owner cash; it is not a commercial upside assumption.

## Outcome, partition and moat checks

The partition remains mutually exclusive and exhaustive:

1. O6 continues to override every operating outcome upon a specified financial-distress event.
2. O1 is considered only after failure of O6.
3. O2 is considered only after failure of O1.
4. O3 is considered only after failure of O1 and O2.
5. O4 is considered only after failure of O1–O3.
6. O5 receives every remaining solvent future.

All fifteen outcome pairs are therefore disjoint under precedence, and O5 supplies the solvent residual. Cross-cutting shocks remain inside operating outcomes unless they trigger O6.

The corrected schedules pass their own tests. In particular, O4’s P6 debt repayment makes owner cash negative, but P7 and P8 are both positive, so the two-year self-funding test still passes at P8. No outcome schedule passes a higher-precedence outcome’s complete test.

No probability rationale is missing or contradicted by the source corrections. Probabilities therefore remain unchanged and sum exactly to 1.00.

The operating balance sheet, revenue sums and owner-cash bridges were retested for all 60 rows; every identity passed within $0.000000001bn. The independently calculated P6-ratio sensitivity also reproduces the model-stage values exactly: O1 $52.46, O2 $23.63, O3 $17.66, O4 $13.89, O5 $4.81 and O6 $0.00.

Calculations are reproducible in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261109T213928Z-2637/workings/04-refute-recompute.ps1). Sources were retrieved November 9, 2026 through 16:35 CST. Because the valuation date is the retrieval date, there are no post-valuation filings to incorporate.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The model selected Damodaran’s previous-month 4.20% ERP although 4.41% was published for November 1; correct `r` is 9.29%. Recommend using the newest observation required by policy. | Confirmed | Yes | Exact: O1 −$2.37; O2 −$0.53; O3 −$0.80; O4 −$0.33; O5 +$0.03; O6 +$0.01; weighted −$0.99 |
| R2 | Assumption | P10 capex jumped materially in the terminal year rather than fading within P1–P10. Recommend fading P7–P10 capex to the reinvestment required by `g/r`. | Confirmed | Yes | Estimate: O1 −$1.97; O2 −$0.45; O3 −$0.68; O4 −$0.23; O5 −$0.10; O6 $0.00; weighted −$0.83 |
| R3 | Assumption | The model extinguished $2.958bn of convertible debt without paying $3.000bn principal while counting 14m conversion shares and ignoring capped-call dilution protection. Recommend cash settlement at maturity and 428.621m shares for the representative paths. | Partly confirmed; future settlement form remains uncertain | Yes | Estimate: O1 −$2.06; O2 −$3.36; O3 −$3.31; O4 −$3.59; O5 −$3.92; O6 less than +$0.01; weighted −$2.97 |
| R4 | Calculation error | The ±100bp sensitivities changed terminal reinvestment and RONIC rather than only the discount rate. Recommend holding base terminal economics constant. | Confirmed | Yes | Base O1–O6 and weighted $0.00. At −100bp: O1 +$0.90, O2 +$0.22, O3 +$0.34, O4 +$0.14, O5 <−$0.01, O6 $0.00; weighted +$0.39. At +100bp: O1 −$0.46, O2 −$0.11, O3 −$0.17, O4 −$0.07, O5 <+$0.01, O6 $0.00; weighted −$0.20 |
| R5 | Assumption | The opening federal NOL remains the December 2025 $4.1bn balance despite a 2026 consolidated pretax loss. The filing does not disclose federal taxable loss or an updated NOL. Recommend updating when a jurisdictional bridge becomes available. | Unresolved | No | Cannot compute: consolidated GAAP pretax loss does not establish the federal taxable-loss increment |
| R6 | Assumption | Issued U.S. approved-product patents projected to 2041 were incorrectly called non-structural even though P10 ends in 2036. Split U.S. protection from European protection ending around 2036. | Confirmed | Yes | O1–O6 and weighted $0.00; model assumed no excess terminal return, and patent-level protected profit is not disclosed |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Broad oncology | $66.95 | **$60.55** |
| O2 Melanoma franchise | $23.71 | **$19.37** |
| O3 Alternative therapy | $25.88 | **$21.08** |
| O4 Seasonal self-funding | $16.46 | **$12.31** |
| O5 Controlled runoff | $5.72 | **$1.72** |
| O6 Financial distress | $0.00 | **$0.01** |
| **Weighted** | **$33.00** | **$28.21** |

## Change log

Values change sequentially in finding order.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 30% → 30% | $66.95 → $64.58 |
| R1 | O2 | 36% → 36% | $23.71 → $23.18 |
| R1 | O3 | 6% → 6% | $25.88 → $25.08 |
| R1 | O4 | 13% → 13% | $16.46 → $16.13 |
| R1 | O5 | 12% → 12% | $5.72 → $5.75 |
| R1 | O6 | 3% → 3% | $0.00 → $0.01 |
| R2 | O1 | 30% → 30% | $64.58 → $62.61 |
| R2 | O2 | 36% → 36% | $23.18 → $22.73 |
| R2 | O3 | 6% → 6% | $25.08 → $24.39 |
| R2 | O4 | 13% → 13% | $16.13 → $15.90 |
| R2 | O5 | 12% → 12% | $5.75 → $5.65 |
| R2 | O6 | 3% → 3% | $0.01 → $0.01 |
| R3 | O1 | 30% → 30% | $62.61 → $60.55 |
| R3 | O2 | 36% → 36% | $22.73 → $19.37 |
| R3 | O3 | 6% → 6% | $24.39 → $21.08 |
| R3 | O4 | 13% → 13% | $15.90 → $12.31 |
| R3 | O5 | 12% → 12% | $5.65 → $1.72 |
| R3 | O6 | 3% → 3% | $0.01 → $0.01 |
| R4 | O1–O6 | Unchanged | Base values unchanged; sensitivities corrected |
| R6 | O1–O6 | Unchanged | Values unchanged; moat classification corrected |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Broad oncology | 30% | **$60.55** |
| O2 | Melanoma franchise | 36% | **$19.37** |
| O3 | Alternative therapy | 6% | **$21.08** |
| O4 | Seasonal self-funding | 13% | **$12.31** |
| O5 | Controlled runoff | 12% | **$1.72** |
| O6 | Financial distress | 3% | **$0.01** |
| **Probability-weighted scenario value** |  | **100%** | **$28.21** |