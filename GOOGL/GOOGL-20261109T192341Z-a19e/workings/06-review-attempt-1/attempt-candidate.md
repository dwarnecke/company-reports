# Review conclusion

The final audit produced two fixes:

1. The recorded Treasury source now contains a November 9, 2026 observation of 4.88%, replacing the November 6 observation of 4.86%. The required hurdle rate is therefore **9.29%**, not 9.27%. Recomputing every outcome reduces the probability-weighted value from $220.89 to **$220.04 per share**.
2. Compare finding C7 incorrectly said Anthropic’s commitments were already subsumed in Alphabet’s backlog. Their overlap is undisclosed. The commitments remain an outcome condition with no numerical addition because no non-overlapping amount can be established.

All six outcomes were recomputed from their drivers. Every operating balance sheet has a zero residual, probabilities sum to exactly 1.000, and the final JSON parses and matches the outcome table.

`F` means sourced fact, `D` a derived amount, and `J` a judgment. Sources were re-opened November 9, 2026, approximately 15:00–15:03 CST.

## Constants and touched baseline

`r = 9.29% D = 4.88% F Treasury 10-year nominal par yield on November 9, 2026 + 4.41% F Damodaran trailing-12-month adjusted-payout implied ERP on November 1, 2026; valuation date = November 9, 2026; diluted shares = 12,460.458 million; excess assets = $291.242 billion D; NCI claim = $6.900 billion F/J; L = 28.289059% D = $126.118 billion debt / $445.819 billion operating invested capital.`

