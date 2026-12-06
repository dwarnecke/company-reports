**Constants.** Valuation date **November 30, 2026**. **\(r=0.0493+0.0441=0.0934\)**, using the November 30 nominal 10-year Treasury par yield and Damodaran’s November 1 trailing-12-month implied U.S. equity risk premium with adjusted payout. Diluted shares **839.658298 million**, the research estimate. Excess assets **$7.640919 billion**. **\(L=13.483/23.401=57.6171958463\%\)**. Schedules use USD billions, except percentages and per-share values. The PowerShell model uses USD millions and unrounded decimal inputs. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row and 10 Yr column][treasury] · [Aswath Damodaran, NYU Stern, November 1, 2026 implied ERP, adjusted-payout series][erp] · [PayPal, Q3 2026 Form 10-Q, cover, balance sheet and Notes 3, 6 and 9][q]

## Outcome schedules

The model uses the latest premium **dated on or before** the valuation date. Damodaran’s December 1 page lists 4.62% for the next observation and confirms 4.41% as the previous month’s figure. Sources were retrieved November 30, 2026, workspace time. The schedules and sensitivities are reproducible in `workings/03-model-dcf.ps1`. The decimal discount-factor check, probability sum, opening capitalization, annual balance-sheet rolls and terminal growth checks passed. [Aswath Damodaran, NYU Stern, December 1, 2026 implied ERP, current and previous observations][erp-next]

### Common opening balances and first-period bridge

| USD billions | September 30, 2026 | November 30, 2026 modeled opening |
|---|---:|---:|
| Required and trapped corporate liquidity | 5.500 | 5.500 |
| Trade and other operating working capital, net | (1.888) | (1.811) |
| Retained credit investment, net of customer funding | 6.805 | 6.920 |
| Property, equipment and identifiable intangibles, net | 1.859 | 1.961 |
| Goodwill and other net operating assets | 11.125 | 11.125 |
| **Operating invested capital** | **23.401** | **23.695** |
| Financing debt, including finance leases | 13.483 | 12.233 |
| Operating book equity | 9.918 | 11.462 |

September corporate cash and investments excluding strategic holdings were **$13.337 billion**. The November estimate deducts the **$1.250 billion** note scheduled to mature October 1 and **$0.926 billion** of estimated October–November repurchases, and adds **$0.572 billion** of estimated cash generation after capex and credit funding. That gives **$11.733 billion** before the operating and trapped cash reserve. Strategic holdings contribute **$1.408 billion** of estimated realizable value. The resulting **$7.641 billion** excess asset credit is added once. The note payment and other movements are bridge estimates, because a November corporate balance sheet was unavailable. [PayPal, Q3 2026 Form 10-Q, cash flow statement, Notes 9 and 12 and Item 2, Liquidity and Capital Resources][q] · [PayPal, Q3 2026 earnings presentation, slide 9, FY2026 repurchase and capex guidance][slides]

The Q4 2026 estimate is **$8.718 billion revenue, $4.041 billion transaction margin, $1.551 billion normalized operating income, $1.178 billion normalized net income and $0.400 billion cash capex**. Adding the first nine months gives **$15.701 billion** of FY2026 transaction margin and **$1.000 billion** of capex, in line with October guidance. Q4 revenue is modestly above the prior December quarter’s $8.676 billion. Q4 normalized net income is roughly $1.40 per modeled diluted share, versus $1.37 of GAAP guidance, reflecting the model’s normalized costs and interest treatment. Period 1 uses **36% of estimated Q4 2026** for December, then **90.5% of FY2027** for January through November. Each subsequent period uses the prior fiscal year’s December share and the current fiscal year’s January–November share. The cash is discounted to each November 30 period end. [PayPal, Q3 2026 earnings presentation, slides 9 and 14–15][slides] · [PayPal, Q3 2026 earnings release, October 2026 Guidance][release]

**Schedule key.** Transaction revenues are **online branded / PSP / P2P and other consumer**. Other value-added services are **customer-balance interest / credit and bank-partner revenue / other services**. These are modeled revenue allocations within PayPal’s one reportable segment. Gross contribution is revenue less processing costs and transaction and credit losses. Overhead includes support, sales, technology, G&A, recurring other costs and SBC. **WC / credit** gives investment in operating cash plus other working capital, followed by net credit investment. **Operating assets** shows required cash / trade working capital / net credit / fixed assets. Add **$11.125 billion** of goodwill and other net operating assets in every year. **Capital** shows ending invested capital / financing debt / operating book equity. Rounded entries may differ from displayed totals. [PayPal, Q3 2026 Form 10-Q, Notes 2 and 18 and Item 2, Operating Expenses][q] · [PayPal, Q3 2026 earnings presentation, slides 12–15, channel definitions and transaction margins][slides]

### A | Checkout Holds — $116.74 per share

Checkout placement and repeat wallet use improve across merchant cohorts. Revenue growth accelerates into periods 2–4, and gross contribution rises as stronger branded economics and funding mix offset lower PSP take rates. Support and overhead scale through period 5. Renewed pricing pressure and sustained investment in checkout, risk and technology bring operating margin from its **21.67%** peak to **21.03%** in period 10. This exceeds PayPal’s FY2025 margin, and depends on merchants continuing to pay for conversion and protection. [PayPal, Q3 2026 earnings call, pp. 6–7, U.S. merchant cohorts and investment][call] · [PayPal, FY2025 Form 10-K, statement of income and Item 7, expense drivers][k]

