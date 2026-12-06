# Boeing (NYSE: BA) — Review stage

The corrected DCF schedules reproduce. Two small output inconsistencies required fixes:

- O2’s test schedule still showed more than the single 12-month ODA suspension adopted by R3. It now shows zero global-interruption months and 12 ODA-suspension months in P1 only.
- The final cent-rounded outcome values weight to **$85.4154**, which reports as **$85.42**, not $85.41.

The underlying unrounded scenario calculation remains **$85.413760**. The $0.01 reporting change makes the final table, weighted value, and required cent-rounded JSON internally consistent.

Calculations and JSON validation reproduce in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/BA/BA-20261109T213919Z-8894/workings/06-review-final.ps1). The decimal check returned `19 / 8 = 2.375`.

## Applied-finding review

### R1 — terminal steady state

R1 independently reproduced for all five affected operating outcomes.

The corrected terminal construction is:

- `net investment = 3% × P10 invested capital`;
- `capex = D&A − working-capital investment − other reinvestment + net investment`;
- `net borrowing = L × net investment`;
- `owner cash = common income − net investment + net borrowing`.

This makes terminal invested capital, debt, revenue and Gordon owner cash grow consistently at 3%.

### Corrected terminal schedules

USD millions except per-share values. Only the terminal schedules changed under R1; periods 1–10 remain as printed in the model stage.

| ID | P10 invested capital | Terminal revenue | Common NI | D&A | WC investment | Corrected net investment | Corrected capex | Net borrowing | Owner cash | Before/share | Corrected/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O2 | 54,388.971 | 84,947.308 | 391.354 | 2,038.735 | 247.419 | 1,631.669 | 3,422.985 | 1,882.853 | 642.537 | $0.463485 | **$1.012258** |
| O3 | 61,578.683 | 117,123.123 | 1,818.851 | 2,810.955 | 341.135 | 1,847.360 | 4,317.180 | 2,131.748 | 2,103.239 | $25.755811 | **$25.878718** |
| O4 | 54,953.249 | 131,840.907 | 3,855.240 | 3,164.182 | 384.003 | 1,648.597 | 4,428.777 | 1,902.387 | 4,109.029 | $65.451261 | **$65.385610** |
| O5 | 53,010.080 | 148,133.710 | 8,776.024 | 3,555.209 | 431.457 | 1,590.302 | 4,714.054 | 1,835.118 | 9,020.839 | $130.102261 | **$129.708834** |
| O6 | 73,520.832 | 167,088.688 | 8,847.477 | 4,010.129 | 583.999 | 2,205.625 | 5,631.754 | 2,545.165 | 9,187.017 | $130.100516 | **$128.817374** |

Each value rounds to the refute-stage corrected outcome value. R1’s signed effects and change-log entries therefore reproduce.

### R3 — O2 regulatory test

