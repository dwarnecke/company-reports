# Review

The corrected model passes the final review. No schedule, probability, valuation, change-log entry, partition condition, or JSON field requires correction. Accordingly, no schedules are reprinted and no Review-stage ledger rows are added.

All derived figures below reproduce from [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261110T211342Z-aa3e/workings/06-review-final.ps1).

## Recomputed valuations

| Outcome | Refute-stage value | Review recomputation | Unfloored value | Difference from reported six-decimal value |
|---|---:|---:|---:|---:|
| O1 Exchange Flywheel | $61.279893 | $61.279893 | $61.279893 | +$0.000000199 |
| O2 Core Harvest | 30.893726 | 30.893726 | 30.893726 | +0.000000277 |
| O3 Costly Coexistence | 19.440338 | 19.440338 | 19.440338 | −0.000000240 |
| O4 Platform Erosion | 0.000000 | 0.000000 | (1.351124) | 0 |
| O5 Financial Restructuring | 0.000000 | 0.000000 | (1.073724) | 0 |

The sub-millionth-dollar differences for O1–O3 arise solely because the earlier table reported six decimals. Every operating-balance-sheet roll closed with zero detected error.

For O5, the independently derived period-2 owner cash outflow is $389.905072 million. The March 15, 2028 event occurs 126/366 of a year after period 1, or 1.344262295 years after valuation, giving a 1.128226115 discount factor.

## Applied-finding verification

- **R1—NOL treatment:** DraftKings reported $0.6 billion of federal NOLs expiring during 2032–2037 and $3.7 billion that does not expire. The IRS limitation is based on 80% of taxable income after pre-2018 carryovers. Together these support the Refute-stage treatment of the expiring bucket before imposing the 80% limit on the indefinite bucket. This mapping is an inference from the two primary sources. Reproduced per-share effects are O1 +$0.013221, O2 +$0.016501 and O3 +$0.020460; weighted effect +$0.014175. [DraftKings, 2025 Form 10-K, Note 13 “Income Taxes,” p. F-35 and SEC HTML line 3167](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm); [IRS, 2025 Instructions for Form 1120, Line 29a, lines 1542–1578](https://www.irs.gov/instructions/i1120). Retrieved November 10, 2026, 19:50 CST. Filing balances are sourced facts; classification and valuation effects are derived.

- **R2—O5 owner-cash bridge:** Replacing the manually entered stub-period cash burn with the policy bridge changes O5’s unfloored value from −$0.911048 to −$1.032765, an independently reproduced −$0.121717 per share. The equity floor keeps reported value at $0.

- **R3—O5 timing:** The filing states that the convertible notes mature March 15, 2028. Correcting the stub to 126 days and discounting at the event date changes unfloored value from −$1.032765 to −$1.073724, a reproduced −$0.040958 per share; reported value remains $0. [DraftKings, Q3 2026 Form 10-Q, Note 5 “Debt,” pp. 11–12 and SEC HTML lines 488 and 502–516](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm). Retrieved November 10, 2026, 19:50 CST. The maturity is a sourced fact; elapsed days and valuation effects are derived.

- **R4—zero-borrowing sensitivity:** Recomputed with debt and interest rolled under zero new borrowing. Weighted sensitivity changes from $26.808405 to $27.146848, reproducing the +$0.338442 effect.

- **R5—pre-fade sensitivity:** Holding period-5 ratios through periods 6–10 and terminal changes the weighted sensitivity from $25.525051 to $24.718206, reproducing the −$0.806846 effect.

All changed outcomes appear in the Refute change log: O1–O3 under R1 and O5 under R2 and R3. Compare adopted no discrepancy, so it introduced no outcome requiring another change-log entry.

## Partition and data-integrity checks

The ordered partition remains O5 distress first, followed by O1, O2 and O3 tests, with O4 as the solvent residual. The recomputed paths assign O1 to O1, O2 to O2, O3 to O3 and O4 to O4; O5 remains separately triggered by distress. The ordering makes the outcomes mutually exclusive, and the O4 residual makes them jointly exhaustive.

Probabilities total exactly 1.000000000. Full-precision weighting gives $29.847133565 per share. Weighting the displayed cent-rounded outcome values gives $29.845800; both round to $29.85.

The final JSON was machine-parsed successfully. It contains five unique IDs, numeric probabilities and values, probabilities totaling 1.000000000, and fields matching the outcome table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Exchange Flywheel | 23% | $61.28 |
| O2 | Core Harvest | 34% | $30.89 |
| O3 | Costly Coexistence | 27% | $19.44 |
| O4 | Platform Erosion | 13% | $0.00 |
| O5 | Financial Restructuring | 3% | $0.00 |

**Weighted fair value: $29.85 per share**

No Review-stage errors or unsupported applied changes were found; therefore, the Review ledger has no rows.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {
    "id": "O1",
    "name": "Exchange Flywheel",
    "description": "Broad lawful Predictions access and repaid cohorts combine with the scaled sportsbook and iGaming core to produce positive sustainable owner cash.",
    "probability": 0.23,
    "fair_value": 61.28
  },
  {
    "id": "O2",
    "name": "Core Harvest",
    "description": "DraftKings withdraws materially from sports Predictions while the licensed sportsbook and iGaming core compounds with positive sustainable owner cash.",
    "probability": 0.34,
    "fair_value": 30.89
  },
  {
    "id": "O3",
    "name": "Costly Coexistence",
    "description": "Sports Predictions remains active under fragmented legal access, taxes, restrictions and continuing promotion while consolidated owner cash stays positive.",
    "probability": 0.27,
    "fair_value": 19.44
  },
  {
    "id": "O4",
    "name": "Platform Erosion",
    "description": "Predictions losses and competitive spending erode the core, leaving the solvent business without sustainable terminal owner cash.",
    "probability": 0.13,
    "fair_value": 0.00
  },
  {
    "id": "O5",
    "name": "Financial Restructuring",
    "description": "Negative owner cash and unavailable ordinary refinancing trigger a distressed exchange, restructuring, bankruptcy or liquidation with zero common recovery.",
    "probability": 0.03,
    "fair_value": 0.00
  }
]
```