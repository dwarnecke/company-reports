# ServiceNow refutation

The corrected probability-weighted scenario value is **$79.64 per share**, down from $80.77. Three applied valuation corrections reduce the unrounded weighted value by $1.136 per share. Two additional presentation errors do not affect value. The five outcomes and their probabilities remain unchanged.

**Security and date:** ServiceNow, Inc. common stock, NYSE: NOW; valuation date **November 9, 2026**. All dollar figures are USD millions except per-share amounts. Facts are identified from primary sources; calculations are derived; unresolved forecast choices remain judgments. Sources were retrieved November 9, 2026, through approximately 14:36 CST.

## Findings

### R1 — Period-1 revenue did not follow the model’s stated growth drivers

This is the largest confirmed error.

The model assigned P1 subscription-growth tests of 19%, 14%, 10% and 3%, but built revenue from separate unsupported quarterly total-revenue judgments. Consequently, the cash-flow schedules did not arithmetically correspond to their partition-test growth rates.

The correct comparable subscription base for the twelve months ending November 9, 2026 is:

`52/92 × Q4 2025 subscription + 9M26 subscription + 40/92 × Q4 2026 guidance midpoint`

`= 52/92 × 3,466 + 11,536 + 40/92 × 4,250 = 15,342.870`

The filing inputs are sourced facts: Q4 2025 subscription revenue was $3,466 million; 9M26 subscription revenue was $11,536 million; and Q4 2026 guidance was $4,245–$4,255 million. [ServiceNow, “Fourth Quarter and Full-Year 2025 Financial Results,” Exhibit 99.1, pp. 1 and 9](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000005/erq4fy25.htm); [ServiceNow, “Third Quarter 2026 Financial Results,” Exhibit 99.1, pp. 5 and 9](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000092/erq3fy26.htm).

| ID | Stated P1 subscription growth | Corrected P1 subscription | Original P1 total revenue | Corrected P1 total revenue | Per-share effect |
|---|---:|---:|---:|---:|---:|
| O1 | 19% | 18,258.0 | 19,010.3 | 18,805.8 | **$(1.38)** |
| O2 | 14% | 17,490.9 | 18,573.3 | 17,998.1 | **$(2.55)** |
| O3 | 10% | 16,877.2 | 18,014.6 | 17,417.2 | **$(1.53)** |
| O4 | 3% | 15,803.2 | 16,803.7 | 16,277.3 | **$(0.32)** |
| O5 | — | — | — | — | $0.00 |

The weighted effect is **$(1.72) per share**.

### R2 — Income on minimum operating cash was incorrectly removed

The model removed investment income associated with the $7,511 million of excess assets, which is correct, but also implicitly removed the income earned on the $1,500 million minimum operating-cash balance that remained in invested capital.

