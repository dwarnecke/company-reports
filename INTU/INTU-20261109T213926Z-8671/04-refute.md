# Refute — Intuit Inc. (INTU)

The model’s schedule arithmetic reproduces to the cent, but three input errors offset one another. Correcting them increases the probability-weighted value from **$415.04 to $415.54 per share**:

- Pledged SPV cash and the resulting financing ratio reduce weighted value by **$1.77**.
- The October dividend reduces it by **$1.37**.
- Restoring income on required operating cash adds **$3.63**.

Outcome probabilities, revenue paths, operating margins, competitive-advantage classifications, and the 9.29% hurdle remain unchanged. The corrections and checks reproduce in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/INTU/INTU-20261109T213926Z-8671/workings/04-refute-recompute.ps1).

Facts are marked [S], derived amounts [D], and judgments or estimates [J]. Linked sources were retrieved November 9, 2026, 16:29–16:38 CST.

## Findings

### R1 — Pledged SPV cash was counted as excess

The research calculation treated all $4.705 billion of cash and cash equivalents as available when estimating excess assets. Intuit’s SPV disclosure says that **$388 million of cash and cash equivalents and $764 million of notes receivable were held by the SPVs and pledged against secured facilities**. That cash is tied to the operating loan asset and is not distributable excess under the policy. [Intuit, FY2026 Form 10-K, Note 1, “Principles of Consolidation,” p. 61](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm). [S]

Correction:

- Excess assets before the dividend: `$3,698 − $388 = $3,310`. [D]
- Operating invested capital: `$21,243 + $388 = $21,631`. [D]
- Corporate financing share: `$6,699 / $21,631 = 30.9694420%`, versus 31.5350939%. [D]

The lower excess asset and lower net-borrowing share reduce the values by:

| ID | Effect per share |
|---|---:|
| A | $(2.08) |
| C | $(1.82) |
| M | $(1.60) |
| E | $(1.49) |
| D | $0.00, because the equity floor still binds |
| Weighted | **$(1.77)** |

These are model-derived estimates because the future SPV collateral and funding mix remain uncertain.

### R2 — The paid October dividend was omitted

The model adjusted July cash for the $750 million August debt repayment but said the October dividend was unavailable. The amount and payment date were in the same annual filing: Intuit declared **$1.38 per share, payable October 16, 2026**, before the November 9 valuation date. [Intuit, FY2026 Form 10-K, Item 5, “Dividends,” p. 31](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm). [S]

Using the August 31 cover-page count:

`$1.38 × 267.236 million = $368.78568 million`. [D/J]

Corrected excess assets after R1 and R2 are therefore:

`$3,698 − $388 − $368.78568 = $2,941.21432 million`. [D]

The effect is **$(1.3749) per diluted share** in every going-concern outcome and **$(1.3680)** on the weighted value. The exact payment could differ slightly because the October 8 record-date share count was not disclosed.

Unfiled August–November operating cash generation and repurchases remain unknown. The correction includes only the separately identifiable transaction and does not invent a complete November balance sheet.

### R3 — Income on required operating cash was removed

The model retains a constant **$3.0 billion operating-cash balance**, but sets all interest and other income to zero. Removing income earned by separately valued excess assets is correct; removing income from cash retained inside operating invested capital is not.

Intuit reported:

- FY2026 interest income: `$180 million`.
- Cash equivalents: `$3,068 million` in FY2026 and `$1,790 million` in FY2025.
- Corporate investments: `$2,495 million` and `$1,668 million`.

[Intuit, FY2026 Form 10-K, “Interest and Other Income, Net,” p. 44](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm); [Note 2 fair-value table, p. 70](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm). [S]

Normalized estimate:

- Average earning balance: `(($1,790 + $1,668) + ($3,068 + $2,495)) / 2 = $4,510.5 million`.
- Yield: `$180 / $4,510.5 = 3.990688%`.
- Pre-tax income on required cash: `$3,000 × 3.990688% = $119.7207 million`.
- After-tax income: `$119.7207 × (1 − 24%) = $90.9877 million`. [D/J]

