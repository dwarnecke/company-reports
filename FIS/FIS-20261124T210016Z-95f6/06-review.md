# FIS — Review

No errors requiring correction were found. The Refute-adjusted values and probabilities reproduce independently; Compare made no applied changes. Accordingly, no schedules are reprinted, no V findings are added, and the final outcome table remains unchanged.

All amounts are USD millions except per-share values. Sources were retrieved November 24, 2026.

## Source and finding verification

- **R1 — deferred-contract reinvestment:** FIS reported $292 million of deferred-contract cash spending and $295 million of amortization for nine months 2026. Combined with FY2025 and nine months 2025, TTM spending is `469 + 292 − 304 = 457`, while amortization is `398 + 295 − 284 = 409`. The correction therefore properly deducts gross spending rather than only the asset’s net change. [FIS, Q3 2026 Form 10-Q, cash-flow statement p. 7 and Note 6 p. 19](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm); [FIS, 2025 Form 10-K, Note 11 p. 77](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm). R1’s weighted effect reproduces at **−$3.946252**.

- **R2 — acquisition-related tax benefit:** Management projected a 12%–12.5% FY2027 adjusted effective rate and approximately 11.5% non-purchase D&A; the Q3 reconciliation separately identifies purchase-accounting amortization. FIS also attributed $1.5 billion of anticipated NPV to tax assets, and approximately $5.6 billion of acquired goodwill was expected to be federally deductible. [FIS, Third Quarter 2026 Financial Results, slides 18 and 21](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418); [FIS, “FIS Reports Third Quarter 2026 Results,” Exhibit G and tax footnote 5](https://www.investor.fisglobal.com/news-releases/news-release-details/fis-reports-third-quarter-2026-results); [FIS, acquisition announcement, Issuer Solutions Transaction Details](https://www.sec.gov/Archives/edgar/data/1136893/000119312525083595/d934755dex991.htm); [FIS, Q3 2026 Form 10-Q, Note 3 p. 12](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm). R2’s weighted effect reproduces at **+$0.955575**. The precise tax-benefit realization schedule remains undisclosed; the fade is therefore still a labeled judgment, not a review error.

- **R3 — Worldpay CVR:** The filing confirms that the $378 million obligation is owed by a Worldpay subsidiary, FIS is indemnified, loss was assessed as remote, and no liability was accrued. Removing the full deduction from going-concern excess assets while retaining it in O5 is supported. [FIS, Q3 2026 Form 10-Q, Note 2 pp. 10–11](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm). R3 adds `378 / 517 = $0.731141` to each going concern and **$0.694584** to weighted value.

The three corrections’ combined weighted effect reproduces at **−$2.296092**.

## Independent recomputation

The review calculation is in [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/FIS/FIS-20261124T210016Z-95f6/workings/06-review-final-check.ps1). It uses `[decimal]` arithmetic and repeated division. The known check `1 / 1.1 / 1.1 = 0.826446280992` passed.

Using `r = 9.32%`, 517 million shares and corrected excess assets of $267.166667 million:

- O1: `(19,763.473372 PV of P1–P10 + 28,459.593005 PV of terminal value + 267.166667) / 517 = $93.791553`.
- O2: `(15,852.666837 + 20,849.976618 + 267.166667) / 517 = $71.508337`.
- O3: `(1,947.775715 + 2,073.252335 + 267.166667) / 517 = $8.294380`.
- O4: `(12,993.255422 + 15,984.978259 + 267.166667) / 517 = $56.567506`.
- O5: recovered assets of $13,260.550 less $6,232 operating claims, $20,769 debt, the $378 stress CVR claim and $125 contingent consideration produce an unfloored **−$27.550193 per share**, correctly floored at zero.

P1 timing, period-end discounting and all terminal calculations reproduce. Each P11 net investment equals `(g/R) × P11 NOPAT`; every operating balance sheet has a zero balancing difference.

All twelve R1–R3 change-log transitions for O1–O4 are present and reproduce to the cent. Probabilities are in 0.05 steps and sum to exactly 1. The weighted value from the printed figures is:

`0.30×93.79 + 0.40×71.51 + 0.15×8.29 + 0.10×56.57 + 0.05×0.00 = 63.6415`, rounded to **$63.64**.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Platform | 0.30 | $93.79 |
| O2 | Captive Repair | 0.40 | $71.51 |
| O3 | Modular Erosion | 0.15 | $8.29 |
| O4 | Strategic Separation | 0.10 | $56.57 |
| O5 | Financial Restructuring | 0.05 | $0.00 |

## Weighted fair value

**$63.64 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Integrated Platform","probability":0.30,"fair_value":93.79},
  {"name":"Captive Repair","probability":0.40,"fair_value":71.51},
  {"name":"Modular Erosion","probability":0.15,"fair_value":8.29},
  {"name":"Strategic Separation","probability":0.10,"fair_value":56.57},
  {"name":"Financial Restructuring","probability":0.05,"fair_value":0.00}
]
```