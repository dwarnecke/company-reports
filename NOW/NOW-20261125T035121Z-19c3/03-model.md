# ServiceNow — Model

**Constants —** `r = 9.32% [D] = 4.91% [S]` nominal 10-year Treasury par yield on 2026-11-24 plus `4.41% [S]` Damodaran trailing-12-month adjusted-payout U.S. ERP on 2026-11-01, added as decimals without rounding; valuation date `2026-11-24`; diluted shares `1,043.011 million [S]`, split-adjusted; excess assets `$7,955.083 million [D/J]`; `L = 64.8117839607% [D]`; units are USD millions except per-share values. Sources: [U.S. Treasury daily par-yield curve, row 11/24/2026](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), columns at lines 562–568 and row at line 793; [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026”; [ServiceNow Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm), diluted shares at lines 1067–1077. Retrieved 2026-11-24.

`[S]` means sourced, `[D]` derived, and `[J]` judgment. Every forecast and valuation output below is `[D]` from the stated `[J]` assumptions. Calculations retain decimal precision; presentation is rounded. The repeat-multiplication check in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261125T035121Z-19c3/workings/03-model-dcf.ps1) gives `1/(1.10)^2 = 0.82644628`.

## Forecast construction

Periods end each November 24, from P1 on 2027-11-24 through P10 on 2036-11-24. Cash is at period end.

