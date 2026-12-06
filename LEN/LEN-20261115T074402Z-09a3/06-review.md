No review-stage correction is required. Neither Refute nor Compare changed an outcome, probability, or valuation, and the independent driver-based rerun reproduced all four values. Accordingly, no schedules are reprinted.

Figures below are USD millions except per-share amounts. `[S]` denotes a sourced fact, `[D]` a derived amount, and `[J]` a judgment. Primary sources were re-opened on November 15, 2026 at 03:09 CST.

## Recalculation

| Outcome | Refute/Compare value | Review recomputation | Difference |
|---|---:|---:|---:|
| O1 — Manufacturing Flywheel | $178.74 | $178.74041958 | $0.00 |
| O2 — Incentive Equilibrium | $59.18 | $59.17918434 | $0.00 |
| O3 — Land-Bank Unwind | $0.00 | $0.00; unfloored equity $(9,984.574)m | $0.00 |
| O4 — Funding Break | $0.00 | $0.00; unfloored equity $(2,425.071)m | $0.00 |

The rerun also confirmed that each operating balance-sheet residual is zero to twelve decimal places. The calculations are reproducible in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/LEN/LEN-20261115T074402Z-09a3/workings/04-refute-recompute.ps1) and the final output checks in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/LEN/LEN-20261115T074402Z-09a3/workings/06-review-final.ps1).

## Applied-finding verification

- **R1 — confirmed.** `[S]` Lennar’s inventory-not-owned liabilities represent the option exercise price less Lennar’s deposits, while mortgage warehouse facilities fund loans held for sale. They are therefore asset-specific operating funding rather than ordinary financial debt under the policy. [Lennar FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), cash-flow statement pp. 51–52 and Note 2 pp. 57–58; [Lennar Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), Note 9 pp. 25–26 and MD&A pp. 41–42. `[D]` The reproduced TTM bridge is raw working-capital investment $1,148.711, less warehouse-funding change $(279.398) and land-bank-funding change $(323.223), producing policy working-capital investment of $1,751.332. Financial net borrowing is $776.946 and owner cash is $437.443. These match R1 exactly.

- **R3 — confirmed.** `[S]` Management reported a 14% reduction in construction cost per square foot and a 116-day cycle, but tied those results to maintaining volume; revenue per square foot declined 13%, while land costs rose approximately 6%. [Lennar Q3 2026 earnings-call transcript](https://investors.lennar.com/~/media/Files/L/Lennar-IR-V3/reports-and-presentations/q3-2026-len-earnings-call-transcript.pdf), pp. 6–7. `[J]` That supports an outcome-dependent rather than structural durability classification. The classification does not alter the schedules because terminal excess return was already used only in O1.

- **R5 — confirmed as a characterization change only.** `[S]` Lennar issued $600 million gross principal of senior notes, with approximately $594.5 million expected net proceeds for general corporate purposes, and separately drew an additional $40 million term loan. Neither filing identifies the ultimate cash use. [Lennar October 2026 prospectus supplement](https://www.sec.gov/Archives/edgar/data/920760/000119312526421862/d184105d424b5.htm), cover and p. S-5; [Lennar October 26, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/920760/000119312526437818/d123936d8k.htm), Item 1.01. `[D/J]` The previously disclosed one-year interest-only sensitivity reproduces at $(0.10689889) per share for O1/O2 and $(0.08231214) weighted, but remains unapplied because the offsetting cash and its use are unknown.

## Final integrity checks

- `[D]` Probability sum: `0.27 + 0.50 + 0.21 + 0.02 = 1.000000000000`.
- `[D]` Weighted value from unrounded outcome values: `$77.849505458856`, rounded to **$77.85**.
- `[D]` Weighted value from displayed outcome values: `$77.849800000000`, also rounded to **$77.85**.
- The JSON parses successfully, contains exactly four outcomes and exactly the required `name`, `probability`, and `fair_value` fields, and matches the table.
- No review change log is required because no probability or value changed.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Manufacturing Flywheel | 27% | $178.74 |
| O2 | Incentive Equilibrium | 50% | $59.18 |
| O3 | Land-Bank Unwind | 21% | $0.00 |
| O4 | Funding Break | 2% | $0.00 |

**Weighted fair value: $77.85**

**Ledger:** No review-stage rows. No error required correction and no new larger unsupported problem was identified; earlier R and C findings are not repeated.

```json
[
  {"name": "Manufacturing Flywheel", "probability": 0.27, "fair_value": 178.74},
  {"name": "Incentive Equilibrium", "probability": 0.50, "fair_value": 59.18},
  {"name": "Land-Bank Unwind", "probability": 0.21, "fair_value": 0.00},
  {"name": "Funding Break", "probability": 0.02, "fair_value": 0.00}
]
```