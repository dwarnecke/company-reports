`r = 0.0956 = 0.0515 Treasury 10-year nominal par yield (5.15%, November 13, 2026, [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) + 0.0441 implied U.S. ERP (4.41%, November 1, 2026, trailing-12-month adjusted payout, [Aswath Damodaran, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)); valuation date November 15, 2026; diluted shares 901.023 million; excess assets $200 million; L = 0.4169808145 = $74,331 debt / ($74,331 debt + $104,129 equity − $200 excess cash); schedules in USD millions except percentages and per-share values.`

# UnitedHealth Group — Model Stage

## Result

| ID | Outcome | Probability | Base value/share | Net borrowing set to zero | P5 ratios held through P10 | `r − 100 bp` | `r + 100 bp` |
|---|---|---:|---:|---:|---:|---:|---:|
| O1 | Integrated compounding | 17.0% | **$512.06** | $454.15 | $575.44 | $615.67 | $437.80 |
| O2 | Selective normalization | 44.0% | **$351.50** | $298.92 | $370.56 | $420.08 | $302.27 |
| O3 | Public-program squeeze | 22.0% | **$157.83** | $130.99 | $144.64 | $185.38 | $137.54 |
| O4 | Forced separation | 10.0% | **$177.87** | $147.34 | $143.93 | $210.65 | $153.86 |
| O5 | Trust-led erosion | 6.5% | **$14.35** | $7.65 | **$0.00 floor**; unfloored $(3.61) | $17.21 | $12.18 |
| O6 | Parent restructuring | 0.5% | **$0.00** | $0.00 | Not applicable | $0.00 | $0.00 |
|  | **Probability-weighted scenario value** | **100.0%** | **$295.15** |  |  |  |  |

The $295.15 figure is a probability-weighted scenario value, not a statistical expectation. The market quote was not used, and valuation results did not change the Weigh-stage probabilities.

All model-stage sources were retrieved November 15, 2026, between approximately 02:18 and 02:45 CST. Prior-stage filing and regulatory sources were last retrieved between 01:41 and 02:10 CST that day.

The full calculation is reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/UNH/UNH-20261115T074123Z-7ed9/workings/03-model-dcf.ps1). It uses decimal arithmetic, a repeated-multiplication discount factor and a direct probability-sum check.

## Common construction

### Period timing

Period 1 runs from November 16, 2026 through November 15, 2027. It consists of:

- 46 future days of Q4 2026.
- 319 days of the applicable 2027 outcome path.
- No receipt before the November 15 valuation date.

The September 30 balance sheet was rolled forward 46 days to the valuation date using estimated operating investment. The estimated **$516.97 million** of post-quarter, pre-valuation net investment increases opening invested capital to **$178,776.97 million** and debt to **$74,546.57 million**. Owner cash generated before November 15 is treated as already realized or distributed to valuation-date owners; it is neither included as a future DCF receipt nor added again to excess assets.

### Guidance stub

Management guided to 2026 adjusted common income above $18,585 million. Nine-month adjusted EPS was $18.30 on 906 million diluted shares, implying a rounded nine-month adjusted common-income amount of $16,579.8 million and a Q4 floor of:

`18,585 − (18.30 × 906) = 2,005.2`.

At a normalized 21% tax rate, $190 million quarterly NCI and $963 million interest expense, the implied Q4 EBIT floor is:

`[(2,005.2 + 190) / (1 − 21%)] + 963 = 3,741.73`.

That equals 59.784% of Q3 adjusted segment EBIT. The 46-day Q4 part of period 1 uses this guidance-calibrated margin; the 319-day 2027 portion uses each outcome’s segment path. [UnitedHealth, Q3 2026 earnings release, statements and guidance pp. 8–16](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm).

### Operating balance sheet

At September 30, 2026:

- Operating current assets were $57,046 million: $20,543 million accounts receivable, $27,577 million other current receivables and $8,926 million prepaid/other current assets.
- Operating current liabilities were $110,218 million: $39,352 million medical costs payable, $39,560 million accounts payable/accruals, $3,397 million unearned revenue and $27,909 million other current liabilities.
- Operating NWC was therefore **$(53,172) million**.
- Long-lived and other operating capital is the residual **$231,432 million**.
- Operating invested capital was **$178,260 million**.

The balance sheet rolls as follows:

- `NWC_t = NWC_(t−1) + working-capital investment_t`.
- `Long-lived capital_t = prior balance + capex − D&A + other reinvestment`.
- `Invested capital_t = NWC_t + long-lived capital_t`.
- `Debt_t = debt_(t−1) + L × net investment_t`.

