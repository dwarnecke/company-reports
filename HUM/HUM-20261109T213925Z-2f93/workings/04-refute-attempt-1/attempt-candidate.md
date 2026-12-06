# Humana Inc. — Refute stage

**Valuation date:** November 9, 2026  
**Security:** Humana Inc. common stock, NYSE: HUM  
**Corrected probability-weighted scenario value:** **$283.72 per share**, down **$6.59** from $290.31.

Three findings change the valuation:

1. The hurdle rate used stale observations. The correct valuation-date rate is **9.29%**, not 9.06%.
2. The model omitted Humana’s signed approximately **$900 million Gentiva divestiture** from period 1.
3. The financing share did not reflect the October BlackRock transaction, which management said would lower debt-to-capital by approximately 130 basis points.

A fourth calculation error affected only the pre-fade sensitivity, not the representative-path values. Outcomes and probabilities remain unchanged.

Unless stated otherwise, dollar amounts are USD millions, per-share effects are dollars, filing figures are sourced facts, reproduced arithmetic is derived, and forecast treatments are judgments. Sources were retrieved November 9, 2026 at approximately 16:43 CST.

## Findings

### R1 — The hurdle rate was understated

The model used the November 6 Treasury yield of 4.86% and the prior-month 4.20% ERP. The newest observations available on the valuation date are:

