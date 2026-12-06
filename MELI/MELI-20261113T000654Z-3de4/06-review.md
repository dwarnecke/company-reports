# MercadoLibre, Inc. — Review stage

The final model passes the review. All six outcome values, the applied Refute-stage effects, the probability total, the weighted value, and the final JSON reproduce.

One small transcription error was fixed: the below-operating-interest share is **66.587758%**, not 66.5855%. The model itself used the exact `$5,907m / $8,871m` calculation, so no outcome value changes.

All monetary schedule amounts below are USD millions unless stated otherwise. Filing amounts are sourced facts; TTM amounts, schedules, and valuations are derived. Forecast drivers and O6 recovery haircuts remain the previously disclosed judgments.

## Evidence recheck

The applied findings remain supported:

- MercadoLibre reported $2,964 million of operating-lease liabilities and $450 million of nine-month operating-lease cost, while finance-lease depreciation and interest were separately reported. Excluding operating leases from the model’s additional below-operating-income interest calculation therefore remains appropriate. [MercadoLibre, Q3 2026 Form 10-Q, Note 12, “Leases,” operating- and finance-lease tables](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).
- September 2026 net loans were $13,040 million: $17,884 million gross less a $4,844 million allowance. [MercadoLibre, Q3 2026 Form 10-Q, Note 4, “Loans receivable,” September 30, 2026 table](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).
- September 2025 net loans were $8,192 million: $7,810 million current plus $382 million noncurrent. [MercadoLibre, Q3 2025 Form 10-Q, consolidated balance sheet, current and noncurrent loans receivable](https://www.sec.gov/Archives/edgar/data/1099590/000109959025000051/meli-20250930.htm).
- The 2026 cash-flow statement separately reports $6,212 million used for changes in loans receivable and a $3,862 million provision for doubtful accounts already included in earnings. [MercadoLibre, Q3 2026 Form 10-Q, consolidated cash flows and income statement](https://www.sec.gov/Archives/edgar/data/1099590/000109959026000029/meli-20260930.htm).

The relevant filings were reopened November 12, 2026, 19:36–19:40 CST.

## Corrected baseline check

`TTM = FY2025 + 9M 2026 − 9M 2025`.

| Line | FY2025 | 9M 2026 | 9M 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 28,893 | 29,764 | 20,134 | **38,523** |
| Net income attributable to common | 1,997 | 1,331 | 1,438 | **1,890** |
| D&A | 818 | 844 | 580 | **1,082** |
| Capex | 1,327 | 1,215 | 900 | **1,642** |
| Core working-capital investment | 602 | 1,472 | 550 | **1,524** |
| Loan cash-flow movement | 6,659 | 6,212 | 4,586 | **8,285** |
| Net borrowing | 2,962 | 3,860 | 1,563 | **5,259** |

Derived net-loan investment:

`$13,040m − $8,192m = $4,848m`

Derived conversion applied to the forecast loan driver:

`$4,848m / $8,285m = 58.515389%`

Corrected TTM owner cash:

`$1,890m + $1,082m − $1,642m − $1,524m − $4,848m + $5,259m = $217m`

## Timing and constants

- Valuation date: November 12, 2026.
- Period 1: 49 days of Q4 2026, Q1–Q3 2027, and 43 days of Q4 2027.
- Subsequent periods end each November 12 through 2036.
- Equity hurdle: `r = 5.10% + 4.41% = 9.51%`. The terms remain the November 12, 2026 Treasury ten-year nominal par yield and Damodaran’s November 1, 2026 implied ERP.
- Terminal growth: 3.00%.
- Diluted shares: 50.696914 million.
- Excess assets: $4,626 million.
- Financing share: `L = $8,871m / $12,445m = 71.281639%`.
- Corrected below-operating-interest share: `$5,907m / $8,871m = 66.587758%`.

## Applied-change reproduction

| ID | Original model | After R1 lease correction | Final after R2 loan correction |
|---|---:|---:|---:|
| O1 | $2,221.86 | $2,370.70 | **$2,627.56** |
| O2 | $1,975.12 | $2,165.02 | **$2,614.46** |
| O3 | $379.61 | $591.91 | **$1,005.91** |
| O4 | $737.48 | $781.75 | **$827.77** |
| O5 | $165.22 | $209.69 | **$230.67** |
| O6 | $0.00 | $0.00 | **$0.00** |
| Probability-weighted | $1,110.50 | $1,259.22 | **$1,539.87** |

Using full-precision schedules:

- R1 effect: `+$148.714372` per share.
- R2 effect after R1: `+$280.656264` per share.
- Total effect: `+$429.370636` per share.

## Reprinted changed schedules

Only O1–O5 changed during Refute. Owner cash follows:

`NI + D&A − capex − working capital − other reinvestment + net borrowing`.

### O1 — Ecosystem compounding

| P | End date | Revenue | NI | D&A | Capex | WC | Net-loan investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 52,287.0 | 2,406.8 | 1,568.6 | 2,352.9 | 1,307.2 | 4,895.3 | 2,161.2 | 3,031.4 | 1,185.5 |
| 2 | 2028-11-12 | 63,791.4 | 3,463.2 | 1,913.7 | 2,743.0 | 1,275.8 | 5,225.9 | 2,307.2 | 3,145.1 | 2,196.1 |
| 3 | 2029-11-12 | 75,735.5 | 4,916.4 | 2,196.3 | 3,029.4 | 1,287.5 | 5,761.2 | 2,543.5 | 3,324.6 | 3,576.9 |
| 4 | 2030-11-12 | 88,218.7 | 6,656.0 | 2,470.1 | 3,352.3 | 1,323.3 | 6,194.6 | 2,734.8 | 3,521.5 | 5,237.2 |
| 5 | 2031-11-12 | 100,789.1 | 8,289.0 | 2,721.3 | 3,628.4 | 1,310.3 | 6,487.5 | 2,864.1 | 3,622.2 | 6,829.6 |
| 6 | 2032-11-12 | 112,907.1 | 10,032.7 | 2,935.6 | 3,838.8 | 1,354.9 | 7,267.5 | 3,208.5 | 3,896.7 | 8,462.8 |
| 7 | 2033-11-12 | 125,128.8 | 12,001.8 | 3,253.3 | 4,129.3 | 1,376.4 | 8,054.2 | 3,555.8 | 4,140.1 | 10,333.8 |
| 8 | 2034-11-12 | 137,177.6 | 13,623.2 | 3,429.4 | 4,389.7 | 1,371.8 | 8,829.7 | 3,898.2 | 4,441.0 | 11,834.0 |
| 9 | 2035-11-12 | 147,357.0 | 15,119.8 | 3,683.9 | 4,568.1 | 1,473.6 | 9,484.9 | 4,187.5 | 4,665.5 | 13,240.2 |
| 10 | 2036-11-12 | 153,997.1 | 15,722.2 | 3,849.9 | 4,619.9 | 1,540.0 | 9,912.3 | 4,376.2 | 4,766.0 | 13,802.0 |

### O2 — Financial franchise

| P | End date | Revenue | NI | D&A | Capex | WC | Net-loan investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 51,913.1 | 2,349.2 | 1,557.4 | 2,232.3 | 1,038.3 | 5,467.9 | 2,414.0 | 2,941.9 | 1,164.0 |
| 2 | 2028-11-12 | 64,086.1 | 3,483.1 | 1,922.6 | 2,627.5 | 961.3 | 7,125.0 | 2,594.8 | 3,037.4 | 2,259.4 |
| 3 | 2029-11-12 | 77,640.8 | 5,055.7 | 2,251.6 | 2,950.3 | 931.7 | 9,086.4 | 3,121.9 | 3,387.5 | 3,690.9 |
| 4 | 2030-11-12 | 92,195.1 | 6,982.0 | 2,581.5 | 3,226.8 | 922.0 | 11,329.1 | 4,531.7 | 4,347.4 | 5,230.5 |
| 5 | 2031-11-12 | 107,271.4 | 8,841.3 | 2,896.3 | 3,432.7 | 858.2 | 13,181.8 | 5,272.7 | 4,752.5 | 6,926.6 |
| 6 | 2032-11-12 | 122,140.1 | 10,860.2 | 3,175.6 | 3,664.2 | 732.8 | 15,008.9 | 6,003.5 | 5,150.1 | 8,785.3 |
| 7 | 2033-11-12 | 136,045.5 | 12,538.7 | 3,401.1 | 3,809.3 | 680.2 | 16,717.6 | 6,687.0 | 5,542.4 | 10,305.8 |
| 8 | 2034-11-12 | 148,881.1 | 14,198.9 | 3,722.0 | 4,019.8 | 744.4 | 18,294.9 | 7,317.9 | 5,959.2 | 11,798.0 |
| 9 | 2035-11-12 | 159,285.9 | 15,684.4 | 3,982.1 | 4,141.4 | 796.4 | 19,573.4 | 7,829.4 | 6,262.1 | 13,161.4 |
| 10 | 2036-11-12 | 166,546.6 | 16,285.5 | 4,163.7 | 4,163.7 | 832.7 | 20,465.6 | 8,186.3 | 6,428.9 | 13,695.4 |

### O3 — Reinvestment equilibrium

| P | End date | Revenue | NI | D&A | Capex | WC | Net-loan investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 50,806.2 | 2,142.5 | 1,524.2 | 2,438.7 | 1,778.2 | 5,945.9 | 2,625.0 | 3,790.6 | 615.4 |
| 2 | 2028-11-12 | 60,508.5 | 2,708.9 | 1,875.8 | 2,904.4 | 1,815.3 | 7,435.4 | 3,282.6 | 4,367.1 | 949.5 |
| 3 | 2029-11-12 | 70,760.5 | 3,361.0 | 2,193.6 | 3,325.7 | 1,769.0 | 8,695.2 | 3,838.8 | 4,804.4 | 1,425.4 |
| 4 | 2030-11-12 | 81,228.7 | 4,080.2 | 2,518.1 | 3,736.5 | 1,787.0 | 9,981.6 | 4,406.7 | 5,283.5 | 1,951.5 |
| 5 | 2031-11-12 | 91,503.0 | 4,778.4 | 2,745.1 | 4,117.6 | 1,830.1 | 11,244.1 | 4,964.1 | 5,821.4 | 2,433.1 |
| 6 | 2032-11-12 | 101,951.6 | 5,519.9 | 3,058.5 | 4,485.9 | 1,835.1 | 12,528.1 | 5,531.0 | 6,268.1 | 2,994.6 |
| 7 | 2033-11-12 | 111,825.0 | 6,298.7 | 3,354.7 | 4,808.5 | 1,789.2 | 13,741.3 | 6,066.6 | 6,636.0 | 3,625.2 |
| 8 | 2034-11-12 | 120,721.4 | 7,058.3 | 3,621.6 | 5,070.3 | 1,810.8 | 14,834.5 | 6,549.3 | 6,991.8 | 4,241.4 |
| 9 | 2035-11-12 | 127,633.9 | 7,625.2 | 3,829.0 | 5,233.0 | 1,914.5 | 15,684.0 | 6,924.3 | 7,301.2 | 4,683.7 |
| 10 | 2036-11-12 | 132,363.3 | 8,054.8 | 3,970.9 | 5,294.5 | 1,985.4 | 16,265.1 | 7,180.8 | 7,477.4 | 5,042.3 |

### O4 — Credit retrenchment

| P | End date | Revenue | NI | D&A | Capex | WC | Net-loan investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 46,348.4 | 966.5 | 1,390.5 | 1,622.2 | 927.0 | (2,712.1) | (1,197.4) | (27.5) | 977.6 |
| 2 | 2028-11-12 | 47,838.7 | 649.7 | 1,435.2 | 1,530.8 | 717.6 | (2,239.4) | (111.0) | 500.6 | 448.0 |
| 3 | 2029-11-12 | 50,598.1 | 1,244.5 | 1,517.9 | 1,517.9 | 506.0 | (1,184.3) | 39.0 | 388.5 | 1,087.9 |
| 4 | 2030-11-12 | 54,818.6 | 1,959.4 | 1,644.6 | 1,534.9 | 274.1 | — | 690.4 | 609.4 | 1,713.9 |
| 5 | 2031-11-12 | 60,515.7 | 2,520.4 | 1,815.5 | 1,633.9 | 302.6 | 354.1 | 265.6 | 275.6 | 2,409.3 |
| 6 | 2032-11-12 | 66,811.5 | 3,130.2 | 2,004.3 | 1,803.9 | 334.1 | 781.9 | 586.4 | 513.3 | 2,923.4 |
| 7 | 2033-11-12 | 72,944.8 | 3,589.6 | 2,188.3 | 2,042.5 | 364.7 | 1,280.5 | 960.4 | 840.6 | 3,251.0 |
| 8 | 2034-11-12 | 78,673.9 | 3,987.3 | 2,360.2 | 2,281.5 | 393.4 | 1,841.5 | 1,381.1 | 1,208.8 | 3,500.3 |
| 9 | 2035-11-12 | 83,018.4 | 4,314.1 | 2,490.6 | 2,490.6 | 415.1 | 2,428.9 | 1,821.7 | 1,594.4 | 3,671.7 |
| 10 | 2036-11-12 | 85,929.2 | 4,497.8 | 2,577.9 | 2,577.9 | 429.6 | 2,514.1 | 1,885.6 | 1,650.3 | 3,832.9 |

### O5 — Ecosystem erosion

| P | End date | Revenue | NI | D&A | Capex | WC | Net-loan investment | Other reinvestment | Net borrowing | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 40,782.0 | 1,125.2 | 1,223.5 | 1,549.7 | 407.8 | — | — | 523.3 | 914.4 |
| 2 | 2028-11-12 | 39,800.8 | 633.2 | 1,194.0 | 1,432.8 | 199.0 | — | 763.0 | 856.0 | 288.4 |
| 3 | 2029-11-12 | 39,640.5 | 308.9 | 1,189.2 | 1,387.4 | — | 232.0 | 779.6 | 697.0 | 28.1 |
| 4 | 2030-11-12 | 40,077.8 | 295.3 | 1,202.3 | 1,402.7 | — | 351.8 | 874.7 | 766.3 | (13.5) |
| 5 | 2031-11-12 | 40,924.0 | 436.1 | 1,227.7 | 1,432.3 | — | 478.9 | 287.4 | 350.7 | 294.8 |
| 6 | 2032-11-12 | 41,789.2 | 592.6 | 1,253.7 | 1,462.6 | — | 538.0 | 322.8 | 379.0 | 439.9 |
| 7 | 2033-11-12 | 42,674.0 | 664.2 | 1,280.2 | 1,493.6 | — | 599.3 | 359.6 | 408.4 | 499.7 |
| 8 | 2034-11-12 | 43,578.7 | 769.8 | 1,307.4 | 1,525.3 | — | 663.0 | 397.8 | 438.9 | 593.0 |
| 9 | 2035-11-12 | 44,285.0 | 840.8 | 1,328.5 | 1,550.0 | — | 673.8 | 404.3 | 446.0 | 661.1 |
| 10 | 2036-11-12 | 44,781.4 | 875.0 | 1,343.4 | 1,567.3 | — | 681.3 | 408.8 | 451.0 | 693.3 |

## Terminal and valuation check

| ID | Terminal revenue | Terminal NI | Terminal capex | Terminal WC | Terminal net-loan investment | Terminal owner cash | PV explicit cash | PV terminal | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 158,617.0 | 16,100.6 | 4,758.5 | 1,586.2 | 10,209.7 | 14,122.9 | 41,124.3 | 87,459.1 | 133,209.4 | **$2,627.56** |
| O2 | 171,543.0 | 16,642.5 | 4,288.6 | 857.7 | 21,079.6 | 13,974.7 | 41,378.0 | 86,541.1 | 132,545.2 | **$2,614.46** |
| O3 | 136,334.2 | 8,144.8 | 5,453.4 | 2,045.0 | 16,753.1 | 5,041.9 | 15,147.6 | 31,222.8 | 50,996.4 | **$1,005.91** |
| O4 | 88,507.1 | 4,600.5 | 2,655.2 | 442.5 | 2,589.5 | 3,915.6 | 13,090.9 | 24,248.4 | 41,965.4 | **$827.77** |
| O5 | 46,124.8 | 900.2 | 1,614.4 | — | 701.7 | 713.1 | 2,652.3 | 4,415.7 | 11,694.0 | **$230.67** |

Each operating balance sheet reconciled with a maximum residual below $0.000001 million.

O6 was independently recomputed using its previously disclosed year-two recovery mechanism. The unfloored result was negative $5.53 per share, so the common-equity floor remains **$0.00**.

The reproducible calculation is in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/MELI/MELI-20261113T000654Z-3de4/workings/06-review-final.ps1). It uses decimal arithmetic and begins with the successful known-value test `100 + 25 − 10 = 115`.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Ecosystem compounding | 27% | **$2,627.56** |
| O2 | Financial franchise | 14% | **$2,614.46** |
| O3 | Reinvestment equilibrium | 34% | **$1,005.91** |
| O4 | Credit retrenchment | 12% | **$827.77** |
| O5 | Ecosystem erosion | 10% | **$230.67** |
| O6 | Funding rupture | 3% | **$0.00** |

**Weighted fair value: $1,539.87**

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute displayed the forecast interest-bearing share as 66.5855%. The reproducible division is `$5,907m / $8,871m = 66.587758%`. The schedules already used the exact division, so this was a prose transcription error only. Corrected here from 66.5855% to 66.587758%. | Confirmed | Yes | O1–O6: $0.00; weighted: $0.00. |

```json
[
  {"name": "Ecosystem compounding", "probability": 0.27, "fair_value": 2627.56},
  {"name": "Financial franchise", "probability": 0.14, "fair_value": 2614.46},
  {"name": "Reinvestment equilibrium", "probability": 0.34, "fair_value": 1005.91},
  {"name": "Credit retrenchment", "probability": 0.12, "fair_value": 827.77},
  {"name": "Ecosystem erosion", "probability": 0.10, "fair_value": 230.67},
  {"name": "Funding rupture", "probability": 0.03, "fair_value": 0.00}
]
```