# NBIS review-stage report

## Review conclusion

The corrected O1–O4 schedules and their individual fair values reproduce exactly. The primary sources support applied findings R1 and R2, while the R3 sensitivity and R4 terminal-return corrections also reproduce.

Two small errors were fixed:

1. **Weighted-value rounding:** The prior $137.47 used hidden schedule precision. The final table and JSON contain values to cents, whose weighted sum is:

   `0.25 × $427.81 + 0.40 × $76.28 + 0.17 × $0 + 0.13 × $0 + 0.05 × $0 = $137.4645`

   Therefore, the final weighted fair value is **$137.46 per share**.

2. **Source locator:** R2 identified the H1 segment disclosure as Note 17. It is **Note 15, Information About Segments, pp. F-32–F-33**. The cited figures and valuation effect were otherwise correct.

No outcome value or probability changed.

## Applied-finding verification

### R1 — separate platform revenue

Nebius describes its AI-cloud segment as an integrated suite covering infrastructure, platform and the AI lifecycle. The disclosed $20–$25 million ACV/MW relates to core AI-cloud contracts; no separate platform-revenue line is disclosed. That supports removing the additional platform line from O2–O4 while retaining it in O1, where independent platform economics define the outcome. [Nebius, Q2 2026 shareholder letter, pp. 3–4](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094568/tm2622968d1_ex99-2.htm?output=1), re-opened November 11, 2026, 18:13 CST.

Independent sequential effects reproduce:

| Outcome | Before R1 | After R1 | R1 effect |
|---|---:|---:|---:|
| O1 | $457.34 | $457.34 | $0.00 |
| O2 | $99.06 | $87.16 | $(11.90) |
| O3, unfloored | $(42.03) | $(42.56) | $(0.53) |
| O4, unfloored | $(9.58) | $(13.21) | $(3.63) |

### R2 — Avride and TripleTen losses

H1 2026 segment results were:

| Segment | Revenue | Adjusted EBITDA |
|---|---:|---:|
| Nebius AI cloud | 964.6 | 459.7 |
| Avride | 1.9 | (74.2) |
| TripleTen | 21.6 | (19.8) |

The source is [Nebius H1 2026 unaudited statements, Note 15, pp. F-32–F-33](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm), re-opened November 11, 2026, 18:13 CST.

This supports rejecting the original assumption that the non-core businesses immediately earn core AI-cloud margins. Annualizing the disclosed losses in P1 and fading them to zero by P5 remains a labeled judgment rather than a company target.

Independent sequential effects reproduce:

| Outcome | After R1 | Final after R2 | R2 effect |
|---|---:|---:|---:|
| O1 | $457.34 | $427.81 | $(29.54) |
| O2 | $87.16 | $76.28 | $(10.88) |
| O3, unfloored | $(42.56) | $(49.19) | $(6.63) |
| O4, unfloored | $(13.21) | $(20.41) | $(7.20) |

### R3 and R4

The independent calculation reproduced:

| Outcome | P6 ratios through P10 and terminal | P10-to-terminal book RONIC |
|---|---:|---:|
| O1 | $366.46 | 8.5410% |
| O2 | $55.39 | 5.6654% |
| O3, unfloored | $(82.98) | 6.3715% |
| O4, unfloored | $(24.82) | 6.5987% |

Thus R3 and R4 remain valid calculation corrections with no representative-value effect.

## Recomputed changed schedules

Only O1–O4 were changed by R1 or R2. The baseline was not changed and is not reprinted. Periods end on November 11 of the stated year. `PV cash` discounts period-end owner cash at 9.39% using repeated decimal multiplication.

### O1 — Platform Breakout

| Period | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | PV cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027 | 8,450.0 | (242.1) | 2,197.0 | 16,055.0 | (2,112.5) | 10,322.7 | (1,665.0) | (1,522.0) |
| P2 2028 | 18,420.0 | 1,021.5 | 4,605.0 | 18,420.0 | (1,842.0) | 10,522.6 | (428.9) | (358.4) |
| P3 2029 | 31,200.0 | 3,688.6 | 7,176.0 | 21,840.0 | (1,560.0) | 11,516.6 | 2,101.2 | 1,605.2 |
| P4 2030 | 42,700.0 | 7,025.3 | 8,967.0 | 19,215.0 | 0.0 | 9,006.6 | 5,783.8 | 4,039.3 |
| P5 2031 | 50,050.0 | 9,423.4 | 10,010.0 | 17,517.5 | 250.3 | 6,818.0 | 8,483.7 | 5,416.2 |
| P6 2032 | 55,600.0 | 11,366.3 | 10,564.0 | 16,680.0 | 389.2 | 5,717.2 | 10,578.2 | 6,173.7 |
| P7 2033 | 59,425.0 | 12,938.4 | 10,696.5 | 16,044.8 | 475.4 | 5,118.2 | 12,233.0 | 6,526.6 |
| P8 2034 | 62,100.0 | 13,860.6 | 10,867.5 | 16,456.5 | 558.9 | 5,403.2 | 13,115.9 | 6,397.0 |
| P9 2035 | 63,747.5 | 14,457.6 | 10,837.1 | 16,574.4 | 637.5 | 5,602.5 | 13,685.4 | 6,101.8 |
| P10 2036 | 64,840.0 | 14,377.7 | 11,022.8 | 16,663.9 | 648.4 | 5,527.6 | 13,615.8 | 5,549.7 |
| Terminal | 66,785.2 | 14,664.4 | 11,353.5 | 17,163.8 | 667.9 | 5,693.4 | 13,879.6 | — |

