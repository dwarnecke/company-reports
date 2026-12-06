# Albemarle Corporation — Refute stage

The corrected probability-weighted scenario value is **$120.99 per share**, up **$6.01** from the modeled $114.98. Two reproduced errors drive the change:

- Segment adjusted EBITDA already deducts noncontrolling interests, but the model deducted NCI again. Correcting that adds **$6.63** to weighted value.
- The model missed one preferred dividend and failed to update September cash for the common dividend paid before the valuation date. Correcting those timing items removes **$0.62**.

No outcome probability changed. All online sources were retrieved November 14, 2026, approximately 22:50–23:13 CST. Filing page references are the printed filing pages. Figures are labeled as sourced facts, derived amounts or judgments.

## Findings

### 1. NCI was deducted twice

This is a reproduced calculation error.

Albemarle’s segment measure is already attributable after the JBC noncontrolling claim. In Q3 2026, the Specialties segment calculation includes **$(19.913) million of net income attributable to NCI before arriving at $98.729 million of segment adjusted EBITDA**. The nine-month table similarly includes $(49.051) million before arriving at $292.578 million. The ensuing consolidated reconciliation begins with total segment adjusted EBITDA and does not subtract NCI again. [Albemarle, September 2026 Form 10-Q, Note 18, pp. 29–30](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

The model used Specialties margins calibrated to that reported measure—approximately 20%–24%—and then separately subtracted 4.5% of Specialties revenue as NCI below EBITDA. Removing that duplicate charge increases the values as follows:

| Outcome | Exact per-share correction |
|---|---:|
| O1 | +$6.770149 |
| O2 | +$7.440207 |
| O3 | +$6.321596 |
| O4 | +$4.812261 |
| O5 | $0.000000 |
| Probability-weighted | **+$6.632013** |

The correction changes common net income and owner cash but not consolidated EBITDA, NOPAT, reinvestment or invested capital.

### 2. Two valuation-date dividend claims were omitted

This is a reproduced calculation and timing error.

The September 30 balance sheet contains **$1,845.999 million cash** and **$62.134 million dividends payable**. [Form 10-Q, balance sheet, p. 6](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

Two adjustments are required:

- The $0.41 common dividend declared in July was **paid October 1, 2026**, before the November 14 valuation date. The statement of equity gives the associated amount as **$48.383 million**. That cash belonged to shareholders of record September 11, not purchasers at the valuation date, so excess assets decline from $1,372.772 million to **$1,324.389 million**.
- Preferred dividends were payable December 1, 2026 and March 1, 2027 before mandatory conversion. At 2.299769 million preferred shares and $18.125 per share, each payment is approximately **$41.683 million**. The model included only the March payment and incorrectly treated the December payment as covered by Q3 common income. A historical EPS numerator deduction does not eliminate the future cash claim in a forward DCF. Period 1 must therefore contain **$83.366 million** of preferred dividends. [Form 10-Q, Note 9, p. 17, and Note 13, p. 22](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

Using the model’s required annual-end cash timing, the exact solvent-outcome effect is:

\[
-\frac{48.383+41.683/(1.0956)}{137.136849}
=-\$0.630238\text{ per share}.
\]

O5 remains zero after its common-equity floor. The weighted effect is **−$0.623935**.

The January 2027 common dividend is not separately deducted: it is a distribution of forecast owner cash to holders after the valuation date, consistent with the policy’s treatment of common dividends.

### 3. O4’s wording overlapped the other solvent outcomes

This is a confirmed outcome-definition defect, applied without changing probability or value.

O4 previously included a condition that Albemarle “lacks a credible path beyond 2043.” But the existing Salar right ends at quota exhaustion or January 1, 2044, and the O1 and O2 terminal schedules already remove the current Salar economics by 2044. Mere absence of a post-2043 renewal therefore could classify the same path as both O1/O2 and O4. [Albemarle, Salar de Atacama Technical Report Summary, §§3 and 19](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/ex963salardeatacama2025t.htm).

O4 is redefined as:

> Absent a restructuring, an actual material loss, early curtailment or binding economic restriction on Chilean/JV resource access or a material bromine profit pool becomes effective during the explicit forecast. Ordinary operation through the existing Salar term followed by expiry in 2044 remains within O1–O3.

**Resolved by:** an effective pumping or quota order, adverse permit decision, enforceable JV amendment or loss of access, final product restriction with material lost sales, or a disclosed replacement-capacity commitment caused by such an event.

This is a drafting correction. O4’s modeled representative event still occurs in period 3, and its 7% probability rationale was based on a material company-specific loss rather than ordinary 2044 expiry. Probability and value therefore remain unchanged.

### 4. O2’s post-2044 capital return remains a large unresolved judgment

This objection is not applied.

The corrected O2 terminal path produces **20.53% NOPAT on opening invested capital**, versus the 9.56% hurdle. Albemarle’s 49% Greenbushes and 50% Wodgina interests, high-grade reserves and installed infrastructure are existing barriers, so the cornered-resource moat classification is not disproven. [Albemarle, 2025 Form 10-K, Item 2, pp. 33–44](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm).

Nevertheless, the filing does not establish that those resources can support a consolidated 20.53% incremental return indefinitely. As a non-applied sensitivity, enforcing the model script’s otherwise unused 10.5% post-2044 return input requires a 19.385% post-right EBITDA margin instead of 32%. That would reduce corrected O2 from $274.73 to **$223.40**, an estimated **−$51.34** for O2 and **−$12.32** on a probability-weighted basis.

It is not applied because primary evidence supports the resource barrier but does not establish either 20.53% or 10.5% as the correct terminal return. A valuation result cannot select the assumption.

The JBC resource does not provide perpetual support: its concession and guaranteed brine supply end in 2058. [Albemarle, JBC Technical Report Summary, §§3 and 19](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/ex965jbc2025trs.htm). Any post-2058 excess return in O2 must therefore rest on the Energy Storage hard-rock resource position, not JBC.

### 5. Period 1 is algebraically consistent but not independently constructed

This weakness is unresolved and not applied.

For O1–O4, the model first selected period-1 figures and then solved calendar-2027 revenue, margin, capex, D&A and volume so that 47 days of Q4 2026 plus 318 days of 2027 reproduced those chosen figures. The arithmetic is correct, but this is not independent corroboration of period 1.

Management supplied a 240–260 kt 2027 Energy Storage volume indication and said capex should rise modestly, but it did not file complete 2027 revenue, margin, capex or D&A guidance. Consequently, no evidence-supported replacement schedule can yet be calculated. The effect is indeterminate until full 2027 guidance or quarterly operating results become available.

The required comparisons remain directionally reasonable:

- O1 and O4 are close to the approximately $20/kg company scenario.
- O2’s higher revenue and capex follow its resource-squeeze mechanism.
- O3’s lower revenue follows its $11/kg representative price.
- O5 is intentionally outside ordinary guidance because funding failure defines the outcome.

### 6. The suspected terminal-value and discounting errors were rejected

The independent recurrence reproduced the published uncorrected values to less than half a cent.

For O1 and O2, the terminal calculation contains eight explicit annual receipts through November 2044, followed by a perpetuity beginning with the next receipt. It does not capitalize the eighth receipt twice. Independently calculated post-fade owner cash grows exactly 2.5%.

O3 and O4 likewise use the first post-period-10 owner-cash receipt in their Gordon values. All operating balance sheets balance, all owner-cash bridges add exactly, and debt remains at the specified share of invested capital.

## Corrections and verification

### Rate, shares and financing

The rate was correct:

\[
r=5.15\%+4.41\%=9.56\%.
\]

The Treasury figure is the November 13, 2026 nominal 10-year par yield in the 10-year column. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). The ERP is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP. [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The diluted count remains **137.136849 million**: 118.009849 million cover-page common shares plus 18.591 million assumed mandatory-conversion shares and 0.536 million incremental stock-plan shares. The eventual preferred conversion can range with the prescribed VWAP, so this remains the best filing-supported estimate rather than a known final count. [Form 10-Q, cover and Note 13, p. 22](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

`L` remains:

\[
L=\frac{\$1{,}881.352m}{\$10{,}828.609m}
=17.373903\%.
\]

The October common dividend changes valuation-date excess assets, not the policy’s latest-balance-sheet financing share.

### Independently recomputed TTM baseline

Amounts are USD millions. The three filing figures are sourced facts; the TTM figures are derived.

| Line | FY2025 | Current YTD | Prior-year YTD | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 5,142.733 | 4,725.141 | 3,714.702 | **6,153.172** |
| Net income attributable to common | (677.378) | 970.747 | (221.512) | **514.881** |
| D&A | 658.678 | 482.010 | 494.968 | **645.720** |
| Capex | 589.801 | 250.781 | 434.416 | **406.166** |
| Working-capital investment | (355.085) | 135.859 | (46.478) | **(172.748)** |
| Net borrowing | (454.665) | (1,291.593) | (13.309) | **(1,732.949)** |

Sources: [Albemarle 2025 Form 10-K, financial statements pp. 88–92](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm) and [September 2026 Form 10-Q, financial statements pp. 4–9](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

The policy bridge independently reproduces:

\[
514.881+645.720-406.166-(-172.748)-1{,}732.949
=\mathbf{-805.766}.
\]

### Corrected period-1 owner-cash bridges

These include both remaining preferred dividends and no separate NCI subtraction. Amounts are derived USD millions.

| Outcome | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,261.374 | 650.000 | 390.000 | (26.590) | — | (49.792) | **1,498.172** |
| O2 | 2,723.361 | 700.000 | 600.000 | 344.980 | — | 42.563 | **2,520.944** |
| O3 | 116.287 | 650.000 | 300.000 | (300.645) | — | (113.042) | **653.889** |
| O4 | 1,060.655 | 670.000 | 400.000 | (27.445) | — | (51.678) | **1,306.422** |

For example, O1 is:

\[
1{,}261.374+650-390-(-26.590)-49.792
=1{,}498.172.
\]

### Terminal and operating-balance-sheet checks

The NCI correction does not change NOPAT or invested capital because those measures derive from the already-attributable segment EBITDA used by the model.

| Outcome | Terminal year represented | Revenue | EBITDA margin | D&A | Capex | WC investment | Net investment | NOPAT | NOPAT/opening IC |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | Post-Salar, 2044 | 10,519.934 | 24.00% | 901.618 | 1,213.838 | 30.790 | 343.010 | 1,266.070 | **9.23%** |
| O2 | Post-Salar, 2044 | 18,914.487 | 32.00% | 1,169.667 | 1,562.855 | 64.586 | 457.774 | 3,759.886 | **20.53%** |
| O3 | 2037 | 5,108.190 | 18.50% | 533.000 | 763.162 | 12.459 | 242.621 | 329.624 | **3.40%** |
| O4 | 2037 | 6,001.068 | 20.10% | 561.000 | 774.825 | 14.120 | 227.945 | 528.837 | **4.64%** |

Derived checks:

- Terminal owner-cash growth is exactly 2.5% for O1–O3 and 2.0% for O4.
- Maximum operating-balance-sheet identity error: **$0.000000 million**.
- Maximum owner-cash bridge error: **$0.000000 million**.
- Probability total: **1.000000000**.
- The original values were independently reproduced as $94.396206, $267.923698, $19.012496 and $33.173317 before corrections.

The model’s pre-fade ratio-hold tests also produced no arithmetic contradiction: $104.32 for O1, $307.58 for O2, $16.89 for O3 and $15.12 for O4. They remain sensitivities, not adopted paths.

### Competitive advantages

No research-stage moat is reclassified:

- Salar remains a present cornered-resource barrier with an explicit 2044 end; its excess economics are removed from the terminal path.
- Greenbushes and Wodgina remain existing cornered-resource barriers through ownership, reserves, mining rights and installed infrastructure. JV partner power, rival supply, substitution and asset-sale risk remain erosion channels.
- Lithium LTAs and the prepaid contract remain time-boxed contractual lock-in rather than structural perpetual moats.
- Magnolia and JBC remain present bromine-resource barriers, but JBC cannot support returns beyond its 2058 concession.
- Product quality, scale, market growth, R&D claims, liquidity and government support remain correctly classified as non-moats.

Recent employee commentary continued to allege weak project execution and capital allocation. That was treated only as an outside lead. The primary filings already document conversion-asset impairments and restructuring, and those facts were already incorporated in O1/O3 probabilities and capex paths; they do not support an additional probability or value adjustment.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | Reported Specialties adjusted EBITDA already includes the JBC NCI deduction; the model subtracted another 4.5% of Specialties revenue. Remove the second deduction. Form 10-Q Note 18, pp. 29–30. | **Confirmed** | **Yes** | O1 **+$6.77**; O2 **+$7.44**; O3 **+$6.32**; O4 **+$4.81**; O5 $0.00; weighted **+$6.63**, reproduced calculation |
| **R2** | Calculation error | Excess cash was not reduced for the $48.383m common dividend paid October 1, and only one of the two remaining $41.683m preferred dividends was included. Reduce excess assets to $1,324.389m and include $83.366m preferred dividends in period 1. Form 10-Q balance sheet p. 6 and Note 9 p. 17. | **Confirmed** | **Yes** | O1–O4 **−$0.63 each**; O5 $0.00 after floor; weighted **−$0.62**, reproduced calculation |
| **R3** | Assumption | O4’s “no credible path beyond 2043” condition overlapped O1/O2 because those outcomes already remove current Salar economics after the documented 2044 expiry. Restrict O4 to an early or economically effective rights loss during the explicit forecast. | **Confirmed** | **Yes** | O1–O5 and weighted value **$0.00**; definition only |
| **R4** | Assumption | O2’s post-2044 NOPAT/opening-IC return is 20.53%. Existing hard-rock resource rights support a moat, but primary evidence does not establish the return’s magnitude indefinitely. A 10.5% return sensitivity gives $223.40. | **Unresolved** | No | O2 **−$51.34 estimate**; weighted **−$12.32 estimate**; other outcomes $0.00 |
| **R5** | Assumption | Period-1 calendar-2027 components were algebraically solved to reproduce preselected P1 totals. Only the 240–260kt volume indication is independently supported; complete 2027 guidance is absent. | **Unresolved** | No | Cannot compute without independent 2027 revenue, margin, capex and D&A evidence |
| **R6** | Calculation error | Suspected terminal double counting, discounting and balance-sheet errors were independently tested. The explicit Salar tail and subsequent perpetuity do not overlap; all bridges and balance sheets add exactly. | **Rejected** | No | O1–O5 and weighted value **$0.00** |

## Workings

| Outcome | Modeled value | Independently recomputed corrected value |
|---|---:|---:|
| O1 | $94.40 | **$100.54** |
| O2 | $267.92 | **$274.73** |
| O3 | $19.01 | **$24.70** |
| O4 | $33.17 | **$37.36** |
| O5 | $0.00 | **$0.00** |
| **Probability-weighted** | **$114.98** | **$120.99** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Disciplined brownfields | 0.47 | **$100.54** |
| O2 | Resource squeeze | 0.24 | **$274.73** |
| O3 | Supply saturation | 0.21 | **$24.70** |
| O4 | License erosion | 0.07 | **$37.36** |
| O5 | Funding break | 0.01 | **$0.00** |
| **Probability-weighted scenario value** |  | **1.00** | **$120.99** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.47 → 0.47 | $94.40 → $101.17 |
| R1 | O2 | 0.24 → 0.24 | $267.92 → $275.36 |
| R1 | O3 | 0.21 → 0.21 | $19.01 → $25.33 |
| R1 | O4 | 0.07 → 0.07 | $33.17 → $37.99 |
| R2 | O1 | 0.47 → 0.47 | $101.17 → $100.54 |
| R2 | O2 | 0.24 → 0.24 | $275.36 → $274.73 |
| R2 | O3 | 0.21 → 0.21 | $25.33 → $24.70 |
| R2 | O4 | 0.07 → 0.07 | $37.99 → $37.36 |
| R2 | O5 | 0.01 → 0.01 | $0.00 → $0.00 |
| R3 | O4 | 0.07 → 0.07 | $37.36 → $37.36 |