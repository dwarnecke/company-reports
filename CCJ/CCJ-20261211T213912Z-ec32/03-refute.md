# Cameco refutation

**Corrected probability-weighted fair value is $13.07 per NYSE CCJ common share as of December 11, 2026, down from $17.33.** The largest corrections were the decline in Cigar Lake’s scheduled production in 2035–36 and Saskatchewan royalties. Lower near-term capital spending partly offset those changes. The seven outcome probabilities remain as originally assigned. All amounts below are USD unless an original CAD input is identified. Sources were retrieved December 11, 2026.

## Findings

### Independent challenge

I rebuilt the model from filed balances, the fiscal-year guidance bridge and the stated annual operating drivers. The rebuild reproduced all seven original values to four decimal places and all six original pre-fade sensitivities. I calculated owner cash flow both directly from investee distributions and by deducting retained investee earnings from net income. Those calculations agreed, and the opening-to-closing operating balance sheets balanced in every year. The latest official Treasury observation I could verify was December 10 at 4.93%. Damodaran’s December 1 adjusted-payout premium was 4.62%, giving `r = 0.0955` by exact addition. The November prospectus confirms 435,532,978 common shares and 39,063 options, totaling 435,572,041 on the gross-exercise basis used here. September debt was $693.73m and cash was $598.30m, from CAD 996.952m and CAD 859.820m. I retained the $414.633m excess cash bridge, `L = 13.978362%`, and the separate $91.898m PV of the CRA recovery assumption. The actual December stub cash balance, effective borrowing headroom and recovery date remain uncertain. [U.S. Treasury, December 2026 daily par curve, December 10 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?page=28&type=daily_treasury_yield_curve) · [Damodaran, Equity Risk Premiums, December 1 observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Cameco November prospectus, Description of Share Capital](https://www.sec.gov/Archives/edgar/data/1009001/000119312526450176/d817484dsuppl.htm) · [Cameco Q3 statements, financial position and notes 6, 9 and 15](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex993.htm) · [Independent PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/CCJ/CCJ-20261211T213912Z-ec32/workings/03-refute-dcf.ps1)

**Westinghouse and Inkai timing.** The fourth-quarter Westinghouse bridge deducted CAD 427m of adjusted nine-month EBITDA from a $370m unadjusted annual estimate. On the stated basis, the deduction is CAD 330m, giving $140.37m of Q4 EBITDA. The Q4 capital residual is $78.41m, calculated from the $180m annual assumption less CAD 146m spent through September. The prior bridge used $52m. Inkai’s April 2026 dividend was based on FY2025 performance. I put the full modeled $112m expected payment in P1 and calculate subsequent annual dividends from prior-calendar-year earnings. The amounts remain estimates. The dates and earnings basis follow Cameco’s disclosures. [Cameco Q3 MD&A, Westinghouse Outlook pp. 21–22, Inkai p. 29 and Westinghouse segment results p. 30](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm)

**Mine volumes and costs.** The Cigar Lake reserve plan already includes the extension and shows Cameco’s share dropping to 3.927m lb in 2035 and 0.382m in 2036 at the former 54.547% interest. At 57.418% those figures become 4.13m and 0.40m lb. The updated McArthur plan provides 15.334m attributable pounds in each year. The resulting calendar ceilings are 19.47m and 15.74m lb, versus 24m and 22m in the original Contracted Fuel path. Funded Fleet had even more owned production. A–E now use those ceilings and buy the additional pounds required for the same deliveries. F already models a lower combined volume, with a reduced McArthur contribution continuing through P10. [Cigar Lake Technical Report, §22.1 Table 22-1 and §22.4](https://www.cameco.com/sites/default/files/documents/cameco-2023-cigar-lake-technical-report.pdf#page=155) · [Cameco Q3 statements, Note 4, Cigar Lake acquisition](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex993.htm) · [McArthur River 2026 Technical Report, §§16 and 22, production and economic tables](https://www.sec.gov/Archives/edgar/data/1009001/000119312526447681/d183354dex991.htm)

The recurring cash care-and-maintenance estimate rises from $23m to about $41m in calendar 2027. The input is the CAD 64.5m guidance midpoint less CAD 5.6m of annualized noncash charges, followed by 2% nominal escalation. I also replaced the former royalty proxy with the published 4.25% basic royalty, 3% resource surcharge and 10% and 15% marginal profit-royalty tiers. The forecast applies these to owned pounds and estimates eligible deductions from modeled mine costs and capex. The exact future use of royalty deduction balances is unavailable. The corrected calculation recognizes the known gross levies and increases the profit royalty when mining margins increase. [Cameco Q3 MD&A, financial outlook, curtailed operations and cash-cost bridge pp. 19–22, 32 and 44](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm) · [McArthur Technical Report, §22.6 Royalties](https://www.sec.gov/Archives/edgar/data/1009001/000119312526447681/d183354dex991.htm) · [Cigar Lake Technical Report, §22.6 Royalties](https://www.cameco.com/sites/default/files/documents/cameco-2023-cigar-lake-technical-report.pdf#page=157)

**Funded Fleet and its financing.** The four units in the middle case occupy two sites. At the company’s $20–26bn overnight cost per two-unit project, they imply $40–52bn in total. The government participation interest requires a final investment decision and definitive agreements for at least $80bn of qualifying construction. The original model assumed vesting in P4 and charged an equivalent $12.4m against first terminal-year cash. I removed that charge from B’s middle case. A larger qualifying commitment could activate it. Westinghouse’s July 31 confidential draft S-1 supports the possibility of an IPO. The public record gives no offer mix, retained ownership or use of proceeds that I could value. The model already reflects the cash economics of Cameco’s existing interest. [Cameco Q3 MD&A, illustrative AP1000 two-unit economics pp. 37–39](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm) · [Cameco and Brookfield partnership, Participation Interest terms](https://www.cameco.com/media/news/cameco-and-brookfield-establish-transformational-partnership-with-united-states) · [Cameco July 31, 2026, Westinghouse draft registration announcement](https://www.cameco.com/media/news/cameco-announces-westinghouses-confidential-submission-of-draft-registration-statement)

**Moats and outcomes.** McArthur’s producing high-grade deposit and Key Lake infrastructure are in operation, and the licences extend to October 2043. Rival projects can add supply and compress the return earned from the resource without replicating the deposit. In D, the corrected P10 consolidated operating margin is 1.44%, and P11 NOPAT of $355m is about 5.8% of the closing P10 operating capital. The McArthur study’s 11.9% is a pre-tax project IRR using historical investment and projected remaining reserves. It does not support an 11.50% after-tax return on incremental group investment in D’s buyer’s market. I set D’s `R` to 9.55% while retaining its corrected operating margin. A, B, C and E retain 11.50% because McArthur still contributes at higher realized prices and the research identified a continuing cost advantage. The 13.04% normalized U.S. metals and mining return is an industry benchmark. Cameco’s 4.97%, 9.63% and 7.24% historical operating return proxies show why the premium still depends on the outcome. Cigar Lake’s reserve advantage is time-boxed. Westinghouse qualification supports retention where customers face validation and outage risks. The filings support that barrier for some work, while compatible rival reloads support E as a separate path. [CNSC, Key Lake and McArthur licensing dates](https://www.cnsc-ccsn.gc.ca/eng/corporate/transparency/proactive-disclosure/disclosure-transition-material/deputy-head-briefing-binder-2024/) · [McArthur Technical Report, §22 Economics](https://www.sec.gov/Archives/edgar/data/1009001/000119312526447681/d183354dex991.htm) · [Damodaran, January 2026 U.S. Return on Capital, Metals & Mining](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html) · [Cameco Q3 MD&A, Westinghouse Operating Plants](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm) · [World Nuclear Association, Fuel Fabrication, suppliers](https://world-nuclear.org/information-library/nuclear-fuel-cycle/conversion-enrichment-and-fabrication/fuel-fabrication)

I tested the outcome precedence of restructuring, mine impairment, reload erosion, persistent oversupply, funded fleet, laser commercialization and the residual contracted-fuel path. It resolves overlaps without a probability adjustment. D still requires a durable supply response through the recovery. Every operating path already has the P3–P5 industry correction. In A, P4 uranium sales of about $2.21bn are 28% below the unstressed 35m lb at $88/lb. A year of that severity falls between the shorter historical corrections and the multi-year post-Fukushima contraction. The fixed-price tranche and contracted volumes support a shallower company-level sales response than the latter industry decline. F begins in P2 under its own assumptions, so incremental replacement inventory now begins in P2. After the corrections, F has owner contributions of $41.6m in P3 and $172.1m in P4. The owner-funding convention and fixed diluted count remain in force. [Cameco Q3 MD&A, uranium price sensitivity and contract commitments pp. 23–25](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm) · [EIA, 2025 Uranium Marketing Annual, historical deliveries and inventories](https://www.eia.gov/uranium/marketing/)

Port Hope’s licence renewal is a near-term condition. The current licence expires February 28, 2027, and CNSC staff reported satisfactory compliance. The Commission’s decision was unavailable in the records I verified. McClean Lake’s renewal and required mill access remain conditions of the Cigar Lake path and a trigger for F if durably lost. The NRC issued the Paducah licence November 30, as research already assumed. Financing and repeat commercial deliveries still distinguish C. Westinghouse’s December 8 Saudi announcement was an indicative two-unit offer, with the contract and funding still to be decided. It belongs among the possible foreign awards already considered. The operating record reviewed on December 11 disclosed no verified subsequent substantive filing or award requiring a probability change. [CNSC, Port Hope renewal hearing and staff assessment](https://www.cnsc-ccsn.gc.ca/eng/the-commission/hearings-meetings/hearings/port-hope-conversion-facility/) · [CNSC, McClean Lake licence and renewal notice](https://www.cnsc-ccsn.gc.ca/eng/consultations-engagement/participant-funding-program/funding/2025-07-mcl-umm/) · [U.S. NRC, November 30 Paducah licence](https://content.govdelivery.com/accounts/USNRC/bulletins/4349597) · [Westinghouse, December 8 Saudi indicative offer](https://info.westinghousenuclear.com/news/westinghouse-board-of-directors-approves-ap1000-indicative-offer-for-saudi-arabia) · [Cameco issuer news archive](https://www.cameco.com/media/news?page=0)

### Outside challenge and consensus

I ranked official filings and regulator records first for facts, then the full Goldman Sachs sell-side report for its disclosed assumptions, then dated broker remarks reported by Stockwatch, then MarketScreener, Simply Wall St and Yahoo Finance for consensus. I used TIKR’s commentary as a lead to the reported target and IPO discussion. No blog or automated summary supplied a DCF input. [Goldman Sachs, April 1, 2024 Cameco initiation, pp. 1–3](https://d28lcup14p4e72.cloudfront.net/273862/8722818/Cameco%20Corp.%20%28CCJ%29%20Attractive%20Exposure%20to%20Uranium%20SupplyDemand%20Fundame.pdf#page=1) · [Stockwatch, December 8 report on Desjardins](https://www.stockwatch.com/News/Item/Z-C%21CCO-3891466/C/CCO) · [MarketScreener, Cameco Projected Income Statement](https://ca.marketscreener.com/quote/stock/CAMECO-CORPORATION-1409364/finances/) · [Simply Wall St, Future Growth, December 10 data](https://simplywall.st/stocks/us/energy/nyse-ccj/cameco/future) · [Yahoo Finance, CCJ Analysis, Estimate tables](https://finance.yahoo.com/quote/CCJ/analysis/) · [TIKR, December 10 commentary](https://www.tikr.com/blog/cameco-has-lost-half-its-value-since-january-wall-street-still-sees-114)

Goldman’s April 2024 $55 target used a 12-month horizon and 30× through-cycle P/E. Its $74/lb FY2027 realization compares with $70/lb in this run’s 2027 calendar inputs. The latest company sensitivity spans about $68–73/lb at $80–100 spot, which supports keeping the stated $70 middle case. The broker framework uses a multiple and a different date, cash-flow basis and share count. Desjardins’ reported December 7 target of CAD 165 converts to $114.81 at the run’s FX rate. Its public excerpt gives a thesis about tighter uranium supply and improved term economics. The underlying cash flows, discount rate, horizon details and valuation share count were unavailable in the excerpt. Both targets remain outside diagnostics. [Goldman Sachs, April 2024 report, Valuation and realized price estimates p. 3](https://d28lcup14p4e72.cloudfront.net/273862/8722818/Cameco%20Corp.%20%28CCJ%29%20Attractive%20Exposure%20to%20Uranium%20SupplyDemand%20Fundame.pdf#page=3) · [Stockwatch, Desjardins remarks and target](https://www.stockwatch.com/News/Item/Z-C%21CCO-3891466/C/CCO) · [Cameco Q3 MD&A, 2027 uranium realization sensitivity pp. 23–24](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm)

The largest outside numerical discrepancy is earnings. MarketScreener reports fiscal 2026–28 sales of CAD 3,430m, 3,965m and 4,429m and net income of CAD 495.2m, 1,104m and 1,355m. It separately reports calendar EPS of CAD 1.04, 2.67 and 3.46. The income-to-EPS ratios imply 476m, 413m and 392m shares across those periods. The source does not reconcile the estimate cohorts or adjustments. I used the published net income series and divided by the verified 435.572041m shares for both model and consensus. I removed filed 9M2026 sales of CAD 2,278.201m and common earnings of CAD 198.686m from the 2026 forecasts to get the Q4 stub. P1 uses 20/92 of that stub and 345/365 of FY2027. P2 uses 20/365 of FY2027 and 346/366 of FY2028. This is a date-weighted comparison. Quarterly seasonality within 2027–28 remains unknown. Weighted model figures include no operating earnings contribution from G, which is valued on recovery. [MarketScreener, Projected Income Statement and Calendar, FY2026–28 columns](https://www.marketscreener.com/quote/stock/CAMECO-CORPORATION-1409364/calendar/) · [Cameco Q3 statements, earnings attributable to equity holders](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex993.htm) · [Consensus calculations](/C:/Users/Dylan/projects/company-reports/CCJ/CCJ-20261211T213912Z-ec32/workings/03-refute-consensus.ps1)

Scale explains $12.34m of the $411.94m P1 net-income gap and $19.33m of the $465.85m P2 gap. The published estimates do not separate the income adjustments, investee contributions and tax needed to allocate the remaining $399.60m and $446.52m between basis and margin. Standardizing the share count removes the denominator difference from EPS and causes zero net-income basis adjustment. The same vendor’s published cash-flow series shows $637.12m and $841.97m for FY2027 and FY2028, from CAD 915.6m and CAD 1,210m. Its FY2025 entry reconciles to reported operating cash less capex. The forecast provides no bridge for economic SBC, investee retentions, net borrowing or other owner cash-flow adjustments. [MarketScreener, Capex and Free Cash Flow series](https://ca.marketscreener.com/quote/stock/CAMECO-CORPORATION-1409364/finances/) · [Cameco 2025 Annual Report, consolidated cash flows p. 125](https://www.cameco.com/sites/default/files/documents/cameco-2025-annual-report.pdf)

The outside capex comparison exposed a primary-source discrepancy in the opposite direction. In A, calendar 2027–28 capex was about $265m plus $116m in 2027 and $395m in 2028, equivalent to about CAD 548m and CAD 568m in total. Cameco’s FY2025 report gave CAD 400–450m for 2027 and CAD 350–400m for 2028. Q3 subsequently deferred some work from 2026, and the newer McArthur study budgets CAD 282.3m and CAD 179.1m for those two years. I set the revised common capex base to **$347.93m and $285.30m**, from judgmental CAD 500m and CAD 410m, preserving case-specific increments and deferrals. The higher amounts relative to the original company ranges allow for delayed work and the updated mine plan. Royalty deductions adjust to the lower eligible spend. [Cameco 2025 Annual Report, Outlook for Investing Activities p. 54](https://www.cameco.com/sites/default/files/documents/cameco-2025-annual-report.pdf#page=55) · [Cameco Q3 MD&A, revised capital outlook pp. 19–20](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm) · [McArthur Technical Report, §22.1 annual capex](https://www.sec.gov/Archives/edgar/data/1009001/000119312526447681/d183354dex991.htm)

## Corrections and recheck

The P1 sales bridge still gives $2,689.6m in all continuing outcomes. The September quarter’s $430.8m annualizes to $1,723.1m, while the FY2026 model of $2,401m falls within the company’s filed CAD 3,320–3,570m range. The implied Q4 delivers 9.5m lb of uranium and 4.9m kgU of Fuel Services, compared with Q3’s 5.6m lb and 2.2m kgU. The delivery schedule and repricing explain the increase into P1. After cash-cost corrections, A’s P1 margin is 15.2%. P2 contributes about $100m more EBIT on $253m of increased sales. The cycle lowers A’s EBIT to $352m in P4. A recovers to $791m in P7 before higher purchased volumes and tighter mature margins reduce P10 EBIT to $399m. The original P5 and P10 sales comparisons still pass. The largest gap is D’s P5 at +2.87%, and the lowest is C’s P10 at −2.44%. The mine correction changes the sourcing mix and the margin on each dollar sold. [Cameco Q3 MD&A, delivery and sales outlook and segment results](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm) · [Cameco Q3 interim statements, reported quarter revenue](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex993.htm)

The corrected research record also includes the FY2025 disclosed **1:1 maximum funded debt to tangible net worth**, where funded debt incorporates specified cash and guarantee exclusions. Q3 confirmed covenant compliance and described restrictions on total debt including financial assurances. I could not independently calculate current lender-defined headroom. This factual correction does not change the DCF’s borrowing policy or the restructuring probability. B’s operating path remains four funded AP1000s at two U.S. sites with follow-on project work. **Resolved by** funded final investment decisions and construction notices for at least four units across two U.S. sites before 2032. A separate definitive qualifying commitment of at least $80bn settles the government participation question. [Cameco FY2025 Annual Report, Debt Covenants p. 55](https://www.cameco.com/sites/default/files/documents/cameco-2025-annual-report.pdf#page=56) · [Cameco Q3 MD&A, Debt Covenants p. 25](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm) · [Cameco and Brookfield U.S. partnership, vesting terms](https://www.cameco.com/media/news/cameco-and-brookfield-establish-transformational-partnership-with-united-states)

The affected schedules follow. `W` is Westinghouse at Cameco’s 49% share. The owned column is million uranium pounds. Gross profit, NI, operating balances and cash are USD millions. Operating cash is $220m in every year. The last two columns plus operating cash give the normalized operating balance sheet. The earlier revenue and physical delivery schedules still apply. [Rebuilt schedules and intermediate values](/C:/Users/Dylan/projects/company-reports/CCJ/CCJ-20261211T213912Z-ec32/workings/03-refute-schedules.md)

### A · Contracted Fuel

| P | Owned / U gross | EBIT / NI | W NI / cash | Inkai cash | D&A / capex | ΔWC / other investment | Borrowing / FCFE / PV | PP&E / investees / WC | Other assets / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 21.2/559.5 | 408.5/359.0 | −5.2/51.2 | 112.0 | 194.1/350.6 | 0.9/−94.6 | 8.8/305.0/278.4 | 2,709.9/1,987.8/478.4 | −384.4/702.5/4,309.2 |
| 2 | 22.9/654.8 | 508.7/467.6 | 19.5/34.5 | 66.5 | 204.6/288.8 | 51.2/4.9 | 19.6/346.9/289.0 | 2,794.1/1,990.7/529.7 | −382.4/722.1/4,429.9 |
| 3 | 24.9/740.5 | 604.4/569.7 | 55.5/29.9 | 75.6 | 219.9/406.8 | 89.8/41.1 | 44.4/296.3/225.4 | 2,980.9/2,029.8/619.5 | −380.4/766.5/4,703.3 |
| 4 | 25.0/506.9 | 352.3/402.4 | 93.4/59.6 | 79.5 | 224.8/409.0 | −2.5/37.8 | 30.7/213.7/148.4 | 3,165.1/2,065.6/616.9 | −378.4/797.2/4,892.0 |
| 5 | 24.1/693.4 | 565.8/602.3 | 131.8/177.4 | 72.1 | 223.5/400.2 | 20.0/−27.3 | 23.7/456.6/289.4 | 3,341.7/2,036.4/637.0 | −376.4/820.9/5,037.7 |
| 6 | 24.0/813.0 | 699.2/743.8 | 166.4/196.7 | 79.1 | 227.6/405.4 | 27.3/−8.4 | 27.5/574.6/332.4 | 3,519.5/2,026.0/664.3 | −374.4/848.4/5,207.0 |
| 7 | 24.9/896.5 | 791.1/849.1 | 199.6/208.3 | 88.6 | 237.7/420.2 | 6.8/10.0 | 27.9/677.7/357.9 | 3,701.9/2,034.0/671.2 | −372.4/876.2/5,378.4 |
| 8 | 25.0/871.0 | 772.0/860.6 | 225.5/217.3 | 94.0 | 242.7/424.1 | −11.7/22.2 | 26.8/695.6/335.3 | 3,883.3/2,054.1/659.5 | −370.4/903.1/5,543.4 |
| 9 | 19.8/649.4 | 556.4/720.9 | 243.0/227.1 | 94.4 | 214.0/352.0 | −9.8/31.0 | 22.2/584.0/257.0 | 4,021.3/2,083.1/649.6 | −368.4/925.3/5,680.4 |
| 10 | 15.9/493.6 | 399.0/623.4 | 257.9/238.0 | 95.7 | 193.2/296.5 | 4.6/37.3 | 20.3/498.5/200.2 | 4,124.6/2,118.4/654.2 | −366.4/945.6/5,805.3 |

### B · Funded Fleet

| P | Owned / U gross | EBIT / NI | W NI / cash | Inkai cash | D&A / capex | ΔWC / other investment | Borrowing / FCFE / PV | PP&E / investees / WC | Other assets / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 21.2/564.1 | 413.1/362.3 | −5.2/51.2 | 112.0 | 194.1/380.8 | 0.9/−94.6 | 13.0/282.3/257.7 | 2,740.1/1,987.8/478.4 | −384.4/706.7/4,335.3 |
| 2 | 22.9/676.1 | 543.4/496.6 | 20.6/22.1 | 66.5 | 204.6/320.8 | 59.9/21.1 | 27.6/327.0/272.4 | 2,856.3/2,006.9/538.3 | −382.4/734.3/4,504.9 |
| 3 | 24.9/779.8 | 672.3/629.5 | 61.4/−33.2 | 78.1 | 219.9/438.8 | 114.9/112.4 | 62.4/245.7/186.9 | 3,075.2/2,117.3/653.3 | −380.4/796.7/4,888.7 |
| 4 | 25.9/600.8 | 489.0/526.1 | 108.2/−59.5 | 83.9 | 230.3/451.6 | 31.1/177.4 | 60.1/156.4/108.6 | 3,296.5/2,292.7/684.4 | −378.4/856.7/5,258.4 |
| 5 | 25.1/861.7 | 796.6/817.5 | 164.6/63.9 | 81.3 | 229.5/443.8 | 63.0/125.8 | 56.3/470.7/298.3 | 3,510.8/2,416.5/747.3 | −376.4/913.1/5,605.1 |
| 6 | 25.9/1,034.6 | 998.0/1,031.5 | 223.2/129.9 | 93.6 | 239.3/460.8 | 51.1/116.8 | 54.4/696.6/403.0 | 3,732.3/2,531.2/798.4 | −374.4/967.5/5,940.0 |
| 7 | 26.9/1,155.2 | 1,143.5/1,197.7 | 277.3/198.4 | 102.9 | 250.0/477.1 | 34.4/101.4 | 50.7/885.5/467.6 | 3,959.3/2,630.6/832.9 | −372.4/1,018.2/6,252.2 |
| 8 | 27.0/1,124.5 | 1,135.8/1,225.1 | 312.0/235.6 | 110.2 | 255.2/482.2 | −11.4/91.9 | 43.0/960.6/463.1 | 4,186.3/2,720.6/821.5 | −370.4/1,061.2/6,516.8 |
| 9 | 19.9/783.4 | 817.7/1,015.0 | 334.7/252.1 | 110.2 | 214.7/385.4 | −10.4/99.7 | 36.3/791.3/348.2 | 4,357.1/2,818.2/811.2 | −368.4/1,097.6/6,740.5 |
| 10 | 15.9/590.4 | 640.0/906.3 | 353.9/265.8 | 111.5 | 193.2/328.5 | 7.4/107.3 | 35.0/691.2/277.7 | 4,492.4/2,923.6/818.6 | −366.4/1,132.5/6,955.6 |

### C · Laser Commercialization

| P | Owned / U gross | EBIT / NI | W NI / cash | Inkai cash | D&A / capex | ΔWC / other investment | Borrowing / FCFE / PV | PP&E / investees / WC | Other assets / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 21.2/559.5 | 408.5/359.0 | −5.2/51.2 | 112.0 | 194.1/350.6 | 0.9/−94.6 | 8.8/305.0/278.4 | 2,709.9/1,987.8/478.4 | −384.4/702.5/4,309.2 |
| 2 | 22.9/654.8 | 508.7/467.6 | 19.5/34.5 | 66.5 | 204.6/288.8 | 51.2/11.0 | 20.5/341.7/284.7 | 2,794.1/1,996.8/529.7 | −382.4/723.0/4,435.1 |
| 3 | 24.9/740.5 | 604.4/569.7 | 55.5/29.9 | 75.6 | 219.9/406.8 | 89.8/65.7 | 47.8/275.2/209.3 | 2,980.9/2,060.4/619.5 | −380.4/770.8/4,729.6 |
| 4 | 25.0/519.8 | 365.3/413.7 | 93.4/59.6 | 79.5 | 224.8/409.0 | 2.5/95.6 | 39.4/170.9/118.7 | 3,165.1/2,154.0/621.9 | −378.4/810.3/4,972.4 |
| 5 | 24.1/730.5 | 603.0/633.5 | 131.8/177.4 | 73.9 | 223.5/400.2 | 42.5/51.2 | 37.8/401.0/254.2 | 3,341.7/2,203.2/664.4 | −376.4/848.0/5,204.8 |
| 6 | 24.0/853.2 | 739.3/789.1 | 166.4/196.7 | 83.2 | 227.6/405.4 | 29.4/76.5 | 39.6/545.1/315.4 | 3,519.5/2,277.6/693.8 | −374.4/887.7/5,448.8 |
| 7 | 24.9/938.8 | 833.5/911.6 | 199.6/208.3 | 92.7 | 237.7/420.2 | 6.8/63.8 | 35.4/693.9/366.5 | 3,701.9/2,339.4/700.6 | −372.4/923.0/5,666.5 |
| 8 | 25.0/911.9 | 812.9/933.2 | 225.5/217.3 | 98.1 | 242.7/424.1 | −12.6/51.2 | 30.8/743.9/358.6 | 3,883.3/2,388.6/688.0 | −370.4/953.8/5,855.7 |
| 9 | 19.8/694.0 | 601.0/808.3 | 243.0/227.1 | 98.3 | 214.0/352.0 | −4.9/40.8 | 24.3/658.7/289.9 | 4,021.3/2,427.4/683.1 | −368.4/978.1/6,005.3 |
| 10 | 15.9/528.1 | 433.5/711.8 | 257.9/238.0 | 101.6 | 193.2/296.5 | 4.7/45.1 | 21.4/580.1/233.0 | 4,124.6/2,470.5/687.8 | −366.4/999.5/6,137.0 |

### D · Supply Rebalance

| P | Owned / U gross | EBIT / NI | W NI / cash | Inkai cash | D&A / capex | ΔWC / other investment | Borrowing / FCFE / PV | PP&E / investees / WC | Other assets / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 21.2/554.8 | 403.8/355.5 | −5.2/51.2 | 112.0 | 194.1/318.7 | 0.9/−94.6 | 4.3/329.0/300.3 | 2,678.0/1,987.8/478.4 | −384.4/698.0/4,281.8 |
| 2 | 21.9/572.0 | 417.2/392.9 | 19.5/34.5 | 66.5 | 199.3/239.1 | 21.0/−3.1 | 8.1/343.2/286.0 | 2,717.8/1,982.7/499.5 | −382.4/706.1/4,331.5 |
| 3 | 22.9/537.5 | 380.7/385.4 | 55.5/29.9 | 68.1 | 208.8/348.9 | 37.1/27.3 | 28.6/209.6/159.4 | 2,857.9/2,008.0/536.5 | −380.4/734.7/4,507.3 |
| 4 | 22.1/282.8 | 98.8/193.5 | 93.4/59.6 | 59.8 | 207.7/343.9 | −26.7/32.7 | 19.9/71.2/49.4 | 2,994.1/2,038.7/509.8 | −378.4/754.6/4,629.7 |
| 5 | 21.1/347.4 | 178.6/284.4 | 131.8/177.4 | 49.9 | 205.8/336.5 | −31.7/−41.7 | 8.0/235.1/149.0 | 3,124.8/1,995.0/478.1 | −376.4/762.6/4,679.0 |
| 6 | 21.9/398.2 | 231.2/358.7 | 166.4/196.7 | 45.9 | 215.2/354.4 | 9.5/−20.6 | 17.9/248.5/143.7 | 3,264.1/1,972.4/487.6 | −374.4/780.5/4,789.2 |
| 7 | 22.9/422.3 | 252.0/407.8 | 199.6/208.3 | 47.8 | 225.4/373.0 | −5.6/0.9 | 20.0/285.0/150.5 | 3,411.6/1,971.3/481.9 | −372.4/800.4/4,912.0 |
| 8 | 23.0/402.8 | 228.4/417.3 | 225.5/217.3 | 49.4 | 230.2/381.4 | −8.2/17.9 | 22.5/278.9/134.4 | 3,562.9/1,987.2/473.8 | −370.4/822.9/5,050.5 |
| 9 | 19.7/315.8 | 137.1/368.7 | 243.0/227.1 | 50.9 | 213.3/340.3 | −6.3/25.6 | 20.5/242.8/106.8 | 3,689.9/2,010.8/467.5 | −368.4/843.4/5,176.3 |
| 10 | 15.9/228.0 | 37.3/308.9 | 257.9/238.0 | 52.2 | 193.2/291.7 | −0.2/29.8 | 17.9/198.7/79.8 | 3,788.4/2,038.6/467.3 | −366.4/861.3/5,286.6 |

### E · Reload Erosion

E’s revised uranium production, consolidated EBIT, D&A, capex, PP&E, working capital and other net operating assets follow A. Its investee and cash-flow differences are below.

| P | NI | W NI / cash | Other investment | Borrowing / FCFE / PV | Investees | Debt / equity |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 359.0 | −5.2/51.2 | −94.6 | 8.8/305.0/278.4 | 1,987.8 | 702.5/4,309.2 |
| 2 | 456.9 | 8.8/25.5 | 3.2 | 19.4/337.7/281.4 | 1,989.1 | 721.9/4,428.5 |
| 3 | 541.4 | 27.1/7.9 | 34.7 | 43.5/273.5/208.0 | 2,021.8 | 765.4/4,696.4 |
| 4 | 343.0 | 33.9/13.6 | 24.2 | 28.8/165.9/115.2 | 2,044.0 | 794.2/4,873.4 |
| 5 | 509.9 | 39.2/104.8 | −47.2 | 20.9/381.3/241.7 | 1,994.8 | 815.1/5,002.0 |
| 6 | 626.3 | 48.7/101.6 | −31.0 | 24.3/476.5/275.7 | 1,961.8 | 839.4/5,151.8 |
| 7 | 715.2 | 65.3/97.0 | −13.0 | 24.6/563.5/297.6 | 1,946.8 | 864.1/5,303.4 |
| 8 | 720.0 | 84.3/99.0 | −0.6 | 23.6/574.5/277.0 | 1,944.2 | 887.7/5,448.9 |
| 9 | 575.5 | 97.0/104.6 | 7.5 | 19.0/458.9/201.9 | 1,949.7 | 906.6/5,565.6 |
| 10 | 473.3 | 107.1/111.4 | 13.0 | 16.9/369.3/148.3 | 1,960.7 | 923.6/5,669.6 |

### F · Mine Impairment

| P | Owned / U gross | EBIT / NI | W NI / cash | Inkai cash | D&A / capex | ΔWC / other investment | Borrowing / FCFE / PV | PP&E / investees / WC | Other assets / debt / equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 21.2/559.5 | 408.5/359.0 | −5.2/51.2 | 112.0 | 194.1/350.6 | 0.9/−94.6 | 8.8/305.0/278.4 | 2,709.9/1,987.8/478.4 | −384.4/702.5/4,309.2 |
| 2 | 17.2/356.6 | 201.7/240.1 | 19.5/34.5 | 66.5 | 172.8/223.5 | 103.3/14.4 | 23.5/95.3/79.4 | 2,760.6/1,990.7/581.7 | −373.0/726.0/4,454.1 |
| 3 | 12.3/220.3 | 65.5/167.7 | 55.5/29.9 | 75.6 | 147.9/277.3 | 39.1/74.7 | 34.0/−41.6/−31.6 | 2,890.1/2,029.8/620.8 | −337.3/760.0/4,663.3 |
| 4 | 11.1/5.7 | −171.3/−41.7 | 93.4/59.6 | 79.5 | 143.7/242.7 | −39.0/91.7 | 21.2/−172.1/−119.5 | 2,989.0/2,065.6/581.8 | −281.4/781.2/4,793.8 |
| 5 | 11.0/177.2 | 34.1/207.4 | 131.8/177.4 | 72.1 | 146.2/221.0 | −1.1/21.1 | 13.3/125.8/79.7 | 3,063.8/2,036.4/580.7 | −231.1/794.5/4,875.3 |
| 6 | 11.0/237.6 | 111.6/329.0 | 166.4/196.7 | 79.1 | 149.1/217.2 | 25.7/27.4 | 16.9/224.7/130.0 | 3,131.9/2,026.0/606.4 | −193.3/811.4/4,979.6 |
| 7 | 11.0/252.0 | 141.1/385.2 | 199.6/208.3 | 88.6 | 152.0/217.0 | 22.4/28.6 | 16.2/285.3/150.7 | 3,197.0/2,031.8/628.8 | −170.5/827.7/5,079.4 |
| 8 | 11.0/228.9 | 126.2/384.6 | 225.5/217.3 | 92.0 | 154.9/220.7 | −5.5/32.5 | 13.0/304.9/147.0 | 3,262.7/2,051.8/623.3 | −158.0/840.6/5,159.2 |
| 9 | 10.1/167.6 | 70.8/362.5 | 243.0/227.1 | 92.4 | 151.9/210.1 | −5.8/36.0 | 12.4/286.5/126.1 | 3,320.9/2,080.5/617.5 | −150.7/853.0/5,235.2 |
| 10 | 9.1/113.9 | 15.5/330.2 | 257.9/238.0 | 93.7 | 148.4/199.8 | 5.7/37.3 | 13.2/248.9/100.0 | 3,372.2/2,115.6/623.2 | −148.4/866.2/5,316.5 |

### Corrected terminal and equity bridges

I recalculated terminal investment from `g × NOPAT / R`, then reran cash flow, borrowing, discounting and the equity bridge separately from the forecast loop. Reinvestment is 19.5652% of NOPAT in A, B, C and E and 23.5602% in D and F. Each continuing outcome adds $506.531m of excess cash, option proceeds and tax-claim PV. G’s $184m P4 shortfall still gives an unfloored −$0.2933/share and zero after flooring. All corrected values match the final rerun. The probabilities sum to exactly 1.00. The per-share values as printed give $13.0731 when weighted, which rounds to $13.07. The JSON matches those printed values.

| ID | P10 EBIT margin | `R` | Terminal NOPAT / NI | Terminal net investment / borrowing | Terminal FCFE | Explicit PV / terminal PV | Rechecked value per share |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 10.98% | 11.50% | 677.65/639.63 | 132.58/18.53 | 525.58 | 2,713.43/2,891.96 | 14.0319 |
| B | 14.07% | 11.50% | 974.01/928.47 | 190.57/26.64 | 764.55 | 3,083.49/4,206.85 | 17.9003 |
| C | 11.35% | 11.50% | 770.17/729.99 | 150.69/21.06 | 600.36 | 2,708.65/3,303.45 | 14.9657 |
| D | 1.44% | 9.55% | 355.19/320.56 | 83.68/11.70 | 248.57 | 1,559.42/1,367.75 | 7.8832 |
| E | 10.98% | 11.50% | 523.37/486.24 | 102.40/14.31 | 398.15 | 2,325.13/2,190.79 | 11.5307 |
| F | 0.53% | 9.55% | 388.73/350.10 | 91.58/12.80 | 271.32 | 940.16/1,492.92 | 6.7488 |

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The Q4 Westinghouse EBITDA bridge mixed adjusted nine-month performance with an unadjusted annual estimate. [Cameco Q3 MD&A pp. 21–22 and 30](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm) | Confirmed, applied | +$0.0233 |
| F2 | Calculation error | Q4 Westinghouse capex used $52m instead of the $78.41m fiscal residual. [Cameco Q3 MD&A pp. 21–22 and 30](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm) | Confirmed, applied | −$0.0072 |
| F3 | Calculation error | The cash-flow schedule prorated Inkai’s annual payment and tied later dividends to the wrong earning period. [Cameco Q3 MD&A, Inkai p. 29](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm) | Confirmed, applied | −$0.0263 |
| F4 | Assumption | Owned supply in A–E exceeded the filed 2035–36 production plans without an identified replacement mine. [Cigar Lake Table 22-1](https://www.cameco.com/sites/default/files/documents/cameco-2023-cigar-lake-technical-report.pdf#page=155) · [McArthur §§16 and 22](https://www.sec.gov/Archives/edgar/data/1009001/000119312526447681/d183354dex991.htm) | Confirmed, applied | −$2.3842 |
| F5 | Assumption | The $23m ongoing care-and-maintenance line undercounted cash costs of the curtailed assets. [Cameco Q3 MD&A pp. 19, 32 and 44](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm) | Confirmed, applied | −$0.4162 |
| F6 | Assumption | The uranium royalty proxy understated the disclosed Saskatchewan gross charges and profit royalty. [McArthur Technical Report §22.6](https://www.sec.gov/Archives/edgar/data/1009001/000119312526447681/d183354dex991.htm) | Confirmed, applied | −$1.6738 |
| F7 | Calculation error | B treated two two-unit projects costing $40–52bn in total as satisfying the $80bn U.S. participation threshold. [Cameco Q3 AP1000 economics](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm) · [Cameco participation terms](https://www.cameco.com/media/news/cameco-and-brookfield-establish-transformational-partnership-with-united-states) | Confirmed, applied | +$0.0393 |
| F8 | Calculation error | F began incremental replacement inventory in P1 even though its impairment begins in P2. [Original model script](/C:/Users/Dylan/projects/company-reports/CCJ/CCJ-20261211T213912Z-ec32/workings/02-model-dcf.ps1) | Confirmed, applied | +$0.0008 |
| F9 | Assumption | Corrected Supply Rebalance economics do not support an 11.50% after-tax return on new capital. [McArthur Technical Report §22](https://www.sec.gov/Archives/edgar/data/1009001/000119312526447681/d183354dex991.htm) · [Cameco 2025 Annual Report, financial statements](https://www.cameco.com/sites/default/files/documents/cameco-2025-annual-report.pdf) | Confirmed, applied | −$0.0308 |
| F10 | Outside discrepancy | MarketScreener’s aggregator capex series exposed excessive near-term model capex, which the issuer’s investment outlook and mine plan support reducing. [MarketScreener Capex](https://ca.marketscreener.com/quote/stock/CAMECO-CORPORATION-1409364/finances/) · [Cameco 2025 investing outlook p. 54](https://www.cameco.com/sites/default/files/documents/cameco-2025-annual-report.pdf#page=55) | Partly confirmed, applied | +$0.2229 |
| F11 | Assumption | The funded-debt covenant threshold was available in the FY2025 filing even though current headroom could not be verified. [Cameco 2025 Annual Report, Debt Covenants p. 55](https://www.cameco.com/sites/default/files/documents/cameco-2025-annual-report.pdf#page=56) | Confirmed, applied | $0.0000 |
| F12 | Assumption | The Port Hope record supports a live renewal condition, with no verified evidence for a separate durable shutdown path. [CNSC Port Hope hearing](https://www.cnsc-ccsn.gc.ca/eng/the-commission/hearings-meetings/hearings/port-hope-conversion-facility/) | Rejected | — |
| F13 | Assumption | The confidential Westinghouse filing establishes an IPO proposal, with the financing and ownership consequences still undisclosed. [Cameco July 31, 2026 release](https://www.cameco.com/media/news/cameco-announces-westinghouses-confidential-submission-of-draft-registration-statement) | Rejected | — |
| F14 | Assumption | The Paducah licence and Saudi indicative offer do not resolve C’s commercialization trigger or B’s funded U.S. construction trigger. [NRC Paducah licence](https://content.govdelivery.com/accounts/USNRC/bulletins/4349597) · [Westinghouse Saudi proposal](https://info.westinghousenuclear.com/news/westinghouse-board-of-directors-approves-ap1000-indicative-offer-for-saudi-arabia) | Rejected | — |
| F15 | Outside discrepancy | Goldman Sachs’s dated direct sell-side report uses a $74/lb calendar 2027 realization and a P/E target, while updated company sensitivities support the modeled contract realization. [Goldman Sachs April 2024 p. 3](https://d28lcup14p4e72.cloudfront.net/273862/8722818/Cameco%20Corp.%20%28CCJ%29%20Attractive%20Exposure%20to%20Uranium%20SupplyDemand%20Fundame.pdf#page=3) · [Cameco Q3 uranium sensitivity](https://www.sec.gov/Archives/edgar/data/1009001/000119312526439858/d106072dex992.htm) | Rejected | — |
| F16 | Outside discrepancy | Desjardins’s newer sell-side target reported by Stockwatch lacks the underlying cash flows and discount basis needed for a like-for-like valuation comparison. [Stockwatch December 8 report](https://www.stockwatch.com/News/Item/Z-C%21CCO-3891466/C/CCO) | Rejected | — |
| F17 | Outside discrepancy | MarketScreener’s aggregator earnings exceed the operating forecast, with too little public basis or unit-cost detail to support adopting the difference. [MarketScreener fiscal estimates](https://ca.marketscreener.com/quote/stock/CAMECO-CORPORATION-1409364/finances/) | Rejected | — |
| F18 | Outside discrepancy | MarketScreener’s aggregator free cash flow uses a historical operating-cash-less-capex basis and provides no forward reconciliation to owner cash flow. [MarketScreener Free Cash Flow](https://ca.marketscreener.com/quote/stock/CAMECO-CORPORATION-1409364/finances/) · [Cameco 2025 Annual Report, cash flow statements](https://www.cameco.com/sites/default/files/documents/cameco-2025-annual-report.pdf) | Rejected | — |

### Workings

This table tests the original values using the original inputs. The corrected recomputations appear in the terminal bridge and final outcome table.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A · Contracted Fuel | 18.3605 | 18.3605 |
| B · Funded Fleet | 24.4186 | 24.4186 |
| C · Laser Commercialization | 19.5302 | 19.5302 |
| D · Supply Rebalance | 10.2445 | 10.2445 |
| E · Reload Erosion | 15.8593 | 15.8593 |
| F · Mine Impairment | 7.8227 | 7.8227 |
| G · Parent Restructuring | 0.0000 | 0.0000 |

### Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | MarketScreener rebased | 2,782.08 | 770.97 | 1.770 |
| P1 | Probability-weighted model | 2,635.82 | 351.98 | 0.808 |
| P1 | A · Contracted Fuel | 2,689.62 | 359.03 | 0.824 |
| P2 | MarketScreener rebased | 3,064.67 | 933.44 | 2.143 |
| P2 | Probability-weighted model | 2,851.97 | 438.63 | 1.007 |
| P2 | A · Contracted Fuel | 2,942.98 | 467.59 | 1.074 |

### Gaps

The sign is consensus minus A. The combined basis and margin residual is $399.60m in P1 and $446.52m in P2.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +411.94 | Not computable from disclosed detail | +12.34 | Not computable separately from basis |
| P2 | +465.85 | Not computable from disclosed detail | +19.33 | Not computable separately from basis |

### Sensitivities

Each column changes one input. The revised P7 margins, capex, D&A and working-capital ratios are the hold levels. Borrowing sensitivity permits refinancing of existing debt.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | 16.16 | 12.41 | 13.62 | 17.31 |
| B | 20.92 | 15.61 | 17.26 | 22.20 |
| C | 17.36 | 13.15 | 14.49 | 18.37 |
| D | 8.76 | 7.18 | 7.63 | 9.41 |
| E | 13.17 | 10.28 | 11.19 | 14.85 |
| F | 7.65 | 6.03 | 6.48 | 7.54 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Contracted Fuel | 0.35 | $14.03 |
| B | Funded Fleet | 0.25 | $17.90 |
| C | Laser Commercialization | 0.08 | $14.97 |
| D | Supply Rebalance | 0.20 | $7.88 |
| E | Reload Erosion | 0.05 | $11.53 |
| F | Mine Impairment | 0.05 | $6.75 |
| G | Parent Restructuring | 0.02 | $0.00 |

**Weighted fair value: $13.07 per share.**

### Change log

Changes are sequential. Identical printed cents indicate a change in the underlying unrounded value within the same cent.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.35 → 0.35 | 18.36 → 18.38 |
| F1 | B | 0.25 → 0.25 | 24.42 → 24.44 |
| F1 | C | 0.08 → 0.08 | 19.53 → 19.55 |
| F1 | D | 0.20 → 0.20 | 10.24 → 10.27 |
| F1 | E | 0.05 → 0.05 | 15.86 → 15.88 |
| F1 | F | 0.05 → 0.05 | 7.82 → 7.85 |
| F2 | A | 0.35 → 0.35 | 18.38 → 18.38 |
| F2 | B | 0.25 → 0.25 | 24.44 → 24.43 |
| F2 | C | 0.08 → 0.08 | 19.55 → 19.55 |
| F2 | D | 0.20 → 0.20 | 10.27 → 10.26 |
| F2 | E | 0.05 → 0.05 | 15.88 → 15.88 |
| F2 | F | 0.05 → 0.05 | 7.85 → 7.84 |
| F3 | A | 0.35 → 0.35 | 18.38 → 18.34 |
| F3 | B | 0.25 → 0.25 | 24.43 → 24.38 |
| F3 | C | 0.08 → 0.08 | 19.55 → 19.51 |
| F3 | D | 0.20 → 0.20 | 10.26 → 10.29 |
| F3 | E | 0.05 → 0.05 | 15.88 → 15.84 |
| F3 | F | 0.05 → 0.05 | 7.84 → 7.81 |
| F4 | A | 0.35 → 0.35 | 18.34 → 16.07 |
| F4 | B | 0.25 → 0.25 | 24.38 → 19.99 |
| F4 | C | 0.08 → 0.08 | 19.51 → 17.08 |
| F4 | D | 0.20 → 0.20 | 10.29 → 9.37 |
| F4 | E | 0.05 → 0.05 | 15.84 → 13.57 |
| F5 | A | 0.35 → 0.35 | 16.07 → 15.65 |
| F5 | B | 0.25 → 0.25 | 19.99 → 19.56 |
| F5 | C | 0.08 → 0.08 | 17.08 → 16.66 |
| F5 | D | 0.20 → 0.20 | 9.37 → 8.95 |
| F5 | E | 0.05 → 0.05 | 13.57 → 13.14 |
| F5 | F | 0.05 → 0.05 | 7.81 → 7.38 |
| F6 | A | 0.35 → 0.35 | 15.65 → 13.80 |
| F6 | B | 0.25 → 0.25 | 19.56 → 17.52 |
| F6 | C | 0.08 → 0.08 | 16.66 → 14.74 |
| F6 | D | 0.20 → 0.20 | 8.95 → 7.81 |
| F6 | E | 0.05 → 0.05 | 13.14 → 11.30 |
| F6 | F | 0.05 → 0.05 | 7.38 → 6.50 |
| F7 | B | 0.25 → 0.25 | 17.52 → 17.67 |
| F8 | F | 0.05 → 0.05 | 6.50 → 6.52 |
| F9 | D | 0.20 → 0.20 | 7.81 → 7.66 |
| F10 | A | 0.35 → 0.35 | 13.80 → 14.03 |
| F10 | B | 0.25 → 0.25 | 17.67 → 17.90 |
| F10 | C | 0.08 → 0.08 | 14.74 → 14.97 |
| F10 | D | 0.20 → 0.20 | 7.66 → 7.88 |
| F10 | E | 0.05 → 0.05 | 11.30 → 11.53 |
| F10 | F | 0.05 → 0.05 | 6.52 → 6.75 |

```json
[
  {"name": "Contracted Fuel", "probability": 0.35, "fair_value": 14.03},
  {"name": "Funded Fleet", "probability": 0.25, "fair_value": 17.90},
  {"name": "Laser Commercialization", "probability": 0.08, "fair_value": 14.97},
  {"name": "Supply Rebalance", "probability": 0.20, "fair_value": 7.88},
  {"name": "Reload Erosion", "probability": 0.05, "fair_value": 11.53},
  {"name": "Mine Impairment", "probability": 0.05, "fair_value": 6.75},
  {"name": "Parent Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```