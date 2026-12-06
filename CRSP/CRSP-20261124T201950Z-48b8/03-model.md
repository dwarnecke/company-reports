`r = 0.0933 [D] = 0.0492 nominal 10-year Treasury (2026-11-23, U.S. Treasury daily par curve [M1]) + 0.0441 implied U.S. ERP (2026-11-01, trailing 12 months/adjusted payout [M2]); valuation date = 2026-11-24; diluted shares = 98.982191 million [D]; excess assets = $1,969.804 million [D]; L = 0.262610 [D]; units = USD millions except rates and per-share values.`

# CRISPR Therapeutics — model stage

`[S]` is sourced, `[D]` is derived, and `[J]` is judgment. Forecast inputs are judgments informed by the cited evidence; schedule arithmetic is derived. CRSP has one SEC reportable segment, but the schedules use an economic presentation: 40% of Vertex’s CASGEVY system sales is shown as CRSP economic revenue, with collaboration costs grossed up so that the resulting contribution corresponds to CRSP’s economics. It is not a forecast of CRSP’s GAAP revenue presentation.

Period 1 ends November 24, 2027. Cash is treated as received or paid at each period end. Discount factors were built through repeated decimal division rather than a floating-point power function. The reproducible calculation is [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/CRSP/CRSP-20261124T201950Z-48b8/workings/03-model-dcf.ps1>).

## PF — Platform franchise

### Operating schedule

| P | End | CASGEVY system sales | CASGEVY economic revenue | CASGEVY costs | Follow-on revenue | Follow-on COGS | Other revenue | Total economic revenue | R&D | G&A/commercial | SBC included | Operating income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 600.0 | 240.0 | 280.0 | 0.0 | 0.0 | 20.0 | 260.0 | 320.0 | 90.0 | 70.0 | (430.0) |
| 2 | 2028-11-24 | 950.0 | 380.0 | 355.0 | 0.0 | 0.0 | 20.0 | 400.0 | 340.0 | 100.0 | 75.0 | (395.0) |
| 3 | 2029-11-24 | 1,300.0 | 520.0 | 440.0 | 0.0 | 0.0 | 25.0 | 545.0 | 380.0 | 120.0 | 85.0 | (395.0) |
| 4 | 2030-11-24 | 1,650.0 | 660.0 | 520.0 | 100.0 | 15.0 | 30.0 | 790.0 | 450.0 | 160.0 | 100.0 | (355.0) |
| 5 | 2031-11-24 | 1,900.0 | 760.0 | 560.0 | 500.0 | 75.0 | 40.0 | 1,300.0 | 550.0 | 250.0 | 120.0 | (135.0) |
| 6 | 2032-11-24 | 2,100.0 | 840.0 | 590.0 | 1,200.0 | 180.0 | 50.0 | 2,090.0 | 650.0 | 400.0 | 140.0 | 270.0 |
| 7 | 2033-11-24 | 2,250.0 | 900.0 | 610.0 | 2,000.0 | 300.0 | 60.0 | 2,960.0 | 750.0 | 600.0 | 155.0 | 700.0 |
| 8 | 2034-11-24 | 2,350.0 | 940.0 | 630.0 | 2,600.0 | 390.0 | 70.0 | 3,610.0 | 800.0 | 750.0 | 165.0 | 1,040.0 |
| 9 | 2035-11-24 | 2,450.0 | 980.0 | 660.0 | 2,850.0 | 427.5 | 80.0 | 3,910.0 | 820.0 | 850.0 | 165.0 | 1,152.5 |
| 10 | 2036-11-24 | 2,548.0 | 1,019.2 | 686.4 | 2,964.0 | 444.6 | 83.2 | 4,066.4 | 850.0 | 977.3 | 163.0 | 1,108.1 |

SBC is included in R&D and G&A/commercial and is not added back.

### Net income and owner cash flow

| P | Operating income | Interest | Cash tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | DF | PV owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (430.0) | 10.2 | 3.0 | (443.2) | 18.0 | 5.0 | 122.8 | 5.0 | 30.1 | (527.8) | 0.915 | (482.7) |
| 2 | (395.0) | 10.7 | 3.1 | (408.8) | 18.0 | 10.0 | 15.0 | 10.0 | 4.5 | (421.3) | 0.837 | (352.5) |
| 3 | (395.0) | 10.8 | 3.2 | (409.0) | 20.0 | 20.0 | 21.1 | 15.0 | 9.5 | (435.6) | 0.765 | (333.3) |
| 4 | (355.0) | 10.9 | 3.4 | (369.3) | 25.0 | 40.0 | 37.9 | 20.0 | 19.1 | (423.0) | 0.700 | (296.1) |
| 5 | (135.0) | 59.5 | 3.5 | (198.0) | 35.0 | 70.0 | 82.1 | 30.0 | 38.6 | (306.5) | 0.640 | (196.2) |
| 6 | 270.0 | 63.0 | 3.7 | 203.3 | 50.0 | 110.0 | 144.5 | 40.0 | 64.2 | 23.0 | 0.586 | 13.5 |
| 7 | 700.0 | 68.9 | 3.8 | 627.3 | 70.0 | 150.0 | 115.7 | 50.0 | 64.5 | 446.1 | 0.536 | 238.9 |
| 8 | 1,040.0 | 74.8 | 99.5 | 865.7 | 90.0 | 170.0 | 76.2 | 60.0 | 56.8 | 706.2 | 0.490 | 346.0 |
| 9 | 1,152.5 | 80.0 | 131.7 | 940.8 | 110.0 | 175.0 | 30.3 | 70.0 | 43.4 | 818.9 | 0.448 | 366.9 |
| 10 | 1,108.1 | 84.0 | 126.2 | 898.0 | 130.0 | 171.0 | 7.6 | 75.0 | 32.5 | 806.8 | 0.410 | 330.7 |

