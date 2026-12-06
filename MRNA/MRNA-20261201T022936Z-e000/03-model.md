**Constants — Valuation date November 30, 2026. `r = 0.0493 + 0.0462 = 0.0955` exactly. Treasury nominal 10-year par yield 4.93%, November 30. Damodaran implied U.S. ERP 4.62%, December 1, trailing 12 months with adjusted payout. Diluted shares 428.620975 million. Excess assets $7,752.123 million before the contingent legal claim. `L = 3,576 / 2,937 = 1.2175689479060265577119509704`. Financial schedules are in USD millions, with per-share values in USD.** The December 1 ERP was the newest update visible during the run, after midnight UTC and still November 30 in America/Chicago. The preceding monthly observation was 4.41%. The model uses the newest update as instructed. Sources were retrieved November 30 Central time. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, Equity Risk Premiums, December 1 update and previous month](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Moderna, September 2026 Form 10-Q, cover, balance sheet and Notes 10–11 and 15](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

## Outcome schedules and values

**Probability-weighted value is $13.80 per share**, using unrounded outcome values and the Weigh probabilities. The model compounds discount factors at each annual period end. P1 through P10 end on November 30, 2027 through November 30, 2036. All forty operating balance sheets reconcile at full precision. The decimal check, inputs and schedules are in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261201T022936Z-e000/workings/03-model-dcf.ps1). Its `-Compact` switch prints the rounded schedules below.

