# Fair Isaac Corporation — refute stage

The corrected probability-weighted scenario value is **$789.65 per share**, down **$9.51** from $799.16. O1–O4 change to **$1,230.40, $796.63, $538.29 and $91.99**; O5 remains $0. Probabilities and operating mechanisms do not change.

The prior model’s A2, A8 and A9 financing assumptions were wrong in four reproducible respects:

- Operating liabilities contained a $0.800 million transcription error.
- `L` used $5,288.063 million of face debt and undiscounted lease payments rather than the latest balance sheet’s $5,262.081 million carrying debt.
- Invested capital removed the $51.714 million deferred-compensation securities while retaining the related employee obligation, and treated $52.269 million of interest payable and $2.977 million of finance leases as operating liabilities.
- Covenant capacity was calibrated from gross debt even though the filed agreement defines leverage as debt less cash and marketable securities; the model then omitted those assets when translating the ratio back into debt capacity.

All labels below are **[F] sourced fact**, **[D] derived**, **[J] judgment** or **[U] unresolved**. Dollars are millions unless stated otherwise.

## Findings

### Applied findings

**R1 — operating-liability transcription.** The six reported liability lines total **$689.129 million**, not $689.929 million:

\[
34.672+122.267+203.181+222.074+18.816+88.119
=\$689.129.
\]

This is an exact $0.800 million transcription error. [FY2026 10-K, balance sheet p. 57 and Note 6 p. 68](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm).

**R2 — debt input.** The policy requires latest balance-sheet debt. The corrected carrying amount is:

\[
337.500+4{,}921.604+2.485+0.492
=\$5{,}262.081.
\]

The model instead used $5,285.000 million of principal plus $3.063 million of undiscounted finance-lease payments. Contractual principal remains relevant to the covenant, but not to `L`. [FY2026 10-K, balance sheet p. 57, Debt Note pp. 68–71, Lease Note pp. 87–88](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm).

**R3 — invested-capital classification.** Correct operating liabilities exclude interest payable and finance leases:

\[
689.129-52.269-2.485-0.492
=\$633.883.
\]

The $51.714 million securities are held under a non-qualified employee deferred-compensation plan and are distributed to participants. They are not an excess asset; removing the asset while retaining the employee obligation is one-sided. Keeping both sides in operating capital produces:

\[
2{,}075.022-117.599-36.424-633.883
=\$1{,}287.116.
\]

Accordingly:

\[
L=\frac{5{,}262.081}{1{,}287.116}
=\mathbf{4.088272541},
\]

rather than 4.483856. [FY2026 10-K, Note 2 p. 65, Note 6 p. 68 and Note 16 pp. 87–88](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm).

