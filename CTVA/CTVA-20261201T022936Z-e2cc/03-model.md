**Constants | Corteva, Inc. (NYSE: CTVA) | November 30, 2026 | \(r=0.0493+0.0441=0.0934\) | Treasury nominal 10-year par yield, November 30, 2026 | Damodaran U.S. implied ERP, November 1, 2026, trailing 12 months with adjusted payout | 668.523 million diluted shares | $122.577 million excess assets in A–C | \(L=1{,}004/12{,}825=7.828460\%\) | USD millions except percentages and USD per share.** [U.S. Treasury, November daily par curve, November 30 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, previous-month adjusted-payout series](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Corteva, September 2026 Form 10-Q, cover and Note 8](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000035/ctva-20260930.htm), [Corteva, November 12 Form 8-K, Ex. 99.3, p. 3](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000031/newcorteva-q32026proformaf.htm)

## Outcome schedules

The schedules cover the stand-alone Crop Protection business. Years end November 30, beginning in 2027. Forecast figures are derived from the judgments documented below. Source retrieval was November 30, 2026, Central time. The December 1 ERP observation is dated after the valuation cutoff. The [PowerShell model](/C:/Users/Dylan/projects/company-reports/CTVA/CTVA-20261201T022936Z-e2cc/workings/03-model-dcf.ps1) calculates with decimals, reproduces the known check of 121 discounted twice at 10% equaling 100, and checks the balance sheet for every forecast year and sensitivity.

In the income schedules, **GP** is gross profit after production depreciation, **Amort.** is separately stated intangible amortization, and **Other** is the recurring after-tax benefit and legacy cash cost. Net income to common includes the $10 million annual EIDP preferred distribution and SBC within operating expenses. Tax is the normalized provision. Cash tax equals the provision less the explicitly modeled credit use. In the cash schedules, positive working-capital changes are investments and negative borrowing is repayment.

### A | Portfolio Renewal | $12.28 per share

Net contribution from successive products supports a margin recovery as the weak Brazil comparison clears. The recovery reaches its high point in 2032. Mature-product attrition and competition then absorb part of the productivity and mix gains. The unfloored common-equity value is **$8,208.25 million**, or **$12.2782 per share**.

| Year | Sales | GP / R&D / SG&A / Amort. | EBIT | Margin | Interest / Tax / Other | Net income to common |
|---|---:|---:|---:|---:|---:|---:|
| 2027 | 7,524.3 | 2,935.3 / 493.7 / 1,475.4 / 149.4 | 816.7 | 10.85% | 55.4 / 213.2 / 66.0 | 472.1 |
| 2028 | 7,825.2 | 3,145.7 / 516.5 / 1,518.1 / 138.0 | 973.2 | 12.44% | 56.1 / 256.8 / 69.1 | 581.1 |
| 2029 | 8,177.4 | 3,336.4 / 543.8 / 1,566.0 / 124.0 | 1,102.6 | 13.48% | 56.7 / 292.9 / 72.2 | 670.8 |
| 2030 | 8,524.9 | 3,503.7 / 566.9 / 1,615.5 / 108.0 | 1,213.4 | 14.23% | 57.3 / 323.7 / 75.3 | 747.1 |
| 2031 | 8,865.9 | 3,661.6 / 589.6 / 1,666.8 / 90.0 | 1,315.2 | 14.83% | 60.4 / 351.4 / 78.3 | 815.2 |
| 2032 | 9,176.2 | 3,789.8 / 610.2 / 1,711.4 / 73.0 | 1,395.2 | 15.20% | 61.0 / 373.6 / 81.1 | 869.5 |
| 2033 | 9,451.5 | 3,875.1 / 623.8 / 1,762.7 / 60.0 | 1,428.6 | 15.12% | 62.1 / 382.6 / 83.5 | 890.4 |
| 2034 | 9,706.7 | 3,960.3 / 635.8 / 1,810.3 / 50.0 | 1,464.2 | 15.08% | 63.8 / 392.1 / 85.8 | 912.6 |
| 2035 | 9,949.3 | 4,039.4 / 646.7 / 1,860.5 / 45.0 | 1,487.2 | 14.95% | 64.7 / 398.3 / 87.9 | 926.3 |
| 2036 | 10,178.2 | 4,122.2 / 661.6 / 1,903.3 / 40.0 | 1,517.3 | 14.91% | 65.7 / 406.4 / 89.9 | 945.2 |

| Year | D&A | Capex | Working-capital investment | Other reinvestment | Net borrowing | Owner cash flow | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027 | 422.7 | 249.4 | 2.4 | 325.0 | 12.1 | 330.1 | 301.9 |
| 2028 | 419.7 | 258.2 | 91.8 | 190.0 | 9.4 | 470.2 | 393.3 |
| 2029 | 410.2 | 278.0 | 113.7 | 135.0 | 9.1 | 563.4 | 431.0 |
| 2030 | 397.8 | 298.4 | 146.8 | 122.0 | 13.3 | 591.0 | 413.5 |
| 2031 | 382.6 | 310.3 | 95.5 | 113.0 | 10.7 | 689.6 | 441.3 |
| 2032 | 366.6 | 321.2 | 118.6 | 102.0 | 13.7 | 708.1 | 414.4 |
| 2033 | 353.0 | 326.1 | 120.9 | 95.0 | 14.8 | 716.2 | 383.4 |
| 2034 | 341.2 | 330.0 | 109.1 | 99.0 | 15.4 | 731.1 | 357.9 |
| 2035 | 333.5 | 333.3 | 126.2 | 101.0 | 17.8 | 717.1 | 321.1 |
| 2036 | 325.0 | 335.9 | 119.0 | 100.0 | 18.0 | 733.3 | 300.2 |

