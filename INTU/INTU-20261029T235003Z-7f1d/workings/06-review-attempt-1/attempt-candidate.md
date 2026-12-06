The final corrected model passes. No prior-stage valuation, probability, outcome, partition assignment, or change-log entry required correction. Full work is in [review.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/INTU-20261029T235003Z-7f1d/review.md), with calculations in [review_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/INTU-20261029T235003Z-7f1d/review_calc.ps1).

### Baseline and change reconciliation

```text
Owner cash = 4,566 + 846 − 221 − 4 − 292 = $4,895m
Excess assets = 4,198 − 399.78568 = $3,798.21432m
```

| Outcome | Original | Correct rate | Moat correction | Excess-assets correction | Final recomputation | Prior final |
|---|---:|---:|---:|---:|---:|---:|
| PF | $517.066750 | $522.683418 | $504.954960 | $503.464534 | $503.464534 | $503.464534 |
| CC | $392.604103 | $396.367517 | $391.277001 | $389.786576 | $389.786576 | $389.786576 |
| CO | $289.144437 | $291.469536 | $291.469536 | $289.979111 | $289.979111 | $289.979111 |
| CE | $139.754476 | $140.571950 | $140.571950 | $139.081525 | $139.081525 | $139.081525 |
| FD | $0.000000 | $0.000000 | $0.000000 | $0.000000 | $0.000000 | $0.000000 |

Every difference between the final recomputation and prior final value is below $0.000000000001 per share.

The weighted sequence also reproduces:

```text
$368.532514 original
$372.105732 after rate correction
$365.179265 after moat correction
$363.703744 final
```

### Changed schedules

Amounts are millions. OCF is policy owner cash.

#### PF — Platform Flywheel

| Period end | Revenue | Net income | OCF | Discount factor | PV |
|---|---:|---:|---:|---:|---:|
| 2027-10-29 | 24,040.92 | 5,595.95 | 5,619.99 | 1.091200 | 5,150.29 |
| 2028-10-29 | 26,435.47 | 6,364.02 | 6,311.14 | 1.190717 | 5,300.29 |
| 2029-10-29 | 28,918.77 | 7,206.61 | 7,033.10 | 1.299311 | 5,412.94 |
| 2030-10-29 | 31,428.52 | 8,093.99 | 7,591.13 | 1.417808 | 5,354.13 |
| 2031-10-29 | 33,905.73 | 9,010.61 | 8,264.68 | 1.547112 | 5,342.01 |
| 2032-10-29 | 36,291.57 | 9,939.19 | 8,814.15 | 1.688209 | 5,221.01 |
| 2033-10-29 | 38,530.77 | 10,803.12 | 9,416.01 | 1.842173 | 5,111.36 |
| 2034-10-29 | 40,708.76 | 11,645.38 | 9,976.32 | 2.010180 | 4,962.90 |
| 2035-10-29 | 42,816.95 | 12,424.94 | 10,498.18 | 2.193508 | 4,786.02 |
| 2036-10-29 | 44,879.67 | 13,206.88 | 11,007.77 | 2.393556 | 4,598.92 |

#### CC — Core Carries

| Period end | Revenue | Net income | OCF | Discount factor | PV |
|---|---:|---:|---:|---:|---:|
| 2027-10-29 | 23,692.89 | 5,475.30 | 5,617.46 | 1.091200 | 5,147.96 |
| 2028-10-29 | 25,226.90 | 5,965.04 | 6,040.73 | 1.190717 | 5,073.18 |
| 2029-10-29 | 26,737.17 | 6,439.68 | 6,346.10 | 1.299311 | 4,884.21 |
| 2030-10-29 | 28,251.52 | 6,926.84 | 6,616.07 | 1.417808 | 4,666.41 |
| 2031-10-29 | 29,800.80 | 7,434.53 | 6,883.21 | 1.547112 | 4,449.07 |
| 2032-10-29 | 31,372.11 | 7,959.77 | 7,175.46 | 1.688209 | 4,250.34 |
| 2033-10-29 | 32,841.98 | 8,469.97 | 7,484.71 | 1.842173 | 4,062.98 |
| 2034-10-29 | 34,266.17 | 8,926.93 | 7,761.88 | 2.010180 | 3,861.29 |
| 2035-10-29 | 35,648.82 | 9,379.14 | 8,024.49 | 2.193508 | 3,658.29 |
| 2036-10-29 | 37,093.72 | 9,882.84 | 8,324.90 | 2.393556 | 3,478.05 |

#### CO — Consumer Offset

| Period end | Revenue | Net income | OCF | Discount factor | PV |
|---|---:|---:|---:|---:|---:|
| 2027-10-29 | 23,396.29 | 5,192.14 | 5,472.89 | 1.091200 | 5,015.48 |
| 2028-10-29 | 24,693.87 | 5,571.43 | 5,793.67 | 1.190717 | 4,865.70 |
| 2029-10-29 | 25,887.31 | 5,950.45 | 6,015.17 | 1.299311 | 4,629.51 |
| 2030-10-29 | 26,909.81 | 6,296.77 | 6,162.22 | 1.417808 | 4,346.30 |
| 2031-10-29 | 27,757.10 | 6,607.38 | 6,191.03 | 1.547112 | 4,001.67 |
| 2032-10-29 | 28,420.17 | 6,878.07 | 6,110.72 | 1.688209 | 3,619.65 |
| 2033-10-29 | 29,176.37 | 7,177.47 | 6,010.42 | 1.842173 | 3,262.68 |
| 2034-10-29 | 30,016.90 | 7,391.81 | 5,830.93 | 2.010180 | 2,900.70 |
| 2035-10-29 | 30,864.31 | 7,607.90 | 5,725.18 | 2.193508 | 2,610.06 |
| 2036-10-29 | 31,702.95 | 7,821.75 | 5,618.40 | 2.393556 | 2,347.30 |

