# The Clorox Company — Stage 04 Refute

Valuation date: November 14, 2026. Monetary amounts are USD millions except per-share values. `F` denotes a sourced fact, `D` a derived amount, and `J` a judgment.

The corrected probability-weighted scenario value is **$76.27 per CLX share**, down **$0.53** from $76.80. One reproduced calculation error affected O1–O3: the Gordon terminal value grew interest expense at terminal growth even though forecast debt follows a different recursion. No evidence supported changing the five outcomes or their probabilities.

## Findings

### 1. Terminal debt and interest were valued inconsistently

The model correctly forecast:

\[
D_t=D_{t-1}+B_t,\qquad B_t=L\times\text{net investment}_t.
\]

It then valued all terminal owner cash as `owner cash₁₁/(r-g)`. That implicitly grows after-tax interest at `g`. Debt does not generally grow at `g`: new borrowing grows with terminal reinvestment, while the opening debt stock carries forward separately.

Let:

- \(D_{10}\) = period-10 debt;
- \(B_{11}\) = period-11 net borrowing;
- \(a=i(1-\tau)\) = after-tax terminal interest rate;
- terminal core owner cash = NOPAT less NCI and owner-funded reinvestment, before interest.

The corrected terminal value is:

\[
TV_{10}=
\frac{\text{core owner cash}_{11}}{r-g}
-a\left[
\frac{D_{10}}{r}
+\frac{B_{11}}{r(r-g)}
\right].
\]

The difference from the published formula is:

\[
\Delta TV_{10}
=
\frac{a(gD_{10}-B_{11})}{r(r-g)}.
\]

| Outcome | \(D_{10}\) | \(gD_{10}\) | \(B_{11}\) | Published TV | Correct TV | Per-share effect |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 5,463.9 | 136.6 | 169.7 | 18,507.1 | 18,333.1 | **($0.57)** |
| O2 | 5,410.8 | 108.2 | 154.7 | 12,745.2 | 12,507.3 | **($0.79)** |
| O3 | 4,916.6 | 24.6 | 34.9 | 5,416.9 | 5,366.2 | **($0.17)** |
| O4 | 4,726.1 | — | — | 3,683.0 | 3,683.0 | $0.00 |

This is a calculation error and is applied. The weighted effect is exactly **($0.53) per share** after rounding.

### 2. The reported “balance-sheet incremental return” mismatched investment timing

The model divided:

\[
NOPAT_{11}-NOPAT_{10}
\]

by period-11 net investment. Period-11 investment instead supports the transition from period 11 to period 12. On a stationary terminal path, the consistent calculation is:

\[
\frac{NOPAT_{12}-NOPAT_{11}}
{\text{net investment}_{11}}.
\]

That produces exactly the modeled terminal RONIC assumptions:

| Outcome | Published check | Correct timing check |
|---|---:|---:|
| O1 | 21.46% | **22.00%** |
| O2 | 14.71% | **15.00%** |
| O3 | 9.95% | **10.00%** |
| O4 | n.m. | n.m. |

This was a disclosure calculation error, not a valuation error, because the DCF already used 22%, 15%, and 10% in its reinvestment formulas.

### 3. Purell’s current barrier is evidenced, but “structural” durability was not

Clorox states that approximately 20 million installed dispensers drive recurring demand. GOJO’s manufacturer guidance also states that using non-Purell sanitizer in Purell-branded dispensing systems can violate labeling, drug, and trademark requirements. These documents support a current barrier and retained refill demand. [S6; S7]

They do not disclose placement-contract duration, refill retention, dispenser replacement cost, customer churn, compatible-system substitution, or evidence that the barrier will continue beyond period 10. The acquired customer-relationship asset’s 20-year accounting life is not itself a competitive barrier. [S3; S4]

The classification is therefore corrected:

