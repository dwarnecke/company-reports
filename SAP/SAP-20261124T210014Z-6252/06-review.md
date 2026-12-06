# SAP final review

No errors require correction. All four outcome values, probabilities and sensitivities reproduce, and no schedules changed.

All sources were reopened on 24 November 2026. The independent calculation is in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/SAP/SAP-20261124T210014Z-6252/workings/06-review-recompute.ps1).

## Applied-finding checks

- **R1 — buybacks:** SAP’s daily records from 1 October through 20 November sum independently to **2.664645m shares and €521.91427931m**. This reproduces corrected shares of 1,154.335355m, excess assets of €15,581.085721m and a weighted effect of **−€0.156690**. [SAP, “Share Buy-Back Program 2026,” Tranche 2 daily entries](https://www.sap.com/investors/en/stock/share-buy-back/2026.html).
- **R2 — currency bridge:** SAP disclosed a negative one-percentage-point FY2026 currency effect on cloud-and-software growth. Together with reported nine-month category revenue, this reproduces FY2026 ATS of €36,474.62m, services of €4,078.36m and total revenue of €40,552.98m. Weighted effect: **−€0.537901**. [SAP Q3 2026 statement, pp. 2 and 4](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm); [SAP 2025 Integrated Report, Five-Year Summary p. 321](https://www.sap.com/docs/download/investors/2025/sap-2025-integrated-report.pdf).
- **R3 — outcome C terminal return:** SAP reports €18,119m of broad Cloud ERP Suite revenue but does not isolate the narrower transaction layer assumed to remain protected in C. The above-\(r\) terminal-return gate therefore remains unsupported. Resetting \(R\) to 9.33% reproduces C’s change from €85.8908 to €84.9104 and a weighted effect of **−€0.196086**. [SAP 2025 Integrated Report, pp. 60 and 321](https://www.sap.com/docs/download/investors/2025/sap-2025-integrated-report.pdf).
- **R4 — ratio persistence:** Holding period-1 rather than period-3 margin, capex, D&A and working-capital ratios reproduces A €150.49, B €126.61, C €90.09 and D €69.22. It does not change base values.
- **Compare stage:** no discrepancy was adopted, so it introduced no outcome, probability or value requiring recomputation.

The exact final values are A €161.9575, B €128.5797, C €84.9104 and D €73.3379. All operating balance sheets have zero balance error.

Probabilities total exactly 1.0000000000 and remain in 0.05 steps. Using the printed outcome values:

\[
0.30(161.96)+0.45(128.58)+0.20(84.91)+0.05(73.34)
=127.098,
\]

which rounds to **€127.10**. The unrounded schedules produce €127.097063, also €127.10.

The final JSON was parsed and checked for exactly three fields per outcome and exact agreement with the printed table.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Suite | 0.30 | €161.96 |
| B | Migration Utility | 0.45 | €128.58 |
| C | Open Interface | 0.20 | €84.91 |
| D | Trust Reset | 0.05 | €73.34 |

**Weighted fair value: €127.10 per ADS**

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Integrated Suite","probability":0.30,"fair_value":161.96},
  {"name":"Migration Utility","probability":0.45,"fair_value":128.58},
  {"name":"Open Interface","probability":0.20,"fair_value":84.91},
  {"name":"Trust Reset","probability":0.05,"fair_value":73.34}
]
```