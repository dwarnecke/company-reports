# LAR — Review stage

No error requires correction. The five outcomes changed by refute reproduce exactly from their drivers, compare made no valuation changes, probabilities total 1.00, and the final JSON parses and matches the outcome table.

No schedules are reprinted because review changed none.

## Independent recomputation

US$ millions except per-share values.

| Outcome | Explicit PV | Finite terminal PV | Equity value | Recomputed per share | Refute value | Difference |
|---|---:|---:|---:|---:|---:|---:|
| O1 Steady Harvest | 204.977366 | 124.847289 | 406.505655 | **$2.348386** | $2.348386 | $0.000000 |
| O2 Modular Growth | 276.179035 | 251.960023 | 604.820059 | **$3.494050** | $3.494050 | $0.000000 |
| O3 Cauchari Buildout | 326.225425 | 705.799113 | 1,108.705538 | **$6.405000** | $6.405000 | $0.000000 |
| O4 PPG First | 218.831469 | 580.572592 | 876.085060 | **$5.061150** | $5.061150 | $0.000000 |
| O5 Dual Buildout | 340.077708 | 1,165.737422 | 1,582.496131 | **$9.142092** | $9.142092 | $0.000000 |

The independent terminal calculation reconstructed each asset’s period-11 cash flow, NOPAT-based reinvestment, finite growing annuity and period-10 discount factor separately.

## Change verification

The applied refute findings remain supported:

- **R1:** The old schedule used common net income in the return-on-new-capital formula. Replacing it with `NOPAT × g / r` reproduces a weighted **+$0.296438** effect.
- **R2:** Stage 1 reserves extend through 2060; Stage 2 has a 40-year operating case; PPG has a 30-year life. The resulting 24-, 31-/33-, and 25-payment post-period-10 annuities reproduce a weighted **−$0.473582** effect. [Lithium Argentina, 2026 Cauchari-Olaroz S-K 1300 Technical Report, reserve table and mine-life discussion](https://www.sec.gov/Archives/edgar/data/1440972/000106299326005797/exhibit99-1.htm); [Q3 2026 MD&A, Stage 2 and PPG study summaries](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm).
- **R3:** PPG’s filed sustaining capex is $324/t. At 50ktpa and 33% ownership, the correction reproduces a weighted **−$0.008351** effect. [Lithium Argentina, Q3 2026 MD&A, PPG summary, lines 188–211](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm).
- **R4:** RIGI remains correctly removed from the moat classification. The statute makes the regime available to qualifying project vehicles rather than exclusively to LAR. Its modeled economic benefits remain unchanged. [Argentina, Law 27,742, RIGI Title VII](https://www.boletinoficial.gob.ar/detalleAviso/primera/310189/20240708?busqueda=2).
- **R5:** The corrected pre-fade sensitivity affects only the sensitivity, not the principal values.

Sources were reopened November 14, 2026 at approximately 23:33 Central Time.

## Integrity checks

- Probability sum: **1.0000000000**.
- Full-precision weighted value: **$4.5663291188**.
- Weighted value using displayed cents: **$4.5657**.
- Both round to **$4.57**.
- O1–O5 appear in the R1 and R2 change logs; O4 and O5 also appear in R3.
- All seven outcomes have an ID, unique name, probability and value.
- JSON contains exactly seven objects and exactly `name`, `probability`, and `fair_value`.
- JSON probabilities and two-decimal values match the table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Steady Harvest | 18% | **$2.35** |
| O2 | Modular Growth | 27% | **$3.49** |
| O3 | Cauchari Buildout | 14% | **$6.41** |
| O4 | PPG First | 13% | **$5.06** |
| O5 | Dual Buildout | 18% | **$9.14** |
| O6 | Operating Impairment | 8% | **$0.00** |
| O7 | Financial Restructuring | 2% | **$0.00** |

**Weighted fair value: $4.57 per share**

## Ledger

No review findings were added; nothing required fixing.

```json
[
  {"name": "Steady Harvest", "probability": 0.18, "fair_value": 2.35},
  {"name": "Modular Growth", "probability": 0.27, "fair_value": 3.49},
  {"name": "Cauchari Buildout", "probability": 0.14, "fair_value": 6.41},
  {"name": "PPG First", "probability": 0.13, "fair_value": 5.06},
  {"name": "Dual Buildout", "probability": 0.18, "fair_value": 9.14},
  {"name": "Operating Impairment", "probability": 0.08, "fair_value": 0.00},
  {"name": "Financial Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```