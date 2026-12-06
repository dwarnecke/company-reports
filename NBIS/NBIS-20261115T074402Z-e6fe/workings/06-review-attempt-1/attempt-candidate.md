# NBIS — Final review

**Result:** One small balance-sheet allocation error was fixed. O1 falls from **$89.62 to $89.60 per share**, and weighted fair value falls from **$21.51 to $21.50**. O2–O4 remain at the $0 common-equity floor; probabilities and outcome definitions are unchanged.

All four outcomes were recalculated from the refute-stage drivers. The TTM baseline, owner-cash bridges, operating-balance-sheet roll-forwards, discount factors, terminal values, restructuring timing, probability total, change-log effects and final JSON were checked in [06-review-audit.ps1](<C:/Users/Dylan/projects/company-reports/NBIS/NBIS-20261115T074402Z-e6fe/workings/06-review-audit.ps1>). Sources were reopened November 15, 2026, 03:25–03:31 CST.

## Finding V1 — Stub D&A was allocated to the wrong assets

The Refute stage calculated valuation-date PP&E by subtracting **$177.35 million** of stub-period total D&A, but then:

- retained the full September 30 in-service net PP&E balance of **$6,841.5 million**; and
- reduced construction-in-progress to the residual **$18,107.7 million**.

That implicitly assigned the stub D&A to assets not yet in use, contrary to the correction’s own mechanism.

There was also a classification error: Q3 total D&A was **$354.7 million**, but Note 7 identifies only **$344.7 million** as property depreciation. The remaining **$10.0 million** was amortization and belongs in other invested capital, not PP&E. [Nebius Q3 2026 interim statements, statement of operations F-3 and Note 7, F-26–F-27](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm).

The corrected valuation-date allocation is:

| Component | Calculation | Corrected amount |
|---|---:|---:|
| Stub total D&A | $354.7 × 46/92 | **177.35** |
| Stub property depreciation | $344.7 × 46/92 | **172.35** |
| Stub amortization | $177.35 − $172.35 | **5.00** |
| In-service PP&E | $6,841.5 − $172.35 | **6,669.15** |
| Assets not yet in use | $12,500.4 + $5,784.65 stub capex | **18,285.05** |
| Opening PP&E | $6,669.15 + $18,285.05 | **24,954.20** |

The $5.0 million amortization reduction moves to other invested capital, so total opening invested capital remains unchanged. The filed accounting policy confirms that assets not yet in use are not depreciated until ready for intended use. [Nebius 2025 Form 20-F, Property and Equipment policy, F-38](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm).

## Applied-finding verification

| Finding | Source recheck | Reproduced effect |
|---|---|---|
| **R1** | Q3 cash flows report $7,829.0m of deferred-revenue inflow; deferred revenue was $9,409.2m; management expected $10bn of committed 2026 prepayments. [Q3 interim F-7 and Note 4](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm); [Q3 letter, Capital Requirements](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm). | O1 $(15.112793); O2/O3 unfloored $(15.112793); O4 unfloored $(12.994550); weighted $(3.627070). |
| **R2** | September PP&E included $12,500.4m not yet in use, and policy starts depreciation only when ready. V1 corrects the implementation detail without reversing R2. | Before V1: O1 +$1.642959; O2 unfloored +$1.880598; O3 unfloored +$1.440854. |
| **R3** | Q3 interest expense comprised $53.8m debt interest and $58.7m from customer advances and supplier deferred-payment arrangements. [Q3 interim Note 4, Interest Expense, F-21](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm). | O1 $(9.212896); O2 unfloored $(6.607197); O3 unfloored $(7.296809); O4 unfloored $(0.420595); weighted $(2.211095). |

Compare applied no findings. No unsupported applied change or larger unresolved review problem remains.

## Changed schedules

Amounts are USD millions except per-share values. Only O1–O3 annual schedules changed. O4 remains a six-month restructuring mechanism.

### O1 — Platform scale

