`r = 9.2700% = 4.8600% Treasury 10-year nominal par yield (2026-11-06, U.S. Treasury) + 4.4100% implied U.S. ERP, trailing 12 months with adjusted payout (2026-11-01, Damodaran); valuation date 2026-11-09; diluted shares 2,643.241253m; excess/financing assets $128.796bn; L = 31.456640% = $83.669bn debt / $265.982bn invested capital; schedules are USD billions except per-share amounts, ratios, and DAP in billions.`

# META — Stage 3: Model

## Result

The probability-weighted scenario value is **$486.53 per share**. This is a probability-weighted scenario value, not a statistical expectation or a market-price target.

| Outcome | Probability | Per share | Net borrowing = 0 | `r − 100 bp` | `r + 100 bp` | Period-5 ratios held |
|---|---:|---:|---:|---:|---:|---:|
| O1 Agent ecosystem | 20% | $1,085.63 | $1,005.72 | $1,388.83 | $881.51 | $536.78 |
| O2 Core compounding | 41% | 566.67 | 498.99 | 689.98 | 480.13 | 519.75 |
| O3 Capital sink | 24% | 72.55 | 0.00 | 87.07 | 62.00 | 0.00 |
| O4 Franchise erosion | 10% | 111.61 | 103.43 | 119.52 | 105.23 | 120.50 |
| O5 Forced separation | 4% | 212.54 | 177.52 | 245.60 | 187.99 | 214.70 |
| O6 Funding failure | 1% | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 |
| **Probability-weighted** | **100%** | **$486.53** | **$423.17** | **$603.33** | **$406.08** | **$341.09** |

The greatest model risk is O1’s assumed fade in capital intensity and improvement in agent contribution margin: holding period-5 ratios instead reduces O1 by approximately 51%.

No outcome or probability was changed. Model-specific calculations do, however, correct the weigh stage’s coarse near-term owner-cash bands:

- O1 period-1 owner-cash margin is **(2.4)%**, versus the earlier 0–10% range.
- O2 period-1 margin is **1.2%**, versus 8–16%.
- O3 period-1 margin is **(10.2)%**, versus (5)%–8%.

The difference arises from applying the required fixed leverage share to much higher capex rather than allowing each outcome to borrow whatever it needs. The underlying outcome mechanisms and probabilities remain unchanged.

The calculations are reproduced in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/META/META-20261109T192349Z-ae13/workings/03-model-dcf.ps1), which ends in `PASS`.

## Rate, capital structure, and starting balance sheet

The newest Treasury observation available before the valuation time was the November 6, 2026 nominal ten-year par yield of 4.86%. The Treasury describes it as an interpolated par yield based on indicative closing bid prices. [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), table row November 6, 2026.

Damodaran’s November 1, 2026 implied ERP was 4.41% for the required trailing-12-month adjusted-payout version. [Damodaran Online, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), “Implied ERP on November 1, 2026.”

Decimal arithmetic, with no intermediate rounding:

\[
r=0.0486+0.0441=0.0927
\]

### Leverage

Latest-balance-sheet debt is $83.669 billion: $2.747 billion current plus $80.922 billion non-current.

Invested capital is reconstructed as:

\[
83.669+272.386-90.073=265.982
\]

where $272.386 billion is reported common equity and $90.073 billion is research-stage excess liquid and non-marketable assets. Therefore:

\[
L=\frac{83.669}{265.982}=31.456639923\%
\]

The operating-balance-sheet decomposition is:

| Opening balance, 2026-09-30 | Amount |
|---|---:|
| Net PP&E | $253.222 |
| Operating NWC: receivables + prepaid assets − payables − accrued current liabilities | (23.038) |
| Other operating capital, balancing amount | 35.798 |
| **Invested capital** | **$265.982** |

Other operating capital includes minimum operating liquidity, restricted operating cash, goodwill, lease positions, and other non-current operating assets net of non-debt liabilities. The filing does not provide segment assets or a clean operating/non-operating classification for every balance. [Meta September 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm), balance sheet and Notes 5–9.

For O1–O5, each period’s:

\[
\text{net borrowing}=L(\text{capex}-\text{D\&A}+\Delta WC+\text{other reinvestment})
\]

O6 has no incremental borrowing because unavailable financing is its defining mechanism. Existing maturities are assumed refinanced at zero net borrowing where the company remains solvent.

### Excess and post-balance-sheet assets

| Component | Amount | Treatment |
|---|---:|---|
| Research-stage excess assets at September 30 | $90.073 | Added at carrying amount; investment income excluded from forecast |
| Preferred cash closed October 29 | 12.500 | Added because preferred-equivalent shares are in dilution |
| Forward-sale proceeds | 28.654 | Contractual future proceeds |
| PV of forward proceeds at `r`, treated as a P1-end receipt | 26.223 | Added instead of nominal amount |
| **Total added to equity value** | **$128.796** | Same in O1–O5 |
| Planned Class C ATM | — | Excluded: no issued shares, price, or proceeds at valuation date |

The diluted denominator is the high end of the corrected economic range: 2.577241 billion prior diluted units plus 46 million forward shares plus 20 million mandatory-convertible equivalents. The planned ATM is excluded. Preferred dividends of $0.813 billion are charged in P1 and P2 and $0.609 billion in P3 before scheduled conversion.

Unreported operating cash generated or spent between September 30 and November 9 cannot be established. It is excluded. Known financing transactions are included as above, and the forecast counts only operating cash flows after November 9.

## Baseline and assumption register

Starting TTM segment revenue is derived as fiscal 2025 plus 2026 year-to-date less 2025 year-to-date:

| Starting line | Amount |
|---|---:|
| Advertising | $235.587 |
| FoA other | 3.787 |
| Reality Labs | 2.231 |
| Total | 241.605 |
| September DAP | 3.640bn |

### Assumption register

“F” is a sourced fact, “D” a derived figure, and “J” a modeling judgment.