### Operating balance sheet

| P | Operating cash | NWC | Net PP&E | Other net operating assets | Debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 250.0 | 13.0 | 91.3 | (38.7) | 617.1 | (301.5) | 0.0 |
| 2 | 250.0 | 28.0 | 83.3 | (28.7) | 621.5 | (289.0) | 0.0 |
| 3 | 250.0 | 49.1 | 83.3 | (13.7) | 631.0 | (262.4) | 0.0 |
| 4 | 250.0 | 86.9 | 98.3 | 6.3 | 650.1 | (208.7) | 0.0 |
| 5 | 250.0 | 169.0 | 133.3 | 36.3 | 688.8 | (100.2) | 0.0 |
| 6 | 250.0 | 313.5 | 193.3 | 76.3 | 753.0 | 80.1 | 0.0 |
| 7 | 250.0 | 429.2 | 273.3 | 126.3 | 817.5 | 261.3 | 0.0 |
| 8 | 250.0 | 505.4 | 353.3 | 186.3 | 874.3 | 420.7 | 0.0 |
| 9 | 250.0 | 535.7 | 418.3 | 256.3 | 917.7 | 542.6 | 0.0 |
| 10 | 250.0 | 543.3 | 459.3 | 331.3 | 950.1 | 633.7 | 0.0 |

Period-11 NOPAT is $1,015.7; net income is $939.1; net investment is $242.1; borrowing is $63.6; and owner cash flow is $760.6. The $14,377.5 terminal value has a $5,892.4 present value. Explicit owner cash flow contributes negative $364.9, giving business equity of $5,527.5. Adding $1,969.8 of excess assets gives unfloored and floored equity of $7,497.3, or **$75.74 per share**.

## CH — CASGEVY harvest

### Operating schedule

| P | End | CASGEVY system sales | CASGEVY economic revenue | CASGEVY costs | Follow-on revenue | Other revenue | Total economic revenue | R&D | G&A/commercial | SBC included | Operating income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 600.0 | 240.0 | 280.0 | 0.0 | 20.0 | 260.0 | 300.0 | 85.0 | 65.0 | (405.0) |
| 2 | 2028-11-24 | 850.0 | 340.0 | 320.0 | 0.0 | 20.0 | 360.0 | 270.0 | 80.0 | 60.0 | (310.0) |
| 3 | 2029-11-24 | 1,100.0 | 440.0 | 360.0 | 0.0 | 25.0 | 465.0 | 240.0 | 75.0 | 55.0 | (210.0) |
| 4 | 2030-11-24 | 1,350.0 | 540.0 | 390.0 | 0.0 | 30.0 | 570.0 | 210.0 | 70.0 | 50.0 | (100.0) |
| 5 | 2031-11-24 | 1,550.0 | 620.0 | 400.0 | 0.0 | 35.0 | 655.0 | 180.0 | 65.0 | 45.0 | 10.0 |
| 6 | 2032-11-24 | 1,650.0 | 660.0 | 400.0 | 0.0 | 40.0 | 700.0 | 160.0 | 60.0 | 40.0 | 80.0 |
| 7 | 2033-11-24 | 1,600.0 | 640.0 | 390.0 | 0.0 | 45.0 | 685.0 | 150.0 | 60.0 | 38.0 | 85.0 |
| 8 | 2034-11-24 | 1,450.0 | 580.0 | 360.0 | 0.0 | 50.0 | 630.0 | 140.0 | 60.0 | 36.0 | 70.0 |
| 9 | 2035-11-24 | 1,300.0 | 520.0 | 330.0 | 0.0 | 55.0 | 575.0 | 130.0 | 60.0 | 34.0 | 55.0 |
| 10 | 2036-11-24 | 1,352.0 | 540.8 | 343.2 | 0.0 | 57.2 | 598.0 | 130.0 | 60.0 | 34.0 | 64.8 |

### Net income and owner cash flow

| P | Operating income | Interest | Cash tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | DF | PV owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (405.0) | 10.2 | 3.0 | (418.2) | 16.0 | 4.0 | 122.8 | 5.0 | 30.4 | (503.5) | 0.915 | (460.5) |
| 2 | (310.0) | 10.7 | 3.1 | (323.8) | 14.0 | 4.0 | 12.2 | 5.0 | 1.9 | (329.1) | 0.837 | (275.3) |
| 3 | (210.0) | 10.7 | 3.2 | (224.0) | 12.0 | 4.0 | 16.7 | 5.0 | 3.6 | (234.0) | 0.765 | (179.1) |
| 4 | (100.0) | 10.8 | 3.4 | (114.2) | 10.0 | 4.0 | 20.9 | 5.0 | 5.2 | (128.8) | 0.700 | (90.1) |
| 5 | 10.0 | 57.5 | 3.5 | (51.0) | 8.0 | 5.0 | 22.5 | 5.0 | 6.4 | (69.0) | 0.640 | (44.2) |
| 6 | 80.0 | 58.1 | 3.7 | 18.3 | 7.0 | 5.0 | 19.9 | 5.0 | 6.0 | 1.4 | 0.586 | 0.8 |
| 7 | 85.0 | 58.6 | 3.8 | 22.6 | 6.0 | 6.0 | (5.7) | 5.0 | (0.2) | 23.1 | 0.536 | 12.4 |
| 8 | 70.0 | 58.6 | 4.0 | 7.5 | 6.0 | 6.0 | (11.1) | 5.0 | (1.6) | 12.0 | 0.490 | 5.9 |
| 9 | 55.0 | 58.4 | 4.1 | (7.6) | 6.0 | 6.0 | (9.4) | 5.0 | (1.2) | (4.3) | 0.448 | (1.9) |
| 10 | 64.8 | 58.3 | 4.3 | 2.2 | 6.0 | 7.0 | 1.1 | 5.0 | 1.9 | (3.1) | 0.410 | (1.3) |

