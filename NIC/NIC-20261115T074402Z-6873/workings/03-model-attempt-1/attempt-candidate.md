Constants — `r = 9.56% = 5.15%` U.S. Treasury nominal 10-year par yield (November 13, 2026) `+ 4.41%` Damodaran monthly implied U.S. ERP, trailing 12-month adjusted payout (November 1, 2026), with no intermediate rounding; valuation date November 15, 2026; diluted shares 21.397385 million; excess assets $0; `L = $92.750m debt / $2,326.990m invested capital = 3.985835779%`; schedules are USD millions except per-share values in USD.

# NIC — Stage 03 Model

## Conclusion

The probability-weighted scenario value is **$92.22 per share**. No market quote, analyst estimate, consensus figure, price target, or reverse DCF entered the assumptions.

| Outcome | Probability | Per-share value | Value with net borrowing zero | −100 bp | +100 bp | Period-5 ratios held through terminal fade |
|---|---:|---:|---:|---:|---:|---:|
| O1 Integration compounds | 28% | **$120.08** | $118.93 | $137.77 | $106.49 | $127.04 |
| O2 Accretion normalizes | 46% | **$90.15** | $89.28 | $103.19 | $80.13 | $95.97 |
| O3 Franchise leakage | 15% | **$73.67** | $73.25 | $84.27 | $65.54 | $68.13 |
| O4 Credit retrenchment | 10% | **$60.76** | $60.48 | $70.18 | $53.55 | $10.67 |
| O5 Resolution event | 1% | **$0.3573** | $0.3573 | $0.3576 | $0.3570 | Not applicable |
| Probability-weighted scenario value | 100% | **$92.22** | — | — | — | — |

The calculation is reproduced in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/NIC/NIC-20261115T074402Z-6873/workings/03-model-dcf.ps1). PowerShell `[decimal]` arithmetic was used throughout, with repeated decimal multiplication for annual discount factors. The sole double-precision calculation is the 30/365 fractional-year discount on O5’s declared dividend.

“Fact” below means a directly disclosed amount, “derived” means arithmetic from disclosed inputs, and “judgment” identifies a forecast choice.

## Starting balance sheet and model mechanics

At September 30, 2026, earning assets are derived as:

`$510.531m cash + $1,980.623m AFS securities + $118.067m other investments + $10,882.449m loans + $9.080m loans held for sale = $13,500.750m.`

Opening deposits are $12,596.635 million, debt is $92.750 million, common equity is $2,234.240 million, and invested capital is $2,326.990 million. Tangible common equity is $1,274.581 million and tangible assets are $14,105.149 million. These facts and derived amounts come from the September 2026 balance sheet and tangible-equity reconciliation. [S3, S4]

The bank-specific operating funding treatment is:

- Deposit-funded share of asset growth: **90.306157%**, derived.
- Owner/debt-funded share: **9.693843%**, derived as `($1,274.581m TCE + $92.750m debt) / $14,105.149m tangible assets`.
- Deposits are operating liabilities, not debt.
- Other reinvestment equals the owner-funded share of the change in earning assets, plus any explicit capital-restoration requirement.
- Net borrowing equals `L × net investment`.
- Interest is charged on opening debt at 6.12%, the latest filed rate. Existing debt is assumed refinanced sustainably rather than redeemed and allowed to disappear: management’s redemption intention does not establish a different lender-provided debt share. [S3, Note 8]
- Acquisitions, dividends, and buybacks are not forecast as separate operating items. Shares remain constant. O5’s already-declared dividend is counted only as a supported pre-resolution receipt.
- Any owner funding shortfall would be an owner cash outflow discounted at `r`, without changing the share count. No O1–O4 annual path requires outside equity under the modeled assumptions.
- The common-equity floor does not bind in O1–O4. O5’s post-event recovery is zero, but its pre-event declared dividend leaves a positive $0.3573 value.

The principal formulas are:

`ending earning assets = opening earning assets × (1 + asset growth)`

`NII = average earning assets × pre-debt spread − opening debt × 6.12%`

`fee income = prior core-fee base × (1 + fee growth) + revenue synergy − Durbin cost`

`net income = revenue − noninterest expense − provision − tax`

`net investment = capex − D&A + working-capital investment + other reinvestment`

`owner cash = net income + D&A − capex − working-capital investment − other reinvestment + net borrowing`

`closing debt = opening debt + net borrowing`

`closing invested capital = opening invested capital + net investment`

`closing common equity = opening common equity + net investment − net borrowing`

`closing deposits = opening deposits + change in earning assets − other reinvestment`

## Period-one comparison

Q3 core annualized revenue is a derived **$700.064 million**: `($142.230m NII + $32.786m noninterest income excluding asset gains/losses) × 4`. Core annualized net income is $271.160 million, implying a 38.73% core margin. Annualized Q3 net capex is $22.620 million, derived from the incremental Q3 cash-flow expenditure. The effective tax rate was 21.5%. [S3, S4]

Management provided no numerical revenue, margin, capex, D&A, or tax guidance midpoint. Its current qualitative statement was that Q4 should give a “cleaner” view of earnings, while the merger presentation supplied the $38 million cost-saving target, finite purchase marks, and Durbin cost. [S4, S5]

