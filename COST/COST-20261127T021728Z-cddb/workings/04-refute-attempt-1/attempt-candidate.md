# COST refute — valuation date November 26, 2026

## Conclusion

The corrected probability-weighted value is **$299.59 per share**, down **$2.79** from the model’s $302.37 `[D]`.

Two calculation errors were confirmed and applied:

1. Period 1 treated Costco’s 12-week first quarter as 25% of annual revenue, despite material seasonality. Correcting the segment weights reduces weighted value by **$0.63 per share**.
2. The forecast grew noncurrent operating assets and liabilities but omitted their net change from reinvestment. Correcting the owner-cash-flow and debt rolls reduces weighted value by another **$2.16 per share**.

The outcomes, probabilities, terminal moats, discount rate and O4 recovery floor survive refutation. Probabilities remain 0.30/0.50/0.15/0.05 `[J]`.

`[S]` means sourced, `[D]` derived and `[J]` judgment. Dollar amounts are USD millions except per-share figures.

## Independent numerical rebuild

The independent calculation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/COST/COST-20261127T021728Z-cddb/workings/04-refute-recompute.ps1). It uses `[decimal]` arithmetic and repeated multiplication. Its known check produced two successive 10% discount factors of `0.826446280992`, equal to `100/121`.

### Trailing owner cash flow

Fiscal 2026 normalized owner cash flow is **$8,026.336** `[D]`:

- Reported net income: $9,226 `[S]`.
- Tariff-refund normalization: `0.15 EPS × 444.427 shares = $66.664` `[D]`.
- Normalized net income: `$9,226 − $66.664 = $9,159.336` `[D]`.
- D&A: $2,674 `[S]`.
- Capex: $6,435 `[S]`.
- Working-capital investment: `−(−1,153 + 2,755 + 718) = −$2,320`, a cash source `[D]`.
- Financing debt increased from `$5,788 notes + $1,479 finance leases = $7,267` to `$6,162 + $1,413 = $7,575`; net borrowing was therefore $308 `[D]`.
- Owner cash flow: `9,159.336 + 2,674 − 6,435 − (−2,320) + 308 = $8,026.336` `[D]`.

The cash-flow-statement debt proxy is $312; the $4 difference reflects that cash proceeds and payments do not exactly equal the change in carrying-value debt. The balance-sheet change is used for owner cash flow. Source: Costco’s fiscal 2026 Form 10-K, consolidated statements pp. 37–41 and Notes 4–5.

### Discounting and terminal checks

The discount rate recomputes exactly as:

`r = 4.8500% + 4.4100% = 9.2600%` `[S/D]`.

The first component is the November 25, 2026 nominal 10-year Treasury par yield; the second is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied U.S. equity premium. The probability sum is exactly 1.00.

Before corrections, the independent rebuild produced:

- O1: $406.149662 versus modeled $406.15.
- O2: $322.418569 versus modeled $322.42.
- O3: $128.789828 versus modeled $128.79.
- O4: gross recovery $46,830.600, unfloored common value negative $25.009865 per share, and floored recovery $0.00.

All terminal net investments reproduced `(g/R) × P11 NOPAT` exactly. All balance-sheet equations added to zero, although the equity account’s use as a plug concealed the reinvestment error discussed below.

## Confirmed corrections

### R1 — Period-one seasonal timing

The model used:

`FY2026 revenue × (1 + FY2027 growth) × (1 + 25% × FY2028 growth)`.

Costco’s first quarter contains 12 of 52 weeks, and its actual share of annual revenue is below 25% because the fourth quarter contains 16 weeks and is seasonally larger. Fiscal 2026 first-quarter and full-year segment revenues establish these weights `[S/D]`:

| Segment | Fiscal Q1 2026 | Fiscal 2026 | Q1 weight |
|---|---:|---:|---:|
| United States | $48,569 | $219,823 | 22.094594% |
| Canada | $9,073 | $40,561 | 22.368778% |
| Other International | $9,665 | $42,770 | 22.597615% |

The corrected formula is:

`FY2026 segment revenue × (1 + FY2027 growth) × (1 + segment Q1 weight × FY2028 growth)`.

This is the closest filed seasonal proxy for the annual period beginning four days after Costco’s fiscal 2027 first-quarter end. It changes period-one revenue as follows:

| Outcome | Modeled P1 revenue | Corrected P1 revenue | Change |
|---|---:|---:|---:|
| O1 | $336,331.3 | $335,577.0 | $(754.4) |
| O2 | $331,559.7 | $330,975.8 | $(583.9) |
| O3 | $322,608.5 | $322,323.3 | $(285.1) |

