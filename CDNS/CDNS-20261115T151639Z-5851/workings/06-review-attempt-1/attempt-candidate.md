# CDNS Review — 15 November 2026

No errors require correction, and no larger unsupported problem was found. The independently rebuilt schedules exactly reproduce every Refute-adjusted outcome. Compare made no numerical outcome changes.

## Verification

The independent reconstruction used the outcome drivers directly, without importing Refute or Compare results.

- Opening operating working capital: **$84.197 million**
- Debt: **$2,633.242 million**
- Operating invested capital: **$8,820.280 million**
- Leverage share: **29.85440372%**
- Discount rate: **9.56%**
- Terminal growth: **3.80%**
- Diluted shares: **275.909 million**
- Timing: P1 ends 2027-11-15; P10 ends 2036-11-15
- Probability sum: **1.000000000000**

The filed balance sheet supports the working-capital and debt inputs. [Cadence September 2026 Form 10-Q, balance sheet, pp. 2–3](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm).

| ID | Refute/Compare value | Review recomputation | Difference | Explicit PV | Terminal value at P10 | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $166.844252277 | $166.844252277 | $0.000000000 | $16,985.806 | $70,668.127 | $28,359.812 |
| O2 | $109.346133701 | $109.346133701 | $0.000000000 | $12,088.850 | $43,339.384 | $17,392.519 |
| O3 | $66.673137382 | $66.673137382 | $0.000000000 | $8,046.645 | $24,073.323 | $9,660.860 |
| O4 | $39.681587566 | $39.681587566 | $0.000000000 | $5,836.203 | $11,024.130 | $4,424.091 |
| O5 | $67.460845412 | $67.460845412 | $0.000000000 | $7,317.302 | $26,432.297 | $10,607.540 |

No schedules are reprinted because none changed in Review.

## Applied-finding audit

- **R1 confirmed.** The original model charged `revenue × WC ratio` every year and accumulated that amount into the working-capital balance ([original model lines 190–196](C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261115T151639Z-5851/workings/03-model-dcf.ps1:190)). Rebuilding working capital as a target ending balance and investment as its annual change reproduces the corrected effects: O1 +$1.50, O2 +$1.87, O3 +$1.71, O4 +$0.67, O5 +$1.01, and weighted +$1.57 per share.

- **R2 confirmed.** The Weigh-stage bridge displayed zero mature net borrowing ([Weigh calculation line 60](C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261115T151639Z-5851/workings/02-weigh-outcomes.ps1:60)), while the numerical model already applied `L × net investment` ([model line 193](C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261115T151639Z-5851/workings/03-model-dcf.ps1:193)). The correction was therefore textual, with a reproduced numerical effect of $0.00.

- **Compare:** no discrepancy was applied, so there is no additional outcome, probability, or valuation edit to recheck.

Every R1-changed outcome appears in the Refute change log with its before-and-after value; R2 records its zero numerical change. The independent Review calculation is available in [06-review-verify.ps1](C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261115T151639Z-5851/workings/06-review-verify.ps1).

## JSON validation

The final JSON:

- Parses successfully.
- Is a bare array of five outcomes.
- Contains exactly `name`, `probability`, and `fair_value`.
- Matches the rounded outcome table.
- Excludes IDs, dates, currency, and weighted value as required.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agentic platform | 24% | $166.84 |
| O2 | Renewal engine | 43% | $109.35 |
| O3 | Acquisition treadmill | 15% | $66.67 |
| O4 | Open workflow shift | 10% | $39.68 |
| O5 | China decoupling | 8% | $67.46 |

**Weighted fair value: $106.43 per share.**

Exact calculation from unrounded schedules: **$106.427455034926**.  
Calculation from the rounded table: **$106.427400000000**.  
Both round to **$106.43**.

**Ledger:** No rows. Nothing was fixed or left unresolved by Review.

```json
[
  {"name":"Agentic platform","probability":0.24,"fair_value":166.84},
  {"name":"Renewal engine","probability":0.43,"fair_value":109.35},
  {"name":"Acquisition treadmill","probability":0.15,"fair_value":66.67},
  {"name":"Open workflow shift","probability":0.10,"fair_value":39.68},
  {"name":"China decoupling","probability":0.08,"fair_value":67.46}
]
```