| Period | Transaction revenue | Other value-added | Revenue | Gross contribution | Overhead | EBIT / margin | Interest / tax | Net income | D&A / capex | WC / credit | Net debt raised | Owner cash flow | Operating assets | Capital |
|---:|---|---|---:|---:|---:|---|---|---:|---|---|---:|---:|---|---|
| 1 | 17.477/12.687/1.181 | 1.123/1.431/0.992 | 34.891 | 16.010 | 9.994 | 6.017 / 17.24% | 0.514/1.157 | 4.511 | 0.975/1.081 | 0.060/0.318 | 0.278 | 4.306 | 5.589/−1.840/7.238/2.067 | 24.178/12.511/11.667 |
| 2 | 18.588/13.494/1.326 | 1.150/1.525/1.059 | 37.142 | 17.088 | 10.371 | 6.717 / 18.09% | 0.540/1.301 | 5.045 | 1.019/1.079 | 0.242/0.355 | 0.379 | 4.766 | 5.949/−1.959/7.593/2.127 | 24.835/12.889/11.945 |
| 3 | 19.950/14.297/1.477 | 1.183/1.628/1.133 | 39.669 | 18.396 | 10.759 | 7.637 / 19.25% | 0.570/1.485 | 5.760 | 1.063/1.132 | 0.271/0.380 | 0.415 | 5.455 | 6.354/−2.092/7.973/2.196 | 25.555/13.304/12.251 |
| 4 | 21.339/15.076/1.628 | 1.224/1.730/1.202 | 42.200 | 19.737 | 11.108 | 8.629 / 20.45% | 0.604/1.684 | 6.532 | 1.105/1.183 | 0.272/0.326 | 0.390 | 6.245 | 6.759/−2.226/8.299/2.274 | 26.232/13.694/12.537 |
| 5 | 22.619/15.754/1.781 | 1.273/1.830/1.264 | 44.521 | 21.010 | 11.363 | 9.647 / 21.67% | 0.637/1.889 | 7.324 | 1.138/1.226 | 0.249/0.332 | 0.386 | 7.040 | 7.131/−2.348/8.631/2.363 | 26.901/14.080/12.821 |
| 6 | 23.612/16.394/1.856 | 1.324/1.908/1.321 | 46.415 | 21.885 | 11.846 | 10.039 / 21.63% | 0.662/1.966 | 7.625 | 1.175/1.268 | 0.203/0.306 | 0.347 | 7.370 | 7.434/−2.448/8.937/2.456 | 27.504/14.427/13.076 |
| 7 | 24.507/16.979/1.915 | 1.371/1.982/1.375 | 48.129 | 22.655 | 12.322 | 10.333 / 21.47% | 0.685/2.024 | 7.847 | 1.209/1.305 | 0.184/0.313 | 0.342 | 7.596 | 7.709/−2.539/9.250/2.552 | 28.097/14.769/13.328 |
| 8 | 25.312/17.501/1.967 | 1.412/2.055/1.423 | 49.671 | 23.344 | 12.757 | 10.587 / 21.31% | 0.709/2.072 | 8.037 | 1.238/1.337 | 0.166/0.282 | 0.315 | 7.805 | 7.956/−2.620/9.531/2.651 | 28.644/15.084/13.560 |
| 9 | 26.018/17.951/2.010 | 1.455/2.124/1.467 | 51.026 | 23.948 | 13.145 | 10.802 / 21.17% | 0.732/2.113 | 8.196 | 1.261/1.363 | 0.146/0.286 | 0.307 | 7.970 | 8.173/−2.691/9.817/2.753 | 29.177/15.391/13.786 |
| 10 | 26.732/18.404/2.053 | 1.498/2.196/1.511 | 52.395 | 24.557 | 13.540 | 11.017 / 21.03% | 0.754/2.154 | 8.354 | 1.285/1.389 | 0.147/0.295 | 0.315 | 8.122 | 8.392/−2.764/10.112/2.858 | 29.724/15.706/14.017 |

### B | Merchant Services — $80.28 per share

Processing wins and paid attachment accelerate in periods 2–5. Risk, payouts and invoicing support service revenue as branded fees weaken. Initial investment in technical sales and integration limits expense leverage. Overhead falls to about **26%** of revenue by period 5 and stays near that level. Lower basic-processing spreads and branded mix then pull margin from **16.92%** to **15.46%**. By period 10, modeled PSP transaction revenue and other services together exceed $22 billion. The durable return depends on the economics of the embedded portion of that business. [PayPal, Q3 2026 earnings call, pp. 7 and 18, PSP retention and paid attachment][call] · [Adyen, Q3 2026 Business Update, payments, billing and financial products][adyen]

| Period | Transaction revenue | Other value-added | Revenue | Gross contribution | Overhead | EBIT / margin | Interest / tax | Net income | D&A / capex | WC / credit | Net debt raised | Owner cash flow | Operating assets | Capital |
|---:|---|---|---:|---:|---:|---|---|---:|---|---|---:|---:|---|---|
| 1 | 16.800/12.795/1.120 | 1.118/1.425/1.034 | 34.291 | 15.464 | 9.791 | 5.673 / 16.54% | 0.514/1.087 | 4.238 | 0.959/1.079 | −0.005/0.128 | 0.140 | 4.135 | 5.493/−1.809/7.048/2.081 | 23.938/12.373/11.565 |
| 2 | 16.688/13.828/1.229 | 1.139/1.467/1.184 | 35.536 | 15.711 | 9.928 | 5.784 / 16.28% | 0.537/1.109 | 4.302 | 0.975/1.046 | 0.122/0.070 | 0.152 | 4.191 | 5.692/−1.886/7.119/2.152 | 24.202/12.525/11.677 |
| 3 | 16.584/14.898/1.345 | 1.162/1.507/1.373 | 36.868 | 16.052 | 10.051 | 6.001 / 16.28% | 0.560/1.150 | 4.461 | 0.988/1.062 | 0.130/0.103 | 0.177 | 4.331 | 5.905/−1.969/7.222/2.226 | 24.510/12.702/11.807 |
| 4 | 16.542/15.921/1.462 | 1.190/1.555/1.580 | 38.250 | 16.479 | 10.170 | 6.309 / 16.50% | 0.586/1.210 | 4.691 | 1.001/1.078 | 0.135/0.141 | 0.203 | 4.542 | 6.127/−2.055/7.363/2.303 | 24.862/12.905/11.957 |
| 5 | 16.548/16.843/1.580 | 1.225/1.608/1.788 | 39.592 | 16.957 | 10.259 | 6.698 / 16.92% | 0.613/1.285 | 4.984 | 1.012/1.091 | 0.130/0.147 | 0.205 | 4.833 | 6.342/−2.141/7.510/2.382 | 25.218/13.110/12.108 |
| 6 | 16.693/17.699/1.636 | 1.262/1.653/1.988 | 40.930 | 17.354 | 10.588 | 6.766 / 16.53% | 0.629/1.297 | 5.030 | 1.036/1.114 | 0.131/0.150 | 0.207 | 4.878 | 6.556/−2.224/7.661/2.460 | 25.578/13.318/12.260 |
| 7 | 16.882/18.426/1.679 | 1.300/1.702/2.170 | 42.159 | 17.736 | 10.914 | 6.822 / 16.18% | 0.646/1.306 | 5.067 | 1.059/1.135 | 0.119/0.188 | 0.221 | 4.904 | 6.753/−2.302/7.849/2.536 | 25.961/13.538/12.423 |
| 8 | 17.120/19.083/1.718 | 1.339/1.761/2.326 | 43.346 | 18.125 | 11.230 | 6.895 / 15.91% | 0.663/1.319 | 5.115 | 1.080/1.154 | 0.114/0.232 | 0.242 | 4.937 | 6.943/−2.378/8.080/2.610 | 26.381/13.780/12.601 |
| 9 | 17.364/19.668/1.754 | 1.379/1.827/2.446 | 44.437 | 18.480 | 11.522 | 6.958 / 15.66% | 0.682/1.329 | 5.155 | 1.098/1.170 | 0.103/0.242 | 0.240 | 4.978 | 7.118/−2.449/8.323/2.682 | 26.798/14.021/12.777 |
| 10 | 17.687/20.172/1.790 | 1.420/1.895/2.524 | 45.489 | 18.837 | 11.804 | 7.034 / 15.46% | 0.701/1.342 | 5.204 | 1.115/1.184 | 0.099/0.250 | 0.240 | 5.028 | 7.286/−2.519/8.573/2.750 | 27.215/14.261/12.954 |