| Outcome | Line | Model period 1 | Company guidance | Latest-quarter annualized run rate excluding identified one-offs | Period-one target or signed contract |
|---|---|---:|---|---:|---|
| O1 | Revenue | 708.7 | No numerical guidance | 700.1 | No signed revenue contract; modeled wealth/relationship synergy is a judgment |
| O1 | Net margin | 35.83% | No numerical guidance | 38.73% core | $38m annual pretax savings target; finite marks and Durbin costs apply |
| O1 | Capex | 28.3 | No numerical guidance | 22.6 | None |
| O1 | D&A | 42.1 | None | Standalone run rate unavailable | Filed intangible and servicing-right amortization schedule |
| O1 | Tax rate | 21.5% | None | 21.5% | None |
| O2 | Revenue | 680.7 | No numerical guidance | 700.1 | No signed revenue contract |
| O2 | Net margin | 31.99% | No numerical guidance | 38.73% core | Partial savings offset by Durbin, compliance, compensation, and mark runoff |
| O2 | Capex | 25.9 | No numerical guidance | 22.6 | None |
| O2 | D&A | 42.1 | None | Standalone run rate unavailable | Filed amortization schedule |
| O2 | Tax rate | 21.5% | None | 21.5% | None |
| O3 | Revenue | 612.5 | No numerical guidance | 700.1 | No signed revenue contract |
| O3 | Net margin | 24.02% | No numerical guidance | 38.73% core | Savings fail to offset customer, banker, deposit, and fee leakage |
| O3 | Capex | 20.8 | No numerical guidance | 22.6 | None |
| O3 | D&A | 42.1 | None | Standalone run rate unavailable | Filed amortization schedule |
| O3 | Tax rate | 21.5% | None | 21.5% | None |
| O4 | Revenue | 624.6 | No numerical guidance | 700.1 | No signed revenue contract |
| O4 | Net margin | 13.34% | No numerical guidance | 38.73% core | $50m period-one provision and $30m capital restoration are judgments |
| O4 | Capex | 18.7 | No numerical guidance | 22.6 | None |
| O4 | D&A | 42.1 | None | Standalone run rate unavailable | Filed amortization schedule |
| O4 | Tax rate | 21.5% | None | 21.5% | None |
| O5 | Revenue comparator | 500.0 | No numerical guidance | 700.1 | Illustrative pre-resolution path; it does not drive recovery value |
| O5 | Net margin comparator | (20.00%) | No numerical guidance | 38.73% core | No tax benefit credited |
| O5 | Capex comparator | 10.0 | No numerical guidance | 22.6 | Investment curtailed |
| O5 | D&A comparator | 42.1 | None | Standalone run rate unavailable | Filed amortization schedule plus depreciation judgment |
| O5 | Tax rate comparator | 0.0% | None | 21.5% | No benefit credited in resolution |

Period 1 covers November 15, 2026 through November 15, 2027. For O1–O4, the 46-day Q4 stub at the annualized Q3 core-revenue rate is $88.2 million. The remaining 319-day components and their annualized equivalents are:

| Outcome | 46-day Q4 stub | 319-day 2027 component | 2027 component annualized |
|---|---:|---:|---:|
| O1 | 88.2 | 620.5 | 709.9 |
| O2 | 88.2 | 592.5 | 677.9 |
| O3 | 88.2 | 524.3 | 599.8 |
| O4 | 88.2 | 536.4 | 613.7 |

The September 30 balance sheet is the latest available. Income or cash movements from October 1 through the November 15 valuation date are past and are not counted as future receipts. Because they were not separately disclosed, the model assumes they did not materially alter the September 30 operating balances. Future cash generation begins on November 15. The declared December dividend is treated separately only in O5.

## O1 — Integration compounds

The representative path assumes customer retention, realized cost savings, organic asset growth, modest fee cross-selling, and a controlled fade of purchase-accounting benefits. Revenue rises from $708.7 million in period 1 to $825.3 million in period 10 despite late-period spread normalization. The terminal-year revenue is $841.8 million.

### Income schedule

| Period | End date | Earning assets | NII | Fee income | Revenue | Noninterest expense | Provision | Tax | Net income | Net margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 14,175.8 | 571.4 | 137.3 | 708.7 | 368.5 | 16.7 | 69.5 | 253.9 | 35.83% |
| 2 | 2028-11-15 | 14,955.5 | 591.4 | 144.4 | 735.8 | 371.6 | 17.6 | 74.5 | 272.1 | 36.98% |
| 3 | 2029-11-15 | 15,703.2 | 607.2 | 155.0 | 762.2 | 381.1 | 21.0 | 77.4 | 282.7 | 37.09% |
| 4 | 2030-11-15 | 16,409.9 | 620.1 | 164.6 | 784.6 | 396.2 | 23.3 | 78.5 | 286.6 | 36.53% |
| 5 | 2031-11-15 | 17,066.3 | 629.7 | 173.7 | 803.5 | 409.8 | 25.6 | 79.1 | 288.9 | 35.96% |
| 6 | 2032-11-15 | 17,663.6 | 636.0 | 181.4 | 817.4 | 421.0 | 28.0 | 79.2 | 289.2 | 35.38% |
| 7 | 2033-11-15 | 18,193.5 | 638.8 | 188.4 | 827.2 | 430.1 | 28.9 | 79.2 | 289.0 | 34.94% |
| 8 | 2034-11-15 | 18,684.7 | 638.6 | 194.7 | 833.3 | 437.5 | 29.7 | 78.7 | 287.4 | 34.49% |
| 9 | 2035-11-15 | 19,114.5 | 635.6 | 200.3 | 835.9 | 443.0 | 30.5 | 77.9 | 284.5 | 34.03% |
| 10 | 2036-11-15 | 19,496.8 | 620.4 | 205.0 | 825.3 | 441.5 | 31.1 | 75.8 | 276.8 | 33.54% |

