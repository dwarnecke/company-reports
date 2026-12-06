**Constants —** `r = 0.0498 + 0.0441 = 0.0939` (9.39%): Treasury nominal 10-year par yield **4.98% on November 10, 2026**, [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/10/2026 row, “10 Yr”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=2026&type=daily_treasury_yield_curve), plus Damodaran implied US ERP **4.41% on November 1, 2026**, trailing 12 months with adjusted payout, [Damodaran Online, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm); valuation date **November 11, 2026**; diluted shares **428.620975 million**; excess assets **$5,577.3 million**; `L = $3,549m / $4,910m = 72.281059%`; schedules are **USD millions except per-share amounts and ratios**.

# Moderna, Inc. — Model

The probability-weighted scenario value is **$13.10 per share**. No market quote, price target, consensus estimate or reverse DCF entered the model. All sources were retrieved November 11, 2026, by approximately 17:35 CST.

The reproducible model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/MRNA/MRNA-20261111T225602Z-d312/workings/03-model-dcf.ps1). It passed a decimal-arithmetic control, a probability-sum check, and reconciliation to each Weigh-stage owner-cash anchor.

## Starting balance sheet and timing

The September 30 operating invested-capital calculation is:

```text
Minimum operating cash                                      $2,500
Accounts receivable                                          1,367
Inventory                                                       313
Prepaids and other current assets                               493
PP&E                                                          2,036
Operating right-of-use assets                                   687
Other non-current assets                                        596
Less: AP, accruals and other operating liabilities           (3,082)
Operating invested capital                                   $4,910
```

This is derived from the [Q3 2026 10-Q balance sheet, pp. 6 and 24–26](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm). The $2.5 billion operating-cash requirement remains the Research-stage judgment. Opening operating NWC is $145 million; fixed and other operating capital is $4,765 million.

Balance-sheet debt for `L` is the filed carrying amount: $591 million term debt plus $2,958 million convertible debt. Interest uses the $3.6 billion principal claim: $600 million at 9.23% and $3.0 billion at 0%. [Q3 2026 10-Q, Note 11, pp. 25–27](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm).

September 30 excess assets were $5,475 million. Management guided to $8.1–$8.3 billion of year-end cash and investments versus $7.976 billion at September 30. I add 42/92 of the $224 million midpoint increase, or **$102.3 million**, for October 1–November 11. This straight-line stub is a judgment, producing valuation-date excess assets of **$5,577.3 million**. Cash generated or spent during that stub is therefore added to excess assets and excluded from future period-one receipts. [Q3 2026 earnings release, guidance pp. 1–3](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm).

Period 1 is November 12, 2026–November 11, 2027. It contains 50/92 of guided fourth-quarter 2026 revenue plus 315/365 of the applicable calendar-2027 outcome path. Subsequent periods end every November 11.

## Period-one comparison

The fiscal-2026 revenue guide is $2,235.6–$2,430.0 million. The midpoint-derived operating margin is negative 131.48%, using $1.7 billion cost of sales, $2.7 billion R&D and $1.0 billion SG&A; it includes the approximately $0.9 billion legal settlement and is not a normalized margin. Capex guidance is approximately $200 million and tax is expected to be negligible. [Q3 2026 earnings release, pp. 1–3](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000194/exhibit9912026q3pressrelea.htm).

The latest-quarter annualized figures are revenue $5,252 million, operating margin 9.90%, capex $188 million, D&A $272 million, and tax expense $36 million. D&A and capex use the Q3 increments over the filed six-month figures. [Q3 10-Q, statements pp. 7 and 10–11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm); [Q2 10-Q, cash flow pp. 9–10](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000150/mrna-20260630.htm).

