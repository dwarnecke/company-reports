# Rocket Lab Corporation (RKLB) — Review

## Review result

The corrected model independently reproduces every final per-share value and the **$2.759089** probability-weighted value.

One small schedule error was fixed:

- R3 correctly classified the unused $3 billion as a separately valued asset in O2/O4, but their operating balance sheets still included that cash in opening invested capital.
- Opening invested capital for O2/O4 is corrected from **$4,467.331 million to $1,467.331 million**.
- The correction changes only operating-capital presentation. Owner cash, terminal cash, per-share values, probabilities, and the weighted value are unchanged.

No larger new problem was found. Previously disclosed limitations remain in their existing R-ledger rows and are not duplicated here.

Labels are **[F] sourced fact**, **[D] derived amount**, and **[J] judgment**. Amounts are USD millions except shares and per-share values.

## Inputs rechecked

| Input | Recalculation | Final |
|---|---|---:|
| Equity hurdle | 4.88% Treasury + 4.41% ERP | **9.29%** |
| Diluted shares | Research-stage denominator | **691.848784m** |
| Opening debt | 1.289 + 1.716 + 14.374 + 1.231 | **18.610** |
| Close-path excess assets | 4,703.849 − 350 − 3,000 | **1,353.849** |
| No-close excess assets | 4,703.849 − 350 | **4,353.849** |
| Common policy invested capital | 5,802.570 + 18.610 − 1,353.849 | **4,467.331** |
| Corrected O2/O4 operating invested capital | 5,802.570 + 18.610 − 4,353.849 | **1,467.331** |
| Marginal `L` | 18.610 / 4,467.331 | **0.416580%** |

The `L` convention remains unchanged: R4 established the common filing-based marginal borrowing share. The O2/O4 correction removes separately valued cash from their operating-capital schedules but does not redefine `L`.

## Applied-finding source check

