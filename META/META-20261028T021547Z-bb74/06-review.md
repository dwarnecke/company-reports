# META — Review

The final probability-weighted value remains **$364.50 per present Class A share** as of October 27, 2026. Every outcome independently recomputes to the cent reported by Refute and Compare.

The complete review is saved in [review.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/META-20261028T021547Z-bb74/review.md), with reproducible calculations in [review_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/META-20261028T021547Z-bb74/review_calc.ps1).

## Recomputed corrected baseline

| Line | FY2025 | 9M 2026 | 9M 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 200.966 | 181.712 | 141.073 | **241.605** |
| Net income | 60.458 | 52.481 | 37.690 | **75.249** |
| D&A | 18.616 | 19.509 | 13.205 | **24.920** |
| Capex | 72.215 | 85.824 | 50.078 | **107.961** |
| Working-capital investment | 0.841 | −1.406 | 3.208 | **−3.773** |
| Other identified reinvestment | 22.439 | 3.703 | 20.872 | **5.270** |

The corrected owner-cash bridge is:

```text
75.249 + 24.920 - 107.961 - (-3.773) = -4.019
-4.019 - 5.270 = -9.289
```

This corrects the omitted FY2025 $2.554bn venture distribution but has no direct DCF effect. [Meta 2025 Form 10-K, cash-flow statement p. 92](https://www.sec.gov/Archives/edgar/data/1326801/000162828026003942/meta-20251231.htm); [Meta Q3 2026 Form 10-Q, statements pp. 6–9](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

## Independent valuation recomputation

Amounts are USD billions except per-share values.

| ID | Explicit cash-flow PV | Terminal cash | Terminal value | Terminal PV | Equity value | Unfloored/share | Final/share | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| O1 | 302.339 | 176.571 | 2,852.525 | 1,184.134 | 1,576.814 | 611.8224 | **$611.82** | Match |
| O2 | 216.653 | 178.937 | 2,890.751 | 1,200.002 | 1,506.996 | 584.7322 | **$584.73** | Match |
| O3 | −455.076 | 19.784 | 295.729 | 122.762 | −241.973 | −93.8883 | **$0.00** | Floor binds |
| O4 | −173.629 | 23.557 | 327.641 | 136.010 | 52.722 | 20.4566 | **$20.46** | Match |
| O5 | −182.030 | 43.953 | 611.312 | 253.767 | 162.078 | 62.8881 | **$62.89** | Match |
| O6 | −251.761 | 0.000 | 0.000 | 0.000 | −161.420 | −62.6329 | **$0.00** | Floor binds |

This uses the recorded 9.19% hurdle, 2.577241253bn shares and 90.341 of excess assets, comprising the original 62.449 plus the corrected 27.892 of non-data-center non-marketable investments. [Meta Q3 2026 Form 10-Q, balance sheet p. 6 and Note 5 pp. 16–18](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

## Only changed operating schedule: O5

The corrected P2 legal cash includes `25.000 × 15% × 2 = 7.500` of judgment interest. This changes O5 by **−$2.4408/share**. [Meta Q3 2026 Form 10-Q, Note 8 p. 22](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm); [New Mexico Findings and Conclusions, pp. 17–20](https://nmcourts.gov/wp-content/uploads/2026/10/Findings-and-Conclusions-21-Oct-26-D101CV202100132.pdf).

| Period | End date | Revenue | Net income | D&A | Capex | WC | Other | Legal | Owner cash | Discounted |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 2027-10-27 | 304.143 | 69.970 | 30.182 | 150.000 | 0.313 | 2.433 | 1.859 | −54.453 | −49.870 |
| P2 | 2028-10-27 | 322.744 | 65.611 | 35.255 | 160.000 | 0.093 | 2.582 | **34.359** | **−96.168** | **−80.661** |
| P3 | 2029-10-27 | 318.621 | 56.894 | 39.266 | 155.000 | −0.021 | 2.549 | 1.859 | −63.227 | −48.568 |
| P4 | 2030-10-27 | 312.968 | 58.394 | 42.077 | 145.000 | −0.028 | 2.504 | 1.859 | −48.864 | −34.376 |
| P5 | 2031-10-27 | 316.185 | 64.213 | 43.565 | 130.000 | 0.016 | 2.529 | 1.859 | −26.627 | −17.156 |
| P6 | 2032-10-27 | 325.265 | 71.483 | 43.930 | 115.000 | 0.045 | 2.602 | 1.859 | −4.093 | −2.415 |
| P7 | 2033-10-27 | 335.863 | 76.670 | 43.641 | 105.000 | 0.053 | 2.687 | 1.859 | 10.712 | 5.789 |
| P8 | 2034-10-27 | 346.515 | 82.045 | 42.795 | 95.000 | 0.053 | 2.772 | 1.859 | 25.155 | 12.450 |
| P9 | 2035-10-27 | 357.283 | 87.623 | 41.775 | 90.000 | 0.054 | 2.858 | 1.859 | 34.628 | 15.696 |
| P10 | 2036-10-27 | 368.212 | 90.401 | 40.609 | 85.000 | 0.055 | 2.946 | 1.859 | 41.151 | 17.083 |

No other operating schedule changed.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Correct TTM venture distribution | O1–O6 | Unchanged | No DCF change; baseline owner cash −$11.843bn → −$9.289bn |
| Separately value non-data-center investments | O1 | 42% → 42% | $601.00 → **$611.82** |
| Separately value non-data-center investments | O2 | 17% → 17% | $573.91 → **$584.73** |
| Asset correction; floor remains binding | O3 | 21% → 21% | $0.00 → **$0.00**; unfloored −$104.71 → −$93.89 |
| Separately value non-data-center investments | O4 | 9% → 9% | $9.63 → **$20.46** |
| Asset correction and P2 judgment interest | O5 | 10% → 10% | $54.51 → $65.33 → **$62.89** |
| Asset correction; floor remains binding | O6 | 1% → 1% | $0.00 → **$0.00**; unfloored −$73.46 → −$62.63 |
| Scope/name correction | O2 Agent Interface → O2 Direct AI | 17% → 17% | $584.73 → **$584.73** |

## Partition check

The revised first-match order remains:

```text
O6 → O5 → O2 → O4 → O3 → O1 residual
```

O2’s definition now includes direct external compute sales alongside subscriptions, agents, APIs, paid messaging, devices and software. Its quantitative test remains at least 15% of consolidated revenue and positive allocated owner cash at two consecutive period ends from P5 through P10.

All 15 outcome pairs are resolved by first-match precedence. O1 receives every residual future, so the set remains mutually exclusive and jointly exhaustive. The unresolved auditability of O2’s owner-cash test affects whether the representative path passes—not the formal partition.

## Final outcome table

Outcome table:

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Core Flywheel | 42% | $611.82 |
| O2 | Direct AI | 17% | $584.73 |
| O3 | Compute Overbuild | 21% | $0.00 |
| O4 | Attention Migration | 9% | $20.46 |
| O5 | Regulatory Fragmentation | 10% | $62.89 |
| O6 | Funding Reset | 1% | $0.00 |

**Weighted fair value: $364.50**

Fixed:

| Where | Error | Before → after |
|---|---|---|
| Review change-log audit | Compare’s O2 scope/name correction lacked the required formal change-log row. | Absent → O2 Agent Interface (17%, $584.73) to O2 Direct AI (17%, $584.73) |
| Numerical schedules and values | None. | No change |

Left as is:

| Problem | Signed per-share effect |
|---|---|
| O2’s direct-owner-cash pass is not auditable from allocated reinvestment. | If failure reassigns the representative path to O3 or O1: **−$584.73 to +$27.09 for O2** and **−$99.40 to +$4.61 weighted** [bound]. |
| The operating balance sheet remains an invested-capital diagnostic rather than a complete balance sheet. | **$0 direct DCF effect**; no diagnostic-error value bound is available. |
| Legal-accrual timing remains unresolved for O1, O2 and O4. | **−$1.22 to −$1.98** for each affected outcome; **−$0.83 to −$1.35 weighted** [bound]. |
| Terminal values depend on the post-P3 capital-intensity fade. | O1 RONIC capped at `r`: **−$9.01 O1**, **−$3.79 weighted** [estimate]. The overlapping P3-ratios-held and legal-timing case implies **$63.88–$64.20 weighted**, or **−$300.62 to −$300.30** [estimate]. |

```json
[
  {
    "id": "O1",
    "name": "Core Flywheel",
    "description": "AI improves recommendations and ad conversion inside Family of Apps while direct AI revenue remains supplemental and investment normalizes.",
    "probability": 0.42,
    "fair_value": 611.82
  },
  {
    "id": "O2",
    "name": "Direct AI",
    "description": "Agents, enterprise and API services, paid messaging, subscriptions, devices, or external compute make direct AI revenue at least 15% of consolidated revenue and owner-cash positive.",
    "probability": 0.17,
    "fair_value": 584.73
  },
  {
    "id": "O3",
    "name": "Compute Overbuild",
    "description": "Attention and advertising remain viable, but AI infrastructure, model-serving, and Reality Labs reinvestment absorb returns and cause retrenchment, impairments, or exits.",
    "probability": 0.21,
    "fair_value": 0.00
  },
  {
    "id": "O4",
    "name": "Attention Migration",
    "description": "Competing short-form video and operating-system agents take attention and commercial discovery, causing sustained real advertising and engagement declines.",
    "probability": 0.09,
    "fair_value": 20.46
  },
  {
    "id": "O5",
    "name": "Regulatory Fragmentation",
    "description": "Binding separation, interoperability, API-access, or adult data and advertising restrictions remove cross-app integration economics.",
    "probability": 0.10,
    "fair_value": 62.89
  },
  {
    "id": "O6",
    "name": "Funding Reset",
    "description": "Legal, collateral, contractual, and operating cash demands cause a distressed exchange, default, bankruptcy, or liquidation affecting current common equity.",
    "probability": 0.01,
    "fair_value": 0.00
  }
]
```