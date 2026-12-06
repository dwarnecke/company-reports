Completed and saved the full model, annual schedules, balance-sheet roll-forwards, partition tests, assumptions, and source locators in [model.md](</C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/ALB-20261029T231355Z-fd30/model.md>). The reproducible decimal calculations are in [model_calc.ps1](</C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/ALB-20261029T231355Z-fd30/model_calc.ps1>).

All amounts below are USD millions except per-share amounts, lithium prices, and stated ratios. The valuation date is 2026-10-29; P1 ends 2027-10-29 and P10 ends 2036-10-29.

## Result

The probability-weighted scenario value is **$77.07 per diluted share**. This is a scenario value, not a statistical expectation or market-price comparison.

| ID | Outcome | Probability | PV P1–P10 | PV terminal | Excess assets | Equity value | Unfloored/share | Reported/share | 8.18% / 10.18% | P7 ratios held |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| R1 | Scarcity Expansion | 27% | 9,775.6 | 14,565.1 | 881.7 | 25,222.4 | 185.19 | **185.19** | 221.92 / 158.74 | 204.72 |
| R2 | Adaptive Cycle | 35% | 3,804.4 | 4,283.4 | 881.7 | 8,969.5 | 65.86 | **65.86** | 76.29 / 58.13 | 63.38 |
| R3 | Supply Abundance | 20% | 606.4 | 1,144.5 | 881.7 | 2,632.6 | 19.33 | **19.33** | 21.98 / 17.33 | 9.67 |
| R4 | Demand Displacement | 8% | (692.9) | 77.7 | 881.7 | 266.5 | 1.96 | **1.96** | 1.96 / 1.99 | (6.15) |
| R5 | Operating Fracture | 8% | (2,468.1) | (427.0) | 881.7 | (2,013.4) | (14.78) | **0.00** | (16.17) / (13.62) | (20.83) |
| R6 | Financial Restructuring | 2% | (3,139.8) | — | 881.7 | (2,258.1) | (16.58) | **0.00** | (16.99) / (16.18) | n/a |

Derived check:

`27%×185.19 + 35%×65.86 + 20%×19.33 + 8%×1.96 + 8%×0 + 2%×0 = $77.07`

Probabilities equal exactly 1.00. The equity floor binds R5 and R6.