Q3 interest income was $69 million. Cash and marketable securities at September 30 were $6,961 million: $2,393 million cash, $2,214 million current marketable securities and $2,354 million long-term marketable securities. These are sourced facts from the [Q3 results, statement of operations p. 9](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000092/erq3fy26.htm) and [Q3 Form 10-Q, balance sheet p. 1](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

The observable-yield proxy is:

`69 × 4 / 6,961 = 3.9649%`

Applied to $1,500 million of operating cash, the annual pre-tax income is **$59.474 million**. This proxy is a judgment, but assigning zero income to an operating asset was unsupported. Adding the income, with the model’s 25% tax convention where pretax income is positive, increases value by:

- O1: **+$0.57**
- O2: **+$0.57**
- O3: **+$0.55**
- O4: **+$0.54**
- O5: $0.00
- Weighted: **+$0.56**

### R3 — The financing share used face principal instead of balance-sheet debt

The policy requires `L` to use the latest balance sheet’s debt. The model used $7,600 million of face principal. The Form 10-Q reports $2,086 million of short-term debt and $5,438 million of long-term debt after discounts and issuance costs, or **$7,524 million carrying value**. [ServiceNow, Q3 Form 10-Q, Note 11 “Debt,” pp. 18–19](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

Corrected invested capital and financing share are:

`Invested capital = 13,096 equity + 7,524 debt − 7,511 excess assets = 13,109`

`L = 7,524 / 13,109 = 57.3957%`

The model used 57.6413%. Correcting both opening interest expense and net borrowing increases value slightly:

- O1: **+$0.03**
- O2: **+$0.03**
- O3: **+$0.03**
- O4: **+$0.04**
- O5: $0.00
- Weighted: **+$0.03**

### R4 — Forecast impairments were absent from the GAAP income schedules

The partition tables forecast cumulative impairments, but the income schedules labeled as GAAP did not recognize them:

- O1: $0.2 billion by P5.
- O3: $0.5 billion in P2 and cumulative $1.5 billion, $2.5 billion and $3.5 billion in P3–P5.
- O4: cumulative $1.0 billion, $2.0 billion and $2.5 billion in P3–P5.

The corrected presentation records the incremental impairment in reported operating income and net income and then uses normalized net income in the owner-cash bridge. Because the impairment is noncash and normalization reverses the after-tax charge, this correction has **$0.00 per-share effect**. The tax deductibility of a future impairment cannot be established today, but it does not change normalized owner cash if the corresponding after-tax amount is reversed consistently.

### R5 — Terminal return on new capital was calculated incorrectly

The model’s `g / reinvestment rate` calculation used terminal NOPAT rather than the actual change in NOPAT, and its “balance-sheet ROIC” was average NOPAT divided by invested capital rather than the marginal return on new investment.

The appropriate cross-check is:

`Marginal RONIC = (NOPAT11 − NOPAT10) / (IC11 − IC10)`

Because `IC11 − IC10` equals terminal net investment, the corrected results are:

| ID | Correct marginal RONIC | `r` | Conclusion |
|---|---:|---:|---|
| O1 | 37.60% | 9.06% | Above hurdle |
| O2 | 31.07% | 9.06% | Above hurdle |
| O3 | 23.13% | 9.06% | Above hurdle |
| O4 | 11.07% | 9.06% | Modestly above hurdle |

The correction changes the terminal-economics disclosure but not the DCF cash flows, so its value effect is **$0.00**.

### Unresolved assumptions

**Terminal profitability.** O1’s 30.5% and O2’s 25.2% terminal GAAP operating margins remain aggressive relative to the 2021–2025 GAAP range of 4.36%–13.74%. Q3 2026 GAAP operating margin was 9.5%; the 32.5% non-GAAP measure excluded 15.5% of revenue in SBC, 5% in purchased-intangible amortization, 1% in business-combination costs and severance. [ServiceNow, Q3 results, GAAP-to-non-GAAP reconciliation pp. 13–19](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000092/erq3fy26.htm). Management’s targets—Rule of 60+, over $30 billion subscription revenue and SBC below 10% by 2029—provide contrary support but do not constitute a GAAP margin target. [ServiceNow, Q2 2026 results, “Financial Analyst Day” section](https://investor.servicenow.com/news/news-details/2026/ServiceNow-Reports-Second-Quarter-2026-Financial-Results/).

The evidence does not establish a replacement margin, so no correction is applied. Holding P8 operating-margin, D&A and capex ratios into the terminal year would change values by O1 $(2.74), O2 $(0.75), O3 $(4.52), O4 $(0.77), and **$(1.96) weighted**.

**Minimum operating cash.** The $1,500 million reserve is a judgment, not a company-disclosed minimum. Every additional $100 million reserved rather than treated as excess assets would reduce each operating outcome by $0.096 per share and the weighted value by $0.095. No correction is applied without an evidenced replacement.

**O5 common recovery.** A zero recovery is not contradicted by disclosed evidence, but neither is it established because the hypothetical operating shock and restructuring waterfall are unspecified. Every $1 billion distributed to common at P3 would add approximately **$0.74 to O5** and **$0.01 weighted**. No recovery is added.

**Balance-sheet timing.** The valuation uses the September 30 balance sheet on November 9. The company has not published a November 9 cash, debt or working-capital balance, so the 40-day gap cannot be corrected reliably. Its effect is unquantifiable from public evidence.

## Challenges that did not produce corrections

### Outcomes and probabilities

The partition remains mutually exclusive and exhaustive:

- O5 is tested first and absorbs every default, distressed exchange or restructuring future.
- O4 then absorbs sustained competitive or substitution-driven migration, including futures that might also show acquisition weakness.
- O3 requires an intact core and is tested before O1.
- O1 is assigned only after the earlier tests fail and its observable AI, subscription and owner-cash tests pass.
- O2 is the explicit residual, including futures in which disclosure ceases or no affirmative test is satisfied.

The priority order eliminates pairwise overlap. Cross-cutting cyber, regulatory and macro shocks are assigned by their observable business consequence. No omitted future or defective probability rationale was identified, so probabilities remain 29%, 40%, 17%, 13% and 1%, summing exactly to 1.00.

### Competitive advantages

No moat reclassification is supported. The model relied on embedded switching costs—not patents, AI product merit, partnerships, installed-base size or RPO—as the structural barrier supporting terminal excess returns. Customer-specific data migration, integrations, workflow rebuilding, retraining and validation costs are barriers already installed. AI-assisted migration, suite bundling, technical debt, regulatory loss and security failures were already identified as erosion channels.

The narrower government authorization position remains outcome-dependent. Product quality, ecosystem relationships, brand, data, gross margin and scale remain outside the moat classification. The terminal-margin uncertainty is therefore an assumption problem, not evidence that the moat classification itself was wrong. Relevant primary evidence remains the [2025 Form 10-K, Products and Risk Factors, pp. 4–48](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm) and [Q3 Form 10-Q, Note 10 “Performance Obligations,” p. 17](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

## Corrections and independent recomputation

**Constants —** `r = 9.06% = 4.86% + 4.20%`; valuation date November 9, 2026; diluted shares 1,045.986 million; excess assets $7,511 million; corrected `L = 57.3957%`; schedules in USD millions.

The 4.86% Treasury rate is the November 6, 2026 nominal 10-year par yield—the newest published observation before the valuation date. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/06/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). The 4.20% ERP is Damodaran’s October 1, 2026 trailing-12-month implied U.S. ERP with adjusted payout. [Damodaran, “Equity Risk Premiums,” October 1, 2026 panel](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Derived exactly: `0.0486 + 0.0420 = 0.0906`.

### TTM baseline recheck

| Line | FY2025 | 9M26 | 9M25 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 13,278 | 11,863 | 9,710 | **15,431** |
| Net income | 1,748 | 1,044 | 1,347 | **1,445** |
| D&A | 738 | 1,055 | 526 | **1,267** |
| Capex | 868 | 346 | 630 | **584** |
| Working-capital investment | (650) | 735 | 343 | **(258)** |

The inputs were re-read from the [2025 Form 10-K, statements of operations and cash flows, pp. 71 and 73](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm) and [Q3 Form 10-Q, statements of operations and cash flows, pp. 3 and 6](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

The TTM working-capital cash source was independently reconstructed:

| Component | FY2025 + 9M26 − 9M25 cash effect |
|---|---:|
| Accounts receivable | (610) |
| Deferred commissions cash investment | (885) |
| Prepaids and other assets | (406) |
| Accounts payable | 88 |
| Deferred revenue | 1,047 |
| Accrued and other liabilities | 338 |
| Deferred-commission amortization | 686 |
| **Net working-capital cash source** | **258** |

Therefore:

`Owner cash before other reinvestment and borrowing = 1,445 + 1,267 − 584 − (−258) = 2,386`

SBC remains expensed and was not added back. The original baseline was correct.

### Corrected period 1

| ID | Revenue | Versus Q3 annualized revenue | GAAP OM | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 18,805.8 | +14.50% | 14.0% | 658.2 / 3.5% | 1,654.9 / 8.8% | 25% |
| O2 | 17,998.1 | +9.58% | 13.0% | 593.9 / 3.3% | 1,601.8 / 8.9% | 25% |
| O3 | 17,417.2 | +6.05% | 10.0% | 522.5 / 3.0% | 1,602.4 / 9.2% | 25% |
| O4 | 16,277.3 | −0.89% | 8.0% | 406.9 / 2.5% | 1,546.3 / 9.5% | 25% |

Q3 total revenue was $4,106 million, or $16,424 million annualized. O1 remains more than 10% above that run rate because its representative path explicitly assumes 19% subscription growth over a later measurement window; this is an outcome judgment, not management guidance. Q4 guidance only covers subscription revenue and does not provide a P1 total-revenue midpoint.

### Corrected operating endpoints

| ID | P1 revenue | P10 revenue | P10 owner cash | P10 owner-cash margin | Terminal-forward revenue | Terminal owner cash |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 18,805.8 | 54,093.1 | 12,036.1 | 22.25% | 55,715.9 | 12,273.0 |
| O2 | 17,998.1 | 38,839.8 | 7,034.4 | 18.11% | 40,005.0 | 7,158.1 |
| O3 | 17,417.2 | 31,083.1 | 4,081.5 | 13.13% | 31,860.2 | 4,135.6 |
| O4 | 16,277.3 | 17,047.7 | 460.7 | 2.70% | 17,218.1 | 465.1 |

The corrected partition tests still assign the schedules properly:

- O1 has $34.36 billion subscription revenue and 19.68% owner-cash margin at P5, followed by a 21.71% average owner-cash margin in P6–P10. Its on-time test passes.
- O2 fails the earlier affirmative tests and remains the residual.
- O3 retains core renewal above 94%, $3.5 billion cumulative modeled impairment, sub-$1 billion acquisition-cohort ACV at P5 and consecutive sub-12% owner-cash margins.
- O4 still passes its competitive-displacement test in P3 and P4.
- O5 remains the formal default/restructuring path.

### Corrected valuation

| ID | PV P1–P10 cash | PV terminal | Excess assets | Equity value | Per share | No net borrowing | `r − 100bp` | `r + 100bp` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 42,481.2 | 85,079.0 | 7,511 | 135,071.2 | **$129.13** | $127.16 | $156.99 | $109.31 |
| O2 | 28,192.2 | 49,621.8 | 7,511 | 85,325.1 | **$81.57** | $80.25 | $97.92 | $69.92 |
| O3 | 14,976.1 | 26,483.8 | 7,511 | 48,970.9 | **$46.82** | $46.70 | $55.03 | $40.84 |
| O4 | 2,952.1 | 2,424.0 | 7,511 | 12,887.0 | **$12.32** | $13.63 | $12.99 | $11.81 |
| O5 | 0 | 0 | 0 | 0 | **$0.00** | $0.00 | $0.00 | $0.00 |

The discount factors were rebuilt by repeated decimal multiplication. Each operating balance sheet balances exactly at the displayed precision, and debt divided by invested capital remains within `5×10^-28` of corrected `L`. The probability total is exactly 1.00.

The reproducible calculation, including all ten annual periods, is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261109T192342Z-88e5/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | P1 cash-flow revenue was built from unsupported quarterly total-revenue judgments and did not equal the stated subscription-growth driver used in the partition tests. Correct the schedule from the comparable subscription base. | Confirmed | Yes | O1 −$1.38; O2 −$2.55; O3 −$1.53; O4 −$0.32; O5 $0.00; weighted **−$1.72**. |
| R2 | Assumption | Income on the $1.5bn operating-cash balance was removed with excess-asset income. Q3 interest and balance-sheet cash support a 3.9649% proxy; retain $59.474m annual pre-tax operating-cash income. | Confirmed | Yes | O1 +$0.57; O2 +$0.57; O3 +$0.55; O4 +$0.54; O5 $0.00; weighted **+$0.56**, estimate. |
| R3 | Calculation error | `L` used $7.600bn face principal rather than $7.524bn balance-sheet debt. Correct `L` from 57.6413% to 57.3957% and revise interest and borrowing. | Confirmed | Yes | O1 +$0.03; O2 +$0.03; O3 +$0.03; O4 +$0.04; O5 $0.00; weighted **+$0.03**. |
| R4 | Calculation error | Modeled impairments appeared in partition tests but not GAAP income. Show impairment in reported NI and reverse it in normalized NI used for owner cash. | Confirmed | Yes | O1/O3/O4 and weighted **$0.00**; presentation correction. |
| R5 | Calculation error | Terminal RONIC used terminal NOPAT rather than ΔNOPAT and average balance-sheet ROIC rather than ΔNOPAT/ΔIC. Replace the disclosure with marginal RONIC of 37.60%, 31.07%, 23.13% and 11.07%. | Confirmed | Yes | All outcomes and weighted **$0.00**; valuation cash flows unchanged. |
| R6 | Assumption | O1/O2 terminal GAAP margins substantially exceed filed history; management’s non-GAAP targets do not settle GAAP durability. Retain only as an unresolved judgment. | Unresolved | No | P8-ratio sensitivity: O1 −$2.74; O2 −$0.75; O3 −$4.52; O4 −$0.77; O5 $0.00; weighted **−$1.96**, estimate. |
| R7 | Assumption | The $1.5bn minimum operating-cash balance is not company-disclosed. No evidenced replacement is available. | Unresolved | No | Per $100m higher reserve: O1–O4 −$0.10 each; O5 $0.00; weighted **−$0.09**, estimate. |
| R8 | Assumption | O5 zero recovery cannot be established without the size and priority of the hypothetical restructuring claims. | Unresolved | No | Per $1bn P3 common recovery: O5 **+$0.74**; weighted **+$0.01**, estimate; other outcomes $0.00. |
| R9 | Assumption | September 30 balances are used on November 9; no valuation-date balance sheet exists. | Unresolved | No | Cannot compute: November 9 cash, debt and working-capital balances are missing. |
| R10 | Assumption | Challenge that outcomes overlap or omit futures. The ordered O5/O4/O3/O1 tests and O2 residual assign every future once. | Rejected | No | All outcomes and weighted **$0.00**. |
| R11 | Assumption | Challenge that product merit, RPO, partnerships or installed-base size were improperly treated as moats. They were excluded; only installed switching costs and narrow regulatory access were classified as barriers. | Rejected | No | All outcomes and weighted **$0.00**. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 AI Orchestrator | $129.92 | **$129.13** |
| O2 Workflow Compounder | $83.52 | **$81.57** |
| O3 Acquisition Overreach | $47.77 | **$46.82** |
| O4 Platform Displacement | $12.06 | **$12.32** |
| O5 Capital Distress | $0.00 | **$0.00** |
| **Probability-weighted** | **$80.77** | **$79.64** |

Before corrections, the independent script reproduced the model at $129.921694, $83.524033, $47.765897 and $12.060135 per share. The unrounded weighted change is −$1.136158; independently rounded effects and displayed endpoints therefore need not sum visually to the same cent.

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Orchestrator | 29% | **$129.13** |
| O2 | Workflow Compounder | 40% | **$81.57** |
| O3 | Acquisition Overreach | 17% | **$46.82** |
| O4 | Platform Displacement | 13% | **$12.32** |
| O5 | Capital Distress | 1% | **$0.00** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 29% → 29% | $129.92 → $128.54 |
| R1 | O2 | 40% → 40% | $83.52 → $80.98 |
| R1 | O3 | 17% → 17% | $47.77 → $46.24 |
| R1 | O4 | 13% → 13% | $12.06 → $11.74 |
| R2 | O1 | 29% → 29% | $128.54 → $129.11 |
| R2 | O2 | 40% → 40% | $80.98 → $81.54 |
| R2 | O3 | 17% → 17% | $46.24 → $46.78 |
| R2 | O4 | 13% → 13% | $11.74 → $12.28 |
| R3 | O1 | 29% → 29% | $129.11 → $129.13 |
| R3 | O2 | 40% → 40% | $81.54 → $81.57 |
| R3 | O3 | 17% → 17% | $46.78 → $46.82 |
| R3 | O4 | 13% → 13% | $12.28 → $12.32 |
| R4 | O1 | 29% → 29% | $129.13 → $129.13 |
| R4 | O3 | 17% → 17% | $46.82 → $46.82 |
| R4 | O4 | 13% → 13% | $12.32 → $12.32 |
| R5 | O1 | 29% → 29% | $129.13 → $129.13 |
| R5 | O2 | 40% → 40% | $81.57 → $81.57 |
| R5 | O3 | 17% → 17% | $46.82 → $46.82 |
| R5 | O4 | 13% → 13% | $12.32 → $12.32 |