| Outcome | Line | Period-1 forecast | FY2026 guidance | Q3 annualized, excluding identified one-offs | Period-1 target or contract |
|---|---|---:|---:|---:|---|
| O1 | Revenue | $2,939.4 | $2,235.6–$2,430.0 | $5,252.0 | No quantified 2027 revenue target; international contracts have no disclosed minimum |
| O1 | Operating margin | (40.12%) | (131.48%) midpoint-derived | 9.90% | 2027 cash-cost target $3.5–$3.9bn; modeled cash operating cost $3.847bn |
| O1 | Capex | $191.1 | ~$200 | $188.0 | None |
| O1 | D&A | 272.0 | Not guided | 272.0 | None |
| O1 | Tax | — | Negligible | $36.0 / 5.26% | None |
| O2 | Revenue | $2,853.1 | $2,235.6–$2,430.0 | $5,252.0 | No quantified minimum under signed partnerships |
| O2 | Operating margin | (41.06%) | (131.48%) | 9.90% | Cash-cost target; modeled cash operating cost $3.753bn |
| O2 | Capex | $185.4 | ~$200 | $188.0 | None |
| O2 | D&A | 272.0 | Not guided | 272.0 | None |
| O2 | Tax | — | Negligible | $36.0 / 5.26% | None |
| O3 | Revenue | $2,335.3 | $2,235.6–$2,430.0 | $5,252.0 | Existing contracts support access, but no disclosed minimum |
| O3 | Operating margin | (52.63%) | (131.48%) | 9.90% | Cash-cost target; modeled cash operating cost $3.292bn |
| O3 | Capex | $140.1 | ~$200 | $188.0 | None |
| O3 | D&A | 272.0 | Not guided | 272.0 | None |
| O3 | Tax | — | Negligible | $36.0 / 5.26% | None |
| O4 | Revenue | $2,249.0 | $2,235.6–$2,430.0 | $5,252.0 | Partnering terms and proceeds are undisclosed |
| O4 | Operating margin | (57.54%) | (131.48%) | 9.90% | Modeled cash operating cost $3.271bn after retrenchment |
| O4 | Capex | $112.4 | ~$200 | $188.0 | None |
| O4 | D&A | 272.0 | Not guided | 272.0 | None |
| O4 | Tax | — | Negligible | $36.0 / 5.26% | None |
| O5 | Revenue | $2,162.7 | $2,235.6–$2,430.0 | $5,252.0 | No contract assumed to prevent resolution |
| O5 | Operating margin | (62.44%) | (131.48%) | 9.90% | Modeled cash operating cost $3.241bn |
| O5 | Capex | $86.5 | ~$200 | $188.0 | None |
| O5 | D&A | 272.0 | Not guided | 272.0 | None |
| O5 | Tax | — | Negligible | $36.0 / 5.26% | None |

The outcome forecasts are 44%–59% below Q3’s annualized revenue because Q3 contains the concentrated fall respiratory season. O1 and O2 exceed the fiscal-2026 guidance midpoint by more than 2% because period 1 includes most of 2027 and assumes flu, combination, international and, in O1, initial therapeutic contributions. O3 stays near the guide; O4 and O5 decline.

All margins differ by more than ten points from Q3 because a profitable seasonal quarter is followed by the guided loss-making fourth quarter and three non-peak quarters. O3–O5 capex differs by more than 10% from both guidance and run rate because their mechanisms require progressively deeper retrenchment.

## Assumption register