Applied alone, R1 changes O1/O2/O3 to $405.17/$321.80/$128.65 and reduces weighted value by $0.626504, rounded to **$0.63 per share**.

The growth rates themselves were not changed. Corrected P1 revenue growth remains consistent with the range established by Costco’s first-nine-week fiscal 2027 reported sales growth of 12.8% and adjusted comparable growth of 7.5%; O3 deliberately assumes the deterioration begins within the period.

### R2 — Omitted noncurrent operating reinvestment

The model grew these balance-sheet lines with revenue:

- Operating-lease assets: $2,697 `[S]`.
- Other long-term assets: $4,133 `[S]`.
- Operating-lease liabilities: `$192 current + $2,414 long-term = $2,606` `[S/D]`.
- Other long-term operating liabilities: `$2,962 other long-term liabilities − $1,319 finance-lease liabilities = $1,643` `[S/D]`.

Thus opening net noncurrent operating assets were:

`2,697 + 4,133 − 2,606 − 1,643 = $2,581`, or `0.851382%` of revenue `[D]`.

The model scaled these balances every year but set other reinvestment to zero. Consequently:

`balance-sheet equity ≠ prior equity + net income − owner cash flow`.

The maximum annual equity-roll errors were $282.5 in O1, $241.8 in O2 and $165.6 in O3, even though the balance sheet appeared to balance because equity was the plug.

The correction adds:

`other reinvestment = 0.851382% × change in revenue`

to net investment, subtracts it from owner cash flow, and finances `L = 25.18535758%` of it under the model’s required debt-share convention. Corrected period-one other reinvestment is $276.0/$236.9/$163.2 for O1/O2/O3. The corrected equity-roll residual is below $0.000001 in every period.

Applied after R1, this changes:

- O1 from $405.17 to $402.09.
- O2 from $321.80 to $319.48.
- O3 from $128.65 to $128.13.

Its incremental weighted effect is **−$2.16 per share**.

The resulting valuation components are:

| Outcome | Explicit-period PV | Terminal PV | Excess assets | Equity value | P11 net investment |
|---|---:|---:|---:|---:|---:|
| O1 | $68,053.0 | $110,314.7 | $1 | $178,368.7 | $3,588.6 |
| O2 | $59,188.8 | $82,531.4 | $1 | $141,721.2 | $3,473.3 |
| O3 | $26,898.4 | $29,941.5 | $1 | $56,840.9 | $1,843.6 |

These amounts are derived from the model’s stated balance-sheet ratios. The filing does not provide enough detail to establish how every component of “other long-term assets” should behave individually. If a later stage instead holds goodwill, deferred-tax balances or other components constant, it must revise both the balance sheet and reinvestment consistently.

## Outcome and probability challenge

No outcome or probability correction is supported.

- **O1 versus O2:** O1 depends on new geography and younger digital cohorts reproducing mature-club economics; O2 depends on the installed network remaining valuable while new capital becomes ordinary. These are distinct causal states, not high and low numerical versions of one state.
- **O3:** Gradual rival parity and cost pressure causing membership and pricing-authority failure is distinct from O2’s continuing installed moat. Current renewal and sales evidence argues against increasing its probability, while Sam’s and BJ’s results support retaining the possibility.
- **O4:** A discrete cyber, product-safety, regulatory or control failure is causally different from gradual competitive erosion. The triggers share the same modeled cause—an abrupt trust and transaction discontinuity—and therefore need not be separate outcomes.
- No sourced fifth cause was identified. Recession, tariffs, currency and fuel changes remain conditions inside the operating outcomes. A balance-sheet default without operating deterioration remains contradicted by Costco’s existing cash generation, owned property and modest financial debt.

The probability rationales are present, internally consistent and do not use market price, analyst targets or valuation results. They remain judgments rather than statistical estimates.

No Costco filing or release after the valuation date was available within the cutoff. Costco’s newsroom ended with the November 10 special-dividend announcement, and EDGAR contained no fiscal 2027 Form 10-Q.

## Moat and terminal-return challenge

The moat gate remains satisfied for O1 and O2, but not for O3.

| Barrier | Refutation result |
|---|---|
| Purchasing, distribution and working-capital scale | Retained as structural and company-wide. Limited assortment, direct purchasing, cross-docking, high site productivity and supplier terms are present operating mechanisms. Walmart’s scale and competing club formats limit, but do not eliminate, the barrier. |
| Membership habit and renewal | Retained, although it is the weakest structural classification because contractual switching costs are low. The large member base, high renewal and Executive penetration are current evidence; O3 separately captures failure of this barrier. |
| Owned site network | Retained as structural across geographic segments. Costco owned land and buildings at 755 fiscal-year-end warehouses and generally owned the building at another 136 land-only leased sites. |
| Pricing authority, Kirkland and culture | Remain outcome-dependent. None is used alone to justify terminal `R`. |
| Digital, delivery, advertising or data | No moat recognized. Delivery networks remain available to rivals. |
| Legal or regulatory position | No protective moat identified. Regulation remains a cost and risk. |

