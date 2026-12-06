# AVGO — Review

**Conclusion:** No errors required correction. Refute and Compare did not change or add an outcome, probability, or per-share value. The independently recomputed values match the final model, and all integrity checks pass.

Figures are labeled **S** (sourced), **D** (derived), or **J** (judgment). Monetary amounts are USD; company amounts are billions unless stated per share.

## Recalculation

The independent audit recomputed each outcome’s cash flows, discount factors, terminal value, and equity value from its stated drivers. Every going-concern balance sheet balanced, and every terminal reinvestment calculation matched `(g / R) × period-11 NOPAT`.

| ID | Earlier value | Recomputed value | Difference |
|---|---:|---:|---:|
| O1 | $521.735 D | $521.735 D | $0.000 |
| O2 | $318.530 D | $318.530 D | $0.000 |
| O3 | $125.045 D | $125.045 D | $0.000 |
| O4 | $247.077 D | $247.077 D | $0.000 |
| O5 | $144.385 D | $144.385 D | $0.000 |
| O6 | $0.000 D | $0.000 D | $0.000 |

Because Refute and Compare changed no outcomes, there are no revised schedules to reprint.

## Applied-finding source checks

- **R1—working-capital classification:** Reopened Broadcom’s Q3 2026 balance sheet and Note 3. Receivables were $13.707 billion, inventory $4.523 billion, other current assets $9.968 billion, accounts payable $4.000 billion, and employee compensation liabilities $1.506 billion. Other current liabilities of $13.080 billion included $0.622 billion of interest payable. Excluding that financing liability gives operating NWC of $10.234 billion rather than $9.612 billion. This confirms R1. It affected the historical classification and opening-capital comparison but not the forecast’s separately specified opening NWC, so its reproduced valuation effect remains $0.00 per share. **S/D.** [Broadcom, Form 10-Q for the quarter ended August 2, 2026, balance sheet p. 2 and Note 3 p. 11](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm), retrieved November 24, 2026.

- **R2—D&A bridge:** FY2025 cash-flow D&A comprised $8.201 billion of intangible/ROU amortization and $0.574 billion of depreciation. The Q3 2026 filing reported nine-month amounts of $6.047 billion and $0.484 billion, versus $6.116 billion and $0.426 billion in the comparative period. Consequently, TTM accounting D&A is $8.764 billion. Acquisition-related amortization plus depreciation is $8.626 billion, leaving at most $0.138 billion of ROU/other amortization. This confirms R2’s revised baseline presentation. The forecast already used acquisition-amortization schedules and PP&E depreciation, so the reproduced valuation effect remains $0.00 per share. **S/D.** [Broadcom, FY2025 Form 10-K, cash flows p. 51, PP&E p. 66, leases pp. 67–68 and intangibles pp. 68–69](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf); [Broadcom, Q3 2026 Form 10-Q, cash flows p. 5 and income statement pp. 2–3](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm), retrieved November 24, 2026.

Compare had no adopted discrepancy, so it created no additional sourced change to recheck.

## Integrity checks

- Probabilities total exactly **1.000000000000**, within `1e-9`. **D.**
- Outcomes at or above 0.10 use 0.05 steps; the two unlikely outcomes use permissible 0.01 steps. **D.**
- Every outcome has a unique ID, name, probability, and non-negative value.
- The full-precision weighted value is `$301.2569`; rounded to cents, it is `$301.26`. **D.**
- Recomputing from the outcome values printed below gives `$301.2593`, also `$301.26`. **D.**
- Refute and Compare changed zero outcomes; therefore zero change-log and sensitivity rows are required.
- The final JSON parses, contains exactly `name`, `probability`, and `fair_value`, and matches the cent-rounded table.
- Calculations are reproducible in [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261124T202025Z-1389/workings/06-review-final-check.ps1).

## Final tables

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Open Standard | 0.20 J | $521.74 D |
| O2 | Design-In Harvest | 0.45 J | $318.53 D |
| O3 | Silicon Displacement | 0.15 J | $125.05 D |
| O4 | Software Escape | 0.10 J | $247.08 D |
| O5 | Financing Unwind | 0.07 J | $144.39 D |
| O6 | Restructuring | 0.03 J | $0.00 D |

**Weighted fair value: $301.26 per share D**

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Open Standard","probability":0.20,"fair_value":521.74},
  {"name":"Design-In Harvest","probability":0.45,"fair_value":318.53},
  {"name":"Silicon Displacement","probability":0.15,"fair_value":125.05},
  {"name":"Software Escape","probability":0.10,"fair_value":247.08},
  {"name":"Financing Unwind","probability":0.07,"fair_value":144.39},
  {"name":"Restructuring","probability":0.03,"fair_value":0.00}
]
```