# DUOL — Review

**Valuation date:** October 27, 2026  
**Scope:** Refute changed O1–O4 through the P1 working-capital comparator; Compare changed no outcome, probability or valuation. O5 was unchanged.

The complete review and calculations are saved in [review.md](C:\Users\Dylan\AppData\Local\Temp\claude\C--Users-Dylan-projects-agent-targets\88a136bc-2e9e-444b-bb74-7be4b69f0a1c\scratchpad\head\runs\DUOL-20261028T021547Z-e144\review.md) and [review_calc.ps1](C:\Users\Dylan\AppData\Local\Temp\claude\C--Users-Dylan-projects-agent-targets\88a136bc-2e9e-444b-bb74-7be4b69f0a1c\scratchpad\head\runs\DUOL-20261028T021547Z-e144\review_calc.ps1).

## Result

No small error needs fixing. The independently recomputed weighted value is **$117.565129923/share**, which rounds to **$117.57**.

- Probabilities total **1.000000000**.
- Weighting the cent-rounded outcome values gives $117.567700, also **$117.57**.
- Every changed outcome appears in Refute’s change log with the correct before, after and effect.
- The ordered partition assigns every representative path exactly once and remains exhaustive.
- Recomputed values match Refute to less than $0.000001/share.

## Touched baseline

```text
Implied Q4 2026 revenue
= 1,207.000 - 590.421 - 302.000
= 314.579

LTM revenue ending October 27, 2026
= 1,145.002 + 302.000 + 314.579 × 27/92
  - 271.713 - 282.868 × 27/92
= 1,184.595489
```

This reproduces Refute’s comparator using the previously recorded [Q2 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053603/duol-20260630.htm), [Q2 guidance](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053299/q2fy26duolingo6-30x26share.htm), [Q3 2025 results](https://www.sec.gov/Archives/edgar/data/1562088/000162828025049514/q3fy25duolingo9-30x25share.htm) and [Q4 2025 results](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012246/q4fy25duolingo12-31x25shar.htm).

## Changed schedules only

P1 ends October 27, 2027. Revenue, net income, D&A and capex did not change. Only working capital, owner cash and the carried operating balances changed.

| Outcome | Revenue | Net income | D&A | Capex | WC before -> after | Owner cash before -> after | Corrected NWC | Corrected invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,407.008 | 112.279 | 20.402 | 42.210 | (40.002) -> **(44.483)** | 130.472 -> **134.953** | (366.669) | **(0.614)** |
| O2 | 1,351.835 | 107.876 | 19.602 | 37.851 | (28.967) -> **(33.448)** | 118.594 -> **123.075** | (355.634) | **6.862** |
| O3 | 1,263.105 | 86.396 | 18.315 | 31.578 | (8.416) -> **(11.776)** | 81.550 -> **84.910** | (333.962) | **23.546** |
| O4 | 1,150.983 | 17.495 | 16.114 | 20.718 | 5.602 -> **3.361** | 7.289 -> **9.530** | (318.825) | **30.025** |

O1’s slightly negative P1 invested capital follows arithmetically from subscription-funded negative working capital; its balance-sheet identity still reconciles.

## Independent valuation check

| Outcome | PV P1–P10 | Terminal value at P10 | PV terminal | Excess assets | Equity value | Earlier value | Recomputed value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3,065.392896 | 16,134.812112 | 6,697.847461 | 1,166.559 | 10,929.799357 | $215.577897 | **$215.577897** |
| O2 | 2,167.039194 | 10,076.732102 | 4,183.030707 | 1,166.559 | 7,516.628901 | $148.256980 | **$148.256980** |
| O3 | 747.330621 | 1,923.425740 | 798.448232 | 1,166.559 | 2,712.337854 | $53.497788 | **$53.497788** |
| O4 | (3.471771) | 69.248106 | 28.746120 | 1,166.559 | 1,191.833349 | $23.507561 | **$23.507561** |

O5 remains $0 after applying its common-equity floor.

## Change-log audit

| Outcome | Before | After | Recomputed effect |
|---|---:|---:|---:|
| O1 | 215.496954 | 215.577897 | **+0.080942** |
| O2 | 148.176038 | 148.256980 | **+0.080942** |
| O3 | 53.437081 | 53.497788 | **+0.060707** |
| O4 | 23.467090 | 23.507561 | **+0.040471** |
| O5 | 0.000000 | 0.000000 | **0.000000** |
| **Probability-weighted** | **117.494913** | **117.565130** | **+0.070217** |

The Refute correction meets the policy’s change rule because it is a reproduced timing/formula error. Compare’s change log correctly reports no valuation changes.

## Partition check

The ordered rule remains O5 first, O1 second, O4 third, O2 fourth and O3 residual.

| Forecast | Raw O1 | Raw O4 | Raw O2 | Ordered assignment | Unique pass |
|---|---:|---:|---:|---|---:|
| O1 | 1 | 0 | 1 | **O1** | 1 |
| O2 | 0 | 0 | 1 | **O2** | 1 |
| O3 | 0 | 0 | 0 | **O3 residual** | 1 |
| O4 | 0 | 1 | 0 | **O4** | 1 |
| O5 | Event | Moot | Moot | **O5** | 1 |

O1 also meets O2’s raw conditions, but the ordered test assigns it to O1 first. Final assignments are therefore mutually exclusive, while O3 residual and O5 event coverage make the set exhaustive.

## Final outcome table

| Outcome table: ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Learning platform | 0.15 | **$215.58** |
| O2 | Language compounder | 0.46 | **$148.26** |
| O3 | Reach ceiling | 0.27 | **$53.50** |
| O4 | Franchise erosion | 0.11 | **$23.51** |
| O5 | Wind-down | 0.01 | **$0.00** |

**Weighted fair value: $117.57**

| Fixed: Where | Error | Before -> after |
|---|---|---|
| None | No arithmetic, transcription, formula, table or change-log inconsistency was found. | Unchanged |

| Left as is: Problem | Signed per-share effect (estimate or bound) |
|---|---:|
| None newly identified in the Refute or Compare edits. | **$0.00** |

```json
[
  {
    "id": "O1",
    "name": "Learning platform",
    "description": "Non-language subjects become a durable material second engine while the core language business compounds and owner-cash margins expand.",
    "probability": 0.15,
    "fair_value": 215.58
  },
  {
    "id": "O2",
    "name": "Language compounder",
    "description": "The language franchise compounds through retained demand and compatible monetization while non-language subjects remain supplementary.",
    "probability": 0.46,
    "fair_value": 148.26
  },
  {
    "id": "O3",
    "name": "Reach ceiling",
    "description": "Audience reach persists, but saturation or free-first economics cap conversion, growth, and owner-cash margins.",
    "probability": 0.27,
    "fair_value": 53.50
  },
  {
    "id": "O4",
    "name": "Franchise erosion",
    "description": "AI substitution, competition, or product and brand damage erode core-language engagement and monetization without creditor failure.",
    "probability": 0.11,
    "fair_value": 23.51
  },
  {
    "id": "O5",
    "name": "Wind-down",
    "description": "A catastrophic operating and funding failure leads to creditor-led liquidation in period 2 and zero common value.",
    "probability": 0.01,
    "fair_value": 0.00
  }
]
```