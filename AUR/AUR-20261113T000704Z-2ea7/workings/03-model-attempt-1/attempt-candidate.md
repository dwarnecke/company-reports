**Constants —** `r = 0.0510 + 0.0441 = 0.0951` (9.51%): Treasury nominal 10-year par yield **5.10% on November 12, 2026** ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/12/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) plus Damodaran implied U.S. ERP, trailing 12 months with adjusted payout, **4.41% on November 1, 2026** ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)); valuation date **November 12, 2026**; security **Aurora Innovation, Inc. Nasdaq Class A common stock (AUR)**; diluted-equivalent shares **2,211.447857 million**; excess assets **$234 million**; `L = $0 debt / $1,562 million invested capital = 0`; schedules are **USD millions except shares, truck counts, percentages and per-share values**.

All calculations use unrounded decimal inputs in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261113T000704Z-2ea7/workings/03-model-dcf.ps1). Displayed figures are rounded. Web sources were retrieved November 12, 2026, 18:35–18:46 CST. `[F]` means sourced fact, `[D]` derived, and `[J]` judgment.

No model-stage evidence contradicted the four weigh-stage mechanisms or their probabilities. They remain unchanged. No market quote, analyst estimate, consensus forecast or reverse DCF enters the model.

## Model conventions

Aurora reports one segment. TaaS and DaaS are revenue drivers within that segment, not reportable segments. Revenue equals average active TaaS trucks × **$0.400 million** plus average active DaaS trucks × **$0.2125 million**. Those rates derive from management’s illustrations of approximately 200,000 TaaS miles at $2/mile and 250,000 DaaS miles at at least $0.85/mile. Management also targeted at most roughly 500 TaaS trucks, more than 30,000 total trucks, $5 billion-plus revenue, roughly 60% gross margin, SG&A at 7% of revenue, revenue at seven times R&D, and capex below 1% of revenue in 2030. [SEC, September 2026 Analyst and Investor Day, slides 40–45](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm). `[F/D]`

Interest expense and forecast other income are zero in every period. Aurora has no interest-bearing debt, and excluding other income removes earnings on separately valued financial assets and non-recurring remeasurements. Thus pretax income equals operating income. SBC is included in R&D and SG&A and is never added back.

The opening operating balance sheet is:

\[
\$1{,}562 = \$1{,}796\ book\ equity-\$234\ excess\ assets
          = \$800\ operating\ liquidity-\$73\ NWC+\$835\ productive\ assets.
\]

The $73 million negative NWC is other current assets excluding $4 million restricted cash, less $100 million other current liabilities. The $835 million residual includes PPE, acquired technology, restricted cash, lease assets net of lease liabilities and other operating balances. Aurora reported $2.007 billion total assets, $211 million liabilities, $1.796 billion equity and $189 million net PPE at September 30. [SEC, Q3 2026 Form 10-Q, balance sheet pp. 4 and Note 9 p. 15](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm). `[F/D/J]`

## O1 — DaaS Standard

The representative path reaches approximately $5.0 billion revenue in period 4, using 22,588 average DaaS trucks and 500 TaaS trucks. Average trucks are below year-end deployed trucks; this reconciles the path to management’s 30,000-plus exit objective. Gross margin reaches 60% in period 4, then fades to 54% as early scale benefits mature and the time-boxed AUMOVIO exclusivity ends. Period-10 owner-cash margin is 25.7%, within the weigh-stage 24–30% range.

### Operating schedule

SBC is a memorandum subset of R&D/SG&A, not an additional expense.

