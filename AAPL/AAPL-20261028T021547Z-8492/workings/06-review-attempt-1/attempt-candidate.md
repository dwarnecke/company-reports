# AAPL final review

Saved to [review.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/AAPL-20261028T021547Z-8492/review.md), with calculations in [review_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/AAPL-20261028T021547Z-8492/review_calc.ps1).

No numerical correction is required. The independent rebuild reproduces O4 at **$48.2679**, O5 at the **$0.00 floor**, and weighted value at **$144.5895**, rounding to **$144.59**. Probabilities total exactly **1.000**.

The small fix is documentary: compare’s change log did not carry forward the refute-stage O4 and O5 entries. They are restored below.

## Recomputed changed baseline

- TTM revenue = 416,161 + 364,357 − 313,695 = **466,823**.
- Operating NWC = 31,398 + 27,509 + 11,092 + 17,420 − 64,525 − 62,259 − 9,538 = **−48,903**.
- Operating NWC/revenue = −48,903 / 466,823 = **−10.4757%**.
- Decimal check: 11 / 4 = **2.75**.

## Reprinted changed schedule: O4 Franchise erosion

USD millions. Positive working-capital and other-reinvestment amounts are cash uses.

| Period | End date | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Owner cash |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 2027-10-27 | 466,372.7 | 105,518.8 | 12,592.1 | 11,192.9 | 47.2 | 1,865.5 | 105,005.3 |
| P2 | 2028-10-27 | 452,225.8 | 87,799.0 | 12,210.1 | 10,853.4 | 1,482.0 | 1,808.9 | 85,864.7 |
| P3 | 2029-10-27 | 428,498.2 | 68,702.9 | 11,569.5 | 9,855.5 | 2,485.6 | 1,714.0 | 66,217.3 |
| P4 | 2030-10-27 | 399,456.2 | 53,576.9 | 10,785.3 | 9,187.5 | 3,042.4 | 1,597.8 | 50,534.5 |
| P5 | 2031-10-27 | 374,095.5 | 46,071.2 | 10,100.6 | 8,230.1 | 2,656.7 | 1,496.4 | 43,788.6 |
| P6 | 2032-10-27 | 356,739.6 | 42,783.0 | 9,632.0 | 7,848.3 | 1,818.1 | 2,083.0 | 40,665.5 |
| P7 | 2033-10-27 | 346,824.7 | 43,108.6 | 9,364.3 | 7,630.1 | 1,038.7 | 2,663.0 | 41,141.1 |
| P8 | 2034-10-27 | 340,659.7 | 43,571.6 | 9,197.8 | 7,494.5 | 645.8 | 3,242.2 | 41,386.9 |
| P9 | 2035-10-27 | 338,016.9 | 44,883.1 | 9,126.5 | 7,436.4 | 276.9 | 3,838.7 | 42,457.7 |
| P10 | 2036-10-27 | 338,016.9 | 45,150.7 | 9,126.5 | 7,436.4 | 0.0 | 4,460.3 | 42,380.5 |

The owner-cash bridge has zero decimal residual. P1–P5 retain other reinvestment at 0.4% of revenue; P6–P10 complete five equal steps to the P11 no-moat ratio.

### O4 terminal and valuation

| Item | Recomputed amount |
|---|---:|
| P11 revenue | 339,707.0 |
| P10 NOPAT | 47,917.2 |
| P11 NOPAT | 48,156.8 |
| P11 D&A | 9,172.1 |
| P11 capex | 7,473.6 |
| P11 WC investment | −177.0 |
| P11 other reinvestment | 4,482.6 |
| P11 net reinvestment | 2,607.0 |
| P11 net income | 45,390.3 |
| P11 owner cash | 42,783.3 |
| Incremental NOPAT return | 9.1900% |
| PV of P1–P10 owner cash | 386,365.7 |
| Terminal value at P10 | 492,327.9 |
| PV of terminal value | 204,374.1 |
| Excess assets | 116,517.0 |
| Equity value | 707,256.8 |
| Diluted shares | 14,652.746 |
| **Per-share value** | **$48.2679** |

Effect attribution reproduces:

- Original O4: **$49.4900**
- Working-capital correction only: **$48.5698**
- Standalone reinvestment-fade correction: **$49.2133**
- Both corrections: **$48.2679**
- Combined effect: **−$1.2221 per O4 share**, or **−$0.0953 weighted**

