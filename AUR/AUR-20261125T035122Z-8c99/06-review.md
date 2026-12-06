# Aurora Innovation, Inc. — Review stage

## Conclusion

No errors require fixing. Independent recomputation reproduced every refute-stage value, sensitivity, and finding effect. Compare made no changes to the outcome table.

No schedules are reprinted because none changed. The audit is reproducible in [06-review-audit.ps1](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261125T035122Z-8c99/workings/06-review-audit.ps1).

## Recalculation

Using decimal arithmetic and independently constructed discount factors:

- **O1:** PV of explicit cash flows $17,745.2349m + PV of terminal value $36,901.0292m + excess assets $634.5435m = $55,280.8076m, or **$25.534822 per share**.
- **O2:** PV of explicit cash flows $2,485.2607m + PV of terminal value $9,867.2865m + excess assets $634.5435m = $12,987.0907m, or **$5.998882 per share**.
- **O3:** unfloored value **$(0.940061) per share**; the equity floor produces **$0**.
- **O4:** the $(200)m period-2 recovery discounts to $(167.3519)m; the equity floor produces **$0**.

The corrected excess assets also reproduce:

`$1,034m cash and short-term investments − $149.456522m post-quarter cash use − $250m operating cash = $634.543478m`.

## Applied-finding verification

- **R1:** Aurora states that its $617m developed-technology asset has a ten-year useful life and is amortized in proportion to revenue-recognized economic benefits. The independently recomputed weighted effect is **$(0.0130477)**, matching $(0.0130). ([Aurora 2025 Form 10-K, Note 2, “Acquired Intangible Assets and Long-Lived Assets,” lines corresponding to pp. 64–65](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), retrieved November 24, 2026.)
- **R2:** The Q3 filing identifies the full $23m derivative liability as an earnout-share liability and lists five million earnout shares among potentially dilutive securities. Adding back the double-counted liability changes weighted value by **$0.0063744**, matching $0.0064. ([Aurora Q3 Form 10-Q, Notes 7 and 10, pp. 14–16](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), retrieved November 24, 2026.)
- **R3:** The Charger arrangement remains a nonbinding MOU, and Aurora identifies customer conversion, competitive position, profitability, scaling, and significant single-source supplier dependence as unresolved. Removing O1’s unproved excess terminal return changes weighted value by **$(0.5914931)**, matching $(0.5915). ([Aurora Q3 shareholder letter, pp. 2–3 and cautionary statement](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm); [Aurora Q3 Form 10-Q, Note 2 supplier concentration, p. 10](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm), retrieved November 24, 2026.)
- **R4:** Aurora reports $248m of federal R&D credits beginning to expire in 2037. Applying them only against modeled federal tax changes weighted value by **$0.0405577**, matching $0.0406. ([Aurora 2025 Form 10-K, Note 11, deferred-tax and carryforward discussion, p. 75](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm), retrieved November 24, 2026.)

Together, the reproduced effects move the original $9.040923 weighted value to **$8.483314**.

## Final checks

- Probabilities sum exactly to **1.00**, within the required `1e-9`.
- All probabilities use 0.05 increments.
- Every outcome has an ID, name, probability, and value.
- Refute’s change log covers every outcome whose reported value changed; O3’s unfloored value changed but its reported floored value remained zero.
- Compare added or changed no outcome.
- Using the earlier four-decimal table values gives `$8.483315`, which rounds to **$8.48**.
- Using the final cent-rounded values gives `$8.4825`, which also rounds to **$8.48**.
- The final JSON parses, contains four objects with exactly `name`, `probability`, and `fair_value`, and matches the cent-rounded outcome table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Durable platform | 0.25 | $25.53 |
| O2 | Competitive supplier | 0.35 | $6.00 |
| O3 | Stalled niche | 0.25 | $0.00 |
| O4 | Funding failure | 0.15 | $0.00 |

**Weighted fair value: $8.48 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Durable platform","probability":0.25,"fair_value":25.53},
  {"name":"Competitive supplier","probability":0.35,"fair_value":6.00},
  {"name":"Stalled niche","probability":0.25,"fair_value":0.00},
  {"name":"Funding failure","probability":0.15,"fair_value":0.00}
]
```