# FICO — Refute

**Valuation date:** November 24, 2026.  
**Corrected probability-weighted fair value:** **$499.37 per share**, down **$9.90** from the modeled $509.27.  
**Units:** USD millions except per-share values and ratios. `[S]` sourced, `[D]` derived, `[J]` judgment.

The independent calculation is in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/FICO/FICO-20261124T210010Z-85e8/workings/04-refute-recompute.ps1). It uses decimal arithmetic and repeated division for discount factors; the known check `100 / 1.10 / 1.10 = 82.644628099174` passes.

## Findings

Four objections were supported:

1. The operating balance sheet increased required operating cash with revenue without funding that increase in owner cash flow. This understated reinvestment in growing outcomes and overstated the cash release in shrinking outcomes.
2. Excess assets subtracted the gross settlement payment and added the gross investment-sale receivable but omitted their specifically disclosed deferred-tax balances.
3. O2 and especially O3 retained too much debt to respect the credit agreement’s impending 3.5× net-leverage limit. That made O3 overlap the restructuring outcome while receiving neither a covenant amendment nor sufficient deleveraging.
4. O4’s negative book equity is not an unfloored recovery valuation. The zero common recovery remains the supported floor, but the $(179.66) book-residual proxy is withdrawn.

The outcome causes, probabilities, period-10 margins and terminal moats otherwise survive the challenge. No material FICO operating filing or release dated after the valuation date was available; the latest investor release was November 23 and the latest material financial filing remained the November 6 Form 10-K. [S12]

## Independent baseline recheck

Because the valuation date follows FY2026 year-end without an intervening quarter, FY2026 is also the trailing-twelve-month baseline.

| Baseline item | Recomputed amount | Status and source |
|---|---:|---|
| Revenue | 2,534.873 | Matches audited statement [S1] |
| Operating income | 1,265.694 | Matches [S1] |
| Net income | 834.967 | Matches [S1] |
| D&A | 16.718 | Matches [S1] |
| Physical capex | 2.140 | Matches [S1] |
| Capitalized internal-use software | 35.550 | Matches [S1] |
| Other investment purchases | 12.810 | Matches [S1] |
| SBC expense | 185.457 | Matches [S1] |
| Reported working-capital investment | (51.216) | Negative investment because reported working-capital changes supplied cash [S2] |
| WC investment after moving the settlement payment outside operations | 13.784 | `(51.216) + 65.000` [D] |
| Normalized operating income | 1,357.987 | `1,265.694 + 65.000 settlement + 27.293 restructuring` [D] |
| Normalized net income | 868.641 | `834.967 + (65.000 + 27.293 − 47.927 gain) × (1 − 24.1%)` [D] |
| Opening financing debt | 5,262.081 | 5,259.104 funded debt plus 2.977 finance leases [S1/D] |
| Diluted-share proxy | 21.559 | Latest-quarter diluted average; still a point-in-time proxy [S2/J] |

The normalization retains the FY2027 cash payment of the restructuring accrual in the opening working-capital balance; it removes the expense from earnings but does not make its cash payment disappear.

## Checks that held

### Discount rate, probabilities and timing

The recomputed discount rate remains:

`r = 4.9100% Treasury + 4.4100% ERP = 9.3200%`.

Treasury’s November 24 row reports 4.91% in the ten-year column, and Damodaran’s November 1 update reports a 4.41% trailing-twelve-month adjusted-payout ERP. [S4, S5]

The probabilities still total exactly 1.00. Each period ends November 24; period 1 correctly combines 310 days of FY2027 and 55 days of FY2028.

### Period 1

FICO’s latest-quarter annualized run rates were approximately $1,655.3 million for Scores and $972.8 million for Software. FICO explicitly provided no FY2027 guidance because mortgage pricing arrangements remained under negotiation. [S2]

| Outcome | Period-1 Scores | Period-1 Software | Test |
|---|---:|---:|---|
| O1 | 1,842.1 | 1,005.0 | Above run rate, consistent with its retained-pricing cause; judgment rather than guidance |
| O2 | 1,508.6 | 984.1 | Immediate Scores pressure with modest Software growth |
| O3 | 1,192.5 | 941.2 | Immediate displacement and weaker Software execution |

These are aggressive scenario assumptions, but they do not contradict the respective outcome definitions.

### Outcomes and probabilities

The central evidence remains internally mixed:

- Fannie Mae reported VantageScore in 37% of September Desktop Underwriter applications, but adoption remained optional and FICO 10T was not yet available for Fannie deliveries. [S6]
- Freddie Mac reported only 6% of third-quarter acquired loans priced using VantageScore versus 94% using Classic FICO. [S7]
- Rocket made VantageScore its preferred model for eligible loans. [S9]
- FICO’s September quarter still showed price-led Scores growth and no FY2027 guidance. [S2]