### C | Venmo Finance — $75.14 per share

Recurring inflows, debit spend and credit support periods 2–5. Origination and servicing costs rise early, and retained credit investment peaks in period 3. As cohorts mature, costs and credit investment grow more slowly, while card and credit revenue continue to expand. The model produces **$2.017 billion** more period-10 consumer-related gross contribution than B, measured across other consumer transactions, credit and customer interest after direct consumer processing costs and the incremental consolidated loss charge. The figure is a scenario comparison. Reported Venmo standalone profit and capital are unavailable. Higher funding and servicing needs leave owner cash flow below B even with slightly higher period-10 EBIT. [Block, Q3 2026 shareholder letter, Cash App metrics and financial solutions][block] · [PayPal, Q3 2026 earnings call, pp. 6 and 10–11, Venmo activity and credit funding][call] · [PayPal, Q3 2026 Form 10-Q, Note 11][q]

| Period | Transaction revenue | Other value-added | Revenue | Gross contribution | Overhead | EBIT / margin | Interest / tax | Net income | D&A / capex | WC / credit | Net debt raised | Owner cash flow | Operating assets | Capital |
|---:|---|---|---:|---:|---:|---|---|---:|---|---|---:|---:|---|---|
| 1 | 16.800/12.687/1.254 | 1.159/1.470/1.000 | 34.370 | 15.498 | 9.922 | 5.576 / 16.22% | 0.514/1.067 | 4.160 | 0.961/1.112 | 0.004/0.571 | 0.418 | 3.853 | 5.505/−1.813/7.491/2.113 | 24.421/12.651/11.770 |
| 2 | 16.688/13.414/1.521 | 1.222/1.657/1.087 | 35.588 | 15.763 | 10.156 | 5.608 / 15.76% | 0.553/1.070 | 4.149 | 0.984/1.087 | 0.143/0.941 | 0.683 | 3.647 | 5.700/−1.865/8.431/2.215 | 25.607/13.334/12.272 |
| 3 | 16.584/14.119/1.845 | 1.294/1.905/1.195 | 36.942 | 16.164 | 10.394 | 5.770 / 15.62% | 0.607/1.093 | 4.240 | 1.008/1.110 | 0.158/1.096 | 0.781 | 3.666 | 5.917/−1.924/9.527/2.317 | 26.963/14.116/12.847 |
| 4 | 16.542/14.726/2.204 | 1.372/2.174/1.304 | 38.322 | 16.638 | 10.629 | 6.009 / 15.68% | 0.667/1.132 | 4.388 | 1.031/1.132 | 0.162/1.064 | 0.765 | 3.826 | 6.138/−1.983/10.592/2.418 | 28.290/14.880/13.410 |
| 5 | 16.548/15.279/2.583 | 1.454/2.438/1.409 | 39.711 | 17.145 | 10.856 | 6.289 / 15.84% | 0.729/1.178 | 4.567 | 1.054/1.153 | 0.164/0.972 | 0.712 | 4.043 | 6.361/−2.042/11.563/2.518 | 29.525/15.592/13.933 |
| 6 | 16.714/15.798/2.801 | 1.528/2.650/1.509 | 41.000 | 17.665 | 11.197 | 6.468 / 15.78% | 0.772/1.207 | 4.680 | 1.075/1.174 | 0.151/0.830 | 0.622 | 4.223 | 6.567/−2.098/12.393/2.617 | 30.604/16.214/14.391 |
| 7 | 16.971/16.258/2.991 | 1.591/2.823/1.601 | 42.234 | 18.177 | 11.538 | 6.639 / 15.72% | 0.811/1.235 | 4.790 | 1.095/1.193 | 0.146/0.642 | 0.510 | 4.415 | 6.765/−2.150/13.035/2.715 | 31.489/16.724/14.766 |
| 8 | 17.240/16.694/3.163 | 1.647/2.964/1.682 | 43.390 | 18.642 | 11.858 | 6.784 / 15.64% | 0.845/1.259 | 4.883 | 1.112/1.208 | 0.138/0.533 | 0.442 | 4.558 | 6.950/−2.197/13.568/2.810 | 32.256/17.165/15.091 |
| 9 | 17.588/17.092/3.313 | 1.697/3.088/1.751 | 44.530 | 19.114 | 12.174 | 6.940 / 15.59% | 0.875/1.286 | 4.987 | 1.128/1.222 | 0.137/0.481 | 0.410 | 4.685 | 7.133/−2.243/14.049/2.904 | 32.968/17.575/15.392 |
| 10 | 17.951/17.495/3.437 | 1.748/3.201/1.805 | 45.637 | 19.561 | 12.481 | 7.080 / 15.51% | 0.905/1.310 | 5.079 | 1.142/1.234 | 0.134/0.428 | 0.376 | 4.802 | 7.310/−2.287/14.477/2.996 | 33.621/17.952/15.669 |

