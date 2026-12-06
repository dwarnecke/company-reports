# ANT review — Anthropic, PBC

**Valuation date:** November 24, 2026.

## Conclusion

No error required fixing. The independent rebuild reproduced every corrected outcome, R1–R3’s effects, the probability sum, rounded weighted value and JSON.

No schedules are reprinted because none changed. Calculations are in [06-review-verification.ps1](/C:/Users/Dylan/projects/company-reports/ANT/ANT-20261124T202010Z-f580/workings/06-review-verification.ps1), using `[decimal]` arithmetic and repeated-multiplication discount factors.

## Recalculation

The baseline reproduced revenue of $35.282 billion, operating loss of $4.096 billion, net loss of $120.897 billion, D&A of $266 million, capex of $945 million, working-capital investment of negative $1.333 billion, SBC of $3.829 billion and operating cash flow of $5.956 billion [D].

Corrected inputs also reproduced:

- Gross diluted economic shares: **18.346797 billion** [D].
- Cash and short-term investments: **$244.552 billion** [D].
- Excess assets: **$209.552 billion** [D].
- Debt share `L`: **1.172580939%** [D].
- Control calculation: `100 / (1.10 × 1.10) = 82.64462810` [D].

| ID | Refute/compare value | Review recomputation | Difference |
|---|---:|---:|---:|
| O1 | $97.58281406 | $97.58281406 | $0.00000000 |
| O2 | $52.29664349 | $52.29664349 | $0.00000000 |
| O3 | $19.51767361 | $19.51767361 | $0.00000000 |
| O4 | $11.49494488 | $11.49494488 | $0.00000000 |
| O5 | $5.73304838 | $5.73304838 | $0.00000000 |
| O6 | $0.00000000 | $0.00000000 | $0.00000000 |

O6’s independently recomputed unfloored equity was negative $66.930213 billion, or negative $3.64805984 per share, confirming its zero floor [D]. All 50 going-concern operating balance sheets balanced within $0.000001 million.

## Applied findings audit

Sources were reopened and retrieved November 24, 2026.

- **R1:** Anthropic’s [closing announcement](https://www.anthropic.com/news/ipo-close), lines 32–36, confirms full exercise of the 147 million-share option at $83. The sequential weighted effect reproduced at **+$0.23229953** [D].
- **R2:** The [final prospectus](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm), lines 1,662–1,753, supports the acquisition holdback, matching issuance, maximum vested matching obligation, outstanding options and exclusion of Class T/F from economic shares. The sequential effect reproduced at **−$1.57357398** [D].
- **R3:** [26 U.S.C. §172(a)(2)](https://uscode.house.gov/us/usc/119-120/t26/s172/), lines 19–39, imposes the 80% limitation on post-2017 NOL deductions. The prospectus, lines 30,107–30,147, confirms Anthropic’s $8.2 billion federal NOL and possible Section 382 limitations. The sequential effect reproduced at **+$0.03109739** [D].

Compare adopted no findings and changed no outcomes.

## Final integrity checks

- Probabilities sum to **1.000000000** and every probability is in a 0.05 step [D].
- Every outcome has an ID, name, probability and value.
- All refute changes appear in refute’s change log; compare made no changes.
- Using the cent-rounded values printed below, `Σ(probability × value) = $47.9750`, which rounds to **$47.98** [D].
- The final JSON parses, contains exactly six objects with exactly `name`, `probability` and `fair_value`, and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Frontier compounding | 0.30 | $97.58 |
| O2 | Enterprise control | 0.25 | $52.30 |
| O3 | Commodity supplier | 0.20 | $19.52 |
| O4 | Safety brake | 0.10 | $11.49 |
| O5 | Capacity retrenchment | 0.10 | $5.73 |
| O6 | Insolvent restructuring | 0.05 | $0.00 |

**Weighted fair value: $47.98 per share**

## Findings

No errors were fixed, so there are no findings rows.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

No probability or value changed.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

No outcome was fixed, so no sensitivity requires restatement.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Frontier compounding","probability":0.30,"fair_value":97.58},
  {"name":"Enterprise control","probability":0.25,"fair_value":52.30},
  {"name":"Commodity supplier","probability":0.20,"fair_value":19.52},
  {"name":"Safety brake","probability":0.10,"fair_value":11.49},
  {"name":"Capacity retrenchment","probability":0.10,"fair_value":5.73},
  {"name":"Insolvent restructuring","probability":0.05,"fair_value":0.00}
]
```