That continues to support three distinct operating structures—FICO standard, duopoly and Vantage displacement—rather than mere high and low cases of one cause. The financing correction makes O4 distinct: O2 and O3 are the paths in which owners fund required deleveraging; O4 is the path in which that support, refinancing or ordinary covenant compliance fails. There is therefore no evidence-based reason to alter the 0.35/0.45/0.15/0.05 probabilities.

### Moats, margins and terminal returns

| Outcome | Refutation result |
|---|---|
| O1 | The shared-language, validation-history and workflow barrier exists today, although its survival through FICO 10T is outcome-dependent. It is large enough to carry company-wide terminal economics in this outcome. |
| O2 | Exclusive standard status fails, but scoring know-how, historical validation and installed workflows can still protect a place in a durable oligopoly. This is weaker and outcome-dependent, consistent with the lower 14% terminal return. |
| O3 | The company-wide Scores moat fails; Software captivity is too small to carry the company. `R=r` remains required. |
| O4 | No moat prevents creditor intervention; remaining IP or customer relationships affect recovery rather than preventing restructuring. |

Period-10 margins remain defensible middle-case judgments:

- O1’s 53.9% is close to FICO’s normalized FY2026 margin of 53.6% and below Mastercard’s 57.6% 2025 GAAP margin. [S1, S10]
- O2’s 39.3% is below Moody’s 43.4% 2025 operating margin. [S11]
- O3’s 30.0% is near FICO Software’s 28.3% FY2026 segment margin before central costs, with a residual higher-margin Scores business. [S1]

The Mastercard ROIC comparison is an imperfect benchmark for *incremental* return because it uses balance-sheet invested capital. Nevertheless, no primary evidence proves the already-conservative 18% and 14% terminal judgments wrong once the outcome-specific moats are assumed. They remain unchanged, with this limitation explicit:

| ID | `R` | Period-11 NOPAT reinvested | Past FICO ROIC comparison |
|---|---:|---:|---:|
| O1 | 18.00% | 19.44% | 91.70%, heavily distorted by asset-light operations and repurchases |
| O2 | 14.00% | 25.00% | Same limitation |
| O3 | 9.32% | 37.55% | `R=r`; no terminal moat |

## Corrections

### 1. Operating cash and operating-balance-sheet roll-forward

The model designated 2% of revenue as minimum operating cash and separately added it to operating capital, but working-capital investment included only noncash NWC. Consequently, the prior “balance check” balanced only because owner capital was defined as the residual.

The correction is:

`working-capital investment = Δ noncash NWC + Δ minimum operating cash`.

This makes:

`Δ operating capital = capex − D&A + working-capital investment + other reinvestment`

in every period. It lowers O1 by $1.24 per share and O2 by $0.40, while increasing O3 by $0.54 because declining revenue releases required operating cash.

The opening operating balance sheet also omitted the $9.107 million current operating-lease liability from both NWC and other net operating assets. Because operating leases are classified as operating, other net operating assets are corrected from $959.766 million to `$950.659 million = $959.766 − $9.107`. This classification correction does not independently change DCF value. [S1]

### 2. Excess-asset taxes

The filing separately identifies a $15.600 million deferred-tax asset for the proposed settlement and an $11.503 million deferred-tax liability for the investment-sale gain. The constant 24% forecast tax rate does not otherwise realize these balances. [S1]

Corrected excess assets are therefore:

`$217.599 cash − $50.697 operating cash − $65.000 settlement + $15.600 settlement DTA + $47.927 sale receivable − $11.503 sale DTL = $153.926 million`.

This replaces $149.829 million and adds approximately $0.19 to each going-concern outcome, or $0.18 to weighted value.

### 3. Covenant-consistent financing

The credit agreement defines leverage as consolidated indebtedness less cash and marketable securities, divided by four-quarter EBITDA. EBITDA adds back interest, taxes, D&A, extraordinary/noncash charges and SBC. The maximum ratio becomes 3.5× beginning December 31, 2027. [S3]

The original schedule’s implied covenant ratios reached approximately 3.65× in O2 and materially higher levels in O3. Yet the model provided neither a waiver nor sufficient deleveraging. The correction uses:

- EBITDA = operating income + modeled D&A + SBC at FY2026’s 7.3162% of revenue;
- debt less required operating cash and $51.714 million of marketable securities in the numerator;
- a 3.5× ceiling from period 1 because period 1 ends November 24, only 37 days before the tighter test; and
- owner-funded debt repayment whenever modeled debt exceeds the ceiling.

