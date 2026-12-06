# Sprouts Farmers Market — Refute Stage

The independent rebuild found two value-changing errors. Correcting them reduces the probability-weighted scenario value from **$58.214550 to $58.116754 per share**, or **$58.12 rounded**. The outcome definitions and probabilities remain unchanged.

- The financing ratio `L` was calculated on an invested-capital denominator that inadvertently retained the net operating-lease deficit.
- The model rolled prevaluation capex and depreciation forward but omitted the corresponding prevaluation owner cash from excess assets.

The recomputation independently reproduces every original outcome value to six decimals before these corrections. No later filing was available after the November 9, 2026 valuation date through the 18:39 CST retrieval time. [SEC, SFM EDGAR company page, filings through November 9, 2026, retrieved 2026-11-09 18:39 CST](https://www.sec.gov/edgar/browse/?CIK=0001575515)

“S” denotes a sourced fact, “D” a derived amount, and “J” a judgment. Monetary schedules are USD millions unless stated otherwise.

## Findings

### R1 — Invested capital and `L` were internally inconsistent

The model correctly kept rent in operating earnings and said operating leases were excluded from financing debt. But it calculated invested capital as:

\[
1{,}529.328+133.086-28.664=1{,}633.750
\]

Common equity already reflects the operating-lease asset of $1,863.438 million and operating-lease liabilities of $2,102.475 million. Consequently, the formula retained their $239.037 million net deficit. Excluding operating leases consistently requires adding that deficit back:

\[
IC=1{,}633.750+2{,}102.475-1{,}863.438
=\mathbf{1{,}872.787}
\]

The same result is independently obtained from operating assets less non-financing operating liabilities. [SEC, SFM Q3 2026 Form 10-Q, consolidated balance sheet, p. 4, and Note 4, pp. 10–13, retrieved 2026-11-09 18:39 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

Therefore:

\[
L_{\text{old}}=\frac{133.086}{1{,}633.750}=8.146044376\%
\]

\[
L_{\text{correct}}=\frac{133.086}{1{,}872.787}
=\mathbf{7.106307338\%}
\]

This correction lowers values by $0.175371 for O1, $0.167436 for O2 and $0.038064 for O3. O4 remains floored at zero. Weighted effect: **negative $0.129450 per share**.

### R2 — Prevaluation owner cash was omitted

The model recognized that September 27 to November 9 was not a future DCF period. It rolled $44.439 million of capex, $22.487 million of D&A and associated borrowing into the opening operating balance, but held excess assets at their September 27 balance without adding the earnings generated during the same 43 days.

Using the model’s stated latest-quarter annualized convention:

| Stub component | Calculation | Amount |
|---|---:|---:|
| Net income excluding the $0.169m Q3 closure credit | Annualized adjusted Q3 NI × 43/365 | $53.388 |
| D&A | $190.880 × 43/365 | 22.487 |
| Capex | $377.212 × 43/365 | (44.439) |
| Normalized WC investment | Model judgment | — |
| Net borrowing | 7.106307% × $21.951 | 1.560 |
| Estimated stub owner cash | Sum | **$32.997** |
| Disclosed post-quarter repurchase | Through October 26 | (30.000) |
| Net addition to excess assets | Derived | **$2.997** |

The $30 million repurchase is sourced; the stub operating cash is an estimate based on the model’s run-rate convention. The filing does not disclose November 9 cash, any October 27–November 9 repurchases, or the excise tax on the disclosed repurchase. [SEC, SFM Q3 2026 Form 10-Q, Note 7 and MD&A share-repurchase section, pp. 15 and 32–33, retrieved 2026-11-09 18:39 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

Corrected estimated excess assets are therefore:

\[
28.664+32.997-30.000=\mathbf{31.661}
\]

The value effect is positive $0.032300 per share for each solvent outcome and positive $0.031654 weighted. Every $1 million error in valuation-date cash would change a solvent outcome by approximately $0.01078 per share.

### R3 — The TTM working-capital input used rounded MD&A amounts

The filing components give exact working-capital investment of:

\[
-14.591+39.365-(-23.242)=\mathbf{48.016}
\]

rather than $48.000 million. This reduces the unadjusted TTM owner-cash bridge by $0.016 million, or $0.000172 per diluted share. It does not change the DCF because each outcome uses a separately forecast working-capital schedule.

### R4 — The TTM bridge omitted operating-lease cash timing

Because operating leases remain operating rather than financing obligations, accrual rent in net income must be reconciled to its cash effect. The filed adjustment is operating-lease asset amortization plus the change in the operating-lease liability:

| Period | Asset amortization | Liability change | Net cash-versus-accrual adjustment |
|---|---:|---:|---:|
| FY2025 | $146.599 | $(166.206) | $(19.607) |
| 2026 YTD | 121.171 | (102.885) | 18.286 |
| Prior YTD | 107.866 | (123.680) | (15.814) |
| TTM |  |  | **$14.493** |

This is a $14.493 million source in the TTM bridge. It raises historical owner cash by $0.156224 per diluted share. Future valuation effect cannot be established because the schedules do not forecast lease-asset amortization, liability reduction, terminations or commencement timing. The 2025 filing also disclosed $1,175.9 million of legally binding lease payments for leases not yet commenced, making a flat extrapolation inappropriate. [SEC, SFM 2025 Form 10-K, cash-flow statement, pp. 57–58, and Note 7, pp. 68–69, retrieved 2026-11-09 18:39 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm); [SEC, SFM Q3 2026 Form 10-Q, cash-flow statement, p. 7, retrieved 2026-11-09 18:39 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

### R5 — The 33.7% historical return comparison mixed lease bases

The previous model divided lease-adjusted NOPAT by lease-excluded invested capital:

\[
598.396/1{,}775.069=33.711\%
\]

That comparison is invalid. Consistent measures are:

- After-rent NOPAT / lease-excluded invested capital:

\[
496.748/1{,}775.069=\mathbf{27.985\%}
\]

- Company lease-adjusted NOPAT / lease-included invested capital:

\[
598.396/3{,}719.030=\mathbf{16.090\%}
\]

The DCF does not change because the erroneous 33.7% was a comparison rather than a schedule input. The corrected O1 terminal total return is 30.777%, modestly above the consistent 27.985% historical measure; its incremental return on new capital is lower at 15.936%. [SEC, SFM Q3 2026 Form 10-Q, ROIC reconciliation, pp. 30–31, retrieved 2026-11-09 18:39 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

### R6 — “SG&A ex D&A” was mislabeled

The schedules derive that line as gross profit minus EBIT minus full cash-flow-statement D&A. However, gross profit already includes distribution and supply-chain depreciation, while the income-statement D&A line expressly excludes depreciation included in cost of sales. The residual therefore is not literally SG&A excluding D&A.

The total EBIT, net income and owner cash calculations remain correct because the residual is algebraically balancing. The corrected label is **“other operating costs excluding full D&A.”** [SEC, SFM 2025 Form 10-K, cost-of-sales policy and Note 7, pp. 35, 68–69, retrieved 2026-11-09 18:39 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm)

### Challenges that did not warrant changes

- **Working capital remains weakly evidenced.** The model applies 0.5%–2.0% to changes in revenue but cites historical investment as a percentage of revenue, which is a different basis. Filed annual cash effects alternate between uses and releases—$13.2 million, $28.6 million, $(31.4) million, $(112.3) million, $(14.591) million and $48.016 million TTM. That confirms uncertainty but does not establish a better normalized rate or even its sign. No change is applied.

- **The 65% unit-revenue coefficient holds up.** Filed 2023–2025 revenue growth, comparable sales and year-end store counts independently imply coefficients of 59.795%, 60.730% and 75.141%, averaging 65.222%. The modeled 65% is therefore supported despite the original evidence register labeling it primarily a judgment. [SEC, SFM 2025 Form 10-K, Items 7–8, operating data and income statements, retrieved 2026-11-09 18:39 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm)

- **The narrow distribution moat remains properly classified.** Six installed fresh-distribution centers, almost complete self-distribution of produce and 80% store proximity are current barriers to subscale specialty entrants. The benefit is prospective and not demonstrated against large grocers, but the policy permits a prospective benefit where the barrier already exists. Its structural classification remains narrow and conditional on density and utilization. [SEC, SFM 2025 Form 10-K, Item 1, sourcing and distribution, pp. 5–6, retrieved 2026-11-09 18:39 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm)

- **The outcome partition remains exclusive and exhaustive.** The O4 representative path meets the O3 operating screen at P3 before the financing-failure event at P4. That is not final overlap: the partition explicitly tests a qualifying O4 event first whenever one occurs. O2 remains the residual, so every future receives one final assignment.

- **Zero O4 common recovery remains unresolved, not disproved.** The path produces negative $520.413 million of discounted pre-event owner cash before excess assets and has significant lease claims, but the model lacks a restructuring balance sheet and creditor waterfall. A positive recovery cannot be quantified from the filed evidence. The zero recovery therefore remains a labeled judgment.

## Corrected baseline and model checks

### Rate

The rate is correct and unchanged:

\[
r=0.0488+0.0441=\mathbf{0.0929}
\]

The Treasury table reports a 4.88% nominal ten-year par yield for November 9, 2026. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” header and 11/09/2026 row, retrieved 2026-11-09 18:39 CST](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)

Damodaran reports a 4.41% trailing-twelve-month adjusted-payout implied ERP dated November 1, 2026. [Aswath Damodaran, “Equity Risk Premiums,” November 1, 2026 observation, retrieved 2026-11-09 18:39 CST](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

### TTM baseline

| Line | FY2025 | 2026 YTD | Prior YTD | TTM |
|---|---:|---:|---:|---:|
| Revenue | $8,806.159 | $6,959.703 | $6,657.468 | **$9,108.394 D** |
| Net income attributable to common | 523.670 | 406.340 | 433.845 | **496.165 D** |
| D&A | 157.722 | 137.671 | 116.003 | **179.390 D** |
| Cash capex | 248.267 | 284.210 | 176.081 | **356.396 D** |
| Working-capital investment | (14.591) | 39.365 | (23.242) | **48.016 D** |
| SBC expense | 31.103 | 19.465 | 22.045 | **28.523 D** |
| Net borrowing | (1.017) | (0.598) | (0.793) | **(0.822) D** |
| Operating-lease cash timing | (19.607) | 18.286 | (15.814) | **14.493 D** |

Sources: [SEC, SFM 2025 Form 10-K, consolidated statements and cash flows, pp. 55–58, retrieved 2026-11-09 18:39 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm); [SEC, SFM Q3 2026 Form 10-Q, pp. 4–7, retrieved 2026-11-09 18:39 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm).

Corrected unnormalized owner cash is:

\[
\begin{aligned}
OCF={}&496.165+179.390-356.396-48.016\\
&-(-14.493)+(-0.822)\\
={}&\mathbf{284.814}
\end{aligned}
\]

That is a 3.127% TTM owner-cash margin and $3.070 per diluted share. The $2.648 million TTM closure-cost line remains unadjusted.

### Corrected opening operating balance

| Calculation | Amount |
|---|---:|
| Common equity | $1,529.328 |
| Finance obligations | 133.086 |
| Less September 27 excess cash | (28.664) |
| Previously modeled IC | 1,633.750 |
| Add operating-lease liabilities | 2,102.475 |
| Remove operating-lease asset | (1,863.438) |
| **Correct latest operating IC** | **$1,872.787** |
| 43-day net investment | 21.951 |
| **Valuation-date opening operating IC** | **$1,894.738** |
| Corrected opening debt | **$134.646** |
| Corrected `L` | **7.106307338%** |

The operating balance also reconciles directly as:

\[
200.000-55.884+1{,}246.011+208.215+381.750+23.781
-44.656-86.430=1{,}872.787
\]

### Corrected valuation

| Outcome | PV explicit owner cash | PV terminal | Estimated excess assets | Unfloored equity value | Corrected per share |
|---|---:|---:|---:|---:|---:|
| O1 Engagement Flywheel | $3,717.214 | $6,002.428 | $31.661 | $9,751.303 | **$105.111954** |
| O2 Price Repair | 2,493.887 | 3,248.975 | 31.661 | 5,774.523 | **62.245148** |
| O3 Expansion Retrenchment | 1,032.065 | 914.869 | 31.661 | 1,978.595 | **21.327817** |
| O4 Financing Failure | (520.413) | — | 31.661 | (488.752) | **0.000000** |

The O4 common-equity floor still binds.

### Period-one tests

| Outcome | Revenue | Difference from Q3 annualized revenue | EBIT margin | Capex | D&A | Tax rate |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $9,741.295 | +5.667% | 6.20% | $370.169 | $199.697 | 25.5% |
| O2 | 9,546.275 | +3.551% | 5.80% | 353.212 | 195.699 | 25.5% |
| O3 | 9,234.242 | +0.167% | 4.50% | 295.496 | 189.302 | 25.5% |
| O4 | 9,000.218 | −2.372% | 2.50% | 270.007 | 189.005 | 25.5% |
| Latest-quarter annualized run rate | **9,218.880** | — | **6.629%** | **377.212** | **190.880** | **25.068%** |

No period-one revenue lies more than 10% from the latest-quarter run rate. O3/O4 margin and capex differences are tied directly to their retrenchment and failure mechanisms. O1/O2 capex remains above the company’s approximately $310 million guidance because guidance is net of landlord reimbursements and is for fiscal 2026 rather than the twelve months ending November 9, 2027.

Company guidance was approximately 4.3% 52-week sales growth, $605 million EBIT, 42 net openings and approximately $310 million capex net of reimbursements; the extra week was expected to add $190 million revenue and $20 million EBIT. [SEC, SFM Q3 2026 earnings presentation, slide 10, retrieved 2026-11-09 18:39 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000059/sfm-ex992.htm)

The run rates are derived from the Q2 and Q3 filings. [SEC, SFM Q2 2026 Form 10-Q, statements and cash flows, retrieved 2026-11-09 18:39 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000037/sfm-20260628.htm); [SEC, SFM Q3 2026 Form 10-Q, statements and cash flows, pp. 5–7, retrieved 2026-11-09 18:39 CST](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm)

### Partition tests

| Forecast path | First O3 screen | O4 event | O1 pass | P1–P10 store CAGR | P5 owner-cash margin | P10 owner-cash margin | Final assignment |
|---|---:|---:|---:|---:|---:|---:|---|
| O1 | None | None | 1 | 7.333% | 4.520% | 5.052% | O1 |
| O2 | None | None | 0 | 5.740% | 3.586% | 3.504% | O2 |
| O3 | P4 | None | 0 | 0.529% | 1.401% | 1.957% | O3 |
| O4 | P3 | P4 | 0 | −3.536% | 0% after default | 0% | O4 |

Pairwise review confirms:

- O1 does not meet O3 or O4 conditions.
- O2 meets neither O1 nor O3/O4 and is properly residual.
- O3 meets its operating test but no financing-failure event.
- O4 temporarily meets O3’s operating screen before its P4 qualifying event; O4 precedence then produces one final assignment.
- The residual rule covers every future not assigned O4, O3 or O1.

Probabilities remain 20% + 50% + 28% + 2% = **1.000000000**.

### Terminal and fade tests

| Outcome | Terminal reinvestment rate | `g / reinvestment` RONIC | Balance-sheet incremental RONIC | Total NOPAT/IC | Corrected value | P6 ratios held in terminal |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 15.688% | 15.936% | 15.936% | 30.777% | $105.111954 | $100.114905 |
| O2 | 24.951% | 10.020% | 10.020% | 19.234% | 62.245148 | 63.547241 |
| O3 | 19.300% | 5.181% | 5.181% | 10.156% | 21.327817 | 20.194566 |

P10 revenue growth is 4.328% for O1, 3.095% for O2 and 0.827% for O3, respectively 1.828, 0.595 and 0.173 percentage points from terminal growth. The fades therefore meet the model’s approximately two-point condition.

O1’s 15.936% incremental RONIC and O2’s 10.020% RONIC remain above `r`. They rely on the narrowly structural installed fresh-distribution advantage; O1 additionally requires the outcome-dependent brand/engagement mechanism. O3’s incremental return is below `r`.

Calculations are reproducible in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/SFM/SFM-20261109T234031Z-47a7/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | `L` used IC that retained the $239.037m net operating-lease deficit. Correct IC is $1,872.787m and `L` is 7.106307338%. Correct both financing and terminal balance comparisons. | Confirmed | Yes | O1 −$0.175371; O2 −$0.167436; O3 −$0.038064; O4 $0; weighted −$0.129450 |
| R2 | Calculation error | Prevaluation capex/D&A were rolled but prevaluation owner cash was not. The model’s run-rate convention gives $32.997m stub owner cash, less the sourced $30m repurchase, raising estimated excess assets to $31.661m. | Confirmed; amount estimated | Yes | O1/O2/O3 +$0.032300 estimate; O4 $0; weighted +$0.031654 estimate |
| R3 | Calculation error | Exact filed WC components give $48.016m TTM investment, not the rounded $48.000m used earlier. | Confirmed | Yes | DCF effect $0 for O1–O4 and weighted; TTM owner cash −$0.000172/share |
| R4 | Calculation error | TTM owner cash omitted the $14.493m operating-lease accrual-to-cash adjustment. Correct the baseline; do not extrapolate it without a lease-cash schedule. | Confirmed | Yes | O1–O4 and weighted valuation effect not computable; baseline owner cash +$0.156224/share |
| R5 | Calculation error | The 33.711% return comparison mixed lease-adjusted NOPAT with lease-excluded IC. Consistent after-rent/ex-lease return is 27.985%; company lease-adjusted return is 16.090%. | Confirmed | Yes | O1–O4 $0; weighted $0 |
| R6 | Calculation error | “SG&A ex D&A” subtracts full D&A even though gross profit already contains cost-of-sales depreciation. Relabel the residual; EBIT and cash arithmetic still add. | Confirmed | Yes | O1–O4 $0; weighted $0 |
| R7 | Assumption | WC rates are applied to revenue changes but supported with history stated as percentages of total revenue. Filed uses and releases do not establish a stable normalized sign or rate. Retain as judgment but weaken its evidentiary claim. | Partly confirmed | No | O1–O4 and weighted indeterminate; no evidenced replacement rate |
| R8 | Assumption | Objection that the 65% unit coefficient was unsupported is rejected: 2023–2025 filed data imply 59.795%, 60.730% and 75.141%, averaging 65.222%. | Rejected | No | O1–O4 $0; weighted $0 |
| R9 | Assumption | Reclassification of the installed distribution network as “not a moat” is not warranted. The barrier is installed and presently difficult for subscale entrants to reproduce, although the benefit remains unquantified against scaled rivals. | Rejected | No | O1–O4 $0; weighted $0 |
| R10 | Assumption | O4’s path also trips the O3 screen, but the stated event precedence resolves this rather than creating overlapping final outcomes. O2 covers the residual. | Rejected | No | O1–O4 $0; weighted $0 |
| R11 | Assumption | Zero O4 common recovery lacks a creditor waterfall and cannot be verified, but the negative unfloored value and lease claims do not establish a positive recovery either. Retain as an explicit judgment. | Unresolved | No | O1–O3 $0; O4 and weighted effect cannot be computed without a restructuring balance sheet |

## Workings

| Outcome | Modeled value | Independent value before corrections | Corrected recomputed value |
|---|---:|---:|---:|
| O1 Engagement Flywheel | $105.255025 | $105.255025 | **$105.111954** |
| O2 Price Repair | 62.380284 | 62.380284 | **62.245148** |
| O3 Expansion Retrenchment | 21.333580 | 21.333580 | **21.327817** |
| O4 Financing Failure | 0.000000 | 0.000000 | **0.000000** |
| Probability-weighted | 58.214550 | 58.214550 | **58.116754** |

All corrected operating balance sheets balance to decimal precision. Explicit cash flows and terminal values were discounted through independently rebuilt repeated-decimal factors.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 20% → 20% | $105.255025 → $105.079654 |
| R1 | O2 | 50% → 50% | $62.380284 → $62.212848 |
| R1 | O3 | 28% → 28% | $21.333580 → $21.295516 |
| R1 | O4 | 2% → 2% | $0.000000 → $0.000000 |
| R1 | Weighted | 100% → 100% | $58.214550 → $58.085099 |
| R2 | O1 | 20% → 20% | $105.079654 → $105.111954 |
| R2 | O2 | 50% → 50% | $62.212848 → $62.245148 |
| R2 | O3 | 28% → 28% | $21.295516 → $21.327817 |
| R2 | O4 | 2% → 2% | $0.000000 → $0.000000 |
| R2 | Weighted | 100% → 100% | $58.085099 → $58.116754 |
| R3 | All | Unchanged | DCF values unchanged; exact pre-lease TTM owner cash $270.337m → $270.321m |
| R4 | All | Unchanged | DCF values unchanged; cash-basis TTM owner cash $270.321m → $284.814m |
| R5 | All | Unchanged | Values unchanged; historical comparison 33.711% → 27.985% |
| R6 | All | Unchanged | Values unchanged; operating-cost schedule label corrected |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Engagement Flywheel | 20% | **$105.11** |
| O2 | Price Repair | 50% | **$62.25** |
| O3 | Expansion Retrenchment | 28% | **$21.33** |
| O4 | Financing Failure | 2% | **$0.00** |
| — | Probability-weighted scenario value | **100%** | **$58.12** |