| ID | Assumption | Outcomes | Value and period | Evidence and uncertainty |
|---|---|---|---|---|
| A1 | Equity hurdle | All | 9.2700% throughout | D from Treasury 4.86% and Damodaran 4.41%. Only ±100 bp sensitivity varies it. |
| A2 | Revenue drivers | All | Advertising = prior advertising × impression change × price change | Meta defines price per ad as advertising revenue divided by delivered ads. Drivers are J, anchored to Q3’s reported +10% impressions and +14% price. |
| A3 | Agent revenue | O1 | $5bn P1, rising to $200bn P7 and $290bn P10 | J. Muse, Business Agent, connector and commerce adoption are evidenced, but separate revenue is undisclosed. |
| A4 | Agent contribution margin | O1 | (80)% P1, positive in P3, 38% P7 and 47% P10 | J. Early compute limits and required efficiency advances support initial losses; no published unit economics exist. |
| A5 | Core FoA margins | O1–O5 | Outcome-specific, 14–48% | J anchored to 2025 FoA 51.55%, reported TTM 41.01%, and approximately 45.98% after only the identified multistate charge. |
| A6 | Reality Labs operating income | O1–O5 | P1 loss $15–17bn; outcome-specific fade | J anchored to management’s approximately $15bn 2027 loss statement. O3 remains worse; O1 reaches modest profit by P10. |
| A7 | SBC | All operating paths | 7–12% of revenue, already in operating expense | 2021–2025 history was 7.77–10.40%; TTM expense remains elevated. No addback is made. |
| A8 | Capex | All | P1 $115–175bn; outcome-specific fade | History rose from 16.3% of revenue in 2021 to 35.9% in 2025 and 44.7% TTM. FY2026 guidance was $135–145bn. Maintenance/growth split is undisclosed. |
| A9 | D&A | All | P1 $32–35bn; outcome-specific thereafter | History rose from 6.76% to 9.42% of revenue; TTM was 10.31%. Net PP&E increased to $253.222bn from $176.400bn at year-end 2025. |
| A10 | Working capital | O1–O5 | Generally 0.5–1.0% of revenue investment; releases in contraction paths | Historical revenue ratios ranged from a 4.87% release to a 0.44% investment. Positive assumptions are conservative for growth; O4 releases working capital while shrinking. |
| A11 | Other reinvestment | O1–O5 | 0–3% of revenue | J anchored to $6.614bn TTM acquisitions and non-marketable purchases. Forecast amounts are operating reinvestment and are not separately added as excess assets. |
| A12 | Tax | O1–O4 | 16–17.5% P1, fading to 18% | Q4 guidance was 15–17%. The 2026 reported rate is distorted by CAMT relief and legal/tax remeasurement. |
| A13 | Separation tax | O5 | 20–22% during transition, then 18% | J for tax leakage and lost consolidation benefits. No company target exists. |
| A14 | Interest rate | O1–O2 | 5.25% | D/J from approximately $4.40bn current interest obligations on $84bn face debt. |
| A15 | Adverse-path interest | O3–O5 | Rises to 6.45% | The May 2026 notes’ disclosed effective rates extend to 6.48%; no financial covenants apply to the existing notes. |
| A16 | Terminal growth | O1/O2/O3/O4/O5 | 4.0% / 3.5% / 2.0% / 0% / 2.5% | J bounded by the September 2026 FOMC medians of 2.0% longer-run real GDP growth and 2.0% inflation. |
| A17 | Default recovery | O6 | Zero common recovery in P2 | J. The path’s negative P1 owner cash and senior claims consume the otherwise excess assets. |
| A18 | Repurchases/dividends | All | No separate forecast | Shares remain constant; owner cash is valued before discretionary distributions. |
| A19 | Acquisitions | All | Included in other reinvestment | No separate acquisition forecast or addback. |

## Period 1 construction

P1 is November 9, 2026 through November 9, 2027. It consists of 52/92 of Q4 2026, full Q1–Q3 2027, and 40/92 of Q4 2027. Q4 2026 uses the guidance midpoint for O1–O3, values within guidance for O4–O5, and a post-guidance shock for O6.

| Outcome | Remaining Q4 2026 | Q1 2027 | Q2 2027 | Q3 2027 | First 40 days Q4 2027 | P1 |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $42.109 | $80.583 | $84.824 | $86.521 | $39.830 | $291.800 |
| O2 | 42.109 | 77.696 | 81.786 | 83.421 | 38.404 | 281.349 |
| O3 | 42.109 | 75.574 | 79.552 | 81.143 | 37.355 | 273.666 |
| O4 | 41.261 | 69.400 | 73.053 | 74.514 | 34.303 | 251.312 |
| O5 | 41.826 | 72.125 | 75.921 | 77.439 | 35.650 | 261.176 |
| O6 | 36.739 | 56.892 | 59.886 | 61.084 | 28.120 | 206.018 |

Common comparators:

- Q3 annualized revenue: $258.404 billion.
- Q3 annualized capex: $139.640 billion.
- Q3 annualized depreciation: $27.240 billion.
- Q3 operating margin excluding only the $9.89 billion legal charge: 35.414%.
- Q3 reported tax rate: 24.160%; Q4 guidance was 15–17%.
- FY2026 capex guidance: $135–145 billion.
- Contractual commitments due in 2027: $121.41 billion, not all capex and potentially overlapping lease commitments.
- Management’s 2027 Reality Labs loss statement: approximately $15 billion.

### Period-1 comparison table

| Outcome / line | Outcome P1 | Guidance | Latest-quarter annualized run rate | P1 management target or signed contract |
|---|---:|---|---:|---|
| O1 Revenue | $291.800 | Q4 $73–76bn; $298bn annualized midpoint | $258.404 | No quantitative agent-revenue target |
| O1 Operating margin | 34.42% | 2026 OI excluding Q3 charge above 2025 | 35.41% ex identified charge | RL loss approximately $15bn in 2027 |
| O1 Capex | $150.000 | FY2026 $135–145bn | $139.640 | $121.41bn commitments due in 2027 |
| O1 D&A | 32.000 | None | At least 27.240 depreciation | None |
| O1 Tax | 16.0% | Q4 15–17% | 24.16% reported | None |
| O2 Revenue | $281.349 | Same | $258.404 | No 2027 revenue target |
| O2 Operating margin | 37.31% | Same | 35.41% | RL loss approximately $15bn |
| O2 Capex | $145.000 | $135–145bn | $139.640 | Commitments as above |
| O2 D&A | 32.000 | None | 27.240 | None |
| O2 Tax | 16.0% | 15–17% | 24.16% | None |
| O3 Revenue | $273.666 | Same | $258.404 | No 2027 revenue target |
| O3 Operating margin | 34.44% | Same | 35.41% | Model assumes RL loss $17bn, worse than target |
| O3 Capex | $175.000 | $135–145bn | $139.640 | Commitments plus continued excess build |
| O3 D&A | 35.000 | None | 27.240 | None |
| O3 Tax | 16.0% | 15–17% | 24.16% | None |
| O4 Revenue | $251.312 | Same | $258.404 | No target |
| O4 Operating margin | 28.72% | Same | 35.41% | No erosion-case target |
| O4 Capex | $115.000 | $135–145bn | $139.640 | Contractual obligations constrain immediate cuts |
| O4 D&A | 32.000 | None | 27.240 | None |
| O4 Tax | 17.5% | 15–17% | 24.16% | None |
| O5 Revenue | $261.176 | Same | $258.404 | No separation target |
| O5 Operating margin | 32.92% | Same | 35.41% | RL loss approximately $15bn before remedy |
| O5 Capex | $135.000 | $135–145bn | $139.640 | Existing contracts remain before separation |
| O5 D&A | 32.000 | None | 27.240 | None |
| O5 Tax | 20.0% | 15–17% | 24.16% | Separation leakage is J |
| O6 Revenue | $206.018 | Guidance superseded by shock | $258.404 | None |
| O6 Operating margin | 5.18% | Guidance superseded | 35.41% | None |
| O6 Capex | $160.000 | Guidance superseded | $139.640 | Non-cancellable build before funding failure |
| O6 D&A | 35.000 | None | 27.240 | None |
| O6 Tax | 0% | Not applicable after losses | 24.16% | No tax benefit assumed |