This is a judgment because future covenant EBITDA may include other noncash addbacks and FICO could terminate or replace the facility. No such refinancing or waiver existed at the valuation date. Using only disclosed recurring addbacks is the more evidence-based middle case.

| Outcome/period | Additional debt repayment required | Ending debt | Modeled covenant leverage |
|---|---:|---:|---:|
| O2 P1 | 193.3 | 4,745.4 | 3.50× |
| O2 P3 | 16.8 | 4,465.5 | 3.50× |
| O3 P1 | 1,809.6 | 3,352.5 | 3.50× |
| O3 P2 | 917.8 | 2,434.7 | 3.50× |
| O3 P3 | 348.8 | 2,085.9 | 3.50× |
| O3 P4 | 117.6 | 1,968.3 | 3.50× |

O2 remains cash-generative after the additional P1 repayment. O3 requires negative owner cash flow in periods 1–3; under the required model convention, owners fund that shortfall at `r` without issuing shares. Lower subsequent interest partly offsets the early contribution, but O3 falls from $71.62 after the mechanical corrections to $18.91.

### 4. O4 recovery presentation

FICO’s $(3,873.211) million stockholders’ deficit includes $10,539.162 million of treasury stock at historical cost and does not measure the sale value of Scores IP, Software contracts or other intangibles. It therefore cannot serve as a restructuring recovery calculation. [S1]

No court plan, creditor valuation, distressed exchange or sale bid existed. The unfloored recovery is consequently **not estimable from primary evidence**. The common-equity floor remains **$0.00**, so this correction changes presentation but not value.

## Corrected owner-cash-flow schedules

| Period | O1 owner CF | O1 PV | O1 debt | O2 owner CF | O2 PV | O2 debt | O3 owner CF | O3 PV | O3 debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 553.8 | 506.6 | 4,952.8 | 82.5 | 75.4 | 4,745.4 | (1,548.7) | (1,416.7) | 3,352.5 |
| 2 | 717.4 | 600.3 | 4,680.1 | 272.2 | 227.7 | 4,462.4 | (669.3) | (560.1) | 2,434.7 |
| 3 | 1,137.8 | 870.9 | 4,708.5 | 555.5 | 425.2 | 4,465.5 | (140.2) | (107.3) | 2,085.9 |
| 4 | 1,243.0 | 870.3 | 4,737.7 | 587.7 | 411.5 | 4,486.6 | 82.0 | 57.4 | 1,968.3 |
| 5 | 1,348.3 | 863.6 | 4,767.5 | 619.0 | 396.5 | 4,508.4 | 204.8 | 131.2 | 1,968.3 |
| 6 | 1,450.1 | 849.6 | 4,797.8 | 652.7 | 382.4 | 4,530.6 | 221.7 | 129.9 | 1,968.3 |
| 7 | 1,548.9 | 830.1 | 4,828.4 | 689.8 | 369.7 | 4,553.3 | 250.5 | 134.2 | 1,968.3 |
| 8 | 1,638.1 | 803.1 | 4,859.1 | 728.7 | 357.2 | 4,576.4 | 283.7 | 139.1 | 1,968.3 |
| 9 | 1,721.1 | 771.8 | 4,890.1 | 766.7 | 343.8 | 4,599.6 | 318.7 | 142.9 | 1,968.3 |
| 10 | 1,795.1 | 736.4 | 4,918.4 | 798.8 | 327.7 | 4,623.4 | 345.9 | 141.9 | 1,968.3 |
| **PV total** |  | **7,702.576** |  |  | **3,317.093** |  |  | **(1,207.504)** |  |

SBC remains an expense throughout and is not added back to owner cash flow. Its addback is used only for the contractual covenant calculation.

## Terminal and value recomputation

| Item | O1 | O2 | O3 |
|---|---:|---:|---:|
| Period-11 net income | 1,901.097 | 863.817 | 382.713 |
| Period-11 NOPAT | 2,111.773 | 1,061.858 | 467.021 |
| `R` | 18.00% | 14.00% | 9.32% |
| Period-11 net investment, `(g/R) × NOPAT` | 410.623 | 265.465 | 175.384 |
| Period-11 owner cash flow | 1,671.621 | 715.463 | 207.329 |
| Terminal value | 28,722.014 | 12,293.182 | 3,562.355 |
| PV explicit periods | 7,702.576 | 3,317.093 | (1,207.504) |
| PV terminal value | 11,781.990 | 5,042.757 | 1,461.305 |
| Corrected excess assets | 153.926 | 153.926 | 153.926 |
| Equity value | 19,638.492 | 8,513.776 | 407.727 |
| Value per share | **910.92** | **394.91** | **18.91** |

