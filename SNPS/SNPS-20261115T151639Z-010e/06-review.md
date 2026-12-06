# SNPS — Final review

The corrected model recomputes without valuation changes. All five outcome values, the two applied refute effects, the probability total and weighted value reproduce.

One documentation error was fixed: the refute-stage change log omitted R4’s outcome-boundary clarification. It had no numerical effect.

Calculations are reproduced in [06-review-audit.ps1](C:/Users/Dylan/projects/company-reports/SNPS/SNPS-20261115T151639Z-010e/workings/06-review-audit.ps1). Sources were re-opened November 15, 2026 at approximately 10:39 CST.

## Applied-finding verification

### R1 — Excess assets

The touched baseline recomputes as:

`$3,606.286 cash + $1.383 investments − $1,500.000 minimum operating cash = $2,107.669`

The reported balances appear in the [Synopsys July 2026 Form 10-Q, balance sheet, p. 1](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm). The [October 5 Form 8-K Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/883241/000119312526413359/d830308dex991.htm) confirms the subsequent $1 billion ASR and 1.735 million initial share delivery, but does not disclose a valuation-date cash balance. Restoring the policy-required research amount therefore remains supported.

Effect in every outcome:

`($2,107.669 − $1,692.552260) / 190.684646 shares = +$2.176980 per share`

### R3 — O5 margin phasing

The filing confirms:

- EDA subscription contracts generally last two to three years.
- Recognized revenue generally results from earlier selling efforts, so customer-spending changes do not affect revenue immediately.
- July backlog was $10.9 billion, with approximately 49% excluding flexible-spending commitments expected within twelve months.

See [Synopsys July 2026 Form 10-Q, MD&A “Business Summary” and Note 5](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm). The filing also cautions that backlog is not itself predictive of future sales; R3 relies primarily on contract duration and ratable recognition, with backlog as corroborating timing evidence.

The 15.443% Period-1 normalized margin reproduces from the filing’s income statement and segment reconciliation:

`($357.491 operating income + $2.164 restructuring + $22.850 transaction costs) / $2,476.822 revenue = 15.443%`

Management’s FY2027 GAAP operating-margin midpoint is 20.7%, with 0.7% restructuring. See [Synopsys 2026 Investor Day, FY2027 targets and operating-margin reconciliation](https://news.synopsys.com/2026-09-30-Synopsys-Details-Growth-Strategy-and-Long-term-Financial-Model-at-2026-Investor-Day).

The exact 13% and 11% Period-2/3 margins remain disclosed judgments, but the primary evidence supports delayed rather than immediate deterioration. The effect reproduces as **+$2.594129 in O5** and **+$0.207530 weighted**.

### R4 — Outcome boundaries

The priority ordering now prevents overlapping tails: O5 first, then O1, O2, O4 and residual O3. Values and probabilities were deliberately unchanged. The correction was applied in the refute narrative and ledger but omitted from its change log.

Corrected missing change-log row:

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R4 | O1–O5 outcome boundaries clarified | O1 20%→20%; O2 18%→18%; O3 37%→37%; O4 17%→17%; O5 8%→8% | O1 $355.05→$355.05; O2 $276.12→$276.12; O3 $218.15→$218.15; O4 $125.17→$125.17; O5 $50.09→$50.09; weighted $226.71→$226.71 |

Compare applied no discrepancies, so it introduced no additional schedule requiring recomputation.

## Timing and valuation recomputation

The date differences reproduce **350 days** from November 15, 2026 to October 31, 2027 and **15 days** thereafter to November 15, totaling 365 days.

Only valuation rows changed under R1; O1–O4 operating schedules did not. Every final value below was rebuilt from its segment drivers, owner-cash bridge, debt roll-forward, repeated-decimal discount factors and terminal value.

| ID | Explicit PV | Terminal owner cash | Terminal value | PV terminal | Excess assets | Equity value | Per-share value | Prior corrected value | Difference |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 25,584.216 | 6,041.834 | 99,700.235 | 40,010.681 | 2,107.669 | 67,702.566 | $355.049910 | $355.049910 | $0.000000 |
| O2 | 21,253.898 | 4,641.891 | 72,985.700 | 29,289.877 | 2,107.669 | 52,651.444 | $276.117900 | $276.117900 | $0.000000 |
| O3 | 18,127.210 | 3,492.190 | 53,234.605 | 21,363.569 | 2,107.669 | 41,598.447 | $218.153103 | $218.153103 | $0.000000 |
| O4 | 11,423.646 | 1,818.399 | 25,756.361 | 10,336.280 | 2,107.669 | 23,867.595 | $125.167891 | $125.167891 | $0.000000 |
| O5 | 5,439.627 | 377.415 | 4,992.256 | 2,003.441 | 2,107.669 | 9,550.737 | $50.086554 | $50.086554 | $0.000000 |

## Changed O5 schedule

Only the three periods modified by R3 are reprinted.

| Period | Margin before | Margin after | Revenue | Net income before | Net income after | Owner cash before | Owner cash after | PV before | PV after |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12.000% | 15.443% | 10,450.419 | 613.760 | 919.630 | 1,475.325 | 1,781.195 | 1,346.591 | 1,625.772 |
| 2 | 11.000% | 13.000% | 10,463.100 | 532.046 | 709.919 | 1,220.647 | 1,398.520 | 1,016.918 | 1,165.104 |
| 3 | 10.000% | 11.000% | 10,535.521 | 447.447 | 535.946 | 928.156 | 1,016.654 | 705.772 | 773.067 |

## Final checks

- Probability total: **1.000000**, within `1e-9`.
- Exact weighted value: **$226.713318**.
- Weighted value from table-rounded outcome values: **$226.713200**.
- Both round to **$226.71**.
- Every outcome has an ID, name, probability and value.
- R1 and R3’s numerical changes appear in the refute change log; R4’s omitted zero-value row is supplied above.
- The final JSON parses as five objects with exactly `name`, `probability` and `fair_value`, and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Converged platform | 20% | $355.05 |
| O2 | IP royalty engine | 18% | $276.12 |
| O3 | Durable franchise | 37% | $218.15 |
| O4 | Integration overreach | 17% | $125.17 |
| O5 | Toolchain commoditization | 8% | $50.09 |

**Weighted fair value: $226.71 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The refute-stage change log omitted applied finding R4 even though R4 clarified the O1–O5 outcome hierarchy. Its ledger and narrative showed that probabilities and modeled paths were unchanged. Added the missing change-log row above. | Confirmed and fixed | Yes | O1 $0.00; O2 $0.00; O3 $0.00; O4 $0.00; O5 $0.00; weighted $0.00 |

```json
[
  {"name": "Converged platform", "probability": 0.20, "fair_value": 355.05},
  {"name": "IP royalty engine", "probability": 0.18, "fair_value": 276.12},
  {"name": "Durable franchise", "probability": 0.37, "fair_value": 218.15},
  {"name": "Integration overreach", "probability": 0.17, "fair_value": 125.17},
  {"name": "Toolchain commoditization", "probability": 0.08, "fair_value": 50.09}
]
```