### D | Commodity Processing — $37.92 per share

A loss of checkout selection and pricing is reflected early. Other processing volume grows through the decline in revenue, and the credit book shrinks. Cost cuts lower overhead from **28.60%** of revenue in period 1 to **26.41%** in period 10, while gross contribution falls from **43.30%** to **34.31%**. The narrower spread and remaining security, compliance and service expenses leave a **7.90%** operating margin. The business generates positive owner cash flow in every period. [PayPal, Q3 2026 Form 10-Q, transaction revenue, processing costs and liquidity][q] · [Paysafe, Q3 2026 Form 6-K, Merchant Solutions and Digital Wallets results][paysafe]

| Period | Transaction revenue | Other value-added | Revenue | Gross contribution | Overhead | EBIT / margin | Interest / tax | Net income | D&A / capex | WC / credit | Net debt raised | Owner cash flow | Operating assets | Capital |
|---:|---|---|---:|---:|---:|---|---|---:|---|---|---:|---:|---|---|
| 1 | 16.311/12.549/1.069 | 1.088/1.355/0.949 | 33.321 | 14.428 | 9.529 | 4.899 / 14.70% | 0.514/0.929 | 3.621 | 0.932/0.989 | −0.109/−0.062 | −0.065 | 3.669 | 5.337/−1.758/6.859/2.019 | 23.582/12.168/11.414 |
| 2 | 15.558/13.083/1.106 | 1.071/1.306/0.958 | 33.082 | 13.639 | 9.323 | 4.316 / 13.05% | 0.546/0.806 | 3.124 | 0.908/0.900 | 0.007/−0.323 | −0.186 | 3.261 | 5.299/−1.712/6.536/2.012 | 23.259/11.981/11.277 |
| 3 | 14.651/13.515/1.136 | 1.068/1.222/0.968 | 32.560 | 12.787 | 9.026 | 3.761 / 11.55% | 0.572/0.686 | 2.662 | 0.873/0.857 | −0.024/−0.444 | −0.279 | 2.867 | 5.215/−1.653/6.091/1.996 | 22.774/11.702/11.072 |
| 4 | 13.902/13.884/1.161 | 1.078/1.139/0.977 | 32.142 | 12.045 | 8.761 | 3.284 / 10.22% | 0.592/0.584 | 2.264 | 0.842/0.818 | −0.014/−0.317 | −0.204 | 2.414 | 5.148/−1.600/5.774/1.973 | 22.420/11.498/10.922 |
| 5 | 13.317/14.166/1.180 | 1.094/1.088/0.987 | 31.832 | 11.437 | 8.529 | 2.908 / 9.14% | 0.615/0.502 | 1.946 | 0.814/0.783 | −0.003/−0.133 | −0.096 | 2.016 | 5.099/−1.553/5.641/1.942 | 22.254/11.402/10.851 |
| 6 | 13.176/14.497/1.208 | 1.115/1.073/1.002 | 32.071 | 11.305 | 8.559 | 2.747 / 8.56% | 0.616/0.468 | 1.816 | 0.806/0.780 | 0.052/−0.011 | 0.009 | 1.809 | 5.137/−1.539/5.631/1.915 | 22.268/11.411/10.858 |
| 7 | 13.174/14.788/1.233 | 1.137/1.077/1.017 | 32.426 | 11.294 | 8.631 | 2.663 / 8.21% | 0.622/0.450 | 1.745 | 0.802/0.782 | 0.066/0.051 | 0.056 | 1.704 | 5.194/−1.531/5.681/1.895 | 22.365/11.466/10.898 |
| 8 | 13.265/15.039/1.258 | 1.160/1.090/1.036 | 32.847 | 11.351 | 8.720 | 2.631 / 8.01% | 0.631/0.442 | 1.714 | 0.799/0.786 | 0.074/0.083 | 0.082 | 1.654 | 5.261/−1.525/5.764/1.882 | 22.507/11.548/10.959 |
| 9 | 13.423/15.221/1.283 | 1.183/1.108/1.057 | 33.275 | 11.455 | 8.810 | 2.645 / 7.95% | 0.641/0.443 | 1.719 | 0.797/0.789 | 0.075/0.113 | 0.104 | 1.642 | 5.330/−1.518/5.877/1.874 | 22.688/11.652/11.035 |
| 10 | 13.589/15.397/1.308 | 1.207/1.130/1.078 | 33.710 | 11.566 | 8.902 | 2.664 / 7.90% | 0.653/0.445 | 1.726 | 0.793/0.793 | 0.076/0.118 | 0.111 | 1.644 | 5.399/−1.511/5.994/1.874 | 22.881/11.764/11.117 |

### A–D | Terminal cash flow and value

Period-10 revenue growth is **2.68%, 2.37%, 2.49% and 1.31%** in A–D. Each is within two percentage points of its assumed \(g\). The terminal calculation grows revenue at \(g\), holds operating margin, capex, D&A and working-capital ratios at period-10 levels, and charges interest on opening debt. Required net investment comes from \((g/R)\times\text{NOPAT}\). The residual after fixed and working-capital investment is assigned to other growth investment. It is a material assumption: period-11 net investment exceeds the last explicit-year investment in every case. In A it increases from **$0.546 billion to $1.933 billion**. The residual is an allowance for sustaining growth at the assumed return. Specific future projects or loan originations corresponding to it are unverified.

