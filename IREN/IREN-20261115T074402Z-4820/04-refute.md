# IREN Limited — Refute stage

## Conclusion

Four findings are applied. The corrected probability-weighted scenario value is **$22.01 per share**, versus **$20.42** in the model stage. Outcome definitions and probabilities are unchanged.

The principal corrections are:

- The model counted 30 million NVIDIA rights as shares even though their $70 exercise price exceeds every corrected outcome value, and it recognized none of the potential $2.1 billion exercise proceeds. Removing them raises the weighted value by **$1.04**.
- It then assumed every convertible note had converted in every outcome. The filed conversion prices, capped calls, issuer settlement election and low-value outcomes contradict that treatment. Scenario-consistent cash settlement/refinancing raises O1 but reduces O2, adding a net **$0.55** to weighted value.
- O3 borrowed for late refresh investment despite its definition prohibiting debt-funded speculative refresh. Correcting this lowers O3’s unfloored value by **$0.75**, but common equity remains at its $0 floor.
- O4’s terminal calculation taxed income immediately despite carrying $3.617 billion of modeled tax losses into the terminal period. The tax shield adds **$0.07** to unfloored value, but O4 remains at $0.

No market quote, target price, consensus estimate or reverse DCF entered the corrections.

## Evidence and source register

“Sourced fact” means directly reported; “derived” means recalculated from cited inputs; “judgment” is labeled. Internet sources were retrieved November 15, 2026, between 02:42 and 03:00 CST.

