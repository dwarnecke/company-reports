# ServiceNow (NYSE: NOW) — Final review

The corrected model passes its final review at **$79.64 per share** as of **November 9, 2026**. Every refute-stage valuation correction reproduces from the drivers, Compare made no applied changes, probabilities sum exactly to 1.00, and both unrounded and displayed outcome values produce $79.64 when weighted and rounded.

Two presentation-level errors were fixed:

1. Refute’s applied impairment correction was not visible in its printed GAAP schedules. Reported and normalized earnings are now shown separately; owner cash and fair values do not change.
2. Compare understated O1’s unapplied 8.55% discount-rate diagnostic by $0.02. The correct effect is +$12.93, not +$12.91. It remains an unapplied diagnostic and does not affect fair value.

No larger unresolved review problem was found.

All amounts are USD millions except per-share amounts. Facts come from cited sources; calculations are derived; hypothetical impairment tax treatment remains a labeled judgment. Primary sources were reopened through **November 9, 2026, 14:59 CST**. The complete recomputation is in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261109T192342Z-88e5/workings/06-review-final.ps1).

## Constants and source check

- `r = 9.06% = 4.86% + 4.20%`.
  - The 4.86% term is the November 6, 2026 nominal 10-year par yield. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” 11/06/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
  - The 4.20% term is Damodaran’s October 1, 2026 trailing-12-month implied U.S. ERP with adjusted payout. [Damodaran, “Equity Risk Premiums,” October 1, 2026 panel](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
  - Derived without intermediate rounding: `0.0486 + 0.0420 = 0.0906`.
- Diluted shares: **1,045.986 million**.
- Excess assets: **$7,511 million**.
- Latest carrying debt: **$7,524 million**.
- Invested capital: `13,096 equity + 7,524 debt − 7,511 excess assets = 13,109`.
- Financing share: `L = 7,524 / 13,109 = 57.3957%`.

The debt inputs are sourced from ServiceNow’s short-term debt of $2,086 million and long-term debt of $5,438 million. [ServiceNow, Q3 2026 Form 10-Q, balance sheet and Note 11 “Debt,” pp. 1 and 18–19](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

## Applied-finding audit

| Finding | Recheck |
|---|---|
| R1 — P1 revenue | Confirmed. The comparable subscription base is `3,466×52/92 + 11,536 + 4,250×40/92 = 15,342.870`. Applying each outcome’s stated subscription-growth driver reproduces its corrected P1 revenue. The inputs are sourced from [ServiceNow’s Q4/FY2025 results, pp. 1 and 9](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000005/erq4fy25.htm) and [Q3 2026 results, guidance and statements, pp. 5 and 9](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000092/erq3fy26.htm). |
| R2 — Operating-cash income | Confirmed. Q3 interest income of $69 million and $6,961 million of cash and marketable securities imply `69×4/6,961 = 3.9649%`; applied to $1,500 million of operating cash, annual pretax income is $59.474 million. Sources: [Q3 results, statement of operations p. 9](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000092/erq3fy26.htm) and [Q3 Form 10-Q, balance sheet p. 1](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm). |
| R3 — Carrying debt | Confirmed. Replacing $7,600 million face principal with the filed $7,524 million carrying value reproduces the corrected interest and borrowing paths. |
| R4 — Impairments | Substantively confirmed, but the prior printed schedules failed to display the applied reported-versus-normalized earnings correction. Fixed below with no cash-flow effect. |
| R5 — Marginal RONIC | Confirmed using `(NOPAT11 − NOPAT10) / terminal net investment`: O1 37.60%, O2 31.07%, O3 23.13% and O4 11.07%. |
| Compare findings | None was applied, so no outcome, probability or valuation schedule changed in Compare. |

The cumulative valuation bridge reproduces as follows:

| Stage | Weighted value | Incremental effect |
|---|---:|---:|
| Original model | $80.774924 | — |
| R1 corrected P1 revenue | $79.053219 | $(1.721705) |
| R2 operating-cash income | $79.608327 | +$0.555107 |
| R3 carrying debt | $79.638766 | +$0.030439 |
| R4–R5 presentation corrections | $79.638766 | $0.000000 |

## Recomputed changed schedules

Cash flows occur at each period end. “NI” is normalized net income attributable to common used in the owner-cash bridge:

`Owner cash = normalized NI + D&A − capex − working-capital investment + net borrowing`.

### O1 — AI Orchestrator

| P | End | Revenue | Normalized NI | Owner cash | Debt | Invested capital | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 18,805.755 | 1,782.204 | 2,566.291 | 6,467.693 | 11,268.606 | 1.09060000 | 2,353.100 |
| 2 | 2028-11-09 | 22,190.791 | 2,582.133 | 3,301.937 | 5,497.988 | 9,579.097 | 1.18940836 | 2,776.117 |
| 3 | 2029-11-09 | 26,048.865 | 3,575.135 | 4,263.510 | 4,570.623 | 7,963.357 | 1.29716876 | 3,286.782 |
| 4 | 2030-11-09 | 30,447.554 | 4,910.766 | 5,547.909 | 3,712.276 | 6,467.867 | 1.41469225 | 3,921.637 |
| 5 | 2031-11-09 | 35,284.805 | 6,397.331 | 6,942.616 | 2,977.679 | 5,187.984 | 1.54286336 | 4,499.826 |
| 6 | 2032-11-09 | 39,833.006 | 7,854.219 | 8,253.799 | 2,439.373 | 4,250.099 | 1.68264679 | 4,905.247 |
| 7 | 2033-11-09 | 44,171.543 | 9,230.983 | 9,486.075 | 2,095.718 | 3,651.352 | 1.83509458 | 5,169.257 |
| 8 | 2034-11-09 | 48,146.981 | 10,437.985 | 10,533.209 | 1,967.434 | 3,427.844 | 2.00135415 | 5,263.041 |
| 9 | 2035-11-09 | 51,517.270 | 11,560.737 | 11,458.789 | 2,104.777 | 3,667.134 | 2.18267684 | 5,249.879 |
| 10 | 2036-11-09 | 54,093.134 | 12,337.902 | 12,036.109 | 2,511.346 | 4,375.497 | 2.38042736 | 5,056.281 |

Terminal revenue is $55,715.928 million, terminal owner cash $12,272.975 million and terminal net investment $987.200 million. PV of explicit cash flows is $42,481.166 million; PV of terminal value is $85,078.986 million. Adding excess assets gives equity value of $135,071.152 million, or **$129.132849 per share**. Marginal terminal RONIC is **37.60%**.

### O2 — Workflow Compounder

| P | End | Revenue | Normalized NI | Owner cash | Debt | Invested capital | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 17,998.107 | 1,562.415 | 2,265.246 | 6,577.160 | 11,459.329 | 1.09060000 | 2,077.064 |
| 2 | 2028-11-09 | 20,337.860 | 2,120.502 | 2,733.632 | 5,751.163 | 10,020.201 | 1.18940836 | 2,298.313 |
| 3 | 2029-11-09 | 22,756.267 | 2,756.241 | 3,294.987 | 5,025.375 | 8,755.667 | 1.29716876 | 2,540.138 |
| 4 | 2030-11-09 | 25,259.457 | 3,470.703 | 3,920.267 | 4,419.731 | 7,700.459 | 1.41469225 | 2,771.109 |
| 5 | 2031-11-09 | 27,758.374 | 4,364.848 | 4,701.967 | 3,965.571 | 6,909.180 | 1.54286336 | 3,047.559 |
| 6 | 2032-11-09 | 30,256.627 | 5,007.651 | 5,247.961 | 3,641.830 | 6,345.130 | 1.68264679 | 3,118.872 |
| 7 | 2033-11-09 | 32,645.339 | 5,664.509 | 5,807.666 | 3,448.972 | 6,009.114 | 1.83509458 | 3,164.778 |
| 8 | 2034-11-09 | 34,930.513 | 6,255.157 | 6,290.206 | 3,401.755 | 5,926.848 | 2.00135415 | 3,142.975 |
| 9 | 2035-11-09 | 36,990.256 | 6,794.676 | 6,714.631 | 3,509.589 | 6,114.727 | 2.18267684 | 3,076.329 |
| 10 | 2036-11-09 | 38,839.769 | 7,251.080 | 7,034.388 | 3,801.513 | 6,623.343 | 2.38042736 | 2,955.094 |

Terminal revenue is $40,004.962 million, terminal owner cash $7,158.145 million and terminal net investment $708.826 million. PV of explicit cash flows is $28,192.231 million; PV of terminal value is $49,621.849 million. Equity value is $85,325.081 million, or **$81.573827 per share**. Marginal terminal RONIC is **31.07%**.

### O3 — Acquisition Overreach

| P | End | Revenue | Normalized NI | Owner cash | Debt | Invested capital | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 17,417.226 | 1,113.892 | 1,760.130 | 6,653.401 | 11,592.162 | 1.09060000 | 1,613.910 |
| 2 | 2028-11-09 | 19,158.948 | 1,123.262 | 1,727.290 | 5,839.666 | 10,174.400 | 1.18940836 | 1,452.227 |
| 3 | 2029-11-09 | 20,863.018 | 1,103.678 | 1,654.495 | 5,097.616 | 8,881.532 | 1.29716876 | 1,275.467 |
| 4 | 2030-11-09 | 22,510.205 | 1,388.177 | 1,868.638 | 4,450.349 | 7,753.804 | 1.41469225 | 1,320.879 |
| 5 | 2031-11-09 | 24,062.534 | 1,782.655 | 2,163.943 | 3,936.686 | 6,858.853 | 1.54286336 | 1,402.550 |
| 6 | 2032-11-09 | 25,746.912 | 2,123.556 | 2,424.033 | 3,531.889 | 6,153.580 | 1.68264679 | 1,440.607 |
| 7 | 2033-11-09 | 27,265.204 | 2,573.166 | 2,761.939 | 3,277.578 | 5,710.495 | 1.83509458 | 1,505.067 |
| 8 | 2034-11-09 | 28,628.464 | 3,035.042 | 3,114.032 | 3,171.164 | 5,525.092 | 2.00135415 | 1,555.962 |
| 9 | 2035-11-09 | 29,887.643 | 3,733.983 | 3,699.204 | 3,218.018 | 5,606.724 | 2.18267684 | 1,694.802 |
| 10 | 2036-11-09 | 31,083.149 | 4,234.303 | 4,081.502 | 3,423.868 | 5,965.376 | 2.38042736 | 1,714.609 |

Terminal revenue is $31,860.228 million, terminal owner cash $4,135.608 million and terminal net investment $466.247 million. PV of explicit cash flows is $14,976.079 million; PV of terminal value is $26,483.817 million. Equity value is $48,970.896 million, or **$46.817927 per share**. Marginal terminal RONIC is **23.13%**.

### O4 — Platform Displacement

| P | End | Revenue | Normalized NI | Owner cash | Debt | Invested capital | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 16,277.250 | 784.235 | 1,341.779 | 6,772.887 | 11,800.342 | 1.09060000 | 1,230.313 |
| 2 | 2028-11-09 | 16,765.568 | 454.889 | 960.783 | 6,091.356 | 10,612.917 | 1.18940836 | 807.783 |
| 3 | 2029-11-09 | 17,100.879 | (37.537) | 428.178 | 5,463.955 | 9,519.802 | 1.29716876 | 330.086 |
| 4 | 2030-11-09 | 17,255.119 | (536.970) | (119.499) | 4,901.547 | 8,539.922 | 1.41469225 | (84.470) |
| 5 | 2031-11-09 | 17,238.350 | (343.282) | 0.470 | 4,438.450 | 7,733.074 | 1.54286336 | 0.305 |
| 6 | 2032-11-09 | 17,065.967 | (153.571) | 108.032 | 4,086.024 | 7,119.044 | 1.68264679 | 64.204 |
| 7 | 2033-11-09 | 17,049.366 | 22.315 | 224.285 | 3,813.933 | 6,644.982 | 1.83509458 | 122.220 |
| 8 | 2034-11-09 | 16,878.872 | 154.766 | 269.679 | 3,659.124 | 6,375.261 | 2.00135415 | 134.748 |
| 9 | 2035-11-09 | 16,878.872 | 284.419 | 334.757 | 3,591.310 | 6,257.109 | 2.18267684 | 153.370 |
| 10 | 2036-11-09 | 17,047.661 | 482.597 | 460.664 | 3,620.858 | 6,308.589 | 2.38042736 | 193.521 |

Terminal revenue is $17,218.137 million, terminal owner cash $465.068 million and terminal net investment $51.995 million. PV of explicit cash flows is $2,952.080 million; PV of terminal value is $2,423.964 million. Equity value is $12,887.044 million, or **$12.320475 per share**. Marginal terminal RONIC is **11.07%**.

O5 was not changed by Refute or Compare and is therefore not reprinted. Its representative current-common recovery remains $0.

## Impairment presentation correction

The following table fixes the inconsistency between the partition tests and the printed GAAP schedules. Because the hypothetical future tax deductibility cannot now be established, the presentation uses the conservative judgment of no tax benefit. Normalization reverses the same impairment, leaving owner cash unchanged.

| Outcome/period | Incremental impairment | Reported operating income | Normalized operating income | Reported NI | Normalized NI | Owner cash |
|---|---:|---:|---:|---:|---:|---:|
| O1 P5 | 200 | 8,444.777 | 8,644.777 | 6,197.331 | 6,397.331 | 6,942.616 |
| O3 P2 | 500 | 1,224.305 | 1,724.305 | 623.262 | 1,123.262 | 1,727.290 |
| O3 P3 | 1,000 | 669.041 | 1,669.041 | 103.678 | 1,103.678 | 1,654.495 |
| O3 P4 | 1,000 | 1,025.918 | 2,025.918 | 388.177 | 1,388.177 | 1,868.638 |
| O3 P5 | 1,000 | 1,526.566 | 2,526.566 | 782.655 | 1,782.655 | 2,163.943 |
| O4 P3 | 1,000 | (828.991) | 171.009 | (1,037.537) | (37.537) | 428.178 |
| O4 P4 | 1,000 | (1,345.102) | (345.102) | (1,536.970) | (536.970) | (119.499) |
| O4 P5 | 500 | (672.384) | (172.384) | (843.282) | (343.282) | 0.470 |

## Partition and representation checks

The revised partition remains exclusive and exhaustive:

1. O5 receives every default, distressed exchange, restructuring or liquidation future.
2. If O5 does not apply, O4 receives sustained competitive, substitution, regulatory or trust-driven migration.
3. If neither applies, O3 receives acquisition under-earning or impairment while the core franchise remains intact.
4. If none applies, O1 receives futures satisfying the specified AI adoption, subscription-growth and owner-cash tests.
5. O2 receives every residual future, including one in which affirmative disclosures cease.

The priority order removes pairwise overlap. Cross-cutting cyber, macroeconomic and regulatory events are assigned according to their observable business consequence. End-of-period tests continue through P10; no uncovered future or duplicate assignment was found.

The final representations also pass:

- Probability sum: **1.00** exactly.
- Unique IDs: **yes**.
- Numeric probabilities and fair values: **yes**.
- Exact schedule-weighted value: **$79.638766**.
- Weighted value from the displayed two-decimal outcome values: **$79.636700**.
- Both round to **$79.64**.
- JSON parses and matches the displayed table exactly.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Orchestrator | 29% | $129.13 |
| O2 | Workflow Compounder | 40% | $81.57 |
| O3 | Acquisition Overreach | 17% | $46.82 |
| O4 | Platform Displacement | 13% | $12.32 |
| O5 | Capital Distress | 1% | $0.00 |

**Weighted fair value: $79.64 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute marked R4 applied but its printed schedules continued to show normalized earnings without the forecast impairments in separately identified reported GAAP earnings. The incremental charges are now shown in reported operating income and NI and reversed consistently for normalized owner cash. | Confirmed; presentation fixed | Yes | O1 $0.00; O2 $0.00; O3 $0.00; O4 $0.00; O5 $0.00; weighted $0.00. |
| V2 | Calculation error | Compare’s C6 row stated that substituting the Henry Fund’s 8.55% rate would increase O1 by $12.91. Recalculation from the unchanged O1 cash flows gives $12.928522, which rounds to **$12.93**. O2 +$7.59, O3 +$3.84, O4 +$0.32 and weighted +$7.48 were already correctly rounded. The outside rate is from the [Henry Fund ServiceNow report, pp. 8–9](https://students.tippie.uiowa.edu/sites/students.tippie.uiowa.edu/files/2026-04/s26-ServiceNow-Inc.pdf), an outside student-research source retrieved November 9, 2026, 14:42–14:50 CST. | Confirmed; unapplied diagnostic corrected from +$12.91 to +$12.93 | Yes | Diagnostic O1 +$0.02; final outcome values O1–O5 $0.00 and weighted $0.00. |

```json
[
  {
    "id": "O1",
    "name": "AI Orchestrator",
    "description": "ServiceNow becomes the governed execution layer for enterprise AI while consumption revenue and embedded workflows expand owner cash.",
    "probability": 0.29,
    "fair_value": 129.13
  },
  {
    "id": "O2",
    "name": "Workflow Compounder",
    "description": "The installed workflow franchise compounds through switching costs and multi-product adoption without a transformative AI revenue inflection.",
    "probability": 0.40,
    "fair_value": 81.57
  },
  {
    "id": "O3",
    "name": "Acquisition Overreach",
    "description": "The core franchise remains sticky, but acquired security, identity and employee-experience assets under-earn their purchase prices and suppress owner cash.",
    "probability": 0.17,
    "fair_value": 46.82
  },
  {
    "id": "O4",
    "name": "Platform Displacement",
    "description": "Competitive suites, AI substitution or a trust rupture overcome switching costs and cause sustained migration and weak owner cash.",
    "probability": 0.13,
    "fair_value": 12.32
  },
  {
    "id": "O5",
    "name": "Capital Distress",
    "description": "Operating deterioration and a liability or refinancing shock cause default, restructuring or liquidation with zero representative recovery for current common equity.",
    "probability": 0.01,
    "fair_value": 0.00
  }
]
```