PayPal’s derived FY2025 after-tax return on average gross book capital was **15.93%**, using $6.065 billion of EBIT, a tax rate of $1.059 billion divided by $6.292 billion, and year-end debt plus equity of $31.487 billion and $31.839 billion. This benchmark includes cash and goodwill and reflects FY2025’s favorable discrete tax items. Terminal \(R\) is a judgment about **new** investment. [PayPal, FY2025 Form 10-K, balance sheet, income statement and Notes 12 and 16][k]

| Terminal and valuation schedule | A | B | C | D |
|---|---:|---:|---:|---:|
| Discount rate \(r\) | 9.34% | 9.34% | 9.34% | 9.34% |
| Terminal growth \(g\) | 3.00% | 3.00% | 3.00% | 2.00% |
| Return on new capital \(R\) | 14.00% | 12.00% | 11.50% | 9.34% |
| Period-11 NOPAT reinvested | 21.43% | 25.00% | 26.09% | 21.41% |
| Period-11 revenue | 53.966 | 46.854 | 47.006 | 34.384 |
| Period-11 EBIT | 11.348 | 7.245 | 7.292 | 2.717 |
| Period-11 NOPAT | 9.021 | 5.760 | 5.797 | 2.160 |
| Period-11 net income to common | 8.610 | 5.366 | 5.237 | 1.765 |
| Period-11 D&A / capex | 1.323/1.431 | 1.149/1.220 | 1.176/1.271 | 0.809/0.809 |
| Period-11 working capital / other investment | 0.169/1.656 | 0.143/1.226 | 0.151/1.267 | 0.078/0.385 |
| Period-11 net investment | 1.933 | 1.440 | 1.512 | 0.463 |
| Period-11 net borrowing | 1.114 | 0.830 | 0.871 | 0.267 |
| Period-11 owner cash flow | 7.790 | 4.756 | 4.596 | 1.569 |
| Terminal value at end of period 10 | 122.877 | 75.019 | 72.488 | 21.379 |
| Present value of terminal value | 50.313 | 30.717 | 29.681 | 8.754 |
| Present value of periods 1–10 | 40.066 | 29.053 | 25.772 | 15.446 |
| Excess assets | 7.641 | 7.641 | 7.641 | 7.641 |
| Unfloored value per share | $116.74 | $80.28 | $75.14 | $37.92 |
| Floored value per share | **$116.74** | **$80.28** | **$75.14** | **$37.92** |

### E | Strategic Sale — $78.76 per share

The conditional close is **November 30, 2028**. I used B’s first two periods as the interim operating case. Global Payments closed its Worldpay acquisition at a **$24.250 billion** enterprise valuation, including a **$1.550 billion** tax asset. Worldpay’s audited FY2025 operating income of **$0.2332 billion** plus D&A of **$1.6278 billion** gives **$1.861 billion** of EBITDA. The tax-asset-adjusted observed multiple is **12.1977×**. I applied a **10%** comparability haircut for PayPal’s consumer-wallet and credit exposure, regulatory complexity and unverified buyer synergies. The resulting **10.9780×** is applied to PayPal’s modeled EBITDA with SBC expensed. This is a conditional sale value derived from a completed precedent. The PayPal consideration, buyer, financing and closing date are assumptions. [Global Payments, April 17, 2025 Form 8-K Exhibit 99.1, transaction terms][wp-price] · [Global Payments, January 2026 Form 8-K, Item 2.01, closing terms][wp-close] · [Worldpay, audited FY2025 financial statements, pp. 6 and 9][wp-audit] · [PayPal, Q3 2026 earnings call, p. 9, board’s approach to alternatives][call]

| Sale schedule | Amount |
|---|---:|
| Periods 1 and 2 owner cash flow | 4.135 / 4.191 |
| Present value of interim owner cash flows | 7.287 |
| Period-2 EBIT / D&A | 5.784 / 0.975 |
| Closing EBITDA | 6.759 |
| Closing enterprise value | 74.195 |
| Closing financing debt / transaction costs | 12.525 / 0.450 |
| Closing consideration attributable to common, excluding opening excess assets | 61.220 |
| Present value of closing consideration | 51.208 |
| Opening excess assets | 7.641 |
| Unfloored / floored per share | **$78.76 / $78.76** |

### F | Financial Distress — $0.00 per share

The modeled event is a severe settlement and liquidity disruption with recovery at the end of **period 3**. The waterfall uses matched September assets and liabilities as the judgmental starting point for realizations, with customer balances and all filed liabilities treated as claims before common. Cash is retained for the wind-down, so common receives no interim owner cash flow and opening excess assets enter the waterfall through gross portfolio proceeds. The asset haircuts are scenario judgments because there is no established recovery plan. [PayPal, Q3 2026 Form 10-Q, balance sheet and Item 2, Liquidity and Capital Resources][q]

| Recovery schedule | Book amount | Realization | Proceeds |
|---|---:|---:|---:|
| Corporate portfolio | 13.337 | 85% | 11.336 |
| Strategic investments | 1.728 | 40% | 0.691 |
| Customer-account assets | 38.424 | 99% | 38.040 |
| Loans held for sale / investment | 3.687 / 5.618 | 72% / 55% | 2.655 / 3.090 |
| Trade receivables / other current assets | 0.716 / 1.824 | 65% / 20% | 0.465 / 0.365 |
| Property and equipment / identifiable intangibles | 1.705 / 0.154 | 35% / 10% | 0.597 / 0.015 |
| Other long-term assets / goodwill | 3.461 / 10.968 | 15% / 0% | 0.519 / 0.000 |
| **Total proceeds** | | | **57.773** |
| Filed liabilities / wind-down costs | | | **62.139 / 0.600** |
| Unfloored residual at recovery | | | **(4.966)** |
| Unfloored / floored present value per share | | | **($4.52) / $0.00** |

## Material assumptions and evidence

### Common inputs and accounting

