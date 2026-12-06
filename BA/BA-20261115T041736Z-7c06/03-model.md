Constants — `r = 0.0515` Treasury nominal 10-year par yield (5.15%, November 13, 2026, [U.S. Treasury Daily Par Yield Curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 13 row) `+ 0.0441` implied U.S. ERP (4.41%, November 1, 2026, trailing-12-month adjusted payout, [Damodaran](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)) `= 0.0956`; valuation date November 14, 2026; diluted shares 830.549940 million; excess assets $10,671 million; `L = $45,920m debt / $41,811m invested capital = 1.0982755734136949606562866231`; all schedules are USD millions except per-share amounts and BCA delivery units.

# Boeing model stage

## Result and important financing finding

The probability-weighted scenario value is **$74.77 per BA share**.

| Outcome | Probability | Per-share value | Value with net borrowing zero |
|---|---:|---:|---:|
| O1 Integrated recovery | 33% | **$125.65** | $101.88 |
| O2 Defense drag | 22% | **$91.01** | $65.00 |
| O3 Bottleneck plateau | 30% | **$39.16** | $9.13 |
| O4 Quality relapse | 11% | **$13.97** | $0.00 |
| O5 Capital reset | 4% | **$0.00** | $0.00 |

A model-stage financing conflict supersedes the Weigh stage’s illustrative debt-repayment amounts but does **not** change its operating outcomes or probabilities. After subtracting excess assets, Boeing’s accounting debt exceeds invested capital, producing `L = 109.83%`. Applying the required financing rule therefore makes debt grow with positive net investment even in O1 and O2. This is why the zero-borrowing values are materially lower and why O4 has no value without incremental borrowing. The result is a consequence of the prescribed financing method and Boeing’s low accounting equity, not a judgment that management intends to increase debt.

## Evidence and calculation basis

Sources were retrieved November 14, 2026, through 22:58 CST.

- **M1 — U.S. Treasury, “Daily Treasury Par Yield Curve Rates.”** [2026 table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), table heading and November 13, 2026 row: 10-year yield 5.15%.
- **M2 — Aswath Damodaran, “Damodaran Online.”** [Home page](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), Equity Risk Premiums line: November 1, 2026 implied ERP 4.41%, trailing 12 months with adjusted payout.
- **M3 — SEC, Boeing 2026 Q3 Form 10-Q.** [Filing](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm), financial statements pp. 1–7; Notes 7–8, 11, 13 and 16; segment tables pp. 31–47; Liquidity and Capital Resources pp. 47–49.
- **M4 — SEC, Boeing 2026 Q2 Form 10-Q.** [Filing](https://www.sec.gov/Archives/edgar/data/12927/000162828026050038/ba-20260630.htm), cash-flow statement and D&A table pp. 5–7 and 31–32.
- **M5 — Boeing, “Boeing Reports Third Quarter Results.”** [October 27, 2026 release](https://investors.boeing.com/investors/news/press-release-details/2026/Boeing-Reports-Third-Quarter-Results/default.aspx), Tables 1–7.
- **M6 — Boeing, “CEO talks plans to stabilize 737 MAX production and path to $10 billion free cash flow.”** [October 27, 2026 announcement](https://www.boeing.com/features/2026/10/ceo-talks-plans-to-stabilize-737-max-production-and-path-to-10-billion-free-cash-flow), key takeaways and paragraphs 33–51.
- **M7 — Boeing-hosted FactSet corrected transcript, Q3 2026 earnings call.** [Transcript](https://s2.q4cdn.com/661678649/files/doc_events/2026/Oct/27/Transcript.pdf), prepared remarks pp. 5–8; production, capex, tax and program Q&A pp. 8–20.
- **M8 — Federal Reserve, September 2026 Summary of Economic Projections.** [Accessible table](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), Table 1: 2.0% median longer-run real GDP growth and 2.0% longer-run inflation.
- **M9 — SEC, Boeing Forms 10-K:** [2025](https://www.sec.gov/Archives/edgar/data/12927/000162828026004357/ba-20251231.htm), [2024](https://www.sec.gov/Archives/edgar/data/12927/000001292725000015/ba-20241231.htm), [2023](https://www.sec.gov/Archives/edgar/data/12927/000001292724000010/ba-20231231.htm), [2022](https://www.sec.gov/Archives/edgar/data/12927/000001292723000007/ba-20221231.htm), and [2021](https://www.sec.gov/Archives/edgar/data/12927/000001292722000010/ba-20211231.htm); consolidated statements, cash flows, program-inventory notes and segment MD&A.

All DCF arithmetic is reproduced in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/BA/BA-20261115T041736Z-7c06/workings/03-model-dcf.ps1). Its decimal-arithmetic test returns `100 / 1.10 / 1.10 = 82.64462809917355371900826446`. Probability sum, operating-balance-sheet identity error and owner-cash bridge error are respectively `1.00`, `0` and `0`.

## Model conventions

Period 1 begins November 15, 2026 and ends November 14, 2027. Subsequent periods end each November 14 through 2036. Cash is received at period-end.

The September 30 operating balance sheet is rolled through the 45 days to the valuation date using 45/365 of each outcome’s first-period net investment and financing. Those 45 days are not included in discounted receipts. Because no November 14 balance sheet exists, projected post-quarter cash is retained inside operating liquidity rather than added to or subtracted from the $10.671 billion excess-asset estimate. This is a judgment and a limitation.

Starting operating capital is:

- Net PP&E and amortizable operating assets: $16,685 million.
- Operating NWC: negative $1,361 million.
- Other operating capital: $26,487 million.
- Total invested capital: $41,811 million.

The roll-forward identities are:

- `ending PP&E = opening PP&E + capex − D&A`
- `ending NWC = opening NWC + working-capital investment`
- `ending other capital = opening other capital + other reinvestment`
- `ending invested capital = opening invested capital + net investment`
- `ending debt = opening debt + net borrowing`

Other income is set to zero, removing income on excess cash and avoiding reliance on volatile non-service pension income. SBC remains in operating expense and is not added back. Acquisitions, common dividends and buybacks are not separate forecast items. The diluted share count remains constant. Approximately $318 million of remaining mandatory-convertible preferred dividends is deducted in period 1; the conversion shares are already included in diluted shares.

## Period 1 construction

The remaining 47 days of Q4 2026 use the latest quarter’s annualized run rate. The residual period-one forecast is allocated between Q1–Q3 2027 and the first 45 days of Q4 2027. Q3’s $252 million HRL gain is removed from the operating-margin run rate.

| ID | Component | Revenue | EBIT | Margin | D&A | Capex | Tax expense/(benefit) |
|---|---|---:|---:|---:|---:|---:|---:|
| O1 | Nov. 15–Dec. 31, 2026 | 12,458.5 | 52.5 | 0.4% | 300.8 | 531.6 | (3.6) |
| O1 | Q1–Q3 2027 | 76,780.9 | 2,148.8 | 2.8% | 1,797.5 | 3,836.1 | 3.1 |
| O1 | Oct. 1–Nov. 14, 2027 | 12,656.2 | 354.2 | 2.8% | 296.3 | 632.3 | 0.5 |
| O1 | **Period 1** | **101,895.5** | **2,555.6** | **2.5%** | **2,394.5** | **5,000.0** | **0.0** |
| O2 | Nov. 15–Dec. 31, 2026 | 12,458.5 | 52.5 | 0.4% | 300.8 | 531.6 | (3.6) |
| O2 | Q1–Q3 2027 | 76,197.1 | 1,607.2 | 2.1% | 1,783.7 | 3,836.1 | 3.1 |
| O2 | Oct. 1–Nov. 14, 2027 | 12,560.0 | 264.9 | 2.1% | 294.0 | 632.3 | 0.5 |
| O2 | **Period 1** | **101,215.5** | **1,924.7** | **1.9%** | **2,378.6** | **5,000.0** | **0.0** |
| O3 | Nov. 15–Dec. 31, 2026 | 12,458.5 | 52.5 | 0.4% | 300.8 | 531.6 | (3.6) |
| O3 | Q1–Q3 2027 | 71,859.2 | 1,131.1 | 1.6% | 1,723.1 | 3,836.1 | 3.1 |
| O3 | Oct. 1–Nov. 14, 2027 | 11,844.9 | 186.4 | 1.6% | 284.0 | 632.3 | 0.5 |
| O3 | **Period 1** | **96,162.6** | **1,370.0** | **1.4%** | **2,307.9** | **5,000.0** | **0.0** |
| O4 | Nov. 15–Dec. 31, 2026 | 12,458.5 | 52.5 | 0.4% | 300.8 | 531.6 | (3.6) |
| O4 | Q1–Q3 2027 | 71,413.4 | 1,017.3 | 1.4% | 1,712.4 | 3,406.9 | 3.1 |
| O4 | Oct. 1–Nov. 14, 2027 | 11,771.4 | 167.7 | 1.4% | 282.3 | 561.6 | 0.5 |
| O4 | **Period 1** | **95,643.3** | **1,237.5** | **1.3%** | **2,295.4** | **4,500.0** | **0.0** |
| O5 | Nov. 15–Dec. 31, 2026 | 12,458.5 | 52.5 | 0.4% | 300.8 | 531.6 | (3.6) |
| O5 | Q1–Q3 2027 | 68,663.1 | (99.8) | (0.1%) | 1,725.7 | 2,548.4 | 3.1 |
| O5 | Oct. 1–Nov. 14, 2027 | 11,318.1 | (16.5) | (0.1%) | 284.5 | 420.1 | 0.5 |
| O5 | **Period 1** | **92,439.7** | **(63.8)** | **(0.1%)** | **2,311.0** | **3,500.0** | **0.0** |

The common comparison inputs are:

- Latest-quarter annualized revenue: $96,752 million.
- Latest-quarter annualized EBIT margin excluding HRL: `(354−252)×4 / 96,752 = 0.42%`.
- Latest-quarter annualized capex: $4,128 million.
- Latest-quarter annualized D&A: `(1,753−1,169)×4 = $2,336 million`.
- Latest-quarter tax: $28 million annualized benefit; effective benefit rate 5.7%.

These are derived from M3–M5.

### Period 1 guidance comparison

| ID | Line | Outcome forecast | Formal guidance | Latest-quarter annualized | Period-one target or contract evidence |
|---|---|---:|---|---:|---|
| O1 | Revenue | 101,895.5 | No consolidated revenue guide | 96,752 | 2027 deliveries expected to rise roughly 10%+; $745bn backlog |
|  | EBIT margin | 2.5% | No consolidated margin guide | 0.42% ex-HRL | BCA breakeven targeted around early 2028 |
|  | Capex | 5,000.0 | — | 4,128 | Management target about $5bn |
|  | D&A | 2,394.5 | None | 2,336 | None |
|  | Tax | 0.0 | None | 28 benefit | Management expects no material cash tax until early 2030s |
| O2 | Revenue | 101,215.5 | No consolidated revenue guide | 96,752 | Same commercial target; signed defense awards support volume |
|  | EBIT margin | 1.9% | No consolidated margin guide | 0.42% ex-HRL | BDS target is higher, but recurring program drag retained |
|  | Capex | 5,000.0 | — | 4,128 | Management target about $5bn |
|  | D&A | 2,378.6 | None | 2,336 | None |
|  | Tax | 0.0 | None | 28 benefit | No material cash tax expected until early 2030s |
| O3 | Revenue | 96,162.6 | No consolidated revenue guide | 96,752 | Management’s delivery target is not achieved |
|  | EBIT margin | 1.4% | No consolidated margin guide | 0.42% ex-HRL | BCA remains below breakeven for most of period |
|  | Capex | 5,000.0 | — | 4,128 | Capacity spending still incurred |
|  | D&A | 2,307.9 | None | 2,336 | None |
|  | Tax | 0.0 | None | 28 benefit | No benefit recognized against modeled loss |
| O4 | Revenue | 95,643.3 | No consolidated revenue guide | 96,752 | Period 1 precedes the main period-2 quality interruption |
|  | EBIT margin | 1.3% | No consolidated margin guide | 0.42% ex-HRL | Limited early disruption |
|  | Capex | 4,500.0 | — | 4,128 | Below management target as disruption begins |
|  | D&A | 2,295.4 | None | 2,336 | None |
|  | Tax | 0.0 | None | 28 benefit | No loss benefit modeled |
| O5 | Revenue | 92,439.7 | No consolidated revenue guide | 96,752 | Management targets fail under the reset mechanism |
|  | EBIT margin | (0.1%) | No consolidated margin guide | 0.42% ex-HRL | Capital access and production begin deteriorating |
|  | Capex | 3,500.0 | — | 4,128 | Liquidity preservation overrides $5bn target |
|  | D&A | 2,311.0 | None | 2,336 | None |
|  | Tax | 0.0 | None | 28 benefit | No loss benefit modeled |

Management’s approximately $3 billion 2027 FCF target is not equivalent to policy owner cash: Boeing FCF is CFO less capex, while owner cash begins with common net income after interest, SBC and preferred dividends, deducts identified reinvestment, and adds net borrowing. M5 defines company FCF; M6–M7 provide the $3/$6/$10 billion targets.

# Outcome schedules

## O1 — Integrated recovery

BCA deliveries rise from 680 to 960; the revenue-per-delivery proxy rises from $68 million to $77 million as mix and nominal price improve. BCA margin reaches 9%, BDS 8.5%, and BGS 16.5%. Revenue reaches $156.220 billion in period 10.

**Value:** $125.65 per share; unfloored equity value $104.358 billion, comprising $38.525 billion explicit-period PV, $55.163 billion terminal PV and $10.671 billion excess assets. With net borrowing set to zero, value is $101.88.

Period-one owner-cash bridge:

`−98.5 common NI + 2,394.5 D&A − 5,000.0 capex − 3,000.0 WC investment − 305.7 other reinvestment + 6,492.1 net borrowing = 482.5`

| T | End | Units | BCA rev. | BDS rev. | BGS rev. | Revenue | BCA OI | BDS OI | BGS OI | Corp. | EBIT | Margin | Interest | Pretax | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 680 | 46,240.0 | 32,868.7 | 22,786.8 | 101,895.5 | (924.8) | 1,314.7 | 4,101.6 | (1,936.0) | 2,555.6 | 2.5% | 2,336.0 | 219.5 | 0.0 | (98.5) |
| 2 | 2028-11-14 | 770 | 53,130.0 | 35,498.2 | 24,154.0 | 112,782.2 | 531.3 | 1,952.4 | 4,347.7 | (2,030.1) | 4,801.3 | 4.3% | 2,660.6 | 2,140.7 | 0.0 | 2,140.7 |
| 3 | 2029-11-14 | 850 | 59,500.0 | 37,983.1 | 25,361.7 | 122,844.8 | 2,975.0 | 2,658.8 | 4,514.4 | (2,088.4) | 8,059.8 | 6.6% | 2,736.6 | 5,323.2 | 0.0 | 5,323.2 |
| 4 | 2030-11-14 | 880 | 62,480.0 | 40,262.1 | 26,629.8 | 129,371.9 | 4,998.4 | 3,221.0 | 4,660.2 | (2,070.0) | 10,809.6 | 8.4% | 2,695.0 | 8,114.6 | 405.7 | 7,708.9 |
| 5 | 2031-11-14 | 900 | 64,800.0 | 42,275.2 | 27,695.0 | 134,770.2 | 5,832.0 | 3,593.4 | 4,846.6 | (2,021.6) | 12,250.5 | 9.1% | 2,636.7 | 9,613.8 | 961.4 | 8,652.4 |
| 6 | 2032-11-14 | 915 | 66,795.0 | 43,966.2 | 28,802.8 | 139,564.0 | 6,345.5 | 3,737.1 | 4,982.9 | (2,093.5) | 12,972.1 | 9.3% | 2,689.8 | 10,282.2 | 1,542.3 | 8,739.9 |
| 7 | 2033-11-14 | 930 | 68,820.0 | 45,505.0 | 29,810.9 | 144,135.9 | 6,537.9 | 3,867.9 | 5,067.9 | (2,162.0) | 13,311.6 | 9.2% | 2,770.4 | 10,541.3 | 1,897.4 | 8,643.8 |
| 8 | 2034-11-14 | 940 | 70,500.0 | 46,870.2 | 30,705.2 | 148,075.4 | 6,556.5 | 3,984.0 | 5,158.5 | (2,221.1) | 13,477.8 | 9.1% | 2,862.6 | 10,615.2 | 2,229.2 | 8,386.0 |
| 9 | 2035-11-14 | 950 | 72,200.0 | 48,276.3 | 31,626.4 | 152,102.7 | 6,570.2 | 4,103.5 | 5,218.4 | (2,281.5) | 13,610.5 | 8.9% | 2,961.9 | 10,648.6 | 2,236.2 | 8,412.4 |
| 10 | 2036-11-14 | 960 | 73,920.0 | 49,724.5 | 32,575.2 | 156,219.7 | 6,652.8 | 4,226.6 | 5,374.9 | (2,343.3) | 13,911.0 | 8.9% | 3,065.4 | 10,845.6 | 2,277.6 | 8,568.0 |

| T | Common NI | D&A | Capex | WC invest. | Other reinvest. | Net invest. | Net borrow. | Owner cash | End debt | End invested capital | End PP&E | End NWC | End other capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (98.5) | 2,394.5 | 5,000.0 | 3,000.0 | 305.7 | 5,911.1 | 6,492.1 | 482.5 | 53,212.5 | 48,450.9 | 19,611.7 | 2,008.9 | 26,830.4 |
| 2 | 2,140.7 | 2,537.6 | 4,100.0 | 500.0 | 338.3 | 2,400.7 | 2,636.7 | 2,376.7 | 55,849.1 | 50,851.7 | 21,174.1 | 2,508.9 | 27,168.7 |
| 3 | 5,323.2 | 2,641.2 | 4,000.0 | (2,500.0) | 368.5 | (772.6) | (848.6) | 5,247.3 | 55,000.6 | 50,079.0 | 22,532.9 | 8.9 | 27,537.3 |
| 4 | 7,708.9 | 2,652.1 | 4,200.0 | (2,000.0) | 388.1 | (64.0) | (70.3) | 7,702.6 | 54,930.3 | 50,015.0 | 24,080.8 | (1,991.1) | 27,925.4 |
| 5 | 8,652.4 | 2,695.4 | 4,300.0 | (1,000.0) | 404.3 | 1,008.9 | 1,108.1 | 8,751.6 | 56,038.3 | 51,023.9 | 25,685.4 | (2,991.1) | 28,329.7 |
| 6 | 8,739.9 | 2,791.3 | 4,400.0 | (500.0) | 418.7 | 1,527.4 | 1,677.5 | 8,890.0 | 57,715.9 | 52,551.3 | 27,294.1 | (3,491.1) | 28,748.4 |
| 7 | 8,643.8 | 2,882.7 | 4,500.0 | (300.0) | 432.4 | 1,749.7 | 1,921.6 | 8,815.8 | 59,637.5 | 54,301.0 | 28,911.4 | (3,791.1) | 29,180.8 |
| 8 | 8,386.0 | 2,961.5 | 4,600.0 | (200.0) | 444.2 | 1,882.7 | 2,067.7 | 8,571.0 | 61,705.2 | 56,183.7 | 30,549.9 | (3,991.1) | 29,625.0 |
| 9 | 8,412.4 | 3,042.1 | 4,700.0 | (150.0) | 456.3 | 1,964.3 | 2,157.3 | 8,605.5 | 63,862.5 | 58,148.0 | 32,207.8 | (4,141.1) | 30,081.3 |
| 10 | 8,568.0 | 3,124.4 | 4,800.0 | (100.0) | 468.7 | 2,044.3 | 2,245.2 | 8,768.9 | 66,107.7 | 60,192.3 | 33,883.4 | (4,241.1) | 30,550.0 |

| Terminal year ending 2037-11-14 | Revenue | EBIT margin | D&A | Capex | WC investment | Other reinvest. | Net investment | Net borrowing | Owner cash | `g` | Reinvestment rate | `g / rate` | Balance-sheet ROIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 160,906.3 | 8.9% | 3,218.1 | 4,944.0 | (127.2) | 482.7 | 2,081.4 | 2,285.9 | 9,017.1 | 3.0% | 18.4% | **16.3%** | **18.8%** |

## O2 — Defense drag

Commercial production substantially recovers, but BDS margin reaches only 4.5%. BCA deliveries rise from 670 to 935 and consolidated revenue reaches $154.095 billion.

**Value:** $91.01 per share; unfloored equity $75.590 billion, including $26.268 billion explicit PV and $38.651 billion terminal PV. Zero-net-borrowing value is $65.00.

Period-one bridge:

`−776.8 + 2,378.6 − 5,000.0 − 3,000.0 − 404.9 + 6,618.5 = −184.6`

| T | End | Units | BCA rev. | BDS rev. | BGS rev. | Revenue | BCA OI | BDS OI | BGS OI | Corp. | EBIT | Margin | Interest | Pretax | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 670 | 45,560.0 | 32,868.7 | 22,786.8 | 101,215.5 | (911.2) | 657.4 | 4,101.6 | (1,923.1) | 1,924.7 | 1.9% | 2,383.5 | (458.8) | 0.0 | (776.8) |
| 2 | 2028-11-14 | 750 | 51,750.0 | 35,498.2 | 24,154.0 | 111,402.2 | 517.5 | 355.0 | 4,347.7 | (2,005.2) | 3,215.0 | 2.9% | 2,721.1 | 493.9 | 0.0 | 493.9 |
| 3 | 2029-11-14 | 830 | 58,100.0 | 37,983.1 | 25,361.7 | 121,444.8 | 2,905.0 | 759.7 | 4,514.4 | (2,064.6) | 6,114.5 | 5.0% | 2,891.3 | 3,223.2 | 0.0 | 3,223.2 |
| 4 | 2030-11-14 | 860 | 61,060.0 | 40,262.1 | 26,629.8 | 127,951.9 | 4,884.8 | 1,207.9 | 4,660.2 | (2,047.2) | 8,705.7 | 6.8% | 2,855.2 | 5,850.5 | 292.5 | 5,557.9 |
| 5 | 2031-11-14 | 880 | 63,360.0 | 42,275.2 | 27,695.0 | 133,330.2 | 5,385.6 | 1,268.3 | 4,846.6 | (2,000.0) | 9,500.5 | 7.1% | 2,911.5 | 6,589.1 | 658.9 | 5,930.2 |
| 6 | 2032-11-14 | 895 | 65,335.0 | 43,966.2 | 28,802.8 | 138,104.0 | 5,880.2 | 1,538.8 | 4,982.9 | (2,071.6) | 10,330.3 | 7.5% | 2,995.7 | 7,334.6 | 1,100.2 | 6,234.4 |
| 7 | 2033-11-14 | 905 | 66,970.0 | 45,505.0 | 29,810.9 | 142,285.9 | 6,027.3 | 1,820.2 | 5,067.9 | (2,134.3) | 10,781.1 | 7.6% | 3,094.6 | 7,686.4 | 1,383.6 | 6,302.9 |
| 8 | 2034-11-14 | 915 | 68,625.0 | 46,870.2 | 30,705.2 | 146,200.4 | 6,039.0 | 1,874.8 | 5,158.5 | (2,193.0) | 10,879.3 | 7.4% | 3,200.7 | 7,678.6 | 1,612.5 | 6,066.1 |
| 9 | 2035-11-14 | 925 | 70,300.0 | 48,276.3 | 31,626.4 | 150,202.7 | 5,975.5 | 2,172.4 | 5,218.4 | (2,253.0) | 11,113.2 | 7.4% | 3,311.3 | 7,801.9 | 1,638.4 | 6,163.5 |
| 10 | 2036-11-14 | 935 | 71,995.0 | 49,603.9 | 32,496.1 | 154,095.0 | 5,975.6 | 2,232.2 | 5,361.9 | (2,311.4) | 11,258.2 | 7.3% | 3,425.1 | 7,833.1 | 1,645.0 | 6,188.2 |

| T | Common NI | D&A | Capex | WC invest. | Other reinvest. | Net invest. | Net borrow. | Owner cash | End debt | End invested capital | End PP&E | End NWC | End other capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (776.8) | 2,378.6 | 5,000.0 | 3,000.0 | 404.9 | 6,026.3 | 6,618.5 | (184.6) | 53,354.5 | 48,580.3 | 19,629.6 | 2,008.9 | 26,941.8 |
| 2 | 493.9 | 2,506.6 | 4,100.0 | 1,000.0 | 445.6 | 3,039.1 | 3,337.7 | 792.6 | 56,692.2 | 51,619.3 | 21,223.1 | 3,008.9 | 27,387.4 |
| 3 | 3,223.2 | 2,611.1 | 4,000.0 | (1,500.0) | 485.8 | 374.7 | 411.5 | 3,260.0 | 57,103.8 | 51,994.0 | 22,612.0 | 1,508.9 | 27,873.2 |
| 4 | 5,557.9 | 2,687.0 | 4,200.0 | (1,000.0) | 511.8 | 1,024.8 | 1,125.5 | 5,658.7 | 58,229.3 | 53,018.9 | 24,125.0 | 508.9 | 28,385.0 |
| 5 | 5,930.2 | 2,799.9 | 4,300.0 | (500.0) | 533.3 | 1,533.4 | 1,684.1 | 6,080.9 | 59,913.4 | 54,552.2 | 25,625.1 | 8.9 | 28,918.3 |
| 6 | 6,234.4 | 2,900.2 | 4,400.0 | (250.0) | 552.4 | 1,802.2 | 1,979.3 | 6,411.5 | 61,892.7 | 56,354.5 | 27,124.9 | (241.1) | 29,470.7 |
| 7 | 6,302.9 | 2,988.0 | 4,500.0 | (150.0) | 569.1 | 1,931.1 | 2,120.9 | 6,492.7 | 64,013.7 | 58,285.6 | 28,636.9 | (391.1) | 30,039.9 |
| 8 | 6,066.1 | 3,070.2 | 4,600.0 | (100.0) | 584.8 | 2,014.6 | 2,212.6 | 6,264.1 | 66,226.2 | 60,300.2 | 30,166.7 | (491.1) | 30,624.7 |
| 9 | 6,163.5 | 3,154.3 | 4,700.0 | (75.0) | 600.8 | 2,071.6 | 2,275.1 | 6,367.1 | 68,501.4 | 62,371.8 | 31,712.4 | (566.1) | 31,225.5 |
| 10 | 6,188.2 | 3,236.0 | 4,800.0 | (50.0) | 616.4 | 2,130.4 | 2,339.8 | 6,397.5 | 70,841.1 | 64,502.1 | 33,276.4 | (616.1) | 31,841.8 |

| Terminal year ending 2037-11-14 | Revenue | EBIT margin | D&A | Capex | WC investment | Other reinvest. | Net investment | Net borrowing | Owner cash | `g` | Reinvestment rate | `g / rate` | Balance-sheet ROIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O2 | 158,332.6 | 7.3% | 3,325.0 | 4,932.0 | (16.9) | 633.3 | 2,223.4 | 2,441.9 | 6,558.8 | 2.75% | 24.3% | **11.3%** | **14.2%** |

## O3 — Bottleneck plateau

BCA deliveries rise only from 620 to 740, BCA margin reaches 4.5%, and inventory/working capital continues absorbing cash. Period-10 revenue is $124.449 billion.

**Value:** $39.16 per share; unfloored equity $32.527 billion, explicit PV $8.046 billion and terminal PV $13.810 billion. Zero-net-borrowing value is $9.13.

Period-one bridge:

`−1,371.5 + 2,307.9 − 5,000.0 − 2,000.0 − 384.7 + 5,575.7 = −872.6`

| T | End | Units | BCA rev. | BDS rev. | BGS rev. | Revenue | BCA OI | BDS OI | BGS OI | Corp. | EBIT | Margin | Interest | Pretax | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 620 | 41,850.0 | 31,955.7 | 22,356.9 | 96,162.6 | (1,674.0) | 958.7 | 3,912.5 | (1,827.1) | 1,370.0 | 1.4% | 2,423.6 | (1,053.5) | 0.0 | (1,371.5) |
| 2 | 2028-11-14 | 640 | 43,520.0 | 33,553.5 | 23,251.2 | 100,324.6 | (870.4) | 1,342.1 | 3,952.7 | (1,906.2) | 2,518.3 | 2.5% | 2,765.7 | (247.4) | 0.0 | (247.4) |
| 3 | 2029-11-14 | 660 | 45,210.0 | 34,895.6 | 24,064.9 | 104,170.6 | 0.0 | 1,744.8 | 4,042.9 | (1,979.2) | 3,808.5 | 3.7% | 3,036.9 | 771.5 | 0.0 | 771.5 |
| 4 | 2030-11-14 | 675 | 46,575.0 | 36,291.4 | 24,786.9 | 107,653.3 | 465.8 | 1,996.0 | 4,089.8 | (1,991.6) | 4,560.0 | 4.2% | 3,281.4 | 1,278.6 | 0.0 | 1,278.6 |
| 5 | 2031-11-14 | 690 | 47,955.0 | 37,561.7 | 25,530.5 | 111,047.2 | 959.1 | 2,253.7 | 4,161.5 | (2,054.4) | 5,319.9 | 4.8% | 3,519.3 | 1,800.6 | 90.0 | 1,710.6 |
| 6 | 2032-11-14 | 700 | 49,000.0 | 38,688.5 | 26,168.8 | 113,857.3 | 1,225.0 | 2,321.3 | 4,239.3 | (2,049.4) | 5,736.2 | 5.0% | 3,756.8 | 1,979.4 | 197.9 | 1,781.5 |
| 7 | 2033-11-14 | 710 | 50,055.0 | 39,849.2 | 26,823.0 | 116,727.1 | 1,501.7 | 2,590.2 | 4,291.7 | (2,101.1) | 6,282.4 | 5.4% | 3,997.0 | 2,285.4 | 342.8 | 1,942.6 |
| 8 | 2034-11-14 | 720 | 51,120.0 | 40,845.4 | 27,359.4 | 119,324.8 | 1,789.2 | 2,654.9 | 4,377.5 | (2,147.8) | 6,673.8 | 5.6% | 4,167.9 | 2,505.9 | 451.1 | 2,054.9 |
| 9 | 2035-11-14 | 730 | 52,195.0 | 41,866.5 | 27,906.6 | 121,968.1 | 2,087.8 | 2,721.3 | 4,465.1 | (2,195.4) | 7,078.8 | 5.8% | 4,338.8 | 2,740.0 | 575.4 | 2,164.6 |
| 10 | 2036-11-14 | 740 | 53,280.0 | 42,703.8 | 28,464.8 | 124,448.6 | 2,397.6 | 2,775.8 | 4,554.4 | (2,240.1) | 7,487.6 | 6.0% | 4,509.6 | 2,978.0 | 625.4 | 2,352.6 |

| T | Common NI | D&A | Capex | WC invest. | Other reinvest. | Net invest. | Net borrow. | Owner cash | End debt | End invested capital | End PP&E | End NWC | End other capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1,371.5) | 2,307.9 | 5,000.0 | 2,000.0 | 384.7 | 5,076.7 | 5,575.7 | (872.6) | 52,183.1 | 47,513.6 | 19,709.0 | 885.6 | 26,919.1 |
| 2 | (247.4) | 2,407.8 | 4,200.0 | 1,500.0 | 401.3 | 3,693.5 | 4,056.5 | 115.5 | 56,239.6 | 51,207.2 | 21,501.2 | 2,385.6 | 27,320.4 |
| 3 | 771.5 | 2,500.1 | 4,200.0 | 1,000.0 | 416.7 | 3,116.6 | 3,422.9 | 1,077.8 | 59,662.4 | 54,323.7 | 23,201.1 | 3,385.6 | 27,737.1 |
| 4 | 1,278.6 | 2,583.7 | 4,300.0 | 750.0 | 430.6 | 2,896.9 | 3,181.6 | 1,563.3 | 62,844.1 | 57,220.7 | 24,917.4 | 4,135.6 | 28,167.7 |
| 5 | 1,710.6 | 2,554.1 | 4,400.0 | 500.0 | 444.2 | 2,790.1 | 3,064.3 | 1,984.8 | 65,908.4 | 60,010.8 | 26,763.4 | 4,635.6 | 28,611.9 |
| 6 | 1,781.5 | 2,618.7 | 4,500.0 | 400.0 | 455.4 | 2,736.7 | 3,005.7 | 2,050.4 | 68,914.0 | 62,747.5 | 28,644.6 | 5,035.6 | 29,067.3 |
| 7 | 1,942.6 | 2,684.7 | 4,600.0 | 300.0 | 466.9 | 2,682.2 | 2,945.8 | 2,206.2 | 71,859.8 | 65,429.7 | 30,559.9 | 5,335.6 | 29,534.2 |
| 8 | 2,054.9 | 2,744.5 | 4,700.0 | 250.0 | 477.3 | 2,682.8 | 2,946.5 | 2,318.5 | 74,806.3 | 68,112.5 | 32,515.4 | 5,585.6 | 30,011.5 |
| 9 | 2,164.6 | 2,805.3 | 4,800.0 | 200.0 | 487.9 | 2,682.6 | 2,946.2 | 2,428.2 | 77,752.5 | 70,795.1 | 34,510.2 | 5,785.6 | 30,499.4 |
| 10 | 2,352.6 | 2,862.3 | 4,900.0 | 150.0 | 497.8 | 2,685.5 | 2,949.4 | 2,616.5 | 80,701.9 | 73,480.6 | 36,547.9 | 5,935.6 | 30,997.2 |

| Terminal year ending 2037-11-14 | Revenue | EBIT margin | D&A | Capex | WC investment | Other reinvest. | Net investment | Net borrowing | Owner cash | `g` | Reinvestment rate | `g / rate` | Balance-sheet ROIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O3 | 126,937.6 | 6.0% | 2,919.6 | 4,998.0 | 118.7 | 507.8 | 2,704.9 | 2,970.7 | 2,601.6 | 2.0% | 44.8% | **4.5%** | **8.2%** |

## O4 — Quality relapse

The main quality interruption occurs in period 2: deliveries fall to 450, BCA margin falls to negative 12%, and working capital absorbs $5 billion. Production subsequently recovers, but terminal returns remain below the hurdle.

**Value:** $13.97 per share; unfloored equity $11.601 billion, explicit PV negative $5.284 billion and terminal PV $6.215 billion. Zero-net-borrowing value is $0.00.

Period-one bridge:

`−1,547.9 + 2,295.4 − 4,500.0 − 2,000.0 − 478.2 + 5,143.0 = −1,087.7`

| T | End | Units | BCA rev. | BDS rev. | BGS rev. | Revenue | BCA OI | BDS OI | BGS OI | Corp. | EBIT | Margin | Interest | Pretax | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 620 | 41,850.0 | 31,651.4 | 22,141.9 | 95,643.3 | (1,674.0) | 949.5 | 3,874.8 | (1,912.9) | 1,237.5 | 1.3% | 2,467.4 | (1,229.9) | 0.0 | (1,547.9) |
| 2 | 2028-11-14 | 450 | 29,700.0 | 32,600.9 | 21,699.1 | 84,000.0 | (3,564.0) | 978.0 | 3,688.8 | (2,016.0) | (913.1) | (1.1%) | 2,946.7 | (3,859.9) | 0.0 | (3,859.9) |
| 3 | 2029-11-14 | 520 | 34,580.0 | 33,578.9 | 21,916.1 | 90,075.0 | (2,766.4) | 1,343.2 | 3,616.2 | (2,071.7) | 121.2 | 0.1% | 3,711.6 | (3,590.4) | 0.0 | (3,590.4) |
| 4 | 2030-11-14 | 590 | 39,530.0 | 34,586.3 | 22,573.5 | 96,689.8 | (1,185.9) | 1,729.3 | 3,724.6 | (2,127.2) | 2,140.9 | 2.2% | 4,184.0 | (2,043.1) | 0.0 | (2,043.1) |
| 5 | 2031-11-14 | 650 | 44,200.0 | 35,623.9 | 23,250.8 | 103,074.6 | 0.0 | 1,959.3 | 3,789.9 | (2,164.6) | 3,584.6 | 3.5% | 4,468.5 | (883.9) | 0.0 | (883.9) |
| 6 | 2032-11-14 | 680 | 46,920.0 | 36,514.5 | 23,832.0 | 107,266.5 | 938.4 | 2,190.9 | 3,860.8 | (2,145.3) | 4,844.7 | 4.5% | 4,621.2 | 223.5 | 11.2 | 212.4 |
| 7 | 2033-11-14 | 700 | 49,000.0 | 37,427.3 | 24,427.8 | 110,855.2 | 1,470.0 | 2,245.6 | 3,908.5 | (2,217.1) | 5,407.0 | 4.9% | 4,666.4 | 740.6 | 74.1 | 666.5 |
| 8 | 2034-11-14 | 715 | 50,765.0 | 38,175.9 | 24,916.4 | 113,857.3 | 1,776.8 | 2,290.6 | 3,986.6 | (2,277.1) | 5,776.8 | 5.1% | 4,709.9 | 1,066.9 | 160.0 | 906.8 |
| 9 | 2035-11-14 | 725 | 52,200.0 | 38,939.4 | 25,414.7 | 116,554.1 | 2,088.0 | 2,336.4 | 4,066.4 | (2,331.1) | 6,159.6 | 5.3% | 4,769.5 | 1,390.1 | 250.2 | 1,139.9 |
| 10 | 2036-11-14 | 735 | 53,655.0 | 39,523.5 | 25,795.9 | 118,974.4 | 2,146.2 | 2,371.4 | 4,127.3 | (2,379.5) | 6,265.5 | 5.3% | 4,924.0 | 1,341.5 | 281.7 | 1,059.8 |

| T | Common NI | D&A | Capex | WC invest. | Other reinvest. | Net invest. | Net borrow. | Owner cash | End debt | End invested capital | End PP&E | End NWC | End other capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1,547.9) | 2,295.4 | 4,500.0 | 2,000.0 | 478.2 | 4,682.8 | 5,143.0 | (1,087.7) | 51,697.0 | 47,071.1 | 19,161.4 | 885.6 | 27,024.2 |
| 2 | (3,859.9) | 2,184.0 | 4,200.0 | 5,000.0 | 420.0 | 7,436.0 | 8,166.8 | (3,129.1) | 59,863.8 | 54,507.1 | 21,177.4 | 5,885.6 | 27,444.2 |
| 3 | (3,590.4) | 2,432.0 | 4,000.0 | 3,000.0 | 450.4 | 5,018.4 | 5,511.5 | (3,097.2) | 65,375.4 | 59,525.5 | 22,745.3 | 8,885.6 | 27,894.5 |
| 4 | (2,043.1) | 2,513.9 | 4,100.0 | 1,000.0 | 483.4 | 3,069.5 | 3,371.2 | (1,741.5) | 68,746.5 | 62,595.0 | 24,331.4 | 9,885.6 | 28,378.0 |
| 5 | (883.9) | 2,576.9 | 4,200.0 | 0.0 | 515.4 | 2,138.5 | 2,348.7 | (673.7) | 71,095.2 | 64,733.5 | 25,954.5 | 9,885.6 | 28,893.4 |
| 6 | 212.4 | 2,681.7 | 4,300.0 | (500.0) | 536.3 | 1,654.7 | 1,817.3 | 375.0 | 72,912.5 | 66,388.1 | 27,572.9 | 9,385.6 | 29,429.7 |
| 7 | 666.5 | 2,771.4 | 4,400.0 | (500.0) | 554.3 | 1,682.9 | 1,848.3 | 831.9 | 74,760.8 | 68,071.0 | 29,201.5 | 8,885.6 | 29,984.0 |
| 8 | 906.8 | 2,846.4 | 4,500.0 | (250.0) | 569.3 | 1,972.9 | 2,166.7 | 1,100.7 | 76,927.5 | 70,043.9 | 30,855.1 | 8,635.6 | 30,553.3 |
| 9 | 1,139.9 | 2,913.9 | 4,600.0 | 0.0 | 582.8 | 2,268.9 | 2,491.9 | 1,362.9 | 79,419.4 | 72,312.8 | 32,541.2 | 8,635.6 | 31,136.0 |
| 10 | 1,059.8 | 2,974.4 | 4,700.0 | 100.0 | 594.9 | 2,420.5 | 2,658.4 | 1,297.6 | 82,077.8 | 74,733.3 | 34,266.8 | 8,735.6 | 31,730.9 |

| Terminal year ending 2037-11-14 | Revenue | EBIT margin | D&A | Capex | WC investment | Other reinvest. | Net investment | Net borrowing | Owner cash | `g` | Reinvestment rate | `g / rate` | Balance-sheet ROIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O4 | 120,759.0 | 5.3% | 3,019.0 | 4,770.5 | 131.0 | 603.8 | 2,486.4 | 2,730.7 | 1,248.1 | 1.5% | 49.5% | **3.0%** | **6.7%** |

## O5 — Capital reset

Production and margins deteriorate for three periods, after which a restructuring or coercive recapitalization occurs. The model uses no terminal value and assigns common shareholders zero recovery.

**Value:** unfloored negative $9.499 billion; reported value **$0.00 per share** after the common-equity floor. Explicit owner funding has a negative $20.170 billion PV before the $10.671 billion excess asset. Zero-borrowing value is also $0.00.

The financing path uses 100% of period-one net investment, 90% of period-two net investment and no new borrowing in period three. Together with the stub this draws approximately $9.85 billion, within the filed $10 billion revolvers. This is a judgment based on M3’s facility capacity, not a claim that lenders have committed to fund the outcome.

Period-one bridge:

`−3,171.1 + 2,311.0 − 3,500.0 − 2,500.0 − 924.4 + 4,613.4 = −3,171.1`

| T | End | Units | BCA rev. | BDS rev. | BGS rev. | Revenue | BCA OI | BDS OI | BGS OI | Corp. | EBIT | Margin | Interest | Pretax | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 600 | 39,900.0 | 31,042.7 | 21,497.0 | 92,439.7 | (1,995.0) | 310.4 | 3,654.5 | (2,033.7) | (63.8) | (0.1%) | 2,789.3 | (2,853.1) | 0.0 | (3,171.1) |
| 2 | 2028-11-14 | 420 | 27,300.0 | 29,490.5 | 20,422.2 | 77,212.7 | (3,276.0) | (589.8) | 3,063.3 | (2,162.0) | (2,964.4) | (3.8%) | 4,343.7 | (7,308.1) | 0.0 | (7,308.1) |
| 3 | 2029-11-14 | 350 | 22,400.0 | 26,541.5 | 18,379.9 | 67,321.4 | (3,360.0) | (1,327.1) | 2,389.4 | (2,356.2) | (4,653.9) | (6.9%) | 6,134.8 | (10,788.7) | 0.0 | (10,788.7) |

| T | Common NI | D&A | Capex | WC invest. | Other reinvest. | Net invest. | Net borrow. | Owner cash | End debt | End invested capital | End PP&E | End NWC | End other capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (3,171.1) | 2,311.0 | 3,500.0 | 2,500.0 | 924.4 | 4,613.4 | 4,613.4 | (3,171.1) | 51,102.2 | 46,993.2 | 18,020.6 | 1,447.2 | 27,525.4 |
| 2 | (7,308.1) | 2,084.7 | 2,500.0 | 4,000.0 | 772.1 | 5,187.4 | 4,668.6 | (7,826.9) | 55,770.8 | 52,180.6 | 18,435.9 | 5,447.2 | 28,297.5 |
| 3 | (10,788.7) | 1,817.7 | 1,500.0 | 3,000.0 | 673.2 | 3,355.5 | 0.0 | (14,144.3) | 55,770.8 | 55,536.1 | 18,118.2 | 8,447.2 | 28,970.7 |

The zero common recovery is a judgment: by the event date debt is $55.771 billion, operating invested capital is $55.536 billion, excess liquidity has been consumed by negative owner cash, and no residual value can be established for common shareholders. A restructuring with a negotiated equity recovery would increase O5, but no primary evidence establishes one.

# Assumption register and justifications

| Assumption | Definition and period | Value | Outcomes | Evidence and classification | Uncertainty |
|---|---|---|---|---|---|
| Equity hurdle | Treasury 10-year plus implied ERP | 5.15% + 4.41% = **9.56%** | All | M1–M2; sourced and derived | Both inputs change over time |
| Shares | Fully diluted common-equivalent shares, held constant | 830.549940m | All | M3; derived from cover shares plus disclosed potential shares | Actual conversion and treasury-stock effects |
| Excess assets | Cash and investments above $10bn operating minimum, excluding restricted cash | $10,671m | All | M3; judgment-derived | No balance sheet at valuation date |
| Invested capital | Debt + total equity − excess assets | $41,811m | All | M3; derived | Accounting capital is depressed by accumulated losses |
| Financing share | Debt / invested capital | 109.8276% | O1–O4 | Derived from M3 | Economically unstable because above 100% |
| O5 financing | Incremental debt share | 100%, 90%, 0% in periods 1–3 | O5 | M3 $10bn revolvers; judgment | Lender willingness in stress |
| Customer funding | Advances as share of inventory at Sep. 30 | `67,502 / 90,948 = 74.22%` | All | M3 balance sheet and Note 8; derived | Advances and inventory do not match contract by contract |
| BCA revenue | Delivery units × revenue-per-delivery proxy | Proxy begins $66.5m–$68m and ends $64m–$77m | All | TTM BCA revenue/deliveries from M3 and M5; judgment | Product mix, concessions and escalation |
| BDS/BGS revenue | Prior-year segment revenue × outcome growth | Shown in schedules | All | Backlog and latest growth in M3–M7; judgment | Timing of awards and fixed-price milestones |
| Segment margins | Segment operating income/revenue, including SBC | Shown annually | All | Five-year filings M3/M9, management targets M6–M7; judgment | Program charges and accounting quantity revisions |
| Corporate cost | Unallocated costs net of FAS/CAS as revenue share | Approximately 1.5%–3.5% | All | Latest TTM approximately 1.85%, M3; judgment | Pension and central R&D volatility |
| D&A | Revenue ratio | 2.0%–2.7% | All | 2021–2025 history 2.18%–3.44%, M9; judgment | Spirit integration and asset mix |
| Capex | Annual spending | $5bn near-term in O1–O3, then outcome paths | All | M7 target $5bn in 2027 and $4bn in 2028–2029; historical ratios M9 | New-aircraft or factory requirements |
| Working capital | Annual increase in operating NWC | From releases in O1 to large investment in O4–O5 | All | M3 Notes 7–8 and cash flows; judgment | Advance timing and deferred production costs |
| Other reinvestment | Supplier, distribution, development and other identified operating capital; acquisitions excluded | 0.3%–1.0% of revenue | All | M3–M9; judgment | Filing does not separately forecast it |
| Interest | Opening debt × outcome interest rate | O1 5.0%→4.8%; O2 5.1%→5.0%; O3 5.2%→5.8%; O4 5.3%→6.2%; O5 6.0%→11.0% | As shown | Q3 annualized interest/debt approximately 4.99%, M3/M5; judgment thereafter | Rating, maturity and market access |
| Tax | No benefit on losses; rates rise toward statutory 21% | 0% initially, 21% terminal | All | M7 says cash tax unlikely until early 2030s; judgment needed because owner-cash bridge lacks a deferred-tax addback | GAAP provision and cash tax can diverge |
| Other income | Excluded | 0 | All | Judgment to remove excess-asset income and volatile non-service pension results | May understate or overstate pension effects |
| Terminal growth | Mature nominal growth | O1 3.0%; O2 2.75%; O3 2.0%; O4 1.5% | Operating outcomes | Below M8’s roughly 4% longer-run nominal GDP combination; judgment | Aerospace share and pricing |
| O5 recovery | Common recovery following reset | 0 | O5 | Judgment from modeled debt, capital and cash consumption | Negotiated restructuring terms |

## Period-one deviations

O1–O3 capex is 21% above the annualized latest-quarter run rate but equals management’s approximately $5 billion 2027 target. O5 capex is 15% below the latest-quarter rate and 30% below that target because liquidity preservation is part of the outcome.

The margin forecasts differ substantially from the 0.42% ex-HRL run rate:

- O1 and O2 improve because deliveries, commercial mix and services revenue rise, although BCA remains negative in period 1.
- O3 and O4 show only modest improvement and retain negative BCA margins.
- O5 falls below zero as production and funding constraints begin.

No period-one revenue forecast is more than 10% from the latest-quarter annualized rate. D&A differs by less than 3%. Tax is held at zero rather than extrapolating Q3’s small benefit because no benefit is recognized on modeled losses and management expects cash taxes to remain limited.

## Financing and operating-capital interpretation

At September 30, customer advances funded 74.2% of reported inventory. They are therefore kept as operating liabilities in NWC, not debt. This funding is valuable but volatile: O1 and O2 release deferred production costs after the initial 2027 deposit decline; O3 continues investing in inventory; O4 and O5 rebuild inventory while advances fail to keep pace.

For O1–O4, every period’s net borrowing equals `L × net investment`, including the terminal year. Interest is charged on opening debt. The zero-borrowing valuation reruns each schedule with net borrowing set to zero and debt held at its opening level for interest purposes. Owners fund any negative owner cash at `r` without a share-count change.

## Terminal returns and moat support

O1’s terminal implied return on new capital is 16.3% and balance-sheet ROIC is 18.8%, both above `r = 9.56%`. O2’s corresponding returns are 11.3% and 14.2%. These excess returns are assigned to Commercial Airplanes and Global Services, not to O2’s impaired defense business. They rely on the Research stage’s structural moats:

- issued type certificates and regulatory standing;
- efficient-scale barriers in large commercial aircraft;
- installed-fleet switching costs;
- Boeing’s parts, maintenance and service ecosystem;
- customer-advance funding tied to delivery positions.

Those barriers remain operating beyond period 10 in O1 and O2. Time-boxed defense awards do not support terminal excess returns; BDS margins are faded to the outcome’s durable economics.

O3 and O4 have terminal implied returns of 4.5% and 3.0% and balance-sheet returns of 8.2% and 6.7%, all below `r`; no moat-based excess-return assumption is needed.

The balance-sheet ROIC measure is flattered by customer advances and by accounting that expenses much R&D rather than capitalizing it. The separate `g / reinvestment rate` measure is therefore the cleaner terminal check.

## Terminal-fade and rate sensitivities

The main terminal calculations use period-10 margin, D&A, capex, NWC and other-reinvestment ratios. The pre-fade sensitivity instead holds period-5 ratios through the terminal year.

| ID | Main value | Period-5 ratios held | `r − 100 bp` | `r + 100 bp` | Terminal PV |
|---|---:|---:|---:|---:|---:|
| O1 | $125.65 | $127.54 | $147.76 | $109.41 | $55,162.5m |
| O2 | 91.01 | 89.54 | 106.14 | 79.78 | 38,650.9m |
| O3 | 39.16 | 31.32 | 44.19 | 35.34 | 13,810.2m |
| O4 | 13.97 | 2.73 | 15.84 | 12.58 | 6,214.5m |
| O5 | 0.00 | Not applicable | 0.00 | 0.00 | 0 |

The O3 and O4 pre-fade sensitivities show that much of their reported value depends on eventual operating repair. O4’s positive main value also depends entirely on continued lender funding under the prescribed `L`; it floors at zero without net borrowing.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 | O1 | 33% → 33% | Not previously modeled → **$125.65** |
| M2 | O2 | 22% → 22% | Not previously modeled → **$91.01** |
| M3 | O3 | 30% → 30% | Not previously modeled → **$39.16** |
| M4 | O4 | 11% → 11% | Not previously modeled → **$13.97** |
| M5 | O5 | 4% → 4% | Not previously modeled → **$0.00** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated recovery | 33% | **$125.65** |
| O2 | Defense drag | 22% | **$91.01** |
| O3 | Bottleneck plateau | 30% | **$39.16** |
| O4 | Quality relapse | 11% | **$13.97** |
| O5 | Capital reset | 4% | **$0.00** |