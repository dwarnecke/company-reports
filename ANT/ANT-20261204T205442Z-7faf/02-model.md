**ANT | December 4, 2026 | `r = 0.0970 = 0.0508 + 0.0462`** using the December 3 nominal 10-year Treasury par yield and Damodaran’s December 1 trailing-12-month adjusted-payout U.S. equity premium | **`g = 0.035` | 18.345206565 billion diluted Class A-equivalent shares | $234.50 billion excess assets | `L = 0.1480891719745223`** | USD billions unless indicated, with value in USD per listed share. [U.S. Treasury, December daily par curve, December 3 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date=2026-05-15&page=24&type=daily_treasury_yield_curve) · [Aswath Damodaran, December 1 implied ERP, adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

## 1. Outcome schedules and values

### Opening balance and period 1

- **Sales.** Period 1 ends December 4, 2027. It includes 27 of 92 days of estimated Q4 2026 and 338 of 365 days of modeled FY2027. The drivers give **$21.77 billion** for Q4, of which **$6.39 billion** falls after the valuation date. Q3 actual revenue was **$16.956 billion**, equivalent to **$67.82 billion** annualized. October’s **$81 billion** usage run rate supports a further step up. The **$13.8 billion** of September remaining performance obligations, of which approximately 75% was expected within 12 months, anchors contracted demand. I found no formal Q4 or FY2027 revenue guidance. FY2027 modeled revenue is **$126.85 billion in A, $114.40 billion in B, $99.75 billion in C, $95.32 billion in D and $95.29 billion in E**. The spread reflects paid adoption, realized prices and setbacks specific to each outcome. [Anthropic final 424B4, MD&A quarterly results, Business customer metrics and Note 2](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm?output=1)
- **Cash since September.** The bridge starts with **$131.845 billion** of cash and short-term securities, adds **$117.0 billion** estimated net IPO and private-placement proceeds at full exercise, and deducts **$4.281 billion** estimated IPO RSU withholding. The estimated October 1–December 4 owner cash movement is **−$7.55 billion**, including **$5.5 billion** of capex and **$2.2 billion** of other investment. That puts valuation-date cash and securities at **$237.01 billion**. Deduct **$5 billion** minimum operating cash and **$1.804 billion** of opening accrued tax, legal and capex claims carried outside forecast working capital. Add **$4.29 billion** PV of contractual option strike proceeds under the gross dilution convention. This gives **$234.50 billion** in excess assets. Cash restricted at September stays outside this bridge. October–December operating movement is an estimate. Excess securities income is removed from forecast earnings. [Anthropic final 424B4, Capitalization, Use of Proceeds, F-6–7 and Note 7](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm?output=1) · [Anthropic closing 8-K, Items 3.02 and 8.01](https://www.sec.gov/Archives/edgar/data/2130357/000162828026075973/ant-20261119.htm)
- **Debt and dilution.** Research’s **16.244089 billion** gross award-diluted count includes the initial public-benefit shares and excludes incremental AWS conversion and vested matching. I add **1.547676 billion** residual AWS conversion shares and **0.553441 billion** maximum vested matching shares. The filing expects the Amazon notes to settle in shares. Full conversion depends on room under the ownership cap or a waiver, and full matching depends on qualifying transfers. This is a conservative gross claims convention for going concerns. The model excludes the converted notes from financing debt. At September, **$1.674 billion** of finance-lease debt divided by **$11.304 billion** of adjusted operating invested capital gives `L`. The December bridge opens with **$31.038 billion** of operating assets, **$12.984 billion** of operating liabilities, **$2.674 billion** of financing debt and **$15.380 billion** of operating equity. [Anthropic final 424B4, The Offering exclusions, Note 5, Convertible Notes, and Material Cash Requirements footnote 4](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm?output=1)

### Schedule conventions

Paid volume is built from active customer equivalents and billable work per equivalent. A billable job is a standardized metered workload, including its token mix and repeat calls. The model applies a realized yield to that bundle, a separate partner price differential, and adds paid seat equivalents × plan revenue. Customer, job and seat equivalents are forecast inputs because Anthropic does not publish complete active counts and yields by channel. The full annual driver and balance-sheet detail is in the [model CSV](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261204T205442Z-7faf/workings/02-model-annual.csv).

**Sales** shows direct metered, partner metered and subscriptions. **Compute** shows cash serving, cash training and unused capacity paid under minimum commitments. Payroll and SBC are separate. Other cost includes data, implementation, overhead and recurring matching cost. **Investment** shows cash-equivalent capex, change in operating working capital and other reinvestment, principally capacity advances and acquired technology. A negative change in working capital releases cash.

Operating leases remain in operating rent and their right-of-use assets and liabilities roll together. Finance leases fund capitalized assets. New borrowing covers `L × net investment` and interest is charged on opening debt. Existing debt is refinanced. No material pension funding balance was identified. Operating assets equal operating liabilities plus financing debt plus operating equity in each of the 50 forecast periods. Owner cash flow is net income to common plus D&A, less the three investment lines, plus net borrowing. SBC remains an expense. Negative owner cash flows are equity funding requirements discounted at `r`, with the share count held constant. [Anthropic final 424B4, MD&A compute and financing, Notes 1, 5, 8, 9 and 11](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm?output=1)

### A. Workflow Ownership — **$39.49 per share**

Direct adoption drives the expansion before and after the P3 downturn. Firm capacity commitments outlast the fall in paid volume and produce losses in P3–P4. By P5, serving and training use the contracted capacity. Direct sales grow faster than partner sales while training and SBC decline as percentages of sales. By P10, revenue growth has slowed to **4.2%** and EBIT margin reaches **23.5%**.

| P | Sales (direct / partner / subs) | Compute (serve / train / idle) | Payroll / SBC | Fees / other cost | D&A | EBIT / margin | Interest / tax | Net income |
|---|---|---|---|---|---:|---|---|---:|
| 1 | 123.9 (63.4 / 37.6 / 22.8) | 24.8 / 42.1 / 0.0 | 7.2 / 12.4 | 11.3 / 15.9 | 3.7 | 6.5 / 5.3% | 0.2 / 0.2 | 6.1 |
| 2 | 183.5 (96.4 / 56.5 / 30.6) | 35.0 / 55.0 / 0.0 | 11.0 / 16.9 | 17.0 / 20.9 | 8.1 | 19.6 / 10.7% | 0.4 / 3.5 | 15.7 |
| 3 | 133.9 (70.3 / 41.3 / 22.3) | 24.9 / 38.8 / 22.2 | 8.3 / 12.5 | 12.4 / 15.0 | 13.1 | −13.3 / −9.9% | 0.7 / 0.3 | −14.2 |
| 4 | 178.0 (94.2 / 53.0 / 30.8) | 33.4 / 48.1 / 19.5 | 10.7 / 14.6 | 15.9 / 18.3 | 17.6 | −0.2 / −0.1% | 1.0 / 0.4 | −1.5 |
| 5 | 267.5 (150.1 / 74.3 / 43.0) | 49.7 / 70.9 / 0.0 | 16.3 / 20.1 | 22.3 / 26.2 | 22.5 | 39.5 / 14.8% | 1.2 / 5.9 | 32.5 |
| 6 | 352.0 (204.9 / 92.9 / 54.2) | 64.7 / 86.2 / 0.0 | 21.1 / 23.9 | 27.9 / 33.1 | 29.0 | 66.1 / 18.8% | 1.5 / 15.2 | 49.4 |
| 7 | 421.6 (251.9 / 104.3 / 65.4) | 78.7 / 99.1 / 0.0 | 25.3 / 27.0 | 31.3 / 37.5 | 36.9 | 85.9 / 20.4% | 1.8 / 19.8 | 64.3 |
| 8 | 483.8 (295.1 / 111.3 / 77.4) | 92.4 / 108.9 / 0.0 | 28.5 / 29.5 | 33.4 / 41.1 | 45.7 | 104.3 / 21.6% | 2.2 / 24.0 | 78.1 |
| 9 | 523.9 (324.0 / 110.9 / 89.0) | 101.8 / 111.1 / 0.0 | 30.9 / 30.4 | 33.3 / 43.0 | 54.6 | 118.9 / 22.7% | 2.6 / 27.3 | 89.0 |
| 10 | 546.0 (340.3 / 110.7 / 95.0) | 106.6 / 109.2 / 0.0 | 32.2 / 30.0 | 33.2 / 43.7 | 62.6 | 128.5 / 23.5% | 3.0 / 29.5 | 96.0 |

| P | Capex / ΔWC / other | Net borrowing | Owner CF / PV | Op. assets | Op. liabilities | Debt | Op. equity |
|---|---|---:|---|---:|---:|---:|---:|
| 1 | 21.0 / −1.3 / 4.2 | 3.0 | −11.1 / −10.1 | 72.0 | 33.8 | 5.7 | 32.5 |
| 2 | 30.0 / −1.5 / 5.0 | 3.8 | −6.0 / −5.0 | 110.9 | 47.2 | 9.4 | 54.2 |
| 3 | 36.0 / −0.7 / 4.0 | 3.9 | −36.6 / −27.7 | 135.3 | 45.3 | 13.3 | 76.6 |
| 4 | 36.0 / −2.1 / 4.0 | 3.0 | −18.7 / −12.9 | 167.0 | 56.8 | 16.3 | 93.9 |
| 5 | 48.0 / −4.2 / 3.9 | 3.7 | 11.1 / 7.0 | 204.7 | 69.4 | 20.0 | 115.3 |
| 6 | 62.0 / −5.5 / 4.0 | 4.7 | 22.6 / 13.0 | 246.6 | 79.7 | 24.7 | 142.1 |
| 7 | 75.0 / −6.1 / 4.0 | 5.3 | 33.6 / 17.6 | 291.6 | 88.8 | 30.0 | 172.8 |
| 8 | 87.0 / −6.8 / 4.0 | 5.7 | 45.3 / 21.6 | 339.0 | 97.7 | 35.7 | 205.6 |
| 9 | 93.0 / −6.4 / 4.0 | 5.3 | 58.3 / 25.3 | 381.9 | 104.6 | 41.1 | 236.3 |
| 10 | 96.0 / −5.7 / 4.0 | 4.7 | 69.0 / 27.3 | 417.4 | 108.4 | 45.8 | 263.3 |

### B. Channel Leadership — **$14.70 per share**

Partner deployments drive volume, and the company continues to pay to maintain model quality. The same capacity floor as A falls on less revenue during P3–P5. Operating profit returns in P6 as volume fills capacity. Owner cash flow turns positive in P8 after capex growth slows. Partner fees remain approximately **17% of P10 revenue**, and **5.0%** P10 growth leaves a **12.6%** EBIT margin.

| P | Sales (direct / partner / subs) | Compute (serve / train / idle) | Payroll / SBC | Fees / other cost | D&A | EBIT / margin | Interest / tax | Net income |
|---|---|---|---|---|---:|---|---|---:|
| 1 | 112.3 (46.8 / 43.9 / 21.6) | 22.9 / 39.3 / 0.0 | 6.3 / 11.2 | 13.2 / 13.7 | 3.6 | 2.1 / 1.9% | 0.2 / 0.2 | 1.7 |
| 2 | 155.7 (51.8 / 77.6 / 26.3) | 31.2 / 49.8 / 0.0 | 8.9 / 14.3 | 23.3 / 17.1 | 7.8 | 3.2 / 2.1% | 0.4 / 0.3 | 2.5 |
| 3 | 113.6 (37.8 / 56.7 / 19.2) | 22.1 / 35.2 / 28.7 | 6.8 / 10.8 | 17.0 / 12.3 | 12.5 | −31.8 / −28.0% | 0.7 / 0.2 | −32.7 |
| 4 | 148.2 (46.4 / 75.8 / 26.0) | 28.6 / 44.5 / 27.9 | 8.4 / 12.5 | 22.8 / 14.8 | 16.6 | −27.9 / −18.8% | 1.0 / 0.3 | −29.1 |
| 5 | 188.9 (57.5 / 102.7 / 28.7) | 36.2 / 52.9 / 7.0 | 10.6 / 14.7 | 30.8 / 17.9 | 20.3 | −1.5 / −0.8% | 1.1 / 0.4 | −3.0 |
| 6 | 225.7 (67.6 / 126.4 / 31.8) | 42.6 / 58.7 / 0.0 | 12.4 / 16.3 | 37.9 / 20.5 | 24.6 | 12.7 / 5.6% | 1.4 / 0.5 | 10.8 |
| 7 | 264.6 (77.4 / 151.6 / 35.7) | 49.8 / 64.8 / 0.0 | 14.3 / 17.5 | 45.5 / 23.0 | 29.7 | 20.0 / 7.6% | 1.6 / 1.3 | 17.1 |
| 8 | 299.4 (84.4 / 173.3 / 41.8) | 55.8 / 68.9 / 0.0 | 16.2 / 18.6 | 52.0 / 25.1 | 35.0 | 27.9 / 9.3% | 1.9 / 1.7 | 24.3 |
| 9 | 323.2 (90.8 / 186.3 / 46.1) | 60.5 / 69.5 / 0.0 | 17.1 / 19.1 | 55.9 / 25.9 | 39.7 | 35.6 / 11.0% | 2.1 / 2.9 | 30.6 |
| 10 | 339.5 (95.1 / 195.2 / 49.2) | 63.1 / 67.9 / 0.0 | 18.0 / 19.0 | 58.6 / 26.5 | 43.6 | 42.8 / 12.6% | 2.4 / 9.5 | 30.9 |

| P | Capex / ΔWC / other | Net borrowing | Owner CF / PV | Op. assets | Op. liabilities | Debt | Op. equity |
|---|---|---:|---|---:|---:|---:|---:|
| 1 | 20.0 / −1.3 / 4.1 | 2.8 | −14.6 / −13.3 | 70.0 | 32.8 | 5.5 | 31.7 |
| 2 | 29.0 / −1.0 / 4.7 | 3.7 | −18.7 / −15.5 | 106.3 | 44.2 | 9.2 | 52.9 |
| 3 | 34.0 / −0.5 / 3.4 | 3.6 | −53.5 / −40.5 | 129.6 | 43.2 | 12.8 | 73.6 |
| 4 | 32.0 / −1.5 / 3.3 | 2.5 | −43.8 / −30.2 | 157.2 | 53.6 | 15.3 | 88.3 |
| 5 | 38.0 / −2.1 / 3.0 | 2.8 | −18.9 / −11.9 | 181.5 | 59.2 | 18.1 | 104.2 |
| 6 | 46.0 / −2.5 / 3.0 | 3.2 | −7.8 / −4.5 | 206.6 | 62.4 | 21.3 | 122.8 |
| 7 | 54.0 / −3.1 / 3.0 | 3.6 | −3.6 / −1.9 | 235.2 | 66.9 | 24.9 | 143.4 |
| 8 | 58.0 / −3.4 / 3.0 | 3.4 | 5.0 / 2.4 | 262.5 | 71.6 | 28.3 | 162.7 |
| 9 | 59.0 / −3.3 / 3.0 | 2.8 | 14.4 / 6.3 | 285.8 | 75.8 | 31.1 | 178.9 |
| 10 | 60.0 / −3.1 / 3.0 | 2.4 | 17.1 / 6.8 | 304.7 | 78.5 | 33.5 | 192.7 |

### C. Portable Intelligence — **$9.17 per share**

Cheaper interchangeable models cut yield while committed spend is still high. P3–P4 are the hardest years. Revenue clears its P2 level in P7 as lower prices broaden volume. Contract runoff, a smaller training program and cheaper serving restore earnings. P10 revenue grows **3.7%**. The **14.2%** margin reflects a narrower cost base, with lower EBIT dollars than B.

| P | Sales (direct / partner / subs) | Compute (serve / train / idle) | Payroll / SBC | Fees / other cost | D&A | EBIT / margin | Interest / tax | Net income |
|---|---|---|---|---|---:|---|---|---:|
| 1 | 98.8 (39.8 / 38.6 / 20.3) | 21.3 / 33.6 / 0.1 | 5.9 / 9.9 | 11.6 / 12.2 | 3.5 | 0.6 / 0.6% | 0.2 / 0.2 | 0.2 |
| 2 | 111.6 (35.5 / 55.5 / 20.6) | 24.8 / 32.4 / 11.9 | 7.1 / 10.4 | 16.7 / 12.9 | 7.4 | −11.9 / −10.7% | 0.5 / 0.2 | −12.6 |
| 3 | 81.5 (25.9 / 40.5 / 15.0) | 16.7 / 17.9 / 48.4 | 5.6 / 7.8 | 12.2 / 9.2 | 10.9 | −47.3 / −58.0% | 0.7 / 0.2 | −48.2 |
| 4 | 89.3 (26.7 / 43.7 / 18.9) | 19.8 / 17.0 / 50.2 | 5.7 / 7.5 | 13.1 / 9.4 | 12.9 | −46.3 / −51.9% | 0.9 / 0.2 | −47.4 |
| 5 | 94.7 (26.9 / 50.3 / 17.6) | 22.5 / 16.1 / 31.4 | 5.8 / 6.5 | 15.1 / 9.5 | 13.9 | −26.0 / −27.5% | 1.0 / 0.2 | −27.2 |
| 6 | 103.7 (28.2 / 58.0 / 17.5) | 24.7 / 16.6 / 14.7 | 6.1 / 6.0 | 17.4 / 9.9 | 14.4 | −6.0 / −5.8% | 1.1 / 0.2 | −7.3 |
| 7 | 114.8 (30.8 / 66.4 / 17.6) | 26.4 / 17.8 / 3.8 | 6.7 / 6.0 | 19.9 / 10.4 | 15.1 | 8.7 / 7.6% | 1.1 / 0.2 | 7.4 |
| 8 | 123.7 (32.2 / 73.0 / 18.5) | 27.8 / 18.5 / 0.0 | 7.0 / 5.9 | 21.9 / 10.6 | 16.1 | 15.7 / 12.7% | 1.2 / 0.7 | 13.9 |
| 9 | 128.6 (32.4 / 77.2 / 19.0) | 28.5 / 18.6 / 0.0 | 7.2 / 5.9 | 23.1 / 10.7 | 17.2 | 17.3 / 13.5% | 1.2 / 1.1 | 15.0 |
| 10 | 133.4 (32.5 / 81.5 / 19.4) | 29.0 / 18.7 / 0.0 | 7.5 / 5.9 | 24.4 / 10.7 | 18.2 | 19.0 / 14.2% | 1.3 / 1.2 | 16.5 |

| P | Capex / ΔWC / other | Net borrowing | Owner CF / PV | Op. assets | Op. liabilities | Debt | Op. equity |
|---|---|---:|---|---:|---:|---:|---:|
| 1 | 19.0 / 0.6 / 3.9 | 3.0 | −16.8 / −15.3 | 68.0 | 30.0 | 5.6 | 32.4 |
| 2 | 27.0 / −0.5 / 4.0 | 3.4 | −32.2 / −26.8 | 97.4 | 36.4 | 9.0 | 52.0 |
| 3 | 23.0 / −0.9 / 2.4 | 2.0 | −59.7 / −45.2 | 111.2 | 36.6 | 11.0 | 63.5 |
| 4 | 19.0 / −0.6 / 1.6 | 1.0 | −53.4 / −36.9 | 120.9 | 39.2 | 12.1 | 69.5 |
| 5 | 16.0 / −0.7 / 1.3 | 0.4 | −29.6 / −18.6 | 119.6 | 35.2 | 12.5 | 71.9 |
| 6 | 17.0 / −0.8 / 1.3 | 0.5 | −10.0 / −5.7 | 120.3 | 32.7 | 13.0 | 74.5 |
| 7 | 19.0 / −1.0 / 1.2 | 0.6 | 3.9 / 2.0 | 124.1 | 32.4 | 13.6 | 78.0 |
| 8 | 21.0 / −1.1 / 1.2 | 0.7 | 9.6 / 4.6 | 129.7 | 33.0 | 14.3 | 82.3 |
| 9 | 22.0 / −1.0 / 1.2 | 0.7 | 10.8 / 4.7 | 134.4 | 32.8 | 15.1 | 86.6 |
| 10 | 23.0 / −1.1 / 1.2 | 0.7 | 12.4 / 4.9 | 140.2 | 33.7 | 15.8 | 90.7 |

### D. Frontier Restrictions — **$10.08 per share**

Restrictions limit the premium product mix from P1. The cyclical shock adds underused capacity in P3–P5. More approved workloads and the reuse of serving capacity eventually cover the fixed floor. Compliance and controlled deployment keep payroll and overhead higher than in C. P10 growth is **4.6%** and EBIT margin **14.8%**.

| P | Sales (direct / partner / subs) | Compute (serve / train / idle) | Payroll / SBC | Fees / other cost | D&A | EBIT / margin | Interest / tax | Net income |
|---|---|---|---|---|---:|---|---|---:|
| 1 | 94.7 (43.0 / 33.3 / 18.3) | 21.6 / 32.2 / 1.2 | 6.6 / 9.5 | 10.0 / 14.7 | 3.5 | −4.6 / −4.9% | 0.2 / 0.2 | −5.0 |
| 2 | 109.9 (46.4 / 44.2 / 19.4) | 23.7 / 31.9 / 12.4 | 8.0 / 10.4 | 13.3 / 17.0 | 7.2 | −14.1 / −12.8% | 0.4 / 0.2 | −14.7 |
| 3 | 80.2 (33.8 / 32.3 / 14.1) | 16.7 / 20.9 / 43.5 | 6.5 / 7.8 | 9.7 / 11.7 | 10.5 | −46.9 / −58.5% | 0.7 / 0.2 | −47.8 |
| 4 | 98.1 (40.0 / 39.7 / 18.4) | 20.5 / 24.0 / 40.5 | 7.7 / 8.9 | 11.9 / 13.2 | 12.6 | −41.3 / −42.1% | 0.9 / 0.2 | −42.4 |
| 5 | 105.8 (43.4 / 44.8 / 17.6) | 21.2 / 24.3 / 27.5 | 7.9 / 8.8 | 13.4 / 13.5 | 14.1 | −24.9 / −23.6% | 1.0 / 0.2 | −26.2 |
| 6 | 120.6 (48.6 / 52.2 / 19.7) | 23.6 / 25.9 / 13.5 | 8.8 / 9.3 | 15.7 / 14.6 | 15.6 | −6.3 / −5.3% | 1.1 / 0.2 | −7.7 |
| 7 | 137.1 (55.4 / 59.5 / 22.3) | 26.4 / 28.1 / 0.0 | 9.7 / 9.7 | 17.9 / 15.6 | 17.3 | 12.3 / 9.0% | 1.3 / 0.3 | 10.8 |
| 8 | 159.5 (63.4 / 71.0 / 25.2) | 30.4 / 31.1 / 0.0 | 11.2 / 10.7 | 21.3 / 17.1 | 19.3 | 18.5 / 11.6% | 1.4 / 1.0 | 16.2 |
| 9 | 175.2 (69.6 / 77.9 / 27.7) | 33.1 / 32.4 / 0.0 | 12.1 / 11.0 | 23.4 / 17.5 | 21.2 | 24.5 / 14.0% | 1.5 / 1.5 | 21.4 |
| 10 | 183.3 (72.6 / 81.3 / 29.4) | 34.3 / 33.0 / 0.0 | 12.6 / 11.2 | 24.4 / 17.6 | 23.1 | 27.1 / 14.8% | 1.6 / 1.7 | 23.8 |

| P | Capex / ΔWC / other | Net borrowing | Owner CF / PV | Op. assets | Op. liabilities | Debt | Op. equity |
|---|---|---:|---|---:|---:|---:|---:|
| 1 | 19.0 / 0.5 / 4.2 | 3.0 | −22.2 / −20.2 | 67.4 | 29.2 | 5.7 | 32.5 |
| 2 | 25.0 / −0.5 / 4.7 | 3.3 | −33.5 / −27.8 | 95.9 | 35.7 | 8.9 | 51.3 |
| 3 | 22.0 / −0.9 / 4.0 | 2.2 | −60.2 / −45.6 | 110.6 | 35.8 | 11.1 | 63.7 |
| 4 | 20.0 / −0.6 / 3.7 | 1.6 | −51.4 / −35.5 | 125.4 | 40.0 | 12.6 | 72.7 |
| 5 | 20.0 / −0.8 / 3.0 | 1.2 | −33.1 / −20.9 | 131.6 | 38.0 | 13.8 | 79.7 |
| 6 | 23.0 / −1.0 / 2.8 | 1.4 | −15.6 / −9.0 | 140.6 | 37.8 | 15.2 | 87.6 |
| 7 | 26.0 / −1.2 / 2.7 | 1.5 | 2.2 / 1.1 | 150.7 | 37.8 | 16.7 | 96.2 |
| 8 | 28.0 / −1.6 / 2.6 | 1.4 | 7.9 / 3.8 | 163.2 | 40.6 | 18.2 | 104.5 |
| 9 | 30.0 / −1.7 / 2.6 | 1.4 | 13.2 / 5.7 | 175.1 | 42.8 | 19.6 | 112.7 |
| 10 | 31.0 / −1.6 / 2.6 | 1.3 | 16.2 / 6.4 | 185.4 | 44.1 | 20.9 | 120.3 |

### E. Capacity Shortfall — **$8.59 per share**

Delayed deliveries constrain volume through the downturn and increase substitute serving costs. Capacity can be idle in one location or chip family while another workload requires expensive overflow. Replacement spending and access improve from P6–P9. The catch-up build tapers by P10. The company still carries higher serving costs and a heavier channel mix than A and ends at **4.8%** growth and a **9.3%** EBIT margin.

| P | Sales (direct / partner / subs) | Compute (serve / train / idle) | Payroll / SBC | Fees / other cost | D&A | EBIT / margin | Interest / tax | Net income |
|---|---|---|---|---|---:|---|---|---:|
| 1 | 94.6 (37.3 / 39.0 / 18.3) | 23.6 / 32.2 / 0.0 | 6.2 / 9.5 | 11.7 / 13.2 | 3.3 | −4.9 / −5.2% | 0.2 / 0.2 | −5.3 |
| 2 | 117.8 (42.0 / 55.4 / 20.4) | 28.8 / 35.4 / 0.0 | 8.1 / 11.1 | 16.6 / 15.7 | 6.5 | −4.3 / −3.6% | 0.4 / 0.2 | −5.0 |
| 3 | 86.0 (30.7 / 40.5 / 14.9) | 20.3 / 24.1 / 28.7 | 6.6 / 8.3 | 12.1 / 11.4 | 9.6 | −34.9 / −40.6% | 0.7 / 0.2 | −35.8 |
| 4 | 108.7 (38.6 / 51.0 / 19.0) | 25.2 / 29.3 / 26.4 | 8.2 / 9.6 | 15.3 / 13.8 | 12.4 | −31.5 / −29.0% | 0.9 / 0.2 | −32.6 |
| 5 | 119.7 (44.1 / 55.8 / 19.8) | 27.3 / 31.7 / 19.0 | 8.6 / 9.7 | 16.7 / 14.0 | 15.2 | −22.6 / −18.8% | 1.1 / 0.2 | −23.9 |
| 6 | 144.9 (52.8 / 69.7 / 22.4) | 31.9 / 36.2 / 2.9 | 9.4 / 10.6 | 20.9 / 15.5 | 18.4 | −1.0 / −0.7% | 1.4 / 0.3 | −2.7 |
| 7 | 168.6 (61.9 / 81.7 / 24.9) | 36.3 / 39.6 / 0.0 | 10.8 / 11.5 | 24.5 / 16.7 | 22.0 | 7.3 / 4.3% | 1.6 / 0.3 | 5.3 |
| 8 | 196.8 (71.3 / 98.1 / 27.5) | 41.9 / 43.3 / 0.0 | 12.4 / 12.6 | 29.4 / 18.7 | 25.5 | 13.0 / 6.6% | 1.8 / 0.4 | 10.7 |
| 9 | 213.0 (77.1 / 106.2 / 29.7) | 45.2 / 45.6 / 0.0 | 13.2 / 12.8 | 31.8 / 19.2 | 28.7 | 16.5 / 7.8% | 2.1 / 1.0 | 13.5 |
| 10 | 223.2 (80.9 / 111.3 / 31.0) | 46.2 / 45.8 / 0.0 | 13.6 / 12.9 | 33.4 / 19.2 | 31.2 | 20.8 / 9.3% | 2.2 / 1.2 | 17.4 |

| P | Capex / ΔWC / other | Net borrowing | Owner CF / PV | Op. assets | Op. liabilities | Debt | Op. equity |
|---|---|---:|---|---:|---:|---:|---:|
| 1 | 17.0 / 1.0 / 4.2 | 2.8 | −21.4 / −19.5 | 66.3 | 29.3 | 5.5 | 31.5 |
| 2 | 21.0 / −0.4 / 4.9 | 2.8 | −21.2 / −17.6 | 92.1 | 36.1 | 8.3 | 47.7 |
| 3 | 23.0 / −1.2 / 4.7 | 2.5 | −50.2 / −38.0 | 107.8 | 35.0 | 10.8 | 62.1 |
| 4 | 24.0 / −0.7 / 4.2 | 2.2 | −45.5 / −31.4 | 129.2 | 41.2 | 13.0 | 75.0 |
| 5 | 29.0 / −1.0 / 3.7 | 2.4 | −38.0 / −23.9 | 146.9 | 42.4 | 15.5 | 89.1 |
| 6 | 34.0 / −1.4 / 3.4 | 2.6 | −17.6 / −10.1 | 166.9 | 44.8 | 18.1 | 104.0 |
| 7 | 38.0 / −1.8 / 3.2 | 2.6 | −9.5 / −5.0 | 187.2 | 47.7 | 20.7 | 118.9 |
| 8 | 41.0 / −2.3 / 3.0 | 2.4 | −3.1 / −1.5 | 207.0 | 51.2 | 23.1 | 132.7 |
| 9 | 42.0 / −2.3 / 2.9 | 2.1 | 1.6 / 0.7 | 222.3 | 52.5 | 25.1 | 144.6 |
| 10 | 41.0 / −2.3 / 2.9 | 1.5 | 8.5 / 3.4 | 234.3 | 54.1 | 26.7 | 153.5 |

### F. Financial Restructuring — **$0.00 per share**

The conditional P4 recovery estimate is **$30.0 billion** from $12 billion cash, $7 billion collections and $11 billion realizable equipment and transferable IP. The waterfall deducts **$16 billion** secured and finance claims, **$5.59 billion** residual note principal, **$38 billion** allowed net lease and vendor claims and **$4 billion** case costs. Those recovery and claim amounts are judgments. The **−$33.59 billion** residual has a PV of approximately **−$23.19 billion**, or **−$1.26 per share unfloored**. Current excess cash is already reflected in the projected cash remaining at intervention. The company’s contract terms establish the claim types, and Core Scientific’s reorganization illustrates the separate treatment of equipment lenders, leases and unsecured claims. [Anthropic final 424B4, Liquidity, Material Cash Requirements and Notes 5 and 9](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm?output=1) · [Core Scientific FY2023 10-K, Notes 3 and 17](https://www.sec.gov/Archives/edgar/data/1839341/000162828024010682/core-20231231.htm)

### Revenue reconciliation and terminal value

| ID | P5 forecast / research | P10 forecast / research | P10 revenue growth | P10 capex / P11 implied capex |
|---|---:|---:|---:|---:|
| A | 267.5 / 275 | 546.0 / 550 | 4.2% | 96.0 / 98.7 |
| B | 188.9 / 190 | 339.5 / 330 | 5.0% | 60.0 / 55.0 |
| C | 94.7 / 95 | 133.4 / 130 | 3.7% | 23.0 / 23.3 |
| D | 105.8 / 105 | 183.3 / 185 | 4.6% | 31.0 / 29.2 |
| E | 119.7 / 120 | 223.2 / 220 | 4.8% | 41.0 / 35.7 |

All differences are within 3%. Research’s market sizes, shares and probabilities carry forward. Growth fades within two percentage points of `g` by P10 in every case. The ten-year horizon assumes further adoption is increasingly offset by lower real prices and slower expansion of paid workloads. By P10, volume is also large relative to the cash commitments still binding. This reduces the underfill penalty of a demand swing relative to P3–P4. In E, some replacement spending continues into P10, then tapers toward the sustaining rate. The remaining uncertainty is how much of the next compute cycle falls on a mature supplier with more flexible sourcing.

At P11, revenue grows by `g` and keeps the P10 margin. Working-capital, D&A and other reinvestment ratios carry through. The required **`g / R × NOPAT`** determines residual capex. Normalized terminal tax applies before valuing any remaining finite tax shield. Loss and credit benefits that survive P10 are used against projected taxable income, separately discounted and excluded from the perpetuity.

| ID | P11 revenue | EBIT | Interest | NOPAT | Net income | Net investment | Borrowing | Owner CF | Terminal value | PV of terminal | PV of finite tax shield | PV of P1–10 CF | Unfloored per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 565.1 | 133.0 | 3.3 | 101.7 | 99.2 | 36.7 | 5.4 | 67.9 | 1,095.1 | 433.9 | 0.0 | 56.1 | $39.49 |
| B | 351.4 | 44.3 | 2.5 | 33.9 | 32.0 | 12.2 | 1.8 | 21.5 | 347.3 | 137.6 | 0.0 | −102.3 | $14.70 |
| C | 138.0 | 19.7 | 1.4 | 15.0 | 14.0 | 5.4 | 0.8 | 9.4 | 151.2 | 59.9 | 6.2 | −132.4 | $9.17 |
| D | 189.7 | 28.1 | 1.7 | 21.5 | 20.1 | 7.7 | 1.1 | 13.5 | 218.4 | 86.5 | 5.9 | −141.9 | $10.08 |
| E | 231.0 | 21.6 | 2.4 | 16.5 | 14.7 | 6.0 | 0.9 | 9.6 | 155.0 | 61.4 | 4.7 | −143.0 | $8.59 |

## 2. Material assumptions

All sources were retrieved December 4, 2026. Rates, financial statement amounts and contractual terms are sourced where cited. Forecast paths, recovery amounts and scenario-specific parameters are judgments. Present values, reconciliations and implied ratios are derived.

| Assumption | Base and outcomes | Evidence and range |
|---|---|---|
| Paid workflow volume | **A/B, 79bn/53bn** metered workload equivalents and **221m/113m** paid seat equivalents at P10. A leads in direct adoption and B in distribution. C/D/E reach **45bn/28.2bn/34bn** metered equivalents. | A/B late volume tested at **0.80–1.16×**. The model distinguishes paid rollout from productivity gains in an individual task. See N1. |
| Realized yield and mix | P10 blended metered yield **$5.71/$5.48/$2.53/$5.46/$5.65** in A–E. Seats separately earn **$340–$435** annually at maturity. P10 partner share of metered units **27%/70%/74%/56%/61%**, with a **12% partner customer price differential** in the driver schedule. | A/B yield tested at **0.82–1.12×**. Quoted model prices and product mix support wide differences in effective workload yield. Current individual and enterprise seat prices bracket the modeled plan mix. See N2. [Claude Platform pricing](https://platform.claude.com/docs/en/about-claude/pricing) |
| Serving cash cost | A–E P10 cash cost per modeled metered job **$1.14/$1.03/$0.55/$1.03/$1.20**, plus **$75** annually per paid seat equivalent. E carries the largest remaining premium for less flexible supply. | Tested at **0.80–1.27×** across scenarios. Current functional serving expense and new cost evidence give a wide span. See N3. |
| Training cash cost | P10 **20%/20%/14%/18%/20.5%** of planning-model sales for A–E. This covers compute for training and related use. Payroll, SBC and depreciation are modeled separately. | Tested at **0.84–1.22×**. The ratio falls as commercial workloads scale, with a deeper reduction in C after the frontier program narrows. See N4. |
| Partner fee | **30%** of partner metered revenue for A–E, after the customer price differential has been applied. | Tested **18–35%**. Historical fee disclosures, improved September terms and channel economics support the range. See N5. |
| Staff, SBC and residual overhead | P1 SBC is **10% of revenue** in A–E versus **4.4–6.1%** by P10. Mature cash payroll is **5.3–6.9%** and other cash-equivalent operating cost **7.8–9.6%** of revenue. D keeps a compliance and oversight premium. | September nine-month SBC was roughly **9.8%** of sales. Actual payroll, data, evaluation and donation expense justify substantial ongoing cost. The late SBC sensitivity is **−1.8 to +2.0 percentage points of revenue** around each path. Its weighted endpoints are **$21.08/$17.81**. [Anthropic final 424B4, F-8, MD&A expense comparisons and Note 11](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm?output=1) |
| Cycle and minimum spend | All survivors lose **27%** of P2 revenue in P3. A/B gain no immediate relief from the floor. C/D may drop selected tranches, while E has delayed commencements and expensive substitute supply. Across paths the modeled cash floor peaks at **$81–101bn** in P4. | A **20–36%** drawdown tests a range around research’s observed PC/GPU corrections, with weighted values **$19.74/$19.26**. The operating-floor scale test **0.85–1.11×** gives **$20.82/$18.39**. The disclosed aggregate includes financing, leases, purchase commitments and cancellable or conditional volumes. [NVIDIA FY2023 10-K, Item 7, Gaming and inventory provisions](https://www.sec.gov/Archives/edgar/data/1045810/000104581023000017/nvda-20230129.htm) · [Anthropic final 424B4, Material Cash Requirements](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm?output=1) |
| Capex, D&A and advances | Capex jumps to **$17–21bn** in P1 as recently announced direct infrastructure progresses. Early cash floors plus equipment and advances cover the bulk of the disclosed buildout through 2030. D&A is **20%** of opening depreciable capital plus half-year additions, using a five-year blended life. Operating rent continues in compute. E late capex declines as its replacement build ends. | Late capex **0.85–1.18×** gives **$21.08/$17.67**. The lower end reflects longer service lives and hosting, while the upper end reflects accelerated owned replacement. P1 history is a poor direct capex extrapolation because financed assets and leases were just beginning to appear. [Anthropic final 424B4, Notes 1, 5 and 7, MD&A commitments](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm?output=1) · [CoreWeave September 2026 10-Q, Item 2, technology and infrastructure expenses](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm) |
| Working-capital terms | P1 receivables **41–46 days of sales**, operating payables **34–38**, current prepayments **10–16** and advances **14–17**. The P10 ranges are **31–41**, **42–49**, **4–7** and **13–19** days respectively. | The reported September balance and cloud receivables mix anchor the start. The higher late payable days reflect a larger accrued share of installed supply. Working-capital variation equivalent to **−2.5 to +3.5 points of late sales** gives **$19.75/$19.22**. [Anthropic final 424B4, F-6, Note 1 marketplace receivables and Notes 2 and 7](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm?output=1) |
| Financing and shares | `L` is constant. The original finance-lease tranche starts at **6.6%** and incremental or refinanced debt costs **7.3%/7.6%/8.6%/8.3%/8.9%** in A–E. The paths fund net investment at those terms and keep **18.345bn** economic shares constant. | Zero incremental borrowing is tested below. Economic share count of **16.244–18.345bn** gives **$22.06/$19.53** on a denominator-only basis. The low endpoint illustrates dilution exposure and carries no cash repayment adjustment for unconverted notes. [Anthropic final 424B4, The Offering, Note 5 and secured credit agreement summary](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm?output=1) |
| Taxes | **21% federal**, **2.5% additional state and foreign**, and a cash floor of **0.2% of revenue**. Start with **$8.2bn** federal NOL and **$0.656bn** federal credits. Project operating losses into the NOL, apply the **80%** taxable-income limit and exclude additional state and foreign loss benefits. | FY2025 cash tax was **$8m** and nine-month 2026 was **$46m**, about **0.14% of revenue**. The nine-month booked effective rate was **−0.4%** on a large reported pretax loss with financing marks. The additional tax range **1–4%** gives **$19.81/$19.24**. Opening federal NOL **$0–13bn** gives **$19.48/$19.56**. The post-IPO NOL register and any updated ownership-change limitation are unavailable. [Anthropic final 424B4, F-40 and Note 12](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm?output=1) · [IRS, Form 172 instructions, 80% rule](https://www.irs.gov/instructions/i172) |
| Perpetual growth and reinvestment | **3.5% nominal** in A–E. Capital returns on new investment equal `r` once the modeled advantages have faded or lost their scarcity. | **2.7–4.0%** gives **$19.24/$19.74**. Long-run real growth and the Fed’s 2% inflation projection anchor the nominal range. Lower real model prices justify a rate below the upper end. [Federal Reserve, September 2026 Summary of Economic Projections, Figure 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) |

## 3. Research on the five key assumptions

The five inputs were selected by the spread between their one-at-a-time weighted valuation endpoints. Directional tests were recorded before opening the new sources. The final reruns vary each input while holding the other final inputs fixed.

**N1. Paid volume.** Microsoft reported more than **30 million paid Microsoft 365 Copilot seats** by June 2026. Accenture’s approximately **30,000-professional** Claude training plan demonstrates a deployment channel, with paid recurring workloads still to be demonstrated for those trainees. A workplace study of 5,172 support agents found **15%** better issue resolution per hour. METR’s early-2025 experienced developer trial found **19% longer** task completion with AI, while its subsequent study indicated improvement and described substantial selection problems. The work differs by task and tool maturity. These sources support material adoption and a wide completion-rate range. They leave both the A/B long-term paid volumes and the scale of direct substitution unresolved. I kept the forecast. [Microsoft FY2026 Q4 earnings call, Productivity and Business Processes](https://www.microsoft.com/en-us/investor/events/fy-2026/earnings-fy-2026-q4) · [Accenture, Claude partnership launch, December 2025](https://newsroom.accenture.com/news/2025/accenture-and-anthropic-launch-multi-year-partnership-to-drive-enterprise-ai-innovation-and-value-across-industries) · [Brynjolfsson, Li and Raymond, *Generative AI at Work*, abstract and Table II](https://academic.oup.com/qje/article/140/2/889/7990658) · [METR 2025 randomized study, main result](https://metr.org/blog/2025-07-10-early-2025-ai-experienced-os-dev-study/) · [METR February 2026 follow-up, selection effects](https://metr.org/blog/2026-02-24-uplift-update/)

**N2. Realized yield.** OpenAI’s Standard list has GPT‑6.2 Astra at **$8 input and $40 output per million tokens**, and GPT‑6.2 Sol at **$2 and $10**. Cached rates are substantially lower. DeepSeek’s more expensive listed tier shows peak uncached input/output prices of **$1.32/$3.96**. GitHub’s usage billing charges differently for a short interaction and a long frontier-agent run. The observable premium range supports a market for higher-priced jobs, and cheaper tiers and caching set a credible lower bound. These prices leave volume discounts, retries, model selection and Anthropic’s actual revenue per finished job unobserved. I kept the A/B yield curves. [OpenAI API pricing, Standard and cached rates](https://developers.openai.com/api/docs/pricing) · [DeepSeek API, Models & Pricing, peak rates](https://api-docs.deepseek.com/quick_start/pricing/) · [GitHub Docs, usage-based billing and AI credits](https://docs.github.com/en/copilot/concepts/billing-and-usage/individuals/billing)

**N3. Serving cash cost.** DeepSeek described a day with **608 billion input tokens**, **56.3% input cache hits**, **168 billion output tokens** and **about $87,000** of assumed GPU rental cost. That illustrates how cache hits and utilization can lower the compute component. MLCommons results show improvements across hardware and software, with benchmark-specific load and latency conditions. CoreWeave recorded **$2.778 billion** of cost of revenue on **$8.314 billion** of nine-month sales, with rent and power rising as it opened capacity and server depreciation reported in a separate infrastructure line. Together, the sources support both the efficiency case and material fixed-cost exposure. Their workloads and accounting differ from Anthropic’s portfolio. I kept serving unit costs. [DeepSeek V3/R1 inference system, production snapshot](https://github.com/deepseek-ai/open-infra-index/blob/main/202502OpenSourceWeek/day_6_one_more_thing_deepseekV3R1_inference_system_overview.md) · [MLCommons, Inference v6.1 benchmark results](https://mlcommons.org/2026/09/mlperf-inference-v6-1-results/) · [CoreWeave September 2026 10-Q, Item 2, cost of revenue and infrastructure](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)

**N4. Training cash burden.** DeepSeek reported **2.788 million H800 GPU-hours** for V3’s official training run, or **$5.576 million** at its stated rental price, excluding earlier research and ablations. Cottier and coauthors estimated that hardware and energy costs for selected final frontier runs had historically risen about **2.4× annually** over their study period. Their full development estimates also identify major labor and experimentation costs. The former supports substantial process efficiency and the latter supports an expensive frontier even as unit compute improves. Neither identifies Anthropic’s training-only cash bill by year. I kept the separate training budgets and the lower C path. [DeepSeek-V3 Technical Report, training cost table and exclusions](https://arxiv.org/html/2412.19437) · [Cottier et al., *The Rising Costs of Training Frontier AI Models*, §§2.4–2.5 and 3.1–3.3](https://arxiv.org/html/2405.21015)

**N5. Partner fees.** Anthropic reported that CSP marketplace sales were **44% of $33.242 billion** nine-month revenue in 2026. It disclosed a **$4.8 billion** year-over-year increase in channel fees, with all sales, marketing and partnership expense in the prior comparison period only **$322 million**. Comparing these lines gives an implied **32.8–35.0%** fee proxy if the numerator corresponds to the marketplace sales base. This is not a contractual rate. Q3 disclosed altered channel terms. The FTC’s study observed negotiated equity, revenue sharing and spending obligations. Microsoft’s amended OpenAI agreement confirms continuing capped revenue sharing through 2030, while AWS publishes much lower fees for ordinary marketplace listings and higher fees for some hosted formats. The direct Anthropic comparison is the stronger anchor. I raised the fee from **25% to 30%** to reflect both the historical proxy and potentially better terms. The otherwise identical weighted model moves from **$21.71 to $19.53**. Initial A–E values were **$41.50, $18.04, $10.80, $11.61 and $10.63**. [Anthropic final 424B4, Note 1 marketplace sales and MD&A nine-month and Q3 partnership expenses](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm?output=1) · [FTC, CSP and AI Developer Partnerships, §4.1](https://www.ftc.gov/system/files/ftc_gov/pdf/p246201_aipartnerships6breport_redacted_0.pdf) · [Microsoft, April 27 amended OpenAI terms](https://blogs.microsoft.com/blog/2026/04/27/the-next-phase-of-the-microsoft-openai-partnership/) · [AWS Marketplace listing fee schedules](https://docs.aws.amazon.com/marketplace/latest/userguide/listing-fees.html)

## 4. Persistence, evidence and valuation

### Persistence

Historical FY2025 normalized operating ROIC was approximately **−195%**, using **−$6.56 billion** EBIT before Bartz, no assumed tax benefit and **$3.359 billion** average identified core operating capital excluding cash. The low book denominator reflects the rented compute model and timing of advances. TTM EBIT divided by September modeled operating capital, including minimum cash, was **−36.2%**. That is a point-in-time ratio. For all terminal cases **`r = R = 9.70%`** and **`g/R = 36.08%` of NOPAT**. [Anthropic final 424B4, F-6–8 and Notes 5 and 7](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm?output=1)

| ID | Last period and operating margin | What the margin rests on | Moat beyond it | Return on new capital R | Benchmark or peer for R |
|---|---|---|---|---:|---|
| A | P10, 2036, **23.5%** | Direct distribution, smaller training and overhead ratios, and initial reserved capacity absorbed by demand. | None demonstrated beyond P10 | 9.70% | None, R equals r |
| B | P10, 2036, **12.6%** | Paid demand supports full serving utilization. Research and high channel fees remain recurring. | None demonstrated beyond P10 | 9.70% | None, R equals r |
| C | P10, 2036, **14.2%** | Lower prices and a smaller training program, with contracted overflow and excess reservations run down. | None | 9.70% | None, R equals r |
| D | P10, 2036, **14.8%** | Approved workloads fill capacity while restricted releases limit new training. Compliance overhead continues. | None demonstrated beyond P10 | 9.70% | None, R equals r |
| E | P10, 2036, **9.3%** | Replacement capacity and the taper in catch-up capex improve utilization. Higher serving costs and channel share remain. | None demonstrated beyond P10 | 9.70% | None, R equals r |

### Evidence

Weighted values are shown at the lower and higher **input** endpoints, in that order.

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence, cited | Figure after and why |
|---|---|---|---|---|---|---|
| N1 | A/B paid volume | A/B P10 **79bn/53bn** metered jobs. **0.80–1.16×** | **$12.20 / $25.36** | Recurring production and verified completion raise it. Narrow use and review burden lower it. | [Microsoft paid Copilot seats](https://www.microsoft.com/en-us/investor/events/fy-2026/earnings-fy-2026-q4) · [Customer-support study](https://academic.oup.com/qje/article/140/2/889/7990658) · [METR follow-up](https://metr.org/blog/2026-02-24-uplift-update/) | **Kept.** Deployment and field results leave a wide range for Anthropic’s long-run volume. |
| N2 | A/B metered yield | P10 **$5.71/$5.48** per equivalent. **0.82–1.12×** | **$12.22 / $24.37** | Persistent outcome premiums raise it. Comparable lower-price completion or fewer paid tokens lower it. | [OpenAI pricing](https://developers.openai.com/api/docs/pricing) · [DeepSeek pricing](https://api-docs.deepseek.com/quick_start/pricing/) · [GitHub billing](https://docs.github.com/en/copilot/concepts/billing-and-usage/individuals/billing) | **Kept.** Posted rates span the modeled premium. Realized workload yield remains unsettled. |
| N3 | A–E serving cash cost | A P10 **$1.14** per metered job, about **$0.91–$1.45** under the common **0.80–1.27×** test | **$23.26 / $14.26** | Low utilization and premium compute raise it. Caching and greater production throughput lower it. | [DeepSeek production snapshot](https://github.com/deepseek-ai/open-infra-index/blob/main/202502OpenSourceWeek/day_6_one_more_thing_deepseekV3R1_inference_system_overview.md) · [MLCommons v6.1](https://mlcommons.org/benchmarks/inference-datacenter/) · [CoreWeave 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm) | **Kept.** Available cost observations lack comparable task quality and utilization. |
| N4 | A–E cash training budgets | A/B P10 **20%** of planning sales. **0.84–1.22×**, equivalent to **16.8–24.4%** for A/B | **$22.80 / $14.80** | More expensive frontier runs and supporting experiments raise it. Repeatable efficiency gains lower it. | [DeepSeek technical report](https://arxiv.org/html/2412.19437) · [Cottier et al., §§2–3](https://arxiv.org/html/2405.21015) | **Kept.** Single-run costs and frontier histories provide bounds but do not establish the mature portfolio budget. |
| N5 | A–E partner fees | **30%** of partner sales. **18–35%** | **$24.74 / $17.33** | High negotiated revenue sharing raises it. Lower-cost distribution and better contract terms lower it. | [Anthropic actual marketplace sales and fees](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm?output=1) · [FTC 6(b) study, §4.1](https://www.ftc.gov/system/files/ftc_gov/pdf/p246201_aipartnerships6breport_redacted_0.pdf) · [AWS listing fees](https://docs.aws.amazon.com/marketplace/latest/userguide/listing-fees.html) | **Raised from 25% to 30%.** The filing implies roughly 33–35% on the disclosed historical base. The selected figure allows for improved terms. |

### Sensitivities

The rate tests also change `R` because `R = r`. The no-borrowing test retains existing financing and sets future net borrowing to zero. The pre-fade test holds P7 EBIT margin, capex-to-sales, D&A-to-sales and working-capital component ratios from P8 onward. The terminal reinvestment equation remains in force. Values are floored at zero.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P7 |
|---|---:|---:|---:|---:|
| A | $45.51 | $34.88 | $37.31 | $34.66 |
| B | $16.34 | $13.49 | $13.89 | $9.99 |
| C | $9.81 | $8.71 | $8.86 | $6.90 |
| D | $11.05 | $9.38 | $9.63 | $7.30 |
| E | $9.14 | $8.21 | $8.28 | $5.27 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |

The [DCF script](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261204T205442Z-7faf/workings/02-model-dcf.ps1) reruns the model, all sensitivities and the assumption ranking. The [input script](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261204T205442Z-7faf/workings/02-model-inputs.ps1) holds the annual drivers. The [evidence update](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261204T205442Z-7faf/workings/02-model-evidence-inputs.ps1) applies the revised fee. The exported schedules passed the annual balance and probability-weighting checks using unrounded decimal results.

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Workflow Ownership | 0.30 | $39.49 |
| B | Channel Leadership | 0.30 | $14.70 |
| C | Portable Intelligence | 0.20 | $9.17 |
| D | Frontier Restrictions | 0.10 | $10.08 |
| E | Capacity Shortfall | 0.05 | $8.59 |
| F | Financial Restructuring | 0.05 | $0.00 |
| | **Probability-weighted fair value** | **1.00** | **$19.53** |