**Operating balance sheet.** Net operating assets include $1,500 million of operating cash in each year. Financing consists of financial debt, $239 million of EIDP preferred and modeled common book equity. DTA is the net deferred tax asset.

| Year | Net working capital | Net PP&E / Intangibles | Net DTA | Other operating assets, net of liabilities | Net operating assets | Debt | Common book equity |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027 | 4,251.2 | 1,719.1 / 827.6 | 622.0 | 4,246.0 | 13,165.9 | 1,016.1 | 11,910.9 |
| 2028 | 4,343.0 | 1,695.7 / 719.6 | 612.0 | 4,416.0 | 13,286.3 | 1,025.5 | 12,021.8 |
| 2029 | 4,456.7 | 1,687.5 / 635.6 | 607.0 | 4,516.0 | 13,402.7 | 1,034.6 | 12,129.1 |
| 2030 | 4,603.4 | 1,696.0 / 577.6 | 607.0 | 4,588.0 | 13,572.1 | 1,047.9 | 12,285.2 |
| 2031 | 4,698.9 | 1,713.7 / 537.6 | 607.0 | 4,651.0 | 13,708.3 | 1,058.5 | 12,410.7 |
| 2032 | 4,817.5 | 1,741.3 / 514.6 | 607.0 | 4,703.0 | 13,883.4 | 1,072.2 | 12,572.1 |
| 2033 | 4,938.4 | 1,774.4 / 499.6 | 607.0 | 4,753.0 | 14,072.3 | 1,087.0 | 12,746.3 |
| 2034 | 5,047.5 | 1,813.2 / 494.6 | 607.0 | 4,807.0 | 14,269.2 | 1,102.4 | 12,927.8 |
| 2035 | 5,173.7 | 1,858.0 / 491.6 | 607.0 | 4,866.0 | 14,496.2 | 1,120.2 | 13,137.0 |
| 2036 | 5,292.7 | 1,908.8 / 493.6 | 607.0 | 4,924.0 | 14,726.1 | 1,138.2 | 13,348.9 |

### B | Generic Erosion | $7.04 per share

Inventory and order volumes stabilize, but realized prices and gross margins stay under pressure. Portfolio exits, smaller overhead and declining amortization improve operating margin from its early trough. The unfloored common-equity value is **$4,709.26 million**, or **$7.0443 per share**.

| Year | Sales | GP / R&D / SG&A / Amort. | EBIT | Margin | Interest / Tax / Other | Net income to common |
|---|---:|---:|---:|---:|---:|---:|
| 2027 | 7,290.1 | 2,716.5 / 471.9 / 1,456.0 / 149.4 | 639.2 | 8.77% | 55.4 / 163.4 / 63.9 | 346.4 |
| 2028 | 7,217.2 | 2,684.8 / 461.9 / 1,443.4 / 138.0 | 641.5 | 8.89% | 57.3 / 163.6 / 63.8 | 346.8 |
| 2029 | 7,217.2 | 2,655.9 / 454.7 / 1,429.0 / 124.0 | 648.2 | 8.98% | 57.2 / 165.5 / 63.8 | 351.8 |
| 2030 | 7,235.2 | 2,640.9 / 448.6 / 1,407.3 / 108.0 | 677.0 | 9.36% | 56.8 / 173.7 / 63.9 | 372.6 |
| 2031 | 7,271.4 | 2,639.5 / 443.6 / 1,392.5 / 90.0 | 713.5 | 9.81% | 59.0 / 183.3 / 64.2 | 397.0 |
| 2032 | 7,326.0 | 2,644.7 / 439.6 / 1,388.3 / 73.0 | 743.8 | 10.15% | 58.5 / 191.9 / 64.7 | 418.7 |
| 2033 | 7,399.2 | 2,663.7 / 436.6 / 1,391.1 / 60.0 | 776.1 | 10.49% | 58.5 / 200.9 / 65.4 | 441.3 |
| 2034 | 7,491.7 | 2,697.0 / 442.0 / 1,397.2 / 50.0 | 807.8 | 10.78% | 59.8 / 209.4 / 66.2 | 462.4 |
| 2035 | 7,596.6 | 2,734.8 / 444.4 / 1,413.0 / 45.0 | 832.4 | 10.96% | 59.9 / 216.3 / 67.1 | 479.1 |
| 2036 | 7,695.3 | 2,770.3 / 446.3 / 1,431.3 / 40.0 | 852.7 | 11.08% | 60.2 / 221.9 / 68.0 | 492.6 |