### Owner-cash and operating-balance-sheet schedule

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV owner cash | Deposits | Debt | Common equity | Invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 42.1 | 28.3 | 3.5 | 65.4 | 2.2 | 200.8 | 0.912742 | 183.3 | 13,206.2 | 95.0 | 2,287.3 | 2,382.2 |
| 2 | 39.8 | 28.7 | 3.7 | 75.6 | 2.7 | 206.6 | 0.833098 | 172.2 | 13,910.3 | 97.7 | 2,352.7 | 2,450.4 |
| 3 | 36.7 | 29.0 | 3.8 | 72.5 | 2.7 | 216.8 | 0.760403 | 164.9 | 14,585.6 | 100.4 | 2,418.6 | 2,519.0 |
| 4 | 33.4 | 29.0 | 3.9 | 68.5 | 2.7 | 221.3 | 0.694052 | 153.6 | 15,223.8 | 103.1 | 2,483.9 | 2,587.0 |
| 5 | 28.5 | 28.9 | 4.0 | 63.6 | 2.7 | 223.6 | 0.633490 | 141.6 | 15,816.5 | 105.8 | 2,549.3 | 2,655.1 |
| 6 | 24.0 | 28.6 | 4.1 | 57.9 | 2.7 | 225.3 | 0.578213 | 130.3 | 16,355.9 | 108.5 | 2,613.2 | 2,721.7 |
| 7 | 22.0 | 29.0 | 4.1 | 51.4 | 2.5 | 229.0 | 0.527759 | 120.9 | 16,834.5 | 111.0 | 2,673.2 | 2,784.1 |
| 8 | 21.0 | 29.2 | 4.2 | 47.6 | 2.4 | 229.8 | 0.481708 | 110.7 | 17,278.1 | 113.4 | 2,730.7 | 2,844.1 |
| 9 | 20.9 | 29.3 | 4.2 | 41.7 | 2.2 | 232.5 | 0.439675 | 102.2 | 17,666.2 | 115.5 | 2,782.8 | 2,898.3 |
| 10 | 20.6 | 28.9 | 4.1 | 37.1 | 2.0 | 229.4 | 0.401310 | 92.0 | 18,011.4 | 117.5 | 2,830.2 | 2,947.7 |

Terminal year: revenue $841.8 million; net income $282.4 million; D&A $21.0 million; capex $29.5 million; working-capital investment $4.2 million; other reinvestment $46.4 million; total net investment $59.1 million; net borrowing $2.4 million; owner cash $225.7 million.

PV of periods 1–10 is $1,371.6 million and PV of terminal value is $1,197.9 million, producing $2,569.5 million of equity value and **$120.08 per share**. With net borrowing set to zero, value is **$118.93**.

## O2 — Accretion normalizes

This path keeps the combined franchise intact but assumes finite purchase-accounting accretion runs off, only part of announced savings reaches owners, and Durbin, compliance, compensation, technology, and deposit competition absorb part of the merger benefit.

### Income schedule

| Period | End date | Earning assets | NII | Fee income | Revenue | Noninterest expense | Provision | Tax | Net income | Net margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 13,973.3 | 550.7 | 130.1 | 680.7 | 381.2 | 22.1 | 59.6 | 217.7 | 31.99% |
| 2 | 2028-11-15 | 14,532.2 | 543.0 | 129.8 | 672.8 | 376.8 | 23.0 | 58.7 | 214.4 | 31.86% |
| 3 | 2029-11-15 | 15,113.5 | 535.2 | 134.1 | 669.3 | 378.1 | 23.9 | 57.5 | 209.8 | 31.34% |
| 4 | 2030-11-15 | 15,642.5 | 532.3 | 138.9 | 671.2 | 382.6 | 24.8 | 56.7 | 207.1 | 30.86% |
| 5 | 2031-11-15 | 16,143.0 | 534.3 | 143.5 | 677.7 | 389.7 | 25.6 | 56.4 | 206.0 | 30.39% |
| 6 | 2032-11-15 | 16,627.3 | 537.8 | 147.9 | 685.6 | 397.7 | 26.4 | 56.2 | 205.3 | 29.95% |
| 7 | 2033-11-15 | 17,076.3 | 544.7 | 152.1 | 696.8 | 407.6 | 27.2 | 56.3 | 205.7 | 29.52% |
| 8 | 2034-11-15 | 17,503.2 | 553.7 | 155.9 | 709.7 | 418.7 | 27.9 | 56.6 | 206.5 | 29.10% |
| 9 | 2035-11-15 | 17,888.2 | 563.2 | 159.4 | 722.6 | 430.0 | 28.5 | 56.8 | 207.3 | 28.69% |
| 10 | 2036-11-15 | 18,246.0 | 571.5 | 162.6 | 734.0 | 440.4 | 29.1 | 56.9 | 207.6 | 28.29% |

