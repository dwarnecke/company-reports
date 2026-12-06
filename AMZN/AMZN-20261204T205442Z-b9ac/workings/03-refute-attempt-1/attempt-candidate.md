# Amazon.com, Inc. | Refute | December 4, 2026

The corrected probability-weighted fair value is **$255.64 per AMZN common share**, up **$1.06** from the model. The independent reconstruction reproduced all six original values to the cent. Five corrections changed the going-concern values. The evidence supported retaining all six outcomes and their probabilities.

## Findings and independent checks

I reconstructed the opening balances from Amazon’s filings and rebuilt the forecasts from the stated driver inputs using separate PowerShell calculations. I completed that work before reading outside estimates. Reported amounts and transaction terms below are sourced. Forecast inputs and realizability discounts are judgments. Cash flows, balances and values are derived. All web sources were retrieved December 4, 2026. Schedules use USD billions, except per-share values.

### Opening balances, discounting and the first period

- **Discount rate and shares.** The last published nominal 10-year Treasury par yield I could verify at the cutoff was **5.08% on December 3**. Damodaran’s December 1 trailing-12-month implied U.S. equity premium with adjusted payout was **4.62%**, giving `r = 0.0508 + 0.0462 = 0.0970`. I could not verify a December 4 Treasury row. The share denominator remains **10.945138306 billion**, calculated from 10.813138306 billion shares outstanding October 21 plus the 0.132 billion Q3 dilution increment. The $10.929 billion share count used by one outside valuation is Amazon’s Q3 weighted-average diluted count and measures a different period. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, December 3 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date=2026-05-15&page=24&type=daily_treasury_yield_curve) · [Damodaran, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [Amazon Q3 2026 Form 10-Q, cover and Note 1 EPS reconciliation](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm)
- **Debt and cash.** I reconstructed September financing debt of **$204.553 billion** from $179.952 billion of current and long-term debt, $0.380 billion of short-term borrowing, $14.495 billion of finance leases and $9.726 billion of other financing obligations. Against $474.726 billion of identified operating capital this gives `L = 43.0886448%`, displayed. Operating leases remain in operating costs. The bridge from September starts with $114.226 billion of cash and marketable securities and adds $5.158 billion of estimated pre-valuation operating and investment cash and $11.575 billion from the announced convertible, net of capped-call costs. Provisional opening debt is **$217.553 billion**. Amazon expected the issue to close December 4. I found no closing confirmation by the cutoff, so proceeds, debt and any incremental dilution remain provisional. The model’s $20 billion operating minimum and $3 billion potentially trapped cash reserve are estimates. [Amazon Q3 2026 Form 10-Q, balance sheet and Notes 1–5](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm) · [Amazon December 1 convertible pricing release, closing, proceeds and capped calls](https://press.aboutamazon.com/2026/12/amazon-com-inc-announces-pricing-of-13-billion-0-75-convertible-senior-notes)
- **Period 1.** The forecast combines the last 27 days of 2026 and the first 338 days of 2027. It uses the filed Q4 guidance midpoints of **$243.5 billion revenue and $31.0 billion operating income**, with ranges of $240–247 billion and $28.5–33.5 billion. Nine-month actuals plus those midpoints imply FY2026 revenue of $827.569 billion and operating income of $110.389 billion. Filed Q3 revenue was $201.944 billion, including $45.984 billion at AWS. Corrected period-1 AWS revenue spans $206.254–233.926 billion, against a $183.936 billion annualized Q3 run rate. A has $222.325 billion in P1 and $284.548 billion in P2. B has $233.926 billion and $324.024 billion. Management projected above 40% calendar-year AWS growth in both 2027 and 2028. The model assumes that commissioning and customer acceptance spread some revenue over a longer period. I retained that distinction because the filing quantifies demand and backlog without a commissioning schedule that settles the conversion rate. Amazon’s roughly $220 billion FY2026 capex figure is cash capex. Model capital additions also include leased and unpaid equipment. [Amazon Q3 2026 earnings exhibit, CEO remarks, supplemental data and Q4 guidance](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000038/amzn-20260930xex991.htm) · [Amazon Q3 2026 Form 10-Q, Notes 1, 4 and 9](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm)

### Outcomes, moats and economics

A and B remain distinct. B requires durable customer adoption of integrated silicon and managed services, with lower serving costs and greater attachment. Faster adoption of the same services under A belongs within A. C requires portability to change the pricing and retention of installed workloads. The CMA found present-day technical and commercial switching barriers, while the European Commission’s preliminary cloud designation and Amazon’s own hybrid offerings provide routes around some of them. The December re:Invent announcements strengthened the evidence of active investment in both integrated AWS tools and hybrid delivery. Product availability leaves realized utilization, customer switching and returns uncertain. [CMA, Cloud Services Market Investigation, final decision and switching appendices](https://www.gov.uk/cma-cases/cloud-services-market-investigation) · [European Commission, June 25 preliminary cloud designation](https://digital-markets-act.ec.europa.eu/commission-reaches-preliminary-position-amazons-and-microsofts-market-leading-cloud-services-should-2026-06-25_en) · [Amazon, December re:Invent briefing, Trainium and Anthropic collaboration sections](https://www.aboutamazon.com/news/aws/aws-re-invent-2026-ai-news-updates)

D requires a binding retail remedy. E requires independent shopping agents to divert discovery and checkout without a remedy. The FTC’s December 4 docket update still listed the sponsored-ad case as pending, with the November 5 complaint the latest listed filing. A narrow adverse ruling fits within the existing paths. The larger forced loss of seller and ad attachment belongs in D. F remains a separate refinancing failure. Every going concern includes the P3 downturn, with a modeled 5.8% Stores demand shortfall against trend, underused cloud capacity and higher fulfillment and inventory costs. The December 3 Leo agreement provides launch capacity from 2029. The release gives neither launch pricing nor committed subscriber revenue, so it leaves the case for a distinct consolidated outcome unresolved. I found no later dated release or filing within the valuation cutoff that changed an outcome. [FTC, Amazon advertising case, status and timeline](https://www.ftc.gov/legal-library/browse/cases-proceedings/amazon) · [FTC, Amazon marketplace case, docket and remedies sought](https://www.ftc.gov/legal-library/browse/cases-proceedings/1910129-1910130-amazoncom-inc-amazon-ecommerce) · [Amazon FY2022 Form 10-K, segment results](https://www.sec.gov/Archives/edgar/data/1018724/000101872423000004/amzn-20221231.htm) · [Amazon December 3 Leo launch agreement, terms and timing](https://www.aboutamazon.com/news/amazon-leo/amazon-leo-blue-origin-launch-deal)

The terminal return premium in A, B, D and E rests on installed workloads and managed-service attachment. B also requires successive silicon generations to sustain a cost advantage at scale. C gives up the cloud premium and relies on structural Stores delivery density. Stores accounts for about 77% of C’s P10 revenue. The cloud premiums would lose support if equivalent services made migration and multicloud economically routine. The Stores premium would lose support if Amazon lost enough local volume to erase its delivery cost advantage. Finite capacity commitments inform early cash flows. The CMA’s historical adjusted AWS return on capital above 20% and Walmart’s reported FY2026 ROI of 15.1% are checks on magnitude. Their definitions and existing asset bases limit the inference about Amazon’s **new** capital. The retained terminal `R` judgments are **11.70%, 13.70%, 11.00%, 10.50% and 10.60%** for A–E. They imply reinvestment of **32.05%, 27.37%, 34.09%, 35.71% and 35.38%** of terminal NOPAT. [CMA, profitability analysis, Appendix E §E.185 and Table E.4](https://assets.publishing.service.gov.uk/media/688b801164845fffe808906d/Appendix_E_-_Profitability_analysis.pdf) · [Walmart FY2026 Form 10-K, ROI reconciliation](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000055/wmt-20260131.htm)

From P5 to P10 the implied incremental EBIT margin is 26.0% in A, 30.7% in B and 18.0% in C. A and B assume more use of installed AWS capacity and higher managed-service mix. C retains price pressure and higher costs on portable workloads. D and E retain permanently lower Stores fee and ad economics after the cyclical recovery. Working capital responds to seller accruals, prepayments, inventory and equipment payment terms. SaaS-like assumptions about AWS cash margins or uniform financing of all cash uses would miss those effects. The P5 ratio-hold test reduces every going-concern value materially. It measures dependence on the improvement after P5. All P5 and P10 sales estimates are within 9% of their research sizes, and P10 growth is 4.90–5.63%, within two points of the 3.75% long-term rate. Filed results support the existence of scale and mix effects. The size of the realized price and unit-cost advantage remains a forecast judgment. [Amazon Q3 2026 Form 10-Q, Notes 1, 4 and 9](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm) · [AWS EC2 Capacity Blocks pricing, U.S. P5 and P6-B200 rows](https://aws.amazon.com/ec2/capacityblocks/pricing/)

## Corrections

1. **F1. Depreciation on P1 additions.** I recomputed depreciation after the capex calendar splice using the existing 3.7% AWS and 2.5% Stores new-addition factors and the same opening-asset charges. This corrects the PP&E roll and the associated operating costs.
2. **F2. Fulfillment calendar.** I spliced the fulfillment order index onto the same dates as its revenue. Amazon does not disclose the quarterly absolute package counts needed for a direct adjustment. I used the model’s Q4 merchandise and seller-services share, `$153.0 / $508.295`, as the seasonal weight for the 27-day adjustment.
3. **F3. Borrowing base.** I excluded forecast unrecovered customer support and legal cash charges from the investment on which `L` is applied. The cash outflows still reduce owner cash. This makes the borrowing base consistent with the operating balance sheet, which carries no recoverable asset for these items.
4. **F4. Listed investments.** Amazon reported $6.700 billion of listed equity and equity warrants in Item 3. Note 2’s cash and marketable securities table already contains $0.023 billion of equity securities. I added the remaining $6.677 billion once, using the September carrying value as the latest disclosed proxy and reserving 24% on gross proceeds because the tax basis is undisclosed. The addition is **$5.07452 billion**. I found no separate realizable value for the residual mixed private investments that could be established without overlap. [Amazon Q3 2026 Form 10-Q, Note 2 cash and marketable securities table and Item 3 Equity Investment Risk](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm)
5. **F5. Anthropic note principal.** The final prospectus gives $6.203 billion of Amazon principal before the IPO and $0.6127 billion converted at the offering, leaving **$5.5903 billion** for the cash fallback. The stock bridge already used 1.936452353 billion pro forma Class N shares and excluded them from the residual conversion entitlement. I retained those share inputs, the 30% conversion-realization judgment and the timing. The change applies to cash fallback principal. [Anthropic final prospectus, The Offering and MD&A, Convertible Notes](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Anthropic November 20 IPO closing release](https://www.anthropic.com/news/ipo-close)

Corrected excess assets are **$342.878 billion**. The largest position remains the Anthropic stock bridge, whose realization depends on the Class N terms, taxes and sale timing. The $50 billion OpenAI preferred carrying proxy also has no observable realization price. Interest on opening debt and the exclusion of earnings on excess assets are incorporated in normalized income. SBC stays in expense. Existing owners fund deficits and the diluted count stays constant. September revolving capacity and announced financings establish sources of liquidity. They do not establish future lender capacity at a fixed `L`. The no-new-borrowing sensitivity tests that dependency. [Amazon Q3 2026 Form 10-Q, Notes 2 and 5 and Item 5](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm) · [Anthropic final prospectus, Certain Stockholders, Convertible Notes and lock-ups](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm)

### Recomputed schedules for A–E

Owner cash equals net income plus D&A, less capex, working-capital use and other cash investment, plus net borrowing. A negative working-capital use is a release. Other cash includes operating tax timing, content, acquisitions and the applicable customer-support and legal cash. Capital equals financing debt plus operating equity before rounding in every year. The underlying checks used full decimal precision. [Independent PowerShell reconstruction](<C:/Users/Dylan/projects/company-reports/AMZN/AMZN-20261204T205442Z-b9ac/workings/03-refute-recompute.ps1>) · [Recomputed schedules and validation output](<C:/Users/Dylan/projects/company-reports/AMZN/AMZN-20261204T205442Z-b9ac/workings/03-refute-audit.md>)

| ID/P | Revenue | EBIT | Interest | Net income | D&A | Capex | WC use | Other cash | Borrowing | Owner cash | Capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A1 | 937.27 | 134.36 | 10.22 | 97.32 | 98.93 | 258.74 | 11.96 | 22.79 | 83.38 | −13.85 | 678.83 | 300.93 | 377.90 |
| A2 | 1071.32 | 159.55 | 14.14 | 113.72 | 127.59 | 279.73 | −12.05 | 14.84 | 66.15 | 24.95 | 832.36 | 367.09 | 465.27 |
| A3 | 1138.51 | 130.80 | 17.25 | 88.57 | 153.26 | 234.70 | 1.50 | 22.55 | 44.85 | 27.93 | 936.45 | 411.94 | 524.51 |
| A4 | 1298.67 | 188.24 | 19.36 | 131.72 | 172.06 | 263.86 | −22.80 | 28.41 | 41.36 | 75.69 | 1032.45 | 453.30 | 579.15 |
| A5 | 1469.46 | 242.73 | 21.31 | 172.71 | 191.47 | 275.29 | −17.14 | 33.02 | 42.96 | 115.97 | 1132.15 | 496.26 | 635.89 |
| A6 | 1635.67 | 290.78 | 23.32 | 208.62 | 210.00 | 289.32 | −13.59 | 39.73 | 45.44 | 148.60 | 1237.61 | 541.70 | 695.91 |
| A7 | 1789.93 | 331.79 | 25.46 | 238.94 | 228.01 | 295.77 | −11.85 | 44.40 | 43.22 | 181.85 | 1337.91 | 584.92 | 752.99 |
| A8 | 1933.11 | 368.22 | 27.49 | 265.77 | 244.77 | 302.77 | −10.85 | 49.03 | 41.44 | 211.04 | 1434.08 | 626.36 | 807.72 |
| A9 | 2061.59 | 398.90 | 29.44 | 288.18 | 260.00 | 298.10 | −10.80 | 51.60 | 34.00 | 243.28 | 1512.98 | 660.36 | 852.62 |
| A10 | 2175.10 | 425.92 | 31.04 | 308.01 | 272.47 | 295.89 | −10.24 | 53.98 | 28.94 | 269.79 | 1580.14 | 689.29 | 890.84 |
| B1 | 953.81 | 143.02 | 9.79 | 104.42 | 100.08 | 285.53 | 10.26 | 22.52 | 93.77 | −20.04 | 702.95 | 311.33 | 391.63 |
| B2 | 1122.17 | 182.87 | 14.01 | 132.01 | 133.77 | 332.67 | −12.91 | 14.65 | 86.11 | 17.48 | 902.79 | 397.43 | 505.36 |
| B3 | 1241.17 | 170.44 | 17.88 | 118.99 | 168.00 | 320.67 | 1.03 | 22.64 | 75.63 | 18.30 | 1078.32 | 473.07 | 605.25 |
| B4 | 1490.58 | 266.19 | 21.29 | 191.02 | 199.58 | 393.65 | −23.23 | 28.82 | 85.69 | 77.05 | 1277.18 | 558.75 | 718.43 |
| B5 | 1782.55 | 372.05 | 25.14 | 270.59 | 236.84 | 456.76 | −17.36 | 34.42 | 102.11 | 135.72 | 1514.16 | 660.87 | 853.30 |
| B6 | 2089.84 | 475.97 | 29.74 | 348.06 | 278.32 | 519.04 | −13.72 | 41.54 | 115.71 | 195.23 | 1782.70 | 776.58 | 1006.13 |
| B7 | 2406.22 | 580.15 | 34.95 | 425.26 | 323.28 | 575.23 | −11.79 | 46.67 | 123.59 | 262.02 | 2069.53 | 900.17 | 1169.36 |
| B8 | 2709.24 | 675.39 | 40.51 | 495.21 | 369.49 | 603.12 | −10.99 | 51.80 | 118.25 | 339.02 | 2343.97 | 1018.42 | 1325.55 |
| B9 | 2955.55 | 745.21 | 45.83 | 545.52 | 410.99 | 571.50 | −10.84 | 54.72 | 88.07 | 429.20 | 2548.36 | 1106.49 | 1441.87 |
| B10 | 3122.07 | 783.79 | 49.79 | 572.52 | 440.14 | 500.14 | −11.29 | 57.44 | 45.74 | 512.11 | 2654.51 | 1152.23 | 1502.28 |
| C1 | 919.97 | 122.88 | 12.40 | 86.68 | 97.27 | 214.94 | 14.16 | 23.65 | 66.15 | −2.65 | 638.85 | 283.70 | 355.14 |
| C2 | 1026.11 | 137.22 | 16.17 | 94.72 | 118.72 | 216.32 | −11.96 | 15.93 | 42.65 | 35.79 | 737.82 | 326.35 | 411.47 |
| C3 | 1065.43 | 102.82 | 18.60 | 65.69 | 136.09 | 173.78 | 1.28 | 23.57 | 25.83 | 28.98 | 797.75 | 352.18 | 445.58 |
| C4 | 1187.36 | 143.05 | 20.07 | 95.92 | 147.91 | 196.70 | −22.91 | 29.36 | 22.68 | 63.36 | 850.39 | 374.86 | 475.54 |
| C5 | 1312.89 | 176.93 | 21.37 | 121.34 | 160.30 | 198.29 | −17.33 | 32.68 | 22.98 | 90.98 | 903.74 | 397.84 | 505.89 |
| C6 | 1431.63 | 204.32 | 22.68 | 141.68 | 171.44 | 204.36 | −13.80 | 39.28 | 25.17 | 108.44 | 962.15 | 423.01 | 539.14 |
| C7 | 1537.10 | 223.93 | 24.11 | 155.86 | 182.05 | 205.45 | −12.07 | 43.84 | 23.77 | 124.46 | 1017.32 | 446.78 | 570.54 |
| C8 | 1632.17 | 239.16 | 25.47 | 166.68 | 191.72 | 207.18 | −11.05 | 48.36 | 22.74 | 136.65 | 1070.09 | 469.52 | 600.57 |
| C9 | 1723.14 | 253.15 | 26.76 | 176.59 | 200.63 | 210.39 | −10.99 | 50.84 | 21.38 | 148.35 | 1119.70 | 490.90 | 628.80 |
| C10 | 1807.54 | 266.15 | 27.98 | 185.77 | 208.83 | 213.26 | −10.27 | 53.14 | 20.38 | 158.85 | 1167.00 | 511.28 | 655.72 |
| D1 | 932.04 | 133.05 | 11.53 | 95.29 | 98.52 | 251.15 | 12.62 | 22.63 | 80.51 | −12.10 | 672.17 | 298.06 | 374.10 |
| D2 | 1015.70 | 144.16 | 15.80 | 100.42 | 124.60 | 259.63 | 2.21 | 18.38 | 64.30 | 9.10 | 821.39 | 362.36 | 459.03 |
| D3 | 1031.30 | 104.59 | 19.21 | 66.60 | 147.20 | 218.40 | 14.72 | 27.65 | 44.88 | −2.08 | 925.55 | 407.24 | 518.31 |
| D4 | 1123.34 | 140.34 | 21.58 | 92.63 | 162.89 | 236.59 | −6.28 | 26.84 | 38.72 | 37.08 | 1015.42 | 445.96 | 569.46 |
| D5 | 1221.81 | 171.41 | 23.64 | 115.26 | 178.61 | 244.22 | −0.62 | 26.75 | 39.53 | 63.06 | 1107.15 | 485.49 | 621.66 |
| D6 | 1333.38 | 201.85 | 25.73 | 137.37 | 193.92 | 258.95 | −2.18 | 32.27 | 40.99 | 83.24 | 1202.28 | 526.48 | 675.80 |
| D7 | 1443.10 | 229.49 | 27.90 | 157.24 | 209.01 | 265.04 | −3.04 | 35.95 | 38.32 | 106.62 | 1291.22 | 564.80 | 726.42 |
| D8 | 1542.45 | 253.48 | 29.93 | 174.36 | 222.84 | 269.43 | −2.34 | 39.56 | 36.11 | 126.67 | 1375.02 | 600.91 | 774.11 |
| D9 | 1642.33 | 276.66 | 31.85 | 190.95 | 235.59 | 269.77 | −4.93 | 41.44 | 30.46 | 150.72 | 1445.71 | 631.37 | 814.34 |
| D10 | 1730.23 | 296.66 | 33.46 | 205.30 | 246.31 | 267.36 | −4.81 | 43.20 | 25.61 | 171.47 | 1505.15 | 656.98 | 848.17 |
| E1 | 932.35 | 132.71 | 10.88 | 95.53 | 98.56 | 251.32 | 12.41 | 22.68 | 80.48 | −11.82 | 672.11 | 298.04 | 374.07 |
| E2 | 1047.28 | 152.72 | 14.90 | 107.80 | 125.60 | 267.05 | −7.55 | 14.27 | 63.24 | 22.88 | 818.88 | 361.28 | 457.60 |
| E3 | 1079.44 | 115.93 | 18.06 | 76.33 | 148.92 | 217.20 | 10.35 | 21.07 | 42.36 | 18.99 | 917.18 | 403.63 | 513.54 |
| E4 | 1191.82 | 158.28 | 20.18 | 107.71 | 164.94 | 239.83 | −11.64 | 25.84 | 37.78 | 56.41 | 1004.86 | 441.41 | 563.45 |
| E5 | 1297.10 | 191.42 | 22.07 | 132.09 | 180.72 | 243.12 | −2.09 | 28.99 | 38.48 | 81.27 | 1094.16 | 479.89 | 614.27 |
| E6 | 1400.90 | 219.20 | 23.99 | 152.26 | 195.37 | 254.15 | −0.34 | 34.40 | 40.00 | 99.42 | 1187.00 | 519.89 | 667.10 |
| E7 | 1499.30 | 242.70 | 25.99 | 169.03 | 209.62 | 259.48 | −0.60 | 37.90 | 37.56 | 119.42 | 1274.16 | 557.45 | 716.71 |
| E8 | 1600.06 | 266.41 | 27.87 | 186.06 | 223.03 | 266.16 | −3.24 | 41.66 | 35.13 | 139.66 | 1355.70 | 592.59 | 763.12 |
| E9 | 1692.03 | 286.37 | 29.63 | 200.25 | 235.26 | 264.66 | −3.39 | 43.44 | 29.93 | 160.73 | 1425.16 | 622.51 | 802.64 |
| E10 | 1781.11 | 306.22 | 31.13 | 214.57 | 245.70 | 264.13 | −5.63 | 45.30 | 25.03 | 181.51 | 1483.26 | 647.55 | 835.71 |

The terminal investment check applies `(g / R) × P11 NOPAT` in each case. The P11 jump over P10 investment follows that convention. I discounted year-end cash by repeated multiplication of the discount factor and applied the common-equity floor after the equity bridge. Going-concern raw values are positive. For F, $435 billion of recovery proceeds against $550 billion of claims gives a discounted unfloored value of **−$7.96** per share and a **$0.00** common recovery. Neither removing new borrowing in the stress case nor changing the discount rate by 100 basis points lifts it above zero.

| ID | Research P5 / P10 sales | Rebuilt P5 / P10 sales | P5 / P10 EBIT margin | P11 NOPAT | P11 investment | P11 net income | P11 owner cash | PV explicit cash | PV terminal cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1390 / 2000 | 1469.46 / 2175.10 | 16.52% / 19.58% | 344.67 | 110.47 | 319.40 | 256.53 | 648.17 | 1708.29 |
| B | 1690 / 2970 | 1782.55 / 3122.07 | 20.87% / 25.10% | 634.28 | 173.62 | 593.84 | 495.03 | 948.93 | 3296.46 |
| C | 1230 / 1680 | 1312.89 / 1807.54 | 13.48% / 14.72% | 215.38 | 73.43 | 192.65 | 150.86 | 470.21 | 1004.61 |
| D | 1200 / 1610 | 1221.81 / 1730.23 | 14.03% / 17.15% | 240.07 | 85.74 | 212.91 | 164.12 | 357.64 | 1092.88 |
| E | 1290 / 1730 | 1297.10 / 1781.11 | 14.76% / 17.19% | 247.81 | 87.67 | 222.55 | 172.66 | 440.61 | 1149.76 |

## Outside views and consensus

I ranked filings and regulators first for facts, then attributable professional research for forecasts, published sell-side summaries, consensus aggregators, and online valuations without independent editorial verification. I used their underlying disclosures where available. Outside forecasts and targets made no changes to the DCF.

- **S&P Global Market Intelligence, professional industry research.** The October 28 preview used pre-release fiscal-quarter forecasts. Its $45.4 billion AWS sales and 37.3% AWS margin were superseded by $45.984 billion and 38.7% in the filing. Its discussion of declining Anthropic investment gains helps explain the changing basis of annual consensus earnings. The preview gives no basis for sizing those gains in either forward period and supplies no comparable discount rate, share denominator or owner-cash schedule. [S&P Global Market Intelligence, Amazon Earnings Preview, AWS and consensus EPS sections](https://www.spglobal.com/market-intelligence/en/news-insights/research/2026/10/amazon-earnings-preview-q3-2026) · [Amazon Q3 2026 Form 10-Q, operating results and Note 9](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm)
- **RBC Capital and KeyBanc, sell-side views available through December 2 summaries.** Both read re:Invent as support for AWS growth above 40%. KeyBanc’s published target uses a fiscal 2028 earnings multiple. The public RBC summary gives no full cash-flow basis, share denominator or discount rate. Amazon itself had projected above 40% in both years, and the product release confirms the silicon and service roadmap. Paid utilization, on-time deployments and sustainable realized price remain the tests for B. The public information does not settle those tests or justify moving probability from A to B. [Investing.com, December 2 RBC summary](https://www.investing.com/news/analyst-ratings/amazon-stock-rating-reaffirmed-by-rbc-capital-on-aws-ai-compute-progress-93CH-5061514) · [Investing.com, December 2 KeyBanc summary](https://www.investing.com/news/analyst-ratings/amazon-stock-rating-reiterated-by-keybanc-on-aws-agentic-era-push-93CH-5061363) · [Amazon Q3 2026 earnings release, CEO comments](https://ir.aboutamazon.com/files/doc_earnings/2026/q3/earnings-result/AMZN-Q3-2026-Earnings-Release.pdf#page=1) · [Amazon, December re:Invent release, AWS silicon and Bedrock](https://www.aboutamazon.com/news/aws/aws-re-invent-2026-ai-news-updates)
- **MarketScreener, consensus aggregator.** Its fiscal income statements show materially higher forward net margins, and its FY2027–28 capex estimates of $301.366 billion and $339.908 billion exceed A’s P1–P2 total capital additions of $258.74 billion and $279.73 billion. The aggregator’s calendar years, capex definition and financing treatment limit the inference. Amazon gave a direction for 2027 cash capex and disclosed the gap between cash purchases and total additions, while leaving future commissioning and financing terms open. There is no usable DCF discount rate or horizon in the aggregation. I used its revenue and net-income figures for the dated diagnostic below. [MarketScreener, annual and quarterly Projected Income Statements and Cash Flow forecasts](https://www.marketscreener.com/quote/stock/AMAZON-COM-INC-12864605/finances/) · [Amazon Q3 2026 Form 10-Q, cash flow and Note 4](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm) · [Amazon October 29 earnings call, CEO capex remarks](https://stockanalysis.com/stocks/amzn/transcripts/720308-q3-2026/)
- **Peralta, lower-quality published online valuation with disclosed calculations.** Its November 19 segment model gives **$170.96** using fiscal 2027–36 enterprise free cash flow, **11.05% WACC**, **3%** perpetual growth, **17%** incremental ROIC and **10.929 billion** quarterly weighted-average diluted shares. This run uses December 4 anniversary periods, owner cash flow, **9.70%** equity discounting, **3.75%** perpetual growth and **10.945138306 billion** diluted shares. Peralta also reports a lower realizable value for strategic assets under different price dates and discounts. The September debt and lease balances reconcile to the primary filing. The 17% new-capital return and asset discounts are distinct judgments, and the different bases prevent attributing the value gap to one of them. [Peralta, November 19 Amazon valuation, Valuation and Equity Bridge](https://www.peralta.ai/equity-research/AMZN?edition=ccf8977d-6293-449c-a16d-74fa6766960f&worksheet=support%2Foutputs%2Fvaluation.md) · [Amazon Q3 2026 Form 10-Q, balance sheet and Notes 1–5](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm)

For the consensus calculation I used MarketScreener’s December fiscal FY2027 and FY2028 revenue of **$960.548 billion** and **$1,123.790 billion**, and net income of **$117.522 billion** and **$158.611 billion**. For P1 I added `27/92 × (Q4 2026 − Q4 2027)` to FY2027. The filed-date estimate pairs in the consensus source are $244.981 billion and $283.133 billion for sales, and $26.062 billion and $33.991 billion for net income. For P2 I applied the same splice to FY2028. The public quarterly series ends at Q3 2028, so I inferred Q4 2028 by subtracting its first three estimates from the annual estimate, giving **$321.558 billion revenue** and **$36.533 billion net income**. Annual and quarterly panels can contain different analysts, making that inferred quarter less reliable. I divided net income by the run’s share count for every series. The weighted model carries the 1% restructuring outcome at zero continuing revenue and net income for this calculation. [MarketScreener, annual and quarterly Projected Income Statements](https://www.marketscreener.com/quote/stock/AMAZON-COM-INC-12864605/finances/) · [Decimal consensus calculation](<C:/Users/Dylan/projects/company-reports/AMZN/AMZN-20261204T205442Z-b9ac/workings/03-refute-consensus.ps1>)

The net income gap is consensus less A. Scale uses A’s net margin. Share normalization has zero effect on the net income gap because the comparison starts with total net income. The public estimates do not itemize forward investment gains, interest income or the tax effects needed to isolate the remaining basis differences. S&P’s preview identifies the Anthropic effect qualitatively. I therefore leave both the separate basis and margin amounts unallocated. After scale, the combined residual is **+$16.619 billion in P1** and **+$39.771 billion in P2**. [S&P Global Market Intelligence, October 28 preview, EPS outlook](https://www.spglobal.com/market-intelligence/en/news-insights/research/2026/10/amazon-earnings-preview-q3-2026) · [MarketScreener, Projected Income Statements](https://www.marketscreener.com/quote/stock/AMAZON-COM-INC-12864605/finances/)

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | P1 new-asset depreciation used additions before the capex splice. [Independent reconstruction](<C:/Users/Dylan/projects/company-reports/AMZN/AMZN-20261204T205442Z-b9ac/workings/03-refute-recompute.ps1>) | Confirmed | −$0.01 |
| F2 | Calculation error | The package-cost driver used fiscal-year activity against anniversary-year sales, with seasonal shipment weights estimated from the holiday sales mix. [Amazon Q3 release, sales categories and guidance](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000038/amzn-20260930xex991.htm) | Partly confirmed | +$0.73 |
| F3 | Calculation error | The cash schedule borrowed against customer support and legal charges that produced no asset in the operating balance sheet. [Independent reconstruction](<C:/Users/Dylan/projects/company-reports/AMZN/AMZN-20261204T205442Z-b9ac/workings/03-refute-recompute.ps1>) | Confirmed | −$0.10 |
| F4 | Assumption | The equity bridge omitted publicly traded positions outside the marketable-securities table, with their realization and basis estimated. [Amazon Q3 Form 10-Q, Note 2 and Item 3](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm) | Partly confirmed | +$0.46 |
| F5 | Calculation error | The Anthropic cash fallback used principal from before the disclosed IPO conversion. [Anthropic final prospectus, Convertible Notes](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) | Confirmed | −$0.02 |
| F6 | Assumption | Management’s above-40% calendar AWS outlook leaves the pace of realized deployment and revenue conversion open. [Amazon Q3 earnings exhibit, CEO remarks](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000038/amzn-20260930xex991.htm) | Rejected | $0.00 |
| F7 | Assumption | Pending retail remedies, cloud designation and new AWS and Leo capacity provide evidence on existing paths without settling a different path or probability. [FTC docket](https://www.ftc.gov/legal-library/browse/cases-proceedings/amazon) · [European Commission](https://digital-markets-act.ec.europa.eu/commission-reaches-preliminary-position-amazons-and-microsofts-market-leading-cloud-services-should-2026-06-25_en) · [Amazon Leo launch agreement](https://www.aboutamazon.com/news/amazon-leo/amazon-leo-blue-origin-launch-deal) | Rejected | $0.00 |
| F8 | Assumption | The pre-fade hold materially lowers values, while the cost evidence and moat benchmarks support retaining different mature economics across the paths. [CMA profitability analysis, Appendix E](https://assets.publishing.service.gov.uk/media/688b801164845fffe808906d/Appendix_E_-_Profitability_analysis.pdf) · [Amazon Q3 Form 10-Q, Notes 4 and 9](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm) | Rejected | $0.00 |
| F9 | Outside discrepancy | Professional S&P research and aggregator MarketScreener show a higher forward earnings path, with opaque non-operating assumptions and fiscal-period differences limiting attribution. [S&P Global preview](https://www.spglobal.com/market-intelligence/en/news-insights/research/2026/10/amazon-earnings-preview-q3-2026) · [MarketScreener forecasts](https://www.marketscreener.com/quote/stock/AMAZON-COM-INC-12864605/finances/) | Rejected | $0.00 |
| F10 | Outside discrepancy | MarketScreener’s aggregator capex estimates exceed A’s additions, with future cash timing and financed additions unresolved in the primary disclosures. [MarketScreener forecasts](https://www.marketscreener.com/quote/stock/AMAZON-COM-INC-12864605/finances/) · [Amazon Q3 Form 10-Q, Note 4](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm) | Rejected | $0.00 |
| F11 | Outside discrepancy | Reported RBC and KeyBanc sell-side views imply faster AWS growth than A and rely on product and capacity developments already tested in B. [RBC summary](https://www.investing.com/news/analyst-ratings/amazon-stock-rating-reaffirmed-by-rbc-capital-on-aws-ai-compute-progress-93CH-5061514) · [KeyBanc summary](https://www.investing.com/news/analyst-ratings/amazon-stock-rating-reiterated-by-keybanc-on-aws-agentic-era-push-93CH-5061363) | Rejected | $0.00 |
| F12 | Outside discrepancy | Peralta’s lower-quality online DCF uses a different cash-flow basis, rate, return on new capital, share denominator and strategic asset bridge. [Peralta valuation and equity bridge](https://www.peralta.ai/equity-research/AMZN?edition=ccf8977d-6293-449c-a16d-74fa6766960f&worksheet=support%2Foutputs%2Fvaluation.md) | Rejected | $0.00 |

## Workings

The recomputed column tests the original model before correction. The corrected schedules above feed the final outcome table.

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| A | $245.51 | $245.51 |
| B | $417.93 | $417.93 |
| C | $165.02 | $165.02 |
| D | $163.30 | $163.30 |
| E | $175.79 | $175.79 |
| F | $0.00 | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 to December 4, 2027 | Rebased consensus | 949.351 | 115.195 | $10.525 |
| P1 | Probability-weighted model | 927.895 | 95.899 | $8.762 |
| P1 | Most likely outcome, A | 937.274 | 97.322 | $8.892 |
| P2 to December 4, 2028 | Rebased consensus | 1112.513 | 157.865 | $14.423 |
| P2 | Probability-weighted model | 1057.787 | 111.898 | $10.224 |
| P2 | Most likely outcome, A | 1071.318 | 113.721 | $10.390 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +17.873 | Not computable from public line items | +1.254 | Not separately computable |
| P2 | +44.144 | Not computable from public line items | +4.373 | Not separately computable |

## Sensitivities

The rate shifts retain each outcome’s premium of `R` over `r`. The zero-new-borrowing test refinances opening debt and removes new borrowing. The ratio hold uses P5 operating margin, capex, D&A and working capital ratios from P6 onward.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $295.49 | $211.19 | $203.81 | $203.40 |
| B | $514.90 | $350.85 | $347.50 | $328.16 |
| C | $194.57 | $145.19 | $139.97 | $148.63 |
| D | $193.79 | $141.91 | $130.10 | $131.07 |
| E | $208.52 | $153.24 | $141.72 | $149.68 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Mixed Cloud Expansion | 0.50 | $246.62 |
| B | Integrated AI Platform | 0.20 | $419.21 |
| C | Portable Cloud Workloads | 0.15 | $166.07 |
| D | Mandated Store Unbundling | 0.09 | $163.85 |
| E | Agent Routed Commerce | 0.05 | $176.63 |
| F | Liquidity Restructuring | 0.01 | $0.00 |

**Weighted fair value is $255.64 per share.** The printed probabilities sum to 1.00. The weighted product of the printed per-share values is $255.6405 before rounding. The reconstruction validated the JSON against those figures.

## Change log

The rows show sequential changes at printed precision. F1 also affects C below one cent.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.50 → 0.50 | $245.51 → $245.50 |
| F1 | B | 0.20 → 0.20 | $417.93 → $417.90 |
| F1 | D | 0.09 → 0.09 | $163.30 → $163.28 |
| F1 | E | 0.05 → 0.05 | $175.79 → $175.78 |
| F2 | A | 0.50 → 0.50 | $245.50 → $246.26 |
| F2 | B | 0.20 → 0.20 | $417.90 → $418.81 |
| F2 | C | 0.15 → 0.15 | $165.02 → $165.75 |
| F2 | D | 0.09 → 0.09 | $163.28 → $163.69 |
| F2 | E | 0.05 → 0.05 | $175.78 → $176.26 |
| F3 | A | 0.50 → 0.50 | $246.26 → $246.18 |
| F3 | B | 0.20 → 0.20 | $418.81 → $418.76 |
| F3 | C | 0.15 → 0.15 | $165.75 → $165.62 |
| F3 | D | 0.09 → 0.09 | $163.69 → $163.41 |
| F3 | E | 0.05 → 0.05 | $176.26 → $176.18 |
| F4 | A | 0.50 → 0.50 | $246.18 → $246.64 |
| F4 | B | 0.20 → 0.20 | $418.76 → $419.22 |
| F4 | C | 0.15 → 0.15 | $165.62 → $166.09 |
| F4 | D | 0.09 → 0.09 | $163.41 → $163.87 |
| F4 | E | 0.05 → 0.05 | $176.18 → $176.65 |
| F5 | A | 0.50 → 0.50 | $246.64 → $246.62 |
| F5 | B | 0.20 → 0.20 | $419.22 → $419.21 |
| F5 | C | 0.15 → 0.15 | $166.09 → $166.07 |
| F5 | D | 0.09 → 0.09 | $163.87 → $163.85 |
| F5 | E | 0.05 → 0.05 | $176.65 → $176.63 |

```json
[
  {"name": "Mixed Cloud Expansion", "probability": 0.50, "fair_value": 246.62},
  {"name": "Integrated AI Platform", "probability": 0.20, "fair_value": 419.21},
  {"name": "Portable Cloud Workloads", "probability": 0.15, "fair_value": 166.07},
  {"name": "Mandated Store Unbundling", "probability": 0.09, "fair_value": 163.85},
  {"name": "Agent Routed Commerce", "probability": 0.05, "fair_value": 176.63},
  {"name": "Liquidity Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```