R3’s source supports an ODA suspension without a global delivery interruption. The FAA states that it and Boeing issued certificates on alternating weeks before full certificate authority returned, demonstrating that FAA-issued certificates can permit deliveries while Boeing itself lacks that authority. [FAA, *After Months of Safety Review, FAA Allows Boeing to Resume Issuing Certificates for New Airplanes*, paragraphs 1–3 and “Additional information,” retrieved November 9, 2026, 16:56 CST](https://www.faa.gov/newsroom/after-months-safety-review-faa-allows-boeing-resume-issuing-certificates-new-airplanes).

The model driver retained the old `12,12,6` duration in both the global-interruption and ODA fields. That contradicted R3’s adopted representative path of zero global interruption and one 12-month ODA suspension.

The corrected schedule is:

| Period | Global interruption months | ODA-suspension months | Current threshold pass | Historical O2 assignment |
|---|---:|---:|---:|---:|
| P1 | 0 | 12 | 1 | 1 |
| P2 | 0 | 0 | 0 | 1 |
| P3 | 0 | 0 | 0 | 1 |
| P4 | 0 | 0 | 0 | 1 |
| P5 | 0 | 0 | 0 | 1 |
| P6 | 0 | 0 | 0 | 1 |
| P7 | 0 | 0 | 0 | 1 |
| P8 | 0 | 0 | 0 | 1 |
| P9 | 0 | 0 | 0 | 1 |
| P10 | 0 | 0 | 0 | 1 |

O2 remains assigned after P1 because the partition tests the complete history, not merely the current-period value. This correction changes no cash flow, probability or valuation.

### R4 — baseline reclassification

The filing’s “changes in assets and liabilities” subtotal contains taxes, long-term liabilities, pensions, financing receivables and other items in addition to operating working capital. [Boeing, September 2026 Form 10-Q, cash-flow statement, p. 4, “Changes in assets and liabilities,” retrieved November 9, 2026, 16:56 CST](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm).

The independent recomputation confirms:

| Line | Recomputed amount |
|---|---:|
| Previously reported broad investment | $(1,256)m |
| Strict working-capital investment | **$(1,538)m** |
| Other identified reinvestment | **$282m** |
| Owner cash using broad classification | $(4,383)m |
| Owner cash after reclassification | **$(4,383)m** |

R4’s classification and zero valuation effect therefore reproduce.

## Final checks

- Probability total: **1.000000000**, within `1e-9`.
- IDs: six present and unique.
- Every outcome has a name, probability and fair value.
- R1’s five changed outcomes all appear in its change log with reproducing before-and-after values.
- R3 and R4 appear in the change log with zero value effects.
- Compare adopted no discrepancies, so it made no outcomes requiring recomputation.
- Exact unrounded weighted value: **$85.413760**.
- Weighted value from the final cent-rounded table and JSON:  
  `3%×$0.00 + 7%×$1.01 + 19%×$25.88 + 18%×$65.39 + 43%×$129.71 + 10%×$128.82 = $85.4154`, reported as **$85.42**.
- The JSON parses; IDs are unique; probabilities and values are numeric; probabilities total 1.00; and every entry matches the final table.
- The sequential partition remains `O1 → O2 → O3 → O4 → O6 → O5 residual`. Priority makes every pair exclusive, and O5 continues to cover every future failing the preceding tests.

## Review change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| V1 | O2 | 7% → 7% | $1.01 → $1.01; test schedule corrected to zero global interruption and one 12-month ODA suspension |
| V2 | Weighted | 100% → 100% | **$85.41 → $85.42**; corrected to equal the weighted cent-rounded table and JSON |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Capital reset | 3% | **$0.00** |
| O2 | Regulatory rupture | 7% | **$1.01** |
| O3 | Factory stall | 19% | **$25.88** |
| O4 | Legacy cost trap | 18% | **$65.39** |
| O5 | Disciplined recovery | 43% | **$129.71** |
| O6 | Franchise renewal | 10% | **$128.82** |

**Weighted fair value: $85.42 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | R3 adopted zero global delivery interruption and one 12-month ODA suspension, but the model test arrays still showed `12,12,6` months in both fields. FAA evidence confirms that FAA-issued certificates can permit deliveries during a Boeing certificate-authority suspension. Corrected global months to zero and ODA months to 12 in P1 only; historical assignment remains O2. | Confirmed | Yes | O1 $0.00; O2 $0.00; O3 $0.00; O4 $0.00; O5 $0.00; O6 $0.00; weighted **$0.00**, exact |
| V2 | Calculation error | The prior $85.41 weighted output used unrounded DCF values, while the final table and required JSON contain cent-rounded outcome values. Those published inputs weight to $85.4154 and therefore $85.42. | Confirmed | Yes | O1–O6 $0.00; weighted **+$0.01**, exact reporting correction |

```json
[
  {
    "id": "O1",
    "name": "Capital reset",
    "description": "Operations and program losses force a bankruptcy, restructuring, coercive exchange, payment default, or rescue-capital reset of the current common claim.",
    "probability": 0.03,
    "fair_value": 0.00
  },
  {
    "id": "O2",
    "name": "Regulatory rupture",
    "description": "A Boeing-caused safety or manufacturing failure brings a qualifying prolonged certificate, production, or delivery intervention while outside capital prevents an O1 reset.",
    "probability": 0.07,
    "fair_value": 1.01
  },
  {
    "id": "O3",
    "name": "Factory stall",
    "description": "Regulatory permission and demand remain, but supplier, labor, Spirit, quality, or internal-flow constraints prevent sustained 737 and 787 production and inventory conversion.",
    "probability": 0.19,
    "fair_value": 25.88
  },
  {
    "id": "O4",
    "name": "Legacy cost trap",
    "description": "Core 737 and 787 production recovers, but 777X and legacy fixed-price defense programs continue absorbing margin and cash.",
    "probability": 0.18,
    "fair_value": 65.39
  },
  {
    "id": "O5",
    "name": "Disciplined recovery",
    "description": "Existing commercial, defense, and services franchises recover without a qualifying new platform, with stable production, improving margins, and abating legacy charges.",
    "probability": 0.43,
    "fair_value": 129.71
  },
  {
    "id": "O6",
    "name": "Franchise renewal",
    "description": "Core recovery is followed by a demonstrated new installed franchise through funded profitable fighter production or a launched and certified commercial successor.",
    "probability": 0.10,
    "fair_value": 128.82
  }
]
```