New primary evidence released on the valuation date by Greenbushes partner IGO—435 kt quarterly production, CGP3 at nameplate, an 83% EBITDA margin and A$51 million capex—reduces near-term ramp uncertainty but does not invalidate any ten-year outcome or its partition test. [IGO, September 2026 Quarterly Activities Report, pp. 1 and 8](https://www.igo.com.au/site/pdf/dd3bde88-4ef3-466d-89c2-ab99d1d66e59/Platform/ListPage/September-2026-Quarterly-Activities-Report.pdf).

## Method and period 1

Owner cash is:

`normalized common NI + D&A − consolidated capex − working-capital investment − other identified reinvestment`

SBC remains an expense and is not added back. Because owner cash is after interest, debt is not subtracted again. R1–R5 retain $1,922.765 million face debt with zero net borrowing; annual interest is $130 million in R1–R4 and $140 million in R5. R6 incurs $160 million before restructuring. Negative owner cash is funded by owners at the 9.18% hurdle without increasing debt or shares.

For operating outcomes:

`TV at P10 = P11 owner cash / (r − g)`

`Equity = Σ[OCFt/(1+r)^t] + TV/(1+r)^10 + $881.688m excess assets`

P1 comprises 63 days of Q4 2026 after the valuation date, 273 days of Q1–Q3 2027, and 29 days of Q4 2027.

| ID | Q4-26 stub revenue | Q1–Q3-27 | Oct-27 | P1 revenue | P1 owner cash |
|---|---:|---:|---:|---:|---:|
| R1 | 1,207.8 | 5,233.7 | 556.0 | 6,997.5 | 866.0 |
| R2 | 1,073.6 | 4,652.2 | 494.2 | 6,220.0 | 494.5 |
| R3 | 878.5 | 3,807.0 | 404.4 | 5,090.0 | (44.8) |
| R4 | 893.2 | 3,870.6 | 411.2 | 5,175.0 | (222.8) |
| R5 | 959.7 | 4,158.6 | 441.8 | 5,560.0 | (555.1) |
| R6 | 794.0 | 3,440.5 | 365.5 | 4,600.0 | (1,240.8) |

### P1 owner-cash bridges

| ID | Common NI | +D&A | −Capex | −ΔWC | −Other reinvestment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|
| R1 | 1,208.1 | 670.0 | 650.0 | 212.1 | 150.0 | 866.0 |
| R2 | 588.9 | 670.0 | 550.0 | 64.4 | 150.0 | 494.5 |
| R3 | (61.6) | 670.0 | 400.0 | 53.2 | 200.0 | (44.8) |
| R4 | 17.1 | 670.0 | 350.0 | (40.1) | 600.0 | (222.8) |
| R5 | (119.9) | 650.0 | 500.0 | 165.2 | 420.0 | (555.1) |
| R6 | (658.4) | 650.0 | 500.0 | 132.4 | 600.0 | (1,240.8) |

The latest-quarter annualized comparators are revenue $6,973.252 million, adjusted EBITDA $3,432.388 million or 49.22%, D&A $623.204 million, capex $286.828 million, and a 21.3% effective tax rate. Q2 capex is derived as `(H1 $170.407m − Q1 $98.700m)×4`. [Q2 2026 Form 10-Q, segment tables and cash-flow statement](https://www.sec.gov/Archives/edgar/data/915913/000091591326000102/alb-20260630.htm); [Q1 2026 Form 10-Q, MD&A “Cash Flow”](https://www.sec.gov/Archives/edgar/data/915913/000091591326000072/alb-20260331.htm).

| ID | Revenue | EBITDA margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| R1 | 6,997.5 | 36.1% | 650 | 670 | 22% |
| R2 | 6,220.0 | 28.2% | 550 | 670 | 24% |
| R3 | 5,090.0 | 17.4% | 400 | 670 | 15% |
| R4 | 5,175.0 | 18.7% | 350 | 670 | 10% |
| R5 | 5,560.0 | 14.5% | 500 | 650 | 5% |
| R6 | 4,600.0 | 6.2% | 500 | 650 | 0% |
| FY2026 guidance | 4,200 @ $10; 5,850 @ $20; 7,650 @ $30 | 22.6% / 42.7% / 56.2% | ~500 | 660–680 | adjusted ETR (50)%–30% |
| Q2 annualized | 6,973.3 | 49.2% | 286.8 | 623.2 | 21.3% |

R1 and R2 exceed the $20 guidance midpoint because P1 includes the 2027 target of 240–260 kt; R1 also assumes $20.50/kg and project sanctioning. R2–R6 are more than 10% below the Q2 revenue run rate because price normalizes or volume fails. All EBITDA margins are more than 10% below Q2’s unusually strong annualized margin. Capex exceeds the Q2 run rate because the latter followed major project completion: R1 funds DLE/brownfields, R2 sustaining and selective growth, R3–R4 safe-operation spending, and R5–R6 repair and restructuring.

R5 and R6 forecast 220 kt in P1, 12% below the 250-kt target midpoint, as required by their failure mechanisms. [Albemarle Q4 2025 presentation, pp. 19–20](https://www.albemarle.com/sites/default/files/q4/attachments/Q4-2025-Earnings-Presentation-v-Web.pdf).

Cash generated or spent from 2026-07-01 through the valuation date is excluded from P1. The model retains Research’s June 30 excess-cash amount and does not separately add the A$680.1 million September-quarter Windfield dividend: ALB’s 49% gross share is known, but its USD conversion and intervening company cash uses are not yet available in an ALB filing. This is a material limitation.

## Annual schedules

### R1 — Scarcity Expansion

| P | kt | $/kg | ES revenue | Specialties | Total revenue | EBITDA | Common NI | Capex | ΔWC | Other reinv. | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 255 | 20.50 | 5,227.5 | 1,600 | 6,997.5 | 2,527.6 | 1,208.1 | 650 | 212.1 | 150 | 866.0 | 12.4% |
| 2 | 285 | 21.50 | 6,127.5 | 1,664 | 7,963.5 | 3,050.5 | 1,658.2 | 900 | 106.3 | 220 | 1,151.9 | 14.5% |
| 3 | 320 | 22.50 | 7,200.0 | 1,731 | 9,105.0 | 3,617.1 | 2,051.0 | 1,100 | 125.6 | 300 | 1,305.4 | 14.3% |
| 4 | 360 | 23.00 | 8,280.0 | 1,800 | 10,256.0 | 4,045.2 | 2,327.9 | 1,200 | 126.6 | 400 | 1,451.2 | 14.2% |
| 5 | 400 | 23.50 | 9,400.0 | 1,872 | 11,450.0 | 4,469.3 | 2,593.7 | 1,100 | 131.3 | 700 | 1,592.4 | 13.9% |
| 6 | 440 | 23.50 | 10,340.0 | 1,947 | 12,467.0 | 4,788.1 | 2,785.2 | 1,000 | 111.9 | 900 | 1,773.3 | 14.2% |
| 7 | 480 | 23.00 | 11,040.0 | 2,025 | 13,247.0 | 4,989.4 | 2,892.7 | 900 | 85.8 | 1,100 | 1,866.9 | 14.1% |
| 8 | 515 | 22.50 | 11,587.5 | 2,106 | 13,877.5 | 5,117.4 | 2,958.5 | 850 | 69.4 | 1,200 | 1,939.1 | 14.0% |
| 9 | 545 | 22.00 | 11,990.0 | 2,169 | 14,345.0 | 5,172.7 | 2,976.0 | 800 | 51.4 | 900 | 2,354.5 | 16.4% |
| 10 | 570 | 21.50 | 12,255.0 | 2,234 | 14,677.0 | 5,169.1 | 2,955.3 | 750 | 36.5 | 1,200 | 2,118.8 | 14.4% |

D&A rises from $670 million to $1,150 million; interest remains $130 million. SBC, already expensed, rises from $49.0 million to $102.7 million.

| P | NWC | Net PP&E | JV/other capital | Invested capital |
|---|---:|---:|---:|---:|
| 1 | 769.7 | 8,439.3 | 1,849.3 | 11,058.3 |
| 2 | 876.0 | 8,619.3 | 2,069.3 | 11,564.6 |
| 3 | 1,001.6 | 8,939.3 | 2,369.3 | 12,310.2 |
| 4 | 1,128.2 | 9,289.3 | 2,769.3 | 13,186.8 |
| 5 | 1,259.5 | 9,459.3 | 3,469.3 | 14,188.1 |
| 6 | 1,371.4 | 9,459.3 | 4,369.3 | 15,200.0 |
| 7 | 1,457.2 | 9,299.3 | 5,469.3 | 16,225.8 |
| 8 | 1,526.5 | 9,049.3 | 6,669.3 | 17,245.1 |
| 9 | 1,578.0 | 8,719.3 | 7,569.3 | 17,866.6 |
| 10 | 1,614.5 | 8,319.3 | 8,769.3 | 18,703.1 |

Terminal revenue is 15,117.3, g is 3%, EBITDA margin is 35.2%, D&A 1,184.5, capex 772.5, ΔWC 48.4, other reinvestment 1,244.2 and owner cash 2,166.4. Reinvestment/NOPAT is 27.3%; `g/reinvestment rate` and the forward balance-sheet RONIC both equal 11.0%, versus r of 9.18%.

The excess return is supported only by structural resource rights at Atacama, Greenbushes, Wodgina, Silver Peak and JBC. TV is 35,054.4 and PV TV is 14,565.1.

### R2 — Adaptive Cycle

| P | kt | $/kg | ES revenue | Specialties | Total revenue | EBITDA | Common NI | Capex | ΔWC | Other reinv. | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 250 | 18.00 | 4,500.0 | 1,550 | 6,220.0 | 1,756.0 | 588.9 | 550 | 64.4 | 150 | 494.5 | 8.0% |
| 2 | 265 | 18.50 | 4,902.5 | 1,597 | 6,671.5 | 1,895.1 | 761.2 | 600 | 45.2 | 210 | 596.1 | 8.9% |
| 3 | 280 | 18.00 | 5,040.0 | 1,645 | 6,859.0 | 1,857.1 | 715.4 | 650 | 18.8 | 220 | 536.7 | 7.8% |
| 4 | 295 | 18.50 | 5,457.5 | 1,694 | 7,327.5 | 2,047.0 | 842.8 | 650 | 46.9 | 290 | 586.0 | 8.0% |
| 5 | 310 | 18.00 | 5,580.0 | 1,745 | 7,503.0 | 1,993.6 | 785.2 | 620 | 17.6 | 300 | 597.7 | 8.0% |
| 6 | 325 | 18.50 | 6,012.5 | 1,797 | 7,989.5 | 2,190.1 | 917.6 | 600 | 48.7 | 400 | 638.9 | 8.0% |
| 7 | 340 | 18.00 | 6,120.0 | 1,851 | 8,153.0 | 2,112.3 | 841.4 | 580 | 16.4 | 370 | 665.0 | 8.2% |
| 8 | 352 | 18.50 | 6,512.0 | 1,907 | 8,603.0 | 2,299.1 | 970.0 | 570 | 45.0 | 480 | 680.0 | 7.9% |
| 9 | 363 | 18.00 | 6,534.0 | 1,964 | 8,684.0 | 2,253.2 | 925.5 | 560 | 8.1 | 530 | 642.4 | 7.4% |
| 10 | 374 | 18.20 | 6,806.8 | 2,023 | 9,017.8 | 2,342.2 | 983.5 | 550 | 33.4 | 560 | 665.1 | 7.4% |

Invested capital rolls from 10,810.6 in P1 to 12,945.4 in P10. No owner contribution is required. Terminal revenue is 9,243.2, g is 2.5%, owner cash is 688.7 and TV is 10,309.2. Terminal reinvestment is 321.9, or 27.2% of NOPAT; theoretical and balance-sheet RONIC both equal r at 9.18%. No terminal excess return is assumed.

### R3 — Supply Abundance

| P | kt | $/kg | Revenue | EBITDA | Common NI | Capex | ΔWC | Other reinv. | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 245 | 14.0 | 5,090.0 | 887.4 | (61.6) | 400 | 53.2 | 200 | (44.8) | (0.9)% |
| 2 | 255 | 13.0 | 5,007.0 | 740.1 | (93.5) | 350 | 40.1 | 150 | 16.4 | 0.3% |
| 3 | 265 | 12.5 | 5,037.5 | 612.5 | (202.2) | 300 | 54.3 | 100 | (26.5) | (0.5)% |
| 4 | 275 | 12.0 | 5,058.0 | 559.4 | (236.4) | 280 | 2.9 | 80 | 10.8 | 0.2% |
| 5 | 285 | 12.0 | 5,212.0 | 582.6 | (194.2) | 280 | 21.6 | 50 | 44.2 | 0.8% |
| 6 | 295 | 12.5 | 5,513.5 | 684.5 | (83.5) | 300 | (12.9) | 50 | 159.5 | 2.9% |
| 7 | 305 | 13.0 | 5,826.0 | 805.9 | 22.4 | 320 | (17.6) | 50 | 250.1 | 4.3% |
| 8 | 313 | 13.5 | 6,122.5 | 929.0 | 117.4 | 340 | (25.6) | 50 | 343.0 | 5.6% |
| 9 | 320 | 14.3 | 6,509.0 | 1,084.7 | 240.0 | 360 | 10.0 | 200 | 270.0 | 4.1% |
| 10 | 326 | 14.5 | 6,697.0 | 1,211.1 | 337.7 | 380 | (13.7) | 350 | 231.5 | 3.5% |

D&A is 670/650/630/610/590/580/580/590/600/610. EBIT is 217.4/90.1/(17.6)/(50.6)/(7.4)/104.5/225.9/339.0/484.7/601.1. Interest is $130 million annually.

Invested capital declines from 10,699.4 in P1 to 9,308.3 in P10; cumulative owner funding is 71.3. Terminal revenue is 6,830.9, g is 2%, owner cash is 197.8, TV is 2,754.6, and RONIC is 7.0% versus r of 9.18%.

### R4 — Demand Displacement

| P | kt | $/kg | Revenue | EBITDA | Common NI | Capex | ΔWC | Other reinv. | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 235 | 15.0 | 5,175 | 970.0 | 17.1 | 350 | (40.1) | 600 | (222.8) | (4.3)% |
| 2 | 225 | 14.0 | 4,816 | 772.0 | (42.2) | 250 | (35.9) | 500 | (126.3) | (2.6)% |
| 3 | 210 | 13.0 | 4,412 | 597.6 | (176.0) | 200 | (84.5) | 400 | (101.4) | (2.3)% |
| 4 | 195 | 12.0 | 4,038 | 460.2 | (273.9) | 180 | (33.7) | 300 | (170.2) | (4.2)% |
| 5 | 180 | 12.0 | 3,874 | 383.0 | (321.6) | 170 | (53.5) | 250 | (168.1) | (4.3)% |
| 6 | 170 | 12.5 | 3,856 | 384.5 | (300.7) | 180 | (1.4) | 200 | (179.3) | (4.6)% |
| 7 | 165 | 13.0 | 3,893 | 409.1 | (196.6) | 220 | 3.0 | — | 0.4 | 0.0% |
| 8 | 160 | 13.5 | 3,925 | 456.4 | (89.9) | 240 | 2.6 | — | 27.6 | 0.7% |
| 9 | 158 | 14.0 | 3,994 | 507.0 | (14.5) | 270 | 5.5 | 20 | 19.9 | 0.5% |
| 10 | 160 | 14.2 | 4,071 | 561.6 | 61.1 | 300 | 6.2 | 40 | 14.9 | 0.4% |

Cumulative owner funding reaches 968.1. Invested capital is 10,284.3 at P10. Terminal revenue is 4,111.7, g is 1%, owner cash is 15.3, TV is 186.9, and RONIC is 5%, below r.

### R5 — Operating Fracture

| P | kt | $/kg | Revenue | EBITDA | Common NI | Capex | ΔWC | Other reinv. | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 220 | 18.0 | 5,560 | 805.0 | (119.9) | 500 | 165.2 | 420 | (555.1) | (10.0)% |
| 2 | 210 | 18.5 | 5,485 | 677.2 | (143.6) | 550 | 45.1 | 435 | (543.7) | (9.9)% |
| 3 | 200 | 19.0 | 5,416 | 599.0 | (202.3) | 600 | 44.5 | 300 | (536.8) | (9.9)% |
| 4 | 190 | 19.0 | 5,242 | 510.6 | (271.2) | 500 | (26.1) | 350 | (505.1) | (9.6)% |
| 5 | 185 | 19.0 | 5,163 | 476.1 | (286.2) | 450 | (63.5) | 300 | (402.7) | (7.8)% |
| 6 | 180 | 19.5 | 5,174 | 513.7 | (229.2) | 400 | 1.5 | 250 | (330.7) | (6.4)% |
| 7 | 175 | 20.0 | 5,180 | 521.4 | (207.0) | 380 | (51.0) | 220 | (221.0) | (4.3)% |
| 8 | 170 | 20.0 | 5,096 | 550.3 | (163.6) | 370 | (61.9) | 200 | (151.7) | (3.0)% |
| 9 | 168 | 20.5 | 5,156 | 597.4 | (107.0) | 360 | (44.4) | 200 | (112.7) | (2.2)% |
| 10 | 170 | 20.8 | 5,265 | 645.2 | (50.1) | 350 | (40.7) | 225 | (84.4) | (1.6)% |

Cumulative owner funding reaches 3,443.9 and P10 invested capital is 12,380.1. Terminal owner cash remains negative at (84.1); TV is (1,027.8), and common equity floors at zero.

### R6 — Financial Restructuring

| P | kt | $/kg | Revenue | EBITDA | Common NI | Capex | ΔWC | Other | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 220 | 14 | 4,600 | 284 | (658.4) | 500 | 132.4 | 600 | (1,240.8) |
| 2 | 180 | 12 | 3,340 | 10 | (788.5) | 400 | (88.8) | 800 | (1,299.7) |
| 3 | 120 | 10 | 1,940 | (205) | (889.5) | 200 | (601.2) | 1,200 | (1,188.3) |
| 4–10 | — | — | — | — | — | — | — | — | — |

Operating invested capital rolls from 10,716.2 opening to 11,298.6 in P1 and 11,809.8 in P2. A 12,108.6 write-off occurs in the P3 formal process. Discounted pre-event cash is (3,139.8), common recovery is a labeled $0 judgment, and unfloored equity is (2,258.1), or (16.58) per share. Reported value is $0.

## Terminal economics

| ID | g | Terminal revenue | EBITDA margin | D&A | Capex | ΔWC | Other reinv. | Reinvestment rate | RONIC | r | Terminal owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| R1 | 3.0% | 15,117.3 | 35.2% | 1,184.5 | 772.5 | 48.4 | 1,244.2 | 27.3% | 11.0% | 9.18% | 2,166.4 |
| R2 | 2.5% | 9,243.2 | 26.0% | 845.6 | 563.8 | 22.5 | 581.2 | 27.2% | 9.18% | 9.18% | 688.7 |
| R3 | 2.0% | 6,830.9 | 18.1% | 622.2 | 387.6 | 13.4 | 370.1 | 28.6% | 7.0% | 9.18% | 197.8 |
| R4 | 1.0% | 4,111.7 | 13.8% | 303.0 | 303.0 | 3.3 | 44.3 | 20.0% | 5.0% | 9.18% | 15.3 |
| R5 | 1.0% | 5,317.7 | 12.3% | 505.0 | 353.5 | 5.3 | 181.1 | 25.0% | 4.0% | 9.18% | (84.1) |
| R6 | — | — | — | — | — | — | — | — | — | 9.18% | — |

Terminal growth assumptions of 1–3% are below CBO’s mature nominal baseline of approximately 3.8%, comprising 1.8% real growth and 2% inflation. [CBO, Budget and Economic Outlook: 2026–2036, “Growth of Real Potential GDP” and “Overall Inflation”](https://www.cbo.gov/publication/62105).

## Partition rule and tests

The Weigh partition is unchanged:

1. Formal default or restructuring assigns R6.
2. Otherwise, an ALB-specific saleable-volume shortfall of at least 25% at three or more period ends, including P9 and P10, assigns R5.
3. At each P3–P10 end:

   - D: three-year demand growth ≤5% with substitution, recycling, policy or end-use weakness dominant.
   - Otherwise A: operable supply ≥10% above demand, inventories rising, and at least two producers curtailing or impairing.
   - Otherwise S: supply below demand, inventory under one month or comparably tight, at least two projects delayed or curtailed, and ALB sanctions or ramps a resource-backed project.
   - Otherwise B.

4. Five D labels assign R4; else five A assign R3; else five S assign R1; the residual assigns R2.

| ID | P1–P10 label or prior-condition path | Assignment test |
|---|---|---|
| R1 | B, B, S, S, S, S, S, S, B, B | Fifth S at P7; pass |
| R2 | B, A, B, S, B, A, B, S, B, B | No five-label threshold; residual pass at P10 |
| R3 | B, B, A, A, A, A, A, A, A, A | Fifth A at P7; pass |
| R4 | B, B, D, D, D, D, D, D, D, D | Fifth D at P7; pass |
| R5 | ALB shortfall 28%, 30%, 32%, 34%, 35%, 36%, 36%, 35%, 34%, 33% | ≥25% throughout, including P9/P10; pass |
| R6 | Formal-event flags 0, 0, 1, 1, 1, 1, 1, 1, 1, 1 | Formal process at P3; pass |

The detailed period-by-period demand growth, supply surplus, inventory, producer-curtailment, project-delay, sanction, displacement and pass variables are in [model.md](</C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/ALB-20261029T231355Z-fd30/model.md:306>).

R6 preempts every other path, and R5 is tested before the market labels. D, A and S are mutually exclusive under the ordered test. Two different labels cannot each occur five times within the eight P3–P10 observations. R2 is the residual, so the outcomes are mutually exclusive and jointly exhaustive. No modeled path satisfies another outcome’s earlier test.

## Material assumptions and limitations

- Opening operating balances are derived as NWC $557.604 million, net PP&E $8,459.325 million, Windfield investment $985.0 million, other net operating assets $714.294 million, and invested capital $10,716.223 million.
- PP&E rolls as prior PP&E plus capex less D&A. Other operating capital rolls by other reinvestment. NWC rolls to the applicable revenue ratio.
- Windfield’s 2025 net reinvestment was A$462.856 million: additions A$513.897 million plus deferred waste A$158.394 million less D&A A$209.435 million. ALB’s 49% share translated at the Federal Reserve’s 2025 average 0.6450 USD/AUD is approximately $146.3 million, supporting the P1 $150 million R1/R2 adjustment. [Windfield 2025 financial statements, Note 9](https://www.sec.gov/Archives/edgar/data/915913/000091591326000060/exhibit9911231202510-ka.htm); [Federal Reserve G.5A, Australia row](https://www.federalreserve.gov/releases/g5a/20260105/).
- NCI is modeled at 3.5% of Specialties revenue, calibrated to H1 2026. SBC is 0.7% of revenue and remains expensed.
- Tax benefits are not recognized on modeled losses because ALB has disclosed geographic valuation allowances.
- The diluted share count is held at 136.2 million with no buyback accretion.
- The $750 million minimum operating-cash balance and resulting $881.688 million excess asset are Research judgments based on historical liquidity and scale.
- R6’s $0 recovery is a judgment based on impaired specialized assets and debt and other senior claims.
- The Chile DLE project remains prospective. Its EIA contemplates phased construction, and Chile identified $3.1 billion of contemplated investment; no commercial return is assumed merely because it entered review. [Chile SEA, Proyecto TED EIA](https://infofirma.sea.gob.cl/DocumentosSEA/MostrarDocumento?docId=2026%2F03%2F25%2Fa44d-16fa-4d7f-b5b3-a4918094aa24); [Chile Ministry of Mining announcement](https://www.minmineria.gob.cl/?noticia=biministro-daniel-mas-destaca-confianza-de-inversionistas-en-chile-tras-ingreso-a-tramitacion-ambiental-de-proyectos-mineros-por-us-17-320-millones).

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| R1 | Scarcity Expansion | 27% | $185.19 |
| R2 | Adaptive Cycle | 35% | $65.86 |
| R3 | Supply Abundance | 20% | $19.33 |
| R4 | Demand Displacement | 8% | $1.96 |
| R5 | Operating Fracture | 8% | $0.00 |
| R6 | Financial Restructuring | 2% | $0.00 |

Change log: no outcome or probability changed. These are the first model-stage per-share values for all six outcomes.