| Year | D&A | Capex | Working-capital investment | Other reinvestment | Net borrowing | Owner cash flow | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027 | 417.5 | 235.3 | 125.3 | 325.0 | 21.0 | 99.2 | 90.8 |
| 2028 | 401.4 | 216.5 | −7.7 | 185.0 | −0.6 | 353.8 | 295.9 |
| 2029 | 380.2 | 209.3 | −36.1 | 123.0 | −6.6 | 429.2 | 328.3 |
| 2030 | 357.6 | 202.6 | −61.5 | 99.0 | −9.2 | 481.0 | 336.5 |
| 2031 | 333.6 | 200.0 | −51.4 | 93.0 | −7.2 | 481.8 | 308.3 |
| 2032 | 311.1 | 197.8 | −41.6 | 82.0 | −5.7 | 485.9 | 284.4 |
| 2033 | 293.1 | 199.8 | 4.8 | 78.0 | −0.8 | 451.0 | 241.4 |
| 2034 | 274.8 | 202.3 | 14.8 | 78.0 | 1.6 | 443.6 | 217.2 |
| 2035 | 261.5 | 205.1 | 20.8 | 86.0 | 3.9 | 432.7 | 193.7 |
| 2036 | 247.8 | 207.8 | 16.3 | 85.0 | 4.8 | 436.1 | 178.6 |

| Year | Net working capital | Net PP&E / Intangibles | Net DTA | Other operating assets, net of liabilities | Net operating assets | Debt | Common book equity |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027 | 4,374.1 | 1,710.3 / 820.6 | 629.0 | 4,246.0 | 13,279.9 | 1,025.0 | 12,015.9 |
| 2028 | 4,366.4 | 1,663.3 / 702.6 | 624.0 | 4,416.0 | 13,272.3 | 1,024.4 | 12,008.9 |
| 2029 | 4,330.3 | 1,616.4 / 603.6 | 622.0 | 4,516.0 | 13,188.3 | 1,017.8 | 11,931.5 |
| 2030 | 4,268.8 | 1,569.4 / 522.6 | 622.0 | 4,588.0 | 13,070.8 | 1,008.6 | 11,823.2 |
| 2031 | 4,217.4 | 1,525.8 / 462.6 | 622.0 | 4,651.0 | 12,978.8 | 1,001.4 | 11,738.4 |
| 2032 | 4,175.8 | 1,485.5 / 419.6 | 622.0 | 4,703.0 | 12,905.9 | 995.7 | 11,671.2 |
| 2033 | 4,180.6 | 1,452.2 / 389.6 | 622.0 | 4,751.0 | 12,895.3 | 994.9 | 11,661.5 |
| 2034 | 4,195.4 | 1,429.7 / 369.6 | 622.0 | 4,799.0 | 12,915.7 | 996.5 | 11,680.2 |
| 2035 | 4,216.1 | 1,418.3 / 356.6 | 622.0 | 4,853.0 | 12,966.0 | 1,000.4 | 11,726.6 |
| 2036 | 4,232.4 | 1,418.3 / 348.6 | 622.0 | 4,906.0 | 13,027.3 | 1,005.2 | 11,783.1 |

### C | Claims Constrain Capital | $9.46 per share

Corteva retains profitable products and a narrower renewal program. Staged legacy payments absorb cash and refinancing is more expensive. C values above B because its stronger operating economics persist after the modeled extraordinary payments run off. The unfloored common-equity value is **$6,321.58 million**, or **$9.4560 per share**.

| Year | Sales | GP / R&D / SG&A / Amort. | EBIT | Margin | Interest / Tax / Other | Net income to common |
|---|---:|---:|---:|---:|---:|---:|
| 2027 | 7,457.4 | 2,868.0 / 486.0 / 1,472.5 / 149.4 | 760.1 | 10.19% | 55.4 / 197.3 / 65.4 | 432.0 |
| 2028 | 7,636.3 | 3,024.0 / 488.7 / 1,496.7 / 138.0 | 900.5 | 11.79% | 57.4 / 236.1 / 67.5 | 529.6 |
| 2029 | 7,880.7 | 3,152.3 / 504.4 / 1,528.9 / 124.0 | 995.1 | 12.63% | 59.0 / 262.1 / 69.6 | 594.3 |
| 2030 | 8,125.0 | 3,274.4 / 515.9 / 1,560.0 / 108.0 | 1,090.4 | 13.42% | 60.7 / 288.3 / 71.8 | 659.6 |
| 2031 | 8,352.5 | 3,374.4 / 530.4 / 1,587.0 / 90.0 | 1,167.1 | 13.97% | 65.4 / 308.5 / 73.8 | 709.4 |
| 2032 | 8,578.0 | 3,456.9 / 540.4 / 1,621.2 / 73.0 | 1,222.3 | 14.25% | 66.9 / 323.5 / 75.8 | 746.1 |
| 2033 | 8,783.9 | 3,522.3 / 549.0 / 1,660.2 / 60.0 | 1,253.2 | 14.27% | 69.0 / 331.6 / 77.6 | 765.0 |
| 2034 | 8,985.9 | 3,585.4 / 561.6 / 1,698.3 / 50.0 | 1,275.4 | 14.19% | 72.2 / 336.9 / 79.4 | 776.9 |
| 2035 | 9,174.6 | 3,651.5 / 573.4 / 1,734.0 / 45.0 | 1,299.1 | 14.16% | 73.6 / 343.1 / 81.1 | 791.3 |
| 2036 | 9,358.1 | 3,715.2 / 584.9 / 1,768.7 / 40.0 | 1,321.6 | 14.12% | 74.9 / 349.1 / 82.7 | 805.0 |