Every terminal calculation uses `g=3.50%` and the prescribed period-11 formula. The corrected period-10 balance-sheet identities are:

| ID | Operating capital | Debt | Owner capital | Check |
|---|---:|---:|---:|---:|
| O1 | 1,957.353 | 4,918.407 | (2,961.055) | 0.000 |
| O2 | 1,764.827 | 4,623.423 | (2,858.596) | 0.000 |
| O3 | 1,438.339 | 1,968.254 | (529.915) | 0.000 |

Both `operating capital − debt − owner capital` and `Δ operating capital − net investment` were checked in every period.

## Limitations

- The covenant calculation uses the disclosed EBITDA definition but forecasts only D&A and SBC addbacks. Unforecast restructuring or other qualifying noncash charges could reduce required debt repayment.
- Applying 3.5× in period 1 anticipates the December 31, 2027 step-down by 37 days. This avoids assuming a last-minute refinancing that was not evidenced at the valuation date.
- The 44.1152% marginal debt share remains the model’s adjusted-book-capital convention. Negative reported equity prevents a conventional book ratio, but the adjusted ratio is not direct evidence of what lenders would fund.
- The current diluted count remains a latest-quarter proxy rather than a point-in-time treasury-stock calculation.
- Terminal `R` for O1 and O2 remains a judgment. Mastercard’s historical ROIC establishes capital-light economics but is not a direct observation of incremental mature-state returns.
- O4’s zero is a floor, not a court-derived recovery estimate.

## Primary-source register

**S1 — Fair Isaac Corporation, Form 10-K for the year ended September 30, 2026**, filed November 6, 2026. Locations: financial statements, pages 57–60; Notes 6–7, pages 68–70; income taxes, pages 77–79; leases, pages 87–89; contingencies, page 90. Specific items include debt, cash flow, deferred-tax balances, current operating leases and the settlement. Retrieved November 24, 2026. [SEC filing](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm).

**S2 — Fair Isaac Corporation, “FICO Announces Earnings of $8.12 per Share for Fourth Quarter Fiscal 2026,” Exhibit 99.1 to Form 8-K**, November 4, 2026. Locations: lines 23–37, segment revenue and absence of guidance; lines 105–128, statements of income and diluted shares; lines 140–155, cash flow, SBC and reinvestment. Retrieved November 24, 2026. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/814547/000081454726000037/exhibit991erq42026.htm).

**S3 — Fair Isaac Corporation, First Amendment to Third Amended and Restated Credit Agreement**, Exhibit 10.1 to Form 8-K filed June 8, 2026. Locations: lines 1001–1002, EBITDA definition; line 1299, total-leverage definition; lines 1954–1962, covenant limits and dates. Retrieved November 24, 2026. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/814547/000119312526260817/d140061dex101.htm).

**S4 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates.”** Locations: lines 562–568, table headings; line 793, November 24, 2026 row and 4.91% ten-year yield. Retrieved November 24, 2026. [Treasury rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).

