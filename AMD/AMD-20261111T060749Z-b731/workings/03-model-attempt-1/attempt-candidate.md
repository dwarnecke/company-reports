Constants — `r = 0.0498 + 0.0441 = 0.0939` (9.39%): 4.98% U.S. Treasury nominal 10-year par yield observed November 10, 2026, [Daily Treasury Par Yield Curve Rates, November 10 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), plus 4.41% Damodaran implied U.S. ERP, trailing 12-month adjusted payout, observed November 1, 2026, [Damodaran, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm); valuation date November 11, 2026; diluted shares 1,665.087251 million; excess assets $11,024 million; `L = $7,125m debt / ($68,389m equity + $7,125m debt − $11,024m excess assets) = 11.0482%`; schedules are USD millions except per-share amounts. AMD balance-sheet and share inputs are from [AMD Q3 2026 Form 10-Q, cover, balance sheet and Note 9, pp. 3–5 and 17–18](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

# AMD — Model stage

Evidence was retrieved through November 11, 2026, 00:55 CST. `[F]` denotes a sourced fact, `[D]` a derived amount, and `[J]` a forecast judgment. No market quote, consensus forecast, analyst target or reverse DCF entered the model.

The reproducible decimal-arithmetic model is [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/AMD/AMD-20261111T060749Z-b731/workings/03-model-dcf.ps1). It passed the owner-cash identity, financing identity, operating-balance-sheet roll-forward and P1 timing-splice checks with maximum absolute error of zero at ten decimal places.

The probability-weighted scenario value is **$179.90 per share**. This is a scenario-weighted representative-path value, not a statistical expectation. No outcome or probability from Weigh changed.

## Timing and valuation-date bridge

P1 is November 11, 2026 through November 10, 2027. Subsequent periods end November 10 of each year through 2036.

The latest filed balance sheet is September 26, 2026. The model estimates the 45-day September 27–November 10 stub using the Q4 revenue guide and latest operating ratios:

| Stub line | Amount |
|---|---:|
| Revenue | 8,406.6 |
| Net income | 1,532.5 |
| D&A | 485.8 |
| Capex | (407.2) |
| Working-capital investment | (770.4) |
| Other reinvestment | (245.2) |
| Net borrowing | 103.5 |
| Estimated owner cash | **699.0** |
| Net operating investment | **937.0** |

The stub is before the valuation date and is not discounted as a future receipt. It raises estimated valuation-date operating invested capital from $64,490.0 million to $65,427.0 million and debt from $7,125.0 million to $7,228.5 million. Because AMD has not filed a November 11 balance sheet, the estimated $699.0 million of stub owner cash is conservatively assumed absorbed by operating liquidity and near-term commitments; it is not added to the research-stage excess-assets amount.

P1 revenue is explicitly spliced rather than treated as a fiscal-year forecast:

| Outcome | Remaining 46 days of Q4 2026 | Q1–Q3 2027 | First 45 days of Q4 2027 | P1 total |
|---|---:|---:|---:|---:|
| O1 | 8,593.4 | 62,906.6 | 20,500.0 | 92,000.0 |
| O2 | 8,593.4 | 60,000.0 | 18,906.6 | 87,500.0 |
| O3 | 8,593.4 | 48,000.0 | 12,906.6 | 69,500.0 |
| O4 | 8,200.0 | 33,000.0 | 7,800.0 | 49,000.0 |
| O5 | 7,500.0 | 31,000.0 | 6,500.0 | 45,000.0 |

AMD guided Q4 2026 revenue to $17 billion ±3% and approximately 55% non-GAAP gross margin. [AMD, “AMD Reports Third Quarter 2026 Financial Results,” Current Outlook](https://ir.amd.com/news-events/press-releases/detail/1303/amd-reports-third-quarter-2026-financial-results). Guided FY2026 revenue is therefore approximately $52.166 billion, and management’s “more than 80%” 2027 growth statement implies a lower bound of $93.899 billion for FY2027, although P1 is not coterminous with that fiscal year. Management’s statement is from the [AMD Q3 2026 call, lines 151–160 and 196–204](https://stockanalysis.com/stocks/amd/transcripts/724028-q3-2026/).

## Period-one comparison

The latest-quarter run rates are `[D]`: revenue $53,508 million; GAAP operating margin 21.2%; capex $2,592 million; and D&A $3,092 million. They derive from Q3 revenue of $13,377 million, operating income of $2,832 million, capex of $648 million, and D&A of $239 million plus $534 million of acquired-intangible amortization. [AMD Q3 2026 Form 10-Q, statements and cash-flow table, pp. 3 and 6–7](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). The 11.8% underlying tax comparator is AMD’s six-month effective rate before Q3’s discrete SBC benefit. [AMD Q2 2026 Form 10-Q, Note 13, pp. 20–21](https://www.sec.gov/Archives/edgar/data/2488/000000248826000123/amd-20260627.htm).

| Outcome/line | P1 forecast | Company guidance | Latest-quarter annualized, excluding identified one-offs | Management target or signed contract |
|---|---:|---|---:|---|
| O1 revenue | 92,000.0 | Q4 2026: 17,000 ±3% | 53,508.0 | FY2027 >80% growth; OpenAI/Meta/Anthropic initial deployments |
| O1 operating margin | 20.3% | 55% non-GAAP gross margin; no GAAP operating-margin guide | 21.2% | Long-term >35% non-GAAP operating margin |
| O1 capex | 5,060.0 | None | 2,592.0 | No quantified capex target |
| O1 D&A | 4,600.0 | None | 3,092.0 | No target |
| O1 tax rate | 13.0% | None | 11.8% | No target |
| O2 revenue | 87,500.0 | Same | 53,508.0 | Same initial anchor deployments |
| O2 operating margin | 18.0% | Same | 21.2% | Same non-GAAP target, not assumed achieved |
| O2 capex | 4,812.5 | None | 2,592.0 | No quantified target |
| O2 D&A | 4,637.5 | None | 3,092.0 | No target |
| O2 tax rate | 13.0% | None | 11.8% | No target |
| O3 revenue | 69,500.0 | Same | 53,508.0 | EPYC growth, but no fallback-path target |
| O3 operating margin | 17.1% | Same | 21.2% | None for this mechanism |
| O3 capex | 3,127.5 | None | 2,592.0 | None |
| O3 D&A | 4,031.0 | None | 3,092.0 | None |
| O3 tax rate | 13.0% | None | 11.8% | None |
| O4 revenue | 49,000.0 | Same | 53,508.0 | None |
| O4 operating margin | 6.2% | Same | 21.2% | None |
| O4 capex | 1,470.0 | None | 2,592.0 | None |
| O4 D&A | 3,430.0 | None | 3,092.0 | None |
| O4 tax rate | 0% | None | 11.8% | Loss/no tax benefit recognized |
| O5 revenue | 45,000.0 | Same | 53,508.0 | None |
| O5 operating margin | −7.0% | Same | 21.2% | None |
| O5 capex | 900.0 | None | 2,592.0 | None |
| O5 D&A | 3,375.0 | None | 3,092.0 | None |
| O5 tax rate | 0% | None | 11.8% | Loss/no tax benefit recognized |

O1–O3 revenue exceeds the run rate because the signed OpenAI, Meta and Anthropic initial deployments and management’s 2027 indication place the accelerator ramp principally inside P1. OpenAI’s first 1 GW was scheduled for 2H2026; Meta’s initial 1 GW is binding; and Anthropic’s first 1 GW is scheduled for 1H2027. [Filed AMD/OpenAI release](https://www.sec.gov/Archives/edgar/data/2488/000119312525230895/d28189dex991.htm); [AMD Meta Form 8-K, Item 1.01](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000045/amd-20260223.htm); [AMD/Anthropic announcement](https://newsroom.amd.com/news/amd-anthropic-strategic-partnership/).

The absolute capex and D&A increases in O1–O3 principally reflect the much larger revenue base, infrastructure support and the existing acquired-intangible schedule. O4/O5 cut capex after deployment failure. O2–O5 margins are more than 10% below the latest run rate because customer support, underutilization or distress offsets Data Center scale. The 13% initial tax rate is 10.2% above the 11.8% comparator and fades toward 17–18% as exceptional tax benefits diminish. Loss paths recognize no tax benefit.

## Assumption register

| Assumption | Definition and units | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Segment revenue | TTM segment revenue × volume index × price/mix index, USDm | Full paths below | All | TTM segment baseline and Q3 segment results are `[F/D]`; AMD does not disclose accelerator units or ASPs, so indices are `[J]`. |
| Segment margins | Segment operating income/revenue before All Other | Full paths below | All | Five-year and TTM segment history from AMD 2025 10-K Note 4 and Q3 2026 10-Q Note 4; AI-system margin is undisclosed. |
| Corporate cost | All Other expense as percentage of revenue | O1 8.0%→5.0%; O2 8.5%→6.5%; O3 9.0%→8.0%; O4 12%→10%; O5 15%/20% | All | TTM All Other loss was $4.275 billion; scale benefits are `[J]`. SBC remains expensed. |
| D&A | Total ordinary plus acquired-intangible D&A/revenue | O1 5.0%→3.0%; O2 5.3%→3.2%; O3 5.8%→4.0%; O4 7.0%→5.0%; O5 7.5%/10% | All | Five-year D&A/revenue was 2.5%–17.7%; TTM 6.7%. Acquired amortization declines under AMD’s filed schedule. |
| Capex | Property/equipment purchases/revenue | O1 5.5%→3.4%; O2 5.5%→3.7%; O3 4.5%→3.5%; O4 3.0%→4.0%; O5 2.0%/1.0% | All | Five-year 1.8%–2.9%, TTM 4.6%; higher early ratios reflect the current systems/infrastructure build. |
| Working capital | End operating working capital/revenue | O1 16.5%→9%; O2 18%→12%; O3 20%→13%; O4 25%→13%; O5 25%/30% | All | TTM investment was 9.2% of revenue and inventory rose $3.5 billion in 9M2026. [AMD Q3 2026 10-Q, MD&A pp. 31–33](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). |
| Other reinvestment | Strategic investments, customer/infrastructure support and identified commitment losses | Full cash schedules | All | AMD disclosed $48.761 billion of purchase commitments, $6.2 billion cloud commitments, $13.3 billion uncommenced partner leases and $8.5 billion guarantees. [AMD Q3 2026 10-Q, Note 11 and MD&A pp. 20–22, 31–32](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). Overlap makes timing uncertain. |
| SBC | Expense/revenue; not added back | O1 4.0%→2.0%; O2 4.2%→2.5%; O3 4.5%→3.0%; O4 5.0%→4.0%; O5 6.0% | All | TTM 4.4%. Constant-share treatment is required by the prompt and is a material limitation. |
| Tax | Tax/pre-tax income; no loss benefit | 13%→17–18%; zero on losses | All | Q2 underlying 11.8%; U.S. statutory rate 21%, credits and foreign-income deductions reduce it. |
| Debt rate | Interest/opening debt | O1 4.8%→5.0%; O2/O3 5.0%→5.5%; O4 6%→9%→8%; O5 8%/12% | All | Existing notes carry 2.375%–5.5% coupons; revolver pricing varies with ratings. [AMD Q3 2026 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). Stress spreads are `[J]`. |
| Financing share | `L × net investment` | 11.0482% every period | All | AMD has undrawn $5.0 billion revolver and $5.5 billion CP program, but that evidence does not establish a different sustainable lender-funded share in any outcome. |
| Terminal growth | Perpetual owner-cash growth | O1/O2 3%; O3 2.5%; O4 2%; none O5 | Operating outcomes | `[J]`; P10 revenue growth is within approximately one percentage point of terminal growth. |
| Shares | Constant diluted denominator | 1,665.087251m | All | Required research-stage count. The 320 million customer warrants remain excluded despite likely O1/O2 vesting. |
| O5 recovery | Recovery to current common after P2 claim break | Zero | O5 | `[J]`; commitments, creditor priority and asset realizability prevent supporting a positive recovery. |

Acquisitions and dividends are not separate forecast items. Strategic cash deployment is included in other reinvestment. Excess-asset income and investment gains are removed from net income; the $11.024 billion excess-assets amount is added once to equity value. Owners fund any residual shortfall at `r` without increasing the share count.

# Outcome schedules

All following figures are `[D]` from the registered `[J]` assumptions and sourced opening balances. Volume and price indices equal 1.000 at the TTM baseline.

## O1 — Broad platform

O1 assumes several unaffiliated commercial deployments and later-generation repeats no longer requiring new AMD financing. P1 owner cash bridge:

`15,914.9 NI + 4,600.0 D&A − 5,060.0 capex − 5,200.6 WC − 3,680.0 other reinvestment + 1,032.0 net borrowing = 7,606.3`.

### Operating schedule

| P | End | DC vol/price | DC rev/mgn | C&G vol/price | C&G rev/mgn | Emb vol/price | Emb rev/mgn | Revenue | Op income/mgn | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 2.419/1.150 | 73,500.0/30.0% | 0.883/1.050 | 14,000.0/16.0% | 1.118/1.030 | 4,500.0/38.0% | 92,000.0 | 18,640.0/20.3% | 3,680.0 |
| 2 | 2028-11-10 | 3.097/1.196 | 97,843.2/32.0% | 0.900/1.071 | 14,565.6/17.0% | 1.207/1.051 | 4,957.2/39.0% | 117,366.0 | 26,916.8/22.9% | 4,459.9 |
| 3 | 2029-11-10 | 3.716/1.232 | 120,934.2/34.0% | 0.918/1.092 | 15,154.1/18.0% | 1.292/1.072 | 5,410.3/40.0% | 141,498.5 | 36,104.6/25.5% | 4,952.4 |
| 4 | 2030-11-10 | 4.273/1.257 | 141,855.8/35.0% | 0.932/1.114 | 15,689.0/18.0% | 1.363/1.093 | 5,822.0/40.0% | 163,366.8 | 44,183.5/27.0% | 5,227.7 |
| 5 | 2031-11-10 | 4.743/1.275 | 159,821.8/36.0% | 0.946/1.131 | 16,163.2/17.0% | 1.417/1.115 | 6,176.0/39.0% | 182,161.0 | 51,762.6/28.4% | 5,464.8 |
| 6 | 2032-11-10 | 5.147/1.288 | 175,140.8/36.5% | 0.955/1.148 | 16,569.7/16.0% | 1.460/1.137 | 6,488.5/37.0% | 198,199.0 | 57,680.9/29.1% | 5,549.6 |
| 7 | 2033-11-10 | 5.481/1.301 | 188,390.2/37.0% | 0.965/1.159 | 16,902.7/15.0% | 1.496/1.160 | 6,783.7/35.0% | 212,076.6 | 62,949.9/29.7% | 5,514.0 |
| 8 | 2034-11-10 | 5.755/1.308 | 198,798.7/37.0% | 0.975/1.171 | 17,242.5/14.0% | 1.526/1.177 | 7,023.2/33.0% | 223,064.4 | 66,464.7/29.8% | 5,353.5 |
| 9 | 2035-11-10 | 5.957/1.314 | 206,785.5/36.5% | 0.984/1.183 | 17,589.1/13.0% | 1.549/1.195 | 7,235.5/31.0% | 231,610.0 | 68,194.2/29.4% | 5,095.4 |
| 10 | 2036-11-10 | 6.076/1.327 | 213,030.4/36.0% | 0.994/1.195 | 17,942.6/12.0% | 1.572/1.213 | 7,454.2/29.0% | 238,427.1 | 69,084.4/29.0% | 4,768.5 |

### Owner cash and operating balance sheet

| P | NI common | D&A | Capex | WC inv | Other reinv | Net borrow | Pre-fin OCF | Owner cash | WC end | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 15,914.9 | 4,600.0 | 5,060.0 | 5,200.6 | 3,680.0 | 1,032.0 | 6,574.4 | 7,606.3 | 15,180.0 | 74,767.6 | 8,260.5 |
| 2 | 22,800.4 | 5,281.5 | 6,103.0 | 3,598.6 | 5,281.5 | 1,071.9 | 13,098.8 | 14,170.6 | 18,778.6 | 84,469.2 | 9,332.3 |
| 3 | 30,292.3 | 5,659.9 | 6,791.9 | 1,031.2 | 5,659.9 | 864.3 | 22,469.1 | 23,333.4 | 19,809.8 | 92,292.4 | 10,196.7 |
| 4 | 36,685.9 | 5,881.2 | 7,024.8 | −205.8 | 5,717.8 | 735.3 | 30,030.3 | 30,765.6 | 19,604.0 | 98,948.0 | 10,932.0 |
| 5 | 42,509.3 | 6,011.3 | 7,286.4 | 433.7 | 5,464.8 | 792.6 | 35,335.6 | 36,128.2 | 20,037.7 | 106,121.6 | 11,724.6 |
| 6 | 47,388.6 | 6,144.2 | 7,333.4 | 773.2 | 4,955.0 | 764.2 | 40,471.3 | 41,235.5 | 20,810.9 | 113,039.0 | 12,488.8 |
| 7 | 51,730.1 | 6,362.3 | 7,422.7 | 396.8 | 4,241.5 | 629.6 | 46,031.4 | 46,661.0 | 21,207.7 | 118,737.7 | 13,118.4 |
| 8 | 54,621.3 | 6,468.9 | 7,584.2 | −16.5 | 3,346.0 | 491.1 | 50,176.6 | 50,667.6 | 21,191.1 | 123,182.4 | 13,609.5 |
| 9 | 56,036.4 | 6,716.7 | 7,643.1 | −346.2 | 2,779.3 | 371.2 | 52,676.8 | 53,048.0 | 20,844.9 | 126,542.0 | 13,980.6 |
| 10 | 56,759.9 | 7,152.8 | 8,106.5 | 613.5 | 2,384.3 | 436.6 | 52,808.3 | 53,244.9 | 21,458.4 | 130,493.5 | 14,417.2 |

### Partition tests

Thresholds: O5 event ≥1; O4-A is cumulative damage ≥$4,543.6 million plus negative cumulative pre-financing owner cash; O4-B is any three-period negative pre-financing owner cash plus the specified operating failure; O1 requires ≥3 customers and ≥2 independently funded repeats by P5, then ≥2 current-generation customers and a channel by P10; O2 requires its scale composite by P5 and ≥1 current-generation anchor at P10.

| P | O5 | Damage | Cum PFOCF | O4-A/B | Customers | Independent repeats | Current-gen | Channel | O2 scale | O1/O2 raw pass | Assigned |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0 | 0 | 6,574.4 | 0/0 | 1 | 0 | 0 | 0 | 0 | 0/0 | Pending |
| 2 | 0 | 0 | 19,673.2 | 0/0 | 2 | 0 | 1 | 1 | 0 | 0/0 | Pending |
| 3 | 0 | 0 | 42,142.2 | 0/0 | 3 | 1 | 1 | 1 | 0 | 0/0 | Pending |
| 4 | 0 | 0 | 72,172.5 | 0/0 | 4 | 1 | 2 | 1 | 0 | 0/0 | Pending |
| 5 | 0 | 0 | 107,508.1 | 0/0 | 4 | 2 | 2 | 1 | 1 | 0/0 | Pending |
| 6 | 0 | 0 | 147,979.4 | 0/0 | 4 | 2 | 2 | 1 | 1 | 0/0 | Pending |
| 7 | 0 | 0 | 194,010.8 | 0/0 | 4 | 3 | 2 | 1 | 1 | 0/0 | Pending |
| 8 | 0 | 0 | 244,187.4 | 0/0 | 4 | 3 | 3 | 1 | 1 | 0/0 | Pending |
| 9 | 0 | 0 | 296,864.2 | 0/0 | 4 | 3 | 3 | 1 | 1 | 0/0 | Pending |
| 10 | 0 | 0 | 349,672.5 | 0/0 | 4 | 3 | 3 | 1 | 1 | **1/1** | **O1** |

Prominent overlap finding: O1 also satisfies the raw O2 scale tests. The path is O1 because independent broad adoption is tested before O2.

Terminal year revenue is $245,580.0 million, operating margin 29.0%, D&A $7,367.4 million, capex $8,349.7 million, WC investment $643.8 million, other reinvestment $2,288.7 million, and owner cash $54,979.7 million. Terminal net investment is $3,914.8 million; reinvestment rate is 6.6%; `g/reinvestment = 45.3%`, versus 43.9% from the incremental balance-sheet calculation and 45.3% P10 ROIC.

| O1 valuation | Amount |
|---|---:|
| PV P1–P10 owner cash | 200,199.9 |
| PV terminal value | 350,691.2 |
| Excess assets | 11,024.0 |
| Equity value | 561,915.1 |
| Per share | **$337.47** |
| Net borrowing set to zero | $334.54 |
| P5 ratios/growth held through P10 | $407.79 |
| `r − 100 bp` | $407.58 |
| `r + 100 bp` | $286.61 |

## O2 — Concentrated scale

P1 bridge:

`13,402.4 + 4,637.5 − 4,812.5 − 5,770.6 − 3,500.0 + 1,043.6 = 5,000.4`.

### Operating schedule

| P | End | DC vol/price | DC rev/mgn | C&G vol/price | C&G rev/mgn | Emb vol/price | Emb rev/mgn | Revenue | Op income/mgn | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 2.374/1.100 | 69,000.0/28.0% | 0.889/1.050 | 14,100.0/16.0% | 1.093/1.030 | 4,400.0/37.0% | 87,500.0 | 15,766.5/18.0% | 3,675.0 |
| 2 | 2028-11-10 | 2.849/1.133 | 85,284.0/29.0% | 0.898/1.071 | 14,525.8/16.5% | 1.158/1.051 | 4,757.3/38.0% | 104,567.1 | 20,362.4/19.5% | 4,182.7 |
| 3 | 2029-11-10 | 3.248/1.156 | 99,168.2/30.0% | 0.907/1.092 | 14,964.5/17.0% | 1.216/1.072 | 5,095.0/39.0% | 119,227.8 | 24,862.5/20.9% | 4,530.7 |
| 4 | 2030-11-10 | 3.540/1.179 | 110,255.2/31.0% | 0.916/1.109 | 15,340.9/17.0% | 1.265/1.093 | 5,404.8/39.0% | 131,000.9 | 28,938.9/22.1% | 4,585.0 |
| 5 | 2031-11-10 | 3.753/1.196 | 118,623.6/31.5% | 0.925/1.125 | 15,726.7/16.5% | 1.309/1.115 | 5,705.9/38.0% | 140,056.2 | 31,905.5/22.8% | 4,621.9 |
| 6 | 2032-11-10 | 3.922/1.214 | 125,821.1/31.5% | 0.934/1.137 | 16,042.8/16.0% | 1.349/1.137 | 5,994.6/36.0% | 147,858.5 | 33,860.6/22.9% | 4,583.6 |
| 7 | 2033-11-10 | 4.059/1.227 | 131,527.1/31.5% | 0.944/1.148 | 16,365.2/15.0% | 1.382/1.154 | 6,236.6/34.0% | 154,129.0 | 35,371.4/22.9% | 4,469.7 |
| 8 | 2034-11-10 | 4.160/1.239 | 136,163.4/31.0% | 0.953/1.160 | 16,694.2/14.0% | 1.410/1.172 | 6,456.8/32.0% | 159,314.4 | 35,940.0/22.6% | 4,301.5 |
| 9 | 2035-11-10 | 4.244/1.251 | 140,275.6/30.5% | 0.962/1.171 | 17,029.7/13.0% | 1.431/1.189 | 6,651.9/30.0% | 163,957.2 | 36,172.3/22.1% | 4,262.9 |
| 10 | 2036-11-10 | 4.307/1.270 | 144,515.4/30.0% | 0.972/1.183 | 17,372.0/12.0% | 1.452/1.207 | 6,853.0/28.0% | 168,740.4 | 36,390.0/21.6% | 4,218.5 |

### Owner cash and operating balance sheet

| P | NI common | D&A | Capex | WC inv | Other reinv | Net borrow | Pre-fin OCF | Owner cash | WC end | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,402.4 | 4,637.5 | 4,812.5 | 5,770.6 | 3,500.0 | 1,043.6 | 3,956.8 | 5,000.4 | 15,750.0 | 74,872.6 | 8,272.1 |
| 2 | 17,141.7 | 5,019.2 | 5,542.1 | 3,072.1 | 4,705.5 | 917.1 | 8,841.3 | 9,758.3 | 18,822.1 | 83,173.0 | 9,189.1 |
| 3 | 20,711.4 | 5,246.0 | 5,961.4 | 1,446.6 | 5,365.3 | 831.6 | 13,184.1 | 14,015.7 | 20,268.7 | 90,700.3 | 10,020.8 |
| 4 | 23,845.7 | 5,240.0 | 6,157.0 | 691.4 | 6,550.0 | 901.4 | 15,687.2 | 16,588.6 | 20,960.1 | 98,858.8 | 10,922.1 |
| 5 | 25,982.9 | 5,182.1 | 6,162.5 | 48.3 | 7,002.8 | 887.3 | 17,951.5 | 18,838.8 | 21,008.4 | 106,890.2 | 11,809.5 |
| 6 | 27,233.1 | 5,175.0 | 6,210.1 | −308.2 | 6,653.6 | 815.4 | 19,852.7 | 20,668.1 | 20,700.2 | 114,270.7 | 12,624.9 |
| 7 | 28,435.1 | 5,240.4 | 6,165.2 | −663.4 | 6,165.2 | 710.0 | 22,008.6 | 22,718.7 | 20,036.8 | 120,697.2 | 13,334.9 |
| 8 | 28,869.4 | 5,257.4 | 6,213.3 | −122.5 | 5,576.0 | 708.1 | 22,459.9 | 23,168.1 | 19,914.3 | 127,106.6 | 14,043.0 |
| 9 | 29,028.0 | 5,246.6 | 6,230.4 | −239.4 | 4,918.7 | 625.7 | 23,364.9 | 23,990.6 | 19,674.9 | 132,769.6 | 14,668.7 |
| 10 | 29,178.2 | 5,399.7 | 6,243.4 | 574.0 | 5,062.2 | 715.9 | 22,698.3 | 23,414.2 | 20,248.8 | 139,249.5 | 15,384.6 |

### Partition tests

| P | O5 | Damage | Cum PFOCF | O4-A/B | Customers | Independent repeats | Current-gen | Channel | O2 scale | O1/O2 raw pass | Assigned |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0 | 0 | 3,956.8 | 0/0 | 1 | 0 | 0 | 0 | 0 | 0/0 | Pending |
| 2 | 0 | 0 | 12,798.1 | 0/0 | 2 | 0 | 1 | 1 | 0 | 0/0 | Pending |
| 3 | 0 | 0 | 25,982.2 | 0/0 | 2 | 0 | 1 | 1 | 1 | 0/0 | Pending |
| 4 | 0 | 0 | 41,669.4 | 0/0 | 2 | 0 | 1 | 1 | 1 | 0/0 | Pending |
| 5 | 0 | 0 | 59,620.9 | 0/0 | 2 | 0 | 1 | 1 | 1 | 0/0 | Pending |
| 6 | 0 | 0 | 79,473.6 | 0/0 | 2 | 0 | 1 | 1 | 1 | 0/0 | Pending |
| 7 | 0 | 0 | 101,482.2 | 0/0 | 2 | 0 | 1 | 1 | 1 | 0/0 | Pending |
| 8 | 0 | 0 | 123,942.2 | 0/0 | 2 | 0 | 1 | 1 | 1 | 0/0 | Pending |
| 9 | 0 | 0 | 147,307.1 | 0/0 | 2 | 0 | 1 | 1 | 1 | 0/0 | Pending |
| 10 | 0 | 0 | 170,005.4 | 0/0 | 2 | 0 | 1 | 1 | 1 | **0/1** | **O2** |

Terminal revenue is $173,802.6 million, operating margin 21.6%, D&A $5,561.7 million, capex $6,430.7 million, WC investment $607.5 million, other reinvestment $2,701.0 million, and owner cash $26,325.2 million. Terminal net investment is $4,177.5 million; reinvestment rate 13.6%; `g/reinvestment = 22.1%`, versus 21.4% from the balance-sheet calculation and 22.5% P10 ROIC.

| O2 valuation | Amount |
|---|---:|
| PV P1–P10 owner cash | 102,768.9 |
| PV terminal value | 167,916.8 |
| Excess assets | 11,024.0 |
| Equity value | 281,709.7 |
| Per share | **$169.19** |
| Net borrowing set to zero | $166.21 |
| P5 ratios/growth held through P10 | $195.33 |
| `r − 100 bp` | $202.81 |
| `r + 100 bp` | $144.78 |

## O3 — Core fallback

P1 bridge:

`9,999.4 + 4,031.0 − 3,127.5 − 3,920.6 − 3,475.0 + 717.3 = 4,224.6`.

### Operating schedule

| P | End | DC vol/price | DC rev/mgn | C&G vol/price | C&G rev/mgn | Emb vol/price | Emb rev/mgn | Revenue | Op income/mgn | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 1.893/1.000 | 50,000.0/28.0% | 0.973/1.020 | 15,000.0/16.0% | 1.129/1.020 | 4,500.0/38.0% | 69,500.0 | 11,855.0/17.1% | 3,127.5 |
| 2 | 2028-11-10 | 1.987/1.020 | 53,550.0/28.5% | 0.983/1.030 | 15,301.5/16.5% | 1.162/1.035 | 4,704.5/39.0% | 73,556.0 | 13,148.3/17.9% | 3,162.9 |
| 3 | 2029-11-10 | 2.077/1.040 | 57,078.9/29.0% | 0.993/1.041 | 15,609.1/17.0% | 1.197/1.051 | 4,918.3/39.0% | 77,606.4 | 14,450.4/18.6% | 3,181.9 |
| 4 | 2030-11-10 | 2.149/1.061 | 60,258.2/29.0% | 1.003/1.051 | 15,922.8/17.0% | 1.227/1.067 | 5,116.9/38.0% | 81,298.0 | 15,297.2/18.8% | 3,170.6 |
| 5 | 2031-11-10 | 2.203/1.082 | 63,000.0/29.0% | 1.013/1.061 | 16,242.9/16.5% | 1.252/1.083 | 5,297.6/37.0% | 84,540.4 | 15,977.8/18.9% | 3,128.0 |
| 6 | 2032-11-10 | 2.247/1.104 | 65,545.2/28.5% | 1.023/1.072 | 16,569.3/16.0% | 1.277/1.099 | 5,484.6/35.0% | 87,599.1 | 16,155.5/18.4% | 3,066.0 |
| 7 | 2033-11-10 | 2.281/1.126 | 67,858.9/28.0% | 1.033/1.083 | 16,902.4/15.0% | 1.302/1.115 | 5,678.2/34.0% | 90,439.5 | 16,231.3/17.9% | 2,984.5 |
| 8 | 2034-11-10 | 2.315/1.149 | 70,254.4/27.5% | 1.044/1.094 | 17,242.1/14.0% | 1.322/1.132 | 5,849.8/32.0% | 93,346.3 | 16,138.1/17.3% | 2,987.1 |
| 9 | 2035-11-10 | 2.338/1.172 | 72,376.0/27.0% | 1.054/1.105 | 17,588.7/13.0% | 1.342/1.149 | 6,026.6/30.0% | 95,991.3 | 15,956.7/16.6% | 2,975.7 |
| 10 | 2036-11-10 | 2.362/1.195 | 74,561.8/27.0% | 1.065/1.116 | 17,942.2/12.0% | 1.362/1.166 | 6,208.7/29.0% | 98,712.8 | 16,188.3/16.4% | 2,961.4 |

### Owner cash and operating balance sheet

| P | NI common | D&A | Capex | WC inv | Other reinv | Net borrow | Pre-fin OCF | Owner cash | WC end | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,999.4 | 4,031.0 | 3,127.5 | 3,920.6 | 3,475.0 | 717.3 | 3,507.3 | 4,224.6 | 13,900.0 | 71,919.1 | 7,945.8 |
| 2 | 10,952.2 | 3,972.0 | 3,162.9 | 811.2 | 4,413.4 | 487.8 | 6,536.8 | 7,024.6 | 14,711.2 | 76,334.5 | 8,433.6 |
| 3 | 11,895.8 | 3,880.3 | 3,181.9 | 34.0 | 6,208.5 | 612.5 | 6,351.7 | 6,964.2 | 14,745.2 | 81,878.6 | 9,046.1 |
| 4 | 12,431.7 | 3,821.0 | 3,170.6 | −111.6 | 5,690.9 | 544.6 | 7,502.8 | 8,047.3 | 14,633.6 | 86,807.5 | 9,590.7 |
| 5 | 12,823.8 | 3,804.3 | 3,212.5 | −261.8 | 5,917.8 | 559.5 | 7,759.5 | 8,319.0 | 14,371.9 | 91,871.8 | 10,150.2 |
| 6 | 12,789.8 | 3,766.8 | 3,241.2 | −356.0 | 5,693.9 | 531.7 | 7,977.4 | 8,509.1 | 14,015.9 | 96,684.1 | 10,681.9 |
| 7 | 12,827.9 | 3,798.5 | 3,255.8 | −449.9 | 5,878.6 | 539.8 | 7,941.9 | 8,481.7 | 13,565.9 | 101,570.1 | 11,221.7 |
| 8 | 12,727.1 | 3,827.2 | 3,267.1 | −497.4 | 6,067.5 | 553.5 | 7,717.1 | 8,270.7 | 13,068.5 | 106,580.1 | 11,775.2 |
| 9 | 12,553.5 | 3,839.7 | 3,359.7 | −589.6 | 6,239.4 | 571.2 | 7,383.6 | 7,954.8 | 12,478.9 | 111,750.0 | 12,346.4 |
| 10 | 12,717.6 | 3,948.5 | 3,454.9 | 353.8 | 6,416.3 | 693.4 | 6,441.0 | 7,134.5 | 12,832.7 | 118,026.5 | 13,039.8 |

### Partition tests

| P | O5 | Damage | Cum PFOCF | O4-A/B | Customers | Independent repeats | Current-gen | Channel | O2 scale | O1/O2 raw pass | Assigned |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0 | 0 | 3,507.3 | 0/0 | 1 | 0 | 0 | 0 | 0 | 0/0 | Pending |
| 2 | 0 | 0 | 10,044.1 | 0/0 | 1 | 0 | 0 | 1 | 0 | 0/0 | Pending |
| 3 | 0 | 0 | 16,395.8 | 0/0 | 1 | 0 | 0 | 1 | 0 | 0/0 | Pending |
| 4 | 0 | 0 | 23,898.6 | 0/0 | 1 | 0 | 0 | 1 | 0 | 0/0 | Pending |
| 5 | 0 | 0 | 31,658.1 | 0/0 | 1 | 0 | 0 | 1 | 0 | 0/0 | Pending |
| 6 | 0 | 0 | 39,635.6 | 0/0 | 1 | 0 | 0 | 1 | 0 | 0/0 | Pending |
| 7 | 0 | 0 | 47,577.5 | 0/0 | 1 | 0 | 0 | 1 | 0 | 0/0 | Pending |
| 8 | 0 | 0 | 55,294.6 | 0/0 | 1 | 0 | 0 | 1 | 0 | 0/0 | Pending |
| 9 | 0 | 0 | 62,678.2 | 0/0 | 1 | 0 | 0 | 1 | 0 | 0/0 | Pending |
| 10 | 0 | 0 | 69,119.2 | 0/0 | 1 | 0 | 0 | 1 | 0 | **0/0** | **O3 residual** |

Terminal revenue is $101,180.6 million, operating margin 16.4%, D&A $4,047.2 million, capex $3,541.3 million, WC investment $320.8 million, other reinvestment $3,135.7 million, and owner cash $10,393.5 million. Terminal net investment is $2,950.7 million; reinvestment rate 21.7%; `g/reinvestment = 11.5%`, versus 11.2% from the balance-sheet calculation and 11.9% P10 ROIC.

| O3 valuation | Amount |
|---|---:|
| PV P1–P10 owner cash | 45,963.8 |
| PV terminal value | 61,484.5 |
| Excess assets | 11,024.0 |
| Equity value | 118,472.2 |
| Per share | **$71.15** |
| Net borrowing set to zero | $69.10 |
| P5 ratios/growth held through P10 | $82.21 |
| `r − 100 bp` | $82.91 |
| `r + 100 bp` | $62.42 |

## O4 — Operating retrenchment

P1 bridge:

`2,586.3 + 3,430.0 − 1,470.0 − 2,270.6 − 4,460.0 + 527.1 = −1,657.2`.

### Operating and owner-cash schedules

| P | End | DC rev/mgn | C&G rev/mgn | Emb rev/mgn | Revenue | Op income/mgn | NI common | D&A | Capex | WC inv | Other reinv | Net borrow | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 32,000.0/20.0% | 13,000.0/10.0% | 4,000.0/30.0% | 49,000.0 | 3,020.0/6.2% | 2,586.3 | 3,430.0 | 1,470.0 | 2,270.6 | 4,460.0 | 527.1 | −1,657.2 |
| 2 | 2028-11-10 | 25,452.8/10.0% | 10,868.0/2.0% | 3,492.0/20.0% | 39,812.8 | −2,112.8/−5.3% | −2,694.4 | 3,185.0 | 796.3 | −1,102.4 | 4,990.6 | 165.7 | −4,028.2 |
| 3 | 2029-11-10 | 22,948.2/8.0% | 10,014.9/0% | 3,251.1/15.0% | 36,214.2 | −2,746.5/−7.6% | −3,459.4 | 2,716.1 | 724.3 | −2,456.2 | 2,086.4 | −260.9 | −1,358.7 |
| 4 | 2030-11-10 | 22,948.2/10.0% | 10,014.9/3.0% | 3,251.1/18.0% | 36,214.2 | −1,527.4/−4.2% | −2,216.8 | 2,535.0 | 905.4 | −1,448.6 | 724.3 | −260.1 | −123.0 |
| 5 | 2031-11-10 | 24,107.7/14.0% | 10,317.3/6.0% | 3,349.2/22.0% | 37,774.2 | 198.0/0.5% | −431.0 | 2,455.3 | 1,133.2 | −443.5 | 566.6 | −132.5 | 635.5 |
| 6 | 2032-11-10 | 25,448.1/16.0% | 10,681.0/8.0% | 3,467.3/24.0% | 39,596.4 | 1,204.7/3.0% | 536.1 | 2,375.8 | 1,385.9 | −463.9 | 396.0 | −116.9 | 1,477.1 |
| 7 | 2033-11-10 | 26,733.9/18.0% | 11,003.6/9.0% | 3,572.0/25.0% | 41,309.4 | 2,151.4/5.2% | 1,342.4 | 2,354.6 | 1,569.8 | −139.0 | 330.5 | −65.6 | 1,870.3 |
| 8 | 2034-11-10 | 27,948.9/19.0% | 11,335.9/10.0% | 3,679.9/25.0% | 42,964.7 | 2,852.6/6.6% | 1,920.0 | 2,320.1 | 1,718.6 | −181.4 | 257.8 | −58.0 | 2,387.1 |
| 9 | 2035-11-10 | 29,077.3/20.0% | 11,621.0/10.0% | 3,772.4/25.0% | 44,470.7 | 3,473.6/7.8% | 2,416.5 | 2,312.5 | 1,778.8 | −233.9 | 222.4 | −60.2 | 2,901.4 |
| 10 | 2036-11-10 | 29,956.2/20.0% | 11,854.5/10.0% | 3,848.3/25.0% | 45,659.0 | 3,572.9/7.8% | 2,472.7 | 2,283.0 | 1,826.4 | 154.5 | 228.3 | −8.2 | 2,538.4 |

| P | Operating WC | Long-lived/other operating assets | Invested capital | Debt | Equity capital |
|---:|---:|---:|---:|---:|---:|
| 1 | 12,250.0 | 57,947.6 | 70,197.6 | 7,755.6 | 62,442.0 |
| 2 | 11,147.6 | 60,549.5 | 71,697.1 | 7,921.3 | 63,775.8 |
| 3 | 8,691.4 | 60,644.1 | 69,335.5 | 7,660.3 | 61,675.2 |
| 4 | 7,242.8 | 59,738.8 | 66,981.6 | 7,400.3 | 59,581.3 |
| 5 | 6,799.4 | 58,983.3 | 65,782.6 | 7,267.8 | 58,514.8 |
| 6 | 6,335.4 | 58,389.3 | 64,724.8 | 7,150.9 | 57,573.8 |
| 7 | 6,196.4 | 57,934.9 | 64,131.3 | 7,085.4 | 57,046.0 |
| 8 | 6,015.1 | 57,591.2 | 63,606.3 | 7,027.4 | 56,578.9 |
| 9 | 5,781.2 | 57,279.9 | 63,061.1 | 6,967.1 | 56,094.0 |
| 10 | 5,935.7 | 57,051.6 | 62,987.3 | 6,959.0 | 56,028.3 |

### Partition tests

| P | O5 | Damage | Cum PFOCF | O4-A/B | Assigned |
|---:|---:|---:|---:|---:|---|
| 1 | 0 | 2,500.0 | −2,184.3 | 0/0 | Pending |
| 2 | 0 | 5,500.0 | −6,378.2 | **1/0** | **O4** |
| 3 | 0 | 6,500.0 | −7,476.0 | 1/1 | O4 |
| 4 | 0 | 6,500.0 | −7,338.9 | 1/1 | O4 |
| 5 | 0 | 6,500.0 | −6,570.9 | 1/1 | O4 |
| 6 | 0 | 6,500.0 | −4,977.0 | 1/1 | O4 |
| 7 | 0 | 6,500.0 | −3,041.2 | 1/1 | O4 |
| 8 | 0 | 6,500.0 | −596.1 | 1/1 | O4 |
| 9 | 0 | 6,500.0 | 2,365.6 | 1/1 | O4 |
| 10 | 0 | 6,500.0 | 4,912.1 | 1/1 | O4 |

Terminal revenue is $46,572.2 million, operating margin 7.8%, D&A $2,328.6 million, capex $1,862.9 million, WC investment $118.7 million, other reinvestment $1,606.8 million, and owner cash $1,411.3 million. Reinvestment rate is 42.2%; both terminal-return measures are approximately 4.7%, below `r`.

| O4 valuation | Amount |
|---|---:|
| PV P1–P10 owner cash | −247.1 |
| PV terminal value | 7,783.7 |
| Excess assets | 11,024.0 |
| Equity value | 18,560.6 |
| Per share | **$11.15** |
| Net borrowing set to zero | $10.69 |
| P5 ratios/growth held through P10 | $0.00, floor binds |
| `r − 100 bp` | $12.59 |
| `r + 100 bp` | $10.06 |

## O5 — Balance-sheet break

P1 bridge:

`−3,728.3 + 3,375.0 − 900.0 − 1,270.6 − 7,600.0 + 706.6 = −9,417.3`.

| P | End | Revenue | Operating income/margin | NI common | D&A | Capex | WC inv | Other reinv | Net borrowing | Owner cash | O5 event |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 45,000.0 | −3,150.0/−7.0% | −3,728.3 | 3,375.0 | 900.0 | 1,270.6 | 7,600.0 | 706.6 | −9,417.3 | 0 |
| 2 | 2028-11-10 | 22,995.0 | −9,684.0/−42.1% | −10,636.2 | 2,299.5 | 230.0 | −4,351.5 | 11,299.5 | 539.0 | −14,975.7 | **1** |
| 3 | 2029-11-10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| 4 | 2030-11-10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| 5 | 2031-11-10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| 6 | 2032-11-10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| 7 | 2033-11-10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| 8 | 2034-11-10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| 9 | 2035-11-10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| 10 | 2036-11-10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |

O5 is assigned at P2 before the otherwise-satisfied O4 damage test. Carrying operating capital at the event does not establish value available to common shareholders; the model sets the post-event current-common recovery to zero `[J]`.

| O5 valuation | Amount |
|---|---:|
| PV pre-event owner funding | −21,123.9 |
| Excess assets before consumption | 11,024.0 |
| Unfloored current-common value | **−10,099.9** |
| Reported equity value after floor | **0** |
| Per share | **$0.00** |
| Zero borrowing / rate sensitivities | $0.00 |

## Terminal economics and moat constraint

O1–O3 terminal returns exceed `r`. The only research-classified structural moat used to support that excess is AMD’s issued-patent and protected trade-secret portfolio; AMD reports approximately 12,600 issued patents but also says no individual patent is material. [AMD 2025 Form 10-K, Intellectual Property and Licensing, pp. 10–11](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm).

The model does not treat ROCm, current product performance, market growth, installed share, announced customers or purchase commitments as terminal moats. Embedded design-in and semi-custom generation switching costs are time-boxed; their margins therefore fade materially by P10. The Intel cross-license ends with expiry of the last covered patent and is not used to support a permanent premium.

O1’s 45.3% and O2’s 22.1% implied terminal returns are consequently the most fragile model assumptions: they require the structural IP/trade-secret portfolio to continue producing high fabless-design returns despite customer bargaining power, supplier capture, custom accelerators and design-around risk. O3’s 11.5% return is only modestly above `r`; O4’s 4.7% is below it. This finding does not change the Weigh outcomes or probabilities, but it makes O1/O2 terminal value particularly sensitive to erosion of the classified moat.

The “no-fade” sensitivity holds P5 growth rates, segment margins, capex, D&A, working-capital, other-reinvestment, tax and financing rates through P10; it is not the selected valuation. Weighted sensitivities are:

| Sensitivity | Weighted per share |
|---|---:|
| Selected schedules | **$179.90** |
| Net borrowing zero | $177.44 |
| P5 ratios/growth held through P10 | $211.87 |
| `r − 100 bp` | $215.98 |
| `r + 100 bp` | $153.67 |

## Limitations

- AMD does not disclose accelerator units, ASPs, product gross margins, customer-level rebates, HBM costs or segment assets. Volume/price indices and asset intensity are therefore judgments tied to disclosed aggregate results.
- The constant 1,665.087251 million share count follows the stage rule. AMD’s up-to-320-million-share OpenAI and Meta warrants had not vested at Q3, but material O1/O2 vesting would economically dilute holders even though it is not reflected in the required denominator. [AMD Q3 2026 10-Q, Note 14, pp. 22–24](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).
- The disclosed commitment categories may overlap. The model does not sum their headline amounts; it forecasts outcome-specific cash support and damage.
- The valuation-date stub and excess assets cannot be confirmed without a November 11 balance sheet.
- No positive value is assigned to excluded non-marketable investments whose realizable amount is not established.
- No new evidence contradicted a Weigh outcome or probability; accordingly, there is no outcome/probability change log.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Broad platform | 30% | **$337.47** |
| O2 | Concentrated scale | 37% | **$169.19** |
| O3 | Core fallback | 21% | **$71.15** |
| O4 | Operating retrenchment | 10% | **$11.15** |
| O5 | Balance-sheet break | 2% | **$0.00** |