- Segment: Health and Wellness.
- Bucket: switching costs and lock-in.
- Benefit: retained refill demand.
- Barrier: installed dispensing systems plus product-label and regulatory constraints.
- End condition: system replacement, compatible substitution, customer or distributor bargaining, regulation change, or demand depletion.
- Durability: **outcome-dependent**, holding in O1–O3 and failing in O4/O5 or when an end condition occurs.

No value changes because O1–O3 already assume that the dispenser mechanism survives; the correction removes the unsupported claim that it necessarily persists across every future.

### 4. Period-1 timing uses an unverified seasonal shortcut

Period 1 was calculated as:

\[
\frac{7.5}{9}(\text{FY2027}-Q1)
+\frac{4.5}{12}\text{FY2028}.
\]

That excludes October 1–November 14 revenue but assumes uniform monthly activity within each fiscal-year component. Clorox provides annual guidance, not the quarterly FY2027/FY2028 components needed to reproduce the prescribed stub-period construction. [S3; S5]

The shortcut exists, but the primary evidence does not establish its direction or amount. It remains an unapplied limitation rather than an arbitrary seasonal correction.

### 5. The working-capital opening date does not match the receipt start date

Income and operating receipts start November 14, but working-capital investment is measured from the September 30 balance. Consequently, period 1 implicitly includes the October 1–November 14 change in working capital even though the associated earnings and other cash flows are excluded.

No November 14 balance sheet exists. The mismatch is confirmed, but its signed effect cannot be established from primary evidence; replacing it with an invented balance would not improve the model.

### 6. O1 and O2 terminal RONIC remain judgments with thin direct evidence

GOJO generated $211 million of reported revenue and $6 million of Clorox-attributable earnings during its first three owned months. Clorox disclosed nearly $800 million of annual sales, approximately 20 million dispensers, and a target of at least $50 million of run-rate synergies, but not standalone EBITDA, placement cost, refill economics, working capital, capex, retention, or acquisition-cohort returns. [S4; S6]

Company-wide historical economic-profit returns are returns on the existing combined capital base, not evidence that incremental terminal investment will earn 22% or 15%. [S8]

Therefore:

- O3’s 10% terminal RONIC is only modestly above the 9.56% hurdle and is internally consistent with its surviving Purell condition.
- O1’s 22% and O2’s 15% are plausible outcome judgments, but primary evidence cannot independently verify them.
- There is no sourced alternative RONIC with which to correct them, so values and probabilities remain unchanged.

### 7. The operating balance sheet is an aggregate roll-forward

Debt and total invested capital reconcile exactly in every period, but the model does not separately forecast receivables, inventory, payables, PP&E, intangibles, and other operating balances. Thus the aggregate financing identity is verified, while line-item balance-sheet consistency cannot be independently tested.

This is an architecture limitation, not evidence that the reported values are wrong.

## Corrections and independent checks

### Rate, baseline, shares, and financing

The November 13, 2026 Treasury ten-year nominal par yield was 5.15%, the newest observation available on the Saturday valuation date. Damodaran’s November 1, 2026 trailing-12-month adjusted-payout ERP was 4.41%. [S1; S2]

\[
r=0.0515+0.0441=\mathbf{0.0956}.
\]

The rate was correct.

The filing-derived TTM baseline also reproduces:

| Line | FY2026 | Q1 FY2027 | Q1 FY2026 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 6,720 F | 1,905 F | 1,429 F | **7,196 D** |
| Net income attributable to Clorox | 587 F | 170 F | 80 F | **677 D** |
| D&A | 247 F | 74 F | 56 F | **265 D** |
| Capex | 207 F | 38 F | 36 F | **209 D** |
| Working-capital investment | (120) D | 74 D | 18 D | **(64) D** |
| SBC | 48 F | 9 F | 10 F | **47 D** |
| Net borrowing | 2,565 D | 89 D | 214 D | **2,440 D** |

Sources: FY2026 financial statements and cash-flow statement, and Q1 FY2027 financial statements and cash flows. [S3; S4]

