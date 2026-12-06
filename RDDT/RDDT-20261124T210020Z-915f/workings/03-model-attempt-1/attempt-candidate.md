Constants — `r = 0.0932 = 0.0491` U.S. Treasury nominal 10-year par yield dated November 24, 2026, plus `0.0441` Damodaran trailing-12-month adjusted-payout U.S. ERP dated November 1, 2026, added without rounding; valuation date = November 24, 2026; diluted shares = 206.300 million; excess assets = $2,878.988 million; `L = $0 / $702.720m = 0`; units = USD millions except percentages and per-share values. Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 24, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Aswath Damodaran, Equity Risk Premiums, November 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), both retrieved November 24, 2026; [Reddit Q3 2026 shareholder letter, pp. 2 and 10](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000114/exhibit992q326.htm), retrieved November 24, 2026.

- **[S]** sourced; **[D]** derived; **[J]** judgment.
- The reproducible model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261124T210020Z-915f/workings/03-model-dcf.ps1). It uses `[decimal]`, constructs discount factors by repeated division, checks `0.25 + 0.75 = 1.00`, verifies probabilities sum to 1.00, and verifies every balance sheet.
- P1 ends November 24, 2027; P10 ends November 24, 2036. Cash flows occur at period end.
- “Other” is Reddit’s other-revenue stream, principally content licensing, not a reportable segment. Reddit has one reportable segment.
- SBC is included in the functional expenses and operating income shown; it is a memo column and is never added back.
- Interest, other reinvestment and net borrowing are zero in every going-concern period. Thus `OCF = normalized NI + D&A − capex − ΔWC`.
- Forecast balance sheets below exclude the $2,878.988 million of excess assets. “Equity” is operating book equity, rolled as prior equity plus normalized NI less owner cash flow.

# Outcome schedules

## O1 — Direct Community

Successful conversion to logged-in and app use sustains direct engagement, advertising growth and international monetization. Advertising remains the principal business and licensing remains ancillary.

| P | Advertising | Other | Revenue | Growth | EBIT | Margin | SBC | Tax | Net income | D&A | Capex | ΔWC | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,124.4 | 206.1 | 4,330.5 | 40.2% | 1,450.7 | 33.5% | 519.7 | 88.0 | 1,362.7 | 9.5 | 9.5 | 190.6 | 1,172.1 | 1,072.2 |
| 2 | 5,114.3 | 237.0 | 5,351.3 | 23.6% | 1,792.7 | 33.5% | 642.2 | 448.2 | 1,344.5 | 11.8 | 11.8 | 156.7 | 1,187.8 | 993.9 |
| 3 | 6,137.1 | 267.8 | 6,404.9 | 19.7% | 2,145.7 | 33.5% | 768.6 | 536.4 | 1,609.2 | 14.1 | 14.1 | 161.8 | 1,447.5 | 1,107.9 |
| 4 | 7,119.0 | 297.3 | 7,416.3 | 15.8% | 2,511.0 | 33.9% | 847.6 | 627.7 | 1,883.2 | 17.7 | 17.7 | 119.8 | 1,763.5 | 1,234.7 |
| 5 | 8,044.5 | 327.0 | 8,371.6 | 12.9% | 2,864.3 | 34.2% | 908.9 | 716.1 | 2,148.2 | 21.5 | 21.5 | 102.0 | 2,046.2 | 1,310.6 |
| 6 | 8,889.2 | 356.5 | 9,245.7 | 10.4% | 3,196.4 | 34.6% | 951.0 | 799.1 | 2,397.3 | 25.5 | 25.5 | 81.5 | 2,315.7 | 1,356.7 |
| 7 | 9,644.8 | 385.0 | 10,029.8 | 8.5% | 3,503.3 | 34.9% | 974.3 | 875.8 | 2,627.4 | 29.5 | 29.5 | 61.1 | 2,566.4 | 1,375.4 |
| 8 | 10,319.9 | 411.9 | 10,731.8 | 7.0% | 3,786.8 | 35.3% | 981.2 | 946.7 | 2,840.1 | 33.6 | 33.6 | 42.9 | 2,797.2 | 1,371.3 |
| 9 | 10,939.1 | 436.6 | 11,375.8 | 6.0% | 4,054.6 | 35.6% | 975.1 | 1,013.7 | 3,041.0 | 37.7 | 37.7 | 28.9 | 3,012.0 | 1,350.7 |
| 10 | 11,486.1 | 458.5 | 11,944.5 | 5.0% | 4,300.0 | 36.0% | 955.6 | 1,075.0 | 3,225.0 | 41.8 | 41.8 | 13.8 | 3,211.3 | 1,317.3 |

| P | Operating assets | Operating liabilities | Operating equity | Balance check |
|---:|---:|---:|---:|---:|
| 1 | 1,413.9 | 520.5 | 893.4 | 0.0 |
| 2 | 1,685.9 | 635.8 | 1,050.1 | 0.0 |
| 3 | 1,966.7 | 754.8 | 1,211.8 | 0.0 |
| 4 | 2,200.6 | 869.0 | 1,331.6 | 0.0 |
| 5 | 2,410.5 | 976.9 | 1,433.6 | 0.0 |
| 6 | 2,590.8 | 1,075.6 | 1,515.1 | 0.0 |
| 7 | 2,740.4 | 1,164.2 | 1,576.2 | 0.0 |
| 8 | 2,862.6 | 1,243.5 | 1,619.1 | 0.0 |
| 9 | 2,964.3 | 1,316.2 | 1,648.1 | 0.0 |
| 10 | 3,042.3 | 1,380.4 | 1,661.8 | 0.0 |

