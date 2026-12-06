# AUR — Refute

The corrected probability-weighted value is **$0.29 per share**, down from **$1.37**. O1 falls from $4.90 to **$1.04**; O2–O4 remain at the $0 equity floor. Probabilities remain 28%/37%/25%/10%.

The decisive defect was not the revenue scenario or discount rate. It was capitalizing O1’s 50% gross margin and 54.75% total ROIC indefinitely despite the research finding—supported by primary evidence—that Aurora has no demonstrated structural moat beyond period 10.

Valuation date remains **November 9, 2026**. The security is Aurora Innovation, Inc. Nasdaq Class A common stock, ticker `AUR`. SF means sourced fact, D derived amount, and J judgment. Sources were retrieved or rechecked November 9, 2026, 16:04–16:47 CST. No market quotation, consensus estimate, price target, or reverse DCF entered the corrections.

## Findings

### R1 — Terminal reinvestment used the wrong NOPAT year

The model calculated terminal reinvestment as:

\[
g\times \text{P10 NOPAT}/r
\]

instead of:

\[
g\times \text{terminal-year NOPAT}/r.
\]

For O1, this changes net investment from $340.151 million to $346.954 million, terminal-value PV from $7,174.097 million to $7,135.712 million, and value from $4.8963 to $4.8789 per share. O2’s terminal investment rises from $35.283 million to $35.989 million, but its reported value remains at the zero floor.

This is a reproduced calculation error and is applied.

### R2 — O1’s perpetual rent contradicts the moat evidence

The model ended at a 50% gross margin and $1,580 million normalized P10 NOPAT on $2,885.86 million of invested capital: a **54.75% total ROIC**. Constraining only marginal investment to `r` did not cure the problem; the terminal value still capitalized the existing excess return forever.

The primary record does not support that durability:

