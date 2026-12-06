# TSLA Final Review

One small presentation error required correction: the cent-rounded outcome table and JSON produce a probability-weighted value of **$73.5033**, which rounds to **$73.50**, not $73.51. The underlying unrounded schedules still produce $73.505211, but the final weighted value must reproduce from the table and JSON that repeat values to the cent.

No outcome, probability, schedule, or individual fair value changed. Accordingly, no schedules are reprinted.

## Independent recomputation

| Outcome | Refute-stage exact value | Review recomputation | Difference |
|---|---:|---:|---:|
| O1 Autonomous Network | 178.824933462 | 178.824933462 | 0 |
| O2 Robotics Scale | 84.734292578 | 84.734292578 | 0 |
| O3 Industrial Expansion | 29.001595449 | 29.001595449 | 0 |
| O4 Energy Pivot | 17.228912559 | 17.228912559 | 0 |
| O5 Capital Impairment | 1.086386684 | 1.086386684 | 0 |
| O6 Funding Failure | 0 floor | 0 floor; −2.176853224 unfloored | 0 |

The review independently rebuilt periods 1–10 from the segment drivers, applied the 46/92 and 319/365 period-1 timing fractions, rolled debt and invested capital, discounted each owner-cash flow at 9.56%, and recomputed terminal owner cash from period-11 revenue and period-10 ending debt. Every balance-sheet identity held within $0.000001 million.

The corrected R2 P7-ratio sensitivities also reproduce:

| Outcome | Review sensitivity |
|---|---:|
| O1 | 133.775315 |
| O2 | 57.111189 |
| O3 | 20.110202 |
| O4 | 8.632952 |
| O5 | −1.022427 unfloored |

## Applied-finding verification

- **R1:** The original terminal shortcut grew period-10 interest with total owner cash. Replacing it with interest on period-10 ending debt reproduces every stated correction.
- **R2:** Holding P7 operating and reinvestment ratios through periods 8–10 and terminal reproduces the corrected sensitivities above.
- **R3:** Tesla’s 10-Q expressly states that a disinterested special committee is considering arrangements with SpaceX, including a possible business combination, while giving no assurance of a transaction. The reclassification to an unresolved cross-cutting condition remains supported. [Tesla Q3 2026 Form 10-Q, Item 5, p. 41](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).
- **R4:** The proxy reports 3,952,730,153 record-date shares and confirms none of the 423,743,904 CEO award shares was earned. The 10-Q says restricted awards remain excluded from diluted shares until earned and reports 17 million anti-dilutive awards for Q3. The 3,545.986249 million policy count therefore reproduces. [Tesla 2026 proxy, pp. 43, 69 and 77](https://www.sec.gov/Archives/edgar/data/1318605/000110465926116700/tm267596-1_def14a.htm); [Tesla Q3 2026 Form 10-Q, Note 1, p. 12](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).
- **R5:** The TTM figures recompute to $103,570 million revenue, $3,218 million common net income, $6,704 million D&A, $15,407 million capex, negative $4,154 million working-capital investment, $1,486 million reported net borrowing and $155 million arithmetical owner cash. Tesla’s debt notes confirm that automotive and energy asset-backed notes are tied to financed assets and receivables, supporting the warning that reported net borrowing is not policy-comparable with forecast financing. [Tesla Q3 2025 Form 10-Q, Note 7, p. 19](https://www.sec.gov/Archives/edgar/data/1318605/000162828025045968/tsla-20250930.htm); [Tesla Q3 2026 Form 10-Q, Note 8, pp. 19–20](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm).

The sources were re-opened November 15, 2026 at approximately 03:14 CST. Compare applied no findings, so it introduced no values requiring recomputation.

All O1–O5 value changes appear in the refute change log under R1 and R4. O6 was unchanged. Probabilities sum to exactly 1.00. The final JSON parses as six objects, contains exactly `name`, `probability`, and `fair_value`, and matches the table.

The review calculation is reproducible in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/TSLA/TSLA-20261115T074405Z-fde3/workings/06-review-final.ps1:1).

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Autonomous Network | 30% | **$178.82** |
| O2 | Robotics Scale | 8% | **$84.73** |
| O3 | Industrial Expansion | 37% | **$29.00** |
| O4 | Energy Pivot | 13% | **$17.23** |
| O5 | Capital Impairment | 10% | **$1.09** |
| O6 | Funding Failure | 2% | **$0.00** |

**Weighted fair value: $73.50 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **V1** | Calculation error | The prior $73.51 weighted value used unrounded outcome values, while the required final table and JSON report each value to the cent. Their weighted sum is `0.30×178.82 + 0.08×84.73 + 0.37×29.00 + 0.13×17.23 + 0.10×1.09 + 0.02×0.00 = 73.5033`, which rounds to $73.50. Correct the reported weighted value; schedules and individual values remain unchanged. | Confirmed | Yes | O1–O6 **$0.00**; reported weighted value **−$0.01**, $73.51 → **$73.50**. Exact unrounded weighted value remains $73.505211. |

```json
[
  {"name": "Autonomous Network", "probability": 0.30, "fair_value": 178.82},
  {"name": "Robotics Scale", "probability": 0.08, "fair_value": 84.73},
  {"name": "Industrial Expansion", "probability": 0.37, "fair_value": 29.00},
  {"name": "Energy Pivot", "probability": 0.13, "fair_value": 17.23},
  {"name": "Capital Impairment", "probability": 0.10, "fair_value": 1.09},
  {"name": "Funding Failure", "probability": 0.02, "fair_value": 0.00}
]
```