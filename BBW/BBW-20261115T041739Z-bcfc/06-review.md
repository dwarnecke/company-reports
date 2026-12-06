# Build-A-Bear Workshop, Inc. (NYSE: BBW) — Review stage

## Conclusion

The final outcome schedules, probabilities, and per-share outcome values are unchanged. Two small errors were corrected:

1. The refute-stage Q2 comparator used a rounded 0.55% SBC ratio instead of the exact five-year median. The corrected margin still rounds to 8.37% and does not affect valuation.
2. The published, cent-rounded outcome values weight to **$41.24**, not $41.25. The latter came from weighting unrounded schedule values. The final table and required JSON contain cent-rounded values, so the reported weighted fair value is corrected to **$41.24 per share**.

No changed schedules are reprinted because no outcome schedule changed. Calculations are reproduced in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/BBW/BBW-20261115T041739Z-bcfc/workings/06-review-final.ps1).

All monetary figures are USD millions except per-share amounts.

## Recalculation checks

| Outcome | Recomputed from drivers | Final cent-rounded value | Difference |
|---|---:|---:|---:|
| O1 Destination revival | $57.552253890 | $57.55 | $0.00 |
| O2 Partner platform | 53.508432251 | 53.51 | 0.00 |
| O3 Mature plateau | 31.681451236 | 31.68 | 0.00 |
| O4 Brand erosion | 7.363083105 | 7.36 | 0.00 |

The probabilities sum to **1.000000000**.

Weighting the unrounded schedules gives $41.245547247, which rounds to $41.25. However, the required final-table calculation is:

\[
(0.28\times57.55)+(0.24\times53.51)
 +(0.36\times31.68)+(0.12\times7.36)
 =41.2444
\]

Therefore:

\[
\textbf{weighted fair value}=\textbf{\$41.24}
\]

This is a derived amount.

## Applied-finding verification

### R1 — TTM owner cash

The FY2025 and FY2026 interim cash-flow statements support the previously applied $0.342 cash release from lease, film-cost, deferred-tax, allowance, and disposal adjustments. [SEC, Build-A-Bear Workshop, FY2025 Form 10-K, consolidated cash-flow statement, p. 46](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm); [SEC, Form 10-Q for the 26 weeks ended August 1, 2026, cash-flow statement, pp. 5–6](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm). Rechecked November 14, 2026, 23:30 CST.

The reproduced bridge is:

\[
51.576+15.698-34.638-10.004+0.342
=\$22.974
\]

Removing the identifiable $5.334 after-tax tariff benefit gives normalized owner cash of **$17.640**. Both are derived amounts. R1 remains supported and has no DCF effect because the baseline was not used as a forecast input.

### R2 — Q2 SBC comparator

Reported Q2 revenue, pretax income, interest income, and the unusual SBC credit are supported by the latest filing’s statement of operations, stock-compensation disclosure, and EBITDA reconciliation. [SEC, Form 10-Q for the 26 weeks ended August 1, 2026, pp. 5, 10 and 22](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm). Historical revenue and SBC inputs come from the consolidated operations and cash-flow statements in the [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774925012234/bbw20241216_10k.htm), and [FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774923010169/bbw20221214_10k.htm). Rechecked November 14, 2026, 23:30 CST.

The exact median is the FY2022 ratio:

\[
2.559/467.937=0.546868489\%
\]

Consequently, normal Q2 SBC is:

\[
115.291\times0.546868489\%=\$0.630490
\]

and normalized pretax income is:

\[
11.631-0.552-0.800-0.630490
=\$9.648510
\]

That is **8.368831783%**, still **8.37%** when displayed to two decimals. This is a derived comparator and remains outside the outcome schedules.

### R3 — Operating balance sheet

All 40 outcome-periods were reconstructed from the stated drivers. Each satisfied:

\[
\text{Invested capital}=\text{Debt}+\text{Owner capital}
\]

and:

\[
\Delta\text{Owner capital}
=\text{Net income}-\text{Owner cash}
\]

The maximum calculation residual was below $0.000000001 million. R3 remains supported and has no valuation effect.

The compare stage adopted no discrepancies, so it made no outcome, probability, or valuation changes to recheck.

## JSON validation

The final JSON:

- parses successfully;
- contains four outcomes;
- has exactly `name`, `probability`, and `fair_value` for each object;
- matches the final table in name, order, probability, and cent-rounded fair value.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| V1 | O1–O4 | Unchanged | Outcome values unchanged; Q2 comparator uses the exact historical SBC median |
| V2 | O1–O4 | Unchanged | Outcome values unchanged; weighted fair value $41.25 → **$41.24** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Destination revival | 0.28 | $57.55 |
| O2 | Partner platform | 0.24 | $53.51 |
| O3 | Mature plateau | 0.36 | $31.68 |
| O4 | Brand erosion | 0.12 | $7.36 |

**Weighted fair value: $41.24 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute R2 rounded the five-year median SBC/revenue ratio to 0.55% before calculating the Q2 comparator. The exact median is 0.546868489%, changing normal SBC from $0.634101m to $0.630490m and normalized pretax margin from 8.365700271% to 8.368831783%; both display as 8.37%. | Confirmed | Yes | O1 $0.00; O2 $0.00; O3 $0.00; O4 $0.00; weighted $0.00. Comparator only. |
| V2 | Calculation error | The earlier $41.25 weighted value used unrounded schedules. The required cent-rounded final values weight to $41.2444, which rounds to $41.24. | Confirmed | Yes | O1 $0.00; O2 $0.00; O3 $0.00; O4 $0.00; weighted **−$0.01 exact**. |

```json
[
  {"name": "Destination revival", "probability": 0.28, "fair_value": 57.55},
  {"name": "Partner platform", "probability": 0.24, "fair_value": 53.51},
  {"name": "Mature plateau", "probability": 0.36, "fair_value": 31.68},
  {"name": "Brand erosion", "probability": 0.12, "fair_value": 7.36}
]
```