Justifications required by the 2%/10% rules:

- O1 revenue is 12.9% above the Q3 run rate, supported by Q4’s $298 billion annualized midpoint and Q3’s 26% revenue momentum. It remains below the annualized guidance midpoint.
- O1 and O2 capex exceed the FY2026 midpoint by 7.1% and 3.6% because P1 predominantly covers 2027, when management said investment would remain aggressive and $121.41 billion of commitments fall due.
- O3 capex is 25% above the midpoint and 25.3% above the Q3 run rate because excess deployment is its defining mechanism.
- O4 capex is 17.6% below the run rate because management reacts to franchise erosion, while contractual obligations prevent a faster initial cut.
- O6 revenue is 20.3% below the run rate and capex 14.6% above it because demand collapses after commitments are made.
- All P1 D&A amounts exceed the Q3 depreciation run rate by more than 10%, reflecting the increase in net PP&E from $176.4 billion at year-end 2025 to $253.222 billion at September 2026.
- O4’s margin reduction is the erosion mechanism. O6’s reduction is the pre-default shock.
- Normal-path tax rates use the newer 15–17% guidance instead of the distorted Q3 reported rate. O5’s 20% includes separation leakage.

## O1 — Agent ecosystem

Meta’s advertising network continues growing while paid agents become 14.7% of revenue by P4 and 28.0% by P7. Agent contribution profit becomes positive in P3. The model reaches two late owner-cash margins above 15% in P8 and P9 and therefore passes the complete O1 test in P10.

### Income and segment schedule

| P / end | DAP | Impr./price | Ad | Other | Agent | RL | Revenue | OI / margin | Interest | Tax | Pref. | NI common | SBC memo |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 3.713 | 8.0% / 10.0% | $279.877 | $4.469 | $5.000 | $2.454 | $291.800 | $100.425 / 34.42% | $4.393 | $15.365 | $0.813 | $79.855 | $29.180 |
| 2 / 2028-11-09 | 3.787 | 6.0 / 8.0 | 320.404 | 5.184 | 15.000 | 2.700 | 343.287 | 121.503 / 35.39% | 6.486 | 18.978 | 0.813 | 95.226 | 34.329 |
| 3 / 2029-11-09 | 3.855 | 5.0 / 7.0 | 359.973 | 5.909 | 35.000 | 2.915 | 403.798 | 150.738 / 37.33% | 8.770 | 24.135 | 0.609 | 117.225 | 38.361 |
| 4 / 2030-11-09 | 3.913 | 4.0 / 6.0 | 396.835 | 6.618 | 70.000 | 3.149 | 476.602 | 182.054 / 38.20% | 11.150 | 29.908 | — | 140.996 | 42.894 |
| 5 / 2031-11-09 | 3.960 | 3.5 / 5.5 | 433.314 | 7.280 | 110.000 | 3.338 | 553.932 | 222.173 / 40.11% | 13.533 | 37.555 | — | 171.085 | 47.084 |
| 6 / 2032-11-09 | 4.000 | 3.0 / 5.0 | 468.629 | 7.863 | 155.000 | 3.505 | 634.996 | 267.551 / 42.13% | 15.756 | 45.323 | — | 206.472 | 50.800 |
| 7 / 2033-11-09 | 4.032 | 2.5 / 4.5 | 501.960 | 8.413 | 200.000 | 3.645 | 714.018 | 316.979 / 44.39% | 17.734 | 53.864 | — | 245.381 | 53.551 |
| 8 / 2034-11-09 | 4.056 | 2.0 / 4.0 | 532.479 | 8.918 | 240.000 | 3.754 | 785.151 | 358.671 / 45.68% | 19.428 | 61.064 | — | 278.179 | 54.961 |
| 9 / 2035-11-09 | 4.076 | 1.5 / 3.0 | 556.680 | 9.364 | 270.000 | 3.848 | 839.892 | 393.201 / 46.82% | 20.879 | 67.018 | — | 305.304 | 58.792 |
| 10 / 2036-11-09 | 4.092 | 1.0 / 3.0 | 579.115 | 9.738 | 290.000 | 3.925 | 882.778 | 419.949 / 47.57% | 22.109 | 71.611 | — | 326.229 | 61.794 |

### Owner cash and operating balance sheet

| P | NI common | D&A | Capex | WC inv. | Other inv. | Net borrowing | Owner cash / margin | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $79.855 | $32.000 | $150.000 | $2.918 | $5.836 | $39.873 | $(7.026) / (2.41)% | $392.736 | $123.542 |
| 2 | 95.226 | 42.000 | 170.000 | 3.433 | 6.866 | 43.504 | 0.432 / 0.13% | 531.035 | 167.046 |
| 3 | 117.225 | 53.000 | 185.000 | 4.038 | 8.076 | 45.333 | 18.444 / 4.57% | 675.149 | 212.379 |
| 4 | 140.996 | 65.000 | 195.000 | 4.766 | 9.532 | 45.391 | 42.089 / 8.83% | 819.447 | 257.770 |
| 5 | 171.085 | 77.000 | 195.000 | 5.539 | 11.079 | 42.346 | 78.813 / 14.23% | 954.065 | 300.117 |
| 6 | 206.472 | 88.000 | 190.000 | 6.350 | 11.430 | 37.679 | 124.371 / 19.59% | 1,073.844 | 337.795 |
| 7 | 245.381 | 96.000 | 180.000 | 7.140 | 11.424 | 32.263 | 175.080 / 24.52% | 1,176.409 | 370.059 |
| 8 | 278.179 | 101.000 | 170.000 | 7.852 | 10.992 | 27.633 | 217.968 / 27.76% | 1,264.253 | 397.691 |
| 9 | 305.304 | 104.000 | 160.000 | 8.399 | 10.079 | 23.428 | 254.255 / 30.27% | 1,338.730 | 421.120 |
| 10 | 326.229 | 106.000 | 150.000 | 8.828 | 8.828 | 19.395 | 283.969 / 32.17% | 1,400.386 | 440.514 |

### Partition tests

Codes: `D/S` are default/separation; `E` is the two-period erosion test; `A2` is two consecutive positive agent-contribution periods; `LC` counts P8–P10 owner-cash margins at least 15%; `PBM/N/K` are pre-borrow margin, P4+ negative count, and capital-sink-period test. `Own` is the ordered outcome pass.

