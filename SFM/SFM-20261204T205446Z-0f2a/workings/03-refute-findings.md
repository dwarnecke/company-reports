# Sprouts Farmers Market refutation findings

Valuation and evidence retrieval date 2026-12-04. USD per share unless noted.

| ID | Type | Finding and source | Disposition | Weighted effect |
|---|---|---|---|---:|
| F1 | Calculation error | The model headline used unrounded values, so the prior printed outcome table reproduces $78.67 rather than $78.68 under the refute convention. | Confirmed, applied | −$0.01 |
| F2 | Calculation error | The fourth-quarter stub omitted a week of D&A despite including the guided extra-week sales and operating income, as shown by the October 28 presentation slide 10 and the FY2025 10-K straight-line policy. | Confirmed, applied | +$0.04 |
| F3 | Assumption | The FY2027 Q3 Walmart ROI adds rent and D&A while the required return is after tax, so replace that cross-check with comparable lease-inclusive returns from Sprouts and Natural Grocers filings. | Confirmed, applied | +$0.00 |
| F4 | Assumption | Aldi and Amazon expansion will compete for grocery trips, but their announcements do not establish delivered-cost parity in the incumbent routes documented in Sprouts’ 10-K. | Rejected | — |
| F5 | Outside discrepancy | MarketScreener consensus, a data aggregator, implies higher first-period net income and lower second-period net income than B after date alignment, but it lacks a bridge to normalized net income. | Rejected | — |
| F6 | Outside discrepancy | The October 29 J.P. Morgan thesis as reproduced in a derivative summary places more emphasis on an uncertain traffic response, already represented in B and C and supported by Sprouts’ earnings call. | Rejected | — |
| F7 | Outside discrepancy | The December 1 ValueInvesting.io calculator uses WACC, basic shares and five- and ten-year growth exits, yielding estimates on a different basis. | Rejected | — |
| F8 | Outside discrepancy | An October MarketScreener data-aggregator snapshot materially exceeds the December panel for FY2027 and predates the earnings reset in Sprouts’ October 28 release. | Rejected | — |

| ID | Outcome | Probability | Old model | Independent prior recomputation | Corrected |
|---|---|---:|---:|---:|---:|
| A | National Replication | 0.20 | 132.70 | 132.70 | 132.73 |
| B | Cluster Expansion | 0.50 | 82.22 | 82.22 | 82.26 |
| C | Advantage Erodes | 0.25 | 43.28 | 43.28 | 43.32 |
| D | Safety Reset | 0.03 | 6.81 | 6.81 | 6.85 |
| E | Financial Restructuring | 0.02 | 0.00 | 0.00 | 0.00 |

The final displayed input sum is 78.7115, rounded to $78.71. F2 accounts for the four outcome-level value changes. Probabilities did not move.

| Period | MarketScreener aligned revenue | MarketScreener aligned net income | EPS on model shares | NI gap versus B | Scale | Unallocated basis and margin |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 9,739.75 | 384.33 | 4.14 | 36.85 | 4.91 | 31.94 |
| 2 | 10,556.70 | 397.45 | 4.28 | −20.51 | −3.49 | −17.02 |

Detailed date alignment, one-at-a-time rates and funding sensitivities, annual balance sheets, and terminal values are in the numbered refute scripts and CSVs in this folder.
