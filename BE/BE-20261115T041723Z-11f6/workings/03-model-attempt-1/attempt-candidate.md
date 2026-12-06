Constants — `r = 0.0515 + 0.0441 = 0.0956` (9.56%): U.S. Treasury 10-year nominal par yield 5.15%, observed 2026-11-13; Damodaran trailing-12-month adjusted-payout implied U.S. ERP 4.41%, dated 2026-11-01; valuation date 2026-11-14; diluted shares 324.289 million; excess assets $1,886.702 million; `L = $2,476.449m debt / $2,552.857m invested capital = 97.006961%`; schedules are in USD millions except MW, percentages, shares, and per-share values.

No new evidence contradicts the Weigh-stage outcome definitions or probabilities. I therefore retained all five outcomes and their probabilities unchanged. The probability-weighted scenario value is **$25.73 per diluted share**. This is a scenario value—not a market-price target or statistical expectation—and no market quote, analyst target, consensus forecast, or reverse DCF entered any assumption.

## Sources and evidence classification

All linked sources were retrieved 2026-11-14 at approximately 23:06 CST.

- **S1 — U.S. Treasury**, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), table row “11/13/2026,” column “10 Yr.” **Sourced fact:** 5.15%.
- **S2 — Aswath Damodaran, NYU Stern**, [Data/current implied equity risk premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), “Equity Risk Premiums” entry, monthly implied U.S. ERP, trailing 12 months with adjusted payout, dated 2026-11-01. **Sourced fact:** 4.41%.
- **S3 — Bloom Energy Corporation**, [Form 10-Q for quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm), cover page; condensed financial statements pp. 3–8; Note 6 pp. 17–19; Note 8 pp. 24–26; Note 9 pp. 28–29; MD&A pp. 44–52. Balance sheet, diluted shares, debt, capex, D&A, working capital, managed-services obligations, purchase commitments, interest and tax facts come from this filing.
- **S4 — Bloom Energy**, [Third Quarter 2026 Results and Raised Full-Year Guidance](https://investor.bloomenergy.com/press-releases/press-release-details/2026/Bloom-Energy-Reports-Record-Third-Quarter-2026-Financial-Results-and-Raises-Full-Year-2026-Guidance/default.aspx), financial tables and “Raises Full-Year 2026 Guidance.” **Sourced facts:** FY2026 revenue guidance $4.4–$4.6 billion, non-GAAP gross margin about 34%, non-GAAP operating income $960–$1,030 million, non-GAAP EPS $3.10–$3.40; Q3 revenue $1,235.837 million and GAAP operating margin 18.2%.
- **S5 — Bloom Energy Corporation**, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1664703/000162828026006516/be-20251231.htm), financial statements pp. 82–88; debt Note 8 p. 122; income taxes pp. 140–141. The revolver matures December 2030, bears Term SOFR plus 1.50%–2.25%, and has leverage and interest-coverage covenants; the federal NOL was approximately $2.3 billion at 2025 year-end and carried a full valuation allowance.
- **S6 — Bloom Energy**, [2026 proxy statement](https://www.sec.gov/Archives/edgar/data/1664703/000162828026021732/be-20260327.htm), “Ability to Scale” discussion. **Sourced facts:** Fremont capacity was planned to expand from 1 GW to 2 GW by the end of 2026, with room for 5 GW; each incremental 1 GW was described as requiring six to nine months and approximately $100–$150 million.
- **S7 — Bloom Energy**, [Bloom Energy and Oracle Expand Strategic Partnership](https://investor.bloomenergy.com/press-releases/press-release-details/2026/Bloom-Energy-and-Oracle-Expand-Strategic-Partnership-to-Deploy-up-to-2-8-GW-to-Accelerate-AI-Infrastructure-Build-Out/default.aspx), contract description. **Sourced fact:** initial 1.2 GW contracted, with a master framework up to 2.8 GW.
- **S8 — American Electric Power**, [Form 8-K dated January 4, 2026](https://www.sec.gov/Archives/edgar/data/4904/000000490426000003/aep-20260104.htm), agreement discussion. **Sourced facts:** original 100 MW plus an option for 900 MW and an unconditional purchase covering a substantial portion for approximately $2.65 billion.
- **S9 — American Electric Power**, [AEP Advances 702 MW Bloom Fuel-Cell Project for Google](https://pr.aep.com/news/releases/read/12314/AEP-Advances-Innovative-Energy-Solution-for-Google-with-702MW-of-Bloom-Fuel-Cells), project description. **Sourced facts:** 702 MW facility, 20-year Google power-purchase agreement, full operation expected by the end of 2028.
- **S10 — NTT DATA**, [NTT DATA Announces Agreement with Bloom Energy](https://www.nttdata.com/en-us/news/2026/ntt-data-announces-agreement-with-bloom-energy), agreement description. **Sourced facts:** up to 900 MW, with initial shipments planned for 2027.
- **S11 — Nebius**, [Nebius and Bloom Energy Partner to Power AI Infrastructure](https://nebius.com/newsroom/nebius-and-bloom-energy-partner-to-power-ai-infrastructure-build-out), agreement description. **Sourced fact:** 328 MW planned.
- **S12 — Federal Reserve**, [September 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), Table 1, longer-run projections. **Sourced facts:** longer-run real GDP growth 2.0% and PCE inflation 2.0%.
- **S13 — Bloom Energy Forms 10-K for fiscal 2021–2024**, Item 8 consolidated statements of operations and cash flows, available through the [SEC issuer archive](https://www.sec.gov/edgar/browse/?CIK=1664703&owner=exclude). These filings, together with S5, support the five-year capex, D&A, working-capital and SBC history reproduced below.

The complete decimal-arithmetic model and formula checks are in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/BE/BE-20261115T041723Z-11f6/workings/03-model-dcf.ps1).

## Construction of the forecast

Period 1 ends 2027-11-14. Subsequent periods end on November 14 of each following year. Cash flows occur at period end.

Bloom has one reportable segment. Product, installation, service, and electricity are therefore revenue drivers within that segment, not separate reportable segments.

### Period 1 cross-check

“Run rate” is Q3 2026 multiplied by four, with identified one-offs excluded where applicable. FY2026 guidance is not itself a twelve-month Period 1 forecast because Period 1 crosses eleven months of 2027.

| Outcome | Measure | Period 1 | FY2026 guidance | Latest-quarter annualized run rate | Signed contract/target evidence |
|---|---:|---:|---:|---:|---|
| O1 | Revenue | 6,271.000 | 4,400–4,600 | 4,943.348 | 3.13 GW of announced initial deployments across Oracle, AEP, Nebius and NTT; timing differs by project |
| O1 | Gross / EBIT margin | 33.45% / 17.95% | Non-GAAP GM about 34%; non-GAAP operating income 960–1,030 | GAAP GM 33.75%; EBIT margin 18.24% | Capacity expansion and contracted deployments |
| O1 | Capex | 376.260 | — | 613.948 | 2 GW Fremont capacity target; $100–150m per added GW |
| O1 | D&A | 112.878 | — | 55.220 | PP&E/capacity rollout |
| O1 | Cash tax | 78.001 | — | 3.268 | NOL-limited tax model |
| O2 | Revenue | 5,674.000 | 4,400–4,600 | 4,943.348 | Same announced contracts, with slower conversion |
| O2 | Gross / EBIT margin | 32.49% / 16.99% | Same | 33.75% / 18.24% | Moderate execution and price pressure |
| O2 | Capex | 329.092 | — | 613.948 | Capacity expansion below quarterly annualization |
| O2 | D&A | 102.132 | — | 55.220 | Growing asset base |
| O2 | Cash tax | 66.361 | — | 3.268 | NOL-limited tax model |
| O3 | Revenue | 3,638.950 | 4,400–4,600 | 4,943.348 | Contract deferrals/cancellations dominate initial awards |
| O3 | Gross / EBIT margin | 26.51% / 7.51% | Same | 33.75% / 18.24% | Lower utilization and pricing |
| O3 | Capex | 145.558 | — | 613.948 | Capacity expansion stops |
| O3 | D&A | 72.779 | — | 55.220 | Existing asset depreciation |
| O3 | Cash tax | 16.642 | — | 3.268 | Partial NOL offset |
| O4 | Revenue | 2,623.400 | 4,400–4,600 | 4,943.348 | Severe displacement and contract attrition |
| O4 | Gross / EBIT margin | 15.87% / (12.13%) | Same | 33.75% / 18.24% | Under-absorbed fixed cost |
| O4 | Capex | 78.702 | — | 613.948 | Maintenance and limited completion spending |
| O4 | D&A | 65.585 | — | 55.220 | Depreciation exceeds capex |
| O4 | Cash tax | 0 | — | 3.268 | Pretax loss |
| O5 | Revenue | 2,207.500 | 4,400–4,600 | 4,943.348 | Financing and delivery breakdown |
| O5 | Gross / EBIT margin | 11.42% / (20.58%) | Same | 33.75% / 18.24% | Rapid utilization collapse |
| O5 | Capex | 55.188 | — | 613.948 | Emergency curtailment |
| O5 | D&A | 66.225 | — | 55.220 | Existing asset depreciation |
| O5 | Cash tax | 0 | — | 3.268 | Pretax loss |

Period 1 revenue is respectively 39.4%, 26.1%, 19.1% below, 41.7% below and 50.9% below the FY2026 guidance midpoint. Relative to the Q3 annualized run rate, the differences are +26.9%, +14.8%, −26.4%, −46.9% and −55.3%.

The O1 and O2 increases are justified by signed or announced deployment programs entering production, including the contracted Oracle 1.2 GW and the 702 MW AEP facility, together with higher manufacturing capacity. The lower outcomes represent distinct mechanisms established in Weigh—contract conversion failure, product displacement, or financing/default—not arbitrary forecast bands.

Capex is 39%–91% below the Q3 annualized rate because Q3 included a concentrated capacity build; S6 indicates incremental capacity is modular and costs approximately $100–$150 million per GW. D&A rises faster than the Q3 run rate as completed manufacturing and operating assets enter service. O1 and O2 cash taxes rise despite NOLs because the model applies the Internal Revenue Code’s 80% NOL limitation and a state/foreign tax component.

### Valuation-date stub

The latest verified balance sheet is dated 2026-09-30, 45 days before the valuation date. I rolled operating balances and debt to 2026-11-14 using 45/410 of the central O2 Period 1 operating path, with Q3 annualized capex and D&A for the stub. This produces estimated valuation-date operating invested capital of $2,674.239 million and debt of $2,594.198 million.

This is a **derived estimate**, not a reported balance. Revenue and owner cash generated before 2026-11-14 are not included as future receipts. Excess assets remain at the latest verified $1,886.702 million; actual October 1–November 14 cash movements are undisclosed. Every $100 million error in that balance changes value by approximately $0.308 per share.

## Assumption register

| Assumption | Definition and units | Value/path | Outcomes | Evidence and classification | Main uncertainty |
|---|---|---|---|---|---|
| Equity hurdle | Treasury 10Y plus implied ERP | 5.15% + 4.41% = 9.56% | All | **Sourced/derived**, S1–S2 | Observation dates differ by 12 days |
| Diluted shares | Constant million shares | 324.289 | All | **Sourced fact**, S3 cover and EPS table | May overlap economically with convertible debt already included |
| Excess assets | Cash above minimum operating balance | 2,486.702 cash less 600.000 operating minimum = 1,886.702 | O1–O4 | Cash **fact**, S3; minimum **judgment** based on scale/history | Restricted/trapped cash and post-quarter movement |
| Initial leverage | Debt / operating invested capital | 97.006961% | All operating paths | **Derived** from S3 | Very high ratio reflects substantial cash held outside operating IC |
| Existing-debt rate | Interest on opening legacy debt | 1.35% through P4 | All | **Derived** from nine-month interest and debt in S3 | Mix of convertible and other instruments |
| Growth/refinancing rate | New borrowing and refinanced legacy debt | 7.40% | All | **Judgment**: 5.15% Treasury plus maximum 2.25% revolver spread in S5 | Actual market refinancing could be materially dearer |
| NOL | Opening federal NOL | 2,000 | All operating paths | **Judgment** from $2.3bn 2025 fact in S5 less estimated 2026 use | Exact 2026 tax NOL not disclosed |
| Cash tax | Federal plus state/foreign | 21% after 80% NOL limitation; 3% state/foreign; losses add NOL | All | Federal rate/rules plus S5 NOL; 3% **judgment** | Jurisdiction mix and credit utilization |
| Product price | $m per delivered MW | O1 3.70→3.83; O2 3.70→3.38; O3 3.65→3.39; O4 3.60→3.29; O5 3.55→3.25 before default | As shown | **Judgment** anchored by S8–S9; $2.65bn/702 MW = $3.775m/MW is a derived but imperfect scope comparison | Contract scope includes more than equipment |
| Service revenue | $m per average serviced MW | 0.145 | All | **Derived** from TTM service revenue / approximately 1.8 GW installed base | Installed base is not identical to serviced base |
| Service attachment | Share of cumulative deliveries added to serviced fleet | 80% | All | **Judgment** | Contract mix and customer self-service |
| Installation revenue | Share of product sales | Fades from 6% toward 4% | All | TTM ratio 6.94%, **derived** from S3; forecast is **judgment** | Site scope varies |
| Manufacturing capacity | Annual productive capacity | 2 GW reached, expandable modularly | O1–O2 primarily | **Sourced fact**, S6 | Ramp yield and supplier readiness |
| Capex history | Capex/revenue, 2021–2025 | 5.124%, 9.742%, 6.280%, 3.993%, 2.804%; TTM Sep. 2026 6.639% | All | **Derived** from S3, S5, S13 | Capacity build makes recent ratio cyclical |
| D&A history | D&A/revenue, 2021–2025 | 5.498%, 5.138%, 4.695%, 3.599%, 2.498%; TTM 1.410% | All | **Derived** from S3, S5, S13 | D&A classification and asset commissioning |
| Working capital history | Investment/revenue, 2021–2025 | −0.004%, 14.856%, 30.283%, 2.805%, 8.651%; TTM release $68.314m | All | **Derived** from S3, S5, S13 | Contract deposits and vendor advances make the ratio volatile |
| Other reinvestment | Vendor advances and other operating long-term assets | Outcome-specific, scaled to capacity need; TTM $325.986m | All | Historical amount **derived** from S3; forward path **judgment** | Classification and recovery of advances |
| SBC | Included in operating expense, never added back | Outcome-specific percentages shown in schedules | All | Historical SBC/revenue 7.537%, 9.362%, 6.335%, 5.631%, 7.165%; TTM 5.692%, **derived** from S3/S5/S13 | Dilution may differ from constant-share policy |
| Managed-services financing | Asset-linked operating liability | Net against related operating assets; excluded from debt | All | **Sourced fact**, S3 Note 9 | Future structure and recourse |
| Terminal growth | Nominal perpetual revenue growth | O1/O2 2.5%; O3 2.0%; O4 1.0% | Operating outcomes | **Judgment**, conservative relative to S12’s roughly 4% nominal-economy combination | Energy-sector growth and displacement |
| Terminal RONIC | Return on new invested capital | O1/O2 9.56%; O3 8%; O4 6% | Operating outcomes | **Judgment**, capped at or below `r` because Research found no structural moat supporting post-P10 excess returns | Terminal cost structure |
| Recovery | Common recovery on default | Zero | O5 | **Judgment** based on negative pre-event owner cash, secured claims and senior debt | Asset-sale proceeds and claim priority |

Identified one-offs excluded from recurring operating assumptions include the $66.241 million debt-conversion charge, $12.669 million construction-in-progress impairment, $3.174 million inventory impairment, $22.927 million failed sale-leaseback gain, $1.969 million restructuring charge, $37.2 million tariff refund and $77.213 million interest income. Interest income on excess assets is excluded because those assets are added separately to equity value. The Oracle contra-revenue amount is already netted into reported revenue. SBC remains within operating expense and net income.

## O1 — Contracted Scale

Central mechanism: signed deployments convert substantially on schedule; Fremont capacity and suppliers scale without material yield loss; service revenue follows the installed base. Delivered MW rises to 2.5 GW annually before a controlled fade. Pricing remains near the AEP-derived anchor.

Value: **$53.33/share**; with net borrowing set to zero: **$45.31/share**.

### Income schedule

| P | End date | MW | Product | Install | Service | Electricity | Revenue | GM | EBIT margin | EBIT | Interest | Cash tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 1,500 | 5,550.0 | 333.0 | 348.0 | 40.0 | 6,271.0 | 33.4% | 17.9% | 1,125.5 | 42.1 | 78.0 | 1,005.3 | 313.6 |
| 2 | 2028-11-14 | 1,800 | 6,696.0 | 368.3 | 539.4 | 41.0 | 7,644.7 | 35.0% | 21.0% | 1,605.4 | 110.8 | 120.7 | 1,373.9 | 366.9 |
| 3 | 2029-11-14 | 2,100 | 7,854.0 | 392.7 | 765.6 | 42.0 | 9,054.3 | 36.6% | 24.1% | 2,178.8 | 155.3 | 485.6 | 1,537.9 | 416.5 |
| 4 | 2030-11-14 | 2,300 | 8,648.0 | 389.2 | 1,020.8 | 43.0 | 10,101.0 | 36.8% | 25.3% | 2,551.2 | 193.8 | 565.8 | 1,791.6 | 444.4 |
| 5 | 2031-11-14 | 2,450 | 9,261.0 | 370.4 | 1,296.3 | 44.0 | 10,971.7 | 35.1% | 23.6% | 2,590.3 | 361.3 | 535.0 | 1,694.1 | 471.8 |
| 6 | 2032-11-14 | 2,500 | 9,475.0 | 379.0 | 1,583.4 | 45.0 | 11,482.4 | 33.2% | 21.2% | 2,438.0 | 366.8 | 497.1 | 1,574.1 | 482.3 |
| 7 | 2033-11-14 | 2,500 | 9,500.0 | 380.0 | 1,873.4 | 46.0 | 11,799.4 | 31.3% | 18.3% | 2,154.9 | 366.0 | 429.3 | 1,359.6 | 483.8 |
| 8 | 2034-11-14 | 2,450 | 9,334.5 | 373.4 | 2,160.5 | 47.0 | 11,915.4 | 29.7% | 16.7% | 1,991.0 | 360.3 | 391.4 | 1,239.4 | 476.6 |
| 9 | 2035-11-14 | 2,400 | 9,168.0 | 366.7 | 2,441.8 | 48.0 | 12,024.5 | 28.7% | 15.9% | 1,907.8 | 350.9 | 373.7 | 1,183.2 | 481.0 |
| 10 | 2036-11-14 | 2,350 | 9,000.5 | 360.0 | 2,717.3 | 49.0 | 12,126.8 | 28.0% | 15.3% | 1,857.7 | 345.0 | 363.0 | 1,149.7 | 485.1 |

### Owner cash flow and operating balance sheet

Negative working-capital or other-investment values are releases.

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PP&E | NWC | Other IC | Invested capital | Debt | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 112.9 | 376.3 | 437.3 | 255.7 | 927.8 | 976.7 | 871.4 | 1,881.3 | 877.9 | 3,630.7 | 3,522.0 | 891.5 |
| 2 | 137.6 | 458.7 | 182.8 | 115.9 | 601.2 | 1,355.3 | 1,192.5 | 2,064.1 | 993.8 | 4,250.4 | 4,123.2 | 1,129.1 |
| 3 | 163.0 | 498.0 | 109.0 | 92.7 | 520.6 | 1,521.8 | 1,527.5 | 2,173.0 | 1,086.5 | 4,787.1 | 4,643.8 | 1,157.2 |
| 4 | 181.8 | 505.0 | (51.8) | (25.9) | 238.1 | 1,784.3 | 1,850.7 | 2,121.2 | 1,060.6 | 5,032.5 | 4,881.9 | 1,238.4 |
| 5 | 197.5 | 493.7 | (146.3) | (73.1) | 74.5 | 1,691.8 | 2,147.0 | 1,974.9 | 987.5 | 5,109.4 | 4,956.4 | 1,071.7 |
| 6 | 206.7 | 459.3 | (137.7) | (126.3) | (11.1) | 1,574.4 | 2,399.6 | 1,837.2 | 861.2 | 5,098.0 | 4,945.4 | 910.4 |
| 7 | 212.4 | 413.0 | (185.3) | (94.2) | (76.5) | 1,362.0 | 2,600.2 | 1,651.9 | 767.0 | 5,019.1 | 4,868.8 | 718.8 |
| 8 | 214.5 | 357.5 | (162.5) | (111.6) | (127.2) | 1,243.3 | 2,743.2 | 1,489.4 | 655.3 | 4,887.9 | 4,741.6 | 598.9 |
| 9 | 216.4 | 324.7 | (106.6) | (84.2) | (80.1) | 1,185.7 | 2,851.4 | 1,382.8 | 571.2 | 4,805.4 | 4,661.5 | 521.3 |
| 10 | 218.3 | 303.2 | (109.5) | (86.1) | (107.4) | 1,153.0 | 2,936.3 | 1,273.3 | 485.1 | 4,694.7 | 4,554.2 | 462.7 |

## O2 — Conversion Friction

Central mechanism: announced demand remains real but delivery schedules stretch, customer concentration increases bargaining power, and prices and margins erode as rivals add capacity. Delivered MW peaks at 1.7 GW before declining toward 850 MW.

Value: **$22.61/share**; with net borrowing set to zero: **$20.66/share**.

### Income schedule

| P | End date | MW | Product | Install | Service | Electricity | Revenue | GM | EBIT margin | EBIT | Interest | Cash tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 1,350 | 4,995.0 | 299.7 | 339.3 | 40.0 | 5,674.0 | 32.5% | 17.0% | 964.0 | 42.1 | 66.4 | 855.6 | 295.0 |
| 2 | 2028-11-14 | 1,550 | 5,704.0 | 313.7 | 504.5 | 41.0 | 6,563.2 | 32.5% | 17.5% | 1,148.6 | 94.5 | 84.7 | 969.4 | 328.3 |
| 3 | 2029-11-14 | 1,700 | 6,205.0 | 310.3 | 693.0 | 42.0 | 7,250.3 | 31.5% | 16.5% | 1,196.3 | 123.5 | 176.4 | 896.4 | 348.1 |
| 4 | 2030-11-14 | 1,600 | 5,792.0 | 260.6 | 884.4 | 43.0 | 6,980.0 | 29.0% | 13.0% | 907.4 | 147.9 | 151.4 | 608.1 | 319.5 |
| 5 | 2031-11-14 | 1,450 | 5,205.5 | 208.2 | 1,055.9 | 44.0 | 6,513.6 | 27.0% | 10.0% | 651.4 | 264.2 | 77.5 | 309.7 | 290.5 |
| 6 | 2032-11-14 | 1,250 | 4,437.5 | 177.5 | 1,210.9 | 45.0 | 5,870.9 | 25.5% | 7.5% | 440.3 | 268.8 | 36.0 | 135.5 | 255.5 |
| 7 | 2033-11-14 | 1,050 | 3,685.5 | 147.4 | 1,342.9 | 46.0 | 5,221.8 | 24.5% | 6.0% | 313.3 | 264.5 | 13.2 | 35.5 | 221.8 |
| 8 | 2034-11-14 | 900 | 3,132.0 | 125.3 | 1,453.8 | 47.0 | 4,758.0 | 24.0% | 7.0% | 333.1 | 256.9 | 12.0 | 64.2 | 196.8 |
| 9 | 2035-11-14 | 850 | 2,915.5 | 116.6 | 1,553.4 | 48.0 | 4,633.5 | 23.5% | 9.0% | 417.0 | 249.4 | 17.7 | 149.9 | 188.2 |
| 10 | 2036-11-14 | 850 | 2,873.0 | 114.9 | 1,652.6 | 49.0 | 4,689.5 | 23.0% | 10.0% | 469.0 | 242.9 | 26.0 | 234.1 | 187.6 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PP&E | NWC | Other IC | Invested capital | Debt | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 102.1 | 329.1 | 305.3 | 174.8 | 777.0 | 925.6 | 825.2 | 1,749.3 | 797.0 | 3,371.5 | 3,270.6 | 762.7 |
| 2 | 118.1 | 360.9 | 65.4 | 32.7 | 330.7 | 957.7 | 1,068.0 | 1,814.7 | 829.7 | 3,712.4 | 3,601.3 | 883.5 |
| 3 | 130.5 | 362.5 | 17.7 | 17.7 | 232.7 | 899.7 | 1,300.0 | 1,832.4 | 847.4 | 3,979.8 | 3,834.0 | 801.8 |
| 4 | 125.6 | 279.2 | (146.3) | (73.2) | (64.0) | 674.0 | 1,453.6 | 1,686.1 | 774.2 | 3,913.9 | 3,770.0 | 584.4 |
| 5 | 117.2 | 227.9 | (170.4) | (85.2) | (140.8) | 494.5 | 1,564.3 | 1,515.7 | 689.0 | 3,769.0 | 3,629.2 | 366.2 |
| 6 | 105.7 | 176.1 | (169.7) | (84.8) | (178.8) | 318.4 | 1,634.7 | 1,346.0 | 604.2 | 3,584.9 | 3,450.4 | 228.2 |
| 7 | 94.0 | 130.5 | (151.9) | (75.9) | (197.8) | 214.6 | 1,671.3 | 1,194.1 | 528.3 | 3,393.6 | 3,252.6 | 142.4 |
| 8 | 85.6 | 104.7 | (119.9) | (60.0) | (156.4) | 220.9 | 1,690.4 | 1,074.2 | 468.3 | 3,232.9 | 3,096.2 | 110.2 |
| 9 | 83.4 | 97.3 | (80.9) | (40.4) | (107.6) | 200.9 | 1,704.3 | 993.3 | 427.9 | 3,125.5 | 2,988.6 | 98.1 |
| 10 | 84.4 | 103.2 | (15.1) | (23.6) | (19.3) | 234.7 | 1,723.0 | 978.3 | 404.3 | 3,105.6 | 2,969.3 | 94.2 |

## O3 — Retrenchment

Central mechanism: large-program timing and conversion disappoint, expansion capex stops, and Bloom retreats to a smaller installed-base/service franchise. Revenue initially contracts below current guidance, but service revenue and a reduced product operation keep the company solvent.

Value: **$6.53/share**; with net borrowing set to zero: **$6.91/share**.

### Income schedule

| P | End date | MW | Product | Install | Service | Electricity | Revenue | GM | EBIT margin | EBIT | Interest | Cash tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 850 | 3,102.5 | 186.2 | 315.3 | 35.0 | 3,639.0 | 26.5% | 7.5% | 273.2 | 42.1 | 16.6 | 214.5 | 218.3 |
| 2 | 2028-11-14 | 700 | 2,520.0 | 138.6 | 395.1 | 30.0 | 3,083.7 | 24.0% | 3.0% | 92.5 | 43.2 | 10.7 | 38.6 | 184.9 |
| 3 | 2029-11-14 | 600 | 2,142.0 | 107.1 | 495.5 | 26.0 | 2,770.6 | 22.0% | 0.0% | 0.0 | 42.2 | 0.0 | (42.2) | 158.3 |
| 4 | 2030-11-14 | 550 | 1,947.0 | 87.6 | 595.4 | 24.0 | 2,654.0 | 20.0% | (2.0%) | (53.1) | 39.3 | 0.0 | (92.4) | 144.0 |
| 5 | 2031-11-14 | 575 | 2,024.0 | 81.0 | 696.9 | 24.0 | 2,825.9 | 19.0% | (2.0%) | (56.5) | 36.7 | 0.0 | (93.2) | 145.6 |
| 6 | 2032-11-14 | 625 | 2,187.5 | 87.5 | 803.4 | 25.0 | 3,103.4 | 19.0% | (1.0%) | (31.0) | 34.0 | 0.0 | (65.0) | 152.4 |
| 7 | 2033-11-14 | 675 | 2,349.0 | 94.0 | 918.5 | 26.0 | 3,387.4 | 19.5% | 0.0% | 0.0 | 31.0 | 0.0 | (31.0) | 158.4 |
| 8 | 2034-11-14 | 700 | 2,422.0 | 96.9 | 1,042.1 | 27.0 | 3,588.0 | 20.0% | 1.0% | 35.9 | 28.9 | 2.4 | 4.6 | 159.8 |
| 9 | 2035-11-14 | 740 | 2,545.6 | 101.8 | 1,173.4 | 28.0 | 3,848.8 | 20.5% | 2.0% | 77.0 | 27.3 | 5.7 | 44.0 | 163.4 |
| 10 | 2036-11-14 | 750 | 2,542.5 | 101.7 | 1,000.2 | 29.0 | 3,673.4 | 21.0% | 3.0% | 110.2 | 26.2 | 58.1 | 25.9 | 165.3 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PP&E | NWC | Other IC | Invested capital | Debt | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 72.8 | 145.6 | (98.1) | (80.0) | (102.5) | 207.3 | 668.7 | 1,346.0 | 542.1 | 2,556.8 | 2,480.3 | 205.5 |
| 2 | 61.7 | 92.5 | (96.9) | (66.6) | (126.0) | 65.8 | 699.5 | 1,249.1 | 475.5 | 2,424.1 | 2,354.3 | 70.5 |
| 3 | 55.4 | 69.3 | (80.4) | (53.6) | (116.6) | (8.7) | 713.4 | 1,168.7 | 421.9 | 2,304.0 | 2,237.7 | (6.7) |
| 4 | 53.1 | 58.4 | (49.3) | (32.9) | (74.7) | (53.6) | 718.7 | 1,119.4 | 389.0 | 2,227.1 | 2,163.0 | (39.1) |
| 5 | 56.5 | 62.2 | (18.9) | (12.6) | (24.9) | (86.2) | 724.4 | 1,100.5 | 376.4 | 2,201.3 | 2,138.1 | (83.2) |
| 6 | 62.1 | 68.3 | (8.2) | (5.5) | (11.3) | (65.5) | 730.6 | 1,092.3 | 370.9 | 2,193.8 | 2,126.8 | (58.1) |
| 7 | 67.7 | 71.1 | (6.7) | (4.5) | (10.1) | (30.1) | 734.0 | 1,085.6 | 366.4 | 2,186.0 | 2,116.7 | (23.9) |
| 8 | 75.3 | 75.3 | (5.2) | (4.0) | (8.9) | 5.3 | 734.0 | 1,080.4 | 362.4 | 2,176.8 | 2,107.8 | (3.2) |
| 9 | 79.3 | 73.1 | (5.8) | (4.7) | (16.2) | 34.2 | 727.8 | 1,074.6 | 357.7 | 2,160.1 | 2,091.6 | 5.6 |
| 10 | 80.8 | 73.5 | (6.8) | (5.8) | (19.3) | 26.5 | 720.5 | 1,067.8 | 351.9 | 2,140.2 | 2,072.3 | 10.6 |

Period 10 cash tax is higher than the simple current-year rate because prior NOL utilization and the model’s tax-state roll determine the remaining shield. The calculation is reproduced in the script.

## O4 — Technology Displacement

Central mechanism: competing generation/storage architectures and grid alternatives erode product demand and pricing. Bloom remains an operating company, but service revenue cannot absorb the fixed product and support structure. This is an operating-impairment outcome, not a default outcome.

Value: **$0.00/share after the common-equity floor**; unfloored value **−$3.77/share**. With net borrowing set to zero, value remains **$0.00/share** after the floor.

### Income schedule

| P | End date | MW | Product | Install | Service | Electricity | Revenue | GM | EBIT margin | EBIT | Interest | Cash tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 600 | 2,160.0 | 129.6 | 303.8 | 30.0 | 2,623.4 | 15.9% | (12.1%) | (318.2) | 42.1 | 0.0 | (360.3) | 183.6 |
| 2 | 2028-11-14 | 400 | 1,420.0 | 78.1 | 413.0 | 26.0 | 1,937.1 | 10.0% | (20.0%) | (387.4) | 33.2 | 0.0 | (420.6) | 134.3 |
| 3 | 2029-11-14 | 250 | 875.0 | 43.8 | 500.4 | 24.0 | 1,443.2 | 5.0% | (27.0%) | (389.7) | 25.9 | 0.0 | (415.6) | 97.2 |
| 4 | 2030-11-14 | 275 | 957.0 | 43.1 | 576.0 | 24.0 | 1,600.1 | 4.0% | (25.0%) | (400.0) | 19.6 | 0.0 | (419.6) | 101.6 |
| 5 | 2031-11-14 | 325 | 1,124.5 | 45.0 | 658.5 | 24.0 | 1,852.0 | 4.0% | (22.0%) | (407.4) | 13.9 | 0.0 | (421.4) | 112.3 |
| 6 | 2032-11-14 | 375 | 1,293.8 | 51.8 | 749.2 | 24.0 | 2,118.7 | 5.0% | (18.0%) | (381.4) | 9.0 | 0.0 | (390.4) | 123.0 |
| 7 | 2033-11-14 | 425 | 1,465.0 | 58.6 | 848.9 | 24.0 | 2,396.5 | 7.0% | (14.0%) | (335.5) | 5.4 | 0.0 | (340.9) | 131.4 |
| 8 | 2034-11-14 | 500 | 1,712.5 | 68.5 | 960.1 | 24.0 | 2,765.1 | 9.0% | (10.0%) | (276.5) | 3.0 | 0.0 | (279.5) | 139.8 |
| 9 | 2035-11-14 | 525 | 1,789.2 | 71.6 | 1,083.4 | 25.0 | 2,969.2 | 11.0% | (8.0%) | (237.5) | 1.8 | 0.0 | (239.3) | 136.1 |
| 10 | 2036-11-14 | 525 | 1,727.3 | 69.1 | 714.7 | 25.0 | 2,536.1 | 13.0% | (6.0%) | (152.2) | 18.6 | 0.0 | (170.8) | 126.8 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PP&E | NWC | Other IC | Invested capital | Debt | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 65.6 | 78.7 | (363.3) | (224.0) | (557.1) | (334.2) | 601.8 | 1,080.8 | 398.1 | 2,080.7 | 2,018.4 | (307.9) |
| 2 | 48.4 | 38.7 | (332.1) | (166.1) | (492.9) | (408.8) | 592.1 | 748.7 | 232.0 | 1,572.8 | 1,525.5 | (394.4) |
| 3 | 36.1 | 21.6 | (236.0) | (118.0) | (375.0) | (394.9) | 577.6 | 512.7 | 114.0 | 1,204.3 | 1,168.3 | (340.7) |
| 4 | 40.0 | 24.0 | (95.7) | (47.8) | (154.7) | (304.4) | 561.6 | 417.0 | 66.2 | 1,044.8 | 1,013.6 | (282.0) |
| 5 | 46.3 | 31.5 | (49.1) | (24.5) | (86.1) | (296.0) | 546.4 | 367.9 | 41.7 | 956.0 | 927.5 | (270.9) |
| 6 | 53.0 | 42.4 | (30.9) | (15.5) | (54.2) | (318.1) | 535.8 | 337.0 | 26.2 | 899.0 | 873.3 | (231.0) |
| 7 | 59.9 | 50.3 | (19.4) | (9.7) | (37.5) | (350.0) | 526.2 | 317.6 | 16.5 | 860.3 | 835.8 | (188.4) |
| 8 | 69.1 | 58.1 | (10.8) | (5.4) | (26.4) | (349.7) | 515.2 | 306.8 | 11.1 | 833.1 | 809.4 | (136.3) |
| 9 | 74.2 | 56.4 | (1.0) | (1.5) | (20.8) | (241.3) | 497.4 | 305.8 | 9.6 | 812.8 | 788.6 | (93.7) |
| 10 | 76.1 | 55.8 | (0.1) | (0.3) | (20.1) | (170.1) | 477.1 | 305.7 | 9.3 | 792.1 | 768.5 | (68.3) |

## O5 — Refinancing Failure

Central mechanism: product and contract deterioration sharply reduce cash generation, credit capacity contracts, and Bloom cannot sustainably refinance the convertible notes due November 15, 2030. That date falls one day after Period 4 ends, so the restructuring/default occurs at the start of Period 5.

Pre-event receipts plus supported common recovery produce **$0.00/share after the equity floor**; unfloored value is **−$5.14/share**. Zero-new-borrowing value is also **$0.00/share**.

The estate is assumed to consume available cash and operating assets; excess cash is therefore not added separately to common equity in this outcome. Common recovery is a labeled judgment of zero.

### Pre-event operating schedule

| P | End date | MW | Product | Install | Service | Electricity | Revenue | GM | EBIT margin | EBIT | Interest | Tax | Net income | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 500 | 1,775.0 | 106.5 | 290.0 | 36.0 | 2,207.5 | 11.4% | (20.6%) | (454.3) | 42.1 | 0 | (496.4) | 165.6 |
| 2 | 2028-11-14 | 325 | 1,121.3 | 61.7 | 337.9 | 30.0 | 1,550.8 | (0.5%) | (36.5%) | (566.5) | 22.6 | 0 | (589.0) | 124.1 |
| 3 | 2029-11-14 | 175 | 586.3 | 29.3 | 366.9 | 24.0 | 1,006.4 | (12.9%) | (54.9%) | (552.2) | 15.3 | 0 | (567.6) | 85.5 |
| 4 | 2030-11-14 | 75 | 243.8 | 11.0 | 381.4 | 18.0 | 654.1 | (23.9%) | (73.9%) | (483.1) | 10.3 | 0 | (493.4) | 58.9 |
| 5–10 | 2031–2036 | — | — | — | — | — | — | — | — | — | — | — | — | — |

### Pre-event cash and balance-sheet path

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PP&E | NWC | Other IC | Invested capital | Debt | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 66.2 | 55.2 | (516.8) | (423.6) | (922.9) | (467.9) | 597.0 | 927.2 | 198.7 | 1,722.8 | 1,671.3 | (427.1) |
| 2 | 54.3 | 23.3 | (430.9) | (90.1) | (535.5) | (572.5) | 566.0 | 496.2 | 108.6 | 1,170.8 | 1,135.8 | (476.9) |
| 3 | 40.3 | 8.1 | (295.0) | (58.2) | (373.9) | (556.0) | 533.8 | 201.3 | 50.3 | 785.4 | 761.9 | (422.8) |
| 4 | 29.4 | 3.3 | (135.9) | (30.7) | (187.0) | (487.6) | 507.6 | 65.4 | 19.6 | 592.7 | 574.9 | (338.4) |
| 5–10 | — | — | — | — | — | — | — | — | — | — | — | — |

## Owner-cash-flow bridges

The policy bridge is:

`Net income attributable to common + D&A − capex − working-capital investment − other identified reinvestment + net borrowing`.

SBC is already an expense in net income and is not added back.

| Outcome and representative year | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash | Owner-cash margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1, P10 | 1,149.7 | 218.3 | (303.2) | +109.5 | +86.1 | (107.4) | 1,153.0 | 9.51% |
| O2, P10 | 234.1 | 84.4 | (103.2) | +15.1 | +23.6 | (19.3) | 234.7 | 5.00% |
| O3, P10 | 25.9 | 80.8 | (73.5) | +6.8 | +5.8 | (19.3) | 26.5 | 0.72% |
| O4, P10 | (170.8) | 76.1 | (55.8) | +0.1 | +0.3 | (20.1) | (170.1) | (6.71%) |
| O5, P1 | (496.4) | 66.2 | (55.2) | +516.8 | +423.6 | (922.9) | (467.9) | (21.20%) |

## Financing and feasibility

The policy-required `L` mechanically allocates 97.006961% of each period’s net investment to borrowing. Deinvestment causes debt repayment. Interest is charged on opening debt.

This produces peak debt of approximately $4.96 billion in O1 and $3.83 billion in O2, far above the approximately $510 million of undrawn revolver availability disclosed at September 30, 2026. The revolver’s leverage covenant is no more than 3.25 times and its interest-coverage covenant is at least 3.0 times (S3 and S5). Consequently:

- O1 and O2 require refinancing and access to capital markets beyond currently committed facilities.
- No filing establishes that lenders have committed the modeled amount.
- The forecast complies with the policy’s fixed-`L` rule, but financing feasibility is a material limitation, especially in O1.
- The zero-new-borrowing valuations show the effect of removing future borrowing and rerunning debt, interest, tax and owner cash rather than merely deleting a cash-flow line.
- Owners fund any residual shortfall at `r`, with no change in share count.

The zero-borrowing value is lower in O1 and O2 because borrowing finances positive-growth investment. It is slightly higher in O3 because new borrowing does not offset the interest burden enough to improve owners’ value.

## Terminal economics

Terminal values are computed from Period 10. Terminal-year owner cash uses the same leverage share on net investment.

| Outcome | Terminal revenue | EBIT margin | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Terminal owner cash | `g` | Reinvestment rate | RONIC from `g/reinvestment` | Balance-sheet RONIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 12,430.0 | 15.32% | 223.7 | 549.0 | 31.8 | 12.1 | 369.2 | 358.2 | 1,179.9 | 2.5% | 26.15% | 9.56% | 9.56% |
| O2 | 4,806.7 | 10.34% | 86.5 | 168.9 | 9.4 | 4.7 | 96.4 | 93.5 | 241.5 | 2.5% | 26.15% | 9.56% | 9.56% |
| O3 | 3,746.9 | 3.06% | 82.4 | 94.2 | 6.6 | 2.9 | 21.4 | 20.7 | 28.7 | 2.0% | 25.00% | 8.00% | 8.00% |
| O4 | 2,561.5 | (4.66%) | 76.8 | 58.9 | 2.0 | 0.9 | (15.0) | (14.5) | (170.0) | 1.0% | 16.67% | 6.00% | 6.00% |
| O5 | — | — | — | — | — | — | — | — | — | — | — | — | — |

O1 and O2 terminal RONIC equals `r`; O3 and O4 are below it. Therefore, no outcome assumes excess terminal returns requiring a structural moat. This is consistent with Research’s conclusion that the evidenced advantages were either time-boxed, outcome-dependent, product merit, scale results, or otherwise insufficient to support excess returns beyond Period 10.

Period 10 revenue growth is 0.85% in O1, 2.15% in O2, 3.43% in O3 and 2.46% in O4—each within two percentage points of its terminal growth rate. The terminal year completes the fade.

Holding Period 5 margin, D&A, capex, working-capital and other-reinvestment ratios constant instead of completing the fade produces:

| Outcome | Main value | Pre-fade-ratios sensitivity |
|---|---:|---:|
| O1 | 53.33 | 65.78 |
| O2 | 22.61 | 24.13 |
| O3 | 6.53 | 2.38 |
| O4 | 0.00 | 0.00 |
| O5 | 0.00 | 0.00 |

The O1 difference is large because the evidence supports a substantial mid-period margin peak but no structural moat supports capitalizing that peak indefinitely. O3’s pre-fade value is lower because its Period 5 economics are still loss-making.

## Valuation reconciliation and rate sensitivity

| Outcome | PV of explicit owner cash | PV terminal/recovery | Excess assets added | Unfloored equity value | Per-share value | Zero-new-borrow value | Value at `r−1%` | Value at `r+1%` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 Contracted Scale | 8,699.95 | 6,707.09 | 1,886.70 | 17,293.74 | 53.33 | 45.31 | 60.26 | 48.06 |
| O2 Conversion Friction | 4,071.57 | 1,372.86 | 1,886.70 | 7,331.12 | 22.61 | 20.66 | 24.19 | 21.37 |
| O3 Retrenchment | 78.12 | 152.18 | 1,886.70 | 2,117.01 | 6.53 | 6.91 | 6.63 | 6.45 |
| O4 Technology Displacement | (2,313.42) | (796.99) | 1,886.70 | (1,223.71) | 0.00 | 0.00 | 0.00 | 0.00 |
| O5 Refinancing Failure | (1,665.30) | 0 | 0 | (1,665.30) | 0.00 | 0.00 | — | — |

The equity floor binds for O4 and O5. Their reported per-share values are zero even though the reproduced unfloored values are negative.

## Limitations and unresolved model questions

- The valuation-date balance sheet is estimated from September 30 because no November 14 balance sheet exists.
- O1 and O2 require materially more borrowing than currently committed facilities establish. The model should not be read as evidence that such financing is available.
- The $2.65 billion AEP amount applies to a “substantial portion” of the option, while the later announcement identifies a 702 MW facility. Dividing one by the other is a useful price anchor but not a confirmed equipment-only price.
- Contract announcements do not disclose complete take-or-pay terms, cancellation rights, customer deposits, product/service allocation, or shipment calendars.
- The constant 324.289 million diluted count may economically overlap with convertible debt retained in debt, creating possible conservatism through double counting. The policy requires the Research diluted count and constant shares, so no adjustment was made.
- Exact current federal and jurisdictional NOLs are not disclosed. Cash-tax timing is consequently more uncertain than pretax operating income.
- Working capital and vendor advances have been exceptionally volatile; these are among the largest sources of near-term owner-cash uncertainty.
- The model treats asset-linked managed-services financing as an operating liability, consistent with the policy, but disclosure does not permit a complete asset-by-asset funded-share roll-forward.
- The default outcome’s zero common recovery is a judgment. The filings do not provide a liquidation appraisal or security-by-security recovery waterfall.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 — Built DCF for signed-contract conversion and manufacturing-scale path | O1 | 35% → 35% | Not previously modeled → $53.33 |
| M2 — Built DCF for delayed conversion, pricing pressure and margin erosion | O2 | 40% → 40% | Not previously modeled → $22.61 |
| M3 — Built DCF for solvent retrenchment around service and a smaller product operation | O3 | 15% → 15% | Not previously modeled → $6.53 |
| M4 — Built DCF for continuing-operation technology displacement; common floor binds | O4 | 7% → 7% | Not previously modeled → $0.00 |
| M5 — Modeled November 2030 refinancing failure separately from operating impairment; zero common recovery | O5 | 3% → 3% | Not previously modeled → $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Contracted Scale | 35% | $53.33 |
| O2 | Conversion Friction | 40% | $22.61 |
| O3 | Retrenchment | 15% | $6.53 |
| O4 | Technology Displacement | 7% | $0.00 |
| O5 | Refinancing Failure | 3% | $0.00 |
| **Probability-weighted scenario value** |  | **100%** | **$25.73** |