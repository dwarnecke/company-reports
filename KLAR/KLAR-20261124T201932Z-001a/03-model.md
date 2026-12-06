Constants — `r = 0.0933 = 0.0492 + 0.0441` with no intermediate rounding: 4.92% nominal 10-year par yield on 2026-11-23 ([U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” 11/23/2026 row, retrieved 2026-11-24](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) plus 4.41% trailing-12-month adjusted-payout U.S. implied ERP on 2026-11-01 ([Aswath Damodaran/NYU Stern, “Equity Risk Premiums,” November 1 estimate, retrieved 2026-11-24](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date 2026-11-24; diluted shares 386.040853 million; excess assets $0.0 million; `L = 965 / 3,328 = 28.99639423%`; units are USD millions except rates and per-share values.

All forecast figures below are derived model outputs. Inputs designated as judgments are identified in the assumptions section. SBC remains an expense throughout and is never added back.

## Model structure

Klarna reports one operating segment. The schedules therefore use its three economic revenue streams—transaction and service revenue, gains on receivable sales, and interest income—rather than inventing legal segments. The opening operating balance sheet is:

- Operating assets: $18,939 million.
- Operating liabilities: $15,611 million, comprising reported liabilities less $734 million of senior, subordinated and commercial-paper financing.
- Debt-equivalent financing claims: $965 million, comprising $457 million senior bonds, $177 million subordinated debt, $100 million commercial paper, and $231 million AT1/non-controlling capital.
- Common equity: $2,363 million.
- Invested capital: $3,328 million.

Thus, $18,939 = $15,611 + $965 + $2,363`. Deposits, receivable-backed warehouse funding, liabilities to financial institutions, derivatives and merchant funding are operating because they exist with the financial assets they fund. The $58 million lease liability is also operating; Klarna’s pensions are defined-contribution arrangements with no continuing pension obligation. These classifications use Klarna’s [Q3 2026 interim report, pp. 5, 17–18 and 20–21](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm) and [2025 Form 20-F, Notes 9, 14, 15, 21 and 28](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), retrieved 2026-11-24.

Period 1 runs from 2026-11-25 through 2027-11-24. It contains 37/92 of Q4 2026 and 328/365 of FY2027. The full Q4 revenue input is the $1,057 million midpoint of management’s $1,017–$1,097 million guidance. The modeled allocation is $712 million transaction/service, $60 million receivable-sale gains and $285 million interest; the gains assumption is above Q3’s $53 million because management explicitly expected Q4 gains to be higher. Management also guided to $414–$444 million of Q4 TMD, $100–$120 million of adjusted operating income and positive net income. ([Klarna, “Q3’26 Earnings Release,” pp. 9–10, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074361/exhibitno992earningsrele.htm))

No balance-sheet or excess-cash adjustment is made for October 1–November 24. The only quantified subsequent event was an up-to-$150 million asset-backed warehouse facility whose first draw occurred after September 30; no draw amount was disclosed. It is operating funding rather than `L` debt. Treating the undisclosed interim movement as zero is a limitation, not evidence that cash did not move. ([Klarna Q3 interim report, Note 19, p. 31](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm), retrieved 2026-11-24.)

## O1 — Network compounds

Probability: 30%.

### Revenue and income schedule

| P | Period end | Transaction/service | Receivable gains | Interest | Revenue | Operating contribution | Cash opex | D&A | SBC | Operating income | Financing charge | Cash tax | Net income to common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 3,127.1 | 271.1 | 1,359.2 | 4,757.5 | 1,974.3 | 1,451.0 | 104.7 | 166.5 | 252.1 | 62.7 | 28.4 | 161.0 |
| 2 | 2028-11-24 | 3,502.4 | 298.2 | 1,631.1 | 5,431.7 | 2,308.5 | 1,629.5 | 119.5 | 184.7 | 374.8 | 67.3 | 46.1 | 261.4 |
| 3 | 2029-11-24 | 3,887.6 | 322.1 | 1,908.3 | 6,118.1 | 2,661.4 | 1,804.8 | 128.5 | 201.9 | 526.2 | 71.7 | 68.2 | 386.3 |
| 4 | 2030-11-24 | 4,276.4 | 344.6 | 2,175.5 | 6,796.5 | 3,024.5 | 1,971.0 | 142.7 | 217.5 | 693.2 | 77.3 | 92.4 | 523.6 |
| 5 | 2031-11-24 | 4,661.3 | 365.3 | 2,436.6 | 7,463.2 | 3,380.8 | 2,134.5 | 156.7 | 231.4 | 858.3 | 82.0 | 138.4 | 637.9 |
| 6 | 2032-11-24 | 5,034.2 | 383.6 | 2,680.2 | 8,098.0 | 3,725.1 | 2,283.6 | 162.0 | 251.0 | 1,028.4 | 87.2 | 225.9 | 715.3 |
| 7 | 2033-11-24 | 5,386.6 | 400.8 | 2,894.7 | 8,682.1 | 4,037.2 | 2,431.0 | 173.6 | 260.5 | 1,172.1 | 91.6 | 259.3 | 821.2 |
| 8 | 2034-11-24 | 5,709.8 | 416.9 | 3,097.3 | 9,223.9 | 4,335.2 | 2,564.2 | 184.5 | 276.7 | 1,309.8 | 95.7 | 291.4 | 922.7 |
| 9 | 2035-11-24 | 6,006.7 | 432.7 | 3,283.1 | 9,722.5 | 4,598.7 | 2,673.7 | 194.4 | 291.7 | 1,438.9 | 99.1 | 321.6 | 1,018.3 |
| 10 | 2036-11-24 | 6,277.0 | 447.9 | 3,447.3 | 10,172.1 | 4,831.7 | 2,797.3 | 203.4 | 305.2 | 1,525.8 | 102.6 | 341.6 | 1,081.6 |

“Operating contribution” is revenue after processing, credit provisions and asset-linked operating funding costs but before the separately reclassified financing claims.

### Owner cash-flow schedule

| P | Net income | D&A | Capex | Working-capital investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 161.0 | 104.7 | 47.6 | 29.9 | 267.3 | 240.1 | 69.6 | (9.5) | (8.7) |
| 2 | 261.4 | 119.5 | 59.7 | (3.5) | 297.3 | 234.1 | 67.9 | 95.2 | 79.6 |
| 3 | 386.3 | 128.5 | 73.4 | (6.7) | 358.7 | 296.9 | 86.1 | 175.5 | 134.3 |
| 4 | 523.6 | 142.7 | 88.4 | 0.0 | 305.1 | 250.7 | 72.7 | 345.6 | 241.9 |
| 5 | 637.9 | 156.7 | 104.5 | (1.5) | 331.1 | 277.4 | 80.4 | 441.0 | 282.3 |
| 6 | 715.3 | 162.0 | 121.5 | (3.0) | 275.1 | 231.6 | 67.2 | 550.9 | 322.6 |
| 7 | 821.2 | 173.6 | 138.9 | (4.6) | 259.5 | 220.2 | 63.9 | 664.8 | 356.1 |
| 8 | 922.7 | 184.5 | 156.8 | (1.4) | 207.7 | 178.6 | 51.8 | 795.9 | 389.9 |
| 9 | 1,018.3 | 194.4 | 184.7 | (2.1) | 198.8 | 187.0 | 54.2 | 885.5 | 396.8 |
| 10 | 1,081.6 | 203.4 | 203.4 | 2.2 | 147.8 | 150.1 | 43.5 | 975.1 | 399.6 |

### Operating balance sheet

| P | Operating assets | Consumer receivables | Other operating assets | Operating liabilities | Financing claims | Common equity | Invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 20,219.2 | 10,466.4 | 9,752.8 | 16,651.1 | 1,034.6 | 2,533.5 | 3,568.1 |
| 2 | 21,998.3 | 11,406.5 | 10,591.8 | 18,196.1 | 1,102.5 | 2,699.7 | 3,802.2 |
| 3 | 23,676.9 | 12,236.1 | 11,440.8 | 19,577.8 | 1,188.6 | 2,910.5 | 4,099.1 |
| 4 | 25,079.3 | 12,913.4 | 12,165.8 | 20,729.5 | 1,261.3 | 3,088.5 | 4,349.8 |
| 5 | 26,270.3 | 13,433.7 | 12,836.6 | 21,643.2 | 1,341.7 | 3,285.5 | 4,627.2 |
| 6 | 27,371.2 | 13,928.5 | 13,442.7 | 22,512.4 | 1,408.9 | 3,449.9 | 4,858.8 |
| 7 | 28,346.9 | 14,325.4 | 14,021.5 | 23,267.9 | 1,472.7 | 3,606.3 | 5,079.0 |
| 8 | 29,239.8 | 14,758.3 | 14,481.5 | 23,982.2 | 1,524.5 | 3,733.1 | 5,257.6 |
| 9 | 29,945.3 | 15,069.9 | 14,875.4 | 24,500.7 | 1,578.7 | 3,865.9 | 5,444.6 |
| 10 | 30,516.3 | 15,258.1 | 15,258.1 | 24,921.6 | 1,622.2 | 3,972.4 | 5,594.7 |

### Valuation

| PV periods 1–10 | P11 NOPAT | `R` | P11 NOPAT reinvested | P11 net investment | P11 net borrowing | P11 owner cash flow | Terminal value | PV terminal | Equity value | Unfloored/floored per share |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2,594.3 | 1,200.2 | 14.00% | 25.00% | 300.1 | 87.0 | 907.0 | 15,557.8 | 6,376.1 | 8,970.4 | $23.24 / $23.24 |

Period-10 revenue growth is 4.62%, within 1.12 percentage points of `g = 3.5%`; operating margin is 15.0%. The terminal value supplies 71% of equity value, so the result remains highly dependent on persistent margin and moat assumptions.

## O2 — Competitive utility

Probability: 45%.

### Revenue and income schedule

| P | Period end | Transaction/service | Receivable gains | Interest | Revenue | Operating contribution | Cash opex | D&A | SBC | Operating income | Financing charge | Cash tax | Net income to common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 2,977.6 | 238.9 | 1,229.8 | 4,446.3 | 1,800.7 | 1,400.6 | 97.8 | 155.6 | 146.7 | 72.4 | 22.2 | 52.1 |
| 2 | 2028-11-24 | 3,200.9 | 238.9 | 1,352.8 | 4,792.6 | 1,965.0 | 1,500.1 | 105.4 | 162.9 | 196.5 | 75.4 | 24.0 | 97.1 |
| 3 | 2029-11-24 | 3,425.0 | 234.1 | 1,474.5 | 5,133.6 | 2,130.5 | 1,591.4 | 107.8 | 169.4 | 261.8 | 80.3 | 27.2 | 154.3 |
| 4 | 2030-11-24 | 3,647.6 | 229.4 | 1,592.5 | 5,469.5 | 2,297.2 | 1,684.6 | 114.9 | 175.0 | 322.7 | 84.8 | 35.7 | 202.2 |
| 5 | 2031-11-24 | 3,866.5 | 227.1 | 1,703.9 | 5,797.6 | 2,452.4 | 1,774.1 | 121.7 | 179.7 | 376.8 | 89.2 | 43.1 | 244.5 |
| 6 | 2032-11-24 | 4,079.1 | 227.1 | 1,806.2 | 6,112.5 | 2,603.9 | 1,858.2 | 122.2 | 189.5 | 434.0 | 93.3 | 51.1 | 289.6 |
| 7 | 2033-11-24 | 4,283.1 | 229.4 | 1,896.5 | 6,409.0 | 2,743.0 | 1,935.5 | 128.2 | 192.3 | 487.1 | 97.0 | 58.5 | 331.5 |
| 8 | 2034-11-24 | 4,475.8 | 234.0 | 1,981.8 | 6,691.7 | 2,877.4 | 2,007.5 | 133.8 | 200.7 | 535.3 | 100.4 | 65.2 | 369.7 |
| 9 | 2035-11-24 | 4,654.8 | 239.9 | 2,061.1 | 6,955.8 | 2,991.0 | 2,086.7 | 139.1 | 208.7 | 556.5 | 103.3 | 105.9 | 347.3 |
| 10 | 2036-11-24 | 4,817.8 | 247.1 | 2,133.2 | 7,198.1 | 3,095.2 | 2,159.4 | 144.0 | 215.9 | 575.8 | 105.9 | 112.8 | 357.2 |

### Owner cash-flow schedule

| P | Net income | D&A | Capex | Working-capital investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 52.1 | 97.8 | 44.5 | 25.2 | 168.2 | 140.1 | 40.6 | (47.4) | (43.3) |
| 2 | 97.1 | 105.4 | 52.7 | 5.2 | 269.7 | 222.2 | 64.4 | (60.6) | (50.7) |
| 3 | 154.3 | 107.8 | 61.6 | 5.1 | 252.3 | 211.3 | 61.3 | 4.3 | 3.3 |
| 4 | 202.2 | 114.9 | 71.1 | (0.4) | 244.8 | 200.6 | 58.2 | 59.7 | 41.8 |
| 5 | 244.5 | 121.7 | 81.2 | (1.2) | 229.8 | 188.1 | 54.5 | 111.0 | 71.0 |
| 6 | 289.6 | 122.2 | 91.7 | (2.0) | 204.5 | 171.9 | 49.8 | 167.5 | 98.1 |
| 7 | 331.5 | 128.2 | 102.5 | (2.9) | 180.9 | 152.4 | 44.2 | 223.3 | 119.6 |
| 8 | 369.7 | 133.8 | 113.8 | (3.6) | 160.3 | 136.6 | 39.6 | 272.7 | 133.6 |
| 9 | 347.3 | 139.1 | 132.2 | 2.6 | 122.3 | 118.0 | 34.2 | 263.5 | 118.1 |
| 10 | 357.2 | 144.0 | 144.0 | 2.4 | 167.2 | 169.6 | 49.2 | 236.8 | 97.0 |

### Operating balance sheet

| P | Operating assets | Consumer receivables | Other operating assets | Operating liabilities | Financing claims | Common equity | Invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 19,474.7 | 10,226.5 | 9,248.3 | 16,006.6 | 1,005.6 | 2,462.5 | 3,468.1 |
| 2 | 20,464.3 | 10,783.3 | 9,681.0 | 16,774.1 | 1,070.1 | 2,620.2 | 3,690.3 |
| 3 | 21,355.9 | 11,294.0 | 10,061.9 | 17,454.3 | 1,131.3 | 2,770.2 | 3,901.6 |
| 4 | 22,151.6 | 11,759.5 | 10,392.1 | 18,049.4 | 1,189.5 | 2,912.7 | 4,102.1 |
| 5 | 22,842.4 | 12,174.9 | 10,667.5 | 18,552.2 | 1,244.0 | 3,046.2 | 4,290.2 |
| 6 | 23,410.7 | 12,530.5 | 10,880.2 | 18,948.6 | 1,293.8 | 3,168.2 | 4,462.1 |
| 7 | 24,161.9 | 12,818.0 | 11,343.9 | 19,547.4 | 1,338.0 | 3,276.4 | 4,614.5 |
| 8 | 24,826.0 | 13,048.7 | 11,777.3 | 20,075.0 | 1,377.6 | 3,373.4 | 4,751.1 |
| 9 | 25,388.7 | 12,868.3 | 12,520.5 | 20,519.6 | 1,411.9 | 3,457.2 | 4,869.1 |
| 10 | 25,913.0 | 12,956.5 | 12,956.5 | 20,874.4 | 1,461.0 | 3,577.6 | 5,038.6 |

### Valuation

| PV periods 1–10 | P11 NOPAT | `R` | P11 NOPAT reinvested | P11 net investment | P11 net borrowing | P11 owner cash flow | Terminal value | PV terminal | Equity value | Unfloored/floored per share |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 588.5 | 450.8 | 9.33% | 32.1543% | 144.9 | 42.0 | 264.6 | 4,179.8 | 1,713.0 | 2,301.5 | $5.96 / $5.96 |

Period-10 revenue growth is 3.48%, within 0.48 points of `g = 3.0%`; operating margin is 8.0%. This outcome has no economic moat beyond period 10, so `R = r`. Approximately 74% of value is terminal.

## O3 — Credit retrenchment

Probability: 20%.

### Revenue and income schedule

| P | Period end | Transaction/service | Receivable gains | Interest | Revenue | Operating contribution | Cash opex | D&A | SBC | Operating income | Financing charge | Cash tax | Net income to common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 2,653.7 | 153.0 | 960.9 | 3,767.6 | 1,130.3 | 1,318.7 | 82.9 | 150.7 | (422.0) | 96.5 | 18.8 | (537.3) |
| 2 | 2028-11-24 | 2,521.0 | 107.1 | 816.8 | 3,444.9 | 1,085.1 | 1,171.3 | 75.8 | 130.9 | (292.8) | 76.5 | 17.2 | (386.5) |
| 3 | 2029-11-24 | 2,521.0 | 96.4 | 776.0 | 3,393.3 | 1,153.7 | 1,119.8 | 71.3 | 118.8 | (156.1) | 59.9 | 17.0 | (233.0) |
| 4 | 2030-11-24 | 2,571.4 | 91.6 | 776.0 | 3,438.9 | 1,238.0 | 1,117.7 | 72.2 | 113.5 | (65.3) | 51.2 | 17.2 | (133.7) |
| 5 | 2031-11-24 | 2,648.5 | 91.6 | 791.5 | 3,531.6 | 1,324.3 | 1,130.1 | 74.2 | 113.0 | 7.1 | 47.9 | 17.7 | (58.5) |
| 6 | 2032-11-24 | 2,728.0 | 92.5 | 815.2 | 3,635.7 | 1,399.7 | 1,156.2 | 72.7 | 112.7 | 58.2 | 47.1 | 18.2 | (7.1) |
| 7 | 2033-11-24 | 2,809.8 | 94.3 | 839.7 | 3,743.8 | 1,460.1 | 1,179.3 | 74.9 | 112.3 | 93.6 | 47.1 | 18.7 | 27.8 |
| 8 | 2034-11-24 | 2,888.5 | 96.2 | 864.9 | 3,849.6 | 1,520.6 | 1,212.6 | 77.0 | 115.5 | 115.5 | 47.1 | 19.2 | 49.1 |
| 9 | 2035-11-24 | 2,960.7 | 98.1 | 886.5 | 3,945.4 | 1,558.4 | 1,242.8 | 78.9 | 118.4 | 118.4 | 47.1 | 19.7 | 51.5 |
| 10 | 2036-11-24 | 3,025.9 | 100.1 | 908.7 | 4,034.6 | 1,593.7 | 1,270.9 | 80.7 | 121.0 | 121.0 | 47.1 | 20.2 | 53.8 |

### Owner cash-flow schedule

| P | Net income | D&A | Capex | Working-capital investment | Other reinvestment | Net investment | Net borrowing | Owner cash flow | Present value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (537.3) | 82.9 | 18.8 | 71.6 | (698.2) | (690.7) | (200.3) | (46.9) | (42.9) |
| 2 | (386.5) | 75.8 | 17.2 | (9.7) | (502.1) | (570.4) | (165.4) | 18.5 | 15.5 |
| 3 | (233.0) | 71.3 | 17.0 | (18.5) | (229.6) | (302.4) | (87.7) | (18.3) | (14.0) |
| 4 | (133.7) | 72.2 | 27.5 | 1.1 | (70.3) | (113.8) | (33.0) | (52.9) | (37.0) |
| 5 | (58.5) | 74.2 | 35.3 | (1.2) | 13.9 | (26.2) | (7.6) | (39.9) | (25.5) |
| 6 | (7.1) | 72.7 | 43.6 | (1.1) | 41.8 | 11.5 | 0.0 | (18.6) | (10.9) |
| 7 | 27.8 | 74.9 | 52.4 | (1.3) | 72.4 | 48.7 | 0.0 | (20.9) | (11.2) |
| 8 | 49.1 | 77.0 | 61.6 | (1.5) | 64.5 | 47.6 | 0.0 | 1.5 | 0.8 |
| 9 | 51.5 | 78.9 | 71.0 | (1.9) | 52.9 | 43.1 | 0.0 | 8.4 | 3.8 |
| 10 | 53.8 | 80.7 | 80.7 | 1.8 | 38.4 | 40.2 | 0.0 | 13.6 | 5.6 |

The negative borrowing in periods 1–5 is debt repayment accompanying the release of invested capital. Consistent with the outcome’s financing constraint, no lender-funded positive investment is assumed thereafter.

### Operating balance sheet

| P | Operating assets | Consumer receivables | Other operating assets | Operating liabilities | Financing claims | Common equity | Invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,940.1 | 6,404.9 | 7,535.2 | 11,302.8 | 764.7 | 1,872.6 | 2,637.3 |
| 2 | 11,023.6 | 4,995.1 | 6,028.5 | 8,956.7 | 599.3 | 1,467.6 | 2,066.9 |
| 3 | 9,569.2 | 4,411.3 | 5,157.9 | 7,804.6 | 511.6 | 1,252.9 | 1,764.5 |
| 4 | 8,872.4 | 4,126.7 | 4,745.7 | 7,221.7 | 478.6 | 1,172.0 | 1,650.7 |
| 5 | 8,511.1 | 4,061.3 | 4,449.8 | 6,886.6 | 471.1 | 1,153.5 | 1,624.5 |
| 6 | 8,362.1 | 3,999.3 | 4,362.8 | 6,726.0 | 471.1 | 1,165.0 | 1,636.1 |
| 7 | 8,423.7 | 4,043.4 | 4,380.3 | 6,738.9 | 471.1 | 1,213.7 | 1,684.7 |
| 8 | 8,469.1 | 4,042.1 | 4,427.0 | 6,736.8 | 471.1 | 1,261.3 | 1,732.3 |
| 9 | 8,482.5 | 4,024.3 | 4,458.3 | 6,707.1 | 471.1 | 1,304.4 | 1,775.4 |
| 10 | 8,472.7 | 4,034.6 | 4,438.1 | 6,657.1 | 471.1 | 1,344.5 | 1,815.6 |

### Valuation

| PV periods 1–10 | P11 NOPAT | `R` | P11 NOPAT reinvested | P11 net investment | P11 net borrowing | P11 owner cash flow | Terminal value | PV terminal | Equity value | Unfloored/floored per share |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| (116.0) | 93.8 | 9.33% | 21.4362% | 20.1 | 0.0 | 35.7 | 486.5 | 199.4 | 83.4 | $0.22 / $0.22 |

Period-10 revenue growth is 2.26%, within 0.26 points of `g = 2.0%`; operating margin is 3.0%. The low positive result is entirely dependent on eventual stabilization: explicit-period present value is negative.

## O4 — Bank resolution

Probability: 5%.

This is a recovery waterfall, not a going-concern DCF.

| Item | Amount | Basis |
|---|---:|---|
| Reported assets | 18,939.0 | Sourced |
| Asset recovery at 90% | 17,045.1 | Derived from judgment |
| Reported liabilities paid at par | (16,345.0) | Sourced |
| AT1/non-common claim | (231.0) | Sourced |
| Resolution costs at 3% of assets | (568.2) | Derived from judgment |
| Common recovery, unfloored | (99.1) | Derived |
| Unfloored value per share | $(0.26) | Derived |
| Floored value per share | $0.00 | Required floor |

The balance-sheet inputs come from the [Klarna Q3 interim report, p. 5](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm), retrieved 2026-11-24. The 90% recovery and 3% cost rates are judgments because no resolution valuation or asset-level liquidation marks are available. Common equity remains zero even if costs are omitted unless gross asset recovery exceeds approximately 87.5%; the exact recovery would depend heavily on receivable losses and the treatment of deposits and capital instruments in resolution.

## Material assumptions

### Revenue paths

The sourced anchor is FY2026 revenue guidance of $4.08–$4.16 billion, midpoint $4.12 billion. FY2026 modeled revenue streams are $2,773 million transaction/service, $239 million gains and $1,108 million interest. Q3 disclosed nine-month revenue was $3,063 million, including $2,062 million transaction/service revenue, $179 million gains and $823 million interest. ([Klarna Q3 interim report, pp. 3 and 11–16](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm); [Q3 earnings release, pp. 9–10](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074361/exhibitno992earningsrele.htm), retrieved 2026-11-24.)

All growth rates below are judgments implementing the weigh-stage operating paths:

- **O1:** FY2027 transaction/gain/interest growth is 14%/15%/25%. Periods 2–10 growth is respectively:
  - Transaction/service: 12%, 11%, 10%, 9%, 8%, 7%, 6%, 5.2%, 4.5%.
  - Gains: 10%, 8%, 7%, 6%, 5%, 4.5%, 4%, 3.8%, 3.5%.
  - Interest: 20%, 17%, 14%, 12%, 10%, 8%, 7%, 6%, 5%.
- **O2:** FY2027 growth is 8%/0%/12%; periods 2–10 are:
  - Transaction/service: 7.5%, 7%, 6.5%, 6%, 5.5%, 5%, 4.5%, 4%, 3.5%.
  - Gains: 0%, −2%, −2%, −1%, 0%, 1%, 2%, 2.5%, 3%.
  - Interest: 10%, 9%, 8%, 7%, 6%, 5%, 4.5%, 4%, 3.5%.
- **O3:** FY2027 growth is −5%/−40%/−15%; periods 2–10 are:
  - Transaction/service: −5%, 0%, 2%, 3%, 3%, 3%, 2.8%, 2.5%, 2.2%.
  - Gains: −30%, −10%, −5%, 0%, 1%, 2%, 2%, 2%, 2%.
  - Interest: −15%, −5%, 0%, 2%, 3%, 3%, 3%, 2.5%, 2.5%.

Management identified Fair Financing, card, network expansion and default-on PSP rollout as the principal current growth drivers, but the outcome-specific conversion rates are not disclosed and remain judgments. ([Klarna Q3 earnings release, pp. 4–6 and 9–10](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074361/exhibitno992earningsrele.htm), retrieved 2026-11-24.)

### Cost and capital ratios

The historical anchors, all derived as FY2025 plus nine months 2026 less nine months 2025, are TTM revenue $4,145 million, reported TMD $1,579 million or 38.1% of revenue, operating loss $21 million, D&A approximately $97 million, SBC $151 million and capex $34 million. The annual and interim source tables are in [Klarna’s 2025 Form 20-F, pp. 131–144 and cash-flow statement F-9](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm) and [Q3 interim report, pp. 3 and 8](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm), retrieved 2026-11-24.

The following period 1–10 sequences are percentages of revenue. They are judgments, except where they begin near the historical ratios:

- **O1**
  - Contribution: 41.5/42.5/43.5/44.5/45.3/46.0/46.5/47.0/47.3/47.5.
  - Cash opex: 30.5/30.0/29.5/29.0/28.6/28.2/28.0/27.8/27.5/27.5.
  - D&A: 2.2/2.2/2.1/2.1/2.1/2.0/2.0/2.0/2.0/2.0.
  - SBC: 3.5/3.4/3.3/3.2/3.1/3.1/3.0/3.0/3.0/3.0.
  - Capex: 1.0/1.1/1.2/1.3/1.4/1.5/1.6/1.7/1.9/2.0.
  - Working-capital balance: 1.5/1.25/1.0/0.9/0.8/0.7/0.6/0.55/0.5/0.5.
  - Invested capital: 75/70/67/64/62/60/58.5/57/56/55.
  - Operating liabilities: 350/335/320/305/290/278/268/260/252/245.
  - Consumer receivables: 220/210/200/190/180/172/165/160/155/150.
- **O2**
  - Contribution: 40.5/41.0/41.5/42.0/42.3/42.6/42.8/43.0/43.0/43.0.
  - Cash opex: 31.5/31.3/31.0/30.8/30.6/30.4/30.2/30.0/30.0/30.0.
  - D&A and SBC: same sequences as O1.
  - Capex: same sequence as O1.
  - Working-capital balance: 1.5/1.5/1.5/1.4/1.3/1.2/1.1/1.0/1.0/1.0.
  - Invested capital: 78/77/76/75/74/73/72/71/70/70.
  - Operating liabilities: 360/350/340/330/320/310/305/300/295/290.
  - Consumer receivables: 230/225/220/215/210/205/200/195/185/180.
- **O3**
  - Contribution: 30.0/31.5/34.0/36.0/37.5/38.5/39.0/39.5/39.5/39.5.
  - Cash opex: 35.0/34.0/33.0/32.5/32.0/31.8/31.5/31.5/31.5/31.5.
  - D&A: 2.2/2.2/2.1/2.1/2.1/2.0/2.0/2.0/2.0/2.0.
  - SBC: 4.0/3.8/3.5/3.3/3.2/3.1/3.0/3.0/3.0/3.0.
  - Capex: 0.5/0.5/0.5/0.8/1.0/1.2/1.4/1.6/1.8/2.0.
  - Working-capital balance: 3.0/3.0/2.5/2.5/2.4/2.3/2.2/2.1/2.0/2.0.
  - Invested capital: 70/60/52/48/46/45/45/45/45/45.
  - Operating liabilities: 300/260/230/210/195/185/180/175/170/165.
  - Consumer receivables: 170/145/130/120/115/110/108/105/102/100.

“Other reinvestment” is the balancing change in lending, liquidity and other operating capital after capex, D&A and normalized working capital. This prevents receivable growth and regulatory liquidity from disappearing merely because they are classified within bank operating cash flow.

Reported non-bank working-capital investment was −$68 million, −$104 million and $204 million in 2023–2025, but the TTM figure was $1,223 million because U.S. originating-bank settlement balances reversed. A normalized opening balance of 1% of revenue is therefore used instead of extrapolating the TTM cash-flow movement. This is a judgment and a significant limitation.

### Financing

`L = 28.99639423%` is derived from $965 million of debt-equivalent claims divided by $3,328 million invested capital. Each positive base-case net investment borrows `L × net investment` in O1 and O2; negative investment repays the same share. O3 repays debt during retrenchment but receives no new financing afterward. Existing claims are assumed refinanced and interest is charged on opening claims.

Modeled financing rates are judgments:

- O1: 6.5%.
- O2: 7.5%.
- O3: 10.0%.

They reflect a stack ranging from commercial paper issued at 2.20%–3.09%, senior notes at benchmark plus roughly 1.55%–2.25%, Tier 2 instruments at STIBOR/SOFR plus 7%–7.5%, and AT1 instruments at STIBOR plus 7%–9.5%. ([Klarna Q3 interim report, Note 9, pp. 17–18](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm); [2025 Form 20-F, pp. 146–148 and Note 14](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), retrieved 2026-11-24.)

### Tax

The modeled normalized tax rate is 24%. While the $2.1 billion disclosed gross loss carryforward remains, positive pretax income pays 15%; income beyond the remaining loss pool pays 24%. A minimum cash tax equal to 0.5% of revenue applies even in loss years, reflecting taxes in profitable jurisdictions. The terminal year always uses 24%.

The $2.1 billion pool is sourced from the 2025 Form 20-F; it was mainly Swedish and German and had no expiry, but Klarna did not recognize it because future use was not probable. Nine-month 2026 current tax was $45 million despite an $8 million consolidated pretax loss, showing that consolidated losses do not eliminate jurisdictional cash tax. ([2025 Form 20-F, Note 24, F-61–F-62](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm); [Q3 interim report, Note 17, p. 29](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm), retrieved 2026-11-24.) The exact jurisdictional usability is undisclosed, so the modeled schedule remains a judgment.

### Excess assets

Excess assets are $0.0 million. Klarna held $3,536 million cash, $2,796 million debt securities and $231 million reverse repos, but also had $12,733 million of deposits and regulatory liquidity requirements. Cash is concentrated at central banks and the filing does not identify an amount distributable to the listed parent without impairing regulated-bank liquidity or capital. ([Q3 interim report, pp. 5, 12 and 17–24](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm), retrieved 2026-11-24.) Treating every liquid asset as operating or trapped is conservative and should be revisited if parent-only liquidity or distributable excess capital is disclosed.

### Shares

The fixed 386.040853 million share count is derived from 380.350154 million ordinary shares, 3.695727 million parent RSUs and 1.994972 million ordinary-share equivalents of legacy RSUs. Options and warrants are not added because the research-stage diluted count excluded them and the model is required to hold that count constant. ([Q3 interim report, Notes 14–15, pp. 25–27](https://www.sec.gov/Archives/edgar/data/2003292/000162828026074554/exhibitno991klarnagroupp.htm), retrieved 2026-11-24.)

### Terminal growth, return and historical ROIC

CBO projects 1.8% average real GDP growth from 2027–2036 and inflation stabilizing near 2%, implying approximately 3.8% nominal economic growth before considering company-specific maturity. ([Congressional Budget Office, “The Budget and Economic Outlook: 2026 to 2036,” “Outlook for Output Growth” and “Inflation,” retrieved 2026-11-24](https://www.cbo.gov/publication/62105).) Terminal growth is therefore a judgment of 3.5% for O1, 3.0% for O2 and 2.0% for O3.

Reported TTM ROIC is derived as `−$21 million operating income / $3,303 million average invested capital = −0.64%`. Reclassifying an estimated 6.5% charge on the $965 million financing stack gives reclassified operating income of $41.7 million and after-tax ROIC of approximately 0.96%. Neither measure currently supports an excess-return assumption.

O1’s `R = 14%` is supported by a derived PayPal benchmark: annualized nine-month 2026 NOPAT of $4,644.9 million divided by $32,955 million of debt plus equity equals 14.09%. PayPal’s Q3 operating margin was 16.33%; Affirm’s was 14.82%. Inputs come from [PayPal’s Q3 2026 Form 10-Q, pp. 4–5](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm) and [Affirm’s quarter ended September 30, 2026 Form 10-Q, p. 7](https://www.sec.gov/Archives/edgar/data/1820953/000162828026071153/afrm-20260930.htm), retrieved 2026-11-24. The peers differ materially in funding, accounting and mix, so they are benchmarks rather than direct comparables.

| ID | `r` | Reported/reclassified TTM ROIC | `g` | `R` | P11 NOPAT reinvested |
|---|---:|---:|---:|---:|---:|
| O1 | 9.33% | −0.64% / 0.96% | 3.50% | 14.00% | 25.0000% |
| O2 | 9.33% | −0.64% / 0.96% | 3.00% | 9.33% | 32.1543% |
| O3 | 9.33% | −0.64% / 0.96% | 2.00% | 9.33% | 21.4362% |

### Sensitivity construction and limitations

- Rate sensitivities use 8.33% and 10.33%. O1 retains its 14% moat return; for O2 and O3, `R` changes with `r`.
- “Without new borrowing” permits repayment during disinvestment but no positive borrowing. Existing claims are refinanced.
- “Ratios held” fixes period-3 operating-margin components, capex, D&A and working-capital ratios from period 4 onward. Revenue growth and operating-capital intensity retain their base paths.
- Owners fund negative owner cash flow at `r`; no shares are issued.
- No stock price, analyst estimate, target price or reverse DCF was used.
- The largest unresolved modeling limitations are distributable regulatory capital, jurisdictional NOL use, the durability of receivable-sale gains, the grossing of the bank balance sheet, and peer-accounting differences.

The probability-weighted value from the unchanged weigh-stage probabilities is **$9.70 per share**.

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| O1 | 15.0% | Affirm Q1 FY2027 14.82%; PayPal Q3 2026 16.33%, both derived from SEC filings | Structural bank position plus outcome-dependent customer captivity, underwriting/scale and strategic PSP position | 14.00% | PayPal annualized nine-month 2026 NOPAT return on debt plus equity: 14.09% |
| O2 | 8.0% | Judgment below Affirm and PayPal because ongoing incentives, multi-homing and credit costs absorb scale | None capable of excess returns; bank licence remains but does not prevent economic competition | 9.33% | None; set equal to `r` |
| O3 | 3.0% | Judgment for a smaller payments/Pay Later utility after credit retrenchment | None; underwriting/captivity moat fails | 9.33% | None; set equal to `r` |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $29.02 | $19.18 | $21.35 | $12.76 |
| O2 | $7.15 | $5.04 | $5.09 | $2.81 |
| O3 | $0.30 | $0.15 | $0.22 | $0.00 |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Network compounds | 30% | $23.24 |
| O2 | Competitive utility | 45% | $5.96 |
| O3 | Credit retrenchment | 20% | $0.22 |
| O4 | Bank resolution | 5% | $0.00 |