| Year | D&A | Capex | Working-capital investment | Other reinvestment | Net borrowing | Owner cash flow | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027 | 423.7 | 240.5 | 76.5 | 320.0 | 16.7 | 235.3 | 215.2 |
| 2028 | 416.7 | 229.1 | 142.0 | 332.0 | 22.4 | 265.7 | 222.2 |
| 2029 | 403.8 | 236.4 | 103.5 | 371.0 | 24.0 | 311.2 | 238.1 |
| 2030 | 388.3 | 243.7 | 60.4 | 352.0 | 21.0 | 412.7 | 288.7 |
| 2031 | 369.8 | 258.9 | 46.1 | 322.0 | 20.1 | 472.2 | 302.2 |
| 2032 | 351.8 | 265.9 | 83.4 | 287.0 | 22.3 | 483.8 | 283.2 |
| 2033 | 336.7 | 272.3 | 70.3 | 262.0 | 21.0 | 518.0 | 277.3 |
| 2034 | 324.1 | 278.6 | 66.2 | 218.0 | 18.7 | 556.9 | 272.6 |
| 2035 | 315.7 | 284.4 | 57.0 | 203.0 | 17.9 | 580.5 | 259.9 |
| 2036 | 311.4 | 290.1 | 99.1 | 176.0 | 19.9 | 571.0 | 233.8 |

| Year | Net working capital | Net PP&E / Intangibles | Net DTA | Other operating assets, net of liabilities | Net operating assets | Debt | Common book equity |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027 | 4,325.3 | 1,709.3 / 822.6 | 622.0 | 2,696.0 | 11,675.1 | 1,020.7 | 10,415.4 |
| 2028 | 4,467.3 | 1,659.6 / 706.6 | 612.0 | 3,016.0 | 11,961.5 | 1,043.1 | 10,679.3 |
| 2029 | 4,570.8 | 1,616.3 / 608.6 | 607.0 | 3,366.0 | 12,268.7 | 1,067.2 | 10,962.5 |
| 2030 | 4,631.2 | 1,579.7 / 530.6 | 607.0 | 3,688.0 | 12,536.6 | 1,088.1 | 11,209.4 |
| 2031 | 4,677.4 | 1,558.8 / 474.6 | 607.0 | 3,976.0 | 12,793.8 | 1,108.3 | 11,446.5 |
| 2032 | 4,760.8 | 1,546.0 / 436.6 | 607.0 | 4,228.0 | 13,078.4 | 1,130.6 | 11,708.8 |
| 2033 | 4,831.1 | 1,541.6 / 411.6 | 607.0 | 4,455.0 | 13,346.3 | 1,151.5 | 11,955.8 |
| 2034 | 4,897.3 | 1,546.1 / 396.6 | 607.0 | 4,638.0 | 13,585.0 | 1,170.2 | 12,175.8 |
| 2035 | 4,954.3 | 1,559.8 / 387.6 | 607.0 | 4,805.0 | 13,813.7 | 1,188.1 | 12,386.6 |
| 2036 | 5,053.4 | 1,578.5 / 383.6 | 607.0 | 4,945.0 | 14,067.5 | 1,208.0 | 12,620.5 |

### D | Financial Restructuring | $0.00 per share

The middle case is a sale or recapitalization of the operating business at the end of period 4. At $7,000 million of stabilized sales, a 7% operating margin and 28% tax, operating earnings after tax are $352.80 million. With flat sales and maintenance reinvestment equal to D&A, capitalization at 9.34% gives operating proceeds of **$3,777.30 million**. Adding $300 million of available cash and deducting $4,781 million of higher-ranking claims gives an unfloored shortfall of **$703.70 million at recovery**, or **−$492.35 million present value and −$0.7365 per share**. Limited liability floors common recovery at zero.

| Recovery waterfall | Operating business sale | Asset liquidation check |
|---|---:|---:|
| Operating business proceeds | 3,777.30 | — |
| Trade receivables at 70% | Included in operating proceeds | 2,808.40 |
| Inventory at 55% | Included in operating proceeds | 1,463.55 |
| PP&E at 50% | Included in operating proceeds | 864.50 |
| Intangibles at 25% | Included in operating proceeds | 244.50 |
| Available cash | 300.00 | 300.00 |
| Total proceeds | 4,077.30 | 5,680.95 |
| Debt / process costs / legacy claims / pension / preferred | 1,600 / 200 / 1,750 / 805 / 239 | 1,600 / 200 / 1,750 / 805 / 239 |
| Tax-sharing and other claims ahead of common | 187 | 3,901 |
| Total ahead of common | 4,781.00 | 8,495.00 |
| Residual before floor, at recovery | −703.70 | −2,814.05 |
| Common recovery after floor | **0.00** | **0.00** |