| Period end | Revenue | D&A | Customer-funding cost | Debt interest | Net income | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash | Ending IC | Ending debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 11,850.00 | 6,645.20 | 171.16 | 638.59 | (2,951.95) | 43,000.00 | (9,480.00) | 355.50 | 19,856.62 | **(10,325.63)** | (9,424.63) | 51,443.20 | 34,047.42 |
| 2028-11-15 | 24,400.00 | 16,116.57 | 460.53 | 1,787.49 | (7,994.59) | 48,000.00 | (7,320.00) | 732.00 | 18,445.69 | **(14,844.33)** | (12,366.78) | 76,738.63 | 52,493.11 |
| 2029-11-15 | 40,630.00 | 24,176.57 | 683.97 | 3,018.35 | (9,189.10) | 45,000.00 | (4,063.00) | 1,015.75 | 12,962.57 | **(14,002.70)** | (10,647.70) | 94,514.81 | 65,455.68 |
| 2030-11-15 | 56,970.00 | 31,716.57 | 807.99 | 3,927.34 | (8,935.39) | 42,000.00 | (1,709.10) | 1,139.40 | 7,083.35 | **(11,565.77)** | (8,027.24) | 104,228.53 | 72,539.04 |
| 2031-11-15 | 73,620.00 | 38,649.91 | 860.16 | 4,533.69 | (7,601.86) | 38,000.00 | 7,362.00 | 1,104.30 | 5,699.80 | **(9,718.45)** | (6,156.54) | 112,044.93 | 78,238.83 |
| 2032-11-15 | 86,430.00 | 38,826.60 | 635.44 | 5,007.29 | (1,513.62) | 36,000.00 | 6,914.40 | 1,037.16 | 3,737.17 | **(2,901.40)** | (1,677.63) | 117,169.88 | 81,976.00 |
| 2033-11-15 | 96,350.00 | 36,497.13 | 424.38 | 5,246.46 | 4,385.72 | 38,000.00 | 5,781.00 | 963.50 | 6,014.07 | **2,152.42** | 1,135.96 | 125,417.25 | 87,990.07 |
| 2034-11-15 | 104,510.00 | 35,817.13 | 247.92 | 5,631.36 | 7,834.47 | 40,000.00 | 4,180.40 | 940.59 | 6,784.47 | **5,315.08** | 2,560.32 | 134,721.11 | 94,774.54 |
| 2035-11-15 | 111,580.00 | 35,963.80 | 120.32 | 6,065.57 | 9,789.94 | 42,000.00 | 2,231.60 | 892.64 | 6,679.89 | **7,309.39** | 3,213.76 | 143,881.54 | 101,454.43 |
| 2036-11-15 | 117,748.00 | 37,147.13 | 52.20 | 6,493.08 | 10,565.78 | 45,500.00 | 588.74 | 941.98 | 7,207.22 | **7,889.41** | 3,166.10 | 153,765.13 | 108,661.64 |

Terminal revenue is $122,457.92; D&A $38,633.02; customer-funding cost $34.23; capex $43,741.44; working-capital investment $612.29; other reinvestment $979.66; net investment $6,700.37; and owner cash $9,039.37. Explicit PV is $(38,224.39), terminal PV $65,244.37 and value is **$89.596334/share**, rounded to **$89.60**.

### O2 — Contracted build