**[D] Value:** PV of P1–P10 = $12,490.6; P11 NOPAT = $3,354.0; P11 reinvestment = $670.8; P11 owner CF = $2,683.2; terminal value = $50,436.5; PV of terminal value = $20,689.4. Adding $2,879.0 of excess assets gives **$36,059.0 million**, or **$174.79 per share**, both unfloored and floored.

## O2 — Hybrid Open Utility

Meaningful logged-out sampling and search discovery survive alongside authenticated use. Marketing replaces some free search acquisition, leaving growth and margins below O1.

| P | Advertising | Other | Revenue | Growth | EBIT | Margin | SBC | Tax | Net income | D&A | Capex | ΔWC | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,894.5 | 198.0 | 4,092.5 | 32.5% | 1,174.5 | 28.7% | 511.6 | 58.7 | 1,115.8 | 9.0 | 9.0 | 154.1 | 961.7 | 879.7 |
| 2 | 4,556.5 | 217.8 | 4,774.4 | 16.7% | 1,370.2 | 28.7% | 596.8 | 302.8 | 1,067.4 | 10.5 | 10.5 | 104.7 | 962.8 | 805.6 |
| 3 | 5,217.2 | 237.4 | 5,454.7 | 14.2% | 1,565.5 | 28.7% | 681.8 | 391.4 | 1,174.1 | 12.0 | 12.0 | 104.4 | 1,069.7 | 818.7 |
| 4 | 5,843.3 | 256.4 | 6,099.7 | 11.8% | 1,761.9 | 28.9% | 732.0 | 440.5 | 1,321.5 | 14.6 | 14.6 | 82.9 | 1,238.6 | 867.2 |
| 5 | 6,427.6 | 274.4 | 6,702.0 | 9.9% | 1,948.4 | 29.1% | 770.7 | 487.1 | 1,461.3 | 17.2 | 17.2 | 73.1 | 1,388.1 | 889.1 |
| 6 | 6,974.0 | 290.8 | 7,264.8 | 8.4% | 2,125.5 | 29.3% | 799.1 | 531.4 | 1,594.1 | 20.0 | 20.0 | 64.2 | 1,529.9 | 896.3 |
| 7 | 7,462.2 | 306.8 | 7,769.0 | 6.9% | 2,287.4 | 29.4% | 815.7 | 571.9 | 1,715.6 | 22.9 | 22.9 | 52.8 | 1,662.7 | 891.1 |
| 8 | 7,909.9 | 322.2 | 8,232.1 | 6.0% | 2,439.0 | 29.6% | 823.2 | 609.8 | 1,829.3 | 25.8 | 25.8 | 44.4 | 1,784.9 | 875.0 |
| 9 | 8,305.4 | 336.7 | 8,642.1 | 5.0% | 2,576.6 | 29.8% | 821.0 | 644.1 | 1,932.4 | 28.6 | 28.6 | 34.6 | 1,897.8 | 851.0 |
| 10 | 8,679.1 | 350.1 | 9,029.3 | 4.5% | 2,708.8 | 30.0% | 812.6 | 677.2 | 2,031.6 | 31.6 | 31.6 | 29.4 | 2,002.2 | 821.3 |

| P | Operating assets | Operating liabilities | Operating equity | Balance check |
|---:|---:|---:|---:|---:|
| 1 | 1,350.5 | 493.7 | 856.8 | 0.0 |
| 2 | 1,532.2 | 570.7 | 961.5 | 0.0 |
| 3 | 1,713.4 | 647.5 | 1,065.9 | 0.0 |
| 4 | 1,869.2 | 720.4 | 1,148.8 | 0.0 |
| 5 | 2,010.3 | 788.4 | 1,222.0 | 0.0 |
| 6 | 2,138.1 | 851.9 | 1,286.2 | 0.0 |
| 7 | 2,247.9 | 908.9 | 1,339.0 | 0.0 |
| 8 | 2,344.6 | 961.2 | 1,383.4 | 0.0 |
| 9 | 2,425.5 | 1,007.5 | 1,418.0 | 0.0 |
| 10 | 2,498.6 | 1,051.2 | 1,447.4 | 0.0 |

**[D] Value:** PV of P1–P10 = $8,595.2; P11 NOPAT = $2,102.7; P11 reinvestment = $490.6; P11 owner CF = $1,612.1; terminal value = $27,698.7; PV of terminal value = $11,362.2. Adding excess assets gives **$22,836.3 million**, or **$110.69 per share**, unfloored and floored.

## O3 — Paid Data Gateway

Renewed and new AI partners pay for controlled training, inference, display and agent access. Other revenue becomes a material, higher-margin second engine.