PV explicit cash is $39,929.1 million; PV terminal value is $88,532.2 million; excess assets are $9,162.6 million. Recomputed value is **$427.807557**, or **$427.81 per share**.

### O2 — Contracted Scale

| Period | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | PV cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027 | 7,500.0 | (547.8) | 2,025.0 | 15,375.0 | (1,725.0) | 10,216.8 | (1,956.1) | (1,788.1) |
| P2 2028 | 14,345.0 | 110.2 | 3,729.7 | 15,062.3 | (1,147.6) | 8,951.2 | (1,123.6) | (939.0) |
| P3 2029 | 19,440.0 | 860.6 | 4,860.0 | 13,608.0 | (583.2) | 7,175.7 | (128.5) | (98.2) |
| P4 2030 | 22,215.0 | 1,465.0 | 5,331.6 | 11,107.5 | 0.0 | 5,076.2 | 765.3 | 534.5 |
| P5 2031 | 23,332.5 | 1,736.3 | 5,483.1 | 9,799.7 | 116.7 | 3,896.1 | 1,199.2 | 765.6 |
| P6 2032 | 24,370.0 | 1,991.7 | 5,605.1 | 9,016.9 | 170.6 | 3,148.4 | 1,557.7 | 909.1 |
| P7 2033 | 25,332.5 | 2,219.7 | 5,699.8 | 8,613.1 | 202.7 | 2,738.4 | 1,842.2 | 982.9 |
| P8 2034 | 25,745.0 | 2,352.6 | 5,663.9 | 8,238.4 | 231.7 | 2,466.3 | 2,012.7 | 981.6 |
| P9 2035 | 26,102.5 | 2,283.2 | 5,742.6 | 8,222.3 | 261.0 | 2,408.8 | 1,951.2 | 870.0 |
| P10 2036 | 26,420.0 | 2,228.5 | 5,812.4 | 8,190.2 | 264.2 | 2,322.0 | 1,908.5 | 777.9 |
| Terminal | 27,212.6 | 2,270.7 | 5,986.8 | 8,435.9 | 272.1 | 2,391.6 | 1,941.0 | — |

PV explicit cash is $2,996.3 million; PV terminal value is $12,381.0 million; excess assets are $9,162.6 million. Recomputed value is **$76.283035**, or **$76.28 per share**.

### O3 — Buildout Shortfall

| Period | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | PV cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027 | 5,395.0 | (1,975.7) | 1,726.4 | 11,599.3 | (971.1) | 3,115.6 | (7,761.8) | (7,095.5) |
| P2 2028 | 8,205.0 | (1,788.9) | 2,461.5 | 9,846.0 | (410.3) | 2,441.0 | (6,322.1) | (5,283.3) |
| P3 2029 | 10,380.0 | (1,212.2) | 2,906.4 | 8,823.0 | 0.0 | 2,070.8 | (5,058.0) | (3,864.0) |
| P4 2030 | 11,015.0 | (924.6) | 2,974.1 | 6,609.0 | 330.5 | 1,387.9 | (3,502.1) | (2,445.8) |
| P5 2031 | 11,722.5 | (717.9) | 3,106.5 | 5,275.1 | 234.5 | 841.1 | (2,279.9) | (1,455.5) |
| P6 2032 | 12,390.0 | (495.7) | 3,221.4 | 4,708.2 | 123.9 | 563.7 | (1,542.6) | (900.3) |
| P7 2033 | 13,022.5 | (235.3) | 3,320.7 | 4,427.7 | 0.0 | 387.4 | (954.8) | (509.4) |
| P8 2034 | 13,505.0 | (63.3) | 3,376.3 | 4,321.6 | 0.0 | 330.9 | (677.7) | (330.6) |
| P9 2035 | 13,870.0 | 22.6 | 3,467.5 | 4,299.7 | 0.0 | 291.3 | (518.3) | (231.1) |
| P10 2036 | 14,120.0 | 18.9 | 3,530.0 | 4,236.0 | 0.0 | 247.1 | (440.0) | (179.3) |
| Terminal | 14,543.6 | 50.6 | 3,635.9 | 4,363.1 | 0.0 | 254.5 | (422.1) | — |

PV explicit cash is $(22,295.0) million; PV terminal value is $(2,692.1) million. Unfloored value is $(49.190871) per share, so the common-equity floor produces **$0.00**.

### O4 — Demand Reset

