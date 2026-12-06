# ExxonMobil Holdings Corporation (NYSE: XOM) — refute stage

## Findings

One material error is confirmed and corrected: the model used October’s 4.20% Damodaran implied ERP even though the November 1, 2026 observation of 4.41% was available on the November 9 valuation date. The correct equity hurdle is:

\[
r=4.88\%+4.41\%=9.29\%
\]

The correction reduces the probability-weighted scenario value from **$116.79 to $113.50 per share**, a **$3.29** reduction. Outcomes and probabilities remain unchanged.

| ID | Old value | Corrected value | Change |
|---|---:|---:|---:|
| O1 Integrated conversion | $165.86 | **$160.70** | $(5.16) |
| O2 Core asset growth | $125.86 | **$122.38** | $(3.49) |
| O3 Execution dilution | $78.27 | **$76.36** | $(1.91) |
| O4 Transition displacement | $35.10 | **$34.48** | $(0.62) |
| O5 Sovereign rupture | $85.95 | **$83.48** | $(2.47) |
| O6 Solvency break | $0.00 | **$0.00** | $0.00 |
| **Weighted** | **$116.79** | **$113.50** | **$(3.29)** |

No subsequent filing exists to incorporate because the valuation date is today, November 9, 2026. The October 30 earnings release and September 30 Form 10-Q remain the latest reported financial results.

## Rate correction

The Treasury’s November 9 row reports a nominal ten-year par yield of **4.88% [S]**. Damodaran’s homepage reports a November 1 adjusted-payout trailing-twelve-month ERP of **4.41% [S]** and identifies **4.20% as the previous month**. The model transcribed the latter.

Damodaran’s embedded risk-free rate is not used because the policy expressly requires the contemporaneous Treasury ten-year yield as the first term. Both sources were retrieved November 9, 2026 at 18:50 CST.

- U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 9 row, 10 Yr column.
- Aswath Damodaran, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026” and “previous month.”

## Baseline recomputation

The trailing baseline independently reproduces the research stage. Amounts are USD millions.

| Line | FY2025 | 9M 2026 | 9M 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 323,905 | 308,193 | 243,866 | **388,232** |
| Net income attributable to common | 28,844 | 34,121 | 22,343 | **40,622** |
| D&A including impairments | 25,993 | 22,263 | 18,278 | **29,978** |
| Cash PP&E additions | 28,358 | 20,175 | 20,908 | **27,625** |
| Working-capital investment | 7,728 | 1,641 | 5,000 | **4,369** |
| Company-reconciled cash capex | 28,997 | 19,976 | 21,134 | **27,839** |
| Other identified reinvestment | 639 | (199) | 226 | **214** |
| Net borrowing/(repayment) | 53 | (8,326) | (1,713) | **(6,560)** |

The owner-cash bridge therefore remains:

\[
40{,}622+29{,}978-27{,}625-4{,}369-214-6{,}560
=\mathbf{31{,}832}
\]

The inputs agree with the [2025 Form 10-K, consolidated income and cash-flow statements, pp. 71–75](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm) and [September 2026 Form 10-Q, statements and cash-capex reconciliation, pp. 3–7 and 22–23](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm), retrieved November 9, 2026 at 18:50 CST.

The following also recheck without correction:

- Debt: $4,523 current plus $29,727 long-term = **$34,250 million [D]**.
- Operating invested capital: $34,250 debt + $265,789 common equity − $7,153 excess cash = **$292,886 million [D]**.
- \(L=34{,}250/292{,}886=\mathbf{11.693970\%}\).
- Excess assets: $12,153 cash less the $5,000 minimum operating balance = **$7,153 million [D/J]**.
- Shares: **4,079.222444 million [S/J]**. Note 2 says weighted-average shares include unvested restricted shares and basic and diluted EPS were identical, so no separately evidenced dilution was omitted. [Q3 10-Q, cover, Note 2 and balance sheet, pp. 2, 5–8](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm).

SBC remains expensed in net income and is not added back.

## Outcome and partition challenge

The ordered Boolean partition remains mutually exclusive and exhaustive. All 32 possible combinations of S, R, D, A and C assign exactly once:

| Assignment | Boolean combinations |
|---|---:|
| O1 | 1 |
| O2 | 1 |
| O3 | 2 |
| O4 | 4 |
| O5 | 8 |
| O6 | 16 |
| **Total** | **32** |

The representative paths reproduce their intended assignments:

| ID | S | R | D | Operational A | C | Assignment |
|---|---:|---:|---:|---:|---:|---|
| O1 | 0 | 0 | 0 | 1 | 1 | O1 |
| O2 | 0 | 0 | 0 | 1 | 0 | O2 |
| O3 | 0 | 0 | 0 | 0 | 0 | O3 |
| O4 | 0 | 0 | 1 | 1 | 0 | O4 |
| O5 | 0 | 1 | 0 | 1 | 0 | O5 |
| O6 | 1 | 0 | 0 | 0 | 0 | O6 |

One weakness remains: the published A-test schedule checks project, capacity, cost and synergy thresholds but does not forecast the rule’s additional requirements that passing engines remain owner-cash-positive and avoid more than a 20% execution-driven loss. ExxonMobil does not disclose engine-level owner cash, and the model contains no allocation that can establish those tests. The omission cannot be converted into a probability or value change without inventing data. It principally affects whether O1 or O2 could instead fall into O3; the priority rules protect O4–O6 from that ambiguity.

No omitted alternative supported by primary evidence warrants a new outcome. Commodity prices, ordinary recessions, temporary outages, litigation, cyber events and acquisitions remain cross-cutting conditions classified by their consequences. The ordered rule resolves the apparent O4/A and O5/A overlaps correctly.

## Competitive-advantage challenge

No moat reclassification changes value.

- **Stabroek rights:** the contractual resource barrier and installed production exist, extend beyond P10 and support a structural classification, while licence expiry, depletion, cost-recovery disputes, fiscal change and conflict remain explicit erosion channels.
- **Permian acreage and takeaway:** contiguous acreage and installed infrastructure are present barriers; the technology and $4 billion synergy claims themselves remain execution assumptions, not moats.
- **Integrated Product Solutions network:** the installed co-location, pipelines, ports and permits support the cost-advantage classification. Weak 2025 Energy and Chemical returns remain contrary evidence, so the network does not by itself prove O1; the C test still requires demonstrated conversion economics.
- **Denbury network:** pipelines, rights-of-way and permits exist, but economics remain outcome-dependent. It supports O1 terminal returns only after the commercialization conditions in C pass.

Aggregate scale, management claims, market growth, brands without a measured premium, announced synergies and uncommercialized projects do not support terminal excess returns.