Including $2,104 million of acquisition cash outflow and the $476 million Glad payment as other reinvestment:

\[
677+265-209-(-64)-2{,}104-476+2{,}440
=\mathbf{657}.
\]

This acquisition-inclusive TTM owner-cash bridge was correct.

Other constants also reproduce:

\[
\begin{aligned}
\text{Operating liabilities}
&=1{,}689+89+347+412+16=2{,}553,\\
\text{Invested capital}
&=7{,}832-34-2{,}553=5{,}245,\\
L&=5{,}158/5{,}245
=98.341277407\%.
\end{aligned}
\]

- Diluted shares: \(121.147396+0.408=\mathbf{121.555396}\) million D, using October 19 cover-page shares plus Q1 treasury-stock dilution. [S3]
- Excess assets: \(184-150=\mathbf{34}\) million D/J. The $150 million operating minimum remains a stated judgment.
- Opening operating working capital: \(745+774+228-1{,}689=\mathbf{58}\) million D.

### Period-1 tests

| Outcome | Revenue | Gross / adjusted EBIT margin | Capex | D&A | Owner cash |
|---|---:|---:|---:|---:|---:|
| O1 | 7,745.9 | 42.00% / 15.50% | 240.1 | 294.3 | 736.9 |
| O2 | 7,642.6 | 41.50% / 14.80% | 236.9 | 290.4 | 681.2 |
| O3 | 7,451.9 | 40.00% / 13.00% | 223.6 | 290.6 | 541.6 |
| O4 | 7,266.5 | 38.50% / 11.50% | 218.0 | 290.7 | 402.3 |

Primary anchors were:

- FY2027 revenue guidance midpoint: $7,627.2 million D.
- Q1 annualized revenue: $7,620 million D.
- Q1 gross margin: 40.42% D.
- Q1 adjusted EBIT margin: 14.91% D.
- Q1 annualized capex: $152 million D.
- Q1 annualized D&A: $296 million D.
- FY2027 tax guidance: approximately 23%. [S3; S5]

No period-1 revenue is more than 2% above guidance. Capex is 43%–58% above the Q1 annualized rate, but the five complete fiscal years show capex of approximately 3.0%–3.5% of revenue, making the unusually low Q1 run rate a weak annual anchor. [S4; S9]

O3 and O4 adjusted EBIT margins are respectively 12.8% and 22.9% below the Q1 run rate; these differences follow their defined brand-erosion and integration-strain mechanisms. No new evidence refuted those mechanisms.

### Schedule and bridge tests

| Outcome | Period-1 revenue | Period-1 owner cash | Period-10 revenue | Period-10 owner cash | Maximum owner-cash/financing error | Maximum IC roll error |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 7,745.9 | 736.9 | 10,403.2 | 1,275.9 | 0 | 0 |
| O2 | 7,642.6 | 681.2 | 9,106.0 | 946.4 | 0 | 0 |
| O3 | 7,451.9 | 541.6 | 7,346.6 | 488.8 | 0 | 0 |
| O4 | 7,266.5 | 402.3 | 6,971.0 | 352.1 | 0 | 0 |

For each period, the independent script recalculated:

\[
\text{Owner cash}
=NI_{\text{common}}+D\&A-\text{capex}-\Delta WC-\text{other reinvestment}+\text{net borrowing}.
\]

It also verified:

\[
\begin{aligned}
\text{Net borrowing}_t&=L\times\text{net investment}_t,\\
D_t&=D_{t-1}+\text{net borrowing}_t,\\
IC_t&=IC_{t-1}+\text{net investment}_t.
\end{aligned}
\]

All aggregate identities reconcile to full decimal precision. SBC remains expensed and is not added back.

### Corrected valuation