O1’s 18% and O2’s 14% return on new capital remain judgments, but both are below Damodaran’s January 2026 U.S. general-retail historical return-on-capital benchmark of 20.60%. That benchmark is not a direct Costco marginal-return observation; Costco discloses no warehouse-cohort return. Nevertheless, the model-stage rule permits a peer or benchmark where a company-wide terminal moat exists, and no primary evidence proves either retained figure wrong. O3 correctly uses `R = r = 9.2600%`.

Terminal growth remains unchanged at 3.50%/3.25%/2.50%. Each is close to its outcome’s period-10 growth and below CBO’s 3.8% long-run nominal GDP-growth benchmark.

## Other challenges not applied

- **Cash income:** The $320 forecast assumes all $8 billion of operating cash earns 4%. Costco’s reported cash included $2.842 billion of unsettled card proceeds at year-end. This weakens the assumption, but the point-in-time Sunday balance does not establish the average non-earning float, and the fiscal 2027 post-dividend balance is unavailable. No defensible replacement income figure can be proved.
- **Valuation-date balance sheet:** The forecast begins from the August 30 balance sheet because no November fiscal 2027 balance sheet exists. Prior-year first-quarter data show that cash, inventory and liabilities can move materially, but they do not establish fiscal 2027 amounts. The model disclosed its treatment, so no speculative current-balance adjustment is applied.
- **Margins and capex:** Period-one margins begin close to normalized fiscal 2026 economics, while fiscal 2027 margin information was unavailable. Period-one capex remains near management’s approximately $7.5 billion fiscal 2027 plan. No primary source disproves the stated outcome paths.
- **O4 recovery:** The waterfall recomputes correctly. Asset haircuts remain unsupported judgments because Costco provides no forced-sale appraisals or creditor-priority analysis, but the stated assumptions produce an unfloored negative $25.01 per share and therefore a zero common recovery.
- **SBC, taxes and debt:** SBC remains expensed and is not added back. The 25% tax rate is close to the reported 24.7% effective rate. Interest is charged on opening debt and the model’s refinancing assumptions remain judgments rather than reproduced errors.

## Source register

All sources were retrieved November 26, 2026.

