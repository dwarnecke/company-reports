**\(r=0.0934=0.0493+0.0441\)**, using the [U.S. Treasury nominal 10-year par yield, November 30, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) and [Aswath Damodaran’s November 1, 2026 implied U.S. ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm). **Valuation date November 30, 2026 · 24.186 billion diluted shares · $133.516 billion estimated excess assets for A–E · \(L=32.371/144.095\), or 22.4650% displayed · USD billions except per-share values and stated ratios.** [NVIDIA, Q3 FY27 Supplemental Financial Information, pp. 1–2 and 5–6](https://investor.nvidia.com/files/doc_financials/2027/Q327/Supplemental-Financial-Information-NVDA-2027-Q3.pdf)

## Outcome schedules

**Probability-weighted value is $286.73 per share.** The model retains all six Weigh outcomes and their probabilities. NVIDIA’s raised FY28 outlook anchors A. B–E depart from that outlook as their respective causes take effect. All sources were retrieved November 30, 2026. Forecasts and recovery inputs are judgments. Schedule outputs are derived. The October financials are the unaudited exhibits furnished with the November 17 Form 8-K. The share count is the latest reported quarterly diluted weighted average and serves as a valuation-date proxy. [NVIDIA, November 17 Form 8-K, Item 2.02](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/nvda-20261117.htm) · [NVIDIA, November 17 earnings call, FY28 outlook, pp. 3 and 7](https://s201.q4cdn.com/141608511/files/content_files/NVDA-3Q27-Earnings-Transcript.pdf)

Period 1 ends November 30, 2027. The remaining periods end each November 30 through 2036. Period 1 includes **$82.245 billion** from the remaining 62 days of FY27 Q4, plus the first three quarters of FY28 and 30 days of FY28 Q4. Full FY28 estimates for A–E are **$741, $692, $668, $613 and $644 billion**, respectively. The portions falling in period 1 are **$599.225, $562.291, $546.335, $505.747 and $528.033 billion**. NVIDIA’s FY27 Q4 outlook was $130 billion on a 14-week quarter, with gross margin of 71%–72%, operating expenses of approximately $11 billion and zero China Data Center compute revenue assumed. NVIDIA’s call indicated about 75% FY28 growth from its higher FY27 base and 72%–73% gross margin. [NVIDIA, Q3 FY27 CFO Commentary, Outlook](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm) · [NVIDIA, November 17 earnings call, pp. 3 and 7](https://s201.q4cdn.com/141608511/files/content_files/NVDA-3Q27-Earnings-Transcript.pdf)

The October 25 operating balance sheet was **$216.260 billion of assets**, funded by **$72.165 billion of operating liabilities**, **$32.371 billion of debt** and **$111.724 billion of operating equity**. The estimated November 30 opening balances are **$222.011 billion**, **$74.482 billion**, **$32.371 billion** and **$115.159 billion**, respectively. October adjusted excess assets of **$120.981 billion** rise by **$21.286 billion** of estimated owner cash generated through November 30 and fall by **$8.752 billion** of estimated elapsed-period repurchases. The December dividend remains a post-valuation distribution. The November bridge is an estimate and leaves the securities portfolio at its October composition because November balances, unsettled trades and individual investment cash movements could not be verified. [NVIDIA, Q3 FY27 Supplemental Financial Information, pp. 2–6](https://investor.nvidia.com/files/doc_financials/2027/Q327/Supplemental-Financial-Information-NVDA-2027-Q3.pdf) · [NVIDIA, Q3 FY27 earnings release, dividend announcement](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27pr.htm)

In the schedules, C&N is Compute & Networking. Tax is the normalized book provision. Specified below-EBIT cash losses are shown separately and reduce net income. Positive working-capital use consumes cash. Negative new debt is a repayment. Operating assets equal operating liabilities plus financial debt plus operating equity before display rounding. Owner cash includes any required equity funding as a negative amount. The [PowerShell model](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261130T211023Z-cc9a/workings/03-model-dcf.ps1) prints the account-level balances and checks the opening reconciliation, every operating capital and equity roll-forward, and the terminal growth constraint.

### A · Integrated Platform

**$393.34 per share**, both unfloored and floored. Explicit cash flows contribute **$3,711.226 billion** of present value and the terminal value contributes **$5,668.478 billion**, before excess assets. The modeled FY28 growth rate of **74.90%** follows management’s outlook. Deployments and networking and CPU content sustain growth through P5. From P6, a larger installed base and slower incremental content growth reduce the growth rate. Initial Rubin scale helps gross margin through P3. Lower system pricing power and a rising engineering and support burden bring operating margin to **54.39%** by P10. [NVIDIA, November 17 earnings call, outlook and UBS pricing Q&A](https://s201.q4cdn.com/141608511/files/content_files/NVDA-3Q27-Earnings-Transcript.pdf) · [Anthropic, final prospectus, Business, NVIDIA GPU access and engineering collaboration](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm)

| P | C&N | Graphics | Revenue | Growth % | Gross % | R&D | SG&A | EBIT | EBIT % | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 636.5 | 44.9 | 681.5 | — | 72.3 | 47.6 | 11.5 | 433.9 | 63.7 | 1.4 | 75.7 | 356.8 |
| 2 | 843.4 | 49.4 | 892.8 | 31.0 | 73.1 | 67.0 | 16.1 | 569.6 | 63.8 | 2.5 | 102.1 | 465.1 |
| 3 | 1036.1 | 53.2 | 1089.3 | 22.0 | 73.1 | 88.2 | 20.7 | 687.6 | 63.1 | 3.1 | 126.6 | 557.8 |
| 4 | 1228.4 | 56.3 | 1284.7 | 17.9 | 72.3 | 111.8 | 25.7 | 790.8 | 61.6 | 3.8 | 149.5 | 637.5 |
| 5 | 1404.4 | 59.4 | 1463.9 | 13.9 | 71.3 | 134.7 | 30.7 | 877.7 | 60.0 | 4.5 | 170.3 | 702.9 |
| 6 | 1561.5 | 62.4 | 1623.9 | 10.9 | 70.3 | 154.3 | 35.7 | 952.0 | 58.6 | 5.3 | 189.4 | 757.4 |
| 7 | 1695.8 | 65.2 | 1761.0 | 8.4 | 69.4 | 172.6 | 40.5 | 1008.8 | 57.3 | 6.1 | 200.5 | 802.2 |
| 8 | 1807.0 | 67.8 | 1874.8 | 6.5 | 68.5 | 187.5 | 45.0 | 1052.3 | 56.1 | 7.1 | 209.0 | 836.2 |
| 9 | 1897.7 | 70.4 | 1968.1 | 5.0 | 67.9 | 198.8 | 49.2 | 1087.6 | 55.3 | 8.3 | 215.9 | 863.4 |
| 10 | 1973.9 | 72.8 | 2046.7 | 4.0 | 67.1 | 208.8 | 51.2 | 1113.2 | 54.4 | 9.7 | 220.7 | 882.8 |

| P | D&A | Capex | WC use | Other investment | Net investment | New debt | Owner cash | Op. assets | Op. liabilities | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8.7 | 24.2 | 63.6 | 5.3 | 84.4 | 19.0 | 291.4 | 357.9 | 126.0 | 51.3 | 180.6 |
| 2 | 14.3 | 32.1 | 21.1 | 7.1 | 46.1 | 10.3 | 429.3 | 424.1 | 146.1 | 61.7 | 216.3 |
| 3 | 20.7 | 41.4 | 20.5 | 8.7 | 49.9 | 11.2 | 519.1 | 498.0 | 170.1 | 72.9 | 255.0 |
| 4 | 28.3 | 51.4 | 22.5 | 10.3 | 55.9 | 12.6 | 594.2 | 580.5 | 196.7 | 85.4 | 298.3 |
| 5 | 35.1 | 61.5 | 15.6 | 11.7 | 53.6 | 12.1 | 661.3 | 659.5 | 222.1 | 97.5 | 339.9 |
| 6 | 42.2 | 69.8 | 17.6 | 23.6 | 68.8 | 15.5 | 704.1 | 750.0 | 243.8 | 112.9 | 393.3 |
| 7 | 49.3 | 77.5 | 13.4 | 38.9 | 80.5 | 18.1 | 739.8 | 850.7 | 264.0 | 131.0 | 455.7 |
| 8 | 54.4 | 82.5 | 9.3 | 57.2 | 94.6 | 21.3 | 762.8 | 962.4 | 281.1 | 152.3 | 529.0 |
| 9 | 59.0 | 86.6 | 5.7 | 78.0 | 111.3 | 25.0 | 777.1 | 1087.9 | 295.3 | 177.3 | 615.3 |
| 10 | 63.4 | 90.1 | 11.3 | 91.9 | 129.9 | 29.2 | 782.1 | 1230.8 | 308.3 | 206.5 | 716.0 |

### B · Custom Silicon

**$240.53 per share**, both unfloored and floored. Explicit cash flows contribute **$2,606.456 billion** and terminal value contributes **$3,077.421 billion** of present value, before excess assets. FY28 growth is **63.33%** as custom silicon takes part of the incremental demand. Through P2 the merchant ramp still supports gross margin. From P3 through P6, displaced rack and networking sales lower the mix while R&D continues. The remaining merchant premium and established CUDA workflows support the **48.64%** P10 operating margin. [Broadcom, April 6 Form 8-K, Item 8.01, Google TPU and networking agreements](https://www.sec.gov/Archives/edgar/data/1730168/000119312526144028/d87999d8k.htm) · [Anthropic, final prospectus, Business, multi-chip compute architecture](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm)

| P | C&N | Graphics | Revenue | Growth % | Gross % | R&D | SG&A | EBIT | EBIT % | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 599.6 | 44.9 | 644.5 | — | 71.6 | 46.7 | 10.9 | 404.1 | 62.7 | 1.4 | 70.5 | 332.2 |
| 2 | 742.1 | 49.4 | 791.5 | 22.8 | 72.1 | 63.3 | 14.2 | 493.3 | 62.3 | 2.3 | 88.4 | 402.6 |
| 3 | 855.3 | 53.2 | 908.4 | 14.8 | 70.9 | 79.0 | 17.3 | 547.6 | 60.3 | 2.9 | 100.8 | 443.9 |
| 4 | 950.2 | 56.3 | 1006.6 | 10.8 | 69.0 | 95.6 | 20.1 | 579.1 | 57.5 | 3.4 | 109.4 | 466.3 |
| 5 | 1026.2 | 59.4 | 1085.7 | 7.9 | 67.0 | 109.7 | 23.9 | 593.5 | 54.7 | 3.9 | 115.0 | 474.6 |
| 6 | 1087.5 | 62.4 | 1149.9 | 5.9 | 65.5 | 123.0 | 26.4 | 603.2 | 52.5 | 4.3 | 119.8 | 479.1 |
| 7 | 1147.3 | 65.2 | 1212.5 | 5.4 | 64.4 | 132.2 | 29.1 | 619.9 | 51.1 | 4.8 | 123.0 | 492.0 |
| 8 | 1198.9 | 67.8 | 1266.8 | 4.5 | 63.7 | 139.3 | 31.7 | 635.5 | 50.2 | 5.4 | 126.0 | 504.1 |
| 9 | 1246.9 | 70.4 | 1317.3 | 4.0 | 63.0 | 146.2 | 34.2 | 649.5 | 49.3 | 6.1 | 128.7 | 514.7 |
| 10 | 1290.5 | 72.8 | 1363.4 | 3.5 | 62.4 | 152.7 | 35.4 | 663.1 | 48.6 | 6.9 | 131.2 | 524.9 |

| P | D&A | Capex | WC use | Other investment | Net investment | New debt | Owner cash | Op. assets | Op. liabilities | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8.2 | 22.9 | 54.6 | 4.4 | 73.8 | 16.6 | 275.0 | 338.9 | 117.6 | 48.9 | 172.4 |
| 2 | 12.7 | 28.5 | 14.9 | 5.5 | 36.3 | 8.1 | 374.5 | 386.7 | 129.1 | 57.1 | 200.5 |
| 3 | 18.2 | 34.5 | 15.0 | 6.4 | 37.7 | 8.5 | 414.7 | 439.9 | 144.6 | 65.6 | 229.7 |
| 4 | 23.2 | 40.3 | 13.4 | 7.0 | 37.6 | 8.4 | 437.2 | 492.2 | 159.3 | 74.0 | 258.9 |
| 5 | 27.1 | 43.4 | 5.9 | 7.6 | 29.8 | 6.7 | 451.5 | 536.0 | 173.3 | 80.7 | 282.0 |
| 6 | 31.0 | 44.8 | 7.4 | 16.7 | 37.9 | 8.5 | 449.7 | 584.2 | 183.6 | 89.2 | 311.4 |
| 7 | 34.0 | 46.1 | 6.0 | 27.6 | 45.7 | 10.3 | 456.6 | 641.2 | 194.9 | 99.5 | 346.8 |
| 8 | 35.5 | 48.1 | 4.5 | 39.0 | 56.2 | 12.6 | 460.5 | 705.3 | 202.8 | 112.1 | 390.3 |
| 9 | 36.9 | 50.1 | 3.8 | 50.6 | 67.6 | 15.2 | 462.3 | 781.6 | 211.6 | 127.3 | 442.7 |
| 10 | 38.2 | 51.8 | 2.6 | 63.4 | 79.6 | 17.9 | 463.2 | 869.1 | 219.5 | 145.2 | 504.4 |

### C · Portable Workloads

**$142.12 per share**, both unfloored and floored. Explicit cash flows contribute **$1,940.780 billion** and terminal value contributes **$1,362.975 billion** of present value, before excess assets. FY28 growth is **57.67%**. Through P3, installed demand and the initial rack ramp still lift revenue. P4–P6 bring weaker pricing and attachment as buyers qualify alternatives. Deployment growth recovers modestly after the initial loss of content, while lower gross margin and continuing compatibility work compress operating margin to **37.13%**. This case earns \(r\) on incremental capital after P10. [AMD, Q3 2026 earnings release, Helios and ROCm highlights](https://www.sec.gov/Archives/edgar/data/2488/000000248826000188/q32026991.htm) · [UALink Consortium, Specifications](https://ualinkconsortium.org/specification/) · [European Commission, NVIDIA/Run:ai decision, recitals 136–158](https://ec.europa.eu/competition/mergers/cases1/202516/M_11766_10599589_2740_3.pdf)

| P | C&N | Graphics | Revenue | Growth % | Gross % | R&D | SG&A | EBIT | EBIT % | Interest | Tax | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 583.6 | 44.9 | 628.6 | — | 71.0 | 47.2 | 11.2 | 387.7 | 61.7 | 1.4 | 67.6 | 318.7 |
| 2 | 690.6 | 49.4 | 740.0 | 17.7 | 71.0 | 62.9 | 14.8 | 447.9 | 60.5 | 2.2 | 80.2 | 365.4 |
| 3 | 759.6 | 53.2 | 812.8 | 9.8 | 69.6 | 76.4 | 17.9 | 471.0 | 58.0 | 2.7 | 86.6 | 381.7 |
| 4 | 796.5 | 56.3 | 852.9 | 4.9 | 67.2 | 89.6 | 19.6 | 464.0 | 54.4 | 3.1 | 87.6 | 373.3 |
| 5 | 811.3 | 59.4 | 870.7 | 2.1 | 64.4 | 98.4 | 21.8 | 440.4 | 50.6 | 3.4 | 85.2 | 351.8 |
| 6 | 826.8 | 62.4 | 889.2 | 2.1 | 61.1 | 106.7 | 23.1 | 413.6 | 46.5 | 3.7 | 82.0 | 327.9 |
| 7 | 847.2 | 65.2 | 912.4 | 2.6 | 58.2 | 112.2 | 23.7 | 395.3 | 43.3 | 4.1 | 78.3 | 313.0 |
| 8 | 868.3 | 67.8 | 936.1 | 2.6 | 55.3 | 115.1 | 24.3 | 377.8 | 40.4 | 4.6 | 74.6 | 298.6 |
| 9 | 892.6 | 70.4 | 963.0 | 2.9 | 53.2 | 117.5 | 24.1 | 370.9 | 38.5 | 5.1 | 73.2 | 292.6 |
| 10 | 914.9 | 72.8 | 987.7 | 2.6 | 51.8 | 120.5 | 24.7 | 366.8 | 37.1 | 5.8 | 72.2 | 288.8 |

| P | D&A | Capex | WC use | Other investment | Net investment | New debt | Owner cash | Op. assets | Op. liabilities | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8.0 | 22.4 | 48.0 | 3.8 | 66.1 | 14.9 | 267.4 | 325.4 | 111.7 | 47.2 | 166.4 |
| 2 | 11.8 | 25.9 | 14.1 | 4.4 | 32.6 | 7.3 | 340.1 | 366.8 | 120.5 | 54.6 | 191.7 |
| 3 | 16.3 | 30.1 | 11.5 | 4.9 | 30.2 | 6.8 | 358.3 | 405.7 | 129.2 | 61.3 | 215.1 |
| 4 | 19.6 | 32.4 | 3.7 | 5.1 | 21.7 | 4.9 | 356.5 | 434.4 | 136.3 | 66.2 | 231.9 |
| 5 | 22.6 | 32.2 | 1.8 | 5.2 | 16.6 | 3.7 | 338.9 | 455.8 | 141.1 | 69.9 | 244.8 |
| 6 | 24.0 | 32.0 | 3.2 | 16.2 | 27.4 | 6.2 | 306.6 | 491.2 | 149.1 | 76.1 | 266.1 |
| 7 | 25.5 | 31.9 | 4.7 | 26.0 | 37.0 | 8.3 | 284.3 | 535.7 | 156.6 | 84.4 | 294.8 |
| 8 | 26.2 | 32.8 | 3.2 | 35.2 | 45.0 | 10.1 | 263.7 | 589.4 | 165.2 | 94.5 | 329.6 |
| 9 | 27.0 | 33.7 | 2.5 | 44.6 | 53.8 | 12.1 | 250.9 | 651.2 | 173.2 | 106.6 | 371.4 |
| 10 | 27.7 | 34.6 | 0.7 | 55.3 | 62.8 | 14.1 | 240.1 | 720.4 | 179.6 | 120.7 | 420.1 |

### D · Project Credit Losses

**$139.64 per share**, both unfloored and floored. Explicit cash flows contribute **$1,486.843 billion** and terminal value contributes **$1,756.961 billion** of present value, before excess assets. FY28 growth is **44.68%**, reflecting delayed supported deployments. P3–P4 contract as funding failures spread and previously ordered supply becomes costly. Net credit cash losses peak in P4. P5–P8 regain volume through better-funded customers and working capital releases as collections and inventory normalize. Operating margin settles at **51.35%** after the credit cycle. P5 is still a recovery year, so holding its ratios lowers the value. [NVIDIA, Q3 CFO Commentary, Additional Commitments and Guarantees](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm) · [Nscale, November 12 S-1/A, Business, Anthropic Services Agreements](https://www.sec.gov/Archives/edgar/data/2110365/000119312526458722/ck0002110365-20261112.htm) · [Lucent, June 2001 Form 10-Q, Customer Financing](https://www.sec.gov/Archives/edgar/data/1006240/000095011701500911/a31155.txt)

| P | C&N | Graphics | Revenue | Growth % | Gross % | R&D | SG&A | EBIT | EBIT % | Interest | Tax | Credit loss | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 544.7 | 43.3 | 588.0 | — | 70.3 | 44.6 | 10.4 | 358.3 | 60.9 | 1.4 | 62.5 | 0.0 | 294.4 |
| 2 | 583.5 | 47.6 | 631.1 | 7.3 | 67.1 | 53.6 | 13.3 | 356.5 | 56.5 | 2.2 | 63.8 | 2.0 | 288.5 |
| 3 | 498.1 | 51.2 | 549.3 | -13.0 | 62.3 | 58.8 | 14.3 | 269.4 | 49.0 | 2.8 | 49.3 | 8.0 | 209.3 |
| 4 | 459.0 | 54.3 | 513.2 | -6.6 | 60.9 | 59.0 | 14.4 | 239.3 | 46.6 | 2.9 | 44.9 | 13.0 | 178.4 |
| 5 | 500.6 | 57.2 | 557.9 | 8.7 | 63.0 | 61.9 | 14.5 | 275.0 | 49.3 | 2.9 | 53.1 | 8.0 | 211.1 |
| 6 | 546.1 | 60.1 | 606.2 | 8.7 | 64.1 | 65.5 | 15.2 | 308.0 | 50.8 | 2.9 | 61.0 | 4.0 | 240.1 |
| 7 | 590.2 | 62.8 | 653.0 | 7.7 | 65.0 | 69.2 | 16.3 | 339.1 | 51.9 | 3.0 | 67.2 | 1.0 | 267.9 |
| 8 | 625.9 | 65.3 | 691.2 | 5.9 | 65.1 | 72.6 | 17.3 | 360.4 | 52.1 | 3.3 | 71.4 | 0.0 | 285.7 |
| 9 | 654.2 | 67.8 | 721.9 | 4.4 | 64.7 | 75.8 | 18.0 | 373.2 | 51.7 | 3.7 | 73.9 | 0.0 | 295.6 |
| 10 | 678.8 | 70.1 | 748.9 | 3.7 | 64.2 | 77.9 | 18.7 | 384.5 | 51.3 | 4.2 | 76.1 | 0.0 | 304.3 |

| P | D&A | Capex | WC use | Other investment | Net investment | New debt | Owner cash | Op. assets | Op. liabilities | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7.5 | 19.5 | 49.9 | 3.0 | 65.0 | 14.6 | 244.0 | 312.9 | 100.4 | 47.0 | 165.5 |
| 2 | 10.7 | 18.9 | 25.0 | 3.2 | 36.3 | 8.2 | 260.4 | 353.5 | 104.7 | 55.1 | 193.7 |
| 3 | 11.5 | 14.8 | 5.4 | 2.7 | 11.4 | 2.6 | 200.4 | 350.6 | 90.3 | 57.7 | 202.6 |
| 4 | 12.3 | 13.3 | -11.9 | 2.6 | -8.3 | -1.9 | 184.8 | 340.5 | 88.5 | 55.8 | 196.1 |
| 5 | 13.9 | 16.2 | -8.6 | 2.8 | -3.5 | -0.8 | 213.8 | 347.1 | 98.7 | 55.0 | 193.4 |
| 6 | 15.2 | 19.4 | -8.2 | 11.4 | 7.5 | 1.7 | 234.3 | 360.8 | 104.8 | 56.7 | 199.2 |
| 7 | 17.0 | 22.2 | -2.8 | 19.1 | 21.5 | 4.8 | 251.2 | 387.9 | 110.4 | 61.6 | 215.9 |
| 8 | 18.7 | 24.2 | -4.4 | 29.6 | 30.6 | 6.9 | 261.9 | 423.4 | 115.3 | 68.4 | 239.7 |
| 9 | 20.2 | 26.0 | -5.5 | 40.3 | 40.6 | 9.1 | 264.2 | 468.5 | 119.8 | 77.6 | 271.1 |
| 10 | 21.0 | 27.7 | -1.0 | 45.5 | 51.3 | 11.5 | 264.5 | 524.1 | 124.1 | 89.1 | 310.9 |

### E · Restricted Market Access

**$153.07 per share**, both unfloored and floored. Explicit cash flows contribute **$1,747.142 billion** and terminal value contributes **$1,821.387 billion** of present value, before excess assets. FY28 growth of **52.00%** reflects slower sales to affected channels beyond the existing China assumptions. P3–P4 are the weakest growth years as restricted sales are lost and products and processes are redesigned. P5–P6 recover as permitted deployments come online. Ongoing compliance and a less favorable product mix leave P10 operating margin at **47.15%**, with the technological moat still earning a premium in reachable markets. [BIS, *Addressing Remote Access to Advanced Semiconductors*, 91 FR 74970, Parts I–II](https://www.govinfo.gov/content/pkg/FR-2026-11-19/html/2026-23529.htm) · [NVIDIA, November 30 compliance announcement, cloud access and audit controls](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Expanded-National-Security-and-Export-Controls-Compliance-Programs/default.aspx) · [AMD, FY25 Form 10-K, Item 7, MI308 inventory charges](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm)

| P | C&N | Graphics | Revenue | Growth % | Gross % | R&D | SG&A | EBIT | EBIT % | Interest | Tax | Remedy loss | Net income |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 567.0 | 43.3 | 610.3 | — | 70.6 | 45.2 | 11.9 | 374.0 | 61.3 | 1.4 | 66.8 | 0.0 | 305.8 |
| 2 | 624.6 | 47.6 | 672.2 | 10.1 | 68.8 | 54.4 | 16.1 | 392.1 | 58.3 | 2.1 | 74.1 | 1.0 | 314.8 |
| 3 | 624.0 | 51.2 | 675.2 | 0.4 | 67.3 | 62.1 | 19.6 | 372.6 | 55.2 | 2.6 | 74.0 | 4.0 | 292.0 |
| 4 | 636.0 | 54.3 | 690.3 | 2.2 | 64.8 | 70.4 | 22.1 | 355.1 | 51.4 | 2.8 | 72.2 | 2.0 | 278.1 |
| 5 | 667.8 | 57.2 | 725.1 | 5.0 | 63.6 | 78.3 | 23.9 | 359.2 | 49.5 | 3.1 | 74.8 | 0.0 | 281.4 |
| 6 | 701.2 | 60.1 | 761.3 | 5.0 | 62.8 | 83.0 | 25.1 | 370.1 | 48.6 | 3.3 | 77.0 | 0.0 | 289.8 |
| 7 | 732.8 | 62.8 | 795.6 | 4.5 | 62.1 | 87.5 | 25.5 | 380.9 | 47.9 | 3.5 | 79.2 | 0.0 | 298.1 |
| 8 | 762.1 | 65.3 | 827.4 | 4.0 | 61.7 | 91.0 | 26.5 | 393.1 | 47.5 | 3.9 | 81.7 | 0.0 | 307.5 |
| 9 | 788.0 | 67.8 | 855.8 | 3.4 | 61.5 | 93.3 | 27.4 | 405.8 | 47.4 | 4.3 | 84.3 | 0.0 | 317.2 |
| 10 | 811.6 | 70.1 | 881.8 | 3.0 | 61.2 | 96.1 | 28.2 | 415.7 | 47.1 | 4.8 | 86.3 | 0.0 | 324.6 |

| P | D&A | Capex | WC use | Other investment | Net investment | New debt | Owner cash | Op. assets | Op. liabilities | Debt | Op. equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7.8 | 21.2 | 41.6 | 3.7 | 58.8 | 13.2 | 260.2 | 313.8 | 107.5 | 45.6 | 160.7 |
| 2 | 10.8 | 22.9 | 11.2 | 4.0 | 27.3 | 6.1 | 293.6 | 344.3 | 110.7 | 51.7 | 181.9 |
| 3 | 13.5 | 23.6 | 2.6 | 4.1 | 16.8 | 3.8 | 279.0 | 359.2 | 108.8 | 55.5 | 194.9 |
| 4 | 15.9 | 24.8 | 4.3 | 4.1 | 17.5 | 3.9 | 264.5 | 382.6 | 114.7 | 59.4 | 208.4 |
| 5 | 18.1 | 26.1 | 0.6 | 4.4 | 13.0 | 2.9 | 271.3 | 402.7 | 121.9 | 62.3 | 218.5 |
| 6 | 19.8 | 27.4 | 0.0 | 11.1 | 18.6 | 4.2 | 275.3 | 427.9 | 128.5 | 66.5 | 232.9 |
| 7 | 21.5 | 28.6 | 2.3 | 17.5 | 26.9 | 6.0 | 277.2 | 460.9 | 134.5 | 72.5 | 253.8 |
| 8 | 22.3 | 29.8 | 1.9 | 24.8 | 34.2 | 7.7 | 281.0 | 500.2 | 139.7 | 80.2 | 280.3 |
| 9 | 23.1 | 30.8 | 1.7 | 32.7 | 42.1 | 9.5 | 284.6 | 546.6 | 144.0 | 89.7 | 313.0 |
| 10 | 23.8 | 31.7 | 1.2 | 41.0 | 50.2 | 11.3 | 285.7 | 601.0 | 148.2 | 101.0 | 351.9 |

### F · Financial Restructuring

**$0.00 per share floored, from an unfloored present value of –$0.85 per share.** The conditional middle case is an asset resolution at the end of P4 after correlated claims, cash depletion and lost refinancing access. The existing common equity receives any residual after senior claims. The timing, asset realization and guarantee claims are stress judgments. The filed cash, debt and exposures establish the starting assets and potential claims. Core Scientific provides a precedent for resolving infrastructure assets through a creditor waterfall. Its recovery rates were specific to a different business and capital structure. [NVIDIA, Q3 FY27 Supplemental Financial Information, pp. 2 and 5–6](https://investor.nvidia.com/files/doc_financials/2027/Q327/Supplemental-Financial-Information-NVDA-2027-Q3.pdf) · [NVIDIA, Q3 CFO Commentary, Guarantees](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm) · [Core Scientific, FY23 Form 10-K, Note 3, Chapter 11](https://www.sec.gov/Archives/edgar/data/1839341/000162828024010682/core-20231231.htm)

| Recovery at November 30, 2030 | USD billions |
|---|---:|
| Cash and government securities still available | 30.0 |
| Realization of equity and other investments | 35.0 |
| Receivable collections | 27.0 |
| Inventory and other working assets | 12.0 |
| Facilities, transferable technology and other operating assets | 31.0 |
| **Gross recoveries** | **135.0** |
| Senior notes | (32.5) |
| Trade, lease, tax and other claims | (62.0) |
| Activated guarantee claims, net of recoveries | (65.0) |
| Administration and priority costs | (5.0) |
| **Unfloored residual at resolution** | **(29.5)** |
| **Common recovery after floor** | **0.0** |

### Period 11 and terminal valuation

The model grows P10 revenue and EBIT at \(g\), keeps P10 margin and operating ratios, and charges interest on P10 closing debt. \(g/R\) determines required total net reinvestment. The remaining reinvestment after net capex and incremental working capital is assigned to other productive capital. Owner cash is net income less net investment plus \(L\) times net investment. The P10 terminal value divides P11 owner cash by \(r-g\). Annual cash and terminal value are discounted with decimal factors built by repeated multiplication.

| ID | P11 revenue | EBIT | NOPAT | Interest | Net income | Net investment | New debt | Owner cash | Terminal value at P10 | PV of terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 2118.325 | 1152.173 | 921.738 | 11.293 | 912.704 | 134.420 | 30.198 | 808.481 | 13843.859 | 5668.478 |
| B | 1404.256 | 682.984 | 546.387 | 7.921 | 540.050 | 81.958 | 18.412 | 476.504 | 7515.841 | 3077.421 |
| C | 1007.488 | 374.099 | 299.279 | 6.577 | 294.017 | 64.085 | 14.397 | 244.329 | 3328.729 | 1362.975 |
| D | 771.362 | 396.077 | 316.862 | 4.837 | 312.992 | 52.810 | 11.864 | 272.046 | 4290.944 | 1756.961 |
| E | 906.014 | 427.155 | 337.452 | 5.490 | 333.116 | 51.555 | 11.582 | 293.142 | 4448.288 | 1821.387 |

| ID | P10 revenue growth | \(g\) | \(r\) | \(R\) | P11 NOPAT reinvested | P11 capex | P11 D&A | P11 WC use | P11 other investment |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 4.0% | 3.50% | 9.34% | 24.00% | 14.5833% | 93.206 | 65.668 | 9.979 | 96.903 |
| B | 3.5% | 3.00% | 9.34% | 20.00% | 15.0000% | 53.362 | 39.319 | 6.378 | 61.537 |
| C | 2.6% | 2.00% | 9.34% | 9.34% | 21.4133% | 35.262 | 28.210 | 3.559 | 53.474 |
| D | 3.7% | 3.00% | 9.34% | 18.00% | 16.6667% | 28.540 | 21.598 | 3.674 | 42.194 |
| E | 3.0% | 2.75% | 9.34% | 18.00% | 15.2778% | 32.616 | 24.462 | 4.178 | 39.223 |

NVIDIA’s **FY25 and FY26 book ROIC were 197.39% and 163.91%**, derived from reported EBIT after the respective GAAP effective rates, divided by average operating invested capital. FY24, FY25 and FY26 closing invested capital on this basis was **$26.966, $44.586 and $90.489 billion**. The measure includes funded goodwill and removes nonoperating securities and excess cash. Expensing internally developed R&D leaves much of the technology base outside book invested capital, and the numerator reflects the steep AI ramp. Both features make these historical returns poor direct estimates of \(R\). Damodaran’s January 2026 U.S. semiconductor dataset gives **20.53%** normalized ten-year ROIC and **27.23%** after lease and R&D adjustment. The same book-capital calculation at a common 21% tax rate yields FY25 peer benchmarks of **15.54% for Broadcom** and **163.12% for Arista**. Arista’s small cash-adjusted capital base makes its figure an illustration of asset-light economics and gives it less weight in the chosen returns. [NVIDIA, FY25 Form 10-K, pp. 52 and 54 and Note 8](https://www.sec.gov/Archives/edgar/data/1045810/000104581025000023/nvda-20250126.htm) · [NVIDIA, FY26 Form 10-K, pp. 51 and 53 and Notes 2, 7 and 13](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) · [Damodaran, January 2026 U.S. Return on Capital by Industry, Semiconductor row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html) · [Broadcom, FY25 Form 10-K, consolidated balance sheets and statements of operations](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm) · [Arista, FY25 Form 10-K, consolidated balance sheets and statements of operations](https://www.sec.gov/Archives/edgar/data/1596532/000159653226000013/anet-20251231.htm)

## Material assumptions and evidence

**Period 1 and revenue drivers.** All going concerns share FY27 Q4 judgments of **$120 billion C&N and $10 billion Graphics**, 71.5% gross margin, **$8.9 billion R&D**, **$2.1 billion SG&A**, **$1.45 billion D&A**, **$6.0 billion cash capex** and **$0.8 billion other operating investment** on a full-quarter basis. Revenue, gross margin and total operating expense use guidance midpoints. The segment and cost split follows the latest revenue and expense mix. Capex assumes the disclosed remainder-of-year capital commitments convert to spending that quarter, with cash timing unverified. The October-to-November bridge uses 36/98 of this quarter and interpolates operating working capital toward January using **64 receivable, 120 inventory and 68 payable days**. Estimated repurchases use 36/91 of the last reported quarterly cash payments of **$22.122 billion**. The forecast starts after this bridge and avoids counting the elapsed cash again. [NVIDIA, Q3 FY27 CFO Commentary, Segment Revenue, Commitments and Outlook](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm) · [NVIDIA, Q3 FY27 Supplemental Financial Information, pp. 1–4](https://investor.nvidia.com/files/doc_financials/2027/Q327/Supplemental-Financial-Information-NVDA-2027-Q3.pdf)

| ID | FY28 full-quarter C&N revenues, Q1–Q4 | FY28 full-quarter Graphics revenues, Q1–Q4 | C&N equivalent deployment growth, P2–P10 % | C&N revenue per equivalent deployment growth, P2–P10 % |
|---|---|---|---|---|
| A | 147 / 164 / 184 / 199 | 11 / 11.5 / 12 / 12.5 | 25 / 17 / 14 / 11 / 9 / 7 / 5.5 / 4.5 / 3.7 | 6 / 5 / 4 / 3 / 2 / 1.5 / 1 / 0.5 / 0.3 |
| B | 142 / 154 / 168 / 181 | 11 / 11.5 / 12 / 12.5 | 19 / 13 / 10 / 8 / 6.5 / 5.5 / 4.5 / 4 / 3.5 | 4 / 2 / 1 / 0 / -0.5 / 0 / 0 / 0 / 0 |
| C | 140 / 151 / 161 / 169 | 11 / 11.5 / 12 / 12.5 | 16 / 10 / 7 / 5 / 4 / 3.5 / 3 / 2.8 / 2.5 | 2 / 0 / -2 / -3 / -2 / -1 / -0.5 / 0 / 0 |
| D | 135 / 140 / 145 / 148 | 10.5 / 11 / 11.5 / 12 | 4 / -12 / -5 / 8 / 8 / 7 / 5 / 4 / 3.5 | 3 / -3 / -3 / 1 / 1 / 1 / 1 / 0.5 / 0.25 |
| E | 137 / 147 / 154 / 161 | 10.5 / 11 / 11.5 / 12 | 8 / 3 / 4 / 5 / 5 / 4.5 / 4 / 3.4 / 3 | 2 / -3 / -2 / 0 / 0 / 0 / 0 / 0 / 0 |

C&N revenue multiplies the deployment and content factors. These are modeled drivers because NVIDIA gives neither comparable shipment volumes nor realized system prices. Graphics growth in P2–P10 is **10 / 7.5 / 6 / 5.5 / 5 / 4.5 / 4 / 3.75 / 3.5%** for all cases, blending refresh units and mix. The smaller initial Graphics base in D and E reflects the broader commercial effect in those outcomes. Contracts and supplier commitments support the early ramp. Slower later growth reflects a much larger installed base and slower content gains. The terminal range of **2.00%–3.50%** is below the long-run nominal U.S. growth indication implied by the Federal Reserve’s 2.0% real growth and 2.0% PCE inflation medians. C assumes inflation-like revenue growth with weak new-capital returns. [NVIDIA, FY26 Form 10-K, Item 7 and Note 16, segments and end markets](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) · [NVIDIA, November 17 supply-chain expansion announcement, named partners and Rubin shipments](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Expands-Commitments-With-Supply-Chain-Partners-to-Support-AI-Infrastructure-Buildout/default.aspx) · [Federal Reserve, September 2026 Summary of Economic Projections, Figure 1, longer-run medians](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm)

**Gross margin and expenses.** Historical consolidated gross margin was **72.72%, 74.99%, 71.07% and 74.92%** in FY24, FY25, FY26 and the TTM, respectively. TTM operating margin was **66.08%**. The paths below begin from the current system ramp and the FY28 outlook. They reflect product and networking mix, memory and packaging costs, pricing, and the cost of maintaining the hardware and software roadmap. Graphics gross margin is **56%**, a judgment given the absence of segment gross margin disclosure. R&D includes the compute and infrastructure needed for engineering. SG&A includes sales, support and overhead, with a larger compliance burden in E. Forecast gross costs and operating expenses include SBC. Historical investment gains and excess-asset interest are excluded from forecast earnings. The original H20 charge has already rolled out of trailing results. Scenario costs for future inventory, transition and compliance effects enter the margins or the separately identified cash-loss lines. [NVIDIA, FY26 Form 10-K, Item 7, Gross Margin and Operating Expenses, and Note 16](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) · [NVIDIA, Q3 CFO Commentary, Gross Margin, Expenses and Non-GAAP Measures](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)

The first input in each series applies to the FY28 portion of P1. The other inputs are P2–P10.

| ID | C&N gross margin % | R&D / revenue % | SG&A / revenue % |
|---|---|---|---|
| A | 73.6 / 74.1 / 74.0 / 73.0 / 71.9 / 70.9 / 69.9 / 69.0 / 68.3 / 67.5 | 7.0 / 7.5 / 8.1 / 8.7 / 9.2 / 9.5 / 9.8 / 10.0 / 10.1 / 10.2 | 1.7 / 1.8 / 1.9 / 2.0 / 2.1 / 2.2 / 2.3 / 2.4 / 2.5 / 2.5 |
| B | 72.8 / 73.2 / 71.8 / 69.8 / 67.6 / 66.0 / 64.9 / 64.1 / 63.4 / 62.8 | 7.3 / 8.0 / 8.7 / 9.5 / 10.1 / 10.7 / 10.9 / 11.0 / 11.1 / 11.2 | 1.7 / 1.8 / 1.9 / 2.0 / 2.2 / 2.3 / 2.4 / 2.5 / 2.6 / 2.6 |
| C | 72.0 / 72.1 / 70.5 / 68.0 / 65.0 / 61.5 / 58.4 / 55.2 / 53.0 / 51.5 | 7.6 / 8.5 / 9.4 / 10.5 / 11.3 / 12.0 / 12.3 / 12.3 / 12.2 / 12.2 | 1.8 / 2.0 / 2.2 / 2.3 / 2.5 / 2.6 / 2.6 / 2.6 / 2.5 / 2.5 |
| D | 71.2 / 68.0 / 63.0 / 61.5 / 63.8 / 65.0 / 66.0 / 66.1 / 65.6 / 65.1 | 7.7 / 8.5 / 10.7 / 11.5 / 11.1 / 10.8 / 10.6 / 10.5 / 10.5 / 10.4 | 1.8 / 2.1 / 2.6 / 2.8 / 2.6 / 2.5 / 2.5 / 2.5 / 2.5 / 2.5 |
| E | 71.6 / 69.8 / 68.2 / 65.6 / 64.3 / 63.4 / 62.6 / 62.2 / 62.0 / 61.7 | 7.5 / 8.1 / 9.2 / 10.2 / 10.8 / 10.9 / 11.0 / 11.0 / 10.9 / 10.9 | 2.0 / 2.4 / 2.9 / 3.2 / 3.3 / 3.3 / 3.2 / 3.2 / 3.2 / 3.2 |

**Working capital, capex and other reinvestment.** Receivables use closing run-rate sales. Inventory and payables use closing run-rate cost of sales. Model days divide by 365. Closing run-rate sales use four times the FY28 Q4 judgment in P1 and annual sales times \(1+0.40\times\) annual growth thereafter. The operating cash floor is **$12.000 billion** at October and **2.6% of annualized sales** thereafter, approximately a month of recent operating costs at the starting scale. Prepaid assets and operating accruals are **0.8% and 7.0%** of closing run-rate sales. These assumptions start from Q3 **$81.033 billion receivables, $39.724 billion inventory, $21.074 billion payables, $3.506 billion prepaid assets** and **$33.287 billion accrued and other current liabilities**, with 64 reported DSO. The **$0.986 billion** Groq seller obligation is removed from operating accruals and reserved separately. Historical TTM working-capital use was **$55.482 billion** on Research’s five-line definition, and TTM cash capex and D&A were **$10.291 billion and $4.190 billion**. The forecast starts at higher capex intensity as compute infrastructure expands. The P10 gross capex range of 3.5%–4.4% reflects ongoing development, testing and equipment replacement at a company that outsources fabrication. Rising D&A reflects accumulated investment. [NVIDIA, Q3 FY27 Supplemental Financial Information, pp. 2–4](https://investor.nvidia.com/files/doc_financials/2027/Q327/Supplemental-Financial-Information-NVDA-2027-Q3.pdf) · [NVIDIA, Q2 FY27 Form 10-Q, Note 7, Groq consideration](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) · [NVIDIA, FY26 Form 10-K, Item 1, Manufacturing, and Note 8, Property and Equipment](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

| ID | Capex / sales, P1–P10 % | D&A / sales, P1–P10 % | Receivable / inventory / payable days, P1–P10 | Other investment before terminal fade, % of sales |
|---|---|---|---|---:|
| A | 3.4 / 3.6 / 3.8 / 4.0 / 4.2 / 4.3 / 4.4 / 4.4 / 4.4 / 4.4 | 1.3 / 1.6 / 1.9 / 2.2 / 2.4 / 2.6 / 2.8 / 2.9 / 3.0 / 3.1 | 63/119/68 · 62/115/68 · 60/111/68 · 58/108/67 · 56/105/67 · 55/103/66 · 54/102/66 · 53/101/66 · 52/100/66 · 52/100/66 | 0.8% |
| B | 3.4 / 3.6 / 3.8 / 4.0 / 4.0 / 3.9 / 3.8 / 3.8 / 3.8 / 3.8 | 1.3 / 1.6 / 2.0 / 2.3 / 2.5 / 2.7 / 2.8 / 2.8 / 2.8 / 2.8 | 64/120/68 · 64/119/68 · 63/117/68 · 62/114/67 · 60/111/67 · 59/109/66 · 58/107/66 · 57/105/65 · 56/104/65 · 55/103/65 | 0.7% |
| C | 3.4 / 3.5 / 3.7 / 3.8 / 3.7 / 3.6 / 3.5 / 3.5 / 3.5 / 3.5 | 1.3 / 1.6 / 2.0 / 2.3 / 2.6 / 2.7 / 2.8 / 2.8 / 2.8 / 2.8 | 64/121/67 · 65/121/67 · 65/120/66 · 64/118/66 · 63/116/65 · 62/114/65 · 61/112/64 · 60/110/64 · 59/108/64 · 58/106/64 | 0.6% |
| D | 3.1 / 3.0 / 2.7 / 2.6 / 2.9 / 3.2 / 3.4 / 3.5 / 3.6 / 3.7 | 1.3 / 1.7 / 2.1 / 2.4 / 2.5 / 2.5 / 2.6 / 2.7 / 2.8 / 2.8 | 70/132/66 · 78/140/65 · 94/156/64 · 92/148/64 · 80/131/65 · 73/119/65 · 68/115/65 · 64/110/65 · 60/106/65 · 58/104/65 | 0.5% |
| E | 3.3 / 3.4 / 3.5 / 3.6 / 3.6 / 3.6 / 3.6 / 3.6 / 3.6 / 3.6 | 1.3 / 1.6 / 2.0 / 2.3 / 2.5 / 2.6 / 2.7 / 2.7 / 2.7 / 2.7 | 64/120/67 · 67/124/67 · 69/126/66 · 68/125/66 · 65/119/65 · 63/114/65 · 62/111/65 · 61/109/65 · 60/108/65 · 59/107/65 | 0.6% |

The first capex, D&A and other-investment rates apply to the FY28 portion of P1. Base other investment refers to acquired technology, productive prepayments and similar operating assets. Its scale starts from the **$3.196 billion** TTM acquisitions-and-other cash line and the history of separately disclosed acquisition spending. The Groq transaction itself was much larger and is treated as distinct. From P6 to P10, the model phases in **20%, 40%, 60%, 80% and 100%** of the positive gap between ordinary net investment and \(g/R\) times current NOPAT. P11 then uses the required terminal formula directly. Dedicated prepaid packaging and capacity agreements establish that NVIDIA commits productive capital beyond conventional capex. Their disclosures leave the eventual split among tooling, capacity rights and acquired technology unknown. Accordingly, the large late other-investment line is an **economic reinvestment allowance**. Its amount follows the assumed return on new capital. It excludes the gross face of ordinary supply commitments, rent already in expenses, and security purchases in the excess-assets bridge. [NVIDIA, FY26 Form 10-K, p. 55 and Note 2, Groq](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) · [NVIDIA, November 17 supply-chain expansion announcement, substrate and packaging sections](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Expands-Commitments-With-Supply-Chain-Partners-to-Support-AI-Infrastructure-Buildout/default.aspx) · [Amkor, October 21 partnership announcement, multiyear prepayments](https://ir.amkor.com/news-releases/news-release-details/amkor-technology-and-nvidia-advance-strategic-partnership-ai)

**Balance-sheet classification and financing.** Operating assets include minimum cash, operating working assets, PPE, finite-life intangibles, goodwill, operating right-of-use assets, deferred tax assets and the residual non-investment operating assets. AP, operating accruals, lease liabilities and the **$13.013 billion** long-term operating and tax liability grouping are operating. The October exhibit leaves the detailed composition of the residual long-term lines unresolved. The model carries the long-term liability grouping flat and grows lease assets and long lease liabilities together by **1.25% of the change in annualized sales**. Rent and cloud service costs stay in operating expense. Asset-purchase principal is included in cash capex using NVIDIA’s definition. The retirement-plan disclosures support operating treatment, with no separately modeled funded pension deficit. The existing Groq settlement is a separate claim on excess assets. Financial debt consists of the senior notes. The going-concern base borrows or repays \(L\) times net investment. Original notes accrue their filed coupons on opening debt until their maturity year passes, with refinancings and new borrowing at **5.50%** and no net cash outflow for rolled principal. That rate is consistent with the November Treasury yield and the **50 bp** spread on the June ten-year tranche. Model D assumes NVIDIA still has issuer credit access despite weaker customers. No scenario-specific borrowing commitments were available, and the self-funded sensitivity shows the effect of removing incremental borrowing. [NVIDIA, Q3 FY27 Supplemental Financial Information, pp. 2–4](https://investor.nvidia.com/files/doc_financials/2027/Q327/Supplemental-Financial-Information-NVDA-2027-Q3.pdf) · [NVIDIA, FY26 Form 10-K, Notes 15 and 17](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) · [NVIDIA, Q2 FY27 Form 10-Q, Note 9, debt maturities](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) · [NVIDIA, June 15 debt pricing term sheet, 2036 notes](https://www.sec.gov/Archives/edgar/data/1045810/000119312526271326/d49394dfwp.htm)

**Excess assets.** October cash and equivalents of **$29.089 billion** are reduced by **$12.000 billion** of operating cash and a **$1.700 billion** trapped-cash proxy. The latter is the latest detailed disclosure of indefinitely reinvested foreign earnings, so cash availability is approximate. Government debt securities of **$20.952 billion** enter at carrying value. Haircuts are **20%** on **$3.471 billion** of equity-linked debt, **10%** on **$44.219 billion** of current public equity, **20%** on **$4.669 billion** of longer-locked public equity and **40%** on **$65.528 billion** of nonmarketable securities. These are judgments for liquidity, valuation uncertainty and realization friction. The company discloses some short lockups across categories, with incomplete security-level tax bases and timing. I reserve the seller claim and apply the November cash bridge to arrive at **$133.516 billion**. Debt service and refinancing are already in the owner-cash schedule. [NVIDIA, Q3 FY27 Supplemental Financial Information, pp. 2 and 5–6, securities and restrictions](https://investor.nvidia.com/files/doc_financials/2027/Q327/Supplemental-Financial-Information-NVDA-2027-Q3.pdf) · [NVIDIA, Q2 FY27 Form 10-Q, Note 7 and Liquidity and Capital Resources, foreign funds](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

**Tax.** FY24–FY26 GAAP effective tax rates were **12.0%, 13.3% and 15.1%**. Cash taxes divided by reported pretax income were **19.37%, 17.99% and 14.34%**. The September-quarter results furnished for the October period show a **17.4%** Q3 FY27 effective rate, and guidance was **16%–18%** for FY27 before discrete items. The U.S. statutory rate is **21%**. For A–D, modeled rates are **17.5 / 18 / 18.5 / 19 / 19.5 / 20 / 20 / 20 / 20 / 20%**. E uses **18 / 19 / 20 / 20.5 / 21 / 21 / 21 / 21 / 21 / 21%**, with the first rate blended with the 17.5% FY27 stub. This reflects a reduced benefit from geographic and export-linked deductions plus a narrower mix. In P1–P3, cash tax is below the provision by **$0.050, $0.040 and $0.030 billion** through limited realization of existing tax assets, recognized through working capital and the deferred-tax roll. The filing disclosed **$0.056 billion** of federal research credit carryforwards, about **$1.4 billion** of state research credits and federal, state and foreign losses of **$0.747, $0.427 and $0.503 billion**. Expiry, jurisdictional limits and updated utilization constrain confidence in the rest. Capital loss carryforwards were **$0.902 billion** and are excluded from operating cash-tax benefits. [NVIDIA, FY26 Form 10-K, p. 55 and Note 13, effective rates, cash taxes and carryforwards](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) · [NVIDIA, Q3 FY27 CFO Commentary, Income Tax and Outlook](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)

**Scenario cash losses and terminal mechanics.** D recognizes **$36 billion** of net additional cash credit losses over P2–P7, peaking after phased guarantee activation. E recognizes **$7 billion** of modeled remedy cash costs over P2–P4. Both are judgments after recoveries where applicable, with zero modeled tax benefit. D’s losses exclude the opening portfolio haircuts. E’s recurring compliance costs sit in SG&A. The reported maximum guarantees show capacity for loss and remain conditional. NVIDIA had reported zero guarantee payments when it issued its November commentary. In terminal calculations the return on new capital is a marginal economic return, so the model does not force the historical book capital stock to equal NOPAT divided by \(R\). P11 uses opening debt for interest, and the perpetuity thereafter applies \(g\) to normalized owner cash as specified. [NVIDIA, Q3 FY27 CFO Commentary, Guarantees](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm) · [Broadcom, October 26 Form 8-K, Item 8.01, financing backstop and recoveries](https://www.sec.gov/Archives/edgar/data/1730168/000119312526434271/d148323d8k.htm) · [NVIDIA, November 30 compliance announcement, implementation sections](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Expanded-National-Security-and-Export-Controls-Compliance-Programs/default.aspx)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital \(R\) | Benchmark or peer for \(R\) |
|---|---:|---|---|---:|---|
| A | 54.39% | 67.09% gross less 10.20% R&D and 2.50% SG&A. System attachment and renewal pricing persist alongside rising engineering intensity. | CUDA captivity in established workloads, rack qualification and shared engineering across the large C&N segment. | 24.00% | Above [Damodaran’s normalized semiconductor 20.53% and below its R&D- and lease-adjusted 27.23%](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html), reflecting continuing integration rents. |
| B | 48.64% | 62.44% gross less 11.20% R&D and 2.60% SG&A. More customer-owned silicon and a thinner merchant mix. | CUDA and rack qualification still earn a premium in demanding merchant workloads. | 20.00% | Close to the [normalized semiconductor 20.53%](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html), with competition from customer-designed chips. |
| C | 37.13% | 51.83% gross less 12.20% R&D and 2.50% SG&A. Compatibility work and contestable replacements compress margins. | None large enough to support an excess return on new capital. | 9.34% | None. \(R=r\). |
| D | 51.35% | 64.25% gross less 10.40% R&D and 2.50% SG&A. A smaller, better-funded buyer base restores part of the system mix. | CUDA and rack qualification with bankable buyers. Impaired-project exclusivity contributes little. | 18.00% | Between [Broadcom’s derived 15.54%](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm) and the [normalized semiconductor 20.53%](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html), allowing for selective capital deployment. |
| E | 47.15% | 61.25% gross less 10.90% R&D and 3.20% SG&A. Permitted sales retain technology value while restrictions and compliance lower margins. | CUDA and system qualification within permitted markets. | 18.00% | Between [Broadcom’s derived 15.54%](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm) and the [normalized semiconductor 20.53%](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html), with a narrower usable market. |

## Sensitivities

Dollar values are floored per share. The rate cases change \(r\) to **8.34%** or **10.34%** and reset C’s terminal \(R\) to that rate. The no-new-borrowing case leaves existing maturities refinanced and sets net borrowing to zero throughout. The final column holds consolidated operating margin, gross margin and expense ratios, capex and D&A rates, and working-capital days at **P5** levels from P6 onward. It retains the base other-investment allowance through P10 and recalculates P11 reinvestment using \(g/R\).

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $477.02 | $334.17 | $383.16 | $421.96 |
| B | $284.12 | $208.75 | $234.52 | $259.94 |
| C | $159.01 | $128.68 | $137.79 | $169.48 |
| D | $164.39 | $121.63 | $135.90 | $134.37 |
| E | $178.37 | $134.38 | $149.37 | $157.56 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |
| **Probability-weighted** | **$343.73** | **$245.96** | **$279.29** | **$307.54** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Platform | 0.50 | $393.34 |
| B | Custom Silicon | 0.20 | $240.53 |
| C | Portable Workloads | 0.10 | $142.12 |
| D | Project Credit Losses | 0.10 | $139.64 |
| E | Restricted Market Access | 0.09 | $153.07 |
| F | Financial Restructuring | 0.01 | $0.00 |
| | **Probability-weighted value** | **1.00** | **$286.73** |