| P | End date | Avg TaaS | Avg DaaS | TaaS rev. | DaaS rev. | Revenue | GM | Gross profit | R&D | SG&A | SBC incl. | Operating income | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 300 | 282 | 120.0 | 59.9 | 179.9 | 5% | 9.0 | 650.0 | 190.0 | 210.0 | (831.0) | — | (831.0) |
| 2 | 2028-11-12 | 450 | 1,506 | 180.0 | 320.0 | 500.0 | 20% | 100.0 | 620.0 | 210.0 | 210.0 | (730.0) | — | (730.0) |
| 3 | 2029-11-12 | 500 | 4,706 | 200.0 | 1,000.0 | 1,200.0 | 40% | 480.0 | 650.0 | 260.0 | 205.0 | (430.0) | — | (430.0) |
| 4 | 2030-11-12 | 500 | 22,588 | 200.0 | 4,800.0 | 5,000.0 | 60% | 3,000.0 | 714.3 | 350.0 | 200.0 | 1,935.7 | 96.8 | 1,838.9 |
| 5 | 2031-11-12 | 500 | 27,294 | 200.0 | 5,800.0 | 6,000.0 | 59% | 3,540.0 | 800.0 | 420.0 | 190.0 | 2,320.0 | 116.0 | 2,204.0 |
| 6 | 2032-11-12 | 500 | 31,506 | 200.0 | 6,695.0 | 6,895.0 | 58% | 3,999.1 | 880.0 | 470.0 | 180.0 | 2,649.1 | 343.7 | 2,305.4 |
| 7 | 2033-11-12 | 500 | 35,106 | 200.0 | 7,460.0 | 7,660.0 | 57% | 4,366.2 | 950.0 | 520.0 | 170.0 | 2,896.2 | 724.1 | 2,172.2 |
| 8 | 2034-11-12 | 500 | 37,915 | 200.0 | 8,056.9 | 8,256.9 | 56% | 4,623.9 | 1,000.0 | 580.0 | 160.0 | 3,043.9 | 761.0 | 2,282.9 |
| 9 | 2035-11-12 | 500 | 40,325 | 200.0 | 8,569.1 | 8,769.1 | 55% | 4,823.0 | 1,050.0 | 630.0 | 150.0 | 3,143.0 | 785.7 | 2,357.2 |
| 10 | 2036-11-12 | 500 | 42,391 | 200.0 | 9,008.1 | 9,208.1 | 54% | 4,972.4 | 1,100.0 | 680.0 | 140.0 | 3,192.4 | 798.1 | 2,394.3 |

Revenue growth after period 1 is 177.9%, 140.0%, 316.7%, 20.0%, 14.9%, 11.1%, 7.8%, 6.2% and 5.0%, bringing period-10 growth within 1.5 percentage points of terminal growth.

### Owner cash and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinv. | Net borrowing | Owner cash flow | Owner funding | Operating liquidity | NWC | Productive assets | Invested capital | Debt | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 40.0 | 120.0 | 23.0 | — | — | (934.0) | 934.0 | 800.0 | (50.0) | 915.0 | 1,665.0 | — | (852.9) |
| 2 | 55.0 | 140.0 | 30.0 | — | — | (845.0) | 845.0 | 800.0 | (20.0) | 1,000.0 | 1,780.0 | — | (704.6) |
| 3 | 70.0 | 120.0 | 44.0 | — | — | (524.0) | 524.0 | 800.0 | 24.0 | 1,050.0 | 1,874.0 | — | (399.0) |
| 4 | 85.0 | 50.0 | 76.0 | — | — | 1,797.9 | — | 800.0 | 100.0 | 1,015.0 | 1,915.0 | — | 1,250.1 |
| 5 | 75.0 | 55.0 | 20.0 | — | — | 2,204.0 | — | 800.0 | 120.0 | 995.0 | 1,915.0 | — | 1,399.4 |
| 6 | 65.0 | 60.0 | 18.0 | — | — | 2,292.4 | — | 800.0 | 138.0 | 990.0 | 1,928.0 | — | 1,329.2 |
| 7 | 60.0 | 65.0 | 15.2 | — | — | 2,152.0 | — | 800.0 | 153.2 | 995.0 | 1,948.2 | — | 1,139.4 |
| 8 | 60.0 | 70.0 | 12.3 | — | — | 2,260.7 | — | 800.0 | 165.5 | 1,005.0 | 1,970.5 | — | 1,093.0 |
| 9 | 65.0 | 75.0 | 9.9 | — | — | 2,337.3 | — | 800.0 | 175.4 | 1,015.0 | 1,990.4 | — | 1,031.9 |
| 10 | 70.0 | 85.0 | 8.8 | — | — | 2,370.5 | — | 800.0 | 184.2 | 1,030.0 | 2,014.2 | — | 955.7 |

Period-1 owner-cash bridge:

\[
-831.004+40-120-23-0+0=\mathbf{-934.004}.
\]

### Terminal and value

The steady-state year immediately after period 10 has $9,530.4 million revenue, 54.0% gross margin, 34.67% operating margin, $2,478.1 million normalized net income, $72.5 million D&A, $88.0 million capex, $190.6 million NWC and $6.4 million working-capital investment. Net reinvestment is $22.0 million and owner cash flow is $2,456.1 million.

- Terminal reinvestment rate: **0.89%**.
- `g / reinvestment rate`: **394.8%**.
- Balance-sheet incremental return: **381.4%**.
- Terminal invested capital: **$2,036.1 million**.
- Terminal value: **$40,867.0 million**; present value **$16,475.3 million**.
- PV of periods 1–10 owner cash flow: **$6,242.0 million**.
- Equity value: `$6,242.0 + $16,475.3 + $234.0 = $22,951.4 million`.
- Value: **$10.38 per share**.
- Value with net borrowing set to zero: **$10.38**, unchanged because `L=0`.

