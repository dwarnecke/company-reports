# Bunge Global SA investigation tables

Valuation date 2026-12-16, read from PowerShell. NYSE BG, direct registered share, $0.01 par, USD consolidated statements. Point-in-time diluted proxy 193,902,983 registered shares. Source dates for all web records here are 2026-12-16.

Financials in USD millions. Fiscal-year figures are filed except operating income, working-capital investment and CFO less capex. TTM is derived as FY25 + 9M26 − 9M25.

| Line | TTM Sep. 2026 | FY 2025 | FY 2024 | FY 2023 |
|---|---:|---:|---:|---:|
| Net sales | 93,468 | 70,329 | 53,108 | 59,540 |
| Gross profit | 4,790 | 3,409 | 3,393 | 4,845 |
| SG&A expense | 2,379 | 2,113 | 1,776 | 1,715 |
| Operating income, gross profit less SG&A | 2,411 | 1,296 | 1,617 | 3,130 |
| Bunge Total EBIT | 2,175 | 1,533 | 1,792 | 3,333 |
| Consolidated net income | 1,217 | 843 | 1,188 | 2,337 |
| Net income attributable to Bunge | 1,159 | 816 | 1,137 | 2,243 |
| D&A including depletion | 968 | 703 | 468 | 451 |
| Cash capex | 1,701 | 1,723 | 1,376 | 1,122 |
| Operating working-capital investment | 3,918 | 1,131 | (21) | (747) |
| SBC expense | 89 | 73 | 65 | 69 |
| Expensed R&D, included above | Undisclosed | 28 | 30 | 35 |
| Business acquisitions, net cash paid | 190 | 4,201 | 0 | 0 |
| Affiliate investment payments | 59 | 72 | 61 | 136 |
| Other investment payments | 1,679 | 2,995 | 1,285 | 69 |
| Other investment proceeds | 3,112 | 2,753 | 887 | 49 |
| CFO | (955) | 844 | 1,900 | 3,308 |
| CFO less cash capex | (2,656) | (879) | 524 | 2,186 |

Sources: Bunge FY2025 Form 10-K, consolidated statements, Notes 2 and 26, and Bunge Q3 2026 Form 10-Q, cover, Part I Item 1, Notes 2, 18–19. Working capital includes cash movements in trade receivables, inventories, supplier and sales advances, payables/accruals and margin deposits. See 01-research-financials.ps1 for inputs. [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1996862/000162828026024590/annualreport_bg-12312025x.htm) · [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm)

| FY | Sales | Operating income | Consolidated net income | D&A | Capex | Working capital | SBC | Acquisitions | Affiliate payments | Other investment payments | CFO |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2014 | 57,161 | 930 | 517 | 607 | 839 | (291) | 49 | 39 | 57 | 196 | 1,399 |
| 2015 | 43,455 | 1,258 | 790 | 545 | 649 | 407 | 46 | 347 | 167 | 235 | 610 |
| 2016 | 42,679 | 1,124 | 767 | 547 | 784 | (433) | 44 | 34 | 40 | 553 | 1,904 |
| 2017 | 45,794 | 319 | 174 | 609 | 662 | (193) | 29 | 369 | 126 | 944 | 1,006 |
| 2018 | 45,743 | 843 | 287 | 622 | 493 | 924 | 46 | 981 | 4 | 1,184 | (1,264) |
| 2019 | 41,140 | (809) | (1,291) | 548 | 524 | 230 | 39 | 0 | 39 | 393 | (808) |
| 2020 | 41,404 | 1,427 | 1,165 | 435 | 365 | 3,073 | 71 | 0 | 14 | 337 | (3,536) |
| 2021 | 59,152 | 2,129 | 2,167 | 424 | 399 | (38) | 61 | 0 | 46 | 308 | (2,894) |
| 2022 | 67,232 | 2,313 | 1,678 | 408 | 555 | 489 | 65 | 0 | 55 | 321 | (5,549) |