- **A — Costco Wholesale Corporation, Form 10-K for fiscal year ended August 30, 2026, filed October 7, 2026:** Item 1 pp. 3–8; Item 2 p. 20; MD&A pp. 23–29; statements pp. 37–41; cash definition and goodwill pp. 42–46; debt and leases pp. 51–54; segment reporting pp. 62–64. [SEC filing](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm).
- **B — Costco Wholesale Corporation, Form 10-Q for twelve weeks ended November 23, 2025:** income statement p. 4; cash flows pp. 7–8; segment revenue and asset tables pp. 15–16; liquidity pp. 21–22. [SEC filing](https://www.sec.gov/Archives/edgar/data/909832/000090983225000169/cost-20251123.htm).
- **C — Costco, “Reports October Sales Results,” November 4, 2026:** first-nine-week sales, comparable-sales and digital-sales tables. [Company release](https://investor.costco.com/news/news-details/2026/Costco-Wholesale-Corporation-Reports-October-Sales-Results/default.aspx).
- **D — Costco, “Declares $30 Special Cash Dividend and Reauthorizes Stock Repurchase Program,” November 10, 2026:** paragraphs 1–3. [Company release](https://investor.costco.com/news/news-details/2026/Costco-Wholesale-Corporation-Declares-30-Special-Cash-Dividend-and-Reauthorizes-Stock-Repurchase-Program/default.aspx).
- **E — U.S. Department of the Treasury, Daily Treasury Par Yield Curve Rates:** November 25, 2026 row, 10-year column; methodology immediately below the table. [Treasury table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- **F — Aswath Damodaran, implied U.S. equity-risk-premium update:** November 1, 2026 trailing-12-month adjusted-payout ERP. [Damodaran update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- **G — Aswath Damodaran, “Margins and Return on Invested Capital by Sector”:** January 2026 U.S. Retail (General) row. [Sector data](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html).
- **H — Congressional Budget Office, “Projections of Deficits and Debt Under Alternative Scenarios,” September 24, 2026:** extended-baseline nominal GDP-growth summary. [CBO publication](https://www.cbo.gov/publication/62758).
- **I — Walmart Inc., fiscal 2027 third-quarter earnings materials, November 19, 2026:** Sam’s Club U.S. slides 20–21 and operating release. [Presentation](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000168/earningspresentationfy27.htm).
- **J — BJ’s Wholesale Club Holdings, Form 10-Q for quarter ended October 31, 2026:** MD&A pp. 24–26. [SEC filing](https://www.sec.gov/Archives/edgar/data/1531152/000153115226000086/bj-20261031.htm).
- **K — Target Corporation, Form 10-K for year ended February 1, 2014:** Item 7, “Data Breach—Effect on Sales and Guest Loyalty.” [SEC filing](https://www.sec.gov/Archives/edgar/data/27419/000002741914000014/tgt-20140201x10k.htm).
- **L — Costco investor-relations newsroom and SEC company index:** used for the post-valuation-date cutoff check. [Costco newsroom](https://investor.costco.com/news/default.aspx), [SEC filing index](https://www.sec.gov/edgar/browse/?CIK=909832).

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | P1 used a flat 25% FY2028 weight although Costco’s filed 12-week Q1 segment revenue was only 22.09%–22.60% of FY2026 segment revenue `[A Note 11; B p. 15]`. | Confirmed; applied | **−$0.63** |
| R2 | Calculation error | The balance sheet grew $2,581 of net noncurrent operating assets with revenue while owner cash flow set other reinvestment to zero, causing equity-roll errors of $165.6–$282.5 `[A pp. 39, 41, 46, 52–54]`. | Confirmed; applied | **−$2.16** |
| R3 | Assumption | The challenge that O1–O4 are overlapping tails or omit an evidenced fifth cause is not supported: cohort replication, installed-moat maturity, gradual moat failure and discrete trust shock have distinct mechanisms `[A Items 1 and 1A; I; J; K]`. | Rejected | $0.00 |
| R4 | Assumption | The challenge to O1/O2 terminal moat eligibility is not supported because the retained barriers cover the whole company or its warehouse network, while pricing authority, Kirkland and digital are not used alone to gate `R` `[A pp. 3–8 and 20; G Retail (General) row]`. | Rejected | $0.00 |
| R5 | Assumption | Applying 4% to all $8 billion of operating cash is weak because reported cash includes card proceeds, but neither their annual average nor the post-dividend investable balance is disclosed `[A p. 42]`. | Rejected—insufficient basis for a replacement | $0.00 |
| R6 | Assumption | The August balance sheet is stale at the valuation date, but no fiscal 2027 Q1 balance sheet exists and prior-year seasonality cannot establish current cash, working capital or debt `[B pp. 7–8 and 21–22; L]`. | Rejected—unquantifiable | $0.00 |
| R7 | Calculation error | `r`, repeated discounting, the 1.00 probability sum, all terminal reinvestment formulas and all stated totals independently recompute; no further arithmetic error was found `[E; F; calculation script]`. | Rejected | $0.00 |
| R8 | Calculation error | O4’s stated haircuts recompute to $46,830.6 gross recovery, negative $25.01 unfloored per share and a $0.00 floor `[A p. 39; calculation script]`. | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Flywheel Extension | $406.15 | **$402.09** |
| O2 — Durable Maturity | $322.42 | **$319.48** |
| O3 — Moat Erosion | $128.79 | **$128.13** |
| O4 — Franchise Shock | $0.00 | **$0.00** (unfloored −$25.01) |
| Probability-weighted | $302.37 | **$299.59** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $491.31 | $339.42 | $382.78 | $384.81 |
| O2 | $384.87 | $272.75 | $301.32 | $314.47 |
| O3 | $147.27 | $113.23 | $117.44 | $117.44 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Flywheel Extension | 0.30 | $402.09 |
| O2 | Durable Maturity | 0.50 | $319.48 |
| O3 | Moat Erosion | 0.15 | $128.13 |
| O4 | Franchise Shock | 0.05 | $0.00 |
| PW | **Probability-weighted value** | **1.00** | **$299.59** |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|
| R1 | O1 | 0.30 -> 0.30 | $406.15 -> $405.17 |
| R1 | O2 | 0.50 -> 0.50 | $322.42 -> $321.80 |
| R1 | O3 | 0.15 -> 0.15 | $128.79 -> $128.65 |
| R2 | O1 | 0.30 -> 0.30 | $405.17 -> $402.09 |
| R2 | O2 | 0.50 -> 0.50 | $321.80 -> $319.48 |
| R2 | O3 | 0.15 -> 0.15 | $128.65 -> $128.13 |