# FIS final review

No review-stage valuation error was found. The refute-stage R1 and R2 corrections reproduce from the recorded drivers; the compare stage adopted no changes. Outcomes, probabilities, schedules, and values remain unchanged.

`[S]` denotes sourced fact, `[D]` a derived calculation, and `[J]` an unchanged modeling judgment.

## Source and calculation verification

The September 30, 2026 balance sheet reports $740 million cash, $16.231 billion total equity, and debt of $20.769 billion—$3.904 billion short-term borrowings, $1.732 billion current long-term debt, and $15.133 billion noncurrent debt `[S]`. [FIS, Form 10-Q, quarter ended September 30, 2026, Condensed Consolidated Balance Sheets, p. 2](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), retrieved November 15, 2026 at 03:07 CT.

R1 therefore reproduces as:

- Minimum operating cash: $500 million `[J]`
- Excess assets: `740 − 500 = $240 million` `[D]`
- Operating invested capital: `20,769 + 16,231 − 240 = $36,760 million` `[D]`
- Financing share: `L = 20,769 / 36,760 = 56.4989118607%` `[D]`

The touched TTM baseline also reproduced: revenue $12,938 million; net income $3,464 million; D&A $2,437 million; capex $1,454 million; working-capital investment $557 million; other reinvestment $457 million; and net borrowing $7,753 million. Owner cash is:

`3,464 + 2,437 − 1,454 − 557 − 457 + 7,753 = $11,186 million` `[D]`.

R2 reproduced by setting terminal net investment to `g × period-10 invested capital`. O1–O4 marginal returns then reconcile to terminal ROIC. O5 has zero growth and zero investment, so `g / reinvestment rate` is not meaningful; its balance-sheet terminal ROIC is 6.23%.

Timing remained 46/92 of fourth-quarter 2026 plus 319/365 of 2027 for period 1. Repeated-decimal discount factors at `r = 9.56%`, terminal values, common-equity floors, and division by 516.470244 million shares all reproduced.

The calculations and JSON validation are reproducible in [06-review-audit.ps1](/C:/Users/Dylan/projects/company-reports/FIS/FIS-20261115T074401Z-ce29/workings/06-review-audit.ps1:41).

## Recomputed corrected values

USD millions except per-share amounts.

| ID | Terminal revenue | Terminal net investment | RONC / terminal ROIC | Explicit PV | Terminal PV | Equity value | Recomputed per share | Earlier corrected value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 17,678.1 | 713.7 | 11.81% | 14,926.8 | 17,269.7 | 32,436.5 | 62.8042 | $62.80 |
| O2 | 19,997.2 | 928.6 | 12.97% | 17,695.4 | 21,428.7 | 39,364.1 | 76.2176 | $76.22 |
| O3 | 17,582.4 | 735.8 | 11.22% | 14,587.5 | 16,619.8 | 31,447.2 | 60.8888 | $60.89 |
| O4 | 14,760.8 | 359.2 | 8.97% | 11,136.8 | 11,049.0 | 22,425.7 | 43.4212 | $43.42 |
| O5 | 12,832.6 | 0.0 | N/M / 6.23% | 6,294.5 | 6,164.1 | 12,698.6 | 24.5873 | $24.59 |
| O6 | No terminal | — | — | (1,788.0) | — | (1,788.0) | (3.4620) unfloored | $0.00 floor |

No schedule differed from the refute-stage corrected schedules, so none required reprinting as a review-stage correction.

## Change-log audit

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 15% → 15% | $63.1898 → $63.1499 |
| R1 | O2 | 17% → 17% | $77.1796 → $77.1209 |
| R1 | O3 | 38% → 38% | $61.5480 → $61.5057 |
| R1 | O4 | 20% → 20% | $43.1696 → $43.1491 |
| R1 | O5 | 8% → 8% | $23.8173 → $23.8159 |
| R1 | Weighted | 100% → 100% | $56.5265 → $56.4903 |
| R2 | O1 | 15% → 15% | $63.1499 → $62.8042 |
| R2 | O2 | 17% → 17% | $77.1209 → $76.2176 |
| R2 | O3 | 38% → 38% | $61.5057 → $60.8888 |
| R2 | O4 | 20% → 20% | $43.1491 → $43.4212 |
| R2 | O5 | 8% → 8% | $23.8159 → $24.5873 |
| R2 | Weighted | 100% → 100% | $56.4903 → $56.1666 |

The probabilities sum to exactly 1.00. Full-precision values produce $56.16657218 per share; displayed cent values produce $56.1668. Both round to $56.17. The final JSON parses, contains exactly the required fields, and matches the table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Portfolio separation | 15% | $62.80 |
| O2 | Platform acceleration | 17% | $76.22 |
| O3 | Recurring normalization | 38% | $60.89 |
| O4 | Captive stagnation | 20% | $43.42 |
| O5 | Core displacement | 8% | $24.59 |
| O6 | Funding failure | 2% | $0.00 |

**Weighted fair value: $56.17 per share**

## Ledger

No review-stage errors required correction, and no larger unsupported applied change was found. Accordingly, no ledger rows are added.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {"name": "Portfolio separation", "probability": 0.15, "fair_value": 62.80},
  {"name": "Platform acceleration", "probability": 0.17, "fair_value": 76.22},
  {"name": "Recurring normalization", "probability": 0.38, "fair_value": 60.89},
  {"name": "Captive stagnation", "probability": 0.20, "fair_value": 43.42},
  {"name": "Core displacement", "probability": 0.08, "fair_value": 24.59},
  {"name": "Funding failure", "probability": 0.02, "fair_value": 0.00}
]
```