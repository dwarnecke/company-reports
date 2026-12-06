# Cadence Design Systems — Refute stage

All monetary amounts are USD millions except per-share figures. **F** = sourced fact, **D** = derived amount, **J** = judgment. Valuation date remains **November 15, 2026**; security remains Cadence Design Systems, Inc. common stock traded as **Nasdaq: CDNS**.

## Findings

### R1 — Working-capital investment was modeled as an annual expense rather than a balance change

**Confirmed calculation error; applied.**

The model begins with operating working capital of:

`$1,110.591 receivables + $448.824 inventory + $342.452 prepaids − $805.365 payables/accruals − $1,012.305 current deferred revenue = $84.197 D`.

That is only **1.3731% of TTM revenue**. These balance-sheet inputs are reported in Cadence’s September 2026 balance sheet. [Cadence, Form 10-Q, balance sheet](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm)

The model then treated its 0.5%–1.5% working-capital ratios as a fresh cash expense every year and added that expense to the balance. This raised period-10 working capital to:

| Outcome | Original period-10 WC | WC / period-10 revenue |
|---|---:|---:|
| O1 | $1,332.066 | 7.64% |
| O2 | $1,559.258 | 12.38% |
| O3 | $1,347.000 | 13.25% |
| O4 | $418.739 | 5.86% |
| O5 | $987.634 | 10.68% |

Nevertheless, terminal working-capital investment continued at 0.5%–1.5% of all revenue. Thus the supposedly stable terminal working-capital balance kept increasing faster than revenue. That is inconsistent with both the rolled operating balance sheet and a perpetual stable-growth state.

The correction interprets each stated ratio as the **target ending operating-WC balance divided by revenue**:

`WC investment_t = target WC ratio_t × revenue_t − WC balance_(t−1)`.

At terminal growth `g`, the WC investment margin becomes:

`target WC ratio × g / (1 + g)`.

Terminal other reinvestment was re-solved to preserve each outcome’s stated terminal RONIC. Therefore R1 corrects working-capital timing and the balance-sheet roll without silently changing the terminal-return assumption.

| Outcome | Modeled value | Corrected value | Exact signed effect |
|---|---:|---:|---:|
| O1 | $165.34 | **$166.84** | **+$1.50** |
| O2 | $107.48 | **$109.35** | **+$1.87** |
| O3 | $64.96 | **$66.67** | **+$1.71** |
| O4 | $39.01 | **$39.68** | **+$0.67** |
| O5 | $66.45 | **$67.46** | **+$1.01** |
| Probability-weighted | $104.86 | **$106.43** | **+$1.57** |

This error biased every modeled value downward.

### R2 — The weigh-stage financing descriptions conflict with the model and policy

**Confirmed assumption-description error; applied to the operating paths; no valuation effect.**

The weigh-stage descriptions said that some outcomes had zero persistent net borrowing. The model correctly used the policy-required leverage share in every outcome:

`L = $2,633.242 debt / $8,820.280 invested capital = 29.85440372% D`.

No outcome-specific lender evidence justified a different financing share. Cadence had a $1.25 billion revolving facility, a possible $500 million accordion subject to lender commitments, a 3.5× funded-debt/EBITDA covenant, and covenant compliance at September 30, 2026. [Cadence, Form 10-Q, Note 5 “Debt”](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm)

The outcome descriptions are corrected so that all five use `net borrowing = L × net investment`. Modeled values already used that convention, so the signed effect is **$0.00 for every outcome and weighted value**.

### R3 — Terminal RONIC magnitudes remain unsupported by disclosed unit economics

**Unresolved material assumption; not applied.**

The model assumes terminal returns on new invested capital of 30% for O1, 25% for O2, 12% for O3, `r = 9.56%` for O4, and 22% for O5. The 14.82% historical comparison is ending-capital NOPAT/IC, not a marginal-return series, and it is distorted by the recent D&E acquisition.

Primary evidence supports the possibility of excess returns but not those exact magnitudes:

- Cadence licenses software for generally two-to-three-year terms and reports an installed customer base that produces additional licenses and services. [Cadence, 2025 Form 10-K, “Product Arrangements” and Item 1A](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm)
- The European Commission found that EDA customers mix best-of-breed products and that industry-standard interoperability is generally available, limiting whole-vendor lock-in. [European Commission, *Buying Ansys: A Synopsys of a Chip Design Story*, pp. 9–10](https://competition-policy.ec.europa.eu/document/download/71e29aa7-4a67-4e0c-b2f7-b32e544c8419_en?filename=kd0125015enn_mergers_brief_2025-2.pdf)
- Cadence itself identifies specialized firms, internal customer tools, Chinese competitors and open-source alternatives as current competitors. [Cadence, 2025 Form 10-K, Item 1 “Competition” and Item 1A](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm)

The research-stage switching-cost and complete-portfolio-scale classifications therefore survive, but with the previously identified interoperability, rival-entry, customer-power and technology-change erosion channels. The exact terminal RONICs cannot be corrected without inventing an unsupported substitute; consequently no signed per-share effect can be established.

### R4 — O1’s period-1 revenue is not quantitatively anchored

**Unresolved assumption; not applied.**

O1 period-1 revenue of $7,205.607 is **12.55% above** the FY2026 guidance midpoint and **10.29% above** annualized Q3 revenue. Cadence reported more than 100 AI Super Agent engagements and selected early deployments, but the first Maestro models were still in selected early access and Cadence disclosed no agent price, paid seats, ARR, incremental contract value or multi-year target. [Cadence, Q3 2026 results](https://www.cadence.com/en_US/home/company/newsroom/press-releases/pr-ir/2026/cadence-reports-third-quarter-2026-financial-results.html); [Cadence, Maestro announcement, “Availability”](https://www.cadence.com/en_US/home/company/newsroom/press-releases/pr/2026/cadence-introduces-maestro-a-domain-specialized-ai-model.html)

That does not contradict the conditional O1 mechanism, but it leaves the exact first-year revenue path weakly sized. No sourced substitute exists, so its effect on O1 and the weighted value cannot be computed.

## Corrections and independent checks

### Constants and baseline

`r = 5.15% Treasury + 4.41% implied ERP = 9.56%; valuation date 2026-11-15; diluted shares 275.909 million; excess assets $688.213 million; L = 29.85440372%; schedules in USD millions.`

- Treasury: nominal 10-year par yield **5.15% on November 13, 2026 F**, the latest trading-day observation before the valuation date. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, November 13 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)
- ERP: **4.41% on November 1, 2026 F**, trailing 12 month with adjusted payout. [Aswath Damodaran/NYU Stern, *Equity Risk Premiums*](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)
- Shares: 274.379 million September 30 shares plus 1.530 million latest-quarter incremental dilution = **275.909 million D**.
- Invested capital: `$12,224.774 assets − $688.213 excess assets − ($5,349.523 liabilities − $2,633.242 debt) = $8,820.280 D`.

The TTM baseline independently reproduces:

| Line | FY2025 | 9M26 | 9M25 | TTM |
|---|---:|---:|---:|---:|
| Revenue | $5,296.759 | $4,691.982 | $3,856.645 | **$6,132.096 D** |
| Net income | 1,108.888 | 992.483 | 720.752 | **1,380.619 D** |
| D&A | 227.828 | 320.159 | 163.269 | **384.718 D** |
| Capex | 141.871 | 163.254 | 100.830 | **204.295 D** |
| Working-capital investment | 73.251 | 363.276 | 124.782 | **311.745 D** |
| SBC | 455.175 | 429.836 | 342.011 | **543.000 D** |
| Operating income | 1,492.042 | 1,310.360 | 1,028.707 | **1,773.695 D** |

Sources: Cadence’s [September 2026 Form 10-Q, financial statements](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm) and [2025 Form 10-K, financial statements](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm).

The TTM owner-cash bridge also reproduces:

`$1,380.619 NI + $384.718 D&A − $204.295 capex − $311.745 WC investment + $150.000 net borrowing = $1,399.297 D`.

Subtracting all $2,322.272 of TTM acquisition cash produces **$(922.975) D**. As before, that second result is not treated as normalized owner cash.

### Period-1 audit

Period 1 remains November 16, 2026 through November 15, 2027. It contains 46/92 of guided Q4 2026 and 86.642712% of calendar 2027 using 2026 quarterly seasonality.

| ID | Revenue | vs. $6,402 guide midpoint | vs. $6,533.244 run rate | Margin | vs. 30.3% normalized Q3 | Capex | D&A | D&A vs. run rate |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $7,205.607 | +12.55% | +10.29% | 30.5% | +0.2 ppt | $270.210 | $446.748 | −5.79% |
| O2 | 6,937.971 | +8.37% | +6.19% | 29.5% | −0.8 ppt | 260.174 | 444.030 | −6.36% |
| O3 | 6,708.608 | +4.79% | +2.68% | 27.5% | −2.8 ppt | 251.573 | 442.768 | −6.63% |
| O4 | 6,483.405 | +1.27% | −0.76% | 27.0% | −3.3 ppt | 243.128 | 440.872 | −7.03% |
| O5 | 6,309.234 | −1.45% | −3.43% | 25.0% | −5.3 ppt | 236.596 | 429.028 | −9.52% |

All tax rates remain 27%. O4 and O5 margin differences are their stated operating mechanisms. O1’s revenue sizing is R4. Management’s reported comparators are in [Cadence’s Q3 2026 CFO Commentary, pp. 1–5 and 9–10](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm).

### Corrected reinvestment schedules

P1–P10 end each November 15 from 2027 through 2036. Revenue, operating margins, net income, D&A and capex are unchanged. These are the corrected lines affected by R1.

Working-capital investment:

| ID | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | (12.141) | 10.336 | 11.349 | 12.440 | 14.004 | 12.144 | 12.050 | 11.707 | 10.177 | 7.994 |
| O2 | 19.873 | 9.457 | 9.658 | 9.956 | 10.761 | 9.472 | 9.329 | 9.084 | 8.733 | 8.338 |
| O3 | 16.432 | 5.510 | 5.644 | 5.679 | 5.750 | 5.803 | 5.838 | 5.852 | 5.867 | 5.863 |
| O4 | (51.780) | 0.154 | (0.169) | 0.079 | 0.242 | 0.408 | 0.551 | 0.674 | 0.687 | 0.701 |
| O5 | (52.651) | (0.311) | 16.555 | 19.859 | 22.479 | 24.605 | 6.407 | 6.159 | 5.836 | 5.640 |

Other reinvestment, including the revised terminal fade:

| ID | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 72.056 | 82.392 | 93.741 | 106.181 | 120.185 | 216.845 | 328.803 | 455.152 | 591.016 | 730.728 |
| O2 | 104.070 | 113.526 | 123.185 | 133.140 | 143.901 | 211.964 | 287.011 | 368.660 | 456.362 | 549.586 |
| O3 | 268.344 | 283.037 | 298.088 | 313.230 | 328.564 | 402.227 | 481.248 | 565.592 | 655.282 | 750.244 |
| O4 | 97.251 | 97.713 | 97.205 | 97.442 | 98.167 | 160.959 | 226.226 | 294.593 | 365.606 | 439.340 |
| O5 | 94.639 | 93.707 | 95.581 | 101.474 | 108.154 | 157.771 | 212.021 | 270.551 | 332.895 | 399.053 |

Corrected net borrowing:

| ID | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | (34.817) | (21.512) | (16.202) | (8.966) | (10.171) | 17.005 | 50.036 | 83.460 | 124.882 | 168.518 |
| O2 | (17.887) | (16.383) | (11.827) | (4.977) | 0.348 | 23.372 | 46.373 | 71.745 | 99.330 | 128.977 |
| O3 | 27.938 | 30.163 | 35.057 | 41.438 | 45.857 | 70.460 | 94.421 | 122.994 | 150.707 | 180.223 |
| O4 | (45.460) | (23.291) | (17.463) | (11.613) | (3.835) | 20.481 | 45.581 | 69.689 | 94.708 | 120.701 |
| O5 | (44.914) | (25.271) | (15.983) | (10.228) | (6.204) | 13.344 | 26.633 | 49.673 | 71.978 | 93.198 |

Corrected owner cash:

| ID | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,597.710 | 1,866.459 | 2,197.190 | 2,518.962 | 2,930.630 | 3,202.122 | 3,450.896 | 3,668.667 | 3,827.152 | 3,922.956 |
| O2 | 1,447.695 | 1,598.373 | 1,748.681 | 1,881.766 | 2,043.434 | 2,131.407 | 2,216.271 | 2,290.867 | 2,353.871 | 2,404.886 |
| O3 | 1,192.686 | 1,239.458 | 1,279.425 | 1,270.447 | 1,309.919 | 1,322.629 | 1,336.185 | 1,338.025 | 1,340.809 | 1,338.077 |
| O4 | 1,296.268 | 1,160.411 | 1,049.100 | 931.648 | 829.409 | 784.067 | 739.879 | 700.417 | 658.130 | 612.841 |
| O5 | 1,168.541 | 932.303 | 932.940 | 1,020.847 | 1,146.096 | 1,233.475 | 1,339.110 | 1,424.438 | 1,445.703 | 1,465.982 |

Every one of the 50 operating-balance-sheet rows satisfies:

`ending invested capital = opening invested capital + capex − D&A + WC investment + other reinvestment`

with zero reproduced discrepancy at the script’s decimal precision.

### Corrected terminal calculations

| ID | Terminal revenue | Terminal WC balance | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Terminal RONIC | Explicit PV | Terminal PV | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $18,087.878 | $180.879 | $6.622 | $758.495 | $584.238 | $174.421 | $4,070.484 | 30.00% | $16,985.806 | $28,359.812 | **$166.84** |
| O2 | 13,068.930 | 196.034 | 7.177 | 570.470 | 446.957 | 133.436 | 2,496.349 | 25.00% | 12,088.850 | 17,392.519 | **109.35** |
| O3 | 10,548.512 | 158.228 | 5.793 | 778.753 | 626.318 | 186.983 | 1,386.623 | 12.00% | 8,046.645 | 9,660.860 | **66.67** |
| O4 | 7,420.126 | 37.101 | 1.358 | 456.035 | 420.293 | 125.476 | 634.990 | 9.56% | 5,836.203 | 4,424.091 | **39.68** |
| O5 | 9,603.325 | 144.050 | 5.274 | 414.217 | 323.457 | 96.566 | 1,522.500 | 22.00% | 7,317.302 | 10,607.540 | **67.46** |

### Fade and rate checks

Holding period-5 growth and ratios through period 10, with R1 corrected:

| ID | Central | Period-5 ratios held |
|---|---:|---:|
| O1 | $166.84 | $215.99 |
| O2 | 109.35 | 129.82 |
| O3 | 66.67 | 77.51 |
| O4 | 39.68 | 47.70 |
| O5 | 67.46 | 72.51 |

Corrected rate sensitivity:

| ID | `r − 100 bp` | `r = 9.56%` | `r + 100 bp` |
|---|---:|---:|---:|
| O1 | $203.63 | $166.84 | $141.01 |
| O2 | 132.08 | 109.35 | 93.34 |
| O3 | 79.44 | 66.67 | 57.65 |
| O4 | 45.73 | 39.68 | 35.36 |
| O5 | 81.29 | 67.46 | 57.73 |

## Outcome, moat and subsequent-event review

- **Outcome coverage and tails:** O1, O2 and O3 are separated by successful, acceptable or low-return acquisition/AI integration. O4 takes priority whenever ex-China competitive displacement becomes material. O5 applies only where ex-China economics remain consistent with O2. These conditions prevent overlapping tails. No separate default outcome is supported by the cash balance, facility, covenant compliance or maturity profile.
- **Probabilities:** 24% + 43% + 15% + 10% + 8% = **100.00000000% D**. Each rationale contains supporting and contrary primary evidence. No sourced post-weigh finding requires a probability change.
- **Export controls:** BIS formally extended the affiliates-rule suspension through January 10, 2027, effective November 9, 2026. This information was already incorporated into O5. [BIS, 91 FR 70789, “Summary” and “Dates”](https://public-inspection.federalregister.gov/2026-22793.pdf)
- **Moats:** No moat is newly added. Customer-specific workflow switching costs remain the strongest current barrier, but multi-vendor purchasing and interoperability constrain it. Design-specific IP remains time-boxed. Patents remain time-boxed/event-dependent and do not support terminal returns. Complete-portfolio efficient scale remains a whole-company barrier, but not sufficient evidence for a particular terminal RONIC.
- **SBC, shares and excess assets:** SBC remains expensed with no addback; the constant 275.909 million share count follows policy; excess assets are added once; investment income is excluded. No error reproduced.
- **Debt and interest:** Filed coupons, maturities, facility spreads and covenant compliance support the modeled refinancing path as a reasonable judgment. No arithmetic error was reproduced.
- **Post-valuation disclosures:** The valuation date is the current date. Cadence’s official news and EDGAR records contained no filing or announcement after November 15, 2026 at the 10:16 Central retrieval cutoff. The latest financial filing remained the October 28 Form 10-Q; the latest listed company release before valuation was dated November 9. This is an inference from the [Cadence investor-news record](https://investor.cadence.com/news/) and [SEC filing index for the September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/813672/0000813672-26-000121-index.htm).

## Sources and calculation record

Sources were retrieved **November 15, 2026 at 10:16 Central Time**.

- **SEC / Cadence, Form 10-Q for September 30, 2026:** balance sheet; income and cash-flow statements; Notes 2, 3, 5–8, 11 and 14; MD&A; risk factors.
- **SEC / Cadence, 2025 Form 10-K:** Items 1, 1A, 7 and 8; financial statements; product arrangements; competition and installed-base risks.
- **Cadence Q3 2026 CFO Commentary:** pp. 1–5 and 9–10, guidance, quarterly comparators and normalization.
- **U.S. Treasury:** November 13, 2026 row, 10-year par yield.
- **Damodaran/NYU Stern:** November 1, 2026 TTM adjusted-payout ERP.
- **European Commission:** *Buying Ansys*, pp. 9–10.
- **BIS:** 91 FR 70789, effective-date extension through January 10, 2027.
- **Cadence announcements:** Q3 results and Maestro availability.

All material arithmetic used PowerShell `[decimal]`, beginning with the known check `(1 + 2) / 3 = 1.000000000000`. The reproducible calculation is [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261115T151639Z-5851/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Working-capital ratios were charged as annual expenses and accumulated as balances, causing period-10 WC/revenue of 5.86%–13.25% and a non-stationary terminal balance. Correct WC investment is the change in a target WC balance; terminal other reinvestment was re-solved to preserve stated RONIC. | Confirmed | Yes | O1 **+$1.50**; O2 **+$1.87**; O3 **+$1.71**; O4 **+$0.67**; O5 **+$1.01**; weighted **+$1.57**, all exact to the cent. |
| R2 | Assumption | Weigh-stage descriptions said persistent net borrowing was zero, but policy and the absence of outcome-specific lender evidence require `L = 29.8544%` of net investment. The numerical model already used L. | Confirmed | Yes | O1–O5 **+$0.00**; weighted **+$0.00 exact**. Operating-path text only. |
| R3 | Assumption | Exact terminal RONICs of 30%, 25% and 22% are not established by disclosed marginal returns. Switching costs and complete-portfolio scale support possible excess returns, while interoperability, specialized rivals and open-source/customer substitutes are contrary evidence. | Unresolved | No | Cannot be computed: Cadence provides no marginal category return or moat-attribution data from which to derive a replacement RONIC. |
| R4 | Assumption | O1 period-1 revenue is 10.29% above the latest-quarter annualized run rate, but Cadence discloses no paid-agent ARR, price, seat count or contract value with which to size the increase. | Unresolved | No | Cannot be computed for O1 or the weighted value without inventing a substitute revenue assumption. |

## Workings

The independent control recomputation reproduced every original modeled value before R1. The recomputed column below is the corrected result after applying R1.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Agentic platform | $165.34 | **$166.84** |
| O2 — Renewal engine | 107.48 | **109.35** |
| O3 — Acquisition treadmill | 64.96 | **66.67** |
| O4 — Open workflow shift | 39.01 | **39.68** |
| O5 — China decoupling | 66.45 | **67.46** |
| Probability-weighted | 104.86 | **106.43** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 24% → 24% | $165.34 → **$166.84** |
| R1 | O2 | 43% → 43% | $107.48 → **$109.35** |
| R1 | O3 | 15% → 15% | $64.96 → **$66.67** |
| R1 | O4 | 10% → 10% | $39.01 → **$39.68** |
| R1 | O5 | 8% → 8% | $66.45 → **$67.46** |
| R2 | O1–O5 | Unchanged | No numerical change; model already used L |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agentic platform | 24% | **$166.84** |
| O2 | Renewal engine | 43% | **$109.35** |
| O3 | Acquisition treadmill | 15% | **$66.67** |
| O4 | Open workflow shift | 10% | **$39.68** |
| O5 | China decoupling | 8% | **$67.46** |
|  | **Probability-weighted scenario value** | **100%** | **$106.43** |