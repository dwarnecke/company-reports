Constants — `r = 0.0956 = 0.0515` U.S. Treasury nominal 10-year par yield on November 13, 2026 ([Daily Treasury Par Yield Curve Rates, 11/13/2026 row and 10-year methodology](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 0.0441` Damodaran monthly implied U.S. ERP on November 1, 2026, trailing 12 months with adjusted payout ([Damodaran, Equity Risk Premiums, line “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 14, 2026; diluted shares `177.382160 million`; excess assets `$73 million`; `L = $108,232m debt / $137,979m invested capital = 0.78440922`; schedules are USD millions except per-share values, monthly ARPU and customer/line counts in millions.

# CHTR forward DCF model

`S` means sourced fact, `D` a reproduced calculation and `J` a judgment. Calculations were run with decimal arithmetic in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261115T041727Z-2ade/workings/03-model-dcf.ps1), SHA-256 `C55F05BFEDAAECA8736D3AAD182D99756C54613B6220F753035A8110F7E4B57A`. Displayed schedules are rounded; valuation used unrounded figures.

## Findings that affect the model

No new evidence contradicts the five weigh-stage outcomes or their probabilities, so all IDs and probabilities are retained unchanged. Valuation results did not feed back into those judgments.

Two reconciliations matter:

1. **Correction to research:** September 30 EIP receivables were approximately `$2.7bn`—`$1.4bn` current plus `$1.3bn` noncurrent—not `$2.4bn`. The `$1.696bn` asset-linked facility therefore funded approximately `62.81%`, not `70.67%`. It remains an operating liability rather than debt; its approximate `$82.4m` annual funding cost is included in cash EBITDA assumptions. [Charter Q3 2026 10-Q, Note 7 and Note 11, lines 638–641 and 805–806](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm). **S/D**

2. The mandated `177.382m` diluted count includes approximately `12.6m` shares underlying Cox’s preferred units. Deducting their `$412.5m` annual cash dividend while also using those shares would count the preferred claim twice. The schedules therefore show the dividend and an equal if-converted add-back, producing no net common-equivalent deduction. In distress, the preferred remains senior and common recovery is still zero. [Charter Q3 2026 10-Q, Note 9, lines 716–720 and diluted-EPS discussion lines 900–902](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm). **S/D**

## Common construction

The September 30 operating capital stack is:

| Opening operating balance | Amount | Type |
|---|---:|---|
| Debt: current 1,990 + long-term 105,062 + deferred-payment borrowing 1,180 | 108,232 | D |
| Total equity, including preferred NCI | 29,820 | S |
| Less excess cash | (73) | D/J |
| Invested capital | 137,979 | D |
| Debt share `L` | 78.440922% | D |
| Depreciable assets: PP&E 62,786 + customer relationships 6,091 | 68,877 | D |
| Operating NWC | (2,686) | D |
| Other operating capital, balancing amount | 71,788 | D |

The source balance sheet reports `$573m` cash, `$62.786bn` PP&E, `$6.091bn` customer relationships, `$107.052bn` carrying debt and `$29.820bn` equity. The `$1.180bn` deferred-payment balance is interest-bearing and financing cash flows, so it is included in debt. [Charter Q3 2026 10-Q, balance sheet lines 150–184 and Note 5 lines 552–585](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm). **S/D**

Period 1 is November 15, 2026–November 14, 2027: `47/365` of a Q4 2026 run-rate plus `318/365` of calendar 2027. Later receipts occur at each anniversary-period end. Cash generated during the 45 days from September 30 to the valuation date is not discounted as a future receipt: projected owner cash is applied to debt, while operating invested capital is rolled by prorated net investment. The `$73m` excess asset is therefore not credited twice.

The Q3 pro forma product bases are annualized directly from the filing: Internet `$28,388m`, mobile service `$4,632m`, video `$14,436m`, voice `$1,464m`, commercial `$10,764m`, advertising `$1,948m`, other `$4,388m`; total `$66,020m`. Q3 pro forma revenue by product is reported in the earnings-release table. [Charter Q3 2026 earnings release, pp. 5–7 and alternative presentation, lines 140–160 and 423–441](https://www.sec.gov/Archives/edgar/data/1271834/000109166726000072/chtrex991earningsrelease93.htm). **S/D**

The common owner-cash bridge in every going-concern period is:

`NI attributable to common-equivalent holders + D&A − capex − WC investment − other reinvestment + net borrowing`.

SBC remains an expense and is not added back. For O1–O4, `net borrowing = L × (capex − D&A + WC investment + other reinvestment)`. Gross contractual maturities are assumed refinanced; only net investment borrowing changes debt. O5 instead assumes no refinancing and repays contractual maturities until restructuring.

## Period-1 comparisons

The latest-quarter comparator is `$66.020bn` revenue, `40.37%` adjusted EBITDA margin excluding transition costs and `40.24%` after reclassifying the EIP facility cost into operations, `$12.808bn` annualized capex excluding transition capex and `$12.176bn` annualized D&A. The weighted period-1 capex indication is:

`47/365 × $13.0bn + 318/365 × $11.0bn = $11.258bn`.

Management’s official release gives the `$13.0bn` 2026 capex guide. On the call, management expected 2027 capex at or below `$11bn`, nearly half of transaction-synergy run-rate during H1 2027, 90% within 24 months, and `$2bn` of separate savings over 18 months. [Earnings release, lines 219–230](https://www.sec.gov/Archives/edgar/data/1271834/000109166726000072/chtrex991earningsrelease93.htm); [Q3 call, lines 180–191](https://stockanalysis.com/stocks/chtr/transcripts/715107-q3-2026/). **S**

The accounting-tax run-rate is not meaningfully observable from Q3 because the quarter contains the franchise-impairment tax benefit and acquisition accounting. The model instead uses approximately `23%`, versus FY2023–FY2025 effective rates of `23.2%`, `22.0%` and `22.7%`. [2025 10-K, Note 18, lines 3218–3246](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm). **S/J**

### O1 period 1

| Line | O1 forecast | Guidance | Latest-quarter annualized | Management target/contract |
|---|---:|---:|---:|---|
| Revenue | 66,136 | None | 66,020 | Increase connects while maintaining ARPU; no amount |
| Cash EBITDA margin | 41.0% | None | 40.24% | Synergy/savings programs, but no margin target |
| Capex | 11,100 | 11,258 weighted indication | 12,808 | 2027 at or below 11,000 |
| D&A | 12,000 | None | 12,176 | None |
| Tax | 23.0%; 1,848 | Accounting tax not guided | Q3 not meaningful; FY2025 rate 22.69% | 2026 cash tax guide 500–800, not comparable |

### O2 period 1

| Line | O2 forecast | Guidance | Latest-quarter annualized | Management target/contract |
|---|---:|---:|---:|---|
| Revenue | 65,485 | None | 66,020 | No quantitative revenue target |
| Cash EBITDA margin | 40.0% | None | 40.24% | Identified savings offset runoff |
| Capex | 11,300 | 11,258 weighted indication | 12,808 | 2027 at or below 11,000 |
| D&A | 12,000 | None | 12,176 | None |
| Tax | 23.0%; 1,612 | Accounting tax not guided | FY2025 rate 22.69% proxy | 2026 cash-tax guide only |

### O3 period 1

| Line | O3 forecast | Guidance | Latest-quarter annualized | Management target/contract |
|---|---:|---:|---:|---|
| Revenue | 64,943 | None | 66,020 | No quantitative target |
| Cash EBITDA margin | 38.5% | None | 40.24% | Savings partly reinvested in retention/service |
| Capex | 12,000 | 11,258 weighted indication | 12,808 | Above 2027 indication |
| D&A | 12,000 | None | 12,176 | None |
| Tax | 23.0%; 1,280 | Accounting tax not guided | FY2025 rate 22.69% proxy | 2026 cash-tax guide only |

O3 capex is `6.6%` above the period-1 indication, exceeding the required 2% explanation threshold. The outcome’s causal mechanism is continued customer-equipment, network and competitive spending; management itself says capex depends on network evolution and business growth. [Earnings release, lines 222–230](https://www.sec.gov/Archives/edgar/data/1271834/000109166726000072/chtrex991earningsrelease93.htm). **J**

### O4 period 1

| Line | O4 forecast | Guidance | Latest-quarter annualized | Management target/contract |
|---|---:|---:|---:|---|
| Revenue | 63,997 | None | 66,020 | No quantitative target |
| Cash EBITDA margin | 36.5% | None | 40.24% | Reset fails to arrest economic erosion |
| Capex | 12,000 | 11,258 weighted indication | 12,808 | Above 2027 indication |
| D&A | 11,800 | None | 12,176 | None |
| Tax | 23.0%; 825 | Accounting tax not guided | FY2025 rate 22.69% proxy | 2026 cash-tax guide only |

O4 capex is also `6.6%` above the weighted indication. Network reliability and competitive upgrades cannot fall proportionately with customers in this outcome. **J**

### O5 period 1

| Line | O5 forecast | Guidance | Latest-quarter annualized | Management target/contract |
|---|---:|---:|---:|---|
| Revenue | 62,519 | None | 66,020 | No quantitative target |
| Cash EBITDA margin | 33.0% | None | 40.24% | No distress-case target |
| Capex | 10,500 | 11,258 weighted indication | 12,808 | Capex is cut for lack of funding |
| D&A | 11,500 | None | 12,176 | None |
| Tax | 0%; 0 | Accounting tax not guided | FY2025 rate not applicable to losses | None |

O5’s margin is `18.0%` below the Q3 cash-margin run-rate, exceeding the 10% explanation threshold. That is the outcome mechanism: continuing customer loss, integration failure and refinancing stress compress EBITDA before the 2030 maturity wall. **J**

# Assumption register

| Assumption | Definition and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Revenue starting point | Q3 pro forma annualized by product; Internet customers 34.314m, mobile lines 13.452m, video customers 13.801m | All | Filing/release **S**; one-quarter annualization is a limitation |
| O1 customer drivers | Internet customer growth −1% in P1, positive by P3, +1% P10; mobile lines +14% fading to +2%; video customers −4% fading to +1% | O1 | Cox sales response, mobile growth and management reset support mechanism; magnitude **J** |
| O2 customer drivers | Internet customers −2% P1 fading to +0.2%; mobile lines +12% fading to +1%; video −5% fading to +0.4% | O2 | Current losses plus retained network relevance; magnitude **J** |
| O3 customer drivers | Internet units roughly stabilize, but ARPU initially −1.5%; mobile growth fades; video losses persist | O3 | Pricing and defensive-spending mechanism **J** |
| O4 customer drivers | Internet customers −3.5% initially, fading to −1%; video −8% initially; commercial becomes negative | O4 | Persistent fiber/FWA displacement mechanism **J** |
| O5 customer drivers | Internet customers −5% to −8%; video −10% to −16%; commercial and mobile eventually contract | O5 | Distress mechanism **J** |
| Cash EBITDA margin | O1 41%→44%; O2 40%→41%; O3 38.5%→36%; O4 36.5%→30%; O5 33%→24% before restructuring | By outcome | Q3 cash comparator 40.24%; synergy and cost targets are prospective |
| D&A | P1 near annualized Q3; O1 fades to 12.5% and O2 to 15.8% as acquisition customer intangibles age; O3/O4 remain elevated | By outcome | Cox customer relationships have a seven-year weighted life. [10-Q, acquisition accounting, lines 441–447](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm). **S/J** |
| Capex | O1 16.8%→16.0%; O2 17.2%→18.0%; O3 18.2%→19.5%; O4 18.5%→18.0% | O1–O4 | FY2021–FY2025 history 14.8%–21.3%; 2026 guide and 2027 indication; allocation between maintenance/growth remains undisclosed |
| Working capital | O1 0.45%→0.20% of revenue; O2 0.30%→0.10%; O3 fades to zero; O4/O5 release WC as revenue contracts | All | Historical cash-flow ratios ranged from a release to 1.9%; timing uncertainty high |
| Other reinvestment | 0.10%–0.30% of revenue | All | Owner-funded portion of device/EIP and systems investment not captured in capex; **J** |
| SBC | Generally 1.0% of revenue, falling in O4/O5 | All | Five-year history 0.83%–1.27%; SBC remains in NI |
| Tax | 23% in O1–O3; O4 falls as losses emerge; O5 zero | All | FY2023–FY2025 effective rates; future partnership allocations are uncertain |
| Recurring other expense | 0.45% of revenue initially, fading by outcome | All | Includes Xumo/equity-method and recurring nonoperating costs; transaction gains and impairments excluded |
| Interest rate | O1 5.7%→6.0%; O2 5.8%→6.3%; O3 6.0%→7.0%; O4 6.5%→9.0%; O5 7.5%→12% | All | Existing weighted cost 5.3%; August issues carried 6.05%–7.85% coupons. [10-Q Note 6, lines 589–612](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm). Later spreads **J** |
| Financing share | `L=78.440922%` of net investment | O1–O4 | Policy formula using latest operating balance sheet **D** |
| Existing maturities | Gross maturities refinanced in O1–O4; O5 receives no new refinancing and pays 2,305, 6,516, 7,183 and 16,588 in P1–P4 | All | Company debt schedule pp. 8–9; O5 availability **J** |
| Terminal growth | O1 2.25%; O2 1.5%; O3 0.5%; O4 −1.0% | O1–O4 | All are below the September 2026 FOMC’s 2% longer-run real-GDP and 2% inflation medians combined. [Federal Reserve SEP, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm). **J** |
| Shares | 177.382160m held constant | All | Q3 debt/share schedule pp. 8–9 **S/D**; no buyback accretion |
| Excess assets | 73 | All | 573 cash less 500 minimum operating cash **D/J** |
| O5 recovery | Zero common recovery | O5 | Debt, preferred claims and continuing negative owner cash exhaust common value; **J** |

# O1 — Convergence recovery

Spectrum pricing, service improvement and product attachment restore Internet growth; mobile and commercial growth more than offset video/voice erosion. P10 owner cash is `$12.814bn`, `15.9%` of revenue. Debt/EBITDA reaches approximately `3.32×`.

In the driver table, cells for Internet, mobile and video are `units / monthly ARPU / revenue`.

| P / end date | Internet | Mobile | Video | Voice | Commercial | Ads | Other | Total revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-14 | 34.0 / 68.94 / 28,132 | 15.3 / 28.98 / 5,265 | 13.2 / 85.42 / 13,664 | 1,385 | 10,959 | 1,948 | 4,784 | 66,136 |
| 2 / 2028-11-14 | 34.0 / 69.29 / 28,272 | 17.2 / 29.27 / 5,956 | 12.9 / 84.57 / 13,121 | 1,315 | 11,233 | 1,987 | 5,167 | 67,052 |
| 3 / 2029-11-14 | 34.3 / 69.77 / 28,755 | 18.9 / 29.56 / 6,617 | 12.6 / 84.57 / 12,859 | 1,263 | 11,569 | 2,037 | 5,477 | 68,577 |
| 4 / 2030-11-14 | 34.8 / 70.26 / 29,390 | 20.4 / 29.86 / 7,218 | 12.5 / 84.99 / 12,794 | 1,225 | 11,917 | 2,088 | 5,751 | 70,383 |
| 5 / 2031-11-14 | 35.3 / 70.75 / 30,040 | 21.6 / 30.16 / 7,728 | 12.5 / 85.42 / 12,858 | 1,200 | 12,250 | 2,140 | 5,981 | 72,197 |
| 6 / 2032-11-14 | 35.9 / 71.25 / 30,704 | 22.7 / 30.31 / 8,155 | 12.5 / 85.84 / 12,922 | 1,188 | 12,569 | 2,191 | 6,190 | 73,920 |
| 7 / 2033-11-14 | 36.3 / 71.82 / 31,352 | 23.6 / 30.46 / 8,523 | 12.5 / 86.27 / 13,052 | 1,188 | 12,883 | 2,242 | 6,376 | 75,616 |
| 8 / 2034-11-14 | 36.8 / 72.46 / 32,014 | 24.3 / 30.61 / 8,823 | 12.6 / 86.71 / 13,209 | 1,194 | 13,192 | 2,291 | 6,548 | 77,271 |
| 9 / 2035-11-14 | 37.2 / 73.19 / 32,690 | 24.9 / 30.77 / 9,089 | 12.7 / 87.14 / 13,381 | 1,206 | 13,496 | 2,341 | 6,712 | 78,915 |
| 10 / 2036-11-14 | 37.6 / 74.07 / 33,413 | 25.4 / 30.92 / 9,317 | 12.8 / 87.57 / 13,582 | 1,224 | 13,792 | 2,393 | 6,866 | 80,588 |

| P | Revenue | Cash EBITDA | SBC | D&A | EBIT | Interest | Other | Tax | NI-CE | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 66,136 | 27,116 / 41% | 661 | 12,000 | 14,455 | 6,123 | 298 | 1,848 | 6,187 | 11,100 | 298 | 99 | (395) | 6,295 | 1.10 | 5,746 |
| 2 | 67,052 | 28,162 / 42% | 671 | 11,667 | 15,824 | 6,207 | 268 | 2,150 | 7,199 | 11,064 | 268 | 101 | (184) | 7,249 | 1.20 | 6,039 |
| 3 | 68,577 | 29,488 / 43% | 686 | 11,315 | 17,487 | 6,303 | 240 | 2,517 | 8,427 | 11,110 | 240 | 103 | 108 | 8,397 | 1.32 | 6,385 |
| 4 | 70,383 | 30,968 / 44% | 704 | 10,909 | 19,355 | 6,416 | 211 | 2,927 | 9,800 | 11,261 | 211 | 106 | 524 | 9,656 | 1.44 | 6,702 |
| 5 | 72,197 | 31,767 / 44% | 722 | 10,613 | 20,432 | 6,448 | 195 | 3,172 | 10,618 | 11,407 | 181 | 108 | 850 | 10,384 | 1.58 | 6,578 |
| 6 | 73,920 | 32,525 / 44% | 739 | 10,349 | 21,437 | 6,499 | 185 | 3,393 | 11,360 | 11,605 | 163 | 111 | 1,200 | 11,030 | 1.73 | 6,378 |
| 7 | 75,616 | 33,271 / 44% | 756 | 10,208 | 22,307 | 6,571 | 174 | 3,579 | 11,983 | 11,872 | 151 | 113 | 1,513 | 11,567 | 1.89 | 6,105 |
| 8 | 77,271 | 33,999 / 44% | 773 | 10,045 | 23,181 | 6,662 | 170 | 3,760 | 12,589 | 12,209 | 155 | 116 | 1,909 | 12,065 | 2.08 | 5,812 |
| 9 | 78,915 | 34,722 / 44% | 789 | 10,022 | 23,911 | 6,776 | 166 | 3,903 | 13,066 | 12,547 | 158 | 118 | 2,198 | 12,462 | 2.27 | 5,479 |
| 10 | 80,588 | 35,459 / 44% | 806 | 10,074 | 24,579 | 6,908 | 161 | 4,027 | 13,483 | 12,894 | 161 | 121 | 2,434 | 12,814 | 2.49 | 5,142 |

P1 bridge: `6,186.5 + 12,000 − 11,100 − 297.6 − 99.2 − 394.7 = 6,295.0`.

| P | Depreciable assets | NWC | Other operating capital | Invested capital | Debt | Equity capital |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 67,866 | (2,352) | 71,899 | 137,414 | 107,017 | 30,397 |
| 2 | 67,263 | (2,084) | 72,000 | 137,179 | 106,833 | 30,346 |
| 3 | 67,057 | (1,844) | 72,103 | 137,316 | 106,941 | 30,376 |
| 4 | 67,409 | (1,632) | 72,209 | 137,985 | 107,465 | 30,520 |
| 5 | 68,203 | (1,452) | 72,317 | 139,068 | 108,314 | 30,753 |
| 6 | 69,460 | (1,289) | 72,428 | 140,598 | 109,515 | 31,083 |
| 7 | 71,123 | (1,138) | 72,541 | 142,526 | 111,027 | 31,499 |
| 8 | 73,287 | (983) | 72,657 | 144,960 | 112,937 | 32,024 |
| 9 | 75,812 | (826) | 72,775 | 147,762 | 115,134 | 32,628 |
| 10 | 78,633 | (664) | 72,896 | 150,864 | 117,568 | 33,297 |

Terminal run-rate: revenue `82,401`; growth `2.25%`; margin `44%`; D&A `10,300`; capex `13,184`; WC investment `165`; other reinvestment `124`; net investment `3,172`; NOPAT `19,352`; reinvestment rate `16.39%`; implied new-capital return `13.72%`; balance-sheet incremental return `13.42%`; owner cash `13,109`; terminal value `179,336`; PV terminal `71,969`.

The return above `r=9.56%` is supported only by the research-stage structural moat “installed local fixed network and service density,” supplemented by purchasing scale. It ends if overbuild, wireless/satellite substitution or utilization loss destroys the network-density cost benefit.

Valuation:

| Measure | Value |
|---|---:|
| PV explicit owner cash | 60,366 |
| PV terminal | 71,969 |
| Excess assets | 73 |
| Equity value | 132,408 |
| Per share | **$746.46** |
| Per share with net borrowing set to zero | **$658.81** |
| `r − 100bp` / `r + 100bp` | $873.23 / $650.50 |
| P5-ratios-held sensitivity | $724.32 |

# O2 — Managed runoff

Internet units decline modestly while mobile, commercial revenue and cost removal preserve economics. P10 owner cash is `$6.804bn`, `9.7%` of revenue; debt/EBITDA remains approximately `3.83×`.

| P / end date | Internet | Mobile | Video | Voice | Commercial | Ads | Other | Total revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-14 | 33.6 / 68.94 / 27,875 | 15.1 / 28.84 / 5,158 | 13.1 / 85.42 / 13,536 | 1,371 | 10,910 | 1,930 | 4,705 | 65,485 |
| 2 / 2028-11-14 | 33.1 / 69.15 / 27,539 | 16.6 / 28.98 / 5,702 | 12.6 / 84.57 / 12,864 | 1,289 | 11,128 | 1,930 | 4,987 | 65,440 |
| 3 / 2029-11-14 | 32.8 / 69.43 / 27,373 | 17.9 / 29.13 / 6,189 | 12.2 / 83.72 / 12,354 | 1,225 | 11,351 | 1,950 | 5,237 | 65,677 |
| 4 / 2030-11-14 | 32.5 / 69.77 / 27,290 | 19.0 / 29.27 / 6,593 | 12.0 / 83.31 / 12,046 | 1,176 | 11,578 | 1,979 | 5,446 | 66,107 |
| 5 / 2031-11-14 | 32.3 / 70.12 / 27,262 | 19.9 / 29.42 / 6,957 | 11.8 / 83.31 / 11,865 | 1,140 | 11,809 | 2,009 | 5,610 | 66,652 |
| 6 / 2032-11-14 | 32.2 / 70.47 / 27,261 | 20.7 / 29.57 / 7,271 | 11.7 / 83.31 / 11,747 | 1,118 | 12,022 | 2,039 | 5,750 | 67,207 |
| 7 / 2033-11-14 | 32.1 / 70.89 / 27,342 | 21.3 / 29.71 / 7,527 | 11.6 / 83.31 / 11,688 | 1,106 | 12,226 | 2,069 | 5,865 | 67,824 |
| 8 / 2034-11-14 | 32.0 / 71.39 / 27,479 | 21.8 / 29.86 / 7,716 | 11.6 / 83.47 / 11,711 | 1,101 | 12,422 | 2,100 | 5,971 | 68,499 |
| 9 / 2035-11-14 | 32.0 / 71.96 / 27,698 | 22.1 / 30.01 / 7,871 | 11.6 / 83.72 / 11,770 | 1,101 | 12,608 | 2,132 | 6,066 | 69,246 |
| 10 / 2036-11-14 | 32.1 / 72.54 / 27,976 | 22.3 / 30.16 / 7,989 | 11.7 / 84.06 / 11,864 | 1,106 | 12,797 | 2,164 | 6,157 | 70,054 |

| P | Revenue | Cash EBITDA | SBC | D&A | EBIT | Interest | Other | Tax | NI-CE | Capex | WC | Other reinv. | Net borrowing | Owner cash | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 65,485 | 26,194 / 40% | 655 | 12,000 | 13,539 | 6,236 | 295 | 1,612 | 5,396 | 11,300 | 196 | 98 | (318) | 5,484 | 1.10 | 5,005 |
| 2 | 65,440 | 26,503 / 40.5% | 654 | 11,779 | 14,070 | 6,432 | 275 | 1,694 | 5,670 | 11,125 | 164 | 98 | (334) | 5,728 | 1.20 | 4,772 |
| 3 | 65,677 | 26,928 / 41% | 657 | 11,559 | 14,712 | 6,642 | 263 | 1,796 | 6,011 | 11,034 | 131 | 99 | (347) | 5,960 | 1.32 | 4,532 |
| 4 | 66,107 | 27,104 / 41% | 661 | 11,370 | 15,073 | 6,714 | 251 | 1,865 | 6,243 | 11,040 | 99 | 99 | (417) | 6,058 | 1.44 | 4,204 |
| 5 | 66,652 | 27,327 / 41% | 667 | 11,197 | 15,464 | 6,688 | 233 | 1,965 | 6,578 | 11,197 | 67 | 100 | 131 | 6,542 | 1.58 | 4,144 |
| 6 | 67,207 | 27,555 / 41% | 672 | 11,089 | 15,794 | 6,696 | 222 | 2,042 | 6,834 | 11,425 | 67 | 101 | 395 | 6,725 | 1.73 | 3,889 |
| 7 | 67,824 | 27,808 / 41% | 678 | 10,987 | 16,143 | 6,721 | 204 | 2,120 | 7,098 | 11,734 | 68 | 102 | 719 | 6,901 | 1.89 | 3,642 |
| 8 | 68,499 | 28,085 / 41% | 685 | 10,960 | 16,440 | 6,766 | 192 | 2,181 | 7,301 | 12,056 | 68 | 103 | 964 | 7,002 | 2.08 | 3,373 |
| 9 | 69,246 | 28,391 / 41% | 692 | 11,010 | 16,688 | 6,827 | 180 | 2,227 | 7,454 | 12,326 | 69 | 104 | 1,107 | 7,072 | 2.27 | 3,109 |
| 10 | 70,054 | 28,722 / 41% | 701 | 11,068 | 16,954 | 6,896 | 175 | 2,273 | 7,610 | 12,610 | 70 | 105 | 1,292 | 7,184 | 2.49 | 2,883 |

P1 bridge: `5,396.4 + 12,000 − 11,300 − 196.5 − 98.2 − 317.9 = 5,483.8`.

| P | Depreciable assets | NWC | Other capital | Invested capital | Debt | Equity capital |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 68,091 | (2,465) | 71,898 | 137,524 | 107,203 | 30,321 |
| 2 | 67,436 | (2,302) | 71,997 | 137,131 | 106,869 | 30,262 |
| 3 | 66,911 | (2,170) | 72,095 | 136,836 | 106,522 | 30,314 |
| 4 | 66,581 | (2,071) | 72,194 | 136,704 | 106,105 | 30,599 |
| 5 | 66,581 | (2,005) | 72,294 | 136,870 | 106,236 | 30,634 |
| 6 | 66,917 | (1,937) | 72,395 | 137,375 | 106,631 | 30,744 |
| 7 | 67,664 | (1,870) | 72,497 | 138,291 | 107,350 | 30,941 |
| 8 | 68,759 | (1,801) | 72,599 | 139,557 | 108,314 | 31,243 |
| 9 | 70,075 | (1,732) | 72,703 | 141,047 | 109,421 | 31,626 |
| 10 | 71,617 | (1,662) | 72,808 | 142,763 | 110,713 | 32,050 |

Terminal run-rate: revenue `71,105`; growth `1.5%`; margin `41%`; D&A `11,235`; capex `12,799`; WC `71`; other reinvestment `107`; net investment `1,742`; NOPAT `13,250`; reinvestment rate `13.15%`; implied new-capital return `11.41%`; balance-sheet incremental return `11.24%`; owner cash `7,338`; terminal value `91,036`; PV terminal `36,534`.

The modest return above `r` relies on the same installed-network efficient-scale moat. The smaller spread reflects continuing demand erosion.

| Measure | Value |
|---|---:|
| PV explicit owner cash | 39,815 |
| PV terminal | 36,534 |
| Excess assets | 73 |
| Equity value | 76,422 |
| Per share | **$430.83** |
| Per share with net borrowing zero | **$389.32** |
| `r − 100bp` / `r + 100bp` | $493.21 / $382.27 |
| P5-ratios-held sensitivity | $423.22 |

# O3 — Costly defense

Connectivity units stabilize only through lower effective pricing and continued network/customer spending. P10 owner cash is `$1.584bn`, `2.5%` of revenue; debt/EBITDA rises to approximately `4.87×`.

| P / end date | Internet | Mobile | Video | Voice | Commercial | Ads | Other | Total revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-14 | 34.0 / 67.91 / 27,751 | 14.7 / 28.69 / 5,009 | 13.0 / 85.42 / 13,408 | 1,358 | 10,861 | 1,930 | 4,626 | 64,943 |
| 2 / 2028-11-14 | 33.7 / 67.02 / 27,198 | 15.7 / 28.55 / 5,332 | 12.3 / 83.72 / 12,483 | 1,263 | 10,970 | 1,921 | 4,811 | 63,978 |
| 3 / 2029-11-14 | 33.6 / 66.35 / 26,792 | 16.5 / 28.41 / 5,571 | 11.8 / 82.46 / 11,804 | 1,187 | 11,080 | 1,921 | 4,955 | 63,309 |
| 4 / 2030-11-14 | 33.5 / 65.82 / 26,497 | 17.0 / 28.27 / 5,710 | 11.5 / 81.64 / 11,335 | 1,128 | 11,190 | 1,921 | 5,054 | 62,835 |
| 5 / 2031-11-14 | 33.4 / 65.49 / 26,312 | 17.3 / 28.18 / 5,806 | 11.2 / 81.23 / 11,053 | 1,083 | 11,280 | 1,925 | 5,130 | 62,589 |
| 6 / 2032-11-14 | 33.4 / 65.30 / 26,233 | 17.5 / 28.18 / 5,864 | 11.1 / 81.23 / 10,887 | 1,050 | 11,359 | 1,930 | 5,181 | 62,506 |
| 7 / 2033-11-14 | 33.4 / 65.30 / 26,233 | 17.6 / 28.18 / 5,894 | 11.0 / 81.23 / 10,778 | 1,029 | 11,427 | 1,938 | 5,223 | 62,522 |
| 8 / 2034-11-14 | 33.4 / 65.36 / 26,260 | 17.7 / 28.18 / 5,923 | 10.9 / 81.39 / 10,746 | 1,019 | 11,484 | 1,948 | 5,254 | 62,634 |
| 9 / 2035-11-14 | 33.4 / 65.49 / 26,338 | 17.7 / 28.18 / 5,953 | 10.9 / 81.63 / 10,778 | 1,014 | 11,542 | 1,958 | 5,281 | 62,863 |
| 10 / 2036-11-14 | 33.5 / 65.69 / 26,470 | 17.8 / 28.21 / 5,971 | 10.9 / 82.04 / 10,832 | 1,014 | 11,599 | 1,967 | 5,307 | 63,160 |

| P | Revenue | Cash EBITDA | SBC | D&A | EBIT | Interest | Other | Tax | NI-CE | Capex | WC | Other reinv. | Net borrowing | Owner cash | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 64,943 | 25,003 / 38.5% | 649 | 12,000 | 12,354 | 6,465 | 325 | 1,280 | 4,284 | 12,000 | 130 | 195 | 255 | 4,214 | 1.10 | 3,847 |
| 2 | 63,978 | 24,312 / 38% | 640 | 11,836 | 11,836 | 6,912 | 320 | 1,059 | 3,545 | 11,836 | 96 | 192 | 226 | 3,483 | 1.20 | 2,902 |
| 3 | 63,309 | 23,741 / 37.5% | 633 | 11,839 | 11,269 | 7,359 | 304 | 829 | 2,776 | 11,902 | 63 | 190 | 248 | 2,708 | 1.32 | 2,059 |
| 4 | 62,835 | 23,249 / 37% | 628 | 11,813 | 10,808 | 7,593 | 283 | 674 | 2,257 | 11,939 | 31 | 176 | 261 | 2,186 | 1.44 | 1,517 |
| 5 | 62,589 | 22,845 / 36.5% | 626 | 11,892 | 10,327 | 7,612 | 263 | 564 | 1,889 | 12,017 | 0 | 156 | 221 | 1,828 | 1.58 | 1,158 |
| 6 | 62,506 | 22,502 / 36% | 625 | 11,876 | 10,001 | 7,627 | 250 | 488 | 1,635 | 12,126 | 0 | 156 | 319 | 1,548 | 1.73 | 895 |
| 7 | 62,522 | 22,508 / 36% | 625 | 11,879 | 10,004 | 7,649 | 238 | 487 | 1,630 | 12,192 | 0 | 156 | 368 | 1,529 | 1.89 | 807 |
| 8 | 62,634 | 22,548 / 36% | 626 | 11,900 | 10,021 | 7,675 | 219 | 489 | 1,638 | 12,214 | 0 | 157 | 369 | 1,537 | 2.08 | 740 |
| 9 | 62,863 | 22,631 / 36% | 629 | 11,944 | 10,058 | 7,701 | 207 | 494 | 1,655 | 12,258 | 0 | 157 | 370 | 1,554 | 2.27 | 683 |
| 10 | 63,160 | 22,738 / 36% | 632 | 12,000 | 10,106 | 7,727 | 190 | 504 | 1,686 | 12,316 | 0 | 158 | 372 | 1,584 | 2.49 | 636 |

P1 bridge: `4,284.3 + 12,000 − 12,000 − 129.9 − 194.8 + 254.7 = 4,214.3`.

| P | Depreciable assets | NWC | Other capital | Invested capital | Debt | Equity capital |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 68,877 | (2,540) | 72,007 | 138,344 | 108,001 | 30,342 |
| 2 | 68,877 | (2,444) | 72,199 | 138,632 | 108,227 | 30,405 |
| 3 | 68,940 | (2,381) | 72,389 | 138,948 | 108,475 | 30,473 |
| 4 | 69,066 | (2,349) | 72,565 | 139,281 | 108,737 | 30,545 |
| 5 | 69,191 | (2,349) | 72,721 | 139,563 | 108,958 | 30,605 |
| 6 | 69,441 | (2,349) | 72,877 | 139,969 | 109,276 | 30,693 |
| 7 | 69,754 | (2,349) | 73,034 | 140,438 | 109,644 | 30,794 |
| 8 | 70,067 | (2,349) | 73,190 | 140,908 | 110,013 | 30,895 |
| 9 | 70,381 | (2,349) | 73,347 | 141,379 | 110,382 | 30,997 |
| 10 | 70,697 | (2,349) | 73,505 | 141,853 | 110,754 | 31,099 |

Terminal: revenue `63,476`; growth `0.5%`; margin `36%`; D&A `12,060`; capex `12,378`; net investment `476`; NOPAT `7,820`; reinvestment rate `6.09%`; implied and balance-sheet incremental returns `8.21%` and `8.17%`, both below `r`; owner cash `1,601`; terminal value `17,675`; PV terminal `7,093`.

| Measure | Value |
|---|---:|
| PV explicit owner cash | 15,243 |
| PV terminal | 7,093 |
| Excess assets | 73 |
| Equity value | 22,409 |
| Per share | **$126.33** |
| Per share with net borrowing zero | **$112.79** |
| `r − 100bp` / `r + 100bp` | $138.64 / $116.38 |
| P5-ratios-held sensitivity | $129.63 |

# O4 — Network displacement

Fiber/FWA displacement produces persistent customer loss, rising refinancing costs and negative owner cash from P3 onward. The zero equity floor binds.

| P / end date | Internet | Mobile | Video | Voice | Commercial | Ads | Other | Total revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-14 | 33.1 / 68.60 / 27,367 | 14.3 / 28.69 / 4,883 | 12.7 / 85.42 / 13,152 | 1,332 | 10,764 | 1,913 | 4,586 | 63,997 |
| 2 / 2028-11-14 | 32.0 / 68.25 / 26,277 | 14.8 / 28.69 / 5,078 | 11.7 / 84.57 / 11,979 | 1,199 | 10,710 | 1,875 | 4,724 | 61,841 |
| 3 / 2029-11-14 | 30.9 / 67.91 / 25,309 | 15.1 / 28.69 / 5,180 | 10.9 / 83.72 / 11,029 | 1,091 | 10,603 | 1,837 | 4,771 | 59,820 |
| 4 / 2030-11-14 | 30.0 / 67.57 / 24,427 | 15.1 / 28.69 / 5,180 | 10.2 / 82.89 / 10,264 | 1,003 | 10,476 | 1,800 | 4,771 | 57,921 |
| 5 / 2031-11-14 | 29.2 / 67.30 / 23,648 | 15.0 / 28.69 / 5,128 | 9.7 / 82.06 / 9,653 | 933 | 10,319 | 1,773 | 4,723 | 56,177 |
| 6 / 2032-11-14 | 28.4 / 67.03 / 22,964 | 14.8 / 28.69 / 5,077 | 9.3 / 81.24 / 9,174 | 877 | 10,164 | 1,747 | 4,676 | 54,679 |
| 7 / 2033-11-14 | 27.8 / 66.83 / 22,392 | 14.7 / 28.69 / 5,026 | 9.0 / 80.43 / 8,810 | 833 | 10,012 | 1,726 | 4,629 | 53,428 |
| 8 / 2034-11-14 | 27.3 / 66.70 / 21,945 | 14.5 / 28.69 / 4,976 | 8.9 / 80.43 / 8,634 | 800 | 9,881 | 1,709 | 4,583 | 52,527 |
| 9 / 2035-11-14 | 26.9 / 66.70 / 21,637 | 14.4 / 28.69 / 4,926 | 8.7 / 80.43 / 8,504 | 776 | 9,763 | 1,691 | 4,537 | 51,835 |
| 10 / 2036-11-14 | 26.7 / 66.70 / 21,421 | 14.2 / 28.69 / 4,877 | 8.6 / 80.43 / 8,419 | 768 | 9,665 | 1,675 | 4,492 | 51,317 |

| P | Revenue | Cash EBITDA | SBC | D&A | EBIT | Interest | Other | Tax | NI-CE | Capex | WC | Other reinv. | Net borrowing | Owner cash | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 63,997 | 23,359 / 36.5% | 640 | 11,800 | 10,919 | 7,014 | 320 | 825 | 2,761 | 12,000 | (192) | 64 | 57 | 2,745 | 1.10 | 2,506 |
| 2 | 61,841 | 21,644 / 35% | 618 | 11,750 | 9,276 | 7,773 | 309 | 275 | 919 | 11,750 | (186) | 62 | (97) | 946 | 1.20 | 788 |
| 3 | 59,820 | 20,040 / 33.5% | 598 | 11,665 | 7,777 | 8,629 | 299 | 0 | (1,152) | 11,485 | (150) | 60 | (211) | (1,094) | 1.32 | (832) |
| 4 | 57,921 | 18,535 / 32% | 521 | 11,584 | 6,429 | 9,150 | 278 | 0 | (2,999) | 11,179 | (145) | 58 | (386) | (2,893) | 1.44 | (2,008) |
| 5 | 56,177 | 17,415 / 31% | 506 | 11,516 | 5,393 | 9,654 | 253 | 0 | (4,514) | 10,786 | (112) | 56 | (617) | (4,344) | 1.58 | (2,752) |
| 6 | 54,679 | 16,404 / 30% | 492 | 11,483 | 4,429 | 9,598 | 230 | 0 | (5,399) | 10,389 | (109) | 55 | (901) | (5,151) | 1.73 | (2,979) |
| 7 | 53,428 | 16,028 / 30% | 427 | 11,220 | 4,381 | 9,517 | 214 | 0 | (5,350) | 10,044 | (107) | 53 | (964) | (5,085) | 1.89 | (2,684) |
| 8 | 52,527 | 15,758 / 30% | 420 | 11,031 | 4,307 | 9,431 | 200 | 0 | (5,323) | 9,718 | (105) | 53 | (1,071) | (5,028) | 2.08 | (2,422) |
| 9 | 51,835 | 15,551 / 30% | 415 | 10,885 | 4,251 | 9,334 | 181 | 0 | (5,265) | 9,434 | (104) | 52 | (1,179) | (4,941) | 2.27 | (2,172) |
| 10 | 51,317 | 15,395 / 30% | 411 | 10,777 | 4,208 | 9,228 | 154 | 0 | (5,174) | 9,237 | (103) | 51 | (1,248) | (4,831) | 2.49 | (1,939) |

P1 bridge: `2,760.5 + 11,800 − 12,000 − (−192.0) − 64.0 + 56.5 = 2,745.0`.

| P | Depreciable assets | NWC | Other capital | Invested capital | Debt | Equity capital |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 69,102 | (2,902) | 71,860 | 138,060 | 107,959 | 30,101 |
| 2 | 69,102 | (3,087) | 71,922 | 137,936 | 107,862 | 30,074 |
| 3 | 68,922 | (3,237) | 71,982 | 137,667 | 107,651 | 30,016 |
| 4 | 68,517 | (3,382) | 72,040 | 137,175 | 107,265 | 29,910 |
| 5 | 67,786 | (3,494) | 72,096 | 136,388 | 106,648 | 29,740 |
| 6 | 66,693 | (3,603) | 72,150 | 135,240 | 105,747 | 29,493 |
| 7 | 65,518 | (3,710) | 72,204 | 134,011 | 104,783 | 29,228 |
| 8 | 64,204 | (3,815) | 72,256 | 132,645 | 103,712 | 28,934 |
| 9 | 62,753 | (3,919) | 72,308 | 131,142 | 102,533 | 28,609 |
| 10 | 61,213 | (4,022) | 72,359 | 129,551 | 101,285 | 28,267 |

Terminal: revenue `50,804`; growth `−1%`; margin `30%`; D&A `10,669`; capex `9,145`; WC release `102`; net investment `−1,575`; NOPAT `3,541`; owner cash `−4,763`; terminal value `−45,101`; PV terminal `−18,099`. The `−44.48%` reinvestment rate reflects contraction and capital release; `g/reinvestment` is not an economically meaningful growth ROIC here.

| Measure | Value |
|---|---:|
| PV explicit owner cash | (14,493) |
| PV terminal | (18,099) |
| Excess assets | 73 |
| Unfloored equity value | (32,520) |
| Unfloored per share | **$(183.33)** |
| Reported value after common-equity floor | **$0.00** |
| Value with net borrowing zero | **$0.00** |
| `r ± 100bp` | $0.00 after floor |
| P5-ratios-held sensitivity | $(179.44) unfloored; $0.00 floored |

# O5 — Debt restructuring

This is valued on the restructuring mechanism rather than a perpetual going-concern DCF. Lenders provide no replacement financing; scheduled maturities are paid through P4, after which common recovery is zero. Negative owner cash represents required owner funding before the event.

| P / end date | Internet | Mobile | Video | Voice | Commercial | Ads | Other | Total revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-14 | 32.6 / 68.25 / 26,862 | 14.0 / 28.41 / 4,756 | 12.4 / 84.55 / 12,779 | 1,305 | 10,570 | 1,860 | 4,388 | 62,519 |
| 2 / 2028-11-14 | 30.6 / 67.23 / 24,871 | 14.0 / 27.84 / 4,661 | 10.9 / 81.17 / 10,795 | 1,123 | 10,147 | 1,711 | 4,169 | 57,477 |
| 3 / 2029-11-14 | 28.5 / 65.88 / 22,668 | 13.3 / 27.00 / 4,295 | 9.4 / 77.11 / 8,820 | 943 | 9,538 | 1,540 | 3,752 | 51,555 |
| 4 / 2030-11-14 | 26.2 / 64.24 / 20,333 | 12.0 / 25.92 / 3,711 | 7.9 / 72.49 / 6,964 | 773 | 8,775 | 1,355 | 3,189 | 45,100 |

| P | Revenue | EBITDA | SBC | D&A | EBIT | Interest | Other | Tax | NI-CE | Capex | WC | Other reinv. | Net borrowing | Owner cash | DF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 62,519 | 20,631 / 33% | 438 | 11,500 | 8,694 | 8,103 | 313 | 0 | 278 | 10,500 | (313) | 63 | (2,305) | (777) | 1.10 | (709) |
| 2 | 57,477 | 17,243 / 30% | 345 | 10,346 | 6,552 | 8,988 | 287 | 0 | (2,723) | 9,484 | (460) | 57 | (6,516) | (7,975) | 1.20 | (6,644) |
| 3 | 51,555 | 13,920 / 27% | 258 | 9,280 | 4,382 | 9,922 | 258 | 0 | (5,798) | 8,249 | (516) | 52 | (7,183) | (11,486) | 1.32 | (8,734) |
| 4 | 45,100 | 10,824 / 24% | 180 | 8,118 | 2,526 | 11,045 | 226 | 0 | (8,745) | 6,991 | (541) | 45 | (16,588) | (23,709) | 1.44 | (16,455) |

P1 bridge: `277.7 + 11,500 − 10,500 − (−312.6) − 62.5 − 2,305 = −777.3`.

| P | Depreciable assets | NWC | Other capital | Invested capital | Debt after maturity payments | Equity capital |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 67,754 | (3,037) | 71,858 | 136,575 | 105,740 | 30,834 |
| 2 | 66,892 | (3,497) | 71,916 | 135,310 | 99,224 | 36,086 |
| 3 | 65,861 | (4,013) | 71,967 | 133,815 | 92,041 | 41,774 |
| 4 | 64,733 | (4,554) | 72,012 | 132,192 | 75,453 | 56,738 |

The apparent rise in book equity is not a recovery estimate: it results from repaying debt with negative common-equivalent cash flows while book franchise/goodwill capital remains recorded. The economic mechanism assumes those book intangibles do not provide common recovery once refinancing fails.

| Measure | Value |
|---|---:|
| PV pre-event owner funding | (32,542) |
| Common recovery | 0 |
| Excess assets before funding shortfall | 73 |
| Unfloored equity value | (32,469) |
| Unfloored per share | **$(183.05)** |
| Reported value after floor | **$0.00** |
| Mechanical zero-net-borrowing sensitivity | **$0.00** after floor |

# Terminal and sensitivity comparison

| Outcome | P10 consolidated growth | Terminal `g` | Terminal margin | Terminal capex / revenue | Reinvestment rate | Implied new-capital return | Current pro forma ROIC comparator | `r` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2.12% | 2.25% | 44.0% | 16.0% | 16.39% | 13.72% | 8.10% | 9.56% |
| O2 | 1.17% | 1.50% | 41.0% | 18.0% | 13.15% | 11.41% | 8.10% | 9.56% |
| O3 | 0.47% | 0.50% | 36.0% | 19.5% | 6.09% | 8.21% | 8.10% | 9.56% |
| O4 | (1.00)% | (1.00)% | 30.0% | 18.0% | (44.48)% | Not meaningful for contraction | 8.10% | 9.56% |

The current pro forma comparator is derived as:

`NOPAT = ($27,299m EBITDA − $82.4m EIP funding cost − $661m SBC − $12,035m D&A) × (1 − 23%) = $11,180.8m`;

`ROIC = $11,180.8m / $137,979m = 8.10%`.

The pre-fade sensitivity holds P5 aggregate revenue growth, EBITDA margin, D&A, capex, WC and other-reinvestment ratios through P10, then applies the outcome’s stated terminal `g`. It is not a second outcome.

The zero-net-borrowing sensitivity holds the valuation-date debt balance constant, charges the same outcome interest-rate path and sets all future net borrowing to zero. It isolates the financing contribution; it is not a claim that refinancing can be removed without operating consequences.

# Valuation summary

| ID | Value with modeled borrowing | Value with zero net borrowing | `r − 100bp` | `r + 100bp` | Unfloored value where floor binds |
|---|---:|---:|---:|---:|---:|
| O1 | $746.46 | $658.81 | $873.23 | $650.50 | — |
| O2 | $430.83 | $389.32 | $493.21 | $382.27 | — |
| O3 | $126.33 | $112.79 | $138.64 | $116.38 | — |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 | $(183.33) |
| O5 | $0.00 | $0.00 | $0.00 | $0.00 | $(183.05) |

No acquisitions are required in any representative path. Dividends and repurchases are not separately forecast, and the share count is held constant. Shortfalls remain negative owner cash discounted at `r`, with common equity floored only after the complete present-value calculation.

## Source note

All linked sources were retrieved November 14, 2026 by 23:00 CST. Principal filing locators are:

- Charter Communications, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm): balance sheets; Notes 2, 5–9 and 11; debt issuance, EIP receivables/facility, preferred units and liquidity.
- Charter Communications, [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1271834/000109166726000072/chtrex991earningsrelease93.htm): pp. 5–11, product revenue, pro forma EBITDA, D&A, capex and guidance.
- Charter Communications, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm): consolidated statements and Note 18 tax history.
- Charter Communications, [Q3 2026 debt schedule and share count](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318): pp. 8–9.
- Charter Communications, [Q3 2026 investor call transcript](https://stockanalysis.com/stocks/chtr/transcripts/715107-q3-2026/): management remarks on synergies, capex, leverage and operating reset. Financial figures were checked against the filing and release.

# Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | **Convergence recovery** | **23%** | **$746.46** |
| **O2** | **Managed runoff** | **42%** | **$430.83** |
| **O3** | **Costly defense** | **20%** | **$126.33** |
| **O4** | **Network displacement** | **12%** | **$0.00** |
| **O5** | **Debt restructuring** | **3%** | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$377.90** |