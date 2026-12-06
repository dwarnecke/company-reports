# RKLB — Review

No model correction was required. The refute-stage changes reproduce from the drivers, compare made no model changes, probabilities total exactly 1, and the corrected partition remains exclusive and exhaustive.

The full review is saved in [review.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/RKLB-20261029T231355Z-fda1/review.md).

## Changed schedules

Only P1 changed for C1, C2, C3 and C6:

| Outcome | Revenue | EBITDA | D&A | EBIT | Interest | Tax | NI common | Capex | WC | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| C1 | 1,475.000 | 70.250 | 147.500 | -77.250 | 47.000 | 0 | -124.250 | 250.750 | 35.293 | **-262.793** |
| C2 | 1,475.000 | 93.250 | 147.500 | -54.250 | 47.000 | 0 | -101.250 | 236.000 | 35.293 | **-225.043** |
| C3 | 1,475.000 | 81.750 | 147.500 | -65.750 | 47.000 | 0 | -112.750 | 280.250 | 42.351 | **-287.851** |
| C6 | 1,475.000 | 81.750 | 147.500 | -65.750 | 47.000 | 0 | -112.750 | 280.250 | 42.351 | **-287.851** |

Using the P1 discount factor of 1.0918:

| Outcome | Owner-cash change | PV change | Per-share change |
|---|---:|---:|---:|
| C1 | -188.150 | -172.330097087 | -0.249119701 |
| C2 | -165.150 | -151.263967760 | -0.218666589 |
| C3 | -136.825 | -125.320571533 | -0.181162918 unfloored; $0 after floor |
| C6 | -36.250 | -33.202051658 | -0.047996753 unfloored; $0 after floor |

C4 and C5 had no schedule change. Their valuation change reproduces as:

`-$18 / 691.756197 shares = -$0.026020728225 per share`

## Valuation check

| Outcome | Before refute | Recomputed final | Change |
|---|---:|---:|---:|
| C1 | 6.731259904 | **6.482140203** | -0.249119701 |
| C2 | 3.677024602 | **3.458358013** | -0.218666589 |
| C3 | $0; -1.232901726 unfloored | **$0; -1.414064644 unfloored** | $0 floored |
| C4 | 8.960906734 | **8.934886006** | -0.026020728 |
| C5 | 7.125354024 | **7.099333296** | -0.026020728 |
| C6 | $0; -3.569819828 unfloored | **$0; -3.617816581 unfloored** | $0 floored |

Applied weighted effects reproduce exactly:

```text
P1 EBITDA correction       = -0.140294581400
No-close issuance cost     = -0.003786015957
Combined effect            = -0.144080597357

4.439431256326 - 0.144080597357 = 4.295350658969
```

Probability check:

`0.34431120 + 0.24932880 + 0.23086000 + 0.09166500 + 0.05383500 + 0.03000000 = 1.00000000`

C6 retains first priority through P10. Remaining futures divide between timely close and no timely close; strain separates C3 from C1/C2; and the binary dependable-Neutron test separates C1/C2 and C4/C5. No overlap or coverage defect remains.

Outcome table: ID | Name | Probability | Per-share value
---|---|---:|---:
C1 | Full-stack network | 0.34431120 | $6.48
C2 | Network-led prime | 0.24932880 | $3.46
C3 | Acquisition strain | 0.23086000 | $0.00
C4 | Independent medium-lift | 0.09166500 | $8.93
C5 | Electron-space core | 0.05383500 | $7.10
C6 | Capital impairment | 0.03000000 | $0.00

Weighted fair value: **$4.30 per share**, using the exact schedule values.

Fixed: Where | Error | Before → after
---|---|---
None | No arithmetic, transcription, formula, change-log or partition error was found | Unchanged

Left as is: Problem | Signed per-share effect
---|---
Required cent-rounded table/JSON weights to $4.294611174 ($4.29), versus $4.295350659 ($4.30) from exact schedules | **-$0.000739485 exact display residual; less than $0.01 bound**

```json
[
  {
    "id": "C1",
    "name": "Full-stack network",
    "description": "A timely Iridium close avoids acquisition strain through P4 and Neutron becomes dependable by P5, creating a recurring-network, launch, and space-systems platform.",
    "probability": 0.34431120,
    "fair_value": 6.48
  },
  {
    "id": "C2",
    "name": "Network-led prime",
    "description": "A timely Iridium close avoids acquisition strain through P4, but Neutron is not dependable by P5, leaving Iridium, Electron/HASTE, and Space Systems to carry the business.",
    "probability": 0.24932880,
    "fair_value": 3.46
  },
  {
    "id": "C3",
    "name": "Acquisition strain",
    "description": "A timely Iridium close is followed by an acquisition-strain signal by P4 without a capital-impairment event.",
    "probability": 0.23086000,
    "fair_value": 0.00
  },
  {
    "id": "C4",
    "name": "Independent medium-lift",
    "description": "Iridium does not close on time, while independent Rocket Lab makes Neutron dependable by P5 alongside Electron/HASTE and Space Systems.",
    "probability": 0.09166500,
    "fair_value": 8.93
  },
  {
    "id": "C5",
    "name": "Electron-space core",
    "description": "Iridium does not close on time and Neutron is not dependable by P5, leaving an Electron/HASTE and Space Systems core.",
    "probability": 0.05383500,
    "fair_value": 7.10
  },
  {
    "id": "C6",
    "name": "Capital impairment",
    "description": "A capital-impairment event occurs by a period end from P1 through P10 and takes precedence over every operating branch.",
    "probability": 0.03000000,
    "fair_value": 0.00
  }
]
```