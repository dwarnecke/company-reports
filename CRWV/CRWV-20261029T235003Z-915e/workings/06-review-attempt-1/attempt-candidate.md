# CRWV final model review

**Valuation date:** October 29, 2026  
**Review cutoff:** October 29, 2026, 8:59:07 p.m. CDT  
**Units:** dollars in millions except per-share values

## Result

No valuation, probability, or outcome correction is needed. An independent rebuild of O1—the only outcome changed by Refute—reproduces **$73.49 per share**. Compare applied no model changes. The exact probability-weighted value is **$22.046470**, which rounds to **$22.05 per share**.

Two presentation errors were fixed without economic effect:

- O4 removed 20% of then-current RPO at P2, equal to 19.14% of opening RPO. It remains above the 15% threshold.
- A Refute calculation heading now says `g / NOPAT reinvestment rate` instead of `g / rate`.

Calculations are reproducible in [review_calc.ps1](</C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CRWV-20261029T235003Z-915e/review_calc.ps1>).

## Recomputed changed outcome: O1 Platform scale

The unchanged baseline also reproduces: revenue $7,590; common net income $(1,928); D&A $3,991; cash capex $20,566; working-capital investment $(3,680); other reinvestment $842; and owner cash $(15,665).

| P | End date | Revenue | EBIT | D&A | Interest | Tax | NI common | Capex | WC investment | Other reinvestment | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 21,375.000 | 2,565.000 | 8,977.500 | 3,287.778 | 213.750 | (936.528) | 30,000.000 | (1,000.000) | 427.500 | (21,386.528) |
| 2 | 2028-10-29 | 33,000.000 | 5,940.000 | 11,550.000 | 3,034.872 | 290.513 | 2,614.615 | 32,000.000 | (1,000.000) | 495.000 | (17,330.385) |
| 3 | 2029-10-29 | 46,010.000 | 10,122.200 | 13,803.000 | 2,781.966 | 1,101.035 | 6,239.199 | 30,000.000 | 1,000.000 | 460.100 | (11,417.901) |
| 4 | 2030-10-29 | 59,640.000 | 14,910.000 | 14,910.000 | 2,613.362 | 2,213.395 | 10,083.243 | 28,000.000 | 2,000.000 | 477.120 | (5,483.877) |
| 5 | 2031-10-29 | 69,700.000 | 18,819.000 | 15,334.000 | 2,444.758 | 3,438.591 | 12,935.651 | 25,000.000 | 3,000.000 | 487.900 | (218.249) |
| 6 | 2032-10-29 | 75,200.000 | 21,056.000 | 15,040.000 | 2,318.305 | 3,934.916 | 14,802.779 | 23,000.000 | 4,000.000 | 451.200 | 2,391.579 |
| 7 | 2033-10-29 | 80,185.000 | 22,451.800 | 14,433.300 | 2,318.305 | 4,228.034 | 15,905.461 | 21,000.000 | 4,000.000 | 400.925 | 4,937.836 |
| 8 | 2034-10-29 | 84,240.000 | 22,744.800 | 14,320.800 | 2,318.305 | 4,289.564 | 16,136.931 | 20,000.000 | 2,000.000 | 421.200 | 8,036.531 |
| 9 | 2035-10-29 | 87,962.500 | 22,166.550 | 14,074.000 | 2,318.305 | 4,168.131 | 15,680.114 | 19,000.000 | 1,000.000 | 439.813 | 9,314.301 |
| 10 | 2036-10-29 | 90,860.000 | 22,715.000 | 13,629.000 | 2,318.305 | 4,283.306 | 16,113.389 | 19,001.000 | 457.000 | 454.300 | 9,830.089 |

### Terminal and valuation reconciliation

| Item | Recomputed amount |
|---|---:|
| Terminal revenue | 93,585.800 |
| Terminal EBIT / NOPAT / NI | 23,396.450 / 18,483.196 / 16,651.735 |
| Terminal D&A / WC investment / other reinvestment | 14,037.870 / (136.290) / 467.929 |
| Old net reinvestment / owner cash | 5,864.799 / 10,786.936 |
| Old `g / NOPAT-reinvestment rate` | 9.4546% |
| Corrected net reinvestment / capex / owner cash | 6,040.260 / 19,746.491 / 10,611.475 |
| Corrected `g / NOPAT-reinvestment rate` | 9.1800% |
| P10 discount factor | 2.406750 |
| PV of P1–P10 owner cash | (30,527.898) |
| Corrected terminal value / PV | 171,706.708 / 71,343.821 |
| Excess assets / exercise proceeds | 3,854.000 / 50.358 |
| Final O1 equity / per share | 44,720.281 / **$73.49** |

