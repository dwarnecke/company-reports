# Refutation findings

The original arithmetic reproduced exactly: $49.4379, $24.7477, and $6.4862 per share for Outcomes 1–3. The trailing baseline, discount rate, probability sum, owner-cash-flow formulas, discount factors, terminal formulas, and mechanical balance-sheet checks all hold.

Three findings change the weighted value:

1. Outcome 1 did not have a qualifying present-day moat, so its terminal `R` must equal `r`.
2. Period-10 growth in Outcomes 1 and 2 required almost no explicit net investment, followed by an unsupported step-up in period 11. Capex must converge to terminal reinvestment.
3. Period 1 was labeled November 24 to November 24 but used approximately November 1 to October 31 revenue. Shifting the proxy to the correct window changes the outcome values slightly.

Together, these reduce the probability-weighted value from $26.35 to **$25.12 per share**. Probabilities and the four-outcome structure remain unchanged.

All online sources were retrieved November 24, 2026.

## Outcomes and probabilities

The outcomes survive challenge:

- Relevance renewal and managed maturity have different causes: restored less-promotional demand versus a mature franchise managed through channel and cost offsets.
- Promotion spiral is not merely a lower-number version of maturity because it assumes a self-reinforcing failure of product relevance, promotion, marketing efficiency, and store productivity.
- Restructuring remains separate because default changes the common claim being valued.
- Acquisition remains an overlay, not an operating outcome. The latest operating filings were the November 19 10-Q and 8-K; neither disclosed an offer, strategic review, or sale process. [BBWI November 19 Form 8-K](https://www.sec.gov/Archives/edgar/data/701985/000070198526000031/bbwi-20261119.htm); [Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm).

Nothing since the valuation date changes this conclusion because the valuation and review date are both November 24, 2026. The probabilities remain 0.30, 0.40, 0.25, and 0.05.

## Moat correction

Research concluded that no moat presently met the structural-durability threshold. Every candidate was outcome-dependent. The model nevertheless gave Outcome 1 `R = 15%` because a successful renewal might make customer captivity, know-how, and omnichannel position durable.

That fails the required present-day moat test:

- Forty million active loyalty members establish reach, not switching costs, retention economics, full-price behavior, or lower acquisition cost.
- BBWI says its marketing and loyalty investments may be unsuccessful or require higher spending.
- It identifies price, marketing, design, service, assortment, quality, innovation, and fulfillment as competitive variables.
- It states that intellectual-property registration may not prevent product imitation.
- Increased competition can require price reductions and higher marketing expenditure and can reduce pricing power.

[BBWI FY2025 Form 10-K, Item 1, lines 152–165; Item 1A, lines 503–519](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm).

Outcome 1 may still recover relevance and sustain a 15% period-10 margin. The moat test gates `R`, not the operating margin. Its terminal `R` is therefore corrected from 15.00% to **9.33%**, equal to `r`. Outcomes 2 and 3 already used `R = r`.

Applied alone, this changes Outcome 1 from $49.44 to $48.71 and reduces weighted value by **$0.22 per share**.

## Growth and reinvestment correction

The original period-10 schedules were inconsistent with their terminal economics:

| ID | P10 growth | Original P10 net investment | Original P11 net investment |
|---|---:|---:|---:|
| 1 | 2.5% | approximately $(3.7)m | $180.5m under the original 15% `R`; materially more after correcting `R` |
| 2 | 2.0% | approximately $(1.8)m | $126.8m |
| 3 | 0.0% | approximately $(6.1)m | $0 |

The Outcomes 1 and 2 businesses could not settle into their terminal growth rates with negative net investment and then require a large reinvestment step one year later. The original arithmetic was correct; the capex fade assumption was not.

Capex now fades from the original early-period ratios to the amount that makes:

`P10 net investment = (g / R) × P10 NOPAT`.

| ID | P10 revenue | P10 NOPAT | Corrected P10 capex | Capex/revenue | P10 net investment | P11 net investment |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 9,547.9 | 1,059.8 | 574.1 | 6.0133% | 284.0 | 291.1 |
| 2 | 7,836.3 | 579.9 | 345.4 | 4.4078% | 124.3 | 126.8 |
| 3 | 6,100.4 | 270.9 | 152.5 | 2.5000% | 0.0 | 0.0 |

For example, Outcome 1’s period-10 requirement is:

`(2.50% / 9.33%) × $1,059.814m = $283.980m`.

The higher ratios need not all represent physical stores: they stand for the capitalized investment required to support terminal growth under the prescribed return-on-capital rule. Expensed product development and marketing remain in EBIT and are not counted twice.

This correction reduces weighted value by another **$1.03 per share**. It has the largest effect because it also raises forecast debt and subsequent interest under the required `L × net investment` convention.

## Period-1 timing correction

The original construction used full Q4 FY2026 plus the first 39 weeks of FY2027. That approximates November 1, 2026 through October 30, 2027, although period 1 was labeled as ending November 24, 2027.

BBWI’s fiscal Q3 ended October 31 and its 39-week reporting period ends near the end of October; it also states that Q4 is highly seasonal. [BBWI Q3 FY2026 Form 10-Q, fiscal-period definition and seasonality, pp. 2 and 8, lines 119 and 436–437](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm).

The proxy was shifted forward by 24 days:

`corrected P1 = original P1 − first 24/91 of Q4 FY2026 + first 24/91 of Q4 FY2027`.

Because daily sales are unavailable, the 24-day portions use straight-line quarterly allocation and each outcome’s FY2027 channel growth. This is more faithful to the valuation anniversary but remains an approximation because holiday sales are not evenly distributed.

| ID | Original P1 revenue | Corrected P1 revenue |
|---|---:|---:|
| 1 | 7,224.5 | 7,243.8 |
| 2 | 7,059.5 | 7,053.9 |
| 3 | 6,863.8 | 6,828.8 |

The signed effect on weighted value is **positive $0.02 per share**. The small effect does not justify changing any probability.

## Pre-fade sensitivity correction

The prior sensitivity held every ratio at period 3. Period 3 was not consistently the pre-fade year:

- ID 1 margin did not reach its pre-fade peak until periods 6–7.
- ID 2 margin began fading after period 2.
- ID 3 margin began fading immediately after period 1.
- Capex, D&A, and NWC reached their respective pre-fade levels in different periods.

The corrected sensitivity holds each ratio at its own last level before fading:

| ID | Margin | Capex/revenue | D&A/revenue | NWC/revenue |
|---|---:|---:|---:|---:|
| 1 | 15.5% | 3.4% | 3.3% | 2.5% |
| 2 | 12.0% | 3.0% | 3.3% | 4.0% |
| 3 | 10.0% | 2.7% | 3.3% | 7.0% |

This changes only the sensitivity cases, not the corrected base values.

## Restructuring residual

The original restructuring bridge started from the October 31 common deficit of $1,111m but omitted the $39.5649518m dividend declared after the balance-sheet date and before valuation.

The corrected unfloored residual is:

`−$1,111m − $39.5649518m = −$1,150.5649518m`, or **negative $5.70 per diluted share**.

Common recovery remains floored at zero, so weighted value is unchanged. [BBWI Q3 FY2026 Form 10-Q, consolidated balance sheet, p. 4](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm); [BBWI, “Declares Cash Dividend,” November 6, 2026, lines 351–357](https://investors.bbwinc.com/news-releases/news-release-details/bath-body-works-declares-cash-dividend-17).

## Checks that held

The independent recomputation in [04-refute-recompute.ps1](</C:/Users/Dylan/projects/company-reports/BBWI/BBWI-20261124T202000Z-231e/workings/04-refute-recompute.ps1>) confirmed:

- TTM revenue $7,193m, EBIT $1,154m, net income $742m, D&A $240m, capex $218m, and SBC $23m.
- `r = 4.92% + 4.41% = 9.33%`, without intermediate rounding. [U.S. Treasury, 11/23/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, November 1 ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).
- Probabilities sum to 1.00.
- Period-10 discount factor is 0.409832617 using repeated decimal division.
- Owner cash flow equals net income minus net investment plus net borrowing.
- Every terminal net-investment figure uses `(g/R) × NOPAT`.
- All 30 corrected operating balance sheets balance with a zero residual.
- The published margins remain defensible as outcome assumptions against BBWI history, Ulta’s 12.4% FY2025 margin, A&F’s 13.3% margin, and Damodaran’s 7.73% special-lines benchmark. The evidence does not prove a different margin. [Ulta FY2025 Form 10-K, Item 7, lines 1243–1248](https://www.sec.gov/Archives/edgar/data/1403568/000110465926035243/ulta-20260131x10k.htm); [A&F FY2025 Form 10-K, Item 7, lines 1218–1245](https://www.sec.gov/Archives/edgar/data/1018840/000101884026000012/anf-20260131.htm); [Damodaran, Cash Flow Drivers by Sector, Retail (Special Lines)](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/cfbasics.html).
- SBC at 0.4% remains supported by recent history and remains an expense.
- NWC assumptions already unwind part of the $321m supplier-finance balance rather than extrapolating the recent cash benefit. [BBWI Q3 FY2026 Form 10-Q, supplier-finance disclosure, p. 8](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm).
- Excess assets remain supportable at carrying value, subject to the stated uncertainty around Easton sale proceeds and minimum operating cash.

The 77.54% debt share remains a required policy convention, not a finding. No lender has committed to fund that proportion of every incremental investment; the ABL is collateral-dependent. The no-new-borrowing sensitivity shows the consequence of removing positive incremental debt financing.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | Outcome 1’s 15% terminal `R` relied on loyalty, brand, know-how, and distribution advantages that the filing shows are contestable and do not establish a present structural moat. [FY2025 10-K, Item 1 and Item 1A](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) | Confirmed; applied | **$(0.22)** |
| R2 | Assumption | Outcomes 1 and 2 reached terminal growth with approximately zero or negative P10 net investment before a large P11 step-up, so capex did not converge to the prescribed terminal economics. [Original model](</C:/Users/Dylan/projects/company-reports/BBWI/BBWI-20261124T202000Z-231e/workings/03-model-dcf.ps1>) | Confirmed; applied | **$(1.03)** |
| R3 | Calculation error | Period 1 was labeled November 24 to November 24 but was constructed from fiscal periods covering approximately November 1 to October 31. [Q3 FY2026 10-Q, fiscal-period definition](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm) | Confirmed; applied | **+$0.02** |
| R4 | Calculation error | The fade sensitivity held all ratios at period 3 even though each ratio began fading in a different period. [Original model](</C:/Users/Dylan/projects/company-reports/BBWI/BBWI-20261124T202000Z-231e/workings/03-model-dcf.ps1>) | Confirmed; applied | $0.00 base value |
| R5 | Calculation error | The restructuring residual omitted the declared $39.565m post-balance-sheet dividend. [BBWI dividend release](https://investors.bbwinc.com/news-releases/news-release-details/bath-body-works-declares-cash-dividend-17) | Confirmed; applied | $0.00 after floor |
| R6 | Assumption | The four outcomes were alleged to overlap or omit a sale outcome, but their causes remain distinct and no formal transaction process was disclosed. [November 19 Form 8-K](https://www.sec.gov/Archives/edgar/data/701985/000070198526000031/bbwi-20261119.htm) | Rejected | $0.00 |
| R7 | Calculation error | The baseline, `r`, probabilities, owner cash flows, discounting, terminal formula, and balance-sheet totals were alleged to contain arithmetic errors, but independent decimal recomputation reproduced them. [Refute calculation](</C:/Users/Dylan/projects/company-reports/BBWI/BBWI-20261124T202000Z-231e/workings/04-refute-recompute.ps1>) | Rejected | $0.00 |
| R8 | Assumption | The margins, SBC, working-capital unwind, and excess assets were alleged to contradict the cited history, but the evidence supports them as scenario judgments and does not establish replacements. [FY2025 10-K](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm); [Q3 FY2026 10-Q](https://www.sec.gov/Archives/edgar/data/701985/000070198526000033/bbwi-20261031.htm) | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| 1 — Relevance renewal | $49.44 | **$46.76** |
| 2 — Managed maturity | $24.75 | **$23.78** |
| 3 — Promotion spiral | $6.49 | **$6.33** |
| 4 — Balance-sheet restructuring | $0.00 | **$0.00** |
| **Probability weighted** | **$26.35** | **$25.12** |

The independent uncorrected recomputation was $49.4379, $24.7477, and $6.4862, matching the modeled values before applying findings.

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| 1 | $54.29 | $41.07 | $39.21 | $49.94 |
| 2 | $26.88 | $21.39 | $20.63 | $29.32 |
| 3 | $6.72 | $6.00 | $6.05 | $14.24 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| 1 | Relevance renewal | 0.30 | **$46.76** |
| 2 | Managed maturity | 0.40 | **$23.78** |
| 3 | Promotion spiral | 0.25 | **$6.33** |
| 4 | Balance-sheet restructuring | 0.05 | **$0.00** |
|  | **Probability-weighted value** | **1.00** | **$25.12** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---:|---:|---:|
| R1 | 1 | 0.30 → 0.30 | $49.44 → $48.71 |
| R2 | 1 | 0.30 → 0.30 | $48.71 → $46.60 |
| R2 | 2 | 0.40 → 0.40 | $24.75 → $23.80 |
| R2 | 3 | 0.25 → 0.25 | $6.49 → $6.41 |
| R3 | 1 | 0.30 → 0.30 | $46.60 → $46.76 |
| R3 | 2 | 0.40 → 0.40 | $23.80 → $23.78 |
| R3 | 3 | 0.25 → 0.25 | $6.41 → $6.33 |
| R4 | 1–3 | Unchanged | Base values unchanged; four sensitivities restated above |
| R5 | 4 | 0.05 → 0.05 | $0.00 → $0.00; unfloored $(5.50) → $(5.70) |