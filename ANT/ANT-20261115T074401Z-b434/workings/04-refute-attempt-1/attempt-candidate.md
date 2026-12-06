# Anthropic (proposed Nasdaq: ANT) — Refute

The corrected probability-weighted value is **$40.3743 per share**, versus the model’s $36.7632. Three findings were applied:

- Missing IPO proceeds: **+$4.2637** weighted.
- Missing IPO-triggered SBC expense: **−$0.6504** weighted.
- O4 lease-debt repayments: **−$0.0022** weighted.

Net correction: **+$3.6112 per share**. Outcome probabilities remain unchanged.

All web sources were retrieved November 15, 2026, approximately 02:45–02:56 CST. Filing amounts are sourced facts; recomputations and valuations are derived amounts; probabilities and unresolved assumption assessments are judgments. The complete reproducible audit is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261115T074401Z-b434/workings/04-refute-recompute.ps1).

## Findings and corrections

### R1 — IPO shares and IPO proceeds were treated inconsistently

**Confirmed calculation error; applied.**

The model divided equity value by the conditional post-offering diluted share count but used Anthropic’s actual September 30, 2026 balance sheet and excluded the related offering proceeds.

Anthropic’s pro-forma-as-adjusted balance sheet reports:

| $ millions | Actual September 30 | Pro forma as adjusted | Increment |
|---|---:|---:|---:|
| Cash and investments | 131,845 | 212,684 | **80,839** |
| Working capital | 129,349 | 210,172 | 80,823 |
| Total assets | 154,320 | 235,133 | 80,813 |

The same filing says the capitalization assumes 801.351 million IPO Class A shares and 351.351 million concurrent-placement Class N shares—the shares included in the model’s denominator—and estimates $84.6 billion of net offering proceeds before approximately $3.8 billion of RSU tax withholding. The $80.839 billion cash increment is therefore the cleanest internally reconciled amount.

