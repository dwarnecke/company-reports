# ADNT — Stage 6: Review

**Valuation date:** 24 November 2026  
**Units:** US$ millions except per-share amounts  
**Evidence labels:** **S** sourced, **D** derived.

## Conclusion

No error requiring a fix was found. The corrected calculations, applied findings, balance sheets, sensitivities, outcome probabilities, printed weighted value, and JSON all pass.

The final probability-weighted fair value remains **$23.34 per share**. No schedules are reprinted because none changed.

The independent review is reproducible in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261124T210039Z-7cfa/workings/06-review-final.ps1).

## Recalculation

| Check | A — Program renewal | B — Buyer squeeze | C — Financial restructuring |
|---|---:|---:|---:|
| Review value/share | $38.903227 | $0.000000 | $0.000000 |
| Earlier corrected value/share | $38.903227 | $0.000000 | $0.000000 |
| Unfloored value/share | $38.903227 | $(14.557018) | $(27.544376) |
| PV of periods 1–10 | $1,563.84 | $(735.11) | Not applicable |
| Period-11 NOPAT | $520.30 | $214.73 | Not applicable |
| Period-11 net investment | $111.65 | $46.08 | Not applicable |
| Terminal value at P10 | $3,277.62 | $(1,061.90) | Not applicable |
| PV of terminal value | $1,344.50 | $(435.60) | Not applicable |
| Excess assets | $60.00 | $60.00 | Included in recovery assets |
| Maximum balance error | $0.00 | $0.00 | Not applicable |

All discount factors were rebuilt by repeated division at 9.32%. Terminal investment independently equals `(2.00% / 9.32%) × period-11 NOPAT`, and terminal value independently equals period-11 owner cash flow divided by `9.32% − 2.00%`. **[D]**

## Applied-finding checks

- **R1 — SBC:** Adient defines adjusted EBITDA as adjusted EBIT before depreciation and equity-based compensation, and its FY2026 reconciliation shows $34 of equity compensation. Deducting forecast SBC reproduces the weighted effect of **$(2.600695) per share**. [Adient FY2026 earnings release, definitions and reconciliation pp.9–10](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf), retrieved 24 November 2026. **[S/D]**

- **R2 — financing overlay:** Management guided both interest expense and cash interest to $180–185. The filing separately shows recurring banking fees of $20/$16/$18 and interest income of $24/$24/$28 in FY2026–24. Removing the unsupported additional 0.10%-of-revenue net charge reproduces the weighted **+$1.239130 per-share** effect. [Adient FY2026 earnings release, outlook p.2](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf); [FY2026 Form 10-K, Note 9 p.76](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), retrieved 24 November 2026. **[S/D]**

- **R3 — restructuring cash:** The restructuring-reserve table reports $83 of cash utilization, while the broader cash-flow bridge reports $105 of total restructuring cash. With $17 of acquisition and affiliate investment, corrected baseline other reinvestment is $122 and normalized owner cash flow recomputes to **$117.414250**. This baseline correction does not alter forecast values. [Adient FY2026 Form 10-K, Note 15 p.89](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm); [FY2026 earnings release, FCF bridge p.14](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf). **[S/D]**

- **C1 — consensus basis:** StockAnalysis reports $136.47 million FY2027 net income alongside $2.71 adjusted EPS. Those figures imply 50.357934 million shares, confirming that the fields use different bases. Rebased adjusted net income on the run’s share count is $206.774705. This remains a diagnostic only. [StockAnalysis, FY2027 forecast rows and non-GAAP note](https://stockanalysis.com/stocks/adnt/forecast/), retrieved 24 November 2026. **[S/D]**

- **C4 — amortization split:** The filing supports FY2027–31 amortization of $41/$34/$34/$33/$33. Calendar-weighted P1–P4 amounts recompute to $39.945205/$34.000000/$33.849315/$33.000000. Applying them leaves total D&A, cash flow, valuation and both operating balance sheets unchanged. [Adient FY2026 Form 10-K, Note 6 p.72](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm). **[S/D]**

## Final integrity checks

- Probabilities total **1.0000000000**, within 1e-9.
- Every probability is in a 0.05 step.
- Every outcome has an ID, name, probability and value.
- The earlier change logs contain every outcome changed by R1, R2 and C4.
- Unrounded weighted value is **$23.341936**.
- Using the printed outcome values: `0.60 × $38.90 + 0.35 × $0.00 + 0.05 × $0.00 = $23.34`.
- The final JSON parses, contains exactly three objects and exactly the fields `name`, `probability` and `fair_value`, and matches the table.

| Outcome table: ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Program renewal | 0.60 | **$38.90** |
| B | Buyer squeeze | 0.35 | **$0.00** |
| C | Financial restructuring | 0.05 | **$0.00** |

**Weighted fair value: $23.34 per share**

| Findings: ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

| Change log: Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

| Sensitivities: ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Program renewal", "probability": 0.6, "fair_value": 38.90},
  {"name": "Buyer squeeze", "probability": 0.35, "fair_value": 0.00},
  {"name": "Financial restructuring", "probability": 0.05, "fair_value": 0.00}
]
```