# Review — Anthropic, PBC (proposed Nasdaq: ANT)

No review-stage correction is required. Every refute-stage valuation change reproduces, Compare applied no changes, the revised partition remains exclusive and exhaustive, and the final JSON parses and matches the outcome table.

Evidence labels: **[F]** sourced fact, **[D]** derived calculation, **[J]** judgment. Monetary figures are USD millions unless stated otherwise.

## Constants and evidence check

Final operating-outcome inputs are:

- Valuation date: November 11, 2026.
- `r = 0.0498 + 0.0441 = 0.0939` [D].
- Terminal growth: 3.00% [J].
- Diluted shares: `15,670.719613 + 1,563.617444 = 17,234.337057 million` [F/D].
- Nonoperating assets before the Amazon conversion claim: `136,984 + 5,163.337237 = 142,147.337237` [D].
- Ten-year discount factor: `1.0939^10 = 2.453444416313` [D].

The Treasury component is the November 10, 2026 10-year nominal par yield of 4.98%; the ERP component is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP of 4.41%. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, November 10 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [NYU Stern/Damodaran, *Equity Risk Premiums*, November 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Originally retrieved November 11, 2026, 11:13 a.m. CST.

The primary source behind R1 and R2 was reopened November 11, 2026, 12:09–12:10 p.m. CST:

- **R1 remains supported.** The outstanding Amazon notes total $6,203 principal and are non-interest-bearing; the separately reported finance-lease liability is $1,674 with a 6.6% weighted-average discount rate. Charging 6.6% to all $7,877 was therefore a calculation error. [Anthropic/SEC, *Form S-1/A Amendment No. 2*, pp. 172–173 and Note 7, F-35](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

- **R2 remains supported.** The filing discloses 276.827518 million shares in the offering conversion and another 1,563.617444 million shares issuable from remaining rollover notes, versus 1,840.444962 million at full fixed-price conversion. It reports the $110,873 note amount as an accounting fair value derived from scenario-based Level 3 assumptions, not an outcome-invariant cash claim. [Anthropic/SEC, *Form S-1/A Amendment No. 2*, share table pp. 24–25, risk factor p. 120, capitalization p. 130, convertible-note table pp. 172–173, Notes 4 and 9 at F-32 and F-43–F-45](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

- **R3 remains supported by the partition definitions.** Making O2 every solvent residual after O5, O4, O3 and O1 removes the previously unassigned late or inconclusive frontier-exit path. It changes no representative schedule, probability or value.

## Baseline and DCF recomputation

The TTM bridge was re-entered and remained unchanged:

| Line | FY2025 | 9M2026 | 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 4,585 | 33,242 | 2,545 | 35,282 |
| Net income attributable to common | (41,965) | (104,039) | (25,107) | (120,897) |
| D&A | 40 | 250 | 24 | 266 |
| Capex | 131 | 925 | 111 | 945 |
| Working-capital investment | (3,257) | (438) | (2,340) | (1,355) |
| Other reinvestment | 54 | 1,955 | 51 | 1,958 |
| Net borrowing | 3,450 | (88) | 2,050 | 1,312 |

Owner cash reproduced as:

`−120,897 + 266 − 945 − (−1,355) − 1,958 + 1,312 = −120,867`.

The final schedules were independently discounted from their owner-cash rows:

| Outcome | PV of P1–P10 owner cash | Terminal owner cash | Terminal value at P10 | PV of future cash | Equity value | Per share | Difference |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 356,053.366836 | 144,822.778330 | 2,266,397.156963 | 1,279,814.729390 | 1,421,962.066627 | 82.507500 | <0.000001 |
| O2 | 154,159.663771 | 58,141.951094 | 909,889.688483 | 525,021.820840 | 667,169.158077 | 38.711623 | <0.000001 |
| O3 | (53,094.729180) | 3,980.043371 | 62,285.498757 | (27,707.767755) | 114,439.569482 | 6.640207 | <0.000001 |
| O4 | (59,344.619460) | 250.862423 | 3,925.859516 | (57,744.477436) | 84,402.859801 | 4.897366 | <0.000001 |
| O5 | — | — | — | (81,528.902630) pre-event receipts | Zero common recovery [J] | 0.000000 | 0.000000 |

No schedule changed, so no schedule is reprinted.

## Prior-change reconciliation

| ID | Original model | After R1 | After R2/final | R1 effect | R2 effect |
|---|---:|---:|---:|---:|---:|
| O1 | 83.401874 | 83.664892 | 82.507500 | +0.263018 | −1.157392 |
| O2 | 35.234356 | 35.499082 | 38.711623 | +0.264726 | +3.212541 |
| O3 | 0.000000 | 0.227594 | 6.640207 | +0.227594 | +6.412613 |
| O4 | 0.000000 | 0.000000 | 4.897366 | 0.000000 floored | +4.897366 |
| O5 | 0.000000 | 0.000000 | 0.000000 | 0.000000 | 0.000000 |
| **Weighted** | **29.975750** | **30.173320** | **33.139365** | **+0.197570** | **+2.966045** |

Every affected outcome appears in the prior R1 and R2 change logs. R3’s zero-value O2 partition amendment is also recorded. Compare introduced no applied discrepancy, so no later change log was required.

## Partition and serialization checks

The ordered partition remains:

1. O5 Capital Break, tested first and absorbing.
2. O4 Frontier Exit, tested at P5 and P10; a P5 assignment persists unless O5 supersedes it.
3. O3 Value Squeeze at P10.
4. O1 Frontier Platform at P10.
5. O2 Enterprise Utility as every remaining solvent future.

P1 ends November 10, 2027; P10 ends November 10, 2036. Cross-cutting shocks are assigned according to the business mechanism they produce.

Exhaustively applying the first-satisfied rule to all 16 combinations of the four non-residual tests produced O5 eight times, O4 four, O3 two, O1 once and residual O2 once. Every future receives exactly one assignment; no pair can overlap after ordered assignment.

Additional checks passed:

- Probability sum: `1.000000000`.
- Outcome IDs are present and unique.
- Weighted value using unrounded values: `$33.139365`, rounding to `$33.14`.
- Weighted value using the displayed cent values: `$33.1397`, also rounding to `$33.14`.
- JSON contains five unique IDs, numeric probabilities and fair values, parses successfully and matches the table.

The previously disclosed uncertainties remain: the offering and Amazon conversion are conditional, the September 30–November 11 cash movement is unavailable, O3/O4 tax attributes remain unresolved under R4, and the precise classification and timing of contracted capacity spending remain incomplete. None is a new review finding or supports a review-stage correction.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Frontier Platform | 22% | $82.51 |
| O2 | Enterprise Utility | 33% | $38.71 |
| O3 | Value Squeeze | 23% | $6.64 |
| O4 | Frontier Exit | 14% | $4.90 |
| O5 | Capital Break | 8% | $0.00 |

**Weighted fair value: $33.14 per share**

**Ledger:** No review-stage rows. No error required correction, and no new larger unsupported problem was identified.

```json
[
  {
    "id": "O1",
    "name": "Frontier Platform",
    "description": "Repeated frontier releases plus first-party platform adoption produce positive cumulative owner cash flow and a period-10 owner-cash margin of at least 20% before material external borrowing.",
    "probability": 0.22,
    "fair_value": 82.51
  },
  {
    "id": "O2",
    "name": "Enterprise Utility",
    "description": "The company remains solvent but follows the residual enterprise-utility path, monetizing business adoption without satisfying the frontier-platform, value-squeeze, or frontier-exit tests.",
    "probability": 0.33,
    "fair_value": 38.71
  },
  {
    "id": "O3",
    "name": "Value Squeeze",
    "description": "Frontier relevance persists, but supplier and customer pressure leaves cumulative owner cash flow nonpositive and period-10 owner-cash margin at or below 5%.",
    "probability": 0.23,
    "fair_value": 6.64
  },
  {
    "id": "O4",
    "name": "Frontier Exit",
    "description": "The company remains solvent while frontier relevance is persistently lost, causing revenue contraction and only a small late-period recovery.",
    "probability": 0.14,
    "fair_value": 4.90
  },
  {
    "id": "O5",
    "name": "Capital Break",
    "description": "A funding, covenant, restructuring, or liquidation event occurs before an operating path resolves, and common equity receives no recovery.",
    "probability": 0.08,
    "fair_value": 0.00
  }
]
```