Management’s plan targets ROCE above 17% in 2030, but it is conditional on $65 real Brent, historical Product Solutions margins and successful execution. It is evidence that management considers high returns feasible, not proof of the model assumptions. [ExxonMobil, “ExxonMobil raises its 2030 Plan,” Financial Strength, Upstream, Product Solutions and footnotes 1–9](https://corporate.exxonmobil.com/news/news-releases/2025/1209-exxonmobil-raises-2030-plan-transformation), retrieved November 9, 2026 at 18:50 CST.

## Period-one challenge

The Q3 annualized references are:

- Revenue: **$442,012 million [D]**.
- Adjusted common net margin: **15.8412% [D]**.
- Cash PP&E additions: **$28,712 million [D]**, using $7,178 million times four.
- Company cash capex: **$28,008 million [D]**, using $7,002 million times four.
- D&A: **$27,212 million [D]**.
- Effective tax rate: **26% [S]**.

The model compared its PP&E-like “capex” line with company cash capex. The corrected comparison shows both the PP&E line and capex plus other reinvestment:

| ID | Revenue | Net margin | PP&E-like capex | Other reinvestment | Cash-investment proxy | D&A | Tax |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 407,009 | 10.0% | 30,119 | 814 | **30,933** | 29,305 | 27% |
| O2 | 400,488 | 9.5% | 30,437 | 801 | **31,238** | 28,835 | 27% |
| O3 | 381,683 | 8.0% | 32,443 | 1,145 | **33,588** | 28,626 | 26% |
| O4 | 372,324 | 6.5% | 31,648 | 1,489 | **33,137** | 29,041 | 25% |
| O5 | 389,480 | 6.0% | 33,106 | 1,947 | **35,053** | 31,158 | 29% |
| O6 | 286,953 | (8.0%) | 20,087 | 2,870 | **22,956** | 28,695 | 0% |
| Q3 annualized | 442,012 | 15.8412% | 28,712 | — | 28,008 | 27,212 | 26% |

This presentation correction does not alter cash flows because both capex and other reinvestment were already deducted.

The P1 owner-cash bridges independently reproduce:

| ID | NI | D&A | Capex | WC investment | Other | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 40,701 | 29,305 | 30,119 | 317 | 814 | 228 | **38,983** |
| O2 | 38,046 | 28,835 | 30,437 | 548 | 801 | 345 | **35,440** |
| O3 | 30,535 | 28,626 | 32,443 | 1,186 | 1,145 | 719 | **25,106** |
| O4 | 24,201 | 29,041 | 31,648 | (584) | 1,489 | 411 | **21,100** |
| O5 | 23,369 | 31,158 | 33,106 | (138) | 1,947 | 439 | **20,052** |
| O6 | (22,956) | 28,695 | 20,087 | (5,961) | 2,870 | (1,368) | **(12,625)** |

The model did not literally construct P1 quarter by quarter. It applied annual physical and price/mix drivers to the Q3 anchors. Only 2026 cash-capex guidance was available; ExxonMobil supplied no consolidated quarterly revenue or margin guidance from which to reconstruct the missing quarters. This is a confirmed modeling weakness, but evidence does not support a replacement quarterly path.

The source for adjusted earnings, Q3 volumes and the two capex definitions is the [Q3 2026 earnings release, pp. 1, 6–7 and 9–11](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000018/livef8k3q26991.htm), retrieved November 9, 2026 at 18:50 CST.

## Timing and balance sheets

The annual timing and discounting are correct: P1 ends November 9, 2027, cash is received at period end, and subsequent periods end on each November 9 through 2036.

The 40-day September 30–November 9 stub is less satisfactory. The model rolls PP&E, working capital, other operating assets and debt to the valuation date but excludes owner cash generated in the stub from excess assets. Actual cash generation, debt transactions, repurchases and November 9 shares were not reported. Consequently, neither adding pro-rata owner cash nor adjusting shares would be primary-evidence-based. The valuation retains the latest filed balance sheet, and the possible stub effect remains unresolved.

Every modeled balance sheet otherwise recomputes:

\[
IC_t-IC_{t-1}
=Capex_t-D\&A_t+\Delta WC_t+Other_t
\]

and:

\[
Debt_t-Debt_{t-1}=Net\ borrowing_t
\]

Across all sixty annual rows, the largest independent difference from the original schedule at its stated 9.08% rate was less than \(6\times10^{-24}\) million. Income-statement, owner-cash, invested-capital and debt-roll residuals were likewise rounding-level decimal remnants.

## Terminal economics and fade tests

The rate correction changes discounting and the terminal-value denominator, not the operating schedules.

| ID | \(g\) | Terminal owner cash | Reinvestment rate | Implied RONIC | Balance-sheet return | Corrected \(r\) |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 2.5% | 57,291 | 12.42% | 20.13% | 20.13% | 9.29% |
| O2 | 2.0% | 42,058 | 13.23% | 15.11% | 15.11% | 9.29% |
| O3 | 1.0% | 27,208 | 10.59% | 9.44% | 9.44% | 9.29% |
| O4 | 0.0% | 9,681 | 0.00% | N/M | 3.29% | 9.29% |
| O5 | 1.5% | 33,638 | 12.77% | 11.74% | 11.74% | 9.29% |
| O6 | — | 0 | — | — | — | 9.29% |

O1’s 20.13% terminal return is the most aggressive surviving assumption. It is allowed only in the outcome where Stabroek, Permian, the integrated network and commercialized newer businesses all pass their tests. O2 and O5 depend on narrower surviving structural moats. O3’s terminal return is only 15 basis points above the corrected hurdle. No sourced evidence proves these returns wrong, so none is changed.

Holding P6 growth and operating ratios through P10 and the terminal year produces:

| ID | Corrected representative value | P6 ratios held | Difference |
|---|---:|---:|---:|
| O1 | $160.70 | $165.19 | +$4.48 |
| O2 | $122.38 | $133.16 | +$10.78 |
| O3 | $76.36 | $79.87 | +$3.51 |
| O4 | $34.48 | $31.60 | $(2.88) |
| O5 | $83.48 | $77.04 | $(6.44) |
| O6 | $0.00 | $0.00 | $0.00 |
| **Weighted** | **$113.50** | **$119.64** | **+$6.14** |

The directions are coherent: the modeled fade is conservative for O1–O3, while holding P6 ratios retains more transition spending in O4 and prevents the modeled recovery in O5.

## Corrected valuation calculations

Amounts are USD millions except per-share figures.

| ID | Explicit PV | Terminal value | Terminal PV | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 301,327 | 843,763 | 347,069 | 7,153 | 655,549 | **$160.70** |
| O2 | 254,749 | 576,923 | 237,309 | 7,153 | 499,210 | **$122.38** |
| O3 | 169,353 | 328,204 | 135,002 | 7,153 | 311,508 | **$76.36** |
| O4 | 90,624 | 104,212 | 42,866 | 7,153 | 140,643 | **$34.48** |
| O5 | 155,764 | 431,810 | 177,618 | 7,153 | 340,536 | **$83.48** |
| O6 | (11,552) | 0 | 0 | 7,153 | (4,399) | **$0.00** |

O6’s unfloored value is **negative $1.08 per share**; the common-equity floor remains binding.

The complete decimal recomputation and partition audit are in:

- [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261109T234035Z-9bb3/workings/04-refute-recompute.ps1)
- [04-refute-partition-audit.ps1](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261109T234035Z-9bb3/workings/04-refute-partition-audit.ps1)

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | The model used the previous month’s 4.20% Damodaran ERP. Damodaran’s November 1 observation available on the valuation date was 4.41%; Treasury’s November 9 ten-year yield was correctly 4.88%. Correct \(r\) to 9.29%. | **Confirmed** | **Yes** | Exact: O1 $(5.16); O2 $(3.49); O3 $(1.91); O4 $(0.62); O5 $(2.47); O6 $0.00 reported; **weighted $(3.29)**. |
| **R2** | Assumption | The A-test schedule omits the written rule’s engine-level owner-cash-positive and less-than-20%-execution-loss conditions. Add those variables when segment/engine cash data become available; do not treat operational thresholds alone as proof of full A. | **Confirmed** | No | Cannot compute: engine-level owner cash and execution-loss attribution are undisclosed. It could affect O1/O2 versus O3; higher-priority O4–O6 are unaffected. |
| **R3** | Calculation error | P1 “capex” was compared with company cash capex even though it rolls PP&E and other reinvestment is separately deducted. Correct comparison is PP&E versus PP&E additions and capex plus other versus cash capex. | **Confirmed** | **Yes** | O1–O6 and weighted value: **$0.00**; presentation-only correction because both cash-flow lines were already deducted. |
| **R4** | Assumption | P1 was modeled as an annual average from segment drivers, not explicitly from the remaining Q4 2026 days, 2027 quarters and first 40 days of Q4 2027. No company revenue or margin guidance exists to replace it without unsupported quarterly assumptions. | **Confirmed** | No | Cannot compute from primary evidence; potentially affects every outcome. |
| **R5** | Assumption | The 40-day balance-sheet stub rolls operating investment and debt but drops stub owner cash and does not update shares for undisclosed repurchases. | **Partly confirmed** | No | Cannot compute because October 1–November 9 cash, debt, repurchases and shares were not reported at the valuation date. |
| **R6** | Assumption | Objection that terminal excess returns rely on non-moats: the schedules name existing Stabroek, Permian and installed-network barriers, with Denbury used only after O1 commercialization. Product claims and aggregate scale were not used as terminal barriers. | **Rejected** | No | O1–O6 and weighted value: **$0.00**. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Integrated conversion | $165.86 | **$160.70** |
| O2 Core asset growth | $125.86 | **$122.38** |
| O3 Execution dilution | $78.27 | **$76.36** |
| O4 Transition displacement | $35.10 | **$34.48** |
| O5 Sovereign rupture | $85.95 | **$83.48** |
| O6 Solvency break | $0.00 | **$0.00** |
| **Probability-weighted value** | **$116.79** | **$113.50** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated conversion | 24.0% | **$160.70** |
| O2 | Core asset growth | 43.0% | **$122.38** |
| O3 | Execution dilution | 23.0% | **$76.36** |
| O4 | Transition displacement | 6.5% | **$34.48** |
| O5 | Sovereign rupture | 3.0% | **$83.48** |
| O6 | Solvency break | 0.5% | **$0.00** |
| **Probability-weighted scenario value** |  | **100.0%** | **$113.50** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 24.0% → 24.0% | $165.86 → **$160.70** |
| R1 | O2 | 43.0% → 43.0% | $125.86 → **$122.38** |
| R1 | O3 | 23.0% → 23.0% | $78.27 → **$76.36** |
| R1 | O4 | 6.5% → 6.5% | $35.10 → **$34.48** |
| R1 | O5 | 3.0% → 3.0% | $85.95 → **$83.48** |
| R1 | O6 | 0.5% → 0.5% | $0.00 → **$0.00**; floor remains binding |
| R1 | Weighted | 100.0% → 100.0% | $116.79 → **$113.50** |
| R3 | All outcomes | Unchanged | **No value change; comparator presentation corrected** |