- Aurora reports more than 2,000 patents and pending applications together, without identifying the issued-patent count or expiries. It warns that patents may be narrow, invalidated, circumvented, or matched through independent development. [Aurora 2025 Form 10-K, Business—Intellectual Property and Risk Factors, pp. 9–10 and 32–34](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)
- AUMOVIO’s limited exclusivity ends March 31, 2031, subject to exclusions and earlier termination. [Aurora 2025 Form 10-K, AUMOVIO partnership, p. 28](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)
- Volvo explicitly describes its strategy as a “multi-partner autonomy stack” industrializing the VNL with both Aurora and Waabi, reducing Aurora’s ability to claim exclusive OEM access. [Volvo Group, 2026 Business Update, pp. 25–27](https://www.volvogroup.com/content/dam/volvo-group/markets/master/investors/260327-volvo-group-business-update-post-2025-q4.pdf)

The earlier moat classifications remain valid—protected IP and Uber data are outcome-dependent, and AUMOVIO is time-boxed—but none is demonstrated as structural beyond P10. The error was allowing unsupported durability into margin and terminal value.

Correction method, labeled J/D:

- Preserve O1 revenue, P1–P4 margins, R&D, SG&A and partition conditions.
- From P5, hold P4 invested capital/revenue constant at 38.1772%, consistent with O1’s customer-owned platform mechanism.
- Derive capex from that capital roll.
- Fade gross margin linearly from 45% in P4 to 23.632% in P10.
- Set terminal normalized NOPAT/invested capital equal to `r=9.29%`, with no excess return after P10.

This lowers O1 by **$3.8640 per share** before the smaller subsequent corrections. It is an assumption correction, so the effect is an estimate rather than a claim that 23.632% is an observed mature margin.

### R3 — The operating-capital bridge included a non-operating derivative liability

The model calculated opening invested capital as $1,762 million by subtracting all $211 million of liabilities as operating liabilities. That total includes a $23 million long-term derivative liability attributable to earnout shares. The five million earnout shares were also included in diluted shares.

The earnout obligation should therefore not reduce operating invested capital when its dilution is already represented in the denominator. Corrected opening operating invested capital is:

\[
\$1{,}762+\$23=\mathbf{\$1{,}785\ million}.
\]

Funded debt remains zero and `L` remains 0%. [Aurora September 2026 Form 10-Q, balance sheet p. 4 and Note 7 pp. 14–15](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm)

Rebuilding the competitive-return fade on corrected invested capital raises O1 by $0.0058 per share.

### R4 — September excess assets were carried through the valuation date after their consumption had already been excluded from P1

September 30 unrestricted liquidity was $1.034 billion, only $34 million above the research-stage $1 billion operating minimum. Management guided to approximately $250 million of Q4 cash use. The model itself allocated $108.696 million of that use to September 30–November 9 and excluded it from future P1 cash flows, yet still added all $34 million of September excess assets to equity value. [Aurora Q3 2026 shareholder letter, pp. 12–13](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm)

Those treatments are inconsistent. The pre-valuation allocation more than consumes the September excess:

\[
\$1{,}034-\$108.696-\$1{,}000=-\$74.696\text{ million}.
\]

The exact valuation-date balance cannot be reconstructed because post-quarter ATM proceeds, option exercises, RSU vesting and cash-spend timing were not disclosed. I therefore set positive excess assets to **zero**, but do not impose the uncertain $74.696 million operating-cash shortfall. This reduces O1 by $0.0154 per share.

### R5 — Gross option dilution was applied without testing dilutiveness or including exercise proceeds

The 77 million outstanding options have a weighted average $2.26 strike, implying $174.02 million of proceeds if all are exercised. The model added all 77 million shares but no proceeds. [Aurora September 2026 Form 10-Q, Note 6, stock-option activity](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm)

After the other corrections, O1 is below the $2.26 strike, so the options are anti-dilutive. The corrected constant count is:

\[
2{,}020.447857\text{ basic}
+109\text{ RSUs}
+5\text{ earnouts}
=\mathbf{2{,}134.447857\ million}.
\]

The public and private warrants correctly remain excluded because they expired November 3, 2026. This raises corrected O1 from $1.0054 to $1.0416 per share.

### R6 — The original partition had a narrow coverage gap

O2 was described as the residual but limited to futures that continue “material” commercial Level 4 freight through P10. A solvent future that misses O1, does not satisfy O3’s two-period no-repeat test, and becomes non-material only in P10 would fail all four definitions.

The correction makes O2 the unconditional residual after O4, O3 and O1. This restores joint exhaustiveness without changing any representative schedule, probability, or value.

### R7 — The opening NOL was stale, but the correction cannot be established

The model used the $2.688 billion federal NOL disclosed at December 31, 2025 as the November 2026 opening balance, despite $727 million of 9M26 book loss. This likely understates the valuation-date NOL. However, the 2026 taxable loss, R&D capitalization differences, and Section 382 limit are not disclosed. Aurora itself warns that ownership changes may restrict NOL use. [Aurora 2025 Form 10-K, NOL Risk Factor and Note 11, pp. 24 and 75](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)

The date mismatch is confirmed, but no defensible dollar correction is possible. It remains unapplied.

### R8 — O4’s zero recovery remains unresolved

Zero common recovery may be conservative because Aurora currently has no funded debt and reported $887 million of PP&E, ROU assets and acquired technology. Conversely, the O4 mechanism assumes those assets are consumed or impaired before financing failure, and the record provides no failure-date realizable values or priority claims.

No sourced recovery can be established, so zero remains an explicit judgment rather than a verified fact.

## Independent recomputation

### Rate and baseline

The rate remains correct:

\[
r=4.88\%+4.41\%=\mathbf{9.29\%}.
\]

The 4.88% term is Treasury’s November 9, 2026 nominal 10-year par yield; the 4.41% term is Damodaran’s November 1, 2026 trailing-12-month implied ERP with adjusted payout. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/09/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=202611&type=daily_treasury_yield_curve); [Damodaran, Equity Risk Premium update, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

| Line | FY2025 | 9M26 | 9M25 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | $3 | $6 | $2 | **$7** |
| Net income | (816) | (727) | (610) | **(933)** |
| D&A | 30 | 18 | 17 | **31** |
| Capex | 31 | 92 | 23 | **100** |
| Working-capital investment | (58) | 0 | (40) | **(18)** |
| SBC | 188 | 160 | 140 | **208** |

Owner cash before non-recurring normalization is:

\[
-\$933+\$31-\$100-(-\$18)=\mathbf{-\$984\ million}.
\]

Removing the $13 million TTM derivative gain makes partially normalized owner cash at least negative $997 million. The 10-Q also identifies an unrealized non-marketable-equity gain inside other income but does not quantify it separately. [Aurora 2025 Form 10-K, financial statements](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm); [Aurora September 2026 Form 10-Q, statements of operations and cash flows pp. 5 and 8–9](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm)

The independently rebuilt discount factors are:

| P | Factor | P | Factor |
|---:|---:|---:|---:|
| 1 | 1.092900 | 6 | 1.704051 |
| 2 | 1.194430 | 7 | 1.862357 |
| 3 | 1.305393 | 8 | 2.035370 |
| 4 | 1.426664 | 9 | 2.224456 |
| 5 | 1.559201 | 10 | 2.431108 |

Before applying corrections, the independent calculation reproduced every original DCF:

| Outcome | Explicit PV | Terminal PV | Unfloored equity | Reported value |
|---|---:|---:|---:|---:|
| O1 | $3,619.767 | $7,174.097 | $10,827.864 | $4.8963 |
| O2 | (1,668.668) | 744.156 | (890.512) | $0 |
| O3 | (1,340.432) | 0 | (1,306.432) | $0 |
| O4 | (1,286.301) | 0 | (1,252.301) | $0 |

Thus R1 is the only reproduced formula error in the original DCF arithmetic.

### Period 1 retest

The latest-quarter annualized run rate is $12 million revenue, negative 166.7% gross margin, $144 million capex and $24 million D&A. The P1-equivalent management targets are more than $173.203 million revenue and approximately $179.159 million capex.

| Outcome | Revenue | Vs. target | Gross margin | Capex | D&A | Result |
|---|---:|---:|---:|---:|---:|---|
| O1 | $190.3 | +9.9% | 0% | $179.0 | $35 | Conditional but supported inside O1 |
| O2 | 138.8 | −19.8% | −20% | 179.0 | 30 | Conditional slower-ramp path |
| O3 | 61.7 | −64.4% | −20% | 80.0 | 25 | Consistent with retrenchment |
| O4 | 36.0 reference | −79.2% | −100% | 80.0 | 25 | Pre-event reference only |

These remain large scenario judgments, but the model disclosed and justified each departure. No additional correction is supported. Management reported $3 million Q3 revenue, $36 million capex, approximately $250 million Q4 cash use, approximately $9 million FY2026 revenue guidance and more than 1,000 trucks targeted for end-2027. [Aurora Q3 2026 shareholder letter, pp. 12–13](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm)

### Corrected O1 schedule

P1–P4 are unchanged. The corrected margin and capex fade begins in P5.

| P | End date | Revenue | GM | EBIT | Cash tax | Net income | D&A | Capex | WC | Owner cash | End IC | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | $190.3 | 0.0% | $(980.0) | $0.0 | $(980.0) | $35.0 | $179.0 | $3.7 | **$(1,127.7)** | $1,932.7 | $(1,031.8) |
| 2 | 2028-11-09 | 1,000.0 | 30.0% | (720.0) | 0.0 | (720.0) | 70.0 | 50.0 | 16.2 | **(716.2)** | 1,928.9 | (599.6) |
| 3 | 2029-11-09 | 2,600.0 | 45.0% | 120.0 | 5.0 | 115.0 | 90.0 | 40.0 | 32.0 | **133.0** | 1,910.9 | 101.9 |
| 4 | 2030-11-09 | 5,000.0 | 45.0% | 1,050.0 | 44.1 | 1,005.9 | 100.0 | 50.0 | 48.0 | **1,007.9** | 1,908.9 | 706.5 |
| 5 | 2031-11-09 | 5,650.0 | 41.44% | 1,131.3 | 47.5 | 1,083.8 | 105.0 | 340.2 | 13.0 | **835.6** | 2,157.0 | 535.9 |
| 6 | 2032-11-09 | 5,950.0 | 37.88% | 1,028.7 | 43.2 | 985.5 | 110.0 | 218.5 | 6.0 | **871.0** | 2,271.5 | 511.1 |
| 7 | 2033-11-09 | 6,100.0 | 34.32% | 863.3 | 36.3 | 827.0 | 115.0 | 169.3 | 3.0 | **769.8** | 2,328.8 | 413.3 |
| 8 | 2034-11-09 | 6,250.0 | 30.75% | 687.2 | 28.9 | 658.3 | 120.0 | 174.3 | 3.0 | **601.0** | 2,386.1 | 295.3 |
| 9 | 2035-11-09 | 6,350.0 | 27.19% | 486.8 | 20.4 | 466.3 | 125.0 | 161.2 | 2.0 | **428.2** | 2,424.3 | 192.5 |
| 10 | 2036-11-09 | 6,500.0 | 23.63% | 286.1 | 40.3 | 245.8 | 130.0 | 184.3 | 3.0 | **188.5** | 2,481.5 | 77.5 |

The corrected P10 owner-cash margin is **2.90%**, not the former 18%–27% range. This prominently contradicts the earlier O1 economic description; the DaaS platform mechanism remains, but competitive erosion removes the unsupported rent.

Corrected terminal:

| Terminal item | Amount |
|---|---:|
| Revenue | $6,630.000 |
| Gross margin | 23.632% |
| Normalized NOPAT | $230.533 |
| P10 invested capital | $2,481.518 |
| Terminal NOPAT / P10 IC | **9.29%** |
| D&A | $132.600 |
| Capex | $179.630 |
| WC investment | $2.600 |
| Net investment | $49.630 |
| Reinvestment rate | 21.529% |
| Implied return on new capital | **9.29%** |
| Terminal owner cash | **$180.903** |
| Terminal value | **$2,481.518** |
| PV terminal value | **$1,020.735** |
| PV explicit owner cash | **$1,202.606** |
| Excess assets | **$0** |
| Equity value | **$2,223.342** |
| Corrected diluted shares | **2,134.447857m** |
| O1 per share | **$1.0416** |

### Other outcome recomputations

- **O2:** Correct terminal reinvestment is $35.989 million and terminal-value PV is $740.174 million. After removing excess assets, unfloored equity is negative $928.494 million, or negative $0.4350 per share. Reported value remains $0.
- **O3:** Explicit PV is negative $1,340.432 million. There is no continuing terminal value. Reported value remains $0; unfloored value is negative $0.6280 per share.
- **O4:** Pre-event funding PV is negative $1,286.301 million. With zero recovery and no excess assets, reported value remains $0; unfloored value is negative $0.6026 per share.

The invested-capital rolls reconcile exactly to opening capital plus cumulative net investment. The models are economic invested-capital statements rather than full GAAP balance sheets, but every reported balance and valuation total adds with zero residual.

The probability total remains exactly 1.00. O1 continues to pass its platform tests in P3–P4; O2 never reaches two qualifying repeat fleets; O3 triggers retreat in P2; and O4 triggers financing failure in P2.

The complete PowerShell reproduction is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261109T213917Z-1d91/workings/04-refute-recompute.ps1).