| Applied finding | O1 before | O1 after | O1 effect | Weighted effect |
|---|---:|---:|---:|---:|
| Enforce terminal return on new capital at the hurdle using NOPAT | $75.34 | $73.41 | $(1.94) | $(0.58) |
| Add exercise proceeds for options and warrants already in gross shares | $73.41 | $73.49 | $0.08 | $0.02 |
| Net applied correction | $75.34 | **$73.49** | **$(1.86)** | **$(0.56)** |

The first correction matches the no-structural-moat finding and terminal-return policy. The second matches 24 million options at $1.84 and 4 million warrants at $1.5495.

## Outcome and partition checks

- Probability sum: `0.30 + 0.27 + 0.24 + 0.12 + 0.07 = 1.000000`.
- Weighted value: `0.30 × 73.488234 = 22.046470`, or **$22.05**.
- Every outcome has an ID, unique name, probability, and value.
- O1 appears in the Refute change log with both before-and-after steps. Compare adopted no discrepancy.
- O5 remains first and absorbing; O4 is second and absorbing; O3 is tested next; O1 follows; O2 receives every residual future.
- Priority makes assigned outcomes mutually exclusive, and the O2 residual makes the set exhaustive.
- The representative schedules remain assigned to O1, O2, O3, O4, and O5 respectively.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform scale | 0.30 | **$73.49** |
| O2 | Contract runoff | 0.27 | **$0.00** |
| O3 | Capital treadmill | 0.24 | **$0.00** |
| O4 | Delivery reset | 0.12 | **$0.00** |
| O5 | Restructuring | 0.07 | **$0.00** |

**Weighted fair value: $22.05 per share.**

## Fixed

| Where | Error | Before → after |
|---|---|---|
| O4 partition summary | Removal denominator mislabeled; assignment unaffected | 20.00% of opening RPO → 20.00% of then-current RPO, equal to 19.14% of opening RPO |
| Refute workings header | Ambiguous denominator label | `g / rate` → `g / NOPAT reinvestment rate` |

## Left as is

| Problem | Signed per-share effect |
|---|---|
| $3,854 excess assets are dated June 30 rather than the valuation date | O1 $(6.33), weighted $(1.90), conservative zero-excess-assets **bound** |
| Federal NOL use remains limited by unavailable Section 382 details | O1 +$0.66, weighted +$0.20, full-use **estimate** |
| PP&E balance-increase proxy exceeds TTM cash capex, but the PP&E-payable/OEM-debt roll is unavailable | If the entire $13,470.888 gap were incremental owner-funded P1 capex: O1 $(20.28), weighted $(6.08), conditional one-time **estimate** |
| Oppenheimer liquidation residual lacks a primary asset appraisal and priority waterfall | O5 +$6.57, weighted +$0.46 if the reported $4 billion residual were fully available to common, **estimate** |

```json
[
  {
    "id": "O1",
    "name": "Platform scale",
    "description": "CoreWeave delivers contracted capacity, diversifies customers and reaches sustained positive owner cash flow at scale.",
    "probability": 0.30,
    "fair_value": 73.49
  },
  {
    "id": "O2",
    "name": "Contract runoff",
    "description": "Existing contracts convert, but weaker renewals and pricing lead to gradual revenue and capacity runoff.",
    "probability": 0.27,
    "fair_value": 0.00
  },
  {
    "id": "O3",
    "name": "Capital treadmill",
    "description": "Capacity and revenue expand, but continued capital intensity and external funding prevent durable positive owner cash flow.",
    "probability": 0.24,
    "fair_value": 0.00
  },
  {
    "id": "O4",
    "name": "Delivery reset",
    "description": "Material contract removals or power-delivery misses force a prolonged operating reset without a creditor-control event.",
    "probability": 0.12,
    "fair_value": 0.00
  },
  {
    "id": "O5",
    "name": "Restructuring",
    "description": "A default, restructuring, liquidation or equivalent creditor-control event leaves current common equity with no recovery.",
    "probability": 0.07,
    "fair_value": 0.00
  }
]
```