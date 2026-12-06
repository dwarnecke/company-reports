# XOM review

No additional correction is required. The refute-stage 9.29% hurdle-rate correction reproduces across all six outcomes, while the compare stage made no model changes. The operating schedules and baseline were not altered, so only the changed discount and valuation schedules are reprinted.

Figures are classified as sourced facts [S], derived amounts [D], or judgments [J]. Dollars are USD millions except per-share amounts.

## Inputs verified

- Valuation date: November 9, 2026, read from the shell [S].
- Equity hurdle: \(r=4.88\%+4.41\%=9.29\%\) [D]. Treasury reports 4.88% in the November 9, 2026 ten-year column; Damodaran reports a 4.41% trailing-12-month adjusted-payout ERP for November 1, replacing October’s 4.20%. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, November 9 row, ten-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Aswath Damodaran, *Equity Risk Premiums*, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Retrieved November 9, 2026, 19:12 CST.
- Diluted shares: 4,079.222444 million [S/J], held constant under the model policy.
- Excess assets: \(12,153-5,000=7,153\) [D/J]. Cash is sourced; the $5,000 minimum operating balance remains the research-stage judgment. [ExxonMobil Holdings Corporation, Q3 2026 Form 10-Q, cover, balance sheet and Note 2, pp. 2 and 5–8](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm). Retrieved November 9, 2026, 18:50 CST.

## Changed discount schedule

| Period | End date | Discount factor at 9.29% |
|---:|---:|---:|
| 1 | 2027-11-09 | 0.914996797511 |
| 2 | 2028-11-09 | 0.837219139456 |
| 3 | 2029-11-09 | 0.766052831417 |
| 4 | 2030-11-09 | 0.700935887471 |
| 5 | 2031-11-09 | 0.641354092297 |
| 6 | 2032-11-09 | 0.586836940522 |
| 7 | 2033-11-09 | 0.536953921239 |
| 8 | 2034-11-09 | 0.491311118345 |
| 9 | 2035-11-09 | 0.449548099867 |
| 10 | 2036-11-09 | 0.411335071706 |

The terminal calculation is:

\[
TV_{10}=\frac{\text{terminal owner cash}}{9.29\%-g},
\qquad
V_{\text{share}}=\max\left(0,\frac{PV(\text{explicit cash})+PV(TV)+7{,}153}{4{,}079.222444}\right).
\]

## Independent outcome recomputation

| ID | Terminal \(g\) | Explicit PV | Terminal owner cash | Terminal value | Terminal PV | Unfloored equity | Review value | Earlier value | Difference |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2.5% | 301,326.694 | 57,291.488 | 843,762.713 | 347,069.196 | 655,548.890 | $160.704374 | $160.70 | $0.00 |
| O2 | 2.0% | 254,748.543 | 42,057.689 | 576,923.025 | 237,308.674 | 499,210.217 | $122.378768 | $122.38 | $0.00 |
| O3 | 1.0% | 169,352.867 | 27,208.093 | 328,203.779 | 135,001.725 | 311,507.593 | $76.364453 | $76.36 | $0.00 |
| O4 | 0.0% | 90,623.533 | 9,681.303 | 104,212.088 | 42,866.087 | 140,642.620 | $34.477801 | $34.48 | $0.00 |
| O5 | 1.5% | 155,764.273 | 33,637.967 | 431,809.592 | 177,618.430 | 340,535.703 | $83.480543 | $83.48 | $0.00 |
| O6 | — | (11,551.651) | — | — | — | (4,398.651) | $0.000000 | $0.00 | $0.00 |

O6’s unfloored value is approximately negative $1.08 per share; the common-equity floor remains binding.

## Applied-change verification

### R1 — hurdle-rate correction

Each signed effect reproduces from the unrounded schedules:

| ID | Value at 9.08% | Value at 9.29% | Exact effect | Effect to cents |
|---|---:|---:|---:|---:|
| O1 | $165.860857 | $160.704374 | $(5.156483) | $(5.16) |
| O2 | $125.864546 | $122.378768 | $(3.485779) | $(3.49) |
| O3 | $78.274479 | $76.364453 | $(1.910025) | $(1.91) |
| O4 | $35.095946 | $34.477801 | $(0.618145) | $(0.62) |
| O5 | $85.945643 | $83.480543 | $(2.465101) | $(2.47) |
| O6 | $0.000000 | $0.000000 | $0.000000 | $0.00 |
| **Weighted** | **$116.791097** | **$113.501218** | **$(3.289879)** | **$(3.29)** |

O2’s $(3.49) effect is correct: subtracting the independently rounded table values would produce $(3.48), but the required calculation uses unrounded outcome values.

