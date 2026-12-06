# TSLA — Final review

No errors required correction. Refute’s applied changes reproduce, Compare adopted no changes, and the final outcome table and JSON are internally consistent.

The complete audit is reproducible in [06-review-final.ps1](</C:/Users/Dylan/projects/company-reports/TSLA/TSLA-20261111T225602Z-2387/workings/06-review-final.ps1>), SHA-256 `D9AEEB93476F22D34F20C8F83F6941DAC4BABDF18130EB34E8C453681452405A`.

## Recalculation results

The touched TTM baseline independently recomputed as:

| Line | Calculation | Result |
|---|---|---:|
| Revenue | 94,827 + 78,669 − 69,926 | $103,570m |
| Common net income | 3,794 + 2,378 − 2,954 | $3,218m |
| D&A | 6,148 + 5,061 − 4,505 | $6,704m |
| Capex | 8,527 + 13,014 − 6,134 | $15,407m |
| Working-capital investment | (642) + (4,368) − (856) | $(4,154)m |
| SBC expense | 2,825 + 3,346 − 1,871 | $4,300m |
| Net borrowing | 40 + 880 − (566) | $1,486m |
| Owner cash | 3,218 + 6,704 − 15,407 − (−4,154) + 1,486 | **$155m** |

For O1–O6, every annual discount factor was rebuilt through repeated decimal multiplication. Explicit PVs equal the sum of the ten discounted owner-cash flows, terminal cash is already period 11 cash, and:

`TV at period 10 = period-11 owner cash / (9.39% − 4.00%)`.

All operating balance sheets close with a maximum error of zero, and every terminal RONIC equals 9.39%.

O7 recomputes to an unfloored **$(5.044680)** per share and therefore remains **$0.00** after the common-equity floor.

No schedules are reprinted because Review changed none.

## Applied-finding checks

- **R1 confirmed:** The Weigh outcome definitions require settled owner-cash margins of at least 12.5% for O2, 8.0% for O3, 5.0% for O4 and 5.1% for O5. The revised schedules reach those floors while terminal RONIC remains equal to the hurdle rate. [Weigh outcome definitions](</C:/Users/Dylan/projects/company-reports/TSLA/TSLA-20261111T225602Z-2387/02-weigh.md:229>)

- **R2 confirmed:** Tesla reported $2,665m of automotive ABS notes at 3.03%–5.82%, $651m of energy ABS notes at 5.08%–6.35%, and $256m of finance-lease liabilities. The 2025 10-K reports a 4.7% finance-lease discount rate. Midpoint calculation gives `2,665×4.425% + 651×5.715% + 256×4.7% = $167.1629m`. [Q3 10-Q, Note 8, pp. 19–20](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm); [2025 10-K, lease note p. 76](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm)

- **R3 confirmed:** `117,430×42/365 = $13,512.493m`, or $13,512.5m to the displayed precision. The annual O4 schedule already used $117,430m, so the correction remains presentational with no valuation effect. [Refute finding R3](</C:/Users/Dylan/projects/company-reports/TSLA/TSLA-20261111T225602Z-2387/04-refute.md:47>)

The exact progression reproduces:

| Outcome | Original model | After R2 | Final after R1 | Exact final |
|---|---:|---:|---:|---:|
| O1 | $30.424653 | $30.035176 | $30.035176 | $30.035176 |
| O2 | $81.353874 | $80.964397 | $98.031462 | $98.031462 |
| O3 | $64.713775 | $64.324298 | $70.642415 | $70.642415 |
| O4 | $44.423493 | $44.034016 | $46.972214 | $46.972214 |
| O5 | $30.424653 | $30.035176 | $31.807280 | $31.807280 |
| O6 | $10.480733 | $10.053347 | $10.053347 | $10.053347 |
| O7 | $0.00 | $0.00 | $0.00 | $0.00 |

The Refute change log contains all seven R2 entries, all four R1 entries and the O4 R3 entry. Compare correctly records no adopted discrepancy.

## Integrity checks

- Probabilities sum to exactly `1.000000000000`.
- IDs O1–O7 are present and unique.
- Exact weighted value: **$47.728131603**.
- Weighted value using displayed two-decimal outcome values: **$47.728300000**.
- Both round to **$47.73**.
- The JSON parses as seven objects with exactly `id`, `name`, `description`, `probability` and `fair_value`.
- JSON probabilities and values match the table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | SpaceX combination | 15% | **$30.04** |
| O2 | Autonomy network | 23% | **$98.03** |
| O3 | Robot labor | 5% | **$70.64** |
| O4 | Vehicle revival | 17% | **$46.97** |
| O5 | Energy engine | 25% | **$31.81** |
| O6 | Commodity squeeze | 12% | **$10.05** |
| O7 | Funding rupture | 3% | **$0.00** |

**Weighted fair value: $47.73 per share**

## Ledger

No Review findings were added; nothing required fixing.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {"id":"O1","name":"SpaceX combination","description":"Tesla and SpaceX close a fair-exchange combination before distress, and TSLA holders receive a claim on the combined entity while Tesla legacy operations continue.","probability":0.15,"fair_value":30.04},
  {"id":"O2","name":"Autonomy network","description":"Standalone Tesla scales regulated unsupervised ride service across major markets and fleet and software cash flows settle at a 12.5% to 18.0% owner-cash margin.","probability":0.23,"fair_value":98.03},
  {"id":"O3","name":"Robot labor","description":"Optimus achieves repeat external deployments and commercial manufacturing scale while autonomy does not become Tesla primary cash engine.","probability":0.05,"fair_value":70.64},
  {"id":"O4","name":"Vehicle revival","description":"Affordable vehicles, Semi and supervised FSD restore utilization and vehicle and software cash economics without transformative autonomy or robotics.","probability":0.17,"fair_value":46.97},
  {"id":"O5","name":"Energy engine","description":"Megapack, Powerwall, grid services and data-center storage become the main incremental cash engine while automotive remains mature.","probability":0.25,"fair_value":31.81},
  {"id":"O6","name":"Commodity squeeze","description":"Vehicle and software differentiation erodes, energy cannot offset pricing and capex pressure, and Tesla remains solvent while cutting investment toward maintenance.","probability":0.12,"fair_value":10.05},
  {"id":"O7","name":"Funding rupture","description":"Losses and investment consume liquidity before a durable cash engine emerges, causing default, restructuring or a coercive recapitalization with no modeled common recovery.","probability":0.03,"fair_value":0.00}
]
```