Source: [Anthropic, PBC, Form S-1/A No. 2, Summary Financial Data pp. 28–29, Capitalization pp. 130–131, and Use of Proceeds p. 127, filed November 10, 2026](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

The corrected excess assets are therefore:

\[
\$212{,}684m-\$70{,}700m=\$141{,}984m
\]

The $70.7 billion minimum operating balance remains the model’s judgment. Adding the missing $80.839 billion increases per-share values as follows:

| Outcome | Before R1 | After R1 | Effect |
|---|---:|---:|---:|
| O1 Agent Standard | $86.7585 | $91.2463 | **+$4.4878** |
| O2 Multi-Model Utility | $23.8569 | $28.3447 | **+$4.4878** |
| O3 Capacity Overhang | $0.0000 | $3.8029 | **+$3.8029** |
| O4 Funding Restructuring | $0.0000 | $2.7459 | **+$2.7459** |
| Weighted | $36.7632 | $41.0269 | **+$4.2637** |

The smaller O3 and O4 effects reflect their original zero equity floors.

These corrected values remain conditional on the proposed offering closing substantially as described at the $74 midpoint. The filing states that each $1 change in IPO price changes net proceeds by approximately $793 million, or approximately $0.044 per modeled diluted share before considering changes to placement share issuance.

### R2 — The IPO-triggered SBC charge was omitted

**Confirmed assumption error; applied.**

The filing states that Anthropic had not yet recognized expense for modified RSUs with a liquidity condition and would recognize an estimated **$14.2 billion cumulative SBC charge when the offering is completed**. The model’s ordinary annual SBC ratios did not separately recognize this known transaction-triggered charge.

Because the prescribed owner-cash convention expenses SBC and does not add it back, the full $14.2 billion was added to period-one operating expense and net income. Taxes and federal NOL usage were then rerun through the ten-year schedules.

Source: [Anthropic, PBC, Form S-1/A No. 2, Critical Accounting Estimates pp. 187–188 and Capitalization pp. 130–131](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

| Outcome | After R1 | After R2 | Effect |
|---|---:|---:|---:|
| O1 | $91.2463 | $90.6721 | **−$0.5743** |
| O2 | $28.3447 | $27.6821 | **−$0.6627** |
| O3 | $3.8029 | $3.0834 | **−$0.7195** |
| O4 | $2.7459 | $2.0264 | **−$0.7195** |
| Weighted | $41.0269 | $40.3765 | **−$0.6504** |

The filing also reports approximately $24.1 billion of unrecognized compensation expected over a roughly two-year weighted-average period. Ordinary forecast SBC partly captures that continuing expense, but the filing does not provide a sufficiently detailed vesting schedule to replace the modeled SBC ratios exactly. This remains an uncertainty, not another quantified correction.

### R3 — O4 assumed no new lending but no debt repayment

**Confirmed calculation error; applied.**

O4 specified no new lending, yet held $1.674 billion of finance-lease debt constant and charged interest on it. “No new lending” requires repayments to appear as negative net borrowing.

The filing reports a 4.8-year weighted-average remaining finance-lease term, a 6.6% discount rate, and undiscounted payments of $121 million in 2026, $438 million in 2027, $422 million in 2028, $406 million in 2029, $390 million in 2030 and $173 million thereafter.

Source: [Anthropic, PBC, Form S-1/A No. 2, Note 7—Leases, pp. F-35–F-36](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

Allocating the calendar-year payments uniformly across the model’s valuation-year periods produces:

| Period | Gross payment | Interest | Principal/net borrowing | Closing debt |
|---|---:|---:|---:|---:|
| 1 | 443.300 | 110.484 | **−332.816** | 1,341.184 |
| 2 | 424.016 | 88.518 | **−335.498** | 1,005.686 |
| 3 | 408.016 | 66.375 | **−341.641** | 664.045 |

Amounts are $ millions. Later payments complete the amortization. The allocation within calendar years is an estimate, but the direction and material presence of repayments are not.

This lowers O4 from $2.0264 to **$1.9825 per share**, a $0.0439 effect; weighted effect **−$0.0022**.

### R4 — O4 combined failed offering and post-offering shares

**Confirmed assumption defect; applied to the outcome definition.**

O4 previously allowed failure or delay of the IPO while its valuation used post-offering shares. That was internally inconsistent.

O4 is corrected to assume that the IPO and concurrent placement close, followed by the modeled demand shortfall and later failure of conditional partner or project financing. This retains the distinct restructuring mechanism while making its capital structure consistent with R1.

The later financing risk remains supported by the filing: roughly $77 billion of potential partner funding is undrawn and conditional; Broadcom draws require revenue growth, minimum liquidity and lease performance; termination and cross-default provisions can accelerate obligations.

Source: [Anthropic, PBC, Form S-1/A No. 2, Contractual Obligations and Partner Financing pp. 174–177; Credit Facilities Note](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

R4 has no separate valuation effect because R1 already applies the associated offering cash. Its 5% probability is unchanged.

### R5 — O1 terminal excess returns rely on outcome-dependent moats

**Unresolved; not applied.**

O1 assumes a 12% terminal return on new capital against a 9.56% hurdle. Research identified no structural moat; it classified Anthropic’s IP controls and proprietary evaluation/task portfolio as outcome-dependent moats.

The current barriers are real: Anthropic reports 40 issued U.S. patents, 26 foreign patents and trade-secret controls, and says its installed task portfolio is difficult for competitors to observe and reproduce. But the same filing says patent claims may be narrow, challenged, invalidated, circumvented or independently recreated.

Source: [Anthropic, PBC, Form S-1/A No. 2, Task Portfolio discussion pp. 218–219; Intellectual Property pp. 224–225; IP Risk Factors](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

The moat classification remains “outcome-dependent, whole company.” Evidence does not establish that it must disappear by 2036, so the assumption is not proven wrong. Capping terminal return on new capital at `r` would reduce O1 by an estimated **$7.1741 per share** and the weighted value by **$2.1522**, but this sensitivity is not applied.

### R6 — Initial Public Benefit shares should remain in the denominator

**Rejected; not applied.**

About 846.841 million Class N shares are legally outstanding but held by a wholly owned Initial Public Benefit entity and are not accounting shares outstanding while held there. The entity can later transfer, donate or sell them.

Source: [Anthropic, PBC, Form S-1/A No. 2, Capitalization and Initial Public Benefit discussion pp. 133 and 151–152](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

Because these shares represent an economic dilution mechanism available for future issuance, retaining them in the fully diluted count is conservative and appropriate. Excluding them would be an upper-bound sensitivity, not a correction: approximately +$4.2800 for O1, +$1.1769 for O2 and +$1.8136 weighted using the original model’s values and floors.

### R7 — Additional tax attributes were omitted

**Unresolved; not applied.**

The model used $8.2 billion of federal NOLs but omitted approximately $4.2 billion of state NOLs, $85 million of Irish NOLs, $656 million of federal R&D credits and $343 million of California credits.

The filing also states that utilization may be restricted under Section 382, its limitation analysis had not been updated since 2023, and a full valuation allowance remains recorded.

Source: [Anthropic, PBC, Form S-1/A No. 2, Note 11—Income Taxes, pp. F-52–F-54](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

The omission may bias value downward, but its effect cannot be established without jurisdictional taxable-income schedules and applicable annual limitation amounts. No correction is made.

## Independent baseline verification

The trailing-twelve-month baseline was independently reproduced from the annual and interim statements:

| $ millions | FY2025 | 9M2026 | 9M2025 | TTM derived |
|---|---:|---:|---:|---:|
| Revenue | 4,585 | 33,242 | 2,545 | **35,282** |
| Net income attributable to common | −41,965 | −104,039 | −25,107 | **−120,897** |
| D&A | 40 | 250 | 24 | **266** |
| Cash capex | 131 | 925 | 111 | **945** |
| Working-capital cash effect | 3,270 | 427 | 2,364 | **1,333** |
| SBC | 1,158 | 3,255 | 584 | **3,829** |

Source: [Anthropic, PBC, Form S-1/A No. 2, Statements of Operations and Cash Flows pp. F-7–F-13](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

The normalized owner-cash bridge also reproduces:

\[
\begin{aligned}
\text{Normalized NI}
&=-120{,}897+108{,}525+10{,}277\\
&=-2{,}095\\
\text{Owner cash}
&=-2{,}095+266-3{,}057-(-1{,}333)-1{,}958+1{,}671\\
&=\mathbf{-3{,}840}
\end{aligned}
\]

Here $3.057 billion is expanded capex, including finance-lease asset additions and capitalized software; $1.958 billion is partner prepayment reinvestment; and $1.671 billion is net finance-lease borrowing. No baseline arithmetic error was found.

## Corrected period-one economics

The $14.2 billion offering-triggered charge changes period-one income and owner cash but not revenue, capex, D&A or operating-balance-sheet investment.

| $ millions except margin | O1 | O2 | O3 | O4 |
|---|---:|---:|---:|---:|
| Revenue | 115,084.932 | 97,605.479 | 80,126.027 | 71,386.301 |
| Original modeled margin | 14.50% | 6.00% | −8.00% | −19.00% |
| Corrected margin after catch-up SBC | **2.161%** | **−8.548%** | **−25.722%** | **−38.892%** |
| Ordinary SBC memo | 9,206.795 | 8,784.493 | 8,012.603 | 7,138.630 |
| Additional catch-up SBC | 14,200.000 | 14,200.000 | 14,200.000 | 14,200.000 |
| Cash tax | 1,250.676 | 976.055 | 801.260 | 713.863 |
| Capex | 13,810.192 | 9,760.548 | 9,615.123 | 8,566.356 |
| D&A | 2,491.524 | 1,985.318 | 1,967.140 | 1,836.045 |
| Corrected owner cash | **−9,532.083** | **−17,917.847** | **−33,977.050** | **−39,665.461** |

The October 31 annualized revenue run rate was $81 billion, but Anthropic explicitly says this metric is neither GAAP revenue nor a forecast. Q3 revenue was $16.956 billion, with a $567 million operating loss before the unrecognized IPO-triggered expense.

Source: [Anthropic, PBC, Form S-1/A No. 2, Annualized Revenue Run Rate pp. 70–72 and Quarterly Results pp. 164–168](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

## Checks that held

- **Discount rate:** Treasury’s November 13, 2026 ten-year nominal par yield was 5.15%; Damodaran’s November 1, 2026 trailing-twelve-month adjusted-payout implied ERP was 4.41%. Their unrounded decimal sum remains `r = 0.0956`. Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Aswath Damodaran, Implied Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- **Diluted shares:** 18,012.993379 million remains the appropriate conditional post-offering economic count.
- **Original valuation arithmetic:** Every original outcome value, discount factor, terminal value and weighted total reproduced.
- **Probability sum:** exactly 1.000000000.
- **Balance sheets:** invested-capital roll-forwards and debt-share tests had zero recomputation difference.
- **No-borrowing sensitivities:** O1 $86.0822, O2 $23.5840, O3 and O4 $0 under the original cash convention; reproduced.
- **Pre-fade-ratio sensitivities:** O1 $67.3097, O2 $19.1754, O3 and O4 $0; reproduced.
- **Rate sensitivities:** at `r−100 bp`, O1 $108.6479 and O2 $29.5397; at `r+100 bp`, O1 $71.5547 and O2 $19.9180; reproduced.
- **Latest evidence:** SEC submissions show no substantive filing after the November 10 S-1/A through the November 15 valuation date; subsequent November 12 filings were free-writing prospectuses rather than updated financial statements. Source: [SEC, Anthropic PBC submissions history](https://data.sec.gov/submissions/CIK0002130357.json).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The model used post-offering shares but excluded the related cash. [S-1/A pp. 28–29 and 127–131](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm) reconciles cash from $131.845bn to $212.684bn, a missing $80.839bn. Add it to excess assets. | Confirmed | Yes | O1 +$4.4878; O2 +$4.4878; O3 +$3.8029; O4 +$2.7459; weighted **+$4.2637**, exact within the model |
| R2 | Assumption | [S-1/A pp. 130–131 and 187–188](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm) requires an estimated $14.2bn cumulative IPO-triggered SBC charge. Expense it in period one and rerun taxes/NOLs. | Confirmed | Yes | O1 −$0.5743; O2 −$0.6627; O3 −$0.7195; O4 −$0.7195; weighted **−$0.6504**, exact within the model |
| R3 | Calculation error | O4 assumed no new lending but held finance-lease debt constant. [S-1/A Note 7, pp. F-35–F-36](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm) reports scheduled lease maturities; record principal repayments as negative borrowing. | Confirmed | Yes | O1 $0; O2 $0; O3 $0; O4 **−$0.0439**; weighted **−$0.0022**, estimate because calendar maturities were allocated across valuation-year periods |
| R4 | Assumption | O4 allowed offering failure while using post-offering shares. Correct O4 to assume offering close followed by later partner-financing failure; [S-1/A pp. 174–177](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm) supports conditional funding and cross-default risk. | Confirmed | Yes | O1/O2/O3/O4 and weighted **$0** separately; R1 carries the financial effect |
| R5 | Assumption | O1 terminal RONIC of 12% exceeds `r=9.56%` and relies on outcome-dependent IP/data barriers. [S-1/A pp. 218–225 and IP risks](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm) supports barriers but also challenge, design-around and imitation risk. Evidence does not settle durability through 2036. | Unresolved | No | O1 −$7.1741 estimate if RONIC is capped at `r`; O2/O3/O4 $0; weighted −$2.1522 estimate |
| R6 | Assumption | 846.841m Initial Public Benefit shares are legally outstanding and transferable even though not accounting-outstanding while held by the subsidiary. [S-1/A pp. 133 and 151–152](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm). Retain them in economic dilution. | Rejected | No | Standalone upper bound from excluding them: O1 +$4.2800; O2 +$1.1769; O3/O4 $0 under original floors; weighted +$1.8136 |
| R7 | Assumption | [S-1/A Note 11, pp. F-52–F-54](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm) reports omitted state/foreign NOLs and tax credits, but Section 382 limits and jurisdictional income are unavailable. | Unresolved | No | O1/O2/O3/O4 and weighted effects cannot be computed from disclosed data |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 Agent Standard | $86.7585 | $86.7585 |
| O2 Multi-Model Utility | $23.8569 | $23.8569 |
| O3 Capacity Overhang | $0.0000 | $0.0000 |
| O4 Funding Restructuring | $0.0000 | $0.0000 |
| Probability-weighted | **$36.7632** | **$36.7632** |

Original unfloored values were approximately −$0.6849 for O3 and −$1.7419 for O4. After corrections, the derived equity values are $1,633.275 billion for O1, $498.637 billion for O2, $55.540 billion for O3 and $35.710 billion for O4.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 30% → 30% | $86.7585 → $91.2463 |
| R1 | O2 | 45% → 45% | $23.8569 → $28.3447 |
| R1 | O3 | 20% → 20% | $0.0000 → $3.8029 |
| R1 | O4 | 5% → 5% | $0.0000 → $2.7459 |
| R2 | O1 | 30% → 30% | $91.2463 → $90.6721 |
| R2 | O2 | 45% → 45% | $28.3447 → $27.6821 |
| R2 | O3 | 20% → 20% | $3.8029 → $3.0834 |
| R2 | O4 | 5% → 5% | $2.7459 → $2.0264 |
| R3 | O4 | 5% → 5% | $2.0264 → $1.9825 |
| R4 | O4 | 5% → 5% | $1.9825 → $1.9825; outcome definition corrected |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agent Standard | 30% | **$90.6721** |
| O2 | Multi-Model Utility | 45% | **$27.6821** |
| O3 | Capacity Overhang | 20% | **$3.0834** |
| O4 | Funding Restructuring | 5% | **$1.9825** |
|  | **Probability-weighted scenario value** | **100%** | **$40.3743** |