ServiceNow reports one operating segment. The model therefore uses its two disclosed revenue streams—subscription and professional services—as the revenue segments, without inventing unavailable product revenue. The filing confirms one reportable segment at lines 1141–1154 of the [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

P1 combines:

- 37 days at the Q4 2026 exit run-rate;
- 328 days of the outcome’s FY2027 path;
- Q4 subscription revenue of `$4.250 billion [S/D]`, the midpoint of company guidance of `$4.245–$4.255 billion`;
- Q4 services revenue of `$120 million [J]`, close to the latest `$118 million` quarter.

This gives FY2026 subscription revenue of `$15.786 billion [D]`, within full-year guidance of `$15.780–$15.790 billion`. Guidance is from the [Q3 earnings exhibit](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000095/erq3fy262.htm), lines 142–194.

The latest balance sheet is September 30. No subsequent balance sheet or material post-quarter financing filing was available by November 24. I therefore leave unobservable October 1–November 24 net cash movement at zero rather than estimate it. P1 starts after the valuation date, so it does not double-count that interval. This is conservative if cash accumulated.

Negative working-capital investment is a cash source: subscriptions are commonly collected before service. Deferred commissions remain operating assets and deferred revenue remains operating funding. Operating balance checks equal:

`operating assets – operating liabilities – financing debt – owner capital = 0`.

SBC is included in gross and functional expenses and is shown only as a memorandum line; it is never added back.

## W1 — Control-layer winner

Revenue remains near 19% through P2, then fades as scale rises. Subscription gross margin increases from 76.5% to 83.5% as acquired amortization fades, cloud utilization improves and AI/security products support pricing. Sales, R&D and G&A together decline from 56.8% to 47.5% of revenue. This produces a P10 margin of 34.79%; SBC remains a 7% expense at P10.

### Operating schedule

| P | Subscription | Services | Revenue | Growth | Gross profit | Operating income | Margin | SBC in expenses | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 18,746.2 | 498.5 | 19,244.8 | 18.55% | 14,191.3 | 3,260.3 | 16.94% | 2,790.5 | 324.9 | 704.5 | 2,230.9 |
| 2 | 22,308.0 | 558.4 | 22,866.4 | 18.82% | 17,288.6 | 4,574.9 | 20.01% | 3,087.0 | 287.0 | 1,029.1 | 3,258.8 |
| 3 | 26,323.4 | 614.2 | 26,937.7 | 17.80% | 20,865.7 | 6,265.5 | 23.26% | 3,367.2 | 254.0 | 1,442.8 | 4,568.7 |
| 4 | 30,535.2 | 663.3 | 31,198.5 | 15.82% | 24,567.6 | 8,125.9 | 26.05% | 3,587.8 | 215.5 | 1,898.5 | 6,011.9 |
| 5 | 34,810.1 | 703.1 | 35,513.3 | 13.83% | 28,391.3 | 10,208.5 | 28.75% | 3,728.9 | 173.3 | 2,408.5 | 7,626.8 |
| 6 | 38,987.3 | 738.3 | 39,725.6 | 11.86% | 32,091.9 | 12,109.9 | 30.48% | 3,773.9 | 130.9 | 2,875.0 | 9,104.1 |
| 7 | 42,886.1 | 767.8 | 43,653.9 | 9.89% | 35,571.1 | 13,962.4 | 31.98% | 3,841.5 | 88.8 | 3,329.7 | 10,543.9 |
| 8 | 46,316.9 | 798.6 | 47,115.5 | 7.93% | 38,615.6 | 15,717.4 | 33.36% | 3,769.2 | 49.8 | 3,760.2 | 11,907.4 |
| 9 | 49,096.0 | 830.5 | 49,926.5 | 5.97% | 41,078.2 | 17,113.5 | 34.28% | 3,744.5 | 17.0 | 4,103.2 | 12,993.3 |
| 10 | 51,550.8 | 863.7 | 52,414.5 | 4.98% | 43,131.3 | 18,234.4 | 34.79% | 3,669.0 | 0.0 | 4,376.3 | 13,858.1 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner CF | Op. assets | Op. liabilities | Invested capital | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,635.8 | 866.0 | -1,164.0 | 577.3 | -1,356.5 | -879.2 | 2,708.2 | 24,363.0 | 13,990.9 | 10,372.1 | 6,644.8 | 3,727.2 | 0.0 |
| 2 | 1,829.3 | 1,029.0 | -1,063.4 | 686.0 | -1,177.7 | -763.3 | 3,673.2 | 25,708.7 | 16,438.4 | 9,270.3 | 5,881.5 | 3,388.8 | 0.0 |
| 3 | 2,020.3 | 1,158.3 | -1,186.3 | 673.4 | -1,374.9 | -891.1 | 5,052.5 | 27,115.7 | 19,146.7 | 7,969.0 | 4,990.5 | 2,978.6 | 0.0 |
| 4 | 2,183.9 | 1,279.1 | -1,229.0 | 624.0 | -1,509.8 | -978.5 | 6,543.2 | 28,442.2 | 21,922.2 | 6,520.1 | 4,011.9 | 2,508.1 | 0.0 |
| 5 | 2,308.4 | 1,385.0 | -1,230.4 | 639.2 | -1,514.5 | -981.6 | 8,159.7 | 30,025.8 | 24,665.9 | 5,359.9 | 3,030.4 | 2,329.5 | 0.0 |
| 6 | 2,383.5 | 1,469.8 | -1,185.2 | 595.9 | -1,503.0 | -974.1 | 9,632.9 | 31,833.2 | 27,269.4 | 4,563.8 | 2,056.2 | 2,507.6 | 0.0 |
| 7 | 2,401.0 | 1,571.5 | -1,087.1 | 523.8 | -1,392.7 | -902.7 | 11,034.0 | 33,369.1 | 29,611.9 | 3,757.2 | 1,153.6 | 2,603.7 | 0.0 |
| 8 | 2,355.8 | 1,649.0 | -937.1 | 471.2 | -1,172.7 | -760.1 | 12,320.0 | 34,603.8 | 31,577.9 | 3,026.0 | 393.5 | 2,632.5 | 0.0 |
| 9 | 2,246.7 | 1,747.4 | -736.1 | 499.3 | -736.1 | -393.5 | 13,335.9 | 35,615.0 | 33,056.9 | 2,558.1 | 0.0 | 2,558.1 | 0.0 |
| 10 | 2,201.4 | 1,834.5 | -633.1 | 524.1 | -475.8 | 0.0 | 14,333.9 | 36,597.0 | 34,279.1 | 2,318.0 | 0.0 | 2,318.0 | 0.0 |

P11 NOPAT is `$14,377.8 million`; `R = 18%` requires reinvestment of 20.83% of NOPAT. P11 owner cash flow is `$13,323.8 million`, producing a `$239,206.3 million` terminal value. Explicit cash-flow PV is `$48,682.6 million`, terminal PV `$98,124.3 million`, and equity value including excess assets is `$154,762.0 million`, or **$148.38 per share**. The unfloored and floored values are identical.

## W2 — Embedded incumbent

AI supports retention and selected upsell but does not create a universal control layer. Subscription growth fades from the mid-teens to 3.8%. Subscription gross margin recovers only to 81.5%; sales, R&D and G&A remain 52% of revenue. P10 operating margin is 28.03%, with SBC still 8% of revenue.

### Operating schedule

| P | Subscription | Services | Revenue | Growth | Gross profit | Operating income | Margin | SBC in expenses | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 18,320.6 | 482.5 | 18,803.1 | 15.83% | 13,754.8 | 2,755.0 | 14.65% | 2,820.5 | 324.9 | 583.2 | 1,846.8 |
| 2 | 21,068.7 | 521.1 | 21,589.8 | 14.82% | 16,092.7 | 3,613.7 | 16.74% | 3,022.6 | 280.3 | 800.0 | 2,533.4 |
| 3 | 23,807.7 | 557.6 | 24,365.2 | 12.86% | 18,486.4 | 4,622.5 | 18.97% | 3,167.5 | 244.2 | 1,050.8 | 3,327.5 |
| 4 | 26,426.5 | 591.0 | 27,017.5 | 10.89% | 20,847.4 | 5,717.6 | 21.16% | 3,242.1 | 209.6 | 1,321.9 | 4,186.0 |
| 5 | 28,804.9 | 620.6 | 29,425.5 | 8.91% | 22,986.3 | 6,743.5 | 22.92% | 3,236.8 | 178.2 | 1,575.7 | 4,989.6 |
| 6 | 31,109.3 | 645.4 | 31,754.7 | 7.92% | 25,062.3 | 7,819.6 | 24.62% | 3,175.5 | 151.6 | 1,840.3 | 5,827.6 |
| 7 | 33,131.4 | 668.0 | 33,799.4 | 6.44% | 26,869.8 | 8,719.6 | 25.80% | 3,210.9 | 128.1 | 2,062.0 | 6,529.5 |
| 8 | 34,953.6 | 691.3 | 35,645.0 | 5.46% | 28,416.9 | 9,596.4 | 26.92% | 3,208.0 | 109.6 | 2,276.8 | 7,210.0 |
| 9 | 36,526.5 | 715.5 | 37,242.1 | 4.48% | 29,804.9 | 10,439.0 | 28.03% | 3,165.6 | 96.7 | 2,482.2 | 7,860.2 |
| 10 | 37,914.6 | 740.6 | 38,655.1 | 3.79% | 30,937.4 | 10,836.7 | 28.03% | 3,092.4 | 90.2 | 2,579.2 | 8,167.3 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner CF | Op. assets | Op. liabilities | Invested capital | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,598.3 | 752.1 | -1,029.6 | 282.0 | -1,593.6 | -1,032.9 | 2,407.6 | 23,789.3 | 13,669.9 | 10,119.5 | 6,491.1 | 3,628.3 | 0.0 |
| 2 | 1,727.2 | 863.6 | -751.4 | 323.8 | -1,291.1 | -836.8 | 2,987.7 | 24,350.6 | 15,472.7 | 8,877.9 | 5,654.3 | 3,223.6 | 0.0 |
| 3 | 1,803.0 | 950.2 | -723.0 | 341.1 | -1,234.6 | -800.2 | 3,762.0 | 24,890.0 | 17,210.0 | 7,680.1 | 4,854.1 | 2,825.9 | 0.0 |
| 4 | 1,837.2 | 1,026.7 | -662.2 | 351.2 | -1,121.5 | -726.8 | 4,580.7 | 25,383.8 | 18,804.2 | 6,579.6 | 4,127.3 | 2,452.3 | 0.0 |
| 5 | 1,824.4 | 1,088.7 | -568.3 | 353.1 | -950.8 | -616.2 | 5,324.1 | 25,981.6 | 20,176.1 | 5,805.5 | 3,511.0 | 2,294.5 | 0.0 |
| 6 | 1,810.0 | 1,143.2 | -524.4 | 349.3 | -842.0 | -545.7 | 6,123.9 | 26,945.0 | 21,445.0 | 5,500.0 | 2,965.3 | 2,534.6 | 0.0 |
| 7 | 1,757.6 | 1,183.0 | -424.5 | 338.0 | -661.1 | -428.5 | 6,762.2 | 27,732.0 | 22,476.6 | 5,255.4 | 2,536.9 | 2,718.5 | 0.0 |
| 8 | 1,711.0 | 1,247.6 | -351.8 | 356.4 | -458.7 | -297.3 | 7,371.4 | 28,431.7 | 23,335.6 | 5,096.1 | 2,239.6 | 2,856.5 | 0.0 |
| 9 | 1,638.7 | 1,303.5 | -268.4 | 372.4 | -231.2 | -149.8 | 7,941.5 | 29,044.2 | 23,996.3 | 5,047.8 | 2,089.7 | 2,958.1 | 0.0 |
| 10 | 1,623.5 | 1,352.9 | -205.5 | 386.6 | -89.5 | -58.0 | 8,198.8 | 29,632.2 | 24,507.4 | 5,124.8 | 2,031.7 | 3,093.1 | 0.0 |

P11 NOPAT is `$8,544.8 million`; `R = 14%` requires reinvestment of 26.79%. P11 owner cash flow is `$7,672.7 million`, producing a `$137,750.2 million` terminal value. Explicit PV is `$31,949.1 million`, terminal PV `$56,506.2 million`, and equity value `$96,410.4 million`, or **$92.43 per share**. The unfloored and floored values are identical.

## W3 — Bundled bypass

Growth falls below zero in P4–P5 as rival suites capture interfaces and new workloads. Deferred-revenue funding weakens, customer collection periods rise and subscription gross margin reaches 70%. After resizing, revenue returns to 3% growth and operating margin recovers only to 12.87%. No excess-return moat is allowed in the terminal period.

### Operating schedule

| P | Subscription | Services | Revenue | Growth | Gross profit | Operating income | Margin | SBC in expenses | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 17,327.6 | 450.3 | 17,778.0 | 9.52% | 12,597.3 | 1,486.0 | 8.36% | 2,755.6 | 324.9 | 278.7 | 882.4 |
| 2 | 18,194.0 | 450.3 | 18,644.4 | 4.87% | 13,238.4 | 1,399.2 | 7.50% | 2,796.7 | 290.7 | 266.1 | 842.5 |
| 3 | 18,376.0 | 441.3 | 18,817.3 | 0.93% | 13,171.7 | 978.1 | 5.20% | 2,634.4 | 268.0 | 170.4 | 539.7 |
| 4 | 17,824.7 | 419.3 | 18,244.0 | -3.05% | 12,404.0 | 180.5 | 0.99% | 2,371.7 | 249.9 | 0.0 | -69.3 |
| 5 | 17,468.2 | 406.7 | 17,874.9 | -2.02% | 11,983.7 | -171.2 | -0.96% | 2,145.0 | 238.7 | 0.0 | -409.9 |
| 6 | 17,468.2 | 406.7 | 17,874.9 | 0.00% | 12,024.4 | 48.2 | 0.27% | 1,966.2 | 227.7 | 0.0 | -179.5 |
| 7 | 17,642.9 | 410.8 | 18,053.6 | 1.00% | 12,362.1 | 663.4 | 3.67% | 1,805.4 | 218.7 | 106.7 | 338.0 |
| 8 | 17,995.7 | 419.0 | 18,414.7 | 2.00% | 12,831.2 | 1,230.0 | 6.68% | 1,749.4 | 213.6 | 243.9 | 772.5 |
| 9 | 18,445.6 | 429.4 | 18,875.1 | 2.50% | 13,379.4 | 2,016.6 | 10.68% | 1,698.8 | 210.5 | 433.5 | 1,372.6 |
| 10 | 18,999.0 | 442.3 | 19,441.3 | 3.00% | 13,875.8 | 2,502.6 | 12.87% | 1,652.5 | 210.3 | 550.2 | 1,742.2 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner CF | Op. assets | Op. liabilities | Invested capital | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,511.1 | 622.2 | -424.1 | 88.9 | -1,224.1 | -793.3 | 1,313.2 | 23,022.2 | 12,569.0 | 10,453.2 | 6,730.7 | 3,722.5 | 0.0 |
| 2 | 1,584.8 | 652.6 | 30.1 | 93.2 | -808.8 | -524.2 | 1,127.1 | 22,433.6 | 12,800.4 | 9,633.2 | 6,206.4 | 3,426.8 | 0.0 |
| 3 | 1,505.4 | 621.0 | 235.0 | 0.0 | -649.4 | -420.9 | 768.2 | 21,482.1 | 12,534.4 | 8,947.7 | 5,785.6 | 3,162.1 | 0.0 |
| 4 | 1,368.3 | 547.3 | 421.6 | 0.0 | -399.4 | -258.9 | 71.2 | 20,269.7 | 11,779.5 | 8,490.2 | 5,526.7 | 2,963.5 | 0.0 |
| 5 | 1,251.2 | 500.5 | 357.8 | 0.0 | -392.9 | -254.7 | -271.6 | 19,222.9 | 11,175.8 | 8,047.1 | 5,272.0 | 2,775.1 | 0.0 |
| 6 | 1,072.5 | 482.6 | 268.1 | 0.0 | -321.7 | -208.5 | -66.2 | 18,712.2 | 10,810.3 | 7,901.8 | 5,063.5 | 2,838.3 | 0.0 |
| 7 | 902.7 | 487.4 | 232.7 | 0.0 | -182.5 | -118.3 | 402.2 | 18,503.6 | 10,549.3 | 7,954.3 | 4,945.2 | 3,009.1 | 0.0 |
| 8 | 828.7 | 515.6 | 204.7 | 0.0 | -108.3 | -70.2 | 810.6 | 18,403.9 | 10,383.8 | 8,020.0 | 4,875.0 | 3,145.0 | 0.0 |
| 9 | 755.0 | 547.4 | 198.9 | 0.0 | -8.7 | -5.7 | 1,375.7 | 18,386.8 | 10,257.6 | 8,129.3 | 4,869.4 | 3,259.9 | 0.0 |
| 10 | 738.8 | 583.2 | 196.5 | 0.0 | 41.0 | 26.5 | 1,727.8 | 18,452.4 | 10,167.8 | 8,284.5 | 4,895.9 | 3,388.6 | 0.0 |

P11 NOPAT is `$1,973.3 million`. With no surviving moat, `R = r = 9.32%`, requiring reinvestment of 40.24%. P11 owner cash flow is `$1,533.2 million` and terminal value `$27,526.6 million`. Explicit PV is `$4,508.0 million`, terminal PV `$11,291.6 million`, and equity value `$23,754.7 million`, or **$22.78 per share**.

## W4 — Public-trust break

This path models the separately caused federal and regulated-market shock specified by the weigh stage. Revenue contracts in P2 and operating losses persist through P3. It includes `[J]` nondeductible cash legal/remediation charges of `$1.0 billion` in P1 and `$0.5 billion` in P2 in addition to elevated G&A. Commercial customer captivity permits later recovery, but P10 revenue is roughly half W1’s and operating margin settles at 23.59%.

The legal event remains unestablished. ServiceNow disclosed DOJ, DoD Inspector General and Army Suspension and Debarment Office involvement but said it could not predict the outcome. The federal channel partner represented 12% of revenue and 20% of receivables. See the [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm), lines 471–473 and 1131–1137.

### Operating schedule

| P | Subscription | Services | Revenue | Growth | Gross profit | Operating income | Margin | SBC in expenses | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16,476.5 | 410.2 | 16,886.7 | 4.03% | 11,617.0 | -34.8 | -0.21% | 2,701.9 | 324.9 | 0.0 | -1,359.8 |
| 2 | 15,982.2 | 389.7 | 16,371.9 | -3.05% | 10,914.8 | -1,036.7 | -6.33% | 2,455.8 | 308.4 | 0.0 | -1,845.1 |
| 3 | 16,301.8 | 389.7 | 16,691.5 | 1.95% | 11,340.5 | -343.5 | -2.06% | 2,336.8 | 298.7 | 0.0 | -642.3 |
| 4 | 17,280.0 | 401.4 | 17,681.3 | 5.93% | 12,413.7 | 744.0 | 4.21% | 2,298.6 | 282.8 | 110.7 | 350.5 |
| 5 | 18,662.4 | 421.4 | 19,083.8 | 7.93% | 13,870.3 | 1,943.0 | 10.18% | 2,290.1 | 263.1 | 403.2 | 1,276.7 |
| 6 | 20,155.3 | 442.5 | 20,597.8 | 7.93% | 15,251.7 | 2,996.0 | 14.55% | 2,265.8 | 241.6 | 661.0 | 2,093.3 |
| 7 | 21,566.2 | 464.6 | 22,030.8 | 6.96% | 16,582.8 | 3,848.9 | 17.47% | 2,203.1 | 220.9 | 870.7 | 2,757.3 |
| 8 | 22,860.2 | 483.2 | 23,343.4 | 5.96% | 17,830.9 | 4,758.6 | 20.39% | 2,100.9 | 203.5 | 1,093.2 | 3,461.9 |
| 9 | 24,003.2 | 502.5 | 24,505.7 | 4.98% | 18,842.5 | 5,511.4 | 22.49% | 2,083.0 | 189.9 | 1,277.2 | 4,044.3 |
| 10 | 24,963.3 | 520.1 | 25,483.4 | 3.99% | 19,721.0 | 6,010.9 | 23.59% | 2,038.7 | 180.7 | 1,399.2 | 4,431.0 |

### Owner cash flow and operating balance sheet

| P | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner CF | Op. assets | Op. liabilities | Invested capital | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,435.4 | 675.5 | 1.5 | 168.9 | -589.5 | -382.1 | -1,152.3 | 22,826.5 | 11,770.0 | 11,056.5 | 7,141.9 | 3,914.6 | 0.0 |
| 2 | 1,391.6 | 654.9 | 226.8 | 163.7 | -346.2 | -224.4 | -1,723.3 | 21,907.0 | 11,251.1 | 10,655.9 | 6,917.5 | 3,738.4 | 0.0 |
| 3 | 1,335.3 | 634.3 | -1.9 | 133.5 | -569.4 | -369.1 | -441.9 | 21,367.4 | 11,307.6 | 10,059.8 | 6,548.5 | 3,511.4 | 0.0 |
| 4 | 1,308.4 | 654.2 | -174.7 | 123.8 | -705.1 | -457.0 | 598.6 | 21,150.9 | 11,805.2 | 9,345.7 | 6,091.5 | 3,254.2 | 0.0 |
| 5 | 1,297.7 | 687.0 | -270.8 | 114.5 | -767.0 | -497.1 | 1,546.6 | 21,131.0 | 12,555.0 | 8,576.0 | 5,594.4 | 2,981.6 | 0.0 |
| 6 | 1,277.1 | 720.9 | -284.7 | 103.0 | -737.8 | -478.2 | 2,353.0 | 21,181.6 | 13,349.7 | 7,831.9 | 5,116.2 | 2,715.8 | 0.0 |
| 7 | 1,255.8 | 771.1 | -249.2 | 110.2 | -623.7 | -404.2 | 2,976.7 | 21,505.7 | 14,063.0 | 7,442.7 | 4,711.9 | 2,730.7 | 0.0 |
| 8 | 1,213.9 | 817.0 | -205.3 | 116.7 | -485.4 | -314.6 | 3,632.7 | 21,880.7 | 14,672.6 | 7,208.1 | 4,397.3 | 2,810.8 | 0.0 |
| 9 | 1,151.8 | 857.7 | -156.3 | 122.5 | -327.8 | -212.5 | 4,159.7 | 22,211.7 | 15,163.6 | 7,048.1 | 4,184.8 | 2,863.3 | 0.0 |
| 10 | 1,121.3 | 891.9 | -101.6 | 127.4 | -203.5 | -131.9 | 4,502.6 | 22,516.6 | 15,519.4 | 6,997.2 | 4,052.9 | 2,944.3 | 0.0 |

P11 NOPAT is `$4,739.6 million`; commercial customer captivity supports `R = 14%`, requiring reinvestment of 26.79%. P11 owner cash flow is `$4,159.9 million` and terminal value `$74,683.4 million`. Explicit PV is `$7,042.5 million`, terminal PV `$30,635.7 million`, and equity value `$45,633.3 million`, or **$43.75 per share**.

## W5 — Financial restructuring

W5 is valued by recovery rather than a going-concern DCF. The haircuts are judgments, not present conditions.

| Recovery item | Filed amount | Recovery assumption | Recovery |
|---|---:|---:|---:|
| Cash and marketable securities | 6,961.0 | 100% | 6,961.0 |
| Strategic investments | 2,050.0 | 50% | 1,025.0 |
| Accounts receivable | 2,222.0 | 75% | 1,666.5 |
| Deferred commissions | 1,764.0 | 0% | 0.0 |
| Prepaids | 1,042.0 | 10% | 104.2 |
| PPE | 2,145.0 | 40% | 858.0 |
| Lease right-of-use assets | 779.0 | 0% | 0.0 |
| Acquired intangibles | 3,594.0 | 15% | 539.1 |
| Goodwill | 10,012.0 | 0% | 0.0 |
| Deferred tax assets | 804.0 | 0% | 0.0 |
| Other assets | 457.0 | 20% | 91.4 |
| **Gross recovery** |  |  | **11,245.2** |
| Debt and operating liabilities at face | 18,734.0 | 100% | **(18,734.0)** |
| Administration and wind-down costs |  | 5% of gross recovery | **(562.3)** |
| **Unfloored common recovery** |  |  | **(8,051.1)** |
| **Unfloored per share** |  |  | **$(7.72)** |
| **Floored per share** |  |  | **$0.00** |

The calculation does not add claims for off-balance-sheet cloud and equipment commitments, so it may overstate creditor recovery. That cannot change the zero common-equity result. Filed amounts come from the Q3 10-Q balance sheet, lines 143–184, and contractual commitments at lines 1095–1129.

## Material assumptions

| Assumption | Value | Outcomes | Evidence and treatment |
|---|---|---|---|
| FY2026 subscription anchor | `$15.786bn`; Q4 midpoint `$4.250bn` | W1–W4 | `[S/D]` Nine-month actual plus guidance midpoint. Company guidance is `$15.780–$15.790bn`. |
| P1 FY2027 subscription growth | W1 20%; W2 17%; W3 10%; W4 4% | Respective outcome | `[J]` Q3 subscription revenue grew 21%, cRPO 20.5% and RPO 22%, but acquired versus organic growth is undisclosed. [Q3 earnings exhibit](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000095/erq3fy262.htm), lines 98–130. |
| P10 total-revenue growth | W1 4.98%; W2 3.79%; W3 3.00%; W4 3.99% | Respective outcome | `[D/J]` Each finishes within 1.23 percentage points of `g`. |
| Subscription gross-margin path, P1/P5/P10 | W1 76.5%/81.5%/83.5%; W2 76.0%/79.8%/81.5%; W3 74.0%/70.0%/73.5%; W4 72.0%/75.0%/79.0% | Respective outcome | `[J]` Latest subscription margin was 74% in Q3 and 75% for nine months. ServiceNow attributed compression to cloud use, infrastructure, regulated-market support and acquisition amortization. [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm), lines 1366–1400. |
| Services gross margin, P1/P5/P10 | W1 -30%/3%/10%; W2 -35%/0%/5%; W3 -50%/-60%/-20%; W4 -60%/-30%/0% | Respective outcome | `[J]` Latest reported margin was -33%. Services are treated as an adoption tool, not an independent profit pool. |
| S&M + R&D + G&A, P1/P5/P10 | W1 56.8%/51.2%/47.5%; W2 58.5%/55.2%/52.0%; W3 62.5%/68.0%/58.5%; W4 69.0%/62.5%/53.8% | Respective outcome | `[J]` Built from the filed functional cost base; W1/W2 gain leverage, W3 must resize after displacement, and W4 bears compliance/channel costs. |
| SBC, P1/P5/P10 | W1 14.5%/10.5%/7.0%; W2 15%/11%/8%; W3 15.5%/12%/8.5%; W4 16%/12%/8% | Respective outcome | `[J]` Latest SBC was 15% of Q3 revenue and 16% of nine-month revenue. The company expects the ratio to decline over time, but absolute expense to rise. [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm), lines 1458–1476. |
| D&A, P1/P5/P10 | W1 8.5%/6.5%/4.2%; W2 8.5%/6.2%/4.2%; W3 8.5%/7.0%/3.8%; W4 8.5%/6.8%/4.4% | Respective outcome | `[J]` Acquired amortization is scheduled at `$783m` in 2027, `$730m` in 2028, `$702m` in 2029 and `$649m` in 2030, before depreciation. [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm), lines 731–769. |
| Capex, P1/P5/P10 | W1 4.5%/3.9%/3.5%; W2 4.0%/3.7%/3.5%; W3 3.5%/2.8%/3.0%; W4 4.0%/3.6%/3.5% | Respective outcome | `[J]` Nine-month capex was `$346m`; the filing identifies data-center expansion as a principal capital requirement and discloses `$1.6bn` of equipment-provider commitments through 2030. |
| Other reinvestment, P1/P5/P10 | W1 3.0%/1.8%/1.0%; W2 1.5%/1.2%/1.0%; W3 0.5%/0%/0%; W4 1.0%/0.6%/0.5% | Respective outcome | `[J]` Represents future acquisitions and bought intangibles, not R&D expense. It is well below the exceptional `$9.167bn` nine-month acquisition spending. Twenty-five percent is assigned to finite intangibles and 75% to goodwill. Recent Armis and Veza allocations support the mechanism but not the exact forecast ratio. [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm), lines 598–626 and 338–373. |
| Operating NWC ratio, P1 to P10 | W1 -30.45% to -28.90%; W2 -30.45% to -26.40%; W3 -29.50% to -15.30%; W4 -27.50% to -23.20% | Respective outcome | `[J/D]` Built separately from AR, commissions, prepaids, AP, accrued expenses and deferred revenue. Advance billing supports W1/W2; weaker pricing and contracting reduce that funding in W3. The company says subscriptions are generally paid in advance. [Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm), lines 1543–1560. |
| Normalized tax rate | 24% | W1–W4 | `[J]` Q3 effective tax rate was 25%; nine-month rate was 30% because of jurisdiction mix, SBC shortfalls and a California DTA item. No usable loss carryforward was assumed. Taxes are zero in forecast loss periods. |
| W4 special charges | `$1.0bn` P1 and `$0.5bn` P2, nondeductible | W4 | `[J]` No settlement amount is known. This explicitly prices a material break rather than treating the present investigation as proof of one. |
| Debt interest rate | 4.3186184211% | W1–W4 | `[D]` Principal-weighted effective rates on the six note tranches plus 4.05% commercial paper. Debt amounts, rates and maturities are at lines 830–877 of the Q3 10-Q. |
| Debt share `L` | `7,524 / 11,609 = 64.8117839607%` | W1–W4 | `[D]` Invested capital equals debt `$7,524m` plus equity `$13,096m` less cash, marketable securities and strategic investments `$9,011m`. The high ratio reflects acquisition goodwill in operating capital. |
| Financing classifications | Notes and CP financing; leases, deferred revenue, SCF/AP, deferred taxes and other operating liabilities operating | W1–W4 | `[J]` Lease assets and liabilities are rolled within the operating balance sheet. The `$18m` supply-chain-finance obligation is in AP and reported in operating cash flow. No material pension liability was disclosed. |
| Borrowing | `L × net investment`, limited so debt cannot fall below zero | Base W1–W4 | Required formula. Negative net investment repays debt. Existing maturities are refinanced; interest is charged on opening debt. |
| Excess assets | `$9,011m – $1,055.917m = $7,955.083m` | All | `[D/J]` `$9,011m` is cash, marketable securities and strategic investments. Minimum cash is one month of TTM cash operating cost: `(15,431 – 1,493 – 1,267)/12`. No trapped cash was identified; strategic investments are included at carrying value, creating market-value risk. |
| Investment income | Zero in forecast income | W1–W4 | Investment income and strategic gains are excluded because the related assets are added separately. Q3 interest income was `$69m`; nine-month other income included strategic-investment gains. |
| Shares | `1,043.011m`, constant | All | Required treatment. It is Q3 diluted weighted-average shares and is retroactively adjusted for the December 2025 five-for-one split. SBC remains an expense despite the fixed denominator. |
| Terminal growth `g` | 3.75% | W1–W4 | `[J]` Approximately the sum of CBO’s 1.8% long-term real-potential growth and 2.0% stable PCE inflation, slightly reduced from 3.8%. [CBO 2026–2036 Outlook](https://www.cbo.gov/publication/62105), lines 222–246 and 275–277. |
| Terminal `R` | W1 18%; W2 14%; W3 9.32%; W4 14% | Respective outcome | `[J]` W1 receives the highest return for captivity plus successful strategic orchestration. W2/W4 retain commercial captivity. All are below the 22.95% 10-year normalized system/application-software ROIC benchmark. W3 has no moat and therefore uses `r`. [Damodaran Return on Capital by Sector](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html), header lines 0–13 and software row 97. |
| Past ServiceNow ROIC | 9.77% on ending capital; 15.69% on average capital | Benchmark | `[D]` TTM NOPAT is `1,493 × (1–24%) = $1,134.68m`; ending invested capital is `$11,609m`. Average capital is `($2,858m + $11,609m)/2`. The average measure is distorted upward because the 2026 acquisitions entered the denominator during the year. |
| Pre-fade sensitivity | Hold P5 margin, capex, D&A and working-capital ratios for P6–P10 | W1–W4 | `[J]` P5 is the last year before terminal convergence; for W3 it is the competitive trough. Revenue paths and other reinvestment remain unchanged. |
| No-borrowing sensitivity | Net borrowing zero; existing debt refinanced and held | W1–W4 | Required sensitivity. It removes both forecast and terminal incremental borrowing. |
| Discount timing | Annual, period-end | W1–W4 | Required treatment; factors are built by repeated decimal multiplication. |

## Limitations and evidence disagreements

- ServiceNow does not disclose product revenue, acquired revenue, organic growth, product gross margins or cohort spending retention. The outcome-specific segment growth is therefore judgment, not sourced forecast.
- The reported 98% renewal rate excludes most downsells. It supports persistence but not the W1 expansion rate. The definition is at lines 1275–1284 of the Q3 10-Q.
- P1 W1/W2 GAAP margins exceed Q3’s 9.5% GAAP margin because they assume early leverage and fading acquisition costs. They remain well below management’s 32% Q4 non-GAAP guidance because this model expenses SBC and acquisition amortization.
- Negative working capital is a material source of W1/W2 value. Shorter contracts, weaker advance billing or slower collections would reduce owner cash flow.
- Terminal value represents 63% of W1 equity value, 59% of W2, 48% of W3 and 67% of W4. The persistence and terminal-return judgments therefore remain material.
- No impairment charge is deducted in W3. Existing acquisition cash is pre-valuation, and the economic failure is already expressed through lower growth and margins. Deducting a noncash goodwill impairment from owner cash flow would count the loss twice.
- Excess assets include strategic investments at carrying value. Their market value is volatile, and no post-September balance sheet was available.
- W4’s legal charges and revenue disruption are deliberately hypothetical middle-case assumptions for the fixed outcome; no regulator has established that those consequences will occur.
- W5 recovery ignores additional claims from cloud, equipment and restructuring commitments. Common equity is already zero, so recognizing them would not change per-share recovery.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| W1 | 34.79% | 83.5% subscription gross margin; services at 10%; S&M/R&D/G&A 47.5%; SBC still 7% | Structural customer captivity plus successful strategic orchestration | 18.00% | ServiceNow acquisition-timing-adjusted historical range and 22.95% normalized system/application-software benchmark |
| W2 | 28.03% | 81.5% subscription gross margin; services at 5%; S&M/R&D/G&A 52%; SBC 8% | Structural embedded-workflow customer captivity; no universal orchestration moat | 14.00% | Below ServiceNow’s 15.69% average-capital TTM ROIC and below the 22.95% sector benchmark |
| W3 | 12.87% | Lower pricing and utilization; 73.5% subscription gross margin; S&M/R&D/G&A 58.5% | None | 9.32% | None; required to equal `r` |
| W4 | 23.59% | Commercial recovery after public-sector loss; 79% subscription gross margin; S&M/R&D/G&A 53.8% | Commercial customer captivity only; public qualification barrier is gone | 14.00% | Same conservative captivity return as W2; below sector benchmark |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| W1 | $182.16 | $124.88 | $137.10 | $130.82 |
| W2 | $111.77 | $78.90 | $83.90 | $81.46 |
| W3 | $26.29 | $20.30 | $20.13 | $7.98 |
| W4 | $53.95 | $36.68 | $39.01 | $23.71 |
| W5 | $0.00 | $0.00 | $0.00 | N/A |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Control-layer winner | 0.30 | $148.38 |
| W2 | Embedded incumbent | 0.45 | $92.43 |
| W3 | Bundled bypass | 0.15 | $22.78 |
| W4 | Public-trust break | 0.07 | $43.75 |
| W5 | Financial restructuring | 0.03 | $0.00 |
| **Finding** | **Probability-weighted fair value** | **1.00** | **$92.59** |