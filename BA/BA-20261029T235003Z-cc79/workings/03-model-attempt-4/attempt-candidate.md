# Boeing model — valuation date 2026-10-29

The probability-weighted scenario value is **$73.29 per diluted share**. This is a scenario value, not a statistical expectation or market-price comparison. No retained outcome or probability changed.

| Outcome | Probability | Value/share |
|---|---:|---:|
| Integrated recovery | 30% | $120.42 |
| Commercial-led recovery | 39% | $82.32 |
| Defense-led survival | 9% | $56.23 |
| Industrial relapse | 18% | $0.00 |
| Balance-sheet reset | 4% | $0.00 |

All forecast amounts below are derived judgments in USD billions unless stated otherwise. Source facts, derived amounts and judgments are marked **S**, **D** and **J** respectively. Exact decimal calculations and unrounded schedules are in [model_calc.ps1](/C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BA-20261029T235003Z-cc79/model_calc.ps1) and [model_calc_output.txt](/C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BA-20261029T235003Z-cc79/model_calc_output.txt). The decimal test produced \(1.1^3=1.331\); the ten-year 9.18% discount factor is 2.4067495523.

## Valuation framework

Periods end on:

| P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---|---|---|---|---|---|---|---|---|
| 2027-10-29 | 2028-10-29 | 2029-10-29 | 2030-10-29 | 2031-10-29 | 2032-10-29 | 2033-10-29 | 2034-10-29 | 2035-10-29 | 2036-10-29 |

\[
OCF_t=NI_{\text{common},t}+D\&A_t-Capex_t-WCInvestment_t-OtherReinvestment_t
\]

\[
TV_{10}=\frac{OCF_{10}(1+g)}{r-g},\qquad
Equity=\sum_{t=1}^{10}\frac{OCF_t}{(1+r)^t}+
\frac{TV_{10}}{(1+r)^{10}}+ExcessAssets
\]

Inputs fixed from Research:

- \(r=9.18\%\), \(g=3.00\%\), 830.550 million diluted shares.
- Debt remains $45.920B with zero net borrowing; interest is already in common net income, so debt is not subtracted again.
- Research found $12.688B of excess assets. The known $87M preferred dividend paid on 2026-10-15, after the latest balance sheet but before valuation, reduces the valuation-date amount to **$12.601B (D)**. No unfiled October operating cash is assumed.
- Excess-asset income is excluded by setting forecast non-operating income to zero. This also conservatively excludes recurring pension/other income.
- The remaining preferred dividend through mandatory conversion on 2027-10-15 is $333M (D) in P1; none thereafter. The Research diluted share count already incorporates the conversion and remains fixed.
- Other identified reinvestment is zero: R&D, program losses and SBC are already expensed in net income; acquisitions are outside the forecast.

## Period 1 construction

The segment model determines total P1 revenue. The following timing bridge demonstrates that only post-valuation receipts are included. For I/C/D, the remaining 63 days of fourth-quarter 2026 use the latest-quarter revenue run rate; R and B assume disruption immediately.

| Outcome | Remainder 4Q26 | 1Q–3Q27 | First 29 days 4Q27 | P1 revenue |
|---|---:|---:|---:|---:|
| I | 16.70 | 77.84 | 9.14 | 103.68 |
| C | 16.70 | 76.48 | 8.90 | 102.08 |
| D | 16.70 | 74.81 | 8.50 | 100.01 |
| R | 15.53 | 70.74 | 7.31 | 93.58 |
| B | 15.53 | 67.32 | 7.15 | 90.00 |

### Period 1 comparison