### Owner-cash and operating-balance-sheet schedule

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV owner cash | Deposits | Debt | Common equity | Invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 42.1 | 25.9 | 3.4 | 45.8 | 1.3 | 186.0 | 0.912742 | 169.8 | 13,023.4 | 94.1 | 2,265.9 | 2,360.0 |
| 2 | 39.8 | 25.6 | 3.4 | 54.2 | 1.7 | 172.8 | 0.833098 | 143.9 | 13,528.1 | 95.8 | 2,307.5 | 2,403.3 |
| 3 | 36.7 | 24.8 | 3.3 | 56.3 | 1.9 | 163.9 | 0.760403 | 124.7 | 14,053.0 | 97.7 | 2,353.4 | 2,451.1 |
| 4 | 33.4 | 24.8 | 3.4 | 51.3 | 1.8 | 162.9 | 0.694052 | 113.0 | 14,530.7 | 99.5 | 2,397.6 | 2,497.1 |
| 5 | 28.5 | 24.4 | 3.4 | 48.5 | 1.9 | 160.1 | 0.633490 | 101.4 | 14,982.8 | 101.4 | 2,443.5 | 2,544.9 |
| 6 | 24.0 | 24.0 | 3.4 | 46.9 | 2.0 | 157.0 | 0.578213 | 90.8 | 15,420.1 | 103.4 | 2,491.9 | 2,595.3 |
| 7 | 22.0 | 24.4 | 3.5 | 43.5 | 2.0 | 158.3 | 0.527759 | 83.5 | 15,825.5 | 105.4 | 2,539.3 | 2,644.7 |
| 8 | 21.0 | 24.8 | 3.5 | 41.4 | 1.9 | 159.7 | 0.481708 | 76.9 | 16,211.1 | 107.4 | 2,586.1 | 2,693.5 |
| 9 | 20.5 | 25.3 | 3.6 | 37.3 | 1.8 | 163.4 | 0.439675 | 71.9 | 16,558.8 | 109.2 | 2,630.0 | 2,739.2 |
| 10 | 20.0 | 25.7 | 3.7 | 34.7 | 1.8 | 165.3 | 0.401310 | 66.4 | 16,881.9 | 110.9 | 2,672.3 | 2,783.3 |

Terminal year: revenue $748.7 million; net income $211.8 million; D&A $18.7 million; capex $26.2 million; working-capital investment $3.7 million; other reinvestment $35.4 million; net investment $46.6 million; net borrowing $1.9 million; owner cash $167.0 million.

PV of periods 1–10 is $1,042.3 million and PV of terminal value is $886.7 million, producing $1,928.9 million of equity value and **$90.15 per share**. With net borrowing zero, value is **$89.28**.

## O3 — Franchise leakage

The leakage mechanism begins with earning-asset contraction, lower fees, and a more expensive funding mix. Credit remains manageable, distinguishing this path from O4. Asset and fee growth eventually recover to terminal growth, but the operating franchise does not recapture O1 or O2 economics.

### Income schedule

| Period | End date | Earning assets | NII | Fee income | Revenue | Noninterest expense | Provision | Tax | Net income | Net margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 13,230.7 | 495.5 | 116.9 | 612.5 | 398.1 | 26.9 | 40.3 | 147.1 | 24.02% |
| 2 | 2028-11-15 | 13,230.7 | 444.3 | 109.1 | 553.4 | 370.8 | 32.0 | 32.4 | 118.2 | 21.37% |
| 3 | 2029-11-15 | 13,363.0 | 420.0 | 108.5 | 528.5 | 348.8 | 30.0 | 32.2 | 117.5 | 22.23% |
| 4 | 2030-11-15 | 13,563.5 | 411.9 | 109.5 | 521.4 | 333.7 | 27.1 | 34.5 | 126.0 | 24.18% |
| 5 | 2031-11-15 | 13,834.8 | 416.4 | 111.1 | 527.5 | 327.1 | 24.3 | 37.9 | 138.3 | 26.22% |
| 6 | 2032-11-15 | 14,139.1 | 425.2 | 113.4 | 538.6 | 328.5 | 22.5 | 40.3 | 147.2 | 27.33% |
| 7 | 2033-11-15 | 14,450.2 | 437.5 | 115.6 | 553.1 | 331.9 | 23.0 | 42.6 | 155.6 | 28.13% |
| 8 | 2034-11-15 | 14,753.6 | 449.9 | 117.9 | 567.8 | 340.7 | 23.5 | 43.8 | 159.8 | 28.15% |
| 9 | 2035-11-15 | 15,048.7 | 463.6 | 120.3 | 583.9 | 350.3 | 24.0 | 45.1 | 164.5 | 28.17% |
| 10 | 2036-11-15 | 15,349.7 | 480.5 | 122.7 | 603.2 | 361.9 | 24.5 | 46.6 | 170.2 | 28.21% |

### Owner-cash and operating-balance-sheet schedule

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV owner cash | Deposits | Debt | Common equity | Invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 42.1 | 20.8 | 3.1 | (26.2) | (1.8) | 189.7 | 0.912742 | 173.2 | 12,352.8 | 91.0 | 2,191.7 | 2,282.6 |
| 2 | 39.8 | 17.7 | 2.8 | 0.0 | (0.8) | 136.8 | 0.833098 | 114.0 | 12,352.8 | 90.2 | 2,173.1 | 2,263.3 |
| 3 | 36.7 | 16.9 | 2.6 | 12.8 | (0.2) | 121.6 | 0.760403 | 92.5 | 12,472.3 | 90.0 | 2,168.9 | 2,259.0 |
| 4 | 33.4 | 17.2 | 2.6 | 19.4 | 0.2 | 120.4 | 0.694052 | 83.6 | 12,653.3 | 90.3 | 2,174.6 | 2,264.8 |
| 5 | 28.5 | 17.9 | 2.6 | 26.3 | 0.7 | 120.7 | 0.633490 | 76.4 | 12,898.3 | 91.0 | 2,192.2 | 2,283.2 |
| 6 | 24.0 | 18.9 | 2.7 | 29.5 | 1.1 | 121.2 | 0.578213 | 70.1 | 13,173.1 | 92.1 | 2,218.2 | 2,310.3 |
| 7 | 22.0 | 19.4 | 2.8 | 30.2 | 1.2 | 126.5 | 0.527759 | 66.8 | 13,454.0 | 93.3 | 2,247.2 | 2,340.5 |
| 8 | 21.0 | 19.9 | 2.8 | 29.4 | 1.2 | 129.9 | 0.481708 | 62.6 | 13,728.1 | 94.5 | 2,277.1 | 2,371.7 |
| 9 | 20.5 | 20.4 | 2.9 | 28.6 | 1.3 | 134.3 | 0.439675 | 59.0 | 13,994.5 | 95.8 | 2,307.3 | 2,403.1 |
| 10 | 20.0 | 21.1 | 3.0 | 29.2 | 1.3 | 138.2 | 0.401310 | 55.5 | 14,266.3 | 97.1 | 2,339.3 | 2,436.4 |

