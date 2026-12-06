# Opendoor Technologies — Review stage

## Review conclusion

No error needs fixing, and no larger unsupported applied change was found.

The independent reconstruction matches every refute-adjusted value within **$0.000000001 per share**. Compare applied no findings, so it introduced no valuation change requiring recomputation.

The final checks passed:

- Probabilities sum to exactly **1.000000000**.
- Every outcome has an ID, name, probability and value.
- R1 and R2 remain supported by their recorded primary sources.
- Both applied effects reproduce.
- Every operating balance sheet retains debt at the required **74.892704%** of invested capital.
- Precise weighted value: **$0.129462560 per share**.
- Weighted value using the cent-rounded outcome values: **$0.1296 per share**.
- Both round to **$0.13**.
- The final JSON parses, contains exactly five objects, has exactly the required three fields, sums to probability 1, and matches the final table.

Calculations are reproduced in [06-review-check.ps1](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261113T000703Z-83eb/workings/06-review-check.ps1).

## Applied-finding source check

### R1 — operating interest income

The Q2 filing reports $962 million of cash plus restricted cash at June 30. The Q3 filing reports $1.008 billion at September 30, $7 million of Q3 interest income, and states that other income consists mainly of interest on cash, cash equivalents and restricted cash. ([Q2 2026 10-Q, cash-flow statement p.8](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000021/open-20260630.htm); [Q3 2026 10-Q, cash-flow statement pp.8–9 and adjusted-loss reconciliation pp.35–36](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm), reverified November 12, 2026 at 19:35 CST.)

Recalculation:

- Average balance: `(962 + 1,008) / 2 = $985 million`.
- Annualized blended yield: `7 × 4 / 985 = 2.842639594%`.
- Operating cash and restricted cash: `$600 + $98 = $698 million`.
- Annual operating interest: `698 × 2.842639594% = $19.841624 million`.

The finding’s effects reproduce:

| Outcome | R1 stated effect | Review recomputation |
|---|---:|---:|
| O1 | +$0.234413619 | +$0.234413619 |
| O2 | +$0.234413619 | +$0.234413619 |
| O3, unfloored | +$0.235603417 | +$0.235603417 |
| O4, unfloored | +$0.242421972 | +$0.242421972 |
| Weighted reported value | +$0.082044767 | +$0.082044767 |

### R2 — corporate-debt maturity and refinancing timing

The Q3 filing reports carrying amounts of $59 million and $639 million for the 2030-A and 2030-B notes. Their effective rates are 9.48% and 0.45%, with maturities on May 15 and August 15, 2030. ([Q3 2026 10-Q, Note 5 pp.18–21](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).)

Period 4 runs November 13, 2029 through November 12, 2030:

- Period length: 365 days.
- 2030-A legacy-rate interval: 184 days.
- 2030-B legacy-rate interval: 276 days.
- Newly borrowed corporate debt pays each outcome’s refinancing rate from issuance rather than the legacy convertible rate.

The finding’s incremental effects after R1 reproduce:

| Outcome | R2 stated effect | Review recomputation |
|---|---:|---:|
| O1 | −$0.012094600 | −$0.012094600 |
| O2 | −$0.013382843 | −$0.013382843 |
| O3, unfloored | −$0.009794950 | −$0.009794950 |
| O4, unfloored | −$0.050338719 | −$0.050338719 |
| Weighted reported value | −$0.004490759 | −$0.004490759 |

## Value reconciliation

| Outcome | Earlier value | Review value | Difference | PV explicit owner cash | PV terminal | Excess assets | Unfloored equity |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $0.482438194 | $0.482438194 | <$0.000000001 | $(191.835) | $297.861 | $358.000 | $464.026 |
| O2 | $0.277034564 | $0.277034564 | <$0.000000001 | $(421.139) | $329.600 | $358.000 | $266.461 |
| O3 | $0.000000000 | $0.000000000 | $0 | $(754.132) | $110.775 | $358.000 | $(285.357) |
| O4 | $0.000000000 | $0.000000000 | $0 | $(3,625.276) | $(2,695.727) | $358.000 | $(5,963.003) |

O3 and O4 remain subject to the common-equity floor. Their unfloored per-share values independently recompute to $(0.296680) and $(6.199613).

## Recomputed schedules changed by Refute

All figures except dates and per-share values are USD millions.

### O1 — Integrated platform