Because the operating-cash balance is modeled as constant, I add this as a level after-tax stream rather than growing it at each outcome’s terminal growth rate:

`$90.9877 / 9.29% / 268.236 = $3.6513 per share`. [D]

It adds $3.65 to each going-concern outcome and **$3.63 weighted** after the 0.5% zero-valued distress outcome.

### R4 — One partition-test formula did not match the written rule

The written E test requires TurboTax share to fall at least five points and fail to recover within two periods. The stage-3 code compared only period `t` and `t−2`; it did not inspect `t−1`.

Thus a path of `−5, 0, −5` percentage points incorrectly passes the code even though it recovered in the intervening period. [D]

The representative E path is `−5, −6, −7` over the relevant observations, so correcting the Boolean does not change any outcome assignment, probability, or value. The written partition remains mutually exclusive and exhaustive.

### R5 — “Other reinvestment” remains materially under-specified

Terminal other reinvestment is `$3.923 billion` in A, `$2.713 billion` in C, `$1.690 billion` in M, and `$989 million` in E. By comparison, FY2026 net loan-book investment was `$292 million`, acquisitions were zero, and total reported capex was `$221 million`. [Intuit, FY2026 Form 10-K, cash-flow statement, pp. 59–60](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm). [S]

Some additional reinvestment is necessary because acquired-intangible amortization runs off and physical capex understates platform investment. However, Intuit expenses most product enhancement costs through R&D, and the model does not separate:

- loan equity funding;
- future acquisitions;
- replacement of acquired intangibles;
- non-expensed platform investment; and
- any product development already included in operating expense.

The assumption is therefore unresolved, not demonstrated wrong. Its effect cannot be computed without a sourced acquisition/replacement-capital schedule. No correction is applied.

### R6 — The future SPV funding share is not established

The model holds SPV funding at `$970 / $1,647 = 58.895%` of the gross loan book. The filing instead identifies `$764 million` of SPV notes and `$388 million` of SPV cash as the pledged collateral; it does not establish that 58.895% is a sustainable advance rate on all loans. Forward-flow contracts also have varying terms and expiration dates from 2027 through 2030. [Intuit, FY2026 Form 10-K, Note 1, p. 61, and Note 4, pp. 73–74](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm). [S]

R1 corrects the current pledged-cash omission. No additional forecast correction is possible without eligible-collateral, advance-rate, renewal, and required-cash data.

### R7 — AI distribution is not yet an evidenced moat

A’s growth mechanism depends partly on ChatGPT, Claude, Accountant Suite, and Enterprise Suite becoming material acquisition channels. The contracts and products exist, but no primary source establishes exclusivity, conversion economics, or a channel rivals cannot access. Intuit says its OpenAI and Anthropic arrangements are multi-year and tied to model consumption, while it does not share in the partnership economics. [Intuit, “Partnerships with OpenAI and Anthropic,” principles 1–3](https://www.intuit.com/blog/innovative-thinking/tech-innovation/ai-principles-openai-anthropic-partnerships/). [S]

Accordingly, I do not reclassify AI distribution as a moat. It remains an outcome condition whose uncertainty belongs in A’s probability. The terminal excess return continues to rely only on the existing QuickBooks and ProTax workflow switching costs. The exact amount of A growth attributable to distribution rather than existing workflow moats is undisclosed, so no defensible per-share correction can be computed.

## Reverification

### Hurdle rate

The original rate is correct:

- Nominal 10-year Treasury par yield: **4.88%**, November 9, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/09/2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). [S]
- Damodaran trailing-12-month adjusted-payout implied ERP: **4.41%**, November 1, 2026. [Aswath Damodaran, Equity Risk Premiums, current ERP line](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444). [S]
- `r = 0.0488 + 0.0441 = 0.0929`, or **9.29%**. [D]

