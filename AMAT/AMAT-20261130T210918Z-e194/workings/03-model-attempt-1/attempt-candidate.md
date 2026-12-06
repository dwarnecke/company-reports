**Constants — November 30, 2026 | \(r=0.0493+0.0441=0.0934\) exactly | 798 million diluted AMAT common shares | $12,879.26 million valuation-date excess assets | \(L=6,532/20,463.29\), or 31.92% displayed | USD millions except per share, percentages and share counts.** [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30, 2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, November 1, 2026, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Applied Materials, FY2026 results, Balance Sheets and Q4 diluted weighted-average shares](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-announces-fourth-quarter-and-fiscal-year-2026)

## Outcome schedules and values

All sources were retrieved November 30, 2026. Periods 1–10 end November 30 of 2027–2036, respectively, with cash at period end. The 798 million shares are research’s provisional diluted denominator. Actual valuation-date shares and the November balance sheet remain unverified. The schedules use full decimal precision in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261130T210918Z-e194/workings/03-model-dcf.ps1). Displayed operating schedules are rounded to millions. The script checks the opening and annual balance sheets, period-10 growth convergence, terminal reinvestment and probability sum.

`Other inv.` includes net cash acquisitions, the change in minimum operating cash and collection of the investment tax credit receivable. `ΔWC` is the increase in receivables plus inventory less payables, operating accruals and customer contract liabilities. `Net inv.` equals capex less D&A plus `ΔWC` and `Other inv.` Owner cash flow equals common net income less net investment plus net borrowing. Operating equity rolls forward by net income less owner cash flow distributed. Negative owner cash flow would represent an owner contribution at the same discount rate, with shares held constant. Excess assets and their income sit outside the operating schedules.

### A — Incumbent Continuity

**$267.77 per share, unfloored and floored.** Systems follows fab investment with broadly stable competitive placement. Mix and overhead absorption peak in period 3. Subsequent competitive price and mix normalization lowers the margin while AGS continues growing with the installed base.

| P | Systems | AGS | Other | Sales | Gross profit | R&D | Selling | G&A | EBIT | EBIT % | Interest | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|36352|8024|1485|45861|23378|4935|1095|981|16367|35.69|294|2170|13903|
|2|41294|9044|1544|51883|26797|5523|1202|1058|19014|36.65|354|2653|16007|
|3|45283|10025|1591|56899|29668|6031|1280|1110|21247|37.34|402|3085|17760|
|4|48634|10956|1630|61220|31752|6516|1399|1203|22635|36.97|465|3335|18834|
|5|50943|11836|1663|64443|33210|6886|1496|1275|23553|36.55|534|3519|19501|
|6|52999|12629|1696|67324|34478|7223|1587|1342|24327|36.13|601|3684|20041|
|7|54815|13358|1730|69903|35575|7530|1673|1403|24970|35.72|671|3832|20467|
|8|56471|14006|1765|72241|36542|7812|1754|1460|25515|35.32|741|3967|20806|
|9|57948|14571|1800|74319|37369|8069|1831|1513|25955|34.92|813|4087|21055|
|10|59346|15041|1836|76224|38107|8308|1906|1563|26331|34.54|885|4199|21247|

| P | D&A | Capex | ΔWC | Other inv. | Net inv. | Net borrowing | Owner cash flow | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|1|723|3458|820|611|4166|1330|11067|10122|
|2|873|4114|699|−582|3358|1072|13721|11477|
|3|996|4666|546|189|4405|1406|14761|11292|
|4|1076|5009|447|372|4753|1517|15599|10914|
|5|1137|5262|267|334|4726|1509|16283|10420|
|6|1193|5485|201|327|4822|1539|16758|9808|
|7|1243|5683|144|322|4905|1566|17127|9167|
|8|1290|5861|97|319|4986|1592|17412|8523|
|9|1332|6016|49|313|5047|1611|17619|7888|
|10|1372|6157|15|312|5112|1632|17767|7275|

| P | Min. cash | AR / inventory | Plant and intangibles | Other op. assets | Payables and accruals / contracts | Other op. liabilities | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|1997|10594 / 8026|13220|5350|8026 / 3531|2481|25149|7862|17287|
|2|2259|11814 / 8994|16617|4350|9079 / 3966|2481|28507|8934|19573|
|3|2478|12802 / 9787|20458|4150|9957 / 4324|2481|32912|10340|22572|
|4|2666|13661 / 10442|24575|4150|10714 / 4635|2481|37664|11857|25808|
|5|2806|14260 / 10900|28893|4150|11277 / 4861|2481|42390|13365|29025|
|6|2932|14773 / 11291|33388|4150|11782 / 5059|2481|47212|14904|32307|
|7|3044|15209 / 11624|38037|4150|12233 / 5233|2481|52117|16470|35647|
|8|3146|15583 / 11909|42825|4150|12642 / 5387|2481|57103|18062|39041|
|9|3236|15894 / 12146|47732|4150|13006 / 5521|2481|62150|19673|42477|
|10|3319|16159 / 12348|52745|4150|13339 / 5641|2481|67262|21304|45957|

### B — Integrated Wins

**$444.70 per share, unfloored and floored.** Repeated integrated-tool wins lift equipment content and service attachment. Early expansion absorbs more cash than in A. Stronger equipment mix and service economics persist after growth and overhead leverage moderate. This is the only outcome with a Systems-wide return premium beyond period 10.

