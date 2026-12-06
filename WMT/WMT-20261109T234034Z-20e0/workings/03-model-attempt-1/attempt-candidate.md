Constants — `r = 0.0488 + 0.0441 = 0.0929` (4.88% nominal 10-year Treasury, November 9, 2026, [Treasury daily par-yield table, 11/09/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); 4.41% trailing-12-month adjusted-payout U.S. implied ERP, November 1, 2026, [Damodaran, “Equity Risk Premiums”](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)); valuation date November 9, 2026; diluted shares 7,957.746 million; excess assets $0; `L = $57,243m debt / ($57,243m debt + $98,238m common equity) = 36.816%`; schedules are USD millions except percentages and per-share amounts.

# Walmart Inc. (WMT) — model-stage record

All sources were retrieved November 9, 2026, 18:10–18:22 CST. **S** denotes a sourced fact, **D** a calculation reproduced by [03-model-wmt.ps1](/C:/Users/Dylan/projects/company-reports/WMT/WMT-20261109T234034Z-20e0/workings/03-model-wmt.ps1), and **J** a judgment. Forecast assumptions are judgments; schedule figures and valuations derived from them are calculations.

## Model conclusion

The scenario value is **$35.14 per share D**:

- O1 Platform compounding: **$46.12**, or $40.51 with no new net borrowing.
- O2 Automation payoff: **$37.77**, or $32.82 with no new net borrowing.
- O3 Retail resilience: **$29.09**, or $24.17 with no new net borrowing.
- O4 Price-cost squeeze: **$9.62**, or $3.83 with no new net borrowing.
- O5 Funding failure: **$0.00** after the common-equity floor; unfloored value is negative $3.07.

No new primary evidence contradicts the five outcomes or their probabilities, so both remain unchanged.

One model-specific discrepancy is retained prominently: the Weigh stage’s period-10 financing envelopes contemplated net borrowing near zero. The Model rule instead requires borrowing equal to `L × net investment`. With `L = 36.816%`, O1–O4 carry materially positive borrowing. Their total owner-cash margins remain within the Weigh outcome envelopes, so this calculation does not change an outcome or probability.

## Primary evidence

