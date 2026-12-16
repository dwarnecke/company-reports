# Baseline and financials

Applied Digital Corporation, Nevada, Nasdaq Global Select Market APLD common stock, $0.001 par, one listed share per common share. Valuation date December 15, 2026, read in America/Chicago from PowerShell. U.S. GAAP statements in USD, no FX. Latest public quarter August 31, 2026. Fiscal May 31. All sources retrieved 2026-12-15.

[K] Applied Digital FY26 Form 10-K, cover, Item 1, Items 7–8, pp. 71–79 and Notes. https://www.sec.gov/Archives/edgar/data/1144879/000114487926000048/apld-20260531.htm
[Q] Applied Digital FY27 Q1 Form 10-Q, cover and Part I Item 1 statements and Notes. https://www.sec.gov/Archives/edgar/data/1144879/000114487926000059/apld-20260831.htm

USD millions. Fiscal columns sourced unless flagged. TTM is derived, FY26 + Q1 FY27 − Q1 FY26. Parent losses include noncontrolling and preferred attribution. Negative WC is a release. The SEC cash flow inputs and sign convention are in 01-research-financials.ps1.

| Line | TTM Aug. 2026 | FY26 | FY25 | FY24 |
|---|---:|---:|---:|---:|
| Revenue | 872.252 | 611.311 | 228.569 | 165.575 |
| Operating income | -289.079 | -236.462 | -72.175 | -98.338 |
| Net income, consolidated | -351.468 | -184.339 | -231.065 | -149.671 |
| Continuing net income | -334.394 | -183.319 | -231.065 | -149.671 |
| Net income attributable to common | -468.843 | -250.263 | -233.680 | -149.274 |
| D&A, cash flow statement | 105.147 | 67.387 | 97.945 | 79.360 |
| Capital purchases, cash | 4,690.549 | 2,865.765 | 681.603 | 141.809 |
| Operating WC investment, derived | -147.283 | -26.441 | 144.836 | -53.220 |
| SBC, cash flow statement | 271.169 | 220.135 | 22.704 | 17.362 |
| Purchases of investments | 25.181 | 17.000 | 4.873 | 0.391 |
| Related-party loan advanced | 58.632 | 58.632 | 0 | 0 |
| Finance lease prepayments | 0 | 0 | 6.178 | 50.089 |
| Finance ROU additions, noncash | 21.248 | 25.214 | 113.674 | 227.047 |
| Operating cash flow | 235.137 | 89.685 | -115.402 | 13.794 |
| Cash interest paid | 497.215 | 263.402 | 62.712 | 17.782 |

WC sums current operating cash-flow changes, including customer deposits/deferred revenue, accrued liabilities and due to customer and excluding lease and other asset lines. FY26 and current quarter accrual timing materially help operating cash flow. FY26 ChronoScale business-combination noncash amount $18.110m in supplemental cash-flow disclosure and acquisition-date identifiable intangible assets $10.950m, mainly Ekso developed technology and trade name (K Note 3). No separate acquisition cash outflow in selected statements. Separate capitalized software/R&D not disclosed. Avoid treating tenant reimbursements, capitalized finance costs or cash held inside SPVs as recurring earnings or distributable cash.

| Segment | What it sells and how it earns | FY26 revenue | FY25 revenue | FY26 operating income |
|---|---|---:|---:|---:|
| Data Center Hosting | Power/site operation for miners, mostly fixed capacity fees and power economics | 154.403 | 144.193 | 48.337 |
| HPC Hosting | Base rent, reimbursements and tenant build-out | 385.304 | 0 | 39.127 |
| ChronoScale, consolidated | GPU cloud and certain equipment resales | 71.604 | 84.376 | -37.043 |
| Corporate/unallocated excluding ChronoScale | Group overhead and compensation | 0 | 0 | -286.883 |
| Consolidated | | 611.311 | 228.569 | -236.462 |

ChronoScale revenue is reconciled against company adjusted revenue, and corporate result against Note 19 Other. ChronoScale is consolidated but no longer a reportable APLD segment. Management's adjustment exclusions and site NOI are reconciliation aids, not distributable cash. Source locations K Item 7 non-GAAP reconciliation; Item 8 Notes 1, 3, 19 and consolidated statements; Q Notes 1, 19 and consolidated statements.
