Constants — `r = 0.0515 + 0.0441 = 0.0956` (9.56%): U.S. Treasury nominal 10-year par yield **5.15%**, observed November 13, 2026 ([Daily Treasury Par Yield Curve Rates, 11/13/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)); Damodaran implied U.S. ERP, trailing 12 months with adjusted payout, **4.41%**, observed November 1, 2026 ([Damodaran Online, ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date **November 15, 2026**; diluted shares **618.353348 million**; excess assets **$2,522 million**; `L = $10,208m reported debt / $12,321m invested capital = 82.85041799%`; schedules are **USD millions except per-share amounts, percentages, IT MW and revenue per IT MW**.

# IREN Limited — Model stage

## Conclusion

The probability-weighted scenario value is **$20.42 per diluted share**:

- O1 Platform compounding: **$54.69**.
- O2 Contract harvest: **$7.69**.
- O3 Renewal squeeze: unfloored **−$0.63**, reported **$0**.
- O4 Delivery breach: unfloored **−$1.91**, reported **$0**.
- O5 Capital restructuring: unfloored recovery **−$6.32**, reported **$0**.

No new primary evidence contradicted the Weigh-stage outcome definitions or probabilities, so all five and their probabilities remain unchanged. The large dispersion follows from the mechanism: O1 repeatedly finances and contracts new capacity; O2 earns from the initial fleet but does not compound; O3 loses renewal pricing; O4 absorbs a delivery failure; O5 leaves creditors undersecured in the modeled recovery.

The calculations are reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261115T074402Z-4820/workings/03-model-dcf.ps1) and the period-one comparisons in [03-model-period1.ps1](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261115T074402Z-4820/workings/03-model-period1.ps1). Both passed the required decimal-arithmetic test.

## Sources and evidence conventions

All internet sources were retrieved November 15, 2026 at approximately 02:27 CST.

- **S1 — U.S. Treasury, “Daily Treasury Par Yield Curve Rates.”** Locator: November 13, 2026 row, 10-year column. This supplies the 5.15% rate.
- **S2 — Aswath Damodaran, “Damodaran Online Home Page.”** Locator: “Implied ERP on November 1, 2026,” trailing-12-month adjusted-payout measure. This supplies 4.41%.
- **S3 — SEC/IREN, [Form 10-Q for September 30, 2026, accession 0001878848-26-000066](https://www.sec.gov/Archives/edgar/data/1878848/0001878848-26-000066-index.html).** Locators: consolidated balance sheet and cash-flow statement; Notes 3, 7, 11, 20 and 23. The detailed [debt table](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R50.htm) and [deferred-revenue table](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R47.htm) are separately linked.
- **S4 — SEC/IREN, [“IREN Reports Q1 FY27 Results,” Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000065/irenreportsq1-fy27result.htm).** Locators: pp. 1–3 for targets, contracts and funding; pp. 7–12 for operations, balance sheet, cash flow and segment reconciliation.
- **S5 — SEC/IREN, [Form 10-K for fiscal 2026](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm).** Locators: Items 1 and 1A; MD&A; Notes 4, 14, 20, 23, 25 and 28. In particular, PP&E useful lives appear in Note 14: buildings 20 years and HPC hardware five years; the $1.732 billion gross operating-loss carryforward and $209.4 million valuation allowance appear in Note 28.
- **S6 — SEC/IREN, [FY2026 results exhibit](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000051/irenreportsfy26results.htm).** Locators: pp. 1–2 for contract pricing and financing; pp. 12–13 for operations and balance sheet.

“Sourced fact” means directly reported. “Derived” means reproduced from identified inputs. “Judgment” means a representative assumption chosen from the primary evidence; it is not a company forecast.

## Share, debt and invested-capital treatment

The research-stage gross diluted planning count is used exactly:

| Component | Shares, millions | Classification |
|---|---:|---|
| Ordinary shares | 424.357381 | Sourced fact, October 30, 2026 |
| Options | 5.050763 | Sourced fact |
| RSUs | 31.720097 | Sourced fact |
| NVIDIA investment rights | 30.000000 | Sourced fact |
| Convertible-note shares | 127.225107 | Sourced fact |
| **Diluted count** | **618.353348** | **Derived** |

Because the denominator includes the convertible-note shares, the $6.745 billion convertible principal and its interest are removed from the forward debt schedule. Otherwise the convertibles would be counted once as debt and again as shares. Opening forward debt is consequently **$3.463 billion = $10.208 billion reported debt − $6.745 billion convertible principal**. Capped-call offsets and proceeds from NVIDIA’s investment rights are not added; the gross count is therefore conservative.

`L` still follows the policy’s latest-balance-sheet definition:

| Invested-capital bridge | USDm |
|---|---:|
| Total assets | 20,613 |
| Less excess unrestricted cash | (2,522) |
| Less derivative assets | (410) |
| Less assets held for sale | (70) |
| Less tax receivable | (1) |
| Less non-debt liabilities: 15,497 − 10,208 | (5,289) |
| **Operating invested capital** | **12,321** |
| Reported debt including finance leases | 10,208 |
| **`L`** | **82.85041799%** |

The opening operating balance sheet is $1.0 billion minimum cash, $12.344 billion PP&E, $1.818 billion other operating assets, $2.544 billion customer prepayments and a derived **−$297 million** residual ordinary-working-capital balance.

Restricted project cash is not an excess asset. Customer prepayments are operating liabilities and reduce invested capital; their changes enter working-capital investment rather than debt.

## Period 1

Period 1 covers November 15, 2026 through November 15, 2027. The latest reported quarter annualizes to $912 million revenue, approximately **−94.74% normalized net margin**, $19.296 billion capex, $592 million D&A and $8 million tax. Normalized quarterly net income is approximately −$216 million after removing the identified $47 million of one-offs.

Management gives no consolidated margin, D&A or tax guidance. Its 86% AI segment gross margin excludes D&A and site costs. The revenue target is more than $4 billion ARR, not period revenue, and the $15 billion capex amount was the remaining FY2027 plan rather than a twelve-month forecast. [S3–S4.]

| Outcome | Line | Company guidance | Latest quarter annualized, excluding identified one-offs | Management target or signed-contract evidence | Period-1 model |
|---|---|---:|---:|---|---:|
| O1 | Revenue | >$4bn ARR targeted for Jan.–Feb. 2027 | 912 | >$4bn contracted ARR; 0.3GW; recent $22m–$40m/MW contracts | **4,645** |
| O1 | Normalized net margin | No consolidated guidance; 86% AI segment gross margin is incomplete | −94.74% | No net-margin target | **18.16%** |
| O1 | Capex | 15,000 remaining FY2027 plan | 19,296 | 0.8GW calendar-2027 target | **14,000** |
| O1 | D&A | None | 592 | Five-year GPU and 20-year building lives | **1,858** |
| O1 | Tax | None | 8 | $1.732bn gross tax-loss carryforward | **0** |
| O2 | Revenue | Same | 912 | Funded 0.3GW program | **3,842** |
| O2 | Normalized net margin | Same limitation | −94.74% | None | **11.34%** |
| O2 | Capex | 15,000 | 19,296 | Initial program funded; later construction paced | **9,000** |
| O2 | D&A | None | 592 | Same useful lives | **1,613.64** |
| O2 | Tax | None | 8 | Tax-loss carryforward | **0** |
| O3 | Revenue | Same | 912 | Existing contracts delivered, then renewal weakens | **3,842** |
| O3 | Normalized net margin | Same limitation | −94.74% | None | **10.34%** |
| O3 | Capex | 15,000 | 19,296 | No speculative refresh after delivery | **8,000** |
| O3 | D&A | None | 592 | Same useful lives | **1,613.64** |
| O3 | Tax | None | 8 | Tax-loss carryforward | **0** |
| O4 | Revenue | Same | 912 | Acceptance and termination conditions apply | **1,520** |
| O4 | Normalized net margin | Same limitation | −94.74% | None | **−78.92%** |
| O4 | Capex | 15,000 | 19,296 | Delivery failure removes funding and stops builds | **5,000** |
| O4 | D&A | None | 592 | Underutilized commissioned assets remain depreciable | **1,368** |
| O4 | Tax | None | 8 | Losses produce no modeled cash tax | **0** |

### Required deviation justifications

- O1 revenue is **16.12% above** the $4 billion ARR target because the target is reached early in the period and O1 adds accepted capacity during calendar 2027. Revenue is still below ending-period run-rate capacity.
- O2/O3 revenue is 3.95% below the target and 321% above the Q1 run rate because the contracted 0.3GW ramps after the valuation date.
- O4 revenue is 62% below the target because tranche acceptance fails or is delayed.
- Capex is 6.67%, 40.0%, 46.67% and 66.67% below the $15 billion FY2027 plan in O1–O4, respectively. The plan is not coterminous with period 1; O2/O3 deliberately pace construction, while O4 loses funding.
- D&A is 214%, 173%, 173% and 131% above the latest annualized run rate because the balance sheet already contains substantial construction in progress and the scenarios place billions of GPU and data-center assets into service.
- Zero period-one tax reflects the filed loss carryforward and valuation allowance. It is not a permanent zero-tax assumption.
- The improvement from the normalized Q1 loss depends on substantial fixed-cost absorption. That is a material model risk: Q1 SG&A plus R&D was $224 million, including $106 million SBC. [S4, pp. 7 and 9.]

No receipt before November 15, 2026 is counted. Because no balance sheet after September 30 is filed, the model does not invent a six-week stub receipt. Construction activity in the gap is treated as an exchange among cash, restricted cash, prepayments, debt and construction assets, while the required research-stage excess-asset amount is retained. This timing limitation matters if the September cash balance was consumed faster than corresponding assets or financing accrued.

## Assumption register

| ID | Definition and units | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| A1 | Equity hurdle | 9.56% throughout | All | 5.15% Treasury + 4.41% ERP; sourced facts, S1–S2 |
| A2 | Diluted shares | 618.353348m, constant | All | Research gross count; converts removed from debt to avoid double counting |
| A3 | Excess assets | $2,522m | O1–O4 | $3,522m unrestricted cash less $1,000m operating minimum; research judgment |
| A4 | AI revenue driver | Average IT MW × annual revenue/MW | O1–O4 | $4bn/0.3GW implies >$13.33m/MW; recent contracts approximately $22m and $40m/MW; S4 |
| A5 | Mining revenue | $20m in period 1; zero thereafter | O1–O4 | Mining being wound down; immaterial terminal contribution, S4–S5 |
| A6 | Direct cost | O1 14%→18%; O2 14%→20%; O3 14%→29%; O4 25%→24% | O1–O4 | Q1 AI direct cost was $28m/$200m = 14%; later increases are judgments for repricing, utilization and competition |
| A7 | Cash opex excluding SBC | O1 14%→10%; O2 16%→12%; O3 17%→17%; O4 30%→15% | O1–O4 | Q1 non-SBC operating overhead was elevated ahead of the ramp; operating leverage is a judgment and a major uncertainty |
| A8 | SBC expense | O1 7.5%→2.5%; O2/O3 9%→3%; O4 10%→3% of revenue | O1–O4 | Q1 SBC was $106m. It remains an expense and is never added back |
| A9 | D&A | Derived as a percentage of revenue shown in schedules | O1–O4 | Five-year GPU and 20-year building lives; Q1 annualized D&A $592m; S3–S5 |
| A10 | Capex | Explicit annual cash capex schedules | O1–O4 | $15bn remaining FY2027 plan, five-year GPU replacement and filed obsolescence risk; S3–S5 |
| A11 | Ordinary NWC | 5% of revenue; 6% in O4 | O1–O4 | Historical working capital is distorted by customer prepayments; normalized ratios are judgments |
| A12 | Customer prepayments | Explicit ending-liability schedule | O1–O4 | Opening $2.544bn; recent prepayments range from 20% of contract fees to 90% of associated GPU capex; S3–S4 |
| A13 | Other reinvestment | O1 about 1% revenue; O2 about 0.5%; O3/O4 include asset disposals | O1–O4 | Q1 used $65m for intangibles and $337m for deposits; divestment amounts are judgments capped by available assets |
| A14 | Financing share | O1/O2 60% of net investment; O3 60% initially then `L`; O4 no new positive-investment borrowing and disposition proceeds repay debt | O1–O4 | GPU facilities fund approximately 90% of associated GPU capex at 6%–9%; customer prepayments are operating liabilities, not debt; S4/S6 |
| A15 | Interest rate | O1–O3 8.5%→7%; O4 10.5%→7% | O1–O4 | Filed nonconvertible/project debt ranges approximately 7.09%–10.70%; 7% is the sustainable refinancing judgment; S3 debt table |
| A16 | Tax | Opening $1.7317bn tax-loss carryforward, then 21% | O1–O4 | S5 Note 28; jurisdictional restrictions are not disclosed sufficiently for a more precise schedule |
| A17 | Terminal growth | O1 2.5%; O2 1.5%; O3/O4 1.0% | O1–O4 | Judgments below nominal economic growth for paths lacking a structural moat |
| A18 | Terminal fade | Period-five ratios are “pre-fade”; base uses period-ten ratios | O1–O4 | Signed-contract lock-in principally ends around 2031, so time-boxed excess returns are not perpetuated |
| A19 | Owner shortfalls | Negative owner cash discounted at `r`; no share-count change | O1–O4 | Required policy treatment |
| A20 | Acquisitions/dividends | None | All | Mirantis is already in the opening assets and is not expected to be material in FY2027; acquisitions and dividends are not forecast separately |

## O1 — Platform compounding

O1 averages 250 IT MW in period 1 and 1,335 MW by period 10. Revenue per MW fades from $18.5 million to $17.4 million, recognizing increased supply and the expiry of initial contracts. Revenue grows from $4.645 billion to $23.229 billion. Owner cash turns positive in period 3 and reaches a 15.1% margin in period 10.

**Value: $54.69 per share; $37.39 with net borrowing set to zero.**

### Income statement

| P | End date | IT MW | Rev./MW | Revenue | Direct cost | Cash opex | SBC | D&A | EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 250 | 18.5 | 4,645.00 | 650.30 | 650.30 | 348.38 | 1,858.00 | 1,138.02 | 294.36 | 0.00 | 843.67 |
| 2 | 2028-11-15 | 620 | 19.3 | 11,966.00 | 1,675.24 | 1,316.26 | 598.30 | 5,025.72 | 3,350.48 | 841.60 | 340.38 | 2,168.50 |
| 3 | 2029-11-15 | 850 | 19.5 | 16,575.00 | 2,403.38 | 1,657.50 | 663.00 | 7,127.25 | 4,723.88 | 1,043.70 | 772.84 | 2,907.34 |
| 4 | 2030-11-15 | 1,000 | 19.2 | 19,200.00 | 2,880.00 | 1,728.00 | 672.00 | 8,256.00 | 5,664.00 | 1,090.42 | 960.45 | 3,613.13 |
| 5 | 2031-11-15 | 1,100 | 18.8 | 20,680.00 | 3,205.40 | 1,757.80 | 620.40 | 8,789.00 | 6,307.40 | 1,168.84 | 1,079.10 | 4,059.46 |
| 6 | 2032-11-15 | 1,180 | 18.4 | 21,712.00 | 3,473.92 | 1,845.52 | 607.94 | 9,119.04 | 6,665.58 | 1,227.30 | 1,142.04 | 4,296.25 |
| 7 | 2033-11-15 | 1,240 | 18.0 | 22,320.00 | 3,682.80 | 2,008.80 | 602.64 | 9,262.80 | 6,762.96 | 1,279.78 | 1,151.47 | 4,331.71 |
| 8 | 2034-11-15 | 1,280 | 17.7 | 22,656.00 | 3,851.52 | 2,152.32 | 589.06 | 9,288.96 | 6,774.14 | 1,334.00 | 1,142.43 | 4,297.72 |
| 9 | 2035-11-15 | 1,310 | 17.5 | 22,925.00 | 4,011.88 | 2,292.50 | 573.12 | 9,284.62 | 6,762.88 | 1,395.08 | 1,127.24 | 4,240.56 |
| 10 | 2036-11-15 | 1,335 | 17.4 | 23,229.00 | 4,181.22 | 2,322.90 | 580.72 | 9,291.60 | 6,852.56 | 1,464.72 | 1,131.45 | 4,256.39 |

### Owner-cash bridge

| P | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash | Margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 843.67 | 1,858.00 | (14,000) | 426.75 | (46.45) | 7,057.02 | **(3,861.01)** | −83.1% |
| 2 | 2,168.50 | 5,025.72 | (11,000) | 433.95 | (119.66) | 3,395.99 | **(95.50)** | −0.8% |
| 3 | 2,907.34 | 7,127.25 | (10,000) | 269.55 | (165.75) | 1,661.37 | **1,799.76** | 10.9% |
| 4 | 3,613.13 | 8,256.00 | (10,000) | 68.75 | (192.00) | 1,120.35 | **2,866.23** | 14.9% |
| 5 | 4,059.46 | 8,789.00 | (10,000) | 26.00 | (206.80) | 835.08 | **3,502.74** | 16.9% |
| 6 | 4,296.25 | 9,119.04 | (10,200) | 48.40 | (217.12) | 749.81 | **3,796.37** | 17.5% |
| 7 | 4,331.71 | 9,262.80 | (10,400) | 69.60 | (223.20) | 774.48 | **3,815.39** | 17.1% |
| 8 | 4,297.72 | 9,288.96 | (10,600) | 83.20 | (226.56) | 872.64 | **3,715.96** | 16.4% |
| 9 | 4,240.56 | 9,284.62 | (10,800) | 86.55 | (229.25) | 994.84 | **3,577.33** | 15.6% |
| 10 | 4,256.39 | 9,291.60 | (11,000) | 84.80 | (232.29) | 1,113.53 | **3,514.03** | 15.1% |

A positive amount in the “− WC investment” column means the modeled increase in customer prepayments exceeds ordinary working-capital investment and therefore supplies cash.

### Operating balance sheet

| P | Minimum cash | PP&E | Ordinary NWC | Customer prepayments | Other operating assets | Debt | Invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,000 | 24,509.22 | 232.25 | (3,500) | 1,841.22 | 10,520.02 | 24,082.70 |
| 2 | 1,000 | 30,543.34 | 598.30 | (4,300) | 1,901.06 | 13,916.01 | 29,742.69 |
| 3 | 1,000 | 33,498.96 | 828.75 | (4,800) | 1,983.93 | 15,577.38 | 32,511.64 |
| 4 | 1,000 | 35,338.96 | 960.00 | (5,000) | 2,079.93 | 16,697.73 | 34,378.89 |
| 5 | 1,000 | 36,653.36 | 1,034.00 | (5,100) | 2,183.33 | 17,532.81 | 35,770.69 |
| 6 | 1,000 | 37,842.88 | 1,085.60 | (5,200) | 2,291.89 | 18,282.62 | 37,020.37 |
| 7 | 1,000 | 39,091.68 | 1,116.00 | (5,300) | 2,403.49 | 19,057.10 | 38,311.17 |
| 8 | 1,000 | 40,516.00 | 1,132.80 | (5,400) | 2,516.77 | 19,929.74 | 39,765.57 |
| 9 | 1,000 | 42,146.00 | 1,146.25 | (5,500) | 2,631.40 | 20,924.59 | 41,423.64 |
| 10 | 1,000 | 43,970.54 | 1,161.45 | (5,600) | 2,747.54 | 22,038.12 | 43,279.54 |

## O2 — Contract harvest

O2 delivers the initial 0.3GW but does not build the broad pipeline. Average capacity peaks at 300 IT MW. Revenue per MW fades from $18.2 million to $13.7 million as initial contracts expire. Owner cash becomes positive in period 2 and settles at 10.9% of revenue.

**Value: $7.69 per share; $4.96 with net borrowing set to zero.**

### Income statement

| P | End date | IT MW | Rev./MW | Revenue | Direct cost | Cash opex | SBC | D&A | EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 210 | 18.2 | 3,842.00 | 537.88 | 614.72 | 345.78 | 1,613.64 | 729.98 | 294.36 | 0.00 | 435.62 |
| 2 | 2028-11-15 | 300 | 17.5 | 5,250.00 | 761.25 | 682.50 | 315.00 | 2,415.00 | 1,076.25 | 624.50 | 0.00 | 451.75 |
| 3 | 2029-11-15 | 300 | 16.5 | 4,950.00 | 742.50 | 594.00 | 247.50 | 2,376.00 | 990.00 | 634.14 | 0.00 | 355.86 |
| 4 | 2030-11-15 | 295 | 15.5 | 4,572.50 | 731.60 | 548.70 | 205.76 | 2,194.80 | 891.64 | 580.68 | 0.00 | 310.96 |
| 5 | 2031-11-15 | 290 | 14.8 | 4,292.00 | 729.64 | 515.04 | 171.68 | 1,974.32 | 901.32 | 555.87 | 35.27 | 310.18 |
| 6 | 2032-11-15 | 285 | 14.3 | 4,075.50 | 733.59 | 489.06 | 142.64 | 1,793.22 | 916.99 | 527.86 | 81.72 | 307.41 |
| 7 | 2033-11-15 | 280 | 14.0 | 3,920.00 | 744.80 | 470.40 | 117.60 | 1,646.40 | 940.80 | 499.14 | 92.75 | 348.91 |
| 8 | 2034-11-15 | 278 | 13.8 | 3,836.40 | 767.28 | 460.37 | 115.09 | 1,534.56 | 959.10 | 478.79 | 100.86 | 379.44 |
| 9 | 2035-11-15 | 278 | 13.7 | 3,808.60 | 761.72 | 457.03 | 114.26 | 1,447.27 | 1,028.32 | 467.47 | 117.78 | 443.07 |
| 10 | 2036-11-15 | 280 | 13.7 | 3,836.00 | 767.20 | 460.32 | 115.08 | 1,419.32 | 1,074.08 | 466.23 | 127.65 | 480.20 |

### Owner-cash bridge

| P | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash | Margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 435.62 | 1,613.64 | (9,000) | 166.90 | (19.21) | 4,343.20 | **(2,459.84)** | −64.0% |
| 2 | 451.75 | 2,415.00 | (3,000) | (470.40) | (26.25) | 648.99 | **19.09** | 0.4% |
| 3 | 355.86 | 2,376.00 | (1,500) | (585.00) | (24.75) | (159.75) | **462.36** | 9.3% |
| 4 | 310.96 | 2,194.80 | (1,000) | (581.12) | (22.86) | (354.49) | **547.28** | 12.0% |
| 5 | 310.18 | 1,974.32 | (800) | (485.98) | (21.46) | (400.13) | **576.94** | 13.4% |
| 6 | 307.41 | 1,793.22 | (800) | (289.18) | (20.38) | (410.20) | **580.88** | 14.3% |
| 7 | 348.91 | 1,646.40 | (1,000) | (142.22) | (19.60) | (290.74) | **542.74** | 13.8% |
| 8 | 379.44 | 1,534.56 | (1,200) | (45.82) | (19.18) | (161.73) | **487.27** | 12.7% |
| 9 | 443.07 | 1,447.27 | (1,400) | 1.39 | (19.04) | (17.77) | **454.92** | 11.9% |
| 10 | 480.20 | 1,419.32 | (1,550) | (1.37) | (19.18) | 90.74 | **419.71** | 10.9% |

### Operating balance sheet

| P | Minimum cash | PP&E | Ordinary NWC | Customer prepayments | Other operating assets | Debt | Invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,000 | 19,749.57 | 192.10 | (3,200) | 1,818.00 | 7,806.20 | 19,559.67 |
| 2 | 1,000 | 20,360.82 | 262.50 | (2,800) | 1,818.00 | 8,455.19 | 20,641.32 |
| 3 | 1,000 | 19,509.57 | 247.50 | (2,200) | 1,818.00 | 8,295.44 | 20,375.07 |
| 4 | 1,000 | 18,337.63 | 228.62 | (1,600) | 1,818.00 | 7,940.95 | 19,784.26 |
| 5 | 1,000 | 17,184.77 | 214.60 | (1,100) | 1,818.00 | 7,540.82 | 19,117.37 |
| 6 | 1,000 | 16,211.93 | 203.78 | (800) | 1,818.00 | 7,130.62 | 18,433.70 |
| 7 | 1,000 | 15,585.13 | 196.00 | (650) | 1,818.00 | 6,839.88 | 17,949.13 |
| 8 | 1,000 | 15,269.75 | 191.82 | (600) | 1,818.00 | 6,678.14 | 17,679.57 |
| 9 | 1,000 | 15,241.53 | 190.43 | (600) | 1,818.00 | 6,660.37 | 17,649.96 |
| 10 | 1,000 | 15,391.39 | 191.80 | (600) | 1,818.00 | 6,751.11 | 17,801.19 |

## O3 — Renewal squeeze

O3 delivers current contracts but older hardware loses pricing. Capacity falls from 300 IT MW to 160 MW and revenue per MW from $18.2 million to $8.1 million. Periods 3–6 include $1.3 billion of net asset-disposal receipts. Owner cash ends at **−10.1%**, at the adverse edge of the Weigh-stage range.

**Unfloored value: −$0.63 per share; reported value: $0. Net borrowing set to zero also produces $0.**

### Income statement

| P | End date | IT MW | Rev./MW | Revenue | Direct cost | Cash opex | SBC | D&A | EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 210 | 18.2 | 3,842.00 | 537.88 | 653.14 | 345.78 | 1,613.64 | 691.56 | 294.36 | 0.00 | 397.20 |
| 2 | 2028-11-15 | 300 | 17.5 | 5,250.00 | 761.25 | 735.00 | 315.00 | 2,520.00 | 918.75 | 576.50 | 0.00 | 342.25 |
| 3 | 2029-11-15 | 300 | 15.0 | 4,500.00 | 720.00 | 630.00 | 225.00 | 2,340.00 | 585.00 | 575.41 | 0.00 | 9.59 |
| 4 | 2030-11-15 | 285 | 12.0 | 3,420.00 | 615.60 | 513.00 | 136.80 | 1,846.80 | 307.80 | 474.56 | 0.00 | (166.76) |
| 5 | 2031-11-15 | 250 | 10.0 | 2,500.00 | 550.00 | 400.00 | 87.50 | 1,300.00 | 162.50 | 416.52 | 0.00 | (254.02) |
| 6 | 2032-11-15 | 210 | 9.0 | 1,890.00 | 472.50 | 321.30 | 56.70 | 907.20 | 132.30 | 379.06 | 0.00 | (246.76) |
| 7 | 2033-11-15 | 180 | 8.5 | 1,530.00 | 428.40 | 275.40 | 45.90 | 657.90 | 122.40 | 359.47 | 0.00 | (237.07) |
| 8 | 2034-11-15 | 165 | 8.0 | 1,320.00 | 396.00 | 237.60 | 39.60 | 501.60 | 145.20 | 355.07 | 0.00 | (209.87) |
| 9 | 2035-11-15 | 160 | 8.0 | 1,280.00 | 384.00 | 224.00 | 38.40 | 435.20 | 198.40 | 357.27 | 0.00 | (158.87) |
| 10 | 2036-11-15 | 160 | 8.1 | 1,296.00 | 375.84 | 220.32 | 38.88 | 414.72 | 246.24 | 362.07 | 0.00 | (115.83) |

### Owner-cash bridge

| P | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash | Margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 397.20 | 1,613.64 | (8,000) | 166.90 | (19.21) | 3,743.20 | **(2,098.26)** | −54.6% |
| 2 | 342.25 | 2,520.00 | (2,500) | (770.40) | (26.25) | 465.99 | **31.59** | 0.6% |
| 3 | 9.59 | 2,340.00 | (1,000) | (662.50) | 400.00 | (892.71) | **194.37** | 4.3% |
| 4 | (166.76) | 1,846.80 | (600) | (646.00) | 400.00 | (829.17) | **4.87** | 0.1% |
| 5 | (254.02) | 1,300.00 | (500) | (454.00) | 300.00 | (535.21) | **(143.24)** | −5.7% |
| 6 | (246.76) | 907.20 | (500) | (269.50) | 200.00 | (279.79) | **(188.84)** | −10.0% |
| 7 | (237.07) | 657.90 | (500) | (82.00) | — | (62.88) | **(224.06)** | −14.6% |
| 8 | (209.87) | 501.60 | (500) | (39.50) | — | 31.40 | **(216.37)** | −16.4% |
| 9 | (158.87) | 435.20 | (500) | (18.00) | — | 68.60 | **(173.07)** | −13.5% |
| 10 | (115.83) | 414.72 | (500) | (0.80) | — | 71.32 | **(130.59)** | −10.1% |

### Operating balance sheet

| P | Minimum cash | PP&E | Ordinary NWC | Customer prepayments | Other operating assets | Debt | Invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,000 | 18,749.57 | 192.10 | (3,200) | 1,818.00 | 7,206.20 | 18,559.67 |
| 2 | 1,000 | 18,755.82 | 262.50 | (2,500) | 1,818.00 | 7,672.19 | 19,336.32 |
| 3 | 1,000 | 17,438.32 | 225.00 | (1,800) | 1,395.50 | 6,779.48 | 18,258.82 |
| 4 | 1,000 | 16,208.62 | 171.00 | (1,100) | 978.40 | 5,950.31 | 17,258.02 |
| 5 | 1,000 | 15,421.12 | 125.00 | (600) | 665.90 | 5,415.10 | 16,612.02 |
| 6 | 1,000 | 15,023.37 | 94.50 | (300) | 456.45 | 5,135.31 | 16,274.32 |
| 7 | 1,000 | 14,873.12 | 76.50 | (200) | 448.80 | 5,072.43 | 16,198.42 |
| 8 | 1,000 | 14,878.12 | 66.00 | (150) | 442.20 | 5,103.83 | 16,236.32 |
| 9 | 1,000 | 14,949.32 | 64.00 | (130) | 435.80 | 5,172.43 | 16,319.12 |
| 10 | 1,000 | 15,041.08 | 64.80 | (130) | 429.32 | 5,243.75 | 16,405.20 |

## O4 — Delivery breach

O4 recognizes only $1.5 billion AI revenue in period 1, incurs remediation and loses access to new positive-investment borrowing. Asset-disposal proceeds repay debt in periods 2–4. Surviving capacity recovers, but the initial loss is not offset by the later terminal value.

**Unfloored value: −$1.91 per share; reported value: $0. Net borrowing set to zero also produces $0.**

### Income statement

| P | End date | IT MW | Rev./MW | Revenue | Direct cost | Cash opex | SBC | D&A | EBIT | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 100 | 15.0 | 1,520.00 | 380.00 | 456.00 | 152.00 | 1,368.00 | (836.00) | 363.62 | 0.00 | (1,199.62) |
| 2 | 2028-11-15 | 160 | 14.0 | 2,240.00 | 492.80 | 492.80 | 156.80 | 1,568.00 | (470.40) | 346.30 | 0.00 | (816.70) |
| 3 | 2029-11-15 | 200 | 14.0 | 2,800.00 | 560.00 | 504.00 | 140.00 | 1,540.00 | 56.00 | 282.44 | 0.00 | (226.44) |
| 4 | 2030-11-15 | 210 | 13.5 | 2,835.00 | 567.00 | 453.60 | 113.40 | 1,360.80 | 340.20 | 162.54 | 0.00 | 177.66 |
| 5 | 2031-11-15 | 205 | 13.0 | 2,665.00 | 559.65 | 399.75 | 93.28 | 1,172.60 | 439.72 | 93.85 | 0.00 | 345.88 |
| 6 | 2032-11-15 | 200 | 12.5 | 2,500.00 | 550.00 | 375.00 | 75.00 | 1,000.00 | 500.00 | 87.98 | 0.00 | 412.02 |
| 7 | 2033-11-15 | 195 | 12.0 | 2,340.00 | 538.20 | 351.00 | 70.20 | 865.80 | 514.80 | 82.12 | 0.00 | 432.68 |
| 8 | 2034-11-15 | 190 | 11.8 | 2,242.00 | 538.08 | 336.30 | 67.26 | 784.70 | 515.66 | 82.12 | 0.00 | 433.54 |
| 9 | 2035-11-15 | 188 | 11.8 | 2,218.40 | 532.42 | 332.76 | 66.55 | 732.07 | 554.60 | 82.12 | 0.00 | 472.48 |
| 10 | 2036-11-15 | 188 | 11.9 | 2,237.20 | 536.93 | 335.58 | 67.12 | 715.90 | 581.67 | 82.12 | 0.00 | 499.56 |

### Owner-cash bridge

| P | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash | Margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (1,199.62) | 1,368.00 | (5,000) | (932.20) | — | — | **(5,763.82)** | −379.2% |
| 2 | (816.70) | 1,568.00 | (1,000) | (1,043.20) | 800.00 | (324.80) | **(816.70)** | −36.5% |
| 3 | (226.44) | 1,540.00 | (600) | (433.60) | 600.00 | (1,106.40) | **(226.44)** | −8.1% |
| 4 | 177.66 | 1,360.80 | (500) | (202.10) | 200.00 | (858.70) | **177.66** | 6.3% |
| 5 | 345.88 | 1,172.60 | (500) | (89.80) | — | — | **928.68** | 34.8% |
| 6 | 412.02 | 1,000.00 | (600) | (40.10) | — | — | **771.92** | 30.9% |
| 7 | 432.68 | 865.80 | (700) | (20.40) | — | — | **578.08** | 24.7% |
| 8 | 433.54 | 784.70 | (800) | (14.12) | — | — | **404.12** | 18.0% |
| 9 | 472.48 | 732.07 | (900) | 1.42 | — | — | **305.97** | 13.8% |
| 10 | 499.56 | 715.90 | (1,000) | (1.13) | — | — | **214.33** | 9.6% |

### Operating balance sheet

| P | Minimum cash | PP&E | Ordinary NWC | Customer prepayments | Other operating assets | Debt | Invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,000 | 15,983.60 | 91.20 | (2,000) | 1,810.40 | 3,463.00 | 16,885.20 |
| 2 | 1,000 | 15,426.80 | 134.40 | (1,000) | 999.20 | 3,138.20 | 16,560.40 |
| 3 | 1,000 | 14,500.80 | 168.00 | (600) | 385.20 | 2,031.80 | 15,454.00 |
| 4 | 1,000 | 13,654.18 | 170.10 | (400) | 171.02 | 1,173.10 | 14,595.30 |
| 5 | 1,000 | 12,994.90 | 159.90 | (300) | 157.70 | 1,173.10 | 14,012.50 |
| 6 | 1,000 | 12,607.40 | 150.00 | (250) | 145.20 | 1,173.10 | 13,652.60 |
| 7 | 1,000 | 12,453.30 | 140.40 | (220) | 133.50 | 1,173.10 | 13,507.20 |
| 8 | 1,000 | 12,479.81 | 134.52 | (200) | 122.29 | 1,173.10 | 13,536.62 |
| 9 | 1,000 | 12,658.83 | 133.10 | (200) | 111.20 | 1,173.10 | 13,703.13 |
| 10 | 1,000 | 12,954.11 | 134.23 | (200) | 100.01 | 1,173.10 | 13,988.36 |

## O5 — Capital restructuring

O5 is valued as a recovery mechanism rather than a going-concern DCF.

| Recovery item | Recovery assumption | Recovery |
|---|---:|---:|
| Unrestricted cash | 100% of $3,522m | 3,522.00 |
| Restricted cash | 100% of $2,256m, available only within the creditor waterfall | 2,256.00 |
| PP&E | 40% of $12,344m | 4,937.60 |
| Other assets | 50% of $2,010m | 1,005.00 |
| Derivatives and assets held for sale | 100% of $410m + $70m | 480.00 |
| **Gross recovery** |  | **12,200.60** |
| Restructuring costs | 5% judgment | (610.03) |
| Balance-sheet liabilities | September 30, 2026 | (15,497.00) |
| **Unfloored common recovery** |  | **(3,906.43)** |
| **Unfloored per share** | 618.353348m shares | **−$6.32** |
| **Reported common value after floor** |  | **$0** |

The PP&E and other-asset recovery percentages are labeled judgments, not filed liquidation values. The adverse discount is supported directionally by customer-specific hardware, liens and guarantees, rapid obsolescence and FY2026’s $638.8 million impairment, but the actual secured-claim waterfall is not public. A higher asset recovery would first accrue to creditors until the $3.906 billion modeled deficit is closed.

## Terminal economics and valuation

Terminal owner cash is calculated from period 10 grown by `g`, using period-ten operating and capex ratios. The model does not capitalize the initial contract margins indefinitely.

| Outcome | `g` | Terminal revenue | EBIT margin | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Terminal owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2.5% | 23,809.72 | 29.5% | 9,523.89 | 11,275.00 | (110.96) | 238.10 | 1,878.24 | 1,126.95 | 3,578.85 |
| O2 | 1.5% | 3,893.54 | 28.0% | 1,440.61 | 1,573.25 | (6.12) | 19.47 | 145.98 | 87.59 | 429.52 |
| O3 | 1.0% | 1,308.96 | 19.0% | 418.87 | 505.00 | (0.65) | — | 85.48 | 70.82 | (133.02) |
| O4 | 1.0% | 2,259.57 | 26.0% | 723.06 | 1,010.00 | (0.66) | — | 286.28 | — | 112.96 |

| Outcome | Terminal NOPAT | Reinvestment rate | `g / reinvestment rate` | Balance-sheet ΔIC | Balance-sheet RONIC | `r` |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 5,548.86 | 33.8% | **7.4%** | 1,878.24 | **7.4%** | 9.56% |
| O2 | 861.25 | 17.0% | **8.8%** | 145.98 | **8.8%** | 9.56% |
| O3 | 196.47 | 43.5% | **2.3%** | 85.48 | **2.3%** | 9.56% |
| O4 | 464.12 | 61.7% | **1.6%** | 286.28 | **1.6%** | 9.56% |

All terminal returns are below `r`. No terminal value therefore requires a moat to preserve excess returns beyond period 10. The time-boxed reserved-capacity switching cost ends with contract expiry, principally around 2031. Outcome-dependent grid rights affect capacity and probabilities but are not used to support terminal excess returns.

Period-ten revenue growth is already within approximately two percentage points of `g` in every outcome.

### DCF bridge and sensitivities

| Outcome | PV of periods 1–10 owner cash | Terminal value at period 10 | PV of terminal value | Excess assets | Unfloored equity value | Per share | Net borrowing = 0 | `r − 100bp` | `r + 100bp` | Period-five ratios retained in terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 10,954.95 | 50,691.94 | 20,343.17 | 2,522 | 33,820.12 | **54.69** | **37.39** | 65.17 | 46.84 | 57.74 |
| O2 | 93.09 | 5,329.04 | 2,138.60 | 2,522 | 4,753.69 | **7.69** | **4.96** | 8.73 | 6.87 | 9.81 |
| O3 | (2,288.58) | (1,553.97) | (623.62) | 2,522 | (390.20) | **0; −0.63 unfloored** | 0 | 0 | 0 | 0 |
| O4 | (4,235.21) | 1,319.68 | 529.60 | 2,522 | (1,183.61) | **0; −1.91 unfloored** | 0 | 0 | 0 | 3.23 |
| O5 | Recovery valuation | — | — | Included in waterfall | (3,906.43) | **0; −6.32 unfloored** | 0 | — | — | — |

The O4 pre-fade sensitivity is positive because period-five capex is temporarily well below D&A. It is not the base case: holding that harvest ratio perpetually would contradict the filed five-year GPU life and the need to refresh hardware.

The net-borrowing-zero sensitivity holds the if-converted opening debt constant, charges its interest, and sets all future net borrowing and repayments to zero. It is not an unlevered enterprise DCF.

## Limitations

- Customer-level pricing, utilization, GPU mix, prepayment release, service credits and termination provisions remain undisclosed.
- Segment D&A, segment assets and site-level operating costs are unavailable. The schedules infer them from filed useful lives, consolidated balances and current direct costs.
- The 618.353 million count is deliberately gross. Capped-call offsets and future NVIDIA cash proceeds could reduce effective dilution, but including them without a consistent exercise/conversion model would risk double counting.
- Tax losses span several jurisdictions. The model uses the filed aggregate loss carryforward and a 21% rate after exhaustion; actual utilization may be slower.
- The September 30 balance sheet predates valuation by 46 days. No public filing establishes the intervening construction, financing and prepayment movements.
- O5 recovery percentages and restructuring costs are judgments because lien-level appraisals and guarantee claims are not public.
- The weighted $20.42 is a probability-weighted scenario value, not a statistical expectation or a market-price inference.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 — First forward DCF for repeated, contract-backed platform expansion | O1 | 32% → 32% | Not previously modeled → **$54.69** |
| M2 — First forward DCF for operating the funded initial contract book without broad expansion | O2 | 38% → 38% | Not previously modeled → **$7.69** |
| M3 — First forward DCF for renewal repricing and asset disposals | O3 | 15% → 15% | Not previously modeled → **$0; −$0.63 unfloored** |
| M4 — First forward DCF for a solvent delivery breach and remediation | O4 | 10% → 10% | Not previously modeled → **$0; −$1.91 unfloored** |
| M5 — Recovery waterfall for restructuring rather than a going-concern terminal value | O5 | 5% → 5% | Not previously modeled → **$0; −$6.32 unfloored** |

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | 32% | **$54.69** |
| O2 | Contract harvest | 38% | **$7.69** |
| O3 | Renewal squeeze | 15% | **$0.00** |
| O4 | Delivery breach | 10% | **$0.00** |
| O5 | Capital restructuring | 5% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$20.42** |