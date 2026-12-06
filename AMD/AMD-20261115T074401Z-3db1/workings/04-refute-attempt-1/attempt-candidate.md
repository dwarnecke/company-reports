# AMD — Refute

The corrected probability-weighted scenario value is **$185.68 per share**, versus **$184.89** in Model, a net increase of **$0.79**. Four errors change the central values; two presentation/sensitivity errors are corrected without changing central values. The five outcomes and probabilities remain unchanged.

All monetary amounts are USD billions unless stated otherwise. “Sourced” means reported by AMD or another primary source; “derived” means reproduced in `04-refute-recompute.ps1`; “judgment” identifies an analytical assumption.

## Findings

### R1 — $9 billion of operating liquidity disappeared

Research classified $15.776 billion of cash and short-term investments into a $9.000 billion minimum operating balance and $6.776 billion of excess assets. Model then:

- Excluded all $15.776 billion from invested capital.
- Added only $6.776 billion to equity value.
- Omitted the $9.000 billion from the O5 recovery.

That left $9.000 billion in neither operating assets nor excess assets. AMD reported $7.404 billion cash and $8.372 billion short-term investments, while describing those balances as funding operations, commitments and strategic activities. [AMD Q3 2026 Form 10-Q, balance sheet p. 5 and Liquidity pp. 31–32](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), retrieved November 15, 2026, 02:53 CST.

Correction: include $9.000 billion as constant operating cash in invested capital and recover it in O5, subject to the separately modeled $2.000 billion pre-event owner support. Before the other corrections, this lowers operating-case values because `L` falls, but raises O5 to $3.92. Weighted effect: **−$0.52 per share**.

### R2 — Model used principal instead of balance-sheet debt

The financing rule requires latest balance-sheet debt. AMD reported:

- Principal: $7.125 billion.
- Carrying debt: $7.079 billion after $46 million of unamortized discount and issuance costs.

Model used $7.125 billion in `L` and its opening operating balance sheet. [AMD Q3 2026 Form 10-Q, Note 9 pp. 17–18](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), retrieved November 15, 2026, 02:53 CST.

Correction: use $7.079 billion for going-concern leverage and the debt roll. Retain $7.125 billion as the contractual claim in O5. Weighted effect: **−$0.01 per share**.

### R3 — Period 1 used approximate rather than actual elapsed time

Model treated 50% of Q4 2026 and 10.5/12 of FY2027 as future. AMD uses a 52- or 53-week fiscal year ending on the last Saturday in December. Fiscal 2026 therefore ends December 26, 2026, and fiscal 2027 ends December 25, 2027. [AMD FY2025 Form 10-K, Business p. 13 and Note 2](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm), retrieved November 15, 2026, 02:53 CST.

From November 16, 2026 through the valuation-period end:

- Q4 2026 remaining: `41 / 91 = 45.0549%`.
- FY2027 included: `324 / 364 = 89.0110%`.

Applying those fractions to Model’s disclosed quarterly and FY2027 component assumptions increases period-1 revenue by $0.141–$0.610 billion and then propagates through the segment paths. Weighted effect: **+$1.17 per share**.

### R4 — $248 million of unrestricted investments was omitted from excess assets

AMD reported $1.348 billion of long-term marketable investments, including $1.100 billion subject to sale restrictions through October 2028. The remaining **$248 million is unrestricted and marketable**. Model buried the entire balance in operating long-lived capital. [AMD Q3 2026 Form 10-Q, Note 8 pp. 15–17](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), retrieved November 15, 2026, 02:53 CST.

Correction:

- Excess assets: $6.776 billion → **$7.024 billion**.
- Operating long-lived capital: $50.483 billion → **$50.235 billion**.
- Final opening invested capital: **$68.444 billion**.
- Final `L`: `$7.079 / $68.444 = 10.3428%`.

Weighted effect: **+$0.16 per share**.

### R5 — The reported “no-fade” sensitivity did not hold pre-fade economics

Model designated period 7 as the pre-fade year for every outcome, although O1–O3 began fading growth or margins materially earlier.

A true pre-fade growth perpetuity is not finite for:

- O1: period-5 company growth 13.1108% > `r`.
- O2: period-4 company growth 10.8434% > `r`.
- O3: period-3 company growth 17.4825% > `r`.

