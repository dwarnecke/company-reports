`r = 0.093900 = 0.049800 U.S. Treasury nominal 10-year par yield (November 10, 2026) + 0.044100 Damodaran trailing-12-month adjusted-payout implied U.S. ERP (November 1, 2026); valuation date = November 11, 2026; diluted shares = 691.848784m, held constant; valuation-date excess assets = $1,172.226m if Iridium closes and $4,172.226m if it does not; L = 0.01080995 standalone ($17.379m debt / $1,607.686m invested capital), with evidence-supported L = 0.21913580 in solvent close outcomes ($1,775m retained term debt / $8,100m transaction EV) and zero new lending in O6; schedules are USD millions except per-share amounts.`

# Rocket Lab Corporation — Model stage

## Result

The probability-weighted scenario value is **$6.9065 per RKLB share**.

| Outcome | Probability | Per-share value | Value with net borrowing zero |
|---|---:|---:|---:|
| O1 Integrated network | 23% | **$13.1587** | $11.8642 |
| O2 Balanced platform | 35% | **$5.8617** | $5.2149 |
| O3 Network-led reset | 16% | **$1.7950** | $1.5667 |
| O4 Independent launcher | 12% | **$8.9734** | $8.9455 |
| O5 Core retrenchment | 8% | **$5.8047** | $5.8013 |
| O6 Leveraged distress | 6% | **$0.0000** | $0.0000 |
| **Probability-weighted** | **100%** | **$6.9065** | **$6.3422** |

The value at `r − 100 bp` is **$8.3510**; at `r + 100 bp` it is **$5.8774**.

### Model-specific refinement

O3’s modeled terminal owner-cash margin is **3.6%**, below the Weigh-stage 5%–9% preliminary range. This is not a new outcome or probability change. The reduction follows from applying the filed Iridium debt rate, the prescribed financing share and enough terminal constellation/operating reinvestment to keep return on new capital below `r`. O3 and its 16% probability are retained.

No other outcome or probability changed. These are the first per-share values, so there is no prior model value to change.

## Rate sources

- **Treasury:** U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 10, 2026 row, 10-year column: **4.98%**. Retrieved November 11, 2026, approximately 17:33 CST.
- **ERP:** Aswath Damodaran, NYU Stern, [Damodaran Online home page](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026,” trailing 12 month with adjusted payout: **4.41%**. Retrieved November 11, 2026, approximately 17:33 CST.
- Decimal arithmetic: `0.0498 + 0.0441 = 0.0939`, with no intermediate rounding.

The reusable model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/RKLB/RKLB-20261111T225602Z-e645/workings/03-model-dcf.ps1).

## Model evidence