| Outcome | Explicit-period PV | Correct terminal value at period 10 | Correct terminal PV | Excess assets | Correct equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 6,272.6 | 18,333.1 | 7,357.3 | 34.0 | 13,663.9 | **$112.41** |
| O2 | 5,035.8 | 12,507.3 | 5,019.3 | 34.0 | 10,089.1 | **$83.00** |
| O3 | 3,299.4 | 5,366.2 | 2,153.5 | 34.0 | 5,486.9 | **$45.14** |
| O4 | 2,128.1 | 3,683.0 | 1,478.0 | 34.0 | 3,640.1 | **$29.95** |
| O5 | — | — | — | — | 0.0 | **$0.00** |

The complete independent decimal calculation is in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/CLX/CLX-20261115T041740Z-d464/workings/04-refute-recompute.ps1).

### Corrected sensitivities and fade test

| Outcome | Correct base | Net borrowing set to zero | `r` − 100 bp | `r` + 100 bp | FY2031 drivers and ratios held |
|---|---:|---:|---:|---:|---:|
| O1 | $112.41 | $106.93 | $131.64 | $97.95 | $117.29 |
| O2 | $83.00 | $78.50 | $95.73 | $73.22 | $85.27 |
| O3 | $45.14 | $45.36 | $50.42 | $40.89 | $47.85 |
| O4 | $29.95 | $30.93 | $33.44 | $27.12 | $27.19 |
| O5 | $0.00 | $0.00 | $0.00 | $0.00 | n.m. |

The pre-fade sensitivity holds FY2031 segment growth drivers, financial ratios, and capex ratios through period 10. It is not another outcome. The terminal-debt correction is applied to every sensitivity.

### Outcome and probability challenge

No tails overlap sufficiently to require redefining an outcome:

- O1 requires successful GOJO/Purell refill and cross-selling economics plus legacy-share recovery.
- O2 requires operational integration but continued retailer and consumer pressure.
- O3 retains an operating GOJO business while legacy brands erode.
- O4 involves GOJO/channel disruption and acquisition strain but excludes default or restructuring.
- O5 alone contains a financing break and common-equity recovery.

Product recalls, regulation, macroeconomic weakness, working-capital normalization, and refinancing costs remain conditions within these paths rather than separate overlapping outcomes.

The probability calculation remains:

\[
0.25+0.45+0.18+0.09+0.03=\mathbf{1.00}.
\]

No probability rationale contradicted primary evidence strongly enough to satisfy the policy’s change rule.

For O5, even 100% recovery of recorded assets would yield:

\[
7{,}832-7{,}711-160=-39
\]

for common equity before the floor. The model’s lower asset-specific recovery produces a still larger shortfall. Thus the $0 common value remains supported, conditional on liabilities and NCI claims being paid at face. [S3]

## Competitive-advantage correction

| Item | Segment | Bucket | Benefit | Barrier | End condition | Correct durability |
|---|---|---|---|---|---|---|
| Purell/GOJO installed dispenser system | Health and Wellness | Switching costs and lock-in | Retained refill demand | Approximately 20 million installed systems; replacing the system and compliant product packaging creates monetary, procedural, and regulatory friction | Replacement, compatible substitution, customer/distributor power, regulation change, or hygiene-demand depletion | **Outcome-dependent: O1–O3** |
| Glad exclusive royalty-free core P&G IP | Household | Protected IP | Access to differentiated technology without continuing royalties | Existing exclusive contractual licences | Contract limitation, patent expiry/challenge, design-around, or technological displacement | **Outcome-dependent; unchanged** |
| Brand trust for qualifying leading brands | Whole company | Brand, trust and reputation | Preference and retained demand | Accumulated consumer trust and safety/quality associations | Private-label substitution, recalls, quality failures, retailer displacement, or superior rival spending | **Structural but uneven; unchanged** |

Purell’s current barrier is now better evidenced than in the research stage because GOJO’s own manufacturer guidance establishes constraints on placing non-Purell products in Purell-branded systems. The additional evidence supports the existence of the barrier, but not its original structural durability classification. [S7]

No network effect, structural funding advantage, efficient-scale market, proprietary-data advantage, or demonstrated company-wide cost advantage was found.