Thus the reported $2,052.32, $282.98 and $126.66 sensitivities are not valid “pre-fade ratios held” values. O4 is a recovery rather than a fade; holding its period-10 growth and ratios gives **$27.82**, not the reported period-7 sensitivity of $24.02. Central values are unaffected.

### R6 — Earnings on operating liquidity remain unresolved

AMD reported $123 million of Q3 interest income, but Model forecast no interest income at all while retaining $9.000 billion as required operating liquidity. [AMD Q3 2026 Form 10-Q, Note 3 p. 11](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), retrieved November 15, 2026, 02:53 CST.

The filing does not split interest between the minimum operating balance and excess assets. The omission is directionally conservative, but a defensible valuation adjustment cannot be calculated without that allocation and a reinvestment/yield path. It remains unapplied.

### R7 — Pending acquisition economics are not auditable

AMD agreed to acquire Taalas for approximately $2.9 billion in cash, stock and contingent consideration, including up to $1.4 billion contingent, and World Labs for approximately $8.2 billion in stock. AMD disclosed no acquired revenue, cash flow, cash-stock split for Taalas or return threshold. [AMD Q3 2026 Form 10-Q, Note 5 pp. 12–13](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), retrieved November 15, 2026, 02:53 CST.

Model treats both acquisitions as conditions within O1–O4 and rolls capability spending into “other reinvestment,” but does not separately demonstrate the acquired economics. The stage policy fixes the share count and forbids a separate acquisition line, so no arbitrary correction is applied. The omission remains a material valuation uncertainty.

### R8 — Terminal moat objection rejected

Research’s broad patent classification is imperfect evidence of economic benefit, but it meets the policy’s minimum requirements:

- AMD reported approximately 12,600 issued patents and said it relies on contracts and IP rights to protect its products and technology. [AMD FY2025 Form 10-K, Intellectual Property pp. 10–11](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm).
- Current issued rights extend beyond period 10; for example, AMD’s configurable multiple-die GPU patent US 12,361,628 is active with an adjusted expiration in 2043. [USPTO Patent Center, application 18/077,424](https://patentcenter.uspto.gov/applications/18077424), bibliographic/status record, retrieved November 15, 2026, 02:53 CST.
- Research explicitly identified design-around, invalidation and substitution as erosion channels.

O1 and O2’s terminal incremental RONICs of 14.83% and 11.41% are above the 9.56% hurdle but can be assigned to this whole-company protected-IP barrier. Embedded switching costs alone would be too small to support the company-wide return, but they are not the sole terminal support. No reclassification or value change is warranted.

### R9 — O5 recovery severity is unresolved

The O5 recovery uses judgments of 60% for NWC, 5% for long-lived assets, 50% of maximum guarantees and 25% of uncommenced lease payments. AMD reports the contractual exposures and that no commercial partner was in default, but provides no default loss severity. [AMD Q3 2026 Form 10-Q, Notes 8 and 11 and MD&A pp. 31–32](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

Holding the other recovery assumptions fixed, varying only guarantee and lease realization from none to full produces an O5 range of **$0.00–$8.19 per share**, versus the corrected representative value of $4.05. Its weighted effect is bounded at approximately **−$0.08 to +$0.08**. No alternative point estimate is better supported, so the representative assumptions remain.

### R10 — The historical owner-cash bridge was not normalized

Research explicitly began the bridge with reported net income, although the owner-cash policy calls for normalized net income. The reported amount includes investment gains, warrant remeasurement, discrete tax benefits, discontinued operations and other items.

A partial normalization using continuing net income and the identified one-offs gives:

`7.725 − 0.896×84% + 1.097×84% − 0.918 + 0.143×84% + 0.033×84% − 0.360×84% = $6.821 billion`.

This uses the model’s 16% normalized tax judgment. It remains an **upper bound before removing the undisclosed TTM licensing gain**. The correction affects the historical presentation, not the DCF, because the forecast schedules derive net income independently from revenue, operating margins, interest and taxes.

## Reverification and corrections

### Constants

`r = 9.56% = 5.15% Treasury nominal 10-year par yield on November 13, 2026 + 4.41% Damodaran implied U.S. ERP on November 1, 2026`; valuation date November 15, 2026; diluted shares 1,665.087251 million; corrected excess assets $7.024 billion; corrected `L = 10.3428% = $7.079 billion / $68.444 billion`. Schedules are USD billions.

The rate inputs remain correct: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) and [Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved November 15, 2026, 02:53 CST.

The security remains Advanced Micro Devices, Inc. common stock, $0.01 par value, ticker AMD, listed on the Nasdaq Global Select Market. [AMD Q3 2026 Form 10-Q, cover](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

### Independent TTM recomputation

Each result is FY2025 plus 9M 2026 less 9M 2025.

| Line | FY2025 sourced | 9M 2026 sourced | 9M 2025 sourced | TTM derived |
|---|---:|---:|---:|---:|
| Revenue | 34.639 | 35.166 | 24.369 | **45.436** |
| Net income | 4.335 | 6.108 | 2.824 | **7.619** |
| D&A, including acquired-intangible amortization | 3.004 | 2.295 | 2.253 | **3.046** |
| Capex | 1.012 | 1.845 | 0.782 | **2.075** |
| Working-capital investment | 2.378 | 3.631 | 1.845 | **4.164** |
| SBC expense | 1.638 | 1.513 | 1.152 | **1.999** |
| Operating income | 3.694 | 6.298 | 1.942 | **8.050** |

Sources: [AMD FY2025 Form 10-K, statements pp. 58–63 and Note 4 pp. 70–71](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm); [AMD Q3 2026 Form 10-Q, statements pp. 3–7 and Notes 3–4 pp. 10–12](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), retrieved November 15, 2026, 02:53 CST.

Working-capital investment was rechecked directly from the cash-flow-statement signs and again produced $2.378 billion, $3.631 billion and $1.845 billion.

### Owner-cash bridge

| Owner-cash line | Reported bridge | Partial normalized bridge |
|---|---:|---:|
| Net income attributable to common | 7.619 | **6.821 judgmental upper bound** |
| Plus D&A | 3.046 | 3.046 |
| Less capex | (2.075) | (2.075) |
| Less working-capital investment | (4.164) | (4.164) |
| Less long-term-investment purchases | (1.152) | (1.152) |
| Less cash acquisitions | (0.173) | (0.173) |
| Owner cash before net borrowing | **3.101** | **2.303** |
| Plus net borrowing | 3.851 | 3.851 |
| Owner cash after net borrowing | **6.952** | **6.154** |

The normalized column remains incomplete because AMD does not disclose a reliable TTM licensing-gain amount or item-level tax effects. SBC remains expensed and is not added back.

### Historical economics test

| Period | Operating margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| FY2021 | 22.20% | 2.48% | 1.83% | 4.71% | 2.31% |
| FY2022 | 5.36% | 17.69% | 1.91% | 7.82% | 4.58% |
| FY2023 | 1.77% | 15.22% | 2.41% | 13.44% | 6.10% |
| FY2024 | 7.37% | 11.88% | 2.47% | 8.14% | 5.46% |
| FY2025 | 10.66% | 8.67% | 2.92% | 6.87% | 4.73% |
| TTM | 17.72% | 6.70% | 4.57% | 9.16% | 4.40% |

O1 and O2 margins exceed historical consolidated margins, but Q3 2026 Data Center already had a 33.7% segment margin and management’s multi-year target was above 35% non-GAAP operating margin. The aggressive margins therefore belong inside the favorable mechanisms rather than constituting a contradiction. [AMD Q3 2026 Form 10-Q, Note 4 p. 12](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm); [AMD Q3 2026 earnings-call transcript, pp. 3–12](https://d1io3yog0oux5.cloudfront.net/_c6535fc3a678e68d3bb60c4bb4dc902e/amd/db/841/9247/webcast_transcript/AMD_Q3_2026_Earnings_Call.pdf).

The capex, D&A and working-capital paths remain within or reasonably adjacent to the latest reported run rates. No further assumption change is supported.

### Outcomes and probabilities

The five mechanisms remain distinct:

- O1 requires broad repeat adoption beyond anchor customers.
- O2 retains AMD as a workload-specific supplier within multi-vendor fleets.
- O3 remains a going concern but bears infrastructure-support and price burdens.
- O4 loses follow-on accelerator demand while CPU and Embedded businesses preserve a smaller company.
- O5 uniquely requires default, closed financing access and restructuring.

O3 and O5 do not overlap because O3 explicitly excludes restructuring/default. Acquisitions, export controls, macro conditions and cyber events remain conditions within the outcomes rather than separate overlapping tails. The probabilities sum exactly to 1. No new filing or release exists after the valuation date because the valuation date and research date are both November 15, 2026.

### Corrected period 1

Management’s exact period-1 comparison floor is:

`$17.000×41/91 + ($35.166+$17.000)×180%×324/364 = $91.240 billion`.

| Metric | O1 | O2 | O3 | O4 | Guidance/run rate |
|---|---:|---:|---:|---:|---|
| Revenue | 93.110 | 85.989 | 91.330 | 65.516 | Remaining Q4 midpoint 7.659; management-derived period-1 floor 91.240; Q3 annualized 53.508 |
| GAAP operating margin | 25.0% | 23.0% | 20.0% | 10.0% | Q3 GAAP 21.17%; Q4 guidance only gives 55% non-GAAP gross margin |
| Capex | 4.655 | 3.870 | 4.566 | 2.293 | Q3 annualized 2.592 |
| D&A | 3.724 | 3.612 | 3.745 | 3.603 | Q3 annualized 3.092; FY2027 scheduled acquired-intangible amortization 2.042 |
| Tax rate | 13.0% | 13.0% | 13.0% | 13.0% | Q4 non-GAAP guidance 13% |

AMD’s Q4 revenue guidance is $17.0 billion ±3%. [AMD, “AMD Reports Third Quarter 2026 Financial Results,” Current Outlook p. 3](https://www.sec.gov/Archives/edgar/data/2488/000000248826000188/q32026991.htm), retrieved November 15, 2026, 02:53 CST.

All outcomes remain more than 10% above the latest-quarter annualized revenue because management guided to approximately 50% sequential Q4 Data Center growth and more than 80% FY2027 company growth. O1 is 2.05% above the management-derived floor because broad repeat adoption is its defining mechanism. O4 is materially below the floor because failed follow-on demand is its defining mechanism.

### Corrected annual schedules

| ID | Period end | Revenue | Op. margin | Net income | Owner cash | Invested capital | Debt |
|---|---|---:|---:|---:|---:|---:|---:|
| O1 | 2027-11-15 | 93.110 | 25.0% | 19.969 | 7.356 | 82.512 | 8.534 |
| O1 | 2028-11-15 | 121.140 | 29.0% | 29.867 | 18.902 | 94.743 | 9.799 |
| O1 | 2029-11-15 | 148.245 | 32.0% | 39.919 | 28.777 | 107.170 | 11.084 |
| O1 | 2030-11-15 | 172.815 | 33.0% | 48.003 | 37.531 | 118.851 | 12.292 |
| O1 | 2031-11-15 | 195.472 | 33.0% | 53.658 | 43.794 | 129.853 | 13.430 |
| O1 | 2032-11-15 | 215.887 | 32.5% | 58.350 | 48.851 | 140.447 | 14.526 |
| O1 | 2033-11-15 | 234.515 | 31.5% | 61.412 | 52.033 | 150.908 | 15.608 |
| O1 | 2034-11-15 | 250.448 | 30.0% | 62.425 | 53.403 | 160.971 | 16.649 |
| O1 | 2035-11-15 | 263.962 | 29.0% | 63.567 | 54.589 | 170.985 | 17.685 |
| O1 | 2036-11-15 | 275.697 | 28.0% | 64.064 | 53.587 | 182.670 | 18.893 |
| O2 | 2027-11-15 | 85.989 | 23.0% | 16.924 | 6.832 | 79.700 | 8.243 |
| O2 | 2028-11-15 | 100.550 | 25.0% | 21.285 | 15.289 | 86.389 | 8.935 |
| O2 | 2029-11-15 | 113.811 | 27.0% | 25.751 | 19.980 | 92.825 | 9.601 |
| O2 | 2030-11-15 | 126.152 | 27.0% | 28.544 | 22.933 | 99.083 | 10.248 |
| O2 | 2031-11-15 | 136.721 | 26.5% | 29.995 | 24.782 | 104.898 | 10.849 |
| O2 | 2032-11-15 | 145.776 | 25.5% | 30.751 | 25.581 | 110.665 | 11.446 |
| O2 | 2033-11-15 | 154.144 | 24.5% | 31.218 | 25.972 | 116.516 | 12.051 |
| O2 | 2034-11-15 | 161.621 | 23.0% | 30.694 | 25.419 | 122.399 | 12.659 |
| O2 | 2035-11-15 | 168.717 | 22.0% | 30.621 | 25.097 | 128.560 | 13.297 |
| O2 | 2036-11-15 | 175.343 | 21.0% | 30.344 | 23.951 | 135.691 | 14.034 |
| O3 | 2027-11-15 | 91.330 | 20.0% | 15.609 | 1.020 | 84.716 | 8.762 |
| O3 | 2028-11-15 | 112.650 | 21.5% | 20.475 | 8.875 | 97.654 | 10.100 |
| O3 | 2029-11-15 | 132.344 | 22.5% | 24.894 | 13.650 | 110.195 | 11.397 |
| O3 | 2030-11-15 | 149.022 | 21.0% | 26.116 | 15.584 | 121.942 | 12.612 |
| O3 | 2031-11-15 | 162.788 | 18.0% | 24.073 | 14.431 | 132.697 | 13.724 |
| O3 | 2032-11-15 | 173.565 | 16.0% | 22.728 | 14.249 | 142.154 | 14.703 |
| O3 | 2033-11-15 | 181.992 | 14.0% | 20.754 | 13.520 | 150.222 | 15.537 |
| O3 | 2034-11-15 | 188.349 | 12.0% | 18.300 | 12.237 | 156.985 | 16.237 |
| O3 | 2035-11-15 | 194.044 | 10.8% | 16.888 | 12.018 | 162.416 | 16.798 |
| O3 | 2036-11-15 | 198.998 | 9.8% | 15.641 | 11.696 | 166.816 | 17.253 |
| O4 | 2027-11-15 | 65.516 | 10.0% | 5.418 | 2.807 | 71.356 | 7.380 |
| O4 | 2028-11-15 | 53.049 | 4.0% | 1.527 | 4.252 | 68.316 | 7.066 |
| O4 | 2029-11-15 | 47.482 | 2.0% | 0.516 | 2.173 | 66.467 | 6.875 |
| O4 | 2030-11-15 | 45.185 | 4.0% | 1.244 | 2.303 | 65.286 | 6.752 |
| O4 | 2031-11-15 | 44.675 | 6.5% | 2.150 | 2.499 | 64.897 | 6.712 |
| O4 | 2032-11-15 | 45.143 | 8.0% | 2.740 | 2.599 | 65.055 | 6.728 |
| O4 | 2033-11-15 | 46.237 | 9.5% | 3.393 | 2.551 | 65.994 | 6.826 |
| O4 | 2034-11-15 | 47.554 | 10.5% | 3.893 | 2.705 | 67.320 | 6.963 |
| O4 | 2035-11-15 | 49.057 | 11.5% | 4.432 | 3.100 | 68.806 | 7.116 |
| O4 | 2036-11-15 | 50.608 | 12.0% | 4.787 | 3.322 | 70.440 | 7.285 |

Every balance sheet reconciles:

`closing owner capital = opening owner capital + net income − owner cash`.

The largest computational residual is below $0.000001 million.

### Terminal economics

| ID | Terminal revenue | NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Reinvestment rate | Incremental RONIC | ΔNOPAT/ΔIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 282.589 | 65.632 | 11.869 | 11.869 | 1.034 | 10.173 | 1.159 | 55.584 | 16.86% | 14.83% | 14.46% |
| O2 | 179.727 | 31.085 | 7.189 | 7.189 | 0.658 | 6.290 | 0.719 | 24.856 | 21.92% | 11.41% | 11.13% |
| O3 | 201.983 | 15.866 | 9.089 | 9.089 | 0.478 | 4.646 | 0.530 | 11.273 | 30.81% | 4.87% | 4.80% |
| O4 | 51.874 | 4.908 | 1.816 | 1.816 | 0.177 | 1.452 | 0.169 | 3.447 | 31.17% | 8.02% | 7.83% |

O1 and O2 exceed `r` on new capital and rely on the structural whole-company protected-IP moat. O3 and O4 reinvest below the hurdle. Time-boxed OpenAI and Meta warrant incentives receive no terminal credit.

### Valuation composition

| ID | Explicit-period PV | Terminal/recovery PV | Excess assets | Equity value | Corrected per share | Net borrowing zero |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 225.073 | 315.954 | 7.024 | 548.051 | **$329.14** | $323.19 |
| O2 | 127.171 | 141.286 | 7.024 | 275.481 | **$165.45** | $161.80 |
| O3 | 69.909 | 56.129 | 7.024 | 133.062 | **$79.91** | $76.27 |
| O4 | 17.787 | 19.591 | 7.024 | 44.402 | **$26.67** | $26.09 |
| O5 | — | 6.742 | Included in recovery | 6.742 | **$4.05** | $4.05 |
| Probability weighted | — | — | — | — | **$185.68** | **$181.67** |

O5’s corrected representative recovery is:

`60%×9.209 NWC + 9.000 operating cash + 5%×50.235 long-lived capital + 7.024 excess assets − 7.125 debt principal − 4.225 guarantees − 3.325 lease shortfall − 2.000 support = $7.386 billion residual`.

Discounting one year gives $6.742 billion, or $4.05 per share.

## Source register

| Publisher and source | Precise locator | Retrieval |
|---|---|---|
| [AMD Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm) | Cover; financial statements pp. 3–7; Notes 3–5 pp. 10–13; Notes 8–11 pp. 15–21; MD&A pp. 31–33 | 2026-11-15 02:53 CST |
| [AMD FY2025 Form 10-K](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000018/amd-20251227.htm) | IP pp. 10–11; fiscal calendar p. 13 and Note 2; statements pp. 58–63; Note 4 pp. 70–71; Note 14 pp. 82–84 | 2026-11-15 02:53 CST |
| [AMD Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/2488/000000248826000188/q32026991.htm) | GAAP results pp. 1–2; Current Outlook p. 3; reconciliations pp. 5–6 | 2026-11-15 02:53 CST |
| [AMD Q3 2026 earnings-call transcript](https://d1io3yog0oux5.cloudfront.net/_c6535fc3a678e68d3bb60c4bb4dc902e/amd/db/841/9247/webcast_transcript/AMD_Q3_2026_Earnings_Call.pdf) | Prepared remarks and guidance pp. 2–8; margin, financing and warrant discussion pp. 9–12 | 2026-11-15 02:53 CST |
| [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) | November 13, 2026 row, 10-year column | 2026-11-15 02:53 CST |
| [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | November 1, 2026 trailing-12-month adjusted-payout ERP | 2026-11-15 02:53 CST |
| [USPTO Patent Center, application 18/077,424](https://patentcenter.uspto.gov/applications/18077424) | US 12,361,628 bibliographic and status record | 2026-11-15 02:53 CST |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The $9.000bn minimum operating liquidity was omitted from both invested capital and excess assets, and from O5 recovery. AMD reported $15.776bn cash/ST investments; Research classified $6.776bn as excess. Correct by adding $9.000bn operating cash to IC and recovery. | Confirmed | Yes | Exact sequential effect: O1 −$0.89; O2 −$0.55; O3 −$0.55; O4 −$0.09; O5 +$3.92; weighted −$0.52. |
| R2 | Calculation error | Model used $7.125bn principal where the rule requires $7.079bn balance-sheet debt. Use carrying debt in `L` and the operating balance sheet; retain principal in O5 claims. Q3 10-Q Note 9. | Confirmed | Yes | Exact sequential effect: O1 −$0.02; O2 −$0.01; O3 −$0.01; O4 +$0.01; O5 $0.00; weighted −$0.01. |
| R3 | Calculation error | Period 1 used 50% of Q4 and 10.5/12 of FY2027 instead of 41/91 and 324/364 based on AMD’s fiscal calendar and valuation date. | Confirmed | Yes | Exact sequential effect: O1 +$2.25; O2 +$0.94; O3 +$0.49; O4 +$0.04; O5 $0.00; weighted +$1.17. |
| R4 | Assumption | $248m of unrestricted long-term marketable investments met the excess-asset definition but was included in operating capital. Q3 Note 8 reports $1.348bn marketable investments, of which $1.100bn was restricted. | Confirmed | Yes | Estimate conditional on classification: O1 +$0.17; O2 +$0.16; O3 +$0.16; O4 +$0.15; O5 +$0.13; weighted +$0.16. |
| R5 | Calculation error | Period 7 was not the pre-fade year. True pre-fade growth exceeds `r` in O1–O3, so their finite no-fade values are invalid; O4’s coherent P10 sensitivity is $27.82. | Confirmed | Yes | Central effect: O1–O5 and weighted $0.00. Sensitivity only: O1–O3 finite values become non-finite; O4 $24.02→$27.82. |
| R6 | Assumption | Model omits earnings on $9bn operating liquidity although AMD reported $123m Q3 interest income. The filing does not allocate interest between operating and excess balances. | Unresolved | No | O1–O4 and weighted effect is nonnegative but cannot be computed from disclosed data; O5 $0.00. |
| R7 | Assumption | Taalas and World Labs are conditions inside O1–O4, but AMD discloses consideration without acquired revenue, cash flow, Taalas cash-stock split or return target. Their economics cannot be reproduced. | Unresolved | No | Indeterminate for O1–O4 and weighted value; O5 not separately affected. Missing acquired economics prevent a bound. |
| R8 | Assumption | Objection that terminal excess returns lack a durable moat is rejected: AMD has current issued IP, including GPU-chiplet rights extending beyond 2036, and Research identifies design-around and substitution as end conditions. | Rejected | No | O1–O5 and weighted $0.00. |
| R9 | Assumption | O5 guarantee, lease and recovery percentages are judgments unsupported by disclosed loss-severity data; AMD reported no partner default. | Unresolved | No | Bound holding other assumptions fixed: O1–O4 $0.00; O5 −$4.05 to +$4.14; weighted −$0.08 to +$0.08. |
| R10 | Assumption | Historical bridge began with reported rather than normalized NI. Partial normalization produces $6.821bn before unknown licensing-gain removal. Forecast NI was independently modeled, so central values do not change. | Confirmed | Yes | O1–O5 and weighted $0.00. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Open platform | $327.64 | **$329.14** |
| O2 Co-designed supplier | $164.90 | **$165.45** |
| O3 Subsidized scale | $79.82 | **$79.91** |
| O4 Platform displacement | $26.55 | **$26.67** |
| O5 Funding rupture | $0.00 | **$4.05** |
| Probability weighted | $184.89 | **$185.68** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Open platform | 30% | **$329.14** |
| O2 | Co-designed supplier | 43% | **$165.45** |
| O3 | Subsidized scale | 17% | **$79.91** |
| O4 | Platform displacement | 8% | **$26.67** |
| O5 | Funding rupture | 2% | **$4.05** |
|  | **Probability-weighted value** | **100%** | **$185.68** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 30% → 30% | $327.64 → $326.75 |
| R1 | O2 | 43% → 43% | $164.90 → $164.35 |
| R1 | O3 | 17% → 17% | $79.82 → $79.27 |
| R1 | O4 | 8% → 8% | $26.55 → $26.46 |
| R1 | O5 | 2% → 2% | $0.00 → $3.92 |
| R2 | O1 | 30% → 30% | $326.75 → $326.72 |
| R2 | O2 | 43% → 43% | $164.35 → $164.34 |
| R2 | O3 | 17% → 17% | $79.27 → $79.26 |
| R2 | O4 | 8% → 8% | $26.46 → $26.47 |
| R3 | O1 | 30% → 30% | $326.72 → $328.97 |
| R3 | O2 | 43% → 43% | $164.34 → $165.28 |
| R3 | O3 | 17% → 17% | $79.26 → $79.75 |
| R3 | O4 | 8% → 8% | $26.47 → $26.52 |
| R4 | O1 | 30% → 30% | $328.97 → $329.14 |
| R4 | O2 | 43% → 43% | $165.28 → $165.45 |
| R4 | O3 | 17% → 17% | $79.75 → $79.91 |
| R4 | O4 | 8% → 8% | $26.52 → $26.67 |
| R4 | O5 | 2% → 2% | $3.92 → $4.05 |
| R5 | O1–O4 | Unchanged | Central values unchanged; no-fade sensitivities corrected |
| R10 | O1–O5 | Unchanged | Central values unchanged; historical bridge corrected |