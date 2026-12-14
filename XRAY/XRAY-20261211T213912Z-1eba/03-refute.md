# XRAY refute

The audit found two forecast formula errors, an unsupported $550 million repayment schedule, and a hedge classification error. The corrections lower Workflow Recovery from **$15.95 to $15.80 per share**. The three other outcomes still reach the common-equity floor. The evidence supports keeping the four outcome probabilities.

The valuation date is December 11, 2026. Sources were retrieved that day. Unless stated otherwise, amounts are USD millions, share counts are in millions, and calculated amounts are derived from the cited inputs. Forecasts and recovery rates are judgments.

## Findings

### Independent reconstruction

I rebuilt the forecasts from the written drivers and filed opening figures, then compared them with the original schedules. The uncorrected reconstruction reproduced all four values and all 30 annual balance sheets. It also reproduced revenue, EBIT, net income, capex, D&A, working-capital investment, borrowing, owner cash flow and present value for each annual row. The script tested decimal discounting on $100 due in two years at 10%, which gives $82.6446. It then independently discounted each revised cash flow and checked the terminal and per-share arithmetic. [Independent PowerShell reconstruction](<C:/Users/Dylan/projects/company-reports/XRAY/XRAY-20261211T213912Z-1eba/workings/03-refute-recompute.ps1>)