| P | End date | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | Corp. debt | Invested capital | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 5,185.00 | (523.08) | 30.00 | 25.00 | 2.15 | (2.13) | (522.37) | 695.87 | 929.15 | (477.00) |
| 2 | 2028-11-12 | 5,462.10 | (356.47) | 32.00 | 30.00 | 31.23 | 21.89 | (363.81) | 717.76 | 958.38 | (303.37) |
| 3 | 2029-11-12 | 5,539.05 | (112.01) | 35.00 | 35.00 | (30.77) | (23.04) | (104.29) | 694.71 | 927.61 | (79.41) |
| 4 | 2030-11-12 | 5,484.00 | 88.02 | 38.00 | 42.00 | (39.45) | (26.55) | 96.92 | 668.16 | 892.16 | 67.39 |
| 5 | 2031-11-12 | 5,373.00 | 169.95 | 42.00 | 48.00 | (38.89) | (24.63) | 178.21 | 643.53 | 859.27 | 113.15 |
| 6 | 2032-11-12 | 5,255.00 | 271.93 | 45.00 | 52.00 | (28.82) | (16.34) | 277.41 | 627.19 | 837.45 | 160.84 |
| 7 | 2033-11-12 | 5,225.80 | 287.41 | 48.00 | 55.00 | (19.71) | (9.52) | 290.60 | 617.67 | 824.74 | 153.86 |
| 8 | 2034-11-12 | 5,235.50 | 219.77 | 50.00 | 58.00 | (15.10) | (5.32) | 221.55 | 612.36 | 817.65 | 107.11 |
| 9 | 2035-11-12 | 5,241.60 | 96.12 | 52.00 | 60.00 | (10.06) | (1.54) | 96.64 | 610.81 | 815.58 | 42.66 |
| 10 | 2036-11-12 | 5,290.20 | 57.50 | 54.00 | 62.00 | (5.49) | 1.88 | 56.87 | 612.70 | 818.10 | 22.93 |

Terminal revenue is $5,396.00, terminal net income $59.59, terminal investment $16.36, terminal owner cash $55.49, and terminal value $738.84.

### O2 — Profitable market-maker

| P | End date | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | Corp. debt | Invested capital | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 5,220.00 | (467.07) | 30.00 | 25.00 | 17.80 | 9.59 | (470.28) | 707.59 | 944.80 | (429.44) |
| 2 | 2028-11-12 | 5,942.00 | (281.01) | 32.00 | 30.00 | 16.78 | 11.07 | (284.72) | 718.66 | 959.58 | (237.42) |
| 3 | 2029-11-12 | 6,888.25 | (64.58) | 36.00 | 38.00 | 6.54 | 6.39 | (66.72) | 725.05 | 968.12 | (50.81) |
| 4 | 2030-11-12 | 7,868.00 | 73.66 | 40.00 | 45.00 | 10.20 | 11.39 | 69.84 | 736.43 | 983.32 | 48.56 |
| 5 | 2031-11-12 | 8,881.25 | 80.22 | 45.00 | 52.00 | 9.87 | 12.63 | 75.99 | 749.07 | 1,000.19 | 48.25 |
| 6 | 2032-11-12 | 9,718.00 | 96.59 | 50.00 | 60.00 | 7.63 | 13.21 | 92.16 | 762.27 | 1,017.82 | 53.44 |
| 7 | 2033-11-12 | 10,389.75 | 98.72 | 55.00 | 68.00 | 9.28 | 16.69 | 93.12 | 778.96 | 1,040.10 | 49.30 |
| 8 | 2034-11-12 | 10,862.00 | 90.04 | 60.00 | 76.00 | 7.28 | 17.43 | 84.20 | 796.39 | 1,063.38 | 40.71 |
| 9 | 2035-11-12 | 11,255.35 | 78.71 | 65.00 | 84.00 | 4.07 | 17.28 | 72.92 | 813.67 | 1,086.45 | 32.19 |
| 10 | 2036-11-12 | 11,610.00 | 65.85 | 70.00 | 90.00 | 4.45 | 18.31 | 59.71 | 831.98 | 1,110.90 | 24.07 |

Terminal revenue is $11,842.20, terminal net income $66.98, terminal investment $22.22, terminal owner cash $61.40, and terminal value $817.57.

### O3 — Orderly pivot

| P | End date | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | Corp. debt | Invested capital | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 2,616.00 | (500.81) | 25.00 | 10.00 | (44.16) | (44.31) | (485.95) | 653.69 | 872.84 | (443.75) |
| 2 | 2028-11-12 | 1,283.50 | (322.56) | 20.00 | 8.00 | (66.68) | (58.92) | (302.81) | 594.77 | 794.17 | (252.50) |
| 3 | 2029-11-12 | 602.00 | (125.97) | 15.00 | 6.00 | (37.19) | (34.59) | (114.37) | 560.18 | 747.98 | (87.09) |
| 4 | 2030-11-12 | 381.75 | (33.51) | 10.00 | 5.00 | (11.40) | (12.28) | (29.39) | 547.90 | 731.58 | (20.44) |
| 5 | 2031-11-12 | 392.10 | (24.93) | 8.00 | 5.00 | (4.10) | (5.32) | (23.15) | 542.58 | 724.48 | (14.70) |
| 6 | 2032-11-12 | 455.00 | 17.60 | 7.00 | 5.00 | (2.23) | (3.17) | 18.66 | 539.41 | 720.25 | 10.82 |
| 7 | 2033-11-12 | 528.00 | 32.05 | 6.00 | 5.00 | (1.53) | (1.89) | 32.68 | 537.52 | 717.72 | 17.30 |
| 8 | 2034-11-12 | 565.32 | 32.45 | 6.00 | 6.00 | (0.37) | (0.28) | 32.54 | 537.24 | 717.35 | 15.73 |
| 9 | 2035-11-12 | 583.10 | 25.65 | 6.00 | 6.00 | (0.18) | (0.13) | 25.69 | 537.11 | 717.17 | 11.34 |
| 10 | 2036-11-12 | 595.00 | 22.64 | 6.00 | 6.00 | (0.12) | (0.09) | 22.67 | 537.02 | 717.05 | 9.14 |