| P | Advertising | Other | Revenue | Growth | EBIT | Margin | SBC | Tax | Net income | D&A | Capex | ΔWC | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,923.2 | 311.2 | 4,234.5 | 37.1% | 1,503.2 | 35.5% | 508.1 | 101.1 | 1,402.1 | 12.7 | 12.7 | 175.9 | 1,226.2 | 1,121.7 |
| 2 | 4,629.4 | 529.1 | 5,158.5 | 21.8% | 1,831.3 | 35.5% | 619.0 | 457.8 | 1,373.4 | 15.5 | 15.5 | 141.9 | 1,231.6 | 1,030.5 |
| 3 | 5,323.8 | 793.7 | 6,117.5 | 18.6% | 2,171.7 | 35.5% | 734.1 | 542.9 | 1,628.8 | 18.4 | 18.4 | 147.2 | 1,481.5 | 1,134.0 |
| 4 | 5,989.3 | 1,071.4 | 7,060.7 | 15.4% | 2,546.9 | 36.1% | 801.9 | 636.7 | 1,910.2 | 21.7 | 21.7 | 100.9 | 1,809.3 | 1,266.8 |
| 5 | 6,618.2 | 1,339.3 | 7,957.4 | 12.7% | 2,915.8 | 36.6% | 852.6 | 729.0 | 2,186.9 | 25.0 | 25.0 | 82.6 | 2,104.3 | 1,347.7 |
| 6 | 7,213.8 | 1,580.4 | 8,794.1 | 10.5% | 3,272.7 | 37.2% | 885.7 | 818.2 | 2,454.5 | 28.3 | 28.3 | 63.4 | 2,391.1 | 1,400.9 |
| 7 | 7,754.8 | 1,785.8 | 9,540.6 | 8.5% | 3,605.0 | 37.8% | 899.5 | 901.2 | 2,703.7 | 31.3 | 31.3 | 41.3 | 2,662.4 | 1,426.8 |
| 8 | 8,258.9 | 1,964.4 | 10,223.3 | 7.2% | 3,921.4 | 38.4% | 898.2 | 980.3 | 2,941.0 | 34.3 | 34.3 | 24.2 | 2,916.8 | 1,429.9 |
| 9 | 8,713.1 | 2,111.7 | 10,824.8 | 5.9% | 4,214.0 | 38.9% | 881.5 | 1,053.5 | 3,160.5 | 37.1 | 37.1 | 6.3 | 3,154.1 | 1,414.4 |
| 10 | 9,105.2 | 2,227.9 | 11,333.1 | 4.7% | 4,476.6 | 39.5% | 850.0 | 1,119.1 | 3,357.4 | 39.7 | 39.7 | (11.4) | 3,368.8 | 1,381.9 |

| P | Operating assets | Operating liabilities | Operating equity | Balance check |
|---:|---:|---:|---:|---:|
| 1 | 1,388.3 | 509.7 | 878.6 | 0.0 |
| 2 | 1,634.5 | 614.1 | 1,020.5 | 0.0 |
| 3 | 1,890.1 | 722.4 | 1,167.7 | 0.0 |
| 4 | 2,097.5 | 828.9 | 1,268.6 | 0.0 |
| 5 | 2,281.4 | 930.2 | 1,351.2 | 0.0 |
| 6 | 2,439.2 | 1,024.6 | 1,414.6 | 0.0 |
| 7 | 2,564.9 | 1,109.0 | 1,455.9 | 0.0 |
| 8 | 2,666.2 | 1,186.0 | 1,480.2 | 0.0 |
| 9 | 2,740.5 | 1,254.0 | 1,486.5 | 0.0 |
| 10 | 2,786.5 | 1,311.4 | 1,475.1 | 0.0 |

**[D] Value:** PV of P1–P10 = $12,954.7; P11 NOPAT = $3,491.7; P11 reinvestment = $698.3; P11 owner CF = $2,793.4; terminal value = $52,507.1; PV of terminal value = $21,538.8. Adding excess assets gives **$37,372.5 million**, or **$181.16 per share**, unfloored and floored.

## O4 — AI Extraction

Search and AI products consume Reddit’s content while returning less traffic or compensation. A direct community survives, but distribution, licensing and advertiser reach grow much more slowly.

| P | Advertising | Other | Revenue | Growth | EBIT | Margin | SBC | Tax | Net income | D&A | Capex | ΔWC | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,492.1 | 149.5 | 3,641.6 | 17.9% | 764.7 | 21.0% | 509.8 | 38.2 | 726.5 | 8.0 | 8.0 | 84.9 | 641.6 | 586.9 |
| 2 | 3,701.6 | 142.0 | 3,843.7 | 5.5% | 807.2 | 21.0% | 538.1 | 80.1 | 727.1 | 8.5 | 8.5 | 31.0 | 696.1 | 582.5 |
| 3 | 3,905.2 | 142.0 | 4,047.2 | 5.3% | 849.9 | 21.0% | 566.6 | 212.5 | 637.4 | 8.9 | 8.9 | 31.3 | 606.2 | 464.0 |
| 4 | 4,100.5 | 144.9 | 4,245.3 | 4.9% | 897.6 | 21.1% | 570.1 | 224.4 | 673.2 | 10.1 | 10.1 | 22.2 | 651.0 | 455.8 |
| 5 | 4,285.0 | 149.2 | 4,434.2 | 4.4% | 943.9 | 21.3% | 570.1 | 236.0 | 707.9 | 11.4 | 11.4 | 20.1 | 687.8 | 440.5 |
| 6 | 4,456.4 | 153.7 | 4,610.1 | 4.0% | 987.9 | 21.4% | 566.4 | 247.0 | 740.9 | 12.7 | 12.7 | 17.4 | 723.5 | 423.9 |
| 7 | 4,623.5 | 158.3 | 4,781.8 | 3.7% | 1,031.5 | 21.6% | 560.2 | 257.9 | 773.6 | 14.1 | 14.1 | 16.1 | 757.5 | 406.0 |
| 8 | 4,785.3 | 163.0 | 4,948.4 | 3.5% | 1,074.5 | 21.7% | 551.4 | 268.6 | 805.9 | 15.5 | 15.5 | 14.7 | 791.2 | 387.9 |
| 9 | 4,940.9 | 167.9 | 5,108.8 | 3.2% | 1,116.6 | 21.9% | 540.1 | 279.2 | 837.5 | 16.9 | 16.9 | 13.2 | 824.3 | 369.6 |
| 10 | 5,089.1 | 173.0 | 5,262.1 | 3.0% | 1,157.7 | 22.0% | 526.2 | 289.4 | 868.2 | 18.4 | 18.4 | 11.6 | 856.7 | 351.4 |