No later rate was published by the valuation cutoff.

### TTM baseline

No post-FY2026 10-Q had been filed; Intuit scheduled Q1 FY2027 results for November 19. [Intuit investor calendar](https://investors.intuit.com/news-events/ir-calendar/detail). Therefore the zero-length YTD convention remains appropriate.

| Line | FY2026 | Current YTD | Prior YTD | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 21,448 | 0 | 0 | 21,448 |
| Net income | 4,566 | 0 | 0 | 4,566 |
| D&A | 187 + 659 | 0 | 0 | 846 |
| Capex | 175 + 46 | 0 | 0 | 221 |
| Working-capital investment | 4 | 0 | 0 | 4 |

Source: [Intuit FY2026 Form 10-K, statements of operations and cash flows, pp. 55–60](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm). [S/D]

Reported FY2026 owner cash also reproduces:

`$4,566 + $846 − $221 − $4 − $292 + $1,692 = $6,587 million`. [D]

The five-year ratio history also rechecks:

| FY | Operating margin | D&A/revenue | Capex/revenue | WC/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2022 | 20.20% | 5.86% | 1.80% | 3.43% | 10.28% |
| 2023 | 21.86% | 5.61% | 1.81% | (4.18%) | 11.92% |
| 2024 | 22.29% | 4.84% | 1.54% | 2.63% | 11.91% |
| 2025 | 26.14% | 4.30% | 0.66% | 1.09% | 10.45% |
| 2026 | 27.43% | 3.94% | 1.03% | 0.02% | 9.59% |

The FY2022–FY2024 amounts are independently confirmed by [Intuit FY2024 Form 10-K, financial overview and cash-flow statement](https://www.sec.gov/Archives/edgar/data/896878/000089687824000039/intu-20240731.htm); FY2025 by the [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687825000035/intu-20250731.htm). [S/D]

The identified 2026 one-offs—$293 million restructuring expense and $180 million investment gain—also match the filing. They do not create a model error because period 1 starts from FY2027 guidance rather than unadjusted FY2026 net income.

### Period-1 schedules

The period-1 revenue replacement fraction independently reproduces as 20.2802157%. The following inputs match the original schedule:

| ID | P1 revenue | Operating margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| A | 24,034.19 | 32.4% | 264.38 | 865.23 | 24% |
| C | 23,826.95 | 31.8% | 262.10 | 857.77 | 24% |
| M | 23,658.02 | 31.5% | 260.24 | 851.69 | 24% |
| E | 23,454.20 | 29.5% | 258.00 | 844.35 | 24% |
| D | 22,921.03 | 27.0% | 229.21 | 825.16 | 24% |

Company guidance midpoint is `$23,395.5 million`, with a 31.8%–31.9% GAAP operating margin. The latest-quarter annualized figures remain `$17,416 million` revenue, 17.64% normalized operating margin, at least `$108 million` physical capex, and `$872 million` D&A. [Intuit FY2026 earnings release, guidance tables](https://www.sec.gov/Archives/edgar/data/896878/000089687826000029/fy26q4earningspressrelease.htm). [S/D]

The large difference from annualized Q4 remains justified by the filed November–April concentration of TurboTax and ProTax revenue. [Intuit FY2026 Form 10-K, Note 1, “Seasonality,” p. 61](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm). [S]

### Original DCF arithmetic

Using the stated drivers without importing the stage-3 calculated schedules produced:

| ID | PV explicit owner cash | PV terminal value | Excess assets | Recomputed value |
|---|---:|---:|---:|---:|
| A | 58,673.48 | 115,872.35 | 3,698.00 | 664.50 |
| C | 46,743.05 | 69,254.85 | 3,698.00 | 446.23 |
| M | 37,490.21 | 37,905.85 | 3,698.00 | 294.87 |
| E | 17,558.40 | 8,323.87 | 3,698.00 | 110.28 |
| D | (4,509.86) | 0.00 | 3,698.00 | $(3.03) unfloored; **$0 floor** |

Discount factors, terminal cash flow, tax, interest, net borrowing, and the owner-cash bridge all reproduce exactly. Every operating balance sheet balances with a zero residual within decimal precision.

### Partition and schedule tests

The representative schedules continue to satisfy their written outcomes:

- A meets its new-channel, customer-growth, segment-growth, late-growth, and owner-cash tests. It also meets C’s quantitative tests, but the ordered A-before-C rule resolves the overlap.
- C passes the P5 acquisition and share tests and the P8–P10 persistence tests.
- M fails A and C and lacks E’s required structural cause, so it remains the residual.
- E has persistent causal erosion, consecutive customer declines, sustained share loss, low growth, and low owner cash.
- D remains separately triggered by restructuring, rescue finance, going-concern doubt, default, or equivalent creditor intervention.

The probabilities still sum exactly to `1.000000000`. There was no filing or company announcement after the valuation date; Intuit’s next scheduled financial release was November 19. No evidence supports changing an outcome or probability.

### Terminal and fade checks

Growth reaches within two points of terminal growth in each outcome, and the NOPAT-based marginal returns reproduce:

| ID | Terminal growth | Reinvestment rate | Implied marginal return |
|---|---:|---:|---:|
| A | 4.00% | 20.23% | 19.77% |
| C | 3.50% | 19.57% | 17.89% |
| M | 3.00% | 16.56% | 18.11% |
| E | 1.50% | 17.42% | 8.61% |

Holding P7 ratios only in the terminal calculation gave the reported sensitivity. As a stronger test, I also held the P7 margin, D&A, capex, working-capital, and other-reinvestment ratios throughout P8–P10 and terminal:

| ID | Reported terminal-only P7 sensitivity | Full P8–terminal P7 hold |
|---|---:|---:|
| A | 685.52 | 687.65 |
| C | 462.93 | 465.37 |
| M | 316.25 | 319.61 |
| E | 108.17 | 107.91 |

This does not change the base values. It shows that M is the most dependent on its late-period increase in modeled other reinvestment.

### Competitive advantages

No competitive-advantage reclassification is supported.

- QuickBooks accounting, payroll, payments, historical data, integrations, and accountant workflows remain existing switching costs.
- ProTax prior-return, staff-training, e-file, and seasonal-conversion costs remain installed switching barriers.
- TurboTax familiarity, QuickBooks ecosystem effects, and Credit Karma data correctly remain outcome-dependent.
- AI product quality, large markets, scale, brand assertions, partnerships, and Enterprise Suite’s prospective growth remain non-moats unless a protected benefit and barrier become observable.

A, C, and M terminal returns therefore continue to rest on the two structural workflow moats. E explicitly assumes erosion of those barriers.

## Corrected inputs and valuation

| Input | Original | Corrected |
|---|---:|---:|
| Excess assets | 3,698.00 | **2,941.21** |
| Operating invested capital | 21,243.00 | **21,631.00** |
| Corporate financing share `L` | 31.535094% | **30.969442%** |
| Annual after-tax operating-cash income | 0.00 | **90.99** |
| Diluted shares | 268.236 | 268.236 |
| Hurdle rate | 9.29% | 9.29% |

Corrected weighted value:

`17% × $664.6956 + 48% × $446.6930 + 27% × $295.5455 + 7.5% × $111.0682 + 0.5% × $0 = $415.5383`. [D]

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The $3.698 billion excess-asset amount included $388 million of SPV cash pledged with loan assets. Remove it from excess, add it to operating invested capital, and reduce `L` from 31.535094% to 30.969442%. Intuit FY2026 10-K, Note 1, p. 61. | Confirmed | Yes | Estimate: A $(2.08); C $(1.82); M $(1.60); E $(1.49); D $0; weighted **$(1.77)**. |
| R2 | Calculation error | The known $1.38 October 16 dividend was omitted from the pro-forma valuation-date cash calculation. Using 267.236 million cover shares gives $368.78568 million. Intuit FY2026 10-K, Item 5, p. 31. | Confirmed | Yes | Estimate: A/C/M/E $(1.37) each; D $0; weighted **$(1.37)**. |
| R3 | Assumption | The model retained $3 billion of operating cash but assigned it no income. FY2026 interest income and average earning balances imply a 3.990688% yield and $90.9877 million after tax. Intuit FY2026 10-K, pp. 44 and 70. | Confirmed | Yes | Estimate: A/C/M/E **+$3.65** each; D $0; weighted **+$3.63**. |
| R4 | Calculation error | The stage-3 E-test code checked TurboTax share at `t` and `t−2` but not `t−1`; `−5, 0, −5` therefore passed despite an interim recovery. The modeled E path remains persistent. | Confirmed | Yes | A/C/M/E/D and weighted value: **$0.00**; no representative outcome changes classification. |
| R5 | Assumption | Terminal other reinvestment is not disaggregated between loan capital, acquisitions, intangible replacement, and product costs already expensed in R&D. Reported data cannot establish the modeled amounts. | Unresolved | No | Cannot compute without a sourced replacement-capital and acquisition schedule. |
| R6 | Assumption | A constant 58.895% SPV funding share is not established by the disclosed $764 million of pledged notes, $388 million of pledged cash, facility terms, or forward-flow expirations. | Partly confirmed | No | Cannot compute without future eligible collateral, advance rates, required cash, forward-flow sales, and renewals. R1 separately corrects current pledged cash. |
| R7 | Assumption | AI distribution is contracted and installed but no primary evidence establishes exclusivity or economics rivals cannot obtain. It remains an A outcome condition, not a moat. | Partly confirmed | No | Cannot isolate the channel’s contribution to A revenue from existing workflow switching costs and service attachment. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Agentic expansion | $664.50 | $664.50 |
| C — Platform compounding | $446.23 | $446.23 |
| M — Franchise maturity | $294.87 | $294.87 |
| E — Open-stack erosion | $110.28 | $110.28 |
| D — Funding failure | $0.00 | $0.00 |
| Probability-weighted | $415.04 | $415.04 |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Agentic expansion | 17.0% | **$664.70** |
| C | Platform compounding | 48.0% | **$446.69** |
| M | Franchise maturity | 27.0% | **$295.55** |
| E | Open-stack erosion | 7.5% | **$111.07** |
| D | Funding failure | 0.5% | **$0.00** |
|  | **Probability-weighted scenario value** | **100.0%** | **$415.54** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 17.0% → 17.0% | $664.50 → $662.42 |
| R1 | C | 48.0% → 48.0% | $446.23 → $444.42 |
| R1 | M | 27.0% → 27.0% | $294.87 → $293.27 |
| R1 | E | 7.5% → 7.5% | $110.28 → $108.79 |
| R1 | Weighted | 100.0% → 100.0% | $415.04 → $413.27 |
| R2 | A | 17.0% → 17.0% | $662.42 → $661.04 |
| R2 | C | 48.0% → 48.0% | $444.42 → $443.04 |
| R2 | M | 27.0% → 27.0% | $293.27 → $291.89 |
| R2 | E | 7.5% → 7.5% | $108.79 → $107.42 |
| R2 | Weighted | 100.0% → 100.0% | $413.27 → $411.91 |
| R3 | A | 17.0% → 17.0% | $661.04 → $664.70 |
| R3 | C | 48.0% → 48.0% | $443.04 → $446.69 |
| R3 | M | 27.0% → 27.0% | $291.89 → $295.55 |
| R3 | E | 7.5% → 7.5% | $107.42 → $111.07 |
| R3 | Weighted | 100.0% → 100.0% | $411.91 → $415.54 |
| R4 | E | 7.5% → 7.5% | $111.07 → $111.07 |