| Assumption | Value and coverage | Evidence and limitation |
|---|---|---|
| FY2026 revenue and cost starting points | For A–D and E’s interim case, Q4 TPV of **137 / 232 / 138** by channel, at transaction yields of **320 / 137 / 20 bp** and processing costs of **98 / 121 / 10 bp**. Q4 customer interest, credit and other services are **0.280 / 0.350 / 0.250**. Losses are **0.390**, overhead **0.460 / 0.570 / 0.850 / 0.520 / 0.090** in support, sales, technology, G&A and other, and D&A is **0.240**. Nine-month TPV is split **27.6% / 45.0% / 27.4%**. The FY2026 other-services starting points are **1.124 / 1.400 / 0.931** for customer interest, credit and other services. | Channel prices, cost allocations and the credit/services split are judgments calibrated to filed consolidated totals, reported channel mix and transaction margin. The issuer discloses a single segment and supplies no channel income statement. [PayPal, Q3 2026 Form 10-Q, Notes 2 and 18 and Item 2][q] · [PayPal, Q3 2026 earnings presentation, slides 9 and 12–15][slides] |
| November cash bridge | **64%** of estimated Q4 cash generation and repurchases occurred before December. Q4 trade working-capital and retained credit investment are **0.120** and **0.180**. Q4 cash capex is **0.400** from the FY guidance less nine-month capex. Q4 buybacks are estimated at **1.447** from the FY guidance less nine-month cash repurchases. The pre-valuation cash estimate includes the nine-month cash-flow SBC and award withholding run rates, **0.767** and **0.238**, to approximate actual corporate cash. The dividend scheduled for December 24 is included in distributable cash through the forecast. | The calendar split and net balance changes are judgments. PayPal disclosed the October note maturity, repurchase guidance and December dividend timing. SBC remains expensed throughout the forecast owner cash-flow schedule. [PayPal, Q3 2026 Form 10-Q, cash flow statement and Note 12][q] · [PayPal, Q3 2026 earnings presentation, slide 9][slides] · [PayPal, Q3 2026 earnings release, Dividend Program][release] |
| Period-1 departures | A, B, C and D begin at **+1.61%, −0.13%, +0.10%, and −2.96%** revenue growth against the reconstructed FY2026 comparator. A assumes selected checkout improvements begin to spread. B and C put the initial loss of branded yield ahead of merchant attach or consumer-finance gains. D assumes faster fee concessions and mix pressure. | These are normalized, fixed-share November-year forecasts. Management expected a similar non-GAAP EPS growth profile in 2027 and contemplated investment and repurchases. In this model, operating improvements, finance costs and the SBC charge drive normalized net income. [PayPal, Q3 2026 earnings call, pp. 5–7 and 14–15][call] |
| Cash and nonoperating assets | Reserve **3.500** for operating cash and **2.000** for potentially trapped cash. Both scale with revenue. Required cash earns **3.00%** on opening balances in normalized income. Value **0.126** of marketable strategy assets at carrying value and **1.602** of private holdings at **80%** of carrying value. Related excess portfolio income and strategic marks are removed from normalized income. | Required liquidity and the private haircut are judgments. The filings identify the foreign portfolio, restrictions and private/marketable split, but provide no consolidated minimum unrestricted operating cash figure. [PayPal, Q3 2026 Form 10-Q, Note 9 and Item 2, Cash, Cash Equivalents and Investments][q] |
| Operating classification and working capital | Net **38.424** of customer assets against **40.924** due to customers, including **2.500** designated for credit, then subtract the funding difference from the **9.305** retained receivables stock. Forward-sold receivables have no continuing funded principal in the model. Operating leases remain within operating assets and liabilities with rent in overhead. Finance leases of **0.011** are included in debt and the related assets in fixed assets. Trade balances, credit and transaction reserves, ordinary accruals and tax balances are operating. No separate material funded pension liability was identified. Goodwill and other net operating capital are carried at **11.125** throughout. | Uses the filed balance sheet and lease, credit and liquidity notes. Netting the customer funding difference against credit is a modeling classification supported by the disclosed funding designation. A schedule of unrestricted cash by entity is unavailable. [PayPal, Q3 2026 Form 10-Q, balance sheet, Notes 6, 11 and 12 and Item 2, Material Cash Requirements][q] |
| Tax and SBC | Q4 normalized tax **19.5%**. Ongoing **20.5%**, with a month-weighted first period. Historical references include **16.83%** FY2025 GAAP, about **19%** nine-month 2026 GAAP, **21%** U.S. statutory, and **8.52%** trailing cash tax on pretax income, from \((1.099+0.420-1.033)/5.704\). SBC is carried in overhead, with a **3.15% of revenue** memo estimate consistent with trailing expense. No additional cash credit schedule for carryforwards. | FY2025 disclosed **0.184** foreign NOLs, **0.299** U.S. capital losses, **0.141** California R&D credits and **0.144** corporate alternative minimum tax credits. Limitations, valuation allowances and unverified timing constrain realization. The recurring rate reflects the mix of U.S. and foreign taxes and discounts the unusually low cash-tax observation. [PayPal, FY2025 Form 10-K, Note 16 and cash flow statement][k] · [PayPal, Q3 2026 Form 10-Q, Notes 16–17 and supplemental cash flow disclosures][q] |
| Corporate borrowing and cash to common | Opening debt after the estimated note maturity is **12.233**. Net borrowing is **57.6171958463%** of net investment, with negative borrowing treated as repayment. Interest uses opening debt. Existing debt is refinanced. Peak simple ending debt divided by EBIT plus D&A is **1.79× / 1.87× / 2.18× / 3.40×** in A–D. | The simple ratios give a check against the revolver’s usual **4.00×** covenant, which uses its own EBITDA and debt definitions. They do not establish covenant headroom. Current note coupons, commercial paper and the investment-grade facilities inform borrowing cost. The higher C and D rates reflect greater credit exposure and weaker coverage, respectively. Operating equity rolls from prior equity plus normalized net income less distributable owner cash flow. Any shortfall would be a negative owner cash flow discounted at \(r\), with shares held constant. [PayPal, June 2023 Credit Agreement, §§1.01 and 7.05][revolver] · [PayPal, Q3 2026 Form 10-Q, Note 12 and Item 2, Credit Ratings][q] |

### Scenario operating inputs

