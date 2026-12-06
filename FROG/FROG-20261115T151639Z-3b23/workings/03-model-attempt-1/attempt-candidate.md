**Constants —** `r = 0.0515 + 0.0441 = 0.0956` (5.15% U.S. Treasury nominal 10-year par yield, November 13, 2026, latest business day before valuation, [Treasury Daily Par Yield Curve, header and 11/13/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); 4.41% implied U.S. ERP, November 1, 2026, trailing 12 months with adjusted payout, [Damodaran ERP update, line 13](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date **November 15, 2026**; diluted shares **133.685092 million**; excess assets **$805.888 million**; `L = $0 debt / $204.160 million opening operating invested capital = 0%`; schedules are **USD millions except percentages and per-share values**.

# JFrog model — FROG

## Basis and conventions

`S` denotes a sourced fact, `D` a reproduced derivation, and `J` a judgment. Sources were retrieved November 15, 2026, approximately 09:17–09:53 CST.

JFrog has one operating and reportable segment, so “JFrog platform” is the segment in every revenue schedule. [JFrog Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), Note 15, pp. 21–22, lines 1113–1139. **S.**

Each period ends exactly one year after the valuation date:

- Period 1: November 16, 2026–November 15, 2027.
- Period 10 ends November 15, 2036.
- Cash is received or spent at each period end.
- Period 1 includes 46/92 of Q4 2026 guidance and 319/365 of calendar 2027.
- Subsequent periods blend 46/365 of the earlier calendar year with 319/365 of the later calendar year.

The calculations passed the required decimal test, `1.25 + 2.50 = 3.75`, and use repeated decimal multiplication for discount factors. The reproducible model is `03-model-dcf.ps1`.

The outcome mechanisms and probabilities are unchanged from Weigh. The earlier owner-cash checkpoints were preliminary sizing estimates. The DCF supersedes them by:

- using the Q3-derived D&A run rate rather than allowing acquired-intangible amortization to persist indefinitely;
- fading the historical deferred-revenue cash source to positive terminal working-capital investment; and
- raising terminal capex above D&A in O1 and O2 so terminal growth is actually funded.

Without those changes, terminal growth would have been paired with negative reinvestment.

## Common evidence and starting balance sheet

At September 30, 2026, JFrog reported $75.187 million cash, $805.701 million investments, no reported debt, the working-capital accounts used below, $9.947 million PP&E, $27.541 million intangible assets, $371.512 million goodwill, $109.291 million operating-lease assets and $112.014 million lease liabilities. [Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), balance sheet pp. 3–4, lines 220–256. **S.**

Opening operating invested capital is:

\[
75.000-277.117+37.488+371.512-2.723
=\$204.160\text{ million}
\]

where:

- operating cash: $75.000 million;
- non-cash working capital: negative $277.117 million;
- PP&E plus acquired intangibles: $37.488 million;
- goodwill: $371.512 million;
- lease asset less lease liabilities: negative $2.723 million.

All are **D** from filing inputs. Operating leases remain operating items rather than debt.

The $805.888 million excess-asset amount is the research amount:

\[
75.187+805.701-75.000=\$805.888\text{ million}
\]

No interest income on those assets enters forecast earnings. Restricted cash is excluded. A constant $75 million operating-cash balance earns no modeled interest, a conservative **J**.

Cash generated or spent between the September 30 balance sheet and the November 15 valuation date is unreported. It is neither estimated into excess assets nor included in future owner cash. This preserves the research-required $805.888 million amount and avoids double counting, but conservatively omits any net cash movement during October 1–November 15.

## Period 1 comparisons

JFrog’s Q4 guidance was $183–185 million revenue and $36.2–38.2 million non-GAAP operating income. Its February FY2027 target was $775–825 million revenue and 21%–23% non-GAAP operating margin. [Q3 2026 results, pp. 1–3](https://www.sec.gov/Archives/edgar/data/1800667/000119312526449797/frog-ex99_1.htm); [February 2026 investor presentation, “LT Target Model”](https://media.jfrog.com/wp-content/uploads/2026/02/13144747/IR_February2026_FINAL.pdf). **S.**

The valuation-date blended revenue target is:

\[
(183\text{ to }185)\times46/92+
(775\text{ to }825)\times319/365
=\$768.829\text{–}\$813.527\text{ million}
\]

**D.**

The Q3 annualized comparisons are:

- Revenue: $179.170 × 4 = $716.680 million.
- D&A: ($15.142 million 9M − $11.104 million 6M) × 4 = $16.152 million.
- Capex: ($7.200 million 9M − $4.377 million 6M) × 4 = $11.292 million.
- Tax: negative $0.311 million × 4 = negative $1.244 million.
- Adjusted GAAP operating margin: Q3 operating loss of $1.849 million, less the $3.612 million acquisition-related R&D credit, divided by $179.170 million = negative 3.05%.

[Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm), statements pp. 4 and 8, Note 2 p. 10; [Q2 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1800667/000119312526340294/frog-20260630.htm), cash-flow statement p. 8. Filing amounts are **S**; calculations are **D**.

### O1 period 1

| Line | O1 forecast | Guidance | Latest-quarter annualized, excluding identified one-off | Period-1 target or signed contract |
|---|---:|---:|---:|---:|
| Revenue | $806.210 | $91.500–$92.500 remaining Q4; no full-period guidance | $716.680 | $768.829–$813.527 blended management target |
| Operating margin | 2.50% GAAP | 19.57%–20.87% Q4 non-GAAP | (3.05%) adjusted GAAP | 21%–23% FY2027 non-GAAP |
| Capex | $12.093 | None | $11.292 | None |
| D&A | $16.124 | None | $16.152 | None |
| Tax expense | $4.031 | None | $(1.244) benefit | None |

O1 revenue is 12.49% above the Q3 annualized run rate, requiring justification. It is nevertheless within the blended management target and is supported within this outcome by 124% NDR, 60% cloud growth, $812.4 million RPO with approximately 60% due within twelve months, and 61% Enterprise+ revenue. [Q3 results, operating metrics](https://www.sec.gov/Archives/edgar/data/1800667/000119312526449797/frog-ex99_1.htm); [Q3 10-Q, Note 3 pp. 10–11](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm). **S/J.**

### O2 period 1

| Line | O2 forecast | Guidance | Latest-quarter annualized, excluding identified one-off | Period-1 target or signed contract |
|---|---:|---:|---:|---:|
| Revenue | $776.452 | $91.500–$92.500 remaining Q4; no full-period guidance | $716.680 | $768.829–$813.527 blended management target |
| Operating margin | 0.50% GAAP | 19.57%–20.87% Q4 non-GAAP | (3.05%) adjusted GAAP | 21%–23% FY2027 non-GAAP |
| Capex | $11.647 | None | $11.292 | None |
| D&A | $15.529 | None | $16.152 | None |
| Tax expense | $3.882 | None | $(1.244) benefit | None |

O2 revenue is 8.34% above the run rate and lies within the blended target.

### O3 period 1

| Line | O3 forecast | Guidance | Latest-quarter annualized, excluding identified one-off | Period-1 target or signed contract |
|---|---:|---:|---:|---:|
| Revenue | $716.934 | $91.500–$92.500 remaining Q4; no full-period guidance | $716.680 | $768.829–$813.527 blended management target |
| Operating margin | (7.50%) GAAP | 19.57%–20.87% Q4 non-GAAP | (3.05%) adjusted GAAP | 21%–23% FY2027 non-GAAP |
| Capex | $10.754 | None | $11.292 | None |
| D&A | $14.339 | None | $16.152 | None |
| Tax expense | $3.585 | None | $(1.244) benefit | None |

O3 revenue is effectively equal to the Q3 run rate but below management’s target because its mechanism assumes RPO protects only the early period before suite displacement becomes visible.

The GAAP margins are more than ten percentage points below management’s non-GAAP margin target in every outcome. They are not like-for-like: the model retains SBC, acquired-intangible amortization and other GAAP costs. Q3’s GAAP operating margin was negative 1.0% while its non-GAAP margin was 22.7%, and Q3 SBC alone was $41.793 million, or 23.33% of revenue. [Q3 results](https://www.sec.gov/Archives/edgar/data/1800667/000119312526449797/frog-ex99_1.htm); [Q3 10-Q, Note 11 p. 19](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm). **S/D.**

The modeled tax expense also differs substantially from the volatile quarterly benefit. The filing says tax expense is principally foreign-jurisdiction tax and is sensitive to geographic mix, SBC deductions and valuation allowances. [Q3 10-Q, income-tax discussion pp. 26 and 30–31](https://www.sec.gov/Archives/edgar/data/1800667/000119312526451981/frog-20260930.htm). The model therefore uses a 0.5%-of-revenue foreign minimum plus 20% of positive income after modeled NOL use. **J.**

The O3 D&A forecast is 11.22% below the Q3 run rate because acquired-intangible amortization runs off without modeled acquisitions. This is the only period-1 capex/D&A forecast more than 10% from the corresponding run rate.

## Assumption register

| Assumption | Definition and value | Outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| Segment | One JFrog platform segment | All | Q3 10-Q Note 15, pp. 21–22 | Product and deployment economics are not separately reported |
| Revenue timing | 46/92 of Q4 plus 319/365 of 2027 in P1; later periods blend 46/365 and 319/365 | All | Fiscal-year guidance and valuation date | Quarterly seasonality is simplified |
| Calendar revenue growth | O1: 20%, 18%, 16%, 14%, 12%, 10%, 9%, 8%, 7%, 6%; O2: 15%, 13%, 11%, 9%, 8%, 7%, 6%, 5%, 4%, 4%; O3: 5%, 2%, 0%, −3%, −5%, −3%, 0%, 2%, 3%, 3% | As shown | Weigh evidence: retention, cloud/RPO expansion, FY2027 target and suite competition | `J`; AI/security monetization and competitive migration are not disclosed |
| Existing/new-customer contribution | O1 existing/new: 16/4, 14/4, 12/4, 10/4, 8/4, 7/3, 6/3, 5/3, 4/3, 3/3 percentage points; O2: 11/4 declining to 0/4; O3: 2/3 declining to −8/3 then recovering to 0/3 | As shown | In Q3, $35.1 million of the $42.3 million revenue increase came from existing customers; NDR was 124% | Revenue, ARR and NDR are not identical measures; decomposition is `J` |
| Gross margin | O1 79.0%→80.0%; O2 78.8%→79.0%; O3 78.0%→74.0% then 75.0% | As shown | Five-year GAAP range approximately 76.8%–79.8%; Q3 79.6% | Cloud mix, hosting prices and discounting |
| GAAP operating margin | O1 2.5%→23.125%; O2 0.5%→15.625%; O3 −7.5%→−11.5% then 3.5% | As shown | Q3 adjusted GAAP run rate; management’s non-GAAP scale target only as contrary/upper evidence | SBC normalization and required sales/R&D intensity |
| Expense allocation | Total operating expense allocated 39% R&D, 43% sales and marketing, 18% G&A | All | Approximates Q3 GAAP expense mix: $56.353m, $62.632m and $25.516m | Mix will vary; allocation does not affect EBIT or value |
| SBC | O1 20%→6% revenue; O2 22%→8%; O3 24%→10%; remains inside operating expenses and NI | As shown | Q3 SBC $41.793m; unrecognized compensation $351.9m over 2.5 years, Q3 10-Q Note 11 | Materially lower SBC ratios require scale and grant discipline; no add-back is made |
| D&A | 2.0%, 1.8%, 1.7%, 1.6%, 1.5%, 1.5%, 1.6%, 1.8%, 1.9%, 2.0% of revenue | All | Q3-derived annual run rate $16.152m, 2.25% of annualized revenue; TTM 3.23% includes more acquired-intangible amortization | No acquisitions are modeled |
| Capex | O1/O2 1.5% through P5, rising to 2.5%; O3 1.5% falling to 1.0%, then returning to 2.0% | As shown | Five-year range 0.57%–2.05%; Q3 annualized 1.58% | Terminal capital needs for software infrastructure are not separately disclosed |
| Working-capital investment | O1 −4.5%→+0.5% revenue; O2 −4.0%→+0.5%; O3 −3.0%→+1.0% | As shown | Five-year cash sources approximately 7.8%–9.6% of revenue, driven principally by deferred revenue; Q3 10-Q cash-flow statement and Note 3 | Current prepayment benefit cannot fund perpetual growth indefinitely |
| Other reinvestment | Zero | All | No recurring separately identified investment beyond capex and working capital | Acquisitions could be necessary in practice; none is modeled |
| Taxes | 0.5% of revenue minimum plus 20% of positive income after NOL use; opening Israeli NOL $239.7m | All | Q3 10-Q risk factor, p. 65, lines 2725–2728; tax discussion pp. 26 and 30–31 | Consolidated income is used as a proxy for jurisdictional taxable income; actual NOL access may be limited |
| Operating cash | $75m held constant | All | Research minimum based on historical balances and operating scale | A larger future minimum would reduce value |
| Debt and borrowing | Debt $0; opening IC $204.160m; `L=0`; all annual and terminal borrowing $0 | All | Q3 balance sheet contains no borrowings | A future lender facility is not evidenced; owners fund negative flows at `r` without new shares |
| Interest | Zero interest expense and zero operating-cash interest | All | No debt; excess-asset income excluded | Conservative for operating cash |
| Shares | 133.685092m held constant; no buyback accretion | All | 124.621715m outstanding plus disclosed awards and acquisition shares | Conservative relative to treasury-stock accounting, but future grants could increase dilution |
| Terminal growth | O1 4.0%; O2 3.0%; O3 2.5% | As shown | `J`, tied to retained control-plane, specialist and displaced-niche mechanisms | O1 requires the structural switching-cost moat to remain effective beyond P10 |
| Terminal discount rate | 9.56% in all outcomes | All | Treasury plus ERP sources in constants line | Sensitivity shown at 8.56% and 10.56% |

No outcome assumes acquisitions or dividends. Purchase and lease commitments are treated inside operating margins and working capital rather than as separate financing flows. Negative owner cash is an owner contribution discounted at `r`; excess assets are still added separately rather than drawn down, as required.

# O1 — AI control plane

**Summary:** AI/security/governance attach converts Artifactory’s installed base into a broader control plane. Calendar growth declines from 20% to 6%; GAAP operating margin expands from 2.5% to 23.125%; SBC falls from 20% to 6% of revenue. Value is **$35.5349 per share**, and **$35.5349 with net borrowing set to zero** because `L=0`.

Calendar-year segment drivers:

| Calendar year | Existing-customer contribution | New-customer contribution | Growth | Revenue |
|---|---:|---:|---:|---:|
| 2027 | 16% | 4% | 20% | $817.200 |
| 2028 | 14% | 4% | 18% | 964.296 |
| 2029 | 12% | 4% | 16% | 1,118.583 |
| 2030 | 10% | 4% | 14% | 1,275.185 |
| 2031 | 8% | 4% | 12% | 1,428.207 |
| 2032 | 7% | 3% | 10% | 1,571.028 |
| 2033 | 6% | 3% | 9% | 1,712.420 |
| 2034 | 5% | 3% | 8% | 1,849.414 |
| 2035 | 4% | 3% | 7% | 1,978.873 |
| 2036 | 3% | 3% | 6% | 2,097.605 |

### Income and owner-cash schedule

Interest expense and other reinvestment are zero. Therefore operating income equals pre-tax income. SBC is already included in the listed operating expenses and net income.

| End date | Revenue | Gross profit | R&D | S&M | G&A | EBIT / pre-tax | Tax | Net income | SBC included | D&A | Capex | WC investment | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 806.210 | 636.906 | 240.533 | 265.203 | 111.015 | 20.155 | 4.031 | 16.124 | 161.242 | 16.124 | 12.093 | (36.279) | 56.435 | 51.510 |
| 2028-11-15 | 945.758 | 749.040 | 269.995 | 297.687 | 124.613 | 56.745 | 4.729 | 52.017 | 170.236 | 17.024 | 14.186 | (39.722) | 94.576 | 78.791 |
| 2029-11-15 | 1,099.139 | 872.716 | 297.493 | 328.005 | 137.304 | 109.914 | 5.496 | 104.418 | 175.862 | 18.685 | 16.487 | (43.966) | 150.582 | 114.503 |
| 2030-11-15 | 1,255.449 | 999.337 | 323.642 | 356.836 | 149.373 | 169.486 | 29.597 | 139.888 | 175.763 | 20.087 | 18.832 | (47.707) | 188.851 | 131.072 |
| 2031-11-15 | 1,408.922 | 1,124.320 | 345.760 | 381.223 | 159.582 | 237.756 | 54.596 | 183.160 | 169.071 | 21.134 | 21.134 | (49.312) | 232.472 | 147.269 |
| 2032-11-15 | 1,553.029 | 1,242.423 | 372.494 | 410.698 | 171.920 | 287.310 | 65.227 | 222.083 | 155.303 | 23.295 | 26.401 | (46.591) | 265.568 | 153.555 |
| 2033-11-15 | 1,694.601 | 1,357.376 | 397.198 | 437.936 | 183.322 | 338.920 | 76.257 | 262.663 | 152.514 | 27.114 | 32.197 | (42.365) | 299.944 | 158.298 |
| 2034-11-15 | 1,832.149 | 1,467.551 | 418.719 | 461.665 | 193.255 | 393.912 | 87.943 | 305.969 | 146.572 | 32.979 | 38.475 | (27.482) | 327.955 | 157.978 |
| 2035-11-15 | 1,962.558 | 1,570.046 | 440.104 | 485.242 | 203.125 | 441.575 | 98.128 | 343.448 | 137.379 | 37.289 | 45.139 | (9.813) | 345.410 | 151.868 |
| 2036-11-15 | 2,082.642 | 1,666.114 | 461.956 | 509.336 | 213.210 | 481.611 | 106.735 | 374.876 | 124.959 | 41.653 | 52.066 | 10.413 | 354.049 | 142.083 |

Owner-cash bridge checks:

\[
P1=16.124+16.124-12.093-(-36.279)+0=\$56.435
\]

\[
P10=374.876+41.653-52.066-10.413+0=\$354.049
\]

### Operating balance sheet

| End date | Operating cash | Non-cash NWC | Productive assets | Goodwill | Net lease asset/(liability) | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 75.000 | (313.396) | 33.457 | 371.512 | (2.723) | 163.849 | 0 |
| 2028-11-15 | 75.000 | (353.118) | 30.620 | 371.512 | (2.723) | 121.290 | 0 |
| 2029-11-15 | 75.000 | (397.084) | 28.421 | 371.512 | (2.723) | 75.127 | 0 |
| 2030-11-15 | 75.000 | (444.791) | 27.166 | 371.512 | (2.723) | 26.164 | 0 |
| 2031-11-15 | 75.000 | (494.103) | 27.166 | 371.512 | (2.723) | (23.148) | 0 |
| 2032-11-15 | 75.000 | (540.694) | 30.272 | 371.512 | (2.723) | (66.633) | 0 |
| 2033-11-15 | 75.000 | (583.059) | 35.356 | 371.512 | (2.723) | (103.914) | 0 |
| 2034-11-15 | 75.000 | (610.541) | 40.852 | 371.512 | (2.723) | (125.900) | 0 |
| 2035-11-15 | 75.000 | (620.354) | 48.702 | 371.512 | (2.723) | (127.863) | 0 |
| 2036-11-15 | 75.000 | (609.941) | 59.116 | 371.512 | (2.723) | (107.036) | 0 |

Negative invested capital results from customer/deferred-revenue financing and does not represent negative operating assets. It makes a conventional balance-sheet ROIC non-meaningful.

### Terminal and valuation

| Terminal item | Amount |
|---|---:|
| Terminal revenue | $2,165.948 |
| GAAP operating margin | 23.125% |
| Net income | $389.871 |
| D&A | $43.319 |
| Capex | $54.149 |
| Working-capital investment | $10.830 |
| Net reinvestment | $21.659 |
| Owner cash | $368.211 |
| Reinvestment rate, net reinvestment / NI | 5.56% |
| Implied return on new capital, `g / reinvestment rate` | 72.00% |
| Terminal invested capital | $(85.377) |
| Balance-sheet return | NM: average invested capital is negative |
| Terminal growth | 4.00% |
| Hurdle | 9.56% |

The 72% marginal return exceeds `r`. The named research moat supporting it is the structural whole-company switching cost created by installed repositories, metadata, permissions, policies, CI/CD integrations and release controls. This moat remains beyond year 10 only for customers that retain JFrog as the system of record. Migration tooling, bundled suites, pricing pressure, security failure and technology change are the end conditions.

| Valuation component | Amount |
|---|---:|
| PV periods 1–10 owner cash | $1,286.929 |
| Terminal value at period 10 | $6,622.502 |
| PV terminal value | $2,657.675 |
| Excess assets | $805.888 |
| Debt | $0 |
| Unfloored/floored equity value | $4,750.491 |
| Per share | **$35.5349** |
| Per share with net borrowing zero | **$35.5349** |

| Sensitivity | Per share |
|---|---:|
| `r = 8.56%` | $42.7822 |
| `r = 9.56%` | $35.5349 |
| `r = 10.56%` | $30.5216 |
| Terminal ratios held at P5, `g` unchanged | $34.9502 |

The pre-fade sensitivity uses P5 operating margin 16.875%, D&A 1.5%, capex 1.5% and working-capital investment negative 3.5% only in the terminal calculation; explicit-period cash flows are unchanged.

# O2 — Artifact specialist

**Summary:** Artifactory remains the system of record, while AI/security products remain complementary rather than controlling the wider development stack. Calendar growth declines from 15% to 4%; GAAP operating margin expands from 0.5% to 15.625%; SBC declines from 22% to 8%. Value is **$18.8232 per share**, and **$18.8232 with net borrowing zero**.

Calendar-year segment drivers:

| Calendar year | Existing-customer contribution | New-customer contribution | Growth | Revenue |
|---|---:|---:|---:|---:|
| 2027 | 11% | 4% | 15% | $783.150 |
| 2028 | 9% | 4% | 13% | 884.960 |
| 2029 | 7% | 4% | 11% | 982.305 |
| 2030 | 5% | 4% | 9% | 1,070.712 |
| 2031 | 4% | 4% | 8% | 1,156.369 |
| 2032 | 3% | 4% | 7% | 1,237.315 |
| 2033 | 2% | 4% | 6% | 1,311.554 |
| 2034 | 1% | 4% | 5% | 1,377.132 |
| 2035 | 0% | 4% | 4% | 1,432.217 |
| 2036 | 0% | 4% | 4% | 1,489.506 |

### Income and owner-cash schedule

| End date | Revenue | Gross profit | R&D | S&M | G&A | EBIT / pre-tax | Tax | Net income | SBC included | D&A | Capex | WC investment | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 776.452 | 611.844 | 237.105 | 261.424 | 109.433 | 3.882 | 3.882 | 0.000 | 170.819 | 15.529 | 11.647 | (31.058) | 34.940 | 31.891 |
| 2028-11-15 | 872.129 | 687.237 | 257.819 | 284.262 | 118.993 | 26.164 | 4.361 | 21.803 | 174.426 | 15.698 | 13.082 | (33.141) | 57.560 | 47.954 |
| 2029-11-15 | 970.037 | 765.359 | 277.683 | 306.163 | 128.161 | 53.352 | 4.850 | 48.502 | 174.607 | 16.491 | 14.551 | (33.951) | 84.393 | 64.173 |
| 2030-11-15 | 1,059.571 | 837.061 | 293.395 | 323.487 | 135.413 | 84.766 | 5.298 | 79.468 | 169.531 | 16.953 | 15.894 | (33.906) | 114.434 | 79.423 |
| 2031-11-15 | 1,145.574 | 905.004 | 305.482 | 336.813 | 140.992 | 121.717 | 15.764 | 105.953 | 160.380 | 17.184 | 17.184 | (34.367) | 140.320 | 88.892 |
| 2032-11-15 | 1,227.114 | 969.420 | 320.645 | 353.532 | 147.990 | 147.254 | 35.586 | 111.667 | 147.254 | 18.407 | 20.861 | (30.678) | 139.891 | 80.887 |
| 2033-11-15 | 1,302.198 | 1,028.737 | 335.186 | 369.564 | 154.701 | 169.286 | 40.368 | 128.918 | 143.242 | 20.835 | 24.742 | (26.044) | 151.055 | 79.721 |
| 2034-11-15 | 1,368.867 | 1,081.405 | 347.008 | 382.598 | 160.157 | 191.641 | 45.173 | 146.469 | 136.887 | 24.640 | 28.746 | (13.689) | 156.051 | 75.171 |
| 2035-11-15 | 1,425.275 | 1,125.967 | 355.749 | 392.236 | 164.192 | 213.791 | 49.885 | 163.907 | 128.275 | 27.080 | 32.781 | 0.000 | 158.206 | 69.559 |
| 2036-11-15 | 1,482.286 | 1,171.006 | 366.366 | 403.941 | 169.092 | 231.607 | 53.733 | 177.874 | 118.583 | 29.646 | 37.057 | 7.411 | 163.051 | 65.434 |

Owner-cash bridge checks:

\[
P1=0+15.529-11.647-(-31.058)=\$34.940
\]

\[
P10=177.874+29.646-37.057-7.411=\$163.051
\]

### Operating balance sheet

| End date | Operating cash | Non-cash NWC | Productive assets | Goodwill | Net lease asset/(liability) | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 75.000 | (308.175) | 33.606 | 371.512 | (2.723) | 169.220 | 0 |
| 2028-11-15 | 75.000 | (341.316) | 30.989 | 371.512 | (2.723) | 133.462 | 0 |
| 2029-11-15 | 75.000 | (375.267) | 29.049 | 371.512 | (2.723) | 97.571 | 0 |
| 2030-11-15 | 75.000 | (409.174) | 27.990 | 371.512 | (2.723) | 62.605 | 0 |
| 2031-11-15 | 75.000 | (443.541) | 27.990 | 371.512 | (2.723) | 28.238 | 0 |
| 2032-11-15 | 75.000 | (474.219) | 30.444 | 371.512 | (2.723) | 0.014 | 0 |
| 2033-11-15 | 75.000 | (500.263) | 34.351 | 371.512 | (2.723) | (22.123) | 0 |
| 2034-11-15 | 75.000 | (513.951) | 38.457 | 371.512 | (2.723) | (31.705) | 0 |
| 2035-11-15 | 75.000 | (513.951) | 44.158 | 371.512 | (2.723) | (26.004) | 0 |
| 2036-11-15 | 75.000 | (506.540) | 51.570 | 371.512 | (2.723) | (11.181) | 0 |

### Terminal and valuation

| Terminal item | Amount |
|---|---:|
| Terminal revenue | $1,526.755 |
| GAAP operating margin | 15.625% |
| Net income | $183.211 |
| D&A | $30.535 |
| Capex | $38.169 |
| Working-capital investment | $7.634 |
| Net reinvestment | $15.268 |
| Owner cash | $167.943 |
| Reinvestment rate | 8.33% |
| Implied return on new capital | 36.00% |
| Terminal invested capital | $4.086 |
| Balance-sheet return | NM: average P10/terminal invested capital remains negative |
| Terminal growth | 3.00% |
| Hurdle | 9.56% |

The 36% marginal return above `r` is supported by the same structural switching-cost moat, but only for the narrower repository/system-of-record position. The return ends account by account as migrations are completed and deployments are decommissioned.

| Valuation component | Amount |
|---|---:|
| PV periods 1–10 owner cash | $683.104 |
| Terminal value at period 10 | $2,560.107 |
| PV terminal value | $1,027.396 |
| Excess assets | $805.888 |
| Debt | $0 |
| Unfloored/floored equity value | $2,516.388 |
| Per share | **$18.8232** |
| Per share with net borrowing zero | **$18.8232** |

| Sensitivity | Per share |
|---|---:|
| `r = 8.56%` | $21.3601 |
| `r = 9.56%` | $18.8232 |
| `r = 10.56%` | $16.9636 |
| Terminal ratios held at P5, `g` unchanged | $18.8232 |

The pre-fade terminal sensitivity uses P5 operating margin 10.625%, D&A and capex of 1.5%, and negative 3.0% working-capital investment. Its lower margin and continued working-capital cash source offset almost exactly.

# O3 — Suite displacement

**Summary:** integrated suites weaken JFrog’s switching barrier, existing-customer revenue contracts, deferred-revenue financing reverses, and JFrog retrenches into a smaller niche. Revenue bottoms in 2033 before modest recovery; GAAP operating margin bottoms at negative 11.5% and ends at 3.5%. Value is **$4.4196 per share**, and **$4.4196 with net borrowing zero**.

Calendar-year segment drivers:

| Calendar year | Existing-customer contribution | New-customer contribution | Growth | Revenue |
|---|---:|---:|---:|---:|
| 2027 | 2% | 3% | 5% | $715.050 |
| 2028 | (1%) | 3% | 2% | 729.351 |
| 2029 | (3%) | 3% | 0% | 729.351 |
| 2030 | (6%) | 3% | (3%) | 707.470 |
| 2031 | (8%) | 3% | (5%) | 672.097 |
| 2032 | (6%) | 3% | (3%) | 651.934 |
| 2033 | (3%) | 3% | 0% | 651.934 |
| 2034 | (1%) | 3% | 2% | 664.973 |
| 2035 | 0% | 3% | 3% | 684.922 |
| 2036 | 0% | 3% | 3% | 705.470 |

### Income and owner-cash schedule

| End date | Revenue | Gross profit | R&D | S&M | G&A | EBIT / pre-tax | Tax | Net income | SBC included | D&A | Capex | WC investment | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 716.934 | 559.209 | 239.062 | 263.581 | 110.336 | (53.770) | 3.585 | (57.355) | 172.064 | 14.339 | 10.754 | (21.508) | (32.262) | (29.447) |
| 2028-11-15 | 727.549 | 563.850 | 246.857 | 272.176 | 113.934 | (69.117) | 3.638 | (72.755) | 174.612 | 13.096 | 10.186 | (14.551) | (55.294) | (46.065) |
| 2029-11-15 | 729.351 | 561.600 | 248.891 | 274.418 | 114.873 | (76.582) | 3.647 | (80.229) | 167.751 | 12.399 | 9.482 | (7.294) | (70.018) | (53.242) |
| 2030-11-15 | 710.228 | 539.773 | 240.980 | 265.696 | 111.222 | (78.125) | 3.551 | (81.676) | 156.250 | 11.364 | 8.523 | 0.000 | (78.835) | (54.716) |
| 2031-11-15 | 676.555 | 507.416 | 228.236 | 251.645 | 105.340 | (77.804) | 3.383 | (81.187) | 135.311 | 10.148 | 6.766 | 6.766 | (84.569) | (53.574) |
| 2032-11-15 | 654.475 | 484.312 | 211.854 | 233.582 | 97.779 | (58.903) | 3.272 | (62.175) | 117.806 | 9.817 | 6.545 | 6.545 | (65.448) | (37.843) |
| 2033-11-15 | 651.934 | 482.431 | 200.861 | 221.462 | 92.705 | (32.597) | 3.260 | (35.856) | 104.309 | 10.431 | 7.823 | 6.519 | (39.768) | (20.988) |
| 2034-11-15 | 663.329 | 494.180 | 195.317 | 215.350 | 90.146 | (6.633) | 3.317 | (9.950) | 92.866 | 11.940 | 9.950 | 6.633 | (14.593) | (7.030) |
| 2035-11-15 | 682.408 | 511.806 | 195.612 | 215.675 | 90.283 | 10.236 | 3.412 | 6.824 | 81.889 | 12.966 | 12.283 | 6.824 | 0.682 | 0.300 |
| 2036-11-15 | 702.880 | 527.160 | 195.998 | 216.100 | 90.461 | 24.601 | 3.514 | 21.086 | 70.288 | 14.058 | 14.058 | 7.029 | 14.058 | 5.641 |

Owner-cash bridge checks:

\[
P1=-57.355+14.339-10.754-(-21.508)=-\$32.262
\]

\[
P10=21.086+14.058-14.058-7.029=\$14.058
\]

Owners supply the negative cash flows at `r` without a share-count change. The path does not assume debt, restructuring or default.

### Operating balance sheet

| End date | Operating cash | Non-cash NWC | Productive assets | Goodwill | Net lease asset/(liability) | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 75.000 | (298.625) | 33.903 | 371.512 | (2.723) | 179.067 | 0 |
| 2028-11-15 | 75.000 | (313.176) | 30.993 | 371.512 | (2.723) | 161.606 | 0 |
| 2029-11-15 | 75.000 | (320.470) | 28.076 | 371.512 | (2.723) | 151.395 | 0 |
| 2030-11-15 | 75.000 | (320.470) | 25.235 | 371.512 | (2.723) | 148.554 | 0 |
| 2031-11-15 | 75.000 | (313.704) | 21.852 | 371.512 | (2.723) | 151.937 | 0 |
| 2032-11-15 | 75.000 | (307.159) | 18.580 | 371.512 | (2.723) | 155.209 | 0 |
| 2033-11-15 | 75.000 | (300.640) | 15.972 | 371.512 | (2.723) | 159.121 | 0 |
| 2034-11-15 | 75.000 | (294.007) | 13.982 | 371.512 | (2.723) | 163.764 | 0 |
| 2035-11-15 | 75.000 | (287.182) | 13.300 | 371.512 | (2.723) | 169.906 | 0 |
| 2036-11-15 | 75.000 | (280.154) | 13.300 | 371.512 | (2.723) | 176.935 | 0 |

### Terminal and valuation

| Terminal item | Amount |
|---|---:|
| Terminal revenue | $720.452 |
| GAAP operating margin | 3.50% |
| Net income | $21.614 |
| D&A | $14.409 |
| Capex | $14.409 |
| Working-capital investment | $7.205 |
| Net reinvestment | $7.205 |
| Owner cash | $14.409 |
| Reinvestment rate | 33.33% |
| Implied return on new capital | 7.50% |
| Terminal invested capital | $184.139 |
| NI / average terminal invested capital | 11.97% |
| Terminal growth | 2.50% |
| Hurdle | 9.56% |

The economically relevant marginal return is 7.5%, below `r`; no moat is invoked to support terminal excess returns. The 11.97% balance-sheet ratio reflects returns on the remaining installed business and accounting capital, including expensed historical development, rather than the return on new capital.

| Valuation component | Amount |
|---|---:|
| PV periods 1–10 owner cash | $(296.962) |
| Terminal value at period 10 | $204.094 |
| PV terminal value | $81.905 |
| Excess assets | $805.888 |
| Debt | $0 |
| Unfloored/floored equity value | $590.831 |
| Per share | **$4.4196** |
| Per share with net borrowing zero | **$4.4196** |

| Sensitivity | Per share |
|---|---:|
| `r = 8.56%` | $4.5094 |
| `r = 9.56%` | $4.4196 |
| `r = 10.56%` | $4.3728 |
| Terminal ratios held at P5, floored | $0.0000 |
| Same pre-fade sensitivity, unfloored | $(0.0223) |

The pre-fade sensitivity retains P5’s negative 11.5% operating margin, 1.5% D&A, 1.0% capex and positive 1.0% working-capital investment in the terminal calculation. The common-equity floor therefore binds.

## Principal limitations

- Product, cloud and security revenue are not reported as separate segments, so the revenue-driver decompositions are judgments rather than sourced product schedules.
- The tax model uses consolidated operating income to consume an Israeli NOL. Actual taxable income and NOL limitations are jurisdiction-specific.
- Holding minimum operating cash at $75 million may understate the liquidity required at O1’s scale.
- The model assumes no acquisitions. If maintaining the platform requires acquired technology, owner cash and value are overstated.
- O1 and O2 require substantial SBC-ratio declines while absolute SBC remains large. Failure to achieve this operating leverage lowers GAAP margins directly.
- The historical working-capital benefit is mainly customer financing. Contract duration, billings mix and deferred-revenue reversal are not disclosed sufficiently to estimate it precisely.
- No unreported October 1–November 15 balance-sheet movement is estimated.
- Outcome values are representative paths, not statistical conditional means. Their probability-weighted total is a scenario value.

The probability sum is exactly `1.000000000000`. The weighted contributions are O1 $10.6605, O2 $9.4116 and O3 $0.8839 per share, producing a **probability-weighted scenario value of $20.9560 per share**.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI control plane | 30% | **$35.5349** |
| O2 | Artifact specialist | 50% | **$18.8232** |
| O3 | Suite displacement | 20% | **$4.4196** |