| P | Operating assets | Operating liabilities | Operating equity | Balance check |
|---:|---:|---:|---:|---:|
| 1 | 1,230.3 | 442.7 | 787.6 | 0.0 |
| 2 | 1,284.2 | 465.6 | 818.6 | 0.0 |
| 3 | 1,338.4 | 488.6 | 849.9 | 0.0 |
| 4 | 1,383.0 | 510.9 | 872.1 | 0.0 |
| 5 | 1,424.4 | 532.3 | 892.1 | 0.0 |
| 6 | 1,461.7 | 552.1 | 909.5 | 0.0 |
| 7 | 1,497.2 | 571.5 | 925.7 | 0.0 |
| 8 | 1,530.7 | 590.3 | 940.4 | 0.0 |
| 9 | 1,562.0 | 608.4 | 953.6 | 0.0 |
| 10 | 1,590.9 | 625.8 | 965.2 | 0.0 |

**[D] Value:** PV of P1–P10 = $4,468.5; P11 NOPAT = $889.9; P11 reinvestment = $185.4; P11 owner CF = $704.5; terminal value = $10,330.5; PV of terminal value = $4,237.7. Adding excess assets gives **$11,585.1 million**, or **$56.16 per share**, unfloored and floored.

## O5 — Community Fracture

Contributor and moderator disengagement reduces content quality, engagement, advertiser suitability and licensing freshness. Reddit centralizes more safety and community work, then stabilizes as a smaller business.

| P | Advertising | Other | Revenue | Growth | EBIT | Margin | SBC | Tax | Net income | D&A | Capex | ΔWC | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,831.1 | 141.4 | 2,972.5 | (3.8%) | 148.6 | 5.0% | 475.6 | 7.4 | 141.2 | 6.5 | 6.5 | (17.9) | 159.1 | 145.5 |
| 2 | 2,689.5 | 127.3 | 2,816.8 | (5.2%) | 140.8 | 5.0% | 450.7 | 7.0 | 133.8 | 6.2 | 6.2 | (23.9) | 157.7 | 132.0 |
| 3 | 2,689.5 | 123.5 | 2,813.0 | (0.1%) | 140.6 | 5.0% | 450.1 | 7.0 | 133.6 | 6.2 | 6.2 | (0.6) | 134.2 | 102.7 |
| 4 | 2,770.2 | 125.9 | 2,896.1 | 3.0% | 173.8 | 6.0% | 446.8 | 8.7 | 165.1 | 7.1 | 7.1 | 15.4 | 149.6 | 104.8 |
| 5 | 2,881.0 | 129.7 | 3,010.7 | 4.0% | 210.7 | 7.0% | 447.3 | 10.5 | 200.2 | 8.2 | 8.2 | 20.5 | 179.7 | 115.1 |
| 6 | 2,996.2 | 134.2 | 3,130.5 | 4.0% | 250.4 | 8.0% | 447.2 | 12.5 | 237.9 | 9.3 | 9.3 | 21.5 | 216.4 | 126.8 |
| 7 | 3,101.1 | 138.3 | 3,239.4 | 3.5% | 291.5 | 9.0% | 444.3 | 14.6 | 277.0 | 10.5 | 10.5 | 20.0 | 257.0 | 137.7 |
| 8 | 3,194.1 | 142.4 | 3,336.6 | 3.0% | 333.7 | 10.0% | 438.5 | 80.1 | 253.6 | 11.6 | 11.6 | 18.4 | 235.2 | 115.3 |
| 9 | 3,282.0 | 146.0 | 3,428.0 | 2.7% | 377.1 | 11.0% | 430.9 | 94.3 | 282.8 | 12.8 | 12.8 | 17.6 | 265.2 | 118.9 |
| 10 | 3,364.0 | 148.9 | 3,512.9 | 2.5% | 421.6 | 12.0% | 421.6 | 105.4 | 316.2 | 14.1 | 14.1 | 16.8 | 299.4 | 122.8 |

| P | Operating assets | Operating liabilities | Operating equity | Balance check |
|---:|---:|---:|---:|---:|
| 1 | 1,052.0 | 367.2 | 684.8 | 0.0 |
| 2 | 1,010.5 | 349.6 | 660.9 | 0.0 |
| 3 | 1,009.5 | 349.2 | 660.4 | 0.0 |
| 4 | 1,034.4 | 358.6 | 675.8 | 0.0 |
| 5 | 1,067.8 | 371.5 | 696.3 | 0.0 |
| 6 | 1,102.8 | 385.0 | 717.8 | 0.0 |
| 7 | 1,135.1 | 397.3 | 737.8 | 0.0 |
| 8 | 1,164.5 | 408.3 | 756.2 | 0.0 |
| 9 | 1,192.4 | 418.6 | 773.8 | 0.0 |
| 10 | 1,218.8 | 428.2 | 790.5 | 0.0 |

**[D] Value:** PV of P1–P10 = $1,221.6; P11 NOPAT = $322.5; P11 reinvestment = $69.2; P11 owner CF = $253.3; terminal value = $3,460.2; PV of terminal value = $1,419.4. Adding excess assets gives **$5,520.0 million**, or **$26.76 per share**, unfloored and floored.

## O6 — Regulatory Enclosure