## Limitations and unresolved matters

- No November 14 balance sheet exists, preventing a sourced correction to the stub-period working-capital mismatch.
- Management provides annual, not quarterly FY2028 guidance, preventing a sourced seasonal reconstruction of period 1.
- GOJO standalone EBITDA, capex, dispenser-placement cost, refill frequency, retention, distributor concentration, and cohort returns remain undisclosed.
- O1/O2 terminal RONIC remains a judgment rather than a verified incremental return.
- The operating balance sheet is an aggregate invested-capital roll, not a complete asset-and-liability forecast.
- O5 recovery rates remain judgments, though the common-equity floor binds even at 100% book-asset recovery.
- The valuation date and review cutoff are the same date; there was no post-valuation interval in which a later filing could have been published.

## Primary sources

All were retrieved or rechecked November 14, 2026, CST.

- **S1 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates.”** November 13, 2026 row, 10-year column, 5.15%: [Treasury table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value=2026). Retrieved 22:44–23:15 CST.
- **S2 — Aswath Damodaran, NYU Stern, “Implied Equity Risk Premiums.”** November 1, 2026, trailing-12-month adjusted-payout implied ERP, 4.41%: [Damodaran page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Retrieved 22:44–23:15 CST.
- **S3 — The Clorox Company, Form 10-Q for the quarter ended September 30, 2026.** Cover; condensed balance sheet, income and cash-flow statements; Business Acquired, EPS, Debt, Segment and Liquidity sections: [SEC filing](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm). Retrieved 22:18–23:15 CST.
- **S4 — The Clorox Company, “2026 Annual Report.”** Financial statements pp. 27 and 31; GOJO Note 2 pp. 38–39; Debt pp. 45–46; segment Note 22 pp. 65–68: [SEC exhibit](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm). Retrieved 22:18–23:15 CST.
- **S5 — The Clorox Company, “First-Quarter Fiscal Year 2027 Results and Outlook.”** Outlook and operating results pp. 1–5: [earnings release](https://www.sec.gov/Archives/edgar/data/21076/000002107626000044/ex991-pressreleasedatednov.htm); capex, D&A and acquisition-cost schedules: [supplement](https://www.sec.gov/Archives/edgar/data/21076/000002107626000044/ex992-supplementalinformat.htm). Retrieved 22:18–23:15 CST.
- **S6 — The Clorox Company, “Clorox to Acquire GOJO Industries.”** Strategic rationale, nearly $800 million sales, approximately 20 million dispensers, B2B mix and synergy target: [SEC exhibit](https://www.sec.gov/Archives/edgar/data/21076/000120677426000048/clx4585201-ex991.htm). Retrieved 22:18–23:15 CST.
- **S7 — GOJO Industries, “Manufacturer’s Guidance for PURELL Hand Sanitizer Products.”** Page 1, use of PURELL-branded packages and dispensers, drug-label, trademark and CGMP constraints: [GOJO document](https://www.gojo.com/-/media/GOJO-Site/Newsroom/Corporate-Statements/Files/GOJO-Manufacturers-Guidance-PURELL-Hand-Sanitizer.pdf). Retrieved 23:10–23:15 CST.
- **S8 — The Clorox Company, “FY2026 Economic Profit Reconciliation.”** Adjusted after-tax profit, average capital and capital charge: [SEC exhibit](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/fy26clxex992reconciliation.htm). Retrieved 22:18–23:15 CST.
- **S9 — The Clorox Company annual reports for FY2022–FY2025.** Financial statements and cash flows: [2025](https://www.sec.gov/Archives/edgar/data/21076/000002107625000039/clx-20250630_d2.htm), [2024](https://www.sec.gov/Archives/edgar/data/21076/000002107624000030/clx-20240630_d2.htm), [2023](https://www.sec.gov/Archives/edgar/data/21076/000002107623000037/clx-20230630_d2.htm), [2022](https://www.sec.gov/Archives/edgar/data/21076/000002107622000026/clx-20220630_d2.htm). Retrieved 22:18–22:28 CST.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | CLX’s terminal Gordon calculation grew after-tax interest at `g`, contradicting its debt recursion `Dₜ=Dₜ₋₁+L×net investmentₜ`. Correcting the separately growing debt stock reduces O1–O3. | Confirmed | Yes | Exact: O1 **−$0.57**; O2 **−$0.79**; O3 **−$0.17**; O4 $0.00; O5 $0.00; weighted **−$0.53**. |
| R2 | Calculation error | The disclosed balance-sheet incremental return divided `NOPAT₁₁−NOPAT₁₀` by investment made in period 11. Matching investment with `NOPAT₁₂−NOPAT₁₁` gives O1 22%, O2 15%, and O3 10%. | Confirmed | Yes | Exact $0.00 for every outcome and weighted value; disclosure only. |
| R3 | Assumption | Purell’s installed systems and GOJO’s manufacturer guidance evidence a present refill barrier, but no public contract, retention, compatibility, replacement-cost, or customer-duration evidence supports operation beyond period 10. Reclassify structural durability to outcome-dependent in O1–O3. | Confirmed | Yes | Exact $0.00 for O1–O5 and weighted value because the retained paths already condition on survival of the barrier. |
| R4 | Assumption | Period 1 allocates annual FY2027/FY2028 revenue uniformly by month. Annual guidance confirms the anchor but provides no quarterly seasonality with which to establish the shortcut’s direction or amount. | Partly confirmed | No | Cannot compute for O1–O4 or weighted value because quarterly FY2028 guidance and a valuation-date stub are absent; O5 $0.00. |
| R5 | Assumption | Period-1 income begins November 14 while working-capital investment starts from September 30, implicitly including the unreported stub’s WC movement without its associated earnings or other cash flows. | Confirmed | No | Cannot compute for O1–O4 or weighted value because no November 14 operating balance sheet exists; O5 $0.00. |
| R6 | Assumption | O1/O2 terminal RONIC of 22%/15% lacks standalone GOJO capex, placement-cost, refill, retention and incremental-return evidence. The assumptions are not disproved, but company-wide historical returns do not verify them. | Unresolved | No | O1, O2 and weighted effect cannot be computed without inventing a replacement RONIC; O3–O5 $0.00. |
| R7 | Assumption | Debt and total invested capital roll exactly, but the model contains no line-item operating balance sheet; individual asset and liability consistency therefore cannot be tested. | Partly confirmed | No | Cannot compute: aggregate totals reconcile and no source-based line-item forecast exists for any outcome. |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 | $112.98 | **$112.41** |
| O2 | $83.79 | **$83.00** |
| O3 | $45.31 | **$45.14** |
| O4 | $29.95 | **$29.95** |
| O5 | $0.00 | **$0.00** |
| **Probability-weighted** | **$76.80** | **$76.27** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Health-led Renewal | 25% | **$112.41** |
| O2 | Managed Repair | 45% | **$83.00** |
| O3 | Brand Erosion | 18% | **$45.14** |
| O4 | Acquisition Strain | 9% | **$29.95** |
| O5 | Financing Break | 3% | **$0.00** |
| **Total / scenario value** |  | **100%** | **$76.27** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 25% → 25% | $112.98 → **$112.41** |
| R1 | O2 | 45% → 45% | $83.79 → **$83.00** |
| R1 | O3 | 18% → 18% | $45.31 → **$45.14** |
| R1 | O4 | 9% → 9% | $29.95 → $29.95 |
| R1 | O5 | 3% → 3% | $0.00 → $0.00 |
| R1 | Weighted total | 100% → 100% | $76.80 → **$76.27** |
| R2 | O1–O5 | Unchanged | Unchanged; terminal-return disclosure corrected |
| R3 | O1–O5 | Unchanged | Unchanged; Purell durability reclassified to outcome-dependent |