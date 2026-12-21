# Fiserv refutation

**December 19, 2026 | Fiserv, Inc. Nasdaq common stock (FISV) | Probability-weighted fair value $94.75 per share.** The independent rebuild reproduced all six submitted outcome values. Correcting the forecast dates and the revenue carried forward from closed divestitures lowered the operating values. A supervisory statement raised the probability of Core Portability from 15% to 20%, with the five points coming from Incumbent Repair. The outside research supplied no further supported change to the DCF.

## Findings

### Independent challenge

I wrote the six December 2036 stories before searching and completed the operating and valuation challenge before opening analyst targets or estimates. All external sources below were retrieved December 19, 2026. Filed amounts are identified as such. Forecasts, probabilities, and the estimates used to reconcile different reporting periods are judgments or calculations from the stated inputs.

**F1. The annual cash flows used inconsistent dates.** The submitted forecast applied a December 19 bridge to P1, then used calendar-year figures for P2–P10. P1 also used the prior quarter’s revenue weight for part of the current quarter’s cost removal. Each corrected period starts with the corresponding calendar-year forecast, adds 12/92 of the preceding fourth quarter, and removes 12/92 of the current fourth quarter. The bridge uses each quarter’s own revenue mix, expense rates and estimated legacy amortization. Thus P1 runs from December 20, 2026 through December 19, 2027, and P10 ends December 19, 2036. Later Q4 estimates retain the starting line’s seasonality, scaled by its forecast calendar-year growth. This correction took the exact weighted value from $99.14527 to $98.99769. [Submitted DCF script](./02-model-dcf.ps1).