| Assumption | Definition and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Revenue | Exact COVID, other respiratory, and therapeutic/other schedules below | Each | Forward-path judgment anchored to filed revenue, approvals, contracts and Weigh-stage mechanisms |
| 2031 economics | O1 $8bn revenue/18% NI margin; O2 $4.5bn/10%; O3 $2.2bn/2%; O4 $1.8bn/(5%); O5 2030 $1.2bn/(60%) | Individual | Reconciles exactly to Weigh-stage owner cash of $1,200m, $427.5m, $77m, $(27)m and $(564)m before borrowing |
| Intismeran | Material therapeutic revenue begins only in O1 | O1 | Phase 3 RFS HR 0.58, successful manufacture for more than 99%, Merck economics approximately 50/50; price, approval, reimbursement and unit cost remain unknown. [Merck/Moderna phase 3 release](https://www.merck.com/news/merck-and-moderna-announce-phase-3-interpath-001-trial-of-intismeran-autogene-plus-keytruda-met-endpoints-of-recurrence-free-survival-rfs-and-distant-metastasis-free-survival-dmfs-in-patient/) |
| Respiratory expansion | Flu/combination and international revenue offset declining COVID | O2 | Existing approvals and government infrastructure support the mechanism, but volumes and minimum revenue are not disclosed. [FDA mFLUSIVA approval](https://www.fda.gov/media/194121/download?attachment=); [Q3 10-Q, MD&A pp. 37–39](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) |
| Net margins | O1: (42%), (10%), 5%, 12%, 18%, 17%, 14%, 10%, 5%, 3%; O2: (43%), (16%), 0%, 6%, 10%, 9%, 7.5%, 6%, 4.5%, 3%; O3: (55%), (38%), (18%), (4%), 2%, 2%, 1.5%, 1.2%, 1%, 1%; O4: (60%), (52%), (32%), (17%), (5%), (4%), (3%), (2%), (0.5%), 0.5%; O5 through P4: (65%), (65%), (55%), (60%) | Individual | Judgments anchored to management’s cost targets and filed pandemic/post-pandemic margins |
| D&A/capex | P1 D&A held at $272m Q3 run rate. By P10, D&A and capex converge at 3% of revenue in O1/O3, 3.5% in O2 and 2.5% in O4 | O1–O4 | Five-year D&A/revenue ranged 1.3%–11.1%; capex/revenue 1.5%–32.5%. Convergence prevents harvesting legacy assets indefinitely |
| Working capital | 2% of revenue O1; 1% O2; zero O3/O4; O5 releases $60m in P4 | Individual | Filed WC history is highly seasonal, ranging from a 12% release to 17.9% investment; these are normalized judgments |
| Other reinvestment | O1 1% revenue; O2/O3 0.5%; O4 fades from 0.5% to 1%; O5 zero | Individual | Represents intangible, process and operating-cash investment not captured by capex/WC; judgment |
| Taxes | Zero on losses and while valuation allowances/NOLs shelter income; O1/O2 fade to 25%, O3 to 20%; O4/O5 remain zero | Individual | Latest filing maintains a valuation allowance against most deferred tax assets. [Q3 10-Q, tax discussion](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) |
| SBC | Included in operating cost and net income; never added back | All | Required owner-cash policy; TTM SBC was $464m |
| Financing share | `L = 72.281059%` of each period’s net investment; negative investment repays debt | O1–O4 | Policy calculation from filed debt and operating IC. O5 assumes no new lender funding because its mechanism is financing failure |
| Interest/refinancing | Existing $600m term/new borrowing at 9.23%; convertible 0% until March 2032; eight months at 9.23% in P6, then all refinancing at 9.23% | All | Filing provides the coupon, maturities and current secured rate; refinancing at the same rate is a judgment. [Q3 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000197/mrna-20260930.htm) |
| Terminal growth | O1 2%; O2 1%; O3 0%; O4 0.5% | Individual | Judgment below nominal economic growth, reflecting patent expiry, contract erosion, competition and absence of a structural moat |
| Shares | 428.620975m fixed; no buyback accretion or conversion dilution | All | Research-stage diluted count. Convertible remains debt and is refinanced, preventing double counting |
| Excess-asset income | Removed from income; $5,577.3m added once to equity value | All | Prevents double counting interest income and cash |
| O5 recovery | 30% of P4 operating IC, less $3.6bn principal and $1.6bn wind-down/priority claims | O5 | Judgment. Specialized facilities, unresolved contingent legal exposure and closure claims make common recovery highly uncertain |

O1’s modeled cumulative borrowing raises carrying debt from $3.549 billion to $5.218 billion, an increase of $1.669 billion. This exceeds the currently committed $900 million undrawn facility by approximately $769 million. The policy-imposed `L` therefore requires refinancing or future market access not established by a signed facility. The zero-net-borrowing value provides the relevant downside sensitivity.

## Discount factors

The common period-end factors at 9.39% are:

```text
P1  1.093900    P2  1.196617    P3  1.308980    P4  1.431893
P5  1.566347    P6  1.713428    P7  1.874318    P8  2.050317
P9  2.242842    P10 2.453444
```

## O1 — Therapeutic engine

The path assumes vaccines bridge the company to an approved, economically workable intismeran franchise and broader therapeutic revenue. Revenue reaches the Weigh-stage $8.0 billion anchor in P5, then excess returns fade as patents, substitution and competitor entry erode the time-boxed advantages.

| Period end | COVID | Respiratory | Therapeutic/other | Revenue | Operating income | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | $1,931.9 | $302.1 | $705.4 | $2,939.4 | $(1,179.2) | $55.4 | — | $(1,234.5) |
| 2028-11-11 | 2,300.0 | 800.0 | 1,000.0 | 4,100.0 | (354.1) | 55.9 | — | (410.0) |
| 2029-11-11 | 2,400.0 | 1,300.0 | 1,700.0 | 5,400.0 | 334.1 | 64.1 | — | 270.0 |
| 2030-11-11 | 2,450.0 | 1,600.0 | 2,750.0 | 6,800.0 | 982.6 | 76.0 | 90.7 | 816.0 |
| 2031-11-11 | 2,500.0 | 1,800.0 | 3,700.0 | 8,000.0 | 1,889.6 | 89.6 | 360.0 | 1,440.0 |
| 2032-11-11 | 2,450.0 | 1,950.0 | 4,500.0 | 8,900.0 | 2,229.9 | 290.2 | 426.7 | 1,513.0 |
| 2033-11-11 | 2,400.0 | 2,050.0 | 5,050.0 | 9,500.0 | 2,106.6 | 401.5 | 375.1 | 1,330.0 |
| 2034-11-11 | 2,350.0 | 2,100.0 | 5,450.0 | 9,900.0 | 1,742.4 | 422.4 | 330.0 | 990.0 |
| 2035-11-11 | 2,300.0 | 2,100.0 | 5,700.0 | 10,100.0 | 1,117.5 | 444.2 | 168.3 | 505.0 |
| 2036-11-11 | 2,250.0 | 2,100.0 | 5,950.0 | 10,300.0 | 877.8 | 465.8 | 103.0 | 309.0 |

| Period | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End NWC | End IC | End debt | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | $272.0 | $191.1 | $58.8 | $29.4 | $5.2 | $(1,236.5) | $203.8 | $4,917.2 | $3,554.2 | $(1,130.4) |
| P2 | 225.5 | 225.5 | 82.0 | 41.0 | 88.9 | (444.1) | 285.8 | 5,040.2 | 3,643.1 | (371.1) |
| P3 | 226.8 | 243.0 | 108.0 | 54.0 | 128.8 | 220.6 | 393.8 | 5,218.4 | 3,771.9 | 168.5 |
| P4 | 238.0 | 238.0 | 136.0 | 68.0 | 147.5 | 759.5 | 529.8 | 5,422.4 | 3,919.4 | 530.4 |
| P5 | 240.0 | 240.0 | 160.0 | 80.0 | 173.5 | 1,373.5 | 689.8 | 5,662.4 | 4,092.9 | 876.9 |
| P6 | 249.2 | 267.0 | 178.0 | 89.0 | 205.9 | 1,434.1 | 867.8 | 5,947.2 | 4,298.7 | 837.0 |
| P7 | 256.5 | 285.0 | 190.0 | 95.0 | 226.6 | 1,243.1 | 1,057.8 | 6,260.7 | 4,525.3 | 663.2 |
| P8 | 267.3 | 297.0 | 198.0 | 99.0 | 236.1 | 899.4 | 1,255.8 | 6,587.4 | 4,761.5 | 438.7 |
| P9 | 282.8 | 303.0 | 202.0 | 101.0 | 233.6 | 415.4 | 1,457.8 | 6,910.6 | 4,995.1 | 185.2 |
| P10 | 309.0 | 309.0 | 206.0 | 103.0 | 223.3 | 223.3 | 1,663.8 | 7,219.6 | 5,218.4 | 91.0 |

Representative P5 bridge:

```text
Net income attributable to common                       $1,440.0
+ D&A                                                       240.0
- capex                                                    (240.0)
- working-capital investment                              (160.0)
- other reinvestment                                       (80.0)
Owner cash before borrowing                              $1,200.0
+ net borrowing                                             173.5
Owner cash                                               $1,373.5
```

Terminal P11 revenue is $10,506.0 million, operating margin 8.63%, net margin 3.00%, D&A and capex $315.2 million each, WC investment $210.1 million, other reinvestment $105.1 million, net borrowing $227.8 million and owner cash $227.8 million. Terminal reinvestment is 46.35% of NOPAT, implying `g/reinvestment = 4.31%`; balance-sheet ROC is 9.02%, below `r`.

```text
PV explicit cash flows                         $2,289.4
PV terminal value                               1,256.5
Excess assets                                   5,577.3
Equity value                                   $9,123.1
Per share                                        $21.28
Per share, net borrowing set to zero             $16.15
Rate sensitivity: 8.39% / 10.39%        $22.53 / $20.28
P5 ratios held through P10                       $66.61
```

The last sensitivity holds P5’s 17.65% revenue growth, 18% net margin and reinvestment ratios through P10 before applying terminal growth. Its extreme value demonstrates how much the representative path depends on the explicit competitive fade; it is not another outcome.

## O2 — Vaccine network

The respiratory portfolio and international manufacturing arrangements become the earnings engine while therapeutics remain secondary.

| Period end | COVID | Respiratory | Therapeutic/other | Revenue | Operating income | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | $2,018.2 | $517.8 | $317.1 | $2,853.1 | $(1,171.4) | $55.4 | — | $(1,226.8) |
| 2028-11-11 | 2,300.0 | 1,050.0 | 200.0 | 3,550.0 | (515.5) | 52.5 | — | (568.0) |
| 2029-11-11 | 2,350.0 | 1,500.0 | 250.0 | 4,100.0 | 54.8 | 54.8 | — | — |
| 2030-11-11 | 2,350.0 | 1,750.0 | 300.0 | 4,400.0 | 350.9 | 57.6 | 29.3 | 264.0 |
| 2031-11-11 | 2,300.0 | 1,900.0 | 300.0 | 4,500.0 | 621.5 | 59.0 | 112.5 | 450.0 |
| 2032-11-11 | 2,200.0 | 2,050.0 | 330.0 | 4,580.0 | 773.6 | 245.1 | 116.3 | 412.2 |
| 2033-11-11 | 2,100.0 | 2,200.0 | 320.0 | 4,620.0 | 789.9 | 339.9 | 103.5 | 346.5 |
| 2034-11-11 | 2,000.0 | 2,350.0 | 300.0 | 4,650.0 | 710.1 | 343.0 | 88.1 | 279.0 |
| 2035-11-11 | 1,900.0 | 2,500.0 | 280.0 | 4,680.0 | 627.5 | 346.7 | 70.2 | 210.6 |
| 2036-11-11 | 1,800.0 | 2,700.0 | 227.0 | 4,727.0 | 540.1 | 351.1 | 47.3 | 141.8 |

| Period | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End NWC | End IC | End debt | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | $272.0 | $185.4 | $28.5 | $14.3 | $(31.6) | $(1,214.7) | $173.5 | $4,866.2 | $3,517.4 | $(1,110.4) |
| P2 | 213.0 | 195.3 | 35.5 | 17.8 | 25.7 | (577.8) | 209.0 | 4,901.7 | 3,543.0 | (482.9) |
| P3 | 205.0 | 184.5 | 41.0 | 20.5 | 29.6 | (11.4) | 250.0 | 4,942.7 | 3,572.7 | (8.7) |
| P4 | 198.0 | 154.0 | 44.0 | 22.0 | 15.9 | 257.9 | 294.0 | 4,964.7 | 3,588.6 | 180.1 |
| P5 | 180.0 | 135.0 | 45.0 | 22.5 | 16.3 | 443.8 | 339.0 | 4,987.2 | 3,604.8 | 283.3 |
| P6 | 174.0 | 142.0 | 45.8 | 22.9 | 26.5 | 402.0 | 384.8 | 5,023.9 | 3,631.3 | 234.6 |
| P7 | 170.9 | 147.8 | 46.2 | 23.1 | 33.4 | 333.7 | 431.0 | 5,070.1 | 3,664.7 | 178.0 |
| P8 | 167.4 | 153.5 | 46.5 | 23.3 | 40.3 | 263.5 | 477.5 | 5,125.9 | 3,705.0 | 128.5 |
| P9 | 163.8 | 159.1 | 46.8 | 23.4 | 47.4 | 192.4 | 524.3 | 5,191.4 | 3,752.4 | 85.8 |
| P10 | 165.4 | 165.4 | 47.3 | 23.6 | 51.3 | 122.2 | 571.6 | 5,262.3 | 3,803.7 | 49.8 |

P5 bridge:

```text
Net income                                               $450.0
+ D&A                                                      180.0
- capex                                                   (135.0)
- working-capital investment                              (45.0)
- other reinvestment                                      (22.5)
Owner cash before borrowing                              $427.5
+ net borrowing                                            16.3
Owner cash                                               $443.8
```

Terminal P11 revenue is $4,774.3 million, operating margin 11.45%, net margin 3.00%, D&A and capex $167.1 million each, WC investment $47.7 million, other reinvestment $23.9 million and owner cash $123.4 million after $51.8 million borrowing. Terminal reinvestment is 17.46% of NOPAT; `g/reinvestment = 5.73%` and balance-sheet ROC is 7.69%.

```text
PV explicit cash flows                          $(461.8)
PV terminal value                                 599.4
Excess assets                                   5,577.3
Equity value                                   $5,714.9
Per share                                        $13.33
Per share, net borrowing set to zero             $12.44
Rate sensitivity: 8.39% / 10.39%        $13.79 / $12.97
P5 ratios held through P10                       $18.75
```

## O3 — Contracted core

New franchises fail to diversify the company, but existing COVID access and cost reduction support a narrow going concern.

| Period end | COVID | Respiratory | Therapeutic/other | Revenue | Operating income | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | $2,018.2 | $86.3 | $230.8 | $2,335.3 | $(1,229.0) | $55.4 | — | $(1,284.4) |
| 2028-11-11 | 2,050.0 | 75.0 | 75.0 | 2,200.0 | (788.6) | 47.4 | — | (836.0) |
| 2029-11-11 | 1,900.0 | 75.0 | 75.0 | 2,050.0 | (325.3) | 43.7 | — | (369.0) |
| 2030-11-11 | 1,880.0 | 85.0 | 85.0 | 2,050.0 | (41.7) | 40.3 | — | (82.0) |
| 2031-11-11 | 1,980.0 | 110.0 | 110.0 | 2,200.0 | 81.5 | 37.5 | — | 44.0 |
| 2032-11-11 | 1,960.0 | 110.0 | 110.0 | 2,180.0 | 263.5 | 219.9 | — | 43.6 |
| 2033-11-11 | 1,940.0 | 110.0 | 110.0 | 2,160.0 | 344.9 | 310.8 | 1.7 | 32.4 |
| 2034-11-11 | 1,920.0 | 110.0 | 110.0 | 2,140.0 | 338.6 | 310.1 | 2.9 | 25.7 |
| 2035-11-11 | 1,900.0 | 110.0 | 110.0 | 2,120.0 | 335.0 | 310.1 | 3.7 | 21.2 |
| 2036-11-11 | 1,880.0 | 110.0 | 110.0 | 2,100.0 | 336.7 | 310.5 | 5.3 | 21.0 |

| Period | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End NWC | End IC | End debt | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | $272.0 | $140.1 | — | $11.7 | $(86.9) | $(1,251.1) | $145.0 | $4,789.8 | $3,462.1 | $(1,143.7) |
| P2 | 176.0 | 110.0 | — | 11.0 | (39.8) | (820.8) | 145.0 | 4,734.8 | 3,422.4 | (685.9) |
| P3 | 143.5 | 82.0 | — | 10.3 | (37.0) | (354.8) | 145.0 | 4,683.5 | 3,385.3 | (271.0) |
| P4 | 123.0 | 71.8 | — | 10.3 | (29.6) | (70.6) | 145.0 | 4,642.5 | 3,355.7 | (49.3) |
| P5 | 110.0 | 66.0 | — | 11.0 | (23.9) | 53.1 | 145.0 | 4,609.5 | 3,331.8 | 33.9 |
| P6 | 98.1 | 65.4 | — | 10.9 | (15.8) | 49.6 | 145.0 | 4,587.7 | 3,316.1 | 29.0 |
| P7 | 86.4 | 64.8 | — | 10.8 | (7.8) | 35.4 | 145.0 | 4,576.9 | 3,308.3 | 18.9 |
| P8 | 74.9 | 64.2 | — | 10.7 | — | 25.7 | 145.0 | 4,576.9 | 3,308.3 | 12.5 |
| P9 | 67.8 | 63.6 | — | 10.6 | 4.6 | 19.4 | 145.0 | 4,583.3 | 3,312.9 | 8.7 |
| P10 | 63.0 | 63.0 | — | 10.5 | 7.6 | 18.1 | 145.0 | 4,593.8 | 3,320.4 | 7.4 |

P5 bridge:

```text
Net income                                                $44.0
+ D&A                                                      110.0
- capex                                                    (66.0)
- working-capital investment                                  —
- other reinvestment                                      (11.0)
Owner cash before borrowing                               $77.0
+ net borrowing                                           (23.9)
Owner cash                                                $53.1
```

Terminal P11 revenue remains $2,100.0 million, operating margin 16.07%, net margin 1.00%, D&A and capex $63.0 million each, other reinvestment $10.5 million and owner cash $18.1 million. With zero growth, `g/reinvestment` is zero; balance-sheet ROC is 5.86%.

```text
PV explicit cash flows                        $(2,039.6)
PV terminal value                                  78.5
Excess assets                                   5,577.3
Equity value                                   $3,616.2
Per share                                         $8.44
Per share, net borrowing set to zero              $8.79
Rate sensitivity: 8.39% / 10.39%          $8.42 / $8.46
P5 ratios held through P10                        $9.22
```

The zero-borrowing value is higher because `L` requires debt repayment when net investment is negative. Higher discount rates can likewise slightly increase value because early negative owner cash dominates later receipts.

## O4 — Partnered retrenchment

Commercial shortfalls force asset sales, licensing or recapitalization, but the operating company survives and reaches only marginal positive owner cash by P10. No transaction proceeds are separately invented; owner shortfalls remain negative equity cash flows discounted at `r`.

| Period end | COVID | Respiratory | Therapeutic/other | Revenue | Operating income | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | $1,931.9 | $86.3 | $230.8 | $2,249.0 | $(1,294.0) | $55.4 | — | $(1,349.4) |
| 2028-11-11 | 1,750.0 | 75.0 | 75.0 | 1,900.0 | (942.5) | 45.5 | — | (988.0) |
| 2029-11-11 | 1,350.0 | 75.0 | 75.0 | 1,500.0 | (440.2) | 39.8 | — | (480.0) |
| 2030-11-11 | 1,420.0 | 90.0 | 90.0 | 1,600.0 | (236.7) | 35.3 | — | (272.0) |
| 2031-11-11 | 1,580.0 | 110.0 | 110.0 | 1,800.0 | (59.0) | 31.0 | — | (90.0) |
| 2032-11-11 | 1,650.0 | 130.0 | 120.0 | 1,900.0 | 135.4 | 211.4 | — | (76.0) |
| 2033-11-11 | 1,670.0 | 145.0 | 135.0 | 1,950.0 | 242.3 | 300.8 | — | (58.5) |
| 2034-11-11 | 1,690.0 | 160.0 | 150.0 | 2,000.0 | 259.4 | 299.4 | — | (40.0) |
| 2035-11-11 | 1,700.0 | 170.0 | 150.0 | 2,020.0 | 289.1 | 299.2 | — | (10.1) |
| 2036-11-11 | 1,710.0 | 180.0 | 150.0 | 2,040.0 | 310.2 | 300.0 | — | 10.2 |

| Period | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End NWC | End IC | End debt | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | $272.0 | $112.4 | — | $11.2 | $(107.2) | $(1,308.3) | $145.0 | $4,761.7 | $3,441.8 | $(1,196.0) |
| P2 | 171.0 | 76.0 | — | 9.5 | (61.8) | (964.3) | 145.0 | 4,676.2 | 3,380.0 | (805.9) |
| P3 | 120.0 | 45.0 | — | 7.5 | (48.8) | (461.3) | 145.0 | 4,608.7 | 3,331.2 | (352.4) |
| P4 | 112.0 | 40.0 | — | 8.0 | (46.3) | (254.3) | 145.0 | 4,544.7 | 3,285.0 | (177.6) |
| P5 | 108.0 | 36.0 | — | 9.0 | (45.5) | (72.5) | 145.0 | 4,481.7 | 3,239.4 | (46.3) |
| P6 | 95.0 | 39.9 | — | 11.4 | (31.6) | (63.9) | 145.0 | 4,438.0 | 3,207.8 | (37.3) |
| P7 | 78.0 | 42.9 | — | 13.7 | (15.5) | (52.6) | 145.0 | 4,416.5 | 3,192.3 | (28.0) |
| P8 | 64.0 | 46.0 | — | 16.0 | (1.4) | (39.4) | 145.0 | 4,414.5 | 3,190.9 | (19.2) |
| P9 | 54.5 | 48.5 | — | 18.2 | 8.8 | (13.5) | 145.0 | 4,426.7 | 3,199.6 | (6.0) |
| P10 | 51.0 | 51.0 | — | 20.4 | 14.7 | 4.5 | 145.0 | 4,447.1 | 3,214.4 | 1.9 |

P5 bridge:

```text
Net income                                               $(90.0)
+ D&A                                                      108.0
- capex                                                    (36.0)
- working-capital investment                                  —
- other reinvestment                                       (9.0)
Owner cash before borrowing                              $(27.0)
+ net borrowing                                           (45.5)
Owner cash                                               $(72.5)
```

Terminal P11 revenue is $2,050.2 million, operating margin 15.20%, net margin 0.50%, D&A and capex $51.3 million each, other reinvestment $20.5 million and owner cash $4.6 million. Terminal reinvestment is 6.58% of NOPAT; `g/reinvestment = 7.60%` and balance-sheet ROC is 6.98%.

```text
PV explicit cash flows                        $(2,666.8)
PV terminal value                                  20.9
Excess assets                                   5,577.3
Equity value                                   $2,931.4
Per share                                         $6.84
Per share, net borrowing set to zero              $7.30
Rate sensitivity: 8.39% / 10.39%          $6.73 / $6.94
P5 ratios held through P10                        $5.00
```

The zero-borrowing value is again higher because operating retrenchment repays debt under the policy’s fixed leverage rule.

## O5 — Creditor resolution

There is no going-concern terminal value. Losses continue through the November 2030 secured maturity, no new lending is available, and the common claim is tested through a liquidation waterfall.

| Period end | COVID | Respiratory | Other | Revenue | Operating income | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-11 | $1,845.6 | $86.3 | $230.8 | $2,162.7 | $(1,350.3) | $55.4 | — | $(1,405.7) |
| 2028-11-11 | 1,650.0 | 75.0 | 75.0 | 1,800.0 | (1,114.6) | 55.4 | — | (1,170.0) |
| 2029-11-11 | 1,250.0 | 75.0 | 75.0 | 1,400.0 | (714.6) | 55.4 | — | (770.0) |
| 2030-11-11 | 1,050.0 | 75.0 | 75.0 | 1,200.0 | (664.6) | 55.4 | — | (720.0) |

| Period | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End NWC | End IC | End debt | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | $272.0 | $86.5 | — | — | — | $(1,220.2) | $145.0 | $4,724.5 | $3,549.0 | $(1,115.5) |
| P2 | 180.0 | 54.0 | — | — | — | (1,044.0) | 145.0 | 4,598.5 | 3,549.0 | (872.5) |
| P3 | 140.0 | 35.0 | — | — | — | (665.0) | 145.0 | 4,493.5 | 3,549.0 | (508.0) |
| P4 | 120.0 | 24.0 | (60.0) | — | — | (564.0) | 85.0 | 4,337.5 | 3,549.0 | (393.9) |

P4 bridge:

```text
Net income                                              $(720.0)
+ D&A                                                     120.0
- capex                                                   (24.0)
- working-capital investment: $60m release                 60.0
- other reinvestment                                          —
+ net borrowing                                               —
Owner cash                                              $(564.0)
```

Resolution waterfall:

```text
30% recovery of $4,337.5m operating IC                 $1,301.3
Debt principal                                         (3,600.0)
Wind-down and priority claims, judgment                (1,600.0)
Event net claim                                       $(3,898.7)

PV explicit owner cash                                $(2,889.9)
PV event net claim                                    (2,722.8)
Excess assets                                           5,577.3
Unfloored common value                                   $(35.4)
Floored common value                                        $0
Per share                                                   $0
```

At `r – 100 bp`, the floor remains binding. At `r + 100 bp`, the mechanical value is $0.27 per share because discounting future negative flows more heavily raises present common value; this is not treated as evidence of a positive recovery. The central representative recovery is zero.

## Terminal fade and competitive returns

Research found no structural moat demonstrably operating beyond period 10. Accordingly, the time-boxed patent, regulatory and contract advantages do not support a terminal return above `r`.

| Outcome | Terminal growth | Terminal reinvestment rate | `g / reinvestment` | Balance-sheet ROC | Comparison with `r` |
|---|---:|---:|---:|---:|---|
| O1 | 2.00% | 46.35% | 4.31% | 9.02% | Below 9.39% |
| O2 | 1.00% | 17.46% | 5.73% | 7.69% | Below |
| O3 | 0.00% | 3.89% | 0.00% | 5.86% | Below |
| O4 | 0.50% | 6.58% | 7.60% | 6.98% | Below |

The historical pandemic margins do not justify a persistent terminal premium: operating margins fell from 72.0% in 2021 to negative 158.1% in 2025 as revenue contracted and manufacturing/R&D capacity became underutilized. The model therefore fades margins and capital intensity to competitive returns even in O1.

## Principal limitations

- Product-level prices, doses, government minimum purchases and intismeran unit economics are not disclosed. Revenue mixes are representative-path judgments, not company forecasts.
- The $2.5 billion minimum operating cash balance and the valuation-date cash stub are judgments.
- `L` is unusually high because the denominator excludes excess financial assets. O1 consequently assumes future debt access beyond the currently committed facility; its zero-borrowing value is important.
- Refinancing the 2030 and 2032 maturities at 9.23% is a judgment. Distressed outcomes could face materially worse terms.
- The O5 recovery percentage and $1.6 billion priority-claim reserve cannot be established from public filings and are explicitly judgmental.
- No acquisitions, dividends or buybacks are separate forecast items. Owners fund modeled shortfalls at `r`, with the share count fixed as required.
- No post-valuation-date Analyst Day disclosure was used.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Therapeutic engine | 30% | **$21.28** |
| O2 | Vaccine network | 28% | **$13.33** |
| O3 | Contracted core | 24% | **$8.44** |
| O4 | Partnered retrenchment | 14% | **$6.84** |
| O5 | Creditor resolution | 4% | **$0.00** |
| **Total** | **Probability-weighted scenario value** | **100%** | **$13.10** |