The unusually high implied return comes mechanically from the low-capex DaaS architecture. The only research-classified barrier capable of supporting a return above `r` is Aurora’s outcome-dependent protected-IP moat: issued patents and protected trade secrets. Aurora reports more than 2,000 awarded and pending patents, but does not separate economically essential issued claims from applications, and warns that rivals may challenge, circumvent or design around them. [SEC, 2025 Form 10-K, Intellectual Property and related risk factors, pp. 10 and 35–36](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm). `[F/J]` The 394.8% magnitude is not historically demonstrated; it is therefore the model’s most fragile terminal assumption.

The AUMOVIO exclusivity is not used as a period-10 moat. Its agreement ends March 31, 2031; the model fades gross margin from 60% in period 4 to 54% by period 10. [SEC, 2025 Form 10-K, AUMOVIO agreement risk factor, p. 28](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm).

## O2 — Hybrid Network

This path reaches the weigh-stage 2030 anchor of 6,000 average DaaS trucks plus 500 TaaS trucks. Persistent TaaS, support, insurance and endpoint obligations limit the steady-state owner-cash margin to 12.2%.

### Operating schedule

| P | End date | Avg TaaS | Avg DaaS | TaaS rev. | DaaS rev. | Revenue | GM | Gross profit | R&D | SG&A | SBC incl. | Operating income | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 250 | 141 | 100.0 | 30.0 | 130.0 | (10%) | (13.0) | 670.0 | 200.0 | 210.0 | (883.0) | — | (883.0) |
| 2 | 2028-11-12 | 450 | 565 | 180.0 | 120.1 | 300.1 | — | — | 640.0 | 215.0 | 210.0 | (855.0) | — | (855.0) |
| 3 | 2029-11-12 | 500 | 2,118 | 200.0 | 450.1 | 650.1 | 10% | 65.0 | 610.0 | 240.0 | 200.0 | (785.0) | — | (785.0) |
| 4 | 2030-11-12 | 500 | 6,000 | 200.0 | 1,275.0 | 1,475.0 | 25% | 368.8 | 560.0 | 270.0 | 190.0 | (461.3) | — | (461.3) |
| 5 | 2031-11-12 | 500 | 8,471 | 200.0 | 1,800.1 | 2,000.1 | 30% | 600.0 | 530.0 | 300.0 | 180.0 | (230.0) | — | (230.0) |
| 6 | 2032-11-12 | 500 | 10,824 | 200.0 | 2,300.1 | 2,500.1 | 33% | 825.0 | 510.0 | 320.0 | 170.0 | (5.0) | — | (5.0) |
| 7 | 2033-11-12 | 500 | 12,941 | 200.0 | 2,750.0 | 2,950.0 | 35% | 1,032.5 | 490.0 | 330.0 | 160.0 | 212.5 | 10.6 | 201.9 |
| 8 | 2034-11-12 | 500 | 14,588 | 200.0 | 3,100.0 | 3,300.0 | 36% | 1,188.0 | 470.0 | 330.0 | 150.0 | 388.0 | 19.4 | 368.6 |
| 9 | 2035-11-12 | 500 | 15,671 | 200.0 | 3,330.1 | 3,530.1 | 37% | 1,306.1 | 450.0 | 325.0 | 140.0 | 531.1 | 26.6 | 504.6 |
| 10 | 2036-11-12 | 500 | 16,501 | 200.0 | 3,506.5 | 3,706.5 | 38% | 1,408.5 | 430.0 | 320.0 | 130.0 | 658.5 | 32.9 | 625.5 |

Revenue growth after period 1 fades from 130.9%, 116.6% and 126.9% to 35.6%, 25.0%, 18.0%, 11.9%, 7.0% and 5.0%.

