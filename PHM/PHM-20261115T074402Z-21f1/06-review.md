# PulteGroup final review

One small calculation error required correction. The refute stage used the 10.4% midpoint of **full-year 2026 SG&A guidance** as if it were Q4 guidance. Correcting the Q4 stub increases the final probability-weighted value from $87.08 to **$87.11 per share**.

No other arithmetic, schedule, probability, change-log or source-support error was found. Compare made no applied changes.

## SG&A correction

The company presentation places 10.3%–10.5% SG&A under FY2026 guidance, while Q4 guidance provides closings, gross margin, ASP, tax rate and community count—but no separate SG&A ratio. [PulteGroup, Q3 2026 Webcast Slides, Q4 and FY2026 guidance slide](https://s204.q4cdn.com/680895981/files/doc_earnings/2026/q3/presentation/Q3-2026-Webcast-Slides.pdf).

The implied Q4 SG&A rate is therefore:

- FY2026 midpoint home revenue: `10,973.638 YTD + 4,023.750 Q4 = 14,997.388`.
- FY2026 SG&A at 10.4%: `14,997.388 × 10.4% = 1,559.728`.
- Less filed nine-month SG&A: `1,559.728 − 1,160.497 = 399.231`.
- Implied Q4 SG&A rate: `399.231 ÷ 4,023.750 = 9.921873%`.

The filed YTD home revenue and SG&A are in [PulteGroup, Q3 2026 Form 10-Q, statement of operations p. 4](https://www.sec.gov/Archives/edgar/data/822416/000082241626000043/phm-20260930.htm).

Only P1 SG&A, net income, owner cash and explicit-period PV change. Revenue, invested capital, debt, P2–P10, terminal cash flow and terminal value remain unchanged.

## Changed P1 schedules

| ID | Revenue | SG&A before | SG&A after | NI before | NI after | Owner cash before | Owner cash after |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 16,266.072 | 10.225582% | **10.164425%** | 1,951.453 | **1,958.715** | 1,859.950 | **1,867.212** |
| O2 | 15,516.668 | 10.400000% | **10.335883%** | 1,707.567 | **1,714.830** | 2,070.733 | **2,077.996** |
| O3 | 15,477.867 | 10.573096% | **10.508779%** | 1,430.798 | **1,438.060** | 1,689.363 | **1,696.625** |
| O4 | 13,836.190 | 12.184232% | **12.112338%** | 746.650 | **753.913** | 1,612.852 | **1,620.114** |

## Discounting and terminal check

| ID | Explicit PV before | Explicit PV after | Terminal PV before and after | Equity value after | Exact per-share value |
|---|---:|---:|---:|---:|---:|
| O1 | 12,369.498 | **12,376.127** | 8,201.101 | 20,947.130 | **113.04944432** |
| O2 | 10,325.240 | **10,331.869** | 6,280.220 | 16,981.991 | **91.65000699** |
| O3 | 8,309.586 | **8,316.215** | 5,855.999 | 14,542.116 | **78.48226048** |
| O4 | 4,708.598 | **4,715.227** | 3,945.472 | 9,030.601 | **48.73719765** |
| O5 | — | — | Unchanged liquidation mechanism | 896.096 | **4.83613593** |

The exact effect is `+$0.03577531` for each operating outcome. Because O1–O4 carry 99% combined probability, the exact weighted effect is `+$0.03541756`.

## Applied-finding audit

- **R1 remains supported.** The Q4 guidance and filed nine-month figures support constructing P1 from dated components instead of back-solving it. After the review correction, the cumulative model-to-final changes are O1 $115.25→$113.05, O2 $92.59→$91.65, O3 $78.73→$78.48 and O4 $47.73→$48.74.
- **R2 remains supported.** The 2025 10-K says Del Webb communities are larger to spread amenity costs, but also describes housing as fragmented and highly competitive, including competition on community amenities. Reclassification from efficient scale to product merit/capital intensity remains appropriate and has zero valuation effect. [PulteGroup, 2025 Form 10-K, Business pp. 3–6](https://www.sec.gov/Archives/edgar/data/822416/000082241626000007/phm-20251231.htm).
- **Compare applied no discrepancies**, so no compare-stage value or probability required recomputation.

## Final checks

- Probability total: `0.20 + 0.48 + 0.18 + 0.13 + 0.01 = 1.0000000000`.
- Exact weighted value: `$87.11289616`.
- Weighted value from displayed outcome cents: `$87.11300000`.
- Both round to **$87.11**.
- Every outcome has an ID, unique name, probability and value.
- Every review-changed outcome appears in the change log.
- The final JSON parses, contains five objects, has exactly `name`, `probability` and `fair_value`, and repeats the final table.

Reproducible calculations are in [06-review-recompute.ps1](/C:/Users/Dylan/projects/company-reports/PHM/PHM-20261115T074402Z-21f1/workings/06-review-recompute.ps1).

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | O1 | 20% → 20% | $113.01 → **$113.05** |
| V1 | O2 | 48% → 48% | $91.61 → **$91.65** |
| V1 | O3 | 18% → 18% | $78.45 → **$78.48** |
| V1 | O4 | 13% → 13% | $48.70 → **$48.74** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Mix-led compounding | 20% | **$113.05** |
| O2 | Price discipline | 48% | **$91.65** |
| O3 | Volume-first reset | 18% | **$78.48** |
| O4 | Land-cycle retrenchment | 13% | **$48.74** |
| O5 | Financing break | 1% | **$4.84** |

**Weighted fair value: $87.11**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute used the 10.4% FY2026 SG&A guidance midpoint as the Q4 stub rate. The company slide labels 10.3%–10.5% as FY2026 guidance; filed YTD home revenue and SG&A imply a 9.921873% Q4 rate. Corrected P1 SG&A, NI, owner cash and explicit PV. | Confirmed | Yes | Exact: O1–O4 **+$0.03577531 each**; O5 **$0**; weighted **+$0.03541756**. Rounded effects: O1–O4 **+$0.04 each** and weighted **+$0.04**. |

```json
[
  {"name": "Mix-led compounding", "probability": 0.20, "fair_value": 113.05},
  {"name": "Price discipline", "probability": 0.48, "fair_value": 91.65},
  {"name": "Volume-first reset", "probability": 0.18, "fair_value": 78.48},
  {"name": "Land-cycle retrenchment", "probability": 0.13, "fair_value": 48.74},
  {"name": "Financing break", "probability": 0.01, "fair_value": 4.84}
]
```