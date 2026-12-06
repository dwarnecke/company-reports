**Constants** `r = 0.0934 = 0.0493 + 0.0441` exactly. The nominal 10-year Treasury par yield is dated November 30, 2026. Damodaran’s trailing-12-month adjusted-payout implied U.S. equity risk premium is dated November 1, 2026, the latest monthly observation dated on or before valuation. Valuation date **November 30, 2026**. Diluted shares **156.0 million**. Excess assets **$87.1 million**. `L = 4,177.7 / 4,187.2 = 0.9977311807413068398930072602`. Amounts in USD millions except per share, percentages and multiples. [U.S. Treasury, November 2026 daily par curve, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, NYU Stern, Equity Risk Premiums, previous-month adjusted-payout observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [FMC, September 2026 Form 10-Q, balance sheet and Note 9](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm) · [FMC, October 29 results, Q4 diluted-share assumption](https://investors.fmc.com/news/news-details/2026/FMC-Corporation-Reports-Third-Quarter-2026-Results-and-Revised-Fourth-Quarter-Outlook/default.aspx)

## Outcome schedules and values

Periods end each November 30, starting in **2027** and ending in **2036**. FMC has one reportable segment. Within it, **Core** includes the two diamides, the other established products and retained India supply. **New** includes fluindapyr, Isoflex, Dodhylex and any eligible rimisoxafen deliveries. In the cash schedules, other uses include software, restructuring, environmental cash spending and consumption of the Corteva advance. Owner cash equals common net income plus D&A, less capex, working-capital investment and other uses, plus disposal proceeds and net borrowing. In the balance-sheet schedules, net operating assets equal debt plus common equity plus **$28.9 million** of noncontrolling equity in every period. Tables are rounded for display. The script uses unrounded decimals and checks the balance independently for every year and sensitivity. [FMC, FY2025 Form 10-K, Item 1 and Note 20](https://www.sec.gov/Archives/edgar/data/37785/000003778526000041/fmc-20251231.htm) · [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/FMC/FMC-20261201T022936Z-05e8/workings/03-model-dcf.ps1)

### A | Protected Renewal | 0.25

**$28.01 per share**, before and after the equity floor. The explicit owner cash flows contribute **$767.4 million** of present value, the terminal value contributes **$3,514.5 million**, and excess assets contribute **$87.1 million**. Unfloored common equity is **$4,369.0 million**. Early cash is swept to debt. From periods 2 through 5, launches, better production costs and distribution recovery raise gross margin and spread selling costs over more revenue. From period 6, pricing and mix normalize as residual protection fades, even as new-product sales continue growing.

| P | Core | New | Revenue | Growth | Gross profit | SG&A | SBC in SG&A | R&D | EBIT | Margin | Interest | Tax | NCI income | NI common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,121.6 | 415.4 | 3,537.0 | — | 1,380.6 | 567.1 | 24.8 | 258.6 | 555.0 | 15.69% | 286.2 | 34.9 | 2.1 | 231.7 |
| 2 | 3,177.8 | 535.9 | 3,713.7 | 4.99% | 1,507.8 | 579.3 | 26.0 | 274.8 | 653.6 | 17.60% | 264.1 | 54.5 | 2.2 | 332.8 |
| 3 | 3,235.0 | 664.5 | 3,899.5 | 5.00% | 1,622.2 | 604.4 | 27.3 | 284.7 | 733.1 | 18.80% | 258.0 | 71.3 | 2.3 | 401.5 |
| 4 | 3,299.7 | 784.2 | 4,083.8 | 4.73% | 1,723.4 | 624.8 | 28.6 | 294.0 | 804.5 | 19.70% | 236.2 | 90.9 | 2.5 | 475.0 |
| 5 | 3,365.7 | 901.8 | 4,267.5 | 4.50% | 1,809.4 | 648.7 | 29.9 | 303.0 | 857.8 | 20.10% | 222.0 | 108.1 | 2.6 | 525.1 |
| 6 | 3,433.0 | 1,010.0 | 4,443.0 | 4.11% | 1,870.5 | 675.3 | 31.1 | 315.5 | 879.7 | 19.80% | 204.6 | 121.5 | 2.7 | 551.0 |
| 7 | 3,501.7 | 1,100.9 | 4,602.5 | 3.59% | 1,919.3 | 699.6 | 32.2 | 326.8 | 892.9 | 19.40% | 188.2 | 133.9 | 2.8 | 568.0 |
| 8 | 3,564.7 | 1,178.0 | 4,742.6 | 3.04% | 1,958.7 | 725.6 | 33.2 | 336.7 | 896.4 | 18.90% | 171.6 | 145.0 | 2.8 | 577.0 |
| 9 | 3,621.7 | 1,242.7 | 4,864.5 | 2.57% | 1,989.6 | 749.1 | 34.1 | 345.4 | 895.1 | 18.40% | 154.7 | 148.1 | 2.9 | 589.4 |
| 10 | 3,676.0 | 1,298.7 | 4,974.7 | 2.27% | 2,014.8 | 766.1 | 34.8 | 353.2 | 895.4 | 18.00% | 138.4 | 151.4 | 3.0 | 602.6 |

| P | D&A | Capex | Δ trade NWC | Other uses | Disposal cash | Net borrowing | Owner cash | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 155.2 | 91.3 | –68.0 | 205.0 | 300.0 | –458.6 | 0.0 | 0.0 |
| 2 | 152.3 | 104.0 | 40.3 | 181.0 | 0.0 | –159.8 | 0.0 | 0.0 |
| 3 | 152.1 | 113.1 | 37.2 | 147.0 | 0.0 | –256.3 | 0.0 | 0.0 |
| 4 | 151.1 | 122.5 | 58.2 | 125.0 | 0.0 | –176.2 | 144.2 | 100.9 |
| 5 | 151.5 | 128.0 | 52.9 | 124.0 | 0.0 | –204.4 | 167.2 | 107.0 |
| 6 | 151.1 | 135.5 | 49.0 | 118.0 | 0.0 | –194.7 | 204.8 | 119.8 |
| 7 | 149.6 | 142.7 | 42.4 | 115.0 | 0.0 | –204.7 | 212.9 | 114.0 |
| 8 | 147.0 | 147.0 | 34.7 | 76.0 | 0.0 | –231.5 | 234.8 | 115.0 |
| 9 | 145.9 | 153.2 | 27.6 | 71.0 | 0.0 | –240.9 | 242.6 | 108.6 |
| 10 | 144.3 | 159.2 | 22.9 | 66.1 | 0.0 | –249.3 | 249.4 | 102.1 |

| P | Trade NWC | Productive assets | Environmental reserve | Restructuring reserve | Corteva advance | Net operating assets | Debt | Common equity | Capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,326.4 | 2,393.9 | 594.1 | 42.2 | 200.0 | 3,838.0 | 3,719.1 | 90.0 | 3,838.0 |
| 2 | 1,366.6 | 2,356.7 | 514.1 | 0.0 | 185.0 | 3,978.2 | 3,559.3 | 390.0 | 3,978.2 |
| 3 | 1,403.8 | 2,329.7 | 439.1 | 0.0 | 150.0 | 4,098.4 | 3,303.0 | 766.5 | 4,098.4 |
| 4 | 1,462.0 | 2,314.1 | 367.1 | 0.0 | 110.0 | 4,253.0 | 3,126.8 | 1,097.3 | 4,253.0 |
| 5 | 1,514.9 | 2,304.6 | 297.1 | 0.0 | 70.0 | 4,406.4 | 2,922.4 | 1,455.2 | 4,406.4 |
| 6 | 1,563.9 | 2,304.1 | 229.1 | 0.0 | 35.0 | 4,557.9 | 2,727.7 | 1,801.3 | 4,557.9 |
| 7 | 1,606.3 | 2,312.1 | 164.1 | 0.0 | 0.0 | 4,708.3 | 2,523.0 | 2,156.4 | 4,708.3 |
| 8 | 1,641.0 | 2,328.1 | 104.1 | 0.0 | 0.0 | 4,819.0 | 2,291.5 | 2,498.6 | 4,819.0 |
| 9 | 1,668.5 | 2,351.4 | 49.1 | 0.0 | 0.0 | 4,924.9 | 2,050.6 | 2,845.4 | 4,924.9 |
| 10 | 1,691.4 | 2,383.4 | 0.0 | 0.0 | 0.0 | 5,028.8 | 1,801.3 | 3,198.6 | 5,028.8 |

### B | Competitive Reset | 0.45

**$13.13 per share**, before and after the floor. Present values are **$309.7 million** for explicit owner cash and **$1,651.7 million** for the terminal value. Adding excess assets gives **$2,048.5 million** of unfloored common equity. The channel operates again at lower net prices. Periods 2 through 5 gain margin as sites close and lower-cost supply replaces them. From period 6, generics and the slower launch mix give back part of that improvement. This case needs an amended test or replacement facility. The period-2 debt-to-EBITDA proxy is **5.7×** ahead of the scheduled December 2028 **4.50×** test. The proxy uses model EBITDA and differs from lender-defined EBITDA. The gap is material even after the cash sweeps. [FMC, April 2026 credit amendment, §6.1](https://www.sec.gov/Archives/edgar/data/37785/000119312526163937/d81650dex101.htm) · [FMC, October 15 commercial update, lender discussion](https://investors.fmc.com/news/news-details/2026/FMC-Corporation-Provides-Update-to-Third-Quarter-Expectations-and-Announces-Comprehensive-Commercial-Actions-to-Expedite-Return-to-Growth/default.aspx)

| P | Core | New | Revenue | Growth | Gross profit | SG&A | SBC in SG&A | R&D | EBIT | Margin | Interest | Tax | NCI income | NI common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,077.8 | 310.3 | 3,388.1 | — | 1,287.1 | 552.2 | 23.7 | 247.4 | 487.4 | 14.39% | 286.2 | 26.2 | 2.0 | 173.1 |
| 2 | 3,062.4 | 360.0 | 3,422.4 | 1.01% | 1,307.4 | 551.0 | 24.0 | 249.8 | 506.5 | 14.80% | 281.9 | 31.4 | 2.1 | 191.1 |
| 3 | 3,080.8 | 414.0 | 3,494.8 | 2.11% | 1,352.5 | 559.2 | 24.5 | 251.6 | 541.7 | 15.50% | 302.7 | 35.8 | 2.1 | 201.0 |
| 4 | 3,111.6 | 463.6 | 3,575.2 | 2.30% | 1,394.3 | 568.5 | 25.0 | 253.8 | 572.0 | 16.00% | 297.9 | 43.9 | 2.1 | 228.1 |
| 5 | 3,152.0 | 505.4 | 3,657.4 | 2.30% | 1,433.7 | 577.9 | 25.6 | 256.0 | 599.8 | 16.40% | 291.7 | 52.4 | 2.2 | 253.5 |
| 6 | 3,199.3 | 543.3 | 3,742.6 | 2.33% | 1,463.4 | 591.3 | 26.2 | 262.0 | 610.0 | 16.30% | 281.3 | 59.2 | 2.2 | 267.4 |
| 7 | 3,247.3 | 575.9 | 3,823.2 | 2.15% | 1,487.2 | 606.0 | 26.8 | 267.6 | 613.6 | 16.05% | 272.7 | 64.8 | 2.3 | 273.8 |
| 8 | 3,292.8 | 604.7 | 3,897.4 | 1.94% | 1,508.3 | 619.7 | 27.3 | 272.8 | 615.8 | 15.80% | 262.5 | 70.7 | 2.3 | 280.3 |
| 9 | 3,335.6 | 630.7 | 3,966.2 | 1.77% | 1,523.0 | 630.6 | 27.8 | 277.6 | 614.8 | 15.50% | 252.2 | 76.1 | 2.4 | 284.0 |
| 10 | 3,375.6 | 654.6 | 4,030.2 | 1.61% | 1,539.6 | 640.8 | 28.2 | 282.1 | 616.6 | 15.30% | 245.2 | 78.0 | 2.4 | 291.0 |

| P | D&A | Capex | Δ trade NWC | Other uses | Disposal cash | Net borrowing | Owner cash | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 155.2 | 82.6 | –73.0 | 209.0 | 300.0 | –393.3 | 16.5 | 15.1 |
| 2 | 148.9 | 87.3 | –3.7 | 174.0 | 0.0 | –70.1 | 12.4 | 10.3 |
| 3 | 145.0 | 92.6 | 17.4 | 115.0 | 0.0 | –102.9 | 18.2 | 13.9 |
| 4 | 141.2 | 96.5 | 23.6 | 112.0 | 0.0 | –75.5 | 61.7 | 43.2 |
| 5 | 137.2 | 98.8 | 27.6 | 110.0 | 0.0 | –84.9 | 69.5 | 44.4 |
| 6 | 131.0 | 102.9 | 28.5 | 114.0 | 0.0 | –84.1 | 68.8 | 40.3 |
| 7 | 126.2 | 107.0 | 26.6 | 111.0 | 0.0 | –85.4 | 69.9 | 37.4 |
| 8 | 120.8 | 109.1 | 24.1 | 106.0 | 0.0 | –89.0 | 72.8 | 35.7 |
| 9 | 115.0 | 113.0 | 21.9 | 102.0 | 0.0 | –89.2 | 73.0 | 32.7 |
| 10 | 110.8 | 116.9 | 24.0 | 61.1 | 0.0 | –109.9 | 90.0 | 36.8 |

| P | Trade NWC | Productive assets | Environmental reserve | Restructuring reserve | Corteva advance | Net operating assets | Debt | Common equity | Capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,321.4 | 2,384.2 | 594.1 | 37.2 | 200.0 | 3,828.2 | 3,784.4 | 14.9 | 3,828.2 |
| 2 | 1,317.6 | 2,331.6 | 514.1 | 0.0 | 200.0 | 3,889.1 | 3,714.4 | 145.8 | 3,889.1 |
| 3 | 1,335.0 | 2,289.1 | 439.1 | 0.0 | 200.0 | 3,939.0 | 3,611.4 | 298.7 | 3,939.0 |
| 4 | 1,358.6 | 2,254.5 | 367.1 | 0.0 | 170.0 | 4,029.9 | 3,536.0 | 465.1 | 4,029.9 |
| 5 | 1,386.2 | 2,226.1 | 297.1 | 0.0 | 140.0 | 4,129.1 | 3,451.1 | 649.1 | 4,129.1 |
| 6 | 1,414.7 | 2,209.0 | 229.1 | 0.0 | 105.0 | 4,243.6 | 3,367.0 | 847.7 | 4,243.6 |
| 7 | 1,441.3 | 2,200.9 | 164.1 | 0.0 | 70.0 | 4,362.1 | 3,281.6 | 1,051.6 | 4,362.1 |
| 8 | 1,465.4 | 2,200.2 | 104.1 | 0.0 | 35.0 | 4,480.5 | 3,192.6 | 1,259.1 | 4,480.5 |
| 9 | 1,487.3 | 2,210.2 | 49.1 | 0.0 | 0.0 | 4,602.4 | 3,103.4 | 1,470.1 | 4,602.4 |
| 10 | 1,511.3 | 2,228.2 | 0.0 | 0.0 | 0.0 | 4,693.6 | 2,993.5 | 1,671.2 | 4,693.6 |

### C | Strategic Sale | 0.05

**$11.39 per share**, before and after the floor. A solvent buyer closes at the end of period 2. At **8.0×** period-3 EBITDA, enterprise consideration is **$6,412.1 million**. Deducting **$3,716.2 million** of debt, **$514.1 million** of environmental reserves, **$190.0 million** of remaining advance obligations and **$28.9 million** of noncontrolling interests gives **$1,962.9 million** to common at closing. Its PV is **$1,641.9 million**. Pre-close owner cash contributes **$47.5 million** of PV and opening excess assets contribute **$87.1 million**, for unfloored equity of **$1,776.5 million**. The buyer’s period-3 to period-10 operating schedule uses predecessor book values. The original holders receive the sale consideration and the two pre-close cash flows. A buyer’s later operating or terminal cash goes to the buyer.

| P | Core | New | Revenue | Growth | Gross profit | SG&A | SBC in SG&A | R&D | EBIT | Margin | Interest | Tax | NCI income | NI common |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,095.3 | 349.7 | 3,445.1 | — | 1,326.7 | 558.5 | 24.1 | 251.7 | 516.5 | 14.99% | 286.2 | 29.9 | 2.1 | 198.4 |
| 2 | 3,126.3 | 426.7 | 3,553.0 | 3.13% | 1,385.7 | 568.5 | 24.9 | 262.9 | 554.3 | 15.60% | 278.1 | 38.7 | 2.1 | 235.4 |
| 3 | 3,173.2 | 503.5 | 3,676.7 | 3.48% | 1,481.7 | 558.9 | 25.7 | 268.4 | 654.4 | 17.80% | 250.8 | 64.6 | 2.2 | 336.8 |
| 4 | 3,230.3 | 579.0 | 3,809.3 | 3.61% | 1,573.2 | 567.6 | 26.7 | 274.3 | 731.4 | 19.20% | 243.1 | 83.0 | 2.3 | 403.0 |
| 5 | 3,294.9 | 654.3 | 3,949.2 | 3.67% | 1,646.8 | 580.5 | 27.6 | 280.4 | 785.9 | 19.90% | 231.3 | 99.8 | 2.4 | 452.4 |
| 6 | 3,354.2 | 719.7 | 4,073.9 | 3.16% | 1,690.7 | 602.9 | 28.5 | 289.2 | 798.5 | 19.60% | 218.0 | 110.3 | 2.4 | 467.7 |
| 7 | 3,414.6 | 777.3 | 4,191.9 | 2.90% | 1,727.0 | 624.6 | 29.3 | 297.6 | 804.8 | 19.20% | 207.2 | 119.5 | 2.5 | 475.6 |
| 8 | 3,472.6 | 823.9 | 4,296.5 | 2.50% | 1,757.3 | 644.5 | 30.1 | 305.1 | 807.8 | 18.80% | 197.8 | 122.0 | 2.6 | 485.4 |
| 9 | 3,528.2 | 865.1 | 4,393.3 | 2.25% | 1,783.7 | 663.4 | 30.8 | 311.9 | 808.4 | 18.40% | 186.6 | 127.5 | 2.6 | 491.7 |
| 10 | 3,581.1 | 899.7 | 4,480.8 | 1.99% | 1,805.8 | 676.6 | 31.4 | 318.1 | 811.0 | 18.10% | 175.3 | 130.3 | 2.7 | 502.7 |

| P | D&A | Capex | Δ trade NWC | Other uses | Disposal cash | Net borrowing | Owner cash | PV to original holders before consideration |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 155.2 | 87.0 | –64.6 | 205.0 | 300.0 | –394.7 | 31.6 | 28.9 |
| 2 | 151.0 | 95.9 | 20.3 | 181.0 | 0.0 | –66.9 | 22.3 | 18.6 |
| 3 | 147.1 | 106.6 | 10.2 | 159.0 | 0.0 | –114.4 | 93.6 | — |
| 4 | 144.8 | 114.3 | 26.2 | 136.0 | 0.0 | –149.2 | 122.1 | — |
| 5 | 142.2 | 118.5 | 35.1 | 124.0 | 0.0 | –174.3 | 142.6 | — |
| 6 | 138.5 | 124.3 | 32.7 | 123.0 | 0.0 | –139.5 | 186.8 | — |
| 7 | 134.1 | 129.9 | 29.5 | 120.0 | 0.0 | –141.7 | 188.6 | — |
| 8 | 133.2 | 133.2 | 28.5 | 75.0 | 0.0 | –170.0 | 211.9 | — |
| 9 | 131.8 | 138.4 | 29.7 | 71.0 | 0.0 | –171.4 | 213.0 | — |
| 10 | 129.9 | 141.1 | 26.2 | 65.1 | 0.0 | –180.1 | 220.1 | — |

| P | Trade NWC | Productive assets | Environmental reserve | Restructuring reserve | Corteva advance | Net operating assets | Debt | Common equity | Capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,329.8 | 2,389.6 | 594.1 | 42.2 | 200.0 | 3,837.0 | 3,783.0 | 25.1 | 3,837.0 |
| 2 | 1,350.1 | 2,345.5 | 514.1 | 0.0 | 190.0 | 3,945.5 | 3,716.2 | 200.4 | 3,945.5 |
| 3 | 1,360.4 | 2,319.0 | 439.1 | 0.0 | 160.0 | 4,034.3 | 3,601.8 | 403.6 | 4,034.3 |
| 4 | 1,386.6 | 2,302.6 | 367.1 | 0.0 | 120.0 | 4,156.0 | 3,452.6 | 674.6 | 4,156.0 |
| 5 | 1,421.7 | 2,292.9 | 297.1 | 0.0 | 80.0 | 4,291.5 | 3,278.3 | 984.3 | 4,291.5 |
| 6 | 1,454.4 | 2,293.6 | 229.1 | 0.0 | 40.0 | 4,432.9 | 3,138.8 | 1,265.2 | 4,432.9 |
| 7 | 1,483.9 | 2,304.4 | 164.1 | 0.0 | 0.0 | 4,578.2 | 2,997.1 | 1,552.2 | 4,578.2 |
| 8 | 1,512.4 | 2,319.4 | 104.1 | 0.0 | 0.0 | 4,681.7 | 2,827.1 | 1,825.7 | 4,681.7 |
| 9 | 1,542.0 | 2,342.0 | 49.1 | 0.0 | 0.0 | 4,789.0 | 2,655.7 | 2,104.4 | 4,789.0 |
| 10 | 1,568.3 | 2,369.2 | 0.0 | 0.0 | 0.0 | 4,891.5 | 2,475.6 | 2,387.0 | 4,891.5 |

### D | Creditor Restructuring | 0.25

**$0.00 per share** after the floor. The unfloored residual is **–$2,044.5 million** at the end of period 2, or **–$1,710.1 million present value and –$10.96 per share**. The middle case is an operating sale through a restructuring. The claims table shows the amounts deducted in valuing common. The environmental set-aside is an estate cost assumption. Actual creditor allocation would depend on the process and collateral.

| Recovery bridge | Amount |
|---|---:|
| Crop protection business sold as a going concern, $420.0 EBITDA × 6.0 | 2,520.0 |
| India and Delaware net proceeds, $175.0 + $90.0 | 265.0 |
| Opening excess cash available to the estate | 87.1 |
| **Available estate value** | **2,872.1** |
| DIP and administration | –90.0 |
| Secured notes and revolver, $1,200.0 + $150.0 | –1,350.0 |
| Corteva secured refund provision | –200.0 |
| Environmental estate set-aside | –420.0 |
| Remaining senior and other debt | –2,077.7 |
| Subordinated notes | –750.0 |
| Noncontrolling interests | –28.9 |
| **Unfloored residual at event** | **–2,044.5** |

### Terminal calculation

FMC’s own adjusted ROIC was **8.29% in FY2025** and **–3.20% TTM to September 2026**. Weigh identified finite legal protection and no enduring moat in the going concerns, so **`R = r = 9.34%`** in all three. Period-11 interest is on period-10 ending debt. The base uses the stipulated economic reinvestment formula and `L × net investment` for terminal borrowing. The ratio-based invested dollars show the difference between extending the physical spending schedule and imposing the required return on incremental capital. [FMC, FY2025 Form 10-K, MD&A ROIC reconciliation](https://www.sec.gov/Archives/edgar/data/37785/000003778526000041/fmc-20251231.htm) · [FMC, September 2026 Form 10-Q, MD&A ROIC reconciliation](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm)

| ID | g | P11 NOPAT | P11 common NI | NOPAT reinvested | Ratio-based net investment | Economic net investment | P11 net borrowing | P11 owner cash | Terminal value to operating owner | PV to FMC holders |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 2.00% | 730.7 | 630.4 | 21.41% | 66.4 | 156.5 | 156.1 | 630.0 | 8,583.3 | 3,514.5 |
| B | 1.75% | 495.7 | 306.4 | 18.74% | 44.8 | 92.9 | 92.7 | 306.2 | 4,033.8 | 1,651.7 |
| C | 2.00% | 657.7 | 525.0 | 21.41% | 59.1 | 140.8 | 140.5 | 524.7 | 7,148.6 | 0.0 |

The opening book financing share is close to 100% because consolidated book equity is close to zero. Applying that share in perpetuity gives **$156.1 million** of initial terminal borrowing in A and **$92.7 million** in B. Debt growing at `g` from the modeled ending balances would initially support **$36.0 million** and **$52.4 million**, respectively. The required terminal formula therefore raises the financing share relative to the end of the explicit forecast. That is a material limitation of the base values. The no-new-borrowing column quantifies the other end of the financing sensitivity.

## Material assumptions and evidence

Sourced inputs are attributed below. Forecasts, haircuts and classifications are judgments. Calculation results are derived. Sources were retrieved November 30, 2026 Central Time. Damodaran’s December 1 observation was visible but dated after valuation. The reviewed evidence did not establish an India or Delaware closing, a new covenant amendment, or a live control bid by the cutoff. The weigh outcomes and weights are unchanged.

| Scope | Assumption and value | Evidence and rationale |
|---|---|---|
| A–D | **Opening cash and leverage.** September cash $735.8 less the verified October dividend $12.6, foreign subsidiary cash $486.1 and a $150 domestic operating minimum leaves $87.1 of excess cash. All foreign cash is kept within operating capital pending evidence of unrestricted excess. The $21.0 investment line stays in operations at book in the balance schedule, with zero separate proceeds. No other October–November cash or debt movement is assumed. Gross book invested capital is $4,177.7 debt plus $9.5 consolidated equity, including noncontrolling interests, matching the scope of the operating accounts. | FMC discloses planned repatriation from some subsidiaries without giving an immediately distributable amount. The October payment is specifically disclosed. The $150 minimum is a seasonal liquidity judgment. [FMC, September Form 10-Q, balance sheet, Notes 9 and 13 and liquidity discussion](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm) |
| A–C | **Operating balance-sheet classification.** Opening trade NWC of $1,394.4 is $1,723.1 receivables + $1,326.5 inventory less $723.9 trade and other payables, $67.8 customer advances, $811.9 rebates and $51.6 vendor guarantees. Supplier finance is within ordinary trade payables. Receivables sales and retained securitization interests are operating and tied to the receivables. Operating leases, including the disclosed $118.6 lease liability and matching use assets, and pension/postretirement obligations of $19.8 remain operating. Other net operating assets of $317.9 include the other asset and liability balances, tax balances, lease positions and retained interests. They are held flat. Environmental, restructuring and Corteva balances are shown separately. Borrowings including the revolver, secured and unsecured notes, foreign debt and the subordinated hybrid are financing. | Productive assets start at $491.9 PP&E plus $1,995.9 net intangibles. India starts at $319.4 held-for-sale assets less $36.8 associated liabilities. Constant operating cash of $636.1 and the net opening accounts yield $4,087.5 of net operating assets against $4,177.7 debt, –$119.1 modeled common equity and $28.9 noncontrolling equity. [FMC, September Form 10-Q, balance sheet and Notes 3, 5, 8, 9, 11, 14, 15, 16 and 18](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm) |
| A–C | **Period 1.** Use 40% of Q4 2026 and 87.6% of fiscal 2027, excluding fiscal December 2027 at 40% of an assumed 31% Q4 sales share. Q4 starts at guidance midpoints of $1,090 revenue and $220 adjusted EBITDA. Judgmental Q4 inputs are $75 new-product revenue, $42 D&A, $185 SG&A and $65 R&D. December contributes $436 revenue and $71.2 EBIT. Fiscal 2027 revenue and EBITDA are $3,540 and $710.2 in A, $3,370 and $633.2 in B, and $3,435 and $666.4 in C. | December allocation reflects the northern customer ordering cycle and the Q4 quarterly mix. Actual monthly results are unavailable. Management’s preliminary fiscal 2027 EBITDA range was $650–730. B falls below it because slower orders and residual generic pricing reduce gross profit. The Q3 impairment and commercial accounting charge stay in the opening books. Existing channel credits affect the working-capital recovery and the new net selling prices. [FMC, October 29 Q4 guidance](https://investors.fmc.com/news/news-details/2026/FMC-Corporation-Reports-Third-Quarter-2026-Results-and-Revised-Fourth-Quarter-Outlook/default.aspx) · [FMC, October 30 remarks, slides 3–8 and 10](https://s21.q4cdn.com/968238644/files/content_files/FMC-3Q26-Earnings_Transcript-as-Prepared.pdf) |
| A–C | **Sales and margins.** In A, the new-product basket grows 29% in period 2, then slows to 4.5% in period 10 as launch markets mature. In B it starts at 16% and slows to 3.8%, while core sales fall 0.5% in period 2 before recovering to low nominal growth. C assumes buyer integration from period 3, with new-product growth beginning at 22% in period 2 and fading to 4.0%. Period-5 gross margins are 42.4%, 39.2% and 41.7%, fading to 40.5%, 38.2% and 40.3%. Period-10 SG&A is 15.4%, 15.9% and 15.1%, and R&D is 7.1%, 7.0% and 7.1%, respectively. | FMC gross margins were 40.8% in FY2023, 38.8% in FY2024 and 37.0% on reported FY2025 revenue, about 41% in FY2025 excluding India sale-preparation effects. The temporary uplift rests on production shifts and differentiated mix. B retains less of the gross profit under generic competition. C embeds distribution and overhead savings after closing along with integration spending. SBC remains expensed in SG&A at 0.7% of revenue. NCI income is 0.06% of revenue. [FMC, FY2025 Form 10-K, Items 1 and 7–8](https://www.sec.gov/Archives/edgar/data/37785/000003778526000041/fmc-20251231.htm) · [FMC, FY2025 shareholder letter, launch sales](https://www.sec.gov/Archives/edgar/data/37785/000130817926000058/fmc015327-ars.pdf#page=2) · [European Commission, bixlozone Regulation 2026/747](https://eur-lex.europa.eu/eli/reg_impl/2026/747/oj/eng) · [Syngenta, 9M 2026 results, Crop Protection](https://www.syngentagroup.com/newsroom/2026/syngenta-group-reports-9m-2026-results-higher-profitability) |
| A–C | **Physical and working-capital reinvestment.** December capex is 40% of the $20.3 remaining at the $50 FY2026 guidance midpoint. Fiscal 2027 capex is $95 / $85 / $90 and D&A $158. Period-10 capex and D&A ratios are **3.20% / 2.90%** in A, **2.90% / 2.75%** in B and **3.15% / 2.90%** in C. Trade NWC falls from 37.5% / 39.0% / 38.6% of period-1 sales to 34.0% / 37.5% / 35.0% in period 10. Software and similar capitalized work range from $10–17 / $9–12 / $10–16 a year. | FY2021–25 capex ranged from $67.9 to $142.3. Late capex covers maintenance and selected capacity as sales grow. D&A falls as historical acquired intangibles and exited equipment run off. Working capital gradually improves through tighter ordering, receivable collection and less rebate-driven inventory. The ratio still entails a seasonal cash build. Nufarm provides a directional working-capital precedent. [FMC, FY2023 Form 10-K, cash-flow statements](https://www.sec.gov/Archives/edgar/data/37785/000003778524000033/fmc-20231231.htm) · [FMC, FY2025 Form 10-K, cash flows and Note 21](https://www.sec.gov/Archives/edgar/data/37785/000003778526000041/fmc-20251231.htm) · [FMC, September Form 10-Q, capex outlook and Notes 4–8](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm) · [Nufarm, FY2026 Annual Report, working-capital discussion](https://cdn.nufarm.com/wp-content/uploads/2026/11/26082505/Annual-Report-2026-7-vFinal-For-Company-Website_251126.pdf) |
| A–C | **Disposals and retained obligations.** P1 net proceeds are $200 from India and $100 from Delaware, both swept to debt. Remove $282.6 India book assets net of associated liabilities and an assumed $40 Delaware book basis. Rent and ongoing stewardship are embedded in operating costs. Cash settlement of the opening $679.1 environmental reserve runs $85 / $80 / $75 / $72 / $70 / $68 / $65 / $60 / $55 / $49.1. Restructuring cash is $110 / $75 / $25 in A, $115 / $85 / $30 in B and $110 / $80 / $40 / $10 in C, then zero. Spending above the opening restructuring reserve is expensed in the equity roll as a nonrecurring cost and appears in owner cash. The $200 Corteva advance is consumed when modeled deliveries occur, in periods 2–7 in A and C and 4–9 in B. | The two sale amounts are judgments against the $252 India headline consideration and $114 Delaware gross. The environmental schedule spends the booked reserve across the explicit period. Site or litigation costs above it could reduce value. The advance was already received and pledged refund terms apply. The model assumes delivery discharges it in A–C. [FMC, September Form 10-Q, Notes 1, 3, 8 and 11 and MD&A cash needs](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm) · [Crystal Crop, November 20 prospectus, Risk Factor 10](https://www.sebi.gov.in/sebi_data/attachdocs/nov-2026/1795431548597.pdf#page=46) · [FMC, Delaware Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/37785/000003778526000114/fmc-20260618.htm) · [FMC, June credit amendment, Corteva refund and lien](https://www.sec.gov/Archives/edgar/data/37785/000119312526279416/d123428dex101.htm) |
| A–C | **Cash taxes.** Use the normalized tax expense as cash tax. Rates start at 13% and progress by about a point per period, reaching 20% in A, 21% in B and 20.5% in C. No separate deferred-tax realization or new cash benefit from modeled losses is credited. | FY2023–25 adjusted effective rates were 14.5%, 10.9% and 13.0%. Cash taxes were $180.1, $156.3 and $196.1, and $36.8 in 9M26. The U.S. federal statutory rate is 21%. FY2025 tax-effected state and foreign loss carryforwards were $21.6 and $337.6, with $1,116.5 of other credit carryforwards. Q3 2026 included $808.8 of valuation-allowance revisions. Jurisdictional utilization is unavailable. Lower early rates reflect the recent adjusted tax mix and limited practical use of tax attributes, with the fade recognizing the risk of expiry and reduced realizability. [FMC, FY2025 Form 10-K, Item 7 tax reconciliation and Note 11](https://www.sec.gov/Archives/edgar/data/37785/000003778526000041/fmc-20251231.htm) · [FMC, September Form 10-Q, Note 16 and MD&A cash flows](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm) |
| A–C | **Debt and owner funding.** Charge interest on opening principal at 6.85% in P1. Subsequent modeled rates peak at 7.25% in A and 8.25% in B, then reach 6.75% and 7.90%. C uses 7.35% pre-close in P2 and 6.60% by P10 under a funded buyer. Sweep 100% of positive cash before financing in A through P3, 85% in B through P3, and 75% in C through closing, then 55% in each. Incremental year-end borrowing is zero through P5. From P6, A and C can draw up to $25 and $40 a year, respectively, subject to positive investment and a 3.75× EBITDA ceiling. B has zero incremental year-end borrowing. Temporary seasonal draws and existing maturity refinancing can occur. Owner shortfalls enter as negative owner cash at `r`, with shares held constant. | The current debt mix includes 8.0% new secured debt and 8.45% hybrid debt, alongside lower-coupon senior notes. The published unused revolver was $1,661.4, subject to facility terms and covenants. A’s period-2 and period-3 leverage proxies are about 4.4× and 3.7× after sweeps. B requires continued lender consent or new facility terms and C requires acquisition financing. No such future agreements are treated as signed. [FMC, September Form 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm) · [FMC, April credit amendment, §6.1](https://www.sec.gov/Archives/edgar/data/37785/000119312526163937/d81650dex101.htm) · [S&P Global Ratings, November 5 action, rationale and liquidity](https://spratings.spglobal.com/ratings/%5Blang%5D/regulatory/article/-/view/type/HTML/id/3655102) |
| A–C | **Long-run growth.** A and C use 2.00% nominal, and B uses 1.75%. Period-10 growth is within 0.27 percentage points of `g` in each case. Terminal margins carry forward the mature cost structures and remaining differentiation supported by the forecast. | The Federal Reserve’s longer-run inflation objective is 2%. With an established crop-input market and continuing generic erosion, I assume mature nominal growth near that anchor and slightly below it in B. [Federal Reserve, July 2026 Monetary Policy Report, longer-run goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm) · [FMC, FY2025 Form 10-K, Item 1A, generic competition](https://www.sec.gov/Archives/edgar/data/37785/000003778526000041/fmc-20251231.htm) |
| C | **Transaction pricing.** The period-2 sale uses an 8.0× multiple on the first buyer year’s $801.5 EBITDA, after the beginning of integration. The comparison is Arysta at $4,200 enterprise value and $424 trailing EBITDA excluding synergies, or 9.91×. | The lower multiple reflects weaker standalone credit, legacy patent erosion, integration and execution risk. It is a transaction assumption, independent of the Tessenderlo entry price. The 13D and standstill support keeping the sale case conditional. [UPL, February 2019 investor presentation, Arysta transaction and LTM EBITDA](https://www.upl-ltd.com/financial_result_and_report_pdfs/ie19UFC0RCXqyQTtA3oLhv6Y5SrfnxjANrG2DYKx/Investor_Presentation_February_2019.pdf#page=23) · [Tessenderlo and Luc Tack, Schedule 13D, Item 4](https://www.sec.gov/Archives/edgar/data/37785/000114036126037699/xslSCHEDULE_13D_X02/primary_doc.xml) |
| D | **Recovery judgments.** Period-2 distressed sale at $420 EBITDA and 6.0×, with discounted disposal realizations, $90 process and DIP costs, $420 environmental set-aside, and the full $200 Corteva claim. Hold total funded claims at September carrying debt for the waterfall. | $420 reflects interrupted orders and lost purchasing and production leverage against FMC’s $618.1 trailing adjusted EBITDA before the reset charge. The 6.0× multiple is a further discount to the solvent acquisition case. Actual allowed claims could differ from carrying amounts. The valuation deficit is well ahead of common in the capital structure. [FMC, September Form 10-Q, Notes 9 and 11 and adjusted EBITDA](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm) · [FMC, June credit amendment, Corteva lien](https://www.sec.gov/Archives/edgar/data/37785/000119312526279416/d123428dex101.htm) · [Chemtura, March 2009 Form 10-Q, trade credit and Chapter 11](https://www.sec.gov/Archives/edgar/data/1091862/000110465909031120/a09-11511_110q.htm) |

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| A | 18.00% | A higher share of commercially established differentiated products, lower-cost production, and sustained R&D. Period-10 capex exceeds D&A after the transition. | None | 9.34% | None at `r` |
| B | 15.30% | Competitive legacy net prices, a lower-cost footprint and a smaller mix contribution from launches. Capex and D&A converge near their mature ratios. | None | 9.34% | None at `r` |
| C | 18.10% | Buyer distribution and overhead efficiencies survive integration. Competition limits price and mix benefits. | None | 9.34% | None at `r` |

## Sensitivities

Values are floored USD per share. The discount-rate cases use **8.34%** and **10.34%**, with `R` moving with `r`. The no-new-borrowing case allows refinancing of existing debt and keeps cash sweeps. The pre-fade case holds period-5 ratios from period 6 onward. In A these are **20.10% EBIT, 3.00% capex, 3.55% D&A and 35.50% trade NWC**. In B they are **16.40%, 2.70%, 3.75% and 37.90%**. In C they are **19.90%, 3.00%, 3.60% and 36.00%**. C closes before either operating sensitivity changes the cash or consideration to original holders.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $34.40 | $23.28 | $22.30 | $31.76 |
| B | $16.03 | $10.98 | $9.93 | $14.96 |
| C | $11.59 | $11.19 | $11.39 | $11.39 |
| D | $0.00 | $0.00 | $0.00 | N/A |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Protected Renewal | 0.25 | $28.01 |
| B | Competitive Reset | 0.45 | $13.13 |
| C | Strategic Sale | 0.05 | $11.39 |
| D | Creditor Restructuring | 0.25 | $0.00 |
| **Total** | **Probability-weighted model value** | **1.00** | **$13.48** |