Terminal revenue is $606.90, terminal net income $24.24, terminal investment $14.34, terminal owner cash $20.64, and terminal value $274.78.

### O4 — Inventory treadmill

| P | End date | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | Corp. debt | Invested capital | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 4,120.00 | (669.65) | 30.00 | 20.00 | 86.80 | 57.52 | (688.93) | 755.52 | 1,008.80 | (629.10) |
| 2 | 2028-11-12 | 4,396.50 | (660.44) | 32.00 | 25.00 | 103.24 | 72.07 | (684.61) | 827.59 | 1,105.04 | (570.86) |
| 3 | 2029-11-12 | 4,694.40 | (561.29) | 34.00 | 30.00 | 105.02 | 75.66 | (586.66) | 903.25 | 1,206.06 | (446.71) |
| 4 | 2030-11-12 | 4,804.20 | (512.85) | 36.00 | 34.00 | 49.90 | 35.88 | (524.87) | 939.12 | 1,253.96 | (364.96) |
| 5 | 2031-11-12 | 4,713.90 | (583.04) | 38.00 | 36.00 | (14.10) | (12.06) | (579.00) | 927.07 | 1,237.86 | (367.63) |
| 6 | 2032-11-12 | 4,616.00 | (552.48) | 40.00 | 38.00 | (29.02) | (23.23) | (544.69) | 903.84 | 1,206.84 | (315.81) |
| 7 | 2033-11-12 | 4,635.60 | (524.79) | 42.00 | 40.00 | (30.20) | (24.11) | (516.70) | 879.72 | 1,174.64 | (273.57) |
| 8 | 2034-11-12 | 4,695.56 | (509.39) | 43.00 | 42.00 | (30.60) | (23.67) | (501.45) | 856.06 | 1,143.04 | (242.44) |
| 9 | 2035-11-12 | 4,808.44 | (496.98) | 44.00 | 44.00 | (16.13) | (12.08) | (492.93) | 843.98 | 1,126.92 | (217.62) |
| 10 | 2036-11-12 | 4,929.90 | (489.80) | 45.00 | 45.00 | (8.71) | (6.53) | (487.62) | 837.45 | 1,118.20 | (196.58) |

Terminal revenue is $5,028.50, terminal net income $(496.56), terminal investment $22.36, terminal owner cash $(502.17), and terminal value $(6,686.73).

## Final validation

| Test | Result |
|---|---:|
| Probability sum | 1.000000000 |
| Precise weighted value | $0.129462560 |
| Precise weighted value, rounded | $0.13 |
| Weighted value from cent-rounded outcomes | $0.1296 |
| Cent-rounded-outcome weighted value, rounded | $0.13 |
| JSON object count | 5 |
| JSON probability sum | 1.000000000 |
| JSON weighted value | $0.1296 |
| JSON weighted value, rounded | $0.13 |
| Balance-sheet checks | Passed for all 40 periods |
| Applied-finding effect checks | Passed |
| Review fixes | None |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated platform | 0.15 | **$0.48** |
| O2 | Profitable market-maker | 0.20 | **$0.28** |
| O3 | Orderly pivot | 0.22 | **$0.00** |
| O4 | Inventory treadmill | 0.35 | **$0.00** |
| O5 | Restructured runoff | 0.08 | **$0.02** |

**Weighted fair value: $0.13**

**Ledger:** No rows. Nothing required correction, and no larger unsupported applied problem was left in the model.

```json
[
  {"name": "Integrated platform", "probability": 0.15, "fair_value": 0.48},
  {"name": "Profitable market-maker", "probability": 0.20, "fair_value": 0.28},
  {"name": "Orderly pivot", "probability": 0.22, "fair_value": 0.00},
  {"name": "Inventory treadmill", "probability": 0.35, "fair_value": 0.00},
  {"name": "Restructured runoff", "probability": 0.08, "fair_value": 0.02}
]
```