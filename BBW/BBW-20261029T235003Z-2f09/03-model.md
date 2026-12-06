# BBW model

**Security:** Build-A-Bear Workshop, Inc. common stock (NYSE: BBW)  
**Valuation date:** 2026-10-29  
**Forecast:** P1 ends 2027-10-29; P10 ends 2036-10-29  
**Units:** USD millions except per-share values and DTC productivity  
**Labels:** **[F]** sourced fact; **[D]** derived calculation; **[J]** judgment

The complete report and calculator are saved as [model.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BBW-20261029T235003Z-2f09/model.md) and [model_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BBW-20261029T235003Z-2f09/model_calc.ps1).

## Result

The probability-weighted scenario value is **$35.35 per share**. It is not a statistical expectation or market-price inference.

| ID | Outcome | Probability | Per-share value | Partition result |
|---|---|---:|---:|---|
| O1 | Brand flywheel | 18% | **$56.44** | `R=0, E=1, C=1, K=1` |
| O2 | Channel migration | 12% | **$40.69** | `R=0, E=1, C=0, K=1` |
| O3 | Core endurance | 40% | **$42.48** | `R=0, E=0, C=1, K=1` |
| O4 | Expansion overreach | 8% | **$13.51** | `R=0, E=0, C=1, K=0` |
| O5 | Relevance fade | 21% | **$10.63** | `R=0, E=0, C=0` |
| O6 | Capital crisis | 1% | **$0.00** | `R=1` in P2 |

PowerShell `[decimal]` check:

`0.18×56.44 + 0.12×40.69 + 0.40×42.48 + 0.08×13.51 + 0.21×10.63 + 0.01×0 = 35.3471`

The calculator uses unrounded values. Probabilities sum to exactly `1.00`.

No new evidence contradicts a weigh-stage outcome or probability, so all IDs and probabilities remain unchanged.

## Sources

Retrieved 2026-10-29, approximately 19:22–19:37 CDT.