- **S1 — SEC/IREN, [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1878848/0001878848-26-000066-index.html)**, filed November 5, 2026. Locators: consolidated statements; Notes 11 and 22; [cover-page shares](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R1.htm); [potentially dilutive securities](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R28.htm); [option activity](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R51.htm).
- **S2 — SEC/IREN, [Form 10-K for June 30, 2026](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm)**, filed August 27, 2026. Locators: Items 1 and 1A; Notes 17, 23, 24 and 28; particularly Note 23’s conversion-price/maturity table and Note 17’s capped-call table.
- **S3 — SEC/IREN, [“IREN Reports Q1 FY27 Results”](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm)**, Exhibit 99.1, November 5, 2026. Locators: pp. 1–3 for ARR, contracts, delivery and funding; pp. 7–13 for statements and reconciliations.
- **S4 — SEC/IREN, [FY2026 results](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000051/irenreportsfy26results.htm)**, August 27, 2026. Locators: consolidated cash-flow statement and one-off reconciliation, pp. 14–16.
- **S5 — SEC/IREN, [Form 10-Q for September 30, 2025](https://www.sec.gov/Archives/edgar/data/1878848/000187884825000081/iren-20250930.htm)**. Locators: cash-flow statement and Notes 14–15; used for prior-year TTM components.
- **S6 — U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)**. Locator: November 13, 2026 row, 10-year column.
- **S7 — Aswath Damodaran, [Damodaran Online](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)**. Locator: “Implied ERP on November 1, 2026,” trailing-12-month adjusted-payout measure.
- **S8 — SEC, [IREN filing history](https://www.sec.gov/edgar/browse/index.html?cik=1878848)**. The latest financial filing available by the valuation date remained the November 5, 2026 10-Q. No later filing required revising the outcomes.

Calculations are in `04-refute-recompute.ps1` and `04-refute-period1.ps1`. Both pass the required decimal-arithmetic test.

## Findings and corrections

### R1 — NVIDIA rights were counted without their exercise condition or proceeds

IREN granted NVIDIA rights to acquire 30 million shares for **$70 per share**, vesting with GPU deliveries and expiring May 7, 2031. The filing expressly applies the treasury-stock method only when the rights are dilutive. [S1, Note 22; S2, Note 24.]

The model included all 30 million shares in its 618.353348 million denominator but credited no exercise proceeds. That treatment describes neither possible state:

- Below $70, the rights are out of the money and should not be included.
- Above $70, exercise would deliver up to $2.1 billion of proceeds.

All corrected representative values remain below $70. I therefore remove the rights, reducing the first corrected denominator from **618.353348 million to 588.353348 million**.

This exact formula correction changes:

- O1: **$54.69 → $57.48**.
- O2: **$7.69 → $8.08**.
- Weighted value: **$20.42 → $21.46**.

O3–O5 remain floored at zero. Their negative unfloored values become more negative because the denominator is smaller.

### R2 — Convertible notes require outcome-specific debt and dilution treatment

The model removed **$6.745 billion** of convertible principal from debt and included all **127.225107 million** potential shares in every outcome.

The filings show six economically different claims:

| Notes | Principal, USDm | Conversion price | Capped-call cap | Maturity |
|---|---:|---:|---:|---|
| 2029 | 233 | $13.64 | $20.98 | Dec. 2029 |
| 2030 | 212 | $16.81 | $25.86 | Jun. 2030 |
| 2031 | 1,000 | $85.63 | $120.18 | Jul. 2031 |
| 2032 | 1,150 | $51.40 | $82.24 | Jun. 2032 |
| 2033 June | 1,150 | $51.40 | $82.24 | Jun. 2033 |
| 2033 December | 3,000 | $73.07 | $110.30 | Dec. 2033 |

Sourced facts: conversion prices, maturities, settlement election and caps come from S2, Notes 17 and 23. IREN may settle in cash, shares or a combination; the capped calls are expected to offset conversion value above principal up to their caps.

The correction uses the following labeled judgment for solvent O1–O4:

- Notes remain debt claims and are cash-settled or refinanced.
- Base shares are **461.128241 million**: 424.357381 million ordinary shares + 31.720097 million RSUs + a conservative full 5.050763 million option count.
- Effective note interest is charged through maturity. Derived annual interest is $75.882 million in periods 1–3, followed by $89.044 million, $155.344 million, $230.669 million, $297.599 million and $472.150 million after successive maturities and refinancing.
- Refinancing uses the model’s existing 7% sustainable-rate judgment.
- Capped calls offset conversion premium to the applicable cap. Above a cap, the residual common claim is solved simultaneously with per-share value.

Under O1, only the low-cap 2029 and 2030 notes leave material residual conversion value above their caps. The $51.40 notes are within their $82.24 protection, while the $73.07 and $85.63 notes remain out of the money. Under O2, every note remains below its conversion price and is therefore debt.

Sequential effects after R1:

- O1: **$57.48 → $63.94**, a **+$6.46 estimate**.
- O2: **$8.08 → $4.08**, a **−$4.00 estimate**.
- O3–O5: reported values remain $0; their corrected unfloored values are materially more negative.
- Weighted value: **$21.46 → $22.01**, a **+$0.55 estimate**.

This is necessarily an estimate because the future settlement election, early conversions and capped-call termination decisions are not public. It is nevertheless internally consistent; the original all-converted treatment was not.

### R3 — O3 borrowed for a refresh its outcome definition prohibits

The Weigh-stage O3 definition states: “New hardware is purchased only with customer funding or internal cash, not speculative leverage.”

The model nevertheless applies `L = 82.8504%` to positive net investment late in O3:

| Period | Net investment | Modeled net borrowing | Corrected borrowing |
|---:|---:|---:|---:|
| 8 | 37.90 | 31.40 | 0 |
| 9 | 82.80 | 68.60 | 0 |
| 10 | 86.08 | 71.32 | 0 |
| Terminal year | 85.48 | 70.82 | 0 |

All amounts are derived USD millions. Removing this financing lowers O3’s unfloored value from **−$8.39 to −$9.14 per share** under the corrected note convention. Reported common value remains **$0**, so the weighted-value effect is $0.

Negative investment continues to repay debt; the correction removes only positive refresh borrowing.

### R4 — O4’s terminal calculation discarded its own tax-loss balance

The model explicitly rolls tax losses through period 10, but its terminal formula applies 21% tax immediately to positive terminal pretax income. Under the corrected debt convention, O4 reaches period 10 with:

- Tax-loss carryforward: **$3.617 billion**, derived.
- First terminal-year pretax income: **$33.22 million**, derived.

Applying the model’s own 21% tax convention while consuming the loss carryforward produces a **$32.63 million present-value tax shield**. This raises O4’s unfloored value from **−$9.10 to −$9.03 per share**. The reported value and weighted value remain $0.

Actual utilization is jurisdiction-dependent; this correction follows the model’s stated aggregate-NOL convention rather than introducing a more favorable tax assumption.

### R5 — Gross option dilution is overstated, but the exact correction is unavailable

The model includes all **5.050763 million** options. The latest filing reports a **$71.80 weighted-average exercise price**, 6.85-year remaining life and only $7 million of aggregate intrinsic value at September 30. [S1, option-activity table.]

The corrected O1 value of $63.94 is below the weighted-average exercise price, so not every option can be dilutive. However, aggregate intrinsic value confirms that some lower-strike options exist, and the filing does not disclose the strike distribution needed for a precise outcome-specific treasury-stock count.

This finding is partly confirmed but not applied. Removing every option would provide only an upper bound:

- O1: **+$0.00 to +$0.66**.
- O2: **+$0.00 to +$0.05**.
- Weighted value: **+$0.00 to +$0.23**.

That bound is not included in $22.01.

### R6 — Period-1 revenue was not built from disclosed commissioning components

The model uses average MW multiplied by annual revenue per MW. It does not explicitly construct period 1 from the remaining current quarter, acceptance dates and subsequent quarters as required.

A lower-bound timing comparator uses:

- Latest-quarter annualized revenue: **$912 million**, sourced/derived from $228 million quarterly revenue.
- Management ARR floor: **$4 billion**, sourced.
- January 31 operation: 78 days at the latest run rate and 287 days at $4 billion ARR, producing **$3.340 billion**.
- Possible February extension: 106 days at the latest run rate and 259 days at $4 billion ARR, producing **$3.103 billion**.

| Outcome | Modeled period-1 revenue | Above/(below) Jan. comparator | Above/(below) Feb. comparator |
|---|---:|---:|---:|
| O1 | 4,645 | 39.1% | 49.7% |
| O2 | 3,842 | 15.0% | 23.8% |
| O3 | 3,842 | 15.0% | 23.8% |
| O4 | 1,520 | (54.5%) | (51.0%) |

These comparisons do not prove the values wrong: the target is “more than” $4 billion, O1 adds capacity, and recent contracts have higher revenue intensity. Customer-level acceptance dates and recognized-revenue schedules are not disclosed. The finding is therefore unresolved and unapplied. A per-share correction cannot be isolated without simultaneously rebuilding D&A, capex, prepayments, interest and working capital.

Period-1 capex remains 27%–74% below the annualized Q1 run rate, while D&A is 131%–214% above it. Those differences are directionally consistent with construction slowing as assets enter service, but remain important execution assumptions.

## Baseline and owner-cash recheck

The TTM formula is FY2026 + Q1 FY2027 − Q1 FY2026. Q1 figures are rounded to the nearest million.

| Line | FY2026 | Q1 FY2027 | Q1 FY2026 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 707.007 | 228 | 240 | **695.007** |
| Net income attributable to common | (702.621) | (263) | 385 | **(1,350.621)** |
| D&A | 417.729 | 148 | 85 | **480.729** |
| Cash capex | 4,333.087 | 4,824 | 280 | **8,877.087** |
| Working-capital investment | (1,824.701) | (486) | (240) | **(2,070.701)** |

Sources: S1, S3–S5. All results are derived and reproduce the Research stage.

Additional owner-cash inputs:

- Other identified reinvestment: **$802.434 million**, derived as intangibles, investing-classified deposits/prepayments, right-of-use deposits and net acquisition cash.
- Net borrowing: **$7,860.966 million**, derived as new convertible/project debt less induced conversions, scheduled repayments and finance-lease repayments.
- Identified one-off normalization: approximately **$1,042.291 million**, derived from impairment, disposal and held-for-sale losses, financial-instrument items, debt inducement and transaction expenses.

The bridge is:

| Owner-cash bridge | Reported NI basis | Mechanical normalized-NI basis |
|---|---:|---:|
| Net income | (1,350.621) | (308.330) |
| + D&A | 480.729 | 480.729 |
| − Capex | (8,877.087) | (8,877.087) |
| − Working-capital investment | 2,070.701 | 2,070.701 |
| − Other reinvestment | (802.434) | (802.434) |
| + Net borrowing | 7,860.966 | 7,860.966 |
| **Owner cash** | **(617.746)** | **424.545** |

The normalized figure is mechanical, not a sustainable-profit claim. Impairments and disposal losses evidence real capital-allocation failures even if removed from normalized net income. Without net borrowing, mechanically normalized TTM owner cash was **−$7.436 billion**.

## Discount rate, schedules and terminal checks

The discount rate is confirmed:

- Treasury 10-year nominal par yield: **5.15%**, November 13, 2026. [S6.]
- Damodaran adjusted-payout implied ERP: **4.41%**, November 1, 2026. [S7.]
- Derived without intermediate rounding: `r = 0.0515 + 0.0441 = 0.0956`, or **9.56%**.

The probability sum is exactly **1.00**.

Independent schedule checks under the original conventions reproduce:

| Outcome | Base value | `r − 100bp` | `r + 100bp` | Period-5 terminal ratios |
|---|---:|---:|---:|---:|
| O1 | 54.69 | 65.17 | 46.84 | 57.74 |
| O2 | 7.69 | 8.73 | 6.87 | 9.81 |
| O3 | 0 | 0 | 0 | 0 |
| O4 | 0 | 0 | 0 | 3.23 |

The maximum operating-invested-capital roll, debt-roll or owner-cash bridge discrepancy is less than **$5×10⁻²⁶ million**. The schedules therefore contain no addition, discount-factor or balance-roll error apart from the terminal NOL formula described in R4.

Terminal return checks also hold:

| Outcome | Terminal RONIC | Comparison with `r` |
|---|---:|---|
| O1 | 7.4% | Below 9.56% |
| O2 | 8.8% | Below 9.56% |
| O3 | 2.3% | Below 9.56% |
| O4 | 1.6% | Below 9.56% |

No outcome’s terminal return exceeds the hurdle rate, so no terminal value depends on a questionable moat classification.

## Corrected valuation bridge

| Outcome | PV, periods 1–10 owner cash | Terminal PV | NOL adjustment | Excess assets | Equity before residual note option | Corrected per share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 9,954.06 | 18,222.95 | — | 2,522 | 30,699.01 | **63.94** |
| O2 | (922.40) | 281.43 | — | 2,522 | 1,881.03 | **4.08** |
| O3 | (3,624.04) | (3,112.96) | — | 2,522 | (4,215.00) | **0; −9.14 unfloored** |
| O4 | (5,500.54) | (1,219.09) | 32.63 | 2,522 | (4,165.01) | **0; −9.03 unfloored** |
| O5 | Recovery waterfall | — | — | Included | (3,906.43) | **0; −8.47 unfloored** |

O1’s per-share calculation includes the residual common claim above the 2029 and 2030 capped-call ceilings. O2 has no residual conversion option because its representative value is below every conversion price.

O5 independently recomputes as:

- Unrestricted cash: $3,522 million.
- Restricted cash: $2,256 million.
- PP&E at 40%: $4,937.60 million.
- Other assets at 50%: $1,005 million.
- Derivatives and assets held for sale: $480 million.
- Gross recovery: **$12,200.60 million**.
- Restructuring cost at 5%: **$610.03 million**.
- Total liabilities: **$15,497 million**.
- Unfloored common recovery: **−$3,906.43 million**.

## Outcome, probability and competitive-advantage review

The outcomes remain distinct:

- O1 requires repeatable contract-backed expansion.
- O2 delivers and harvests the funded fleet without broad compounding.
- O3 delivers initially but loses renewal and refresh economics.
- O4 suffers a solvent delivery or acceptance breach.
- O5 supersedes the operating outcomes upon default or restructuring.

Financing closure, regulation, customer concentration and macro conditions remain conditions within those mechanisms, not additional overlapping outcomes. The probability rationales contain both favorable and contrary evidence, and no new primary source contradicts them. A low DCF result is not used to change O2 or O5 probability.

The moat classifications also survive:

- Executed grid rights, owned sites and installed infrastructure remain an **outcome-dependent cornered resource**, expressly limited to executed or installed assets rather than the 35GW development pipeline.
- Signed reserved-capacity contracts remain **time-boxed switching costs/contractual lock-in**, ending at expiry, permitted termination, service failure or non-acceptance.
- The research already excluded headline power, backlog, NVIDIA status, gross margin, vertical integration and the development pipeline as standalone moats.

Because all terminal RONICs are below `r`, reclassification would have no per-share terminal effect in any event.

## Limitations

- The note correction assumes cash settlement/refinancing in solvent outcomes and applies capped-call protection according to filed initial terms. Actual settlement elections and early unwind proceeds are unknown.
- The option strike distribution is unavailable; the 5.050763 million options remain conservatively included.
- Customer-level acceptance dates, service credits, prepayment release and utilization are unavailable, preventing a proved period-1 timing correction.
- Tax losses span jurisdictions; R4 follows the model’s aggregate-NOL convention rather than asserting unrestricted legal usability.
- The September 30 balance sheet predates valuation by 46 days. No filing establishes intervening construction and financing movements.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | The model included 30m NVIDIA rights with a $70 exercise price but no exercise proceeds. Corrected O1 remains $63.94, below the strike. S1/S2 require treasury-stock treatment only when dilutive. Remove the rights. | Confirmed | Yes | O1 **+$2.79 exact**; O2 **+$0.39 exact**; O3/O4/O5 **+$0.00 reported**; weighted **+$1.04 exact**. Unfloored effects: O3 −$0.03, O4 −$0.10, O5 −$0.32. |
| **R2** | Assumption | Treating all six notes as converted ignores conversion prices of $13.64–$85.63, capped-call ceilings, maturities and IREN’s settlement election. Treat notes as cash-settled/refinanced debt in solvent outcomes and recognize capped-call offsets. | Confirmed | Yes | Sequentially: O1 **+$6.46 estimate**; O2 **−$4.00 estimate**; O3/O4/O5 **+$0.00 reported**; weighted **+$0.55 estimate**. Unfloored effects: O3 −$7.73, O4 −$7.09, O5 −$1.83. |
| **R3** | Assumption | O3’s definition prohibits debt-funded speculative refresh, but the schedule borrows $31.40m, $68.60m and $71.32m in periods 8–10 plus $70.82m terminal. Set positive refresh borrowing to zero. | Confirmed | Yes | O3 **+$0.00 reported; −$0.75 unfloored estimate**; weighted **+$0.00**. |
| **R4** | Calculation error | O4 carries $3.617bn of modeled tax losses into a positive terminal pretax year but applies 21% tax immediately. Consume the NOL before cash tax. | Confirmed | Yes | O4 **+$0.00 reported; +$0.07 unfloored exact**; weighted **+$0.00**. |
| **R5** | Assumption | All 5.051m options are counted although the weighted strike is $71.80 and corrected outcomes are lower. Some low-strike options have intrinsic value, but the strike distribution is unavailable. Retain the conservative count. | Partly confirmed | No | Bound only: O1 **$0 to +$0.66**; O2 **$0 to +$0.05**; weighted **$0 to +$0.23**. Not included in any corrected value. |
| **R6** | Assumption | Period 1 uses average MW rather than disclosed commissioning components. O1–O3 revenue is 15%–50% above simple Jan./Feb. timing comparators, but the $4bn target is a floor and higher-priced/new capacity may explain the difference. | Unresolved | No | Cannot compute: customer acceptance dates, revenue recognition, D&A, prepayment release and capex timing are not disclosed sufficiently to rebuild the year. |
| **R7** | Assumption | Challenge that unenergized grid rights and customer contracts were overstated as structural moats. Research already limited grid protection to executed/installed assets, classified it outcome-dependent and ended contract lock-in around 2031. | Rejected | No | O1–O5 **$0.00**; weighted **$0.00**. All terminal RONICs are already below `r`. |
| **R8** | Assumption | Challenge that outcomes overlap or omit a separate financing/regulatory tail. O5 supersedes operating outcomes, while financing and regulatory shocks are explicit conditions inside O1–O4. | Rejected | No | O1–O5 **$0.00**; weighted **$0.00**. Probabilities remain unchanged. |

## Workings

| Outcome | Modeled value | Independent recomputation under the same convention |
|---|---:|---:|
| O1 Platform compounding | $54.69 | **$54.69** |
| O2 Contract harvest | $7.69 | **$7.69** |
| O3 Renewal squeeze | $0; −$0.63 unfloored | **$0; −$0.63 unfloored** |
| O4 Delivery breach | $0; −$1.91 unfloored | **$0; −$1.91 unfloored** |
| O5 Capital restructuring | $0; −$6.32 unfloored | **$0; −$6.32 unfloored** |
| **Probability-weighted** | **$20.42** | **$20.42** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 32% → 32% | $54.69 → **$57.48** |
| R1 | O2 | 38% → 38% | $7.69 → **$8.08** |
| R2 | O1 | 32% → 32% | $57.48 → **$63.94** |
| R2 | O2 | 38% → 38% | $8.08 → **$4.08** |
| R2 | O3 | 15% → 15% | $0 → **$0**; unfloored −$0.66 → −$8.39 |
| R2 | O4 | 10% → 10% | $0 → **$0**; unfloored −$2.01 → −$9.10 |
| R2 | O5 | 5% → 5% | $0 → **$0**; unfloored −$6.64 → −$8.47 |
| R3 | O3 | 15% → 15% | $0 → **$0**; unfloored −$8.39 → −$9.14 |
| R4 | O4 | 10% → 10% | $0 → **$0**; unfloored −$9.10 → −$9.03 |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | **Platform compounding** | **32%** | **$63.94** |
| **O2** | **Contract harvest** | **38%** | **$4.08** |
| **O3** | **Renewal squeeze** | **15%** | **$0; −$9.14 unfloored** |
| **O4** | **Delivery breach** | **10%** | **$0; −$9.03 unfloored** |
| **O5** | **Capital restructuring** | **5%** | **$0; −$8.47 unfloored** |
|  | **Probability-weighted scenario value** | **100%** | **$22.01** |