**S5 — Aswath Damodaran, NYU Stern, “Damodaran Online: Equity Risk Premiums.”** Location: line 13, November 1, 2026 adjusted-payout implied ERP of 4.41%. Retrieved November 24, 2026. [Damodaran homepage](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

**S6 — Fannie Mae, “Credit Score Models and Reports Initiative.”** Locations: lines 36–52, September application adoption, optional model choice and FICO 10T status. Retrieved November 24, 2026. [Fannie Mae](https://singlefamily.fanniemae.com/originating-underwriting/credit-score-models).

**S7 — Freddie Mac, Form 10-Q for the quarter ended September 30, 2026.** Locations: page 20, credit-score model used for pricing—94% Classic FICO and 6% VantageScore; page 36, model availability and aligned pricing. Retrieved November 24, 2026. [Freddie Mac filing](https://www.freddiemac.com/investors/financials/pdf/10q_3q26.pdf).

**S8 — Freddie Mac, “Credit Score Models and Reports Initiative.”** Locations: September 9 and September 30, 2026 announcements concerning broad VantageScore availability and aligned credit fees. Retrieved November 24, 2026. [Freddie Mac](https://sf.freddiemac.com/general/credit-score-models).

**S9 — Rocket Companies, “Rocket Companies Announces Third Quarter 2026 Results,”** October 29, 2026. Location: company highlights, line 193, VantageScore as preferred model for eligible loans. Retrieved November 24, 2026. [Rocket release](https://ir.rocketcompanies.com/news-and-events/press-releases/press-release-details/2026/Rocket-Companies-Announces-Third-Quarter-2026-Results/default.aspx).

**S10 — Mastercard Incorporated, Form 10-K for the year ended December 31, 2025.** Locations: lines 1563–1568, revenue, operating income, operating margin and tax rate. Retrieved November 24, 2026. [SEC filing](https://www.sec.gov/Archives/edgar/data/1141391/000114139126000013/ma-20251231.htm).

**S11 — Moody’s Corporation, Form 10-K for the year ended December 31, 2025.** Locations: lines 1458–1466 and 2090–2096, revenue, operating income and 43.4% operating margin. Retrieved November 24, 2026. [SEC filing](https://www.sec.gov/Archives/edgar/data/1059556/000162828026009136/mco-20251231.htm).

**S12 — SEC Fair Isaac filing directory and FICO press-release index.** Locations: filing and release listings through November 24, 2026; no later material operating filing or release was listed. Retrieved November 24, 2026. [SEC directory](https://www.sec.gov/Archives/edgar/data/814547), [FICO releases](https://investors.fico.com/news-releases).

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Required operating cash increased on the balance sheet but was omitted from working-capital investment, and the $9.107m current operating-lease liability was omitted from net operating assets; FICO 10-K, balance sheet and Note 16 [S1] | Confirmed—applied | **$(0.53)** |
| R2 | Calculation error | Excess assets omitted the $15.600m settlement DTA and $11.503m investment-sale DTL specifically disclosed in the tax note [S1] | Confirmed—applied | **+$0.18** |
| R3 | Assumption | O2 and O3 debt paths lacked the repayment, refinancing or waiver needed for the impending 3.5× net-leverage covenant; credit agreement EBITDA and leverage definitions [S3] | Partly confirmed—applied | **$(9.55)** |
| R4 | Assumption | Reported book deficit is not an unfloored restructuring recovery because it includes treasury stock at cost and omits unrecorded franchise value [S1] | Confirmed—applied | **$0.00** |
| R5 | Assumption | Objection that O1/O2 lack a terminal moat or that their `R` must equal `r`; current workflow evidence and peer economics do not prove the outcome-specific moat assumptions wrong [S6–S11] | Rejected | — |
| R6 | Assumption | Objection that the outcome set or probabilities omit a supported alternative; primary evidence still supports standard, duopoly, displacement and financing-failure paths, with broad shocks conditioned within them [S2, S6–S9] | Rejected | — |
| R7 | Calculation error | Alleged errors in `r`, probability summation, period timing, discounting, SBC treatment and `(g/R) × NOPAT` terminal reinvestment did not reproduce [S1–S5] | Rejected | — |
| R8 | Assumption | Objection to the period-10 margins and fade; FICO history and Mastercard/Moody’s benchmarks do not show the selected middle-case margins are wrong [S1, S10, S11] | Rejected | — |

All effects above are already incorporated in the corrected outcome table and must not be added again.

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Standard Endures | $911.97 | **$910.92** |
| O2 Open Duopoly | $398.76 | **$394.91** |
| O3 Score Displacement | $70.89 | **$18.91** |
| O4 Leveraged Restructuring | $0.00 | **$0.00** |
| **Probability-weighted value** | **$509.27** | **$499.37** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | **$1,107.08** | **$772.29** | **$848.61** | **$901.95** |
| O2 | **$479.22** | **$335.24** | **$355.00** | **$401.80** |
| O3 | **$33.34** | **$6.85** | **$18.91** | **$0.00** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Standard Endures | 0.35 | **$910.92** |
| O2 | Open Duopoly | 0.45 | **$394.91** |
| O3 | Score Displacement | 0.15 | **$18.91** |
| O4 | Leveraged Restructuring | 0.05 | **$0.00** |
|  | **Probability-weighted fair value** | **1.00** | **$499.37** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.35 → 0.35 | $911.97 → $910.73 |
| R1 | O2 | 0.45 → 0.45 | $398.76 → $398.36 |
| R1 | O3 | 0.15 → 0.15 | $70.89 → $71.43 |
| R2 | O1 | 0.35 → 0.35 | $910.73 → $910.92 |
| R2 | O2 | 0.45 → 0.45 | $398.36 → $398.55 |
| R2 | O3 | 0.15 → 0.15 | $71.43 → $71.62 |
| R3 | O2 | 0.45 → 0.45 | $398.55 → $394.91 |
| R3 | O3 | 0.15 → 0.15 | $71.62 → $18.91 |