### R3 — capex comparator

The filing distinguishes PP&E additions from broader cash capital expenditures. Q3 PP&E additions were $7,178 million and total cash capital expenditures were $7,002 million [S], annualizing to $28,712 million and $28,008 million [D]. [ExxonMobil Holdings Corporation, *Third-Quarter 2026 Earnings Release*, Exhibit 99.1, pp. 7–8, “Free Cash Flow” and “Cash Capital Expenditures” tables](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000018/livef8k3q26991.htm). Retrieved November 9, 2026, 19:12 CST.

| ID | Modeled P1 PP&E | Other reinvestment | Combined investment |
|---|---:|---:|---:|
| O1 | 30,118.631 | 814.017 | 30,932.648 |
| O2 | 30,437.087 | 800.976 | 31,238.063 |
| O3 | 32,443.042 | 1,145.049 | 33,588.091 |
| O4 | 31,647.513 | 1,489.295 | 33,136.808 |
| O5 | 33,105.809 | 1,947.401 | 35,053.209 |
| O6 | 20,086.688 | 2,869.527 | 22,956.215 |

The correction remains presentation-only: both PP&E and other reinvestment were already deducted in owner cash, so its signed valuation effect is $0.00 for every outcome.

## Integrity checks

- Probabilities total exactly 1.000000000000.
- The exact weighted value is $113.501217694 [D].
- Weighting the cent-rounded outcome values produces $113.4998 [D]. Both round to $113.50.
- All six R1 outcome changes have before-and-after rows in the refute change log. Compare adopted no discrepancy.
- The ordered partition remains: O6 solvency break; otherwise O5 sovereign rupture; otherwise O4 transition displacement; otherwise O3 failed core delivery; otherwise O1 successful integrated conversion; otherwise residual O2.
- Exhaustive enumeration of the 32 Boolean condition combinations assigned each combination once: O1 1, O2 1, O3 2, O4 4, O5 8 and O6 16. Thus the outcomes remain mutually exclusive and jointly exhaustive.
- The final JSON parses as six objects; IDs are unique, probability and fair-value fields are numeric, probabilities total 1, and its cent-rounded weighted value is $113.50.
- The previously documented R2 data limitation remains unchanged: the full A-test cannot be observed from disclosed engine-level owner cash. It is not duplicated as a review finding.

Nothing needs fixing, and no review-stage change log is required.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated conversion | 24.0% | $160.70 |
| O2 | Core asset growth | 43.0% | $122.38 |
| O3 | Execution dilution | 23.0% | $76.36 |
| O4 | Transition displacement | 6.5% | $34.48 |
| O5 | Sovereign rupture | 3.0% | $83.48 |
| O6 | Solvency break | 0.5% | $0.00 |

**Weighted fair value: $113.50 per share**

**Ledger:** No review-stage findings; no rows added.

```json
[
  {
    "id": "O1",
    "name": "Integrated conversion",
    "description": "No solvency, sovereign, or transition break occurs; core assets and integrated conversion both pass, with Product Solutions and newer businesses becoming material owner-cash engines.",
    "probability": 0.24,
    "fair_value": 160.70
  },
  {
    "id": "O2",
    "name": "Core asset growth",
    "description": "No solvency, sovereign, or transition break occurs; core assets pass while integrated conversion fails, leaving growth led by hydrocarbons and existing integrated sites.",
    "probability": 0.43,
    "fair_value": 122.38
  },
  {
    "id": "O3",
    "name": "Execution dilution",
    "description": "No solvency, sovereign, or transition break occurs, but fewer than two core engines pass because execution, cost, liability, or project delays dilute delivery.",
    "probability": 0.23,
    "fair_value": 76.36
  },
  {
    "id": "O4",
    "name": "Transition displacement",
    "description": "Solvency and sovereign rupture are absent, but structural substitution or regulation strands material assets and replacement businesses restore less than half the lost owner cash.",
    "probability": 0.065,
    "fair_value": 34.48
  },
  {
    "id": "O5",
    "name": "Sovereign rupture",
    "description": "Solvency remains intact, but conflict, expropriation, sanctions, or forced fiscal change causes a qualifying sovereign loss of production, earnings, rights, or capacity.",
    "probability": 0.03,
    "fair_value": 83.48
  },
  {
    "id": "O6",
    "name": "Solvency break",
    "description": "A bankruptcy, qualifying distressed exchange, going-concern finding, or cancellation of the existing common equity triggers a solvency break and zero common recovery.",
    "probability": 0.005,
    "fair_value": 0.00
  }
]
```