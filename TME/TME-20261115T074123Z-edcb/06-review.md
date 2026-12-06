# TME — Review stage

No error needs fixing. The independent rebuild exactly reproduces all Refute-stage corrected values; Compare changed no outcomes. No schedules are reprinted because Review made no schedule changes.

Calculations and JSON validation are in [06-review-recompute.ps1](/C:/Users/Dylan/projects/company-reports/TME/TME-20261115T074123Z-edcb/workings/06-review-recompute.ps1).

## Recalculation

| Outcome | Earlier corrected value | Review recomputation | Difference |
|---|---:|---:|---:|
| O1 | $18.2763681270 | $18.2763681270 | $0.000000 |
| O2 | $14.1305262962 | $14.1305262962 | $0.000000 |
| O3 | $10.6321937593 | $10.6321937593 | $0.000000 |
| O4 | $9.4594022578 | $9.4594022578 | $0.000000 |

Checks:

- Period 1 remains November 16, 2026–November 15, 2027; P10 ends November 15, 2036.
- Every operating balance sheet balances exactly.
- Probabilities total `1.00`, within `1e-9`.
- Exact weighted value is `$14.1690502159`, which rounds to **$14.17**.
- Weighting the displayed two-decimal outcome values gives `$14.1692`, also **$14.17**.
- Every outcome has an ID, unique name, probability and value.
- R1 changed all outcome values and appears in the Refute change log; R2, R3 and R6 correctly record zero central-value effects.
- Compare adopted no discrepancies, so its empty valuation change log is consistent.
- The final JSON parses, contains four objects and exactly the fields `name`, `probability` and `fair_value`, and matches the table.

## Applied-finding checks

R1 is supported by the prospectus capitalization table: actual June debt was RMB16,529 million and as-adjusted debt was RMB23,259 million. [TME September 2026 prospectus, p.S-26](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm). The independently reproduced effects are:

| Outcome | R1 effect |
|---|---:|
| O1 | +$0.033514 |
| O2 | +$0.025038 |
| O3 | +$0.017173 |
| O4 | +$0.017173 |
| Weighted | **+$0.025027** |

R2’s corrected P5-ratio sensitivity and isolated effects reproduce:

| Outcome | Correct sensitivity | Isolated R2 effect |
|---|---:|---:|
| O1 | $30.9066 | +$0.0398 |
| O2 | $15.6787 | −$0.0634 |
| O3 | $10.6761 | −$0.0643 |
| O4 | $9.1571 | −$0.0245 |
| Weighted effect | — | **−$0.0373** |

R3 remains supported. TME describes the licences as required operating permissions, while NetEase describes the same online-music permitting regime; Guangzhou’s register shows Kugou’s licence was renewed through September 30, 2028. These are regulatory prerequisites rather than demonstrated exclusive grants. [TME 2025 Form 20-F, Item 4, pp.80–89](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [NetEase 2025 Form 20-F, pp.103–104](https://www.hkexnews.hk/listedco/listconews/sehk/2026/0415/2026041501212.pdf), [Guangzhou regulator, row 59](https://wglj.gz.gov.cn/gkmlpt/content/11/11008/post_11008637.html). Its signed value effect remains $0.00 because no terminal excess return relies on licence exclusivity.

R6 also reproduces: each membership volume-index and price/mix-index product recreates the predetermined membership-revenue schedule, with maximum decimal error below `7e-24`. The bookkeeping re-description has no valuation effect.

Sources were re-opened November 15, 2026 at approximately 3:06–3:09 a.m. CST.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Ecosystem flywheel | 0.24 | **$18.28** |
| O2 | Premium defense | 0.50 | **$14.13** |
| O3 | Traffic displacement | 0.22 | **$10.63** |
| O4 | Operating restriction | 0.04 | **$9.46** |

**Weighted fair value: $14.17 per ADS**

## Ledger

No rows. Review found no error requiring correction and no larger unsupported applied change.

```json
[
  {"name":"Ecosystem flywheel","probability":0.24,"fair_value":18.28},
  {"name":"Premium defense","probability":0.50,"fair_value":14.13},
  {"name":"Traffic displacement","probability":0.22,"fair_value":10.63},
  {"name":"Operating restriction","probability":0.04,"fair_value":9.46}
]
```