### Owner cash and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinv. | Net borrowing | Owner cash flow | Owner funding | Operating liquidity | NWC | Productive assets | Invested capital | Debt | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 38.0 | 130.0 | 23.0 | — | — | (998.0) | 998.0 | 800.0 | (50.0) | 927.0 | 1,677.0 | — | (911.3) |
| 2 | 55.0 | 150.0 | 35.0 | — | — | (985.0) | 985.0 | 800.0 | (15.0) | 1,022.0 | 1,807.0 | — | (821.4) |
| 3 | 75.0 | 160.0 | 28.0 | — | — | (898.0) | 898.0 | 800.0 | 13.0 | 1,107.0 | 1,920.0 | — | (683.8) |
| 4 | 95.0 | 150.0 | 46.0 | — | — | (562.3) | 562.3 | 800.0 | 59.0 | 1,162.0 | 2,021.0 | — | (390.9) |
| 5 | 105.0 | 140.0 | 41.0 | — | — | (306.0) | 306.0 | 800.0 | 100.0 | 1,197.0 | 2,097.0 | — | (194.3) |
| 6 | 110.0 | 130.0 | 25.0 | — | — | (50.0) | 50.0 | 800.0 | 125.0 | 1,217.0 | 2,142.0 | — | (29.0) |
| 7 | 110.0 | 120.0 | 22.5 | — | — | 169.4 | — | 800.0 | 147.5 | 1,227.0 | 2,174.5 | — | 89.7 |
| 8 | 105.0 | 120.0 | 17.5 | — | — | 336.1 | — | 800.0 | 165.0 | 1,242.0 | 2,207.0 | — | 162.5 |
| 9 | 95.0 | 125.0 | 11.5 | — | — | 463.1 | — | 800.0 | 176.5 | 1,272.0 | 2,248.5 | — | 204.4 |
| 10 | 95.0 | 130.0 | 8.8 | — | — | 581.7 | — | 800.0 | 185.3 | 1,307.0 | 2,292.3 | — | 234.5 |

Period-1 bridge:

\[
-882.996+38-130-23-0+0=\mathbf{-997.996}.
\]

### Terminal and value

Terminal revenue is $3,836.2 million, gross margin 38.0%, operating margin 17.77%, normalized net income $511.1 million, D&A $98.3 million, capex $134.6 million, NWC $191.8 million and working-capital investment $6.5 million. Net reinvestment is $42.7 million and owner cash flow $468.4 million.

- Terminal owner-cash margin: **12.21%**.
- Reinvestment rate: **8.36%**.
- `g / reinvestment rate`: **41.9%**.
- Balance-sheet incremental return: **40.5%**.
- Terminal invested capital: **$2,335.0 million**.
- Terminal value: **$7,793.9 million**; present value **$3,142.1 million**.
- PV of periods 1–10: **negative $2,339.5 million**.
- Equity value: `-$2,339.5 + $3,142.1 + $234.0 = $1,036.6 million`.
- Value: **$0.47 per share**.
- Value with net borrowing set to zero: **$0.47**.

The return above `r` again requires the outcome-dependent protected-IP moat to preserve per-mile economics. Unlike O1, persistent operating obligations and higher capital intensity keep terminal returns far below the DaaS Standard path. The AUMOVIO exclusivity is not treated as enduring beyond its 2031 end date.

## O3 — Route-Limited Niche

The model reaches 500 average TaaS and 500 DaaS trucks in period 4, or $306.3 million revenue, matching the weigh-stage anchor. Gross margin eventually becomes positive, but cumulative development losses overwhelm the small terminal business.

### Operating schedule

| P | End date | Avg TaaS | Avg DaaS | TaaS rev. | DaaS rev. | Revenue | GM | Gross profit | R&D | SG&A | SBC incl. | Operating income | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 100 | 24 | 40.0 | 5.1 | 45.1 | (50%) | (22.6) | 650.0 | 180.0 | 210.0 | (852.6) | — | (852.6) |
| 2 | 2028-11-12 | 200 | 47 | 80.0 | 10.0 | 90.0 | (20%) | (18.0) | 500.0 | 160.0 | 190.0 | (678.0) | — | (678.0) |
| 3 | 2029-11-12 | 350 | 94 | 140.0 | 20.0 | 160.0 | — | — | 400.0 | 145.0 | 170.0 | (545.0) | — | (545.0) |
| 4 | 2030-11-12 | 500 | 500 | 200.0 | 106.3 | 306.3 | 15% | 45.9 | 300.0 | 125.0 | 150.0 | (379.1) | — | (379.1) |
| 5 | 2031-11-12 | 500 | 847 | 200.0 | 180.0 | 380.0 | 22% | 83.6 | 230.0 | 105.0 | 130.0 | (251.4) | — | (251.4) |
| 6 | 2032-11-12 | 500 | 1,129 | 200.0 | 239.9 | 439.9 | 27% | 118.8 | 190.0 | 90.0 | 115.0 | (161.2) | — | (161.2) |
| 7 | 2033-11-12 | 500 | 1,365 | 200.0 | 290.1 | 490.1 | 30% | 147.0 | 160.0 | 80.0 | 100.0 | (93.0) | — | (93.0) |
| 8 | 2034-11-12 | 500 | 1,529 | 200.0 | 324.9 | 524.9 | 32% | 168.0 | 140.0 | 72.0 | 90.0 | (44.0) | — | (44.0) |
| 9 | 2035-11-12 | 500 | 1,653 | 200.0 | 351.3 | 551.3 | 33% | 181.9 | 125.0 | 68.0 | 80.0 | (11.1) | — | (11.1) |
| 10 | 2036-11-12 | 500 | 1,757 | 200.0 | 373.4 | 573.4 | 34% | 194.9 | 115.0 | 65.0 | 75.0 | 14.9 | 0.7 | 14.2 |

