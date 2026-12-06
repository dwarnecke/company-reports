# NIC — Stage 06 Review

The final model checks out. Independent recomputation reproduced the corrected O1 and O2 values, all balance sheets balance within decimal precision, probabilities total exactly 1.00, and the probability-weighted fair value is **$92.56 per share**.

No outcomes, probabilities, or underlying valuations required further correction. The only fix was presenting O5 to the required two decimal places.

## Constants and basis

| Item | Value | Status |
|---|---:|---|
| Valuation date | November 15, 2026 | Shell date |
| Treasury 10-year | 5.15% on November 13, 2026 | Sourced fact |
| Implied ERP | 4.41% on November 1, 2026 | Sourced fact |
| Equity hurdle, `r` | `0.0515 + 0.0441 = 9.56%` | Derived |
| Terminal growth | 2.00% | Prior model judgment |
| Diluted shares | 21.397385m | Derived |
| Excess assets | $0 | Prior research judgment |
| Debt | $92.750m | Sourced fact |
| Invested capital | $2,326.990m | Derived |
| Debt share, `L` | 3.985835779% | Derived |
| Schedule units | USD millions except per-share amounts | — |

Treasury source: U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates,” November 13 row, nominal 10-year column; retrieved November 15, 2026, 02:25 CST. [Source](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)

ERP source: Aswath Damodaran/NYU Stern, “Equity Risk Premiums,” November 1, 2026 trailing-12-month adjusted-payout ERP; retrieved November 15, 2026, 02:25 CST. [Source](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)

Nicolet’s filing reports $92.750 million of long-term borrowings, $2,234.240 million of equity, and $1.312 million of quarterly borrowing interest. These facts support treating debt as part of invested capital and adding after-tax debt interest to net income when testing terminal returns on invested capital. SEC/Nicolet Bankshares, September 30, 2026 Form 10-Q, balance sheet HTML lines 111–161 and income statement lines 173–219; reopened November 15, 2026, 03:13 CST. [Filing](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm)

## Applied-finding verification

### R1 — O1 terminal reinvestment

The corrected terminal test uses NOPAT because invested capital includes debt and equity.

| Calculation | Before R1 | After R1 |
|---|---:|---:|
| O1 terminal earnings base | Net income | NOPAT |
| Terminal net investment | $59.074m | $60.255m |
| O1 value | $120.084373 | $119.803096 |
| O1 effect | — | **−$0.281276** |
| Probability-weighted effect | — | **−$0.078757** |

The correction reproduces exactly and remains supported by the filing’s debt, equity, and borrowing-interest disclosures.

### R2 — pre-fade sensitivity

The prior sensitivity held period-five operating assumptions after period five but incorrectly switched O1’s terminal synergy to period ten and omitted O4’s period-five fixed provision. The corrected calculation reproduces:

| Outcome | Incorrect sensitivity | Correct sensitivity | Effect |
|---|---:|---:|---:|
| O1 | $126.593640 | $130.994740 | +$4.401100 |
| O2 | $95.643322 | $95.643322 | $0 |
| O3 | Unchanged | Unchanged | $0 |
| O4 | $10.615760 | $52.937283 | +$42.321523 |
| Probability-weighted sensitivity | — | — | +$5.464460 |

