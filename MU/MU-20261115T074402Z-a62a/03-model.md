Constants — `r = 0.0515 + 0.0441 = 0.0956` (Treasury nominal 10-year par yield 5.15%, observed November 13, 2026, [Daily Treasury Par Yield Curve Rates, 11/13/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); Damodaran implied U.S. ERP 4.41%, November 1, 2026, trailing 12 months with adjusted payout, [Equity Risk Premiums data box](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 15, 2026; diluted shares 1,147.423212 million; research excess assets $43,527 million plus a derived $25,992.8 million post-balance-sheet stub = $69,519.8 million at the valuation date; `L = $5,179m debt / $85,338m invested capital = 0.06068808737022194`; schedules are USD millions except per-share values.

# Micron Technology, Inc. — forward DCF

All forecast amounts and values below are derived by the full-precision decimal calculations in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/MU/MU-20261115T074402Z-a62a/workings/03-model-dcf.ps1). Displayed schedules are rounded to the nearest million, so displayed rows may not add exactly. The script’s known-answer test returned `(100 + 20 − 5) / 5 = 23`.

No new evidence contradicted the four weigh-stage mechanisms or their probabilities. The model therefore retains every ID and probability unchanged. No market price, analyst valuation, consensus estimate or reverse DCF entered the assumptions.

## Timing and valuation-date cash

Period 1 covers November 16, 2026 through November 15, 2027; subsequent periods end on each anniversary through November 15, 2036. Period-end cash-flow timing is used.

Micron’s latest balance sheet is September 3, 2026, 73 days before the valuation date. I rolled excess assets forward as follows:

| Post-balance-sheet bridge | Amount | Classification |
|---|---:|---|
| Guided Q1 EPS × diluted shares: $37.84 × 1,147.423212m | 43,418.5 | Derived Q1 net income |
| Add D&A | 2,800.0 | Judgment based on the $2,641m Q4 result |
| Less net capex | (11,500.0) | Sourced Q1 guidance |
| Less working-capital investment | (2,500.0) | Judgment |
| Less other reinvestment | (300.0) | Judgment |
| Add net borrowing: `L × $11,500m net investment` | 697.9 | Derived |
| Estimated full-quarter owner cash | 32,616.4 | Derived |
| 73/91 elapsed before valuation date | 26,164.8 | Derived |
| Dividend paid October 29 | (172.0) | Derived from $0.15 × approximately 1,147m shares |
| **Post-balance-sheet stub** | **25,992.8** | Derived |
| Research excess assets at September 3 | 43,527.0 | Prior-stage derived amount |
| **Modeled valuation-date excess assets** | **69,519.8** | Derived |

This stub is materially uncertain because no November 15 balance sheet exists. Cash from additional refundable customer deposits is excluded rather than treated as excess. The $12,747 million of deposits already received and an equal reserved-cash amount are paired outside invested capital; nearly all are scheduled for repayment in 2029–2031. Micron does not disclose enough timing information to estimate additional deposits, so none is forecast. [Micron FY2026 Form 10-K, Liquidity pp. 59–61 and Notes 16 and 20, pp. 88 and 92–93](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

## Assumption register

| Assumption | Definition and period | Value/outcomes | Evidence, classification and uncertainty |
|---|---|---|---|
| Equity hurdle | Common discount rate, all periods and outcomes | 9.56% | Sourced facts: Treasury 5.15% plus Damodaran ERP 4.41%; no intermediate rounding and no other term |
| Terminal growth | Nominal perpetual growth after P10 | 3.0%, all outcomes | Judgment. Below the approximately 4% combination of the September 2026 FOMC’s 2.0% longer-run real GDP and 2.0% inflation medians; [Federal Reserve SEP, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) |
| Shares | Fixed diluted denominator | 1,147.423212m | Research-derived: October 2 cover shares plus supported incremental dilution; no buybacks or issuance |
| Opening operating capital | PP&E + operating NWC + nonmarketable investments + goodwill | `63,310 + 19,578 + 1,300 + 1,150 = 85,338` | Derived from FY2026 balance sheet and Notes 4–8, pp. 68 and 75–77 |
| Operating NWC | Receivables + inventory − AP/accruals − other current liabilities | Opening $19,578m; generally 7%–10% of revenue thereafter | Derived. Opening level is approximately 9.03% of Q4 annualized revenue. Forecast ratios are judgments reflecting both the filing history and outcome mechanics |
| Debt share | Debt divided by opening invested capital | 6.068808737%, all outcomes | Derived. No primary evidence supports outcome-specific lender leverage, so policy-required common `L` is retained |
| Net borrowing | `L × (capex − D&A + ΔNWC + other reinvestment)` | Every period and terminal year | Derived. Zero-borrowing sensitivity shown separately |
| Debt interest | Interest on opening debt in each period | 4.50%, 4.75%, 5.00%, 5.25%, 5.50%, then 5.65% | Judgment blending existing effective note rates of 2.77%–6.14% with sustainable refinancing. The revolver bears adjusted SOFR plus 0.875%–1.50%, has $2bn availability and a 3.25× net-leverage covenant; [FY2026 10-K, Note 9, pp. 77–79](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm) |
| Segment revenue | CMBU, CDBU, MCBU and AEBU | Outcome-specific schedules below | Judgments anchored to Q4 segment revenue, signed volume commitments, the $134bn RPO, and fab/product-ramp dates |
| Gross and operating margins | Consolidated margins after segment revenue build | Outcome-specific schedules below | Judgments bounded by the FY2022–FY2026 cycle: gross margin ranged from negative 9.11% to 80.72%; operating margin from negative 36.97% to 74.59% |
| Net capex | PP&E expenditure net of government incentives | Outcome-specific; P1 $49,996m–$65,106m | Management guided to $11.5bn in Q1, about $25bn in H1 and a higher amount in H2. Government capital incentives remain netted, consistent with guidance and historical accounting |
| D&A | Expense included in net income and added back once | Outcome-specific; P1 $12,032m–$13,081m | Q4 derived fact: FY2026 $9,503m less nine-month $6,862m = $2,641m, or $10,564m annualized. Forecast increase reflects assets entering service |
| Other reinvestment | Primarily technology ecosystem and nonmarketable equity investment | 0.25%–0.40% of revenue | Judgment anchored to FY2026’s $1,050m purchases and $1,300m carrying balance |
| SBC | Included in operating expenses and never added back | 0.8%–1.3% of revenue | Judgment from filed five-year ratios of 0.96%–3.58%. Shares nevertheless remain fixed at the research diluted count |
| Tax | Cash tax on positive income after modeled NOL use | 15% initially, fading to 18% | Judgment anchored to FY2026’s 14.8%, Pillar Two and Singapore incentives through 2034. Loss outcomes accumulate and use NOLs before paying tax |
| Contract funding | Customer deposits tied to capacity | Existing deposit cash reserved; no new deposit funding forecast | Filing fact plus judgment. Amount and timing of future deposits are not disclosed; owners therefore fund residual investment before policy net borrowing |
| Terminal fade | P10 growth close to 3%; P11 steady-state ratios | All outcomes | Growth reaches about 2.5%–4.0% by P10. P5-ratio sensitivity shows the effect of stopping the fade at the last contracted/transition year |

Historical margin, capex, D&A, working-capital and SBC inputs are derived from [Micron FY2023 Form 10-K, financial statements pp. 57–61](https://www.sec.gov/Archives/edgar/data/723125/000072312523000054/mu-20230831.htm), [FY2024 Form 10-K, pp. 59–63](https://www.sec.gov/Archives/edgar/data/723125/000072312524000027/mu-20240829.htm), and [FY2026 Form 10-K, MD&A pp. 54–61 and statements pp. 67–70](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

## Period 1 construction

| Outcome | Rest of FQ1-27, 18/91 of guidance | FQ2–FQ4 assumptions | First 74/91 of FQ1-28 | P1 revenue |
|---|---:|---:|---:|---:|
| O1 Contracted scarcity | 12,165 | 66,000 + 72,000 + 78,000 | 69,121 | **297,286** |
| O2 Orderly normalization | 12,165 | 64,000 + 67,000 + 68,000 | 60,989 | **272,154** |
| O3 Contract unwind | 12,165 | 61,000 + 55,000 + 48,000 | 48,791 | **224,956** |
| O4 Micron displacement | 12,165 | 58,000 + 50,000 + 45,000 | 42,286 | **207,451** |

### Period 1 comparison required by policy

| Line | Outcome | Company guidance | Latest quarter annualized, excluding identified one-off | Period-1 management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | O1 297,286; O2 272,154; O3 224,956; O4 207,451 | FQ1 midpoint 61,500; 246,000 annualized | 216,916 | No annual dollar target. Signed enforceable volumes and $134bn RPO support demand but do not allocate P1 revenue |
| Gross margin | O1 84.0%; O2 82.0%; O3 72.0%; O4 70.0% | FQ1 85.95% | 86.8% | Price bands exist in most strategic agreements; no contracted margin |
| Operating margin | O1 79.5%; O2 77.5%; O3 67.0%; O4 64.5% | FQ1 implied by guidance, but no explicit margin | 81.6%, adding back the $500m patent charge only | No operating-margin target |
| Net capex | O1 65,106; O2 62,051; O3 55,114; O4 49,996 | 11,500 in Q1; approximately 25,000 in H1; H2 higher | 43,096 annualized | Signed purchase obligations and installed projects, but no separate P1 contract |
| D&A | O1 13,081; O2 13,063; O3 12,148; O4 12,032 | Not guided | 10,564 annualized | No target |
| Tax rate | 15.0% in every outcome | Not separately guided | 14.88% | Pillar Two and incentive terms, not a P1 target |

Sources: [Micron Q4 FY2026 release, Outlook table and quarterly statements](https://www.sec.gov/Archives/edgar/data/723125/000072312526000018/a2026q4ex991-pressrelease.htm); [FY2026 10-K, pp. 59–61](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm); [Q3 FY2026 Form 10-Q, cash flow and segment D&A note](https://www.sec.gov/Archives/edgar/data/723125/000072312526000015/mu-20260528.htm).

Required deviations are justified as follows:

- O1 and O2 revenue is 20.8% and 10.6% above annualized Q1 guidance and 37.1% and 25.5% above the Q4 run rate. P1 extends more than eleven months beyond guided Q1 and assumes continued server/HBM expansion before mid-2027 Tongluo and Idaho output and early-2027 Singapore packaging begin contributing. O1 further assumes contracts renew without material price relief; O2 assumes capacity progressively normalizes pricing.
- O4 revenue is 15.7% below annualized Q1 guidance because its defining mechanism is Micron-specific qualification, legal or geographic displacement after the guided quarter.
- O3 and O4 gross margins are 14.8 and 16.8 percentage points below Q4. Those are the modeled consequences of contract/price failure and displacement, respectively, not extrapolations of Q1 guidance.
- P1 capex is 16.0%–51.1% above the Q4 annualized run rate. Micron explicitly guided to roughly $25bn in H1 and more in H2, while Idaho and Tongluo output begins in mid-2027, Singapore packaging expands in early 2027, and Idaho 2, Hiroshima and Singapore NAND are scheduled for 2028. [FY2026 10-K, Properties and Liquidity, pp. 49–50 and 59–60](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).
- D&A is 13.9%–23.8% above the Q4 run rate because the September balance sheet included $6.12bn of equipment not yet placed in service and the above capacity starts occur during P1. This is a judgment; Micron did not guide D&A.

# O1 — Contracted scarcity

Demand stays above supply through 2030; CMBU and CDBU expand fastest, contract enforcement and renewals preserve scarcity economics, and capacity ramps without eliminating the shortage. Owner-cash margin declines from 48.4% in P1 to 34.1% in P10.

### Segment and income schedule

| P | End date | CMBU | CDBU | MCBU | AEBU | Revenue | GM | Operating income | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 92,462 | 102,223 | 67,125 | 35,475 | 297,286 | 84.0% | 236,342 | 233 | 35,416 | 200,693 |
| 2 | 2028-11-15 | 109,105 | 119,601 | 73,838 | 39,023 | 341,567 | 80.0% | 256,175 | 420 | 38,363 | 217,392 |
| 3 | 2029-11-15 | 126,562 | 137,541 | 80,483 | 42,535 | 387,121 | 76.0% | 274,082 | 609 | 41,021 | 232,452 |
| 4 | 2030-11-15 | 144,281 | 155,422 | 86,922 | 45,937 | 432,562 | 72.0% | 287,654 | 805 | 43,027 | 243,821 |
| 5 | 2031-11-15 | 161,594 | 170,964 | 93,006 | 49,153 | 474,718 | 68.0% | 295,275 | 1,014 | 47,082 | 247,179 |
| 6 | 2032-11-15 | 177,754 | 184,641 | 98,587 | 52,102 | 513,084 | 64.0% | 297,589 | 1,207 | 47,421 | 248,961 |
| 7 | 2033-11-15 | 191,974 | 197,566 | 103,516 | 54,707 | 547,764 | 61.0% | 300,174 | 1,361 | 50,798 | 248,015 |
| 8 | 2034-11-15 | 203,493 | 208,432 | 108,174 | 57,169 | 577,268 | 59.0% | 303,643 | 1,513 | 51,362 | 250,768 |
| 9 | 2035-11-15 | 212,650 | 217,812 | 112,501 | 59,456 | 602,419 | 57.0% | 304,221 | 1,660 | 54,461 | 248,100 |
| 10 | 2036-11-15 | 221,156 | 226,524 | 116,439 | 61,537 | 625,656 | 56.0% | 309,700 | 1,804 | 55,421 | 252,474 |

### Owner-cash bridge and operating balance sheet

`Owner cash = net income + D&A − net capex − ΔNWC − other reinvestment + net borrowing.`

| P | Net income | D&A | Net capex | ΔNWC | Other reinvestment | Net borrowing | Owner cash | PP&E | NWC | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 200,693 | 13,081 | 65,106 | 7,178 | 1,189 | 3,665 | 143,966 | 115,335 | 26,756 | 145,730 | 8,844 |
| 2 | 217,392 | 18,786 | 68,313 | 3,985 | 1,366 | 3,330 | 165,844 | 164,862 | 30,741 | 200,609 | 12,175 |
| 3 | 232,452 | 23,227 | 69,682 | 4,100 | 1,548 | 3,162 | 183,511 | 211,317 | 34,841 | 252,712 | 15,337 |
| 4 | 243,821 | 28,117 | 73,536 | 4,090 | 1,514 | 3,096 | 195,895 | 256,736 | 38,931 | 303,734 | 18,433 |
| 5 | 247,179 | 33,230 | 75,955 | 3,794 | 1,662 | 2,924 | 201,923 | 299,460 | 42,725 | 351,914 | 21,357 |
| 6 | 248,961 | 36,942 | 76,963 | 3,453 | 1,539 | 2,732 | 206,680 | 339,481 | 46,178 | 396,927 | 24,089 |
| 7 | 248,015 | 39,987 | 79,426 | 3,121 | 1,643 | 2,683 | 206,494 | 378,920 | 49,299 | 441,131 | 26,771 |
| 8 | 250,768 | 42,141 | 80,818 | 2,655 | 1,732 | 2,613 | 210,318 | 417,597 | 51,954 | 484,195 | 29,385 |
| 9 | 248,100 | 43,374 | 81,327 | 2,264 | 1,807 | 2,550 | 208,627 | 455,549 | 54,218 | 526,218 | 31,935 |
| 10 | 252,474 | 43,796 | 81,335 | 2,091 | 1,877 | 2,519 | 213,485 | 493,089 | 56,309 | 567,726 | 34,454 |

### Terminal and value

| Terminal line | Amount |
|---|---:|
| Revenue | 644,425 |
| Gross / operating margin | 56.0% / 49.5% |
| Net income | 259,976 |
| D&A / net capex | 45,110 / 83,775 |
| NWC / ΔNWC | 57,998 / 1,689 |
| Other reinvestment | 1,933 |
| Net investment / net borrowing | 42,288 / 2,566 |
| Terminal owner cash | 220,254 |
| Reinvestment rate | 16.17% |
| `g / reinvestment rate` implied RONIC | 18.56% |
| Terminal invested capital / balance-sheet ROIC | 610,014 / 44.42% |

| Valuation component | Amount |
|---|---:|
| PV of P1–P10 owner cash | 1,180,186 |
| PV of terminal value | 1,347,412 |
| Valuation-date excess assets | 69,520 |
| Equity value | 2,597,117 |
| **Per share** | **$2,263.43** |
| Per share, net borrowing set to zero | $2,243.50 |
| Per share, P5 ratios held in terminal | $2,522.80 |

O1’s 18.56% incremental terminal return exceeds `r`. The named barriers supporting it are installed manufacturing scale/efficient-scale entry deterrence and the structural patent/trade-secret portfolio, with continuing process/yield learning assumed to hold in this outcome. The strategic customer-agreement moat is not used past its end condition: margins fade materially after P5, when most deposit repayments and current contract fulfilment occur.

# O2 — Orderly normalization

Capacity catches demand without contract failure. CMBU/CDBU growth slows, gross margin falls to 40%, and terminal owner cash settles near the weigh-stage 17% representative economics: 18.9% in P10.

### Segment and income schedule

| P | End date | CMBU | CDBU | MCBU | AEBU | Revenue | GM | Operating income | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 84,598 | 93,529 | 61,845 | 32,181 | 272,154 | 82.0% | 210,919 | 233 | 31,603 | 179,083 |
| 2 | 2028-11-15 | 93,058 | 101,947 | 64,318 | 33,791 | 293,114 | 68.0% | 181,731 | 405 | 27,199 | 154,127 |
| 3 | 2029-11-15 | 100,503 | 109,083 | 66,569 | 35,311 | 311,467 | 56.0% | 152,619 | 577 | 22,806 | 129,235 |
| 4 | 2030-11-15 | 106,533 | 115,083 | 68,567 | 36,724 | 326,906 | 50.0% | 137,954 | 745 | 20,581 | 116,628 |
| 5 | 2031-11-15 | 111,860 | 120,262 | 70,624 | 38,009 | 340,754 | 46.0% | 128,805 | 908 | 20,463 | 107,433 |
| 6 | 2032-11-15 | 116,893 | 125,072 | 72,742 | 39,149 | 353,857 | 43.0% | 122,081 | 1,047 | 19,365 | 101,668 |
| 7 | 2033-11-15 | 121,569 | 129,450 | 74,925 | 40,324 | 366,267 | 41.0% | 117,938 | 1,146 | 19,855 | 96,937 |
| 8 | 2034-11-15 | 125,824 | 133,333 | 77,172 | 41,533 | 377,863 | 40.0% | 117,137 | 1,244 | 19,702 | 96,191 |
| 9 | 2035-11-15 | 129,599 | 137,333 | 79,487 | 42,779 | 389,199 | 40.0% | 120,652 | 1,330 | 21,478 | 97,844 |
| 10 | 2036-11-15 | 133,487 | 141,453 | 81,872 | 44,063 | 400,875 | 40.0% | 124,271 | 1,418 | 22,114 | 100,740 |

### Owner-cash bridge and operating balance sheet

| P | Net income | D&A | Net capex | ΔNWC | Other reinvestment | Net borrowing | Owner cash | PP&E | NWC | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 179,083 | 13,063 | 62,051 | 4,916 | 1,089 | 3,337 | 127,428 | 112,298 | 24,494 | 140,330 | 8,516 |
| 2 | 154,127 | 17,587 | 64,485 | 1,886 | 1,172 | 3,032 | 107,202 | 159,196 | 26,380 | 190,287 | 11,548 |
| 3 | 129,235 | 23,360 | 63,851 | 1,652 | 1,246 | 2,633 | 88,480 | 199,687 | 28,032 | 233,676 | 14,181 |
| 4 | 116,628 | 27,787 | 62,112 | 3,024 | 1,144 | 2,336 | 80,471 | 234,012 | 31,056 | 272,169 | 16,517 |
| 5 | 107,433 | 30,668 | 61,336 | 1,316 | 1,193 | 2,013 | 76,270 | 264,680 | 32,372 | 305,345 | 18,531 |
| 6 | 101,668 | 33,616 | 60,156 | 1,245 | 1,062 | 1,751 | 74,573 | 291,219 | 33,616 | 334,191 | 20,281 |
| 7 | 96,937 | 35,894 | 60,434 | 3,010 | 1,099 | 1,739 | 70,027 | 315,759 | 36,627 | 362,840 | 22,020 |
| 8 | 96,191 | 37,786 | 60,458 | 1,160 | 1,134 | 1,515 | 72,742 | 338,431 | 37,786 | 387,805 | 23,535 |
| 9 | 97,844 | 38,920 | 62,272 | 1,134 | 1,168 | 1,557 | 73,748 | 361,783 | 38,920 | 413,458 | 25,092 |
| 10 | 100,740 | 40,087 | 64,140 | 1,168 | 1,203 | 1,604 | 75,921 | 385,835 | 40,087 | 439,880 | 26,695 |

### Terminal and value

| Terminal line | Amount |
|---|---:|
| Revenue | 412,901 |
| Gross / operating margin | 40.0% / 31.0% |
| Net income | 103,723 |
| D&A / net capex | 41,290 / 66,064 |
| NWC / ΔNWC | 41,290 / 1,203 |
| Other reinvestment | 1,239 |
| Net investment / net borrowing | 27,215 / 1,652 |
| Terminal owner cash | 78,159 |
| Reinvestment rate | 25.93% |
| Implied RONIC | 11.57% |
| Terminal invested capital / balance-sheet ROIC | 467,096 / 23.14% |

| Valuation component | Amount |
|---|---:|
| PV of P1–P10 owner cash | 555,077 |
| PV of terminal value | 478,139 |
| Excess assets | 69,520 |
| Equity value | 1,102,736 |
| **Per share** | **$961.05** |
| Per share, net borrowing set to zero | $947.40 |
| Per share, P5 ratios held in terminal | $1,031.07 |

The 11.57% terminal incremental return is only 2.01 percentage points over `r`. It is assigned to the whole-company installed-scale barrier and continuing process/yield learning; contracts have expired from the terminal economics. Comparative cost-per-bit evidence remains unavailable, making this modest excess-return assumption a material uncertainty.

# O3 — Contract unwind

Strategic customers breach, renegotiate or sharply reduce demand as inventories and supply catch up. Revenue and pricing contract after the guided quarter, producing three years of negative owner cash before utilization and pricing recover. Owner-cash margin troughs at negative 24.2% in P3.

### Segment and income schedule

| P | End date | CMBU | CDBU | MCBU | AEBU | Revenue | GM | Operating income | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 76,396 | 80,852 | 44,174 | 23,534 | 224,956 | 72.0% | 150,721 | 233 | 22,573 | 127,914 |
| 2 | 2028-11-15 | 62,645 | 64,682 | 37,548 | 20,710 | 185,584 | 15.0% | 9,279 | 374 | 1,336 | 7,569 |
| 3 | 2029-11-15 | 55,128 | 54,979 | 34,544 | 19,674 | 164,325 | (5.0%) | (31,222) | 475 | — | (31,697) |
| 4 | 2030-11-15 | 59,538 | 60,477 | 36,271 | 20,461 | 176,748 | 10.0% | (5,302) | 526 | — | (5,829) |
| 5 | 2031-11-15 | 64,301 | 65,316 | 38,085 | 21,484 | 189,185 | 25.0% | 24,594 | 556 | — | 24,038 |
| 6 | 2032-11-15 | 68,802 | 69,888 | 39,799 | 22,451 | 200,939 | 34.0% | 45,211 | 570 | 4,985 | 39,657 |
| 7 | 2033-11-15 | 72,930 | 74,081 | 41,391 | 23,349 | 211,750 | 38.0% | 57,173 | 583 | 9,620 | 46,970 |
| 8 | 2034-11-15 | 76,576 | 77,785 | 42,839 | 24,166 | 221,367 | 40.0% | 65,303 | 599 | 11,000 | 53,704 |
| 9 | 2035-11-15 | 79,640 | 80,896 | 44,124 | 24,891 | 229,551 | 42.0% | 73,456 | 628 | 13,109 | 59,720 |
| 10 | 2036-11-15 | 82,029 | 83,323 | 45,448 | 25,638 | 236,438 | 42.0% | 75,660 | 668 | 13,499 | 61,493 |

### Owner-cash bridge and operating balance sheet

| P | Net income | D&A | Net capex | ΔNWC | Other reinvestment | Net borrowing | Owner cash | PP&E | NWC | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 127,914 | 12,148 | 55,114 | 668 | 900 | 2,703 | 86,083 | 106,277 | 20,246 | 129,872 | 7,882 |
| 2 | 7,569 | 14,847 | 46,396 | (5,399) | 650 | 1,626 | (17,604) | 137,826 | 14,847 | 156,672 | 9,508 |
| 3 | (31,697) | 21,362 | 32,865 | (3,344) | 411 | 520 | (39,747) | 149,329 | 11,503 | 165,242 | 10,028 |
| 4 | (5,829) | 28,280 | 26,512 | 2,637 | 442 | 80 | (7,061) | 147,561 | 14,140 | 166,553 | 10,108 |
| 5 | 24,038 | 28,378 | 24,594 | 2,887 | 568 | (20) | 24,347 | 143,777 | 17,027 | 166,224 | 10,088 |
| 6 | 39,657 | 28,131 | 28,131 | 3,067 | 603 | 223 | 36,209 | 143,777 | 20,094 | 169,894 | 10,311 |
| 7 | 46,970 | 27,528 | 30,704 | 1,081 | 635 | 297 | 42,374 | 146,954 | 21,175 | 174,786 | 10,607 |
| 8 | 53,704 | 26,564 | 33,205 | 962 | 664 | 502 | 45,939 | 153,595 | 22,137 | 183,053 | 11,109 |
| 9 | 59,720 | 25,251 | 35,580 | 818 | 689 | 718 | 48,601 | 163,925 | 22,955 | 194,890 | 11,828 |
| 10 | 61,493 | 23,644 | 37,830 | 689 | 709 | 946 | 46,855 | 178,111 | 23,644 | 210,474 | 12,773 |

Negative owner cash is funded by owners at `r` with no share-count change. It is therefore included as a negative discounted receipt rather than assumed away through acquisitions, emergency debt or equity issuance.

### Terminal and value

| Terminal line | Amount |
|---|---:|
| Revenue | 243,531 |
| Gross / operating margin | 42.0% / 32.0% |
| Net income | 63,311 |
| D&A / net capex | 24,353 / 38,965 |
| NWC / ΔNWC | 24,353 / 709 |
| Other reinvestment | 731 |
| Net investment / net borrowing | 16,052 / 974 |
| Terminal owner cash | 48,233 |
| Reinvestment rate | 25.12% |
| Implied RONIC | 11.94% |
| Terminal invested capital / balance-sheet ROIC | 226,526 / 29.25% |

| Valuation component | Amount |
|---|---:|
| PV of P1–P10 owner cash | 149,806 |
| PV of terminal value | 295,068 |
| Excess assets | 69,520 |
| Equity value | 514,394 |
| **Per share** | **$448.30** |
| Per share, net borrowing set to zero | $441.22 |
| Per share, P5 ratios held in terminal | $355.78 |

The contract moat is explicitly lost. The 11.94% incremental return after recovery assumes Micron retains installed manufacturing scale and process/yield learning; O3 is a contract-cycle failure, not the company-specific displacement assigned to O4. If process parity eliminates that residual return, the terminal economics should fade toward `r`.

# O4 — Micron displacement

A Micron-specific qualification, technology, legal, geographic or fab-execution failure causes persistent share loss, particularly in CDBU. Revenue contracts after the guided quarter; owner cash is negative from P2 through P5 and troughs at negative 19.5%.

### Segment and income schedule

| P | End date | CMBU | CDBU | MCBU | AEBU | Revenue | GM | Operating income | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 71,544 | 66,872 | 45,048 | 23,986 | 207,451 | 70.0% | 133,806 | 233 | 20,036 | 113,537 |
| 2 | 2028-11-15 | 62,958 | 53,498 | 40,543 | 22,787 | 179,787 | 10.0% | — | 355 | — | (355) |
| 3 | 2029-11-15 | 57,922 | 47,078 | 38,516 | 22,331 | 165,847 | — | (21,560) | 428 | — | (21,988) |
| 4 | 2030-11-15 | 59,080 | 47,549 | 39,286 | 23,001 | 168,917 | 8.0% | (8,446) | 485 | — | (8,931) |
| 5 | 2031-11-15 | 60,557 | 48,500 | 40,269 | 23,691 | 173,017 | 12.0% | (865) | 538 | — | (1,403) |
| 6 | 2032-11-15 | 62,374 | 49,712 | 41,477 | 24,402 | 177,965 | 18.0% | 10,678 | 579 | — | 10,099 |
| 7 | 2033-11-15 | 64,245 | 50,955 | 42,721 | 25,134 | 183,055 | 23.0% | 21,051 | 604 | — | 20,447 |
| 8 | 2034-11-15 | 66,172 | 52,229 | 44,003 | 25,888 | 188,292 | 27.0% | 30,127 | 636 | 4,651 | 24,840 |
| 9 | 2035-11-15 | 67,827 | 53,535 | 45,103 | 26,535 | 193,000 | 30.0% | 37,635 | 674 | 6,653 | 30,308 |
| 10 | 2036-11-15 | 69,522 | 54,873 | 46,230 | 27,199 | 197,825 | 32.0% | 43,521 | 724 | 7,704 | 35,094 |

### Owner-cash bridge and operating balance sheet

| P | Net income | D&A | Net capex | ΔNWC | Other reinvestment | Net borrowing | Owner cash | PP&E | NWC | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 113,537 | 12,032 | 49,996 | (907) | 830 | 2,299 | 77,950 | 101,273 | 18,671 | 123,224 | 7,478 |
| 2 | (355) | 14,383 | 35,957 | (4,288) | 629 | 1,087 | (17,184) | 122,848 | 14,383 | 141,140 | 8,566 |
| 3 | (21,988) | 18,243 | 29,853 | (1,115) | 498 | 667 | (32,313) | 134,457 | 13,268 | 152,132 | 9,233 |
| 4 | (8,931) | 20,270 | 27,027 | 1,935 | 422 | 553 | (17,491) | 141,214 | 15,203 | 161,245 | 9,786 |
| 5 | (1,403) | 20,762 | 25,953 | 2,099 | 433 | 469 | (8,657) | 146,404 | 17,302 | 168,967 | 10,254 |
| 6 | 10,099 | 20,466 | 26,695 | 495 | 445 | 435 | 3,365 | 152,633 | 17,797 | 176,136 | 10,689 |
| 7 | 20,447 | 20,136 | 28,374 | 509 | 458 | 559 | 11,802 | 160,871 | 18,306 | 185,340 | 11,248 |
| 8 | 24,840 | 19,771 | 30,127 | 524 | 471 | 689 | 14,178 | 171,227 | 18,829 | 196,691 | 11,937 |
| 9 | 30,308 | 19,300 | 32,810 | 471 | 482 | 878 | 16,722 | 184,737 | 19,300 | 211,154 | 12,815 |
| 10 | 35,094 | 18,793 | 35,608 | 482 | 495 | 1,080 | 18,381 | 201,552 | 19,782 | 228,946 | 13,894 |

### Terminal and value

| Terminal line | Amount |
|---|---:|
| Revenue | 203,759 |
| Gross / operating margin | 32.0% / 22.0% |
| Net income | 36,114 |
| D&A / net capex | 19,357 / 36,677 |
| NWC / ΔNWC | 20,376 / 593 |
| Other reinvestment | 509 |
| Net investment / net borrowing | 18,422 / 1,118 |
| Terminal owner cash | 18,810 |
| Reinvestment rate | 50.12% |
| Implied RONIC | 5.99% |
| Terminal invested capital / balance-sheet ROIC | 247,368 / 15.43% |

| Valuation component | Amount |
|---|---:|
| PV of P1–P10 owner cash | 44,371 |
| PV of terminal value | 115,071 |
| Excess assets | 69,520 |
| Equity value | 228,962 |
| **Per share** | **$199.54** |
| Per share, net borrowing set to zero | $191.62 |
| Per share, P5 ratios held in terminal | $53.50 |

O4’s incremental terminal return is only 5.99%, below `r`; no moat is invoked to support excess new-capital returns. The 15.43% balance-sheet ROIC is a snapshot return on a partly depreciated legacy asset base, not the terminal return assumed on new investment.

## Terminal and rate sensitivities

| Outcome | 8.56% rate | 9.56% rate | 10.56% rate | Net borrowing = zero | P5 ratios held in terminal |
|---|---:|---:|---:|---:|---:|
| O1 Contracted scarcity | $2,656.97 | $2,263.43 | $1,973.62 | $2,243.50 | $2,522.80 |
| O2 Orderly normalization | $1,102.58 | $961.05 | $856.38 | $947.40 | $1,031.07 |
| O3 Contract unwind | $530.79 | $448.30 | $388.37 | $441.22 | $355.78 |
| O4 Micron displacement | $230.14 | $199.54 | $177.65 | $191.62 | $53.50 |
| **Probability-weighted scenario value** | **$1,401.90** | **$1,203.68** | **$1,057.69** | **$1,189.72** | **$1,285.59** |

No common-equity floor binds: every unfloored outcome value is positive.

## Evidence record and limitations

All linked sources were retrieved November 15, 2026, approximately 02:00–02:24 CST.

- **U.S. Treasury, Daily Treasury Par Yield Curve Rates:** November 13, 2026 row, 10-year column. Sourced fact.
- **Aswath Damodaran, Equity Risk Premiums:** “Implied ERP on November 1, 2026,” trailing-12-month adjusted-payout field. Sourced fact.
- **Micron FY2026 Form 10-K, filed October 9, 2026:** MD&A pp. 54–61; statements pp. 67–70; investments and PP&E Notes 4–8, pp. 74–77; debt Note 9, pp. 77–79; tax Note 18, pp. 89–90; segments and customer contracts Notes 16 and 20, pp. 88 and 92–93. Sourced facts underlying derived balances.
- **Micron Q4 FY2026 earnings release, filed September 30, 2026:** quarterly financial results, segment table, outlook and cash-flow reconciliation. Sourced facts.
- **Micron Q3 FY2026 Form 10-Q:** nine-month D&A and segment information used to derive Q4 D&A.
- Forecast pricing, volume, margins, capex and working-capital ratios are disclosed judgments, not company targets.
- Micron does not disclose product-level annual contracted volumes, price floors, capacity allocated to each agreement, fab-level yields or comparative competitor cost per bit. Those omissions drive the separation among O1–O4 and make terminal excess returns uncertain.
- The $25,992.8 million balance-sheet stub is the largest timing-specific estimate. It applies guided Q1 economics pro rata and assumes spending occurs evenly; actual cash at November 15 could differ materially.
- The scenario value is a probability-weighted representative-path value, not a statistical expectation.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Contracted scarcity | 30% | $2,263.43 |
| O2 | Orderly normalization | 45% | $961.05 |
| O3 | Contract unwind | 17% | $448.30 |
| O4 | Micron displacement | 8% | $199.54 |
|  | **Probability-weighted scenario value** | **100%** | **$1,203.68** |