Revenue growth fades from 99.5%, 77.8% and 91.4% to 24.1%, 15.8%, 11.4%, 7.1%, 5.0% and 4.0%.

### Owner cash and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinv. | Net borrowing | Owner cash flow | Owner funding | Operating liquidity | NWC | Productive assets | Invested capital | Debt | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 32.0 | 60.0 | 13.0 | — | — | (893.6) | 893.6 | 800.0 | (60.0) | 863.0 | 1,603.0 | — | (816.0) |
| 2 | 35.0 | 55.0 | 15.0 | — | — | (713.0) | 713.0 | 800.0 | (45.0) | 883.0 | 1,638.0 | — | (594.5) |
| 3 | 38.0 | 50.0 | 25.0 | — | — | (582.0) | 582.0 | 800.0 | (20.0) | 895.0 | 1,675.0 | — | (443.2) |
| 4 | 42.0 | 45.0 | 35.3 | — | — | (417.4) | 417.4 | 800.0 | 15.3 | 898.0 | 1,713.3 | — | (290.2) |
| 5 | 42.0 | 45.0 | 3.7 | — | — | (258.1) | 258.1 | 800.0 | 19.0 | 901.0 | 1,720.0 | — | (163.9) |
| 6 | 40.0 | 44.0 | 3.0 | — | — | (168.2) | 168.2 | 800.0 | 22.0 | 905.0 | 1,727.0 | — | (97.5) |
| 7 | 38.0 | 43.0 | 2.5 | — | — | (100.5) | 100.5 | 800.0 | 24.5 | 910.0 | 1,734.5 | — | (53.2) |
| 8 | 36.0 | 42.0 | 1.8 | — | — | (51.8) | 51.8 | 800.0 | 26.3 | 916.0 | 1,742.3 | — | (25.0) |
| 9 | 34.0 | 41.0 | 1.3 | — | — | (19.4) | 19.4 | 800.0 | 27.6 | 923.0 | 1,750.6 | — | (8.6) |
| 10 | 32.0 | 40.0 | 1.1 | — | — | 5.1 | — | 800.0 | 28.7 | 931.0 | 1,759.7 | — | 2.1 |

Period-1 bridge:

\[
-852.550+32-60-13-0+0=\mathbf{-893.550}.
\]

### Terminal and value

Terminal revenue is $593.4 million, gross margin 34.0%, operating margin 2.61%, normalized net income $11.6 million, D&A $33.1 million, capex $41.4 million and working-capital investment $1.0 million. Owner cash flow is only $2.3 million.

- Terminal owner-cash margin: **0.39%**.
- Reinvestment rate: **80.0%**.
- `g / reinvestment rate`: **4.37%**, below `r`.
- Balance-sheet incremental return: **4.23%**, below `r`.
- Terminal value: **$38.5 million**; present value **$15.5 million**.
- PV of periods 1–10: **negative $2,490.0 million**.
- Unfloored equity value: `-$2,490.0 + $15.5 + $234.0 = -$2,240.5 million`.
- Unfloored value: **negative $1.01 per share**.
- Reported value after the common-equity floor: **$0.00**.
- Value with net borrowing set to zero: **$0.00**.

No terminal moat is required because the path’s incremental return remains below the equity hurdle.

## O4 — Funding Exit

This mechanism assumes operations continue through period 1, are sharply curtailed in period 2, and then end in a sale, restructuring or wind-down. It has no terminal operating value.

| P | End date | Revenue | GM | R&D | SG&A | SBC incl. | Operating income | Tax | Net income | D&A | Capex | ΔWC | Net borrowing | Owner cash flow | Invested capital | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 20.0 | (75%) | 600.0 | 180.0 | 210.0 | (795.0) | — | (795.0) | 28.0 | 30.0 | 13.0 | — | (810.0) | 1,577.0 | (739.7) |
| 2 | 2028-11-12 | 10.0 | (100%) | 300.0 | 120.0 | 120.0 | (430.0) | — | (430.0) | 20.0 | 10.0 | 60.0 | — | (480.0) | 1,627.0 | (400.3) |