The Treasury’s November 9 row reports 4.88% in the 10-year column of its [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Damodaran reports a 4.41% adjusted-payout implied ERP as of November 1 on his [Equity Risk Premiums page](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm). Decimal arithmetic gives `0.0488 + 0.0441 = 0.0929`.

| Baseline item | Before Refute | Final |
|---|---:|---:|
| Operating invested capital | $441.933B | $445.819B |
| Broker investment-settlement payable excluded from operations | $0 | $3.886B |
| Debt | $126.118B | $126.118B |
| Debt share `L` | 28.537810% | 28.289059% |
| Excess assets | $295.128B | $291.242B |
| NCI deducted from equity value | $0 | $6.900B |
| Discount rate | 9.27% | **9.29%** |

The TTM operating baseline and all operating drivers are unchanged.

For each period:

\[
\text{Owner cash}=\text{NI common}+\text{D\&A}-\text{capex}-\Delta WC-\text{other reinvestment}+\text{net borrowing}
\]

\[
\text{Net borrowing}=L(\text{capex}-\text{D\&A}+\Delta WC+\text{other reinvestment})
\]

\[
PV_t=\frac{\text{Owner cash}_t}{(1.0929)^t},\qquad
TV_{10}=\frac{\text{Owner cash}_{11}}{0.0929-g}
\]

\[
\text{Equity value}=\sum PV_{1:10}+PV(TV)+291.242-6.900
\]

Terminal growth is 3.5% for O1/O2, 3.0% for O3/O5 and 2.0% for O4. O6 has no terminal value.

## Recomputed values

| Outcome | Refute/Compare value at 9.27% | Review value at 9.29% | Exact effect |
|---|---:|---:|---:|
| O1 AI Expansion | $371.174947 | **$369.706316** | $(1.468631) |
| O2 Cloud Transition | 208.573923 | **207.785176** | (0.788747) |
| O3 Costly Defense | 86.185601 | **85.909289** | (0.276312) |
| O4 Dual Erosion | 14.089907 | **14.069411** | (0.020496) |
| O5 Forced Separation | 168.500659 | **167.902177** | (0.598482) |
| O6 Financial Distress | 0.000000 | **0.000000** | 0.000000 |
| **Probability-weighted** | **$220.886489** | **$220.041190** | **$(0.845299)** |

## Changed schedules

USD billions. Because the corrected rate changes every discounted receipt, all schedules are reprinted. Operating amounts are unchanged; present values use 9.29%.

### O1 — AI Expansion

| Period end | Revenue | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 (2027-11-09) | 611.149 | 148.394 | 42.780 | 213.902 | 15.279 | 3.056 | 53.595 | 12.533 | 11.468 |
| P2 (2028-11-09) | 731.391 | 177.449 | 62.168 | 241.359 | 14.628 | 3.657 | 55.864 | 35.838 | 30.004 |
| P3 (2029-11-09) | 869.090 | 214.055 | 91.254 | 269.418 | 13.036 | 4.345 | 55.318 | 73.828 | 56.556 |
| P4 (2030-11-09) | 1,016.070 | 258.703 | 127.009 | 294.660 | 12.193 | 5.080 | 52.313 | 126.092 | 88.382 |
| P5 (2031-11-09) | 1,167.431 | 306.718 | 163.440 | 315.206 | 11.674 | 5.837 | 47.887 | 185.327 | 118.860 |
| P6 (2032-11-09) | 1,318.898 | 352.306 | 197.835 | 329.724 | 10.551 | 6.594 | 42.161 | 245.431 | 144.028 |
| P7 (2033-11-09) | 1,474.142 | 399.918 | 228.492 | 339.053 | 10.319 | 7.371 | 36.281 | 307.949 | 165.354 |
| P8 (2034-11-09) | 1,628.969 | 436.309 | 252.490 | 342.084 | 9.774 | 8.145 | 30.414 | 359.211 | 176.484 |
| P9 (2035-11-09) | 1,795.150 | 473.017 | 269.273 | 350.054 | 8.976 | 8.976 | 27.931 | 402.214 | 180.815 |
| P10 (2036-11-09) | 1,898.170 | 492.980 | 275.235 | 341.671 | 9.491 | 9.491 | 24.164 | 431.726 | 177.584 |

### O2 — Cloud Transition

| Period end | Revenue | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 (2027-11-09) | 575.726 | 133.499 | 40.301 | 201.504 | 17.272 | 2.879 | 51.303 | 3.448 | 3.155 |
| P2 (2028-11-09) | 651.122 | 140.662 | 55.345 | 214.870 | 16.278 | 3.256 | 50.654 | 12.258 | 10.262 |
| P3 (2029-11-09) | 721.522 | 145.736 | 75.760 | 216.456 | 14.430 | 3.608 | 44.905 | 31.905 | 24.441 |
| P4 (2030-11-09) | 785.637 | 154.254 | 98.205 | 212.122 | 11.785 | 3.928 | 36.671 | 61.295 | 42.964 |
| P5 (2031-11-09) | 854.738 | 168.636 | 119.663 | 205.137 | 10.257 | 4.274 | 28.290 | 96.922 | 62.161 |
| P6 (2032-11-09) | 933.634 | 188.159 | 140.045 | 205.400 | 9.336 | 4.668 | 22.450 | 131.250 | 77.022 |
| P7 (2033-11-09) | 1,021.246 | 211.733 | 158.293 | 204.249 | 9.191 | 5.106 | 17.045 | 168.524 | 90.490 |
| P8 (2034-11-09) | 1,116.607 | 232.850 | 173.074 | 212.155 | 8.933 | 5.583 | 15.162 | 194.415 | 95.518 |
| P9 (2035-11-09) | 1,227.994 | 255.434 | 184.199 | 221.039 | 8.596 | 6.140 | 14.590 | 218.449 | 98.203 |
| P10 (2036-11-09) | 1,292.004 | 266.157 | 187.341 | 219.641 | 9.044 | 6.460 | 13.523 | 231.876 | 95.379 |

### O3 — Costly Defense

| Period end | Revenue | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 (2027-11-09) | 590.999 | 130.725 | 41.370 | 224.579 | 14.775 | 2.955 | 56.844 | -13.371 | -12.234 |
| P2 (2028-11-09) | 672.551 | 137.432 | 60.530 | 255.569 | 16.814 | 3.363 | 60.883 | -16.902 | -14.151 |
| P3 (2029-11-09) | 751.567 | 144.249 | 82.672 | 278.080 | 15.031 | 3.758 | 60.594 | -9.353 | -7.165 |
| P4 (2030-11-09) | 821.836 | 149.992 | 106.839 | 295.861 | 12.328 | 4.109 | 58.122 | 2.656 | 1.862 |
| P5 (2031-11-09) | 882.656 | 153.733 | 127.985 | 300.103 | 10.592 | 4.413 | 52.935 | 19.545 | 12.535 |
| P6 (2032-11-09) | 936.270 | 153.293 | 145.122 | 299.606 | 9.363 | 4.681 | 47.675 | 32.439 | 19.037 |
| P7 (2033-11-09) | 983.960 | 153.821 | 157.434 | 275.509 | 7.872 | 4.920 | 37.021 | 59.975 | 32.204 |
| P8 (2034-11-09) | 1,027.519 | 153.667 | 164.403 | 246.605 | 7.193 | 5.138 | 26.742 | 85.877 | 42.193 |
| P9 (2035-11-09) | 1,066.066 | 152.526 | 165.240 | 239.865 | 6.396 | 5.330 | 24.428 | 90.603 | 40.730 |
| P10 (2036-11-09) | 1,098.783 | 150.046 | 164.817 | 230.744 | 6.593 | 5.494 | 22.069 | 94.101 | 38.707 |

### O4 — Dual Erosion

| Period end | Revenue | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 (2027-11-09) | 542.047 | 92.681 | 37.943 | 189.716 | 10.841 | 1.626 | 46.462 | -25.097 | -22.964 |
| P2 (2028-11-09) | 552.242 | 65.710 | 49.702 | 187.762 | 5.522 | 1.657 | 41.087 | -38.442 | -32.185 |
| P3 (2029-11-09) | 539.065 | 37.769 | 59.297 | 177.892 | 0.000 | 1.617 | 34.007 | -48.436 | -37.105 |
| P4 (2030-11-09) | 506.024 | 17.771 | 65.783 | 161.928 | -2.530 | 1.518 | 26.912 | -50.449 | -35.362 |
| P5 (2031-11-09) | 475.901 | 2.586 | 66.626 | 142.770 | -2.380 | 1.428 | 21.271 | -51.335 | -32.924 |
| P6 (2032-11-09) | 456.276 | 3.222 | 66.160 | 127.757 | 0.000 | 1.369 | 17.813 | -41.932 | -24.607 |
| P7 (2033-11-09) | 447.423 | 8.041 | 64.876 | 107.381 | 1.342 | 1.342 | 12.784 | -24.365 | -13.083 |
| P8 (2034-11-09) | 446.727 | 14.835 | 62.542 | 84.878 | 1.787 | 1.340 | 7.203 | -3.425 | -1.683 |
| P9 (2035-11-09) | 450.789 | 20.567 | 58.603 | 76.634 | 2.254 | 1.352 | 6.121 | 5.050 | 2.270 |
| P10 (2036-11-09) | 456.477 | 26.740 | 54.777 | 68.472 | 2.282 | 1.369 | 4.907 | 14.301 | 5.883 |

### O5 — Forced Separation

| Period end | Revenue | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 (2027-11-09) | 600.152 | 134.528 | 42.011 | 210.053 | 15.004 | 3.001 | 52.631 | 1.111 | 1.017 |
| P2 (2028-11-09) | 692.143 | 148.005 | 62.293 | 235.329 | 17.304 | 3.461 | 54.824 | 9.030 | 7.560 |
| P3 (2029-11-09) | 775.089 | 122.184 | 85.260 | 248.029 | 15.502 | 3.875 | 51.527 | -8.435 | -6.462 |
| P4 (2030-11-09) | 851.731 | 134.753 | 110.725 | 255.519 | 12.776 | 4.259 | 45.780 | 18.704 | 13.110 |
| P5 (2031-11-09) | 924.909 | 159.484 | 134.112 | 249.725 | 11.099 | 4.625 | 37.154 | 65.301 | 41.881 |
| P6 (2032-11-09) | 996.361 | 185.103 | 149.454 | 239.127 | 9.964 | 4.982 | 29.595 | 110.081 | 64.600 |
| P7 (2033-11-09) | 1,065.980 | 209.505 | 159.897 | 234.516 | 9.594 | 5.330 | 25.331 | 145.294 | 78.016 |
| P8 (2034-11-09) | 1,129.165 | 224.954 | 163.729 | 225.833 | 9.033 | 5.646 | 21.721 | 169.892 | 83.470 |
| P9 (2035-11-09) | 1,191.301 | 235.036 | 166.782 | 220.391 | 8.339 | 5.957 | 19.209 | 186.342 | 83.770 |
| P10 (2036-11-09) | 1,250.150 | 243.832 | 168.770 | 212.525 | 8.751 | 6.251 | 16.622 | 201.697 | 82.965 |

### O6 — Financial Distress

| Period end | Revenue | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 (2027-11-09) | 380.000 | -35.000 | 35.000 | 150.000 | 15.000 | 5.000 | 38.190 | -131.810 | -120.606 |
| P2 (2028-11-09) | 250.000 | -70.000 | 32.000 | 90.000 | -10.000 | 3.000 | 14.427 | -106.573 | -89.225 |
| P3 (2029-11-09) | 150.000 | -110.000 | 25.000 | 40.000 | -20.000 | 1.000 | -1.132 | -107.132 | -82.068 |

O6’s unfloored equity value is **−$291.899 billion D**. The common-equity floor therefore remains $0.

## Terminal and valuation reconciliation

USD billions except per-share value.

| ID | P11 revenue | P11 NI | P11 D&A | P11 capex | P11 WC | P11 other | P11 borrowing | P11 owner cash | Terminal value | PV terminal | PV P1–P10 | Excess assets | NCI | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,964.606 | 510.009 | 284.868 | 353.629 | 9.823 | 9.823 | 25.010 | 446.612 | 7,713.498 | 3,172.832 | 1,149.536 | 291.242 | (6.900) | 4,606.710 | **$369.706316** |
| O2 | 1,337.224 | 275.501 | 193.897 | 227.328 | 9.361 | 6.686 | 13.997 | 240.020 | 4,145.428 | 1,705.160 | 599.597 | 291.242 | (6.900) | 2,589.098 | **207.785176** |
| O3 | 1,131.747 | 154.329 | 169.762 | 237.667 | 6.790 | 5.659 | 22.731 | 96.706 | 1,537.457 | 632.410 | 153.717 | 291.242 | (6.900) | 1,070.469 | **85.909289** |
| O4 | 465.607 | 27.350 | 55.873 | 69.841 | 2.328 | 1.397 | 5.005 | 14.662 | 201.121 | 82.728 | (191.759) | 291.242 | (6.900) | 175.311 | **14.069411** |
| O5 | 1,287.654 | 251.040 | 173.833 | 218.901 | 9.014 | 6.438 | 17.120 | 207.641 | 3,301.128 | 1,357.870 | 449.926 | 291.242 | (6.900) | 2,092.138 | **167.902177** |

## Applied-finding source check

- **R1 and R3 confirmed.** Alphabet’s Q3 2026 Form 10-Q reports a $3.886 billion broker payable separately from operating liabilities and $6.9 billion of total NCI, including $825 million redeemable NCI, in Note 7, “Accrued Expenses and Other Current Liabilities” and “Noncontrolling Interests,” p. 28. The balance corrections and per-share effects reproduce. [Alphabet Q3 2026 Form 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

- **R2 confirmed.** Recomputing the zero-borrowing path with no model-generated debt reproduces the prior correction: before the balance claims, the weighted sensitivity changes from $189.829948 to $201.611626, an exact $11.781677 increase. It does not affect the primary outcome values.

- **R5 confirmed.** The U.S. remedy requires access to specified search-index and user-interaction data and search syndication. The EU measures cover anonymized ranking, query, click and view data, although not Google’s algorithms or all underlying data. Search data therefore remains outcome-dependent rather than unconditionally structural. [U.S. Department of Justice, remedy provisions](https://www.justice.gov/opa/pr/department-justice-wins-significant-remedies-against-google); [European Commission, final Search data-sharing measures](https://digital-markets-act.ec.europa.eu/businesses-portal/data-access/alphabet-specification-proceedings-sharing-google-search-data_en).

- **C6 confirmed.** Google Cloud and OpenAI both state that OpenAI models are being distributed through Model Garden and the Google Cloud Marketplace, with committed Cloud spend usable for purchases. Neither discloses usage or margin. The topic mapping remains valid with no numerical effect. [Google Cloud, product and availability sections](https://cloud.google.com/blog/products/ai-machine-learning/google-cloud-brings-openai-models-to-customers); [OpenAI, partnership and marketplace sections](https://openai.com/index/openai-models-google-cloud/).

- **C7 partly corrected.** Anthropic’s S-1/A reports at least $121.3 billion of Google hosting spend through July 2033, regardless of usage, and estimates another $125–$150 billion of TPU-related payments. It also reports the Google financing arrangement. The filing does not establish how much Alphabet includes in its disclosed Cloud backlog. Consequently, the commitments condition O1–O4, but no isolated amount can be added to revenue. [Anthropic Form S-1/A, “Infrastructure Service Arrangements,” p. 175, and “Google 2026 NPA,” pp. 171–172](https://www.sec.gov/Archives/edgar/data/2130357/000162828026068676/anthropicpbc-sx1ax1.htm).

The previously recorded R4 successor-aggregation limitation, R6 GFiber omission and R7 knife-edge Cloud test remain unapplied. They are not new Review findings and are not duplicated in the Review ledger.

## Partition and JSON checks

The rate correction changes no operating test or probability. The partition remains:

1. O6 applies first upon bankruptcy, equivalent insolvency, uncured material payment failure, coercive exchange, receivership, liquidation or unavailable required financing.
2. O5 applies next upon a binding separation of Search/Ads, Chrome/Android, YouTube or Google Cloud from the GOOGL-owned group.
3. Every remaining future enters exactly one binary operating cell:

| Search test | Capital test | Outcome |
|---|---|---|
| Retained | Productive | O1 |
| Eroded | Productive | O2 |
| Retained | Unproductive | O3 |
| Eroded | Unproductive | O4 |

Search retention requires nonnegative CPI-deflated P8–P10 Search-advertising CAGR and at least a 30% average Services operating margin. Productive capital requires at least 10% real Cloud CAGR, 20% Cloud margin, 12% owner-cash margin and net borrowing no greater than 2% of revenue. Missing comparable evidence fails the relevant positive test. Cross-cutting shocks enter through the override or operating result they produce.

Thus every pair remains exclusive and the set remains exhaustive. O5 can resemble an O1–O4 operating path without overlap because the separation override is tested first.

The final JSON check produced:

- six objects and six unique IDs;
- numeric probabilities and fair values;
- probability sum `1.000`;
- exact table/JSON match;
- cent-valued weighted calculation:

\[
0.42(369.71)+0.18(207.79)+0.25(85.91)+0.12(14.07)+0.025(167.90)+0.005(0)=220.0438
\]

This rounds to $220.04, the same cent result as the full-precision weighted value of $220.041190.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | O1 | 42.0% → 42.0% | $371.17 → **$369.71** |
| V1 | O2 | 18.0% → 18.0% | $208.57 → **$207.79** |
| V1 | O3 | 25.0% → 25.0% | $86.19 → **$85.91** |
| V1 | O4 | 12.0% → 12.0% | $14.09 → **$14.07** |
| V1 | O5 | 2.5% → 2.5% | $168.50 → **$167.90** |
| V1 | O6 | 0.5% → 0.5% | $0.00 → **$0.00** |
| V1 | Weighted | 100.0% → 100.0% | $220.89 → **$220.04** |
| V2 | O1–O4 | Unchanged | Values unchanged; Anthropic/backlog overlap changed from asserted subsumption to unknown |
  
## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Expansion | 42.0% | **$369.71** |
| O2 | Cloud Transition | 18.0% | **$207.79** |
| O3 | Costly Defense | 25.0% | **$85.91** |
| O4 | Dual Erosion | 12.0% | **$14.07** |
| O5 | Forced Separation | 2.5% | **$167.90** |
| O6 | Financial Distress | 0.5% | **$0.00** |

**Weighted fair value: $220.04**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The final rate used Treasury’s November 6 yield even though the already-recorded Treasury source now contains a November 9 valuation-date observation. Replace 4.86% with 4.88%; with the unchanged 4.41% ERP, `r` changes from 9.27% to 9.29%. All schedules and terminal values were recomputed. | Confirmed | Yes | Exact D: O1 −$1.47; O2 −$0.79; O3 −$0.28; O4 −$0.02; O5 −$0.60; O6 $0.00; weighted −$0.85. |
| V2 | Assumption | C7 correctly identified Anthropic’s Google commitments but incorrectly asserted they were already subsumed in Alphabet’s backlog. Primary evidence does not disclose the overlap. Correct the rationale to unknown overlap and retain no numerical addition until a non-overlapping amount and economics can be established. | Confirmed | Yes—wording and evidentiary basis only | O1–O6 and weighted value: $0.00 D. |

```json
[
  {
    "id": "O1",
    "name": "AI Expansion",
    "description": "Search and advertising remain durable while Cloud and TPU scale with productive AI investment and improving owner-cash margins.",
    "probability": 0.42,
    "fair_value": 369.71
  },
  {
    "id": "O2",
    "name": "Cloud Transition",
    "description": "Search economics erode, but Cloud, Workspace, security and TPU become the principal productive growth and owner-cash engines.",
    "probability": 0.18,
    "fair_value": 207.79
  },
  {
    "id": "O3",
    "name": "Costly Defense",
    "description": "Search remains durable, but hardware-heavy or overbuilt AI infrastructure earns inadequate returns and suppresses owner cash.",
    "probability": 0.25,
    "fair_value": 85.91
  },
  {
    "id": "O4",
    "name": "Dual Erosion",
    "description": "Search and advertising erode while Cloud capacity also earns poor returns, forcing retrenchment and weak owner cash.",
    "probability": 0.12,
    "fair_value": 14.07
  },
  {
    "id": "O5",
    "name": "Forced Separation",
    "description": "A binding remedy separates a core business, creating transaction costs, duplicated overhead and successor securities for common holders.",
    "probability": 0.025,
    "fair_value": 167.90
  },
  {
    "id": "O6",
    "name": "Financial Distress",
    "description": "A severe operating, legal, cyber or financing shock causes default, restructuring or liquidation with zero modeled common recovery.",
    "probability": 0.005,
    "fair_value": 0.00
  }
]
```