The recovery timing, operating proceeds, claim amounts and asset marks are judgments. The liquidation check uses the latest book assets as reference values, omits recoveries from goodwill, tax assets and restricted funds, and includes trade liabilities because the assets are collected separately. The operating sale incorporates trade working capital in the operating proceeds. Chemtura’s reorganization provides a precedent for valuing the operating business and then applying claim priorities, with its own plan and recoveries specific to that case. [Corteva, November 12 Form 8-K, Ex. 99.3, p. 3 and Note 2](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000031/newcorteva-q32026proformaf.htm), [Chemtura, Joint Chapter 11 Plan, Arts. II–III](https://www.sec.gov/Archives/edgar/data/1091862/000119312510199559/dex21.htm)

### Terminal cash flow and present value

Period 11 uses period-10 operating margin and the stated perpetual growth rate. NOPAT is core EBIT after normalized tax. The required net investment is \((g/R)\times\text{NOPAT}\). The model grows period-10 capex and D&A with sales, holds the working-capital ratio, and allocates the remaining required investment to product access and other operating capital. Period-11 interest is charged on period-10 ending debt. The terminal multiple applies to owner cash flow after reinvestment and borrowing.

| Measure | A | B | C |
|---|---:|---:|---:|
| Perpetual growth \(g\) | 2.00% | 1.25% | 1.75% |
| Discount rate \(r\) | 9.34% | 9.34% | 9.34% |
| FY2025 historical book operating return | 6.96% | 6.96% | 6.96% |
| Return on new capital \(R\) | 10.95% | 9.34% | 10.95% |
| Period-11 NOPAT reinvested | 18.2648% | 13.3833% | 15.9817% |
| Period-11 sales | 10,381.75 | 7,791.53 | 9,521.88 |
| Period-11 EBIT | 1,547.61 | 863.32 | 1,344.73 |
| Period-11 NOPAT | 1,114.28 | 621.59 | 968.21 |
| Period-11 interest | 68.29 | 67.85 | 87.58 |
| Period-11 net income to common | 963.38 | 493.90 | 811.02 |
| Period-11 net investment | 203.52 | 83.19 | 154.74 |
| Of which, other ongoing investment | 86.56 | 70.78 | 87.96 |
| Period-11 net borrowing | 15.93 | 6.51 | 12.11 |
| Period-11 owner cash flow | 775.79 | 417.22 | 668.40 |
| Terminal value at period 10 | 10,569.41 | 5,157.22 | 8,806.34 |
| PV of periods 1–10 | 3,757.94 | 2,475.01 | 2,593.18 |
| PV of terminal value | 4,327.73 | 2,111.67 | 3,605.83 |
| Excess assets | 122.58 | 122.58 | 122.58 |
| Equity value before floor | **8,208.25** | **4,709.26** | **6,321.58** |

## Material assumptions and evidence

**1. Period 1 and cutoff cash, A–C.** The September pro forma is the opening source because it incorporates the Vylor distribution, note settlement, cash transfers and debt repayments. Q4 sales of $2,000 million follow the CFO’s November commentary. Q4 adjusted EBITDA is the $1,112.50 million midpoint of FY2026 guidance less $943 million reported through September, or $169.50 million. Modeled Q4 D&A is $108 million, giving $61.50 million of normalized EBIT. Q4 expense inputs are $144 million of R&D, $394 million of SG&A and $39 million of intangible amortization. These imply Q4 gross profit of $638.50 million. The $90 million Q4 capex judgment reflects year-end timing relative to historical spending. One-third of Q4 represents December, contributing $666.67 million of sales to each case. January through November 2027 contributes $6,857.59 million in A, $6,623.43 million in B and $6,790.69 million in C, using the implied December share of FY2026 sales to seasonally strip December 2027 from the relevant FY2027 forecast. The Q4 guidance implies a lower earnings run rate than Q3. A and C then recover through mix and normal order timing, while B retains more of the Q4 pressure. Monthly actuals and detailed monthly seasonality were unavailable. [Corteva, November 12 Form 8-K, Ex. 99.1, FY2026 outlook](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/a3q_2026xearningsxnewsxr.htm), [Corteva, November 12 earnings call, pp. 15 and 17–18](https://investors.corteva.com/static-files/bcc3844c-597f-40a0-836f-b915a3b1dbd3), [Corteva, October 1 Form 8-K, Ex. 99.4, FY2025 statement](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000028/newcorteva-proformafinanci.htm)

The modeled October–November cash use is $176.423 million, two-thirds of the net movement from $1,798 million to management’s approximately $1,500 million year-end gross cash expectation after backing out the $33.366 million December common dividend. This gives November gross cash of $1,621.577 million. The judgment uses $1,500 million as the operating cash floor given seasonality and the company’s stated liquidity objective. The remaining cash and $1 million of marketable securities yield the excess assets above. The $417 million of restricted equivalents remain in operating net assets. The October–November roll infers a $156.792 million core working-capital use after $42 million of modeled runoff payments and the operating stub. This is a cash-bridge estimate, and the actual November balances and credit-line usage remain unverified. The December distribution is part of the cash available to owners inside the valuation period, with the model crediting operating owner cash once. [Corteva, November 12 Form 8-K, Ex. 99.3, p. 3 and Note 2](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000031/newcorteva-q32026proformaf.htm), [Corteva, interim carve-out, Ex. 99.1, Note 6](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm), [Corteva, November 12 earnings call, pp. 15 and 18](https://investors.corteva.com/static-files/bcc3844c-597f-40a0-836f-b915a3b1dbd3), [Corteva, October 23 dividend release](https://www.prnewswire.com/news-releases/corteva-declares-quarterly-dividend-302917451.html)

**2. Revenue, A–C.** The one operating segment starts from $7,357 million of estimated FY2026 sales, consisting of filed nine-month pro forma sales and the Q4 estimate. The inputs below are additive percentage changes. Slot 1 applies to FY2027 before the December bridge. Subsequent slots apply to the November-ending years. Mix includes incremental contribution to sales from newer products after substitution within Corteva’s portfolio. A ramps through registrations, formulation launches and measured channel normalization. B's volume improves before net price, and the price drag diminishes as mature products become a smaller part of sales. C retains part of A’s renewal with a slower pace of commercialization. Vylor’s initial purchasing protections end in March 2031 for existing products, so the model tapers mix rather than assuming perpetual exclusive orders. The contracted FMC input and proposed Globachem route support potential commercialization. Approvals, launch timing and gross-to-net product economics remain uncertain. [Corteva, November 12 Form 8-K, Ex. 99.1, regional price and volume discussion](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/a3q_2026xearningsxnewsxr.htm), [Corteva, September 15 Investor Day transcript, pp. 19–20 and 28–29](https://investors.corteva.com/static-files/34abfc24-2f7d-4c78-b94b-fb264067f41d), [Corteva, separation Form 8-K, Ex. 10.5, §§4.4, 5.4 and 9.1](https://www.sec.gov/Archives/edgar/data/1755672/000119312526414490/ck0001755672-ex10_5.htm), [FMC, September 2026 Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/R13.htm), [Corteva, September 9 Globachem announcement](https://www.corteva.com/news/corteva-globachem-enter-definitive-agreement-to-form-jv.html)

| ID | Revenue driver | Percent changes, slots 1–10 |
|---|---|---|
| A | Price | −1.00, −0.75, −0.50, −0.25, 0, 0, 0, 0, 0, 0 |
| A | Volume | 2.50, 3.00, 3.25, 3.00, 2.75, 2.50, 2.30, 2.20, 2.10, 2.00 |
| A | Mix and launches, net | 1.00, 1.75, 1.75, 1.50, 1.25, 1.00, 0.70, 0.50, 0.40, 0.30 |
| B | Price | −2.75, −2.50, −2.00, −1.75, −1.50, −1.25, −1.00, −0.75, −0.50, −0.50 |
| B | Volume | 1.50, 1.25, 1.50, 1.50, 1.50, 1.50, 1.50, 1.50, 1.50, 1.50 |
| B | Mix and launches, net | 0.25, 0.25, 0.50, 0.50, 0.50, 0.50, 0.50, 0.50, 0.40, 0.30 |
| C | Price | −1.50, −1.20, −0.75, −0.50, −0.50, −0.30, −0.30, −0.20, −0.20, −0.20 |
| C | Volume | 2.30, 2.60, 3.00, 2.80, 2.60, 2.40, 2.30, 2.20, 2.10, 2.00 |
| C | Mix and launches, net | 0.70, 1.00, 0.95, 0.80, 0.70, 0.60, 0.40, 0.30, 0.20, 0.20 |

**3. Margin and SBC, A–C.** The historical anchor is FY2025 pro forma gross and operating margins of 38.15% and 9.79%, and trailing margins of 39.77% and 10.50%. A’s gross margin rises from a 39.7% FY2027 input to 41.3% in P5–P6 as mix, plant utilization and sourcing improve, then fades to 40.5%. With R&D at 6.5% of sales and SG&A at 18.7% in P10, the final margin requires continued product renewal and operating leverage. B’s gross margin erodes from 37.8% to 36.0% as generic pricing and weaker utilization consume savings. Less R&D and SG&A after portfolio exits, together with lower amortization, explain its later EBIT recovery. P10 R&D and SG&A are 5.8% and 18.6% of sales. C reaches a 40.4% gross margin in P5 and fades to 39.7% as reduced investment limits mix improvement. P10 R&D and SG&A are 6.25% and 18.9% of sales. The annual expense levels above apply these mechanics to each year. The underlying productivity program has real cash costs and a disclosed timetable. Syngenta’s better product mix and FMC’s generic and channel pressure support the directions of the paths. I embedded SBC equal to 0.60% of sales in the cost ratios, close to the trailing equity-statement SBC proxy. There is no SBC cash-flow add-back, and the diluted share count stays constant. [Corteva, FY2025 and September 2026 pro forma statements](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000031/newcorteva-q32026proformaf.htm), [Corteva, interim carve-out, statement of equity and Note 5](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm), [Syngenta, 9M 2026 results, Crop Protection](https://www.syngentagroup.com/newsroom/2026/syngenta-group-reports-9m-2026-results-higher-profitability), [FMC, September 2026 Form 10-Q, Item 2](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm)

**4. Equipment, intangibles and working capital, A–C.** Research’s trailing carve-out capex and D&A were $236 million and $425 million. Depreciation of older equipment and amortization of acquired intangibles explain much of the initial gap. Annual modeled intangible amortization before the December blend is $150, $138, $124, $108, $90, $73, $60, $50, $45 and $40 million. The first years reference the filed amortization run-off with a modest allowance for ongoing licensed product access. P10 capex and PP&E depreciation are respectively 3.30% and 2.80% of sales in A, 2.70% and 2.70% in B, and 3.10% and 2.90% in C. This allows replacement and selective growth, with external sourcing requiring less owned plant in B. Direct product-rights investment is $25–50 million annually in A, $18–32 million in B and $20–36 million in C. From P7, further growth access investment ramps to $43 million, $38 million and $50 million, respectively, in P10. These are judgments for licensing, capital contributions and investments in market access. The historic FMC prepayment is already within the historical cash starting point. Its precise carve-out classification is unverified. [Corteva, audited carve-out, cash flow statement and Notes 10–12](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000028/newcorteva-fy23xfy25carvex.htm), [Corteva, September 15 Investor Day transcript, pp. 16–21](https://investors.corteva.com/static-files/34abfc24-2f7d-4c78-b94b-fb264067f41d), [Corteva, September 2026 Form 10-Q, Item 2, cash-flow discussion](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000035/ctva-20260930.htm)

Core working capital starts at $4,092 million in September, using $4,106 million of receivables less $18 million of identifiable tax receivables and $76 million of current indemnity, plus $2,661 million of inventory less $2,514 million of payables and $67 million of deferred sales. It starts the forecast at $4,248.792 million after the cash bridge. P1-to-P10 working-capital ratios move from 56.5% to 52.0% in A, 60.0% to 55.0% in B and 58.0% to 54.0% in C. B and C stay tighter for longer due to channel credit and slower collections. Sold receivables and tied supplier or customer arrangements are treated within operations. The model uses the total operating exposure and does not separately credit proceeds from asset-bound funding. [Corteva, November 12 Form 8-K, Ex. 99.3, p. 3 and Note 2](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000031/newcorteva-q32026proformaf.htm), [Corteva, interim carve-out, Notes 6, 8 and 12](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm)

**5. Tax, A–C and D.** The normalized 28% tax rate reflects the 21% U.S. statutory rate, state and foreign exposure, FY2025 carve-out effective tax of 24.66% and variable cash payments. FY2025 cash taxes were $492 million against $888 million of continuing pretax income. Recent adjusted pro forma tax rates also varied substantially, with one-off pension and IP effects in the GAAP provision. The FY2025 gross tax-effect balances for loss and credit carryforwards were $455 million and $106 million. They are subject to jurisdiction, valuation allowances and post-spin allocation of deferred tax balances. I modeled only $15, $10 and $5 million of cash use of tax assets in P1–P3 in A and C and $8, $5 and $2 million in B. This reduces both cash taxes and DTA. The $637 million opening net DTA remains a balance-sheet item, with a separate cash benefit recognized only when forecast. [Corteva, audited carve-out, Note 7, pp. 22–26](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000028/newcorteva-fy23xfy25carvex.htm), [Corteva, Q3 earnings schedules, A-12 tax reconciliation](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000031/newcortevaproforma9302026e.htm), [Corteva, Article 11 pro forma, Note 2(f)–(g)](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000031/newcorteva-q32026proformaf.htm)

**6. Operating liabilities, runoff and balance-sheet mechanics, A–C.** Leases are operating. Rent is in operating expense and net right-of-use assets and lease liabilities are in other operating net assets. Pensions and OPEB, restructuring, remediation and litigation, tax-sharing and trade liabilities are also treated as operating cash obligations. I modeled a recurring after-tax $50 million of benefits and $15 million of legacy cash costs at the FY2026 sales scale, indexed to scenario sales. Incremental benefit runoff is $40, $35, $30, $25, $25, $20, $20, $15, $15 and $10 million across P1–P10. Historical annual contributions and the post-spin benefit liability support a continuing burden, while the discretionary 2026 pension contribution is already in opening cash. The restructuring runoff is $120 million in P1 and $40 million in P2, after $20 million in the opening stub. The $187 million tax-sharing obligation is modeled at $95, $40, $25, $12, $8 and $7 million in P1–P6. Payment timings are judgments. [Corteva, audited carve-out, Notes 12 and 15](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000028/newcorteva-fy23xfy25carvex.htm), [Corteva, interim carve-out, Notes 5, 12 and 14](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm), [Corteva, Article 11 pro forma, Note 2(e)–(f)](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000031/newcorteva-q32026proformaf.htm)

Base net claim runoff is $60, $55, $45, $35, $30, $25, $20, $15, $10 and $5 million across P1–P10. It is in addition to the ordinary recurring cash cost. I used one base runoff schedule because overlap between the disclosed environmental and litigation amounts and their indemnities remains unclear. In C, I add a $1,550 million nominal staged obligation with P1–P10 payments of $0, $150, $250, $250, $225, $200, $175, $125, $100 and $75 million. C keeps the legal perimeter in its middle case. Its size and timing are scenario judgments informed by the active claims, guarantee exposure and precedent for staged resolutions. The recurring legacy cost continues beyond P10 and covers the normal long tail. The specific incremental C obligation runs off by P10. An enforceable agreement with longer, larger or less collectible payments would materially change C’s value. [Corteva, interim carve-out, Note 12, environmental schedule and PFOA matters](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm), [3M, November 3 Form 8-K, Item 1.01 and Ex. 10.1](https://www.sec.gov/Archives/edgar/data/66740/000006674026000318/mmm-20261103.htm), [S.D. Indiana, *Indiana v. EIDP*, Docs. 76 and 106](https://www.govinfo.gov/app/details/USCOURTS-insd-1_26-cv-02122)

The schedule rolls net PP&E by capex less depreciation, intangibles by purchased rights less amortization, DTA by modeled utilization and other net operating assets by claim runoff and growth access investment. The normalized opening balance, after removing excess assets, is $13,011.792 million of net operating assets in A and B, funded by $1,004 million of debt, $239 million of preferred and $11,768.792 million of common book equity. C reduces opening net operating assets and common book equity by its modeled extraordinary obligation. Its initial remeasurement affects book equity, and its eventual cash payments affect value. Other net operating assets retain goodwill, restricted assets and remaining operating obligations. The condensed balance sheet models the net capital needed to operate. It groups components whose individual future carrying amounts are unavailable. Common book equity rolls by net income less owner distributions, with negative owner cash treated as a funding contribution at the common discount rate. This reconciles every year without changing the share count.

**7. Borrowing and preferred, A–C.** Latest reported invested capital is $12,120 million total equity plus $1,004 million financial debt less $299 million of September pro forma excess cash and securities using the same operating floor. The resulting fixed debt share applies to net investment each year. Coupon interest uses opening debt. The initial run rate of $55.42 million uses the surviving EIDP face amounts and coupons, the $700 million 6% bond, the medium-term notes and a 6% short-debt assumption. Existing debt refinances as maturities roll off. New and refinancing rates are 6.00% in A, 6.75% in B and 7.25% in C. The smaller medium-term maturities are grouped for modeling. Actual future quotes and covenant capacity are unverified. The period-10 debt balances remain within a scale supportable by the disclosed opening financing and the modeled cash generation. Preferred is a separate financing claim, reflected through its distribution rather than a duplicate deduction from equity value. The model excludes interest income on excess balances. [Corteva, interim carve-out, Note 11, debt and facilities, and Note 13, preferred](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm), [Corteva, Article 11 pro forma, Note 2(d)](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000031/newcorteva-q32026proformaf.htm)

**8. Persistence and sensitivity, A–C.** Period-10 sales growth is 2.30% in A, 1.30% in B and 2.00% in C, close to the perpetual rates in the terminal schedule. The Fed’s 2% inflation goal provides a nominal reference. The lower B and C rates reflect continuing generic economics and narrower renewal, respectively. A and C receive 10.95% on new terminal capital because the weigh stage retained persistent formulation and fermentation know-how and qualified sourcing, with less breadth in C. The benchmark is Damodaran’s January 2026 U.S. specialty chemicals return on capital after lease and R&D adjustments. It benchmarks incremental capital, whereas the earlier 6.96% Corteva calculation reflects historical book capital, including goodwill. B earns the discount rate on new terminal capital. The ratio sensitivity freezes margin components, capex, D&A and working capital after P6 in A, P4 in B and P5 in C, the points from which the relevant base ratios transition. Volume and price paths, legal runoff and credit assumptions continue. Each rate sensitivity uses its rate throughout and also resets B’s \(R\) to that rate. The no-new-borrowing sensitivity holds existing debt and refinancing in place and sets incremental borrowing to zero. [Federal Reserve, October 28 FOMC statement](https://www.federalreserve.gov/newsevents/pressreleases/monetary20261028a.htm), [Aswath Damodaran, January 2026 U.S. Return on Capital by Sector, Chemical (Specialty) row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html), [Corteva, September 15 Investor Day transcript, pp. 7 and 16–17](https://investors.corteva.com/static-files/34abfc24-2f7d-4c78-b94b-fb264067f41d)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital \(R\) | Benchmark or peer for \(R\) |
|---|---:|---|---|---:|---|
| A | 14.91% | Gross mix and sourcing savings persist with continued R&D. Mature-product competition absorbs part of the gains. | Repeatable formulation and fermentation know-how and qualified sourcing | 10.95% | [Damodaran U.S. specialty chemicals, lease- and R&D-adjusted after-tax return](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html) |
| B | 11.08% | Leaner SG&A and less amortization offset part of the sustained gross-margin reset. | None at portfolio level | 9.34% | None, \(R=r\) |
| C | 14.12% | Existing products and a qualified network support mix under a narrower program. Claim cash remains outside core EBIT. | Formulation and fermentation know-how and qualified sourcing on a narrower portfolio | 10.95% | [Damodaran U.S. specialty chemicals, lease- and R&D-adjusted after-tax return](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html) |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $14.31 | $10.74 | $12.09 | $12.54, P6 |
| B | $7.94 | $6.32 | $6.99 | $6.20, P4 |
| C | $11.08 | $8.22 | $9.29 | $9.43, P5 |
| D | $0.00 | $0.00 | $0.00 | No forecast ratios |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Portfolio Renewal | 0.50 | $12.28 |
| B | Generic Erosion | 0.30 | $7.04 |
| C | Claims Constrain Capital | 0.15 | $9.46 |
| D | Financial Restructuring | 0.05 | $0.00 |
|  | **Probability-weighted fair value** | **1.00** | **$9.67** |