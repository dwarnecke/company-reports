# StandardAero Inc. (NYSE: SARO) — Review stage

No review-stage correction is required. The independent rebuild reproduces every final outcome value; the maximum difference from the refute-stage calculations is `$4.3 × 10⁻¹⁵` per share. Compare adopted no changes, and no schedule changed, so no schedules are reprinted.

Figures described as facts below come from company filings. Baseline bridges, DCF values and sensitivities are derived calculations. Retrieval time for the reopened filings was November 15, 2026, 03:17–03:24 CST.

## Baseline verification

`TTM = FY2025 + 9M2026 − 9M2025`.

| Line | Corrected TTM |
|---|---:|
| Revenue | 6,384.019 |
| Net income attributable to common | 348.648 |
| D&A | 195.528 |
| PP&E capex | 83.018 |
| Working-capital investment | 167.951 |
| Purchased intangibles | 180.998 |
| Acquisitions, cash use | 33.142 |
| Long-term-agreement repayments | 1.895 |
| Other identified reinvestment | 216.035 |
| Net debt borrowing | 136.511 |
| Owner cash before financing | **77.172** |
| Owner cash after financing | **213.683** |

The acquisition, capex and intangible amounts agree with the [2025 Form 10-K, Statements of Cash Flows, pp. 75–79](https://www.sec.gov/Archives/edgar/data/2025410/000119312526072618/saro-20251231.htm) and [Q3 2026 Form 10-Q, Statement of Cash Flows, p. 9](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm). The filings separately identify long-term-agreement repayments from Note 8/Note 12 debt; moving that `$1.895m` between working capital and other reinvestment would not alter total owner cash or any outcome value.

## Applied-change verification

| Finding | Review result |
|---|---|
| R1 — Baseline bridge | Reproduced exactly: `$77.172m` before and `$213.683m` after financing. No DCF effect. |
| R2 — Terminal reinvestment | Corrected effects reproduced: O1 `−$0.882602`, O2 `−$0.403681`, O3 `−$0.755792`, O4 `$0`; weighted `−$0.567318`. |
| R3 — Period-5 sensitivity | Reproduced values: O1 `$29.8971`, O2 `$24.3234`, O3 `$21.1962`, O4 `$8.3549`; weighted `$23.3037`. The rounded correction remains `+$4.60`. |
| R4 — O5 tax | P1 pretax income `$85.759719m`, tax `$20.582333m`, net income `$65.177386m`, owner cash `−$30.622614m`; unfloored equity `−$94.256378m`. The equity floor still produces `$0.00`. The 24% assumption remains consistent with the filing’s 23.4% nine-month effective rate. [Q3 Form 10-Q, Note 10 and MD&A](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm), pp. 17 and 37–38. |
| R5 — Debt descriptions | Period-10 debt reproduced at O1 `$4,536.349m`, O2 `$3,737.283m`, O3 `$3,828.131m`, and O4 `$2,189.894m`. The corrected descriptions are consistent with the fixed-`L` schedules. |
| R6 — Moat classification | The 10-K confirms that ODA authority covers broad engine and aircraft modifications across facilities, while customer contracts span one to 30 years and OEM licenses three to 30 years without instrument-specific expirations. The whole-company and outcome-dependent classifications remain supported. [2025 Form 10-K, Item 1, pp. 6 and 8; intangible-assets note](https://www.sec.gov/Archives/edgar/data/2025410/000119312526072618/saro-20251231.htm). Corrected terminal RONIC and balance-sheet ROIC remain at or below `r = 9.56%`. |

Every applied finding appears in the refute change log with its affected outcome. Compare adopted no discrepancy and therefore correctly contains no change-log rows.

## Valuation recomputation

| Outcome | Refute-stage value | Review recomputation | Difference |
|---|---:|---:|---:|
| O1 | 19.6330529348 | 19.6330529348 | <0.0000000001 |
| O2 | 17.2717762809 | 17.2717762809 | <0.0000000001 |
| O3 | 15.3465916917 | 15.3465916917 | <0.0000000001 |
| O4 | 6.3346820898 | 6.3346820898 | <0.0000000001 |
| O5 | 0.0000000000 | 0.0000000000 | 0 |

The probabilities sum to exactly `1.00`.

Using unrounded outcome values:

`Σ(p × V) = 16.1988709774502`, which rounds to **$16.20**.

Using the displayed per-share values gives `$16.1976`, which also rounds to **$16.20**. The final JSON parses successfully, contains exactly the three required fields, and matches the table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform flywheel | 28% | **$19.63** |
| O2 | Diversified conversion | 40% | **$17.27** |
| O3 | Reinvestment treadmill | 21% | **$15.35** |
| O4 | OEM squeeze | 9% | **$6.33** |
| O5 | Debt restructuring | 2% | **$0.00** |
| **Total** | **Probability-weighted scenario value** | **100%** | **$16.20** |

**Weighted fair value: $16.20**

**Ledger:** No review-stage errors or larger unsupported problems were found; no rows are added.

```json
[
  {"name": "Platform flywheel", "probability": 0.28, "fair_value": 19.63},
  {"name": "Diversified conversion", "probability": 0.40, "fair_value": 17.27},
  {"name": "Reinvestment treadmill", "probability": 0.21, "fair_value": 15.35},
  {"name": "OEM squeeze", "probability": 0.09, "fair_value": 6.33},
  {"name": "Debt restructuring", "probability": 0.02, "fair_value": 0.00}
]
```