No post-valuation filing or announcement was available: November 9 is itself the valuation date, and Aurora’s official release list still showed October 28 as its latest release when retrieved. [Aurora Investor Relations, Press Releases](https://ir.aurora.tech/news-events/press-releases)

## Corrected partition rule

At every period end from P1 on November 9, 2027 through P10 on November 9, 2036, and immediately on a terminal event:

1. Assign **O4 Capital Failure** upon a financing-driven bankruptcy, restructuring, receivership, liquidation or distressed sale.
2. Otherwise assign **O3 Technology Retreat** upon public discontinuance or indefinite suspension, or after two consecutive periods without a binding repeat-fleet deployment while materially downsizing to licensing, niche operation, asset sale or wind-down.
3. Otherwise assign **O1 DaaS Platform** if all ownership, paid-mile, two-repeat-fleet, scaled-OEM/hardware and positive-owner-cash tests first pass by P5 and persist for two period ends no later than P6.
4. Assign **O2 Hybrid Operator** to every remaining future, without the former additional material-L4 limitation.

O4 removes distressed futures first; O3 removes withdrawal; O1 requires every affirmative platform test; and O2 is now an unconditional residual. Cross-cutting safety, cyber, regulatory, macro, competition and supply shocks are assigned according to their consequence. The outcomes are therefore mutually exclusive and jointly exhaustive.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Terminal reinvestment used P10 rather than terminal-year NOPAT. Correct O1 investment is $346.954m, not $340.151m; O2 is $35.989m, not $35.283m. | Confirmed | Yes | O1 **−$0.0174 exact**; O2 reported $0.0000, unfloored **−$0.0018 exact**; weighted **−$0.0049 exact** |
| R2 | Assumption | O1 capitalized 50% GM and 54.75% total ROIC perpetually despite no demonstrated structural moat; patents lack disclosed expiry/benefit, AUMOVIO ends in 2031, and Volvo multi-sources virtual drivers. Fade GM and capital intensity to terminal ROIC=`r`. | Confirmed | Yes | O1 **−$3.8640 estimate**; weighted **−$1.0819 estimate** |
| R3 | Assumption | The $23m earnout derivative liability was treated as operating while five million earnout shares were also included in dilution. Correct opening operating IC is $1,785m. | Confirmed | Yes | O1 **+$0.0058 estimate**; weighted **+$0.0016 estimate** |
| R4 | Assumption | The model excluded $108.696m of guided pre-valuation cash use from P1 but retained $34m of September excess assets. Positive valuation-date excess cannot be supported. | Partly confirmed | Yes | O1 **−$0.0154 estimate**; O2–O4 reported $0, unfloored **−$0.0154 each**; weighted **−$0.0043 estimate** |
| R5 | Calculation error | Seventy-seven million options were added gross without exercise proceeds or a dilutiveness test. Corrected O1 is below the $2.26 strike, so the options are excluded; shares become 2,134.447857m. | Confirmed | Yes | O1 **+$0.0363 exact conditional on corrected value**; weighted **+$0.0102 exact** |
| R6 | Assumption | O2’s “material L4 through P10” limitation left a solvent P10 transition future unassigned. Make O2 the unconditional residual after O4/O3/O1. | Confirmed | Yes | O1–O4 and weighted value **$0.0000** |
| R7 | Assumption | The $2.688bn NOL is dated December 2025, not November 2026. 2026 taxable loss and Section 382 availability are undisclosed. | Partly confirmed | No | Likely upward, but cannot be computed without the 2026 tax NOL and ownership-limit study |
| R8 | Assumption | O4 zero recovery may be conservative, but no failure-date asset realizations or priority claims are disclosed. | Unresolved | No | Cannot be computed from current primary evidence |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 DaaS Platform | $4.8963 | **$1.0416** |
| O2 Hybrid Operator | $0.0000 | **$0.0000** (unfloored −$0.4350) |
| O3 Technology Retreat | $0.0000 | **$0.0000** (unfloored −$0.6280) |
| O4 Capital Failure | $0.0000 | **$0.0000** (unfloored −$0.6026) |
| Probability-weighted value | $1.3710 | **$0.2917** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | DaaS Platform | 28% | **$1.04** |
| O2 | Hybrid Operator | 37% | **$0.00** |
| O3 | Technology Retreat | 25% | **$0.00** |
| O4 | Capital Failure | 10% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$0.29** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1; O2 | 28% → 28%; 37% → 37% | O1 $4.8963 → $4.8789; O2 $0 → $0 |
| R2 | O1 | 28% → 28% | $4.8789 → $1.0149 |
| R3 | O1 | 28% → 28% | $1.0149 → $1.0208 |
| R4 | O1 | 28% → 28% | $1.0208 → $1.0054 |
| R5 | O1 | 28% → 28% | $1.0054 → $1.0416 |
| R6 | O2; O3 | 37% → 37%; 25% → 25% | $0 → $0; $0 → $0 |