### Operating balance sheet

| P | Operating cash | NWC | Net PP&E | Other net operating assets | Debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 250.0 | 13.0 | 92.3 | (38.7) | 617.3 | (300.8) | 0.0 |
| 2 | 250.0 | 25.2 | 82.3 | (33.7) | 619.2 | (295.5) | 0.0 |
| 3 | 250.0 | 41.9 | 74.3 | (28.7) | 622.8 | (285.4) | 0.0 |
| 4 | 250.0 | 62.7 | 68.3 | (23.7) | 628.0 | (270.8) | 0.0 |
| 5 | 250.0 | 85.2 | 65.3 | (18.7) | 634.4 | (252.7) | 0.0 |
| 6 | 250.0 | 105.0 | 63.3 | (13.7) | 640.4 | (235.9) | 0.0 |
| 7 | 250.0 | 99.3 | 63.3 | (8.7) | 640.3 | (236.4) | 0.0 |
| 8 | 250.0 | 88.2 | 63.3 | (3.7) | 638.7 | (240.9) | 0.0 |
| 9 | 250.0 | 78.8 | 63.3 | 1.3 | 637.5 | (244.2) | 0.0 |
| 10 | 250.0 | 79.9 | 64.3 | 6.3 | 639.4 | (238.9) | 0.0 |

Period-11 NOPAT is $59.4; net income is $7.9; net investment is $25.7; borrowing is $6.8; and owner cash flow is negative $11.1. The resulting terminal value is negative $210.0, with a negative $86.1 present value. Explicit owner cash flow is negative $1,033.4, so business equity is negative $1,119.5. Excess assets leave unfloored and floored equity of $850.3, or **$8.59 per share**. The negative terminal component follows mechanically from the required no-moat reinvestment rate and refinancing burden; it is not floored separately from the total equity value.

## SR — Single-asset renewal

### Operating schedule

| P | End | CASGEVY system sales | CASGEVY economic revenue | CASGEVY costs | Follow-on revenue | Follow-on COGS | Other revenue | Total economic revenue | R&D | G&A/commercial | SBC included | Operating income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 500.0 | 200.0 | 270.0 | 0.0 | 0.0 | 20.0 | 220.0 | 310.0 | 90.0 | 68.0 | (450.0) |
| 2 | 2028-11-24 | 600.0 | 240.0 | 270.0 | 0.0 | 0.0 | 20.0 | 260.0 | 300.0 | 90.0 | 65.0 | (400.0) |
| 3 | 2029-11-24 | 700.0 | 280.0 | 270.0 | 0.0 | 0.0 | 20.0 | 300.0 | 290.0 | 90.0 | 62.0 | (350.0) |
| 4 | 2030-11-24 | 800.0 | 320.0 | 280.0 | 0.0 | 0.0 | 25.0 | 345.0 | 280.0 | 100.0 | 60.0 | (315.0) |
| 5 | 2031-11-24 | 850.0 | 340.0 | 280.0 | 50.0 | 10.0 | 30.0 | 420.0 | 270.0 | 120.0 | 58.0 | (260.0) |
| 6 | 2032-11-24 | 825.0 | 330.0 | 270.0 | 250.0 | 50.0 | 35.0 | 615.0 | 260.0 | 150.0 | 60.0 | (115.0) |
| 7 | 2033-11-24 | 750.0 | 300.0 | 255.0 | 600.0 | 120.0 | 40.0 | 940.0 | 250.0 | 200.0 | 65.0 | 115.0 |
| 8 | 2034-11-24 | 650.0 | 260.0 | 230.0 | 900.0 | 180.0 | 45.0 | 1,205.0 | 260.0 | 280.0 | 70.0 | 255.0 |
| 9 | 2035-11-24 | 600.0 | 240.0 | 220.0 | 1,100.0 | 220.0 | 50.0 | 1,390.0 | 280.0 | 400.0 | 72.0 | 270.0 |
| 10 | 2036-11-24 | 624.0 | 249.6 | 228.8 | 1,144.0 | 228.8 | 52.0 | 1,445.6 | 300.0 | 398.9 | 72.0 | 289.1 |

### Net income and owner cash flow

