# QNT — Review

The final valuation recomputes correctly. One copying error was fixed: Compare renamed O5 from the weigh-stage **Capital failure** to **Funding failure** without redefining the outcome or logging a change. The canonical name is restored. No probability, value, schedule or sensitivity changes.

## Recalculation

An independent rebuild from the stated drivers reproduced:

| ID | Earlier exact value | Review recomputation |
|---|---:|---:|
| O1 | $6.465902 | $6.465902 |
| O2 | $2.107683 | $2.107683 |
| O3 | $5.168698 | $5.168698 |
| O4 | $5.117499 | $5.117499 |
| O5 | $0.000000 | $0.000000 |

O1 and O2 were rebuilt through all ten periods, including the corrected FY2027 revenue anchor, operating-balance-sheet rolls, interest, taxes, owner cash flow, repeated-multiplication discount factors and terminal value:

- O1: explicit PV $(968.256)m; period-11 NOPAT $190.499m; terminal net investment $63.500m; terminal value $2,312.099m; equity value $1,756.076m.
- O2: explicit PV $(1,229.039)m; period-11 NOPAT $15.512m; terminal net investment $6.650m; terminal value $60.283m; equity value $572.426m.
- Every balance-sheet and owner-capital roll closes within $0.000001m.

No schedule is reprinted because the review changed no schedule.

## Applied-finding checks

- **R1:** The prospectus identifies TKET as open-source and usable across hardware platforms, and warns that open-source distribution can reduce barriers to entry. Nexus activity discloses organizations and jobs, not retention or switching costs. O3’s `R = r` remains supported. Recomputed O3 changes from $5.240058 to $5.168698, for a $(0.007136) weighted effect. [Quantinuum prospectus, lines 384, 523–524 and 2096–2103](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm); [Q3 release, line 65](https://www.sec.gov/Archives/edgar/data/2110105/000162828026071000/q32026earningspressrelease.htm), retrieved November 24, 2026.
- **R2:** The original sensitivity froze period-7 ratios in explicit periods but used `Margin[9]` in terminal EBIT. The corrected pre-fade sensitivities reproduce. [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/QNT/QNT-20261124T201948Z-947e/workings/03-model-dcf.ps1:150).
- **R3:** The filed $0.336m related-party receivable increases O5 recovery by $0.168m. Discounted unfloored value reproduces from $(0.450530) to $(0.450097); the zero equity floor remains binding. [Quantinuum Form 10-Q, balance sheet lines 178–190](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), retrieved November 24, 2026.
- **R4:** TTM D&A reproduces as `$29.775m + $27.868m − $22.442m = $35.201m`; it does not drive forecast ratios. [Prospectus cash-flow statement, lines 6062–6071](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm); [Form 10-Q cash-flow statement, lines 291–299](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm).
- **C1:** Management’s more-than-100% FY2027 growth expectation and backlog statement support correcting the unsupported O1/O2 guidance misses. The $65m figure remains a disclosed midpoint-based judgment. The review reproduces the weighted value moving from $4.000873 to $3.571239, an effect of $(0.429634). [Q3 corrected transcript, page 7 lines 320–323 and page 18 lines 823–826](https://ir.quantinuum.com/static-files/a15ce86a-3077-4bc1-acf4-604b5d2aad88), retrieved November 24, 2026.

## Final checks

- Probabilities sum to **1.000000000** and are all in 0.05 steps.
- Every outcome has an ID, canonical name, probability and value.
- R1’s O3 change and C1’s O1/O2 changes appear in their stage change logs.
- Exact weighted value is **$3.571238914**.
- Using the table’s printed values gives `0.20×6.47 + 0.35×2.11 + 0.10×5.17 + 0.20×5.12 + 0.15×0 = $3.5735`, which rounds to **$3.57**.
- The final JSON parses, contains exactly `name`, `probability` and `fair_value`, and matches the table.
- Independent calculation record: [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/QNT/QNT-20261124T201948Z-947e/workings/06-review-recompute.ps1:1).

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform leader | 0.20 | $6.47 |
| O2 | Sovereign specialist | 0.35 | $2.11 |
| O3 | Software survivor | 0.10 | $5.17 |
| O4 | Modality displaced | 0.20 | $5.12 |
| O5 | Capital failure | 0.15 | $0.00 |

**Weighted fair value: $3.57 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare copied O5’s name as “Funding failure,” although the weigh, model and refute outcome tables define O5 as “Capital failure”; no cause change was made or logged. | Confirmed; canonical name restored | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O5 | $0.00 | $0.00 | $0.00 | $0.00 |

```json
[
  {"name":"Platform leader","probability":0.20,"fair_value":6.47},
  {"name":"Sovereign specialist","probability":0.35,"fair_value":2.11},
  {"name":"Software survivor","probability":0.10,"fair_value":5.17},
  {"name":"Modality displaced","probability":0.20,"fair_value":5.12},
  {"name":"Capital failure","probability":0.15,"fair_value":0.00}
]
```