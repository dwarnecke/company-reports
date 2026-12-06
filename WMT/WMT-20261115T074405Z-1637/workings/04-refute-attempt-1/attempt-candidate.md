# Walmart Inc. — Refute Stage

**Conclusion:** Two applied corrections raise the probability-weighted scenario value from **$32.29 to $32.91 per share**. Outcomes and probabilities remain unchanged.

**Prominent correction:** the research stage’s statement that the August 28, 2026 Form 10-Q was Walmart’s “latest available filing” was wrong. It was the latest financial statement, but Walmart filed an October 23 Form 8-K covering a substantial debt offering before the November 15 valuation date.

Labels: **S** = sourced fact, **D** = derived calculation, **J** = judgment. USD millions except per-share amounts. All linked sources were retrieved November 15, 2026, 02:35–02:48 CST.

## Findings

### R1 — Pre-valuation debt offering omitted

Walmart issued $3.0 billion of U.S.-dollar notes and C$5.0 billion of Canadian-dollar notes on October 23, 2026. The eight tranches carry coupons of 4.15%–5.55%; net proceeds after underwriting discounts and offering expenses were $2,983.579 million and C$4,975.861 million. Walmart said proceeds were for general corporate purposes, potentially including debt repayment or refinancing. [Walmart, October 23, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/104169/000119312526429539/d184548d8k.htm); [USD prospectus supplement, “Use of Proceeds” and “Capitalization,” pp. S-8–S-9](https://www.sec.gov/Archives/edgar/data/104169/000119312526427921/d38470d424b5.htm); [CAD prospectus supplement, pp. S-11–S-13](https://www.sec.gov/Archives/edgar/data/104169/000119312526427928/d61801d424b5.htm).

The latest published exchange rate by the valuation date was C$1.4106 per U.S. dollar on November 6. [Federal Reserve, H.10 release dated November 9, 2026, Canada row](https://www.federalreserve.gov/releases/h10/Current/default.htm).

Using that rate:

- New principal = $3,000 + C$5,000 / 1.4106 = **$6,544.59 D**.
- Net proceeds = $2,983.579345 + C$4,975.860825 / 1.4106 = **$6,511.06 D**.
- Annual coupon interest = **$323.93 D**.
- Opening debt becomes **$63,787.59 D**.
- Cash becomes **$18,040.06 D**.

Retaining the research-stage $13.5 billion operating-cash requirement—$5.0 billion non-transferable plus an $8.5 billion minimum—produces $4,540.06 million of new excess cash, $163,095 million of operating invested capital, and:

\[
L=63{,}787.59/163{,}095=39.11\%.
\]

Excess assets become $4,867 million of investments plus $4,540.06 million of excess cash, or **$9,407.06 million**.

This is applied using Walmart’s pro-forma capitalization presentation. Its exact November 15 use of the proceeds is unresolved; if proceeds had already repaid other debt, both the debt and excess-cash adjustments would be smaller.

### R2 — Forecast timing was not implemented as described

The model said period 1 was a blend of 2.5 months at the FY2027 guided rate and 9.5 months at the outcome’s next-year rate. The schedule instead applied one full growth step to TTM revenue. Its later “component build” solved algebraically for whatever next-year run rate reproduced that already-modeled amount, so it was not an independent component forecast.

I corrected every period using fiscal-year run rates:

\[
P_t=\frac{2.5}{12}F_{t-1}+\frac{9.5}{12}F_t.
\]

For period 1, \(F_0\) is the $745,255 million FY2027 total-revenue proxy allocated using the latest-quarter segment mix, and \(F_1\) is the outcome’s first forward fiscal run rate. Period 11 similarly blends fiscal year 10 with a fiscal year 11 grown at terminal \(g\).

Walmart’s formal guidance was constant-currency net-sales growth of 4%–5%, adjusted operating-income growth of 7%–8.5%, capex near 4% of net sales and a 23.5%–24.5% tax rate. [Walmart Q2 FY2027 earnings release, p. 5, “Fiscal year 2027”](https://corporate.walmart.com/content/dam/corporate/documents/newsroom/2026/08/20/walmart-releases-q2-fy27-earnings/q2-fy27-earnings-release.pdf).

This timing correction reduces the weighted value by **$0.21 per share**.

### R3 — Pre-fade sensitivity used the wrong interest rates

In periods 6–10, the pre-fade calculation used the held year-5 index for both operating assumptions and interest rates. That unintentionally held interest at 4.45% instead of retaining the chronological 4.55%–4.75% refinancing path.

The base DCF was unaffected. With original model inputs, the corrected pre-fade sensitivities are:

| Outcome | Reported | Corrected | Effect |
|---|---:|---:|---:|
| O1 | $40.51 | $40.29 | $(0.22) |
| O2 | $31.79 | $31.56 | $(0.23) |
| O3 | $24.27 | $24.04 | $(0.23) |
| O4 | $0.82 | $0.61 | $(0.21) |

### R4 — Investment classification remains unproven

The model treats all $4,867 million of investments as excess assets. The filing identifies $860 million of Level 1 equity, $2,781 million of Level 2 equity and $1,226 million of Level 3 debt investments; it also says the balance includes certain equity-method investments for which Walmart elected the fair-value option. It does not establish that every investment is non-operating, readily distributable or free of tax leakage. [Walmart Q2 FY2027 Form 10-Q, Note 4, pp. 9–10](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000154/wmt-20260731.htm).

The issue is unresolved and not applied. If none qualified as excess, the downward bound would be **$0.61 per share** in every outcome and the weighted value. This bound is not combined into another scenario value.

### R5 — Operating interest income cannot be separated

The filing reports $352 million of TTM interest income, while the model forecasts gross debt interest and excludes all interest income. Exclusion is correct for income from separately valued investments, but the filing does not allocate interest income between those investments and operating cash. [Walmart Q2 FY2027 Form 10-Q, ROI reconciliation, pp. 19–20](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000154/wmt-20260731.htm).

This remains unresolved and unapplied. Assuming, as an intentionally generous upper bound, that all $352 million is recurring operating interest income and grows with revenue would add:

| Outcome | Upper-bound effect |
|---|---:|
| O1 | +$0.55 |
| O2 | +$0.53 |
| O3 | +$0.51 |
| O4 | +$0.42 |
| Weighted | **+$0.53** |

This finding is not combined with any other weighted value.

## Corrections and independent checks

### Rate, shares and TTM baseline

The hurdle rate is confirmed:

\[
r=5.15\%+4.41\%=9.56\%.
\]

The Treasury table identifies 5.15% as the November 13 nominal 10-year par yield. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Damodaran reports a 4.41% November 1 implied ERP using trailing-12-month adjusted payout. [Damodaran, “Equity Risk Premiums,” November 1 current-ERP line](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The diluted count remains **7,957.746241 million D**: 7,933.746241 million cover-page shares on August 26 plus 24 million of latest-quarter treasury-stock-method dilution. [Walmart Q2 FY2027 Form 10-Q, cover and Note 2, p. 9](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000154/wmt-20260731.htm).

The TTM baseline independently reproduces:

| Line | FY2026 | Current YTD | Prior-year YTD | TTM |
|---|---:|---:|---:|---:|
| Revenue | 713,163 | 365,688 | 343,011 | **735,840 D** |
| Net income attributable to Walmart | 21,893 | 11,696 | 11,513 | **22,076 D** |
| D&A | 14,203 | 7,746 | 6,856 | **15,093 D** |
| Capex | 26,642 | 14,181 | 11,409 | **29,414 D** |
| Working-capital investment | (752) | 2,663 | 1,149 | **762 D** |

Mechanical owner cash flow also reproduces:

\[
22{,}076+15{,}093-29{,}414-762-53+6{,}864
=\mathbf{13{,}804}.
\]

The source figures are in [Walmart FY2026 Form 10-K, statements of income and cash flows, pp. 52 and 56](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm) and [Walmart Q2 FY2027 Form 10-Q, pp. 3, 7 and 14–16](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000154/wmt-20260731.htm).

The five-year margin, D&A, capex, working-capital and SBC histories also reproduce from the FY2022–FY2026 filings. No correction was found in those ratios or the one-off register.

### Corrected period 1

| ID | Revenue | Operating margin | D&A | Capex | Tax | Interest | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 767,991.65 | 4.54% | 15,743.83 | 29,567.68 | 24.0% | 2,384.68 | 15,424.99 |
| O2 | 764,519.10 | 4.43% | 15,672.64 | 29,051.73 | 24.0% | 2,384.68 | 14,933.67 |
| O3 | 758,918.11 | 4.01% | 15,557.82 | 29,597.81 | 24.0% | 2,384.68 | 11,681.08 |
| O4 | 748,051.59 | 2.57% | 15,709.08 | 29,922.06 | 24.5% | 2,384.68 | 2,297.88 |

The latest-quarter annualized revenue run rate remains $751,748 million. O1 and O2 are respectively 3.05% and 2.58% above the $745,255 million guidance proxy because 9.5 months fall in the following fiscal year and those outcomes retain stronger International and Sam’s Club growth. O3 and O4 retain lower margins because price defense and inadequate digital-investment conversion are their defining mechanisms.

Management’s evidence still supports the distinctions among outcomes: global ecommerce grew 23%, advertising 38%, marketplace 52%, and U.S. ecommerce produced high-single- to low-double-digit incremental margins, while absolute platform profit remains undisclosed. [Walmart Q2 FY2027 call transcript, pp. 6 and 12–13](https://corporate.walmart.com/content/dam/corporate/documents/newsroom/2026/08/20/walmart-releases-q2-fy27-earnings/q2-fy27-earnings-call-transcript.pdf).

### Corrected valuation

| ID | PV of periods 1–10 | PV of terminal value | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|
| O1 | 147,499.57 | 195,144.43 | 9,407.06 | 352,051.06 | **$44.24** |
| O2 | 117,019.28 | 131,678.04 | 9,407.06 | 258,104.39 | **$32.43** |
| O3 | 90,519.24 | 93,150.65 | 9,407.06 | 193,076.95 | **$24.26** |
| O4 | 7,965.94 | 13,212.53 | 9,407.06 | 30,585.53 | **$3.84** |

Corrected sensitivities:

| ID | `r − 100bp` | Base | `r + 100bp` | No net borrowing | Pre-fade ratios held |
|---|---:|---:|---:|---:|---:|
| O1 | $51.99 | **$44.24** | $38.44 | $38.09 | $40.82 |
| O2 | $37.73 | **$32.43** | $28.46 | $25.41 | $32.22 |
| O3 | $27.97 | **$24.26** | $21.45 | $17.11 | $24.80 |
| O4 | $4.32 | **$3.84** | $3.48 | $0.00 | $1.44 |

O4’s no-borrowing value remains below zero before application of the common-equity floor.

### Terminal economics and balance-sheet checks

| ID | Terminal revenue | Terminal owner cash | Net investment | Reinvestment rate | Implied RONIC | Balance-sheet RONIC |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 1,131,760.65 | 34,330.58 | 14,147.01 | 29.47% | 8.48% | 8.66% |
| O2 | 1,072,345.01 | 23,165.32 | 16,621.35 | 43.18% | 5.79% | 5.78% |
| O3 | 1,028,340.49 | 16,967.72 | 16,967.62 | 52.07% | 4.32% | 4.32% |
| O4 | 866,416.61 | 2,653.64 | 16,028.71 | 91.36% | 1.64% | 1.66% |

All terminal returns on new capital remain below the 9.56% hurdle. No terminal value therefore requires a return above `r` to be carried by a moat.

The two research-stage moat classifications survive review:

- The installed store, club and distribution network is already in place and provides local fulfillment access that a new entrant cannot reproduce without substantial sites, inventory and sunk investment.
- Integrated scale and logistics have a demonstrated cost mechanism. Walmart disclosed more than 20% lower unit costs in next-generation fulfillment centers, expected to exceed 30%, although automation itself remains classified as a capability rather than a separate moat because rival inability to copy it is unproven. [Walmart 2025 Investment Community Meeting, pp. 46–47](https://corporate.walmart.com/content/dam/corporate/documents/newsroom/events/walmart-investment-community-meeting-and-q-and-a-session/icm-2025-prepared-remarks-and-q-and-a.pdf).

Rival replication, declining network utilization, substitution and execution failure remain the identified erosion channels. No moat reclassification or signed valuation change is warranted.

The four outcomes remain causally distinct, and their tails do not overlap: platform monetization, ordinary store-led compounding, sustained price defense, and failed investment conversion followed by retrenchment. The October financing confirms market access rather than supporting a separate default outcome. Probabilities sum exactly to 1.000000000.

The independent script reproduced the original four modeled values before applying corrections, reconciled all 40 corrected owner-cash bridges, balanced all 40 operating balance sheets, and maintained corrected `L` in every base period. Calculations are in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261115T074405Z-1637/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Outside discrepancy | The earlier work missed Walmart’s October 23, 2026 $3.0b plus C$5.0b note offering. The 8-K and prospectuses establish principal, coupons and net proceeds; use of proceeds by November 15 is not disclosed. Correct using the issuer’s pro-forma capitalization, valuation-date FX and the existing operating-cash judgment. | **Partly confirmed**: offering confirmed; subsequent use unresolved | **Yes** | **Estimate:** O1 +$0.77; O2 +$0.85; O3 +$0.87; O4 +$0.85; weighted +$0.83. Effects use unrounded values. |
| **R2** | Calculation error | The period-1 “component build” backed into a next-year run rate after the schedule had already applied a full TTM growth step. Rebuild every period as 2.5/12 of the prior fiscal run rate plus 9.5/12 of the current run rate. | **Confirmed** | **Yes** | O1 $(0.29); O2 $(0.21); O3 $(0.14); O4 $(0.02); weighted **$(0.21)**. |
| **R3** | Calculation error | The pre-fade sensitivity indexed interest with the held year-5 operating index, freezing interest at 4.45% in periods 6–10. Interest must retain its chronological path. | **Confirmed** | **Yes** | Base values: O1–O4 $0.00; weighted $0.00. Supplementary pre-fade effect: O1 $(0.22), O2 $(0.23), O3 $(0.23), O4 $(0.21); weighted $(0.23). |
| **R4** | Assumption | The filing does not establish that all $4.867b of Level 1–3 investments—including certain fair-valued equity-method interests—are non-operating and distributable without tax or liquidity deductions. Do not change without composition and tax-basis evidence. | **Unresolved** | **No** | Downward bound if none qualifies: **$(0.61)** in each outcome and weighted value. |
| **R5** | Assumption | Walmart reports $352m of TTM interest income, but does not allocate it between operating cash and separately valued investments. The model excludes all of it. Do not add income that may already be represented by the separately valued assets. | **Unresolved** | **No** | Upper bound: O1 +$0.55; O2 +$0.53; O3 +$0.51; O4 +$0.42; weighted +$0.53. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Platform Flywheel | $43.76 | **$44.24** |
| O2 — Store-Led Compounder | $31.79 | **$32.43** |
| O3 — Price Defense | $23.53 | **$24.26** |
| O4 — Omnichannel Retrenchment | $3.02 | **$3.84** |
| Probability-weighted scenario value | $32.29 | **$32.91** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Flywheel | 30% | **$44.24** |
| O2 | Store-Led Compounder | 45% | **$32.43** |
| O3 | Price Defense | 20% | **$24.26** |
| O4 | Omnichannel Retrenchment | 5% | **$3.84** |
| **Total** | **Scenario value** | **100%** | **$32.91** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | O1 | 30% → 30% | $43.76 → $44.53 |
| R1 | O2 | 45% → 45% | $31.79 → $32.64 |
| R1 | O3 | 20% → 20% | $23.53 → $24.40 |
| R1 | O4 | 5% → 5% | $3.02 → $3.86 |
| R2 | O1 | 30% → 30% | $44.53 → **$44.24** |
| R2 | O2 | 45% → 45% | $32.64 → **$32.43** |
| R2 | O3 | 20% → 20% | $24.40 → **$24.26** |
| R2 | O4 | 5% → 5% | $3.86 → **$3.84** |
| R3 | O1 | 30% → 30% | $44.24 → $44.24; pre-fade sensitivity corrected |
| R3 | O2 | 45% → 45% | $32.43 → $32.43; pre-fade sensitivity corrected |
| R3 | O3 | 20% → 20% | $24.26 → $24.26; pre-fade sensitivity corrected |
| R3 | O4 | 5% → 5% | $3.84 → $3.84; pre-fade sensitivity corrected |