| Period end | Revenue | D&A | Customer-funding cost | Debt interest | Net income | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash | Ending IC | Ending debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 11,366.00 | 6,601.87 | 171.16 | 638.59 | (3,319.85) | 42,500.00 | (8,524.50) | 284.15 | 20,168.34 | **(10,809.29)** | (9,866.09) | 51,870.68 | 34,359.14 |
| 2028-11-15 | 21,715.00 | 15,683.24 | 431.37 | 1,803.86 | (9,341.03) | 44,000.00 | (4,343.00) | 434.30 | 17,798.61 | **(15,950.48)** | (13,288.31) | 76,278.74 | 52,157.76 |
| 2029-11-15 | 33,025.00 | 22,789.91 | 563.93 | 2,999.07 | (12,482.41) | 38,000.00 | (1,651.25) | 495.38 | 10,248.48 | **(16,288.14)** | (12,385.56) | 90,332.96 | 62,406.24 |
| 2030-11-15 | 41,310.00 | 28,683.24 | 614.34 | 3,744.37 | (15,196.03) | 30,000.00 | 0.00 | 495.72 | 1,321.68 | **(15,686.83)** | (10,887.47) | 92,145.44 | 63,727.92 |
| 2031-11-15 | 47,220.00 | 33,363.24 | 614.34 | 3,983.00 | (17,467.09) | 24,000.00 | 7,083.00 | 472.20 | (1,318.44) | **(16,977.49)** | (10,755.07) | 90,337.41 | 62,409.48 |
| 2032-11-15 | 48,980.00 | 30,806.60 | 398.13 | 3,994.21 | (14,333.46) | 18,000.00 | 5,877.60 | 391.84 | (4,766.97) | **(12,563.27)** | (7,264.24) | 83,800.24 | 57,642.51 |
| 2033-11-15 | 49,540.00 | 25,457.13 | 218.72 | 3,689.12 | (8,657.26) | 17,000.00 | 3,963.20 | 346.78 | (3,024.15) | **(7,534.25)** | (3,976.27) | 79,653.09 | 54,618.36 |
| 2034-11-15 | 50,192.50 | 21,843.80 | 97.75 | 3,495.58 | (4,607.24) | 17,000.00 | 3,011.55 | 301.16 | (1,116.49) | **(4,192.63)** | (2,019.62) | 78,121.99 | 53,501.87 |
| 2035-11-15 | 50,537.50 | 19,480.47 | 5.82 | 3,424.12 | (2,139.50) | 18,500.00 | 3,032.25 | 252.69 | 1,680.44 | **(2,763.52)** | (1,215.05) | 80,426.46 | 55,182.32 |
| 2036-11-15 | 51,347.50 | 18,419.13 | 0.00 | 3,531.67 | (795.63) | 19,100.00 | 256.74 | 256.74 | 870.93 | **(1,119.05)** | (449.08) | 81,620.80 | 56,053.24 |

Terminal revenue is $52,887.93; D&A $18,971.71; capex $19,099.01; working-capital and other reinvestment are each $264.44; net investment is $656.19; and owner cash is $(946.98). Explicit PV is $(72,106.78), terminal PV $(5,793.17), and unfloored value is **$(232.049411)/share**. Reported value remains **$0**.

### O3 — Capacity trap

| Period end | Revenue | D&A | Customer-funding cost | Debt interest | Net income | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | PV owner cash | Ending IC | Ending debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 9,720.00 | 5,951.87 | 171.16 | 638.59 | (4,526.01) | 35,000.00 | (8,748.00) | 194.40 | 14,944.83 | **(10,075.72)** | (9,196.53) | 44,707.43 | 29,135.63 |
| 2028-11-15 | 18,940.00 | 13,343.24 | 438.19 | 1,529.62 | (10,481.35) | 32,000.00 | (5,682.00) | 378.80 | 9,737.56 | **(14,097.35)** | (11,744.47) | 58,060.99 | 38,873.18 |
| 2029-11-15 | 29,390.00 | 18,283.24 | 611.63 | 2,235.21 | (13,488.67) | 25,000.00 | (2,939.00) | 587.80 | 3,183.41 | **(14,670.82)** | (11,155.74) | 62,426.55 | 42,056.60 |
| 2030-11-15 | 35,840.00 | 22,009.91 | 701.34 | 2,523.40 | (16,453.84) | 18,000.00 | (716.80) | 645.12 | (2,976.33) | **(15,348.59)** | (10,652.72) | 58,344.97 | 39,080.26 |
| 2031-11-15 | 37,200.00 | 24,609.91 | 723.22 | 2,442.52 | (19,294.04) | 12,000.00 | 8,184.00 | 558.00 | (2,820.52) | **(18,246.65)** | (11,559.07) | 54,477.06 | 36,259.74 |
| 2032-11-15 | 36,100.00 | 20,573.27 | 473.41 | 2,320.62 | (15,425.30) | 6,000.00 | 7,220.00 | 433.20 | (5,046.19) | **(13,551.42)** | (7,835.61) | 47,556.99 | 31,213.56 |
| 2033-11-15 | 34,100.00 | 14,790.47 | 253.02 | 1,997.67 | (9,470.95) | 6,000.00 | 5,456.00 | 341.00 | (2,182.87) | **(8,660.36)** | (4,570.58) | 44,563.53 | 29,030.69 |
| 2034-11-15 | 33,100.00 | 11,357.13 | 86.48 | 1,857.96 | (5,556.18) | 7,000.00 | 3,972.00 | 231.70 | (111.89) | **(5,514.63)** | (2,656.44) | 44,410.09 | 28,918.80 |
| 2035-11-15 | 33,500.00 | 9,173.80 | 0.00 | 1,850.80 | (2,951.10) | 7,500.00 | 1,675.00 | 167.50 | 123.02 | **(2,996.79)** | (1,317.61) | 44,578.79 | 29,041.82 |
| 2036-11-15 | 34,090.00 | 8,125.80 | 0.00 | 1,858.68 | (1,530.16) | 8,100.00 | 34.09 | 102.27 | 80.62 | **(1,560.10)** | (626.08) | 44,689.35 | 29,122.44 |