The discount rate is **9.55%**, from the December 10 Treasury 10-year par yield of **4.93%**, the latest published observation I could verify, plus Damodaran’s December 1 trailing-12-month adjusted-payout premium of **4.62%**. Opening debt is **$2,200**, comprising $215 current and $1,985 long term. The denominator is **199.153678 million shares**, derived from 198.153678 million common shares outstanding on October 23 plus the approximately 1.0 million dilutive awards from the positive nine-month earnings period. This remains a proxy for a valuation-date diluted count. Excess cash is **$22**, calculated from $195 reported cash less $51 held in Russia, a modeled $110 minimum operating balance and the $12 October hedge payment. [U.S. Treasury, December 2026 daily par curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_m=&page=2&type=daily_treasury_yield_curve) · [Federal Reserve H.15, DGS10, December 10 row](https://fred.stlouisfed.org/data/DGS10) · [Damodaran, Equity Risk Premiums, December 1 update](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [XRAY Q3 10-Q, cover, balance sheet, Notes 5, 12 and 15, and Russia disclosure](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm)

The period-1 bridge uses the last 20 days of 2026 and the first 345 days of 2027. Nine-month sales of $2,614 and full-year guidance of about $3,500 imply $886 in Q4, versus the $836 Q3 print and its $3,344 simple annualization. Corrected P1 sales are **$3,554 A, $3,411 B and $3,429 C**. The Q4 seasonal step-up and continued Wellspect growth explain the increase over annualized Q3. A also requires a placement recovery. The guidance of $1.20–$1.30 adjusted FY2026 EPS excludes a $0.17 tariff-refund benefit and covers a different period and earnings basis. P1 capex of $178, $157 and $161 respectively puts A within the latest $165–$185 FY2026 plan, with B and C modeling lower spend after the year turns. Model earnings retain SBC and exclude interest income on excess cash. The $39 Q3 inventory-estimate benefit is outside recurring earnings. [XRAY, Q3 2026 results, outlook and non-GAAP reconciliations](https://www.sec.gov/Archives/edgar/data/818479/000081847926000285/dentsply8kq32026ex991.htm) · [XRAY Q3 10-Q, cash flow statement and MD&A, Gross Profit and Liquidity](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm)

### Outcomes, moat and economics

**The four causes still hold.** A requires repeat purchasing by integrated practices and improved dealer sell-through. B requires erosion of that retention advantage as customers refresh, with Wellspect retained and lenders still accommodating the business. C requires an actual disposal that preserves financing. The company formally evaluated a sale and chose retention, and management subsequently said it had turned down offers and preferred to build the business. D requires refinancing or other remedies to fail. The same dental downturn conditions A, B and C. On a like-for-like dental basis, P3 revenue falls **17.10%, 16.75% and 16.77%**, respectively. The Wellspect disposal is a separate event in C. I found no material filing or release after the valuation date in the available record. The December 4 accounting-officer 8-K, which preceded valuation, supplied no financial update. [XRAY Q3 10-Q, segment MD&A and Note 12](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm) · [BEA dental services spending, annual series](https://fred.stlouisfed.org/data/DDENRC1A027NBEA) · [XRAY, Wellspect strategic review conclusion](https://investor.dentsplysirona.com/news-releases/news-release-details/dentsply-sirona-retains-wellspect-healthcare-portfolio-business) · [XRAY management, September 15 Baird conference, Wellspect Q&A](https://stockanalysis.com/stocks/xray/transcripts/745448-2026-global-healthcare-conference/) · [XRAY, December 4 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/818479/000114036126047041/ef20087105_8k.htm) · [XRAY filing index](https://investor.dentsplysirona.com/financial-information/filings-reports/?field_nir_sec_cik_target_id=&field_nir_sec_date_filed_value=&items_per_page_toggle=0&page=368)

**M1 remains a conditional CTS switching cost.** PDS and XRAY report more than 1,200 installed systems and five million cumulative chairside restorations. That establishes use of the integrated workflow. Changing scanners, mills, materials and training can still carry costs for an installed practice. DS Core accepts certain rival scans and offers STL export, and 3Shape offers a lab-connected workflow and competing chairside routes. These facts put the barrier at the practice level and make replacement cycles a credible way around it. Retention rates, realized renewal prices and the remaining life of the installed equipment are undisclosed. A retains M1 through P10, while B and C assume it fades by P5. No case supports a group-wide excess terminal return. The indicative FY2025 impairment-adjusted book ROIC is **4.8%**, derived from $228 EBIT after adding back $650 of impairments, a 25% tax assumption and $3,574.5 average book capital. All three going concerns use **`R = r = 9.55%`** under the valuation rule. [PDS Health and XRAY, July 1 usage release](https://investor.dentsplysirona.com/news-releases/news-release-details/pds-health-surpasses-five-million-cerec-chairside-restorations) · [XRAY DS Core, subscription tiers and supported formats](https://www.dentsplysirona.com/en-us/explore/digital-dentistry/brands/ds-core.html) · [3Shape Unite, open workflow](https://www.3shape.com/software/unite) · [XRAY FY2025 10-K, statements of operations and balance sheets](https://www.sec.gov/Archives/edgar/data/818479/000081847926000075/xray-20251231.htm)

**The margin and reinvestment checks leave A dependent on operating leverage.** Product cost rises from 48.6% to 49.2% of sales in A, while selling, G&A and corporate cost fall from 37.1% to 33.3% of sales. Legacy amortization falls from $140 to zero. The modeled gain therefore depends on higher throughput and fixed-cost absorption, alongside the expiry of legacy amortization. From P7 to P10, incremental EBIT per dollar of revenue is 13.1 cents in A, 3.4 cents in B and negative 1.4 cents in C. Price realization, persistent selling costs and the loss of Wellspect constrain the weaker paths. Forecast P10 growth is 3.52%, 3.01% and 2.85%. The P5/P10 sales gaps to research are **+3.9%/+0.3% A, +4.1%/+4.1% B and +5.0%/+5.8% C**. None crosses 25%. The P7 ratio test captures the effect of the late fade while preserving the required terminal reinvestment calculation. [XRAY FY2025 10-K, Note 6, segment expenses](https://www.sec.gov/Archives/edgar/data/818479/000081847926000075/xray-20251231.htm) · [XRAY Q3 10-Q, Notes 6 and 13](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm) · [Rebuilt schedules](<C:/Users/Dylan/projects/company-reports/XRAY/XRAY-20261211T213912Z-1eba/workings/03-refute-schedules.csv>)

**Funding remains conditional.** The $700 revolver backs commercial paper. With $215 drawn as commercial paper, $485 was available on that combined basis and $18 was available from uncommitted lines. The revolver expires in May 2028. The amended total and senior leverage ceilings step down to 3.50× and 2.50× from September 2027, and the agreement also has a 3.00× interest-coverage covenant. Corrected simple total debt/EBITDA is **7.47×, 13.50× and 52.65×** in P3 and **2.74×, 6.42× and 4.41×** in P10. These calculations use modeled book debt and EBITDA. Covenant EBITDA is defined in the agreements and contains adjustments. The P3 results show the importance of fresh waivers or comparable financing even in A. B needs a durable reset. C uses $900 of sale proceeds to repay senior principal and still needs relief. The signed note provisions do not establish a full Wellspect proceeds sweep. The $900 repayment is the assumed use of proceeds in C. Interest is charged on opening debt, including the $550 junior note at the filed 8.375% coupon until September 2030 and a modeled 8.9% reset. Owners fund the modeled shortfalls at the discount rate with a constant share count. Lender willingness, fees and covenant headroom after the current relief remain uncertain. [XRAY Q3 10-Q, Note 12 and Liquidity](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm) · [Revolver amendment, §§6.07–6.08 and Article VII](https://www.sec.gov/Archives/edgar/data/818479/000081847926000278/ex41-thirdamendmentto202.htm) · [Note purchase amendment, §10.4](https://www.sec.gov/Archives/edgar/data/818479/000081847926000278/ex42-fifthamendmenttonot.htm) · [XRAY junior notes prospectus, Interest Rate and First Reset Date](https://www.sec.gov/Archives/edgar/data/818479/000119312525137814/d917278d424b2.htm)

## Corrections

1. **F1 — Costing changing product mix.** The original CTS and OIS formulas used opening sales weights to build segment price indices and used those indices to deflate current sales. The same shortcut affected the normal-volume base for fixed costs. With different prices and changing mix, those formulas differ from adding each category’s price-adjusted volume. I use `sum(category sales / category price index)` for both relevant cost bases. The category sales, price paths and cost coefficients come from the original model. [Original formulas and driver inputs](<C:/Users/Dylan/projects/company-reports/XRAY/XRAY-20261211T213912Z-1eba/workings/02-model-dcf.ps1>) · [XRAY Q3 10-Q, Notes 2 and 6 and segment MD&A](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm)
2. **F2 — CAD/CAM run rates.** The initial 80% placement and 20% installed-use proxy was reset to 80/20 each year. I compound both streams independently from that opening mix, including the separate 24% and 5.5% P3 shocks, and then sum them. The filing does not disclose a measurable starting attachment share, so the 20% remains a forecast judgment. [Original CAD/CAM drivers](<C:/Users/Dylan/projects/company-reports/XRAY/XRAY-20261211T213912Z-1eba/workings/02-model-dcf.ps1>) · [XRAY Q3 10-Q, Note 2 and CTS MD&A](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm)
3. **F3 — B repayments.** The filed maturities and signed amendments do not substantiate the exact $550 of incremental owner-funded repayments through P9. Under the model’s financing rule I remove that override and use the organic debt share. B remains a case in which lenders agree to finance a weaker business. If they decline and other remedies fail, D applies. The change increases B’s explicit cash flows and its later interest expense. [XRAY Q3 10-Q, Note 12](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm) · [October credit amendment, maturity, pricing and financial covenants](https://www.sec.gov/Archives/edgar/data/818479/000081847926000278/ex41-thirdamendmentto202.htm)
4. **F4 — Hedging balances.** The October cash bridge remains $12. The September operating schedules now exclude the designated net-investment and interest-rate hedges in Note 9. I remove $44 of current assets and $9 of current liabilities, taking opening operating working capital from **$839 to $804**. I remove $12 of noncurrent assets and $76 of noncurrent liabilities, taking other net operating assets from **−$276 to −$212**. The combined $29 net liability exclusion raises opening operating capital to **$3,549**, giving **`L = 2,200 / 3,549 = 61.9893%`**. The model retains effective forecast interest expense and embeds no separate realization of the September rate swap marks. The filing does not give a post-settlement hedge-by-hedge balance. I also remove the designated hedge assets from D’s recoverable assets to avoid carrying them alongside the cash settlement. [XRAY Q3 10-Q, Note 9, balance-sheet location of derivative fair values, and Note 15, subsequent events](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm)

### Revised annual schedules

Working-capital and other reinvestment are signed investments. C P2 other reinvestment includes $900 sale proceeds and its borrowing includes the offsetting £-free USD $900 principal repayment. The model carries $161 in operating and ring-fenced cash in each row. The full-precision schedules balance, and displayed rows can differ by rounding. [Annual schedules with expense and balance-sheet detail](<C:/Users/Dylan/projects/company-reports/XRAY/XRAY-20261211T213912Z-1eba/workings/03-refute-schedules.csv>)

| ID | P | Sales CTS / EDS / OIS / Wellspect | Group sales | Product cost | EBIT | NI common | D&A / capex / WC / other | Net borrowing | Owner CF | NWC | Operating capital / debt / equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 1000.2 / 1436.1 / 735.0 / 382.7 | 3554.0 | 1727.7 | 175.7 | 43.4 | 289.3 / 177.7 / 2.1 / 8.0 | −62.9 | 82.0 | 806.1 | 3447.5 / 2137.1 / 1310.4 |
| A | 2 | 1062.8 / 1485.3 / 752.3 / 408.4 | 3708.8 | 1798.3 | 261.2 | 116.3 | 276.8 / 185.4 / 27.9 / 8.0 | −34.4 | 137.4 | 834.0 | 3392.1 / 2102.7 / 1289.3 |
| A | 3 | 836.6 / 1314.5 / 585.1 / 431.6 | 3167.8 | 1614.2 | 10.7 | −135.1 | 254.4 / 142.6 / −93.3 / 8.0 | −122.2 | −60.1 | 740.6 | 3194.9 / 1980.5 / 1214.4 |
| A | 4 | 1145.1 / 1565.6 / 765.2 / 456.1 | 3932.1 | 1932.3 | 299.3 | 139.7 | 261.2 / 188.7 / 135.2 / 8.0 | 43.8 | 112.8 | 875.8 | 3265.6 / 2024.3 / 1241.3 |
| A | 5 | 1297.4 / 1680.9 / 852.7 / 479.7 | 4310.7 | 2101.9 | 441.7 | 242.1 | 237.4 / 211.2 / 80.6 / 8.0 | 38.7 | 218.4 | 956.3 | 3327.9 / 2062.9 / 1265.0 |
| A | 6 | 1366.3 / 1753.1 / 893.3 / 504.0 | 4516.8 | 2195.9 | 519.9 | 299.2 | 213.7 / 221.3 / 43.1 / 8.0 | 36.4 | 276.9 | 999.4 | 3386.6 / 2099.4 / 1287.3 |
| A | 7 | 1430.3 / 1823.9 / 928.5 / 529.1 | 4711.9 | 2292.3 | 588.3 | 344.1 | 183.8 / 226.2 / 41.3 / 8.0 | 56.9 | 309.2 | 1040.7 | 3478.4 / 2156.2 / 1322.2 |
| A | 8 | 1490.8 / 1893.2 / 962.8 / 555.9 | 4902.7 | 2393.2 | 615.9 | 362.6 | 191.2 / 225.5 / 40.3 / 8.0 | 51.2 | 331.2 | 1081.0 | 3561.0 / 2207.4 / 1353.5 |
| A | 9 | 1546.9 / 1960.6 / 994.8 / 584.7 | 5086.9 | 2493.6 | 638.7 | 377.7 | 193.3 / 247.6 / 39.1 / 8.0 | 62.9 | 339.1 | 1120.1 | 3662.4 / 2270.3 / 1392.1 |
| A | 10 | 1600.7 / 2025.8 / 1026.3 / 613.1 | 5266.0 | 2590.3 | 661.0 | 392.0 | 200.1 / 293.6 / 38.4 / 8.0 | 86.7 | 338.8 | 1158.5 | 3802.4 / 2357.1 / 1445.3 |
| B | 1 | 918.2 / 1415.7 / 694.3 / 382.7 | 3410.8 | 1679.7 | 114.5 | −17.8 | 279.8 / 156.9 / −15.1 / 8.0 | −80.6 | 31.6 | 788.9 | 3419.0 / 2119.4 / 1299.6 |
| B | 2 | 886.5 / 1418.2 / 654.3 / 408.4 | 3367.4 | 1681.5 | 117.3 | −28.5 | 259.1 / 148.2 / −6.5 / 8.0 | −67.8 | 13.1 | 782.4 | 3309.6 / 2051.6 / 1258.0 |
| B | 3 | 699.4 / 1255.1 / 508.9 / 431.6 | 2895.0 | 1522.8 | −96.1 | −250.7 | 239.5 / 121.6 / −75.9 / 8.0 | −115.2 | −180.1 | 706.5 | 3123.8 / 1936.4 / 1187.4 |
| B | 4 | 800.2 / 1398.7 / 570.7 / 456.1 | 3225.6 | 1664.7 | 34.1 | −123.2 | 229.0 / 138.7 / 46.7 / 8.0 | −22.1 | −109.7 | 753.3 | 3088.2 / 1914.3 / 1173.8 |
| B | 5 | 843.7 / 1466.5 / 593.5 / 479.7 | 3383.4 | 1742.5 | 103.6 | −54.6 | 197.0 / 148.9 / 38.4 / 8.0 | −1.0 | −54.0 | 791.7 | 3086.6 / 1913.3 / 1173.2 |
| B | 6 | 841.6 / 1498.5 / 587.6 / 504.0 | 3431.8 | 1769.9 | 132.0 | −26.1 | 166.8 / 147.6 / 12.4 / 8.0 | 0.7 | −26.5 | 804.1 | 3087.7 / 1914.0 / 1173.7 |
| B | 7 | 845.9 / 1536.9 / 587.4 / 529.1 | 3499.3 | 1809.9 | 163.0 | 6.2 | 133.0 / 150.5 / 16.6 / 8.0 | 26.1 | −9.8 | 820.7 | 3129.8 / 1940.1 / 1189.6 |
| B | 8 | 857.5 / 1580.3 / 592.4 / 555.9 | 3586.2 | 1862.1 | 163.0 | 4.6 | 136.3 / 147.0 / 21.1 / 8.0 | 24.7 | −10.5 | 841.8 | 3169.6 / 1964.8 / 1204.8 |
| B | 9 | 874.3 / 1627.3 / 601.6 / 584.7 | 3687.8 | 1922.1 | 165.9 | 6.1 | 136.4 / 142.3 / 24.4 / 8.0 | 23.7 | −8.4 | 866.2 | 3207.9 / 1988.6 / 1219.3 |
| B | 10 | 895.2 / 1676.5 / 614.2 / 613.1 | 3799.0 | 1984.4 | 173.1 | 11.9 | 140.6 / 144.8 / 26.5 / 8.0 | 24.0 | −2.8 | 892.8 | 3246.6 / 2012.6 / 1234.1 |
| C | 1 | 924.0 / 1421.2 / 701.5 / 382.7 | 3429.4 | 1687.9 | 120.9 | −11.4 | 284.0 / 161.2 / −21.1 / 8.0 | −84.3 | 40.3 | 782.9 | 3413.1 / 2115.7 / 1297.3 |
| C | 2 | 898.0 / 1429.5 / 667.9 / 375.7 | 3371.0 | 1683.3 | 121.0 | −18.4 | 262.6 / 151.7 / 23.5 / −892.0 | −949.2 | 11.8 | 766.4 | 2883.7 / 1166.5 / 1717.2 |
| C | 3 | 708.3 / 1265.1 / 519.4 / 0.0 | 2492.9 | 1345.7 | −205.8 | −301.5 | 224.7 / 107.2 / −169.1 / 8.0 | −172.7 | −195.6 | 597.4 | 2605.1 / 993.9 / 1611.3 |
| C | 4 | 821.8 / 1424.1 / 595.4 / 0.0 | 2841.3 | 1495.5 | −40.0 | −130.3 | 216.5 / 127.9 / 45.7 / 8.0 | −21.7 | −117.0 | 643.0 | 2570.2 / 972.2 / 1598.0 |
| C | 5 | 871.2 / 1499.1 / 623.5 / 0.0 | 2993.7 | 1571.2 | 50.8 | −40.9 | 184.7 / 137.7 / 33.2 / 8.0 | −3.6 | −38.7 | 676.3 | 2564.4 / 968.6 / 1595.8 |
| C | 6 | 872.9 / 1534.8 / 621.1 / 0.0 | 3028.8 | 1593.0 | 104.2 | 12.6 | 139.2 / 139.3 / 7.1 / 8.0 | 9.5 | 6.9 | 683.3 | 2579.6 / 978.0 / 1601.6 |
| C | 7 | 882.4 / 1577.3 / 624.9 / 0.0 | 3084.6 | 1628.3 | 117.1 | 25.0 | 120.3 / 138.8 / 12.0 / 8.0 | 23.9 | 10.4 | 695.3 | 2618.1 / 1001.9 / 1616.2 |
| C | 8 | 897.4 / 1625.1 / 634.2 / 0.0 | 3156.6 | 1674.3 | 113.2 | 19.9 | 123.1 / 135.7 / 15.6 / 8.0 | 22.5 | 6.1 | 711.0 | 2654.4 / 1024.4 / 1630.0 |
| C | 9 | 917.6 / 1675.1 / 647.3 / 0.0 | 3240.1 | 1726.8 | 111.1 | 16.5 | 123.1 / 129.3 / 18.3 / 8.0 | 20.2 | 4.1 | 729.3 | 2686.9 / 1044.5 / 1642.4 |
| C | 10 | 941.5 / 1727.4 / 663.4 / 0.0 | 3332.3 | 1780.9 | 113.5 | 17.9 | 126.6 / 122.6 / 20.5 / 8.0 | 15.2 | 8.6 | 749.8 | 2711.4 / 1059.7 / 1651.7 |

### Revised terminal and recovery schedules

Each going concern reinvests **26.18% of terminal NOPAT**, independently checked as `2.5% / 9.55%`. The terminal owner cash flow uses interest on P10 closing debt. The raw prices include $22 of excess cash. In the pre-fade test, the P7 EBIT margin, capex, D&A and NWC ratios are held through P10. Terminal capex then follows from the required terminal net investment. [Terminal calculations](<C:/Users/Dylan/projects/company-reports/XRAY/XRAY-20261211T213912Z-1eba/workings/03-refute-values.csv>)

| ID | P7 → P10 EBIT margin | P7 → P10 capex / sales | P7 → P10 D&A / sales | P7 → P10 NWC / sales |
|---|---:|---:|---:|---:|
| A | 12.5% → 12.6% | 4.8% → 5.6% | 3.9% → 3.8% | 22.1% → 22.0% |
| B | 4.7% → 4.6% | 4.3% → 3.8% | 3.8% → 3.7% | 23.5% → 23.5% |
| C | 3.8% → 3.4% | 4.5% → 3.7% | 3.9% → 3.8% | 22.5% → 22.5% |

| ID | Terminal NOPAT | Terminal NI | Net investment | Borrowing | Owner CF | Terminal value | Explicit PV | Terminal PV | Raw per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 508.2 | 401.0 | 133.0 | 82.5 | 350.4 | 4970.4 | 1128.8 | 1996.5 | $15.80 |
| B | 133.1 | 14.1 | 34.8 | 21.6 | 0.9 | 12.4 | −238.0 | 5.0 | −$1.06 |
| C | 87.3 | 19.4 | 22.8 | 14.2 | 10.7 | 151.8 | −190.3 | 61.0 | −$0.54 |

**D’s revised P3 recovery** uses $132 accessible cash, $453.75 receivables at 75% of book, $268.66 inventory at 38%, $56.32 other current assets at 16% after the matched insurance and designated hedge exclusions, $380.25 PP&E at 45%, $27.80 other noncurrent assets at 10% after the hedge exclusion, and $700 for saleable intellectual property. The estimated $2,018.78 realization falls $581.22 short of the $2,200 debt plus $300 of priority and other claims and $100 of costs. Discounting that deficit three periods gives a raw **−$2.22 per share**. Common recovery is **$0.00**. Asset haircuts, costs and timing are judgments. [XRAY Q3 10-Q, balance sheet and Notes 9, 12, 14 and 15](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm)

## Outside views and consensus

I ranked filed statements and signed agreements first for company facts, followed by original issuer or counterparty remarks, accessible sell-side analysis, financial-data aggregators, and public commentary or automated valuations. The public sell-side material exposed ratings and targets through distributors. The full broker models and their rates, financing paths and share counts were unavailable.

- **Management’s December 1 Piper Sandler discussion** described roughly $100–$110 of first-year gross savings, another $100–$200 of possible savings over several years, and potential refinancing in 2027. Management tied the new savings to sales and innovation spending and discussed a longer-term leverage goal below 2×. The gross opportunity can affect A, B and C. The evidence gives neither an incremental net margin figure nor signed financing terms. I retain the modeled margins and use the prospective refinancing as a milestone for the existing funding paths. [XRAY December 1 webcast](https://event.webcasts.com/starthere.jsp?ei=1782022&tp_key=6b181bad8b) · [Management transcript, discussion of cost savings, reinvestment and capital allocation](https://stockanalysis.com/stocks/xray/transcripts/808360-piper-sandler-38th-annual-healthcare-conference/) · [XRAY Q3 10-Q, MD&A, 2026 restructuring plan](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm)
- **Stock Analysis’s S&P Global statistics** give $2.31 billion debt and $167 trailing operating income. The issuer filed $2.20 billion debt and presents operating leases separately, including $87 noncurrent. Rolling filed GAAP operating income gives **−$55** from `−422 + 84 − (−283)`. The vendor’s full reconciliation is unavailable. Its 198.15 million shares are issued common shares, and the model adds the approximately 1.0 million award proxy. The $272 operating cash flow and $169 capex produce the vendor’s $103 cash-flow figure. Owner cash flow also reflects SBC and the model’s reinvestment and borrowing treatment. [Stock Analysis, Share Statistics, Income Statement, Balance Sheet and Cash Flow](https://stockanalysis.com/stocks/xray/statistics/) · [XRAY Q3 10-Q, financial statements, Notes 5 and 12](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm) · [XRAY FY2025 10-K, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/818479/000081847926000075/xray-20251231.htm)
- **Credit Investor’s public credit model** assumes $2,264 of Q3 debt and forecasts roughly $182 FY2027 free cash flow under its adjusted EBITDA, cash-tax and working-capital assumptions. The issuer’s $2,200 debt controls the starting bridge. Its illustrative Chapter 11 table uses a $2,940 base emergence value, $250 of new priority financing and $55 of administrative and priority claims. It also assumes a first-out tranche and gives inconsistent unsecured and junior recovery figures between the table and discussion. A going-concern sale in distress is a relevant recovery possibility within D. A credible bidder or actual restructuring terms would determine the residual, and the primary evidence supports neither this waterfall nor an uplift to D’s middle-case recovery. [Credit Investor, Key Financials and Recovery Waterfall](https://creditinvestorresearch.com/companies/xray/) · [XRAY Q3 10-Q, balance sheet and Note 12](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm)
- **TipRanks’ November sell-side snapshot** reports a **$10.75** average 12-month target, including **$13** from UBS and **$8** from BMO. Those are forward quoted prices on an undisclosed valuation basis. **Simply Wall St’s older public XRAY snapshot** displays a **$22.82** DCF. Its published method uses a ten-year consensus and extrapolated levered cash-flow path, a bond-rate-based terminal growth convention and issued shares. Its accessible XRAY snapshot does not expose the dated cash flows, security-specific discount rate or denominator needed for a numerical bridge. Neither discrepancy establishes a forecast or probability correction. [TipRanks, 12 Month Forecast and individual analyst rows](https://www.tipranks.com/stocks/xray/forecast) · [Simply Wall St, XRAY Valuation](https://simplywall.st/stocks/us/healthcare/nasdaq-xray/dentsply-sirona/valuation) · [Simply Wall St, two-stage DCF methodology](https://support.simplywall.st/hc/en-us/articles/4751563581071-Understanding-the-Valuation-section-in-the-company-report)

**Consensus rebasing.** MarketScreener’s FY2026/27/28 sales are $3,503/$3,506/$3,583 and its net income is $47.07/$65.60/$66.24. The December 10 S&P Global snapshot distributed by Simply Wall St reports the same annual earnings to its displayed precision. I use MarketScreener’s annual estimates as anchors and replace equal `20/92` portions of the relevant fourth quarters. Its FY2026 and FY2027 Q4 sales are $892.2 and $903.5 and its Q4 earnings are $25.35 and $32.40. I derive FY2028 Q4 sales of $966.00 by subtracting Q1–Q3 consensus from the annual figure. FY2028 quarterly earnings were unavailable. I proxy that fourth quarter at **$32.72**, using Q4’s FY2027 share of full-year earnings. Rebased EPS is rebased net income divided by 199.153678 million shares. The adjusted EPS series uses a different numerator and is unsuitable for that division. [MarketScreener, Projected Income Statement, annual and quarterly tables](https://www.marketscreener.com/quote/stock/DENTSPLY-SIRONA-INC-40311122/finances/) · [Simply Wall St, Future Growth, S&P Global data dated December 10](https://simplywall.st/stocks/us/healthcare/nasdaq-xray/dentsply-sirona/future) · [Stock Analysis, forecast methodology and adjusted EPS note](https://stockanalysis.com/stocks/xray/forecast/)

A and B tie for most likely. The model values D on its P3 recovery and specifies no P1 or P2 earnings. The full-weight diagnostic uses B as a pre-default proxy for those two periods, and the going-concern series shows the three operating cases conditional on their combined 0.95 probability. For the earnings gaps, scale is the consensus revenue difference times the corresponding modeled net margin. Changing the share count contributes **$0** to the net income gap. The filing shows why the rest cannot be split reliably. For example, Q3 adjusted earnings excluded **$35 after tax** of purchased intangible amortization, and Q3 net interest included **$2** of interest income. The public forecast provides no equivalent period-specific adjustment or interest-income bridge. Basis and margin therefore remain unresolved separately. [XRAY Q3 release, GAAP to non-GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/818479/000081847926000285/dentsply8kq32026ex991.htm) · [XRAY Q3 10-Q, Note 12, interest income](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm) · [Consensus bridge and outcome verification](<C:/Users/Dylan/projects/company-reports/XRAY/XRAY-20261211T213912Z-1eba/workings/03-refute-consensus-check.ps1>)

## Findings table

Weighted effects are incremental and shown at sufficient precision to identify small corrections. Rejected findings carry no effect.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | Opening-weight price indices mismeasure current production units as CTS and OIS mix changes. [Original model formulas](<C:/Users/Dylan/projects/company-reports/XRAY/XRAY-20261211T213912Z-1eba/workings/02-model-dcf.ps1>) | Confirmed | −$0.014391 |
| F2 | Calculation error | The model resets the starting CAD/CAM usage weight each year despite forecasting separate usage and installation growth. [Original CAD/CAM formulas](<C:/Users/Dylan/projects/company-reports/XRAY/XRAY-20261211T213912Z-1eba/workings/02-model-dcf.ps1>) | Confirmed | −$0.000201 |
| F3 | Assumption | The signed amendments provide no basis for B’s precise $550 incremental repayment override. [XRAY credit amendment](https://www.sec.gov/Archives/edgar/data/818479/000081847926000278/ex41-thirdamendmentto202.htm) | Confirmed | +$0.000000 |
| F4 | Assumption | Designated net-investment and interest-rate hedge balances were embedded in opening operating assets and liabilities. [XRAY Q3 10-Q, Notes 9 and 15](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm) | Confirmed | −$0.043367 |
| F5 | Assumption | The objection that portable scans eliminate M1 overlooks replacement and retraining costs for an installed workflow. [XRAY DS Core](https://www.dentsplysirona.com/en-us/explore/digital-dentistry/brands/ds-core.html) · [PDS usage disclosure](https://investor.dentsplysirona.com/news-releases/news-release-details/pds-health-surpasses-five-million-cerec-chairside-restorations) | Rejected | — |
| F6 | Assumption | Merging the outcomes would combine distinct events involving workflow retention, an asset sale and failed funding. [Wellspect review](https://investor.dentsplysirona.com/news-releases/news-release-details/dentsply-sirona-retains-wellspect-healthcare-portfolio-business) · [XRAY credit amendment](https://www.sec.gov/Archives/edgar/data/818479/000081847926000278/ex41-thirdamendmentto202.htm) | Rejected | — |
| F7 | Outside discrepancy | XRAY management’s original Piper Sandler remarks establish a gross savings and refinancing prospect, with net savings and borrowing terms unquantified. [December 1 webcast and Q&A](https://event.webcasts.com/starthere.jsp?ei=1782022&tp_key=6b181bad8b) | Rejected | — |
| F8 | Outside discrepancy | Financial-data aggregator Stock Analysis publishes debt and trailing operating income on a basis that differs from the filed opening balances and rolling GAAP result. [Stock Analysis, Statistics](https://stockanalysis.com/stocks/xray/statistics/) · [XRAY Q3 10-Q](https://www.sec.gov/Archives/edgar/data/818479/000081847926000287/xray-20260930.htm) | Rejected | — |
| F9 | Outside discrepancy | Credit Investor’s independent public credit model uses different debt, cash-flow and hypothetical Chapter 11 claim assumptions. [Credit Investor, Key Financials and Recovery Waterfall](https://creditinvestorresearch.com/companies/xray/) | Rejected | — |
| F10 | Outside discrepancy | Financial-data aggregator MarketScreener shows material rebased NI gaps with insufficient detail to attribute the basis and margin components. [MarketScreener, Projected Income Statement](https://www.marketscreener.com/quote/stock/DENTSPLY-SIRONA-INC-40311122/finances/) | Rejected | — |
| F11 | Outside discrepancy | Sell-side aggregator TipRanks reports $10.75 on a 12-month target basis with no comparable owner cash-flow inputs. [TipRanks, 12 Month Forecast](https://www.tipranks.com/stocks/xray/forecast) | Rejected | — |
| F12 | Outside discrepancy | Automated valuation provider Simply Wall St reports $22.82 on an older extrapolated cash-flow basis without enough XRAY inputs for a dated bridge. [Simply Wall St, XRAY Valuation](https://simplywall.st/stocks/us/healthcare/nasdaq-xray/dentsply-sirona/valuation) | Rejected | — |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A Workflow Recovery | $15.95 | $15.95 before corrections → **$15.80** |
| B Competitive Erosion | $0.00 | $0.00 before corrections → **$0.00** |
| C Wellspect Divestiture | $0.00 | $0.00 before corrections → **$0.00** |
| D Financial Restructuring | $0.00 | $0.00 before corrections → **$0.00** |

### Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Rebased consensus | 3503.54 | 64.07 | $0.32 |
| 1 | Weighted model, B proxy before D default | 3470.90 | 7.66 | $0.04 |
| 1 | Weighted model conditional on going concern | 3474.06 | 9.00 | $0.05 |
| 1 | A Workflow Recovery | 3554.03 | 43.43 | $0.22 |
| 1 | B Competitive Erosion | 3410.83 | −17.79 | −$0.09 |
| 2 | Rebased consensus | 3569.41 | 66.17 | $0.33 |
| 2 | Weighted model, B proxy before D default | 3504.50 | 30.95 | $0.16 |
| 2 | Weighted model conditional on going concern | 3511.72 | 34.08 | $0.17 |
| 2 | A Workflow Recovery | 3708.82 | 116.34 | $0.58 |
| 2 | B Competitive Erosion | 3367.38 | −28.51 | −$0.14 |

### Gaps

Positive means consensus exceeds the outcome. Rounding can affect displayed sums by $0.01 million.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1 vs A | +20.64 | Not computable | −0.62 | Not computable. Basis plus margin +21.25 |
| 1 vs B | +81.86 | Not computable | −0.48 | Not computable. Basis plus margin +82.34 |
| 2 vs A | −50.17 | Not computable | −4.37 | Not computable. Basis plus margin −45.80 |
| 2 vs B | +94.68 | Not computable | −1.71 | Not computable. Basis plus margin +96.39 |

### Sensitivities

USD per share after flooring. The rate tests also update `R`. The financing test removes organic borrowing and retains C’s transaction repayment. D’s financing and fade tests use its recovery waterfall.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $18.71 | $13.58 | $13.45 | $15.77 |
| B | $0.00 | $0.00 | $0.00 | $0.00 |
| C | $0.00 | $0.00 | $0.00 | $0.00 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Workflow Recovery | 0.40 | $15.80 |
| B | Competitive Erosion | 0.40 | $0.00 |
| C | Wellspect Divestiture | 0.15 | $0.00 |
| D | Financial Restructuring | 0.05 | $0.00 |

**Weighted fair value — $6.32 per XRAY share.** The probabilities sum to 1.00. The cent-printed values recompute to $6.3200, the full-precision result rounds to $6.32, and the JSON parses and matches the table.

### Change log

Raw values show the changes beneath the common-equity floor. F2’s effect on A is below one cent per share.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.40 → 0.40 | $15.95 → $15.91 |
| F1 | B | 0.40 → 0.40 | $0.00 → $0.00, raw −$1.31 → −$1.32 |
| F1 | C | 0.15 → 0.15 | $0.00 → $0.00, raw −$0.44 → −$0.44 |
| F2 | A | 0.40 → 0.40 | $15.91 → $15.91 |
| F2 | B | 0.40 → 0.40 | $0.00 → $0.00, raw −$1.32 → −$1.31 |
| F2 | C | 0.15 → 0.15 | $0.00 → $0.00, raw −$0.44 → −$0.43 |
| F3 | B | 0.40 → 0.40 | $0.00 → $0.00, raw −$1.31 → −$0.94 |
| F4 | A | 0.40 → 0.40 | $15.91 → $15.80 |
| F4 | B | 0.40 → 0.40 | $0.00 → $0.00, raw −$0.94 → −$1.06 |
| F4 | C | 0.15 → 0.15 | $0.00 → $0.00, raw −$0.43 → −$0.54 |
| F4 | D | 0.05 → 0.05 | $0.00 → $0.00, raw −$2.19 → −$2.22 |

```json
[
  {"name": "Workflow Recovery", "probability": 0.40, "fair_value": 15.80},
  {"name": "Competitive Erosion", "probability": 0.40, "fair_value": 0.00},
  {"name": "Wellspect Divestiture", "probability": 0.15, "fair_value": 0.00},
  {"name": "Financial Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```