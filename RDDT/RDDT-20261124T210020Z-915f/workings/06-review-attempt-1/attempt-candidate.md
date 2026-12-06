# Reddit, Inc. — Review stage

No review error was found. The final probability-weighted fair value remains **$127.03 per share [D]** as of November 24, 2026. Refute’s corrected outcome values and sensitivities recompute, Compare adopted no changes, and the final table and JSON pass all integrity checks.

USD figures are millions unless stated otherwise. **[S]** means sourced, **[D]** derived, and **[J]** judgment. Primary sources were reopened and retrieved November 24, 2026. Calculations are reproducible in [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261124T210020Z-915f/workings/06-review-final-check.ps1).

## Independent recomputation

The independently rebuilt baseline was TTM revenue of **$3,088.880 [D]**, operating income of **$908.042 [D]**, September 30 excess assets of **$2,878.988 [D/J]**, and corrected valuation-date excess assets of **$3,051.655 [D/J]**. The underlying cash, securities and operating results agree with Reddit’s filings. ([Reddit, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), balance sheet lines 255–284, operations and cash-flow statements lines 448–477 and 970–985.)

Each going-concern outcome was projected independently from its segment drivers through ten periods. Discount factors were constructed by repeated decimal division. Period-one timing, NOL use, working capital, owner cash flow, period-11 reinvestment, terminal value and excess assets were all recomputed. O7’s recovery calculation was also rerun. No schedules are reprinted because none changed.

| ID | Earlier value | Independently recomputed value | Final rounded value |
|---|---:|---:|---:|
| O1 | $172.84 | $172.840558525 | $172.84 |
| O2 | $111.53 | $111.531790467 | $111.53 |
| O3 | $179.09 | $179.093015701 | $179.09 |
| O4 | $56.99 | $56.993543426 | $56.99 |
| O5 | $27.59 | $27.594097898 | $27.59 |
| O6 | $46.44 | $46.435929204 | $46.44 |
| O7 | $0.00 | −$4.120213282 unfloored; $0.00 floored | $0.00 |

## Applied-finding checks

**R1 — valuation-date cash stub: confirmed.** September 30 cash and securities were **$1,357.583** and **$1,675.849 [S]**, while the forecast began after November 24. Management guided to Q4 revenue of $1.000–$1.030 billion and adjusted EBITDA of $480–$510 million. ([Reddit, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), lines 255–284, 970–985, 1151–1165 and 1190–1199; [Reddit, Q3 2026 Letter to Shareholders](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000114/exhibit992q326.htm), p. 11, line 92.)

Using the $1.015 billion revenue midpoint, $495 million adjusted-EBITDA midpoint, Q3’s SBC-and-related-tax ratio of `$136.419 / $894.957`, $4.260 D&A, $1.229 capex, $26.814 net interest income and the model’s working-capital and tax conventions produced:

- Estimated Q4 SBC and related tax: **$154.717 [D/J]**
- Estimated operating income: **$336.023 [D/J]**
- Cash tax: **$16.801 [D/J]**
- Working-capital investment: **$44.432 [D/J]**
- Operating owner cash flow: **$277.821 [D/J]**
- After-tax interest: **$25.473 [D/J]**
- Increase in required operating cash: **$8.650 [D/J]**
- 55-day excess-asset correction: **$172.666885 [D/J]**
- Per-share correction: **$0.836969875 [D/J]**
- Weighted effect across the 0.99 going-concern probability: **+$0.828600177 [D/J]**

The effect reproduces R1’s reported **+$0.83**. It remains an estimate because no November 24 balance sheet exists and post-quarter repurchases, option proceeds and share-settlement taxes were undisclosed.

**R2 — return on new capital: confirmed.** Meta reported 2025 and 2024 operating income of $83,276 and $69,380; equity of $217,243 and $182,637; debt of $58,744 and $28,826; and cash and securities of $81,590 and $77,810. Its disclosed U.S. statutory tax rate was 21%. ([Meta Platforms, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1326801/000162828026003942/meta-20251231.htm), lines 1567–1578, 1802–1817, 2263–2302 and 3367–3381.)

The independent calculation gives:

`incremental NOPAT = ($83,276 − $69,380) × 79% = $10,977.840 [D]`

`incremental capital = ($217,243 + $58,744 − $81,590) − ($182,637 + $28,826 − $77,810) = $60,744 [D]`

`incremental return = $10,977.840 / $60,744 = 18.0723% [D]`

Using Refute’s rounded **18.0% R [J]** for O1 and O3 reproduces a weighted effect of **−$1.410045160 [D]**. O1’s period-11 NOPAT, reinvestment and terminal value recomputed to $3,354.027, $745.339 and $49,035.481; O3’s were $3,491.720, $775.938 and $51,048.544. The one-year Meta benchmark remains imperfect because its incremental capital includes infrastructure and investments not yet at mature returns.

**R3 — historical Reddit ROIC timing: confirmed.** The September 2025 balance sheet reported $911.653 cash, $1,314.170 securities and $2,610.663 equity; nine-month 2025 and 2024 revenue was $1,476.899 and $872.498. ([Reddit, Q3 2025 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344525000227/rddt-20250930.htm), lines 211–248 and 264–284.) Combined with FY2024 revenue of $1,300.205 from Reddit’s 2025 10-K, date-matched invested capital was $480.070 at September 2025 and $702.720 at September 2026. Historical ROIC recomputed to **121.2985% [D]**, confirming R3 with no valuation effect. ([Reddit, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm), lines 1665–1673.)

**R4 — O2 moat wording: confirmed.** Reddit reports more than 100,000 active communities, but also says contributions are concentrated among a small number of users and that moderator departures can disrupt communities. ([Reddit, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm), lines 242–256, 535–540 and 683–708.) It separately warns that unauthorized scraping can undermine licensing, existing licensing arrangements may not renew, privacy regulation may constrain use, and contributions may decline. ([Reddit, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm), lines 1660–1672, 1932–1947 and 2190–2195.) The archive therefore remains outcome-dependent, while the established community network supports O2’s terminal moat gate. No valuation effect was required.

Compare adopted no outside discrepancy, so there was no additional probability, outcome or value to recompute.

## Integrity checks

- Probabilities total **1.0000000000 [D]**, within 1e-9. Probabilities at or above 0.10 use 0.05 steps; finer O6 and O7 probabilities are both below 0.10.
- Every outcome has an ID, name, probability and value.
- Refute’s change log contains R1 rows for O1–O6 and R2 rows for O1 and O3. Compare contains no adopted change-log row.
- The exact weighted value from unrounded outcome calculations is **$127.027269 [D]**.
- The required recomputation from the printed table is:

`0.35×172.84 + 0.25×111.53 + 0.15×179.09 + 0.15×56.99 + 0.05×27.59 + 0.04×46.44 + 0.01×0.00 = $127.0256 [D]`, which rounds to **$127.03**.

- The final JSON parses, contains seven objects, has exactly `name`, `probability` and `fair_value`, and matches the printed outcome table.
- Because no error was found, there are no V findings, review change-log rows or review sensitivity rows.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Direct Community | 0.35 | $172.84 |
| O2 | Hybrid Open Utility | 0.25 | $111.53 |
| O3 | Paid Data Gateway | 0.15 | $179.09 |
| O4 | AI Extraction | 0.15 | $56.99 |
| O5 | Community Fracture | 0.05 | $27.59 |
| O6 | Regulatory Enclosure | 0.04 | $46.44 |
| O7 | Financial Failure | 0.01 | $0.00 |

**Weighted fair value: $127.03 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Direct Community", "probability": 0.35, "fair_value": 172.84},
  {"name": "Hybrid Open Utility", "probability": 0.25, "fair_value": 111.53},
  {"name": "Paid Data Gateway", "probability": 0.15, "fair_value": 179.09},
  {"name": "AI Extraction", "probability": 0.15, "fair_value": 56.99},
  {"name": "Community Fracture", "probability": 0.05, "fair_value": 27.59},
  {"name": "Regulatory Enclosure", "probability": 0.04, "fair_value": 46.44},
  {"name": "Financial Failure", "probability": 0.01, "fair_value": 0.00}
]
```