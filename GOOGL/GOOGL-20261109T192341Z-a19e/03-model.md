Constants — `r = 9.27% = 4.86%` U.S. Treasury 10-year nominal par yield (2026-11-06) `+ 4.41%` Damodaran implied U.S. ERP, trailing-12-month adjusted payout (2026-11-01); valuation date `2026-11-09`; security `Alphabet Inc. Class A common stock, GOOGL, Nasdaq Global Select Market`; diluted shares `12,460.458 million`; excess assets `$295,128 million`; `L = 28.537810% = $126,118 million debt / $441,933 million operating invested capital`; schedules are USD millions except per-share amounts and percentages.

# Alphabet Inc. (GOOGL) — Model Stage

## Conventions and rate

`F` denotes a sourced fact, `D` a reproduced derived amount, and `J` a disclosed judgment. All values below are `D` unless marked otherwise.

The newest Treasury observation published before the valuation date was 4.86% in the November 6 row and 10-year column of the [U.S. Treasury, “Daily Treasury Par Yield Curve Rates”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), retrieved November 9, 2026, 14:18 CST. Damodaran’s latest monthly update was 4.41% on November 1 for the adjusted-payout TTM implied ERP in [“Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), retrieved at the same time.

Using full-precision decimal arithmetic:

`r = 0.0486 + 0.0441 = 0.0927`.

No beta, company spread, market quote, analyst target, or reverse DCF enters the rate or valuation.

Discount factors were built by repeated decimal multiplication rather than rounded table factors. Rate sensitivities use 8.27% and 10.27%.

## Starting financial position

### Operating balance sheet and financing share

September 30 operating invested capital is:

| Component | Amount |
|---|---:|
| Accounts receivable + inventory + other current assets | 109,567 F |
| Operating current liabilities, excluding $1,016 current debt | (133,485) D |
| Operating working capital | **(23,918) D** |
| PP&E + lease assets + goodwill + intangibles + other noncurrent assets | 491,959 D |
| Operating lease and other long-term operating liabilities | (26,108) D |
| **Operating invested capital** | **441,933 D** |
| Debt, current plus long-term carrying amount | 126,118 F |
| **`L`** | **28.537810% D** |

