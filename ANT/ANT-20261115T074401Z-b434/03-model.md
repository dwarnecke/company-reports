**Constants —** `r = 0.0515 + 0.0441 = 0.0956` (**9.5600%**): U.S. Treasury nominal 10-year par yield **5.15% on November 13, 2026**, the newest observation available on the Sunday valuation date ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 2026 table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)), plus Damodaran’s **4.41% on November 1, 2026** trailing-12-month adjusted-payout U.S. implied ERP ([Damodaran, Equity Risk Premiums, current implied ERP block](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date **November 15, 2026**; diluted economic shares **18,012.993379 million**; excess assets **$61,145 million**; `L = $1,674m / $78,668m = 2.127930%`; schedules are **USD millions except per-share amounts, percentages, customer counts in thousands, and average customer spend in USD millions**.

All linked sources were retrieved November 15, 2026 at approximately 02:33 CST. “Sourced fact” means directly reported; “derived” means reproduced with unrounded decimal arithmetic; “judgment” identifies an assumption. The complete reproducible calculation is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261115T074401Z-b434/workings/03-model-dcf.ps1).

# Anthropic, PBC — model stage

## Result

The probability-weighted scenario value is **$36.7632 per diluted share**. This is a scenario value, not a statistical expectation or market-price inference:

- O1 Agent Standard: **$86.7585**, weighted contribution **$26.0276**.
- O2 Multi-Model Utility: **$23.8569**, weighted contribution **$10.7356**.
- O3 Capacity Overhang: unfloored **$(0.6849)**, reported at the **$0 equity floor**.
- O4 Funding Restructuring: unfloored **$(1.7419)**, reported at the **$0 equity floor**.

No market quote, offered valuation, analyst estimate, consensus forecast, or reverse DCF entered the model.

## Rate, security, and opening balance sheet

The required hurdle was calculated with unrounded decimal addition:

```text
Treasury 10-year par yield       0.0515
Damodaran implied U.S. ERP       0.0441
Common-equity hurdle, r          0.0956
```

ANT remains the proposed Nasdaq Global Select Market ticker for **Anthropic, PBC Class A common stock**; the registration statement remained preliminary on the valuation date. The diluted count assumes full economic conversion of the Amazon rollover notes and therefore excludes their liability from debt to prevent double-counting. [Anthropic, PBC, Form S-1/A No. 2, cover and pp. 19–27, filed November 10, 2026](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

Opening operating invested capital is derived as follows:

| Component | Amount |
|---|---:|
| Minimum operating cash | $70,700 |
| Restricted cash | 2,540 |
| Accounts receivable | 7,892 |
| Prepaids and other current operating assets | 1,283 |
| Less operating payables, excluding finance-lease debt | (9,077) |
| Less deferred revenue | (1,971) |
| Net PP&E | 3,061 |
| Operating-lease ROU asset less corresponding liability | 29 |
| Goodwill and other net operating assets | 4,211 |
| **Operating invested capital** | **$78,668** |
| Finance-lease debt | $1,674 |
| **`L`** | **2.127930%** |

These are derived from the September 30, 2026 balance sheet and Notes 3 and 7. The finance leases had a 4.8-year weighted-average remaining term and 6.6% discount rate. [S-1/A, balance sheet p. F-7 and Note 7, pp. F-35–F-36](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

O1–O3 use `L` for each period’s net investment. O4 permits no new lending because loss of funding is part of its mechanism. Interest is charged on opening debt at 6.6%; refinancing at that observable lease rate is a judgment. The undrawn revolver and conditional partner facilities are not treated as debt before drawing.

## Historical basis

The filed history used to bound operating, capital, working-capital, and SBC assumptions is:

| Period | Operating margin | Cash capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2023 | (1,343.90)% | 4.88% | 7.32% | 2,860.98% | 70.73% |
| 2024 | (772.02)% | 3.89% | 5.44% | 786.79% | 49.74% |
| 2025 | (175.79)% | 2.86% | 0.87% | (71.32)% | 25.26% |
| TTM September 2026 | (11.61)% | 2.68% | 0.75% | (3.78)% | 10.85% |

These are derived from the consolidated operations and cash-flow statements. Cash capex understates total infrastructure investment because it omits finance-lease additions, accrued PP&E, and equipment or lease prepayments. TTM expanded capital investment was $3,057 million and identified equipment/lease prepayments were $1,958 million. [S-1/A, pp. F-7–F-14, Note 7, and Note 8](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

## Period 1 reconciliation

Period 1 covers November 15, 2026 through November 15, 2027. Revenue is constructed from 46 days at the filed October run rate of $81 billion plus 319 days at the outcome’s FY2027 mechanism-specific revenue rate:

```text
O1 = ($81,000 × 46 + $120,000 × 319) / 365 = $115,084.932
O2 = ($81,000 × 46 + $100,000 × 319) / 365 =  $97,605.479
O3 = ($81,000 × 46 +  $80,000 × 319) / 365 =  $80,126.027
O4 = ($81,000 × 46 +  $70,000 × 319) / 365 =  $71,386.301
```

Anthropic supplied no quantitative revenue, margin, capex, D&A, tax, or cash-flow guidance. The $81 billion metric is a short-period annualized run rate, not guidance. Q3 revenue was $16,956 million, or $67,824 million annualized; Q3 GAAP operating margin was (3.34%). [S-1/A, MD&A pp. 140–150 and quarterly results discussion pp. 155–166](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

| Outcome/line | Period 1 forecast | Guidance | Latest available annualized run rate | Management target or signed contract |
|---|---:|---|---:|---|
| O1 revenue | $115,084.9 | None | $67,824 Q3 | $10,350 next-12-month RPO; not a total-revenue target |
| O1 operating margin | 14.5% | None | (3.34)% Q3 | None |
| O1 capex | $13,810.2 | None | $1,233 cash-capex proxy from 9M26; not total capex | $70,700 total obligations due within twelve months; mixed expense/capital |
| O1 D&A | $2,491.5 | None | $333 from 9M26 | None |
| O1 tax | $2,910.0 | None | $1,584 Q3 | None |
| O2 revenue | $97,605.5 | None | $67,824 | $10,350 next-12-month RPO |
| O2 operating margin | 6.0% | None | (3.34)% | None |
| O2 capex | $9,760.5 | None | $1,233 cash-capex proxy | $70,700 total obligations |
| O2 D&A | $1,985.3 | None | $333 | None |
| O2 tax | $1,217.4 | None | $1,584 | None |
| O3 revenue | $80,126.0 | None | $67,824 | $10,350 next-12-month RPO |
| O3 operating margin | (8.0)% | None | (3.34)% | None |
| O3 capex | $9,615.1 | None | $1,233 cash-capex proxy | $70,700 total obligations |
| O3 D&A | $1,967.1 | None | $333 | None |
| O3 tax | $801.3 | None | $1,584 | None |
| O4 revenue | $71,386.3 | None | $67,824 | $10,350 next-12-month RPO |
| O4 operating margin | (19.0)% | None | (3.34)% | None |
| O4 capex | $8,566.4 | None | $1,233 cash-capex proxy | $70,700 total obligations |
| O4 D&A | $1,836.0 | None | $333 | None |
| O4 tax | $713.9 | None | $1,584 | None |

Revenue deviations from the Q3 annualized run rate are O1 **+69.68%**, O2 **+43.91%**, O3 **+18.14%**, and O4 **+5.25%**. O1–O3 are justified by the filed $81 billion October run rate and each outcome’s demand mechanism; O4 is 11.87% below the October run rate because its financing shock interrupts demand. O1 and O2 margin improvements require Q3’s short-term premium-priced compute to be replaced by contracted capacity; O3 and O4 retain underutilization losses.

Capex and D&A are more than 10% from the reported run rates because the cash-flow statement omits new finance leases and other financed infrastructure, while the model capitalizes the capacity needed for the filed commitment stack. The D&A schedule uses a four-year life with a half-year convention, a judgment anchored to the 4.8-year remaining finance-lease term.

No post-September 30 balance sheet was available. October 1–November 15 receipts are excluded as past cash flows, while September 30 operating balances are held constant to the valuation date. This avoids counting past receipts but leaves an unresolved stale-balance-sheet limitation for unreported cash use during those 46 days.

## Assumption register

| Assumption | Value and outcomes | Evidence and uncertainty |
|---|---|---|
| Revenue drivers | Enterprise customers × average enterprise spend plus long-tail revenue, shown in each schedule | Judgment constrained by >11,900 current large customers, the $81bn October run rate, short contract duration, RPO, pricing pressure, and the weigh-stage mechanisms. |
| Operating margins | O1 14.5%→45%; O2 6%→25%; O3 (8)%→10%; O4 (19)%→(200)% before restructuring | Judgment. Q3 GAAP margin was (3)% and moved materially when $5bn of short-term compute entered service. |
| Compute expense | O1 50%→37.5% of revenue; O2 52%→46%; O3 70%→62%; O4 72%→210% | Judgment tied to capacity utilization and the filed compute-cost sensitivity. |
| SBC | O1 8%→2.5%; O2 9%→3.5%; O3 10%→4%; O4 10%→20% | SBC remains inside operating expense and is never added back. TTM SBC/revenue was 10.85%; $14.2bn of IPO-trigger expense and $24.1bn unrecognized compensation create additional uncertainty. |
| Capex | O1 12%→27.8%; O2 10%→27.2%; O3 12%→18.7%; O4 12%, 6%, then zero | Total capital investment, not cash purchases alone. High mature ratios reflect continuing compute replacement and the lack of a capital-light structural moat. |
| D&A | Four-year useful life, half-year convention | Judgment anchored to the filed 4.8-year finance-lease term; actual asset lives and lease/capex classification could differ. |
| Other reinvestment | O1 4%→8%; O2 4%; O3 8%→1%; O4 5%, 3%, 1% | Equipment and lease prepayments, deposits, and other capacity assets. TTM identified prepayments were $1.958bn; mature amounts remain judgmental. |
| Noncash working capital | O1 (6)% of revenue; O2 (5)%→(0.5)%; O3 (4)%→+2%; O4 (2)%, +5%, +10% | Judgment from volatile filed receivables, prepayments, payables, and deferred revenue. Negative investment is a cash release. |
| Operating cash | O1 $70.7bn→$25bn; O2→$38bn; O3→$35bn; O4 remains $70.7bn before the event | Judgment. The opening balance equals twelve-month contractual obligations; later declines assume the front-loaded commitment burden becomes less acute. |
| Tax | 1% of revenue plus 21% of pretax income after NOL use; NOL use limited to 80% of pretax income | Judgment reflecting foreign/state minimum taxes. Anthropic reported $8.2bn federal NOLs at FY2025, subject to ownership-change limitations. [S-1/A, Note 15, pp. F-56–F-58](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm). |
| Net borrowing | `L × (capex − D&A + WC investment + other reinvestment)` for O1–O3; zero in O4 | Policy calculation. Lenders provide only the latest 2.127930% invested-capital share; the balance is owner-funded. |
| Interest | 6.6% of opening debt | Filed finance-lease rate; sustainable refinancing at the same rate is a judgment. |
| Terminal growth | `(1.018 × 1.020) − 1 = 3.8360%` | CBO projects 1.8% average real GDP growth in 2027–36; the Fed’s longer-run PCE inflation objective is 2%. [CBO, *Budget and Economic Outlook: 2026–2036*, Outlook for Output Growth](https://www.cbo.gov/publication/62105/); [Federal Reserve, July 2026 Monetary Policy Report, Statement on Longer-Run Goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm). |
| O1 terminal RONIC ceiling | 12.0% | Judgment above `r`, supported only in O1 by the research-stage outcome-dependent issued-IP and proprietary-task-data moats. Ends with patent expiry/invalidation/design-around, leakage, rival replication, synthetic-data substitution, or task obsolescence. [S-1/A, Research and Intellectual Property, pp. 238–246](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm). |
| O2/O3 terminal RONIC ceiling | 9.5600%, equal to `r` | No research-stage moat supports terminal excess return in these outcomes. Competitive capex is added where necessary to enforce the ceiling. |
| O4 common recovery | Zero | Judgment: the representative event occurs at the end of period 3 after creditor claims and negative owner funding exceed available excess assets. |
| Shares | 18,012.993379m, constant | Required constant-share treatment. This conflicts with the practical likelihood of rescue or growth equity in O2/O3; the model instead treats shortfalls as owner-funded cash flows at `r`. |
| Excess assets | $61,145m, or $3.3945/share | $95,562 cash + $36,283 short-term investments − $70,700 operating balance. Interest income is removed from the forecast. |

# O1 — Agent Standard

Claude becomes a deeply integrated enterprise-agent layer. Enterprise customers increase from 20,000 to 100,000 and modeled average spend rises from $4.0 million to $5.5 million. The value is **$86.7585/share**; setting all forecast net borrowing to zero gives **$86.0822/share**.

### Revenue and income schedule

| End date | Customers (000) | Avg. spend | Enterprise rev. | Long-tail rev. | Revenue | Growth | Compute | Personnel | Sales | Other OpEx | Op. margin | Op. income | SBC memo | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 20 | $4.00 | $80,000 | $35,084.9 | $115,084.9 | — | $57,542.5 | $11,508.5 | $13,810.2 | $15,536.5 | 14.5% | $16,687.3 | $9,206.8 | $110.5 | $2,910.0 | $13,666.8 |
| 2028-11-15 | 28 | 4.50 | 126,000 | 44,000 | 170,000 | 47.7% | 83,300 | 15,300 | 18,700 | 15,300 | 22.0% | 37,400 | 10,200 | 125.8 | 9,527.6 | 27,746.6 |
| 2029-11-15 | 38 | 5.00 | 190,000 | 50,000 | 240,000 | 41.2% | 110,400 | 19,200 | 24,000 | 19,200 | 28.0% | 67,200 | 12,000 | 148.1 | 16,480.9 | 50,571.0 |
| 2030-11-15 | 50 | 5.20 | 260,000 | 60,000 | 320,000 | 33.3% | 137,600 | 22,400 | 28,800 | 22,400 | 34.0% | 108,800 | 12,800 | 188.6 | 26,008.4 | 82,603.0 |
| 2031-11-15 | 60 | 5.40 | 324,000 | 76,000 | 400,000 | 25.0% | 164,000 | 26,000 | 34,000 | 24,000 | 38.0% | 152,000 | 14,000 | 253.7 | 35,866.7 | 115,879.5 |
| 2032-11-15 | 70 | 5.50 | 385,000 | 85,000 | 470,000 | 17.5% | 188,000 | 28,200 | 37,600 | 23,500 | 41.0% | 192,700 | 14,100 | 342.5 | 45,095.1 | 147,262.4 |
| 2033-11-15 | 80 | 5.50 | 440,000 | 90,000 | 530,000 | 12.8% | 206,700 | 29,150 | 39,750 | 26,500 | 43.0% | 227,900 | 13,250 | 439.9 | 53,066.6 | 174,393.5 |
| 2034-11-15 | 88 | 5.50 | 484,000 | 96,000 | 580,000 | 9.4% | 223,300 | 29,000 | 43,500 | 29,000 | 44.0% | 255,200 | 14,500 | 541.7 | 59,278.2 | 195,380.0 |
| 2035-11-15 | 95 | 5.50 | 522,500 | 97,500 | 620,000 | 6.9% | 232,500 | 31,000 | 46,500 | 31,000 | 45.0% | 279,000 | 15,500 | 639.3 | 64,655.7 | 213,704.9 |
| 2036-11-15 | 100 | 5.50 | 550,000 | 100,000 | 650,000 | 4.8% | 243,750 | 32,500 | 48,750 | 32,500 | 45.0% | 292,500 | 16,250 | 738.1 | 67,770.0 | 223,991.9 |

### Owner cash and operating balance sheet

| End date | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Operating cash | Noncash NWC | Net PP&E | Other net assets | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | $13,666.8 | $2,491.5 | $13,810.2 | $(5,032.1) | $4,603.4 | $231.7 | **$3,008.6** | $70,700 | $(6,905.1) | $14,379.7 | $8,814.4 | $89,558.0 | $1,905.7 |
| 2028-11-15 | 27,746.6 | 7,405.3 | 25,500 | (8,994.9) | 6,800 | 338.3 | **12,185.2** | 65,000 | (10,200) | 32,474.4 | 15,614.4 | 105,457.8 | 2,244.1 |
| 2029-11-15 | 50,571.0 | 15,992.8 | 43,200 | (9,200) | 10,800 | 613.0 | **22,376.8** | 60,000 | (14,400) | 59,681.6 | 26,414.4 | 134,265.0 | 2,857.1 |
| 2030-11-15 | 82,603.0 | 30,192.8 | 70,400 | (9,800) | 16,000 | 987.5 | **37,183.3** | 55,000 | (19,200) | 99,888.8 | 42,414.4 | 180,672.2 | 3,844.6 |
| 2031-11-15 | 115,879.5 | 49,001.3 | 100,000 | (9,800) | 22,000 | 1,344.8 | **54,025.6** | 50,000 | (24,000) | 150,887.5 | 64,414.4 | 243,870.9 | 5,189.4 |
| 2032-11-15 | 147,262.4 | 71,862.5 | 122,200 | (9,200) | 28,200 | 1,475.5 | **79,400.4** | 45,000 | (28,200) | 201,225.0 | 92,614.4 | 313,208.4 | 6,664.9 |
| 2033-11-15 | 174,393.5 | 96,437.5 | 143,100 | (8,600) | 34,450 | 1,543.0 | **103,424.0** | 40,000 | (31,800) | 247,887.5 | 127,064.4 | 385,720.9 | 8,207.9 |
| 2034-11-15 | 195,380.0 | 119,700 | 156,600 | (8,000) | 40,600 | 1,478.9 | **127,359.0** | 35,000 | (34,800) | 284,787.5 | 167,664.4 | 455,220.9 | 9,686.8 |
| 2035-11-15 | 213,704.9 | 139,287.5 | 170,500 | (7,400) | 46,500 | 1,496.2 | **144,888.6** | 30,000 | (37,200) | 316,000 | 214,164.4 | 525,533.4 | 11,183.0 |
| 2036-11-15 | 223,991.9 | 155,412.5 | 180,700 | (6,800) | 52,000 | 1,499.9 | **155,004.3** | 25,000 | (39,000) | 341,287.5 | 266,164.4 | 596,020.9 | 12,682.9 |

Period-1 bridge:

```text
13,666.8 + 2,491.5 − 13,810.2 − (−5,032.1) − 4,603.4 + 231.7
= $3,008.6 owner cash
```

Valuation:

```text
PV of periods 1–10 owner cash       $377,696.6
PV of terminal value               1,123,939.0
Excess assets                          61,145.0
Equity value                        1,562,780.6
÷ 18,012.993379m shares
Per-share value                       $86.7585
```

# O2 — Multi-Model Utility

Claude remains a major model, but enterprises multi-home and task-price reductions transfer efficiency gains to customers. Enterprise customers rise to 82,000, while long-tail revenue declines after 2031 as substitution increases. Value is **$23.8569/share**; zero future net borrowing gives **$23.5840/share**.

### Revenue and income schedule

| End date | Customers (000) | Avg. spend | Enterprise rev. | Long-tail rev. | Revenue | Growth | Compute | Personnel | Sales | Other OpEx | Op. margin | Op. income | SBC memo | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 18 | $3.00 | $54,000 | $43,605.5 | $97,605.5 | — | $50,754.8 | $10,736.6 | $13,664.8 | $16,592.9 | 6.0% | $5,856.3 | $8,784.5 | $110.5 | $1,217.4 | $4,528.5 |
| 2028-11-15 | 24 | 3.20 | 76,800 | 53,200 | 130,000 | 33.2% | 68,900 | 13,000 | 16,900 | 15,600 | 12.0% | 15,600 | 10,400 | 122.7 | 3,793.5 | 11,683.8 |
| 2029-11-15 | 32 | 3.40 | 108,800 | 61,200 | 170,000 | 30.8% | 88,400 | 15,300 | 20,400 | 18,700 | 16.0% | 27,200 | 11,900 | 142.7 | 7,382.0 | 19,675.3 |
| 2030-11-15 | 42 | 3.50 | 147,000 | 73,000 | 220,000 | 29.4% | 111,100 | 18,700 | 24,200 | 22,000 | 20.0% | 44,000 | 13,200 | 173.4 | 11,403.6 | 32,423.0 |
| 2031-11-15 | 50 | 3.60 | 180,000 | 80,000 | 260,000 | 18.2% | 130,000 | 20,800 | 26,000 | 26,000 | 22.0% | 57,200 | 13,000 | 218.1 | 14,566.2 | 42,415.7 |
| 2032-11-15 | 58 | 3.70 | 214,600 | 75,400 | 290,000 | 11.5% | 142,100 | 21,750 | 29,000 | 30,450 | 23.0% | 66,700 | 13,050 | 267.8 | 16,850.8 | 49,581.4 |
| 2033-11-15 | 65 | 3.80 | 247,000 | 68,000 | 315,000 | 8.6% | 152,775 | 22,050 | 29,925 | 34,650 | 24.0% | 75,600 | 12,600 | 315.5 | 18,959.7 | 56,324.8 |
| 2034-11-15 | 72 | 3.80 | 273,600 | 61,400 | 335,000 | 6.3% | 157,450 | 23,450 | 30,150 | 40,200 | 25.0% | 83,750 | 11,725 | 356.0 | 20,862.7 | 62,531.3 |
| 2035-11-15 | 78 | 3.80 | 296,400 | 53,600 | 350,000 | 4.5% | 161,000 | 24,500 | 31,500 | 45,500 | 25.0% | 87,500 | 12,250 | 394.5 | 21,792.2 | 65,313.4 |
| 2036-11-15 | 82 | 3.80 | 311,600 | 48,400 | 360,000 | 2.9% | 165,600 | 25,200 | 32,400 | 46,800 | 25.0% | 90,000 | 12,600 | 432.1 | 22,409.2 | 67,158.6 |

### Owner cash and operating balance sheet

| End date | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Operating cash | Noncash NWC | Net PP&E | Other net assets | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | $4,528.5 | $1,985.3 | $9,760.5 | $(3,007.3) | $3,904.2 | $184.5 | **$(3,959.2)** | $70,700 | $(4,880.3) | $10,836.2 | $8,115.2 | $87,340.2 | $1,858.5 |
| 2028-11-15 | 11,683.8 | 5,480.4 | 18,200 | (3,669.7) | 5,200 | 303.2 | **(2,262.9)** | 68,000 | (5,850) | 23,555.8 | 13,315.2 | 101,590.1 | 2,161.8 |
| 2029-11-15 | 19,675.3 | 11,580.4 | 30,600 | (3,950) | 6,800 | 465.4 | **(1,729.0)** | 65,000 | (6,800) | 42,575.5 | 20,115.2 | 123,459.7 | 2,627.1 |
| 2030-11-15 | 32,423.0 | 21,455.4 | 48,400 | (3,900) | 8,800 | 677.6 | **1,256.0** | 62,000 | (7,700) | 69,520.1 | 28,915.2 | 155,304.3 | 3,304.8 |
| 2031-11-15 | 42,415.7 | 33,320.1 | 62,400 | (4,100) | 10,400 | 752.9 | **7,788.6** | 58,000 | (7,800) | 98,600.0 | 39,315.2 | 190,684.2 | 4,057.6 |
| 2032-11-15 | 49,581.4 | 46,687.5 | 72,500 | (3,450) | 11,600 | 722.7 | **16,341.6** | 54,000 | (7,250) | 124,412.5 | 50,915.2 | 224,646.7 | 4,780.3 |
| 2033-11-15 | 56,324.8 | 59,493.8 | 78,750 | (3,050) | 12,600 | 613.0 | **28,131.5** | 50,000 | (6,300) | 143,668.8 | 63,515.2 | 253,453.0 | 5,393.3 |
| 2034-11-15 | 62,531.3 | 70,350.0 | 87,100 | (2,725) | 13,400 | 583.6 | **35,689.9** | 46,000 | (5,025) | 160,418.8 | 76,915.2 | 280,878.0 | 5,976.9 |
| 2035-11-15 | 65,313.4 | 79,200 | 94,500 | (2,475) | 14,000 | 570.8 | **39,059.2** | 42,000 | (3,500) | 175,718.8 | 90,915.2 | 307,703.0 | 6,547.7 |
| 2036-11-15 | 67,158.6 | 86,390 | 97,920 | (2,300) | 14,400 | 502.8 | **44,031.4** | 38,000 | (1,800) | 187,248.8 | 105,315.2 | 331,333.0 | 7,050.5 |

Period-1 bridge:

```text
4,528.5 + 1,985.3 − 9,760.5 − (−3,007.3) − 3,904.2 + 184.5
= $(3,959.2) owner cash
```

Valuation:

```text
PV of periods 1–10 owner cash        $75,323.5
PV of terminal value                 293,266.3
Excess assets                         61,145.0
Equity value                         429,734.8
Per-share value                       $23.8569
```

# O3 — Capacity Overhang

Demand remains material but does not absorb contracted capacity. The company remains solvent under the outcome definition, while owners fund the shortfall. Value is **$0 after the equity floor**; unfloored value is **$(0.6849)/share**. Zero future net borrowing also floors at zero, with an unfloored value of $(0.7361)/share.

### Revenue and income schedule

| End date | Customers (000) | Avg. spend | Enterprise rev. | Long-tail rev. | Revenue | Growth | Compute | Personnel | Sales | Other OpEx | Op. margin | Op. income | SBC memo | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 14 | $2.80 | $39,200 | $40,926.0 | $80,126.0 | — | $56,088.2 | $9,615.1 | $11,217.6 | $9,615.1 | (8.0)% | $(6,410.1) | $8,012.6 | $110.5 | $801.3 | $(7,321.8) |
| 2028-11-15 | 15 | 2.70 | 40,500 | 37,500 | 78,000 | (2.7)% | 60,060 | 10,140 | 11,700 | 11,700 | (20.0)% | (15,600) | 7,800 | 128.4 | 780 | (16,508.4) |
| 2029-11-15 | 17 | 2.60 | 44,200 | 40,800 | 85,000 | 9.0% | 68,000 | 11,900 | 13,600 | 12,750 | (25.0)% | (21,250) | 7,650 | 151.3 | 850 | (22,251.3) |
| 2030-11-15 | 22 | 2.80 | 61,600 | 53,400 | 115,000 | 35.3% | 89,700 | 14,950 | 17,250 | 16,100 | (20.0)% | (23,000) | 9,200 | 172.6 | 1,150 | (24,322.6) |
| 2031-11-15 | 25 | 2.90 | 72,500 | 49,500 | 122,000 | 6.1% | 89,060 | 14,640 | 17,080 | 15,860 | (12.0)% | (14,640) | 8,540 | 200.7 | 1,220 | (16,060.7) |
| 2032-11-15 | 27 | 3.00 | 81,000 | 45,000 | 126,000 | 3.3% | 86,940 | 13,860 | 16,380 | 15,120 | (5.0)% | (6,300) | 7,560 | 220.1 | 1,260 | (7,780.1) |
| 2033-11-15 | 29 | 3.00 | 87,000 | 42,000 | 129,000 | 2.4% | 86,430 | 12,900 | 15,480 | 14,190 | 0.0% | — | 6,450 | 227.9 | 1,290 | (1,517.9) |
| 2034-11-15 | 31 | 3.00 | 93,000 | 39,000 | 132,000 | 2.3% | 85,800 | 11,880 | 14,520 | 13,200 | 5.0% | 6,600 | 6,600 | 223.9 | 1,587.8 | 4,788.3 |
| 2035-11-15 | 33 | 3.00 | 99,000 | 36,000 | 135,000 | 2.3% | 86,400 | 12,150 | 13,500 | 12,150 | 8.0% | 10,800 | 5,400 | 213.2 | 2,922.4 | 7,664.4 |
| 2036-11-15 | 35 | 3.00 | 105,000 | 35,000 | 140,000 | 3.7% | 86,800 | 12,600 | 14,000 | 12,600 | 10.0% | 14,000 | 5,600 | 205.1 | 4,296.9 | 9,498.0 |

### Owner cash and operating balance sheet

| End date | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Operating cash | Noncash NWC | Net PP&E | Other net assets | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | $(7,321.8) | $1,967.1 | $9,615.1 | $(1,332.0) | $6,410.1 | $270.8 | **$(19,777.0)** | $70,700 | $(3,205.0) | $10,709.0 | $10,621.1 | $91,394.0 | $1,944.8 |
| 2028-11-15 | (16,508.4) | 4,924.0 | 14,040 | 945.0 | 6,240 | 346.9 | **(32,462.5)** | 70,000 | (1,560) | 19,825.0 | 16,861.1 | 107,695.0 | 2,291.7 |
| 2029-11-15 | (22,251.3) | 9,016.5 | 18,700 | (440) | 5,950 | 323.3 | **(37,121.4)** | 68,000 | — | 29,508.4 | 22,811.1 | 122,888.5 | 2,615.0 |
| 2030-11-15 | (24,322.6) | 14,947.8 | 28,750 | (700) | 6,900 | 425.6 | **(43,899.2)** | 65,000 | 2,300 | 43,310.6 | 29,711.1 | 142,890.7 | 3,040.6 |
| 2031-11-15 | (16,060.7) | 20,386.9 | 30,500 | (2,420) | 6,100 | 293.5 | **(29,560.3)** | 60,000 | 4,880 | 53,423.8 | 35,811.1 | 156,683.8 | 3,334.1 |
| 2032-11-15 | (7,780.1) | 24,865.0 | 28,980 | (3,580) | 5,040 | 118.6 | **(13,236.4)** | 55,000 | 6,300 | 57,538.8 | 40,851.1 | 162,258.8 | 3,452.8 |
| 2033-11-15 | (1,517.9) | 27,620 | 25,800 | (4,850) | 3,870 | (59.6) | **1,222.5** | 50,000 | 6,450 | 55,718.8 | 44,721.1 | 159,458.8 | 3,393.2 |
| 2034-11-15 | 4,788.3 | 27,883.8 | 23,760 | (6,170) | 2,640 | (162.9) | **12,279.1** | 45,000 | 5,280 | 51,595.0 | 47,361.1 | 151,805.1 | 3,230.3 |
| 2035-11-15 | 7,664.4 | 26,569.4 | 24,975 | (6,230) | 2,025 | (123.4) | **13,340.4** | 40,000 | 4,050 | 50,000.6 | 49,386.1 | 146,005.7 | 3,106.9 |
| 2036-11-15 | 9,498.0 | 25,528.8 | 26,180 | (6,250) | 1,400 | (89.3) | **13,607.4** | 35,000 | 2,800 | 50,651.9 | 50,786.1 | 141,807.0 | 3,017.6 |

Period-1 bridge:

```text
(7,321.8) + 1,967.1 − 9,615.1 − (−1,332.0) − 6,410.1 + 270.8
= $(19,777.0) owner cash
```

Valuation:

```text
PV of periods 1–10 owner cash       $(112,284.6)
PV of terminal value                   38,801.9
Excess assets                           61,145.0
Unfloored equity value                $(12,337.7)
Unfloored per share                     $(0.6849)
Reported value after floor                $0.0000
```

# O4 — Funding Restructuring

The representative event occurs at the end of period 3, November 15, 2029. No post-event going-concern terminal value is assigned to the pre-event common stock, and common recovery is zero. Value is **$0**, with an unfloored value of **$(1.7419)/share**. Net borrowing is already zero.

### Pre-event schedule

| End date | Customers (000) | Revenue | Growth | Compute | Personnel | Sales | Other OpEx | Op. margin | Op. income | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 13 | $71,386.3 | — | $51,398.1 | $9,280.2 | $9,994.1 | $14,277.3 | (19.0)% | $(13,563.4) | $110.5 | $713.9 | $(14,387.7) |
| 2028-11-15 | 9 | 45,000 | (37.0)% | 54,000 | 9,000 | 9,000 | 18,000 | (100.0)% | (45,000) | 110.5 | 450.0 | (45,560.5) |
| 2029-11-15 | 4 | 20,000 | (55.6)% | 42,000 | 6,000 | 5,000 | 7,000 | (200.0)% | (40,000) | 110.5 | 200.0 | (40,310.5) |

| End date | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | $(14,387.7) | $1,836.0 | $8,566.4 | $445.3 | $3,569.3 | — | **$(25,132.6)** | $89,412.9 | $1,674 |
| 2028-11-15 | (45,560.5) | 3,244.3 | 2,700 | 3,677.7 | 1,350 | — | **(50,043.9)** | 93,896.3 | 1,674 |
| 2029-11-15 | (40,310.5) | 3,581.8 | — | (250) | 200 | — | **(36,678.6)** | 90,264.4 | 1,674 |

Period-1 bridge:

```text
(14,387.7) + 1,836.0 − 8,566.4 − 445.3 − 3,569.3 + 0
= $(25,132.6) owner cash
```

Valuation:

```text
PV of pre-event owner funding        $(92,521.6)
Common recovery                              0.0
Excess assets                           61,145.0
Unfloored equity value                $(31,376.6)
Unfloored per share                     $(1.7419)
Reported value after floor                $0.0000
```

## Terminal economics and sensitivities

| Item | O1 | O2 | O3 |
|---|---:|---:|---:|
| Period-10 revenue growth | 4.8387% | 2.8571% | 3.7037% |
| Terminal growth, `g` | 3.8360% | 3.8360% | 3.8360% |
| Terminal revenue | $674,934.0 | $373,809.6 | $145,370.4 |
| Operating margin | 45.0% | 25.0% | 10.0% |
| D&A | $168,569.9 | $93,057.9 | $25,500.3 |
| Capex | 189,859.0 | 106,673.3 | 28,372.3 |
| Competitive capex inside total | 2,227.4 | 4,997.0 | 1,188.0 |
| Working-capital investment | (1,496.0) | (69.0) | 107.4 |
| Other reinvestment | 53,994.7 | 14,952.4 | 1,453.7 |
| Net investment | 73,787.8 | 28,498.7 | 4,433.1 |
| Terminal invested capital | 669,808.7 | 359,831.7 | 146,240.1 |
| Reinvestment rate: net investment/NOPAT | 31.9667% | 40.1255% | 40.1255% |
| Implied RONIC: `g/reinvestment rate` | **12.0000%** | **9.5600%** | **9.5600%** |
| Balance-sheet incremental RONIC | 11.5567% | 9.2068% | 9.2068% |
| Terminal owner cash | $160,310.7 | $41,829.4 | $5,534.4 |
| Terminal owner-cash margin | 23.7521% | 11.1900% | 3.8071% |
| Terminal value at period 10 | $2,800,676.6 | $730,772.8 | $96,688.1 |
| Present value of terminal value | $1,123,939.0 | $293,266.3 | $38,801.9 |

O1’s 12% terminal RONIC exceeds `r` by 244 basis points. It is permitted only because O1 assumes Anthropic’s outcome-dependent issued IP and proprietary realistic-task portfolio remain barriers beyond period 10. Capping O1’s RONIC at `r` increases terminal capex to $211,382.3 million and lowers value to **$79.5844/share**.

O2 and O3 receive no terminal excess return. Their reinvestment is increased until `g/reinvestment rate = r`.

| Sensitivity | O1 | O2 | O3 | O4 |
|---|---:|---:|---:|---:|
| `r − 100 bp` | $108.6479 | $29.5397 | $0.0000 | $0.0000 |
| Base `r = 9.56%` | **$86.7585** | **$23.8569** | **$0.0000** | **$0.0000** |
| `r + 100 bp` | $71.5547 | $19.9180 | $0.0000 | $0.0000 |
| Net borrowing set to zero | $86.0822 | $23.5840 | $0.0000 | $0.0000 |
| Period-4 ratios held through periods 5–10 | $67.3097 | $19.1754 | $0.0000 | Not applicable |

The pre-fade sensitivity retains each outcome’s revenue-driver schedule but holds period-4 operating margin, capex, working-capital, operating-cash, and other-reinvestment ratios through period 10 before applying the terminal-return constraint.

## Outcome consistency and model refinements

No new primary evidence contradicts the four mechanisms or their probabilities. The detailed schedules do contradict several rough owner-cash-margin anchors from the weigh stage because the full capex, equipment/lease prepayment, working-capital, and terminal-reinvestment bridges were not yet built there. The mechanisms and probabilities are retained.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 — O1’s detailed owner-cash margin is 11.62% in 2030 rather than the rough 18% anchor, but reaches 23.85% in 2036 versus the 24% anchor. | O1 | 0.30 → 0.30 | Not previously modeled → $86.7585 |
| M2 — O2’s owner-cash margin is 0.57% in 2030 rather than 6%, then 12.23% in 2036 rather than 10%, reflecting front-loaded capital delivery and later depreciation. | O2 | 0.45 → 0.45 | Not previously modeled → $23.8569 |
| M3 — O3’s owner-cash margin is (38.17)% in 2030 rather than (15%); subsequent capex runoff raises it to 9.72% in 2036. The cumulative shortfall binds the equity floor. | O3 | 0.20 → 0.20 | Not previously modeled → $0.0000 |
| M4 — O4’s period-1 owner-cash margin is (35.21)%, reproducing the weigh-stage (35)% anchor; the representative restructuring occurs at the end of period 3. | O4 | 0.05 → 0.05 | Not previously modeled → $0.0000 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agent Standard | 0.30 | **$86.7585** |
| O2 | Multi-Model Utility | 0.45 | **$23.8569** |
| O3 | Capacity Overhang | 0.20 | **$0.0000** |
| O4 | Funding Restructuring | 0.05 | **$0.0000** |
| **Probability-weighted scenario value** |  | **1.00** | **$36.7632** |