Age assurance, privacy, content-safety and data-use rules reduce addressable users and monetization while creating structurally higher compliance costs.

| P | Advertising | Other | Revenue | Growth | EBIT | Margin | SBC | Tax | Net income | D&A | Capex | ΔWC | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,377.1 | 165.7 | 3,542.8 | 14.7% | 602.3 | 17.0% | 496.0 | 30.1 | 572.2 | 8.9 | 8.9 | 69.7 | 502.5 | 459.6 |
| 2 | 3,512.2 | 165.7 | 3,677.9 | 3.8% | 625.2 | 17.0% | 514.9 | 31.3 | 594.0 | 9.2 | 9.2 | 20.7 | 573.2 | 479.7 |
| 3 | 3,652.7 | 167.3 | 3,820.0 | 3.9% | 649.4 | 17.0% | 534.8 | 133.2 | 516.2 | 9.6 | 9.6 | 21.8 | 494.4 | 378.4 |
| 4 | 3,789.7 | 170.7 | 3,960.4 | 3.7% | 678.9 | 17.1% | 531.8 | 169.7 | 509.2 | 10.7 | 10.7 | 19.5 | 489.6 | 342.8 |
| 5 | 3,922.3 | 174.9 | 4,097.3 | 3.5% | 708.2 | 17.3% | 526.8 | 177.1 | 531.2 | 12.0 | 12.0 | 18.9 | 512.3 | 328.1 |
| 6 | 4,049.8 | 179.3 | 4,229.1 | 3.2% | 737.1 | 17.4% | 519.6 | 184.3 | 552.8 | 13.3 | 13.3 | 18.0 | 534.8 | 313.3 |
| 7 | 4,171.3 | 183.8 | 4,355.1 | 3.0% | 765.3 | 17.6% | 510.2 | 191.3 | 573.9 | 14.6 | 14.6 | 17.0 | 557.0 | 298.5 |
| 8 | 4,296.4 | 188.4 | 4,484.8 | 3.0% | 794.5 | 17.7% | 499.7 | 198.6 | 595.8 | 16.0 | 16.0 | 17.4 | 578.5 | 283.6 |
| 9 | 4,414.6 | 193.1 | 4,607.7 | 2.7% | 822.8 | 17.9% | 487.1 | 205.7 | 617.1 | 17.4 | 17.4 | 16.2 | 600.9 | 269.5 |
| 10 | 4,536.0 | 197.9 | 4,733.9 | 2.7% | 852.1 | 18.0% | 473.4 | 213.0 | 639.1 | 18.9 | 18.9 | 16.6 | 622.5 | 255.3 |

| P | Operating assets | Operating liabilities | Operating equity | Balance check |
|---:|---:|---:|---:|---:|
| 1 | 1,204.0 | 431.6 | 772.4 | 0.0 |
| 2 | 1,240.0 | 446.8 | 793.2 | 0.0 |
| 3 | 1,277.9 | 462.9 | 815.0 | 0.0 |
| 4 | 1,313.3 | 478.7 | 834.5 | 0.0 |
| 5 | 1,347.6 | 494.2 | 853.4 | 0.0 |
| 6 | 1,380.5 | 509.1 | 871.4 | 0.0 |
| 7 | 1,411.7 | 523.3 | 888.3 | 0.0 |
| 8 | 1,443.7 | 538.0 | 905.7 | 0.0 |
| 9 | 1,473.8 | 551.8 | 922.0 | 0.0 |
| 10 | 1,504.7 | 566.1 | 938.6 | 0.0 |

**[D] Value:** PV of P1–P10 = $3,408.9; P11 NOPAT = $655.1; P11 reinvestment = $136.5; P11 owner CF = $518.6; terminal value = $7,603.9; PV of terminal value = $3,119.2. Adding excess assets gives **$9,407.1 million**, or **$45.60 per share**, unfloored and floored.

## O7 — Financial Failure

This is a recovery valuation, not a going-concern DCF. The outcome assumes operating losses have already consumed the current excess assets and Reddit has drawn the secured revolver.

| Recovery or claim | Amount | Status |
|---|---:|---|
| Cash recovery | 0.0 | [J] Cash depleted before restructuring |
| Receivables and other operating assets | 100.0 | [J] |
| Technology and other assets | 50.0 | [J] |
| **Gross recovery** | **150.0** | [D] |
| Revolver and secured claims | (500.0) | [J], bounded by current facility size |
| Trade, lease and employee claims | (300.0) | [J] |
| Wind-down and administrative costs | (200.0) | [J] |
| **Unfloored common recovery** | **(850.0)** | [D] |
| Unfloored per share | **$(4.12)** | [D] |
| Floored per share | **$0.00** | [D], limited liability |

Reddit’s present $500 million revolver is secured by substantially all assets, including IP, but was undrawn at September 30, 2026. The failure-state draw is therefore an outcome assumption rather than current debt. [Reddit Q3 2026 Form 10-Q, Note 8, lines 805–811](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), retrieved November 24, 2026.

# Material assumptions

## Period 1 and revenue

**[S]** Q4 2026 guidance is $1.000–$1.030 billion of revenue. The model uses the $1.015 billion midpoint only for the remaining 37/92 of Q4 after the valuation date. The other 328/365 of P1 comes from each outcome’s FY2027 path. [Reddit Q3 2026 shareholder letter, p. 11, lines 91–92](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000114/exhibit992q326.htm), retrieved November 24, 2026.