Period-1 bridge:

\[
-795+28-30-13-0+0=\mathbf{-810}.
\]

The common recovery is a judgmental bound, not a sourced sale price:

| Recovery component | Amount | Basis |
|---|---:|---|
| Acquired technology/IP | 61.7 | 10% of $617 million carrying amount `[J]` |
| Other productive assets | 87.2 | 40% of $218 million excluding acquired technology `[J]` |
| Restricted cash | 17.0 | 100% recovery `[J]` |
| Priority claims and wind-down costs | (100.0) | Unspecified claims and closure reserve `[J]` |
| Common recovery at period 2 | **65.9** | Derived |
| Present value of recovery | **55.0** | Derived at 9.51% |

Aurora’s $617 million developed-technology asset has a ten-year accounting life and is amortized in proportion to revenue, but accounting carrying value is not evidence of realizable sale proceeds. [SEC, 2025 Form 10-K, Note 2—Acquired Intangible Assets and Long-Lived Assets](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm).

- PV of pre-exit owner cash flow: **negative $1,139.9 million**.
- PV recovery: **$55.0 million**.
- Excess assets: **$234.0 million**.
- Unfloored equity value: **negative $851.0 million**.
- Unfloored value: **negative $0.38 per share**.
- Reported value after the common-equity floor: **$0.00**.
- Value with net borrowing set to zero: **$0.00**.

## Period-1 comparison and justification

The common revenue benchmark is:

\[
\frac{49}{92}\times(\$9-\$6)+\frac{316}{365}\times \$200
=\mathbf{\$174.75\ million}.
\]

It combines the portion of the approximately $3 million implied Q4 2026 revenue remaining after November 12 with the portion of management’s $200 million-plus 2027 target through November 12. It is a timing proxy, not company guidance for this exact twelve-month interval. Management also expects more than 1,000 trucks at year-end 2027, Volvo plans for more than 300 trucks in 2027, and the Charger 500-truck arrangement remains a nonbinding MOU with no disclosed revenue commitment. [SEC, Q3 2026 shareholder letter, slides 8–12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm). `[F/D]`

The latest-quarter annualized run rates are $12 million revenue, negative 166.7% gross margin, $144 million capex, $24 million D&A and zero tax. Revenue, gross margin and capex come from Q3; D&A is Q3’s $6 million derived as $18 million 9M less $12 million 6M. [SEC, Q3 2026 Form 10-Q, statements and cash flow pp. 5 and 9](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm); [SEC, Q2 2026 Form 10-Q, cash-flow statement](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000077/aur-20260630.htm). `[F/D]`

| Outcome | Line | Outcome P1 | Guidance/target for comparison | Latest-quarter annualized, ex-one-offs | P1 target or signed-contract evidence |
|---|---|---:|---|---:|---|
| O1 | Revenue | 179.9 | 174.75 timing benchmark | 12.0 | >1,000 exit trucks; Volvo >300 plan; no signed dollar backlog disclosed |
| O1 | Gross margin | 5% | Positive 2027; breakeven run-rate in 1H27 near 500 trucks | (166.7%) | No binding margin term |
| O1 | Capex | 120.0 | No P1 guidance; 2030 target <1% of revenue | 144.0 | No binding customer-capex term |
| O1 | D&A | 40.0 | None | 24.0 | None |
| O1 | Tax | — | None | — | None |
| O2 | Revenue | 130.0 | 174.75 timing benchmark | 12.0 | Same operating targets; no signed dollar backlog |
| O2 | Gross margin | (10%) | Positive 2027; breakeven run-rate in 1H27 | (166.7%) | None |
| O2 | Capex | 130.0 | No P1 guidance | 144.0 | None |
| O2 | D&A | 38.0 | None | 24.0 | None |
| O2 | Tax | — | None | — | None |
| O3 | Revenue | 45.1 | 174.75 timing benchmark | 12.0 | Same targets, assumed largely missed |
| O3 | Gross margin | (50%) | Positive 2027 target | (166.7%) | None |
| O3 | Capex | 60.0 | No P1 guidance | 144.0 | None |
| O3 | D&A | 32.0 | None | 24.0 | None |
| O3 | Tax | — | None | — | None |
| O4 | Revenue | 20.0 | 174.75 timing benchmark | 12.0 | Funding failure interrupts ramp |
| O4 | Gross margin | (75%) | Positive 2027 target | (166.7%) | None |
| O4 | Capex | 30.0 | No P1 guidance | 144.0 | None |
| O4 | D&A | 28.0 | None | 24.0 | None |
| O4 | Tax | — | None | — | None |