| P | Systems | AGS | Other | Sales | Gross profit | R&D | Selling | G&A | EBIT | EBIT % | Interest | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|37866|8290|1485|47641|24524|5126|1138|1019|17241|36.19|294|2237|14710|
|2|45506|9665|1559|56730|30255|6008|1299|1126|21822|38.47|371|2985|18467|
|3|53478|11276|1622|66376|36336|6969|1460|1228|26678|40.19|440|3805|22433|
|4|60608|12988|1678|75275|41168|7990|1661|1403|30114|40.01|533|4353|25228|
|5|67296|14754|1729|83778|45747|8988|1855|1574|33330|39.78|633|4881|27816|
|6|72979|16402|1781|91161|49677|9884|2025|1726|36042|39.54|735|5347|29961|
|7|77937|17890|1825|97652|53108|10700|2176|1862|38370|39.29|835|5764|31771|
|8|82038|19181|1871|103089|55951|11413|2305|1981|40252|39.05|932|6123|33197|
|9|85433|20249|1917|107599|58287|12036|2413|2083|41755|38.81|1026|6430|34300|
|10|88448|21107|1965|111520|60313|12602|2509|2175|43027|38.58|1114|6706|35207|

| P | D&A | Capex | ΔWC | Other inv. | Net inv. | Net borrowing | Owner cash flow | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|1|771|3959|1380|795|5362|1712|11060|10115|
|2|1014|4978|1142|−292|4814|1537|15189|12705|
|3|1261|5974|1192|585|6489|2071|18015|13782|
|4|1441|6491|1077|802|6928|2211|20511|14351|
|5|1616|6908|959|831|7082|2261|22994|14714|
|6|1771|7172|744|823|6968|2224|25217|14758|
|7|1911|7314|572|820|6795|2169|27145|14529|
|8|2032|7332|387|804|6491|2072|28778|14087|
|9|2137|7247|230|788|6129|1956|30128|13488|
|10|2230|7090|125|784|5769|1841|31280|12808|

| P | Min. cash | AR / inventory | Plant and intangibles | Other op. assets | Payables and accruals / contracts | Other op. liabilities | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|2075|11196 / 8480|13779|5350|8337 / 3716|2481|26345|8244|18101|
|2|2470|13207 / 10035|18055|4350|9990 / 4487|2481|31159|9780|21379|
|3|2890|15333 / 11682|23133|4150|11749 / 5310|2481|37648|11852|25797|
|4|3278|17195 / 13141|28596|4150|13302 / 6000|2481|44576|14063|30513|
|5|3648|18922 / 14506|34349|4150|14781 / 6654|2481|51658|16324|35335|
|6|3970|20355 / 15654|40251|4150|16057 / 7215|2481|58626|18548|40078|
|7|4252|21553 / 16629|46191|4150|17173 / 7701|2481|65421|20717|44704|
|8|4489|22488 / 17407|52058|4150|18099 / 8100|2481|71913|22789|49124|
|9|4686|23195 / 18015|57760|4150|18861 / 8423|2481|78041|24745|53296|
|10|4856|23754 / 18512|63234|4150|19516 / 8699|2481|83810|26587|57224|

### C — Franchise Erosion

**$156.76 per share, unfloored and floored.** Near-term planned fab ramps still support shipments. Alternative qualifications subsequently reduce placements and pricing. R&D remains necessary, service on legacy tools cushions the transition, and the eventual recovery starts from a smaller competitive footprint.

| P | Systems | AGS | Other | Sales | Gross profit | R&D | Selling | G&A | EBIT | EBIT % | Interest | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|34100|7831|1485|43416|21835|4819|1055|928|15033|34.62|317|2090|12626|
|2|35367|8540|1500|45407|22136|5240|1175|1039|14683|32.34|378|2110|12195|
|3|35188|9103|1507|45798|21742|5450|1237|1099|13956|30.47|413|2059|11485|
|4|34071|9479|1507|45057|21145|5368|1220|1078|13479|29.92|451|2014|11015|
|5|33460|9708|1507|44675|20767|5329|1213|1066|13159|29.46|476|1993|10690|
|6|33594|9864|1522|44980|20749|5372|1224|1070|13083|29.09|502|2009|10572|
|7|34133|10012|1545|45690|20934|5463|1247|1084|13140|28.76|530|2047|10564|
|8|34818|10183|1573|46574|21196|5576|1274|1101|13245|28.44|558|2091|10595|
|9|35483|10377|1601|47462|21450|5689|1302|1119|13340|28.11|587|2135|10618|
|10|36124|10586|1630|48340|21691|5801|1329|1136|13425|27.77|616|2178|10632|

| P | D&A | Capex | ΔWC | Other inv. | Net inv. | Net borrowing | Owner cash flow | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|1|702|3090|1094|475|3958|1263|9932|9084|
|2|799|3049|786|−804|2232|712|10675|8929|
|3|847|2931|441|−73|2452|783|9816|7509|
|4|830|2837|−441|76|1642|524|9897|6925|
|5|820|2767|−369|91|1669|533|9554|6114|
|6|822|2739|−249|121|1789|571|9354|5474|
|7|832|2736|−188|141|1856|592|9301|4978|
|8|845|2741|−171|150|1875|598|9319|4562|
|9|858|2744|−183|153|1856|592|9354|4188|
|10|870|2745|−196|154|1833|585|9384|3842|

| P | Min. cash | AR / inventory | Plant and intangibles | Other op. assets | Payables and accruals / contracts | Other op. liabilities | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|1891|10246 / 7858|12844|5350|7511 / 3256|2481|24941|7795|17145|
|2|1977|10766 / 8418|15203|4350|7781 / 3281|2481|27172|8508|18665|
|3|1994|10900 / 8656|17396|4150|7786 / 3206|2481|29624|9290|20334|
|4|1962|10588 / 8381|19511|4150|7685 / 3160|2481|31266|9814|21451|
|5|1945|10365 / 8175|21566|4150|7646 / 3140|2481|32934|10347|22587|
|6|1959|10300 / 8096|23590|4150|7724 / 3168|2481|34723|10918|23805|
|7|1990|10326 / 8087|25604|4150|7872 / 3224|2481|36579|11510|25069|
|8|2028|10386 / 8104|27611|4150|8051 / 3293|2481|38454|12109|26345|
|9|2067|10442 / 8116|29611|4150|8231 / 3363|2481|40310|12701|27609|
|10|2105|10490 / 8121|31601|4150|8411 / 3432|2481|42143|13286|28857|