**F2. The Financial forecast carried disposed revenue into the continuing business.** The submitted $2.440bn Financial Q4 estimate implied 3.3% growth from $2.362bn a year earlier. The CFO expected a low-single-digit decline after the sales and approximately 2% organic growth. From the filed Q4 2025 comparables, I applied 7% to Merchant, the midpoint of management’s 6–8% range, and −3%, −2% and +2% to Digital Payments, Issuing and Banking. The Financial rates use the 2% starting point less the CFO’s respective five- and four-point divestiture effects. The revised Q4 is **$5.405bn**, comprising $2.716bn Merchant, $2.330bn Financial and $0.360bn Corporate and Other. It implies **$20.920bn** of FY2026 reported revenue and **$19.535bn** excluding Corporate and Other, down 1.36% on the latter basis and within guidance of −1.5% to −0.5%. Q3 reported revenue was $5.196bn. Management expected the Q4 acceleration in Merchant. [Fiserv FY2025 Form 10-K, Note 3](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm), [Fiserv Q3 2026 Form 10-Q, Notes 3–4](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm), [Fiserv Q3 call, November 3, CFO outlook](https://www.fool.com/earnings/call-transcripts/2026/11/03/fiserv-fisv-q3-2026-earnings-call-transcript/).

The sold businesses still contributed to the filed nine months. I removed an estimated **$0.197bn** from the continuing base used to grow 2027 and later. The estimate uses the CFO’s Q4 effects and elapsed consolidation time through the August 5 ATM and September 2 student-loan servicing disposals. The working is `0.960 × 5% × 216/92 + 0.792 × 4% × 244/92`, in billions. The sale dates and comparative line revenues are filed. The allocation assumes even revenue within each quarter and the individual shares of historical Banking growth remain estimates. Period 1 revenue is now $21.00bn–$21.60bn across the operating cases. A starts at $21.41bn revenue, $4.26bn EBIT and a 19.9% margin. The margin includes SBC, acquired amortization and the service costs included in the original forecast, while the company’s 31–31.5% guidance uses FY2026 adjusted operating income and adjusted sales. The exact weighted value after the continuing-perimeter correction was $97.04636. [Fiserv Q3 2026 Form 10-Q, Notes 3, 4 and 18](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm), [Fiserv Q3 2026 earnings release, GAAP reconciliation and guidance](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).

**F3. Core Portability was underweighted.** The prior rationale cited the OCC request for information. By September 2026 the Fed, FDIC and OCC had specified that unsupported deconversion fees, barriers to third-party integrations and opaque commercial terms could affect supervisory attention. In October the Fed distributed the statement to its institutions and examination staff and reiterated its enforcement authority. That creates a route from bank complaints to changes in bargaining terms. Technical migration, data reconciliation and parallel operation still take time. I moved one 0.05 step from A to C. C’s conditional operating path still requires repeated economical migrations and sustained renewal repricing, observable by about 2030. Its conditional value therefore stays at $59.86 after F2. [Joint agency statement, September 11, pp. 4–6](https://www.occ.gov/news-issuances/news-releases/2026/nr-ia-2026-77b.pdf#page=4), [Federal Reserve supervisory letter SR 26-7, October 5](https://www.federalreserve.gov/supervisionreg/srletters/SR2607.htm), [Jack Henry FY2026 Form 10-K, Note 2](https://www.sec.gov/Archives/edgar/data/779152/000077915226000067/jkhy-20260630.htm).

**F4. The displayed original weighted value had a one-cent rounding mismatch.** Its six printed prices multiplied by the printed probabilities sum to **$99.1422**, which rounds to **$99.14**. The submitted $99.15 came from the undisplayed full-precision values. I used full precision for each successive finding’s economic effect and the displayed prices for the final weighted value. [Submitted model and outcome table](../02-model.md).

**F5. The existing outcomes cover the evidenced competitive threats.** Google’s checkout protocol lets commerce interfaces sit above merchants and processors, while its current design leaves the merchant as merchant of record and supports provider choice. Checkout.com has actually begun processing directly under Georgia’s limited-purpose charter. That demonstrates that charter access is replicable. The channel case already covers control of distribution passing to a partner or platform and the resulting price concessions. D requires a change in who controls the merchant relationship, E requires lower-fee rails taking checkout share, and B requires software attachment and distribution gains. These are different operating causes. The P3 downturn remains a condition in all five operating cases. [Google Developers, Universal Commerce Protocol, design and benefits](https://developers.googleblog.com/en/under-the-hood-universal-commerce-protocol-ucp/), [Checkout.com, U.S. direct-acquiring launch, September 9](https://www.checkout.com/newsroom/checkout-com-goes-live-with-us-direct-acquiring-under-malpb-charter), [Fiserv, Walmart real-time pay-by-bank launch, December 8](https://www.globenewswire.com/news-release/2026/12/08/3417200/0/en/fiserv-launches-real-time-pay-by-bank-for-walmart-customers.html).

**F6. The terminal return premium is conditional and remains uncertain.** In A, B, D and E, migration still requires replacing installed ledgers, reconciling data and rebuilding integrations. Rival wins demonstrate that a bank can switch, while actual deconversion fees and multiyear contracts establish that switching remains costly. Financial represents 38–50% of P10 consolidated sales in those four cases and supplies a substantial part of operating profit. Wells Fargo’s exit shows why a bank alliance alone cannot support a perpetual premium. In C, the core barrier breaks and the protected merchant subset is too small to carry the group, so `R = r` while operating margin recovers as costs come out. Fiserv’s FY2025 combined book ROIC proxy is **8.12%**, calculated from $5.698bn normalized EBIT, an assumed 25% tax rate and $52.649bn average capital including goodwill. The equivalent Jack Henry historical proxy is **23.5%**, using about $635m EBIT, 24% tax and $2.054bn capital. Neither measures the incremental return on a Fiserv contract. The retained **13%** is a judgment about new capital in the protected cases. Replicable charter access and time-limited alliances provide no support for it. [Fiserv FY2025 Form 10-K, consolidated statements and Note 8](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm), [Jack Henry FY2026 Form 10-K, financial statements and Note 2](https://www.sec.gov/Archives/edgar/data/779152/000077915226000067/jkhy-20260630.htm).

**F7. The credit agreement defines a different measure from the submitted covenant proxy.** Sections 1.01 and 6.05 use debt net of eligible liquidity, with specific treatment of short-lived settlement borrowings. The EBITDA definition allows SBC, specified noncash and nonrecurring items, and documented expected savings subject to a 20% cap on that savings component. At the C trough, corrected EBIT plus D&A is **$5.388bn** and modeled financing debt is **$25.514bn**. An illustrative test deducting $193m of eligible liquidity and allowing for zero to $641m of additional included local lines implies a **$6.752bn–$6.923bn** EBITDA requirement at 3.75×. Modeled noncash SBC contributes approximately $0.367bn. Fully available savings addbacks on that subtotal would bring it to $6.906bn. Availability of the addbacks and cash at the future test date is uncertain. C still depends on sufficient contractual adjustments or lender accommodation. F captures an uncured funding break. The filed September facility availability of $4.3bn supports a low near-term funding-failure probability. [Fiserv August 2025 Credit Agreement, §§1.01 and 6.05](https://www.sec.gov/Archives/edgar/data/798354/000119312525179106/d12309dex41.htm), [Fiserv Q3 2026 Form 10-Q, Note 10 and Liquidity](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

### Economic and arithmetic checks

- **Opening figures.** I rebuilt $26.422bn of financing debt from $27.063bn filed debt less $0.641bn of settlement-related local borrowing. The opening operating balance consists of $1.654bn of operating working capital, $0.713bn net advances, $12.831bn productive assets and $31.077bn of other net operating capital. These total **$46.275bn**, funded by $26.422bn debt and $19.853bn operating equity. `L = 26.422 / 46.275 = 57.097785%`. The **$1.231bn** of excess assets are $1.122bn in unconsolidated stakes and $0.109bn in other equity securities at carrying value. Fees for servicing the stakes remain in operations; affiliate earnings are excluded. Available company cash of $0.193bn is the operating minimum, and the $0.352bn unavailable cash stays in operations. The fixed **533.147720m** diluted share estimate is the October 30 cover count of 532.047720m plus 1.1m of dilution observed in the profitable Q2. Actual December cash and shares were unavailable. The planned $500m Q4 repurchase was excluded from the cash bridge because completion was unverified. The issuer’s filing index and releases through the valuation date provided no later balance sheet or other verified valuation-date adjustment. [Fiserv Q3 2026 Form 10-Q, cover, balance sheet, Notes 1, 6, 10 and 15, and Liquidity](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm), [Fiserv Q2 2026 Form 10-Q, EPS note](https://www.sec.gov/Archives/edgar/data/798354/000079835426000031/fisv-20260630.htm), [Fiserv SEC filings index](https://investors.fiserv.com/financial-information/sec-filings).
- **Costs, reinvestment and cycle.** Nine-month Financial personnel expense was about 22.9% of segment sales, up from about 20.5%. The forecast assumes lower duplicate implementation and support costs as migrations finish, and retains only $450m of the $1bn identified Elevate opportunity at the reference scale. The split between recurring savings and service reinvestment remains unverified. P1-to-P10 EBIT rises by **$0.55, $0.47, $0.76, $0.67 and $0.65 per additional dollar of sales** in A through E. Those figures include legacy amortization runoff, recovery in cost absorption and mix changes. In C the comparison starts near the beginning of a core contraction and ends after capacity retirement. The gains would be hard to sustain as marginal economics in perpetuity, which is why terminal cash uses the separate `g/R` reinvestment rule. P10 capex remains 12.6–13.4% of gross sales, above current cash-capex guidance, to fund software, devices and replacement of financed productive assets. The P3 downturn releases advances and working capital. The 100-to-90 industry revenue stress uses the deeper historical contraction in research; its date is a modeling judgment. The Fed payments survey measures U.S. transaction activity and is a separate check on exposures. [Fiserv Q3 2026 Form 10-Q, Notes 16 and 18](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm), [Fiserv Q3 earnings release, reconciliations](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm), [McKinsey Global Payments Trends, Exhibit 1](https://www.mckinsey.com/us/~/media/mckinsey/dotcom/client_service/financial%20services/latest%20thinking/payments/mop18_global_payments_trends_challenges_amid_rebounding_revenues.pdf#page=2), [Federal Reserve Payments Study, 2019–20, Tables A.1–A.3](https://www.federalreserve.gov/paymentsystems/december-2021-findings-from-the-federal-reserve-payments-study.htm).
- **Cash flow and discounting.** In all 50 operating years I rebuilt owner cash from common income, D&A, capex, working-capital and advance investment, and net borrowing. SBC stays in expense. Opening debt determines interest. I verified both the asset roll-forward and the reconciliation of operating capital to debt and equity. All five going concerns generate positive annual owner cash, so the assumed owner funding of shortfalls is unused. The Treasury’s December 18 ten-year nominal par yield of **0.0498** plus Damodaran’s December 1 trailing-12-month adjusted-payout premium of **0.0462** gives **`r = 0.0960`**. All annual cash and the terminal value are discounted with repeated decimal multiplication. [U.S. Treasury, December daily par curve, December 18 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_=&type=daily_treasury_yield_curve), [Aswath Damodaran, December 1 implied equity risk premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Independent PowerShell rebuild](./03-refute-recompute.ps1).
- **Fade and terminal reinvestment.** A through E end with growth of 3.27%, 4.30%, 3.05%, 2.95% and 2.54%, respectively, all within two percentage points of `g = 2.75%`. I held each case’s P7 consolidated margin, capex, D&A and working-capital ratios through P10 in the fade diagnostic. C and E lose some later margin recovery under that test. Terminal investment uses `(g/R) × P11 NOPAT`, or 21.15% of NOPAT in A/B/D/E and 28.65% in C. At the rate sensitivities C’s `R` moves with `r`. The no-new-borrowing sensitivity retains opening debt and sets net borrowing to zero throughout, including in the terminal year. [Independent PowerShell rebuild and sensitivities](./03-refute-recompute.ps1), [Schedule and terminal verification](./03-refute-verify.ps1).
- **Funding Failure.** The creditor-led P3 recovery uses $20bn revenue × 16.25% EBIT margin, less 24% tax and $0.52bn maintenance investment, for **$1.95bn** annual operating cash before financing. At 9.60% and zero growth, operating proceeds are $20.313bn. Adding $1.043bn of cash and other recoveries and deducting $28.072bn of financing debt, process costs and priority claims leaves **−$6.717bn** at resolution. That is **−$9.57 per share** discounted before the common equity floor and **$0.00** after it. Distress operating proceeds and the incremental priority claims remain estimates. [Fiserv Q3 2026 Form 10-Q, Notes 1, 8, 10 and 17](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

| ID | P5 revenue vs. research | P10 revenue vs. research | P7 → P10 operating margin |
|---|---:|---:|---:|
| A | 25.26 vs. 25.00 | 30.41 vs. 31.00 | 30.87% → 30.14% |
| B | 28.40 vs. 29.00 | 37.64 vs. 40.00 | 32.46% → 31.54% |
| C | 20.69 vs. 21.50 | 23.73 vs. 25.00 | 24.85% → 25.40% |
| D | 22.18 vs. 22.00 | 25.92 vs. 25.50 | 28.29% → 28.20% |
| E | 22.57 vs. 22.00 | 25.57 vs. 26.00 | 25.88% → 27.02% |

The largest size gap is B’s P10 revenue, 5.9% below research. It comes from the continuing Financial perimeter and the modeled moderation of merchant adoption and retained yields. No gap triggers the 25% size rule.

### Outside evidence and consensus

For factual reconciliation I ranked issuer filings and executed contracts first. I ranked original outside analysis next, including Aephel’s credit note, and distinguished it from sell-side targets relayed by an aggregator, where the underlying reports were unavailable. Aggregated forecasts are suitable for the consensus comparison, with blogs and automated summaries given the least weight.

- **F8, S&P Global via Simply Wall St.** The December 18 series gives FY2026–28 revenue of $19.50bn, $20.20bn and $20.90bn and earnings of −$3.80bn, $2.80bn and $3.10bn. The forward revenue figures appear to use adjusted sales given their relationship to filed and guided FY2026 sales. The earnings series appears to incorporate the GAAP impairment in FY2026. The provider does not disclose the future earnings adjustments and denominator behind its published EPS. The comparison below therefore uses inferred GAAP common earnings and computes EPS on the run’s fixed share count. [Simply Wall St, Fiserv Future Growth, annual forecast and raw data](https://simplywall.st/stocks/us/diversified-financials/nasdaq-fisv/fiserv/future), [Fiserv Q3 2026 Form 10-Q, consolidated income statement](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).
- **F9, MarketScreener.** The quarterly table still shows a positive **$592.2m** estimate for Q3 against a filed **$5.941bn common loss**. Its positive FY2026 net-income estimate also cannot be reconciled to the GAAP consensus series from the published fields. The filing settles the actual. The estimate would need a same-basis reconciliation before it could enter the bridge. [MarketScreener, quarterly income statement and annual forecasts](https://ca.marketscreener.com/quote/stock/FISERV-INC-4873/finances/), [Fiserv Q3 2026 Form 10-Q, consolidated income statement](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).
- **F10, BMO and Morgan Stanley via Stock Analysis.** The December 18 target revisions were **$58** and **$59**, respectively. They are 12-month targets. The public records omit underlying owner cash flows, discount rates, long-run assumptions and target share counts. The gap to this run’s lifetime value cannot be attributed to a particular DCF driver. [Stock Analysis, Fiserv Forecast, Latest Forecasts, December 18 rows](https://stockanalysis.com/stocks/fisv/forecast/).
- **F11, Aephel.** Its November 30 credit analysis reports about **$27bn** of debt and **5.8×** interest coverage. The filed $27.063bn is the gross debt figure. The model’s $26.422bn nets out settlement-related lines for its equity cash-flow calculation. Aephel’s coverage is on a different or undisclosed earnings basis. For comparison, nine-month EBIT after removing the filed impairment and disposal gains is $2.700bn, or 2.57× filed net interest of $1.050bn. Adding filed D&A gives 5.00×. The original outside note considers execution risk on Elevate and the margin for refinancing, both present in the corrected cases. [Aephel, Fiserv credit deep dive, §§5–7 and 12](https://www.aephel.com/research/corporate-credit/fiserv-inc), [Fiserv Q3 2026 Form 10-Q, income statement, Note 10 and cash-flow statement](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

To align consensus dates, I subtracted filed nine-month adjusted-basis sales of **$14.490bn** and the **−$4.743bn** filed common loss from the FY2026 forecast, implying Q4 sales of **$5.010bn** and common income of **$0.943bn**. For FY2027 and FY2028, I used the inferred Q4 share of 2026 sales and a one-quarter allocation of annual income because the same series did not publish those quarters. Each December 19 period takes 12/92 of the prior Q4 and excludes 12/92 of the current Q4. I added the modeled Corporate and Other gross-up of **$1.418bn/$1.454bn** to approximate the model’s reported-sales basis. Under that bridge the pass-through has zero net income. The 2026 impairment is already in the nine-month actual removed from the FY2026 estimate. The consensus provider does not disclose forward affiliate income, other nonoperating items, or its normalization details, so the earnings gap remaining after scale cannot be split reliably between basis and margin. [Simply Wall St, annual forecasts](https://simplywall.st/stocks/us/diversified-financials/nasdaq-fisv/fiserv/future), [Fiserv Q3 2026 Form 10-Q, income statement and Note 3](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm), [Consensus bridge](./03-refute-consensus.ps1).

## Corrections and changed schedules

The stages moved the exact weighted value from **$99.14527** to **$98.99769** after timing, **$97.04636** after the continuing-perimeter correction, and **$94.75391** after the probability change. The covenant and display corrections affect the stated checks. All five revised operating schedules were rebuilt from their drivers and checked again against their final values.

Amounts below are USD billions. M/F/C is Merchant, Financial and Corporate and Other revenue. WC/other is working-capital and net advance investment. Capital/debt is closing operating capital and financing debt. A negative borrowing figure is a repayment.

| ID | P | M/F/C | Revenue | EBIT | Interest/tax | Common NI | D&A/capex | WC/other | Net borrow | Owner cash | Capital/debt |
|---|---:|---|---:|---:|---|---:|---|---|---:|---:|---|
| A | 1 | 10.59/9.40/1.42 | 21.41 | 4.26 | 1.35/0.60 | 2.30 | 3.09/2.36 | 0.10/−0.02 | −0.38 | 2.59 | 45.61/26.04 |
| A | 2 | 11.06/9.78/1.45 | 22.29 | 4.91 | 1.37/0.75 | 2.79 | 3.02/2.54 | 0.09/−0.01 | −0.23 | 2.96 | 45.22/25.82 |
| A | 3 | 10.18/9.74/1.47 | 21.39 | 4.59 | 1.38/0.69 | 2.51 | 2.75/2.33 | −0.03/−0.08 | −0.31 | 2.74 | 44.68/25.51 |
| A | 4 | 10.96/10.24/1.51 | 22.71 | 5.48 | 1.36/0.93 | 3.18 | 2.68/2.54 | 0.10/0.03 | 0.00 | 3.18 | 44.68/25.51 |
| A | 5 | 12.65/11.05/1.57 | 25.26 | 7.05 | 1.36/1.32 | 4.35 | 2.70/2.91 | 0.20/0.08 | 0.28 | 4.14 | 45.17/25.79 |
| A | 6 | 13.27/11.50/1.60 | 26.38 | 7.78 | 1.37/1.52 | 4.89 | 2.61/3.11 | 0.11/0.03 | 0.37 | 4.61 | 45.81/26.16 |
| A | 7 | 13.83/11.95/1.64 | 27.42 | 8.46 | 1.37/1.70 | 5.38 | 2.54/3.32 | 0.10/0.02 | 0.52 | 4.99 | 46.72/26.67 |
| A | 8 | 14.38/12.38/1.69 | 28.45 | 8.75 | 1.40/1.76 | 5.57 | 2.56/3.49 | 0.08/0.03 | 0.59 | 5.13 | 47.75/27.26 |
| A | 9 | 14.92/12.80/1.73 | 29.45 | 8.98 | 1.43/1.81 | 5.72 | 2.61/3.66 | 0.07/0.03 | 0.66 | 5.23 | 48.91/27.92 |
| A | 10 | 15.43/13.21/1.77 | 30.41 | 9.17 | 1.47/1.85 | 5.84 | 2.67/3.83 | 0.07/0.03 | 0.72 | 5.30 | 50.16/28.64 |
| B | 1 | 10.76/9.42/1.42 | 21.60 | 4.28 | 1.35/0.60 | 2.32 | 3.12/2.53 | 0.14/−0.01 | −0.27 | 2.52 | 45.81/26.15 |
| B | 2 | 11.65/9.91/1.45 | 23.02 | 5.00 | 1.36/0.77 | 2.86 | 3.14/2.85 | 0.21/0.03 | −0.02 | 2.88 | 45.76/26.13 |
| B | 3 | 11.25/9.98/1.47 | 22.70 | 4.93 | 1.38/0.77 | 2.77 | 2.94/2.75 | 0.04/−0.06 | −0.12 | 2.86 | 45.55/26.01 |
| B | 4 | 12.68/10.60/1.51 | 24.79 | 6.14 | 1.38/1.08 | 3.67 | 2.96/3.09 | 0.18/0.07 | 0.22 | 3.50 | 45.93/26.23 |
| B | 5 | 15.28/11.56/1.57 | 28.40 | 8.20 | 1.39/1.59 | 5.21 | 3.10/3.64 | 0.31/0.14 | 0.56 | 4.78 | 46.92/26.79 |
| B | 6 | 16.69/12.17/1.60 | 30.46 | 9.38 | 1.41/1.89 | 6.06 | 3.07/3.93 | 0.20/0.08 | 0.65 | 5.58 | 48.05/27.44 |
| B | 7 | 18.04/12.77/1.64 | 32.45 | 10.53 | 1.43/2.19 | 6.91 | 3.06/4.22 | 0.19/0.08 | 0.81 | 6.30 | 49.48/28.25 |
| B | 8 | 19.32/13.33/1.69 | 34.34 | 11.08 | 1.47/2.31 | 7.29 | 3.15/4.51 | 0.15/0.07 | 0.90 | 6.62 | 51.06/29.15 |
| B | 9 | 20.49/13.86/1.73 | 36.08 | 11.53 | 1.52/2.40 | 7.59 | 3.25/4.79 | 0.13/0.07 | 0.99 | 6.85 | 52.79/30.14 |
| B | 10 | 21.52/14.35/1.77 | 37.64 | 11.87 | 1.57/2.47 | 7.82 | 3.36/5.04 | 0.11/0.06 | 1.06 | 7.02 | 54.65/31.21 |
| C | 1 | 10.55/9.23/1.42 | 21.19 | 4.10 | 1.37/0.55 | 2.16 | 3.08/2.39 | 0.13/−0.04 | −0.34 | 2.42 | 45.68/26.08 |
| C | 2 | 10.95/8.58/1.45 | 20.99 | 3.82 | 1.43/0.47 | 1.91 | 2.96/2.52 | 0.07/−0.02 | −0.22 | 2.07 | 45.28/25.86 |
| C | 3 | 10.02/7.34/1.47 | 18.83 | 2.76 | 1.50/0.22 | 1.03 | 2.63/2.22 | −0.10/−0.10 | −0.34 | 1.29 | 44.69/25.51 |
| C | 4 | 10.74/6.83/1.51 | 19.08 | 3.22 | 1.49/0.35 | 1.37 | 2.46/2.29 | 0.00/0.03 | −0.08 | 1.43 | 44.55/25.43 |
| C | 5 | 12.38/6.74/1.57 | 20.69 | 4.28 | 1.50/0.63 | 2.14 | 2.42/2.52 | 0.13/0.08 | 0.18 | 2.01 | 44.85/25.61 |
| C | 6 | 12.97/6.59/1.60 | 21.16 | 4.84 | 1.49/0.78 | 2.56 | 2.25/2.61 | 0.02/0.03 | 0.24 | 2.38 | 45.27/25.85 |
| C | 7 | 13.51/6.58/1.64 | 21.74 | 5.40 | 1.49/0.94 | 2.97 | 2.13/2.72 | 0.03/0.03 | 0.37 | 2.69 | 45.91/26.21 |
| C | 8 | 14.04/6.63/1.69 | 22.36 | 5.63 | 1.50/0.99 | 3.12 | 2.10/2.86 | 0.03/0.03 | 0.47 | 2.77 | 46.73/26.68 |
| C | 9 | 14.55/6.74/1.73 | 23.02 | 5.83 | 1.53/1.03 | 3.26 | 2.10/3.02 | 0.04/0.03 | 0.56 | 2.84 | 47.71/27.24 |
| C | 10 | 15.05/6.91/1.77 | 23.73 | 6.03 | 1.55/1.07 | 3.39 | 2.12/3.18 | 0.04/0.03 | 0.64 | 2.91 | 48.83/27.88 |
| D | 1 | 10.18/9.40/1.42 | 21.00 | 4.02 | 1.37/0.54 | 2.11 | 3.07/2.37 | 0.09/−0.07 | −0.39 | 2.40 | 45.60/26.04 |
| D | 2 | 9.89/9.73/1.45 | 21.07 | 4.02 | 1.41/0.53 | 2.08 | 2.96/2.49 | 0.05/−0.07 | −0.28 | 2.29 | 45.11/25.76 |
| D | 3 | 8.49/9.64/1.47 | 19.59 | 3.42 | 1.47/0.39 | 1.56 | 2.65/2.21 | −0.05/−0.12 | −0.35 | 1.82 | 44.50/25.41 |
| D | 4 | 8.70/10.08/1.51 | 20.29 | 4.14 | 1.46/0.58 | 2.09 | 2.52/2.33 | 0.02/0.00 | −0.09 | 2.16 | 44.34/25.32 |
| D | 5 | 9.78/10.84/1.57 | 22.18 | 5.41 | 1.47/0.91 | 3.03 | 2.49/2.60 | 0.12/0.04 | 0.15 | 2.91 | 44.60/25.47 |
| D | 6 | 10.08/11.25/1.60 | 22.93 | 6.07 | 1.46/1.09 | 3.52 | 2.36/2.74 | 0.05/0.01 | 0.26 | 3.33 | 45.05/25.72 |
| D | 7 | 10.38/11.65/1.64 | 23.68 | 6.70 | 1.45/1.26 | 3.98 | 2.26/2.89 | 0.05/0.01 | 0.40 | 3.68 | 45.74/26.12 |
| D | 8 | 10.68/12.05/1.69 | 24.42 | 6.94 | 1.47/1.31 | 4.14 | 2.26/3.03 | 0.06/0.02 | 0.49 | 3.78 | 46.59/26.60 |
| D | 9 | 10.99/12.45/1.73 | 25.17 | 7.14 | 1.49/1.35 | 4.28 | 2.28/3.17 | 0.06/0.02 | 0.56 | 3.86 | 47.57/27.16 |
| D | 10 | 11.30/12.84/1.77 | 25.92 | 7.31 | 1.52/1.39 | 4.39 | 2.32/3.32 | 0.06/0.02 | 0.62 | 3.93 | 48.65/27.78 |
| E | 1 | 10.48/9.33/1.42 | 21.23 | 4.07 | 1.37/0.55 | 2.14 | 3.09/2.44 | 0.13/−0.06 | −0.33 | 2.39 | 45.70/26.09 |
| E | 2 | 10.69/9.48/1.45 | 21.62 | 4.14 | 1.41/0.56 | 2.17 | 3.00/2.62 | 0.10/−0.06 | −0.20 | 2.32 | 45.34/25.89 |
| E | 3 | 9.50/9.16/1.47 | 20.13 | 3.34 | 1.45/0.37 | 1.51 | 2.74/2.38 | −0.07/−0.12 | −0.32 | 1.74 | 44.79/25.57 |
| E | 4 | 9.91/9.37/1.51 | 20.79 | 3.93 | 1.44/0.54 | 1.94 | 2.62/2.49 | 0.04/−0.01 | −0.05 | 1.98 | 44.70/25.52 |
| E | 5 | 11.15/9.85/1.57 | 22.57 | 5.06 | 1.45/0.82 | 2.77 | 2.59/2.75 | 0.14/0.02 | 0.18 | 2.63 | 45.02/25.70 |
| E | 6 | 11.47/10.06/1.60 | 23.14 | 5.61 | 1.45/0.98 | 3.18 | 2.45/2.86 | 0.04/0.00 | 0.25 | 2.99 | 45.46/25.96 |
| E | 7 | 11.77/10.31/1.64 | 23.72 | 6.14 | 1.44/1.13 | 3.56 | 2.35/2.96 | 0.04/0.00 | 0.37 | 3.28 | 46.11/26.33 |
| E | 8 | 12.06/10.57/1.69 | 24.32 | 6.41 | 1.46/1.19 | 3.76 | 2.32/3.07 | 0.04/0.01 | 0.46 | 3.41 | 46.92/26.79 |
| E | 9 | 12.35/10.86/1.73 | 24.94 | 6.67 | 1.48/1.25 | 3.93 | 2.30/3.18 | 0.05/0.01 | 0.53 | 3.53 | 47.86/27.33 |
| E | 10 | 12.63/11.17/1.77 | 25.57 | 6.91 | 1.50/1.30 | 4.10 | 2.31/3.30 | 0.05/0.01 | 0.60 | 3.65 | 48.90/27.92 |

Terminal values add $1.231bn of excess assets to each going-concern equity value. The base values are positive before the equity floor.

| ID | P11 NOPAT | P11 net investment | P11 common NI | P11 owner cash | PV of P1–10 cash | PV of terminal value | Value/share |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 7.159 | 1.514 | 6.003 | 5.353 | 23.878 | 31.249 | $105.71 |
| B | 9.270 | 1.961 | 8.021 | 7.180 | 27.837 | 41.912 | $133.13 |
| C | 4.706 | 1.348 | 3.489 | 2.910 | 13.696 | 16.987 | $59.86 |
| D | 5.708 | 1.207 | 4.515 | 3.997 | 17.747 | 23.330 | $79.35 |
| E | 5.396 | 1.141 | 4.218 | 3.729 | 16.565 | 21.765 | $74.20 |

## Futures

| Angle | Story set in December 2036 | Strongest evidence today | Outcome that covers it |
|---|---|---|---|
| Trend | Clover keeps adding merchants as wholesale portfolios and legacy bank licenses run off. Fiserv becomes a slower-growth incumbent, and payment activity rises faster than the fees it keeps. | Fiserv’s November small-business sample showed sales +1.6% and transactions −1.7%. Its Q3 filing separately reported pressure on banking and wholesale processing. [Fiserv November Small Business Index, December 4](https://fiserv.gcs-web.com/news-releases/news-release-details/small-business-sales-extend-growth-streak-november-higher), [Fiserv Q3 Form 10-Q, segment MD&A](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm). | A |
| Downside | A prolonged settlement or core outage prompts customer departures. Funding counterparties demand collateral while payments fall due. Creditors take control. | September settlement obligations were $16.339bn with matching settlement assets, and remaining revolving availability was $4.3bn. A lasting failure of collections and funding is the path to loss. The December 18 security initiative disclosed a program, with no identified outage or contingent loss. [Fiserv Q3 Form 10-Q, Note 1 and Liquidity](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm), [Fiserv December 18 security release](https://investors.fiserv.com/node/53336/pdf#page=1). | F |
| Attacker | A commerce platform owns checkout for valuable merchants and routes between acquirers, leaving Fiserv to compete on authorization and settlement fees. | Google’s protocol provides checkout interoperability, and Checkout.com has activated direct U.S. acquiring. Google’s current merchant-choice architecture limits the evidence for exclusive control. [Google UCP, merchant and provider design](https://developers.googleblog.com/en/under-the-hood-universal-commerce-protocol-ucp/), [Checkout.com direct acquiring](https://www.checkout.com/newsroom/checkout-com-goes-live-with-us-direct-acquiring-under-malpb-charter). | D, F5 |
| Break | A major bank takes merchant referrals and portfolios in-house at renewal. Direct distribution replaces some volume while a refinancing comes due. | Wells Fargo’s April 2025 nonrenewal is a realized example. The September debt schedule gives roughly $1.803bn of 2027 notes and $3.452bn of 2028 notes at filed carrying amounts. [Fiserv FY2025 Form 10-K, Note 8](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm), [Fiserv Q3 Form 10-Q, Note 10 debt table](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm). | D with funding, F if refinancing fails |
| Upside | Clover becomes the operating system for more merchant verticals and geographies. The same distribution sells working capital, cards and banking services, raising recurring revenue per merchant. | The December 16 joint announcement plans a Clover-branded credit card and expanded merchant and debit capabilities. The announcement supplies no contract economics or realized adoption. [American Express and Fiserv release, planned card and merchant capabilities](https://www.businesswire.com/news/home/20261215502112/en/American-Express-and-Fiserv-Expand-Global-Strategic-Partnership-to-Bring-Increased-Value-and-Payments-Capabilities-to-Businesses). | B |
| Other | Open bank interfaces create an integration business that offsets some ledger pricing pressure. A breakup or portfolio sale could separately change how much value shareholders retain. | FIS has launched a bank-owned embedded platform with pilots and previously carved out Worldpay. Fiserv discussed talks on noncore ownership, with no terms or group separation announced. Supervisory attention to core integration barriers is already in place. [FIS embedded-banking launch, September 3](https://www.fisglobal.com/about-us/media-room/press-release/2026/fis-launches-embedded-banking-platform), [FIS Worldpay sale closing](https://www.investor.fisglobal.com/news-releases/news-release-details/fis-completes-sale-majority-stake-worldpay-gtcr/), [Fiserv Q3 call, CFO portfolio remarks](https://www.fool.com/earnings/call-transcripts/2026/11/03/fiserv-fisv-q3-2026-earnings-call-transcript/), [Joint supervisory statement](https://www.occ.gov/news-issuances/news-releases/2026/nr-ia-2026-77b.pdf). | A/B if offsetting fees develop, C if core economics break, D/C for a reactive portfolio sale |

## Findings table

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | P2–P10 omitted the December 19 timing bridge and the P1 bridge mismatched cost slices. [Submitted DCF script](./02-model-dcf.ps1). | Confirmed, applied | −$0.15 |
| F2 | Assumption | The Q4 Financial estimate and FY2027 starting base overstated continuing sales after the disclosed disposals. [Fiserv Q3 10-Q, Note 4](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm), [November 3 CFO outlook](https://www.fool.com/earnings/call-transcripts/2026/11/03/fiserv-fisv-q3-2026-earnings-call-transcript/). | Confirmed, applied | −$1.95 |
| F3 | Assumption | The initial C rationale omitted the agencies’ move to consider exit terms, access and billing in supervisory allocation. [Joint statement, pp. 4–6](https://www.occ.gov/news-issuances/news-releases/2026/nr-ia-2026-77b.pdf#page=4), [Fed SR 26-7](https://www.federalreserve.gov/supervisionreg/srletters/SR2607.htm). | Partly confirmed, applied | −$2.29 |
| F4 | Calculation error | The submitted printed outcome values multiply to $99.1422 while the headline used hidden precision and printed $99.15. [Submitted outcome table](../02-model.md). | Confirmed, applied | −$0.01 to prior display only |
| F5 | Assumption | Processor-neutral checkout and competing direct-acquirer charter access require a separate outcome. [Google UCP](https://developers.googleblog.com/en/under-the-hood-universal-commerce-protocol-ucp/), [Checkout.com launch](https://www.checkout.com/newsroom/checkout-com-goes-live-with-us-direct-acquiring-under-malpb-charter). | Rejected | $0.00 |
| F6 | Assumption | Fiserv’s 8.12% historical book return rules out any terminal return premium from the surviving workflow barriers. [Fiserv FY2025 10-K, statements](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm), [Jack Henry FY2026 10-K, statements and Note 2](https://www.sec.gov/Archives/edgar/data/779152/000077915226000067/jkhy-20260630.htm). | Rejected | $0.00 |
| F7 | Assumption | The covenant check used gross modeled debt as its numerator and omitted contractually specified adjustments. [Fiserv credit agreement, §§1.01 and 6.05](https://www.sec.gov/Archives/edgar/data/798354/000119312525179106/d12309dex41.htm). | Confirmed, applied | +$0.00 |
| F8 | Outside discrepancy | S&P Global via Simply Wall St, an aggregator, implies rebased common income $528m and $305m above A with an undisclosed reconciliation basis. [Future Growth, annual forecasts](https://simplywall.st/stocks/us/diversified-financials/nasdaq-fisv/fiserv/future). | Rejected for DCF inputs | $0.00 |
| F9 | Outside discrepancy | MarketScreener, an aggregator, retains a positive Q3 estimate for a quarter with a $5.941bn filed common loss. [MarketScreener quarterly table](https://ca.marketscreener.com/quote/stock/FISERV-INC-4873/finances/), [Fiserv Q3 10-Q, income statement](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm). | Rejected | $0.00 |
| F10 | Outside discrepancy | December 18 BMO and Morgan Stanley targets of $58 and $59, sell-side figures relayed by Stock Analysis, lack the inputs needed to bridge to lifetime owner cash. [Stock Analysis, latest forecasts](https://stockanalysis.com/stocks/fisv/forecast/). | Rejected | $0.00 |
| F11 | Outside discrepancy | Aephel, independent credit research, uses gross debt and reports 5.8× interest coverage on an undisclosed basis. [Aephel leverage and coverage](https://www.aephel.com/research/corporate-credit/fiserv-inc), [Fiserv Q3 10-Q, debt and income statement](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm). | Rejected as a DCF substitute | $0.00 |

## Workings

| Outcome | Modeled value | Independently recomputed on submitted drivers | Recomputed after corrections |
|---|---:|---:|---:|
| A Incumbent Repair | $108.04 | $108.04 | $105.71 |
| B Software Distribution | $135.72 | $135.72 | $133.13 |
| C Core Portability | $60.94 | $60.94 | $59.86 |
| D Channel Defection | $81.64 | $81.64 | $79.35 |
| E Rail Repricing | $75.94 | $75.94 | $74.20 |
| F Funding Failure | $0.00 | $0.00 | $0.00 |

## Consensus

Revenue and common net income are USD billions. EPS uses 533.147720m shares. The weighted model rows sum A–E’s probability-weighted contributions, covering 98% probability. F has no comparable normalized operating forecast. Conditional on survival, the model gives revenue, net income and EPS of **$21.349bn, $2.244bn and $4.21** in P1 and **$21.995bn, $2.499bn and $4.69** in P2.

| Period ending | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 Dec. 19, 2027 | Rebased consensus | 21.595 | 2.832 | $5.31 |
| P1 Dec. 19, 2027 | Weighted model, available paths | 20.922 | 2.199 | $4.12 |
| P1 Dec. 19, 2027 | A Incumbent Repair | 21.413 | 2.303 | $4.32 |
| P2 Dec. 19, 2028 | Rebased consensus | 22.330 | 3.090 | $5.80 |
| P2 Dec. 19, 2028 | Weighted model, available paths | 21.555 | 2.449 | $4.59 |
| P2 Dec. 19, 2028 | A Incumbent Repair | 22.294 | 2.785 | $5.22 |

## Gaps

Consensus minus A, USD millions. Scale is the revenue difference multiplied by A’s common net margin. The remaining two components are jointly measurable.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +528.443 | Full basis not computable. Identified net income effects 0.000. | +19.561 | Standalone margin not computable. Margin plus unidentified basis +508.882. |
| P2 | +304.804 | Full basis not computable. Identified net income effects 0.000. | +4.498 | Standalone margin not computable. Margin plus unidentified basis +300.306. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P7 |
|---|---:|---:|---:|---:|
| A | $124.65 | $91.63 | $95.69 | $107.99 |
| B | $158.28 | $114.50 | $118.99 | $136.58 |
| C | $69.19 | $52.70 | $51.26 | $59.19 |
| D | $93.46 | $68.88 | $71.71 | $79.94 |
| E | $87.33 | $64.46 | $66.83 | $71.97 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Incumbent Repair | 0.40 | $105.71 |
| B | Software Distribution | 0.20 | $133.13 |
| C | Core Portability | 0.20 | $59.86 |
| D | Channel Defection | 0.10 | $79.35 |
| E | Rail Repricing | 0.08 | $74.20 |
| F | Funding Failure | 0.02 | $0.00 |

**Weighted fair value $94.75 per share.** The probabilities sum to exactly 1.00. The printed prices and probabilities produce $94.7530 before rounding. The JSON parses and matches the six rows above.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.45 → 0.45 | $108.04 → $107.89 |
| F1 | B | 0.20 → 0.20 | $135.72 → $135.46 |
| F1 | C | 0.15 → 0.15 | $60.94 → $60.89 |
| F1 | D | 0.10 → 0.10 | $81.64 → $81.55 |
| F1 | E | 0.08 → 0.08 | $75.94 → $75.84 |
| F2 | A | 0.45 → 0.45 | $107.89 → $105.71 |
| F2 | B | 0.20 → 0.20 | $135.46 → $133.13 |
| F2 | C | 0.15 → 0.15 | $60.89 → $59.86 |
| F2 | D | 0.10 → 0.10 | $81.55 → $79.35 |
| F2 | E | 0.08 → 0.08 | $75.84 → $74.20 |
| F3 | A | 0.45 → 0.40 | $105.71 → $105.71 |
| F3 | C | 0.15 → 0.20 | $59.86 → $59.86 |

```json
[
  {"name": "Incumbent Repair", "probability": 0.40, "fair_value": 105.71},
  {"name": "Software Distribution", "probability": 0.20, "fair_value": 133.13},
  {"name": "Core Portability", "probability": 0.20, "fair_value": 59.86},
  {"name": "Channel Defection", "probability": 0.10, "fair_value": 79.35},
  {"name": "Rail Repricing", "probability": 0.08, "fair_value": 74.20},
  {"name": "Funding Failure", "probability": 0.02, "fair_value": 0.00}
]
```