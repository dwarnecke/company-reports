# LULU model — valuation date November 24, 2026

**Constants:** `r = 0.0933 = 0.0492` nominal 10-year Treasury par yield (November 23, 2026) `+ 0.0441` implied U.S. equity-risk premium (November 1, 2026, trailing 12 months, adjusted payout), with no rounding between the published inputs; valuation date **2026-11-24** from the shell; diluted shares **110.731 million**; excess assets **$361.777 million**; funded-debt share `L = 0.0000`; units are **USD millions except ratios and per-share values**. Sources: U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 23 row, retrieved November 24, 2026 ([Treasury](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)); Aswath Damodaran, “Equity Risk Premiums,” November 1 estimate, retrieved November 24, 2026 ([Damodaran](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)).

## Conventions and period-one bridge

- **Sourced** means reported by the company, Treasury, the Federal Reserve, or the cited filing. **Derived** means arithmetic from cited inputs. **Judgment** means an explicit forecasting or recovery assumption.
- All forecast schedules are derived from the judgment inputs in the material-assumptions table. Displayed figures are rounded; the model uses `[decimal]` arithmetic.
- The reproducible calculation is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261124T201940Z-59c9/workings/03-model-dcf.ps1). It checks that `100 / 1.10 / 1.10 = 82.644628099174`, builds discount factors by repeated division, and verifies probabilities sum exactly to one.
- Period 1 runs from November 25, 2026 through November 24, 2027. Cash flows occur at period end.
- FY2025 fourth-quarter revenue was derived as `$11,102.600 − $7,461.799 = $3,640.801`, or 32.793% of FY2025 revenue. Period 1 therefore contains:

  - `32.793% × 68/91 = 0.245042` of a fiscal-2026 annual revenue base; and
  - `67.207% + 32.793% × 24/91 = 0.758562` of the fiscal-2027 annual base.

  FY2025 revenue is from lululemon’s FY2025 Form 10-K, Consolidated Statements of Operations p.45; first-three-quarter revenue is from its Q3 FY2025 Form 10-Q, statement of operations p.4. Both were retrieved November 24, 2026. ([FY2025 10-K](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm); [Q3 FY2025 10-Q](https://www.sec.gov/Archives/edgar/data/1397187/000139718725000055/lulu-20251102.htm))
- Management’s FY2026 revenue midpoint of $10,425 million is used, not TTM revenue. It is allocated by judgment to Americas $7,020 million, China Mainland $1,895 million, and Rest of World $1,510 million. The allocation reflects first-half actual regional revenue and the substantially weaker Q3 outlook, and sums exactly to guidance.
- Q2 reported gross and operating margins of 60.5% and 18.8% each included a 5.6-point tariff-refund benefit. Their normalized run rates were therefore approximately 54.9% and 13.2%. W1 and W2 begin near those normalized levels; W3 deliberately departs downward because its cause is continuing global commoditization. Management’s FY2026 EPS midpoint is $9.605, or $8.745 after removing the disclosed $0.86 refund benefit. The forecast does not reproduce management EPS because period 1 is a different date window and shares are held constant. [lululemon, “Second Quarter Fiscal 2026 Results,” outlook and margin reconciliation, issued September 3 and retrieved November 24, 2026](https://corporate.lululemon.com/newsroom/press-releases/2026/09-03-2026-210528733).
- Net income equals net income to common: there is no preferred dividend or non-controlling interest. Excess-cash interest and other income are excluded.
- Owner cash flow is `net income + D&A − capex − working-capital investment − other reinvestment + net borrowing`. SBC remains an operating expense and is never added back.

## W1 — Product renewal

The middle case assumes the new product and brand organization restores demand over several seasons. Americas growth resumes, international growth remains organic as well as opening-led, and consolidated operating margin peaks at 17% before fading to 15%.

### Segment revenue

| Period ending | Americas | China Mainland | Rest of World | Total |
|---|---:|---:|---:|---:|
| 2027-11-24 | 6,992.0 | 2,002.5 | 1,572.7 | 10,567.2 |
| 2028-11-24 | 7,271.7 | 2,162.6 | 1,667.1 | 11,101.5 |
| 2029-11-24 | 7,708.0 | 2,335.7 | 1,783.8 | 11,827.5 |
| 2030-11-24 | 8,132.0 | 2,499.2 | 1,890.8 | 12,521.9 |
| 2031-11-24 | 8,538.6 | 2,649.1 | 1,994.8 | 13,182.5 |
| 2032-11-24 | 8,922.8 | 2,781.6 | 2,094.5 | 13,798.9 |
| 2033-11-24 | 9,279.7 | 2,906.7 | 2,188.8 | 14,375.2 |
| 2034-11-24 | 9,604.5 | 3,023.0 | 2,276.3 | 14,903.8 |
| 2035-11-24 | 9,911.9 | 3,137.9 | 2,362.8 | 15,412.6 |
| 2036-11-24 | 10,209.2 | 3,247.7 | 2,445.5 | 15,902.4 |

### Income and owner cash flow

`WC investment` is positive for a cash use and negative for a release. SBC is included in operating expenses.

| P | Gross margin | Operating margin | EBIT | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 54.5% | 13.5% | 1,426.6 | 998.6 | 528.4 | 655.2 | 31.4 | 79.3 | 0.0 | 761.1 | 0.914662 | 696.2 |
| 2 | 55.0% | 14.5% | 1,609.7 | 1,126.8 | 555.1 | 688.3 | 37.4 | 83.3 | 0.0 | 872.9 | 0.836607 | 730.3 |
| 3 | 56.0% | 16.0% | 1,892.4 | 1,324.7 | 591.4 | 709.6 | 27.2 | 82.8 | 0.0 | 1,096.4 | 0.765212 | 839.0 |
| 4 | 57.0% | 17.0% | 2,128.7 | 1,490.1 | 626.1 | 726.3 | 9.7 | 81.4 | 0.0 | 1,298.9 | 0.699911 | 909.1 |
| 5 | 57.5% | 16.7% | 2,201.5 | 1,541.0 | 645.9 | 751.4 | 29.8 | 79.1 | 0.0 | 1,326.7 | 0.640182 | 849.3 |
| 6 | 57.5% | 16.4% | 2,263.0 | 1,584.1 | 662.3 | 772.7 | 25.7 | 75.9 | 0.0 | 1,372.2 | 0.585550 | 803.5 |
| 7 | 57.3% | 16.0% | 2,300.0 | 1,610.0 | 675.6 | 790.6 | 21.9 | 71.9 | 0.0 | 1,401.2 | 0.535580 | 750.5 |
| 8 | 57.0% | 15.7% | 2,339.9 | 1,637.9 | 685.6 | 804.8 | 17.9 | 67.1 | 0.0 | 1,433.8 | 0.489875 | 702.4 |
| 9 | 56.8% | 15.3% | 2,358.1 | 1,650.7 | 678.2 | 816.9 | 15.6 | 61.7 | 0.0 | 1,434.7 | 0.448070 | 642.8 |
| 10 | 56.5% | 15.0% | 2,385.4 | 1,669.8 | 667.9 | 842.8 | 29.4 | 63.6 | 0.0 | 1,401.8 | 0.409833 | 574.5 |

### Balanced operating balance sheet

Current assets comprise minimum operating cash, receivables, inventory and prepaids. “ROU + other” comprises operating-lease assets, goodwill/intangibles and other operating assets. Tax-timing balances and derivatives are outside this normalized operating balance sheet. Owner capital is the balancing claim after stripping excess cash.

| P | Operating current assets | Net PP&E | ROU + other assets | Total operating assets | Operating current liabilities | Lease + other LT liabilities | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,570.8 | 2,268.2 | 2,359.8 | 7,198.8 | 1,302.7 | 2,096.9 | 0.0 | 3,799.2 | 0.0 |
| 2 | 2,700.7 | 2,468.7 | 2,469.6 | 7,639.0 | 1,368.6 | 2,202.9 | 0.0 | 4,067.6 | 0.0 |
| 3 | 2,853.7 | 2,648.0 | 2,618.8 | 8,120.5 | 1,458.1 | 2,347.0 | 0.0 | 4,315.5 | 0.0 |
| 4 | 2,983.7 | 2,808.7 | 2,761.5 | 8,553.9 | 1,543.7 | 2,484.8 | 0.0 | 4,525.5 | 0.0 |
| 5 | 3,127.9 | 2,973.5 | 2,897.3 | 8,998.6 | 1,625.1 | 2,615.8 | 0.0 | 4,757.7 | 0.0 |
| 6 | 3,260.4 | 3,141.3 | 3,023.9 | 9,425.6 | 1,701.1 | 2,738.2 | 0.0 | 4,986.3 | 0.0 |
| 7 | 3,382.2 | 3,310.9 | 3,142.4 | 9,835.4 | 1,772.1 | 2,852.5 | 0.0 | 5,210.7 | 0.0 |
| 8 | 3,491.6 | 3,481.3 | 3,251.0 | 10,223.9 | 1,837.3 | 2,957.4 | 0.0 | 5,429.2 | 0.0 |
| 9 | 3,595.4 | 3,666.4 | 3,355.5 | 10,617.4 | 1,900.0 | 3,058.4 | 0.0 | 5,659.0 | 0.0 |
| 10 | 3,709.7 | 3,890.3 | 3,456.2 | 11,056.1 | 1,960.4 | 3,155.6 | 0.0 | 5,940.2 | 0.0 |

Period-11 NOPAT is **$1,711.5 million**. With `g = 2.5%`, `R = 15.77%`, and `L = 0`, period-11 net investment is **$271.3 million**, or **15.85% of NOPAT**. Period-11 owner cash flow is **$1,440.2 million** and terminal value is **$21,086.1 million**.

- PV of periods 1–10: **$7,497.6 million**
- PV of terminal value: **$8,641.8 million**
- Excess assets: **$361.8 million**
- Unfloored and floored equity value: **$16,501.1 million**
- **Value per share: $149.02**

## W2 — Regional franchise

Americas remains profitable but does not recover its old dominance. China Mainland and Rest of World comprise 43.1% of period-10 revenue and retain enough customer captivity and DTC economics to support a regional moat.

### Segment revenue

| Period ending | Americas | China Mainland | Rest of World | Total |
|---|---:|---:|---:|---:|
| 2027-11-24 | 6,885.5 | 2,045.6 | 1,595.6 | 10,526.7 |
| 2028-11-24 | 6,816.7 | 2,229.7 | 1,707.3 | 10,753.7 |
| 2029-11-24 | 6,816.7 | 2,408.1 | 1,809.8 | 11,034.5 |
| 2030-11-24 | 6,884.9 | 2,576.6 | 1,909.3 | 11,370.8 |
| 2031-11-24 | 6,988.1 | 2,731.2 | 2,004.8 | 11,724.1 |
| 2032-11-24 | 7,113.9 | 2,881.4 | 2,095.0 | 12,090.3 |
| 2033-11-24 | 7,256.2 | 3,025.5 | 2,178.8 | 12,460.5 |
| 2034-11-24 | 7,401.3 | 3,161.6 | 2,261.6 | 12,824.5 |
| 2035-11-24 | 7,549.3 | 3,288.1 | 2,340.7 | 13,178.2 |
| 2036-11-24 | 7,700.3 | 3,419.6 | 2,422.6 | 13,542.6 |

### Income and owner cash flow

| P | Gross margin | Operating margin | EBIT | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 54.0% | 13.0% | 1,368.5 | 957.9 | 526.3 | 610.6 | 49.7 | 79.0 | 0.0 | 745.1 | 0.914662 | 681.5 |
| 2 | 53.5% | 12.8% | 1,376.5 | 963.5 | 537.7 | 623.7 | 27.1 | 80.7 | 0.0 | 769.8 | 0.836607 | 644.0 |
| 3 | 54.0% | 13.2% | 1,456.6 | 1,019.6 | 540.7 | 629.0 | 9.5 | 77.2 | 0.0 | 844.6 | 0.765212 | 646.3 |
| 4 | 54.5% | 13.8% | 1,569.2 | 1,098.4 | 545.8 | 636.8 | 1.5 | 73.9 | 0.0 | 932.1 | 0.699911 | 652.4 |
| 5 | 54.5% | 13.7% | 1,606.2 | 1,124.3 | 551.0 | 650.7 | 13.0 | 70.3 | 0.0 | 941.3 | 0.640182 | 602.6 |
| 6 | 54.4% | 13.6% | 1,644.3 | 1,151.0 | 556.2 | 665.0 | 13.2 | 66.5 | 0.0 | 962.5 | 0.585550 | 563.6 |
| 7 | 54.3% | 13.5% | 1,682.2 | 1,177.5 | 560.7 | 679.1 | 12.7 | 62.3 | 0.0 | 984.1 | 0.535580 | 527.1 |
| 8 | 54.2% | 13.3% | 1,705.7 | 1,194.0 | 551.5 | 692.5 | 11.6 | 57.7 | 0.0 | 983.6 | 0.489875 | 481.8 |
| 9 | 54.1% | 13.2% | 1,732.9 | 1,213.1 | 540.3 | 705.0 | 10.2 | 52.7 | 0.0 | 985.4 | 0.448070 | 441.5 |
| 10 | 54.0% | 13.0% | 1,760.5 | 1,232.4 | 541.7 | 724.5 | 23.7 | 54.2 | 0.0 | 971.7 | 0.409833 | 398.2 |

### Balanced operating balance sheet

| P | Operating current assets | Net PP&E | ROU + other assets | Total operating assets | Operating current liabilities | Lease + other LT liabilities | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,582.0 | 2,226.5 | 2,351.5 | 7,160.0 | 1,297.7 | 2,088.9 | 0.0 | 3,773.5 | 0.0 |
| 2 | 2,648.4 | 2,386.4 | 2,398.2 | 7,433.0 | 1,325.7 | 2,133.9 | 0.0 | 3,973.4 | 0.0 |
| 3 | 2,706.5 | 2,543.5 | 2,455.9 | 7,705.9 | 1,360.3 | 2,189.6 | 0.0 | 4,156.0 | 0.0 |
| 4 | 2,766.2 | 2,698.3 | 2,525.0 | 7,989.5 | 1,401.8 | 2,256.3 | 0.0 | 4,331.4 | 0.0 |
| 5 | 2,840.5 | 2,857.7 | 2,597.6 | 8,295.8 | 1,445.3 | 2,326.5 | 0.0 | 4,524.0 | 0.0 |
| 6 | 2,917.1 | 3,022.0 | 2,672.8 | 8,612.0 | 1,490.5 | 2,399.1 | 0.0 | 4,722.4 | 0.0 |
| 7 | 2,994.0 | 3,191.6 | 2,748.9 | 8,934.5 | 1,536.1 | 2,472.6 | 0.0 | 4,925.8 | 0.0 |
| 8 | 3,068.6 | 3,379.5 | 2,823.7 | 9,271.8 | 1,581.0 | 2,544.8 | 0.0 | 5,146.0 | 0.0 |
| 9 | 3,140.1 | 3,586.3 | 2,896.4 | 9,622.7 | 1,624.6 | 2,615.0 | 0.0 | 5,383.2 | 0.0 |
| 10 | 3,226.9 | 3,812.4 | 2,971.3 | 10,010.5 | 1,669.5 | 2,687.3 | 0.0 | 5,653.7 | 0.0 |

Period-11 NOPAT is **$1,263.2 million**. With `g = 2.5%`, `R = 12.0%`, and `L = 0`, period-11 net investment is **$263.2 million**, or **20.83% of NOPAT**. Period-11 owner cash flow is **$1,000.0 million** and terminal value is **$14,641.6 million**.

- PV of periods 1–10: **$5,639.1 million**
- PV of terminal value: **$6,000.6 million**
- Excess assets: **$361.8 million**
- Unfloored and floored equity value: **$12,001.5 million**
- **Value per share: $108.38**

## W3 — Brand commoditization

Revenue contracts through period 4 and then grows only slowly. Store and inventory resizing create working-capital releases, but continuing promotions and lost customer preference prevent margins from returning to prior levels.

### Segment revenue

| Period ending | Americas | China Mainland | Rest of World | Total |
|---|---:|---:|---:|---:|
| 2027-11-24 | 6,672.5 | 1,887.5 | 1,492.5 | 10,052.5 |
| 2028-11-24 | 6,338.9 | 1,830.8 | 1,462.7 | 9,632.4 |
| 2029-11-24 | 6,148.7 | 1,794.2 | 1,448.1 | 9,391.0 |
| 2030-11-24 | 6,087.3 | 1,776.3 | 1,448.1 | 9,311.6 |
| 2031-11-24 | 6,087.3 | 1,776.3 | 1,455.3 | 9,318.8 |
| 2032-11-24 | 6,117.7 | 1,785.2 | 1,469.8 | 9,372.7 |
| 2033-11-24 | 6,178.9 | 1,803.0 | 1,488.2 | 9,470.1 |
| 2034-11-24 | 6,256.1 | 1,825.5 | 1,510.5 | 9,592.2 |
| 2035-11-24 | 6,349.9 | 1,852.9 | 1,533.2 | 9,736.1 |
| 2036-11-24 | 6,445.2 | 1,880.7 | 1,556.2 | 9,882.1 |

### Income and owner cash flow

| P | Gross margin | Operating margin | EBIT | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 52.0% | 10.0% | 1,005.3 | 703.7 | 482.5 | 452.4 | 45.7 | 50.3 | 0.0 | 637.9 | 0.914662 | 583.5 |
| 2 | 50.0% | 8.5% | 818.8 | 573.1 | 452.7 | 385.3 | 16.7 | 38.5 | 0.0 | 585.4 | 0.836607 | 489.7 |
| 3 | 48.0% | 7.0% | 657.4 | 460.2 | 432.0 | 328.7 | 27.6 | 28.2 | 0.0 | 507.6 | 0.765212 | 388.5 |
| 4 | 46.0% | 5.5% | 512.1 | 358.5 | 419.0 | 279.3 | 39.8 | 18.6 | 0.0 | 439.7 | 0.699911 | 307.8 |
| 5 | 46.0% | 5.5% | 512.5 | 358.8 | 400.7 | 279.6 | (45.9) | 18.6 | 0.0 | 507.2 | 0.640182 | 324.7 |
| 6 | 46.5% | 5.6% | 524.9 | 367.4 | 384.3 | 290.6 | (42.3) | 18.7 | 0.0 | 484.7 | 0.585550 | 283.8 |
| 7 | 47.0% | 5.7% | 539.8 | 377.9 | 369.3 | 303.0 | (20.6) | 18.9 | 0.0 | 445.8 | 0.535580 | 238.8 |
| 8 | 47.5% | 5.8% | 556.3 | 389.4 | 345.3 | 316.5 | (19.4) | 19.2 | 0.0 | 418.4 | 0.489875 | 205.0 |
| 9 | 48.0% | 5.9% | 574.4 | 402.1 | 321.3 | 331.0 | (8.8) | 19.5 | 0.0 | 381.7 | 0.448070 | 171.0 |
| 10 | 48.0% | 6.0% | 592.9 | 415.0 | 306.3 | 345.9 | (9.2) | 19.8 | 0.0 | 365.0 | 0.409833 | 149.6 |

### Balanced operating balance sheet

| P | Operating current assets | Net PP&E | ROU + other assets | Total operating assets | Operating current liabilities | Lease + other LT liabilities | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,495.8 | 2,097.7 | 2,254.1 | 6,847.6 | 1,239.2 | 1,994.8 | 0.0 | 3,613.6 | 0.0 |
| 2 | 2,439.7 | 2,081.4 | 2,167.8 | 6,688.8 | 1,187.5 | 1,911.4 | 0.0 | 3,590.0 | 0.0 |
| 3 | 2,425.5 | 2,013.5 | 2,118.2 | 6,557.1 | 1,157.7 | 1,863.5 | 0.0 | 3,535.9 | 0.0 |
| 4 | 2,451.5 | 1,894.8 | 2,101.8 | 6,448.2 | 1,147.9 | 1,847.7 | 0.0 | 3,452.6 | 0.0 |
| 5 | 2,406.8 | 1,792.1 | 2,103.3 | 6,302.3 | 1,148.8 | 1,849.2 | 0.0 | 3,304.3 | 0.0 |
| 6 | 2,373.9 | 1,715.5 | 2,114.4 | 6,203.8 | 1,155.4 | 1,859.9 | 0.0 | 3,188.5 | 0.0 |
| 7 | 2,370.1 | 1,665.2 | 2,134.4 | 6,169.8 | 1,167.4 | 1,879.2 | 0.0 | 3,123.2 | 0.0 |
| 8 | 2,371.9 | 1,652.0 | 2,159.5 | 6,183.4 | 1,182.5 | 1,903.4 | 0.0 | 3,097.5 | 0.0 |
| 9 | 2,388.0 | 1,676.9 | 2,189.1 | 6,254.0 | 1,200.2 | 1,932.0 | 0.0 | 3,121.8 | 0.0 |
| 10 | 2,404.1 | 1,731.8 | 2,219.1 | 6,355.0 | 1,218.2 | 1,960.9 | 0.0 | 3,175.8 | 0.0 |

Period-11 NOPAT is **$421.3 million**. With `g = 1.5%`, no surviving economic moat, `R = r = 9.33%`, and `L = 0`, period-11 net investment is **$67.7 million**, or **16.08% of NOPAT**. Period-11 owner cash flow is **$353.5 million** and terminal value is **$4,515.3 million**.

- PV of periods 1–10: **$3,142.3 million**
- PV of terminal value: **$1,850.5 million**
- Excess assets: **$361.8 million**
- Unfloored and floored equity value: **$5,354.6 million**
- **Value per share: $48.36**

## W4 — Formal retrenchment

This outcome is valued as a stress recovery rather than as a going concern. Recovery rates and restructuring cost are judgments, not management estimates.

### Recovered assets

| Asset | Book/proxy amount | Recovery assumption | Recovered amount |
|---|---:|---:|---:|
| Cash after disclosed post-quarter repurchase | 1,270.937 | 100% | 1,270.9 |
| Accounts receivable | 171.164 | 95% | 162.6 |
| Inventory | 1,711.450 | 40% | 684.6 |
| Prepaid and receivable income taxes | 479.948 | 80% | 384.0 |
| Prepaids and other current assets | 193.288 | 10% | 19.3 |
| Net PP&E | 2,046.363 | 20% | 409.3 |
| ROU lease assets | 1,947.077 | 0% | 0.0 |
| Goodwill and intangibles | 188.370 | 0% | 0.0 |
| Deferred tax assets | 24.537 | 50% | 12.3 |
| Other non-current assets | 332.644 | 25% | 83.2 |
| **Total recovered assets** |  |  | **3,026.1** |

### Claims and exit costs

| Claim or cost | Assumption | Amount |
|---|---|---:|
| Accounts payable | 100% | 346.7 |
| Accrued liabilities | 100% | 584.9 |
| Accrued compensation | 100% | 122.7 |
| Current income taxes | 100% | 67.4 |
| Gift-card liability | 100% | 277.3 |
| Other current liabilities | 100% | 35.9 |
| Operating-lease claims | 50% of $2,141.127 million | 1,070.6 |
| Deferred tax liabilities | 100% | 57.0 |
| Other non-current liabilities | 100% | 60.3 |
| Restructuring and administration | 5% of $10,425 million FY2026 revenue midpoint | 521.3 |
| **Total claims and costs** |  | **3,144.1** |

Under Armour’s formal restructuring supports the relevant categories—severance, transformation, contract termination, facility, software and asset impairments—but not LULU’s recovery percentages. Under Armour expected up to $305 million of charges, including $139 million cash and $166 million non-cash. [Under Armour, Q2 FY2027 Form 10-Q, Note 11 pp.17–18, filed November 6 and retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1336917/000133691726000163/ua-20260930.htm).

- Recovered assets: **$3,026.1 million**
- Claims and costs: **$3,144.1 million**
- Unfloored equity: **$(118.0) million**
- Unfloored value per share: **$(1.07)**
- Floored equity and per-share value: **$0**

## Material assumptions and evidence

| Assumption | Value and classification | Outcomes | Evidence |
|---|---|---|---|
| FY2026 revenue base and allocation | $10,425 midpoint sourced; regional allocation Americas $7,020, China $1,895, ROW $1,510 judgment | W1–W3 | Management guided to $10.350–$10.500 billion and Q3 revenue of $2.290–$2.320 billion. First-half regional revenue was Americas $3,237.982 million, China $885.490 million and ROW $763.762 million. [lululemon Q2 results, “2026 Outlook”](https://corporate.lululemon.com/newsroom/press-releases/2026/09-03-2026-210528733); [Q2 FY2026 10-Q, MD&A pp.28–29](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), retrieved November 24, 2026. |
| FY2027 annual segment growth used in period-one bridge | W1: Americas −1%, China +7%, ROW +5%; W2: −3%, +10%, +7%; W3: −7%, −1%, −2%; all judgment | W1–W3 | Q2 revenue and comparable sales weakened across regions, but first-half reported China and ROW revenue still increased 16.4% and 8.8%, partly from stores. Americas first-half revenue fell 5.7%. [Q2 FY2026 10-Q, regional MD&A pp.28–29](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), retrieved November 24, 2026. |
| Period 2–10 segment growth | W1 Americas `4, 6, 5.5, 5, 4.5, 4, 3.5, 3.2, 3%`; China `8, 8, 7, 6, 5, 4.5, 4, 3.8, 3.5%`; ROW `6, 7, 6, 5.5, 5, 4.5, 4, 3.8, 3.5%`. W2 Americas `−1, 0, 1, 1.5, 1.8, 2, 2, 2, 2%`; China `9, 8, 7, 6, 5.5, 5, 4.5, 4, 4%`; ROW `7, 6, 5.5, 5, 4.5, 4, 3.8, 3.5, 3.5%`. W3 Americas `−5, −3, −1, 0, 0.5, 1, 1.25, 1.5, 1.5%`; China `−3, −2, −1, 0, 0.5, 1, 1.25, 1.5, 1.5%`; ROW `−2, −1, 0, 0.5, 1, 1.25, 1.5, 1.5, 1.5%`; judgment | Respective outcome | These values quantify, without altering, the weigh stage’s causal paths. Current regional traffic, comparable sales and opening contributions are disclosed in the Q2 FY2026 10-Q, MD&A pp.20–21 and 28–29, retrieved November 24, 2026. |
| Gross and operating margins | W1 gross `54.5→57.5→56.5%`, operating `13.5→17.0→15.0%`; W2 gross `54.0→53.5→54.0%`, operating `13.0→12.8→13.8→13.0%`; W3 gross `52→46→48%`, operating `10→5.5→6%`; judgment | W1–W3 | Q2 normalized gross and operating margins were approximately 54.9% and 13.2% after removing the 5.6-point tariff-refund benefit. FY2025 operating margin was 19.9%. Nike FY2026 produced derived operating income of $3,797 million on $46,398 million revenue, or 8.18%; Under Armour’s latest six-month operating margin was 2.63%. [LULU Q2 results](https://corporate.lululemon.com/newsroom/press-releases/2026/09-03-2026-210528733); [LULU FY2025 10-K, MD&A pp.28–29](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm); [Nike FY2026 10-K, Consolidated Statements of Income](https://www.sec.gov/Archives/edgar/data/320187/000032018726000088/nke-20260531.htm); [Under Armour Q2 FY2027 10-Q, statement of operations p.2](https://www.sec.gov/Archives/edgar/data/1336917/000133691726000163/ua-20260930.htm), retrieved November 24, 2026. |
| D&A and capex ratios | W1 D&A `5.0→4.2%`, capex `6.2→5.3%`; W2 D&A `5.0→4.0%`, capex `5.8→5.35%`; W3 D&A `4.8→3.1%`, capex `4.5→3.0→3.5%`; judgment | W1–W3 | TTM D&A and capex were $539.651 million and $627.697 million, or 4.86% and 5.66% of revenue. FY2025 ratios were 4.47% and 6.13%; FY2024 ratios were 4.22% and 6.51%. [FY2025 10-K, cash-flow statement pp.47–48](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm); [Q2 FY2026 10-Q, cash-flow statement p.7](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), retrieved November 24, 2026. |
| Operating NWC ratios | W1 `7.0→6.0%`; W2 `7.2→7.3→6.5%`; W3 `7.5→9.0→7.0%`; judgment | W1–W3 | August 2 narrow operating NWC was derived at $708.275 million from receivables, inventory, prepaids and the disclosed operating current liabilities, or 6.38% of TTM revenue. The forecast raises the ratio during repair or distress and later normalizes it. [Q2 FY2026 10-Q, balance sheet p.3](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), retrieved November 24, 2026. |
| Other reinvestment | W1/W2 `0.75→0.40%` of revenue; W3 `0.50→0.20%`; judgment. Includes cloud implementation and other non-current operating-asset cash outflows; acquisitions remain zero | W1–W3 | TTM other investing and other non-current operating-asset cash outflows totaled $84.857 million, or 0.76% of revenue. Internal-use software is already included in capex. [FY2025 10-K, cash-flow statement and Note 23 pp.47–48 and 73](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm); [Q2 FY2026 10-Q, cash-flow statement p.7 and Note 10 pp.15–16](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), retrieved November 24, 2026. |
| SBC | W1 `0.90→0.70%`; W2 `0.90→0.80%`; W3 `0.80→0.50%` of revenue; judgment and included in operating expense | W1–W3 | TTM SBC was $91.231 million, or 0.82% of revenue. First-half FY2026 expense was $50.275 million. Unrecognized compensation was $173.3 million over 2.4 years. [Q2 FY2026 10-Q, cash-flow statement p.7 and Note 6 p.11](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), retrieved November 24, 2026. |
| Tax rate | 30.0% judgment | W1–W3 | H1 FY2026 effective rate was 30.4%, FY2025 was 29.5%, and guidance assumes approximately 30%. The U.S. statutory rate was 21%. FY2025 cash tax of $1,015.444 million equaled 45.353% of derived pretax income, but was distorted by tax timing and receivables. NOL carryforwards were only $35 million, with a $2.267 million deferred-tax asset. [Q2 FY2026 10-Q, MD&A p.29](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm); [FY2025 10-K, Note 20 pp.69–71](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm), retrieved November 24, 2026. |
| Financing and liability classification | Funded debt $0 and `L=0`; leases, supplier finance and defined-contribution pension expense are operating; judgment consistent with accounting presentation | W1–W3 | No revolver borrowing was outstanding; the $39.6 million supplier-finance balance remained in AP without changed payment terms; leases were reported as operating and rent is included in operating costs; benefit plans are defined contribution. [Q2 FY2026 10-Q, balance sheet p.3 and Notes 4–6 pp.10–12](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), retrieved November 24, 2026. |
| Share count | 105.594064 million common + 5.115961 million exchangeable + 0.021 million latest-quarter dilution = 110.731 million; derived | All | [Q2 FY2026 10-Q, cover page and EPS statement p.4](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), filed September 3 and retrieved November 24, 2026. Shares are held constant; no repurchase benefit is modeled. |
| Cash and excess assets | Filed cash $1,389.737 less disclosed $118.800 post-quarter repurchase = $1,270.937 proxy. Minimum operating cash = 5% × $10,425 = $521.250. Gross excess = $749.687. Only the 48.257029% domestic proportion of excess is included, producing $361.777; derived from a conservative judgment | All | The filing disclosed the repurchase through August 28 and FY2025 cash outside the U.S. of $935.1 million out of $1,807.202 million total. It also identified $1.6 billion of Canadian net investment as indefinitely reinvested. [Q2 FY2026 10-Q, Note 9 pp.14–15](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm); [FY2025 10-K, Note 20 p.69](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm), retrieved November 24, 2026. |
| Operating-balance-sheet ratios | Operating cash 5% of revenue; AR 1.543%, prepaids 1.742%, AP 3.125%, accrued liabilities 5.272%, compensation 1.106%, gift cards 2.500%, other current liabilities 0.324%, ROU assets 17.551%, lease liabilities 19.300%, other operating assets 2.998%, and other non-current liabilities 0.543%; derived from August 2 balances and TTM revenue. Inventory is the residual that delivers each outcome’s NWC ratio | W1–W3 | [Q2 FY2026 10-Q, balance sheet p.3 and Note 10 pp.15–16](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), retrieved November 24, 2026. PP&E rolls as opening PP&E + capex − allocated depreciation; other assets roll with additions and implied amortization. |
| Historical ROIC | 34.05% derived approximation: normalized TTM NOPAT $1,305.203 divided by average invested capital $3,832.952 | W1–W3 benchmark | Invested capital is equity less cash above 5% of revenue at February 1 and August 2; leases remain operating. The measure is not a company-reported ROIC and is sensitive to excess-cash and lease classifications. |
| Terminal growth | W1/W2 2.5%; W3 1.5%; judgment | W1–W3 | The September 2026 FOMC projection showed 2.0% longer-run real GDP growth and 2.0% longer-run PCE inflation. The model’s growth rates are below their combined nominal implication; W3 is below inflation because it assumes continuing share loss. [Federal Reserve, “Summary of Economic Projections,” Table 1, September 16, retrieved November 24, 2026](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm). |
| Return on new capital | W1 15.77%; W2 12.00%; W3 9.33% | W1–W3 | Damodaran’s January 2026 U.S. apparel benchmark reports 15.77% lease- and R&D-adjusted after-tax ROIC. W1 uses that benchmark. W2 applies a judgment haircut because its moat is regional. W3 has no terminal moat and therefore uses `R=r`. [Damodaran, “Return on Capital by Sector—US,” Apparel row, retrieved November 24, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html). |
| W4 recovery | Asset recovery rates 0–100%, 50% lease-claim settlement, and restructuring/administration equal to 5% of FY2026 midpoint revenue; judgment | W4 | LULU’s August 2 balance sheet supplies the asset and claim bases. Under Armour’s restructuring establishes the relevant cost categories but not the percentages. [LULU Q2 FY2026 10-Q, balance sheet p.3](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm); [Under Armour Q2 FY2027 10-Q, Note 11 pp.17–18](https://www.sec.gov/Archives/edgar/data/1336917/000133691726000163/ua-20260930.htm), retrieved November 24, 2026. |

## Limitations and disagreements in the evidence

- Q3 FY2026 results were not available. Apart from the disclosed $118.8 million repurchase, post-August cash from operations, capex, foreign exchange and any later repurchases is assumed net zero. The resulting cash error changes equity value dollar-for-dollar.
- Treating all foreign-proportion excess cash as unavailable is conservative. Foreign cash is not necessarily legally trapped, but the latest filing does not provide an August geographic split or a current repatriation cost.
- Segment capital, mature international store returns, full-price mix and customer retention are undisclosed. Regional revenue paths therefore remain judgments.
- The 110.731 million share count is an August proxy, not the exact November diluted count. Unvested or anti-dilutive awards could raise dilution; later repurchases could lower it.
- The operating balance sheets are normalized operating statements, not full GAAP balance-sheet forecasts. Tax-timing accounts, derivatives and accumulated OCI are excluded.
- Lease treatment is consequential. The model treats leases as operating because rent is already in operating expense and ROU assets accompany the liabilities. A financing treatment would require adding rent back, imputing depreciation and interest, and changing `L`.
- The 30% tax rate does not separately quantify the unresolved transfer-pricing exposure. The FY2025 cash-tax rate is unsuitable as a recurring rate because of payment timing.
- Terminal value represents 52.4% of W1 equity, 50.0% of W2 equity and 34.6% of W3 equity. Terminal margin, growth and return on new capital therefore remain material judgment risks.
- W4 is a contemporaneous stress recovery. It does not forecast the exact date or administrative process of a restructuring. Reasonable changes to recoveries can produce positive or more negative unfloored common value, although the base is floored at zero.
- No stock price, analyst estimate, target price or reverse DCF was used.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| W1 | 15.0% | Judgment between LULU FY2025’s 19.9% and Nike FY2026’s derived 8.18% | Global premium-brand customer captivity, community feedback, product know-how and controlled DTC remain mutually reinforcing | 15.77% | Damodaran January 2026 U.S. apparel lease- and R&D-adjusted after-tax ROIC: 15.77% |
| W2 | 13.0% | Same LULU/Nike bracket, reduced for a permanently weaker Americas franchise and multinational corporate cost | Regional customer captivity and DTC position; China and ROW are 43.1% of period-10 revenue and large enough to carry the moat | 12.00% | Judgment haircut to the 15.77% apparel benchmark |
| W3 | 6.0% | Between Nike FY2026’s 8.18% and Under Armour’s latest six-month 2.63% | None; trademarks prevent passing-off but not equivalent competing products | 9.33% | None; `R=r` |

## Sensitivities

“Ratios held” keeps period-4 operating margin, capex, D&A and NWC ratios through periods 5–10: W1 17.0%/5.8%/5.0%/6.5%; W2 13.8%/5.6%/4.8%/7.0%; W3 5.5%/3.0%/4.5%/9.0%.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| W1 | $174.61 | $129.95 | $149.02 | $162.40 |
| W2 | $126.22 | $95.08 | $108.38 | $113.25 |
| W3 | $53.81 | $44.08 | $48.36 | $48.13 |
| W4 | N/A — $0 recovery | N/A — $0 recovery | N/A — $0 recovery | N/A — $0 recovery |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Product renewal | 0.30 | $149.02 |
| W2 | Regional franchise | 0.40 | $108.38 |
| W3 | Brand commoditization | 0.25 | $48.36 |
| W4 | Formal retrenchment | 0.05 | $0.00 |
| **Probability-weighted model output** |  | **1.00** | **$100.15** |