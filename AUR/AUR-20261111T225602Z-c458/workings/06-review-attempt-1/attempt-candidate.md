# Aurora Innovation, Inc. (NASDAQ: AUR) — Stage 06: Review

No correction is required. The independent recomputation reproduces Refute’s O1 value, all applied findings remain supported, Compare made no model changes, probabilities total exactly 1, and the final JSON matches the outcome table.

`[F]` denotes a sourced fact, `[D]` a derived amount, and `[J]` a judgment. Calculations are reproducible in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261111T225602Z-c458/workings/06-review-recompute.ps1).

## Applied-finding audit

- **R1:** The Treasury’s November 10, 2026 row reports 4.89% in the 7-year column and 4.98% in the 10-year column. With Damodaran’s November 1 adjusted-payout ERP of 4.41%, `r = 4.98% + 4.41% = 9.39% [D]`. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, heading and November 10 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), retrieved 2026-11-11 18:12 CST; [Damodaran/NYU Stern, Equity Risk Premiums, November 1 entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), retrieved 2026-11-11 18:14 CST.
- **R2:** Aurora disclosed $248 million of federal R&D credits beginning to expire in 2037, alongside $2.688 billion of federal NOLs and possible ownership-change limitations [F]. The applied credit calculation follows the corporate general-business-credit limitation and remains explicitly subject to unavailable Section 383 information [J]. [Aurora 2025 Form 10-K, Note 11, pp. 74–75](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm); [IRS, 2025 Instructions for Form 3800, Part II](https://www.irs.gov/instructions/i3800), re-opened 2026-11-11 18:12 CST.
- **R3:** Continental/AUMOVIO’s rival-facing Level 4 exclusivity ended December 31, 2025; from January 1, 2026 Aurora retained a right of first negotiation rather than continuing exclusivity [F]. The non-moat reclassification remains supported. [Aurora–Continental Amended Strategic Partnership Agreement, Sections 11.3–11.6, pp. 26–27](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm), re-opened 2026-11-11 18:12 CST.
- **R4:** The Model coded `debt/(debt+invested capital)` at [03-model-dcf.ps1:44](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261111T225602Z-c458/workings/03-model-dcf.ps1:44), rather than the policy’s `debt/invested capital`. With debt of zero and opening operating invested capital of $1,079 million, both produce `L = 0`; the valuation effect is exactly zero [D].

## Recomputed O1 schedule

The valuation date remains November 11, 2026. Each period ends one year later. Inputs are 2,211.447857 million diluted shares, $619.869565 million of excess assets, zero debt, a 9.39% hurdle rate, $2.688 billion of opening federal NOLs, and $248 million of federal credits.

The TTM baseline was not changed by Refute or Compare and therefore required no new bridge.

### Income and tax schedule

USD millions.

| Period end | Revenue | Operating income | NOL used | Tax before credit | Credit used | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | $174.2375 | $(951.2881) | $0 | $0 | $0 | $0 | $(951.2881) |
| 2028-11-11 | 943.7500 | (744.0625) | 0 | 0 | 0 | 0 | (744.0625) |
| 2029-11-11 | 2,112.5000 | 14.0000 | 11.2000 | 0.5880 | 0.4473 | 0.1408 | 13.8593 |
| 2030-11-11 | 4,040.0000 | 1,243.2000 | 994.5600 | 52.2144 | 39.1671 | 13.0474 | 1,230.1527 |
| 2031-11-11 | 5,688.0000 | 1,928.4000 | 1,542.7200 | 80.9928 | 60.7509 | 20.2420 | 1,908.1581 |
| 2032-11-11 | 6,888.5000 | 2,194.2500 | 139.5200 | 431.4933 | 147.6349 | 283.8585 | 1,910.3916 |
| 2033-11-11 | 7,648.0000 | 1,689.2000 | 0 | 354.7320 | 0 | 354.7320 | 1,334.4680 |
| 2034-11-11 | 7,995.9000 | 948.7700 | 0 | 199.2417 | 0 | 199.2417 | 749.5283 |
| 2035-11-11 | 8,049.8000 | 361.4540 | 0 | 75.9053 | 0 | 75.9053 | 285.5487 |
| 2036-11-11 | 8,027.7500 | 115.5500 | 0 | 24.2655 | 0 | 24.2655 | 91.2845 |

The NOL and federal credit are both exhausted during period 6 [D].

### Owner-cash and discount schedule

The bridge is net income attributable to common plus D&A, less capex, working-capital investment and other reinvestment, plus net borrowing. Other reinvestment and net borrowing are zero in every period.

| Period end | Net income | D&A | Capex | WC investment | Owner cash | Invested capital | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | $(951.2881) | $30.0000 | $180.0000 | $1.6724 | $(1,102.9605) | $1,230.6724 | 1.093900 | $(1,008.2827) |
| 2028-11-11 | (744.0625) | 40.0000 | 50.0000 | 7.6951 | (761.7576) | 1,248.3675 | 1.196617 | (636.5926) |
| 2029-11-11 | 13.8593 | 45.0000 | 35.0000 | 11.6875 | 12.1718 | 1,250.0550 | 1.308980 | 9.2987 |
| 2030-11-11 | 1,230.1527 | 50.0000 | 35.0000 | 19.2750 | 1,225.8777 | 1,254.3300 | 1.431893 | 856.1239 |
| 2031-11-11 | 1,908.1581 | 50.0000 | 40.0000 | 16.4800 | 1,901.6781 | 1,260.8100 | 1.566347 | 1,214.0844 |
| 2032-11-11 | 1,910.3916 | 55.0000 | 50.0000 | 12.0050 | 1,903.3866 | 1,267.8150 | 1.713428 | 1,110.8649 |
| 2033-11-11 | 1,334.4680 | 60.0000 | 60.0000 | 7.5950 | 1,326.8730 | 1,275.4100 | 1.874318 | 707.9230 |
| 2034-11-11 | 749.5283 | 65.0000 | 70.0000 | 3.4790 | 741.0493 | 1,283.8890 | 2.050317 | 361.4316 |
| 2035-11-11 | 285.5487 | 70.0000 | 75.0000 | 0.5390 | 280.0097 | 1,289.4280 | 2.242842 | 124.8459 |
| 2036-11-11 | 91.2845 | 75.0000 | 80.0000 | (0.2205) | 86.5050 | 1,294.2075 | 2.453444 | 35.2586 |

The operating balance sheet’s maximum roll-forward error is exactly $0 [D].

### Terminal value and equity value

| Terminal component | Amount |
|---|---:|
| Revenue | $8,047.819375m |
| Operating income | 115.838875m |
| Tax | 24.326164m |
| Net income/NOPAT | 91.512711m |
| D&A | 75.187500m |
| Capex | 80.200000m |
| Working-capital investment | 0.200694m |
| Net investment | 5.213194m |
| Owner cash | 86.299517m |
| Terminal value | 944.196034m |
| PV of terminal value | 384.845089m |

The valuation recomputes as:

`$2,774.955719m PV explicit owner cash + $384.845089m PV terminal value + $619.869565m excess assets = $3,779.670373m equity value [D]`

`$3,779.670373m / 2,211.447857m shares = $1.709138364 per share [D]`

Refute reported $1.709138364. The absolute difference is less than `1×10^-15` per share.

## Change-log and final-control checks

| Finding | Outcome | Before | After | Review result |
|---|---|---:|---:|---|
| R1 | O1 | $1.651660 | $1.640114 | Reproduced: −$0.011546; weighted −$0.003233 |
| R2 | O1 | $1.640114 | $1.709138 | Reproduced: +$0.069024; weighted +$0.019327 |
| R3 | O1 | $1.709138 | $1.709138 | Reproduced: no valuation effect |
| R4 | O1–O5 | Unchanged | Unchanged | Reproduced: zero debt makes the formula correction dormant |

Compare adopted no discrepancies, so there are no additional schedules, probability changes, or values to recheck.

The probability sum is exactly `1.000000000`. The precise weighted value is:

`0.28 × $1.709138364 + 0.24 × $0 + 0.28 × $0 + 0.10 × $0 + 0.10 × $0 = $0.478558742 [D]`

Using the outcome table’s cent-rounded values gives $0.478800; both calculations round to **$0.48**.

The final JSON parses successfully, contains exactly five uniquely identified outcomes, uses exactly the required five fields, and matches the cent-rounded outcome table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | DaaS Flywheel | 0.28 | $1.71 |
| O2 | Shared Platform | 0.24 | $0.00 |
| O3 | Corridor Niche | 0.28 | $0.00 |
| O4 | Safety Reset | 0.10 | $0.00 |
| O5 | Funding Failure | 0.10 | $0.00 |

**Weighted fair value: $0.48 per share**

**Ledger:** No Review findings. No errors required correction and no larger unsupported problem was found, so no `V` rows are added.

```json
[
  {"id": "O1", "name": "DaaS Flywheel", "description": "Aurora converts carrier commitments into binding DaaS demand, industrializes reliable hardware at scale, and sustains high utilization while fading to sub-hurdle terminal returns.", "probability": 0.28, "fair_value": 1.71},
  {"id": "O2", "name": "Shared Platform", "description": "Driverless trucking scales across multiple competing stacks, leaving Aurora viable but with limited distribution control, pricing power, and owner-cash margins.", "probability": 0.24, "fair_value": 0.00},
  {"id": "O3", "name": "Corridor Niche", "description": "Aurora remains viable on selected high-utilization corridors, but endpoint, support, insurance, or route economics prevent broad DaaS replication.", "probability": 0.28, "fair_value": 0.00},
  {"id": "O4", "name": "Safety Reset", "description": "A severe safety, cyber, recall, insurance, or enforcement event causes a multiyear deployment suspension and destroys common-equity value.", "probability": 0.10, "fair_value": 0.00},
  {"id": "O5", "name": "Funding Failure", "description": "Ordinary delays and cash burn exhaust workable financing before self-funding, leading to a distressed sale, restructuring, or liquidation.", "probability": 0.10, "fair_value": 0.00}
]
```