Terminal year: revenue $615.3 million; net income $173.6 million; D&A $15.4 million; capex $21.5 million; working-capital investment $3.1 million; other reinvestment $29.8 million; net investment $39.0 million; net borrowing $1.6 million; owner cash $136.2 million.

PV of periods 1–10 is $853.6 million and PV of terminal value is $722.7 million, producing $1,576.3 million of equity value and **$73.67 per share**. With net borrowing zero, value is **$73.25**.

## O4 — Credit retrenchment

This path models $230 million of cumulative fixed provision in periods 1–5, followed by a 0.20% provision rate on average loans. It also requires $105 million of explicit capital restoration in the first four periods. Earning assets contract for three periods and recover only after credit and capital stabilize.

### Income schedule

| Period | End date | Earning assets | NII | Fee income | Revenue | Noninterest expense | Provision | Tax | Net income | Net margin |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 12,960.7 | 503.7 | 120.9 | 624.6 | 468.4 | 50.0 | 22.8 | 83.3 | 13.34% |
| 2 | 2028-11-15 | 12,312.7 | 411.4 | 107.9 | 519.4 | 415.5 | 75.0 | 6.2 | 22.7 | 4.36% |
| 3 | 2029-11-15 | 12,066.4 | 360.2 | 103.9 | 464.1 | 348.1 | 50.0 | 14.2 | 51.8 | 11.17% |
| 4 | 2030-11-15 | 12,066.4 | 362.6 | 103.7 | 466.3 | 317.1 | 30.0 | 25.6 | 93.6 | 20.07% |
| 5 | 2031-11-15 | 12,187.1 | 370.5 | 104.7 | 475.2 | 304.1 | 25.0 | 31.4 | 114.7 | 24.13% |
| 6 | 2032-11-15 | 12,430.8 | 378.7 | 106.8 | 485.4 | 301.0 | 19.8 | 35.4 | 129.2 | 26.62% |
| 7 | 2033-11-15 | 12,704.3 | 389.2 | 108.9 | 498.1 | 303.8 | 20.3 | 37.4 | 136.6 | 27.42% |
| 8 | 2034-11-15 | 12,983.8 | 400.4 | 111.1 | 511.5 | 309.4 | 20.7 | 39.0 | 142.3 | 27.83% |
| 9 | 2035-11-15 | 13,256.5 | 411.7 | 113.3 | 525.0 | 315.0 | 21.2 | 40.6 | 148.2 | 28.24% |
| 10 | 2036-11-15 | 13,521.6 | 422.8 | 115.6 | 538.4 | 323.0 | 21.6 | 41.7 | 152.1 | 28.25% |

### Owner-cash and operating-balance-sheet schedule

| P | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV owner cash | Deposits | Debt | Common equity | Invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 42.1 | 18.7 | 3.1 | (22.3) | (1.7) | 124.2 | 0.912742 | 113.3 | 12,079.0 | 91.1 | 2,193.4 | 2,284.4 |
| 2 | 39.8 | 13.0 | 2.6 | (22.8) | (1.9) | 67.8 | 0.833098 | 56.5 | 11,453.7 | 89.2 | 2,148.2 | 2,237.4 |
| 3 | 36.7 | 11.6 | 2.3 | 1.1 | (0.9) | 72.6 | 0.760403 | 55.2 | 11,206.4 | 88.3 | 2,127.4 | 2,215.7 |
| 4 | 33.4 | 13.1 | 2.3 | 10.0 | (0.3) | 101.3 | 0.694052 | 70.3 | 11,196.4 | 88.0 | 2,119.7 | 2,207.7 |
| 5 | 28.5 | 15.2 | 2.4 | 11.7 | 0.0 | 113.9 | 0.633490 | 72.2 | 11,305.3 | 88.0 | 2,120.5 | 2,208.5 |
| 6 | 24.0 | 17.0 | 2.4 | 23.6 | 0.8 | 110.9 | 0.578213 | 64.1 | 11,525.4 | 88.8 | 2,138.8 | 2,227.6 |
| 7 | 22.0 | 17.4 | 2.5 | 26.5 | 1.0 | 113.1 | 0.527759 | 59.7 | 11,772.4 | 89.8 | 2,162.2 | 2,252.0 |
| 8 | 21.0 | 17.9 | 2.6 | 27.1 | 1.1 | 116.8 | 0.481708 | 56.3 | 12,024.8 | 90.8 | 2,187.7 | 2,278.5 |
| 9 | 20.5 | 18.4 | 2.6 | 26.4 | 1.1 | 122.4 | 0.439675 | 53.8 | 12,271.0 | 91.9 | 2,213.6 | 2,305.5 |
| 10 | 20.0 | 18.8 | 2.7 | 25.7 | 1.1 | 126.0 | 0.401310 | 50.5 | 12,510.5 | 93.0 | 2,239.7 | 2,332.7 |

Terminal year: revenue $549.2 million; net income $155.2 million; D&A $13.7 million; capex $19.2 million; working-capital investment $2.7 million; other reinvestment $26.2 million; net investment $34.5 million; net borrowing $1.4 million; owner cash $122.1 million.

PV of periods 1–10 is $652.0 million and PV of terminal value is $648.1 million, producing $1,300.1 million of equity value and **$60.76 per share**. With net borrowing zero, value is **$60.48**.

