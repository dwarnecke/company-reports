No review corrections were required. Every corrected outcome reproduced from its drivers, all applied refute effects matched, and Compare made no applied changes. No schedule changed, so none is reprinted.

## Final audit

Valuation date: November 11, 2026. Schedules use USD millions except per-share values.

- Hurdle rate: `4.98% + 4.41% = 9.39%`, unchanged. The inputs remain the November 10, 2026 Treasury 10-year par yield and November 1, 2026 Damodaran adjusted-payout implied ERP. [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 10 row, 10-year column; [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 2026 ERP update.
- Diluted shares: 691.848784 million, unchanged.
- Derived TTM baseline rechecked: revenue $881.900 million; net loss $226.879 million; D&A $72.395 million; capex $133.839 million; working-capital investment $108.018 million; SBC $84.206 million.
- Derived close inputs: minimum cash requirement $3,200.778933 million; close excess assets $971.447435 million; transaction shares 36.711193 million; existing-holder ownership 94.961130%.
- No-close excess assets remain $4,172.226368 million.

The close calculations remain conservative upper bounds because unquantified remaining transaction fees and some award-related cash uses were already disclosed as limitations.

### Outcome recomputation

Per-share value equals `(explicit PV + terminal PV + excess assets) × ownership / 691.848784`, floored at zero.

| Outcome | Explicit PV | Terminal PV at valuation date | Excess assets | Unfloored value | Recomputed value | Earlier value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $1,113.933768 | $7,193.329129 | $971.447435 | $12.735685 | $12.735685 | $12.7357 |
| O2 | $(181.359215) | $3,362.109630 | $971.447435 | $5.699185 | $5.699185 | $5.6992 |
| O3 | $(575.515017) | $866.641916 | $971.447435 | $1.732972 | $1.732972 | $1.7330 |
| O4 | $(589.489459) | $2,622.943142 | $4,172.226368 | $8.969706 | $8.969706 | $8.9697 |
| O5 | $(456.041566) | $300.840710 | $4,172.226368 | $5.806219 | $5.806219 | $5.8062 |
| O6 | $(1,851.658794) | — | $971.447435 | $(1.208152) | $0.000000 | $0.0000 |

O1–O5 retain ten periods ending November 11, 2036. O6 retains four years of pre-event receipts through November 11, 2030, followed by zero common recovery.

### Applied-finding verification

- R1 reproduced: O1–O3 each −$0.276648; weighted −$0.204720.
- R2 reproduced: O1 −$0.049600, O2 −$0.021504, O3 −$0.005846; weighted −$0.019870.
- R3 reproduced: O1–O3 each +$0.022215; weighted +$0.016439.
- R4 reproduced: O1 +$0.079816, O2 +$0.077318, O3 +$0.049732; weighted +$0.053376.
- R5 reproduced: O1 −$0.198802, O2 +$0.036118, O3 +$0.148471, O4 −$0.003722 and O5 +$0.001527; weighted −$0.009652.
- R6 remains a definition-only change with zero valuation effect.

Thus, `$6.906487 − $0.204720 − $0.019870 + $0.016439 + $0.053376 − $0.009652 = $6.742060`, subject to displayed rounding.

The supporting primary evidence remains valid:

- Rocket Lab states that closing requires over $3.0 billion for cash consideration, acquisition-debt repayment and fees; approximately $1.8 billion of Iridium term loans may remain outstanding and be guaranteed by Rocket Lab. SEC, [Rocket Lab Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm), Item 2, “Liquidity and Capital Resources,” pp. 44–45.
- Iridium reports 106,158,479 common shares, $2,109.5 million of Term Loan and Aireon borrowings, and 4.282 million outstanding RSUs. SEC, [Iridium Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm), cover; Note 5, pp. 10–12; Note 10, p. 16.
- The merger document specifies $27 cash per common share, the 0.24–0.40 stock-exchange range, the equity-award exchange formula and payoff of the Aireon facilities. SEC, [Rocket Lab/Iridium Form 424B3](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001639/g085904_424b3.htm), cover; “Financing the Mergers,” pp. 15–16; “Treatment of Iridium Equity Awards,” p. 112.

Sources were reopened November 11, 2026 at approximately 18:23 CST. The source statements are sourced facts; all valuation amounts above are derived; outcome probabilities remain disclosed subjective judgments.

The reproducible review is in [06-review-audit.ps1](C:/Users/Dylan/projects/company-reports/RKLB/RKLB-20261111T225602Z-e645/workings/06-review-audit.ps1). It also parsed the final JSON, verified its exact schema and unique IDs, and matched every probability and rounded fair value to the table.

Change log: none. Two-decimal presentation below is rounding, not a valuation change.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated network | 23% | $12.74 |
| O2 | Balanced platform | 35% | $5.70 |
| O3 | Network-led reset | 16% | $1.73 |
| O4 | Independent launcher | 12% | $8.97 |
| O5 | Core retrenchment | 8% | $5.81 |
| O6 | Leveraged distress | 6% | $0.00 |

Probability sum: `1.000000000`.

Weighted fair value: **$6.74 per share**. The unrounded schedules produce $6.742059965; the displayed two-decimal outcome values produce $6.743200000, both rounding to $6.74.

Ledger: no rows. No arithmetic, transcription, formula, source-support or table/JSON inconsistency required correction, and no larger unsupported applied change was identified.

```json
[
  {"id":"O1","name":"Integrated network","description":"Iridium closes and Neutron achieves reliable reuse and rising cadence, enabling integrated launch, spacecraft, L-band, PNT, D2D and owned-service growth.","probability":0.23,"fair_value":12.74},
  {"id":"O2","name":"Balanced platform","description":"Iridium closes and Neutron reaches service more slowly, with Iridium, launch and Space Systems remaining mostly parallel businesses.","probability":0.35,"fair_value":5.70},
  {"id":"O3","name":"Network-led reset","description":"Iridium closes but Neutron is materially delayed, impaired or abandoned, leaving network services and the existing core to preserve solvency.","probability":0.16,"fair_value":1.73},
  {"id":"O4","name":"Independent launcher","description":"Iridium does not close, Rocket Lab retains transaction cash, and Neutron becomes a viable external-customer launcher alongside Space Systems and Electron/HASTE.","probability":0.12,"fair_value":8.97},
  {"id":"O5","name":"Core retrenchment","description":"Iridium does not close and Neutron is delayed or abandoned, after which Rocket Lab retrenches around Electron/HASTE and Space Systems.","probability":0.08,"fair_value":5.81},
  {"id":"O6","name":"Leveraged distress","description":"Following an Iridium close, acquisition, service, interest or constellation-capital stress causes restructuring or default before a sustainable operating recovery.","probability":0.06,"fair_value":0.00}
]
```