# Review — Nicolet Bankshares, Inc. (NYSE: NIC)

No Review-stage correction is required. An independent decimal recomputation reproduced every Refute-changed outcome within `$0.000001` per share. Compare adopted no valuation changes.

The exact probability-weighted value is `$100.914152`; using the outcome table’s values rounded to cents gives `$100.914100`. Both round to **$100.91 per share**.

Valuation date: **November 11, 2026**. Amounts are USD millions except per-share figures. `S` denotes a sourced fact, `D` a derived amount and `J` a judgment.

## Constants and baseline touch

| Input | Value | Classification and basis |
|---|---:|---|
| Equity hurdle, `r` | 9.3900% | `4.9800%` Treasury 10-year par yield dated November 10, 2026 plus `4.4100%` November 2026 Damodaran implied ERP, without intermediate rounding. `S/D` |
| Diluted shares | 21.397055 | 20.789055 cover-page shares plus 0.608000 dilutive awards. `S/D` |
| Excess assets | 199.235 | Research-stage operating-cash judgment, retained unchanged. `J` |
| Opening debt | 92.750 | September 30, 2026 balance sheet. `S` |
| Opening invested capital | 2,127.755 | `2,234.240 equity + 92.750 debt − 199.235 excess assets`. `D` |
| Debt share, `L` | 4.3591% | `92.750 / 2,127.755`. `D` |
| Corrected opening earning assets | 13,198.072 | Recomputed below. `D/J` |

The R1 baseline correction reproduces as:

\[
13{,}282.435-(103.443-10.000)+9.080
=\mathbf{13{,}198.072}.
\]

The filing separately reports `$103.443m` cash and due from banks, `$407.088m` interest-earning deposits, `$9.080m` loans held for sale and `$10.000m` restricted cash; its average-balance footnote includes loans held for sale in average loans. Assigning all restricted cash to the non-interest-bearing line is the conservative judgment that produces the smallest certain correction. [Nicolet 3Q26 Form 10-Q, consolidated balance sheet p. 3, cash-flow footnote p. 7, and average-balance footnotes pp. 36–37](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm), retrieved November 11, 2026 at 01:31 CST.

Owner cash in every period remains:

\[
\text{common NI}+\text{D\&A}-\text{capex}
-\text{working-capital investment}
-\text{other reinvestment}
+\text{net borrowing}.
\]

Working-capital investment is zero because loans, deposits and required regulatory capital are modeled directly. Discount factors are built by repeated decimal multiplication by `1.0939`.

## Applied-finding audit

| Finding | Source confirmation | Reproduced effect | Change-rule conclusion |
|---|---|---|---|
| R1 — earning-asset classification | The 3Q26 10-Q confirms the separate cash, interest-earning-deposit and held-for-sale-loan classifications and that held-for-sale loans enter average loans. | O1 `−$0.960068`; O2 `−$0.653206`; O3 `−$0.377857`; O4 `−$0.391621`; weighted `−$0.687438`. | Confirmed calculation error; application remains required. |
| R2 — unsupported structural moat | Nicolet calls the industry highly competitive, identifies internet and out-of-market rivals, says customer loyalty is easily influenced, and says technology has weakened geographic and relationship ties. The OCC separately reported 40 de novo applications in 18 months and decisions on many complete applications within 120 days. | O1 terminal NOPAT RONC falls from 11.5507% to `r = 9.3900%`; O1 `−$5.749057`; weighted `−$1.897189`. | Confirmed assumption correction under the policy: no demonstrated structural moat supports perpetual returns above `r`. |
| R3 — terminal-return formula | Review recalculated terminal return as `g × NOPAT / total net investment`, not the earlier leveraged common-equity measure. | O1 9.3900% after R2; O2 9.1524%; O3 6.9255%; O4 6.9338%. No independent value effect. | Confirmed disclosure/formula correction. |

