# DraftKings Inc. — Refute stage

The model largely survives the audit. The corrected probability-weighted scenario value is **$29.85 per share**, versus **$29.83** previously. The only correction to the main operating values is the treatment of pre-2018 NOLs. More substantial errors affected the zero-borrowing and pre-fade sensitivities, while two errors in O5 changed only its unfloored value because the common-equity floor remains binding.

All monetary amounts are USD millions unless stated otherwise. “Sourced fact” means directly reported; “derived” means calculated from cited inputs; “judgment” identifies an analytical choice. No market quote, consensus estimate, price target, or reverse DCF was used.

## Findings

### R1 — The NOL schedule incorrectly subjected every federal NOL to the 80% limit

**Confirmed and applied.**

DraftKings reported $4.3 billion of federal NOL carryforwards at December 31, 2025: $0.6 billion expires during 2032–2037 and $3.7 billion does not expire. I infer that the expiring balance is pre-2018 and the indefinite balance post-2017. IRS corporate-return instructions require pre-2018 NOLs to be deducted first without the 80% limitation; the 80% limit applies to post-2017 NOLs after deducting pre-2018 balances. [SEC, DraftKings 2025 Form 10-K, Note 13 “Income Taxes,” pp. F-34–F-35](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm); [IRS, 2025 Instructions for Form 1120, line 29a and line 30 NOL sections](https://www.irs.gov/instructions/i1120).

The correction uses the model’s existing 27% normalized combined tax rate:

1. Apply the $600 million expiring NOL against 100% of positive pretax income.
2. Apply the $3.7 billion indefinite NOL against up to 80% of the remaining income.
3. Retain the model’s convention of not adding an estimated 2026 tax NOL.

This changes normalized period-one tax in O1–O3 from $11.1 million, $10.6 million, and $6.2 million respectively to zero. Because the correction principally shifts taxes between forecast years, the valuation effect is modest:

| Outcome | Previous value | Corrected value | Effect |
|---|---:|---:|---:|
| O1 | $61.2667 | $61.2799 | +$0.0132 |
| O2 | 30.8772 | 30.8937 | +0.0165 |
| O3 | 19.4199 | 19.4403 | +0.0205 |
| O4 | 0.0000 | 0.0000 | — |
| O5 | 0.0000 | 0.0000 | — |
| Probability-weighted | 29.8330 | 29.8471 | +0.0142 |

These are estimates because the filing rounds the NOL balances and says utilization can be limited under IRC §382.

### R2 — O5’s period-two owner-cash amount did not equal its displayed bridge

**Confirmed and applied.**

The model displayed period-two stub net income of $(291.5), D&A of $100.1, capex of $66.7, working-capital investment of $106.4, and other reinvestment of $22.2, with no net borrowing. Those figures imply:

\[
-291.545+100.051-66.701-106.382-22.234
=\mathbf{-386.811}
\]

The modeled owner cash was instead $(307.377), obtained by inserting an unrelated $(900) million annual cash-burn assumption and multiplying by 125/366. Correcting the bridge changes O5’s unfloored value from $(0.9110) to $(1.0328) per share. The reported common value remains $0.

### R3 — O5’s stub was discounted at the period-two end rather than its event date

**Confirmed and applied.**

The schedule identifies March 15, 2028 as the restructuring date but discounted the stub at November 10, 2028. March 15 is also 126, not 125, elapsed days after November 10, 2027.

Using a 126/366 stub and discounting at `1 + 126/366 = 1.344262` years produces a discount factor of 1.128226 and corrected O5 unfloored value of **$(1.0737) per share**. The $0 common-equity floor remains binding.

The March 15, 2028 convertible maturity is sourced from [DraftKings Q3 2026 Form 10-Q, Note 5, pp. 10–12](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

### R4 — The zero-net-borrowing sensitivity retained debt and interest created by borrowing

**Confirmed and applied to the sensitivity only.**

The prior sensitivity subtracted net borrowing from owner cash while leaving the policy debt path and its interest charges intact. A zero-borrowing path must set each period’s net borrowing to zero, keep existing principal refinanced, and recompute interest on that debt path.

The correction raises the zero-borrowing sensitivity because the policy schedules often reduce debt when modeled net investment is negative; simply subtracting borrowing retained the associated interest pattern inconsistently.

| Outcome | Previously reported | Corrected zero-borrowing value |
|---|---:|---:|
| O1 | $54.45 | $55.24 |
| O2 | 28.09 | 28.38 |
| O3 | 17.49 | 17.74 |
| O4 | 0.00 | 0.00 |
| O5 | 0.00 | 0.00 |
| Probability-weighted | 26.79 | 27.15 |

This correction also changes the numerical sustainable-owner-cash tests, but not their pass flags or outcome assignments.

### R5 — The pre-fade sensitivity changed only the terminal year

**Confirmed and applied to the sensitivity only.**

The prior calculation retained faded period 6–10 schedules and substituted period-five ratios only in the terminal year. That is not a value with the ratios “held at the pre-fade year” and creates a one-year working-capital discontinuity.

The corrected sensitivity holds period-five adjusted-EBITDA, SBC, D&A, capex, working-capital, and other-reinvestment ratios through periods 6–10 and the terminal year. Segment revenue drivers remain unchanged.

| Outcome | Prior terminal-only calculation | Corrected P5-ratios-held calculation |
|---|---:|---:|
| O1 | $51.04 | $49.10 |
| O2 | 26.87 | 26.19 |
| O3 | 17.23 | 16.74 |
| O4 | 0.00 | 0.00 |
| O5 | 0.00 | 0.00 |
| Probability-weighted | 25.53 | 24.72 |

This is a sensitivity correction; it does not alter the representative outcome values.

### R6 — Structural scale is plausible, but the magnitude of terminal excess returns remains unverified

**Unresolved and not applied.**

The efficient-scale classification is not disproved. DraftKings has national sunk technology, compliance and acquisition costs, while FanDuel reported a 36% sportsbook GGR share and 33% handle share for Q3 2026. Those facts support a market capable of sustaining only a few scaled operators. Conversely, Flutter’s filing also shows that promotions, prediction-market investment and regulatory expense reduced its U.S. adjusted-EBITDA margin, while Fanatics has built a combined sportsbook, casino and prediction-market platform. [SEC, Flutter Q3 2026 Form 10-Q, U.S. segment, pp. 49–50](https://www.sec.gov/Archives/edgar/data/1635327/000163532726000059/flut-20260930.htm); [Fanatics, 2026 press-release index and integrated-app announcement](https://www.fanaticsinc.com/press-release-search).

The evidence supports an efficient-scale mechanism but does not independently establish O1–O3 terminal returns on new capital of approximately 25%, 23%, and 18%. Capping terminal return on new capital at `r`—without changing explicit-period cash flows—would produce a non-applied bound:

| Outcome | Corrected value | Value with terminal RONIC capped at `r` | Effect |
|---|---:|---:|---:|
| O1 | $61.28 | $60.35 | $(0.93) |
| O2 | 30.89 | 30.54 | (0.35) |
| O3 | 19.44 | 19.30 | (0.14) |
| Weighted | 29.85 | 29.48 | (0.37) |

The bound is not applied because rival entry and promotion do not establish that DraftKings’ incremental returns must equal the hurdle rate.

### R7 — The opening balance sheet remains dated 41 days before valuation

**Unresolved and not applied.**

The balance sheet is dated September 30, while valuation is November 10. Management reported on November 5 that cash remained approximately $1.1 billion, supporting the cash assumption, but no November 10 debt, working-capital, or investment balances exist. [DraftKings Q3 2026 Business Update, p. 2](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf).

The resulting effect cannot be computed because the October 1–November 10 cash-flow and balance-sheet movements are not disclosed. No correction is supported.

### R8 — The model omits any NOL generated during 2026

**Unresolved and not applied.**

DraftKings reported a $(527.7) million pretax loss for the first nine months of 2026, but GAAP pretax loss is not taxable loss and the interim filing does not disclose an updated tax NOL. [DraftKings Q3 2026 Form 10-Q, statement of operations p. 3 and Note 9 p. 17](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

Adding a 2026 NOL would likely defer some O1–O3 taxes and increase value, but the signed effect cannot be established without the tax return, jurisdictional allocation and §382 information. The conservative omission remains.

### R9 — Period-one capex remains materially below the latest-quarter run rate without a management target

**Unresolved and not applied.**

Annualized Q3 capex was approximately $328.6 million. Modeled period-one capex ranges from $170.1 million to $218.1 million, 34%–48% below that run rate. The model’s ratios are supported by FY2025 capex of 2.42% of revenue and TTM capex of 3.29%, but management gave no FY2027 capex target. The prior report did not explicitly justify this greater-than-10% run-rate variance as required.

The difference does not prove that the forecast is wrong because quarterly software and equipment spending is uneven. No defensible signed effect can be calculated without a capex target or project schedule.

## Corrections and independent checks

### Trailing-twelve-month baseline

The filing inputs are sourced facts; the TTM column is derived as FY2025 + 9M2026 − 9M2025.

| Line | FY2025 | 9M2026 | 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | $6,054.525 | $4,418.374 | $4,065.332 | **$6,407.567** |
| Net income attributable to common | 3.710 | (515.260) | (132.716) | **(378.834)** |
| D&A | 275.488 | 229.383 | 201.486 | **303.385** |
| Capex: PPE plus capitalized software | 146.506 | 168.891 | 104.828 | **210.569** |
| Working-capital investment | (58.064) | (123.380) | (12.218) | **(169.226)** |

Sources: [DraftKings 2025 Form 10-K, consolidated operations and cash flows, pp. F-2–F-5](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm) and [DraftKings Q3 2026 Form 10-Q, pp. 3–5](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

The owner-cash bridge rechecks:

\[
-378.834+303.385-210.569-(-169.226)-5.681+381.419
=\mathbf{258.946}
\]

The $5.681 million is TTM gaming-access/license reinvestment; $381.419 million is TTM net borrowing. TTM SBC of $337.085 million remains inside net income and is not added back.

### Rate, constants and arithmetic

- Treasury 10-year nominal par yield: **4.98%**, November 10, 2026 sourced fact. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/10/2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).
- Implied U.S. ERP: **4.41%**, November 1, 2026, trailing 12-month adjusted payout, sourced fact. [Aswath Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Derived hurdle: `0.0498 + 0.0441 = 0.0939`, or **9.39%**. No correction.
- Probabilities: `23% + 34% + 27% + 13% + 3% = 100.0000000%`. No correction.
- Diluted shares: **545.37809 million**, comprising 498.29109 million cover-page Class A shares plus 47.087 million outstanding options/RSUs; convertible shares remain excluded because the notes are treated as debt. [Q3 2026 10-Q, cover and Notes 8 and 11, pp. 16 and 18](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm). No correction.
- Excess assets: **$563.679 million**. No correction.
- `L = $2,236.000 / $2,460.899 = 90.861104%`. No correction.

The independent calculation reproduced each O1–O4 revenue driver, income statement, owner-cash bridge, debt roll, discount factor and terminal value without reading the modeled schedules. Explicit-period PV differences, terminal owner-cash identity differences and operating-balance-sheet roll errors were each zero to twelve decimal places.

### Period-one checks

Management’s guidance produces a derived period-one midpoint of approximately **$7,621.3 million revenue**, **$918.1 million adjusted EBITDA**, and a **12.05% margin**. The latest quarter annualizes to $5,316.3 million revenue and $(1,267.6) million adjusted EBITDA, reflecting Q3 seasonality and Predictions investment. Management’s FY2026 and FY2027 ranges are in [DraftKings Q3 2026 Business Update, pp. 1–3](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf).

O1–O3 remain within approximately 2% of period-aligned revenue guidance. O4 and O5 remain below guidance as required by their mechanisms. Revenue and margin deviations from the quarterly run rate are supported by Q4 sports seasonality, FY2027 guidance and the outcome definitions. The capex exception is R9.

### Partition and outcome audit

The ordered partition remains mutually exclusive and exhaustive:

1. O5 takes precedence upon a defined distress event.
2. O1 requires broad access, cohort repayment, positive Predictions owner cash and terminal sustainable owner cash.
3. O2 requires O1 to fail, material Predictions withdrawal, a majority core business and terminal sustainable owner cash.
4. O3 requires O1 and O2 to fail while Predictions remains active and terminal sustainable owner cash is positive.
5. O4 receives every remaining solvent future.

Using the corrected zero-borrowing path:

- O1 has 65% access, 100% cohort payback and $600 million direct Predictions owner cash at P5; P8–P10 sustainable owner cash is positive.
- O2 fails O1, has ceased material Predictions spending by P5, retains majority core revenue and has positive P8–P10 sustainable owner cash.
- O3 fails O1 and O2, keeps Predictions active after P5 and has positive P8–P10 sustainable owner cash.
- O4 fails the positive terminal sustainable-owner-cash test.
- O5 triggers distress in period 2.

No pair overlaps under the ordered rule, and the residual assigns every solvent future. Probabilities therefore remain unchanged.

### Corrected valuation and sensitivities

| Outcome | Main value | Net borrowing = 0 | `r−100 bp` | `r+100 bp` | P5 ratios held through P6–terminal |
|---|---:|---:|---:|---:|---:|
| O1 Exchange Flywheel | **$61.28** | $55.24 | $75.72 | $51.11 | $49.10 |
| O2 Core Harvest | **30.89** | 28.38 | 37.09 | 26.40 | 26.19 |
| O3 Costly Coexistence | **19.44** | 17.74 | 22.94 | 16.84 | 16.74 |
| O4 Platform Erosion | **0.00** | 0.00 | 0.00 | 0.00 | 0.00 |
| O5 Financial Restructuring | **0.00** | 0.00 | 0.00 | 0.00 | 0.00 |
| Probability-weighted | **$29.85** | **$27.15** | **$36.22** | **$25.28** | **$24.72** |

All calculations reproduce in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261110T211342Z-aa3e/workings/04-refute-recompute.ps1). Primary sources were retrieved or rechecked November 10, 2026 through 19:32 CST. No company filing or announcement later than the November 10 valuation date was available; the latest substantive company filing remained the November 6 Q3 10-Q.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | All $4.3bn federal NOLs were treated as post-2017. The filing reports $0.6bn expiring and $3.7bn indefinite; IRS corporate instructions apply pre-2018 NOLs before the 80% post-2017 limit. Use $0.6bn without the 80% limit, then apply the limit to $3.7bn. | Confirmed | Yes | O1 +$0.013; O2 +$0.017; O3 +$0.020; O4/O5 $0; weighted +$0.014, estimates |
| R2 | Calculation error | O5 P2 displayed bridge equals $(386.811)m, not the manually inserted $(307.377)m. Correct the owner-cash formula. | Confirmed | Yes | O5 $0.00 after floor; unfloored −$0.122; weighted $0.00, exact |
| R3 | Calculation error | O5’s March 15, 2028 stub was discounted at November 10, 2028 and used 125 rather than 126 days. Discount at 1.344262 years using 126/366. | Confirmed | Yes | O5 $0.00 after floor; unfloored −$0.041; weighted $0.00, exact |
| R4 | Calculation error | Zero-borrowing sensitivity removed the financing flow but retained the debt and interest generated by policy borrowing. Recompute the debt and interest path with net borrowing zero. | Confirmed | Yes | Main values all $0 change; sensitivity: O1 +$0.782, O2 +$0.280, O3 +$0.234, O4/O5 $0; weighted +$0.338, exact |
| R5 | Calculation error | Pre-fade sensitivity changed only the terminal year. Hold P5 operating and capital ratios through P6–P10 and terminal. | Confirmed | Yes | Main values all $0 change; sensitivity: O1 −$1.943, O2 −$0.677, O3 −$0.481, O4/O5 $0; weighted −$0.807, exact |
| R6 | Assumption | Efficient scale remains plausible, but primary evidence does not establish 18%–25% terminal RONIC. Retain the moat classification but disclose an `RONIC=r` bound. | Unresolved | No | Bound: O1 −$0.93, O2 −$0.35, O3 −$0.14, O4/O5 $0; weighted −$0.37 |
| R7 | Outside discrepancy | Opening debt and working capital are September 30 balances used at November 10; only approximate November cash is disclosed. | Unresolved | No | Cannot compute: October 1–November 10 balance-sheet movements are undisclosed |
| R8 | Assumption | No 2026 tax NOL was added despite a 9M pretax loss. GAAP loss does not establish taxable loss or availability. | Unresolved | No | Affects O1–O3 upward if available, but cannot be computed without tax-return and §382 data |
| R9 | Outside discrepancy | P1 capex is 34%–48% below the annualized Q3 run rate and lacks a management target; historical ratios support it but do not settle timing. | Unresolved | No | Cannot compute a defensible signed effect because quarterly capex seasonality and the FY2027 project schedule are undisclosed |

## Workings

| Outcome | Modeled value | Independently recomputed corrected value |
|---|---:|---:|
| O1 Exchange Flywheel | $61.2667 | **$61.2799** |
| O2 Core Harvest | 30.8772 | **30.8937** |
| O3 Costly Coexistence | 19.4199 | **19.4403** |
| O4 Platform Erosion | 0.0000; unfloored $(1.3511) | **0.0000; unfloored $(1.3511)** |
| O5 Financial Restructuring | 0.0000; unfloored $(0.9110) | **0.0000; unfloored $(1.0737)** |
| Probability-weighted scenario value | $29.8330 | **$29.8471** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Exchange Flywheel | 23% | **$61.28** |
| O2 | Core Harvest | 34% | **$30.89** |
| O3 | Costly Coexistence | 27% | **$19.44** |
| O4 | Platform Erosion | 13% | **$0.00** |
| O5 | Financial Restructuring | 3% | **$0.00** |
|  | Probability-weighted scenario value | 100% | **$29.85** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 23% → 23% | $61.27 → **$61.28** |
| R1 | O2 | 34% → 34% | $30.88 → **$30.89** |
| R1 | O3 | 27% → 27% | $19.42 → **$19.44** |
| R1 | Weighted | 100% → 100% | $29.83 → **$29.85** |
| R2 | O5 | 3% → 3% | $0.00 → **$0.00**; unfloored $(0.91) → $(1.03) |
| R3 | O5 | 3% → 3% | $0.00 → **$0.00**; unfloored $(1.03) → $(1.07) |
| R4 | O1–O5 | Unchanged | Main values unchanged; corrected weighted zero-borrowing sensitivity $26.81 → **$27.15** |
| R5 | O1–O5 | Unchanged | Main values unchanged; corrected weighted pre-fade sensitivity $25.53 → **$24.72** |