Moderna reports one segment. The revenue columns show its underlying drivers. `Gov` is international government COVID deliveries and `Intl` is other international COVID. `NewV` groups flu, RSV and combination vaccines. `Other` revenue includes readiness, license, collaboration and service revenue. `Onco` is Moderna’s modeled economic share of intismeran sales before its share of program costs. The parties have not established the future commercial presentation in Moderna’s accounts. `NI` is normalized net income to common, with SBC already expensed. `OCF` is owner cash flow and `PV` is its discounted value. `OtherI` is other reinvestment, with negative values for asset-sale proceeds. `Fixed` is net PP&E and finite-lived intangibles. `IC = $500 operating cash + closing WC + Fixed + $87 other net operating assets`. The funding side is closing debt plus operating equity. Displayed rows are rounded independently. [Moderna, FY2025 Form 10-K, Note 2, segment information](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), [Moderna, September 2026 Form 10-Q, Notes 3–5 and 8–11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

### A — Multi-Tumor Oncology

**$21.22 per share, unfloored and floored.** Initial melanoma uptake spreads to a second major tumor market. The new indications begin to contribute in P4 and drive the largest growth through P8. Capacity and development spending precede the revenue. Operating margin rises from −73.7% in P1 to 29.8% in P8, then fades to 23.9% as course prices decline and delivery costs and commercial spending rise. P10 growth slows to 1.84% as penetration matures. Peak cumulative owner funding, including the expected legal payment, is **$8,625 million** against opening excess assets of $7,752 million. That difference requires owner funding under the valuation convention. [Merck and Moderna, INTerpath-001 results, efficacy and safety](https://www.merck.com/news/merck-and-moderna-will-present-results-from-landmark-phase-3-interpath-001-trial-for-intismeran-autogene-plus-keytruda-pembrolizumab-at-esmo-2026-presidential-symposium/), [Moderna, September 2026 Form 10-Q, Note 5 and MD&A, Oncology Therapeutics](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Moderna, November 18 Jefferies discussion, launch and capacity Q&A](https://stockanalysis.com/stocks/mrna/transcripts/799321-jefferies-global-healthcare-conference/)

```text
 P |US COVID| Gov| Intl|NewV|Other|Onco| Rev| COGS| R&D| SG&A| EBIT|Int|Tax|  NI
 1 |    1139| 689|  405| 264|  124|  31|2652|  978|2582| 1045|-1953| 52| 24|-2029
 2 |    1178| 770|  430| 430|  145| 288|3241| 1137|2600| 1050|-1545| 59| 29|-1633
 3 |    1140| 800|  420| 580|  150| 512|3602| 1240|2750| 1120|-1508| 59| 32|-1599
 4 |    1112| 831|  420| 730|  150| 960|4202| 1431|2740| 1160|-1129| 59| 38|-1226
 5 |    1074| 850|  410| 850|  145|1842|5170| 1765|2630| 1150| -375| 59| 47| -481
 6 |    1040| 831|  400| 940|  145|3024|6379| 2115|2430| 1120|  714|192| 83|  439
 7 |    1021| 790|  390|1010|  140|4219|7570| 2448|2220| 1090| 1812|240|157| 1415
 8 |     998| 755|  385|1080|  140|5134|8491| 2717|2160| 1080| 2534|240|259| 2035
 9 |     998| 730|  385|1120|  145|5391|8768| 3001|2230| 1190| 2346|240|243| 1863
10 |    1010| 745|  390|1150|  150|5484|8929| 3255|2310| 1230| 2134|240|219| 1675

 P |SBC|D&A|Capex| ΔWC|OtherI| ΔDebt|  OCF|   PV| EndWC|Fixed|  IC| Debt|Op eq.
 1 |398|245|  233|  89|     0|    73|-2033|-1856|  -508| 2121|2200| 3694|-1494
 2 |395|245|  270| -22|     0|     4|-1633|-1360|  -529| 2146|2203| 3698|-1494
 3 |410|260|  390|  14|     0|     0|-1743|-1326|  -515| 2276|2347| 3698|-1350
 4 |425|288|  550|  37|     0|     0|-1526|-1059|  -478| 2538|2647| 3698|-1051
 5 |440|330|  700|  81|     0|     0| -932| -591|  -397| 2908|3098| 3698| -600
 6 |453|388|  810| 125|     0|     0| -108|  -62|  -271| 3330|3645| 3698|  -52
 7 |466|435|  860| 132|     0|     0|  858|  453|  -139| 3755|4203| 3698|  505
 8 |475|480|  850| 133|     0|     0| 1532|  738|    -6| 4125|4706| 3698| 1008
 9 |485|505|  875|  59|     0|     0| 1434|  631|    53| 4495|5134| 3698| 1437
10 |495|530|  947|  17|     0|     0| 1241|  498|    69| 4912|5568| 3698| 1871
```

### B — Melanoma Franchise

**$12.47 per share, unfloored and floored.** Early melanoma uptake matches A. Sales growth then slows as the established indication approaches mature penetration and additional indications contribute little. R&D falls as expansion trials conclude, producing positive EBIT in P5. Margin peaks at 18.7% in P8 before competition and ongoing delivery and lifecycle costs bring it to 15.3%. P10 growth is 1.48%. B is worth less than C in this model because it retains development and launch spending for longer. The additional terminal cash flow only partly offsets that earlier cost. [FDA, adjuvant nivolumab approval, efficacy and approved setting](https://www.fda.gov/drugs/cancer-approvals/fda-approves-nivolumab-adjuvant-treatment-stage-iibc-melanoma), [Moderna, November 12 Analyst Day, Oncology Therapeutics and Financial Updates](https://www.nasdaq.com/press-release/moderna-outlines-next-phase-growth-analyst-day-2026-11-12), [Gilead, FY2025 Form 10-K, Item 1A, individualized therapy logistics and reimbursement](https://www.sec.gov/Archives/edgar/data/882095/000088209526000006/gild-20251231.htm)

```text
 P |US COVID| Gov| Intl|NewV|Other|Onco| Rev| COGS| R&D| SG&A| EBIT|Int|Tax|  NI
 1 |    1139| 689|  405| 264|  124|  31|2652|  978|2582| 1045|-1954| 52| 24|-2029
 2 |    1178| 770|  430| 430|  145| 288|3241| 1142|2300|  985|-1186| 59| 29|-1274
 3 |    1140| 800|  420| 580|  150| 512|3602| 1255|2040|  930| -623| 59| 32| -714
 4 |    1112| 831|  420| 730|  150| 635|3877| 1323|1740|  890|  -76| 59| 35| -170
 5 |    1074| 850|  410| 850|  145| 725|4053| 1384|1520|  850|  299| 59| 48|  192
 6 |    1040| 831|  400| 940|  145| 763|4118| 1385|1360|  820|  553|221| 54|  279
 7 |    1021| 790|  390|1010|  140| 775|4126| 1389|1240|  780|  717|277| 59|  381
 8 |     998| 755|  385|1080|  140| 775|4132| 1408|1190|  760|  775|277| 62|  436
 9 |     998| 730|  385|1120|  145| 768|4145| 1460|1220|  770|  695|277| 58|  360
10 |    1010| 745|  390|1150|  150| 761|4206| 1521|1250|  790|  645|277| 56|  312

 P |SBC|D&A|Capex| ΔWC|OtherI| ΔDebt|  OCF|   PV| EndWC|Fixed|  IC| Debt|Op eq.
 1 |398|245|  233|  89|     0|    73|-2034|-1856|  -508| 2121|2200| 3694|-1494
 2 |365|242|  250| -22|     0|     0|-1260|-1050|  -529| 2129|2186| 3694|-1507
 3 |335|245|  265|  14|     0|     0| -748| -569|  -515| 2149|2220| 3694|-1473
 4 |305|249|  270|   2|     0|     0| -193| -134|  -514| 2170|2243| 3694|-1451
 5 |280|252|  280|  -6|     0|     0|  169|  107|  -519| 2198|2265| 3694|-1428
 6 |260|252|  275|  -1|     0|     0|  257|  148|  -520| 2221|2288| 3694|-1406
 7 |245|245|  270|   2|     0|     0|  354|  187|  -518| 2246|2315| 3694|-1379
 8 |232|240|  275|  32|     0|     0|  369|  178|  -486| 2281|2382| 3694|-1312
 9 |225|235|  280|  30|     0|     0|  285|  125|  -456| 2326|2457| 3694|-1237
10 |220|230|  340|   6|     0|     0|  196|   79|  -450| 2436|2573| 3694|-1121
```

### C — Contracted Vaccines

**$13.32 per share, unfloored and floored.** Local supply and readiness agreements support COVID revenue while flu and combination sales take more of the mix. Exiting unsuccessful oncology programs brings operating profit forward to P4. Margin reaches 21.3% in P8 as manufacturing utilization improves and the portfolio narrows, then settles at 18.7% as renewals, lifecycle spending and pricing pressure limit the gains. P10 growth is 2.02%. The case depends on being able to retain the modeled government volume and cut R&D and SG&A to **$1,010 million and $640 million**, respectively, while maintaining required vaccine studies and supply. [Moderna, September 2026 Form 10-Q, MD&A, Revenue, Cost of Sales and R&D](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [UK DHSC and UKHSA, Moderna partnership announcement, purchase and domestic capacity provisions](https://www.gov.uk/government/news/uk-cements-10-year-partnership-with-moderna-in-major-boost-for-vaccines-and-research), [FDA, mFLUSIVA Summary Basis for Regulatory Action, pp. 43–45, postmarketing requirements](https://www.fda.gov/media/194538/download#page=43)

```text
 P |US COVID| Gov| Intl|NewV|Other|Onco| Rev| COGS| R&D| SG&A| EBIT|Int|Tax|  NI
 1 |    1139| 689|  405| 264|  124|   0|2621|  963|2518| 1026|-1886| 52| 24|-1962
 2 |    1178| 770|  430| 420|  145|   0|2944| 1001|2060|  900|-1017| 58| 26|-1101
 3 |    1140| 800|  420| 560|  150|   0|3070| 1028|1630|  820| -408| 58| 28| -494
 4 |    1112| 831|  420| 700|  150|   0|3212| 1060|1330|  760|   62| 58| 29|  -25
 5 |    1074| 850|  410| 810|  145|   0|3289| 1069|1170|  690|  360| 58| 45|  258
 6 |    1040| 831|  400| 900|  145|   0|3315| 1061|1030|  655|  569|242| 46|  282
 7 |    1021| 790|  390| 980|  140|   0|3321| 1063| 965|  630|  663|303| 48|  312
 8 |     998| 755|  385|1040|  140|   0|3318| 1062| 950|  600|  706|303| 50|  353
 9 |     998| 730|  385|1090|  145|   0|3347| 1088| 990|  620|  649|303| 47|  299
10 |    1010| 745|  390|1120|  150|   0|3415| 1127|1010|  640|  638|303| 47|  287

 P |SBC|D&A|Capex| ΔWC|OtherI| ΔDebt|  OCF|   PV| EndWC|Fixed|  IC| Debt|Op eq.
 1 |384|227|  206|  86|     0|    58|-1969|-1797|  -511| 2112|2188| 3679|-1491
 2 |320|222|  195| -48|     0|     0|-1026| -855|  -559| 2085|2112| 3679|-1566
 3 |270|213|  200|  -9|     0|     0| -472| -359|  -568| 2072|2091| 3679|-1588
 4 |230|202|  205| -10|     0|     0|  -17|  -12|  -578| 2075|2083| 3679|-1595
 5 |200|192|  210| -14|     0|     0|  253|  161|  -592| 2093|2088| 3679|-1591
 6 |180|182|  215|  -5|     0|     0|  254|  147|  -597| 2126|2116| 3679|-1563
 7 |170|178|  220|  -1|     0|     0|  271|  143|  -598| 2168|2157| 3679|-1522
 8 |165|175|  230|  34|     0|     0|  264|  127|  -564| 2223|2246| 3679|-1433
 9 |165|172|  245|  28|     0|     0|  197|   87|  -536| 2296|2347| 3679|-1331
10 |166|172|  283|   6|     0|     0|  170|   68|  -529| 2406|2464| 3679|-1215
```

### D — Vaccine Retrenchment

**$3.11 per share, unfloored and floored.** Government revenue and prices fall as favorable contract terms end. Underutilization and wind-down costs keep margins negative through P6. Site sales, partner distribution and a smaller research and commercial base restore positive EBIT in P7. P10 growth is 1.52% and margin settles at 13.8%, with interest absorbing most of EBIT. Cumulative funding peaks at **$8,513 million**, including **$2,500 million** of principal retired at the note maturity. The result depends on voluntary owner funding and replacement financing for the reduced debt balance. [Moderna, FY2025 Form 10-K, Item 1A, government contracts and manufacturing commitments](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), [Novavax, September 2026 Form 10-Q, MD&A, government contract terminations and Sanofi commercial transition](https://www.sec.gov/Archives/edgar/data/1000694/000100069426000022/nvax-20260930.htm), [Novavax, December 2024 Form 8-K, Item 1.01, manufacturing facility sale](https://www.sec.gov/Archives/edgar/data/1000694/000110465924132569/tm2432218d1_8k.htm)

```text
 P |US COVID| Gov| Intl|NewV|Other|Onco| Rev| COGS| R&D| SG&A| EBIT|Int|Tax|  NI
 1 |    1097| 633|  378| 206|  123|   0|2436| 1014|2381|  971|-1930| 52| 22|-2004
 2 |    1000| 500|  330| 225|  160|   0|2215| 1063|1740|  790|-1378| 51| 20|-1449
 3 |     840| 325|  260| 215|  180|   0|1820|  983|1120|  620| -903| 51| 16| -970
 4 |     675| 180|  205| 200|  190|   0|1450|  768| 670|  445| -434| 51| 13| -498
 5 |     535| 100|  160| 185|  193|   0|1173|  575| 460|  334| -196| 51| 11| -257
 6 |     450|  60|  140| 170|  196|   0|1016|  457| 330|  265|  -36| 93|  9| -138
 7 |     425|  45|  130| 165|  192|   0| 957|  412| 265|  220|   60|105|  9|  -53
 8 |     420|  42|  125| 160|  188|   0| 935|  383| 224|  189|  139|105| 10|   24
 9 |     425|  42|  125| 160|  191|   0| 943|  396| 220|  190|  137|105| 10|   23
10 |     432|  43|  128| 162|  193|   0| 958|  412| 220|  194|  132|105| 10|   17

 P |SBC|D&A|Capex| ΔWC|OtherI| ΔDebt|  OCF|   PV| EndWC|Fixed|  IC| Debt|Op eq.
 1 |356|222|  169| 207|     0|   -21|-2179|-1989|  -390| 2080|2277| 3600|-1323
 2 |230|195|  120| 124|     0|     0|-1498|-1248|  -266| 2005|2326| 3600|-1274
 3 |155|160|   90| 120|  -200|     0| -820| -624|  -146| 1735|2176| 3600|-1424
 4 |105|125|   75| 102|  -150|     0| -400| -277|   -43| 1535|2078| 3600|-1522
 5 | 73| 97|   65|  55|     0|     0| -281| -178|    12| 1503|2101| 3600|-1499
 6 | 55| 77|   60|  19|     0| -2500|-2640|-1527|    30| 1486|2103| 1100| 1003
 7 | 50| 65|   60|  -2|     0|     0|  -46|  -24|    29| 1481|2096| 1100|  996
 8 | 47| 58|   62|   4|     0|     0|   16|    8|    33| 1485|2104| 1100| 1004
 9 | 46| 55|   65|   5|     0|     0|    8|    3|    38| 1495|2119| 1100| 1019
10 | 45| 55|   70|   1|     0|     0|    2|    1|    38| 1510|2135| 1100| 1035
```

### E — Creditor Restructuring

**$0.00 per share after the floor, −$3.71 per share unfloored.** The P6 recovery estimate assumes $900 million of residual cash, $650 million from sites and equipment, $250 million from working-capital assets net of ordinary trade claims, and $600 million from IP, for **$2,400 million** total. The asset recoveries are judgments under a forced sale. Claims are $600 million secured, $3,000 million convertible principal, $250 million for priority obligations and process costs, and $1,300 million for an adverse patent outcome, totaling **$5,150 million**. The $2,750 million deficit is discounted six periods at `r` for the unfloored diagnostic. Even without the disputed claim, creditors are short $1,450 million. Residual cash is measured at the restructuring date and is already in the waterfall. Dendreon is a precedent for the sale of operating assets with no proposed recovery for the original common shareholders. [Moderna, September 2026 Form 10-Q, Notes 11–12](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Novavax, December 2024 Form 8-K, Item 1.01, facility sale](https://www.sec.gov/Archives/edgar/data/1000694/000110465924132569/tm2432218d1_8k.htm), [Dendreon, February 2015 Form 8-K, Items 1.01 and 8.01, Chapter 11 and proposed equity treatment](https://www.sec.gov/Archives/edgar/data/1107332/000119312515037218/d866467d8k.htm)

### Terminal calculation and equity bridge

FY2025 historical ROIC is **−171.06%**, derived from the $3,074 million operating loss divided by average FY2024/FY2025 operating capital of $1,797 million. Year-end capital was $1,944 million and $1,650 million, respectively, using the same operating-cash treatment. The historical loss receives zero immediate tax benefit. With no qualifying moat in Weigh, all outcomes use **`R = r = 9.55%`**. Terminal NOPAT uses a 25% normalized cash tax rate. Period-10 capex is set so its ratio, together with the closing WC and D&A ratios, supports the required P11 investment at `g`. Financing is limited to refinancing existing principal at the assumed rates. The disclosed draw facility expires before the terminal period, so the modeled P11 net borrowing term is zero. Applying the uncapped book `L` mechanically would require P11 net draws of $523 million, $126 million, $124 million and $19 million for A through D. The financing decision matters most in A. [Moderna, FY2025 Form 10-K, balance sheets, statement of operations and Note 10](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), [Moderna, November 16 Form 8-K, Items 1.01 and 2.03, amended draw expiry](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/mrna-20261109.htm)

| Derived line | A | B | C | D |
|---|---:|---:|---:|---:|
| P10 revenue growth | 1.84% | 1.48% | 2.02% | 1.52% |
| Terminal `g` | 2.50% | 2.00% | 2.00% | 1.50% |
| `r` and `R` | 9.55% | 9.55% | 9.55% | 9.55% |
| P11 NOPAT reinvested, `g / R` | 26.1780% | 20.9424% | 20.9424% | 15.7068% |
| P11 revenue | 9,152.379 | 4,290.375 | 3,483.198 | 972.106 |
| P11 EBIT | 2,187.226 | 657.689 | 650.743 | 133.890 |
| P11 NOPAT | 1,640.419 | 493.267 | 488.057 | 100.418 |
| P11 interest on opening debt | 240.359 | 277.039 | 303.483 | 104.500 |
| P11 net income to common | 1,460.150 | 285.487 | 260.445 | 22.043 |
| P11 net investment | 429.429 | 103.302 | 102.211 | 15.772 |
| P11 capex implied by that investment | 970.948 | 346.907 | 288.237 | 71.023 |
| P11 net borrowing | 0 | 0 | 0 | 0 |
| P11 owner cash flow | 1,030.721 | 182.185 | 158.234 | 6.270 |
| Terminal value at P10 | 14,620.156 | 2,413.048 | 2,095.811 | 77.893 |
| PV of P1–P10 owner cash flow | −3,934.187 | −2,784.962 | −2,290.416 | −5,856.220 |
| PV of terminal value | 5,872.570 | 969.264 | 841.838 | 31.288 |
| Excess assets added | 7,752.123 | 7,752.123 | 7,752.123 | 7,752.123 |
| PV of expected legal payment deducted | 593.336 | 593.336 | 593.336 | 593.336 |
| Unfloored value per share | $21.2243 | $12.4658 | $13.3223 | $3.1120 |

## Material assumptions and evidence

**Period 1 and the opening cash bridge, A–D.** FY2025 revenue of $1,944 million times the midpoint 20% growth gives FY2026 revenue of $2,332.8 million. Nine-month revenue was $1,847 million, leaving **$485.8 million** for Q4. The judgment split is $310 million U.S. COVID, $80 million government COVID, $50 million other foreign COVID, $18 million flu/RSV/combination and $27.8 million other. FY2026 COGS, R&D, SG&A and capex guidance less the filed nine months give Q4 **$334 million, $817 million, $329 million and $54 million**, respectively. The modeled Q4 revenue is well below Q3’s $1,313 million because the annual guidance implies an early concentration of seasonal deliveries. Q4 cost of sales is noisier than Q3’s delivered-product margin because it is the remainder of rounded full-year guidance. December receives 20% of Q4 revenue, 25% of Q4 cost of sales, and one-third of quarterly R&D, SG&A, D&A, SBC and capex. Its **$97.16 million** of revenue is added to January–November 2027. The excluded December 2027 shares are 10% of U.S. COVID, 8% of each international COVID channel, 14% of new vaccines, 10% of other revenue and 20% of initial melanoma sales. COGS uses a 10% exclusion and fixed costs and investment use one month of the full-year budget. Fiscal 2027 derived cash operating costs are **$3,901 million A/B, $3,827 million C and $3,709 million D**, consistent with the near-$4 billion management framework for the launch cases and earlier reductions for the vaccine-only paths. Full-year revenue estimates are **$2,830 million A/B, $2,792 million C and $2,585 million D**. [Moderna, November 6 earnings release, Financial Guidance](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm), [Moderna, September 2026 Form 10-Q, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Moderna, November 12 Analyst Day, Financial Updates and cash-cost definition](https://www.nasdaq.com/press-release/moderna-outlines-next-phase-growth-analyst-day-2026-11-12)

**Cash and invested capital, A–D.** September cash and investments were **$7,976 million**. The Q4 cash bridge uses $62 million D&A, $120 million SBC, $14 million financing interest, $10 million cash tax, $45 million investment income and $9 million finance lease principal. These are judgments informed by the interim filing and maturity schedule. With Q4 EBIT of −$994.2 million and capex of $54 million, the cash movement before working capital is −$854.2 million. Hitting management’s $8,200 million year-end midpoint implies a $1,078.2 million seasonal WC release. The model allocates 75%, or $808.65 million, to October–November, with $532.53 million of cash use before that release. This produces **$8,252.12 million** at November 30. It is an estimate, supported by September receivables of $1,367 million and management’s disclosure that most Q3 product sales remained uncollected. The $500 million operating reserve is a judgment anchored to the lower Ares liquidity threshold. The filed $1 million restricted cash is outside the $7,976 million starting balance. Additional trapped cash could reduce distributable value and was not separately identified in the filing. Investment earnings appear only in the historical cash bridge. Forecast investment income is zero. The October–November release also reduces opening operating WC, which keeps the same collections out of P1 owner cash flow. [Moderna, September 2026 Form 10-Q, balance sheet, restricted cash reconciliation and Notes 6, 10–11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Moderna, November 6 earnings release, Cash Position and Financial Guidance](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm)

**Liability classification and operating balance sheet, A–D.** Financing debt at September carrying value is the $591 million secured loan, $2,958 million notes and $27 million finance leases. Operating liabilities are payables, accrued compensation and expenses, sales provisions, deferred product, collaboration and readiness revenue, operating leases, tax balances and any employee pension or postretirement amounts in residual balances. The filing does not quantify a separate pension deficit for a financing deduction. Operating lease ROU assets and liabilities are $687 million and $653 million, with rent in operating costs. The model holds the net lease position and residual other operating assets and liabilities constant at an aggregate **$87 million**. September operating capital is **$2,937 million** from `$500 cash + $212 net WC + $2,138 fixed assets + $87 other`. It also reconciles to `$6,837 book equity + $3,576 carrying debt − $7,476 September excess cash`. November opens with **−$596.65 million WC, $2,132.67 million fixed assets, $2,123.02 million operating capital, $3,621 million face debt and −$1,497.98 million operating equity**. Closing fixed assets roll by capex less D&A and other reinvestment. Operating equity rolls independently by net income less owner distributions, with negative distributions representing owner funding. Negative operating equity reflects the exclusion of surplus assets and the use of face debt in the roll-forward. [Moderna, September 2026 Form 10-Q, balance sheet, comprehensive income, Notes 8 and 10–11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

**Respiratory volumes and prices, A–D.** Full-year 2027 dose assumptions in millions are **12.6 / 13.3 / 6.6 / 5.5** for A–C and **12.1 / 12.2 / 6.15 / 4.27** for D, in order U.S. COVID, government COVID, other international COVID and other vaccines. Net prices per dose are judgments of **$95 / $55 / $65 / $55**, with D falling to **$85 / $38 / $50 / $45** from P2. The CDC contract prices of $96.26 for adult Spikevax and $121.32 for adult mNEXSPIKE provide a U.S. benchmark. Moderna’s consolidated deductions and the absence of disclosed realized price by product warrant lower assumptions for foreign tenders and the flu-heavy mix. From P2 to P10, A–C U.S. COVID volumes move from 12.4 million to 10.63 million, contracted volume from 14.0 million to 13.55 million after peaking at 15.45 million, and other international volume from 6.62 million to 6.0 million. Other vaccine doses grow from 7.82 million to 20.91 million in A/B and from 7.64 million to 20.36 million in C. D’s corresponding P10 volumes are 5.08, 1.13, 2.56 and 3.60 million. The period-by-period sales schedules use those prices. Other revenue begins at $132 million in FY2027 for A–C and $130 million in D, reaching $150 million and $193 million, respectively. D’s other revenue reflects the shift to partner supply and licenses. Rare-disease or early-pipeline receipts can contribute within those balances, with no large discrete milestone assumed. The evidence for Moderna’s own vaccine growth is the booked government deliveries and existing approvals. Contract volumes, future awards and take-up at these prices remain judgments. [CDC, October 2026 Combined Vaccine Price List, adult COVID table p. 14](https://www.cdc.gov/vaccines-for-children/media/pdfs/2026/10/Combined-Vaccine-Price-List-10-01-26.pdf#page=14), [CDC, FluVaxView, doses distributed and adult coverage](https://www.cdc.gov/fluvaxview/dashboard/), [Moderna, September 2026 Form 10-Q, Notes 3–5 and MD&A, Revenue](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Novavax, September 2026 Form 10-Q, MD&A, Commercial Products and Revenue](https://www.sec.gov/Archives/edgar/data/1000694/000100069426000022/nvax-20260930.htm)

**Oncology volumes, price and presentation, A/B.** The modeled reachable pool is **38,160 worldwide melanoma patients**. The inputs are 112,000 U.S. incident cases from SEER, an 18% assumed eligible share, and 18,000 assumed eligible patients in other markets. A’s additional indication pool is **about 180,000 worldwide**, using 229,410 U.S. lung and bronchus cases, a 45% localized or regional share, a 60% judgment filter for the reachable treatment population within those stages, and 118,000 patients in other markets. SEER stage summaries differ from trial eligibility and the ex-U.S. inputs are judgments. Annual treated melanoma patients in thousands from P1–P10 are **0.48, 4.5, 8, 11, 13, 14, 14.5, 14.8, 15.1, 15.4** in A and **0.48, 4.5, 8, 10, 11.5, 12.2, 12.6, 12.7, 12.8, 12.9** in B. A adds **0, 0, 0, 4, 16, 34, 53, 68, 74, 76** thousand patients in other cancers. The late FY2027 ramp assumes only 600 melanoma patients and a 20% share in December. The global net course price starts at $128,000, then falls to $120,000 A or $118,000 B. Merck’s September 2026 U.S. Keytruda WAC was $25,034.88 per six-week course unit, or $225,313.92 at the trial maximum of nine units. That is a benchmark for treatment spending. Intismeran is an add-on with uncertain coverage, international discounts and comparable-treatment competition, which support the lower modeled net price. The alliance generally shares costs and profit equally, subject to exceptions. The model applies that 50% share once to treatment revenue and forecasts Moderna’s portion of COGS and expenses. [NCI SEER, melanoma incidence and stage distribution](https://seer.cancer.gov/statfacts/html/melan.html), [NCI SEER, lung and bronchus incidence and stage distribution](https://seer.cancer.gov/statfacts/html/lungb.html), [Merck, KEYTRUDA cost disclosure, September 2026 list price](https://www.keytruda.com/financial-support/), [Merck and Moderna, INTerpath-001, About the Trial](https://www.merck.com/news/merck-and-moderna-will-present-results-from-landmark-phase-3-interpath-001-trial-for-intismeran-autogene-plus-keytruda-pembrolizumab-at-esmo-2026-presidential-symposium/), [Moderna, September 2026 Form 10-Q, Note 5, Merck collaboration](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm)

**Operating costs, A–D.** FY2025 COGS was $868 million on $1,818 million of product sales and included inventory write-downs and idle capacity. In Q3 2026 COGS was 24% of product plus readiness revenue. A–C blend those observations with a **35% FY2027 respiratory cost ratio**, improving to roughly 31.5–32.0% as utilization rises and finishing at 34% in A/B and 33% in C. D begins at 40%, rises to 54% during the exit and finishes at 43%, reflecting a smaller, partner-led mix. A’s oncology COGS starts at 49% of its economic revenue, improves to 32% at scale and ends at 38%. B begins at 50% and ends at 46%, with less throughput and more fixed cost per patient. These are judgments. Moderna’s operating expenses already include reductions for reimbursement and funding. Model R&D falls as vaccine studies finish and, in B–D, as work without a viable market is pruned. SG&A tracks launch activity, site support and the remaining footprint. The model retains ongoing royalties, inventory losses and postmarketing costs within COGS and R&D. Reported R&D, SG&A, COGS and SBC are built into the schedules. The memo SBC line never enters owner cash add-backs. The P1–P10 EBIT margins are:

| ID | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | −73.7% | −47.7% | −41.8% | −26.9% | −7.3% | 11.2% | 23.9% | 29.8% | 26.8% | 23.9% |
| B | −73.7% | −36.6% | −17.3% | −2.0% | 7.4% | 13.4% | 17.4% | 18.7% | 16.8% | 15.3% |
| C | −72.0% | −34.6% | −13.3% | 1.9% | 10.9% | 17.2% | 20.0% | 21.3% | 19.4% | 18.7% |
| D | −79.3% | −62.2% | −49.6% | −29.9% | −16.7% | −3.6% | 6.3% | 14.8% | 14.5% | 13.8% |

The margin assumptions use Moderna’s cost structure, its disclosed reductions, and the support and supply burden for each product mix. The oncology comparable establishes a continuing patient-service cost, with no inference of the same margin. [Moderna, FY2025 Form 10-K, Item 7, Cost of Sales and R&D, and Note 5, Blackstone](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), [Moderna, September 2026 Form 10-Q, Note 5 and MD&A, Cost of Sales and R&D](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Gilead, FY2025 Form 10-K, Item 1A, patient logistics and third-party vendors](https://www.sec.gov/Archives/edgar/data/882095/000088209526000006/gild-20251231.htm)

**Reinvestment, A–D.** FY2023–FY2025 cash PP&E was $707 million, $1,051 million and $192 million. Trailing capex and D&A were $185 million and $257 million. A increases capex in stages as additional indications earn approval and capacity is installed. B’s melanoma-focused footprint and C’s vaccine program require much smaller budgets. D retains only the remaining supply capability and includes asset sales at carrying value for $200 million in P3 and $150 million in P4. Novavax’s $200 million facility sale is an order-of-magnitude check. No recurring cash acquisitions or bought intangibles are assumed. A–C respiratory WC as a share of revenue is **−19.5%, −19%, −18.5%, −18%, −18%, −18%, −18%, −17%, −16%, −15.5%**, plus **11% of oncology revenue** in A/B for patient-level production and receivables. D moves from **−16% to +4%** as government advances and accruals unwind. All ratios target the same end-November seasonal point. Mature capex is derived from P11’s required reinvestment and the P10 D&A and WC ratios. This gives P10 capex of **$947 million, $340 million, $283 million and $70 million**, respectively. [Moderna, FY2025 Form 10-K, statement of cash flows and Note 10](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), [Moderna, September 2026 Form 10-Q, statements of cash flows and MD&A, Liquidity](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Moderna, November 18 Jefferies discussion, staged Marlborough capacity](https://stockanalysis.com/stocks/mrna/transcripts/799321-jefferies-global-healthcare-conference/), [Novavax, December 2024 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1000694/000110465924132569/tm2432218d1_8k.htm)

**Taxes, A–D.** FY2025 had a $2,768 million pretax loss, $54 million tax expense and $26 million cash taxes. FY2024 cash taxes were $197 million despite a consolidated loss. The model uses a foreign cash-tax floor of **0.9% of revenue, at least $8 million**, an **80% U.S. earnings share**, the statutory **21% federal rate**, and judgment rates of **4% state and 25% foreign**. Federal NOLs were $4,100 million at FY2025 and become an estimated **$6,128 million** at the valuation date after allocating 80% of the reported and stub-period pretax losses to the U.S. Federal NOLs offset up to 80% of applicable taxable income. State use is restricted to a modeled $990 million of the reported $3,300 million, at a 50% annual offset. The credit inputs are $111 million federal and $52 million state, the latter a haircut to the reported $208 million. Credit use is limited to a quarter of the calculated tax in P1–P3. A–D remain unprofitable on that measure during the credit window, so no credit value is realized. The model uses the full normalized 25% rate at P11 and assigns no separate terminal value to unused NOLs, given the uncertainty around jurisdiction, future deductibility and realization. Modeled P10 federal balances remain **$6,199 million A, $7,913 million B, $7,582 million C and $10,283 million D**. Those balances include modeled future losses and are larger than the filed carryforward. Continued use beyond P10 could raise value. [Moderna, FY2025 Form 10-K, cash flow statement and Note 14, Income Taxes](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm), [Moderna, September 2026 Form 10-Q, Note 14](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [U.S. Code, 26 USC §11, federal corporate rate](https://uscode.house.gov/us/usc/119-124/t26/s11/), [U.S. Code, 26 USC §172, NOL limit](https://uscode.house.gov/us/usc/119-118/t26/s172/)

**Debt and owner cash flow, A–D.** The $600 million term loan and any draws start at **8.48%**, derived from September’s 9.23% and the amended 75 bp reduction at the same reference rate. The $3 billion notes have a zero regular coupon. The model refinances at the documented November 2031 and March 2032 maturities using judgment rates of **6.50%, 7.50%, 8.25% and 9.50%** for A–D. P6 charges nine months of note replacement interest. In D the owner-funded $2,500 million repayment limits the new note financing to $500 million and total refinanced debt to $1,100 million. The still-outstanding $21 million finance lease principal is repaid in P1. Opening principal determines interest, and any period-end draw starts accruing in the next period. Gross incremental draws in A–C are **$97.83 million, $93.86 million and $78.58 million**, using the smaller of `L ×` positive net investment and remaining facility access in the first two full periods. Those amounts fit within the first $400 million tranche. D draws zero because it is shrinking and the secured terms are expensive. The Nov. 24, 2029 draw expiry precedes the third year-end. Refinancing amounts and rates are judgments, and no lender commitment supports new debt after expiry. Shares remain constant and the convertible is modeled as a debt claim, consistent with the research share basis. Negative owner cash flows are discounted at the same rate as other cash flows and imply owner contributions without issuing shares. [Moderna, September 2026 Form 10-Q, Notes 10–11 and 15](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Moderna, November 16 Form 8-K, Items 1.01 and 2.03](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000208/mrna-20261109.htm)

**Contingent claims and sensitivities.** For A–D, the $1,300 million Arbutus/Genevant maximum is modeled as a P1 expected payment of **$650 million**, using a 50% judgment given the unresolved appeal. This gives **$593.336 million** present value, outside normalized operations. The $950 million previously paid is already in opening cash. The base case assigns no separate quantified claim for outstanding cases with unestablished damages. E assumes the adverse claim in its creditor waterfall. The rate sensitivity changes both `r` and `R` because every case has `R = r`. The no-new-borrowing sensitivity removes incremental draws and preserves replacement financing and scheduled repayments. The held-ratio sensitivity freezes P8 operating margin, capex/revenue, D&A/revenue and closing WC/revenue through P10 and uses the frozen margin and operating ratios in the terminal calculation, with terminal investment still set by `g/R`. The P8 ratios in that order are **29.84%, 10.01%, 5.65%, −0.07% A**; **18.75%, 6.65%, 5.81%, −11.75% B**; **21.28%, 6.93%, 5.28%, −17.00% C**; and **14.84%, 6.63%, 6.20%, 3.50% D**. D rises with the higher discount rate because its large early cash calls dominate its small positive terminal value. [Moderna, September 2026 Form 10-Q, Note 12, Commitments and Contingencies](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm), [Arbutus, September 2026 Form 10-Q, Legal Proceedings, Moderna settlement](https://www.sec.gov/Archives/edgar/data/1447028/000144702826000064/abus-20260930.htm), [U.S. Court of Appeals for the Federal Circuit, appeal 26-1581, November 5 oral argument](https://www.cafc.uscourts.gov/11-05-2026-2026-1581-arbutus-biopharma-corporation-v-moderna-inc-audio-uploaded/)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| A | 23.90% | Broad oncology throughput and shared infrastructure, with lower net course price and higher delivery costs after P8. | None | 9.55% | None |
| B | 15.33% | Melanoma contribution and lower development spending, with limited scale and competition in adjuvant care. | None | 9.55% | None |
| C | 18.68% | Recurring contract volume and improved vaccine utilization on a smaller research and sales base. | None | 9.55% | None |
| D | 13.77% | Reduced fixed costs, partner-led distribution and license income after facility exits. | None | 9.55% | None |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $24.25 | $18.86 | $21.17 | $26.00 |
| B | $12.86 | $12.14 | $12.42 | $13.88 |
| C | $13.65 | $13.04 | $13.29 | $14.25 |
| D | $2.71 | $3.49 | $3.11 | $3.22 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Multi-Tumor Oncology | 0.25 | $21.22 |
| B | Melanoma Franchise | 0.45 | $12.47 |
| C | Contracted Vaccines | 0.20 | $13.32 |
| D | Vaccine Retrenchment | 0.07 | $3.11 |
| E | Creditor Restructuring | 0.03 | $0.00 |
| **Total** | **Probability-weighted value** | **1.00** | **$13.80** |