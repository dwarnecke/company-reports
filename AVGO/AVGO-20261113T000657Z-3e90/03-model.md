**Constants — `r = 9.51% D = 5.10%` U.S. Treasury nominal 10-year par yield observed November 12, 2026 ([Treasury, November 12 row, “10 Yr” column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)) `+ 4.41%` Damodaran implied U.S. ERP, trailing 12 months with adjusted payout, November 1, 2026 ([Damodaran, ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 12, 2026; diluted shares `4,894.629865m D`; excess assets `$13,975m D`; `L = 40.9407858% D = $59,419m carrying debt / ($59,419m debt + $99,690m equity − $13,975m excess cash)`; schedules are USD millions except per-share figures.**

# Broadcom Inc. (AVGO) — Model Stage

**S** denotes a sourced fact, **D** a calculation from stated inputs, and **J** a judgment. Online sources were retrieved November 12, 2026, between 18:07 and 18:51 CST. No market quote, analyst estimate, consensus forecast, price target or reverse DCF entered the model.

All calculations use decimal arithmetic and are reproducible in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261113T000657Z-3e90/workings/03-model-dcf.ps1). The script first reproduces the known check `10 / 4 = 2.5`, the hurdle-rate addition, the debt share, every annual schedule, terminal value and sensitivity.

## Starting point

| Baseline line | Amount | Classification |
|---|---:|---|
| TTM revenue | 89,104 | D |
| TTM common net income | 38,265 | D |
| TTM D&A | 8,764 | D |
| TTM capex | 1,250 | D |
| TTM working-capital investment | 11,018 | D |
| TTM other identified reinvestment | 287 | D |
| TTM net borrowing | (4,721) | D |
| TTM preliminary owner cash | 29,753 | D |
| Latest operating NWC | 12,205 | D |
| Opening invested capital | 145,134 | D |
| Opening carrying debt | 59,419 | S |
| Opening operating equity, including minimum operating cash | 85,715 | D |

The TTM bridge and balance-sheet inputs come from Broadcom’s [FY2025 Form 10-K, statements pp. 47–50 and Notes 5, 6, 10 and 13](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm) and [Q3 FY2026 Form 10-Q, pp. 2–5, 10–11 and 15–21](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).

Latest operating NWC is:

\[
13{,}707\ AR + 4{,}523\ inventory + 9{,}968\ other\ current\ assets
-4{,}000\ AP-1{,}506\ compensation-9{,}501\ contract\ liabilities-986\ other
=12{,}205.
\]

Tax and interest payables are excluded from operating NWC. Invested capital is rolled as prior invested capital plus capex less D&A plus working-capital and other reinvestment. Debt is rolled by the policy’s net-borrowing rule; operating equity is the residual.

The historical reference ranges were:

| Metric | FY2021–FY2025 range | TTM |
|---|---:|---:|
| GAAP operating margin | 26.10%–45.25% | 48.05% |
| D&A/revenue | 10.71%–22.01% | 9.84% |
| Capex/revenue | 0.98%–1.61% | 1.40% |
| WC investment/revenue | (0.61)%–7.64% | 12.37% |
| Other reinvestment/revenue | 1.07%–5.66% | 0.32% |
| SBC/revenue | 4.62%–11.85% | 9.52% |

Sources are Broadcom’s [FY2021](https://www.sec.gov/Archives/edgar/data/1730168/000173016821000153/avgo-20211031.htm), [FY2022](https://www.sec.gov/Archives/edgar/data/1730168/000173016822000118/avgo-20221030.htm), [FY2023](https://www.sec.gov/Archives/edgar/data/1730168/000173016823000096/avgo-20231029.htm), [FY2024](https://www.sec.gov/Archives/edgar/data/1730168/000173016824000139/avgo-20241103.htm) and [FY2025](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm) Forms 10-K, consolidated statements of operations and cash flows.

The forecast excludes identifiable TTM restructuring/impairment, acquisition and debt-extinguishment one-offs from its normalized operating paths. It also removes income earned by the separately valued excess assets. O4 and O5 separately include the impairment and support costs inherent in their mechanisms. SBC remains inside operating expense and net income and is never added back.

## Period 1 construction

Period 1 is November 13, 2026 through November 12, 2027. The fiscal Q4 that ended shortly before the valuation date was still unreported and is excluded from future receipts. Period 1 therefore approximates the remaining portion of FY2027 Q1, FY2027 Q2–Q4 and approximately the first eleven days of FY2028 Q1.

The latest-quarter run rate is Q3 multiplied by four. Its normalized GAAP operating margin adds back only Q3 restructuring charges of `$12m + $103m`, producing `54.31% D`; acquisition-related amortization remains an operating cost. Q3 annualized D&A is `(2,042 + 171) × 4 = $8,852m D`. Sources: [Q3 Form 10-Q, statements pp. 3 and 5](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm) and [Q3 results, financial statements and outlook](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000076/avgo-08022026x8kxex99.htm).

Management’s derived `$167.0bn` period-one revenue benchmark is `$115.0bn` FY2027 AI revenue plus Q4’s annualized `$17.2bn` non-AI semiconductor and `$34.8bn` software rates. The longer-term AI targets, deployment constraints and capex guidance are in Broadcom’s [Q3 earnings-call archive, prepared remarks and outlook](https://investors.broadcom.com/events/event-details/q3-2026-broadcom-earnings-conference-call).

| ID | Line | Outcome P1 | Guidance annualized | Q3 run rate | P1 management target or signed contract |
|---|---|---:|---:|---:|---:|
| O1 | Revenue | $167.500bn | $139.200bn | $118.364bn | $167.000bn D |
| O1 | Operating margin | 50.0% GAAP | 66.0% non-GAAP | 54.31% normalized GAAP | — |
| O1 | Capex | $6.700bn | $5.600bn | $2.128bn | — |
| O1 | D&A | $9.213bn | — | $8.852bn | — |
| O1 | Tax rate | 17.0% | 16.0% non-GAAP | 14.32% GAAP | — |
| O2 | Revenue | $157.500bn | $139.200bn | $118.364bn | $167.000bn D |
| O2 | Operating margin | 50.0% GAAP | 66.0% non-GAAP | 54.31% normalized GAAP | — |
| O2 | Capex | $5.985bn | $5.600bn | $2.128bn | — |
| O2 | D&A | $9.135bn | — | $8.852bn | — |
| O2 | Tax rate | 17.0% | 16.0% non-GAAP | 14.32% GAAP | — |
| O3 | Revenue | $132.500bn | $139.200bn | $118.364bn | $167.000bn D |
| O3 | Operating margin | 35.0% GAAP | 66.0% non-GAAP | 54.31% normalized GAAP | — |
| O3 | Capex | $4.638bn | $5.600bn | $2.128bn | — |
| O3 | D&A | $8.878bn | — | $8.852bn | — |
| O3 | Tax rate | 17.0% | 16.0% non-GAAP | 14.32% GAAP | — |
| O4 | Revenue | $106.500bn | $139.200bn | $118.364bn | $167.000bn D |
| O4 | Operating margin | (5.0)% GAAP | 66.0% non-GAAP | 54.31% normalized GAAP | — |
| O4 | Capex | $2.130bn | $5.600bn | $2.128bn | — |
| O4 | D&A | $8.840bn | — | $8.852bn | — |
| O4 | Tax rate | 0.0% | 16.0% non-GAAP | 14.32% GAAP | — |
| O5 | Revenue before workout | $90.000bn | $139.200bn | $118.364bn | $167.000bn D |
| O5 | Operating margin | (20.0)% | 66.0% non-GAAP | 54.31% normalized GAAP | — |
| O5 | Capex | $0.900bn | $5.600bn | $2.128bn | — |
| O5 | D&A | $7.200bn | — | $8.852bn | — |
| O5 | Tax rate | 0.0% | 16.0% non-GAAP | 14.32% GAAP | — |

## O1 — Platform renewal

The representative path uses the FY2027 and FY2028 AI targets, then assumes repeat-generation awards sustain AI revenue through period 10. Software rises from `$35.0bn` to `$53.0bn`; non-AI semiconductor rises from `$17.5bn` to `$22.0bn`. Consolidated GAAP operating margin fades from 50% to 46% as lower-margin XPU and system content becomes the larger mix.

### Operating and income schedule

| P | End date | AI | Non-AI semi | Software | Revenue | Op. margin | EBIT | Interest | Tax rate / tax | Common NI | SBC memo |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 115,000.0 | 17,500.0 | 35,000.0 | 167,500.0 | 50.0% | 83,750.0 | 3,089.8 | 17% / 13,712.2 | 66,948.0 | 13,400.0 |
| 2 | 2028-11-12 | 230,000.0 | 18,000.0 | 37,000.0 | 285,000.0 | 48.0% | 136,800.0 | 3,811.2 | 18% / 23,938.0 | 109,050.8 | 19,950.0 |
| 3 | 2029-11-12 | 280,000.0 | 18,500.0 | 39,000.0 | 337,500.0 | 47.0% | 158,625.0 | 4,934.3 | 19% / 29,201.2 | 124,489.4 | 21,937.5 |
| 4 | 2030-11-12 | 320,000.0 | 19,000.0 | 41,000.0 | 380,000.0 | 47.0% | 178,600.0 | 5,731.6 | 20% / 34,573.7 | 138,294.7 | 22,800.0 |
| 5 | 2031-11-12 | 350,000.0 | 19,500.0 | 43,000.0 | 412,500.0 | 47.0% | 193,875.0 | 6,380.0 | 20% / 37,499.0 | 149,996.0 | 22,687.5 |
| 6 | 2032-11-12 | 370,000.0 | 20,000.0 | 45,000.0 | 435,000.0 | 47.0% | 204,450.0 | 7,039.8 | 20% / 39,482.0 | 157,928.2 | 22,620.0 |
| 7 | 2033-11-12 | 385,000.0 | 20,500.0 | 47,000.0 | 452,500.0 | 46.5% | 210,412.5 | 7,656.7 | 20% / 40,551.2 | 162,204.6 | 22,625.0 |
| 8 | 2034-11-12 | 400,000.0 | 21,000.0 | 49,000.0 | 470,000.0 | 46.0% | 216,200.0 | 8,278.5 | 20% / 41,584.3 | 166,337.2 | 23,500.0 |
| 9 | 2035-11-12 | 415,000.0 | 21,500.0 | 51,000.0 | 487,500.0 | 46.0% | 224,250.0 | 8,909.8 | 20% / 43,068.0 | 172,272.1 | 24,375.0 |
| 10 | 2036-11-12 | 430,000.0 | 22,000.0 | 53,000.0 | 505,000.0 | 46.0% | 232,300.0 | 9,615.8 | 20% / 44,536.8 | 178,147.4 | 25,250.0 |

### Owner cash and operating balance sheet

| P | Common NI | D&A | Capex | NWC end | WC investment | Other reinvestment | Net borrowing | Owner cash | Margin | IC end | Debt end | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 66,948.0 | 9,212.5 | 6,700.0 | 25,125.0 | 12,920.0 | 20,100.0 | 12,490.0 | 48,930.5 | 29.2% | 175,641.5 | 71,909.0 | 44,681.3 |
| 2 | 109,050.8 | 12,825.0 | 11,400.0 | 45,600.0 | 20,475.0 | 28,500.0 | 19,467.3 | 80,968.2 | 28.4% | 223,191.5 | 91,376.4 | 67,516.0 |
| 3 | 124,489.4 | 13,500.0 | 12,825.0 | 50,625.0 | 5,025.0 | 27,000.0 | 12,834.9 | 105,974.4 | 31.4% | 254,541.5 | 104,211.3 | 80,693.7 |
| 4 | 138,294.7 | 14,060.0 | 13,680.0 | 53,200.0 | 2,575.0 | 26,600.0 | 11,788.9 | 121,288.6 | 31.9% | 283,336.5 | 116,000.2 | 84,334.4 |
| 5 | 149,996.0 | 14,437.5 | 14,437.5 | 55,687.5 | 2,487.5 | 26,812.5 | 11,995.7 | 132,691.6 | 32.2% | 312,636.5 | 127,995.8 | 84,250.9 |
| 6 | 157,928.2 | 14,355.0 | 14,790.0 | 56,550.0 | 862.5 | 26,100.0 | 11,216.8 | 141,747.4 | 32.6% | 340,034.0 | 139,212.6 | 82,185.0 |
| 7 | 162,204.6 | 14,480.0 | 14,932.5 | 56,562.5 | 12.5 | 27,150.0 | 11,305.8 | 145,895.4 | 32.2% | 367,649.0 | 150,518.4 | 77,244.1 |
| 8 | 166,337.2 | 15,040.0 | 15,040.0 | 56,400.0 | (162.5) | 28,200.0 | 11,478.8 | 149,778.5 | 31.9% | 395,686.5 | 161,997.2 | 72,413.4 |
| 9 | 172,272.1 | 15,600.0 | 15,600.0 | 58,500.0 | 2,100.0 | 29,250.0 | 12,834.9 | 153,757.1 | 31.5% | 427,036.5 | 174,832.1 | 67,881.4 |
| 10 | 178,147.4 | 16,160.0 | 16,160.0 | 60,600.0 | 2,100.0 | 30,300.0 | 13,264.8 | 159,012.2 | 31.5% | 459,436.5 | 188,096.9 | 64,105.1 |

P1 bridge:

\[
66{,}948.0+9{,}212.5-6{,}700.0-12{,}920.0-20{,}100.0+12{,}490.0
=48{,}930.5.
\]

**Value: `$397.62/share D`; net borrowing set to zero: `$371.37/share D`.**

## O2 — Contract harvest

Current programs are delivered, but AI customers diversify after the present generation. AI revenue peaks at `$220.0bn` in P3, contracts to `$168.0bn` in P8 and then stabilizes. Software and non-AI semiconductor grow slowly. Inventory and other invested capital unwind during P3–P7.

### Operating and income schedule

| P | End date | AI | Non-AI semi | Software | Revenue | Op. margin | EBIT | Interest | Tax rate / tax | Common NI | SBC memo |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 105,000.0 | 17,500.0 | 35,000.0 | 157,500.0 | 50.0% | 78,750.0 | 3,089.8 | 17% / 12,862.2 | 62,798.0 | 12,600.0 |
| 2 | 2028-11-12 | 205,000.0 | 18,000.0 | 36,000.0 | 259,000.0 | 48.0% | 124,320.0 | 3,670.4 | 18% / 21,716.9 | 98,932.7 | 18,130.0 |
| 3 | 2029-11-12 | 220,000.0 | 18,500.0 | 36,500.0 | 275,000.0 | 47.0% | 129,250.0 | 4,494.3 | 19% / 23,703.6 | 101,052.2 | 17,875.0 |
| 4 | 2030-11-12 | 210,000.0 | 19,000.0 | 37,000.0 | 266,000.0 | 46.0% | 122,360.0 | 4,800.5 | 20% / 23,511.9 | 94,047.6 | 15,960.0 |
| 5 | 2031-11-12 | 195,000.0 | 19,500.0 | 37,500.0 | 252,000.0 | 44.0% | 110,880.0 | 4,730.2 | 20% / 21,230.0 | 84,919.8 | 14,616.0 |
| 6 | 2032-11-12 | 180,000.0 | 20,000.0 | 38,000.0 | 238,000.0 | 42.0% | 99,960.0 | 4,601.6 | 20% / 19,071.7 | 76,286.7 | 13,566.0 |
| 7 | 2033-11-12 | 170,000.0 | 20,500.0 | 38,500.0 | 229,000.0 | 40.0% | 91,600.0 | 4,465.1 | 20% / 17,427.0 | 69,707.9 | 12,824.0 |
| 8 | 2034-11-12 | 168,000.0 | 21,000.0 | 39,000.0 | 228,000.0 | 40.0% | 91,200.0 | 4,387.1 | 20% / 17,362.6 | 69,450.3 | 12,540.0 |
| 9 | 2035-11-12 | 169,000.0 | 21,500.0 | 39,500.0 | 230,000.0 | 40.0% | 92,000.0 | 4,410.4 | 20% / 17,517.9 | 70,071.7 | 12,650.0 |
| 10 | 2036-11-12 | 173,000.0 | 22,000.0 | 40,000.0 | 235,000.0 | 40.0% | 94,000.0 | 4,544.8 | 20% / 17,891.0 | 71,564.1 | 12,925.0 |

### Owner cash and operating balance sheet

| P | Common NI | D&A | Capex | NWC end | WC investment | Other reinvestment | Net borrowing | Owner cash | Margin | IC end | Debt end | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 62,798.0 | 9,135.0 | 5,985.0 | 23,625.0 | 11,420.0 | 15,750.0 | 9,834.0 | 48,612.0 | 30.9% | 169,154.0 | 69,253.0 | 44,390.4 |
| 2 | 98,932.7 | 12,173.0 | 9,065.0 | 40,145.0 | 16,520.0 | 20,720.0 | 13,973.9 | 78,774.6 | 30.4% | 203,286.0 | 83,226.9 | 65,686.9 |
| 3 | 101,052.2 | 11,000.0 | 8,800.0 | 38,500.0 | (1,645.0) | 13,750.0 | 4,055.2 | 95,202.3 | 34.6% | 213,191.0 | 87,282.1 | 72,491.4 |
| 4 | 94,047.6 | 9,842.0 | 7,980.0 | 31,920.0 | (6,580.0) | 5,320.0 | (1,278.2) | 95,891.4 | 36.0% | 210,069.0 | 86,003.9 | 66,675.2 |
| 5 | 84,919.8 | 8,568.0 | 7,056.0 | 27,720.0 | (4,200.0) | — | (2,338.5) | 88,293.3 | 35.0% | 204,357.0 | 83,665.4 | 56,060.7 |
| 6 | 76,286.7 | 7,616.0 | 6,664.0 | 24,990.0 | (2,730.0) | (2,380.0) | (2,481.8) | 79,866.9 | 33.6% | 198,295.0 | 81,183.5 | 46,306.7 |
| 7 | 69,707.9 | 6,870.0 | 6,641.0 | 24,045.0 | (945.0) | (2,290.0) | (1,418.2) | 71,753.7 | 31.3% | 194,831.0 | 79,765.3 | 37,989.9 |
| 8 | 69,450.3 | 6,840.0 | 6,840.0 | 25,080.0 | 1,035.0 | — | 423.7 | 68,839.1 | 30.2% | 195,866.0 | 80,189.1 | 33,281.6 |
| 9 | 70,071.7 | 6,900.0 | 6,900.0 | 26,450.0 | 1,370.0 | 4,600.0 | 2,444.2 | 66,545.8 | 28.9% | 201,836.0 | 82,633.2 | 29,379.0 |
| 10 | 71,564.1 | 7,050.0 | 7,050.0 | 28,200.0 | 1,750.0 | 9,400.0 | 4,564.9 | 64,979.0 | 27.7% | 212,986.0 | 87,198.1 | 26,196.0 |

P1 bridge:

\[
62{,}798.0+9{,}135.0-5{,}985.0-11{,}420.0-15{,}750.0+9{,}834.0
=48{,}612.0.
\]

**Value: `$179.49/share D`; net borrowing set to zero: `$172.45/share D`.**

## O3 — Deployment deferral

Site, power, supply or installation constraints defer delivery without cancelling contracts. P1–P2 owner cash is held down by inventory, receivables and supplier support; deliveries catch up in P3–P4. AI revenue subsequently plateaus because part of the deferred capacity is no longer renewed at the original rate.

### Operating and income schedule

| P | End date | AI | Non-AI semi | Software | Revenue | Op. margin | EBIT | Interest | Tax rate / tax | Common NI | SBC memo |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 82,500.0 | 17,000.0 | 33,000.0 | 132,500.0 | 35.0% | 46,375.0 | 3,089.8 | 17% / 7,358.5 | 35,926.7 | 11,925.0 |
| 2 | 2028-11-12 | 140,000.0 | 17,500.0 | 34,000.0 | 191,500.0 | 40.0% | 76,600.0 | 3,856.1 | 18% / 13,093.9 | 59,650.0 | 15,320.0 |
| 3 | 2029-11-12 | 195,000.0 | 18,000.0 | 35,000.0 | 248,000.0 | 47.0% | 116,560.0 | 4,702.7 | 19% / 21,252.9 | 90,604.4 | 17,360.0 |
| 4 | 2030-11-12 | 225,000.0 | 18,500.0 | 36,000.0 | 279,500.0 | 48.0% | 134,160.0 | 5,333.7 | 20% / 25,765.3 | 103,061.0 | 18,167.5 |
| 5 | 2031-11-12 | 220,000.0 | 19,000.0 | 37,000.0 | 276,000.0 | 47.0% | 129,720.0 | 5,651.8 | 20% / 24,813.6 | 99,254.5 | 16,560.0 |
| 6 | 2032-11-12 | 210,000.0 | 19,500.0 | 38,000.0 | 267,500.0 | 45.0% | 120,375.0 | 5,750.3 | 20% / 22,924.9 | 91,699.8 | 15,515.0 |
| 7 | 2033-11-12 | 202,000.0 | 20,000.0 | 39,000.0 | 261,000.0 | 43.0% | 112,230.0 | 5,830.0 | 20% / 21,280.0 | 85,120.0 | 14,616.0 |
| 8 | 2034-11-12 | 200,000.0 | 20,500.0 | 40,000.0 | 260,500.0 | 42.0% | 109,410.0 | 5,862.4 | 20% / 20,709.5 | 82,838.1 | 14,327.5 |
| 9 | 2035-11-12 | 204,000.0 | 21,000.0 | 41,000.0 | 266,000.0 | 41.0% | 109,060.0 | 5,948.9 | 20% / 20,622.2 | 82,488.9 | 14,630.0 |
| 10 | 2036-11-12 | 210,000.0 | 21,500.0 | 42,000.0 | 273,500.0 | 41.0% | 112,135.0 | 6,114.1 | 20% / 21,204.2 | 84,816.7 | 15,042.5 |

### Owner cash and operating balance sheet

| P | Common NI | D&A | Capex | NWC end | WC investment | Other reinvestment | Net borrowing | Owner cash | Margin | IC end | Debt end | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 35,926.7 | 8,877.5 | 4,637.5 | 29,150.0 | 16,945.0 | 19,875.0 | 13,338.5 | 16,685.2 | 12.6% | 177,714.0 | 72,757.5 | 15,236.3 |
| 2 | 59,650.0 | 10,532.5 | 7,660.0 | 44,045.0 | 14,895.0 | 22,980.0 | 14,330.3 | 38,977.8 | 20.4% | 212,716.5 | 87,087.8 | 32,501.9 |
| 3 | 90,604.4 | 11,160.0 | 9,920.0 | 49,600.0 | 5,555.0 | 19,840.0 | 9,889.2 | 76,338.6 | 30.8% | 236,871.5 | 96,977.1 | 58,127.7 |
| 4 | 103,061.0 | 11,180.0 | 10,621.0 | 47,515.0 | (2,085.0) | 16,770.0 | 5,783.3 | 94,718.3 | 33.9% | 250,997.5 | 102,760.3 | 65,859.6 |
| 5 | 99,254.5 | 10,212.0 | 9,660.0 | 41,400.0 | (6,115.0) | 11,040.0 | 1,790.3 | 96,671.9 | 35.0% | 255,370.5 | 104,550.7 | 61,380.6 |
| 6 | 91,699.8 | 9,362.5 | 8,827.5 | 37,450.0 | (3,950.0) | 8,025.0 | 1,449.3 | 89,609.1 | 33.5% | 258,910.5 | 106,000.0 | 51,955.2 |
| 7 | 85,120.0 | 8,613.0 | 8,352.0 | 33,930.0 | (3,520.0) | 5,220.0 | 589.1 | 84,270.1 | 32.3% | 260,349.5 | 106,589.1 | 44,616.7 |
| 8 | 82,838.1 | 8,336.0 | 8,336.0 | 32,562.5 | (1,367.5) | 5,210.0 | 1,573.1 | 80,568.7 | 30.9% | 264,192.0 | 108,162.3 | 38,952.6 |
| 9 | 82,488.9 | 8,512.0 | 8,512.0 | 31,920.0 | (642.5) | 7,980.0 | 3,004.0 | 78,155.4 | 29.4% | 271,529.5 | 111,166.3 | 34,504.4 |
| 10 | 84,816.7 | 8,752.0 | 8,752.0 | 32,820.0 | 900.0 | 10,940.0 | 4,847.4 | 77,824.1 | 28.5% | 283,369.5 | 116,013.7 | 31,374.5 |

P1 bridge:

\[
35{,}926.7+8{,}877.5-4{,}637.5-16{,}945.0-19{,}875.0+13{,}338.5
=16{,}685.2.
\]

**Value: `$185.32/share D`; net borrowing set to zero: `$175.68/share D`.**

O3 exceeds O2 despite its weaker near-term cash because its delayed contracts ultimately produce a larger sustained revenue base. That is an output of the distinct mechanisms, not a probability change.

## O4 — Contract impairment

A customer default or contract amendment produces operating losses, rack-support cash use and expensive refinancing, but Broadcom remains solvent. The model uses the common `L`; there is no primary evidence supporting a precise lower lender-funded share. Interest rates temporarily rise to 8%–9% J before returning toward 5.5%.

### Operating and income schedule

| P | End date | AI | Non-AI semi | Software | Revenue | Op. margin | EBIT | Interest | Tax rate / tax | Common NI | SBC memo |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 60,000.0 | 16,500.0 | 30,000.0 | 106,500.0 | (5.0)% | (5,325.0) | 4,753.5 | 0% / — | (10,078.5) | 10,650.0 |
| 2 | 2028-11-12 | 70,000.0 | 16,000.0 | 28,000.0 | 114,000.0 | 10.0% | 11,400.0 | 6,083.1 | 10% / 531.7 | 4,785.2 | 10,830.0 |
| 3 | 2029-11-12 | 80,000.0 | 16,000.0 | 27,000.0 | 123,000.0 | 25.0% | 30,750.0 | 5,858.4 | 18% / 4,480.5 | 20,411.1 | 10,455.0 |
| 4 | 2030-11-12 | 85,000.0 | 16,500.0 | 27,000.0 | 128,500.0 | 30.0% | 38,550.0 | 5,313.6 | 20% / 6,647.3 | 26,589.1 | 10,280.0 |
| 5 | 2031-11-12 | 90,000.0 | 17,000.0 | 27,500.0 | 134,500.0 | 32.0% | 43,040.0 | 5,001.4 | 20% / 7,607.7 | 30,430.9 | 10,087.5 |
| 6 | 2032-11-12 | 95,000.0 | 17,500.0 | 28,000.0 | 140,500.0 | 33.0% | 46,365.0 | 4,706.3 | 20% / 8,331.7 | 33,326.9 | 9,835.0 |
| 7 | 2033-11-12 | 100,000.0 | 18,000.0 | 28,500.0 | 146,500.0 | 34.0% | 49,810.0 | 4,547.8 | 20% / 9,052.4 | 36,209.8 | 9,522.5 |
| 8 | 2034-11-12 | 105,000.0 | 18,500.0 | 29,000.0 | 152,500.0 | 35.0% | 53,375.0 | 4,479.7 | 20% / 9,779.1 | 39,116.3 | 9,150.0 |
| 9 | 2035-11-12 | 110,000.0 | 19,000.0 | 29,500.0 | 158,500.0 | 35.0% | 55,475.0 | 4,600.3 | 20% / 10,174.9 | 40,699.8 | 9,510.0 |
| 10 | 2036-11-12 | 114,000.0 | 19,500.0 | 30,000.0 | 163,500.0 | 35.0% | 57,225.0 | 4,770.6 | 20% / 10,490.9 | 41,963.5 | 9,810.0 |

### Owner cash and operating balance sheet

| P | Common NI | D&A | Capex | NWC end | WC investment | Other reinvestment | Net borrowing | Owner cash | Margin | IC end | Debt end | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (10,078.5) | 8,839.5 | 2,130.0 | 17,572.5 | 5,367.5 | 21,300.0 | 8,171.0 | (21,865.6) | (20.5)% | 165,092.0 | 67,590.0 | (19,966.7) |
| 2 | 4,785.2 | 8,550.0 | 2,280.0 | 20,520.0 | 2,947.5 | 17,100.0 | 5,640.6 | (3,351.7) | (2.9)% | 178,869.5 | 73,230.6 | (2,794.8) |
| 3 | 20,411.1 | 7,995.0 | 3,075.0 | 22,140.0 | 1,620.0 | 9,840.0 | 2,677.5 | 16,548.6 | 13.5% | 185,409.5 | 75,908.1 | 12,600.9 |
| 4 | 26,589.1 | 7,067.5 | 3,469.5 | 20,560.0 | (1,580.0) | 7,710.0 | 1,036.6 | 25,093.8 | 19.5% | 187,941.5 | 76,944.7 | 17,448.2 |
| 5 | 30,430.9 | 6,456.0 | 3,766.0 | 20,175.0 | (385.0) | 6,725.0 | 1,494.3 | 28,275.2 | 21.0% | 191,591.5 | 78,439.1 | 17,953.0 |
| 6 | 33,326.9 | 5,901.0 | 4,074.5 | 19,670.0 | (505.0) | 5,620.0 | 1,346.3 | 31,384.8 | 22.3% | 194,880.0 | 79,785.4 | 18,196.8 |
| 7 | 36,209.8 | 5,567.0 | 4,395.0 | 19,045.0 | (625.0) | 5,860.0 | 1,663.4 | 33,810.2 | 23.1% | 198,943.0 | 81,448.8 | 17,900.8 |
| 8 | 39,116.3 | 5,337.5 | 4,575.0 | 19,062.5 | 17.5 | 6,100.0 | 2,192.4 | 35,953.6 | 23.6% | 204,298.0 | 83,641.2 | 17,382.5 |
| 9 | 40,699.8 | 5,072.0 | 4,755.0 | 19,020.0 | (42.5) | 7,925.0 | 3,097.4 | 36,231.7 | 22.9% | 211,863.5 | 86,738.6 | 15,995.7 |
| 10 | 41,963.5 | 4,905.0 | 4,905.0 | 19,620.0 | 600.0 | 9,810.0 | 4,261.9 | 35,815.4 | 21.9% | 222,273.5 | 91,000.5 | 14,438.8 |

P1 bridge:

\[
-10{,}078.5+8{,}839.5-2{,}130.0-5{,}367.5-21{,}300.0+8{,}171.0
=-21{,}865.6.
\]

The negative P1 and P2 flows are treated as owner-funded at `r`, with no share-count change.

**Value: `$65.24/share D`; net borrowing set to zero: `$58.67/share D`.**

## O5 — Capital workout

O5 is valued through the workout mechanism rather than a going-concern DCF.

| Pre-workout item | Amount |
|---|---:|
| Revenue | 90,000.0 J |
| EBIT at (20)% margin | (18,000.0) D |
| Interest at 9% | (5,347.7) D |
| Common net income; no tax benefit | (23,347.7) D |
| D&A | 7,200.0 D |
| Capex | (900.0) D |
| WC investment | (4,500.0) D |
| Rack support/backstop and other reinvestment | (45,000.0) J |
| Net borrowing | — |
| **Owner cash** | **(66,547.7) D** |
| Common recovery | **— J** |

Bridge:

\[
-23{,}347.7+7{,}200.0-900.0-4{,}500.0-45{,}000.0
=-66{,}547.7.
\]

The `$43bn` maximum backstop is sourced from Broadcom’s [October 27 Form 8-K, Item 2.03](https://www.sec.gov/Archives/edgar/data/1730168/000119312526434271/d148323d8k.htm). That filing says the liability is the difference between 72.5% of outstanding lease amounts and recovered rack value; 72.5% is a support formula, not a disclosed lender-funded percentage.

The model assumes zero common recovery J because O5 is defined by an uncured default, poor bespoke-rack recoveries and loss of ordinary refinancing. Exact asset recovery values and senior-claim waterfalls are not disclosed, so a positive common recovery cannot be supported.

Discounting the shortfall and adding excess assets gives unfloored common equity of `$(46,793.6)m`, or `$(9.56)/share D`. The common-equity floor therefore binds.

**Reported value: `$0.00/share`; net borrowing set to zero: `$0.00/share`.**

## Terminal value and sensitivities

Terminal cash is P11 owner cash derived from P10 operating conditions. Last explicit-period revenue growth is 3.59% in O1, 2.17% in O2, 2.82% in O3 and 3.15% in O4, all within two percentage points of their terminal growth assumptions.

| ID | Terminal revenue | `g` | Op. margin | D&A | Capex | Terminal NWC / investment | Other reinvestment | Net investment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 525,200.0 | 4.0% | 46.0% | 16,806.4 | 16,806.4 | 63,024.0 / 2,424.0 | 31,512.0 | 33,936.0 | 13,893.7 | 164,955.0 |
| O2 | 240,875.0 | 2.5% | 40.0% | 7,226.3 | 7,226.3 | 28,905.0 / 705.0 | 9,635.0 | 10,340.0 | 4,233.3 | 67,136.6 |
| O3 | 280,337.5 | 2.5% | 41.0% | 8,970.8 | 8,970.8 | 33,640.5 / 820.5 | 11,213.5 | 12,034.0 | 4,926.8 | 79,738.9 |
| O4 | 166,770.0 | 2.0% | 35.0% | 5,003.1 | 5,003.1 | 20,012.4 / 392.4 | 10,006.2 | 10,398.6 | 4,257.3 | 36,550.2 |

| ID | Terminal reinvestment rate | `g / reinvestment rate` | Balance-sheet incremental RONIC | Terminal NOPAT / IC | Historical reference ROIC | Compared with `r` |
|---|---:|---:|---:|---:|---:|---|
| O1 | 17.6% | 22.8% | 21.9% | 39.2% | 24.5% | Above |
| O2 | 13.4% | 18.6% | 18.2% | 34.5% | 24.5% | Above |
| O3 | 13.1% | 19.1% | 18.6% | 31.1% | 24.5% | Above |
| O4 | 22.3% | 9.0% | 8.8% | 20.1% | 24.5% | Below on new capital |

O1’s excess terminal return is assigned to the research-stage **rolling semiconductor protected-IP portfolio**, **custom-design switching costs** and **proprietary software IP/workload switching costs**. O2 and O3 retain lower excess returns because protected IP and software switching costs survive even after the current AI ramp slows or is deferred. The model does not extend individual design-generation lock-in perpetually: that time-boxed moat ends at each architecture decision, explaining the lower O2/O3 margins and growth. O4 earns less than `r` on new capital and needs no excess-return moat assumption.

The “pre-fade ratios held” sensitivity uses each outcome’s P3 operating margin, D&A, capex, NWC and other-reinvestment ratios at the terminal date.

| ID | Base | Net borrowing = 0 | P3 ratios held | `r − 100bp` | `r + 100bp` |
|---|---:|---:|---:|---:|---:|
| O1 | $397.62 | $371.37 | $398.78 | $489.06 | $334.32 |
| O2 | $179.49 | $172.45 | $196.28 | $205.85 | $159.53 |
| O3 | $185.32 | $175.68 | $195.52 | $216.01 | $162.20 |
| O4 | $65.24 | $58.67 | $51.40 | $77.46 | $55.96 |
| O5 | $0.00 | $0.00 | Not applicable | $0.00 floor | $0.00 floor |

## Assumption register

| ID | Definition and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| A1 | Equity hurdle `r = 9.51%` | All | Treasury 5.10% plus Damodaran ERP 4.41%; no other rate component |
| A2 | Shares `4,894.629865m`, held constant | All | Latest cover-page shares plus Q3 dilutive awards; price-sensitive treasury-stock effect remains uncertain |
| A3 | Excess assets `$13,975m`; minimum operating cash `$10,000m J` | All | August 2 cash `$23,975m`; no separately identified trapped amount. Excess-asset income is removed |
| A4 | `L = 40.9408%`; net borrowing equals `L × net investment` | O1–O4 | Latest carrying debt and invested capital. No outcome-specific lender share was supportable |
| A5 | No ordinary net borrowing and 9% pre-workout interest | O5 | O5’s defining condition is loss of ordinary refinancing; zero lender-funded reinvestment is part of that mechanism |
| A6 | Interest path 5.2%–5.5% O1–O3; 8%–9% stress then 5.5% O4 | O1–O4 | Q3 interest expense was `$778m`; debt includes fixed notes with effective rates broadly 3.3%–5.8%. O4 spread is J |
| A7 | AI revenue paths shown in schedules | O1–O4 | FY2027 `$115bn` and FY2028 `$230bn` management targets; customer agreements and current shipments support the ramp, while multi-sourcing and site constraints support alternative paths |
| A8 | Software grows or contracts from a `$34.8bn` Q4 annualized benchmark | O1–O4 | Q3 software revenue `$8.752bn`; VMware contracts increasingly lack termination-for-convenience rights, but migration remains an uncertainty |
| A9 | GAAP operating margins include SBC and D&A | O1–O4 | Q3 normalized GAAP margin 54.31%; Q4 66% guidance is non-GAAP and therefore not substituted directly |
| A10 | SBC 5%–10% of revenue, memo only | O1–O4 | Q3 SBC `$2.019bn`; unrecognized compensation cost disclosed through 2030. SBC is never added back |
| A11 | D&A declines as acquisition intangibles amortize; capex rises during the capacity build | O1–O4 | Q3 D&A annualized `$8.852bn`; Q4 capex guidance annualized `$5.6bn`; historical capex understates AI supplier and rack commitments |
| A12 | NWC is a target percentage of revenue and rolls from `$12.205bn` | O1–O4 | Q3 AR, inventory and contract assets increased sharply; `$126.821bn` purchase commitments make historical WC unusually uncertain |
| A13 | Other reinvestment captures supplier advances, customer-specific equipment support and net AVGO rack exposure | O1–O5 | Broadcom disclosed `$126.821bn` commitments and the backstop. O1/O2 SPV funding reduces Broadcom’s cash burden; exact funded percentage is not disclosed |
| A14 | SPV financing is operating funding, not AVGO debt | O1–O4 | The [October 26 financing announcement, lines describing committed first- and second-lien SPV financing](https://investors.broadcom.com/news-releases/news-release-details/bank-america-blackstone-citi-and-morgan-stanley-announce) says the SPV purchases systems and leases them to Anthropic. The model does not gross up AVGO debt for SPV borrowing |
| A15 | Tax 17% rising to 20%; no immediate benefit on O4/O5 losses | O1–O5 | Q3 effective rate 14.32%, Q4 non-GAAP guidance 16%; Malaysian and Singapore incentives expire in 2028/2030. Exact jurisdictional cash taxes remain uncertain |
| A16 | Terminal `g`: 4.0%, 2.5%, 2.5%, 2.0% | O1–O4 | J based on each mechanism’s mature operating state; all are below `r` and explicit growth is faded close to `g` |
| A17 | Common recovery zero | O5 | J because disclosed obligations, debt and negative cash needs rank ahead of common and no supportable recovery appraisal exists |

The AI contract evidence includes Broadcom’s [Google agreement through as late as 2031](https://investors.broadcom.com/static-files/c906d370-921b-4bc2-bb7b-57877dfcf1ae), [Meta multi-generation agreement through 2029](https://investors.broadcom.com/news-releases/news-release-details/broadcom-announces-extended-partnership-meta-deploy-technology), and [OpenAI Jalapeño announcement](https://investors.broadcom.com/news-releases/news-release-details/openai-and-broadcom-unveil-llm-optimized-intelligence-processor). The agreements support current deliveries but do not disclose complete price, margin, minimum-volume or renewal economics.

## Required justifications and limitations

- O1 revenue is 20.3% above the annualized Q4 guidance benchmark and 41.5% above the Q3 run rate because it uses management’s `$115bn` FY2027 AI target plus stable software and non-AI revenue. O2 is 13.1% above guidance and 33.1% above the run rate but keeps AI below management’s target.
- O3 revenue is 11.9% above the Q3 run rate but 20.7% below the derived management target. Its 35% margin is 35.6% below the normalized Q3 margin because it carries inventory, supplier support and under-absorbed deployment costs before revenue catches up.
- O4 revenue is approximately 10.0% below the Q3 run rate and 36.2% below the management target. Its negative margin and zero tax benefit reflect the outcome’s customer impairment rather than an ordinary cyclical decline.
- O5 is 24.0% below the Q3 run rate and 46.1% below the management benchmark. Capex and D&A depart materially because growth investment stops and the business enters a workout.
- O1–O3 P1 tax is more than 10% above Q3’s effective rate because the model removes unusual benefits and begins the fade toward the post-incentive rate.
- P1 capex differs by more than 10% from the Q3 run rate in O1–O3 and O5. O1/O2 fund the Singapore substrate, optical-component and AI supply ramp; O3 stages part of that spending; O5 stops expansion. O4 approximates the latest capex run rate.
- The Q4 fiscal period after the August 2 balance-sheet date but before valuation is historical, not a future receipt. Because its actual cash flow, repurchases and ending balances were not filed by November 12, no unsupported stub adjustment is made: the research-stage `$13.975bn` excess assets and `$59.419bn` carrying debt are retained. The September dividend and scheduled debt payments are treated as part of that unreported historical stub, not as forecast flows. This missing Q4 filing is a direct limitation.
- Acquisitions, dividends and repurchases are not forecast. Shortfalls reduce present value directly; they do not change shares. Excess cash is added once and cannot also fund those shortfalls.
- The exact proportion of AI-rack purchase price funded by the SPVs is not disclosed. The model therefore reports only AVGO’s assumed net cash reinvestment and does not invent a funded percentage. Broadcom’s 72.5% figure is a residual-support calculation, not a funding ratio.
- P10 debt rises to `$188.1bn` in O1 because the policy mechanically applies `L` to substantial reinvestment. That debt is less than one year of O1 P10 EBIT, but its long-term availability remains a judgment. Setting net borrowing to zero lowers O1 by `$26.25/share`.
- No outcome or probability changes. New model work sized the representative paths without using the resulting valuations to select or alter them.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 — Ten-period platform-renewal schedule and terminal value | O1 | 0.30 → 0.30 | Not set → $397.62 |
| M2 — Current-contract harvest and subsequent capital unwind | O2 | 0.36 → 0.36 | Not set → $179.49 |
| M3 — Delayed deployment, catch-up and plateau | O3 | 0.21 → 0.21 | Not set → $185.32 |
| M4 — Solvent impairment and recovery schedule | O4 | 0.10 → 0.10 | Not set → $65.24 |
| M5 — Workout shortfall, zero recovery and common-equity floor | O5 | 0.03 → 0.03 | Not set → $0.00 |
| M6 — Probability-weighted scenario value | All | 1.00 → 1.00 | Not set → **$229.34** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform renewal | 0.30 | $397.62 |
| O2 | Contract harvest | 0.36 | $179.49 |
| O3 | Deployment deferral | 0.21 | $185.32 |
| O4 | Contract impairment | 0.10 | $65.24 |
| O5 | Capital workout | 0.03 | $0.00 |
| **Total / probability-weighted scenario value** |  | **1.00** | **$229.34** |