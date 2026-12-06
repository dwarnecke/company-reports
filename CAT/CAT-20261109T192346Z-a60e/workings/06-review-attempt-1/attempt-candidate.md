# Caterpillar (CAT) — Review stage

## Review result

The corrected valuations, probabilities, partition and weighted value all pass the final recomputation. No outcome value or probability changes.

One small documentation error was fixed: R1 described the dealer agreements as non-exclusive. Caterpillar’s filing says the **trademark license** is non-exclusive; the sales-and-service agreements are terminable at will, primarily on 90 days’ notice. This wording correction has no valuation effect. [Caterpillar 2025 Form 10-K, Item 1, distribution section](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm).

Calculations are reproducible in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/CAT/CAT-20261109T192346Z-a60e/workings/06-review-final.ps1).

## Recomputed changed schedules

The Refute stage changed only O1–O4’s terminal reinvestment and O5’s pre-default cash treatment. Compare made no changes. P1–P10 operating schedules, the baseline, shares, excess assets and probabilities were not changed and therefore are not reprinted.

For O1–O4:

\[
\text{Required P11 investment}
=
\frac{\text{NOPAT}_{11}-\text{NOPAT}_{10}}{9.27\%}
\]

\[
\text{Corrected P11 owner cash}
=
\text{NI}_{11}-(1-L)\times\text{Required investment}
\]

The ten-period discount factor is **2.426662789840** and its reciprocal is **0.412088570438**, calculated by repeated decimal multiplication.

USD millions except per-share amounts.

| Outcome | Explicit PV, P1–P10 | Corrected P11 cash | Terminal PV | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 96,110.687825 | 17,764.919776 | 116,757.901029 | 2,269 | 215,137.588854 | **$468.307177** |
| O2 | 80,793.746726 | 14,001.809997 | 85,228.742472 | 2,269 | 168,291.489199 | **$366.333530** |
| O3 | 56,252.464116 | 8,661.344027 | 49,095.472880 | 2,269 | 107,616.936996 | **$234.258384** |
| O4 | 57,556.414743 | 11,421.084124 | 64,738.627639 | 2,269 | 124,564.042382 | **$271.148503** |

### Changed terminal rows

| Outcome | P10 end | P10 owner cash | P11 end | Required P11 investment | Corrected P11 owner cash | Incremental return |
|---|---|---:|---|---:|---:|---:|
| O1 | 2036-11-09 | 20,323.938586 | 2037-11-09 | 7,318.835464 | 17,764.919776 | 9.270000% |
| O2 | 2036-11-09 | 15,484.897749 | 2037-11-09 | 4,657.184050 | 14,001.809997 | 9.270000% |
| O3 | 2036-11-09 | 9,496.399819 | 2037-11-09 | 2,236.920760 | 8,661.344027 | 9.270000% |
| O4 | 2036-11-09 | 12,328.869816 | 2037-11-09 | 2,900.049308 | 11,421.084124 | 9.270000% |

These independently reproduce the Refute-stage values to less than $0.000001 per share.

### O5 distress treatment

| Period | End date | Owner cash | Treatment |
|---|---|---:|---|
| P1 | 2027-11-09 | 5,648.346155 | Retained, not distributed |
| P2 | 2028-11-09 | (596.663900) | Paid from retained cash |
| P3 | 2029-11-09 | (4,713.938555) | Paid from retained cash before default |

Opening excess assets plus P1–P3 cash equal **$2,606.743700 million**. Therefore no new common contribution is required. O5 nevertheless has zero common value because its defined mechanism stipulates qualifying default or restructuring and zero common recovery.

## Applied-change checks

- **R1:** The valuation effects reproduce exactly from the original drivers: O1 −$46.634354, O2 −$24.925136, O3 −$12.650875 and O4 −$14.756178. The filing confirms that agreements are terminable at will primarily on 90 days’ notice. The earlier “non-exclusive agreement” wording is corrected below; only the trademark license is expressly described that way.
- **R2:** Retained cash covers O5’s P2–P3 deficits. Reported value remains zero; the original negative unfloored treatment was inconsistent.
- **R3:** The corrected owner-cash-margin ranges reproduce:

