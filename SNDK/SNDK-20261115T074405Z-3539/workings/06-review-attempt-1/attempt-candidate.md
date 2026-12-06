# Review

The corrected model passes the independent rebuild. All five outcome values reproduce to the cent. One presentation error required correction: weighting the cent-valued outcomes shown in the final table and JSON produces **$1,205.10**, not the previously reported $1,205.11. The underlying unrounded model value remains $1,205.106036 per share.

Valuation date: **November 15, 2026**. Figures below are USD millions except per-share amounts. No Compare-stage finding was applied, so the review covered Refute findings R1–R3, R5 and R6.

## Recalculation basis

The independent calculation used:

- Equity hurdle \(r=9.56\%\), terminal growth \(g=2.00\%\).
- Diluted shares: 151 million.
- Excess assets: $4,398 million.
- Owner cash flow: net income attributable to common + D&A − capex − working-capital investment − other reinvestment. Net borrowing remains zero.
- Terminal value: period-10-derived terminal owner cash divided by \(r-g\).
- Period-end discounting by repeated decimal multiplication.
- Corrected period-1 final stub: 45/91 of a quarter.
- Revolver fees: $1,500 × 0.175% = $2.625 million annually for periods 1–4 and $2.143151 million for the 298 days through September 9, 2031.
- Corrected operating NWC:

\[
6{,}585+3{,}016+(574-70)-736-549-329-447-1{,}529
=6{,}515
\]

Opening invested capital remains $13,736 million; residual other operating capital becomes $6,516 million.

## Independent recomputation

| Outcome | Explicit cash-flow PV | Terminal value | Terminal-value PV | Exact per-share value | Reported value |
|---|---:|---:|---:|---:|---:|
| O1 HBF Platform | $210,557.419281 | $259,589.593793 | $104,175.847687 | $2,113.452099 | **$2,113.45** |
| O2 Contracted Reset | $185,207.358903 | $198,803.483809 | $79,781.786112 | $1,784.020828 | **$1,784.02** |
| O3 Capacity Rebalance | $70,691.807867 | $74,410.848490 | $29,861.802645 | $695.043778 | **$695.04** |
| O4 Contract Unwind | $13,931.864079 | $30,532.315758 | $12,252.917497 | $202.534977 | **$202.53** |
| O5 Execution Fracture | $25,462.172818 | $50,767.575008 | $20,373.525318 | $332.673498 | **$332.67** |

These results independently reproduce the Refute-stage schedules. No schedule changed during Review, so none is reprinted. The reproducible calculation is in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261115T074405Z-3539/workings/06-review-final.ps1).

## Applied-finding verification

| Finding | Independently reproduced per-share effects | Source verification and conclusion |
|---|---|---|
| R1 | O1 +$6.298270; O2 +$5.247744; O3 +$1.775805; O4 +$0.369247; O5 +$0.703335; weighted +$3.422548 | **Confirmed.** Sandisk states that FY2027 has four 13-week quarters. The original components covered 364 days; changing the last stub from 44/91 to 45/91 covers the full valuation year. [Sandisk, FY2027 Q1 Form 10-Q, Note 1, p. 11](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm). |
| R2 | O1 −$0.054399; O2 −$0.054399; O3 −$0.052812; O4 −$0.059823; O5 −$0.054355; weighted −$0.054384 | **Confirmed.** The $1.5 billion undrawn revolver carries a 0.175% commitment fee and expires September 9, 2031. [Sandisk, FY2027 Q1 Form 10-Q, Note 8, pp. 18–19](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm). |
| R3 | +$0.049216 for every outcome and weighted value | **Confirmed.** The $70 million time deposit is a short-term investment included in other current assets. Removing it from operating NWC prevents it from entering terminal working-capital growth. [Sandisk, FY2027 Q1 Form 10-Q, Note 6, pp. 16–17](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm). |
| R5 | $0 for every outcome and weighted value | **Confirmed as a classification correction.** The filing supports installed Flash Ventures capacity, shared funding and contractual dependence but does not evidence a comparative cost-per-bit or yield advantage over NAND competitors. Efficient scale remains the supported classification. [Sandisk, FY2026 Form 10-K, Business and Risk Factors, pp. 6 and 18–21](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm). |
| R6 | $0 for every outcome and weighted value | **Confirmed as a classification correction.** The filing separately describes approximately 8,000 issued patents and trade-secret safeguards while acknowledging expiry, invalidation, design-around, disclosure and independent-discovery risks. Neither supports terminal excess returns in the model. [Sandisk, FY2026 Form 10-K, “Patents, licenses and proprietary rights” and Risk Factors, pp. 6–7 and 19–20](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm). |

The filings were re-opened on November 15, 2026 at approximately 03:10 CST. Filing disclosures above are sourced facts; fee, timing, NWC and valuation effects are derived amounts. No new judgment was introduced.

The probabilities sum to exactly 1.000000. Every outcome has an ID, name, probability and value, and every outcome changed by R1–R3 appears in the Refute change log. The final JSON parsed successfully with five rows and exactly the fields `name`, `probability` and `fair_value`.

The previously disclosed October 2–November 15 balance-sheet information gap remains unresolved as R8; Review found no new evidence or reliable signed effect and therefore did not add a duplicate ledger finding.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| V1 | Weighted | 100% → 100% | $1,205.11 → **$1,205.10** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | HBF Platform | 0.10 | **$2,113.45** |
| O2 | Contracted Reset | 0.40 | **$1,784.02** |
| O3 | Capacity Rebalance | 0.35 | **$695.04** |
| O4 | Contract Unwind | 0.10 | **$202.53** |
| O5 | Execution Fracture | 0.05 | **$332.67** |

**Weighted fair value: $1,205.10 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The prior $1,205.11 weighted output used unrounded schedule values. The required final table and JSON contain cent-valued outcomes, whose reproduced sum is \(0.10×2{,}113.45+0.40×1{,}784.02+0.35×695.04+0.10×202.53+0.05×332.67=1{,}205.1035\), which rounds to $1,205.10. | Confirmed | Yes; $1,205.11 → $1,205.10 | Exact displayed effect: O1–O5 $0.00; weighted **−$0.01**. |

```json
[
  {"name": "HBF Platform", "probability": 0.10, "fair_value": 2113.45},
  {"name": "Contracted Reset", "probability": 0.40, "fair_value": 1784.02},
  {"name": "Capacity Rebalance", "probability": 0.35, "fair_value": 695.04},
  {"name": "Contract Unwind", "probability": 0.10, "fair_value": 202.53},
  {"name": "Execution Fracture", "probability": 0.05, "fair_value": 332.67}
]
```