Material variances:

- O1 revenue is 3.0% above the $174.75 timing benchmark. That is intentional: O1 is the outcome in which production catches up, 2027’s target is exceeded rather than merely met, and the >1,000-truck objective is realized. `[J]`
- O2 revenue is 25.6% below the benchmark because generation-three hardware, definitive DaaS contracts and route validation develop more slowly. O3 and O4 are 74.2% and 88.6% below because their mechanisms explicitly reject broad deployment.
- All outcomes materially exceed the $12 million revenue run rate because Q3 preceded the planned 20-truck-per-week cadence and year-end 2027 fleet expansion. The run rate is therefore a poor standalone predictor, but it remains contrary evidence.
- O1 capex is 16.7% below the annualized Q3 rate because the DaaS mix transfers vehicle purchases to customers. O3 and O4 cut capex by 58.3% and 79.2% as deployment is curtailed. O2’s $130 million is within 10% of the $144 million run rate.
- D&A is 17–67% above the run rate because net PPE rose from $103 million at year-end 2025 to $189 million at September 2026, including vehicles rising from $42 million to $126 million. [SEC, Q3 2026 Form 10-Q, Note 9 p. 15](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm). `[F/J]`
- Gross-margin changes exceed ten percentage points in every outcome. They result from utilization and scale assumptions, not current economics; Q3 still had $3 million revenue against $8 million cost of revenue.

Cash after the September 30 balance-sheet date is not observable. The model starts future cash flow on November 13 and does not count October 1–November 12 as a future receipt or payment. If the $250 million Q4 cash-use guide were incurred evenly, approximately $133.2 million would fall after the valuation date; it is embedded in period-1 owner cash flow and is not deducted separately. The $234 million research-stage excess-asset amount is retained as instructed. Consequently, undisclosed pre-valuation cash use that reduced September liquidity is a potential upward bias.

## Assumption register