| Finding | Source check | Effect reproduced | Review conclusion |
|---|---|---|---|
| R1 | Treasury’s November 9 ten-year column reports 4.88%; Damodaran’s newest recorded adjusted-payout ERP is 4.41% for November 1. ([Treasury table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [NYU Stern](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)) | Weighted **−$0.056314** | Supported calculation correction |
| R3 | Rocket Lab reported $4,703.849m of cash and marketable securities and said the pending transaction requires more than $3bn of cash. The no-close paths do not spend the modeled $3bn reserve. ([Q3 2026 10-Q, Note 5 and MD&A, pp. 18 and 44](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm); [S-4/A termination provisions, pp. 127–130](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001606/g085885_s4a.htm)) | Weighted **+$0.737155** | Supported outcome-specific asset correction |
| R4 | The acquisition bridge commitment was terminated; lender consent allows existing Iridium loans to remain but provides no commitment to finance a fixed share of future investment. ([Rocket Lab Q3 2026 10-Q, Note 1 and MD&A, pp. 9–10 and 44](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm); [Iridium Q3 release, debt and liquidity](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000053/pressreleaseq32026.htm)) | Weighted **−$0.212672** | Supported assumption correction |

No Compare-stage discrepancy was applied, so there was no additional valuation edit to recheck.

## Change-log reconciliation

| Finding | Outcome | Before | After | Effect |
|---|---|---:|---:|---:|
| R1 | O1 | 3.535468 | 3.428359 | −0.107109 |
| R1 | O2 | 2.637481 | 2.538034 | −0.099447 |
| R1 | O3 | 1.626126 | 1.604758 | −0.021369 |
| R1 | O4 | 1.442721 | 1.419256 | −0.023466 |
| R1 | O5 | 0.000000 | 0.000000 | 0.000000 |
| R1 | Weighted | 2.290921 | 2.234606 | **−0.056314** |
| R3 | O2 | 2.538034 | 6.874242 | +4.336208 |
| R3 | O4 | 1.419256 | 5.755463 | +4.336208 |
| R3 | Weighted | 2.234606 | 2.971762 | **+0.737155** |
| R4 | O1 | 3.428359 | 3.098553 | −0.329806 |
| R4 | O3 | 1.604758 | 1.386196 | −0.218561 |
| R4 | O5 | 0.000000 | 0.000000 | 0.000000 |
| R4 | Weighted | 2.971762 | 2.759089 | **−0.212672** |

Every affected outcome appears in the earlier change log with its before and after value.

## Recomputed changed schedules

SBC remains expensed inside net income and is not added back. Other identified reinvestment is zero in the forward schedules. Cash occurs at each period end and is discounted at 9.29%.

### O1 — Integrated platform

| Period end | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-11-09 | 1,553.000 | (217.169) | 170.830 | 201.890 | 93.388 | 0.518 | (341.098) | (312.104) |
| P2 2028-11-09 | 2,561.400 | (229.604) | 384.210 | 294.561 | 67.865 | (0.091) | (207.910) | (174.067) |
| P3 2029-11-09 | 2,911.050 | (127.142) | 422.102 | 305.660 | 11.669 | (0.436) | (22.805) | (17.470) |
| P4 2030-11-09 | 3,254.000 | (34.793) | 455.560 | 309.130 | 7.737 | (0.578) | 103.323 | 72.423 |
| P5 2031-11-09 | 3,593.100 | 50.890 | 485.069 | 790.482 | 4.076 | 1.289 | (257.310) | (165.027) |
| P6 2032-11-09 | 3,913.500 | 129.756 | 508.755 | 782.700 | 19.224 | 1.221 | (162.192) | (95.180) |
| P7 2033-11-09 | 4,186.800 | 178.344 | 502.416 | 675.750 | 16.398 | 0.790 | (10.597) | (5.690) |
| P8 2034-11-09 | 4,452.100 | 230.623 | 511.992 | 489.731 | 15.918 | (0.026) | 236.939 | 116.411 |
| P9 2035-11-09 | 4,700.700 | 267.378 | 517.077 | 423.063 | 14.916 | (0.330) | 346.146 | 155.609 |
| P10 2036-11-09 | 4,916.500 | 303.400 | 516.233 | 644.062 | 12.948 | 0.586 | 163.209 | 67.134 |

### O2 — Organic launch prime

| Period end | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-11-09 | 1,180.000 | (272.517) | 94.400 | 177.000 | 134.348 | 0.904 | (488.561) | (447.032) |
| P2 2028-11-09 | 1,453.000 | (233.651) | 116.240 | 232.480 | 30.955 | 0.613 | (380.233) | (318.338) |
| P3 2029-11-09 | 1,722.050 | (156.192) | 129.154 | 249.697 | 27.712 | 0.618 | (303.830) | (232.749) |
| P4 2030-11-09 | 1,974.500 | (60.480) | 138.215 | 246.813 | 22.946 | 0.548 | (191.475) | (134.212) |
| P5 2031-11-09 | 2,215.100 | 38.722 | 143.982 | 243.661 | 19.000 | 0.494 | (79.463) | (50.964) |
| P6 2032-11-09 | 2,434.500 | 112.702 | 146.070 | 194.760 | 14.156 | 0.262 | 50.118 | 29.411 |
| P7 2033-11-09 | 2,641.800 | 161.386 | 158.508 | 198.135 | 10.631 | 0.209 | 111.338 | 59.783 |
| P8 2034-11-09 | 2,838.100 | 214.627 | 170.286 | 212.858 | 7.403 | 0.208 | 164.861 | 80.998 |
| P9 2035-11-09 | 3,019.700 | 249.419 | 181.182 | 226.478 | 3.970 | 0.205 | 200.359 | 90.071 |
| P10 2036-11-09 | 3,170.500 | 283.333 | 190.230 | 279.004 | 15.080 | 0.433 | 179.911 | 74.004 |

### O3 — Network integrator

| Period end | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-11-09 | 1,553.000 | (217.169) | 170.830 | 194.125 | 93.388 | 0.486 | (333.365) | (305.028) |
| P2 2028-11-09 | 2,494.000 | (251.846) | 374.100 | 261.870 | 62.810 | (0.206) | (202.632) | (169.647) |
| P3 2029-11-09 | 2,760.000 | (154.733) | 400.200 | 262.200 | 6.150 | (0.549) | (23.433) | (17.951) |
| P4 2030-11-09 | 2,981.000 | (87.681) | 417.340 | 253.385 | 0.565 | (0.681) | 75.028 | 52.590 |
| P5 2031-11-09 | 3,150.000 | (37.854) | 425.250 | 661.500 | (4.765) | 0.964 | (268.374) | (172.123) |
| P6 2032-11-09 | 3,332.000 | 17.802 | 433.160 | 633.080 | 10.920 | 0.878 | (192.160) | (112.767) |
| P7 2033-11-09 | 3,496.000 | 50.786 | 419.520 | 484.546 | 9.840 | 0.312 | (23.768) | (12.762) |
| P8 2034-11-09 | 3,657.000 | 86.203 | 420.555 | 365.700 | 9.660 | (0.188) | 131.209 | 64.465 |
| P9 2035-11-09 | 3,801.000 | 108.336 | 418.110 | 323.085 | 8.640 | (0.360) | 194.361 | 87.375 |
| P10 2036-11-09 | 3,915.000 | 129.846 | 391.500 | 489.375 | 6.840 | 0.436 | 25.567 | 10.517 |

### O4 — Aerospace retrenchment

| Period end | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-11-09 | 1,180.000 | (272.517) | 94.400 | 177.000 | 134.348 | 0.904 | (488.561) | (447.032) |
| P2 2028-11-09 | 1,357.000 | (204.721) | 108.560 | 176.410 | 17.995 | 0.358 | (290.208) | (242.968) |
| P3 2029-11-09 | 1,514.000 | (122.312) | 113.550 | 151.400 | 13.625 | 0.214 | (173.573) | (132.966) |
| P4 2030-11-09 | 1,615.000 | (33.505) | 113.050 | 129.200 | 5.055 | 0.088 | (54.622) | (38.286) |
| P5 2031-11-09 | 1,658.000 | 21.294 | 107.770 | 116.060 | (2.915) | 0.022 | 15.941 | 10.224 |
| P6 2032-11-09 | 1,708.000 | 49.783 | 102.480 | 111.020 | (2.540) | 0.025 | 43.808 | 25.708 |
| P7 2033-11-09 | 1,759.000 | 63.912 | 100.263 | 114.335 | (2.930) | 0.046 | 52.817 | 28.360 |
| P8 2034-11-09 | 1,798.000 | 78.139 | 98.890 | 116.870 | (4.700) | 0.055 | 64.914 | 31.893 |
| P9 2035-11-09 | 1,839.000 | 86.205 | 101.145 | 125.052 | (4.890) | 0.079 | 67.267 | 30.240 |
| P10 2036-11-09 | 1,880.000 | 94.361 | 103.400 | 135.360 | 4.100 | 0.150 | 58.451 | 24.043 |

### O5 — Financial restructuring

| Period end | Revenue | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-11-09 | 1,513.000 | (318.679) | 166.430 | 242.080 | 105.318 | 0.754 | (498.893) | (456.485) |
| P2 2028-11-09 | 2,304.000 | (472.762) | 345.600 | 414.720 | 48.150 | 0.489 | (589.543) | (493.577) |
| P3 2029-11-09 | 2,387.000 | (556.851) | 358.050 | 477.400 | 6.640 | 0.525 | (682.316) | (522.690) |
| P4 2030-11-09 | 2,175.000 | (681.575) | 304.500 | 522.000 | 26.540 | 1.017 | (924.598) | (648.084) |

No post-event operating cash flows or terminal value are assigned after the P4 restructuring event.

## Terminal values and valuation reconciliation

| ID | PV explicit cash | Terminal cash | Terminal value | PV terminal | Excess assets | Unfloored equity | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | (357.960680) | 175.524202 | 2,790.527859 | 1,147.841977 | 1,353.849 | 2,143.730297 | **3.098553** |
| O2 | (849.026902) | 191.316204 | 3,041.593070 | 1,251.113904 | 4,353.849 | 4,755.936001 | **6.874242** |
| O3 | (575.332353) | 29.799102 | 438.867475 | 180.521584 | 1,353.849 | 959.038232 | **1.386196** |
| O4 | (710.783515) | 60.052718 | 823.768428 | 338.844845 | 4,353.849 | 3,981.910330 | **5.755463** |
| O5 | (2,120.836291) | — | — | — | 1,353.849 | (766.987291) | **0.000000** |

The O5 common-equity floor binds. Every owner-cash bridge, segment total, operating balance sheet, repeated decimal discount factor, and terminal calculation passed.

## V1 operating-capital correction

| Outcome | Opening IC before | Opening IC after | P10 IC before | P10 IC after | Per share before → after |
|---|---:|---:|---:|---:|---:|
| O2 | 4,467.331 | 1,467.331 | 5,546.1475 | 2,546.1475 | 6.874242 → 6.874242 |
| O4 | 4,467.331 | 1,467.331 | 4,933.6780 | 1,933.6780 | 5.755463 → 5.755463 |

This removes the $3 billion from operating capital after it was separately classified as excess cash. It has an exact **$0.00** per-share effect because opening invested capital is not itself a receipt and the policy marginal borrowing share remains fixed.

## Outcome, partition, and JSON checks

- Probability total: `0.34 + 0.08 + 0.46 + 0.09 + 0.03 = 1.000000000`.
- IDs are present and unique.
- Each outcome has a name, probability, and per-share value.
- O1–O4 occupy the four unique Iridium-control/Neutron-service combinations.
- O5 is tested first and overrides all operating cells.
- Ambiguous affirmative evidence fails its test, leaving no residual future unassigned.
- The final JSON parses successfully.
- JSON probabilities and fair values are numeric.
- JSON IDs are unique and match the table.
- Exact weighted value: **$2.759089**.
- Weighted using the two-decimal table/JSON values:  
  `34%×$3.10 + 8%×$6.87 + 46%×$1.39 + 9%×$5.76 + 3%×$0.00 = $2.7614`, also **$2.76** to the cent.

The independent review is reproducible in [06-review-final.ps1](/C:/Users/Dylan/projects/company-reports/RKLB/RKLB-20261109T234029Z-4cf1/workings/06-review-final.ps1), SHA-256 `23C13349BB7246162D61C8DAF0B540484EF322478997D3F4B08D2A62D1FC2451`.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated platform | 34% | **$3.10** |
| O2 | Organic launch prime | 8% | **$6.87** |
| O3 | Network integrator | 46% | **$1.39** |
| O4 | Aerospace retrenchment | 9% | **$5.76** |
| O5 | Financial restructuring | 3% | **$0.00** |

**Weighted fair value: $2.76 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | R3 separately valued the released $3bn in O2/O4, but their operating balance sheets continued to include it because opening invested capital still subtracted only $1,353.849m of excess assets. Correct no-close opening IC is `5,802.570 + 18.610 − 4,353.849 = 1,467.331`. O2 P10 IC changes from $5,546.1475m to $2,546.1475m and O4 from $4,933.6780m to $1,933.6780m. | Confirmed | Yes | O2 **$0.00**; O4 **$0.00**; O1/O3/O5 **$0.00**; weighted **$0.00**, exact |

```json
[
  {
    "id": "O1",
    "name": "Integrated platform",
    "description": "Iridium closes by P2 and Neutron reaches repeat external service by P4, combining recurring network, Space Systems, Electron/HASTE and medium-launch operations without a qualifying restructuring through P10.",
    "probability": 0.34,
    "fair_value": 3.10
  },
  {
    "id": "O2",
    "name": "Organic launch prime",
    "description": "Iridium does not close by P2, but Neutron reaches repeat external service by P4 and Rocket Lab operates from Electron/HASTE, Space Systems and medium launch without a qualifying restructuring through P10.",
    "probability": 0.08,
    "fair_value": 6.87
  },
  {
    "id": "O3",
    "name": "Network integrator",
    "description": "Iridium closes by P2, Neutron does not reach repeat external service by P4, and Rocket Lab relies on the acquired network, Space Systems and Electron/HASTE without a qualifying restructuring through P10.",
    "probability": 0.46,
    "fair_value": 1.39
  },
  {
    "id": "O4",
    "name": "Aerospace retrenchment",
    "description": "Iridium does not close by P2, Neutron does not reach repeat external service by P4, and Rocket Lab retrenches around Electron/HASTE and Space Systems without a qualifying restructuring through P10.",
    "probability": 0.09,
    "fair_value": 5.76
  },
  {
    "id": "O5",
    "name": "Financial restructuring",
    "description": "A qualifying creditor or court event occurs by P10 and common equity receives zero on the representative recovery path.",
    "probability": 0.03,
    "fair_value": 0.00
  }
]
```