Constants — `r = 9.5600% = 5.1500%` U.S. Treasury nominal 10-year par yield on November 13, 2026 + `4.4100%` Damodaran trailing-12-month adjusted-payout U.S. implied ERP on November 1, 2026; valuation date November 15, 2026; diluted shares `839.658298 million`; excess assets `$8,815 million`; `L = $12,222m debt / $22,890m operating invested capital = 53.3944954%`; schedules are USD millions except TPV, percentages and per-share values. Rate sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Aswath Damodaran, implied ERP update, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444). Retrieved November 15, 2026 at 10:04 CST.

# PayPal Holdings, Inc. — Model Stage

No market quote, consensus estimate, analyst target, desired result or reverse DCF entered the model. All calculations used decimal arithmetic with repeated decimal discount-factor multiplication. The reproduced calculation passed `2 + 3 = 5` and `12 / 4 = 3`.

## Model construction

### Starting operating balance sheet

The latest balance sheet reported $81.622 billion of assets, $13.472 billion of book debt and $19.483 billion of equity. The model assumes the $1.250 billion note due October 1, 2026 was repaid from proprietary liquidity, reducing debt to $12.222 billion without changing equity. Removing the Research-stage $8.815 billion excess-asset value leaves $10.668 billion of operating equity and $22.890 billion of operating invested capital. These are derived amounts. [PayPal, Q3 2026 Form 10-Q, balance sheet p. 4 and Note 12 pp. 36–38](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

| Opening operating balance, September 30, 2026 pro forma | Amount |
|---|---:|
| Net property and equipment | 1,705 |
| Operating working capital: receivables + prepaid assets − payables − accrued liabilities | (1,893) |
| Other net operating assets, balancing amount | 23,078 |
| Operating invested capital | **22,890** |
| Debt | **12,222** |
| Operating equity | **10,668** |

For O1–O4:

- Net investment is `capex − D&A + working-capital investment + other identified reinvestment`.
- Net borrowing each period is `53.3944954% × net investment`.
- Debt, operating equity and invested capital roll forward from those flows.
- Interest is charged on opening debt.
- Owners provide any financing not supplied by debt.
- Acquisitions, dividends and buybacks are not separate forecast items.
- Shares remain fixed at 839.658298 million.
- SBC remains in operating expense and is never added back.

This required financing method replaces Weigh’s rough net-borrowing percentages. It does not change an outcome or probability.

### Income and revenue construction

PayPal still reports one segment. Revenue equals forecast TPV multiplied by the displayed consolidated revenue yield. Because PayPal does not disclose product-level revenue and profit sufficiently to construct independent branded, PSP, Venmo and financial-services statements, the retained outcome revenue paths are forecast directly; TPV growth is the volume driver and the displayed yield is the calculated balancing mix/pricing driver. This is a limitation, not an independently sourced product take-rate forecast.

The TTM starting values are revenue of $34.295 billion, TPV of $1.912677 trillion, net income of $4.727 billion, D&A of $969 million, capex of $794 million and SBC of $1.059 billion. These are derived from FY2025 plus 9M26 less 9M25. [PayPal, 2025 Form 10-K, financial statements](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm); [Q3 2026 Form 10-Q, statements pp. 4–9](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

Operating income is forecast before:

1. Interest income on the $5.0 billion minimum operating-liquidity balance;
2. Interest expense on opening debt; and
3. A 20% normalized tax rate.

Income earned on the separately valued excess assets is excluded. Operating-liquidity interest is modeled at 3.5%; TTM reported corporate interest income was $454 million and Q3 annualized interest income was $500 million before separating excess assets. Reported TTM interest expense was $486 million. The debt-rate path rises from 4.25% to 5.00%, consistent with the current blended expense and the roughly 5.00% weighted coupon on the May 2026 issuance. [Q3 2026 Form 10-Q, other income table and Note 12](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

### Assumption register

| ID | Definition and units | Value and period | Outcomes | Evidence | Uncertainty |
|---|---|---|---|---|---|
| A1 | Equity hurdle | 9.5600% throughout | All | Treasury 5.15% + Damodaran ERP 4.41% | The two published inputs change over time; neither company beta nor an added premium is used. |
| A2 | Revenue/TPV baseline | Revenue 34,295; TPV 1,912,677 | O1–O4 | FY2025 + 9M26 − 9M25 | Product-level revenue is not disclosed. |
| A3 | Volume and yield | TPV growth by schedule; calculated revenue yield | O1–O4 | Q3 TPV +7% FX-neutral; online branded +1%, PSP +8%, Venmo +14%; branded/PSP/Venmo represented about 27%/45%/20% of TPV | Product contribution margins are undisclosed. [PayPal, Q3 2026 presentation, slides 3–5](https://investor.pypl.com/financials/quarterly-results/) |
| A4 | Net-income margin | O1 14.7%→17.0%→16.2%; O2 15.0%→16.5%→15.6%; O3 13.7%→14.0%→13.6%; O4 11.8%→9.5%→8.5% | As named | Retains Weigh outcome economics; historical reported margins ranged 8.8%–16.4% in 2021–2025 | Savings, incentives, credit losses and mix can produce materially different margins. |
| A5 | D&A/revenue | 2.8% in period 1, fading to 2.3%–2.5% | O1–O4 | 2021–2025 range 2.903%–4.986%; Q3 annualized 2.924% | Cloud expense may replace capitalized software and alter D&A. |
| A6 | Capex/revenue | 2.00%–2.05% in period 1; 2.2%–2.5% terminal | O1–O4 | 2021–2025 range 2.093%–3.579%; Q3 annualized 1.876% | Capitalized software and cloud classification can shift. |
| A7 | Working-capital investment | O1 0.2%→0.5%; O2 0.3%→0.5%; O3 0.2%→0.3%; O4 0.8%→0.5% of revenue | As named | Filed 2021–2025 values ranged from a 2.540% release to 2.073% investment | History is dominated by timing; these are normalized judgments. |
| A8 | Other identified reinvestment | O1 0.3%→0.5%; O2 1.2%→1.5%; O3 0.6%→0.8%; O4 0.8% | As named | $9.305bn September loan assets; financial-services growth and required regulatory/credit capital | Loan-vintage funding and bank-capital requirements remain undisclosed. |
| A9 | Asset-linked funding | 39.6238581% of gross credit/other investment; forecast “other reinvestment” is the remaining owner/debt-funded amount | O1–O4 | $3.687bn HFS loans ÷ $9.305bn total loan assets; HFS includes forward-flow arrangements | HFS classification is an imperfect proxy for continuing funded share. [Q3 2026 Form 10-Q, Note 11 and MD&A pp. 54–55](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm) |
| A10 | Debt share of net investment | `L = 53.3944954%` | O1–O4 | Latest operating balance-sheet derivation; $5.6bn revolving facilities existed, while May 2026 notes were issued without restrictive operating covenants disclosed | Market access could differ, but no outcome-specific lender evidence supported another O1–O4 share. |
| A11 | Debt interest rate | 4.25%, 4.40%, 4.55%, 4.75%, then 5.00% | O1–O4 | Q3 expense run rate and May 2026 note coupons of 4.55%, 4.95% and 5.55% | Future Treasury and credit spreads are uncertain. |
| A12 | Tax | 20%; no tax benefit on O5 losses | All | 9M26 effective rate 19%; Q3 22%; normalized judgment | Geography, Pillar Two and SBC tax effects may alter it. |
| A13 | SBC/revenue | Period 1 2.7%; terminal 2.2%–2.5% | O1–O4 | TTM 3.088%; Q3 annualized about 2.714%; 2021–2025 range 3.268%–5.601% | Compensation structure can change; SBC is expensed and not added back. |
| A14 | Terminal growth | O1 3.0%; O2 3.0%; O3 2.5%; O4 1.5% | As named | Judgment after the period-10 operating fades | Nominal growth and product mix are uncertain. |
| A15 | O5 financing and recovery | Debt repayment equal to 1% of revenue annually; restructuring after period 2; zero common recovery | O5 | The outcome expressly requires constrained debt/loan-sale access, customer flight and consumed liquidity | Event timing and recovery cannot be established before a failure occurs. |
| A16 | Shares and excess assets | 839.658298m constant shares; $8,815m added once | O1–O4 | Research-stage share and asset bridges | O5 consumes these assets before recovery, so they are not separately distributed. |

Historical ratios use the [2021](https://www.sec.gov/Archives/edgar/data/1633917/000163391722000027/pypl-20211231.htm), [2022](https://www.sec.gov/Archives/edgar/data/1633917/000163391723000033/pypl-20221231.htm), [2023](https://www.sec.gov/Archives/edgar/data/1633917/000163391724000024/pypl-20231231.htm), [2024](https://www.sec.gov/Archives/edgar/data/1633917/000163391725000019/pypl-20241231.htm) and [2025](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm) Forms 10-K, income statements, cash-flow statements and relevant footnotes. All were retrieved November 15, 2026.

## Period 1 construction

Period 1 covers November 16, 2026 through November 15, 2027. With no quarterly revenue guidance, each outcome’s annual revenue was allocated by days; this avoids counting any pre-valuation-date receipt but does not capture seasonality.

| Component | Days | O1 revenue | O2 revenue | O3 revenue | O4 revenue | O5 revenue |
|---|---:|---:|---:|---:|---:|---:|
| Nov. 16–Dec. 31, 2026 | 46 | 4,494.99 | 4,538.22 | 4,473.38 | 4,278.89 | 3,673.79 |
| Q1 2027 | 90 | 8,794.55 | 8,879.12 | 8,752.27 | 8,371.74 | 7,187.86 |
| Q2 2027 | 91 | 8,892.27 | 8,977.77 | 8,849.52 | 8,464.76 | 7,267.72 |
| Q3 2027 | 92 | 8,989.99 | 9,076.43 | 8,946.77 | 8,557.78 | 7,347.59 |
| Oct. 1–Nov. 15, 2027 | 46 | 4,494.99 | 4,538.22 | 4,473.38 | 4,278.89 | 3,673.79 |
| **Period 1** | **365** | **35,666.80** | **36,009.75** | **35,495.33** | **33,952.05** | **29,150.75** |

The latest-quarter comparison annualizes Q3 revenue of $8.584 billion, Q3 D&A of $251 million and Q3 capex of $161 million. The 18.406% operating-margin run rate excludes $178 million of identified Q3 restructuring-plan charges but retains the $80 million HFS loss as recurring credit/funding economics. Q3’s effective tax rate was 21.907%. [Q3 2026 Form 10-Q, pp. 5, 9 and Notes 11 and 17](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm); [Q2 2026 Form 10-Q, cash-flow statement p. 9](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000082/pypl-20260630.htm).

The company gave no revenue, operating-margin, capex, D&A or tax-rate guidance. It guided FY2026 GAAP EPS to about $5.07 and Q4 GAAP EPS to about $1.37; those periods do not match the model’s November-to-November period. [PayPal, Q3 2026 earnings release, guidance pp. 2–3](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000086/pypl3q-26earningsrelease.htm).

### O1 period 1

| Line | O1 forecast | Company guidance | Latest-quarter annualized, excluding one-offs | Management target or signed contract |
|---|---:|---|---:|---|
| Revenue | 35,666.80 | None | 34,336.00 | No total-revenue target; management’s medium-term objective concerns TM dollars |
| Operating margin | 19.321% | None | 18.406% | $340m annualized workforce savings, with significant reinvestment |
| Capex | 713.34 / 2.000% | None | 644.00 / 1.876% | No capex target |
| D&A | 998.67 / 2.800% | None | 1,004.00 / 2.924% | None |
| Tax rate | 20.000% | None | 21.907% | None |

### O2 period 1

| Line | O2 forecast | Company guidance | Latest-quarter annualized, excluding one-offs | Management target or signed contract |
|---|---:|---|---:|---|
| Revenue | 36,009.75 | None | 34,336.00 | Financial services >20% of TM dollars; Amazon BNPL agreement has no quantified revenue |
| Operating margin | 19.682% | None | 18.406% | Savings substantially reinvested in financial services, Venmo and products |
| Capex | 738.20 / 2.050% | None | 644.00 / 1.876% | No capex target |
| D&A | 1,008.27 / 2.800% | None | 1,004.00 / 2.924% | None |
| Tax rate | 20.000% | None | 21.907% | None |

### O3 period 1

| Line | O3 forecast | Company guidance | Latest-quarter annualized, excluding one-offs | Management target or signed contract |
|---|---:|---|---:|---|
| Revenue | 35,495.33 | None | 34,336.00 | No quantified revenue target |
| Operating margin | 18.078% | None | 18.406% | 2027 described as another investment year |
| Capex | 709.91 / 2.000% | None | 644.00 / 1.876% | No capex target |
| D&A | 993.87 / 2.800% | None | 1,004.00 / 2.924% | None |
| Tax rate | 20.000% | None | 21.907% | None |

### O4 period 1

| Line | O4 forecast | Company guidance | Latest-quarter annualized, excluding one-offs | Management target or signed contract |
|---|---:|---|---:|---|
| Revenue | 33,952.05 | None | 34,336.00 | No quantified revenue target |
| Operating margin | 15.770% | None | 18.406% | No downside target |
| Capex | 679.04 / 2.000% | None | 644.00 / 1.876% | No capex target |
| D&A | 950.66 / 2.800% | None | 1,004.00 / 2.924% | None |
| Tax rate | 20.000% | None | 21.907% | None |

The O4 margin is 14.3% below the adjusted run rate. That deviation is the outcome’s mechanism: branded-selection and take-rate pressure, merchant incentives, mix moving toward lower-yield PSP volume and higher credit costs. The Q3 filing already attributes revenue/TPV divergence to mix and incentives and reports merchant charge-offs of 8.3%. [Q3 2026 Form 10-Q, MD&A pp. 52–55](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

### O5 period 1

| Line | O5 forecast | Company guidance | Latest-quarter annualized, excluding one-offs | Management target or signed contract |
|---|---:|---|---:|---|
| Revenue | 29,150.75 | None | 34,336.00 | None |
| Operating margin | (8.414)% | None | 18.406% | None |
| Capex | 437.26 / 1.500% | None | 644.00 / 1.876% | None |
| D&A | 816.22 / 2.800% | None | 1,004.00 / 2.924% | None |
| Tax rate | 0.000% | None | 21.907% | None |

O5 revenue is 15.1% below the run rate, while margin and capex are also more than 10% away. These are not extrapolations of the current quarter: they are the defined trust/funding shock, including customer and merchant flight, disrupted loan sales, emergency capex reductions and no recognized tax benefit on losses.

The October 1 note repayment is reflected in opening debt and excess assets. No primary source quantified cash generated or spent from October 1 through November 15. That unreported cash remains inside ordinary operating balances; it is neither added to excess assets nor counted as a period-1 receipt. This avoids double-counting but leaves a 46-day balance-sheet timing limitation.

## Valuation summary

| Outcome | PV periods 1–10 | PV terminal | Excess assets | Equity value | Per share | Per share, zero net borrowing | Year-5 ratios held through period 10 | `r − 100bp` | `r + 100bp` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 Checkout Recovery | 45,076.13 | 56,252.54 | 8,815 | 110,143.67 | **131.18** | 128.41 | 148.75 | 153.48 | 114.79 |
| O2 Finance Flywheel | 42,298.68 | 51,168.07 | 8,815 | 102,281.75 | **121.81** | 115.97 | 137.44 | 142.14 | 106.87 |
| O3 Managed Rebalance | 34,309.89 | 35,973.34 | 8,815 | 79,098.23 | **94.20** | 91.85 | 99.81 | 107.99 | 83.83 |
| O4 Margin Erosion | 20,886.96 | 15,151.23 | 8,815 | 44,853.19 | **53.42** | 51.51 | 55.09 | 59.01 | 49.04 |
| O5 Funding Failure | (7,218 approximately) | — | Consumed | Negative unfloored | **0.00** | 0.00 | N/A | 0.00 | 0.00 |

“Zero net borrowing” holds operating margins constant, freezes debt instead of borrowing against investment, recalculates interest and taxes, and removes the borrowing line from owner cash. The pre-fade sensitivity holds period-5 revenue growth, margin, D&A, capex, working-capital and other-reinvestment ratios through periods 6–10, while retaining the stated terminal growth.

The probability-weighted scenario value is **$96.58 per share**. Its rate sensitivity is **$111.26 at 8.56%** and **$85.64 at 10.56%**.

# O1 — Checkout Recovery

The representative path assumes checkout rollout and conversion improvements broaden beyond the initial merchant cohorts. TPV grows faster than revenue as Braintree and merchant pricing continue to dilute consolidated yield. Revenue grows 4% in period 1, 7% in periods 2–5 and fades toward 3%; net margin reaches 17% in period 5.

### Income schedule

| End date | TPV | Revenue yield | Revenue | Operating income | Net interest | Tax | Net income | SBC expense |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 2,037,001 | 1.751% | 35,666.80 | 6,891.21 | (337.43) | 1,310.75 | 5,243.02 | 963.00 |
| 2028-11-15 | 2,199,961 | 1.735% | 38,163.48 | 7,686.98 | (340.51) | 1,469.29 | 5,877.18 | 992.25 |
| 2029-11-15 | 2,375,958 | 1.719% | 40,834.92 | 8,513.50 | (346.52) | 1,633.40 | 6,533.59 | 1,020.87 |
| 2030-11-15 | 2,566,035 | 1.703% | 43,693.36 | 9,374.30 | (362.54) | 1,802.35 | 7,209.41 | 1,048.64 |
| 2031-11-15 | 2,771,317 | 1.687% | 46,751.90 | 10,321.28 | (386.50) | 1,986.96 | 7,947.82 | 1,075.29 |
| 2032-11-15 | 2,937,596 | 1.663% | 48,855.73 | 10,767.59 | (385.75) | 2,076.37 | 8,305.47 | 1,123.68 |
| 2033-11-15 | 3,099,164 | 1.647% | 51,054.24 | 11,107.01 | (385.61) | 2,144.28 | 8,577.11 | 1,148.72 |
| 2034-11-15 | 3,254,122 | 1.632% | 53,096.41 | 11,404.97 | (387.46) | 2,203.50 | 8,814.00 | 1,194.67 |
| 2035-11-15 | 3,400,558 | 1.616% | 54,954.79 | 11,657.18 | (391.44) | 2,253.15 | 9,012.59 | 1,209.01 |
| 2036-11-15 | 3,536,580 | 1.604% | 56,713.34 | 11,881.59 | (397.14) | 2,296.89 | 9,187.56 | 1,247.69 |

### Owner cash and operating balance sheet

| End date | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Operating equity | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 998.67 | 713.34 | 71.33 | 107.00 | (57.13) | 5,292.89 | 12,164.87 | 10,618.13 | 22,783.00 |
| 2028-11-15 | 1,030.41 | 820.51 | 114.49 | 152.65 | 30.57 | 5,850.50 | 12,195.43 | 10,644.81 | 22,840.24 |
| 2029-11-15 | 1,061.71 | 939.20 | 163.34 | 204.17 | 130.82 | 6,419.40 | 12,326.26 | 10,759.00 | 23,085.25 |
| 2030-11-15 | 1,114.18 | 1,004.95 | 218.47 | 218.47 | 174.97 | 7,056.68 | 12,501.23 | 10,911.73 | 23,412.95 |
| 2031-11-15 | 1,168.80 | 1,075.29 | 233.76 | 233.76 | 199.70 | 7,773.51 | 12,700.93 | 11,086.04 | 23,786.97 |
| 2032-11-15 | 1,196.97 | 1,123.68 | 244.28 | 244.28 | 221.73 | 8,111.93 | 12,922.67 | 11,279.58 | 24,202.24 |
| 2033-11-15 | 1,225.30 | 1,174.25 | 255.27 | 255.27 | 245.34 | 8,362.97 | 13,168.01 | 11,493.72 | 24,661.73 |
| 2034-11-15 | 1,247.77 | 1,221.22 | 265.48 | 265.48 | 269.33 | 8,578.92 | 13,437.34 | 11,728.81 | 25,166.15 |
| 2035-11-15 | 1,263.96 | 1,263.96 | 274.77 | 274.77 | 293.43 | 8,756.47 | 13,730.77 | 11,984.93 | 25,715.70 |
| 2036-11-15 | 1,304.41 | 1,304.41 | 283.57 | 283.57 | 302.82 | 8,923.25 | 14,033.58 | 12,249.25 | 26,282.83 |

Owner-cash bridge, percentages of revenue:

| Period | Net income | + D&A | − Capex | − WC | − Other | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 14.700% | 2.800% | (2.000)% | (0.200)% | (0.300)% | (0.160)% | **14.840%** |
| 5 | 17.000% | 2.500% | (2.300)% | (0.500)% | (0.500)% | 0.427% | **16.627%** |
| 10 | 16.200% | 2.300% | (2.300)% | (0.500)% | (0.500)% | 0.534% | **15.734%** |

Terminal period-11 revenue is $58,414.74 million; operating margin 20.950%; net income $9,467.55 million; D&A and capex are each $1,343.54 million; WC and other reinvestment are each $292.07 million; net borrowing is $311.90 million; owner cash is $9,195.31 million.

The terminal equity reinvestment rate is 2.877%, implying a 104.280% return on new owner capital from `3.0% / 2.877%`. The balance-sheet check—terminal incremental net income divided by terminal incremental operating equity—is 102.845%. Both materially exceed `r`. The justification is Research’s structural two-sided network, brand/trust, proprietary transaction data and regulated-float funding advantages, all assigned to the whole company. No time-boxed licence moat is used to justify the excess return. The very high return remains a material sensitivity because product-level investment is not disclosed.

Value: **$131.18 per share**, or **$128.41 with net borrowing set to zero**.

# O2 — Finance Flywheel

Branded checkout remains low-growth, while debit, BNPL, merchant credit, Venmo monetization and PSP value-added services drive revenue. Higher credit and regulatory-capital needs produce the largest other-reinvestment requirement.

### Income schedule

| End date | TPV | Revenue yield | Revenue | Operating income | Net interest | Tax | Net income | SBC expense |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 2,046,564 | 1.760% | 36,009.75 | 7,087.51 | (335.68) | 1,350.37 | 5,401.46 | 972.26 |
| 2028-11-15 | 2,210,290 | 1.735% | 38,350.38 | 7,730.87 | (348.42) | 1,476.49 | 5,905.96 | 997.11 |
| 2029-11-15 | 2,387,113 | 1.711% | 40,843.16 | 8,432.88 | (366.36) | 1,613.30 | 6,453.22 | 1,021.08 |
| 2030-11-15 | 2,578,082 | 1.687% | 43,497.96 | 9,205.06 | (396.72) | 1,761.67 | 7,046.67 | 1,043.95 |
| 2031-11-15 | 2,784,328 | 1.664% | 46,325.33 | 9,992.10 | (437.50) | 1,910.92 | 7,643.68 | 1,065.48 |
| 2032-11-15 | 2,965,310 | 1.625% | 48,178.34 | 10,389.57 | (452.78) | 1,987.36 | 7,949.43 | 1,108.10 |
| 2033-11-15 | 3,143,228 | 1.594% | 50,105.48 | 10,615.03 | (468.67) | 2,029.27 | 8,117.09 | 1,127.37 |
| 2034-11-15 | 3,316,106 | 1.568% | 52,009.49 | 10,887.61 | (485.71) | 2,080.38 | 8,321.52 | 1,170.21 |
| 2035-11-15 | 3,481,911 | 1.544% | 53,777.81 | 11,125.58 | (504.46) | 2,124.22 | 8,496.89 | 1,183.11 |
| 2036-11-15 | 3,638,597 | 1.522% | 55,391.14 | 11,326.21 | (524.94) | 2,160.25 | 8,641.02 | 1,218.61 |

### Owner cash and operating balance sheet

| End date | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Operating equity | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 1,008.27 | 738.20 | 108.03 | 432.12 | 144.20 | 5,275.59 | 12,366.20 | 10,793.87 | 23,160.07 |
| 2028-11-15 | 1,035.46 | 882.06 | 153.40 | 498.55 | 266.20 | 5,673.61 | 12,632.41 | 11,026.22 | 23,658.63 |
| 2029-11-15 | 1,061.92 | 1,021.08 | 204.22 | 571.80 | 392.54 | 6,110.59 | 13,024.95 | 11,368.86 | 24,393.80 |
| 2030-11-15 | 1,109.20 | 1,087.45 | 217.49 | 652.47 | 452.90 | 6,651.36 | 13,477.85 | 11,764.17 | 25,242.02 |
| 2031-11-15 | 1,158.13 | 1,158.13 | 231.63 | 694.88 | 494.70 | 7,211.88 | 13,972.55 | 12,195.97 | 26,168.52 |
| 2032-11-15 | 1,204.46 | 1,204.46 | 240.89 | 722.68 | 514.49 | 7,500.35 | 14,487.04 | 12,645.05 | 27,132.09 |
| 2033-11-15 | 1,252.64 | 1,252.64 | 250.53 | 751.58 | 535.07 | 7,650.05 | 15,022.11 | 13,112.09 | 28,134.20 |
| 2034-11-15 | 1,300.24 | 1,300.24 | 260.05 | 780.14 | 555.40 | 7,836.73 | 15,577.52 | 13,596.87 | 29,174.39 |
| 2035-11-15 | 1,344.45 | 1,344.45 | 268.89 | 806.67 | 574.29 | 7,995.63 | 16,151.81 | 14,098.14 | 30,249.94 |
| 2036-11-15 | 1,384.78 | 1,384.78 | 276.96 | 830.87 | 591.52 | 8,124.71 | 16,743.32 | 14,614.45 | 31,357.77 |

Owner-cash bridge:

| Period | Net income | + D&A | − Capex | − WC | − Other | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 15.000% | 2.800% | (2.050)% | (0.300)% | (1.200)% | 0.400% | **14.650%** |
| 5 | 16.500% | 2.500% | (2.500)% | (0.500)% | (1.500)% | 1.068% | **15.568%** |
| 10 | 15.600% | 2.500% | (2.500)% | (0.500)% | (1.500)% | 1.068% | **14.668%** |

Terminal revenue is $57,052.88 million; operating margin 20.448%; net income $8,895.97 million; D&A and capex are each $1,426.32 million; WC investment $285.26 million; other reinvestment $855.79 million; net borrowing $609.26 million; owner cash $8,364.17 million.

The 5.975% terminal equity reinvestment rate implies a 50.209% return on new owner capital; the balance-sheet check is 47.942%. The named structural supports are the two-sided network, proprietary payment/repayment data and customer-balance funding. This return does not assume approval of PayPal Bank: approval could affect funding economics, but the application remained pending.

Value: **$121.81 per share**, or **$115.97 with net borrowing set to zero**.

# O3 — Managed Rebalance

Branded checkout remains low-single-digit while Venmo, PSP and financial services offset most of the weakness. Revenue growth fades from 4% to 2.5%, with most savings reinvested.

### Income schedule

| End date | TPV | Revenue yield | Revenue | Operating income | Net interest | Tax | Net income | SBC expense |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 2,037,001 | 1.743% | 35,495.33 | 6,416.88 | (338.31) | 1,215.71 | 4,862.86 | 958.37 |
| 2028-11-15 | 2,169,406 | 1.702% | 36,915.14 | 6,717.26 | (349.40) | 1,273.57 | 5,094.29 | 996.71 |
| 2029-11-15 | 2,310,417 | 1.662% | 38,391.74 | 7,034.80 | (364.23) | 1,334.11 | 5,336.45 | 1,017.38 |
| 2030-11-15 | 2,449,043 | 1.630% | 39,927.41 | 7,377.08 | (389.78) | 1,397.46 | 5,589.84 | 1,038.11 |
| 2031-11-15 | 2,595,985 | 1.600% | 41,524.51 | 7,689.78 | (423.00) | 1,453.36 | 5,813.43 | 1,058.87 |
| 2032-11-15 | 2,725,784 | 1.561% | 42,562.62 | 7,877.24 | (428.78) | 1,489.69 | 5,958.77 | 1,085.35 |
| 2033-11-15 | 2,862,074 | 1.524% | 43,626.69 | 8,014.85 | (434.72) | 1,516.03 | 6,064.11 | 1,090.67 |
| 2034-11-15 | 2,990,867 | 1.495% | 44,717.36 | 8,154.54 | (440.80) | 1,542.75 | 6,171.00 | 1,117.93 |
| 2035-11-15 | 3,125,456 | 1.467% | 45,835.29 | 8,296.33 | (447.03) | 1,569.86 | 6,279.43 | 1,122.96 |
| 2036-11-15 | 3,250,474 | 1.445% | 46,981.17 | 8,440.22 | (453.42) | 1,597.36 | 6,389.44 | 1,127.55 |

### Owner cash and operating balance sheet

| End date | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Operating equity | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 993.87 | 709.91 | 70.99 | 212.97 | 0.00 | 4,862.86 | 12,222.00 | 10,668.00 | 22,890.00 |
| 2028-11-15 | 996.71 | 812.13 | 92.29 | 258.41 | 88.70 | 5,016.87 | 12,310.70 | 10,745.42 | 23,056.12 |
| 2029-11-15 | 998.19 | 921.40 | 115.18 | 307.13 | 184.49 | 5,175.42 | 12,495.19 | 10,906.45 | 23,401.64 |
| 2030-11-15 | 1,018.15 | 958.26 | 119.78 | 319.42 | 202.53 | 5,413.06 | 12,697.72 | 11,083.23 | 23,780.95 |
| 2031-11-15 | 1,038.11 | 996.59 | 124.57 | 332.20 | 221.72 | 5,619.90 | 12,919.44 | 11,276.76 | 24,196.20 |
| 2032-11-15 | 1,064.07 | 1,021.50 | 127.69 | 340.50 | 227.26 | 5,760.40 | 13,146.70 | 11,475.13 | 24,621.83 |
| 2033-11-15 | 1,090.67 | 1,047.04 | 130.88 | 349.01 | 232.94 | 5,860.79 | 13,379.64 | 11,678.45 | 25,058.09 |
| 2034-11-15 | 1,117.93 | 1,073.22 | 134.15 | 357.74 | 238.77 | 5,962.59 | 13,618.41 | 11,886.86 | 25,505.27 |
| 2035-11-15 | 1,145.88 | 1,100.05 | 137.51 | 366.68 | 244.74 | 6,065.82 | 13,863.14 | 12,100.48 | 25,963.62 |
| 2036-11-15 | 1,174.53 | 1,127.55 | 140.94 | 375.85 | 250.85 | 6,170.48 | 14,114.00 | 12,319.43 | 26,433.43 |

Owner-cash bridge:

| Period | Net income | + D&A | − Capex | − WC | − Other | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13.700% | 2.800% | (2.000)% | (0.200)% | (0.600)% | 0.000% | **13.700%** |
| 5 | 14.000% | 2.500% | (2.400)% | (0.300)% | (0.800)% | 0.534% | **13.534%** |
| 10 | 13.600% | 2.500% | (2.400)% | (0.300)% | (0.800)% | 0.534% | **13.134%** |

Terminal revenue is $48,155.70 million; operating margin 17.965%; net income $6,553.00 million; D&A $1,203.89 million; capex $1,155.74 million; WC investment $144.47 million; other reinvestment $385.25 million; net borrowing $257.12 million; owner cash $6,328.57 million.

The terminal equity reinvestment rate is 3.427%, implying a 72.953% new-owner-capital return; the balance-sheet check is 72.880%. This relies on the structural network, brand, data and funding advantages continuing despite yield compression. The decline from the O1/O2 economics occurs mostly through margin and revenue rather than a large increase in tangible capital needs.

Value: **$94.20 per share**, or **$91.85 with net borrowing set to zero**.

# O4 — Margin Erosion

TPV continues to grow, but consolidated revenue yield declines from 1.793% at the TTM baseline to 1.287% in period 10. Incentives, lower-yield mix and competitive or regulatory pressure reduce net margin to 8.5%.

### Income schedule

| End date | TPV | Revenue yield | Revenue | Operating income | Net interest | Tax | Net income | SBC expense |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 1,998,747 | 1.699% | 33,952.05 | 5,354.11 | (346.18) | 1,001.59 | 4,006.34 | 916.71 |
| 2028-11-15 | 2,088,691 | 1.634% | 34,121.81 | 5,147.09 | (370.03) | 955.41 | 3,821.64 | 921.29 |
| 2029-11-15 | 2,182,682 | 1.571% | 34,292.42 | 4,938.92 | (395.17) | 908.75 | 3,635.00 | 925.90 |
| 2030-11-15 | 2,280,903 | 1.511% | 34,463.88 | 4,736.04 | (428.06) | 861.60 | 3,446.39 | 913.29 |
| 2031-11-15 | 2,383,544 | 1.453% | 34,636.20 | 4,580.75 | (467.70) | 822.61 | 3,290.44 | 900.54 |
| 2032-11-15 | 2,478,885 | 1.418% | 35,155.74 | 4,517.21 | (474.30) | 808.58 | 3,234.33 | 914.05 |
| 2033-11-15 | 2,578,041 | 1.384% | 35,683.08 | 4,495.34 | (481.00) | 802.87 | 3,211.48 | 909.92 |
| 2034-11-15 | 2,681,162 | 1.351% | 36,218.33 | 4,471.81 | (487.79) | 796.80 | 3,187.21 | 923.57 |
| 2035-11-15 | 2,788,409 | 1.318% | 36,761.60 | 4,492.51 | (494.69) | 799.56 | 3,198.26 | 919.04 |
| 2036-11-15 | 2,899,945 | 1.287% | 37,313.03 | 4,466.20 | (501.69) | 792.90 | 3,171.61 | 932.83 |

### Owner cash and operating balance sheet

| End date | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Operating equity | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 950.66 | 679.04 | 271.62 | 271.62 | 145.03 | 3,879.75 | 12,367.03 | 10,794.59 | 23,161.62 |
| 2028-11-15 | 921.29 | 716.56 | 238.85 | 272.97 | 163.97 | 3,678.52 | 12,531.00 | 10,937.71 | 23,468.71 |
| 2029-11-15 | 891.60 | 754.43 | 205.75 | 274.34 | 183.10 | 3,475.17 | 12,714.10 | 11,097.53 | 23,811.64 |
| 2030-11-15 | 878.83 | 758.21 | 172.32 | 275.71 | 174.82 | 3,293.80 | 12,888.92 | 11,250.12 | 24,139.04 |
| 2031-11-15 | 865.91 | 762.00 | 173.18 | 277.09 | 184.94 | 3,129.02 | 13,073.86 | 11,411.55 | 24,485.41 |
| 2032-11-15 | 878.89 | 773.43 | 175.78 | 281.25 | 187.71 | 3,070.48 | 13,261.57 | 11,575.39 | 24,836.96 |
| 2033-11-15 | 892.08 | 785.03 | 178.42 | 285.46 | 190.53 | 3,045.17 | 13,452.10 | 11,741.69 | 25,193.79 |
| 2034-11-15 | 905.46 | 796.80 | 181.09 | 289.75 | 193.39 | 3,018.42 | 13,645.49 | 11,910.49 | 25,555.98 |
| 2035-11-15 | 919.04 | 808.76 | 183.81 | 294.09 | 196.29 | 3,026.93 | 13,841.77 | 12,081.82 | 25,923.59 |
| 2036-11-15 | 932.83 | 820.89 | 186.57 | 298.50 | 199.23 | 2,997.71 | 14,041.00 | 12,255.72 | 26,296.72 |

Owner-cash bridge:

| Period | Net income | + D&A | − Capex | − WC | − Other | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 11.800% | 2.800% | (2.000)% | (0.800)% | (0.800)% | 0.427% | **11.427%** |
| 5 | 9.500% | 2.500% | (2.200)% | (0.500)% | (0.800)% | 0.534% | **9.034%** |
| 10 | 8.500% | 2.500% | (2.200)% | (0.500)% | (0.800)% | 0.534% | **8.034%** |

Terminal revenue is $37,872.72 million; operating margin 11.970%; net income $3,219.52 million; D&A $946.82 million; capex $833.20 million; WC investment $189.36 million; other reinvestment $302.98 million; net borrowing $202.22 million; owner cash $3,043.01 million.

The 5.483% terminal equity reinvestment rate implies a 27.357% new-owner-capital return; the balance-sheet check is 27.143%. Although well below the other operating outcomes, it remains above `r` because the outcome assumes that PayPal’s installed network and proprietary data continue to support an asset-light platform after substantial pricing erosion. If those structural barriers fail rather than merely erode, this terminal return is too high and the mechanism moves toward O5.

Value: **$53.42 per share**, or **$51.51 with net borrowing set to zero**.

# O5 — Funding Failure

This is a restructuring path rather than a going-concern DCF. Revenue falls 15% in period 1 and another 5% in period 2. Debt repayment exceeds new borrowing, owners fund the operating deficit, and restructuring occurs at the end of period 2.

| End date | Revenue | Operating margin | Operating income | Interest expense | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 29,150.75 | (8.414)% | (2,452.73) | 611.10 | 0 | (2,915.08) | 816.22 | 437.26 | 583.02 | 583.02 | (291.51) | **(3,993.65)** | 11,930.49 |
| 2028-11-15 | 27,693.21 | (9.925)% | (2,748.67) | 715.83 | 0 | (3,323.19) | 692.33 | 276.93 | 553.86 | 553.86 | (276.93) | **(4,292.45)** | 11,653.56 |

Owner-cash margins are (13.7)% and (15.5)%, respectively. The discounted common outflow produces an unfloored value of **$(8.60) per share**. With net borrowing set to zero, the unfloored value is **$(8.01)**. The common recovery is a zero-recovery judgment: the outcome assumes the $8.815 billion currently classified as excess is consumed by operating shortfalls and senior creditor/customer claims rather than distributed to common holders. The common-equity floor therefore binds at **$0.00 per share** at the base rate and both rate sensitivities.

## Limitations decisive for later review

- Product-level branded, PSP, Venmo and financial-services revenue, contribution margin and invested capital remain undisclosed. The implied revenue-yield paths therefore balance reported consolidated revenue outcomes rather than constitute independently observed take-rate forecasts.
- The 39.624% asset-linked credit-funding share uses HFS classification as a proxy. Forward-flow timing, participation interests, future bank deposits and regulatory capital could materially change owner reinvestment.
- Terminal returns substantially exceed `r` in every continuing outcome. They are mechanically consistent with the modeled reinvestment and balance-sheet roll-forward and are tied to named structural moats, but O1’s 100%+ incremental return is especially dependent on the platform remaining asset-light.
- The September balance sheet is 46 days older than the valuation date. Only the contractually due October note repayment was adjusted; unreported intervening operating cash was not estimated.
- O5’s event date and zero recovery are judgments. No current filing contains a going-concern warning, default, customer-asset shortfall or quantified liquidation analysis.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Checkout Recovery | 15% | **$131.18** |
| O2 | Finance Flywheel | 20% | **$121.81** |
| O3 | Managed Rebalance | 45% | **$94.20** |
| O4 | Margin Erosion | 19% | **$53.42** |
| O5 | Funding Failure | 1% | **$0.00** |
| — | **Probability-weighted scenario value** | **100%** | **$96.58** |