Constants — `r = 0.0498 Treasury 10-year (4.98%, November 10, 2026) + 0.0441 Damodaran implied U.S. ERP (4.41%, November 1, 2026, trailing 12-month adjusted payout) = 0.0939`, with no intermediate rounding; valuation date `2026-11-11`; diluted shares `321.695845m D` held constant; excess assets `$9,162.6m D` (`$7,542.1m` excess cash + `$1,620.5m` investments); `L = $8,545.7m debt / $9,723.6m operating invested capital = 0.878861738 D`; schedules are USD millions except MW, percentages and per-share USD. Treasury source: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 10 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). ERP source: [Aswath Damodaran, Equity Risk Premiums, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Retrieved November 11, 2026, 17:36 CST.

# NBIS model-stage report

`S` means sourced fact, `D` derived amount, and `J` judgment. Forecast amounts are derived from the judgmental paths disclosed below. No market quote, consensus estimate, price target or reverse DCF entered the model.

## Result

| ID | Outcome | Probability | Unfloored value/share | Reported value/share | Value with net borrowing zero |
|---|---|---:|---:|---:|---:|
| O1 | Platform Breakout | 25% | $457.34 D | **$457.34** | $290.19 |
| O2 | Contracted Scale | 40% | $99.06 D | **$99.06** | $5.98 |
| O3 | Buildout Shortfall | 17% | $(42.03) D | **$0.00** | $0.00; unfloored $(52.76) |
| O4 | Demand Reset | 13% | $(9.58) D | **$0.00** | $0.00; unfloored $(9.58) |
| O5 | Capital Restructuring | 5% | $(4.79) D | **$0.00** | $0.00; unfloored $(11.00) |
|  | **Probability-weighted scenario value** | **100%** |  | **$153.96 D** |  |

This is a probability-weighted scenario value, not a statistical expectation. O3 and O4 remain operating outcomes rather than formal restructurings, but the owner funding required by their representative paths exceeds excess assets plus the present value of subsequent owner cash. The common-equity floor therefore binds.

The weigh-stage outcomes and probabilities are unchanged. This stage initializes their values; there is no before-to-after valuation change log.

## Capital structure and opening operating balance sheet

The June operating balance sheet is reconstructed as follows:

| Component | USDm |
|---|---:|
| Minimum operating cash, receivables, prepayments, VAT and other current operating assets | 2,073.5 D |
| PPE, intangibles, goodwill, right-of-use assets, deferred-tax and other operating assets | 16,725.4 D |
| Accounts payable/accruals, taxes, deferred revenue, lease and other operating liabilities | (9,075.3) D |
| **Operating invested capital** | **9,723.6 D** |
| June carrying debt | 8,545.7 S |
| **`L`** | **87.8861738% D** |

The underlying June figures come from Nebius’s balance sheet and notes: cash, operating assets, debt, deferred revenue and operating liabilities are disclosed on pp. F-2 and F-16–F-28. Restricted cash remains in operating assets because it is unavailable to owners; equity investments and excess unrestricted cash are separated. [Nebius, H1 2026 unaudited financial statements, balance sheet and Notes 4, 7, 8 and 12](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm).

### Post-June treatment

No filed balance sheet exists between June 30 and the valuation date. I therefore use the following explicit stub rather than count those elapsed cash flows as future receipts:

| Stub item, June 30–November 11 | USDm | Basis |
|---|---:|---|
| Capex | 10,464.9 J/D | FY2026 capex midpoint of $22.5bn less H1 $8.1303bn, prorated 134/184 days |
| D&A | 500.0 J | Q2 run rate, increased for commissioning |
| Working-capital investment | (3,000.0) J | Cash source, principally customer prepayments |
| **Net investment added to operating balance sheet** | **6,964.9 D** | Capex − D&A + WC investment |
| **Valuation-date opening invested capital** | **16,688.5 D** | June invested capital plus stub investment |

Opening debt is `$14,268.7m D`: June carrying debt, less an estimated `$802.0m` carrying amount exchanged for shares, plus `$5.75bn` new notes and the `$775m` secured facility. The undrawn/unknown Citi amount is excluded. Nebius disclosed that the August offering closed at $5.75bn and that the exchanged notes produced approximately 15.8m shares. [Nebius, August convertible-note closing](https://nebius.com/newsroom/nebius-group-announces-closing-of-private-offering-of-convertible-senior-notes-with-aggregate-gross-proceeds-of-approximately-5-75-billion); [SEC-filed pricing release, lines 8–22](https://www.sec.gov/Archives/edgar/data/1513845/000110465926098924/tm2623617d1_ex99-1.htm).

The $5.75bn proceeds are not also added to excess cash: the issuer said they were intended for data-center construction, GPUs and platform development. Likewise, the stub’s pre-valuation-date revenue, expenses and cash flows do not enter the DCF. This is conservative because the exact November cash balance is unavailable.

The share count is the weigh-stage correction:

`271.855218m June ordinary shares + approximately 15.8m exchange shares + 21.065936m NVIDIA prefunded warrant + 6.234091m RSUs + 6.740600m options = 321.695845m D`.

All remaining convertibles are treated as debt; their potential conversion shares are excluded. This avoids counting both the debt claim and conversion dilution.

## Forecast mechanics

Period 1 ends November 11, 2027; subsequent periods end each November 11 through 2036. All future cash is received or spent at period-end.

Revenue is modeled from:

`average monetized MW × annual contract value per MW + platform/software + Avride + TripleTen − eliminations`.

Owner cash is:

`net income attributable to common + D&A − capex − WC investment − other reinvestment + net borrowing`.

Net income is already after interest, minority claims and SBC. SBC is included in operating expense and never added back. Other identified reinvestment is zero; acquisitions and dividends are not separate forecast items.

Net borrowing each year is the outcome’s lender-provided share of:

`capex − D&A + WC investment + other reinvestment`.

The zero-net-borrowing sensitivity recomputes debt, interest, net income and owner cash with borrowing fixed at zero. Owners fund resulting shortfalls at `r`, with no share-count change.

## O1 — Platform Breakout

The representative path combines rapid owned-capacity deployment with material platform, inference, ecosystem and asset-light revenue. Platform/software rises from $0.7bn to $14.2bn, while infrastructure pricing fades after the current shortage. Value is **$457.34/share**, or **$290.19** with net borrowing zero.

### Revenue drivers

| End date | Avg MW | ACV/MW | Infrastructure | Platform | Avride | TripleTen | Eliminations | Revenue | Growth |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 350 | 22.00 | 7,700.0 | 700.0 | 50.0 | 50.0 | (50.0) | 8,450.0 | — |
| 2028-11-11 | 760 | 22.00 | 16,720.0 | 1,600.0 | 100.0 | 60.0 | (60.0) | 18,420.0 | 118.0% |
| 2029-11-11 | 1,250 | 22.00 | 27,500.0 | 3,500.0 | 200.0 | 70.0 | (70.0) | 31,200.0 | 69.4% |
| 2030-11-11 | 1,650 | 22.00 | 36,300.0 | 6,000.0 | 400.0 | 80.0 | (80.0) | 42,700.0 | 36.9% |
| 2031-11-11 | 1,900 | 21.50 | 40,850.0 | 8,500.0 | 700.0 | 90.0 | (90.0) | 50,050.0 | 17.2% |
| 2032-11-11 | 2,100 | 21.00 | 44,100.0 | 10,500.0 | 1,000.0 | 100.0 | (100.0) | 55,600.0 | 11.1% |
| 2033-11-11 | 2,250 | 20.50 | 46,125.0 | 12,000.0 | 1,300.0 | 110.0 | (110.0) | 59,425.0 | 6.9% |
| 2034-11-11 | 2,375 | 20.00 | 47,500.0 | 13,000.0 | 1,600.0 | 120.0 | (120.0) | 62,100.0 | 4.5% |
| 2035-11-11 | 2,475 | 19.50 | 48,262.5 | 13,600.0 | 1,900.0 | 130.0 | (145.0) | 63,747.5 | 2.7% |
| 2036-11-11 | 2,550 | 19.00 | 48,450.0 | 14,200.0 | 2,200.0 | 140.0 | (150.0) | 64,840.0 | 1.7% |

### Ratio path

| Ratio | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Adjusted EBITDA/revenue | 43.0% | 48.0% | 52.0% | 55.0% | 57.0% | 58.0% | 59.0% | 59.5% | 60.0% | 60.0% |
| SBC/revenue | 7.0% | 6.0% | 5.0% | 4.0% | 3.5% | 3.0% | 2.8% | 2.6% | 2.5% | 2.5% |
| D&A/revenue | 26.0% | 25.0% | 23.0% | 21.0% | 20.0% | 19.0% | 18.0% | 17.5% | 17.0% | 17.0% |
| Capex/revenue | 190.0% | 100.0% | 70.0% | 45.0% | 35.0% | 30.0% | 27.0% | 26.5% | 26.0% | 25.7% |
| WC investment/revenue | (25.0)% | (10.0)% | (5.0)% | 0.0% | 0.5% | 0.7% | 0.8% | 0.9% | 1.0% | 1.0% |

### Income and owner cash

| End date | Revenue | Adj. EBITDA | SBC | D&A | EBIT | Interest | Pretax | Tax | Net income | Capex | WC investment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 8,450.0 | 3,633.5 | 591.5 | 2,197.0 | 845.0 | 856.1 | (11.1) | 0.0 | (11.1) | 16,055.0 | (2,112.5) | 10,322.7 | (1,434.0) |
| 2028-11-11 | 18,420.0 | 8,841.6 | 1,105.2 | 4,605.0 | 3,131.4 | 1,537.0 | 1,594.4 | 411.4 | 1,183.1 | 18,420.0 | (1,842.0) | 10,522.6 | (267.3) |
| 2029-11-11 | 31,200.0 | 16,224.0 | 1,560.0 | 7,176.0 | 7,488.0 | 2,282.4 | 5,205.6 | 1,343.0 | 3,862.5 | 21,840.0 | (1,560.0) | 11,516.6 | 2,275.2 |
| 2030-11-11 | 42,700.0 | 23,485.0 | 1,708.0 | 8,967.0 | 12,810.0 | 3,031.0 | 9,779.0 | 2,523.0 | 7,256.0 | 19,215.0 | 0.0 | 9,006.6 | 6,014.6 |
| 2031-11-11 | 50,050.0 | 28,528.5 | 1,751.8 | 10,010.0 | 16,766.8 | 3,616.4 | 13,150.3 | 3,392.8 | 9,757.5 | 17,517.5 | 250.3 | 6,818.0 | 8,817.8 |
| 2032-11-11 | 55,600.0 | 32,248.0 | 1,668.0 | 10,564.0 | 20,016.0 | 4,059.6 | 15,956.4 | 4,116.8 | 11,839.7 | 16,680.0 | 389.2 | 5,717.2 | 11,051.6 |
| 2033-11-11 | 59,425.0 | 35,060.8 | 1,663.9 | 10,696.5 | 22,700.4 | 4,431.2 | 18,269.1 | 4,713.4 | 13,555.7 | 16,044.8 | 475.4 | 5,118.2 | 12,850.2 |
| 2034-11-11 | 62,100.0 | 36,949.5 | 1,614.6 | 10,867.5 | 24,467.4 | 4,763.9 | 19,703.5 | 5,083.5 | 14,620.0 | 16,456.5 | 558.9 | 5,403.2 | 13,875.3 |
| 2035-11-11 | 63,747.5 | 38,248.5 | 1,593.7 | 10,837.1 | 25,817.7 | 5,115.1 | 20,702.6 | 5,341.3 | 15,361.4 | 16,574.4 | 637.5 | 5,602.5 | 14,589.1 |
| 2036-11-11 | 64,840.0 | 38,904.0 | 1,621.0 | 11,022.8 | 26,260.2 | 5,479.3 | 20,780.9 | 5,361.5 | 15,419.5 | 16,663.9 | 648.4 | 5,527.6 | 14,657.6 |

Period-1 bridge:

`$(11.1) NI + $2,197.0 D&A − $16,055.0 capex − $(2,112.5) WC investment + $10,322.7 net borrowing = $(1,434.0)m owner cash`.

### Operating balance sheet

| End date | Fixed operating assets | Operating WC | Invested capital | Debt | Operating common equity |
|---|---:|---:|---:|---:|---:|
| 2027-11-11 | 40,548.3 | (12,114.3) | 28,434.0 | 24,591.4 | 3,842.6 |
| 2028-11-11 | 54,363.3 | (13,956.3) | 40,407.0 | 35,114.0 | 5,293.0 |
| 2029-11-11 | 69,027.3 | (15,516.3) | 53,511.0 | 46,630.6 | 6,880.4 |
| 2030-11-11 | 79,275.3 | (15,516.3) | 63,759.0 | 55,637.2 | 8,121.8 |
| 2031-11-11 | 86,782.8 | (15,266.1) | 71,516.7 | 62,455.2 | 9,061.6 |
| 2032-11-11 | 92,898.8 | (14,876.9) | 78,021.9 | 68,172.3 | 9,849.6 |
| 2033-11-11 | 98,247.0 | (14,401.5) | 83,845.6 | 73,290.5 | 10,555.1 |
| 2034-11-11 | 103,836.0 | (13,842.6) | 89,993.5 | 78,693.7 | 11,299.8 |
| 2035-11-11 | 109,573.3 | (13,205.1) | 96,368.2 | 84,296.2 | 12,072.1 |
| 2036-11-11 | 115,214.4 | (12,556.7) | 102,657.7 | 89,823.8 | 12,834.0 |

### Terminal value

Terminal revenue is `$66,785.2m`; adjusted EBITDA `$40,071.1m`; SBC `$1,669.6m`; D&A `$11,353.5m`; capex `$17,163.8m`; WC investment `$667.9m`; net investment `$6,478.2m`; net borrowing `$5,693.4m`; net income `$15,737.4m`; owner cash `$14,952.7m`.

| Metric | Result |
|---|---:|
| Terminal growth | 3.0% J |
| Reinvestment rate, net investment/NOPAT | 32.28% D |
| Implied return on new capital, `g/reinvestment rate` | 9.29% D |
| Period 9–10 balance-sheet incremental return | 5.22% D |
| Common hurdle | 9.39% |
| PV of explicit owner cash | 42,586.2 |
| PV of terminal value | 95,376.5 |
| Excess assets | 9,162.6 |
| **Equity value** | **147,125.4** |
| **Per share** | **$457.34** |

No return above `r` survives the terminal period. The time-boxed contracts and site access support the explicit forecast, but research identified no structural moat beyond year 10.

## O2 — Contracted Scale

Nebius delivers the signed capacity but remains predominantly a capital-intensive infrastructure provider. ACV/MW falls from $22m to $18m, and platform revenue remains an attach product rather than an independent profit engine. Value is **$99.06/share**, or **$5.98** with net borrowing zero.

### Revenue drivers

| End date | Avg MW | ACV/MW | Infrastructure | Platform | Avride | TripleTen | Eliminations | Revenue | Growth |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 340 | 22.00 | 7,480.0 | 400.0 | 20.0 | 50.0 | (50.0) | 7,900.0 | — |
| 2028-11-11 | 650 | 22.00 | 14,300.0 | 700.0 | 40.0 | 60.0 | (55.0) | 15,045.0 | 90.4% |
| 2029-11-11 | 900 | 21.50 | 19,350.0 | 1,100.0 | 80.0 | 70.0 | (60.0) | 20,540.0 | 36.5% |
| 2030-11-11 | 1,050 | 21.00 | 22,050.0 | 1,500.0 | 150.0 | 80.0 | (65.0) | 23,715.0 | 15.5% |
| 2031-11-11 | 1,125 | 20.50 | 23,062.5 | 1,900.0 | 250.0 | 90.0 | (70.0) | 25,232.5 | 6.4% |
| 2032-11-11 | 1,200 | 20.00 | 24,000.0 | 2,200.0 | 350.0 | 100.0 | (80.0) | 26,570.0 | 5.3% |
| 2033-11-11 | 1,275 | 19.50 | 24,862.5 | 2,450.0 | 450.0 | 110.0 | (90.0) | 27,782.5 | 4.6% |
| 2034-11-11 | 1,325 | 19.00 | 25,175.0 | 2,650.0 | 550.0 | 120.0 | (100.0) | 28,395.0 | 2.2% |
| 2035-11-11 | 1,375 | 18.50 | 25,437.5 | 2,800.0 | 650.0 | 130.0 | (115.0) | 28,902.5 | 1.8% |
| 2036-11-11 | 1,425 | 18.00 | 25,650.0 | 2,950.0 | 750.0 | 140.0 | (120.0) | 29,370.0 | 1.6% |

### Ratio path

| Ratio | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Adjusted EBITDA/revenue | 41.0% | 45.0% | 48.0% | 50.0% | 51.0% | 52.0% | 52.5% | 53.0% | 53.0% | 53.0% |
| SBC/revenue | 7.0% | 6.0% | 5.0% | 4.5% | 4.0% | 3.8% | 3.5% | 3.3% | 3.2% | 3.0% |
| D&A/revenue | 27.0% | 26.0% | 25.0% | 24.0% | 23.5% | 23.0% | 22.5% | 22.0% | 22.0% | 22.0% |
| Capex/revenue | 205.0% | 105.0% | 70.0% | 50.0% | 42.0% | 37.0% | 34.0% | 32.0% | 31.5% | 31.0% |
| WC investment/revenue | (23.0)% | (8.0)% | (3.0)% | 0.0% | 0.5% | 0.7% | 0.8% | 0.9% | 1.0% | 1.0% |

### Income and owner cash

| End date | Revenue | Adj. EBITDA | SBC | D&A | EBIT | Interest | Pretax | Tax | Net income | Capex | WC investment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 7,900.0 | 3,239.0 | 553.0 | 2,133.0 | 553.0 | 856.1 | (303.1) | 0.0 | (303.1) | 16,195.0 | (1,817.0) | 10,761.7 | (1,786.5) |
| 2028-11-11 | 15,045.0 | 6,770.3 | 902.7 | 3,911.7 | 1,955.9 | 1,564.4 | 391.5 | 101.0 | 290.5 | 15,797.3 | (1,203.6) | 9,388.0 | (1,003.5) |
| 2029-11-11 | 20,540.0 | 9,859.2 | 1,027.0 | 5,135.0 | 3,697.2 | 2,237.2 | 1,460.0 | 376.7 | 1,083.3 | 14,378.0 | (616.2) | 7,581.8 | 38.3 |
| 2030-11-11 | 23,715.0 | 11,857.5 | 1,067.2 | 5,691.6 | 5,098.7 | 2,730.0 | 2,368.7 | 611.1 | 1,757.6 | 11,857.5 | 0.0 | 5,419.0 | 1,010.7 |
| 2031-11-11 | 25,232.5 | 12,868.6 | 1,009.3 | 5,929.6 | 5,929.6 | 3,082.2 | 2,847.4 | 734.6 | 2,112.8 | 10,597.7 | 126.2 | 4,213.4 | 1,532.0 |
| 2032-11-11 | 26,570.0 | 13,816.4 | 1,009.7 | 6,111.1 | 6,695.6 | 3,356.1 | 3,339.5 | 861.6 | 2,477.9 | 9,830.9 | 186.0 | 3,432.6 | 2,004.8 |
| 2033-11-11 | 27,782.5 | 14,585.8 | 972.4 | 6,251.1 | 7,362.4 | 3,579.2 | 3,783.1 | 976.0 | 2,807.1 | 9,446.1 | 222.3 | 3,003.3 | 2,393.1 |
| 2034-11-11 | 28,395.0 | 15,049.4 | 937.0 | 6,246.9 | 7,865.4 | 3,774.4 | 4,091.0 | 1,055.5 | 3,035.5 | 9,086.4 | 255.6 | 2,720.1 | 2,660.6 |
| 2035-11-11 | 28,902.5 | 15,318.3 | 924.9 | 6,358.6 | 8,034.9 | 3,951.3 | 4,083.6 | 1,053.6 | 3,030.1 | 9,104.3 | 289.0 | 2,667.1 | 2,662.4 |
| 2036-11-11 | 29,370.0 | 15,566.1 | 881.1 | 6,461.4 | 8,223.6 | 4,124.6 | 4,099.0 | 1,057.5 | 3,041.4 | 9,104.7 | 293.7 | 2,581.2 | 2,685.7 |

Period-1 bridge:

`$(303.1) NI + $2,133.0 D&A − $16,195.0 capex − $(1,817.0) WC investment + $10,761.7 net borrowing = $(1,786.5)m owner cash`.

### Operating balance sheet

| End date | Fixed operating assets | Operating WC | Invested capital | Debt | Operating common equity |
|---|---:|---:|---:|---:|---:|
| 2027-11-11 | 40,752.3 | (11,818.8) | 28,933.5 | 25,030.4 | 3,903.1 |
| 2028-11-11 | 52,637.8 | (13,022.4) | 39,615.4 | 34,418.3 | 5,197.1 |
| 2029-11-11 | 61,880.8 | (13,638.6) | 48,242.2 | 42,000.1 | 6,242.2 |
| 2030-11-11 | 68,046.7 | (13,638.6) | 54,408.1 | 47,419.1 | 6,989.1 |
| 2031-11-11 | 72,714.8 | (13,512.4) | 59,202.3 | 51,632.5 | 7,569.8 |
| 2032-11-11 | 76,434.6 | (13,326.4) | 63,108.1 | 55,065.1 | 8,043.0 |
| 2033-11-11 | 79,629.5 | (13,104.2) | 66,525.4 | 58,068.4 | 8,456.9 |
| 2034-11-11 | 82,469.0 | (12,848.6) | 69,620.4 | 60,788.5 | 8,831.9 |
| 2035-11-11 | 85,214.8 | (12,559.6) | 72,655.2 | 63,455.7 | 9,199.5 |
| 2036-11-11 | 87,858.1 | (12,265.9) | 75,592.2 | 66,036.9 | 9,555.3 |

### Terminal value

Terminal revenue is `$30,251.1m`; adjusted EBITDA `$16,033.1m`; SBC `$907.5m`; D&A `$6,655.2m`; capex `$9,377.8m`; WC investment `$302.5m`; net investment `$3,025.1m`; net borrowing `$2,658.7m`; net income `$3,100.0m`; owner cash `$2,733.6m`.

| Metric | Result |
|---|---:|
| Terminal growth | 3.0% J |
| Reinvestment rate | 48.13% D |
| Implied return on new capital | 6.23% D |
| Period 9–10 balance-sheet incremental return | 4.77% D |
| PV of explicit owner cash | 5,267.6 |
| PV of terminal value | 17,436.1 |
| Excess assets | 9,162.6 |
| **Equity value** | **31,866.4** |
| **Per share** | **$99.06** |

## O3 — Buildout Shortfall

Capacity demand remains, but commissioning, power, permitting or acceptance delays prevent timely monetization. Lenders are assumed to provide only 35% of incremental net investment because the disclosed secured facility is backed by already deployed GPUs and contracted cash flows; delayed assets do not satisfy that condition. The 35% is a judgment, not a quoted commitment. Value is **$0**, with an unfloored value of **$(42.03)/share**.

### Revenue drivers

| End date | Avg MW | ACV/MW | Infrastructure | Platform | Avride | TripleTen | Eliminations | Revenue | Growth |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 250 | 21.50 | 5,375.0 | 200.0 | 10.0 | 50.0 | (40.0) | 5,595.0 | — |
| 2028-11-11 | 380 | 21.50 | 8,170.0 | 300.0 | 20.0 | 60.0 | (45.0) | 8,505.0 | 52.0% |
| 2029-11-11 | 480 | 21.50 | 10,320.0 | 450.0 | 40.0 | 70.0 | (50.0) | 10,830.0 | 27.3% |
| 2030-11-11 | 520 | 21.00 | 10,920.0 | 600.0 | 70.0 | 80.0 | (55.0) | 11,615.0 | 7.2% |
| 2031-11-11 | 565 | 20.50 | 11,582.5 | 750.0 | 110.0 | 90.0 | (60.0) | 12,472.5 | 7.4% |
| 2032-11-11 | 610 | 20.00 | 12,200.0 | 900.0 | 160.0 | 100.0 | (70.0) | 13,290.0 | 6.6% |
| 2033-11-11 | 655 | 19.50 | 12,772.5 | 1,050.0 | 220.0 | 110.0 | (80.0) | 14,072.5 | 5.9% |
| 2034-11-11 | 695 | 19.00 | 13,205.0 | 1,200.0 | 270.0 | 120.0 | (90.0) | 14,705.0 | 4.5% |
| 2035-11-11 | 730 | 18.50 | 13,505.0 | 1,350.0 | 330.0 | 130.0 | (95.0) | 15,220.0 | 3.5% |
| 2036-11-11 | 760 | 18.00 | 13,680.0 | 1,500.0 | 400.0 | 140.0 | (100.0) | 15,620.0 | 2.6% |

### Ratio path

| Ratio | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Adjusted EBITDA/revenue | 24.0% | 32.0% | 38.0% | 41.0% | 43.0% | 44.0% | 45.0% | 45.5% | 46.0% | 46.0% |
| SBC/revenue | 9.0% | 8.0% | 7.0% | 6.5% | 6.0% | 5.5% | 5.0% | 4.8% | 4.6% | 4.5% |
| D&A/revenue | 32.0% | 30.0% | 28.0% | 27.0% | 26.5% | 26.0% | 25.5% | 25.0% | 25.0% | 25.0% |
| Capex/revenue | 215.0% | 120.0% | 85.0% | 60.0% | 45.0% | 38.0% | 34.0% | 32.0% | 31.0% | 30.0% |
| WC investment/revenue | (18.0)% | (5.0)% | 0.0% | 3.0% | 2.0% | 1.0% | 0.0% | 0.0% | 0.0% | 0.0% |

### Income and owner cash

| End date | Revenue | Adj. EBITDA | SBC | D&A | EBIT | Interest | Pretax | Tax | Net income | Capex | WC investment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 5,595.0 | 1,342.8 | 503.6 | 1,790.4 | (951.2) | 856.1 | (1,807.3) | 0.0 | (1,807.3) | 12,029.3 | (1,007.1) | 3,231.1 | (7,807.9) |
| 2028-11-11 | 8,505.0 | 2,721.6 | 680.4 | 2,551.5 | (510.3) | 1,137.5 | (1,647.8) | 0.0 | (1,647.8) | 10,206.0 | (425.3) | 2,530.2 | (6,346.8) |
| 2029-11-11 | 10,830.0 | 4,115.4 | 758.1 | 3,032.4 | 324.9 | 1,402.1 | (1,077.2) | 0.0 | (1,077.2) | 9,205.5 | 0.0 | 2,160.6 | (5,089.7) |
| 2030-11-11 | 11,615.0 | 4,762.2 | 755.0 | 3,136.1 | 871.1 | 1,664.3 | (793.2) | 0.0 | (793.2) | 6,969.0 | 348.5 | 1,463.5 | (3,511.1) |
| 2031-11-11 | 12,472.5 | 5,363.2 | 748.4 | 3,305.2 | 1,309.6 | 1,892.3 | (582.7) | 0.0 | (582.7) | 5,612.6 | 249.5 | 894.9 | (2,244.7) |
| 2032-11-11 | 13,290.0 | 5,847.6 | 731.0 | 3,455.4 | 1,661.3 | 1,963.9 | (302.7) | 0.0 | (302.7) | 5,050.2 | 132.9 | 604.7 | (1,425.7) |
| 2033-11-11 | 14,072.5 | 6,332.6 | 703.6 | 3,588.5 | 2,040.5 | 2,012.3 | 28.2 | 7.3 | 20.9 | 4,784.7 | 0.0 | 418.7 | (756.6) |
| 2034-11-11 | 14,705.0 | 6,690.8 | 705.8 | 3,676.3 | 2,308.7 | 2,045.8 | 262.9 | 67.8 | 195.1 | 4,705.6 | 0.0 | 360.3 | (474.0) |
| 2035-11-11 | 15,220.0 | 7,001.2 | 700.1 | 3,805.0 | 2,496.1 | 2,074.6 | 421.5 | 108.7 | 312.7 | 4,718.2 | 0.0 | 319.6 | (280.9) |
| 2036-11-11 | 15,620.0 | 7,185.2 | 702.9 | 3,905.0 | 2,577.3 | 2,100.2 | 477.1 | 123.1 | 354.0 | 4,686.0 | 0.0 | 273.4 | (153.6) |

Period-1 bridge:

`$(1,807.3) NI + $1,790.4 D&A − $12,029.3 capex − $(1,007.1) WC investment + $3,231.1 net borrowing = $(7,807.9)m owner cash`.

### Operating balance sheet

| End date | Fixed operating assets | Operating WC | Invested capital | Debt | Operating common equity |
|---|---:|---:|---:|---:|---:|
| 2027-11-11 | 36,929.1 | (11,008.9) | 25,920.2 | 17,499.8 | 8,420.4 |
| 2028-11-11 | 44,583.6 | (11,434.2) | 33,149.5 | 20,030.1 | 13,119.4 |
| 2029-11-11 | 50,756.7 | (11,434.2) | 39,322.6 | 22,190.6 | 17,132.0 |
| 2030-11-11 | 54,589.7 | (11,085.7) | 43,504.0 | 23,654.1 | 19,849.9 |
| 2031-11-11 | 56,897.1 | (10,836.3) | 46,060.9 | 24,549.0 | 21,511.8 |
| 2032-11-11 | 58,491.9 | (10,703.4) | 47,788.6 | 25,153.7 | 22,634.8 |
| 2033-11-11 | 59,688.1 | (10,703.4) | 48,984.7 | 25,572.4 | 23,412.3 |
| 2034-11-11 | 60,717.4 | (10,703.4) | 50,014.1 | 25,932.7 | 24,081.4 |
| 2035-11-11 | 61,630.6 | (10,703.4) | 50,927.3 | 26,252.3 | 24,675.0 |
| 2036-11-11 | 62,411.6 | (10,703.4) | 51,708.3 | 26,525.6 | 25,182.6 |

### Terminal value

Terminal revenue is `$16,088.6m`; adjusted EBITDA `$7,400.8m`; SBC `$724.0m`; D&A `$4,022.2m`; capex `$4,826.6m`; net investment `$804.4m`; net borrowing `$281.6m`; net income `$395.2m`; owner cash `$(127.7)m`.

| Metric | Result |
|---|---:|
| Terminal growth | 3.0% J |
| Reinvestment rate | 40.84% D |
| Implied return on new capital | 7.35% D |
| Period 9–10 balance-sheet incremental return | 7.72% D |
| PV of explicit owner cash | (21,869.8) |
| PV of terminal value | (814.6) |
| Excess assets | 9,162.6 |
| **Unfloored equity value** | **(13,521.8)** |
| Unfloored per share | $(42.03) |
| **Reported per share after floor** | **$0.00** |

## O4 — Demand Reset

Capacity is built, but declining scarcity, custom silicon, efficiency and hyperscaler supply reduce utilization and ACV/MW. Contracted revenue initially bridges the reset, while new borrowing stops and existing debt is refinanced at progressively higher rates. Value is **$0**, with an unfloored value of **$(9.58)/share**.

### Revenue drivers

| End date | Avg MW | ACV/MW | Infrastructure | Platform | Avride | TripleTen | Eliminations | Revenue | Growth |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 340 | 22.00 | 7,480.0 | 300.0 | 20.0 | 50.0 | (50.0) | 7,800.0 | — |
| 2028-11-11 | 560 | 21.00 | 11,760.0 | 500.0 | 40.0 | 60.0 | (55.0) | 12,305.0 | 57.8% |
| 2029-11-11 | 650 | 19.50 | 12,675.0 | 750.0 | 80.0 | 70.0 | (60.0) | 13,515.0 | 9.8% |
| 2030-11-11 | 650 | 18.00 | 11,700.0 | 950.0 | 130.0 | 80.0 | (65.0) | 12,795.0 | (5.3)% |
| 2031-11-11 | 620 | 17.00 | 10,540.0 | 1,150.0 | 190.0 | 90.0 | (70.0) | 11,900.0 | (7.0)% |
| 2032-11-11 | 590 | 16.50 | 9,735.0 | 1,350.0 | 260.0 | 100.0 | (80.0) | 11,365.0 | (4.5)% |
| 2033-11-11 | 570 | 16.00 | 9,120.0 | 1,550.0 | 340.0 | 110.0 | (85.0) | 11,035.0 | (2.9)% |
| 2034-11-11 | 560 | 15.50 | 8,680.0 | 1,750.0 | 420.0 | 120.0 | (90.0) | 10,880.0 | (1.4)% |
| 2035-11-11 | 560 | 15.00 | 8,400.0 | 1,950.0 | 500.0 | 130.0 | (95.0) | 10,885.0 | 0.0% |
| 2036-11-11 | 555 | 14.50 | 8,047.5 | 2,050.0 | 550.0 | 140.0 | (100.0) | 10,687.5 | (1.8)% |

### Ratio path

| Ratio | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Adjusted EBITDA/revenue | 30.0% | 38.0% | 41.0% | 40.0% | 40.0% | 41.0% | 42.0% | 42.5% | 43.0% | 43.0% |
| SBC/revenue | 8.0% | 7.0% | 6.0% | 5.5% | 5.0% | 4.8% | 4.5% | 4.3% | 4.2% | 4.0% |
| D&A/revenue | 30.0% | 28.0% | 27.0% | 27.0% | 26.5% | 26.0% | 25.5% | 25.0% | 25.0% | 25.0% |
| Capex/revenue | 115.0% | 70.0% | 45.0% | 30.0% | 25.0% | 23.0% | 22.5% | 23.0% | 24.0% | 23.8% |
| WC investment/revenue | (15.0)% | (5.0)% | 2.0% | 5.0% | 3.0% | 1.0% | 0.0% | 0.0% | 0.0% | 0.0% |

### Income and owner cash

| End date | Revenue | Adj. EBITDA | SBC | D&A | EBIT | Interest | Pretax | Tax | Net income | Capex | WC investment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | 7,800.0 | 2,340.0 | 624.0 | 2,340.0 | (624.0) | 856.1 | (1,480.1) | 0.0 | (1,480.1) | 8,970.0 | (1,170.0) | 0.0 | (6,940.1) |
| 2028-11-11 | 12,305.0 | 4,675.9 | 861.4 | 3,445.4 | 369.2 | 998.8 | (629.7) | 0.0 | (629.7) | 8,613.5 | (615.3) | 0.0 | (5,182.5) |
| 2029-11-11 | 13,515.0 | 5,541.2 | 810.9 | 3,649.1 | 1,081.2 | 1,141.5 | (60.3) | 0.0 | (60.3) | 6,081.8 | 270.3 | 0.0 | (2,763.3) |
| 2030-11-11 | 12,795.0 | 5,118.0 | 703.7 | 3,454.7 | 959.6 | 1,212.8 | (253.2) | 0.0 | (253.2) | 3,838.5 | 639.8 | 0.0 | (1,276.8) |
| 2031-11-11 | 11,900.0 | 4,760.0 | 595.0 | 3,153.5 | 1,011.5 | 1,284.2 | (272.7) | 0.0 | (272.7) | 2,975.0 | 357.0 | 0.0 | (451.2) |
| 2032-11-11 | 11,365.0 | 4,659.7 | 545.5 | 2,954.9 | 1,159.2 | 1,284.2 | (125.0) | 0.0 | (125.0) | 2,614.0 | 113.7 | 0.0 | 102.3 |
| 2033-11-11 | 11,035.0 | 4,634.7 | 496.6 | 2,813.9 | 1,324.2 | 1,284.2 | 40.0 | 10.3 | 29.7 | 2,482.9 | 0.0 | 0.0 | 360.7 |
| 2034-11-11 | 10,880.0 | 4,624.0 | 467.8 | 2,720.0 | 1,436.2 | 1,284.2 | 152.0 | 39.2 | 112.8 | 2,502.4 | 0.0 | 0.0 | 330.4 |
| 2035-11-11 | 10,885.0 | 4,680.6 | 457.2 | 2,721.3 | 1,502.1 | 1,284.2 | 217.9 | 56.2 | 161.7 | 2,612.4 | 0.0 | 0.0 | 270.6 |
| 2036-11-11 | 10,687.5 | 4,595.6 | 427.5 | 2,671.9 | 1,496.3 | 1,284.2 | 212.1 | 54.7 | 157.4 | 2,543.6 | 0.0 | 0.0 | 285.6 |

Period-1 bridge:

`$(1,480.1) NI + $2,340.0 D&A − $8,970.0 capex − $(1,170.0) WC investment + $0 net borrowing = $(6,940.1)m owner cash`.

### Operating balance sheet

| End date | Fixed operating assets | Operating WC | Invested capital | Debt | Operating common equity |
|---|---:|---:|---:|---:|---:|
| 2027-11-11 | 33,320.3 | (11,171.8) | 22,148.5 | 14,268.7 | 7,879.8 |
| 2028-11-11 | 38,488.4 | (11,787.1) | 26,701.3 | 14,268.7 | 12,432.6 |
| 2029-11-11 | 40,921.1 | (11,516.8) | 29,404.3 | 14,268.7 | 15,135.6 |
| 2030-11-11 | 41,304.9 | (10,877.0) | 30,427.9 | 14,268.7 | 16,159.2 |
| 2031-11-11 | 41,126.4 | (10,520.0) | 30,606.4 | 14,268.7 | 16,337.7 |
| 2032-11-11 | 40,785.5 | (10,406.4) | 30,379.1 | 14,268.7 | 16,110.4 |
| 2033-11-11 | 40,454.4 | (10,406.4) | 30,048.1 | 14,268.7 | 15,779.4 |
| 2034-11-11 | 40,236.8 | (10,406.4) | 29,830.5 | 14,268.7 | 15,561.8 |
| 2035-11-11 | 40,128.0 | (10,406.4) | 29,721.6 | 14,268.7 | 15,452.9 |
| 2036-11-11 | 39,999.7 | (10,406.4) | 29,593.4 | 14,268.7 | 15,324.7 |

### Terminal value

Terminal revenue is `$10,580.6m`; adjusted EBITDA `$4,549.7m`; SBC `$423.2m`; D&A `$2,645.2m`; capex `$2,518.2m`; net disinvestment `$127.0m`; net borrowing zero; net income `$146.3m`; owner cash `$273.2m`.

| Metric | Result |
|---|---:|
| Terminal growth | (1.0)% J |
| Reinvestment rate | (11.55)% D |
| Implied return on new capital | 8.66% D |
| Period 9–10 balance-sheet incremental return | 3.40% D |
| PV of explicit owner cash | (13,315.8) |
| PV of terminal value | 1,071.8 |
| Excess assets | 9,162.6 |
| **Unfloored equity value** | **(3,081.3)** |
| Unfloored per share | $(9.58) |
| **Reported per share after floor** | **$0.00** |

The negative growth and reinvestment rates represent managed shrinkage, not a growing perpetuity.

## O5 — Capital Restructuring

O5 is valued on its restructuring mechanism rather than on ten-year financial statements. Existing common receives no distributions. The owner-funding convention records `$1.0bn J` at the first period end and `$0.75bn J` at the second, followed by restructuring at the third period end and zero common recovery.

| Event | Date | Common flow |
|---|---|---:|
| Pre-event owner funding | 2027-11-11 | (1,000.0) J |
| Pre-event owner funding | 2028-11-11 | (750.0) J |
| Restructuring/common recovery | 2029-11-11 | 0.0 J |

PV is `$(1,540.9)m`, or `$(4.79)/share` unfloored. The reported value is **$0**.

Zero recovery is a judgment because no liquidation appraisal exists. It reflects the secured facilities, convertible claims, customer obligations, leases, power commitments and specialized assets ahead of common. Excess cash and investments are assumed consumed or captured by senior claims and are not added again.

## Period-1 tests and justifications

The latest reported quarter is Q2 2026. Its annualized run rates are approximately:

- Revenue: `$582.3m × 4 = $2,329.2m D`.
- Group adjusted EBITDA margin: `$236.2m / $582.3m = 40.56% D`.
- Capex: approximately `$5.7bn × 4 = $22.8bn D`.
- D&A: `$259.7m × 4 = $1,038.8m D`.
- Tax expense: `$13.7m × 4 = $54.8m D`, but the effective rate is not meaningful because the quarter had a pretax loss.

Q2 revenue, margin, D&A, capex and the five-year server life are in Nebius’s Q2 shareholder letter, financial update pp. 9–10. [Nebius, Q2 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094568/tm2622968d1_ex99-2.htm?output=1).

| Outcome | Line | FY2026 guidance | Q2 annualized run rate | Period-1 model | Period-1 management target or signed-contract evidence |
|---|---|---|---:|---:|---|
| O1 | Revenue | $3.0–$3.4bn | 2,329.2 | 8,450.0 | $7–$9bn YE2026 ARR; >1GW deployment/year from 2027; $13.497bn RPO expected in first 24 months |
| O1 | Adj. EBITDA margin | ~40% | 40.56% | 43.0% | Platform/asset-light contribution is outcome condition |
| O1 | Capex | $20–$25bn | ~22,800 | 16,055.0 | >1GW annual deployment, with some partner-funded capacity |
| O1 | D&A | None | 1,038.8 | 2,197.0 | Five-year server life; large uncommissioned asset base enters service |
| O1 | Tax | None | 54.8 expense | 0.0 | 25.8% statutory rate; pretax loss in P1 |
| O2 | Revenue | $3.0–$3.4bn | 2,329.2 | 7,900.0 | Same ARR/RPO evidence; less platform revenue than O1 |
| O2 | Adj. EBITDA margin | ~40% | 40.56% | 41.0% | Contracted-infrastructure scale |
| O2 | Capex | $20–$25bn | ~22,800 | 16,195.0 | Continued owned and colocated build |
| O2 | D&A | None | 1,038.8 | 2,133.0 | Commissioning of 2026 build |
| O2 | Tax | None | 54.8 expense | 0.0 | 25.8% statutory rate; pretax loss |
| O3 | Revenue | $3.0–$3.4bn | 2,329.2 | 5,595.0 | Below $7–$9bn ARR because delivery and acceptance fail |
| O3 | Adj. EBITDA margin | ~40% | 40.56% | 24.0% | Idle assets and delivery costs |
| O3 | Capex | $20–$25bn | ~22,800 | 12,029.3 | Build continues, but slower and less lender-funded |
| O3 | D&A | None | 1,038.8 | 1,790.4 | Commissioned portion rises despite delays |
| O3 | Tax | None | 54.8 expense | 0.0 | Pretax loss |
| O4 | Revenue | $3.0–$3.4bn | 2,329.2 | 7,800.0 | Contracts bridge early reset; deterioration follows |
| O4 | Adj. EBITDA margin | ~40% | 40.56% | 30.0% | Lower pricing/utilization |
| O4 | Capex | $20–$25bn | ~22,800 | 8,970.0 | New build is curtailed |
| O4 | D&A | None | 1,038.8 | 2,340.0 | D&A remains high on already-built capacity |
| O4 | Tax | None | 54.8 expense | 0.0 | Pretax loss |
| O5 | Revenue/margin/capex/D&A/tax | Same available guidance | Same latest-quarter evidence | Not modeled | Restructuring mechanism supersedes operating statements |

Management’s FY2026 guidance of $3.0–$3.4bn revenue, $7–$9bn year-end ARR and approximately 40% adjusted EBITDA margin was published in the Q1 2026 shareholder deck and reaffirmed in Q2. [Nebius, Q1 2026 shareholder deck, p. 2](https://assets.nebius.com/assets/aa1bc2e6-df83-40cd-a6a2-95e7cda3d16c/Nebius%20SHL_Q1%202026.pdf).

Every operating outcome’s period-1 revenue is more than 2% above the FY2026 guidance midpoint and more than 10% above the Q2 annualized run rate. The periods are not comparable: only approximately 50 days of period 1 fall in 2026; the other approximately 315 days are in 2027. Management said most Q2 deals were for late-2026 capacity and would contribute primarily to 2027 revenue, that new deals carried $20–$25m ACV/MW, and that deployment should exceed 1GW annually beginning in 2027. [Nebius, Q2 letter, pp. 3–4](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094568/tm2622968d1_ex99-2.htm?output=1).

The $37.491bn June RPO was expected to be recognized 36% in the first 24 months, 40% in months 25–48 and the balance thereafter. [Nebius, H1 statements, Note 4, remaining performance obligations](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm).

O1’s 43% period-1 margin is more than 10% above the Q2 group margin on a relative basis. It is supported only inside O1 by platform/software scale and the partner-funded model; it remains below the Q2 AI-cloud segment’s 49.7%. O3 and O4 margins are more than 10% below the Q2 run rate because idle capacity or falling utilization is their defining mechanism.

All period-1 capex figures differ by more than 10% from the Q2 annualized run rate. Q2 was the peak pre-deployment build; period 1 begins after the 2026 capacity has largely been purchased. O3 slows construction because of execution failures, while O4 curtails new construction after the demand reset.

All period-1 D&A figures exceed the Q2 run rate by more than 10% because June PPE included `$7.836bn` of assets not yet in use and because substantial 2026 capex is assumed commissioned during period 1. [Nebius, H1 statements, Note 7, property and equipment](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm).

## Assumption register

| Assumption | Definition and period | Value | Outcomes | Evidence and uncertainty |
|---|---|---:|---|---|
| Equity hurdle | Treasury 10-year + implied ERP | 9.39% | All | Primary rate sources in constants line; no beta or company premium added |
| Tax | Cash tax on positive modeled pretax income | 25.8% | O1–O4 | Dutch statutory rate disclosed in H1 Note 10; loss years pay zero; NOL availability is not assumed |
| Diluted shares | Constant point count | 321.695845m | All | Weigh-stage post-exchange correction; approximately 15.8m exchange shares make the last digits mechanically precise but economically approximate |
| Excess assets | Excess cash plus equity investments | $9,162.6m | O1–O4 | June balance-sheet amounts; investment income and interest income excluded from forecast; unavailable in O5 |
| Baseline leverage | June debt/operating invested capital | 87.8861738% | O1–O2 | Filing balances; extremely high and therefore a major value sensitivity |
| O3 borrowing | Lender share of incremental net investment | 35% J | O3 | Secured facility required deployed GPUs and contracted cash flow; exact stressed advance rate is undisclosed |
| O4 borrowing | New net borrowing | 0% J | O4 | Demand reset removes the collateral economics for growth borrowing; existing debt remains refinanced |
| Interest | Rate on opening debt | O1/O2 6.0%→6.5%; O3 6.0%→8.0%; O4 6.0%→9.0% | O1–O4 | Existing effective note rates were 4.15%–7.06%; July facility is SOFR+2.50%; Citi is initially SOFR+2.75%, rising to 3.50% spread |
| Infrastructure ACV | Annual revenue per average monetized MW | O1 $22m→$19m; O2 $22m→$18m; O3 $21.5m→$18m; O4 $22m→$14.5m | O1–O4 | Q2 deals were $20–$25m/MW; fades reflect competition and technology efficiency |
| Active capacity | Average revenue-generating MW | O1 350→2,550; O2 340→1,425; O3 250→760; O4 340→555 | O1–O4 | Management’s >1GW annual deployment target is capacity added, not necessarily fully active average MW; timing remains highly uncertain |
| Platform revenue | Software, inference and ecosystem revenue | $0.7bn→$14.2bn O1; $0.4bn→$2.95bn O2; $0.2bn→$1.5bn O3; $0.3bn→$2.05bn O4 | O1–O4 | Not separately reported; wholly judgmental and the main distinction between O1 and O2 |
| SBC | Expense included in operating cost | 7%→2.5% O1; 7%→3% O2; 9%→4.5% O3; 8%→4% O4 | O1–O4 | H1 SBC was 14.0% of revenue; scale drives the fade, but no add-back is permitted |
| D&A | Depreciation and amortization/revenue | 26%→17% O1; 27%→22% O2; 32%→25% O3; 30%→25% O4 | O1–O4 | Five-year server life and large installed asset base; hardware obsolescence could make economic depreciation higher |
| Capex | Purchases of PPE/intangibles | Full annual paths shown | O1–O4 | FY2026 guide $20–$25bn and Q2 approximately $5.7bn; later ratios incorporate refresh capex |
| Working capital | Increase in operating assets less operating liabilities | Full paths shown | O1–O4 | Early negative investment reflects prepayments; later positive ratios reflect normalized receivables and contract-liability runoff |
| Terminal growth | Nominal perpetual growth | 3% O1–O3; (1)% O4 | O1–O4 | Federal Reserve September 2026 longer-run medians were 2% real GDP and 2% PCE inflation; 3% is below the approximate combined nominal rate because no structural moat was established. O4 shrinks |
| O5 event | Timing and recovery | Restructuring in P3; zero common recovery | O5 | No primary liquidation appraisal exists; zero is a judgment, not a sourced recovery estimate |

The interest evidence is in Nebius’s debt note and financing releases. [H1 2026 Note 12](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm); [July secured facility](https://www.sec.gov/Archives/edgar/data/1513845/000110465926084452/tm2620683d1_ex99-1.htm); [Citi facility](https://nebius.com/newsroom/nebius-secures-3-5-billion-financing-facility-with-citi).

The macro terminal reference is the [Federal Reserve, September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), retrieved November 11, 2026, 17:36 CST.

## Contract, pricing and competition support

Microsoft’s contract is up to `$17.3929bn` over five years, conditional on deployment and availability, with upfront payments of approximately `$6.9581bn`; Microsoft can receive service credits or terminate individual tranches for specified delivery and availability failures. [Nebius 2025 20-F, Note 4, pp. F-16–F-17](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm?output=1); [filed Microsoft SOW, acceptance and delay provisions](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231xex4d4.htm).

Meta’s 2026 orders comprise `$12bn` of dedicated five-year capacity starting in early 2027 plus a potential `$15bn` obligation to purchase specified capacity that Nebius cannot sell to third parties. This supports early utilization but does not prove premium third-party demand. [Nebius March 16, 2026 Form 6-K, lines 63–70](https://www.sec.gov/Archives/edgar/data/1513845/000110465926027886/tm268879d1_6k.htm).

The price fade is supported by customer-side evidence rather than by analyst forecasts. Microsoft reported adding approximately 1GW in one quarter, expanding custom silicon and reducing GPU cost by 84%–89% in selected workloads. [Microsoft FY2026 Q4 earnings call, lines 42–90](https://www.microsoft.com/en-us/investor/events/fy-2026/earnings-fy-2026-q4). CoreWeave demonstrates both the upside and capital risk: Q3 adjusted EBITDA margin was 62%, but interest expense was `$846m` against `$207m` operating income, while 2026 capex guidance was `$37–$39bn`. [CoreWeave Q3 2026 results, financial highlights and outlook](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm).

## Terminal fade and sensitivities

Periods 7–10 fade growth, margin and capex toward terminal economics. Period-10 revenue growth is 1.7% in O1, 1.6% in O2, 2.6% in O3 and negative 1.8% in O4—each within two percentage points of its terminal rate.

| Outcome | `r − 100bp` | Base `r` | `r + 100bp` | Period-6 ratios retained in terminal | Unfloored pre-fade value |
|---|---:|---:|---:|---:|---:|
| O1 | $555.25 | $457.34 | $386.52 | $409.92 | $409.92 |
| O2 | $116.85 | $99.06 | $86.22 | $83.18 | $83.18 |
| O3 | $0.00 | $0.00 | $0.00 | $0.00 | $(68.66) |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 | $(12.83) |
| O5 | $0.00 | $0.00 | $0.00 | Not applicable | Not applicable |

The period-6-ratio sensitivity holds terminal operating, D&A, capex, SBC and working-capital ratios at period 6 while leaving period-10 revenue and terminal growth unchanged. It is a mechanical sensitivity, not another outcome.

| Outcome | Terminal growth | Terminal reinvestment rate | `g/reinvestment rate` | Balance-sheet incremental return | `r` | Beyond-year-10 moat needed? |
|---|---:|---:|---:|---:|---:|---|
| O1 | 3.0% | 32.28% | 9.29% | 5.22% | 9.39% | No; returns do not exceed `r` |
| O2 | 3.0% | 48.13% | 6.23% | 4.77% | 9.39% | No |
| O3 | 3.0% | 40.84% | 7.35% | 7.72% | 9.39% | No |
| O4 | (1.0)% | (11.55)% | 8.66% | 3.40% | 9.39% | No; shrinking asset base |

## Reproducibility and limitations

All calculations are in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/NBIS/NBIS-20261111T225602Z-5a42/workings/03-model-dcf.ps1). It uses decimal arithmetic, repeated-multiplication discount factors, checks probabilities exactly sum to one, validates every owner-cash bridge and balance-sheet roll-forward, verifies zero borrowing in that sensitivity, and rejects terminal returns above `r`. SHA-256: `7F840107918B339618228AF97C8DF23E35AEF65CC481F9DDB3B1033297FE786C`.

Principal limitations are:

- The latest filed balance sheet is June 30, more than four months before valuation. The stub is explicit but judgmental.
- The August note exchange disclosed “approximately” 15.8m shares, so the diluted count is not exact despite its displayed arithmetic.
- Nebius does not disclose platform/software revenue separately, making O1’s most important driver a judgment.
- Average active MW is not reported. Connected, contracted and revenue-generating capacity are different measures.
- Customer prepayments reduce near-term owner funding but create future service obligations; they are not free financing.
- `L` is exceptionally high because deferred revenue reduces operating invested capital and June debt was already substantial. The zero-borrowing values show how much O1 and O2 depend on continued lender support.
- The O3 35% lending share, O4 no-new-borrowing path and O5 zero recovery are judgments necessitated by missing committed advance rates and liquidation evidence.
- No forecast acquisition spending is included. If platform growth requires further acquisitions rather than internal operating expense and capex, O1 is overstated.
- No Q3 2026 Nebius result is used because it was scheduled for release after the valuation date.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Breakout | 25% | **$457.34** |
| O2 | Contracted Scale | 40% | **$99.06** |
| O3 | Buildout Shortfall | 17% | **$0.00** |
| O4 | Demand Reset | 13% | **$0.00** |
| O5 | Capital Restructuring | 5% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$153.96** |