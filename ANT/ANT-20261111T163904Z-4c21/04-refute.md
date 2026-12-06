# Refute — Anthropic, PBC (proposed Nasdaq: ANT)

The corrected probability-weighted scenario value is **$33.14 per share**, up from **$29.98**. Two valuation errors were applied, one partition defect was repaired, and no probabilities changed. The TTM baseline, hurdle rate, discounting, probability total, and core DCF arithmetic otherwise reproduced.

Evidence labels: **[F]** sourced fact; **[D]** derived calculation; **[J]** judgment. Monetary amounts are USD millions unless stated otherwise. Sources were retrieved November 11, 2026, 11:38–11:48 a.m. CST.

## Findings

### R1 — Interest was charged on non-interest-bearing Amazon notes

The model applied 6.6% to all $7,877 of opening debt. That rate is the finance leases’ weighted-average discount rate, but $6,203 of the balance comprises Amazon notes that the filing repeatedly describes as non-interest-bearing. Only the $1,674 finance-lease balance and subsequent modeled borrowing should bear the assumed 6.6% rate. [F; Anthropic, S‑1/A No. 2, pp. 172–173 and Note 7, F‑35](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm)

Thus P1 interest should begin at:

`$1,674 × 6.6% = $110.484`, not `$7,877 × 6.6% = $519.882`.

The $409.398 P1 difference and corresponding later-period tax effects increase O1 by $0.26, O2 by $0.26, O3 by $0.23 and the weighted value by $0.20. O4’s unfloored value rises about $0.31 but remains zero before R2.

### R2 — The Amazon conversion claim was valued as a fixed accounting liability instead of dilution

The model deducted the same $110,873 pro-forma accounting fair value in every outcome while excluding the shares that settle the remaining notes. This makes the Amazon claim independent of Anthropic’s intrinsic value, even though:

- $6,203 principal is expected to settle in shares rather than cash;
- full fixed-price conversion represents 1,840.444962 million Class N shares;
- 276.827518 million are included in the pro-forma base count; and
- another 1,563.617444 million rollover-note shares are disclosed as issuable after the offering.

The notes convert at the lower of their fixed prices, the IPO price and, after the IPO, the trailing market price. The $110,873 carrying amount is a Level 3 scenario-based fair value, not a fixed cash claim on every DCF outcome. [F; S‑1/A No. 2, share table pp. 24–25, risk factor p. 120, capitalization p. 130, convertible-note table pp. 172–173, Notes 4 and 9 at F‑32 and F‑43–F‑45](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm)

The correction:

- removes the $110,873 fixed deduction;
- retains $136,984 excess assets and $5,163.337 option proceeds, for $142,147.337 before the Amazon claim;
- adds 1,563.617444 million rollover-note shares to the 15,670.719613 million base count; and
- uses **17,234.337057 million diluted shares**, held constant across operating outcomes as required by policy.

This treatment lowers O1 because dilution costs more than the old fixed deduction in the high-value path, but raises O2–O4 substantially:

| Outcome | After R1 | After R2 | R2 effect |
|---|---:|---:|---:|
| O1 | $83.66 | **$82.51** | $(1.16) |
| O2 | 35.50 | **38.71** | +3.21 |
| O3 | 0.23 | **6.64** | +6.41 |
| O4 | 0.00 | **4.90** | +4.90 |
| O5 | 0.00 | **0.00** | — |

O4’s DCF value is slightly below the 2024 note’s $5.0478 fixed price. Applying the lower-market-price clause produces approximately $4.89 rather than $4.90, but the exact allocation of residual principal between the two NPAs will not be known until final offering conversion schedules are filed. The outcome table uses the policy-required fixed diluted count; $4.89 is the conversion-clause sensitivity.

O5 remains zero: its mechanism assumes failed financing and zero common recovery. Accordingly, it uses actual pre-offering liquidity and creditor claims, not unclosed pro-forma offering proceeds.

### R3 — The partition was not jointly exhaustive

O2 was labeled the residual but still required Anthropic to be “frontier-relevant.” A solvent future that became non-frontier late in P10, without satisfying O4’s 18-month cessation or two-decline tests, would fail O1–O4 and also fail the stated O2 condition.

