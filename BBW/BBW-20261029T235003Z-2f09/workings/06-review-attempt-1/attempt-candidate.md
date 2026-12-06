# BBW review

**Security:** Build-A-Bear Workshop, Inc. common stock (NYSE: BBW)  
**Valuation date:** 2026-10-29  
**Full report:** [review.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BBW-20261029T235003Z-2f09/review.md)  
**Calculator:** [review_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BBW-20261029T235003Z-2f09/review_calc.ps1)

The corrected model passes the final review. No probability or fair-value changes are needed. The exact weighted value is **$35.1982950723**, which rounds to **$35.20**.

## Changed schedule recomputation

O1 is the only outcome whose valuation changed. Its baseline, P1–P10 schedule and explicit-period discounting were untouched.

| O1 terminal line | Before refute | Recomputed final | Change |
|---|---:|---:|---:|
| P11 revenue | 849.027 | 849.027 | 0.000 |
| P11 pre-tax income | 107.826 | 107.826 | 0.000 |
| P11 NOPAT | 81.948 | 81.948 | 0.000 |
| D&A | 25.471 | 25.471 | 0.000 |
| Capex | 38.206 | 38.206 | 0.000 |
| Working-capital investment | 1.631 | 1.631 | 0.000 |
| Other reported reinvestment | 1.698 | 1.698 | 0.000 |
| Base reinvestment | 16.065 | 16.065 | 0.000 |
| Additional reinvestment required to cap RONIC at 9.18% | 0.000 | **1.789** | **+1.789** |
| Total terminal reinvestment | 16.065 | **17.854** | **+1.789** |
| Terminal owner cash | 65.883 | **64.094** | **-1.789** |

Recomputed valuation:

- Required reinvestment: `81.9481199183 × 0.02 / 0.0918 = 17.8536208972`
- Corrected terminal owner cash: $64.0944990211
- Terminal value: $892.6810448622
- P10 discount factor: 2.4067495523
- Terminal present value: $370.9073276906
- Explicit-period present value: $314.6482506609
- Equity value: $685.5555783515
- Diluted shares: 12.330489 million
- O1 value: **$55.5984096293**, or **$55.60**

The prior O1 value independently reconstructs to $56.4378692786. The correction is **-$0.8394596493 per O1 share** and **-$0.1511027369 probability-weighted**.

O4’s change was definitional only. Its driver-derived value remains **$13.5091375349**, or **$13.51**.

## Final checks

| Check | Result |
|---|---|
| Probability sum | `0.18 + 0.12 + 0.40 + 0.08 + 0.21 + 0.01 = 1.00` exactly |
| Exact weighted value | $35.1982950723 |
| Weighted value from displayed cents | $35.1959 |
| Rounded weighted value | **$35.20** |
| Partition coverage | All 16 `R/E/C/K` states assigned exactly once |
| Partition allocation | O1: 1 state; O2: 1; O3: 1; O4: 3; O5: 2; O6: 8 |
| Changed outcomes in cumulative log | O1 and O4 both included |
| Compare-stage supplier finding | Disclosure only; probability and value unchanged |

## Cumulative change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|
| Unsupported above-hurdle terminal RONIC; reinvestment raised to cap terminal return at `r` | O1 | 18% -> 18% | **$56.44 -> $55.60** |
| Expansion-only definition did not cover the full partition cell; renamed and broadened | O4 | 8% -> 8% | **$13.51 -> $13.51** |
| Added supplier concentration to cross-cutting topic mapping | O1–O6 | Unchanged | **Unchanged** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Brand flywheel | 18% | **$55.60** |
| O2 | Channel migration | 12% | **$40.69** |
| O3 | Core endurance | 40% | **$42.48** |
| O4 | Cash conversion failure | 8% | **$13.51** |
| O5 | Relevance fade | 21% | **$10.63** |
| O6 | Capital crisis | 1% | **$0.00** |

**Weighted fair value:** **$35.20 per share**

### Fixed

| Where | Error | Before -> after |
|---|---|---|
| Compare cumulative change log | It omitted prior O1 and O4 changes | One compare-only row -> cumulative O1, O4 and supplier rows |
| Compare Argus discrepancy | It mixed the stated rounded $54 with exact multiplication of $54.04 | Exact diagnostic clarified as +$18.84; rounded stated-value difference as +$18.80 |
| Outcome values and probabilities | No numerical error found | **Unchanged** |

### Left as is

| Problem | Signed per-share effect |
|---|---:|
| Valuation-date operating cash remains unverified: latest filed unrestricted cash was $13.601 million versus the modeled $15 million floor | If the $1.399 million shortfall persisted: **-$0.11 for O1–O5 and -$0.11 weighted**; O6 remains $0 after the equity floor. **Estimate.** |

```json
[
  {
    "id": "O1",
    "name": "Brand flywheel",
    "description": "Core customization and occasion demand recover while recurring commercial, licensing and partner channels reinforce traffic, with growth and owner-cash margins fading toward sustainable terminal levels.",
    "probability": 0.18,
    "fair_value": 55.60
  },
  {
    "id": "O2",
    "name": "Channel migration",
    "description": "External channels become recurring and capital-efficient while real DTC productivity weakens, leaving modest total growth and six-to-eight-percent owner-cash margins.",
    "probability": 0.12,
    "fair_value": 40.69
  },
  {
    "id": "O3",
    "name": "Core endurance",
    "description": "The core Workshop, customization and occasion demand remain economically healthy while external programs stay secondary, producing flat-to-low-single-digit growth and five-to-seven-percent owner-cash margins.",
    "probability": 0.40,
    "fair_value": 42.48
  },
  {
    "id": "O4",
    "name": "Cash conversion failure",
    "description": "At least one demand engine survives, but reinvestment, tariffs, promotions, occupancy, labor or execution keep the cumulative P6-to-P10 owner-cash margin below four percent.",
    "probability": 0.08,
    "fair_value": 13.51
  },
  {
    "id": "O5",
    "name": "Relevance fade",
    "description": "Neither core vitality nor a recurring external platform survives, so promotions, closures and relevance erosion drive revenue decline and generally zero-to-three-percent owner-cash margins.",
    "probability": 0.21,
    "fair_value": 10.63
  },
  {
    "id": "O6",
    "name": "Capital crisis",
    "description": "A severe shock causes sustained negative owner cash and bankruptcy, distressed restructuring or liquidation before period ten.",
    "probability": 0.01,
    "fair_value": 0.00
  }
]
```