| Outcome | P1–P4 | P5–P10 |
|---|---:|---:|
| O1 | 10.9504%–13.3492% | 13.8038%–14.2254% |
| O2 | 11.2421%–12.7749% | 12.9163%–12.9605% |
| O3 | 10.5244%–11.2325% | 9.6869%–11.4356% |
| O4 | 8.8511%–11.0389% | 10.4175%–13.2206% |

- **R4:** Caterpillar expressly states that SBC is excluded from segment profit. The Q3 reconciliation remains `2,143 + 1,831 + 622 − 2 + 264 − 4,214 = $644 million`, or **3.113819%** of revenue, supporting the conclusion that corporate reconciliation expense captures SBC and other excluded items. [2025 Form 10-K, Note 25, segment methodology and reconciliation](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm); [3Q26 results, segment tables](https://www.sec.gov/Archives/edgar/data/18230/000001823026000052/ex991toformcat3q2026earnin.htm).
- **Compare stage:** It applied no findings, so no model edit required rechecking.

## Partition check

| Scheduled outcome | Default | First O3 pass | First O4 pass | O1 P5 | O1 P10 | Assigned |
|---|---:|---:|---:|---:|---:|---|
| O1 | — | — | — | 1 | 1 | O1 |
| O2 | — | — | — | 0 | 0 | O2 residual |
| O3 | — | P4 | — | 0 | 0 | O3 |
| O4 | — | — | P3 | 0 | 0 | O4 |
| O5 | P3 | P3 | P2 | 0 | 0 | O5 by priority |

The ordered rule—O5, O3, O4, O1, then O2 residual—resolves every apparent overlap and covers every future.

The probability sum is exactly **1.000000000000**. The unrounded weighted value is **$360.843834492**. Weighting the two-decimal values used in the table and JSON gives **$360.843900**, also **$360.84** to the cent.

The final JSON parses successfully; IDs are unique; probability and fair-value fields are numeric; and every field matches the final table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Power Platform | 32% | **$468.31** |
| O2 | Diversified Conversion | 37% | **$366.33** |
| O3 | Capacity Overhang | 16% | **$234.26** |
| O4 | Industrial Retrenchment | 14% | **$271.15** |
| O5 | Financial Distress | 1% | **$0.00** |

**Weighted fair value: $360.84 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Assumption | R1 described Caterpillar’s dealer agreements as non-exclusive. The 2025 10-K says the dealer’s trademark license is non-exclusive; the sales-and-service agreements grant a geographic service territory and are terminable at will primarily on 90 days’ notice. Correct the wording. R1’s valuation remains supported by terminability, rival networks and absent disclosed service/unit economics. | Confirmed | Yes | O1–O5 **$0.00**; weighted **$0.00** |

```json
[
  {
    "id": "O1",
    "name": "Power Platform",
    "description": "Long-dated power orders convert, the power-generation and services tests are achieved, and the installed dealer and service base produces durable cash generation.",
    "probability": 0.32,
    "fair_value": 468.31
  },
  {
    "id": "O2",
    "name": "Diversified Conversion",
    "description": "Backlog substantially converts across the diversified segments, but power and services do not satisfy the full platform tests and normal cyclicality continues.",
    "probability": 0.37,
    "fair_value": 366.33
  },
  {
    "id": "O3",
    "name": "Capacity Overhang",
    "description": "Power backlog initially ships before cancellations, deferrals or substitutes leave new engine and turbine capacity underutilized and margins recover after investment is cut.",
    "probability": 0.16,
    "fair_value": 234.26
  },
  {
    "id": "O4",
    "name": "Industrial Retrenchment",
    "description": "Construction and mining demand contract, dealers destock and Cat Financial credit weakens while Power and Energy avoids the specific capacity-overhang mechanism.",
    "probability": 0.14,
    "fair_value": 271.15
  },
  {
    "id": "O5",
    "name": "Financial Distress",
    "description": "A combined industrial, capacity and financing shock causes qualifying default, coercive restructuring, insolvency or liquidation with zero common recovery.",
    "probability": 0.01,
    "fair_value": 0.00
  }
]
```