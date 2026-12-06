# QXO — Review stage

The corrected model remains at **$8.22 per share**. Every post-refutation outcome value was independently reproduced, Compare made no adopted changes, and the final JSON passes parsing, uniqueness, numeric-type, probability-sum, and table-matching checks.

One small non-valuation error was fixed: Refute labeled O5’s 5.65% period-10 margin as policy owner cash. It is the **pre-borrow** margin; policy owner cash including net borrowing is **5.96%**. Probabilities and values are unchanged.

All schedule amounts below are USD millions except per-share values and ratios. Forecast figures are derived amounts; probabilities remain disclosed judgments.

## Constants and source verification

| Input | Value | Classification and evidence |
|---|---:|---|
| Valuation date | November 9, 2026 | Sourced from PowerShell date |
| Treasury ten-year yield | 4.88% | Sourced fact: [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 9, 2026 row, 10-year column |
| Implied ERP | 4.20% | Sourced fact: [Damodaran, monthly implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), October 1, 2026 adjusted-payout observation |
| Equity hurdle \(r\) | **9.08%** | Derived: 4.88% + 4.20% |
| Diluted shares | 1,707.991565 million | Derived ceiling from [QXO Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1236275/000162828026056919/qxo-20260630.htm), cover and Note 7 |
| Excess assets | $449.6 million | Judgment based on the [QXO pro forma balance sheet](https://www.sec.gov/Archives/edgar/data/1236275/000110465926062862/tm2612209d8_ex99-5.htm), combined balance sheet and Notes 3–7 |
| Opening debt / invested capital | $8,959.8 / $27,625.7 million | Sourced inputs and derived \(L=32.43284333\%\) |
| Probability sum | **1.000000000** | Recomputed exactly |

The applied source findings remain supported:

- QXO’s preliminary Q3 table reports $4,895 million revenue, supporting the $19,580 million annualized run rate used in R1. [QXO, November 9, 2026 Form 8-K Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1236275/000162828026071846/qxoq3-26preliminaryresults.htm), preliminary income statement and adjusted-EBITDA reconciliation.
- QXO reported 1,150 branches, while Home Depot reported more than 1,250 SRS locations. [QXO November transcript](https://www.sec.gov/Archives/edgar/data/1236275/000095014226002986/eh260853599_ex9901.htm), lines 17–19; [Home Depot FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/354950/000162828026019436/hd-20260201.htm), Item 1.
- TopBuild describes relatively low local entry barriers and intense competition, while Beacon’s customer contracts were less than one year. This supports R2’s outcome-dependent—not perpetual structural—density advantage. [TopBuild FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1633931/000110465926020481/bld-20251231x10k.htm), Items 1 and 1A; [Beacon FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1124941/000112494125000021/becn-20241231.htm), Item 1 and Note 2.

Sources were re-opened November 9, 2026 at 19:18 CST.

## Sequential effect reproduction

R1 uses \(0.25\times52/92=14.1304348\%\) of period 1 at the known run rate and 85.8695652% at the outcome run rate.

| Outcome | Before R1 | After R1 | Final after R2 | R1 effect | R2 sequential effect |
|---|---:|---:|---:|---:|---:|
| O1 | $0.000000 | $0.000000 | $0.000000 | $0.000000 | — |
| O2 | $0.000000 | $0.000000 | $0.000000 | $0.000000 | — |
| O3 | $10.677553 | $10.691449 | $10.691449 | +$0.013897 | — |
| O4 | $16.159901 | $16.085754 | $15.166215 | −$0.074146 | −$0.919539 |
| O5 | $9.128008 | $9.137562 | $9.137562 | +$0.009554 | — |
| **Weighted** | **$8.392357** | **$8.385404** | **$8.219886** | **−$0.006954** | **−$0.165517** |

These reproduce Refute’s rounded effects of −$0.01 for R1 and −$0.17 for R2.

## Change-log audit

| Finding | Outcome | Recorded change | Review result |
|---|---|---|---|
| R1 | O1–O5 | $0.00/$0.00/$10.68/$16.16/$9.13 → $0.00/$0.00/$10.69/$16.09/$9.14 | Reproduced |
| R2 | O4 | $16.09 → $15.17 | Reproduced |
| R3 | O3 | Acquisition-test resolution P5 → P4 | Reproduced: $4.5 billion × 13.5% = $607.5 million |
| R4 | O1 | Post-event rows changed to not applicable | Confirmed; P4–P10 are not valued |
| R5 | O5 | Description changed to reflect the residual rule | Confirmed, subject to V1’s margin-label fix |
| Compare | All | No adopted discrepancy | Confirmed; no schedule or value changed |

No applied finding changed the TTM baseline, so it is not reprinted.

## Period-1 timing correction

| Outcome | Original P1 revenue | Corrected P1 revenue | Corrected EBITDA margin |
|---|---:|---:|---:|
| O1 | 18,050.4 | **18,266.5** | 7.0% |
| O2 | 18,893.4 | **18,990.4** | 10.0% |
| O3 | 19,421.5 | **19,443.9** | 11.5% |
| O4 | 20,112.8 | **20,037.6** | 11.8% |
| O5 | 19,460.3 | **19,477.2** | 11.4% |

R1 changes the starting revenue and therefore the subsequent compounded schedules for all five outcomes; consequently, all five corrected schedules follow.

## O1 — Capital Reset

| P | End | Revenue | Adj. EBITDA | Margin | Net income |
|---|---|---:|---:|---:|---:|
| P1 | 2027-11-09 | 18,266.5 | 1,278.7 | 7.0% | −1,382.9 |
| P2 | 2028-11-09 | 16,472.9 | 658.9 | 4.0% | −1,770.6 |
| P3 | 2029-11-09 | 14,495.0 | 145.0 | 1.0% | −2,136.9 |

| P | D&A | Capex | ΔWC | Other reinvestment | Net borrowing | Owner cash | Debt | Discount factor | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 1,388.3 | 182.7 | −187.4 | 0.0 | −451.8 | −441.7 | 8,508.0 | 1.0908 | −404.9 |
| P2 | 1,136.6 | 131.8 | −489.2 | 0.0 | −484.6 | −761.1 | 8,023.4 | 1.1898 | −639.6 |
| P3 | 884.2 | 87.0 | −527.2 | 0.0 | −429.6 | −1,242.0 | 7,593.9 | 1.2979 | −956.9 |

P4–P10 and terminal balances are not applicable after the P3 capital reset. Explicit PV is −$2,001.52 million; after $449.6 million excess assets, unfloored equity is −$1,551.92 million and reported common value is **$0.00**.

## O2 — Integration Erosion

| P | End | Revenue | Adj. EBITDA | Margin | Net income |
|---|---|---:|---:|---:|---:|
| P1 | 2027-11-09 | 18,990.4 | 1,899.0 | 10.0% | −842.2 |
| P2 | 2028-11-09 | 18,114.0 | 1,539.7 | 8.5% | −879.2 |
| P3 | 2029-11-09 | 17,664.0 | 1,324.8 | 7.5% | −811.0 |
| P4 | 2030-11-09 | 17,646.1 | 1,305.8 | 7.4% | −594.8 |
| P5 | 2031-11-09 | 17,857.9 | 1,267.9 | 7.1% | −414.9 |
| P6 | 2032-11-09 | 18,162.0 | 1,235.0 | 6.8% | −271.4 |
| P7 | 2033-11-09 | 18,526.2 | 1,222.7 | 6.6% | −126.1 |
| P8 | 2034-11-09 | 18,935.1 | 1,211.8 | 6.4% | 2.4 |
| P9 | 2035-11-09 | 19,353.0 | 1,199.9 | 6.2% | 72.1 |
| P10 | 2036-11-09 | 19,780.2 | 1,186.8 | 6.0% | 113.0 |

| P | D&A | Capex | ΔWC | Other reinvestment | Net borrowing | Owner cash | Debt | Discount factor | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 1,443.3 | 227.9 | 195.2 | 0.0 | −330.9 | −152.8 | 8,628.9 | 1.0908 | −140.1 |
| P2 | 1,249.9 | 199.3 | −77.1 | 0.0 | −365.8 | −117.2 | 8,263.2 | 1.1898 | −98.5 |
| P3 | 1,077.5 | 176.6 | −33.5 | 0.0 | −303.0 | −179.7 | 7,960.1 | 1.2979 | −138.5 |
| P4 | 935.2 | 176.5 | −2.8 | 0.0 | −247.0 | −80.2 | 7,713.1 | 1.4157 | −56.6 |
| P5 | 803.6 | 178.6 | −2.9 | 0.0 | −203.7 | 9.4 | 7,509.5 | 1.5443 | 6.1 |
| P6 | 672.0 | 199.8 | 10.2 | 0.0 | −149.8 | 40.8 | 7,359.6 | 1.6845 | 24.2 |
| P7 | 555.8 | 222.3 | 17.9 | 0.0 | −102.3 | 87.1 | 7,257.3 | 1.8375 | 47.4 |
| P8 | 454.4 | 246.2 | 23.1 | 0.0 | −60.1 | 127.6 | 7,197.2 | 2.0043 | 63.7 |
| P9 | 367.7 | 270.9 | 22.7 | 0.0 | −24.0 | 122.1 | 7,173.2 | 2.1863 | 55.9 |
| P10 | 316.5 | 276.9 | 61.9 | 0.0 | 7.3 | 97.8 | 7,180.5 | 2.3848 | 41.0 |

## O3 — Acquisition Expansion

| P | End | Revenue | Adj. EBITDA | Margin | Net income |
|---|---|---:|---:|---:|---:|
| P1 | 2027-11-09 | 19,443.9 | 2,236.1 | 11.5% | −555.1 |
| P2 | 2028-11-09 | 20,974.7 | 2,517.0 | 12.0% | −206.1 |
| P3 | 2029-11-09 | 23,496.9 | 3,007.6 | 12.8% | 148.2 |
| P4 | 2030-11-09 | 26,378.9 | 3,561.1 | 13.5% | 507.1 |
| P5 | 2031-11-09 | 29,216.6 | 4,090.3 | 14.0% | 878.5 |
| P6 | 2032-11-09 | 31,951.5 | 4,569.1 | 14.3% | 1,210.3 |
| P7 | 2033-11-09 | 34,513.8 | 5,004.5 | 14.5% | 1,598.3 |
| P8 | 2034-11-09 | 36,908.0 | 5,388.6 | 14.6% | 1,960.1 |
| P9 | 2035-11-09 | 39,071.5 | 5,743.5 | 14.7% | 2,306.7 |
| P10 | 2036-11-09 | 40,831.1 | 6,043.0 | 14.8% | 2,645.3 |

| P | D&A | Capex | ΔWC | Other reinvestment | Net borrowing | Owner cash | Debt | Discount factor | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 1,477.7 | 291.7 | 166.0 | 0.0 | −330.9 | 134.2 | 8,628.9 | 1.0908 | 123.0 |
| P2 | 1,510.2 | 314.6 | 159.0 | 1,000.0 | −11.8 | −181.4 | 8,617.1 | 1.1898 | −152.5 |
| P3 | 1,621.3 | 376.0 | 311.2 | 1,700.0 | 248.4 | −369.2 | 8,865.5 | 1.2979 | −284.5 |
| P4 | 1,714.6 | 422.1 | 350.7 | 1,800.0 | 278.3 | −72.7 | 9,143.8 | 1.4157 | −51.3 |
| P5 | 1,753.0 | 467.5 | 333.2 | 1,600.0 | 210.0 | 440.9 | 9,353.9 | 1.5443 | 285.5 |
| P6 | 1,789.3 | 511.2 | 308.1 | 1,400.0 | 139.5 | 919.8 | 9,493.3 | 1.6845 | 546.0 |
| P7 | 1,725.7 | 552.2 | 274.3 | 1,200.0 | 97.6 | 1,395.0 | 9,590.9 | 1.8375 | 759.2 |
| P8 | 1,660.9 | 590.5 | 242.2 | 1,000.0 | 55.7 | 1,843.9 | 9,646.6 | 2.0043 | 920.0 |
| P9 | 1,562.9 | 625.1 | 281.3 | 800.0 | 46.6 | 2,209.7 | 9,693.2 | 2.1863 | 1,010.7 |
| P10 | 1,429.1 | 653.3 | 228.8 | 500.0 | −15.3 | 2,677.1 | 9,677.9 | 2.3848 | 1,122.6 |

## O4 — Platform Breakthrough

| P | End | Revenue | Adj. EBITDA | Margin | Net income |
|---|---|---:|---:|---:|---:|
| P1 | 2027-11-09 | 20,037.6 | 2,364.4 | 11.8% | −451.9 |
| P2 | 2028-11-09 | 21,297.5 | 2,726.1 | 12.8% | 73.7 |
| P3 | 2029-11-09 | 22,765.9 | 3,232.8 | 14.2% | 590.1 |
| P4 | 2030-11-09 | 24,335.7 | 3,650.4 | 15.0% | 1,042.7 |
| P5 | 2031-11-09 | 25,889.3 | 3,986.9 | 15.4% | 1,475.9 |
| P6 | 2032-11-09 | 27,409.4 | 4,275.9 | 15.6% | 1,823.4 |
| P7 | 2033-11-09 | 28,850.3 | 4,558.4 | 15.8% | 2,185.3 |
| P8 | 2034-11-09 | 30,138.5 | 4,792.0 | 15.9% | 2,508.2 |
| P9 | 2035-11-09 | 31,207.0 | 4,961.9 | 15.9% | 2,753.3 |
| P10 | 2036-11-09 | 32,085.8 | 5,101.6 | 15.9% | 2,913.3 |

| P | D&A | Capex | ΔWC | Other reinvestment | Net borrowing | Owner cash | Debt | Discount factor | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 1,522.9 | 360.7 | 151.9 | 0.0 | −327.7 | 230.7 | 8,632.1 | 1.0908 | 211.5 |
| P2 | 1,469.5 | 383.4 | 69.9 | 0.0 | −329.6 | 760.4 | 8,302.5 | 1.1898 | 639.1 |
| P3 | 1,388.7 | 409.8 | 84.4 | 0.0 | −290.1 | 1,194.5 | 8,012.4 | 1.2979 | 920.3 |
| P4 | 1,289.8 | 438.0 | 82.4 | 0.0 | −249.5 | 1,562.6 | 7,762.9 | 1.4157 | 1,103.7 |
| P5 | 1,139.1 | 440.1 | 64.7 | 0.0 | −205.7 | 1,904.4 | 7,557.2 | 1.5443 | 1,233.2 |
| P6 | 1,014.1 | 466.0 | 127.6 | 0.0 | −136.4 | 2,107.6 | 7,420.8 | 1.6845 | 1,251.2 |
| P7 | 865.5 | 490.5 | 112.3 | 0.0 | −85.2 | 2,362.8 | 7,335.5 | 1.8375 | 1,285.9 |
| P8 | 723.3 | 482.2 | 119.3 | 0.0 | −39.5 | 2,590.5 | 7,296.0 | 2.0043 | 1,292.5 |
| P9 | 592.9 | 499.3 | 122.9 | 0.0 | 9.5 | 2,733.5 | 7,305.5 | 2.1863 | 1,250.3 |
| P10 | 513.4 | 513.4 | 101.1 | 0.0 | 32.8 | 2,845.0 | 7,338.3 | 2.3848 | 1,193.0 |

## O5 — Durable Distribution

| P | End | Revenue | Adj. EBITDA | Margin | Net income |
|---|---|---:|---:|---:|---:|
| P1 | 2027-11-09 | 19,477.2 | 2,220.4 | 11.4% | −554.9 |
| P2 | 2028-11-09 | 20,003.7 | 2,340.4 | 11.7% | −205.1 |
| P3 | 2029-11-09 | 20,943.5 | 2,513.2 | 12.0% | 127.0 |
| P4 | 2030-11-09 | 22,070.4 | 2,714.7 | 12.3% | 417.4 |
| P5 | 2031-11-09 | 23,401.8 | 2,925.2 | 12.5% | 737.5 |
| P6 | 2032-11-09 | 24,789.3 | 3,148.2 | 12.7% | 1,013.9 |
| P7 | 2033-11-09 | 26,164.8 | 3,349.1 | 12.8% | 1,290.6 |
| P8 | 2034-11-09 | 27,486.1 | 3,545.7 | 12.9% | 1,560.5 |
| P9 | 2035-11-09 | 28,728.3 | 3,734.7 | 13.0% | 1,797.5 |
| P10 | 2036-11-09 | 29,854.5 | 3,881.1 | 13.0% | 1,969.3 |

| P | D&A | Capex | ΔWC | Other reinvestment | Net borrowing | Owner cash | Debt | Discount factor | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 1,480.3 | 272.7 | 170.8 | 0.0 | −336.3 | 145.6 | 8,623.5 | 1.0908 | 133.5 |
| P2 | 1,380.3 | 280.1 | 16.3 | 250.0 | −270.4 | 358.3 | 8,353.1 | 1.1898 | 301.1 |
| P3 | 1,277.6 | 293.2 | 70.6 | 300.0 | −199.0 | 541.7 | 8,154.0 | 1.2979 | 417.3 |
| P4 | 1,169.7 | 309.0 | 90.4 | 350.0 | −136.3 | 701.4 | 8,017.7 | 1.4157 | 495.4 |
| P5 | 1,029.7 | 327.6 | 110.9 | 400.0 | −62.0 | 866.6 | 7,955.7 | 1.5443 | 561.2 |
| P6 | 917.2 | 347.1 | 110.2 | 400.0 | −19.5 | 1,054.4 | 7,936.3 | 1.6845 | 626.0 |
| P7 | 784.9 | 366.3 | 126.5 | 400.0 | 35.0 | 1,217.7 | 7,971.2 | 1.8375 | 662.7 |
| P8 | 659.7 | 384.8 | 114.1 | 350.0 | 61.4 | 1,432.6 | 8,032.6 | 2.0043 | 714.8 |
| P9 | 545.8 | 402.2 | 127.8 | 300.0 | 92.2 | 1,605.6 | 8,124.8 | 2.1863 | 734.4 |
| P10 | 477.7 | 418.0 | 140.8 | 200.0 | 91.2 | 1,779.4 | 8,215.9 | 2.3848 | 746.1 |

## Terminal and valuation checks

| Outcome | Terminal revenue | Net income | D&A | Capex | ΔWC | Other reinvestment | Net investment | Net borrowing | Owner cash | \(g\) | RONIC | Terminal value | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | N/A | 0.0 | 0.0 |
| O2 | 20,076.9 | 119.9 | 321.2 | 281.1 | 43.0 | 329.2 | 332.1 | 107.7 | −104.5 | 1.5% | 2.24% | −1,378.0 | −577.8 |
| O3 | 41,851.9 | 2,725.0 | 1,464.8 | 669.6 | 132.7 | 1,552.6 | 890.2 | 288.7 | 2,123.5 | 2.5% | 9.08% | 32,272.2 | 13,532.5 |
| O4 | 32,887.9 | 2,994.0 | 526.2 | 526.2 | 92.2 | 838.2 | 930.4 | 301.8 | 2,365.3 | 2.5% | **9.08%** | 35,947.2 | 15,073.5 |
| O5 | 30,451.6 | 2,012.4 | 487.2 | 426.3 | 74.6 | 524.5 | 538.3 | 174.6 | 1,648.7 | 2.0% | 9.08% | 23,286.9 | 9,764.7 |

| Outcome | Explicit PV | Terminal PV | Excess assets | Unfloored equity | Reported equity | Per share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | −2,001.52 | 0.00 | 449.60 | −1,551.92 | 0.00 | **$0.00** |
| O2 | −195.55 | −577.85 | 449.60 | −323.79 | 0.00 | **$0.00** |
| O3 | 4,278.82 | 13,532.49 | 449.60 | 18,260.91 | 18,260.91 | **$10.69** |
| O4 | 10,380.69 | 15,073.47 | 449.60 | 25,903.77 | 25,903.77 | **$15.17** |
| O5 | 5,392.56 | 9,764.72 | 449.60 | 15,606.88 | 15,606.88 | **$9.14** |

All 43 applicable operating-balance-sheet rows reconcile invested capital to debt plus operating equity within \(10^{-18}\). Interest is charged on opening debt, net borrowing equals \(L\) times net investment, excess assets are added once, and terminal cash is calculated from period 11 and discounted from period 10.

## Partition review

| Outcome | Observable review result | Assignment |
|---|---|---|
| O1 | Capital reset occurs in P3 | O1 has first priority; subsequent tests are irrelevant |
| O2 | Cumulative relative underperformance and sub-9% margin satisfy the two-period erosion test in P4 | O2 after O1 fails |
| O3 | P4 cumulative acquired revenue is $4.5 billion; at 13.5% margin, annualized acquired EBITDA is $607.5 million | O3’s alternative $500 million test passes in P4 |
| O4 | P4 current-perimeter EBITDA $3,650.4 million; P4 pre-borrow cash margin 7.45%; early/late outgrowth counts 3/6; late cash count 6 | All O4 tests pass after O1–O3 fail |
| O5 | P4 current-perimeter EBITDA $2,600.5 million and pre-borrow cash margin 3.80%; P10 acquisitions total $2.95 billion | Fails O3 and O4; correctly remains the residual |

The order O1 → O2 → O3 → O4 → O5 prevents every pairwise overlap. O5 receives every future that fails the preceding tests, preserving joint coverage. Cross-cutting shocks remain assigned according to their consequence. No revised probability rationale contradicts the schedules.

## Remaining limitations

The prior unresolved findings remain unchanged: the 1.0× future acquisition-sales cost, judgmental excess-cash balance, fully diluted security ceiling, and absent NOL roll-forward. Review found no new evidence permitting a unique correction, and none of their unapplied effects enters the weighted value.

The reproducible review calculation is in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/QXO/QXO-20261109T234028Z-215c/workings/06-review-final.ps1).

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Capital Reset | 8% | $0.00 |
| O2 | Integration Erosion | 18% | $0.00 |
| O3 | Acquisition Expansion | 24% | $10.69 |
| O4 | Platform Breakthrough | 18% | $15.17 |
| O5 | Durable Distribution | 32% | $9.14 |

**Weighted fair value: $8.22 per share.**

The unrounded schedules produce $8.21988646697. Weighting the displayed cent-rounded outcome values produces $8.2210; both round to $8.22. Probabilities sum exactly to 1.00.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute R5 called 5.65% O5’s P10 policy owner-cash margin. Recalculation gives pre-borrow owner cash of approximately $1,688.2 million / $29,854.5 million = **5.65%**, while policy owner cash including $91.2 million net borrowing is $1,779.4 million / $29,854.5 million = **5.96%**. Correct the label; the schedule was already correct | Confirmed | Yes | O1–O5 $0.00; weighted **$0.00**, exact |

```json
[
  {
    "id": "O1",
    "name": "Capital Reset",
    "description": "A financing or liquidity break causes restructuring, default, or another capital reset before the operating plan can create value for common shareholders.",
    "probability": 0.08,
    "fair_value": 0.00
  },
  {
    "id": "O2",
    "name": "Integration Erosion",
    "description": "Absent a capital reset, two consecutive periods of company-specific integration damage or material relative underperformance with sub-9% adjusted EBITDA margin produce persistently weak owner cash and halt growth M&A.",
    "probability": 0.18,
    "fair_value": 0.00
  },
  {
    "id": "O3",
    "name": "Acquisition Expansion",
    "description": "Absent a capital reset or integration erosion, post-valuation acquisitions add at least $5 billion of revenue, $500 million of annualized adjusted EBITDA, or one deal of at least 20% of immediately preceding revenue or assets.",
    "probability": 0.24,
    "fair_value": 10.69
  },
  {
    "id": "O4",
    "name": "Platform Breakthrough",
    "description": "Absent the first three outcomes, the current perimeter reaches at least $3.5 billion of adjusted EBITDA by period 4, clears the owner-cash and organic-outgrowth tests, and sustains cash conversion.",
    "probability": 0.18,
    "fair_value": 15.17
  },
  {
    "id": "O5",
    "name": "Durable Distribution",
    "description": "QXO remains a going concern without the capital-reset, integration-erosion, material-acquisition, or platform-breakthrough conditions, while achieving moderate distribution improvement and smaller tuck-ins.",
    "probability": 0.32,
    "fair_value": 9.14
  }
]
```