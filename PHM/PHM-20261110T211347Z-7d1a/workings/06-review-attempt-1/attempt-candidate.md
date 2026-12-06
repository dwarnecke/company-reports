# PHM — Review stage

**Conclusion:** The final model passes review. No arithmetic, transcription, schedule, outcome-table, change-log, partition or JSON error requires correction. No schedules are reprinted because this review made no further changes.

The independent review calculation is in [06-review-final.ps1](</C:/Users/Dylan/projects/company-reports/PHM/PHM-20261110T211347Z-7d1a/workings/06-review-final.ps1>).

## Recomputed applied changes

### R1 — hurdle rate and valuations

Treasury’s November 10 row confirms a 4.98% nominal ten-year par yield, versus 4.88% on November 9. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 10 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).

Damodaran’s November 1 trailing-twelve-month adjusted-payout ERP is 4.41%. [Damodaran, Equity Risk Premiums, November 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Derived without intermediate rounding:

`r = 0.0498 + 0.0441 = 0.0939`

Every outcome was rebuilt from its regional volume, ASP, margin, reinvestment, borrowing and terminal drivers at both the old 9.29% and corrected 9.39% rates:

| ID | Old-rate value | Corrected explicit PV | Corrected terminal PV | Corrected equity/unfloored equity | Corrected value | Effect |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $94.087519 | $8,828.589981m | $8,034.947064m | $17,233.439044m | **$93.007048** | **−$1.080471** |
| O2 | $116.140043 | $10,190.901386m | $10,690.596196m | $21,251.399582m | **$114.691556** | **−$1.448487** |
| O3 | $70.993115 | $7,298.839086m | $5,349.784447m | $13,018.525533m | **$70.259605** | **−$0.733509** |
| O4 | $87.032304 | $8,447.584111m | $7,130.512717m | $15,947.998828m | **$86.069663** | **−$0.962641** |
| O5 | $0.000000 | $(423.041714)m | — | $(423.041714)m unfloored | **$0.000000** | **$0.000000** |

These reproduce the refute-stage values and rounded signed effects. Every operating balance sheet had a maximum balancing error of **$0.000000**.

### R2 — TTM owner-cash baseline

The baseline was independently reconstructed from the 2025 Form 10-K and Q3 2026 Form 10-Q. [PulteGroup 2025 Form 10-K, statements pp.42–44](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm); [Q3 2026 Form 10-Q, statements pp.4 and 7 and Note 4](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

| Line | Recomputed TTM |
|---|---:|
| Revenue | $15,976.123m |
| Net income attributable to common | $1,796.341m |
| D&A | $113.584m |
| Capex | $109.536m |
| Reported-component working-capital investment | $727.079m |
| Mortgage-warehouse operating funding | $(20.978)m |
| Inventory-linked operating funding | $(0.375)m |
| Corrected working-capital investment | **$748.432m** |
| Homebuilding net borrowing | **$166.748m** |
| Other reinvestment | $12.708m |
| Corrected owner cash | **$1,205.997m** |

The corrected classification reproduces and has no DCF effect because the forecast already treated warehouse and inventory-linked funding as operating liabilities.

### R3, R4, R5 and R7

The non-valuation corrections also pass review:

- R3’s partition owner-cash definition now matches the policy bridge and retains outcome-defining land and claims costs.
- R4’s O2 relative-growth test is derived from scheduled closings. Active-adult growth exceeds other-buyer growth in P4 and P5, so O2 still first passes in P5.
- R5’s 25% controlled-lot threshold is `224,275 × 75% = 168,206.25`, correctly expressed as **168,206 lots or fewer**. The filing confirms 224,275 controlled lots, 55% optioned and 37% developed. [Q3 2026 10-Q, controlled-lot table, p.27](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).
- Treating the omitted controlled-lot branch as passed still cannot change O1, O2 or O4 because none has a second O3 condition; O3 already passes and O5 retains priority.
- R7 changes only the operating-path descriptions to match the calculated owner-cash margins.

Each applied change therefore remains supported and satisfies the policy’s change rule.

## Timing, change-log and partition checks

- Valuation date: November 10, 2026.
- P1 end: November 10, 2027.
- P10 end: November 10, 2036.
- P1 uses `51/92` of guided Q4 and `314/365` of the following calendar year.
- Subsequent anniversary periods use `51/365 + 314/365 = 1.000000`.
- All five R1-affected outcomes appear in the refute change log with their before-and-after values.
- Compare adopted no discrepancy, so it correctly added no outcome change-log row.
- Probabilities sum to exactly **1.000000000000**.
- IDs and names are present and unique.
- Priority O5 → O4 → O3 → O2 removes pairwise overlap.
- Residual O1 covers every future that does not meet a higher-priority test.
- Cross-cutting shocks remain assigned by their observed business consequence.

The previously disclosed R6 terminal-NWC uncertainty remains an existing refute-ledger limitation, not a new review finding. It was not applied and is not duplicated as a V-ledger row.

## Weighted-value and JSON checks

Using unrounded rebuilt values:

`0.49×93.007047924 + 0.20×114.691556010 + 0.24×70.259605472 + 0.05×86.069663022 + 0.02×0 = 89.677553149`

Using the two-decimal values printed in the final table:

`0.49×93.01 + 0.20×114.69 + 0.24×70.26 + 0.05×86.07 + 0.02×0.00 = 89.678800`

Both round to **$89.68**.

The final JSON:

- Parses successfully.
- Contains five objects.
- Has five unique IDs.
- Encodes probabilities and fair values as numbers.
- Sums probabilities to 1.000000000000.
- Recomputes a two-decimal weighted value of $89.68.
- Matches the final table exactly.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Adaptive through-cycle operation | 49% | **$93.01** |
| O2 | Active-adult share capture | 20% | **$114.69** |
| O3 | High-cost land reset | 24% | **$70.26** |
| O4 | Construction-claims disruption | 5% | **$86.07** |
| O5 | Capital restructuring | 2% | **$0.00** |

**Weighted fair value: $89.68 per share**

## Ledger

No review-stage findings were added.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {
    "id": "O1",
    "name": "Adaptive through-cycle operation",
    "description": "Pulte adjusts price, pace, starts, options and land spending through a cyclical market without triggering a qualifying land, claims or financing break.",
    "probability": 0.49,
    "fair_value": 93.01
  },
  {
    "id": "O2",
    "name": "Active-adult share capture",
    "description": "Del Webb and Explore community rollout converts controlled land and aging-buyer demand into sustained active-adult mix and share gains.",
    "probability": 0.20,
    "fair_value": 114.69
  },
  {
    "id": "O3",
    "name": "High-cost land reset",
    "description": "Affordability and resale competition make owned and optioned land uneconomic, forcing incentives, impairments, abandonment and lower reinvestment.",
    "probability": 0.24,
    "fair_value": 70.26
  },
  {
    "id": "O4",
    "name": "Construction-claims disruption",
    "description": "Long-tail construction or site defects create material adverse reserve development and remediation costs while the company remains solvent.",
    "probability": 0.05,
    "fair_value": 86.07
  },
  {
    "id": "O5",
    "name": "Capital restructuring",
    "description": "A housing, credit, claims or operating shock prevents ordinary refinancing or payment and impairs the existing common claim.",
    "probability": 0.02,
    "fair_value": 0.00
  }
]
```