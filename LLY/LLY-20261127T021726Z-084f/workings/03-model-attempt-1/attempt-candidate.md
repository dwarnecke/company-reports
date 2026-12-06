# Eli Lilly and Company — model stage

`r = 0.0926 = 0.0485` nominal 10-year Treasury par yield, November 25, 2026 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/25/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 0.0441` trailing-12-month adjusted-payout U.S. implied equity premium, November 1, 2026 ([Aswath Damodaran/NYU Stern, “Equity Risk Premiums,” November 1, 2026 estimate](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date **November 26, 2026**; diluted shares **894.0 million [J]**; excess assets added **$0 [J]**; `L = 0.5693462977960732821208301985 [D]`; units are **USD millions except per-share values and ratios**. The two rate components were added as decimals without rounding.

Hereafter, **[S]** is sourced, **[D]** is derived from sourced or stated inputs, and **[J]** is judgment. Period 1 ends November 26, 2027; period 10 ends November 26, 2036. The complete reproducible model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/LLY/LLY-20261127T021726Z-084f/workings/03-model-dcf.ps1). It uses `[decimal]` throughout, begins with a successful `2 + 3 = 5` check, and constructs every discount factor by repeated multiplication.

## Outcome schedules

Lilly reports one operating segment. “Cardiometabolic,” “Oncology,” “Immunology,” “Neuroscience,” and “Other” below are disclosed product-area revenue groupings, not GAAP reportable segments. Costs are therefore modeled at company level rather than allocated using unsupported segment margins.

Normalized operating income includes SBC as compensation expense but excludes acquired IPR&D and special charges. Cash acquisitions and acquired IPR&D are instead deducted as “other reinvestment,” preventing the same transaction from being charged both to earnings and cash flow.

### W1 — Platform compounds

The middle case assumes injectable, oral, and next-generation incretins broaden the franchise; manufacturing executes; and non-incretin products grow. Cardiometabolic growth slows as access-driven volume, lower realized prices, and patent maturation offset innovation.

#### Revenue

| Period | Cardiometabolic | Oncology | Immunology | Neuroscience | Other | Total |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 85,722.5 | 11,100.1 | 6,252.1 | 2,026.1 | 747.7 | 105,848.4 |
| 2 | 99,438.1 | 12,210.1 | 7,002.3 | 2,390.8 | 762.6 | 121,803.9 |
| 3 | 113,359.4 | 13,309.0 | 7,702.5 | 2,749.4 | 777.9 | 137,898.3 |
| 4 | 126,962.6 | 14,373.7 | 8,395.8 | 3,079.3 | 793.5 | 153,604.9 |
| 5 | 139,658.8 | 15,379.9 | 9,067.4 | 3,387.3 | 809.3 | 168,302.7 |
| 6 | 150,831.5 | 16,302.7 | 9,702.1 | 3,658.3 | 825.5 | 181,320.1 |
| 7 | 160,635.6 | 17,117.8 | 10,284.3 | 3,877.8 | 842.0 | 192,757.4 |
| 8 | 168,667.3 | 17,888.1 | 10,798.5 | 4,071.6 | 858.9 | 202,284.5 |
| 9 | 175,414.0 | 18,603.7 | 11,284.4 | 4,254.9 | 876.0 | 210,433.0 |
| 10 | 181,553.5 | 19,254.8 | 11,735.8 | 4,425.1 | 893.6 | 217,862.7 |

#### Income and owner cash flow

| P | Operating margin | Operating income | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 51.5% | 54,511.9 | 2,475.2 | 10,927.7 | 41,109.1 | 3,175.5 | 13,760.3 | 2,095.2 | 6,350.9 | 10,835.2 | 32,913.3 |
| 2 | 52.0% | 63,338.0 | 3,016.9 | 12,667.4 | 47,653.7 | 4,263.1 | 14,616.5 | 1,494.4 | 7,308.2 | 10,906.4 | 39,404.1 |
| 3 | 52.5% | 72,396.6 | 3,562.2 | 14,455.2 | 54,379.2 | 5,515.9 | 13,789.8 | 1,196.1 | 7,584.4 | 9,709.9 | 47,034.6 |
| 4 | 53.0% | 81,410.6 | 4,047.7 | 16,246.2 | 61,116.7 | 6,912.2 | 13,056.4 | 819.9 | 7,680.2 | 8,337.7 | 54,810.0 |
| 5 | 53.0% | 89,200.5 | 4,464.6 | 17,794.5 | 66,941.3 | 8,415.1 | 11,781.2 | 374.7 | 7,573.6 | 6,441.8 | 62,068.7 |
| 6 | 52.5% | 95,193.1 | 4,786.7 | 18,985.3 | 71,421.0 | 9,066.0 | 10,879.2 | 785.7 | 7,252.8 | 5,609.0 | 67,178.4 |
| 7 | 52.0% | 100,233.9 | 5,067.1 | 19,985.0 | 75,181.7 | 9,252.4 | 10,023.4 | 465.9 | 6,746.5 | 4,545.3 | 71,743.6 |
| 8 | 51.0% | 103,165.1 | 5,294.4 | 20,552.8 | 77,317.8 | 9,102.8 | 9,709.7 | 1,143.2 | 6,068.5 | 4,451.5 | 73,950.7 |
| 9 | 50.0% | 105,216.5 | 5,517.0 | 20,936.9 | 78,762.6 | 8,838.2 | 9,469.5 | 977.8 | 6,313.0 | 4,510.4 | 75,350.9 |
| 10 | 49.0% | 106,752.7 | 5,742.5 | 21,212.1 | 79,798.1 | 8,714.5 | 9,803.8 | 891.6 | 6,535.9 | 4,849.0 | 76,130.3 |

#### Operating balance sheet

“Owner capital” is the non-debt financing claim needed to balance operating assets, not forecast GAAP retained earnings.

| P | Operating assets | Operating liabilities | Debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|
| 1 | 174,779.5 | 68,801.5 | 60,338.2 | 45,639.8 | 0.0 |
| 2 | 200,652.5 | 75,518.4 | 71,244.6 | 53,889.4 | 0.0 |
| 3 | 224,927.4 | 82,739.0 | 80,954.5 | 61,234.0 | 0.0 |
| 4 | 245,923.6 | 89,090.8 | 89,292.2 | 67,540.6 | 0.0 |
| 5 | 262,396.7 | 94,249.5 | 95,734.0 | 72,413.2 | 0.0 |
| 6 | 275,911.7 | 97,912.9 | 101,343.0 | 76,655.9 | 0.0 |
| 7 | 286,216.1 | 100,233.9 | 105,888.3 | 80,093.9 | 0.0 |
| 8 | 294,943.1 | 101,142.2 | 110,339.8 | 83,461.1 | 0.0 |
| 9 | 306,939.5 | 105,216.5 | 114,850.2 | 86,872.8 | 0.0 |
| 10 | 319,171.1 | 108,931.4 | 119,699.2 | 90,540.5 | 0.0 |

Period 11 has net income of **82,136.6**, NOPAT of **86,864.7**, net investment of **14,477.5**, and owner cash flow of **75,901.8**. Terminal value is **1,212,489.1**. The present values are **357,372.1** for periods 1–10 and **500,110.4** for the terminal value. Unfloored and floored equity are both **857,482.5**, or **$959.15 per share**.

### W2 — Regulated volume

Demand continues to grow, but public and private buyers capture more of the economic surplus. Lower realized prices raise COGS as a share of net revenue and require continuing access, evidence, and commercial spending.

#### Revenue

| P | Cardiometabolic | Oncology | Immunology | Neuroscience | Other | Total |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 81,741.2 | 10,916.9 | 6,052.3 | 1,948.9 | 747.7 | 101,407.0 |
| 2 | 89,915.3 | 11,790.3 | 6,597.0 | 2,182.7 | 755.2 | 111,240.5 |
| 3 | 97,108.6 | 12,615.6 | 7,124.8 | 2,401.0 | 762.7 | 120,012.7 |
| 4 | 102,935.1 | 13,372.5 | 7,623.5 | 2,593.1 | 770.3 | 127,294.5 |
| 5 | 108,081.8 | 14,041.1 | 8,080.9 | 2,748.7 | 778.0 | 133,730.6 |
| 6 | 112,405.1 | 14,602.8 | 8,484.9 | 2,886.1 | 785.8 | 139,164.8 |
| 7 | 115,777.3 | 15,113.9 | 8,824.3 | 3,001.6 | 793.7 | 143,510.8 |
| 8 | 118,671.7 | 15,567.3 | 9,133.2 | 3,106.6 | 801.6 | 147,280.4 |
| 9 | 121,638.5 | 16,034.3 | 9,407.2 | 3,199.8 | 809.6 | 151,089.5 |
| 10 | 124,679.5 | 16,515.4 | 9,689.4 | 3,295.8 | 817.7 | 154,997.8 |

#### Income and owner cash flow

| P | Op. margin | Operating income | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 49.0% | 49,689.4 | 2,722.7 | 9,863.0 | 37,103.7 | 3,042.2 | 12,168.8 | 1,340.2 | 5,577.4 | 9,134.7 | 30,194.2 |
| 2 | 47.0% | 52,283.0 | 3,225.1 | 10,302.2 | 38,755.8 | 3,893.4 | 11,124.1 | 1,115.5 | 5,562.0 | 7,918.6 | 32,766.2 |
| 3 | 45.0% | 54,005.7 | 3,660.6 | 10,572.5 | 39,772.6 | 4,800.5 | 9,601.0 | 847.3 | 5,400.6 | 6,290.4 | 35,014.6 |
| 4 | 43.0% | 54,736.7 | 4,006.6 | 10,653.3 | 40,076.8 | 5,728.3 | 8,274.1 | 528.6 | 5,091.8 | 4,649.5 | 36,559.9 |
| 5 | 41.0% | 54,829.6 | 4,262.3 | 10,619.1 | 39,948.1 | 6,285.3 | 7,355.2 | 328.9 | 4,680.6 | 3,461.3 | 37,330.0 |
| 6 | 39.0% | 54,274.3 | 4,452.7 | 10,462.5 | 39,359.1 | 6,262.4 | 6,958.2 | 119.3 | 4,174.9 | 2,841.1 | 37,210.1 |
| 7 | 37.0% | 53,099.0 | 4,608.9 | 10,182.9 | 38,307.2 | 6,171.0 | 6,458.0 | (87.4) | 4,305.3 | 2,564.9 | 36,367.1 |
| 8 | 36.0% | 53,021.0 | 4,750.0 | 10,136.9 | 38,134.1 | 6,185.8 | 6,185.8 | 527.8 | 4,418.4 | 2,816.1 | 36,004.0 |
| 9 | 35.0% | 52,881.3 | 4,904.9 | 10,075.1 | 37,901.4 | 6,043.6 | 6,043.6 | 533.3 | 4,532.7 | 2,884.3 | 35,719.7 |
| 10 | 34.0% | 52,699.2 | 5,063.5 | 10,003.5 | 37,632.2 | 6,199.9 | 6,199.9 | 547.2 | 4,649.9 | 2,958.9 | 35,394.1 |

#### Operating balance sheet

| P | Operating assets | Operating liabilities | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|
| 1 | 170,934.0 | 67,942.7 | 58,637.7 | 44,353.6 | 0.0 |
| 2 | 191,430.6 | 74,531.1 | 66,556.3 | 50,343.2 | 0.0 |
| 3 | 207,156.2 | 79,208.3 | 72,846.6 | 55,101.2 | 0.0 |
| 4 | 218,855.6 | 82,741.5 | 77,496.1 | 58,618.1 | 0.0 |
| 5 | 227,781.1 | 85,587.6 | 80,957.4 | 61,236.2 | 0.0 |
| 6 | 234,857.4 | 87,673.8 | 83,798.4 | 63,385.2 | 0.0 |
| 7 | 240,665.2 | 88,976.7 | 86,363.3 | 65,325.2 | 0.0 |
| 8 | 246,475.8 | 89,841.1 | 89,179.4 | 67,455.3 | 0.0 |
| 9 | 252,354.3 | 90,653.7 | 92,063.7 | 69,637.0 | 0.0 |
| 10 | 259,896.4 | 92,998.7 | 95,022.6 | 71,875.1 | 0.0 |

Period-11 net income is **38,544.5**, NOPAT **42,673.2**, net investment **11,520.8**, and owner cash flow **33,583.0**. Terminal value is **496,789.7**. Explicit-period and terminal present values are **221,418.5** and **204,908.8**. Equity is **426,327.3**, or **$476.88 per share**, floored and unfloored.

### W3 — Competitive turnover

A rival clinical or convenience standard takes cardiometabolic starts and switching. Lilly’s other therapeutic areas continue growing, and the cardiometabolic franchise stabilizes after a multiyear contraction, but the strategic and know-how moats do not recover.

#### Revenue

| P | Cardiometabolic | Oncology | Immunology | Neuroscience | Other | Total |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 80,414.1 | 10,916.9 | 6,052.3 | 1,948.9 | 747.7 | 100,079.9 |
| 2 | 83,630.7 | 11,790.3 | 6,597.0 | 2,182.7 | 755.2 | 104,955.9 |
| 3 | 79,449.2 | 12,615.6 | 7,124.8 | 2,401.0 | 762.7 | 102,353.2 |
| 4 | 73,093.2 | 13,372.5 | 7,623.5 | 2,593.1 | 770.3 | 97,452.7 |
| 5 | 69,438.6 | 14,041.1 | 8,080.9 | 2,748.7 | 778.0 | 95,087.3 |
| 6 | 68,049.8 | 14,602.8 | 8,484.9 | 2,886.1 | 785.8 | 94,809.5 |
| 7 | 68,049.8 | 15,113.9 | 8,824.3 | 3,001.6 | 793.7 | 95,783.3 |
| 8 | 68,730.3 | 15,567.3 | 9,133.2 | 3,106.6 | 801.6 | 97,339.0 |
| 9 | 70,104.9 | 16,034.3 | 9,407.2 | 3,199.8 | 809.6 | 99,555.9 |
| 10 | 71,857.5 | 16,515.4 | 9,689.4 | 3,295.8 | 817.7 | 102,175.8 |

#### Income and owner cash flow

| P | Op. margin | Operating income | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 49.0% | 49,039.2 | 2,970.2 | 9,674.5 | 36,394.5 | 3,002.4 | 11,008.8 | 1,114.6 | 6,004.8 | 8,611.8 | 29,880.5 |
| 2 | 45.0% | 47,230.1 | 3,486.9 | 9,186.1 | 34,557.2 | 3,673.5 | 9,446.0 | 828.9 | 7,346.9 | 7,941.5 | 28,550.2 |
| 3 | 39.0% | 39,917.8 | 3,963.4 | 7,550.4 | 28,404.0 | 4,094.1 | 7,164.7 | (1,466.0) | 8,188.3 | 5,575.5 | 24,186.6 |
| 4 | 33.0% | 32,159.4 | 4,297.9 | 5,850.9 | 22,010.6 | 4,385.4 | 4,872.6 | (1,758.6) | 7,796.2 | 3,714.9 | 19,200.6 |
| 5 | 30.0% | 28,526.2 | 4,520.8 | 5,041.1 | 18,964.3 | 4,564.2 | 3,803.5 | (1,305.7) | 6,656.1 | 2,613.2 | 16,987.7 |
| 6 | 31.0% | 29,390.9 | 4,677.6 | 5,189.8 | 19,523.5 | 4,550.9 | 3,792.4 | (38.9) | 5,688.6 | 2,784.8 | 17,417.1 |
| 7 | 32.0% | 30,650.6 | 4,844.7 | 5,419.3 | 20,386.7 | 4,310.2 | 3,831.3 | 136.3 | 4,789.2 | 2,531.6 | 18,471.8 |
| 8 | 33.0% | 32,121.9 | 4,996.6 | 5,696.3 | 21,429.0 | 4,088.2 | 3,893.6 | 217.8 | 3,893.6 | 2,230.0 | 19,742.3 |
| 9 | 34.0% | 33,849.0 | 5,130.4 | 6,030.9 | 22,687.7 | 3,982.2 | 3,982.2 | 310.4 | 3,484.5 | 2,160.6 | 21,053.5 |
| 10 | 35.0% | 35,761.5 | 5,260.0 | 6,405.3 | 24,096.2 | 4,087.0 | 4,087.0 | 366.8 | 3,065.3 | 1,954.0 | 22,618.2 |

#### Operating balance sheet

| P | Operating assets | Operating liabilities | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|
| 1 | 167,124.8 | 65,051.9 | 58,114.8 | 43,958.1 | 0.0 |
| 2 | 182,143.5 | 66,122.2 | 66,056.3 | 49,965.0 | 0.0 |
| 3 | 188,249.6 | 62,435.5 | 71,631.8 | 54,182.3 | 0.0 |
| 4 | 189,836.1 | 57,497.1 | 75,346.7 | 56,992.3 | 0.0 |
| 5 | 191,128.5 | 54,199.8 | 77,959.9 | 58,968.9 | 0.0 |
| 6 | 193,965.1 | 52,145.2 | 80,744.6 | 61,075.3 | 0.0 |
| 7 | 197,031.6 | 50,765.1 | 83,276.3 | 62,990.2 | 0.0 |
| 8 | 199,826.1 | 49,642.9 | 85,506.2 | 64,676.9 | 0.0 |
| 9 | 203,755.9 | 49,777.9 | 87,666.8 | 66,311.2 | 0.0 |
| 10 | 208,498.0 | 51,087.9 | 89,620.8 | 67,789.2 | 0.0 |

Period-11 net income is **24,709.9**, NOPAT **28,957.9**, net investment **7,818.0**, and owner cash flow **21,343.0**. Terminal value is **315,725.2**. Explicit-period and terminal present values are **142,904.3** and **130,225.9**. Equity is **273,130.2**, or **$305.51 per share**.

### W4 — Patent breach

The model places the main generic shock in periods 3–5. Cardiometabolic net revenue falls despite retained demand because generic economics displace branded rent. Replacement products eventually stabilize the business, but no post-period-10 moat is credited.

#### Revenue

| P | Cardiometabolic | Oncology | Immunology | Neuroscience | Other | Total |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 81,741.2 | 10,916.9 | 6,052.3 | 1,948.9 | 747.7 | 101,407.0 |
| 2 | 88,280.5 | 11,790.3 | 6,597.0 | 2,182.7 | 755.2 | 109,605.7 |
| 3 | 70,624.4 | 12,615.6 | 7,124.8 | 2,401.0 | 762.7 | 93,528.5 |
| 4 | 60,030.8 | 13,372.5 | 7,623.5 | 2,593.1 | 770.3 | 84,390.2 |
| 5 | 55,228.3 | 14,041.1 | 8,080.9 | 2,748.7 | 778.0 | 80,877.1 |
| 6 | 55,228.3 | 14,602.8 | 8,484.9 | 2,886.1 | 785.8 | 81,988.0 |
| 7 | 56,332.9 | 15,113.9 | 8,824.3 | 3,001.6 | 793.7 | 84,066.3 |
| 8 | 57,741.2 | 15,567.3 | 9,133.2 | 3,106.6 | 801.6 | 86,349.9 |
| 9 | 59,184.7 | 16,034.3 | 9,407.2 | 3,199.8 | 809.6 | 88,635.7 |
| 10 | 60,664.3 | 16,515.4 | 9,689.4 | 3,295.8 | 817.7 | 90,982.6 |

#### Income and owner cash flow

| P | Op. margin | Operating income | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 49.0% | 49,689.4 | 2,970.2 | 9,811.0 | 36,908.2 | 3,042.2 | 10,140.7 | 1,340.2 | 6,084.4 | 8,268.7 | 30,653.8 |
| 2 | 47.0% | 51,514.7 | 3,466.3 | 10,090.2 | 37,958.2 | 3,836.2 | 8,768.5 | 1,393.8 | 7,672.4 | 7,970.0 | 31,929.7 |
| 3 | 37.0% | 34,605.5 | 3,944.5 | 6,438.8 | 24,222.2 | 3,741.1 | 5,611.7 | (4,603.7) | 7,482.3 | 2,703.9 | 22,177.0 |
| 4 | 31.0% | 26,161.0 | 4,106.7 | 4,631.4 | 17,422.8 | 3,797.6 | 3,797.6 | (2,214.6) | 6,751.2 | 2,582.9 | 15,469.2 |
| 5 | 28.0% | 22,645.6 | 4,261.7 | 3,860.6 | 14,523.3 | 3,882.1 | 3,235.1 | (1,300.6) | 5,661.4 | 2,114.4 | 12,923.9 |
| 6 | 29.0% | 23,776.5 | 4,388.6 | 4,071.5 | 15,316.5 | 3,689.5 | 3,279.5 | 144.4 | 4,919.3 | 2,649.6 | 13,312.3 |
| 7 | 30.0% | 25,219.9 | 4,547.5 | 4,341.2 | 16,331.2 | 3,530.8 | 3,362.7 | 270.2 | 4,203.3 | 2,451.2 | 14,477.0 |
| 8 | 31.0% | 26,768.5 | 4,694.6 | 4,635.5 | 17,438.3 | 3,454.0 | 3,454.0 | 296.9 | 3,454.0 | 2,135.5 | 15,823.0 |
| 9 | 32.0% | 28,363.4 | 4,822.8 | 4,943.5 | 18,597.1 | 3,545.4 | 3,545.4 | 297.1 | 3,102.2 | 1,935.4 | 17,133.2 |
| 10 | 33.0% | 30,024.3 | 4,938.9 | 5,267.9 | 19,817.5 | 3,639.3 | 3,639.3 | 305.1 | 2,729.5 | 1,727.7 | 18,510.6 |

#### Operating balance sheet

| P | Operating assets | Operating liabilities | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|
| 1 | 167,384.7 | 65,914.5 | 57,771.7 | 43,698.5 | 0.0 |
| 2 | 184,520.2 | 69,051.6 | 65,741.6 | 49,727.0 | 0.0 |
| 3 | 177,270.2 | 57,052.4 | 68,445.5 | 51,772.2 | 0.0 |
| 4 | 174,544.6 | 49,790.2 | 71,028.4 | 53,725.9 | 0.0 |
| 5 | 174,568.0 | 46,099.9 | 73,142.8 | 55,325.3 | 0.0 |
| 6 | 178,215.3 | 45,093.4 | 75,792.4 | 57,329.4 | 0.0 |
| 7 | 181,982.4 | 44,555.2 | 78,243.7 | 59,183.5 | 0.0 |
| 8 | 185,216.6 | 44,038.5 | 80,379.2 | 60,798.9 | 0.0 |
| 9 | 188,895.3 | 44,317.8 | 82,314.7 | 62,262.8 | 0.0 |
| 10 | 193,103.4 | 45,491.3 | 84,042.4 | 63,569.7 | 0.0 |

Period-11 net income is **20,328.5**, NOPAT **24,312.2**, net investment **6,563.8**, and owner cash flow **17,501.8**. Terminal value is **258,902.9**. Explicit-period and terminal present values are **129,721.2** and **106,788.6**. Equity is **236,509.9**, or **$264.55 per share**.

### W5 — Capacity misfire

Supply qualification, utilization, or quality problems constrain cardiometabolic revenue and cause remediation, duplicated supply, and initially high capital spending. The business remains a going concern and gradually recovers without a durable manufacturing moat.

#### Revenue

| P | Cardiometabolic | Oncology | Immunology | Neuroscience | Other | Total |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 79,087.0 | 10,916.9 | 6,052.3 | 1,948.9 | 747.7 | 98,752.8 |
| 2 | 79,087.0 | 11,790.3 | 6,597.0 | 2,182.7 | 755.2 | 100,412.2 |
| 3 | 75,132.7 | 12,615.6 | 7,124.8 | 2,401.0 | 762.7 | 98,036.8 |
| 4 | 73,630.0 | 13,372.5 | 7,623.5 | 2,593.1 | 770.3 | 97,989.5 |
| 5 | 75,102.6 | 14,041.1 | 8,080.9 | 2,748.7 | 778.0 | 100,751.4 |
| 6 | 77,355.7 | 14,602.8 | 8,484.9 | 2,886.1 | 785.8 | 104,115.4 |
| 7 | 79,676.4 | 15,113.9 | 8,824.3 | 3,001.6 | 793.7 | 107,409.9 |
| 8 | 82,066.7 | 15,567.3 | 9,133.2 | 3,106.6 | 801.6 | 110,675.4 |
| 9 | 84,118.4 | 16,034.3 | 9,407.2 | 3,199.8 | 809.6 | 113,569.3 |
| 10 | 86,221.3 | 16,515.4 | 9,689.4 | 3,295.8 | 817.7 | 116,539.6 |

#### Income and owner cash flow

| P | Op. margin | Operating income | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 45.0% | 44,438.8 | 3,217.7 | 8,656.4 | 32,564.6 | 2,962.6 | 14,812.9 | 2,864.0 | 4,937.6 | 11,188.8 | 24,101.4 |
| 2 | 39.0% | 39,160.8 | 3,945.0 | 7,395.3 | 27,820.5 | 4,016.5 | 14,057.7 | 2,323.5 | 6,024.7 | 10,470.0 | 19,901.0 |
| 3 | 33.0% | 32,352.1 | 4,625.5 | 5,822.6 | 21,904.0 | 4,901.8 | 11,764.4 | 481.5 | 5,882.2 | 7,530.3 | 16,208.1 |
| 4 | 30.0% | 29,396.8 | 5,115.0 | 5,099.2 | 19,182.7 | 5,879.4 | 9,798.9 | (1,970.2) | 4,899.5 | 3,899.4 | 16,233.2 |
| 5 | 31.0% | 31,232.9 | 5,368.4 | 5,431.5 | 20,432.9 | 6,045.1 | 8,060.1 | (1,462.6) | 4,030.1 | 2,609.0 | 18,459.5 |
| 6 | 32.0% | 33,316.9 | 5,538.0 | 5,833.6 | 21,945.3 | 5,726.3 | 6,246.9 | (1,476.8) | 3,644.0 | 1,530.3 | 20,787.8 |
| 7 | 33.0% | 35,445.3 | 5,637.5 | 6,259.6 | 23,548.1 | 5,370.5 | 5,370.5 | (547.0) | 3,222.3 | 1,523.2 | 22,396.0 |
| 8 | 34.0% | 37,629.6 | 5,736.5 | 6,697.6 | 25,195.6 | 4,980.4 | 4,980.4 | 489.8 | 3,320.3 | 2,169.3 | 23,554.7 |
| 9 | 35.0% | 39,749.3 | 5,877.5 | 7,113.1 | 26,758.7 | 4,769.9 | 4,542.8 | 434.1 | 3,407.1 | 2,057.6 | 25,202.3 |
| 10 | 36.0% | 41,954.3 | 6,011.3 | 7,548.0 | 28,395.0 | 4,661.6 | 4,661.6 | 445.5 | 3,496.2 | 2,244.2 | 26,697.5 |

#### Operating balance sheet

| P | Operating assets | Operating liabilities | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|
| 1 | 175,726.1 | 69,127.0 | 60,691.8 | 45,907.3 | 0.0 |
| 2 | 197,285.4 | 72,296.8 | 71,161.8 | 53,826.8 | 0.0 |
| 3 | 208,801.4 | 70,586.5 | 78,692.1 | 59,522.8 | 0.0 |
| 4 | 213,656.4 | 68,592.6 | 82,591.5 | 62,472.2 | 0.0 |
| 5 | 216,142.1 | 66,495.9 | 85,200.5 | 64,445.7 | 0.0 |
| 6 | 216,885.6 | 64,551.5 | 86,730.8 | 65,603.2 | 0.0 |
| 7 | 217,307.1 | 62,297.7 | 88,254.0 | 66,755.3 | 0.0 |
| 8 | 219,690.9 | 60,871.5 | 90,423.3 | 68,396.2 | 0.0 |
| 9 | 224,896.6 | 62,463.1 | 92,480.9 | 69,952.6 | 0.0 |
| 10 | 230,472.0 | 64,096.8 | 94,725.1 | 71,650.1 | 0.0 |

Period-11 net income is **29,108.3**, NOPAT **33,972.5**, net investment **9,171.8**, and owner cash flow **25,158.4**. Terminal value is **372,166.4**. Explicit-period and terminal present values are **132,637.7** and **153,505.9**. Equity is **286,143.6**, or **$320.07 per share**.

### W6 — Safety restriction

The restriction begins affecting use in period 1 and causes its largest patient and margin effects in periods 2–4. Non-incretin products keep growing, and Lilly remains a going concern, but the affected franchise never recovers its former scale or moat.

#### Revenue

| P | Cardiometabolic | Oncology | Immunology | Neuroscience | Other | Total |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 73,778.7 | 10,916.9 | 6,052.3 | 1,948.9 | 747.7 | 93,444.5 |
| 2 | 55,334.0 | 11,790.3 | 6,657.5 | 2,221.7 | 755.2 | 76,758.7 |
| 3 | 44,267.2 | 12,615.6 | 7,323.3 | 2,488.3 | 762.7 | 67,457.1 |
| 4 | 39,840.5 | 13,372.5 | 7,982.4 | 2,737.2 | 770.3 | 64,702.9 |
| 5 | 39,043.7 | 14,041.1 | 8,621.0 | 2,956.1 | 778.0 | 65,440.0 |
| 6 | 39,043.7 | 14,602.8 | 9,224.4 | 3,133.5 | 785.8 | 66,790.2 |
| 7 | 39,434.1 | 15,113.9 | 9,777.9 | 3,290.2 | 793.7 | 68,409.8 |
| 8 | 40,222.8 | 15,567.3 | 10,266.8 | 3,421.8 | 801.6 | 70,280.3 |
| 9 | 41,027.3 | 16,034.3 | 10,677.5 | 3,524.4 | 809.6 | 72,073.1 |
| 10 | 42,052.9 | 16,515.4 | 10,997.8 | 3,630.2 | 817.7 | 74,014.0 |

#### Income and owner cash flow

| P | Op. margin | Operating income | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 40.0% | 37,377.8 | 3,465.2 | 7,121.6 | 26,790.9 | 2,803.3 | 7,475.6 | (947.9) | 4,672.2 | 4,780.5 | 23,174.9 |
| 2 | 22.0% | 16,886.9 | 3,799.8 | 2,748.3 | 10,338.8 | 3,070.3 | 3,837.9 | (4,204.9) | 4,605.5 | 665.1 | 9,835.7 |
| 3 | 15.0% | 10,118.6 | 3,846.4 | 1,317.2 | 4,955.0 | 3,372.9 | 2,023.7 | (2,651.4) | 4,047.4 | 26.7 | 4,934.8 |
| 4 | 18.0% | 11,646.5 | 3,848.3 | 1,637.6 | 6,160.6 | 3,882.2 | 1,941.1 | (330.5) | 3,235.1 | 548.6 | 5,745.7 |
| 5 | 22.0% | 14,396.8 | 3,886.7 | 2,207.1 | 8,303.0 | 3,926.4 | 1,963.2 | 88.4 | 2,617.6 | 422.9 | 7,983.1 |
| 6 | 26.0% | 17,365.5 | 3,916.3 | 2,824.3 | 10,624.8 | 3,673.5 | 2,337.7 | 162.0 | 2,337.7 | 662.7 | 10,123.6 |
| 7 | 29.0% | 19,838.8 | 3,962.7 | 3,334.0 | 12,542.2 | 3,420.5 | 2,736.4 | 194.3 | 2,052.3 | 889.6 | 11,869.3 |
| 8 | 31.0% | 21,786.9 | 4,024.9 | 3,730.0 | 14,031.9 | 3,162.6 | 2,811.2 | 224.5 | 2,108.4 | 1,128.1 | 13,178.6 |
| 9 | 32.0% | 23,063.4 | 4,103.9 | 3,981.5 | 14,978.0 | 3,027.1 | 2,882.9 | 215.1 | 2,162.2 | 1,271.5 | 14,016.3 |
| 10 | 33.0% | 24,424.6 | 4,192.9 | 4,248.7 | 15,983.0 | 2,960.6 | 2,960.6 | 232.9 | 2,220.4 | 1,396.8 | 14,926.5 |

#### Operating balance sheet

| P | Operating assets | Operating liabilities | Debt | Owner capital | Check |
|---:|---:|---:|---:|---:|---:|
| 1 | 160,754.8 | 65,411.1 | 54,283.5 | 41,060.1 | 0.0 |
| 2 | 157,918.8 | 61,406.9 | 54,948.7 | 41,563.2 | 0.0 |
| 3 | 153,897.3 | 57,338.5 | 54,975.4 | 41,583.4 | 0.0 |
| 4 | 149,284.6 | 51,762.3 | 55,524.0 | 41,998.4 | 0.0 |
| 5 | 147,345.1 | 49,080.0 | 55,946.9 | 42,318.3 | 0.0 |
| 6 | 146,182.2 | 46,753.2 | 56,609.6 | 42,819.5 | 0.0 |
| 7 | 145,457.9 | 44,466.3 | 57,499.2 | 43,492.4 | 0.0 |
| 8 | 145,141.2 | 42,168.2 | 58,627.3 | 44,345.7 | 0.0 |
| 9 | 144,846.5 | 39,640.2 | 59,898.8 | 45,307.5 | 0.0 |
| 10 | 148,367.3 | 40,707.7 | 61,295.6 | 46,364.0 | 0.0 |

Period-11 net income is **16,291.7**, NOPAT **19,681.4**, net investment **4,250.8**, and owner cash flow **14,461.1**. Terminal value is **199,188.3**. Explicit-period and terminal present values are **73,690.6** and **82,158.4**. Equity is **155,849.0**, or **$174.33 per share**.

### W7 — Financial restructuring

This outcome is valued from common-shareholder recovery rather than a going-concern DCF.

| Asset class | Book value | Recovery [J] | Recovered |
|---|---:|---:|---:|
| Cash | 4,885.0 | 100% | 4,885.0 |
| Receivables | 25,231.0 | 70% | 17,661.7 |
| Inventory | 18,194.0 | 35% | 6,367.9 |
| Prepaids and other current assets | 16,953.0 | 10% | 1,695.3 |
| Investments | 4,013.0 | 50% | 2,006.5 |
| Goodwill and intangibles | 27,958.0 | 10% | 2,795.8 |
| Deferred-tax assets | 10,955.0 | 0% | 0.0 |
| Property and equipment | 32,188.0 | 45% | 14,484.6 |
| Other noncurrent assets | 7,695.0 | 20% | 1,539.0 |
| **Gross recovery** | **148,072.0** |  | **51,435.8** |

Operating and other non-debt claims are **58,298.0 [S/D]**, restructuring costs are **7,403.6 [J]**, and formal debt is **49,503.0 [S]**. The unfloored common recovery is therefore **negative 63,768.8**, and the floored recovery is **$0 per share**. Recovery-rate evidence is not available for a hypothetical Lilly proceeding; every haircut is a judgment. Even materially higher recoveries would first accrue to operating creditors and debt holders.

## Material assumptions and evidence

### Primary-source register

All sources were retrieved November 26, 2026.

- **M1 — U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).** Exact location: November 25, 2026 row, 10-year column, 4.85%.
- **M2 — Aswath Damodaran, NYU Stern, [Damodaran Online Home Page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).** Exact location: “Equity Risk Premiums,” November 1, 2026 estimate, trailing 12 months with adjusted payout, 4.41%.
- **M3 — SEC/Eli Lilly, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), accession 0000059478-26-000108.** Exact locations: consolidated statements, pp. 5–8; Note 2 product-area revenue, pp. 9–11; Note 4 acquisitions and subsequent events; Note 8 investments and debt, pp. 15–17; Note 9 contingencies; Note 13 segment information; MD&A “Incretin Medicines,” “Results of Operations,” and “Financial Condition and Liquidity.”
- **M4 — SEC/Eli Lilly, [Q3 2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/59478/000005947826000104/q326lillysalesandearningsp.htm).** Exact locations: third-quarter highlights; reported operating-results tables; gross-margin, R&D and MSA discussion; “2026 Financial Guidance”; and guidance footnotes.
- **M5 — SEC/Eli Lilly, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm), accession 0000059478-26-000013.** Exact locations: Item 1 and Item 1A competition, pricing, patent and manufacturing sections; consolidated statements, pp. 57–61; Note 8 investments; Note 10 leases; Note 11 borrowings; Note 12 SBC; Note 15 income taxes, including cash-tax payments, carryforwards and effective-rate reconciliation; and retirement-benefit note.
- **M6 — Novo Nordisk, [Annual Report 2025](https://www.novonordisk.com/content/dam/nncorp/global/en/investors/irmaterial/annual_report/2026/novo-nordisk-annual-report-2025.pdf.html).** Exact location: p. 117, ROIC definition and reconciliation; 2025 ROIC 39.3%.
- **M7 — SEC/Novo Nordisk, [Q3 2026 Form 6-K financial report](https://www.sec.gov/Archives/edgar/data/353278/000162828026069805/caq32026.htm).** Exact locations: commercial and price discussion, pipeline update, and impairment disclosures.
- **M8 — SEC/Amgen, [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/318154/000031815426000153/amgn-20260930earningsrelea.htm).** Exact location: General Medicine pipeline update for MariTide.
- **M9 — CMS, [Medicare GLP-1 Bridge](https://www.cms.gov/medicare/coverage/prescription-drug-coverage/medicare-glp-1-bridge) and [2028 negotiated-price fact sheet](https://www.cms.gov/files/document/fact-sheet-negotiated-prices-ipay-2028.pdf).** Exact locations: Bridge eligibility, duration and cost sharing; negotiated-price rows for Trulicity and Verzenio.
- **M10 — FDA, [November 9, 2026 GLP-1/NAION Drug Safety Communication](https://www.fda.gov/drugs/drug-safety-communications/fda-requires-safety-labeling-changes-glucagon-peptide-1-receptor-agonists-glp-1-ras-due-potential) and [Zepbound prescribing information, revised August 2026](https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/217806Orig1s041correctedlbl.pdf).** Exact locations: safety concern, FDA action and evidence sections; label boxed warning and §§5–6.
- **M11 — Eli Lilly, [Merida Biosciences acquisition announcement](https://investor.lilly.com/node/54871).** Exact location: transaction terms stating up to $2.875 billion cash, inclusive of an undisclosed upfront payment and contingent milestones. Completion is disclosed in M3, Note 4.
- **M12 — Aronne et al., [“Tirzepatide as Compared with Semaglutide for the Treatment of Obesity,” NEJM](https://www.nejm.org/doi/full/10.1056/NEJMoa2416394).** Exact locations: Methods, Results and Conclusions.
- **M13 — Eli Lilly, [TRANSCEND-T2D-2 retatrutide topline release](https://investor.lilly.com/news-releases/news-release-details/lillys-retatrutide-delivered-greater-a1c-reduction-and-more), and NIH, [ClinicalTrials.gov NCT06260722](https://clinicaltrials.gov/study/NCT06260722).** Exact locations: sponsor-reported head-to-head results and registered study design.

### General modeling assumptions

| Assumption | Value and treatment | Outcomes | Evidence/status |
|---|---|---|---|
| Period-1 bridge | 35/92 of forecast Q4 2026 revenue plus 330/365 of calendar 2027 revenue [D]. Calendar 2026 total is the $91.5bn guidance midpoint, allocated by nine-month product-area mix. | W1–W6 | M3 Note 2: nine-month revenue of 53,877 cardiometabolic, 7,437 oncology, 4,055 immunology, 1,254 neuroscience and 546 other. M4 guidance: $91–92bn. |
| Guidance/run-rate adjustment | Q3 annualized revenue was higher than guidance, but Q3 included about $900m of milestone and rebate-estimate benefits. The model uses guidance, not the unadjusted quarterly run rate. | W1–W6 | M4 opening highlights and guidance table [S]. |
| Normalized EBIT | TTM core EBIT is 44,315 [D], or 51.25% of revenue: filed operating income 34,876 plus 8,070 acquired IPR&D and 1,369 special charges. | W1–W6 | M3 statements; research baseline. Cash acquisitions are separately deducted as other reinvestment. |
| SBC | Included in operating expenses and never added back. Ratios are 0.8% in W1/W2; 0.8–1.0% in W3/W4; and 0.9–1.0% in W5/W6 [J]. | W1–W6 | TTM SBC was 698, or 0.81% of revenue [D]; M3 cash-flow statement; M5 Note 12. |
| Other income | Zero. Income from cash and marketable investments is excluded because no excess assets are added; equity-security gains and FX are not forecast. | W1–W6 | [J], consistent with the excess-asset treatment. |
| Tax rate | 21.0% of positive pretax income; no tax benefit on modeled losses. | W1–W6 | U.S. statutory 21.0%; FY2025 effective 19.8%; nine-month 2026 effective 21.0%; 2026 guidance 19–20% [S], M3–M5. The higher normalized rate avoids assuming permanent benefit from credits or jurisdictional timing. |
| Cash taxes and attributes | No separate use of losses or credits. FY2025 cash tax was 10,814 versus 5,091 expense, substantially due to Ireland payments and intercompany-profit timing. Lilly reported $1.4bn of credit carryforwards and $2.9bn of loss/other carryforwards, much of which was reserved. | W1–W6 | M5 Note 15 [S]. Working-capital forecasts, rather than a permanent tax discount, absorb timing. |
| Debt interest | 5.0% W1; 5.5% W2; 6.0% W3/W4; 6.5% W5; 7.0% W6, charged to opening debt each period [J]. | As shown | M3 Note 8: new notes carried 4.15–5.70% coupons; M5 Note 11. Stress paths receive higher refinancing rates. |
| Refinancing | Existing debt is refinanced; scheduled maturities do not cause repayment unless net investment becomes negative. | W1–W6 | Long maturity ladder and $10.1bn facilities, M3 Note 8 and liquidity section. |
| Debt share | `49,503 / 86,947.083333… = 56.93462978%`. Each period borrows `L × net investment`. | W1–W6 | Latest debt and equity from M3 [S]; invested capital [D]. |
| Shares | 894.0m, held constant. Negative owner cash flow, if any, would be an owner contribution discounted at `r`, without new shares. | All | Q3 diluted shares 893.439m, nine-month 894.371m, and guidance about 894m [S], M3/M4; selected denominator [J]. |
| Excess assets | Liquid assets of 6,158 less one month of TTM core cash operating expense of 3,331.083 equal 2,826.917 gross excess [D]. All is reserved against the undisclosed Merida upfront payment; excess added is zero [J]. | All | Cash and investments from M3 Note 8; post-quarter acquisition up to $2.875bn from M11. Operating cash after September 30 and the actual upfront payment are undisclosed. |
| Opening working capital | 15,899, excluding cash and debt [D]. | W1–W6 | M3 balance sheet: receivables, inventory, prepaids and other current assets less AP, employee compensation, rebates and other current liabilities. |
| Operating balance sheet | Minimum operating cash is fixed at 3,331.083. Long-term net operating assets roll by capex minus D&A plus other reinvestment. NWC rolls to the stated revenue ratio. Operating liabilities are separately shown so assets, liabilities, debt and owner capital balance. | W1–W6 | [D/J]. Net invested capital, not the gross-liability presentation ratio, drives cash flow and value. |
| Liability classification | Formal borrowings are financing. Operating leases, pension/retiree obligations, AP, compensation, rebates, tax payables and other operating liabilities are operating. Contingent acquisition consideration is an operating/reinvestment liability rather than debt. | All | M3 balance sheet and Notes 4/8; M5 Notes 10–11 and retirement-benefit note. |
| Lease treatment | Lease ROU assets and liabilities are netted in operating capital; lease cost remains in operating margin. | W1–W6 | M5 Note 10: FY2025 operating lease assets 1,260; liabilities 222 current and 1,140 noncurrent [S]. |
| Pension treatment | Pension and retiree-health obligations are operating employee costs; no separate debt adjustment. | W1–W6 | M5 retirement-benefit note [S]. |
| ROIC | FY2025 normalized ROIC 37.3%; TTM normalized ROIC 46.5% [D]. | Terminal benchmark | Normalized NOPAT divided by invested capital after excess liquidity. Timing of prepaids, acquisitions and rapidly rising capital makes both approximate. |
| Terminal growth | 3.0% W1; 2.5% W2–W5; 2.0% W6 [J]. | As shown | Each period-10 growth rate is within approximately two points of `g`; all `g` values are below `r`. |
| Terminal return `R` | 18.0% W1; 9.26% W2–W6. | As shown | W1 alone retains post-period-10 moats. The 18% judgment is materially below Lilly’s derived historical returns and Novo’s 39.3% 2025 ROIC (M6). |
| Terminal reinvestment | `g/R` is 16.67% of P11 NOPAT in W1, approximately 27.00% in W2–W5, and approximately 21.60% in W6. | W1–W6 | Formula specified by the stage; [D]. |

### Revenue-growth inputs

Each sequence is periods 1–10. Period 1 is calendar-2027 growth used in the stub-year bridge; later entries are period-over-period growth. All are judgments converting the weigh-stage causes into middle-case numbers.

| ID | Product area | Growth sequence |
|---|---|---|
| W1 | Cardiometabolic | 18%, 16%, 14%, 12%, 10%, 8%, 6.5%, 5%, 4%, 3.5% |
| W1 | Oncology | 10%, 10%, 9%, 8%, 7%, 6%, 5%, 4.5%, 4%, 3.5% |
| W1 | Immunology | 14%, 12%, 10%, 9%, 8%, 7%, 6%, 5%, 4.5%, 4% |
| W1 | Neuroscience | 20%, 18%, 15%, 12%, 10%, 8%, 6%, 5%, 4.5%, 4% |
| W1 | Other | 0%, then 2% annually |
| W2 | Cardiometabolic | 12%, 10%, 8%, 6%, 5%, 4%, 3%, 2.5%, 2.5%, 2.5% |
| W2 | Oncology | 8%, 8%, 7%, 6%, 5%, 4%, 3.5%, 3%, 3%, 3% |
| W2 | Immunology | 10%, 9%, 8%, 7%, 6%, 5%, 4%, 3.5%, 3%, 3% |
| W2 | Neuroscience | 15%, 12%, 10%, 8%, 6%, 5%, 4%, 3.5%, 3%, 3% |
| W2 | Other | 0%, then 1% annually |
| W3 | Cardiometabolic | 10%, 4%, (5%), (8%), (5%), (2%), 0%, 1%, 2%, 2.5% |
| W4 | Cardiometabolic | 12%, 8%, (20%), (15%), (8%), 0%, 2%, 2.5%, 2.5%, 2.5% |
| W5 | Cardiometabolic | 8%, 0%, (5%), (2%), 2%, 3%, 3%, 3%, 2.5%, 2.5% |
| W6 | Cardiometabolic | 0%, (25%), (20%), (10%), (2%), 0%, 1%, 2%, 2%, 2.5% |
| W3–W5 | Other product areas | Same as W2 |
| W6 | Oncology | 8%, 8%, 7%, 6%, 5%, 4%, 3.5%, 3%, 3%, 3% |
| W6 | Immunology | 10%, 10%, 10%, 9%, 8%, 7%, 6%, 5%, 4%, 3% |
| W6 | Neuroscience | 15%, 14%, 12%, 10%, 8%, 6%, 5%, 4%, 3%, 3% |
| W6 | Other | 0%, then 1% annually |

Evidence for W1 is Lilly’s current volume-led growth, peer-reviewed tirzepatide differentiation, expanded access and positive retatrutide evidence (M3, M4, M9, M12 and M13). W2 reflects lower realized prices and buyer bargaining already documented by Lilly, Novo and CMS (M3, M7 and M9). W3 is supported as a mechanism by Novo’s oral and combination programs and Amgen’s long-interval program, but the size and timing are judgments (M7–M8). W4 translates active patent challenges into an assumed period-3 shock; no adverse judgment currently establishes that timing. W5 translates Lilly’s disclosed qualification and supplier risks into a persistent interruption, while W6 translates the FDA safety mechanism into a much more severe restriction than is currently observed (M5 and M10).

### Cost and margin inputs

Operating margin equals one minus COGS, R&D, and MSA. SBC remains within these expenses. The latest anchors are Q3 2026 gross margin of 83.9%, R&D of 17% of revenue, and MSA of approximately 12.8%; 2026 guidance performance margin is 52.0–52.5% (M4). TTM core margin was 51.25% [D].

| ID | Operating-margin sequence | COGS sequence | R&D sequence | MSA sequence, derived |
|---|---|---|---|---|
| W1 | 51.5, 52, 52.5, 53, 53, 52.5, 52, 51, 50, 49% | 16, 15.8, 15.5, 15.2, 15, 15.5, 16, 16.5, 17, 17.5% | 18% each period | 14.5, 14.2, 14, 13.8, 14, 14, 14, 14.5, 15, 15.5% |
| W2 | 49, 47, 45, 43, 41, 39, 37, 36, 35, 34% | 17, 18, 19, 20, 21, 22, 23, 23.5, 24, 24.5% | 18, 18.5, then 19% | 16, 16.5, 17, 18, 19, 20, 21, 21.5, 22, 22.5% |
| W3 | 49, 45, 39, 33, 30, 31, 32, 33, 34, 35% | 17, 18, 20, 22, 23, 22.5, 22, 21.5, 21, 20.5% | 18, 19, 20, 21, 21, 20.5, 20, 19.5, 19, 19% | 16, 18, 21, 24, 26, 26, 26, 26, 26, 25.5% |
| W4 | 49, 47, 37, 31, 28, 29, 30, 31, 32, 33% | 17, 18, 25, 30, 32, 31, 30, 29, 28, 27% | 18, 19, 20, 21, 21, 20.5, 20, 19.5, 19, 19% | 16, 16, 18, 18, 19, 19.5, 20, 20.5, 21, 21% |
| W5 | 45, 39, 33, 30, 31, 32, 33, 34, 35, 36% | 20, 25, 30, 32, 30, 28, 26, 24, 23, 22% | 18, then 19% | 17, 17, 18, 19, 20, 21, 22, 23, 23, 23% |
| W6 | 40, 22, 15, 18, 22, 26, 29, 31, 32, 33% | 20, 28, 35, 35, 32, 29, 27, 25, 24, 23% | 19, 22, 24, 23, 22, 21, 20, 19, 19, 19% | 21, 28, 26, 24, 24, 24, 24, 25, 25, 25% |

W1’s early margin expansion rests on mix, manufacturing scale and slower MSA growth, while the later decline allows lower realized prices, portfolio renewal costs and eventual loss of tirzepatide scarcity economics. W2 gives buyers most of the price-volume surplus. W3 and W4 include negative mix and underused commercial/manufacturing infrastructure. W5 includes remediation, idle assets and duplicated supply. W6 includes pharmacovigilance, litigation, affected fixed capacity and portfolio-pivot spending. Exact cost allocations are judgments because Lilly does not disclose product contribution margins.

### Reinvestment inputs

Sequences are percentages of revenue except working capital, which is the targeted ending NWC/revenue ratio. Historical anchors were: TTM D&A 2.5%, capex 12.7%, WC investment 6.4% and cash acquisition/IPR&D reinvestment 21.7%; FY2025 3.1%, 12.0%, 12.4% and 5.6%; FY2024 3.9%, 11.2%, 12.0% and 9.5%; and FY2023 4.5%, 10.1%, 9.0% and 14.6% [D from M3/M5].

| ID | D&A sequence | Capex sequence | Ending NWC/revenue | Other-reinvestment sequence |
|---|---|---|---|---|
| W1 | 3, 3.5, 4, 4.5, 5, 5, 4.8, 4.5, 4.2, 4% | 13, 12, 10, 8.5, 7, 6, 5.2, 4.8, 4.5, 4.5% | 17, 16, 15, 14, 13, 12.5, then 12% | 6, 6, 5.5, 5, 4.5, 4, 3.5, then 3% |
| W2 | 3, 3.5, 4, 4.5, 4.7, 4.5, 4.3, 4.2, 4, 4% | 12, 10, 8, 6.5, 5.5, 5, 4.5, 4.2, 4, 4% | 17, 16.5, 16, 15.5, 15, 14.5, then 14% | 5.5, 5, 4.5, 4, 3.5, then 3% |
| W3 | 3, 3.5, 4, 4.5, 4.8, 4.8, 4.5, 4.2, 4, 4% | 11, 9, 7, 5, then 4% | 17, 17, 16, 15, then 14% | 6, 7, 8, 8, 7, 6, 5, 4, 3.5, 3% |
| W4 | 3, 3.5, 4, 4.5, 4.8, 4.5, 4.2, then 4% | 10, 8, 6, 4.5, then 4% | 17, 17, 15, 14, then 13% | 6, 7, 8, 8, 7, 6, 5, 4, 3.5, 3% |
| W5 | 3, 4, 5, 6, 6, 5.5, 5, 4.5, 4.2, 4% | 15, 14, 12, 10, 8, 6, 5, 4.5, 4, 4% | 19, 21, 22, 20, 18, 16, then 15% | 5, 6, 6, 5, 4, 3.5, then 3% |
| W6 | 3, 4, 5, 6, 6, 5.5, 5, 4.5, 4.2, 4% | 8, 5, 3, 3, 3, 3.5, then 4% | 16, 14, then 12% | 5, 6, 6, 5, 4, 3.5, then 3% |

The negative working-capital investments in some stress periods are releases from falling revenue and the unusually high September 2026 balance, not assumed disposal proceeds. Other reinvestment remains substantial in every path because Lilly’s history shows recurring licensing and acquisition cash outlays. There is no public basis to identify which future deals succeed.

### Operating-liability presentation ratios

These ratios make the gross operating balance sheet visible but do not alter owner cash flow, which depends on net working capital and long-term net assets.

| ID | Operating liabilities/revenue, periods 1–10 |
|---|---|
| W1 | 65, 62, 60, 58, 56, 54, 52, 50, 50, 50% |
| W2 | 67, 67, 66, 65, 64, 63, 62, 61, 60, 60% |
| W3/W4 | 65, 63, 61, 59, 57, 55, 53, 51, 50, 50% |
| W5 | 70, 72, 72, 70, 66, 62, 58, 55, 55, 55% |
| W6 | 70, 80, 85, 80, 75, 70, 65, 60, 55, 55% |

### Sensitivity construction and limitations

- Rate sensitivities change the discount rate by exactly 100 basis points. In W1, `R` changes by the same amount, preserving its spread over `r`; in W2–W6, `R` remains equal to the changed `r`.
- “Without new borrowing” sets all forecast and terminal net borrowing to zero while refinancing opening debt and charging outcome-specific interest.
- “Ratios held” freezes period-5 operating margin, capex/revenue, D&A/revenue and NWC/revenue for periods 6–10. Revenue growth and other reinvestment remain on their base paths.
- The model does not use the share price, analyst targets, consensus estimates or a reverse DCF.
- Period-one revenue has the strongest management anchor. Subsequent product-area growth, competitive displacement, patent timing, safety severity and sustainable margins are judgments.
- Product-level net prices, contribution margins, patient persistence, factory utilization and acquisition returns are undisclosed.
- The gross operating-liability schedules are presentation estimates. Only their net working-capital effect enters value.
- The post-quarter Merida reserve may understate excess assets if the upfront payment was small and intervening cash generation was strong. The required data are not public.
- Conversely, contingent acquisition payments, contractual manufacturing commitments and litigation could absorb more cash than modeled.
- Terminal value is 48%–54% of going-concern equity value, so the persistence and rate sensitivities are material.
- W7 recovery is a residual tail, not evidence of present distress. Lilly currently reports strong cash generation, long maturities and unused facilities.
- The unrounded, probability-weighted value across the fixed weigh-stage outcomes is **$689.66 per share [D]**. The later refute stage should test rather than inherit that aggregate.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| W1 | 49.0% | Renewed product mix, qualified manufacturing scale and lower MSA intensity, offset by mature-product pricing and continuing R&D | Renewed cost/scale, know-how and strategic portfolio moats; legal protection itself is time-boxed | 18.00% | Lilly FY2025/TTM normalized ROIC of 37.3%/46.5% [D]; Novo 2025 ROIC 39.3% [S] |
| W2 | 34.0% | High volume but structurally lower net prices, continuing access costs and buyer leverage | None | 9.26% | None; set equal to `r` |
| W3 | 35.0% | Stabilized smaller franchise, continuing R&D and commercial defense, and growth in other therapeutic areas | None | 9.26% | None; set equal to `r` |
| W4 | 33.0% | Genericized tirzepatide economics plus partial successor-product replacement | None | 9.26% | None; set equal to `r` |
| W5 | 36.0% | Remediated but non-advantaged manufacturing network and normalized utilization | None | 9.26% | None; set equal to `r` |
| W6 | 33.0% | Smaller eligible population, persistent safety/compliance costs and greater non-incretin mix | None | 9.26% | None; set equal to `r` |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| W1 | $1,147.07 | $822.48 | $873.95 | $1,009.11 |
| W2 | $548.81 | $421.82 | $416.60 | $542.02 |
| W3 | $350.33 | $271.27 | $262.82 | $275.48 |
| W4 | $301.36 | $236.37 | $228.41 | $238.17 |
| W5 | $372.10 | $280.48 | $271.85 | $277.88 |
| W6 | $201.11 | $153.70 | $156.16 | $127.90 |
| W7 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Platform compounds | 0.55 | $959.15 |
| W2 | Regulated volume | 0.20 | $476.88 |
| W3 | Competitive turnover | 0.10 | $305.51 |
| W4 | Patent breach | 0.05 | $264.55 |
| W5 | Capacity misfire | 0.05 | $320.07 |
| W6 | Safety restriction | 0.04 | $174.33 |
| W7 | Financial restructuring | 0.01 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$689.66** |