**R4 — covenant formula.** The filed agreement defines Total Leverage Ratio as consolidated indebtedness **minus cash and marketable securities**, divided by EBITDA. It also supplies the EBITDA definition and requires debt to be measured at 100% of principal for covenant purposes. The previous report’s statement that the formula was undisclosed was wrong; the actual compliance certificate remains undisclosed. [First Amendment to Third Amended and Restated Credit Agreement, definitions of EBITDA pp. 10–11, Indebtedness pp. 14–15, Total Leverage Ratio p. 22, and §7.1 p. 59](https://www.sec.gov/Archives/edgar/data/814547/000119312526260817/d140061dex101.htm).

Using contractual debt of $5,287.977 million, reported cash and securities, and management’s 3.29× ratio:

\[
\text{Covenant EBITDA}
=\frac{5{,}287.977-217.599-51.714}{3.29}
=\$1{,}525.430.
\]

The retained calibration factor is therefore:

\[
\frac{1{,}525.430}{1{,}357.987+16.718}
=\mathbf{1.109641550},
\]

not 1.169206. Forecast debt capacity now equals:

\[
\text{ceiling}\times(\text{operating income}+\text{D\&A})
\times1.109641550
+100.000+51.714.
\]

The ceiling remains 4.0× in period 1 and 3.5× thereafter. Management expressly described the reported 3.29× as “net debt to EBITDA.” [Q4 FY2026 call, pp. 3 and 17](https://investors.fico.com/static-files/bcb60a83-7b36-4f43-948d-d956c377939e).

**R5 — return-on-new-capital presentation.** The reported 107.62%, 76.80%, 57.26% and 28.90% figures were stock ROIC—terminal NOPAT divided by accumulated capital—not a second calculation of return on new capital. The incremental balance-sheet calculation, next-period change in NOPAT divided by terminal reinvestment, reproduces `g / reinvestment rate`: **64.75%, 53.79%, 36.42% and 15.93%**. This changes no DCF cash flow.

**R6 — moat durability.** “Embedded FICO risk language and workflow” should be **outcome-dependent**, not structural. Classic FICO is already non-exclusive, VantageScore is permitted for all approved GSE lenders, and Classic is expected to be retired at an unannounced date. The barrier remains valid in O1 and O2 and partly in O3/O4, so no terminal return or valuation changes. [FHFA, “Credit Scores,” Recent Updates and FAQs](https://www.fhfa.gov/credit-scores); [Fannie Mae, “VantageScore 4.0 Lender Expansion”](https://singlefamily.fanniemae.com/originating-underwriting/credit-score-models).

**R8 — O5 book deficit.** The prior negative $180.20 “unfloored reference” was reported stockholders’ deficit per share, not a restructuring recovery calculation. It is deleted as a valuation result. Under O5, modeled pre-event common receipts and common recovery are both $0, so the per-share value remains $0. The book deficit remains evidence of balance-sheet stress, not a negative liability of common holders.

### Unresolved, not applied

**R7 — terminal margins.** O1 reaches a 60% operating margin and O2 54%, versus FY2026’s 53.57% normalized consolidated margin, 90.17% Scores segment margin and 28.28% Software segment margin. Management expects margin improvement but disclosed no segment-cost or consolidated-margin target. O1’s 60% therefore lacks a complete segment and unallocated-cost reconciliation. Evidence does not establish that it is wrong, so substituting another endpoint would be another judgment. The period-5-ratio sensitivity lowers O1 to $1,207.10 and O2 to $768.42 but is not applied.

**R9 — valuation-date stub.** The retained $101.777 million debt reduction between September 30 and November 15 is:

\[
807.581\times46/365=\$101.777.
\]

Management said it intended to repay debt for one or two quarters, but no November 15 debt balance or 46-day cash flow exists. The exact effect cannot be established without a subsequent debt disclosure, so the estimate remains [J] and is not changed.

## Revalidated items

### Rate and constants

The common rate remains correct:

\[
r=5.15\%+4.41\%=\mathbf{9.56\%}.
\]

The 5.15% input is Treasury’s November 13, 2026 nominal ten-year par yield. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, Nov. 13 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve). The 4.41% input is Damodaran’s November 1, 2026 trailing-twelve-month implied ERP with adjusted payout. [Damodaran/NYU Stern, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The valuation date remains **November 15, 2026**; diluted shares remain **21.493929 million**; excess assets remain **$154.023 million**—$117.599 million excess cash plus the $36.424 million after-tax equity-sale asset.

### Trailing baseline

No FY2027 interim filing existed, so FY2026 remains the TTM period. Independent re-entry produced:

| Line | FY2026 | Nine months FY2026 | Derived Q4 | TTM |
|---|---:|---:|---:|---:|
| Revenue | $2,534.873 | $1,877.824 | $657.049 | **$2,534.873** |
| Net income attributable to common | 834.967 | 660.003 | 174.964 | **834.967** |
| D&A | 16.718 | 12.123 | 4.595 | **16.718** |
| Capex | 37.690 | 27.846 | 9.844 | **37.690** |
| Working-capital investment | (51.216) | — | — | **(51.216)** |

Sources: [FY2026 10-K, statements pp. 57–60](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm); [Q3 FY2026 10-Q, income and cash-flow statements pp. 2–4](https://www.sec.gov/Archives/edgar/data/814547/000081454726000030/fico-20260630.htm).

The reported owner-cash bridge also reproduces:

\[
834.967+16.718-37.690-(-51.216)-12.810+2{,}206.550
=\mathbf{\$3{,}058.951}.
\]

Normalized owner cash before borrowing remains:

\[
867.967+16.718-37.690-26.604-12.810
=\mathbf{\$807.581}.
\]

SBC remains expensed and is not added back.

### Outcomes and probabilities

No omitted mutually exclusive mechanism was found:

- O1 and O2 distinguish primary-standard renewal from durable coexistence.
- O3 and O4 both include Scores erosion but are separated by an observable mechanism—whether Software becomes a second profit engine.
- O5 remains a separate financing/restructuring outcome.
- Mortgage volume, regulation, cyber risk and macro conditions remain cross-cutting conditions rather than overlapping outcomes.

The probabilities sum to exactly **1.000000000** and retain their primary-evidence rationales. No post-valuation filing exists because the valuation and refutation dates are the same.

### Period 1

The independently reproduced Q4 annualized run rates are revenue **$2,628.196**, normalized operating margin **54.61%**, capex **$39.376**, D&A **$18.380** and tax **26.3%**. FICO supplied no FY2027 revenue, margin, capex or D&A guidance and gave a 26% operating-tax expectation. [Q4 FY2026 earnings release, “Outlook”](https://www.sec.gov/Archives/edgar/data/814547/000081454726000037/exhibit991erq42026.htm).

The operating period-1 assumptions reproduce exactly. The corrected financing changes only interest and borrowing. Payment of the $65.000 million proposed settlement and $22.794 million restructuring accrual remains in period-1 working capital.

| Outcome | Revenue | Operating margin | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $2,814.396 | 54.50% | $919.676 | $16.886 | $42.216 | $115.938 | $14.072 | $635.070 | **$1,399.406** |
| O2 | 2,672.532 | 52.00% | 813.020 | 16.035 | 40.088 | 119.864 | 13.363 | 643.003 | **1,298.743** |
| O3 | 2,546.953 | 49.00% | 708.155 | 20.376 | 45.845 | 120.904 | 15.282 | 595.313 | **1,141.812** |
| O4 | 2,354.693 | 45.00% | 568.742 | 23.547 | 47.094 | 111.341 | 11.773 | (226.814) | **195.267** |
| O5 | 1,794.773 | 20.00% | 49.172 | 35.895 | 35.895 | — | — | — | **$0 common receipt** |

### Corrected annual schedules

The owner-cash identity is:

\[
\text{NI}+\text{D\&A}-\text{capex}-\text{WC investment}
-\text{other reinvestment}+\text{net borrowing}.
\]

For every row:

\[
\begin{aligned}
IC_t&=IC_{t-1}+\text{net investment},\\
Debt_t&=Debt_{t-1}+\text{net borrowing},\\
\Delta(IC-Debt)&=\text{net income}-\text{owner cash}.
\end{aligned}
\]

The maximum balance-sheet identity error across all 40 rows was **$0.000000000000** under decimal arithmetic.

#### O1 — Standard renewal

| End | Revenue | Op. margin | Net income | Net investment | Net borrowing | Owner cash | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 2,814.396 | 54.50% | 919.676 | 155.340 | 635.070 | 1,399.406 | 1,442.456 | 5,795.374 |
| 2028-11-15 | 3,087.556 | 55.50% | 1,000.023 | 74.101 | 302.947 | 1,228.869 | 1,516.557 | 6,098.320 |
| 2029-11-15 | 3,367.635 | 56.50% | 1,125.961 | 80.823 | 330.427 | 1,375.565 | 1,597.380 | 6,428.748 |
| 2030-11-15 | 3,661.520 | 57.50% | 1,260.647 | 87.876 | 359.263 | 1,532.034 | 1,685.257 | 6,788.011 |
| 2031-11-15 | 3,981.364 | 58.50% | 1,409.587 | 95.553 | 390.646 | 1,704.680 | 1,780.809 | 7,178.657 |
| 2032-11-15 | 4,274.867 | 59.00% | 1,534.394 | 102.597 | 419.444 | 1,851.241 | 1,883.406 | 7,598.100 |
| 2033-11-15 | 4,547.351 | 59.50% | 1,650.787 | 109.136 | 446.179 | 1,987.830 | 1,992.543 | 8,044.280 |
| 2034-11-15 | 4,791.830 | 60.00% | 1,755.524 | 115.004 | 470.167 | 2,110.688 | 2,107.546 | 8,514.447 |
| 2035-11-15 | 5,025.600 | 60.00% | 1,837.573 | 120.614 | 493.105 | 2,210.063 | 2,228.161 | 9,007.552 |
| 2036-11-15 | 5,261.320 | 60.00% | 1,919.427 | 126.272 | 516.233 | 2,309.388 | 2,354.433 | 9,523.785 |
| Terminal | 5,445.466 | 60.00% | — | 130.691 | 534.301 | 2,380.922 | — | — |

PV of annual cash is $10,524.989; terminal value is $39,289.140 and its PV is $15,767.117. Adding excess assets gives equity value of $26,446.129, or **$1,230.40 per share**.

#### O2 — Dual standard

| End | Revenue | Op. margin | Net income | Net investment | Net borrowing | Owner cash | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 2,672.532 | 52.00% | 813.020 | 157.280 | 643.003 | 1,298.743 | 1,444.396 | 5,803.307 |
| 2028-11-15 | 2,804.627 | 52.00% | 810.818 | 72.920 | 51.944 | 789.841 | 1,517.316 | 5,855.251 |
| 2029-11-15 | 2,947.228 | 52.00% | 863.288 | 76.628 | 291.313 | 1,077.973 | 1,593.944 | 6,146.563 |
| 2030-11-15 | 3,101.332 | 52.00% | 909.114 | 80.635 | 314.811 | 1,143.291 | 1,674.579 | 6,461.375 |
| 2031-11-15 | 3,268.034 | 52.00% | 958.701 | 84.969 | 340.547 | 1,214.279 | 1,759.548 | 6,801.922 |
| 2032-11-15 | 3,405.359 | 52.50% | 1,008.393 | 88.539 | 346.662 | 1,266.516 | 1,848.087 | 7,148.584 |
| 2033-11-15 | 3,544.395 | 53.00% | 1,059.490 | 92.154 | 355.556 | 1,322.891 | 1,940.241 | 7,504.140 |
| 2034-11-15 | 3,683.375 | 53.50% | 1,111.182 | 95.768 | 360.841 | 1,376.255 | 2,036.009 | 7,864.981 |
| 2035-11-15 | 3,819.587 | 54.00% | 1,162.552 | 99.309 | 360.368 | 1,423.610 | 2,135.318 | 8,225.349 |
| 2036-11-15 | 3,956.144 | 54.00% | 1,200.453 | 102.860 | 289.571 | 1,387.164 | 2,238.178 | 8,514.920 |
| Terminal | 4,094.609 | 54.00% | — | 106.460 | 293.619 | 1,429.549 | — | — |

PV of annual cash is $7,501.909; terminal value is $23,589.924 and its PV is $9,466.868. Equity value is $17,122.799, or **$796.63 per share**.

#### O3 — Software counterweight

| End | Revenue | Op. margin | Net income | Net investment | Net borrowing | Owner cash | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 2,546.953 | 49.00% | 708.155 | 161.656 | 595.313 | 1,141.812 | 1,448.772 | 5,755.617 |
| 2028-11-15 | 2,583.670 | 46.00% | 613.284 | 74.926 | (933.738) | (395.381) | 1,523.698 | 4,821.879 |
| 2029-11-15 | 2,647.919 | 43.00% | 619.556 | 79.438 | (181.454) | 358.664 | 1,603.136 | 4,640.425 |
| 2030-11-15 | 2,741.984 | 41.00% | 617.298 | 82.260 | (52.605) | 482.434 | 1,685.395 | 4,587.820 |
| 2031-11-15 | 2,868.584 | 40.00% | 636.914 | 91.795 | 105.747 | 650.866 | 1,777.190 | 4,693.566 |
| 2032-11-15 | 3,024.213 | 41.00% | 700.469 | 96.775 | 365.266 | 968.960 | 1,873.965 | 5,058.833 |
| 2033-11-15 | 3,186.394 | 42.00% | 756.360 | 101.965 | 388.296 | 1,042.692 | 1,975.929 | 5,447.129 |
| 2034-11-15 | 3,351.903 | 43.00% | 814.646 | 107.261 | 406.581 | 1,113.966 | 2,083.190 | 5,853.710 |
| 2035-11-15 | 3,511.935 | 44.00% | 872.752 | 112.382 | 409.865 | 1,170.234 | 2,195.572 | 6,263.575 |
| 2036-11-15 | 3,663.469 | 45.00% | 930.245 | 117.231 | 407.114 | 1,220.128 | 2,312.803 | 6,670.689 |
| Terminal | 3,791.690 | 45.00% | — | 121.334 | 229.070 | 1,061.850 | — | — |

PV of annual cash is $4,384.004; terminal value is $17,522.275 and its PV is $7,031.861. Equity value is $11,569.888, or **$538.29 per share**.

#### O4 — Bureau displacement

| End | Revenue | Op. margin | Net income | Net investment | Net borrowing | Owner cash | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 2,354.693 | 45.00% | 568.742 | 146.661 | (226.814) | 195.267 | 1,433.777 | 4,933.490 |
| 2028-11-15 | 2,219.737 | 39.00% | 412.442 | 55.493 | (1,359.314) | (1,002.365) | 1,489.271 | 3,574.176 |
| 2029-11-15 | 2,106.881 | 34.00% | 364.786 | 50.565 | (576.269) | (262.049) | 1,539.836 | 2,997.906 |
| 2030-11-15 | 2,013.707 | 30.00% | 308.390 | 48.329 | (439.843) | (179.782) | 1,588.165 | 2,558.064 |
| 2031-11-15 | 1,938.101 | 28.00% | 283.264 | 44.576 | (234.336) | 4.352 | 1,632.741 | 2,323.728 |
| 2032-11-15 | 1,958.697 | 29.00% | 312.864 | 45.050 | 99.429 | 367.243 | 1,677.791 | 2,423.157 |
| 2033-11-15 | 1,979.583 | 30.00% | 327.396 | 45.530 | 101.378 | 383.244 | 1,723.322 | 2,524.535 |
| 2034-11-15 | 2,000.056 | 31.00% | 342.053 | 46.001 | 102.485 | 398.536 | 1,769.323 | 2,627.020 |
| 2035-11-15 | 2,022.486 | 32.00% | 357.425 | 46.517 | 106.599 | 417.507 | 1,815.840 | 2,733.619 |
| 2036-11-15 | 2,046.603 | 33.00% | 373.351 | 47.072 | 110.581 | 436.860 | 1,862.912 | 2,844.200 |
| Terminal | 2,077.302 | 33.00% | — | 47.778 | 40.776 | 368.731 | — | — |

PV of annual cash is negative $12.657; terminal value is $4,574.822 and its PV is $1,835.921. Equity value is $1,977.287, or **$91.99 per share**.

### Terminal and financing tests

| ID | Terminal growth | Reinvestment rate | `g / rate` | Incremental balance-sheet RONIC | Pre-fade value | Zero-borrowing value | Corrected value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.50% | 5.4054% | 64.75% | 64.75% | $1,207.10 | $1,023.49 | **$1,230.40** |
| O2 | 3.50% | 6.5065% | 53.79% | 53.79% | 768.42 | 672.70 | **796.63** |
| O3 | 3.50% | 9.6096% | 36.42% | 36.42% | 474.85 | 460.85 | **538.29** |
| O4 | 1.50% | 9.4185% | 15.93% | 15.93% | 64.12 | 126.20 | **91.99** |

All exceed `r`. O1–O2 rely on Scores workflow and model-governance switching costs continuing in those outcomes; O3 relies increasingly on Software’s installed regulated workflows; O4 retains only residual Scores and Software switching costs. The moat segments are large enough to carry the respective returns. No excess return relies on future 10T eligibility, pending patents, Platform growth itself or another item classified as not a moat.

O4 is worth more without borrowing because the central financing path requires large covenant-driven repayments during the operating contraction.

### Sources and limitations

Primary evidence was retrieved November 15, 2026, approximately 02:40–02:50 CST.

- **SEC/Fair Isaac, FY2026 Form 10-K**, filed Nov. 6, 2026: statements pp. 57–60; cash and securities p. 65; accrued liabilities p. 68; debt pp. 68–71; segment reconciliation pp. 85–86; leases pp. 87–88; restructuring and contingencies pp. 76 and 90. [Filing](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm).
- **SEC/Fair Isaac, First Amendment to Third Amended and Restated Credit Agreement**, June 5, 2026: definitions and §7.1. [Exhibit 10.1](https://www.sec.gov/Archives/edgar/data/814547/000119312526260817/d140061dex101.htm).
- **FICO/LSEG, Q4 FY2026 earnings call**, Nov. 4, 2026: pp. 3, 16–17. [Transcript](https://investors.fico.com/static-files/bcb60a83-7b36-4f43-948d-d956c377939e).
- **SEC/Fair Isaac, Q3 FY2026 Form 10-Q**, pp. 2–4. [Filing](https://www.sec.gov/Archives/edgar/data/814547/000081454726000030/fico-20260630.htm).
- **FHFA, Credit Scores**, updated Oct. 2, 2026: Recent Updates and FAQs. [Page](https://www.fhfa.gov/credit-scores).
- **Fannie Mae, Credit Score Models and Reports Initiative**: VantageScore adoption and eligibility. [Page](https://singlefamily.fanniemae.com/originating-underwriting/credit-score-models).

The future covenant EBITDA calculation still uses the calibrated factor because FICO’s compliance certificates and prospective SBC/non-operating adjustments are not disclosed. Terminal margins, the 46-day stub and the precise mortgage/Software paths remain judgments. No market quotation, consensus estimate, target or reverse DCF entered the corrections.

Calculations are reproducible in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/FICO/FICO-20261115T074401Z-dd17/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Six reported operating-liability lines total $689.129m, not $689.929m. Correct the $0.800m transcription. | Confirmed | Yes | Exact: O1 −$0.153827; O2 −$0.000914; O3 −$0.000940; O4/O5 $0; weighted **−$0.040575**. |
| R2 | Calculation error | `L` used face debt and undiscounted lease payments. Latest balance-sheet debt is $5,262.081m. | Confirmed | Yes | Exact: O1 −$0.398835; O2 +$0.072266; O3 +$0.312373; O4 +$0.798943; O5 $0; weighted **+$0.060142**. |
| R3 | Assumption | Interest payable and finance leases are financing liabilities; deferred-comp securities cannot be removed while the obligation remains. Correct IC to $1,287.116m and `L` to 4.088272541. | Confirmed | Yes | Estimate under corrected classification: O1 −$18.752255; O2 −$0.148067; O3 −$0.114572; O4/O5 $0; weighted **−$4.963510**. |
| R4 | Calculation error | Filed covenant uses debt less cash and marketable securities; prior calibration used gross debt and omitted those assets from capacity. | Confirmed | Yes | Exact under retained EBITDA calibration: O1 $0; O2 −$7.665834; O3 −$5.576654; O4 −$0.736539; O5 $0; weighted **−$4.568861**. |
| R5 | Calculation error | Reported “balance-sheet ROIC” was stock NOPAT/IC, not incremental return on new capital. Correct measures are 64.75%, 53.79%, 36.42% and 15.93%. | Confirmed | Yes | O1–O5 and weighted value **$0.00**; reporting metric only. |
| R6 | Assumption | Scores workflow switching costs were labeled structural despite active alternative adoption and planned Classic retirement. Reclassify as outcome-dependent. | Confirmed | Yes | O1–O5 and weighted value **$0.00**; the model already conditions persistence on outcomes. |
| R7 | Assumption | O1’s 60% terminal margin lacks a segment/unallocated-cost reconciliation. Management disclosed no numeric target. | Unresolved | No | Cannot compute without substituting an unsupported margin endpoint; pre-fade sensitivity is O1 −$23.30 and O2 −$28.21 but is not a bound or correction. |
| R8 | Assumption | Negative $180.20 was book deficit per share, not an unfloored restructuring value. Delete it as a valuation result; O5 receipts and recovery remain zero. | Confirmed | Yes | O5 and weighted value **$0.00**. |
| R9 | Assumption | The $101.777m valuation-date stub repayment is a linear estimate; no Nov. 15 debt balance exists. | Unresolved | No | Cannot compute from public evidence; requires a post-period debt or cash-flow disclosure. |

## Workings

| Outcome | Modeled value | Independently reproduced before correction | Corrected recomputed value |
|---|---:|---:|---:|
| O1 | $1,249.70 | $1,249.704865 | **$1,230.40** |
| O2 | 804.38 | 804.376767 | **796.63** |
| O3 | 543.67 | 543.666097 | **538.29** |
| O4 | 91.93 | 91.930412 | **91.99** |
| O5 | 0.00 | 0.000000 | **0.00** |
| **Probability-weighted** | **$799.16** | **$799.159962** | **$789.65** |

## Change log

Probabilities are unchanged throughout.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 26% → 26% | $1,249.70 → $1,249.55 |
| R1 | O2 | 47% → 47% | $804.38 → $804.38 |
| R1 | O3 | 16% → 16% | $543.67 → $543.67 |
| R1 | O4 | 10% → 10% | $91.93 → $91.93 |
| R2 | O1 | 26% → 26% | $1,249.55 → $1,249.15 |
| R2 | O2 | 47% → 47% | $804.38 → $804.45 |
| R2 | O3 | 16% → 16% | $543.67 → $543.98 |
| R2 | O4 | 10% → 10% | $91.93 → $92.73 |
| R3 | O1 | 26% → 26% | $1,249.15 → $1,230.40 |
| R3 | O2 | 47% → 47% | $804.45 → $804.30 |
| R3 | O3 | 16% → 16% | $543.98 → $543.86 |
| R3 | O4 | 10% → 10% | $92.73 → $92.73 |
| R4 | O1 | 26% → 26% | $1,230.40 → $1,230.40 |
| R4 | O2 | 47% → 47% | $804.30 → $796.63 |
| R4 | O3 | 16% → 16% | $543.86 → $538.29 |
| R4 | O4 | 10% → 10% | $92.73 → $91.99 |
| R5 | O1–O4 | Unchanged | Valuations unchanged; RONIC presentation corrected |
| R6 | O1–O4 | Unchanged | Valuations unchanged; moat class corrected |
| R8 | O5 | 1% → 1% | $0.00 → $0.00 |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Standard renewal | 26% | **$1,230.40** |
| O2 | Dual standard | 47% | **$796.63** |
| O3 | Software counterweight | 16% | **$538.29** |
| O4 | Bureau displacement | 10% | **$91.99** |
| O5 | Capital restructuring | 1% | **$0.00** |
| **Total / probability-weighted scenario value** |  | **100%** | **$789.65** |