Sources: Bunge 2016, 2017, 2020 and 2023 annual reports, consolidated income and cash-flow statements. Historical CFO includes the changing classification of securitized receivable cash flows. [2016](https://investors.bunge.com/~/media/Files/B/Bunge-IR/documents/financial-information/annual-reports/2016ar.pdf) · [2017](https://www.sec.gov/Archives/edgar/data/1144519/000114451918000008/bg-12312017x10k.htm) · [2020](https://www.sec.gov/Archives/edgar/data/1144519/000114451921000006/bg-20201231.htm) · [2023](https://www.sec.gov/Archives/edgar/data/1996862/000199686224000090/annualreport_bg-12312023x.htm)

| Segment | What it sells and how it earns | FY25 revenue | FY24 revenue | FY25 segment EBIT |
|---|---|---:|---:|---:|
| Soybean Processing and Refining | Soy meal, crude and refined oil, beans and selected biofuel/fertilizer. Earns processing and refining spreads and origination/basis margins. | 36,313 | 31,930 | 1,225 |
| Softseed Processing and Refining | Canola/rapeseed and sunflower meal and oils, seed marketing and biodiesel. Earns regional processing and refining spreads. | 11,252 | 6,951 | 521 |
| Other Oilseeds Processing and Refining | Filed FY25 name, now Tropical Oils and Specialty Ingredients. Tropical oils and fats, specialty ingredients, proteins and lecithin. | 4,633 | 4,151 | 118 |
| Grain Merchandising and Milling | Corn, wheat, barley, cotton, pulses, sugar, flour, ocean freight and related services. Earns delivered basis, freight, storage and milling spreads. | 18,128 | 10,073 | 465 |
| Corporate and Other | Unallocated overhead, integration, captive insurance, securitization and portfolio costs. | 3 | 3 | (796) |

Source: Bunge FY2025 Form 10-K, Item 7 and Note 26, and Q3 2026 Form 10-Q, Note 19. Filed EBIT includes affiliate, currency and other items and removes minority EBIT.

| Downturn | Industry revenue, peak to trough | Prices and volumes | Capacity, inventories and capex | Bunge operating margin at peak and trough, and cycle average | Years to recover |
|---|---|---|---|---|---|
| 2022/23–2024/25 | U.S. soy crush products proxy $40.84bn to $31.46bn, −23.0%. ADM Ag Services & Oilseeds FY22 $79.56bn to FY25 $61.57bn, −22.6%. | U.S. beans $14.20→$10.00/bu, oil 65.26→47.59¢/lb, meal $451.91→$300.33/short ton, crush 2.212→2.445bn bu. | Maximum run rate ~6.5→7.2m bu/day, utilization proxy 93→92→93%. Soy and oil stocks rose 264→325m bu and 1.61→1.75bn lb. Bunge capex $555m→$1.72bn. | FY22 3.44% or 5.26% at FY23 margin peak, FY24 3.04%, FY25 1.84%, FY22–25 mean 3.40%. | Two years down. 2025/26 $39.95bn, forecast 2026/27 $44.65bn. Two years from trough if delivered. |
| 2017/18–2018/19 sales trough, 2019/20 spread trough | U.S. proxy $24.13bn→$21.89bn, −9.3%. ADM comparable segment revenue fell about 2% in FY19. | Oil 30.04→28.26¢/lb, meal $345.02→$308.28/st, crush 2.055→2.092bn bu. Exports 2.134→1.748bn bu. | Beans 438→909m bu, 523m following year in December 2020 vintage. Oil stocks 2.00→1.78bn lb. Bunge capex $493m→$524m→$365m in FY18–20. Comparable industry utilization/capex unavailable. | FY18 1.84%, FY19 −1.97%, FY18–20 mean 1.11%. FY19 excluding sugar charge 1.74%. | One year down, two from trough to 2020/21 industry proxy recovery. Bunge sales exceeded FY18 in FY21. |
| 2013/14–2015/16 | U.S. proxy $27.62bn→$21.05bn, −23.8%. ADM comparable oilseeds segment $30.93bn→$22.15bn, including business-mix changes. | Beans $13.00→$8.95/bu, oil 38.2→29.86¢/lb, meal $489.94→$324.56/st, crush 1.734→1.886bn bu. | U.S. bean stocks 92→197m bu. Bunge capex $839m→$784m. Comparable industry utilization/capex unavailable. | FY14 1.63%, FY16 2.63%, FY14–16 mean 2.39%. ADM oilseed margin fell from about 4.7% to 3.9%. | Two years down. Industry reached the earlier level by 2020/21 on December 2020 USDA estimates. Bunge regained FY14 sales in FY21. |

Sources are USDA WASDE U.S. Soybeans and Products Supply and Use in [January 2017](https://esmis.nal.usda.gov/sites/default/release-files/3t945q76s/fb494882m/5138jf292/wasde-01-12-2017.pdf#page=15), [April 2020](https://esmis.nal.usda.gov/sites/default/release-files/3t945q76s/q237jb60d/8910kc45j/latest.pdf#page=15), [December 2020](https://downloads.usda.library.cornell.edu/usda-esmis/files/3t945q76s/ft849g262/c247fj49w/latest.pdf#page=15), [January 2025](https://www.usda.gov/oce/commodity/wasde/wasde0125.pdf#page=15), and [December 2026](https://www.usda.gov/oce/commodity/wasde/wasde1226.pdf#page=15). Also USDA [2016 Agricultural Outlook Forum, Tables 6–8](https://www.usda.gov/sites/default/files/documents/GO_AOF2016_FINAL.pdf#page=15), and [July 2025 Oil Crops Outlook, Figure 2](https://ers.usda.gov/sites/default/files/_laserfiche/outlooks/112916/OCS-25g.pdf#page=4). See 01-research-cycles.ps1.

| Segment | How to build revenue | Costs to build the margin from | What drives capital | Operating accounting |
|---|---|---|---|---|
| Soy | Crush tonnes × physical yields × regional realized prices. Add third-party bean tonnes × delivered price and external refining and fuel volumes. | Bean basis, net oil and meal value, freight, variable conversion, plant fixed expense and overhead. | Throughput, maintenance and expansions, crop inventory days, receivables, supplier financing and margin cash. | Commodity contracts and inventory/derivatives require matched timing and intersegment eliminations. |
| Softseed | Split canola/rapeseed and sunflower by region, yield and end market. | Crop availability, regional basis, refining spreads and utilization. | Crush/refinery capacity, seasonal inventories, port and rail. | Disentangle recurring disruption, insurance recovery, financing FX and NCI. |
| Tropical/specialty | Oil and ingredient tonnes × grade/mix price. | Crude oils, hydrogenation/fractionation and plant costs, customer mix and overhead. | Refinery, processing and qualification capex, oil inventory and receivables. | Majority-controlled JVs enter consolidated operations and equity stakes enter separately. |
| Grain | Delivered tonnes by origin, destination and crop × price. Add milling and external freight/services. | Origin-to-destination net basis, carry, freight, storage, shrink, credit and hedge execution. | Elevators, terminals, mills, leases and seasonal inventories/working capital. | Keep recurring commercial finance, exclude funding FX; model receivable sales consistently. |
| Corporate | Immaterial third-party sales. | Recurring overhead, insurance and SBC. Isolate transaction costs and disposals. | Central systems, taxes, seasonal facilities and investments. | Choose consistent lease and minority-interest treatment. |

| Item | Segment | Bucket | Benefit | Barrier and challenge | End condition | Durability class |
|---|---|---|---|---|---|---|
| M1 Co-located crush and export sites | Soy, softseed, grain on selected corridors | Scarce resources and know-how | Fewer transfers and lower unit logistics cost | Renova combines riverfront access, crushing, storage and power. Large peers can match across some corridors. A rival needs sites, transport links, permits and reliable origin volumes on the same catchment. | Durable loss of site access, route impairment or comparable competing capacity capturing the traffic | Structural |
| M2 Cross-origin routing | Soy, softseed and grain | Cost and scale | Routes cargo and plant loads across origins, avoids some freight and quality costs | Owned and contracted capacity across harvest calendars is slow for smaller firms to replicate. ADM, Cargill, LDC and COFCO match broad scale. Only incremental economics on evidenced routes qualify. | Commercial restrictions, persistent bottlenecks or alternative corridors erase savings | Outcome-dependent |