The latest-quarter operating-margin comparator removes the $252M HRL sale gain: \((354-252)/24{,}188=0.42\%\). Revenue, capex and D&A run rates are the third-quarter figures multiplied by four. [Boeing Q3 2026 release, Tables 1–5](https://www.sec.gov/Archives/edgar/data/12927/000162828026067411/a202609sep308kprex991.htm).

| Metric | I | C | D | R | B | Company guidance | Adjusted Q3 annualized | Management target / signed contract |
|---|---:|---:|---:|---:|---:|---|---:|---|
| Revenue | 103.68 | 102.08 | 100.01 | 93.58 | 90.00 | None | 96.75 | No revenue target; $14.7B PAC-3 action spans seven years with no annual recognition schedule |
| Operating margin | 3.5% | 2.2% | 2.2% | (0.6)% | (6.0)% | None | 0.42% ex-HRL gain | BCA around breakeven in early 2028, not P1 |
| Capex | 4.87 | 4.70 | 4.70 | 4.21 | 4.00 | No exact P1 guide | 4.13 | Approximately $5B in calendar 2027 |
| D&A | 2.80 | 2.76 | 2.70 | 2.34 | 2.30 | None | 2.34 | None |
| Tax | 5% / 0.06 | 0% / 0 | 0% / 0 | 0% / 0 | 0% / 0 | No GAAP guide | Q3 5.7%; $7M quarterly benefit | Management expects cash taxes only in the early 2030s |

Management also targets approximately $3B of its non-GAAP FCF in calendar 2027, $6B in 2028 and $10B in 2029. Its measure is CFO less capex; it is not the policy owner-cash bridge and calendar 2027 is not P1. [Boeing Q3 2026 earnings call, management remarks 143 and 165–170](https://stockanalysis.com/stocks/ba/transcripts/717105-q3-2026/).

Justifications for differences exceeding the policy thresholds:

- Revenue is within 10% of the Q3 run rate in I–R; B is 7% below.
- Every operating-margin outcome differs materially from the adjusted 0.42% run rate. I assumes BCA reaches zero and BDS/BGS contribute 3.5%/18%; C and D retain BCA losses but different defense economics; R/B preserve commercial and corporate losses.
- I/C/D capex is 14%–18% above the Q3 run rate because Boeing guides to approximately $5B in calendar 2027. R/B are 16%/20% below that target because their mechanisms interrupt or cut planned capacity expansion.
- I/C/D D&A is 16%–20% above the run rate because P1 includes a full year of Spirit assets and the current capex build; R/B keep D&A near the run rate.
- The modeled tax line is normalized GAAP accrual tax, not management’s cash-tax statement. Loss cases recognize no tax benefit because Boeing’s valuation-allowance history does not support assuming immediate realization. The policy bridge does not add deferred-tax expense back, making pre-2030 owner cash conservative.

## Historical basis

Working-capital investment is the negative of cash-flow changes in receivables, unbilled receivables, advances, inventory, other current assets, payables and accrued liabilities. A negative number is a source of cash.

| Year | Revenue | Common NI margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue | Owner-cash margin |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 62.286 | (6.7)% | 3.4% | 1.6% | 11.3% | 1.3% | (16.2)% |
| 2022 | 66.608 | (7.4)% | 3.0% | 1.8% | (5.8)% | 1.1% | (0.4)% |
| 2023 | 77.794 | (2.9)% | 2.4% | 2.0% | (6.1)% | 0.9% | 3.6% |
| 2024 | 66.517 | (17.9)% | 2.8% | 3.4% | 11.5% | 0.6% | (29.9)% |
| 2025 | 89.463 | 2.1% | 2.2% | 3.3% | 0.9% | 0.5% | 0.1% |
| TTM adjusted | 94.913 | (2.3)% | 2.4% | 4.2% | (1.6)% | 0.5% | (2.5)% |

The 2025 margin contains the Digital Aviation disposition gain; the TTM row removes its identified effect. Historical working capital is too volatile for a stable revenue ratio, supporting explicit scenario schedules. The underlying facts are from Boeing’s [2023 10-K, cash-flow and segment tables](https://www.sec.gov/Archives/edgar/data/12927/000001292724000010/ba-20231231.htm) and [2025 10-K, MD&A and pp. 54–56](https://www.sec.gov/Archives/edgar/data/12927/000162828026004357/ba-20251231.htm).

## Assumption register

| Assumption | Definition / period | Value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| BCA baseline | TTM segment revenue | $43.053B | I/C/D/R | FY25 + 9M26 − 9M25 (D) |
| BCA revenue driver | \(43.053\times delivery\ index/100\times1.025^t\) | P1 index I/C/D/R = 110/108/101/93; sequences shown below | I/C/D/R | 635 TTM deliveries; Q3 rates, certification and pricing. Index combines volume and mix; high uncertainty |
| BCA price/mix | Annual factor | 2.5% | I/C/D/R | Backlog pricing and greater 737-10 mix; J |
| BDS baseline | TTM segment revenue | $30.434B | I/C/D/R | Filing arithmetic (D) |
| BDS growth | Annual growth | I 7%→3%; C 5%→3%; D 8%→3%; R 2%→2% | I/C/D/R | $100.5B backlog, PAC-3, F/A-XX and other awards; contract profitability remains uncertain |
| BGS baseline | TTM segment revenue | $21.497B | I/C/D/R | Filing arithmetic (D) |
| BGS growth | Annual growth | I 5%→3%; C 4.5%→3%; D 5%→3%; R 0%→2% | I/C/D/R | Q3 growth 4% and 18.3% margin; cyclic/service-mix uncertainty |
| Segment margins | Operating margins | Full schedules below | I/C/D/R | Five-year history, Q3 run rates and outcome mechanisms; J |
| Corporate expense | Combined unallocated and FAS/CAS effect | I (1.5)%→(1.35)%; C (1.6)%→(1.5)%; D (1.8)%→(1.6)%; R (2.0)%→(1.5)% | I/C/D/R | 9M26 combined expense about 1.6% of revenue; J |
| Interest | Cash interest/GAAP expense proxy | $2.4B annually; R $2.6B | I/C/D/R | Q3 annualized $2.292B and $45.920B debt; refinancing risk higher in R |
| Tax | Normalized GAAP accrual | Fades to 21%; no benefit on losses | I/C/D/R | Current losses and valuation allowance; management cash-tax timing is contrary evidence |
| SBC | Expense embedded in margins and NI | 0.5% of revenue | I/C/D/R | TTM approximately 0.47%; never added back |
| D&A | Revenue ratio | 2.4%–2.7% | I/C/D/R | 2021–TTM range 2.2%–3.4%; Spirit and current investment |
| Capex | Revenue ratio | P1 4.5%–4.7%; terminal 3.0% | I/C/D/R | History plus management’s $5B/$4B targets and 3%–4% normalized range |
| Working capital | Explicit investment/release | Full schedules below | All | $90.948B inventory and volatile historical advances/inventory; principal valuation uncertainty |
| Operating BS | Opening operating cash/NWC/PP&E/other net assets | 8.000/(1.361)/16.685/16.470 | I/C/D/R | September 2026 balance sheet; other assets are a derived balancing amount |
| Preferred dividend | P1 common claim | $0.333B | All operating paths | 6% preferred through 2027-10-15 conversion |
| Terminal reinvestment | \(g/RONIC\) | I 28.57%; C 32.68%; D 37.50%; R 50.00% | By outcome | C equals hurdle; D/R below; only I assumes modest excess return |
| Reset timing/recovery | Reset in P2 | Zero common recovery | B | J; debt, operating losses and reset definition imply excess assets remain in creditor estate |

The $14.7B PAC-3 action is an undefinitized seven-year contract, not assumed to equal near-term revenue dollar-for-dollar. [Boeing, “Boeing receives seven-year contract to accelerate PAC-3 MSE seeker output,” October 5, 2026](https://investors.boeing.com/investors/news/press-release-details/2026/Boeing-receives-seven-year-contract-to-accelerate-PAC-3-MSE-seeker-output/default.aspx).

# Outcome schedules

## I — Integrated recovery

Driver summary: commercial delivery/mix index rises from 110 to 168, BCA reaches 9%, BDS 8%, and BGS 17%. Inventory and advances release cash through P6; terminal working capital reinvestment then normalizes. Value: **$120.42/share**.

### Income statement and segment drivers

`Segment revenue / operating margin`; all other amounts $B.

| P/end | BCA | BDS | BGS | Revenue | Op. income | Interest | Tax | Common NI | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-10-29 | 48.54 / 0.0% | 32.56 / 3.5% | 22.57 / 18.0% | 103.68 | 3.65 | 2.40 | 0.06 | 0.85 | 0.52 |
| 2 / 2028-10-29 | 56.09 / 2.0% | 34.84 / 5.0% | 23.70 / 18.0% | 114.63 | 5.41 | 2.40 | 0.30 | 2.71 | 0.57 |
| 3 / 2029-10-29 | 64.45 / 5.0% | 36.93 / 6.0% | 24.77 / 18.0% | 126.15 | 8.13 | 2.40 | 0.86 | 4.87 | 0.63 |
| 4 / 2030-10-29 | 70.81 / 7.0% | 38.78 / 7.0% | 25.76 / 17.5% | 135.35 | 10.28 | 2.40 | 1.42 | 6.46 | 0.68 |
| 5 / 2031-10-29 | 75.50 / 8.0% | 40.72 / 7.5% | 26.79 / 17.5% | 143.01 | 11.78 | 2.40 | 1.88 | 7.50 | 0.72 |
| 6 / 2032-10-29 | 79.39 / 8.5% | 42.55 / 8.0% | 27.73 / 17.0% | 149.66 | 12.84 | 2.40 | 2.19 | 8.25 | 0.75 |
| 7 / 2033-10-29 | 82.91 / 9.0% | 44.25 / 8.0% | 28.56 / 17.0% | 155.72 | 13.75 | 2.40 | 2.38 | 8.97 | 0.78 |
| 8 / 2034-10-29 | 86.03 / 9.0% | 45.80 / 8.0% | 29.41 / 17.0% | 161.25 | 14.23 | 2.40 | 2.48 | 9.35 | 0.81 |
| 9 / 2035-10-29 | 89.25 / 9.0% | 47.18 / 8.0% | 30.30 / 17.0% | 166.73 | 14.71 | 2.40 | 2.58 | 9.72 | 0.83 |
| 10 / 2036-10-29 | 92.59 / 9.0% | 48.59 / 8.0% | 31.21 / 17.0% | 172.39 | 15.20 | 2.40 | 2.69 | 10.11 | 0.86 |

### Owner-cash bridge and operating balance sheet

Operating cash is $8.000B, other net operating assets $16.470B and debt $45.920B throughout. Operating equity funding equals invested capital less debt.

| P | D&A | Capex | WC investment | Owner cash / margin | Ending NWC | Net PP&E | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2.80 | 4.87 | (2.50) | 1.28 / 1.2% | (3.86) | 18.76 | 39.37 |
| 2 | 3.10 | 5.16 | (3.00) | 3.65 / 3.2% | (6.86) | 20.82 | 38.43 |
| 3 | 3.28 | 5.05 | (3.50) | 6.60 / 5.2% | (10.36) | 22.59 | 36.70 |
| 4 | 3.38 | 4.74 | (2.00) | 7.11 / 5.3% | (12.36) | 23.94 | 36.05 |
| 5 | 3.43 | 4.58 | (1.00) | 7.36 / 5.1% | (13.36) | 25.09 | 36.19 |
| 6 | 3.59 | 4.64 | (0.50) | 7.70 / 5.1% | (13.86) | 26.13 | 36.74 |
| 7 | 3.74 | 4.67 | 0.00 | 8.04 / 5.2% | (13.86) | 27.07 | 37.68 |
| 8 | 3.87 | 4.84 | 1.70 | 6.68 / 4.1% | (12.16) | 28.04 | 40.35 |
| 9 | 4.00 | 5.00 | 1.78 | 6.94 / 4.2% | (10.38) | 29.04 | 43.12 |
| 10 | 4.14 | 5.17 | 1.85 | 7.22 / 4.2% | (8.53) | 30.07 | 46.01 |

P1 bridge: \(0.852+2.799-4.873-(-2.500)=1.279\).

### Partition tests

Each entry is `value/pass`; thresholds are 777-9 revenue delivery by P6, BCA margin ≥5%, reach-forward loss <2% of BCA revenue, no >6-month grounding, BDS margin ≥5%, BDS catch-ups <1%, BGS margin ≥12%, and positive owner cash. Reset is zero throughout. Assignment is tested after the complete P8–P10 window.

| P | 777/by-P6 | BCA margin | Reach % | Ground | BDS margin | Catch-up % | BGS margin | Owner cash | I assignment |
|---|---|---|---|---|---|---|---|---|---:|
| 1 | 1/1 | 0.0/0 | 1.5/1 | 0/1 | 3.5/0 | 1.5/0 | 18.0/1 | 1.28/1 | 0 |
| 2 | 1/1 | 2.0/0 | 1.0/1 | 0/1 | 5.0/1 | 1.2/0 | 18.0/1 | 3.65/1 | 0 |
| 3 | 1/1 | 5.0/1 | 0.8/1 | 0/1 | 6.0/1 | 1.0/0 | 18.0/1 | 6.60/1 | 0 |
| 4 | 1/1 | 7.0/1 | 0.5/1 | 0/1 | 7.0/1 | 0.8/1 | 17.5/1 | 7.11/1 | 0 |
| 5 | 1/1 | 8.0/1 | 0.3/1 | 0/1 | 7.5/1 | 0.6/1 | 17.5/1 | 7.36/1 | 0 |
| 6 | 1/1 | 8.5/1 | 0.2/1 | 0/1 | 8.0/1 | 0.5/1 | 17.0/1 | 7.70/1 | 0 |
| 7 | 1/1 | 9.0/1 | 0.2/1 | 0/1 | 8.0/1 | 0.4/1 | 17.0/1 | 8.04/1 | 0 |
| 8 | 1/1 | 9.0/1 | 0.2/1 | 0/1 | 8.0/1 | 0.4/1 | 17.0/1 | 6.68/1 | 0 |
| 9 | 1/1 | 9.0/1 | 0.2/1 | 0/1 | 8.0/1 | 0.4/1 | 17.0/1 | 6.94/1 | 0 |
| 10 | 1/1 | 9.0/1 | 0.2/1 | 0/1 | 8.0/1 | 0.4/1 | 17.0/1 | 7.22/1 | **1** |

P8–P10 owner cash is $20.842B and positive in all three years. Integrated normalization passes.

Valuation:

| PV explicit cash | Terminal value at P10 | PV terminal | Excess assets | Equity value | Per share |
|---:|---:|---:|---:|---:|---:|
| 37.404 | 120.362 | 50.010 | 12.601 | 100.016 | **$120.42** |

## C — Commercial-led recovery

Driver summary: commercial delivery/mix reaches 159 and BCA 8%, but BDS remains at 4%; BGS settles at 16.5%. The commercial test passes and the integrated test fails. Value: **$82.32/share**.

### Income statement and segment drivers

| P/end | BCA | BDS | BGS | Revenue | Op. income | Interest | Tax | Common NI | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-10-29 | 47.66 / (1.0)% | 31.96 / 1.0% | 22.46 / 18.0% | 102.08 | 2.25 | 2.40 | 0.00 | (0.48) | 0.51 |
| 2 / 2028-10-29 | 54.73 / 1.0% | 33.55 / 2.0% | 23.48 / 18.0% | 111.76 | 3.66 | 2.40 | 0.10 | 1.16 | 0.56 |
| 3 / 2029-10-29 | 61.66 / 4.0% | 34.90 / 3.0% | 24.41 / 17.5% | 120.97 | 5.91 | 2.40 | 0.42 | 3.09 | 0.60 |
| 4 / 2030-10-29 | 67.01 / 6.0% | 36.29 / 3.5% | 25.27 / 17.0% | 128.57 | 7.66 | 2.40 | 0.79 | 4.47 | 0.64 |
| 5 / 2031-10-29 | 71.12 / 7.0% | 37.56 / 4.0% | 26.15 / 17.0% | 134.83 | 8.90 | 2.40 | 1.17 | 5.33 | 0.67 |
| 6 / 2032-10-29 | 74.89 / 7.5% | 38.69 / 4.0% | 26.94 / 16.5% | 140.52 | 9.50 | 2.40 | 1.42 | 5.68 | 0.70 |
| 7 / 2033-10-29 | 78.30 / 8.0% | 39.85 / 4.0% | 27.75 / 16.5% | 145.90 | 10.25 | 2.40 | 1.65 | 6.20 | 0.73 |
| 8 / 2034-10-29 | 81.31 / 8.0% | 41.04 / 4.0% | 28.58 / 16.5% | 150.93 | 10.60 | 2.40 | 1.72 | 6.48 | 0.75 |
| 9 / 2035-10-29 | 84.41 / 8.0% | 42.28 / 4.0% | 29.44 / 16.5% | 156.13 | 10.96 | 2.40 | 1.80 | 6.76 | 0.78 |
| 10 / 2036-10-29 | 87.63 / 8.0% | 43.54 / 4.0% | 30.32 / 16.5% | 161.49 | 11.33 | 2.40 | 1.88 | 7.06 | 0.81 |

### Owner-cash bridge and operating balance sheet

| P | D&A | Capex | WC investment | Owner cash / margin | Ending NWC | Net PP&E | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2.76 | 4.70 | (3.00) | 0.58 / 0.6% | (4.36) | 18.62 | 38.73 |
| 2 | 3.02 | 4.81 | (2.00) | 1.37 / 1.2% | (6.36) | 20.41 | 38.52 |
| 3 | 3.15 | 4.60 | (2.50) | 4.14 / 3.4% | (8.86) | 21.86 | 37.47 |
| 4 | 3.21 | 4.37 | (1.00) | 4.31 / 3.4% | (9.86) | 23.02 | 37.63 |
| 5 | 3.24 | 4.18 | (0.50) | 4.89 / 3.6% | (10.36) | 23.97 | 38.07 |
| 6 | 3.37 | 4.22 | 0.00 | 4.84 / 3.4% | (10.36) | 24.81 | 38.92 |
| 7 | 3.50 | 4.38 | 0.20 | 5.12 / 3.5% | (10.16) | 25.68 | 39.99 |
| 8 | 3.62 | 4.53 | 1.21 | 4.36 / 2.9% | (8.95) | 26.59 | 42.11 |
| 9 | 3.75 | 4.68 | 1.27 | 4.55 / 2.9% | (7.68) | 27.53 | 44.32 |
| 10 | 3.88 | 4.84 | 1.34 | 4.75 / 2.9% | (6.34) | 28.50 | 46.62 |

P1 bridge: \(-0.480+2.756-4.696-(-3.000)=0.581\).

### Partition tests

| P | 777/by-P6 | BCA margin | Reach % | Ground | BDS margin | Catch-up % | BGS margin | Owner cash | C assignment |
|---|---|---|---|---|---|---|---|---|---:|
| 1 | 1/1 | (1.0)/0 | 1.8/1 | 0/1 | 1.0/0 | 2.5/0 | 18.0/1 | 0.58/1 | 0 |
| 2 | 1/1 | 1.0/0 | 1.4/1 | 0/1 | 2.0/0 | 2.2/0 | 18.0/1 | 1.37/1 | 0 |
| 3 | 1/1 | 4.0/0 | 1.0/1 | 0/1 | 3.0/0 | 2.0/0 | 17.5/1 | 4.14/1 | 0 |
| 4 | 1/1 | 6.0/1 | 0.8/1 | 0/1 | 3.5/0 | 1.8/0 | 17.0/1 | 4.31/1 | 0 |
| 5 | 1/1 | 7.0/1 | 0.6/1 | 0/1 | 4.0/0 | 1.6/0 | 17.0/1 | 4.89/1 | 0 |
| 6 | 1/1 | 7.5/1 | 0.4/1 | 0/1 | 4.0/0 | 1.5/0 | 16.5/1 | 4.84/1 | 0 |
| 7 | 1/1 | 8.0/1 | 0.3/1 | 0/1 | 4.0/0 | 1.5/0 | 16.5/1 | 5.12/1 | 0 |
| 8 | 1/1 | 8.0/1 | 0.3/1 | 0/1 | 4.0/0 | 1.5/0 | 16.5/1 | 4.36/1 | 0 |
| 9 | 1/1 | 8.0/1 | 0.3/1 | 0/1 | 4.0/0 | 1.5/0 | 16.5/1 | 4.55/1 | 0 |
| 10 | 1/1 | 8.0/1 | 0.3/1 | 0/1 | 4.0/0 | 1.5/0 | 16.5/1 | 4.75/1 | **1** |

Commercial passes; integrated normalization fails because BDS never reaches 5% and catch-ups remain above 1%.

| PV explicit cash | Terminal value | PV terminal | Excess assets | Equity value | Per share |
|---:|---:|---:|---:|---:|---:|
| 22.870 | 79.173 | 32.896 | 12.601 | 68.368 | **$82.32** |

## D — Defense-led survival

Driver summary: commercial certification/delivery occurs only in P7 and BCA remains below 5%; BDS grows faster and reaches 9%, while BGS remains 17%. Defense and services cover the defined commercial/corporate/interest burden. Value: **$56.23/share**.

### Income statement and segment drivers

| P/end | BCA | BDS | BGS | Revenue | Op. income | Interest | Tax | Common NI | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 44.57 / (3.0)% | 32.87 / 4.0% | 22.57 / 18.0% | 100.01 | 2.24 | 2.40 | 0.00 | (0.49) | 0.50 |
| 2 | 45.23 / (4.0)% | 35.50 / 6.0% | 23.70 / 18.0% | 104.43 | 2.71 | 2.40 | 0.00 | 0.31 | 0.52 |
| 3 | 46.83 / (3.0)% | 37.98 / 7.0% | 24.89 / 18.0% | 109.70 | 3.81 | 2.40 | 0.07 | 1.34 | 0.55 |
| 4 | 49.42 / (2.0)% | 40.26 / 8.0% | 26.01 / 17.5% | 115.69 | 4.82 | 2.40 | 0.24 | 2.18 | 0.58 |
| 5 | 52.12 / (1.0)% | 42.28 / 8.5% | 27.05 / 17.5% | 121.44 | 5.74 | 2.40 | 0.50 | 2.84 | 0.61 |
| 6 | 54.92 / 0.0% | 44.18 / 9.0% | 28.13 / 17.0% | 127.23 | 6.66 | 2.40 | 0.77 | 3.49 | 0.64 |
| 7 | 57.83 / 1.0% | 45.94 / 9.0% | 29.11 / 17.0% | 132.89 | 7.47 | 2.40 | 1.01 | 4.06 | 0.66 |
| 8 | 60.85 / 2.0% | 47.55 / 9.0% | 29.99 / 17.0% | 138.39 | 8.38 | 2.40 | 1.26 | 4.72 | 0.69 |
| 9 | 63.98 / 3.0% | 48.98 / 9.0% | 30.88 / 17.0% | 143.85 | 9.28 | 2.40 | 1.44 | 5.43 | 0.72 |
| 10 | 67.24 / 4.0% | 50.45 / 9.0% | 31.81 / 17.0% | 149.50 | 10.25 | 2.40 | 1.65 | 6.20 | 0.75 |

### Owner-cash bridge and operating balance sheet

| P | D&A | Capex | WC investment | Owner cash / margin | Ending NWC | Net PP&E | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2.70 | 4.70 | (1.50) | (0.99) / (1.0)% | (2.86) | 18.69 | 40.29 |
| 2 | 2.82 | 4.70 | (0.50) | (1.07) / (1.0)% | (3.36) | 20.57 | 41.67 |
| 3 | 2.96 | 4.50 | 0.50 | (0.69) / (0.6)% | (2.86) | 22.10 | 43.71 |
| 4 | 3.01 | 4.28 | 0.50 | 0.40 / 0.3% | (2.36) | 23.37 | 45.48 |
| 5 | 3.04 | 4.13 | 0.00 | 1.75 / 1.4% | (2.36) | 24.47 | 46.58 |
| 6 | 3.18 | 4.07 | (0.50) | 3.10 / 2.4% | (2.86) | 25.36 | 46.97 |
| 7 | 3.32 | 4.12 | 0.00 | 3.26 / 2.5% | (2.86) | 26.15 | 47.76 |
| 8 | 3.46 | 4.15 | 1.08 | 2.95 / 2.1% | (1.78) | 26.85 | 49.53 |
| 9 | 3.60 | 4.32 | 1.32 | 3.40 / 2.4% | (0.46) | 27.57 | 51.57 |
| 10 | 3.74 | 4.48 | 1.58 | 3.87 / 2.6% | 1.11 | 28.31 | 53.90 |

P1 bridge: \(-0.493+2.700-4.701-(-1.500)=-0.993\).

### Partition tests

| P | 777/by-P6 | BCA margin | Reach % | Ground | BDS margin | Catch-up % | BGS margin | Owner cash | D assignment |
|---|---|---|---|---|---|---|---|---|---:|
| 1 | 0/0 | (3.0)/0 | 3.0/0 | 0/1 | 4.0/0 | 1.5/0 | 18.0/1 | (0.99)/0 | 0 |
| 2 | 0/0 | (4.0)/0 | 4.0/0 | 0/1 | 6.0/1 | 1.2/0 | 18.0/1 | (1.07)/0 | 0 |
| 3 | 0/0 | (3.0)/0 | 3.0/0 | 0/1 | 7.0/1 | 1.0/0 | 18.0/1 | (0.69)/0 | 0 |
| 4 | 0/0 | (2.0)/0 | 2.5/0 | 0/1 | 8.0/1 | 0.8/1 | 17.5/1 | 0.40/1 | 0 |
| 5 | 0/0 | (1.0)/0 | 2.0/0 | 0/1 | 8.5/1 | 0.6/1 | 17.5/1 | 1.75/1 | 0 |
| 6 | 0/0 | 0.0/0 | 1.8/1 | 0/1 | 9.0/1 | 0.5/1 | 17.0/1 | 3.10/1 | 0 |
| 7 | 1/0 late | 1.0/0 | 1.6/1 | 0/1 | 9.0/1 | 0.4/1 | 17.0/1 | 3.26/1 | 0 |
| 8 | 1/0 late | 2.0/0 | 1.5/1 | 0/1 | 9.0/1 | 0.4/1 | 17.0/1 | 2.95/1 | 0 |
| 9 | 1/0 late | 3.0/0 | 1.5/1 | 0/1 | 9.0/1 | 0.4/1 | 17.0/1 | 3.40/1 | 0 |
| 10 | 1/0 late | 4.0/0 | 1.5/1 | 0/1 | 9.0/1 | 0.4/1 | 17.0/1 | 3.87/1 | **1** |

P8–P10 BDS+BGS operating earnings are $28.984B versus the rule’s $14.108B BCA-loss, corporate-loss and interest burden. Owner cash is $10.222B and positive in all three years. D therefore passes after commercial fails.

| PV explicit cash | Terminal value | PV terminal | Excess assets | Equity value | Per share |
|---:|---:|---:|---:|---:|---:|
| 7.273 | 64.564 | 26.826 | 12.601 | 46.700 | **$56.23** |

## R — Industrial relapse

Driver summary: delivery/mix falls to 84 before a weak recovery; BCA remains below 5%, repeated program losses persist, and inventory/supplier reinvestment causes negative P8–P9 owner cash. The unfloored equity value is negative. Reported value: **$0**.

### Income statement and segment drivers

| P/end | BCA | BDS | BGS | Revenue | Op. income | Interest | Tax | Common NI | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 41.04 / (6.0)% | 31.04 / 1.0% | 21.50 / 16.0% | 93.58 | (0.58) | 2.60 | 0.00 | (3.52) | 0.47 |
| 2 | 39.35 / (8.0)% | 31.35 / 0.0% | 21.28 / 15.5% | 91.99 | (1.69) | 2.60 | 0.00 | (4.29) | 0.46 |
| 3 | 38.95 / (7.0)% | 31.35 / 1.0% | 21.28 / 15.5% | 91.58 | (0.95) | 2.60 | 0.00 | (3.55) | 0.46 |
| 4 | 40.39 / (6.0)% | 31.67 / 1.5% | 21.49 / 15.5% | 93.56 | (0.39) | 2.60 | 0.00 | (2.99) | 0.47 |
| 5 | 41.89 / (5.0)% | 31.98 / 2.0% | 21.71 / 15.5% | 95.58 | 0.19 | 2.60 | 0.00 | (2.41) | 0.48 |
| 6 | 43.44 / (4.0)% | 32.62 / 2.5% | 22.14 / 15.5% | 98.20 | 0.79 | 2.60 | 0.00 | (1.81) | 0.49 |
| 7 | 45.04 / (2.0)% | 33.28 / 3.0% | 22.59 / 15.0% | 100.90 | 1.77 | 2.60 | 0.00 | (0.83) | 0.50 |
| 8 | 46.69 / 0.0% | 33.94 / 3.5% | 23.04 / 15.0% | 103.67 | 2.99 | 2.60 | 0.02 | 0.37 | 0.52 |
| 9 | 48.39 / 0.5% | 34.62 / 4.0% | 23.50 / 15.0% | 106.51 | 3.55 | 2.60 | 0.08 | 0.88 | 0.53 |
| 10 | 50.15 / 1.0% | 35.31 / 4.0% | 23.97 / 15.0% | 109.43 | 3.87 | 2.60 | 0.13 | 1.14 | 0.55 |

### Owner-cash bridge and operating balance sheet

| P | D&A | Capex | WC investment | Owner cash / margin | Ending NWC | Net PP&E | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2.34 | 4.21 | (1.50) | (3.89) / (4.2)% | (2.86) | 18.56 | 40.17 |
| 2 | 2.30 | 3.50 | 1.50 | (6.99) / (7.6)% | (1.36) | 19.75 | 42.86 |
| 3 | 2.29 | 3.02 | 1.50 | (5.78) / (6.3)% | 0.14 | 20.49 | 45.09 |
| 4 | 2.25 | 2.81 | 1.00 | (4.56) / (4.9)% | 1.14 | 21.05 | 46.66 |
| 5 | 2.29 | 2.87 | 0.50 | (3.48) / (3.6)% | 1.64 | 21.62 | 47.73 |
| 6 | 2.36 | 2.95 | 0.50 | (2.90) / (3.0)% | 2.14 | 22.21 | 48.82 |
| 7 | 2.42 | 3.03 | 0.50 | (1.94) / (1.9)% | 2.64 | 22.81 | 49.92 |
| 8 | 2.49 | 3.11 | 1.24 | (1.50) / (1.4)% | 3.88 | 23.44 | 51.79 |
| 9 | 2.56 | 3.20 | 1.04 | (0.80) / (0.8)% | 4.92 | 24.08 | 53.47 |
| 10 | 2.63 | 3.28 | (0.09) | 0.57 / 0.5% | 4.84 | 24.73 | 54.04 |

P1 bridge: \(-3.517+2.340-4.211-(-1.500)=-3.889\).

### Partition tests

| P | 777/by-P6 | BCA margin | Reach % | Ground | BDS margin | Catch-up % | BGS margin | Owner cash | R assignment |
|---|---|---|---|---|---|---|---|---|---:|
| 1 | 0/0 | (6.0)/0 | 5.0/0 | 0/1 | 1.0/0 | 4.0/0 | 16.0/1 | (3.89)/0 | 0 |
| 2 | 0/0 | (8.0)/0 | 6.0/0 | 1/0 | 0.0/0 | 5.0/0 | 15.5/1 | (6.99)/0 | 0 |
| 3 | 0/0 | (7.0)/0 | 5.0/0 | 1/0 | 1.0/0 | 4.0/0 | 15.5/1 | (5.78)/0 | 0 |
| 4 | 0/0 | (6.0)/0 | 4.0/0 | 0/1 | 1.5/0 | 3.0/0 | 15.5/1 | (4.56)/0 | 0 |
| 5 | 0/0 | (5.0)/0 | 4.0/0 | 0/1 | 2.0/0 | 3.0/0 | 15.5/1 | (3.48)/0 | 0 |
| 6 | 0/0 | (4.0)/0 | 3.5/0 | 0/1 | 2.5/0 | 2.5/0 | 15.5/1 | (2.90)/0 | 0 |
| 7 | 0/0 | (2.0)/0 | 3.0/0 | 0/1 | 3.0/0 | 2.0/0 | 15.0/1 | (1.94)/0 | 0 |
| 8 | 0/0 | 0.0/0 | 3.0/0 | 0/1 | 3.5/0 | 2.0/0 | 15.0/1 | (1.50)/0 | 0 |
| 9 | 0/0 | 0.5/0 | 3.0/0 | 0/1 | 4.0/0 | 2.0/0 | 15.0/1 | (0.80)/0 | 0 |
| 10 | 0/0 | 1.0/0 | 3.0/0 | 0/1 | 4.0/0 | 2.0/0 | 15.0/1 | 0.57/1 | **1** |

BDS+BGS earnings of $14.561B exceed the $12.698B operating/interest burden, but P8–P10 owner cash totals $(1.729)B and is positive only once. The defense-survival test therefore fails.

| PV explicit cash | Terminal value | PV terminal | Excess assets | Unfloored equity | Unfloored/share | Reported |
|---:|---:|---:|---:|---:|---:|---:|
| (22.939) | 9.509 | 3.951 | 12.601 | (6.387) | $(7.69) | **$0.00** |

This path requires approximately $30B of cumulative owner funding before P10. That materially contradicts a literal no-outside-funding operating plan; under the policy, the shortfalls are negative discounted flows funded by owners without changing shares. The equity floor binds.

## B — Balance-sheet reset

The reset is assumed at P2. This is valued on pre-event funding flows and common recovery rather than a continuing-company terminal value.

P1 judgmental operating bridge:

| Revenue | Operating margin | Common NI | D&A | Capex | WC investment | Owner funding flow |
|---:|---:|---:|---:|---:|---:|---:|
| 90.00 | (6.0)% | (8.933) | 2.300 | 4.000 | (5.133) | (5.500) |

\[
-8.933+2.300-4.000-(-5.133)=-5.500
\]

| P/end | Reset flag | Owner funding / receipt | Common recovery | Assignment pass |
|---|---:|---:|---:|---:|
| 1 / 2027-10-29 | 0 | (5.50) | 0 | 0 |
| 2 / 2028-10-29 | 1 | (7.00) | 0 | **1** |
| 3–10 | 1 | 0 | 0 | 1 |

The $12.601B excess assets remain inside the debtor estate and are not added as a separate common receipt; doing so would count them twice. Zero common recovery is a labeled judgment after considering $45.920B debt, the modeled pre-event losses and the reset definition.

| PV pre-event flows | Common recovery | Unfloored/share | Reported |
|---:|---:|---:|---:|
| (10.910) | 0 | $(13.14) | **$0.00** |

# Terminal economics and sensitivities

The fade begins after P7. Revenue growth, segment/corporate margins, capex, D&A and working-capital intensity converge through P10. Actual P10 revenue growth is within two percentage points of \(g=3\%\) in every operating outcome.

| Outcome | P10 revenue | Revenue growth | Op./owner margin | D&A | Capex | WC investment | Net reinvestment | Reinvestment rate | \(g/\) rate | Balance-sheet RONIC | \(r\) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| I | 172.386 | 3.4% | 8.8% / 4.2% | 4.137 | 5.172 | 1.854 | 2.889 | 28.6% | 10.5% | 13.4% | 9.18% |
| C | 161.490 | 3.4% | 7.0% / 2.9% | 3.876 | 4.845 | 1.337 | 2.306 | 32.7% | 9.18% | 12.8% | 9.18% |
| D | 149.496 | 3.9% | 6.9% / 2.6% | 3.737 | 4.485 | 1.577 | 2.324 | 37.5% | 8.0% | 32.9% | 9.18% |
| R | 109.433 | 2.7% | 3.5% / 0.5% | 2.626 | 3.283 | (0.086) | 0.571 | 50.0% | 6.0% | 46.2% | 9.18% |

Balance-sheet RONIC is \(\Delta NI_{\text{common}}/\Delta invested\ capital\) from P9 to P10. The high D/R figures reflect recovery from depressed income over a small one-year capital increment and are not used as terminal assumptions. Historical comparison is adverse: common net income was negative in four of the latest five fiscal years and known-item-adjusted TTM owner cash was negative, so history does not demonstrate a stable positive marginal return.

Only I has terminal RONIC above \(r\). The 1.32-point premium is supported by Research’s named **efficient-scale and entry-deterrence** barrier in certified large-commercial-aircraft systems together with existing **regulatory standing**. It is not supported by backlog, a single certification or temporary rival weakness. PAC-3’s seven-year contract contribution fades into P7–P9 growth and does not support terminal excess returns.

### Pre-fade and discount-rate sensitivities

“P7 ratios held” keeps P7 segment growth, margins, tax, D&A, capex and working-capital intensity through P10, while retaining 3% perpetual growth.

| Outcome | P7 ratios held | 8.18% | 9.18% base | 10.18% |
|---|---:|---:|---:|---:|
| I | $140.25 | $141.36 | $120.42 | $105.30 |
| C | $94.11 | $96.03 | $82.32 | $72.42 |
| D | $56.19 | $66.95 | $56.23 | $48.59 |
| R | $0.00 | $0.00 | $0.00 | $0.00 |
| B | N/M | $0.00 | $0.00 | $0.00 |

The large I/C pre-fade differences show that the modeled terminal reinvestment normalization—not just the discount rate—is a material valuation risk.

## Financing and unresolved limitations

- I and C generate positive owner cash in every period. D requires $2.76B of cumulative P1–P3 owner funding before turning positive.
- R and B require substantial outside funding under their representative paths. The policy forces that funding through negative owner cash at 9.18%, with no new shares; this is more punitive than assuming opportunistic equity issuance.
- Sustainable refinancing of the existing $45.920B is assumed in I/C/D/R. R uses $2.6B annual interest rather than $2.4B to reflect refinancing pressure. Default or coercive recap belongs exclusively to B.
- Management expects no cash tax until the early 2030s. The schedules forecast normalized GAAP tax expense because common net income is the required starting point and do not add deferred-tax expense back. This is conservative but creates a difference from cash-tax economics.
- Boeing has not disclosed annual revenue recognition, margins or working-capital requirements for F/A-XX or the $14.7B PAC-3 action. The model uses them only as support for BDS growth ranges, not as dollar-for-dollar revenue.
- BCA’s current $90.948B inventory and customer advances make the working-capital schedules the most important non-margin judgment.
- No market quote, analyst estimate, consensus forecast, target price or reverse DCF entered any assumption.

## Source record

All sources were retrieved 2026-10-29 at approximately 19:46 CDT.

| Publisher and source | Precise locator | Use |
|---|---|---|
| SEC/Boeing, [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm) | pp. 1, 3–4, 10, 30–31, 35, 41–48; Statements of Operations, Financial Position and Cash Flows; Notes 5 and 16 | Latest financials, balance sheet, shares, preferred terms, capex, D&A and segments: **S** |
| SEC/Boeing, [Q3 2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/12927/000162828026067411/a202609sep308kprex991.htm) | Tables 1–6, pp. 1–4 | Quarter run rates, HRL gain, production, backlog and awards: **S** |
| SEC/Boeing, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/12927/000162828026004357/ba-20251231.htm) | MD&A BCA/BDS/BGS; pp. 33–43; financial statements pp. 54–56 | 2023–25 history and cash-flow inputs: **S** |
| SEC/Boeing, [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/12927/000001292724000010/ba-20231231.htm) | Segment tables; Consolidated Statements of Cash Flows; capex/D&A tables for 2021–23 | 2021–23 history: **S** |
| Boeing, [“CEO talks plans … path to $10 billion free cash flow”](https://www.boeing.com/features/2026/10/ceo-talks-plans-to-stabilize-737-max-production-and-path-to-10-billion-free-cash-flow) | “Looking ahead” paragraphs | Company FCF targets: **S company statement** |
| Boeing management via Quartr/StockAnalysis, [Q3 2026 earnings call transcript](https://stockanalysis.com/stocks/ba/transcripts/717105-q3-2026/) | Management remarks 143, 153–170, 185–212, 307–313 and 423–437 | Production, margins, capex, FCF and cash-tax targets: **primary management remarks; transcript outside source** |
| Boeing, [PAC-3 seven-year contract release](https://investors.boeing.com/investors/news/press-release-details/2026/Boeing-receives-seven-year-contract-to-accelerate-PAC-3-MSE-seeker-output/default.aspx) | Opening bullets and first three paragraphs | Contract amount, duration and production scope: **S company statement** |
| Prior stages | [Research](/C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BA-20261029T235003Z-cc79/research.md) and [Weigh](/C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BA-20261029T235003Z-cc79/weigh.md) | Research baseline; Weigh partition rule and outcome table | Fixed baseline, moats, outcomes and probabilities |

Change log:

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| First representative-path DCF completed | I | 0.30 → 0.30 | Not set → $120.42 |
| First representative-path DCF completed | C | 0.39 → 0.39 | Not set → $82.32 |
| First representative-path DCF completed | D | 0.09 → 0.09 | Not set → $56.23 |
| Equity floor binds after owner funding | R | 0.18 → 0.18 | Not set → $0.00; unfloored $(7.69) |
| Zero common recovery and equity floor | B | 0.04 → 0.04 | Not set → $0.00; unfloored $(13.14) |

Outcome table:

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| I | Integrated recovery | 0.30 | $120.42 |
| C | Commercial-led recovery | 0.39 | $82.32 |
| D | Defense-led survival | 0.09 | $56.23 |
| R | Industrial relapse | 0.18 | $0.00 |
| B | Balance-sheet reset | 0.04 | $0.00 |