# AMZN refutation

The corrected probability-weighted value is **$169.83 per share**, down **$5.10** from $174.93. Two findings were applied:

1. The terminal growth rate used an outdated, horizon-mismatched CBO projection. Correcting `g` from 3.900% to **3.522%** reduces weighted value by **$5.05**.
2. Financing debt used face value instead of the carrying amount used by the operating balance sheet. Correcting opening debt from $205.108 billion to **$204.173 billion** reduces weighted value by another **$0.06**.

No outcome, probability, moat, operating path, period-10 margin, or `R` was changed. The four outcome causes remain distinct, and no sourced contradiction justifies reweighting them.

Figures marked **S** are sourced, **D** are derived, and **J** are judgments. Forecast and valuation figures are derived from the model’s unchanged judgmental operating drivers. Monetary schedules are USD billions unless stated otherwise.

## Findings

### R1 — Terminal growth was too high

The model used `g = 3.900%`, based on CBO’s March 2025 projection for nominal GDP growth during 2025–2034, even though the terminal period begins in 2037 and extends indefinitely. The model itself noted that CBO’s later-decade projection declined toward 3.5%.

CBO issued newer long-term projections on February 25, 2026. Its official machine-readable dataset reports **3.522% nominal GDP growth in 2056**, its longest forecast year. I therefore use **3.522% S/J** as the perpetual-growth proxy. Selecting the last projected rate as a perpetual rate remains a judgment, but it matches the terminal horizon and uses the newest evidence available on the valuation date. [CBO, *The Long-Term Budget Outlook Data: 2026 to 2056*](https://www.cbo.gov/publication/62044), economic data section; [CBO Open Data, `rates_2026-02.csv`](https://github.com/US-CBO/cbo-data/blob/main/data/economic/long_term_economic/rates_2026-02.csv), row `2056`, variable `nominal_gdp_growth`; retrieved November 24, 2026.

The correction changes terminal reinvestment as well as the capitalization denominator:

| ID | `R` | Old `g/R` | Corrected `g/R` |
|---|---:|---:|---:|
| IC | 15.00% | 26.00% | 23.48% |
| CO | 11.00% | 35.45% | 32.02% |
| CF | 14.00% | 27.86% | 25.16% |
| RU | 10.50% | 37.14% | 33.54% |

Although the lower reinvestment requirement increases period-11 distributable cash, the larger `r-g` denominator more than offsets it. The weighted effect is **$(5.05) per share D**.

### R2 — Debt mixed face value with a carrying-value balance sheet

The model used $180.887 billion face debt in `L`, but the September balance sheet and invested-capital denominator use carrying amounts. Amazon reported:

- Face debt: $180.887 billion S.
- Unamortized discounts and issuance costs: $(0.935) billion S.
- Current portion: $6.827 billion S.
- Long-term balance-sheet debt: $173.125 billion S.

Thus balance-sheet debt is:

`$173.125bn + $6.827bn = $179.952bn`

Corrected financing debt is:

`$179.952bn debt + $14.495bn finance leases + $9.726bn financing obligations = $204.173bn D`

This replaces $205.108 billion and changes:

`L = $204.173bn / $424.9021bn = 48.051775% D`

rather than 48.271825%. [Amazon, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm), balance sheet p.6 and Note 5 debt table p.18; retrieved November 24, 2026.

Lower debt reduces interest, but it also reduces permitted borrowing on every dollar of net investment. Under the prescribed `L × net investment` policy, the latter effect is larger. The weighted effect is **$(0.06) per share D**.

### R3 — No other arithmetic error reproduced

The independent calculation reproduces the published pre-correction values within one cent:

| ID | Published | Independently reproduced |
|---|---:|---:|
| IC | $216.37 | $216.372920 |
| CO | $124.04 | $124.041366 |
| CF | $172.70 | $172.701234 |
| RU | $98.28 | $98.282985 |
| Weighted | $174.93 | $174.930285 |

The discount-rate check also holds:

- Treasury 10-year par yield: **4.9200% S**, November 23, 2026.
- Damodaran trailing-12-month adjusted-payout ERP: **4.4100% S**, November 1, 2026.
- `r = 4.9200% + 4.4100% = 9.3300% D`.

[U.S. Treasury, daily par-yield table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 23 row and 10-year column; [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 implied ERP; retrieved November 24, 2026.

The TTM baseline also re-derives without discrepancy from FY2025 less nine months 2025 plus nine months 2026, or directly disclosed TTM cash-flow figures:

| TTM line | Recomputed |
|---|---:|
| Revenue | $797.455bn D |
| Operating income | $104.366bn D |
| Net income | $134.779bn D |
| D&A | $79.353bn S |
| Gross capex | $215.192bn S |
| Net cash capex | $210.657bn D |
| Working-capital investment | $14.652bn D |
| SBC | $19.873bn S |
| Other reinvestment | $65.156bn S |

The normalization also holds arithmetically: reported TTM pretax income of $174.165 billion, less $69.536 billion of other income, plus the $2.400 billion Q4 2025 operating-charge judgment, produces $107.029 billion normalized pretax income. Applying the derived 22.326529% effective tax rate and $(0.501) billion equity-method loss produces **$82.632 billion normalized net income D/J**. [Amazon 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm), statements of operations and cash flows pp.36–37 and significant-items discussion p.41; [Amazon Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm), statements pp.3–6; retrieved November 24, 2026.

For every outcome:

- The owner-cash-flow identity holds in every period.
- SBC remains an expense and is never added back.
- Period-11 reinvestment equals `(g/R) × NOPAT`.
- Discount factors are built by repeated multiplication; `DF(10%,2) = 1/1.21 = 0.826446280992`.
- All balance checks equal zero.
- Probabilities sum to 1.00 exactly.

The balance-sheet test is only an internal consistency test because equity is a balancing plug; it does not independently validate the operating-asset ratios.

### R4 — Outcomes and probabilities withstand challenge

The outcomes are not numerical tails of one cause:

- IC requires productive conversion of demand and commitments into durable workloads.
- CO requires committed capacity to outrun profitable cloud usage.
- CF requires commerce discovery and high-margin monetization to move away from Amazon while cloud remains strong.
- RU requires binding remedies that damage cross-business reinforcement or captivity.

A recession, customer failure, private-investment loss, power shortage, or narrow fine changes the severity of one of these paths but does not supply a separate company-specific cause. Current profitability, liquidity, and staggered maturities do not support a separate default or liquidation probability. Amazon’s $578 billion of long-term contractual commitments remains usage- and performance-dependent, appropriately supporting uncertainty between IC and CO rather than a fifth outcome. [Amazon Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm), performance obligations p.9, debt pp.17–19, liquidity and risk factors pp.28–50; retrieved November 24, 2026.

The probability rationales are judgments but are present, do not contradict the primary evidence, and sum to one. They remain 0.50/0.25/0.15/0.10.

### R5 — The moats still support outcome-specific `R`

The strongest independently verified moat remains AWS customer captivity and the barriers surrounding large-scale cloud infrastructure. The CMA’s final decision found AWS and Microsoft had significant unilateral market power and had earned returns above their cost of capital over a sustained period. Its October 2026 update said customers continued to face material switching and multicloud barriers despite initial portability measures. [CMA, *Summary of final decision*, paragraph 36](https://assets.publishing.service.gov.uk/media/688b20e6ff8c05468cb7b120/summary_of_final_decision.pdf); [CMA, *Update on cloud actions*, paragraphs 1 and 5–9](https://assets.publishing.service.gov.uk/media/6ad1cb60e5db84746b4796d1/Update_on_cloud_actions_-_covering_March_to_October_2026.pdf); retrieved November 24, 2026.

This evidence supports a currently existing barrier, not merely a good product or large market. The model also correctly makes it outcome-dependent:

- IC and CF retain AWS switching and scale advantages.
- CO weakens AWS captivity but retains commerce fulfillment density and Prime.
- RU weakens captivity and cross-business reinforcement but retains some infrastructure scale, technical know-how, and fulfillment density.

The relevant protected segments remain large enough to affect consolidated NOPAT. Therefore no `R` is reduced to `r`.

### R6 — Period-10 margins and return benchmarks are not contradicted

The most demanding terminal AWS margin is 30% in IC and CF, below Google Cloud’s derived Q3 2026 margin of **36.22%** from $11.121 billion operating income and $30.709 billion revenue. [Alphabet Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), segment-results table, approximately pp.52–53; retrieved November 24, 2026.

Amazon commerce terminal margins are compared with Walmart U.S.’s derived **5.06%** quarterly margin from $6.324 billion operating income and $124.969 billion sales. Walmart also reported **15.4% ROI**. Amazon’s higher IC/CO commerce margins remain judgments reflecting advertising, marketplace and subscription mix; CF and RU converge much closer to the retail comparison. [Walmart Q3 FY2027 earnings release furnished to the SEC](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm), highlights and supplemental segment table; retrieved November 24, 2026.

Period-10 total growth of 3.90%–4.18% remains within 0.66 percentage point of corrected `g`, so no explicit revenue path requires refading. The corrected persistence sensitivity is reported below.

### R7 — Private-asset haircuts remain uncertain but are not disproved

The 75% recovery assumption in IC/CF/RU and 35% in CO cannot be verified from realizable proceeds. The assets are concentrated, partly Level 3, and have incomplete tax-basis, conversion, transfer and liquidity information. That supports a material limitation, but it does not establish that either haircut is wrong or provide a defensible replacement.

The model already puts correlated investee/customer weakness into CO’s lower recovery. Applying another unsupported haircut would substitute one judgment for another, so no correction is made. Excess assets remain **$302.723 billion D/J** in IC/CF/RU and **$184.885 billion D/J** in CO. [Amazon Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm), investments and fair-value disclosures pp.10–12 and equity-investment risk discussion; retrieved November 24, 2026.

Because the valuation date is the current shell date, November 24, 2026, there is no elapsed post-valuation period to search. No public balance sheet bridges September 30 to the valuation date; the existing no-adjustment treatment remains a limitation rather than a reproduced error.

## Corrections

### Corrected constants

| Item | Corrected value | Classification |
|---|---:|---|
| Valuation date | November 24, 2026 | S, local shell |
| Treasury yield | 4.9200% | S |
| Equity risk premium | 4.4100% | S |
| Discount rate `r` | 9.3300% | D |
| Terminal growth `g` | 3.5220% | S/J |
| Diluted shares | 10,945.138306 million | D |
| Opening financing debt | $204.173bn | D |
| Invested capital | $424.9021bn | D |
| Debt share `L` | 48.051775% | D |
| Excess assets, IC/CF/RU | $302.723bn | D/J |
| Excess assets, CO | $184.885bn | D/J |

### Corrected explicit owner cash flow

These are the independently recomputed period-end owner cash flows after both corrections:

| ID | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| IC | 7.4 | 29.1 | 67.6 | 107.4 | 136.5 | 154.1 | 170.9 | 182.2 | 189.8 | 196.1 |
| CO | 3.4 | 49.1 | 81.4 | 98.3 | 99.2 | 96.3 | 95.9 | 99.0 | 101.9 | 102.3 |
| CF | 5.7 | 18.6 | 48.6 | 79.3 | 105.2 | 121.2 | 132.7 | 141.9 | 149.7 | 154.4 |
| RU | 0.6 | 6.4 | 22.4 | 40.8 | 53.7 | 60.4 | 66.7 | 71.7 | 77.3 | 77.7 |

Period 1 continues to use 37/92 of estimated Q4 2026 plus 328/365 of FY2027. Amazon’s Q4 guidance was $240–$247 billion revenue, $28.5–$33.5 billion operating income, and approximately $220 billion 2026 cash capex. The segment allocation and FY2027 assumptions remain judgments, but the timing bridge is correct. [Amazon Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm), guidance pp.35–36; retrieved November 24, 2026.

### Corrected terminal and equity values

| ID | PV P1–P10 | P11 NOPAT | P11 net investment | P11 owner CF | Terminal value | PV terminal | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| IC | $681.954 | $236.528 | $55.537 | $185.530 | $3,194.384 | $1,309.163 | $302.723 | $2,293.839 | $209.58 |
| CO | 482.556 | 123.437 | 39.522 | 93.245 | 1,605.450 | 657.966 | 184.885 | 1,325.407 | 121.10 |
| CF | 522.669 | 186.920 | 47.024 | 143.024 | 2,462.526 | 1,009.224 | 302.723 | 1,834.616 | 167.62 |
| RU | 258.557 | 102.836 | 34.494 | 69.730 | 1,200.586 | 492.039 | 302.723 | 1,053.319 | 96.24 |

All unfloored equity values are positive, so the zero floor does not bind. The complete reproducible calculation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/AMZN/AMZN-20261124T210022Z-6ce3/workings/04-refute-recompute.ps1).

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | `g=3.90%` used a stale 2025–2034 benchmark for a 2037-and-beyond terminal period; CBO’s February 2026 long-term dataset reports 3.522% in 2056. | Confirmed, applied | **$(5.05)** |
| R2 | Calculation error | Financing debt used $180.887bn face debt despite a carrying-value balance sheet; Amazon reports $173.125bn long-term plus $6.827bn current debt after $0.935bn unamortized costs. | Confirmed, applied | **$(0.06)** |
| R3 | Calculation error | A further error in the baseline, owner cash flow, timing, discounting, terminal formula, totals or balance sheets was alleged; the independent decimal recomputation reproduced the original values and every identity passed. | Rejected | $0.00 |
| R4 | Assumption | The outcome set was alleged to omit default or duplicate tails; Amazon’s profitability, liquidity, obligations and the outcomes’ distinct causes do not support that objection. | Rejected | $0.00 |
| R5 | Assumption | Above-`r` returns were alleged to lack a moat; CMA final and October 2026 evidence confirms sustained cloud market power and continuing switching barriers, with outcome-specific erosion already modeled. | Rejected | $0.00 |
| R6 | Assumption | Period-10 margins and `R` were alleged to exceed available benchmarks; Google Cloud’s 36.22% margin and Walmart’s 5.06% U.S. margin and 15.4% ROI do not establish that. | Rejected | $0.00 |
| R7 | Assumption | A different private-asset haircut was alleged to be required; Amazon’s Level 3 and liquidity disclosures show uncertainty but do not establish a replacement recovery rate. | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| IC | $216.37 | **$209.58** |
| CO | 124.04 | **121.10** |
| CF | 172.70 | **167.62** |
| RU | 98.28 | **96.24** |
| **Probability-weighted** | **$174.93** | **$169.83** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| IC | $250.43 | $180.48 | $181.99 | $190.59 |
| CO | 141.24 | 106.42 | 105.23 | 114.96 |
| CF | 198.89 | 145.29 | 144.43 | 156.79 |
| RU | 110.70 | 85.69 | 79.93 | 74.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| IC | Integrated compounding | 0.50 | $209.58 |
| CO | Cloud overbuild | 0.25 | 121.10 |
| CF | Commerce fragmentation | 0.15 | 167.62 |
| RU | Mandated unbundling | 0.10 | 96.24 |
| **Probability-weighted** |  | **1.00** | **$169.83** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | IC | 0.50 → 0.50 | $216.37 → $209.66 |
| R1 | CO | 0.25 → 0.25 | 124.04 → 121.11 |
| R1 | CF | 0.15 → 0.15 | 172.70 → 167.68 |
| R1 | RU | 0.10 → 0.10 | 98.28 → 96.26 |
| R2 | IC | 0.50 → 0.50 | $209.66 → $209.58 |
| R2 | CO | 0.25 → 0.25 | 121.11 → 121.10 |
| R2 | CF | 0.15 → 0.15 | 167.68 → 167.62 |
| R2 | RU | 0.10 → 0.10 | 96.26 → 96.24 |