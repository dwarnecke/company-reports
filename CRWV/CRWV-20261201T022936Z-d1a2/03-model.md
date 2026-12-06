**Constants.** `r = 0.0955 = 0.0493 + 0.0462`, using the November 30, 2026 nominal 10-year Treasury par yield and Damodaran’s newest posted trailing-12-month adjusted-payout U.S. equity risk premium, dated December 1, 2026. Valuation date **November 30, 2026**. Diluted shares **613.125724 million** Class A equivalents. Excess assets **$2.613213 billion**. `L = 47.522 / 48.605 = 97.771834%` as displayed. Schedules are in **USD billions**, except percentages, GW and per-share values. Sources were retrieved November 30, 2026 local time. [U.S. Treasury, November 2026 daily par yield curve, November 30 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, December 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [CoreWeave September 2026 Form 10-Q, cover, balance sheet and Notes 10–13](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)

## Outcome schedules

The **probability-weighted value is $26.54 per share** after flooring each outcome separately. Workflow Adoption contributes approximately **$21.87** and Scarce Capacity **$4.66**, before rounding. The model holds Weigh’s five probabilities fixed. It discounts cash at the end of each period, from **November 30, 2027** through **November 30, 2036**. The [PowerShell model](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261201T022936Z-d1a2/workings/03-model-dcf.ps1) uses decimal arithmetic, passed the `121 ÷ (1.10 × 1.10) = 100` check, and verifies that the opening bridge and every annual operating balance sheet balance before rounding.

**Common starting point.** The valuation-date operating balance sheet has **$60.94** of net property, equipment and acquired intangibles, **−$15.32** of net operating working capital, **$3.14** of other net operating assets, **$2.282** of restricted cash and **$18.922** of operating lease assets. Funding comprises **$18.697** of operating lease liabilities, **$50.95** of financing debt and **$0.31** of adjusted operating book equity. It is a modeled November bridge from the filed September balance sheet. In the schedules below, working capital includes operating cash. Restricted cash stays at **$2.282** in every period and is added to the asset side of each row. Financing debt includes finance leases. Negative net borrowing is repayment. Owner cash flow includes SBC as an expense.

### W1 — Workflow Adoption · $218.74 per share

Unfloored value is **$218.74**. Separately monetized workflow sales reach **$27.50 billion** in period 10, or **22.7%** of consolidated revenue. The early build absorbs cash through period 4. Later cash generation depends on the company earning fees on third-party-funded infrastructure and growing software contribution while owned compute continues to require equipment replacement.

| Period | Compute | Workflow | EBIT margin | SBC | D&A | EBIT | Interest | Tax | Net income | Capex | ΔWC | Other investment | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 24.83 | 0.64 | 8.14% | 0.89 | 10.80 | 2.07 | 4.48 | 0.04 | −2.45 | 35.60 | 2.30 | 0.92 | 12.00 | −18.47 |
| 2 | 38.08 | 2.00 | 6.80% | 1.36 | 18.25 | 2.73 | 5.41 | 0.06 | −2.75 | 34.00 | −5.12 | 1.40 | 8.64 | −6.14 |
| 3 | 51.04 | 4.00 | 9.22% | 1.87 | 24.28 | 5.07 | 5.94 | 0.08 | −0.95 | 33.00 | −2.65 | 1.65 | 3.34 | −5.33 |
| 4 | 62.35 | 7.00 | 11.80% | 2.36 | 29.45 | 8.18 | 5.99 | 0.13 | 2.06 | 31.00 | −0.01 | 1.87 | −2.05 | −3.39 |
| 5 | 71.86 | 10.50 | 14.97% | 2.80 | 32.88 | 12.33 | 5.61 | 0.48 | 6.23 | 32.00 | 0.63 | 1.89 | −4.00 | 0.59 |
| 6 | 78.81 | 14.20 | 16.94% | 3.16 | 36.13 | 15.76 | 5.10 | 2.53 | 8.14 | 34.00 | 2.23 | 1.86 | −4.00 | 2.18 |
| 7 | 83.86 | 18.00 | 22.23% | 3.46 | 34.69 | 22.64 | 4.67 | 4.31 | 13.66 | 37.00 | 2.57 | 1.73 | −2.58 | 4.46 |
| 8 | 87.99 | 21.50 | 26.29% | 3.61 | 33.53 | 28.78 | 4.36 | 5.86 | 18.56 | 39.00 | 2.79 | 1.53 | 0.35 | 9.12 |
| 9 | 91.08 | 24.50 | 27.17% | 3.81 | 34.61 | 31.40 | 4.29 | 6.51 | 20.60 | 40.00 | 2.19 | 1.39 | 1.30 | 12.94 |
| 10 | 93.50 | 27.50 | 27.55% | 3.99 | 36.00 | 33.34 | 4.32 | 6.97 | 22.06 | 41.13 | −0.49 | 1.21 | 2.14 | 18.35 |

| Period | Net PPE and intangibles | Operating WC | Other net assets | Operating lease asset | Operating lease liability | Financing debt | Operating book equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 85.74 | −13.02 | 4.06 | 26.63 | 26.40 | 62.95 | 16.34 |
| 2 | 101.49 | −18.14 | 5.46 | 34.33 | 34.10 | 71.59 | 19.73 |
| 3 | 110.21 | −20.79 | 7.11 | 39.83 | 39.60 | 74.93 | 24.11 |
| 4 | 111.76 | −20.81 | 8.98 | 43.13 | 42.90 | 72.87 | 29.57 |
| 5 | 110.87 | −20.18 | 10.88 | 45.33 | 45.10 | 68.87 | 35.21 |
| 6 | 108.75 | −17.95 | 12.74 | 46.43 | 46.20 | 64.87 | 41.17 |
| 7 | 111.06 | −15.38 | 14.47 | 47.53 | 47.30 | 62.29 | 50.37 |
| 8 | 116.53 | −12.59 | 16.00 | 48.63 | 48.40 | 62.64 | 59.81 |
| 9 | 121.91 | −10.40 | 17.39 | 49.73 | 49.50 | 63.93 | 67.48 |
| 10 | 127.04 | −10.89 | 18.60 | 50.83 | 50.60 | 66.07 | 71.19 |

### W2 — Scarce Capacity · $11.66 per share

Unfloored value is **$11.66**. Favorable re-leasing and utilization lift EBIT as capacity comes online, with the best modeled margin in period 8. Replacement spending, the gradual loss of scarcity pricing, customer funding that unwinds and scheduled project repayments leave consolidated owner cash negative through period 9. This outcome can produce attractive cash contribution from reused clusters while still requiring substantial capital at the consolidated level.

| Period | Revenue | EBIT margin | SBC | D&A | EBIT | Interest | Tax | Net income | Capex | ΔWC | Other investment | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 24.59 | 6.19% | 0.86 | 10.87 | 1.52 | 4.59 | 0.04 | −3.10 | 36.52 | 0.89 | 1.12 | 14.00 | −16.75 |
| 2 | 39.66 | 7.80% | 1.27 | 18.40 | 3.10 | 5.78 | 0.06 | −2.75 | 34.00 | −6.08 | 1.59 | 7.94 | −5.91 |
| 3 | 53.04 | 12.60% | 1.59 | 24.35 | 6.68 | 6.20 | 0.08 | 0.41 | 32.00 | −3.18 | 1.86 | 0.88 | −5.04 |
| 4 | 63.11 | 13.81% | 1.70 | 29.28 | 8.72 | 6.05 | 0.17 | 2.49 | 29.00 | 0.34 | 1.89 | −6.00 | −5.46 |
| 5 | 69.30 | 14.54% | 1.80 | 32.13 | 10.07 | 5.35 | 0.34 | 4.38 | 27.00 | 2.56 | 1.73 | −8.82 | −3.60 |
| 6 | 72.60 | 13.24% | 1.82 | 34.31 | 9.61 | 4.48 | 1.03 | 4.09 | 26.00 | 2.42 | 1.45 | −12.34 | −3.81 |
| 7 | 74.82 | 16.41% | 1.87 | 31.94 | 12.28 | 3.47 | 2.11 | 6.69 | 34.00 | 2.95 | 1.27 | −6.69 | −6.28 |
| 8 | 76.59 | 17.64% | 1.91 | 30.53 | 13.51 | 2.93 | 2.54 | 8.03 | 39.00 | 2.78 | 1.15 | 0.40 | −3.96 |
| 9 | 78.23 | 16.02% | 1.96 | 31.59 | 12.53 | 2.92 | 2.31 | 7.30 | 38.00 | 1.68 | 1.02 | 1.08 | −0.72 |
| 10 | 79.95 | 15.21% | 2.00 | 32.61 | 12.16 | 3.00 | 2.20 | 6.96 | 34.31 | −0.24 | 0.96 | −0.92 | 3.63 |

| Period | Net PPE and intangibles | Operating WC | Other net assets | Operating lease asset | Operating lease liability | Financing debt | Operating book equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 86.59 | −14.43 | 4.26 | 24.23 | 24.00 | 64.95 | 13.96 |
| 2 | 102.18 | −20.51 | 5.84 | 31.23 | 31.00 | 72.90 | 17.12 |
| 3 | 109.84 | −23.69 | 7.70 | 36.23 | 36.00 | 73.78 | 22.57 |
| 4 | 109.56 | −23.35 | 9.59 | 39.23 | 39.00 | 67.78 | 30.53 |
| 5 | 104.43 | −20.79 | 11.32 | 41.23 | 41.00 | 58.96 | 38.51 |
| 6 | 96.11 | −18.37 | 12.78 | 42.23 | 42.00 | 46.62 | 46.41 |
| 7 | 98.17 | −15.41 | 14.05 | 43.23 | 43.00 | 39.93 | 59.38 |
| 8 | 106.64 | −12.64 | 15.20 | 44.23 | 44.00 | 40.33 | 71.38 |
| 9 | 113.05 | −10.95 | 16.21 | 45.23 | 45.00 | 41.42 | 79.40 |
| 10 | 114.75 | −11.19 | 17.17 | 46.23 | 46.00 | 40.50 | 82.74 |

### W3 — Competitive Compute · $0.00 per share

Unfloored value is **−$111.28 per share**. Initial contracts support revenue growth. Comparable capacity and alternative accelerators weaken net pricing while CoreWeave still carries recently installed equipment and leases. Older-equipment depreciation eventually runs off and the business reaches positive net income and terminal owner cash flow. The present value of the capital calls exceeds the residual value of that business.

| Period | Revenue | EBIT margin | SBC | D&A | EBIT | Interest | Tax | Net income | Capex | ΔWC | Other investment | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23.53 | 5.27% | 0.82 | 10.43 | 1.24 | 4.76 | 0.04 | −3.56 | 31.02 | 3.99 | 0.70 | 8.00 | −20.84 |
| 2 | 32.43 | −0.71% | 1.07 | 16.87 | −0.23 | 5.45 | 0.05 | −5.73 | 26.00 | −0.15 | 0.81 | 2.27 | −13.26 |
| 3 | 38.19 | −5.01% | 1.18 | 21.28 | −1.91 | 5.57 | 0.06 | −7.54 | 21.00 | 1.90 | 0.76 | −4.00 | −13.93 |
| 4 | 41.71 | −8.65% | 1.21 | 24.59 | −3.61 | 5.09 | 0.06 | −8.76 | 20.00 | 2.52 | 0.75 | −7.29 | −14.73 |
| 5 | 44.46 | −8.27% | 1.20 | 26.22 | −3.68 | 4.29 | 0.07 | −8.04 | 20.00 | 2.10 | 0.67 | −9.37 | −13.96 |
| 6 | 46.41 | −8.54% | 1.21 | 27.68 | −3.96 | 3.41 | 0.07 | −7.44 | 22.00 | 2.36 | 0.60 | −8.65 | −13.38 |
| 7 | 47.94 | −0.33% | 1.25 | 24.90 | −0.16 | 2.62 | 0.07 | −2.85 | 26.00 | 1.78 | 0.58 | −3.48 | −9.79 |
| 8 | 49.35 | 5.69% | 1.23 | 22.91 | 2.81 | 2.27 | 0.07 | 0.46 | 27.00 | 1.07 | 0.54 | −1.09 | −6.33 |
| 9 | 50.55 | 6.29% | 1.26 | 23.26 | 3.18 | 2.13 | 0.08 | 0.97 | 25.00 | 0.48 | 0.51 | −1.19 | −2.94 |
| 10 | 51.82 | 6.62% | 1.30 | 23.67 | 3.43 | 2.01 | 0.10 | 1.32 | 23.72 | −0.02 | 0.52 | −0.98 | −0.21 |

| Period | Net PPE and intangibles | Operating WC | Other net assets | Operating lease asset | Operating lease liability | Financing debt | Operating book equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 81.53 | −11.33 | 3.84 | 21.83 | 21.60 | 58.95 | 17.60 |
| 2 | 90.66 | −11.47 | 4.65 | 28.13 | 27.90 | 61.22 | 25.12 |
| 3 | 90.39 | −9.58 | 5.41 | 32.63 | 32.40 | 57.22 | 31.51 |
| 4 | 85.80 | −7.05 | 6.16 | 35.33 | 35.10 | 49.94 | 37.48 |
| 5 | 79.58 | −4.95 | 6.83 | 37.13 | 36.90 | 40.57 | 43.40 |
| 6 | 73.90 | −2.58 | 7.43 | 38.03 | 37.80 | 31.92 | 49.34 |
| 7 | 75.00 | −0.80 | 8.01 | 38.93 | 38.70 | 28.43 | 56.29 |
| 8 | 79.10 | 0.27 | 8.55 | 39.83 | 39.60 | 27.35 | 63.08 |
| 9 | 80.84 | 0.74 | 9.06 | 40.73 | 40.50 | 26.16 | 66.99 |
| 10 | 80.89 | 0.72 | 9.57 | 41.63 | 41.40 | 25.18 | 68.51 |

### W4 — Delivery Retrenchment · $0.00 per share

Unfloored value is **−$120.67 per share**. Missed milestones reduce billable deployments and cause customer funding to run down. The remaining sites carry idle cost and depreciation while they are redeployed. Owner funding allows an orderly reduction in debt in this going-concern case, but the recovered fleet’s cash flow does not repay the economic cost of that funding.

| Period | Revenue | EBIT margin | SBC | D&A | EBIT | Interest | Tax | Net income | Capex | ΔWC | Other investment | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 19.66 | −7.75% | 0.76 | 9.69 | −1.52 | 4.92 | 0.03 | −6.47 | 21.85 | 8.36 | 0.41 | 3.62 | −23.79 |
| 2 | 20.82 | −30.94% | 0.79 | 14.50 | −6.44 | 5.57 | 0.03 | −12.04 | 15.00 | 1.38 | 0.29 | −1.85 | −16.06 |
| 3 | 23.48 | −33.17% | 0.82 | 17.37 | −7.79 | 5.32 | 0.04 | −13.15 | 13.00 | 1.09 | 0.28 | −6.93 | −17.08 |
| 4 | 27.43 | −26.88% | 0.88 | 19.55 | −7.37 | 4.44 | 0.04 | −11.86 | 14.00 | 0.50 | 0.27 | −9.67 | −16.75 |
| 5 | 30.50 | −19.79% | 0.88 | 20.40 | −6.04 | 3.36 | 0.05 | −9.44 | 15.00 | 0.76 | 0.31 | −9.24 | −14.34 |
| 6 | 33.00 | −15.23% | 0.89 | 21.23 | −5.03 | 2.42 | 0.05 | −7.50 | 16.00 | 1.00 | 0.33 | −7.81 | −11.41 |
| 7 | 34.74 | −1.57% | 0.90 | 18.09 | −0.55 | 1.66 | 0.05 | −2.26 | 18.00 | 0.74 | 0.35 | −3.00 | −6.26 |
| 8 | 36.21 | 6.56% | 0.91 | 16.23 | 2.38 | 1.37 | 0.05 | 0.96 | 20.00 | 0.81 | 0.36 | −0.88 | −4.87 |
| 9 | 37.42 | 6.74% | 0.94 | 16.86 | 2.52 | 1.26 | 0.06 | 1.20 | 20.00 | 0.30 | 0.37 | −0.07 | −2.68 |
| 10 | 38.31 | 6.62% | 0.96 | 17.31 | 2.53 | 1.24 | 0.09 | 1.20 | 17.38 | −0.04 | 0.38 | −0.98 | −0.18 |

| Period | Net PPE and intangibles | Operating WC | Other net assets | Operating lease asset | Operating lease liability | Financing debt | Operating book equity |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 73.10 | −6.96 | 3.55 | 18.23 | 18.00 | 54.57 | 17.63 |
| 2 | 73.61 | −5.58 | 3.84 | 23.48 | 23.25 | 52.72 | 21.66 |
| 3 | 69.24 | −4.49 | 4.12 | 27.23 | 27.00 | 45.79 | 25.59 |
| 4 | 63.69 | −3.99 | 4.40 | 29.48 | 29.25 | 36.12 | 30.48 |
| 5 | 58.29 | −3.23 | 4.70 | 30.98 | 30.75 | 26.88 | 35.39 |
| 6 | 53.06 | −2.23 | 5.03 | 31.73 | 31.50 | 19.07 | 39.30 |
| 7 | 52.97 | −1.49 | 5.38 | 32.48 | 32.25 | 16.07 | 43.30 |
| 8 | 56.73 | −0.67 | 5.74 | 33.23 | 33.00 | 15.19 | 49.12 |
| 9 | 59.87 | −0.37 | 6.12 | 33.98 | 33.75 | 15.12 | 53.00 |
| 10 | 59.94 | −0.42 | 6.50 | 34.73 | 34.50 | 14.14 | 54.39 |

### W5 — Financial Restructuring · $0.00 per share

The middle recovery case yields **$47.06 billion** of realizable assets against **$69.54 billion** of claims and costs, an unfloored residual of **−$22.48 billion**, or **−$36.66 per share**. With other recoveries held fixed, in-service PPE needs to realize **114.36%** of net book value before common equity receives anything. The reported equipment mix, claim priority and asset dispositions would determine actual recovery. This consolidated workout estimate counts restricted cash in the creditors’ pool and includes it only once.

| Recovery assets | Amount | Claims and costs ahead of common | Amount |
|---|---:|---|---:|
| Cash, securities and restricted cash | 6.27 | Financing debt including finance leases | 50.95 |
| In-service PPE | 30.84 | Trade and accrued claims | 8.92 |
| Construction in progress | 4.65 | Customer refunds and cure costs | 4.97 |
| Receivables | 4.08 | Other long-term claims | 0.32 |
| Prepaids, intangibles and other assets | 1.10 | Net lease rejection and cure costs | 2.50 |
| Realizable nonoperating investments | 0.13 | Workout costs | 1.88 |
| **Total** | **47.06** | **Total** | **69.54** |

### Terminal cash flows and equity bridge

Period 11 uses `NI − net investment + L × net investment`. `TV = period-11 owner cash / (r − g)`. Each scenario adds the same excess assets to the present value of the operating streams. The W5 workout already includes its available cash and investments.

| ID | `g` | `R` | NOPAT reinvested | P11 revenue | P11 EBIT | P11 NOPAT | P11 interest | P11 tax | P11 net income | P11 net investment | P11 borrowing | P11 owner cash | Terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| W1 | 3.00% | 13.00% | 23.08% | 124.63 | 34.34 | 26.10 | 4.46 | 7.17 | 22.71 | 6.02 | 5.89 | 22.58 | 344.67 |
| W2 | 2.50% | 9.55% | 26.18% | 81.95 | 12.47 | 9.47 | 2.94 | 2.29 | 7.24 | 2.48 | 2.42 | 7.19 | 101.95 |
| W3 | 2.00% | 9.55% | 20.94% | 52.85 | 3.50 | 2.66 | 1.94 | 0.37 | 1.19 | 0.56 | 0.54 | 1.17 | 15.55 |
| W4 | 2.00% | 9.55% | 20.94% | 39.08 | 2.59 | 1.97 | 1.16 | 0.34 | 1.08 | 0.41 | 0.40 | 1.07 | 14.24 |

| ID | PV, periods 1–10 | PV, terminal | Excess assets | Unfloored equity | Unfloored per share | Floored per share |
|---|---:|---:|---:|---:|---:|---:|
| W1 | −6.94 | 138.44 | 2.61 | 134.11 | $218.74 | $218.74 |
| W2 | −36.41 | 40.95 | 2.61 | 7.15 | $11.66 | $11.66 |
| W3 | −77.09 | 6.25 | 2.61 | −68.23 | −$111.28 | $0.00 |
| W4 | −82.31 | 5.72 | 2.61 | −73.98 | −$120.67 | $0.00 |
| W5 | — | — | In recovery pool | −22.48 | −$36.66 | $0.00 |

## Material assumptions and evidence

**Valuation date, equity and excess assets, all outcomes.** The December 1 ERP was already displayed when retrieved. I used it under the instruction to take the newest posting and kept its published date. Using the preceding November observation of **4.41%** would instead give `r = 9.34%` and a weighted value of **$28.97**. The denominator uses Research’s gross award-and-warrant estimate, from **556.126 million** outstanding equivalents plus **57 million** options, RSUs and warrants. It assumes the legally issued restricted awards are already counted, leaves the convertibles in debt, and leaves potential exercise proceeds and future issuance out of excess assets. The opening estimate of **$3.984213 billion** of cash and securities less **$1.50 billion** of operating cash, plus **$0.129 billion** of realizable investments, gives the excess amount. The investment credit is **50%** of the **$0.258 billion** book balance after excluding **$0.098 billion** in strategic VIE interests. Project interests and restricted cash remain tied to operations. Interest income and investment gains are excluded from forecast earnings. [Damodaran, Equity Risk Premiums, current and prior month](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [CoreWeave September Form 10-Q, cover, Notes 3 and 10–13](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)

**Period 1 and cash since September, all outcomes.** FY2026 guidance midpoints of **$13.15 billion revenue**, **$1.325 billion adjusted EBIT**, **$38 billion management capex** and a **$20.5 billion exit ARR** imply **$4.836 billion** of Q4 revenue and **$1.708 billion** in December. Q4 adjusted EBIT is **$0.797 billion** after subtracting the nine-month reported **$0.528 billion**. I deduct **$0.165 billion** SBC, **$0.011 billion** acquired-intangible amortization and **$0.001 billion** transaction expense to estimate **$0.620 billion** EBIT. The SBC and amortization estimates are close to the quarterly reported amounts. December is common to all paths, with period 1 adding **11/12** of each outcome’s FY2027 operations. Full FY2027 revenue inputs are **$25.92 billion W1, $24.96 billion W2, $23.808 billion W3 and $19.588 billion W4**. They exceed the December annual run rate through more billed capacity, except W4 where missed milestones constrain billing. W1 and W2 reach positive normalized net income later than management’s adjusted profitability outlook. Cohort D&A, SBC and the forecast opening-debt interest burden explain the difference. [CoreWeave Q3 outlook, p. 3](https://investors.coreweave.com/files/content_files/CoreWeave-4Q-and-FY2026-Outlook-Presentation-_1_.pdf#page=3), [CoreWeave Q3 earnings release, adjusted EBIT reconciliation](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/), [CoreWeave Q3 call, CFO outlook](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf#page=6)

The October–November cash bridge starts from **$4.184 billion** of September cash and marketable securities. It assumes **$3.128 billion** revenue, **−$0.337 billion** normalized net income, **$1.27 billion** D&A, **$5.20 billion** capex, **$1.45 billion** of working-capital funding, **$0.18 billion** of other reinvestment and **$2.80 billion** incremental financing. Working-capital funding comprises **$1.80 billion** of net customer advances and **$0.35 billion** of accrual funding, less **$0.70 billion** of receivables and prepaids. This gives approximately **$0.20 billion** of net cash consumed before the valuation date. Q4 modeled capex of **$7.80 billion** is **$38.0 billion** guidance less **$30.7 billion** of nine-month deployments plus **$0.50 billion** of net construction in progress. Management’s deployment measure starts counting construction when placed in service. Monthly cash, draw and deposit amounts remain estimates. The publicly discussed additional Meta-linked facility has no verified closing or proceeds in the opening balance. [CoreWeave September Form 10-Q, balance sheet, cash flows and Note 10](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [CoreWeave Q3 2025 call, CFO capex definition](https://s205.q4cdn.com/133937190/files/doc_events/2025/Nov/10/CORRECTED-TRANSCRIPT-CoreWeave-Inc-CRWV-US-Q3-2025-Earnings-Call-10-November-2025-5-00-PM-ET.pdf#page=7), [CoreWeave Q3 2026 call, additional facility and customer deposits](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf#page=6)

**Revenue, W1–W4.** CoreWeave has one reportable segment. Compute revenue equals average monetized GW times realized annual revenue per GW. W1 adds only separately monetized workflow fees, as shown in its schedule. The following pairs are capacity and price inputs. The first pair is for FY2027, before blending in December 2026. The averages allow for newly energized capacity, utilization, older chips and a mix of terms. The early ramp uses the reported activation and backlog, including **$47.6 billion** of filed RPO expected in the first 24 months from September. Period 2 and later include new awards or re-leases beyond the filed backlog. The realized prices are below management’s selected **$20–25 million/MW** long-contract indications because the model applies them to the entire mix of contracted and billable capacity. For W2, the premium lasts through the first re-leasing cycle and then fades. W3 assumes competing supply becomes deliverable. W4 assumes fewer CoreWeave sites are accepted and a slower recovery even where industry demand persists. W1’s late growth relies increasingly on distribution across third-party capacity. [CoreWeave September Form 10-Q, Note 2, RPO](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [CoreWeave Q3 call, pricing, renewals and Omni](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf#page=3), [Nebius Q3 shareholder letter, Customers, Capacity and asset-light model](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm), [Anthropic, alternative compute platforms](https://www.anthropic.com/news/google-broadcom-partnership-compute)

| ID | Average GW / USD billions per GW, periods 1–10 |
|---|---|
| W1 | 1.94/13.00, 2.72/14.00, 3.52/14.50, 4.30/14.50, 4.99/14.40, 5.55/14.20, 5.99/14.00, 6.33/13.90, 6.60/13.80, 6.80/13.75 |
| W2 | 1.92/13.00, 2.68/14.80, 3.40/15.60, 4.02/15.70, 4.50/15.40, 4.84/15.00, 5.09/14.70, 5.30/14.45, 5.49/14.25, 5.67/14.10 |
| W3 | 1.86/12.80, 2.42/13.40, 2.85/13.40, 3.16/13.20, 3.42/13.00, 3.64/12.75, 3.82/12.55, 3.98/12.40, 4.11/12.30, 4.23/12.25 |
| W4 | 1.66/11.80, 1.81/11.50, 1.99/11.80, 2.23/12.30, 2.46/12.40, 2.64/12.50, 2.79/12.45, 2.92/12.40, 3.03/12.35, 3.12/12.28 |

**Operating margin, W1–W4.** The income schedule charges site rent, electricity, maintenance and service delivery first, then D&A, engineering, sales, G&A and SBC. Q3 2026 reported **$1.183 billion** cost of revenue and **$2.025 billion** technology and infrastructure expense on **$3.661 billion** of revenue, with approximately **$1.9 billion** in property D&A across operating lines. That provides the starting cost scale. The forecast treats cash site costs and D&A separately. It assumes management places orders alongside customer contracts and matches sites in advance, which helps protect initial contribution. Company-wide pricing and utilization still determine how much margin survives. The stated FY2027, period 5 and period 10 rates below are judgments. Site cost is a share of compute revenue. W1 separately charges **16%** of workflow sales for service delivery. Engineering, sales, G&A and SBC are shares of total revenue. The later drop in D&A intensity reflects the aging of the installed fleet and smaller additions relative to revenue. In W1 it also reflects the workflow mix. In W3–W4 it is the main source of the recovery after the initial margin contraction. [CoreWeave September Form 10-Q, p. 7, Note 5, MD&A operating expense discussion](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [CoreWeave Q3 call, CFO contract underwriting and purchase-order discussion](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf#page=8), [CoreWeave MasterClass announcement, production evaluation and monitoring](https://wf.coreweave.com/news/coreweave-ai-cloud-platform-powers-masterclasss-ai-teaching-agents)

| ID | Cash site cost, FY27 / P5 / P10 | Engineering / sales / G&A / SBC, FY27 | Same, P5 | Same, P10 |
|---|---|---|---|---|
| W1 | 32.5% / 29.3% / 28.8% | 7.5% / 2.1% / 4.5% / 3.5% | 7.4% / 3.1% / 3.6% / 3.4% | 7.0% / 3.2% / 3.3% / 3.3% |
| W2 | 32.5% / 25.5% / 30.0% | 7.4% / 2.0% / 4.4% / 3.5% | 5.9% / 1.8% / 3.3% / 2.6% | 6.0% / 2.0% / 3.5% / 2.5% |
| W3 | 33.3% / 34.6% / 34.0% | 7.3% / 2.1% / 4.5% / 3.5% | 6.1% / 2.0% / 3.9% / 2.7% | 5.7% / 2.0% / 3.5% / 2.5% |
| W4 | 39.8% / 37.0% / 34.5% | 8.0% / 2.2% / 5.7% / 3.9% | 6.7% / 2.1% / 4.2% / 2.9% | 5.7% / 2.0% / 3.5% / 2.5% |

**Capex, D&A and other reinvestment, W1–W4.** FY2027 owned and financed asset capex is **$36/$37/$31/$21 billion** across W1–W4. Management said that serving only committed backlog could keep 2027 deployment capex near 2026 levels. W1 and W2 therefore start near that scale. W3 defers discretionary growth. W4 stops affected projects where possible. The subsequent capex in the annual schedules reflects completion of initial projects, followed by refresh and replacement. Opening net depreciable assets are run off over forecast cohorts with annual shares of **13/16/17/17/15/13/6/2/1/0%**. Additions are modeled as **70% six-year compute, 20% ten-year site assets and 10% four-year software or shorter-lived assets**, using straight line and a half-year convention. These are forecast allocations informed by the filed equipment mix and accounting lives. The **$27.618 billion** trailing cash capex and **$38.9 billion** trailing deployment capex in Research record different spending bases. The forecast uses gross investment in owned and financed assets with associated changes in accrued purchases in working capital. Other investment covers net project interests, deposits outside current working capital and similar operating reinvestment. It starts at about **1.8–4.5% of revenue** across the cases and ends at **1.0–1.2%**, informed by nine-month 2026 unconsolidated project investments of **$0.960 billion**. The model assumes no repeat of the FY2025 acquisition program. [CoreWeave FY2025 Form 10-K, Notes 1 and 4–6](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), [CoreWeave September Form 10-Q, pp. 6 and 12 and Notes 3, 5 and 8](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [CoreWeave Q3 call, committed-only FY2027 capex](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf#page=6)

**Working capital and operating balance sheet, W1–W4.** Minimum operating cash is **the greater of $1.50 billion and 2.5% of annual revenue**. Working capital also includes receivables and prepaids, less trade and accrued liabilities, customer advances and other current liabilities. Opening restricted cash is separately held as operating collateral. Period 1 advances as a share of revenue are **51/58/49/38%** across W1–W4 and fade to **19/24/14/16%** by period 10. Higher secured orders and new deposit receipts support W2’s early funding. W1’s asset-light mix, W3’s softer contract terms and W4’s lost orders reduce dependence on advances. Receivables and prepaids move from **28.0/27.7/28.0/27.0%** to **22/23/27/25%**. Trade and accrual balances move from **28.0/28.5/27.5/26.0%** to **14/15/14/13.5%** as purchases and payment timing normalize. Other current liabilities fade from **6.0%** to **0.5%** of sales. The September filing’s customer-liability reclassification and the large historical deferred-revenue cash benefit make these assumptions material. Matched operating-lease assets and liabilities roll forward at the pace shown in each schedule, keeping their initial **$0.225 billion** net difference. Operating rent stays in expenses and new operating lease assets are excluded from capex. Finance leases and OEM and delayed-draw equipment debt are financing. Their advances fund fixed assets and create term repayment claims. Customer money that accompanies service contracts is operating funding. Other long-term operating accruals and the opening deferred-tax balance stay in other net operating assets. The filing discloses no separate material defined-benefit pension balance to model. [CoreWeave September Form 10-Q, p. 6 and Notes 2, 5, 8 and 10](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)

**Borrowing and interest, W1–W4.** The September financing balance for `L` is **$46.873 billion** carrying debt plus **$0.649 billion** finance leases. Invested capital adds **$4.025 billion** book equity and deducts **$2.684 billion** of September cash above the minimum and **$0.258 billion** of nonoperating investments at book value. The interest schedule uses debt face value, including finance leases, and charges interest on opening debt. Ordinary maturities refinance at par. Net new credit is capped at **85%** of positive net owned investment times an eligible share of **72/75/55/35%**, further capped by `L × net investment` and by period 1 credit limits of **$12/$14/$8/$4 billion**. Those limits are lending judgments, above filed undrawn availability for W1–W3, and require further eligible placements. Management reported facility advances spanning **70–100%** of associated capex, and the filed agreements condition advances on eligible spend, customer contracts and project tests. The smaller eligible pools in W3 and W4 reflect weaker terms or failed acceptance.

The model further includes net project debt retirement and cash sweeps beyond ordinary maturity refinancing. Annual judgments start at zero, peak at **$4/$8/$6/$5 billion**, and fall to **$1/$2/$1/$1 billion** in period 10. Net capital release can also repay debt. The company reported repayment of more than **$4 billion** through matched project structures, and DDTL 5.5 has an excess cash sweep. Opening-debt rates start at **8.80/9.00/9.35/9.65%** and end at **6.75/7.25/7.70/8.20%**. These reflect the fourth-quarter interest scale, cheaper project borrowing when eligible and a higher refinancing burden in W3–W4. Owners fund the residual at the prescribed discount rate. The share count stays fixed. [CoreWeave September Form 10-Q, Note 10 and Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [CoreWeave Q3 call, CEO funding mechanics and CFO funding outlook](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf#page=2), [CoreWeave DDTL 4.0 Overview, Summary Term Sheet](https://s205.q4cdn.com/133937190/files/doc_presentations/2026/Mar/2026-03-DDTL-4-Overview.pdf#page=4)

**Tax, W1–W4.** FY2023–25 reported effective rates were **−6%, −16% and 4%**. Cash income taxes paid net of refunds were **$0 million, $14 million and −$1 million**, respectively. Nine-month 2026 tax expense included substantial deferred tax despite a pretax loss. I use **21% federal plus 3% state and foreign** when profitable, with a **0.15% of revenue** cash floor. The explicit forecast uses **$4.3 billion** starting federal NOLs with an **80%** utilization limit and **$31.5 million** of the filed **$63 million** federal credit carryforward. It recognizes **50%** of subsequent modeled taxable losses as usable. The federal model limits interest to **30%** of an EBITDA proxy for adjusted taxable income and carries forward forecast disallowances. The filing’s **$0.905 billion** state NOLs are reflected only in the modest state and foreign assumption. Actual federal taxable earnings, regional losses, historic interest carryforwards, ownership limitations and depreciation deductions can differ from these proxies. Owner cash uses normalized net income after modeled current cash tax. The terminal applies ordinary cash taxes without temporary carryforward benefits. [CoreWeave FY2025 Form 10-K, Note 12, current/deferred provision, carryforwards and cash taxes](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), [CoreWeave September Form 10-Q, Note 12](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [IRS instructions for Forms 8990 and 172](https://www.irs.gov/instructions/i8990), [IRS NOL instructions](https://www.irs.gov/instructions/i172)

**Terminal persistence, W1–W4.** Period-10 growth is **4.69/2.19/2.50/2.39%**, within two percentage points of `g` in each case. Terminal growth of **3.00/2.50/2.00/2.00%** is below the Fed’s combined longer-run real growth and inflation figures. W1 earns some real workflow growth. W2 retains some volume growth with normalized pricing. W3 and W4 grow roughly with the long-run inflation assumption. Period-10 capex is **33.99/42.91/45.77/45.35%** of sales, versus D&A of **29.75/40.79/45.68/45.18%**. Period-11 capex derived from terminal net reinvestment is **33.85/42.96/45.70/45.26%** of sales. The continuing compute-heavy paths therefore fund substantial refresh even as growth fades. FY2025 CoreWeave ROIC was **−0.22%**, calculated from **−$46 million EBIT** taxed at the modeled **24%** against average **$9.22 billion FY2024** and **$23.18 billion FY2025** invested capital, including pre-IPO redeemable preferred financing in FY2024. For W1, **13.00%** on new capital is a blended judgment supported by the substantial paid-workflow segment. As an upper benchmark, Adobe FY2025 earned **35.23%** using **$8.706 billion** EBIT at the same 24% tax on average debt plus book equity. Adobe’s software economics support a return above the cost of equity for the workflow portion. CoreWeave’s large owned-fleet share pulls the modeled blended return well below Adobe’s. [Federal Reserve, September 2026 projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), [CoreWeave FY2025 Form 10-K, balance sheets, income statement and Notes 6, 8 and 10](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), [Adobe FY2025 Form 10-K, consolidated balance sheets and statements of income](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm)

The prescribed terminal borrowing formula restores September’s high book funding share after period 10. At the modeled terminal growth rates, that borrowing would correspond to steady growing debt balances of **$196.29 billion W1** and **$96.99 billion W2**, compared with actual model exit balances of **$66.07 billion** and **$40.50 billion**. The prescribed Gordon value uses opening-debt interest in period 11 and grows that owner cash flow at `g`. It therefore does not reflect the full interest catch-up if the implied higher debt balances materialize. The no-new-borrowing sensitivity shows how much the positive cases depend on continuing credit. No new verified company disclosure reverses a Weigh outcome. The modeled need for owner funding in W2 is materially less favorable than management’s funding case, which relies on additional closings, timely deposits and available parent cash. [CoreWeave Q3 call, CEO and CFO funding case](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf#page=5)

**Workout recoveries, W5.** I assume **65%** recovery on in-service net PPE, **35%** on construction and other operating assets, **82%** on receivables, **10%** on prepaids, **30%** on acquired intangibles, and **50%** on the eligible investment portfolio. Goodwill and gross operating lease rights receive zero separate credit. The case includes the gross refundable current-liability balance, cure or refund claims equal to **25%** of modeled deferred revenue, **$2.50 billion** in net lease rejection and cure costs, and fees of **4%** of recoveries. These are judgments, since facility-level collateral appraisals and site assignment terms are unavailable. Core Scientific’s Chapter 11 filings support the mechanism of preserving operating sites through a creditor workout. They do not establish a sale price for modern AI equipment. [CoreWeave September Form 10-Q, balance sheet and Notes 2, 5, 8 and 10](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), [Core Scientific FY2024 Form 10-K, Note 3, Chapter 11 and emergence](https://www.sec.gov/Archives/edgar/data/1839341/000162828025008302/core-20241231.htm)

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| W1 | 27.55% | Substantial separately paid workflow revenue, lower site costs per dollar of compute sales and continuing engineering and SBC. | Outcome-dependent customer captivity from production evaluations, monitoring and deployment integrations. | 13.00% | Adobe FY2025 derived 35.23% book ROIC as the software benchmark. CoreWeave FY2025 was −0.22%. |
| W2 | 15.21% | Utilization and site reuse support contribution. Normalized pricing and replacement D&A absorb most of the peak scarcity benefit. | None. | 9.55% | — |
| W3 | 6.62% | Competitive rates, selective refresh and reduced overhead support a modest return on the smaller installed base. | None. | 9.55% | — |
| W4 | 6.62% | Re-leasing and lower depreciation restore profitability on a smaller fleet. Site costs remain heavier than in W3. | None. | 9.55% | — |

## Sensitivities

Values are floored, with negative unfloored values in parentheses. The rate tests change `R` with `r` for W2–W4 and retain the absolute **13%** W1 benchmark. The no-new-borrowing test allows ordinary refinancing and keeps modeled repayments. The ratios-held test freezes operating margin, D&A, capex and working capital from **period 5** as shares of revenue, including in terminal. It therefore uses the resulting reinvestment implied by those fixed ratios. W5 is an immediate recovery estimate.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| W1 | $287.18 | $169.88 | $146.25 | $100.23 |
| W2 | $28.10 | $0.06 | $0.00 (−$24.80) | $40.13 |
| W3 | $0.00 (−$112.95) | $0.00 (−$109.17) | $0.00 (−$119.53) | $0.00 (−$161.98) |
| W4 | $0.00 (−$122.45) | $0.00 (−$118.47) | $0.00 (−$125.02) | $0.00 (−$205.62) |
| W5 | $0.00 (−$36.66) | $0.00 (−$36.66) | $0.00 (−$36.66) | $0.00 (−$36.66) |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Workflow Adoption | 0.10 | $218.74 |
| W2 | Scarce Capacity | 0.40 | $11.66 |
| W3 | Competitive Compute | 0.25 | $0.00 |
| W4 | Delivery Retrenchment | 0.10 | $0.00 |
| W5 | Financial Restructuring | 0.15 | $0.00 |
| **Total** | **Probability-weighted value** | **1.00** | **$26.54** |