**Constants | Valuation date November 30, 2026 | \(r=0.0493+0.0441=0.0934\) | Treasury 10-year nominal par yield 4.93%, November 30, 2026 | Damodaran implied U.S. ERP 4.41%, November 1, 2026, trailing 12 months with adjusted payout | 121.83725 million diluted shares | Excess assets $0.775 billion | \(L=13{,}059/31{,}497=0.414610915325269\ldots\) | USD billions in schedules, USD per share in valuations.** [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Aswath Damodaran, NYU Stern, Equity Risk Premiums, November 1 entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [Humana, September 2026 Form 10-Q, cover, balance sheet and Notes 10 and 12](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm)

## Opening balance and forecast period

All sources were retrieved November 30, 2026. Historical disclosures are sourced, calculations are derived, and forecasts and recovery assumptions are judgments. The probability-weighted middle-case value is **$428.80 per diluted share**, using the five outcomes and probabilities from Weigh. The PowerShell model uses decimal arithmetic, discounts cash at each November 30 period end, and checks that the opening and annual balance sheets reconcile in every going-concern run. [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/HUM/HUM-20261130T211037Z-53f9/workings/03-model-dcf.ps1)

**Period 1 covers December 2026 and January–November 2027.** The Q4 2026 bridge starts with $39.090 billion of premiums, $0.290 billion of other Insurance revenue, $2.010 billion of external CenterWell revenue and $0.285 billion of investment income. It gives $41.675 billion in Q4 revenue and $163.345 billion for FY2026, versus management’s floor of $160 billion. The Q4 Insurance benefit ratio is 95.65%, in line with management’s expectation of slightly above 95.5%. The Q4 estimate also uses an 8.90% Insurance operating cost ratio, $0.133 billion of Insurance D&A, a 5.50% CenterWell margin on $7.345 billion of gross segment revenue, and $0.110 billion of corporate cost. It yields a $1.068 billion Q4 operating loss, $0.984 billion normalized loss to common and $2.121 billion FY2026 operating income. The modeled Q4 loss is somewhat larger than the loss implied by the adjusted EPS guidance floor. The model retains ordinary restructuring expense and removes the JV valuation gains and charges from normalized earnings. Management’s GAAP EPS guidance includes those marks. [Humana, 3Q2026 detailed earnings release, FY2026 guidance and statistical supplement](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm) · [Humana, 3Q2026 prepared remarks, Q4 benefit ratio and BlackRock JV](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/a3q2026humanaincpostedrema.htm)

December takes one-third of modeled Q4 2026 by line. January–November takes fiscal 2027 less a December estimated from the corresponding FY2026 seasonal share. I use the same line-specific calendar conversion through period 10. Interest and portfolio yield use opening balances. This preserves the weak December cost mix and gives the 2028 bonus improvement its actual payment-year start. The estimates necessarily smooth intra-quarter claims settlements and enrollment changes. [Humana, 2025 Form 10-K, Item 7, seasonality](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm) · [CMS, 2027 Star Ratings fact sheet, bonus year](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-star-ratings)

**September to November cash bridge.** The midpoint of management’s $2.5–$2.9 billion FY2026 operating cash guidance, less $5.383 billion reported through September, implies a $2.683 billion Q4 outflow. I allocate two-thirds to October–November, including $1.264 billion of nonliquid working-capital buildup, and model $0.163 billion of net capex, $0.053 billion of other investment and the $0.106 billion November dividend. The tender removed $1.566482 billion of principal for $1.499994 billion before accrued interest. I assume the full purchase consideration was funded from the available revolver pending disclosure of the funding mix. This preserves operating liquidity and carries the funding cost into the forecast. Ordinary interest cash timing is included in the Q4 cash bridge. The old $1.200 billion clinic JV liability is replaced with an estimated $0.261 billion liability based on the earnings release’s $2.14 per-share charge. The opening equity bridge carries the estimated book adjustment before any separate deferred-tax true-up. There is no cash gain from this adjustment. [Humana, September 2026 Form 10-Q, cash flows, Notes 5, 10 and 12, and Item 2 liquidity](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm) · [Humana, 3Q2026 earnings release, cash guidance and JV reconciliation](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm) · [Humana, November tender results, Form 8-K Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/49071/000004907126000070/exhibit992.htm)

| Operating balance, USD bn | September 30 adjusted | November 30 pro forma |
|---|---:|---:|
| Operating cash and investments | 23.615 | 21.503 |
| Receivables | 2.865 | 2.865 |
| Other current operating assets | 10.117 | 11.381 |
| Claims payable | 13.127 | 13.127 |
| Other current operating liabilities | 6.358 | 6.358 |
| **Net operating working capital** | **17.112** | **16.265** |
| Long-term operating assets | 16.620 | 16.705 |
| Long-term operating liabilities | 2.235 | 1.296 |
| Financing debt including swaps | 13.059 | 12.993 |
| Common equity on operating basis | 18.375 | 18.618 |
| Noncontrolling interest | 0.063 | 0.063 |

### Annual operating and owner cash schedules

**Insurance** is premiums and net external service revenue. **CW** shows gross and external CenterWell revenue. Consolidated **Revenue** equals Insurance, external CenterWell and net investment income. **NI** is normalized income to common after interest, taxes, the modeled JV result and $0.012 billion annual noncontrolling income. **WC** is working-capital investment. **Other** includes acquisition, clinic and JV capital, including the late-period capacity investment. **Borrow** is net borrowing. Owner cash is `NI + D&A − capex − WC − Other + Borrow`. All displayed schedule amounts are rounded to USD billions.

### A — Underwriting Repair

Repricing lifts the margin in 2027, and better Stars funding and cohort maturation lift it again in 2028. From 2029, benefit competition absorbs part of the improvement. Administrative leverage and a mature CenterWell service margin keep consolidated operating margin near 3.4% by the end. **Value: $467.72 per share.**

| Year | Insurance | CW gross/ext. | Inv. income | Revenue | Op. margin | EBIT | Interest/tax | NI | D&A/capex | WC/other | Borrow | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027 | 162.59 | 29.04/7.60 | 0.95 | 171.14 | 2.65% | 4.53 | 0.81/0.92 | 2.74 | 0.78/0.68 | 1.09/0.37 | 0.56 | 1.95 |
| 2028 | 173.61 | 31.07/8.47 | 0.97 | 183.06 | 3.43% | 6.28 | 0.83/1.35 | 4.04 | 0.82/0.77 | 1.14/0.40 | 0.62 | 3.16 |
| 2029 | 182.61 | 32.92/9.33 | 1.02 | 192.96 | 3.54% | 6.83 | 0.86/1.48 | 4.44 | 0.85/0.82 | 0.78/0.39 | 0.47 | 3.77 |
| 2030 | 191.31 | 34.73/10.17 | 1.06 | 202.54 | 3.53% | 7.16 | 0.89/1.56 | 4.67 | 0.88/0.86 | 0.75/0.38 | 0.46 | 4.02 |
| 2031 | 199.85 | 36.49/10.96 | 1.10 | 211.91 | 3.52% | 7.47 | 0.91/1.63 | 4.89 | 0.91/0.89 | 0.71/0.37 | 0.44 | 4.27 |
| 2032 | 208.28 | 38.18/11.71 | 1.13 | 221.13 | 3.49% | 7.73 | 0.94/1.69 | 5.07 | 0.94/0.91 | 0.79/0.37 | 0.47 | 4.40 |
| 2033 | 216.56 | 39.77/12.40 | 1.17 | 230.13 | 3.47% | 7.98 | 0.96/1.75 | 5.24 | 0.96/0.94 | 0.76/0.37 | 0.46 | 4.60 |
| 2034 | 224.77 | 41.33/13.07 | 1.21 | 239.05 | 3.45% | 8.24 | 0.99/1.81 | 5.42 | 0.99/0.97 | 0.78/0.69 | 0.60 | 4.57 |
| 2035 | 232.90 | 42.86/13.72 | 1.25 | 247.88 | 3.43% | 8.50 | 1.02/1.87 | 5.59 | 1.02/1.01 | 0.77/1.06 | 0.75 | 4.53 |
| 2036 | 240.93 | 44.37/14.34 | 1.30 | 256.56 | 3.41% | 8.76 | 1.07/1.92 | 5.76 | 1.05/1.05 | 0.75/1.48 | 0.92 | 4.45 |

### B — Integrated Advantage

Clinic and pharmacy investment initially lowers owner distributions relative to A. From 2029, mature clinics and external payer volumes improve CenterWell returns while coordinated care lowers Insurance’s medical cost relative to premiums. Both effects mature by 2033. Competitive pricing and additional capacity spending then limit incremental cash growth. **Value: $694.02 per share.**

| Year | Insurance | CW gross/ext. | Inv. income | Revenue | Op. margin | EBIT | Interest/tax | NI | D&A/capex | WC/other | Borrow | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027 | 163.56 | 29.54/7.82 | 0.95 | 172.33 | 2.77% | 4.78 | 0.80/0.98 | 2.93 | 0.82/0.83 | 1.48/0.78 | 0.94 | 1.60 |
| 2028 | 175.88 | 32.18/8.97 | 0.99 | 185.85 | 3.73% | 6.93 | 0.85/1.51 | 4.52 | 0.89/0.95 | 1.61/0.84 | 1.04 | 3.05 |
| 2029 | 187.26 | 35.05/10.18 | 1.06 | 198.50 | 4.12% | 8.17 | 0.91/1.81 | 5.42 | 0.95/1.04 | 1.10/0.83 | 0.84 | 4.23 |
| 2030 | 198.63 | 38.01/11.44 | 1.11 | 211.18 | 4.30% | 9.08 | 0.95/2.03 | 6.08 | 1.02/1.09 | 1.14/0.82 | 0.85 | 4.89 |
| 2031 | 210.04 | 41.03/12.73 | 1.17 | 223.94 | 4.48% | 10.02 | 1.00/2.26 | 6.77 | 1.09/1.14 | 1.13/0.81 | 0.82 | 5.61 |
| 2032 | 221.27 | 43.93/14.00 | 1.22 | 236.49 | 4.58% | 10.82 | 1.04/2.45 | 7.35 | 1.15/1.18 | 1.03/0.79 | 0.77 | 6.27 |
| 2033 | 232.18 | 46.63/15.21 | 1.27 | 248.66 | 4.67% | 11.61 | 1.09/2.65 | 7.93 | 1.21/1.21 | 0.97/0.77 | 0.72 | 6.91 |
| 2034 | 242.83 | 49.22/16.36 | 1.32 | 260.51 | 4.63% | 12.07 | 1.13/2.76 | 8.26 | 1.26/1.25 | 1.04/1.18 | 0.92 | 6.97 |
| 2035 | 253.13 | 51.67/17.41 | 1.38 | 271.92 | 4.59% | 12.48 | 1.18/2.85 | 8.55 | 1.31/1.29 | 0.98/1.70 | 1.11 | 6.98 |
| 2036 | 263.01 | 53.95/18.33 | 1.43 | 282.77 | 4.55% | 12.85 | 1.24/2.94 | 8.79 | 1.35/1.32 | 0.92/2.34 | 1.34 | 6.90 |

### C — Network Erosion

The 2028 bonus year provides temporary relief. Subsequent enrollment and provider losses reduce fixed-cost absorption and make retention more expensive. The 2027 membership decline goes against management’s early enrollment expectation and assumes recapture weakens once elections and retention are known. From 2032, exits and lower overhead stabilize the remaining book. **Value: $123.38 per share.** [Humana, November 6 earnings call, pp. 7–8, early enrollment and retention](https://humana.gcs-web.com/static-files/ee1da3f7-c7e5-476b-9d8b-ba70be06e5e9)

| Year | Insurance | CW gross/ext. | Inv. income | Revenue | Op. margin | EBIT | Interest/tax | NI | D&A/capex | WC/other | Borrow | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027 | 157.95 | 27.92/7.31 | 0.95 | 166.21 | 1.77% | 2.95 | 0.88/0.50 | 1.50 | 0.76/0.60 | 1.12/0.27 | 0.51 | 0.78 |
| 2028 | 160.21 | 28.08/7.64 | 0.97 | 168.82 | 2.13% | 3.60 | 0.93/0.65 | 1.94 | 0.76/0.56 | 0.60/0.15 | 0.23 | 1.62 |
| 2029 | 160.38 | 27.83/7.77 | 0.99 | 169.13 | 1.34% | 2.27 | 0.97/0.30 | 0.90 | 0.73/0.53 | 0.51/0.09 | 0.17 | 0.66 |
| 2030 | 161.41 | 27.79/7.89 | 1.01 | 170.30 | 1.24% | 2.12 | 0.99/0.26 | 0.77 | 0.70/0.53 | 0.05/0.08 | −0.01 | 0.80 |
| 2031 | 163.57 | 28.01/8.02 | 1.01 | 172.59 | 1.20% | 2.08 | 0.99/0.25 | 0.74 | 0.69/0.55 | 0.18/0.09 | 0.05 | 0.67 |
| 2032 | 166.57 | 28.44/8.19 | 1.01 | 175.78 | 1.33% | 2.33 | 0.99/0.32 | 0.94 | 0.68/0.58 | 0.14/0.11 | 0.06 | 0.86 |
| 2033 | 170.42 | 29.09/8.42 | 1.01 | 179.86 | 1.46% | 2.62 | 0.98/0.40 | 1.18 | 0.68/0.62 | 0.22/0.14 | 0.13 | 1.00 |
| 2034 | 174.43 | 29.81/8.67 | 1.03 | 184.13 | 1.55% | 2.86 | 0.98/0.45 | 1.35 | 0.69/0.65 | 0.18/0.21 | 0.14 | 1.15 |
| 2035 | 178.54 | 30.58/8.94 | 1.04 | 188.52 | 1.64% | 3.09 | 0.99/0.51 | 1.53 | 0.70/0.67 | 0.18/0.29 | 0.18 | 1.27 |
| 2036 | 182.74 | 31.42/9.23 | 1.05 | 193.03 | 1.73% | 3.33 | 1.00/0.57 | 1.71 | 0.71/0.69 | 0.18/0.38 | 0.22 | 1.39 |

### D — Payment Reset

The 2028 bonus still lifts earnings. A material payment reset from 2029 slows premium growth and raises the benefit ratio, with an additional cost of redesign and compliance. Local networks survive. The margin recovers gradually as Humana changes benefits and operating costs, with a lasting reduction in the spread available under the old funding regime. **Value: $178.09 per share.**

| Year | Insurance | CW gross/ext. | Inv. income | Revenue | Op. margin | EBIT | Interest/tax | NI | D&A/capex | WC/other | Borrow | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027 | 162.21 | 28.80/7.55 | 0.95 | 170.71 | 2.55% | 4.36 | 0.84/0.87 | 2.58 | 0.78/0.71 | 1.63/0.34 | 0.79 | 1.47 |
| 2028 | 172.32 | 30.48/8.26 | 1.00 | 181.57 | 3.35% | 6.08 | 0.89/1.29 | 3.84 | 0.83/0.77 | 1.16/0.36 | 0.61 | 2.99 |
| 2029 | 172.27 | 30.81/8.57 | 1.05 | 181.89 | 1.74% | 3.16 | 0.97/0.53 | 1.59 | 0.82/0.70 | 0.65/0.15 | 0.28 | 1.19 |
| 2030 | 172.70 | 31.14/8.83 | 1.08 | 182.61 | 1.62% | 2.96 | 1.00/0.47 | 1.41 | 0.79/0.67 | 0.36/0.16 | 0.17 | 1.18 |
| 2031 | 174.68 | 31.62/9.08 | 1.08 | 184.85 | 1.65% | 3.05 | 1.02/0.49 | 1.46 | 0.77/0.66 | 0.54/0.18 | 0.25 | 1.11 |
| 2032 | 177.96 | 32.29/9.38 | 1.10 | 188.44 | 1.70% | 3.21 | 1.03/0.53 | 1.58 | 0.77/0.68 | 0.32/0.20 | 0.18 | 1.33 |
| 2033 | 182.55 | 33.18/9.73 | 1.11 | 193.39 | 1.75% | 3.38 | 1.03/0.57 | 1.71 | 0.77/0.71 | 0.47/0.21 | 0.26 | 1.35 |
| 2034 | 187.37 | 34.14/10.09 | 1.14 | 198.61 | 1.81% | 3.60 | 1.04/0.63 | 1.88 | 0.78/0.74 | 0.51/0.22 | 0.28 | 1.48 |
| 2035 | 192.31 | 35.16/10.47 | 1.17 | 203.95 | 1.89% | 3.85 | 1.05/0.69 | 2.05 | 0.80/0.76 | 0.52/0.24 | 0.30 | 1.63 |
| 2036 | 197.38 | 36.23/10.87 | 1.20 | 209.44 | 1.96% | 4.10 | 1.06/0.75 | 2.24 | 0.81/0.79 | 0.53/0.27 | 0.32 | 1.78 |

### Annual closing operating balances

Long-term operating liabilities of **$1.296 billion** and noncontrolling interest of **$0.063 billion** apply to every row. Long assets roll by net capex plus other investment less D&A. Debt rolls by net borrowing. Common equity rolls by normalized net income less modeled owner distributions. A negative distribution would be an owner contribution with the share count fixed. The unrounded closing balances reconcile in all 40 base years.

| Outcome/period | Cash/inv. | Receivables | Other current assets | Claims | Other current liabilities | Long assets | Debt | Common equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A1 | 22.41 | 3.02 | 11.99 | 13.37 | 6.70 | 16.97 | 13.55 | 19.41 |
| A2 | 23.80 | 3.23 | 12.85 | 14.20 | 7.18 | 17.32 | 14.17 | 20.29 |
| A3 | 24.83 | 3.40 | 13.52 | 14.93 | 7.56 | 17.69 | 14.65 | 20.96 |
| A4 | 25.83 | 3.57 | 14.19 | 15.64 | 7.93 | 18.05 | 15.11 | 21.61 |
| A5 | 26.79 | 3.74 | 14.85 | 16.34 | 8.29 | 18.39 | 15.55 | 22.23 |
| A6 | 27.83 | 3.90 | 15.49 | 17.04 | 8.65 | 18.74 | 16.02 | 22.89 |
| A7 | 28.83 | 4.06 | 16.12 | 17.72 | 9.00 | 19.08 | 16.47 | 23.53 |
| A8 | 29.85 | 4.21 | 16.74 | 18.39 | 9.35 | 19.76 | 17.08 | 24.39 |
| A9 | 30.86 | 4.37 | 17.36 | 19.06 | 9.70 | 20.81 | 17.83 | 25.45 |
| A10 | 31.84 | 4.52 | 17.96 | 19.72 | 10.03 | 22.29 | 18.75 | 26.75 |
| B1 | 22.81 | 3.04 | 12.09 | 13.44 | 6.75 | 17.50 | 13.93 | 19.95 |
| B2 | 24.66 | 3.29 | 13.05 | 14.36 | 7.29 | 18.40 | 14.97 | 21.42 |
| B3 | 26.03 | 3.51 | 13.93 | 15.24 | 7.78 | 19.33 | 15.81 | 22.60 |
| B4 | 27.47 | 3.73 | 14.82 | 16.15 | 8.28 | 20.23 | 16.66 | 23.80 |
| B5 | 28.90 | 3.95 | 15.71 | 17.06 | 8.77 | 21.08 | 17.48 | 24.96 |
| B6 | 30.22 | 4.17 | 16.58 | 17.97 | 9.26 | 21.90 | 18.25 | 26.04 |
| B7 | 31.48 | 4.39 | 17.43 | 18.84 | 9.74 | 22.67 | 18.97 | 27.06 |
| B8 | 32.82 | 4.60 | 18.26 | 19.71 | 10.20 | 23.84 | 19.89 | 28.35 |
| B9 | 34.09 | 4.80 | 19.03 | 20.55 | 10.64 | 25.53 | 21.00 | 29.92 |
| B10 | 35.29 | 4.99 | 19.80 | 21.35 | 11.06 | 27.84 | 22.33 | 31.81 |
| C1 | 22.38 | 2.92 | 11.62 | 13.05 | 6.49 | 16.81 | 13.50 | 19.34 |
| C2 | 22.97 | 2.97 | 11.79 | 13.16 | 6.59 | 16.76 | 13.73 | 19.66 |
| C3 | 23.59 | 2.97 | 11.80 | 13.27 | 6.59 | 16.65 | 13.90 | 19.89 |
| C4 | 23.67 | 2.99 | 11.89 | 13.36 | 6.64 | 16.56 | 13.88 | 19.87 |
| C5 | 23.92 | 3.03 | 12.05 | 13.55 | 6.73 | 16.51 | 13.93 | 19.94 |
| C6 | 24.15 | 3.09 | 12.28 | 13.80 | 6.86 | 16.52 | 13.99 | 20.03 |
| C7 | 24.48 | 3.16 | 12.57 | 14.11 | 7.02 | 16.60 | 14.12 | 20.21 |
| C8 | 24.78 | 3.24 | 12.87 | 14.44 | 7.19 | 16.77 | 14.26 | 20.41 |
| C9 | 25.08 | 3.32 | 13.18 | 14.78 | 7.36 | 17.03 | 14.44 | 20.67 |
| C10 | 25.38 | 3.40 | 13.50 | 15.12 | 7.54 | 17.38 | 14.66 | 20.98 |
| D1 | 22.95 | 3.01 | 11.96 | 13.34 | 6.68 | 16.97 | 13.78 | 19.73 |
| D2 | 24.33 | 3.21 | 12.74 | 14.10 | 7.11 | 17.27 | 14.39 | 20.58 |
| D3 | 25.16 | 3.19 | 12.68 | 14.25 | 7.09 | 17.31 | 14.67 | 20.99 |
| D4 | 25.53 | 3.21 | 12.74 | 14.29 | 7.12 | 17.35 | 14.84 | 21.22 |
| D5 | 26.12 | 3.25 | 12.91 | 14.46 | 7.21 | 17.42 | 15.09 | 21.58 |
| D6 | 26.53 | 3.31 | 13.17 | 14.73 | 7.35 | 17.53 | 15.26 | 21.83 |
| D7 | 27.14 | 3.40 | 13.52 | 15.12 | 7.55 | 17.68 | 15.52 | 22.19 |
| D8 | 27.79 | 3.50 | 13.89 | 15.51 | 7.76 | 17.85 | 15.80 | 22.59 |
| D9 | 28.46 | 3.59 | 14.26 | 15.92 | 7.97 | 18.06 | 16.11 | 23.02 |
| D10 | 29.14 | 3.69 | 14.64 | 16.33 | 8.18 | 18.30 | 16.43 | 23.47 |

### Terminal cash and present value

Period 11 grows period-10 operating earnings at \(g\) and charges interest on closing period-10 debt. The model invests \(g/R\) of period-11 NOPAT and borrows \(L\) of that investment. The terminal cash flow is after those amounts. Both terminal and annual cash flows are discounted using 9.34%. Period-10 growth of 3.50%, 3.99%, 2.39% and 2.69% in A–D is close to the corresponding perpetual rate. All four going-concern values are positive before flooring.

| ID | \(g\) | P11 NOPAT | P11 NI | P11 reinvestment | P11 borrowing | P11 owner cash | Terminal value | PV of years 1–10 | PV of terminal | Excess | Equity before floor | Unfloored $/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 3.50% | 6.800 | 5.943 | 2.302 | 0.954 | 4.596 | 78.695 | 23.988 | 32.222 | 0.775 | 56.985 | 467.72 |
| B | 3.80% | 10.006 | 9.105 | 3.353 | 1.390 | 7.142 | 128.917 | 30.997 | 52.786 | 0.775 | 84.558 | 694.02 |
| C | 2.00% | 2.548 | 1.746 | 0.546 | 0.226 | 1.426 | 19.432 | 6.301 | 7.957 | 0.775 | 15.033 | 123.38 |
| D | 2.50% | 3.152 | 2.299 | 0.801 | 0.332 | 1.830 | 26.755 | 9.968 | 10.955 | 0.775 | 21.698 | 178.09 |

### E — Capital Restructuring

The middle case uses a 2029 creditor-controlled runoff or sale. It applies recovery rates to the adjusted November operating balance and assumes claims, capital restrictions and refinancing failure absorb any interim distributions. Gentiva proceeds are included in the waterfall. **Unfloored value is −$19.50 per share and common recovery is $0.00 per share.** An orderly sale could achieve more. Cigna’s Medicare sale included statutory surplus in the consideration, so applying its price on top of Humana’s recovering financial assets would count part of the same capital twice. Bright Health provides a precedent for restrictions and asset sales in distress, with materially different starting liquidity from Humana. [Cigna, 2025 Form 10-K, Note 4, HCSC transaction and proceeds](https://www.sec.gov/Archives/edgar/data/1739940/000173994026000006/ci-20251231.htm) · [NeueHealth, 2024 Form 10-K, Items 1A and 7, insurance supervision, liquidity and portfolio sales](https://www.sec.gov/Archives/edgar/data/1671284/000167128425000004/neue-20241231.htm)

| Recovery item | Assumption | USD bn |
|---|---|---:|
| Operating cash and securities | 97.5% of 21.503 | 20.966 |
| Receivables | 92% of 2.865 | 2.636 |
| Other operating current assets | 75% of 11.381 | 8.536 |
| PP&E and other long assets | 40% of 2.070 PP&E, 25% of 3.917 other assets | 1.807 |
| Remaining JV interests and goodwill | 50% of 0.171 remaining JV interests, zero separate goodwill recovery | 0.086 |
| Gentiva | Net disposal value | 0.775 |
| **Recoverable assets** | | **34.805** |
| Policyholder claims | 112% of 13.127 | (14.702) |
| Other operating liabilities | 6.358 current and 1.296 long-term | (7.654) |
| Financing claims and minority interests | 12.993 debt and swaps, 0.063 minority interests | (13.056) |
| Incremental audit and runoff costs | Stress allowance for additional settlements, fees and operations | (2.500) |
| **Unfloored residual in 2029** | | **(3.106)** |

## Material assumptions and evidence

- **Insurance revenue and gross margin, A–D.** I forecast individual MA, group MA, Part D and state business from average covered units times premium per covered unit. FY2026 nine-month premium inputs were $85.746, $8.555, $8.626 and $10.474 billion, with $1.843 billion of other premiums and $0.702 billion in net related services. The corresponding Q4 assumptions are $29.000, $2.780, $3.000, $3.660, $0.650 and $0.290 billion. Nine-month monthly rates for individual MA, group MA and Part D were $1,485, $1,305 and $244. Q4 uses $1,485, $1,290 and $249. The state line uses a 1.62 million average-equivalent base and its own blended rate, since the disclosed Medicaid monthly rate covers a narrower base than state-and-other premiums. Humana’s early recapture and CMS’s final payment update support A and B. D’s 2029 pricing shock is a conditional judgment about material reform. The published ADVaNCE proposal covers selected states, and its alternative risk-adjustment model is a shadow test. C uses the historical price-volume trade-off and contract exits as evidence for the mechanism. [Humana, 3Q2026 detailed earnings release, statistical supplement and guidance](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm) · [CMS, CY2027 rate announcement, Net Impact](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-rate-announcement) · [CMS, ADVaNCE MA, Design and Participant Information](https://www.cms.gov/priorities/innovation/advance-ma-aligning-data-value-nurture-competition-efficiency-medicare-advantage-model) · [Elevance, September 2026 Form 10-Q, Item 2, Health Benefits membership and pricing](https://www.sec.gov/Archives/edgar/data/1156039/000115603926000071/elv-20260930.htm)
- **CenterWell, A–D.** Nine-month gross pharmacy, primary care and home revenue was $11.076, $6.076 and $2.895 billion. External revenue was $1.243, $2.575 and $1.062 billion. Q4 gross estimates are $4.240, $2.190 and $0.915 billion, including external estimates of $0.600, $1.010 and $0.400 billion. External revenue grows from service-volume and yield drivers. Internal revenue uses combined Medicare contract volume and spending per covered contract. Intersegment revenue and its matching expense eliminate. The FY2025 and 9M2026 gross segment margins were about 5.96% and 4.98%, respectively. B’s greater margin and growth require sustained clinical savings and external renewals. C and D taper investment earlier. CVS’s clinic closures support the downside to weak utilization, reimbursement or site returns. [Humana, September 2026 Form 10-Q, Note 14 and Item 2, CenterWell revenues and operating costs](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm) · [Humana, 2025 Form 10-K, segment disclosures](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm) · [CVS, 2025 Form 10-K, Note 6, Health Care Delivery impairment](https://www.sec.gov/Archives/edgar/data/64803/000006480326000010/cvs-20251231.htm)
- **Underwriting and expenses, A–D.** Insurance benefits are a percentage of premiums. Administration is a percentage of premiums plus service revenue. Insurance D&A charged directly in the segment is 0.35% of that same base. Corporate expense is a percentage of external revenue excluding investment income. SBC is expensed at 0.15% of that revenue, close to the $231 million trailing charge on $154.185 billion of sales. The cost curves include recurring severance, marketing, technology, and ordinary audit and compliance work. The filings disclose no separate material R&D forecast series. The benefit and administration ratios start from FY2025 Insurance ratios of 90.4% and 9.1%, plus 9M2026 ratios of 91.4% and 7.4%. The earlier reserve releases and the JV option gain are excluded as recurring sources of margin improvement. [Humana, 2025 Form 10-K, Item 7, Insurance ratios and Note 14, SBC](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm) · [Humana, September 2026 Form 10-Q, Item 2, claims development and operating cost ratio](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm)
- **Capital and liability classification, A–E.** The latest operating capital starts with reported equity of $18.888 billion and debt of $12.504 billion. I add $0.555 billion of associated interest-rate swap liabilities to financing debt and remove an estimated $0.450 billion Gentiva carrying amount from operating capital. This gives $31.497 billion of invested capital and fixes \(L\) from September. Claims, accruals, unearned premiums, operating leases, settlement overdrafts and the asset-linked JV obligation are operating. Defined-contribution retirement expense remains in operating costs. I found no separately disclosed funded pension debt or material Humana finance lease. Identifiable matched funding is netted against its assets. This includes $2.700 billion of GLP-1 Bridge liabilities against cash and rebate receivables, $0.818 billion of securities-lending collateral against its return obligation and the $0.100 billion FHLB advance against pledged liquidity. Other pass-through and immaterial deposit-accounted reinsurance balances remain within net operating working capital. [Humana, September 2026 Form 10-Q, Notes 2, 4, 5 and 12, and Item 2 liquidity](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm) · [Humana, 2025 Form 10-K, operating lease and employee-benefit notes](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm)
- **Operating liquidity and excess assets, A–E.** I treat the policyholder portfolio and reported approximately $0.5 billion of parent liquidity as required operating funding. This gives zero separately credited excess cash. The sole excess investment is Gentiva at $0.775 billion, from $0.900 billion announced gross value, $0.1125 billion tax on the estimated gain, and $0.0125 billion for timing and closing risk. The $0.450 billion book and tax basis is a judgment informed by the ownership share and investee equity disclosure. The sale had been announced, with Q4 closing expected. Receipt and actual tax basis were unverified. There is no Gentiva income in the forecast, and the JV earnings line represents continuing interests. [Humana, Gentiva announcement, transaction value and conditions](https://policy.humana.com/news-and-resources/news-press/2026/humana-announces-agreement-to-divest-minority-interest-in) · [Humana, 3Q2026 prepared remarks, cash and asset divestiture](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/a3q2026humanaincpostedrema.htm) · [Humana, 2025 Form 10-K, Note 4, Gentiva ownership and equity](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm)
- **Reinvestment and financing, A–D.** Trailing net capex was $0.569 billion, cash-flow D&A $0.763 billion and acquisition investment $1.083 billion, including MaxHealth. I use cash-flow D&A in owner cash and avoid charging it again in the earnings bridge. The asset side includes lease and operating capital in the relevant aggregates. Net working capital scales from the fall balance and includes retained insurance liquidity. I forecast 33 days of benefit costs in claims payable, use opening ratios for the other gross current lines, and solve for retained operating liquid assets. Net investment is net capex less D&A plus working-capital investment and other capital. Each period borrows \(L\) times net investment and refinances existing debt. Starting financing cost is anchored to $0.607 billion of nine-month interest and disclosed notes and revolver terms. Minimum modeled EBIT-to-interest coverage is 5.63×, 5.98×, 2.09× and 2.95× for A–D. Peak modeled book debt share is 41.20%. This supports the funding convention, while C has the least headroom. The comparison uses book ratios rather than the lender’s covenant definition. [Humana, September 2026 Form 10-Q, cash-flow statement, Notes 3 and 12, and liquidity disclosures](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm)
- **Income taxes, A–D.** I use 25% on positive normalized pretax earnings. Humana disclosed a 21% federal statutory rate, a 25.5% FY2024 effective rate, 25.2% for FY2023 and 24.8% for 9M2026. FY2025’s 17.4% was affected by a disposal tax benefit. Cash taxes were $0.272 billion in FY2025, $0.570 billion in FY2024 and $0.290 billion in 9M2026. Humana disclosed approximately $0.5 million of federal losses, $2.0 billion of state losses, $141 million of Puerto Rico losses and a $139 million valuation allowance across certain deferred tax assets. I assign no separate value to those tax assets because utilization by jurisdiction and year is unavailable. I also assign no separate one-time litigation payment in the middle going-concern paths, given the unresolved exposure. D captures recurring payment deterioration and E includes an explicit runoff allowance. [Humana, 2025 Form 10-K, income tax rate reconciliation, cash taxes and losses](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm) · [Humana, September 2026 Form 10-Q, Notes 11 and 13](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm)
- **Fade and terminal growth, A–D.** \(g\) is 3.50%, 3.80%, 2.00% and 2.50%, respectively. These are mature-company judgments informed by the size of MA, reimbursement pressure and CMS’s 4.1% nominal GDP and 5.4% national health expenditure growth outlook over 2025–2034. B retains stronger volume and external-care growth. C and D mature on weaker bases. To bring period-10 investment into line with the terminal requirement, I phase in one-third, two-thirds and then all of the gap to steady investment in periods 8–10. Period-10 incremental capacity investment from this rule is $1.097 billion, $1.578 billion, $0.187 billion and $0.021 billion. This is modeled as long-lived clinical, network and technology capital. The exact mix is unverified. A and B therefore fund materially more growth capacity than the trailing organic capex line alone implies. [CMS, NHE Projections 2025–2034, forecast summary](https://www.cms.gov/files/document/nhe-projections-forecast-summary.pdf) · [MedPAC, March 2026 Medicare Payment Policy Report, Chapter 12, enrollment and competition](https://www.medpac.gov/document/chapter-12-the-medicare-advantage-program-status-report-march-2026-report/) · [Humana, September 2026 Form 10-Q, Item 2, acquisition and clinic JV capital](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm)

### Forecast inputs

The vectors below are exact anchor assumptions for fiscal 2027, 2028, 2029, 2031, 2033 and 2036. Intervening years are interpolated linearly before the November calendar conversion. Product volume and yield changes compound separately. The common opening operating-portfolio yield curve is **4.40 / 4.35 / 4.30 / 4.25 / 4.20 / 4.20%**. The latest $0.976 billion trailing investment income and the size and composition of the insurance portfolio anchor that yield. [Humana, September 2026 Form 10-Q, Item 1, investment income, investment securities and portfolio risk](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm)

| Revenue driver, % | A | B | C | D |
|---|---|---|---|---|
| Individual MA volume | 2 / 2.5 / 2 / 1.5 / 1.1 / 0.7 | 2.7 / 3.1 / 3 / 2.7 / 2 / 1.1 | −1.5 / −3 / −3.5 / −1.5 / 0 / 0 | 1.75 / 2 / −0.6 / −0.5 / 0.35 / 0.5 |
| Individual MA premium per member | 3 / 5 / 3.3 / 3 / 2.9 / 2.75 | 3 / 5.1 / 3.55 / 3.2 / 3 / 2.8 | 2.75 / 3.75 / 2.5 / 2.3 / 2.1 / 2.15 | 3 / 4.8 / −1 / 1.15 / 2.1 / 2 |
| Group MA volume | 1 / 1 / 1 / 1 / 0.7 / 0.5 | 1.6 / 2.2 / 2 / 1.6 / 1.4 / 0.9 | −0.5 / −1 / −1 / 0 / 0.25 / 0.25 | 1 / 1 / 0.5 / 0.4 / 0.5 / 0.5 |
| Standalone Part D volume | 2 / 1 / 0 / 0.5 / 0.4 / 0.2 | 2 / 1 / 1 / 1 / 0.8 / 0.5 | 0 / −0.5 / −1 / −0.2 / 0.3 / 0.35 | 1 / 1 / 0 / 0.25 / 0.5 / 0.45 |
| Group MA and Part D premium per member | 2.9 / 3.4 / 3 / 2.9 / 2.8 / 2.7 | 2.9 / 3.4 / 3.1 / 3 / 2.9 / 2.8 | 2.7 / 3 / 2.7 / 2.5 / 2.3 / 2.25 | 2.9 / 3.2 / 0.7 / 1.4 / 2 / 2.1 |
| State and other contract volume | 4 / 3 / 2 / 2 / 1.5 / 1 | 5 / 4 / 4 / 3 / 2.3 / 1.3 | 3 / 2.5 / 2 / 1.25 / 1 / 0.85 | 4 / 3 / 2 / 1.7 / 1.35 / 1 |
| State and other premium per unit | 3 / 3 / 3 / 3 / 2.8 / 2.7 | 3 / 3.2 / 3.1 / 3 / 2.8 / 2.7 | 2.8 / 3 / 2.8 / 2.7 / 2.6 / 2.5 | 3 / 3 / 2.5 / 2.65 / 2.7 / 2.5 |
| Other premiums and service fees | 3 / 3.5 / 3.5 / 3.3 / 3.2 / 3.1 | 3.5 / 4 / 4 / 3.7 / 3.4 / 3.3 | 2.6 / 2.7 / 2.3 / 2.2 / 2.2 / 2.2 | 3 / 3.3 / 2 / 2.3 / 2.5 / 2.5 |
| External pharmacy volume | 8 / 7 / 6 / 4.5 / 3 / 1.7 | 10 / 10 / 9 / 7.5 / 5 / 2.4 | 4 / 2 / 1 / 0 / 0.6 / 0.9 | 7 / 6 / 3 / 1 / 1.4 / 1.4 |
| External primary-care volume | 11 / 11 / 9 / 6 / 4 / 2.6 | 16 / 15 / 13 / 10 / 7 / 3.2 | 5 / 2 / −2 / −1 / 1 / 1.5 | 10 / 8 / 2 / 1.5 / 2 / 2 |
| External home-health volume | 4 / 4 / 3.5 / 3 / 2.2 / 1.6 | 5 / 5 / 4.5 / 4 / 3 / 2 | 2 / 1 / 0 / 0.5 / 0.7 / 1 | 4 / 3 / 2 / 1 / 1.5 / 1.5 |
| CenterWell external yield | 2.5 / 2.7 / 2.7 / 2.5 / 2.3 / 2.2 | 2.6 / 2.7 / 2.7 / 2.6 / 2.5 / 2.3 | 2.5 / 2.5 / 2.2 / 2.1 / 2 / 2 | 2.5 / 2.6 / 1 / 1.5 / 2 / 2 |
| CenterWell internal spending per contract | 3 / 3.5 / 3 / 2.8 / 2.5 / 2.5 | 4 / 4.5 / 4.8 / 4.35 / 3.3 / 3 | 1.5 / 1 / 0.5 / 1.5 / 2 / 2.4 | 2.5 / 3 / 0 / 1.25 / 2 / 2.25 |

| Cost, capital and financing driver | A | B | C | D |
|---|---|---|---|---|
| Insurance benefit ratio, % | 91.15 / 90.55 / 90.60 / 90.65 / 90.73 / 90.78 | 91.06 / 90.30 / 90.10 / 89.95 / 89.90 / 90.00 | 91.80 / 91.35 / 92.12 / 92.15 / 92.05 / 91.95 | 91.20 / 90.61 / 92.10 / 92.05 / 92.00 / 91.90 |
| Insurance admin ratio, % | 7.46 / 7.35 / 7.28 / 7.26 / 7.24 / 7.22 | 7.42 / 7.32 / 7.24 / 7.15 / 7.10 / 7.12 | 7.72 / 7.75 / 7.81 / 7.82 / 7.72 / 7.60 | 7.49 / 7.35 / 7.65 / 7.63 / 7.60 / 7.53 |
| CenterWell gross operating margin, % | 5.4 / 5.75 / 6 / 6.1 / 6.15 / 6.1 | 5.55 / 6.05 / 6.45 / 7.1 / 7.6 / 7.5 | 5.05 / 4.75 / 4.25 / 4 / 4.25 / 4.5 | 5.3 / 5.6 / 5.1 / 4.95 / 5 / 5.2 |
| Corporate costs, % of revenue before investment income | 0.23 / 0.22 / 0.21 / 0.20 / 0.19 / 0.19 | 0.25 / 0.24 / 0.23 / 0.22 / 0.21 / 0.21 | 0.28 / 0.30 / 0.34 / 0.33 / 0.27 / 0.24 | 0.24 / 0.23 / 0.32 / 0.32 / 0.30 / 0.28 |
| Operating WC, % of fiscal revenue before investment income | 10.15 / 10.10 / 10 / 9.8 / 9.7 / 9.6 | 10.3 / 10.4 / 10.3 / 10.15 / 9.95 / 9.8 | 10.5 / 10.7 / 11 / 10.9 / 10.65 / 10.2 | 10.5 / 10.5 / 10.9 / 11.2 / 11.1 / 11 |
| Net capex, % of revenue before investment income | 0.40 / 0.43 / 0.43 / 0.42 / 0.41 / 0.41 | 0.50 / 0.52 / 0.53 / 0.51 / 0.49 / 0.47 | 0.36 / 0.33 / 0.31 / 0.32 / 0.35 / 0.36 | 0.42 / 0.43 / 0.38 / 0.36 / 0.37 / 0.38 |
| Cash-flow D&A, % of revenue before investment income | 0.46 / 0.45 / 0.44 / 0.43 / 0.42 / 0.41 | 0.48 / 0.48 / 0.48 / 0.49 / 0.49 / 0.48 | 0.46 / 0.45 / 0.43 / 0.40 / 0.38 / 0.37 | 0.46 / 0.46 / 0.45 / 0.42 / 0.40 / 0.39 |
| Other investment before capacity ramp, same base, % | 0.22 / 0.22 / 0.20 / 0.175 / 0.16 / 0.15 | 0.48 / 0.45 / 0.42 / 0.36 / 0.31 / 0.27 | 0.16 / 0.08 / 0.05 / 0.05 / 0.08 / 0.10 | 0.20 / 0.20 / 0.075 / 0.10 / 0.11 / 0.12 |
| Interest on opening debt, % | 6.20 / 6.15 / 6.10 / 6.05 / 6.00 / 6.00 | 6.15 / 6.10 / 6.05 / 6.00 / 5.95 / 5.90 | 6.75 / 6.90 / 7.10 / 7.15 / 7.00 / 6.90 | 6.45 / 6.45 / 6.75 / 6.90 / 6.75 / 6.60 |
| Continuing JV result, USD millions | −50 / −40 / −30 / −20 / −10 / 0 | −50 / −35 / −20 / 20 / 65 / 130 | −55 / −65 / −80 / −75 / −60 / −40 | −55 / −45 / −55 / −55 / −50 / −35 |

## Persistence

Humana’s derived historical ROIC was **11.05% in FY2023, 6.85% in FY2024, 6.96% in FY2025 and 5.71% in the September 2026 trailing period**. This is GAAP EBIT at a common 25% tax rate, divided by average reported debt plus total book equity, with operating investments retained. The capital endpoints in USD billions were 26.496 in 2022, 27.974 in 2023, 28.166 in 2024, 30.106 in 2025, 31.189 in September 2025 and 31.392 in September 2026. This historical measure approximates returns on all capital already committed. \(R\) measures returns on incremental terminal investment. Molina FY2024 was **18.54%** on the same simple reported debt-plus-equity basis, using $1.707 billion EBIT and capital endpoints of $6.395 and $7.419 billion. Its business mix makes it an upper reference for the modeled insurer returns. Damodaran’s January 2026 U.S. healthcare support services sample had **37.56% unadjusted after-tax ROIC**, a broad cross-check for B’s care-delivery component with limited comparability to owned clinics. [Humana, 2023 Form 10-K, consolidated balance sheets](https://www.sec.gov/Archives/edgar/data/49071/000004907124000012/hum-20231231.htm) · [Humana, 2025 Form 10-K, consolidated income and balance sheets](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm) · [Humana, September 2025 Form 10-Q, balance sheet](https://www.sec.gov/Archives/edgar/data/49071/000004907125000057/hum-20250930.htm) · [Humana, September 2026 Form 10-Q, income and balance sheets](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm) · [Molina, 2024 Form 10-K, operating results and consolidated balance sheets](https://www.sec.gov/Archives/edgar/data/1179929/000117992925000023/moh-20241231.htm) · [Damodaran, January 2026 U.S. Return on Capital by Sector, Healthcare Support Services row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html)

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital \(R\), versus \(r=9.34\%\) | Benchmark or peer for \(R\) |
|---|---:|---|---|---:|---|
| A | 3.41% | A 90.78% Insurance benefit ratio, 7.22% admin ratio and 6.1% CenterWell margin. Competitive bids give back some repaired spread. | Local provider networks and enrollment density in established MA markets. | **10.34%**. Reinvests **33.85%** of NOPAT. | Humana FY2023 and Molina FY2024. The judgment allows a modest enduring return from local contracting. |
| B | 4.55% | A 90.00% benefit ratio, 7.12% admin ratio and 7.5% CenterWell margin, supported by mature sites and repeatable savings. | Local density plus integrated distribution and lower delivered cost. | **11.34%**. Reinvests **33.51%** of NOPAT. | Molina FY2024 and the NYU Stern healthcare support sample. The return is substantially below both cross-checks. |
| C | 1.73% | A 91.95% benefit ratio, 7.60% admin ratio and 4.5% CenterWell margin on a smaller network. | None at group scale. | **9.34%**. Reinvests **21.41%** of NOPAT. | None at \(r\). |
| D | 1.96% | A 91.90% benefit ratio, 7.53% admin ratio and 5.2% CenterWell margin after repricing and a lasting funding reset. | Local network cost efficiency survives. Payment policy limits its economic capture. | **9.84%**. Reinvests **25.41%** of NOPAT. | Molina FY2024 gives scope for some network economics. The modeled premium over \(r\) is limited to 50 basis points. |

## Sensitivities

Values are USD per share and floored at zero. Each column is a separate rerun. The discount-rate cases retain the explicit investment plan and keep the same moat spread over the changed \(r\). The no-new-borrowing case keeps opening debt and sets all subsequent net borrowing to zero. The held-ratios case keeps the operating margin, net capex, D&A and working-capital ratios at A3, B7, C5 and D5, respectively.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $552.02 | $405.47 | $403.41 | $478.86 |
| B | $838.90 | $590.30 | $594.84 | $707.41 |
| C | $141.18 | $109.41 | $109.70 | $80.53 |
| D | $203.79 | $158.20 | $154.96 | $151.92 |
| E | $0.00 | $0.00 | $0.00 | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Underwriting Repair | 0.55 | $467.72 |
| B | Integrated Advantage | 0.20 | $694.02 |
| C | Network Erosion | 0.15 | $123.38 |
| D | Payment Reset | 0.08 | $178.09 |
| E | Capital Restructuring | 0.02 | $0.00 |
| | **Probability-weighted fair value** | **1.00** | **$428.80** |