**[J]** The Q4 midpoint is split into $965 million advertising and $50 million other revenue. This is close to Q3’s $846.996 million/$47.961 million mix. Adding nine-month actual revenue gives FY2026 bridge bases of $3,198.291 million advertising and $179.982 million other. [Reddit Q3 2026 Form 10-Q, Note 3, lines 573–579](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), retrieved November 24, 2026.

| Outcome | FY2027 advertising growth | FY2027 other growth | P2–P10 advertising growth | P2–P10 other growth | Basis |
|---|---:|---:|---|---|---|
| O1 | 30% | 15% | 24% fading to 5% | 15% fading to 5% | [J] Direct conversion succeeds; below Q3 advertising growth of 54% but above mature-platform growth |
| O2 | 22% | 10% | 17% fading to 4.5% | 10% fading to 4% | [J] Search remains useful but marketing and weaker reach slow growth |
| O3 | 23% | 80% | 18% fading to 4.5% | 70% fading to 5.5% | [J] New recurring data-access contracts are this outcome’s distinct cause |
| O4 | 8% | (20%) | 6% fading to 3% | (5%) recovering to 3% | [J] AI/search displacement and weak renewals |
| O5 | (15%) | (25%) | (5%) then recovery to 2.5% | (10%) then recovery to 2% | [J] Contributor and moderator fracture |
| O6 | 4% | (10%) | 4% fading to 2.75% | 0% rising to 2.5% | [J] Accessible audience and data monetization constrained |

The departure from Q3’s 53% total and 54% advertising growth is deliberate. Q3 growth was driven mainly by price and secondarily by impressions, while user growth was already slowing and search changes were reducing traffic. [Reddit Q3 2026 Form 10-Q, MD&A, lines 1321–1325](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm) and [Q3 shareholder letter, pp. 3–5](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000114/exhibit992q326.htm), retrieved November 24, 2026.