| P | D/S | DAPg / adg | E | Agent share / A2 | OCM / LC | PBM / N / K | Own |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0/0 | 2.0% / 18.8% | 0 | 1.7% / 0 | (2.4)% / 0 | (16.1)% / 0 / 0 | 0 |
| 2 | 0/0 | 2.0 / 14.5 | 0 | 4.4 / 0 | 0.1 / 0 | (12.5) / 0 / 0 | 0 |
| 3 | 0/0 | 1.8 / 12.4 | 0 | 8.7 / 0 | 4.6 / 0 | (6.7) / 0 / 0 | 0 |
| 4 | 0/0 | 1.5 / 10.2 | 0 | 14.7 / 1 | 8.8 / 0 | (0.7) / 1 / 0 | 0 |
| 5 | 0/0 | 1.2 / 9.2 | 0 | 19.9 / 1 | 14.2 / 0 | 6.6 / 1 / 0 | 0 |
| 6 | 0/0 | 1.0 / 8.2 | 0 | 24.4 / 1 | 19.6 / 0 | 13.7 / 1 / 0 | 0 |
| 7 | 0/0 | 0.8 / 7.1 | 0 | 28.0 / 1 | 24.5 / 0 | 20.0 / 1 / 0 | 0 |
| 8 | 0/0 | 0.6 / 6.1 | 0 | 30.6 / 1 | 27.8 / 1 | 24.2 / 1 / 0 | 0 |
| 9 | 0/0 | 0.5 / 4.5 | 0 | 32.1 / 1 | 30.3 / 2 | 27.5 / 1 / 0 | 0 |
| 10 | 0/0 | 0.4 / 4.0 | 0 | 32.9 / 1 | 32.2 / 3 | 30.0 / 1 / 0 | **1** |

### Terminal and value

| Terminal line | Value |
|---|---:|
| Revenue | $918.089 |
| Operating margin | 44.0% |
| D&A / capex | $100.990 / $137.713 |
| WC / other reinvestment | $9.181 / $9.181 |
| Net investment / net borrowing | $55.085 / $17.328 |
| Owner cash | $274.525 |
| Reinvestment rate | 16.63% |
| Implied return on new capital | 24.05% |
| Balance-sheet ROIC | 23.65% |
| PV P1–P10 / PV terminal | $594.136 / $2,146.653 |
| Excess assets | $128.796 |
| Equity value / per share | $2,869.586bn / **$1,085.63** |

The 24.05% return on new capital exceeds `r`. It is justified only inside O1 by the existing multi-sided FoA network, proprietary interaction/performance data, and the outcome-dependent agent complement/workflow switching barrier required by the partition test. Holding P5 margins and reinvestment ratios reduces the value to $536.78.

## O2 — Core compounding

Agent revenue remains immaterial and therefore does not appear separately. Advertising growth fades from 16.6% to 3.0%; user growth remains positive. Replacement and AI capex stays substantial enough to keep late owner-cash margins within the weigh-stage range.

### Income and segment schedule

| P / end | DAP | Impr./price | Ad | Other | RL | Revenue | OI / margin | Interest | Tax | Pref. | NI common | SBC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-09 | 3.695 | 7.0% / 9.0% | $274.765 | $4.241 | $2.343 | $281.349 | $104.973 / 37.31% | $4.393 | $16.093 | $0.813 | $83.675 | $28.135 |
| 2 | 3.739 | 5.0 / 7.0 | 308.699 | 4.666 | 2.460 | 315.824 | 124.880 / 39.54% | 6.328 | 19.561 | 0.813 | 98.178 | 30.951 |
| 3 | 3.776 | 4.0 / 6.0 | 340.309 | 5.039 | 2.558 | 347.906 | 144.407 / 41.51% | 8.273 | 23.143 | 0.609 | 112.382 | 33.051 |
| 4 | 3.807 | 3.5 / 5.0 | 369.831 | 5.392 | 2.635 | 377.858 | 163.602 / 43.30% | 9.978 | 26.884 | — | 126.741 | 34.007 |
| 5 | 3.829 | 3.0 / 4.0 | 396.163 | 5.715 | 2.714 | 404.592 | 181.883 / 44.95% | 11.376 | 30.691 | — | 139.816 | 34.390 |
| 6 | 3.849 | 2.5 / 3.5 | 420.280 | 6.001 | 2.768 | 429.049 | 199.615 / 46.52% | 12.500 | 33.681 | — | 153.434 | 34.324 |
| 7 | 3.864 | 2.0 / 3.0 | 441.546 | 6.271 | 2.823 | 450.640 | 211.952 / 47.03% | 13.399 | 35.740 | — | 162.813 | 33.798 |
| 8 | 3.876 | 1.5 / 2.5 | 459.373 | 6.522 | 2.852 | 468.747 | 219.300 / 46.78% | 14.369 | 36.888 | — | 168.043 | 35.156 |
| 9 | 3.883 | 1.0 / 2.5 | 475.566 | 6.750 | 2.880 | 485.196 | 225.689 / 46.51% | 15.443 | 37.844 | — | 172.401 | 36.390 |
| 10 | 3.891 | 0.5 / 2.5 | 489.892 | 6.986 | 2.909 | 499.788 | 231.049 / 46.23% | 16.670 | 38.588 | — | 175.790 | 37.484 |

### Owner cash and balance sheet

| P | NI | D&A | Capex | WC | Other | Borrowing | Owner cash / margin | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $83.675 | $32.000 | $145.000 | $1.407 | $2.813 | $36.874 | $3.328 / 1.18% | $383.202 | $120.543 |
| 2 | 98.178 | 42.000 | 155.000 | 1.579 | 3.158 | 37.036 | 17.477 / 5.53% | 500.940 | 157.579 |
| 3 | 112.382 | 52.000 | 150.000 | 1.740 | 3.479 | 32.469 | 41.632 / 11.97% | 604.158 | 190.048 |
| 4 | 126.741 | 61.000 | 140.000 | 1.889 | 3.779 | 26.634 | 68.706 / 18.18% | 688.826 | 216.682 |
| 5 | 139.816 | 68.000 | 130.000 | 2.023 | 4.046 | 21.412 | 93.159 / 23.03% | 756.895 | 238.094 |
| 6 | 153.434 | 72.000 | 120.000 | 2.145 | 4.290 | 17.124 | 116.122 / 27.06% | 811.331 | 255.217 |
| 7 | 162.813 | 73.000 | 125.000 | 2.253 | 4.506 | 18.484 | 122.538 / 27.19% | 870.090 | 273.701 |
| 8 | 168.043 | 72.000 | 130.000 | 2.344 | 4.687 | 20.457 | 123.469 / 26.34% | 935.121 | 294.158 |
| 9 | 172.401 | 70.000 | 137.000 | 2.426 | 4.852 | 23.365 | 121.488 / 25.04% | 1,009.399 | 317.523 |
| 10 | 175.790 | 68.000 | 145.000 | 2.499 | 4.998 | 26.580 | 117.874 / 23.58% | 1,093.896 | 344.103 |