| Period | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | PV cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027 | 7,500.0 | (1,665.1) | 2,250.0 | 8,625.0 | (1,125.0) | 0.0 | (6,915.1) | (6,321.5) |
| P2 2028 | 11,805.0 | (823.7) | 3,305.4 | 8,263.5 | (590.3) | 0.0 | (5,191.5) | (4,338.5) |
| P3 2029 | 12,765.0 | (275.8) | 3,446.6 | 5,744.3 | 255.3 | 0.0 | (2,828.8) | (2,161.1) |
| P4 2030 | 11,845.0 | (455.5) | 3,198.2 | 3,553.5 | 592.3 | 0.0 | (1,403.1) | (979.9) |
| P5 2031 | 10,750.0 | (482.4) | 2,848.8 | 2,687.5 | 322.5 | 0.0 | (643.7) | (410.9) |
| P6 2032 | 10,015.0 | (410.3) | 2,603.9 | 2,303.5 | 100.2 | 0.0 | (210.0) | (122.5) |
| P7 2033 | 9,485.0 | (335.0) | 2,418.7 | 2,134.1 | 0.0 | 0.0 | (50.4) | (26.9) |
| P8 2034 | 9,130.0 | (308.5) | 2,282.5 | 2,099.9 | 0.0 | 0.0 | (125.9) | (61.4) |
| P9 2035 | 8,935.0 | (322.1) | 2,233.8 | 2,144.4 | 0.0 | 0.0 | (232.7) | (103.8) |
| P10 2036 | 8,637.5 | (371.6) | 2,159.4 | 2,055.7 | 0.0 | 0.0 | (268.0) | (109.2) |
| Terminal | 8,551.1 | (380.8) | 2,137.8 | 2,035.2 | 0.0 | 0.0 | (278.1) | — |

PV explicit cash is $(14,635.7) million; PV terminal value is $(1,091.1) million. Unfloored value is $(20.405225) per share, so the common-equity floor produces **$0.00**.

## Final integrity checks

- Probability sum: **1.000000000**
- Unique IDs: **5**
- Every outcome has a name, probability, description and value.
- O1–O4 changed by R1/R2 and appear in the refute change log.
- O5 was unchanged and remains separately valued on its restructuring mechanism.
- JSON parses as a bare five-object array.
- JSON has exactly `id`, `name`, `description`, `probability` and `fair_value`.
- JSON IDs are unique and match the final table.
- JSON probabilities sum to exactly 1.
- JSON values repeat the table to the cent.

Calculations are in [06-review-check.ps1](C:/Users/Dylan/projects/company-reports/NBIS/NBIS-20261111T225602Z-5a42/workings/06-review-check.ps1:1), SHA-256 `3DC0BED5299F9D9872F4CA15CE0A21CA2F5CD63BC4D4F615A96FC02453B845E4`.

## Review change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| V1 | O1–O5 weighted total | Unchanged | $137.47 → **$137.46**; individual outcome values unchanged |
| V2 | O1–O4 | Unchanged | No valuation change; R2 source locator corrected from Note 17 to Note 15 |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Breakout | 25% | **$427.81** |
| O2 | Contracted Scale | 40% | **$76.28** |
| O3 | Buildout Shortfall | 17% | **$0.00** |
| O4 | Demand Reset | 13% | **$0.00** |
| O5 | Capital Restructuring | 5% | **$0.00** |

**Weighted fair value: $137.46 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **V1** | Calculation error | The compare-stage $137.47 weighted value used unrounded schedule values. The final table and JSON use $427.81 and $76.28, whose weighted sum is $137.4645 and rounds to $137.46. | Confirmed | Yes | O1–O5 $0.00; weighted **−$0.01 exact** |
| **V2** | Calculation error | R2’s source locator said Note 17; the segment table is Note 15, pp. F-32–F-33. The figures and calculation remain correct. | Confirmed | Yes | O1–O5 and weighted value **$0.00 exact** |

```json
[
  {"id":"O1","name":"Platform Breakout","description":"Nebius develops material independent software, inference and asset-light economics alongside successful capacity execution.","probability":0.25,"fair_value":427.81},
  {"id":"O2","name":"Contracted Scale","description":"Nebius executes its contracted buildout but remains a capital-intensive AI infrastructure provider without a separate platform profit engine.","probability":0.40,"fair_value":76.28},
  {"id":"O3","name":"Buildout Shortfall","description":"Demand remains available but power, construction, commissioning or customer acceptance delays impair delivery without a formal restructuring.","probability":0.17,"fair_value":0.00},
  {"id":"O4","name":"Demand Reset","description":"Capacity is largely delivered but utilization, pricing or renewals weaken as competing supply and substitutes expand.","probability":0.13,"fair_value":0.00},
  {"id":"O5","name":"Capital Restructuring","description":"A liquidity or refinancing failure causes a distressed exchange, restructuring, default or liquidation before stable self-funding.","probability":0.05,"fair_value":0.00}
]
```