| P | Operating income | Interest | Cash tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | DF | PV owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (450.0) | 10.2 | 3.0 | (463.2) | 17.0 | 5.0 | 120.8 | 5.0 | 29.9 | (547.0) | 0.915 | (500.4) |
| 2 | (400.0) | 10.7 | 3.1 | (413.8) | 16.0 | 6.0 | 7.2 | 10.0 | 1.9 | (419.1) | 0.837 | (350.6) |
| 3 | (350.0) | 10.7 | 3.2 | (364.0) | 15.0 | 8.0 | 8.8 | 15.0 | 4.4 | (376.3) | 0.765 | (288.0) |
| 4 | (315.0) | 10.8 | 3.4 | (329.2) | 14.0 | 10.0 | 11.0 | 20.0 | 7.1 | (349.0) | 0.700 | (244.3) |
| 5 | (260.0) | 57.7 | 3.5 | (321.2) | 14.0 | 15.0 | 16.7 | 25.0 | 11.2 | (352.6) | 0.640 | (225.7) |
| 6 | (115.0) | 58.7 | 3.7 | (177.3) | 16.0 | 25.0 | 37.7 | 30.0 | 20.1 | (233.9) | 0.586 | (136.9) |
| 7 | 115.0 | 60.5 | 3.8 | 50.7 | 22.0 | 40.0 | 44.1 | 35.0 | 25.5 | (20.9) | 0.536 | (11.2) |
| 8 | 255.0 | 62.9 | 4.0 | 188.2 | 32.0 | 55.0 | 32.4 | 40.0 | 25.1 | 117.8 | 0.490 | 57.7 |
| 9 | 270.0 | 65.2 | 4.1 | 200.7 | 45.0 | 70.0 | 21.7 | 45.0 | 24.1 | 133.1 | 0.448 | 59.6 |
| 10 | 289.1 | 67.4 | 4.3 | 217.5 | 57.8 | 75.2 | 2.7 | 50.0 | 18.4 | 165.8 | 0.410 | 68.0 |

### Operating balance sheet

| P | Operating cash | NWC | Net PP&E | Other net operating assets | Debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 250.0 | 11.0 | 92.3 | (38.7) | 616.8 | (302.3) | 0.0 |
| 2 | 250.0 | 18.2 | 82.3 | (28.7) | 618.7 | (296.9) | 0.0 |
| 3 | 250.0 | 27.0 | 75.3 | (13.7) | 623.1 | (284.6) | 0.0 |
| 4 | 250.0 | 38.0 | 71.3 | 6.3 | 630.2 | (264.7) | 0.0 |
| 5 | 250.0 | 54.6 | 72.3 | 31.3 | 641.4 | (233.2) | 0.0 |
| 6 | 250.0 | 92.3 | 81.3 | 61.3 | 661.5 | (176.7) | 0.0 |
| 7 | 250.0 | 136.3 | 99.3 | 96.3 | 687.0 | (105.1) | 0.0 |
| 8 | 250.0 | 168.7 | 122.3 | 136.3 | 712.1 | (34.8) | 0.0 |
| 9 | 250.0 | 190.4 | 147.3 | 181.3 | 736.1 | 32.8 | 0.0 |
| 10 | 250.0 | 193.1 | 164.6 | 231.3 | 754.5 | 84.5 | 0.0 |

Period-11 NOPAT is $265.0; net income is $204.2; net investment is $114.8; borrowing is $30.1; and owner cash flow is $119.6. Terminal value is $2,260.2 and its present value is $926.3. Explicit owner cash flow contributes negative $1,571.8, leaving business equity of negative $645.5. Adding excess assets produces unfloored and floored equity of $1,324.3, or **$13.38 per share**.

## MR — Managed retrenchment

### Operating schedule

| P | End | CASGEVY system sales | CASGEVY economic revenue | CASGEVY costs | Follow-on revenue | Other revenue | Total economic revenue | R&D | G&A/commercial | SBC included | Operating income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-24 | 400.0 | 160.0 | 260.0 | 0.0 | 15.0 | 175.0 | 280.0 | 80.0 | 60.0 | (445.0) |
| 2 | 2028-11-24 | 450.0 | 180.0 | 260.0 | 0.0 | 15.0 | 195.0 | 220.0 | 65.0 | 50.0 | (350.0) |
| 3 | 2029-11-24 | 500.0 | 200.0 | 260.0 | 0.0 | 15.0 | 215.0 | 160.0 | 50.0 | 40.0 | (255.0) |
| 4 | 2030-11-24 | 550.0 | 220.0 | 260.0 | 0.0 | 15.0 | 235.0 | 110.0 | 40.0 | 30.0 | (175.0) |
| 5 | 2031-11-24 | 600.0 | 240.0 | 260.0 | 0.0 | 15.0 | 255.0 | 75.0 | 30.0 | 20.0 | (110.0) |
| 6 | 2032-11-24 | 625.0 | 250.0 | 250.0 | 0.0 | 15.0 | 265.0 | 50.0 | 22.0 | 15.0 | (57.0) |
| 7 | 2033-11-24 | 620.0 | 248.0 | 228.0 | 0.0 | 16.0 | 264.0 | 35.0 | 18.0 | 10.0 | (17.0) |
| 8 | 2034-11-24 | 600.0 | 240.0 | 200.0 | 0.0 | 18.0 | 258.0 | 25.0 | 15.0 | 8.0 | 18.0 |
| 9 | 2035-11-24 | 575.0 | 230.0 | 170.0 | 0.0 | 20.0 | 250.0 | 18.0 | 12.0 | 6.0 | 50.0 |
| 10 | 2036-11-24 | 598.0 | 239.2 | 164.2 | 0.0 | 20.8 | 260.0 | 15.0 | 10.8 | 5.0 | 70.0 |

