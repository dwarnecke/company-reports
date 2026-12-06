# AUR — Final review

No error required correction, and no larger unsupported problem was found. All final values reproduce the Refute stage within $0.000000001 per share. Because no schedule changed, no schedules are reprinted.

Calculations and JSON validation are reproducible in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261109T213917Z-1d91/workings/06-review-final.ps1).

## Recalculation

The reported baseline independently recomputes to:

- Revenue $7 million.
- Net loss $933 million.
- D&A $31 million.
- Capex $100 million.
- Working-capital release $18 million.
- SBC $208 million.
- Owner cash flow: `−933 + 31 − 100 − (−18) = −$984 million`.

Using repeated decimal discount factors at 9.29%:

| Outcome | Explicit PV | Terminal value | Terminal PV | Unfloored per share | Final per share | Earlier value |
|---|---:|---:|---:|---:|---:|---:|
| O1 DaaS Platform | $1,202.606 | $2,481.518 | $1,020.735 | $1.041647 | **$1.041647** | $1.041647 |
| O2 Hybrid Operator | (1,668.668) | 1,799.443 | 740.174 | (0.435004) | **$0** | $0 |
| O3 Technology Retreat | (1,340.432) | 0 | 0 | (0.628000) | **$0** | $0 |
| O4 Capital Failure | (1,286.301) | — | — | (0.602639) | **$0** | $0 |

O1 terminal NOPAT is $230.533 million, terminal reinvestment is $49.630 million and terminal owner cash is $180.903 million. O2–O4 continue to bind at the zero common-equity floor.

## Applied-finding replay

The sequential O1 values reproduce every Refute effect:

| Step | O1 value | Incremental effect |
|---|---:|---:|
| Original model | $4.896278 | — |
| R1 terminal formula | 4.878921 | $(0.017358) |
| R2 no-moat fade | 1.014917 | (3.864003) |
| R3 invested-capital classification | 1.020753 | +0.005835 |
| R4 excess assets | 1.005378 | (0.015375) |
| R5 option dilution | **1.041647** | +0.036269 |

The source audit also holds:

- R2 is supported by Aurora’s undisclosed mix of issued and pending patents, stated IP erosion risks, the AUMOVIO agreement ending March 31, 2031, and Volvo’s multi-partner Aurora/Waabi strategy. [Aurora 2025 Form 10-K, IP and AUMOVIO sections](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm); [Volvo Business Update, pp. 24–26](https://www.volvogroup.com/content/dam/volvo-group/markets/master/investors/260327-volvo-group-business-update-post-2025-q4.pdf).
- R3 is supported by the $23 million earnout derivative liability and five million earnout shares. [Aurora Q3 2026 Form 10-Q, balance sheet and Note 7](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm).
- R4 is supported by $1.034 billion of September liquidity against approximately $250 million of guided Q4 cash use. [Aurora Q3 shareholder letter, pp. 12–14](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm).
- R5 is supported by 77 million options with a $2.26 weighted-average strike. The corrected $1.04 value leaves them out of the money. [Aurora Q3 2026 Form 10-Q, Note 6, p. 14](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm).
- R1 and R5 are reproduced calculation errors; R2–R4 are supported assumption corrections. R6 corrects a demonstrated partition gap.

Each applied R1–R6 finding appears in the Refute change log. Compare applied no findings.

## Final integrity checks

- Probability sum: `0.28 + 0.37 + 0.25 + 0.10 = 1.00`.
- Exact weighted value: `0.28 × $1.0416472071 = $0.2916612180`.
- Rounded-table weighted value: `0.28 × $1.04 = $0.2912`, also $0.29 to the cent.
- IDs are present and unique.
- Every outcome has a name, probability, operating path and value.
- The JSON parses; probabilities and fair values are numeric; its probability sum is 1.00; and it matches the rounded table.
- The partition remains exclusive and exhaustive: O4 is tested first, O3 second, O1 third, and O2 receives every residual future. Cross-cutting shocks are assigned according to their consequences.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | DaaS Platform | 28% | **$1.04** |
| O2 | Hybrid Operator | 37% | **$0.00** |
| O3 | Technology Retreat | 25% | **$0.00** |
| O4 | Capital Failure | 10% | **$0.00** |

**Weighted fair value: $0.29 per share**

## Ledger

No Review-stage errors or larger unresolved problems require ledger rows.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {
    "id": "O1",
    "name": "DaaS Platform",
    "description": "Binding repeat fleet orders create a predominantly customer-owned per-mile platform while OEM and hardware industrialization shift vehicle capital away from Aurora.",
    "probability": 0.28,
    "fair_value": 1.04
  },
  {
    "id": "O2",
    "name": "Hybrid Operator",
    "description": "Aurora remains commercially active but retains material fleet, terminal, support, financing or operating responsibility as customer ownership scales slowly.",
    "probability": 0.37,
    "fair_value": 0.00
  },
  {
    "id": "O3",
    "name": "Technology Retreat",
    "description": "Aurora remains solvent but failed scaled economics or adoption lead it to curtail deployment, license or sell technology, serve a niche, or wind down the program.",
    "probability": 0.25,
    "fair_value": 0.00
  },
  {
    "id": "O4",
    "name": "Capital Failure",
    "description": "Continuing negative owner cash exhausts acceptable financing and leads to restructuring, liquidation or a distressed sale with zero modeled common recovery.",
    "probability": 0.10,
    "fair_value": 0.00
  }
]
```