### Partition tests

All default, separation, erosion, and agent tests remain zero. Pre-borrowing margin becomes positive in P3 and never records a P4+ negative period.

| P | DAPg / adg | OCM | PBM / negative count | Own |
|---:|---:|---:|---:|---:|
| 1 | 1.5% / 16.6% | 1.2% | (11.9)% / 0 | 0 |
| 2 | 1.2 / 12.4 | 5.5 | (6.2) / 0 | 0 |
| 3 | 1.0 / 10.2 | 12.0 | 2.6 / 0 | 0 |
| 4 | 0.8 / 8.7 | 18.2 | 11.1 / 0 | 0 |
| 5 | 0.6 / 7.1 | 23.0 | 17.7 / 0 | 0 |
| 6 | 0.5 / 6.1 | 27.1 | 23.1 / 0 | 0 |
| 7 | 0.4 / 5.1 | 27.2 | 23.1 / 0 | 0 |
| 8 | 0.3 / 4.0 | 26.3 | 22.0 / 0 | 0 |
| 9 | 0.2 / 3.5 | 25.0 | 20.2 / 0 | 0 |
| 10 | 0.2 / 3.0 | 23.6 | 18.3 / 0 | **1, residual** |

### Terminal and value

| Terminal line | Value |
|---|---:|
| Revenue / growth | $517.280 / 3.5% |
| Operating margin | 42.0% |
| D&A / capex | $51.728 / $93.110 |
| WC / other | $5.173 / $5.173 |
| Net investment / borrowing | $51.728 / $16.272 |
| Owner cash | $127.882 |
| Reinvestment rate / return on new capital | 29.04% / 12.05% |
| Balance-sheet ROIC | 16.29% |
| PV flows / terminal | $455.721 / $913.319 |
| Equity / per share | $1,497.836bn / **$566.67** |

The 12.05% return on new capital exceeds `r` only because O2 preserves the current FoA network and proprietary data barriers. It is materially below O1’s return and only 278 basis points above the hurdle.

## O3 — Capital sink

FoA remains competitive: DAP never declines and advertising remains positive. Capex reaches $250 billion while agent revenue remains immaterial. Pre-borrowing owner cash is negative in P4–P8; the capital-sink test first passes in P6.

### Income and segment schedule

| P | DAP | Impr./price | Ad | Other | RL | Revenue | OI / margin | Interest | Tax | Pref. | NI | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.684 | 6.0% / 7.0% | $267.203 | $4.166 | $2.298 | $273.666 | $94.261 / 34.44% | $4.393 | $14.379 | $0.813 | $74.677 | $30.103 |
| 2 | 3.721 | 4.0 / 5.0 | 291.785 | 4.499 | 2.367 | 298.651 | 103.477 / 34.65% | 7.190 | 15.887 | 0.813 | 79.587 | 32.852 |
| 3 | 3.750 | 3.0 / 4.0 | 312.561 | 4.769 | 2.414 | 319.744 | 108.932 / 34.07% | 10.455 | 16.741 | 0.609 | 81.126 | 35.172 |
| 4 | 3.769 | 2.0 / 4.0 | 331.564 | 5.007 | 2.462 | 339.034 | 114.263 / 33.70% | 14.046 | 17.538 | — | 82.679 | 35.599 |
| 5 | 3.784 | 2.0 / 3.0 | 348.341 | 5.208 | 2.487 | 356.036 | 118.349 / 33.24% | 17.814 | 18.096 | — | 82.439 | 37.384 |
| 6 | 3.795 | 1.5 / 2.5 | 362.406 | 5.364 | 2.512 | 370.282 | 121.075 / 32.70% | 21.477 | 17.928 | — | 81.670 | 37.028 |
| 7 | 3.803 | 1.0 / 2.5 | 375.180 | 5.525 | 2.512 | 383.217 | 123.054 / 32.11% | 24.276 | 17.780 | — | 80.998 | 38.322 |
| 8 | 3.807 | 0.5 / 2.5 | 386.483 | 5.663 | 2.512 | 394.658 | 128.172 / 32.48% | 26.663 | 18.272 | — | 83.238 | 39.466 |
| 9 | 3.807 | 0.5 / 2.0 | 396.183 | 5.776 | 2.512 | 404.472 | 132.705 / 32.81% | 28.636 | 18.732 | — | 85.337 | 40.447 |
| 10 | 3.807 | 0.5 / 1.5 | 404.137 | 5.892 | 2.512 | 412.541 | 136.610 / 33.11% | 30.193 | 19.155 | — | 87.262 | 41.254 |

### Owner cash and balance sheet

| P | NI | D&A | Capex | WC | Other | Borrowing | Owner cash / margin | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $74.677 | $35.000 | $175.000 | $1.368 | $8.210 | $47.052 | $(27.849) / (10.18)% | $415.560 | $130.721 |
| 2 | 79.587 | 48.000 | 200.000 | 1.493 | 8.960 | 51.102 | (31.764) / (10.64)% | 578.013 | 181.824 |
| 3 | 81.126 | 65.000 | 220.000 | 1.599 | 9.592 | 52.278 | (32.786) / (10.25)% | 744.204 | 234.102 |
| 4 | 82.679 | 85.000 | 235.000 | 1.695 | 10.171 | 50.918 | (28.270) / (8.34)% | 906.070 | 285.019 |
| 5 | 82.439 | 105.000 | 245.000 | 1.780 | 10.681 | 47.959 | (22.063) / (6.20)% | 1,058.532 | 332.978 |
| 6 | 81.670 | 125.000 | 250.000 | 1.851 | 11.108 | 43.398 | (12.892) / (3.48)% | 1,196.491 | 376.376 |
| 7 | 80.998 | 145.000 | 250.000 | 1.916 | 10.730 | 37.008 | 0.359 / 0.09% | 1,314.138 | 413.384 |
| 8 | 83.238 | 160.000 | 245.000 | 1.973 | 10.261 | 30.587 | 16.590 / 4.20% | 1,411.372 | 443.970 |
| 9 | 85.337 | 170.000 | 235.000 | 2.022 | 9.707 | 24.137 | 32.744 / 8.10% | 1,488.102 | 468.107 |
| 10 | 87.262 | 175.000 | 225.000 | 2.063 | 9.076 | 19.232 | 45.356 / 10.99% | 1,549.240 | 487.339 |

### Partition tests

Default, separation, erosion, and agent tests remain zero.