### Net income and owner cash flow

| P | Operating income | Interest | Cash tax | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow | DF | PV owner cash flow |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (445.0) | 10.2 | 3.0 | (458.2) | 15.0 | 3.0 | 118.5 | 0.0 | 28.0 | (536.7) | 0.915 | (490.9) |
| 2 | (350.0) | 10.6 | 3.1 | (363.8) | 12.0 | 3.0 | 3.0 | 0.0 | (1.6) | (359.3) | 0.837 | (300.6) |
| 3 | (255.0) | 10.6 | 3.2 | (268.9) | 10.0 | 3.0 | 3.4 | 0.0 | (1.0) | (266.2) | 0.765 | (203.7) |
| 4 | (175.0) | 10.6 | 3.4 | (189.0) | 8.0 | 2.0 | 3.8 | 0.0 | (0.6) | (187.3) | 0.700 | (131.1) |
| 5 | (110.0) | 56.0 | 3.5 | (169.5) | 6.0 | 2.0 | 6.7 | 0.0 | 0.7 | (171.5) | 0.640 | (109.8) |
| 6 | (57.0) | 56.0 | 3.7 | (116.7) | 5.0 | 2.0 | 1.0 | 0.0 | (0.5) | (115.2) | 0.586 | (67.5) |
| 7 | (17.0) | 56.0 | 3.8 | (76.8) | 4.0 | 2.0 | (2.7) | 0.0 | (1.2) | (73.3) | 0.536 | (39.3) |
| 8 | 18.0 | 55.9 | 4.0 | (41.8) | 3.0 | 2.0 | (3.1) | 0.0 | (1.1) | (38.8) | 0.490 | (19.0) |
| 9 | 50.0 | 55.8 | 4.1 | (9.9) | 2.0 | 2.0 | (3.1) | 0.0 | (0.8) | (7.6) | 0.448 | (3.4) |
| 10 | 70.0 | 55.7 | 4.3 | 10.0 | 2.0 | 2.0 | (1.9) | 0.0 | (0.5) | 11.4 | 0.410 | 4.7 |

### Operating balance sheet

| P | Operating cash | NWC | Net PP&E | Other net operating assets | Debt | Owner capital | Balance check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 250.0 | 8.8 | 92.3 | (43.7) | 614.9 | (307.6) | 0.0 |
| 2 | 250.0 | 11.7 | 83.3 | (43.7) | 613.3 | (312.1) | 0.0 |
| 3 | 250.0 | 15.1 | 76.3 | (43.7) | 612.4 | (314.7) | 0.0 |
| 4 | 250.0 | 18.8 | 70.3 | (43.7) | 611.8 | (316.4) | 0.0 |
| 5 | 250.0 | 25.5 | 66.3 | (43.7) | 612.5 | (314.4) | 0.0 |
| 6 | 250.0 | 26.5 | 63.3 | (43.7) | 611.9 | (315.9) | 0.0 |
| 7 | 250.0 | 23.8 | 61.3 | (43.7) | 610.7 | (319.4) | 0.0 |
| 8 | 250.0 | 20.6 | 60.3 | (43.7) | 609.6 | (322.4) | 0.0 |
| 9 | 250.0 | 17.5 | 60.3 | (43.7) | 608.8 | (324.7) | 0.0 |
| 10 | 250.0 | 15.6 | 60.3 | (43.7) | 608.3 | (326.1) | 0.0 |

Period-11 NOPAT is $64.2; net income is $15.1; net investment is $27.8; borrowing is $7.3; and owner cash flow is negative $5.4. Terminal value is negative $101.3, with a negative $41.5 present value. Explicit owner cash flow is negative $1,360.5, producing business equity of negative $1,402.0. Excess assets leave unfloored and floored equity of $567.8, or **$5.74 per share**.

## TF — Terminal failure

| Period | Cash burn | Ending liquid assets |
|---:|---:|---:|
| 1 | 500.0 | 1,719.8 |
| 2 | 450.0 | 1,269.8 |
| 3 | 400.0 | 869.8 |
| 4 | 350.0 | 519.8 |
| 5 recovery | +120.0 asset sale − 600.0 debt claim − 250.0 lease, wind-down and other claims | (210.2) |

The period-5 discount factor is 0.640182. Unfloored present recovery is negative $134.6, or **negative $1.36 per share**. Common-equity recovery is floored at **$0.00 per share**.

# Material assumptions

## Period-1 bridge

Vertex reported $99.2 million of Q3 2026 CASGEVY revenue, a $396.8 million annualized run rate `[S/D]`; CRSP reported more than 750 cumulative initiations `[S]`. No specific 2027 CASGEVY revenue guidance was identified. Consequently, all period-1 system-sales figures are judgments rather than guidance.

| Outcome | P1 system sales | Versus Q3 annualized run rate | P1 CASGEVY contribution | Interpretation |
|---|---:|---:|---:|---|
| PF | 600.0 | +51% | (40.0) | Continued funnel conversion with roughly stable absolute collaboration costs |
| CH | 600.0 | +51% | (40.0) | Same near-term launch assumption as PF; later outcomes diverge through pipeline success |
| SR | 500.0 | +26% | (70.0) | Slower adoption and weaker cost absorption |
| MR | 400.0 | +1% | (100.0) | Launch stalls near the latest-quarter run rate |

