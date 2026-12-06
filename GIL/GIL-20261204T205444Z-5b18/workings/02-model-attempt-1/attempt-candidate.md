**Gildan Activewear Inc. common shares, NYSE GIL | Valuation date December 4, 2026 | `r = 0.0508 + 0.0462 = 0.0970` | Treasury 10-year nominal par yield 5.08%, December 3, 2026 | Damodaran U.S. implied equity risk premium 4.62%, December 1, 2026, trailing 12 months with adjusted payout | 186.837581 million diluted shares | $112.792 million excess assets | `L = 56.7006%` displayed | Nominal USD millions and USD per share.** December 3 was the latest Treasury observation published when retrieved on December 4. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, December 3 row and 10-year column](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve), [NYU Stern, Damodaran Online, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

## Outcome schedules

All sources were retrieved December 4, 2026. Historical inputs identified as filed come from the cited sources. Forecast inputs are judgments unless identified as sourced. Schedule values, ratios and per-share values are derived. Schedule amounts are rounded to the nearest million. The [PowerShell model](/C:/Users/Dylan/projects/company-reports/GIL/GIL-20261204T205444Z-5b18/workings/02-model-valuation.ps1) uses decimal arithmetic and repeated multiplication for discounting. The calculation check returned 100 for $121 discounted twice at 10%, and all 40 annual operating balance sheets balanced before rounding. The [annual schedules](/C:/Users/Dylan/projects/company-reports/GIL/GIL-20261204T205444Z-5b18/workings/02-model-schedules.csv) retain the account-level roll-forwards.

### Opening position and period 1

- **Shares and operating capital.** Diluted shares are 185.203126 million common shares outstanding November 2 plus 0.027999 million options and 1.606456 million restricted share units, counted gross. Each unit is one NYSE common share. The series is held constant. The September operating invested-capital denominator of $7,013.887 million comprises $140 million minimum cash, $2,132.562 million trade working capital, $5,149.411 million owned PP&E, intangibles and goodwill, and negative $408.086 million other net operating assets. The debt numerator is $3,980.813 million less the $3.9 million hedge carrying adjustment. The script uses the unrounded quotient. [Gildan, Q3 2026 interim statements, balance sheet and notes 7, 9 and 13](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm), [Gildan, Q3 2026 MD&A, Outstanding Share Data](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit991q32026mda.htm).
- **Cash moved before valuation.** The opening debt estimate is $3,441.913 million after $475 million estimated net Australian divestiture proceeds and $60 million estimated operating cash swept to debt. Gildan announced approximately $490 million in gross USD proceeds for Hanes Australasia. The cash sweep uses the $725 million midpoint of FY26 free cash flow guidance less approximately $622 million through September and $18 million of expected refunds, prorated through December 4. A $30 million inventory release and $8 million net consumption of owned capital take opening operating invested capital to $6,975.887 million and operating book equity to $3,533.974 million. The December balance sheet and actual amount of the sweep were unavailable. [Gildan, Q3 2026 earnings release, Australian divestiture and Outlook](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000025/exhibit991q32026newsrelease.htm), [Gildan, Q3 2026 MD&A, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit991q32026mda.htm).
- **Excess assets.** September continuing cash of $249.908 million less $140 million operating cash and $46.116 million for the December dividend, plus $35 million estimated proceeds on $46.712 million of other held-for-sale assets and $14 million estimated net tariff collection, gives $112.792 million. The dividend’s November 25 record date preceded valuation. The timing and ultimate net amount of the remaining refund are uncertain. Previously recorded operating tariff receivables release through working capital. The Australian sale enters through lower debt. Forecast income excludes interest on excess cash and income from the sold business. [Gildan, Q3 2026 interim statements, notes 5, 7 and 14](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm), [Gildan, Q3 2026 earnings release, Outlook and Dividend](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000025/exhibit991q32026newsrelease.htm).
- **Financing and operating liabilities.** Debt interest is charged on opening debt, and existing financing is refinanced in A–D. September revolver headroom was approximately $1,182 million after $390.593 million of commercial paper and $27.4 million of letters of credit against the $1.6 billion commitment. Research’s approximately $1,209 million omitted the letters. Leases are operating rent. The model excludes right-of-use assets, the roughly $309 million lease liability, and right-of-use depreciation, and charges cash rent in EBIT. Pension and employee obligations are operating deferred compensation. Receivables sold under the asset-linked programs stay netted against receivables, with their discount charged in EBIT. [Gildan, Q3 2026 interim statements, notes 6, 7 and 9](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm), [Gildan, Q3 2026 MD&A, Capital Resources](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit991q32026mda.htm).
- **Period 1 bridge.** The year to December 4, 2027 combines 30 of 98 days from the remainder of FY26 Q4 and 335 of 364 days from FY27. The FY26 sales midpoint of $5,450 million less $4,215.067 million through September implies a $1,234.933 million Q4 and a $378.041 million stub. The stub uses 48% wholesale and 52% retail. The approximate 20% FY26 adjusted EBIT guide implies $156.6 million of Q4 EBIT after nine-month adjusted EBIT of $915.4 million and removal of $18 million of forecast refunds, a 12.7% Q4 margin. The stub carries about $26 million of capex from the full-year 3% sales guide less $78.495 million spent through September. The assumed FY27 annual wholesale and retail run rates are $2,670 million and $2,830 million in A, $2,780 million and $3,000 million in B, $2,540 million and $2,750 million in C, and $2,340 million and $2,790 million in D. They reflect different reorder and shelf outcomes after comparable-scope Q3 sales declines of 10.8% wholesale and 7.0% retail. P1 margins of 15.1%–16.0% reflect the soft stub, temporary cotton pressure and limited early savings. Management withdrew its prior 2028 objectives. [Gildan, Q3 2026 earnings release, pro forma channel supplemental information and 2026 Outlook](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000025/exhibit991q32026newsrelease.htm), [Gildan, Q3 2026 MD&A, Results of Operations](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit991q32026mda.htm).

### Forecast and cash-flow mechanics

Wholesale revenue is shipment units times net supplier price. Retail revenue is stocked programs and their unit turns times net supplier price, including the direct business within retail. The opening $3.65 wholesale and $3.05 retail prices per piece scale the volume indices. Gildan did not disclose realized channel prices, SKU counts, turns or unit costs, so the modeled prices are reference estimates. Returns, mix and trade terms are reflected in net prices or working capital. Both channels share factory and company overhead. Gildan reports one IFRS segment, with wholesale and retail as management channels. [Gildan, Q3 2026 earnings release, Supplemental Pro Forma Net Sales](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000025/exhibit991q32026newsrelease.htm), [Gildan, FY25 MD&A, Results of Operations](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000006/exhibit991-mdax2025.htm).

P7 contains a full downturn in A–D. Wholesale and retail sales fall 32% and 14%, respectively, from P6, including a 5.8% price cut. Consolidated revenue falls 22%–23%, and EBIT margin falls about 13 points as markdowns and underutilization hit together. P8 recovers 60% of the gap to normal activity and P9 rejoins the underlying volume path. The 2020 decline in Gildan sales was about 30%, promotional-product industry sales fell 19%, U.S. garment prices fell 5.8%, and Gildan’s adjusted operating margin fell from 13.8% to 0.9%. In the 2022–2023 restock reversal, U.S. apparel import volume fell 21.7%, Gildan released $143.2 million of inventory, and its adjusted margin fell from 19.7% to 17.3%. The model uses the more severe margin shock and a recovery spanning two periods. A recurring cost allowance reaches 1.5% of normal sales at P10 to retain a through-cycle margin. [PPAI, 2024 Sales Volume Report, p. 4](https://www.ppai.org/wp-content/uploads/2025/02/2024-PPAI-Sales-Volume-Report.pdf#page=4), [BEA, Garment PCE Price Index, 2019–2020](https://fred.stlouisfed.org/data/DGARRG3A086NBEA), [U.S. International Trade Administration, December 2023 apparel trade data, p. 1](https://www.trade.gov/sites/default/files/2024-02/Press%20Release%20Dec%202023%20Data%20Write-Up%20%26%20Tables.pdf), [Gildan, FY25 MD&A, Historical Operating Results](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000006/exhibit991-mdax2025.htm).

SBC is included in EBIT and net income. Owner cash flow is normalized net income less cash exit and legal charges, plus owned D&A, less capex, working-capital and other reinvestment, plus net borrowing. Borrowing is `L × net investment`, with negative borrowing when net investment is released. Common owners fund any shortfall at `r`. Minimum operating cash stays at $140 million. Closing other net operating assets are shared across A–D and equal −$402 million in P1, −$396 million in P2, −$390 million in P3, −$384 million in P4 and −$378 million thereafter. The progression reflects $6 million of incremental pension cash reinvestment per year in P1–P5. Closing invested capital equals operating cash, trade working capital, owned PP&E and intangibles including goodwill, plus other net operating assets. It also equals closing financing debt plus operating book equity.

### A — Integrated Basics

Restocking and steadier retail turns lift volume in P2. Shipment growth then slows as replenishment normalizes. Net price and plant utilization support 18%–19% margins ahead of the downturn. Normal fill rates, lower overlap and working-capital discipline support recovery after P7. The mature margin is 17.0% after the cycle allowance and partial leakage of the original savings. The owned network keeps its delivered-cost advantage. P5 and P10 revenue are 4.4% and 5.3% above research’s sizes, respectively, reflecting the modeled recovery and modest cumulative net pricing.

| USD millions except margin | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Wholesale revenue | 2,639 | 2,796 | 2,906 | 3,015 | 3,115 | 3,190 | 2,169 | 2,875 | 3,427 | 3,509 |
| Retail revenue | 2,801 | 2,979 | 3,109 | 3,237 | 3,358 | 3,463 | 2,978 | 3,392 | 3,768 | 3,859 |
| Revenue | 5,440 | 5,775 | 6,015 | 6,252 | 6,473 | 6,653 | 5,147 | 6,267 | 7,195 | 7,368 |
| Gross profit | 1,694 | 1,826 | 1,930 | 2,011 | 2,088 | 2,151 | 1,076 | 1,828 | 2,342 | 2,405 |
| SBC included | 41 | 43 | 45 | 47 | 49 | 50 | 39 | 47 | 54 | 55 |
| EBIT | 871 | 1,014 | 1,113 | 1,157 | 1,195 | 1,226 | 269 | 885 | 1,265 | 1,254 |
| EBIT margin | 16.0% | 17.5% | 18.5% | 18.5% | 18.5% | 18.4% | 5.2% | 14.1% | 17.6% | 17.0% |
| Interest | 189 | 184 | 189 | 192 | 195 | 198 | 200 | 188 | 196 | 207 |
| Tax | 113 | 142 | 162 | 172 | 180 | 185 | 12 | 126 | 192 | 189 |
| Normalized net income to common | 569 | 687 | 762 | 793 | 820 | 843 | 57 | 572 | 877 | 859 |
| Cash exit and legal costs | 40 | 22 | 8 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| D&A | 183 | 189 | 191 | 192 | 192 | 192 | 191 | 191 | 187 | 192 |
| Capex | 148 | 208 | 205 | 194 | 194 | 200 | 118 | 188 | 284 | 324 |
| Working-capital investment | −139 | 122 | 87 | 86 | 81 | 67 | −326 | 266 | 259 | 63 |
| Other reinvestment | 6 | 6 | 6 | 6 | 6 | 0 | 0 | 0 | 0 | 0 |
| Net borrowing | −95 | 83 | 60 | 53 | 50 | 42 | −226 | 149 | 202 | 111 |
| **Owner cash flow** | **602** | **602** | **708** | **752** | **781** | **811** | **229** | **458** | **723** | **774** |
| Closing trade working capital | 1,963 | 2,085 | 2,172 | 2,259 | 2,340 | 2,406 | 2,081 | 2,346 | 2,605 | 2,668 |
| Closing PP&E, intangibles and goodwill | 5,106 | 5,125 | 5,138 | 5,139 | 5,141 | 5,149 | 5,077 | 5,074 | 5,171 | 5,304 |
| Closing invested capital | 6,808 | 6,954 | 7,060 | 7,154 | 7,243 | 7,317 | 6,919 | 7,182 | 7,538 | 7,734 |
| Closing financing debt | 3,346 | 3,430 | 3,490 | 3,543 | 3,593 | 3,636 | 3,410 | 3,559 | 3,761 | 3,872 |
| Closing operating book equity | 3,461 | 3,525 | 3,571 | 3,611 | 3,650 | 3,682 | 3,509 | 3,623 | 3,777 | 3,862 |

Explicit owner cash flow is worth $4,021 million today and the terminal value is worth $4,358 million today. With excess assets, equity is worth **$45.45 per share**, also the unfloored value.

### B — Retail Share Gains

Additional shelf placements and better replenishment lift retail volume by 8.5% in P2 and 7.5% in P3, then slow as programs mature. Wholesale grows through premium mix and higher shipment volume. New packs and placements require more stock, distribution capacity and marketing. Higher plant throughput and net realization pay for that spending. The same utilization and markdown shock cuts margin in P7, followed by a recovery as shipments normalize. P10 margin settles at 18.3%. P5 and P10 revenue are 2.2% and 1.0% above research’s sizes, respectively. The model reaches the sizes through retail share gains in the same basics market.

| USD millions except margin | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Wholesale revenue | 2,740 | 2,906 | 3,080 | 3,233 | 3,373 | 3,502 | 2,382 | 3,205 | 3,875 | 3,996 |
| Retail revenue | 2,958 | 3,260 | 3,561 | 3,835 | 4,091 | 4,344 | 3,736 | 4,398 | 5,075 | 5,296 |
| Revenue | 5,698 | 6,167 | 6,641 | 7,067 | 7,464 | 7,846 | 6,117 | 7,603 | 8,950 | 9,292 |
| Gross profit | 1,774 | 1,971 | 2,171 | 2,334 | 2,489 | 2,642 | 1,354 | 2,340 | 3,082 | 3,221 |
| SBC included | 43 | 46 | 50 | 53 | 56 | 59 | 46 | 57 | 67 | 70 |
| EBIT | 888 | 1,074 | 1,234 | 1,329 | 1,417 | 1,504 | 348 | 1,139 | 1,675 | 1,698 |
| EBIT margin | 15.6% | 17.4% | 18.6% | 18.8% | 19.0% | 19.2% | 5.7% | 15.0% | 18.7% | 18.3% |
| Interest | 182 | 182 | 190 | 198 | 206 | 213 | 220 | 207 | 220 | 237 |
| Tax | 123 | 161 | 192 | 211 | 228 | 243 | 24 | 175 | 274 | 275 |
| Normalized net income to common | 583 | 732 | 852 | 920 | 984 | 1,048 | 104 | 757 | 1,182 | 1,186 |
| Cash exit and legal costs | 42 | 23 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| D&A | 189 | 199 | 207 | 213 | 217 | 222 | 227 | 231 | 233 | 242 |
| Capex | 186 | 290 | 292 | 297 | 299 | 306 | 171 | 281 | 384 | 423 |
| Working-capital investment | −27 | 178 | 180 | 162 | 151 | 146 | −380 | 390 | 412 | 130 |
| Other reinvestment | 6 | 6 | 6 | 6 | 6 | 0 | 0 | 0 | 0 | 0 |
| Net borrowing | −14 | 156 | 153 | 143 | 135 | 130 | −247 | 250 | 320 | 176 |
| **Owner cash flow** | **552** | **590** | **726** | **812** | **881** | **949** | **293** | **566** | **938** | **1,052** |
| Closing trade working capital | 2,076 | 2,254 | 2,434 | 2,596 | 2,747 | 2,892 | 2,512 | 2,902 | 3,314 | 3,444 |
| Closing PP&E, intangibles and goodwill | 5,138 | 5,228 | 5,313 | 5,397 | 5,478 | 5,562 | 5,507 | 5,557 | 5,708 | 5,890 |
| Closing invested capital | 6,952 | 7,227 | 7,497 | 7,748 | 7,986 | 8,216 | 7,781 | 8,221 | 8,785 | 9,096 |
| Closing financing debt | 3,428 | 3,584 | 3,737 | 3,880 | 4,015 | 4,145 | 3,898 | 4,148 | 4,468 | 4,644 |
| Closing operating book equity | 3,523 | 3,642 | 3,760 | 3,869 | 3,972 | 4,071 | 3,883 | 4,073 | 4,317 | 4,452 |

Explicit owner cash flow is worth $4,449 million today and the terminal value is worth $6,029 million today. With excess assets, equity is worth **$56.68 per share**, also the unfloored value.

### C — Cost Parity

Comparable sourcing and service erode the owned network’s economic advantage. Wholesale units fall through P4, and low net price increases fail to keep pace with costs. Conversion costs rise relative to shipment value as lines lose load and the company rationalizes capacity. Integration savings run out by P5. P7 produces an operating loss and a $92 million owner contribution. Shipments and utilization recover, while the competitive price gap persists. Replacement capex and ongoing conversion costs support a 9.9% mature operating margin. P5 and P10 revenue are 2.5% and 1.6% above research’s sizes, respectively.

| USD millions except margin | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Wholesale revenue | 2,519 | 2,504 | 2,469 | 2,454 | 2,464 | 2,498 | 1,699 | 2,212 | 2,579 | 2,605 |
| Retail revenue | 2,727 | 2,758 | 2,788 | 2,824 | 2,864 | 2,907 | 2,500 | 2,797 | 3,040 | 3,086 |
| Revenue | 5,247 | 5,261 | 5,257 | 5,278 | 5,328 | 5,405 | 4,199 | 5,009 | 5,620 | 5,691 |
| Gross profit | 1,618 | 1,603 | 1,572 | 1,538 | 1,527 | 1,530 | 712 | 1,224 | 1,534 | 1,532 |
| SBC included | 39 | 39 | 39 | 40 | 40 | 41 | 31 | 38 | 42 | 43 |
| EBIT | 820 | 820 | 780 | 730 | 702 | 692 | −19 | 392 | 612 | 564 |
| EBIT margin | 15.6% | 15.6% | 14.8% | 13.8% | 13.2% | 12.8% | −0.5% | 7.8% | 10.9% | 9.9% |
| Interest | 231 | 222 | 221 | 220 | 219 | 219 | 219 | 206 | 212 | 219 |
| Tax | 104 | 108 | 104 | 96 | 93 | 91 | 0 | 36 | 77 | 66 |
| Normalized net income to common | 485 | 490 | 455 | 414 | 390 | 382 | −238 | 150 | 323 | 278 |
| Cash exit and legal costs | 50 | 40 | 22 | 14 | 0 | 0 | 0 | 0 | 0 | 0 |
| D&A | 178 | 176 | 172 | 168 | 163 | 160 | 157 | 153 | 146 | 148 |
| Capex | 138 | 147 | 126 | 127 | 128 | 130 | 84 | 120 | 188 | 214 |
| Working-capital investment | −193 | 8 | 2 | 11 | 20 | 29 | −265 | 182 | 163 | 27 |
| Other reinvestment | 6 | 6 | 6 | 6 | 6 | 0 | 0 | 0 | 0 | 0 |
| Net borrowing | −129 | −8 | −21 | −14 | −5 | −1 | −191 | 85 | 116 | 53 |
| **Owner cash flow** | **533** | **456** | **449** | **410** | **394** | **383** | **−92** | **85** | **234** | **238** |
| Closing trade working capital | 1,910 | 1,918 | 1,920 | 1,931 | 1,951 | 1,980 | 1,715 | 1,897 | 2,060 | 2,087 |
| Closing PP&E, intangibles and goodwill | 5,102 | 5,073 | 5,027 | 4,986 | 4,951 | 4,921 | 4,848 | 4,815 | 4,857 | 4,924 |
| Closing invested capital | 6,749 | 6,735 | 6,697 | 6,673 | 6,664 | 6,662 | 6,325 | 6,474 | 6,679 | 6,773 |
| Closing financing debt | 3,313 | 3,305 | 3,284 | 3,270 | 3,265 | 3,264 | 3,073 | 3,157 | 3,274 | 3,327 |
| Closing operating book equity | 3,436 | 3,429 | 3,413 | 3,403 | 3,399 | 3,398 | 3,252 | 3,317 | 3,406 | 3,446 |

Explicit owner cash flow is worth $2,145 million today and the terminal value is worth $1,291 million today. With excess assets, equity is worth **$18.99 per share**, also the unfloored value.

### D — Distributor Reset

Wholesale sell-in shrinks as channel inventory and terms reset. Wholesale units fall 6% in P2, after a smaller initial base in P1. Reorders then resume against sell-through from P3. Retail retains its replenishment trajectory. The reset takes out some factory load and adds cash remediation costs. The core plants retain their delivered-cost advantage as volume recovers. The mature 15.3% operating margin reflects the smaller wholesale base and recurring cycle allowance. P5 and P10 revenue are 3.8% and 1.7% above research’s sizes, respectively.

| USD millions except margin | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Wholesale revenue | 2,335 | 2,215 | 2,311 | 2,413 | 2,508 | 2,576 | 1,752 | 2,322 | 2,759 | 2,811 |
| Retail revenue | 2,764 | 2,932 | 3,059 | 3,186 | 3,304 | 3,408 | 2,931 | 3,338 | 3,708 | 3,797 |
| Revenue | 5,099 | 5,147 | 5,370 | 5,599 | 5,812 | 5,984 | 4,682 | 5,660 | 6,466 | 6,609 |
| Gross profit | 1,546 | 1,562 | 1,660 | 1,745 | 1,821 | 1,872 | 940 | 1,582 | 2,016 | 2,058 |
| SBC included | 38 | 39 | 40 | 42 | 44 | 45 | 35 | 42 | 48 | 50 |
| EBIT | 769 | 816 | 901 | 956 | 1,000 | 1,025 | 196 | 717 | 1,031 | 1,009 |
| EBIT margin | 15.1% | 15.9% | 16.8% | 17.1% | 17.2% | 17.1% | 4.2% | 12.7% | 15.9% | 15.3% |
| Interest | 213 | 207 | 208 | 208 | 210 | 213 | 215 | 202 | 210 | 221 |
| Tax | 92 | 105 | 123 | 136 | 145 | 149 | 0 | 95 | 151 | 145 |
| Normalized net income to common | 463 | 504 | 569 | 613 | 644 | 663 | −19 | 420 | 670 | 643 |
| Cash exit and legal costs | 105 | 65 | 9 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| D&A | 174 | 173 | 175 | 176 | 175 | 175 | 174 | 173 | 168 | 172 |
| Capex | 135 | 154 | 156 | 157 | 163 | 168 | 98 | 158 | 239 | 270 |
| Working-capital investment | −139 | 30 | 6 | 85 | 79 | 64 | −289 | 239 | 233 | 54 |
| Other reinvestment | 6 | 6 | 6 | 6 | 6 | 0 | 0 | 0 | 0 | 0 |
| Net borrowing | −98 | 10 | −4 | 41 | 41 | 33 | −207 | 127 | 173 | 86 |
| **Owner cash flow** | **433** | **431** | **564** | **582** | **613** | **638** | **139** | **323** | **538** | **578** |
| Closing trade working capital | 1,964 | 1,994 | 1,999 | 2,084 | 2,163 | 2,228 | 1,939 | 2,178 | 2,411 | 2,465 |
| Closing PP&E, intangibles and goodwill | 5,102 | 5,083 | 5,064 | 5,045 | 5,032 | 5,025 | 4,950 | 4,936 | 5,007 | 5,105 |
| Closing invested capital | 6,804 | 6,821 | 6,813 | 6,885 | 6,958 | 7,015 | 6,651 | 6,875 | 7,179 | 7,332 |
| Closing financing debt | 3,344 | 3,354 | 3,350 | 3,390 | 3,432 | 3,464 | 3,258 | 3,385 | 3,557 | 3,644 |
| Closing operating book equity | 3,459 | 3,467 | 3,464 | 3,495 | 3,526 | 3,551 | 3,393 | 3,490 | 3,622 | 3,688 |

Explicit owner cash flow is worth $3,023 million today and the terminal value is worth $3,243 million today. With excess assets, equity is worth **$34.15 per share**, also the unfloored value.

### E — Distressed Restructuring

Failure is modeled in P2 after an additional $300 million in financing draws. Shutdown and sale proceeds include cash after the declared dividend, 75% of trade receivables, 47% of inventory, 60% of owned PP&E, $1,100 million for transferable brands and customer assets and $35 million for other held-for-sale property. These are recovery judgments applied to the opening asset base. Claim priority and asset realizations would depend on jurisdiction and enforcement. Delta Apparel’s filing and Fruit of the Loom’s court-supervised sale establish how assets can retain value while common equity loses its claim. Neither supplies directly transferable recovery rates. [Delta Apparel, June 2024 Form 8-K, Item 1.03](https://www.sec.gov/Archives/edgar/data/1101396/000143774924021637/dla20240619_8k.htm), [Fruit of the Loom, 2002 Form 10-Q, bankruptcy and sale discussion](https://www.sec.gov/Archives/edgar/data/1067983/000095015002000743/a83678e10vq.htm), [Gildan, Q3 2026 interim statements, balance sheet and debt note](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm).

| Recovery at end of P2 | USD millions |
|---|---:|
| Cash after declared dividend | 204 |
| Receivables and inventory proceeds | 1,712 |
| Owned PP&E proceeds | 785 |
| Brand, customer and other property proceeds | 1,135 |
| Gross proceeds | 3,836 |
| Financing debt | −3,742 |
| Other creditor and priority claims | −1,250 |
| Distress and sale costs | −160 |
| Residual before equity floor | −1,316 |
| Common recovery | 0 |

No owner distribution is assumed before failure. The unfloored present value is **−$5.85 per share** and the common recovery is **$0.00 per share**. Gross proceeds would need to rise by approximately $1.32 billion at unchanged claims to reach common.

### Terminal year and present value

Period 10 ends December 4, 2036. P10 revenue growth is 2.41% in A, 3.82% in B, 1.27% in C and 2.20% in D. Each is within two percentage points of `g = 2.50%`. The ten-period forecast therefore reaches the terminal range in every going concern. P11 grows revenue by `g`, keeps P10 EBIT margin, and uses opening P11 debt for interest. P11 net investment is `(g / R) × NOPAT`. Terminal owner cash flow deducts that investment and adds the portion funded by debt. The terminal value divides that annual cash flow by `0.0970 − 0.0250`. P10 capex already converges to the investment required by these terminal economics.

| P11 and valuation, USD millions except rates | A | B | C | D |
|---|---:|---:|---:|---:|
| Revenue | 7,552 | 9,524 | 5,833 | 6,774 |
| EBIT | 1,286 | 1,740 | 578 | 1,034 |
| Interest | 213 | 246 | 223 | 226 |
| Tax | 193 | 281 | 69 | 149 |
| Net income to common | 880 | 1,213 | 287 | 660 |
| NOPAT | 1,054 | 1,413 | 466 | 844 |
| Cost of equity `r` | 9.70% | 9.70% | 9.70% | 9.70% |
| Return on new capital `R` | 13.00% | 13.00% | 9.70% | 13.00% |
| NOPAT reinvested | 19.23% | 19.23% | 25.77% | 19.23% |
| D&A | 196 | 248 | 152 | 176 |
| Capex | 332 | 433 | 220 | 277 |
| Working-capital investment | 67 | 86 | 52 | 62 |
| Net investment | 203 | 272 | 120 | 162 |
| Net borrowing | 115 | 154 | 68 | 92 |
| Owner cash flow | 792 | 1,096 | 235 | 589 |
| Terminal value at P10 | 10,999 | 15,216 | 3,257 | 8,186 |
| PV of terminal value | 4,358 | 6,029 | 1,291 | 3,243 |
| PV of P1–P10 owner cash flow | 4,021 | 4,449 | 2,145 | 3,023 |
| Excess assets | 113 | 113 | 113 | 113 |
| Total common equity PV | 8,492 | 10,591 | 3,548 | 6,380 |

Gildan’s FY24 adjusted EBIT of $695.6 million, taxed at 18% and divided by average FY23–FY24 debt plus equity, gives a derived historical return of **19.22%**. The invested-capital base averages $1,957.457 million equity plus $985 million debt in FY23 and $1,456.651 million equity plus $1,535.870 million debt in FY24. This is a historical gross-capital check from before Hanes. Gildan’s separately defined return on net assets was 16.2%, 17.9% and 15.4% in FY23–FY25. Damodaran’s January 2026 U.S. apparel benchmark across 35 firms was 15.81% after tax on lease-adjusted capital. A, B and D use 13% on new capital to allow for competition, higher ongoing reinvestment and the limits of extending legacy returns to the combined footprint. C earns `r` on new capital as cost parity takes hold. [Gildan, FY25 MD&A, Adjusted Operating Income and Return on Net Assets](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000006/exhibit991-mdax2025.htm), [Gildan, FY25 annual statements, comparative balance sheets and financial debt](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000006/gil-20251228_d2.htm), [NYU Stern, Damodaran, Return on Capital by Sector, January 2026 Apparel row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html).

## Material assumptions

The ranges are evidence judgments in units of the underlying drivers. Offsets apply to the annual path unless a period is specified. The PowerShell script reruns each endpoint independently and retains the other inputs at their middle values. The five biggest ranges by weighted-value spread appear in the Evidence table.

| Assumption | Outcomes and middle figure | Range and evidence |
|---|---|---|
| Realized unit pricing | A–D. Annual wholesale and retail increases are 1.4% and 1.3% in A, 1.7% and 1.6% in B, 0.4% and 0.7% in C, and 0.9% and 1.3% in D. | Common offset of −0.70 to +0.60 percentage points annually. Manufacturer price increases, distributor substitution and promotional pricing bound what can reach Gildan’s invoice. See N1. |
| Wholesale unit growth | A–D. Outside the cycle, P2 to P10 volume growth changes from 4.5% to 1.0% in A, 4.3% to 1.4% in B, −1.0% to 0.6% in C and −6.0% to 1.0% in D. | Common growth offset of −1.60 to +1.30 points. Q3 weakness and the earlier restock reversal bound the downside. Premium printwear and replenishment provide the upside mechanism. Weighted endpoints $37.79 and $41.53. [Gildan, Q3 2026 MD&A, Net Sales and Wholesale](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit991q32026mda.htm), [ITA, December 2023 trade data, p. 1](https://www.trade.gov/sites/default/files/2024-02/Press%20Release%20Dec%202023%20Data%20Write-Up%20%26%20Tables.pdf). |
| Retail placements and turns | A–D. P2 to P10 volume growth changes from 5.0% to 1.1% in A, 8.5% to 2.7% in B, 0.4% to 0.8% in C and 4.7% to 1.1% in D. B’s incremental placement effect is 1.00×. | The tested B range is 0.45×–1.45× its incremental placement effect. Pack expansion can bring real unit gains. The filings give no contracted number of doors or repeat turns. Weighted endpoints $39.20 and $40.27. [Gildan, Q2 2026 earnings materials, Retail and product launches](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000019/exhibit991q22026mda.htm), [Gildan, Q3 2026 MD&A, Net Sales and Retail](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit991q32026mda.htm). |
| Fiber, conversion and delivered cost | A–D. At reference prices, wholesale and retail fiber cost 15.5% and 13.6%, conversion 29.8% and 31.2%, and distribution, duty and freight 8.8% and 10.2%. Normal cost inflation is 1.2%. The middle structural offset is zero. Conversion adds about 1.7 points late in C and 0.4 in D, while B gains about 0.7 points with throughput. | Structural offset of −1.60 to +2.50 points of reference-price unit revenue. The filed gross margin, tariff experience and operating footprint anchor the aggregate. Cost-line percentages are allocations because Gildan provides no channel cost split. See N2. |
| Temporary cotton carry | A–D. Adds 0.8 points of reference-price unit revenue in P1 and 0.4 in P2. | 0–1.60 points in P1, half that in P2. Weighted endpoints $39.99 and $39.53. Crop cost, purchase lags and hedges create this span. See N2. |
| Fixed load, selling and SBC | A–D. Factory overhead is 12.2% of normal sales, fixed SG&A 5.7%, rent 1.3%, and variable selling 6.8% of wholesale and 10.2% of retail. B adds 1.0 point of retail marketing and C saves 0.3. SBC is 0.75% of sales, about $41 million in A P1. | Fixed-load offset of −1.10 to +1.30 points of normal sales. The rent rate is anchored to $53.6 million in nine-month lease cash payments and $77.152 million due over the next 12 months. Fixed and variable cost allocations are estimated from group statements. See N3. [Gildan, Q3 2026 interim statements, lease and share-based compensation disclosures](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm). |
| Retained integration savings | A–D. The common $120 million recurring savings capacity is scaled by the program captured in each path. P1 to P10 savings change from $38 million to $110 million in A, $44 million to $134 million in B, $24 million to zero in C and $32 million to $94 million in D. | $45 million–$180 million. Actual closures support savings. Volume, merchandising and stranded costs determine how much becomes incremental earnings. See N4. |
| Tax and usable credits | A–D. Recurring rates are 18.0%, 18.8%, 19.3% and 18.4%, respectively. Recognized credits lower modeled cash tax by $10 million, $7 million, $4 million and $2 million in P1–P4. | Common base rate 15%–23%, with outcome offsets maintained. FY24 and FY25 cash taxes were $47.949 million and $29.465 million, versus $99.608 million in the first nine months of FY26 on the consolidated cash-flow statement. Effective accrual rates were 22.0% in FY24, 16.4% in FY25 and 12.9% YTD FY26, or 16.0% adjusted. The finite benefit is anchored to $22.952 million of FY25 recognized deferred tax assets. The model assigns no immediate group benefit to a loss period, given jurisdictional uncertainty. See N5. [Gildan, FY25 annual statements, cash flows and note 20](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000006/gil-20251228_d2.htm), [Gildan, Q3 2026 MD&A, Income Taxes and Adjusted Results](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit991q32026mda.htm). |
| Trade capital | A–D. Typical receivables are 16% of wholesale and 19% of retail revenue before outcome offsets. Inventories use 30.2% and 40.2% of channel revenue, respectively, with cycle and path adjustments. Prepaids and payables use approximately 3% and 19.8% of sales. Factoring cost is 0.58% of sales against about 0.64% YTD. | Net trade-capital offset of −4.30 to +5.00 points of sales. The bounds reflect prior destocking and the acquired retail pack and assortment burden. Weighted endpoints $40.73 and $38.63. [Gildan, Q3 2026 interim statements, balance sheet and note 6](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm), [Gildan, FY25 MD&A, Working Capital](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000006/exhibit991-mdax2025.htm). |
| Owned D&A, capex and other investment | A–D. Owned depreciation uses 2.55% of normal sales with acquired amortization fading from $44 million to $12 million by P8. D&A reaches 2.6% of sales in P9–P10. P2/P3 capex is 3.6%/3.4% in A, 4.7%/4.4% in B, 2.8%/2.4% in C and 3.0%/2.9% in D. P10 capex is 4.40%, 4.55%, 3.76% and 4.09%, respectively. | Capex offset of −0.50 to +1.20 points before convergence. Weighted endpoints $40.40 and $38.22. Replacement, distribution, Bangladesh capacity and B’s new programs drive spending. The late increase funds growth at the modeled return and trade-capital intensity. The $6 million annual pension catch-up in P1–P5 is other reinvestment. Acquired assets roll down through D&A and the forecast carries no further acquisition. [Gildan, Q3 2026 interim statements, Cash Flows, PP&E and employee benefits](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm), [Gildan, Q3 2026 earnings release, 2026 Outlook](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000025/exhibit991q32026newsrelease.htm). |
| Cash transition and distributor claims | A–D. Exit spending totals $70 million, $74 million, $126 million and $79 million, respectively. D adds $100 million of cash legal and remediation expense, $60 million in P1 and $40 million in P2. | D claims range $25 million–$250 million, with weighted endpoints $39.81 and $39.65. The filing establishes uncertainty and potential remediation. The allegations and the ultimate amount remain unresolved. Known restructuring charges and executed closures anchor the transition amounts. [Gildan, Q2 2026 interim statements, restructuring note](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000019/exhibit992q22026fs.htm), [Gildan, Q3 2026 MD&A, SEC Requests and Legal Proceedings](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit991q32026mda.htm). |
| Cash interest and incremental borrowing | A–D. A pays 5.50%, B 5.30%, C 6.70% and D 6.20%. Existing debt refinances. Incremental financing follows the September debt share. | Base rate 4.80%–6.90% with the scenario spreads carried through. Weighted endpoints $41.02 and $37.23. Amortized interest of $52.206 million in Q3 and $158.667 million YTD, the disclosed facilities and the reduced debt base anchor the middle. [Gildan, Q3 2026 interim statements, financial expenses and notes 7 and 9](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm). |
| Cycle and recovery | A–D. P7 sales shock at 1.00× the historical calibration described above. P8 recovers 60% of the gap. The mature cost reserve reaches 1.5% of normal sales. | Depth 0.89×–1.19×, spanning the smaller apparel restock reversal indicators and a Gildan trough closer to 2020. Weighted endpoints $39.97 and $39.38. [PPAI, 2024 Sales Volume Report, p. 4](https://www.ppai.org/wp-content/uploads/2025/02/2024-PPAI-Sales-Volume-Report.pdf#page=4), [ITA, December 2023 trade data, p. 1](https://www.trade.gov/sites/default/files/2024-02/Press%20Release%20Dec%202023%20Data%20Write-Up%20%26%20Tables.pdf). |
| Terminal growth and return | A–D. `g` is 2.50%. `R` is 13.00% in A, B and D and 9.70% in C. | `g` range 1.50%–3.10%, with weighted endpoints $37.99 and $41.08. The midpoint combines the Fed’s 2% inflation objective, CBO population growth of about 0.3% in the first decade and modest real mix growth. `R` range 10.70%–16.50% where the moat survives, from modest excess returns to near the apparel benchmark. Weighted endpoints $39.20 and $40.31. [Federal Reserve, Statement on Longer-Run Goals, January 2026](https://www.federalreserve.gov/newsevents/pressreleases/monetary20260128a.htm), [CBO, The Demographic Outlook, summary](https://www.cbo.gov/publication/61879), [NYU Stern, January 2026 Apparel return on capital](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html). |
| Opening capital and excess assets | A–E as applicable. Minimum cash $140 million, pre-date cash sweep $60 million, Australian-sale net receipts $475 million, and net future tariff collection $14 million. | Ranges $100–$190 million for cash, $0–$78 million for sweep, $440–$490 million for disposal, and $0–$16 million for refund. The endpoints reflect seasonal cash demands, the maximum practical prorated sweep, announced gross receipts and collection risk. Each moves weighted value by about $0.50 or less across its range. [Gildan, Q3 2026 interim statements, balance sheet and divestiture notes](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm), [Gildan, Q3 2026 release, Outlook and divestiture](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000025/exhibit991q32026newsrelease.htm). |
| Distress realization and priority | E. P2 realization and the asset and claim figures in E’s schedule. | A combined $1.32 billion increase in net proceeds is needed for common recovery. The primary comparables establish the restructuring mechanism. Jurisdiction-level creditor priorities and bids for the combined Gildan and Hanes assets remain unavailable. [Delta Apparel, June 2024 Form 8-K, Item 1.03](https://www.sec.gov/Archives/edgar/data/1101396/000143774924021637/dla20240619_8k.htm), [Fruit of the Loom, 2002 Form 10-Q, bankruptcy and sale](https://www.sec.gov/Archives/edgar/data/1067983/000095015002000743/a83678e10vq.htm). |

## Research on the five largest sensitivities

**N1. Net unit pricing.** The BLS U.S. apparel manufacturing producer-price index rose from 137.534 in October 2025 to 142.410 in October 2026, a derived 3.5% increase. A decorator’s public 144-plus quantity sheet lists Gildan Heavy Cotton at $5.74 and Port & Company Core Cotton at $5.66 with first decoration included. The pair shows a close substitute at a slightly lower buyer-facing price. Gap also reported weaker average unit retail at Old Navy and increased promotions. The manufacturing index supports the upper side of the range, while the close substitute and retailer results support the lower side. The evidence leaves Gildan’s net invoice prices unsettled. Retain the path-specific increases. [BLS, Apparel Manufacturing PPI PCU315315, October observations via FRED](https://fred.stlouisfed.org/data/PCU315315), [Custom Bulk Apparel, Published Pricing Sheet, p. 1](https://custombulkapparel.com/api/public/pricing-sheet#page=1), [Gap Inc., Q3 2026 Earnings Release, Old Navy and Merchandise Margin](https://www.sec.gov/Archives/edgar/data/39911/000162828026075088/q32026eprexhibit991.htm).

**N2. Landed unit cost.** The USDA’s November forecast put the 2026/27 upland cotton price at 76 cents per pound versus 62.2 cents in 2025/26, a derived 22.2% increase. The November forecast itself fell from 77 cents, and available evidence leaves Gildan’s timing and hedge coverage uncertain. Gap’s October 10-Q records lower unit cost from lower tariffs. USTR’s proposed Bangladesh remedy identifies an additional charge and a route to reduced rates, leaving a permanent company-level burden unsettled. Keep the structural cost offset at zero. Add 0.8 points of reference-price unit sales in P1 and 0.4 points in P2 for cotton purchase and inventory lags. At final model settings, this change takes weighted value from $39.99 to $39.76 and affects every going concern. [USDA, WASDE-677, November 10, 2026, U.S. Cotton Supply and Use, p. 17](https://www.usda.gov/oce/commodity/wasde/wasde1126.pdf#page=17), [Gap Inc., October 2026 Form 10-Q, MD&A, Cost of Goods Sold](https://www.sec.gov/Archives/edgar/data/39911/000162828026075650/gap-20261031.htm), [USTR, Proposed Action on Bangladesh Excess Capacity, p. 17](https://ustr.gov/sites/default/files/files/Press/Releases/2026/Bangladesh%20FRN.pdf#page=17).

**N3. Fixed overhead.** Standalone Hanes lowered absolute SG&A and improved its adjusted operating margin by 45 basis points in Q3 2025 despite a 4.9% decline in organic constant-currency sales. That shows a degree of near-term cost flexibility. Gildan’s Q2 facility closures also generated lease and distribution exit charges, revealing overlap and stranded cash costs during the transition. The disclosures support eventual removal of identifiable costs and leave the continuing fixed cost per unit unsettled. Keep the fixed-load rates and carry the identified savings through N4. [Hanesbrands, Q3 2025 Earnings Release, pp. 2–3](https://www.sec.gov/Archives/edgar/data/1359841/000135984125000039/hbi-20250927xex991.htm), [Gildan, Q2 2026 interim statements, restructuring note](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000019/exhibit992q22026fs.htm).

**N4. Retained savings.** Gildan’s Q2 restructuring note records $39.0 million of severance and related charges and $71.9 million of equipment write-offs following facility actions. The new evidence supports a real reduction in footprint. Standalone Hanes offers the other side. International adjusted margin fell roughly 230 basis points in Q3 2025 as lower volume and spending offset initiatives, while U.S. adjusted margin improved about 20 basis points. The announced $250 million gross program includes roughly $100 million targeted for 2026, leaving about $150 million of gross capacity beyond that target. The model retains $120 million of recurring incremental capacity, scaled by the path. Actual savings retained after service costs and marketing remain uncertain. [Gildan, Q2 2026 interim statements, restructuring note](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000019/exhibit992q22026fs.htm), [Gildan, Q3 2026 earnings release, integration and Outlook](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000025/exhibit991q32026newsrelease.htm), [Hanesbrands, Q3 2025 Earnings Release, segment operating results](https://www.sec.gov/Archives/edgar/data/1359841/000135984125000039/hbi-20250927xex991.htm).

**N5. Cash tax.** Canadian and Barbadian guidance describe a 15% minimum or top-up framework, while U.S. federal corporation tax is 21%. Gildan reports a 26.5% Canadian statutory comparison rate. Hanes’s pre-deal U.S. deferred-tax valuation allowance release shows a route to cash benefits where income is earned in the relevant entity. Gildan’s FY25 disclosures leave roughly $1 billion of potential tax benefits unrecognized. The geography of future taxable income and use of those assets remain unsettled. Keep an 18% base recurring rate with scenario adjustments and a finite $23 million credit schedule. [Canada Revenue Agency, About the Global Minimum Tax](https://www.canada.ca/en/services/taxes/excise-taxes-duties-and-levies/global-minimum-tax/about.html), [Barbados Revenue Authority, June 11 top-up tax guidance](https://bra.gov.bb/News/Press-Releases/BRA-Releases-Guidance-Documents-on), [IRS, Form 1120 Instructions, Schedule J](https://www.irs.gov/instructions/i1120), [Hanesbrands, Q3 2025 Earnings Release, income tax item](https://www.sec.gov/Archives/edgar/data/1359841/000135984125000039/hbi-20250927xex991.htm), [Gildan, FY25 annual statements, note 20](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000006/gil-20251228_d2.htm).

## Persistence

| ID | Last period and its operating margin | What the margin rests on | Moat beyond it | Return on new capital `R` | Benchmark or peer for `R` |
|---|---|---|---|---:|---|
| A | P10, 17.0% | Mature net prices and normal plant utilization, $110 million of retained savings and a recurring cycle allowance | Integrated manufacturing network and pooled volumes support low delivered cost and assortment depth | 13.00% | U.S. apparel lease-adjusted return 15.81%, Gildan FY24 derived 19.22% |
| B | P10, 18.3% | Higher unit throughput and favorable mix absorb extra brand spend and inventory cost, with $134 million retained savings and the cycle allowance | Integrated manufacturing at higher throughput. Retail placements support volume | 13.00% | Same apparel benchmark and Gildan historical check |
| C | P10, 9.9% | Ongoing price concessions, 1.7-point conversion drag and owned-capacity rationalization, with replacement spending sufficient to support volume | None | 9.70% | None |
| D | P10, 15.3% | Smaller wholesale base, lower factory absorption, recurring cycle costs and $94 million retained savings | Core integrated plants keep their delivered-cost advantage after the distributor reset | 13.00% | Same apparel benchmark and Gildan historical check |

## Evidence

Weighted values are the one-at-a-time reruns at the low and high **input** endpoints, in that order, using the final model for the other inputs. The tests were specified before the additional research.

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence, cited | Figure after and why |
|---|---|---|---|---|---|---|
| N1 | Realized net price growth, A–D | Zero offset to outcome paths, −0.70 to +0.60 points annually | $30.79 / $47.79 | Repeated realization at stable turns would raise it. Competitive quotes, price reductions and more promotion would lower it. | Factory PPI +3.5%, close decorated-blank substitute, softer Old Navy retail pricing. [BLS apparel PPI](https://fred.stlouisfed.org/data/PCU315315), [Custom Bulk Apparel, p. 1](https://custombulkapparel.com/api/public/pricing-sheet#page=1), [Gap Q3 2026, sales and margin](https://www.sec.gov/Archives/edgar/data/39911/000162828026075088/q32026eprexhibit991.htm). | Kept. Public quotes and indices leave the pass-through to net invoices unsettled. |
| N2 | Structural landed unit-cost offset, A–D | Zero, −1.60 to +2.50 points of reference-price unit sales | $44.73 / $31.98 | Durable tariffs, wages or fiber costs would raise it. Receipted tariff relief, procurement gains or better conversion would lower it. | Higher cotton crop price, lower Gap unit costs on tariff relief, proposed Bangladesh rate and relief mechanism. [USDA WASDE, p. 17](https://www.usda.gov/oce/commodity/wasde/wasde1126.pdf#page=17), [Gap October 2026 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/39911/000162828026075650/gap-20261031.htm), [USTR, p. 17](https://ustr.gov/sites/default/files/files/Press/Releases/2026/Bangladesh%20FRN.pdf#page=17). | Structural zero kept. Revised the separate cotton carry to +0.8 points in P1 and +0.4 in P2. |
| N3 | Fixed overhead, A–D | Zero offset, −1.10 to +1.30 points of normal sales | $43.24 / $35.64 | Stranded facilities or sustained duplicate distribution would raise it. Demonstrated removal of fixed spend through a downturn would lower it. | Lower Hanes absolute SG&A despite organic sales contraction, alongside Gildan exit and lease costs. [Hanesbrands Q3 2025, pp. 2–3](https://www.sec.gov/Archives/edgar/data/1359841/000135984125000039/hbi-20250927xex991.htm), [Gildan Q2 2026 interim statements, restructuring](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000019/exhibit992q22026fs.htm). | Kept. The recurring fixed-cost split is unsettled. Executed savings enter N4. |
| N4 | Retained integration savings capacity, A–D | $120 million, $45 million–$180 million | $37.11 / $41.88 | Executed closures with preserved service and turns would raise it. Stranded costs and extra merchandising would lower it. | Concrete severance and asset write-offs, with a Hanes precedent for savings absorbed by volume and investment. [Gildan Q2 2026 interim statements, restructuring](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000019/exhibit992q22026fs.htm), [Hanesbrands Q3 2025, segment results](https://www.sec.gov/Archives/edgar/data/1359841/000135984125000039/hbi-20250927xex991.htm). | Kept at $120 million. The physical actions support savings, while retained earnings depend on each path’s volumes and spending. |
| N5 | Recurring base cash tax, A–D | 18.0%, 15%–23% | $41.23 / $37.31 | More income in higher-tax entities or credit limits would raise it. Usable deductions and lower-tax income under top-up rules would lower it. | Minimum-tax guidance, U.S. federal rate and divergent treatment of potential tax assets. [CRA, global minimum tax](https://www.canada.ca/en/services/taxes/excise-taxes-duties-and-levies/global-minimum-tax/about.html), [Barbados Revenue Authority, top-up guidance](https://bra.gov.bb/News/Press-Releases/BRA-Releases-Guidance-Documents-on), [IRS, Schedule J](https://www.irs.gov/instructions/i1120), [Gildan FY25 statements, note 20](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000006/gil-20251228_d2.htm). | Kept at 18.0% before case offsets. Limited recognized credits enter the first four years. |

## Sensitivities

For the rate tests `r` is 8.70% and 10.70%, respectively. C’s terminal `R` follows the tested `r`. The no-new-borrowing test preserves repayments when investment is released and refinances existing debt. The last column holds P6 margins and capex, D&A and trade-capital ratios from P7 onward, carrying P6 margin and trade-capital economics into the terminal calculation with the required `g/R` investment. The held margins therefore remove the trough’s utilization and markdown penalty while revenue still falls. E is floored at zero in every test.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $52.77 | $39.93 | $41.15 | $50.44 |
| B | $66.62 | $49.23 | $50.15 | $61.31 |
| C | $20.99 | $17.39 | $16.82 | $25.19 |
| D | $39.60 | $30.03 | $30.99 | $39.42 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |
| **Probability-weighted** | **$46.16** | **$34.93** | **$35.72** | **$44.65** |

## Outcome table

The probabilities carry forward from research. The new evidence changed near-term cotton cost across the going concerns and did not resolve which operating path will occur.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Basics | 0.45 | $45.45 |
| B | Retail Share Gains | 0.20 | $56.68 |
| C | Cost Parity | 0.15 | $18.99 |
| D | Distributor Reset | 0.15 | $34.15 |
| E | Distressed Restructuring | 0.05 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$39.76** |