- **4.88%** nominal 10-year Treasury par yield on November 9, 2026. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” 11/09/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- **4.41%** trailing-12-month adjusted-payout implied ERP dated November 1, 2026. The same source identifies 4.20% as the previous month. [Aswath Damodaran, “Equity Risk Premiums,” November 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Therefore:

`r = 0.0488 + 0.0441 = 0.0929`, or **9.29%**.

This lowers O1 by $19.04, O2 by $12.97 and O3 by $2.34. O4 and O5 remain at the common-equity floor. The weighted effect is **−$10.14**.

### R2 — The signed Gentiva sale was omitted

Humana signed a definitive agreement to sell all or substantially all of its Gentiva minority interest. The agreement valued the interest at approximately $900 million, with proceeds intended for general corporate purposes. [Humana, “Humana Announces Agreement to Divest Minority Interest in Gentiva,” p. 1](https://humana.gcs-web.com/static-files/2ef560fc-8ccf-4f8c-b943-07501ce422cd).

The latest filed prepared remarks then said the transaction was expected to close in the fourth quarter of 2026. [Humana, Q3 2026 prepared remarks, Exhibit 99.3, p. 5, “Capital Deployment & Balance Sheet”](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/a3q2026humanaincpostedrema.htm).

The original DCF neither received the sale proceeds nor separately valued the investment. I therefore include it once as a period-1 divestiture receipt. Because tax basis, tax, fees and final net proceeds are not disclosed, the central correction conservatively taxes the entire $900 million at the model’s 25.5% rate:

- Pretax proceeds: $900.0, sourced fact.
- Modeled net proceeds: `900 × (1 − 0.255) = $670.5`, judgment and derived.
- Period-1 present value: `670.5 / 1.0929 = $613.505`, derived.
- Effect on each positive-equity outcome: `613.505 / 121.83725 = $5.04` per share.
- Weighted effect: **+$4.53**.

If the whole $900 million were available before taxes and fees, the upper effect would be $6.76 for O1–O3 and $6.08 weighted. That upper amount is not applied.

### R3 — The financing share ignored the completed BlackRock transaction

The model used the September 30 balance sheet as a November 9 proxy. But the BlackRock clinic transaction closed in October, before the valuation date.

At September 30, the former WCAS arrangements carried an approximately $1.2 billion net option liability. The new arrangement removed the put and was expected to create an initial approximately $255 million option liability. [Humana Q3 2026 Form 10-Q, Note 5, pp. 17–19](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm).

Management quantified the expected effect as an approximately 130-basis-point reduction in GAAP debt-to-capital during the fourth quarter. [Humana Q3 2026 prepared remarks, Exhibit 99.3, p. 5](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/a3q2026humanaincpostedrema.htm).

I translate that sourced change into the policy’s financing share as follows:

- Filed debt-to-capital: 40.9%.
- Pro forma ratio: `40.9% − 1.3% = 39.6%`.
- Implied capital increase at unchanged $12,504 debt:

`12,504 / 0.396 − 12,504 / 0.409 = $1,003.630`.

- Pro forma operating invested capital:

`31,301 + 1,003.630 = $32,304.630`.

- Corrected financing share:

`L = 12,504 / 32,304.630 = 0.3870652545`, or **38.7065%**, versus 39.9476%.

The lower lender-funded share reduces owner cash in the positive-investment outcomes. Its sequential effects are O1 −$2.02, O2 −$1.18, O3 −$0.28 and **−$0.98 weighted**. Applying management’s GAAP ratio change to the policy’s invested-capital ratio is a labeled estimate.

### R4 — The pre-fade sensitivity did not do what its description said

The original code described the sensitivity as holding period-5 operating and reinvestment ratios “through the terminal year.” It actually substituted period-5 ratios only in the terminal calculation; periods 6–10 continued to use the faded schedule.

I corrected the sensitivity by holding period-5 Insurance and CenterWell margins, corporate cost ratio, capex, D&A, working-capital and CenterWell reinvestment ratios throughout periods 6–10 and the terminal year.

| Outcome | Corrected representative value | Full pre-fade hold | Sensitivity effect |
|---|---:|---:|---:|
| O1 | 496.05 | 554.40 | +58.35 |
| O2 | 369.24 | 415.30 | +46.06 |
| O3 | 75.26 | 63.94 | −11.32 |
| O4 | 0.00 | 0.00 | 0.00; unfloored value is −133.85 |
| O5 | 0.00 | 0.00 | 0.00 |
| **Weighted** | **283.72** | **313.82** | **+30.10** |

This corrects the sensitivity disclosure only. It is not evidence that the faded ratios are wrong, so it does not change the representative DCFs.

### R5 — Same-day debt tender is material but cannot yet be applied

At 8:23 a.m. EST on the valuation date, Humana announced cash tender offers for eight note series, subject to a **$1.5 billion aggregate purchase-price cap**. Pricing is scheduled for November 16 and settlement for November 18. The offer can be changed or terminated and the funding source was not disclosed. [Humana, “Humana Commences Offers to Purchase for Cash Certain of its Outstanding Debt Securities,” terms table and offer conditions](https://humana.gcs-web.com/news-releases/news-release-details/humana-commences-offers-purchase-cash-certain-its-outstanding).

The announcement was omitted from the earlier work. It is not applied because the accepted principal, purchase price, completion and funding mix were not observable on November 9.

An illustrative full-cap, cash-funded repayment under the corrected model produces:

| Outcome | Illustrative effect |
|---|---:|
| O1 | −3.60 |
| O2 | −3.89 |
| O3 | −4.35 |
| O4 | 0.00 at the floor |
| O5 | 0.00 at the floor |
| **Weighted** | **−3.56** |

This is only an estimate. Actual targeted coupons, November 16 prices, funding from Gentiva proceeds or new borrowings, and the amount tendered could materially change it.

### R6 — Post-Gentiva equity-method losses remain unresolved

Humana’s model forecasts equity-method losses at 0.03% of revenue after the expected Gentiva sale. Gentiva itself lost $84 million in 2025, while Humana owned approximately 35%; Humana’s total 2025 equity-method loss was $102 million. [Humana 2025 Form 10-K, Note 4, “Equity Method Investments,” pp. 82–83, and Consolidated Statements](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm).

The filing does not disclose Gentiva’s share of Humana’s 2026 $52 million nine-month equity-method loss, and the model’s 0.03% may already be intended as a normalization for the remaining clinic and other ventures. Removing an additional loss cannot be sourced precisely, so no additional correction is applied. The likely direction would be positive if part of the forecast loss is still Gentiva-related.

### R7 — The outcomes, probabilities and moat classifications withstand challenge

The ordered partition remains mutually exclusive and exhaustive:

1. O5 overrides every operating outcome upon default, restructuring, rehabilitation, bankruptcy or distress sale.
2. O4 is tested next and requires survival plus two consecutive sub-80%-of-baseline individual-MA readings and a confirming scale or owner-cash condition.
3. O1 is tested only after O5 and O4 are excluded and requires both financial thresholds and primary evidence that integration improves economics.
4. O3 then captures repeated owner-cash margins no greater than 1%.
5. O2 receives every residual solvent future.

The schedule tests remain internally consistent:

- O1 meets its P5 and P10 external-revenue and segment-margin tests and has three qualifying owner-cash measurements.
- O2 fails the O1 evidence/economics tests and avoids the O3 and O4 tests, making it the residual.
- O3 records owner-cash margins below 1% often enough to qualify by P6.
- O4 is below 80% of baseline individual-MA membership at P3 and P4 and also loses CenterWell scale.
- O5’s capital event occurs in P2.

The probability sum remains exactly 1.00. The balance-sheet disclosures and debt tender do not contradict the probability rationales sufficiently to change them.

No moat is reclassified:

- Home-health certificates, licenses and reimbursement standing remain structural legal barriers, but impairments and reimbursement pressure continue to limit their economic durability.
- TRICARE is correctly time-boxed and does not support terminal excess returns after its option period.
- Provider scale and the CenterWell ecosystem remain outcome-dependent.
- Stars, national share, management targets, recurring premiums and market growth remain correctly excluded as moats.

Terminal return tests also remain conservative relative to the corrected 9.29% hurdle:

| Outcome | `g / reinvestment rate` | Incremental NOPAT / invested capital |
|---|---:|---:|
| O1 | 8.86% | 8.60% |
| O2 | 8.99% | 8.77% |
| O3 | 8.84% | 8.71% |
| O4 | 0.00% | 0.00% |
| O5 | 0.00% | 0.00% |

Because none exceeds `r`, no unsupported structural moat is being used to create terminal excess returns.

# Corrections and recomputation

## Trailing-twelve-month baseline

The baseline is independently re-derived as fiscal 2025 plus nine months 2026 less nine months 2025.

| Line | FY 2025 | 9M 2026 | 9M 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 129,664 | 121,670 | 97,149 | **154,185** |
| Net income attributable to Humana | 1,188 | 2,042 | 1,984 | **1,246** |
| D&A cash-flow addbacks | 824 | 569 | 630 | **763** |
| Capex | 546 | 390 | 344 | **592** |
| Working-capital investment | 1,797 | (2,477) | 360 | **(1,040)** |
| SBC already expensed | 241 | 183 | 193 | **231** |
| Acquisition reinvestment | 81 | 1,007 | 5 | **1,083** |
| Net borrowing | 528 | 779 | 705 | **602** |

Sources: [Humana 2025 Form 10-K, Consolidated Statements of Income and Cash Flows](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm); [Humana Q3 2026 Form 10-Q, Consolidated Statements of Income and Cash Flows, pp. 3–8](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm).

The policy owner-cash bridge also reproduces:

| Component | Amount |
|---|---:|
| Net income attributable to common | 1,246 |
| Plus D&A | 763 |
| Less capex | (592) |
| Less working-capital investment | +1,040 |
| Plus net borrowing | 602 |
| **Owner cash before acquisitions** | **3,059** |
| Less acquisition reinvestment | (1,083) |
| **Owner cash after acquisitions** | **1,976** |

SBC remains expensed and is not added back.

## Corrected constants

| Constant | Corrected amount | Status |
|---|---:|---|
| Treasury 10-year | 4.88% | Sourced fact, November 9 |
| Implied ERP | 4.41% | Sourced fact, November 1 |
| `r` | **9.29%** | Derived |
| Diluted shares | 121.83725 million | Unchanged |
| Opening excess cash | $28 million | Unchanged |
| Debt | $12,504 million | Sourced fact |
| Original invested capital | $31,301 million | Derived |
| BlackRock pro forma capital increase | $1,003.630 million | Derived estimate |
| Pro forma invested capital | $32,304.630 million | Derived estimate |
| Corrected `L` | **38.7065%** | Derived estimate |

## Period-1 and timing check

Period 1 remains November 10, 2026 through November 9, 2027, constructed from 52/92 of remaining fourth-quarter 2026 plus 313/365 of 2027. Cash flows through November 9 are not counted as future receipts.

The operating forecasts still compare as follows:

| Outcome | Revenue | Pretax margin | Capex | D&A |
|---|---:|---:|---:|---:|
| O1 | 168,545.2 | 1.48% | 807.9 | 842.4 |
| O2 | 166,024.0 | 1.02% | 753.3 | 829.8 |
| O3 | 163,076.5 | 0.10% | 712.6 | 815.0 |
| O4 | 152,594.9 | (1.49)% | 539.7 | 762.6 |
| O5 | 148,486.4 | (3.31)% | 464.0 | 742.1 |
| FY26 guide or estimate | ≥160,000 | Insurance approximately breakeven | ≈650 | ≈760 model estimate |
| Q3 annualized run rate | 164,632 | (0.25)% | 548 | 748 |

O1–O2 revenue and capex differences remain supported by their mostly-2027 timing, price/mix recovery and historical capital ratios. O4–O5 intentionally contradict management guidance because those outcome mechanisms assume scale loss or capital failure.

The Gentiva correction is recorded separately as a period-1 divestiture receipt rather than revenue or recurring operating margin. The BlackRock transaction changes opening financing capacity but not period-1 operating revenue.

## DCF reconciliation

The independent script rebuilds each outcome from its segment drivers, margins, reinvestment ratios, interest, taxes and owner-cash bridge without importing the model-stage script. Before changing assumptions, it exactly reproduces every reported per-share value.

| Outcome | Original explicit PV | Original terminal PV | Original unfloored value/share |
|---|---:|---:|---:|
| O1 | 26,710.2 | 35,651.8 | 512.08 |
| O2 | 21,221.1 | 24,848.5 | 378.35 |
| O3 | 4,052.1 | 4,794.4 | 72.84 |
| O4 | (9,893.6) | 1,871.9 | (65.61) |
| O5 | (13,165.1) | — | (107.83) |

After applying R1–R3:

| Outcome | Corrected explicit PV, including Gentiva | Corrected terminal PV | Corrected unfloored value/share | Reported value/share |
|---|---:|---:|---:|---:|
| O1 | 26,927.5 | 33,481.6 | 496.05 | **496.05** |
| O2 | 21,537.5 | 23,421.9 | 369.24 | **369.24** |
| O3 | 4,592.5 | 4,548.5 | 75.26 | **75.26** |
| O4 | (9,253.2) | 1,797.8 | (60.96) | **0.00** |
| O5 | (12,540.3) | — | (102.70) | **0.00** |

The maximum reproduced owner-cash bridge error is zero. The maximum operating-balance-sheet identity residue is $0.000000000000000000000002 million. Probability sum is exactly 1.

Reproducible calculations are in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/HUM/HUM-20261109T213925Z-2f93/workings/04-refute-recompute.ps1), with printed results in [04-refute-output.txt](C:/Users/Dylan/projects/company-reports/HUM/HUM-20261109T213925Z-2f93/workings/04-refute-output.txt).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The model used the prior trading day’s 4.86% Treasury yield and prior month’s 4.20% ERP. Treasury’s November 9 10-year yield is 4.88%, and Damodaran’s November 1 adjusted-payout ERP is 4.41%. Correct `r` is 9.29%. | Confirmed | Yes | O1 −19.04; O2 −12.97; O3 −2.34; O4 0.00; O5 0.00; weighted **−10.14**, exact to displayed cents |
| R2 | Assumption | The signed approximately $900 million Gentiva divestiture, reaffirmed for Q4 closing in Humana’s November 6 filed remarks, was omitted. Apply $670.5 million after conservatively taxing the full proceeds at 25.5%, received in P1. | Confirmed | Yes | O1 +5.04; O2 +5.04; O3 +5.04; O4 0.00; O5 0.00; weighted **+4.53**, estimate. Gross-proceeds upper effect: +6.76 for O1–O3 and +6.08 weighted |
| R3 | Assumption | September 30 leverage was used despite the October BlackRock closing. Management estimated a 130-bp reduction from the filed 40.9% debt-to-capital ratio. The derived capital increase is $1,003.630 million and corrected `L` is 38.7065%. | Confirmed | Yes | O1 −2.02; O2 −1.18; O3 −0.28; O4 0.00; O5 0.00; weighted **−0.98**, estimate |
| R4 | Calculation error | The described pre-fade sensitivity held P5 ratios only in the terminal year, not P6–P10. The corrected full-hold sensitivity is O1 $554.40, O2 $415.30, O3 $63.94, O4/O5 $0. | Confirmed | Yes, sensitivity only | Representative values and weighted value: **0.00** effect. Corrected sensitivity effects: O1 +58.35; O2 +46.06; O3 −11.32; O4/O5 0.00; weighted +30.10 |
| R5 | Outside discrepancy | Humana’s November 9 tender offer permits up to $1.5 billion of note purchases, but pricing, participation, completion and funding were not known on the valuation date. Do not assume completion until the November 16–18 events. | Unresolved | No | Full-cap cash-funded estimate: O1 −3.60; O2 −3.89; O3 −4.35; O4/O5 0.00; weighted **−3.56** |
| R6 | Assumption | The forecast continues aggregate equity-method losses after the Gentiva sale. Gentiva’s 2026 share of the loss and the portion already excluded from the model’s normalized 0.03%-of-revenue assumption are not disclosed. | Unresolved | No | Cannot compute without the Gentiva/remaining-JV loss split; likely positive if Gentiva losses remain in the forecast |
| R7 | Assumption | Pairwise outcome testing found no overlap or coverage defect after applying the ordered partition. Moat classifications and durability also remain consistent, and terminal incremental returns stay below corrected `r`. | Rejected | No | O1–O5 and weighted value: **0.00** |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | 512.08 | 512.08 |
| O2 | 378.35 | 378.35 |
| O3 | 72.84 | 72.84 |
| O4 | 0.00 | 0.00; unfloored −65.61 |
| O5 | 0.00 | 0.00; unfloored −107.83 |
| **Weighted** | **290.31** | **290.31** |

## Change log

Probabilities and outcome definitions do not change. Values below are sequential, so each finding is counted once.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 0.15 → 0.15 | 512.08 → 493.03 |
| R1 | O2 | 0.52 → 0.52 | 378.35 → 365.38 |
| R1 | O3 | 0.23 → 0.23 | 72.84 → 70.50 |
| R1 | Weighted | 1.00 → 1.00 | 290.31 → 280.17 |
| R2 | O1 | 0.15 → 0.15 | 493.03 → 498.07 |
| R2 | O2 | 0.52 → 0.52 | 365.38 → 370.42 |
| R2 | O3 | 0.23 → 0.23 | 70.50 → 75.54 |
| R2 | Weighted | 1.00 → 1.00 | 280.17 → 284.70 |
| R3 | O1 | 0.15 → 0.15 | 498.07 → 496.05 |
| R3 | O2 | 0.52 → 0.52 | 370.42 → 369.24 |
| R3 | O3 | 0.23 → 0.23 | 75.54 → 75.26 |
| R3 | Weighted | 1.00 → 1.00 | 284.70 → 283.72 |
| R4 | O1–O5 | Unchanged | Representative values unchanged; pre-fade sensitivity corrected |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated engine | 0.15 | **496.05** |
| O2 | Pricing recovery | 0.52 | **369.24** |
| O3 | Medical squeeze | 0.23 | **75.26** |
| O4 | Scale unwind | 0.08 | **0.00** |
| O5 | Capital failure | 0.02 | **0.00** |
| **Total / weighted scenario value** |  | **1.00** | **283.72** |