For comparison, Meta’s FY2025 revenue grew 22%, Pinterest’s 16%, and Yelp’s approximately 3.7% [S/D]. These are growth boundaries, not forecasts for Reddit. [Meta 2025 Form 10-K, consolidated results and segment table](https://www.sec.gov/Archives/edgar/data/1326801/000162828026003942/meta-20251231.htm); [Pinterest 2025 Form 10-K, Overview of 2025 Results](https://www.sec.gov/Archives/edgar/data/1506293/000150629326000021/pins-20251231.htm); [Yelp 2025 Form 10-K, consolidated statements of operations](https://www.sec.gov/Archives/edgar/data/1345016/000134501626000019/yelp-20251231.htm), all retrieved November 24, 2026.

## Costs, SBC and reinvestment

Cost ratios remain at their “start” level through P3 and fade linearly to the P10 level. Operating margins include SBC.

| ID | Cost of revenue, start → P10 | R&D | S&M | G&A | Operating margin | SBC/revenue | Capex and D&A/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 8.5% → 8.0% | 28.0% → 25.0% | 21.0% → 23.0% | 9.0% → 8.0% | 33.5% → 36.0% | 12.0% → 8.0% | 0.22% → 0.35% |
| O2 | 8.8% → 8.5% | 29.0% → 26.5% | 24.0% → 26.0% | 9.5% → 9.0% | 28.7% → 30.0% | 12.5% → 9.0% | 0.22% → 0.35% |
| O3 | 8.0% → 7.0% | 27.0% → 23.5% | 20.5% → 22.0% | 9.0% → 8.0% | 35.5% → 39.5% | 12.0% → 7.5% | 0.30% → 0.35% |
| O4 | 9.0% → 9.0% | 31.0% → 28.0% | 29.0% → 31.0% | 10.0% → 10.0% | 21.0% → 22.0% | 14.0% → 10.0% | 0.22% → 0.35% |
| O5 | 12.0% → 10.0% | 35.0% → 32.0% | 34.0% → 34.0% | 14.0% → 12.0% | 5.0% → 12.0% | 16.0% → 12.0% | 0.22% → 0.40% |
| O6 | 10.0% → 10.0% | 31.0% → 29.0% | 31.0% → 32.0% | 11.0% → 11.0% | 17.0% → 18.0% | 14.0% → 10.0% | 0.25% → 0.40% |

These are **[J]** outcome inputs anchored to Reddit’s TTM 91.55% gross margin, 29.17% R&D/revenue, 23.33% S&M/revenue, 9.65% G&A/revenue, 29.40% operating margin and 12.49% SBC/revenue [D]. Q3 2026 expense lines and management’s discussion of hosting, employee and marketing costs are in [Reddit Q3 2026 Form 10-Q, statements of operations and MD&A, lines 224–234 and 1232–1374](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), retrieved November 24, 2026.

**[J]** D&A is normalized down from the 0.55% TTM ratio to equal capex. Reddit had only $11.489 million of PP&E and $10.086 million of finite-lived intangibles at September 30; continuing historical D&A without replacement assets would make the asset balance negative. Setting D&A equal to capex keeps the $21.575 million depreciable asset balance intact and is conservative for owner cash flow relative to historical D&A exceeding capex. [Reddit Q3 2026 Form 10-Q, balance sheet, lines 270–274](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), retrieved November 24, 2026.

**[J]** Other reinvestment is zero in all going concerns. Cash acquisitions were zero in FY2025 and TTM, and internally developed software meeting capitalization criteria was historically immaterial. Product, safety, API and compliance work remains expensed through R&D and G&A. [Reddit 2025 Form 10-K, cash-flow statement and Note 2, “Software Development Costs,” lines 2374–2379](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm), retrieved November 24, 2026. Unmodeled acquisitions are a limitation.

## Working capital and operating balance sheet

Opening operating working capital is:

`$730.083 AR + $93.009 prepaids − $110.246 AP − $238.598 accrued liabilities = $474.248 million`, or **15.3534% of TTM revenue [D]**.

| ID | P1–P3 WC/revenue | P10 WC/revenue | Interpretation |
|---|---:|---:|---|
| O1 | 15.3534% | 12.0% | [J] Better collections and scale |
| O2 | 15.3534% | 13.5% | [J] Less improvement because open-web advertising remains prominent |
| O3 | 15.3534% | 11.0% | [J] More contracted and prepaid data access; P10 releases $11.4 million |
| O4 | 15.3534% | 14.0% | [J] Limited efficiency |
| O5 | 15.3534% | 16.0% | [J] Weaker commercial terms |
| O6 | 15.3534% | 15.0% | [J] Little improvement |

The current composition is AR 23.6358%, prepaids 3.0111%, AP 3.5691% and accrued liabilities 7.7244% of revenue [D]. Prepaids, AP and accrued ratios are held constant; AR is the balancing component that reaches each outcome’s target WC ratio. Source balances are in [Reddit Q3 2026 Form 10-Q, balance sheet, lines 259–284](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), retrieved November 24, 2026.

Operating assets also contain:

- $154.444 million operating cash [J], held constant;
- $21.575 million depreciable assets, rolled by capex less D&A;
- $28.030 million operating-lease ROU assets;
- $55.900 million goodwill and other noncurrent assets.

Operating liabilities contain AP, accrued liabilities, $31.409 million operating-lease liabilities, $0.068 million other noncurrent liabilities and zero funded debt. The model’s equity roll is exactly prior equity plus NI less owner cash flow, and every balance check is zero.

## Cash, excess assets and investment income

**[S]** September 30 cash and equivalents were $1,357.583 million and marketable securities were $1,675.849 million. **[J]** Minimum operating cash is 5% of TTM revenue, or $154.444 million. Therefore:

`excess assets = $1,357.583m + $1,675.849m − $154.444m = $2,878.988m [D]`.

Approximately 3% was held outside the United States, but Reddit did not identify trapped cash and said non-U.S. operations were not material; no trapped-cash deduction is made. [Reddit Q3 2026 Form 10-Q, balance sheet and Liquidity, lines 259–269 and 1410–1419](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), retrieved November 24, 2026.

There is no public balance sheet after September 30. The model holds these balances unchanged through November 24 rather than adding unreported Q4 cash generation or subtracting unknown buybacks. This may understate or overstate excess assets.

Investment income is removed from every forecast. Reddit reported $75.398 million of nine-month other income, mainly interest on cash and investments; it is not part of operating earnings when the underlying investments are added separately. [Reddit Q3 2026 Form 10-Q, lines 1243–1277 and 1376–1385](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), retrieved November 24, 2026.

## Taxes

**[S]** Reddit’s federal statutory rate was 21%; the FY2025 effective rate was distorted by valuation allowances, credits and SBC. It had $1.7 billion of federal NOLs at December 31, 2025, generally indefinite but limited to 80% of taxable income; state NOLs were $806.1 million and began expiring in 2026. [Reddit 2025 Form 10-K, Note 15, lines 3006–3085](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm), retrieved November 24, 2026.

The latest NOL balance was not disclosed. The model estimates **$1,098.710 million [J/D]** remaining at September 30:

`$1,700.000m − 80% × $751.612m nine-month pretax income = $1,098.710m`.

Each period deducts the lower of remaining NOLs or 80% of positive pretax income, then applies a **25% normalized federal/state/foreign rate [J]**. Once the simplified NOL balance is exhausted, taxes are 25% of pretax income. The estimate ignores tax/book differences, Section 382 limitations, state-NOL expiry, R&D credits and future SBC deductions; actual cash taxes could differ materially. The deferred-tax valuation-allowance release is not valued because it is principally an accounting event.

## Financing and liability classification

- **Funded debt:** zero [S]. Letters of credit are not funded borrowings.
- **Invested capital:** $702.720 million [D] = $3,581.708 million book equity less $2,878.988 million excess assets.
- **Debt share:** `L = 0%`. Therefore every going-concern period’s net borrowing is zero, and the no-new-borrowing sensitivity equals base.
- **Operating leases:** operating. Reddit states all its leases are operating leases. ROU assets and lease liabilities are held at the September balance rather than treated as financing debt. [Reddit 2025 Form 10-K, Note 2, lines 2377–2381](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm), retrieved November 24, 2026.
- **Cloud purchase commitments:** operating; their cost is embedded in cost of revenue/R&D.
- **AP, accrued and other noncurrent liabilities:** operating.
- **Revolver:** financing. It remains undrawn in going concerns.
- **Pension:** no pension liability was disclosed in the latest balance sheet or relevant notes; modeled at zero.
- Owners would fund any negative cash flow at `r` without new shares. The modeled going concerns happen to remain owner-cash-flow positive.
- The diluted share count stays at 206.300 million as required, even though future SBC grants and repurchases could change actual dilution.

## Past ROIC, terminal growth and return on new capital

Historical ROIC is mechanically high:

- Prior operating invested capital = $562.352 million.
- Current operating invested capital = $702.720 million.
- Average invested capital = $632.536 million.
- TTM NOPAT = `$908.042m × (1 − 21%) = $717.353m`.
- **Historical ROIC = $717.353m / $632.536m = 113.409% [D].**

This measure is inflated by expensed R&D, user-created content, volunteer moderation and SBC rather than capitalizing those investments, so it is not used as the terminal `R`.

Meta supplies a high-quality platform benchmark: FY2025 consolidated operating margin was 41%, Family of Apps margin 52%, and a simplified 21%-tax NOPAT divided by average debt-plus-equity-less-cash invested capital produces approximately **40% ROIC [D]**. Reddit’s 12%–20% terminal returns are deliberately below that peer result. [Meta 2025 Form 10-K, consolidated statements, segment profitability and balance sheets](https://www.sec.gov/Archives/edgar/data/1326801/000162828026003942/meta-20251231.htm), retrieved November 24, 2026.

For lower-margin benchmarks, Yelp’s FY2025 operating margin was **12.6% [D]** and Pinterest’s was **7.6% [D]**, both including SBC. [Yelp 2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1345016/000134501626000019/yelp-20251231.htm); [Pinterest 2025 Form 10-K, Overview of 2025 Results](https://www.sec.gov/Archives/edgar/data/1506293/000150629326000021/pins-20251231.htm), retrieved November 24, 2026.

| ID | `r` | Past Reddit ROIC | `g` | P10 growth | `R` | P11 NOPAT reinvested, `g/R` |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 9.32% | 113.41% | 4.00% | 5.00% | 20.00% | 20.00% |
| O2 | 9.32% | 113.41% | 3.50% | 4.48% | 15.00% | 23.33% |
| O3 | 9.32% | 113.41% | 4.00% | 4.70% | 20.00% | 20.00% |
| O4 | 9.32% | 113.41% | 2.50% | 3.00% | 12.00% | 20.83% |
| O5 | 9.32% | 113.41% | 2.00% | 2.48% | 9.32% | 21.46% |
| O6 | 9.32% | 113.41% | 2.50% | 2.74% | 12.00% | 20.83% |

O1, O2, O3, O4 and O6 retain a research-stage moat in an economically material community business after P10, so `R > r`. O5 loses every useful moat, making `R = r`. The 12%, 15% and 20% figures are judgments; the uncertainty is exposed through separate outcomes and rate sensitivities.

## Limitations

- Reddit does not disclose advertising and other-revenue operating profits. Segment revenue is forecast separately, but all costs remain consolidated.
- Outcome growth, margins and terminal returns are judgments, not company guidance or consensus.
- The period-1 Q4 revenue split is not disclosed.
- The September cash and NOL balances require valuation-date estimates.
- No future acquisitions, capitalized software, regulatory fines or cash repurchases are modeled.
- Holding leases constant assumes office requirements do not scale with platform revenue.
- The constant 206.300 million share count follows the stage instruction but suppresses both future SBC dilution and buyback effects.
- Excess assets provide $13.96 per share of value in every going-concern outcome. If management deploys them below fair value, the DCF overstates realizable shareholder value.
- Terminal value is 62% of operating PV in O1 and O3, 57% in O2, 49% in O4, 54% in O5 and 48% in O6. Terminal assumptions therefore remain material even with ten explicit periods.
- No figure uses the market price, analyst target or reverse DCF.

# Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| O1 | 36.0% | Below Meta consolidated 41% and FoA 52%; above Reddit TTM 29.4% | Structural community network plus outcome-dependent authenticated captivity and first-party interest signals | 20.00% | Below approximately 40% simplified Meta FY2025 ROIC |
| O2 | 30.0% | Near Reddit TTM 29.4%; below Meta 41% | Structural community network and archive; broad customer captivity does not develop | 15.00% | Meta ROIC is the upper benchmark; reduced for weaker captivity and open-web dependence |
| O3 | 39.5% | Near Meta consolidated 41%, below FoA 52% | Community network plus structuralized fresh-corpus/data-access moat | 20.00% | Below approximately 40% Meta ROIC |
| O4 | 22.0% | Between Yelp 12.6% and Reddit TTM 29.4% | Structural live-community network survives; historical corpus exclusivity fails economically | 12.00% | Modest premium to `r`; Meta is the ceiling, constrained-platform economics the judgment |
| O5 | 12.0% | Approximately Yelp 12.6% | None | 9.32% | None; set equal to `r` |
| O6 | 18.0% | Above Yelp 12.6%, below Reddit TTM 29.4% | Community network survives, but regulation caps its economic benefit | 12.00% | Modest premium to `r`; Meta ceiling discounted for regulatory constraints |

# Sensitivities

The rate sensitivities change `r` to 8.32% and 10.32%. O5’s `R`, which equals `r`, changes with the sensitivity rate; moat-supported `R` values remain unchanged. “Ratios held” keeps the P1–P3 operating margin, capex, D&A and working-capital ratios through P10.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $213.20 | $148.50 | $174.79 | $164.93 |
| O2 | $130.70 | $96.50 | $110.69 | $107.13 |
| O3 | $221.14 | $153.79 | $181.16 | $166.47 |
| O4 | $63.04 | $51.01 | $56.16 | $54.69 |
| O5 | $28.63 | $25.26 | $26.76 | $21.10 |
| O6 | $50.67 | $41.80 | $45.60 | $44.39 |
| O7 | $0.00 | $0.00 | $0.00 | $0.00 |

# Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Direct Community | 0.35 | $174.79 |
| O2 | Hybrid Open Utility | 0.25 | $110.69 |
| O3 | Paid Data Gateway | 0.15 | $181.16 |
| O4 | AI Extraction | 0.15 | $56.16 |
| O5 | Community Fracture | 0.05 | $26.76 |
| O6 | Regulatory Enclosure | 0.04 | $45.60 |
| O7 | Financial Failure | 0.01 | $0.00 |
| **Probability-weighted** | **Model-stage fair value** | **1.00** | **$127.61** |