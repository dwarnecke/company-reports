Constants — `r = 0.0498 + 0.0441 = 0.0939` (U.S. Treasury nominal 10-year par yield 4.98%, observation November 10, 2026, [Daily Treasury Par Yield Curve Rates, 11/10/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); Damodaran implied U.S. ERP 4.41%, trailing 12-month adjusted payout, November 1, 2026, [Damodaran Online, ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 11, 2026; diluted shares 1,618 million; excess assets C$458 million; `L = C$31,360 debt / C$45,153 operating invested capital = 69.452750%`; schedules are C$ millions and values are C$/share.

# TELUS Corporation — Model stage

The security is TELUS Corporation common shares traded as `TU` on the NYSE, the same common class traded as `T` on the TSX. All values below are in Canadian dollars; no market quote, analyst valuation, consensus estimate, reverse DCF or currency conversion entered the model.

The scenario-weighted value is **C$15.16 per diluted share**. Outcome probabilities and definitions remain exactly as set in the weigh stage.

## Evidence and classification

Sources were retrieved November 11, 2026, approximately 11:55 a.m.–12:25 p.m. CST.

| ID | Publisher, title and locator | Use |
|---|---|---|
| M1 | U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 10 row, 10-year column | 4.98% rate; sourced fact |
| M2 | Aswath Damodaran, [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), ERP update dated November 1, 2026 | 4.41% trailing-12-month adjusted-payout ERP; sourced fact |
| F1 | SEC/TELUS, [September 30, 2026 interim financial statements](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-1.htm), statements pp.1–5; Notes 5, 18, 22 and 26 | Latest revenue, segment results, balance sheet, impairments, borrowing |
| F2 | SEC/TELUS, [Q3 2026 MD&A](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-2.htm), pp.23–29 and 36–39 | Segment drivers, 4.84% debt cost, 14.8-year maturity, leverage, facilities and shares |
| F3 | SEC/TELUS, [Q3 2026 results](https://www.sec.gov/Archives/edgar/data/868675/000110465926123586/tm2624784d2_ex99-1.htm), “2026 Financial Outlook” and “Transformation Strategy” | Guidance, savings, asset monetization and leverage target |
| F4 | SEC/TELUS, [2025 audited statements and MD&A](https://www.sec.gov/Archives/edgar/data/868675/000110465926013854/tu-20251231xex99d4.htm), MD&A pp.51–68 and financial statements | Historical margins, segment economics, capex and D&A |
| F5 | SEC/TELUS annual reports for [2024](https://www.sec.gov/Archives/edgar/data/868675/000110465925012533/tu-20241231xex99d4.htm), [2023](https://www.sec.gov/Archives/edgar/data/868675/000110465924012582/tu-20231231xex99d4.htm), [2022](https://www.sec.gov/Archives/edgar/data/868675/000110465923014893/tu-20221231xex99d4.htm) and [2021](https://www.sec.gov/Archives/edgar/data/868675/000110465922041831/tm2210317d2_ex99-1.htm), statements and adjusted-income reconciliations | Five-year historical ranges |
| F6 | TELUS, [Q3 2026 investor presentation](https://assets.ctfassets.net/fltupc9ltp8m/3FiPMnfEkFov8k6D29U9e8/aaa7d5863a23e36eaeb5292eeebce1b5/TELUS_Q3_2026_Investor_Presentation.pdf), transformation and AI-infrastructure slides | Management targets |
| B1 | Bank of Canada, [October 2026 Monetary Policy Report—Canadian outlook](https://www.bankofcanada.ca/publications/mpr/mpr-2026-10-28/canadian-outlook/) and [November 5 framework renewal](https://www.bankofcanada.ca/2026/11/joint-statement-of-the-government-of-canada-and-the-bank-of-canada-on-the-renewal-of-the-monetary-policy-framework-2026/) | 2% inflation anchor and Canadian nominal-growth context |
| R1 | CRTC, [2026 Canadian Telecommunications Market Report](https://www.crtc.gc.ca/pubs/cmr_ctmr_2026-en.pdf), pp.14–20 and 30–43 | Industry concentration, investment and network-scale evidence |

## Model mechanics

Revenue begins with Q3 external revenue annualized:

- Mobile: `C$2,296 × 4 = C$9,184`.
- Fixed: `C$1,558 × 4 = C$6,232`.
- Health: `C$529 × 4 = C$2,116`.
- Digital: `C$637 × 4 = C$2,548`.

These figures reconcile to C$20,080 million of annualized consolidated customer-contract revenue. The quarter also reported C$1,760 million adjusted EBITDA, C$701 million capex and C$997 million D&A. [F1, Note 5, pp.22–24](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-1.htm)

Each segment is calculated as:

`revenue(t) = revenue(t-1) × (1 + volume growth) × (1 + price/mix growth)`.

Common net income is:

`adjusted EBITDA – restructuring – D&A – interest on opening debt – tax – NCI claim`.

The recurring NCI claim is modeled at 0.1% of revenue. SBC remains expensed inside EBITDA and is never added back.

Owner cash is:

`common NI + D&A – capex – WC investment – other reinvestment + net borrowing`.

Operating invested capital rolls as:

`prior invested capital + capex – D&A + WC investment + other reinvestment – disposal carrying value`.

Debt rolls by net borrowing. Ordinary net borrowing equals `L × net investment`. O2’s sale proceeds are matched by equal debt repayment, so they do not create a one-time common cash receipt.

### Balance-sheet date bridge

The latest balance sheet predates valuation by 42 days. Past October 1–November 10 cash is not counted as a future receipt.

Using Q3 annualized capex C$2,804, D&A C$3,988, TTM WC investment negative C$334 and other reinvestment C$587:

- Stub net investment: **negative C$107.129 million**.
- Stub net borrowing: **negative C$74.404 million**.
- November 11 opening invested capital: **C$45,045.871 million**.
- Opening gross debt: **C$31,285.596 million**.
- Opening test net debt: **C$25,906.596 million**.

Opening operating capital is C$37,777.759 million productive assets, negative C$896.433 million net operating working capital and C$8,164.545 million other operating capital.

## Assumption register

| Assumption | Value and period | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Equity hurdle | 9.39% throughout; sensitivities 8.39% and 10.39% | All | M1 + M2, derived without intermediate rounding |
| Diluted shares | 1,592 issued at October 31 + 3 million options + 23 million equity-settled units = 1,618 million | All | F2, §7.10; derived and held constant |
| Excess assets | C$1,308 cash less C$850 minimum operating balance = C$458 | All | F1 balance sheet; C$850 minimum is a judgment based on historical cash and business scale |
| Invested capital and `L` | Debt 31,360 + common equity 13,443 + NCI 808 – excess assets 458 = 45,153; `L=69.452750%` | All | F1 balance sheet; derived |
| Debt cost | O1 4.84%→5.0%; O2 4.84%→4.95%; O3 4.84%→5.2%; O4 5.0%→6.5%; O5 5.5% then 7.5% | By outcome | Current 4.84%, 88% fixed and 14.8-year term are facts from F2. Later spreads are judgments tied to each mechanism |
| Tax | 25% of pretax income; O5 receives no benefit on losses | All | Approximate normalized Canadian rate; realization in distress is not supported |
| Working capital | O1 0.40%, O2 0.35%, O3 0.25% of revenue; O4 initially releases 0.20%, fading to zero | By outcome | Five-year investment/revenue range negative 0.10% to 1.63%; model values are judgments |
| Recurring restructuring | Explicitly expensed; never normalized away | All | Costs recurred in every historical year and reached C$715 million in 9M26 |
| D&A | Fades from approximately 20% to 12%–12.5% in surviving outcomes | O1–O3 | Historical D&A was 18.9%–20.3%. Fade reflects amortizable acquisition assets reaching maturity; material uncertainty |
| Capex | P1 C$2.0–2.7 billion; terminal 11%–11.5% of revenue, or equal to D&A in O4 | All | Five-year intensity fell from 20.8% to 12.6%; current guidance C$2.6 billion |
| Other reinvestment | Includes spectrum, capitalized software, contract assets and other non-capex investment; terminal 5.3% O1, 5.6% O2 and 4.1% O3 | O1–O3 | TTM identified amount was C$587 million, but terminal amounts are judgments required to sustain growth; this is a major uncertainty |
| O2 sale | At P3, 60% Health and all Digital sold for C$3.0 billion net, all applied to debt | O2 | Filing recoverable amounts were C$2.6 billion Health and C$1.8 billion Digital. The perimeter, discount and transaction costs are judgments |
| O5 recovery | Zero common recovery at P3; tax-loss assets not relied upon | O5 | Judgment supported by claims’ seniority and the outcome’s financing-break definition |
| Terminal growth | O1 3.0%; O2 2.5%; O3 2.0%; O4 zero | By outcome | B1’s 2% inflation target; growth above inflation only where retained structural network moats support it |

Historical ratios used to anchor reinvestment were:

| Fiscal year | Operating margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2021 | 18.26% | 19.10% | 20.77% | 0.49% | 1.45% |
| 2022 | 16.15% | 18.87% | 18.98% | 1.06% | 1.10% |
| 2023 | 11.81% | 20.34% | 14.11% | 1.63% | 0.85% |
| 2024 | 13.92% | 20.04% | 13.08% | (0.10)% | 0.99% |
| 2025 | 11.61% | 19.95% | 12.61% | 0.52% | 0.87% |

## Period 1 comparison

P1 covers November 11, 2026–November 10, 2027, so full-year 2026 guidance only covers part of it.

| ID | Line | Outcome P1 | Company guidance | Q3 annualized run rate | Target or contract |
|---|---|---:|---|---:|---|
| O1 | Revenue | 20,313 | Service revenue C$17,652–18,012; not comparable to total revenue | 20,080 | C$500 million cumulative AI revenue over three years |
| O1 | Adj. EBITDA margin | 35.2% | EBITDA C$7,060–7,207 | 35.1% | C$900 million savings exiting 2028 |
| O1 | Capex | 2,681 | 2,600 | 2,804 | About 45% of savings described as capex efficiency |
| O1 | D&A | 4,022 | None | 3,988 | None |
| O1 | Tax expense | 325 | Cash tax C$190–290 | 144 reported annualized | Not comparable after impairment |
| O2 | Revenue | 20,173 | Same | 20,080 | Same AI target before separation |
| O2 | Adj. EBITDA margin | 34.9% | Same | 35.1% | Savings partly realized |
| O2 | Capex | 2,622 | 2,600 | 2,804 | Same |
| O2 | D&A | 3,994 | None | 3,988 | None |
| O2 | Tax expense | 302 | Cash tax C$190–290 | 144 | Not comparable |
| O3 | Revenue | 20,030 | Same | 20,080 | Partial AI revenue |
| O3 | Adj. EBITDA margin | 35.0% | Same | 35.1% | Partial savings |
| O3 | Capex | 2,564 | 2,600 | 2,804 | Same |
| O3 | D&A | 3,966 | None | 3,988 | None |
| O3 | Tax expense | 363 | Cash tax C$190–290 | 144 | Not comparable |
| O4 | Revenue | 19,590 | Same | 20,080 | AI target not achieved |
| O4 | Adj. EBITDA margin | 32.7% | Same | 35.1% | Savings offset by contribution loss |
| O4 | Capex | 2,253 | 2,600 | 2,804 | Lower investment follows erosion |
| O4 | D&A | 3,820 | None | 3,988 | None |
| O4 | Tax expense | 166 | Cash tax C$190–290 | 144 | Not comparable |
| O5 | Revenue | 19,301 | Same | 20,080 | AI target not achieved |
| O5 | Adj. EBITDA margin | 30.6% | Same | 35.1% | Financing-break mechanism |
| O5 | Capex | 2,027 | 2,600 | 2,804 | Liquidity preservation |
| O5 | D&A | 3,764 | None | 3,988 | None |
| O5 | Tax expense | 0 | Cash tax C$190–290 | 144 | No loss benefit recognized |

O4 and O5 capex are more than 10% below the Q3 run rate because their mechanisms include declining demand and reduced lender-supported investment. O5’s EBITDA margin is more than 10% below the run rate because customer losses, restructuring and financing stress occur concurrently. The tax comparisons are not like-for-like: guidance is cash tax, the run rate includes impairment effects, while the schedules show normalized accounting tax.

# O1 — Integrated renewal

Driver inputs, P1–P10 percentages:

- Mobile volume: `1.0, 1.2, 1.2, 1.2, 1.0, 1.0, 0.9, 0.8, 0.7, 0.6`; price/mix: `0.4, 0.6, 0.7, 0.8, 0.9, 1.0, 1.1, 1.2, 1.3, 1.4`.
- Fixed volume: `1.2, 1.3, 1.4, 1.4, 1.3, 1.2, 1.1, 1.0, 0.9, 0.8`; price/mix: `0.2, 0.4, 0.6, 0.8, 1.0, 1.1, 1.2, 1.3, 1.4, 1.5`.
- Health volume: `0.2, 1.0, 2.0, 2.5, 2.5, 2.5, 2.3, 2.0, 1.8, 1.6`; price: `1.8, 2.0, 2.0, 2.0, 2.0, 2.0, 2.0, 2.0, 2.0, 2.0`.
- Digital volume: `-1.5, 1.0, 2.5, 3.5, 3.5, 3.5, 3.0, 2.5, 2.0, 1.5`; price/mix: `0.5, 1.0, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5, 1.5`.

### Income schedule

| P | End | Mobile | Fixed | Health | Digital | Revenue | Adj. EBITDA | Restruct. | D&A | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 9,313 | 6,319 | 2,158 | 2,522 | 20,313 | 7,142 | 305 | 4,022 | 1,514 | 325 | 956 |
| 2 | 2028-11-10 | 9,481 | 6,427 | 2,224 | 2,573 | 20,705 | 7,453 | 248 | 3,934 | 1,507 | 441 | 1,302 |
| 3 | 2029-11-10 | 9,662 | 6,556 | 2,313 | 2,677 | 21,209 | 7,813 | 170 | 3,818 | 1,499 | 582 | 1,724 |
| 4 | 2030-11-10 | 9,856 | 6,701 | 2,419 | 2,812 | 21,788 | 8,336 | 109 | 3,704 | 1,493 | 757 | 2,250 |
| 5 | 2031-11-10 | 10,045 | 6,856 | 2,529 | 2,954 | 22,384 | 8,550 | 90 | 3,581 | 1,476 | 851 | 2,530 |
| 6 | 2032-11-10 | 10,246 | 7,015 | 2,644 | 3,104 | 23,009 | 8,783 | 81 | 3,451 | 1,466 | 946 | 2,816 |
| 7 | 2033-11-10 | 10,452 | 7,177 | 2,759 | 3,245 | 23,633 | 9,006 | 71 | 3,309 | 1,462 | 1,041 | 3,100 |
| 8 | 2034-11-10 | 10,662 | 7,343 | 2,870 | 3,376 | 24,251 | 9,205 | 73 | 3,201 | 1,468 | 1,116 | 3,323 |
| 9 | 2035-11-10 | 10,877 | 7,513 | 2,980 | 3,495 | 24,864 | 9,351 | 75 | 2,984 | 1,482 | 1,202 | 3,583 |
| 10 | 2036-11-10 | 11,095 | 7,687 | 3,088 | 3,600 | 25,470 | 9,565 | 76 | 3,056 | 1,523 | 1,227 | 3,657 |

### Owner-cash bridge and operating balance sheet

| P | Common NI | +D&A | –Capex | –WC | –Other reinv. | +Net borrowing | Owner cash | Margin | Productive assets | NWC | Other capital | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 956 | 4,022 | 2,681 | 81 | 508 | (522) | 1,185 | 5.8% | 36,437 | (815) | 8,672 | 44,294 | 30,764 |
| 2 | 1,302 | 3,934 | 2,588 | 83 | 559 | (489) | 1,517 | 7.3% | 35,091 | (732) | 9,231 | 43,590 | 30,275 |
| 3 | 1,724 | 3,818 | 2,503 | 85 | 636 | (412) | 1,905 | 9.0% | 33,776 | (648) | 9,868 | 42,996 | 29,862 |
| 4 | 2,250 | 3,704 | 2,440 | 87 | 697 | (333) | 2,397 | 11.0% | 32,513 | (560) | 10,565 | 42,517 | 29,529 |
| 5 | 2,530 | 3,581 | 2,417 | 90 | 761 | (218) | 2,625 | 11.7% | 31,349 | (471) | 11,326 | 42,204 | 29,312 |
| 6 | 2,816 | 3,451 | 2,439 | 92 | 828 | (64) | 2,844 | 12.4% | 30,336 | (379) | 12,154 | 42,112 | 29,248 |
| 7 | 3,100 | 3,309 | 2,481 | 95 | 898 | 115 | 3,049 | 12.9% | 29,509 | (284) | 13,052 | 42,277 | 29,363 |
| 8 | 3,323 | 3,201 | 2,571 | 97 | 946 | 286 | 3,197 | 13.2% | 28,879 | (187) | 13,998 | 42,689 | 29,649 |
| 9 | 3,583 | 2,984 | 2,735 | 99 | 1,318 | 812 | 3,226 | 13.0% | 28,630 | (88) | 15,316 | 43,858 | 30,461 |
| 10 | 3,657 | 3,056 | 2,802 | 102 | 1,350 | 831 | 3,291 | 12.9% | 28,375 | 14 | 16,666 | 45,055 | 31,292 |

### Partition tests

`H2/D2` means two consecutive periods of positive Health/Digital organic growth. Thresholds are: financing break 0; real TTech proxy above C$3,697.5 million; disposed share below 50%; savings at least C$675 million; leverage no more than 3.0; AI revenue at least C$500 million; retained control 1.

| P | Finance break | Real TTech EBITDA–capex | Disposal | Savings | Leverage | H2 | D2 | AI cumulative | Control | O1 pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 4,117 | 0% | 250 | 3.55 | 0 | 0 | 150 | 1 | 0 |
| 2 | 0 | 4,336 | 0% | 475 | 3.34 | 1 | 0 | 325 | 1 | 0 |
| 3 | 0 | 4,571 | 0% | 625 | 3.13 | 1 | 1 | 500 | 1 | 0 |
| 4 | 0 | 4,916 | 0% | 720 | 2.90 | 1 | 1 | 660 | 1 | **1** |
| 5 | 0 | 4,964 | 0% | 780 | 2.80 | 1 | 1 | 810 | 1 | 0 |
| 6 | 0 | 5,010 | 0% | 820 | 2.72 | 1 | 1 | 950 | 1 | 0 |
| 7 | 0 | 5,039 | 0% | 850 | 2.66 | 1 | 1 | 1,080 | 1 | 0 |
| 8 | 0 | 5,018 | 0% | 875 | 2.64 | 1 | 1 | 1,200 | 1 | 0 |
| 9 | 0 | 4,911 | 0% | 900 | 2.68 | 1 | 1 | 1,310 | 1 | 0 |
| 10 | 0 | 4,911 | 0% | 900 | 2.71 | 1 | 1 | 1,410 | 1 | 0 |

O1 satisfies its bundle in P4 and does not satisfy either erosion test.

### Terminal and value

- P10 revenue C$25,470; adjusted EBITDA margin 37.6%.
- P10 D&A C$3,056; capex C$2,802; WC C$102; other reinvestment C$1,350.
- Net investment C$1,197; NOPAT C$4,824; reinvestment rate 24.8%.
- `g/reinvestment rate = 3.0% / 24.8% = 12.1%`, above `r=9.39%`.
- P10 NOPAT/average invested capital is 10.9%; incremental P9–P10 NOPAT/ΔIC is 8.8%.
- Historical 2025 and impairment-normalized TTM book returns were only 3.8% and 3.9%. The higher terminal return is a judgment resting on the structural spectrum/regulatory position and efficient-scale fibre/mobile network, not on Digital or Health.
- Explicit PV C$14,782; terminal value C$53,045; terminal PV C$21,621; excess assets C$458.
- Equity value C$36,861; **C$22.78/share**.
- Net borrowing set to zero: **C$19.54/share**.
- Rate sensitivity: **C$27.27 at 8.39%; C$19.51 at 10.39%**.
- P7 ratios held instead of fading: **C$22.89/share**.

# O2 — Focused core

O2 follows O1-like early core drivers, but closes a C$3.0 billion Health/Digital transaction in P3. Digital revenue becomes zero in P4 and only 40% of Health remains. Sale proceeds and debt repayment offset in owner cash.

### Income schedule

| P | End | Mobile | Fixed | Health | Digital | Revenue | Adj. EBITDA | Restruct. | D&A | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 9,276 | 6,294 | 2,131 | 2,472 | 20,173 | 7,040 | 323 | 3,994 | 1,514 | 302 | 886 |
| 2 | 2028-11-10 | 9,388 | 6,370 | 2,163 | 2,447 | 20,367 | 7,260 | 285 | 3,870 | 1,504 | 400 | 1,181 |
| 3 | 2029-11-10 | 9,519 | 6,459 | 2,206 | 2,471 | 20,656 | 7,505 | 207 | 3,718 | 1,492 | 522 | 1,546 |
| 4 | 2030-11-10 | 9,672 | 6,557 | 905 | — | 17,134 | 7,080 | 103 | 2,707 | 1,319 | 738 | 2,197 |
| 5 | 2031-11-10 | 9,837 | 6,662 | 929 | — | 17,429 | 7,178 | 87 | 2,614 | 1,314 | 791 | 2,354 |
| 6 | 2032-11-10 | 10,005 | 6,769 | 954 | — | 17,729 | 7,287 | 71 | 2,517 | 1,315 | 846 | 2,520 |
| 7 | 2033-11-10 | 10,186 | 6,884 | 980 | — | 18,051 | 7,316 | 72 | 2,437 | 1,321 | 872 | 2,596 |
| 8 | 2034-11-10 | 10,371 | 7,002 | 1,006 | — | 18,378 | 7,430 | 74 | 2,389 | 1,332 | 909 | 2,708 |
| 9 | 2035-11-10 | 10,558 | 7,121 | 1,031 | — | 18,711 | 7,524 | 75 | 2,245 | 1,349 | 964 | 2,872 |
| 10 | 2036-11-10 | 10,749 | 7,243 | 1,056 | — | 19,048 | 7,659 | 76 | 2,286 | 1,382 | 979 | 2,917 |

### Owner-cash bridge and operating balance sheet

| P | Common NI | +D&A | –Capex | –WC | –Other reinv. | +Net borrowing | Owner cash | Margin | Productive assets | NWC | Other capital | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 886 | 3,994 | 2,622 | 71 | 444 | (595) | 1,148 | 5.7% | 36,406 | (826) | 8,608 | 44,189 | 30,690 |
| 2 | 1,181 | 3,870 | 2,505 | 71 | 489 | (559) | 1,427 | 7.0% | 35,041 | (755) | 9,097 | 43,384 | 30,131 |
| 3 | 1,546 | 3,718 | 2,396 | 72 | **(2,463)** | **(3,495)** | 1,764 | 8.5% | 33,719 | (682) | 6,634 | 39,671 | 26,636 |
| 4 | 2,197 | 2,707 | 1,919 | 60 | 600 | (89) | 2,236 | 13.1% | 32,931 | (622) | 7,234 | 39,543 | 26,547 |
| 5 | 2,354 | 2,614 | 1,917 | 61 | 662 | 18 | 2,346 | 13.5% | 32,234 | (561) | 7,896 | 39,569 | 26,565 |
| 6 | 2,520 | 2,517 | 1,915 | 62 | 709 | 117 | 2,468 | 13.9% | 31,631 | (499) | 8,605 | 39,737 | 26,682 |
| 7 | 2,596 | 2,437 | 1,931 | 63 | 776 | 232 | 2,494 | 13.8% | 31,126 | (436) | 9,382 | 40,071 | 26,914 |
| 8 | 2,708 | 2,389 | 1,985 | 64 | 827 | 338 | 2,559 | 13.9% | 30,722 | (372) | 10,209 | 40,558 | 27,253 |
| 9 | 2,872 | 2,245 | 2,096 | 65 | 1,048 | 669 | 2,578 | 13.8% | 30,572 | (306) | 11,256 | 41,522 | 27,922 |
| 10 | 2,917 | 2,286 | 2,133 | 67 | 1,067 | 681 | 2,618 | 13.7% | 30,420 | (240) | 12,323 | 42,503 | 28,603 |

### Partition tests

| P | Finance break | Real TTech proxy | Disposed share | Savings | Leverage | Health 2yr | Digital 2yr | AI cumulative | Control | O2 pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 4,113 | 0% | 225 | 3.60 | 0 | 0 | 140 | 1 | 0 |
| 2 | 0 | 4,315 | 0% | 425 | 3.41 | 1 | 0 | 305 | 1 | 0 |
| 3 | 0 | 4,518 | **60%** | 575 | 2.83 | 1 | 0 | 470 | 0 | **1** |
| 4 | 0 | 4,851 | 60% | 675 | 2.99 | 1 | 0 | 610 | 0 | 1 |
| 5 | 0 | 4,833 | 60% | 730 | 2.95 | 1 | 0 | 735 | 0 | 1 |
| 6 | 0 | 4,830 | 60% | 770 | 2.92 | 1 | 0 | 850 | 0 | 1 |
| 7 | 0 | 4,743 | 60% | 800 | 2.94 | 1 | 0 | 955 | 0 | 1 |
| 8 | 0 | 4,703 | 60% | 825 | 2.94 | 1 | 0 | 1,050 | 0 | 1 |
| 9 | 0 | 4,605 | 60% | 850 | 3.00 | 1 | 0 | 1,140 | 0 | 1 |
| 10 | 0 | 4,594 | 60% | 850 | 3.03 | 1 | 0 | 1,225 | 0 | 1 |

The sale qualifies in P3. Neither financing break nor core erosion occurs, so the higher-priority tests do not displace O2.

### Terminal and value

- Terminal revenue C$19,048; adjusted EBITDA margin 40.2%; growth 2.5%.
- D&A C$2,286; capex C$2,133; WC C$67; other reinvestment C$1,067.
- NOPAT C$3,973; net investment C$981; reinvestment rate 24.7%.
- Implied new-capital return 10.1%, narrowly above `r`; P10 book ROIC is 9.5%.
- The retained telecom network’s efficient scale and spectrum position support the excess return. No excess return is assigned to disposed Digital.
- Explicit PV C$12,885; terminal PV C$15,873; equity including excess assets C$29,216.
- **C$18.06/share**; net borrowing zero **C$15.61**.
- Rate sensitivity: **C$21.24 / C$15.69** at minus/plus 100 bp.
- P7 ratios held: **C$18.23**.

# O3 — Managed stagnation

Core pricing and volume approximately offset each other. Savings reach only C$600 million, leverage remains above three times and no qualifying disposal closes.

### Income schedule

| P | End | Mobile | Fixed | Health | Digital | Revenue | Adj. EBITDA | Restruct. | D&A | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 9,212 | 6,257 | 2,116 | 2,446 | 20,030 | 7,014 | 80 | 3,966 | 1,514 | 363 | 1,070 |
| 2 | 2028-11-10 | 9,258 | 6,288 | 2,126 | 2,377 | 20,050 | 7,043 | 120 | 3,809 | 1,497 | 404 | 1,192 |
| 3 | 2029-11-10 | 9,313 | 6,326 | 2,152 | 2,339 | 20,130 | 7,095 | 161 | 3,644 | 1,496 | 449 | 1,326 |
| 4 | 2030-11-10 | 9,379 | 6,364 | 2,184 | 2,330 | 20,256 | 7,155 | 162 | 3,484 | 1,500 | 502 | 1,486 |
| 5 | 2031-11-10 | 9,444 | 6,409 | 2,221 | 2,348 | 20,423 | 7,221 | 163 | 3,349 | 1,509 | 550 | 1,629 |
| 6 | 2032-11-10 | 9,520 | 6,454 | 2,259 | 2,384 | 20,617 | 7,273 | 165 | 3,216 | 1,496 | 599 | 1,777 |
| 7 | 2033-11-10 | 9,596 | 6,505 | 2,298 | 2,420 | 20,819 | 7,321 | 187 | 3,081 | 1,489 | 641 | 1,902 |
| 8 | 2034-11-10 | 9,683 | 6,557 | 2,337 | 2,456 | 21,033 | 7,369 | 210 | 2,945 | 1,488 | 681 | 2,023 |
| 9 | 2035-11-10 | 9,770 | 6,616 | 2,375 | 2,490 | 21,251 | 7,398 | 213 | 2,656 | 1,495 | 758 | 2,254 |
| 10 | 2036-11-10 | 9,868 | 6,676 | 2,410 | 2,523 | 21,477 | 7,473 | 215 | 2,685 | 1,521 | 763 | 2,268 |

### Owner-cash bridge and operating balance sheet

| P | Common NI | +D&A | –Capex | –WC | –Other reinv. | +Net borrowing | Owner cash | Margin | Productive assets | NWC | Other capital | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,070 | 3,966 | 2,564 | 50 | 300 | (730) | 1,391 | 6.9% | 36,376 | (846) | 8,465 | 43,994 | 30,555 |
| 2 | 1,192 | 3,809 | 2,486 | 50 | 361 | (634) | 1,471 | 7.3% | 35,052 | (796) | 8,826 | 43,082 | 29,922 |
| 3 | 1,326 | 3,644 | 2,436 | 50 | 423 | (510) | 1,550 | 7.7% | 33,845 | (746) | 9,249 | 42,347 | 29,411 |
| 4 | 1,486 | 3,484 | 2,390 | 51 | 486 | (387) | 1,657 | 8.2% | 32,751 | (695) | 9,735 | 41,790 | 29,024 |
| 5 | 1,629 | 3,349 | 2,369 | 51 | 551 | (262) | 1,744 | 8.5% | 31,770 | (644) | 10,286 | 41,412 | 28,762 |
| 6 | 1,777 | 3,216 | 2,350 | 52 | 618 | (136) | 1,837 | 8.9% | 30,904 | (593) | 10,905 | 41,217 | 28,626 |
| 7 | 1,902 | 3,081 | 2,353 | 52 | 666 | (7) | 1,905 | 9.2% | 30,176 | (541) | 11,571 | 41,206 | 28,619 |
| 8 | 2,023 | 2,945 | 2,377 | 53 | 715 | 139 | 1,962 | 9.3% | 29,608 | (488) | 12,286 | 41,406 | 28,758 |
| 9 | 2,254 | 2,656 | 2,444 | 53 | 871 | 494 | 2,036 | 9.6% | 29,395 | (435) | 13,157 | 42,118 | 29,252 |
| 10 | 2,268 | 2,685 | 2,470 | 54 | 881 | 500 | 2,048 | 9.5% | 29,181 | (381) | 14,038 | 42,837 | 29,752 |

### Partition tests

| P | Finance break | Real TTech proxy | Disposal | Savings | Leverage | H2 | D2 | AI cumulative | Control | Residual O3 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 4,183 | 0% | 175 | 3.59 | 0 | 0 | 100 | 1 | 1 |
| 2 | 0 | 4,200 | 0% | 325 | 3.48 | 0 | 0 | 220 | 1 | 1 |
| 3 | 0 | 4,198 | 0% | 425 | 3.39 | 1 | 0 | 340 | 1 | 1 |
| 4 | 0 | 4,194 | 0% | 500 | 3.30 | 1 | 0 | 430 | 1 | 1 |
| 5 | 0 | 4,171 | 0% | 550 | 3.24 | 1 | 0 | 505 | 1 | 1 |
| 6 | 0 | 4,136 | 0% | 575 | 3.20 | 1 | 1 | 570 | 1 | 1 |
| 7 | 0 | 4,086 | 0% | 600 | 3.17 | 1 | 1 | 625 | 1 | 1 |
| 8 | 0 | 4,024 | 0% | 600 | 3.17 | 1 | 1 | 675 | 1 | 1 |
| 9 | 0 | 3,918 | 0% | 600 | 3.23 | 1 | 1 | 720 | 1 | 1 |
| 10 | 0 | 3,877 | 0% | 600 | 3.26 | 1 | 1 | 760 | 1 | **1** |

The early and late erosion tests fail, no disposal occurs, and the O1 savings and leverage tests fail. O3 therefore receives the path under the residual rule.

### Terminal and value

- Terminal revenue C$21,477; adjusted EBITDA margin 34.8%; growth 2.0%.
- NOPAT C$3,430; net investment C$720; reinvestment rate 21.0%.
- Implied new-capital return 9.5%, approximately equal to `r`; book ROIC is 8.1%.
- Explicit PV C$10,744; terminal PV C$11,520; equity value C$22,722.
- **C$14.04/share**; net borrowing zero **C$12.78**.
- Rate sensitivity **C$16.27 / C$12.35**.
- P7 ratios held **C$13.76**.

# O4 — Competitive erosion

Mobile, fixed, Health and Digital volumes contract; price improvement arrives too late to offset lost contribution. Capex is reduced, but terminal capex is restored to equal D&A so no perpetual depreciation harvest enters value.

### Income schedule

| P | End | Mobile | Fixed | Health | Digital | Revenue | Adj. EBITDA | Restruct. | D&A | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 9,047 | 6,170 | 2,053 | 2,321 | 19,590 | 6,402 | 353 | 3,820 | 1,564 | 166 | 479 |
| 2 | 2028-11-10 | 8,866 | 6,078 | 1,981 | 2,114 | 19,038 | 5,980 | 419 | 3,522 | 1,590 | 112 | 318 |
| 3 | 2029-11-10 | 8,654 | 5,957 | 1,901 | 1,956 | 18,468 | 5,553 | 480 | 3,232 | 1,610 | 58 | 155 |
| 4 | 2030-11-10 | 8,456 | 5,826 | 1,829 | 1,839 | 17,949 | 5,155 | 538 | 2,962 | 1,626 | 7 | 4 |
| 5 | 2031-11-10 | 8,270 | 5,692 | 1,772 | 1,750 | 17,485 | 4,786 | 525 | 2,710 | 1,640 | (22) | (84) |
| 6 | 2032-11-10 | 8,113 | 5,579 | 1,729 | 1,687 | 17,108 | 4,536 | 479 | 2,481 | 1,653 | (19) | (75) |
| 7 | 2033-11-10 | 7,983 | 5,489 | 1,699 | 1,646 | 16,818 | 4,390 | 420 | 2,270 | 1,668 | 8 | 7 |
| 8 | 2034-11-10 | 7,887 | 5,423 | 1,682 | 1,626 | 16,619 | 4,298 | 366 | 2,077 | 1,623 | 58 | 158 |
| 9 | 2035-11-10 | 7,824 | 5,380 | 1,677 | 1,626 | 16,506 | 4,238 | 297 | 1,816 | 1,593 | 133 | 383 |
| 10 | 2036-11-10 | 7,792 | 5,358 | 1,683 | 1,645 | 16,479 | 4,221 | 297 | 1,813 | 1,593 | 130 | 373 |

### Owner-cash bridge and operating balance sheet

| P | Common NI | +D&A | –Capex | –WC | –Other | +Net borrowing | Owner cash | Margin | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 479 | 3,820 | 2,253 | (39) | 157 | (1,007) | 922 | 4.7% | 43,596 | 30,279 |
| 2 | 318 | 3,522 | 1,999 | (38) | 114 | (1,005) | 760 | 4.0% | 42,149 | 29,274 |
| 3 | 155 | 3,232 | 1,754 | (37) | 74 | (1,000) | 595 | 3.2% | 40,709 | 28,273 |
| 4 | 4 | 2,962 | 1,580 | (36) | 54 | (947) | 421 | 2.3% | 39,345 | 27,326 |
| 5 | (84) | 2,710 | 1,434 | (17) | 35 | (874) | 301 | 1.7% | 38,086 | 26,452 |
| 6 | (75) | 2,481 | 1,334 | (17) | 17 | (796) | 275 | 1.6% | 36,940 | 25,656 |
| 7 | 7 | 2,270 | 1,278 | — | — | (689) | 310 | 1.8% | 35,947 | 24,966 |
| 8 | 158 | 2,077 | 1,413 | — | — | (462) | 361 | 2.2% | 35,282 | 24,505 |
| 9 | 383 | 1,816 | 1,816 | — | — | — | 383 | 2.3% | 35,282 | 24,505 |
| 10 | 373 | 1,813 | 1,813 | — | — | — | 373 | 2.3% | 35,282 | 24,505 |

### Partition tests

| P | Finance break | Real TTech proxy | Early erosion pass | Late pass | Leverage |
|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 3,979 | 0 | 0 | 3.89 |
| 2 | 0 | 3,801 | 0 | 0 | 4.00 |
| 3 | 0 | 3,606 | 0 | 0 | 4.12 |
| 4 | 0 | 3,371 | 0 | 0 | 4.26 |
| 5 | 0 | 3,131 | Pending P6 | 0 | 4.40 |
| 6 | 0 | 2,946 | **1** | 0 | 4.47 |
| 7 | 0 | 2,810 | 1 | 0 | 4.46 |
| 8 | 0 | 2,573 | 1 | 0 | 4.45 |
| 9 | 0 | 2,168 | 1 | 0 | 4.51 |
| 10 | 0 | 2,114 | 1 | 1 | 4.53 |

The P5 proxy is below C$3,697.5 million and remains below it in P6, so O4 is assigned in P6.

### Terminal and value

- Growth and net reinvestment are both zero.
- Terminal revenue C$16,479; adjusted EBITDA margin 25.6%; D&A and capex each C$1,813.
- NOPAT C$1,584; book ROIC 4.5%, below `r`.
- Explicit PV C$3,243; terminal PV C$1,619; equity value C$5,320.
- **C$3.29/share**; net borrowing zero **C$4.74**. The zero-borrow value is higher because it mechanically removes the substantial debt repayments made from asset runoff.
- Rate sensitivity **C$3.59 / C$3.05**.
- P7 ratios held **C$3.15**.

# O5 — Financing break

The representative path breaches the financing condition in P3. It is valued as pre-event owner cash plus zero common recovery, not as a going concern.

| P | End | Revenue | Adj. EBITDA | Restruct. | D&A | Interest | Tax | Common NI | Capex | WC | Other | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 19,301 | 5,910 | 579 | 3,764 | 1,721 | — | (172) | 2,027 | (58) | 97 | (1,180) | 347 |
| 2 | 2028-11-10 | 18,070 | 4,662 | 903 | 3,253 | 2,258 | — | (1,771) | 1,355 | (108) | 36 | (1,368) | (1,169) |
| 3 | 2029-11-10 | Financing trigger; operating statements cease to be the valuation mechanism | | | | | | | | | | | **0 recovery** |
| 4–10 | 2030–2036 | No common receipts following restructuring | | | | | | | | | | | 0 |

The P2 modeled leverage is 5.01 times; a qualifying default, distressed exchange or rescue recapitalization is assumed in P3. The financing-break test therefore takes precedence over all later operating tests.

- PV of pre-event owner cash: negative C$660 million.
- Excess assets: C$458 million.
- Unfloored equity value: **negative C$202 million**, or approximately **negative C$0.12/share**.
- Reported value after the common-equity floor: **C$0.00/share**.
- Common recovery is a judgment of zero.
- Net borrowing zero sensitivity: **C$1.20/share**; this is mechanical and not a feasible refinancing plan.
- Both rate sensitivities and the pre-fade sensitivity remain at **C$0.00** after the floor.

## Terminal and financing conclusions

The surviving cases complete their growth, margin and capital-intensity fades by P9–P10. The pre-fade sensitivity holds P7 operating ratios through P10 while retaining the stated terminal growth.

| ID | `g` | Reinvestment rate | `g / rate` | P10 book ROIC | Versus `r` | Structural support |
|---|---:|---:|---:|---:|---|---|
| O1 | 3.0% | 24.8% | 12.1% | 10.9% | Above | Spectrum/regulatory standing and efficient-scale fibre/mobile network |
| O2 | 2.5% | 24.7% | 10.1% | 9.5% | Approximately equal/slightly above | Same core network after platform separation |
| O3 | 2.0% | 21.0% | 9.5% | 8.1% | New capital approximately equal; total capital below | Mature core network; no platform moat assumed |
| O4 | 0% | 0% | Not meaningful | 4.5% | Below | No excess-return assumption |

The modeled returns remain well above the historical 3.8%–3.9% book returns in O1 and O2. That difference is the model’s largest terminal uncertainty. It is not justified by product merit, AI opportunity or platform growth; only the structural telecom moats support it.

The reproducible decimal-arithmetic schedule is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/TU/TU-20261111T163904Z-4027/workings/03-model-dcf.ps1). Its arithmetic, probability, operating-balance-sheet and partition-path checks all pass.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated renewal | 24% | C$22.78 |
| O2 | Focused core | 29% | C$18.06 |
| O3 | Managed stagnation | 28% | C$14.04 |
| O4 | Competitive erosion | 16% | C$3.29 |
| O5 | Financing break | 3% | C$0.00 |
| **Weighted** | **Scenario value** | **100%** | **C$15.16** |