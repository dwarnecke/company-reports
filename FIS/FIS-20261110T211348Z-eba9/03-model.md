Constants — `r = 4.88% + 4.41% = 9.29%`: U.S. Treasury nominal 10-year par yield, November 9, 2026 ([Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)); Damodaran implied U.S. ERP, trailing 12 months with adjusted payout, November 1, 2026 ([Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)); valuation date November 10, 2026; diluted shares 516.470244 million; excess assets $140 million; `L = $20,769 debt / ($20,769 debt + $16,228 common equity − $140 excess cash) = 56.3502%`; schedules are USD millions except ratios and per-share values.

# FIS model stage

All sources were retrieved November 10, 2026, 15:14–15:52 CST. **S** means sourced fact, **D** derived amount, and **J** judgment. The complete decimal calculation and every displayed schedule are reproduced by [03-model-fis-dcf.ps1](C:/Users/Dylan/projects/company-reports/FIS/FIS-20261110T211348Z-eba9/workings/03-model-fis-dcf.ps1).

## Prominent partition finding

**O1’s representative operating path does not pass O1’s P4 leverage test.** It realizes both synergy targets and has recurring growth above 4% in consecutive periods, but the policy-mandated financing formula leaves gross debt/GAAP EBITDA at **3.25x in P4**, versus the **2.8x** threshold. It reaches 2.74x only in P7. Under the existing partition rule, this particular forecast would therefore be assigned to residual **O2**.

The O1 outcome and its 27% probability are nevertheless retained exactly as required. The collision is not used to change a probability or value. It reflects a conflict between the earlier partition—which implicitly assumed discretionary free-cash-flow debt repayment—and the model rule requiring net borrowing to equal `L × net investment`.

## Primary evidence used

