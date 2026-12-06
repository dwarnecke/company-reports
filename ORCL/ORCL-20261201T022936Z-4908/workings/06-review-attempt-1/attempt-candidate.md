# Oracle Corporation | Review | 30 November 2026

**Final probability-weighted fair value is $93.01 per NYSE common share**, down from Compare’s $93.07. Review corrected the legacy term-loan refinancing rate and removed the preferred liquidation claim from the November 2029 recovery waterfall. The second correction improves the unfloored recovery, which still leaves common equity at zero. The Compare probabilities stand.

The [PowerShell review](C:/Users/Dylan/projects/company-reports/ORCL/ORCL-20261201T022936Z-4908/workings/06-review-checks.ps1) reruns all five cases from the stated drivers, reconciles the prior change logs and validates the final JSON. Sources were reopened on **30 November 2026 Central time**. Financial amounts are USD billions except per-share values and ratios.

## Prior changes rechecked

- **R1 and R2 reproduced effects of +$0.300963 and +$0.018143 per weighted share.** Oracle’s August cash-flow statement adds back $1.127bn of equity compensation, supporting that amount as the pre-valuation cash-bridge proxy. Forecast SBC remains an expense. The final notes supplement confirms the $2.250bn, 7.850% note due November 4, 2033. Repricing it at the end of P7 first affects P8 interest. [Oracle, August 2026 Form 10-Q, cash-flow statement](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm), [Oracle, November notes supplement, cover and p. S-2](https://www.sec.gov/Archives/edgar/data/1341439/000119312526445846/d181336d424b2.htm)
- **R3 and R4 reproduced effects of +$0.682994 and +$1.044365.** The filed legacy maturities support replacing the approximate buckets. V1 corrects the term-loan rate within that schedule. The filings identify the principal minority interests and support the inputs to Refute’s proxy. TTM minority income of $0.228bn divided by TTM non-OCI revenue of $49.634bn gives 0.459363%. The filings establish the proxy inputs, while future subsidiary exposure remains a modeling judgment. [Oracle, FY2026 Form 10-K, Note 7, debt schedule and footnote 2, and MD&A, Non-Operating Income](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm), [Oracle, August 2026 Form 10-Q, Note 1 and MD&A, Non-Operating Income and Revenues by Offerings](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm)
- **R5 and R6 each reproduced a $0.00 weighted base effect.** The corrected held-ratios sensitivity uses the required `(g / R) × P11 NOPAT` terminal investment. The no-new-borrowing recovery excludes the $9bn stress draw. Both prior sensitivity changes tie to their change-log entries. [Original model, terminal and recovery routines](C:/Users/Dylan/projects/company-reports/ORCL/ORCL-20261201T022936Z-4908/workings/03-model-dcf.ps1), [Refute reconstruction](C:/Users/Dylan/projects/company-reports/ORCL/ORCL-20261201T022936Z-4908/workings/04-refute-recompute.ps1)
- **C1 reproduced a −$3.843732 weighted effect on the Refute values.** The Wisconsin order and revised transmission application establish a separate delivery dependency alongside the New Mexico permit process. The evidence supports the timing risk behind the five-point probability judgment. Compare’s two change-log rows tie, and Contracted Compute remains the most likely case at 35%. [Wisconsin PSC, original and revised Ozaukee dockets](https://psc.wi.gov/Pages/CommissionActions/CasePages/OzaukeeTransmission.aspx), [Wisconsin PSC, revised docket 137-CE-229](https://psc.wi.gov/Pages/CommissionActions/CasePages/OzaukeeDIP.aspx), [New Mexico Environment Department, November 20 status-conference notice, p. 1](https://www.env.nm.gov/opf/wp-content/uploads/sites/13/2026/07/2026-11-20-AQB-26-57-Ntc-of-2nd-Status-Conf-filed.pdf)

Before the two Review fixes, the rerun matched every Compare case to the printed cent and reproduced **$93.073549328** unrounded. The November bridge ties to estimated excess assets of **$38.899325bn**, financing debt of **$145.822bn**, and **3.182946331bn** common-equivalent shares. I checked the fiscal split into P1, each November 30 cutoff, annual cash flow, operating balance and the terminal investment formula. The discount rate is **4.93% + 4.41% = 9.34%**, giving a P10 divisor of **2.442253246** by repeated multiplication. [U.S. Treasury, November daily par yields, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, NYU Stern, Equity Risk Premiums, November adjusted-payout field](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [PowerShell review](C:/Users/Dylan/projects/company-reports/ORCL/ORCL-20261201T022936Z-4908/workings/06-review-checks.ps1)

## Corrected schedules

**V1 — Legacy term-loan refinancing.** Refute used the **5.29%** rate in the debt table as the rate being replaced. Note 7 footnote 2 gives the **4.74%** effective rate after swaps. Applying that rate to the existing **$4.600bn** principal proxy reduces the old annual interest removed at refinancing by **$25.3m**. Opening P1 interest is the same. P2 interest rises by $25.3m in each going concern, with the subsequent effects flowing through the interest roll and taxes. [Oracle, FY2026 Form 10-K, Note 7, Term Loan Credit Agreement 2 and footnote 2](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm), [Oracle, August 2026 Form 10-Q, MD&A, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm)

Each cell shows **interest / book tax / net income to common / owner cash flow** in USD billions.

| Period | A | B | C | D |
|---|---:|---:|---:|---:|
| 2 | 7.2595 / 7.5637 / 30.6317 / −45.7053 | 7.3728 / 5.3104 / 21.3384 / −48.7336 | 7.3915 / 0.8821 / 3.0641 / −35.0735 | 7.3989 / 3.1641 / 12.4931 / −45.0990 |
| 3 | 7.8239 / 10.7348 / 42.5741 / −8.9928 | 8.0164 / 6.6598 / 26.2888 / −14.9529 | 7.9009 / 0.0000 / −3.4719 / −19.6117 | 7.9498 / 2.9408 / 11.4395 / −16.1715 |
| 4 | 8.2864 / 13.9118 / 53.6506 / 44.5696 | 8.5750 / 8.2571 / 31.7421 / 24.4506 | 8.3584 / 0.0000 / −4.0910 / −7.7287 | 8.4328 / 2.3901 / 9.0340 / 4.8632 |
| 5 | 11.0444 / 16.3273 / 61.1054 / 53.1406 | 11.1091 / 9.0376 / 33.7090 / 27.5173 | 8.7304 / 0.0000 / −0.6634 / −0.3269 | 9.8401 / 1.4156 / 5.0993 / −4.1645 |
| 6 | 13.4411 / 17.8662 / 66.8784 / 59.4676 | 13.2597 / 9.3869 / 35.0130 / 29.5430 | 8.9971 / 0.8555 / 2.9391 / 3.8757 | 10.1315 / 1.1222 / 4.0036 / −1.7829 |
| 7 | 15.5959 / 19.1126 / 71.5521 / 64.8331 | 15.0855 / 9.3680 / 34.9321 / 30.1926 | 8.9933 / 1.4334 / 5.1064 / 5.3770 | 10.3078 / 1.0485 / 3.7325 / −1.0564 |
| 8 | 17.5139 / 19.9031 / 74.5125 / 68.5357 | 16.6431 / 9.3341 / 34.7957 / 30.7900 | 9.1051 / 1.8568 / 6.6929 / 5.8973 | 10.4439 / 1.0461 / 3.7260 / 0.6306 |
| 9 | 19.2600 / 20.3527 / 76.1920 / 70.9941 | 17.9859 / 9.2049 / 34.3016 / 31.0827 | 9.2521 / 2.1483 / 7.7837 / 7.3025 | 10.6838 / 1.0066 / 3.5764 / 1.0051 |
| 10 | 20.8276 / 20.6470 / 77.2879 / 72.8412 | 19.1484 / 9.0223 / 33.6069 / 31.2124 | 9.6809 / 2.2782 / 8.2670 / 7.5240 | 11.0019 / 0.9637 / 3.4128 / 1.5533 |

| ID | P11 interest | P11 common income | P11 owner cash flow | Terminal value | PV of terminal value | PV of P1–P10 |
|---|---:|---:|---:|---:|---:|---:|
| A | 22.155 | 79.333 | 74.739 | 1,237.405 | 506.665 | 140.275 |
| B | 20.020 | 34.283 | 31.822 | 486.568 | 199.229 | 15.020 |
| C | 10.158 | 8.272 | 7.511 | 108.228 | 44.315 | −74.751 |
| D | 11.264 | 3.472 | 2.878 | 40.310 | 16.505 | −93.084 |

**V2 — Credit Event recovery.** The modeled resolution is at the end of P3, November 30, 2029, around the first November note maturity. Series D automatically converts on **January 15, 2029**, and the common denominator already includes the conversion shares. Removing the $5bn preferred liquidation claim reduces claims from **$189.822bn** to **$184.822bn** against the **$157.929bn** estate. The unfloored residual is **−$26.893bn** at resolution and **−$6.46 per share** after discounting. Common recovery remains **$0.00**. [Oracle, FY2026 Form 10-K, Note 10, Mandatory Convertible Preferred Stock](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm), [Oracle, November final notes supplement, Maturity Dates](https://www.sec.gov/Archives/edgar/data/1341439/000119312526445846/d181336d424b2.htm), [Model, Credit Event waterfall](C:/Users/Dylan/projects/company-reports/ORCL/ORCL-20261201T022936Z-4908/03-model.md:108)

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Enterprise Platform | 0.30 | $215.47 |
| B | Contracted Compute | 0.35 | $79.53 |
| C | Capacity Reset | 0.20 | $2.66 |
| D | Software Displacement | 0.10 | $0.00 |
| E | Credit Event | 0.05 | $0.00 |

**Weighted fair value is $93.01 per share.** The probabilities sum exactly to **1.00** in 0.05 increments. The printed table gives **$93.008500** before rounding, and the full-precision schedules give **$93.010288665**. Both round to **$93.01**. The JSON parses as a five-object array and matches the table.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute’s legacy term-loan roll removed the 5.29% table rate at refinancing instead of the filed 4.74% effective rate after swaps. [Oracle, FY2026 Form 10-K, Note 7, footnote 2](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm) | Confirmed, applied | −$0.0633 |
| V2 | Calculation error | The November 2029 recovery waterfall retained a $5bn Series D liquidation claim after the filed January 2029 mandatory conversion. [Oracle, FY2026 Form 10-K, Note 10](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm) | Confirmed, applied | $0.0000 |

## Change log

Parentheses show unfloored values.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| V1 | A | 0.30 → 0.30 | $215.55 → $215.47 |
| V1 | B | 0.35 → 0.35 | $79.61 → $79.53 |
| V1 | C | 0.20 → 0.20 | $2.73 → $2.66 |
| V1 | D | 0.10 → 0.10 | $0.00 (−$11.77) → $0.00 (−$11.84) |
| V2 | E | 0.05 → 0.05 | $0.00 (−$7.67) → $0.00 (−$6.46) |

## Sensitivities

USD per share. Parentheses show negative unfloored values. E has no operating ratios to hold.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $269.78 | $176.96 | $169.56 | $215.14 |
| B | $99.71 | $64.89 | $55.85 | $86.53 |
| C | $6.44 | $0.00 (−$0.01) | $0.00 (−$2.70) | $0.00 (−$3.75) |
| D | $0.00 (−$11.02) | $0.00 (−$12.35) | $0.00 (−$17.13) | $0.00 (−$7.57) |
| E | $0.00 (−$1.81) | $0.00 (−$9.83) | $0.00 (−$4.30) | — |

```json
[
  {"name": "Enterprise Platform", "probability": 0.30, "fair_value": 215.47},
  {"name": "Contracted Compute", "probability": 0.35, "fair_value": 79.53},
  {"name": "Capacity Reset", "probability": 0.20, "fair_value": 2.66},
  {"name": "Software Displacement", "probability": 0.10, "fair_value": 0.00},
  {"name": "Credit Event", "probability": 0.05, "fair_value": 0.00}
]
```