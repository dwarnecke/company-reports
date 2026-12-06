# Honeywell Aerospace Inc. — Review stage

No errors require fixing. The independent rebuild reproduces the Refute-corrected schedules and values, while Compare made no subsequent valuation changes. No schedules are reprinted because none changed.

Sources were re-opened November 15, 2026 at 03:11 CST.

## Applied-finding verification

- **R1 — Trademark:** The contract requires 59 monthly `$18.75 million` payments ending May 19, 2031. Seven payments fall in forecast period 5, giving `$131.25 million`, not `$225 million`. [Trademark License Agreement, §2.11(a)](https://www.sec.gov/Archives/edgar/data/773840/000077384026000084/exhibit102-trademarklicens.htm) `[F]`
- **R2 — Dividend:** The `$0.40` dividend was payable to November 13 record holders, so it was no longer attributable to a November 15 purchaser. The estimated liability is `317.031836 million × $0.40 = $126.812734 million`; corrected excess assets are `$431.187266 million`. [Q3 Form 10-Q, Note 18 p. 32](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) `[F/D]`
- **R3 — Pension asset:** U.S. plan assets of `$9.060 billion` less obligations of `$6.177 billion` reproduce the `$2.883 billion` restricted net pension asset. Corrected operating invested capital is `$12.809B−$2.883B=$9.926B`, and `L=$15.856B/$9.926B=159.742091%`. [Q3 Form 10-Q, Note 15 pp. 24–25](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) `[F/D]`
- **R4 — Debt presentation:** Principal is `$16.005 billion`; carrying debt after `$149 million` issuance costs is `$15.856 billion`. Principal correctly drives interest while carrying debt drives the operating balance sheet. [Q3 Form 10-Q, Note 9 pp. 17–18](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm) `[F]`

The independently reproduced sequential effects are:

| Finding | O1 | O2 | O3 | O4 | Weighted |
|---|---:|---:|---:|---:|---:|
| R1 | +$0.147680 | +$0.147680 | +$0.147680 | +$0.147680 | +$0.146203 |
| R2 | −$0.399159 | −$0.399159 | −$0.399159 | −$0.399159 | −$0.395167 |
| R3 | +$5.188325 | +$4.064056 | +$4.341983 | +$1.245450 | +$4.219138 |
| R4 | $0.00 | $0.00 | $0.00 | $0.00 | $0.00 |

These reproduce the Refute ledger to its stated precision.

## Independent recomputation

The untouched TTM baseline also reproduces: revenue `$18.026 billion`, common net income `$2.028 billion`, D&A `$464 million`, capex `$560 million`, and core working-capital investment `$24 million`.

| Outcome | Earlier corrected value | Review recomputation | Difference | PV explicit | PV terminal |
|---|---:|---:|---:|---:|---:|
| O1 | $209.0191763314 | $209.0191763314 | $0.0000000000 | $28,532.93 | $37,441.27 |
| O2 | 168.5040740612 | 168.5040740612 | effectively zero¹ | 23,813.61 | 29,288.95 |
| O3 | 108.1271943826 | 108.1271943826 | 0.0000000000 | 14,371.71 | 19,549.12 |
| O4 | 25.9246769688 | 25.9246769688 | 0.0000000000 | 4,180.35 | 3,624.73 |
| O5 | 0.00 | 0.00 | 0.00 | — | — |

¹ O2 differs by `−0.00000000000000000000000001`, a decimal operation-order artifact with no economic or rounding effect.

Additional checks:

- Period 1 ends November 15, 2027; period 10 ends November 15, 2036.
- Every operating-balance-sheet check equals zero in every period.
- O5 independently gives an unfloored `−$5.824722` per share; the common-equity floor produces `$0.00`.
- Probabilities sum to exactly `1.000000000`.
- Unrounded weighted value is `$157.7434630978`, which rounds to `$157.74`.
- Using the cent-rounded final values gives `$157.7420`, also rounding to `$157.74`.
- The final JSON parses, contains five objects, has exactly `name`, `probability` and `fair_value`, and matches the table.

The independent audit script is [06-review-final-audit.ps1](C:/Users/Dylan/projects/company-reports/HONA/HONA-20261115T074401Z-3278/workings/06-review-final-audit.ps1), SHA-256 `3C36F69C2E3376DB95DDFC3F5F7FDCFC9D9F6CFDD7187F479F9AD1C7BE126F94`.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | 25% | $209.02 |
| O2 | Installed-base conversion | 49% | $168.50 |
| O3 | Supplier trap | 20% | $108.13 |
| O4 | Franchise erosion | 5% | $25.92 |
| O5 | Debt restructuring | 1% | $0.00 |

**Weighted fair value: $157.74**

**Ledger:** No rows. No calculation, transcription or formula errors were found, and no larger unsupported problem was left unchanged.

```json
[
  {"name": "Platform compounding", "probability": 0.25, "fair_value": 209.02},
  {"name": "Installed-base conversion", "probability": 0.49, "fair_value": 168.50},
  {"name": "Supplier trap", "probability": 0.20, "fair_value": 108.13},
  {"name": "Franchise erosion", "probability": 0.05, "fair_value": 25.92},
  {"name": "Debt restructuring", "probability": 0.01, "fair_value": 0.00}
]
```