The September amounts come from [UNH Q3 2026 Form 10-Q, balance sheet p. 1 and liquidity pp. 24–25](https://www.sec.gov/Archives/edgar/data/731766/000073176626000266/unh-20260930.htm).

### Owner-cash policy

For every continuing outcome:

`Owner cash = common net income + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

SBC remains an expense. It is not added back. Dividends and repurchases are not forecast items, and the 901.023 million diluted share count remains constant.

Each period’s net borrowing is `L × net investment`, where:

`net investment = capex − D&A + working-capital investment + other reinvestment`.

The zero-borrowing sensitivity sets net borrowing to zero, holds debt constant and recalculates interest and common income.

## Assumption register

| Assumption | Definition and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Equity hurdle | `r = 5.15% + 4.41% = 9.56%`; no intermediate rounding | All | Required Treasury and Damodaran observations cited in the constants line |
| Shares | 901.023 million, held constant | All | Research-stage diluted proxy: 896.023 million October 30 shares plus approximately 5 million dilutive equivalents; treasury-stock-method sensitivity remains |
| Excess assets | $200 million; related income of $10.3 million removed from operating earnings | All | Research judgment: $1.2 billion parent-available cash less $1.0 billion operating minimum |
| Leverage | `L = 41.69808145%`; unchanged in O1–O5 | O1–O5 | September debt and total equity reproduce management’s approximately 41.7% debt-to-capital ratio. Facilities, covenant compliance and investment-grade ratings support continued access, but not a scenario-specific leverage increase. [Q3 10-Q, liquidity pp. 24–25](https://www.sec.gov/Archives/edgar/data/731766/000073176626000266/unh-20260930.htm) |
| Segment starting revenue | Annualized Q3: UHC $345,320; Optum Health $91,640; Insight $21,896; Rx $159,708 | O1–O5 | Four times Q3 reported segment revenue. [Q3 release, segment schedules pp. 12–14](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm) |
| Segment starting margins | Adjusted Q3: UHC 3.1%; Health 2.6%; Insight 23.2%; Rx 4.3% | O1–O5 | Excludes disclosed portfolio and restructuring items. Same source |
| Consolidated revenue calibration | 72.8745% of gross segment revenue | O1–O5 | Calibrates gross segment revenue, including affiliates, to Q3 consolidated revenue. Affiliate revenue prevents a cleaner segment-to-consolidated bridge |
| Tax | 21% normalized rate | O1–O5 | Federal statutory-rate anchor; Q3 reported 22.2% and 9M reported 19.6%. [Q3 10-Q, results table](https://www.sec.gov/Archives/edgar/data/731766/000073176626000266/unh-20260930.htm) |
| NCI | 0.17% of consolidated revenue | O1–O5 | Q3 NCI was $190 million on $112,694 million revenue; 9M NCI was $577 million |
| D&A | Approximately 0.9%–1.0% of revenue | O1–O5 | 2021–2025 range 0.974%–1.079%; Q3 2026 run rate 0.952% |
| Capex | O1 0.85%→0.90%; O2 0.82%→0.85%; O3 0.75%; O4 0.82%→0.65%; O5 0.60% | O1–O5 | 2021–2025 range 0.809%–0.911%; Q3 2026 run rate 0.762%. [2025 10-K, cash flows](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm); [Q3 10-Q, cash flows](https://www.sec.gov/Archives/edgar/data/731766/000073176626000266/unh-20260930.htm) |
| Working-capital investment | 0.10% revenue in O1–O4; 0.20% in O5 | O1–O5 | Historical cash contributions were volatile and often negative; positive normalized investment avoids capitalizing the favorable TTM release |
| Other reinvestment | Outcome-specific, then solved in terminal year to fund `g` at the stated return on new capital | O1–O5 | Includes organic technology, care-network, loan and economically necessary acquired-growth spending; acquisitions are not a separate forecast item |
| Deposit-funded assets | 100% of modeled Optum Bank loan growth is treated as operating-liability funded, capped at the loan balance | O1–O5 | $13.9 billion of HSA deposits at December 2025 exceeded $11.5 billion of September 2026 loans. Deposits are operating liabilities, not debt. Timing mismatch makes 100% a judgment. [2025 10-K, Note 2 deposits](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm); [Q3 10-Q, “Financial Condition,” p. 24](https://www.sec.gov/Archives/edgar/data/731766/000073176626000266/unh-20260930.htm) |
| Interest | O1/O2 5.2%→5.6%; O3 5.3%→6.2%; O4 5.3%, peaking at 6.5%, then 6.0%; O5 6.0%→7.0% | O1–O5 | Q3 annualized interest was $3.852 billion, approximately 5.18% of September debt. Higher adverse-path rates reflect negative outlooks and outcome credit deterioration; rates are charged on opening debt |
| Terminal growth | O1/O2 3.5%; O3/O4 3.0%; O5 1.5% | O1–O5 | CBO projects nominal GDP of $45.431 trillion in 2035 and $47.147 trillion in 2036, approximately 3.78% growth. Mature UNH growth is capped below that rate except no outcome. [CBO, *Budget and Economic Outlook: 2026–2036*, Appendix D](https://www.cbo.gov/publication/62105/) |
| Terminal return on new capital | O1 12.0%; O2 9.56%; O3 8.0%; O4 8.5%; O5 6.0% | O1–O5 | Normalized TTM operating return was 11.445%. Only O1 retains an above-hurdle return; the others fade to or below `r` |
| O4 event timing | Separation closes in P3; transition investment adds 2.0% of revenue in P3 and 1.0% in P4 | O4 | Judgment within the 2027–2029 resolution window. No transaction proceeds are assumed; distributed businesses and debt remain in combined owner economics |
| O5 remediation | Additional other reinvestment of 0.6% of revenue in P1–P3 | O5 | Judgment for cyber, claims, access and customer-remediation spending |
| O6 event | $5 billion owner funding in P1, $10 billion in P2, default at the November 2028 refinancing wall and zero common recovery | O6 | Judgment. The mechanism is tied to restricted subsidiary cash, negative rating outlooks and 2028 facility maturity. Loss ranges are not disclosed |

## O1 — Integrated compounding

**Value: $512.06 per share; $454.15 with net borrowing set to zero.**

The path requires UHC pricing recovery plus externally competitive Optum growth. Initial segment growth is 6% UHC, 12% Optum Health, 10% Insight and 8% Rx, fading to 3.5%. Terminal margins are 6.0%, 7.0%, 20.0% and 3.5%, respectively.

### Period 1 comparison

| Metric | O1 period 1 | Company guidance | Q3 annualized run rate excluding disclosed one-offs | Management target or contract |
|---|---:|---|---:|---|
| Revenue | 480,508 | No consolidated revenue guide | 450,776 | Insight had $10.2 billion of remaining performance obligations at September 30; more than half expected within three years |
| Common net margin | 4.467% | 2026 GAAP common NI ≥17,650; adjusted ≥18,585; no P1 margin midpoint | 3.753% adjusted | Optum Health 6%–8% operating-margin objective by 2028, not a group P1 target |
| Capex/revenue | 0.850% | None | 0.762% | None |
| D&A/revenue | 0.960% | Approximately $1.405 billion 2026 intangible amortization; no total D&A target | 0.952% | None |
| Tax | 21.0% | None | 22.2% reported | None |

The 4.467% margin is 19% above the Q3 adjusted run rate, and capex is 11.5% above its run rate. Both are required by O1’s mechanism: 319 of 365 days reflect 2027 repricing and Optum improvement, while technology and care-delivery investment rises. No guidance midpoint exists; the implied Q4 adjusted floor applies to only 46 days.

### Earnings schedule

| P | End date | UHC rev. | Health rev. | Insight rev. | Rx rev. | Consolidated rev. | EBIT | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 363,428 | 101,251 | 23,810 | 170,874 | 480,508 | 32,081 | 3,876 | 21.0% | 21,464 |
| 2 | 2028-11-15 | 388,868 | 114,414 | 26,429 | 186,253 | 521,755 | 40,957 | 4,067 | 21.0% | 28,257 |
| 3 | 2029-11-15 | 416,089 | 128,143 | 29,072 | 203,016 | 565,740 | 47,553 | 4,282 | 21.0% | 33,223 |
| 4 | 2030-11-15 | 443,134 | 142,239 | 31,688 | 219,257 | 609,464 | 52,320 | 4,524 | 21.0% | 36,723 |
| 5 | 2031-11-15 | 469,723 | 156,463 | 34,223 | 234,605 | 652,238 | 56,337 | 4,798 | 21.0% | 39,607 |
| 6 | 2032-11-15 | 495,557 | 168,980 | 36,619 | 248,682 | 692,190 | 59,109 | 5,016 | 21.0% | 41,557 |
| 7 | 2033-11-15 | 520,335 | 180,808 | 38,816 | 261,116 | 729,529 | 61,746 | 5,261 | 21.0% | 43,383 |
| 8 | 2034-11-15 | 543,750 | 191,657 | 40,757 | 272,866 | 764,476 | 64,360 | 5,534 | 21.0% | 45,173 |
| 9 | 2035-11-15 | 565,500 | 201,240 | 42,387 | 283,780 | 796,452 | 66,700 | 5,835 | 21.0% | 46,730 |
| 10 | 2036-11-15 | 585,293 | 208,283 | 43,870 | 293,713 | 824,328 | 68,741 | 6,164 | 21.0% | 48,034 |

### Owner cash and operating balance sheet

| P | Common NI | D&A | Capex | WC inv. | Other reinv. | Net inv. | Net borrowing | Owner cash | NWC balance | Long-lived capital | Debt | Invested capital | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 21,464 | 4,613 | 4,084 | 481 | 5,286 | 5,238 | 2,184 | 18,411 | (52,635) | 236,649 | 76,731 | 184,015 | 16,804 |
| 2 | 28,257 | 5,032 | 4,464 | 522 | 6,178 | 6,131 | 2,557 | 24,682 | (52,113) | 242,259 | 79,287 | 190,146 | 20,562 |
| 3 | 33,223 | 5,481 | 4,872 | 566 | 7,174 | 7,130 | 2,973 | 29,066 | (51,547) | 248,823 | 82,260 | 197,276 | 22,102 |
| 4 | 36,723 | 5,932 | 5,282 | 609 | 8,241 | 8,200 | 3,419 | 31,942 | (50,938) | 256,414 | 85,680 | 205,476 | 22,169 |
| 5 | 39,607 | 6,377 | 5,689 | 652 | 9,368 | 9,331 | 3,891 | 34,167 | (50,285) | 265,093 | 89,571 | 214,808 | 21,644 |
| 6 | 41,557 | 6,799 | 6,076 | 692 | 10,523 | 10,492 | 4,375 | 35,440 | (49,593) | 274,893 | 93,946 | 225,300 | 20,492 |
| 7 | 43,383 | 7,198 | 6,444 | 730 | 11,704 | 11,680 | 4,870 | 36,574 | (48,864) | 285,844 | 98,816 | 236,980 | 19,302 |
| 8 | 45,173 | 7,577 | 6,795 | 764 | 12,907 | 12,890 | 5,375 | 37,658 | (48,099) | 297,969 | 104,191 | 249,870 | 18,140 |
| 9 | 46,730 | 7,929 | 7,124 | 796 | 14,117 | 14,108 | 5,883 | 38,505 | (47,303) | 311,281 | 110,074 | 263,978 | 16,929 |
| 10 | 48,034 | 8,243 | 7,419 | 824 | 15,303 | 15,303 | 6,381 | 39,112 | (46,479) | 325,760 | 116,455 | 279,281 | 15,696 |

Terminal revenue is $853,179 million. Terminal common NI is $49,604 million, D&A $8,532 million, capex $7,679 million, working-capital investment $853 million, other reinvestment $15,839 million, net borrowing $6,605 million and owner cash $40,370 million.

Terminal reinvestment is 29.167% of P10 NOPAT; `3.5% / 29.167% = 12.0%`. The balance-sheet incremental return is 12.002%, versus `r = 9.56%` and the normalized TTM operating return of 11.445%.

The above-hurdle terminal return is supported only in O1 by Research’s structural moats: UHC efficient scale, Insight workflow switching costs, Rx purchasing/processing scale and company-wide internal distribution. Time-boxed government-contract standing is not used to support terminal excess return.

PV of P1–P10 owner cash is $193,841 million; PV of terminal value is $267,338 million; adding $200 million excess assets gives $461,380 million, or **$512.06 per share**.

## O2 — Selective normalization

**Value: $351.50 per share; $298.92 with net borrowing set to zero.**

The mechanism is pricing and mix repair without full Optum compounding. Initial segment growth is 3.0% UHC, 5.0% Health, 6.0% Insight and 4.5% Rx, fading to 3.5%. Terminal margins are 5.3%, 5.5%, 18.0% and 3.2%.

### Period 1 comparison

| Metric | O2 period 1 | Company guidance | Q3 annualized run rate excluding disclosed one-offs | Management target or contract |
|---|---:|---|---:|---|
| Revenue | 465,706 | No revenue guide | 450,776 | Insight RPO $10.2 billion; more than half expected within three years |
| Common net margin | 3.917% | 2026 common NI floors above; no P1 margin midpoint | 3.753% adjusted | Optum Health 6%–8% by 2028, not adopted for P1 |
| Capex/revenue | 0.820% | None | 0.762% | None |
| D&A/revenue | 0.960% | No total D&A guide | 0.952% | None |
| Tax | 21.0% | None | 22.2% reported | None |

Revenue is 3.3% above the run rate and margin is 4.4% above it. Neither crosses the 10% run-rate threshold. The P1 margin exceeds the Q4 guidance-derived floor because most of the period is the 2027 pricing-repair path.

### Earnings schedule

| P | End date | UHC rev. | Health rev. | Insight rev. | Rx rev. | Consolidated rev. | EBIT | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 354,374 | 95,645 | 23,044 | 165,989 | 465,706 | 27,971 | 3,876 | 21.0% | 18,243 |
| 2 | 2028-11-15 | 372,093 | 102,340 | 24,657 | 175,119 | 491,326 | 34,055 | 4,039 | 21.0% | 22,877 |
| 3 | 2029-11-15 | 392,558 | 109,503 | 26,383 | 184,750 | 519,738 | 37,787 | 4,225 | 21.0% | 25,630 |
| 4 | 2030-11-15 | 412,186 | 116,074 | 27,966 | 193,988 | 546,715 | 40,399 | 4,437 | 21.0% | 27,481 |
| 5 | 2031-11-15 | 431,558 | 122,458 | 29,504 | 203,105 | 573,250 | 42,354 | 4,676 | 21.0% | 28,791 |
| 6 | 2032-11-15 | 450,547 | 128,581 | 30,980 | 212,042 | 599,138 | 43,798 | 4,861 | 21.0% | 29,742 |
| 7 | 2033-11-15 | 469,019 | 134,367 | 32,374 | 220,735 | 624,167 | 45,193 | 5,071 | 21.0% | 30,635 |
| 8 | 2034-11-15 | 487,311 | 139,876 | 33,701 | 229,344 | 648,753 | 46,916 | 5,309 | 21.0% | 31,766 |
| 9 | 2035-11-15 | 505,342 | 145,191 | 34,982 | 237,830 | 672,883 | 48,666 | 5,576 | 21.0% | 32,896 |
| 10 | 2036-11-15 | 523,029 | 150,273 | 36,206 | 246,154 | 696,434 | 50,369 | 5,874 | 21.0% | 33,967 |

### Owner cash and operating balance sheet

| P | Common NI | D&A | Capex | WC inv. | Other reinv. | Net inv. | Net borrowing | Owner cash | NWC balance | Long-lived capital | Debt | Invested capital | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 18,243 | 4,471 | 3,819 | 466 | 4,191 | 4,005 | 1,670 | 15,908 | (52,649) | 235,432 | 76,217 | 182,782 | 14,520 |
| 2 | 22,877 | 4,739 | 4,045 | 491 | 5,061 | 4,859 | 2,026 | 20,044 | (52,158) | 239,799 | 78,243 | 187,641 | 16,699 |
| 3 | 25,630 | 5,036 | 4,296 | 520 | 6,030 | 5,811 | 2,423 | 22,243 | (51,638) | 245,090 | 80,666 | 193,452 | 16,913 |
| 4 | 27,481 | 5,321 | 4,538 | 547 | 7,055 | 6,818 | 2,843 | 23,506 | (51,092) | 251,361 | 83,509 | 200,270 | 16,314 |
| 5 | 28,791 | 5,605 | 4,777 | 573 | 8,143 | 7,888 | 3,289 | 24,192 | (50,518) | 258,676 | 86,798 | 208,158 | 15,325 |
| 6 | 29,742 | 5,885 | 5,013 | 599 | 9,290 | 9,017 | 3,760 | 24,485 | (49,919) | 267,094 | 90,558 | 217,175 | 14,157 |
| 7 | 30,635 | 6,158 | 5,243 | 624 | 10,490 | 10,199 | 4,253 | 24,689 | (49,295) | 276,669 | 94,811 | 227,374 | 13,030 |
| 8 | 31,766 | 6,430 | 5,471 | 649 | 11,748 | 11,438 | 4,769 | 25,097 | (48,646) | 287,459 | 99,580 | 238,812 | 12,090 |
| 9 | 32,896 | 6,699 | 5,697 | 673 | 13,060 | 12,731 | 5,309 | 25,474 | (47,974) | 299,517 | 104,889 | 251,544 | 11,200 |
| 10 | 33,967 | 6,964 | 5,920 | 696 | 14,424 | 14,075 | 5,869 | 25,761 | (47,277) | 312,896 | 110,758 | 265,619 | 10,338 |

Terminal revenue is $720,809 million; common NI $35,059 million; D&A $7,208 million; capex $6,127 million; working-capital investment $721 million; other reinvestment $14,928 million; net investment $14,568 million; net borrowing $6,075 million; owner cash $26,566 million.

Terminal reinvestment is 36.611%; `3.5% / 36.611% = 9.56%`, and the balance-sheet incremental return is 9.562%. Competitive returns therefore fade to the hurdle rate; no terminal moat premium is assumed.

PV of explicit owner cash is $140,587 million and PV of terminal value $175,927 million. Equity value including excess cash is $316,713 million, or **$351.50 per share**.

## O3 — Public-program squeeze

**Value: $157.83 per share; $130.99 with net borrowing set to zero.**

UHC and Optum Health contract initially as government rates, coding and membership reset; Rx is affected by pass-through and compensation rules. Segment growth converges to 3.0%. Terminal margins are 3.8% UHC, 3.0% Health, 15.0% Insight and 2.5% Rx.

### Period 1 comparison

| Metric | O3 period 1 | Company guidance | Q3 annualized run rate excluding disclosed one-offs | Management target or contract |
|---|---:|---|---:|---|
| Revenue | 443,738 | No revenue guide | 450,776 | Insight RPO as above |
| Common net margin | 2.808% | 2026 common-income floors; no P1 midpoint | 3.753% adjusted | Optum Health target rejected for this outcome |
| Capex/revenue | 0.750% | None | 0.762% | None |
| D&A/revenue | 0.950% | No total D&A guide | 0.952% | None |
| Tax | 21.0% | None | 22.2% reported | None |

The common margin is 25% below the Q3 run rate. The difference is causal, not a generic haircut: Medicare risk-model/coding pressure, Medicaid rate inadequacy and PBM compensation changes offset repricing. Revenue remains within 2% of the run rate because lower membership is partly offset by medical and drug price inflation. Relevant primary evidence includes the [CMS 2027 MA rate announcement](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-rate-announcement) and [DOL PBM disclosure/pass-through rule](https://www.dol.gov/sites/dolgov/files/ebsa/laws-and-regulations/laws/erisa/improving-transparency-pharmacy-benefit-manager-fee-disclosure/final-rule.pdf).

### Earnings schedule

| P | End date | UHC rev. | Health rev. | Insight rev. | Rx rev. | Consolidated rev. | EBIT | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 339,284 | 87,635 | 22,279 | 159,708 | 443,738 | 20,679 | 3,951 | 21.0% | 12,461 |
| 2 | 2028-11-15 | 339,284 | 85,883 | 22,724 | 156,514 | 440,458 | 19,926 | 4,141 | 21.0% | 11,722 |
| 3 | 2029-11-15 | 342,677 | 85,883 | 23,292 | 154,949 | 442,204 | 19,819 | 4,422 | 21.0% | 11,412 |
| 4 | 2030-11-15 | 349,530 | 86,742 | 23,875 | 156,498 | 449,377 | 21,011 | 4,646 | 21.0% | 12,164 |
| 5 | 2031-11-15 | 358,269 | 88,476 | 24,519 | 159,628 | 459,760 | 22,107 | 4,890 | 21.0% | 12,820 |
| 6 | 2032-11-15 | 367,225 | 90,688 | 25,206 | 163,619 | 471,308 | 23,235 | 4,995 | 21.0% | 13,608 |
| 7 | 2033-11-15 | 377,140 | 93,137 | 25,937 | 168,037 | 484,070 | 24,550 | 5,118 | 21.0% | 14,528 |
| 8 | 2034-11-15 | 387,700 | 95,745 | 26,715 | 172,742 | 497,662 | 25,825 | 5,260 | 21.0% | 15,400 |
| 9 | 2035-11-15 | 398,944 | 98,521 | 27,516 | 177,751 | 512,113 | 26,676 | 5,422 | 21.0% | 15,921 |
| 10 | 2036-11-15 | 410,912 | 101,477 | 28,342 | 183,084 | 527,477 | 27,477 | 5,604 | 21.0% | 16,383 |

### Owner cash and operating balance sheet

| P | Common NI | D&A | Capex | WC inv. | Other reinv. | Net inv. | Net borrowing | Owner cash | NWC balance | Long-lived capital | Debt | Invested capital | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12,461 | 4,216 | 3,328 | 444 | 2,219 | 1,775 | 740 | 11,426 | (52,671) | 233,223 | 75,287 | 180,552 | 10,429 |
| 2 | 11,722 | 4,160 | 3,303 | 440 | 2,715 | 2,299 | 959 | 10,381 | (52,231) | 235,082 | 76,245 | 182,851 | 8,649 |
| 3 | 11,412 | 4,152 | 3,317 | 442 | 3,241 | 2,848 | 1,188 | 9,752 | (51,789) | 237,488 | 77,433 | 185,699 | 7,415 |
| 4 | 12,164 | 4,194 | 3,370 | 449 | 3,817 | 3,443 | 1,436 | 10,157 | (51,339) | 240,481 | 78,869 | 189,142 | 7,050 |
| 5 | 12,820 | 4,266 | 3,448 | 460 | 4,441 | 4,083 | 1,703 | 10,439 | (50,880) | 244,105 | 80,571 | 193,225 | 6,613 |
| 6 | 13,608 | 4,347 | 3,535 | 471 | 5,101 | 4,761 | 1,985 | 10,832 | (50,408) | 248,394 | 82,556 | 197,986 | 6,263 |
| 7 | 14,528 | 4,437 | 3,631 | 484 | 5,803 | 5,481 | 2,285 | 11,333 | (49,924) | 253,391 | 84,842 | 203,467 | 5,981 |
| 8 | 15,400 | 4,534 | 3,732 | 498 | 6,546 | 6,242 | 2,603 | 11,761 | (49,427) | 259,135 | 87,444 | 209,708 | 5,665 |
| 9 | 15,921 | 4,637 | 3,841 | 512 | 7,332 | 7,048 | 2,939 | 11,812 | (48,914) | 265,671 | 90,383 | 216,756 | 5,193 |
| 10 | 16,383 | 4,747 | 3,956 | 527 | 8,167 | 7,903 | 3,295 | 11,776 | (48,387) | 273,046 | 93,679 | 224,659 | 4,726 |

Terminal revenue is $543,301 million; common NI $16,846 million; D&A $4,890 million; capex $4,075 million; working-capital investment $543 million; other reinvestment $8,412 million; net borrowing $3,394 million; owner cash $12,101 million.

Terminal reinvestment is 37.5%; `3.0% / 37.5% = 8.0%`. The balance-sheet incremental return is 8.003%, below `r`, reflecting persistent regulatory and customer-price pressure.

Explicit PV is $67,985 million and terminal PV $74,025 million. Equity value is $142,210 million, or **$157.83 per share**.

## O4 — Forced separation

**Value: $177.87 per share; $147.34 with net borrowing set to zero.**

The representative path assumes normalized operations in P1–P2, separation in P3, lost affiliate volume and transition expense in P3–P4, then independent-business recovery. P3 segment revenue falls 3% UHC, 18% Health, 15% Insight and 15% Rx. Terminal growth is 3%.

No sale proceeds are assumed. The model treats the businesses and debt as continuing combined owner economics, consistent with a tax-efficient distribution. A cash sale, tax leakage or materially different debt allocation would require a separate sum-of-parts bridge.

### Period 1 comparison

| Metric | O4 period 1 | Company guidance | Q3 annualized run rate excluding disclosed one-offs | Management target or contract |
|---|---:|---|---:|---|
| Revenue | 465,706 | No revenue guide | 450,776 | Existing Insight obligations remain before separation |
| Common net margin | 3.905% | 2026 common-income floors; no P1 midpoint | 3.753% adjusted | No signed separation order or P1 target |
| Capex/revenue | 0.820% | None | 0.762% | None |
| D&A/revenue | 0.960% | No total D&A guide | 0.952% | None |
| Tax | 21.0% | None | 22.2% reported | None |

P1 remains close to O2 because the binding separation occurs in P3. The relevant primary mechanism is introduced S. 3822, which would require covered ownership separation but was not enacted at the valuation date. [GovInfo, S. 3822 status](https://www.govinfo.gov/app/details/BILLS-119s3822is); [bill text pp. 6–9](https://www.govinfo.gov/content/pkg/BILLS-119s3822is/pdf/BILLS-119s3822is.pdf).

### Earnings schedule

| P | End date | UHC rev. | Health rev. | Insight rev. | Rx rev. | Consolidated rev. | EBIT | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 354,374 | 95,645 | 23,044 | 165,989 | 465,706 | 27,971 | 3,951 | 21.0% | 18,184 |
| 2 | 2028-11-15 | 368,549 | 101,383 | 24,427 | 174,289 | 487,274 | 33,396 | 4,139 | 21.0% | 22,285 |
| 3 | 2029-11-15 | 357,492 | 83,134 | 20,763 | 148,145 | 444,196 | 9,666 | 4,956 | 21.0% | 2,966 |
| 4 | 2030-11-15 | 364,642 | 81,472 | 20,763 | 145,182 | 446,036 | 14,457 | 5,271 | 21.0% | 6,499 |
| 5 | 2031-11-15 | 377,405 | 85,545 | 21,801 | 150,990 | 463,293 | 20,839 | 5,398 | 21.0% | 11,411 |
| 6 | 2032-11-15 | 392,501 | 90,678 | 22,891 | 158,539 | 484,331 | 25,332 | 5,420 | 21.0% | 14,907 |
| 7 | 2033-11-15 | 407,416 | 95,212 | 23,921 | 165,673 | 504,454 | 27,591 | 5,460 | 21.0% | 16,626 |
| 8 | 2034-11-15 | 421,676 | 99,020 | 24,878 | 172,300 | 523,148 | 29,454 | 5,518 | 21.0% | 18,020 |
| 9 | 2035-11-15 | 435,169 | 102,486 | 25,749 | 178,331 | 540,536 | 30,432 | 5,593 | 21.0% | 18,704 |
| 10 | 2036-11-15 | 448,224 | 105,560 | 26,521 | 183,681 | 556,752 | 31,345 | 5,782 | 21.0% | 19,249 |

### Owner cash and operating balance sheet

| P | Common NI | D&A | Capex | WC inv. | Other reinv. | Net inv. | Net borrowing | Owner cash | NWC balance | Long-lived capital | Debt | Invested capital | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 18,184 | 4,471 | 3,819 | 466 | 1,863 | 1,677 | 699 | 17,207 | (52,649) | 233,103 | 75,246 | 180,454 | 15,705 |
| 2 | 22,285 | 4,537 | 3,904 | 487 | 2,531 | 2,384 | 994 | 20,895 | (52,162) | 235,000 | 76,240 | 182,838 | 17,408 |
| 3 | 2,966 | 4,008 | 3,475 | 444 | 11,721 | 11,632 | 4,850 | (3,816) | (51,718) | 246,188 | 81,090 | 194,470 | (2,901) |
| 4 | 6,499 | 3,895 | 3,405 | 446 | 7,841 | 7,797 | 3,251 | 1,953 | (51,272) | 253,539 | 84,341 | 202,267 | 1,356 |
| 5 | 11,411 | 3,912 | 3,449 | 463 | 4,065 | 4,065 | 1,695 | 9,041 | (50,809) | 257,140 | 86,036 | 206,332 | 5,727 |
| 6 | 14,907 | 3,950 | 3,514 | 484 | 4,827 | 4,876 | 2,033 | 12,064 | (50,324) | 261,532 | 88,069 | 211,207 | 6,976 |
| 7 | 16,626 | 3,968 | 3,565 | 504 | 5,630 | 5,731 | 2,390 | 13,285 | (49,820) | 266,758 | 90,459 | 216,938 | 7,011 |
| 8 | 18,020 | 3,964 | 3,598 | 523 | 6,463 | 6,620 | 2,760 | 14,160 | (49,297) | 272,855 | 93,219 | 223,558 | 6,821 |
| 9 | 18,704 | 3,940 | 3,616 | 541 | 7,323 | 7,539 | 3,144 | 14,308 | (48,756) | 279,853 | 96,363 | 231,097 | 6,291 |
| 10 | 19,249 | 3,897 | 3,619 | 557 | 8,207 | 8,485 | 3,538 | 14,302 | (48,199) | 287,781 | 99,901 | 239,582 | 5,739 |

Terminal revenue is $573,455 million; common NI $19,796 million; D&A $4,014 million; capex $3,727 million; working-capital investment $573 million; other reinvestment $8,453 million; net borrowing $3,644 million; owner cash $14,700 million.

Terminal reinvestment is 35.294%; `3.0% / 35.294% = 8.5%`. Balance-sheet incremental return is 8.503%, below the hurdle because separation ends the company-wide distribution moat.

Explicit PV is $70,133 million, terminal PV $89,929 million and equity value $160,261 million, or **$177.87 per share**.

## O5 — Trust-led erosion

**Value: $14.35 per share; $7.65 with net borrowing set to zero.**

Customer and provider losses cause initial segment contraction of 4% UHC, 8% Health and 5% Insight/Rx. Remediation investment is elevated through P3. Revenue bottoms in P5 and only reaches $402.6 billion in P10, below the current TTM baseline. Terminal growth is 1.5%.

### Period 1 comparison

| Metric | O5 period 1 | Company guidance | Q3 annualized run rate excluding disclosed one-offs | Management target or contract |
|---|---:|---|---:|---|
| Revenue | 431,526 | No revenue guide | 450,776 | Existing obligations provide some near-term cushion |
| Common net margin | 1.522% | 2026 common-income floors; no P1 midpoint | 3.753% adjusted | Management margin objectives fail |
| Capex/revenue | 0.600% | None | 0.762% | None |
| D&A/revenue | 0.950% | No total D&A guide | 0.952% | None |
| Tax | 21.0% | None | 22.2% reported | None |

The common margin is 59% below the run rate and capex is 21% below it. The mechanism is voluntary customer attrition, reduced referrals and spending retrenchment; capex falls even though temporary remediation spending appears in other reinvestment. The Change Healthcare investigation and employer complaint remain evidence of exposure, not established nationwide attrition. [HHS OCR, Change Healthcare incident FAQ](https://www.hhs.gov/hipaa/for-professionals/special-topics/change-healthcare-cybersecurity-incident-frequently-asked-questions/index.html); [*Aramark et al. v. UnitedHealth*, complaint pp. 2–4 and 14](https://litigationtracker.law.georgetown.edu/wp-content/uploads/2026/10/Aramark_2026.10.20_COMPLAINT.pdf).

### Earnings schedule

| P | End date | UHC rev. | Health rev. | Insight rev. | Rx rev. | Consolidated rev. | EBIT | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 333,248 | 85,233 | 20,939 | 152,729 | 431,526 | 13,712 | 4,473 | 21.0% | 6,566 |
| 2 | 2028-11-15 | 316,586 | 76,709 | 19,473 | 142,038 | 404,313 | 5,322 | 4,922 | 21.0% | (371) |
| 3 | 2029-11-15 | 307,088 | 72,874 | 18,889 | 137,777 | 391,066 | 4,256 | 5,383 | 21.0% | (1,555) |
| 4 | 2030-11-15 | 300,946 | 71,417 | 18,700 | 136,399 | 384,386 | 5,426 | 5,625 | 21.0% | (811) |
| 5 | 2031-11-15 | 297,937 | 71,417 | 18,700 | 136,399 | 382,193 | 6,919 | 5,648 | 21.0% | 355 |
| 6 | 2032-11-15 | 297,937 | 72,131 | 18,887 | 137,763 | 383,843 | 8,536 | 5,519 | 21.0% | 1,731 |
| 7 | 2033-11-15 | 299,426 | 72,996 | 19,114 | 139,416 | 386,930 | 9,382 | 5,553 | 21.0% | 2,367 |
| 8 | 2034-11-15 | 302,421 | 74,018 | 19,382 | 141,368 | 391,474 | 10,097 | 5,592 | 21.0% | 2,893 |
| 9 | 2035-11-15 | 306,050 | 75,128 | 19,672 | 143,489 | 396,685 | 10,230 | 5,638 | 21.0% | 2,953 |
| 10 | 2036-11-15 | 310,641 | 76,255 | 19,967 | 145,641 | 402,635 | 10,384 | 5,690 | 21.0% | 3,023 |

### Owner cash and operating balance sheet

| P | Common NI | D&A | Capex | WC inv. | Other reinv. | Net inv. | Net borrowing | Owner cash | NWC balance | Long-lived capital | Debt | Invested capital | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 6,566 | 4,099 | 2,589 | 863 | 3,452 | 2,805 | 1,170 | 4,930 | (52,252) | 233,834 | 75,716 | 181,582 | 4,500 |
| 2 | (371) | 3,819 | 2,426 | 809 | 3,415 | 2,831 | 1,180 | (2,022) | (51,444) | 235,856 | 76,897 | 184,413 | (1,684) |
| 3 | (1,555) | 3,672 | 2,346 | 782 | 3,478 | 2,935 | 1,224 | (3,266) | (50,661) | 238,009 | 78,120 | 187,347 | (2,484) |
| 4 | (811) | 3,588 | 2,306 | 769 | 1,284 | 771 | 322 | (1,260) | (49,893) | 238,011 | 78,442 | 188,119 | (875) |
| 5 | 355 | 3,546 | 2,293 | 764 | 1,447 | 959 | 400 | (204) | (49,128) | 238,205 | 78,842 | 189,077 | (129) |
| 6 | 1,731 | 3,540 | 2,303 | 768 | 1,625 | 1,155 | 482 | 1,058 | (48,361) | 238,593 | 79,323 | 190,233 | 612 |
| 7 | 2,367 | 3,547 | 2,322 | 774 | 1,810 | 1,359 | 567 | 1,575 | (47,587) | 239,178 | 79,890 | 191,592 | 831 |
| 8 | 2,893 | 3,567 | 2,349 | 783 | 2,006 | 1,571 | 655 | 1,977 | (46,804) | 239,967 | 80,545 | 193,163 | 952 |
| 9 | 2,953 | 3,592 | 2,380 | 793 | 2,210 | 1,792 | 747 | 1,909 | (46,010) | 240,965 | 81,292 | 194,954 | 839 |
| 10 | 3,023 | 3,624 | 2,416 | 805 | 2,423 | 2,021 | 843 | 1,845 | (45,205) | 242,180 | 82,135 | 196,975 | 741 |

Negative owner cash is an owner-funded shortfall discounted at `r`; the share count does not change.

Terminal revenue is $408,675 million; common NI $3,090 million; D&A $3,678 million; capex $2,452 million; working-capital investment $817 million; other reinvestment $2,459 million; net borrowing $855 million; owner cash $1,894 million.

Terminal reinvestment is 25%; `1.5% / 25% = 6.0%`. The balance-sheet incremental return is 6.006%, below `r`. Explicit PV is $3,303 million, terminal PV $9,430 million and equity value $12,933 million, or **$14.35 per share**.

Holding P5 growth, segment margins and capex through P10 produces an unfloored negative $3.61 per share; the reported sensitivity is therefore **$0**.

## O6 — Parent restructuring

**Value: $0 per share; also $0 with net borrowing set to zero.**

This is valued on the event mechanism rather than a ten-year going-concern schedule. The representative event is loss of refinancing access around the November 2028 facility maturity after operating, legal and regulatory shocks restrict subsidiary dividends.

### Period 1 comparison

| Metric | O6 period 1 | Company guidance | Q3 annualized run rate | Outcome treatment |
|---|---|---|---|---|
| Revenue | Not decision-useful | Existing 2026 guidance | 450,776 | Businesses may continue operating inside regulated subsidiaries |
| Margin | Not decision-useful for common | 2026 common-income floors | 3.753% adjusted | Parent cash accessibility, not consolidated earnings, controls recovery |
| Capex | Not separately forecast | None | 0.762% revenue | Included in owner funding requirement |
| D&A | Not separately forecast | No total guide | 0.952% revenue | Included in subsidiary operations |
| Tax | Not separately forecast | None | 22.2% reported | No tax asset credited to common |
| Owner funding | **$(5,000)** | None | Positive current owner cash | Judgment reflecting first-stage legal/operating shortfall |

### Event valuation

| Period | End date | Common-owner receipt/(funding) | Discounted amount |
|---:|---|---:|---:|
| 1 | 2027-11-15 | (5,000) | (4,564) |
| 2 | 2028-11-15 | (10,000) | (8,331) |
| Restructuring | 2028-11-15 | 0 common recovery | 0 |
| Valuation date | 2026-11-15 | Excess assets | 200 |
|  |  | **Unfloored equity value** | **(12,695)** |
|  |  | **Unfloored per-share value** | **$(14.09)** |
|  |  | **Reported value after common-equity floor** | **$0.00** |

Zero recovery is a judgment, not a sourced fact. It reflects parent debt ranking ahead of common, goodwill and intangibles exceeding tangible common equity, and the inability to assume regulated subsidiary capital is freely transferable. The latest filing nevertheless shows facilities, covenant compliance and investment-grade ratings, which is why this outcome retains only 0.5% probability. [Q3 2026 10-Q, liquidity pp. 24–25](https://www.sec.gov/Archives/edgar/data/731766/000073176626000266/unh-20260930.htm).

## Terminal and sensitivity interpretation

The pre-fade sensitivity holds each outcome’s P5 segment growth, segment margins and capex ratio through P10, while retaining its terminal `g` and requiring terminal growth to be funded. It does not simply capitalize the P5 owner-cash margin forever.

| ID | Terminal `g` | Terminal reinvestment rate | `g / reinvestment` | Balance-sheet incremental return | Relation to `r` | P5-hold value |
|---|---:|---:|---:|---:|---|---:|
| O1 | 3.5% | 29.167% | 12.0% | 12.002% | Above `r`; supported by structural moats | $575.44 |
| O2 | 3.5% | 36.611% | 9.56% | 9.562% | Approximately `r` | $370.56 |
| O3 | 3.0% | 37.500% | 8.0% | 8.003% | Below `r` | $144.64 |
| O4 | 3.0% | 35.294% | 8.5% | 8.503% | Below `r` | $143.93 |
| O5 | 1.5% | 25.000% | 6.0% | 6.006% | Below `r` | $0 floor; $(3.61) unfloored |

## Limitations

- Segment revenue includes affiliated activity. The consolidated calibration reproduces current consolidated revenue but cannot fully reconstruct future intersegment eliminations.
- O4 is combined owner economics, not a legal-entity sum of parts. Actual debt allocation, tax leakage and distributed shares remain unknown.
- The September-to-valuation-date balance-sheet roll is estimated because no November 15 balance sheet exists.
- The Q4 adjusted-income stub is derived from rounded adjusted EPS and diluted shares, so it is an approximation.
- HSA deposits and loan balances have different observation dates; treating the loan book as 100% deposit-funded is a judgment capped by the loan balance.
- The company does not disclose Optum Health cohort capital returns, Optum Rx profit by compensation source or parent-only ordinary-dividend capacity.
- Legal and regulatory loss ranges remain undisclosed.
- Terminal values remain material: approximately 58% of O1 equity value and 55% of O2 equity value before excess assets.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 | O1 | 17.0% → 17.0% | Not previously modeled → **$512.06** |
| M2 | O2 | 44.0% → 44.0% | Not previously modeled → **$351.50** |
| M3 | O3 | 22.0% → 22.0% | Not previously modeled → **$157.83** |
| M4 | O4 | 10.0% → 10.0% | Not previously modeled → **$177.87** |
| M5 | O5 | 6.5% → 6.5% | Not previously modeled → **$14.35** |
| M6 | O6 | 0.5% → 0.5% | Not previously modeled → **$0.00** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated compounding | 17.0% | **$512.06** |
| O2 | Selective normalization | 44.0% | **$351.50** |
| O3 | Public-program squeeze | 22.0% | **$157.83** |
| O4 | Forced separation | 10.0% | **$177.87** |
| O5 | Trust-led erosion | 6.5% | **$14.35** |
| O6 | Parent restructuring | 0.5% | **$0.00** |
|  | **Probability-weighted scenario value** | **100.0%** | **$295.15** |