Terminal revenue is $34,430.90; D&A $8,207.06; capex $8,110.37; working-capital investment $34.43; other reinvestment $103.29; net investment $41.03; and owner cash $(1,543.14). Explicit PV is $(71,314.86), terminal PV $(7,234.56), and unfloored value is **$(234.040436)/share**. Reported value remains **$0**.

### O4 — Delivery break

The PP&E reclassification adds $2.25 million to gross recovery and $0.225 million to wind-down cost. After six-month discounting, unfloored value improves by **$0.005931/share [D]**, from $(45.424912) to **$(45.418981)**. Both round to $(45.42), and reported common value remains **$0**.

## Review change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| **V1** | O1 | 24% → 24% | $89.62 → **$89.60** |
| **V1** | O2 | 46% → 46% | $0 → **$0**; unfloored $(232.02) → $(232.05) |
| **V1** | O3 | 22% → 22% | $0 → **$0**; unfloored $(234.02) → $(234.04) |
| **V1** | O4 | 8% → 8% | $0 → **$0**; unfloored remains $(45.42) after rounding |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | **Platform scale** | **24%** | **$89.60** |
| **O2** | **Contracted build** | **46%** | **$0.00** |
| **O3** | **Capacity trap** | **22%** | **$0.00** |
| **O4** | **Delivery break** | **8%** | **$0.00** |

**Weighted fair value: $21.50 per share.**

Full-precision calculation is `0.24 × 89.596334 = 21.503120`; using the displayed outcome values gives `0.24 × 89.60 = 21.504`. Both round to **$21.50**. Probabilities sum to **1.0000000000**.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **V1** | Calculation error | Refute subtracted $177.35m of stub total D&A from PP&E but retained the full September in-service net balance, thereby assigning the reduction to WIP. It also used $354.7m total D&A where Note 7 reports $344.7m property depreciation; the $10.0m difference is amortization. Allocate $172.35m stub property depreciation to in-service PP&E, $5.0m amortization to other invested capital, and leave WIP at September WIP plus stub capex. | Confirmed | **Yes** | O1 **$(0.02)**; O2 **$0 reported** (unfloored $(0.03)); O3 **$0 reported** (unfloored $(0.02)); O4 **$0 reported** (unfloored +$0.01); weighted **$(0.01)**. |

```json
[
  {"name": "Platform scale", "probability": 0.24, "fair_value": 89.60},
  {"name": "Contracted build", "probability": 0.46, "fair_value": 0.00},
  {"name": "Capacity trap", "probability": 0.22, "fair_value": 0.00},
  {"name": "Delivery break", "probability": 0.08, "fair_value": 0.00}
]
```