- **S1 — Treasury:** “Daily Treasury Par Yield Curve Rates,” November 9, 2026 row, 10-year column: 4.88%. [Official data](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- **S2 — Aswath Damodaran/NYU Stern:** “Equity Risk Premiums,” November 1, 2026 implied ERP, trailing 12 months with adjusted payout: 4.41%. [Source](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), ERP section.
- **S3 — SEC/FIS:** Form 10-Q for September 30, 2026, filing 000113689326000063. [Filing](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), balance sheet p. 2; earnings p. 3; acquisition Notes 2–3, pp. 8–13; revenue Note 4, pp. 14–16; debt Note 7, pp. 19–21; segment Note 11, pp. 26–31; MD&A pp. 32–43.
- **S4 — FIS:** “Third Quarter 2026 Earnings Presentation.” [Presentation](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418), pp. 5–8, 15–24 and 29–36.
- **S5 — SEC/FIS:** Form 10-K for 2025. [Filing](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), statements pp. 52–55 and segment/cash-flow notes pp. 73–75 and 92–96.
- **S6 — Federal Reserve:** October 28, 2026 FOMC statement, reaffirming the 2% inflation objective. [Statement](https://www.federalreserve.gov/newsevents/pressreleases/monetary20261028a.htm), monetary-policy decision and inflation discussion.
- **S7 — FIS:** “Sale of a Majority Stake of Worldpay at $18.5B.” [Transaction presentation](https://www.investor.fisglobal.com/static-files/0a8c1fab-f2b3-46e2-ab5f-a1ad156d7244), pp. 5 and 8: 9.8x adjusted EBITDA precedent and intended debt reduction.
- **S8 — FIS:** “FIS Reports Third Quarter 2026 Results,” November 4, 2026. [Release](https://fisglobal.gcs-web.com/news-releases/news-release-details/fis-reports-third-quarter-2026-results), “Third Quarter 2026 Financial Results,” “Strategic Portfolio Review,” and “Full-Year 2026 Outlook.”

## Rate and opening balance sheet

**D:** `r = 0.0488 + 0.0441 = 0.0929`, with no intermediate rounding. Only these two terms enter the hurdle rate.

At September 30, 2026:

- Debt is $3,904 short-term borrowings plus $16,865 long-term debt including current maturities, or **$20,769**.
- Common book equity is **$16,228**.
- Excess cash is the research-stage **$140** judgment.
- Opening invested capital is therefore **$36,857**.
- Operating working capital is **$1,904**, comprising `(2,357 trade receivables + 247 other receivables + 1,294 prepaids) − (2,361 operating payables + 939 deferred revenue) + 1,306 deferred contract costs`. Settlement and financing balances are excluded.
- Opening long-lived operating assets are the residual **$34,953**.

The TTM book operating-return proxy is:

\[
\frac{\$2{,}119\ operating\ income \times (1-20\%)}{\$36{,}857}
=4.60\%.
\]

This is below `r`. A historical 2023–2025 incremental-return calculation is not economically meaningful: normalized NOPAT increased about $232.3 while policy net investment was negative $145 because acquisition amortization exceeded capex. Its signed ratio is −160.2%, illustrating why that period cannot anchor terminal RONIC.

## Period 1 construction

P1 ends November 10, 2027. The common revenue reference is:

- FY2026 guidance midpoint: `(13,445 + 13,505) / 2 = 13,475`.
- Less 9M2026 actual revenue of 10,126 gives implied Q4 revenue of 3,349.
- The 51 post-valuation-date days of the 92-day quarter contribute **1,856.5**.
- FY2027 preliminary growth midpoint is 0.25%, implying 13,508.7; the first 314 days contribute **11,621.2**.
- P1 reference revenue is therefore **13,477.7**.

The five outcome columns below constitute the required P1 table for each outcome.

| Metric | Company guidance or derived P1 reference | Latest Q3 annualized run rate | Management target/contract evidence | O1 | O2 | O3 | O4 | O5 |
|---|---:|---:|---|---:|---:|---:|---:|---:|
| Revenue | 13,477.7 derived | 13,816 | FY2027 pro-forma growth −0.5% to +1.0%; delayed implementations largely expected through Q3 2027 | 13,600 | 13,480 | 13,480 | 13,100 | 12,800 |
| GAAP EBITDA margin | Management does not guide GAAP EBITDA margin | 38.65% | Adjusted margin 40.4%–41.5%, derived from FY2026 41.4%–41.5% and FY2027 change of −100 to 0 bp | 37.5% | 37.0% | 37.0% | 35.0% | 33.0% |
| Capex, including financed additions | No total P1 guidance | 1,444 | Security spending raises investment needs; no complete dollar target | 1,428 | 1,415 | 1,415 | 1,441 | 1,408 |
| Total D&A | Management’s approximately 11.5% non-GAAP assumption implies about 1,550 | 2,700 | 2027 assumption excludes separately presented purchase-accounting amortization | 2,584 | 2,561 | 2,561 | 2,489 | 2,432 |
| Tax rate; expense | 12.0%–12.5% | 20.0% | 2027 adjusted effective-tax target | 12.25%; 209 | 12.25%; 198 | 12.25%; 198 | 12.25%; 158 | 12.25%; 105 |

Justifications for differences required by the prompt:

- O4 revenue is 2.8% below the P1 reference and O5 is 5.0% below it. These are direct consequences of their client-loss and distress mechanisms.
- O5’s 33.0% EBITDA margin is 14.6% below Q3’s GAAP run rate, reflecting remediation, customer loss and operating disruption.
- Total D&A is 57%–67% above management’s approximately 11.5% assumption because the policy schedule includes purchase-accounting amortization. Q3 total D&A was $675 million, while FIS’s reconciliation separately identified $320 million of purchase amortization.
- The 12.25% tax assumption is materially below Q3’s 20% GAAP rate but is the midpoint of management’s explicit FY2027 target.
- No outcome’s revenue, capex or total D&A is more than 10% from the corresponding Q3 annualized run rate.

The latest balance sheet predates the valuation date by 41 days. No undisclosed October 1–November 10 operating cash is invented. The October 20 prepaid sale’s gross proceeds exceeded $100 million, but net proceeds, taxes and resulting cash or debt balances were not disclosed, so they are not added. All receipts and expenditures after November 10 are included in P1.

## Assumption register

| Assumption | Definition, units and period | Value and outcomes | Evidence and uncertainty |
|---|---|---|---|
| Revenue base | P1 segment revenue, USDm | O1: 10,000 Banking, 3,330 CM, 270 Corporate. O2/O3: 9,900, 3,310, 270. O4: 9,600, 3,230, 270. O5: 9,380, 3,150, 270 | **D/J.** Anchored to 2025 pro-forma segment revenue, 9M2026 results and 2027 guidance in S4 pp. 16–24. |
| Segment growth | Annual pricing, accounts, transaction volume, conversions and mix, P2–P10 | O1 Banking 3.0%–4.8%, CM 3.0%–5.0%. O2 Banking 2.5%–3.0%, CM 2.5%–3.5%. O3 follows O2 through sale, then CM is zero. O4 contracts before a 0.5% P10 recovery. O5 stops at P2 | **J.** FIS does not disclose enough price and unit quantities to forecast price × volume independently. Recurring revenue, accounts, transaction growth and implementation evidence in S4 pp. 5–8 and 21–24 are used as drivers. |
| GAAP EBITDA margin | Revenue less cash operating costs, including SBC and recurring transformation expense | O1 37.5%→40.2%→39.5%; O2 37.0%→37.5%; O3 post-sale 33.0%→38.0%; O4 35.0%→28.0%→30.0%; O5 33.0% in P1 | **D/J.** Q3 GAAP EBITDA was operating income 660 plus total D&A 675, or 38.65%. Adjusted margin was 42.9%. S3 pp. 3 and 28; S4 pp. 14–18. |
| SBC | Expense inside operating margins and net income | Approximately the historical 1.5% revenue burden is retained implicitly; no addback in any outcome | **J based on S3/S5.** TTM SBC/revenue was 1.48%. |
| D&A | Total reported D&A/revenue, including purchase accounting | Generally 19.0% in P1, fading to 8.5% in P10 | **D/J.** Historical total D&A/revenue was 17.2%–20.0%; Issuer customer intangibles have ten-year lives and software seven-year lives. S3 Note 3, pp. 12–13. |
| Capex | Cash and financed additions/revenue | 10.5%–11.0% near term; 9.0% O1/O2, 9.2% O3 and 9.3% O4 by P10 | **D/J.** Five-year history was 8.5%–11.0%; Q3 including financed assets annualizes to $1.444 billion. S3 Note 11; S5 cash flows. |
| Working-capital investment | Net cash investment including contract assets, as % revenue | O1 4.0%→0.6%; O2 4.0%→0.7%; O3 4.0%→0.6%; O4 4.5%→0.3%; O5 4.0% in P1 | **J.** FY2025 was 4.78% and TTM 7.74%, but management expects optimization. S3 cash flow and MD&A; S4 p. 18. |
| Other reinvestment | Cash not already in NI, D&A, capex or WC | O1 allocates the full $834 contingent-consideration bound through P7; O2 $200; O3 $50 before sale; O4 $1,350 remediation/contract-asset investment; O5 $1,950 emergency remediation | **J bounded by S3 Note 3, pp. 12–13.** The contingent payout can range from zero to $834 through Q2 2033. O4/O5 amounts are judgments rather than sourced commitments. |
| Financing share | Net borrowing / net investment | `L = 56.3502%` in O1–O4; 0% after financing failure in O5 | **D/J.** The common share follows the required rule. O5’s zero is intrinsic to its refinancing-failure mechanism. |
| Interest | Rate on opening debt | 3.9% P1, 4.3% P2, 4.8% P3 and 5.2% thereafter; O5 4.5% before event | **S/J.** Current effective cost is 3.9%; substantial debt matures in 2027–2029, and revolver pricing rises with credit risk. S3 Note 7 and p. 41. |
| Tax | Effective rate on positive pretax earnings | 12.25% P1, fading to 18% by P7 | **S/J.** 12%–12.5% is management’s FY2027 target. The fade recognizes expiration of acquisition tax benefits but remains below the U.S. statutory rate. S4 p. 18. |
| Terminal growth | Nominal perpetuity growth | O1 3.0%; O2/O3 2.5%; O4 0.5%; none for O5 | **J.** Compared with the Federal Reserve’s 2% inflation objective in S6. O1 includes modest real growth; O4 assumes continued erosion. |
| O3 consideration | Net Capital Markets sale receipt | 9.8× P2 segment EBITDA × 90% = $15,712 | **J anchored to S7.** The 9.8× Worldpay transaction is a primary precedent, not a Capital Markets appraisal. The 10% tax/cost deduction is a judgment. |
| O5 recovery | Recovery for current common | Zero | **J.** The modeled pre-event owner funding is negative and $20.769 billion of debt is senior to common. |
| Shares | Diluted count | 516.470244 million, constant | **D from S3**, cover and Note 10. No buyback accretion. |
| Excess assets | Added once to equity value | $140 in O1–O4; consumed in O5 | **D/J.** $740 cash less $600 minimum operating balance. Income on the $140 is excluded from forecasts. |

## O1 — Platform compounding

Recurring implementations and Issuer cross-sell lift segment revenue, both synergy targets are reached in P4, and GAAP EBITDA margin expands before fading. Owner cash is 13.0% of revenue in P1, 14.6% in P4 and 20.7% in P10 after net borrowing.

### Income schedule

| P | End | Banking rev. | CM rev. | Corporate | Revenue | EBITDA | D&A | Operating income | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 10,000 | 3,330 | 270 | 13,600 | 5,100 | 2,584 | 2,516 | 810 | 209 | 1,497 |
| 2 | 2028-11-10 | 10,400 | 3,480 | 230 | 14,109 | 5,362 | 2,610 | 2,751 | 878 | 244 | 1,630 |
| 3 | 2029-11-10 | 10,889 | 3,654 | 207 | 14,749 | 5,678 | 2,581 | 3,097 | 965 | 299 | 1,834 |
| 4 | 2030-11-10 | 11,411 | 3,837 | 196 | 15,444 | 6,023 | 2,548 | 3,475 | 1,030 | 367 | 2,078 |
| 5 | 2031-11-10 | 11,925 | 4,009 | 196 | 16,130 | 6,371 | 2,420 | 3,952 | 1,018 | 469 | 2,465 |
| 6 | 2032-11-10 | 12,402 | 4,170 | 196 | 16,768 | 6,707 | 2,264 | 4,443 | 1,009 | 584 | 2,851 |
| 7 | 2033-11-10 | 12,861 | 4,328 | 196 | 17,385 | 6,989 | 2,086 | 4,903 | 1,001 | 702 | 3,200 |
| 8 | 2034-11-10 | 13,298 | 4,479 | 196 | 17,974 | 7,190 | 1,887 | 5,302 | 996 | 775 | 3,531 |
| 9 | 2035-11-10 | 13,724 | 4,623 | 196 | 18,543 | 7,380 | 1,724 | 5,656 | 994 | 839 | 3,822 |
| 10 | 2036-11-10 | 14,135 | 4,761 | 196 | 19,093 | 7,542 | 1,623 | 5,919 | 997 | 886 | 4,036 |

### Owner-cash bridge

| P | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,497 | 2,584 | 1,428 | 544 | 0 | −345 | 1,764 | 1,614 |
| 2 | 1,630 | 2,610 | 1,481 | 494 | 50 | −330 | 1,885 | 1,578 |
| 3 | 1,834 | 2,581 | 1,519 | 442 | 100 | −293 | 2,061 | 1,579 |
| 4 | 2,078 | 2,548 | 1,560 | 386 | 200 | −227 | 2,254 | 1,580 |
| 5 | 2,465 | 2,420 | 1,581 | 323 | 200 | −178 | 2,603 | 1,669 |
| 6 | 2,851 | 2,264 | 1,593 | 252 | 150 | −152 | 2,968 | 1,742 |
| 7 | 3,200 | 2,086 | 1,617 | 209 | 84 | −100 | 3,277 | 1,759 |
| 8 | 3,531 | 1,887 | 1,636 | 162 | 50 | −22 | 3,549 | 1,744 |
| 9 | 3,822 | 1,724 | 1,669 | 130 | 0 | 42 | 3,790 | 1,704 |
| 10 | 4,036 | 1,623 | 1,718 | 115 | 0 | 118 | 3,945 | 1,623 |

### Operating balance sheet

| P | Working capital | Long-lived operating assets | Invested capital | Debt | Common operating capital | Debt/EBITDA |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,448 | 33,797 | 36,245 | 20,424 | 15,821 | 4.00x |
| 2 | 2,942 | 32,718 | 35,660 | 20,095 | 15,566 | 3.75x |
| 3 | 3,384 | 31,756 | 35,141 | 19,802 | 15,339 | 3.49x |
| 4 | 3,770 | 30,968 | 34,738 | 19,575 | 15,163 | 3.25x |
| 5 | 4,093 | 30,329 | 34,422 | 19,397 | 15,025 | 3.04x |
| 6 | 4,345 | 29,808 | 34,153 | 19,245 | 14,908 | 2.87x |
| 7 | 4,553 | 29,423 | 33,976 | 19,146 | 14,831 | 2.74x |
| 8 | 4,715 | 29,221 | 33,936 | 19,123 | 14,813 | 2.66x |
| 9 | 4,845 | 29,166 | 34,010 | 19,165 | 14,845 | 2.60x |
| 10 | 4,959 | 29,261 | 34,220 | 19,283 | 14,937 | 2.56x |

### Partition tests

O5 restructuring and O3 separation flags are zero throughout. The O4 causal-erosion and three-period-decline tests are also zero.

| P | Recurring revenue / growth | Growth ≥4% | Two consecutive ≥4% | Cost synergy ≥125 | Revenue synergy ≥45 | Leverage / ≤2.8 |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10,950 / 0.0% | 0 | 0 | 0 | 0 | 4.00x / 0 |
| 2 | 11,410 / 4.2% | 1 | 0 | 0 | 0 | 3.75x / 0 |
| 3 | 11,935 / 4.6% | 1 | 1 | 0 | 0 | 3.49x / 0 |
| 4 | 12,472 / 4.5% | 1 | 1 | 1 | 1 | 3.25x / 0 |
| 5 | 13,008 / 4.3% | 1 | n.a. | 1 | 1 | 3.04x / 0 |
| 6 | 13,528 / 4.0% | 1 | n.a. | 1 | 1 | 2.87x / 0 |
| 7 | 14,029 / 3.7% | 0 | n.a. | 1 | 1 | 2.74x / 1 |
| 8 | 14,506 / 3.4% | 0 | n.a. | 1 | 1 | 2.66x / 1 |
| 9 | 14,970 / 3.2% | 0 | n.a. | 1 | 1 | 2.60x / 1 |
| 10 | 15,419 / 3.0% | 0 | n.a. | 1 | 1 | 2.56x / 1 |

### Terminal and valuation

Terminal-year revenue is $19,666, EBITDA margin 39.5%, D&A $1,672, capex $1,770, working-capital investment $149 and other reinvestment $59. Net investment is $306, owner cash $4,043 and the terminal reinvestment rate is 6.1%. `g/reinvestment rate` gives 49.0% RONIC; the balance-sheet change gives 47.6%.

- Explicit-period PV: **$16,591**
- Terminal-value PV: **$26,441**
- Excess assets: **$140**
- Unfloored equity value: **$43,172**
- Per-share value: **$83.59**
- Mechanical value with all net-borrowing terms removed: **$83.68**
- Rate sensitivity: **$100.83 at 8.29%; $71.14 at 10.29%**
- Holding P5 EBITDA, D&A, capex and WC ratios through P10: **$74.91**

## O2 — Sticky plateau

Most delayed implementations convert, but recurring growth remains below the O1 test and revenue synergies stop at $40 million. Owner cash is 12.5% of revenue in P1, 13.1% in P4 and 18.5% in P10 after financing.

### Income schedule

| P | End | Banking rev. | CM rev. | Corporate | Revenue | EBITDA | D&A | Operating income | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 9,900 | 3,310 | 270 | 13,480 | 4,988 | 2,561 | 2,426 | 810 | 198 | 1,418 |
| 2 | 2028-11-10 | 10,177 | 3,426 | 230 | 13,833 | 5,049 | 2,559 | 2,490 | 878 | 209 | 1,402 |
| 3 | 2029-11-10 | 10,483 | 3,546 | 207 | 14,235 | 5,267 | 2,491 | 2,776 | 964 | 254 | 1,558 |
| 4 | 2030-11-10 | 10,797 | 3,659 | 196 | 14,652 | 5,451 | 2,418 | 3,033 | 1,029 | 301 | 1,704 |
| 5 | 2031-11-10 | 11,099 | 3,769 | 196 | 15,065 | 5,649 | 2,260 | 3,390 | 1,015 | 380 | 1,995 |
| 6 | 2032-11-10 | 11,399 | 3,875 | 196 | 15,470 | 5,832 | 2,088 | 3,744 | 1,004 | 466 | 2,274 |
| 7 | 2033-11-10 | 11,695 | 3,979 | 196 | 15,871 | 5,999 | 1,904 | 4,095 | 995 | 558 | 2,542 |
| 8 | 2034-11-10 | 11,988 | 4,079 | 196 | 16,263 | 6,147 | 1,708 | 4,440 | 991 | 621 | 2,828 |
| 9 | 2035-11-10 | 12,287 | 4,181 | 196 | 16,664 | 6,282 | 1,550 | 4,733 | 991 | 673 | 3,068 |
| 10 | 2036-11-10 | 12,595 | 4,285 | 196 | 17,076 | 6,403 | 1,451 | 4,952 | 995 | 712 | 3,245 |

### Owner-cash bridge

| P | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,418 | 2,561 | 1,415 | 539 | 0 | −342 | 1,683 | 1,540 |
| 2 | 1,402 | 2,559 | 1,452 | 484 | 25 | −337 | 1,663 | 1,392 |
| 3 | 1,558 | 2,491 | 1,466 | 427 | 50 | −309 | 1,797 | 1,377 |
| 4 | 1,704 | 2,418 | 1,480 | 381 | 75 | −271 | 1,914 | 1,342 |
| 5 | 1,995 | 2,260 | 1,506 | 331 | 50 | −210 | 2,157 | 1,384 |
| 6 | 2,274 | 2,088 | 1,516 | 278 | 0 | −166 | 2,403 | 1,410 |
| 7 | 2,542 | 1,904 | 1,524 | 238 | 0 | −80 | 2,604 | 1,398 |
| 8 | 2,828 | 1,708 | 1,529 | 195 | 0 | 9 | 2,821 | 1,386 |
| 9 | 3,068 | 1,550 | 1,533 | 150 | 0 | 75 | 3,010 | 1,353 |
| 10 | 3,245 | 1,451 | 1,537 | 120 | 0 | 115 | 3,155 | 1,298 |

### Operating balance sheet

| P | Working capital | Long-lived operating assets | Invested capital | Debt | Common operating capital | Debt/EBITDA |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,443 | 33,807 | 36,250 | 20,427 | 15,823 | 4.10x |
| 2 | 2,927 | 32,726 | 35,653 | 20,091 | 15,562 | 3.98x |
| 3 | 3,354 | 31,751 | 35,105 | 19,782 | 15,323 | 3.76x |
| 4 | 3,735 | 30,888 | 34,623 | 19,510 | 15,113 | 3.58x |
| 5 | 4,067 | 30,185 | 34,251 | 19,301 | 14,951 | 3.42x |
| 6 | 4,345 | 29,612 | 33,958 | 19,135 | 14,822 | 3.28x |
| 7 | 4,583 | 29,231 | 33,815 | 19,055 | 14,760 | 3.18x |
| 8 | 4,778 | 29,053 | 33,831 | 19,064 | 14,767 | 3.10x |
| 9 | 4,928 | 29,036 | 33,964 | 19,139 | 14,825 | 3.05x |
| 10 | 5,048 | 29,121 | 34,169 | 19,254 | 14,915 | 3.01x |

### Partition tests

O5, O3 and O4 tests remain false. O2 is the residual because growth, revenue synergy and P4 leverage fail O1.

| P | Recurring revenue / growth | Two consecutive ≥4% | Cost synergy ≥125 | Revenue synergy ≥45 | Leverage / ≤2.8 |
|---:|---:|---:|---:|---:|---:|
| 1 | 10,850 / 0.0% | 0 | 0 | 0 | 4.10x / 0 |
| 2 | 11,176 / 3.0% | 0 | 0 | 0 | 3.98x / 0 |
| 3 | 11,533 / 3.2% | 0 | 0 | 0 | 3.76x / 0 |
| 4 | 11,937 / 3.5% | 0 | 0 | 0 | 3.58x / 0 |
| 5 | 12,331 / 3.3% | n.a. | 1 | 0 | 3.42x / 0 |
| 6 | 12,701 / 3.0% | n.a. | 1 | 0 | 3.28x / 0 |
| 7 | 13,056 / 2.8% | n.a. | 1 | 0 | 3.18x / 0 |
| 8 | 13,396 / 2.6% | n.a. | 1 | 0 | 3.10x / 0 |
| 9 | 13,731 / 2.5% | n.a. | 1 | 0 | 3.05x / 0 |
| 10 | 14,074 / 2.5% | n.a. | 1 | 0 | 3.01x / 0 |

### Terminal and valuation

Terminal revenue is $17,503, EBITDA margin 37.5%, D&A $1,488, capex $1,575, working-capital investment $126 and other reinvestment $35. Net investment is $249, owner cash $3,233 and the reinvestment rate is 6.0%. Implied RONIC is 41.8%; balance-sheet RONIC is 40.8%.

- Explicit-period PV: **$13,879**
- Terminal-value PV: **$19,583**
- Excess assets: **$140**
- Unfloored equity value: **$33,602**
- Per-share value: **$65.06**
- Value with net borrowing removed: **$65.76**
- Rate sensitivity: **$77.27 at 8.29%; $56.03 at 10.29%**
- P5 ratios held through P10: **$57.76**

## O3 — Portfolio separation

The representative path sells all Capital Markets at the end of P2. P2 CM revenue is 26.0% of valuation-date pro-forma revenue, exceeding the 15% partition threshold.

P2 CM EBITDA is $3,426 × 52% = $1,782. At 9.8×, gross enterprise consideration is approximately $17,464; after the 10% tax/transaction-cost judgment, the net receipt is **$15,712**.

### Income schedule

| P | End | Banking rev. | CM rev. | Corporate | Revenue | EBITDA | D&A | Operating income | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 9,900 | 3,310 | 270 | 13,480 | 4,988 | 2,561 | 2,426 | 810 | 198 | 1,418 |
| 2 | 2028-11-10 | 10,177 | 3,426 | 230 | 13,833 | 5,049 | 2,559 | 2,490 | 878 | 209 | 1,402 |
| 3 | 2029-11-10 | 10,483 | 0 | 207 | 10,689 | 3,527 | 1,817 | 1,710 | 540 | 164 | 1,006 |
| 4 | 2030-11-10 | 10,797 | 0 | 196 | 10,993 | 3,738 | 1,759 | 1,979 | 574 | 211 | 1,194 |
| 5 | 2031-11-10 | 11,099 | 0 | 196 | 11,296 | 3,953 | 1,694 | 2,259 | 564 | 271 | 1,424 |
| 6 | 2032-11-10 | 11,399 | 0 | 196 | 11,595 | 4,174 | 1,623 | 2,551 | 554 | 339 | 1,657 |
| 7 | 2033-11-10 | 11,695 | 0 | 196 | 11,892 | 4,400 | 1,486 | 2,913 | 546 | 426 | 1,942 |
| 8 | 2034-11-10 | 11,988 | 0 | 196 | 12,184 | 4,569 | 1,340 | 3,229 | 540 | 484 | 2,204 |
| 9 | 2035-11-10 | 12,287 | 0 | 196 | 12,484 | 4,719 | 1,186 | 3,533 | 539 | 539 | 2,455 |
| 10 | 2036-11-10 | 12,595 | 0 | 196 | 12,791 | 4,861 | 1,087 | 3,773 | 541 | 582 | 2,651 |

### Owner-cash and sale bridge

| P | Net income | + D&A | − Capex | − WC | − Other | + Sale receipt | + Net borrowing | Total common cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,418 | 2,561 | 1,415 | 539 | 0 | 0 | −342 | 1,683 | 1,540 |
| 2 | 1,402 | 2,559 | 1,452 | 484 | 50 | 15,712 | −9,177 | 8,510 | 7,125 |
| 3 | 1,006 | 1,817 | 1,122 | 321 | 0 | 0 | −211 | 1,170 | 896 |
| 4 | 1,194 | 1,759 | 1,132 | 275 | 0 | 0 | −198 | 1,348 | 945 |
| 5 | 1,424 | 1,694 | 1,141 | 226 | 0 | 0 | −185 | 1,567 | 1,005 |
| 6 | 1,657 | 1,623 | 1,148 | 186 | 0 | 0 | −163 | 1,784 | 1,047 |
| 7 | 1,942 | 1,486 | 1,153 | 155 | 0 | 0 | −101 | 2,019 | 1,084 |
| 8 | 2,204 | 1,340 | 1,157 | 122 | 0 | 0 | −34 | 2,231 | 1,096 |
| 9 | 2,455 | 1,186 | 1,161 | 100 | 0 | 0 | 42 | 2,423 | 1,089 |
| 10 | 2,651 | 1,087 | 1,177 | 77 | 0 | 0 | 94 | 2,578 | 1,060 |

The P2 policy owner-cash bridge before the separately valued sale receipt is negative $7,202; adding $15,712 sale consideration gives $8,510. The $9,177 negative net-borrowing term is sale-funded debt repayment and prevents the proceeds from being counted twice.

### Operating balance sheet

| P | Working capital | Long-lived operating assets | Invested capital | Debt | Common operating capital | Debt/EBITDA |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,443 | 33,807 | 36,250 | 20,427 | 15,823 | 4.10x |
| 2 | 2,927 | 17,038 | 19,966 | 11,251 | 8,715 | 2.23x |
| 3 | 3,248 | 16,343 | 19,591 | 11,040 | 8,552 | 3.13x |
| 4 | 3,523 | 15,717 | 19,240 | 10,842 | 8,398 | 2.90x |
| 5 | 3,749 | 15,163 | 18,912 | 10,657 | 8,255 | 2.70x |
| 6 | 3,934 | 14,688 | 18,622 | 10,494 | 8,129 | 2.51x |
| 7 | 4,089 | 14,355 | 18,444 | 10,393 | 8,051 | 2.36x |
| 8 | 4,211 | 14,172 | 18,383 | 10,359 | 8,024 | 2.27x |
| 9 | 4,311 | 14,147 | 18,458 | 10,401 | 8,057 | 2.20x |
| 10 | 4,387 | 14,237 | 18,624 | 10,495 | 8,129 | 2.16x |

### Partition tests

| P | Restructuring | Removed revenue / ≥15% | Recurring revenue / growth | Three-period nonpositive | Erosion cause | P10 below peak |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0.0% / 0 | 10,850 / 0.0% | 0 | 0 | 0 |
| 2 | 0 | 26.0% / 1 | 11,176 / 3.0% | 0 | 0 | 0 |
| 3 | 0 | 26.0% / 1 | 8,773 / −21.5% | 1 | 0 | 0 |
| 4 | 0 | 26.0% / 1 | 9,036 / 3.0% | 1 | 0 | 0 |
| 5 | 0 | 26.0% / 1 | 9,307 / 3.0% | 0 | 0 | 0 |
| 6 | 0 | 26.0% / 1 | 9,568 / 2.8% | 0 | 0 | 0 |
| 7 | 0 | 26.0% / 1 | 9,826 / 2.7% | 0 | 0 | 0 |
| 8 | 0 | 26.0% / 1 | 10,072 / 2.5% | 0 | 0 | 0 |
| 9 | 0 | 26.0% / 1 | 10,323 / 2.5% | 0 | 0 | 0 |
| 10 | 0 | 26.0% / 1 | 10,581 / 2.5% | 0 | 0 | 1 |

The recurring-revenue decline is mechanically caused by the sale, not by client erosion; the causal O4 test therefore remains false. O3 also has precedence over O4.

### Terminal and valuation

Terminal revenue is $13,111, EBITDA margin 38.0%, D&A $1,114, capex $1,206, WC investment $110 and other reinvestment $26. Net investment is $228 and owner cash $2,625. Terminal reinvestment rate is 7.2%, implied RONIC 34.8% and balance-sheet RONIC 34.0%.

- Explicit-period PV, including net separation receipt: **$16,887**
- Terminal-value PV: **$15,900**
- Excess assets: **$140**
- Unfloored equity value: **$32,927**
- Per-share value: **$63.75**
- Value with net borrowing removed: **$78.75**; this is mechanical and leaves sale-funded debt repayment out while retaining the sale receipt
- Rate sensitivity: **$73.83 at 8.29%; $56.26 at 10.29%**
- P5 ratios held through P10: **$53.66**

## O4 — Client erosion

Recurring revenue contracts persistently, remediation spending is required and fixed security/platform investment produces negative operating leverage. Financing still uses common `L` because the current facilities and investment-grade access are the only lender support established by primary evidence; the model does not assume lenders withdraw incremental funding before an actual O5 event.

### Income schedule

| P | End | Banking rev. | CM rev. | Corporate | Revenue | EBITDA | D&A | Operating income | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 9,600 | 3,230 | 270 | 13,100 | 4,585 | 2,489 | 2,096 | 810 | 158 | 1,128 |
| 2 | 2028-11-10 | 9,504 | 3,198 | 230 | 12,931 | 4,267 | 2,392 | 1,875 | 889 | 128 | 858 |
| 3 | 2029-11-10 | 9,361 | 3,134 | 207 | 12,702 | 3,938 | 2,223 | 1,715 | 988 | 102 | 625 |
| 4 | 2030-11-10 | 9,174 | 3,055 | 196 | 12,426 | 3,603 | 2,050 | 1,553 | 1,066 | 73 | 414 |
| 5 | 2031-11-10 | 8,945 | 2,979 | 196 | 12,120 | 3,394 | 1,818 | 1,576 | 1,061 | 82 | 432 |
| 6 | 2032-11-10 | 8,766 | 2,919 | 196 | 11,882 | 3,327 | 1,604 | 1,723 | 1,058 | 113 | 552 |
| 7 | 2033-11-10 | 8,634 | 2,876 | 196 | 11,706 | 3,336 | 1,405 | 1,932 | 1,056 | 158 | 718 |
| 8 | 2034-11-10 | 8,548 | 2,847 | 196 | 11,591 | 3,361 | 1,217 | 2,144 | 1,055 | 196 | 893 |
| 9 | 2035-11-10 | 8,505 | 2,833 | 196 | 11,534 | 3,403 | 1,073 | 2,330 | 1,056 | 229 | 1,045 |
| 10 | 2036-11-10 | 8,548 | 2,847 | 196 | 11,591 | 3,477 | 985 | 2,492 | 1,058 | 258 | 1,176 |

### Owner-cash bridge

| P | Net income | + D&A | − Capex | − WC | − Other reinvestment | + Net borrowing | Owner cash | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,128 | 2,489 | 1,441 | 590 | 300 | −89 | 1,198 | 1,096 |
| 2 | 858 | 2,392 | 1,422 | 517 | 300 | −86 | 924 | 774 |
| 3 | 625 | 2,223 | 1,372 | 445 | 250 | −88 | 693 | 531 |
| 4 | 414 | 2,050 | 1,305 | 373 | 200 | −97 | 489 | 343 |
| 5 | 432 | 1,818 | 1,248 | 303 | 150 | −66 | 483 | 310 |
| 6 | 552 | 1,604 | 1,200 | 238 | 100 | −37 | 581 | 341 |
| 7 | 718 | 1,405 | 1,159 | 176 | 50 | −11 | 727 | 390 |
| 8 | 893 | 1,217 | 1,124 | 116 | 0 | 13 | 883 | 434 |
| 9 | 1,045 | 1,073 | 1,096 | 58 | 0 | 45 | 1,009 | 454 |
| 10 | 1,176 | 985 | 1,078 | 35 | 0 | 72 | 1,120 | 461 |

### Operating balance sheet

| P | Working capital | Long-lived operating assets | Invested capital | Debt | Common operating capital | Debt/EBITDA |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,494 | 34,205 | 36,699 | 20,680 | 16,019 | 4.51x |
| 2 | 3,011 | 33,535 | 36,546 | 20,594 | 15,952 | 4.83x |
| 3 | 3,455 | 32,934 | 36,389 | 20,506 | 15,884 | 5.21x |
| 4 | 3,828 | 32,389 | 36,217 | 20,408 | 15,809 | 5.66x |
| 5 | 4,131 | 31,969 | 36,100 | 20,342 | 15,758 | 5.99x |
| 6 | 4,369 | 31,665 | 36,034 | 20,305 | 15,729 | 6.10x |
| 7 | 4,544 | 31,469 | 36,013 | 20,294 | 15,720 | 6.08x |
| 8 | 4,660 | 31,376 | 36,037 | 20,307 | 15,730 | 6.04x |
| 9 | 4,718 | 31,399 | 36,117 | 20,352 | 15,765 | 5.98x |
| 10 | 4,753 | 31,492 | 36,245 | 20,424 | 15,821 | 5.87x |

### Partition tests

O5 and O3 remain false. The company-cause flag is 1 by assumption because this outcome specifically represents deconversions, competitive replacement, insourcing or failed implementation.

| P | Recurring revenue / growth | Three-period CAGR ≤0 | Cause flag | P10 below peak | O4 test complete |
|---:|---:|---:|---:|---:|---:|
| 1 | 10,350 / 0.0% | 0 | 1 | 0 | 0 |
| 2 | 10,247 / −1.0% | 0 | 1 | 0 | 0 |
| 3 | 10,042 / −2.0% | 1 | 1 | 0 | 0 |
| 4 | 9,791 / −2.5% | 1 | 1 | 0 | 0 |
| 5 | 9,595 / −2.0% | 1 | 1 | 0 | 0 |
| 6 | 9,451 / −1.5% | 1 | 1 | 0 | 0 |
| 7 | 9,356 / −1.0% | 1 | 1 | 0 | 0 |
| 8 | 9,356 / 0.0% | 1 | 1 | 0 | 0 |
| 9 | 9,384 / 0.3% | 0 | 1 | 0 | 0 |
| 10 | 9,431 / 0.5% | 0 | 1 | 1 | 1 |

### Terminal and valuation

Terminal revenue is $11,649, EBITDA margin 30.0%, D&A $990, capex $1,083 and WC investment $24. Net investment is $117 and owner cash $1,132. The 5.7% reinvestment rate implies 8.8% RONIC; the balance-sheet measure is 8.7%, both below `r`.

- Explicit-period PV: **$5,133**
- Terminal-value PV: **$5,296**
- Excess assets: **$140**
- Unfloored equity value: **$10,569**
- Per-share value: **$20.46**
- Value with net borrowing removed: **$20.45**
- Rate sensitivity: **$23.34 at 8.29%; $18.20 at 10.29%**
- P5 ratios held through P10: **$14.20**

## O5 — Capital restructuring

A severe operating and capital-market shock raises the P1 interest rate to 4.5%, requires $1.950 billion of emergency reinvestment, and produces negative owner cash. A restructuring occurs at P2, after which current common is extinguished. No terminal value or excess cash is assigned.

### Pre-event schedule and common recovery

| P | End | Revenue | EBITDA | D&A | Operating income | Interest | Tax | Net income | Capex | WC | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 12,800 | 4,224 | 2,432 | 1,792 | 935 | 105 | 752 | 1,408 | 512 | 1,950 | 0 | −686 |
| 2 | 2028-11-10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 3–10 | 2029-11-10 to 2036-11-10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

At P1, invested capital is $38,295, debt $20,769 and common operating capital $17,526. These accounting balances are not recoveries. At P2 the restructuring test passes and the current-common recovery is **zero**, a judgment.

### Partition test and valuation

| P | Restructuring event | Pass | Common recovery |
|---:|---:|---:|---:|
| 1 | 0 | 0 | n.a. |
| 2 | 1 | 1 | 0 |
| 3–10 | Restructured | n.a. | 0 |

- PV of pre-event owner funding: **−$627**
- Common recovery: **$0**
- Unfloored equity value: **−$627**
- Reported value after common-equity floor: **$0.00 per share**
- No-net-borrowing and rate sensitivities: **$0.00**, because the floor binds

## Terminal-return interpretation

| Outcome | Terminal growth | Reinvestment rate | `g / reinvestment` | Balance-sheet RONIC | Comparison with `r` |
|---|---:|---:|---:|---:|---|
| O1 | 3.0% | 6.1% | 49.0% | 47.6% | Far above 9.29% |
| O2 | 2.5% | 6.0% | 41.8% | 40.8% | Far above 9.29% |
| O3 | 2.5% | 7.2% | 34.8% | 34.0% | Above 9.29% |
| O4 | 0.5% | 5.7% | 8.8% | 8.7% | Below 9.29% |
| Current book proxy | n.a. | n.a. | n.a. | 4.6% | Below 9.29% |

The high O1–O3 incremental returns are supported only by the research-stage structural switching-cost and efficient-scale moats: core systems are embedded in regulated workflows, renewal is in the high 90s, and the platform spreads security and infrastructure costs over a large installed base. They are also mechanically elevated because internally expensed personnel/product development is already inside EBITDA while purchase-accounting amortization fades.

The 72% of Issuer revenue contracted through 2029 or later is time-boxed and does not support terminal excess return. O4 assumes the switching-cost barrier erodes; its terminal return therefore falls below `r`.

## Valuation sensitivities and scenario result

| ID | Probability | Per-share value | No-net-borrowing value | `r − 100 bp` | `r + 100 bp` | P5 ratios held | Weighted contribution |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 27% | $83.59 | $83.68 | $100.83 | $71.14 | $74.91 | $22.57 |
| O2 | 53% | $65.06 | $65.76 | $77.27 | $56.03 | $57.76 | $34.48 |
| O3 | 8% | $63.75 | $78.75 | $73.83 | $56.26 | $53.66 | $5.10 |
| O4 | 10% | $20.46 | $20.45 | $23.34 | $18.20 | $14.20 | $2.05 |
| O5 | 2% | $0.00 | $0.00 | $0.00 | $0.00 | n.m. | $0.00 |
| **Scenario value** | **100%** | **$64.20** |  |  |  |  | **$64.20** |

The P5-ratio sensitivity reruns P6–P10 while holding P5 EBITDA margin, D&A/revenue, capex/revenue and working-capital-investment/revenue constant. It does not change revenue growth or probabilities.

## Limitations

- The P1 balance sheet remains the September 30 filing balance sheet because October 1–November 10 net cash, disposition taxes and debt changes were not disclosed.
- FIS does not publish sufficient price and unit data to separate every segment’s revenue into independently forecast price and volume quantities.
- O3’s asset perimeter, sale multiple, tax basis and stranded costs are unknown. The 9.8× precedent and 90% net fraction are judgments, not sourced transaction terms for Capital Markets.
- Working-capital optimization is management’s objective, not an established result. The pre-fade sensitivity shows its valuation importance.
- The model’s terminal RONIC is sensitive to purchase-amortization runoff and the classification of contract costs.
- O1’s leverage collision means the existing partition and financing rule do not map cleanly onto the same representative path. No probability was changed because a valuation-model output is not evidence for changing a probability.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 | O1 | 27% → 27% | Not modeled → $83.59 |
| M2 | O2 | 53% → 53% | Not modeled → $65.06 |
| M3 | O3 | 8% → 8% | Not modeled → $63.75 |
| M4 | O4 | 10% → 10% | Not modeled → $20.46 |
| M5 | O5 | 2% → 2% | Not modeled → $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | 27% | $83.59 |
| O2 | Sticky plateau | 53% | $65.06 |
| O3 | Portfolio separation | 8% | $63.75 |
| O4 | Client erosion | 10% | $20.46 |
| O5 | Capital restructuring | 2% | $0.00 |