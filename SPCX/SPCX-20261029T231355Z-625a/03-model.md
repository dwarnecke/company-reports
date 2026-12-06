# SPCX — Model

**Valuation date:** 2026-10-29. **Security:** Space Exploration Technologies Corp. Class A common stock, Nasdaq/Nasdaq Texas ticker SPCX. **Units:** $ billions except per-share amounts, percentages, subscribers (millions), launch-equivalents, GW, and per-watt prices. Forecast period `Pt` is the twelve months ending `2026-10-29 + t years`; cash occurs at period end. Sources retrieved 2026-10-29 at 18:42 CT.

“Sourced fact” means directly reported in primary evidence; “derived” means reproduced arithmetic; “judgment” means a forecast or allocation. Schedule figures are derived from the stated judgments unless identified as sourced facts.

## Finding and limitations

The six representative-path values are **$61.53, $112.74, $61.71, $36.68, $4.25, and $0.00 per share** for O1–O6. At the unchanged probabilities, the probability-weighted scenario value is **$53.81 per share**.

Two limitations are outcome-defining:

- **O1 lacks filed transaction terms.** No consideration, exchange ratio, tax treatment, pro-forma leverage, or governance was filed. O1 therefore uses a judgmental neutral exchange: the combination closes in P2, SPCX holders retain a claim equal to the modeled standalone O3 operating claim, no premium or synergy is assumed, and $3B of P2 transaction cost is paid. The $61.53 result is a no-transfer placeholder, not a sourced deal value.
- **The financing convention conflicts with a live financing plan.** SpaceX contemplated an approximately $40B GPU finance lease, while the required policy assumes zero net borrowing. Existing $38.006B debt is sustainably refinanced; cash shortfalls are owner-funded at `r` without issuing shares.

The schedules preserve all Weigh-stage outcomes and probabilities. O2 passes both flags; O3 passes Compute but fails Starship’s qualitative tests; O4 passes Orbital but fails cumulative SI contribution; O5 fails both flags; O6 reaches distress at P3.

## Primary evidence

