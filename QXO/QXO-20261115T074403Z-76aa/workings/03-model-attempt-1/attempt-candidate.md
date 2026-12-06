**Constants —** `r = 9.56% = 5.15%` U.S. Treasury nominal 10-year par yield on November 13, 2026 ([Treasury, Daily Treasury Par Yield Curve Rates, 11/13/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41%` Damodaran implied U.S. ERP on November 1, 2026, trailing 12 months with adjusted payout ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date **November 15, 2026**; diluted shares **1,717.159 million**; model excess assets **$205 million** = research-stage $228 million less the known $23 million preferred dividend paid after September 30; `L = 33.27% = $9,170m debt / $27,565m operating invested capital`; schedules are **USD millions except per-share values**. Sources retrieved November 15, 2026, 02:38 CST.

`F` means sourced fact, `D` derived amount, and `J` judgment. Decimal arithmetic passed the required `0.1 + 0.2 = 0.3` test. Calculations are reproduced in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/QXO/QXO-20261115T074403Z-76aa/workings/03-model-dcf.ps1).

## Source register

- **S1 — QXO Q3 2026 Form 10-Q.** Cover; balance sheet p. 4; cash flows p. 10; intangibles pp. 13–14; segment information pp. 26–27; equity and preferred securities pp. 28–32; SBC pp. 34–36; debt and ABL pp. 37–41; MD&A pp. 44–50. [SEC filing](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm). Retrieved November 15, 2026, 02:38 CST.
- **S2 — QXO Q3 2026 earnings release.** Summary-results table pp. 1–2; cash-flow statement pp. 6–7; adjusted-income and adjusted-EBITDA reconciliations pp. 9–11. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073410/qxoq3-26earningsrelease.htm). Retrieved November 15, 2026, 02:38 CST.
- **S3 — QXO Q2 2026 earnings release.** Six-month cash-flow statement p. 8 and non-GAAP reconciliations pp. 10–12. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/1236275/000162828026056734/qxoq2-26earningsrelease.htm). Retrieved November 15, 2026, 02:38 CST.
- **S4 — Beacon 2024 Form 10-K.** Business and industry pp. 4–12; MD&A and financial statements pp. 22–44. [SEC filing](https://www.sec.gov/Archives/edgar/data/1124941/000112494125000021/becn-20241231.htm). Retrieved November 15, 2026, 02:38 CST.
- **S5 — TopBuild 2025 Form 10-K.** Business pp. 4–7; segment results and financial statements pp. 54 and 64. [SEC filing](https://www.sec.gov/Archives/edgar/data/1633931/000110465926020481/bld-20251231x10k.htm). Retrieved November 15, 2026, 02:38 CST.
- **S6 — CBO, The Budget and Economic Outlook: 2026 to 2036.** “Projections at a Glance,” “Outlook for Output Growth,” and “Outlook for Inflation.” [CBO publication](https://www.cbo.gov/publication/62105). Retrieved November 15, 2026, 02:38 CST.

## Period 1

QXO provides no conventional 2026–2027 revenue, margin, capex, D&A or tax guidance. Its published targets are $4 billion of adjusted EBITDA from currently owned businesses and up to $1.5 billion from acquisitions by 2030, not period-1 guidance. [S1, MD&A pp. 44–45.]

The latest-quarter diagnostics are:

- Revenue: Q3 $4,895m × 4 = **$19,580m D**.
- Adjusted-EBITDA margin: $557m / $4,895m = **11.38% D**.
- Capex: `(9M $111m − 6M $54m) × 4 = $228m`, or **1.16% of annualized revenue D**.
- D&A: `[(9M depreciation $188m + amortization $545m) − (6M $105m + $257m)] × 4 = $1,484m`, or **7.58% D**.
- Adjusted effective tax rate: **26.3% F**. [S1–S3.]

| Outcome | Line | Company guidance | Latest-quarter annualized run rate | Period-1 target or signed contract | Modeled period 1 |
|---|---|---:|---:|---:|---:|
| O1 | Revenue | None | $19,580 | None | $20,641.1 |
| O1 | Adjusted-EBITDA margin | None | 11.38% | None | 12.50% |
| O1 | Capex | None | $228 / 1.16% | None | $268.3 / 1.30% |
| O1 | D&A | None | $1,484 / 7.58% | None | $1,486.2 / 7.20% |
| O1 | Tax rate | None | 26.30% | None | 26.30% |
| O2 | Revenue | None | $19,580 | None | $20,175.3 |
| O2 | Adjusted-EBITDA margin | None | 11.38% | None | 12.00% |
| O2 | Capex | None | $228 / 1.16% | None | $242.1 / 1.20% |
| O2 | D&A | None | $1,484 / 7.58% | None | $1,452.6 / 7.20% |
| O2 | Tax rate | None | 26.30% | None | 26.30% |
| O3 | Revenue | None | $19,580 | None | $19,695.4 |
| O3 | Adjusted-EBITDA margin | None | 11.38% | None | 11.30% |
| O3 | Capex | None | $228 / 1.16% | None | $216.6 / 1.10% |
| O3 | D&A | None | $1,484 / 7.58% | None | $1,418.1 / 7.20% |
| O3 | Tax rate | None | 26.30% | None | 26.30% |
| O4 | Revenue | None | $19,580 | None | $18,617.2 |
| O4 | Adjusted-EBITDA margin | None | 11.38% | None | 8.50% |
| O4 | Capex | None | $228 / 1.16% | None | $186.2 / 1.00% |
| O4 | D&A | None | $1,484 / 7.58% | None | $1,340.4 / 7.20% |
| O4 | Tax rate | None | 26.30% | None | 26.30% |
| O5 | Revenue | None | $19,580 | None | $18,372.4 |
| O5 | Adjusted-EBITDA margin | None | 11.38% | None | 5.50% |
| O5 | Capex | None | $228 / 1.16% | None | $147.0 / 0.80% |
| O5 | D&A | None | $1,484 / 7.58% | None | $1,322.8 / 7.20% |
| O5 | Tax rate | None | 26.30% | None | 0%, because pretax income is negative |

Period 1 covers November 16, 2026 through November 15, 2027. Because QXO has disclosed only one quarter containing all three acquired platforms and no quarterly guidance, the annual scenario run rate is apportioned by days rather than imposing unsupported seasonality—a judgment and limitation.

| Outcome | Nov. 16–Dec. 31, 2026 | Jan. 1–Sept. 30, 2027 | Oct. 1–Nov. 15, 2027 | Total |
|---|---:|---:|---:|---:|
| O1 | $2,601.3 | $15,438.4 | $2,601.3 | $20,641.1 |
| O2 | $2,542.6 | $15,090.0 | $2,542.6 | $20,175.3 |
| O3 | $2,482.2 | $14,731.1 | $2,482.2 | $19,695.4 |
| O4 | $2,346.3 | $13,924.6 | $2,346.3 | $18,617.2 |
| O5 | $2,315.4 | $13,741.5 | $2,315.4 | $18,372.4 |

O1 capex is 11.64% above the Q3 run rate because the compounder path adds capacity. O4’s margin is 25.30% below the run rate and capex 14.12% lower because integration disruption causes lost operating leverage and project deferral. O5’s margin is 51.67% lower, capex 31.30% lower and tax zero because demand and integration impairment produce losses and emergency cash preservation. These are outcome conditions, not generalized sensitivities.

## O1 — Tuck-in compounder

The operating platform reaches approximately the management EBITDA target while QXO invests 8% of revenue in tuck-ins in periods 1–4. The modeled value is **$16.44 per share**, or **$15.58 with net borrowing set to zero**.

| P | End date | Roofing | Insulation | Complementary | Software | Revenue | EBITDA | SBC | D&A | EBIT | Interest | Tax | Preferred dividends | Common NI | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 8,303.4 | 6,970.6 | 5,307.2 | 60.0 | 20,641.1 | 2,580.1 | 247.7 | 1,486.2 | 846.3 | 592.4 | 66.8 | 174.1 | 13.0 | 268.3 | (3.6) | 1,651.3 | 143.0 | (273.8) |
| 2 | 2028-11-15 | 9,714.9 | 8,016.1 | 6,368.6 | 61.2 | 24,160.9 | 3,382.5 | 241.6 | 1,642.9 | 1,498.0 | 601.6 | 235.7 | 158.3 | 502.3 | 314.1 | 424.8 | 1,932.9 | 342.2 | (184.2) |
| 3 | 2029-11-15 | 11,269.3 | 9,138.4 | 7,515.0 | 62.7 | 27,985.4 | 4,337.7 | 223.9 | 1,791.1 | 2,322.8 | 617.9 | 448.4 | 142.5 | 1,114.0 | 363.8 | 433.8 | 2,238.8 | 414.3 | 282.9 |
| 4 | 2030-11-15 | 12,959.7 | 10,326.4 | 8,867.7 | 64.6 | 32,218.4 | 5,444.9 | 225.5 | 1,933.1 | 3,286.3 | 639.4 | 696.1 | 142.5 | 1,808.2 | 418.8 | 452.7 | 2,577.5 | 504.3 | 796.6 |
| 5 | 2031-11-15 | 14,126.1 | 11,152.5 | 9,754.5 | 66.6 | 35,099.6 | 5,791.4 | 245.7 | 1,825.2 | 3,720.6 | 666.2 | 794.1 | 142.5 | 2,117.8 | 491.4 | 298.1 | 1,755.0 | 239.3 | 1,637.8 |
| 6 | 2032-11-15 | 15,114.9 | 11,877.4 | 10,534.8 | 68.7 | 37,595.8 | 5,940.1 | 263.2 | 1,691.8 | 3,985.2 | 675.8 | 843.9 | 142.5 | 2,323.0 | 563.9 | 266.8 | 1,127.9 | 88.8 | 2,144.9 |
| 7 | 2033-11-15 | 16,021.8 | 12,530.7 | 11,219.6 | 71.0 | 39,843.1 | 5,976.5 | 259.0 | 1,514.0 | 4,203.4 | 681.4 | 880.5 | 142.5 | 2,499.1 | 617.6 | 223.7 | 597.6 | (25.0) | 2,549.2 |
| 8 | 2034-11-15 | 16,822.9 | 13,132.2 | 11,836.7 | 73.6 | 41,865.3 | 5,944.9 | 272.1 | 1,256.0 | 4,416.8 | 679.8 | 934.2 | 142.5 | 2,660.2 | 669.8 | 227.1 | 334.9 | (8.0) | 2,676.3 |
| 9 | 2035-11-15 | 17,579.9 | 13,696.8 | 12,404.8 | 76.4 | 43,758.0 | 5,907.3 | 262.5 | 962.7 | 4,682.1 | 679.3 | 1,000.7 | 142.5 | 2,859.6 | 722.0 | 206.1 | 175.0 | 46.7 | 2,765.9 |
| 10 | 2036-11-15 | 18,283.1 | 14,244.7 | 12,901.0 | 79.3 | 45,508.2 | 5,916.1 | 273.0 | 682.6 | 4,960.4 | 682.2 | 1,069.5 | 142.5 | 3,066.1 | 773.6 | 183.8 | 113.8 | 129.3 | 2,806.8 |

| P | End NWC | End long-lived operating assets | End invested capital | End debt | End operating common equity |
|---:|---:|---:|---:|---:|---:|
| 1 | 3,199.4 | 24,795.5 | 27,994.8 | 9,313.0 | 18,681.8 |
| 2 | 3,624.1 | 25,399.5 | 29,023.6 | 9,655.2 | 19,368.4 |
| 3 | 4,057.9 | 26,211.1 | 30,269.0 | 10,069.5 | 20,199.4 |
| 4 | 4,510.6 | 27,274.3 | 31,784.9 | 10,573.8 | 21,211.0 |
| 5 | 4,808.6 | 27,695.5 | 32,504.1 | 10,813.1 | 21,691.0 |
| 6 | 5,075.4 | 27,695.5 | 32,770.9 | 10,901.8 | 21,869.1 |
| 7 | 5,299.1 | 27,396.6 | 32,695.8 | 10,876.8 | 21,818.9 |
| 8 | 5,526.2 | 27,145.5 | 32,671.7 | 10,868.8 | 21,802.8 |
| 9 | 5,732.3 | 27,079.8 | 32,812.1 | 10,915.5 | 21,896.6 |
| 10 | 5,916.1 | 27,284.6 | 33,200.7 | 11,044.8 | 22,155.9 |

Period-4 owner-cash bridge:

`$1,808.2 NI + $1,933.1 D&A − $418.8 capex − $452.7 WC − $2,577.5 other/acquisition reinvestment + $504.3 borrowing = $796.6m D`.

| O1 terminal and valuation | Amount |
|---|---:|
| Period-11 revenue / EBITDA margin | $47,253.8 / 13.0% |
| D&A / capex | $708.8 / $803.3 |
| NWC / WC investment | $6,143.0 / $226.9 |
| Other reinvestment / total net investment | $118.1 / $439.6 |
| Net borrowing / preferred dividend | $146.2 / $142.5 |
| Terminal owner cash / terminal value | $2,909.4 / $50,828.6 |
| PV explicit cash flows / PV terminal | $7,619.4 / $20,398.0 |
| Equity value including $205m excess assets | $28,222.4 |
| Per share | **$16.44** |
| Net borrowing set to zero | **$15.58** |
| Year-4 ratios held through terminal | **$11.71** |
| `r = 8.56% / 9.56% / 10.56%` | **$20.65 / $16.44 / $13.50** |

## O2 — Deleveraging integrator

The company captures material integration benefits without continued acquisition spending. Negative borrowing in periods 1–8 is debt repayment under the required `L × net investment` rule. Value is **$11.63**, or **$11.61 with net borrowing zero**.

| P | End date | Roofing | Insulation | Complementary | Software | Revenue | EBITDA | SBC | D&A | EBIT | Interest | Tax | Preferred dividends | Common NI | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 8,183.6 | 6,773.3 | 5,158.4 | 60.0 | 20,175.3 | 2,421.0 | 242.1 | 1,452.6 | 726.3 | 592.4 | 35.2 | 174.1 | (75.4) | 242.1 | (35.5) | 121.1 | (374.2) | 675.3 |
| 2 | 2028-11-15 | 8,510.9 | 7,078.1 | 5,416.3 | 60.6 | 21,065.9 | 2,696.4 | 210.7 | 1,411.4 | 1,074.4 | 568.2 | 133.1 | 158.3 | 214.7 | 252.8 | 76.6 | 84.3 | (331.9) | 880.5 |
| 3 | 2029-11-15 | 8,808.8 | 7,361.2 | 5,660.1 | 61.5 | 21,891.6 | 2,955.4 | 175.1 | 1,357.3 | 1,423.0 | 541.7 | 231.8 | 142.5 | 507.0 | 262.7 | 61.5 | 65.7 | (321.8) | 1,152.6 |
| 4 | 2030-11-15 | 9,073.1 | 7,618.8 | 5,886.5 | 62.7 | 22,641.1 | 3,169.8 | 158.5 | 1,290.5 | 1,720.7 | 517.0 | 316.6 | 142.5 | 744.6 | 271.7 | 45.3 | 45.3 | (308.8) | 1,364.1 |
| 5 | 2031-11-15 | 9,481.4 | 7,961.7 | 6,151.3 | 64.3 | 23,658.7 | 3,264.9 | 165.6 | 1,182.9 | 1,916.4 | 493.5 | 369.9 | 142.5 | 910.4 | 307.6 | 103.3 | 47.3 | (241.1) | 1,394.1 |
| 6 | 2032-11-15 | 9,889.1 | 8,304.0 | 6,415.9 | 66.2 | 24,675.2 | 3,331.2 | 172.7 | 1,061.0 | 2,097.4 | 474.5 | 413.8 | 142.5 | 1,066.6 | 333.1 | 123.7 | 49.4 | (184.6) | 1,436.8 |
| 7 | 2033-11-15 | 10,294.5 | 8,644.5 | 6,678.9 | 68.6 | 25,686.5 | 3,390.6 | 167.0 | 899.0 | 2,324.6 | 463.0 | 465.4 | 142.5 | 1,253.7 | 359.6 | 95.3 | 51.4 | (130.7) | 1,515.9 |
| 8 | 2034-11-15 | 10,706.3 | 8,990.3 | 6,946.1 | 71.2 | 26,713.8 | 3,472.8 | 173.6 | 748.0 | 2,551.2 | 454.8 | 524.1 | 142.5 | 1,429.8 | 387.4 | 120.2 | 53.4 | (62.2) | 1,554.6 |
| 9 | 2035-11-15 | 11,123.9 | 9,340.9 | 7,217.0 | 73.9 | 27,755.6 | 3,525.0 | 166.5 | 582.9 | 2,775.6 | 450.9 | 581.2 | 142.5 | 1,601.0 | 416.3 | 120.2 | 55.5 | 3.0 | 1,594.9 |
| 10 | 2036-11-15 | 11,550.6 | 9,699.2 | 7,493.8 | 76.7 | 28,820.3 | 3,602.5 | 172.9 | 432.3 | 2,997.3 | 451.1 | 636.6 | 142.5 | 1,767.2 | 432.3 | 121.3 | 57.6 | 59.5 | 1,647.7 |

| P | End NWC | End long-lived operating assets | End invested capital | End debt | End operating common equity |
|---:|---:|---:|---:|---:|---:|
| 1 | 3,167.5 | 23,272.5 | 26,440.1 | 8,795.8 | 17,644.3 |
| 2 | 3,244.2 | 22,198.2 | 25,442.3 | 8,463.9 | 16,978.5 |
| 3 | 3,305.6 | 21,169.3 | 24,474.9 | 8,142.0 | 16,332.9 |
| 4 | 3,350.9 | 20,195.7 | 23,546.6 | 7,833.2 | 15,713.4 |
| 5 | 3,454.2 | 19,367.6 | 22,821.8 | 7,592.1 | 15,229.7 |
| 6 | 3,577.9 | 18,689.1 | 22,267.0 | 7,407.5 | 14,859.5 |
| 7 | 3,673.2 | 18,201.0 | 21,874.2 | 7,276.9 | 14,597.3 |
| 8 | 3,793.4 | 17,893.8 | 21,687.2 | 7,214.6 | 14,472.5 |
| 9 | 3,913.5 | 17,782.8 | 21,696.3 | 7,217.7 | 14,478.7 |
| 10 | 4,034.8 | 17,840.4 | 21,875.3 | 7,277.2 | 14,598.1 |

Period-4 owner cash:

`$744.6 + $1,290.5 − $271.7 − $45.3 − $45.3 − $308.8 = $1,364.1m D`.

| O2 terminal and valuation | Amount |
|---|---:|
| Period-11 revenue / EBITDA margin | $29,925.8 / 12.5% |
| D&A / capex | $448.9 / $448.9 |
| NWC / WC investment | $4,189.6 / $154.8 |
| Other / total net investment | $59.9 / $214.6 |
| Net borrowing / preferred dividend | $71.4 / $142.5 |
| Terminal owner cash / terminal value | $1,707.4 / $29,828.2 |
| PV explicit / PV terminal | $7,798.4 / $11,970.4 |
| Equity value | $19,973.8 |
| Per share | **$11.63** |
| Net borrowing zero | **$11.61** |
| Year-4 ratios held through terminal | **$12.71** |
| `r = 8.56% / 9.56% / 10.56%` | **$14.15 / $11.63 / $9.86** |

## O3 — Standalone portfolio

The acquired franchises remain competent but the common platform generates little incremental advantage. Value is **$8.01**, or **$8.03 with net borrowing zero**.

| P | End date | Roofing | Insulation | Complementary | Software | Revenue | EBITDA | SBC | D&A | EBIT | Interest | Tax | Preferred dividends | Common NI | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 7,984.0 | 6,641.8 | 5,009.6 | 60.0 | 19,695.4 | 2,225.6 | 256.0 | 1,418.1 | 551.5 | 592.4 | 0.0 | 174.1 | (215.0) | 216.6 | (51.7) | 98.5 | (384.1) | 555.5 |
| 2 | 2028-11-15 | 8,079.8 | 6,741.4 | 5,109.8 | 60.0 | 19,991.0 | 2,279.0 | 219.9 | 1,359.4 | 699.7 | 567.6 | 34.7 | 158.3 | (60.9) | 219.9 | 7.3 | 80.0 | (350.0) | 641.2 |
| 3 | 2029-11-15 | 8,176.8 | 6,842.5 | 5,212.0 | 60.6 | 20,291.9 | 2,333.6 | 182.6 | 1,298.7 | 852.3 | 539.9 | 82.2 | 142.5 | 87.7 | 223.2 | 27.2 | 60.9 | (328.5) | 746.6 |
| 4 | 2030-11-15 | 8,258.5 | 6,945.1 | 5,316.2 | 61.5 | 20,581.4 | 2,366.9 | 164.7 | 1,234.9 | 967.3 | 514.8 | 119.0 | 142.5 | 191.0 | 226.4 | 24.9 | 61.7 | (306.7) | 806.2 |
| 5 | 2031-11-15 | 8,423.7 | 7,084.0 | 5,422.6 | 62.7 | 20,993.0 | 2,414.2 | 167.9 | 1,091.6 | 1,154.6 | 491.4 | 172.4 | 142.5 | 348.2 | 251.9 | 43.2 | 52.5 | (247.5) | 844.8 |
| 6 | 2032-11-15 | 8,634.3 | 7,261.1 | 5,558.1 | 64.3 | 21,517.9 | 2,474.6 | 172.1 | 946.8 | 1,355.6 | 472.1 | 225.3 | 142.5 | 515.7 | 269.0 | 59.8 | 43.0 | (191.3) | 899.4 |
| 7 | 2033-11-15 | 8,893.3 | 7,479.0 | 5,724.9 | 66.2 | 22,163.4 | 2,548.8 | 166.2 | 797.9 | 1,584.7 | 460.1 | 281.1 | 142.5 | 700.9 | 288.1 | 77.2 | 44.3 | (129.1) | 960.0 |
| 8 | 2034-11-15 | 9,195.7 | 7,733.3 | 5,919.5 | 68.5 | 22,917.0 | 2,635.5 | 171.9 | 641.7 | 1,821.9 | 452.0 | 342.5 | 142.5 | 884.9 | 309.4 | 92.4 | 45.8 | (64.6) | 1,014.4 |
| 9 | 2035-11-15 | 9,535.9 | 8,019.4 | 6,138.5 | 71.0 | 23,764.9 | 2,733.0 | 166.4 | 499.1 | 2,067.5 | 448.0 | 404.9 | 142.5 | 1,072.1 | 332.7 | 105.1 | 47.5 | (4.6) | 1,081.3 |
| 10 | 2036-11-15 | 9,901.7 | 8,327.0 | 6,374.0 | 73.7 | 24,676.5 | 2,837.8 | 172.7 | 345.5 | 2,319.6 | 447.7 | 468.0 | 142.5 | 1,261.4 | 345.5 | 113.0 | 49.4 | 54.0 | 1,153.1 |

| P | End NWC | End long-lived operating assets | End invested capital | End debt | End operating common equity |
|---:|---:|---:|---:|---:|---:|
| 1 | 3,151.3 | 23,259.1 | 26,410.3 | 8,785.9 | 17,624.4 |
| 2 | 3,158.6 | 22,199.5 | 25,358.1 | 8,435.8 | 16,922.3 |
| 3 | 3,185.8 | 21,184.9 | 24,370.8 | 8,107.4 | 16,263.4 |
| 4 | 3,210.7 | 20,238.2 | 23,448.9 | 7,800.7 | 15,648.2 |
| 5 | 3,253.9 | 19,451.0 | 22,704.9 | 7,553.2 | 15,151.7 |
| 6 | 3,313.8 | 18,816.2 | 22,129.9 | 7,361.9 | 14,768.0 |
| 7 | 3,391.0 | 18,350.8 | 21,741.8 | 7,232.8 | 14,509.0 |
| 8 | 3,483.4 | 18,064.3 | 21,547.7 | 7,168.2 | 14,379.4 |
| 9 | 3,588.5 | 17,945.5 | 21,534.0 | 7,163.7 | 14,370.3 |
| 10 | 3,701.5 | 17,994.8 | 21,696.3 | 7,217.7 | 14,478.6 |

Period-4 owner cash:

`$191.0 + $1,234.9 − $226.4 − $24.9 − $61.7 − $306.7 = $806.2m D`.

| O3 terminal and valuation | Amount |
|---|---:|
| Period-11 revenue / EBITDA margin | $25,623.1 / 11.5% |
| D&A / capex | $358.7 / $358.7 |
| NWC / WC investment | $3,843.5 / $142.0 |
| Other / total net investment | $51.2 / $193.2 |
| Net borrowing / preferred dividend | $64.3 / $142.5 |
| Terminal owner cash / terminal value | $1,196.6 / $20,905.8 |
| PV explicit / PV terminal | $5,157.1 / $8,389.7 |
| Equity value | $13,751.9 |
| Per share | **$8.01** |
| Net borrowing zero | **$8.03** |
| Year-4 ratios held through terminal | **$7.66** |
| `r = 8.56% / 9.56% / 10.56%` | **$9.76 / $8.01 / $6.78** |

## O4 — Integration erosion

Integration disruption produces three years of negative owner cash, followed by a partial recovery that does not restore O1/O2 economics. Value is **$3.47**, or **$3.56 with net borrowing zero**.

| P | End date | Roofing | Insulation | Complementary | Software | Revenue | EBITDA | SBC | D&A | EBIT | Interest | Tax | Preferred dividends | Common NI | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 7,584.8 | 6,313.0 | 4,662.4 | 57.0 | 18,617.2 | 1,582.5 | 279.3 | 1,340.4 | (37.2) | 592.4 | 0.0 | 264.1 | (893.7) | 186.2 | (317.3) | 148.9 | (440.0) | (11.1) |
| 2 | 2028-11-15 | 7,433.1 | 6,186.7 | 4,522.5 | 55.3 | 18,197.6 | 1,455.8 | 254.8 | 1,255.6 | (54.6) | 564.0 | 0.0 | 248.3 | (866.9) | 182.0 | (83.2) | 145.6 | (336.4) | (192.0) |
| 3 | 2029-11-15 | 7,358.8 | 6,124.8 | 4,432.1 | 54.2 | 17,969.9 | 1,437.6 | 215.6 | 1,168.0 | 53.9 | 537.2 | 0.0 | 232.5 | (715.8) | 179.7 | (53.0) | 125.8 | (304.6) | (104.8) |
| 4 | 2030-11-15 | 7,358.8 | 6,124.8 | 4,432.1 | 54.2 | 17,969.9 | 1,527.4 | 179.7 | 1,114.1 | 233.6 | 513.6 | 0.0 | 232.5 | (512.5) | 179.7 | (18.0) | 107.8 | (281.0) | 51.1 |
| 5 | 2031-11-15 | 7,432.4 | 6,186.1 | 4,476.4 | 54.7 | 18,149.6 | 1,597.2 | 181.5 | 980.1 | 435.6 | 491.9 | 0.0 | 232.5 | (288.8) | 199.6 | 27.3 | 90.7 | (220.3) | 153.2 |
| 6 | 2032-11-15 | 7,581.0 | 6,309.8 | 4,565.9 | 55.8 | 18,512.6 | 1,684.6 | 185.1 | 851.6 | 647.9 | 474.2 | 44.3 | 232.5 | (103.1) | 212.9 | 36.7 | 74.1 | (175.6) | 249.2 |
| 7 | 2033-11-15 | 7,770.5 | 6,467.5 | 4,680.1 | 57.2 | 18,975.4 | 1,802.7 | 170.8 | 721.1 | 910.8 | 463.3 | 111.9 | 232.5 | 103.2 | 227.7 | 69.9 | 56.9 | (121.9) | 347.8 |
| 8 | 2034-11-15 | 8,003.6 | 6,661.6 | 4,820.5 | 58.9 | 19,544.6 | 1,915.4 | 175.9 | 586.3 | 1,153.1 | 455.6 | 174.4 | 232.5 | 290.6 | 244.3 | 66.4 | 48.9 | (75.4) | 441.9 |
| 9 | 2035-11-15 | 8,283.8 | 6,894.7 | 4,989.2 | 61.0 | 20,228.7 | 2,063.3 | 161.8 | 445.0 | 1,456.5 | 450.9 | 251.4 | 232.5 | 521.7 | 263.0 | 102.6 | 40.5 | (13.0) | 547.7 |
| 10 | 2036-11-15 | 8,601.5 | 7,159.2 | 5,180.6 | 63.3 | 21,004.7 | 2,205.5 | 168.0 | 315.1 | 1,722.4 | 450.1 | 318.1 | 232.5 | 721.7 | 273.1 | 116.4 | 42.0 | 38.7 | 644.0 |

| P | End NWC | End long-lived operating assets | End invested capital | End debt | End operating common equity |
|---:|---:|---:|---:|---:|---:|
| 1 | 2,885.7 | 23,356.7 | 26,242.3 | 8,730.0 | 17,512.3 |
| 2 | 2,802.4 | 22,428.6 | 25,231.0 | 8,393.6 | 16,837.5 |
| 3 | 2,749.4 | 21,566.0 | 24,315.4 | 8,089.0 | 16,226.5 |
| 4 | 2,731.4 | 20,739.4 | 23,470.8 | 7,808.0 | 15,662.8 |
| 5 | 2,758.7 | 20,049.7 | 22,808.5 | 7,587.7 | 15,220.8 |
| 6 | 2,795.4 | 19,485.1 | 22,280.5 | 7,412.0 | 14,868.5 |
| 7 | 2,865.3 | 19,048.7 | 21,914.0 | 7,290.1 | 14,623.9 |
| 8 | 2,931.7 | 18,755.5 | 21,687.2 | 7,214.6 | 14,472.6 |
| 9 | 3,034.3 | 18,613.9 | 21,648.2 | 7,201.7 | 14,446.5 |
| 10 | 3,150.7 | 18,613.9 | 21,764.6 | 7,240.4 | 14,524.2 |

Period-4 owner cash:

`$(512.5) + $1,114.1 − $179.7 − $(18.0) − $107.8 − $281.0 = $51.1m D`.

| O4 terminal and valuation | Amount |
|---|---:|
| Period-11 revenue / EBITDA margin | $21,810.4 / 10.5% |
| D&A / capex | $327.2 / $283.5 |
| NWC / WC investment | $3,271.6 / $120.9 |
| Other / total net investment | $43.6 / $120.9 |
| Net borrowing / preferred dividend | $40.2 / $232.5 |
| Terminal owner cash / terminal value | $688.8 / $12,033.4 |
| PV explicit / PV terminal | $922.6 / $4,829.1 |
| Equity value | $5,956.7 |
| Per share | **$3.47** |
| Net borrowing zero | **$3.56** |
| Year-4 ratios held through terminal | **$1.42** |
| `r = 8.56% / 9.56% / 10.56%` | **$4.44 / $3.47 / $2.80** |

## O5 — Leveraged recap

Incremental borrowing is unavailable. The model values only pre-event owner cash through period 2 and a zero common recovery at the recapitalization event. The unfloored value is **$(0.53) per share** and the reported value is therefore **$0**.

| P | End date | Roofing | Insulation | Complementary | Software | Revenue | EBITDA | SBC | D&A | EBIT | Interest | Tax | Preferred dividends | Common NI | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 7,505.0 | 6,247.2 | 4,563.2 | 57.0 | 18,372.4 | 1,010.5 | 275.6 | 1,322.8 | (587.9) | 592.4 | 0.0 | 264.1 | (1,444.4) | 147.0 | (263.4) | 551.2 | 0.0 | (556.3) |
| 2 | 2028-11-15 | 6,754.5 | 5,622.5 | 4,015.6 | 51.3 | 16,443.9 | 493.3 | 197.3 | 1,151.1 | (855.1) | 592.4 | 0.0 | 248.3 | (1,695.8) | 82.2 | (390.8) | 493.3 | 0.0 | (729.5) |

| P | End NWC | End long-lived operating assets | End invested capital | End debt | End operating common equity |
|---:|---:|---:|---:|---:|---:|
| 1 | 2,939.6 | 23,737.3 | 26,676.9 | 9,170.0 | 17,506.9 |
| 2 | 2,548.8 | 23,161.8 | 25,710.6 | 9,170.0 | 16,540.6 |

Period-1 owner cash:

`$(1,444.4) + $1,322.8 − $147.0 − $(263.4) − $551.2 + $0 = $(556.3)m D`.

| O5 valuation | Amount |
|---|---:|
| PV pre-event owner cash | $(1,115.5) |
| Excess assets | $205.0 |
| Common recovery | $0 J |
| Unfloored equity value / share | $(910.5) / **$(0.53)** |
| Reported value after floor | **$0.00** |
| Net borrowing zero | **$0.00** |
| Rate sensitivity ±100 bp | **$0.00 / $0.00 / $0.00** |

The zero recovery is a judgment based on common equity’s junior position, $9.17 billion of debt and finance leases, approximately $3.6 billion of preferred liquidation claims, and assets dominated by acquisition goodwill and intangibles. It is not a claim that operating assets have zero value; it is a claim that the representative recap value is absorbed by senior claims.

## Assumption register and justifications

### Operating assumptions

All forecast paths are judgments derived from the outcome mechanisms; values calculated from them are derived amounts.

| Outcome | EBITDA-margin path, P1–P10 | SBC/revenue | D&A/revenue | Capex/revenue | NWC/revenue | Other reinvestment/revenue |
|---|---|---|---|---|---|---|
| O1 | 12.5%, 14.0%, 15.5%, 16.9%, 16.5%, 15.8%, 15.0%, 14.2%, 13.5%, 13.0% | 1.2% fading to 0.6% | 7.2% fading to 1.5% | 1.3% rising to 1.7% | 15.5% falling to 13.0% | 8% P1–P4, then 5%, 3%, 1.5%, 0.8%, 0.4%, 0.25% |
| O2 | 12.0%, 12.8%, 13.5%, 14.0%, 13.8%, 13.5%, 13.2%, 13.0%, 12.7%, 12.5% | 1.2% fading to 0.6% | 7.2% fading to 1.5% | 1.2% rising to 1.5% | 15.7% falling to 14.0% | 0.6% falling to 0.2% |
| O3 | 11.3%, 11.4%, then 11.5% | 1.3% fading to 0.7% | 7.2% fading to 1.4% | 1.1% rising to 1.4% | 16.0% falling to 15.0% | 0.5% falling to 0.2% |
| O4 | 8.5%, 8.0%, 8.0%, 8.5%, 8.8%, 9.1%, 9.5%, 9.8%, 10.2%, 10.5% | 1.5% fading to 0.8% | 7.2% fading to 1.5% | 1.0% rising to 1.3% | 15.5% falling to 15.0% | 0.8% falling to 0.2% |
| O5 | 5.5%, 3.0% before event | 1.5%, 1.2% | 7.2%, 7.0% | 0.8%, 0.5% | 16.0%, 15.5% | 3.0%, 3.0% |

The latest quarter had an 11.4% adjusted-EBITDA margin and 1.61% SBC/revenue. Beacon’s 2021–2024 operating margins were 6.8%–8.3%, capex roughly 1.05%–1.35%, and SBC approximately 0.3%; TopBuild’s 2025 margins were 18.5% in installation and 12.8% in specialty distribution. These facts anchor the range but do not establish QXO’s future combined margin. [S1, segment and SBC tables; S2, adjusted-EBITDA reconciliation; S4 pp. 22–44; S5 p. 54.]

D&A remains elevated through 2030 because QXO reports $10.766 billion of remaining amortizable intangibles, a 10.3-year average remaining life, and scheduled amortization of $1.152 billion in 2027, $1.100 billion in 2028 and $1.074 billion in both 2029 and 2030. The fade thereafter reflects finite-lived purchase-accounting amortization, while capex converges toward D&A. [S1, Note 5, pp. 13–14.]

Opening NWC is:

`$2,817 AR + $2,542 inventory + $629 vendor rebates + $210 prepaids − $1,743 payables − $1,252 accrued = $3,203m D`.

That is 16.36% of the $19.580 billion Q3 annualized revenue rate. Outcome ratios gradually decline with integration or working-capital discipline; historical Beacon cash working capital was volatile enough that these remain judgments. [S1, balance sheet p. 4; S4 cash-flow history.]

### Taxes, interest and financing

- Cash tax is 26.3% through period 4, fading to 25.0% by period 7. No tax benefit is booked when pretax income is negative. QXO used a 26.3% adjusted effective rate in Q3. [S2, p. 10.]
- Opening normalized interest is 6.46%: `(Q3 interest $163m − $15m one-time unused bridge fee) × 4 / $9,170m`. The rate fades to 6.25% by period 6. Existing instruments carry 5.90%, 6.50%, 6.75% and 6.875% rates, so 6.25% is a refinancing judgment rather than a prediction of lower benchmark rates. [S1, Note 10 pp. 37–41 and MD&A interest discussion.]
- Operating invested capital is:

`$300 operating cash + $2,817 AR + $2,542 inventory + $629 rebates + $210 prepaids + $1,240 PPE + $14,536 goodwill + $10,767 intangibles + $1,119 operating-lease asset + $82 other assets − $1,743 payables − $1,252 accrued − $2,422 deferred taxes − $1,107 operating-lease liabilities − $153 other liabilities = $27,565m D`.

- Debt is `$8,978m carrying debt + $192m finance leases = $9,170m D`; therefore `L = 33.265% D`. [S1, balance sheet p. 4 and Note 10.]
- O1–O4 all use this `L`. The $2 billion ABL had $1.87 billion availability and a fixed-charge covenant springing only at low availability, but there is no primary evidence that lenders would provide a systematically different capital share in any operating outcome. O5 alone uses zero incremental borrowing because financing impairment defines that outcome. [S1, Note 10 and MD&A liquidity.]
- Debt maturities are refinanced in the operating outcomes. Only $8 million was scheduled in Q4 2026 and $30 million annually in 2027–2030; $8.972 billion was due thereafter. The model does not assume a principal windfall from maturity extension—it continues to charge sustainable interest. [S1, Note 10 maturity table.]
- Owners fund negative owner cash at `r`, with no change in shares. O1 therefore requires temporary owner funding in periods 1–2 despite management’s statement that future tuck-ins could be funded internally. That contradiction is explicit: O1 invests $8.400 billion in other/acquisition reinvestment through period 4 and produces $(458.0) million of aggregate owner cash in its first two periods.

### Preferred stock and dilution

The gross 1,717.159 million diluted count is held constant:

`1,039.959m November 6 common + 42.0m pre-funded warrants + 635.2m other potential dilution`.

No buyback accretion is used. [S1, cover and Notes 7–8.]

Preferred treatment avoids subtracting liquidation preference while also counting conversion shares:

- The 5.50% mandatory convertible contributes $31.625 million of dividends in period 1 and $15.813 million in period 2, then converts by May 15, 2028.
- Series C remains outstanding in every path because every representative value is below its $23.25 conversion price; its annual preferred claim is `$3,000m × 4.75% = $142.5m`.
- The $1 billion 9% convertible is assumed converted in O1–O3, whose modeled common values exceed its $4.566 conversion price. It remains outstanding in O4–O5, adding $90 million annually.
- The known $23 million dividend paid after September 30 is deducted from excess cash rather than charged again to period 1.
- Warrant exercise proceeds are not added: the filing gives holders a cashless-exercise right. Using all 219 million gross warrant shares while recognizing no exercise proceeds is conservative, particularly in outcomes where some tranches are out of the money. [S1, Note 7 pp. 28–32.]

Unknown operating cash generated or spent between September 30 and November 15 cannot be established. The model therefore uses the September 30 operating balances as the valuation-date proxy while adjusting the one known $23 million post-balance-sheet cash payment. This is a period-1 working-capital and interest-timing limitation.

### Terminal economics

`g = (1.018 × 1.020) − 1 = 3.836% D`, based on CBO’s 1.8% average real GDP growth for 2027–2036 and 2.0% stable PCE inflation from 2030. [S6.] Every operating outcome reaches approximately `g` by period 10. Terminal value equals period-11 owner cash divided by `r − g`.

| Outcome | Terminal reinvestment rate: net investment/NOPAT | Implied return on new capital: `g/reinvestment` | Balance-sheet check: ΔNOPAT/ΔIC | Terminal NOPAT/period-10 IC | Compared with `r` |
|---|---:|---:|---:|---:|---|
| O1 | 11.38% | 33.71% | 32.46% | 11.64% | Above |
| O2 | 9.19% | 41.72% | 40.18% | 10.67% | Above |
| O3 | 10.70% | 35.86% | 34.54% | 8.33% | Marginal return above; total return below |
| O4 | 9.01% | 42.57% | 41.00% | 6.16% | Marginal return above; total return below |

The high marginal returns arise because terminal distribution growth chiefly consumes working capital while legacy acquisition goodwill is already sunk and purchase-accounting amortization has faded. They are justified only by the two structural moats identified in research:

1. Dense local branch/fleet networks in selected roofing markets, which reduce fulfillment cost and improve availability.
2. Purchasing scale and access to volume-rebate tiers relative to smaller competitors.

Both are assumed to continue beyond period 10 in O1–O4. Their end conditions remain rival density, supplier rebate resets, direct distribution, service deterioration or large national rivals matching purchasing economics. The particularly high O3/O4 marginal returns alongside sub-hurdle total ROIC are an important warning: if those installed advantages do not protect incremental working-capital returns, terminal value is overstated.

The “pre-fade” sensitivity holds period-4 margins, SBC, D&A, capex, NWC and other-reinvestment ratios at the terminal date. It is not uniformly favorable: O1 retains its 8% acquisition reinvestment burden, while O2 preserves its higher 14% margin.

### Normalization and limitations

Adjusted EBITDA excludes transaction, restructuring, transformation and inventory-step-up costs. The model deducts SBC and D&A to reach EBIT, deducts preferred claims to reach common NI, and does not add SBC back. Transformation and acquisition funding are captured in other reinvestment. [S1–S2.]

The primary limitations are:

- Only Q3 contains all three acquired platforms.
- Segment profit is unavailable; segment revenues are driven separately but margins remain consolidated.
- Revenue growth combines price, volume, share and acquisitions because QXO has not quantified them separately.
- No full-cycle combined-company working-capital record exists.
- Series C conversion, cash-versus-stock dividends and warrant exercise are outcome-sensitive; the gross diluted convention is deliberately conservative.
- O1’s early acquisition pace is not wholly internally funded.
- The valuation result, market quote, consensus, analyst estimates and reverse DCF played no role in choosing assumptions or probabilities.
- No new primary evidence contradicted the weigh-stage outcome definitions or probabilities.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Tuck-in compounder | 15% | **$16.44** |
| O2 | Deleveraging integrator | 42% | **$11.63** |
| O3 | Standalone portfolio | 28% | **$8.01** |
| O4 | Integration erosion | 12% | **$3.47** |
| O5 | Leveraged recap | 3% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$10.01** |