### D — Restricted Access

**$183.09 per share, unfloored and floored.** Durable exclusions first impair shipments, service and working capital. Some orders and capacity reroute to permitted customers over time. The eventual margin exceeds C because Applied retains its competitive position on accessible programs, even though the excluded business remains lost.

| P | Systems | AGS | Other | Sales | Gross profit | R&D | Selling | G&A | EBIT | EBIT % | Interest | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|31791|7495|1428|40715|20262|4519|1006|920|13816|33.93|336|2022|11458|
|2|31473|7691|1357|40521|19574|4609|1058|965|12942|31.94|411|2004|10527|
|3|32740|8080|1370|42190|19964|4894|1139|1034|12897|30.57|427|2095|10376|
|4|35190|8621|1398|45209|21507|5218|1214|1104|13970|30.90|461|2302|11207|
|5|37502|9216|1426|48144|23008|5530|1286|1173|15020|31.20|501|2510|12009|
|6|39204|9729|1452|50385|24171|5758|1339|1224|15850|31.46|542|2683|12625|
|7|40665|10151|1478|52294|25184|5947|1382|1266|16589|31.72|582|2845|13162|
|8|41769|10509|1504|53783|25993|6085|1414|1298|17195|31.97|622|2986|13588|
|9|42693|10795|1531|55019|26686|6194|1438|1324|17730|32.22|661|3116|13952|
|10|43507|11045|1559|56111|27314|6284|1459|1347|18224|32.48|701|3242|14281|

| P | D&A | Capex | ΔWC | Other inv. | Net inv. | Net borrowing | Owner cash flow | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|1|657|2797|2063|337|4540|1449|8367|7652|
|2|735|2622|−17|−927|942|301|9886|8269|
|3|823|2616|360|−43|2111|674|8939|6838|
|4|875|2817|251|222|2414|771|9563|6691|
|5|925|3014|186|224|2499|798|10308|6596|
|6|961|3170|13|198|2420|772|10978|6424|
|7|990|3306|−81|188|2423|773|11513|6162|
|8|1010|3416|−181|172|2397|765|11956|5853|
|9|1026|3511|−245|164|2405|768|12315|5514|
|10|1038|3598|−286|160|2433|777|12625|5169|

| P | Min. cash | AR / inventory | Plant and intangibles | Other op. assets | Payables and accruals / contracts | Other op. liabilities | Invested capital | Debt | Operating equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|1773|10260 / 8102|12576|5350|7044 / 3013|2481|25523|7981|17542|
|2|1765|9966 / 8041|14543|4350|6876 / 2843|2481|26465|8282|18183|
|3|1837|10168 / 8354|16420|4150|7046 / 2827|2481|28575|8956|19620|
|4|1969|10753 / 8796|18452|4150|7595 / 3055|2481|30990|9726|21263|
|5|2097|11300 / 9202|20638|4150|8136 / 3281|2481|33489|10524|22965|
|6|2194|11668 / 9458|22947|4150|8565 / 3462|2481|35908|11296|24612|
|7|2277|11946 / 9637|25368|4150|8942 / 3623|2481|38331|12070|26261|
|8|2342|12117 / 9727|27881|4150|9251 / 3757|2481|40728|12835|27893|
|9|2396|12222 / 9762|30477|4150|9518 / 3875|2481|43133|13602|29530|
|10|2443|12288 / 9763|33149|4150|9763 / 3984|2481|45566|14379|31187|

### E — Financial Distress

**$0.00 per share floored, −$8.15 unfloored.** The middle case assumes a creditor realization at the end of period 2. Recovered assets are **$11,336.42 million**, against **$19,115.75 million** of claims and costs. The **−$7,779.33 million** surplus before the floor is discounted at 9.34%. The surviving liquid funds below already reflect depletion of cash and investments before the creditor event.

| Recovery line | Basis | $ millions |
|---|---|---:|
| Remaining liquid funds | Judgment after disruption and funding shortfall | 1,500.00 |
| Receivables | 55% of modeled opening receivables | 5,070.12 |
| Inventory | 25% of modeled opening inventory | 1,754.39 |
| PP&E | 35% of latest reported PP&E | 2,048.90 |
| Other operating assets | 18% of reported other operating assets | 963.00 |
| Goodwill and separately reported intangibles | Zero stand-alone recovery | 0.00 |
| Senior notes and commercial paper | Face amount | 6,600.00 |
| Payables and accrued claims | Latest reported balance | 6,696.00 |
| Customer contract claims | 75% of latest reported balance | 2,688.75 |
| Other operating claims | Latest reported balance | 2,481.00 |
| Administration and wind-down | Judgment | 650.00 |