R2’s evidence was re-opened in [Nicolet’s 2025 Form 10-K, Item 1 “Market Area and Competition,” p. 6; Item 1A “Traditional Competition Risks,” p. 12; and “Industry Disruption,” p. 14](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm), and the [OCC’s August 11, 2026 de novo-chartering release](https://occ.treas.gov/news-issuances/news-releases/2026/nr-occ-2026-67.html), retrieved November 11, 2026 at 01:31 CST.

## Changed-outcome recomputation

| Outcome | Earlier exact value | Review value | Difference | Displayed value |
|---|---:|---:|---:|---:|
| O1 | 135.455767 | 135.455767 | 0.000000 | **135.46** |
| O2 | 97.833413 | 97.833413 | 0.000000 | **97.83** |
| O3 | 66.157809 | 66.157809 | 0.000000 | **66.16** |
| O4 | 53.122201 | 53.122201 | 0.000000 | **53.12** |

### O1 — Platform Compounding

| Period | End | Earning assets | Loans | Revenue | Provision | Net income | D&A | Capex | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 13,725.995 | 11,372.159 | 673.794 | 11.127 | 247.795 | 34.470 | 16.845 | 260.320 | 10.579 | 15.680 | 1.093900 | 14.334 |
| 2 | 2028-11-11 | 14,480.925 | 12,054.489 | 710.544 | 14.056 | 265.065 | 32.084 | 18.474 | 71.672 | 2.531 | 209.535 | 1.196617 | 175.106 |
| 3 | 2029-11-11 | 15,349.780 | 12,777.758 | 759.224 | 18.624 | 286.355 | 29.164 | 20.499 | 82.398 | 3.214 | 215.836 | 1.308980 | 164.889 |
| 4 | 2030-11-11 | 16,194.018 | 13,480.535 | 799.779 | 22.320 | 302.671 | 26.148 | 22.394 | 93.706 | 3.921 | 216.640 | 1.431893 | 151.297 |
| 5 | 2031-11-11 | 17,003.719 | 14,154.562 | 836.779 | 24.872 | 315.480 | 21.424 | 23.430 | 90.457 | 4.031 | 227.048 | 1.566347 | 144.954 |
| 6 | 2032-11-11 | 17,768.886 | 14,791.517 | 867.763 | 26.051 | 320.146 | 17.492 | 24.297 | 69.573 | 3.329 | 247.098 | 1.713428 | 144.212 |
| 7 | 2033-11-11 | 18,479.642 | 15,383.177 | 895.452 | 27.157 | 319.602 | 15.004 | 24.177 | 80.145 | 3.893 | 234.177 | 1.874318 | 124.940 |
| 8 | 2034-11-11 | 19,126.429 | 15,921.589 | 919.443 | 28.174 | 320.720 | 13.126 | 23.906 | 73.842 | 3.689 | 239.787 | 2.050317 | 116.951 |
| 9 | 2035-11-11 | 19,748.038 | 16,439.040 | 940.783 | 29.125 | 320.547 | 11.736 | 23.520 | 71.510 | 3.631 | 240.884 | 2.242842 | 107.401 |
| 10 | 2036-11-11 | 20,340.479 | 16,932.212 | 960.160 | 30.034 | 319.368 | 10.821 | 24.004 | 68.757 | 3.572 | 241.001 | 2.453444 | 98.229 |

### O2 — Mature Regional

| Period | End | Earning assets | Loans | Revenue | Provision | Net income | D&A | Capex | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 13,528.024 | 11,154.510 | 645.856 | 16.528 | 215.174 | 34.247 | 15.501 | 226.661 | 9.063 | 16.323 | 1.093900 | 14.922 |
| 2 | 2028-11-11 | 13,933.865 | 11,489.146 | 652.907 | 22.644 | 207.739 | 31.623 | 15.670 | 34.661 | 0.815 | 189.846 | 1.196617 | 158.653 |
| 3 | 2029-11-11 | 14,351.880 | 11,833.820 | 665.162 | 29.154 | 201.640 | 28.411 | 15.964 | 35.301 | 0.996 | 179.783 | 1.308980 | 137.346 |
| 4 | 2030-11-11 | 14,746.557 | 12,159.250 | 679.976 | 29.991 | 203.314 | 25.190 | 16.319 | 46.066 | 1.621 | 167.740 | 1.431893 | 117.146 |
| 5 | 2031-11-11 | 15,115.221 | 12,463.231 | 694.870 | 30.778 | 204.938 | 20.289 | 16.677 | 43.543 | 1.741 | 166.748 | 1.566347 | 106.456 |
| 6 | 2032-11-11 | 15,493.102 | 12,774.812 | 709.393 | 31.548 | 206.338 | 16.225 | 17.025 | 30.181 | 1.350 | 176.707 | 1.713428 | 103.131 |
| 7 | 2033-11-11 | 15,841.696 | 13,062.245 | 721.927 | 32.296 | 207.000 | 13.615 | 16.604 | 41.463 | 1.938 | 164.486 | 1.874318 | 87.758 |
| 8 | 2034-11-11 | 16,198.135 | 13,356.146 | 733.952 | 33.023 | 207.419 | 11.642 | 16.881 | 42.419 | 2.077 | 161.838 | 2.050317 | 78.933 |
| 9 | 2035-11-11 | 16,562.593 | 13,656.659 | 747.788 | 33.766 | 208.299 | 10.192 | 17.199 | 43.398 | 2.197 | 160.092 | 2.242842 | 71.379 |
| 10 | 2036-11-11 | 16,935.251 | 13,963.934 | 761.871 | 34.526 | 212.125 | 9.235 | 17.523 | 44.398 | 2.297 | 161.735 | 2.453444 | 65.922 |

### O3 — Franchise Erosion

| Period | End | Earning assets | Loans | Revenue | Provision | Net income | D&A | Capex | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 12,934.111 | 10,555.976 | 588.667 | 26.798 | 154.563 | 33.789 | 11.773 | 128.109 | 4.625 | 53.095 | 1.093900 | 48.537 |
| 2 | 2028-11-11 | 12,546.087 | 10,133.737 | 542.174 | 36.207 | 112.028 | 30.737 | 10.301 | 4.615 | (0.690) | 127.159 | 1.196617 | 106.265 |
| 3 | 2029-11-11 | 12,295.165 | 9,829.724 | 508.639 | 44.918 | 80.531 | 27.159 | 9.156 | 4.447 | (0.591) | 93.497 | 1.308980 | 71.427 |
| 4 | 2030-11-11 | 12,295.165 | 9,731.427 | 497.280 | 34.232 | 82.430 | 23.728 | 8.951 | 4.399 | (0.452) | 92.356 | 1.431893 | 64.499 |
| 5 | 2031-11-11 | 12,418.117 | 9,780.084 | 506.579 | 29.267 | 96.325 | 18.783 | 9.625 | 4.447 | (0.205) | 100.830 | 1.566347 | 64.373 |
| 6 | 2032-11-11 | 12,604.389 | 9,877.885 | 519.578 | 24.572 | 111.229 | 14.707 | 10.392 | 4.518 | 0.009 | 111.034 | 1.713428 | 64.802 |
| 7 | 2033-11-11 | 12,793.455 | 9,976.664 | 527.499 | 24.818 | 117.166 | 12.060 | 10.550 | 4.591 | 0.134 | 114.219 | 1.874318 | 60.939 |
| 8 | 2034-11-11 | 12,985.357 | 10,076.431 | 535.539 | 25.066 | 123.258 | 10.054 | 10.711 | 4.665 | 0.232 | 118.168 | 2.050317 | 57.634 |
| 9 | 2035-11-11 | 13,180.137 | 10,177.195 | 543.699 | 25.317 | 129.508 | 8.560 | 10.874 | 4.740 | 0.308 | 122.760 | 2.242842 | 54.734 |
| 10 | 2036-11-11 | 13,377.839 | 10,278.967 | 551.982 | 25.570 | 135.918 | 7.556 | 11.040 | 4.817 | 0.362 | 127.979 | 2.453444 | 52.163 |

### O4 — Credit Impairment

| Period | End | Earning assets | Loans | Revenue | Provision | Net income | D&A | Capex | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 13,198.072 | 10,773.625 | 615.773 | 81.210 | 129.603 | 34.006 | 11.084 | 105.797 | 3.613 | 50.340 | 1.093900 | 46.019 |
| 2 | 2028-11-11 | 12,670.149 | 10,234.943 | 565.436 | 210.086 | (5.125) | 30.923 | 9.047 | 4.768 | (0.746) | 11.237 | 1.196617 | 9.391 |
| 3 | 2029-11-11 | 12,163.343 | 9,723.196 | 518.438 | 239.498 | (57.774) | 27.238 | 7.777 | 4.596 | (0.648) | (43.557) | 1.308980 | (33.275) |
| 4 | 2030-11-11 | 11,920.076 | 9,528.732 | 498.994 | 144.389 | 4.167 | 23.742 | 7.485 | 4.546 | (0.510) | 15.368 | 1.431893 | 10.732 |
| 5 | 2031-11-11 | 11,920.076 | 9,528.732 | 501.062 | 71.465 | 69.766 | 18.738 | 8.017 | 4.546 | (0.269) | 75.672 | 1.566347 | 48.311 |
| 6 | 2032-11-11 | 12,039.277 | 9,624.020 | 510.210 | 47.882 | 102.593 | 14.632 | 9.184 | 4.595 | (0.037) | 103.409 | 1.713428 | 60.352 |
| 7 | 2033-11-11 | 12,219.866 | 9,768.380 | 519.434 | 33.937 | 120.152 | 11.995 | 9.869 | 4.669 | 0.111 | 117.719 | 1.874318 | 62.807 |
| 8 | 2034-11-11 | 12,403.164 | 9,914.906 | 528.584 | 29.525 | 126.201 | 9.999 | 10.572 | 4.744 | 0.232 | 121.115 | 2.050317 | 59.071 |
| 9 | 2035-11-11 | 12,589.212 | 10,063.629 | 537.890 | 24.973 | 132.404 | 8.513 | 10.758 | 4.821 | 0.308 | 125.646 | 2.242842 | 56.021 |
| 10 | 2036-11-11 | 12,778.050 | 10,214.584 | 547.354 | 25.348 | 134.784 | 7.519 | 10.947 | 4.898 | 0.363 | 126.821 | 2.453444 | 51.691 |

## Terminal and valuation checks

| Outcome | Terminal revenue | Terminal NI | NOPAT | D&A | Capex | Other reinvestment | Total net investment | Net borrowing | Owner cash | Terminal value | PV terminal | NOPAT RONC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 988.965 | 331.488 | 337.403 | 7.912 | 24.724 | 90.984 | 107.796 | 4.699 | 228.391 | 3,574.192 | 1,456.806 | 9.3900% |
| O2 | 780.177 | 219.753 | 224.866 | 6.241 | 17.944 | 49.720 | 61.423 | 2.677 | 161.007 | 2,336.827 | 952.468 | 9.1524% |
| O3 | 560.262 | 140.508 | 144.731 | 4.482 | 11.205 | 24.624 | 31.347 | 1.366 | 110.527 | 1,400.851 | 570.973 | 6.9255% |
| O4 | 555.564 | 139.308 | 143.473 | 4.445 | 11.111 | 24.371 | 31.038 | 1.353 | 109.623 | 1,389.395 | 566.304 | 6.9338% |

For O1, uncapped terminal NOPAT RONC was 11.5507%. Applying R2 raises total terminal net investment from `$87.632m` to:

\[
3.0\%\times337.403/9.39\%=\mathbf{107.796},
\]

and reduces terminal owner cash to `$228.391m`.

| Outcome | PV explicit | PV terminal | Excess assets | Equity value | Shares | Exact per-share value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 1,242.314 | 1,456.806 | 199.235 | 2,898.355 | 21.397055 | 135.455767 |
| O2 | 941.644 | 952.468 | 199.235 | 2,093.347 | 21.397055 | 97.833413 |
| O3 | 645.374 | 570.973 | 199.235 | 1,415.582 | 21.397055 | 66.157809 |
| O4 | 371.120 | 566.304 | 199.235 | 1,136.659 | 21.397055 | 53.122201 |

The calculations are reproduced in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/NIC/NIC-20261111T060748Z-e56e/workings/06-review-recompute.ps1), SHA-256 `3467CC0A8C7EFF316EB81BCF0660B4B33BAD6EC46FA4DAA912401FE6D0A74B15`.

