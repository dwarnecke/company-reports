**Constants —** `r = 0.0498 + 0.0441 = 0.0939` (**9.39%**): US Treasury nominal 10-year par yield **4.98% on November 10, 2026** ([Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 2026 table, November 10 row, 10-year column) plus Damodaran trailing-12-month adjusted-payout implied US ERP **4.41% on November 1, 2026** ([Current Data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied Equity Risk Premiums”); valuation date **November 11, 2026**; diluted shares **456.077478m**; excess assets **$2,522m**; `L = $10,352m debt / $12,802m invested capital = 0.808623653`; schedules are **USD millions except per-share amounts, MW, percentages, and revenue per MW**.

# IREN Limited — Model

The probability-weighted scenario value is **$29.53 per ordinary share**. The four retained values are **$76.42, $15.36, $0, and $0** for S1–S4. No probability changed.

All online sources were retrieved November 11, 2026 at approximately 11:27 CST. “Sourced” means directly reported; “derived” means reproduced arithmetic; “judgment” means a disclosed modeling choice. No market quote, consensus estimate, price target, analyst probability, desired result, or reverse DCF entered the model.

The decimal script confirms `0.1 + 0.2 = 0.3`, constructs discount factors by repeated decimal multiplication, and reproduces every schedule in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261111T163904Z-2b7b/workings/03-model-dcf.ps1).

## Primary evidence

| Ref. | Publisher, document and precise locator | Principal use |
|---|---|---|
| P1 | US Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 2026 table, November 10 row, 10-year column | 4.98% risk-free term |
| P2 | Aswath Damodaran, [Current Data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 “Implied Equity Risk Premiums” entry, trailing-12-month adjusted payout | 4.41% ERP |
| P3 | IREN, [Q1 FY2027 Form 10-Q](https://irisenergy.gcs-web.com/node/12706/xbrl-viewer), cover page; statements of operations, balance sheet and cash flows; Notes 3, 11, 13, 15, 19, 24 and 25; [SEC accession index](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/0001878848-26-000066-index.htm) | Latest financial position, segment results, contracts, debt, commitments and share count |
| P4 | IREN, [“Q1 FY27 Results”](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm), pp. 1–3 and assumptions 3–12 | More than $4bn ARR/0.3 GW target, 0.8 GW target, $15bn remaining FY2027 capex and contract pricing |
| P5 | IREN, [2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm), Business and Risk Factors pp. 13–17 and 31–66; financial statements pp. F-6–F-10; Notes 6–8 and debt/contractual-obligation disclosures | History, useful lives, SBC, taxes, contract risks and financing |
| P6 | IREN, [FY2026 Results](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000051/irenreportsfy26results.htm), pp. 1–3 | 6% Microsoft financing; approximately 9% non-investment-grade financing; prepayment coverage |
| P7 | IREN, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1878848/000187884825000063/iren-20250630.htm), statements and Notes 6 and 24; [2024 Form 20-F](https://www.sec.gov/Archives/edgar/data/1878848/000162828024038677/iren-20240630.htm), pp. 95–102 and F-48 | Five-year operating, capex, working-capital and SBC history |

## Opening capital, financing and mechanics

The latest filed balance sheet is September 30, 2026:

| Opening item | Amount | Status and derivation |
|---|---:|---|
| Total assets | 20,613 | Sourced, P3 |
| Less excess unrestricted cash | (2,522) | Derived: $3,522 cash less $1,000 minimum operating balance |
| Less operating liabilities | (5,289) | Derived: AP/accruals $2,583 + deferred revenue $2,544 + other, tax and operating-lease liabilities $162 |
| Invested capital | **12,802** | Derived |
| Debt principal | 10,041 | Sourced, P3 Note 19 |
| Finance leases | 311 | Sourced, P3 |
| Debt used in `L` | **10,352** | Derived |
| `L` | **80.8623653%** | Derived: $10,352 / $12,802 |
| Net PP&E | 12,344 | Sourced |
| Operating NWC | (4,185) | Derived; deferred revenue and payables make it negative |
| Other operating assets | 4,643 | Derived residual; includes the $1,000 operating cash minimum, restricted cash, intangibles, goodwill and financing-related assets |
| Common invested capital | **2,450** | Derived: invested capital less debt |

The $2.522bn excess-cash amount is added once to equity value and earns no forecast income. Restricted cash and capped-call/interest-swap assets are not separately added.

Customer prepayments are operating liabilities in NWC, not debt. Net borrowing each year is:

```text
L × (capex − D&A + working-capital investment + other identified reinvestment)
```

S1–S3 use the common `L`. S4 uses `L` only before the creditor event; financing supplied at or after creditor control belongs to the reorganized structure and is not a receipt to existing common holders.

Operating cash remains at the $1bn minimum. Forecast owner-cash surpluses are treated as distributions and shortfalls as owner funding at `r`, so cash is not accumulated a second time and the share count remains fixed.

### Post-balance-sheet interval

The October 30 share count and outstanding RSUs update diluted shares to the valuation date, but the filing does not provide a complete October 1–November 11 cash-flow bridge. Accordingly:

- the September 30 capital structure is the opening proxy;
- no October 1–November 11 operating receipt or expenditure is discounted as a future flow;
- P1 begins November 12, 2026;
- unquantified cash generated or spent during the 42-day gap is omitted from both opening excess cash and future cash flow.

This is a limitation because construction spending and financing activity were substantial.

## Historical anchors

| FY | Operating margin | D&A/revenue | Cash capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2022 | 0.5% | 13.1% | 498.4% | (10.7%) | 23.5% |
| 2023 | (208.2%) | 40.6% | 153.7% | (10.3%) | 19.0% |
| 2024 | (14.5%) | 27.0% | 256.4% | (5.6%) | 12.6% |
| 2025 | 3.5% | 36.2% | 274.0% | 1.5% | 8.5% |
| 2026 | (148.0%) | 59.1% | 628.1% | (259.2%) | 29.0% |

These sourced and derived ratios come from P5 and P7. They are construction-cycle figures, not steady-state ratios. Q1 FY2027 AI cash gross margin was 86%, but excluded D&A and site-level costs; SG&A plus R&D was $224m and SBC was $106m on $228m revenue. The model therefore uses substantially lower EBITDA margins after SBC.

## Assumption register

| ID | Definition and units | Values and outcomes | Evidence, treatment and uncertainty |
|---|---|---|---|
| A1 | Equity hurdle | 9.39%, all outcomes and periods | P1 + P2; sourced terms and derived sum |
| A2 | Diluted shares | 456.077478m, held constant | 424.357381m ordinary shares at October 30 plus 31.720097m RSUs; sourced/derived from P3. Options, convertibles and NVIDIA rights remain excluded under the research-stage convention |
| A3 | AI revenue | Average accepted IT-MW × annual revenue per MW | Outcome-specific schedules below | P3–P4 support 93 operating MW, $1bn ARR, >$4bn/0.3 GW and recent $22m/MW five-year pricing. Exact paths are judgments |
| A4 | Bitcoin revenue | $15m in P1, zero thereafter | All outcomes | Q1 revenue was $28m and management expected the exit to be substantially complete by December 2026; P4 |
| A5 | EBITDA margin | After SBC, before D&A and interest | S1 38%→39%; S2 38%→42%; S3 30%→26%; S4 20% then (10%) | Judgment bounded below the reported 86% AI cash gross margin because site costs, SG&A, R&D and SBC remain included |
| A6 | SBC | Expense within EBITDA; no addback | S1 10%→2%; S2 11%→3%; S3 13%→6%; S4 15% | Q1 SBC/revenue was 46.5%; FY2022–FY2026 history ranged 8.5%–29.0%. Fade is a judgment |
| A7 | Capex | Cash PP&E expenditure | Exact annual schedules below | $15bn remained in FY2027; company illustration used approximately $60m/IT-MW, including $40m GPUs and $20m data centers; P4 |
| A8 | D&A | Vintage straight line with half-year convention | Opening estate schedule totals $11.1bn; new capex composite life seven years in S1/S2 and six years in S3/S4 | Filed lives are five years for HPC hardware, four for mining equipment and 20 for buildings; composite mix is undisclosed, making seven/six years a judgment |
| A9 | NWC | Operating asset less operating liability balance | S1 `(6.0)-(0.7)bn`; S2 `(5.5)-(0.25)bn`; S3 `(5.0)-(0.075)bn`; S4 reversal at event | Opening deferred revenue was $2.544bn; recent GPU prepayments covered 45%–90%, but model balances include the already received opening advances |
| A10 | Other reinvestment | Deposits, intangibles and non-PP&E operating investment | S1 $0.8bn→$0.1bn; S2 $0.5bn→$0.05bn; S3 $0.4bn→$0.04bn; S4 $0.3bn/$0.05bn | TTM amount was $540m. Future amounts are judgments |
| A11 | Interest | Opening debt × outcome rate | S1 2.5%→5%; S2 2.5%→5.5%; S3 3%→7%; S4 3% then 10% | Filed instruments ranged from 0.37%–1.18% convertibles to 7.09% private notes and 10.38%–10.70% GPU facilities; P3 Note 19 |
| A12 | Taxes | Cash/normalized tax on positive pretax income | S1 0%→25%; S2 0%→23%; S3 0%→18%; S4 0% | Judgment reflecting losses, valuation allowances and multiple jurisdictions; no tax benefit is recognized on losses |
| A13 | Terminal growth / return | Growth and return on new capital | S1 2.5%/9.39%; S2 1.5%/7.5%; S3 0%/n.m.; S4 none | No structural moat supports returns above `r` after current contracts and funding advantages expire |
| A14 | S4 common recovery | Recovery after creditor control | Zero | Judgment. Debt and commitments exceed the modeled common asset cushion; no primary evidence supports a positive recovery |

## Period 1 construction

P1 covers November 12, 2026 through November 11, 2027. The four intervals total exactly 365 days.

| Interval | Days | S1 MW / $m per MW / AI revenue | S2 MW / $m per MW / AI revenue | S3 MW / $m per MW / AI revenue | S4 MW / $m per MW / AI revenue |
|---|---:|---:|---:|---:|---:|
| Rest of current quarter | 50 | 100 / 10.0 / 136.986 | 100 / 10.0 / 136.986 | 95 / 9.0 / 117.123 | 90 / 9.0 / 110.959 |
| Jan.–Mar. 2027 | 90 | 200 / 13.0 / 641.096 | 180 / 13.0 / 576.986 | 150 / 11.0 / 406.849 | 130 / 10.0 / 320.548 |
| Apr.–Jun. 2027 | 91 | 300 / 14.0 / 1,047.123 | 260 / 13.5 / 875.096 | 220 / 11.0 / 603.342 | 170 / 10.0 / 423.836 |
| Jul. 1–Nov. 11, 2027 | 134 | 500 / 14.5 / 2,661.644 | 400 / 13.5 / 1,982.466 | 300 / 11.5 / 1,266.575 | 180 / 9.0 / 594.740 |
| **P1 AI revenue** | **365** | **4,486.849** | **3,571.534** | **2,393.889** | **1,450.082** |
| Bitcoin revenue |  | 15 | 15 | 15 | 15 |
| **P1 total revenue** |  | **4,501.849** | **3,586.534** | **2,408.889** | **1,465.082** |

### P1 comparison

“Margin” is modeled EBITDA after SBC. The latest-quarter run-rate margin is approximately `(operating loss + D&A) / revenue`, excluding identified nonoperating finance/fair-value items.

| Line | Company guidance | Latest-quarter annualized run rate | Signed contract/management target | S1 P1 | S2 P1 | S3 P1 | S4 P1 |
|---|---|---:|---|---:|---:|---:|---:|
| Revenue | No GAAP revenue guidance | 912 | >$4bn contracted ARR supported by 0.3 GW; 0.8 GW target by year-end 2027 | 4,501.8 | 3,586.5 | 2,408.9 | 1,465.1 |
| EBITDA margin after SBC | None | Approximately (17.5%) | 86% AI cash gross margin is not comparable | 38% | 38% | 30% | 20% |
| Capex | Approximately $15bn remaining FY2027 | 19,556 | $9bn cash/committed/prepaid; $6bn targeted | 18,000 | 14,000 | 8,000 | 7,000 |
| D&A | None | 592 | No D&A target | 1,286.5 | 1,000.8 | 667.5 | 584.1 |
| Tax expense | None | Approximately 8 | No tax target | 0 | 0 | 0 | 0 |

The large deviations are intentional and outcome-specific:

- P1 revenue exceeds the $912m run rate because contracted capacity is scheduled to commission in January/February and additional capacity is targeted by year-end 2027. S1 exceeds the $4bn ARR target because P1 also contains 134 days after FY2027 and moves toward the separate 0.8 GW target.
- S2 revenue is below the $4bn ARR amount because commissioning and recognized GAAP revenue lag ARR. S3 and S4 reflect disrupted delivery.
- S1’s $18bn capex is 20% above the $15bn FY2027 amount because P1 includes 134 days of FY2028. S2 stays near guidance; S3/S4 pace or halt uncommitted construction.
- D&A rises above the Q1 run rate when large GPU/data-center cohorts enter service. S4 remains near the run rate because little additional capacity is accepted.
- The margin improvement comes from spreading corporate costs across multi-billion-dollar revenue. It remains far below the reported cash gross margin.
- All P1 tax is zero because the operating paths begin with losses or available tax attributes.

# S1 — Repeatable scale

S1 reaches 1.8 GW by P5 and retains 1.65 GW through P10. Revenue per IT-MW peaks at $18m, then fades to $16.45m. P1–P5 cumulative owner-cash margin is **8.12%**; P6–P10 is **10.47%**.

**Value: $76.42/share; value with net borrowing set to zero: $44.16/share.**

### Revenue and income

| P | End date | Avg MW | $m/MW | AI rev. | BTC rev. | Revenue | EBITDA % | EBITDA | SBC | D&A | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 321.4 | 13.96 | 4,486.8 | 15.0 | 4,501.8 | 38% | 1,710.7 | 450.2 | 1,286.5 | 258.8 | 0.0 | 165.4 |
| 2 | 2028-11-11 | 900 | 16.00 | 14,400 | — | 14,400 | 43% | 6,192.0 | 864.0 | 3,430.0 | 749.0 | 100.7 | 1,912.4 |
| 3 | 2029-11-11 | 1,250 | 18.00 | 22,500 | — | 22,500 | 46% | 10,350.0 | 900.0 | 4,858.7 | 1,112.0 | 525.5 | 3,853.8 |
| 4 | 2030-11-11 | 1,500 | 18.00 | 27,000 | — | 27,000 | 46% | 12,420.0 | 810.0 | 5,858.7 | 1,399.1 | 929.2 | 4,233.0 |
| 5 | 2031-11-11 | 1,700 | 17.00 | 28,900 | — | 28,900 | 44% | 12,716.0 | 722.5 | 6,644.4 | 1,638.3 | 975.3 | 3,458.0 |
| 6 | 2032-11-11 | 1,750 | 16.00 | 28,000 | — | 28,000 | 44% | 12,320.0 | 616.0 | 7,322.7 | 1,726.8 | 784.9 | 2,485.6 |
| 7 | 2033-11-11 | 1,700 | 16.00 | 27,200 | — | 27,200 | 43% | 11,696.0 | 544.0 | 7,929.7 | 1,659.1 | 526.8 | 1,580.4 |
| 8 | 2034-11-11 | 1,650 | 16.00 | 26,400 | — | 26,400 | 42% | 11,088.0 | 528.0 | 7,186.5 | 1,544.7 | 589.2 | 1,767.6 |
| 9 | 2035-11-11 | 1,650 | 16.20 | 26,730 | — | 26,730 | 40% | 10,692.0 | 534.6 | 5,536.3 | 1,424.0 | 932.9 | 2,798.8 |
| 10 | 2036-11-11 | 1,650 | 16.45 | 27,142.5 | — | 27,142.5 | 39% | 10,585.6 | 542.9 | 4,564.7 | 1,345.7 | 1,168.8 | 3,506.4 |

### Owner cash and operating balance sheet

`WC investment` is positive when cash is invested and negative when customer/payable funding supplies cash.

| P | Net income | D&A | Capex | WC investment | Other reinv. | Net borrowing | Owner cash | Margin | NWC | PP&E | Other op. assets | Invested capital | Debt | Common IC | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 165.4 | 1,286.5 | 18,000 | (1,815) | 800 | 12,694.2 | (2,838.9) | (63.1%) | (6,000) | 29,057.5 | 5,443 | 28,500.5 | 23,046.2 | 5,454.3 | 1.093900 | (2,595.2) |
| 2 | 1,912.4 | 3,430.0 | 12,000 | (1,000) | 600 | 6,606.5 | 348.8 | 2.4% | (7,000) | 37,627.5 | 6,043 | 36,670.5 | 29,652.6 | 7,017.9 | 1.196617 | 291.5 |
| 3 | 3,853.8 | 4,858.7 | 8,000 | 500 | 400 | 3,267.9 | 3,080.4 | 13.7% | (6,500) | 40,768.8 | 6,443 | 40,711.8 | 32,920.5 | 7,791.3 | 1.308980 | 2,353.3 |
| 4 | 4,233.0 | 5,858.7 | 6,000 | 1,500 | 300 | 1,569.7 | 3,861.4 | 14.3% | (5,000) | 40,910.0 | 6,743 | 42,653.0 | 34,490.2 | 8,162.8 | 1.431893 | 2,696.7 |
| 5 | 3,458.0 | 6,644.4 | 5,000 | 1,500 | 200 | 45.0 | 3,447.4 | 11.9% | (3,500) | 39,265.7 | 6,943 | 42,708.7 | 34,535.2 | 8,173.4 | 1.566347 | 2,200.9 |
| 6 | 2,485.6 | 7,322.7 | 4,500 | 1,000 | 150 | (1,352.6) | 2,805.7 | 10.0% | (2,500) | 36,442.9 | 7,093 | 41,035.9 | 33,182.6 | 7,853.3 | 1.713428 | 1,637.5 |
| 7 | 1,580.4 | 7,929.7 | 4,000 | 1,000 | 100 | (2,288.1) | 2,121.9 | 7.8% | (1,500) | 32,513.3 | 7,193 | 38,206.3 | 30,894.5 | 7,311.8 | 1.874318 | 1,132.1 |
| 8 | 1,767.6 | 7,186.5 | 3,600 | 500 | 100 | (2,415.0) | 2,339.1 | 8.9% | (1,000) | 28,926.8 | 7,293 | 35,219.8 | 28,479.5 | 6,740.2 | 2.050317 | 1,140.9 |
| 9 | 2,798.8 | 5,536.3 | 3,300 | 200 | 100 | (1,565.7) | 3,169.3 | 11.9% | (800) | 26,690.4 | 7,393 | 33,283.4 | 26,913.8 | 6,369.7 | 2.242842 | 1,413.1 |
| 10 | 3,506.4 | 4,564.7 | 3,100 | 100 | 100 | (1,022.7) | 3,748.4 | 13.8% | (700) | 25,225.8 | 7,493 | 32,018.8 | 25,891.1 | 6,127.6 | 2.453444 | 1,527.8 |

### Partition tests

| P | Creditor event | Unreplaced reset | End MW | Post-valuation MW | Customer groups | ≥1GW by P5 | ≥0.4GW/2 groups | P6–P10 ≥0.8GW count | Retention pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 750 | 300 | 2 | 0 | 0 | 0 | 0 |
| 2 | 0 | 0 | 1,100 | 650 | 3 | 0 | 0 | 0 | 0 |
| 3 | 0 | 0 | 1,400 | 950 | 3 | 0 | 0 | 0 | 0 |
| 4 | 0 | 0 | 1,600 | 1,150 | 4 | 0 | 0 | 0 | 0 |
| 5 | 0 | 0 | 1,800 | 1,350 | 4 | 1 | 1 | 0 | 0 |
| 6 | 0 | 0 | 1,750 | 1,300 | 4 | 1 | 1 | 1 | 0 |
| 7 | 0 | 0 | 1,700 | 1,200 | 4 | 1 | 1 | 2 | 0 |
| 8 | 0 | 0 | 1,650 | 1,100 | 4 | 1 | 1 | 3 | 0 |
| 9 | 0 | 0 | 1,650 | 1,000 | 4 | 1 | 1 | 4 | 0 |
| 10 | 0 | 0 | 1,650 | 900 | 4 | 1 | 1 | 5 | 1 |

# S2 — Finite buildout

S2 peaks at 750 MW and stabilizes at 600 MW—large enough to produce cash but below every S1 scale and retention threshold. Revenue per MW settles at $13m. P1–P5 cumulative owner-cash margin is **1.72%**; P6–P10 is **(0.81%)**.

**Value: $15.36/share; value with net borrowing set to zero: $4.04/share.**

### Revenue and income

| P | End date | Avg MW | $m/MW | AI rev. | BTC rev. | Revenue | EBITDA % | EBITDA | SBC | D&A | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 269.8 | 13.24 | 3,571.5 | 15.0 | 3,586.5 | 38% | 1,362.9 | 394.5 | 1,000.8 | 258.8 | 0.0 | 103.3 |
| 2 | 2028-11-11 | 625 | 15.00 | 9,375 | — | 9,375 | 48% | 4,500.0 | 656.3 | 2,287.1 | 707.2 | 0.0 | 1,505.7 |
| 3 | 2029-11-11 | 725 | 15.00 | 10,875 | — | 10,875 | 50% | 5,437.5 | 543.8 | 2,715.9 | 927.9 | 179.4 | 1,614.4 |
| 4 | 2030-11-11 | 725 | 14.00 | 10,150 | — | 10,150 | 48% | 4,872.0 | 406.0 | 2,965.9 | 1,055.6 | 127.6 | 722.9 |
| 5 | 2031-11-11 | 675 | 13.00 | 8,775 | — | 8,775 | 44% | 3,861.0 | 307.1 | 3,180.1 | 1,118.6 | 0.0 | (437.7) |
| 6 | 2032-11-11 | 625 | 13.00 | 8,125 | — | 8,125 | 43% | 3,493.8 | 243.8 | 3,379.9 | 1,158.4 | 0.0 | (1,044.5) |
| 7 | 2033-11-11 | 600 | 13.00 | 7,800 | — | 7,800 | 42% | 3,276.0 | 234.0 | 3,544.0 | 1,160.2 | 0.0 | (1,428.2) |
| 8 | 2034-11-11 | 600 | 13.00 | 7,800 | — | 7,800 | 42% | 3,276.0 | 234.0 | 2,672.2 | 1,067.5 | 0.0 | (463.8) |
| 9 | 2035-11-11 | 600 | 13.00 | 7,800 | — | 7,800 | 42% | 3,276.0 | 234.0 | 1,493.5 | 995.4 | 181.0 | 606.1 |
| 10 | 2036-11-11 | 600 | 13.00 | 7,800 | — | 7,800 | 42% | 3,276.0 | 234.0 | 1,164.7 | 966.8 | 263.2 | 881.3 |

### Owner cash and operating balance sheet

| P | Net income | D&A | Capex | WC investment | Other reinv. | Net borrowing | Owner cash | Margin | NWC | PP&E | Other op. assets | Invested capital | Debt | Common IC | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 103.3 | 1,000.8 | 14,000 | (1,315) | 500 | 9,852.4 | (2,228.5) | (62.1%) | (5,500) | 25,343.2 | 5,143 | 24,986.2 | 20,204.4 | 4,781.8 | 1.093900 | (2,037.2) |
| 2 | 1,505.7 | 2,287.1 | 4,000 | 0 | 300 | 1,627.7 | 1,120.5 | 12.0% | (5,500) | 27,056.1 | 5,443 | 26,999.1 | 21,832.1 | 5,167.0 | 1.196617 | 936.4 |
| 3 | 1,614.4 | 2,715.9 | 2,000 | 1,000 | 200 | 391.5 | 1,521.7 | 14.0% | (4,500) | 26,340.2 | 5,643 | 27,483.2 | 22,223.6 | 5,259.6 | 1.308980 | 1,162.5 |
| 4 | 722.9 | 2,965.9 | 1,500 | 1,500 | 150 | 148.9 | 687.7 | 6.8% | (3,000) | 24,874.3 | 5,793 | 27,667.3 | 22,372.4 | 5,294.9 | 1.431893 | 480.3 |
| 5 | (437.7) | 3,180.1 | 1,500 | 1,200 | 100 | (307.3) | (365.0) | (4.2%) | (1,800) | 23,194.2 | 5,893 | 27,287.2 | 22,065.1 | 5,222.1 | 1.566347 | (233.0) |
| 6 | (1,044.5) | 3,379.9 | 1,300 | 800 | 80 | (970.2) | (814.9) | (10.0%) | (1,000) | 21,114.4 | 5,973 | 26,087.4 | 21,094.9 | 4,992.5 | 1.713428 | (475.6) |
| 7 | (1,428.2) | 3,544.0 | 1,000 | 400 | 60 | (1,685.1) | (1,029.4) | (13.2%) | (600) | 18,570.4 | 6,033 | 24,003.4 | 19,409.7 | 4,593.7 | 1.874318 | (549.2) |
| 8 | (463.8) | 2,672.2 | 800 | 200 | 50 | (1,311.8) | (153.3) | (2.0%) | (400) | 16,698.2 | 6,083 | 22,381.2 | 18,098.0 | 4,283.2 | 2.050317 | (74.8) |
| 9 | 606.1 | 1,493.5 | 700 | 100 | 50 | (520.3) | 729.3 | 9.3% | (300) | 15,904.7 | 6,133 | 21,737.7 | 17,577.6 | 4,160.1 | 2.242842 | 325.1 |
| 10 | 881.3 | 1,164.7 | 700 | 50 | 50 | (294.9) | 951.1 | 12.2% | (250) | 15,440.0 | 6,183 | 21,373.0 | 17,282.7 | 4,090.3 | 2.453444 | 387.7 |

The annual owner-cash margin is lumpy because the policy forces debt repayment as depreciating cohorts reduce net investment. The five-year cumulative margins remain inside the Weigh-stage ranges.

### Partition tests

| P | Creditor event | Unreplaced reset | End MW | Post-valuation MW | Groups | ≥1GW by P5 | ≥0.4GW/2 groups | ≥0.8GW count | Retention pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 550 | 150 | 2 | 0 | 0 | 0 | 0 |
| 2 | 0 | 0 | 700 | 300 | 2 | 0 | 0 | 0 | 0 |
| 3 | 0 | 0 | 750 | 350 | 2 | 0 | 0 | 0 | 0 |
| 4 | 0 | 0 | 700 | 300 | 2 | 0 | 0 | 0 | 0 |
| 5 | 0 | 0 | 650 | 250 | 2 | 0 | 0 | 0 | 0 |
| 6 | 0 | 0 | 600 | 200 | 2 | 0 | 0 | 0 | 0 |
| 7 | 0 | 0 | 600 | 200 | 2 | 0 | 0 | 0 | 0 |
| 8 | 0 | 0 | 600 | 200 | 2 | 0 | 0 | 0 | 0 |
| 9 | 0 | 0 | 600 | 200 | 2 | 0 | 0 | 0 | 0 |
| 10 | 0 | 0 | 600 | 200 | 2 | 0 | 0 | 0 | 0 |

# S3 — Contract reset

S3 delivers some capacity before a P2 material reset, including a modeled $3bn AI PP&E write-down. The loss is excluded from normalized net income but reduces the operating balance sheet. Reversal of customer funding, constrained revenue and refinancing cost make the detailed owner-cash result materially worse than the preliminary Weigh-stage guardrail: P1–P5 cumulative owner-cash margin is **(62.32%)**, not `(15%)–0%`. This is a reproduced model finding; the outcome and its 20% probability are retained.

**Unfloored value: $(29.01)/share; reported value after the common-equity floor: $0. Value with net borrowing set to zero: $0.**

### Revenue and income

| P | End date | Avg MW | $m/MW | Revenue | EBITDA % | EBITDA | SBC | D&A | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 215 | 11.14 | 2,408.9 | 30% | 722.7 | 313.2 | 667.5 | 310.6 | 0 | (255.4) |
| 2 | 2028-11-11 | 375 | 11.00 | 4,125.0 | 35% | 1,443.8 | 412.5 | 1,418.1 | 717.6 | 0 | (691.9) |
| 3 | 2029-11-11 | 225 | 9.00 | 2,025.0 | 20% | 405.0 | 182.3 | 1,543.3 | 931.8 | 0 | (2,070.1) |
| 4 | 2030-11-11 | 250 | 9.00 | 2,250.0 | 25% | 562.5 | 180.0 | 1,651.6 | 1,067.8 | 0 | (2,156.9) |
| 5 | 2031-11-11 | 325 | 10.00 | 3,250.0 | 32% | 1,040.0 | 227.5 | 1,801.5 | 1,154.1 | 0 | (1,915.6) |
| 6 | 2032-11-11 | 350 | 10.00 | 3,500.0 | 34% | 1,190.0 | 210.0 | 1,959.6 | 1,219.0 | 0 | (1,988.6) |
| 7 | 2033-11-11 | 325 | 9.50 | 3,087.5 | 30% | 926.3 | 185.3 | 1,426.1 | 1,173.1 | 0 | (1,673.0) |
| 8 | 2034-11-11 | 275 | 9.50 | 2,612.5 | 27% | 705.4 | 156.8 | 784.1 | 1,140.0 | 0 | (1,218.7) |
| 9 | 2035-11-11 | 225 | 9.50 | 2,137.5 | 26% | 555.8 | 128.3 | 750.6 | 1,134.6 | 0 | (1,329.5) |
| 10 | 2036-11-11 | 225 | 9.64 | 2,169.0 | 26% | 563.9 | 130.1 | 725.4 | 1,125.5 | 0 | (1,287.0) |

### Owner cash and operating balance sheet

| P | Net income | D&A | Capex | WC investment | Other reinv. | Net borrowing | Owner cash | Margin | NWC | PP&E | Other assets | Invested capital | Debt | Common IC | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (255.4) | 667.5 | 8,000 | (815) | 400 | 5,593.7 | (1,579.2) | (65.6%) | (5,000) | 19,676.5 | 5,043 | 19,719.5 | 15,945.7 | 3,773.9 | 1.093900 | (1,443.7) |
| 2 | (691.9) | 1,418.1 | 1,000 | 1,500 | 150 | 996.2 | (927.6) | (22.5%) | (3,500) | 16,258.5 | 5,193 | 17,951.5 | 16,941.9 | 1,009.6 | 1.196617 | (775.2) |
| 3 | (2,070.1) | 1,543.3 | 500 | 2,000 | 100 | 854.5 | (2,272.3) | (112.2%) | (1,500) | 15,215.2 | 5,293 | 19,008.2 | 17,796.4 | 1,211.8 | 1.308980 | (1,735.9) |
| 4 | (2,156.9) | 1,651.6 | 800 | 700 | 100 | (41.7) | (2,147.0) | (95.4%) | (800) | 14,363.6 | 5,393 | 18,956.6 | 17,754.6 | 1,202.0 | 1.431893 | (1,499.4) |
| 5 | (1,915.6) | 1,801.5 | 1,000 | 300 | 80 | (340.8) | (1,834.9) | (56.5%) | (500) | 13,562.1 | 5,473 | 18,535.1 | 17,413.8 | 1,121.3 | 1.566347 | (1,171.4) |
| 6 | (1,988.6) | 1,959.6 | 900 | 200 | 50 | (654.7) | (1,833.7) | (52.4%) | (300) | 12,502.5 | 5,523 | 17,725.5 | 16,759.1 | 966.4 | 1.713428 | (1,070.2) |
| 7 | (1,673.0) | 1,426.1 | 700 | 100 | 40 | (473.9) | (1,560.8) | (50.6%) | (200) | 11,776.4 | 5,563 | 17,139.4 | 16,285.2 | 854.2 | 1.874318 | (832.7) |
| 8 | (1,218.7) | 784.1 | 600 | 50 | 40 | (76.1) | (1,200.7) | (46.0%) | (150) | 11,592.2 | 5,603 | 17,045.2 | 16,209.0 | 836.2 | 2.050317 | (585.6) |
| 9 | (1,329.5) | 750.6 | 500 | 50 | 40 | (129.9) | (1,298.7) | (60.8%) | (100) | 11,341.6 | 5,643 | 16,884.6 | 16,079.2 | 805.4 | 2.242842 | (579.1) |
| 10 | (1,287.0) | 725.4 | 500 | 25 | 40 | (129.7) | (1,256.3) | (57.9%) | (75) | 11,116.2 | 5,683 | 16,724.2 | 15,949.5 | 774.8 | 2.453444 | (512.1) |

### Partition tests

| P | Creditor event | Unreplaced reset | End MW | Post-valuation MW | Groups | Scale pass | New-contract pass | Retention count/pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 500 | 100 | 2 | 0 | 0 | 0 / 0 |
| 2 | 0 | 1 | 250 | 150 | 2 | 0 | 0 | 0 / 0 |
| 3 | 0 | 1 | 200 | 50 | 1 | 0 | 0 | 0 / 0 |
| 4 | 0 | 1 | 300 | 100 | 1 | 0 | 0 | 0 / 0 |
| 5 | 0 | 1 | 350 | 150 | 2 | 0 | 0 | 0 / 0 |
| 6 | 0 | 1 | 350 | 150 | 2 | 0 | 0 | 0 / 0 |
| 7 | 0 | 1 | 300 | 100 | 2 | 0 | 0 | 0 / 0 |
| 8 | 0 | 1 | 250 | 75 | 2 | 0 | 0 | 0 / 0 |
| 9 | 0 | 1 | 225 | 50 | 2 | 0 | 0 | 0 / 0 |
| 10 | 0 | 1 | 225 | 50 | 2 | 0 | 0 | 0 / 0 |

# S4 — Creditor control

S4 reaches a creditor-control event in P2. Only P1–P2 receipts are valued. Later accounting flows and assets belong to the reorganized capital structure. The model includes a $6bn P2 PP&E write-down and zero common recovery.

**Unfloored value: $(9.51)/share; reported value: $0. Value with net borrowing set to zero: $0.**

### Pre-event schedule

| P | End date | Avg MW | $m/MW | Revenue | EBITDA % | EBITDA | SBC | D&A | Interest | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 152.8 | 9.49 | 1,465.1 | 20% | 293.0 | 219.8 | 584.1 | 310.6 | (601.7) |
| 2 | 2028-11-11 | 250.0 | 10.00 | 2,500.0 | (10%) | (250.0) | 375.0 | 1,209.7 | 1,512.4 | (2,972.1) |

| P | Net income | D&A | Capex | WC investment | Other reinv. | Net borrowing | Owner cash | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (601.7) | 584.1 | 7,000 | (815) | 300 | 4,771.6 | (1,731.0) | 1.093900 | (1,582.4) |
| 2 | (2,972.1) | 1,209.7 | 500 | 4,000 | 50 | 0 | (6,312.4) | 1.196617 | (5,275.2) |

### Partition tests

| P | Creditor event | Unreplaced reset | End MW | Post-valuation MW | Groups | Scale pass | New-contract pass | Retention pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 400 | 50 | 1 | 0 | 0 | 0 |
| 2 | 1 | 1 | 100 | 0 | 1 | 0 | 0 | 0 |
| 3 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 4 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 5 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 6 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 7 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 8 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 9 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 10 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

S4 also satisfies the S3 reset condition from P2, but the ordered partition assigns it to S4 because creditor control is tested first. No other forecast satisfies another outcome’s complete tests.

## Terminal economics

Terminal cash is computed from P10, not an exit multiple.

| Outcome | Terminal revenue | EBITDA margin | D&A | Capex | WC inv. | Net income | Net investment | Net borrowing | Owner cash | `g` | Reinvestment rate | `g/reinvestment` | Balance-sheet incremental return | Comparison with `r` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| S1 | 27,821.1 | 39% | 4,678.8 | 5,670.1 | (17.5) | 3,657.6 | 973.8 | 787.4 | 3,471.3 | 2.5% | 26.62% | 9.39% | 9.39% | Equal to `r`; no excess terminal return |
| S2 | 7,917.0 | 42% | 1,182.2 | 1,369.5 | (3.8) | 918.2 | 183.6 | 148.5 | 883.0 | 1.5% | 20.00% | 7.50% | 7.50% | Below `r` |
| S3 | 2,169.0 | 26% | 725.4 | 725.4 | 0 | (1,277.9) | 0 | 0 | (1,277.9) | 0% | 0% | n.m. | n.m. | No growth or positive new-capital return |
| S4 | — | — | — | — | — | — | — | — | — | — | — | — | — | No terminal common business |

S1’s named moats—current customer contracts, contract-backed funding and energized sites—were classified as time-boxed. Consequently its terminal return is capped at `r`, not above it. S2’s terminal return is below `r`; S3 has no terminal growth. No terminal result relies on a structural moat that research did not identify.

P10 revenue growth is 1.5% in S1 against 2.5% terminal growth, 0% in S2 against 1.5%, and 1.47% in S3 against zero. Each is within approximately two percentage points of terminal growth.

## Valuation and sensitivities

| Outcome | PV P1–P10 or pre-event cash | PV terminal | Excess assets | Unfloored equity | Unfloored/share | Reported/share | No-net-borrowing/share | `r−100bp` | `r+100bp` | P7 ratios held in terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| S1 | 11,798.5 | 20,535.0 | 2,522 | 34,855.5 | 76.42 | **76.42** | 44.16 | 90.83 | 65.72 | 63.47 |
| S2 | (77.8) | 4,561.7 | 2,522 | 7,005.9 | 15.36 | **15.36** | 4.04 | 17.99 | 13.40 | 0.00 |
| S3 | (10,205.3) | (5,547.1) | 2,522 | (13,230.4) | (29.01) | **0.00** | 0.00 | 0.00 | 0.00 | 0.00 |
| S4 | (6,857.5) | 0 | 2,522 | (4,335.5) | (9.51) | **0.00** | 0.00 | 0.00 | 0.00 | 0.00 |
| **Probability weighted** |  |  |  |  |  | **29.53** | **14.98** | **34.99** | **25.48** | **19.04** |

The P7-ratio sensitivity applies P7 EBITDA, D&A, capex, working-capital and other-reinvestment ratios to terminal revenue instead of the faded P10/terminal ratios. S2 falls to zero because P7’s depreciation and reinvestment burden produces negative terminal owner cash.

The no-net-borrowing sensitivity changes only net borrowing. It retains opening debt, interest, operating assumptions and the terminal business. It is therefore a financing diagnostic rather than a separate outcome.

## Limitations and unresolved model questions

- Segment D&A, maintenance capex, site-level contribution and GPU-refresh spending remain undisclosed. Composite lives and capex allocation are judgments.
- Revenue per MW is supported by current ARR and contracts, but recognized revenue can be lower because of acceptance timing, service credits and lease/ASC 606 accounting.
- No complete cash bridge exists from September 30 to November 11.
- The fixed diluted share count follows the required convention but does not model outcome-specific conversion, option exercise, capped-call settlement or NVIDIA’s contingent purchase rights.
- The model assumes lenders supply the opening `L` share in S1–S3. Actual project facilities are contract- and asset-specific and may not fund data-center shells or replacement hardware at the same share.
- S3’s zero value does not mean a formal default. It means the present value of owner funding exceeds excess assets while creditors remain paid; S4 separately captures creditor control.
- S1 and S2 terminal values remain sensitive to renewal economics after the current five-year contracts expire.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 — First complete DCF for repeatable financed scale | S1 | 30% → 30% | Not modeled → **$76.42** |
| M2 — First complete DCF for a subscale but continuing 600 MW business | S2 | 43% → 43% | Not modeled → **$15.36** |
| M3 — Full financing, customer-funding reversal and depreciation bridge makes the solvent reset worth less than zero before the equity floor | S3 | 20% → 20% | Not modeled → **$0**, unfloored $(29.01) |
| M4 — Pre-event cash use exceeds excess assets and no common recovery is supported | S4 | 7% → 7% | Not modeled → **$0**, unfloored $(9.51) |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **S1** | **Repeatable scale** | **30%** | **$76.42** |
| **S2** | **Finite buildout** | **43%** | **$15.36** |
| **S3** | **Contract reset** | **20%** | **$0.00** |
| **S4** | **Creditor control** | **7%** | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$29.53** |