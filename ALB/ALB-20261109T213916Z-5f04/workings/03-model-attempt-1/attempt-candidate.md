**Constants —** `r = 9.0800% = 4.8800% + 4.2000%`: U.S. Treasury nominal 10-year par yield **4.88% on November 9, 2026** ([Treasury, *Daily Treasury Par Yield Curve Rates*, 11/09/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) plus Damodaran trailing-12-month adjusted-payout U.S. implied ERP **4.20% on October 1, 2026** ([Damodaran, *Implied Equity Risk Premium*, homepage October 2026 observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date **November 9, 2026**; diluted shares **137.136849 million**; excess assets **$1,345.999 million**; `L = $1,881.352 debt / $11,069.207 invested capital = 16.996267%`; schedules are USD millions except volume in kt LCE, price in $/kg LCE, shares in millions, and per-share values in dollars.

# Albemarle Corporation — forward DCF

All cited electronic sources were retrieved November 9, 2026, 16:09–16:26 CST. “Fact” means company, regulator, exchange, or government-reported; “derived” means reproduced from cited inputs; “judgment” means a model assumption. No market quote, analyst valuation, consensus estimate, price target, or reverse DCF entered the model.

The modeled security is Albemarle Corporation’s NYSE-listed common stock, ticker ALB. The share count combines 118.009849 million common shares outstanding, 18.591 million estimated shares from mandatory preferred conversion, and 0.536 million incremental awards. [SEC, *Albemarle Q3 2026 Form 10-Q*, cover and Note 11, pp. 1 and 22–23](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm).

## Model finding and correction

The outcomes and probabilities from Weigh remain unchanged. During reconciliation, the initial schedules were found to let late-period capex fall materially below the terminal requirement. That calculation error was corrected before valuation: period-10 capex now approximates each outcome’s terminal capex/revenue ratio. The correction lowers mature owner cash but does not alter an outcome or probability.

The resulting probability-weighted scenario value is **$77.09 per share**.

## Period 1 construction

Period 1 is the exact 365 days from November 10, 2026 through November 9, 2027. Because the latest filed balance sheet is September 30, the unfiled October 1–November 9 stub is not counted as a future receipt and is not estimated into cash or debt. September 30 balances are therefore carried unchanged to the valuation date—a conservative limitation, identified explicitly rather than creating an unsupported stub estimate.

The P1 path allocates the adopted annual economics over the remaining current quarter, the three full 2027 quarters, and 40 days of Q4 2027:

| Component | Days | O1 volume / revenue | O2 and O4 volume / revenue | O3 volume / revenue | O5 volume / revenue |
|---|---:|---:|---:|---:|---:|
| Q4 2026 remaining | 52 | 35.332 / 752.618 | 35.332 / 702.071 | 32.055 / 612.888 | 29.918 / 488.173 |
| Q1 2027 | 90 | 61.151 / 1,302.608 | 61.151 / 1,215.123 | 55.479 / 1,060.767 | 51.781 / 844.915 |
| Q2 2027 | 91 | 61.830 / 1,317.082 | 61.830 / 1,228.625 | 56.096 / 1,072.553 | 52.356 / 854.303 |
| Q3 2027 | 92 | 62.510 / 1,331.555 | 62.510 / 1,242.126 | 56.712 / 1,084.340 | 52.932 / 863.691 |
| Q4 2027 through Nov. 9 | 40 | 27.178 / 578.937 | 27.178 / 540.055 | 24.658 / 471.452 | 23.014 / 375.518 |
| **Total** | **365** | **248 / 5,282.800** | **248 / 4,928.000** | **225 / 4,302.000** | **210 / 3,426.600** |

The latest-quarter annualized benchmarks are derived as follows:

- Revenue: `4 × $1,553.097 = $6,212.388`.
- Adjusted EBITDA margin: `$645.510 / $1,553.097 = 41.5628%`.
- Capex: `4 × $80.374 = $321.496`.
- D&A: `4 × ($482.010 nine-month 2026 − $313.606 H1 2026) = $673.616`.
- Actual Q3 tax rate: 16.4%.

Sources: [SEC, *Q3 2026 10-Q*, statements and Note 18, pp. 5–8 and 29–31](https://www.sec.gov/Archives/edgar/data/915913/000091591326000129/alb-20260930.htm); [SEC, *Q2 2026 10-Q*, statements of cash flows](https://www.sec.gov/Archives/edgar/data/915913/000091591326000102/alb-20260630.htm).

Company guidance is price-contingent rather than a single forecast: at approximately $10/$20/$30 per kg, 2026 revenue is $4.1–$4.3/$5.7–$6.0/$7.5–$7.8 billion and adjusted EBITDA is $0.9–$1.0/$2.4–$2.6/$4.2–$4.4 billion. Other guidance includes 225–235kt volume, $300–$350 capex, $660–$680 D&A, $120–$140 interest, and Specialties revenue of $1.4–$1.6 billion. Management subsequently indicated 240–260kt volume in 2027 and capex modestly above 2026. [Albemarle, *Third Quarter 2026 Results*, “2026 Outlook Considerations”](https://investors.albemarle.com/news-and-events/news/news-details/2026/Albemarle-Reports-Third-Quarter-2026-Results/default.aspx); [Albemarle, *Q3 2026 earnings call*, prepared remarks and Q&A](https://www.albemarle.com/us/en/event/2026-11-05/albemarle-q3-2026-earnings-call).

### P1 comparison by outcome

| ID | Line | Company guidance | Q3 annualized/run rate | P1 management target or contract | Adopted P1 |
|---|---|---:|---:|---|---:|
| O1 | Revenue | $5,700–$6,000 at ~$20/kg | 6,212.388 | 240–260kt; no revenue target | 5,282.800 |
| O1 | EBITDA margin | 42.1%–43.9% at ~$20/kg | 41.563% | $150 cost/productivity program | 33.473% |
| O1 | Capex | 300–350 | 321.496 | Modestly above 2026 absent project approval | 425.000 |
| O1 | D&A | 660–680 | 673.616 | None | 653.951 |
| O1 | Tax | Not guided | 16.4% | None | 18.0% |
| O2 | Revenue | Price-contingent ranges above | 6,212.388 | 240–260kt | 4,928.000 |
| O2 | EBITDA margin | 22%–44%, depending price | 41.563% | Cost/productivity program | 31.097% |
| O2 | Capex | 300–350 | 321.496 | Modestly above 2026 | 360.000 |
| O2 | D&A | 660–680 | 673.616 | None | 653.951 |
| O2 | Tax | Not guided | 16.4% | None | 18.0% |
| O3 | Revenue | Price-contingent ranges above | 6,212.388 | 240–260kt before additional retreat | 4,302.000 |
| O3 | EBITDA margin | 22%–44%, depending price | 41.563% | No closure-margin target | 25.909% |
| O3 | Capex | 300–350 | 321.496 | No post-closure target | 300.000 |
| O3 | D&A | 660–680 | 673.616 | None | 653.951 |
| O3 | Tax | Not guided | 16.4% | None | 17.0% |
| O4 | Revenue | Price-contingent ranges above | 6,212.388 | No signed core-sale target | 4,928.000 |
| O4 | EBITDA margin | 22%–44%, depending price | 41.563% | No transaction-margin target | 31.097% |
| O4 | Capex | 300–350 | 321.496 | Modestly above 2026 | 360.000 |
| O4 | D&A | 660–680 | 673.616 | None | 653.951 |
| O4 | Tax | Not guided | 16.4% | None | 18.0% |
| O5 | Revenue | $4,100–$4,300 at ~$10/kg | 6,212.388 | None | 3,426.600 |
| O5 | EBITDA margin | ~22%–24% at ~$10/kg | 41.563% | None | 8.942% |
| O5 | Capex | 300–350 | 321.496 | None | 180.000 |
| O5 | D&A | 660–680 | 673.616 | None | 653.951 |
| O5 | Tax | Not guided | 16.4% | None | 0.0% |

No adopted revenue is more than 2% above the guidance midpoint.

Material run-rate deviations are intentional:

- **O1:** Revenue is 15.0% below, margin 19.5% below, and capex 32.2% above Q3 annualized. The model uses a $16.50 reference price rather than Q3’s $20.02 and assumes project work begins within P1.
- **O2/O4:** Revenue is 20.7% below and margin 25.2% below Q3 because the reference price falls to $15 and Q3’s strong Windfield contribution is not annualized. Capex of $360 is 12.0% above Q3 but consistent with a modest increase.
- **O3:** Revenue is 30.8% and margin 37.7% below Q3 due to lower volume, a $14 reference price, closure costs, and less favorable conversion mix.
- **O5:** Revenue is 44.8%, margin 78.5%, and capex 44.0% below the run rate. Tax is zero because pretax income is negative. These are the causal conditions of the restructuring path.

## Assumption register

| Assumption | Definition and value | Outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| Energy Storage revenue | `kt LCE × reference $/kg × mix factor`; mix is 0.90 in O1/O2/O4 and 0.82–0.88 in O3/O5 | All | Q3 actual: 56kt, $20.02/kg and $1,118.795 revenue; contracts generally transmit market prices with a lag. Q3 release and 10-Q Note 18 | Reference-price path and contract/mix discount are judgments |
| Volume | P1: 248kt O1/O2/O4, 225kt O3, 210kt O5; subsequent paths shown below | All | 2027 management guide 240–260kt and CGP3 operating performance | O1’s post-P3 increment needs FID, construction, and ramp |
| Specialties | P1 revenue $1.48–$1.55bn; 20.8%–24.0% EBITDA margins | All | 2026 guidance $1.4–$1.6bn revenue and $350–$375 EBITDA; TTM margin 23.77% | Product mix and flame-retardant regulation |
| D&A | 7.8% of opening PP&E; terminal D&A grows with terminal revenue | All | Q3 annualized D&A $673.616 on $8,383.981 September PP&E, about 8.0% | Asset lives and future impairments |
| Capex | Outcome-specific schedules; P10 ratios are 12.20%, 12.80%, 15.54%, and 17.73% in O1–O4 | O1–O4 | Five-year capex history was 11.5%–31.3% of revenue; 2026 guidance $300–$350. [SEC, *2025 10-K*, statements, pp. 68–72](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm) | Project timing and true sustaining requirements |
| Working capital | Target NWC/revenue: 8.0%–9.2% for operating outcomes; investment is change in target NWC | O1–O4 | Opening operating NWC $502.603, approximately 8.2% of TTM revenue; historical cash-flow ratios are volatile | Receivable sales and customer prepayments distort reported CFO |
| Other reinvestment | Resource development, closure, separation and site spending outside capex; annual values shown | All | Kemerton restructuring and closure history demonstrates non-capex cash needs. 2025 10-K Note 17, pp. 124–126 | Judgment; filings do not isolate every cash component |
| SBC | 0.6% of revenue, already expensed in net income; never added back | All | Five-year SBC/revenue history approximately 0.4%–0.8% | Award values and forfeitures |
| Tax | 17%–20% on positive pretax income; zero on losses | All | Q3 actual 16.4%; geographic mix and valuation allowances vary | No value assigned to new loss carryforwards |
| Interest | 6.5%, 6.3%, 6.2%, 6.1%, then 6.0% | All | $120–$140 guidance on $1.881bn debt; new $1.5bn revolver priced at SOFR plus 0.910%–1.375%, maturing 2031. Q3 10-Q Note 8 and subsequent events, pp. 18–19 and 50–51 | Future base rates and refinancing spreads |
| Financing share `L` | 16.996267% of net investment | O1–O4 except O4 sale-period payoff | Derived from debt $1,881.352 and invested capital $11,069.207 | Not the amount an outcome “needs” |
| O4 sale financing | P3 transaction proceeds first repay all outstanding debt; later investment again uses `L` | O4 | Albemarle applied 2026 divestiture proceeds to debt reduction; Q3 10-Q liquidity discussion, pp. 45–47 | Actual buyer, structure, taxes, and assumed debt are unknown |
| O5 financing | No incremental lender funding; owners fund pre-event shortfalls; common recovery zero | O5 | Distress definition plus priority of debt and emergency funding | Recovery is a judgment, not a filed liquidation analysis |
| Preferred dividend | $51 in P1 through mandatory conversion on March 1, 2027 | All | Q3 10-Q Note 11, pp. 22–23 | Exact conversion VWAP |
| Terminal growth | O1/O2 2.5%; O3 1.5%; O4 2.0% | Respective IDs | Long-run nominal growth judgment constrained by resource maturity and competitive supply | Inflation, depletion, and regulation |
| Excess assets | $1,845.999 cash less $500 minimum operating balance = $1,345.999 | All | Q3 balance sheet and liquidity, pp. 6 and 45–47 | $500 minimum is a judgment |
| Acquisitions/dividends | No separate cash-flow items | All | Policy treatment | If acquisitions are necessary to sustain modeled economics, value is overstated |
| Shares | 137.136849 held constant; no buyback accretion | All | Q3 cover and Note 11 | Preferred conversion ratio range |

## O1 — Resource expansion

The representative path ramps existing resources, then commissions 30kt of qualifying capacity in P4 and achieves twelve months of positive project owner cash by P5.

### Operating schedule

| P | End | Vol. | Price | ES rev. | Spec. | Other | Revenue | EBITDA | D&A | EBIT | Interest | Tax | Common NI | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 248 | 16.50 | 3,682.8 | 1,550 | 50 | 5,282.8 | 1,768.3 | 654.0 | 1,114.3 | 122.3 | 178.6 | 762.5 | 31.7 |
| 2 | 2028-11-09 | 255 | 15.50 | 3,557.3 | 1,612 | 50 | 5,219.3 | 1,663.1 | 636.1 | 1,027.0 | 116.3 | 163.9 | 746.7 | 31.3 |
| 3 | 2029-11-09 | 265 | 15.75 | 3,756.4 | 1,676 | 51 | 5,483.4 | 1,800.1 | 625.5 | 1,174.6 | 113.9 | 190.9 | 869.7 | 32.9 |
| 4 | 2030-11-09 | 285 | 16.00 | 4,104.0 | 1,735 | 52 | 5,891.0 | 2,023.6 | 631.3 | 1,392.4 | 114.2 | 242.8 | 1,035.3 | 35.3 |
| 5 | 2031-11-09 | 305 | 16.25 | 4,460.6 | 1,787 | 53 | 6,300.6 | 2,288.1 | 652.2 | 1,635.8 | 116.9 | 288.6 | 1,230.3 | 37.8 |
| 6 | 2032-11-09 | 320 | 16.50 | 4,752.0 | 1,841 | 54 | 6,647.0 | 2,492.4 | 663.8 | 1,828.6 | 119.8 | 341.8 | 1,367.1 | 39.9 |
| 7 | 2033-11-09 | 330 | 16.70 | 4,959.9 | 1,893 | 55 | 6,907.9 | 2,617.8 | 662.7 | 1,955.1 | 120.6 | 366.9 | 1,467.6 | 41.4 |
| 8 | 2034-11-09 | 339 | 16.85 | 5,140.9 | 1,944 | 56 | 7,140.9 | 2,705.9 | 665.6 | 2,040.3 | 121.9 | 383.7 | 1,534.7 | 42.8 |
| 9 | 2035-11-09 | 347 | 17.00 | 5,309.1 | 1,995 | 57 | 7,361.1 | 2,762.4 | 674.1 | 2,088.3 | 123.9 | 392.9 | 1,571.5 | 44.2 |
| 10 | 2036-11-09 | 355 | 17.15 | 5,479.4 | 2,045 | 58 | 7,582.4 | 2,816.8 | 687.9 | 2,129.0 | 126.6 | 400.5 | 1,601.9 | 45.5 |

### Owner cash and balance sheet

| P | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | Debt | PP&E | NWC | Other IC | Total IC | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 425 | (53.6) | 75 | (35.3) | 934.7 | 1,846.1 | 8,155.0 | 449.0 | 2,257.6 | 10,861.7 | 856.9 |
| 2 | 500 | 10.3 | 75 | (8.6) | 788.9 | 1,837.4 | 8,018.9 | 459.3 | 2,332.6 | 10,810.9 | 663.1 |
| 3 | 700 | 34.2 | 100 | 35.5 | 696.5 | 1,872.9 | 8,093.5 | 493.5 | 2,432.6 | 11,019.6 | 536.6 |
| 4 | 900 | 48.5 | 125 | 75.2 | 668.2 | 1,948.1 | 8,362.2 | 542.0 | 2,557.6 | 11,461.8 | 472.0 |
| 5 | 800 | 37.7 | 100 | 48.5 | 993.4 | 1,996.6 | 8,509.9 | 579.7 | 2,657.6 | 11,747.2 | 643.3 |
| 6 | 650 | 18.6 | 75 | 13.6 | 1,300.8 | 2,010.1 | 8,496.1 | 598.2 | 2,732.6 | 11,827.0 | 772.2 |
| 7 | 700 | 16.6 | 75 | 21.9 | 1,360.6 | 2,032.1 | 8,533.4 | 614.8 | 2,807.6 | 11,955.9 | 740.5 |
| 8 | 775 | 13.6 | 75 | 33.7 | 1,370.3 | 2,065.7 | 8,642.8 | 628.4 | 2,882.6 | 12,153.9 | 683.7 |
| 9 | 850 | 12.0 | 75 | 44.7 | 1,353.3 | 2,110.4 | 8,818.7 | 640.4 | 2,957.6 | 12,416.7 | 619.0 |
| 10 | 925 | 11.7 | 75 | 55.0 | 1,333.1 | 2,165.4 | 9,055.8 | 652.1 | 3,032.6 | 12,740.6 | 559.0 |

P1 bridge: `762.5 + 654.0 − 425.0 − (−53.6) − 75.0 − 35.3 = 934.7`.

Owner-cash margins in P1/P5/P10 are **17.69%/15.77%/17.58%**.

### Partition tests

Distress, emergency equity, portfolio transaction, additional closure capacity, and closure costs are zero throughout.

| P | End | New capacity kt | Commercial | Positive months | Expansion pass |
|---:|---|---:|---:|---:|---:|
| 1 | 2027-11-09 | 0 | 0 | 0 | 0 |
| 2 | 2028-11-09 | 0 | 0 | 0 | 0 |
| 3 | 2029-11-09 | 0 | 0 | 0 | 0 |
| 4 | 2030-11-09 | 30 | 1 | 0 | 0 |
| 5 | 2031-11-09 | 50 | 1 | 12 | 1 |
| 6 | 2032-11-09 | 70 | 1 | 24 | 1 |
| 7 | 2033-11-09 | 80 | 1 | 36 | 1 |
| 8 | 2034-11-09 | 90 | 1 | 48 | 1 |
| 9 | 2035-11-09 | 100 | 1 | 60 | 1 |
| 10 | 2036-11-09 | 105 | 1 | 72 | 1 |

### O1 valuation

- PV of P1–P10 cash: **$6,546.334**
- PV of terminal value: **$8,778.077**
- Plus excess assets: **$1,345.999**
- Equity value: **$16,670.409**
- **Per-share value: $121.56**
- Net-borrowing-zero value: **$118.69**
- At `r−100bp`: **$142.77**; at `r+100bp`: **$105.99**
- Holding P5 margin and invested-capital ratios in the terminal calculation: **$113.76**

## O2 — Core harvest

No qualifying expansion, retreat, transaction, or restructuring occurs. Volume grows only through existing assets and debottlenecking.

### Operating schedule

| P | End | Vol. | Price | ES rev. | Spec. | Other | Revenue | EBITDA | D&A | EBIT | Interest | Tax | Common NI | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 248 | 15.00 | 3,348.0 | 1,530 | 50 | 4,928.0 | 1,532.5 | 654.0 | 878.5 | 122.3 | 136.1 | 569.1 | 29.6 |
| 2 | 2028-11-09 | 250 | 14.50 | 3,262.5 | 1,576 | 50 | 4,888.5 | 1,428.0 | 631.0 | 797.0 | 115.0 | 122.8 | 559.2 | 29.3 |
| 3 | 2029-11-09 | 252 | 14.75 | 3,345.3 | 1,623 | 51 | 5,019.3 | 1,495.5 | 612.2 | 883.3 | 111.1 | 139.0 | 633.2 | 30.1 |
| 4 | 2030-11-09 | 254 | 15.00 | 3,429.0 | 1,668 | 52 | 5,149.0 | 1,563.3 | 599.6 | 963.7 | 108.4 | 162.5 | 692.8 | 30.9 |
| 5 | 2031-11-09 | 256 | 15.20 | 3,502.1 | 1,713 | 53 | 5,268.1 | 1,620.7 | 593.8 | 1,027.0 | 106.4 | 174.9 | 745.7 | 31.6 |
| 6 | 2032-11-09 | 258 | 15.40 | 3,575.9 | 1,756 | 54 | 5,385.9 | 1,674.3 | 594.2 | 1,080.1 | 107.2 | 194.6 | 778.3 | 32.3 |
| 7 | 2033-11-09 | 260 | 15.60 | 3,650.4 | 1,798 | 55 | 5,503.4 | 1,722.3 | 598.6 | 1,123.7 | 108.3 | 203.1 | 812.3 | 33.0 |
| 8 | 2034-11-09 | 262 | 15.80 | 3,725.6 | 1,841 | 56 | 5,622.6 | 1,762.8 | 604.5 | 1,158.2 | 109.8 | 209.7 | 838.8 | 33.7 |
| 9 | 2035-11-09 | 264 | 16.00 | 3,801.6 | 1,883 | 57 | 5,741.6 | 1,789.2 | 612.0 | 1,177.2 | 111.4 | 213.2 | 852.7 | 34.4 |
| 10 | 2036-11-09 | 266 | 16.20 | 3,878.3 | 1,925 | 58 | 5,861.3 | 1,814.5 | 620.8 | 1,193.7 | 113.2 | 216.1 | 864.4 | 35.2 |

### Owner cash and balance sheet

| P | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | Debt | PP&E | NWC | Other IC | Total IC | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 360 | (108.4) | 75 | (55.6) | 840.8 | 1,825.7 | 8,090.0 | 394.2 | 2,257.6 | 10,741.9 | 770.8 |
| 2 | 390 | (3.2) | 50 | (33.0) | 720.4 | 1,792.7 | 7,849.0 | 391.1 | 2,307.6 | 10,547.7 | 605.5 |
| 3 | 450 | 15.5 | 50 | (16.4) | 713.5 | 1,776.3 | 7,686.8 | 406.6 | 2,357.6 | 10,451.0 | 549.7 |
| 4 | 525 | 10.5 | 50 | (2.4) | 704.5 | 1,773.9 | 7,612.2 | 417.1 | 2,407.6 | 10,436.9 | 497.6 |
| 5 | 600 | 14.9 | 50 | 12.1 | 686.6 | 1,786.0 | 7,618.5 | 432.0 | 2,457.6 | 10,508.1 | 444.6 |
| 6 | 650 | 9.7 | 50 | 19.6 | 682.5 | 1,805.6 | 7,674.2 | 441.6 | 2,507.6 | 10,623.5 | 405.2 |
| 7 | 675 | 15.1 | 50 | 24.1 | 694.8 | 1,829.7 | 7,750.6 | 456.8 | 2,557.6 | 10,765.0 | 378.1 |
| 8 | 700 | 9.9 | 50 | 26.4 | 709.8 | 1,856.1 | 7,846.1 | 466.7 | 2,607.6 | 10,920.4 | 354.1 |
| 9 | 725 | 15.6 | 50 | 30.4 | 704.4 | 1,886.4 | 7,959.1 | 482.3 | 2,657.6 | 11,099.0 | 322.2 |
| 10 | 750 | 10.1 | 50 | 32.2 | 707.3 | 1,918.6 | 8,088.3 | 492.3 | 2,707.6 | 11,288.3 | 296.6 |

P1 bridge: `569.1 + 654.0 − 360.0 − (−108.4) − 75.0 − 55.6 = 840.8`.

Owner-cash margins in P1/P5/P10 are **17.06%/13.03%/12.07%**. P1 is temporarily elevated by the modeled working-capital release; it is not the mature margin.

### Partition tests

For each of P1–P10, distress flag, emergency equity percentage, transaction percentage/pass, new capacity, commercial flag, positive-project months, expansion pass, closure capacity/costs, and retreat pass are all **zero**. O2 therefore receives the residual path at P10.

### O2 valuation

- PV of P1–P10 cash: **$4,624.459**
- PV of terminal value: **$4,157.945**
- Equity value including excess assets: **$10,128.404**
- **Per-share value: $73.86**
- Net-borrowing-zero value: **$71.72**
- At `r−100bp`: **$84.24**; at `r+100bp`: **$66.16**
- P5-ratios-held terminal sensitivity: **$71.24**

## O3 — Conversion retreat

The representative path incurs $500 of qualifying closure cash in P1 and permanently removes 25kt beginning in P2. The schedule retains resource and Specialties operations but carries higher closure and sustaining reinvestment.

### Operating schedule

| P | End | Vol. | Price | ES rev. | Spec. | Other | Revenue | EBITDA | D&A | EBIT | Interest | Tax | Common NI | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 225 | 14.00 | 2,772.0 | 1,480 | 50 | 4,302.0 | 1,114.6 | 654.0 | 460.6 | 122.3 | 57.5 | 229.8 | 25.8 |
| 2 | 2028-11-09 | 205 | 12.50 | 2,203.8 | 1,502 | 45 | 3,750.8 | 760.3 | 626.3 | 133.9 | 121.5 | 2.1 | 10.3 | 22.5 |
| 3 | 2029-11-09 | 200 | 13.00 | 2,236.0 | 1,525 | 45 | 3,806.0 | 833.3 | 558.0 | 275.3 | 119.9 | 26.4 | 129.0 | 22.8 |
| 4 | 2030-11-09 | 202 | 13.40 | 2,327.8 | 1,548 | 46 | 3,921.8 | 909.4 | 514.5 | 395.0 | 117.7 | 49.9 | 227.4 | 23.5 |
| 5 | 2031-11-09 | 204 | 13.70 | 2,403.5 | 1,571 | 47 | 4,021.5 | 968.5 | 505.5 | 462.9 | 115.9 | 62.5 | 284.6 | 24.1 |
| 6 | 2032-11-09 | 206 | 14.00 | 2,480.2 | 1,595 | 48 | 4,123.2 | 1,017.8 | 505.1 | 512.7 | 116.8 | 75.2 | 320.7 | 24.7 |
| 7 | 2033-11-09 | 208 | 14.25 | 2,549.0 | 1,619 | 49 | 4,217.0 | 1,052.4 | 510.6 | 541.9 | 118.4 | 80.5 | 343.0 | 25.3 |
| 8 | 2034-11-09 | 210 | 14.50 | 2,618.7 | 1,643 | 50 | 4,311.7 | 1,088.9 | 519.5 | 569.4 | 120.1 | 89.9 | 359.5 | 25.9 |
| 9 | 2035-11-09 | 212 | 14.75 | 2,689.2 | 1,668 | 51 | 4,408.2 | 1,112.0 | 531.6 | 580.4 | 122.3 | 91.6 | 366.5 | 26.4 |
| 10 | 2036-11-09 | 214 | 15.00 | 2,760.6 | 1,693 | 52 | 4,505.6 | 1,135.3 | 544.7 | 590.6 | 124.6 | 93.2 | 372.8 | 27.0 |

### Owner cash and balance sheet

| P | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | Debt | PP&E | NWC | Other IC | Total IC | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 300 | (115.4) | 750 | 47.7 | (3.1) | 1,929.0 | 8,030.0 | 387.2 | 2,932.6 | 11,349.8 | (2.8) |
| 2 | 250 | (49.6) | 450 | 4.1 | (9.7) | 1,933.1 | 7,153.7 | 337.6 | 3,382.6 | 10,873.9 | (8.1) |
| 3 | 300 | (14.1) | 250 | (3.7) | 147.3 | 1,929.4 | 6,595.7 | 323.5 | 3,632.6 | 10,551.8 | 113.5 |
| 4 | 400 | (1.9) | 125 | 1.5 | 220.2 | 1,930.9 | 6,481.2 | 321.6 | 3,757.6 | 10,560.5 | 155.6 |
| 5 | 500 | 0.1 | 100 | 16.1 | 206.1 | 1,946.9 | 6,475.7 | 321.7 | 3,857.6 | 10,655.0 | 133.5 |
| 6 | 575 | 8.1 | 75 | 26.0 | 193.6 | 1,972.9 | 6,545.6 | 329.9 | 3,932.6 | 10,808.1 | 114.9 |
| 7 | 625 | 7.5 | 50 | 29.2 | 200.3 | 2,002.2 | 6,660.0 | 337.4 | 3,982.6 | 10,980.0 | 109.0 |
| 8 | 675 | 7.6 | 50 | 36.2 | 182.6 | 2,038.4 | 6,815.6 | 344.9 | 4,032.6 | 11,193.1 | 91.1 |
| 9 | 700 | 7.7 | 50 | 38.4 | 178.8 | 2,076.8 | 6,983.9 | 352.7 | 4,082.6 | 11,419.2 | 81.8 |
| 10 | 700 | 7.8 | 50 | 36.2 | 195.9 | 2,113.0 | 7,139.2 | 360.4 | 4,132.6 | 11,632.3 | 82.2 |

The PP&E roll-forward includes $500 and $300 impairments in P2 and P3. Impairments reduce the balance sheet but are not owner-cash deductions; the associated cash closure spending is in other reinvestment.

P1 bridge: `229.8 + 654.0 − 300.0 − (−115.4) − 750.0 + 47.7 = −3.1`.

Owner-cash margins in P1/P5/P10 are **−0.07%/5.13%/4.35%**.

### Partition tests

Distress, emergency equity, transaction, new qualifying capacity, commercial flag, positive-project months, and expansion pass are zero.

| P | End | Closed capacity kt | Cumulative qualifying closure cash | Retreat pass |
|---:|---|---:|---:|---:|
| 1 | 2027-11-09 | 0 | 500 | 1 |
| 2 | 2028-11-09 | 25 | 800 | 1 |
| 3 | 2029-11-09 | 25 | 950 | 1 |
| 4 | 2030-11-09 | 25 | 1,025 | 1 |
| 5 | 2031-11-09 | 25 | 1,075 | 1 |
| 6 | 2032-11-09 | 25 | 1,100 | 1 |
| 7 | 2033-11-09 | 25 | 1,100 | 1 |
| 8 | 2034-11-09 | 25 | 1,100 | 1 |
| 9 | 2035-11-09 | 25 | 1,100 | 1 |
| 10 | 2036-11-09 | 25 | 1,100 | 1 |

### O3 valuation

- PV of P1–P10 cash: **$870.584**
- PV of terminal value: **$1,290.579**
- Equity value including excess assets: **$3,507.163**
- **Per-share value: $25.57**
- Net-borrowing-zero value: **$23.98**
- At `r−100bp`: **$28.42**; at `r+100bp`: **$23.41**
- P5-ratios-held terminal sensitivity: **$22.98**

## O4 — Portfolio transaction

The representative transaction is a solvent P3 sale of Specialties, representing 35% of the reference revenue/assets. The remaining company is lithium-focused.

The $2,600 net receipt is a judgment derived independently:

- Normalized Specialties owner cash: **$212.846**
- Forward owner cash at 2%: **$217.103**
- Gross value: `$217.103 / (9.08% − 2.0%) = $3,066.425`
- Tax, separation, execution and buyer haircut: **15.211%**
- Net receipt: **$2,600.000**

### Operating schedule

| P | End | Vol. | Price | ES rev. | Spec. | Other | Revenue | EBITDA | D&A | EBIT | Interest | Tax | Common NI | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 248 | 15.00 | 3,348.0 | 1,530 | 50 | 4,928.0 | 1,532.5 | 654.0 | 878.5 | 122.3 | 136.1 | 569.1 | 29.6 |
| 2 | 2028-11-09 | 250 | 14.75 | 3,318.8 | 1,576 | 50 | 4,944.8 | 1,463.5 | 631.0 | 832.4 | 115.0 | 129.1 | 588.3 | 29.7 |
| 3 | 2029-11-09 | 252 | 15.00 | 3,402.0 | 1,623 | 20 | 5,045.0 | 1,472.1 | 612.2 | 859.9 | 111.0 | 149.8 | 599.1 | 30.3 |
| 4 | 2030-11-09 | 254 | 15.20 | 3,474.7 | 0 | 20 | 3,494.7 | 1,190.9 | 601.1 | 589.8 | 0.0 | 112.1 | 477.7 | 21.0 |
| 5 | 2031-11-09 | 256 | 15.40 | 3,548.2 | 0 | 20 | 3,568.2 | 1,247.7 | 581.5 | 666.2 | 0.0 | 126.6 | 539.6 | 21.4 |
| 6 | 2032-11-09 | 258 | 15.60 | 3,622.3 | 0 | 21 | 3,643.3 | 1,302.4 | 569.3 | 733.0 | 0.0 | 146.6 | 586.4 | 21.9 |
| 7 | 2033-11-09 | 260 | 15.80 | 3,697.2 | 0 | 21 | 3,718.2 | 1,350.9 | 563.9 | 787.0 | 0.0 | 157.4 | 629.6 | 22.3 |
| 8 | 2034-11-09 | 262 | 16.00 | 3,772.8 | 0 | 22 | 3,794.8 | 1,389.2 | 562.8 | 826.4 | 0.4 | 165.2 | 660.8 | 22.8 |
| 9 | 2035-11-09 | 264 | 16.20 | 3,849.1 | 0 | 22 | 3,871.1 | 1,412.7 | 565.7 | 846.9 | 1.4 | 169.1 | 676.4 | 23.2 |
| 10 | 2036-11-09 | 266 | 16.40 | 3,926.2 | 0 | 23 | 3,949.2 | 1,434.1 | 572.3 | 861.8 | 2.8 | 171.8 | 687.2 | 23.7 |

### Owner cash and balance sheet

| P | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | Sale receipt | Debt | PP&E | NWC | Other IC | Total IC | PV total cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 360 | (108.4) | 75 | (55.6) | 840.8 | 0 | 1,825.7 | 8,090.0 | 394.2 | 2,257.6 | 10,741.9 | 770.8 |
| 2 | 390 | 1.3 | 30 | (35.6) | 762.3 | 0 | 1,790.1 | 7,849.0 | 395.6 | 2,287.6 | 10,532.2 | 640.7 |
| 3 | 470 | 13.1 | 175 | (1,790.1) | (1,236.8) | 2,600 | 0.0 | 7,706.8 | 408.6 | 2,462.6 | 10,578.1 | 1,050.3 |
| 4 | 350 | (164.0) | 30 | 0.0 | 862.9 | 0 | 0.0 | 7,455.7 | 244.6 | 2,492.6 | 10,192.9 | 609.5 |
| 5 | 425 | 5.1 | 50 | 0.0 | 641.0 | 0 | 0.0 | 7,299.1 | 249.8 | 2,542.6 | 10,091.5 | 415.1 |
| 6 | 500 | 8.9 | 50 | 0.0 | 596.9 | 0 | 0.0 | 7,229.8 | 258.7 | 2,592.6 | 10,081.1 | 354.3 |
| 7 | 550 | 5.3 | 50 | 7.0 | 595.3 | 0 | 7.0 | 7,215.9 | 264.0 | 2,642.6 | 10,122.5 | 324.0 |
| 8 | 600 | 9.2 | 50 | 16.4 | 580.7 | 0 | 23.4 | 7,253.0 | 273.2 | 2,692.6 | 10,218.9 | 289.8 |
| 9 | 650 | 5.5 | 50 | 23.8 | 560.4 | 0 | 47.2 | 7,337.3 | 278.7 | 2,742.6 | 10,358.6 | 256.3 |
| 10 | 700 | 9.6 | 50 | 31.8 | 531.7 | 0 | 79.0 | 7,465.0 | 288.3 | 2,792.6 | 10,545.9 | 223.0 |

P1 bridge: `569.1 + 654.0 − 360.0 − (−108.4) − 75.0 − 55.6 = 840.8`. P3’s $2,600 receipt is separate from operating owner cash and is counted once.

Owner-cash margins in P1/P5/P10 are **17.06%/17.97%/13.46%**.

### Partition tests

Distress, emergency equity, expansion and retreat variables are zero.

| P | End | Transferred share | Transaction pass |
|---:|---|---:|---:|
| 1 | 2027-11-09 | 0% | 0 |
| 2 | 2028-11-09 | 0% | 0 |
| 3 | 2029-11-09 | 35% | 1 |
| 4 | 2030-11-09 | 35% | 1 |
| 5 | 2031-11-09 | 35% | 1 |
| 6 | 2032-11-09 | 35% | 1 |
| 7 | 2033-11-09 | 35% | 1 |
| 8 | 2034-11-09 | 35% | 1 |
| 9 | 2035-11-09 | 35% | 1 |
| 10 | 2036-11-09 | 35% | 1 |

### O4 valuation

- PV of operating cash plus transaction receipt: **$4,933.720**
- PV of terminal value: **$3,105.542**
- Equity value including excess assets: **$9,385.261**
- **Per-share value: $68.44**
- Net-borrowing-zero value: **$70.94**
- At `r−100bp`: **$76.15**; at `r+100bp`: **$62.55**
- P5-ratios-held terminal sensitivity: **$63.44**

The zero-borrowing value exceeds the representative value because the modeled sale uses $1,790.1 of P3 proceeds to extinguish debt immediately. The saved interest does not fully offset that near-term common cash reduction within the modeled horizon.

## O5 — Financial restructuring

This path has two operating periods followed by a qualifying restructuring at P2. Lenders provide no incremental financing. Pre-event shortfalls consume excess cash; existing common receives zero recovery as a judgment.

### Schedule

| P | End | Vol. | Price | Revenue | EBITDA | D&A | EBIT | Interest | Tax | Common NI | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | Debt | Total IC | PV cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 210 | 11.00 | 3,426.6 | 306.4 | 654.0 | (347.6) | 122.3 | 0 | (520.8) | 180 | (12.6) | 600 | 0 | (634.3) | 1,881.4 | 11,182.7 | (581.5) |
| 2 | 2028-11-09 | 175 | 9.00 | 2,511.5 | 1.8 | 617.0 | (615.2) | 118.5 | 0 | (733.7) | 100 | (70.6) | 900 | 0 | (1,046.1) | 1,881.4 | 10,295.1 | (879.2) |
| 3 | 2029-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — | — | 0 |
| 4 | 2030-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — | — | 0 |
| 5 | 2031-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — | — | 0 |
| 6 | 2032-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — | — | 0 |
| 7 | 2033-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — | — | 0 |
| 8 | 2034-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — | — | 0 |
| 9 | 2035-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — | — | 0 |
| 10 | 2036-11-09 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — | — | 0 |

P1 bridge: `−520.8 + 654.0 − 180.0 − (−12.6) − 600.0 + 0 = −634.3`.

### Partition tests

| P | End | Distress | Emergency equity | Closed capacity | Closure cash | Retreat pass |
|---:|---|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 0 | 0% | 0 | 0 | 0 |
| 2 | 2028-11-09 | 1 | 25% | 25kt | 900 | 1 |
| 3 | 2029-11-09 | 1 | 25% | 25kt | 900 | 1 |
| 4 | 2030-11-09 | 1 | 25% | 25kt | 900 | 1 |
| 5 | 2031-11-09 | 1 | 25% | 25kt | 900 | 1 |
| 6 | 2032-11-09 | 1 | 25% | 25kt | 900 | 1 |
| 7 | 2033-11-09 | 1 | 25% | 25kt | 900 | 1 |
| 8 | 2034-11-09 | 1 | 25% | 25kt | 900 | 1 |
| 9 | 2035-11-09 | 1 | 25% | 25kt | 900 | 1 |
| 10 | 2036-11-09 | 1 | 25% | 25kt | 900 | 1 |

**Cross-test finding:** O5 also satisfies the O3 retreat test beginning in P2. The partition remains exclusive because the financial-restructuring test is applied first and assigns the path to O5.

### O5 valuation

- PV of pre-event owner funding: **$(1,460.697)**
- Excess assets: **$1,345.999**
- Unfloored common equity: **$(114.698)**, or **$(0.8364) per share**
- Common recovery: **zero judgment**
- Reported value after the common-equity floor: **$0.00 per share**
- Net-borrowing-zero and rate sensitivities: **$0.00**

## Terminal economics and fade

| ID | Terminal revenue | EBITDA / margin | D&A | Capex | WC inv. | Other reinv. | Net investment | Net borrowing | Owner cash | Reinvestment rate | `g / reinvestment` | Balance-sheet RONIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 7,771.986 | 2,887.268 / 37.150% | 705.055 | 931.451 | 16.302 | 75.816 | 318.514 | 54.135 | 1,377.452 | 18.24% | 13.70% | 13.37% |
| O2 | 6,007.812 | 1,859.825 / 30.957% | 636.329 | 838.536 | 12.309 | 67.691 | 282.206 | 47.965 | 652.463 | 28.83% | 8.67% | 8.46% |
| O3 | 4,573.184 | 1,152.354 / 25.198% | 552.919 | 660.007 | 5.407 | 61.989 | 174.484 | 29.656 | 233.295 | 36.39% | 4.12% | 4.06% |
| O4 | 4,028.143 | 1,462.770 / 36.314% | 583.755 | 733.054 | 5.766 | 55.852 | 210.918 | 35.848 | 524.351 | 29.99% | 6.67% | 6.54% |

The fade is substantially complete by P10:

| ID | P10 revenue growth | Terminal `g` | P10 capex/revenue | Terminal capex/revenue |
|---|---:|---:|---:|---:|
| O1 | 3.006% | 2.5% | 12.199% | 11.985% |
| O2 | 2.085% | 2.5% | 12.796% | 13.957% |
| O3 | 2.210% | 1.5% | 15.536% | 14.432% |
| O4 | 2.018% | 2.0% | 17.725% | 18.198% |

Only O1 earns a terminal return on new capital above `r`. Its 13.70% return is supported by the structural moats already identified:

- the 49% Greenbushes/Windfield interest, with access to a producing high-grade deposit;
- the Salar de Atacama contract and installed brine infrastructure through January 1, 2044;
- JBC’s concession through 2058; and
- Magnolia’s brine leases and installed extraction infrastructure.

These advantages end or erode through reserve depletion, concession or lease loss, partner conflict, water or royalty intervention, substitution, or sustained prices below economic cost. [SEC, *2025 10-K*, Items 1 and 2, resource and property disclosures](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm).

The Chile DLE and Kings Mountain projects themselves are not treated as current moats. They affect O1’s probability and capital path because they remain pre-FID or pre-commercial. [Albemarle, *Chile DLE environmental review announcement*](https://www.albemarle.com/cl/en/news/albemarle-initiates-environmental-review-chiles-first-direct-lithium-extraction-project-salar); [U.S. DOE, *EA-2265 Kings Mountain Lithium Mine Project*](https://www.energy.gov/nepa/doeea-2265-kings-mountain-lithium-mine-project-city-kings-mountain-nc).

## Partition rule

At each period end, the entire path from the valuation date is assigned in this strict order:

1. **O5:** bankruptcy, uncured payment default, coercive exchange/principal haircut, or emergency equity exceeding 20% of the pre-issue common count.
2. **O4:** absent O5, a solvent transfer of company control, separation of Energy Storage or Specialties, or disposal of at least 25% of FY2025 segment assets or TTM revenue.
3. **O1:** absent O5/O4, at least 25kt of new annual capacity outside the 2027 guide, commercial by P9, followed by twelve consecutive months of positive project owner cash by P10.
4. **O3:** absent the preceding tests, at least 20kt of additional permanently abandoned conversion capacity or at least $500 million of cumulative post-valuation Energy Storage impairment and closure cash costs.
5. **O2:** every residual future.

The ordered tests make the outcomes mutually exclusive; O2 makes them jointly exhaustive. Cross-cutting commodity, regulatory, war, cyber, customer, supplier, or partner shocks are assigned according to the resulting business mechanism.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Resource expansion | 29% | **$121.56** |
| O2 | Core harvest | 43% | **$73.86** |
| O3 | Conversion retreat | 18% | **$25.57** |
| O4 | Portfolio transaction | 8% | **$68.44** |
| O5 | Financial restructuring | 2% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$77.09** |