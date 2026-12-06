# Fair Isaac Corporation — review stage

No error required correction. The independent reconstruction reproduces every Refute-stage value and change-log step to the cent. Compare made no valuation or probability changes, so no schedules are reprinted.

## Final audit

The corrected baseline independently reproduces:

| Input | Recomputed |
|---|---:|
| Six reported liability lines | $689.129m |
| Correct operating liabilities | $633.883m |
| Balance-sheet debt, including finance leases | $5,262.081m |
| Invested capital | $1,287.116m |
| `L` | 4.088272541 |
| Covenant EBITDA calibration factor | 1.109641550 |
| Valuation-date debt-reduction stub | $101.777m |
| Ten-year discount factor at 9.56% | 2.491840475 |

The FY2026 10-K confirms the balance-sheet liability and debt amounts, $2.977 million finance-lease liability, deferred-compensation securities, and $3,873.211 million stockholders’ deficit. [Fair Isaac FY2026 10-K, balance sheet p. 57; Notes 2–3 pp. 65–66; Notes 6–7 p. 68; Note 16 pp. 87–89](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm).

The credit agreement defines leverage as consolidated indebtedness less cash and marketable securities divided by EBITDA and sets maximum ratios of 4.0× through December 30, 2027 and 3.5× thereafter. [Credit agreement, Total Leverage Ratio definition p. 22 and §7.1 p. 59](https://www.sec.gov/Archives/edgar/data/814547/000119312526260817/d140061dex101.htm). Management’s reported 3.29× measure is expressly net debt to EBITDA. [Q4 FY2026 call, p. 3](https://investors.fico.com/static-files/bcb60a83-7b36-4f43-948d-d956c377939e).

FHFA continues to permit lender choice between Classic FICO and VantageScore 4.0, says Classic is expected to be retired without an announced date, and confirms 10T is not yet eligible for delivery. That supports Refute finding R6’s outcome-dependent classification. [FHFA, “Credit Scores,” current status and FAQs](https://www.fhfa.gov/policy/credit-scores). Fannie’s 37% application statistic remains inclusion rather than delivered-loan or exclusive-use share. [Fannie Mae, “VantageScore 4.0 Lender Expansion”](https://singlefamily.fanniemae.com/originating-underwriting/credit-score-models). Sources were re-opened November 15, 2026, 03:12 CST.

## Valuation reconstruction

| Outcome | Earlier final value | Independently recomputed | PV of explicit cash | Terminal value at period 10 | PV of terminal value | Equity value |
|---|---:|---:|---:|---:|---:|---:|
| O1 Standard renewal | $1,230.40 | $1,230.399947 | $10,524.989m | $39,289.140m | $15,767.117m | $26,446.129m |
| O2 Dual standard | 796.63 | 796.634216 | 7,501.909 | 23,589.924 | 9,466.868 | 17,122.799 |
| O3 Software counterweight | 538.29 | 538.286304 | 4,384.004 | 17,522.275 | 7,031.861 | 11,569.888 |
| O4 Bureau displacement | 91.99 | 91.992816 | (12.657) | 4,574.822 | 1,835.921 | 1,977.287 |
| O5 Capital restructuring | 0.00 | 0.000000 | — | — | — | 0.000 |

All periods run from November 15, 2027 through November 15, 2036. The maximum operating-balance-sheet identity error across all 40 forecast rows is **$0.000000000000**.

The corrected incremental return-on-new-capital calculation also reproduces:

| Outcome | `g / reinvestment rate` | Incremental NOPAT ÷ reinvestment |
|---|---:|---:|
| O1 | 64.750000% | 64.750000% |
| O2 | 53.792308% | 53.792308% |
| O3 | 36.421875% | 36.421875% |
| O4 | 15.926087% | 15.926087% |

## Change-log audit

Every intermediate Refute value reproduces after rounding:

| ID | Before Refute | After R1 | After R2 | After R3 | After R4/final |
|---|---:|---:|---:|---:|---:|
| O1 | $1,249.70 | $1,249.55 | $1,249.15 | $1,230.40 | $1,230.40 |
| O2 | 804.38 | 804.38 | 804.45 | 804.30 | 796.63 |
| O3 | 543.67 | 543.67 | 543.98 | 543.86 | 538.29 |
| O4 | 91.93 | 91.93 | 92.73 | 92.73 | 91.99 |
| O5 | 0.00 | — | — | — | 0.00 after R8 |

O1–O4 appear in the R1–R4 change log; O5 appears under R8. R5 and R6 changed presentation or classification without changing cash flows. Compare’s change log correctly records no adopted discrepancy.

The probabilities and JSON probabilities each sum to exactly **1.000000000**. The JSON parses, contains five outcomes, has exactly `name`, `probability`, and `fair_value` in every object, and matches the rounded outcome table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Standard renewal | 26% | **$1,230.40** |
| O2 | Dual standard | 47% | **$796.63** |
| O3 | Software counterweight | 16% | **$538.29** |
| O4 | Bureau displacement | 10% | **$91.99** |
| O5 | Capital restructuring | 1% | **$0.00** |

**Weighted fair value: $789.65 per share.**

Unrounded schedules produce $789.647158; the rounded table produces $789.645500. Both round to **$789.65**.

**Ledger:** No rows. No error was fixed and no larger unsupported problem was identified in the reviewed changes.

```json
[
  {"name": "Standard renewal", "probability": 0.26, "fair_value": 1230.40},
  {"name": "Dual standard", "probability": 0.47, "fair_value": 796.63},
  {"name": "Software counterweight", "probability": 0.16, "fair_value": 538.29},
  {"name": "Bureau displacement", "probability": 0.10, "fair_value": 91.99},
  {"name": "Capital restructuring", "probability": 0.01, "fair_value": 0.00}
]
```