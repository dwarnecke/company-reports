# Review

No errors require correction. Independent recomputation reproduces every outcome touched by Refute, all applied findings, the change log, sensitivities and the final weighted value. Compare adopted no discrepancies and therefore introduced no additional outcomes or values to recompute.

`[S]` = sourced; `[D]` = derived. Units are USD millions except per-share values and probabilities. Calculations are reproducible in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261124T201938Z-9439/workings/06-review-recompute.ps1).

## Recomputed values

| ID | Explicit-period PV [D] | Terminal-value PV [D] | Finite NOL-shield PV [D] | Excess assets [D] | Unfloored value/share [D] | Earlier value | Result |
|---|---:|---:|---:|---:|---:|---:|---|
| O1 | $1,262.651 | $5,716.439 | $0.000 | $459.489 | $50.7210 | $50.72 | Reproduced |
| O2 | $73.132 | $725.844 | $71.461 | $459.489 | $9.0683 | $9.07 | Reproduced |
| O3 | $(862.369) | $12.963 | $11.163 | $459.489 | $(2.5826) | $0.00 | Reproduced after equity floor |
| O4 | $(987.973) | $3,981.199 | $163.769 | $459.489 | $24.6595 | $24.66 | Reproduced |
| O5 | — | — | — | — | $(0.7777) | $0.00 | Reproduced after equity floor |

The touched TTM baseline also reproduced: revenue `$52.887`, operating loss `$434.327`, net loss `$426.136`, D&A `$8.587`, capex `$2.902`, SBC `$62.689`, cash used in operations `$355.174` and working-capital investment `$31.439` [D].

Terminal reinvestment independently satisfies `(g/R) × period-11 NOPAT`: O1 `$225.799`, O2 `$30.497`, O3 `$5.555` and O4 `$157.664` [D]. Period-end discounting, ten-period terminal discounting and all annual balance sheets reproduced; maximum balance error was zero.

## Applied-finding checks

- **R1—federal tax credits:** Intellia reported `$175.5 million` of federal credits beginning to expire in 2034 and said its Section 382/383 assessment through December 2025 produced no material limitation. Exact locations: 2026 Q3 Form 10-Q, Item 1A, p.79; 2025 Form 10-K, Note 7, pp. F-17–F-19. The recomputation used `$65.036`, `$38.751` and `$1.820` in O1, O2 and O4 respectively, reproducing the `+$0.1110` weighted effect [S, D]. [Intellia 2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [Intellia 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), retrieved November 24, 2026.

- **R2—residual federal NOLs:** The 2025 Form 10-K reports `$1.6713 billion` of federal NOLs, including `$1.6344 billion` of post-2017 NOLs carried indefinitely and generally limited to 80% of taxable income. Exact location: Note 7, pp. F-17–F-19. The finite shields reproduced as `$71.461` for O2, `$11.163` for O3 and `$163.769` for O4, producing the recorded `+$0.3380` weighted effect after the equity floor [S, D]. [Intellia 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), retrieved November 24, 2026.

- **R3—moat wording:** The 2026 Q3 filing reports deployment of a field organization and engagement with treatment centers and payers, but does not establish contracted customers, switching costs or repeat-customer economics. Exact location: Item 2, p.24. The 2025 Form 10-K says potential product-claim patents would expire no earlier than 2037, and FDA describes the conditional four-year biosimilar filing bar and 12-year effective-approval bar. Exact locations: Form 10-K, Business—Intellectual Property, p.12; FDA, “What is reference product exclusivity?” The narrower legal/regulatory moat—and removal of customer-captivity wording—therefore remains supported, with no numerical effect [S]. [Intellia 2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [Intellia 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), [FDA Purple Book background](https://www.fda.gov/drugs/biosimilars/background-information-list-licensed-biological-products-reference-product-exclusivity-and), retrieved November 24, 2026.

## Final checks

- Probabilities total exactly `1.0000000000`; every probability is a multiple of `0.05` [D].
- Every outcome has an ID, name, probability and value.
- O1, O2 and O4—the outcomes whose printed probabilities or values changed—have complete Refute change-log entries. O3’s unfloored value changed, but its reported floored value remained `$0.00`.
- The applied findings reproduce the bridge from `$16.5680` to `$17.0170` using unrounded outcome values [D].
- From the printed final table: `0.20×50.72 + 0.35×9.07 + 0.20×0 + 0.15×24.66 + 0.10×0 = 17.0175`, which rounds to **$17.02** [D].
- The final JSON parses as an array of five objects, has exactly the fields `name`, `probability` and `fair_value`, and matches the table.

No review finding met the threshold for a fix. Consequently, the findings, change-log and sensitivity tables intentionally have no data rows, and no schedules are reprinted.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Dual franchise | 0.20 | $50.72 |
| O2 | HAE franchise | 0.35 | $9.07 |
| O3 | Unprotected niche | 0.20 | $0.00 |
| O4 | ATTR pivot | 0.15 | $24.66 |
| O5 | Restructuring exit | 0.10 | $0.00 |

**Weighted fair value: $17.02 per share**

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
  {"name": "Dual franchise", "probability": 0.20, "fair_value": 50.72},
  {"name": "HAE franchise", "probability": 0.35, "fair_value": 9.07},
  {"name": "Unprotected niche", "probability": 0.20, "fair_value": 0.00},
  {"name": "ATTR pivot", "probability": 0.15, "fair_value": 24.66},
  {"name": "Restructuring exit", "probability": 0.10, "fair_value": 0.00}
]
```