- **[P1] Space Exploration Technologies Corp., Form 10-Q for September 30, 2026.** [SEC filing](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm). Locators: statements pp. 4–9; Notes 2–3 pp. 11–13; debt and commitments pp. 28, 34–37; combination p. 38; segment results pp. 45–51; liquidity pp. 51–53.
- **[P2] SpaceX, “SpaceX Reports Third Quarter 2026 Results.”** [SEC-filed Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066482/spaceexplorationtechnologi.htm). Locators: highlights p. 1; segment results and capex pp. 3–6; Cursor and 800 MHz p. 7.
- **[P3] SpaceX, “Third Quarter 2026 Webcast, Edited Transcript,” October 20, 2026.** [Company transcript](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf). Locators: Starship/SI targets pp. 1–3; guidance pp. 4–7; funding pp. 8–9; combination, Mobile and renewals pp. 10–12.
- **[P4] Space Exploration Technologies Corp., Form 8-K dated October 24, 2026.** [SEC filing](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm). Locator: Item 8.01, contemplated GPU lease.
- **[P5] Space Exploration Technologies Corp., final prospectus filed June 12, 2026.** [SEC filing](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm). Locators: Starship risk pp. 27–30; financing pp. 40–42; AI/Connectivity competition pp. 42–43; mobile requirements pp. 47–48.
- **[P6] FCC, “Space Exploration Holdings, LLC, Authorization and Order,” DA 26-36.** [FCC order](https://docs.fcc.gov/public/attachments/DA-26-36A1_Rcd.pdf). Locators: ordering ¶¶13–16 and deployment milestones nn.38–42.
- **[P7] NASA OIG, “NASA’s Management of the Human Landing System Contracts,” IG-26-004.** [NASA report](https://oig.nasa.gov/wp-content/uploads/2026/03/final-report-ig-26-004-nasas-management-of-the-human-landing-system-contracts.pdf). Locators: pp. 11–15.
- **[P8] Tesla, Inc., Form 10-Q for September 30, 2026.** [SEC filing](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm). Locator: Item 5, p. 41.
- **[P9] Congressional Budget Office, “The Budget and Economic Outlook: 2026 to 2036.”** [CBO report](https://www.cbo.gov/publication/62105). Locators: Appendix D, Table D-1; economic outlook. Terminal-growth derivation: `47,147 / 45,431 − 1 = 3.7771566%`, rounded to 3.8%.

## Common mechanics and assumptions

PowerShell’s decimal test returned `1.2 + 3.4 = 4.6`. Every schedule and present value was then calculated with `[decimal]` arithmetic and repeated discount-factor multiplication.

`Revenue = Space + Connectivity + SI`

`Operating income = Σ(segment revenue × segment margin after SBC)`

`Common NI = operating income − $2.28036B interest − cash tax`

`Owner cash = common NI + D&A − capex − Δworking capital − other reinvestment`

`Segment contribution = segment operating income after SBC + allocated D&A − allocated capex − allocated ΔWC − allocated other reinvestment`

Working capital follows segment revenue. Spectrum and O1 transaction outlays are assigned to Space-plus-Connectivity. These allocations are judgments because P1 discloses no segment working capital, interest, cash tax, or common-income bridge.

For going concerns:

`TV10 = owner cash11 / (r − g)`

`Equity = PV(P1–P10 owner cash) + PV(TV10) + excess assets`

Existing debt is counted through after-interest common NI and is not subtracted again.

| Assumption | Value | Outcomes | Evidence/status |
|---|---|---|---|
| Discount rate | `r = 9.18%` | All | Research-stage Treasury + ERP; unchanged |
| Terminal growth | `g = 3.8%` | O1–O5 | Derived from P9 |
| Shares | 14.114063709B, constant | All | Research-stage diluted-count derivation |
| Excess assets | $67.092B at valuation date | All | $77.378B Sep. 30 less $10.286B stub burn |
| Operating cash | $15B minimum | O1–O5 | Judgment from historical scale |
| Existing debt | $38.006B; normalized 6% interest | Pre-distress | Debt sourced from P1; rate judgment |
| Tax | 5%, 10%, 15%, 18%, then 21% | O1–O5 | Judgment reflecting NOL/allowance evidence |
| Space driver | launch-equivalents × price + development revenue | All | P1–P3 plus forecast judgment |
| Connectivity | subscribers × ARPU × 12 + enterprise revenue | All | P2–P3 plus forecast judgment |
| SI | GW × external share × annual $B/GW + software | All | P2–P4 plus forecast judgment |
| SBC | 10% of P1 revenue, fading to 2.5–3% | All | Expense embedded in margins; never added back |
| D&A | 20% of average assets in compute paths; 18% otherwise | All | P1 asset history plus judgment |
| Other reinvestment | $1.2B P1 + $18B P2; O1 adds $3B cost | All | Spectrum evidence plus judgment |
| O1 | Neutral exchange in P2 | O1 | Judgment forced by missing terms |
| O6 recovery | Zero common recovery | O6 | Judgment; no filed waterfall |
| Terminal RONIC | O1/O3 9.18%; O2 10.50%; O4 12%; O5 8.60% | O1–O5 | Only O2/O4 retain moat-supported excess returns |

## Valuation-date stub and period 1

The September 30 balance sheet is rolled through October 29; this elapsed stub is not future cash.

| Stub line | Reproduction | Result |
|---|---:|---:|
| Revenue | `23.5 × 29 / 92` | 7.408 |
| Net income | `(7.408 × 5%) − (2.28036 × 29 / 365)` | 0.189 |
| D&A | `3.644 × 29 / 92` | 1.149 |
| Capex | `37.5 × 29 / 92` | 11.821 |
| ΔWC / other | `7.408 × −4%`; other 0.100 | (0.296) / 0.100 |
| Owner cash | `0.189 + 1.149 − 11.821 − (−0.296) − 0.100` | **(10.286)** |
| Excess assets | `77.378 − 10.286` | **67.092** |
| Opening fixed / other assets / NWC | Rolled from P1 | 107.549 / 0.100 / (25.952) |

| Outcome | Rest Q4 revenue | Q1 | Q2 | Q3 | 29-day Q4 | P1 revenue | Rest Q4 capex | Q1 | Q2 | Q3 | 29-day Q4 | P1 capex |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1/O3 | 16.092 | 35.000 | 42.000 | 48.000 | 28.210 | 169.302 | 25.679 | 45.000 | 45.000 | 30.000 | 9.321 | 155.000 |
| O6 | 16.092 | 35.000 | 42.000 | 48.000 | 28.210 | 169.302 | 25.679 | 50.000 | 50.000 | 35.000 | 9.321 | 170.000 |
| O2 | 16.092 | 35.000 | 43.000 | 50.000 | 27.264 | 171.356 | 25.679 | 50.000 | 50.000 | 35.000 | 9.321 | 170.000 |
| O4 | 16.092 | 35.000 | 34.000 | 38.000 | 20.460 | 143.552 | 25.679 | 30.000 | 25.000 | 22.000 | 7.321 | 110.000 |
| O5 | 16.092 | 35.000 | 33.000 | 37.000 | 21.460 | 142.552 | 25.679 | 25.000 | 20.000 | 18.000 | 6.321 | 95.000 |

The ex-one-off Q3 margin retains SBC but removes $8M acquisition and $3M restructuring cost: `(2.791 + .008 + .003) / 14.575 = 19.22%`.

| Line | O1 | O2 | O3 | O4 | O5 | O6 | Guidance | Q3 annualized | Target/contract evidence |
|---|---:|---:|---:|---:|---:|---:|---|---:|---|
| Revenue | 169.302 | 171.356 | 169.302 | 143.552 | 142.552 | 169.302 | Q1 2027 $33–37B | 58.300 | $100B annualized Dec. 2026; 13GW end-2027 |
| Operating margin | 14.82% | 15.08% | 14.82% | 1.16% | 0.44% | 10.61% | None | 19.22% | None |
| Capex | 155.000 | 170.000 | 155.000 | 110.000 | 95.000 | 170.000 | Q4 $35–40B | 78.372 | Approx. $40B contemplated GPU lease |
| D&A | 37.010 | 38.510 | 37.010 | 29.259 | 27.909 | 38.510 | None | 14.576 | None |
| Cash tax | 1.140 | 1.178 | 1.140 | 0 | 0 | 0.784 | None | Not disclosed ex-one-off | None |

Revenue exceeds the Q3 rate and Q1 annualized midpoint because P1 contains nine later months during the modeled ramp toward 13GW. D&A rises with $95–170B of P1 capex. O4/O5 capex falls as SI is curtailed; O1–O3/O6 retain GPU and constellation investment.

## O1 — Combination Deal (12%)

Driver notation: Space = launch-equivalents / price / development; Connectivity = subscribers / ARPU / enterprise; SI = GW / external share / price / software.

| P/end | Space drivers | Connectivity drivers | SI drivers | Space | Conn. | SI |
|---|---|---|---|---:|---:|---:|
| 1/2027-10-29 | 50/.095/3.0 | 18/72/16 | 6/50%/40/10 | 7.750 | 31.552 | 130.000 |
| 2/2028-10-29 | 50/.097/3.1 | 24/70/22 | 12/50%/35/25 | 7.950 | 42.160 | 235.000 |
| 3/2029-10-29 | 50/.099/3.2 | 29/68/28 | 18/50%/30/45 | 8.150 | 51.664 | 315.000 |
| 4/2030-10-29 | 48/.101/3.3 | 33/66/34 | 23/48%/27/65 | 8.148 | 60.136 | 363.080 |
| 5/2031-10-29 | 48/.103/3.4 | 37/64/40 | 27/47%/25/85 | 8.344 | 68.416 | 402.250 |
| 6/2032-10-29 | 48/.105/3.5 | 41/62/46 | 30/46%/23/105 | 8.540 | 76.504 | 422.400 |
| 7/2033-10-29 | 48/.107/3.6 | 45/60/52 | 32/45%/21/125 | 8.736 | 84.400 | 427.400 |
| 8/2034-10-29 | 48/.109/3.7 | 49/59/58 | 34/44%/20/145 | 8.932 | 92.692 | 444.200 |
| 9/2035-10-29 | 48/.111/3.8 | 53/58/64 | 35/43%/19/165 | 9.128 | 100.888 | 450.950 |
| 10/2036-10-29 | 48/.113/3.9 | 57/57/70 | 36/42%/18/185 | 9.324 | 108.988 | 457.160 |

| P | Revenue | Operating income/margin | SBC | Interest | Tax | NI | D&A | Capex | ΔWC | Other | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 169.302 | 25.089/14.82% | 16.930 | 2.280 | 1.140 | 21.669 | 37.010 | 155.000 | (6.772) | 1.200 | **(90.750)** |
| 2 | 285.110 | 58.632/20.56% | 19.958 | 2.280 | 5.635 | 50.716 | 62.608 | 175.000 | (8.553) | 21.000 | **(74.123)** |
| 3 | 374.814 | 95.614/25.51% | 18.741 | 2.280 | 14.000 | 79.333 | 78.586 | 110.000 | (7.496) | 0 | 55.416 |
| 4 | 431.364 | 124.708/28.91% | 17.255 | 2.280 | 22.037 | 100.391 | 81.869 | 80.000 | (4.314) | 0 | 106.573 |
| 5 | 479.010 | 146.506/30.59% | 16.765 | 2.280 | 30.287 | 113.938 | 84.995 | 115.000 | 0 | 0 | 83.934 |
| 6 | 507.444 | 155.026/30.55% | 15.223 | 2.280 | 32.077 | 120.669 | 91.996 | 125.000 | 1.015 | 0 | 86.651 |
| 7 | 520.536 | 154.505/29.68% | 14.575 | 2.280 | 31.967 | 120.257 | 99.097 | 130.000 | 2.082 | 0 | 87.272 |
| 8 | 545.824 | 157.086/28.78% | 14.191 | 2.280 | 32.509 | 122.297 | 105.778 | 135.000 | 3.275 | 0 | 89.799 |
| 9 | 560.966 | 156.424/27.88% | 14.024 | 2.280 | 32.370 | 121.773 | 112.122 | 140.000 | 4.488 | 0 | 89.407 |
| 10 | 575.472 | 155.294/26.99% | 14.387 | 2.280 | 32.133 | 120.881 | 120.223 | 165.252 | 5.755 | 0 | 70.097 |

P1 bridge: `21.669 + 37.010 − 155 − (−6.772) − 1.200 = (90.750)`.

| P | Fixed/intangible | Other assets | NWC | Invested capital | Owner funding |
|---:|---:|---:|---:|---:|---:|
| 1 | 225.539 | 1.300 | (32.724) | 257.538 | 90.750 |
| 2 | 337.931 | 19.300 | (41.278) | 379.377 | 173.203 |
| 3 | 369.345 | 19.300 | (48.774) | 403.294 | 133.687 |
| 4 | 367.476 | 19.300 | (53.088) | 397.111 | 39.387 |
| 5 | 397.481 | 19.300 | (53.088) | 427.116 | 0 |
| 6 | 430.485 | 19.300 | (52.073) | 461.135 | 0 |
| 7 | 461.388 | 19.300 | (49.991) | 494.120 | 0 |
| 8 | 490.610 | 19.300 | (46.716) | 526.618 | 0 |
| 9 | 518.488 | 19.300 | (42.228) | 558.983 | 0 |
| 10 | 563.517 | 19.300 | (36.473) | 609.767 | 0 |

| P | Combination | Distress | SI contribution/cumulative | S+C contribution/cumulative | Pass |
|---:|---:|---:|---:|---:|---|
| 1 | 0 | 0 | (88.4)/(88.4) | 1.1/1.1 | No event |
| 2 | **1** | 0 | (52.4)/(140.8) | (13.8)/(12.7) | **O1 fixed** |
| 3 | 1 | 0 | 51.9/(88.9) | 19.8/7.1 | O1 fixed |
| 4 | 1 | 0 | 105.2/16.3 | 25.7/32.8 | O1 fixed |
| 5 | 1 | 0 | 96.7/112.9 | 19.8/52.6 | O1 fixed |
| 6 | 1 | 0 | 102.0/214.9 | 19.0/71.7 | O1 fixed |
| 7 | 1 | 0 | 100.7/315.6 | 20.8/92.4 | O1 fixed |
| 8 | 1 | 0 | 102.2/417.8 | 22.4/114.8 | O1 fixed |
| 9 | 1 | 0 | 100.3/518.2 | 23.7/138.6 | O1 fixed |
| 10 | 1 | 0 | 85.2/603.3 | 19.3/157.9 | O1 fixed |

P10 revenue is 575.472, growth 2.59%, margin 26.99%, D&A 120.223, capex 165.252, ΔWC 5.755, and reinvestment 50.784. Reinvestment/NOPAT is 41.39%; RONIC is 9.18%. P11 owner cash is 72.829 and TV is 1,353.705.

`PV explicit 238.895 + PV terminal 562.461 + excess 67.092 = equity 868.448`

**Value: $61.53/share.** Rate sensitivity: $76.79/$61.53/$51.02. P6-ratio sensitivity: $78.87.

## O2 — Dual Engines (20%)

| P/end | Space drivers | Connectivity drivers | SI drivers | Space | Conn. | SI |
|---|---|---|---|---:|---:|---:|
| 1/2027-10-29 | 52/.095/3.0 | 19/72/17 | 6/50%/40/10 | 7.940 | 33.416 | 130.000 |
| 2/2028-10-29 | 60/.097/3.4 | 28/71/30 | 13/50%/35/25 | 9.220 | 53.856 | 252.500 |
| 3/2029-10-29 | 75/.100/3.9 | 38/70/48 | 20/50%/31/50 | 11.400 | 79.920 | 360.000 |
| 4/2030-10-29 | 95/.103/4.5 | 50/69/70 | 27/49%/28/80 | 14.285 | 111.400 | 450.440 |
| 5/2031-10-29 | 120/.106/5.1 | 63/68/95 | 33/48%/25/110 | 17.820 | 146.408 | 506.000 |
| 6/2032-10-29 | 150/.109/5.8 | 76/67/120 | 38/46%/23/140 | 22.150 | 181.104 | 542.040 |
| 7/2033-10-29 | 175/.112/6.4 | 88/66/145 | 42/44%/21/165 | 26.000 | 214.696 | 553.080 |
| 8/2034-10-29 | 195/.115/7.0 | 99/64/165 | 45/42%/20/185 | 29.425 | 241.032 | 563.000 |
| 9/2035-10-29 | 210/.118/7.5 | 109/61/180 | 47/41%/19/200 | 32.280 | 259.788 | 566.130 |
| 10/2036-10-29 | 220/.120/8.0 | 118/60/190 | 49/40%/18/212 | 34.400 | 274.960 | 564.800 |

| P | Revenue | Operating income/margin | SBC | Interest | Tax | NI | D&A | Capex | ΔWC | Other | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 171.356 | 25.844/15.08% | 17.136 | 2.280 | 1.178 | 22.385 | 38.510 | 170.000 | (6.854) | 1.200 | **(103.451)** |
| 2 | 315.576 | 67.148/21.28% | 22.090 | 2.280 | 6.487 | 58.380 | 67.808 | 200.000 | (9.467) | 18.000 | **(82.344)** |
| 3 | 451.320 | 118.597/26.28% | 22.566 | 2.280 | 17.448 | 98.869 | 87.746 | 135.000 | (9.026) | 0 | 60.642 |
| 4 | 576.125 | 171.397/29.75% | 23.045 | 2.280 | 30.441 | 138.676 | 93.697 | 100.000 | (5.761) | 0 | 138.134 |
| 5 | 670.228 | 211.038/31.49% | 23.458 | 2.280 | 43.839 | 164.918 | 94.958 | 100.000 | 0 | 0 | 159.876 |
| 6 | 745.294 | 240.839/32.31% | 22.359 | 2.280 | 50.097 | 188.461 | 97.966 | 120.000 | 1.491 | 0 | 164.937 |
| 7 | 793.776 | 256.612/32.33% | 22.226 | 2.280 | 53.410 | 200.922 | 103.373 | 130.000 | 3.175 | 0 | 171.120 |
| 8 | 833.457 | 262.734/31.52% | 21.670 | 2.280 | 54.695 | 205.758 | 109.698 | 140.000 | 5.001 | 0 | 170.456 |
| 9 | 858.198 | 263.174/30.67% | 21.455 | 2.280 | 54.788 | 206.106 | 116.759 | 150.000 | 6.866 | 0 | 165.999 |
| 10 | 874.160 | 260.230/29.77% | 21.854 | 2.280 | 54.170 | 203.781 | 127.748 | 193.407 | 8.742 | 0 | 129.379 |

P1 bridge: `22.385 + 38.510 − 170 − (−6.854) − 1.200 = (103.451)`.

| P | Fixed/intangible | Other assets | NWC | Invested capital | Owner funding |
|---:|---:|---:|---:|---:|---:|
| 1 | 239.039 | 1.300 | (32.807) | 270.956 | 103.451 |
| 2 | 371.231 | 19.300 | (42.274) | 411.681 | 195.292 |
| 3 | 418.485 | 19.300 | (51.300) | 449.908 | 152.578 |
| 4 | 424.788 | 19.300 | (57.061) | 450.450 | 28.450 |
| 5 | 429.830 | 19.300 | (57.061) | 455.492 | 0 |
| 6 | 451.864 | 19.300 | (55.571) | 479.016 | 0 |
| 7 | 478.491 | 19.300 | (52.396) | 508.819 | 0 |
| 8 | 508.793 | 19.300 | (47.395) | 544.121 | 0 |
| 9 | 542.035 | 19.300 | (40.529) | 584.228 | 0 |
| 10 | 607.694 | 19.300 | (31.788) | 658.629 | 0 |

| P | Renew | SI contribution/cumulative | Customer B | Owner cash | C | Reuse/payload | S+C contribution/cumulative | O |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | (91.6)/(91.6) | 60% | (103.5) | — | 0/0 | (8.4)/(8.4) | — |
| 2 | 0 | (49.5)/(141.1) | 50% | (82.3) | — | 0/0 | (24.1)/(32.4) | — |
| 3 | 0 | 60.5/(80.6) | 40% | 60.6 | — | 0/0 | 19.8/(12.6) | — |
| 4 | 1 | 129.3/48.7 | 32% | 138.1 | — | 1/1 | 41.5/28.9 | — |
| 5 | 1 | 153.5/202.3 | 25% | 159.9 | **1** | 1/1 | 52.5/81.4 | — |
| 6 | 1 | 158.1/360.4 | 22% | 164.9 | 1 | 1/1 | 59.2/140.6 | **1** |
| 7 | 1 | 156.4/516.7 | 20% | 171.1 | 1 | 1/1 | 70.4/211.0 | 1 |
| 8 | 1 | 148.9/665.6 | 18% | 170.5 | 1 | 1/1 | 78.6/289.6 | 1 |
| 9 | 1 | 139.4/805.0 | 16% | 166.0 | 1 | 1/1 | 83.7/373.3 | 1 |
| 10 | 1 | 115.8/920.8 | 15% | 129.4 | 1 | 1/1 | 70.0/443.3 | 1 |

P10 revenue is 874.160, growth 1.86%, margin 29.77%, D&A 127.748, capex 193.407, ΔWC 8.742, and reinvestment 74.401. Reinvestment/NOPAT is 36.19%; RONIC is 10.50%, supported only by structural orbital moats.

`PV explicit 486.428 + PV terminal 1,037.697 + excess 67.092 = equity 1,591.217`

**Value: $112.74/share.** Rate sensitivity: $140.88/$112.74/$93.36. P6-ratio sensitivity: $152.62.

## O3 — Compute Pivot (29%)

O3 uses O1’s driver schedule. Its P2 other reinvestment is $18B rather than $21B.

| P | Revenue | Operating income/margin | SBC | Interest | Tax | NI | D&A | Capex | ΔWC | Other | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 169.302 | 25.089/14.82% | 16.930 | 2.280 | 1.140 | 21.669 | 37.010 | 155.000 | (6.772) | 1.200 | **(90.750)** |
| 2 | 285.110 | 58.632/20.56% | 19.958 | 2.280 | 5.635 | 50.716 | 62.608 | 175.000 | (8.553) | 18.000 | **(71.123)** |
| 3 | 374.814 | 95.614/25.51% | 18.741 | 2.280 | 14.000 | 79.333 | 78.586 | 110.000 | (7.496) | 0 | 55.416 |
| 4 | 431.364 | 124.708/28.91% | 17.255 | 2.280 | 22.037 | 100.391 | 81.869 | 80.000 | (4.314) | 0 | 106.573 |
| 5 | 479.010 | 146.506/30.59% | 16.765 | 2.280 | 30.287 | 113.938 | 84.995 | 115.000 | 0 | 0 | 83.934 |
| 6 | 507.444 | 155.026/30.55% | 15.223 | 2.280 | 32.077 | 120.669 | 91.996 | 125.000 | 1.015 | 0 | 86.651 |
| 7 | 520.536 | 154.505/29.68% | 14.575 | 2.280 | 31.967 | 120.257 | 99.097 | 130.000 | 2.082 | 0 | 87.272 |
| 8 | 545.824 | 157.086/28.78% | 14.191 | 2.280 | 32.509 | 122.297 | 105.778 | 135.000 | 3.275 | 0 | 89.799 |
| 9 | 560.966 | 156.424/27.88% | 14.024 | 2.280 | 32.370 | 121.773 | 112.122 | 140.000 | 4.488 | 0 | 89.407 |
| 10 | 575.472 | 155.294/26.99% | 14.387 | 2.280 | 32.133 | 120.881 | 120.223 | 165.252 | 5.755 | 0 | 70.097 |

| P | Fixed/intangible | Other assets | NWC | Invested capital | Owner funding |
|---:|---:|---:|---:|---:|---:|
| 1 | 225.539 | 1.300 | (32.724) | 257.538 | 90.750 |
| 2 | 337.931 | 19.300 | (41.278) | 379.377 | 170.203 |
| 3 | 369.345 | 19.300 | (48.774) | 403.294 | 130.412 |
| 4 | 367.476 | 19.300 | (53.088) | 397.111 | 35.810 |
| 5 | 397.481 | 19.300 | (53.088) | 427.116 | 0 |
| 6 | 430.485 | 19.300 | (52.073) | 461.135 | 0 |
| 7 | 461.388 | 19.300 | (49.991) | 494.120 | 0 |
| 8 | 490.610 | 19.300 | (46.716) | 526.618 | 0 |
| 9 | 518.488 | 19.300 | (42.228) | 558.983 | 0 |
| 10 | 563.517 | 19.300 | (36.473) | 609.767 | 0 |

| P | Renew | SI contribution/cumulative | Customer B | Owner cash | C | Reuse/payload | S+C contribution/cumulative | O |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | (88.4)/(88.4) | 60% | (90.7) | — | 0/0 | 1.1/1.1 | — |
| 2 | 0 | (52.4)/(140.8) | 50% | (71.1) | — | 0/0 | (10.8)/(9.7) | — |
| 3 | 0 | 51.9/(88.9) | 40% | 55.4 | — | 0/0 | 19.8/10.1 | — |
| 4 | 1 | 105.2/16.3 | 32% | 106.6 | — | 0/0 | 25.7/35.8 | — |
| 5 | 1 | 96.7/112.9 | 25% | 83.9 | **1** | 0/0 | 19.8/55.6 | — |
| 6 | 1 | 102.0/214.9 | 22% | 86.7 | 1 | 0/0 | 19.0/74.7 | **0** |
| 7 | 1 | 100.7/315.6 | 20% | 87.3 | 1 | 0/0 | 20.8/95.4 | 0 |
| 8 | 1 | 102.2/417.8 | 18% | 89.8 | 1 | 0/0 | 22.4/117.8 | 0 |
| 9 | 1 | 100.3/518.2 | 16% | 89.4 | 1 | 0/0 | 23.7/141.6 | 0 |
| 10 | 1 | 85.2/603.3 | 15% | 70.1 | 1 | 0/0 | 19.3/160.9 | 0 |

The S+C cash tests pass, but routine two-stage reuse and Starship operational-payload tests remain zero. Thus O3 does not overlap O4.

**Value: $61.71/share.** Rate sensitivity: $76.97/$61.71/$51.19. P6-ratio sensitivity: $79.04.

## O4 — Orbital Network (14%)

| P/end | Space drivers | Connectivity drivers | SI drivers | Space | Conn. | SI |
|---|---|---|---|---:|---:|---:|
| 1/2027-10-29 | 50/.095/3.0 | 18/72/16 | 5.5/50%/35/8 | 7.750 | 31.552 | 104.250 |
| 2/2028-10-29 | 58/.097/3.2 | 26/71/27 | 4/35%/25/10 | 8.826 | 49.152 | 45.000 |
| 3/2029-10-29 | 70/.100/3.5 | 36/70/43 | 2/20%/18/12 | 10.500 | 73.240 | 19.200 |
| 4/2030-10-29 | 85/.103/3.8 | 48/69/62 | 1/10%/15/14 | 12.555 | 101.744 | 15.500 |
| 5/2031-10-29 | 105/.106/4.2 | 60/68/82 | 1/10%/15/16 | 15.330 | 130.960 | 17.500 |
| 6/2032-10-29 | 125/.109/4.6 | 72/67/104 | 1/10%/15/18 | 18.225 | 161.888 | 19.500 |
| 7/2033-10-29 | 145/.111/5.0 | 83/66/127 | 1/10%/15/20 | 21.095 | 192.736 | 21.500 |
| 8/2034-10-29 | 160/.112/5.4 | 93/65/145 | 1/10%/15/22 | 23.320 | 217.540 | 23.500 |
| 9/2035-10-29 | 170/.113/6.0 | 102/64/160 | 1/10%/15/24 | 25.210 | 238.336 | 25.500 |
| 10/2036-10-29 | 178/.115/6.5 | 108/63/166 | 1/10%/15/25 | 26.970 | 247.648 | 26.500 |

| P | Revenue | Operating income/margin | SBC | Interest | Tax | NI | D&A | Capex | ΔWC | Other | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 143.552 | 1.664/1.16% | 14.355 | 2.280 | 0 | (0.616) | 29.259 | 110.000 | (5.742) | 1.200 | **(76.815)** |
| 2 | 102.978 | 10.761/10.45% | 8.238 | 2.280 | 0.848 | 7.633 | 39.742 | 65.000 | (2.060) | 18.000 | **(33.565)** |
| 3 | 102.940 | 24.913/24.20% | 6.176 | 2.280 | 3.395 | 19.238 | 45.639 | 80.000 | 0 | 0 | **(15.123)** |
| 4 | 129.799 | 38.602/29.74% | 6.490 | 2.280 | 6.538 | 29.784 | 48.674 | 45.000 | 0.260 | 0 | 33.198 |
| 5 | 163.790 | 51.624/31.52% | 6.552 | 2.280 | 10.362 | 38.981 | 47.742 | 42.000 | 0.655 | 0 | 44.069 |
| 6 | 199.613 | 65.162/32.64% | 6.986 | 2.280 | 13.205 | 49.677 | 48.059 | 57.000 | 1.198 | 0 | 39.538 |
| 7 | 235.331 | 77.450/32.91% | 7.060 | 2.280 | 15.786 | 59.384 | 50.388 | 65.000 | 1.883 | 0 | 42.890 |
| 8 | 264.360 | 86.258/32.63% | 7.931 | 2.280 | 17.635 | 66.342 | 53.468 | 70.000 | 2.644 | 0 | 47.167 |
| 9 | 289.046 | 92.774/32.10% | 8.671 | 2.280 | 19.004 | 71.490 | 56.894 | 75.000 | 2.890 | 0 | 50.494 |
| 10 | 301.118 | 94.662/31.44% | 9.034 | 2.280 | 19.400 | 72.982 | 60.729 | 81.399 | 3.011 | 0 | 49.300 |

| P | Fixed/intangible | Other assets | NWC | Invested capital | Owner funding |
|---:|---:|---:|---:|---:|---:|
| 1 | 188.290 | 1.300 | (31.694) | 221.319 | 76.815 |
| 2 | 213.548 | 19.300 | (33.754) | 262.517 | 117.432 |
| 3 | 247.909 | 19.300 | (33.754) | 296.878 | 143.336 |
| 4 | 244.236 | 19.300 | (33.494) | 293.464 | 123.296 |
| 5 | 238.493 | 19.300 | (32.839) | 288.377 | 90.546 |
| 6 | 247.434 | 19.300 | (31.642) | 298.516 | 59.320 |
| 7 | 262.046 | 19.300 | (29.759) | 315.010 | 21.876 |
| 8 | 278.578 | 19.300 | (27.115) | 334.186 | 0 |
| 9 | 296.684 | 19.300 | (24.225) | 355.182 | 0 |
| 10 | 317.354 | 19.300 | (21.214) | 378.863 | 0 |

| P | Renew | SI contribution/cumulative | Customer B | Owner cash | C | Reuse/payload | S+C contribution/cumulative | O |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | (68.9)/(68.9) | 68% | (76.8) | — | 0/0 | (5.7)/(5.7) | — |
| 2 | 0 | (9.0)/(77.9) | 72% | (33.6) | — | 0/0 | (21.4)/(27.1) | — |
| 3 | 0 | 1.5/(76.4) | 75% | (15.1) | — | 0/0 | (10.9)/(38.0) | — |
| 4 | 0 | 7.9/(68.5) | 78% | 33.2 | — | 1/1 | 34.1/(3.9) | — |
| 5 | 0 | 6.6/(61.9) | 80% | 44.1 | **0** | 1/1 | 50.1/46.2 | — |
| 6 | 0 | 4.8/(57.1) | 82% | 39.5 | 0 | 1/1 | 50.2/96.5 | **1** |
| 7 | 0 | 4.0/(53.1) | 84% | 42.9 | 0 | 1/1 | 57.0/153.4 | 1 |
| 8 | 0 | 3.8/(49.3) | 85% | 47.2 | 0 | 1/1 | 63.3/216.7 | 1 |
| 9 | 0 | 3.5/(45.9) | 85% | 50.5 | 0 | 1/1 | 68.3/285.0 | 1 |
| 10 | 0 | 3.5/(42.3) | 85% | 49.3 | 0 | 1/1 | 67.5/352.5 | 1 |

Positive P4/P5 SI contribution does not establish Compute: renewal is absent, Customer B remains a majority, and cumulative P1–P5 SI contribution is $(61.9)B.

P10 reinvestment is 23.681, or 31.67% of NOPAT; terminal RONIC is 12%, supported by structural orbital moats.

**Value: $36.68/share.** Rate sensitivity: $47.07/$36.68/$29.62. P6-ratio sensitivity: $43.97.

## O5 — Core Retrenchment (20%)

| P/end | Space drivers | Connectivity drivers | SI drivers | Space | Conn. | SI |
|---|---|---|---|---:|---:|---:|
| 1/2027-10-29 | 50/.095/3.0 | 18/72/15 | 5.5/50%/35/8 | 7.750 | 30.552 | 104.250 |
| 2/2028-10-29 | 48/.097/2.9 | 22/68/18 | 3/35%/25/8 | 7.556 | 35.952 | 34.250 |
| 3/2029-10-29 | 45/.099/2.8 | 25/64/20 | 1.5/20%/18/9 | 7.255 | 39.200 | 14.400 |
| 4/2030-10-29 | 43/.101/2.7 | 27/61/22 | .8/15%/15/10 | 7.043 | 41.764 | 11.800 |
| 5/2031-10-29 | 42/.103/2.6 | 29/59/24 | .7/15%/14/11 | 6.926 | 44.532 | 12.470 |
| 6/2032-10-29 | 42/.105/2.5 | 31/57/26 | .6/15%/13/12 | 6.910 | 47.204 | 13.170 |
| 7/2033-10-29 | 42/.106/2.5 | 33/56/28 | .5/10%/12/14 | 6.952 | 50.176 | 14.600 |
| 8/2034-10-29 | 42/.107/2.5 | 35/55/30 | .5/10%/12/16 | 6.994 | 53.100 | 16.600 |
| 9/2035-10-29 | 42/.108/2.5 | 37/54/32 | .5/10%/12/18 | 7.036 | 55.976 | 18.600 |
| 10/2036-10-29 | 42/.110/2.5 | 39/53/33 | .5/10%/11/19 | 7.120 | 57.804 | 19.550 |

| P | Revenue | Operating income/margin | SBC | Interest | Tax | NI | D&A | Capex | ΔWC | Other | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 142.552 | 0.633/0.44% | 14.255 | 2.280 | 0 | (1.647) | 27.909 | 95.000 | (4.277) | 1.200 | **(65.662)** |
| 2 | 77.758 | 2.253/2.90% | 6.221 | 2.280 | 0 | (0.027) | 34.585 | 35.000 | 1.555 | 18.000 | **(19.997)** |
| 3 | 60.855 | 7.481/12.29% | 3.651 | 2.280 | 0.780 | 4.421 | 35.560 | 45.000 | 1.826 | 0 | **(6.845)** |
| 4 | 60.607 | 10.373/17.12% | 3.030 | 2.280 | 1.457 | 6.636 | 36.629 | 38.000 | 1.212 | 0 | 4.053 |
| 5 | 63.928 | 12.093/18.92% | 2.557 | 2.280 | 2.061 | 7.752 | 36.966 | 39.000 | 0.639 | 0 | 5.078 |
| 6 | 67.284 | 13.915/20.68% | 2.355 | 2.280 | 2.443 | 9.191 | 37.512 | 41.000 | 0.673 | 0 | 5.030 |
| 7 | 71.728 | 15.848/22.09% | 2.152 | 2.280 | 2.849 | 10.718 | 38.320 | 43.000 | 0.717 | 0 | 5.321 |
| 8 | 76.694 | 17.151/22.36% | 2.301 | 2.280 | 3.123 | 11.748 | 39.342 | 45.000 | 0.767 | 0 | 5.323 |
| 9 | 81.612 | 18.281/22.40% | 2.448 | 2.280 | 3.360 | 12.640 | 40.451 | 46.000 | 0.816 | 0 | 6.275 |
| 10 | 84.474 | 19.439/23.01% | 2.534 | 2.280 | 3.603 | 13.555 | 41.587 | 47.528 | 0.845 | 0 | 6.770 |

| P | Fixed/intangible | Other assets | NWC | Invested capital | Owner funding |
|---:|---:|---:|---:|---:|---:|
| 1 | 174.640 | 1.300 | (30.229) | 209.134 | 65.662 |
| 2 | 175.055 | 19.300 | (28.674) | 229.104 | 91.686 |
| 3 | 184.495 | 19.300 | (26.848) | 240.370 | 106.948 |
| 4 | 185.866 | 19.300 | (25.636) | 242.953 | 112.713 |
| 5 | 187.900 | 19.300 | (24.997) | 245.626 | 117.981 |
| 6 | 191.388 | 19.300 | (24.324) | 249.787 | 123.782 |
| 7 | 196.068 | 19.300 | (23.607) | 255.185 | 129.824 |
| 8 | 201.726 | 19.300 | (22.840) | 261.609 | 136.419 |
| 9 | 207.275 | 19.300 | (22.023) | 267.975 | 142.667 |
| 10 | 213.216 | 19.300 | (21.179) | 274.760 | 148.994 |

| P | Renew | SI contribution/cumulative | Customer B | Owner cash | C | Reuse/payload | S+C contribution/cumulative | O |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | (64.3)/(64.3) | 68% | (65.7) | — | 0/0 | 0.9/0.9 | — |
| 2 | 0 | (4.1)/(68.5) | 72% | (20.0) | — | 0/0 | (13.6)/(12.6) | — |
| 3 | 0 | (1.8)/(70.3) | 75% | (6.8) | — | 0/0 | (2.0)/(14.6) | — |
| 4 | 0 | (0.2)/(70.4) | 78% | 4.1 | — | 0/0 | 8.0/(6.6) | — |
| 5 | 0 | (0.1)/(70.5) | 80% | 5.1 | **0** | 0/0 | 9.5/2.9 | — |
| 6 | 0 | 0.7/(69.8) | 82% | 5.0 | 0 | 0/0 | 9.0/11.9 | **0** |
| 7 | 0 | 1.3/(68.5) | 84% | 5.3 | 0 | 0/0 | 9.2/21.0 | 0 |
| 8 | 0 | 1.7/(66.8) | 85% | 5.3 | 0 | 0/0 | 9.0/30.0 | 0 |
| 9 | 0 | 2.0/(64.8) | 85% | 6.3 | 0 | 0/0 | 9.9/40.0 | 0 |
| 10 | 0 | 2.1/(62.7) | 85% | 6.8 | 0 | 0/0 | 10.6/50.6 | 0 |

The S+C cash tests pass by P6, but routine reuse and operational payload tests remain zero. Compute fails renewal, concentration, and cumulative-contribution tests.

Terminal reinvestment is 6.786, or 44.19% of NOPAT; terminal RONIC is 8.60%, below `r`.

**Value: $4.25/share.** Rate sensitivity: $5.62/$4.25/$3.34. P6-ratio sensitivity: $4.25.

## O6 — Capital Spiral (5%)

| P/end | Space drivers | Connectivity drivers | SI drivers | Space | Conn. | SI |
|---|---|---|---|---:|---:|---:|
| 1/2027-10-29 | 50/.095/3.0 | 18/72/16 | 6/50%/40/10 | 7.750 | 31.552 | 130.000 |
| 2/2028-10-29 | 45/.095/2.5 | 21/65/17 | 8/45%/30/12 | 6.775 | 33.380 | 120.000 |
| 3/2029-10-29 | 35/.090/2.0 | 20/55/14 | 5/30%/20/10 | 5.150 | 27.200 | 40.000 |
| 4–10 | 0 | 0 | 0 | 0 | 0 | 0 |

| P | Revenue | Operating income/margin | SBC | Interest | Tax | NI | D&A | Capex | ΔWC | Other | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 169.302 | 17.958/10.61% | 16.930 | 2.280 | 0.784 | 14.894 | 38.510 | 170.000 | (6.772) | 1.200 | **(111.024)** |
| 2 | 160.155 | 4.328/2.70% | 12.812 | 2.280 | 0.205 | 1.843 | 61.808 | 140.000 | 4.805 | 18.000 | **(99.154)** |
| 3 | 72.350 | (4.745)/(6.56)% | 4.341 | 2.280 | 0 | (7.025) | 71.446 | 80.000 | 3.618 | 0 | **(19.197)** |
| 4–10 | 0 | 0/0% | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

| P | Fixed/intangible | Other assets | NWC | Invested capital | Owner funding |
|---:|---:|---:|---:|---:|---:|
| 1 | 239.039 | 1.300 | (32.724) | 271.038 | 111.024 |
| 2 | 317.231 | 19.300 | (27.920) | 372.035 | 220.370 |
| 3 | 325.785 | 19.300 | (24.302) | 384.206 | 259.797 |
| 4–10 | 0 | 0 | 0 | 0 | 259.797 |

| P | Combination | Distress | SI contribution/cumulative | S+C contribution/cumulative | Pass |
|---:|---:|---:|---:|---:|---|
| 1 | 0 | 0 | (106.6)/(106.6) | (1.3)/(1.3) | No event |
| 2 | 0 | 0 | (82.2)/(188.9) | (14.4)/(15.8) | No event |
| 3 | 0 | **1** | (22.4)/(211.3) | 5.5/(10.3) | **O6 fixed** |
| 4–10 | 0 | 1 | 0/(211.3) | 0/(10.3) | O6 fixed |

PV of P1–P3 owner funding is $(199.620)B. Adding excess assets gives $(132.529)B unfloored equity, or $(9.39)/share. Zero common recovery and no terminal value apply. The equity floor binds.

**Value: $0.00/share.**

## Terminal, margins, sensitivities and financing

| Outcome | P10 revenue | Growth | Margin | D&A | Capex | ΔWC | Reinvestment | Reinvestment/NOPAT | RONIC | P6-ratio value | 8.18%/9.18%/10.18% |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 575.472 | 2.59% | 26.99% | 120.223 | 165.252 | 5.755 | 50.784 | 41.39% | 9.18% | 78.87 | 76.79/61.53/51.02 |
| O2 | 874.160 | 1.86% | 29.77% | 127.748 | 193.407 | 8.742 | 74.401 | 36.19% | 10.50% | 152.62 | 140.88/112.74/93.36 |
| O3 | 575.472 | 2.59% | 26.99% | 120.223 | 165.252 | 5.755 | 50.784 | 41.39% | 9.18% | 79.04 | 76.97/61.71/51.19 |
| O4 | 301.118 | 4.18% | 31.44% | 60.729 | 81.399 | 3.011 | 23.681 | 31.67% | 12.00% | 43.97 | 47.07/36.68/29.62 |
| O5 | 84.474 | 3.51% | 23.01% | 41.587 | 47.528 | 0.845 | 6.786 | 44.19% | 8.60% | 4.25 | 5.62/4.25/3.34 |
| O6 | 0 | N/A | N/A | 0 | 0 | 0 | 0 | N/A | N/A | 0 | 0/0/0 |

| Outcome | P1 owner-cash margin | P2 | P5 | P6 | P10 |
|---|---:|---:|---:|---:|---:|
| O1 | (53.60)% | (26.00)% | 17.52% | 17.08% | 12.18% |
| O2 | (60.37)% | (26.09)% | 23.85% | 22.13% | 14.80% |
| O3 | (53.60)% | (24.95)% | 17.52% | 17.08% | 12.18% |
| O4 | (53.51)% | (32.59)% | 26.91% | 19.81% | 16.37% |
| O5 | (46.06)% | (25.72)% | 7.94% | 7.48% | 8.01% |
| O6 | (65.58)% | (61.91)% | N/A | N/A | N/A |

TTM owner cash was $(45.000)B on $32.043B revenue. Q3 contribution diagnostics were Space $(1.428)B, Connectivity $1.810B, and SI $(13.540)B. Current company-wide new-capital returns are therefore negative and not a stable terminal comparator. O2/O4 excess returns are prospective and tied solely to the two structural orbital moats; O1/O3 cap returns at `r`, and O5 falls below it.

Owner funding peaks at $173.203B O1, $195.292B O2, $170.203B O3, $143.336B O4, $148.994B O5, and $259.797B O6. This reinforces the contradiction between the policy’s zero-net-borrowing convention and the contemplated GPU lease.

Probability arithmetic remains unscaled:

`0.12 + 0.20 + 0.29 + 0.14 + 0.20 + 0.05 = 1.00`

`0.12×61.5307184 + 0.20×112.7398245 + 0.29×61.7090314 + 0.14×36.6837956 + 0.20×4.2497755 + 0.05×0 = 53.8129567`

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Neutral-exchange placeholder because terms remain unfiled | O1 | 0.12 → 0.12 | N/A → $61.53 |
| Both mechanisms pass | O2 | 0.20 → 0.20 | N/A → $112.74 |
| Compute passes; Starship qualitative tests fail | O3 | 0.29 → 0.29 | N/A → $61.71 |
| Orbital passes; cumulative SI test fails | O4 | 0.14 → 0.14 | N/A → $36.68 |
| Both flags fail; core survives retrenchment | O5 | 0.20 → 0.20 | N/A → $4.25 |
| P3 distress; zero common recovery; floor binds | O6 | 0.05 → 0.05 | N/A → $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Combination Deal | 0.12 | **$61.53** |
| O2 | Dual Engines | 0.20 | **$112.74** |
| O3 | Compute Pivot | 0.29 | **$61.71** |
| O4 | Orbital Network | 0.14 | **$36.68** |
| O5 | Core Retrenchment | 0.20 | **$4.25** |
| O6 | Capital Spiral | 0.05 | **$0.00** |