The $10.67 pre-fade sensitivity deliberately holds period-5 stress economics—1% asset growth, 64% expense ratio, and a $25 million provision—rather than allowing the modeled recovery. It therefore measures the importance of credit normalization rather than representing another outcome.

## O5 — Resolution event

O5 is valued on its resolution mechanism instead of a ten-year operating schedule.

Nicolet declared a $0.36 dividend payable December 15, 2026 to holders of record December 1. That is a supported pre-event receipt. Discounting it 30 days at 9.56% gives **$0.3573 per share**, or $7.6 million across the modeled diluted shares. [S4]

| Resolution component | Amount | Status |
|---|---:|---|
| Declared dividend | $0.3600/share | Fact |
| Days from valuation date to payment | 30 | Derived |
| Discounted dividend | $0.3573/share | Derived |
| Post-event common recovery | $0 | Judgment |
| Unfloored equity value | $7.6m | Derived |
| Floored value | **$0.3573/share** | Derived; floor does not bind |
| No-net-borrowing value | $0.3573/share | Derived |
| Value at `r − 100 bp` | $0.3576/share | Derived |
| Value at `r + 100 bp` | $0.3570/share | Derived |

The period-one $500 million revenue, negative 20% margin, $10 million capex, $42.1 million D&A, and zero tax-benefit figures are comparators describing the retained collapse path. They do not determine recovery. No unsupported turnaround, recapitalization participation, or residual franchise value is credited to existing common.

## Assumption register

### Common assumptions

| Assumption | Definition, units and period | Value | Outcomes | Evidence and uncertainty |
|---|---|---:|---|---|
| Equity hurdle | Treasury 10Y plus monthly implied ERP | 9.56% | All | 5.15% Treasury fact plus 4.41% ERP fact. [S1, S2] |
| Terminal growth | Nominal annual growth after period 10 | 2.00% | O1–O4 | Judgment anchored to the Federal Reserve’s 2% longer-run inflation objective. [S7] |
| Diluted shares | Constant million shares | 21.397385 | All | Derived from 20.789055m shares outstanding October 29 plus 0.608330m Q3 dilutive increment. [S3] |
| Excess assets | Separately added cash/investments | $0 | All | Research judgment: cash and securities support funding liquidity, collateral, and capital; no distributable amount is established. |
| Debt share `L` | Debt/invested capital | 3.985835779% | O1–O4 | Derived from $92.750m / $2,326.990m. [S3] |
| Debt rate | Annual interest on opening debt | 6.12% | O1–O4 | Latest filed floating subordinated-note rate. [S3, Note 8] |
| Owner-funded asset share | Tangible owner/debt capital divided by tangible assets | 9.693843% | O1–O4 | Derived from filed balances. |
| Deposit-funded share | Complement of owner-funded share | 90.306157% | O1–O4 | Derived; deposits remain operating liabilities. |
| Loan/earning-asset mix | Loans divided by opening earning assets | 80.61% | O1–O4 | Derived from $10,882.449m / $13,500.750m; held constant. Mix changes are an uncertainty. |
| Tax rate | Tax on positive pretax income | 21.5% | O1–O4 | Latest-quarter effective rate. [S4] |
| Working capital | Investment as share of revenue | 0.50% | O1–O4 and terminal | Judgment near 2025’s 0.55%, within volatile five-year history. |
| D&A | Existing-asset path, then 2.5% revenue floor | 42.069, 39.8, 36.7, 33.4, 28.5, 24.0, 22.0, 21.0, 20.5, 20.0 | O1–O4 | Period 1 combines the remaining 46-day share of filed Q4 amortization, 319/365 of filed 2027 amortization, and $13m estimated depreciation. Standalone interim D&A is unavailable. [S3, Note 7] |
| Capex | Net premises/equipment expenditure | Outcome-specific, fading to 3.5% revenue | O1–O4 | Latest annualized quarter was 3.23% of core revenue; five-year history ranged 0.45%–6.56%, with 4.72% in 2024. |
| SBC | Expense contained inside noninterest expense; never added back | Memo path 2.3% of revenue fading to 1.9% | O1–O4 | Consistent with 2025’s 1.87% and enlarged 2026 run rate. Because expense is modeled as a total ratio, SBC is not added a second time. [S3, Note 4; S6] |
| Durbin cost | Reduction to annual fee income | 3.714, 7.943, 8.500, 8.670, 8.843, 9.020, 9.200, 9.384, 9.572, 9.763 | O1–O4 | Period 1 reflects 46 days of 2026 plus 319 days of half-phased 2027; thereafter the $8.5m target grows 2%. [S5] |
| Terminal reinvestment | Minimum reinvestment consistent with no unsupported terminal excess return | See terminal table | O1–O4 | Research found no named moat supporting returns above `r` beyond period 10. Reinvestment is therefore at least `g/r × net income` and enough to keep incremental balance-sheet return at or below `r`. |
| Share count | No buyback accretion or dilution | Constant | All | Required policy treatment. |

### Outcome-specific operating assumptions

Sequences run from period 1 through period 10.

