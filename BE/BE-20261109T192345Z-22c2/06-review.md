# Review — Bloom Energy

No errors require correction, and no larger unsupported applied change remains. Refute’s corrected values stand; Compare made no valuation or probability changes. No schedules are reprinted because this review changed none.

The independent decimal-arithmetic rebuild is in [06-review-final.ps1](/C:/Users/Dylan/projects/company-reports/BE/BE-20261109T192345Z-22c2/workings/06-review-final.ps1:1).

## Recalculation checks

| Outcome | PV P1–P10 | PV P11–P300 | Unfloored/share | Recomputed/share | Prior/share |
|---|---:|---:|---:|---:|---:|
| O1 | $12,484.825 | $16,041.658 | $92.2947 | $92.2947 | $92.2947 |
| O2 | 3,480.183 | 1,527.964 | 19.9726 | 19.9726 | 19.9726 |
| O3 | (356.281) | (102.235) | 3.1618 | 3.1618 | 3.1618 |
| O4 | (3,330.951) | (933.914) | (8.5432) | 0.0000 | 0.0000 |
| O5 | (2,788.191) | — | (4.0023) | 0.0000 | 0.0000 |

The differences from the previously printed four-decimal figures are below $0.00005 per share and arise solely from displaying rounded prior values. Maximum balance-sheet error is zero. The maximum omitted post-P300 tail bound is below $0.000003 per share.

The applied Refute effects also reproduce:

| Finding | O1 | O2 | O3 | O4 | O5 | Weighted |
|---|---:|---:|---:|---:|---:|---:|
| R1 | −$2.6234 | −$0.2348 | +$0.0360 | $0 | $0 | −$1.1265 |
| R2 | +0.0439 | +0.1107 | +0.1498 | 0 | 0 | +0.0773 |
| R3 | −0.1267 | −0.0374 | −0.0072 | 0 | 0 | −0.0648 |
| R4 | −0.0540 | −0.0551 | −0.0689 | 0 | 0 | −0.0505 |
| R5 | −0.2261 | −0.2261 | −0.2261 | 0 | 0 | −0.2012 |
| R8 sensitivity only | −5.4474 | −0.1680 | 0 | 0 | 0 | −2.2378 |

The [Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm), re-opened November 9, 2026 at 15:10 CST, continues to support the applied classifications:

- Balance sheet and Note 9: $42.783 million current plus $142.212 million noncurrent financing obligations equals $184.995 million; Note 9 identifies the managed-services and related asset economics supporting R2.
- Balance sheet: $30.233 million NCI supports R3.
- Note 8 debt table: $2,525.721 million principal versus $2,476.449 million carrying value supports R4.
- Note 3: the $90.967 million current Oracle consideration asset is amortized as contra-revenue as systems are delivered, supporting R5’s labeled timing estimate.
- Note 3 Contract Balances reports aggregate contract assets and customer deposits, supporting R7’s corrected working-capital description.
- R1 and R8 are reproduced formula corrections and require no outside assumption.

The probability total is exactly **1.000000000**. IDs and names are unique; every changed value appears in Refute’s change log. The sequential partition remains exclusive and exhaustive: O5 distress is tested first, then O4 internal impairment, O3 external permission failure, O1 platform success, and O2 receives every residual future.

The JSON was generated from the same final objects, parsed back successfully, and checked for unique IDs, numeric probabilities and fair values, table correspondence and probability total.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Power Platform | 40% | **$92.29** |
| O2 | Contract Harvest | 35% | **$19.97** |
| O3 | Permission Bottleneck | 14% | **$3.16** |
| O4 | Execution Impairment | 8% | **$0.00** |
| O5 | Restructuring | 3% | **$0.00** |

**Weighted fair value: $44.35 per share.** Full-precision calculation: $44.350919. The rounded table also gives \(0.40×92.29+0.35×19.97+0.14×3.16=\$44.3479\), which rounds to $44.35.

## Ledger

No findings; no rows added.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {
    "id": "O1",
    "name": "Power Platform",
    "description": "Bloom scales a diversified onsite-power platform, converts multiple repeat customers and sustains high manufacturing throughput.",
    "probability": 0.40,
    "fair_value": 92.29
  },
  {
    "id": "O2",
    "name": "Contract Harvest",
    "description": "Bloom harvests signed contracts but customer concentration and moderate repeat demand limit scale and mature owner-cash margins.",
    "probability": 0.35,
    "fair_value": 19.97
  },
  {
    "id": "O3",
    "name": "Permission Bottleneck",
    "description": "External permitting, interconnection and site constraints prevent contract demand from becoming operating capacity at scale.",
    "probability": 0.14,
    "fair_value": 3.16
  },
  {
    "id": "O4",
    "name": "Execution Impairment",
    "description": "Bloom-specific execution, supply or product failures delay capacity, damage economics and keep owner-cash margins impaired.",
    "probability": 0.08,
    "fair_value": 0.00
  },
  {
    "id": "O5",
    "name": "Restructuring",
    "description": "Liquidity and operating deterioration culminate in a qualifying default or restructuring with no common-equity recovery.",
    "probability": 0.03,
    "fair_value": 0.00
  }
]
```