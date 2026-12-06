# BBW final review

No further correction is required. The independent rebuild reproduces every refute-stage outcome value exactly, the applied findings remain supported by their primary sources, the partition remains exhaustive and mutually exclusive, and the final JSON passes all validation checks.

Constants: valuation date November 9, 2026; `r = 9.29% = 4.88% Treasury + 4.41% ERP`; diluted shares `12.330489m`; excess assets `$0`; debt/invested-capital share `L = 0%`. Financial schedules are USD millions except per-share values.

The reproducible calculation is [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/BBW/BBW-20261109T213921Z-ac9d/workings/06-review-final.ps1).

## Applied-findings review

### R1: segment baseline

The filing figures support the refute-stage correction:

| Segment | FY2025 | Current H1 | Prior H1 | Correct TTM |
|---|---:|---:|---:|---:|
| DTC | 485.956 | 220.010 | 234.224 | 471.742 |
| Commercial | 38.750 | 19.034 | 16.251 | 41.533 |
| Franchise | 5.126 | 1.517 | 2.167 | 4.476 |
| Total | 529.832 | 240.561 | 252.642 | 517.751 |

The figures are sourced facts; the TTM amounts are derived as fiscal year plus current H1 less prior H1. The prior model had transcribed prior-H1 commercial and franchise revenue as `$16.260m/$2.158m` rather than `$16.251m/$2.167m`. [Build-A-Bear FY2025 Form 10-K, consolidated revenue and Note 15, pp. 45 and 64–65](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm); [Q2 FY2026 Form 10-Q, statement of operations and Note 11, pp. 5 and 14–15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm). Sources re-opened November 9, 2026, CST.

### R2: hurdle rate

Treasury’s valuation-date row gives a nominal ten-year par yield of `4.88%`, not the November 6 observation of `4.86%`. Damodaran’s November 1 trailing-twelve-month adjusted-payout ERP remains `4.41%`. Therefore:

`r = 0.0488 + 0.0441 = 0.0929`