CRSP’s TTM net collaboration expense was $181.2 million `[D]`, meaning its CASGEVY economic contribution remained negative despite $272.8 million of TTM system sales. The modeled period-1 improvement arises mainly because system revenue increases while CRSP’s modeled share of collaboration costs remains around $260–280 million. The $221.8 million deferred-cost recovery is embedded in the modeled contribution curves rather than deducted again as debt or a separate liability. CRSP says those amounts are payable only as offsets against future CASGEVY profitability and are capped annually `[M3, Note 7, p.14]`.

## Assumption register

| Assumption | Value | Outcomes | Evidence and treatment |
|---|---|---|---|
| Discount rate | 9.33% | All | 4.92% Treasury plus 4.41% implied ERP, with no rounding `[M1, M2]`. |
| Long-run nominal growth | 4.04% | All going concerns | `(1.02 × 1.02) − 1`; 2.0% long-run real GDP growth and 2.0% PCE inflation are the September 2026 FOMC medians `[M7, Table 1]`. P9-to-P10 economic revenue growth is 4.0% in every going concern. |
| CASGEVY economic share | 40% of Vertex system sales | PF, CH, SR, MR | Contractual profit/loss share from the Vertex collaboration `[M3, Note 6; M4, collaboration note]`. Grossing up is analytical; CRSP reports only net collaboration expense. |
| CASGEVY sales path | P1/P6/P10 system sales: PF 600/2,100/2,548; CH 600/1,650/1,352; SR 500/825/624; MR 400/625/598 | As shown | Q3 sales were $99.2 million and nine-month sales $218.5 million `[M5, revenue note p.22]`; more than 750 initiations had been reported `[M6]`. All later figures are outcome-consistent judgments, not analyst estimates. |
| CASGEVY cost and deferred recovery | Contribution shown directly; P10 contribution PF 332.8, CH 197.6, SR 20.8, MR 75.0 | All going concerns | CRSP reported $127.5 million of nine-month net collaboration expense and $221.8 million of deferred costs `[M3, MD&A p.26 and Note 7 p.14]`. Public filings do not disclose product-level manufacturing or commercialization costs, so the curves are judgments. |
| Follow-on product revenue | PF starts P4 and reaches 2,964.0 in P10; SR starts P5 and reaches 1,144.0; none in CH/MR | PF, SR | Implements the weigh-stage distinction between repeatable platform success and one isolated product. No unapproved program has commercial revenue; timing and scale are judgments, with no analyst forecasts used. |
| Follow-on COGS | 15% PF; 20% SR | PF, SR | Judgment reflecting lower modeled cost for a repeatable platform and a more standalone infrastructure in SR. It excludes R&D and commercial overhead, which remain separately expensed. |
| R&D | P1/P6/P10: PF 320/650/850; CH 300/160/130; SR 310/260/300; MR 280/50/15 | All going concerns | TTM R&D was $291.1 million `[D]`; Q3 2026 R&D was $71.9 million `[S]` `[M3, MD&A p.25]`. Paths reflect broad development in PF, attrition in CH, concentration around one asset in SR, and retrenchment in MR. |
| G&A/commercial | P1/P6/P10: PF 90/400/977.3; CH 85/60/60; SR 90/150/398.9; MR 80/22/10.8 | All going concerns | Q3 G&A was $17.9 million, or $71.5 million annualized `[M3, MD&A p.25]`. Higher PF/SR spending reflects owned commercialization; CH/MR retain public-company, legal and collaboration support. |
| SBC | Expensed; P1/P10: PF 70/163, CH 65/34, SR 68/72, MR 60/5 | All | TTM SBC was $69.7 million `[D]`; nine-month 2026 SBC was $51.6 million `[S]` `[M3, Note 10 pp.17–18]`. It is never added back to owner cash flow. |
| Capex and D&A | Full annual values shown in schedules | All | TTM capex was $2.1 million and D&A $18.5 million `[D]`. PF P10 capex equals 4.21% of revenue, close to the January 2026 U.S. biotech capex/sales benchmark of 4.20% `[M11]`. Other paths are lower because CASGEVY is Vertex-operated or the company retrenches. |
| Working capital | Opening NWC negative $109.751; ratios fade to 13.36% in PF/CH/SR and 6% in MR | All | Opening amount is derived from the September balance sheet. The mature PF/CH/SR ratio uses Damodaran’s January 2026 U.S. biotechnology noncash working-capital/sales benchmark of 13.36% `[M10]`. MR is more royalty-like and asset-light. |
| Other reinvestment | PF 5→75; CH 5 annually; SR 5→50; MR zero | All | Covers cash acquisitions, bought rights, capitalized software/CMC and similar items not already expensed in R&D. CRSP paid $25.0 million for Sirius in 2025 and $1.648 million TTM for acquired IPR&D `[M3, cash-flow statement and Note 6; M4]`. These values are judgments and avoid capitalizing already-expensed R&D twice. |
| Tax | 11.9% statutory rate; $1,000 loss pool; $3.0 P1 minimum cash tax growing at 4.04% | All going concerns | CRSP disclosed a $241.462 million NOL deferred-tax asset, $4.037 billion of non-U.S. NOLs, expirations beginning in 2027, full valuation allowances, and $2.985 million of 2025 cash tax `[M4, Note 14, F-27–F-29]`. The $1 billion usable pool is a haircut for expiry, jurisdiction and realizability `[J]`. After it is consumed, taxable profit is charged at 11.9%. |
| Existing debt | $586.934 carrying value; 1.7308% cash coupon through P4; refinanced from P5 | All going concerns | CRSP’s $600 million notes mature March 1, 2031; the 1.7308% coupon includes the withholding adjustment `[M3, Note 8 pp.15–16]`. |
| Refinancing rate | 9.15% cash rate | All going concerns | Intellia’s September 2026 senior secured biotech facility bears the greater of 3% or one-month SOFR plus 6.15%, a minimum 9.15%; its disclosed effective rate was 11.1% after fees `[M12, Note 10 pp.14–15]`. Using the minimum cash rate for cash-rich CRSP is a judgment and may understate distressed refinancing costs. |
| Debt share and new borrowing | `L = 586.934 / (586.934 + 1,648.068) = 26.2610%`; each period borrows L × net investment | All going concerns | Debt and book equity are from CRSP’s September 30 balance sheet `[M3, p.2]`. Negative net investment repays debt. No outcome borrows merely to cover operating losses. |
| Share count | 98.982191 million, held constant | All | 97.000813 million actual shares at October 30 plus 1.981378 million unvested restricted/ESPP shares `[M3, cover and Note 10]`. Notes remain debt and owners fund shortfalls without further share issuance, as required. |
| Cash bridge | September 30 liquid assets 2,276.569 less 56.765 estimated post-balance-sheet burn = 2,219.804 at valuation | All | The burn is `(374.632 TTM operating cash use + 2.083 capex) × 55/365` `[D/J]`. No later balance sheet was available and no material intervening financing was identified. This is an estimate, not a sourced November 24 cash balance. |
| Minimum operating cash and excess assets | 250.0 operating cash; 1,969.804 excess assets | All going concerns | $250 million is a judgment approximating several quarters of core current spending. Restricted cash is excluded; investment income is removed from forecast earnings. No trapped-cash restriction was disclosed. |
| Operating balance sheet | Opening NWC (109.751), PP&E 104.295, other net operating assets (43.740) | All going concerns | Derived from CRSP’s September 30 balance sheet `[M3, p.2]`. Operating cash is held at 250, and owner capital is the residual that balances operating assets against debt. |
| Liability classification | Notes are financing; leases and other operating liabilities are operating; no material pension | All | CRSP’s facilities are used in R&D/manufacturing, so lease expense remains in operating costs and the net ROU asset/liability remains in other net operating assets. September operating lease liabilities were $192.893 million and ROU assets $122.611 million `[M3, p.2 and Note 7]`. Deferred Vertex costs are contingent operating offsets, not debt. |
| Terminal margins | PF 27.25%; CH 10.84%; SR 20.00%; MR 26.92% | As shown | PF uses the January 2026 pharmaceutical lease-and-R&D-adjusted pre-tax margin `[M8]`. CH and SR are judgments below that benchmark. MR reflects a royalty-like mature residual business; Royalty Pharma reported a 65.58% 2025 GAAP operating margin, making 26.92% a conservative comparator, although Royalty Pharma’s accounting is not directly comparable `[M13, statements of operations]`. |
| Terminal return on new capital | PF 16.95%; other going concerns 9.33% | As shown | PF receives the January 2026 pharmaceutical lease-and-R&D-adjusted after-tax ROIC benchmark because only PF has the weigh-stage moat beyond period 10 `[M9]`. Outcomes without that moat use `R = r`. |
| TF burn and recovery | Four-year burn 500/450/400/350; asset sale 120; claims 600 debt + 250 other | TF | Judgment designed to represent a combined safety/commercial/financing failure. The debt claim uses face principal. The $250 million claim estimate covers leases, wind-down, litigation/licensor exposure and unavoidable monitoring; the public filings do not establish an actual liquidation value. |