| Outcome | Asset growth | Core-fee growth | Pre-debt spread | Noninterest expense/revenue | Provision | Capex/revenue | Additional assumption |
|---|---|---|---|---|---|---|---|
| O1 | 5.0, 5.5, 5.0, 4.5, 4.0, 3.5, 3.0, 2.7, 2.3, 2.0% | 6.0, 6.0, 5.5, 5.0, 4.5, 4.0, 3.5, 3.0, 2.5, 2.0% | 4.17% fading to 3.25% | 52.0% falling to 50.0%, then fading to 53.5% | 0.15% of average loans in P1–2, rising to 0.20% | 4.0% fading to 3.5% | Fee synergy $2m rising to $17m; judgment based on unquantified wealth/relationship opportunity |
| O2 | 3.5, 4.0, 4.0, 3.5, 3.2, 3.0, 2.7, 2.5, 2.2, 2.0% | 2.0% rising to 3.5%, then fading to 2.0% | 4.05% fading to 3.20% | 56.0% rising to 60.0% | 0.20% of average loans | 3.8% fading to 3.5% | No unproved revenue synergy |
| O3 | −2.0, 0.0, 1.0, 1.5, 2.0, 2.2, 2.2, 2.1, 2.0, 2.0% | −8.0, −3.0, 0.0, 1.0, 1.5, then 2.0% | 3.75% falling to 3.08%, recovering to 3.20% | 65%, 67%, 66%, 64%, 62%, 61%, then 60% | 0.25%, 0.30%, 0.28%, 0.25%, 0.22%, then 0.20% of loans | 3.4%, 3.2%, then rising to 3.5% | Asset shrinkage releases owner capital and proportionate debt |
| O4 | −4.0, −5.0, −2.0, 0.0, 1.0, 2.0, 2.2, 2.2, 2.1, 2.0% | −5.0, −7.0, −3.0, 0.0, 1.0, then 2.0% | 3.85% falling to 3.00%, recovering to 3.20% | 75%, 80%, 75%, 68%, 64%, 62%, 61%, 60.5%, then 60% | Fixed $50m, $75m, $50m, $30m, $25m; thereafter 0.20% of loans | 3.0%, 2.5%, 2.5%, 2.8%, 3.2%, then 3.5% | Capital restoration $30m, $40m, $25m, $10m, then zero |
| O5 | Not used in recovery model | Not used | Not used | Not used | Resolution overrides operating path | $10m period-one comparator | Only declared dividend is credited; recovery is zero |

The O1–O3 spread paths incorporate runoff of the $125 million loan mark over approximately 2.25 years and the $63 million AFS mark over approximately 3.5 years without mechanically recognizing those announcement estimates as cash. Q3 loan accretion was $7.876 million and added 23 basis points to NIM; the remaining balance was not disclosed. [S3, S5]

## Period-one deviations requiring justification

There is no numerical management guidance midpoint, so no model line is more than 2% above such a midpoint.

Material deviations from the Q3 annualized run rate are:

- **O1 capex is 25% above the $22.6 million run rate.** It reflects a 4.0% revenue ratio and enlarged post-merger systems, branch, and infrastructure needs. That remains below the 2023 historical ratio of 6.56% and the 2024 ratio of 4.72%.
- **O2 margin is 17% below the core run-rate margin.** The reduction reflects mark runoff, Durbin, compliance and technology costs, and the absence of unproved revenue synergy. Capex is 15% above the run rate but only 3.8% of revenue.
- **O3 revenue is 12.5% below the run rate and margin is 38% lower.** These are consequences of the outcome’s causal mechanism: acquired customer and banker leakage, lower fees, deposit repricing, and temporarily elevated expense ratios.
- **O4 revenue is 10.8% below the run rate and margin is 66% lower.** Asset contraction, a $50 million provision, and 75% expense ratio drive the difference. Capex is 17% below the run rate as management curtails investment.
- **O5 revenue is 28.6% below the run rate, margin turns negative, and capex is 56% lower.** These are illustrative pre-resolution conditions only; the valuation uses the declared dividend and zero common recovery.

D&A cannot be compared with a clean latest-quarter run rate because the interim cash-flow statement combines depreciation, amortization, and purchase-accounting accretion. The period-one $42.069 million estimate is therefore explicitly judgmental.

## Terminal economics and fade

All operating outcomes reach 2% asset and core-fee growth by period 10. Pre-debt spreads fade to 3.20%–3.25%, informed by finite NIC acquisition accretion and Associated Banc-Corp’s 3.20% Q3 2026 NIM as a primary-source indication of mature regional-bank economics, not as a direct NIC forecast. [S3, S8]

Terminal capex is 3.5% of revenue, D&A is 2.5%, and working-capital investment is 0.5%. No research moat was found that supports a terminal return on new capital above the 9.56% hurdle. Nicolet’s regulatory standing is an entry barrier shared by incumbent banks; it does not establish persistent company-specific excess returns. The model therefore raises terminal reinvestment where necessary instead of capitalizing unsupported excess economics.

| Outcome | Terminal revenue | Net margin | D&A | Capex | WC investment | Other reinvestment | Total reinvestment | Reinvestment rate | `g / reinvestment rate` | Incremental balance-sheet return | `r` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 841.8 | 33.55% | 21.0 | 29.5 | 4.2 | 46.4 | 59.1 | 20.92% | 9.56% | 9.39% | 9.56% |
| O2 | 748.7 | 28.29% | 18.7 | 26.2 | 3.7 | 35.4 | 46.6 | 22.01% | 9.09% | 8.93% | 9.56% |
| O3 | 615.3 | 28.21% | 15.4 | 21.5 | 3.1 | 29.8 | 39.0 | 22.46% | 8.90% | 8.76% | 9.56% |
| O4 | 549.2 | 28.25% | 13.7 | 19.2 | 2.7 | 26.2 | 34.5 | 22.20% | 9.01% | 8.87% | 9.56% |

No excess terminal return requires a moat justification because neither terminal return measure exceeds `r`.

The pre-fade sensitivity holds period-5 growth, spread, expense, provision, and capex ratios through periods 6–10 and the terminal calculation. It is intentionally not a generic percentage haircut:

- O1 rises to $127.04 because its period-5 spread and operating ratios are stronger than the faded terminal economics.
- O2 rises to $95.97 for the same reason.
- O3 falls to $68.13 because period-5 leakage economics are weaker than the modeled recovery.
- O4 falls to $10.67 because credit-stress economics never normalize.

## Evidence assessment and limitations

No new primary evidence contradicted the five outcomes or their probabilities. All IDs and probabilities from the weigh stage are retained.

Principal limitations are:

- The company has not disclosed the remaining purchase-accounting marks by future period, so spread runoff is modeled from the announced lives and observed Q3 accretion.
- Realized cost savings have not been isolated from normal operating changes. O1’s fee synergy is especially uncertain because management identified revenue opportunities but did not quantify them.
- Standalone interim D&A is unavailable. The model combines the filed future amortization schedule with an explicit depreciation estimate.
- The September 30 balance sheet predates the valuation date by 46 days. No intervening balance sheet was available.
- Holding the loan share of earning assets constant omits possible securities/loan mix changes.
- A constant 21.5% effective tax rate ignores future state-tax and tax-exempt-income mix changes.
- The fixed 6.12% debt rate abstracts from future SOFR and refinancing changes. Rate risk otherwise enters the operating spread assumptions rather than a separate discount rate.
- O4’s provision and capital-restoration paths are judgments sized against $184 million of potential-problem loans, $73.364 million of nonaccruals, 184% ACL/NPL coverage, negligible current charge-offs, and the acquisition credit mark. [S3]
- O5’s zero post-event recovery is a conservative judgment, not an FDIC recovery estimate. Evidence is insufficient to support a positive common recovery after the defining recapitalization, default, or resolution event.
- The values are representative scenario paths, not statistical expectations within each outcome.

## Source register

- **S1 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates.”** [Source](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Locator: November 13, 2026 row, nominal 10-year column, 5.15%. Retrieved November 15, 2026, 02:25 CST.
- **S2 — Aswath Damodaran / NYU Stern, “Damodaran Online: Equity Risk Premiums.”** [Source](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444). Locator: homepage ERP update, “Implied ERP on November 1, 2026,” trailing 12 month with adjusted payout, 4.41%. Retrieved November 15, 2026, 02:25 CST.
- **S3 — SEC / Nicolet Bankshares, “Form 10-Q for the quarter ended September 30, 2026.”** [Filing](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000176/nic-20260930.htm). Locators: cover and shares outstanding, HTML lines 33–51; balance sheet, lines 111–161; EPS and dilution, lines 502–517; stock compensation, lines 524–577; intangible and servicing-right amortization, lines 1161–1193; borrowings, lines 1194–1243; segment disclosure, lines 422–425; average balance and spread table, lines 1610–1662; potential-problem and nonperforming loans, lines 2014–2046; deposits and liquidity, lines 2052–2101. Retrieved November 15, 2026, 01:45–02:32 CST.
- **S4 — SEC / Nicolet Bankshares, “Nicolet Bankshares Announces Third Quarter 2026 Earnings,” Exhibit 99.1.** [Release](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000172/exhibit99_13q2026pressrele.htm). Locators: highlights and management comments, lines 10–24; balance-sheet and income review, lines 31–46; declared dividend, lines 47–53; financial statements, lines 81–216; deposit and NIM tables, lines 244–332; core-income reconciliation, lines 338–352. Retrieved November 15, 2026, 01:45–02:32 CST.
- **S5 — SEC / Nicolet Bankshares and MidWestOne, “Acquisition of MidWestOne.”** [Presentation](https://www.sec.gov/Archives/edgar/data/1174850/000117485025000056/exhibit992nicmofgmergerp.htm). Locator: slide 16, including $38 million cost savings, $125 million loan mark over 2.25 years, $63 million AFS mark over 3.5 years, $8.5 million Durbin impact, and debt-redemption assumption. Retrieved November 15, 2026, 02:14–02:32 CST.
- **S6 — SEC / Nicolet Bankshares, “Form 10-K for the year ended December 31, 2025.”** [Filing](https://www.sec.gov/Archives/edgar/data/1174850/000117485026000077/nic-20251231.htm). Locators: consolidated statements of income and cash flows; Notes 5–8 and 14–21; MD&A capital allocation, credit, expense, acquisition, and organic-growth discussion. Used with the 2023 Form 10-K to derive the five-year margin, D&A, capex, working-capital, and SBC history. Retrieved November 15, 2026, 01:45–02:02 CST.
- **S7 — Board of Governors of the Federal Reserve System, “Federal Reserve issues FOMC statement,” January 28, 2026.** [Statement](https://www.federalreserve.gov/newsevents/pressreleases/monetary20260128a.htm). Locator: paragraph stating the Committee’s 2% longer-run inflation objective. Retrieved November 15, 2026, 02:25 CST.
- **S8 — SEC / Associated Banc-Corp, “Form 10-Q for the quarter ended September 30, 2026.”** [Filing](https://www.sec.gov/Archives/edgar/data/7789/000000778926000260/asb-20260930.htm). Locator: Q3 NIM Table 2, HTML lines 2812–2881, reporting 3.20% NIM. Used only as mature regional-bank evidence, not as a direct NIC forecast. Retrieved November 15, 2026, 02:01 CST.

## Change log

This is the first stage to assign per-share values, so there is no earlier value to change and no change-log row. No outcome definition or probability changed.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integration compounds | 28% | **$120.08** |
| O2 | Accretion normalizes | 46% | **$90.15** |
| O3 | Franchise leakage | 15% | **$73.67** |
| O4 | Credit retrenchment | 10% | **$60.76** |
| O5 | Resolution event | 1% | **$0.3573** |
| **Total / weighted scenario value** |  | **100%** | **$92.22** |