These are sensitivity corrections only; representative outcome values remain unchanged. The underlying merger assumptions—$38 million of cost savings, identified but unmodeled revenue synergies, purchase-accounting marks, and the Durbin cost—remain correctly transcribed from slide 16 of the transaction presentation. SEC/Nicolet and MidWestOne, “Acquisition of MidWestOne,” slide 16, HTML line 128; reopened November 15, 2026, 03:13 CST. [Presentation](https://www.sec.gov/Archives/edgar/data/1174850/000117485025000056/exhibit992nicmofgmergerp.htm)

### R3 — period-one timing

Management provided only a qualitative expectation for a “cleaner fourth quarter,” not numerical quarterly guidance. Period one therefore remains an annual driver-based forecast; the former 46-day/319-day presentation is only an allocation of that annual result. No value changes.

Source: Nicolet Q3 2026 earnings release, management comments at HTML lines 20–25; reopened November 15, 2026, 03:13 CST. [Release](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/exhibit99_13q2026pressrele.htm)

### C1 — O2 period-one expense

The filed Q3 figures reproduce the evidence used for C1:

| Baseline line | Amount |
|---|---:|
| Net interest income | $142.230m |
| Reported noninterest income | $32.200m |
| Less reported asset loss | −$0.586m |
| Core fee income, derived | $32.786m |
| Core revenue, derived | $175.016m |
| Reported noninterest expense | $91.298m |
| Less merger expense | $4.588m |
| Expense excluding merger costs | $86.710m |
| Derived expense ratio | **49.544%** |

The 52% O2 period-one ratio remains a forecast judgment, but it is directionally supported by completed integration, management’s cleaner-quarter statement, and the reported 49.544% comparator. It produces $353.977 million of period-one expense, 2.058% above the $346.840 million annualized Q3 amount.

| Calculation | Before C1 | After C1 |
|---|---:|---:|
| Period-one expense ratio | 56.00% | 52.00% |
| Period-one net income | $217.738m | $239.113m |
| O2 value | $90.147471 | $91.059249 |
| O2 effect | — | **+$0.911778** |
| Probability-weighted effect | — | **+$0.419418** |

The figures are sourced from Nicolet’s Q3 earnings release, financial statements at HTML lines 138–165 and core reconciliation at lines 338–357; completion of integration is stated at lines 10–24. Reopened November 15, 2026, 03:13 CST. [Release](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/exhibit99_13q2026pressrele.htm)

### C2 — rate-sensitivity signs

The primary filing confirms:

- A 100-basis-point decrease produces a 2.2% modeled NII decrease.
- A 100-basis-point increase produces a 2.3% modeled NII increase.

Thus C2 correctly fixed the outside-topic record without changing any modeled value. SEC/Nicolet Form 10-Q, Table 12, HTML lines 2103–2124; reopened November 15, 2026, 03:13 CST. [Filing](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm)

The previously recorded Quartr page could not be reopened during this review. That is a disclosed coverage gap, but it does not undermine C2 because the correction is established by Nicolet’s primary filing.

## Recomputed changed schedules

All amounts are USD millions. Each period ends on the stated date, owner cash is received at period end, and discount factors were formed through repeated decimal multiplication without intermediate rounding.

Owner cash follows:

`net income − (capex − D&A + working-capital investment + other reinvestment) + net borrowing`

### O1 — Integration compounds

| Period | End date | Revenue | Expense | Provision | Tax | Net income | NOPAT |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 708.678 | 368.513 | 16.732 | 69.538 | 253.895 | 258.351 |
| 2 | 2028-11-15 | 735.790 | 371.574 | 17.611 | 74.520 | 272.085 | 276.646 |
| 3 | 2029-11-15 | 762.154 | 381.077 | 21.006 | 77.415 | 282.656 | 287.348 |
| 4 | 2030-11-15 | 784.622 | 396.234 | 23.297 | 78.495 | 286.596 | 291.420 |
| 5 | 2031-11-15 | 803.469 | 409.769 | 25.635 | 79.134 | 288.931 | 293.885 |
| 6 | 2032-11-15 | 817.405 | 420.964 | 27.994 | 79.216 | 289.231 | 294.315 |
| 7 | 2033-11-15 | 827.197 | 430.142 | 28.903 | 79.153 | 288.999 | 294.210 |
| 8 | 2034-11-15 | 833.310 | 437.488 | 29.726 | 78.711 | 287.385 | 292.717 |
| 9 | 2035-11-15 | 835.921 | 443.038 | 30.469 | 77.919 | 284.495 | 289.941 |
| 10 | 2036-11-15 | 825.321 | 441.547 | 31.123 | 75.820 | 276.831 | 282.381 |

| Period | D&A | Capex | Working capital | Other reinvestment | Net investment | Net borrowing | Owner cash | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 42.069 | 28.347 | 3.543 | 65.437 | 55.259 | 2.203 | 200.839 | 0.912742 | 183.315 |
| 2 | 39.800 | 28.696 | 3.679 | 75.580 | 68.155 | 2.717 | 206.647 | 0.833098 | 172.157 |
| 3 | 36.700 | 28.962 | 3.811 | 72.488 | 68.561 | 2.733 | 216.828 | 0.760403 | 164.877 |
| 4 | 33.400 | 29.031 | 3.923 | 68.501 | 68.055 | 2.713 | 221.254 | 0.694052 | 153.562 |
| 5 | 28.500 | 28.925 | 4.017 | 63.630 | 68.072 | 2.713 | 223.572 | 0.633490 | 141.631 |
| 6 | 24.000 | 28.609 | 4.087 | 57.903 | 66.599 | 2.655 | 225.286 | 0.578213 | 130.263 |
| 7 | 22.000 | 28.952 | 4.136 | 51.368 | 62.456 | 2.489 | 229.032 | 0.527759 | 120.874 |
| 8 | 21.000 | 29.166 | 4.167 | 47.619 | 59.951 | 2.390 | 229.824 | 0.481708 | 110.708 |
| 9 | 20.898 | 29.257 | 4.180 | 41.659 | 54.198 | 2.160 | 232.457 | 0.439675 | 102.206 |
| 10 | 20.633 | 28.886 | 4.127 | 37.059 | 49.438 | 1.971 | 229.363 | 0.401310 | 92.046 |

### O2 — Accretion normalizes

| Period | End date | Revenue | Expense | Provision | Tax | Net income | NOPAT |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 680.726 | 353.977 | 22.146 | 65.490 | 239.113 | 243.569 |
| 2 | 2028-11-15 | 672.811 | 376.774 | 22.977 | 58.708 | 214.352 | 218.871 |
| 3 | 2029-11-15 | 669.274 | 378.140 | 23.896 | 57.456 | 209.782 | 214.384 |
| 4 | 2030-11-15 | 671.174 | 382.569 | 24.791 | 56.720 | 207.094 | 211.787 |
| 5 | 2031-11-15 | 677.735 | 389.698 | 25.621 | 56.420 | 205.997 | 210.779 |
| 6 | 2032-11-15 | 685.645 | 397.674 | 26.415 | 56.235 | 205.322 | 210.195 |
| 7 | 2033-11-15 | 696.801 | 407.629 | 27.167 | 56.331 | 205.674 | 210.644 |
| 8 | 2034-11-15 | 709.662 | 418.700 | 27.873 | 56.564 | 206.524 | 211.588 |
| 9 | 2035-11-15 | 722.606 | 429.951 | 28.528 | 56.788 | 207.340 | 212.498 |
| 10 | 2036-11-15 | 734.029 | 440.417 | 29.126 | 56.864 | 207.621 | 212.866 |

| Period | D&A | Capex | Working capital | Other reinvestment | Net investment | Net borrowing | Owner cash | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 42.069 | 25.868 | 3.404 | 45.806 | 33.008 | 1.316 | 207.420 | 0.912742 | 189.321 |
| 2 | 39.800 | 25.567 | 3.364 | 54.182 | 43.313 | 1.726 | 172.765 | 0.833098 | 143.930 |
| 3 | 36.700 | 24.763 | 3.346 | 56.349 | 47.759 | 1.904 | 163.927 | 0.760403 | 124.650 |
| 4 | 33.400 | 24.833 | 3.356 | 51.278 | 46.067 | 1.836 | 162.863 | 0.694052 | 113.035 |
| 5 | 28.500 | 24.398 | 3.389 | 48.523 | 47.811 | 1.906 | 160.092 | 0.633490 | 101.417 |
| 6 | 24.000 | 23.998 | 3.428 | 46.946 | 50.372 | 2.008 | 156.957 | 0.578213 | 90.755 |
| 7 | 22.000 | 24.388 | 3.484 | 43.519 | 49.391 | 1.969 | 158.251 | 0.527759 | 83.519 |
| 8 | 21.000 | 24.838 | 3.548 | 41.384 | 48.770 | 1.944 | 159.698 | 0.481708 | 76.928 |
| 9 | 20.500 | 25.291 | 3.613 | 37.328 | 45.732 | 1.823 | 163.431 | 0.439675 | 71.857 |
| 10 | 20.000 | 25.691 | 3.670 | 34.681 | 44.042 | 1.755 | 165.334 | 0.401310 | 66.350 |

## Terminal and valuation checks

| Line | O1 | O2 |
|---|---:|---:|
| Terminal revenue | $841.848m | $748.736m |
| Terminal expense | 450.389 | 449.242 |
| Terminal provision | 31.746 | 29.709 |
| Terminal tax | 77.338 | 58.004 |
| Terminal net income | 282.375 | 211.782 |
| Terminal NOPAT | 288.020 | 217.111 |
| Terminal D&A | 21.046 | 18.718 |
| Terminal capex | 29.465 | 26.206 |
| Terminal working capital | 4.209 | 3.744 |
| Terminal other reinvestment | 37.800 | 35.375 |
| Terminal net investment | 60.255 | 46.606 |
| Terminal net borrowing | 2.402 | 1.858 |
| Terminal owner cash | 224.522 | 167.033 |
| Terminal value | 2,969.865 | 2,209.436 |
| PV of periods 1–10 | 1,371.637 | 1,061.762 |
| PV of terminal value | 1,191.836 | 886.668 |
| Equity value | 2,563.473 | 1,948.430 |
| Diluted shares | 21.397385m | 21.397385m |
| Per-share value | **$119.803096** | **$91.059249** |

O1’s NOPAT-based terminal investment floor implies a 9.56% return on new capital, equal to `r`; its incremental NOPAT return is 9.36%. O2’s corresponding returns are 9.32% and 9.11%, both below `r`. No terminal value depends on an unsupported excess return.

The maximum operating-balance-sheet errors were approximately `2×10^-24` million for O1 and `1×10^-24` million for O2, attributable only to retained decimal precision.

## Recomputed-value comparison

| Outcome | Earlier corrected value | Review recomputation | Difference |
|---|---:|---:|---:|
| O1 | $119.803096 | $119.803096 | $0.000000 |
| O2 | $91.059249 | $91.059249 | $0.000000 |

## Change-log audit

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 28% → 28% | $120.084373 → $119.803096 |
| R2 | O1–O4 | Unchanged | Representative values unchanged; pre-fade sensitivities corrected |
| R3 | O1–O5 | Unchanged | Values unchanged; timing description corrected |
| C1 | O2 | 46% → 46% | $90.147471 → $91.059249; weighted value $92.142805 → $92.562223 |
| C2 | O1–O5 | Unchanged | Values unchanged; outside rate-sensitivity signs corrected |
| V1 | O5 | 1% → 1% | Exact value unchanged; displayed $0.3573 → $0.36 |

## Final arithmetic and JSON checks

- Probability sum: `0.28 + 0.46 + 0.15 + 0.10 + 0.01 = 1.000000000`.
- Exact weighted value: `$92.5622226639596`, which rounds to **$92.56**.
- Using the displayed cent-rounded outcome values gives `$92.5617`, also **$92.56**.
- Every outcome has an ID, name, probability, and per-share value.
- Both value-changing findings, R1 and C1, appear in the change log.
- The final JSON parses as a bare five-object array.
- Every JSON object has exactly `name`, `probability`, and `fair_value`, and matches the table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integration compounds | 28% | $119.80 |
| O2 | Accretion normalizes | 46% | $91.06 |
| O3 | Franchise leakage | 15% | $73.67 |
| O4 | Credit retrenchment | 10% | $60.76 |
| O5 | Capital intervention | 1% | $0.36 |

**Weighted fair value: $92.56 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The Compare table displayed O5 at $0.3573, while the Review deliverable requires each outcome and matching JSON value to the cent. The exact recomputation is $0.357308568, which rounds to $0.36. The underlying valuation and weighted calculation are unchanged. | Confirmed | Yes | Exact valuation effect: O1–O5 and weighted $0.00. Presentation change: O5 +$0.0027 and weighted +$0.000027, both $0.00 at required cents. |

```json
[
  {"name": "Integration compounds", "probability": 0.28, "fair_value": 119.80},
  {"name": "Accretion normalizes", "probability": 0.46, "fair_value": 91.06},
  {"name": "Franchise leakage", "probability": 0.15, "fair_value": 73.67},
  {"name": "Credit retrenchment", "probability": 0.10, "fair_value": 60.76},
  {"name": "Capital intervention", "probability": 0.01, "fair_value": 0.36}
]
```