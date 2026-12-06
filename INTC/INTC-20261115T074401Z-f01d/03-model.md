**Constants —** `r = 9.5600% = 5.1500% + 4.4100%`: the 5.15% nominal 10-year Treasury par yield observed November 13, 2026 ([U.S. Treasury, Daily Treasury Par Yield Curve, 11/13/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) plus Damodaran’s 4.41% November 1, 2026 implied U.S. ERP, trailing 12 months with adjusted payout ([Damodaran, “Equity Risk Premiums,” current update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date **November 15, 2026**; **5,378 million** diluted shares; **$52.803 billion** excess assets, comprising $44.005 billion excess cash/short-term investments and $8.798 billion equity investments at carrying amount; `L = $50.134bn debt / $142.040bn operating invested capital = 35.295691%`; schedules are **USD billions except per-share amounts and percentages**.

# Intel Corporation — Model stage

## Result

The probability-weighted scenario value is **$16.92 per INTC share**. This is a scenario value, not a statistical expectation, market-price comparison, consensus estimate, or reverse DCF.

| ID | Outcome | Probability | Per-share value | Value with net borrowing zero |
|---|---|---:|---:|---:|
| O1 | External scale | 18% | **$28.42** | $23.03 |
| O2 | Product engine | 32% | **$21.89** | $19.56 |
| O3 | Fab-lite reset | 25% | **$18.71** | $17.21 |
| O4 | Capital drag | 20% | **$0.59** | **$0.00**; unfloored $(2.46) |
| O5 | Forced restructuring | 5% | **$0.00** | $0.00 |
|  | **Probability-weighted value** | **100%** | **$16.92** |  |

No outcome definition or probability from the weigh stage changed. The values above are being assigned for the first time.

## Evidence convention and sources

- **[S]** sourced fact.
- **[D]** calculation reproduced from sourced inputs.
- **[J]** disclosed modeling judgment.
- Sources were retrieved November 15, 2026, approximately 02:30 CST.

Primary sources:

- **P1 — SEC, Intel Corporation, Form 10-Q for the quarter ended September 26, 2026.** [Filing](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm). Locators: statements of operations pp. 3–4; balance sheet p. 5; cash flows pp. 6–7; Notes 2, 4, 5, 9, 11 and 14; MD&A pp. 31–45.
- **P2 — SEC, Intel Corporation, Form 10-Q for the quarter ended June 27, 2026.** [Filing](https://www.sec.gov/Archives/edgar/data/50863/000005086326000157/intc-20260627.htm). Locators: cash flows pp. 6–7, used with P1 to derive the latest-quarter D&A and gross capex run rates.
- **P3 — Intel, “Intel Reports Third-Quarter 2026 Financial Results.”** [Release](https://www.intc.com/news-events/press-releases/detail/1786/intel-reports-third-quarter-2026-financial-results). Locators: Q3 results, Business Unit Summary and Business Outlook.
- **P4 — Intel, “Comments from CEO Lip-Bu Tan and CFO Dave Zinsner,” Q3 2026 prepared remarks.** [Prepared remarks](https://d1io3yog0oux5.cloudfront.net/_5bcd8acc7e1b5c73a62283d752dd0b96/intel/db/887/9273/prepared_remarks/Q3%2726_Prepared_Remarks.pdf). Locators: DCAI, CCPG, Foundry, capacity build-out and outlook.
- **P5 — SEC, Intel Corporation, 2025 Form 10-K.** [Filing](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm). Locators: strategy pp. 4–5; MD&A; Risk Factors pp. 39–40; financial statements and debt, tax, segment and manufacturing-asset notes.
- **P6 — Congressional Budget Office, “The Budget and Economic Outlook: 2026 to 2036.”** [Report](https://www.cbo.gov/publication/62105). Locator: Appendix D, Table D-1.
- Fiscal 2021–2024 history comes from Intel’s corresponding SEC annual reports cited in the research stage.

The reproducible decimal-arithmetic model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/INTC/INTC-20261115T074401Z-f01d/workings/03-model-dcf.ps1). Its probability check returned exactly `1.000000000000`.

## Opening operating balance sheet and financing

The September 26 operating balance sheet is derived as follows [P1; D]:

| Calculation | Amount |
|---|---:|
| Total assets | 228.574 |
| Less excess liquid assets | (44.005) |
| Less equity investments | (8.798) |
| Less restricted cash | (0.552) |
| Operating assets, including $10bn minimum operating cash | **175.219** |
| Total liabilities | 97.018 |
| Less debt | (50.134) |
| Less escrow-share derivative liability | (13.705) |
| Operating liabilities | **33.179** |
| Opening operating invested capital | **142.040** |
| Debt / invested capital, `L` | **35.295691%** |

The operating balance-sheet components used in the roll-forward are $3.590 billion non-cash working capital, $105.314 billion net PP&E and $33.136 billion other net operating assets, the last category including the $10 billion minimum operating cash balance.

Debt principal is $51.235 billion versus a $50.134 billion carrying amount. Principal maturities are $3.826 billion in 2027, $3.173 billion in 2028, $3.288 billion in 2029, $2.750 billion in 2030 and $38.198 billion thereafter [P1 Note 11; P5 Note 13]. Existing debt is assumed refinanced through the modeled interest path. Intel reported $15 billion of undrawn revolving capacity and issued 2026 notes with coupons from 4.65% to 6.20% [P1, Liquidity and Capital Resources].

For O1–O4, every period’s net borrowing equals `35.295691% × (capex − D&A + Δworking capital + other reinvestment)`. The remaining financing is borne by owners and discounted at `r`, with no increase in share count. O5 assumes no new borrowing because loss of practical financing is part of that outcome’s mechanism.

## Period 1 construction and comparison

Period 1 ends November 15, 2027. Only receipts after the valuation date are counted. The remaining 41 days of Intel’s guided Q4 contribute:

`$15.5bn midpoint × 41 / 91 = $6.983516bn`.

Intel has supplied no numerical 2027 consolidated revenue guidance. The remainder of period 1 therefore uses the outcome-specific segment run rates shown below.

Latest-quarter annualized figures are [P1, P2; D]:

- Revenue: `$16.513bn × 4 = $66.052bn`.
- D&A: `[(8.933 + 0.659) − (5.891 + 0.469)] × 4 = $12.928bn`.
- Gross capex: `[(10.216 + 1.618) − (6.192 + 1.423)] × 4 = $16.876bn`.
- Gross margin: 43.0%.
- Effective tax rate: 11.6%.

Intel’s Q4 GAAP guidance is $15–$16 billion revenue, 37.1% gross margin and a 31% tax rate; non-GAAP tax guidance is 11% [P3, Business Outlook].

| Metric | Guidance or comparable annualization | Q3 annualized run rate | Management target or signed commitment | O1 | O2 | O3 | O4 | O5 |
|---|---:|---:|---|---:|---:|---:|---:|---:|
| Revenue | $60–$64; midpoint $62 | 66.052 | No signed minimum; Fab 28 reduces Q4 revenue about $0.3bn; PC contraction and strong server demand are opposing drivers | 68.00 | 67.00 | 63.80 | 60.70 | 58.50 |
| Gross margin | 37.1% | 43.0% | Fab 28 reduces Q4 margin about 200 bp; no 2027 numerical target | 40.0% | 39.0% | 38.0% | 36.0% | 32.0% |
| Gross capex | None | 16.876 | $19.6bn committed, substantial majority due within 12 months | 30.00 | 28.00 | 24.00 | 30.00 | 9.36 |
| D&A | None | 12.928 | No numerical target | 13.00 | 13.00 | 13.00 | 13.00 | 11.70 |
| Tax | 31% GAAP; 11% non-GAAP | 11.6% | Domestic losses currently receive no tax benefit | 12%; $0.58bn | 12%; $0.45bn | 12%; $0.30bn | 12% assumption, $0 tax on loss | 0% benefit |

The implied post-Q4 annual revenue run rates are $68.738 billion for O1, $67.611 billion for O2, $64.006 billion for O3, $60.514 billion for O4 and $58.036 billion for O5 [D].

Period-1 deviations requiring explanation:

- O1–O3 exceed the annualized Q4 midpoint by more than 2%. They retain the guided Q4 stub but assume DCAI’s supply-constrained demand and custom-silicon growth outweigh the client contraction during the following 324 days. Q3 DCAI revenue was $7.318 billion, up 78% year over year, with a 42% segment operating margin; client units remained weak [P1 Note 2 and MD&A].
- O5 is 11.4% below the Q3 revenue run rate because financing failure, customer caution and product erosion are the outcome’s causal mechanism.
- O3–O5 gross margins are more than 10% below the Q3 rate. O3 includes utilization and outsourcing-transition costs; O4 retains underloaded manufacturing; O5 combines lost utilization and distressed purchasing.
- Every period-1 capex value differs from the Q3 run rate by more than 10%. O1, O2 and O4 reflect the $19.6 billion binding capex commitments plus continuing Intel 3/18A/14A orders. O3 begins curtailment but cannot cancel all committed spending. O5 cuts capex below D&A because lenders cease supporting successor-node investment.
- The 12% normalized tax assumption differs materially from Q4’s 31% GAAP guide but is anchored to Q3’s 11.6% actual rate and management’s 11% long-term non-GAAP rate. No tax benefit is recognized on modeled losses.
- Cash generated or spent from September 27 through November 15 is treated as already realized and retained within the $10 billion operating-cash balance. It is not counted as a future receipt. Because no November 15 balance sheet exists, the filed $52.803 billion excess-asset amount and September 26 `L` are held unchanged; this is a stated timing limitation [J].

## Assumption register

| Assumption | Definition, values and outcomes | Primary evidence and uncertainty |
|---|---|---|
| Consolidated revenue | CCPG + DCAI + external Foundry + All Other. Internal Foundry transfers are excluded. | P1 Note 2 says Foundry is substantially intersegment and reports $411m Q3 external revenue, chiefly a non-recurring contract. Segment growth thereafter is [J]. |
| Gross margin and operating expenses | Outcome paths shown in the schedules. Period-10 gross margins are 52%, 48%, 48% and 44% for O1–O4. | Intel’s 2021–2025 gross-margin range was 32.66%–55.45%; Q3 2026 was 43%. O1 remains below the 2021 peak; O2/O3 assume product-cost recovery; O4 assumes delayed utilization recovery. |
| SBC | Included in operating expense and net income; 4% of revenue in period 1, fading to 3% by periods 7–10. Never added back. | 2021–2025 SBC/revenue ranged from 2.58% to 6.42%; Q3 2026 SBC was $586m. Exact future grant economics are uncertain. |
| D&A | Period-1 $13bn for O1–O4; terminal ratios 18%, 19%, 12% and 21%. | Historical D&A/revenue ranged from 14.92% to 22.15%. O3 falls below that range only after the fab-lite asset reset. |
| Gross capex | Period-1 amounts above; terminal ratios 23%, 20%, 13% and 24%. Incentives are not netted. | Historical gross capex/revenue ranged from 25.73% to 47.48%; P1 reports $19.6bn commitments. O3’s 13% is an outcome-specific consequence of outsourcing. |
| Working capital | Ending non-cash NWC equals 6% of revenue in O1/O2, 5% in O3 and 7% in O4. Investment is the annual change. | Opening NWC is $3.590bn, about 6.0% of TTM revenue. Historical annual investment/revenue ranged from negative 2.61% to positive 4.19%. |
| Other reinvestment | Period 1 includes up to $2.25bn Classiq consideration. O3 additionally includes transition cash costs; O4 includes continuing supply/factory commitments. Terminal ratios are 1%, 1%, 0.75% and 1%. | P1 Note 9 discloses $1.9bn plus up to $350m; Note 14 discloses $5.3–$6.1bn substrate funding, about $3.3bn by end-2027. Closing method and exact transition payments remain uncertain. |
| O3 impairment | Period 2 writes down one-third of opening net PP&E: `$105.314bn / 3 = $35.105bn`. It reduces PP&E and invested capital but is excluded from normalized NI and owner cash. | P5 Risk Factors pp. 39–40 says a 14A exit would cause significant material Foundry impairments but gives no amount. One-third is a labeled central judgment, not company guidance. |
| Tax | 12% initially, fading to 15% in O1/O2/O4 and 16% in O3; no benefit on pretax losses. | P1 states Intel could not benefit from its domestic loss because of the valuation allowance. P3 gives 11% long-term non-GAAP tax guidance. |
| NCI | 5.7% of positive consolidated net income; zero assumed on consolidated losses. | Q3 NCI was $200m on $3.520bn consolidated NI, chiefly Arizona SCIP [P1, MD&A pp. 41–42]. Future subsidiary mix is uncertain. |
| Interest | Opening debt charged at 2.6%, 3.0%, 3.4%, 3.8%, 4.2%, 4.5%, 4.7%, 4.9%, 5.0%, 5.0%. | Q3 expensed interest was $324m; new-note coupons range from 4.65% to 6.20%. The path reflects gradual refinancing, not a credit spread estimated from market prices. |
| Financing | O1–O4 net borrowing equals `L × net investment`; O5 has none. | Required policy calculation from P1’s latest balance sheet. Intel’s $15bn revolvers support near-term capacity but do not establish an outcome-specific long-run lender share. |
| Excess assets | $44.005bn liquid excess plus $8.798bn equity investments; income and gains from both are excluded from forecast earnings. | P1 balance sheet and investment note. The liquid amount is an upper bound because geographic availability and commitment funding are not fully disclosed. |
| Terminal growth | 2.5% for O1–O3 and 2.0% for O4. | [J] below CBO’s approximately 3.8% 2035–2036 nominal GDP growth and no higher than long-run inflation plus modest real growth [P6, Table D-1]. |
| Shares | 5,315m October 23 cover shares plus 63m Q3 treasury-stock-method increment; held constant. | P1 cover and EPS note. Conditional government warrants are excluded because they are not currently exercisable. |
| O5 recovery | Zero common recovery after period 2. | [J] No primary evidence establishes positive common recovery in the forced-financing mechanism. The $52.803bn excess assets enter the estate at carrying amount but are not added again after senior debt, operating claims, NCI and exit obligations. |

Intel’s five-year history is unfavorable evidence for terminal capital returns: gross capex exceeded D&A by $56.4 billion while revenue declined by $26.2 billion [D from Intel’s 2021–2025 filings]. The positive O2/O3 terminal marginal returns therefore require a genuine mechanism change, not simple continuation.

# Outcome schedules

## O1 — External scale

External Foundry revenue rises from $2.0 billion in period 1 to $17.1 billion in period 10 as 18A-P/14A engagements become recurring production. DCAI remains the largest contributor, while capex stays heavy. Owner cash is negative through period 3 and becomes positive in period 4.

### Revenue and income

| P | End date | CCPG | DCAI | External Foundry | Other | Revenue | GM | OpEx | EBIT | Interest | Pretax | Tax | NCI | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 28.00 | 35.00 | 2.00 | 3.00 | 68.00 | 40.0% | 21.08 | 6.12 | 1.30 | 4.82 | 0.58 | 0.24 | 4.00 |
| 2 | 2028-11-15 | 28.84 | 40.25 | 3.60 | 3.09 | 75.78 | 43.0% | 23.11 | 9.47 | 1.71 | 7.76 | 1.01 | 0.38 | 6.37 |
| 3 | 2029-11-15 | 29.99 | 45.08 | 5.76 | 3.18 | 84.02 | 45.0% | 25.20 | 12.60 | 2.15 | 10.46 | 1.46 | 0.51 | 8.48 |
| 4 | 2030-11-15 | 31.19 | 49.59 | 8.06 | 3.28 | 92.12 | 47.0% | 27.64 | 15.66 | 2.58 | 13.08 | 1.96 | 0.63 | 10.48 |
| 5 | 2031-11-15 | 32.29 | 53.56 | 10.48 | 3.38 | 99.70 | 48.5% | 29.91 | 18.44 | 3.01 | 15.43 | 2.31 | 0.75 | 12.37 |
| 6 | 2032-11-15 | 33.25 | 56.77 | 12.58 | 3.48 | 106.08 | 49.5% | 31.82 | 20.69 | 3.36 | 17.32 | 2.60 | 0.84 | 13.89 |
| 7 | 2033-11-15 | 34.25 | 59.61 | 14.47 | 3.58 | 111.91 | 50.5% | 33.57 | 22.94 | 3.64 | 19.30 | 2.90 | 0.94 | 15.47 |
| 8 | 2034-11-15 | 35.11 | 61.99 | 15.91 | 3.69 | 116.70 | 51.0% | 35.01 | 24.51 | 3.93 | 20.58 | 3.09 | 1.00 | 16.50 |
| 9 | 2035-11-15 | 35.99 | 63.85 | 16.71 | 3.80 | 120.35 | 51.5% | 36.10 | 25.87 | 4.14 | 21.74 | 3.26 | 1.05 | 17.42 |
| 10 | 2036-11-15 | 36.88 | 65.45 | 17.13 | 3.90 | 123.35 | 52.0% | 37.01 | 27.14 | 4.27 | 22.87 | 3.43 | 1.11 | 18.33 |

### Owner cash and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinvest. | Net borrowing | Owner cash | NWC | Net PP&E | Other op. net | Debt | Invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13.00 | 30.00 | 0.49 | 2.25 | 6.97 | **(8.78)** | 4.08 | 122.31 | 35.39 | 57.10 | 161.78 |
| 2 | 13.64 | 28.80 | 0.47 | 1.52 | 6.05 | **(4.72)** | 4.55 | 137.47 | 36.90 | 63.15 | 178.92 |
| 3 | 15.12 | 26.89 | 0.49 | 1.26 | 4.77 | **(0.27)** | 5.04 | 149.23 | 38.16 | 67.92 | 192.44 |
| 4 | 16.58 | 25.79 | 0.49 | 1.11 | 3.81 | **3.49** | 5.53 | 158.44 | 39.27 | 71.73 | 203.24 |
| 5 | 17.95 | 24.92 | 0.45 | 1.00 | 2.98 | **6.91** | 5.98 | 165.42 | 40.26 | 74.71 | 211.67 |
| 6 | 19.09 | 25.46 | 0.38 | 1.06 | 2.76 | **8.83** | 6.36 | 171.79 | 41.33 | 77.47 | 219.48 |
| 7 | 20.14 | 26.30 | 0.35 | 1.12 | 2.69 | **10.54** | 6.71 | 177.94 | 42.44 | 80.16 | 227.10 |
| 8 | 21.01 | 26.84 | 0.29 | 1.17 | 2.57 | **11.78** | 7.00 | 183.78 | 43.61 | 82.73 | 234.39 |
| 9 | 21.66 | 27.68 | 0.22 | 1.20 | 2.63 | **12.61** | 7.22 | 189.80 | 44.81 | 85.36 | 241.83 |
| 10 | 22.20 | 28.37 | 0.18 | 1.23 | 2.68 | **13.43** | 7.40 | 195.96 | 46.05 | 88.03 | 249.41 |

Period-1 bridge: `4.00 + 13.00 − 30.00 − 0.49 − 2.25 + 6.97 = $(8.78)bn`.

Value: PV of periods 1–10 owner cash $21.932 billion + PV of terminal value $78.100 billion + excess assets $52.803 billion = $152.835 billion, or **$28.42 per share**. With net borrowing set to zero, value is **$23.03**.

## O2 — Product engine

No economic merchant-foundry scale develops. Products and custom silicon grow while external Foundry remains small. Capex and D&A remain high because Intel retains a predominantly internal manufacturing network.

### Revenue and income

| P | End date | CCPG | DCAI | External Foundry | Other | Revenue | GM | OpEx | EBIT | Interest | Pretax | Tax | NCI | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 28.00 | 35.00 | 1.00 | 3.00 | 67.00 | 39.0% | 21.11 | 5.03 | 1.30 | 3.72 | 0.45 | 0.19 | 3.09 |
| 2 | 2028-11-15 | 28.28 | 39.20 | 1.10 | 3.08 | 71.66 | 42.0% | 22.57 | 7.52 | 1.69 | 5.83 | 0.76 | 0.29 | 4.79 |
| 3 | 2029-11-15 | 29.13 | 42.73 | 1.19 | 3.15 | 76.20 | 44.0% | 24.00 | 9.52 | 2.07 | 7.45 | 1.04 | 0.37 | 6.05 |
| 4 | 2030-11-15 | 30.00 | 45.72 | 1.28 | 3.23 | 80.23 | 45.0% | 25.27 | 10.83 | 2.42 | 8.41 | 1.26 | 0.41 | 6.74 |
| 5 | 2031-11-15 | 30.75 | 48.46 | 1.36 | 3.31 | 83.89 | 46.0% | 26.42 | 12.16 | 2.75 | 9.41 | 1.41 | 0.46 | 7.54 |
| 6 | 2032-11-15 | 31.52 | 50.89 | 1.43 | 3.39 | 87.23 | 46.5% | 27.48 | 13.08 | 3.01 | 10.08 | 1.51 | 0.49 | 8.08 |
| 7 | 2033-11-15 | 32.31 | 52.92 | 1.50 | 3.48 | 90.21 | 47.0% | 28.42 | 13.98 | 3.19 | 10.80 | 1.62 | 0.52 | 8.65 |
| 8 | 2034-11-15 | 33.12 | 54.51 | 1.56 | 3.57 | 92.75 | 47.0% | 29.22 | 14.38 | 3.36 | 11.01 | 1.65 | 0.53 | 8.83 |
| 9 | 2035-11-15 | 33.94 | 55.87 | 1.61 | 3.66 | 95.08 | 47.5% | 29.95 | 15.21 | 3.47 | 11.75 | 1.76 | 0.57 | 9.41 |
| 10 | 2036-11-15 | 34.79 | 57.27 | 1.65 | 3.75 | 97.45 | 48.0% | 30.70 | 16.08 | 3.50 | 12.58 | 1.89 | 0.61 | 10.08 |

### Owner cash and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinvest. | Net borrowing | Owner cash | NWC | Net PP&E | Other op. net | Debt | Invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13.00 | 28.00 | 0.43 | 2.25 | 6.24 | **(8.35)** | 4.02 | 120.31 | 35.39 | 56.37 | 159.72 |
| 2 | 13.61 | 25.08 | 0.28 | 1.07 | 4.52 | **(3.51)** | 4.30 | 131.78 | 36.46 | 60.90 | 172.54 |
| 3 | 14.48 | 21.33 | 0.27 | 0.91 | 2.84 | **0.84** | 4.57 | 138.64 | 37.38 | 63.74 | 180.58 |
| 4 | 15.24 | 19.26 | 0.24 | 0.80 | 1.78 | **3.47** | 4.81 | 142.65 | 38.18 | 65.52 | 185.64 |
| 5 | 15.94 | 18.45 | 0.22 | 0.84 | 1.26 | **5.23** | 5.03 | 145.16 | 39.02 | 66.78 | 189.21 |
| 6 | 16.57 | 18.32 | 0.20 | 0.87 | 0.99 | **6.26** | 5.23 | 146.91 | 39.89 | 67.78 | 192.03 |
| 7 | 17.14 | 18.49 | 0.18 | 0.90 | 0.86 | **7.08** | 5.41 | 148.26 | 40.79 | 68.64 | 194.47 |
| 8 | 17.62 | 18.55 | 0.15 | 0.93 | 0.71 | **7.53** | 5.57 | 149.19 | 41.72 | 69.35 | 196.47 |
| 9 | 18.06 | 19.02 | 0.14 | 0.95 | 0.72 | **8.09** | 5.70 | 150.14 | 42.67 | 70.07 | 198.51 |
| 10 | 18.52 | 19.49 | 0.14 | 0.97 | 0.74 | **8.73** | 5.85 | 151.12 | 43.64 | 70.81 | 200.61 |

Period-1 bridge: `3.09 + 13.00 − 28.00 − 0.43 − 2.25 + 6.24 = $(8.35)bn`.

Value: PV of periods 1–10 owner cash $13.855 billion + PV of terminal value $51.080 billion + excess assets $52.803 billion = $117.737 billion, or **$21.89 per share**. With net borrowing set to zero, value is **$19.56**.

## O3 — Fab-lite reset

Intel fails to obtain economic 14A external volume and promptly resizes leading-edge manufacturing. Periods 1–2 contain substantial cash transition costs and a period-2 non-cash PP&E impairment. External Foundry revenue falls to $0.2 billion; lower capex eventually improves owner-cash conversion.

### Revenue and income

| P | End date | CCPG | DCAI | External Foundry | Other | Revenue | GM | OpEx | EBIT | Interest | Pretax | Tax | NCI | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 27.00 | 33.00 | 0.80 | 3.00 | 63.80 | 38.0% | 20.42 | 3.83 | 1.30 | 2.52 | 0.30 | 0.13 | 2.09 |
| 2 | 2028-11-15 | 25.65 | 33.00 | 0.20 | 3.00 | 61.85 | 36.0% | 21.03 | 1.24 | 1.66 | (0.42) | — | — | (0.42) |
| 3 | 2029-11-15 | 24.88 | 33.66 | 0.20 | 3.06 | 61.80 | 40.0% | 20.39 | 4.33 | 2.00 | 2.32 | 0.32 | 0.11 | 1.88 |
| 4 | 2030-11-15 | 25.13 | 35.01 | 0.20 | 3.12 | 63.46 | 44.0% | 20.31 | 7.61 | 2.27 | 5.34 | 0.80 | 0.26 | 4.28 |
| 5 | 2031-11-15 | 25.63 | 36.41 | 0.20 | 3.18 | 65.42 | 46.0% | 20.61 | 9.49 | 2.53 | 6.96 | 1.11 | 0.33 | 5.51 |
| 6 | 2032-11-15 | 26.14 | 37.86 | 0.20 | 3.25 | 67.45 | 47.0% | 20.91 | 10.79 | 2.72 | 8.07 | 1.29 | 0.39 | 6.40 |
| 7 | 2033-11-15 | 26.67 | 39.00 | 0.20 | 3.31 | 69.18 | 47.5% | 21.45 | 11.41 | 2.85 | 8.57 | 1.37 | 0.41 | 6.78 |
| 8 | 2034-11-15 | 27.20 | 40.17 | 0.20 | 3.38 | 70.95 | 48.0% | 21.99 | 12.06 | 2.98 | 9.08 | 1.45 | 0.43 | 7.19 |
| 9 | 2035-11-15 | 27.74 | 41.17 | 0.20 | 3.45 | 72.56 | 48.0% | 22.49 | 12.34 | 3.06 | 9.28 | 1.48 | 0.44 | 7.35 |
| 10 | 2036-11-15 | 28.30 | 42.20 | 0.20 | 3.51 | 74.22 | 48.0% | 23.01 | 12.62 | 3.08 | 9.53 | 1.53 | 0.46 | 7.55 |

### Owner cash and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinvest. | Net borrowing | Owner cash | NWC | Net PP&E | Other op. net | Debt | Invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13.00 | 24.00 | (0.40) | 4.00 | 5.15 | **(7.35)** | 3.19 | 116.31 | 37.14 | 55.29 | 156.64 |
| 2 | 11.75 | 16.08 | (0.10) | 6.19 | 3.68 | **(7.16)** | 3.09 | 85.54 | 43.32 | 58.96 | 131.95 |
| 3 | 9.89 | 9.89 | — | 2.47 | 0.87 | **0.28** | 3.09 | 85.54 | 45.79 | 59.84 | 134.42 |
| 4 | 8.25 | 8.25 | 0.08 | 0.95 | 0.37 | **3.61** | 3.17 | 85.54 | 46.74 | 60.20 | 135.46 |
| 5 | 7.85 | 7.85 | 0.10 | 0.49 | 0.21 | **5.13** | 3.27 | 85.54 | 47.24 | 60.41 | 136.05 |
| 6 | 8.09 | 8.09 | 0.10 | 0.51 | 0.21 | **6.00** | 3.37 | 85.54 | 47.74 | 60.62 | 136.65 |
| 7 | 8.30 | 8.30 | 0.09 | 0.52 | 0.21 | **6.39** | 3.46 | 85.54 | 48.26 | 60.84 | 137.26 |
| 8 | 8.51 | 8.87 | 0.09 | 0.53 | 0.34 | **6.56** | 3.55 | 85.89 | 48.79 | 61.18 | 138.23 |
| 9 | 8.71 | 9.43 | 0.08 | 0.54 | 0.48 | **6.47** | 3.63 | 86.62 | 49.34 | 61.66 | 139.58 |
| 10 | 8.91 | 9.65 | 0.08 | 0.56 | 0.49 | **6.66** | 3.71 | 87.36 | 49.89 | 62.15 | 140.97 |

Period-1 bridge: `2.09 + 13.00 − 24.00 − (−0.40) − 4.00 + 5.15 = $(7.35)bn` using unrounded inputs.

Value: PV of periods 1–10 owner cash $8.821 billion + PV of terminal value $39.001 billion + excess assets $52.803 billion = $100.624 billion, or **$18.71 per share**. With net borrowing set to zero, value is **$17.21**.

## O4 — Capital drag

Intel does not secure external scale and does not promptly resize. Revenue declines through period 6, while continuing investment raises debt. Owner cash remains negative throughout the explicit forecast; the small positive equity value is almost entirely the residual excess-asset cushion.

### Revenue and income

| P | End date | CCPG | DCAI | External Foundry | Other | Revenue | GM | OpEx | EBIT | Interest | Pretax | Tax | NCI | NI common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 26.00 | 31.00 | 0.70 | 3.00 | 60.70 | 36.0% | 20.64 | 1.21 | 1.30 | (0.09) | — | — | (0.09) |
| 2 | 2028-11-15 | 23.92 | 31.62 | 0.70 | 3.00 | 59.24 | 34.0% | 20.73 | (0.59) | 1.72 | (2.32) | — | — | (2.32) |
| 3 | 2029-11-15 | 22.72 | 31.62 | 0.70 | 3.00 | 58.04 | 34.0% | 20.61 | (0.87) | 2.16 | (3.03) | — | — | (3.03) |
| 4 | 2030-11-15 | 22.04 | 30.99 | 0.70 | 3.00 | 56.73 | 35.0% | 20.14 | (0.28) | 2.60 | (2.88) | — | — | (2.88) |
| 5 | 2031-11-15 | 21.60 | 30.68 | 0.70 | 3.00 | 55.98 | 36.0% | 19.87 | 0.28 | 3.02 | (2.74) | — | — | (2.74) |
| 6 | 2032-11-15 | 21.39 | 30.68 | 0.70 | 3.00 | 55.76 | 38.0% | 19.80 | 1.39 | 3.35 | (1.95) | — | — | (1.95) |
| 7 | 2033-11-15 | 21.39 | 30.98 | 0.70 | 3.03 | 56.10 | 40.0% | 19.63 | 2.80 | 3.59 | (0.78) | — | — | (0.78) |
| 8 | 2034-11-15 | 21.60 | 31.60 | 0.70 | 3.06 | 56.96 | 42.0% | 19.65 | 4.27 | 3.81 | 0.46 | 0.07 | 0.02 | 0.37 |
| 9 | 2035-11-15 | 22.03 | 32.24 | 0.70 | 3.09 | 58.06 | 43.0% | 19.74 | 5.23 | 3.94 | 1.29 | 0.19 | 0.06 | 1.03 |
| 10 | 2036-11-15 | 22.47 | 32.88 | 0.70 | 3.12 | 59.17 | 44.0% | 20.12 | 5.92 | 3.98 | 1.94 | 0.29 | 0.09 | 1.55 |

### Owner cash and operating balance sheet

| P | D&A | Capex | ΔWC | Other reinvest. | Net borrowing | Owner cash | NWC | Net PP&E | Other op. net | Debt | Invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13.00 | 30.00 | 0.66 | 3.00 | 7.29 | **(13.46)** | 4.25 | 122.31 | 36.14 | 57.43 | 162.70 |
| 2 | 12.74 | 28.44 | (0.10) | 1.78 | 6.13 | **(13.56)** | 4.15 | 138.01 | 37.91 | 63.56 | 180.07 |
| 3 | 12.48 | 24.96 | (0.08) | 1.16 | 4.78 | **(11.80)** | 4.06 | 150.49 | 39.07 | 68.34 | 193.63 |
| 4 | 12.20 | 21.56 | (0.09) | 0.85 | 3.57 | **(9.43)** | 3.97 | 159.85 | 39.93 | 71.91 | 203.75 |
| 5 | 12.04 | 18.47 | (0.05) | 0.56 | 2.45 | **(7.23)** | 3.92 | 166.29 | 40.48 | 74.37 | 210.69 |
| 6 | 11.71 | 16.73 | (0.02) | 0.56 | 1.96 | **(5.55)** | 3.90 | 171.31 | 41.04 | 76.33 | 216.25 |
| 7 | 11.78 | 15.15 | 0.02 | 0.56 | 1.39 | **(3.34)** | 3.93 | 174.67 | 41.60 | 77.72 | 220.21 |
| 8 | 11.96 | 14.24 | 0.06 | 0.57 | 1.03 | **(1.51)** | 3.99 | 176.95 | 42.17 | 78.75 | 223.11 |
| 9 | 12.19 | 13.93 | 0.08 | 0.58 | 0.85 | **(0.52)** | 4.06 | 178.70 | 42.75 | 79.60 | 225.51 |
| 10 | 12.43 | 14.20 | 0.08 | 0.59 | 0.86 | **(0.03)** | 4.14 | 180.47 | 43.35 | 80.46 | 227.96 |

Period-1 bridge: `(0.09) + 13.00 − 30.00 − 0.66 − 3.00 + 7.29 = $(13.46)bn`.

PV of explicit owner cash is negative $49.618 billion. The modeled terminal value is approximately zero and slightly negative before flooring. Adding $52.803 billion of excess assets leaves $3.173 billion, or **$0.59 per share**. With no net borrowing, the value is negative $2.46 per share before the common-equity floor and therefore reported as **$0**.

## O5 — Forced restructuring

This outcome is valued on a restructuring mechanism rather than a going-concern terminal value. New borrowing is unavailable; period 2 ends with a creditor-, government- or financing-driven event and zero supported common recovery.

| P | End date | Revenue | GM | EBIT | Interest | NI common | D&A | Capex | ΔWC | Other reinvest. | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 58.50 | 32.0% | (7.47) | 1.30 | (8.78) | 11.70 | 9.36 | — | 1.17 | — | **(7.61)** |
| 2 | 2028-11-15 | 52.00 | 25.0% | (6.30) | 1.50 | (7.80) | 10.40 | 8.32 | — | 1.04 | — | **(6.76)** |
| 3 | 2029-11-15 | — | — | — | — | — | — | — | — | — | — | — |
| 4 | 2030-11-15 | — | — | — | — | — | — | — | — | — | — | — |
| 5 | 2031-11-15 | — | — | — | — | — | — | — | — | — | — | — |
| 6 | 2032-11-15 | — | — | — | — | — | — | — | — | — | — | — |
| 7 | 2033-11-15 | — | — | — | — | — | — | — | — | — | — | — |
| 8 | 2034-11-15 | — | — | — | — | — | — | — | — | — | — | — |
| 9 | 2035-11-15 | — | — | — | — | — | — | — | — | — | — | — |
| 10 | 2036-11-15 | — | — | — | — | — | — | — | — | — | — | — |

Period-1 bridge: `(8.78) + 11.70 − 9.36 − 0 − 1.17 + 0 = $(7.61)bn`.

The PV of pre-event owner cash is negative $12.574 billion, or negative $2.34 per share. Common recovery is **$0 [J]**. The reported value is therefore **$0** after the common-equity floor. The $52.803 billion excess assets are included in the gross recovery pool rather than added separately after the event.

# Terminal economics and sensitivities

Terminal cash is the period-11 cash flow derived from period 10. Capex, margin and growth have been faded within the explicit forecast.

| ID | Terminal growth | Revenue | GM | NI common | D&A | Capex | ΔWC | Other reinvest. | Net investment | Net borrowing | Owner cash | Reinvestment rate | `g / rate` | NI / period-10 IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2.5% | 126.438 | 52.0% | 18.768 | 22.759 | 29.081 | 0.185 | 1.264 | 7.771 | 2.743 | 13.740 | 41.41% | **6.04%** | 7.35% |
| O2 | 2.5% | 99.890 | 48.0% | 10.373 | 18.979 | 19.978 | 0.146 | 0.999 | 2.144 | 0.757 | 8.986 | 20.67% | **12.10%** | 5.03% |
| O3 | 2.5% | 76.072 | 48.0% | 7.783 | 9.129 | 9.889 | 0.093 | 0.571 | 1.424 | 0.503 | 6.861 | 18.30% | **13.66%** | 5.36% |
| O4 | 2.0% | 60.358 | 44.0% | 1.613 | 12.675 | 14.486 | 0.083 | 0.604 | 2.497 | 0.881 | approximately zero | 154.78% | **1.29%** | 0.68% |

O1 and O4 earn less than the 9.56% hurdle on new capital. O2 and O3 exceed it. Their terminal revenue is overwhelmingly CCPG and DCAI, so the supporting named moats are the research stage’s **structural x86 client compatibility and qualification switching cost** and **structural x86 server compatibility and qualification switching cost**. These barriers protect against Arm and other architectural substitution, not against AMD. If cloud abstraction, software portability, AMD competition or custom silicon removes those switching costs, the excess marginal returns are unsupported. No time-boxed patent, government-program or Secure Enclave advantage is used to justify terminal excess returns.

The low balance-sheet returns reflect the large accumulated, partly underutilized fabrication asset base. The higher O2/O3 marginal returns arise from lower forward reinvestment rather than high returns on existing book capital.

| ID | Base | `r − 100 bp` | `r + 100 bp` | Period-5 ratios held permanently |
|---|---:|---:|---:|---:|
| O1 | $28.42 | $32.85 | $25.13 | $22.94 |
| O2 | $21.89 | $24.80 | $19.73 | $18.83 |
| O3 | $18.71 | $20.95 | $17.05 | $17.64 |
| O4 | $0.59 | $0.33 | $0.84 | $0.00; unfloored $(7.95) |
| O5 | $0.00 | $0.00 | $0.00 | Not applicable |

The O4 rate sensitivity is inverted because its explicit owner cash is predominantly negative and its terminal cash is approximately zero: a higher discount rate reduces the present value of future owner funding requirements.

The period-5 ratios used for the no-fade sensitivity are:

| ID | GM | OpEx / revenue | D&A / revenue | Capex / revenue | NWC / revenue | Other reinvestment / revenue |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 48.5% | 30.0% | 18.0% | 25.0% | 6.0% | 1.00% |
| O2 | 46.0% | 31.5% | 19.0% | 22.0% | 6.0% | 1.00% |
| O3 | 46.0% | 31.5% | 12.0% | 12.0% | 5.0% | 0.75% |
| O4 | 36.0% | 35.5% | 21.5% | 33.0% | 7.0% | 1.00% |

## Limitations

- The $44.005 billion excess-liquid-asset amount is an upper bound. Intel does not disclose enough geographic cash information to establish repatriation friction or how much must ultimately fund existing commitments.
- Equity investments are included at their $8.798 billion carrying amount because the policy requires separately valued excess assets to enter at their amount. Carrying amount may differ from realizable value.
- Intel does not disclose segment assets, wafer volume, utilization, yield-adjusted unit cost or customer wafer pricing. Segment revenue paths and the O3 impairment are consequently explicit judgments anchored to disclosed operating evidence.
- No numerical customer commitment supports O1’s external Foundry revenue. That path is conditional on the outcome occurring, not a sourced backlog forecast.
- The constant-share policy omits actual dilution that could accompany owner funding. This is particularly favorable to common holders in O4, although owner cash shortfalls themselves are included and discounted.
- O5’s zero common recovery is a judgment, not an observable recovery estimate. Intel currently has substantial liquidity, undrawn facilities and a profitable Products franchise, which is why the outcome retains only the weigh stage’s 5% probability.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | External scale | 18% | **$28.42** |
| O2 | Product engine | 32% | **$21.89** |
| O3 | Fab-lite reset | 25% | **$18.71** |
| O4 | Capital drag | 20% | **$0.59** |
| O5 | Forced restructuring | 5% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$16.92** |