In each row, arrows show the **FY2027 → FY2031 → FY2036** assumptions. Pricing, costs and capital-intensity ratios interpolate between those points. Volume growth changes with the business drivers in the schedules. Growth forecasts are judgments about execution and competition. The upper end is anchored to the Q3 observed growth in PSP and other consumer, while the long run lies within the range implied by the Federal Reserve’s longer-run real growth and inflation projections. [PayPal, Q3 2026 earnings presentation, slides 12–15][slides] · [Federal Reserve, September 2026 Summary of Economic Projections, Table 1, longer-run medians][fed]

| ID | Channel TPV growth, branded / PSP / other | Channel take rates, bp | Channel processing costs, bp | Losses, bp of TPV | Evidence for the path |
|---|---|---|---|---|---|
| A | 3.5/7.5/7 → 5.5/5/5 → 3/3/3% | 318/135/21 → 323/132/25 → 319/129/24 | 98/120/10.5 → 97/116/12 → 98/114/12 | 8.0 → 7.7 → 7.5 | Branded volume growth reaches **7% in FY2029** as adoption spreads. The fee and cost paths reflect differentiated checkout and lower-cost bank or balance funding, with competition moderating both later. [PayPal, Q3 2026 call, pp. 6–7][call] · [PayPal, Q3 2026 Form 10-Q, Transaction Expense][q] |
| B | 1/8.5/6 → 1.5/6.5/4.5 → 3/3/3% | 312/135/20 → 295/131/23 → 280/128/22 | 98/120/10.5 → 95/114/11.5 → 94/112/11 | 7.9 → 7.3 → 7.2 | PSP growth reaches **9% in FY2028**. Installed merchant retention and paid attach absorb some loss of branded economics, while enterprise buyers maintain leverage on processing prices. [PayPal, Q3 2026 call, pp. 7 and 18][call] · [Adyen, Q3 2026 Business Update, bundled merchant products][adyen] |
| C | 1/7.5/9 → 1.5/4.5/8.5 → 3/3/3% | 312/135/22 → 295/131/31 → 282/127/32 | 98/120/11 → 96/116/15 → 95/114/15 | 8.4 → 9.4 → 8.8 | Other consumer volume growth reaches **11% in FY2029**. More debit and checkout use raises monetization and direct cost, alongside higher credit losses through the growth phase. [PayPal, Q3 2026 call, pp. 6 and 10–11][call] · [Block, Q3 2026 shareholder letter, Cash App operating metrics][block] |
| D | 0/7/6 → −1.5/3.8/3 → 2/2/2% | 305/134/19 → 275/125/18 → 265/120/18 | 99/121/11 → 96/115/10.5 → 95/112/10.5 | 8.5 → 9.0 → 8.5 | Branded volume contracts most in FY2028–30, reaching **−3.5% in FY2029**. Merchant routing and alternatives drive lasting spread compression. Later growth comes from a smaller base with maintenance investment. [PayPal, Q3 2026 Form 10-Q, Net Revenue Analysis][q] · [Paysafe, Q3 2026 Form 6-K, mix and segment costs][paysafe] |

| ID | Overhead ratios, support / sales / tech / G&A / other | Capex / D&A, % revenue | Cash interest revenue / retained credit / other service annual growth at the three milestones | Refinancing and working capital |
|---|---|---|---|---|
| A | 5.25/7.00/9.60/5.80/1.00 → 4.55/6.50/8.50/5.20/0.70 → 4.60/6.60/8.70/5.30/0.65% | 2.95/2.80 → 2.75/2.55 → 2.65/2.45 | 0.5/4/7 → 4/4/5 → 3/3/3% | Opening-debt cost **4.20 → 4.65 → 4.90%**. Trade working-capital ratio stays at the opening level. |
| B | 5.25/6.80/9.70/5.80/1.00 → 4.70/6.30/9.00/5.15/0.70 → 4.75/6.30/9.10/5.15/0.65% | 3.00/2.80 → 2.75/2.55 → 2.60/2.45 | 0/1/12 → 3/2/13 → 3/3/3%. Service growth peaks at **16%** in FY2029. | **4.20 → 4.75 → 5.00%**. Trade working capital per revenue ends at **1.05×** the opening ratio. |
| C | 5.30/6.95/9.80/5.80/1.05 → 5.00/6.75/9.25/5.25/1.05 → 5.05/6.70/9.35/5.30/0.95% | 3.10/2.80 → 2.90/2.65 → 2.70/2.50 | 4/8/8 → 6/9/8 → 3/3/3%. Retained credit growth peaks at **13%** in FY2028–29. | **4.20 → 4.90 → 5.15%**. Trade working capital per revenue ends at **0.95×** the opening ratio. |
| D | 5.35/6.75/9.50/5.90/1.10 → 5.10/6.25/9.00/5.50/0.90 → 5.05/6.15/8.95/5.45/0.80% | 2.80/2.80 → 2.45/2.55 → 2.35/2.35 | −3/−2/2 → 1.5/−2/1 → 2/2/2%. Retained credit contracts most in FY2029 at **−7%**. | **4.20 → 5.35 → 5.60%**. Trade working capital per revenue ends at **0.85×** the opening ratio. |

The overhead paths start from PayPal’s own history. FY2025 support, sales, tech, G&A and restructuring/other were **$1.704 / $2.283 / $3.103 / $1.979 / $0.331 billion** on **$33.172 billion** of revenue. The scenario ratios embed net savings after ongoing investment. They reflect lower support and administrative intensity in A and B, higher risk and servicing investment in C, and cost reductions constrained by minimum operating costs in D. Management’s gross savings program is evidence of actions underway, and management plans to reinvest a significant share. Historical cash capex was **$0.623–$0.852 billion** in FY2023–25, with FY2026 guidance of about **$1.000 billion**. The earlier-year uplift in modeled capex reflects current modernization, while period 10 keeps capex at or above D&A. [PayPal, FY2025 Form 10-K, income and cash flow statements][k] · [PayPal, Q3 2026 earnings presentation, slides 6–9][slides] · [PayPal, Q3 2026 earnings call, pp. 7 and 14–15][call]