| ID | Source and locator |
|---|---|
| M1 | U.S. SEC, Rocket Lab, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm), balance sheet; statements of operations and cash flows; Notes 3, 7–12 and 18; MD&A. |
| M2 | Rocket Lab, [Q3 2026 results and Q4 guidance](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-announces-third-quarter-2026-financial-results-posts), guidance and GAAP/non-GAAP reconciliation. |
| M3 | U.S. SEC, Rocket Lab, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm), audited statements and income-tax note, especially federal NOL disclosure. |
| M4 | U.S. SEC, Iridium, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm), financial statements; Notes 5, 11–12 and 15; debt and market-risk sections. |
| M5 | Rocket Lab and Iridium, [Form 424B3 transaction prospectus](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001639/g085904_424b3.htm), transaction consideration, financing and pro forma capitalization sections. |
| M6 | Rocket Lab, [Q3 2026 investor presentation](https://investors.rocketlabcorp.com/static-files/211ee3e7-2c43-4f30-bca9-f7b8969a8ff3), pp. 5–9, 26 and 28. |
| M7 | Rocket Lab, [Neutron 16-mission manifest announcement](https://investors.rocketlabcorp.com/node/13501/pdf), customer, schedule and base-price disclosures. |
| M8 | U.S. Department of War, [OSC $150 million conditional Neutron loan](https://www.war.gov/News/Releases/Release/Article/4644766/the-department-of-wars-office-of-strategic-capital-signs-150-million-conditiona/), use of proceeds and closing conditions. |
| M9 | StockAnalysis/Quartr, [Q3 2026 earnings-call transcript](https://stockanalysis.com/stocks/rklb/transcripts/729286-q3-2026/), management discussion of cadence, margin, fleet investment and cash-flow timing. Used as a management-statement source, not as independent evidence. |

SEC and company sources were retrieved November 11, 2026, approximately 17:35–17:44 CST.

## Timing and period 1

Each period ends on November 11:

| Period | End date | Discount factor at 9.39% |
|---|---|---:|
| 1 | 2027-11-11 | 0.914160 |
| 2 | 2028-11-11 | 0.835689 |
| 3 | 2029-11-11 | 0.763954 |
| 4 | 2030-11-11 | 0.698376 |
| 5 | 2031-11-11 | 0.638428 |
| 6 | 2032-11-11 | 0.583626 |
| 7 | 2033-11-11 | 0.533527 |
| 8 | 2034-11-11 | 0.487729 |
| 9 | 2035-11-11 | 0.445863 |
| 10 | 2036-11-11 | 0.407590 |

Period 1 includes only November 12, 2026 through November 11, 2027:

- Remaining Q4 2026 revenue at the guidance midpoint:  
  `$280.000m × 50/92 = $152.174m`.
- Standalone 2027 component in O1–O4 and O6:  
  `$1,197.500m − $152.174m = $1,045.326m`.
- O5’s retrenchment component:  
  `$1,152.500m − $152.174m = $1,000.326m`.
- Close outcomes assume a **June 30, 2027** acquisition close and recognize 134/365 of the first full Iridium revenue driver in period 1.

### Post-balance-sheet date adjustment

The latest balance sheet is September 30, 2026, 42 days before the valuation date. Those 42 days are not future receipts. Because no intervening balance sheet exists, a **$31.623 million estimated cash use** reduces the Research-stage excess assets:

| October 1–November 11 component | Amount, $m |
|---|---:|
| Q4 midpoint adjusted EBITDA, prorated | (7.761) |
| SBC retained as owner expense | (8.217) |
| Q3 transaction-cost run rate, prorated | (9.742) |
| Q3 capex run rate, prorated | (14.198) |
| TTM working-capital investment run rate | (12.429) |
| Net borrowing under standalone L | 0.182 |
| Q4 guided net interest, prorated | 20.543 |
| **Estimated date-zero adjustment** | **(31.623)** |

This is a judgment necessitated by the missing November 11 balance sheet. It changes close excess assets from $1,203.849 million to **$1,172.226 million** and no-close excess assets from $4,203.849 million to **$4,172.226 million**. Interest earned by excess cash after the valuation date is excluded from forecast income.

## Assumption register

| Assumption | Definition and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Current shares | 691.848784m, held constant | All | Research-stage cover-page, award and convertible-note bridge. Owners fund forecast shortfalls without further issuance. |
| Transaction-share claim | Central 33.906007m, midpoint of 25.429505m–42.382509m contractual range | O1–O3, O6 | M5. Applied as a 95.3282% current-holder ownership factor while retaining 691.848784m as the per-current-share denominator. |
| Standalone L | 1.080995% | O4–O5 | $17.379m debt divided by $1,607.686m operating invested capital. |
| Close L | 21.913580% | O1–O3 | $1.775bn retained term debt divided by $8.1bn transaction EV. M4–M5. |
| O6 lending | Zero new lending | O6 | Distress mechanism includes failure to refinance; secured claims remain outstanding. |
| Interest | 6.75% after closing; 3.5% effective first-period close rate; 6.0% standalone | All | Iridium’s post-close margin is SOFR plus 2.50%–3.00%; November Treasury yields and cap expiry support 6.75%. M4. Existing debt is refinanced at that sustainable rate in solvent outcomes. |
| Electron/HASTE driver | Missions multiplied by modeled average recognized revenue per mission | All | Q3 had six missions and $53.074m launch revenue, or $8.846m total launch revenue per mission including related revenue. M1. |
| Neutron driver | Missions multiplied by $70m–$86m ASP depending on period | O1, O2, O4 | $70m disclosed base price for several contracts and 16 signed missions. M2, M7. No period-1 revenue. |
| Space Systems | Annual contract/backlog conversion | All | Q3 annualized revenue was $859m; backlog was $1.725bn, and $470m of new contracts were added in Q3. M1, M6. Contract timing and fixed-price margins remain uncertain. |
| Iridium network | Subscribers × annual service revenue/subscriber + equipment/engineering revenue | O1–O3, O6 | Q3 2026 service revenue, 2.696m subscribers and total revenue from M4. O1 assumes successful D2D/PNT/Aireon expansion; O2 slower adoption; O3/O6 limited adoption. |
| Gross and EBITDA margins | GAAP-like, with SBC retained in operating costs | All | Rocket Lab’s Q3 GAAP gross margin was 33.6%; launch and Space Systems margins are in M1. Iridium’s transaction costs and equity gain are excluded from normalized paths. |
| D&A and capex | Revenue ratios by outcome | All | Rocket Lab TTM D&A/capex were 8.2%/15.2% of revenue; Iridium TTM was 24.6%/12.5%. Terminal capex includes constellation replacement. |
| Working capital | Percentage of annual revenue change | All | Rocket Lab’s annual ratio has been volatile; TTM investment was 12.2% of revenue and 9M26 investment was substantial. Rates fade toward 5%–12% of incremental revenue. |
| Tax | Zero on losses; effective rates rise to 25% | All | Rocket Lab had $840.916m federal NOLs at FY2025, mostly subject to an 80% annual taxable-income offset limit; ownership changes may restrict use. M3. Iridium had a 27.9% 9M26 effective rate. M4. |
| Other reinvestment | Integration, wind-down and owned-application investment not captured in capex or working capital | All | Judgment. Expensed R&D remains in net income and is not counted again. |
| Terminal growth | 3.0% | O1–O5 | Judgment below `r`; period-10 growth is 1.7%–4.1%, within approximately two points of `g`. |
| Terminal return | No outcome exceeds `r` | O1–O5 | Research identified no company-wide structural moat proven to last beyond year 10. Time-boxed Electron advantages therefore do not support perpetual excess return. |
| O6 recovery | Zero common recovery | O6 | Judgment. Secured debt, continuing negative owner cash and impaired Neutron assets exhaust modeled operating value before common. |

No future acquisitions or dividends appear as separate forecast items.

## Period-1 evidence

The latest-quarter comparison is Rocket Lab standalone unless explicitly stated:

- Q3 annualized revenue: **$1,071.336m**.
- Q3 GAAP gross margin: **33.6%**.
- Q3 policy EBITDA margin, retaining SBC and transaction costs: approximately **(21.5%)**.
- Q3 adjusted EBITDA margin: **(6.7%)**, but it excludes SBC and transaction costs and is not used as owner cash.
- Q3 annualized capex: approximately **$124.4m**.
- Q3 annualized D&A: approximately **$86.9m**.
- Q3 annualized tax provision: approximately **$14.0m**.

The period-1 standalone revenue of $1,197.5 million is 6.9% above annualized Q4 midpoint guidance and 11.8% above the Q3 run rate. The justification is $3.573 billion backlog, approximately $1.179 billion expected within twelve months, plus contracts added after the Q3 operating cadence was established. It remains vulnerable to customer readiness and milestone timing.

## O1 — Integrated network

Drivers:

- Electron missions: `25, 29, 33, 37, 41, 44, 46, 48, 49, 50`; ASP: `$8.9m` rising to `$10.7m`.
- Neutron missions: `0, 1, 3, 5, 8, 11, 15, 18, 20, 20`; ASP: `$70m`–`$86m`.
- Space Systems revenue: `$975m` rising to `$3,060m`.
- Network subscribers: `2.75m` rising to `5.45m`; annual service revenue/subscriber: `$282` rising to `$407`; other network revenue: `$240m` rising to `$455m`.

### Period 1

| Metric | O1 model | Company guidance | Latest-quarter run rate | Target or signed evidence |
|---|---:|---:|---:|---|
| Revenue | $1,570.3m: $1,197.5m Rocket Lab + $372.8m Iridium | Q4 $270m–$290m; $1,120m annualized midpoint | $1,071.3m standalone | 33% of $3.573bn backlog within 12 months; Iridium partial from assumed June 30 close |
| Margin | 35.0% gross; (2.0%) EBITDA | 34%–36% GAAP GM; adjusted EBITDA loss $14m–$20m | 33.6% GM; (21.5%) policy EBITDA | Iridium’s recurring service EBITDA offsets Rocket Lab development loss |
| Capex | $219.8m | None | $124.4m standalone | Neutron manufacturing/fleet work plus acquired network capex |
| D&A | $188.4m | None | $86.9m standalone | Partial Iridium D&A and acquired amortization |
| Tax | $0 | None | $14.0m annualized provision | Consolidated pretax loss |

### Operating and income schedule

| P | End | Electron | Neutron | Space | Network | Revenue | Growth | GP | OpEx ex D&A | EBITDA | D&A | EBIT | Interest | Tax | NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 222.5 | — | 975.0 | 372.8 | 1,570.3 | 12.2% | 549.6 | 581.0 | (31.4) | 188.4 | (219.8) | 62.7 | — | (282.6) |
| 2 | 2028-11-11 | 263.9 | 70.0 | 1,200.0 | 1,079.4 | 2,613.3 | 66.4% | 940.8 | 784.0 | 156.8 | 313.6 | (156.8) | 122.3 | — | (279.1) |
| 3 | 2029-11-11 | 306.9 | 216.0 | 1,450.0 | 1,202.4 | 3,175.3 | 21.5% | 1,206.6 | 762.1 | 444.5 | 349.3 | 95.3 | 127.1 | — | (31.8) |
| 4 | 2030-11-11 | 351.5 | 370.0 | 1,750.0 | 1,380.0 | 3,851.5 | 21.3% | 1,579.1 | 770.3 | 808.8 | 385.2 | 423.7 | 131.7 | 64.2 | 227.7 |
| 5 | 2031-11-11 | 397.7 | 608.0 | 2,050.0 | 1,591.4 | 4,647.1 | 20.7% | 2,044.7 | 790.0 | 1,254.7 | 418.2 | 836.5 | 137.6 | 167.7 | 531.2 |
| 6 | 2032-11-11 | 435.6 | 858.0 | 2,350.0 | 1,829.2 | 5,472.8 | 17.8% | 2,572.2 | 875.6 | 1,696.6 | 465.2 | 1,231.4 | 144.3 | 271.8 | 815.3 |
| 7 | 2033-11-11 | 464.6 | 1,200.0 | 2,600.0 | 2,081.4 | 6,346.0 | 16.0% | 3,109.5 | 951.9 | 2,157.6 | 507.7 | 1,650.0 | 151.4 | 374.6 | 1,123.9 |
| 8 | 2034-11-11 | 494.4 | 1,476.0 | 2,800.0 | 2,329.0 | 7,099.4 | 11.9% | 3,549.7 | 1,064.9 | 2,484.8 | 568.0 | 1,916.8 | 159.5 | 439.3 | 1,318.0 |
| 9 | 2035-11-11 | 514.5 | 1,680.0 | 2,940.0 | 2,539.1 | 7,673.6 | 8.1% | 3,836.8 | 1,112.7 | 2,724.1 | 613.9 | 2,110.2 | 167.6 | 485.7 | 1,457.0 |
| 10 | 2036-11-11 | 535.0 | 1,720.0 | 3,060.0 | 2,673.2 | 7,988.2 | 4.1% | 3,994.1 | 1,118.3 | 2,875.7 | 639.1 | 2,236.7 | 176.0 | 515.2 | 1,545.5 |

### Owner cash and operating balance sheet

The bridge is `NI + D&A − capex − WC investment − other reinvestment + net borrowing`.

| P | NI | +D&A | −Capex | −WC | −Other | +Borrow | Owner cash | End NWC | Long assets | Invested capital | End debt | Owner capital | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (282.6) | 188.4 | 219.8 | 34.1 | 23.6 | 19.5 | **(352.1)** | 650.8 | 9,145.9 | 9,796.7 | 1,811.9 | 7,984.8 | (321.9) |
| 2 | (279.1) | 313.6 | 418.1 | 187.7 | 31.4 | 70.9 | **(531.8)** | 838.5 | 9,281.8 | 10,120.3 | 1,882.8 | 8,237.5 | (444.4) |
| 3 | (31.8) | 349.3 | 539.8 | 89.9 | 31.8 | 68.4 | **(275.6)** | 928.4 | 9,504.1 | 10,432.5 | 1,951.2 | 8,481.3 | (210.6) |
| 4 | 227.7 | 385.2 | 654.8 | 94.7 | 30.8 | 86.6 | **(80.8)** | 1,023.1 | 9,804.5 | 10,827.6 | 2,037.8 | 8,789.8 | (56.4) |
| 5 | 531.2 | 418.2 | 743.5 | 103.4 | 27.9 | 100.1 | **174.6** | 1,126.5 | 10,157.7 | 11,284.2 | 2,137.9 | 9,146.4 | 111.5 |
| 6 | 815.3 | 465.2 | 820.9 | 99.1 | 27.4 | 105.7 | **438.8** | 1,225.6 | 10,540.8 | 11,766.4 | 2,243.5 | 9,522.9 | 256.1 |
| 7 | 1,123.9 | 507.7 | 920.2 | 104.8 | 25.4 | 118.9 | **700.1** | 1,330.4 | 10,978.7 | 12,309.1 | 2,362.4 | 9,946.6 | 373.5 |
| 8 | 1,318.0 | 568.0 | 1,008.1 | 90.4 | 21.3 | 120.9 | **887.1** | 1,420.8 | 11,440.1 | 12,860.9 | 2,483.4 | 10,377.6 | 432.7 |
| 9 | 1,457.0 | 613.9 | 1,089.7 | 68.9 | 23.0 | 124.4 | **1,013.7** | 1,489.7 | 11,938.9 | 13,428.6 | 2,607.8 | 10,820.8 | 452.0 |
| 10 | 1,545.5 | 639.1 | 1,134.3 | 37.7 | 24.0 | 122.1 | **1,110.6** | 1,527.5 | 12,458.1 | 13,985.6 | 2,729.8 | 11,255.8 | 452.7 |

## O2 — Balanced platform

Drivers:

- Electron missions: `25` rising to `46`; ASP `$8.9m`–`$10.4m`.
- Neutron missions: `0, 0, 1, 2, 4, 6, 8, 10, 12, 12`.
- Space Systems revenue: `$975m` rising to `$2,340m`.
- Network subscribers: `2.75m` rising to `4.05m`; service revenue/subscriber `$282`–`$335`.

### Period 1

| Metric | O2 model | Company guidance | Latest-quarter run rate | Target or signed evidence |
|---|---:|---:|---:|---|
| Revenue | $1,570.3m | Q4 midpoint annualized $1,120m standalone | $1,071.3m standalone | Partial Iridium plus backlog conversion |
| Margin | 35.0% gross; (2.0%) EBITDA | 34%–36% GM; adjusted EBITDA loss midpoint 6.1% of revenue | 33.6% GM; (21.5%) policy EBITDA | Acquired network offsets development costs |
| Capex | $219.8m | None | $124.4m standalone | Neutron and network capital |
| D&A | $188.4m | None | $86.9m standalone | Partial Iridium |
| Tax | $0 | None | $14.0m annualized | Pretax loss |

### Operating and income schedule

| P | End | Electron | Neutron | Space | Network | Revenue | Growth | GP | OpEx ex D&A | EBITDA | D&A | EBIT | Interest | Tax | NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 222.5 | — | 975.0 | 372.8 | 1,570.3 | 12.2% | 549.6 | 581.0 | (31.4) | 188.4 | (219.8) | 62.7 | — | (282.6) |
| 2 | 2028-11-11 | 254.8 | — | 1,140.0 | 1,048.7 | 2,443.5 | 55.6% | 879.7 | 781.9 | 97.7 | 293.2 | (195.5) | 122.2 | — | (317.7) |
| 3 | 2029-11-11 | 288.3 | 70.0 | 1,310.0 | 1,110.3 | 2,778.6 | 13.7% | 1,028.1 | 750.2 | 277.9 | 319.5 | (41.7) | 125.8 | — | (167.5) |
| 4 | 2030-11-11 | 323.0 | 144.0 | 1,490.0 | 1,179.2 | 3,136.2 | 12.9% | 1,223.1 | 721.3 | 501.8 | 345.0 | 156.8 | 128.6 | 6.2 | 22.0 |
| 5 | 2031-11-11 | 358.9 | 296.0 | 1,680.0 | 1,262.0 | 3,596.9 | 14.7% | 1,474.7 | 719.4 | 755.3 | 377.7 | 377.7 | 131.5 | 59.1 | 187.1 |
| 6 | 2032-11-11 | 396.0 | 456.0 | 1,860.0 | 1,349.2 | 4,061.2 | 12.9% | 1,746.3 | 771.6 | 974.7 | 406.1 | 568.6 | 134.9 | 108.4 | 325.3 |
| 7 | 2033-11-11 | 420.0 | 624.0 | 2,020.0 | 1,438.7 | 4,502.7 | 10.9% | 1,981.2 | 788.0 | 1,193.2 | 427.8 | 765.5 | 138.4 | 156.8 | 470.3 |
| 8 | 2034-11-11 | 444.4 | 800.0 | 2,160.0 | 1,528.4 | 4,932.8 | 9.6% | 2,219.8 | 838.6 | 1,381.2 | 444.0 | 937.2 | 142.0 | 198.8 | 596.4 |
| 9 | 2035-11-11 | 459.0 | 984.0 | 2,260.0 | 1,617.0 | 5,320.0 | 7.9% | 2,394.0 | 877.8 | 1,516.2 | 478.8 | 1,037.4 | 146.1 | 222.8 | 668.5 |
| 10 | 2036-11-11 | 478.4 | 1,008.0 | 2,340.0 | 1,696.8 | 5,523.2 | 3.8% | 2,485.4 | 883.7 | 1,601.7 | 497.1 | 1,104.6 | 150.3 | 238.6 | 715.7 |

### Owner cash and operating balance sheet

| P | NI | +D&A | −Capex | −WC | −Other | +Borrow | Owner cash | End NWC | Long assets | Invested capital | End debt | Owner capital | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (282.6) | 188.4 | 219.8 | 30.7 | 18.8 | 17.7 | **(345.8)** | 647.4 | 9,141.2 | 9,788.6 | 1,810.1 | 7,978.5 | (316.1) |
| 2 | (317.7) | 293.2 | 366.5 | 148.4 | 24.4 | 53.9 | **(509.9)** | 795.8 | 9,239.0 | 10,034.8 | 1,864.1 | 8,170.7 | (426.1) |
| 3 | (167.5) | 319.5 | 430.7 | 53.6 | 22.2 | 41.0 | **(313.5)** | 849.4 | 9,372.3 | 10,221.8 | 1,905.0 | 8,316.7 | (239.5) |
| 4 | 22.0 | 345.0 | 470.4 | 53.6 | 18.8 | 43.4 | **(132.5)** | 903.1 | 9,516.6 | 10,419.7 | 1,948.4 | 8,471.3 | (92.6) |
| 5 | 187.1 | 377.7 | 521.6 | 64.5 | 18.0 | 49.6 | **10.3** | 967.6 | 9,678.4 | 10,646.0 | 1,998.0 | 8,648.0 | 6.6 |
| 6 | 325.3 | 406.1 | 568.6 | 60.4 | 16.2 | 52.4 | **138.6** | 1,027.9 | 9,857.1 | 10,885.1 | 2,050.4 | 8,834.7 | 80.9 |
| 7 | 470.3 | 427.8 | 607.9 | 53.0 | 13.5 | 54.0 | **277.7** | 1,080.9 | 10,050.8 | 11,131.7 | 2,104.4 | 9,027.2 | 148.2 |
| 8 | 596.4 | 444.0 | 656.1 | 51.6 | 9.9 | 60.0 | **382.8** | 1,132.5 | 10,272.7 | 11,405.3 | 2,164.4 | 9,240.9 | 186.7 |
| 9 | 668.5 | 478.8 | 707.6 | 46.5 | 10.6 | 62.6 | **445.3** | 1,179.0 | 10,512.1 | 11,691.1 | 2,227.0 | 9,464.1 | 198.5 |
| 10 | 715.7 | 497.1 | 734.6 | 24.4 | 11.0 | 59.8 | **502.6** | 1,203.4 | 10,760.7 | 11,964.0 | 2,286.8 | 9,677.2 | 204.9 |

## O3 — Network-led reset

Drivers:

- Electron remains near 25–32 annual missions.
- Neutron revenue is zero.
- Space Systems rises from $975m to $1,515m.
- Network subscribers rise from 2.75m to 3.40m with limited ARPU expansion.

### Period 1

| Metric | O3 model | Company guidance | Latest-quarter run rate | Target or signed evidence |
|---|---:|---:|---:|---|
| Revenue | $1,570.3m | $1,120m annualized Q4 midpoint standalone | $1,071.3m standalone | Acquisition closes; no Neutron revenue |
| Margin | 35.0% gross; (3.0%) EBITDA | 34%–36% GM | 33.6% GM; (21.5%) policy EBITDA | Neutron wind-down begins |
| Capex | $204.1m | None | $124.4m standalone | Network capital plus incomplete Neutron commitments |
| D&A | $188.4m | None | $86.9m standalone | Acquired network assets |
| Tax | $0 | None | $14.0m annualized | Pretax loss |

### Operating and income schedule

| P | End | Electron | Neutron | Space | Network | Revenue | Growth | GP | OpEx ex D&A | EBITDA | D&A | EBIT | Interest | Tax | NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 222.5 | — | 975.0 | 372.8 | 1,570.3 | 12.2% | 549.6 | 596.7 | (47.1) | 188.4 | (235.5) | 62.7 | — | (298.3) |
| 2 | 2028-11-11 | 234.0 | — | 1,040.0 | 1,029.0 | 2,303.0 | 46.7% | 829.1 | 760.0 | 69.1 | 299.4 | (230.3) | 122.1 | — | (352.4) |
| 3 | 2029-11-11 | 248.4 | — | 1,110.0 | 1,069.9 | 2,428.3 | 5.4% | 922.8 | 728.5 | 194.3 | 315.7 | (121.4) | 123.1 | — | (244.5) |
| 4 | 2030-11-11 | 263.2 | — | 1,180.0 | 1,112.5 | 2,555.7 | 5.2% | 1,022.3 | 690.0 | 332.2 | 319.5 | 12.8 | 122.4 | — | (109.6) |
| 5 | 2031-11-11 | 275.5 | — | 1,250.0 | 1,161.7 | 2,687.2 | 5.1% | 1,128.6 | 671.8 | 456.8 | 322.5 | 134.4 | 121.7 | 3.0 | 9.6 |
| 6 | 2032-11-11 | 288.0 | — | 1,310.0 | 1,211.7 | 2,809.7 | 4.6% | 1,208.2 | 646.2 | 561.9 | 337.2 | 224.8 | 121.4 | 25.8 | 77.5 |
| 7 | 2033-11-11 | 291.0 | — | 1,370.0 | 1,260.7 | 2,921.7 | 4.0% | 1,285.5 | 642.8 | 642.8 | 350.6 | 292.2 | 121.6 | 42.6 | 127.9 |
| 8 | 2034-11-11 | 303.8 | — | 1,420.0 | 1,310.6 | 3,034.4 | 3.9% | 1,335.1 | 637.2 | 697.9 | 364.1 | 333.8 | 122.2 | 52.9 | 158.7 |
| 9 | 2035-11-11 | 306.9 | — | 1,470.0 | 1,357.3 | 3,134.2 | 3.3% | 1,379.0 | 642.5 | 736.5 | 376.1 | 360.4 | 123.3 | 59.3 | 177.8 |
| 10 | 2036-11-11 | 320.0 | — | 1,515.0 | 1,398.0 | 3,233.0 | 3.2% | 1,422.5 | 646.6 | 775.9 | 388.0 | 388.0 | 124.6 | 65.8 | 197.5 |

### Owner cash and operating balance sheet

| P | NI | +D&A | −Capex | −WC | −Other | +Borrow | Owner cash | End NWC | Long assets | Invested capital | End debt | Owner capital | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (298.3) | 188.4 | 204.1 | 25.5 | 31.4 | 15.9 | **(355.0)** | 642.3 | 9,138.1 | 9,780.3 | 1,808.3 | 7,972.0 | (324.5) |
| 2 | (352.4) | 299.4 | 253.3 | 87.9 | 27.6 | 15.2 | **(406.6)** | 730.2 | 9,119.6 | 9,849.8 | 1,823.5 | 8,026.3 | (339.8) |
| 3 | (244.5) | 315.7 | 242.8 | 12.5 | 14.6 | (10.0) | **(208.8)** | 742.7 | 9,061.4 | 9,804.1 | 1,813.5 | 7,990.6 | (159.5) |
| 4 | (109.6) | 319.5 | 255.6 | 11.5 | 7.7 | (9.8) | **(74.7)** | 754.2 | 9,005.1 | 9,759.3 | 1,803.7 | 7,955.6 | (52.2) |
| 5 | 9.6 | 322.5 | 282.2 | 10.5 | 5.4 | (5.4) | **28.6** | 764.7 | 8,970.2 | 9,734.9 | 1,798.3 | 7,936.6 | 18.3 |
| 6 | 77.5 | 337.2 | 337.2 | 9.8 | 5.6 | 3.4 | **65.5** | 774.5 | 8,975.8 | 9,750.3 | 1,801.7 | 7,948.6 | 38.2 |
| 7 | 127.9 | 350.6 | 379.8 | 9.0 | 2.9 | 9.0 | **95.8** | 783.5 | 9,008.0 | 9,791.4 | 1,810.7 | 7,980.7 | 51.1 |
| 8 | 158.7 | 364.1 | 424.8 | 9.0 | 3.0 | 15.9 | **101.9** | 792.5 | 9,071.7 | 9,864.2 | 1,826.7 | 8,037.5 | 49.7 |
| 9 | 177.8 | 376.1 | 454.5 | 8.0 | 3.1 | 19.6 | **108.0** | 800.5 | 9,153.2 | 9,953.6 | 1,846.3 | 8,107.4 | 48.1 |
| 10 | 197.5 | 388.0 | 485.0 | 7.9 | 3.2 | 23.7 | **113.1** | 808.4 | 9,253.4 | 10,061.8 | 1,870.0 | 8,191.8 | 46.1 |

## O4 — Independent launcher

Drivers:

- Electron missions: `25` rising to `53`.
- Neutron missions: `0, 1, 2, 3, 5, 7, 9, 11, 12, 12`.
- Space Systems revenue: `$975m` rising to `$2,360m`.
- No Iridium revenue or debt; $3 billion of transaction-earmarked cash becomes excess.

### Period 1

| Metric | O4 model | Company guidance | Latest-quarter run rate | Target or signed evidence |
|---|---:|---:|---:|---|
| Revenue | $1,197.5m | $1,120m annualized midpoint | $1,071.3m | Backlog conversion; no Neutron revenue |
| Margin | 35.0% gross; (10.0%) EBITDA | 34%–36% GM; adjusted EBITDA loss midpoint 6.1% | 33.6% GM; (21.5%) policy EBITDA | Continued Neutron development |
| Capex | $167.7m | None | $124.4m | Neutron infrastructure and flight hardware |
| D&A | $89.8m | None | $86.9m | Existing asset and intangible schedule |
| Tax | $0 | None | $14.0m provision annualized | Losses and NOLs |

### Operating and income schedule

| P | End | Electron | Neutron | Space | Revenue | Growth | GP | OpEx ex D&A | EBITDA | D&A | EBIT | Interest | Tax | NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 222.5 | — | 975.0 | 1,197.5 | 35.8% | 419.1 | 538.9 | (119.8) | 89.8 | (209.6) | 1.0 | — | (210.6) |
| 2 | 2028-11-11 | 263.9 | 70.0 | 1,150.0 | 1,483.9 | 23.9% | 534.2 | 578.7 | (44.5) | 118.7 | (163.2) | 1.2 | — | (164.4) |
| 3 | 2029-11-11 | 306.9 | 144.0 | 1,350.0 | 1,800.9 | 21.4% | 684.3 | 612.3 | 72.0 | 153.1 | (81.0) | 1.3 | — | (82.3) |
| 4 | 2030-11-11 | 351.5 | 222.0 | 1,550.0 | 2,123.5 | 17.9% | 870.6 | 637.1 | 233.6 | 191.1 | 42.5 | 1.5 | 2.0 | 38.9 |
| 5 | 2031-11-11 | 397.7 | 380.0 | 1,750.0 | 2,527.7 | 19.0% | 1,112.2 | 682.5 | 429.7 | 227.5 | 202.2 | 1.7 | 20.1 | 180.5 |
| 6 | 2032-11-11 | 435.6 | 546.0 | 1,930.0 | 2,911.6 | 15.2% | 1,339.3 | 727.9 | 611.4 | 247.5 | 364.0 | 1.9 | 54.3 | 307.8 |
| 7 | 2033-11-11 | 474.7 | 720.0 | 2,100.0 | 3,294.7 | 13.2% | 1,548.5 | 757.8 | 790.7 | 263.6 | 527.2 | 2.0 | 105.0 | 420.1 |
| 8 | 2034-11-11 | 515.0 | 902.0 | 2,220.0 | 3,637.0 | 10.4% | 1,745.8 | 800.1 | 945.6 | 291.0 | 654.7 | 2.2 | 143.5 | 508.9 |
| 9 | 2035-11-11 | 546.0 | 984.0 | 2,300.0 | 3,830.0 | 5.3% | 1,838.4 | 804.3 | 1,034.1 | 306.4 | 727.7 | 2.3 | 174.1 | 551.3 |
| 10 | 2036-11-11 | 567.1 | 1,008.0 | 2,360.0 | 3,935.1 | 2.7% | 1,888.8 | 787.0 | 1,101.8 | 314.8 | 787.0 | 2.4 | 196.1 | 588.4 |

### Owner cash and operating balance sheet

| P | NI | +D&A | −Capex | −WC | −Other | +Borrow | Owner cash | End NWC | Long assets | Invested capital | End debt | Owner capital | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (210.6) | 89.8 | 167.7 | 78.9 | 18.0 | 1.9 | **(383.4)** | 609.8 | 1,172.6 | 1,782.4 | 19.3 | 1,763.1 | (350.5) |
| 2 | (164.4) | 118.7 | 267.1 | 63.0 | 17.8 | 2.5 | **(391.1)** | 672.8 | 1,338.8 | 2,011.6 | 21.7 | 1,989.8 | (326.8) |
| 3 | (82.3) | 153.1 | 360.2 | 63.4 | 18.0 | 3.1 | **(367.7)** | 736.2 | 1,563.9 | 2,300.1 | 24.9 | 2,275.2 | (280.9) |
| 4 | 38.9 | 191.1 | 403.5 | 58.1 | 17.0 | 3.1 | **(245.4)** | 794.2 | 1,793.3 | 2,587.5 | 28.0 | 2,559.5 | (171.4) |
| 5 | 180.5 | 227.5 | 429.7 | 60.6 | 15.2 | 3.0 | **(94.5)** | 854.9 | 2,010.7 | 2,865.5 | 31.0 | 2,834.5 | (60.3) |
| 6 | 307.8 | 247.5 | 436.7 | 53.7 | 11.6 | 2.8 | **55.9** | 908.6 | 2,211.6 | 3,120.2 | 33.7 | 3,086.4 | 32.6 |
| 7 | 420.1 | 263.6 | 444.8 | 46.0 | 9.9 | 2.6 | **185.6** | 954.6 | 2,402.7 | 3,357.2 | 36.3 | 3,320.9 | 99.0 |
| 8 | 508.9 | 291.0 | 454.6 | 41.1 | 7.3 | 2.3 | **299.2** | 995.7 | 2,573.6 | 3,569.2 | 38.6 | 3,530.7 | 145.9 |
| 9 | 551.3 | 306.4 | 471.1 | 23.2 | 7.7 | 2.1 | **357.9** | 1,018.8 | 2,745.9 | 3,764.8 | 40.7 | 3,724.1 | 159.6 |
| 10 | 588.4 | 314.8 | 484.0 | 12.6 | 7.9 | 2.1 | **400.8** | 1,031.4 | 2,923.0 | 3,954.4 | 42.7 | 3,911.7 | 163.4 |

## O5 — Core retrenchment

Drivers:

- Electron/HASTE remains approximately 23–25 missions annually.
- Neutron revenue is zero and development spending is wound down.
- Space Systems is approximately $0.9bn–$1.1bn annually.
- No Iridium operations or debt.

### Period 1

| Metric | O5 model | Company guidance | Latest-quarter run rate | Target or signed evidence |
|---|---:|---:|---:|---|
| Revenue | $1,152.5m | $1,120m annualized midpoint | $1,071.3m | Existing backlog; modest early retrenchment |
| Margin | 34.0% gross; (12.0%) EBITDA | 34%–36% GM | 33.6% GM; (21.5%) policy EBITDA | Neutron costs do not disappear immediately |
| Capex | $138.3m | None | $124.4m | Existing commitments and core maintenance |
| D&A | $86.4m | None | $86.9m | Existing assets |
| Tax | $0 | None | $14.0m annualized | Losses and NOLs |

### Operating and income schedule

| P | End | Electron | Space | Revenue | Growth | GP | OpEx ex D&A | EBITDA | D&A | EBIT | Interest | Tax | NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 222.5 | 930.0 | 1,152.5 | 30.7% | 391.9 | 530.2 | (138.3) | 86.4 | (224.7) | 1.0 | — | (225.8) |
| 2 | 2028-11-11 | 216.0 | 900.0 | 1,116.0 | (3.2%) | 379.4 | 446.4 | (67.0) | 78.1 | (145.1) | 1.1 | — | (146.2) |
| 3 | 2029-11-11 | 211.6 | 920.0 | 1,131.6 | 1.4% | 396.1 | 407.4 | (11.3) | 73.6 | (84.9) | 1.1 | — | (86.0) |
| 4 | 2030-11-11 | 216.2 | 950.0 | 1,166.2 | 3.1% | 419.8 | 373.2 | 46.6 | 70.0 | (23.3) | 1.1 | — | (24.5) |
| 5 | 2031-11-11 | 218.5 | 980.0 | 1,198.5 | 2.8% | 443.4 | 359.6 | 83.9 | 71.9 | 12.0 | 1.1 | 0.5 | 10.3 |
| 6 | 2032-11-11 | 220.8 | 1,000.0 | 1,220.8 | 1.9% | 463.9 | 354.0 | 109.9 | 73.2 | 36.6 | 1.1 | 3.5 | 31.9 |
| 7 | 2033-11-11 | 223.1 | 1,020.0 | 1,243.1 | 1.8% | 484.8 | 354.3 | 130.5 | 74.6 | 55.9 | 1.2 | 8.2 | 46.6 |
| 8 | 2034-11-11 | 225.4 | 1,040.0 | 1,265.4 | 1.8% | 493.5 | 348.0 | 145.5 | 75.9 | 69.6 | 1.2 | 12.3 | 56.1 |
| 9 | 2035-11-11 | 237.6 | 1,060.0 | 1,297.6 | 2.5% | 506.1 | 350.4 | 155.7 | 77.9 | 77.9 | 1.2 | 16.9 | 59.8 |
| 10 | 2036-11-11 | 240.0 | 1,080.0 | 1,320.0 | 1.7% | 514.8 | 343.2 | 171.6 | 79.2 | 92.4 | 1.2 | 22.8 | 68.4 |

### Owner cash and operating balance sheet

| P | NI | +D&A | −Capex | −WC | −Other | +Borrow | Owner cash | End NWC | Long assets | Invested capital | End debt | Owner capital | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (225.8) | 86.4 | 138.3 | 27.1 | 23.1 | 1.1 | **(326.7)** | 557.9 | 1,151.7 | 1,709.7 | 18.5 | 1,691.2 | (298.6) |
| 2 | (146.2) | 78.1 | 89.3 | (2.9) | 11.2 | 0.2 | **(165.4)** | 555.0 | 1,174.1 | 1,729.1 | 18.7 | 1,710.4 | (138.2) |
| 3 | (86.0) | 73.6 | 79.2 | 1.1 | 5.7 | 0.1 | **(98.3)** | 556.1 | 1,185.4 | 1,741.5 | 18.8 | 1,722.6 | (75.1) |
| 4 | (24.5) | 70.0 | 75.8 | 2.1 | 3.5 | 0.1 | **(35.7)** | 558.2 | 1,194.7 | 1,752.9 | 18.9 | 1,733.9 | (25.0) |
| 5 | 10.3 | 71.9 | 77.9 | 1.6 | 2.4 | 0.1 | **0.4** | 559.8 | 1,203.1 | 1,762.9 | 19.1 | 1,743.8 | 0.3 |
| 6 | 31.9 | 73.2 | 85.5 | 1.1 | 1.2 | 0.2 | **17.5** | 560.9 | 1,216.5 | 1,777.4 | 19.2 | 1,758.2 | 10.2 |
| 7 | 46.6 | 74.6 | 89.5 | 1.1 | 1.2 | 0.2 | **29.5** | 562.0 | 1,232.7 | 1,794.7 | 19.4 | 1,775.3 | 15.7 |
| 8 | 56.1 | 75.9 | 92.4 | 1.1 | 1.3 | 0.2 | **37.5** | 563.1 | 1,250.4 | 1,813.5 | 19.6 | 1,793.9 | 18.3 |
| 9 | 59.8 | 77.9 | 96.0 | 1.6 | 1.3 | 0.2 | **39.0** | 564.7 | 1,269.9 | 1,834.6 | 19.8 | 1,814.8 | 17.4 |
| 10 | 68.4 | 79.2 | 99.0 | 1.1 | 1.3 | 0.2 | **46.4** | 565.9 | 1,291.0 | 1,856.8 | 20.1 | 1,836.8 | 18.9 |

## O6 — Leveraged distress

O6 assumes the acquisition closes, Neutron does not produce revenue, consolidated EBITDA deteriorates and the September 2030 refinancing fails. Lenders provide no new investment funding. The common recovery is zero.

### Period 1

| Metric | O6 model | Company guidance | Latest-quarter run rate | Target or signed evidence |
|---|---:|---:|---:|---|
| Revenue | $1,570.3m | $1,120m annualized midpoint standalone | $1,071.3m standalone | Partial Iridium; no Neutron revenue |
| Margin | 35.0% gross; (5.0%) EBITDA | 34%–36% GM | 33.6% GM; (21.5%) policy EBITDA | Integration and contract stress |
| Capex | $235.5m | None | $124.4m standalone | Network/Neutron commitments persist before default |
| D&A | $188.4m | None | $86.9m standalone | Acquired assets |
| Tax | $0 | None | $14.0m annualized | Pretax loss |

### Pre-default schedule

| P | End | Electron | Space | Network | Revenue | GP | EBITDA | D&A | EBIT | Interest | NI | Capex | WC | Other | Borrow | Owner cash | End debt | Invested capital | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 222.5 | 975.0 | 372.8 | 1,570.3 | 549.6 | (78.5) | 188.4 | (267.0) | 62.7 | (329.7) | 235.5 | 34.1 | 31.4 | — | **(442.3)** | 1,792.4 | 9,820.3 | (404.3) |
| 2 | 2028-11-11 | 230.0 | 1,000.0 | 1,048.7 | 2,278.7 | 774.8 | (182.3) | 273.4 | (455.7) | 121.0 | (576.7) | 296.2 | 106.3 | 45.6 | — | **(751.3)** | 1,792.4 | 9,994.9 | (627.9) |
| 3 | 2029-11-11 | 235.0 | 980.0 | 1,032.3 | 2,247.3 | 696.7 | (269.7) | 269.7 | (539.4) | 121.0 | (660.3) | 224.7 | (3.1) | 33.7 | — | **(646.0)** | 1,792.4 | 9,980.5 | (493.5) |
| 4 | 2030-11-11 | 220.8 | 900.0 | 986.3 | 2,107.1 | 590.0 | (316.1) | 252.8 | (568.9) | 121.0 | (689.9) | 105.4 | (7.0) | 21.1 | — | **(556.5)** | 1,792.4 | 9,847.1 | (388.6) |

PV of pre-default owner cash is **$(1,914.3)m**. Adding $1,172.2 million excess assets leaves **$(742.1)m** before the transaction-share allocation. The unfloored value attributable to current holders is **$(1.0225) per share**; the common-equity floor therefore produces **$0**.

## Terminal economics

Period 11 is the explicit terminal-growth year used to compute terminal value from period 10.

| Outcome | Terminal revenue | EBITDA margin | D&A | Capex | WC investment | Other reinvestment | Owner cash | Owner-cash margin | Net investment | Reinvestment rate | `g / rate` RONIC | Balance-sheet RONIC | Comparison with r |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| O1 | 8,227.8 | 36.0% | 658.2 | 1,168.3 | 28.8 | 24.7 | 1,149.6 | 14.0% | 563.6 | 32.62% | 9.20% | 8.93% | Below 9.39% |
| O2 | 5,688.8 | 29.0% | 512.0 | 756.6 | 19.9 | 11.4 | 522.1 | 9.2% | 275.9 | 32.33% | 9.28% | 9.01% | Below 9.39% |
| O3 | 3,330.0 | 24.0% | 399.6 | 499.5 | 7.8 | 3.3 | 118.4 | 3.6% | 111.0 | 37.03% | 8.10% | 7.86% | Below 9.39% |
| O4 | 4,053.2 | 28.0% | 324.3 | 498.5 | 14.2 | 8.1 | 411.6 | 10.2% | 196.6 | 32.33% | 9.28% | 9.01% | Below 9.39% |
| O5 | 1,359.6 | 13.0% | 81.6 | 102.0 | 2.0 | 1.4 | 47.0 | 3.5% | 23.7 | 33.25% | 9.02% | 8.76% | Below 9.39% |
| O6 | — | — | — | — | — | — | — | — | — | — | — | — | No terminal value |

No terminal return requires assuming a Research-stage moat beyond its evidenced end condition. Rocket Lab’s historical consolidated return on operating capital is negative, so the terminal returns represent substantial improvement but do not assume perpetual excess returns.

## Valuation bridge and sensitivities

| Outcome | Explicit-period PV | Terminal PV | Excess assets | Equity before transaction-share claim | Transaction-share claim | Current-holder equity | Per share | Net borrowing zero | `r − 100 bp` | `r + 100 bp` | Period-6 ratios held through P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,045.1 | 7,332.6 | 1,172.2 | 9,550.0 | (446.2) | 9,103.8 | **13.1587** | 11.8642 | 16.3793 | 10.8548 | 11.8291 |
| O2 | (248.5) | 3,330.4 | 1,172.2 | 4,254.1 | (198.7) | 4,055.4 | **5.8617** | 5.2149 | 7.2981 | 4.8405 | 3.8151 |
| O3 | (624.5) | 755.0 | 1,172.2 | 1,302.8 | (60.9) | 1,241.9 | **1.7950** | 1.5667 | 2.1109 | 1.5732 | 1.6131 |
| O4 | (589.5) | 2,625.5 | 4,172.2 | 6,208.3 | — | 6,208.3 | **8.9734** | 8.9455 | 10.1429 | 8.1464 | 5.5974 |
| O5 | (456.0) | 299.8 | 4,172.2 | 4,016.0 | — | 4,016.0 | **5.8047** | 5.8013 | 5.9316 | 5.7168 | 5.4383 |
| O6 | (1,914.3) | — | 1,172.2 | (742.1) | — | Negative | **0.0000** | 0.0000 | 0.0000 | 0.0000 | N/A |

The pre-fade sensitivity holds period-6 total revenue growth, gross margin, EBITDA margin, D&A, capex, working-capital, other-reinvestment, tax and interest assumptions through period 10; terminal growth remains 3%. In O1 and O2, retaining period-6 margins and reinvestment ratios offsets the benefit of higher unfaded revenue, producing lower value than the central margin-and-capex fade.

## Limitations

- The transaction closing date, purchase-price allocation and precise exchange ratio remain unknown.
- The central transaction-share claim uses the midpoint of the contractual share range without reference to the market quotation.
- Segment operating expenses and invested capital are not reported, so segment EBITDA paths are judgments reconciled only at consolidated level.
- Neutron has no demonstrated unit cost, reuse rate or realized margin.
- The model assumes solvent outcomes refinance the September 2030 term loan at 6.75%; O6 captures failure to refinance.
- The unfiled 42-day cash adjustment is estimated from guidance and run rates.
- Terminal value supplies a large proportion of O1 and O2 value, making them especially sensitive to `r`, reinvestment and late-period margin evidence.
- O6 recovery cannot be established from a filed liquidation appraisal; zero is a conservative judgment rather than a sourced fact.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated network | 23% | **$13.1587** |
| O2 | Balanced platform | 35% | **$5.8617** |
| O3 | Network-led reset | 16% | **$1.7950** |
| O4 | Independent launcher | 12% | **$8.9734** |
| O5 | Core retrenchment | 8% | **$5.8047** |
| O6 | Leveraged distress | 6% | **$0.0000** |
| **Probability-weighted scenario value** |  | **100%** | **$6.9065** |