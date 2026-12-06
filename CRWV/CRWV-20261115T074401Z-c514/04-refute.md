# CRWV — Refute

The corrected probability-weighted scenario value is **$120.07 per share D**, versus **$119.34 D** previously. Using unrounded schedules, the net correction is **+$0.74 per share**. Probabilities and outcome definitions are unchanged.

Three valuation errors, one baseline classification error and one sensitivity error were confirmed:

- O1 falls from $311.18 to **$299.84**.
- O2 rises from $92.94 to **$102.94**.
- O3–O5 remain at the $0 common-equity floor.
- The earlier TTM owner-cash result was wrong: it is **+$0.118bn after borrowing**, not $(0.258)bn.

`S` denotes a sourced fact, `D` a reproduced calculation, and `J` a judgment or modeled assumption.

## Security, date and constants

The security remains **CoreWeave, Inc. Class A common stock, Nasdaq: CRWV S**. The valuation date is **November 15, 2026 S**, read from PowerShell with `Get-Date`. The filing cover identifies the legal name, class, symbol and exchange. [CoreWeave, Q3 2026 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), retrieved November 15, 2026, 03:02 CST.

- `r = 5.15% + 4.41% = 9.56% D`. Treasury’s latest available nominal ten-year par yield was 5.15% on November 13, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), retrieved November 15, 2026, 03:06 CST. Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP was 4.41%. [Aswath Damodaran, Equity Risk Premiums, homepage line dated November 1](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved November 15, 2026, 03:06 CST.
- Diluted shares remain **0.614125724bn D**.
- Excess assets remain **$2.540bn D/J**.
- Corrected opening debt is **$47.522bn D**: $46.873bn filed debt plus $0.649bn finance-lease liabilities.
- Corrected invested capital is `47.522 + 4.025 − 2.540 = $49.007bn D`.
- Corrected `L = 47.522 / 49.007 = 96.969821% D`.

No post-valuation interval exists because the research and valuation dates are both November 15, 2026. The latest results release was November 10 and the latest 10-Q was signed November 12.

## Findings

### R1 — Terminal debt and interest did not grow at the Gordon rate

Confirmed and applied.

The model added `L × terminal net investment` to debt every terminal year, but valued the first terminal owner-cash figure as an immediate perpetuity growing at `g`. That is valid only if period-10 debt is already at its steady-state ratio to NOPAT. It was not.

Because interest depends on opening debt, owner cash does not initially grow at `g`. I corrected this by explicitly rolling revenue, NOPAT, net investment, debt, interest, tax and owner cash through 400 terminal years and applying a negligible residual Gordon tail after convergence.

The original calculation was exactly reproduced before correction. The corrected terminal calculation produced:

| Outcome | Original terminal PV | Corrected terminal PV | Per-share correction |
|---|---:|---:|---:|
| O1 | $119.332bn D | $110.934bn D | **$(13.67) D** |
| O2 | $32.720bn D | $37.342bn D | **+$7.53 D** |
| O3 | $(27.734)bn D | $(11.309)bn D | **+$26.74 unfloored D; $0 floor effect** |
| O4 | $(16.843)bn D | $(7.243)bn D | **+$15.63 unfloored D; $0 floor effect** |

O1 was overstated because debt had to grow toward its steady ratio. O2 was understated because its period-10 debt was above the steady ratio and the burden subsequently faded.

### R2 — Finance leases were excluded from debt

Confirmed and applied.

The September 30 balance sheet reports current finance-lease liabilities of $296m and noncurrent liabilities of $353m, while Note 7 reports a $649m total, a 9% weighted-average discount rate, $23m of nine-month finance-lease interest and $29m of amortization. These are financing obligations under the policy, not operating liabilities. [CoreWeave Q3 2026 Form 10-Q, balance sheet p.6 and Note 7 pp.25–26](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), retrieved November 15, 2026, 03:03 CST.

Including them changes debt from $46.873bn to $47.522bn and `L` from 96.929153% to 96.969821%. The operating-balance-sheet identity becomes:

`$91.481bn assets − $2.540bn excess assets − ($87.456bn liabilities − $46.873bn filed debt − $0.649bn finance leases) = $49.007bn invested capital D`.

The signed effects, after R1, are O1 $(0.50), O2 $(0.56), O3 $(0.95) unfloored, O4 $(0.87) unfloored and **$(0.35) weighted**.

### R3 — Period-1 CapEx mixed two different measures

Confirmed and applied.

The model calculated full-Q4 CapEx as `$38.000bn guidance midpoint − $23.558bn nine-month cash PP&E purchases = $14.442bn`. That subtracts the cash-flow-statement line from management’s differently defined CapEx measure.

CoreWeave’s presentation defines CapEx as additions to gross property and equipment, including finance-lease assets, less the change in construction in progress. It reports Q1, Q2 and Q3 2026 CapEx of $6.8bn, $9.4bn and $14.5bn, and nine-month CapEx of **$30.650bn S**. Therefore the guidance-consistent full-Q4 amount is:

`$38.000bn − $30.650bn = $7.350bn D`

and the post-valuation half-quarter is:

`0.5 × $7.350bn = $3.675bn D`

rather than $7.221bn. [CoreWeave, Q3 2026 Earnings Presentation, pp.14–16](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Earnings-Presentation-Final.pdf), retrieved November 15, 2026, 03:03 CST. The $37–$39bn full-year guide is in the [Q3 results release, Business Outlook](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/default.aspx), retrieved November 15, 2026, 03:03 CST.

This repairs the guidance-based forecast input; it does not establish future cash PP&E purchases. The exact cash amount remains undisclosed and may differ because of OEM financing, finance leases, capital-payable timing and construction in progress. The filed nine-month cash PP&E figure remains $23.558bn. [Q3 10-Q, cash-flow statement p.12](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm).

Signed effects after R1–R2 are O1 +$2.83, O2 +$3.03, O3 +$4.81 unfloored, O4 +$4.34 unfloored and **+$1.92 weighted**.

### R4 — Lease-liability changes were incorrectly included in working capital

Confirmed and applied to the baseline; no DCF value changed.

The earlier bridge included changes in lease liabilities as working capital but did not add back the corresponding noncash lease expense. That partially reproduced CFO rather than the required owner-cash bridge and double-counted lease cash effects already reflected in net income.

The correction excludes lease-liability movements:

| Period | WC cash source including leases | Lease-liability cash change | Corrected WC cash source |
|---|---:|---:|---:|
| FY2025 | $0.632bn D | $(0.262)bn S | $0.894bn D |
| 9M2026 | $1.623bn D | $(0.295)bn S | $1.918bn D |
| 9M2025 | $(0.215)bn D | $(0.181)bn S | $(0.034)bn D |
| TTM | $2.470bn D | — | **$2.846bn D** |

The source lines appear in the [2025 Form 10-K, cash-flow statement p.89](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm) and [Q3 2026 Form 10-Q, cash-flow statement p.12](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), retrieved November 15, 2026, 03:04 CST.

Corrected working-capital investment/revenue ratios are FY2022 `(49.9)%`, FY2023 `(746.9)%`, FY2024 `(92.2)%`, FY2025 `(17.4)%` and TTM `(28.8)% D`. Negative investment denotes a cash source.

The forward model already rolled NWC without lease liabilities, so this changes the historical baseline but not a forecast schedule or per-share value.

### R5 — The zero-net-borrowing sensitivity retained debt growth

Confirmed and applied to the reported sensitivity; base values are unaffected.

The published sensitivity set owner-cash net borrowing to zero but continued adding the base-case borrowing to debt and charging interest on that growing debt. If future net borrowing is zero, opening debt must instead remain flat, subject to refinancing.

Holding all other corrections fixed:

| Outcome | Bugged no-borrow value | Correct no-borrow value | Signed floor effect |
|---|---:|---:|---:|
| O1 | $0; $(15.05) unfloored | **$146.52** | **+$146.52 D** |
| O2 | $0; $(116.34) unfloored | **$4.88** | **+$4.88 D** |
| O3 | $0; $(206.49) unfloored | $0; $(107.79) unfloored | $0 floor; +$98.70 unfloored D |
| O4 | $0; $(109.74) unfloored | $0; $(71.40) unfloored | $0 floor; +$38.34 unfloored D |

The probability-weighted no-borrow sensitivity rises by **$41.41 per share D**. This does not alter the base outcome table.

### R6 — The valuation-date balance sheet remains unresolved

The model excludes October 1–November 15 receipts but opens with the September 30 debt, cash, PP&E, deferred revenue and working-capital balances. CoreWeave’s November 12 filing supplies no November 15 balance sheet.

Management expected substantial capex, customer prepayments and financing activity, but the net balance-sheet effect cannot be established. Debt draws would increase interest; prepayments and cash generation would move value in the opposite direction. A signed effect therefore cannot be computed without an intervening balance sheet or transaction-level disclosure.

### R7 — Outcome overlap and probability objection rejected

The outcome set has explicit precedence:

1. O5 captures formal restructuring, default or liquidation.
2. O3 captures delivery impairment while solvent.
3. O4 requires broad delivery but a subsequent demand or renewal reset.
4. O1 requires premium renewals and capital-light expansion.
5. O2 is the residual contracted-buildout mechanism.

The rationales include favorable and contrary evidence, and probabilities total exactly `1.000000000 D`. No sourced contradiction supports changing them.

### R8 — Moat objection rejected

The research classified only:

- Committed capacity contracts as time-boxed switching costs.
- Installed and contractually controlled site/power capacity as an outcome-dependent cornered resource.

It did not classify size, backlog, NVIDIA support, performance rankings, management or funding access as structural moats. Both accepted barriers are assigned to the whole company, consistent with CoreWeave’s single reportable segment. [Q3 10-Q, Note 1, segment information](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm).

Terminal new-capital return is constrained to `g / reinvestment rate = 9.56% D`, equal to `r`; the period-end balance-sheet measure is 9.24% because the next period’s investment supports next-period NOPAT. No terminal return above `r` rests on either moat.

## Corrected baseline

Amounts are USD billions.

| Line | FY2025 | 9M2026 | 9M2025 | Corrected TTM |
|---|---:|---:|---:|---:|
| Revenue | $5.131 S | $8.314 S | $3.559 S | **$9.886 D** |
| Net loss attributable to common | $(1.196) S | $(2.075) S | $(0.744) S | **$(2.527) D** |
| D&A | $2.454 S | $4.429 S | $1.633 S | **$5.250 D** |
| Cash PP&E purchases | $10.309 S | $23.558 S | $6.249 S | **$27.618 D** |
| Working-capital investment, excluding leases | $(0.894) D | $(1.918) D | $0.034 D | **$(2.846) D** |
| SBC expense | $0.630 S | $0.478 S | $0.473 S | **$0.635 D** |
| Other identified reinvestment | $0.212 D | $1.177 D | $0.179 D | **$1.210 D** |
| Net borrowing | $8.430 D | $19.485 D | $4.538 D | **$23.377 D** |

Corrected owner-cash bridge:

`$(2.527) NI + $5.250 D&A − $27.618 capex − $(2.846) WC investment − $1.210 other = $(23.259)bn before borrowing D`

`$(23.259) + $23.377 net borrowing = +$0.118bn after borrowing D`

The earlier $(0.258)bn figure was wrong by **+$0.376bn**.

## Period-1 checks after correction

Period 1 ends November 15, 2027. Amounts are USD billions.

| Outcome | Revenue | EBITDA margin | CapEx | D&A | Tax | Opening-debt interest |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $29.504 D | 60% J | $40.382 D/J | $11.243 D | $0.135 D | $3.754 D |
| O2 | $26.889 D | 58% J | $36.886 D/J | $10.738 D | $0.055 D | $3.754 D |
| O3 | $20.771 D | 42% J | $24.650 D/J | $11.044 D | $0 D | $4.039 D |
| O4 | $24.232 D | 50% J | $21.154 D/J | $10.766 D | $0 D | $4.039 D |

Comparison anchors:

- Q3 annualized revenue is `$3.661bn × 4 = $14.644bn D`.
- Q3 adjusted EBITDA margin was 62% S.
- Q3 annualized company-defined CapEx was `$14.511bn × 4 = $58.044bn D`; annualized cash PP&E purchases were `$9.441bn × 4 = $37.764bn D`.
- Q3 annualized D&A was `$1.900bn × 4 = $7.600bn D`.
- Correct post-valuation Q4 guidance components are revenue of $2.343–$2.493bn and company-defined CapEx of $3.175–$4.175bn D.

Period-1 revenue and D&A remain well above the Q3 run rate because the period contains 319 days of 2027 capacity and depreciation. The supporting evidence—$20–$21bn exit ARR, more than 1.85 GW expected year-end active power and 36% of backlog expected within 24 months—remains valid, but the conversion paths are judgments differentiated by outcome.

## Independent valuation checks

- Decimal arithmetic test: `100 / 4 = 25`.
- `r = 0.0515 + 0.0441 = 0.0956`.
- Probability sum: `1.000000000`.
- Original O1 and O2 values were reproduced to the cent before applying corrections.
- O5 independently recomputes to $(4.52) unfloored and $0 after the equity floor.
- Maximum balance error in the model-defined invested-capital, debt and equity-capital roll is zero in every period.
- Discount factors were generated by repeated decimal multiplication.
- The period-10 fade sensitivity, holding period-7 ratios instead of fading to terminal economics, is:

| Outcome | Corrected base | Period-7-ratio sensitivity |
|---|---:|---:|
| O1 | $299.84 D | $345.09 D |
| O2 | $102.94 D | $118.75 D |
| O3 | $0; $(80.24) unfloored D | $0; $(102.69) unfloored D |
| O4 | $0; $(58.33) unfloored D | $0; $(54.60) unfloored D |

The sensitivity confirms that fade assumptions are material to O1 and O2. Retaining them is appropriate because research found no structural moat extending beyond period 10.

## Primary-source register

All sources were retrieved November 15, 2026, between 02:39 and 03:10 CST.

- **CoreWeave/SEC:** [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), cover; financial statements pp.6–12; Note 5 p.23; Note 7 pp.25–26; Note 10 pp.30–34; Note 12 p.43; MD&A pp.47–53; risk factors p.100; signatures p.116.
- **CoreWeave/SEC:** [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), audited cash-flow statement p.89; tax Note 12 pp.127–128; risk factors pp.48–49.
- **CoreWeave/SEC:** [Form S-1/A filed March 20, 2025](https://www.sec.gov/Archives/edgar/data/1769628/000119312525058309/d899798ds1a.htm), 2022–2024 cash-flow statement, pp.F-10–F-11.
- **CoreWeave:** [Q3 2026 Results](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/default.aspx), Business Outlook and financial tables.
- **CoreWeave:** [Q3 2026 Earnings Presentation](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Earnings-Presentation-Final.pdf), pp.14–16, CapEx history, definition and calculation.
- **U.S. Treasury:** [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 13, 2026 row and 10-year column.
- **Aswath Damodaran/NYU Stern:** [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 trailing-12-month adjusted-payout ERP.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Terminal debt and interest were not initially growing at `g`, so applying Gordon growth to period-11 owner cash was invalid. Correct with an explicit debt/interest convergence schedule. | Confirmed | Yes | O1 $(13.67); O2 +$7.53; O3 +$26.74 unfloored/$0 floor; O4 +$15.63 unfloored/$0 floor; O5 $0; **weighted $(0.83)** |
| R2 | Assumption | Filed $649m finance-lease liabilities meet the policy’s debt definition. Include them in debt and invested capital. | Confirmed | Yes | O1 $(0.50); O2 $(0.56); O3 $(0.95) unfloored/$0 floor; O4 $(0.87) unfloored/$0 floor; O5 $0; **weighted $(0.35)**, estimate |
| R3 | Calculation error | Period-1 CapEx subtracted nine-month cash PP&E from management’s differently defined guidance. Management reports $30.650bn nine-month CapEx, leaving $7.350bn for Q4 and $3.675bn after the valuation date. | Confirmed | Yes | O1 +$2.83; O2 +$3.03; O3 +$4.81 unfloored/$0 floor; O4 +$4.34 unfloored/$0 floor; O5 $0; **weighted +$1.92** |
| R4 | Assumption | Lease-liability changes were included in WC without adding back noncash lease expense. Exclude lease-liability changes from the owner-cash WC bridge. | Confirmed | Yes | O1–O5 and weighted value $0; TTM owner cash increases **$0.376bn**, from $(0.258)bn to +$0.118bn after borrowing |
| R5 | Calculation error | Zero-net-borrowing sensitivity omitted borrowing from owner cash but retained borrowing-driven debt and interest. Keep opening debt flat when future net borrowing is zero. | Confirmed | Yes | Base O1–O5 and weighted values $0; sensitivity O1 +$146.52 floor, O2 +$4.88 floor, O3 +$98.70 unfloored, O4 +$38.34 unfloored; **weighted floor sensitivity +$41.41** |
| R6 | Assumption | Forecast begins after November 15 but uses September 30 debt and operating balances. No November 15 balance sheet discloses intervening capex, prepayments or financing. | Unresolved | No | Cannot compute: missing intervening balance sheet and transaction timing; direction is not one-sided |
| R7 | Assumption | Tested whether outcome tails overlap or probability rationales contradict evidence. Explicit precedence separates restructuring, delivery failure, demand reset, scarcity renewal and residual buildout. | Rejected | No | O1–O5 $0; weighted $0 |
| R8 | Assumption | Tested moat classification and terminal excess returns. The only accepted barriers are time-boxed or outcome-dependent, and terminal RONIC is capped at `r`. | Rejected | No | O1–O5 $0; weighted $0 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Scarcity Flywheel | $311.18 | **$299.84** |
| O2 Contracted Buildout | $92.94 | **$102.94** |
| O3 Delivery Impairment | $0; $(110.84) unfloored | **$0; $(80.24) unfloored** |
| O4 Demand Reset | $0; $(77.43) unfloored | **$0; $(58.33) unfloored** |
| O5 Capital Restructuring | $0; $(4.52) unfloored | **$0; $(4.52) unfloored** |
| Probability-weighted | $119.34 | **$120.07** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scarcity Flywheel | 27% | **$299.84** |
| O2 | Contracted Buildout | 38% | **$102.94** |
| O3 | Delivery Impairment | 12% | **$0** |
| O4 | Demand Reset | 14% | **$0** |
| O5 | Capital Restructuring | 9% | **$0** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 27% → 27% | $311.18 → $297.51 |
| R1 | O2 | 38% → 38% | $92.94 → $100.47 |
| R1 | O3 | 12% → 12% | $0; $(110.84) unfloored → $0; $(84.10) unfloored |
| R1 | O4 | 14% → 14% | $0; $(77.43) unfloored → $0; $(61.80) unfloored |
| R2 | O1 | 27% → 27% | $297.51 → $297.01 |
| R2 | O2 | 38% → 38% | $100.47 → $99.91 |
| R2 | O3 | 12% → 12% | $0; $(84.10) unfloored → $0; $(85.05) unfloored |
| R2 | O4 | 14% → 14% | $0; $(61.80) unfloored → $0; $(62.67) unfloored |
| R3 | O1 | 27% → 27% | $297.01 → $299.84 |
| R3 | O2 | 38% → 38% | $99.91 → $102.94 |
| R3 | O3 | 12% → 12% | $0; $(85.05) unfloored → $0; $(80.24) unfloored |
| R3 | O4 | 14% → 14% | $0; $(62.67) unfloored → $0; $(58.33) unfloored |
| R4 | O1–O5 | Unchanged | Base outcome values unchanged; corrected TTM baseline |
| R5 | O1–O5 | Unchanged | Base outcome values unchanged; corrected no-borrow sensitivity |