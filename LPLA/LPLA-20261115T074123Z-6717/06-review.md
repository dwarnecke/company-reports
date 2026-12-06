# LPLA — Review

One small timing formula error is fixed. Refute rolled all September 30 client assets through the 46-day stub but applied Commonwealth’s 17% attrition to its unrolled September balance. Applying the haircut at the expected November 14 conversion lowers the weighted fair value from **$368.52 to $368.42 per share**.

Compare made no applied changes. Probabilities, outcome definitions and names remain unchanged.

## Source and correction check

The primary evidence supports Refute’s finding:

- LPL reported $2,564.6 billion of September 30 client assets, including assets held by Commonwealth’s third-party custodian. Source fact: LPL Financial Holdings Inc., [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1397911/000162828026068226/lpla-20260930.htm), MD&A “Key Performance Metrics,” pp. 3–4, especially table and footnote 2.
- Commonwealth’s approximately $340 billion was stated as of September 30 assuming 100% retention; management expected approximately 83% retention and onboarding on November 14. Source facts and management forward statements: LPL Financial, [Q3 2026 Investor Presentation](https://investor.lpl.com/static-files/e0ebb41e-5203-402e-9d39-2641a320637d), p. 31, “Acquisition of Commonwealth Financial Network.”
- Sources reopened November 15, 2026 at approximately 03:10 CST.

The model’s 4.5% NNA and 3% market stub assumptions remain judgments. Given those recorded inputs, the corrected calculation is:

```text
46-day stub factor
= 1 + (4.5% + 3.0%) × 46 / 365
= 1.0094520547945205

Valuation-date assets before retention haircut
= $2,564,600.000m × 1.0094520547945205
= $2,588,840.740m

September Commonwealth loss
= $340,000.000m × (1 − 83%)
= $57,800.000m

Loss rolled to conversion
= $57,800.000m × 1.0094520547945205
= $58,346.329m

Final opening assets
= $2,588,840.740m − $58,346.329m
= $2,530,494.411m

Reduction from Refute opening assets
= $2,530,494.411m − $2,531,040.740m
= −$546.329m
```

## Recalculation results

Each schedule was independently rebuilt from its drivers using decimal arithmetic. Cash is received at each period end; periods end November 15 in 2027–2036. Terminal value remains based on period 10 and 3% growth.

| ID | Refute exact value | Review exact value | Review effect | Final value |
|---|---:|---:|---:|---:|
| O1 | $528.066319 | $527.939592 | −$0.126727 | **$527.94** |
| O2 | $376.288896 | $376.194729 | −$0.094167 | **$376.19** |
| O3 | $287.116357 | $287.040169 | −$0.076188 | **$287.04** |
| O4 | $132.639738 | $132.596301 | −$0.043437 | **$132.60** |
| O5 | $0.000000 | $0.000000 | $0.000000 | **$0.00** |
| **Weighted** | **$368.516300** | **$368.423709** | **−$0.092592** | **$368.42** |

Effects are calculated from unrounded schedules, so an effect can differ by one cent from subtracting separately rounded endpoint values.

## Corrected schedules

USD millions except per-share values. Calculations use unrounded amounts.

### O1 — Scaled flywheel

| P | End | Assets | Revenue | GP | EBIT | Interest | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 2,834,153.74 | 23,212.42 | 7,242.28 | 2,896.91 | 418.66 | 1,821.51 |
| 2 | 2028-11-15 | 3,202,593.73 | 26,338.68 | 8,270.34 | 3,390.84 | 443.20 | 2,172.41 |
| 3 | 2029-11-15 | 3,650,956.85 | 29,821.62 | 9,423.63 | 3,910.81 | 461.07 | 2,545.90 |
| 4 | 2030-11-15 | 4,143,836.02 | 33,581.34 | 10,678.87 | 4,378.34 | 488.12 | 2,878.76 |
| 5 | 2031-11-15 | 4,641,096.35 | 37,335.96 | 11,947.51 | 4,779.00 | 508.80 | 3,168.49 |
| 6 | 2032-11-15 | 5,128,411.46 | 41,062.46 | 13,139.99 | 5,190.30 | 537.12 | 3,457.31 |
| 7 | 2033-11-15 | 5,589,968.49 | 44,548.27 | 14,255.45 | 5,559.62 | 564.38 | 3,716.46 |
| 8 | 2034-11-15 | 6,009,216.13 | 47,846.64 | 15,310.92 | 5,894.71 | 591.84 | 3,950.63 |
| 9 | 2035-11-15 | 6,309,676.94 | 50,430.47 | 16,137.75 | 6,132.34 | 618.16 | 4,108.07 |
| 10 | 2036-11-15 | 6,530,515.63 | 52,163.28 | 16,692.25 | 6,259.59 | 641.59 | 4,185.41 |

| P | D&A | Capex | WC | Loan cash | Loan amort. | Other | Net investment | Borrowing | Owner cash | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 869.07 | 941.50 | 217.27 | 1,013.92 | 724.23 | 217.27 | 796.65 | 462.91 | 1,487.77 | 1,357.95 |
| 2 | 909.74 | 992.44 | 248.11 | 1,075.14 | 785.68 | 248.11 | 868.39 | 504.59 | 1,808.62 | 1,506.76 |
| 3 | 942.36 | 1,036.60 | 282.71 | 1,130.84 | 848.13 | 235.59 | 895.25 | 520.20 | 2,170.86 | 1,650.73 |
| 4 | 961.10 | 1,067.89 | 320.37 | 1,174.68 | 854.31 | 266.97 | 1,014.49 | 589.49 | 2,453.75 | 1,703.03 |
| 5 | 955.80 | 955.80 | 358.43 | 1,194.75 | 836.33 | 238.95 | 955.80 | 555.38 | 2,768.07 | 1,753.55 |
| 6 | 1,051.20 | 1,051.20 | 328.50 | 1,182.60 | 854.10 | 262.80 | 919.80 | 534.46 | 3,071.97 | 1,776.25 |
| 7 | 1,140.44 | 1,168.95 | 285.11 | 1,211.71 | 855.33 | 256.60 | 926.60 | 538.42 | 3,328.27 | 1,756.53 |
| 8 | 1,224.87 | 1,270.81 | 275.60 | 1,224.87 | 888.03 | 229.66 | 888.03 | 516.01 | 3,578.61 | 1,723.84 |
| 9 | 1,291.02 | 1,355.57 | 225.93 | 1,210.33 | 903.71 | 193.65 | 790.75 | 459.48 | 3,776.80 | 1,660.56 |
| 10 | 1,335.38 | 1,418.84 | 166.92 | 1,168.46 | 918.07 | 166.92 | 667.69 | 387.97 | 3,905.69 | 1,567.39 |

### O2 — Competitive balance

| P | End | Assets | Revenue | GP | EBIT | Interest | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 2,783,543.85 | 22,456.10 | 6,961.39 | 2,680.14 | 426.56 | 1,656.38 |
| 2 | 2028-11-15 | 3,075,815.96 | 24,869.31 | 7,734.35 | 3,016.40 | 453.87 | 1,888.59 |
| 3 | 2029-11-15 | 3,398,776.63 | 27,496.27 | 8,578.84 | 3,345.75 | 476.43 | 2,117.56 |
| 4 | 2030-11-15 | 3,721,660.41 | 30,028.68 | 9,398.98 | 3,618.61 | 509.45 | 2,300.78 |
| 5 | 2031-11-15 | 4,038,001.55 | 32,373.11 | 10,165.16 | 3,862.76 | 533.92 | 2,470.00 |
| 6 | 2032-11-15 | 4,340,851.66 | 34,579.39 | 10,892.51 | 4,117.37 | 567.70 | 2,637.40 |
| 7 | 2033-11-15 | 4,623,007.02 | 36,709.14 | 11,563.38 | 4,336.27 | 598.97 | 2,780.55 |
| 8 | 2034-11-15 | 4,877,272.41 | 38,604.31 | 12,160.36 | 4,499.33 | 627.62 | 2,884.43 |
| 9 | 2035-11-15 | 5,072,363.30 | 40,114.40 | 12,636.04 | 4,612.15 | 653.71 | 2,949.04 |
| 10 | 2036-11-15 | 5,224,534.20 | 41,187.59 | 12,974.09 | 4,670.67 | 675.09 | 2,976.71 |

| P | D&A | Capex | WC | Loan cash | Loan amort. | Other | Net investment | Borrowing | Owner cash | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 835.37 | 904.98 | 208.84 | 1,044.21 | 661.33 | 208.84 | 870.17 | 505.63 | 1,291.83 | 1,179.11 |
| 2 | 850.78 | 928.12 | 232.03 | 1,160.15 | 696.09 | 232.03 | 1,005.47 | 584.24 | 1,467.36 | 1,222.46 |
| 3 | 857.88 | 943.67 | 257.37 | 1,201.04 | 729.20 | 257.37 | 1,072.35 | 623.11 | 1,668.31 | 1,268.59 |
| 4 | 892.90 | 939.90 | 281.97 | 1,268.86 | 751.92 | 281.97 | 1,127.88 | 655.37 | 1,828.27 | 1,268.91 |
| 5 | 914.86 | 914.86 | 304.95 | 1,321.47 | 813.21 | 304.95 | 1,118.17 | 649.73 | 2,001.56 | 1,267.97 |
| 6 | 980.33 | 980.33 | 272.31 | 1,307.10 | 849.62 | 304.99 | 1,034.79 | 601.28 | 2,203.89 | 1,274.32 |
| 7 | 1,017.58 | 1,040.70 | 231.27 | 1,271.97 | 867.25 | 289.08 | 948.20 | 550.97 | 2,383.32 | 1,257.82 |
| 8 | 1,033.63 | 1,094.43 | 218.89 | 1,216.04 | 875.55 | 243.21 | 863.39 | 501.68 | 2,522.72 | 1,215.22 |
| 9 | 1,048.79 | 1,111.97 | 176.90 | 1,137.24 | 859.25 | 189.54 | 707.62 | 411.17 | 2,652.60 | 1,166.28 |
| 10 | 1,037.93 | 1,102.80 | 129.74 | 1,037.93 | 843.32 | 129.74 | 518.96 | 301.55 | 2,759.30 | 1,107.33 |

### O3 — Recruiting treadmill

| P | End | Assets | Revenue | GP | EBIT | Interest | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 2,783,543.85 | 22,388.65 | 6,828.54 | 2,492.42 | 450.26 | 1,500.99 |
| 2 | 2028-11-15 | 3,061,898.24 | 24,516.25 | 7,452.94 | 2,683.06 | 497.28 | 1,610.92 |
| 3 | 2029-11-15 | 3,368,088.06 | 26,844.66 | 8,133.93 | 2,887.55 | 541.24 | 1,731.58 |
| 4 | 2030-11-15 | 3,688,056.43 | 29,322.72 | 8,855.46 | 3,099.41 | 596.58 | 1,852.10 |
| 5 | 2031-11-15 | 4,019,981.51 | 31,882.08 | 9,596.51 | 3,310.79 | 642.12 | 1,980.16 |
| 6 | 2032-11-15 | 4,341,580.03 | 34,561.12 | 10,368.34 | 3,525.23 | 691.47 | 2,105.49 |
| 7 | 2033-11-15 | 4,645,490.63 | 36,996.77 | 11,099.03 | 3,773.67 | 740.17 | 2,256.93 |
| 8 | 2034-11-15 | 4,924,220.07 | 39,235.81 | 11,770.74 | 3,943.20 | 785.83 | 2,352.24 |
| 9 | 2035-11-15 | 5,121,188.87 | 41,018.75 | 12,305.63 | 4,060.86 | 825.37 | 2,410.44 |
| 10 | 2036-11-15 | 5,274,824.53 | 42,277.12 | 12,683.14 | 4,122.02 | 857.01 | 2,432.43 |

| P | D&A | Capex | WC | Loan cash | Loan amort. | Other | Net investment | Borrowing | Owner cash | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 819.42 | 887.71 | 204.86 | 1,297.42 | 614.57 | 204.86 | 1,160.85 | 674.53 | 1,014.67 | 926.13 |
| 2 | 819.82 | 894.35 | 223.59 | 1,490.59 | 708.03 | 223.59 | 1,304.26 | 757.86 | 1,064.52 | 886.85 |
| 3 | 854.06 | 894.73 | 244.02 | 1,626.79 | 813.39 | 244.02 | 1,342.10 | 779.85 | 1,169.32 | 889.16 |
| 4 | 885.55 | 885.55 | 265.66 | 1,682.54 | 885.55 | 265.66 | 1,328.32 | 771.84 | 1,295.62 | 899.23 |
| 5 | 959.65 | 863.69 | 287.90 | 1,823.34 | 863.69 | 287.90 | 1,439.48 | 836.43 | 1,377.11 | 872.39 |
| 6 | 1,016.10 | 933.15 | 259.21 | 1,866.30 | 933.15 | 311.05 | 1,420.46 | 825.38 | 1,510.41 | 873.34 |
| 7 | 1,054.41 | 998.91 | 221.98 | 1,886.84 | 998.91 | 277.48 | 1,331.88 | 773.91 | 1,698.96 | 896.64 |
| 8 | 1,059.37 | 1,059.37 | 211.87 | 1,765.61 | 1,059.37 | 235.41 | 1,153.53 | 670.28 | 1,868.99 | 900.31 |
| 9 | 1,045.98 | 1,082.90 | 172.28 | 1,661.26 | 1,132.12 | 184.58 | 922.92 | 536.28 | 2,023.79 | 889.81 |
| 10 | 1,014.65 | 1,078.07 | 126.83 | 1,521.98 | 1,204.90 | 126.83 | 634.16 | 368.49 | 2,166.76 | 869.54 |

### O4 — Service fracture

| P | End | Assets | Revenue | GP | EBIT | Interest | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 2,479,884.52 | 19,956.59 | 5,887.20 | 1,648.41 | 497.65 | 845.81 |
| 2 | 2028-11-15 | 2,455,085.68 | 19,828.01 | 5,551.84 | 999.33 | 566.23 | 319.20 |
| 3 | 2029-11-15 | 2,479,636.53 | 19,827.01 | 5,551.56 | 832.73 | 600.95 | 171.06 |
| 4 | 2030-11-15 | 2,554,025.63 | 20,311.27 | 5,788.71 | 1,041.97 | 592.55 | 332.57 |
| 5 | 2031-11-15 | 2,656,186.66 | 21,110.34 | 6,122.00 | 1,346.84 | 579.53 | 569.35 |
| 6 | 2032-11-15 | 2,775,715.06 | 22,095.87 | 6,518.28 | 1,629.57 | 579.63 | 780.11 |
| 7 | 2033-11-15 | 2,900,622.23 | 23,125.82 | 6,868.37 | 1,854.46 | 580.86 | 947.56 |
| 8 | 2034-11-15 | 3,016,647.12 | 24,125.78 | 7,189.48 | 2,084.95 | 590.50 | 1,113.37 |
| 9 | 2035-11-15 | 3,122,229.77 | 25,048.26 | 7,489.43 | 2,246.83 | 596.68 | 1,229.36 |
| 10 | 2036-11-15 | 3,215,896.66 | 25,880.68 | 7,764.20 | 2,406.90 | 609.00 | 1,339.44 |

| P | D&A | Capex | WC | Loan cash | Loan amort. | Other | Net investment | Borrowing | Owner cash | PV cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 794.77 | 588.72 | 0.00 | 353.23 | 588.72 | 1,177.44 | 735.90 | 427.61 | 537.52 | 490.61 |
| 2 | 666.22 | 444.15 | −55.52 | 222.07 | 499.67 | 999.33 | 444.15 | 258.08 | 133.13 | 110.91 |
| 3 | 610.67 | 388.61 | −55.52 | 166.55 | 444.12 | 777.22 | 222.06 | 129.03 | 78.03 | 59.33 |
| 4 | 578.87 | 405.21 | 0.00 | 231.55 | 405.21 | 694.65 | 347.32 | 201.82 | 187.06 | 129.83 |
| 5 | 550.98 | 428.54 | 61.22 | 367.32 | 428.54 | 612.20 | 489.76 | 284.58 | 364.17 | 230.70 |
| 6 | 554.05 | 488.87 | 65.18 | 456.28 | 423.69 | 521.46 | 554.05 | 321.94 | 548.00 | 316.86 |
| 7 | 549.47 | 549.47 | 68.68 | 480.79 | 412.10 | 412.10 | 549.47 | 319.28 | 717.36 | 378.60 |
| 8 | 575.16 | 596.73 | 71.89 | 503.26 | 416.99 | 287.58 | 467.32 | 271.54 | 917.59 | 442.01 |
| 9 | 599.15 | 629.11 | 74.89 | 524.26 | 419.41 | 149.79 | 359.49 | 208.89 | 1,078.76 | 474.30 |
| 10 | 621.14 | 659.96 | 77.64 | 543.49 | 427.03 | 77.64 | 310.57 | 180.46 | 1,209.33 | 485.32 |

### Terminal schedules

| Item | O1 | O2 | O3 | O4 |
|---|---:|---:|---:|---:|
| PV explicit cash | 16,456.59 | 12,228.01 | 8,903.38 | 3,118.47 |
| Terminal revenue | 53,728.18 | 42,423.22 | 43,545.43 | 26,657.10 |
| Terminal GP | 17,193.02 | 13,363.31 | 13,063.63 | 7,997.13 |
| Terminal EBIT | 6,447.38 | 4,810.79 | 4,245.68 | 2,479.11 |
| Terminal net income | 4,310.57 | 3,069.42 | 2,508.36 | 1,385.30 |
| Terminal D&A | 1,375.44 | 1,069.07 | 1,045.09 | 639.77 |
| Terminal capex | 1,461.41 | 1,135.88 | 1,110.41 | 679.76 |
| Terminal WC | 171.93 | 133.63 | 130.64 | 79.97 |
| Terminal loan cash | 1,203.51 | 1,069.07 | 1,567.64 | 559.80 |
| Terminal loan amortization | 945.62 | 868.62 | 1,241.04 | 439.84 |
| Terminal other reinvestment | 153.75 | 284.94 | 246.43 | 302.32 |
| Terminal net investment | 669.54 | 685.84 | 768.97 | 542.24 |
| Terminal borrowing | 389.05 | 398.52 | 446.82 | 315.08 |
| Terminal owner cash | 4,030.08 | 2,782.09 | 2,186.21 | 1,158.14 |
| Terminal value | 61,434.16 | 42,409.98 | 33,326.38 | 17,654.54 |
| PV terminal value | 24,654.13 | 17,019.54 | 13,374.20 | 7,084.94 |
| Excess assets | 162.76 | 162.76 | 162.76 | 162.76 |
| Equity value | 41,273.48 | 29,410.31 | 22,440.34 | 10,366.17 |
| Per share | **$527.94** | **$376.19** | **$287.04** | **$132.60** |

Every going-concern balance sheet reconciles within $0.000001 million.

### O5 — Funding break

| P | End | Assets | Revenue | GP | EBIT | Interest | NI | D&A | Capex | WC | Loan cash | Loan amort. | Other | Net investment | Borrowing | Owner cash | PV cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 1,973,785.64 | 16,086.71 | 4,504.28 | 225.21 | 631.94 | −406.73 | 792.75 | 360.34 | −135.13 | 90.09 | 360.34 | 900.86 | 63.06 | 0.00 | −469.79 | −428.80 |
| 2 | 2028-11-15 | 1,381,649.95 | 10,737.39 | 2,684.35 | −268.43 | 947.91 | −1,216.35 | 375.81 | 107.37 | −134.22 | 0.00 | 268.43 | 671.09 | 0.00 | 0.00 | −1,216.35 | −1,013.34 |

```text
PV of period 1–2 owner cash             ($1,442.13m)
Excess assets                               162.76m
Unfloored equity value                  ($1,279.37m)
Unfloored per share                       ($16.3648)
Reported value after equity floor             $0.00
```

## Integrity checks

- Probabilities sum to exactly **1.00**, within the required `1e-9`.
- Every outcome retains an ID, name, probability and value.
- The full-precision weighted calculation is:

```text
24% × $527.939592
+ 45% × $376.194729
+ 22% × $287.040169
+  7% × $132.596301
+  2% × $0
= $368.423709
= $368.42 per share
```

- Weighting the rounded table values gives $368.421900, also $368.42.
- The final JSON parses as a bare five-object array, contains exactly `name`, `probability` and `fair_value`, and matches the outcome table.
- Reproducible workings: [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/LPLA/LPLA-20261115T074123Z-6717/workings/06-review-final-check.ps1).

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| V1 | O1 | 24% → 24% | $528.07 → **$527.94** |
| V1 | O2 | 45% → 45% | $376.29 → **$376.19** |
| V1 | O3 | 22% → 22% | $287.12 → **$287.04** |
| V1 | O4 | 7% → 7% | $132.64 → **$132.60** |
| V1 | O5 | 2% → 2% | $0.00 → **$0.00** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scaled flywheel | 24% | **$527.94** |
| O2 | Competitive balance | 45% | **$376.19** |
| O3 | Recruiting treadmill | 22% | **$287.04** |
| O4 | Service fracture | 7% | **$132.60** |
| O5 | Funding break | 2% | **$0.00** |

**Weighted fair value: $368.42 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute rolled all September 30 assets through the 46-day stub but subtracted 17% of Commonwealth’s unrolled September balance. LPL’s presentation states approximately $340B at September 30 assuming 100% retention, approximately 83% expected retention, and November 14 onboarding. Applying the existing stub factor before the conversion haircut reduces opening assets by another $546.329M. | Confirmed | Yes | O1 −$0.13; O2 −$0.09; O3 −$0.08; O4 −$0.04; O5 $0.00; weighted **−$0.09**, estimate because the source retention and assets are approximate |

```json
[
  {"name": "Scaled flywheel", "probability": 0.24, "fair_value": 527.94},
  {"name": "Competitive balance", "probability": 0.45, "fair_value": 376.19},
  {"name": "Recruiting treadmill", "probability": 0.22, "fair_value": 287.04},
  {"name": "Service fracture", "probability": 0.07, "fair_value": 132.60},
  {"name": "Funding break", "probability": 0.02, "fair_value": 0.00}
]
```