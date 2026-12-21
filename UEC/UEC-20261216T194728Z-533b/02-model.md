# Uranium Energy Corp. | Model

**Constants** — December 16, 2026 valuation of NYSE American UEC common stock. `r = 0.0484 + 0.0462 = 0.0946` exactly, using Treasury’s December 15 nominal 10-year par yield and Damodaran’s December 1 implied U.S. equity premium, trailing 12 months with adjusted payout. `g = 0.025`. Diluted shares **503.825325 million**. Excess assets **$543.441 million**. `L = $0 / $785.815 million = 0`. Schedules use nominal USD millions, millions of pounds of U₃O₈, and millions of kgU for conversion. Sources throughout were retrieved December 16, 2026. [U.S. Treasury, Daily Par Yield Curve Rates, December 15 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?data=daily_treasury_yield_curve&page=20) · [Damodaran, Equity Risk Premiums, December 1 update](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [UEC, October 2026 10-Q, cover, balance sheet and Notes 7–12](https://www.sec.gov/Archives/edgar/data/1334933/000143774926039279/uec20261031_10q.htm)

## 1. Opening balance sheet and forecast

The valuation date comes from PowerShell. December 15 was the latest Treasury observation available at the valuation cutoff. Treasury’s web table rendered the observation date, and its indexed row and an independently rendered copy of Treasury’s data agreed on 4.84%. UEC reports in dollars. For the Canadian-dollar tax inputs, I use the latest Bank of Canada rate available at the cutoff, **US$0.6939 per C$1 on December 15**. The Fed’s December projections show 2.0% longer-run PCE inflation. I use that for annual price and cost escalation and allow about half a point of real growth in the 2.5% terminal rate. [Treasury, December 2026 Daily Rates and methodology](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?data=daily_treasury_yield_curve&page=20) · [Rate Workbench, December 15 Treasury data, 10-year row and data provenance](https://rateworkbench.com/treasury/yield-curve/) · [Bank of Canada, Daily Exchange Rates, December 15 USD row](https://www.bankofcanada.ca/rates/exchange/daily-exchange-rates-lookup/?dF=2026-11-16&dT=2026-12-16&lP=lookup_daily_exchange_rates_2017.php&se=FXEURCAD-FXUSDCAD) · [Federal Reserve, December 9 SEP, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm)

### Opening bridge

| Item | USD millions unless stated | Basis |
|---|---:|---|
| October 31 unrestricted cash | 434.672 | Filed |
| Cash used between October 31 and December 16 | (27.000) | Judgment. About half a quarter at the filed $53.381 operating cash outflow and $2.616 cash PP&E purchases. Allocated $13 to economic PP&E, $1 to working capital and $13 to operations. |
| December 16 cash | 407.672 | Derived |
| Minimum operating cash | (30.000) | Judgment, based on near-term payables, site costs and settlement needs |
| Uranium Royalty, quoted securities and JCU | 150.785 | $97.040 disclosed fair value, $36.808 carrying fair value and $16.937 derived JCU carrying value, respectively |
| Pro forma exercise cash | 14.984 | 3,774,307 options × filed $3.97 weighted strike |
| **Excess assets** | **543.441** | Sum of the December cash balance, reserve deduction, investments and exercise cash |
| Funded debt and latest operating invested capital | 0 / 785.815 | October balance sheet. Operating invested capital includes the minimum cash balance. |
| Valuation-date operating invested capital | 799.815 | October balance plus the $14 operating investment bridge |

The stock count is the December 8 basic count of 495,652,696 plus October’s 3,774,307 options and 1,535,168 RSUs and the July disclosure of up to 2,863,154 performance units. This is a fully issued proxy with matched strike proceeds. Award balances come from different dates and some units may settle in cash. Full option exercise is a convention that can overstate realizable proceeds in the lower-value outcomes. The October marks proxy for December realizable holdings. JCU is private, and block-sale discounts, investment taxes and subsequent cash movements could change the amount available to owners. [UEC, October 2026 10-Q, cash-flow statement and Notes 6–12](https://www.sec.gov/Archives/edgar/data/1334933/000143774926039279/uec20261031_10q.htm) · [UEC, FY2026 10-K, Note 13](https://www.sec.gov/Archives/edgar/data/1334933/000143774926031414/uec20260731_10k.htm)

Operating liabilities include trade payables, operating leases and reclamation. Restricted cash of $1.904 million stays with the operating collateral. The October ARO is $43.721 million on a discounted book basis versus $93.92 million of estimated ultimate reclamation expenditure. Surety bonds of $69.34 million provide financial assurance and can require additional collateral. No funded debt, finance lease balance or defined-benefit pension was identified in the filings. Interest on opening debt and annual net borrowing are therefore zero. Positive annual owner cash flow goes to owners, and owners fund shortfalls at `r` with the share count held constant. Deposit interest, securities gains and equity-investment earnings stay outside forecast earnings. [UEC, October 2026 10-Q, balance sheet, Notes 6–9 and Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1334933/000143774926039279/uec20261031_10q.htm) · [UEC, FY2026 10-K, Item 7 contractual obligations](https://www.sec.gov/Archives/edgar/data/1334933/000143774926031414/uec20260731_10k.htm)

### Period 1 and the operating cycle

P1 ends December 16, 2027. The ordinary path assumes about **0.31 million pounds produced in the remaining FY2027 stub** and **0.25 million in the opening FY2028 stub**. The 0.31 incorporates roughly half of guided fiscal Q2 output and two higher quarters as new header houses connect. The 0.25 assumes further utilization at Christensen Ranch and Burke Hollow, with Ludeman spending ahead of material deliveries. I model **0.17 million owned pounds sold in the first stub and 0.25 million in the second**. With 0.30 million purchased pounds split evenly between the stubs, P1 sales are about **0.32 million and 0.40 million pounds**, respectively. The result contrasts with the latest quarter’s zero sales because the shipment plan draws on inventory. The latest quarter’s production was 80,399 pounds, at $30.91/lb cash cost and $37.45/lb total cost. Fiscal Q2 guidance was 110,000–125,000 pounds. The remainder of the ramp and shipment timing are judgments. [UEC, December 10 results, 8-K Exhibit 99.1, Operational Highlights](https://www.sec.gov/Archives/edgar/data/1334933/000143774926039288/ex_1056496.htm)

P1 uses $89/lb in December 2026 dollars, between the October $92.65 price cited by UEC and Denison’s October $84.94 transaction. The nominal P1 price is $90.78. B and D sell more of the opening purchased inventory as they reduce commitments. D also delivers 0.06 million fewer Wyoming pounds. The 100,000-pound 2027 utility commitment is included in scheduled deliveries. Later commitments of 200,000 pounds a year through 2032 can be met from saleable owned pounds as the purchased inventory runs down. The purchased lots total the filed 1.256 million pounds, with $63.770 million of carrying cost released through working capital as sold. [UEC, October 2026 10-Q, Note 3, Corporate Segment and Liquidity](https://www.sec.gov/Archives/edgar/data/1334933/000143774926039279/uec20261031_10q.htm) · [Denison, September 2026 Quarterly Report, Sale of Uranium](https://denisonmines.com/site/assets/files/7390/2026-09-dmc-q3-report-web.pdf#page=27)

The research downturn is in P2–P4 for every going concern. The P3 trough takes uranium price to **64%** and planned owned deliveries to **77%** of their pre-downturn paths. P2 and P4 are transition years. Absolute revenue can grow through the cycle when UEC adds fields from a small starting base. Realized uranium price settles at 94% of the regime price late in each forecast to allow for a recurring cycle. A, B and D use ten years. C, E and F use twenty because the second mine or conversion facility still adds more than two points of growth above `g` after P10. [UEC, FY2026 10-K, Item 1 market background and Item 2 properties](https://www.sec.gov/Archives/edgar/data/1334933/000143774926031414/uec20260731_10k.htm) · [Cameco, McArthur River and Key Lake licence renewal submission, §3.4](https://www.cameco.com/sites/default/files/documents/Cameco-2023-License-Renewal-KL-MCA-CMD.pdf)

### Schedules and valuation conventions

The first quantity group is **Wyoming / Texas / Saskatchewan / purchased uranium / conversion**. Mine and trade revenue are delivered pounds times the listed uranium price. Conversion is kgU times its separately escalated toll. The U.S. forecast stages Christensen Ranch, Ludeman, other Irigaray feed and Sweetwater, with Burke Hollow followed by other Hobson feed in Texas. Per-field flow, grade and shipment schedules are unavailable, so staged recovered deliveries proxy for those inputs. Saskatchewan deliveries proxy for processed tonnes times diluted grade and recovery using the Roughrider mine plan as a scale check. A later Canadian replacement source is part of C and E. The original Roughrider study’s 61.2 million recovered pounds cannot sustain a perpetual mine. [UEC, FY2026 10-K, Item 2](https://www.sec.gov/Archives/edgar/data/1334933/000143774926031414/uec20260731_10k.htm) · [UEC, Roughrider Initial Assessment, §§13, 18 and 22](https://www.sec.gov/Archives/edgar/data/1334933/000143774924034006/ex_744109.htm)

**OpEx** includes SBC and excludes D&A and ARO accretion. The tables break out both noncash charges. EBIT in dollars is net income plus tax because opening funded debt and nonoperating income in the forecast are zero. **Other** is reclamation cash less accretion and net project disposition proceeds. Working-capital investment is the change in operating working capital. Owner cash flow is net income plus D&A, less capex, working-capital investment and other reinvestment. The model retains SBC as a cost. Each closing operating equity balance equals net PP&E and mineral rights plus operating working capital, $30.000 minimum cash, $1.904 restricted cash and $1.255 other net operating assets, less ARO and the $58.851 deferred-tax carrying balance. Operating equity also rolls forward by net income less owner cash flow. The deferred-tax carrying balance is a book bridge. Cash taxes come from the separate tax schedule. Both balance checks reconcile in every forecast year. [UEC, October 2026 10-Q, balance sheet and Notes 3–11](https://www.sec.gov/Archives/edgar/data/1334933/000143774926039279/uec20261031_10q.htm)

### A | New Mine Incentive

The P2–P3 price and utilization squeeze keeps EBIT negative. By P4, a larger volume of owned material absorbs fixed costs and the market starts to recover. P5–P10 add Ludeman and staged Sweetwater and Texas feed. The mature margin reflects about 4.5 million annual pounds, lower fixed cost per pound and continued replacement drilling. P4 includes $125 million of modeled net proceeds from a disposition of Canadian rights outside the producing plan. **Value $1.3941 per share.**

| P | WY/TX/CA/trade/conversion | Price | Revenue | OpEx/SBC/D&A/Acc | EBIT % | Net/tax | Capex/ΔWC/other | Owner CF/PV | PP&E/WC/ARO/equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | .28/.14/0/.30/0 | 90.8 | 65.4 | 123.9/10.7/13.4/1.9 | -112.9 | -73.8/0 | 77.2/-3.3/.8 | -135.2/-123.5 | 860.2/71.1/44.5/861.2 |
| 2 | .55/.30/0/.25/0 | 73.4 | 80.4 | 128.8/11.4/20.0/1.9 | -87.3 | -70.3/0 | 79.3/-19.0/1.1 | -111.7/-93.2 | 921.3/52.1/45.2/902.5 |
| 3 | .96/.42/0/.15/0 | 56.4 | 86.6 | 136.5/12.2/28.8/1.9 | -93.1 | -80.6/0 | 58.6/-12.4/1.6 | -99.6/-75.9 | 952.9/39.7/45.3/921.5 |
| 4 | 1.72/.63/0/.35/0 | 75.5 | 203.5 | 174.2/13.0/44.4/1.9 | -8.4 | -17.1/0 | 91.9/-7.7/-122.5 | 65.6/45.7 | 878.2/32.0/45.6/838.9 |
| 5 | 2.25/.75/0/.21/0 | 91.6 | 293.8 | 190.9/13.2/55.8/2.0 | 15.4 | 44.7/.5 | 89.4/-3.0/3.1 | 10.9/7.0 | 915.0/29.0/45.6/872.7 |
| 6 | 2.47/.88/0/0/0 | 93.5 | 313.1 | 193.6/13.5/62.6/2.0 | 17.5 | 54.4/.5 | 93.5/2.3/3.5 | 17.6/10.2 | 949.2/31.3/45.4/909.4 |
| 7 | 2.73/1.02/0/0/0 | 92.5 | 346.8 | 209.6/13.8/70.5/2.0 | 18.7 | 61.5/3.3 | 98.6/3.4/4.0 | 26.0/13.8 | 981.0/34.7/45.1/944.9 |
| 8 | 3.01/1.09/0/0/0 | 91.4 | 374.8 | 225.6/14.1/77.9/1.9 | 18.5 | 65.8/3.6 | 102.9/2.9/4.5 | 33.5/16.2 | 1010.0/37.6/44.6/977.3 |
| 9 | 3.26/1.20/0/0/0 | 93.2 | 415.9 | 243.0/14.3/85.7/1.9 | 20.5 | 80.9/4.4 | 94.6/3.7/5.0 | 63.3/28.1 | 1023.0/41.3/43.8/994.8 |
| 10 | 3.28/1.22/0/0/0 | 95.1 | 428.0 | 249.3/14.6/88.1/1.9 | 20.7 | 84.1/4.6 | 100.0/1.2/5.2 | 65.9/26.7 | 1039.3/42.4/42.9/1013.1 |

### B | Low-Cost Supply

UEC monetizes inventory and defers most growth spending as the lower price becomes clear. Overhead drops as the company concentrates on its best fields. The P4 estimate includes $190 million net for nonproducing Canadian and Wyoming projects. The P5–P8 cash deficits are the cost of transitioning to a smaller operating base and replacing fields before the run rate stabilizes. At $51.70/lb in real cycle-normalized terms, P10 is close to economic break-even. The present value of forecast and terminal flows is negative even with disposition proceeds. This is a retrenchment path, and its continuation rests on preserving the permitted core while UEC meets reclamation and delivery obligations. The timing and net proceeds of sales are material execution risks. **Value $0.9137 per share.**

| P | WY/TX/CA/trade/conversion | Price | Revenue | OpEx/SBC/D&A/Acc | EBIT % | Net/tax | Capex/ΔWC/other | Owner CF/PV | PP&E/WC/ARO/equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | .28/.14/0/.55/0 | 90.8 | 88.1 | 125.9/9.2/13.4/1.9 | -60.3 | -53.1/0 | 48.8/-13.7/.8 | -75.6/-69.0 | 831.3/60.7/44.0/822.3 |
| 2 | .47/.23/0/.20/0 | 48.6 | 43.4 | 81.0/8.3/17.7/1.9 | -131.6 | -57.2/0 | 30.9/-18.3/1.0 | -53.1/-44.3 | 845.3/42.5/43.9/818.2 |
| 3 | .65/.26/0/.20/0 | 37.4 | 41.4 | 72.0/7.4/15.8/1.9 | -116.6 | -48.3/0 | 21.8/-15.9/1.3 | -39.6/-30.2 | 852.1/26.6/43.4/809.6 |
| 4 | .92/.36/0/.21/0 | 50.0 | 74.3 | 75.3/6.5/20.9/1.9 | -32.2 | -23.9/0 | 33.5/-6.8/-188.3 | 158.7/110.6 | 675.9/19.7/42.9/627.0 |
| 5 | 1.15/.45/0/.10/0 | 60.7 | 103.2 | 79.6/5.5/25.6/1.8 | -3.7 | -3.9/0 | 43.8/-2.4/2.0 | -21.8/-13.9 | 695.7/17.3/42.5/644.9 |
| 6 | 1.20/.50/0/0/0 | 61.9 | 105.3 | 77.6/4.5/27.5/1.8 | -1.6 | -1.6/0 | 45.5/.6/2.2 | -22.5/-13.1 | 715.4/18.0/41.9/665.8 |
| 7 | 1.30/.54/0/0/0 | 61.3 | 112.8 | 81.8/3.4/30.0/1.8 | -.7 | -.8/0 | 49.0/1.1/2.5 | -23.4/-12.4 | 736.3/19.1/41.3/688.3 |
| 8 | 1.36/.57/0/0/0 | 60.6 | 116.9 | 84.6/2.3/31.8/1.8 | -1.1 | -1.3/0 | 49.5/.8/2.7 | -22.5/-10.9 | 755.9/19.9/40.6/709.5 |
| 9 | 1.40/.59/0/0/0 | 61.8 | 123.0 | 88.1/2.4/33.3/1.7 | -.1 | -.2/0 | 30.0/.8/2.8 | -.4/-.2 | 754.2/20.6/39.3/709.8 |
| 10 | 1.41/.59/0/0/0 | 63.0 | 126.0 | 90.1/2.4/34.1/1.7 | .1 | .1/0 | 30.7/.5/3.0 | .1/0 | 752.4/21.1/38.0/709.8 |

### C | Restricted Supply

Higher accessible-supply prices justify more U.S. wellfields and a financed Saskatchewan build. Canada first ships in P9. The margin expands with owned production, briefly benefits from Canadian profit-royalty deductions for prior investment, and drops in P12 as those deductions run down. The P17–P18 price fade reflects competition and a full-cycle price. Capacity and grade replacement support about 13.2 million combined annual pounds by P20. **Value $5.7824 per share.**

| P | WY/TX/CA/trade/conversion | Price | Revenue | OpEx/SBC/D&A/Acc | EBIT % | Net/tax | Capex/ΔWC/other | Owner CF/PV | PP&E/WC/ARO/equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | .28/.14/0/.30/0 | 90.8 | 65.4 | 125.0/10.7/13.4/1.9 | -114.5 | -74.8/0 | 85.5/-3.4/.8 | -144.4/-131.9 | 868.7/71.1/44.7/869.3 |
| 2 | .61/.33/0/.25/0 | 97.3 | 116.2 | 142.7/11.4/21.5/1.9 | -42.9 | -49.9/0 | 107.2/-17.5/1.2 | -119.3/-99.5 | 956.7/53.6/45.8/938.7 |
| 3 | 1.12/.50/0/.15/0 | 74.7 | 132.0 | 158.2/12.2/32.3/2.0 | -45.8 | -60.4/0 | 86.4/-11.6/1.8 | -104.7/-79.8 | 1013.0/42.0/46.4/983.0 |
| 4 | 2.04/.76/0/.35/0 | 100.0 | 315.7 | 208.1/13.0/51.6/2.0 | 17.1 | 53.4/.5 | 149.5/-3.2/2.8 | -44.1/-30.7 | 1115.0/38.8/47.6/1080.4 |
| 5 | 2.90/1.10/0/.21/0 | 121.4 | 510.8 | 252.2/13.2/71.8/2.0 | 36.2 | 177.6/7.2 | 203.6/4.2/3.9 | 37.7/24.0 | 1252.4/43.0/49.3/1220.4 |
| 6 | 3.33/1.22/0/0/0 | 123.9 | 563.6 | 268.8/13.5/82.2/2.1 | 37.3 | 199.2/11.3 | 291.3/4.5/4.4 | -18.9/-11.0 | 1469.1/47.5/52.4/1438.5 |
| 7 | 3.75/1.35/0/0/0 | 126.4 | 644.4 | 296.8/13.8/93.0/2.3 | 39.2 | 220.4/31.9 | 407.3/6.4/4.9 | -105.2/-55.9 | 1793.4/53.8/57.5/1764.1 |
| 8 | 4.08/1.42/0/0/0 | 128.9 | 708.9 | 321.5/14.1/101.6/2.5 | 40.0 | 219.9/63.4 | 392.7/4.9/5.2 | -81.3/-39.5 | 2094.5/58.7/62.2/2065.3 |
| 9 | 4.34/1.46/1.20/0/0 | 131.5 | 920.2 | 398.3/14.3/127.5/2.7 | 42.6 | 308.9/82.8 | 277.7/14.4/6.4 | 138.0/61.2 | 2253.6/73.1/64.8/2236.3 |
| 10 | 4.50/1.50/4.00/0/0 | 134.1 | 1340.9 | 517.8/14.6/178.0/2.8 | 47.9 | 485.4/156.9 | 236.7/30.2/8.9 | 387.5/156.9 | 2322.6/103.4/66.1/2334.2 |
| 11 | 4.70/1.60/4.65/0/0 | 136.8 | 1497.6 | 577.0/14.9/197.4/2.8 | 48.1 | 543.7/176.6 | 246.0/10.7/9.9 | 474.5/175.6 | 2382.4/114.1/67.4/2403.3 |
| 12 | 4.88/1.70/5.20/0/0 | 139.5 | 1643.4 | 685.4/15.2/215.6/2.9 | 45.0 | 559.0/180.4 | 253.2/6.0/10.8 | 504.6/170.6 | 2431.9/120.1/68.6/2457.7 |
| 13 | 5.05/1.80/5.50/0/0 | 142.3 | 1757.4 | 729.2/15.5/230.0/3.0 | 45.3 | 601.1/194.1 | 261.9/8.0/11.5 | 549.7/169.8 | 2476.4/128.0/69.6/2509.0 |
| 14 | 5.20/1.89/5.65/0/0 | 145.1 | 1849.1 | 764.6/15.8/241.8/3.0 | 45.4 | 634.9/204.9 | 270.1/6.5/12.2 | 587.9/165.8 | 2517.9/134.6/70.7/2556.1 |
| 15 | 5.28/1.98/5.65/0/0 | 148.0 | 1911.3 | 786.5/16.2/250.0/3.0 | 45.6 | 659.4/212.3 | 279.4/4.8/12.6 | 612.6/157.9 | 2561.0/139.4/71.7/2603.0 |
| 16 | 5.38/2.04/5.50/0/0 | 151.0 | 1951.0 | 802.6/16.5/255.5/3.1 | 45.6 | 673.7/216.2 | 287.6/3.2/12.9 | 625.5/147.3 | 2607.0/142.5/72.7/2651.1 |
| 17 | 5.47/2.12/5.40/0/0 | 149.4 | 1940.8 | 812.5/16.8/262.2/3.1 | 44.5 | 653.6/209.4 | 299.3/.7/13.3 | 602.6/129.6 | 2658.4/143.2/73.7/2702.2 |
| 18 | 5.58/2.20/5.25/0/0 | 147.7 | 1924.3 | 820.4/17.1/268.6/3.2 | 43.2 | 630.7/201.5 | 302.9/.4/13.6 | 582.4/114.5 | 2707.3/143.6/74.7/2750.4 |
| 19 | 5.66/2.26/5.20/0/0 | 150.6 | 1976.3 | 842.5/17.5/276.0/3.2 | 43.2 | 648.0/206.6 | 429.3/3.9/14.0 | 476.8/85.6 | 2877.6/147.5/77.8/2921.7 |
| 20 | 5.69/2.28/5.20/0/0 | 153.6 | 2023.5 | 862.6/17.8/282.6/3.3 | 43.2 | 663.6/211.4 | 440.1/3.5/14.3 | 488.3/80.1 | 3052.7/151.0/81.0/3097.1 |

### D | Hub Access Lost

Wyoming output ends in P3. P2–P5 absorb accelerated restoration and P4 includes $150 million of estimated proceeds from unaffected, nonproducing rights. Texas recovers from the same uranium cycle and spreads Hobson costs over increasing Burke Hollow and satellite output. The company can retain a positive mature Texas contribution while paying for the Wyoming exit. Including the transition, the operating present value is negative. The decision to preserve Texas is most exposed to restoration scope and disposal proceeds. **Value $0.9918 per share.**

| P | WY/TX/CA/trade/conversion | Price | Revenue | OpEx/SBC/D&A/Acc | EBIT % | Net/tax | Capex/ΔWC/other | Owner CF/PV | PP&E/WC/ARO/equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | .22/.14/0/.46/0 | 90.8 | 74.1 | 118.0/9.2/12.5/1.9 | -78.7 | -58.3/0 | 54.2/-9.6/.7 | -91.1/-83.3 | 837.7/64.8/44.1/832.7 |
| 2 | .07/.26/0/.25/0 | 73.4 | 42.8 | 78.2/8.3/12.3/1.9 | -115.9 | -49.6/0 | 32.4/-20.4/11.1 | -60.5/-50.5 | 876.5/44.5/51.7/843.6 |
| 3 | 0/.29/0/.15/0 | 56.4 | 24.9 | 55.4/7.4/8.0/2.2 | -162.8 | -40.6/0 | 17.1/-15.3/13.2 | -47.5/-36.3 | 886.0/29.1/39.0/850.5 |
| 4 | 0/.46/0/.35/0 | 75.5 | 61.1 | 59.4/6.5/10.3/1.7 | -16.8 | -10.3/0 | 23.2/-14.0/-140.2 | 131.0/91.2 | 749.6/15.1/29.8/709.2 |
| 5 | 0/.60/0/.05/0 | 91.6 | 59.6 | 45.2/5.5/12.4/1.3 | 1.2 | .7/0 | 26.2/-1.8/7.3 | -18.5/-11.8 | 764.2/13.3/23.3/728.5 |
| 6 | 0/.67/0/0/0 | 93.5 | 62.6 | 43.5/4.5/13.6/1.0 | 7.4 | 4.6/0 | 26.9/.7/2.2 | -11.7/-6.8 | 778.4/14.0/22.0/744.7 |
| 7 | 0/.75/0/0/0 | 92.5 | 69.4 | 45.6/3.4/14.9/.9 | 11.3 | 7.8/.1 | 26.9/.9/2.3 | -7.4/-3.9 | 791.2/14.9/20.5/759.9 |
| 8 | 0/.82/0/0/0 | 91.4 | 75.0 | 47.5/2.3/16.2/.9 | 13.8 | 10.2/.1 | 27.7/.8/2.5 | -4.6/-2.2 | 803.6/15.8/18.9/774.7 |
| 9 | 0/.89/0/0/0 | 93.2 | 83.0 | 50.8/2.4/17.5/.8 | 16.7 | 13.7/.1 | 16.8/.9/2.7 | 10.9/4.8 | 803.6/16.7/17.0/777.6 |
| 10 | 0/.90/0/0/0 | 95.1 | 85.6 | 52.1/2.4/18.0/.7 | 17.2 | 14.6/.1 | 17.7/.4/2.9 | 11.5/4.7 | 804.1/17.1/14.9/780.6 |

### E | Roughrider Sanctioned

Canada begins shipments in P8 after engineering, permitting and construction. Cash flow is most negative in P6–P8, when most build capital comes due. Higher-grade production raises consolidated margins through P10, followed by royalties, normalization of grades and late-cycle prices. Cumulative scheduled Canadian production is about 65.9 million pounds, so the path already requires roughly 4.7 million pounds beyond the original study through P20 and further replacement thereafter. The forecast relies on resource conversion or another Saskatchewan source. **Value $2.3092 per share.**

| P | WY/TX/CA/trade/conversion | Price | Revenue | OpEx/SBC/D&A/Acc | EBIT % | Net/tax | Capex/ΔWC/other | Owner CF/PV | PP&E/WC/ARO/equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | .28/.14/0/.30/0 | 90.8 | 65.4 | 125.0/10.7/13.4/1.9 | -114.5 | -74.8/0 | 77.2/-3.4/.8 | -136.1/-124.3 | 860.2/71.1/44.5/861.1 |
| 2 | .55/.30/0/.25/0 | 73.4 | 80.4 | 134.0/11.4/20.0/1.9 | -93.8 | -75.5/0 | 79.3/-19.3/1.1 | -116.5/-97.3 | 921.3/51.7/45.2/902.1 |
| 3 | .96/.42/0/.15/0 | 56.4 | 86.6 | 142.8/12.2/28.8/1.9 | -100.4 | -86.9/0 | 58.6/-12.5/1.6 | -105.8/-80.7 | 952.9/39.2/45.3/921.0 |
| 4 | 1.72/.63/0/.35/0 | 75.5 | 203.5 | 180.7/13.0/44.4/1.9 | -11.6 | -23.6/0 | 104.9/-7.7/2.5 | -78.9/-55.0 | 1016.4/31.5/45.8/976.4 |
| 5 | 2.25/.75/0/.21/0 | 91.6 | 293.8 | 199.7/13.2/55.8/2.0 | 12.4 | 35.9/.4 | 138.0/-3.2/3.1 | -46.2/-29.4 | 1102.6/28.3/46.7/1058.6 |
| 6 | 2.47/.88/0/0/0 | 93.5 | 313.1 | 204.9/13.5/62.6/2.0 | 13.9 | 43.1/.5 | 273.7/2.2/3.5 | -173.6/-100.9 | 1320.3/30.5/49.8/1275.3 |
| 7 | 2.73/1.02/0/0/0 | 95.3 | 357.5 | 225.1/13.8/70.5/2.1 | 16.7 | 56.9/2.8 | 385.7/3.8/3.8 | -265.9/-141.2 | 1644.4/34.2/54.9/1598.1 |
| 8 | 3.01/1.09/1.40/0/0 | 97.2 | 534.9 | 303.8/14.1/99.2/2.4 | 24.2 | 117.5/12.1 | 314.4/12.7/5.1 | -115.5/-56.0 | 1868.3/46.9/58.5/1831.1 |
| 9 | 3.26/1.20/3.40/0/0 | 99.2 | 779.7 | 389.3/14.3/138.5/2.5 | 32.0 | 202.3/47.0 | 220.0/19.0/7.0 | 94.9/42.1 | 1958.4/65.8/60.0/1938.5 |
| 10 | 3.28/1.22/5.00/0/0 | 101.2 | 961.2 | 452.1/14.6/167.3/2.6 | 35.3 | 267.9/71.3 | 185.2/13.9/8.4 | 227.7/92.2 | 1985.4/79.7/60.8/1978.7 |
| 11 | 3.36/1.27/5.65/0/0 | 103.2 | 1060.9 | 507.4/14.9/183.5/2.6 | 34.6 | 289.9/77.5 | 194.5/6.4/9.3 | 263.2/97.4 | 2006.4/86.1/61.4/2005.4 |
| 12 | 3.46/1.33/5.90/0/0 | 105.3 | 1125.3 | 569.1/15.2/194.2/2.6 | 31.9 | 285.8/73.4 | 203.8/2.4/9.8 | 264.0/89.2 | 2026.5/88.5/62.1/2027.2 |
| 13 | 3.57/1.40/6.00/0/0 | 107.4 | 1177.8 | 593.5/15.5/203.2/2.7 | 32.1 | 289.6/88.9 | 212.4/4.1/10.3 | 266.0/82.1 | 2046.7/92.6/62.8/2050.9 |
| 14 | 3.69/1.48/5.98/0/0 | 109.5 | 1221.1 | 612.1/15.8/210.7/2.7 | 32.4 | 295.3/100.3 | 220.8/3.6/10.8 | 270.8/76.4 | 2068.2/96.2/63.4/2075.3 |
| 15 | 3.80/1.56/5.85/0/0 | 111.7 | 1252.2 | 625.1/16.2/216.4/2.7 | 32.6 | 305.0/103.0 | 231.0/2.8/11.1 | 276.5/71.3 | 2094.6/99.0/64.1/2103.9 |
| 16 | 3.90/1.65/5.63/0/0 | 113.9 | 1273.9 | 635.4/16.5/220.6/2.8 | 32.6 | 310.8/104.3 | 241.8/2.1/11.3 | 276.2/65.0 | 2127.8/101.2/64.7/2138.6 |
| 17 | 4.00/1.74/5.45/0/0 | 112.7 | 1261.5 | 640.8/16.8/225.6/2.8 | 31.1 | 293.9/98.4 | 249.4/.5/11.6 | 258.0/55.5 | 2164.0/101.6/65.4/2174.5 |
| 18 | 4.10/1.83/5.27/0/0 | 111.4 | 1248.0 | 647.8/17.1/230.7/2.8 | 29.4 | 274.8/91.9 | 258.5/.3/11.9 | 234.7/46.1 | 2204.5/101.9/66.1/2214.6 |
| 19 | 4.20/1.93/5.20/0/0 | 113.7 | 1287.8 | 668.2/17.5/238.2/2.8 | 29.4 | 284.0/94.5 | 297.5/3.3/12.4 | 208.9/37.5 | 2277.4/105.3/67.3/2289.7 |
| 20 | 4.22/1.94/5.20/0/0 | 115.9 | 1317.0 | 684.3/17.8/243.6/2.9 | 29.3 | 289.8/96.4 | 305.2/2.3/12.7 | 213.2/35.0 | 2352.9/107.6/68.5/2366.3 |

### F | Conversion Funded

Conversion starts in P8, reaches 5 million kgU in P10 and flattens near 8.3 million kgU. Cash funding support covers 35% of eligible build costs. Owners fund the remainder. The toll is $35/kgU in December 2026 dollars with customer-supplied feed. P4 includes the same $125 million net Canadian project recovery as A. As the plant fills, the service contribution absorbs its standalone fixed costs. The combined margin settles as uranium prices normalize and conversion growth slows. **Value $1.7514 per share.**

| P | WY/TX/CA/trade/conversion | Price | Revenue | OpEx/SBC/D&A/Acc | EBIT % | Net/tax | Capex/ΔWC/other | Owner CF/PV | PP&E/WC/ARO/equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | .28/.14/0/.30/0 | 90.8 | 65.4 | 125.0/10.7/13.4/1.9 | -114.5 | -74.8/0 | 77.2/-3.4/.8 | -136.1/-124.3 | 860.2/71.1/44.5/861.1 |
| 2 | .55/.30/0/.25/0 | 73.4 | 80.4 | 135.0/11.4/20.0/1.9 | -95.1 | -76.5/0 | 87.4/-19.4/1.1 | -125.6/-104.8 | 929.6/51.6/45.4/910.2 |
| 3 | .96/.42/0/.15/0 | 56.4 | 86.6 | 144.9/12.2/28.8/2.0 | -102.9 | -89.1/0 | 80.6/-12.6/1.6 | -130.0/-99.1 | 983.6/39.0/45.9/951.1 |
| 4 | 1.72/.63/0/.35/0 | 75.5 | 203.5 | 190.4/13.0/44.4/2.0 | -16.4 | -33.3/0 | 158.8/-8.3/-122.5 | -16.9/-11.8 | 977.0/30.8/47.4/934.7 |
| 5 | 2.25/.75/0/.21/0 | 91.6 | 293.8 | 208.6/13.2/55.8/2.0 | 9.3 | 27.2/.3 | 229.4/-3.1/3.1 | -146.4/-93.2 | 1156.2/27.6/49.9/1108.2 |
| 6 | 2.47/.88/0/0/0 | 93.5 | 313.1 | 212.8/13.5/62.6/2.1 | 11.4 | 35.2/.4 | 261.8/2.2/3.4 | -169.6/-98.6 | 1361.9/29.9/53.0/1313.0 |
| 7 | 2.73/1.02/0/0/0 | 95.3 | 357.5 | 230.9/13.8/70.5/2.3 | 15.1 | 52.7/1.2 | 244.2/3.9/3.7 | -128.6/-68.3 | 1541.8/33.8/55.6/1494.3 |
| 8 | 3.01/1.09/0/0/1.50 | 97.2 | 460.2 | 286.7/14.1/85.8/2.4 | 18.5 | 80.9/4.4 | 185.8/4.7/4.0 | -27.8/-13.5 | 1647.6/38.5/57.4/1603.0 |
| 9 | 3.26/1.20/0/0/3.25 | 99.2 | 578.3 | 336.0/14.3/103.1/2.5 | 23.6 | 129.7/7.1 | 148.7/6.3/4.4 | 73.3/32.5 | 1698.8/44.8/58.6/1659.3 |
| 10 | 3.28/1.22/0/0/5.00 | 101.2 | 668.6 | 375.2/14.6/115.5/2.5 | 26.2 | 166.3/9.1 | 140.1/3.7/4.5 | 133.4/54.0 | 1729.3/48.5/60.0/1692.1 |
| 11 | 3.34/1.25/0/0/5.80 | 103.2 | 726.1 | 401.3/14.9/123.9/2.6 | 27.3 | 183.3/15.0 | 149.0/2.9/4.7 | 150.6/55.7 | 1760.7/51.4/61.6/1724.8 |
| 12 | 3.40/1.29/0/0/6.50 | 105.3 | 782.2 | 425.5/15.2/132.2/2.6 | 28.4 | 173.0/48.8 | 155.7/3.0/4.9 | 141.6/47.9 | 1790.9/54.4/63.5/1756.2 |
| 13 | 3.45/1.34/0/0/7.10 | 107.4 | 835.8 | 448.7/15.5/140.2/2.7 | 29.2 | 190.4/53.7 | 163.7/3.0/5.0 | 158.9/49.1 | 1821.5/57.4/65.5/1787.7 |
| 14 | 3.51/1.40/0/0/7.50 | 109.5 | 884.1 | 471.1/15.8/147.7/2.8 | 29.7 | 204.7/57.7 | 169.3/2.8/5.2 | 175.1/49.4 | 1850.6/60.2/67.7/1817.4 |
| 15 | 3.57/1.45/0/0/7.80 | 111.7 | 928.2 | 490.6/16.2/154.6/2.9 | 30.2 | 218.5/61.6 | 172.1/2.8/5.4 | 192.8/49.7 | 1875.8/63.0/70.0/1843.1 |
| 16 | 3.63/1.49/0/0/8.00 | 113.9 | 967.8 | 508.3/16.5/160.9/3.0 | 30.5 | 230.5/65.0 | 177.1/2.6/5.6 | 206.1/48.5 | 1900.0/65.6/72.4/1867.4 |
| 17 | 3.68/1.53/0/0/8.10 | 112.7 | 984.3 | 523.1/16.8/166.6/3.1 | 29.6 | 227.3/64.1 | 179.0/1.3/5.8 | 207.8/44.7 | 1920.6/66.9/74.9/1886.9 |
| 18 | 3.73/1.57/0/0/8.18 | 111.4 | 999.5 | 539.3/17.1/172.3/3.2 | 28.5 | 222.0/62.6 | 181.1/1.1/5.9 | 206.2/40.5 | 1937.8/68.0/77.3/1902.7 |
| 19 | 3.78/1.61/0/0/8.22 | 113.7 | 1031.8 | 554.8/17.5/177.9/3.3 | 28.7 | 230.6/65.1 | 230.4/2.3/6.1 | 169.7/30.5 | 1999.7/70.4/80.7/1963.7 |
| 20 | 3.80/1.62/0/0/8.26 | 115.9 | 1057.9 | 568.0/17.8/182.4/3.5 | 28.7 | 237.1/66.9 | 237.1/1.8/6.2 | 174.5/28.6 | 2064.1/72.2/84.2/2026.4 |

### G | Forced Restructuring

I assume expansion spending and mandatory outlays consume readily available cash before control passes to creditors. The P5 recovery judgment is $65 million for mines and rights, $45 million for inventory and $35 million of surviving financial recoveries. Claims are $95 million for restoration, $45 million for creditors and other obligations, and $10 million for the process. The $5 million deficit discounts to **−$3.182 million**, or **−$0.0063 per share** unfloored. Common recovery is **$0.0000**. Paladin’s court-approved transfer of 98% of its equity illustrates the severity of a recapitalization. UEC’s current funded debt is zero, so this outcome requires substantial cash consumption and new claims before the recovery date. [UEC, October 2026 10-Q, Note 9 and Liquidity](https://www.sec.gov/Archives/edgar/data/1334933/000143774926039279/uec20261031_10q.htm) · [Paladin, January 18, 2018 ASX notice, Supreme Court approval](https://announcements.asx.com.au/asxpdf/20180118/pdf/43qwxffpq18ntp.pdf#page=1)

### Revenue reconciliation and terminal values

All midpoint P5 and P10 revenues are within 25% of research’s **real** revenue sizes. The central regime moves from $80 to $83/lb after the evidence tests. Late forecast cycle normalization lowers A, B and D’s realized prices. The P5 difference in A, C, E and F also includes the last 0.206 million pounds of opening purchased inventory. The model keeps the underlying end-market sizes and research probabilities.

| ID | P5 research → model, real USDm | P10 research → model, real USDm | Final explicit revenue growth |
|---|---:|---:|---:|
| A | 240 → 266.1 | 360 → 351.1 | 2.91% |
| B | 88 → 93.5 | 110 → 103.4 | 2.51% |
| C | 440 → 462.7 | 1,100 → 1,100.0 | 2.39% |
| D | 48 → 54.0 | 72 → 70.2 | 3.15% |
| E | 240 → 266.1 | 760 → 788.5 | 2.27% |
| F | 240 → 266.1 | 535 → 548.5 | 2.54% |

`R = r = 9.46%` in all six going concerns and `g / R = 26.43%` of terminal NOPAT. Research’s local hub advantage, M1, fades before the terminal period. The terminal year applies mature operating margins, statutory tax rates and the reinvestment required at `R`. As a historical comparison, FY2026 filed operating loss of $133.147 million divided by $772.844 million of average FY2025–26 operating invested capital gives **−17.23%** using zero cash income tax. That historical calculation expenses development as filed. The forecast capitalizes economic field development and charges depletion. Terminal reinvestment sits on top of replacing depleted productive capacity through D&A. [UEC, FY2026 10-K, consolidated statements and Notes 5 and 18](https://www.sec.gov/Archives/edgar/data/1334933/000143774926031414/uec20260731_10k.htm)

| ID | Terminal year | Revenue | EBIT | Tax | NOPAT and net income | Net investment | Owner CF | Terminal value at last explicit period | PV terminal | PV explicit | Unfloored $/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 2037 | 438.68 | 90.98 | 20.02 | 70.97 | 18.75 | 52.21 | 750.19 | 303.82 | -144.90 | 1.3941 |
| B | 2037 | 129.20 | .10 | .02 | .08 | .02 | .06 | .84 | .34 | -83.45 | .9137 |
| C | 2047 | 2074.12 | 896.90 | 216.68 | 680.23 | 179.76 | 500.46 | 7190.56 | 1179.38 | 1190.48 | 5.7824 |
| D | 2037 | 87.74 | 15.07 | 3.32 | 11.75 | 3.11 | 8.65 | 124.25 | 50.32 | -94.04 | .9918 |
| E | 2047 | 1349.93 | 395.91 | 98.84 | 297.07 | 78.51 | 218.56 | 3140.27 | 515.06 | 104.95 | 2.3092 |
| F | 2047 | 1084.40 | 311.62 | 68.56 | 243.06 | 64.23 | 178.83 | 2569.36 | 421.42 | -82.46 | 1.7514 |
| G | — | — | — | — | — | — | — | — | — | -3.18 recovery | -.0063 |

The base model adds $543.441 million of excess assets to each going concern. For example, A is `($303.82m − $144.90m + $543.441m) / 503.825325m`. The rate sensitivities rerun discount factors, terminal reinvestment and the capitalization rate with `R` tied to the shocked `r`. The pre-fade test holds operating margin, capex/revenue, D&A/revenue and working capital/revenue constant after P6 in the ten-year cases and P16 in the twenty-year cases. In that test, the frozen ratios also supply terminal net investment. That can increase value when a case’s pre-fade commodity margin was higher or its reinvestment lower. The script checks decimal discounting against $100 discounted two periods at 10%, which rounds to $82.644628, and runs the no-new-borrowing case explicitly. [Model script](/C:/Users/Dylan/projects/company-reports/UEC/UEC-20261216T194728Z-533b/workings/02-model-dcf.ps1)

## 2. Material assumptions

Forecast operating amounts and ranges are judgments unless described as filed, sourced or derived. The following are the final inputs used to interpret and rerun the schedules.

| Assumption | Outcomes | Final input and basis |
|---|---|---|
| Normal uranium regime | A, D, E, F | **$83/lb real**, tested $68–92. Balances viable brownfield and satellite economics against the financing hurdle still visible on new mines. |
| Low-cost uranium regime | B | **$55/lb real**, tested $50–62. Enough low-cost output and available secondary material reach buyers. At this price UEC curtails expensive growth. [Kazatomprom, FY2025 Operating and Financial Review, §§6.5.1 and 9](https://www.kazatomprom.kz/storage/86/fy2025_ofr_eng.pdf) |
| Restricted uranium regime | C | **$110/lb real**, tested $95–120. Durably restricted access makes delayed and more capital-intensive projects necessary. |
| Cyclical realization | A–F | Trough **0.64× price**, tested 0.50–0.73, and 0.77× scheduled deliveries. Mature realization **0.94× regime price**, tested 0.90–0.98. P3 is the next trough and the forecast recovers by P5. |
| U.S. deliveries | A–F | **1.00×** the outcome paths, tested 0.72–1.20. P10 domestic deliveries are 4.5, 2.0, 6.0, 0.9, 4.5 and 4.5 million pounds, respectively. C requires a second Wyoming platform. D retains Texas only. [UEC, FY2026 10-K, Item 2](https://www.sec.gov/Archives/edgar/data/1334933/000143774926031414/uec20260731_10k.htm) |
| U.S. production and royalties | A–F | Variable cash cost **$26/lb Wyoming and $24/lb Texas** before separately modeled site costs and revenue royalties of 6.5% and 4.5%, respectively. At startup there is a temporary variable-cost premium. B’s selected fields are $4/lb below the ordinary regional inputs after P1. The range on the Wyoming reference is $22–34. |
| U.S. site and corporate costs | A–F | Site overhead includes staff, environmental assurance, disposal and plant availability. A has $23–25 million real site expense. C rises to $41 million across more fields. B and D reach $12 million and $8 million after retrenchment. The office factor is 1.00×, tested 0.82–1.25×. FY2026 filed G&A excluding SBC was $26.431 million and SBC was $8.041 million. The higher early forecast also allows for ramp work. [UEC, FY2026 10-K, Note 16 and Item 7](https://www.sec.gov/Archives/edgar/data/1334933/000143774926031414/uec20260731_10k.htm) |
| SBC and exploration | A–F | Annual core SBC starts at $10.5 million real and reaches $12 million. B and D reduce compensation and reach $2 million. Expensed exploration falls to $4 million in the ordinary paths, $2 million in B and $1 million in D. F separately expenses conversion studies through development. Historical TTM SBC was about $10.0 million and conversion project expense was $8.575 million. [UEC, October 2026 10-Q, Note 11 and Operating Costs](https://www.sec.gov/Archives/edgar/data/1334933/000143774926039279/uec20261031_10q.htm) |
| U.S. growth and replacement capital | A–F | Multiply staged growth-only profiles by **0.90**, tested 0.75–1.30. Add real replacement-field capital of **$14/lb**, tested $9–19, plus $2/lb and $6 million per year of plant support before the terminal fade. The filed TTM $67.599 million of property development and $10.271 million cash PP&E explain why economic capex exceeds the historical cash-flow-statement PP&E line. |
| D&A | A–F | Economic D&A is $7 million plus $14.50/lb of U.S. deliveries in real terms, reduced to $4 million plus $12/lb in B and D after downsizing. Canada adds $13/lb and conversion $4.50/kgU. These replacement and depletion proxies use the build and output schedules. The resulting estimates are sensitive to proven life and accounting classification. |
| Canadian build and scale | C, E | About **$702 million and $701 million real** of staged growth spend through P9, before per-pound sustaining spend. Factor 1.00×, tested 0.80–1.35. Volume factor 1.00×, tested 0.66–1.18. Study initial cost including preproduction was $581.1 million with Class 5 accuracy. The roughly four-year major construction window and the commissioning lag reflect comparable project development. [UEC, Roughrider Initial Assessment, §§1.10 and 18](https://www.sec.gov/Archives/edgar/data/1334933/000143774924034006/ex_744109.htm) · [NexGen, Rook I, construction and capacity](https://www.nexgenenergy.ca/rook-1-project) |
| Canadian cost and royalty | C, E | $18/lb real underground and mill variable cost, tested $13–27, plus $13 million site cost and $1.15/lb of site support. Gross royalty and surcharge proxy totals 9.2266% including Roughrider’s 1.9766% NSR. The modeled 10% and 15% profit royalty uses a capex deduction pool and approximates other deductions. Sustaining capex is $7.50/lb, reflecting replacement and infrastructure beyond the first mine plan. [Saskatchewan, Uranium Information Circular, p. 2](https://pubsaskdev.blob.core.windows.net/pubsask-prod/97774/Uranium_Information_Circular-April_2021.pdf#page=2) · [Cameco, 2026 McArthur River Technical Report, §22.6](https://www.sec.gov/Archives/edgar/data/1009001/000119312526447681/d183354dex991.htm) · [Uranium Royalty Corp., FY2026 10-K, Roughrider royalty](https://www.sec.gov/Archives/edgar/data/2143673/000119312526321135/uroy-20260430.htm) |
| Conversion economics | F | **$35/kgU** real toll, tested $24–54, with $13/kgU variable cost, $17 million fixed and $1/kgU site support. Gross build through P9 is about $900 million real, tested at 0.76–1.48×, with **35%** support on build costs, tested 15–50%. Reinvestment includes $2.10/kgU upkeep and later additions. Peer fuel-services figures mix conversion and fabrication. UEC remains in engineering, and the cost, award terms and capacity are uncommitted judgments. [UEC, October 2026 10-Q, UR&C update](https://www.sec.gov/Archives/edgar/data/1334933/000143774926039279/uec20261031_10q.htm) · [Cameco, Q3 2026 MD&A, Fuel Services and market indicators](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm) |
| Working capital | A–F | Opening purchase stock releases at filed carrying cost. Owned production carries **47 inventory days**, tested 30–82, after a P1 inventory build. Receivables are 6.5% of sales and operating payables 7.6% of cash costs before purchased trade cost. This is a shipment and operating-credit judgment based on October inventories and balances. [UEC, October 2026 10-Q, balance sheet and Note 3](https://www.sec.gov/Archives/edgar/data/1334933/000143774926039279/uec20261031_10q.htm) |
| Cash tax | A–F | U.S. 21% federal plus 1% effective state. Canada 27% at 15% federal plus 12% provincial. FY2026 effective tax benefit was about 1.84%, and cash income taxes were zero in FY2024–26. Start with the filed $431.608 million U.S. loss pool, including $260.078 million indefinite and excluding the estimated $128 million already blocked. The model starts with 80% availability plus an allowance for post-fiscal-year losses and applies expiration and the post-2017 80% deduction limit. Availability is tested at 35–100%. Canadian losses of C$16.515 million translate to $11.460 million, of which 60% is made available to the modeled Canadian assets. Mature cash taxes use statutory rates. Remaining U.S. modeled indefinite losses at P10 are about $194 million in A, $396 million in B and $369 million in D. Their possible finite use after P10 is omitted from terminal cash flow, a conservative simplification with the largest dollar effect in A. [UEC, FY2026 10-K, Note 18](https://www.sec.gov/Archives/edgar/data/1334933/000143774926031414/uec20260731_10k.htm) · [IRS, Net Operating Loss Cases, limitation and carryforward](https://www.irs.gov/irm/part4/irm_04-011-011) · [Canada Revenue Agency, Corporation Tax Rates, federal and Saskatchewan rows](https://www.canada.ca/en/revenue-agency/services/tax/businesses/topics/corporations/corporation-tax-rates.html) |
| Reclamation | A–F, G | Annual closure cash begins with the current obligation and adds capacity-linked spending, tested at 0.75–1.50×. Accretion is 4.3% of opening ARO. New obligations accrue as capacity is built, including a modeled $18 million remeasurement in D. D pays $35 million real of accelerated Wyoming remediation over P2–P5. G uses the approximate undiscounted company estimate as a priority claim. [UEC, October 2026 10-Q, Note 9 and Liquidity](https://www.sec.gov/Archives/edgar/data/1334933/000143774926039279/uec20261031_10q.htm) |
| Nonproducing project recovery | A, B, D, F | Net P4 recoveries of **$125 million, $190 million, $150 million and $125 million**, respectively, tested at 0.60–1.24×. The judgments use the $150 million negotiated Roughrider price and $179.6 million Sweetwater cash acquisition as asset-level references with discounts and different operating rights retained in each branch. No comparable sale price exists for the precise modeled bundles. The historical Verdera consideration included shares, illustrating the cash realization risk. [UEC, October 2022 8-K, Item 2.01](https://www.sec.gov/Archives/edgar/data/1334933/000143774922024468/uec20221020b_8k.htm) · [UEC, FY2026 10-K, investing cash flow and Note 2](https://www.sec.gov/Archives/edgar/data/1334933/000143774926031414/uec20260731_10k.htm) · [enCore, September 2026 10-Q, Verdera transaction](https://www.sec.gov/Archives/edgar/data/1500881/000162828026073447/encr-20260930.htm) |
| Capital structure and steady state | A–F | `L = 0`. Excess assets are tested at 0.85–1.07× the cash-and-investment component before exercise proceeds. `g = 2.5%`, tested 2.0–3.25%. In the last two years the model moves capex toward steady-state net investment, subject to a 90%-of-D&A capex floor. The last-year capex and D&A pairs are $100.0/$88.1 million in A, $30.7/$34.1 million in B, $440.1/$282.6 million in C, $17.7/$18.0 million in D, $305.2/$243.6 million in E and $237.1/$182.4 million in F. |

## 3. Evidence on the five assumptions that move value most

I recorded the evidence that would move each input before the targeted searches, ran each range one at a time and ranked by the difference between weighted values at its endpoints. These tests leave probabilities fixed. The final value is **$1.990716** versus **$1.862663** with the same model structure and the three pre-evidence inputs. The changes are the central uranium price, replacement wellfield capital and the separate growth-capital factor. The range endpoints in the evidence table use the final inputs for the other assumptions.

**N1 — U.S. delivered scale.** Cameco’s Smith Ranch–Highland with satellites recovered 21.8 million pounds over 2002–15. Its 2015 production of 1.4 million pounds was below the 3 million pounds of licensed wellfield capacity and down 33% from 2014. It deferred wells when economics weakened. That shows both that a single hub can exceed UEC’s current run rate and that licensed capacity leaves room for large shortfalls. enCore’s September 2026 filing links lower extraction expectations to Texas approvals and reduced rig activity. UEC’s installed platform and multiple spokes support the physical plans conditional on their respective approvals. I keep the scale factor at **1.00×**. Evidence from sustained deliveries across several fields would narrow the range. [Cameco, 2015 Annual Report, Smith Ranch–Highland, Production](https://www.cameco.com/annual_report/2015/mda/our-operations-and-projects/uranium-operating-properties/smith-ranch-highland/) · [enCore, September 2026 10-Q, MD&A, Uranium Extraction](https://www.sec.gov/Archives/edgar/data/1500881/000162828026073447/encr-20260930.htm)

**N2 — Central incentive price.** American Uranium’s new Lo Herma scoping study models an 8% NPV break-even at about $67/lb for a standalone plant or $64/lb as a satellite. At $80/lb the standalone after-tax NPV is $32 million. The study’s early engineering and approximately 4.5 million recovered pounds limit its significance for global supply. Deep Yellow’s September activities report withdrew the fourth-quarter Tumas decision despite detailed engineering at 85% and civil work underway. The company cited financing conditions. Improving project economics at smaller satellites and continuing financing friction for larger mines both matter. I increase the central price from **$80 to $83/lb**. The increase is a judgment about the long-run price needed to finance marginal capacity. [American Uranium, December 15 Lo Herma Scoping Study, Tables 11–14](https://www.marketindex.com.au/asx/amu/announcements/lo-herma-scoping-study-delivers-lowcost-wyoming-isr-uranium-6A1360542) · [Deep Yellow, September 2026 Quarterly Activities, pp. 1–4 and 7](https://deepyellow.com.au/wp-content/uploads/September2026QuarterlyActivitiesReport28Oct26.pdf)

**N3 — U.S. variable extraction cost.** enCore’s nine-month cash cost on extracted pounds sold rose from $26.20/lb to $37.75/lb as output and mix changed. Its cash cost on remaining extracted inventory was $31.59/lb at September 30. The spread within the same operator argues for separate utilization and product-mix judgments. Lo Herma’s $33.70/lb scoping cash operating cost includes broader categories than the model’s per-pound variable line. UEC’s own latest quarter showed $32.80/lb at Christensen Ranch and $28.12/lb at Burke Hollow. The model retains **$26/lb Wyoming and $24/lb Texas** before royalties and site overhead. The reporting differences leave the mature variable component unsettled within the tested range. [enCore, September 2026 10-Q, pp. 45–46, Cost of Extracted Pounds and Inventory Remaining](https://www.sec.gov/Archives/edgar/data/1500881/000162828026073447/encr-20260930.htm) · [American Uranium, December 15 Scoping Study, operating cost summary](https://www.marketindex.com.au/asx/amu/announcements/lo-herma-scoping-study-delivers-lowcost-wyoming-isr-uranium-6A1360542) · [UEC, December 10 results, Operational Highlights](https://www.sec.gov/Archives/edgar/data/1334933/000143774926039288/ex_1056496.htm)

**N4 — Restricted-supply price.** Global Atomic reported a revised Dasa capital cost of $743.6 million, $251.8 million already invested and further funding and export-route work. It also reported the September $96/lb term indicator. On the other side, NexGen is building Rook I, with a four-year construction plan and permission for up to 30 million pounds annually. A new, accessible source at that scale can reduce scarcity. Denison also disclosed a fixed portion of uranium sales with an average of $95.17/lb. Those transactions and development paths support a meaningful lower bound for the high regime, while Dasa’s unresolved route and capital show why timely supply is uncertain. I keep **$110/lb** conditional on persistent fragmentation and delayed accessible supply. [Global Atomic, November 12 results, pp. 1–3, Dasa capital and exports](https://s29.q4cdn.com/426815530/files/doc_news/2026/11/12/GLO-November-12-2026-2.pdf) · [NexGen, Rook I, Summary and Four Year Build](https://www.nexgenenergy.ca/rook-1-project) · [Denison, September 2026 Quarterly Report, Uranium Sales and Project Financing](https://denisonmines.com/site/assets/files/7390/2026-09-dmc-q3-report-web.pdf#page=26)

**N5 — Replacement wellfield capital.** Lo Herma’s preliminary $53.5 million sustaining capital over 4.5 million recovered pounds implies about **$11.90/lb**, including items beyond wells. The Shirley Basin amended technical report estimates **$17.36/lb** of wellfield development based on Lost Creek practice. The comparison is above the initial $13 estimate on one side and below it on the other, with UEC’s nearby geology more comparable to the Wyoming projects than to an industry average. I raise the model to **$14/lb** and retain a separate plant-support charge. The new evidence also distinguishes replacement wells from growth capital. Ur-Energy’s commissioned satellite route and its revised $30.5 million 2026 Shirley Basin construction estimate support a **0.90×** growth-only factor for UEC’s staged profile. The expansion still needs permits, water systems and multiple sites. [American Uranium, December 15 Scoping Study, sustaining capital and recovered pounds](https://www.marketindex.com.au/asx/amu/announcements/lo-herma-scoping-study-delivers-lowcost-wyoming-isr-uranium-6A1360542) · [Ur-Energy, Shirley Basin Amended Technical Report, p. 92](https://www.sec.gov/Archives/edgar/data/1375205/000165495424003015/urg_ex962.pdf#page=92) · [Ur-Energy, June 2026 10-Q, Shirley Basin development and capital](https://www.sec.gov/Archives/edgar/data/1375205/000110465926093458/urg-20260630x10q.htm)

## 4. Persistence, evidence, sensitivities and outcome values

### Persistence

| ID | Last period and operating margin | What the margin rests on | Moat beyond it | R | Benchmark or peer for R |
|---|---|---|---|---:|---|
| A | P10, 20.74% | 4.5 million U.S. pounds, replacement fields, $78.02/lb real cycle price and absorption of fixed cost | None | 9.46% | None |
| B | P10, 0.08% | Selected fields and smaller overhead at $51.70/lb real, with competitive return close to break-even | None | 9.46% | None |
| C | P20, 43.24% | $103.40/lb real restricted-supply price and high-grade Canadian contribution after royalties | None | 9.46% | None |
| D | P10, 17.18% | Texas throughput, lean overhead and completion of accelerated Wyoming work | None | 9.46% | None |
| E | P20, 29.33% | Mature Saskatchewan output at replacement grades, normal royalties and domestic field utilization | None | 9.46% | None |
| F | P20, 28.74% | Mature U.S. production and contracted toll revenue with 8.26 million kgU of utilization | None | 9.46% | None |

### Evidence

Endpoints are in **input order**, low then high. A higher cost lowers weighted value.

| ID | Assumption and outcomes | Initial figure and tested range | Weighted $/share at each end | What would raise or lower it | Evidence | Figure after testing |
|---|---|---|---:|---|---|---|
| N1 | U.S. delivered scale, A–F | 1.00×, 0.72–1.20× | 1.3680 / 2.4290 | Raise on sustained multi-field shipments. Lower on recurring approval or wellfield gaps. | [Cameco, Smith Ranch–Highland production](https://www.cameco.com/annual_report/2015/mda/our-operations-and-projects/uranium-operating-properties/smith-ranch-highland/) · [enCore, September 2026 10-Q, extraction MD&A](https://www.sec.gov/Archives/edgar/data/1500881/000162828026073447/encr-20260930.htm) | **1.00× kept.** Comparable hubs establish capacity to scale, while current delivery data leave utilization uncertain. |
| N2 | Central real uranium price, A/D/E/F | $80/lb, $68–92 | 1.4009 / 2.3383 | Raise if needed mines still face funding gaps. Lower if incremental supply is funded at cheaper contract economics. | [American Uranium, Lo Herma Tables 11–14](https://www.marketindex.com.au/asx/amu/announcements/lo-herma-scoping-study-delivers-lowcost-wyoming-isr-uranium-6A1360542) · [Deep Yellow, Tumas financing and FID](https://deepyellow.com.au/wp-content/uploads/September2026QuarterlyActivitiesReport28Oct26.pdf) | **$83.** Higher funding hurdle, tempered by viable satellite economics. |
| N3 | Variable extraction cost, A–F | $26/lb Wyoming reference, $22–34 | 2.2386 / 1.4841 | Raise on recurring grade, chemical or recovery problems. Lower on sustained efficiency at utilization. | [enCore, September 2026 10-Q, extracted cost tables](https://www.sec.gov/Archives/edgar/data/1500881/000162828026073447/encr-20260930.htm) · [UEC, December 10 results, field cash costs](https://www.sec.gov/Archives/edgar/data/1334933/000143774926039288/ex_1056496.htm) | **$26 kept.** Site, royalty and utilization differences explain part of the observed range. |
| N4 | Restricted real uranium price, C | $110/lb, $95–120 | 1.6969 / 2.1861 | Raise if affordable projects still stall and trade fragments. Lower if new accessible reserves enter service or funded alternate routes open. | [Global Atomic, November 2026 Dasa update](https://s29.q4cdn.com/426815530/files/doc_news/2026/11/12/GLO-November-12-2026-2.pdf) · [NexGen, Rook I build](https://www.nexgenenergy.ca/rook-1-project) · [Denison, Q3 uranium contracts](https://denisonmines.com/site/assets/files/7390/2026-09-dmc-q3-report-web.pdf#page=26) | **$110 kept.** New construction and unresolved supply bottlenecks point in opposite directions. |
| N5 | Replacement field capital, A–F | $13/lb, $9–19 | 2.1724 / 1.8090 | Raise on more wells, lower recovery or disposal build. Lower on longer productive field life and cheaper satellite patterns. | [American Uranium, Lo Herma capex and recovery](https://www.marketindex.com.au/asx/amu/announcements/lo-herma-scoping-study-delivers-lowcost-wyoming-isr-uranium-6A1360542) · [Ur-Energy, Shirley Basin Technical Report, p. 92](https://www.sec.gov/Archives/edgar/data/1375205/000165495424003015/urg_ex962.pdf#page=92) | **$14.** The Wyoming comparisons place $13 near the low side for recurring replacement work. |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at pre-fade year |
|---|---:|---:|---:|---:|
| A | $1.5357 | $1.2834 | $1.3941 | $0.8126 |
| B | $0.9114 | $0.9158 | $0.9137 | $0.5441 |
| C | $6.9904 | $4.8539 | $5.7824 | $6.6907 |
| D | $1.0141 | $0.9746 | $0.9918 | $0.6327 |
| E | $2.8094 | $1.9302 | $2.3092 | $2.7311 |
| F | $2.1361 | $1.4631 | $1.7514 | $2.0393 |
| G | $0.0000 | $0.0000 | $0.0000 | $0.0000 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | New Mine Incentive | 0.35 | $1.3941 |
| B | Low-Cost Supply | 0.20 | $0.9137 |
| C | Restricted Supply | 0.15 | $5.7824 |
| D | Hub Access Lost | 0.10 | $0.9918 |
| E | Roughrider Sanctioned | 0.10 | $2.3092 |
| F | Conversion Funded | 0.07 | $1.7514 |
| G | Forced Restructuring | 0.03 | $0.0000 |
| | **Probability-weighted model value** | **1.00** | **$1.99** |