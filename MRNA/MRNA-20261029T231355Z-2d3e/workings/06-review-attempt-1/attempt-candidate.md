The final model needs no correction. The independent PowerShell rebuild reproduced all six outcome values exactly; probabilities sum to 1.00 and weighted fair value is $39.31.

Full schedules, evidence locators, and calculations are saved in [review.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/MRNA-20261029T231355Z-2d3e/review.md), with the reproducible calculation in [review_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/MRNA-20261029T231355Z-2d3e/review_calc.ps1).

### Recomputed changed schedules

Owner cash flow for the changed periods, USD billions:

| ID | P5 | P6 | P7 | P8 | P9 | P10 |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2.0718 | 2.6859 | 3.0167 | 2.6397 | 2.7462 | 2.8305 |
| 2 | 0.8910 | 1.2362 | 1.5414 | 1.7858 | 1.9490 | 1.9561 |
| 3 | 0.6143 | 0.7433 | 0.8365 | 0.9362 | 0.9612 | 0.9920 |
| 4 | 0.1347 | 0.1508 | 0.2116 | 0.2960 | 0.3406 | 0.3453 |
| 5 | (0.2098) | (0.3260) | (0.3636) | (0.3428) | (0.2922) | (0.2470) |

For ID 6, prorating period 6 through the March 1, 2032 restructuring date produces unfloored equity of $(0.2489) billion. The equity floor continues to bind, leaving fair value at $0.00.

| ID | Earlier value | Recomputed value | Difference |
|---:|---:|---:|---:|
| 1 | $76.32407466 | $76.32407466 | $0.00000000 |
| 2 | $46.18463641 | $46.18463641 | $0.00000000 |
| 3 | $27.40523578 | $27.40523578 | $0.00000000 |
| 4 | $14.85529148 | $14.85529148 | $0.00000000 |
| 5 | $2.66140561 | $2.66140561 | $0.00000000 |
| 6 | $0.00000000 | $0.00000000 | $0.00000000 |

The ordered partition remains mutually exclusive and exhaustive: restructuring first; otherwise dual success, oncology only, portfolio renewal only, one-tumor intismeran, then the residual solvent-retrenchment path.

### Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| 1 | Dual platform | 24% | $76.32 |
| 2 | Oncology franchise | 30% | $46.18 |
| 3 | Portfolio renewal | 12% | $27.41 |
| 4 | Intismeran bridge | 25% | $14.86 |
| 5 | Solvent retrenchment | 5% | $2.66 |
| 6 | Capital restructuring | 4% | $0.00 |

**Weighted fair value:** **$39.31 per share**

**Fixed:**

| Where | Error | Before → after |
|---|---|---|
| None | No arithmetic, transcription, formula, table, change-log or probability error found | Unchanged |

**Left as is:**

| Problem | Signed per-share effect |
|---|---:|
| IDs 1–2 retain terminal returns on new capital above `r` without a research-stage structural moat. | −$6.11 weighted (estimate) |
| Maximum disclosed post-June-2026 cash consumption is not separately deducted from excess assets. | −$2.73 weighted (bound) |
| Maximum possible Arbutus/Genevant appeal payment remains unaccrued. | −$2.81 weighted (bound) |

These sensitivities overlap and are not additive.

```json
[
  {
    "id": 1,
    "name": "Dual platform",
    "description": "No restructuring occurs; intismeran launches in at least two primary tumor types and at least two post-date outside-intismeran products launch, including one beyond the existing respiratory franchise.",
    "probability": 0.24,
    "fair_value": 76.32
  },
  {
    "id": 2,
    "name": "Oncology franchise",
    "description": "No restructuring occurs; intismeran becomes a multi-tumor oncology franchise while the outside-intismeran portfolio fails repeat renewal.",
    "probability": 0.30,
    "fair_value": 46.18
  },
  {
    "id": 3,
    "name": "Portfolio renewal",
    "description": "No restructuring occurs; at least two post-date outside-intismeran products launch, including one beyond the existing respiratory franchise, while multi-tumor intismeran fails.",
    "probability": 0.12,
    "fair_value": 27.41
  },
  {
    "id": 4,
    "name": "Intismeran bridge",
    "description": "No restructuring occurs; intismeran launches in one tumor but neither a second tumor nor repeat outside-intismeran portfolio renewal occurs.",
    "probability": 0.25,
    "fair_value": 14.86
  },
  {
    "id": 5,
    "name": "Solvent retrenchment",
    "description": "No restructuring occurs; all product gates fail and Moderna survives by retrenching around existing products, readiness revenue, licensing and a smaller cost base.",
    "probability": 0.05,
    "fair_value": 2.66
  },
  {
    "id": 6,
    "name": "Capital restructuring",
    "description": "Default, bankruptcy, liquidation or a coercive recapitalization occurs and old common equity receives the modeled residual recovery.",
    "probability": 0.04,
    "fair_value": 0.00
  }
]
```