The correction defines O2 as **every solvent path not assigned to O4, O3 or O1 after the absorbing O5 test**. It includes temporarily or inconclusively non-frontier paths that have not met O4’s observable exit test. O4 becomes persistent once its P5 test is met unless O5 later supersedes it.

This repairs coverage without changing the representative paths, values or probabilities. O2 is resolved by the P10 residual test.

### R4 — O3 and O4 terminal taxes cannot be verified

The model perpetuates 20% and 10% cash tax rates in O3 and O4 but does not roll forward NOLs or credits. Anthropic reported $8.2 billion of federal NOLs at FY2025, state NOLs beginning to expire in 2033, a full valuation allowance and no Section 382 study after 2023. September 2026 tax attributes and future jurisdictional income are unavailable. [F; S‑1/A No. 2, Note 12, F‑56–F‑57](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm)

The weakness is confirmed, but the proper replacement cannot be sourced. R4 is therefore unresolved and not applied.

## Corrections and independent audit

### Source cutoff and security

The SEC submissions record showed no filing after the November 10, 2026 S‑1/A as of the retrieval time. ANT remained a proposed, not yet effective, Nasdaq Class A listing on the November 11 valuation date. [SEC, Anthropic submissions record](https://data.sec.gov/submissions/CIK0002130357.json)

The operating valuations remain conditional on the offering or equivalent financing closing. O5 represents financing failure and therefore does not receive the pro-forma offering assets.

### Hurdle rate

The rate reproduced without adjustment:

`r = 0.0498 + 0.0441 = 0.0939`, or **9.39%**. [D]

- Treasury nominal 10-year par yield: **4.98%**, November 10, 2026. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, 11/10/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)
- Implied U.S. ERP, trailing 12 months with adjusted payout: **4.41%**, November 1, 2026. [Damodaran/NYU Stern, *Equity Risk Premiums*](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

### TTM baseline

The income statement and cash-flow figures were independently re-entered from the S‑1/A financial statements. [F; S‑1/A No. 2, statements of operations and cash flows, F‑7 and F‑14](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm)

| Line | FY2025 | 9M2026 | 9M2025 | TTM: FY2025 + 9M2026 − 9M2025 |
|---|---:|---:|---:|---:|
| Revenue | 4,585 | 33,242 | 2,545 | **35,282** |
| Net income attributable to common | (41,965) | (104,039) | (25,107) | **(120,897)** |
| D&A | 40 | 250 | 24 | **266** |
| Capex | 131 | 925 | 111 | **945** |
| Working-capital investment | (3,257) | (438) | (2,340) | **(1,355)** |
| Other reinvestment | 54 | 1,955 | 51 | **1,958** |
| Net borrowing | 3,450 | (88) | 2,050 | **1,312** |

Mechanical owner cash reproduced:

`−120,897 + 266 − 945 − (−1,355) − 1,958 + 1,312 = −120,867`.

The provisional operating diagnostic also reproduced:

`−120,867 + 108,525 convertible/derivative fair-value expense + 10,277 other instrument fair-value expense − 2,551 excess-cash interest income = −4,616`.

No TTM transcription or bridge correction was required.

### Independent DCF recomputation

The schedules were rebuilt from the stated consumption volume/price and subscription seat/ARPU drivers, rather than copying the model’s calculated rows.

| Outcome | Original PV of future owner cash | Original terminal owner cash | Original terminal value at P10 | PV after R1 | Corrected per-share value |
|---|---:|---:|---:|---:|---:|
| O1 | 1,275,693.0 | 144,515.7 | 2,261,592.0 | 1,279,814.7 | **$82.51** |
| O2 | 520,873.4 | 57,834.9 | 905,084.5 | 525,021.8 | **38.71** |
| O3 | (32,184.6) | 3,652.5 | 57,160.0 | (27,707.8) | **6.64** |
| O4 | (62,651.8) | (117.6) | (1,840.3) | (57,744.5) | **4.90** |
| O5 | (81,528.9) | — | — | (81,528.9) | **0.00** |

The ten-year discount factor reproduced as `1.0939^10 = 2.453444416313`. Probabilities sum to `1.000000000`.

### Period 1 checks

Anthropic provided no formal revenue, margin, capex or D&A guidance. The model’s figures versus the latest quarter’s $67,824 annualized revenue were:

| Outcome | P1 revenue | Difference from Q3 annualized | Operating margin | Capex | D&A |
|---|---:|---:|---:|---:|---:|
| O1 | 100,000 | +47.4% | 8.0% | 4,000 | 1,000 |
| O2 | 90,000 | +32.7% | 4.0% | 3,600 | 900 |
| O3 | 82,000 | +20.9% | 0.0% | 2,870 | 820 |
| O4 | 72,000 | +6.2% | (5.0%) | 2,160 | 720 |

These remain aggressive judgments, particularly O1 and O2, but the model identified the relevant mechanisms—successive model releases, customer expansion and capacity delivery—and no new primary evidence establishes that the inputs are wrong. They were not changed.

The October 1–November 10 cash movement remains unavailable. The model correctly excluded that period’s receipts from future cash flow but retained the September 30 opening balance sheet. Its dollar-for-dollar effect remains unresolved.

### Balance sheet, fade and partition tests

The following checks passed:

- Each operating balance sheet’s change in invested capital equals cumulative capex minus D&A plus working-capital and other reinvestment.
- Debt remains at `L = $7,877 / $83,668 = 9.414591%` of modeled invested capital.
- SBC remains expensed and is not added back.
- Corrected P10 owner-cash margins are 21.24% for O1, 15.26% for O2, 1.67% for O3 and 0.83% for O4.
- O3 retains negative cumulative owner cash of $(66,290), so the interest correction does not invalidate its partition test.
- O4 still satisfies its exit mechanism and P5 decline/retrenchment test.
- O5 remains a separate default/restructuring outcome.
- Holding P5 operating and reinvestment ratios in the terminal independently reproduced $74.458 for O1, $33.086 for O2 and zero for O3/O4 under the original capitalization—matching the reported $74.46, $33.09 and zero.

### Competitive advantages and terminal economics

No moat reclassification was supported.

The research stage classified protected IP, proprietary post-training tasks, multi-chip process know-how, contracted capacity and narrow government authorizations as outcome-dependent, with no structural moat beyond P10. The DCF does not assume terminal returns above the hurdle:

| Outcome | Balance-sheet terminal ΔNOPAT / ΔIC | `r` |
|---|---:|---:|
| O1 | 8.9% | 9.39% |
| O2 | 8.6% | 9.39% |
| O3 | 3.1% | 9.39% |
| O4 | 3.5% | 9.39% |

O1 and O2 retain high terminal operating margins, but also require enough reinvestment that marginal returns remain below `r`. No non-moat item was found to support a terminal return above the hurdle.

## Corrected partition rule

Periods remain twelve-month periods from November 11, 2026, with P1 ending November 10, 2027 and P10 ending November 10, 2036.

Assignment uses the first satisfied condition:

1. **O5 Capital Break:** absorbing upon bankruptcy, uncured material default, cross-acceleration, coercive exchange, creditor control or forced distress sale.
2. **O4 Frontier Exit:** tested at P5 and P10 using the existing cessation or substitution/safety/regulatory retrenchment tests. A qualifying P5 assignment persists unless O5 later supersedes it.
3. **O3 Value Squeeze:** continuing frontier relevance, nonpositive cumulative P1–P10 owner cash, P10 owner-cash margin no greater than 5%, and a specified value-capture mechanism.
4. **O1 Frontier Platform:** continuing frontier releases, material first-party applications and ecosystem, positive cumulative owner cash, at least 20% P10 owner-cash margin before material net borrowing, and evidence of a named research-stage moat.
5. **O2 Enterprise Utility:** **every remaining solvent future**, including parity/moderate-return paths and temporarily or inconclusively non-frontier paths that have not met O4’s observable exit test.

Cross-cutting legal, regulatory, cyber, safety and macro shocks are assigned according to their resulting business mechanism. The ordered tests eliminate pairwise overlap, and the revised O2 residual makes the set jointly exhaustive.

O2’s redefined condition is resolved by the P10 residual test after O4, O3 and O1 have been evaluated.

## Retained limitations

- ANT and the concurrent placement were not effective on the valuation date; pro-forma cash, shares and Amazon conversion amounts remain conditional.
- The September 30–November 11 balance-sheet movement is unavailable.
- The precise post-offering Amazon ownership-cap allocation is not final. The O4 lower-price conversion sensitivity is $4.89 versus the fixed-count $4.90.
- O3/O4 tax shields cannot be verified without updated tax attributes and a Section 382 analysis.
- Contracted capacity classification and timing among expense, leases, prepayments and capex remain incompletely disclosed.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The DCF charged 6.6% on all opening debt, including $6.203 billion of explicitly non-interest-bearing Amazon notes; 6.6% is the finance-lease rate. Correct formula charges the existing rate only on $1.674 billion of finance leases and modeled new borrowing. S‑1/A No. 2, pp. 172–173 and F‑35. | Confirmed | Yes | Exact: O1 +$0.26; O2 +$0.26; O3 +$0.23; O4 +$0.00 floored (+$0.31 unfloored); O5 $0.00; weighted +$0.20. |
| R2 | Assumption | Deducting the fixed $110.873 billion Level 3 note fair value while omitting 1.563617 billion disclosed rollover-note shares made the claim outcome-invariant. The filing expects share settlement and identifies the conversion shares and prices. Corrected diluted count is 17.234337 billion and the fixed liability deduction is removed. S‑1/A No. 2, pp. 24–25, 120, 130, 172–173 and F‑32–F‑45. | Confirmed | Yes | Estimate: O1 −$1.16; O2 +$3.21; O3 +$6.41; O4 +$4.90 ($4.89 price-clause sensitivity); O5 $0.00; weighted +$2.97. |
| R3 | Assumption | O2 was called residual but required frontier relevance, leaving solvent late-exit paths that did not yet satisfy O4 unassigned. O2 is redefined as every solvent residual after O5/O4/O3/O1; resolved by the P10 residual test. | Confirmed | Yes | O1–O5 $0.00; weighted $0.00. Probabilities unchanged. |
| R4 | Assumption | O3/O4 terminal tax rates are perpetuated without an NOL/credit roll-forward. The filing reports NOLs, a full valuation allowance and unresolved Section 382 limits, but not enough information to reconstruct future cash taxes. S‑1/A No. 2, F‑56–F‑57. | Unresolved | No | O3, O4 and weighted effects cannot be computed from public data; O1, O2 and O5 have no identified effect. |

## Workings

| Outcome | Modeled value | Independently recomputed and corrected value |
|---|---:|---:|
| O1 Frontier Platform | $83.40 | **$82.51** |
| O2 Enterprise Utility | 35.23 | **38.71** |
| O3 Value Squeeze | 0.00 | **6.64** |
| O4 Frontier Exit | 0.00 | **4.90** |
| O5 Capital Break | 0.00 | **0.00** |
| Probability-weighted | **29.98** | **33.14** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Frontier Platform | 22% | **$82.51** |
| O2 | Enterprise Utility | 33% | **$38.71** |
| O3 | Value Squeeze | 23% | **$6.64** |
| O4 | Frontier Exit | 14% | **$4.90** |
| O5 | Capital Break | 8% | **$0.00** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 22% → 22% | $83.40 → $83.66 |
| R1 | O2 | 33% → 33% | $35.23 → $35.50 |
| R1 | O3 | 23% → 23% | $0.00 → $0.23 |
| R1 | O4 | 14% → 14% | $0.00 → $0.00 |
| R1 | Weighted | 100% → 100% | $29.98 → $30.17 |
| R2 | O1 | 22% → 22% | $83.66 → $82.51 |
| R2 | O2 | 33% → 33% | $35.50 → $38.71 |
| R2 | O3 | 23% → 23% | $0.23 → $6.64 |
| R2 | O4 | 14% → 14% | $0.00 → $4.90 |
| R2 | Weighted | 100% → 100% | $30.17 → $33.14 |
| R3 | O2 | 33% → 33% | $38.71 → $38.71 |