## Partition audit

The retained assignment order is:

1. O5 for qualifying recapitalization, forced sale, default, restructuring, receivership or liquidation.
2. Otherwise O4 for the defined sustained credit-loss tests.
3. Otherwise O3 for two consecutive periods of relationship/funding deterioration combined with weak NIM or efficiency.
4. Otherwise O1 only when its affirmative period-3, sustained-return and period-10 durability tests pass.
5. O2 receives every residual future.

| Outcome | Schedule result |
|---|---|
| O1 | No O3 or O4 test passes. Period-3 organic loan-and-relationship growth passes; the qualifying operating streak reaches three periods. Period-10 core ROA is 1.4260%, NIM 3.8000% and efficiency 54.5000%. |
| O2 | No O3 or O4 test passes; it remains the ordered residual. |
| O3 | Its erosion test first passes in period 3; no O4 test passes. |
| O4 | Its credit test first passes in period 2; no O3 test passes. |
| O5 | Tested first and overrides all operating outcomes. |

Every pair is exclusive because the higher-priority condition controls. O2’s residual rule covers every future not captured by O5, O4, O3 or O1. Macroeconomic, regulatory, cyber and other cross-cutting shocks continue to be assigned according to their observable company effect under the same order. No partition defect was found.

## Prior change-log audit