### Cash-flow and terminal formulas

For every going concern:

- `net investment = capex − D&A + working-capital investment + other reinvestment`
- `net borrowing = L × net investment`
- `owner cash flow = normalized net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`
- `period-11 net investment = (g / R) × period-11 NOPAT`
- `terminal value = period-11 owner cash flow / (r − g)`

Interest is charged on opening debt. The existing notes are refinanced when due. Negative owner cash flow is discounted at `r`; the share count does not increase. The same $1,969.804 million excess-asset amount is added only after valuing the operating business.

CRSP’s historical ROIC does not support a terminal excess-return assumption by itself. TTM operating income of negative $532.326 gives conventional after-tax NOPAT of negative $468.979 at 11.9%. Gross book capital of $2,235.002 implies a loss-intensity return of negative 20.98%. After deducting $2,276.569 of cash and securities, net invested capital is negative $41.567, making conventional net ROIC not meaningful `[D]`.

## Source register

All sources were read and retrieved November 24, 2026.

- **M1 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates.”** 2026 table, November 23 row, 10-year column: 4.92%. [Treasury](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)
- **M2 — Aswath Damodaran, “Damodaran Online Home Page,” Equity Risk Premiums section.** November 1, 2026 implied ERP: 4.41%, trailing 12 months with adjusted payout. [NYU Stern](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)
- **M3 — CRISPR Therapeutics AG, Q3 2026 Form 10-Q, accession 0001193125-26-443665.** Cover; financial statements pp.2–6; collaboration, contingencies, debt, equity awards and taxes in Notes 6–12, pp.12–19; MD&A pp.25–28. [SEC filing](https://www.sec.gov/Archives/edgar/data/1674416/000119312526443665/crsp-20260930.htm)
- **M4 — CRISPR Therapeutics AG, 2025 Form 10-K, accession 0001193125-26-048957.** Consolidated financial statements F-3–F-6; collaboration, leases and acquired-IPR&D notes; income-tax Note 14, F-27–F-29. [SEC filing](https://www.sec.gov/Archives/edgar/data/1674416/000119312526048957/crsp-20251231.htm)
- **M5 — Vertex Pharmaceuticals, Q3 2026 Form 10-Q.** CASGEVY product revenue in revenue note p.22; commercial update p.25. [SEC filing](https://www.sec.gov/Archives/edgar/data/875320/000087532026000291/vrtx-20260930.htm)
- **M6 — CRISPR Therapeutics, “Provides Business Update and Reports Third Quarter 2026 Financial Results,” November 2, 2026.** CASGEVY revenue, growth and patient-initiations discussion. [Company filing exhibit](https://www.sec.gov/Archives/edgar/data/1674416/000119312526443644/crsp-ex99_1.htm)
- **M7 — Federal Reserve, “Summary of Economic Projections,” September 16, 2026.** Table 1, longer-run median real GDP and PCE inflation. [Federal Reserve](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm)
- **M8 — Aswath Damodaran, “Margins by Sector (US).”** January 2026 data, Drugs (Pharmaceutical) and Drugs (Biotechnology) rows; pre-tax lease-and-R&D-adjusted margin column. [NYU Stern](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/margin.html)
- **M9 — Aswath Damodaran, “Return on Capital by Sector (US).”** January 2026 data, Drugs (Pharmaceutical) row; after-tax lease-and-R&D-adjusted return on capital column. [NYU Stern](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html)
- **M10 — Aswath Damodaran, “Working Capital by Sector (US).”** January 2026 data, Drugs (Biotechnology) row, noncash working capital as a percentage of revenue. [NYU Stern](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/wcdata.html)
- **M11 — Aswath Damodaran, “Capital Expenditures.”** January 2026 data, Drugs (Biotechnology) row, capex/sales and D&A/sales columns. [NYU Stern](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/cash.html)
- **M12 — Intellia Therapeutics, Q3 2026 Form 10-Q.** Note 10, Debt, pp.14–15: OrbiMed facility size, interest formula, effective interest rate, fees, collateral and covenants. [SEC filing](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm)
- **M13 — Royalty Pharma plc, 2025 Form 10-K, accession 0001802768-26-000003.** Consolidated statements of operations: $2,378.193 million income and other revenue and $1,559.518 million operating income. [SEC filing](https://www.sec.gov/Archives/edgar/data/1802768/000180276826000003/rprx-20251231.htm)

## Return and persistence context

| ID | `r` | CRSP past ROIC | Terminal `R` | Period-11 NOPAT reinvested |
|---|---:|---|---:|---:|
| PF | 9.33% | NM on negative net invested capital; negative 20.98% on gross book capital | 16.95% | 23.83% |
| CH | 9.33% | Same | 9.33% | 43.30% |
| SR | 9.33% | Same | 9.33% | 43.30% |
| MR | 9.33% | Same | 9.33% | 43.30% |

## Persistence

| ID | Period-10 operating margin | Benchmark or peer for the margin | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` |
|---|---:|---|---|---:|---|
| PF | 27.25% | January 2026 U.S. pharmaceutical lease-and-R&D-adjusted pre-tax margin `[M8]` | Repeated regulator-accepted delivery, CMC and development know-how; outcome-dependent and present only in PF | 16.95% | January 2026 pharmaceutical lease-and-R&D-adjusted after-tax ROIC `[M9]` |
| CH | 10.84% | Judgment below the 27.25% pharmaceutical benchmark | None; CASGEVY protections are time-boxed or bypassable | 9.33% | None; set equal to `r` |
| SR | 20.00% | Judgment below the 27.25% pharmaceutical benchmark | None; the successful asset has only time-boxed product protection | 9.33% | None; set equal to `r` |
| MR | 26.92% | Near pharmaceutical benchmark and well below Royalty Pharma’s 65.58% 2025 GAAP margin `[M13]` | None | 9.33% | None; set equal to `r` |

## Sensitivities

The rate sensitivities change `r` and, for no-moat outcomes, `R = r`. “Ratios held” freezes period-6 operating margin, capex/revenue, D&A/revenue and NWC/revenue from period 7 onward. Negative early owner cash flow explains why lower `r` can reduce CH or MR value: it gives their early losses greater present weight.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| PF | 97.35 | 61.33 | 71.43 | 31.43 |
| CH | 7.85 | 9.09 | 8.12 | 8.79 |
| SR | 15.28 | 12.01 | 11.32 | 0.00 |
| MR | 4.99 | 6.28 | 5.16 | 0.00 |
| TF | 0.00 | 0.00 | 0.00 | N/A |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| PF | Platform franchise | 0.20 | $75.74 |
| CH | CASGEVY harvest | 0.30 | $8.59 |
| SR | Single-asset renewal | 0.20 | $13.38 |
| MR | Managed retrenchment | 0.25 | $5.74 |
| TF | Terminal failure | 0.05 | $0.00 |
|  | **Probability-weighted fair value** | **1.00** | **$21.84** |

The model’s central finding is that CRSP’s current excess liquid assets support every non-failure outcome, while operating value is positive only in PF on a present-value basis. The $21.84 probability-weighted value is therefore highly dependent on cash preservation and on whether repeated follow-on success establishes the PF terminal moat.