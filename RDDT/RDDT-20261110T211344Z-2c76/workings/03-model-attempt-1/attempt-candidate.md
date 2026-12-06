Constants — `r = 9.39% = 4.98%` U.S. Treasury nominal ten-year par yield observed November 10, 2026 + `4.41%` Damodaran implied U.S. ERP observed November 1, 2026, trailing twelve months with adjusted payout; valuation date November 10, 2026; diluted shares `206.270303 million`; excess assets `$2,533.432 million`; `L = $0 debt / $548.276 million latest-balance-sheet invested capital = 0%`; schedules are USD millions except per-share amounts. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/10/2026 row and methodology](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) [Aswath Damodaran, NYU Stern, Equity Risk Premiums, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)

# Reddit, Inc. — Model stage

## Result

The probability-weighted scenario value is **$120.46 per diluted share**. This is not a market-price comparison, statistical expectation, consensus estimate, or reverse DCF.

| Outcome | Probability | Per-share value | Weighted contribution |
|---|---:|---:|---:|
| O1 Data Tollgate | 8% | $281.42 | $22.51 |
| O2 Direct Habit | 28% | $176.33 | $49.37 |
| O3 Profitable Core | 42% | $98.73 | $41.47 |
| O4 Distribution Trap | 15% | $41.20 | $6.18 |
| O5 Platform Erosion | 6% | $15.42 | $0.92 |
| O6 Corporate Failure | 1% | $0.00 | $0.00 |
| **Scenario value** | **100%** |  | **$120.46** |

No new evidence contradicted an outcome or its probability. The outcomes and probabilities are unchanged from the weigh stage. The model replaces the weigh stage’s illustrative revenue ladders with quarterly period-one builds and segment-driver schedules that satisfy the required terminal fade.

All calculations reproduce from [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261110T211344Z-2c76/workings/03-model-dcf.ps1). The script’s known-value check gives `100 / 1.10 = 90.90909090909090909090909091`; decimal addition gives `0.0498 + 0.0441 = 0.0939`.

## Evidence register

Retrieved November 10, 2026, 15:56 CST:

- **P1:** [Reddit, Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), cover; pp. 6–7 balance sheet and operations; p. 11 cash flows; Note 3 pp. 13–14; Notes 8–10 pp. 16–19; MD&A pp. 22–34; risk factors, principally pp. 39, 47–50 and 68–72.
- **P2:** [Reddit, Form 10-K for December 31, 2025](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm), statements and MD&A pp. 58–75; revenue, tax and SBC notes.
- **P3:** [Reddit, Q3 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000114/exhibit992q326.htm), operating highlights, pp. 2–11; Q4 outlook p. 11; financial tables pp. 15–18.
- **P4:** [Reddit, Q1 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000067/exhibit992q126.htm), operating metrics and statement of operations, pp. 16–17.
- **P5:** [Reddit, Q2 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000098/exhibit992q226.htm), operating metrics and statement of operations, pp. 16–17.
- **P6:** [Federal Reserve, September 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), Table 1, longer-run real GDP and PCE inflation.
- **P7:** [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 10, 2026 row, 10-year column; methodology below the table.
- **P8:** [Damodaran, NYU Stern homepage](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), “Equity Risk Premiums,” November 1, 2026 line.

Sourced facts come from P1–P8. Schedule values are derived amounts. Forward assumptions and the undisclosed split of other revenue are labeled judgments.

## Rate, opening balances, and financing

Treasury’s November 10 row reports a 4.98% nominal ten-year par yield. Damodaran reports a 4.41% November 1 adjusted-payout ERP. Their unrounded decimal sum is the common 9.39% equity hurdle in every outcome and sensitivity. No beta, debt spread, company risk premium, or market quote enters `r`. [P7][P8]

The latest operating balance sheet is:

| September 30, 2026 operating capital | Amount | Classification |
|---|---:|---|
| Receivables | 730.083 | Sourced fact |
| Prepaids and other current assets | 93.009 | Sourced fact |
| PP&E | 11.489 | Sourced fact |
| Operating lease ROU asset | 28.030 | Sourced fact |
| Intangibles | 10.086 | Sourced fact |
| Goodwill | 42.174 | Sourced fact |
| Other noncurrent assets | 13.726 | Sourced fact |
| **Operating assets** | **928.597** | Derived |
| Payables | (110.246) | Sourced fact |
| Current lease liability | (8.364) | Sourced fact |
| Accrued/current liabilities | (238.598) | Sourced fact |
| Noncurrent lease liability | (23.045) | Sourced fact |
| Other noncurrent liabilities | (0.068) | Sourced fact |
| **Operating liabilities** | **(380.321)** | Derived |
| **Invested capital** | **548.276** | Derived |
| Funded debt | — | Sourced fact |
| **L** | **0.000%** | Derived |

The model estimates a November 10 operating opening balance, without altering `L`:

- Revenue base: `3,088.880 + 41/92 × (1,015.000 − 725.607) = 3,217.849`.
- Operating NWC: `3,217.849 × (470.801 / 3,088.880) = 490.458`.
- Long-lived operating assets: `77.475 + 41/92 × (1.229 − 4.260) = 76.124`.
- Estimated valuation-date operating invested capital: `566.582`.

This prevents the period-one working-capital bridge from charging shareholders for the October 1–November 10 interval that had already elapsed.

Reddit had no funded debt, while its revolver had $494.3 million available and expires July 1, 2030. Draws would bear the applicable benchmark plus 1.25%, or an ABR formulation plus 0.25%, and are subject to leverage and other covenants. Availability alone is not evidence that lenders would fund a positive share of every future investment; consequently `L=0` in every outcome. Interest, net borrowing and ending debt are zero. Owners fund negative cash flow at `r` without assumed share issuance. [P1, Note 8 and MD&A pp. 16, 32–33]

## Period-one timing

P1 ends November 10, 2027 and comprises:

- 51/92 of guided Q4 2026;
- all of Q1–Q3 2027; and
- 41/92 of Q4 2027.

| Outcome | Q4 2026 future stub | Q1 2027 | Q2 2027 | Q3 2027 | Q4 2027 stub | P1 revenue |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 562.7 | 928.8 | 1,086.6 | 1,163.4 | 579.0 | **4,320.5** |
| O2 | 562.7 | 895.6 | 1,046.4 | 1,127.6 | 560.9 | **4,193.2** |
| O3 | 562.7 | 849.2 | 990.0 | 1,073.9 | 533.8 | **4,009.6** |
| O4 | 562.7 | 716.5 | 853.2 | 939.7 | 470.4 | **3,542.5** |
| O5 | 562.7 | 597.1 | 724.4 | 805.5 | 407.1 | **3,096.7** |
| O6 | 562.7 | 497.6 | 523.2 | 492.2 | 203.6 | **2,279.2** |

The common Q4 stub uses management’s $1.000–$1.030 billion guidance midpoint. Q1 and Q2 2026 comparatives are $663.411 million and $804.905 million; Q3 is $894.957 million. [P3–P5]

### Required period-one comparison

Q3 annualized run rates are $3,579.828 million revenue, 29.23% GAAP operating margin, $4.916 million capex, $17.040 million D&A, and $23.140 million tax expense at a 2.00% reported rate. Q4 guidance is revenue of $1.000–$1.030 billion and adjusted EBITDA of $480–$510 million; adjusted EBITDA is not a GAAP margin. [P1, pp. 6 and 11][P3, p. 11]

| Outcome | Line | Model P1 | Guidance | Q3 annualized run rate | P1 target or signed contract |
|---|---|---:|---|---:|---|
| O1 | Revenue | 4,320.5 | Q4 $1,000–$1,030m | 3,579.8 | $30.5m long-duration RPO expected in 2027; no company P1 total target |
| O1 | Operating margin | 30.00% | Q4 adjusted EBITDA only | 29.23% | None |
| O1 | Capex | 9.5 | None | 4.9 | None |
| O1 | D&A | 21.6 | None | 17.0 | None |
| O1 | Tax | 272.2 / 21% | None | 23.1 / 2.00% | None |
| O2 | Revenue | 4,193.2 | Q4 $1,000–$1,030m | 3,579.8 | Same RPO; no dated P1 company target |
| O2 | Operating margin | 29.00% | Q4 adjusted EBITDA only | 29.23% | None |
| O2 | Capex | 9.2 | None | 4.9 | None |
| O2 | D&A | 21.0 | None | 17.0 | None |
| O2 | Tax | 255.4 / 21% | None | 23.1 / 2.00% | None |
| O3 | Revenue | 4,009.6 | Q4 $1,000–$1,030m | 3,579.8 | Same RPO; no dated P1 company target |
| O3 | Operating margin | 28.00% | Q4 adjusted EBITDA only | 29.23% | None |
| O3 | Capex | 8.8 | None | 4.9 | None |
| O3 | D&A | 20.0 | None | 17.0 | None |
| O3 | Tax | 235.8 / 21% | None | 23.1 / 2.00% | None |
| O4 | Revenue | 3,542.5 | Q4 $1,000–$1,030m | 3,579.8 | Same RPO; no dated P1 company target |
| O4 | Operating margin | 24.00% | Q4 adjusted EBITDA only | 29.23% | None |
| O4 | Capex | 6.4 | None | 4.9 | None |
| O4 | D&A | 15.9 | None | 17.0 | None |
| O4 | Tax | 178.5 / 21% | None | 23.1 / 2.00% | None |
| O5 | Revenue | 3,096.7 | Q4 $1,000–$1,030m | 3,579.8 | Existing contracts only; no new renewal assumed |
| O5 | Operating margin | 15.00% | Q4 adjusted EBITDA only | 29.23% | None |
| O5 | Capex | 4.6 | None | 4.9 | None |
| O5 | D&A | 12.4 | None | 17.0 | None |
| O5 | Tax | 97.5 / 21% | None | 23.1 / 2.00% | None |
| O6 | Revenue | 2,279.2 | Q4 $1,000–$1,030m | 3,579.8 | No surviving P1 target assumed |
| O6 | Operating margin | (25.00%) | Q4 adjusted EBITDA only | 29.23% | None |
| O6 | Capex | 2.3 | None | 4.9 | None |
| O6 | D&A | 9.1 | None | 17.0 | None |
| O6 | Tax | — | None | 23.1 / 2.00% | Loss position |

P1 revenue is 6.4%, 3.3%, and 1.2% above Q4 guidance annualized in O1–O3, respectively. O1 and O2 exceed the guidance midpoint by more than 2% because their 2027 quarterly paths assume, respectively, renewed data-access economics and successful direct-user conversion, while the first 51 days still use the Q4 midpoint.

Relative to Q3 annualized revenue, O1/O2/O3 are 20.7%/17.1%/12.0% higher. The Q4 midpoint itself annualizes 13.4% above Q3, and Q3 ad price and impressions were already up 34% and 15%. O5 is 13.5% below the Q3 run rate because the erosion mechanism assumes declining users and inventory after the guided stub. O6 is 36.3% lower because it is a compound distress path. [P1, MD&A pp. 25–31][P3]

At September 30, long-duration RPO was $62.4 million, primarily content licensing, with $31.9 million expected in the rest of 2026 and $30.5 million in 2027. This is the only signed-contract amount used as a P1 check; it does not support O1’s full $250 million P1 data judgment by itself. [P1, Note 3 pp. 13–14]

Cash generated or spent from October 1 through November 10 is excluded from future receipts. The model updates operating capital for that interval, but does not increase the research-stage $2,533.432 million excess-asset amount because no November 10 cash balance exists in a primary source. That is conservative and avoids inventing a cash balance.

## Assumption register

| ID | Definition | Outcomes and periods | Value | Evidence and uncertainty |
|---|---|---|---|---|
| A1 | Common equity hurdle | All periods/outcomes | 9.39% | 4.98% Treasury + 4.41% ERP; sourced facts P7/P8 |
| A2 | P1 timing | All | 51/92 Q4 2026 + Q1–Q3 2027 + 41/92 Q4 2027 | Derived; quarterly 2027 growth is outcome judgment |
| A3 | Revenue segments | All | Advertising, data/access, consumer/other | Reddit reports only advertising and other. Baseline $100m data/$65.866m consumer split is a judgment inside sourced $165.866m TTM other revenue |
| A4 | Advertising drivers | All | Impression growth × price/mix growth | Q3 price +34%, impressions +15%; future paths are judgments scaled to each mechanism [P1] |
| A5 | Functional expenses | All | Total operating expense allocated 47% R&D, 38% S&M, 15% G&A | Approximates Q3’s reported expense mix; allocation is a presentation judgment and does not alter operating income [P1, p. 6] |
| A6 | Tax | Viable paths | 21% P1, fading to 25%; no benefit on losses | Federal statutory rate 21%; 2024 state component 5.3% before credits. Full valuation allowance may be released, making the current 1.46% TTM rate unsustainable [P1, tax note][P2] |
| A7 | Operating NWC | All | 14.8%–12.0% in O1; 14.8%–12.5% O2; 14.8%–13.0% O3; 15.2%–16.0% O4; 16%–18% O5 | Opening NWC/revenue 15.24%; historical WC investment/revenue 1.51%–8.03%, TTM 5.83%. Outcome paths are judgments |
| A8 | Capex and D&A | All | P1 capex 0.10%–0.22%; D&A 0.40%–0.50%; terminal capex at least D&A | Filed capex/revenue fell from 0.93% in 2022 to 0.21% TTM; D&A/revenue fell from 1.20% to 0.55%. Reddit says cloud hosting avoids significant conventional capex [P1][P2] |
| A9 | Cloud costs | All | Expensed in cost of revenue/R&D; no other reinvestment | AWS commitment $880m through June 2029 and Google $580m through August 2029; both are service costs, not funded operating assets [P1, Note 9] |
| A10 | SBC | All | Starts near 12.5% revenue, fades by outcome | TTM SBC/revenue 12.49%. SBC remains expensed in NI and is never added back |
| A11 | Financing | All | L=0%; net borrowing and debt zero | No funded debt. Revolver availability does not establish a lender-funded investment share [P1, Note 8] |
| A12 | Terminal growth | O1–O5 | 3.5%, 3.0%, 2.5%, 1.0%, 0% | Judgments below the Fed’s approximately 4.04% compound nominal longer-run economy reference from 2.0% real GDP and 2.0% PCE inflation [P6] |
| A13 | Excess assets and shares | All | $2,533.432m; 206.270303m shares | Research-stage sourced/derived inputs, held constant; no buyback accretion |
| A14 | Failure | O6 | Formal event at P4; zero common recovery | Judgment. Current liquidity argues against it, but the outcome specifically conditions on claims and shutdown costs exhausting common value |
| A15 | Partition indices | All | P0 direct and content indices = 100 | Modeling convention; percentages and indices are test variables, not company guidance |

# Partition rule

At each period end, apply these tests in order and stop at the first satisfied:

1. **O6:** formal bankruptcy, restructuring, receivership, liquidation, winding-up plan, or uncured going-concern qualification.
2. **O5:** either direct users and content are each at least 20% below their preceding three-period peaks for two consecutive endpoints with declining advertising revenue, or owner cash is non-positive for three consecutive endpoints and P10 revenue is below P1.
3. **O1:** data/access revenue is at least 15% of consolidated revenue for two consecutive endpoints ending P5 or later, supported by at least three years of remaining contract duration, enforceability, or an equivalent recurring mechanism.
4. **O2:** from P5 onward, direct users are at least 70% of activity, their preceding three-period annual growth is at least 5%, P10 content is not below P5, and owner cash remains positive.
5. **O4:** at P5 or P10, external referral and paid acquisition are at least 30% of activity, or are required to avoid a user decline above 10%; O2 fails and neither O5 nor O6 applies.
6. **O3:** every remaining viable owner-cash-positive future.

Cross-cutting legal, regulatory, cyber, macroeconomic and international shocks are assigned by their resulting end state. This ordering makes the outcomes mutually exclusive, and O3’s residual makes them jointly exhaustive.

# O1 — Data Tollgate

Data/access revenue grows from $250 million in P1 to $3.336 billion in P10 and exceeds 15% of revenue in P5–P6; enforceability and duration make the outcome pass at P6. Advertising remains healthy, but data growth—not a uniform revenue uplift—defines the outcome.

### Financial schedule

`CoR/RD/SM/GA` reports cost of revenue, R&D, sales and marketing, and G&A.

| P/end | Impression / price growth | Ad / data / consumer revenue | Total | GM / op. margin | CoR / RD / SM / GA | NI | D&A / capex | ΔNWC / net investment | Owner cash / margin | NWC / long assets / IC | SBC |
|---|---|---|---:|---|---|---:|---|---|---|---|---:|
| 1 / 2027-11-10 | 18.0% / 16.0% | 4,000.5 / 250.0 / 70.0 | 4,320.5 | 91.7% / 30.0% | 358.6 / 1,252.9 / 1,013.0 / 399.9 | 1,024.0 | 21.6 / 9.5 | 149.0 / 136.9 | 887.1 / 20.5% | 639.4 / 64.0 / 703.5 | 540.1 |
| 2 / 2028-11-10 | 15.0% / 8.0% | 4,968.6 / 450.0 / 80.5 | 5,499.1 | 92.0% / 33.0% | 439.9 / 1,524.9 / 1,232.9 / 486.7 | 1,397.3 | 25.3 / 13.7 | 152.4 / 140.9 | 1,256.4 / 22.8% | 791.9 / 52.5 / 844.4 | 659.9 |
| 3 / 2029-11-10 | 14.0% / 7.0% | 6,060.7 / 787.5 / 92.6 | 6,940.8 | 92.3% / 36.0% | 534.4 / 1,836.6 / 1,484.9 / 586.1 | 1,899.0 | 29.8 / 19.4 | 179.8 / 169.4 | 1,729.6 / 24.9% | 971.7 / 42.1 / 1,013.8 | 798.2 |
| 4 / 2030-11-10 | 12.0% / 6.0% | 7,195.3 / 1,260.0 / 103.7 | 8,559.0 | 92.7% / 39.0% | 624.8 / 2,160.2 / 1,746.5 / 689.4 | 2,503.5 | 34.2 / 25.7 | 192.3 / 183.7 | 2,319.7 / 27.1% | 1,164.0 / 33.5 / 1,197.5 | 941.5 |
| 5 / 2031-11-10 | 10.0% / 5.0% | 8,310.6 / 1,764.0 / 114.1 | 10,188.6 | 93.0% / 42.0% | 713.2 / 2,442.2 / 1,974.6 / 779.4 | 3,209.4 | 38.7 / 32.6 | 180.9 / 174.8 | 3,034.6 / 29.8% | 1,344.9 / 27.4 / 1,372.3 | 1,069.8 |
| 6 / 2032-11-10 | 8.0% / 4.0% | 9,334.4 / 2,205.0 / 123.2 | 11,662.6 | 93.2% / 44.0% | 793.1 / 2,696.9 / 2,180.4 / 860.7 | 3,848.7 | 42.0 / 39.7 | 159.6 / 157.2 | 3,691.4 / 31.7% | 1,504.5 / 25.1 / 1,529.5 | 1,166.3 |
| 7 / 2033-11-10 | 6.0% / 3.0% | 10,191.3 / 2,601.9 / 130.6 | 12,923.8 | 93.4% / 45.0% | 853.0 / 2,939.9 / 2,376.9 / 938.3 | 4,361.8 | 45.2 / 46.5 | 123.9 / 125.2 | 4,236.6 / 32.8% | 1,628.4 / 26.4 / 1,654.8 | 1,227.8 |
| 8 / 2034-11-10 | 4.0% / 2.0% | 10,810.9 / 2,914.1 / 137.1 | 13,862.2 | 93.5% / 46.0% | 901.0 / 3,094.7 / 2,502.1 / 987.7 | 4,782.4 | 48.5 / 52.7 | 90.5 / 94.7 | 4,687.8 / 33.8% | 1,718.9 / 30.5 / 1,749.4 | 1,247.6 |
| 9 / 2035-11-10 | 3.0% / 1.5% | 11,302.3 / 3,147.3 / 142.6 | 14,592.1 | 93.5% / 46.5% | 948.5 / 3,223.4 / 2,606.2 / 1,028.7 | 5,089.0 | 51.1 / 58.4 | 61.3 / 68.6 | 5,020.4 / 34.4% | 1,780.2 / 37.8 / 1,818.1 | 1,240.3 |
| 10 / 2036-11-10 | 2.0% / 1.5% | 11,701.3 / 3,336.1 / 146.9 | 15,184.2 | 93.5% / 47.0% | 987.0 / 3,318.5 / 2,683.1 / 1,059.1 | 5,352.4 | 53.1 / 63.8 | 41.9 / 52.5 | 5,299.9 / 34.9% | 1,822.1 / 48.4 / 1,870.5 | 1,214.7 |

Other identified reinvestment, net borrowing, interest and debt are zero in every period.

Owner-cash bridge at P1: `1,024.0 NI + 21.6 D&A − 9.5 capex − 149.0 WC investment − 0 other reinvestment + 0 net borrowing = 887.1`.

### Partition tests

| P | Data % / years / enforce | Direct % / 3y growth / index | Content index | Ad revenue / OCF | External / avoided decline | Formal | O5/O1/O2/O4 | O1 pass |
|---:|---|---|---:|---|---|---:|---|---:|
| 1 | 5.8% / 2 / 0 | 45% / — / 108 | 110 | 4,000.5 / 887.1 | 38% / 5% | 0 | 0/0/0/0 | 0 |
| 2 | 8.2% / 5 / 1 | 48% / — / 117 | 121 | 4,968.6 / 1,256.4 | 34% / 5% | 0 | 0/0/0/0 | 0 |
| 3 | 11.3% / 4 / 1 | 52% / 8.0% / 126 | 133 | 6,060.7 / 1,729.6 | 30% / 5% | 0 | 0/0/0/0 | 0 |
| 4 | 14.7% / 4 / 1 | 56% / 7.7% / 135 | 146 | 7,195.3 / 2,319.7 | 27% / 5% | 0 | 0/0/0/0 | 0 |
| 5 | 17.3% / 4 / 1 | 60% / 7.2% / 144 | 161 | 8,310.6 / 3,034.6 | 24% / 5% | 0 | 0/0/0/0 | 0 |
| 6 | 18.9% / 4 / 1 | 63% / 6.2% / 151 | 177 | 9,334.4 / 3,691.4 | 22% / 5% | 0 | 0/1/0/0 | **1** |
| 7 | 20.1% / 4 / 1 | 66% / 5.2% / 157 | 195 | 10,191.3 / 4,236.6 | 20% / 5% | 0 | 0/1/0/0 | **1** |
| 8 | 21.0% / 4 / 1 | 68% / 4.0% / 162 | 214 | 10,810.9 / 4,687.8 | 19% / 5% | 0 | 0/1/0/0 | **1** |
| 9 | 21.6% / 4 / 1 | 70% / 3.4% / 167 | 230 | 11,302.3 / 5,020.4 | 18% / 5% | 0 | 0/1/0/0 | **1** |
| 10 | 22.0% / 4 / 1 | 72% / 3.1% / 172 | 246 | 11,701.3 / 5,299.9 | 17% / 5% | 0 | 0/1/0/0 | **1** |

# O2 — Direct Habit

Direct users reach 73% of activity at P5, with a modeled three-year growth rate of 9.8%; content and owner cash remain positive. Data revenue remains immaterial.

### Financial schedule

| P/end | Impression / price growth | Ad / data / consumer revenue | Total | GM / op. margin | CoR / RD / SM / GA | NI | D&A / capex | ΔNWC / net investment | Owner cash / margin | NWC / long assets / IC | SBC |
|---|---|---|---:|---|---|---:|---|---|---|---|---:|
| 1 / 2027-11-10 | 16.0% / 18.9% | 4,033.2 / 80.0 / 80.0 | 4,193.2 | 91.5% / 29.0% | 356.4 / 1,231.7 / 995.9 / 393.1 | 960.7 | 21.0 / 9.2 | 130.1 / 118.4 | 842.3 / 20.1% | 620.6 / 64.4 / 685.0 | 524.1 |
| 2 / 2028-11-10 | 12.0% / 8.0% | 4,878.5 / 80.0 / 100.0 | 5,058.5 | 91.7% / 31.0% | 419.9 / 1,443.2 / 1,166.8 / 460.6 | 1,207.5 | 23.3 / 12.1 | 112.9 / 101.8 | 1,105.7 / 21.9% | 733.5 / 53.3 / 786.7 | 607.0 |
| 3 / 2029-11-10 | 11.0% / 7.0% | 5,794.2 / 72.0 / 120.0 | 5,986.2 | 91.9% / 33.0% | 484.9 / 1,657.2 / 1,339.8 / 528.9 | 1,501.4 | 25.7 / 15.6 | 116.6 / 106.4 | 1,395.0 / 23.3% | 850.0 / 43.1 / 893.1 | 688.4 |
| 4 / 2030-11-10 | 9.0% / 6.0% | 6,694.7 / 68.4 / 138.0 | 6,901.1 | 92.1% / 35.0% | 545.2 / 1,852.0 / 1,497.4 / 591.1 | 1,811.5 | 27.6 / 19.3 | 109.2 / 100.9 | 1,710.6 / 24.8% | 959.2 / 34.8 / 994.0 | 759.1 |
| 5 / 2031-11-10 | 7.0% / 5.0% | 7,521.5 / 68.4 / 154.6 | 7,744.4 | 92.2% / 37.0% | 604.1 / 2,009.2 / 1,624.5 / 641.2 | 2,149.1 | 29.4 / 23.2 | 94.0 / 87.8 | 2,061.3 / 26.6% | 1,053.2 / 28.6 / 1,081.8 | 813.2 |
| 6 / 2032-11-10 | 6.0% / 4.0% | 8,291.7 / 68.4 / 170.0 | 8,530.1 | 92.3% / 39.0% | 656.8 / 2,136.9 / 1,727.7 / 682.0 | 2,495.0 | 30.7 / 27.3 | 81.3 / 77.8 | 2,417.2 / 28.3% | 1,134.5 / 25.2 / 1,159.7 | 853.0 |
| 7 / 2033-11-10 | 5.0% / 3.0% | 8,967.4 / 68.4 / 183.6 | 9,219.5 | 92.4% / 40.0% | 700.7 / 2,270.6 / 1,835.8 / 724.6 | 2,765.8 | 32.3 / 31.3 | 64.0 / 63.1 | 2,702.7 / 29.3% | 1,198.5 / 24.3 / 1,222.8 | 875.8 |
| 8 / 2034-11-10 | 4.0% / 2.0% | 9,512.7 / 68.4 / 194.6 | 9,775.7 | 92.5% / 41.0% | 733.2 / 2,366.2 / 1,913.1 / 755.2 | 3,006.0 | 34.2 / 34.2 | 52.8 / 52.8 | 2,953.3 / 30.2% | 1,251.3 / 24.3 / 1,275.6 | 879.8 |
| 9 / 2035-11-10 | 3.0% / 1.5% | 9,945.0 / 68.4 / 204.4 | 10,217.8 | 92.5% / 41.5% | 766.3 / 2,449.2 / 1,980.2 / 781.7 | 3,180.3 | 35.8 / 37.8 | 36.2 / 38.2 | 3,142.1 / 30.8% | 1,287.4 / 26.3 / 1,313.7 | 868.5 |
| 10 / 2036-11-10 | 2.0% / 1.5% | 10,296.1 / 68.4 / 212.5 | 10,577.0 | 92.5% / 42.0% | 793.3 / 2,510.5 / 2,029.7 / 801.2 | 3,331.8 | 37.0 / 40.2 | 34.7 / 37.9 | 3,293.9 / 31.1% | 1,322.1 / 29.5 / 1,351.6 | 899.0 |

Owner-cash bridge at P1: `960.7 + 21.0 − 9.2 − 130.1 = 842.3`. Other reinvestment, borrowing, interest and debt are zero.

### Partition tests

| P | Data % / years / enforce | Direct % / 3y growth / index | Content | Ad / OCF | External / avoided decline | Formal | O5/O1/O2/O4 | O2 pass |
|---:|---|---|---:|---|---|---:|---|---:|
| 1 | 1.9% / 1 / 0 | 48% / — / 110 | 108 | 4,033.2 / 842.3 | 35% / 5% | 0 | 0/0/0/0 | 0 |
| 2 | 1.6% / 0 / 0 | 55% / — / 121 | 118 | 4,878.5 / 1,105.7 | 29% / 5% | 0 | 0/0/0/0 | 0 |
| 3 | 1.2% / 0 / 0 | 62% / 10.0% / 133 | 130 | 5,794.2 / 1,395.0 | 24% / 5% | 0 | 0/0/0/0 | 0 |
| 4 | 1.0% / 0 / 0 | 68% / 9.9% / 146 | 143 | 6,694.7 / 1,710.6 | 20% / 5% | 0 | 0/0/0/0 | 0 |
| 5 | 0.9% / 0 / 0 | 73% / 9.8% / 160 | 157 | 7,521.5 / 2,061.3 | 17% / 5% | 0 | 0/0/1/0 | **1** |
| 6 | 0.8% / 0 / 0 | 77% / 9.4% / 174 | 173 | 8,291.7 / 2,417.2 | 15% / 5% | 0 | 0/0/1/0 | **1** |
| 7 | 0.7% / 0 / 0 | 80% / 8.8% / 188 | 190 | 8,967.4 / 2,702.7 | 14% / 5% | 0 | 0/0/1/0 | **1** |
| 8 | 0.7% / 0 / 0 | 82% / 8.1% / 202 | 209 | 9,512.7 / 2,953.3 | 13% / 5% | 0 | 0/0/1/0 | **1** |
| 9 | 0.7% / 0 / 0 | 84% / 7.5% / 216 | 225 | 9,945.0 / 3,142.1 | 12% / 5% | 0 | 0/0/1/0 | **1** |
| 10 | 0.6% / 0 / 0 | 85% / 7.0% / 230 | 243 | 10,296.1 / 3,293.9 | 12% / 5% | 0 | 0/0/1/0 | **1** |

# O3 — Profitable Core

Price/mix and a stable community support advertising despite only modest direct-user growth. Data access stays immaterial, direct share never reaches 70%, and external dependence falls below the O4 threshold. O3 is therefore the residual viable franchise.

### Financial schedule

| P/end | Impression / price growth | Ad / data / consumer revenue | Total | GM / op. margin | CoR / RD / SM / GA | NI | D&A / capex | ΔNWC / net investment | Owner cash / margin | NWC / long assets / IC | SBC |
|---|---|---|---:|---|---|---:|---|---|---|---|---:|
| 1 / 2027-11-10 | 10.0% / 19.4% | 3,839.6 / 100.0 / 70.0 | 4,009.6 | 91.4% / 28.0% | 344.8 / 1,194.8 / 966.0 / 381.3 | 886.9 | 20.0 / 8.8 | 103.0 / 91.7 | 795.2 / 19.8% | 593.4 / 64.9 / 658.3 | 501.2 |
| 2 / 2028-11-10 | 5.0% / 7.0% | 4,313.8 / 100.0 / 77.0 | 4,490.8 | 91.4% / 29.0% | 386.2 / 1,317.0 / 1,064.8 / 420.3 | 1,002.8 | 20.7 / 10.8 | 62.2 / 52.4 | 950.4 / 21.2% | 655.7 / 55.0 / 710.7 | 538.9 |
| 3 / 2029-11-10 | 4.0% / 6.0% | 4,755.5 / 95.0 / 83.2 | 4,933.6 | 91.4% / 30.0% | 424.3 / 1,423.8 / 1,151.1 / 454.4 | 1,124.9 | 21.2 / 12.8 | 54.8 / 46.4 | 1,078.5 / 21.9% | 710.4 / 46.6 / 757.1 | 567.4 |
| 4 / 2030-11-10 | 3.0% / 5.0% | 5,143.1 / 95.0 / 88.1 | 5,326.2 | 91.5% / 31.0% | 452.7 / 1,514.5 / 1,224.5 / 483.4 | 1,238.3 | 21.3 / 14.9 | 45.9 / 39.5 | 1,198.9 / 22.5% | 756.3 / 40.2 / 796.6 | 585.9 |
| 5 / 2031-11-10 | 2.0% / 4.0% | 5,455.8 / 95.0 / 92.6 | 5,643.3 | 91.5% / 32.0% | 479.7 / 1,578.2 / 1,276.0 / 503.7 | 1,354.4 | 21.4 / 16.4 | 33.7 / 28.7 | 1,325.7 / 23.5% | 790.1 / 35.2 / 825.2 | 592.5 |
| 6 / 2032-11-10 | 2.0% / 4.0% | 5,787.5 / 95.0 / 96.3 | 5,978.7 | 91.5% / 32.0% | 508.2 / 1,671.9 / 1,351.8 / 533.6 | 1,434.9 | 21.5 / 17.9 | 35.0 / 31.4 | 1,403.5 / 23.5% | 825.1 / 31.6 / 856.6 | 597.9 |
| 7 / 2033-11-10 | 1.0% / 3.0% | 6,020.7 / 95.0 / 99.1 | 6,214.8 | 91.5% / 32.5% | 528.3 / 1,723.4 / 1,393.4 / 550.0 | 1,514.9 | 21.8 / 19.3 | 20.2 / 17.7 | 1,497.2 / 24.1% | 845.2 / 29.1 / 874.3 | 609.1 |
| 8 / 2034-11-10 | 1.0% / 3.0% | 6,263.3 / 95.0 / 102.1 | 6,460.5 | 91.5% / 33.0% | 549.1 / 1,776.3 / 1,436.2 / 566.9 | 1,599.0 | 22.6 / 20.7 | 20.5 / 18.5 | 1,580.4 / 24.5% | 865.7 / 27.1 / 892.8 | 613.7 |
| 9 / 2035-11-10 | 0.0% / 2.5% | 6,419.9 / 95.0 / 104.2 | 6,619.1 | 91.5% / 33.0% | 562.6 / 1,819.9 / 1,471.4 / 580.8 | 1,638.2 | 23.2 / 22.5 | 8.0 / 7.4 | 1,630.9 / 24.6% | 873.7 / 26.5 / 900.2 | 609.0 |
| 10 / 2036-11-10 | 0.0% / 2.5% | 6,580.4 / 95.0 / 106.2 | 6,781.7 | 91.5% / 33.0% | 576.4 / 1,864.6 / 1,507.6 / 595.1 | 1,678.5 | 23.7 / 23.7 | 7.9 / 7.9 | 1,670.6 / 24.6% | 881.6 / 26.5 / 908.1 | 610.3 |

Owner-cash bridge at P1: `886.9 + 20.0 − 8.8 − 103.0 = 795.2`. Other reinvestment, borrowing, interest and debt are zero.

### Partition tests

| P | Data % | Direct % / 3y growth / index | Content | Ad / OCF | External / avoided decline | Formal | O5/O1/O2/O4 | O3 residual |
|---:|---:|---|---:|---|---|---:|---|---:|
| 1 | 2.5% | 44% / — / 104 | 103 | 3,839.6 / 795.2 | 42% / 5% | 0 | 0/0/0/0 | 0 |
| 2 | 2.2% | 47% / — / 108 | 106 | 4,313.8 / 950.4 | 38% / 5% | 0 | 0/0/0/0 | 0 |
| 3 | 1.9% | 50% / 3.8% / 112 | 109 | 4,755.5 / 1,078.5 | 34% / 5% | 0 | 0/0/0/0 | 0 |
| 4 | 1.8% | 53% / 3.7% / 116 | 112 | 5,143.1 / 1,198.9 | 29% / 5% | 0 | 0/0/0/0 | 0 |
| 5 | 1.7% | 55% / 3.6% / 120 | 115 | 5,455.8 / 1,325.7 | 25% / 5% | 0 | 0/0/0/0 | 0 |
| 6 | 1.6% | 57% / 3.5% / 124 | 118 | 5,787.5 / 1,403.5 | 24% / 5% | 0 | 0/0/0/0 | 0 |
| 7 | 1.5% | 59% / 3.1% / 127 | 120 | 6,020.7 / 1,497.2 | 23% / 5% | 0 | 0/0/0/0 | 0 |
| 8 | 1.5% | 60% / 2.7% / 130 | 122 | 6,263.3 / 1,580.4 | 22% / 5% | 0 | 0/0/0/0 | 0 |
| 9 | 1.4% | 61% / 2.4% / 133 | 124 | 6,419.9 / 1,630.9 | 22% / 5% | 0 | 0/0/0/0 | 0 |
| 10 | 1.4% | 62% / 2.3% / 136 | 126 | 6,580.4 / 1,670.6 | 22% / 5% | 0 | 0/0/0/0 | **1** |

# O4 — Distribution Trap

External referrals and paid acquisition remain 40%–48% of activity and are modeled as necessary to avoid a 12% user decline. Direct share remains below 70%. Marketing requirements and lower ad reach compress operating margin.

### Financial schedule

| P/end | Impression / price growth | Ad / data / consumer revenue | Total | GM / op. margin | CoR / RD / SM / GA | NI | D&A / capex | ΔNWC / net investment | Owner cash / margin | NWC / long assets / IC | SBC |
|---|---|---|---:|---|---|---:|---|---|---|---|---:|
| 1 / 2027-11-10 | (3.0%) / 20.0% | 3,402.5 / 80.0 / 60.0 | 3,542.5 | 91.0% / 24.0% | 318.8 / 1,115.5 / 901.9 / 356.0 | 671.7 | 15.9 / 6.4 | 48.0 / 38.4 | 633.2 / 17.9% | 538.5 / 66.6 / 605.0 | 460.5 |
| 2 / 2028-11-10 | (3.0%) / 7.0% | 3,531.4 / 72.0 / 61.2 | 3,664.6 | 90.5% / 22.0% | 348.1 / 1,179.8 / 953.9 / 376.5 | 620.8 | 15.4 / 6.6 | 22.2 / 13.4 | 607.4 / 16.6% | 560.7 / 57.8 / 618.5 | 458.1 |
| 3 / 2029-11-10 | (2.0%) / 6.0% | 3,668.5 / 64.8 / 62.4 | 3,795.7 | 90.0% / 20.0% | 379.6 / 1,248.8 / 1,009.7 / 398.5 | 576.9 | 14.4 / 7.2 | 23.8 / 16.6 | 560.3 / 14.8% | 584.5 / 50.6 / 635.1 | 455.5 |
| 4 / 2030-11-10 | (1.0%) / 5.0% | 3,813.4 / 61.6 / 63.0 | 3,938.0 | 89.5% / 18.0% | 413.5 / 1,323.4 / 1,069.9 / 422.3 | 531.6 | 13.4 / 7.9 | 25.9 / 20.3 | 511.3 / 13.0% | 610.4 / 45.0 / 655.4 | 452.9 |
| 5 / 2031-11-10 | (1.0%) / 4.0% | 3,926.2 / 61.6 / 63.7 | 4,051.5 | 89.0% / 17.0% | 445.7 / 1,371.0 / 1,108.5 / 437.6 | 516.6 | 12.2 / 8.5 | 21.6 / 18.0 | 498.6 / 12.3% | 632.0 / 41.4 / 673.4 | 445.7 |
| 6 / 2032-11-10 | 0.0% / 3.0% | 4,044.0 / 61.6 / 64.3 | 4,169.9 | 88.5% / 16.0% | 479.5 / 1,420.9 / 1,148.8 / 453.5 | 500.4 | 11.7 / 9.2 | 22.6 / 20.1 | 480.2 / 11.5% | 654.7 / 38.9 / 693.6 | 437.8 |
| 7 / 2033-11-10 | 0.0% / 2.0% | 4,124.9 / 61.6 / 65.0 | 4,251.4 | 88.5% / 16.0% | 488.9 / 1,448.7 / 1,171.3 / 462.3 | 510.2 | 11.1 / 9.8 | 17.1 / 15.8 | 494.4 / 11.6% | 671.7 / 37.6 / 709.3 | 425.1 |
| 8 / 2034-11-10 | 0.0% / 1.5% | 4,186.8 / 61.6 / 65.6 | 4,313.9 | 88.5% / 16.0% | 496.1 / 1,470.0 / 1,188.5 / 469.1 | 517.7 | 10.8 / 10.4 | 14.2 / 13.8 | 503.9 / 11.7% | 685.9 / 37.2 / 723.1 | 431.4 |
| 9 / 2035-11-10 | 0.0% / 1.0% | 4,228.6 / 61.6 / 66.3 | 4,356.5 | 88.5% / 16.0% | 501.0 / 1,484.5 / 1,200.2 / 473.8 | 522.8 | 10.9 / 10.9 | 11.1 / 11.1 | 511.7 / 11.7% | 697.0 / 37.2 / 734.2 | 435.6 |
| 10 / 2036-11-10 | 0.0% / 1.0% | 4,270.9 / 61.6 / 66.9 | 4,399.4 | 88.5% / 16.0% | 505.9 / 1,499.1 / 1,212.0 / 478.4 | 527.9 | 11.0 / 11.0 | 6.9 / 6.9 | 521.1 / 11.8% | 703.9 / 37.2 / 741.1 | 439.9 |

Owner-cash bridge at P1: `671.7 + 15.9 − 6.4 − 48.0 = 633.2`. Other reinvestment, borrowing, interest and debt are zero.

### Partition tests

| P | Data % | Direct % / 3y growth / index | Content | Ad / OCF | External / avoided decline | Formal | O5/O1/O2/O4 | O4 pass |
|---:|---:|---|---:|---|---|---:|---|---:|
| 1 | 2.3% | 42% / — / 100 | 100 | 3,402.5 / 633.2 | 48% / 12% | 0 | 0/0/0/0 | 0 |
| 2 | 2.0% | 43% / — / 99 | 100 | 3,531.4 / 607.4 | 47% / 12% | 0 | 0/0/0/0 | 0 |
| 3 | 1.7% | 44% / (0.7%) / 98 | 99 | 3,668.5 / 560.3 | 46% / 12% | 0 | 0/0/0/0 | 0 |
| 4 | 1.6% | 45% / (0.7%) / 98 | 99 | 3,813.4 / 511.3 | 45% / 12% | 0 | 0/0/0/0 | 0 |
| 5 | 1.5% | 46% / (0.3%) / 98 | 98 | 3,926.2 / 498.6 | 44% / 12% | 0 | 0/0/0/1 | **1** |
| 6 | 1.5% | 47% / 0.0% / 98 | 98 | 4,044.0 / 480.2 | 43% / 12% | 0 | 0/0/0/0 | 0 |
| 7 | 1.4% | 48% / 0.0% / 98 | 98 | 4,124.9 / 494.4 | 42% / 12% | 0 | 0/0/0/0 | 0 |
| 8 | 1.4% | 49% / 0.0% / 98 | 98 | 4,186.8 / 503.9 | 41% / 12% | 0 | 0/0/0/0 | 0 |
| 9 | 1.4% | 50% / 0.0% / 98 | 98 | 4,228.6 / 511.7 | 40% / 12% | 0 | 0/0/0/0 | 0 |
| 10 | 1.4% | 50% / 0.0% / 98 | 98 | 4,270.9 / 521.1 | 40% / 12% | 0 | 0/0/0/1 | **1** |

# O5 — Platform Erosion

The direct-user and content indices both fall more than 20% below prior peaks for two consecutive endpoints, accompanied by declining advertising revenue. O5 passes at P3 and remains the assigned enduring-impairment state. Revenue later stabilizes, but the network does not recover to its earlier level.

### Financial schedule

| P/end | Impression / price growth | Ad / data / consumer revenue | Total | GM / op. margin | CoR / RD / SM / GA | NI | D&A / capex | ΔNWC / net investment | Owner cash / margin | NWC / long assets / IC | SBC |
|---|---|---|---:|---|---|---:|---|---|---|---|---:|
| 1 / 2027-11-10 | (15.0%) / 20.6% | 2,996.7 / 50.0 / 50.0 | 3,096.7 | 90.0% / 15.0% | 309.7 / 1,091.6 / 882.6 / 348.4 | 367.0 | 12.4 / 4.6 | 5.0 / (2.7) | 369.7 / 11.9% | 495.5 / 68.4 / 563.9 | 433.5 |
| 2 / 2028-11-10 | (12.0%) / 3.0% | 2,716.2 / 40.0 / 45.0 | 2,801.2 | 87.0% / 5.0% | 364.2 / 1,079.6 / 872.9 / 344.6 | 110.6 | 9.8 / 4.2 | (19.3) / (24.9) | 135.5 / 4.8% | 476.2 / 62.8 / 539.0 | 420.2 |
| 3 / 2029-11-10 | (10.0%) / 2.0% | 2,493.5 / 32.0 / 40.5 | 2,566.0 | 84.0% / (3.0%) | 410.6 / 1,049.2 / 848.3 / 334.9 | (77.0) | 7.7 / 3.8 | (14.3) / (18.2) | (58.8) / (2.3%) | 461.9 / 58.9 / 520.8 | 410.6 |
| 4 / 2030-11-10 | (8.0%) / 1.0% | 2,317.0 / 27.2 / 37.3 | 2,381.4 | 82.0% / (8.0%) | 428.7 / 1,007.3 / 814.4 / 321.5 | (190.5) | 6.0 / 2.9 | (33.2) / (36.3) | (154.2) / (6.5%) | 428.7 / 55.8 / 484.5 | 404.8 |
| 5 / 2031-11-10 | (6.0%) / 0.0% | 2,177.9 / 24.5 / 35.4 | 2,237.8 | 82.0% / (5.0%) | 402.8 / 915.0 / 739.8 / 292.0 | (111.9) | 4.5 / 2.2 | (25.8) / (28.1) | (83.8) / (3.7%) | 402.8 / 53.6 / 456.4 | 335.7 |
| 6 / 2032-11-10 | (4.0%) / 0.0% | 2,090.8 / 22.0 / 33.6 | 2,146.5 | 83.0% / (2.0%) | 364.9 / 857.5 / 693.3 / 273.7 | (42.9) | 3.9 / 2.1 | (16.4) / (18.2) | (24.8) / (1.2%) | 386.4 / 51.9 / 438.2 | 257.6 |
| 7 / 2033-11-10 | (3.0%) / 0.0% | 2,028.1 / 20.9 / 32.6 | 2,081.6 | 84.0% / 0.0% | 333.1 / 821.8 / 664.5 / 262.3 | — | 3.3 / 2.1 | (11.7) / (12.9) | 12.9 / 0.6% | 374.7 / 50.6 / 425.3 | 208.2 |
| 8 / 2034-11-10 | (2.0%) / 0.0% | 1,987.5 / 20.9 / 32.6 | 2,041.1 | 85.0% / 2.0% | 306.2 / 796.2 / 643.8 / 254.1 | 32.2 | 3.1 / 2.4 | (7.3) / (7.9) | 40.2 / 2.0% | 367.4 / 50.0 / 417.4 | 183.7 |
| 9 / 2035-11-10 | (1.0%) / 0.0% | 1,967.7 / 20.9 / 32.6 | 2,021.2 | 85.0% / 4.0% | 303.2 / 769.5 / 622.1 / 245.6 | 62.3 | 3.0 / 2.8 | (3.6) / (3.8) | 66.0 / 3.3% | 363.8 / 49.8 / 413.6 | 161.7 |
| 10 / 2036-11-10 | 0.0% / 0.0% | 1,967.7 / 20.9 / 32.6 | 2,021.2 | 85.0% / 5.0% | 303.2 / 760.0 / 614.4 / 242.5 | 75.8 | 3.0 / 3.0 | 0.0 / 0.0 | 75.8 / 3.8% | 363.8 / 49.8 / 413.6 | 161.7 |

Owner-cash bridge at P1: `367.0 + 12.4 − 4.6 − 5.0 = 369.7`. Working-capital releases partly cushion the operating losses; they are not revenue or an SBC add-back.

### Partition tests

| P | Data % | Direct % / 3y growth / index | Content | Ad / OCF | External / avoided decline | Formal | O5/O1/O2/O4 | O5 pass |
|---:|---:|---|---:|---|---|---:|---|---:|
| 1 | 1.6% | 38% / — / 82 | 85 | 2,996.7 / 369.7 | 50% / 15% | 0 | 0/0/0/0 | 0 |
| 2 | 1.4% | 34% / — / 65 | 70 | 2,716.2 / 135.5 | 55% / 18% | 0 | 0/0/0/0 | 0 |
| 3 | 1.2% | 30% / (20.6%) / 50 | 55 | 2,493.5 / (58.8) | 60% / 20% | 0 | 1/0/0/0 | **1** |
| 4 | 1.1% | 27% / (22.6%) / 38 | 42 | 2,317.0 / (154.2) | 65% / 22% | 0 | 1/0/0/0 | **1** |
| 5 | 1.1% | 25% / (21.0%) / 32 | 35 | 2,177.9 / (83.8) | 68% / 25% | 0 | 1/0/0/0 | **1** |
| 6 | 1.0% | 24% / (17.6%) / 28 | 30 | 2,090.8 / (24.8) | 70% / 25% | 0 | 1/0/0/0 | **1** |
| 7 | 1.0% | 23% / (13.0%) / 25 | 27 | 2,028.1 / 12.9 | 72% / 25% | 0 | 1/0/0/0 | **1** |
| 8 | 1.0% | 22% / (10.4%) / 23 | 25 | 1,987.5 / 40.2 | 73% / 25% | 0 | 1/0/0/0 | **1** |
| 9 | 1.0% | 22% / (7.7%) / 22 | 24 | 1,967.7 / 66.0 | 74% / 25% | 0 | 1/0/0/0 | **1** |
| 10 | 1.0% | 22% / (4.2%) / 22 | 24 | 1,967.7 / 75.8 | 74% / 25% | 0 | 1/0/0/0 | **1** |

# O6 — Corporate Failure

The representative path assumes a formal court-supervised event at P4. Negative owner cash consumes the separately added excess assets. The residual operating estate at the event—$60.0 million NWC plus $64.2 million long-lived operating assets—is assigned to employees, vendors, legal claims and shutdown costs, leaving **zero common recovery**, a labeled judgment.

### Pre-event schedule

| P/end | Revenue | CoR / RD / SM / GA | Operating income | NI | D&A / capex | ΔNWC / net investment | Owner cash | NWC / long assets / IC |
|---|---:|---|---:|---:|---|---|---:|---|
| 1 / 2027-11-10 | 2,279.2 | 273.5 / 1,210.5 / 978.7 / 386.3 | (569.8) | (569.8) | 9.1 / 2.3 | (80.2) / (87.0) | **(482.8)** | 410.3 / 69.3 / 479.5 |
| 2 / 2028-11-10 | 1,400.0 | 280.0 / 1,019.9 / 824.6 / 325.5 | (1,050.0) | (1,050.0) | 4.2 / 0.7 | (102.3) / (105.8) | **(944.2)** | 308.0 / 65.8 / 373.8 |
| 3 / 2029-11-10 | 700.0 | 210.0 / 822.5 / 665.0 / 262.5 | (1,260.0) | (1,260.0) | 1.4 / — | (133.0) / (134.4) | **(1,125.6)** | 175.0 / 64.4 / 239.4 |
| 4 / 2030-11-10 | 200.0 | 100.0 / 611.0 / 494.0 / 195.0 | (1,200.0) | (1,200.0) | 0.2 / — | (115.0) / (115.2) | **(1,084.8)** | 60.0 / 64.2 / 124.2 |

P5–P10 common receipts are zero. There is no terminal value. The estate balances are frozen for test presentation only and are not common recovery.

Owner-cash bridge at P1: `(569.8) NI + 9.1 − 2.3 − (80.2 WC release) = (482.8)`.

### Partition tests

This forecast temporarily satisfies the O5 operating-erosion test at P2–P3. That is not an overlap error: the formal P4 event is tested first and overrides O5, assigning the complete path to O6.

| P | Direct index | Content index | Ad revenue / OCF | External / avoided decline | Formal | O5 test | O6 pass |
|---:|---:|---:|---|---|---:|---:|---:|
| 1 | 75 | 75 | 2,239.2 / (482.8) | 55% / 20% | 0 | 0 | 0 |
| 2 | 50 | 50 | 1,344.0 / (944.2) | 65% / 30% | 0 | 1 | 0 |
| 3 | 30 | 30 | 672.0 / (1,125.6) | 75% / 40% | 0 | 1 | 0 |
| 4 | 10 | 10 | 192.0 / (1,084.8) | 85% / 60% | **1** | 1 | **1** |
| 5–10 | 0 | 0 | — / — | — | **1** | subordinate | **1** |

# Terminal economics

P10 total revenue growth is 4.06%, 3.52%, 2.46%, 0.99% and 0.00% in O1–O5, respectively. Each is within one percentage point of its terminal growth rate.

| ID | `g` | Terminal revenue | Operating margin | NI | D&A | Capex | NWC / ΔNWC | Net reinvestment | Owner cash | Reinvestment rate | `g / reinvestment` | Balance-sheet incremental return |
|---|---:|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|---:|
| O1 | 3.5% | 15,715.7 | 47.0% | 5,539.8 | 55.0 | 86.4 | 1,885.9 / 63.8 | 95.2 | 5,444.6 | 1.7% | 203.7% | 196.8% |
| O2 | 3.0% | 10,894.3 | 42.0% | 3,431.7 | 38.1 | 54.5 | 1,361.8 / 39.7 | 56.0 | 3,375.7 | 1.6% | 183.8% | 178.5% |
| O3 | 2.5% | 6,951.2 | 33.0% | 1,720.4 | 24.3 | 31.3 | 903.7 / 22.0 | 29.0 | 1,691.4 | 1.7% | 148.4% | 144.7% |
| O4 | 1.0% | 4,443.4 | 16.0% | 533.2 | 11.1 | 13.3 | 710.9 / 7.0 | 9.3 | 523.9 | 1.7% | 57.6% | 57.0% |
| O5 | 0.0% | 2,021.2 | 5.0% | 75.8 | 3.0 | 3.0 | 363.8 / — | — | 75.8 | 0.0% | 0.0% | 0.0% |

The terminal incremental returns in O1–O4 exceed `r`. The permitted justification is the research-stage **structural community network effect**, with the additional **outcome-dependent proprietary data and evidence base** in O1. No other claimed advantage supports terminal excess returns.

These returns should not be read as conventional physical-capital ROIC. Reddit expenses cloud infrastructure and most product development, so the GAAP operating balance sheet omits much accumulated economic investment. The TTM pretax operating-income/average-NOA proxy was 181.5%; similarly high modeled incremental returns are mechanically consistent with that asset-light accounting, but highly sensitive to network durability, hosting costs and required marketing.

O5 assigns no terminal growth or incremental excess return after erosion. O6 has no terminal value.

# Valuation and sensitivities

| ID | PV P1–P10 owner cash | Terminal value at P10 | PV terminal | Excess assets | Unfloored equity | Reported equity | Per share | Net-borrowing-zero value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 17,839.4 | 92,437.5 | 37,676.6 | 2,533.4 | 58,049.4 | 58,049.4 | **$281.42** | $281.42 |
| O2 | 12,306.9 | 52,827.9 | 21,532.1 | 2,533.4 | 36,372.5 | 36,372.5 | **$176.33** | $176.33 |
| O3 | 7,825.5 | 24,549.1 | 10,006.0 | 2,533.4 | 20,364.9 | 20,364.9 | **$98.73** | $98.73 |
| O4 | 3,420.2 | 6,244.9 | 2,545.4 | 2,533.4 | 8,499.0 | 8,499.0 | **$41.20** | $41.20 |
| O5 | 317.5 | 807.2 | 329.0 | 2,533.4 | 3,179.9 | 3,179.9 | **$15.42** | $15.42 |
| O6 | (2,847.9) | — | — | 2,533.4 | **(314.5)** | **0.0** | **$0.00** | $0.00 |

The net-borrowing-zero values equal the base values because `L=0%`.

The pre-fade sensitivity holds P5 consolidated growth, margin, capex, D&A, tax and NWC ratios through P10; terminal growth and the terminal capex spread still normalize.

| ID | `r − 100 bp` | Base `r=9.39%` | `r + 100 bp` | P5 ratios held through P10 |
|---|---:|---:|---:|---:|
| O1 | $345.09 | **$281.42** | $236.56 | $366.14 |
| O2 | $210.98 | **$176.33** | $151.23 | $191.38 |
| O3 | $114.37 | **$98.73** | $87.08 | $102.51 |
| O4 | $44.93 | **$41.20** | $38.26 | $43.33 |
| O5 | $15.80 | **$15.42** | $15.12 | $10.90 |
| O6 | $0.00 | **$0.00** | $0.00 | $0.00 |

The main unresolved model risks are the undisclosed split and economics of other revenue; advertiser cohort retention and conversion; the valuation-allowance release and eventual cash tax rate; logged-in/app conversion; cloud renewal economics after 2029; and whether the network and data barriers actually sustain the unusually high incremental returns.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Data Tollgate | 8% | **$281.42** |
| O2 | Direct Habit | 28% | **$176.33** |
| O3 | Profitable Core | 42% | **$98.73** |
| O4 | Distribution Trap | 15% | **$41.20** |
| O5 | Platform Erosion | 6% | **$15.42** |
| O6 | Corporate Failure | 1% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$120.46** |