Every outcome changed by Refute appears in the retained change log; Compare adopted no discrepancy.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 0.33 → 0.33 | $142.16 → $141.20 |
| R1 | O2 | 0.45 → 0.45 | $98.49 → $97.83 |
| R1 | O3 | 0.12 → 0.12 | $66.54 → $66.16 |
| R1 | O4 | 0.08 → 0.08 | $53.51 → $53.12 |
| R2 | O1 | 0.33 → 0.33 | $141.20 → $135.46 |
| R3 | O1–O4 | Unchanged | No valuation change; terminal-return disclosure corrected |

## Retained limitations

No newly supportable correction follows from the previously disclosed limitations:

- Period 1 continues to apply annual outcome drivers directly rather than a separately modeled 50-day stub and 315-day remainder. No valuation-date balance sheet or numerical 2027 guidance establishes a replacement schedule.
- The operating balance sheet requires a positive net-other-operating-assets residual whose component composition is not separately forecast.
- The `$199.235m` excess-assets estimate remains a judgment based on a 2% operating-cash minimum rather than a filed distributable-cash figure.

These are earlier ledger findings, not new Review findings, so they are not duplicated below.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Compounding | 0.33 | **$135.46** |
| O2 | Mature Regional | 0.45 | **$97.83** |
| O3 | Franchise Erosion | 0.12 | **$66.16** |
| O4 | Credit Impairment | 0.08 | **$53.12** |
| O5 | Recap/Resolution | 0.02 | **$0.00** |
| **Total / weighted value** |  | **1.00** | **$100.91** |