| P | DAPg / adg | OCM | PBM | P4+ negative count | Sink-period pass | Ordered O3 pass |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1.2% / 13.4% | (10.2)% | (27.4)% | 0 | 0 | 0 |
| 2 | 1.0 / 9.2 | (10.6) | (27.7) | 0 | 0 | 0 |
| 3 | 0.8 / 7.1 | (10.3) | (26.6) | 0 | 0 | 0 |
| 4 | 0.5 / 6.1 | (8.3) | (23.4) | 1 | 0 | 0 |
| 5 | 0.4 / 5.1 | (6.2) | (19.7) | 2 | 0 | 0 |
| 6 | 0.3 / 4.0 | (3.5) | (15.2) | 3 | **1** | **1** |
| 7 | 0.2 / 3.5 | 0.1 | (9.6) | 4 | 1 | 1 |
| 8 | 0.1 / 3.0 | 4.2 | (3.5) | 5 | 1 | 1 |
| 9 | 0.0 / 2.5 | 8.1 | 2.1 | 5 | 1 | 1 |
| 10 | 0.0 / 2.0 | 11.0 | 6.3 | 5 | 0 currently; prior trigger retained | 1 |

### Terminal and value

| Terminal line | Value |
|---|---:|
| Revenue / growth | $420.791 / 2.0% |
| Operating margin | 28.0% |
| D&A / capex | $147.277 / $201.980 |
| WC / other | $4.208 / $8.416 |
| Net investment / borrowing | $67.327 / $21.179 |
| Owner cash | $24.690 |
| Reinvestment rate / return on new capital | 69.69% / 2.87% |
| Balance-sheet ROIC | 6.24% |
| PV flows / terminal | $(76.996) / $139.954 |
| Equity / per share | $191.754bn / **$72.55** |
| Value with zero borrowing | **$0**, after common-equity floor |

O3 earns less than `r` both on new capital and its terminal balance sheet. No moat-based excess return is assumed. Holding P5 ratios causes the common-equity floor to bind.

## O4 — Franchise erosion

DAP and advertising revenue decline together in P3 and P4, so the erosion test first passes in P4. Advertising eventually stabilizes, but margins and owner cash remain structurally impaired.

### Income and segment schedule

| P | DAP | Impr./price | Ad | Other | RL | Revenue | OI / margin | Interest | Tax | Pref. | NI | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.658 | 2.0% / 2.0% | $245.105 | $3.976 | $2.231 | $251.312 | $72.178 / 28.72% | $4.393 | $11.863 | $0.813 | $55.111 | $25.131 |
| 2 | 3.658 | 0.0 / 1.0 | 247.556 | 3.976 | 2.119 | 253.652 | 67.490 / 26.61% | 6.335 | 11.008 | 0.813 | 49.335 | 24.097 |
| 3 | 3.622 | (2.0) / (2.0) | 237.753 | 3.857 | 1.908 | 243.517 | 57.651 / 23.67% | 7.606 | 9.008 | 0.609 | 40.427 | 21.917 |
| 4 | 3.549 | (4.0) / (3.0) | 221.395 | 3.664 | 1.717 | 226.776 | 47.014 / 20.73% | 8.469 | 6.938 | — | 31.607 | 19.276 |
| 5 | 3.478 | (4.0) / (2.0) | 208.289 | 3.481 | 1.545 | 213.315 | 35.236 / 16.52% | 8.954 | 4.731 | — | 21.552 | 17.065 |
| 6 | 3.426 | (3.0) / (1.0) | 200.020 | 3.377 | 1.391 | 204.787 | 33.611 / 16.41% | 8.981 | 4.433 | — | 20.197 | 15.359 |
| 7 | 3.392 | (2.0) / 0.0 | 196.019 | 3.309 | 1.321 | 200.649 | 31.886 / 15.89% | 8.969 | 4.125 | — | 18.792 | 14.045 |
| 8 | 3.375 | (1.0) / 1.0 | 196.000 | 3.276 | 1.321 | 200.597 | 30.884 / 15.40% | 8.957 | 3.947 | — | 17.980 | 14.042 |
| 9 | 3.375 | 0.0 / 1.0 | 197.960 | 3.276 | 1.321 | 202.557 | 30.185 / 14.90% | 8.989 | 3.815 | — | 17.381 | 14.179 |
| 10 | 3.375 | 0.0 / 1.0 | 199.939 | 3.276 | 1.321 | 204.536 | 28.450 / 13.91% | 9.111 | 3.481 | — | 15.858 | 14.318 |

### Owner cash and balance sheet

| P | NI | D&A | Capex | WC | Other | Borrowing | Owner cash / margin | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $55.111 | $32.000 | $115.000 | — | $1.257 | $26.504 | $(2.642) / (1.05)% | $350.239 | $110.173 |
| 2 | 49.335 | 38.000 | 90.000 | (0.507) | 1.268 | 16.597 | 13.171 / 5.19% | 403.000 | 126.770 |
| 3 | 40.427 | 42.000 | 70.000 | (1.218) | 0.974 | 8.731 | 21.402 / 8.79% | 430.756 | 135.501 |
| 4 | 31.607 | 44.000 | 55.000 | (1.134) | 0.680 | 3.318 | 24.378 / 10.75% | 441.302 | 138.819 |
| 5 | 21.552 | 43.000 | 45.000 | (1.067) | 0.427 | 0.428 | 20.619 / 9.67% | 442.663 | 139.247 |
| 6 | 20.197 | 40.000 | 40.000 | (0.819) | 0.205 | (0.193) | 20.618 / 10.07% | 442.048 | 139.053 |
| 7 | 18.792 | 38.000 | 38.000 | (0.602) | — | (0.189) | 19.204 / 9.57% | 441.446 | 138.864 |
| 8 | 17.980 | 36.000 | 38.000 | (0.401) | — | 0.503 | 16.885 / 8.42% | 443.045 | 139.367 |
| 9 | 17.381 | 34.000 | 40.000 | — | — | 1.887 | 13.268 / 6.55% | 449.045 | 141.254 |
| 10 | 15.858 | 32.000 | 42.000 | — | — | 3.146 | 9.004 / 4.40% | 459.045 | 144.400 |

### Partition tests

Default, separation, and agent tests remain zero. Negative pre-borrowing years occur before P4 and do not satisfy O3.

| P | DAPg / adg | Current erosion test | Ordered O4 pass | OCM |
|---:|---:|---:|---:|---:|
| 1 | 0.5% / 4.0% | 0 | 0 | (1.1)% |
| 2 | 0.0 / 1.0 | 0 | 0 | 5.2 |
| 3 | (1.0) / (4.0) | 0 | 0 | 8.8 |
| 4 | (2.0) / (6.9) | **1** | **1** | 10.7 |
| 5 | (2.0) / (5.9) | 1 | 1 | 9.7 |
| 6 | (1.5) / (4.0) | 1 | 1 | 10.1 |
| 7 | (1.0) / (2.0) | 1 | 1 | 9.6 |
| 8 | (0.5) / approximately 0.0 | 1 before rounding | 1 | 8.4 |
| 9 | 0.0 / 1.0 | 0 | 1, prior trigger retained | 6.6 |
| 10 | 0.0 / 1.0 | 0 | 1 | 4.4 |

### Terminal and value

