# CrowdStrike Holdings | Refute | December 19, 2026

The corrected probability-weighted fair value is **$45.45 per Nasdaq CRWD Class A share**, down from **$46.65**. Counting capitalized stock compensation in economic capital spending accounts for **$1.13** of the decrease. The six operating outcomes and their probabilities still hold.

The valuation keeps \(r=9.60\%\), from the December 18 Treasury 10-year par yield of 4.98% and Damodaran’s December 1 adjusted-payout equity risk premium of 4.62%, and \(g=3.50\%\). Opening excess assets are $4.869688bn. The corrected share count is 1,063.883621m, and \(L\) is 43.944531%. Figures marked **S** are sourced, **D** are derived, and **J** are judgments. Sources were checked December 20, 2026, Central time. [U.S. Treasury, Daily Treasury Par Yield Curve, December 18 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202612&type=daily_treasury_yield_curve). [Aswath Damodaran, December 1 U.S. implied equity risk premium, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

## Evidence and working

I wrote the upside and downside premortem before opening new sources. I then rebuilt the ARR cohorts, cost lines, operating balance sheets, cash taxes, refinancing and equity waterfall in a separate PowerShell calculation. The rebuild uses reported opening balances and the operating assumptions from the prior model. It reproduces all six original values to less than \(10^{-8}\) dollars per share before applying corrections. I froze the independent findings before reading the outside investment views. [Premortem](/C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261220T034641Z-5464/workings/03-refute-futures-draft.md). [Independent findings](/C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261220T034641Z-5464/workings/03-refute-pre-outside.md). [Rebuild calculation](/C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261220T034641Z-5464/workings/03-refute-rebuild.ps1).

### Corrections applied

- **F1, operating leases.** The model passed single ratios through a function that expected a series. The lease liability ratios consequently fell to zero by P5. The corrected roll uses the specified 1.2% of sales for CrowdStrike and 3.7% for Zscaler, with right-of-use assets at 90% of the liability **J**. Both filings report continuing operating-lease balances **S**. [CrowdStrike October 2026 Form 10-Q, consolidated balance sheets and cash flows](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm). [Zscaler October 2026 Form 10-Q, consolidated balance sheets and cash flows](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000257/zs-20261031.htm).
- **F2, Zscaler financing hedge.** The $1.725bn principal carries a zero coupon. Swaps on $750m of the notes create floating-rate exposure and had $13.996m of recorded liabilities **S**. Remove the swap from closing operating liabilities, where the old model scaled it with ARR. Charge $4.695m in P2 interest **D/J**, using $13.996m × 209 days remaining at the assumed close ÷ 623 days remaining at the filed date. The swap’s payment terms and forward valuation at close are unavailable. The proxy is used once, through financing expense. [Zscaler October 2026 Form 10-Q, Notes 4, 8 and 10 and MD&A Interest Rate Risk](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000257/zs-20261031.htm).
- **F3, capitalized compensation.** CrowdStrike recorded $56.859m of capitalized pay separately from $1,024.712m of nine-month expensed SBC. Zscaler capitalized $10.5m in the October quarter and included $9.0m of previously capitalized pay amortization in $233.086m of SBC **S**. Use 5.55% of forecast CrowdStrike direct SBC and 4.50% of Zscaler’s forecast SBC base for economic capex **D/J**. Allocate the 3.86% Zscaler amortization component to D&A through the asset roll. Direct SBC remains expensed in each year. The corrected capex line includes this economic cost and the reported-history cash capex calibration. [CrowdStrike October 2026 Form 10-Q, cash-flow supplement and Notes 4 and 9](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm). [Zscaler October 2026 Form 10-Q, cash flows and Note 12, Stock-based Compensation Expense](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000257/zs-20261031.htm).
- **F4, CrowdStrike employee share purchases.** The signed agreement lists another 658,100 outstanding employee stock purchase rights as of November 19 **S**. Include those rights at gross share count under the existing dilution convention **J**. Reclassify the $54.981m of filed employee contributions, which settle into equity when the shares are purchased, out of operating liabilities. Those funds were already included in cash. This raises latest invested capital from $1.651716bn to $1.706697bn and moves \(L\) from 45.407322% to 43.944531% **D**. The exact purchases and refunds through December 19 are unavailable. [Merger agreement §§4.05 and 5.05, Capitalization and Measurement Date](https://www.sec.gov/Archives/edgar/data/1713683/000119312526471217/d115803d425.htm). [CrowdStrike October 2026 Form 10-Q, Note 9, Employee Stock Purchase Plan](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm).
- **F5, Zscaler option proceeds.** The gross merger share count already includes 55,000 target options exercisable and expected to vest. At the filed $229.29 weighted-average strike, their gross exercise-equivalent proceeds are $12.611m **D**. Section 2.04(b) adjusts both the count and strike on rollover. Credit the proceeds at the assumed close in the cases that include the shares, matching the CrowdStrike gross-option convention **J**. Actual timing and exercise remain conditional. Combined gross shares after F4 are 1,264.971242m, with 84.1034% attributable to original CrowdStrike holders **D**. [Zscaler October 2026 Form 10-Q, Note 12, Stock Options](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000257/zs-20261031.htm). [Merger agreement §2.04(b), Rollover Options](https://www.sec.gov/Archives/edgar/data/1713683/000119312526471217/d115803d425.htm).

### Forecast and valuation checks

**Period 1.** The October quarter’s $1.583419bn of revenue implies a $6.334bn annualized run rate **D**. P1 uses $0.767bn for 43 days of the January quarter at the $1.6411bn guidance midpoint, then $6.637bn for 322 days of FY28. The sum is $7.404bn. The 23% FY28 ARR growth assumption implies $1.544bn of standalone net adds **D/J**, versus at least $1.753bn implied by the CFO’s outlook **S/D**. Flex uptake and repeat expansions give the higher figure credibility. The gap remains a forecast judgment about how quickly commitments become deployed subscriptions and about expansion from a larger installed base. The October balance sheet, opening cash adjustment and assumed December 2027 merger cutoff still reconcile. [CrowdStrike October 2026 Form 10-Q, income statement and Note 10](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm). [CrowdStrike November 23 Form 8-K, Exhibit 99.1, guidance](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000035/crwd-20261123xex991.htm). [CrowdStrike November 23 Form 425, earnings call pp. 9–10](https://www.sec.gov/Archives/edgar/data/1535527/000110465926131045/tm2630454d4_425.htm).

**Size.** The rebuilt P5/P10 revenues and gaps to research are A $23.56bn/$40.86bn (+12.2%/+10.4%), B $26.29bn/$49.82bn (+5.2%/+3.8%), C $14.37bn/$23.82bn (+6.4%/+3.6%), D $18.13bn/$25.46bn (+20.8%/+15.7%) and E $11.38bn/$17.22bn (+3.5%/+1.3%) **D**. None crosses 25%. D has the largest gap because its Zscaler renewals hold up better than its Falcon sales. Its price concessions and weaker advance billing still distinguish it from A.

**Moat and margins.** The evidence supports the cost of replacing deployed Falcon workflows. It supports a weaker claim about the sale of a first seat or module. AWS supports multiple third-party guardrails and accepts existing provider licences. Microsoft’s suite prices and Palo Alto’s platform sales strategy make initial price and distribution advantages contestable. I retain M1 in A/B/C, conditional on successive customer cohorts continuing to build their workflows inside Falcon. CrowdStrike’s own FY26 after-tax operating ROIC was −113.6% on a thin positive average invested-capital base **D**. Check Point’s 16.47% normalized after-tax gross-capital return is a feasibility benchmark for the modeled 12.0%, with cash retained in the peer denominator. The benchmark measures a mature company’s return on existing capital. CrowdStrike’s incremental return after P20 remains unobserved. Setting \(R=r\) in A/B/C’s terminal and transition calculations would lower the weighted value by $1.20 **D**. D and E already earn \(R=r\) and still reach 16.15% and 15.90% operating margins **D**. [CrowdStrike FY26 Form 10-K, Items 7–8](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000010/crwd-20260131.htm). [Check Point FY25 Form 20-F, Item 18, operating income and balance sheets](https://www.sec.gov/Archives/edgar/data/1015922/000117891326001932/zk2634942.htm). [AWS, AgentCore third-party guardrails, December 1 announcement](https://aws.amazon.com/jp/about-aws/whats-new/2026/12/agentcore-policy-3-p-guardrails/). [Microsoft Defender pricing, Suite](https://www.microsoft.com/en-us/security/microsoft-defender-pricing). [Palo Alto October 2026 Form 10-Q, platformization risk factor](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm).

**Funding and terminal debt.** In A, P20 closing debt is $11.75bn, while $1.583bn of P21 borrowing would require opening debt of $45.24bn for debt to grow immediately at 3.5% **D**. An exact debt roll would grow operating cash and the incremental debt component at \(g\), with the residual interest component discounted as a level perpetuity. That alternative lowers weighted value by $0.99 **D**. I retain the prescribed Gordon formula using the first terminal year’s owner cash flow. The case-specific availability of incremental credit also remains unconfirmed. The no-new-borrowing column shows the exposure, particularly in D and E. [CrowdStrike October 2026 Form 10-Q, Note 6 and MD&A Liquidity](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm). [S&P Global Ratings, December 10 CrowdStrike rating action, rationale](https://www.spglobal.com/ratings/en/regulatory/article/-/view/sourceId/101723415).

**Outcome coverage.** A and B share the merger, but B requires a separate paid control budget for AI agents. D requires customers to move to competing suites. E requires a reliability event that forces migration even where switching is expensive. F requires cash depletion and creditor control, and C requires the merger to fail. The reviewed evidence supports these causes and provides no sufficient basis to move probability between them. The latest public deal communication I found was dated December 17, and the issuer filing indexes showed no material update after the valuation cutoff through this check. The Fiddler funding assumption still charges the full $400m as cash-equivalent consideration. CrowdStrike disclosed a stock portion subject to vesting without specifying its amount. [CrowdStrike SEC filing index, December 17–18 entries](https://ir.crowdstrike.com/results-filings/sec-filings). [Zscaler SEC filing index, December 17–18 entries](https://ir.zscaler.com/financial-information/sec-filings). [CrowdStrike, Fiddler acquisition announcement, Transaction Details](https://ir.crowdstrike.com/news-releases/news-release-details/crowdstrike-acquire-fiddler-deliver-agent-observability-ai-trust).

### Outside views

| Outside case | Alignment with this run | Primary-source test |
|---|---|---|
| **Morningstar, $184** | November 24 original and November 26 Australian publication. $170 standalone and $188 upon closing, with 75% weight on closing. The public note leaves the cash-flow treatment, explicit horizon, diluted count and rate undisclosed. | The filing confirms 28% revenue growth and $419m net new ARR. The agreement and customer webinar support the industrial fit. The note’s wide-moat rating and $170 standalone value require evidence beyond the disclosed ARR acceleration and platform adoption. [Morningstar, CrowdStrike Earnings, Key Metrics and Bottom Line](https://www.morningstar.com.au/stocks/crowdstrike-earnings-ai-induced-demand-drives-record-quarter-firm-announces-zscaler-deal). [CrowdStrike November 23 Form 8-K, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000035/crwd-20261123xex991.htm). |
| **FactorsToday, close cases of $218 bull, $87 base and $25 bear** | November 23 valuation basis. Ten years of operating cash after stock compensation and reinvestment, before debt service. Rates of 8.5%, 9.5% and 11.5%. The close denominator is 1,225.44m equivalents with $6.02bn excess net cash. This run uses a single equity rate and allocates cash to legacy owners from the assumed close. | The bull’s 35% mature after-compensation operating cash margin for both firms is the main hurdle. The filed operating margins and compensation burdens leave the transition to that level unproved. This run’s comparable terminal operating cash margin before funding is about 11.4% in A and 10.3% in B **D**. The source’s bear gets much of its low value from slower growth and a higher discount rate. The operating mechanisms fit D and E. [FactorsToday, Reproducible present-value cases](https://www.factorstoday.com/research/CRWD). [CrowdStrike October 2026 Form 10-Q, income statement and Note 9](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm). [Zscaler October 2026 Form 10-Q, income statement and Note 12](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000257/zs-20261031.htm). |
| **Rick Orford, $30 standalone bear and $54 base** | December 7–8. Five years through FY32, post-SBC cash flow, $4.6bn net cash and 1,030.6m basic shares. Bear discount is 10.5%, base 9.5%, with 2.5% terminal growth. The closest comparison is C at $33.35 over 20 years with $4.87bn opening excess assets and 1,063.884m diluted shares. | Filed equipment and software capex reduce TTM CFO of $2.284bn to $1.705bn. Expensed SBC reduces that to $0.385bn **D**, below the note’s roughly $0.48bn starting measure after SBC. The four-point annual growth deceleration in the author’s forecast still leaves FY32 growth at 16%. Starting perpetual growth there makes its result sensitive to the cutoff. [Rick Orford, CrowdStrike Trades at 34 Times Sales, Cash Flow Model and Balance Sheet](https://rickorford.com/crowdstrike-trades-at-34-times-sales-after-a-record-quarter-and-a-43-9-billion-zscaler-deal/). [CrowdStrike FY26 Form 10-K, cash flows](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000010/crwd-20260131.htm). [CrowdStrike October 2026 Form 10-Q, cash flows](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm). |
| **Short and share-cap arguments** | The December 8 public Burry excerpt discusses a sector rerating. CRWD-specific cash flows, denominator, rate and horizon are unavailable in that excerpt. The public December share-cap analysis raises a contractual issue rather than a DCF comparison. | The expected-award snapshot implies 201.088m new shares against a 206.119m cap **D**. Including all 5.495m ZS shares reserved for maximum note conversion adds 6.236m CRWD equivalents and takes potential issuance to 207.324m **D**. Cash substitution is plausible at the upper bound. The deal allows cash settlement, and Zscaler intends to settle principal in cash. The middle cases retain that settlement. [Michael Burry, Trading Post, December 8, public excerpt](https://michaeljburry.substack.com/p/trading-post-december-8-2026). [Public share-cap analysis, issuance discussion](https://www.reddit.com/r/ValueInvesting/comments/1y9gvnj/auditing_crowdstrikes_439b_allstock_buyout_of/). [Merger agreement §§2.02(e), 4.05 and 8.11](https://www.sec.gov/Archives/edgar/data/1713683/000119312526471217/d115803d425.htm). [Zscaler October 2026 Form 10-Q, Notes 10 and 12](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000257/zs-20261031.htm). |

### Corrected schedules

USD billions except percentages. Net income and owner cash in these schedules are for the modeled company. For merger cases, P1 includes the target opening operating balance and debt at the cutoff. Subsequent cash flows are allocated at 84.1034% to the original holders. The separate P1 closing cash adjustment to those holders is $2.189563bn. Economic capex includes the capitalized pay shown alongside direct SBC. Positive working-capital investment uses cash.

#### A. Contract Consolidation

| P | Sub / service / ZS / cross / AI | Sales | EBIT / margin | Interest / tax / NI | SBC / cap. pay | Capex / D&A | ΔWC / other | Invest. / borrow | Owner cash | Op. assets / liab. | Debt / equity |
|---:|---|---:|---|---|---|---|---|---|---:|---|---|
| 1 | 7.06/0.35/0/0/0 | 7.40 | −0.01/−0.1% | 0.02/0.08/−0.11 | 1.64/0.09 | 0.82/0.54 | −0.57/0.93 | 0.63/0.28 | −0.47 | 14.72/11.57 | 2.75/0.40 |
| 2 | 8.66/0.39/4.93/0.09/0 | 14.07 | 0.16/1.1% | 0.09/0.18/−0.11 | 2.92/0.15 | 1.58/1.05 | −1.21/0.95 | 0.28/0.12 | −0.26 | 17.03/13.61 | 2.87/0.55 |
| 3 | 10.42/0.44/5.80/0.26/0 | 16.92 | 1.19/7.1% | 0.17/0.22/0.81 | 3.21/0.17 | 1.86/1.29 | −1.69/1.16 | 0.05/0.02 | 0.78 | 19.86/16.38 | 2.90/0.58 |
| 4 | 12.39/0.50/6.75/0.49/0 | 20.13 | 2.32/11.5% | 0.17/0.26/1.89 | 3.47/0.18 | 2.16/1.55 | −1.90/1.40 | 0.10/0.05 | 1.83 | 23.08/19.51 | 2.94/0.64 |
| 5 | 14.56/0.56/7.76/0.68/0 | 23.56 | 3.61/15.3% | 0.18/0.49/2.94 | 3.64/0.19 | 2.46/1.85 | −2.05/1.66 | 0.22/0.10 | 2.82 | 26.66/22.86 | 3.04/0.76 |
| 6 | 16.88/0.63/8.81/0.78/0 | 27.09 | 4.57/16.9% | 0.18/1.05/3.33 | 4.01/0.21 | 2.77/2.18 | −2.00/1.88 | 0.47/0.21 | 3.07 | 30.46/26.19 | 3.25/1.03 |
| 7 | 19.24/0.69/9.89/0.85/0 | 30.67 | 5.60/18.3% | 0.19/1.30/4.11 | 4.33/0.23 | 3.06/2.53 | −2.00/2.11 | 0.64/0.28 | 3.75 | 34.44/29.53 | 3.53/1.38 |
| 8 | 21.58/0.75/10.95/0.91/0 | 34.19 | 6.72/19.7% | 0.21/1.56/4.95 | 4.59/0.24 | 3.34/2.90 | −1.94/2.31 | 0.81/0.35 | 4.49 | 38.50/32.78 | 3.88/1.83 |
| 9 | 23.85/0.80/11.98/0.96/0 | 37.59 | 7.91/21.0% | 0.23/1.84/5.83 | 4.79/0.25 | 3.58/3.27 | −1.85/2.50 | 0.96/0.42 | 5.29 | 42.57/35.89 | 4.30/2.37 |
| 10 | 26.04/0.85/12.97/1.00/0 | 40.86 | 9.17/22.4% | 0.26/2.14/6.77 | 4.93/0.26 | 3.80/3.65 | −1.76/2.68 | 1.08/0.47 | 6.17 | 46.61/38.85 | 4.78/2.98 |
| 11 | 28.21/0.91/13.96/1.07/0 | 44.15 | 10.08/22.8% | 0.29/2.35/7.44 | 5.19/0.27 | 4.06/4.04 | −1.82/2.81 | 1.00/0.44 | 6.88 | 50.66/41.90 | 5.22/3.54 |
| 12 | 30.45/0.96/14.97/1.14/0 | 47.52 | 11.07/23.3% | 0.31/2.58/8.18 | 5.43/0.29 | 4.32/4.43 | −1.86/2.94 | 0.97/0.43 | 7.63 | 54.74/45.01 | 5.64/4.08 |
| 13 | 32.72/1.02/16.00/1.21/0 | 50.94 | 12.14/23.8% | 0.34/2.83/8.97 | 5.66/0.30 | 4.58/4.81 | −1.88/3.07 | 0.95/0.42 | 8.44 | 58.84/48.16 | 6.06/4.62 |
| 14 | 35.02/1.07/17.04/1.27/0 | 54.40 | 13.28/24.4% | 0.36/3.10/9.82 | 5.87/0.31 | 4.83/5.20 | −1.89/3.19 | 0.94/0.41 | 9.29 | 62.95/51.34 | 6.47/5.14 |
| 15 | 37.32/1.13/18.08/1.34/0 | 57.87 | 14.48/25.0% | 0.39/3.38/10.71 | 6.05/0.32 | 5.08/5.58 | −1.88/3.32 | 0.93/0.41 | 10.19 | 67.04/54.50 | 6.88/5.66 |
| 16 | 39.60/1.18/19.12/1.41/0 | 61.31 | 14.97/24.4% | 0.41/3.49/11.06 | 6.41/0.34 | 5.38/5.99 | −1.95/3.49 | 0.93/0.41 | 10.54 | 71.23/57.75 | 7.29/6.18 |
| 17 | 41.85/1.23/20.15/1.48/0 | 64.71 | 15.40/23.8% | 0.44/3.59/11.37 | 6.77/0.36 | 5.68/6.40 | −1.92/4.25 | 1.61/0.71 | 10.47 | 76.04/60.95 | 8.00/7.09 |
| 18 | 44.03/1.28/21.17/1.54/0 | 68.02 | 15.66/23.0% | 0.48/3.64/11.54 | 7.12/0.38 | 5.97/6.91 | −1.88/5.04 | 2.23/0.98 | 10.29 | 81.39/64.07 | 8.98/8.33 |
| 19 | 46.13/1.33/22.15/1.60/0 | 71.21 | 15.77/22.1% | 0.54/3.65/11.57 | 7.45/0.39 | 6.25/7.51 | −1.81/5.91 | 2.84/1.25 | 9.98 | 87.23/67.09 | 10.22/9.92 |
| 20 | 48.12/1.38/23.10/1.66/0 | 74.26 | 15.70/21.1% | 0.61/3.62/11.47 | 7.77/0.41 | 6.52/8.20 | −1.72/6.89 | 3.48/1.53 | 9.52 | 93.59/69.96 | 11.75/11.88 |

#### B. Agent Security Budget

| P | Sub / service / ZS / cross / AI | Sales | EBIT / margin | Interest / tax / NI | SBC / cap. pay | Capex / D&A | ΔWC / other | Invest. / borrow | Owner cash | Op. assets / liab. | Debt / equity |
|---:|---|---:|---|---|---|---|---|---|---:|---|---|
| 1 | 7.06/0.35/0/0/0 | 7.40 | −0.01/−0.1% | 0.02/0.08/−0.11 | 1.64/0.09 | 0.82/0.54 | −0.57/0.93 | 0.63/0.28 | −0.47 | 14.72/11.57 | 2.75/0.40 |
| 2 | 8.67/0.39/4.94/0.10/0.10 | 14.20 | 0.16/1.1% | 0.09/0.18/−0.11 | 2.95/0.15 | 1.61/1.05 | −1.25/0.96 | 0.27/0.12 | −0.26 | 17.13/13.71 | 2.87/0.55 |
| 3 | 10.47/0.44/5.84/0.28/0.46 | 17.49 | 1.27/7.3% | 0.17/0.22/0.88 | 3.32/0.17 | 1.97/1.31 | −1.84/1.21 | 0.03/0.01 | 0.86 | 20.26/16.81 | 2.88/0.56 |
| 4 | 12.52/0.50/6.81/0.51/1.17 | 21.51 | 2.55/11.9% | 0.17/0.27/2.11 | 3.70/0.20 | 2.40/1.61 | −2.19/1.52 | 0.12/0.05 | 2.04 | 24.11/20.55 | 2.94/0.63 |
| 5 | 14.81/0.57/7.86/0.72/2.34 | 26.29 | 4.14/15.7% | 0.18/0.66/3.30 | 4.07/0.22 | 2.92/1.99 | −2.52/1.88 | 0.30/0.13 | 3.13 | 28.77/24.91 | 3.07/0.80 |
| 6 | 17.28/0.63/8.97/0.85/3.25 | 30.98 | 5.27/17.0% | 0.18/1.22/3.87 | 4.64/0.25 | 3.39/2.42 | −2.42/2.19 | 0.73/0.32 | 3.46 | 33.71/29.12 | 3.39/1.20 |
| 7 | 19.83/0.70/10.13/0.95/4.29 | 35.89 | 6.49/18.1% | 0.20/1.51/4.78 | 5.20/0.28 | 3.86/2.90 | −2.49/2.50 | 0.97/0.43 | 4.24 | 39.04/33.48 | 3.81/1.75 |
| 8 | 22.38/0.76/11.28/1.01/5.33 | 40.76 | 7.78/19.1% | 0.23/1.81/5.74 | 5.70/0.30 | 4.30/3.41 | −2.44/2.80 | 1.25/0.55 | 5.03 | 44.56/37.75 | 4.36/2.45 |
| 9 | 24.83/0.82/12.41/1.07/6.24 | 45.36 | 9.09/20.0% | 0.26/2.12/6.71 | 6.11/0.32 | 4.70/3.94 | −2.30/3.06 | 1.52/0.67 | 5.86 | 50.10/41.77 | 5.03/3.30 |
| 10 | 27.16/0.87/13.50/1.13/7.15 | 49.82 | 10.46/21.0% | 0.30/2.44/7.72 | 6.46/0.34 | 5.06/4.48 | −2.18/3.30 | 1.70/0.75 | 6.77 | 55.64/45.61 | 5.78/4.25 |
| 11 | 29.49/0.93/14.58/1.21/7.87 | 54.07 | 11.45/21.2% | 0.35/2.67/8.44 | 6.84/0.36 | 5.44/5.04 | −2.18/3.46 | 1.68/0.74 | 7.50 | 61.10/49.39 | 6.51/5.19 |
| 12 | 31.87/0.99/15.68/1.28/8.61 | 58.44 | 12.55/21.5% | 0.39/2.92/9.24 | 7.20/0.38 | 5.82/5.60 | −2.23/3.63 | 1.62/0.71 | 8.33 | 66.59/53.26 | 7.23/6.10 |
| 13 | 34.30/1.04/16.81/1.36/9.37 | 62.88 | 13.74/21.9% | 0.43/3.19/10.12 | 7.55/0.40 | 6.21/6.15 | −2.26/3.79 | 1.59/0.70 | 9.22 | 72.10/57.18 | 7.93/6.99 |
| 14 | 36.75/1.10/17.94/1.44/10.13 | 67.36 | 15.02/22.3% | 0.48/3.49/11.05 | 7.87/0.42 | 6.59/6.70 | −2.27/3.96 | 1.58/0.69 | 10.17 | 77.63/61.13 | 8.62/7.88 |
| 15 | 39.20/1.16/19.08/1.52/10.89 | 71.85 | 16.36/22.8% | 0.52/3.80/12.04 | 8.16/0.43 | 6.96/7.24 | −2.26/4.12 | 1.57/0.69 | 11.16 | 83.13/65.06 | 9.31/8.76 |
| 16 | 41.64/1.21/20.22/1.59/11.64 | 76.30 | 16.92/22.2% | 0.56/3.93/12.43 | 8.67/0.46 | 7.39/7.82 | −2.32/4.34 | 1.58/0.70 | 11.55 | 88.73/69.07 | 10.01/9.65 |
| 17 | 44.03/1.26/21.33/1.67/12.36 | 80.66 | 17.40/21.6% | 0.60/4.03/12.76 | 9.16/0.49 | 7.81/8.40 | −2.28/5.08 | 2.21/0.97 | 11.52 | 94.88/73.01 | 10.98/10.89 |
| 18 | 46.35/1.32/22.43/1.74/13.05 | 84.88 | 17.70/20.9% | 0.66/4.09/12.95 | 9.64/0.51 | 8.22/9.07 | −2.21/5.85 | 2.79/1.23 | 11.39 | 101.48/76.83 | 12.20/12.45 |
| 19 | 48.57/1.37/23.48/1.81/13.69 | 88.93 | 17.84/20.1% | 0.73/4.11/13.00 | 10.10/0.54 | 8.61/9.82 | −2.12/6.68 | 3.35/1.47 | 11.12 | 108.49/80.48 | 13.68/14.33 |
| 20 | 50.67/1.41/24.49/1.88/14.28 | 92.74 | 17.79/19.2% | 0.82/4.07/12.90 | 10.53/0.56 | 8.98/10.64 | −2.01/7.61 | 3.94/1.73 | 10.69 | 115.89/83.94 | 15.41/16.54 |

#### C. Merger Abandoned

| P | Sub / service | Sales | EBIT / margin | Interest / tax / NI | SBC / cap. pay | Capex / D&A | ΔWC / other | Invest. / borrow | Owner cash | Op. assets / liab. | Debt / equity |
|---:|---|---:|---|---|---|---|---|---|---:|---|---|
| 1 | 7.06/0.35 | 7.40 | −0.13/−1.8% | 0.02/0.08/−0.23 | 1.64/0.09 | 0.82/0.54 | −0.57/0.93 | 0.63/0.28 | −0.59 | 9.96/7.57 | 1.03/1.36 |
| 2 | 8.60/0.39 | 8.99 | 0.09/1.0% | 0.04/0.10/−0.05 | 1.85/0.10 | 0.97/0.71 | −0.94/0.64 | −0.04/−0.02 | −0.03 | 11.50/9.15 | 1.01/1.34 |
| 3 | 10.20/0.44 | 10.64 | 0.62/5.8% | 0.06/0.12/0.44 | 2.02/0.11 | 1.12/0.85 | −0.97/0.76 | 0.06/0.03 | 0.41 | 13.20/10.78 | 1.04/1.38 |
| 4 | 11.95/0.50 | 12.45 | 1.11/8.9% | 0.06/0.14/0.91 | 2.16/0.12 | 1.28/1.00 | −1.05/0.89 | 0.12/0.05 | 0.85 | 15.09/12.55 | 1.09/1.45 |
| 5 | 13.82/0.55 | 14.37 | 1.73/12.1% | 0.07/0.16/1.51 | 2.26/0.13 | 1.45/1.17 | −1.11/1.02 | 0.19/0.08 | 1.40 | 17.16/14.43 | 1.18/1.55 |
| 6 | 15.74/0.61 | 16.34 | 2.22/13.6% | 0.07/0.25/1.91 | 2.46/0.14 | 1.61/1.35 | −1.11/1.14 | 0.30/0.13 | 1.74 | 19.34/16.31 | 1.31/1.72 |
| 7 | 17.65/0.66 | 18.30 | 2.77/15.1% | 0.08/0.65/2.04 | 2.65/0.15 | 1.76/1.54 | −1.08/1.25 | 0.39/0.17 | 1.82 | 21.59/18.17 | 1.48/1.94 |
| 8 | 19.51/0.71 | 20.22 | 3.35/16.6% | 0.09/0.78/2.48 | 2.80/0.16 | 1.91/1.74 | −1.03/1.35 | 0.48/0.21 | 2.21 | 23.85/19.95 | 1.69/2.21 |
| 9 | 21.30/0.75 | 22.05 | 3.98/18.0% | 0.10/0.93/2.94 | 2.92/0.16 | 2.03/1.94 | −0.97/1.44 | 0.56/0.25 | 2.63 | 26.09/21.63 | 1.94/2.53 |
| 10 | 23.02/0.80 | 23.82 | 4.64/19.5% | 0.12/1.09/3.44 | 3.00/0.17 | 2.14/2.14 | −0.91/1.52 | 0.61/0.27 | 3.09 | 28.30/23.22 | 2.21/2.87 |
| 11 | 24.73/0.84 | 25.57 | 5.09/19.9% | 0.13/1.19/3.77 | 3.14/0.17 | 2.28/2.34 | −0.96/1.58 | 0.56/0.25 | 3.46 | 30.51/24.87 | 2.46/3.18 |
| 12 | 26.48/0.89 | 27.37 | 5.59/20.4% | 0.15/1.31/4.13 | 3.27/0.18 | 2.42/2.55 | −0.98/1.65 | 0.54/0.24 | 3.83 | 32.73/26.55 | 2.69/3.49 |
| 13 | 28.26/0.93 | 29.19 | 6.12/21.0% | 0.16/1.43/4.53 | 3.40/0.19 | 2.56/2.76 | −0.99/1.71 | 0.53/0.23 | 4.23 | 34.96/28.25 | 2.92/3.78 |
| 14 | 30.06/0.98 | 31.04 | 6.69/21.5% | 0.18/1.56/4.95 | 3.51/0.19 | 2.70/2.96 | −0.99/1.78 | 0.52/0.23 | 4.66 | 37.19/29.96 | 3.15/4.07 |
| 15 | 31.86/1.03 | 32.89 | 7.29/22.2% | 0.19/1.70/5.39 | 3.62/0.20 | 2.83/3.16 | −0.99/1.84 | 0.52/0.23 | 5.11 | 39.42/31.67 | 3.38/4.36 |
| 16 | 33.67/1.07 | 34.74 | 7.50/21.6% | 0.20/1.75/5.54 | 3.82/0.21 | 2.99/3.38 | −1.05/1.93 | 0.50/0.22 | 5.27 | 41.69/33.46 | 3.60/4.64 |
| 17 | 35.46/1.12 | 36.58 | 7.68/21.0% | 0.22/1.79/5.67 | 4.02/0.22 | 3.15/3.60 | −1.04/2.31 | 0.82/0.36 | 5.21 | 44.29/35.23 | 3.96/5.10 |
| 18 | 37.23/1.16 | 38.39 | 7.78/20.3% | 0.24/1.81/5.73 | 4.22/0.23 | 3.31/3.87 | −1.02/2.71 | 1.12/0.49 | 5.10 | 47.15/36.97 | 4.45/5.73 |
| 19 | 38.95/1.21 | 40.15 | 7.80/19.4% | 0.27/1.81/5.73 | 4.42/0.25 | 3.46/4.18 | −1.00/3.13 | 1.41/0.62 | 4.94 | 50.26/38.67 | 5.07/6.52 |
| 20 | 40.61/1.25 | 41.86 | 7.75/18.5% | 0.30/1.79/5.66 | 4.60/0.26 | 3.60/4.53 | −0.97/3.61 | 1.72/0.75 | 4.70 | 53.62/40.31 | 5.83/7.49 |

#### D. Suite Displacement

| P | Sub / service / ZS / cross | Sales | EBIT / margin | Interest / tax / NI | SBC / cap. pay | Capex / D&A | ΔWC / other | Invest. / borrow | Owner cash | Op. assets / liab. | Debt / equity |
|---:|---|---:|---|---|---|---|---|---|---:|---|---|
| 1 | 7.06/0.35/0/0 | 7.40 | −0.01/−0.1% | 0.02/0.08/−0.11 | 1.64/0.09 | 0.82/0.54 | −0.57/0.93 | 0.63/0.28 | −0.47 | 14.72/11.57 | 2.75/0.40 |
| 2 | 8.27/0.38/4.88/0.04 | 13.56 | −0.12/−0.9% | 0.09/0.17/−0.38 | 2.84/0.15 | 1.50/1.04 | −0.49/0.86 | 0.84/0.37 | −0.85 | 16.68/12.69 | 3.12/0.87 |
| 3 | 9.08/0.40/5.60/0.12 | 15.20 | 0.43/2.8% | 0.18/0.20/0.05 | 2.94/0.15 | 1.63/1.23 | −0.45/0.90 | 0.85/0.37 | −0.42 | 18.58/13.75 | 3.50/1.34 |
| 4 | 9.76/0.42/6.31/0.19 | 16.68 | 0.93/5.6% | 0.21/0.22/0.51 | 2.97/0.15 | 1.72/1.41 | −0.27/0.92 | 0.96/0.42 | −0.03 | 20.36/14.56 | 3.92/1.88 |
| 5 | 10.41/0.44/7.03/0.24 | 18.13 | 1.46/8.1% | 0.24/0.23/0.99 | 2.94/0.15 | 1.80/1.58 | −0.17/0.94 | 1.00/0.44 | 0.43 | 22.06/15.26 | 4.36/2.44 |
| 6 | 11.13/0.47/7.76/0.27 | 19.63 | 1.95/9.9% | 0.26/0.25/1.43 | 3.04/0.16 | 1.91/1.74 | −0.62/0.99 | 0.55/0.24 | 1.12 | 23.77/16.43 | 4.60/2.75 |
| 7 | 11.89/0.49/8.51/0.28 | 21.18 | 2.44/11.5% | 0.28/0.28/1.88 | 3.12/0.16 | 2.01/1.89 | −0.64/1.09 | 0.58/0.25 | 1.56 | 25.54/17.62 | 4.85/3.07 |
| 8 | 12.68/0.52/9.23/0.29 | 22.72 | 2.99/13.2% | 0.29/0.65/2.05 | 3.18/0.17 | 2.11/2.05 | −0.63/1.26 | 0.69/0.30 | 1.66 | 27.41/18.79 | 5.15/3.46 |
| 9 | 13.45/0.54/9.87/0.30 | 24.16 | 3.55/14.7% | 0.31/0.78/2.47 | 3.21/0.17 | 2.18/2.22 | −0.58/1.49 | 0.88/0.39 | 1.97 | 29.38/19.89 | 5.54/3.95 |
| 10 | 14.18/0.57/10.41/0.31 | 25.46 | 4.11/16.1% | 0.33/0.91/2.87 | 3.20/0.17 | 2.24/2.41 | −0.51/1.81 | 1.14/0.50 | 2.23 | 31.49/20.86 | 6.04/4.59 |

#### E. Reliability Rupture

| P | Sub / service / ZS / cross | Sales | EBIT / margin | Interest / tax / NI | SBC / cap. pay | Capex / D&A | ΔWC / other | Invest. / borrow | Owner cash | Op. assets / liab. | Debt / equity |
|---:|---|---:|---|---|---|---|---|---|---:|---|---|
| 1 | 7.06/0.35/0/0 | 7.40 | −0.01/−0.1% | 0.02/0.08/−0.11 | 1.64/0.09 | 0.82/0.54 | −0.57/0.93 | 0.63/0.28 | −0.47 | 14.72/11.57 | 2.75/0.40 |
| 2 | 7.53/0.38/4.71/0.03 | 12.65 | −0.64/−5.0% | 0.09/0.16/−0.89 | 2.65/0.14 | 1.41/1.03 | 0.16/0.75 | 1.29/0.57 | −1.61 | 16.12/11.68 | 3.32/1.12 |
| 3 | 6.54/0.34/4.92/0.02 | 11.83 | −0.43/−3.7% | 0.20/0.15/−0.78 | 2.29/0.12 | 1.28/1.17 | 0.95/0.53 | 1.60/0.70 | −1.68 | 16.42/10.38 | 4.02/2.02 |
| 4 | 5.74/0.34/4.96/0.04 | 11.08 | −0.06/−0.5% | 0.24/0.15/−0.44 | 1.97/0.10 | 1.16/1.24 | 0.84/0.38 | 1.15/0.50 | −1.09 | 16.41/9.22 | 4.53/2.66 |
| 5 | 5.84/0.36/5.10/0.08 | 11.38 | 0.47/4.1% | 0.27/0.15/0.05 | 1.84/0.10 | 1.15/1.28 | 0.31/0.39 | 0.57/0.25 | −0.27 | 16.78/9.02 | 4.78/2.98 |
| 6 | 6.46/0.39/5.45/0.12 | 12.42 | 0.92/7.4% | 0.29/0.16/0.46 | 1.94/0.10 | 1.23/1.32 | −0.41/0.50 | −0.01/0.00 | 0.47 | 17.56/9.82 | 4.77/2.97 |
| 7 | 7.25/0.43/5.96/0.16 | 13.80 | 1.44/10.5% | 0.29/0.18/0.97 | 2.06/0.11 | 1.33/1.38 | −0.54/0.71 | 0.12/0.05 | 0.91 | 18.73/10.86 | 4.82/3.04 |
| 8 | 8.04/0.46/6.50/0.18 | 15.18 | 1.94/12.8% | 0.29/0.20/1.45 | 2.17/0.11 | 1.43/1.48 | −0.53/0.92 | 0.34/0.15 | 1.26 | 20.11/11.90 | 4.97/3.23 |
| 9 | 8.73/0.48/6.95/0.19 | 16.36 | 2.38/14.5% | 0.30/0.22/1.86 | 2.24/0.12 | 1.50/1.59 | −0.44/1.09 | 0.56/0.25 | 1.54 | 21.53/12.77 | 5.22/3.54 |
| 10 | 9.24/0.50/7.28/0.20 | 17.22 | 2.74/15.9% | 0.31/0.58/1.84 | 2.25/0.12 | 1.54/1.72 | −0.31/1.25 | 0.76/0.33 | 1.42 | 22.91/13.39 | 5.55/3.97 |

#### F. Creditor Restructuring

P3 estate proceeds of $2.078598bn against $4.909875bn in claims leave a $2.831277bn shortfall **D/J**. F4 removes the prior recovery claim on the employee purchase contributions because the scenario assumes the opening rights settle before P3. The discounted unfloored value is **−$2.02 per share**. Common recovery is **$0.00**.

#### Terminal and present-value bridge

Terminal cash flows and terminal values are for the modeled company. The two present-value columns reflect the original holders’ share. Add $4.869688bn to their sum and divide by 1,063.883621m shares. All 80 operating balance sheets reconcile before rounding, with a maximum reconstruction difference of $0.000000000000302bn **D**.

| ID | Last period / growth | \(R\) / NOPAT reinvested | Terminal NOPAT | Terminal NI | Terminal investment | Terminal borrowing | Terminal owner cash | Terminal value | Explicit PV | Terminal PV |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | P20 / 4.28% | 12.00% / 29.17% | 12.353 | 11.817 | 3.603 | 1.583 | 9.797 | 160.612 | 32.493 | 21.596 |
| B | P20 / 4.29% | 12.00% / 29.17% | 13.996 | 13.293 | 4.082 | 1.794 | 11.005 | 180.404 | 35.746 | 24.258 |
| C | P20 / 4.25% | 12.00% / 29.17% | 6.095 | 5.830 | 1.778 | 0.781 | 4.833 | 79.233 | 17.948 | 12.668 |
| D | P10 / 5.39% | 9.60% / 36.46% | 3.235 | 2.959 | 1.179 | 0.518 | 2.298 | 37.675 | 4.300 | 12.670 |
| E | P10 / 5.30% | 9.60% / 36.46% | 2.154 | 1.900 | 0.785 | 0.345 | 1.460 | 23.938 | 0.773 | 8.050 |

## Futures

| Story | Assumption it breaks | Strongest evidence today, cited | Outcome that covers it or finding |
|---|---|---|---|
| Customers replace several bills at once and quickly adopt joint enforcement. | Most paid cross-sell follows a multiyear rollout. | The integration already works across separate agents. The common agent is still in development. [CrowdStrike December 17 Form 425, customer webinar 36:18–38:20](https://www.sec.gov/Archives/edgar/data/1535527/000110465926138010/tm2630454d24_425.htm). | A, upside within the same cause. |
| Independent agent-security spending becomes a budget line. | Ordinary endpoint and network growth explains most new sales. | AWS lets customers bring existing provider licenses, including Zscaler’s, and combine them with AWS-managed controls. [AWS, AgentCore third-party guardrails, December 1 announcement](https://aws.amazon.com/jp/about-aws/whats-new/2026/12/agentcore-policy-3-p-guardrails/). | B and F11. |
| Cloud and productivity bundles pay for migration and make incumbent policies portable. | Embedded workflows sustain renewal pricing. | Microsoft’s standalone suite charge and bundled plans create real procurement alternatives. AWS supports several providers through the same control surface. [Microsoft Defender pricing](https://www.microsoft.com/en-us/security/microsoft-defender-pricing). [AWS AgentCore policy announcement](https://aws.amazon.com/jp/about-aws/whats-new/2026/12/agentcore-policy-3-p-guardrails/). | D and F10. |
| Enforcers block, delay or condition the merger. | Unconditioned closing late in 2027. | The agreement allows rejection of defined burdensome remedies. The European Commission used interoperability commitments in Broadcom/VMware. [Merger agreement §§8.01 and 9.01](https://www.sec.gov/Archives/edgar/data/1713683/000119312526471217/d115803d425.htm). [European Commission, Broadcom/VMware clearance decision notice](https://ec.europa.eu/newsroom/comp/items/795540/en). | C if blocked. Timing and remedy risk remain in A and F9. |
| A correlated failure triggers migration, refunds and then creditor control. | Customers tolerate another incident and advance payments remain a stable source of cash. | The 2024 outage generated continuing claims and an outage inquiry. Cash and scheduled debt provide a substantial initial buffer. [CrowdStrike October 2026 Form 10-Q, Notes 6 and 11 and risk factors](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm). | E, then F if creditors take control. |
| Telemetry and compensation keep consuming cash as reported margins improve. | Reported margin gains translate into owner cash and lenders fund a fixed share of growth. | CrowdStrike discloses large capacity commitments and stock compensation capitalized outside cash capex. [CrowdStrike October 2026 Form 10-Q, cash-flow supplement and Note 11](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm). | F3 and F8. Persistent competitive pressure is in D. |
| The issuance cap redirects a portion of the payment to cash. | The assumed ownership and cash bridge hold at close. | The agreement counts potential issuance under Nasdaq rules and supplies a cash formula. [Merger agreement §§2.02(e) and 4.05](https://www.sec.gov/Archives/edgar/data/1713683/000119312526471217/d115803d425.htm). | F12. |

## Findings

Effects are applied changes in weighted dollars per share, shown in calculation order.

| ID | Type | Finding and source | Disposition | Signed effect per share on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | Scalar lease inputs accidentally went to zero. [Original DCF](/C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261220T034641Z-5464/workings/02-model-dcf.ps1). | Confirmed | +$0.03189 |
| F2 | Calculation error | A Zscaler financing derivative entered operating working capital and its cash exposure was omitted. [Zscaler October 10-Q, Notes 4, 8 and 10](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000257/zs-20261031.htm). | Confirmed | +$0.00513 |
| F3 | Calculation error | Economic capex omitted capitalized SBC and the target SBC calibration needed an amortization reclassification. [CrowdStrike October 10-Q, cash-flow supplement](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm). [Zscaler October 10-Q, Note 12](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000257/zs-20261031.htm). | Confirmed | −$1.12802 |
| F4 | Calculation error | Outstanding employee purchase rights and related financing contributions were missed. [Merger agreement §5.05](https://www.sec.gov/Archives/edgar/data/1713683/000119312526471217/d115803d425.htm). [CrowdStrike October 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm). | Confirmed | −$0.11479 |
| F5 | Calculation error | The target’s gross option count and exercise proceeds were treated inconsistently. [Zscaler October 10-Q, Note 12](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000257/zs-20261031.htm). [Merger agreement §2.04(b)](https://www.sec.gov/Archives/edgar/data/1713683/000119312526471217/d115803d425.htm). | Confirmed | +$0.00764 |
| F6 | Assumption | Standalone FY28 net adds trail management’s outlook. The revenue stub ties and P5/P10 sizing passes. [CrowdStrike November 23 Form 425, pp. 9–10](https://www.sec.gov/Archives/edgar/data/1535527/000110465926131045/tm2630454d4_425.htm). | Partly confirmed | |
| F7 | Assumption | The gross-share and full-SBC conventions may charge part of the same awards twice. The filed $2.78bn remaining expense covers awards with different conditions and time periods. [CrowdStrike October 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm). | Partly confirmed | |
| F8 | Assumption | Executable weak-case borrowing is uncertain, and a perpetual debt roll alongside the mandated Gordon formula yields a lower value. [CrowdStrike October 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm). [Terminal check](/C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261220T034641Z-5464/workings/03-refute-tables.ps1). | Partly confirmed | |
| F9 | Assumption | Regulatory remedies and Fiddler’s equity consideration are possible. The revised evidence supplies neither a changed closing timetable nor a quantified cash and stock allocation. [Merger agreement §§8.01 and 9.01](https://www.sec.gov/Archives/edgar/data/1713683/000119312526471217/d115803d425.htm). [Fiddler announcement, Transaction Details](https://ir.crowdstrike.com/news-releases/news-release-details/crowdstrike-acquire-fiddler-deliver-agent-observability-ai-trust). | Partly confirmed | |
| F10 | Outside discrepancy | Morningstar’s analyst note supports the consolidation thesis. Its wide-moat assessment exceeds the observable Falcon workflow barrier, and its cash build is undisclosed. [Morningstar, Key Metrics and Bottom Line](https://www.morningstar.com.au/stocks/crowdstrike-earnings-ai-induced-demand-drives-record-quarter-firm-announces-zscaler-deal). | Partly confirmed | |
| F11 | Assumption | Native cloud controls compete with a new paid AI-security layer. Third-party license support also provides a route to market. The middle-case paid adoption and $130 unit economics remain judgments. [AWS, AgentCore third-party guardrails](https://aws.amazon.com/jp/about-aws/whats-new/2026/12/agentcore-policy-3-p-guardrails/). | Partly confirmed | |
| F12 | Outside discrepancy | A low-evidence public cap argument is mechanically possible at maximum note conversion. The middle-case cash settlement and expected awards leave headroom. [Public cap analysis](https://www.reddit.com/r/ValueInvesting/comments/1y9gvnj/auditing_crowdstrikes_439b_allstock_buyout_of/). [Merger agreement §§2.02(e), 4.05 and 8.11](https://www.sec.gov/Archives/edgar/data/1713683/000119312526471217/d115803d425.htm). | Partly confirmed | |
| F13 | Outside discrepancy | Transparent alternative DCFs establish how much margins, timing and rates can move the result. The 35–38% mature after-SBC cash margins are unsupported by their cost evidence. [FactorsToday, reproducible valuation](https://www.factorstoday.com/research/CRWD). [Rick Orford, five-year cash-flow model](https://rickorford.com/crowdstrike-trades-at-34-times-sales-after-a-record-quarter-and-a-43-9-billion-zscaler-deal/). | Rejected | |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $56.69 | $55.42 |
| B | $62.64 | $60.98 |
| C | $34.65 | $33.35 |
| D | $21.21 | $20.53 |
| E | $13.35 | $12.87 |
| F | $0.00 | $0.00 |

## Consensus

The consensus revenue inputs, in $bn, are FY27 Q4 1.644, FY28 quarters 1.728/1.824/1.946/2.032, and FY29 quarters 2.136/2.249/2.396/2.571 **S/D**. The final FY29 quarter is the residual to the $9.352bn annual estimate. Net income uses $53.74m for FY27 Q4, FY28 quarter weights of $40.33m/$63.15m/$84.11m/$116.20m scaled to the $338.30m annual estimate, and FY29 quarterly net income of $96.30m/$146.10m/$152.20m/$375.60m, with the final quarter the residual to $770.20m **S/D**. P1 takes 43/92 of FY27 Q4, the first three FY28 quarters and 49/92 of FY28 Q4. P2 advances those fractions one fiscal year. EPS uses the corrected constant share count. The net-income values agree with S&P Global Market Intelligence’s annual figures as shown by Simply Wall St. [MarketScreener, CrowdStrike Projected Income Statement, annual and quarterly Net Sales and Net Income rows](https://uk.marketscreener.com/quote/stock/CROWDSTRIKE-HOLDINGS-INC-59783691/finances/). [Simply Wall St., CrowdStrike Future Growth, forecast data as of December 16](https://simplywall.st/stocks/us/software/nasdaq-crwd/crowdstrike-holdings/future).

| Period | Series | Revenue, $bn | Net income to legacy, $bn | EPS, $ |
|---|---|---:|---:|---:|
| P1 | Consensus, rebased | 7.349 | 0.303 | 0.285 |
| P1 | Weighted, going concerns | 7.404 | −0.132 | −0.124 |
| P1 | A, most likely | 7.404 | −0.114 | −0.107 |
| P2 | Consensus, rebased | 9.100 | 0.655 | 0.616 |
| P2 | Weighted, going concerns | 13.189 | −0.146 | −0.137 |
| P2 | A, most likely | 14.075 | −0.089 | −0.084 |

The weighted financial comparison normalizes A–E to their 99% combined probability because F has a P3 recovery waterfall and no P1/P2 income statement. Consensus appears predominantly standalone given its consolidated sales and near-flat interest expense, although individual coverage treatment is unavailable. C’s P2 revenue of $8.990bn provides the closest comparison to the $9.100bn consensus. The P1 revenue gap is only $55m, while the net-income gap is $435m. The model strips interest on surplus cash, expenses stock pay, uses a cash-tax floor and includes the failed-deal cost in C. P2 includes Zscaler’s low early contribution after SBC, integration costs and modeled claims in the closing paths. The rebased figures are diagnostics.

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | $67.73 | $46.65 | $51.25 | $59.85 |
| B | $74.74 | $51.19 | $56.03 | $66.11 |
| C | $40.59 | $28.20 | $30.83 | $36.17 |
| D | $23.96 | $17.98 | $17.22 | $20.53 |
| E | $14.97 | $11.32 | $10.49 | $12.87 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| F1 | A | 0.50 → 0.50 | 56.6851 → 56.7240 |
| F1 | B | 0.15 → 0.15 | 62.6359 → 62.6804 |
| F1 | C | 0.15 → 0.15 | 34.6497 → 34.6656 |
| F1 | D | 0.15 → 0.15 | 21.2109 → 21.2302 |
| F1 | E | 0.04 → 0.04 | 13.3526 → 13.3656 |
| F2 | A | 0.50 → 0.50 | 56.7240 → 56.7300 |
| F2 | B | 0.15 → 0.15 | 62.6804 → 62.6865 |
| F2 | D | 0.15 → 0.15 | 21.2302 → 21.2364 |
| F2 | E | 0.04 → 0.04 | 13.3656 → 13.3719 |
| F3 | A | 0.50 → 0.50 | 56.7300 → 55.5413 |
| F3 | B | 0.15 → 0.15 | 62.6865 → 61.1302 |
| F3 | C | 0.15 → 0.15 | 34.6656 → 33.4213 |
| F3 | D | 0.15 → 0.15 | 21.2364 → 20.6025 |
| F3 | E | 0.04 → 0.04 | 13.3719 → 12.9100 |
| F4 | A | 0.50 → 0.50 | 55.5413 → 55.4093 |
| F4 | B | 0.15 → 0.15 | 61.1302 → 60.9691 |
| F4 | C | 0.15 → 0.15 | 33.4213 → 33.3541 |
| F4 | D | 0.15 → 0.15 | 20.6025 → 20.5187 |
| F4 | E | 0.04 → 0.04 | 12.9100 → 12.8613 |
| F5 | A | 0.50 → 0.50 | 55.4093 → 55.4184 |
| F5 | B | 0.15 → 0.15 | 60.9691 → 60.9782 |
| F5 | D | 0.15 → 0.15 | 20.5187 → 20.5278 |
| F5 | E | 0.04 → 0.04 | 12.8613 → 12.8704 |

**Weighted fair value is $45.45 per share.** The probabilities sum to 1.00. The printed table and JSON each recompute to $45.4538 before rounding, and the full-precision schedules recompute to $45.453004. [Reconciliation calculation](/C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261220T034641Z-5464/workings/03-refute-tables.ps1).

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Contract Consolidation | 0.50 | $55.42 |
| B | Agent Security Budget | 0.15 | $60.98 |
| C | Merger Abandoned | 0.15 | $33.35 |
| D | Suite Displacement | 0.15 | $20.53 |
| E | Reliability Rupture | 0.04 | $12.87 |
| F | Creditor Restructuring | 0.01 | $0.00 |

```json
[
  {"name": "Contract Consolidation", "probability": 0.5, "fair_value": 55.42},
  {"name": "Agent Security Budget", "probability": 0.15, "fair_value": 60.98},
  {"name": "Merger Abandoned", "probability": 0.15, "fair_value": 33.35},
  {"name": "Suite Displacement", "probability": 0.15, "fair_value": 20.53},
  {"name": "Reliability Rupture", "probability": 0.04, "fair_value": 12.87},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```