**Weighted fair value: $100.91 per share.**

**Ledger:** No rows. The Review found no arithmetic, transcription, formula, source-support or partition error requiring correction, and no new larger problem to leave unapplied.

```json
[
  {
    "id": "O1",
    "name": "Platform Compounding",
    "description": "MidWestOne relationships are retained, the cost program and cross-selling work, and organic growth sustains strong normalized returns with adequate capital.",
    "probability": 0.33,
    "fair_value": 135.46
  },
  {
    "id": "O2",
    "name": "Mature Regional",
    "description": "Integration is adequate but produces a mature regional bank with modest growth, normalized margins and capital returns rather than a broad moat.",
    "probability": 0.45,
    "fair_value": 97.83
  },
  {
    "id": "O3",
    "name": "Franchise Erosion",
    "description": "Customer or banker attrition weakens acquired deposits and loans, raising funding and expense pressure and depressing normalized owner cash.",
    "probability": 0.12,
    "fair_value": 66.16
  },
  {
    "id": "O4",
    "name": "Credit Impairment",
    "description": "Commercial, CRE, agricultural or acquired-loan losses cause a severe but survivable operating impairment without distressed recapitalization.",
    "probability": 0.08,
    "fair_value": 53.12
  },
  {
    "id": "O5",
    "name": "Recap/Resolution",
    "description": "Losses or deposit outflows require distressed equity, forced sale, restructuring, receivership or liquidation, leaving no value for pre-event common.",
    "probability": 0.02,
    "fair_value": 0.00
  }
]
```