| ID | Primary source and locator | Use |
|---|---|---|
| M1 | SEC, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), IP pp. 8, 17–18; risks pp. 9–20; MD&A pp. 26–36; statements pp. 44–47; segments pp. 65–66 | History, drivers, reinvestment and moat end conditions |
| M2 | SEC, [Q2 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm), balance sheet p. 4; operations p. 5; cash flow p. 6; segments pp. 14–15; MD&A pp. 21–25 | Latest actuals, operating balance sheet and liquidity |
| M3 | SEC-filed company release, [Q2 FY2026 results](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029054/ex_1009466.htm), Q2 results lines 36–77 and Outlook lines 112–147 | Guidance and latest-quarter run rate |
| M4 | SEC, [Q3 FY2025 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1113809/000143774925037492/bbw20251101_10q.htm), balance sheet p. 4 and cash flow p. 6 | Q3 seasonality and P0 balance estimate |
| M5 | U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), 2026-10-29 row | 4.98% ten-year yield |
| M6 | Aswath Damodaran, NYU Stern, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), October 1, 2026 adjusted-payout entry | 4.20% implied ERP |
| M7 | Federal Reserve, [October 28, 2026 FOMC statement](https://www.federalreserve.gov/newsevents/pressreleases/monetary20261028a.htm), 2% goal paragraph | Long-run inflation convention |
| M8 | BLS, [CPI databases](https://www.bls.gov/cpi/data.htm), CPI-U current series | Partition-rule real-store deflator |

Walmart, ICON Park, Hard Rock, McDonald’s and anniversary announcements contain no binding revenue, margin, capex or return target. No undisclosed contract value is inserted into P1. [F/J]

## Model conventions and assumptions

- Every path uses `r = 4.98% + 4.20% = 9.18%`, 12.330489 million diluted shares, zero funded debt and zero excess assets.
- Owner cash is `normalized NI common + D&A − capex − WC investment − other reinvestment`. SBC stays in SG&A and net income.
- DTC revenue equals ending corporate locations multiplied by nominal DTC revenue per ending location. Commercial and franchise revenue roll separately.
- Operating NWC is inventory plus receivables and prepaids, less accounts payable, accrued expenses, gift cards/deposits and deferred revenue.
- P0 operating balances are NWC $55.0 million, net PPE $81.5 million, other operating assets $12.4 million and operating cash $15.0 million. The October balance is estimated from August actuals and prior Q3 seasonality. [D/J]
- Net PPE receives capex and 95% of D&A; other operating assets receive other reinvestment and 5% of D&A. This allocation is a judgment used to make the balance sheet roll from cash flows.
- Operating cash remains at the $15 million floor. Positive owner cash is distributed; negative owner cash is contributed by owners at the hurdle rate without changing shares.
- Leases remain operating items because rent is already in earnings. Lease liabilities are not deducted again as debt.
- Inflation for `C` is 2% annually. Terminal growth is 2% for O1/O2, 1.5% for O3/O4, 0.5% for O5 and none for O6.
- Terminal value is `OCF11/(r−g)` at P10. Discount factors use repeated multiplication.
- “P5 ratios held” keeps P5 growth, margin, D&A, capex, NWC and other-reinvestment ratios through P10 and in perpetuity.

Material assumption ranges:

| Driver | O1 | O2 | O3 | O4 | O5 | O6 |
|---|---:|---:|---:|---:|---:|---:|
| P10 corporate locations | 446 | 344 | 416 | 494 | 270 | Restructured P2 |
| DTC productivity growth | +1.5% to +3.0% | −0.5% to +0.5% | +0.5% to +2.0% | −0.5% to +2.0% | −2.0% to +1.5% | −8%, −12% |
| Commercial growth | 15%–18%, fading to 6% | 22%, fading to 9% | 2%–3% | 3%–5% | −8%, fading to +0.5% | −30%, −40% |
| P10 pre-tax margin | 12.7% | 12.1% | 11.5% | 7.8% | 2.5% | N/A |
| Capex/revenue | 5.0%→4.5% | 4.8%→4.5% | 4.8%→4.4% | 6.5%–8.0% | 3.5%→2.5% | 3.0%, 1.0% |
| Tax on positive income | 24% | 24% | 24% | 24% | 24% | No benefit |
| SBC in SG&A | 0.55% | 0.55% | 0.55% | 0.55% | 0.55% | 0.20% |

Historical anchors are five-year pre-tax margins of 12.32%–13.64%, capex/revenue of 1.98%–4.82%, D&A/revenue of 2.67%–2.98%, working-capital investment of 0.17%–6.39%, and SBC/revenue of 0.43%–0.64%. Adjusted TTM pre-tax margin was 11.74%, capex/revenue 6.69% and D&A/revenue 3.03%. [F/D; M1–M3]

## Period 1

P1 starts two days before the assumed October 31 fiscal-quarter end. It includes only `2/91` of that quarter, the full FY2026 Q4 and approximately the first three quarters of FY2027. Cash generated or spent from August 2 through October 29 is reflected only in estimated P0 balances and is not counted as a future receipt.

| ID | Future Q3 portion | FY2026 Q4 | First three FY2027 quarters | P1 revenue |
|---|---:|---:|---:|---:|
| O1 | 2.747 | 159.439 | 375.414 | **537.600** |
| O2 | 2.703 | 151.439 | 370.758 | **524.900** |
| O3 | 2.681 | 149.939 | 370.780 | **523.400** |
| O4 | 2.747 | 159.439 | 369.014 | **531.200** |
| O5 | 2.418 | 149.439 | 335.743 | **487.600** |
| O6 | 1.978 | 110.000 | 309.522 | **421.500** |

Latest Q2 annualized, excluding the Q1 refund: revenue $461.164 million; pre-tax income $46.524 million or 10.0884%; capex $34.208 million; D&A $16.448 million; tax 24.7%. FY2026 guidance is revenue $500–$525 million, adjusted pre-tax income $53–$61 million, capex about $25 million, D&A about $17 million and tax about 24%. [F/D; M2–M3]

| ID | P1 revenue | P1 pre-tax margin | P1 capex | P1 D&A | P1 tax | Quantified outside-topic target |
|---|---:|---:|---:|---:|---:|---|
| O1 | 537.6 | 12.0% | 26.9 | 17.2 | 24% | None |
| O2 | 524.9 | 11.5% | 25.2 | 16.3 | 24% | None |
| O3 | 523.4 | 11.2% | 25.1 | 16.8 | 24% | None |
| O4 | 531.2 | 10.0% | 34.5 | 17.5 | 24% | None |
| O5 | 487.6 | 7.0% | 17.1 | 15.6 | 24% | None |
| O6 | 421.5 | −10.0% | 12.6 | 14.8 | 0% | None |

O1–O4 revenue is 13.5%–16.6% above Q2 annualized revenue because Q2 is seasonal and P1 contains holiday Q4 plus nearly all of the following Q3. O1–O4 are respectively 4.9%, 2.4%, 2.1% and 3.6% above the FY2026 guidance midpoint, but only one guided quarter falls in P1. O1 reflects recurring external channels, O2 wholesale migration, O3 core normalization and O4 unit expansion without adequate returns. [J]

O1–O3 capex is more than 20% below Q2 annualized capex but close to the $25 million annual guide because H1 spending was front-loaded. O4 maintains the Q2 run rate; O5/O6 cut capex as stores contract or liquidity fails. O5’s margin decline and O6’s losses are their retained mechanisms, not revised company forecasts. [F/J]

## O1 Brand flywheel

| P | End | Stores | DTC prod. | DTC | Commercial | Franchise | Revenue | Growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 384 | 1.26 | 485.1 | 47.8 | 4.7 | 537.6 | 3.8% |
| 2 | 2028-10-29 | 390 | 1.29 | 505.0 | 56.4 | 4.9 | 566.3 | 5.4% |
| 3 | 2029-10-29 | 397 | 1.33 | 529.5 | 65.4 | 5.2 | 600.1 | 6.0% |
| 4 | 2030-10-29 | 404 | 1.37 | 555.0 | 74.5 | 5.5 | 635.0 | 5.8% |
| 5 | 2031-10-29 | 411 | 1.41 | 580.4 | 83.5 | 5.8 | 669.7 | 5.5% |
| 6 | 2032-10-29 | 418 | 1.45 | 605.1 | 91.8 | 6.0 | 702.9 | 5.0% |
| 7 | 2033-10-29 | 425 | 1.48 | 629.4 | 100.1 | 6.2 | 735.7 | 4.7% |
| 8 | 2034-10-29 | 432 | 1.51 | 653.8 | 108.1 | 6.4 | 768.3 | 4.4% |
| 9 | 2035-10-29 | 439 | 1.55 | 678.4 | 115.7 | 6.6 | 800.6 | 4.2% |
| 10 | 2036-10-29 | 446 | 1.58 | 703.0 | 122.6 | 6.8 | 832.4 | 4.0% |

| P | Gross profit | SG&A incl. SBC | Pretax | Tax | NI common | D&A | Capex | WC inv. | Other | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 295.7 | 231.1 | 64.5 | 15.5 | 49.0 | 17.2 | 26.9 | 3.1 | 1.1 | 35.2 |
| 2 | 314.3 | 242.4 | 71.9 | 17.3 | 54.7 | 18.1 | 29.4 | 4.2 | 1.1 | 38.0 |
| 3 | 336.1 | 256.9 | 79.2 | 19.0 | 60.2 | 19.2 | 31.2 | 3.7 | 1.2 | 43.3 |
| 4 | 357.5 | 271.8 | 85.7 | 20.6 | 65.2 | 20.3 | 32.4 | 2.6 | 1.3 | 49.2 |
| 5 | 378.4 | 287.3 | 91.1 | 21.9 | 69.2 | 20.8 | 33.5 | 1.7 | 1.3 | 53.4 |
| 6 | 397.1 | 302.3 | 94.9 | 22.8 | 72.1 | 21.8 | 34.4 | 2.1 | 1.4 | 56.0 |
| 7 | 414.9 | 317.1 | 97.8 | 23.5 | 74.4 | 22.1 | 35.3 | 1.9 | 1.5 | 57.7 |
| 8 | 432.6 | 331.9 | 100.7 | 24.2 | 76.5 | 23.1 | 36.1 | 2.5 | 1.5 | 59.4 |
| 9 | 450.0 | 346.7 | 103.3 | 24.8 | 78.5 | 24.0 | 36.8 | 2.4 | 1.6 | 61.7 |
| 10 | 467.0 | 361.3 | 105.7 | 25.4 | 80.3 | 25.0 | 37.5 | 2.3 | 1.7 | 63.9 |

P1 bridge: `49.0 + 17.2 − 26.9 − 3.1 − 1.1 ≈ 35.2`.

| P | NWC | Net PPE | Other assets | Invested capital | Cash | Debt | Owner flow |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 58.1 | 92.0 | 12.6 | 162.7 | 15.0 | 0 | 35.2 |
| 2 | 62.3 | 104.3 | 12.8 | 179.4 | 15.0 | 0 | 38.0 |
| 3 | 66.0 | 117.2 | 13.1 | 196.3 | 15.0 | 0 | 43.3 |
| 4 | 68.6 | 130.3 | 13.3 | 212.2 | 15.0 | 0 | 49.2 |
| 5 | 70.3 | 144.1 | 13.6 | 228.0 | 15.0 | 0 | 53.4 |
| 6 | 72.4 | 157.8 | 14.0 | 244.2 | 15.0 | 0 | 56.0 |
| 7 | 74.3 | 172.2 | 14.3 | 260.8 | 15.0 | 0 | 57.7 |
| 8 | 76.8 | 186.4 | 14.7 | 277.9 | 15.0 | 0 | 59.4 |
| 9 | 79.3 | 200.4 | 15.1 | 294.8 | 15.0 | 0 | 61.7 |
| 10 | 81.6 | 214.1 | 15.5 | 311.2 | 15.0 | 0 | 63.9 |

| P | External share | Recurring | E | Real DTC/store | DTC contribution | C | R |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9.8% | 0 | 0 | 1.24 | 25.0% | 1 | 0 |
| 2 | 10.8% | 1 | 0 | 1.24 | 25.5% | 1 | 0 |
| 3 | 11.8% | 1 | 0 | 1.26 | 26.0% | 1 | 0 |
| 4 | 12.6% | 1 | 1 | 1.27 | 26.5% | 1 | 0 |
| 5 | 13.3% | 1 | 1 | 1.28 | 26.8% | 1 | 0 |
| 6 | 13.9% | 1 | 1 | 1.29 | 26.8% | 1 | 0 |
| 7 | 14.5% | 1 | 1 | 1.29 | 26.7% | 1 | 0 |
| 8 | 14.9% | 1 | 1 | 1.29 | 26.5% | 1 | 0 |
| 9 | 15.3% | 1 | 1 | 1.29 | 26.3% | 1 | 0 |
| 10 | 15.5% | 1 | 1 | 1.29 | 26.0% | 1 | 0 |

`K=1`: P6–P10 owner-cash margin 7.8%.

Terminal: revenue 849.0; NI 81.9; D&A 25.5; capex 38.2; WC investment 1.6; other reinvestment 1.7; total reinvestment 16.1; owner cash 65.9. Reinvestment rate is 19.6%; `g/reinvestment=10.2%`; balance-sheet incremental return is 10.0%.

PV explicit cash is 314.6; P10 terminal value 917.6; PV terminal 381.3; equity 695.9; value **$56.44/share**. Rate sensitivity at 8.18%/9.18%/10.18% is **$66.19/$56.44/$49.09**. P5-ratios-held value is $89.75.

The modest terminal return above `r` is supported only by research’s structural protected-IP moat—renewable trademarks, copyrights and trade secrets. Patents expiring in 2032–2033 support no terminal excess return. [J; M1]

## O2 Channel migration

| P | End | Stores | DTC prod. | DTC | Commercial | Franchise | Revenue | Growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 379 | 1.24 | 469.4 | 50.7 | 4.8 | 524.9 | 1.4% |
| 2 | 2028-10-29 | 376 | 1.23 | 463.3 | 61.8 | 5.2 | 530.4 | 1.0% |
| 3 | 2029-10-29 | 372 | 1.23 | 456.1 | 74.2 | 5.6 | 535.9 | 1.0% |
| 4 | 2030-10-29 | 368 | 1.22 | 449.0 | 87.5 | 6.0 | 542.5 | 1.2% |
| 5 | 2031-10-29 | 364 | 1.21 | 441.9 | 101.5 | 6.3 | 549.7 | 1.3% |
| 6 | 2032-10-29 | 360 | 1.21 | 434.8 | 115.8 | 6.7 | 557.3 | 1.4% |
| 7 | 2033-10-29 | 356 | 1.20 | 428.7 | 129.6 | 7.1 | 565.4 | 1.5% |
| 8 | 2034-10-29 | 352 | 1.20 | 423.9 | 143.9 | 7.4 | 575.2 | 1.7% |
| 9 | 2035-10-29 | 348 | 1.21 | 420.3 | 158.3 | 7.7 | 586.3 | 1.9% |
| 10 | 2036-10-29 | 344 | 1.21 | 417.6 | 172.5 | 8.0 | 598.1 | 2.0% |

| P | Gross profit | SG&A | Pretax | Tax | NI | D&A | Capex | WC inv. | Other | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 288.7 | 228.3 | 60.4 | 14.5 | 45.9 | 16.3 | 25.2 | 2.7 | 0.5 | 33.7 |
| 2 | 293.8 | 230.2 | 63.6 | 15.3 | 48.4 | 16.4 | 25.5 | 1.7 | 0.5 | 37.2 |
| 3 | 299.0 | 232.6 | 66.4 | 15.9 | 50.5 | 16.1 | 25.2 | 1.7 | 0.5 | 39.2 |
| 4 | 303.8 | 235.4 | 68.4 | 16.4 | 51.9 | 16.3 | 25.5 | 1.8 | 0.5 | 40.3 |
| 5 | 308.9 | 239.1 | 69.8 | 16.8 | 53.1 | 15.9 | 25.3 | 1.9 | 0.5 | 41.2 |
| 6 | 313.8 | 243.0 | 70.8 | 17.0 | 53.8 | 16.2 | 25.6 | 2.0 | 0.6 | 41.8 |
| 7 | 318.3 | 247.1 | 71.2 | 17.1 | 54.1 | 15.8 | 26.0 | 1.0 | 0.6 | 42.4 |
| 8 | 323.3 | 251.4 | 71.9 | 17.3 | 54.6 | 16.1 | 26.5 | 1.2 | 0.6 | 42.5 |
| 9 | 328.9 | 256.8 | 72.1 | 17.3 | 54.8 | 15.8 | 26.4 | 1.3 | 0.6 | 42.3 |
| 10 | 334.9 | 262.6 | 72.4 | 17.4 | 55.0 | 16.1 | 26.9 | 1.4 | 0.6 | 42.2 |

P1 bridge: `45.9 + 16.3 − 25.2 − 2.7 − 0.5 ≈ 33.7`.

| P | NWC | Net PPE | Other assets | Invested capital | Cash | Debt | Owner flow |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 57.7 | 91.2 | 12.1 | 161.1 | 15 | 0 | 33.7 |
| 2 | 59.4 | 101.1 | 11.8 | 172.3 | 15 | 0 | 37.2 |
| 3 | 61.1 | 111.0 | 11.6 | 183.6 | 15 | 0 | 39.2 |
| 4 | 62.9 | 121.0 | 11.3 | 195.2 | 15 | 0 | 40.3 |
| 5 | 64.9 | 131.2 | 11.0 | 207.1 | 15 | 0 | 41.2 |
| 6 | 66.9 | 141.4 | 10.8 | 219.1 | 15 | 0 | 41.8 |
| 7 | 67.8 | 152.4 | 10.6 | 230.8 | 15 | 0 | 42.4 |
| 8 | 69.0 | 163.6 | 10.3 | 242.9 | 15 | 0 | 42.5 |
| 9 | 70.4 | 174.9 | 10.1 | 255.4 | 15 | 0 | 42.3 |
| 10 | 71.8 | 186.5 | 9.9 | 268.2 | 15 | 0 | 42.2 |

| P | External share | Recurring | E | Real DTC/store | DTC contribution | C | R |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10.6% | 0 | 0 | 1.21 | 24% | 1 | 0 |
| 2 | 12.6% | 1 | 1 | 1.18 | 23% | 1 | 0 |
| 3 | 14.9% | 1 | 1 | 1.16 | 22% | 1 | 0 |
| 4 | 17.2% | 1 | 1 | 1.13 | 21% | 1 | 0 |
| 5 | 19.6% | 1 | 1 | 1.10 | 20% | 0 | 0 |
| 6 | 22.0% | 1 | 1 | 1.07 | 19% | 0 | 0 |
| 7 | 24.2% | 1 | 1 | 1.05 | 18% | 0 | 0 |
| 8 | 26.3% | 1 | 1 | 1.03 | 17% | 0 | 0 |
| 9 | 28.3% | 1 | 1 | 1.01 | 16% | 0 | 0 |
| 10 | 30.2% | 1 | 1 | 1.00 | 15% | 0 | 0 |

`K=1`: P6–P10 owner-cash margin 7.3%.

Terminal revenue is 610.1; NI 56.1; D&A 16.5; capex 27.5; WC investment 1.4; other reinvestment 0.6; owner cash 43.1. Reinvestment rate is 23.2%; return is 8.6% by reinvestment and 8.4% by the balance sheet, below `r`.

PV explicit cash is 252.5; PV terminal 249.3; equity 501.8; value **$40.69/share**. Rate sensitivity is **$47.19/$40.69/$35.78**. P5-ratios-held value is $40.51.

## O3 Core endurance

| P | End | Stores | DTC prod. | DTC | Commercial | Franchise | Revenue | Growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 381 | 1.25 | 476.6 | 42.4 | 4.5 | 523.4 | 1.1% |
| 2 | 2028-10-29 | 384 | 1.27 | 487.6 | 43.6 | 4.6 | 535.8 | 2.4% |
| 3 | 2029-10-29 | 388 | 1.30 | 502.5 | 44.9 | 4.7 | 552.1 | 3.0% |
| 4 | 2030-10-29 | 392 | 1.32 | 517.8 | 46.3 | 4.7 | 568.9 | 3.0% |
| 5 | 2031-10-29 | 396 | 1.35 | 533.6 | 47.4 | 4.8 | 585.9 | 3.0% |
| 6 | 2032-10-29 | 400 | 1.37 | 549.7 | 48.6 | 4.9 | 603.3 | 3.0% |
| 7 | 2033-10-29 | 404 | 1.40 | 566.3 | 49.6 | 5.0 | 621.0 | 2.9% |
| 8 | 2034-10-29 | 408 | 1.43 | 583.4 | 50.6 | 5.1 | 639.1 | 2.9% |
| 9 | 2035-10-29 | 412 | 1.46 | 600.9 | 51.6 | 5.2 | 657.7 | 2.9% |
| 10 | 2036-10-29 | 416 | 1.49 | 618.9 | 52.6 | 5.3 | 676.9 | 2.9% |

| P | Gross profit | SG&A | Pretax | Tax | NI | D&A | Capex | WC inv. | Other | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 286.8 | 228.2 | 58.6 | 14.1 | 44.6 | 16.8 | 25.1 | 0.5 | 0.5 | 35.2 |
| 2 | 294.7 | 233.1 | 61.6 | 14.8 | 46.8 | 17.1 | 25.7 | 1.3 | 0.5 | 36.4 |
| 3 | 304.8 | 240.2 | 64.6 | 15.5 | 49.1 | 17.7 | 25.9 | 1.7 | 0.6 | 38.5 |
| 4 | 314.6 | 247.5 | 67.1 | 16.1 | 51.0 | 17.6 | 26.7 | 1.2 | 0.6 | 40.1 |
| 5 | 324.6 | 254.9 | 69.7 | 16.7 | 53.0 | 18.2 | 26.9 | 1.8 | 0.6 | 41.8 |
| 6 | 334.8 | 263.0 | 71.8 | 17.2 | 54.6 | 18.7 | 27.8 | 1.2 | 0.6 | 43.7 |
| 7 | 344.7 | 271.4 | 73.3 | 17.6 | 55.7 | 18.6 | 27.9 | 1.8 | 0.6 | 43.9 |
| 8 | 354.7 | 279.9 | 74.8 | 17.9 | 56.8 | 19.2 | 28.8 | 1.2 | 0.6 | 45.4 |
| 9 | 365.1 | 288.8 | 76.3 | 18.3 | 58.0 | 19.7 | 28.9 | 1.9 | 0.7 | 46.2 |
| 10 | 375.7 | 297.8 | 77.8 | 18.7 | 59.2 | 20.3 | 29.8 | 1.3 | 0.7 | 47.7 |

P1 bridge: `44.6 + 16.8 − 25.1 − 0.5 − 0.5 ≈ 35.2`.

| P | NWC | Net PPE | Other assets | Invested capital | Cash | Debt | Owner flow |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 55.5 | 90.7 | 12.1 | 158.3 | 15 | 0 | 35.2 |
| 2 | 56.8 | 100.1 | 11.8 | 168.7 | 15 | 0 | 36.4 |
| 3 | 58.5 | 109.3 | 11.4 | 179.3 | 15 | 0 | 38.5 |
| 4 | 59.7 | 119.3 | 11.1 | 190.1 | 15 | 0 | 40.1 |
| 5 | 61.5 | 129.0 | 10.8 | 201.3 | 15 | 0 | 41.8 |
| 6 | 62.7 | 139.0 | 10.5 | 212.2 | 15 | 0 | 43.7 |
| 7 | 64.6 | 149.2 | 10.2 | 224.0 | 15 | 0 | 43.9 |
| 8 | 65.8 | 159.8 | 9.8 | 235.4 | 15 | 0 | 45.4 |
| 9 | 67.7 | 170.0 | 9.5 | 247.2 | 15 | 0 | 46.2 |
| 10 | 69.0 | 180.4 | 9.2 | 258.7 | 15 | 0 | 47.7 |

| P | External share | E | Real DTC/store | DTC contribution | C | R |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8.9% | 0 | 1.23 | 25.0% | 1 | 0 |
| 2 | 9.0% | 0 | 1.22 | 25.0% | 1 | 0 |
| 3 | 9.0% | 0 | 1.22 | 25.2% | 1 | 0 |
| 4 | 9.0% | 0 | 1.22 | 25.3% | 1 | 0 |
| 5 | 8.9% | 0 | 1.22 | 25.4% | 1 | 0 |
| 6 | 8.9% | 0 | 1.22 | 25.5% | 1 | 0 |
| 7 | 8.8% | 0 | 1.22 | 25.5% | 1 | 0 |
| 8 | 8.7% | 0 | 1.22 | 25.4% | 1 | 0 |
| 9 | 8.6% | 0 | 1.22 | 25.3% | 1 | 0 |
| 10 | 8.6% | 0 | 1.22 | 25.2% | 1 | 0 |

`K=1`: P6–P10 owner-cash margin 7.1%.

Terminal revenue is 687.0; NI 60.0; D&A 20.6; capex 30.2; WC investment 1.0; other reinvestment 0.7; owner cash 48.7. Reinvestment rate is 18.9%; return is 7.9%/7.8%, below `r`.

PV explicit cash is 260.4; PV terminal 263.5; equity 523.9; value **$42.48/share**. Rate sensitivity is **$49.07/$42.48/$37.43**. P5-ratios-held value is $48.34.

## O4 Expansion overreach

| P | End | Stores | DTC prod. | DTC | Commercial | Franchise | Revenue | Growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 390 | 1.24 | 483.0 | 43.6 | 4.6 | 531.2 | 2.6% |
| 2 | 2028-10-29 | 405 | 1.24 | 501.6 | 45.8 | 4.7 | 552.1 | 3.9% |
| 3 | 2029-10-29 | 420 | 1.24 | 522.8 | 48.1 | 4.9 | 575.7 | 4.3% |
| 4 | 2030-10-29 | 435 | 1.25 | 544.1 | 50.5 | 5.0 | 599.7 | 4.2% |
| 5 | 2031-10-29 | 450 | 1.26 | 565.7 | 52.5 | 5.2 | 623.4 | 4.0% |
| 6 | 2032-10-29 | 460 | 1.27 | 584.1 | 54.6 | 5.3 | 644.0 | 3.3% |
| 7 | 2033-10-29 | 470 | 1.29 | 605.7 | 56.2 | 5.5 | 667.5 | 3.6% |
| 8 | 2034-10-29 | 480 | 1.31 | 631.0 | 57.9 | 5.7 | 694.6 | 4.1% |
| 9 | 2035-10-29 | 488 | 1.34 | 654.3 | 59.7 | 5.8 | 719.8 | 3.6% |
| 10 | 2036-10-29 | 494 | 1.37 | 675.6 | 61.5 | 6.0 | 743.1 | 3.2% |

| P | Gross profit | SG&A | Pretax | Tax | NI | D&A | Capex | WC inv. | Other | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 289.5 | 236.4 | 53.1 | 12.7 | 40.4 | 17.5 | 34.5 | 8.7 | 2.1 | 12.5 |
| 2 | 299.8 | 247.4 | 52.5 | 12.6 | 39.9 | 19.3 | 38.6 | 8.0 | 2.2 | 10.3 |
| 3 | 310.9 | 259.1 | 51.8 | 12.4 | 39.4 | 21.3 | 43.2 | 8.8 | 2.3 | 6.4 |
| 4 | 322.0 | 271.0 | 51.0 | 12.2 | 38.7 | 23.4 | 48.0 | 9.3 | 2.4 | 2.4 |
| 5 | 333.5 | 283.7 | 49.9 | 12.0 | 37.9 | 24.9 | 49.9 | 6.7 | 2.5 | 3.8 |
| 6 | 342.6 | 294.3 | 48.3 | 11.6 | 36.7 | 25.8 | 50.2 | 6.4 | 2.6 | 3.2 |
| 7 | 353.8 | 303.7 | 50.1 | 12.0 | 38.0 | 26.7 | 50.1 | 3.8 | 2.7 | 8.3 |
| 8 | 368.1 | 315.3 | 52.8 | 12.7 | 40.1 | 27.8 | 50.0 | 4.3 | 2.8 | 10.8 |
| 9 | 382.2 | 326.8 | 55.4 | 13.3 | 42.1 | 28.8 | 49.7 | 2.6 | 2.9 | 15.8 |
| 10 | 395.3 | 337.4 | 58.0 | 13.9 | 44.1 | 29.7 | 49.0 | 1.4 | 3.0 | 20.3 |

P1 bridge: `40.4 + 17.5 − 34.5 − 8.7 − 2.1 ≈ 12.5`.

| P | NWC | Net PPE | Other assets | Invested capital | Cash | Debt | Owner flow |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 63.7 | 99.4 | 13.6 | 176.8 | 15 | 0 | 12.5 |
| 2 | 71.8 | 119.7 | 14.9 | 206.3 | 15 | 0 | 10.3 |
| 3 | 80.6 | 142.6 | 16.1 | 239.3 | 15 | 0 | 6.4 |
| 4 | 89.9 | 168.4 | 17.4 | 275.7 | 15 | 0 | 2.4 |
| 5 | 96.6 | 194.5 | 18.6 | 309.8 | 15 | 0 | 3.8 |
| 6 | 103.0 | 220.3 | 19.9 | 343.2 | 15 | 0 | 3.2 |
| 7 | 106.8 | 245.0 | 21.2 | 373.0 | 15 | 0 | 8.3 |
| 8 | 111.1 | 268.6 | 22.6 | 402.4 | 15 | 0 | 10.8 |
| 9 | 113.7 | 290.9 | 24.1 | 428.7 | 15 | 0 | 15.8 |
| 10 | 115.2 | 311.7 | 25.5 | 452.5 | 15 | 0 | 20.3 |

| P | External share | E | Real DTC/store | DTC contribution | C | R |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9.1% | 0 | 1.21 | 24.0% | 1 | 0 |
| 2 | 9.2% | 0 | 1.19 | 23.5% | 1 | 0 |
| 3 | 9.2% | 0 | 1.17 | 23.0% | 1 | 0 |
| 4 | 9.3% | 0 | 1.16 | 22.5% | 1 | 0 |
| 5 | 9.3% | 0 | 1.14 | 22.0% | 1 | 0 |
| 6 | 9.3% | 0 | 1.13 | 21.5% | 1 | 0 |
| 7 | 9.3% | 0 | 1.12 | 21.0% | 1 | 0 |
| 8 | 9.2% | 0 | 1.12 | 20.8% | 1 | 0 |
| 9 | 9.1% | 0 | 1.12 | 20.5% | 1 | 0 |
| 10 | 9.1% | 0 | 1.12 | 20.2% | 1 | 0 |

`K=0`: P6–P10 owner-cash margin 1.7%.

Terminal revenue is 754.2; NI 44.7; D&A 30.2; capex 49.8; WC investment 1.7; other reinvestment 3.0; owner cash 20.4. Reinvestment rate is 54.5%; return is 2.8%/2.7%.

PV explicit cash is 56.4; PV terminal 110.1; equity 166.6; value **$13.51/share**. Rate sensitivity is **$16.07/$13.51/$11.58**. P5-ratios-held value is $9.43.

O4 is the closest partition boundary. Its P10 real DTC/store remains just above $1.120232 million and contribution remains just above 20%, while `K` decisively fails. No other outcome’s final tests are met.

## O5 Relevance fade

| P | End | Stores | DTC prod. | DTC | Commercial | Franchise | Revenue | Growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 365 | 1.22 | 445.2 | 38.2 | 4.1 | 487.6 | −5.8% |
| 2 | 2028-10-29 | 352 | 1.20 | 420.8 | 35.5 | 3.8 | 460.2 | −5.6% |
| 3 | 2029-10-29 | 339 | 1.18 | 399.2 | 33.4 | 3.6 | 436.2 | −5.2% |
| 4 | 2030-10-29 | 326 | 1.16 | 378.1 | 31.7 | 3.4 | 413.3 | −5.3% |
| 5 | 2031-10-29 | 313 | 1.15 | 359.4 | 30.5 | 3.3 | 393.1 | −4.9% |
| 6 | 2032-10-29 | 300 | 1.14 | 342.7 | 29.6 | 3.2 | 375.5 | −4.5% |
| 7 | 2033-10-29 | 289 | 1.14 | 330.2 | 29.0 | 3.1 | 362.3 | −3.5% |
| 8 | 2034-10-29 | 280 | 1.15 | 321.5 | 28.7 | 3.1 | 353.3 | −2.5% |
| 9 | 2035-10-29 | 274 | 1.16 | 317.8 | 28.7 | 3.1 | 349.5 | −1.1% |
| 10 | 2036-10-29 | 270 | 1.18 | 317.8 | 28.8 | 3.1 | 349.7 | 0.1% |

| P | Gross profit | SG&A | Pretax | Tax | NI | D&A | Capex | WC inv. | Other | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 253.5 | 219.4 | 34.1 | 8.2 | 25.9 | 15.6 | 17.1 | −6.2 | 1.0 | 29.7 |
| 2 | 234.7 | 207.1 | 27.6 | 6.6 | 21.0 | 14.7 | 15.2 | −5.0 | 0.9 | 24.6 |
| 3 | 218.1 | 196.3 | 21.8 | 5.2 | 16.6 | 13.5 | 13.5 | −4.5 | 0.9 | 20.2 |
| 4 | 202.5 | 186.0 | 16.5 | 4.0 | 12.6 | 12.4 | 12.0 | −4.1 | 0.8 | 16.3 |
| 5 | 188.7 | 176.9 | 11.8 | 2.8 | 9.0 | 11.4 | 10.6 | −3.7 | 0.8 | 12.6 |
| 6 | 178.4 | 169.0 | 9.4 | 2.3 | 7.1 | 10.5 | 9.8 | −3.3 | 0.8 | 10.4 |
| 7 | 170.3 | 163.0 | 7.2 | 1.7 | 5.5 | 9.8 | 9.1 | −2.8 | 0.7 | 8.3 |
| 8 | 165.3 | 158.3 | 7.1 | 1.7 | 5.4 | 9.2 | 8.8 | −2.4 | 0.7 | 7.4 |
| 9 | 163.6 | 155.9 | 7.7 | 1.8 | 5.8 | 8.7 | 8.7 | −1.3 | 0.7 | 6.4 |
| 10 | 164.4 | 155.6 | 8.7 | 2.1 | 6.6 | 8.7 | 8.7 | −0.7 | 0.7 | 6.6 |

P1 bridge: `25.9 + 15.6 − 17.1 − (−6.2 WC release) − 1.0 ≈ 29.7`.

| P | NWC | Net PPE | Other assets | Invested capital | Cash | Debt | Owner flow |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 48.8 | 83.7 | 12.6 | 145.1 | 15 | 0 | 29.7 |
| 2 | 43.7 | 84.9 | 12.8 | 141.4 | 15 | 0 | 24.6 |
| 3 | 39.3 | 85.6 | 13.0 | 137.8 | 15 | 0 | 20.2 |
| 4 | 35.1 | 85.8 | 13.2 | 134.1 | 15 | 0 | 16.3 |
| 5 | 31.5 | 85.6 | 13.4 | 130.5 | 15 | 0 | 12.6 |
| 6 | 28.2 | 85.4 | 13.6 | 127.2 | 15 | 0 | 10.4 |
| 7 | 25.4 | 85.1 | 13.9 | 124.4 | 15 | 0 | 8.3 |
| 8 | 23.0 | 85.3 | 14.1 | 122.3 | 15 | 0 | 7.4 |
| 9 | 21.7 | 85.7 | 14.4 | 121.7 | 15 | 0 | 6.4 |
| 10 | 21.0 | 86.1 | 14.6 | 121.7 | 15 | 0 | 6.6 |

| P | External share | E | Real DTC/store | DTC contribution | C | R |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8.7% | 0 | 1.20 | 22.0% | 1 | 0 |
| 2 | 8.6% | 0 | 1.15 | 20.0% | 1 | 0 |
| 3 | 8.5% | 0 | 1.11 | 18.0% | 0 | 0 |
| 4 | 8.5% | 0 | 1.07 | 16.0% | 0 | 0 |
| 5 | 8.6% | 0 | 1.04 | 14.5% | 0 | 0 |
| 6 | 8.7% | 0 | 1.01 | 13.5% | 0 | 0 |
| 7 | 8.9% | 0 | 0.99 | 12.5% | 0 | 0 |
| 8 | 9.0% | 0 | 0.98 | 12.0% | 0 | 0 |
| 9 | 9.1% | 0 | 0.97 | 12.0% | 0 | 0 |
| 10 | 9.1% | 0 | 0.97 | 12.0% | 0 | 0 |

`K=0`: P6–P10 owner-cash margin 2.2%. Positive cash during contraction is materially supported by working-capital release and is not evidence of franchise health.

Terminal revenue is 351.5; NI 6.7; D&A 8.8; capex 8.8; WC investment 0.1; other reinvestment 0.7; owner cash 5.9. Reinvestment rate is 12.1%; terminal return is 4.1% by both methods.

PV explicit cash is 103.0; PV terminal 28.1; equity 131.1; value **$10.63/share**. Rate sensitivity is **$11.45/$10.63/$9.96**. P5-ratios-held value is $10.48.

## O6 Capital crisis

| P | End | Stores | DTC prod. | DTC | Commercial | Franchise | Revenue | Growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 340 | 1.15 | 389.3 | 29.1 | 3.1 | 421.5 | −18.6% |
| 2 | 2028-10-29 | 300 | 1.01 | 302.3 | 17.4 | 1.9 | 321.6 | −23.7% |

| P | Gross profit | SG&A | Pretax/NI | D&A | Capex | WC inv. | Other | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 189.7 | 231.9 | −42.2 | 14.8 | 12.6 | 4.0 | 4.2 | −48.3 |
| 2 | 128.7 | 193.0 | −64.3 | 9.6 | 3.2 | 11.7 | 6.4 | −76.1 |

No tax benefit is recognized. P1 bridge: `−42.2 + 14.8 − 12.6 − 4.0 − 4.2 ≈ −48.3`.

| P | NWC | Net PPE | Other assets | Invested capital | Cash | Debt | Owner funding | Cumulative funding |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 59.0 | 80.1 | 15.9 | 155.0 | 15 | 0 | 48.3 | 48.3 |
| 2 | 70.8 | 74.2 | 21.8 | 166.8 | 15 | 0 | 76.1 | 124.4 |

| P | External share | E | Real DTC/store | DTC contribution | C | R |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7.6% | 0 | 1.12 | 10% | 0 | 0 |
| 2 | 6.0% | 0 | 0.97 | 5% | 0 | 1 |

The operating schedule ends at the P2 restructuring. No post-filing working-capital liquidation is attributed to common. Discounted pre-event owner flows are **−$108.0 million**, or **−$8.76/share unfloored**. The modeled common recovery is zero [J], so the equity floor binds and reported value is **$0.00/share**.

The $124.4 million owner-funding need exceeds the disclosed $39.5 million revolver availability. This contradiction is intrinsic to O6 and triggers `R`. [F/J; M2 lines 1234–1254]

## Terminal comparison

| ID | P10 growth | Terminal `g` | Reinvestment rate | `g/reinvestment` | Balance-sheet return | Compared with `r` | P5 ratios held |
|---|---:|---:|---:|---:|---:|---|---:|
| O1 | 4.0% | 2.0% | 19.6% | 10.2% | 10.0% | Above only under structural protected IP | $89.75 |
| O2 | 2.0% | 2.0% | 23.2% | 8.6% | 8.4% | Below | $40.51 |
| O3 | 2.9% | 1.5% | 18.9% | 7.9% | 7.8% | Below | $48.34 |
| O4 | 3.2% | 1.5% | 54.5% | 2.8% | 2.7% | Below | $9.43 |
| O5 | 0.1% | 0.5% | 12.1% | 4.1% | 4.1% | Below | $10.48 |
| O6 | N/A | None | N/A | N/A | N/A | Restructuring | $0.00 |

Every operating path ends P10 growth within approximately two percentage points of terminal `g`. The O1 P5 sensitivity is not selected because it capitalizes 5.5% growth indefinitely despite the absence of a structural distribution moat.

## Limitations

- Comparable sales, transactions, average ticket, e-commerce revenue and average store count are not disclosed. Ending-store productivity is the reproducible proxy.
- Commercial revenue combines wholesale, licensing and entertainment with different economics.
- No October 29 balance sheet exists; P0 is estimated from August actuals and prior Q3 seasonality.
- Other-reinvestment cash and its D&A allocation are not separately disclosed.
- P5-ratios-held sensitivities are mechanical, not additional outcomes.
- O6’s zero recovery is a judgment for its representative path, not a claim that every restructuring leaves common with zero.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| First DCF for recurring core-plus-external platform | O1 | 18% → 18% | Not set → $56.44 |
| First DCF for external-channel migration | O2 | 12% → 12% | Not set → $40.69 |
| First DCF for durable core | O3 | 40% → 40% | Not set → $42.48 |
| First DCF for capital-consuming expansion | O4 | 8% → 8% | Not set → $13.51 |
| First DCF for non-restructuring decline | O5 | 21% → 21% | Not set → $10.63 |
| Pre-event funding plus zero recovery | O6 | 1% → 1% | Not set → $0.00 floor; −$8.76 unfloored |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Brand flywheel | 18% | **$56.44** |
| O2 | Channel migration | 12% | **$40.69** |
| O3 | Core endurance | 40% | **$42.48** |
| O4 | Expansion overreach | 8% | **$13.51** |
| O5 | Relevance fade | 21% | **$10.63** |
| O6 | Capital crisis | 1% | **$0.00** |