[U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 9, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Aswath Damodaran, “Equity Risk Premiums,” November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Sources re-opened November 9, 2026, CST.

### Reproduced change effects

| Outcome | Original model | After R1 | After R2/final | R1 effect | R2 effect |
|---|---:|---:|---:|---:|---:|
| O1 | 43.025622 | 43.025904 | 42.922526 | +0.000281 | −0.103378 |
| O2 | 28.176859 | 28.176895 | 28.115914 | +0.000036 | −0.060980 |
| O3 | 24.041932 | 24.042223 | 23.987335 | +0.000291 | −0.054888 |
| O4 | 8.147045 | 8.147030 | 8.140079 | −0.000014 | −0.006951 |
| O5 | 0.000000 | 0.000000 | 0.000000 | 0.000000 | 0.000000 |
| Weighted | 24.207724 | 24.207830 | 24.155842 | +0.000106 | −0.051987 |

Every affected outcome appears under both R1 and R2 in the refute-stage change log. The compare stage adopted no discrepancy, so it made no further schedule, probability, or valuation change.

## Recomputed changed schedules

All five schedules are reprinted because R1 changed the starting segment allocation and R2 changed discounting, including the present value of O5’s pre-event losses. Owner cash equals net income plus D&A less capex, working-capital investment and other reinvestment; net borrowing is zero.

### O1 — Brand platform

| End date | Revenue | Net income | D&A | Capex | WC investment | Other | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 534.021 | 45.392 | 16.555 | 26.701 | 5.340 | 0.534 | 29.371 | 26.875 |
| 2028-11-09 | 579.266 | 53.292 | 17.378 | 29.543 | 6.951 | 0.579 | 33.597 | 28.128 |
| 2029-11-09 | 634.463 | 60.908 | 18.399 | 31.723 | 8.248 | 0.634 | 38.702 | 29.648 |
| 2030-11-09 | 691.980 | 67.814 | 20.067 | 30.447 | 9.688 | 0.692 | 47.055 | 32.982 |
| 2031-11-09 | 745.769 | 74.577 | 20.882 | 28.339 | 11.187 | 0.746 | 55.187 | 35.394 |
| 2032-11-09 | 791.249 | 71.212 | 22.155 | 28.485 | 9.495 | 0.791 | 54.596 | 32.039 |
| 2033-11-09 | 830.930 | 66.474 | 22.435 | 28.252 | 8.309 | 0.831 | 51.518 | 27.663 |
| 2034-11-09 | 865.550 | 60.589 | 23.370 | 27.698 | 6.924 | 0.866 | 48.471 | 23.814 |
| 2035-11-09 | 900.535 | 58.535 | 23.414 | 27.917 | 5.403 | 0.901 | 47.728 | 21.456 |
| 2036-11-09 | 937.025 | 56.222 | 24.363 | 28.111 | 9.370 | 0.937 | 42.166 | 17.344 |

Terminal revenue is `$955.766m`; terminal net income `$57.346m`; reinvestment `$12.346m`; owner cash `$45.000m`; terminal value `$617.287m`; discounted terminal value `$253.912m`; explicit-period PV `$275.344m`; equity value `$529.256m`; per-share value `$42.922526`.

### O2 — Store engine

| End date | Revenue | Net income | D&A | Capex | WC investment | Other | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 520.949 | 41.676 | 16.149 | 25.006 | 5.209 | 0.521 | 27.089 | 24.787 |
| 2028-11-09 | 541.525 | 44.947 | 16.787 | 25.452 | 4.874 | 0.542 | 30.867 | 25.842 |
| 2029-11-09 | 561.525 | 47.730 | 16.846 | 25.269 | 5.054 | 0.562 | 33.691 | 25.809 |
| 2030-11-09 | 580.770 | 49.946 | 17.423 | 24.392 | 4.646 | 0.581 | 37.750 | 26.460 |
| 2031-11-09 | 597.482 | 50.786 | 17.327 | 23.899 | 4.780 | 0.597 | 38.836 | 24.908 |
| 2032-11-09 | 605.933 | 48.475 | 17.572 | 23.631 | 4.847 | 0.606 | 36.962 | 21.691 |
| 2033-11-09 | 613.963 | 44.205 | 17.191 | 23.331 | 4.298 | 0.614 | 33.154 | 17.802 |
| 2034-11-09 | 622.089 | 39.192 | 17.418 | 23.017 | 4.355 | 0.622 | 28.616 | 14.059 |
| 2035-11-09 | 629.693 | 34.633 | 17.002 | 22.669 | 3.778 | 0.630 | 24.558 | 11.040 |
| 2036-11-09 | 642.287 | 32.114 | 17.342 | 22.480 | 3.854 | 0.642 | 22.480 | 9.247 |

Terminal revenue is `$655.133m`; terminal net income `$32.757m`; reinvestment `$7.052m`; owner cash `$25.705m`; terminal value `$352.601m`; discounted terminal value `$145.037m`; explicit-period PV `$201.646m`; equity value `$346.683m`; per-share value `$28.115914`.

### O3 — External pivot

| End date | Revenue | Net income | D&A | Capex | WC investment | Other | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 508.465 | 35.593 | 15.762 | 20.339 | 7.627 | 0.508 | 22.881 | 20.936 |
| 2028-11-09 | 515.539 | 36.603 | 15.466 | 19.590 | 8.249 | 0.516 | 23.715 | 19.854 |
| 2029-11-09 | 529.147 | 38.099 | 15.345 | 17.991 | 9.525 | 0.529 | 25.399 | 19.457 |
| 2030-11-09 | 547.650 | 38.883 | 15.334 | 16.430 | 10.405 | 0.548 | 26.835 | 18.810 |
| 2031-11-09 | 567.477 | 39.723 | 15.322 | 15.322 | 10.215 | 0.567 | 28.941 | 18.562 |
| 2032-11-09 | 586.561 | 38.126 | 15.251 | 14.664 | 9.385 | 0.587 | 28.741 | 16.867 |
| 2033-11-09 | 605.821 | 36.349 | 15.146 | 14.540 | 8.481 | 0.606 | 27.868 | 14.964 |
| 2034-11-09 | 625.310 | 34.392 | 15.007 | 14.382 | 8.129 | 0.625 | 26.263 | 12.903 |
| 2035-11-09 | 643.284 | 32.164 | 14.796 | 14.152 | 7.719 | 0.643 | 24.445 | 10.989 |
| 2036-11-09 | 656.965 | 29.563 | 15.110 | 14.453 | 7.884 | 0.657 | 21.680 | 8.918 |

Terminal revenue is `$670.105m`; terminal net income `$30.155m`; reinvestment `$6.492m`; owner cash `$23.663m`; terminal value `$324.593m`; discounted terminal value `$133.517m`; explicit-period PV `$162.259m`; equity value `$295.776m`; per-share value `$23.987335`.

### O4 — Managed contraction

| End date | Revenue | Net income | D&A | Capex | WC investment | Other | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 486.481 | 19.459 | 15.567 | 12.162 | −7.297 | 2.432 | 27.729 | 25.372 |
| 2028-11-09 | 456.714 | 15.985 | 14.615 | 10.961 | −5.481 | 1.827 | 23.292 | 19.501 |
| 2029-11-09 | 433.010 | 12.990 | 13.423 | 9.959 | −4.330 | 1.299 | 19.485 | 14.927 |
| 2030-11-09 | 414.950 | 10.374 | 12.448 | 9.129 | −3.320 | 0.830 | 16.183 | 11.343 |
| 2031-11-09 | 401.816 | 8.036 | 11.653 | 8.438 | −2.009 | 0.402 | 12.858 | 8.247 |
| 2032-11-09 | 389.500 | 5.842 | 10.906 | 8.179 | −1.168 | 0.389 | 9.348 | 5.486 |
| 2033-11-09 | 381.495 | 3.815 | 10.300 | 8.393 | −0.763 | 0.381 | 6.104 | 3.278 |
| 2034-11-09 | 375.772 | 3.006 | 9.770 | 8.643 | −0.376 | 0.376 | 4.133 | 2.031 |
| 2035-11-09 | 372.184 | 2.233 | 9.305 | 8.932 | 0.000 | 0.372 | 2.233 | 1.004 |
| 2036-11-09 | 372.726 | 1.864 | 9.318 | 8.945 | 0.000 | 0.373 | 1.864 | 0.767 |

Terminal revenue is `$380.181m`; terminal net income `$1.901m`; reinvestment `$0.409m`; owner cash `$1.492m`; terminal value `$20.462m`; discounted terminal value `$8.417m`; explicit-period PV `$91.954m`; equity value `$100.371m`; per-share value `$8.140079`.

### O5 — Solvency break

| End date | Revenue | Net income | D&A | Capex | WC investment | Other | Owner cash | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 442.389 | −53.087 | 17.696 | 4.424 | −13.272 | 8.848 | −35.391 | −32.383 |
| 2028-11-09 | 289.623 | −72.406 | 14.481 | 1.448 | −23.170 | 8.689 | −44.892 | −37.584 |
| 2029-11-09 through 2036-11-09 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 | 0.000 |

Explicit-period and unfloored equity value are `−$69.967m`; terminal and common recovery are zero. The common-equity floor therefore produces a per-share value of `$0.00`.

## Mechanical and partition checks

- Every independent review value equals its refute-stage value without rounding difference.
- Owner-cash bridge residuals are zero in every outcome.
- Maximum operating-balance-sheet roll residual is `1×10⁻²⁶`, attributable to decimal representation.
- Probabilities total exactly `1.00`, within the required `1×10⁻⁹`.
- The ordered partition still tests O5 first; O1 and O3 require external share of at least 20% and are distinguished by O1’s additive-DTC and cash tests; O4 requires external share below 20% plus two contraction symptoms; O2 receives every other solvent future.
- The representative schedules classify as O1, O2, O3, O4 and O5 respectively. No pair overlaps, and the residual O2 rule covers every otherwise-unassigned solvent future.
- Exact unrounded weighted value is `$24.1558423461`, which rounds to `$24.16`.
- Weighting the displayed two-decimal values gives `$24.1576`, which also rounds to `$24.16`.
- The final JSON parses successfully; IDs are unique; probabilities and fair values are numeric; its probability sum is `1.00`; and it matches the displayed table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Brand platform | 15% | $42.92 |
| O2 | Store engine | 41% | $28.12 |
| O3 | External pivot | 18% | $23.99 |
| O4 | Managed contraction | 23% | $8.14 |
| O5 | Solvency break | 3% | $0.00 |

**Weighted fair value: $24.16**

**Ledger:** No rows. The review found no additional error requiring correction and no larger unsupported problem that must remain unapplied.

```json
[
  {
    "id": "O1",
    "name": "Brand platform",
    "description": "DTC remains at least as large in real terms while external channels become additive and reach at least 20% of revenue with positive cash generation.",
    "probability": 0.15,
    "fair_value": 42.92
  },
  {
    "id": "O2",
    "name": "Store engine",
    "description": "Corporate and partner formats remain the main engine, external revenue stays below 20%, and the solvent business avoids the material-contraction test.",
    "probability": 0.41,
    "fair_value": 28.12
  },
  {
    "id": "O3",
    "name": "External pivot",
    "description": "External channels reach at least 20% of revenue but DTC or cash generation fails the additive platform tests.",
    "probability": 0.18,
    "fair_value": 23.99
  },
  {
    "id": "O4",
    "name": "Managed contraction",
    "description": "External revenue remains below 20% while at least two persistent contraction symptoms reduce the business to a smaller solvent base.",
    "probability": 0.23,
    "fair_value": 8.14
  },
  {
    "id": "O5",
    "name": "Solvency break",
    "description": "A demand, operational, or liability shock causes payment failure, restructuring, or liquidation and leaves common equity with zero recovery.",
    "probability": 0.03,
    "fair_value": 0.00
  }
]
```