| Terminal line | Value |
|---|---:|
| Revenue / growth | $204.536 / 0% |
| Operating margin | 14.0% |
| D&A / capex | $24.544 / $24.544 |
| Net investment / borrowing | $0 / $0 |
| Owner cash | $15.843 |
| Return on new capital | Not meaningful at zero growth and zero net investment |
| Balance-sheet ROIC | 5.12% |
| PV flows / terminal | $95.784 / $70.430 |
| Equity / per share | $295.011bn / **$111.61** |

## O5 — Forced separation

The representative path assumes a final structural remedy in P3. Advertising and DAP fall during separation, but the P4 recovery prevents the two-consecutive-period O4 test. The aggregate successor businesses retain some within-service network economics, but their return on new capital is below `r`.

### Income and segment schedule

| P | DAP | Impr./price | Ad | Other | RL | Revenue | OI / margin | Interest | Tax | Pref. | NI | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.676 | 4.0% / 4.0% | $254.811 | $4.090 | $2.276 | $261.176 | $85.971 / 32.92% | $4.393 | $16.316 | $0.813 | $64.450 | $26.118 |
| 2 | 3.695 | 2.0 / 3.0 | 267.704 | 4.294 | 2.321 | 274.320 | 90.360 / 32.94% | 6.768 | 16.718 | 0.813 | 66.060 | 26.060 |
| 3 | 3.547 | (5.0) / (5.0) | 241.603 | 3.865 | 2.205 | 247.673 | 39.094 / 15.78% | 9.225 | 6.571 | 0.609 | 22.688 | 22.291 |
| 4 | 3.476 | 1.0 / 2.0 | 248.900 | 3.942 | 2.095 | 254.937 | 70.853 / 27.79% | 10.163 | 13.352 | — | 47.338 | 21.670 |
| 5 | 3.476 | 2.0 / 2.0 | 258.955 | 4.061 | 2.095 | 265.111 | 86.425 / 32.60% | 10.773 | 15.130 | — | 60.522 | 21.209 |
| 6 | 3.493 | 2.0 / 2.0 | 269.417 | 4.182 | 2.095 | 275.694 | 96.496 / 35.00% | 11.348 | 16.178 | — | 68.970 | 22.056 |
| 7 | 3.511 | 1.5 / 2.0 | 278.927 | 4.308 | 2.095 | 285.330 | 103.797 / 36.38% | 11.967 | 16.529 | — | 75.301 | 22.826 |
| 8 | 3.521 | 1.0 / 1.5 | 285.942 | 4.416 | 2.095 | 292.453 | 110.336 / 37.73% | 12.630 | 17.587 | — | 80.119 | 23.396 |
| 9 | 3.528 | 1.0 / 1.5 | 293.134 | 4.526 | 2.095 | 299.755 | 113.111 / 37.73% | 13.378 | 17.952 | — | 81.781 | 23.980 |
| 10 | 3.536 | 1.0 / 1.5 | 300.506 | 4.639 | 2.095 | 307.240 | 115.955 / 37.74% | 14.210 | 18.314 | — | 83.431 | 24.579 |

### Owner cash and balance sheet

| P | NI | D&A | Capex | WC | Other | Borrowing | Owner cash / margin | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $64.450 | $32.000 | $135.000 | $1.306 | $3.918 | $34.043 | $(9.730) / (3.73)% | $374.206 | $117.712 |
| 2 | 66.060 | 40.000 | 115.000 | 1.372 | 4.115 | 25.318 | 10.892 / 3.97% | 454.692 | 143.031 |
| 3 | 22.688 | 45.000 | 85.000 | (1.238) | 7.430 | 14.530 | (8.974) / (3.62)% | 500.884 | 157.561 |
| 4 | 47.338 | 45.000 | 70.000 | — | 5.099 | 9.468 | 26.707 / 10.48% | 530.982 | 167.029 |
| 5 | 60.522 | 42.000 | 65.000 | 1.326 | 3.977 | 8.903 | 41.122 / 15.51% | 559.285 | 175.932 |
| 6 | 68.970 | 40.000 | 65.000 | 1.378 | 4.135 | 9.599 | 48.055 / 17.43% | 589.799 | 185.531 |
| 7 | 75.301 | 38.000 | 65.000 | 1.427 | 4.280 | 10.288 | 52.883 / 18.53% | 622.505 | 195.819 |
| 8 | 80.119 | 36.000 | 67.000 | 1.462 | 4.387 | 11.591 | 54.861 / 18.76% | 659.354 | 207.411 |
| 9 | 81.781 | 35.000 | 70.000 | 1.499 | 4.496 | 12.896 | 53.681 / 17.91% | 700.349 | 220.306 |
| 10 | 83.431 | 35.000 | 73.000 | 1.536 | 4.609 | 13.886 | 53.173 / 17.31% | 744.494 | 234.193 |

### Partition tests

| P | Default | Separation | DAPg / adg | Erosion test | Ordered O5 pass |
|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 1.0% / 8.2% | 0 | 0 |
| 2 | 0 | 0 | 0.5 / 5.1 | 0 | 0 |
| 3 | 0 | **1** | (4.0) / (9.8) | 0 | **1** |
| 4 | 0 | 1 | (2.0) / 3.0 | 0 | 1 |
| 5 | 0 | 1 | 0.0 / 4.0 | 0 | 1 |
| 6 | 0 | 1 | 0.5 / 4.0 | 0 | 1 |
| 7 | 0 | 1 | 0.5 / 3.5 | 0 | 1 |
| 8 | 0 | 1 | 0.3 / 2.5 | 0 | 1 |
| 9 | 0 | 1 | 0.2 / 2.5 | 0 | 1 |
| 10 | 0 | 1 | 0.2 / 2.5 | 0 | 1 |

### Terminal and value

| Terminal line | Value |
|---|---:|
| Revenue / growth | $314.921 / 2.5% |
| Operating margin | 30.0% |
| D&A / capex | $31.492 / $56.686 |
| WC / other | $3.149 / $3.149 |
| Net investment / borrowing | $31.492 / $9.906 |
| Owner cash | $43.498 |
| Reinvestment rate / return on new capital | 40.65% / 6.15% |
| Balance-sheet ROIC | 10.41% |
| PV flows / terminal | $168.213 / $264.774 |
| Equity / per share | $561.783bn / **$212.54** |

## O6 — Funding failure

Revenue contracts sharply, committed capex continues for one period, no new borrowing is available, and owner cash is negative $130.842 billion. Default occurs in P2. Common recovery is zero.

### Pre-default schedule and mechanism

