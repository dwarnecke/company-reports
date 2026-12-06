# SPCX — Review stage

No review-stage corrections were required. The five refute-corrected outcomes, their probabilities, and the $38.18 weighted fair value all reproduce. Compare made no adopted changes, so no schedules are reprinted.

## Security and constants

- Security: Space Exploration Technologies Corp. Class A common stock, traded as `SPCX` on The Nasdaq Stock Market LLC and Nasdaq Texas LLC. **Sourced fact:** latest 10-Q cover.
- Valuation date: November 11, 2026. **Shell fact.**
- Equity hurdle: `r = 0.0498 + 0.0441 = 0.0939`. The inputs are the Treasury’s November 10, 2026 nominal 10-year par yield and Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP. **Sourced facts and derived sum.**
- Diluted shares: 14.114063709 billion. **Derived from the 10-Q cover count and Note 13 dilution.**
- Corrected excess assets: $49.101 billion. **Derived.**
- Corrected operating invested capital: $164.328 billion, comprising $121.051 billion excluding cash plus the $43.277 billion operating-cash reserve. **Derived.**
- Debt: $38.989 billion; therefore `L = 38.989 / 164.328 = 0.2372632783`. **Sourced debt and derived ratio.**
- Schedule units: USD billions except ratios and per-share values.

## Baseline and outcome recomputation

The filed TTM bridge was independently recalculated:

| Line | FY 2025 | 9M 2026 | 9M 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | $18.674 | $27.083 | $13.714 | $32.043 |
| Net income attributable to common | $(4.937) | $(1.084) | $(2.590) | $(3.431) |
| D&A | $6.701 | $8.934 | $4.784 | $10.851 |
| Capex | $20.737 | $48.069 | $13.846 | $54.960 |
| Working-capital investment | $(2.089) | $(0.375) | $(0.455) | $(2.009) |

Each outcome was then rebuilt from the registered operating drivers, including interest on opening debt, the owner-cash bridge, balance-sheet roll-forward, repeated-decimal discount factors, terminal value, and the common-equity floor.

| Outcome | Periods | PV owner cash | PV terminal | Unfloored per share | Earlier value | Recomputed value |
|---|---:|---:|---:|---:|---:|---:|
| O1 Integrated flywheel | 10 | $429.090121 | $715.563611 | $84.57909478 | $84.57909478 | $84.57909478 |
| O2 Compute pivot | 10 | $263.581311 | $382.133638 | $49.22862496 | $49.22862496 | $49.22862496 |
| O3 Connectivity anchor | 10 | $82.534374 | $156.654204 | $20.42569623 | $20.42569623 | $20.42569623 |
| O4 Capital overbuild | 10 | $(88.276568) | $(17.532591) | $(4.01784774) | $0.00 | $0.00 |
| O5 Balance-sheet break | 3 | $(138.554247) | — | $(6.33788032) | $0.00 | $0.00 |

The largest difference from an earlier unrounded reported value was less than $0.000000005 per share. All debt, invested-capital, and owner-cash identities closed within `5e-27` billion. O4 and O5 remain at zero because their unfloored common-equity values are negative.

## Applied-change audit

| Finding | Reproduced transition | Weighted effect | Review conclusion |
|---|---|---:|---|
| R1 | Terminal-return diagnostics recalculated on NOPAT: O1 20.0401%/19.3624%; O2 16.7824%/16.2149%; O3 15.4972%/14.9732%; O4 3.4796%/3.3619% | $0.0000 | Diagnostic correction reproduces. |
| R2 | O1 $91.1030→$90.2919; O2 $54.1028→$53.5146; O3 $22.1039→$21.8548 | $(0.401856) | Reproduces exactly. |
| R3 | O1 $90.2919→$86.4659; O2 $53.5146→$50.9444 | $(1.508209) | Estimate reproduces from the stated terminal-investment allocation. |
| R4 | O1 $86.4659→$84.5791; O2 $50.9444→$49.2286; O3 $21.8548→$20.4257 | $(1.248719) | Estimate reproduces. |
| Compare | No outside discrepancy was adopted | $0.000000 | Final table was unchanged. |

Every affected outcome appears in the prior change log. O4 and O5 also appear for R2 and R4, with $0.00→$0.00 because their equity floors remained binding.

## Evidence confirmation

All sources were reopened November 11, 2026, approximately 6:18 p.m. CST.

- R2 and R4: SpaceX’s [September 30, 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm), consolidated statements pp. 5–10 and Notes 5–6 pp. 14–15, supports the cash, marketable-securities, operating-cost, debt, and lease inputs. Management’s [Q3 2026 webcast transcript](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf), p. 7, states Q4 capex guidance of $35–$40 billion. The $43.277 billion reserve and $49.101 billion excess-assets amount are derived judgments using the previously adopted one-quarter-spending method.
- R3: SpaceX’s [Final Prospectus](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm), pp. 24 and F-63, says the disclosed major compute arrangement is terminable by either party on 90 days’ notice and the customer retains its models, content, and data. The [Q3 webcast transcript](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf), p. 11, describes third-party capacity obtained at approximately spot pricing through short-term contracts. CoreWeave’s [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm), “Continued Rapid Scaling,” reports more than 1.7 GW of active power. These sourced facts support the judgment that rented external compute lacks a demonstrated terminal moat.
- Rate: U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 10 row, 10-year column; Aswath Damodaran, [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Equity Risk Premiums,” November 1, 2026 observation.

The existing unresolved D&A limitation remains: public disclosures do not provide asset-vintage placement dates, remaining lives, or capex mix sufficient to replace the revenue-ratio depreciation schedules reliably. It was already recorded as R5 and is not a new review finding.

The reproducible calculation is in [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261111T225602Z-e1a5/workings/06-review-final-check.ps1).

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated flywheel | 0.28 | $84.58 |
| O2 | Compute pivot | 0.17 | $49.23 |
| O3 | Connectivity anchor | 0.30 | $20.43 |
| O4 | Capital overbuild | 0.20 | $0.00 |
| O5 | Balance-sheet break | 0.05 | $0.00 |

Weighted fair value: **$38.18 per share**. The unrounded calculation is $38.17872165; applying probabilities to the displayed cent-rounded outcomes gives $38.18050000. Both round to $38.18.

Ledger: No rows. No review-stage error required fixing, and no unsupported applied change was found.

```json
[
  {"id": "O1", "name": "Integrated flywheel", "description": "Starship achieves repeatable full reuse and high cadence while Connectivity and SI scale together into positive owner cash flow.", "probability": 0.28, "fair_value": 84.58},
  {"id": "O2", "name": "Compute pivot", "description": "Terrestrial compute and applications scale successfully while Starship remains development-bound and Connectivity stays largely Falcon-dependent.", "probability": 0.17, "fair_value": 49.23},
  {"id": "O3", "name": "Connectivity anchor", "description": "SI scarcity pricing normalizes and investment is curtailed while launch, broadband, aviation, government, and selective V3 deployment remain durable.", "probability": 0.30, "fair_value": 20.43},
  {"id": "O4", "name": "Capital overbuild", "description": "Large compute and space programs continue absorbing capital without adequate returns while ordinary financing remains available.", "probability": 0.20, "fair_value": 0.00},
  {"id": "O5", "name": "Balance-sheet break", "description": "Refinancing fails after continued cash burn, forcing restructuring and leaving common equity with no supported recovery.", "probability": 0.05, "fair_value": 0.00}
]
```