| Assumption | Definition and units | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Equity hurdle | Treasury 10-year plus implied ERP | 5.10% + 4.41% = **9.51%** | All | Required sources and dates in constants line; no beta, size premium or company spread added |
| Timing | Twelve months ending each valuation anniversary | 2027-11-12 through 2036-11-12 | All | Cash at period end; no partial-period cash before valuation date |
| Shares | Constant diluted-equivalent economic shares | **2,211.447857m** | All | 2,020.447857m cover shares +109m RSUs +77m options +5m earnout shares; expired warrants excluded. [Q3 10-Q, cover and Note 10 pp. 14–16](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm). Post-cover ATM issuance is unknown |
| Per-truck revenue | Annual TaaS and DaaS revenue | **$0.400m / $0.2125m** | O1–O4 | Investor Day slides 40–41; management illustrations, not observed unit economics |
| TaaS cap | Average active TaaS fleet | Up to **500** | O1–O3 | Management target; customer-owned transition remains unproved |
| Gross margins | Revenue less fleet, hardware, support and service costs | Schedule-specific | O1–O4 | Anchored to current negative margin and management’s 60% 2030 target; paths are judgments |
| R&D/SG&A | Operating expenses including SBC | Schedule-specific | O1–O4 | Q3 annualized R&D/SG&A approximately $812m/$196m. Period-4 O1 R&D and SG&A reflect seven-times revenue/R&D and 7% SG&A targets |
| SBC | Memorandum amount already included in expense | O1: 210→140; O2: 210→130; O3: 210→75; O4: 210→120 | All | TTM SBC $208m; Q3 annualized $216m; $524m unrecognized RSU expense over 2.9 years. [Q3 10-Q, Note 6 pp. 12–14](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm). Future grants are uncertain |
| Taxes | Federal/state normalized rate | **25%** | All | 21% federal rate plus 4% state judgment. [IRS, IRM 21.7.4.4.4.7](https://www.irs.gov/irm/part21/irm_21-007-004r). Terminal tax always normalized |
| NOL | Opening federal tax-loss carryforward | **$2,688m**; 80% offset limit | All operating paths | [2025 10-K, NOL paragraph and Note 11](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm). Section 382 restrictions and 2026 taxable loss are unquantified, so the model does not add an unsourced 2026 tax loss |
| Working capital | Operating current assets less liabilities | Opening **$(73)m**; terminal 2% revenue O1, 5% O2/O3 | O1–O3 | Five-year history is volatile and pre-scale; path is a judgment. Negative opening accrued balances unwind gradually |
| D&A/capex | Productive-asset depreciation and cash investment | Schedule-specific | All | TTM D&A/capex $31m/$100m; 9M26 capex $92m. O1 period-4 capex is 1% of revenue; O2/O3 retain more fleet capital |
| Other reinvestment | Reinvestment beyond capex and working capital | **Zero** | All | No separate item identified; R&D is already expensed through net income and cannot be subtracted again |
| Operating liquidity | Minimum cash/investment balance inside operations | **$800m** | All | Research-stage judgment based on current burn. Kept constant through owner contributions/distributions |
| Financing share | Debt divided by invested capital | **0 / 1,562 = 0** | All | No interest-bearing debt. Existing ATM access supports equity funding, not assumed lender financing. [Q3 10-Q, liquidity and ATM sections pp. 20–24](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) |
| Owner funding | Negative owner cash flow funded at `r` | Schedule amounts | All | No share-count change, as required. This conflicts with the economic likelihood of future ATM dilution but prevents funding from being omitted |
| Excess assets | Unrestricted liquidity above operating minimum | **$234m** | All | Added once; income removed from forecast |
| Terminal growth | Stable nominal revenue growth | **3.5%** | O1–O3 | `[J]`; below CBO’s 1.8% real potential growth plus 2.0% inflation. [CBO, Budget and Economic Outlook 2026–2036, Chapter 2](https://www.cbo.gov/publication/62105) |
| Exit recovery | Saleable operating assets net of priority/wind-down claims | **$65.9m at period 2** | O4 | Judgmental bound; no binding bid, appraisal or liquidation analysis exists |

## Sensitivities and fade

Period 7 is the pre-fade anchor. The pre-fade sensitivity holds period-7 revenue growth, gross margin, R&D, SG&A, D&A, capex and NWC ratios through periods 8–10, then applies the same 3.5% terminal growth.

| Outcome | `r` −100 bp, 8.51% | Base `r`, 9.51% | `r` +100 bp, 10.51% | Period-7 ratios held | Net borrowing zero |
|---|---:|---:|---:|---:|---:|
| O1 DaaS Standard | $12.95 | **$10.38** | $8.55 | $12.43 | $10.38 |
| O2 Hybrid Network | $0.91 | **$0.47** | $0.17 | $0.00 | $0.47 |
| O3 Route-Limited Niche | $0.00 | **$0.00** | $0.00 | $0.00 | $0.00 |
| O4 Funding Exit | $0.00 | **$0.00** | $0.00 | N/A | $0.00 |
| Probability-weighted | $3.18 | **$2.45** | $1.94 | — | $2.45 |

O2’s pre-fade sensitivity still floors at zero: retaining period-7 ratios produces insufficient terminal owner cash to recover the large discounted funding deficits. O3 and O4 remain below zero before the floor.

## Limitations and contradictions

- O1’s $10.38 value depends heavily on a $16.5 billion present value of terminal cash flow and on a mechanically extreme return on new capital. The patent evidence establishes a legal barrier, but not the modeled economic benefit.
- Management expects additional capital raises, and $1 billion of ATM capacity was registered after September 30. The constant-share rule therefore conflicts with likely legal dilution. The DCF instead treats negative owner cash flow as same-owner contributions at `r`; it does not pretend that funding is unnecessary.
- Management’s DaaS pricing, renewal, minimum-volume and cancellation terms remain undisclosed. The $0.85-per-mile input is an illustration, not a signed disclosed contract.
- The Charger 500-truck MOU is explicitly nonbinding. No disclosed backlog supports the modeled truck paths.
- Current gross economics remain negative. Scale benefits in O1 and O2 are judgments conditional on their respective mechanisms.
- O4 recovery is unresolved because there is no third-party appraisal, binding strategic bid, secured-claim schedule or wind-down plan.
- Acquisitions and dividends are not separately modeled. Rides revenue is excluded.
- The $234 million excess-asset figure has not been rolled from September 30 to November 12 because actual intervening cash flows are unavailable.

## Change log

These are the first per-share values assigned to the retained outcomes; probabilities and definitions did not change.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 | O1 | 0.22 → 0.22 | Not previously modeled → **$10.38** |
| M2 | O2 | 0.36 → 0.36 | Not previously modeled → **$0.47** |
| M3 | O3 | 0.27 → 0.27 | Not previously modeled → **$0.00** |
| M4 | O4 | 0.15 → 0.15 | Not previously modeled → **$0.00** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | DaaS Standard | 0.22 | **$10.38** |
| O2 | Hybrid Network | 0.36 | **$0.47** |
| O3 | Route-Limited Niche | 0.27 | **$0.00** |
| O4 | Funding Exit | 0.15 | **$0.00** |
|  | **Probability-weighted scenario value** | **1.00** | **$2.45** |