## Reprinted changed recovery: O5 Financial failure

The $5.075 billion intangible was already embedded in other current assets. Removing it from the 20% recovery base reduces proceeds by $1.015 billion.

| Item | Before | Corrected |
|---|---:|---:|
| Cash and securities | 146,517.0 | 146,517.0 |
| Receivables at 75% | 44,180.3 | 44,180.3 |
| Inventory at 50% | 5,546.0 | 5,546.0 |
| PP&E at 35% | 18,000.9 | 18,000.9 |
| Other assets at 20% | 18,995.4 | 17,980.4 |
| Gross recovery | 233,239.5 | 232,224.5 |
| Liabilities | (275,746.0) | (275,746.0) |
| Restructuring costs | (10,000.0) | (10,000.0) |
| Unfloored common equity | (52,506.5) | (53,521.5) |
| Unfloored per share | −$3.5834 | −$3.6527 |
| **Reported value after floor** | **$0.00** | **$0.00** |

## Change and partition checks

- O4’s change matches the recorded operating NWC and already-classified no-moat terminal economics.
- O5’s change reproduces a double-counting error; the equity floor remains binding.
- The invested-capital correction and NOPAT terminal-return relabeling have no DCF effect.
- Compare adopted no discrepancy.
- The ordered partition remains exclusive and exhaustive: O5, then O4, O1, O3, with O2 as the residual. O3 still requires stable hardware demand; O4 requires persistent defection.

Restored change log:

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Correct working capital and complete the no-moat reinvestment fade | O4 | 0.078 → 0.078 | $49.49 → $48.27 |
| Remove double-counted intangible from liquidation recovery | O5 | 0.002 → 0.002 | $0.00 → $0.00; unfloored −$3.58 → −$3.65 |
| Compare adopted no discrepancy | O1–O5 | Unchanged | Unchanged |

## Final outcome table

Outcome table: ID | Name | Probability | Per-share value

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform renewal | 0.300 | $207.59 |
| O2 | Ecosystem harvest | 0.440 | $137.12 |
| O3 | Platform unbundling | 0.180 | $101.19 |
| O4 | Franchise erosion | 0.078 | $48.27 |
| O5 | Financial failure | 0.002 | $0.00 |
| **Total / weighted** |  | **1.000** | **$144.59** |

Weighted fair value: **$144.59**

Fixed: Where | Error | Before → after

| Where | Error | Before → after |
|---|---|---|
| Final change log | Compare’s no-change entry did not carry forward the applied refute changes | Only compare entry → restored O4 and O5 entries |

Left as is: Problem | Signed per-share effect (estimate or bound)

| Problem | Signed per-share effect |
|---|---|
| None | None |

```json
[
  {
    "id": "O1",
    "name": "Platform renewal",
    "description": "AI, foldable, health, or another new engine drives upgrades and paid Services, producing 6%-9% revenue growth through P5 before fading to 4%-6%.",
    "probability": 0.300,
    "fair_value": 207.59
  },
  {
    "id": "O2",
    "name": "Ecosystem harvest",
    "description": "Mature replacement demand and Services deepen without a scaled new engine, with revenue ranging from a 1% decline to 5% growth and owner-cash margins of 21%-27%.",
    "probability": 0.440,
    "fair_value": 137.12
  },
  {
    "id": "O3",
    "name": "Platform unbundling",
    "description": "Hardware demand remains broadly stable while alternative commerce, search, and AI channels reduce platform economics, leaving revenue growth of 0%-3% and owner-cash margins of 19%-23%.",
    "probability": 0.180,
    "fair_value": 101.19
  },
  {
    "id": "O4",
    "name": "Franchise erosion",
    "description": "Rival agents or interfaces weaken device demand, developer support, brand, and switching, causing 3%-8% revenue declines during impairment and owner-cash margins of 5%-17%.",
    "probability": 0.078,
    "fair_value": 48.27
  },
  {
    "id": "O5",
    "name": "Financial failure",
    "description": "Default, restructuring, or liquidation makes owner cash unavailable and values common equity through recovery rather than a going-concern DCF.",
    "probability": 0.002,
    "fair_value": 0.00
  }
]
```