Constants — `r = 9.3900% = 4.9800%` Treasury nominal 10-year par yield observed 2026-11-10 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 2026-11-10 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.4100%` Damodaran implied U.S. ERP, TTM adjusted payout, dated 2026-11-01 ([Damodaran, Data Update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date `2026-11-11`; diluted shares `1,150m`; excess assets `$40,738m`; `L = 7.2882071489% = $5,179m debt / $71,060m invested capital`; schedules are USD millions except ratios and per-share values.

# Micron Technology, Inc. (NASDAQ: MU) — Model stage

The probability-weighted scenario value is **$793.45 per share**. This is a probability-weighted set of representative paths, not a statistical expectation and not a market-price comparison.

Figures labeled:

- **Fact:** reported by a primary source.
- **Derived:** calculated from sourced inputs.
- **Judgment:** model assumption selected from the evidence without using analyst estimates, price targets, the market quote, or a reverse DCF.

Calculations were rerun with decimal arithmetic at 2026-11-11 00:52 CST in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/MU/MU-20261111T060749Z-94d2/workings/03-model-dcf.ps1).

## Sources

Sources were retrieved on 2026-11-11 between 00:10 and 00:50 CST.

| ID | Primary source | Precise locator |
|---|---|---|
| M1 | [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | 2026 table, 2026-11-10 row, 10-year column: 4.98% |
| M2 | [Aswath Damodaran, Data Update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | 2026-11-01 row, implied premium/FCFE, TTM adjusted payout: 4.41% |
| M3 | SEC, [Micron FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm), filed 2026-10-09 | Cover; MD&A pp. 55–65; financial statements pp. 67–70; Notes 9, 15–17 and 21 |
| M4 | SEC, [Micron Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/723125/000072312526000015/mu-20260528.htm) | Nine-month statements of operations, balance sheets and cash flows |
| M5 | SEC, [Micron FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/723125/000072312525000028/mu-20250828.htm) | Statements of operations and cash flows; debt and unusual-item notes |
| M6 | SEC, [Micron FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/723125/000072312524000027/mu-20240829.htm) | Statements of operations and cash flows; inventory and restructuring notes |
| M7 | SEC, [Micron FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/723125/000072312522000048/mu-20220901.htm) | FY2021–FY2022 statements; restructuring and debt notes |
| M8 | Micron, [Fiscal Q4 and FY2026 results](https://investors.micron.com/news/press-release/2026/Micron-Technology-Inc--Reports-Record-Fiscal-Fourth-Quarter-and-Full-Year-2026-Results/) | FQ4 segment results and FQ1 2027 GAAP guidance table |
| M9 | Micron, [Q3 FY2026 prepared remarks](https://investors.micron.com/static-files/631b1a32-5537-46ae-8f40-82e42fc79dfe) | Strategic customer agreements, pricing structure, cost-per-bit and capacity discussion |
| M10 | Congressional Budget Office, [long-term economic projections](https://www.cbo.gov/publication/62105) | Real GDP growth of approximately 1.8% and long-run inflation near 2% used to form terminal nominal growth |

## Model construction

### Opening operating balance sheet and financing

Invested capital is:

> PP&E + receivables + inventory + other current assets − payables − other current liabilities − customer deposits

| Input at 2026-09-03 | Amount |
|---|---:|
| PP&E | 63,310 |
| Receivables | 36,197 |
| Inventory | 10,372 |
| Other current assets | 1,067 |
| Payables/accruals | (22,605) |
| Other current liabilities | (4,386) |
| Customer deposits | (12,895) |
| **Invested capital** | **71,060** |
| Debt | 5,179 |
| **Debt share, `L`** | **7.2882071489%** |

All balance inputs are facts from M3, balance sheet and Notes 9 and 16; invested capital and `L` are derived. Customer deposits are operating funding tied to contracts, not debt. Their change is included as other identified reinvestment.

For every solvent outcome:

> Net borrowing = `L × (capex − D&A + working-capital investment + other reinvestment)`

The same formula applies in the terminal year. No outcome has evidence that lenders would provide a different capital share: the $2 billion revolver was undrawn, notes largely mature in 2032 or later, and the existing debt burden is modest. O4 and O5 therefore receive higher interest rates but not an invented higher debt share.

Owners fund any residual shortfall at `r`, with no change in shares. SBC remains an expense and is not added back.

### Valuation-date stub

The latest balance sheet is dated 2026-09-03, 69 days before the valuation date. FQ1 2027 contains approximately 91 days, so the model treats `69/91` of guided-quarter owner cash as already generated and excludes it from P1 future cash.

| Stub input | Amount |
|---|---:|
| Guided FQ1 net income: $37.84 EPS × 1,150m shares | 43,516 |
| D&A, using latest-quarter amount | 2,641 |
| Gross capex judgment: $11,500 net company target + $1,000 incentives | (12,500) |
| Working-capital investment judgment: 5% of revenue | (3,075) |
| Net borrowing at `L` | 943 |
| Full-quarter owner cash | 31,525 |
| Elapsed fraction | 69/91 |
| **Cash generated after the balance-sheet date** | **23,903** |

The `$23,903m` is added at time zero in every outcome. P1 begins with the remaining `22/91` of FQ1 2027, then Q2–Q4 2027 and `69/91` of FQ1 2028. Excess-asset income is excluded from forecast earnings.

## Period-1 checks

The company’s FQ1 guidance was revenue `$61.5bn ± $1.5bn`, gross margin `85.95%`, net PP&E capex about `$11.5bn`, EPS `$37.84 ± $1.00`, and approximately `1.15bn` diluted shares. Management also expected roughly `$25bn` first-half net capex, higher second-half capex, and approximately `15.5%` tax. Facts from M3 MD&A p. 59 and M8 guidance table.

Latest-quarter annualized revenue is `$54,229m × 4 = $216,916m`. Gross capex is `(FY2026 $30,712m − 9M $19,602m) × 4 = $44,440m`; D&A is `(FY2026 $9,503m − 9M $6,862m) × 4 = $10,564m`. The 87.13% margin comparison is the revenue-weighted Q4 segment gross-margin proxy; the company did not provide a directly comparable annualized consolidated margin in the evidence used.

| Line | O1 | O2 | O3 | O4 | O5 | Current guidance | Latest-quarter run rate | P1 target/contract context |
|---|---:|---:|---:|---:|---:|---|---:|---|
| Revenue | 264,226 | 258,753 | 243,431 | 221,938 | 198,509 | FQ1 midpoint 61,500; annualized 246,000 | 216,916 | Sequential FY2027 growth discussed; about one-fourth of $134bn RPO expected within 12 months, but RPO is not a revenue forecast |
| Gross margin | 86.57% | 85.57% | 82.57% | 70.57% | 55.57% | 85.95% | 87.13% weighted segment proxy | No full-year numerical target |
| Gross capex | 55,487 | 56,926 | 58,424 | 57,704 | 59,553 | FQ1 net capex about 11,500 | 44,440 annualized gross | First-half net capex about 25,000; second half higher |
| D&A | 13,211 | 12,938 | 14,606 | 15,536 | 15,881 | None | 10,564 annualized | None |
| Tax rate | 15.5% | 15.5% | 15.5% | 15.5% | 15.5% | 15.5% management indication | FY2026 ETR 14.8% | 15.5% |

Justifications for deviations:

- O1 and O2 revenue is respectively 7.41% and 5.18% above the annualized FQ1 guidance midpoint, and 21.81% and 19.29% above the latest-quarter run rate. Both assume continued price realization under committed output, defined-price SCAs and constrained supply. O1 additionally assumes custom-platform demand.
- O3 is 12.22% above the run rate because P1 still contains the guided shortage phase; its downturn begins in P3.
- O4 and O5 are below annualized guidance because their erosion and combined contract/demand-failure mechanisms begin during P1.
- P1 gross capex is 24.86%–34.01% above the Q4 gross run rate. This reflects the stated `$25bn` first-half net target, higher second-half spending and ongoing U.S./Asia fab construction. The company’s target is net while the model uses gross capex, so the comparison is not like-for-like.
- D&A is 22.47%–50.33% above the Q4 run rate as new PP&E begins depreciating. The larger O4/O5 D&A ratios also reflect revenue contraction against an installed fixed-asset base.
- O4 and O5 margins are more than 10% below the latest-quarter proxy because lost qualifications, SCA attrition and underutilization are their defining mechanisms.

## Assumption register

Arrays are ordered P1–P10 and are judgments unless identified as facts.

| Assumption | Value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Segment anchors | FY2026 CMBU 43,085; CDBU 37,592; MCBU 36,601; AEBU 15,886; Q4 respectively 16,283, 18,002, 13,114, 6,824 | All | Facts, M3 segment note and M8 |
| P1 quarterly sequential revenue | O1 `3/3/3/3%`; O2 `2.5/2/1.5/1.5%`; O3 `1/0/−2/−8%`; O4 `−2/−5/−8/−10%`; O5 `−5/−10/−15/−20%` | By outcome | Judgments anchored to guidance, SCA evidence and each outcome mechanism |
| Segment quarterly adjustment | CMBU +0.5pp; CDBU +1pp; MCBU −1pp; AEBU −0.5pp | All P1 | Judgment reflecting current data-center mix |
| Annual base volume/ASP, P2–P10 | O1 volume `14/12/10/8/7/6/5/4/3%`, ASP `6/5/4/3/2.5/2/1.5/1/.8%`; O2 `10/8/6/5/4/3.5/3/2.5/2%`, `2/1/0/0/0/.5/.8/1/1.5%`; O3 `10/5/3/8/8/6/4/3/2%`, `−5/−30/−28/8/6/0/0/.5/1.5%`; O4 `2/0/0/0/1/1.5/2/2/2%`, `−28/−25/0/0/0/0/0/.5/1.5%`; O5 P2 `−20%/−37.5%`, then filing | By outcome | Judgments. FY2026 DRAM/NAND ASP increased about 180%/200% and bit shipments mid-20%; history shows equally abrupt reversal risk, M3 MD&A |
| Annual segment differential | Volume CMBU/CDBU +2pp, MCBU −2pp; ASP CMBU +2pp, CDBU +1pp, MCBU −1.5pp, AEBU −1pp; fades to zero by P10 | All | Judgment reflecting data-center mix; uncertainty is high because Micron does not disclose segment bits or ASP |
| Aggregate gross-margin path | O1 `86/78/72/66/60/55/51/48/46/45%`; O2 `85/75/65/55/48/43/40/38/37/36%`; O3 `82/60/10/5/35/45/38/34/32/30%`; O4 `70/5/0/20/25/30/22.5/21.5/20.5/19.5%`; O5 `55/−20%` | By outcome | Judgments bracketed by FY2021–FY2026 reported gross margins of 37.62%, 45.18%, −9.11%, 22.35%, 39.79% and 80.72%, M3 and M5–M7 |
| Segment gross-margin spreads | CMBU −3pp, CDBU +3pp, MCBU +3pp, AEBU −2pp | All | Judgment anchored to current segment economics |
| Opex/revenue | O1 `3→5%`; O2 `3→5%`; O3 `3.5/4/6.5/7/6/5.5/5.5/5.8/6/6%`; O4 `5/8/8.5/8/8/8/8/8/8/8%`; O5 `7/12%` | By outcome | Historical fixed-cost behavior and current opex guidance; judgment |
| Gross capex/revenue | O1 `21/25/25/24/24/24/23/22/22/22%`; O2 `22/27/27/24/24/24/23/23/23/23%`; O3 `24/28/25/25/22/22/20/20/20/20%`; O4 `26/25/25/20/20/20/19/19/19/19%`; O5 `30/30%` | By outcome | FY2021–FY2026 history 23.06%–49.40% and current construction program, M3–M7 |
| D&A/revenue | O1 `5/6/6/8/8/8/9/10/10/10%`; O2 `5/7/7/9/9/9/10/10/10/10%`; O3 `6/7/15/15/12/12/11/11/11/11%`; O4 `7/15/15/15/15/15/13/13/13/13%`; O5 `8/18%` | By outcome | FY2021–FY2026 history 7.14%–49.91%; D&A lags capex |
| Tax | O1–O3 15.5% through P4, then 16/17/17/18/18.5/18.5%; O4 15.5/18/18/18/19/20/20/20/20/20%; O5 15.5/20% | By outcome | Current 15.5% indication; Singapore incentives expire through 2034 and Pillar Two applies, M3 tax note |
| SBC/revenue | O1/O2 1.0% initially, fading to 1.2%; O3 1.0%–1.6%; O4 1.2%–1.8%; O5 1.5%–2.0% | By outcome | Historical 0.96%–3.58%, M3–M7. Expensed in NI and never added back |
| Receivables/revenue | Generally 24% initially, fading to 20%; O4/O5 stress reaches 25%/30% | All | Opening AR and current revenue conversion, M3; stress ratios are judgments |
| Inventory/revenue | O1/O2 7%–8%; O3 peaks 18%; O4 peaks 20%; O5 reaches 25% | By outcome | Historical downcycle inventory behavior, M3–M7 |
| AP/revenue | 15%–16% normally; O3 up to 18%; O4 19%; O5 22% | By outcome | Judgment anchored to opening payables |
| Other CA / other CL | 1% / 3% of revenue | All | Opening balance-sheet relationship, M3 |
| Customer deposits/revenue | O1 `10/10/10/9/8/8/8/8/8/8%`; O2 `10/10/9/7/5/3/2/2/2/2%`; O3 `8/7/5/3/2/1.5/1/1/1/1%`; O4 `6/3/1/0…`; O5 `5/0` | By outcome | $12.895bn opening deposits, mainly repayable 2029–2031; M3 Note 16 |
| Interest rates | O1/O2 5.5% initially, 6% terminal; O3 5.5%–6.5%; O4 6%–7.5%; O5 6.5% then 10% | By outcome | Notes carry approximately 2.703%–6.05%; revolver is SOFR + 0.875%–1.50%, M3 Note 9. Stress premiums are judgments |
| Terminal growth | 3.8% nominal | O1–O4 | Judgment: approximately 1.8% real growth plus 2.0% inflation, M10 |
| O5 event and recovery | Default/restructuring in P2; common recovery zero | O5 | Judgment. Existing liquidity makes failure remote, but a qualifying creditor-control event is assumed to consume post-filing common value |

## O1 — Platform Lock-in

Representative mechanism: custom HBM, SOCAMM and data-center storage remain embedded across successive platforms. P1 revenue is `$264,226m`; owner cash declines from 54.70% to 21.34% as scarcity margins and time-boxed contracts fade.

**Overlap finding:** O1 also satisfies O2’s supply-tightness and SCA tests through P4. The ordered partition assigns it to O1 because the platform qualification and post-2030 coverage tests are evaluated first.

### Segment revenue

`V/A` is the base volume/ASP change; P1 shows segment-specific volume and derived ASP changes.

| P | End | V/A % | CMBU | CDBU | MCBU | AEBU | Total |
|---:|---|---|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | `15/18/0/5; 61.28/101.39/70.03/96.33` | 79,908 | 89,334 | 62,234 | 32,749 | 264,226 |
| 2 | 2028-11-10 | `14/6` | 100,109 | 110,881 | 72,839 | 39,200 | 323,030 |
| 3 | 2029-11-10 | `12/5` | 121,561 | 133,537 | 83,266 | 45,716 | 384,080 |
| 4 | 2030-11-10 | `10/4` | 142,995 | 155,967 | 92,941 | 51,922 | 443,825 |
| 5 | 2031-11-10 | `8/3` | 162,862 | 176,570 | 101,261 | 57,407 | 498,100 |
| 6 | 2032-11-10 | `7/2.5` | 182,047 | 196,417 | 109,215 | 62,654 | 550,333 |
| 7 | 2033-11-10 | `6/2` | 199,679 | 214,655 | 116,601 | 67,492 | 598,428 |
| 8 | 2034-11-10 | `5/1.5` | 214,875 | 230,424 | 123,219 | 71,753 | 640,271 |
| 9 | 2035-11-10 | `4/1` | 226,807 | 242,919 | 128,879 | 75,276 | 673,881 |
| 10 | 2036-11-10 | `3/.8` | 235,480 | 252,208 | 133,807 | 78,155 | 699,650 |

### Income statement

| P | Revenue | Gross profit | Opex | Operating income | Interest | Tax | Net income | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 264,226 | 228,729 | 7,927 | 220,802 | 285 | 34,180 | 186,337 | 2,642 |
| 2 | 323,030 | 253,688 | 10,337 | 243,351 | 466 | 37,647 | 205,238 | 3,230 |
| 3 | 384,080 | 278,481 | 13,443 | 265,038 | 695 | 40,973 | 223,370 | 3,841 |
| 4 | 443,825 | 295,063 | 16,865 | 278,198 | 977 | 42,969 | 234,251 | 4,882 |
| 5 | 498,100 | 301,161 | 19,924 | 281,237 | 1,343 | 44,783 | 235,111 | 5,479 |
| 6 | 550,333 | 305,137 | 23,114 | 282,023 | 1,704 | 47,654 | 232,665 | 6,054 |
| 7 | 598,428 | 307,796 | 26,929 | 280,866 | 2,166 | 47,379 | 231,322 | 7,181 |
| 8 | 640,271 | 310,058 | 30,093 | 279,965 | 2,538 | 49,937 | 227,490 | 7,683 |
| 9 | 673,881 | 312,829 | 33,020 | 279,809 | 2,880 | 51,232 | 225,698 | 8,087 |
| 10 | 699,650 | 317,795 | 34,982 | 282,813 | 3,238 | 51,721 | 227,854 | 8,396 |

### Owner-cash bridge and discounting

| P | NI | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | Margin | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 186,337 | 13,211 | (55,487) | (16,347) | 13,528 | 3,287 | 144,529 | 54.70% | 1.093900 | 132,122 |
| 2 | 205,238 | 19,382 | (80,758) | (1,772) | 5,880 | 4,174 | 152,144 | 47.10% | 1.196617 | 127,145 |
| 3 | 223,370 | 23,045 | (96,020) | (3,485) | 6,105 | 5,128 | 158,142 | 41.17% | 1.308980 | 120,813 |
| 4 | 234,251 | 35,506 | (106,518) | (4,353) | 1,536 | 5,381 | 165,804 | 37.36% | 1.431893 | 115,793 |
| 5 | 235,111 | 39,848 | (119,544) | (5,699) | (96) | 6,231 | 155,851 | 31.29% | 1.566347 | 99,500 |
| 6 | 232,665 | 44,027 | (132,080) | (8,236) | 4,179 | 6,713 | 147,268 | 26.76% | 1.713428 | 85,949 |
| 7 | 231,322 | 53,858 | (137,638) | (5,290) | 3,848 | 6,211 | 152,310 | 25.45% | 1.874318 | 81,262 |
| 8 | 227,490 | 64,027 | (140,860) | (4,603) | 3,347 | 5,691 | 155,094 | 24.22% | 2.050317 | 75,644 |
| 9 | 225,698 | 67,388 | (148,254) | (3,697) | 2,689 | 5,967 | 149,791 | 22.23% | 2.242842 | 66,786 |
| 10 | 227,854 | 69,965 | (153,923) | (2,835) | 2,062 | 6,175 | 149,298 | 21.34% | 2.453444 | 60,852 |

Negative other reinvestment represents deposit growth; positive presentation in the bridge is the corresponding funding benefit.

### Operating balance sheet

| P | PP&E | AR | Inventory | Other CA | AP | Other CL | Deposits | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 105,586 | 63,414 | 21,138 | 2,642 | 42,276 | 7,927 | 26,423 | 116,155 | 8,466 |
| 2 | 166,962 | 74,297 | 22,612 | 3,230 | 51,685 | 9,691 | 32,303 | 173,422 | 12,639 |
| 3 | 239,937 | 84,498 | 26,886 | 3,841 | 61,453 | 11,522 | 38,408 | 243,778 | 17,767 |
| 4 | 310,949 | 93,203 | 31,068 | 4,438 | 68,793 | 13,315 | 39,944 | 317,606 | 23,148 |
| 5 | 390,645 | 102,111 | 37,358 | 4,981 | 77,206 | 14,943 | 39,848 | 403,097 | 29,379 |
| 6 | 478,698 | 110,067 | 44,027 | 5,503 | 82,550 | 16,510 | 44,027 | 495,208 | 36,092 |
| 7 | 562,478 | 119,686 | 47,874 | 5,984 | 89,764 | 17,953 | 47,874 | 580,431 | 42,303 |
| 8 | 639,311 | 128,054 | 51,222 | 6,403 | 96,041 | 19,208 | 51,222 | 658,519 | 47,994 |
| 9 | 720,176 | 134,776 | 53,910 | 6,739 | 101,082 | 20,216 | 53,910 | 740,393 | 53,961 |
| 10 | 804,134 | 139,930 | 55,972 | 6,996 | 104,947 | 20,989 | 55,972 | 825,124 | 60,137 |

### Partition-rule tests

`D` default; `Q` successive qualified generations; `C` post-2030 coverage; `P` platform evidence; `T` supply tightness; `S` SCA performance; `E` erosion; `M` owner-cash margin. Pass `1` means the path remains consistent with the outcome under the ordered rule.

| P | End | D | Q | C% | P | T | S% | E | M% | Pass |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 0 | 1 | 35 | 0 | 1 | 100 | 0 | 54.70 | 1 |
| 2 | 2028-11-10 | 0 | 1 | 38 | 0 | 1 | 100 | 0 | 47.10 | 1 |
| 3 | 2029-11-10 | 0 | 2 | 42 | 1 | 1 | 100 | 0 | 41.17 | 1 |
| 4 | 2030-11-10 | 0 | 2 | 45 | 1 | 1 | 100 | 0 | 37.36 | 1 |
| 5 | 2031-11-10 | 0 | 3 | 48 | 1 | 1 | 98 | 0 | 31.29 | 1 |
| 6 | 2032-11-10 | 0 | 3 | 45 | 1 | 0 | 98 | 0 | 26.76 | 1 |
| 7 | 2033-11-10 | 0 | 4 | 43 | 1 | 0 | 97 | 0 | 25.45 | 1 |
| 8 | 2034-11-10 | 0 | 4 | 42 | 1 | 0 | 97 | 0 | 24.22 | 1 |
| 9 | 2035-11-10 | 0 | 5 | 41 | 1 | 0 | 96 | 0 | 22.23 | 1 |
| 10 | 2036-11-10 | 0 | 5 | 40 | 1 | 0 | 96 | 0 | 21.34 | 1 |

P7–P10 average owner-cash margin is 23.31%, above the 15% O1 threshold.

### Terminal value and valuation

| Terminal item | Amount |
|---|---:|
| Revenue | 726,237 |
| Gross margin / opex | 45.0% / 5.0% |
| Operating income / NI | 290,495 / 233,812 |
| D&A / capex | 72,624 / 159,772 |
| WC / other reinvestment | 2,925 / (2,127) |
| Operating reinvestment | 87,946 |
| Net borrowing | 6,410 |
| Owner cash | 152,276 |
| Terminal invested capital | 913,070 |
| Terminal value / PV | 2,724,082 / 1,110,309 |
| Reinvestment rate / `g ÷ rate` RONIC | 37.15% / 10.23% |
| Balance-sheet incremental RONIC | 7.12% |

The 10.23% perpetuity-formula RONIC exceeds `r` by 0.84 percentage points. The only research-classified structural moat capable of supporting this is Micron’s contested efficient-scale barrier—large sunk fab investment and the need to spread node, R&D and qualification costs over high volume. Platform switching costs and contracts are time-boxed and are not used to justify terminal excess returns. The balance-sheet RONIC cross-check is only 7.12%, below `r`, so the terminal assumption remains the principal O1 valuation risk.

| Valuation item | Amount |
|---|---:|
| Explicit owner-cash PV | 965,867 |
| Terminal PV | 1,110,309 |
| Excess assets + valuation-date stub | 64,641 |
| Unfloored equity value | 2,140,817 |
| **Per-share value** | **$1,861.58** |
| Net borrowing set to zero | $1,813.92 |
| `r − 100 bp` / `r + 100 bp` | $2,222.93 / $1,608.40 |
| P7 ratios held into terminal instead of faded P10 ratios | $2,051.90 |

## O2 — Contracted Scarcity

SCAs, pricing floors and slow capacity ramps sustain shortage economics through P4, but no product-specific platform barrier survives. Owner-cash margin fades from 52.98% to 12.80%.

### Segment revenue

| P | End | V/A % | CMBU | CDBU | MCBU | AEBU | Total |
|---:|---|---|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | `15/18/0/5; 57.94/97.22/66.51/92.26` | 78,254 | 87,486 | 60,943 | 32,070 | 258,753 |
| 2 | 2028-11-10 | `10/2` | 91,151 | 100,924 | 66,147 | 35,630 | 293,851 |
| 3 | 2029-11-10 | `8/1` | 102,789 | 112,841 | 70,062 | 38,528 | 324,220 |
| 4 | 2030-11-10 | `6/0` | 112,155 | 122,214 | 72,391 | 40,534 | 347,294 |
| 5 | 2031-11-10 | `5/0` | 120,655 | 130,663 | 74,402 | 42,294 | 368,014 |
| 6 | 2032-11-10 | `4/0` | 127,954 | 137,883 | 76,059 | 43,766 | 385,662 |
| 7 | 2033-11-10 | `3.5/.5` | 135,060 | 145,000 | 78,102 | 45,354 | 403,516 |
| 8 | 2034-11-10 | `3/.8` | 141,604 | 151,651 | 80,395 | 46,972 | 420,622 |
| 9 | 2035-11-10 | `2.5/1` | 147,317 | 157,575 | 82,871 | 48,568 | 436,330 |
| 10 | 2036-11-10 | `2/1.5` | 152,517 | 163,137 | 85,797 | 50,282 | 451,733 |

### Income statement

| P | Revenue | Gross profit | Opex | Operating income | Interest | Tax | Net income | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 258,753 | 221,404 | 7,763 | 213,641 | 285 | 33,070 | 180,286 | 2,588 |
| 2 | 293,851 | 221,954 | 9,403 | 212,550 | 472 | 32,872 | 179,207 | 2,939 |
| 3 | 324,220 | 212,376 | 11,348 | 201,028 | 689 | 31,052 | 169,286 | 3,242 |
| 4 | 347,294 | 192,674 | 13,197 | 179,477 | 952 | 27,671 | 150,854 | 3,820 |
| 5 | 368,014 | 178,333 | 15,457 | 162,877 | 1,255 | 25,859 | 135,762 | 4,048 |
| 6 | 385,662 | 167,539 | 17,355 | 150,184 | 1,523 | 25,272 | 123,389 | 4,242 |
| 7 | 403,516 | 163,141 | 18,965 | 144,175 | 1,867 | 24,192 | 118,116 | 4,842 |
| 8 | 420,622 | 161,610 | 20,190 | 141,420 | 2,120 | 25,074 | 114,226 | 5,047 |
| 9 | 436,330 | 163,265 | 21,380 | 141,885 | 2,366 | 25,811 | 113,708 | 5,236 |
| 10 | 451,733 | 164,511 | 22,587 | 141,924 | 2,620 | 25,771 | 113,533 | 5,421 |

### Owner-cash bridge and discounting

| P | NI | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | Margin | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 180,286 | 12,938 | (56,926) | (15,580) | 12,980 | 3,395 | 137,094 | 52.98% | 1.093900 | 125,325 |
| 2 | 179,207 | 20,570 | (79,340) | 963 | 3,510 | 3,957 | 128,867 | 43.85% | 1.196617 | 107,692 |
| 3 | 169,286 | 22,695 | (87,539) | (402) | (205) | 4,770 | 108,605 | 33.50% | 1.308980 | 82,969 |
| 4 | 150,854 | 31,256 | (83,350) | (2,538) | (4,869) | 4,337 | 95,689 | 27.55% | 1.431893 | 66,827 |
| 5 | 135,762 | 33,121 | (88,323) | (2,279) | (5,910) | 4,620 | 76,991 | 20.92% | 1.566347 | 49,153 |
| 6 | 123,389 | 34,710 | (92,559) | (1,941) | (6,831) | 4,856 | 61,623 | 15.98% | 1.713428 | 35,965 |
| 7 | 118,116 | 40,352 | (92,809) | (1,964) | (3,500) | 4,221 | 64,417 | 15.96% | 1.874318 | 34,368 |
| 8 | 114,226 | 42,062 | (96,743) | (1,882) | 342 | 4,097 | 62,103 | 14.76% | 2.050317 | 30,290 |
| 9 | 113,708 | 43,633 | (100,356) | (1,728) | 314 | 4,237 | 59,808 | 13.71% | 2.242842 | 26,666 |
| 10 | 113,533 | 45,173 | (103,899) | (1,694) | 308 | 4,381 | 57,802 | 12.80% | 2.453444 | 23,560 |

### Operating balance sheet

| P | PP&E | AR | Inventory | Other CA | AP | Other CL | Deposits | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 107,298 | 62,101 | 20,700 | 2,588 | 41,400 | 7,763 | 25,875 | 117,648 | 8,574 |
| 2 | 166,068 | 67,586 | 20,570 | 2,939 | 47,016 | 8,816 | 29,385 | 171,945 | 12,532 |
| 3 | 230,912 | 71,328 | 22,695 | 3,242 | 51,875 | 9,727 | 29,180 | 237,397 | 17,302 |
| 4 | 283,006 | 72,932 | 26,047 | 3,473 | 53,830 | 10,419 | 24,311 | 296,898 | 21,639 |
| 5 | 338,208 | 75,443 | 29,441 | 3,680 | 57,042 | 11,040 | 18,401 | 360,289 | 26,259 |
| 6 | 396,058 | 77,132 | 30,853 | 3,857 | 57,849 | 11,570 | 11,570 | 426,911 | 31,114 |
| 7 | 448,515 | 80,703 | 32,281 | 4,035 | 60,527 | 12,105 | 8,070 | 484,831 | 35,336 |
| 8 | 503,196 | 84,124 | 33,650 | 4,206 | 63,093 | 12,619 | 8,412 | 541,052 | 39,433 |
| 9 | 559,919 | 87,266 | 34,906 | 4,363 | 65,450 | 13,090 | 8,727 | 599,188 | 43,670 |
| 10 | 618,644 | 90,347 | 36,139 | 4,517 | 67,760 | 13,552 | 9,035 | 659,300 | 48,051 |

### Partition-rule tests

| P | End | D | Q | C% | P | T | S% | E | M% | Pass |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 0 | 1 | 35 | 0 | 1 | 100 | 0 | 52.98 | 1 |
| 2 | 2028-11-10 | 0 | 1 | 38 | 0 | 1 | 100 | 0 | 43.85 | 1 |
| 3 | 2029-11-10 | 0 | 1 | 40 | 0 | 1 | 98 | 0 | 33.50 | 1 |
| 4 | 2030-11-10 | 0 | 1 | 42 | 0 | 1 | 96 | 0 | 27.55 | 1 |
| 5 | 2031-11-10 | 0 | 1 | 35 | 0 | 0 | 94 | 0 | 20.92 | 1 |
| 6 | 2032-11-10 | 0 | 1 | 25 | 0 | 0 | 93 | 0 | 15.98 | 1 |
| 7 | 2033-11-10 | 0 | 1 | 20 | 0 | 0 | 92 | 0 | 15.96 | 1 |
| 8 | 2034-11-10 | 0 | 1 | 20 | 0 | 0 | 92 | 0 | 14.76 | 1 |
| 9 | 2035-11-10 | 0 | 1 | 20 | 0 | 0 | 92 | 0 | 13.71 | 1 |
| 10 | 2036-11-10 | 0 | 1 | 20 | 0 | 0 | 92 | 0 | 12.80 | 1 |

Supply remains tight through P4; SCAs are substantially honored; owner cash never has two consecutive negative years; no O1 platform evidence or O4 erosion mechanism appears.

### Terminal value and valuation

| Terminal item | Amount |
|---|---:|
| Revenue | 468,899 |
| Gross margin / opex | 36.0% / 5.0% |
| Operating income / NI | 145,359 / 116,118 |
| D&A / capex | 46,890 / 107,847 |
| WC / other reinvestment | 1,888 / (343) |
| Operating reinvestment | 62,502 |
| Net borrowing / owner cash | 4,555 / 58,171 |
| Terminal invested capital | 721,801 |
| Terminal value / PV | 1,040,627 / 424,149 |
| Reinvestment rate / implied RONIC / BS RONIC | 52.76% / 7.20% / 4.48% |

Both terminal return measures are below `r`; no perpetual excess return is assigned after the time-boxed contracts fade.

| Valuation item | Amount |
|---|---:|
| Explicit PV | 582,816 |
| Terminal PV | 424,149 |
| Excess assets + stub | 64,641 |
| Unfloored equity | 1,071,606 |
| **Per-share value** | **$931.83** |
| Net borrowing set to zero | $897.13 |
| `r − 100 bp` / `r + 100 bp` | $1,074.06 / $831.09 |
| P7 ratios held into terminal | $1,051.49 |

## O3 — Managed Reversion

A conventional memory-cycle reversal occurs in P3–P4. SCAs and liquidity prevent permanent competitive impairment; owner cash turns negative for two years and then recovers.

### Segment revenue

| P | End | V/A % | CMBU | CDBU | MCBU | AEBU | Total |
|---:|---|---|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | `15/18/0/5; 48.59/85.55/56.65/80.88` | 73,621 | 82,306 | 57,334 | 30,171 | 243,431 |
| 2 | 2028-11-10 | `10/−5` | 79,981 | 88,495 | 57,896 | 31,197 | 257,569 |
| 3 | 2029-11-10 | `5/−30` | 61,260 | 66,955 | 41,060 | 22,643 | 191,918 |
| 4 | 2030-11-10 | `3/−28` | 47,052 | 50,901 | 29,538 | 16,617 | 144,109 |
| 5 | 2031-11-10 | `8/8` | 56,160 | 60,406 | 33,758 | 19,270 | 169,594 |
| 6 | 2032-11-10 | `8/6` | 65,499 | 70,123 | 38,018 | 21,956 | 195,596 |
| 7 | 2033-11-10 | `6/0` | 70,445 | 75,137 | 39,789 | 23,186 | 208,556 |
| 8 | 2034-11-10 | `4/0` | 73,983 | 78,714 | 41,027 | 24,054 | 217,777 |
| 9 | 2035-11-10 | `3/.5` | 76,960 | 81,780 | 42,287 | 24,868 | 225,895 |
| 10 | 2036-11-10 | `2/1.5` | 79,677 | 84,667 | 43,780 | 25,746 | 233,869 |

### Income statement

| P | Revenue | Gross profit | Opex | Operating income | Interest | Tax | Net income | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 243,431 | 200,991 | 8,520 | 192,471 | 285 | 29,789 | 162,397 | 2,434 |
| 2 | 257,569 | 155,910 | 10,303 | 145,607 | 488 | 22,493 | 122,626 | 2,833 |
| 3 | 191,918 | 20,142 | 12,475 | 7,667 | 784 | 1,067 | 5,816 | 2,879 |
| 4 | 144,109 | 7,875 | 10,088 | (2,213) | 973 | 0 | (3,186) | 2,306 |
| 5 | 169,594 | 60,113 | 10,176 | 49,937 | 1,025 | 7,316 | 41,596 | 2,544 |
| 6 | 195,596 | 88,858 | 10,758 | 78,100 | 1,057 | 13,097 | 63,946 | 2,738 |
| 7 | 208,556 | 80,122 | 11,471 | 68,651 | 1,119 | 11,481 | 56,052 | 2,711 |
| 8 | 217,777 | 74,936 | 12,631 | 62,305 | 1,203 | 10,998 | 50,103 | 2,831 |
| 9 | 225,895 | 73,202 | 13,554 | 59,649 | 1,284 | 10,797 | 47,567 | 2,937 |
| 10 | 233,869 | 71,109 | 14,032 | 57,077 | 1,377 | 10,304 | 45,395 | 3,040 |

### Owner-cash bridge and discounting

| P | NI | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | Margin | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 162,397 | 14,606 | (58,424) | (13,435) | 6,580 | 3,693 | 115,417 | 47.41% | 1.093900 | 105,509 |
| 2 | 122,626 | 18,030 | (72,119) | (1,979) | (1,445) | 4,192 | 69,304 | 26.91% | 1.196617 | 57,917 |
| 3 | 5,816 | 28,788 | (47,979) | 1,515 | (8,434) | 1,903 | (18,392) | −9.58% | 1.308980 | (14,051) |
| 4 | (3,186) | 21,616 | (36,027) | 8,606 | (5,273) | 807 | (13,456) | −9.34% | 1.431893 | (9,398) |
| 5 | 41,596 | 20,351 | (37,311) | 500 | (931) | 1,267 | 25,473 | 15.02% | 1.566347 | 16,262 |
| 6 | 63,946 | 23,471 | (43,031) | (1,944) | (458) | 1,601 | 43,585 | 22.28% | 1.713428 | 25,437 |
| 7 | 56,052 | 22,941 | (41,711) | 271 | (848) | 1,410 | 38,115 | 18.28% | 1.874318 | 20,335 |
| 8 | 50,103 | 23,955 | (43,555) | 979 | 92 | 1,350 | 32,925 | 15.12% | 2.050317 | 16,059 |
| 9 | 47,567 | 24,848 | (45,179) | (974) | 81 | 1,547 | 27,890 | 12.35% | 2.242842 | 12,435 |
| 10 | 45,395 | 25,726 | (46,774) | (957) | 80 | 1,598 | 25,068 | 10.72% | 2.453444 | 10,217 |

### Operating balance sheet

| P | PP&E | AR | Inventory | Other CA | AP | Other CL | Deposits | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 107,128 | 58,424 | 19,475 | 2,434 | 38,949 | 7,303 | 19,475 | 121,734 | 8,872 |
| 2 | 161,217 | 59,241 | 23,181 | 2,576 | 41,211 | 7,727 | 18,030 | 179,247 | 13,064 |
| 3 | 180,409 | 42,222 | 30,707 | 1,919 | 34,545 | 5,758 | 9,596 | 205,358 | 14,967 |
| 4 | 194,820 | 28,822 | 25,940 | 1,441 | 25,940 | 4,323 | 4,323 | 216,436 | 15,774 |
| 5 | 211,779 | 35,615 | 22,047 | 1,696 | 28,831 | 5,088 | 3,392 | 233,827 | 17,042 |
| 6 | 231,339 | 41,075 | 21,516 | 1,956 | 31,295 | 5,868 | 2,934 | 255,788 | 18,642 |
| 7 | 250,109 | 41,711 | 20,856 | 2,086 | 31,283 | 6,257 | 2,086 | 275,136 | 20,052 |
| 8 | 269,709 | 43,555 | 19,600 | 2,178 | 32,667 | 6,533 | 2,178 | 293,664 | 21,403 |
| 9 | 290,039 | 45,179 | 20,331 | 2,259 | 33,884 | 6,777 | 2,259 | 314,888 | 22,950 |
| 10 | 311,088 | 46,774 | 21,048 | 2,339 | 35,080 | 7,016 | 2,339 | 336,813 | 24,548 |

### Partition-rule tests

| P | End | D | Q | C% | P | T | S% | E | M% | Pass |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 0 | 1 | 35 | 0 | 1 | 100 | 0 | 47.41 | 1 |
| 2 | 2028-11-10 | 0 | 1 | 35 | 0 | 1 | 96 | 0 | 26.91 | 1 |
| 3 | 2029-11-10 | 0 | 1 | 30 | 0 | 0 | 90 | 0 | −9.58 | 1 |
| 4 | 2030-11-10 | 0 | 1 | 25 | 0 | 0 | 88 | 0 | −9.34 | 1 |
| 5 | 2031-11-10 | 0 | 1 | 20 | 0 | 0 | 90 | 0 | 15.02 | 1 |
| 6 | 2032-11-10 | 0 | 1 | 15 | 0 | 0 | 92 | 0 | 22.28 | 1 |
| 7 | 2033-11-10 | 0 | 1 | 10 | 0 | 0 | 94 | 0 | 18.28 | 1 |
| 8 | 2034-11-10 | 0 | 1 | 10 | 0 | 0 | 94 | 0 | 15.12 | 1 |
| 9 | 2035-11-10 | 0 | 1 | 10 | 0 | 0 | 94 | 0 | 12.35 | 1 |
| 10 | 2036-11-10 | 0 | 1 | 10 | 0 | 0 | 94 | 0 | 10.72 | 1 |

O1 fails for lack of platform evidence and coverage; O4 fails because there is no demonstrated persistent erosion mechanism; O2 fails because supply is no longer constrained through P4 and owner cash is negative in consecutive years. The solvent residual therefore assigns the path to O3.

### Terminal value and valuation

| Terminal item | Amount |
|---|---:|
| Revenue | 242,756 |
| Gross margin / opex | 30.0% / 6.0% |
| Operating income / NI | 58,261 / 46,283 |
| D&A / capex | 26,703 / 48,551 |
| WC / other reinvestment | 1,066 / (89) |
| Operating reinvestment | 22,826 |
| Net borrowing / owner cash | 1,664 / 25,121 |
| Terminal invested capital | 359,639 |
| Terminal value / PV | 449,386 / 183,165 |
| Reinvestment rate / implied RONIC / BS RONIC | 48.07% / 7.90% / 4.23% |

Both return measures are below `r`.

| Valuation item | Amount |
|---|---:|
| Explicit PV | 240,724 |
| Terminal PV | 183,165 |
| Excess assets + stub | 64,641 |
| Unfloored equity | 488,531 |
| **Per-share value** | **$424.81** |
| Net borrowing set to zero | $411.21 |
| `r − 100 bp` / `r + 100 bp` | $485.24 / $382.27 |
| P7 ratios held into terminal | $524.53 |

## O4 — Competitive Erosion

Lost qualifications, contract attrition, rival cost convergence and persistent weak pricing reduce the economics without causing creditor control. P7–P10 average owner-cash margin is **4.72%**, satisfying the outcome’s maximum-5% test.

### Segment revenue

| P | End | V/A % | CMBU | CDBU | MCBU | AEBU | Total |
|---:|---|---|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | `15/18/0/5; 35.48/69.20/42.77/64.88` | 67,126 | 75,054 | 52,256 | 27,502 | 221,938 |
| 2 | 2028-11-10 | `2/−28` | 51,660 | 56,981 | 36,840 | 19,917 | 165,398 |
| 3 | 2029-11-10 | `0/−25` | 40,343 | 43,991 | 26,672 | 14,763 | 125,769 |
| 4 | 2030-11-10 | `0/0` | 41,562 | 44,986 | 25,976 | 14,653 | 127,177 |
| 5 | 2031-11-10 | `0/0` | 42,608 | 45,833 | 25,411 | 14,561 | 128,413 |
| 6 | 2032-11-10 | `1/0` | 43,894 | 46,983 | 25,220 | 14,633 | 130,731 |
| 7 | 2033-11-10 | `1.5/0` | 45,219 | 48,221 | 25,266 | 14,797 | 133,503 |
| 8 | 2034-11-10 | `2/0` | 46,581 | 49,550 | 25,549 | 15,055 | 136,735 |
| 9 | 2035-11-10 | `2/.5` | 47,986 | 50,981 | 26,078 | 15,414 | 140,459 |
| 10 | 2036-11-10 | `2/1.5` | 49,680 | 52,781 | 26,998 | 15,958 | 145,417 |

### Income statement

| P | Revenue | Gross profit | Opex | Operating income | Interest | Tax | Net income | SBC |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 221,938 | 156,612 | 11,097 | 145,515 | 311 | 22,507 | 122,698 | 2,663 |
| 2 | 165,398 | 9,136 | 13,232 | (4,095) | 640 | 0 | (4,735) | 2,812 |
| 3 | 125,769 | 614 | 10,690 | (10,076) | 839 | 0 | (10,915) | 2,264 |
| 4 | 127,177 | 26,024 | 10,174 | 15,850 | 894 | 0 | 14,956 | 2,289 |
| 5 | 128,413 | 32,671 | 10,273 | 22,398 | 910 | 3,951 | 17,538 | 2,183 |
| 6 | 130,731 | 39,776 | 10,458 | 29,317 | 932 | 5,677 | 22,708 | 2,222 |
| 7 | 133,503 | 30,590 | 10,680 | 19,910 | 917 | 3,799 | 15,194 | 2,136 |
| 8 | 136,735 | 29,952 | 10,939 | 19,014 | 928 | 3,617 | 14,468 | 2,188 |
| 9 | 140,459 | 29,358 | 11,237 | 18,121 | 966 | 3,431 | 13,725 | 2,247 |
| 10 | 145,417 | 28,940 | 11,633 | 17,307 | 1,011 | 3,259 | 13,036 | 2,327 |

### Owner-cash bridge and discounting

| P | NI | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | Margin | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 122,698 | 15,536 | (57,704) | (12,646) | 421 | 3,964 | 72,269 | 32.56% | 1.093900 | 66,066 |
| 2 | (4,735) | 24,810 | (41,350) | (3,097) | (8,354) | 2,040 | (30,687) | −18.55% | 1.196617 | (25,644) |
| 3 | (10,915) | 18,865 | (31,442) | 6,203 | (3,704) | 735 | (20,258) | −16.11% | 1.308980 | (15,476) |
| 4 | 14,956 | 19,077 | (25,435) | 4,749 | (1,258) | 209 | 12,298 | 9.67% | 1.431893 | 8,589 |
| 5 | 17,538 | 19,262 | (25,683) | 2,321 | 0 | 299 | 13,737 | 10.70% | 1.566347 | 8,770 |
| 6 | 22,708 | 19,610 | (26,146) | 2,197 | 0 | 316 | 18,685 | 14.29% | 1.713428 | 10,905 |
| 7 | 15,194 | 17,355 | (25,366) | 892 | 0 | 519 | 8,594 | 6.44% | 1.874318 | 4,585 |
| 8 | 14,468 | 17,776 | (25,980) | 883 | 0 | 534 | 7,680 | 5.62% | 2.050317 | 3,746 |
| 9 | 13,725 | 18,260 | (26,687) | (521) | 0 | 652 | 5,428 | 3.86% | 2.242842 | 2,420 |
| 10 | 13,036 | 18,904 | (27,629) | (694) | 0 | 686 | 4,304 | 2.96% | 2.453444 | 1,754 |

### Operating balance sheet

| P | PP&E | AR | Inventory | Other CA | AP | Other CL | Deposits | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 105,478 | 53,265 | 19,974 | 2,219 | 35,510 | 6,658 | 13,316 | 125,453 | 9,143 |
| 2 | 122,018 | 41,350 | 29,772 | 1,654 | 31,426 | 4,962 | 4,962 | 153,444 | 11,183 |
| 3 | 134,595 | 31,442 | 25,154 | 1,258 | 23,896 | 3,773 | 1,258 | 163,522 | 11,918 |
| 4 | 140,954 | 29,251 | 21,620 | 1,272 | 22,892 | 3,815 | 0 | 166,389 | 12,127 |
| 5 | 147,374 | 28,251 | 19,262 | 1,284 | 21,830 | 3,852 | 0 | 170,489 | 12,426 |
| 6 | 153,911 | 27,454 | 16,995 | 1,307 | 20,917 | 3,922 | 0 | 174,828 | 12,742 |
| 7 | 161,921 | 26,701 | 16,020 | 1,335 | 20,025 | 4,005 | 0 | 181,946 | 13,261 |
| 8 | 170,125 | 27,347 | 15,041 | 1,367 | 20,510 | 4,102 | 0 | 189,268 | 13,794 |
| 9 | 178,553 | 28,092 | 15,450 | 1,405 | 21,069 | 4,214 | 0 | 198,217 | 14,446 |
| 10 | 187,278 | 29,083 | 15,996 | 1,454 | 21,813 | 4,363 | 0 | 207,636 | 15,133 |

### Partition-rule tests

| P | End | D | Q | C% | P | T | S% | E | M% | Pass |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 0 | 1 | 35 | 0 | 1 | 95 | 0 | 32.56 | 1 |
| 2 | 2028-11-10 | 0 | 0 | 25 | 0 | 0 | 75 | 1 | −18.55 | 1 |
| 3 | 2029-11-10 | 0 | 0 | 15 | 0 | 0 | 65 | 1 | −16.11 | 1 |
| 4 | 2030-11-10 | 0 | 0 | 10 | 0 | 0 | 60 | 1 | 9.67 | 1 |
| 5 | 2031-11-10 | 0 | 0 | 5 | 0 | 0 | 60 | 1 | 10.70 | 1 |
| 6 | 2032-11-10 | 0 | 0 | 5 | 0 | 0 | 60 | 1 | 14.29 | 1 |
| 7 | 2033-11-10 | 0 | 0 | 5 | 0 | 0 | 60 | 1 | 6.44 | 1 |
| 8 | 2034-11-10 | 0 | 0 | 5 | 0 | 0 | 60 | 1 | 5.62 | 1 |
| 9 | 2035-11-10 | 0 | 0 | 5 | 0 | 0 | 60 | 1 | 3.86 | 1 |
| 10 | 2036-11-10 | 0 | 0 | 5 | 0 | 0 | 60 | 1 | 2.96 | 1 |

The late-period criterion is the four-year average, not an individual-year ceiling. Its calculated average is 4.72%.

### Terminal value and valuation

| Terminal item | Amount |
|---|---:|
| Revenue | 150,943 |
| Gross margin / opex | 19.5% / 8.0% |
| Operating income / NI | 17,358 / 13,039 |
| D&A / capex | 19,623 / 28,679 |
| WC / other reinvestment | 774 / 0 |
| Operating reinvestment | 9,830 |
| Net borrowing / owner cash | 716 / 3,926 |
| Terminal invested capital | 217,466 |
| Terminal value / PV | 70,225 / 28,623 |
| Reinvestment rate / implied RONIC / BS RONIC | 70.79% / 5.37% / 0.42% |

Both return measures are far below `r`, consistent with persistent erosion.

| Valuation item | Amount |
|---|---:|
| Explicit PV | 65,714 |
| Terminal PV | 28,623 |
| Excess assets + stub | 64,641 |
| Unfloored equity | 158,978 |
| **Per-share value** | **$138.24** |
| Net borrowing set to zero | $132.59 |
| `r − 100 bp` / `r + 100 bp` | $148.34 / $130.99 |
| P7 ratios held into terminal | $152.18 |

## O5 — Solvency Failure

A combined contract, pricing and operational shock occurs while construction commitments remain high. Default/restructuring is triggered in P2. The model values P1–P2 owner cash plus a zero common recovery; it does not apply a going-concern terminal value.

### Segment revenue

| P | End | V/A % | CMBU | CDBU | MCBU | AEBU | Total |
|---:|---|---|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | `15/18/0/5; 21.18/51.35/27.69/47.46` | 60,041 | 67,136 | 46,735 | 24,597 | 198,509 |
| 2 | 2028-11-10 | `−20/−37.5` | 31,756 | 34,958 | 22,236 | 12,102 | 101,052 |
| 3–10 | 2029-11-10–2036-11-10 | Post-filing | 0 | 0 | 0 | 0 | 0 |

### Income and owner cash

| P | End | Revenue | Gross profit | Opex | Operating income | Interest | Tax | NI | D&A | Capex | WC | Other | Borrow | Owner cash | DF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 198,509 | 110,303 | 13,896 | 96,407 | 337 | 14,891 | 81,180 | 15,881 | (59,553) | (11,116) | (2,970) | 4,210 | 27,631 | 1.093900 | 25,259 |
| 2 | 2028-11-10 | 101,052 | (19,689) | 12,126 | (31,815) | 939 | 0 | (32,754) | 18,189 | (30,315) | 435 | (9,925) | 1,575 | (52,795) | 1.196617 | (44,120) |
| 3–10 | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | — | 0 |

Owner-cash margins are 13.92% in P1 and −52.25% in P2. SBC expense is 2,978 and 2,021 respectively and remains inside NI.

### Operating balance sheet before filing

| P | PP&E | AR | Inventory | Other CA | AP | Other CL | Deposits | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 106,982 | 47,642 | 19,851 | 1,985 | 31,761 | 5,955 | 9,925 | 128,818 | 9,389 |
| 2 | 119,108 | 30,315 | 25,263 | 1,011 | 22,231 | 3,032 | 0 | 150,434 | 10,964 |
| 3–10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

The zeros after P2 signify that the going-concern statements cease; they are not a prediction that physical assets vanish. Their value is considered in the common-recovery judgment, which is zero after creditor claims and restructuring costs.

### Partition-rule tests

| P | End | Default | Q | Coverage | Platform | Tight | SCA% | Erosion | OCF margin | Pass |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 0 | 1 | 30% | 0 | 1 | 90 | 0 | 13.92% | 1 |
| 2 | 2028-11-10 | 1 | 0 | 0% | 0 | 0 | 20 | 1 | −52.25% | 1 |
| 3 | 2029-11-10 | 1 | 0 | 0% | 0 | 0 | 0 | 1 | 0% | 1 |
| 4 | 2030-11-10 | 1 | 0 | 0% | 0 | 0 | 0 | 1 | 0% | 1 |
| 5 | 2031-11-10 | 1 | 0 | 0% | 0 | 0 | 0 | 1 | 0% | 1 |
| 6 | 2032-11-10 | 1 | 0 | 0% | 0 | 0 | 0 | 1 | 0% | 1 |
| 7 | 2033-11-10 | 1 | 0 | 0% | 0 | 0 | 0 | 1 | 0% | 1 |
| 8 | 2034-11-10 | 1 | 0 | 0% | 0 | 0 | 0 | 1 | 0% | 1 |
| 9 | 2035-11-10 | 1 | 0 | 0% | 0 | 0 | 0 | 1 | 0% | 1 |
| 10 | 2036-11-10 | 1 | 0 | 0% | 0 | 0 | 0 | 1 | 0% | 1 |

The default test is evaluated first, so the path cannot overlap a going-concern outcome.

### Recovery valuation

| Valuation item | Amount |
|---|---:|
| Pre-event owner-cash PV | (18,861) |
| Common recovery | 0 |
| Excess assets + valuation-date stub, as required by the common excess-asset policy | 64,641 |
| Unfloored equity | 45,780 |
| Equity floor | Not binding |
| **Per-share value** | **$39.81** |
| Net borrowing set to zero | $35.62 |
| `r − 100 bp` / `r + 100 bp` | $39.30 / $40.30 |

The rate sensitivity reverses direction because the net future cash flow is negative: discounting the P2 shortfall more heavily increases current value.

## Terminal fade and common sensitivities

P10 revenue growth is 3.82% in O1 and approximately 3.53% in O2–O4, within roughly two percentage points of the 3.8% terminal rate. Margins, D&A and capex ratios fade within P1–P10. Time-boxed contract and qualification economics are not separately continued beyond P10.

| Outcome | Base value | P7-ratio terminal | `r − 100 bp` | `r + 100 bp` | Zero net borrowing |
|---|---:|---:|---:|---:|---:|
| O1 | 1,861.58 | 2,051.90 | 2,222.93 | 1,608.40 | 1,813.92 |
| O2 | 931.83 | 1,051.49 | 1,074.06 | 831.09 | 897.13 |
| O3 | 424.81 | 524.53 | 485.24 | 382.27 | 411.21 |
| O4 | 138.24 | 152.18 | 148.34 | 130.99 | 132.59 |
| O5 | 39.81 | 39.81 | 39.30 | 40.30 | 35.62 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Lock-in | 18% | **$1,861.58** |
| O2 | Contracted Scarcity | 30% | **$931.83** |
| O3 | Managed Reversion | 38% | **$424.81** |
| O4 | Competitive Erosion | 12% | **$138.24** |
| O5 | Solvency Failure | 2% | **$39.81** |
|  | **Probability-weighted scenario value** | **100%** | **$793.45** |

Weighted contributions are `$335.08`, `$279.55`, `$161.43`, `$16.59` and `$0.80` per share, respectively. Probabilities and outcome definitions are unchanged from the Weigh stage; this stage supplies their first DCF values, so there is no change log.