- Walmart’s July 2026 balance sheet reports the assets, liabilities, $98.238 billion of common equity, and debt used below. It also reports $15 billion of undrawn U.S. facilities and $5.0 billion of cash not freely transferable to the United States. [Walmart, Form 10-Q for July 31, 2026, balance sheet pp. 5–6; Notes 3–6; MD&A pp. 24–26](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm)
- Q2 net sales were $186.100 billion, reported operating income $9.383 billion, and the quarter included a $2.9 billion tariff refund in cost of sales. Walmart guided FY2027 constant-currency net-sales growth to 4%–5%, adjusted operating-income growth to 7%–8.5%, tax to 23.5%–24.5%, and capex to about 4% of sales. [Walmart, Q2 FY2027 earnings release, pp. 3–5 and 13–17](https://www.sec.gov/Archives/edgar/data/104169/000010416926000145/earningsreleasefy27q2.htm); [Q2 Form 10-Q, Note 5 and MD&A “Recent Developments”](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm)
- Historical FY2022–FY2026 margins, D&A, capex, working capital, SBC, segment results and debt costs come from Walmart’s [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm), financial statements, Notes 1, 9, 11 and 14, and MD&A; and the [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/104169/000010416923000020/wmt-20230131.htm), corresponding statements and segment note.
- The October debt offerings demonstrate current funding access and establish refinancing coupons of 5.05%–5.55% for the U.S. notes and 4.15%–5.25% for the Canadian notes. [U.S. prospectus, cover and “Use of Proceeds”](https://www.sec.gov/Archives/edgar/data/104169/000119312526427921/d38470d424b5.htm); [Canadian prospectus, cover and “Use of Proceeds”](https://www.sec.gov/Archives/edgar/data/104169/000119312526427928/d61801d424b5.htm)
- The growth and partition assumptions use management’s evidence that e-commerce transactions remain less profitable than store transactions, WFS has not covered infrastructure, more than half of e-commerce fulfillment-center volume is automated, and depreciation has offset some wage productivity. [Walmart/JPMorgan Retail Roundup transcript, pp. 7 and 13](https://corporate.walmart.com/content/dam/corporate/documents/newsroom/events/2026-jp-morgan-annual-retail-roundup/2026-JP-Morgan-Annual-Retail-Roundup-Transcript.pdf); [Q2 FY2027 earnings-call transcript, pp. 4–18](https://corporate.walmart.com/content/dam/corporate/documents/newsroom/2026/08/20/walmart-releases-q2-fy27-earnings/q2-fy27-earnings-call-transcript.pdf)
- Terminal growth is bounded by the Federal Reserve’s 2% longer-run inflation objective and CBO’s 1.8% average real GDP growth projection for 2027–2036. [Federal Reserve, July 2026 Monetary Policy Report, “Statement on Longer Run Goals”](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm); [CBO, *The Budget and Economic Outlook: 2026 to 2036*, “Outlook for Output Growth”](https://www.cbo.gov/publication/62105)

## Starting balance sheet and financing

The July operating balance sheet is reconciled as follows:

| Opening line | Amount | Status |
|---|---:|---|
| Minimum operating cash | 8,000 | J from Research |
| Receivables + inventory + prepaids − payables − accruals − income taxes | (17,964) | D: 11,075 + 61,600 + 4,499 − 64,318 − 30,074 − 746 |
| Net property and equipment plus finance-lease ROU assets | 148,660 | D: 142,482 + 6,178 |
| Other net operating assets, reconciliation residual | 16,785 | D |
| Invested capital | **155,481** | D |
| Debt including finance leases | 57,243 | D |
| Common operating capital | 98,238 | S/D |
| Debt share `L` | **36.816%** | D |

Operating cash remains $8.0 billion in the schedules. NWC rolls by forecast working-capital investment; net PP&E rolls by capex less D&A; other net operating assets roll by identified other reinvestment; invested capital equals their sum.

Interest is charged on opening debt. The rate rises from 4.50% in P1 to 4.88% in P9–P10, reflecting the FY2026 4.1% weighted rate on fixed long-term debt, 4.0% short-term rate, and the higher October refinancing coupons.

The owner-cash DCF is an equity DCF: interest and NCI are deducted before attributable net income and net borrowing is included. Consequently, debt is not subtracted again from equity value.

## Assumption register

| ID | Definition, unit and period | Value and outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| A1 | Equity hurdle | 9.29%, every period and outcome | Treasury 4.88% + Damodaran ERP 4.41% | Market-derived inputs change after the valuation date |
| A2 | Opening segment net sales | U.S. 492,259; International 139,776; Sam’s 96,431; total 728,466 | FY2026 + current YTD − prior YTD, July 10-Q and FY2026 10-K | TTM contains FX and fuel effects |
| A3 | Normalized opening OI | 30,128 | 32,280 reported − 2,900 tariff refund + 722 PhonePe charge + 181 reorganization − 155 legal credit | Not a complete audit-quality normalization |
| A4 | Segment growth | Transaction/unit × price/mix × footprint/FX; outcome-specific schedules below | Q2 transactions, tickets, unit growth, e-commerce and International performance | Walmart does not disclose complete price/volume decomposition |
| A5 | Margins | Outcome-specific segment margins and corporate drag | Five-year and TTM segment history; guidance; platform and automation evidence | Platform contribution and automation returns are not separately disclosed |
| A6 | Capex and D&A | P1 capex approximately 4%; fades by outcome; D&A 2.1%–2.2% | FY2022–FY2026 capex/sales 2.31%→3.77%; D&A 1.81%–2.01%; FY2027 capex guide ≈4% | No maintenance/growth-capex split |
| A7 | Working capital | O1/O2 0.05%, O3 0.08%, O4 0.20% of annual sales | Five-year history ranged from a 1.16% investment to a 0.42% release | Highly seasonal; balance-sheet dates differ from forecast dates |
| A8 | Tax | O1–O3 24%; O4 23.5%; O5 15% before losses | FY2027 guidance 23.5%–24.5%; U.S. statutory rate 21% | Geographic mix, discrete items and losses |
| A9 | SBC | 0.50%–0.52% of sales in O1–O3; fades to 0.35% in O4 | FY2022–FY2026 SBC/sales rose from 0.20% to 0.51% | Future grant mix and valuation |
| A10 | Net borrowing | `36.816% × (capex − D&A + WC + other reinvestment)` | July debt and common equity | Actual financing depends on refinancing and management choice |
| A11 | Other reinvestment | Zero in O1–O4 | No quantified recurring amount; Vibe purchase price undisclosed | If acquisitions are necessary, owner cash is overstated |
| A12 | Excess assets | Zero | Nominal cash surplus is below the $5.0bn transfer-restricted balance; strategic investments cannot be allocated reliably to common | Updated geographic cash and tax basis could change this |
| A13 | Terminal growth | O1 3.0%; O2 2.8%; O3 2.5%; O4 1.0% | Fed inflation target and CBO real-growth range | Currency and country mix |
| A14 | O5 common recovery | Zero | Common is subordinate and no evidence supports a positive recovery under the modeled compound failure | Actual restructuring terms are unknowable |
| A15 | Shares | 7,957.746m, constant | August 26 shares outstanding plus Q2 dilutive awards | No buyback accretion; actual November count unavailable |

Acquisitions and dividends are not separate forecast lines. SBC remains an expense within operating income and is never added back.

## Period 1

### Component construction

FY2027 guidance midpoint is $738,202 million. Subtracting H1 actual net sales of $361,784 million and Q3 guidance midpoint of $183,801 million produces an implied FY2027 Q4 of $192,617 million D. P1 counts only November 10, 2026 onward:

| Future component | O1 | O2 | O3 | O4 | O5 |
|---|---:|---:|---:|---:|---:|
| FY2027 Q4 remainder, 82/92 days | 171,680 | 171,680 | 171,680 | 171,680 | 171,680 |
| FY2028 Q1 | 184,278 | 182,842 | 180,787 | 176,934 | 168,771 |
| FY2028 Q2 | 195,204 | 193,683 | 191,506 | 187,425 | 178,777 |
| FY2028 Q3 | 192,792 | 191,290 | 189,140 | 185,109 | 176,568 |
| FY2028 Q4 stub, 9/92 days | 19,765 | 19,611 | 19,390 | 18,977 | 18,101 |
| **P1 net sales** | **763,719** | **759,105** | **752,504** | **740,125** | **713,897** |

This uses the guided current-quarter remainder and applies each outcome’s segment-driver-consistent factor to the next-year components. Mixing constant-currency guidance with reported sales is an unavoidable approximation.

Cash generated or spent from July 31 through November 9 is elapsed and is not a future DCF receipt. Because no later balance sheet exists, it is also not invented as an excess-asset adjustment. October note proceeds are treated as refinancing evidence, not value-added cash.

### Guidance and run-rate comparison

The Q2 run rate removes the full $2.9 billion tariff-refund accounting benefit:

- Sales: `186,100 × 4 = 744,400`.
- Normalized OI: `(9,383 − 2,900) × 4 = 25,932`, or 3.48% of annualized sales.
- Capex: `(14,181 YTD − 6,684 Q1) × 4 = 29,988`, or 4.03%.
- D&A: `(7,746 YTD − 3,821 Q1) × 4 = 15,700`, or 2.11%.
- Adjusted Q2 tax rate: 24.8%.

Subtracting the gross refund without adding back price reinvestment makes 3.48% a deliberately conservative run-rate comparator rather than a normalized forecast.

| Outcome | Line | Outcome P1 | Guidance | Q2 annualized | P1 target or contract |
|---|---|---:|---:|---:|---|
| O1 | Net sales | 763,719 | 738,202 midpoint | 744,400 | Q3 growth 3.0%–3.75% |
| O1 | Operating margin | 4.51% | 4.52% implied midpoint | 3.48% normalized | Long-term OI leverage target |
| O1 | Capex | 30,549 / 4.00% | ≈4.0% | 29,988 / 4.03% | FY2027 ≈4% |
| O1 | D&A | 16,420 / 2.15% | Not guided | 15,700 / 2.11% | None |
| O1 | Tax | 24.0% | 23.5%–24.5% | 24.8% | FY2027 range |
| O2 | Net sales | 759,105 | 738,202 | 744,400 | Q3 growth 3.0%–3.75% |
| O2 | Operating margin | 4.46% | 4.52% | 3.48% | Long-term OI leverage target |
| O2 | Capex | 30,364 / 4.00% | ≈4.0% | 29,988 / 4.03% | FY2027 ≈4% |
| O2 | D&A | 16,321 / 2.15% | Not guided | 15,700 / 2.11% | None |
| O2 | Tax | 24.0% | 23.5%–24.5% | 24.8% | FY2027 range |
| O3 | Net sales | 752,504 | 738,202 | 744,400 | Q3 growth 3.0%–3.75% |
| O3 | Operating margin | 4.34% | 4.52% | 3.48% | Long-term OI leverage target |
| O3 | Capex | 30,100 / 4.00% | ≈4.0% | 29,988 / 4.03% | FY2027 ≈4% |
| O3 | D&A | 16,179 / 2.15% | Not guided | 15,700 / 2.11% | None |
| O3 | Tax | 24.0% | 23.5%–24.5% | 24.8% | FY2027 range |
| O4 | Net sales | 740,125 | 738,202 | 744,400 | Q3 growth 3.0%–3.75% |
| O4 | Operating margin | 3.98% | 4.52% | 3.48% | No impairment target |
| O4 | Capex | 30,345 / 4.10% | ≈4.0% | 29,988 / 4.03% | FY2027 ≈4% |
| O4 | D&A | 15,913 / 2.15% | Not guided | 15,700 / 2.11% | None |
| O4 | Tax | 23.5% | 23.5%–24.5% | 24.8% | FY2027 range |
| O5 | Net sales | 713,897 | 738,202 | 744,400 | None supporting failure |
| O5 | Operating margin | 3.00% | 4.52% | 3.48% | None |
| O5 | Capex | 24,986 / 3.50% | ≈4.0% | 29,988 / 4.03% | None |
| O5 | D&A | 14,992 / 2.10% | Not guided | 15,700 / 2.11% | None |
| O5 | Tax | 15.0% before losses | 23.5%–24.5% | 24.8% | None |

O1 and O2 sales exceed the FY2027 midpoint by 3.46% and 2.83%, respectively, because P1 contains three full FY2028 quarters and assumes current digital, International and unit momentum persists. O1–O4 margins are 14%–30% above the refund-stripped Q2 comparator because that comparator subtracts the gross refund while retaining the price investment it funded; the forecasts instead anchor near management’s 4.52% adjusted FY2027 midpoint. O5’s lower margin, capex and tax assumptions are part of its compound-distress path.

## Common discount schedule

| Period | End date | Discount factor | O1 PV | O2 PV | O3 PV | O4 PV |
|---:|---|---:|---:|---:|---:|---:|
| P1 | 2027-11-09 | 0.914997 | 13,377 | 12,977 | 12,133 | 9,351 |
| P2 | 2028-11-09 | 0.837219 | 14,012 | 13,022 | 11,830 | 7,941 |
| P3 | 2029-11-09 | 0.766053 | 14,570 | 12,993 | 11,478 | 6,859 |
| P4 | 2030-11-09 | 0.700936 | 15,192 | 13,006 | 11,076 | 5,861 |
| P5 | 2031-11-09 | 0.641354 | 15,579 | 12,892 | 10,648 | 4,866 |
| P6 | 2032-11-09 | 0.586837 | 15,550 | 12,722 | 10,228 | 4,196 |
| P7 | 2033-11-09 | 0.536954 | 15,173 | 12,424 | 9,766 | 3,563 |
| P8 | 2034-11-09 | 0.491311 | 14,692 | 12,042 | 9,324 | 2,978 |
| P9 | 2035-11-09 | 0.449548 | 14,148 | 11,617 | 8,873 | 2,544 |
| P10 | 2036-11-09 | 0.411335 | 13,528 | 11,112 | 8,476 | 2,213 |

# O1 — Platform compounding

O1 assumes digital density, advertising, marketplace, fulfillment and membership make the fully loaded e-commerce transaction at least as profitable as a store transaction. P10 growth is 3.39%, within 0.39 points of terminal growth.

Driver triplets are transaction or unit growth / price-mix / footprint or FX, in percent.

| P | U.S. drivers | U.S. sales | Intl. drivers | Intl. sales | Sam’s drivers | Sam’s sales | Total sales |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2.5/1.3/0.4 | 513,169 | 3.5/2.0/1.2 | 149,332 | 3.0/1.5/0.4 | 101,217 | 763,719 |
| 2 | 2.6/1.4/0.4 | 536,018 | 3.4/1.9/1.1 | 159,074 | 2.9/1.5/0.4 | 106,137 | 801,230 |
| 3 | 2.6/1.4/0.3 | 559,327 | 3.2/1.8/1.0 | 168,791 | 2.8/1.4/0.4 | 111,079 | 839,197 |
| 4 | 2.5/1.4/0.3 | 583,081 | 3.0/1.7/0.9 | 178,401 | 2.7/1.4/0.4 | 116,138 | 877,620 |
| 5 | 2.4/1.4/0.3 | 607,250 | 2.8/1.6/0.8 | 187,821 | 2.6/1.3/0.3 | 121,069 | 916,141 |
| 6 | 2.3/1.3/0.3 | 631,181 | 2.6/1.5/0.8 | 197,160 | 2.4/1.3/0.3 | 125,963 | 954,304 |
| 7 | 2.2/1.3/0.3 | 655,413 | 2.4/1.4/0.7 | 206,151 | 2.2/1.2/0.3 | 130,670 | 992,234 |
| 8 | 2.1/1.3/0.2 | 679,231 | 2.2/1.3/0.6 | 214,706 | 2.1/1.2/0.2 | 135,285 | 1,029,223 |
| 9 | 2.0/1.2/0.2 | 702,532 | 2.1/1.2/0.6 | 223,177 | 2.0/1.1/0.2 | 139,788 | 1,065,497 |
| 10 | 1.9/1.2/0.2 | 725,920 | 2.0/1.2/0.5 | 231,524 | 1.8/1.1/0.2 | 144,157 | 1,101,601 |

U.S. segment margin rises from 5.50% to 6.30%, International from 4.20% to 5.20%, and Sam’s from 2.85% to 3.50%; corporate drag fades from 0.38% to 0.34% of sales.

| P | Total revenue | OI | OI % | Interest | Pretax | Tax | NCI | NI common | SBC memo | D&A | Capex | WC | Other | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 771,738 | 34,479 | 4.51% | 2,576 | 31,903 | 7,657 | 458 | 23,788 | 3,971 | 16,420 | 30,549 | 382 | 0 | 5,342 | 14,620 |
| 2 | 809,883 | 37,291 | 4.65% | 2,848 | 34,444 | 8,266 | 481 | 25,696 | 4,166 | 17,467 | 31,248 | 401 | 0 | 5,221 | 16,736 |
| 3 | 848,428 | 40,319 | 4.80% | 3,119 | 37,200 | 8,928 | 504 | 27,769 | 4,364 | 18,462 | 31,889 | 420 | 0 | 5,098 | 19,020 |
| 4 | 887,537 | 43,400 | 4.95% | 3,390 | 40,010 | 9,602 | 527 | 29,881 | 4,476 | 19,483 | 32,033 | 439 | 0 | 4,782 | 21,674 |
| 5 | 926,676 | 46,391 | 5.06% | 3,651 | 42,739 | 10,257 | 550 | 31,932 | 4,672 | 20,430 | 32,065 | 458 | 0 | 4,452 | 24,291 |
| 6 | 965,565 | 49,200 | 5.16% | 3,902 | 45,298 | 10,872 | 573 | 33,854 | 4,772 | 21,281 | 32,446 | 477 | 0 | 4,286 | 26,498 |
| 7 | 1,004,141 | 51,848 | 5.23% | 4,148 | 47,699 | 11,448 | 595 | 35,656 | 4,961 | 22,028 | 33,240 | 496 | 0 | 4,311 | 28,258 |
| 8 | 1,041,882 | 54,399 | 5.29% | 4,401 | 49,999 | 12,000 | 618 | 37,381 | 5,146 | 22,643 | 33,964 | 515 | 0 | 4,358 | 29,903 |
| 9 | 1,078,815 | 56,813 | 5.33% | 4,641 | 52,172 | 12,521 | 639 | 39,011 | 5,327 | 23,228 | 34,629 | 533 | 0 | 4,394 | 31,471 |
| 10 | 1,115,921 | 59,072 | 5.36% | 4,855 | 54,217 | 13,012 | 661 | 40,544 | 5,508 | 23,684 | 35,251 | 551 | 0 | 4,461 | 32,888 |

P1 owner-cash bridge, using unrounded inputs:

`23,788 + 16,420 − 30,549 − 382 − 0 + 5,342 = 14,620 D`.

| P | Operating cash | NWC | Net PP&E | Other NOA | Invested capital | Debt | Common operating capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8,000 | (17,582) | 162,789 | 16,785 | 169,992 | 62,585 | 107,406 |
| 2 | 8,000 | (17,182) | 176,570 | 16,785 | 184,173 | 67,807 | 116,367 |
| 3 | 8,000 | (16,762) | 189,997 | 16,785 | 198,020 | 72,905 | 125,116 |
| 4 | 8,000 | (16,323) | 202,547 | 16,785 | 211,009 | 77,687 | 133,322 |
| 5 | 8,000 | (15,865) | 214,182 | 16,785 | 223,102 | 82,139 | 140,963 |
| 6 | 8,000 | (15,388) | 225,347 | 16,785 | 234,745 | 86,425 | 148,319 |
| 7 | 8,000 | (14,892) | 236,560 | 16,785 | 246,453 | 90,736 | 155,717 |
| 8 | 8,000 | (14,377) | 247,881 | 16,785 | 258,289 | 95,094 | 163,195 |
| 9 | 8,000 | (13,844) | 259,282 | 16,785 | 270,223 | 99,487 | 170,735 |
| 10 | 8,000 | (13,294) | 270,849 | 16,785 | 282,340 | 103,948 | 178,392 |

### O1 partition tests

| P | Funding | Platform gap, bps | Platform after infrastructure | OI leverage | Pre-borrow OCF % | Automation net saving | O1 pass |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | (100) | (0.10)% | 1 | 1.21% | (0.10)% | 0 |
| 2 | 0 | (70) | (0.05)% | 1 | 1.44% | 0.00% | 0 |
| 3 | 0 | (40) | 0.00% | 1 | 1.66% | 0.05% | 0 |
| 4 | 0 | (10) | 0.02% | 1 | 1.92% | 0.10% | 0 |
| 5 | 0 | 10 | 0.05% | 1 | 2.17% | 0.15% | 0 |
| 6 | 0 | 20 | 0.08% | 1 | 2.33% | 0.18% | **1** |
| 7 | 0 | 30 | 0.10% | 1 | 2.41% | 0.20% | **1** |
| 8 | 0 | 35 | 0.12% | 1 | 2.48% | 0.22% | **1** |
| 9 | 0 | 40 | 0.14% | 1 | 2.54% | 0.23% | **1** |
| 10 | 0 | 45 | 0.15% | 1 | 2.58% | 0.25% | **1** |

O1 confirms two consecutive platform endpoints in P5–P6 and remains satisfied at P10. O2 and O4 assignment flags remain zero because O1 has priority.

### O1 terminal and value

- Terminal net sales 1,134,649; operating margin 5.36%; OI 60,844; NI 41,706.
- D&A 24,395; capex 36,309; WC investment 567; other reinvestment zero.
- Net investment 12,481; net borrowing 4,595; owner cash 33,820.
- Terminal reinvestment rate 27.80%; `g/reinvestment = 10.79%`; balance-sheet incremental RONIC also 10.79%, versus `r = 9.29%`.
- The 1.50-point terminal excess return is attributed only to the structural procurement-cost and installed distribution/ecosystem moats classified in Research. Sam’s annual contract and outcome-dependent data advantage are not used to justify perpetual excess returns.
- PV explicit owner cash 145,822; P10 terminal value 537,675; PV terminal 221,164; equity value 366,986.
- **Value: $46.12 per share.**
- `r − 100 bp`: $55.51; `r + 100 bp`: $39.33.
- Zero net borrowing, with opening debt held constant: **$40.51**.
- Holding P5 growth, margin, capex, D&A and WC ratios through P10 and terminal: **$42.68**.

# O2 — Automation payoff

O2 keeps the platform transaction below store profitability but assumes automation savings exceed depreciation, implementation and maintenance cost. P10 growth is 3.03%, 0.23 points above terminal growth.

| P | U.S. drivers | U.S. sales | Intl. drivers | Intl. sales | Sam’s drivers | Sam’s sales | Total sales |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2.2/1.2/0.3 | 510,653 | 3.0/1.8/1.0 | 148,026 | 2.6/1.2/0.3 | 100,426 | 759,105 |
| 2 | 2.2/1.2/0.3 | 529,735 | 2.9/1.7/1.0 | 156,458 | 2.5/1.2/0.3 | 104,484 | 790,676 |
| 3 | 2.1/1.2/0.3 | 548,991 | 2.8/1.6/0.9 | 164,883 | 2.4/1.2/0.3 | 108,601 | 822,475 |
| 4 | 2.0/1.1/0.3 | 567,829 | 2.6/1.5/0.8 | 173,081 | 2.3/1.1/0.3 | 112,657 | 853,567 |
| 5 | 1.9/1.1/0.3 | 586,738 | 2.4/1.4/0.8 | 181,154 | 2.2/1.1/0.3 | 116,752 | 884,643 |
| 6 | 1.8/1.1/0.2 | 605,077 | 2.3/1.4/0.7 | 189,230 | 2.1/1.1/0.2 | 120,756 | 915,063 |
| 7 | 1.7/1.0/0.2 | 622,760 | 2.2/1.3/0.7 | 197,279 | 2.0/1.0/0.2 | 124,651 | 944,690 |
| 8 | 1.7/1.0/0.2 | 640,960 | 2.1/1.3/0.6 | 205,264 | 1.9/1.0/0.2 | 128,546 | 974,770 |
| 9 | 1.6/1.0/0.2 | 659,043 | 2.0/1.2/0.6 | 213,153 | 1.8/1.0/0.2 | 132,433 | 1,004,629 |
| 10 | 1.6/1.0/0.2 | 677,636 | 2.0/1.2/0.5 | 221,125 | 1.7/1.0/0.2 | 136,303 | 1,035,065 |

U.S. margin rises from 5.45% to 5.73%, International from 4.10% to 4.73%, and Sam’s from 2.80% to 3.02%; corporate drag fades from 0.38% to 0.35%.

| P | Total revenue | OI | OI % | Interest | Pretax | Tax | NCI | NI common | SBC | D&A | Capex | WC | Other | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 766,924 | 33,827 | 4.46% | 2,576 | 31,251 | 7,500 | 455 | 23,295 | 3,796 | 16,321 | 30,364 | 380 | 0 | 5,310 | 14,182 |
| 2 | 798,979 | 35,570 | 4.50% | 2,846 | 32,724 | 7,854 | 474 | 24,396 | 3,953 | 17,237 | 30,836 | 395 | 0 | 5,152 | 15,553 |
| 3 | 831,275 | 37,364 | 4.54% | 3,114 | 34,249 | 8,220 | 493 | 25,536 | 4,112 | 18,094 | 31,254 | 411 | 0 | 4,996 | 16,962 |
| 4 | 862,786 | 39,327 | 4.61% | 3,381 | 35,947 | 8,627 | 512 | 26,807 | 4,268 | 18,949 | 31,582 | 427 | 0 | 4,808 | 18,556 |
| 5 | 894,374 | 41,234 | 4.66% | 3,643 | 37,591 | 9,022 | 531 | 28,038 | 4,423 | 19,728 | 31,847 | 442 | 0 | 4,625 | 20,101 |
| 6 | 925,129 | 43,116 | 4.71% | 3,901 | 39,214 | 9,411 | 549 | 29,254 | 4,575 | 20,497 | 32,027 | 458 | 0 | 4,413 | 21,680 |
| 7 | 955,270 | 44,848 | 4.75% | 4,154 | 40,694 | 9,767 | 567 | 30,361 | 4,723 | 21,161 | 32,119 | 472 | 0 | 4,208 | 23,138 |
| 8 | 985,785 | 46,498 | 4.77% | 4,402 | 42,097 | 10,103 | 585 | 31,409 | 4,874 | 21,737 | 32,167 | 487 | 0 | 4,019 | 24,511 |
| 9 | 1,016,082 | 48,106 | 4.79% | 4,625 | 43,481 | 10,436 | 603 | 32,443 | 5,023 | 22,202 | 32,148 | 502 | 0 | 3,847 | 25,842 |
| 10 | 1,046,968 | 49,781 | 4.81% | 4,813 | 44,969 | 10,792 | 621 | 33,555 | 5,175 | 22,771 | 32,605 | 518 | 0 | 3,811 | 27,015 |

P1 bridge:

`23,295 + 16,321 − 30,364 − 380 − 0 + 5,310 = 14,182 D`.

| P | Op. cash | NWC | Net PP&E | Other NOA | Invested capital | Debt | Common operating capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8,000 | (17,584) | 162,703 | 16,785 | 169,904 | 62,553 | 107,351 |
| 2 | 8,000 | (17,189) | 176,303 | 16,785 | 183,899 | 67,706 | 116,193 |
| 3 | 8,000 | (16,778) | 189,463 | 16,785 | 197,470 | 72,702 | 124,768 |
| 4 | 8,000 | (16,351) | 202,095 | 16,785 | 210,529 | 77,510 | 133,019 |
| 5 | 8,000 | (15,909) | 214,215 | 16,785 | 223,091 | 82,135 | 140,956 |
| 6 | 8,000 | (15,451) | 225,745 | 16,785 | 235,079 | 86,548 | 148,530 |
| 7 | 8,000 | (14,979) | 236,703 | 16,785 | 246,509 | 90,757 | 155,753 |
| 8 | 8,000 | (14,492) | 247,133 | 16,785 | 257,427 | 94,776 | 162,651 |
| 9 | 8,000 | (13,989) | 257,079 | 16,785 | 267,875 | 98,623 | 169,252 |
| 10 | 8,000 | (13,472) | 266,912 | 16,785 | 278,226 | 102,434 | 175,792 |

### O2 partition tests

| P | Funding | Platform gap, bps | Platform after infrastructure | OI leverage | Pre-borrow OCF % | Automation net saving | O2 pass |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | (110) | (0.10)% | 1 | 1.17% | (0.20)% | 0 |
| 2 | 0 | (100) | (0.08)% | 1 | 1.32% | (0.10)% | 0 |
| 3 | 0 | (90) | (0.06)% | 1 | 1.45% | 0.00% | 0 |
| 4 | 0 | (80) | (0.04)% | 1 | 1.61% | 0.05% | 0 |
| 5 | 0 | (70) | (0.02)% | 1 | 1.75% | 0.10% | 0 |
| 6 | 0 | (60) | 0.00% | 1 | 1.89% | 0.15% | 0 |
| 7 | 0 | (50) | 0.00% | 1 | 2.00% | 0.20% | **1** |
| 8 | 0 | (40) | 0.01% | 1 | 2.10% | 0.22% | **1** |
| 9 | 0 | (30) | 0.01% | 1 | 2.19% | 0.24% | **1** |
| 10 | 0 | (20) | 0.01% | 1 | 2.24% | 0.25% | **1** |

The platform gap remains negative, so O1 fails. Automation is positive for two consecutive endpoints before P7, OI grows faster than sales, and pre-borrow owner cash exceeds 1.5%; O2 therefore confirms at P7 and remains satisfied at P10.

### O2 terminal and value

- Terminal sales 1,064,047; margin 4.81%; OI 51,175; NI 34,456.
- D&A 23,409; capex 33,517; WC 532; net investment 10,640; net borrowing 3,917; owner cash 27,733.
- Terminal reinvestment rate 28.12%; implied and balance-sheet RONIC 9.96%, versus `r = 9.29%`.
- The 0.67-point excess return rests on structural procurement and installed distribution advantages. No perpetual value is assigned to Sam’s one-year membership lock-in.
- PV explicit 124,809; P10 terminal value 427,315; PV terminal 175,770; equity value 300,579.
- **Value: $37.77 per share.**
- Rate sensitivity: $45.11 at `r − 100 bp`; $32.41 at `r + 100 bp`.
- Zero net borrowing: **$32.82**.
- P5 pre-fade ratios held: **$34.11**.

# O3 — Retail resilience

O3 retains historical retail economics without satisfying either transformation test. P10 and terminal growth are both 2.50%.

| P | U.S. drivers | U.S. sales | Intl. drivers | Intl. sales | Sam’s drivers | Sam’s sales | Total sales |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1.8/1.0/0.2 | 507,143 | 2.2/1.3/0.7 | 145,721 | 2.1/1.0/0.2 | 99,639 | 752,504 |
| 2 | 1.8/1.0/0.2 | 522,477 | 2.2/1.3/0.7 | 151,919 | 2.0/1.0/0.2 | 102,854 | 777,250 |
| 3 | 1.7/1.0/0.2 | 537,746 | 2.1/1.2/0.6 | 157,912 | 2.0/1.0/0.2 | 106,172 | 801,831 |
| 4 | 1.7/1.0/0.2 | 553,462 | 2.0/1.2/0.6 | 163,982 | 1.9/0.9/0.2 | 109,381 | 826,825 |
| 5 | 1.6/1.0/0.2 | 569,076 | 1.9/1.1/0.5 | 169,780 | 1.8/0.9/0.2 | 112,577 | 851,433 |
| 6 | 1.6/0.9/0.2 | 584,552 | 1.8/1.1/0.5 | 175,611 | 1.8/0.9/0.2 | 115,866 | 876,029 |
| 7 | 1.5/0.9/0.1 | 599,258 | 1.7/1.0/0.4 | 181,104 | 1.7/0.8/0.1 | 118,897 | 899,260 |
| 8 | 1.5/0.9/0.1 | 614,335 | 1.6/1.0/0.4 | 186,585 | 1.6/0.8/0.1 | 121,888 | 922,808 |
| 9 | 1.4/0.9/0.1 | 629,171 | 1.5/1.0/0.3 | 191,851 | 1.5/0.8/0.1 | 124,831 | 945,853 |
| 10 | 1.4/0.9/0.1 | 644,365 | 1.5/1.0/0.3 | 197,266 | 1.5/0.8/0.1 | 127,844 | 969,476 |

U.S. margin settles at 5.25%, International at 4.00%, Sam’s at 2.80%, and corporate drag remains 0.40%.

| P | Total revenue | OI | OI % | Interest | Pretax | Tax | NCI | NI common | SBC | D&A | Capex | WC | Other | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 760,104 | 32,691 | 4.34% | 2,576 | 30,115 | 7,228 | 452 | 22,436 | 3,763 | 16,179 | 30,100 | 602 | 0 | 5,347 | 13,260 |
| 2 | 785,100 | 33,749 | 4.34% | 2,848 | 30,901 | 7,416 | 466 | 23,018 | 3,886 | 16,866 | 30,313 | 622 | 0 | 5,179 | 14,130 |
| 3 | 809,929 | 34,798 | 4.34% | 3,117 | 31,681 | 7,603 | 481 | 23,596 | 4,009 | 17,480 | 30,470 | 641 | 0 | 5,019 | 14,984 |
| 4 | 835,175 | 35,759 | 4.32% | 3,385 | 32,375 | 7,770 | 496 | 24,109 | 4,134 | 18,107 | 30,593 | 661 | 0 | 4,840 | 15,802 |
| 5 | 860,033 | 36,642 | 4.30% | 3,649 | 32,994 | 7,919 | 511 | 24,564 | 4,257 | 18,732 | 30,652 | 681 | 0 | 4,639 | 16,603 |
| 6 | 884,877 | 37,583 | 4.29% | 3,908 | 33,675 | 8,082 | 526 | 25,067 | 4,380 | 19,273 | 30,661 | 701 | 0 | 4,451 | 17,429 |
| 7 | 908,342 | 38,521 | 4.28% | 4,162 | 34,359 | 8,246 | 540 | 25,573 | 4,496 | 19,604 | 30,575 | 719 | 0 | 4,304 | 18,187 |
| 8 | 932,128 | 39,475 | 4.28% | 4,415 | 35,060 | 8,414 | 554 | 26,092 | 4,614 | 19,933 | 30,453 | 738 | 0 | 4,145 | 18,979 |
| 9 | 955,406 | 40,405 | 4.27% | 4,644 | 35,761 | 8,583 | 568 | 26,611 | 4,729 | 20,147 | 30,267 | 757 | 0 | 4,005 | 19,738 |
| 10 | 979,267 | 41,422 | 4.27% | 4,840 | 36,582 | 8,780 | 582 | 27,221 | 4,847 | 20,359 | 30,054 | 776 | 0 | 3,855 | 20,605 |

P1 bridge:

`22,436 + 16,179 − 30,100 − 602 − 0 + 5,347 = 13,260 D`.

| P | Op. cash | NWC | Net PP&E | Other NOA | Invested capital | Debt | Common operating capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8,000 | (17,362) | 162,581 | 16,785 | 170,004 | 62,590 | 107,414 |
| 2 | 8,000 | (16,740) | 176,028 | 16,785 | 184,073 | 67,769 | 116,303 |
| 3 | 8,000 | (16,099) | 189,017 | 16,785 | 197,704 | 72,788 | 124,916 |
| 4 | 8,000 | (15,437) | 201,502 | 16,785 | 210,850 | 77,628 | 133,222 |
| 5 | 8,000 | (14,756) | 213,423 | 16,785 | 223,451 | 82,267 | 141,184 |
| 6 | 8,000 | (14,055) | 224,811 | 16,785 | 235,541 | 86,718 | 148,822 |
| 7 | 8,000 | (13,336) | 235,782 | 16,785 | 247,231 | 91,022 | 156,209 |
| 8 | 8,000 | (12,598) | 246,302 | 16,785 | 258,489 | 95,167 | 163,322 |
| 9 | 8,000 | (11,841) | 256,422 | 16,785 | 269,367 | 99,172 | 170,195 |
| 10 | 8,000 | (11,065) | 266,117 | 16,785 | 279,837 | 103,027 | 176,810 |

### O3 partition tests

| P | Funding | Platform gap, bps | Platform after infrastructure | OI leverage | Pre-borrow OCF % | Automation net saving | O4 impairment |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | (120) | (0.10)% | 1 | 1.05% | (0.20)% | 0 |
| 2 | 0 | (110) | (0.08)% | 0 | 1.15% | (0.15)% | 0 |
| 3 | 0 | (100) | (0.06)% | 0 | 1.24% | (0.10)% | 0 |
| 4 | 0 | (90) | (0.05)% | 0 | 1.33% | (0.05)% | 0 |
| 5 | 0 | (80) | (0.04)% | 0 | 1.41% | 0.00% | 0 |
| 6 | 0 | (70) | (0.03)% | 0 | 1.48% | 0.00% | 0 |
| 7 | 0 | (60) | (0.02)% | 0 | 1.54% | 0.00% | 0 |
| 8 | 0 | (50) | (0.01)% | 0 | 1.61% | 0.01% | 0 |
| 9 | 0 | (40) | 0.00% | 0 | 1.66% | 0.01% | 0 |
| 10 | 0 | (30) | 0.00% | 1 | 1.73% | 0.01% | 0 |

O1 fails because the platform gap never closes. O2 fails because automation savings do not produce the required sustained OI leverage. O4 fails because neither operating margin nor pre-borrow owner cash breaches the impairment thresholds. O3 is therefore the residual.

### O3 terminal and value

- Terminal sales 993,713; margin 4.27%; OI 42,457; NI 27,850.
- D&A 20,868; capex 30,805; WC 795; net investment 10,732; net borrowing 3,951; owner cash 21,069.
- Terminal reinvestment rate 34.09%; implied and balance-sheet RONIC 7.33%, below `r`.
- PV explicit 103,832; P10 terminal value 310,298; PV terminal 127,636; equity value 231,468.
- **Value: $29.09 per share.**
- Rate sensitivity: $34.31 at `r − 100 bp`; $25.22 at `r + 100 bp`.
- Zero net borrowing: **$24.17**.
- P5 pre-fade ratios held: **$27.12**.

# O4 — Price-cost squeeze

O4 assumes persistent price investment, delivery, labor, claims, depreciation and regulation overwhelm platform and automation benefits. P10 growth of 0.96% is effectively at 1.0% terminal growth.

| P | U.S. drivers | U.S. sales | Intl. drivers | Intl. sales | Sam’s drivers | Sam’s sales | Total sales |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.4/0.9/0.1 | 499,175 | 0.8/1.0/0.4 | 142,872 | 0.8/0.8/0.1 | 98,078 | 740,125 |
| 2 | 0.4/0.9/0.1 | 506,188 | 0.8/1.0/0.4 | 146,037 | 0.8/0.8/0.1 | 99,753 | 751,978 |
| 3 | 0.3/0.9/0.1 | 512,788 | 0.7/0.9/0.3 | 148,828 | 0.7/0.8/0.1 | 101,356 | 762,973 |
| 4 | 0.3/0.8/0.1 | 518,959 | 0.7/0.9/0.3 | 151,673 | 0.7/0.7/0.1 | 102,883 | 773,515 |
| 5 | 0.3/0.8/0.1 | 525,205 | 0.6/0.8/0.3 | 154,265 | 0.6/0.7/0.1 | 104,329 | 783,799 |
| 6 | 0.2/0.8/0.1 | 530,996 | 0.6/0.8/0.2 | 156,745 | 0.6/0.7/0.1 | 105,795 | 793,536 |
| 7 | 0.2/0.7/0.0 | 535,782 | 0.5/0.7/0.2 | 158,948 | 0.5/0.6/0.1 | 107,069 | 801,800 |
| 8 | 0.2/0.7/0.0 | 540,612 | 0.5/0.7/0.2 | 161,183 | 0.5/0.6/0.1 | 108,359 | 810,153 |
| 9 | 0.2/0.7/0.0 | 545,485 | 0.4/0.6/0.1 | 162,961 | 0.4/0.6/0.1 | 109,554 | 818,001 |
| 10 | 0.2/0.7/0.0 | 550,402 | 0.4/0.6/0.1 | 164,760 | 0.3/0.6/0.1 | 110,653 | 825,814 |

U.S. margin falls from 5.00% to 4.00%, International from 3.70% to 2.80%, and Sam’s from 2.60% to 2.00%; corporate drag rises from 0.45% to 0.55%.

| P | Total revenue | OI | OI % | Interest | Pretax | Tax | NCI | NI common | SBC | D&A | Capex | WC | Other | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 747,156 | 29,464 | 3.98% | 2,576 | 26,889 | 6,319 | 296 | 20,274 | 3,701 | 15,913 | 30,345 | 1,480 | 0 | 5,859 | 10,220 |
| 2 | 758,972 | 28,892 | 3.84% | 2,871 | 26,021 | 6,115 | 301 | 19,605 | 3,760 | 16,318 | 30,831 | 1,504 | 0 | 5,897 | 9,485 |
| 3 | 769,916 | 28,258 | 3.70% | 3,174 | 25,084 | 5,895 | 305 | 18,884 | 3,662 | 16,709 | 30,900 | 1,526 | 0 | 5,787 | 8,953 |
| 4 | 780,477 | 27,526 | 3.56% | 3,478 | 24,048 | 5,651 | 309 | 18,088 | 3,636 | 17,095 | 30,941 | 1,547 | 0 | 5,667 | 8,362 |
| 5 | 790,696 | 26,603 | 3.39% | 3,781 | 22,822 | 5,363 | 314 | 17,145 | 3,527 | 17,400 | 30,960 | 1,568 | 0 | 5,569 | 7,587 |
| 6 | 800,360 | 26,104 | 3.29% | 4,086 | 22,018 | 5,174 | 317 | 16,526 | 3,412 | 17,696 | 30,948 | 1,587 | 0 | 5,463 | 7,150 |
| 7 | 808,615 | 25,537 | 3.18% | 4,391 | 21,146 | 4,969 | 321 | 15,856 | 3,368 | 17,880 | 30,869 | 1,604 | 0 | 5,373 | 6,636 |
| 8 | 816,878 | 24,956 | 3.08% | 4,698 | 20,258 | 4,761 | 324 | 15,174 | 3,241 | 17,985 | 30,786 | 1,620 | 0 | 5,309 | 6,062 |
| 9 | 824,626 | 24,565 | 3.00% | 4,986 | 19,579 | 4,601 | 327 | 14,651 | 3,108 | 18,078 | 30,675 | 1,636 | 0 | 5,240 | 5,658 |
| 10 | 832,421 | 24,300 | 2.94% | 5,241 | 19,059 | 4,479 | 330 | 14,250 | 2,890 | 18,168 | 30,555 | 1,652 | 0 | 5,169 | 5,380 |

P1 bridge:

`20,274 + 15,913 − 30,345 − 1,480 − 0 + 5,859 = 10,220 D` using unrounded amounts.

| P | Op. cash | NWC | Net PP&E | Other NOA | Invested capital | Debt | Common operating capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8,000 | (16,484) | 163,092 | 16,785 | 171,394 | 63,102 | 108,292 |
| 2 | 8,000 | (14,980) | 177,606 | 16,785 | 187,411 | 68,999 | 118,412 |
| 3 | 8,000 | (13,454) | 191,797 | 16,785 | 203,128 | 74,785 | 128,343 |
| 4 | 8,000 | (11,907) | 205,643 | 16,785 | 218,521 | 80,452 | 138,069 |
| 5 | 8,000 | (10,339) | 219,203 | 16,785 | 233,648 | 86,022 | 147,627 |
| 6 | 8,000 | (8,752) | 232,455 | 16,785 | 248,487 | 91,485 | 157,003 |
| 7 | 8,000 | (7,149) | 245,444 | 16,785 | 263,080 | 96,857 | 166,223 |
| 8 | 8,000 | (5,528) | 258,244 | 16,785 | 277,501 | 102,167 | 175,334 |
| 9 | 8,000 | (3,892) | 270,841 | 16,785 | 291,734 | 107,407 | 184,327 |
| 10 | 8,000 | (2,241) | 283,229 | 16,785 | 305,773 | 112,576 | 193,197 |

### O4 partition tests

| P | Funding | Platform gap, bps | Platform after infrastructure | OI leverage | Pre-borrow OCF % | Automation net saving | OI margin | O4 pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | (140) | (0.20)% | 0 | 0.59% | (0.30)% | 3.98% | 0 |
| 2 | 0 | (150) | (0.22)% | 0 | 0.48% | (0.30)% | 3.84% | 0 |
| 3 | 0 | (160) | (0.24)% | 0 | 0.42% | (0.30)% | 3.70% | 0 |
| 4 | 0 | (170) | (0.26)% | 0 | 0.35% | (0.30)% | 3.56% | 0 |
| 5 | 0 | (180) | (0.28)% | 0 | 0.26% | (0.30)% | 3.39% | 0 |
| 6 | 0 | (190) | (0.30)% | 0 | 0.21% | (0.30)% | 3.29% | **1** |
| 7 | 0 | (200) | (0.32)% | 0 | 0.16% | (0.30)% | 3.18% | **1** |
| 8 | 0 | (210) | (0.34)% | 0 | 0.09% | (0.30)% | 3.08% | **1** |
| 9 | 0 | (220) | (0.36)% | 0 | 0.05% | (0.30)% | 3.00% | **1** |
| 10 | 0 | (230) | (0.38)% | 0 | 0.03% | (0.30)% | 2.94% | **1** |

P5 and P6 provide the first two consecutive endpoints with operating margin below 3.5% and pre-borrow owner cash below 0.7%; O4 confirms at P6.

### O4 terminal and value

- Terminal sales 834,072; margin 2.94%; OI 24,543; NI 14,239.
- D&A 18,350; capex 30,861; WC 1,668; net investment 14,179; net borrowing 5,220; owner cash 5,281.
- Terminal reinvestment rate 76.27%; implied and balance-sheet RONIC only 1.31%, far below `r`.
- PV explicit 50,372; P10 terminal value 63,697; PV terminal 26,201; equity value 76,573.
- **Value: $9.62 per share.**
- Rate sensitivity: $10.69 at `r − 100 bp`; $8.78 at `r + 100 bp`.
- Zero net borrowing: **$3.83**.
- P5 pre-fade ratios held: **$11.01**.

# O5 — Funding failure

O5 is valued on the restructuring mechanism, not on a stable operating-statement forecast. The representative path assumes operating, legal or cyber deterioration consumes liquidity, capital-market access becomes insufficient, and a qualifying restructuring occurs at P3. Negative owner receipts are contributions funded at `r`; shares remain constant.

| Period | End date | Owner receipt/(contribution) | Debt before restructuring | Funding-event flag | Common recovery |
|---:|---|---:|---:|---:|---:|
| P1 | 2027-11-09 | (5,000) | 62,000 | 0 | — |
| P2 | 2028-11-09 | (10,000) | 68,000 | 0 | — |
| P3 | 2029-11-09 | (15,000) | 70,000 | **1** | 0 |
| P4–P10 | 2030–2036 | 0 | 0 | 1 | 0 |

The funding test overrides every operating test from P3. No terminal value is assigned.

- PV of owner contributions: negative $24,438 million.
- Unfloored per-share value: **negative $3.07**.
- Limited-liability floor: **$0.00**.
- Zero-net-borrowing reported value: **$0.00**.

## Limitations

- Walmart does not disclose fully loaded e-commerce versus store transaction profitability, platform infrastructure profit, or project-level automation returns. The partition metrics are therefore explicit judgment proxies, not sourced historical measures.
- The company does not separate maintenance and growth capex. Terminal RONIC is consequently sensitive to the capex/D&A fade.
- The Vibe acquisition price and recurring acquisition requirement are undisclosed. Other reinvestment is zero; necessary acquisitions would reduce values.
- The operating balance sheet starts from July 31 because no November balance sheet exists. The October notes establish funding access but cannot be treated as an equal net-debt increase.
- Working capital is seasonal, and the November forecast dates do not align with fiscal quarter ends.
- Excess assets remain zero because ownership attribution, tax basis and strategic-use discounts for the $4.867 billion investment portfolio are unavailable.
- The probability-weighted $35.14 is a scenario value, not a statistical expectation, market-price comparison or reverse DCF.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | 35.0% | **$46.12** |
| O2 | Automation payoff | 24.0% | **$37.77** |
| O3 | Retail resilience | 31.0% | **$29.09** |
| O4 | Price-cost squeeze | 9.5% | **$9.62** |
| O5 | Funding failure | 0.5% | **$0.00** |
| **Total** | **Probability-weighted scenario value** | **100.0%** | **$35.14** |