Inputs are Applied’s assets, liabilities and debt disclosures. Recovery percentages and timing are judgments for the conditional financing failure. GT Advanced Technologies supplies a case of customer-linked funding failure and a creditor process. Applied’s customer diversification and asset mix make that case unsuitable for estimating recovery percentages. [Applied Materials, FY2026 Balance Sheets](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-announces-fourth-quarter-and-fiscal-year-2026), [Applied Materials, July 2026 Form 10-Q, Note 9 and Item 1A, debt and covenant risks](https://www.sec.gov/Archives/edgar/data/6951/000162828026058235/amat-20260726.htm), [GT Advanced Technologies, October 22, 2014 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1394954/000144530514004468/oct2220148-k.htm)

### Terminal and equity bridge

Period-11 EBIT grows at \(g\) with period-10 margin. NOPAT applies the period-10 tax rate to EBIT. Common net income also deducts interest on period-10 closing debt. Net investment is \(g/R\) times NOPAT, borrowing is \(L\) times that investment, and terminal value is period-11 owner cash flow divided by \(r-g\). Period-10 caps on expense and balance ratios follow the assumptions below. All base terminal net investments reconcile to continued capex, D&A, working-capital, cash and acquisition ratios. Present values are at the valuation date.

| ID | P10 sales growth | \(g\) | \(r\) | \(R\) | NOPAT reinvested | P11 sales | P11 EBIT | P11 NOPAT | P11 common NI | P11 net inv. | P11 borrowing | P11 owner cash flow |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 2.56% | 2.25% | 9.34% | 9.34% | 24.09% | 77,938.55 | 26,923.32 | 22,480.97 | 21,680.46 | 5,415.65 | 1,728.71 | 17,993.52 |
| B | 3.64% | 3.00% | 9.34% | 18.00% | 16.67% | 114,866.00 | 44,317.70 | 37,226.87 | 36,221.89 | 6,204.48 | 1,980.51 | 31,997.91 |
| C | 1.85% | 1.80% | 9.34% | 9.34% | 19.27% | 49,210.61 | 13,666.81 | 11,343.45 | 10,808.61 | 2,186.10 | 697.82 | 9,320.32 |
| D | 1.98% | 1.80% | 9.34% | 9.34% | 19.27% | 57,120.95 | 18,551.64 | 15,119.59 | 14,516.07 | 2,913.84 | 930.11 | 12,532.34 |

| ID | Terminal value at P10 | PV of P1–10 | PV of terminal value | Excess assets | Unfloored per share | Floored per share |
|---|---:|---:|---:|---:|---:|---:|
| A | 253,787.29 | 96,885.53 | 103,915.22 | 12,879.26 | $267.77 | $267.77 |
| B | 504,698.96 | 135,336.66 | 206,653.00 | 12,879.26 | $444.70 | $444.70 |
| C | 123,611.65 | 61,604.35 | 50,613.77 | 12,879.26 | $156.76 | $156.76 |
| D | 166,211.44 | 65,168.88 | 68,056.59 | 12,879.26 | $183.09 | $183.09 |

## Assumptions and evidence

### Opening balances, financing and tax

- **Cash and invested capital, A–D.** October 25 cash was $7,239 million. Short- and long-term investments were $2,100 million and $4,756 million. The minimum cash judgment is $1,500 million at October 25, about one month of FY2026 cost of sales. It subsequently scales with revenue at the exact ratio \(1,500/34,446\). The $0.53 dividend was payable December 10 to November 19 record holders. At 793 million basic shares it represents a $420.29 million financing claim against cash. Removing it from operating accruals and netting it against excess assets gives October excess of **$12,174.71 million**, operating invested capital of **$20,463.29 million** and the stated \(L\). Reported restricted cash of $57 million sits in other assets outside the cash and investment bridge. No additional trapped amount was quantifiable from the available year-end disclosure. The investment portfolio is carried at reported amounts, with no independent mark, disposal-tax adjustment or modeled cash transfer for the unverified Besi closing. An actual cash transfer, investment mark or shareholder distribution since year-end could change the opening equity bridge. [Applied Materials, FY2026 Balance Sheets and restricted-cash reconciliation](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-announces-fourth-quarter-and-fiscal-year-2026), [Applied Materials, September 10 cash dividend announcement, record and payment dates](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-announces-cash-dividend-69), [Applied Materials, July 2026 Form 10-Q, Notes 3 and 8](https://www.sec.gov/Archives/edgar/data/6951/000162828026058235/amat-20260726.htm), [Applied Materials, October 26 Form 8-K, Exhibit 99.1, Besi delivery condition](https://www.sec.gov/Archives/edgar/data/6951/000162828026067303/ex991prforprojectbasil.htm)
- **October 25 to November 30 bridge, A–D.** The 36 elapsed days are \(36/98\) of the guided fiscal quarter. The full-quarter inputs are $800 million capex, $160 million D&A and $65 million net acquisitions. Receivables, inventory, operating accruals, contract liabilities and operating cash rise by $600 million, $350 million, $210 million, $150 million and $120 million over the full quarter. These judgment inputs reflect the next sales ramp, the latest quarter’s $684 million capex and $158 million D&A, and the prior receivables build. Prorating gives $1,224.35 million normalized common NI, $519.80 million investment and **$704.55 million retained excess cash** before the valuation date. No incremental debt or discretionary buybacks are assumed during these elapsed days. The modeled November opening balance is $1,544.08 million operating cash, $9,218.41 million receivables, $7,017.57 million inventory, $10,326.98 million plant and intangibles and $5,350 million other operating assets. It is funded by $6,352.85 million operating accruals, $3,640.10 million contract liabilities, $2,481 million other operating liabilities, $6,532 million debt and $14,451.09 million operating equity. [Applied Materials, FY2026 Statements of Operations, Cash Flows and Balance Sheets](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-announces-fourth-quarter-and-fiscal-year-2026), [Applied Materials, Q4 FY2026 earnings remarks, p. 6, Q1 outlook](https://ir.appliedmaterials.com/static-files/14fd85ae-ff29-4756-879c-c899da301ae6#page=6)
- **Liability classification and financing, A–D.** Senior notes and commercial paper are financing. Operating leases and corresponding right-of-use assets remain operating, with lease expense in operating costs. Finance leases would be financing. No separate finance lease balance or principal payment was identified in the FY2026 release. Pensions, postretirement obligations, deferred compensation, supplier payables, warranties, employee accruals, taxes and customer advances are operating. The record-date dividend is a financing claim as above. Unsplit operating balances are carried as reported, with other operating liabilities held flat. No financing tied only to a specific receivable pool was identified. The forecast refinances existing debt and borrows \(L\) times net investment. Blended rates charged on opening debt are **4.50% in A/B, 4.85% in C and 5.15% in D**. These are judgments anchored by FY2026 interest expense of $274 million on FY2025 opening book debt of $6,555 million, disclosed note coupons and short-term funding. The weaker paths have a borrowing-cost premium. Earnings and liquidity support applying the opening capital mix in the solvent middle cases. The no-new-borrowing sensitivity holds existing debt constant and refinances it. [Applied Materials, FY2025 Form 10-K, Notes 8–9 and cash flows](https://www.sec.gov/Archives/edgar/data/6951/000162828025056742/amat-20251026.htm), [Applied Materials, July 2026 Form 10-Q, Notes 8–9](https://www.sec.gov/Archives/edgar/data/6951/000162828026058235/amat-20260726.htm), [Applied Materials, FY2026 Statements of Operations and Cash Flows](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-announces-fourth-quarter-and-fiscal-year-2026)
- **Tax, A–D.** FY2024–FY2026 GAAP effective rates were **11.96%, 24.52% and 12.56%**. Net cash taxes divided by pretax income were **11.56%, 15.25% and 7.77%**. The FY2025 GAAP rate includes deferred-tax remeasurement and a valuation allowance. The U.S. statutory reference is 21% and management guided around 13% for adjusted Q1 tax. Rates start near guidance and rise toward a more normalized mix. Weaker overseas exposure lifts D’s rate. The exact P1/P3/P10 rates are in the reinvestment table below. The FY2025 filing reports $407 million of alternative minimum tax credits with a substantially offsetting valuation allowance and $677 million of state R&D credits. Utilizable ordinary credits are reflected in the below-statutory rates. No separately verified usable loss carryforward or credit windfall is added. The separately recorded refundable investment credit is included once as an operating asset release of **$1,000 million in P2 and $200 million in P3**, a timing judgment based on the July disclosure. The first-year cash tax rate is allowed to normalize above FY2026 cash taxes. [Applied Materials, FY2025 Form 10-K, Note 13 tax reconciliation, carryforwards and supplemental cash flows](https://www.sec.gov/Archives/edgar/data/6951/000162828025056742/amat-20251026.htm), [Applied Materials, July 2026 Form 10-Q, Note 8, “Government Assistance”](https://www.sec.gov/Archives/edgar/data/6951/000162828026058235/amat-20260726.htm), [Applied Materials, FY2026 tax and cash-flow tables](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-announces-fourth-quarter-and-fiscal-year-2026), [Applied Materials, Q4 FY2026 earnings remarks, p. 6, Q1 outlook](https://ir.appliedmaterials.com/static-files/14fd85ae-ff29-4756-879c-c899da301ae6#page=6)

### Revenue and operating costs

**P1 revenue, A–D.** The period includes \(62/98\) of FY2027 Q1, all of FY2027 Q2–Q4, and \(30/91\) of estimated FY2028 Q1. The common FY2027 Q1 input is management’s **$8,700 million Systems, $2,000 million AGS and $400 million Other**. This incorporates the guided step-up from Q4 FY2026’s $7,996 million, $1,896 million and $517 million. The longer Q1 helps AGS. A and B assume shorter Q2 service revenue close to the Q1 level, with different rates of incremental system awards. C retains the guided Q1 before losses appear at later qualifications. D applies access losses from Q2, consistent with a restriction becoming binding after most guided Q1 shipments. That is a conditional path. The Affiliates Rule was stayed through January 10, 2027 at the valuation date. No new primary evidence warranted changing the weigh stage’s outcomes or odds. [Applied Materials, Q4 FY2026 earnings remarks, pp. 5–6, segment results and Q1/Q2 outlook](https://ir.appliedmaterials.com/static-files/14fd85ae-ff29-4756-879c-c899da301ae6#page=5), [BIS, 91 FR 70789, Summary and Dates](https://www.federalregister.gov/documents/2026/11/09/2026-22793/extension-of-the-suspension-of-expansion-of-end-user-controls-for-affiliates-of-certain-listed)

| ID | FY27 Q2, Systems / AGS / Other | FY27 Q3 | FY27 Q4 | FY28 Q1 before proration |
|---|---:|---:|---:|---:|
| A | 9050 / 1930 / 350 | 9250 / 2020 / 350 | 9400 / 2100 / 400 | 9550 / 2150 / 400 |
| B | 9250 / 1980 / 350 | 9700 / 2100 / 350 | 10000 / 2200 / 400 | 10350 / 2260 / 400 |
| C | 8700 / 1930 / 350 | 8580 / 1970 / 350 | 8520 / 2000 / 400 | 8480 / 2020 / 400 |
| D | 8000 / 1830 / 340 | 7750 / 1860 / 340 | 7900 / 1900 / 370 | 8000 / 1940 / 380 |

**P2–10 revenue drivers.** Each Systems year multiplies prior revenue by \(1+\) shipment/placement growth and \(1+\) price/mix growth. AGS multiplies by \(1+\) eligible installed-base growth and \(1+\) revenue per eligible tool growth. These are judgments about the underlying drivers, since Applied does not disclose comparable unit shipments, realized prices or revenue per tool for the whole installed base. A assumes the current cycle moderates. B adds repeat integrated placements and higher-value service. C assumes competitive loss across new qualifications, with legacy service fading more slowly. D assumes a near-term access loss followed by partial rerouting to permitted fabs. Other is a smaller panel-capex and product-cycle business. [Applied Materials, FY2026 Reportable Segment Information](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-announces-fourth-quarter-and-fiscal-year-2026), [Applied Materials, October 2026 Investor Breakfast, p. 72, service growth drivers](https://ir.appliedmaterials.com/static-files/2e2e3831-97bb-439c-a469-14b855b6d4f0#page=72), [TSMC, Q3 2026 earnings call, p. 4, CFO capital budget](https://investor.tsmc.com/schinese/encrypt/files/encrypt_file/reports/2026-10/eba4fac72873bf546b669bd2b5d973df5c93215d/TSMC%203Q26%20Transcript.pdf#page=4), [Applied Materials, Kinex and Xtera product descriptions](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-unveils-next-gen-chipmaking-products/), [ASM, Q3 2026 results, p. 2, advanced logic and memory](https://www.asm.com/media/bebbzlnv/20261027-asm-reports-third-quarter-2026-results.pdf#page=2), [Lam Research, FY2026 Form 10-K, Item 1A, China licensing and trade](https://www.sec.gov/Archives/edgar/data/707549/000070754926000037/lrcx-20260628.htm)

| ID | Driver | P2 through P10, in order, % |
|---|---|---|
| A | Systems shipments / placements | 10.5, 7.3, 5.5, 3.2, 2.7, 2.2, 1.9, 1.6, 1.5 |
| A | Systems price / mix | 2.8, 2.2, 1.8, 1.5, 1.3, 1.2, 1.1, 1.0, 0.9 |
| A | AGS eligible base | 8.9, 7.1, 6.1, 5.3, 4.4, 3.9, 3.2, 2.6, 2.0 |
| A | AGS revenue per tool | 3.5, 3.5, 3.0, 2.6, 2.2, 1.8, 1.6, 1.4, 1.2 |
| A | Other revenue | 4.0, 3.0, 2.5, 2.0, 2.0, 2.0, 2.0, 2.0, 2.0 |
| B | Systems shipments / placements | 15.0, 13.0, 9.5, 7.8, 5.8, 4.7, 3.4, 2.6, 2.2 |
| B | Systems price / mix | 4.5, 4.0, 3.5, 3.0, 2.5, 2.0, 1.8, 1.5, 1.3 |
| B | AGS eligible base | 10.5, 10.8, 9.7, 8.7, 7.1, 5.9, 4.7, 3.6, 2.7 |
| B | AGS revenue per tool | 5.5, 5.3, 5.0, 4.5, 3.8, 3.0, 2.4, 1.9, 1.5 |
| B | Other revenue | 5.0, 4.0, 3.5, 3.0, 3.0, 2.5, 2.5, 2.5, 2.5 |
| C | Systems shipments / placements | 3.2, 0.5, −2.0, −1.2, 0.4, 1.2, 1.4, 1.2, 1.0 |
| C | Systems price / mix | 0.5, −1.0, −1.2, −0.6, 0.0, 0.4, 0.6, 0.7, 0.8 |
| C | AGS eligible base | 6.5, 4.7, 3.0, 1.6, 1.0, 0.8, 0.9, 1.0, 1.0 |
| C | AGS revenue per tool | 2.4, 1.8, 1.1, 0.8, 0.6, 0.7, 0.8, 0.9, 1.0 |
| C | Other revenue | 1.0, 0.5, 0.0, 0.0, 1.0, 1.5, 1.8, 1.8, 1.8 |
| D | Systems shipments / placements | −1.2, 3.2, 6.0, 5.1, 3.4, 2.7, 1.9, 1.5, 1.2 |
| D | Systems price / mix | 0.2, 0.8, 1.4, 1.4, 1.1, 1.0, 0.8, 0.7, 0.7 |
| D | AGS eligible base | 1.0, 3.2, 4.5, 4.6, 3.6, 2.8, 2.3, 1.7, 1.4 |
| D | AGS revenue per tool | 1.6, 1.8, 2.1, 2.2, 1.9, 1.5, 1.2, 1.0, 0.9 |
| D | Other revenue | −5.0, 1.0, 2.0, 2.0, 1.8, 1.8, 1.8, 1.8, 1.8 |

**Margin build, A–D.** FY2026 Systems and AGS gross margins were 54.9% and 35.0%. Consolidated R&D, selling and G&A were $4,184 million, $954 million and $733 million. Q4 mix and pricing improved as Systems scaled. The full guided Q1 model uses segment gross margins of **55.7%, 35.3% and 19.5%**, yielding **$5,629.90 million** of gross profit, or about **50.72%**. Q1 R&D, selling and G&A are **$1,232 million, $258 million and $230 million**, giving **$3,909.90 million** EBIT before proration. This is close to guidance of 50.8% non-GAAP gross margin and about $1,700 million of non-GAAP opex. The modeled costs retain regular acquired-asset amortization and SBC. A **2.0% of sales SBC expense** is embedded as a memorandum amount in the cost structure, anchored to FY2026’s $719 million. Owner cash flow never adds it back. The forecast excludes investment income, investment marks and the prior BIS settlement. These choices also explain why the normalized forecast need not reproduce guided adjusted EPS. [Applied Materials, FY2026 Reportable Segment Information, Statements of Operations and Cash Flows, and GAAP reconciliations](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-announces-fourth-quarter-and-fiscal-year-2026), [Applied Materials, Q4 FY2026 earnings remarks, pp. 4–6, margin drivers and outlook](https://ir.appliedmaterials.com/static-files/14fd85ae-ff29-4756-879c-c899da301ae6#page=4)

For P1 after guided Q1, P3 and P10, the anchor ratios are below. P2 closes 55% of the gap from the P1 anchor to P3. P4–P10 interpolate linearly from P3. Each year multiplies the segment gross margins by that year’s segment mix and deducts consolidated expense ratios. A allows manufacturing and overhead leverage through P3 before price/mix moderates. B approaches management’s roughly 40% non-GAAP goal during the ramp, with continued differentiation supporting a higher margin after allowing for R&D and competitive pricing. C keeps development and selling expense high relative to sales as alternative platforms qualify. D first loses absorption and then recovers some manufacturing efficiency as production shifts. Applied’s FY2019 experience supports assuming that volume and mix can pressure margins. [Applied Materials, October 2026 SEMICON West outlook, profitability targets](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-set-outperform-ai-drives-sustained-demand), [Applied Materials, FY2020 Form 10-K, Item 7, FY2019 segment results](https://www.sec.gov/Archives/edgar/data/6951/000000695120000048/amat-20201025.htm), [Lam Research, FY2026 Form 10-K, Item 1, qualification and competition](https://www.sec.gov/Archives/edgar/data/707549/000070754926000037/lrcx-20260628.htm)

| ID | P1 after Q1, gross margin S / AGS / Other | P3 | P10 | P1 after Q1, R&D / selling / G&A as % of sales | P3 | P10 |
|---|---:|---:|---:|---:|---:|---:|
| A | 55.7 / 35.5 / 19.0 | 56.6 / 37.1 / 20.0 | 54.5 / 36.0 / 19.0 | 10.70 / 2.40 / 2.15 | 10.60 / 2.25 / 1.95 | 10.90 / 2.50 / 2.05 |
| B | 56.3 / 35.7 / 19.0 | 59.1 / 39.0 / 20.5 | 58.2 / 40.0 / 20.0 | 10.70 / 2.40 / 2.15 | 10.50 / 2.20 / 1.85 | 11.30 / 2.25 / 1.95 |
| C | 55.0 / 35.2 / 19.0 | 52.1 / 34.5 / 17.8 | 49.3 / 33.9 / 18.0 | 11.10 / 2.45 / 2.15 | 11.90 / 2.70 / 2.40 | 12.00 / 2.75 / 2.35 |
| D | 54.5 / 34.7 / 18.0 | 51.9 / 33.9 / 17.0 | 53.3 / 34.8 / 18.0 | 11.10 / 2.50 / 2.30 | 11.60 / 2.70 / 2.45 | 11.20 / 2.60 / 2.40 |

### Reinvestment and persistence

**Reinvestment, A–D.** FY2026 capex was $2,672 million, about 7.76% of sales, versus about 4.38% in FY2024. FY2026 D&A and net acquisitions were $571 million and $258 million. The first-year capex and D&A ratios in the next table apply after the guided-quarter remainder, which uses the separately specified quarterly amounts. Cash acquisitions after Q1 use the shown percentages. R&D remains an operating expense. The combined plant and intangibles roll adds cash capex and acquisition spend and deducts D&A. Other operating assets stay constant after collection of the tax credit. Trade balances are forecast separately so the forecast uses operating cash requirements and leaves portfolio flows outside. Worsening order visibility and collections build working capital in C and D, followed by gradual releases as procurement and customer terms adjust. The same P2 and P4–P10 interpolation described above applies to these anchor ratios. [Applied Materials, FY2025 Form 10-K, pp. 47 and 51](https://www.sec.gov/Archives/edgar/data/6951/000162828025056742/amat-20251026.htm), [Applied Materials, FY2026 Cash Flows and Balance Sheets](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-announces-fourth-quarter-and-fiscal-year-2026), [Applied Materials, EPIC Center unveiling, capex footnote](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-unveils-5-billion-epic-center-silicon-valley/), [Tokyo Electron, FY2027 Q2 earnings Q&A, Q11, production capacity and supply-chain coordination](https://www.tel.com/ir/library/report/i61j9u00000000gf-att/FY27Q2_EarningCall_QA_E.pdf#page=1)

| ID | P1 / P3 / P10 gross capex % | P1 / P3 / P10 D&A % | Ongoing net acquisitions % | P1 / P3 / P10 tax % | P1 AR / inventory / accruals / contracts % | P3 trade-account ratios % | P10 trade-account ratios % |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 7.60 / 8.20 / 8.08 | 1.60 / 1.75 / 1.80 | 0.30 | 13.50 / 14.80 / 16.50 | 23.1 / 17.5 / 17.5 / 7.7 | 22.5 / 17.2 / 17.5 / 7.6 | 21.2 / 16.2 / 17.5 / 7.4 |
| B | 8.50 / 9.00 / 6.36 | 1.65 / 1.90 / 2.00 | 0.55 | 13.20 / 14.50 / 16.00 | 23.5 / 17.8 / 17.5 / 7.8 | 23.1 / 17.6 / 17.7 / 8.0 | 21.3 / 16.6 / 17.5 / 7.8 |
| C | 7.10 / 6.40 / 5.68 | 1.65 / 1.85 / 1.80 | 0.24 | 14.20 / 15.20 / 17.00 | 23.6 / 18.1 / 17.3 / 7.5 | 23.8 / 18.9 / 17.0 / 7.0 | 21.7 / 16.8 / 17.4 / 7.1 |
| D | 6.80 / 6.20 / 6.41 | 1.65 / 1.95 / 1.85 | 0.20 | 15.00 / 16.80 / 18.50 | 25.2 / 19.9 / 17.3 / 7.4 | 24.1 / 19.8 / 16.7 / 6.7 | 21.9 / 17.4 / 17.4 / 7.1 |

**Long-run capital requirements, A–D.** The nominal long-run growth judgments are **2.25% A, 3.00% B and 1.80% C/D**. They are anchored around the Federal Reserve’s 2% long-run inflation objective, with incremental real content and service gains in B and persistent competitive or geographic constraints in C/D. With the period-10 cost, working-capital, cash and acquisition ratios in place, the model solves the P10 gross capex ratio so those same ratios produce exactly \(g/R\) times period-11 NOPAT. A consequently needs an 8.08% gross capex ratio, near FY2026 intensity and above FY2024. That is an economic replacement and growth allowance given the lower assumed return on new capital. It is a material judgment. B’s higher marginal return supports higher growth with a lower mature capex ratio than its expansion years. C and D use mature gross capex ratios between FY2024 and FY2026 levels. [Federal Reserve, Statement on Longer-Run Goals, inflation objective](https://www.federalreserve.gov/monetarypolicy/monetary-policy-strategy-tools-and-communications-statement-on-longer-run-goals-monetary-policy-strategy-2025.htm), [Applied Materials, FY2025 Form 10-K, p. 51](https://www.sec.gov/Archives/edgar/data/6951/000162828025056742/amat-20251026.htm), [Applied Materials, FY2026 Cash Flows](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-announces-fourth-quarter-and-fiscal-year-2026)

**Historical ROIC and terminal return benchmark.** Historical invested capital is book equity plus financing debt less cash and investments above the same revenue-scaled minimum, with the declared dividend removed from operating liabilities. Normalized historical NOPAT uses 15% tax and EBIT of $7,867 million, $8,511 million and $11,348 million for FY2024–FY2026, respectively. FY2025 adds back restructuring and goodwill impairment. FY2026 adds back the settlement and restructuring. Reported capital is used without capitalizing expensed R&D. FY2024 uses closing capital. FY2025 and FY2026 use average opening and closing capital. These book returns include returns from prior successful investments. The **18.00%** judgment for new capital in B is substantially below Applied’s historical book returns and Damodaran’s **44.88%** January 2026 U.S. semiconductor equipment sector return on capital. The sector benchmark measures existing capital. The discount recognizes future competition, continued development expense and the cost of funding new wins. In A, C and D, AGS’s residual captivity is insufficient by itself to justify a consolidated return premium. [Applied Materials, FY2025 Form 10-K, pp. 47, 49 and Note 8](https://www.sec.gov/Archives/edgar/data/6951/000162828025056742/amat-20251026.htm), [Applied Materials, FY2026 Balance Sheets and GAAP reconciliation](https://ir.appliedmaterials.com/news-releases/news-release-details/applied-materials-announces-fourth-quarter-and-fiscal-year-2026), [Aswath Damodaran, January 2026 U.S. Margins and ROC, “Semiconductor Equip” row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html)

| Historical period | Closing invested capital | Capital denominator | Normalized NOPAT | Historical operating ROIC |
|---|---:|---:|---:|---:|
| FY2024 | 14,512.42 | 14,512.42 | 6,686.95 | 46.08% |
| FY2025 | 15,670.32 | 15,091.37 | 7,234.35 | 47.94% |
| FY2026 | 20,463.29 | 18,066.81 | 9,645.80 | 53.39% |

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital \(R\) | Benchmark or peer for \(R\) |
|---|---:|---|---|---:|---|
| A | 34.54% | Systems gross margin settles at 54.5%. AGS contributes a larger recurring base and overhead scales with sales. | Structural OEM service advantage in AGS. Individual node qualifications are time-boxed. | 9.34% | None at \(r\) |
| B | 38.58% | 58.2% Systems gross margin and 40.0% AGS gross margin with continued R&D. Repeat integrated production awards support mix and pricing. | Cross-step integration persists in Systems, with structural OEM service captivity in AGS. | 18.00% | Applied historical operating ROIC and [Damodaran, January 2026 U.S. semiconductor equipment sector ROC](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html) |
| C | 27.77% | Systems gross margin falls to 49.3% and R&D remains at 12.0% of sales as buyers qualify alternatives. | Residual OEM service captivity on a smaller fleet. Integration advantage fails. | 9.34% | None at \(r\) |
| D | 32.48% | Systems gross margin recovers to 53.3% as permitted demand absorbs capacity, with continuing support and compliance costs. | Installed-tool service captivity in permitted markets. Excluded customers cannot support those economics. | 9.34% | None at \(r\) |

## Sensitivities

The rate cases use **8.34%** and **10.34%**. R moves with the discount rate where \(R=r\). B retains its 18% marginal-return judgment. The borrowing sensitivity sets net borrowing to zero throughout, including period 11, while refinancing opening debt. The pre-fade case freezes P3 operating margin, capex, D&A and trade working-capital ratios in P4–P10 and carries the frozen margin into the terminal. The mandated \(g/R\) formula governs total period-11 net investment. In particular, B’s peak expansion capex is held during the explicit forecast and the terminal resets total investment to the sustainable requirement. P3 inputs for the four frozen ratios are shown below. E remains at the equity floor in every sensitivity.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at pre-fade P3 | P3 EBIT / capex / D&A / trade WC, % of sales |
|---|---:|---:|---:|---:|---:|
| A | $305.57 | $238.30 | $249.41 | $281.79 | 37.34 / 8.20 / 1.75 / 14.60 |
| B | $531.82 | $381.55 | $421.31 | $451.75 | 40.19 / 9.00 / 1.90 / 15.00 |
| C | $175.38 | $142.06 | $149.17 | $164.22 | 30.47 / 6.40 / 1.85 / 18.70 |
| D | $207.52 | $163.90 | $173.72 | $174.21 | 30.57 / 6.20 / 1.95 / 20.50 |
| E | $0.00 | $0.00 | $0.00 | $0.00 | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Incumbent Continuity | 0.55 | $267.77 |
| B | Integrated Wins | 0.20 | $444.70 |
| C | Franchise Erosion | 0.15 | $156.76 |
| D | Restricted Access | 0.09 | $183.09 |
| E | Financial Distress | 0.01 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$276.21** |