| P | DAP | Ad | Other | RL | Revenue | OI | Interest | NI common | D&A | Capex | Other reinv. | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.531 | $201.427 | $3.030 | $1.562 | $206.018 | $10.668 | $5.397 | $4.459 | $35.000 | $160.000 | $10.301 | $(130.842) |
| 2 | Default | — | — | — | — | — | — | — | — | — | — | — |
| 3 | Post-default | — | — | — | — | — | — | — | — | — | — | — |
| 4 | Post-default | — | — | — | — | — | — | — | — | — | — | — |
| 5 | Post-default | — | — | — | — | — | — | — | — | — | — | — |
| 6 | Post-default | — | — | — | — | — | — | — | — | — | — | — |
| 7 | Post-default | — | — | — | — | — | — | — | — | — | — | — |
| 8 | Post-default | — | — | — | — | — | — | — | — | — | — | — |
| 9 | Post-default | — | — | — | — | — | — | — | — | — | — | — |
| 10 | Post-default | — | — | — | — | — | — | — | — | — | — | — |

| Test | P1 | P2–P10 |
|---|---:|---:|
| Default flag | 0 | **1** |
| Separation flag | 0 | 0 |
| P1 DAP/ad change | (3.0)% / (14.5)% | Not meaningful after default |
| P1 owner-cash margin | (63.5)% | Not meaningful |
| Ordered O6 pass | 0 | **1** |

PV of the modeled P1 common shortfall is negative $119.742 billion. The research-stage excess assets are not added because they are consumed before or in restructuring. Unfloored value is **negative $119.742 billion**; the common-equity floor binds and reported value is **$0 per share**.

## Terminal comparison

P10 total-revenue growth has faded to approximately 5.1% in O1, 3.0% in O2, 2.0% in O3, 1.0% in O4, and 2.5% in O5. Each is within approximately two percentage points of its terminal growth rate.

| Outcome | `g` | Terminal OI margin | D&A / revenue | Capex / revenue | Net reinvestment | Reinvestment rate | New-capital return | BS ROIC | `r` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 4.0% | 44.0% | 11.0% | 15.0% | $55.085bn | 16.63% | 24.05% | 23.65% | 9.27% |
| O2 | 3.5 | 42.0 | 10.0 | 18.0 | 51.728 | 29.04 | 12.05 | 16.29 | 9.27 |
| O3 | 2.0 | 28.0 | 35.0 | 48.0 | 67.327 | 69.69 | 2.87 | 6.24 | 9.27 |
| O4 | 0.0 | 14.0 | 12.0 | 12.0 | 0 | 0 | n.m. | 5.12 | 9.27 |
| O5 | 2.5 | 30.0 | 10.0 | 18.0 | 31.492 | 40.65 | 6.15 | 10.41 | 9.27 |

Only O1 and O2 assume returns on new capital above `r`. O1 requires both current FoA barriers and a demonstrated new agent barrier; O2 relies only on the current multi-sided network and proprietary data. O3–O5 assume new-capital returns at or below the hurdle.

## Sources and limitations

All sources were retrieved November 9, 2026, between 14:07 and 14:22 CST.

| Ref. | Primary source | Locator |
|---|---|---|
| S1 | U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) | November 6, 2026 row; 10-year column; methodology below table |
| S2 | Aswath Damodaran, [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444) | “Implied ERP on November 1, 2026,” trailing 12 month with adjusted payout |
| S3 | Meta, [September 30, 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm) | Balance sheet; Notes 5–10 and 13; MD&A revenue, tax, liquidity and commitments |
| S4 | Meta, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1326801/000162828026003942/meta-20251231.htm) | Statements of income and cash flows; Notes 2, 6–11; segment table |
| S5 | Meta, [Q3 2026 Results](https://investor.atmeta.com/investor-news/press-release-details/2026/Meta-Reports-Third-Quarter-2026-Results/) | Q4 revenue, expenses, tax, capex and Reality Labs guidance |
| S6 | Meta, [Q3 2026 Earnings Call](https://s21.q4cdn.com/399680738/files/content_files/META-Q3-2026-Earnings-Call-Transcript.pdf) | pp. 1–8 and analyst Q&A pp. 9–19 |
| S7 | Meta, [Q3 Follow-Up Call](https://s21.q4cdn.com/399680738/files/content_files/META-Q3-2026-Follow-Up-Call-Transcript.pdf) | pp. 1–5 and 9–11, Muse use, efficiency and selection bias |
| S8 | Meta, [Q2 2026 Earnings Call](https://s21.q4cdn.com/399680738/files/doc_financials/2026/q2/META-Q2-2026-Earnings-Call-Transcript.pdf) | pp. 8–14, infrastructure capacity, flexibility and financing |
| S9 | Meta, [Mandatory Convertible Preferred 424B5](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436405/d133631d424b5.htm) | Offering summary, dividends and conversion rates |
| S10 | Meta, [November 4, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450074/d166273d8k.htm) | Item 1.01, forward-sale option exercise |
| S11 | Federal Reserve, [September 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) | Table 1, longer-run real GDP and PCE inflation medians |
| S12 | FTC, [Meta Appeal Announcement](https://www.ftc.gov/news-events/news/press-releases/2026/01/ftc-appeals-ruling-meta-monopolization-case) and [district-court opinion](https://www.ftc.gov/system/files/ftc_gov/pdf/705.pdf) | Appeal announcement; opinion pp. 14–16, 41–54 and 84–87 |
| S13 | European Commission, [WhatsApp AI Interim Measures](https://europa.eu/newsroom/ecpc-failover/pdf/ip-26-1276_en.pdf) | pp. 1–3 |
| S14 | California Attorney General, [Meta Settlement](https://oag.ca.gov/news/press-releases/ATTORNEY-general-bonta-secures-transformative-17-billion-settlement-meta) | Amount, duration and product restrictions |
| S15 | New Mexico First Judicial District Court, [Findings and Conclusions](https://nmcourts.gov/wp-content/uploads/2026/10/Findings-and-Conclusions-21-Oct-26-D101CV202100132.pdf) | pp. 1–20, judgment on p. 20 |

Principal limitations are the absence of segment assets, agent revenue and contribution margin, maintenance/growth capex, advertiser retention and cohort economics, a 2027 consolidated outlook, and post-September operating balances. The $32.624 billion non-marketable portfolio is added at carrying value even though realizability is uncertain. The forward-sale PV assumes physical settlement around P1 end; its final proceeds are contractually adjustable.

## Change log

Outcomes and probabilities did not change. Model-stage values were established for the first time.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 | O1 | 20% → 20% | Not modeled → $1,085.63 |
| M2 | O2 | 41% → 41% | Not modeled → $566.67 |
| M3 | O3 | 24% → 24% | Not modeled → $72.55 |
| M4 | O4 | 10% → 10% | Not modeled → $111.61 |
| M5 | O5 | 4% → 4% | Not modeled → $212.54 |
| M6 | O6 | 1% → 1% | Not modeled → $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agent ecosystem | 20% | $1,085.63 |
| O2 | Core compounding | 41% | $566.67 |
| O3 | Capital sink | 24% | $72.55 |
| O4 | Franchise erosion | 10% | $111.61 |
| O5 | Forced separation | 4% | $212.54 |
| O6 | Funding failure | 1% | $0.00 |