Credit and bank-partner revenue scales with the average modeled net loan book and with yield factors relative to the FY2026 base. Factors at the three milestones are **1.01/1.08/1.10 in A**, **1.02/1.08/1.12 in B**, **1.02/1.10/1.12 in C** and **0.98/0.95/0.95 in D**. Those factors capture changes in fees from originated and sold loans and partner-funded credit as well as the retained book. Customer-balance interest is modeled separately from the corporate interest on required liquidity. Q3 filing evidence supports external funding and also shows that cash can remain tied up in loan sales and retained receivables. C therefore carries the largest incremental balance sheet, while B’s primary reinvestment is technology and merchant integration. [PayPal, Q3 2026 Form 10-Q, Notes 2 and 11 and Item 2, Other Value-Added Services][q] · [Affirm, September 2026 Form 10-Q, credit provisioning and forward-flow arrangements][affirm]

## Persistence

Visa’s FY2026 derived after-tax return on average gross book capital is **38.81%**, using EBIT of **$28.110 billion**, the reported **16%** effective tax rate, and gross book capital of **$63.130 billion** and **$58.537 billion** at the two year-ends. It is an upper reference for scaled network economics. Damodaran’s January 2026 U.S. Business & Consumer Services benchmark was **31.06%**, a broad reference for scale and turnover. Both use business mixes different from PayPal’s. The lower \(R\) values below are anchored primarily to PayPal’s **15.93%** historical gross-book return, with a smaller spread above \(r\) where only part of the business earns protected returns. [Visa, FY2026 Form 10-K, consolidated financial statements, effective tax rate and Note 10][visa] · [Aswath Damodaran, January 2026 Margins and ROC, Business & Consumer Services row][roc] · [PayPal, FY2025 Form 10-K, income statement, balance sheet and Notes 12 and 16][k]

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital \(R\) | Benchmark or peer for \(R\) |
|---|---:|---|---|---:|---|
| A | 21.03% | 46.87% gross contribution and 25.84% overhead. Branded checkout protects conversion economics, with ongoing technology and marketing expense. | Two-sided checkout acceptance and repeat wallet use | 14.00% | PayPal 15.93% historical gross-book return and Visa 38.81% upper reference. |
| B | 15.46% | 41.41% gross contribution and 25.95% overhead. Paid merchant workflow tools offset part of the loss of branded and basic acquiring spread. | Switching costs for merchants with integrated risk, payout and reporting workflows | 12.00% | PayPal 15.93% and NYU Stern Business & Consumer Services 31.06%. Adyen provides an operating comparable for paid attachment. [Adyen, Q3 2026 Business Update][adyen] |
| C | 15.51% | 42.86% gross contribution and 27.35% overhead. Recurring financial activity raises monetization, with continuing rewards, servicing and credit costs. | Recurring payroll, balance and payment relationships in established Venmo cohorts | 11.50% | PayPal 15.93% historical gross-book return, reduced for greater credit intensity. Cash App supports the recurring-account mechanism, and its standalone return on capital is undisclosed. [Block, Q3 2026 shareholder letter, Cash App][block] |
| D | 7.90% | 34.31% gross contribution and 26.41% overhead. Competitive pricing absorbs much of the scale benefit, and essential platform and compliance costs remain. | None that protects material excess returns | 9.34% | None |

## Sensitivities

Values per share. The rate cases use **8.34%** or **10.34%** for discounting and terminal capitalization. D’s \(R\) follows the changed discount rate. The no-new-borrowing case sets incremental borrowing and repayment to zero and retains refinancing. The ratio case holds **period 5** operating margin, capex, D&A and working-capital ratios from period 6 onward, with the same growth and return assumptions.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $137.23 | $101.81 | $106.95 | $119.04 |
| B | $92.94 | $71.03 | $73.26 | $84.90 |
| C | $87.26 | $66.31 | $66.49 | $76.15 |
| D | $41.22 | $35.33 | $36.42 | $40.81 |
| E | $80.01 | $77.55 | $78.76 | Closes before period 5 |
| F | $0.00 | $0.00 | $0.00 | Recovery waterfall |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Checkout Holds | 0.30 | $116.74 |
| B | Merchant Services | 0.35 | $80.28 |
| C | Venmo Finance | 0.10 | $75.14 |
| D | Commodity Processing | 0.20 | $37.92 |
| E | Strategic Sale | 0.04 | $78.76 |
| F | Financial Distress | 0.01 | $0.00 |
| | **Probability-weighted model value** | **1.00** | **$81.37** |

[treasury]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve
[erp]: https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?source=content_type%3Areact%7Cfirst_level_url%3Aarticle%7Csection%3Amain_content%7Cbutton%3Abody_link
[erp-next]: https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm
[q]: https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm
[k]: https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm
[slides]: https://s205.q4cdn.com/875401827/files/content_files/PYPL-3Q-26-Earnings-Presentation.pdf
[call]: https://s205.q4cdn.com/875401827/files/content_files/PYPL-3Q-26-Earnings-Transcript.pdf
[release]: https://www.sec.gov/Archives/edgar/data/1633917/000163391726000086/pypl3q-26earningsrelease.htm
[adyen]: https://www.adyen.com/press-and-media/adyen-publishes-q3-2026-business-update-6r9vz0
[block]: https://www.sec.gov/Archives/edgar/data/1512673/000162828026069513/q32026shareholderletter.htm
[paysafe]: https://www.sec.gov/Archives/edgar/data/1833835/000119312526458249/psfe-20260930.htm
[wp-price]: https://www.sec.gov/Archives/edgar/data/1123360/000110465925035771/tm2512552d1_ex99-1.htm
[wp-close]: https://www.sec.gov/Archives/edgar/data/1123360/000110465926002705/tm262856d1_8k.htm
[wp-audit]: https://www.sec.gov/Archives/edgar/data/1123360/000112336026000040/ex991worldpay2025financials.htm
[revolver]: https://www.sec.gov/Archives/edgar/data/1633917/000119312523165556/d444307dex101.htm
[fed]: https://www.federalreserve.gov/monetarypolicy/files/fomcprojtabl20260916.pdf#page=2
[affirm]: https://www.sec.gov/Archives/edgar/data/1820953/000162828026071153/afrm-20260930.htm
[visa]: https://www.sec.gov/Archives/edgar/data/1403161/000140316126000134/v-20260930.htm
[roc]: https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html