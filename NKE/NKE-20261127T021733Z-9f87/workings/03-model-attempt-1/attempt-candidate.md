# NIKE, Inc. — Model

**Constants:** `r = 9.26% [D] = 4.85% nominal 10-year Treasury par yield [S, 2026-11-25, S1] + 4.41% implied U.S. equity-risk premium, trailing 12 months with adjusted payout [S, 2026-11-01, S2]`; valuation date `2026-11-26 [S, shell date]`; diluted shares `1,484.2 million [S, S3]`; excess assets `$6,378.27 million [D]`; debt share `L = 47.165386% [D]`; units are USD millions except rates and per-share values.

`[S]` means sourced, `[D]` derived, and `[J]` judgment. All forward schedule amounts are derived from the judgments documented below. Periods end on November 26: P1 2027, P2 2028, through P10 2036. Calculations use unrounded `[decimal]` arithmetic in `03-model-dcf.ps1`; the repeated-multiplication check returns `$100 / 1.10 / 1.10 = $82.644628`.

## Valuation setup

The starting segment revenue base is the TTM year ended August 31, 2026: FY2026 less Q1 FY2026 plus Q1 FY2027. It totals $45,891 million. P1 is not a growth rate applied blindly to that TTM year: it represents approximately December 2026–November 2027, covering the remainder of FY2027 and the first half of FY2028.

Management expects FY2027 revenue to decline at a high-single-digit rate, about a 6% adjusted operating margin, and continued revenue pressure into FY2028. Accordingly:

- O1’s P1 revenue decline of 8.5% and 6.0% margin broadly follow guidance.
- O2’s 10.9% decline and 5.5% margin assume cleanup persists without broad product renewal.
- O3’s 16.0% decline and 3.0% margin deliberately contradict guidance because its cause is failure of the consumer and product moats. [S3; S5]

The model excludes income on excess cash. Interest is therefore a gross charge on opening term debt rather than Nike’s reported net-interest line. Other income is normalized to zero.

Owner cash flow is:

`normalized net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

SBC remains an operating expense inside overhead and is never added back.

## O1 — Performance renewal, probability 0.40

Performance products become repeatable beyond Running, Sportswear becomes less dependent on shrinking classic franchises, and Greater China eventually stabilizes. Revenue begins recovering in P3; FY2031-period operating margin is within management’s 12%–14% range, followed by further improvement as the renewed moat supports full-price selling and overhead leverage.

### Segment revenue schedule

| USDm | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| North America | 19,380.9 | 19,187.1 | 19,954.6 | 21,151.9 | 22,421.0 | 23,654.1 | 24,836.8 | 25,954.5 | 27,044.6 | 28,126.4 |
| EMEA | 11,423.6 | 11,195.2 | 11,531.0 | 12,107.6 | 12,773.5 | 13,412.2 | 14,042.5 | 14,660.4 | 15,261.5 | 15,856.7 |
| Greater China | 4,412.0 | 4,059.0 | 4,059.0 | 4,180.8 | 4,348.0 | 4,522.0 | 4,702.8 | 4,881.6 | 5,067.1 | 5,259.6 |
| APLA | 5,843.0 | 5,843.0 | 6,076.8 | 6,441.4 | 6,827.8 | 7,203.4 | 7,563.6 | 7,903.9 | 8,235.9 | 8,565.3 |
| Global Brand Divisions | 46.0 | 46.0 | 46.9 | 48.3 | 50.2 | 52.1 | 54.0 | 56.1 | 58.2 | 60.4 |
| Converse | 878.2 | 808.0 | 791.8 | 807.6 | 831.9 | 861.0 | 893.7 | 927.7 | 962.9 | 999.5 |
| Corporate revenue | — | — | — | — | — | — | — | — | — | — |
| **Total revenue** | **41,983.8** | **41,138.3** | **42,460.1** | **44,737.6** | **47,252.4** | **49,704.7** | **52,093.5** | **54,384.1** | **56,630.1** | **58,867.9** |

### Income and owner-cash-flow schedule

| USDm except rates | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Revenue growth | -8.51% | -2.01% | 3.21% | 5.36% | 5.62% | 5.19% | 4.81% | 4.40% | 4.13% | 3.95% |
| Gross margin | 41.50% | 42.00% | 43.00% | 44.00% | 44.80% | 45.20% | 45.50% | 45.70% | 45.80% | 45.80% |
| Demand creation / revenue | 11.00% | 10.90% | 10.80% | 10.70% | 10.60% | 10.50% | 10.40% | 10.40% | 10.40% | 10.40% |
| Overhead / revenue | 24.50% | 23.80% | 22.70% | 21.50% | 20.80% | 20.20% | 20.00% | 19.80% | 19.70% | 19.60% |
| **Operating margin** | **6.00%** | **7.30%** | **9.50%** | **11.80%** | **13.40%** | **14.50%** | **15.10%** | **15.50%** | **15.70%** | **15.80%** |
| Operating income | 2,519.0 | 3,003.1 | 4,033.7 | 5,279.0 | 6,331.8 | 7,207.2 | 7,866.1 | 8,429.5 | 8,890.9 | 9,301.1 |
| Gross interest expense | 276.3 | 287.3 | 307.0 | 331.7 | 360.7 | 389.4 | 419.2 | 428.3 | 437.8 | 448.6 |
| Pretax income | 2,242.7 | 2,715.8 | 3,726.7 | 4,947.3 | 5,971.1 | 6,817.8 | 7,446.9 | 8,001.2 | 8,453.1 | 8,852.5 |
| Tax | 471.0 | 570.3 | 801.3 | 1,088.4 | 1,343.5 | 1,602.2 | 1,750.0 | 1,880.3 | 1,986.5 | 2,080.4 |
| **Normalized net income to common** | **1,771.8** | **2,145.5** | **2,925.5** | **3,858.9** | **4,627.7** | **5,215.6** | **5,696.9** | **6,120.9** | **6,466.6** | **6,772.2** |
| SBC included in overhead | 671.7 | 658.2 | 658.1 | 671.1 | 685.2 | 695.9 | 703.3 | 707.0 | 707.9 | 706.4 |
| D&A | 713.7 | 699.4 | 721.8 | 738.2 | 756.0 | 770.4 | 781.4 | 815.8 | 849.5 | 883.0 |
| Capex | 755.7 | 822.8 | 891.7 | 894.8 | 897.8 | 894.7 | 911.6 | 924.5 | 962.7 | 1,000.8 |
| Working-capital investment | -894.3 | -410.6 | -157.3 | 72.4 | 78.1 | 194.9 | 177.7 | 211.3 | 258.3 | 257.3 |
| Other reinvestment | 363.0 | 311.7 | 263.7 | 217.1 | 170.9 | 74.6 | 78.1 | 81.6 | 84.9 | 88.3 |
| Net investment | -489.4 | 24.6 | 276.3 | 446.1 | 390.7 | 393.7 | 386.1 | 401.7 | 456.5 | 463.4 |
| Net borrowing | -230.8 | 11.6 | 130.3 | 210.4 | 184.3 | 185.7 | 182.1 | 189.4 | 215.3 | 218.6 |
| Ending term debt | 7,662.2 | 7,673.8 | 7,804.1 | 8,014.5 | 8,198.7 | 8,384.4 | 8,566.5 | 8,756.0 | 8,971.3 | 9,189.8 |
| **Owner cash flow** | **2,030.4** | **2,132.5** | **2,779.5** | **3,623.3** | **4,421.2** | **5,007.6** | **5,492.9** | **5,908.7** | **6,225.5** | **6,527.4** |
| Discount factor | 0.915248 | 0.837679 | 0.766684 | 0.701706 | 0.642235 | 0.587804 | 0.537987 | 0.492391 | 0.450660 | 0.412466 |
| PV of owner cash flow | 1,858.3 | 1,786.3 | 2,131.0 | 2,542.5 | 2,839.5 | 2,943.5 | 2,955.1 | 2,909.4 | 2,805.6 | 2,692.3 |

Negative working-capital investment is a cash release.

### Operating balance sheet

Excess assets are outside this schedule.

| USDm | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Minimum operating cash | 1,259.5 | 1,234.1 | 1,273.8 | 1,342.1 | 1,417.6 | 1,491.1 | 1,562.8 | 1,631.5 | 1,698.9 | 1,766.0 |
| Receivables | 4,702.2 | 4,525.2 | 4,585.7 | 4,786.9 | 5,008.8 | 5,219.0 | 5,469.8 | 5,710.3 | 5,946.2 | 6,181.1 |
| Inventory | 6,927.3 | 6,458.7 | 6,369.0 | 6,531.7 | 6,709.8 | 6,958.7 | 7,293.1 | 7,613.8 | 7,928.2 | 8,241.5 |
| Prepaid operating assets | 2,015.2 | 1,974.6 | 2,038.1 | 2,147.4 | 2,268.1 | 2,385.8 | 2,500.5 | 2,610.4 | 2,718.2 | 2,825.7 |
| PP&E | 4,929.0 | 5,052.4 | 5,222.2 | 5,378.8 | 5,520.6 | 5,644.8 | 5,775.1 | 5,883.8 | 5,997.1 | 6,114.8 |
| Lease ROU assets | 2,687.0 | 2,632.9 | 2,717.4 | 2,863.2 | 3,024.2 | 3,181.1 | 3,334.0 | 3,480.6 | 3,624.3 | 3,767.5 |
| Other operating assets | 6,350.0 | 6,411.7 | 6,475.4 | 6,542.5 | 6,613.4 | 6,687.9 | 6,766.1 | 6,847.6 | 6,932.6 | 7,020.9 |
| **Total operating assets** | **28,870.2** | **28,289.7** | **28,681.7** | **29,592.6** | **30,562.4** | **31,568.5** | **32,701.3** | **33,778.1** | **34,845.5** | **35,917.6** |
| Accounts payable | 3,148.8 | 3,085.4 | 3,184.5 | 3,355.3 | 3,543.9 | 3,727.9 | 3,907.0 | 4,078.8 | 4,247.3 | 4,415.1 |
| Accrued and tax liabilities | 4,408.3 | 4,196.1 | 4,288.5 | 4,518.5 | 4,772.5 | 4,970.5 | 5,313.5 | 5,601.6 | 5,832.9 | 6,063.4 |
| Operating-lease liabilities | 2,896.9 | 2,838.5 | 2,929.7 | 3,086.9 | 3,260.4 | 3,429.6 | 3,594.5 | 3,752.5 | 3,907.5 | 4,061.9 |
| Other operating liabilities | 2,351.1 | 2,303.7 | 2,377.8 | 2,505.3 | 2,646.1 | 2,783.5 | 2,917.2 | 3,045.5 | 3,171.3 | 3,296.6 |
| Financing debt | 7,662.2 | 7,673.8 | 7,804.1 | 8,014.5 | 8,198.7 | 8,384.4 | 8,566.5 | 8,756.0 | 8,971.3 | 9,189.8 |
| Residual equity | 8,402.9 | 8,192.1 | 8,097.1 | 8,112.2 | 8,140.7 | 8,272.6 | 8,402.6 | 8,543.8 | 8,715.3 | 8,890.8 |
| **Balance check** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** |

### O1 terminal value and conclusion

| Terminal/value bridge | Amount |
|---|---:|
| P11 revenue | 61,104.9 |
| P11 NOPAT | 7,385.7 |
| `R` / NOPAT reinvestment share | 15.00% / 25.3333% |
| P11 net investment | 1,871.1 |
| P11 net borrowing | 882.5 |
| P11 net income to common | 7,034.2 |
| P11 owner cash flow | 6,045.7 |
| Terminal value at P10 | 110,726.6 |
| PV periods 1–10 | 25,463.4 |
| PV terminal value | 45,670.9 |
| Excess assets | 6,378.3 |
| **Equity value, unfloored and floored** | **77,512.7** |
| **Value per share** | **$52.23** |

The terminal value is 58.9% of total equity value. O1 therefore still depends materially on sustaining the renewed moat after P10.

## O2 — Managed maturity, probability 0.35

Product relevance recovers only in pockets. Revenue troughs in P3 and later grows around nominal long-run economic growth. Pace and inventory discipline preserve cash, but operating margin stops at 11.2%, below management’s FY2031 framework. No moat supporting excess returns is assumed after P10.

### Segment revenue schedule

| USDm | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| North America | 18,968.6 | 18,399.5 | 18,399.5 | 18,767.5 | 19,330.5 | 20,007.1 | 20,707.3 | 21,432.1 | 22,182.2 | 22,958.6 |
| EMEA | 11,175.3 | 10,728.3 | 10,621.0 | 10,780.3 | 11,049.8 | 11,381.3 | 11,722.8 | 12,097.9 | 12,497.1 | 12,922.0 |
| Greater China | 4,136.2 | 3,639.9 | 3,457.9 | 3,388.7 | 3,388.7 | 3,422.6 | 3,474.0 | 3,543.5 | 3,632.0 | 3,741.0 |
| APLA | 5,718.7 | 5,547.2 | 5,547.2 | 5,658.1 | 5,827.8 | 6,031.8 | 6,242.9 | 6,461.4 | 6,687.6 | 6,921.7 |
| Global Brand Divisions | 46.0 | 46.0 | 46.5 | 47.4 | 48.8 | 50.5 | 52.3 | 54.1 | 56.0 | 58.0 |
| Converse | 835.4 | 751.8 | 714.2 | 700.0 | 700.0 | 707.0 | 721.1 | 739.1 | 761.3 | 784.1 |
| Corporate revenue | — | — | — | — | — | — | — | — | — | — |
| **Total revenue** | **40,880.2** | **39,112.7** | **38,786.3** | **39,342.0** | **40,345.7** | **41,600.3** | **42,920.4** | **44,328.1** | **45,816.3** | **47,385.4** |

### Income and owner-cash-flow schedule

| USDm except rates | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Revenue growth | -10.92% | -4.32% | -0.83% | 1.43% | 2.55% | 3.11% | 3.17% | 3.28% | 3.36% | 3.42% |
| Gross margin | 41.00% | 41.50% | 42.00% | 42.50% | 43.00% | 43.20% | 43.40% | 43.50% | 43.50% | 43.50% |
| Demand creation / revenue | 10.80% | 10.70% | 10.60% | 10.50% | 10.40% | 10.30% | 10.20% | 10.20% | 10.20% | 10.20% |
| Overhead / revenue | 24.70% | 24.00% | 23.30% | 22.80% | 22.50% | 22.30% | 22.20% | 22.10% | 22.10% | 22.10% |
| **Operating margin** | **5.50%** | **6.80%** | **8.10%** | **9.20%** | **10.10%** | **10.60%** | **11.00%** | **11.20%** | **11.20%** | **11.20%** |
| Operating income | 2,248.4 | 2,659.7 | 3,141.7 | 3,619.5 | 4,074.9 | 4,409.6 | 4,721.2 | 4,964.7 | 5,131.4 | 5,307.2 |
| Gross interest expense | 276.3 | 285.5 | 300.2 | 318.2 | 340.5 | 362.9 | 387.5 | 393.2 | 399.3 | 405.6 |
| Pretax income | 1,972.1 | 2,374.2 | 2,841.5 | 3,301.3 | 3,734.4 | 4,046.7 | 4,333.7 | 4,571.5 | 4,732.1 | 4,901.6 |
| Tax | 414.2 | 498.6 | 610.9 | 726.3 | 840.3 | 951.0 | 1,018.4 | 1,074.3 | 1,112.1 | 1,151.9 |
| **Normalized net income to common** | **1,558.0** | **1,875.6** | **2,230.5** | **2,575.0** | **2,894.2** | **3,095.7** | **3,315.3** | **3,497.2** | **3,620.1** | **3,749.7** |
| SBC included in overhead | 654.1 | 606.2 | 581.8 | 570.5 | 564.8 | 561.6 | 558.0 | 554.1 | 549.8 | 568.6 |
| D&A | 695.0 | 645.4 | 620.6 | 609.8 | 605.2 | 603.2 | 622.3 | 642.8 | 664.3 | 687.1 |
| Capex | 613.2 | 586.7 | 581.8 | 590.1 | 605.2 | 624.0 | 643.8 | 664.9 | 687.2 | 710.8 |
| Working-capital investment | -850.0 | -460.7 | -241.3 | -0.9 | 17.5 | 169.4 | 178.2 | 190.0 | 200.9 | 211.8 |
| Other reinvestment | 340.9 | 289.1 | 238.8 | 189.3 | 140.3 | 41.6 | 42.9 | 44.3 | 45.8 | 47.4 |
| Net investment | -590.8 | -230.2 | -41.3 | 168.8 | 157.8 | 231.8 | 242.6 | 256.5 | 269.6 | 282.9 |
| Net borrowing | -278.7 | -108.6 | -19.5 | 79.6 | 74.4 | 109.3 | 114.4 | 121.0 | 127.2 | 133.4 |
| Ending term debt | 7,614.3 | 7,505.7 | 7,486.3 | 7,565.9 | 7,640.3 | 7,749.6 | 7,864.0 | 7,985.0 | 8,112.2 | 8,245.6 |
| **Owner cash flow** | **1,870.2** | **1,997.2** | **2,252.3** | **2,485.8** | **2,810.8** | **2,973.3** | **3,187.2** | **3,361.7** | **3,477.7** | **3,600.2** |
| Discount factor | 0.915248 | 0.837679 | 0.766684 | 0.701706 | 0.642235 | 0.587804 | 0.537987 | 0.492391 | 0.450660 | 0.412466 |
| PV of owner cash flow | 1,711.7 | 1,673.0 | 1,726.8 | 1,744.3 | 1,805.2 | 1,747.7 | 1,714.6 | 1,655.3 | 1,567.2 | 1,485.0 |

### Operating balance sheet

| USDm | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Minimum operating cash | 1,226.4 | 1,173.4 | 1,163.6 | 1,180.3 | 1,210.4 | 1,248.0 | 1,287.6 | 1,329.8 | 1,374.5 | 1,421.6 |
| Receivables | 4,619.5 | 4,380.6 | 4,305.3 | 4,327.6 | 4,438.0 | 4,576.0 | 4,721.2 | 4,876.1 | 5,039.8 | 5,212.4 |
| Inventory | 6,949.6 | 6,453.6 | 6,205.8 | 6,216.0 | 6,293.9 | 6,448.1 | 6,652.7 | 6,870.9 | 7,101.5 | 7,344.7 |
| Prepaid operating assets | 1,962.3 | 1,877.4 | 1,861.7 | 1,888.4 | 1,936.6 | 1,996.8 | 2,060.2 | 2,127.7 | 2,199.2 | 2,274.5 |
| PP&E | 4,805.2 | 4,746.6 | 4,707.8 | 4,688.1 | 4,688.1 | 4,708.9 | 4,730.4 | 4,752.5 | 4,775.4 | 4,799.1 |
| Lease ROU assets | 2,616.3 | 2,503.2 | 2,482.3 | 2,517.9 | 2,582.1 | 2,662.4 | 2,746.9 | 2,837.0 | 2,932.2 | 3,032.7 |
| Other operating assets | 6,327.9 | 6,367.0 | 6,405.8 | 6,445.1 | 6,485.5 | 6,527.1 | 6,570.0 | 6,614.3 | 6,660.1 | 6,707.5 |
| **Total operating assets** | **28,507.2** | **27,501.8** | **27,132.3** | **27,263.5** | **27,634.6** | **28,167.3** | **28,769.0** | **29,408.4** | **30,082.8** | **30,792.5** |
| Accounts payable | 3,066.0 | 2,933.5 | 2,909.0 | 2,950.7 | 3,025.9 | 3,120.0 | 3,219.0 | 3,324.6 | 3,436.2 | 3,553.9 |
| Accrued and tax liabilities | 4,333.3 | 4,106.8 | 4,033.8 | 4,052.2 | 4,196.0 | 4,284.8 | 4,420.8 | 4,565.8 | 4,719.1 | 4,880.7 |
| Operating-lease liabilities | 2,820.7 | 2,698.8 | 2,676.3 | 2,714.6 | 2,783.9 | 2,870.4 | 2,961.5 | 3,058.6 | 3,161.3 | 3,269.6 |
| Other operating liabilities | 2,289.3 | 2,190.3 | 2,172.0 | 2,203.2 | 2,259.4 | 2,329.6 | 2,403.5 | 2,482.4 | 2,565.7 | 2,653.6 |
| Financing debt | 7,614.3 | 7,505.7 | 7,486.3 | 7,565.9 | 7,640.3 | 7,749.6 | 7,864.0 | 7,985.0 | 8,112.2 | 8,245.6 |
| Residual equity | 8,383.5 | 8,066.7 | 7,855.0 | 7,777.0 | 7,729.2 | 7,812.8 | 7,900.0 | 7,991.9 | 8,088.3 | 8,189.1 |
| **Balance check** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** |

### O2 terminal value and conclusion

| Terminal/value bridge | Amount |
|---|---:|
| P11 revenue | 49,186.0 |
| P11 NOPAT | 4,214.3 |
| `R` / NOPAT reinvestment share | 9.26% / 41.0367% |
| P11 net investment | 1,729.4 |
| P11 net borrowing | 815.7 |
| P11 net income to common | 3,898.9 |
| P11 owner cash flow | 2,985.1 |
| Terminal value at P10 | 54,673.0 |
| PV periods 1–10 | 16,830.9 |
| PV terminal value | 22,550.7 |
| Excess assets | 6,378.3 |
| **Equity value, unfloored and floored** | **45,759.9** |
| **Value per share** | **$30.83** |

O2 is a cash-preservation outcome, not a delayed version of O1: its terminal return on new capital equals the discount rate because the remaining trademarks and distribution access do not support superior new-investment economics.

## O3 — Brand erosion, probability 0.20

Performance and lifestyle challengers continue taking demand, China remains materially smaller, and Nike cuts demand creation and overhead to match its diminished scale. Revenue bottoms in P6 and only reaches 2% growth by P10. Gross margin partially recovers from liquidation conditions, but operating margin reaches only 7.5%.

### Segment revenue schedule

| USDm | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| North America | 18,143.8 | 16,692.3 | 15,857.7 | 15,382.0 | 15,228.2 | 15,228.2 | 15,380.4 | 15,611.2 | 15,892.2 | 16,210.0 |
| EMEA | 10,554.4 | 9,499.0 | 8,929.1 | 8,571.9 | 8,400.5 | 8,400.5 | 8,484.5 | 8,611.7 | 8,766.7 | 8,942.1 |
| Greater China | 3,584.8 | 2,867.8 | 2,523.7 | 2,321.8 | 2,205.7 | 2,139.5 | 2,118.1 | 2,118.1 | 2,139.3 | 2,182.1 |
| APLA | 5,470.1 | 5,032.5 | 4,780.8 | 4,637.4 | 4,591.1 | 4,591.1 | 4,637.0 | 4,706.5 | 4,791.2 | 4,887.1 |
| Global Brand Divisions | 41.4 | 39.3 | 38.2 | 37.4 | 37.0 | 37.0 | 37.4 | 37.9 | 38.6 | 39.4 |
| Converse | 749.7 | 599.8 | 527.8 | 485.6 | 461.3 | 447.4 | 443.0 | 443.0 | 447.4 | 456.4 |
| Corporate revenue | — | — | — | — | — | — | — | — | — | — |
| **Total revenue** | **38,544.2** | **34,730.7** | **32,657.2** | **31,436.0** | **30,923.7** | **30,843.7** | **31,100.4** | **31,528.4** | **32,075.5** | **32,717.0** |

### Income and owner-cash-flow schedule

| USDm except rates | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Revenue growth | -16.01% | -9.89% | -5.97% | -3.74% | -1.63% | -0.26% | 0.83% | 1.38% | 1.74% | 2.00% |
| Gross margin | 39.50% | 38.50% | 38.00% | 38.50% | 39.00% | 39.50% | 40.00% | 40.20% | 40.40% | 40.50% |
| Demand creation / revenue | 11.00% | 10.80% | 10.60% | 10.40% | 10.20% | 10.00% | 9.80% | 9.70% | 9.60% | 9.50% |
| Overhead / revenue | 25.50% | 26.00% | 26.00% | 25.50% | 25.00% | 24.50% | 24.00% | 23.80% | 23.60% | 23.50% |
| **Operating margin** | **3.00%** | **1.70%** | **1.40%** | **2.60%** | **3.80%** | **5.00%** | **6.20%** | **6.70%** | **7.20%** | **7.50%** |
| Operating income | 1,156.3 | 590.4 | 457.2 | 817.3 | 1,175.1 | 1,542.2 | 1,928.2 | 2,112.4 | 2,309.4 | 2,453.8 |
| Gross interest expense | 276.3 | 282.8 | 297.1 | 315.3 | 329.3 | 342.3 | 355.2 | 352.6 | 351.6 | 351.4 |
| Pretax income | 880.0 | 307.6 | 160.1 | 502.0 | 845.8 | 1,199.9 | 1,573.0 | 1,759.8 | 1,957.8 | 2,102.4 |
| Tax | 193.6 | 67.7 | 36.0 | 115.5 | 198.8 | 288.0 | 377.5 | 422.4 | 469.9 | 504.6 |
| **Normalized net income to common** | **686.5** | **240.0** | **124.0** | **386.6** | **647.0** | **911.9** | **1,195.5** | **1,337.5** | **1,487.9** | **1,597.8** |
| SBC included in overhead | 616.7 | 538.3 | 489.9 | 440.1 | 402.0 | 370.1 | 342.1 | 315.3 | 320.8 | 327.2 |
| D&A | 655.3 | 573.1 | 522.5 | 487.3 | 463.9 | 447.2 | 435.4 | 425.6 | 433.0 | 441.7 |
| Capex | 385.4 | 312.6 | 293.9 | 314.4 | 340.2 | 370.1 | 404.3 | 441.4 | 465.1 | 474.4 |
| Working-capital investment | -814.9 | -262.9 | -25.9 | -219.8 | -246.8 | -168.2 | -111.9 | -87.0 | -72.9 | -64.2 |
| Other reinvestment | 338.5 | 284.7 | 232.7 | 181.4 | 130.9 | 30.8 | 31.1 | 31.5 | 32.1 | 32.7 |
| Net investment | -746.2 | -238.6 | -21.9 | -211.3 | -239.6 | -214.5 | -111.9 | -39.7 | -8.7 | 1.3 |
| Net borrowing | -351.9 | -112.5 | -10.3 | -99.7 | -113.0 | -101.2 | -52.8 | -18.7 | -4.1 | 0.6 |
| Ending term debt | 7,541.1 | 7,428.5 | 7,418.2 | 7,318.6 | 7,205.5 | 7,104.4 | 7,051.6 | 7,032.9 | 7,028.8 | 7,029.4 |
| **Owner cash flow** | **1,080.7** | **366.0** | **135.6** | **498.2** | **773.6** | **1,025.3** | **1,254.6** | **1,358.4** | **1,492.5** | **1,597.1** |
| Discount factor | 0.915248 | 0.837679 | 0.766684 | 0.701706 | 0.642235 | 0.587804 | 0.537987 | 0.492391 | 0.450660 | 0.412466 |
| PV of owner cash flow | 989.1 | 306.6 | 104.0 | 349.6 | 496.8 | 602.7 | 674.9 | 668.9 | 672.6 | 658.7 |

### Operating balance sheet

| USDm | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Minimum operating cash | 1,156.3 | 1,041.9 | 979.7 | 943.1 | 927.7 | 925.3 | 933.0 | 945.9 | 962.3 | 981.5 |
| Receivables | 4,432.6 | 4,098.2 | 3,918.9 | 3,772.3 | 3,710.8 | 3,701.2 | 3,732.0 | 3,783.4 | 3,849.1 | 3,926.0 |
| Inventory | 6,938.0 | 6,598.8 | 6,531.4 | 6,444.4 | 6,339.4 | 6,168.7 | 6,064.6 | 5,990.4 | 5,934.0 | 5,889.1 |
| Prepaid operating assets | 1,850.1 | 1,667.1 | 1,567.5 | 1,508.9 | 1,484.3 | 1,480.5 | 1,492.8 | 1,513.4 | 1,539.6 | 1,570.4 |
| PP&E | 4,617.2 | 4,356.7 | 4,128.1 | 3,955.2 | 3,831.5 | 3,754.4 | 3,723.3 | 3,739.1 | 3,771.1 | 3,803.9 |
| Lease ROU assets | 2,466.8 | 2,222.8 | 2,090.1 | 2,011.9 | 1,979.1 | 1,974.0 | 1,990.4 | 2,017.8 | 2,052.8 | 2,093.9 |
| Other operating assets | 6,325.5 | 6,360.3 | 6,392.9 | 6,424.4 | 6,455.3 | 6,486.1 | 6,517.2 | 6,548.8 | 6,580.8 | 6,613.6 |
| **Total operating assets** | **27,786.6** | **26,345.8** | **25,608.7** | **25,060.2** | **24,728.2** | **24,490.3** | **24,453.4** | **24,538.7** | **24,689.7** | **24,878.3** |
| Accounts payable | 2,890.8 | 2,604.8 | 2,449.3 | 2,357.7 | 2,319.3 | 2,313.3 | 2,332.5 | 2,364.6 | 2,405.7 | 2,453.8 |
| Accrued and tax liabilities | 4,162.8 | 3,855.1 | 3,690.3 | 3,709.5 | 3,803.6 | 3,793.8 | 3,825.3 | 3,878.0 | 3,945.3 | 4,024.2 |
| Operating-lease liabilities | 2,659.6 | 2,396.4 | 2,253.3 | 2,169.1 | 2,133.7 | 2,128.2 | 2,145.9 | 2,175.5 | 2,213.2 | 2,257.5 |
| Other operating liabilities | 2,158.5 | 1,944.9 | 1,828.8 | 1,760.4 | 1,731.7 | 1,727.2 | 1,741.6 | 1,765.6 | 1,796.2 | 1,832.2 |
| Financing debt | 7,541.1 | 7,428.5 | 7,418.2 | 7,318.6 | 7,205.5 | 7,104.4 | 7,051.6 | 7,032.9 | 7,028.8 | 7,029.4 |
| Residual equity | 8,373.9 | 8,116.0 | 7,968.8 | 7,745.0 | 7,534.3 | 7,423.4 | 7,356.4 | 7,322.1 | 7,300.6 | 7,281.4 |
| **Balance check** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** | **0.0** |

### O3 terminal value and conclusion

| Terminal/value bridge | Amount |
|---|---:|
| P11 revenue | 33,960.2 |
| P11 NOPAT | 1,935.7 |
| `R` / NOPAT reinvestment share | 9.26% / 41.0367% |
| P11 net investment | 794.4 |
| P11 net borrowing | 374.7 |
| P11 net income to common | 1,668.6 |
| P11 owner cash flow | 1,248.9 |
| Terminal value at P10 | 22,874.0 |
| PV periods 1–10 | 5,524.0 |
| PV terminal value | 9,434.7 |
| Excess assets | 6,378.3 |
| **Equity value, unfloored and floored** | **21,337.0** |
| **Value per share** | **$14.38** |

Even after severe contraction, common equity remains positive because operations continue generating cash and the valuation starts with substantial excess liquid assets. This is not a distress-recovery valuation.

## O4 — Forced reset, probability 0.05

O4 is valued on recovery rather than a going-concern DCF. The latest filed asset balances are subjected to judgmental recovery haircuts; lease liabilities become claims even though leases are classified as operating in the going-concern models.

| Recovery item | Filed/adjusted balance | Recovery assumption | Recovery |
|---|---:|---:|---:|
| Cash and short-term investments after October dividend | 7,755.0 | 100% | 7,755.0 |
| Accounts receivable | 5,242.0 | 85% | 4,455.7 |
| Inventory | 7,846.0 | 50% | 3,923.0 |
| PP&E | 4,887.0 | 50% | 2,443.5 |
| Deferred and other assets | 5,788.0 | 25% | 1,447.0 |
| Prepaids, lease ROU assets, goodwill and intangibles | 5,915.0 | 0% | — |
| **Total recovery** |  |  | **20,024.2** |

| Claims | Amount |
|---|---:|
| Term debt | 7,893.0 |
| Accounts payable | 3,420.0 |
| Lease liabilities | 3,179.0 |
| Operating accrued liabilities, excluding paid dividend | 4,725.0 |
| Tax payable | 178.0 |
| Deferred and other liabilities | 2,566.0 |
| Administration/restructuring reserve, 10% of recovery | 2,002.4 |
| **Total claims** | **23,963.4** |
| **Unfloored common recovery** | **-$3,939.2** |
| **Unfloored per share** | **-$2.65** |
| **Floored value per share** | **$0.00** |

These are not appraised liquidation values. The haircuts establish only that a substantial margin exists before common shareholders recover anything.

## Material assumptions

| Assumption | Value and outcomes | Evidence and treatment |
|---|---|---|
| TTM segment starting revenue | North America $20,618; EMEA $12,417; Greater China $5,515; APLA $6,216; Global Brand Divisions $46; Converse $1,071; Corporate $8 [D], all outcomes | FY2026 segment revenue less Q1 FY2026 plus Q1 FY2027. S3 segment note pp. 15–16 and MD&A; S4 segment information pp. 31–43 and 83–87. |
| P1 construction | O1 -8.51%, O2 -10.92%, O3 -16.01% [J] | Management expects a high-single-digit FY2027 decline and pressure into FY2028. O1 broadly follows that path; O2 and O3 reflect their distinct causes. S5, David Denton FY2027 guidance. |
| O1 revenue path | Initial declines followed by 3.2%–5.6% growth; P10 3.95% [J] | Requires Running’s operating model to work across other sports, restored wholesale/full-price demand and China stabilization. Management expects FY2029 to be the turning point, but the forecast is a judgment rather than adoption of its targets. S3 MD&A; S5 Elliott Hill and Denton framework. |
| O2 revenue path | Trough in P3; 1.4%–3.4% later growth [J] | Assumes legal recognition and distribution preserve a mature business, but no broad consumer renewal occurs. |
| O3 revenue path | Six-year contraction, followed by 0.8%–2.0% growth [J] | Q1 Direct fell 9% currency-neutral, digital 13%, Greater China 26% and Converse 28%; footwear units and ASP both declined. S3 MD&A pp. 22–31. |
| Gross margin and operating costs | O1 operating margin 6.0%→15.8%; O2 5.5%→11.2%; O3 3.0%→7.5% [J] | Q1 gross margin was 42.8%; FY2026 gross margin was 42.9%. Management expects FY2027 adjusted operating margin around 6%, FY2031 12%–14%, with Pace savings split between gross margin and overhead. O1 extends beyond the FY2031 framework only after renewal; O2 and O3 remain below it. S3; S4 pp. 29–35; S5 lines covering Pace and the margin framework. |
| SBC | O1 1.60%→1.20% of revenue; O2 1.60%→1.20%; O3 1.60%→1.00% [J] | TTM SBC was $688 million, 1.50% of revenue [D]. SBC remains inside overhead and is not added back. S3 cash-flow statement and Note 5; S4 pp. 58 and 75–77. |
| Capex / D&A | O1 capex 1.8%–2.1% fading to 1.7%; D&A 1.7%→1.5%. O2 capex 1.5%; D&A 1.7%→1.45%. O3 capex 1.0% falling to 0.9%, then 1.45%; D&A 1.7%→1.35% [J] | TTM capex was $676 million and D&A $750 million, or 1.47% and 1.63% of revenue [D]. O1 funds product and distribution renewal; O2 holds maintenance investment; O3 initially harvests the asset base. S3 and S4 cash-flow statements. |
| Working capital | Opening operating NWC $6,982 million, 15.21% of TTM revenue [D]. O1 ends at 11.5% of revenue, O2 13.5%, O3 rises to 18% before ending at 15% [J] | Opening NWC is receivables plus inventory plus prepaids, less AP, operating accruals and tax payable; the $613 million dividend payable is excluded. TTM broad working-capital investment was $1,627 million. Management targets two weeks less inventory and $1 billion of working capital by FY2031, but that target is not assumed in full. S3 balance sheet, cash-flow statement and Note 13; S5 inventory framework. |
| Pace cash costs | $300m, $250m, $200m, $150m and $100m in P1–P5; $1.0bn total, all outcomes [J allocation of S total] | Nike expects approximately $1.0 billion of additional charges through FY2031, mainly future cash expenditures, including about $0.3 billion in FY2027. Margins are normalized before these charges; the cash is deducted as other reinvestment. S3 Note 14, pp. 18; S5 Pace discussion. |
| Other capitalized reinvestment | O1 0.15% revenue; O2/O3 0.10% [J] | TTM “other investing” outflow was $65 million, 0.14% of revenue [D]. Nike does not separately report most capitalized software or product-development spending. S4 cash-flow statement p. 58. |
| Tax | O1/O2 21% initially, rising to 23.5% after P5; O3 22%→24% [J] | FY2026 effective rate was 20.3%, Q1 FY2027 22.7%, and the U.S. statutory federal rate is 21%. A tax holiday worth $254 million in FY2026 generally expires in 2031. No separately quantified NOL benefit is modeled. S3 income statement and income-tax note; S4 pp. 71–74. |
| Debt interest | 3.50%, 3.75%, 4.00%, 4.25%, 4.50%, 4.75%, then 5.00% [J] | Existing debt’s principal-weighted coupon is 3.13875% [D]. The forecast raises the blended rate as near maturities refinance, while long-dated low-coupon notes remain. Interest is charged on opening debt. S4 debt note pp. 69–70. |
| Refinancing | Existing debt is refinanced; new investment is financed at `L` [J/rule] | The November 1, 2026 $1 billion maturity occurred after the latest balance sheet, but no filing reviewed established how it was settled. Management expects both repayment and potential refinancing and says it intends to preserve investment-grade access. S5 capital-allocation remarks. This is a material limitation. |
| Debt share `L` | 47.165386%, all outcomes [D] | `$7,893 debt / ($7,893 debt + $15,220 equity − $6,378.27 net excess liquid assets)`. Leases are excluded because the corresponding store, warehouse and office costs are embedded in operations. |
| Liability classification | Operating leases, supplier finance/AP, pensions, employee benefits, accrued taxes and deferred operating liabilities are operating; notes are financing | Nike records lease expense in cost of sales or overhead, and finance leases are immaterial. Supplier-finance obligations retain normal supplier terms, carry no Nike guarantee to the financing institutions and remain in AP. S4 Notes 17 and 19, pp. 88–89; S3 Note 13. In O4, lease-rejection obligations become claims. |
| Net borrowing | `47.165386% × net investment`; repayments occur when net investment is negative [D] | The cumulative additional O1 debt is modest relative to disclosed liquidity and undrawn facilities. The no-new-borrowing sensitivity prohibits positive borrowing but permits repayment. |
| Minimum operating cash | 3.0% of TTM revenue = $1,376.73 million [J] | About eleven days of sales. No filing identifies a required minimum balance or trapped cash, so this is explicitly judgmental. |
| Excess assets | `$8,368 cash/ST investments − $613 October dividend payment − $1,376.73 minimum cash = $6,378.27 million [D]` | August liquidity and dividend payable are sourced from S3. The October dividend payment date is S6. The November 19 dividend, payable after the valuation date to December 1 record holders, is retained as a near-term owner claim because a holder on November 26 remains entitled to it. S6. |
| Terminal growth `g` | 3.80%, all going-concern outcomes [J] | CBO projects 1.8% average real GDP growth from 2027–2036 and PCE inflation settling near 2.0%. The sum is used as a long-run nominal anchor, not a direct Nike forecast. S7 Chapter 2. |
| O1 terminal `R` | 15.00%; reinvestment share 25.3333% of P11 NOPAT [J] | O1 retains the research-stage consumer, product, relationship and scale moats beyond P10. The 15% benchmark is below Nike’s company-reported FY2026 ROIC of 18.7% and FY2025 20.2%. Nike’s ROIC includes leases as debt and is therefore not exactly comparable. S4 ROIC reconciliation p. 30. |
| O2/O3 terminal `R` | `R = r = 9.26%`; reinvestment share 41.0367% | Neither outcome retains an economic moat large enough to support superior new-capital returns after P10. |
| Operating balance sheet | Minimum cash 3%; prepaid assets 4.8%; AP 7.5%; lease ROU 6.4%; lease liability 6.9%; other liabilities 5.6% of revenue; AR, inventory and NWC vary by outcome [J] | Ratios begin near the August 2026 filed balance sheet. PP&E rolls as opening PP&E plus capex less D&A; other long-term assets roll by capitalized other reinvestment; accrued liabilities are the NWC-balancing line and residual equity closes the balance sheet. S3 balance sheet. |
| O4 recovery | AR 85%, inventory and PP&E 50%, other assets 25%, no recovery on prepaids/ROU/goodwill/intangibles, plus 10% administration claim [J] | Illustrative distressed haircuts applied to S3 filed balances. They are not a formal appraisal. |

## Limitations and evidence disagreements

- The most important unresolved balance-sheet fact is the treatment of the November 1, 2026 debt maturity. The model follows the required refinancing assumption; repayment from cash would reduce both debt and excess assets and alter `L`.
- Management’s FY2031 framework is not evidence that the targets will be achieved. O1 roughly reaches it; O2 and O3 explicitly do not.
- Product and channel gross margins, returns costs, customer acquisition, Running revenue and full-price sell-through are not disclosed. Consequently, segment revenue is modeled directly, while consolidated gross margin and operating expenses carry the economics.
- The operating balance sheet balances, but it is not a forecast of every GAAP account. Deferred tax, derivatives, currency translation and OCI are aggregated.
- The diluted share denominator excludes awards that were anti-dilutive in the latest quarter. Holding 1,484.2 million shares constant follows the required rule but understates dilution if those awards become in the money.
- Belgian customs and European tax proceedings cannot be quantified from the filings. No separate base-case deduction is made; an eventual payment would reduce excess assets or owner cash flow.
- O4 haircuts are deliberately conservative judgments. Common recovery could differ materially after contract rejection, taxes, professional fees, litigation and the timing of inventory liquidation.
- Terminal growth uses a U.S. nominal-economic anchor even though Nike is global. It is a long-run judgment, not an industry forecast.

## Source register

All sources were retrieved November 26, 2026.

- **S1 — U.S. Department of the Treasury**, [Daily Treasury Par Yield Curve Rates, November 2026](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 25, 2026 row, nominal 10-year column: 4.85%.
- **S2 — Aswath Damodaran, NYU Stern**, [Damodaran Online Home Page — Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), homepage ERP update: “Implied ERP on November 1, 2026,” trailing 12 months with adjusted payout, 4.41%.
- **S3 — NIKE, Inc.**, [Form 10-Q for the quarter ended August 31, 2026](https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm), filed October 2, 2026. Relevant locations: financial statements pp. 1–5; Notes 5–6, pp. 10–11; segment Note 10, pp. 15–16; Notes 12–14, pp. 17–18; MD&A product, channel and geographic tables pp. 22–31; liquidity and capital resources.
- **S4 — NIKE, Inc.**, [Form 10-K for the year ended May 31, 2026](https://investors.nike.com/sec-filings/all-sec-filings/content/0000320187-26-000088/nke-20260531.htm), filed July 15, 2026. Relevant locations: MD&A and ROIC pp. 29–43; financial statements pp. 55–58; debt Note 6 pp. 69–70; income taxes pp. 71–74; stock compensation pp. 75–77; segment information pp. 83–87; leases, restructuring and supplier finance pp. 88–89.
- **S5 — NIKE, Inc.**, [Investor Day 2026 Transcript](https://investors.nike.com/news-events/ir-calendar/detail/20261117-nike-inc-investor-day-2026/transcript), November 17, 2026. Relevant locations: Elliott Hill strategy and financial framework; Venkatesh Alagirisamy inventory and Pace scorecard; David Denton FY2027 guidance, FY2031 framework, Pace flow-through, margin bridge and capital-allocation remarks.
- **S6 — NIKE, Inc.**, [August 6, 2026 dividend declaration](https://investors.nike.com/news-events/press-releases/detail/572/nike-inc-declares-0-41-quarterly-dividend), payable October 1, 2026; and [November 19, 2026 dividend declaration](https://investors.nike.com/news-events/press-releases/detail/579/nike-inc-declares-0-41-quarterly-dividend), payable January 4, 2027 to December 1 record holders. Relevant locations: declaration paragraphs.
- **S7 — Congressional Budget Office**, [The Budget and Economic Outlook: 2026 to 2036](https://www.cbo.gov/publication/62105), February 2026, Chapter 2, “Outlook for Output Growth” and “Overall Inflation and Core Inflation”: 1.8% average real GDP growth for 2027–2036 and PCE inflation stabilizing near 2.0%.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| O1 | 15.80% | 45.8% gross margin, 10.4% demand creation and 19.6% overhead; renewed full-price demand, diversified product franchises and Pace productivity | Renewed consumer affinity, product-creation know-how, sport relationships and global scale | **15.00%** | Nike FY2026 reported ROIC 18.7% and FY2025 20.2%; 15% is a haircut for competition and measurement differences |
| O2 | 11.20% | 43.5% gross margin and cost discipline offsetting mature demand and weaker pricing | None sufficient to support excess returns | **9.26%** | None; `R = r` |
| O3 | 7.50% | Smaller fixed-cost base and reduced promotions partially offsetting lost scale and pricing power | None | **9.26%** | None; `R = r` |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $63.71 | $44.31 | $47.51 | $48.93 |
| O2 | $35.86 | $27.17 | $26.58 | $29.69 |
| O3 | $16.41 | $12.89 | $12.47 | $11.15 |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 |

“Pre-fade” means period 6: its operating margin, capex/revenue, D&A/revenue and NWC/revenue ratios are held for periods 7–10. The no-new-borrowing case permits repayment when net investment is negative but prohibits positive borrowing.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Performance renewal | 0.40 | **$52.23** |
| O2 | Managed maturity | 0.35 | **$30.83** |
| O3 | Brand erosion | 0.20 | **$14.38** |
| O4 | Forced reset | 0.05 | **$0.00** |
| **Probability-weighted result** | **Fair value per share** | **1.00** | **$34.56** |