#### CE — Core Erosion

| Period end | Revenue | Net income | OCF | Discount factor | PV |
|---|---:|---:|---:|---:|---:|
| 2027-10-29 | 21,559.19 | 3,584.71 | 4,015.90 | 1.091200 | 3,680.26 |
| 2028-10-29 | 21,132.04 | 3,337.67 | 3,908.24 | 1.190717 | 3,282.25 |
| 2029-10-29 | 20,546.17 | 3,085.92 | 3,527.66 | 1.299311 | 2,715.02 |
| 2030-10-29 | 20,071.78 | 2,860.15 | 3,080.94 | 1.417808 | 2,173.03 |
| 2031-10-29 | 19,803.97 | 2,671.99 | 2,721.50 | 1.547112 | 1,759.08 |
| 2032-10-29 | 19,732.41 | 2,661.40 | 2,582.47 | 1.688209 | 1,529.71 |
| 2033-10-29 | 19,852.93 | 2,752.69 | 2,574.01 | 1.842173 | 1,397.27 |
| 2034-10-29 | 19,983.96 | 2,846.51 | 2,556.74 | 2.010180 | 1,271.90 |
| 2035-10-29 | 20,205.14 | 2,955.64 | 2,551.54 | 2.193508 | 1,163.22 |
| 2036-10-29 | 20,429.30 | 3,066.89 | 2,586.80 | 2.393556 | 1,080.74 |

### Terminal-value check

| Outcome | Explicit PV | Terminal OCF | Extra reinvestment | Terminal value | PV terminal | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| PF | 51,239.87 | 10,762.67 | 639.69 | 191,506.56 | 80,009.23 | 3,798.21 | 135,047.31 | $503.464534 |
| CC | 43,531.77 | 8,382.61 | 200.02 | 136,970.77 | 57,224.81 | 3,798.21 | 104,554.79 | $389.786576 |
| CO | 37,599.04 | 5,765.42 | 0.00 | 87,090.93 | 36,385.58 | 3,798.21 | 77,782.84 | $289.979111 |
| CE | 20,052.48 | 2,615.26 | 0.00 | 32,207.63 | 13,455.98 | 3,798.21 | 37,306.67 | $139.081525 |
| FD | — | — | — | — | — | — | −3,891.29 unfloored | **$0.00 after floor** |

Probabilities sum exactly to 1.00. Full-precision weighting gives:

```text
Σ(p_i × V_i) = $363.703744008701
```

The ordered partition remains exclusive and exhaustive: FD is tested first; otherwise `(Business, Consumer)` maps `(1,1)` to PF, `(1,0)` to CC, `(0,1)` to CO, and `(0,0)` to CE.

### Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| PF | Platform Flywheel | 0.25 | $503.46 |
| CC | Core Carries | 0.49 | $389.79 |
| CO | Consumer Offset | 0.08 | $289.98 |
| CE | Core Erosion | 0.17 | $139.08 |
| FD | Franchise Distress | 0.01 | $0.00 |

**Weighted fair value: $363.70**

### Fixed

| Where | Error | Before → after |
|---|---|---|
| Review calculation helper only | An auxiliary display check added half a cent before a PowerShell integer cast that already rounded. It never entered a prior-stage value. The check now uses the table’s explicit two-decimal inputs. | $363.7083 → $363.7041; both round to $363.70 |

No prior-stage model, outcome-table, or change-log error required fixing.

### Left as is

| Problem | Signed per-share effect |
|---|---:|
| None in the corrected base model. | $0.00 |

```json
[
  {
    "id": "PF",
    "name": "Platform Flywheel",
    "description": "QuickBooks and consumer platforms both compound as Big Bets, AI distribution and Credit Karma Tax deepen adoption and customer acquisition.",
    "probability": 0.25,
    "fair_value": 503.46
  },
  {
    "id": "CC",
    "name": "Core Carries",
    "description": "QuickBooks workflow and accountant lock-in carry the company while consumer synergies and Mailchimp remain weak.",
    "probability": 0.49,
    "fair_value": 389.79
  },
  {
    "id": "CO",
    "name": "Consumer Offset",
    "description": "Consumer tax and financial-services rebundling succeeds while AI-native competition weakens QuickBooks acquisition and pricing.",
    "probability": 0.08,
    "fair_value": 289.98
  },
  {
    "id": "CE",
    "name": "Core Erosion",
    "description": "QuickBooks retention and consumer monetization both erode under AI, rival, pricing and execution pressure while Intuit remains solvent.",
    "probability": 0.17,
    "fair_value": 139.08
  },
  {
    "id": "FD",
    "name": "Franchise Distress",
    "description": "A severe trust, cyber, regulatory, credit or acquisition failure causes default or restructuring and leaves common equity with no recovery.",
    "probability": 0.01,
    "fair_value": 0.00
  }
]
```