# Corteva, Inc. (NYSE: CTVA) | Refutation

The largest error was the starting manufacturing cost. The model used Corteva’s November earnings guidance for the final 12 days of 2026, but its regular unit costs implied a full-year manufacturing bill about $155 million higher than the same guidance and the filed nine-month results supported. Correcting that raises weighted value by **$2.1530 per share** on the printed-value basis. The review also found an omitted supplier prepayment and government bonds, corrected the treatment of pensions and receivables, and added a distinct outcome for precision spraying.

The valuation date remains **December 19, 2026**. Refutation sources were retrieved December 20, 2026 U.S. Central time. The discount rate is **9.60%** and diluted shares are **668.523 million**. Corrected excess assets are **$1,180 million** and the debt share of invested capital is **7.9487%**. Amounts below are in USD millions except rates and per-share values. S denotes sourced, D derived and J judgment. I found no verified development after the valuation cutoff that changes an outcome. The public Seventh Circuit docket available for this review ends December 9. The JPML hearing listing establishes that the motion was scheduled and leaves its disposition unverified here. [Treasury December 18 par curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612) · [Damodaran December 1 implied ERP, adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Corteva September 10-Q, cover](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000035/ctva-20260930.htm) · [Seventh Circuit docket, entries 40 and 73–75](https://dockets.justia.com/docket/circuit-courts/ca7/26-3075) · [JPML Doc. 4685](https://www.jpml.uscourts.gov/sites/jpml/files/First%20Amendment%20to%20Hearing%20Session%20Order%20Filed_December%202026.pdf)

## Evidence and working

### Operating rebuild

I wrote the upside and downside failure stories before opening new sources, then built an independent forecast before reading outside valuations. The independent model starts with the standalone nine-month sales, cash expenses and EBITDA bridge. It projects volume, net pricing, factory and selling costs, research, stock compensation, depreciation, credit and inventory, capital spending, and the payout claims. It discounts independently generated cash flows and separately values the E recovery. The independent P1 estimate for A was **$7,376 sales, $1,079 EBITDA and $490 normalized net income**. Its P5 and P10 sales across all going concerns are within 6.1% of their rough sizes. The final model retains the prior product drivers except where the evidence below changes them. [Independent PowerShell rebuild](C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261220T034641Z-7779/workings/03-refute-independent.ps1)

The filed inputs for F1 are nine-month standalone sales of $5,357, adjusted EBITDA of $943, SG&A of $1,011, and R&D of $346. Their residual is $3,057 of effective cash manufacturing cost D, including the aggregate reconciliation difference that cannot be assigned to individual products. Adding $1,289.4 from the Q4 guidance bridge gives **$4,346.4**, versus **$4,500.9** implicit in the prior cost base. Holding fixed plant cost at $695 scales the prior variable-cost vector to **95.9400%**. The corrected A P1 EBITDA is **$1,076**, about 3.3% below the FY26 guidance midpoint. The old forecast was about 17% below it. The Q4 reset still matters. The model carries forward weaker acetochlor and Brazil pricing and keeps the estimated Q4 EBITDA of $169.5, versus $222 in Q3. The company expected some improvement after channel inventories cleared and had yet to give quantitative FY27 guidance. [Corteva November pro forma, p. 6](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/newcorteva-q32026proformaf.htm) · [November web charts, p. 2](https://investors.corteva.com/static-files/5b5cc8f1-e040-46c4-a158-50c95dac72ce#page=2) · [November earnings call, pp. 10 and 14–15](https://investors.corteva.com/static-files/bcc3844c-597f-40a0-836f-b915a3b1dbd3#page=14)

The corrected balance starts at $4,262 of operating working capital, $1,729 of PP&E, $944.1 of identifiable intangibles and $200 of supplier prepayment. September invested capital for the debt ratio is $12,631, or the prior $12,489 less $58 of legacy receivables plus the $200 prepaid operating asset. The intangible roll corrects the elapsed portion of the filed $39 Q4 amortization estimate and charges half a year of amortization at each end of new rights’ nine-year useful life. The pension deduction is **$571.5** after the modeled tax benefit. It uses $789 noncurrent, $107 as the latest audited proxy for retained current benefits, $16 transferred in the spin and a provisional $150 trust offset. A current post-spin liability and trust allocation schedule would improve that estimate. [Corteva September interim carve-out, notes 6, 10 and 12](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm) · [FY25 carve-out, note 15, amounts recognized](https://www.sec.gov/Archives/edgar/data/30554/000175567226000028/newcorteva-fy23xfy25carvex.htm) · [November separation pro forma, p. 3 and note 2(e)](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/newcorteva-q32026proformaf.htm)

The revised P5 to P6 margin decline remains **4.22–4.73 percentage points** across the going concerns, alongside the 13% sales decline. P10 growth is 2.15–2.77%, close to the 2.25% terminal rate. Research’s M1 registration data protection has product-specific terms and competing registered chemistries. M2 protects Enlist’s existing use through its current label, with renewal risk in C and acreage switching in G. M3 protects covered Vylor purchases through the initial term, with the first repricing or material rebid in F. Those barriers support sales and margins during their applicable terms. The evidence still supports setting terminal \(R=r\), against **7.0% historical FY25 ROIC** and corrected P10 operating ROIC of **5.22–9.30%**. Terminal reinvestment is 23.4375% of NOPAT. After the cost correction, that rule requires $28–44 more per year than simply scaling the last explicit operating ratios. The terminal schedule charges the full amount for continued registrations, sourcing and market access, whose individual future costs are undisclosed. [EPA registration data protection, Chapter 10](https://www.epa.gov/pesticide-registration/pesticide-registration-manual-chapter-10-data-compensation-requirements) · [EPA Enlist Duo stamped label, p. 1](https://www3.epa.gov/pesticides/chem_search/ppls/062719-00649-20220111.pdf) · [Vylor supply contract, §§2.5–2.7 and 9.1](https://www.sec.gov/Archives/edgar/data/1755672/000119312526414490/ck0001755672-ex10_5.htm) · [Audited FY25 carve-out, pp. 5 and 7](https://www.sec.gov/Archives/edgar/data/30554/000175567226000028/newcorteva-fy23xfy25carvex.htm)

### H. Precision Substitution

**Operating path.** Targeted application spreads through both factory-equipped and retrofitted sprayers in Corteva’s core markets. Farmers buy less herbicide per treated acre while the crop, seed platform and product approvals remain in use. Corteva protects some sales with formulation and field support, withdraws capacity as volumes move, and goes through the common downturn. The conditional net herbicide revenue loss before the cycle overlay reaches $160 in P5 and $510 in P10. A scale check for P10 is 300 million annual targeted treatment-pass equivalents × $10 of avoided manufacturer-level chemistry per pass × 17% Corteva exposure, all J. That implies rapid diffusion from a small base. Deere disclosed about 12 million global acres using See & Spray in 2026 and average herbicide savings above 50% on those acres. AGCO independently sells a retrofit alternative, and Iowa State found lower chemical use in a field trial. Pass counts, multiple treatments per acre, growing conditions, operating fees and broadcast residual applications limit extrapolation. [Deere Q4 2026 transcript, p. 11](https://s22.q4cdn.com/253594569/files/content_files/DE-4Q26-Transcript.pdf#page=11) · [AGCO 2025 Impact Report, p. 17](https://www.agcocorp.com/content/dam/public/agco-corp-v2/en/annual-report/annual-report-2025/documents/AGCO%202025%20Sustainability%20Impact%20Report.PDF.pdf#page=18) · [Iowa State Extension field trial, table 1 and conclusion](https://crops.extension.iastate.edu/cropnews/2024/08/precision-spraying-technology)

**Resolved by.** Observable multi-vendor acreage and repeat use in North and South America, alongside sustained declines in herbicide purchases per treated acre, by 2031–34. The rough P5 and P10 sizes are $8,440 and $9,590 J. H receives 0.05 from A, conditional on adoption fast enough to change the economics. Priority when triggers overlap is **E → D → C → F → G → H → B → A**. Ordinary adoption remains part of the shared trend.

### Outside views

| Outside case | Basis aligned to this run | Primary-source test |
|---|---|---|
| **Morningstar, $20 on October 1** | Post-spin CTVA and a long-term fair-value estimate from a named analyst. Its public note gives the narrower moat and product-replacement thesis. The underlying cash-flow basis, explicit horizon, diluted shares and discount rate are unavailable in public text. The November 12 public update says valuation was reduced after the Brazil guidance cut, with the revised amount unavailable there. [October note](https://www.morningstar.com/company-reports/1501555-corteva-our-fair-value-estimate-is-20-following-vylor-seeds-spinoff) · [November update](https://www.morningstar.com/stocks/xnys/ctva/analysis) | New products and recurring research spending are supported. B captures the case for successful launches and sustained margin improvement. The public evidence on contract terms, product exclusivity and rival substitutes gives insufficient support for a higher terminal capital return. [Corteva Investor Day, pp. 7 and 19–22](https://investors.corteva.com/static-files/34abfc24-2f7d-4c78-b94b-fb264067f41d#page=20) |
| **FactorsToday, $6.72–$9.23 cash cases and $12.60 recovery multiple** | November 13 AI-authored public research with visible inputs. The cash cases use five years of unlevered cash through FY31, an FY26 year-end anchor, 670 million shares, 11% discount and 2% growth. It then deducts preferred, pension and a legacy allowance and adds net financial cash. The $12.60 case is 7.5× $1.25 billion EBITDA with claim adjustments. Repricing the published cash paths at this run’s date, 9.60%, 2.25% and share count gives **$8.54–$11.58**, retaining its five-year horizon, unlevered cash and equity bridge. That is a diagnostic. [FactorsToday, valuation and embedded expectations sections](https://www.factorstoday.com/research/CTVA) | Historical conversion was indeed weak. The $267 illustrative extra absorption in its stronger early cash case has no recurring expense reconciliation. The filings identify $200 of prepaid product within the recent cash strain. The remaining timing and cost differences deserve uncertainty, especially receivable collections, taxes and program cash. Corteva’s 16–18% FY26 adjusted base tax rate and $25–30 net interest are a different earnings basis from normalized cash tax and gross borrowing cost. [Corteva interim carve-out, cash-flow statement p. 6](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm) · [Corteva Q3 presentation, slide 17](https://investors.corteva.com/static-files/7b2a061d-8a72-4b08-993d-77e6efadf1a3#page=17) · [FMC Q3 10-Q, note 3](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm) |
| **DeepValues, $31.91 headline, and SageNoodle, $72.96** | DeepValues’ November 10 AI report uses $1.17 billion of starting owner earnings, 10% in its average DCF and 2.5% perpetual growth. The publicly displayed results vary across methods and the headline schedule and denominator are incomplete. Its financial snapshot is the old Q2 group. SageNoodle’s September 29 blog uses 48× $1.52 of trailing EPS for the pre-spin group, with no cash-flow horizon or rate. [DeepValues, snapshot and intrinsic value sections](https://research.deepvalues.ai/company/ctva/2026-11-10-en/) · [SageNoodle, pre-split valuation](https://sagenoodle.com/research/corteva-stock-ftc-settlement-and-vylor-separation) | Both combine Seed economics with Crop Protection. The October filing confirms that Vylor common shares were distributed and trade separately. Changing their dates or denominators would still leave the cash-flow perimeter wrong. [Corteva completion 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1755672/000119312526414490/ck0001755672-20260929.htm) |
| **December 18 sell-side spread, J.P. Morgan $14 and Citi $8.50** | Target summaries are post-spin and close to the cutoff. The public data show the revised targets and ratings. Full cash flows, share counts, forecast horizons and risk adjustments for those notes were unavailable. I found no publicly inspectable investor letter or specialist short report with a stronger, standalone quantified case. [Stock Analysis, latest forecasts and source notes](https://stockanalysis.com/stocks/ctva/forecast/) | The public guidance and costs substantiate a range of recovery paths. Neither target identifies an additional operating cause or determines a model input. [Corteva November 8-K, exhibit 99.1](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/a3q_2026xearningsxnewsxr.htm) |

## Corrected schedules

P1 ends December 19, 2027 and P10 ends December 19, 2036. **Cash costs** are COGS / SG&A / R&D / SBC. **Investment** is capex / change in operating WC / other investment / net investment / net borrowing. **Operating balances** are WC / PP&E / identifiable intangibles / closing financial debt / operating common capital. Goodwill $5,152, affiliates $69, operating cash $375 and preferred capital $239 continue as separate fixed balances. The prepaid product balance added to operating capital is $200 in P1–3, then $160/$100/$40/$0 in P4–7. Its reduction enters other investment. The closing balance sheets reconcile at full precision. **Cash** is finite outflow / owner cash after finite outflow / present value. Product-level and individual working-capital account schedules are available in the calculation file output. [Corrected schedules](C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261220T034641Z-7779/workings/03-refute-04-corrected-schedules.md)

### A. Portfolio Renewal

| P | Sales | Cash costs | D&A / EBIT | Interest / tax / NI | Investment | Operating balances | Cash |
|---:|---:|---|---|---|---|---|---|
| 1 | 7394 | 4456/1337/481/44 | 349/727 | 59/170/488 | 208/65/44/−32/−3 | 4327/1741/835/1001/11458 | 235/282/258 |
| 2 | 7726 | 4576/1386/502/46 | 340/875 | 59/211/596 | 224/114/46/44/4 | 4441/1760/746/1005/11499 | 130/426/354 |
| 3 | 8037 | 4702/1432/522/48 | 331/1002 | 59/240/693 | 241/39/48/−2/0 | 4480/1788/676/1005/11497 | 90/605/459 |
| 4 | 8295 | 4812/1473/539/50 | 335/1087 | 59/262/756 | 249/34/10/−43/−3 | 4514/1817/611/1001/11458 | 60/735/509 |
| 5 | 8563 | 4925/1515/557/51 | 347/1168 | 59/289/811 | 248/57/−9/−50/−4 | 4571/1839/542/997/11412 | 50/808/511 |
| 6 | 7450 | 4526/1406/484/45 | 304/685 | 58/163/454 | 194/90/−15/−36/−3 | 4660/1835/481/995/11379 | 35/452/261 |
| 7 | 8442 | 4942/1528/549/51 | 323/1050 | 58/258/724 | 220/111/11/18/1 | 4771/1831/432/996/11395 | 30/678/357 |
| 8 | 9061 | 5195/1609/589/54 | 340/1274 | 58/316/889 | 245/129/79/113/9 | 4900/1835/412/1005/11499 | 29/756/363 |
| 9 | 9421 | 5355/1662/612/57 | 348/1387 | 59/345/973 | 273/99/117/141/11 | 4999/1859/430/1016/11629 | 27/816/358 |
| 10 | 9650 | 5637/1701/627/58 | 360/1266 | 59/314/883 | 270/198/158/266/21 | 5197/1873/483/1037/11873 | 25/613/245 |

### B. Launch Breakthrough

| P | Sales | Cash costs | D&A / EBIT | Interest / tax / NI | Investment | Operating balances | Cash |
|---:|---:|---|---|---|---|---|---|
| 1 | 7394 | 4427/1337/509/44 | 351/725 | 59/170/486 | 222/55/74/0/0 | 4317/1755/863/1004/11488 | 235/251/229 |
| 2 | 7826 | 4592/1397/540/47 | 348/902 | 59/218/616 | 243/167/78/139/11 | 4484/1790/801/1015/11617 | 130/357/298 |
| 3 | 8367 | 4825/1468/577/50 | 348/1099 | 59/265/764 | 268/157/84/160/13 | 4641/1836/758/1028/11764 | 90/527/400 |
| 4 | 8895 | 5060/1538/614/53 | 364/1267 | 60/309/888 | 285/167/49/137/11 | 4808/1885/719/1039/11890 | 60/702/487 |
| 5 | 9503 | 5329/1617/656/57 | 389/1455 | 61/362/1022 | 295/220/35/161/13 | 5029/1928/676/1052/12038 | 50/823/521 |
| 6 | 8268 | 4888/1495/570/50 | 347/917 | 62/222/623 | 231/91/23/−3/0 | 5119/1940/631/1051/12036 | 35/590/341 |
| 7 | 9711 | 5507/1666/670/58 | 384/1426 | 62/355/1000 | 272/308/57/253/20 | 5427/1955/602/1071/12269 | 30/736/388 |
| 8 | 10568 | 5859/1773/729/63 | 413/1730 | 63/434/1224 | 306/222/146/262/21 | 5649/1981/614/1092/12510 | 29/954/458 |
| 9 | 11131 | 6107/1849/768/67 | 435/1906 | 64/479/1353 | 345/186/196/293/23 | 5836/2031/671/1116/12780 | 27/1057/463 |
| 10 | 11440 | 6453/1897/789/69 | 456/1776 | 65/445/1256 | 343/251/244/382/30 | 6086/2072/762/1146/13131 | 25/879/352 |

### C. Label Retrenchment

| P | Sales | Cash costs | D&A / EBIT | Interest / tax / NI | Investment | Operating balances | Cash |
|---:|---:|---|---|---|---|---|---|
| 1 | 7394 | 4456/1337/495/44 | 350/712 | 59/166/477 | 208/65/52/−25/−2 | 4327/1741/842/1002/11465 | 235/265/242 |
| 2 | 7726 | 4576/1386/518/46 | 341/859 | 59/206/584 | 224/114/54/51/4 | 4441/1760/759/1006/11511 | 130/408/339 |
| 3 | 7737 | 4594/1399/518/46 | 325/854 | 59/210/576 | 232/−105/54/−144/−11 | 4336/1787/694/995/11379 | 90/618/469 |
| 4 | 7695 | 4551/1407/516/46 | 322/854 | 58/210/576 | 231/−120/14/−196/−16 | 4216/1814/630/979/11198 | 60/697/483 |
| 5 | 7753 | 4559/1426/519/47 | 328/874 | 57/220/586 | 225/−46/−6/−155/−12 | 4171/1833/561/967/11056 | 50/678/429 |
| 6 | 6745 | 4194/1329/452/40 | 288/441 | 57/104/271 | 175/87/−13/−39/−3 | 4257/1830/499/964/11020 | 35/272/157 |
| 7 | 7521 | 4513/1427/504/45 | 302/729 | 56/182/481 | 196/31/13/−63/−5 | 4289/1826/449/959/10962 | 30/509/268 |
| 8 | 8036 | 4725/1497/538/48 | 316/912 | 56/231/615 | 217/96/71/68/5 | 4384/1830/417/964/11025 | 29/523/251 |
| 9 | 8301 | 4843/1540/556/50 | 320/993 | 56/253/674 | 241/60/88/70/6 | 4445/1851/406/970/11089 | 27/583/255 |
| 10 | 8480 | 5083/1574/568/51 | 325/879 | 57/222/590 | 237/164/106/182/14 | 4609/1864/411/984/11257 | 25/397/159 |

### D. Binding Settlement

| P | Sales | Cash costs | D&A / EBIT | Interest / tax / NI | Investment | Operating balances | Cash |
|---:|---:|---|---|---|---|---|---|
| 1 | 7394 | 4491/1337/459/44 | 349/713 | 73/163/467 | 193/−4/33/−126/−10 | 4258/1726/825/994/11372 | 1185/−601/−549 |
| 2 | 7701 | 4602/1383/477/46 | 338/854 | 72/201/571 | 208/98/35/3/0 | 4356/1730/726/994/11374 | 680/−112/−93 |
| 3 | 7967 | 4708/1424/494/48 | 326/967 | 72/237/648 | 223/14/36/−53/−4 | 4369/1742/647/990/11325 | 490/207/158 |
| 4 | 8170 | 4793/1459/507/49 | 327/1036 | 72/255/699 | 229/4/−3/−97/−8 | 4374/1754/573/982/11236 | 360/428/297 |
| 5 | 8348 | 4865/1491/518/50 | 335/1090 | 71/275/733 | 225/11/−22/−121/−10 | 4385/1759/497/973/11124 | −250/1095/692 |
| 6 | 7263 | 4471/1386/450/44 | 291/621 | 64/150/397 | 174/182/−27/38/3 | 4566/1740/431/976/11159 | 135/227/131 |
| 7 | 8137 | 4835/1495/504/49 | 306/948 | 64/238/635 | 195/57/−3/−57/−5 | 4623/1720/377/971/11107 | 80/607/320 |
| 8 | 8701 | 5067/1570/539/52 | 318/1154 | 64/294/786 | 218/108/39/46/4 | 4731/1707/329/975/11149 | 29/714/343 |
| 9 | 9021 | 5212/1619/559/54 | 321/1257 | 57/324/866 | 244/82/66/71/6 | 4814/1712/313/980/11215 | 27/774/339 |
| 10 | 9220 | 5473/1655/572/55 | 328/1137 | 57/291/778 | 240/180/136/228/18 | 4994/1707/365/999/11424 | 25/543/217 |

### E. Court Restructuring

| P2 recovery | Amount |
|---|---:|
| Trough sales / EBITDA | 6,433.0 / 808.0 |
| Operating sale value, 6.25× depressed EBITDA | 5,049.8 |
| Excess assets / conditional supplier prepayment recovery | 1,180.0 / 100.0 |
| Financial debt / pension and OPEB / preferred | −1,004.0 / −762.0 / −239.0 |
| PFAS / tax and other / administration | −8,250.0 / −200.0 / −325.0 |
| **Unfloored common residual / present value** | **−4,450.2 / −3,704.8** |
| **Unfloored / floored per share** | **−$5.54 / $0.00** |

The supplier claim realization is a 50% recovery judgment given the contingent refund, security interest and undisclosed transfer terms. The legal amounts are conditional claim allowances, with the district court’s competing solvency evidence covering materially different scopes. For a separate timing check, 3M signed a $7.35 billion nominal personal-injury settlement extending through 2034, with payments contingent on participation and no payment scheduled for 2027. It supports the feasibility of multiyear installments and gives no allocation of claims to the Corteva estate. [FMC credit amendment No. 7, transaction recitals](https://www.sec.gov/Archives/edgar/data/37785/000119312526279416/d123428dex101.htm) · [Indiana district court Doc. 76, pp. 14–15](https://www.govinfo.gov/content/pkg/USCOURTS-insd-1_26-cv-02122/pdf/USCOURTS-insd-1_26-cv-02122-0.pdf) · [3M November 4 Form 8-K, Items 1.01 and 8.01 and settlement release](https://investors.3m.com/financials/sec-filings/content/0000066740-26-000318/mmm-20261103.htm)

### F. Vylor Rebid

| P | Sales | Cash costs | D&A / EBIT | Interest / tax / NI | Investment | Operating balances | Cash |
|---:|---:|---|---|---|---|---|---|
| 1 | 7394 | 4456/1337/481/44 | 349/727 | 59/170/488 | 208/65/44/−32/−3 | 4327/1741/835/1001/11458 | 235/282/258 |
| 2 | 7726 | 4576/1386/502/46 | 340/875 | 59/211/596 | 224/114/46/44/4 | 4441/1760/746/1005/11499 | 130/426/354 |
| 3 | 8037 | 4702/1432/522/48 | 331/1002 | 59/240/693 | 241/39/48/−2/0 | 4480/1788/676/1005/11497 | 90/605/459 |
| 4 | 8260 | 4810/1469/537/50 | 334/1061 | 59/256/736 | 248/21/10/−56/−4 | 4501/1817/611/1000/11446 | 60/728/504 |
| 5 | 8408 | 4862/1498/547/50 | 343/1109 | 59/273/768 | 244/−5/−10/−113/−9 | 4496/1838/541/991/11341 | 50/822/520 |
| 6 | 7315 | 4467/1392/475/44 | 300/637 | 58/150/418 | 190/89/−16/−37/−3 | 4585/1834/479/988/11308 | 35/417/241 |
| 7 | 8264 | 4864/1508/537/50 | 318/986 | 58/241/677 | 215/94/10/0/0 | 4679/1830/430/988/11308 | 30/647/340 |
| 8 | 8873 | 5115/1589/577/53 | 334/1205 | 58/298/839 | 240/128/78/112/9 | 4808/1835/409/997/11411 | 29/707/340 |
| 9 | 9226 | 5273/1641/600/55 | 342/1316 | 58/327/920 | 268/97/110/133/11 | 4905/1858/421/1008/11533 | 27/771/338 |
| 10 | 9455 | 5552/1680/615/57 | 353/1199 | 59/296/833 | 265/196/149/256/20 | 5101/1872/467/1028/11769 | 25/572/229 |

### G. Trait Displacement

| P | Sales | Cash costs | D&A / EBIT | Interest / tax / NI | Investment | Operating balances | Cash |
|---:|---:|---|---|---|---|---|---|
| 1 | 7394 | 4456/1337/481/44 | 349/727 | 59/170/488 | 208/65/44/−32/−3 | 4327/1741/835/1001/11458 | 235/282/258 |
| 2 | 7696 | 4583/1383/500/46 | 339/844 | 59/202/574 | 223/105/46/35/3 | 4432/1760/746/1004/11491 | 130/411/342 |
| 3 | 7932 | 4671/1421/516/48 | 328/950 | 59/227/655 | 238/0/48/−43/−3 | 4432/1788/676/1001/11451 | 90/604/459 |
| 4 | 8125 | 4748/1454/528/49 | 330/1017 | 59/244/704 | 244/1/9/−77/−6 | 4433/1816/609/995/11381 | 60/715/495 |
| 5 | 8333 | 4830/1489/542/50 | 340/1081 | 58/266/747 | 242/27/−10/−81/−6 | 4460/1837/540/988/11306 | 50/772/488 |
| 6 | 7250 | 4439/1384/471/43 | 298/613 | 58/144/401 | 188/89/−17/−37/−3 | 4549/1833/477/985/11272 | 35/400/231 |
| 7 | 8193 | 4836/1501/533/49 | 316/959 | 58/234/657 | 213/95/9/1/0 | 4644/1829/428/985/11273 | 30/626/330 |
| 8 | 8795 | 5084/1580/572/53 | 332/1175 | 58/290/817 | 237/126/78/109/9 | 4770/1834/407/994/11373 | 29/687/330 |
| 9 | 9146 | 5242/1632/595/55 | 340/1283 | 58/319/897 | 265/97/110/133/11 | 4867/1857/419/1005/11495 | 27/747/328 |
| 10 | 9370 | 5518/1671/609/56 | 350/1166 | 59/288/809 | 262/193/147/252/20 | 5060/1871/464/1025/11727 | 25/552/221 |

### H. Precision Substitution

| P | Sales | Cash costs | D&A / EBIT | Interest / tax / NI | Investment | Operating balances | Cash |
|---:|---:|---|---|---|---|---|---|
| 1 | 7394 | 4456/1337/488/44 | 349/719 | 59/168/482 | 208/65/44/−32/−3 | 4327/1741/835/1001/11458 | 235/277/253 |
| 2 | 7711 | 4599/1384/509/46 | 340/833 | 59/199/565 | 224/116/46/46/4 | 4443/1760/746/1005/11501 | 130/393/327 |
| 3 | 7997 | 4713/1428/528/48 | 330/951 | 59/227/655 | 240/26/48/−15/−1 | 4470/1788/676/1004/11487 | 90/580/440 |
| 4 | 8210 | 4800/1463/542/49 | 333/1023 | 59/246/708 | 246/11/9/−66/−5 | 4480/1817/610/999/11426 | 60/710/492 |
| 5 | 8403 | 4876/1497/555/50 | 342/1083 | 58/266/748 | 244/19/−10/−89/−7 | 4499/1838/541/991/11343 | 50/781/494 |
| 6 | 7311 | 4479/1391/483/44 | 300/615 | 58/145/402 | 190/89/−16/−37/−3 | 4588/1834/479/989/11309 | 35/401/231 |
| 7 | 8137 | 4814/1495/537/49 | 315/928 | 58/226/634 | 212/28/9/−66/−5 | 4616/1830/429/983/11248 | 30/665/350 |
| 8 | 8657 | 5021/1565/571/52 | 328/1120 | 58/276/776 | 234/84/72/62/5 | 4700/1834/402/988/11305 | 29/690/331 |
| 9 | 8946 | 5148/1610/590/54 | 334/1211 | 58/300/843 | 259/67/104/96/8 | 4767/1857/409/996/11394 | 27/727/319 |
| 10 | 9140 | 5405/1646/603/55 | 343/1089 | 58/268/752 | 256/176/140/229/18 | 4943/1870/448/1014/11605 | 25/517/207 |

### Terminal and equity bridge

The terminal perpetuity uses P10’s margin, 2.25% growth, and the required return on new capital. Common equity adds $1,180 of excess assets and deducts $571.5 of pension and benefit claims and $72.0 PV for finite legacy runoff beyond P10.

| ID | P10 EBIT margin | Terminal sales / EBIT / NOPAT | Terminal NI / net investment / borrowing / owner cash | Terminal value / PV | PV P1–10 owner cash | Common equity PV |
|---|---:|---|---|---|---:|---:|
| A | 13.1% | 9867.3/1294.7/958.1 | 903.2/224.5/17.8/696.5 | 9476.0/3789.0 | 3675.1 | 8000.6 |
| B | 15.5% | 11697.6/1815.8/1343.7 | 1284.1/314.9/25.0/994.2 | 13526.8/5408.6 | 3935.1 | 9880.2 |
| C | 10.4% | 8671.0/898.6/656.0 | 604.0/153.8/12.2/462.5 | 6292.1/2515.9 | 3052.5 | 6104.9 |
| D | 12.3% | 9427.6/1162.6/848.7 | 796.0/198.9/15.8/613.0 | 8339.5/3334.5 | 1854.8 | 5725.9 |
| F | 12.7% | 9667.9/1225.7/907.0 | 852.5/212.6/16.9/656.8 | 8936.6/3573.3 | 3583.2 | 7693.0 |
| G | 12.4% | 9581.0/1192.0/882.1 | 827.7/206.7/16.4/637.4 | 8672.6/3467.7 | 3480.9 | 7485.1 |
| H | 11.9% | 9345.8/1113.1/823.7 | 769.8/193.1/15.3/592.1 | 8055.7/3221.1 | 3443.4 | 7201.0 |

## Futures

| Story | Assumption it breaks | Strongest evidence today, cited | Outcome that covers it or finding ID |
|---|---|---|---|
| A broad release, appeal victory or solvent third-party contribution shrinks legacy cash | Ordinary runoff absorbs meaningful cash | Stay and negotiated-release precedents exist. An enforceable incremental Corteva release or contribution was unverified. [District stay, Doc. 106](https://www.govinfo.gov/content/pkg/USCOURTS-insd-1_26-cv-02122/pdf/USCOURTS-insd-1_26-cv-02122-2.pdf) · [NJDEP consent order](https://dep.nj.gov/dupont/) | F6. No distinct, evidenced higher-value path from releases yet. |
| Brazil inventory was already costing less than the forecast implied and collections return | Low normalized manufacturing margin | The matched nine-month cost and Q4 guidance bridge supports a lower starting cost. [November pro forma p. 6](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/newcorteva-q32026proformaf.htm) | F1 |
| New fungicides, insecticides and biologicals replace incumbents in several large crops | Stable share and ordinary launch contribution | Corteva gives launch timing and peak illustrations. Syngenta’s registrations confirm a competitive route to scale. [Corteva Investor Day pp. 7 and 20](https://investors.corteva.com/static-files/34abfc24-2f7d-4c78-b94b-fb264067f41d#page=7) · [Syngenta FY25 crop-protection results](https://www.syngentagroup.com/newsroom/2026/syngenta-group-reports-2025-full-year-results) | B |
| An existing payment to a supplier funds future product cost or earns a refund | Working capital and capitalized rights capture all meaningful operating assets | FMC reports receipt and deferral, with a secured, contingent refund. [FMC Q3 10-Q note 3](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm) · [Credit amendment recitals](https://www.sec.gov/Archives/edgar/data/37785/000119312526279416/d123428dex101.htm) | F9 |
| Security orders and recourse needs arrive together, constraining refinancing | Settlement can be funded on an annual average | The preliminary order shows how asset restrictions can arise and the revolver is finite. [Indiana Doc. 76, pp. 29–33](https://www.govinfo.gov/content/pkg/USCOURTS-insd-1_26-cv-02122/pdf/USCOURTS-insd-1_26-cv-02122-0.pdf) · [Corteva interim note 11](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm) | D with successful funding, E when the funding fails |
| Regulatory narrowing hits multiple active ingredients | Authorized acreage persists | Existing Enlist term is finite and FMC reports actual EMEA registration losses. [EPA label p. 1](https://www3.epa.gov/pesticides/chem_search/ppls/062719-00649-20220111.pdf) · [FMC Q3 Item 2, EMEA](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm) | C |
| Vylor uses bargaining rights or qualifies a second supplier | Initial seed-treatment terms carry through renewal | The signed agreements allow renewal decisions and shortage exceptions. [Seed-treatment agreement §§5.12 and 9.1–9.2](https://www.sec.gov/Archives/edgar/data/1755672/000119312526414490/ck0001755672-ex10_5.htm) | F |
| A competing soybean trait takes acreage formerly treated with Enlist | Competitive trait compatibility is a minor effect | Bayer plans a North American launch and targets renewed trait leadership. [Bayer September 2 release, Vyconic section](https://www.bayer.com/media/en-us/bayer-advances-combined-seed-and-crop-protection-pipeline-and-enters-phase-of-blockbuster-launches/) | G |
| Retrofit spraying sharply reduces chemical purchases per acre across brands and markets | Most of the existing dose volume persists | Measured field savings, commercial uptake and a second vendor’s offering. [Deere FY26 transcript p. 11](https://s22.q4cdn.com/253594569/files/content_files/DE-4Q26-Transcript.pdf#page=11) · [AGCO Impact Report p. 17](https://www.agcocorp.com/content/dam/public/agco-corp-v2/en/annual-report/annual-report-2025/documents/AGCO%202025%20Sustainability%20Impact%20Report.PDF.pdf#page=18) | H, F5 |
| Generic product competition permanently reduces contribution across the entire portfolio | Cyclical recovery and normal lifecycle erosion suffice | The FTC order and FMC’s post-expiry results support price pressure. Comparable product-level evidence for a sustained Corteva-wide collapse is missing. [FTC entered order, injunction](https://www.ftc.gov/system/files/ftc_gov/pdf/Stipulated%20Order%28Corteva%29PUBLIC.pdf) · [FMC Q3 10-Q, Item 2](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm) | F14. Routine pressure belongs in all operating cases. |

## Findings

Signed effects are sequential changes in weighted value using the probabilities and per-share values as printed in the change log. A blank effect means no value or probability was changed.

| ID | Type | Finding and source | Disposition | Signed effect per share |
|---|---|---|---|---:|
| F1 | Assumption | Starting factory cash costs exceeded the pro forma and guidance bridge. Scale the variable cost base to the matched FY26 estimate. [Corteva November pro forma p. 6 and quarterly charts p. 2](https://investors.corteva.com/static-files/5b5cc8f1-e040-46c4-a158-50c95dac72ce#page=2) | Confirmed | +$2.1530 |
| F2 | Calculation error | Rights amortization charged one excess half-year at the end, and September intangibles needed the elapsed Q4 charge before opening. [Corteva interim carve-out, note 10](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm) | Confirmed | +$0.0115 |
| F3 | Calculation error | Operating receivables included legacy indemnification balances whose economics were already in the legacy cash schedule. [Corteva interim carve-out, note 12, discontinued operations](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm) | Confirmed | +$0.0200 |
| F4 | Assumption | The transferred $16 current pension liability omitted the retained base. Use the last audited current liability as a proxy, with the trust match still uncertain. [FY25 note 15](https://www.sec.gov/Archives/edgar/data/30554/000175567226000028/newcorteva-fy23xfy25carvex.htm) · [Pro forma note 2(e)](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/newcorteva-q32026proformaf.htm) | Partly confirmed | −$0.1140 |
| F5 | Assumption | Commercial uptake and measured savings support a distinct state of lower aggregate herbicide use. Allocate H 0.05 from A. [Deere Q4 transcript p. 11](https://s22.q4cdn.com/253594569/files/content_files/DE-4Q26-Transcript.pdf#page=11) · [Iowa State Extension, table 1](https://crops.extension.iastate.edu/cropnews/2024/08/precision-spraying-technology) | Confirmed | −$0.0600 |
| F6 | Assumption | Larger and smaller legal outcomes were tested against court status and the 3M installment precedent. The evidence establishes plausible timing and remedies while leaving the probability split unresolved. [Indiana Doc. 106](https://www.govinfo.gov/content/pkg/USCOURTS-insd-1_26-cv-02122/pdf/USCOURTS-insd-1_26-cv-02122-2.pdf) · [3M November Form 8-K, Item 1.01](https://investors.3m.com/financials/sec-filings/content/0000066740-26-000318/mmm-20261103.htm) | Rejected as grounds to revise D or E probabilities | |
| F7 | Assumption | Finite data, label and supply rights support conditional operating profitability. They do not establish a durable above-\(r\) terminal return at segment scale. [EPA data exclusivity manual](https://www.epa.gov/pesticide-registration/pesticide-registration-manual-chapter-10-data-compensation-requirements) · [Vylor agreement §9.1](https://www.sec.gov/Archives/edgar/data/1755672/000119312526414490/ck0001755672-ex10_5.htm) | Rejected as grounds to raise \(R\) | |
| F8 | Assumption | The independently generated P5 and P10 revenues satisfy the research-size check in every continuing case. [Independent size checks](C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261220T034641Z-7779/workings/03-refute-02-independent.md) | Rejected as grounds to revise the sizes | |
| F9 | Outside discrepancy | FactorsToday’s transparent but judgmental cash-gap analysis led to a verified $200 supplier prepayment. Recognize the asset, model its application to future product costs and allow partial realization in E. [FactorsToday, cash bridge](https://www.factorstoday.com/research/CTVA) · [FMC filed note 3](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm) | Confirmed for the identified prepayment | +$0.1630 |
| F10 | Calculation error | The excess-asset bridge omitted government bonds carried in other assets. Use their $24 reported fair value with no separate investment income. [Corteva interim carve-out, notes 15–16](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm) | Confirmed | +$0.0365 |
| F11 | Outside discrepancy | Morningstar’s named analyst provides a credible product-renewal thesis and a higher October valuation. Its public assumptions lack a reproducible cash and rights bridge for an additional case. [Morningstar October 1 note](https://www.morningstar.com/company-reports/1501555-corteva-our-fair-value-estimate-is-20-following-vylor-seeds-spinoff) | Rejected as grounds to change the launch case or probability | |
| F12 | Outside discrepancy | FactorsToday’s five-year cash test transparently shows the effect of conversion and discounting. Its extra recurring cash absorption and tax-basis comparison remain insufficiently reconciled after identifying the prepayment. [FactorsToday, valuation cash sensitivity](https://www.factorstoday.com/research/CTVA) · [Corteva Q3 presentation slide 17](https://investors.corteva.com/static-files/7b2a061d-8a72-4b08-993d-77e6efadf1a3#page=17) | Rejected as grounds for a further cash-flow deduction | |
| F13 | Outside discrepancy | DeepValues and SageNoodle offer substantially higher headline values with documented perimeter errors for standalone CTVA. December sell-side targets are dated and on the right ticker but have opaque methods in the sources reviewed. [DeepValues valuation](https://research.deepvalues.ai/company/ctva/2026-11-10-en/) · [SageNoodle valuation](https://sagenoodle.com/research/corteva-stock-ftc-settlement-and-vylor-separation) · [Corteva separation filing](https://www.sec.gov/Archives/edgar/data/1755672/000119312526414490/ck0001755672-20260929.htm) | Rejected as grounds to change the model | |
| F14 | Assumption | Generic supply and restricted rebate programs support continued competition. Available company and peer evidence gives insufficient scope to price a separate, sustained portfolio-wide margin collapse. [FTC injunction](https://www.ftc.gov/system/files/ftc_gov/pdf/Stipulated%20Order%28Corteva%29PUBLIC.pdf) · [FMC Q3 10-Q, price and margin results](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm) | Rejected as grounds for an additional outcome | |

## Workings

The independent reforecast is the check against the prior model. The corrected schedules above apply confirmed findings to the original product model and retain its supported assumptions, which explains modest differences from the independent estimates.

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| A. Portfolio Renewal | $9.60 | $11.45 |
| B. Launch Breakthrough | $12.11 | $14.72 |
| C. Label Retrenchment | $7.00 | $8.57 |
| D. Binding Settlement | $6.29 | $8.11 |
| E. Court Restructuring | $0.00 | $0.00 |
| F. Vylor Rebid | $9.17 | $10.96 |
| G. Trait Displacement | $8.88 | $10.65 |
| H. Precision Substitution | — | $10.19 |

## Consensus

Consensus uses MarketScreener’s December 18 standalone forecast for revenue and net income. I rebased the calendar estimates by adding \(12/92\) of the difference between the preceding and current December quarters. FY27 Q4 is the FY27 total less the reported consensus for the first three quarters. FY28 Q4 uses FY27’s Q4 share of annual sales and earnings. The EPS column divides common net income by this run’s diluted shares; consensus adjusted EPS from aggregators uses a different basis. For E, the weighted model includes operating sales through the workout and zero normalized income available to old common. [MarketScreener, projected annual and quarterly income statements](https://ca.marketscreener.com/quote/stock/CORTEVA-INC-59241389/finances/) · [Stock Analysis, adjusted EPS footnote](https://stockanalysis.com/stocks/ctva/forecast/)

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Rebased consensus | 7,387.9 | 454.1 | $0.68 |
| 1 | Weighted model | 7,394.2 | 458.6 | $0.69 |
| 1 | A. Portfolio Renewal | 7,394.2 | 487.6 | $0.73 |
| 2 | Rebased consensus | 7,582.0 | 549.9 | $0.82 |
| 2 | Weighted model | 7,675.3 | 562.7 | $0.84 |
| 2 | A. Portfolio Renewal | 7,725.9 | 596.3 | $0.89 |

The largest gap is A’s P2 income, $46 million above rebased consensus. A assumes faster replenishment, operating leverage on the extra $144 million of sales, and lower interest on the opening financial debt. The weighted model also includes weaker cases and the workout. The consensus provider averages lines across contributors and may mix adjustment conventions, so those figures cannot supply a precise EBIT-to-net-income reconciliation.

## Sensitivities

Values are dollars per share. Moving \(r\) also moves \(R\). The no-new-borrowing column retains refinancing of existing debt. Peak ratios are applied from the first peak, P9, through P10 and the terminal year. E remains floored in each test.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |
|---|---:|---:|---:|---:|
| A | 13.51 | 10.73 | 11.82 | 12.82 |
| B | 16.91 | 13.08 | 14.52 | 15.78 |
| C | 10.18 | 8.29 | 9.05 | 9.87 |
| D | 9.89 | 7.51 | 8.45 | 9.37 |
| E | 0.00 | 0.00 | 0.00 | 0.00 |
| F | 12.96 | 10.34 | 11.37 | 12.33 |
| G | 12.61 | 10.07 | 11.06 | 12.02 |
| H | 12.10 | 9.71 | 10.65 | 11.59 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.40 → 0.40 | 9.60 → 11.85 |
| F1 | B | 0.20 → 0.20 | 12.11 → 14.64 |
| F1 | C | 0.10 → 0.10 | 7.00 → 9.02 |
| F1 | D | 0.15 → 0.15 | 6.29 → 8.45 |
| F1 | F | 0.05 → 0.05 | 9.17 → 11.39 |
| F1 | G | 0.05 → 0.05 | 8.88 → 11.08 |
| F2 | A | 0.40 → 0.40 | 11.85 → 11.86 |
| F2 | B | 0.20 → 0.20 | 14.64 → 14.66 |
| F2 | C | 0.10 → 0.10 | 9.02 → 9.03 |
| F2 | D | 0.15 → 0.15 | 8.45 → 8.46 |
| F2 | F | 0.05 → 0.05 | 11.39 → 11.40 |
| F2 | G | 0.05 → 0.05 | 11.08 → 11.09 |
| F3 | A | 0.40 → 0.40 | 11.86 → 11.88 |
| F3 | B | 0.20 → 0.20 | 14.66 → 14.69 |
| F3 | C | 0.10 → 0.10 | 9.03 → 9.04 |
| F3 | D | 0.15 → 0.15 | 8.46 → 8.48 |
| F3 | F | 0.05 → 0.05 | 11.40 → 11.42 |
| F3 | G | 0.05 → 0.05 | 11.09 → 11.11 |
| F4 | A | 0.40 → 0.40 | 11.88 → 11.76 |
| F4 | B | 0.20 → 0.20 | 14.69 → 14.57 |
| F4 | C | 0.10 → 0.10 | 9.04 → 8.92 |
| F4 | D | 0.15 → 0.15 | 8.48 → 8.36 |
| F4 | F | 0.05 → 0.05 | 11.42 → 11.30 |
| F4 | G | 0.05 → 0.05 | 11.11 → 10.99 |
| F5 | A | 0.40 → 0.35 | 11.76 → 11.76 |
| F5 | H | 0.00 → 0.05 | — → 10.56 |
| F9 | A | 0.35 → 0.35 | 11.76 → 11.93 |
| F9 | B | 0.20 → 0.20 | 14.57 → 14.74 |
| F9 | C | 0.10 → 0.10 | 8.92 → 9.10 |
| F9 | D | 0.15 → 0.15 | 8.36 → 8.53 |
| F9 | F | 0.05 → 0.05 | 11.30 → 11.47 |
| F9 | G | 0.05 → 0.05 | 10.99 → 11.16 |
| F9 | H | 0.05 → 0.05 | 10.56 → 10.74 |
| F10 | A | 0.35 → 0.35 | 11.93 → 11.97 |
| F10 | B | 0.20 → 0.20 | 14.74 → 14.78 |
| F10 | C | 0.10 → 0.10 | 9.10 → 9.13 |
| F10 | D | 0.15 → 0.15 | 8.53 → 8.57 |
| F10 | F | 0.05 → 0.05 | 11.47 → 11.51 |
| F10 | G | 0.05 → 0.05 | 11.16 → 11.20 |
| F10 | H | 0.05 → 0.05 | 10.74 → 10.77 |

**Weighted fair value is $11.02 per share.** The probabilities sum to 1.00. The table as printed gives $11.0180, and the full-precision model gives $11.0164. Both round to the same cent. The reconciliation reproduces the prior printed values before applying changes and verifies the final JSON against the corrected calculations. [Corrected DCF](C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261220T034641Z-7779/workings/03-refute-corrected-dcf.ps1) · [Reconciliation](C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261220T034641Z-7779/workings/03-refute-reconcile.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Portfolio Renewal | 0.35 | $11.97 |
| B | Launch Breakthrough | 0.20 | $14.78 |
| C | Label Retrenchment | 0.10 | $9.13 |
| D | Binding Settlement | 0.15 | $8.57 |
| E | Court Restructuring | 0.05 | $0.00 |
| F | Vylor Rebid | 0.05 | $11.51 |
| G | Trait Displacement | 0.05 | $11.20 |
| H | Precision Substitution | 0.05 | $10.77 |

```json
[
  {"name": "Portfolio Renewal", "probability": 0.35, "fair_value": 11.97},
  {"name": "Launch Breakthrough", "probability": 0.20, "fair_value": 14.78},
  {"name": "Label Retrenchment", "probability": 0.10, "fair_value": 9.13},
  {"name": "Binding Settlement", "probability": 0.15, "fair_value": 8.57},
  {"name": "Court Restructuring", "probability": 0.05, "fair_value": 0.00},
  {"name": "Vylor Rebid", "probability": 0.05, "fair_value": 11.51},
  {"name": "Trait Displacement", "probability": 0.05, "fair_value": 11.20},
  {"name": "Precision Substitution", "probability": 0.05, "fair_value": 10.77}
]
```