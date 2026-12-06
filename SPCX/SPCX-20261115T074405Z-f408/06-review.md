# SPCX final review

One small reporting inconsistency required correction. The outcome values and probabilities remain unchanged, but the previously reported weighted value of **$24.08** does not recompute from the cent-rounded values in the outcome table and JSON. Those published inputs produce **$24.0728**, or **$24.07 per share**.

The full-precision schedules produce $24.075568. The final deliverable uses $24.07 so the outcome table, weighted calculation, and required cent-valued JSON agree exactly.

Calculations are reproduced in [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261115T074405Z-f408/workings/06-review-final-check.ps1).

## Calculation controls

- Valuation date: November 15, 2026.
- Schedule units: USD billions except shares and per-share values.
- Equity hurdle: `r = 5.15% + 4.41% = 9.5600%`.
- Terminal growth: 4.04%.
- Diluted shares: 14.114063709 billion.
- Excess assets: $62.378 billion.
- Debt share: `L = 38.844 / 153.621 = 25.2856%`.
- Period 1 ends November 15, 2027; period 10 ends November 15, 2036.
- Decimal test: `1.10² = 1.21`.
- Probabilities sum to exactly `1.000000000`.
- Every explicit-period operating balance sheet and owner-cash bridge reconciles.

The refute findings did not change the baseline, so it was not reprinted. Compare adopted no discrepancies and therefore changed no schedules, probabilities, or outcomes.

## Applied-finding recomputation

### R1: terminal debt capitalization

The corrected terminal formula is:

`TV = B11/(r−g) − i(1−T) × [D10/r + NB11/(r(r−g))]`

A separate 600-year numerical roll-forward of debt, net borrowing, interest, and terminal owner cash agreed with the closed form within $0.000000001 billion for every affected outcome.

| Outcome | Original value, exact | After R1, exact | Effect, exact | Effect to cents |
|---|---:|---:|---:|---:|
| O1 | $58.129272 | $57.261287 | $(0.867986) | $(0.87) |
| O2 | 21.543791 | 21.364530 | (0.179261) | (0.18) |
| O3 | 22.326254 | 22.259586 | (0.066668) | (0.07) |
| O4 | 21.543791 | 21.364530 | (0.179261) | (0.18) |
| O5 | 3.751898 | 3.921678 | +0.169780 | +0.17 |
| O6 | 0.000000 | 0.000000 | 0.000000 | 0.00 |
| Weighted | 25.048462 | 24.837034 | **(0.211428)** | **(0.21)** |

These results reproduce R1’s change log.

### R2: O1 terminal return

The source behind R2 continues to support the finding:

- The prospectus calls orbital compute unproven and says Terafab may fail, that its partners are not obligated to remain, and that definitive agreements may never be executed. These are sourced facts. [SEC, Space Exploration Technologies Corp. prospectus, risk factors pp. 38 and 43 and Terafab discussion p. 170](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm).
- Nine-month SI capex was $39.995 billion out of $48.069 billion total, sourced facts; **83.2%** is derived. [SEC, Space Exploration Technologies Corp. Q3 2026 Form 10-Q, Note 18, pp. 32–33](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

Both filings were reopened November 15, 2026 at approximately 03:04 CST.

Capping O1’s terminal marginal return at `r` produces:

- Terminal NOPAT: $126.246298 billion.
- Terminal net investment: `$126.246298 × 4.04% / 9.56% = $53.350946 billion`.
- Implied marginal return: exactly 9.5600%.
- R1 value: $57.261287.
- Corrected value: $52.184844.
- O1 effect: $(5.076442), or $(5.08).
- Weighted effect: $(0.761466), or $(0.76).

This reproduces R2. Retaining the correction is a judgment supported by the cited primary evidence; it does not change the outcome probability.

## Changed terminal schedules

Only schedules affected by R1 or R2 are shown. Explicit periods 1–10 were unchanged. P11 is the terminal cash year, and terminal value is measured at the end of P10.

| Outcome | P11 revenue | EBIT | NOPAT | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | P10 debt | Terminal value | PV of terminal | Final value/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $468.180 | $159.805 | $126.246 | $74.909 | $114.214 | $4.682 | $9.364 | $53.351 | $13.490 | $183.604 | $1,342.139 | $538.614 | $52.184844 |
| O2 | 312.120 | 72.870 | 57.567 | 62.424 | 81.151 | 3.121 | 3.121 | 24.970 | 6.314 | 139.734 | 572.619 | 229.798 | 21.364530 |
| O3 | 156.060 | 41.866 | 33.074 | 20.288 | 26.530 | 1.561 | 0.780 | 8.583 | 2.170 | 47.568 | 437.755 | 175.675 | 22.259586 |
| O4 | Same as O2 | Same | Same | Same | Same | Same | Same | Same | Same | Same | Same | Same | 21.364530 |
| O5 | 93.636 | 4.994 | 3.945 | 18.727 | 20.808 | — | 0.468 | 2.549 | 0.645 | 31.625 | 14.427 | 5.790 | 3.921678 |

O6 was unchanged but was recomputed for the final check. Its two-period receipts have a present value of negative $80.916014 billion; after $62.378 billion of excess assets, unfloored equity is negative $18.538014 billion. The common-equity floor therefore remains $0.00.

## Final-value reconciliation

| Outcome | Prior reported value | Recomputed exact value | Final cent value |
|---|---:|---:|---:|
| O1 | $52.18 | $52.184844 | $52.18 |
| O2 | 21.36 | 21.364530 | 21.36 |
| O3 | 22.26 | 22.259586 | 22.26 |
| O4 | 21.36 | 21.364530 | 21.36 |
| O5 | 3.92 | 3.921678 | 3.92 |
| O6 | 0.00 | 0.000000 | 0.00 |

The exact schedule values weight to $24.075568. The cent-valued table and JSON calculate as:

`15%×52.18 + 38%×21.36 + 29%×22.26 + 6%×21.36 + 10%×3.92 + 2%×0.00 = 24.0728`

Therefore the table-consistent weighted value is **$24.07**.

The final JSON parses successfully, contains exactly six objects with only `name`, `probability`, and `fair_value`, and matches the final table.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | Weighted | 100% → 100% | $24.08 → **$24.07** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated flywheel | 15% | **$52.18** |
| O2 | Terrestrial platform | 38% | **$21.36** |
| O3 | Connectivity refuge | 29% | **$22.26** |
| O4 | Tesla combination | 6% | **$21.36** |
| O5 | Capital impairment | 10% | **$3.92** |
| O6 | Financing reorganization | 2% | **$0.00** |

**Weighted fair value: $24.07 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The refute and compare tables reported $24.08 from full-precision schedules, but their displayed cent-valued outcomes calculate to $24.0728. The Review deliverable requires the weighted value to reproduce from the table and matching cent-valued JSON, so the published weighted total is corrected from $24.08 to $24.07. No outcome value or probability changed. | Confirmed | Yes | Outcomes: $0.00 each; displayed weighted value: **$(0.01)** |

```json
[
  {"name": "Integrated flywheel", "probability": 0.15, "fair_value": 52.18},
  {"name": "Terrestrial platform", "probability": 0.38, "fair_value": 21.36},
  {"name": "Connectivity refuge", "probability": 0.29, "fair_value": 22.26},
  {"name": "Tesla combination", "probability": 0.06, "fair_value": 21.36},
  {"name": "Capital impairment", "probability": 0.10, "fair_value": 3.92},
  {"name": "Financing reorganization", "probability": 0.02, "fair_value": 0.00}
]
```