The balance-sheet inputs are from Alphabet’s [Q3 2026 Form 10-Q, consolidated balance sheet, p. 4, and debt Note 6, pp. 26–27](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved November 9, 2026, 14:18 CST.

`J:` The filing does not fully disaggregate operating from nonoperating amounts inside “other” current and noncurrent assets. Including those balances makes invested capital—and therefore `L`—uncertain. The same definition is nevertheless used consistently in every schedule.

For O1–O5, each period’s net borrowing equals `L × (capex − D&A + working-capital investment + other reinvestment)`. No scenario-specific lender evidence was sufficient to replace `L`. Interest is charged on opening debt at 4.0% in P1, rising to 5.0% by P6 and remaining there. This is supported by the filing’s outstanding effective-rate ranges, including 3.93%–6.57% on the 2026 U.S. notes and a 5.55% weighted coupon on the Q3 issuance; see Form 10-Q Note 6, pp. 26–27.

Debt is counted once: interest and net borrowing are in owner cash, so opening debt is not separately subtracted from the equity DCF. Excess investments are added once, and their interest and securities gains are excluded from forecast income.

### Excess assets and shares

The `$295,128 million` excess-asset amount is:

`$56,334 cash + $208,764 marketable securities − $75,200 restricted equity + $135,230 nonmarketable securities − $30,000 minimum operating cash`.

The first four amounts are `F`; minimum operating cash is `J`. The filing locators are the [Q3 2026 Form 10-Q, p. 4 and Notes 2–3, pp. 13–18](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm). Deducting all `$27,833 million` deferred-tax liabilities would reduce each going-concern value by `$2.23` per share, but the main values use the research-stage excess-asset amount as required.

The `12,460.458 million` diluted count equals October 21 common shares outstanding plus 112 million treasury-method dilution and the maximum contractual mandatory-preferred conversion. The filing reports 12,294 million common shares outstanding, 12,368 million Q3 diluted shares versus 12,256 million basic shares, and mandatory conversion by May 15, 2029 at specified conversion ranges. See [Form 10-Q cover page and Note 11, pp. 36–39](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm). Shares remain constant; there is no buyback accretion.

Preferred dividends are `$1,203.125 million` in P1 and P2, `$601.563 million` in P3, and zero thereafter. This applies the 6.25% rate to the offering liquidation preference until the May 2029 conversion. SBC remains inside operating expense and is not added back.

### Post-balance-sheet treatment

P1 begins November 9, 2026, so no receipt before that date is discounted as future cash. The September 30 balance sheet remains the required balance-sheet anchor. Alphabet’s November 5 €6 billion notes and Waymo’s post-quarter `$5 billion` secured loan are excluded from both starting debt and starting cash because their corresponding proceeds also arose after September 30 and their use before the valuation date is not disclosed. This avoids subtracting debt without adding its proceeds, but omits issuance costs, interim interest, foreign exchange, and any proceeds already spent—a limitation. The euro issuance is disclosed in Alphabet’s [November 5, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1652044/000119312526449835/d174184d8k.htm).

## Historical anchors

| Period | Operating margin | Capex/revenue | Depreciation/revenue | Broad WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2021 | 30.55% | 9.56% | 3.99% | 0.35% | 6.09% |
| 2022 | 26.46% | 11.13% | 4.76% | 1.00% | 6.89% |
| 2023 | 27.42% | 10.49% | 3.89% | 1.42% | 7.19% |
| 2024 | 32.11% | 15.01% | 4.37% | 1.71% | 6.51% |
| 2025 | 32.03% | 22.70% | 5.25% | (0.95%) | 6.73% |
| TTM | 33.32% | 33.92% | ≥5.94% | 6.47% | 6.45% |

These figures come from Alphabet’s comparative financial statements and SBC notes in the [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204424000022/goog-20231231.htm), [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204425000014/goog-20241231.htm), [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), and Q3 2026 10-Q. The TTM depreciation ratio is a known D&A floor.

| Period | Services revenue/margin | Cloud revenue/margin | Other Bets revenue/margin |
|---|---:|---:|---:|
| 2021 | 237,529 / 37.10% | 19,206 / (11.88%) | 753 / (537.98%) |
| 2022 | 253,528 / 32.62% | 26,280 / (7.31%) | 1,068 / (434.08%) |
| 2023 | 272,543 / 35.17% | 33,088 / 5.19% | 1,527 / (268.17%) |
| 2024 | 304,930 / 39.77% | 43,229 / 14.14% | 1,648 / (269.66%) |
| 2025 | 342,721 / 40.68% | 58,705 / 23.69% | 1,537 / (488.94%) |
| TTM | 376,341 / 42.36% | 93,169 / 34.18% | 1,535 / (623.00%) |

## Period 1 construction and comparison

Q3 annualized anchors are:

- Revenue: `127,577 × 4 = 510,308`.
- Adjusted operating margin: `(40,576 operating income + 1,000 EU-fine charge) / 127,577 = 32.59%`.
- Capex: `51,400 × 4 = 205,600`.
- D&A: `[(21,955 nine-month depreciation − 13,586 six-month depreciation) + (920 nine-month amortization − 545 six-month amortization)] × 4 = 34,976`.
- Tax: `5,887 / 32,355 = 18.20%`.

Sources are Alphabet’s [Q3 2026 10-Q, pp. 5, 9, 29 and 53–55](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) and [Q2 2026 10-Q, cash-flow statement and intangible Note 9](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000071/goog-20260630.htm).

P1 combines 52 days of a Q4-2026 annualized rate and 313 days of a 2027 annualized rate:

| Outcome | Q4 annualized revenue rate | 2027 annualized rate | P1 revenue | Change from Q3 run rate |
|---|---:|---:|---:|---:|
| O1 | 539,755 | 623,010 | 611,149 | 19.8% |
| O2 | 530,820 | 583,186 | 575,726 | 12.8% |
| O3 | 533,416 | 600,565 | 590,999 | 15.8% |
| O4 | 510,606 | 547,270 | 542,047 | 6.2% |
| O5 | 530,882 | 611,660 | 600,152 | 17.6% |

Alphabet provided no numerical revenue, margin, D&A, or tax guidance. It maintained 2026 capex guidance of `$195–$205 billion`, said 2027 capex would increase significantly, forecast higher depreciation and energy costs, a near-term Cloud margin headwind from third-party capacity, and a meaningful 2027 TPU revenue ramp. Cloud backlog was `$561 billion`, with just over 55% expected to be recognized within 24 months. [Alphabet, Q3 2026 earnings call, CFO outlook and Cloud remarks](https://abc.xyz/investor/events/event-details/default.aspx), retrieved November 9, 2026, 14:18 CST.

### O1 period 1

| Line | O1 forecast | Guidance | Q3 annualized run rate | Management target/contract |
|---|---:|---|---:|---|
| Revenue | 611,149 | No numeric guidance | 510,308 | Cloud backlog and TPU 2027 ramp |
| Operating margin | 31.0% | No numeric guidance; depreciation/energy headwind | 32.59% | Third-party Cloud capacity is a near-term headwind |
| Capex | 213,902 | 2026: 195,000–205,000; 2027 rises significantly | 205,600 | Infrastructure commitments support continued build |
| D&A | 42,780 | No number; expected to rise | 34,976 | Capacity placed in service raises depreciation |
| Tax rate | 19.0% | No numeric guidance | 18.20% | None |

### O2 period 1

| Line | O2 forecast | Guidance | Q3 annualized run rate | Management target/contract |
|---|---:|---|---:|---|
| Revenue | 575,726 | No numeric guidance | 510,308 | Backlog conversion and TPU ramp offset Search weakness |
| Operating margin | 29.8% | No numeric guidance | 32.59% | Search restructuring and third-party compute |
| Capex | 201,504 | 2026: 195,000–205,000; 2027 rises significantly | 205,600 | Cloud transition remains infrastructure-intensive |
| D&A | 40,301 | No number; expected to rise | 34,976 | Prior capex enters service |
| Tax rate | 19.0% | No numeric guidance | 18.20% | None |

### O3 period 1

| Line | O3 forecast | Guidance | Q3 annualized run rate | Management target/contract |
|---|---:|---|---:|---|
| Revenue | 590,999 | No numeric guidance | 510,308 | Signed demand converts, including lower-return hardware |
| Operating margin | 28.4% | No numeric guidance | 32.59% | Hardware, third-party capacity and depreciation pressure |
| Capex | 224,579 | 2026: 195,000–205,000; 2027 rises significantly | 205,600 | Overbuild mechanism and fixed commitments |
| D&A | 41,370 | No number; expected to rise | 34,976 | Prior construction enters service |
| Tax rate | 19.0% | No numeric guidance | 18.20% | None |

### O4 period 1

| Line | O4 forecast | Guidance | Q3 annualized run rate | Management target/contract |
|---|---:|---|---:|---|
| Revenue | 542,047 | No numeric guidance | 510,308 | Existing backlog partly offsets simultaneous erosion |
| Operating margin | 22.3% | No numeric guidance | 32.59% | Search substitution and weak capacity utilization |
| Capex | 189,716 | 2026: 195,000–205,000 | 205,600 | Commitments prevent immediate full withdrawal |
| D&A | 37,943 | No number; expected to rise | 34,976 | Existing assets continue depreciating |
| Tax rate | 19.0% | No numeric guidance | 18.20% | None |

### O5 period 1

| Line | O5 forecast | Guidance | Q3 annualized run rate | Management target/contract |
|---|---:|---|---:|---|
| Revenue | 600,152 | No numeric guidance | 510,308 | Backlog converts before the modeled P3 separation |
| Operating margin | 28.8% | No numeric guidance | 32.59% | Compliance and preparation costs |
| Capex | 210,053 | 2026: 195,000–205,000; 2027 rises significantly | 205,600 | Successor capacity remains under construction |
| D&A | 42,011 | No number; expected to rise | 34,976 | Prior capex enters service |
| Tax rate | 19.0% | No numeric guidance | 18.20% | None |

### O6 period 1

| Line | O6 mechanism | Guidance/run-rate comparison |
|---|---:|---|
| Revenue | 380,000 | Management targets cease to describe the representative distress mechanism |
| Operating margin | N/M | Restructuring receipts and claims replace a going-concern income schedule |
| Capex | 150,000 | Commitments continue before insolvency |
| D&A | 35,000 | Approximate Q3 run rate |
| Tax rate | 0.0% | Losses produce no modeled cash tax |

The greater-than-10% revenue deviations in O1, O2, O3 and O5 are supported within those outcomes by the `$561 billion` Cloud backlog, 55% two-year conversion indication, and 2027 TPU ramp. They remain judgments because backlog includes hardware and contracts with termination or related-party features.

O1, O3 and O5 capex exceed the `$200 billion` guidance midpoint by more than 2% because most of P1 occurs in 2027, when management explicitly expects a significant increase. O3 is highest because overbuilding is its causal mechanism. O1, O2, O3 and O5 D&A exceed the run rate by more than 10% because P1 follows a TTM capex rate of 33.9%, and Alphabet said depreciation growth would rise as capacity enters service.

O3, O4 and O5 margins are more than 10% below the adjusted Q3 run rate because their mechanisms respectively assume low-return hardware/overcapacity, simultaneous Search and Cloud erosion, and duplicated/separation overhead. O6 is not compared as a going concern.

## Assumption register

| ID | Definition and units | Period/value | Outcomes | Evidence | Principal uncertainty |
|---|---|---|---|---|---|
| A1 | Q3 annualized segment revenue, USDm | Search 253,400; other Services 131,808; Cloud 122,836; Other Bets 1,488 | O1–O5 | Q3 10-Q revenue table, p. 49 | Q3 hardware mix and seasonality |
| A2 | P1 timing | 52/365 Q4-2026 rate + 313/365 2027 rate | O1–O5 | Valuation date and Q3 filing | Quarterly seasonality is approximated by annualized rates |
| A3 | O1 segment growth, P1 driver then P2–P10 | Search 8%,11%,10%,9%,8%,7%,6%,5%,4%,3.5%; other Services 10%,14%,13%,12%,11%,10%,9%,8%,7%,5.5%; Cloud 35%,38%,34%,28%,23%,19%,17%,15%,15%,7% | O1 | Q3 Search growth, Cloud backlog, AI/TPU demand | AI monetization and hardware/service mix |
| A4 | O2 segment growth | Search 0%,0%,−5%,−8%,−7%,−5%,−3%,−2%,−1%,0%; other Services 8%,10%,8%,6%,5%,4%,4%,3%,3%,3%; Cloud 30%,35%,30%,24%,20%,18%,16%,15%,15%,7% | O2 | Same demand evidence; Search remedy and substitution risks | Whether Cloud can replace Services economics |
| A5 | O3 segment growth | Search 7%,9%,8%,7%,6%,5%,4%,3.5%,3%,2.5%; other Services 8%,10%,8%,7%,6%,5%,4%,3.5%,3%,2.5%; Cloud 28%,25%,20%,14%,10%,8%,7%,6%,5%,4% | O3 | Search remains durable; commitments and hardware sales grow | Utilization and TPU-system margin |
| A6 | O4 segment growth | Search −3%,−7%,−10%,−12%,−10%,−8%,−6%,−4%,−3%,−2%; other Services 4%,2%,0%,−2%,−2%,−1%,0%,1%,2%,2%; Cloud 30%,15%,5%,−3%,−5%,−3%,0%,2%,3%,3% | O4 | Search data/distribution remedies and competing agents; fixed capacity | Severity and timing are judgments |
| A7 | O5 mechanism | Binding separation at P3; Services, Cloud and Other successors valued in aggregate | O5 | Current U.S. remedies are behavioral, but structural authority exists; [DOJ Google case record](https://www.justice.gov/atr/case/us-and-plaintiff-states-v-google-llc) | No present separation order; timing, perimeter and liabilities are judgments |
| A8 | Services and Cloud margins | Exact annual margins shown in schedules | O1–O5 | Five-year segment history and Q3 margins | Cloud hardware/service mix and allocated infrastructure costs |
| A9 | Alphabet-level costs/revenue, P1–P10 | O1 6.0%→2.6%; O2 6.2%→3.1%; O3 6.5%→4.2%; O4 8.0%→4.8%; O5 6.5%,6.5%,10.0%,9.0%→3.6% | O1–O5 | Q3 Alphabet-level loss was $7,655; shared AI R&D is unallocated | Future allocation and duplicated overhead |
| A10 | Capex/revenue, P1–P10 | O1 35.0%→18.0%; O2 35.0%→17.0%; O3 38.0%→21.0%; O4 35.0%→15.0%; O5 35.0%→17.0% | O1–O5 | 2021–TTM history, 2026 guidance, 2027 increase, commitments | Maintenance/growth split and utilization |
| A11 | D&A/revenue, P1–P10 | O1/O2 7.0% rising to 15.5%, ending 14.5%; O3 7.0%→16.0%→15.0%; O4 7.0%→14.5%→12.0%; O5 7.0%→15.0%→13.5% | O1–O5 | Q3 asset mix: about 65% servers/networking and 35% data centers; management depreciation outlook | Asset lives, timing in service and obsolescence |
| A12 | WC investment/revenue | O1 2.5%→0.5%; O2 3.0%→0.7%; O3 2.5%→0.6%; O4 2.0% to temporary releases then 0.5%; O5 2.5%→0.7% | O1–O5 | TTM broad WC investment 6.47%; TPU inventory build | Hardware inventory turns and customer deposits |
| A13 | Other reinvestment/revenue | 0.5% O1–O3/O5; 0.3% O4 | O1–O5 | Operating-asset growth not captured by PP&E or WC | Excludes discrete future acquisitions |
| A14 | Tax rate | 19% P1–P2, 20% P3–P5, 21% P6 onward | O1–O5 | Q3 18.2%; 9M 19.0%; global minimum-tax disclosure | Geographic mix and law changes |
| A15 | Interest rate on opening debt | 4.0%,4.2%,4.4%,4.6%,4.8%, then 5.0% | O1–O5 | Filing coupons/effective rates and refinancing maturities | Capitalized interest and currency mix |
| A16 | Terminal growth | O1/O2 3.5%; O3/O5 3.0%; O4 2.0% | As stated | CBO projects 2035–2036 nominal GDP growth near 3.8% and a two-thirds 2036 range of 2.7%–5.1%; [CBO, 2026–2036 Outlook, Appendix D](https://www.cbo.gov/publication/62105) | Long-run technology and inflation |
| A17 | Inflation for real partition tests | 2.4%,2.2%,2.1%, then 2.0% | All | CBO 2026 economic baseline | Actual CPI |
| A18 | Owner funding | Equity owners fund `(1−L)` of net investment at `r`; no share-count change | O1–O5 | Policy convention | Alphabet issued equity in 2026, so actual future dilution may differ |
| A19 | O6 recovery | P3 insolvency; common recovery zero | O6 | Commitments and operating tail risk versus substantial liquidity | Timing and zero recovery are judgments, not current facts |

Acquisitions and common dividends are not separate forecast lines. Future acquisition needs would reduce owner cash if they are necessary to achieve the revenue paths. The model’s 0.3%–0.5% other-reinvestment allowance is not a substitute for another Wiz-sized purchase. Alphabet’s 2026 equity issuance and enormous contractual commitments show that fixed-share owner funding is a valuation convention rather than a forecast that the company will never issue shares.

## O1 AI Expansion — 42.0%

Search data and owned distribution preserve commercial intent; Cloud backlog, hosted services, security and TPU demand convert with adequate utilization. Value is `$372.25` per share, or `$334.52` with net borrowing set to zero.

### Income schedule

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| End date | 2027-11-09 | 2028-11-09 | 2029-11-09 | 2030-11-09 | 2031-11-09 | 2032-11-09 | 2033-11-09 | 2034-11-09 | 2035-11-09 | 2036-11-09 |
| Search & other ads revenue | 281,615 | 312,593 | 343,852 | 374,799 | 404,783 | 433,118 | 459,105 | 482,060 | 501,342 | 518,889 |
| Other Services revenue | 148,835 | 169,672 | 191,730 | 214,737 | 238,358 | 262,194 | 285,792 | 308,655 | 330,261 | 348,425 |
| Cloud revenue | 178,868 | 246,838 | 330,763 | 423,376 | 520,753 | 619,696 | 725,044 | 833,801 | 958,871 | 1,025,992 |
| Other Bets revenue | 1,830 | 2,288 | 2,746 | 3,157 | 3,536 | 3,890 | 4,201 | 4,453 | 4,676 | 4,863 |
| Total revenue | 611,149 | 731,391 | 869,090 | 1,016,070 | 1,167,431 | 1,318,898 | 1,474,142 | 1,628,969 | 1,795,150 | 1,898,170 |
| Services margin | 41.0% | 41.5% | 42.0% | 42.5% | 43.0% | 43.3% | 43.5% | 43.2% | 43.0% | 42.8% |
| Cloud margin | 32.0% | 31.0% | 32.0% | 33.0% | 34.0% | 35.0% | 35.0% | 34.0% | 33.0% | 32.0% |
| Operating income | 189,732 | 228,107 | 278,687 | 336,760 | 399,871 | 465,512 | 527,889 | 575,767 | 623,753 | 650,419 |
| Operating margin | 31.0% | 31.2% | 32.1% | 33.1% | 34.3% | 35.3% | 35.8% | 35.3% | 34.7% | 34.3% |
| Interest on opening debt | 5,045 | 7,568 | 10,408 | 13,448 | 16,566 | 19,671 | 21,798 | 23,628 | 25,162 | 26,571 |
| Cash tax | 35,091 | 41,902 | 53,656 | 64,662 | 76,661 | 93,626 | 106,279 | 115,949 | 125,704 | 131,008 |
| Net income to common | 148,394 | 177,433 | 214,021 | 258,650 | 306,644 | 352,214 | 399,812 | 436,190 | 472,887 | 492,840 |

### Owner-cash bridge and operating balance sheet

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Net income to common | 148,394 | 177,433 | 214,021 | 258,650 | 306,644 | 352,214 | 399,812 | 436,190 | 472,887 | 492,840 |
| + D&A | 42,780 | 62,168 | 91,254 | 127,009 | 163,440 | 197,835 | 228,492 | 252,490 | 269,273 | 275,235 |
| − Capex | 213,902 | 241,359 | 269,418 | 294,660 | 315,206 | 329,724 | 339,053 | 342,084 | 350,054 | 341,671 |
| − Working-capital investment | 15,279 | 14,628 | 13,036 | 12,193 | 11,674 | 10,551 | 10,319 | 9,774 | 8,976 | 9,491 |
| − Other reinvestment | 3,056 | 3,657 | 4,345 | 5,080 | 5,837 | 6,594 | 7,371 | 8,145 | 8,976 | 9,491 |
| = Net investment | 189,456 | 197,476 | 195,545 | 184,925 | 169,277 | 149,035 | 128,250 | 107,512 | 98,733 | 85,418 |
| + Net borrowing | 54,067 | 56,355 | 55,804 | 52,773 | 48,308 | 42,531 | 36,600 | 30,682 | 28,176 | 24,376 |
| = Owner cash | 13,004 | 36,313 | 74,281 | 126,498 | 185,675 | 245,710 | 308,161 | 359,359 | 402,330 | 431,799 |
| Owner-cash margin | 2.1% | 5.0% | 8.5% | 12.4% | 15.9% | 18.6% | 20.9% | 22.1% | 22.4% | 22.7% |
| Ending debt | 180,185 | 236,540 | 292,344 | 345,118 | 393,426 | 435,957 | 472,557 | 503,239 | 531,415 | 555,791 |
| Ending invested capital | 631,389 | 828,865 | 1,024,410 | 1,209,335 | 1,378,612 | 1,527,648 | 1,655,898 | 1,763,410 | 1,862,143 | 1,947,561 |
| Ending operating equity | 451,205 | 592,325 | 732,066 | 864,217 | 985,187 | 1,091,691 | 1,183,341 | 1,260,172 | 1,330,729 | 1,391,770 |
| Balance check | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Discount factor | 0.9152 | 0.8375 | 0.7665 | 0.7014 | 0.6419 | 0.5875 | 0.5376 | 0.4920 | 0.4503 | 0.4121 |
| PV owner cash | 11,901 | 30,413 | 56,934 | 88,732 | 119,192 | 144,350 | 165,680 | 176,816 | 181,165 | 177,939 |

### Partition tests

| Period | Distress | Separation | Search revenue | Rolling real Search CAGR | Services margin | Cloud revenue | Rolling real Cloud CAGR | Cloud margin | Owner-cash margin | Net borrowing/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 0 | 0 | 281,615 | N/M | 41.0% | 178,868 | N/M | 32.0% | 2.1% | 8.8% |
| P2 | 0 | 0 | 312,593 | N/M | 41.5% | 246,838 | N/M | 31.0% | 5.0% | 7.7% |
| P3 | 0 | 0 | 343,852 | N/M | 42.0% | 330,763 | N/M | 32.0% | 8.5% | 6.4% |
| P4 | 0 | 0 | 374,799 | 7.7% | 42.5% | 423,376 | 30.5% | 33.0% | 12.4% | 5.2% |
| P5 | 0 | 0 | 404,783 | 6.8% | 43.0% | 520,753 | 25.7% | 34.0% | 15.9% | 4.1% |
| P6 | 0 | 0 | 433,118 | 5.9% | 43.3% | 619,696 | 20.9% | 35.0% | 18.6% | 3.2% |
| P7 | 0 | 0 | 459,105 | 4.9% | 43.5% | 725,044 | 17.3% | 35.0% | 20.9% | 2.5% |
| P8 | 0 | 0 | 482,060 | 3.9% | 43.2% | 833,801 | 14.7% | 34.0% | 22.1% | 1.9% |
| P9 | 0 | 0 | 501,342 | 2.9% | 43.0% | 958,871 | 13.4% | 33.0% | 22.4% | 1.6% |
| P10 | 0 | 0 | 518,889 | 2.1% | 42.8% | 1,025,992 | 10.1% | 32.0% | 22.7% | 1.3% |

| Definitive P10 test | Threshold | Value | Pass |
|---|---:|---:|---:|
| Real Search CAGR | ≥0.0% | 2.1% | 1 |
| Average Services margin | ≥30.0% | 43.0% | 1 |
| Real Cloud CAGR | ≥10.0% | 10.1% | 1 |
| Average Cloud margin | ≥20.0% | 33.0% | 1 |
| Average owner-cash margin | ≥12.0% | 22.4% | 1 |
| Average net borrowing/revenue | ≤2.0% | 1.6% | 1 |
| Search-retention combined | Both tests | — | **1** |
| AI-capital-productivity combined | All four tests | — | **1** |

### Terminal value and sensitivities

| Item | Amount |
|---|---:|
| Terminal growth | 3.5% |
| Terminal revenue | 1,964,606 |
| Terminal operating margin | 34.3% |
| Terminal D&A / capex | 284,868 / 353,629 |
| Terminal WC / other reinvestment | 9,823 / 9,823 |
| Terminal net investment | 88,407 |
| Terminal reinvestment rate | 16.6% |
| RONIC: `g / reinvestment rate` | 21.1% |
| RONIC: change in NOPAT/change in IC | 20.3% |
| P10 NOPAT/ending IC | 26.4% |
| PV explicit owner cash / terminal | 1,153,123 / 3,190,176 |
| Excess assets / equity value | 295,128 / 4,638,428 |
| **Per share** | **$372.25** |
| Net borrowing = 0 | $334.52 |
| `r − 100 bp` / `r + 100 bp` | $461.90 / $309.75 |
| P6 ratios held through P10 | $345.63 |

The 21.1% terminal RONIC exceeds `r`; it rests on the research-stage structural Search data/index advantage, owned distribution, YouTube network effects, GCP/Workspace switching costs and hyperscale efficient scale. It does not rely on one-year default-placement contracts or the eroding ad-stack barrier.

## O2 Cloud Transition — 18.0%

Search commercial discovery erodes, but Cloud, Workspace, security and TPU economics become the principal cash engine. Value is `$209.57`, or `$184.51` without net borrowing.

### Income schedule

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Search & other ads revenue | 255,934 | 255,934 | 243,137 | 223,686 | 208,028 | 197,627 | 191,698 | 187,864 | 185,985 | 185,985 |
| Other Services revenue | 145,076 | 159,583 | 172,350 | 182,691 | 191,826 | 199,499 | 207,479 | 213,703 | 220,114 | 226,718 |
| Cloud revenue | 172,969 | 233,508 | 303,561 | 376,416 | 451,699 | 533,005 | 618,285 | 711,028 | 817,682 | 874,920 |
| Other Bets revenue | 1,747 | 2,096 | 2,473 | 2,844 | 3,185 | 3,504 | 3,784 | 4,011 | 4,212 | 4,380 |
| Total revenue | 575,726 | 651,122 | 721,522 | 785,637 | 854,738 | 933,634 | 1,021,246 | 1,116,607 | 1,227,994 | 1,292,004 |
| Services margin | 40.0% | 38.0% | 35.0% | 32.0% | 30.0% | 29.0% | 29.0% | 29.5% | 30.0% | 30.5% |
| Cloud margin | 31.0% | 30.0% | 31.0% | 32.0% | 33.0% | 34.0% | 34.0% | 33.0% | 32.0% | 31.0% |
| Operating income | 171,343 | 182,594 | 192,957 | 205,374 | 225,659 | 255,073 | 286,036 | 313,619 | 342,964 | 357,267 |
| Operating margin | 29.8% | 28.0% | 26.7% | 26.1% | 26.4% | 27.3% | 28.0% | 28.1% | 27.9% | 27.7% |
| Interest | 5,045 | 7,471 | 10,075 | 12,616 | 14,941 | 16,990 | 18,123 | 18,982 | 19,747 | 20,483 |
| Cash tax | 31,597 | 33,273 | 36,576 | 38,552 | 42,144 | 49,997 | 56,262 | 61,874 | 67,876 | 70,725 |
| Net income to common | 133,499 | 140,647 | 145,704 | 154,206 | 168,574 | 188,085 | 211,651 | 232,763 | 255,342 | 266,059 |

### Owner-cash bridge and operating balance sheet

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Net income to common | 133,499 | 140,647 | 145,704 | 154,206 | 168,574 | 188,085 | 211,651 | 232,763 | 255,342 | 266,059 |
| + D&A | 40,301 | 55,345 | 75,760 | 98,205 | 119,663 | 140,045 | 158,293 | 173,074 | 184,199 | 187,341 |
| − Capex | 201,504 | 214,870 | 216,456 | 212,122 | 205,137 | 205,400 | 204,249 | 212,155 | 221,039 | 219,641 |
| − WC investment | 17,272 | 16,278 | 14,430 | 11,785 | 10,257 | 9,336 | 9,191 | 8,933 | 8,596 | 9,044 |
| − Other reinvestment | 2,879 | 3,256 | 3,608 | 3,928 | 4,274 | 4,668 | 5,106 | 5,583 | 6,140 | 6,460 |
| = Net investment | 181,354 | 179,059 | 158,735 | 129,630 | 100,004 | 79,359 | 60,254 | 53,597 | 51,576 | 47,804 |
| + Net borrowing | 51,754 | 51,099 | 45,299 | 36,994 | 28,539 | 22,647 | 17,195 | 15,295 | 14,719 | 13,642 |
| = Owner cash | 3,899 | 12,688 | 32,269 | 61,570 | 97,109 | 131,374 | 168,593 | 194,461 | 218,485 | 231,897 |
| Owner-cash margin | 0.7% | 1.9% | 4.5% | 7.8% | 11.4% | 14.1% | 16.5% | 17.4% | 17.8% | 17.9% |
| Ending debt | 177,872 | 228,972 | 274,271 | 311,265 | 339,804 | 362,451 | 379,646 | 394,942 | 409,660 | 423,302 |
| Ending invested capital | 623,287 | 802,345 | 961,080 | 1,090,710 | 1,190,714 | 1,270,073 | 1,330,327 | 1,383,924 | 1,435,500 | 1,483,304 |
| Ending operating equity | 445,414 | 573,373 | 686,809 | 779,445 | 850,911 | 907,622 | 950,681 | 988,982 | 1,025,840 | 1,060,001 |
| Balance check | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| PV owner cash | 3,569 | 10,626 | 24,733 | 43,188 | 62,338 | 77,180 | 90,643 | 95,681 | 98,381 | 95,562 |

### Partition tests

| Period | Distress | Separation | Search revenue | Real Search CAGR | Services margin | Cloud revenue | Real Cloud CAGR | Cloud margin | Owner-cash margin | Borrowing/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 0 | 0 | 255,934 | N/M | 40.0% | 172,969 | N/M | 31.0% | 0.7% | 9.0% |
| P2 | 0 | 0 | 255,934 | N/M | 38.0% | 233,508 | N/M | 30.0% | 1.9% | 7.8% |
| P3 | 0 | 0 | 243,137 | N/M | 35.0% | 303,561 | N/M | 31.0% | 4.5% | 6.3% |
| P4 | 0 | 0 | 223,686 | (6.4%) | 32.0% | 376,416 | 26.9% | 32.0% | 7.8% | 4.7% |
| P5 | 0 | 0 | 208,028 | (8.5%) | 30.0% | 451,699 | 22.1% | 33.0% | 11.4% | 3.3% |
| P6 | 0 | 0 | 197,627 | (8.5%) | 29.0% | 533,005 | 18.3% | 34.0% | 14.1% | 2.4% |
| P7 | 0 | 0 | 191,698 | (6.9%) | 29.0% | 618,285 | 15.7% | 34.0% | 16.5% | 1.7% |
| P8 | 0 | 0 | 187,864 | (5.2%) | 29.5% | 711,028 | 14.0% | 33.0% | 17.4% | 1.4% |
| P9 | 0 | 0 | 185,985 | (3.9%) | 30.0% | 817,682 | 13.1% | 32.0% | 17.8% | 1.2% |
| P10 | 0 | 0 | 185,985 | (2.9%) | 30.5% | 874,920 | 10.1% | 31.0% | 17.9% | 1.1% |

| Definitive P10 test | Threshold | Value | Pass |
|---|---:|---:|---:|
| Real Search CAGR | ≥0.0% | (2.9%) | 0 |
| Average Services margin | ≥30.0% | 30.0% | 1 |
| Real Cloud CAGR | ≥10.0% | 10.1% | 1 |
| Average Cloud margin | ≥20.0% | 32.0% | 1 |
| Average owner-cash margin | ≥12.0% | 17.7% | 1 |
| Average borrowing/revenue | ≤2.0% | 1.2% | 1 |
| Search-retention combined | Both tests | — | **0** |
| Capital-productivity combined | All four tests | — | **1** |

### Terminal value and sensitivities

| Item | Amount |
|---|---:|
| Terminal growth / revenue | 3.5% / 1,337,224 |
| Terminal operating margin | 27.7% |
| D&A / capex | 193,897 / 227,328 |
| WC / other reinvestment | 9,361 / 6,686 |
| Net investment / reinvestment rate | 49,477 / 16.9% |
| RONIC, two methods | 20.7% / 20.0% |
| P10 NOPAT/ending IC | 19.0% |
| PV explicit / terminal | 601,901 / 1,714,353 |
| Excess assets / equity value | 295,128 / 2,611,382 |
| **Per share** | **$209.57** |
| Net borrowing = 0 | $184.51 |
| `r −/+ 100 bp` | $257.72 / $176.01 |
| P6 ratios held P7–P10 | $194.24 |

The terminal excess return is supported only by the structural GCP/Workspace switching costs and hyperscale efficient scale that remain after Search erosion.

## O3 Costly Defense — 25.0%

Search remains commercially durable, but hardware mix, overcapacity, depreciation and fixed commitments prevent productive AI-capital returns. Value is `$87.25`, or `$50.44` without net borrowing.

### Income schedule

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Search revenue | 276,669 | 301,570 | 325,695 | 348,494 | 369,403 | 387,874 | 403,388 | 417,507 | 430,032 | 440,783 |
| Other Services | 145,076 | 159,583 | 172,350 | 184,415 | 195,480 | 205,254 | 213,464 | 220,935 | 227,563 | 233,252 |
| Cloud | 167,563 | 209,454 | 251,345 | 286,533 | 315,186 | 340,401 | 364,229 | 386,083 | 405,387 | 421,603 |
| Other Bets | 1,690 | 1,944 | 2,177 | 2,395 | 2,586 | 2,742 | 2,879 | 2,994 | 3,084 | 3,145 |
| Total revenue | 590,999 | 672,551 | 751,567 | 821,836 | 882,656 | 936,270 | 983,960 | 1,027,519 | 1,066,066 | 1,098,783 |
| Services margin | 40.0% | 39.5% | 39.0% | 38.5% | 38.0% | 37.0% | 36.0% | 35.0% | 34.0% | 33.0% |
| Cloud margin | 27.0% | 23.0% | 20.0% | 17.0% | 15.0% | 14.0% | 13.0% | 12.0% | 11.0% | 10.0% |
| Operating income | 167,919 | 178,838 | 191,792 | 201,495 | 209,569 | 214,816 | 217,868 | 219,525 | 219,418 | 217,499 |
| Operating margin | 28.4% | 26.6% | 25.5% | 24.5% | 23.7% | 22.9% | 22.1% | 21.4% | 20.6% | 19.8% |
| Interest | 5,045 | 7,705 | 10,775 | 14,076 | 17,503 | 20,902 | 23,307 | 25,174 | 26,523 | 27,755 |
| Cash tax | 30,946 | 32,515 | 36,204 | 37,484 | 38,413 | 40,722 | 40,858 | 40,814 | 40,508 | 39,846 |
| Net income to common | 130,725 | 137,415 | 144,213 | 149,935 | 153,653 | 153,192 | 153,704 | 153,537 | 152,387 | 149,898 |

### Owner-cash bridge and operating balance sheet

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Net income to common | 130,725 | 137,415 | 144,213 | 149,935 | 153,653 | 153,192 | 153,704 | 153,537 | 152,387 | 149,898 |
| + D&A | 41,370 | 60,530 | 82,672 | 106,839 | 127,985 | 145,122 | 157,434 | 164,403 | 165,240 | 164,817 |
| − Capex | 224,579 | 255,569 | 278,080 | 295,861 | 300,103 | 299,606 | 275,509 | 246,605 | 239,865 | 230,744 |
| − WC investment | 14,775 | 16,814 | 15,031 | 12,328 | 10,592 | 9,363 | 7,872 | 7,193 | 6,396 | 6,593 |
| − Other reinvestment | 2,955 | 3,363 | 3,758 | 4,109 | 4,413 | 4,681 | 4,920 | 5,138 | 5,330 | 5,494 |
| = Net investment | 200,940 | 215,216 | 214,197 | 205,459 | 187,123 | 168,529 | 130,867 | 94,532 | 86,351 | 78,014 |
| + Net borrowing | 57,344 | 61,418 | 61,127 | 58,634 | 53,401 | 48,094 | 37,346 | 26,977 | 24,643 | 22,263 |
| = Owner cash | (12,871) | (16,384) | (8,857) | 3,109 | 19,931 | 32,758 | 60,183 | 85,983 | 90,678 | 94,148 |
| Owner-cash margin | (2.2%) | (2.4%) | (1.2%) | 0.4% | 2.3% | 3.5% | 6.1% | 8.4% | 8.5% | 8.6% |
| Ending debt | 183,462 | 244,880 | 306,007 | 364,640 | 418,041 | 466,135 | 503,482 | 530,459 | 555,102 | 577,365 |
| Ending invested capital | 642,873 | 858,089 | 1,072,285 | 1,277,744 | 1,464,867 | 1,633,396 | 1,764,263 | 1,858,794 | 1,945,146 | 2,023,159 |
| Ending operating equity | 459,411 | 613,209 | 766,279 | 913,104 | 1,046,826 | 1,167,261 | 1,260,781 | 1,328,335 | 1,390,044 | 1,445,794 |
| Balance check | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| PV owner cash | (11,779) | (13,722) | (6,789) | 2,181 | 12,794 | 19,245 | 32,357 | 42,306 | 40,831 | 38,797 |

### Partition tests

| Period | Distress | Separation | Search revenue | Real Search CAGR | Services margin | Cloud revenue | Real Cloud CAGR | Cloud margin | Owner margin | Borrowing/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 0 | 0 | 276,669 | N/M | 40.0% | 167,563 | N/M | 27.0% | (2.2%) | 9.7% |
| P2 | 0 | 0 | 301,570 | N/M | 39.5% | 209,454 | N/M | 23.0% | (2.4%) | 9.1% |
| P3 | 0 | 0 | 325,695 | N/M | 39.0% | 251,345 | N/M | 20.0% | (1.2%) | 8.1% |
| P4 | 0 | 0 | 348,494 | 5.8% | 38.5% | 286,533 | 17.1% | 17.0% | 0.4% | 7.1% |
| P5 | 0 | 0 | 369,403 | 4.9% | 38.0% | 315,186 | 12.3% | 15.0% | 2.3% | 6.1% |
| P6 | 0 | 0 | 387,874 | 3.9% | 37.0% | 340,401 | 8.5% | 14.0% | 3.5% | 5.1% |
| P7 | 0 | 0 | 403,388 | 2.9% | 36.0% | 364,229 | 6.2% | 13.0% | 6.1% | 3.8% |
| P8 | 0 | 0 | 417,507 | 2.1% | 35.0% | 386,083 | 4.9% | 12.0% | 8.4% | 2.6% |
| P9 | 0 | 0 | 430,032 | 1.5% | 34.0% | 405,387 | 3.9% | 11.0% | 8.5% | 2.3% |
| P10 | 0 | 0 | 440,783 | 1.0% | 33.0% | 421,603 | 2.9% | 10.0% | 8.6% | 2.0% |

P10 Search passes both tests. Cloud CAGR, Cloud margin, owner margin and borrowing each fail the capital-productivity test; combined flags are Search `1`, capital `0`.

### Terminal value and sensitivities

| Item | Amount |
|---|---:|
| Terminal growth / revenue | 3.0% / 1,131,747 |
| Operating margin | 19.8% |
| D&A / capex | 169,762 / 237,667 |
| WC / other reinvestment | 6,790 / 5,659 |
| Net investment / reinvestment rate | 80,354 / 45.4% |
| RONIC, two methods | 6.6% / 6.4% |
| P10 NOPAT/ending IC | 8.5% |
| PV explicit / terminal | 156,223 / 635,882 |
| Excess assets / equity value | 295,128 / 1,087,232 |
| **Per share** | **$87.25** |
| Net borrowing = 0 | $50.44 |
| `r −/+ 100 bp` | $103.90 / $75.38 |
| P6 ratios held P7–P10 | $45.26 |

RONIC remains below `r`; no terminal excess-return moat is assumed.

## O4 Dual Erosion — 12.0%

Search substitution/remedies and weak Cloud utilization occur together. Value is `$15.03`; with net borrowing set to zero, the unfloored value is negative and the common-equity floor produces `$0`.

### Income and owner-cash schedule

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Search revenue | 241,943 | 225,007 | 202,507 | 178,206 | 160,385 | 147,554 | 138,701 | 133,153 | 129,159 | 126,575 |
| Other Services | 136,329 | 139,056 | 139,056 | 136,275 | 133,549 | 132,214 | 132,214 | 133,536 | 136,207 | 138,931 |
| Cloud | 162,159 | 186,482 | 195,807 | 189,932 | 180,436 | 175,023 | 175,023 | 178,523 | 183,879 | 189,395 |
| Other Bets | 1,616 | 1,696 | 1,696 | 1,612 | 1,531 | 1,485 | 1,485 | 1,515 | 1,545 | 1,576 |
| Total revenue | 542,047 | 552,242 | 539,065 | 506,024 | 475,901 | 456,276 | 447,423 | 446,727 | 450,789 | 456,477 |
| Services / Cloud margin | 37% / 20% | 33% / 12% | 28% / 5% | 24% / 0% | 21% / (5%) | 20% / (3%) | 20% / 0% | 21% / 3% | 22% / 5% | 23% / 7% |
| Operating income | 120,951 | 89,857 | 57,364 | 33,607 | 16,412 | 18,871 | 25,862 | 35,101 | 42,717 | 50,837 |
| Operating margin | 22.3% | 16.3% | 10.6% | 6.6% | 3.4% | 4.1% | 5.8% | 7.9% | 9.5% | 11.1% |
| Net income to common | 92,681 | 65,696 | 37,742 | 17,732 | 2,536 | 3,163 | 7,976 | 14,765 | 20,495 | 26,666 |
| D&A | 37,943 | 49,702 | 59,297 | 65,783 | 66,626 | 66,160 | 64,876 | 62,542 | 58,603 | 54,777 |
| Capex | 189,716 | 187,762 | 177,892 | 161,928 | 142,770 | 127,757 | 107,381 | 84,878 | 76,634 | 68,472 |
| WC investment | 10,841 | 5,522 | 0 | (2,530) | (2,380) | 0 | 1,342 | 1,787 | 2,254 | 2,282 |
| Other reinvestment | 1,626 | 1,657 | 1,617 | 1,518 | 1,428 | 1,369 | 1,342 | 1,340 | 1,352 | 1,369 |
| Net investment | 164,240 | 145,240 | 120,212 | 95,133 | 75,192 | 62,966 | 45,190 | 25,463 | 21,638 | 17,346 |
| Net borrowing | 46,871 | 41,448 | 34,306 | 27,149 | 21,458 | 17,969 | 12,896 | 7,267 | 6,175 | 4,950 |
| **Owner cash** | **(24,689)** | **(38,095)** | **(48,164)** | **(50,252)** | **(51,198)** | **(41,834)** | **(24,318)** | **(3,431)** | **5,032** | **14,270** |
| Owner-cash margin | (4.6%) | (6.9%) | (8.9%) | (9.9%) | (10.8%) | (9.2%) | (5.4%) | (0.8%) | 1.1% | 3.1% |
| Ending debt | 172,989 | 214,437 | 248,743 | 275,891 | 297,350 | 315,319 | 328,215 | 335,482 | 341,657 | 346,607 |
| Ending invested capital | 606,173 | 751,413 | 871,624 | 966,757 | 1,041,949 | 1,104,915 | 1,150,105 | 1,175,569 | 1,197,206 | 1,214,553 |
| Ending operating equity | 433,185 | 536,976 | 622,882 | 690,866 | 744,600 | 789,597 | 821,890 | 840,087 | 855,550 | 867,946 |
| Balance check | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Partition tests

| Period | Search real CAGR | Services margin | Cloud real CAGR | Cloud margin | Owner margin | Borrowing/revenue |
|---|---:|---:|---:|---:|---:|---:|
| P4 | (11.5%) | 24% | 3.2% | 0% | (9.9%) | 5.4% |
| P5 | (12.5%) | 21% | (3.1%) | (5%) | (10.8%) | 4.5% |
| P6 | (11.8%) | 20% | (5.6%) | (3%) | (9.2%) | 3.9% |
| P7 | (9.8%) | 20% | (4.6%) | 0% | (5.4%) | 2.9% |
| P8 | (7.9%) | 21% | (2.3%) | 3% | (0.8%) | 1.6% |
| P9 | (6.2%) | 22% | (0.3%) | 5% | 1.1% | 1.4% |
| P10 | (4.9%) | 23% | 0.7% | 7% | 3.1% | 1.1% |

P10 fails both Search tests and three of four capital-productivity tests; Search flag `0`, capital flag `0`.

### Terminal value and sensitivities

| Item | Amount |
|---|---:|
| Terminal growth / revenue | 2.0% / 465,607 |
| Operating margin | 11.1% |
| D&A / capex | 55,873 / 69,841 |
| WC / other reinvestment | 2,328 / 1,397 |
| Net investment / reinvestment rate | 17,693 / 43.2% |
| RONIC, two methods | 4.6% / 4.5% |
| P10 NOPAT/ending IC | 3.3% |
| PV explicit / terminal | (190,725) / 82,927 |
| Excess assets / equity value | 295,128 / 187,330 |
| **Per share** | **$15.03** |
| Net borrowing = 0 | **$0.00 floor** |
| `r −/+ 100 bp` | $16.33 / $14.20 |
| P6 ratios held P7–P10 | $0.00 |

No excess terminal return or durable moat is assumed.

## O5 Forced Separation — 2.5%

`J:` A binding separation becomes irrevocable at P3. GOOGL holders receive pro-rata interests in Search/Ads, remaining Services/YouTube, Cloud and Other/holdco successors. The schedules aggregate distributed securities, duplicate overhead and transaction costs; they do not assume value disappears merely because legal entities change. Value is `$169.53`, or `$140.44` without net borrowing.

### Income and owner-cash schedule

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Search revenue | 269,550 | 283,028 | 291,519 | 294,434 | 297,378 | 303,326 | 309,392 | 315,580 | 321,892 | 328,329 |
| Other Services | 147,404 | 162,145 | 175,116 | 187,374 | 198,617 | 208,548 | 218,975 | 227,734 | 236,844 | 245,133 |
| Cloud | 181,467 | 244,981 | 306,226 | 367,472 | 426,267 | 481,682 | 534,667 | 582,787 | 629,410 | 673,468 |
| Other Bets | 1,730 | 1,989 | 2,228 | 2,451 | 2,647 | 2,806 | 2,946 | 3,064 | 3,156 | 3,219 |
| Total revenue | 600,152 | 692,143 | 775,089 | 851,731 | 924,909 | 996,361 | 1,065,980 | 1,129,165 | 1,191,301 | 1,250,150 |
| Operating income | 172,614 | 191,716 | 163,759 | 181,555 | 215,238 | 252,710 | 285,078 | 305,899 | 319,749 | 331,843 |
| Operating margin | 28.8% | 27.7% | 21.1% | 21.3% | 23.3% | 25.4% | 26.7% | 27.1% | 26.8% | 26.5% |
| Net income common | 134,528 | 147,990 | 122,150 | 134,701 | 159,415 | 185,019 | 209,411 | 224,850 | 234,926 | 243,715 |
| D&A | 42,011 | 62,293 | 85,260 | 110,725 | 134,112 | 149,454 | 159,897 | 163,729 | 166,782 | 168,770 |
| Capex | 210,053 | 235,329 | 248,029 | 255,519 | 249,725 | 239,127 | 234,516 | 225,833 | 220,391 | 212,525 |
| WC investment | 15,004 | 17,304 | 15,502 | 12,776 | 11,099 | 9,964 | 9,594 | 9,033 | 8,339 | 8,751 |
| Other reinvestment | 3,001 | 3,461 | 3,875 | 4,259 | 4,625 | 4,982 | 5,330 | 5,646 | 5,957 | 6,251 |
| Net investment | 186,047 | 193,800 | 182,146 | 161,829 | 131,337 | 104,618 | 89,542 | 76,783 | 67,904 | 58,757 |
| Net borrowing | 53,094 | 55,306 | 51,980 | 46,182 | 37,481 | 29,856 | 25,553 | 21,912 | 19,378 | 16,768 |
| **Owner cash** | **1,574** | **9,496** | **(8,015)** | **19,055** | **65,559** | **110,257** | **145,422** | **169,980** | **186,400** | **201,726** |
| Owner margin | 0.3% | 1.4% | (1.0%) | 2.2% | 7.1% | 11.1% | 13.6% | 15.1% | 15.6% | 16.1% |
| Ending debt | 179,212 | 234,518 | 286,499 | 332,681 | 370,162 | 400,017 | 425,571 | 447,483 | 466,861 | 483,629 |
| Ending invested capital | 627,980 | 821,780 | 1,003,926 | 1,165,755 | 1,297,092 | 1,401,710 | 1,491,252 | 1,568,035 | 1,635,940 | 1,694,697 |
| Ending operating equity | 448,768 | 587,262 | 717,428 | 833,074 | 926,930 | 1,001,693 | 1,065,681 | 1,120,552 | 1,169,078 | 1,211,067 |
| Separation flag | 0 | 0 | **1** | 1 | 1 | 1 | 1 | 1 | 1 | 1 |

The P3 override assigns O5 before operating-cell tests. Without that override, the representative P10 path would pass Search retention but fail the Cloud-growth part of capital productivity.

### Terminal value and sensitivities

| Item | Amount |
|---|---:|
| Terminal growth / revenue | 3.0% / 1,287,654 |
| Operating margin | 26.5% |
| D&A / capex | 173,833 / 218,901 |
| WC / other reinvestment | 9,014 / 6,438 |
| Net investment / reinvestment rate | 60,520 / 22.4% |
| RONIC, two methods | 13.4% / 13.0% |
| P10 NOPAT/ending IC | 15.5% |
| PV explicit / terminal | 452,359 / 1,364,877 |
| Excess assets / equity value | 295,128 / 2,112,363 |
| **Per share** | **$169.53** |
| Net borrowing = 0 | $140.44 |
| `r −/+ 100 bp` | $205.51 / $143.80 |
| P6 ratios held P7–P10 | $135.60 |

The aggregate successors retain Search data, YouTube network effects, workload switching costs and hyperscale infrastructure, supporting terminal RONIC modestly above `r`. Actual value could differ materially with remedy perimeter, debt allocation, tax leakage, exchange ratios and stranded overhead.

## O6 Financial Distress — 0.5%

`J:` The representative mechanism assumes a severe operating/legal/cyber and financing shock culminating in insolvency in P3. This is valued as pre-event owner receipts plus common recovery, not a going-concern terminal value.

| Period | End date | Revenue | Net income common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Distress flag |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 2027-11-09 | 380,000 | (35,000) | 35,000 | 150,000 | 15,000 | 5,000 | 38,526 | (131,474) | 0 |
| P2 | 2028-11-09 | 250,000 | (70,000) | 32,000 | 90,000 | (10,000) | 3,000 | 14,554 | (106,446) | 0 |
| P3 | 2029-11-09 | 150,000 | (110,000) | 25,000 | 40,000 | (20,000) | 1,000 | (1,142) | (107,142) | **1** |

| Valuation item | Amount |
|---|---:|
| PV pre-event owner cash | (291,592) |
| Common recovery | 0 |
| Unfloored equity value | **(291,592)** |
| **Floored per-share value** | **$0.00** |
| Net borrowing = 0 | $0.00 |
| `r −/+ 100 bp` | $0.00 / $0.00 |

The `$295,128 million` excess-asset balance is not added separately in O6: it enters the recovery waterfall and is assumed consumed by secured, senior, operating and commitment claims. Zero common recovery is a judgment, not evidence of current insolvency.

## Terminal fade and valuation conclusions

P10 consolidated growth is 5.74%, 5.21%, 3.07%, 1.26% and 4.94% for O1–O5 respectively, versus terminal growth of 3.5%, 3.5%, 3.0%, 2.0% and 3.0%. O1 is 2.24 percentage points above `g`; the small excess is necessary to retain the partition’s ≥10% real Cloud P8–P10 CAGR while slower Services growth pulls consolidated growth toward the terminal rate. P11 resets precisely to `g`.

The “P6 ratios held” sensitivity holds P6 segment-growth, margin, capex, D&A, working-capital and other-reinvestment assumptions through P10, while retaining the terminal `g`. It is not an alternative outcome.

| Result | Per share |
|---|---:|
| Probability-weighted scenario value | **$221.92** |
| Weighted value, net borrowing set to zero | $189.83 |
| Weighted value at `r − 100 bp` | $273.46 |
| Weighted value at `r + 100 bp` | $185.92 |
| Weighted P6-ratios-held sensitivity | $194.84 |

The `$221.92` figure is a probability-weighted scenario value, not a statistical expectation or a price target. It is dominated by O1’s `$156.35` weighted contribution, followed by O2 `$37.72`, O3 `$21.81`, O4 `$1.80`, O5 `$4.24`, and O6 zero.

No outcome or probability changed from the weigh stage. This stage establishes the first per-share values, so there is no before-to-after value change log.

Outcome table:

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Expansion | 42.0% | **$372.25** |
| O2 | Cloud Transition | 18.0% | **$209.57** |
| O3 | Costly Defense | 25.0% | **$87.25** |
| O4 | Dual Erosion | 12.0% | **$15.03** |
| O5 | Forced Separation | 2.5% | **$169.53** |
| O6 | Financial Distress | 0.5% | **$0.00** |
|  | **Probability-weighted scenario value** | **100.0%** | **$221.92** |