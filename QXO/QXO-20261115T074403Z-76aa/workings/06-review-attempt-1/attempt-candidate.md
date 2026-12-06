# QXO — Final review

The independent rebuild reproduced every corrected outcome exactly, with zero owner-cash bridge or balance-sheet residuals. No outcome, probability, cash-flow schedule or per-outcome value requires correction.

One presentation error was fixed: the prior tables reported a $11.21 weighted value using unrounded outcomes, while the final table and required JSON contain only cent-rounded values. Those saved values sum to $11.2150 and therefore produce **$11.22** to the cent. The underlying unrounded model result remains $11.214798408.

Calculations reproduce from [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/QXO/QXO-20261115T074403Z-76aa/workings/06-review-final.ps1).

## Review constants and checks

| Item | Result |
|---|---:|
| Equity hurdle | 9.56% |
| Terminal growth | 3.836% |
| Diluted shares | 1,717.159m |
| Debt/invested-capital share | 33.266824% |
| Excess assets before R4 | $205.0000m |
| Excess assets after R4 | $197.09375m |
| Probability total | 1.000000000 |
| Maximum owner-cash bridge residual | $0 |
| Maximum balance-sheet residual | $0 |
| Exact weighted value | $11.214798408 |
| Weighted value from final table/JSON | $11.2150 |

## Independent value comparison

| ID | Refute value | Review rebuild | Residual | Unfloored value |
|---|---:|---:|---:|---:|
| O1 | $17.5569237962 | $17.5569237962 | $0 | $17.5569237962 |
| O2 | $12.7682359797 | $12.7682359797 | $0 | $12.7682359797 |
| O3 | $9.1624350397 | $9.1624350397 | $0 | $9.1624350397 |
| O4 | $5.4426576329 | $5.4426576329 | $0 | $5.4426576329 |
| O5 | $0.0000000000 | $0.0000000000 | $0 | $(0.2739796272) |

O5 was independently recomputed but is not reprinted below because its floored value did not change.

## Changed schedules

All amounts are USD millions except discount factors and per-share values.

### O1 — Tuck-in compounder

| P | End date | Revenue | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End debt | DF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 20,641.1200 | 187.1272 | 1,486.1606 | 268.3346 | (3.6264) | 1,651.2896 | 142.9932 | (99.7168) | 9,312.9932 | 1.0956 | (91.0157) |
| 2 | 2028-11-15 | 24,160.9152 | 660.6154 | 1,642.9422 | 314.0919 | 424.7637 | 1,932.8732 | 342.2446 | (25.9266) | 9,655.2378 | 1.2003 | (21.5994) |
| 3 | 2029-11-15 | 27,985.4496 | 1,256.4797 | 1,791.0688 | 363.8108 | 433.7529 | 2,238.8360 | 414.2821 | 425.4308 | 10,069.5198 | 1.3151 | 323.4989 |
| 4 | 2030-11-15 | 32,218.4212 | 1,950.7391 | 1,933.1053 | 418.8395 | 452.6888 | 2,577.4737 | 504.2907 | 939.1331 | 10,573.8105 | 1.4408 | 651.8071 |
| 5 | 2031-11-15 | 35,099.6153 | 2,260.2628 | 1,825.1800 | 491.3946 | 298.0683 | 1,754.9808 | 239.2762 | 1,780.2753 | 10,813.0867 | 1.5786 | 1,127.7869 |
| 6 | 2032-11-15 | 37,595.8416 | 2,465.4593 | 1,691.8129 | 563.9376 | 266.7913 | 1,127.8752 | 88.7530 | 2,287.4209 | 10,901.8397 | 1.7295 | 1,322.6165 |
| 7 | 2033-11-15 | 39,843.0934 | 2,641.5610 | 1,514.0375 | 617.5679 | 223.6928 | 597.6464 | (24.9935) | 2,691.6979 | 10,876.8462 | 1.8948 | 1,420.5684 |
| 8 | 2034-11-15 | 41,865.2904 | 2,802.7389 | 1,255.9587 | 669.8446 | 227.0869 | 334.9223 | (8.0189) | 2,818.8249 | 10,868.8273 | 2.0759 | 1,357.8503 |
| 9 | 2035-11-15 | 43,757.9592 | 3,002.0999 | 962.6751 | 722.0063 | 206.0743 | 175.0318 | 46.7191 | 2,908.3816 | 10,915.5463 | 2.2744 | 1,278.7427 |
| 10 | 2036-11-15 | 45,508.1523 | 3,208.6252 | 682.6223 | 773.6386 | 183.7671 | 113.7704 | 129.2595 | 2,949.3309 | 11,044.8059 | 2.4918 | 1,183.5954 |

Terminal revenue is $47,253.8450m; common NI $3,345.2766m; D&A $708.8077m; capex $803.3154m; WC investment $226.9401m; other reinvestment $118.1346m; net borrowing $146.2351m; and owner cash $3,051.9293m. Terminal value is $53,318.1217m and its PV is $21,397.0847m.

| Explicit PV | Terminal PV | Excess assets | Per-share value |
|---:|---:|---:|---:|
| $8,553.8513 | $21,397.0847 | $197.0938 | $17.5569237962 |

### O2 — Deleveraging integrator

| P | End date | Revenue | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End debt | DF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 20,175.2800 | 76.4503 | 1,482.8164 | 242.1034 | (35.4810) | 121.0517 | (384.2792) | 847.3136 | 8,785.7208 | 1.0956 | 773.3786 |
| 2 | 2028-11-15 | 21,065.9416 | 353.2377 | 1,438.9322 | 252.7913 | 76.6360 | 84.2638 | (341.0651) | 1,037.4137 | 8,444.6557 | 1.2003 | 864.2670 |
| 3 | 2029-11-15 | 21,891.5911 | 612.3557 | 1,408.8979 | 262.6991 | 61.4753 | 65.6748 | (339.0052) | 1,292.3994 | 8,105.6505 | 1.3151 | 982.7446 |
| 4 | 2030-11-15 | 22,641.1303 | 803.7438 | 1,406.0000 | 271.6936 | 45.2570 | 45.2823 | (347.2282) | 1,500.2828 | 7,758.4223 | 1.4408 | 1,041.2740 |
| 5 | 2031-11-15 | 23,658.7264 | 1,056.4064 | 1,182.9363 | 307.5634 | 103.2868 | 47.3175 | (241.1075) | 1,540.0676 | 7,517.3148 | 1.5786 | 975.6177 |
| 6 | 2032-11-15 | 24,675.2157 | 1,212.5331 | 1,061.0343 | 333.1154 | 123.7322 | 49.3504 | (184.5764) | 1,582.7929 | 7,332.7384 | 1.7295 | 915.1914 |
| 7 | 2033-11-15 | 25,686.5021 | 1,399.7492 | 899.0276 | 359.6110 | 95.2635 | 51.3730 | (130.6654) | 1,661.8638 | 7,202.0730 | 1.8948 | 877.0640 |
| 8 | 2034-11-15 | 26,713.8250 | 1,575.7805 | 747.9871 | 387.3505 | 120.1934 | 53.4277 | (62.2142) | 1,700.5820 | 7,139.8588 | 2.0759 | 819.1839 |
| 9 | 2035-11-15 | 27,755.5931 | 1,746.9886 | 582.8675 | 416.3339 | 120.1755 | 55.5112 | 3.0449 | 1,740.8804 | 7,142.9037 | 2.2744 | 765.4216 |
| 10 | 2036-11-15 | 28,820.2976 | 1,913.1596 | 432.3045 | 432.3045 | 121.3030 | 57.6406 | 59.5289 | 1,793.7448 | 7,202.4326 | 2.4918 | 719.8474 |

Terminal revenue is $29,925.8442m and owner cash is $1,853.3736m. Terminal value is $32,378.9937m and its PV is $12,994.0074m.

| Explicit PV | Terminal PV | Excess assets | Per-share value |
|---:|---:|---:|---:|
| $8,733.9901 | $12,994.0074 | $197.0938 | $12.7682359797 |

### O3 — Standalone portfolio

| P | End date | Revenue | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End debt | DF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 19,695.3600 | (105.6624) | 1,482.8164 | 216.6490 | (51.7424) | 98.4768 | (405.6667) | 708.1040 | 8,764.3333 | 1.0956 | 646.3162 |
| 2 | 2028-11-15 | 19,990.9864 | 53.9635 | 1,438.9322 | 219.9009 | 7.3183 | 79.9639 | (376.4970) | 809.2156 | 8,387.8363 | 1.2003 | 674.1557 |
| 3 | 2029-11-15 | 20,291.8607 | 164.8423 | 1,408.8979 | 223.2105 | 27.2463 | 60.8756 | (365.1252) | 897.2827 | 8,022.7111 | 1.3151 | 682.2966 |
| 4 | 2030-11-15 | 20,581.4148 | 211.3489 | 1,406.0000 | 226.3956 | 24.8786 | 61.7442 | (363.6003) | 940.7303 | 7,659.1109 | 1.4408 | 652.9156 |
| 5 | 2031-11-15 | 20,993.0430 | 497.3491 | 1,091.6382 | 251.9165 | 43.2210 | 52.4826 | (247.5112) | 993.8560 | 7,411.5997 | 1.5786 | 629.5980 |
| 6 | 2032-11-15 | 21,517.8691 | 664.8386 | 946.7862 | 268.9734 | 59.8302 | 43.0357 | (191.2666) | 1,048.5190 | 7,220.3331 | 1.7295 | 606.2673 |
| 7 | 2033-11-15 | 22,163.4052 | 850.0595 | 797.8826 | 288.1243 | 77.2492 | 44.3268 | (129.1359) | 1,109.1059 | 7,091.1971 | 1.8948 | 585.3409 |
| 8 | 2034-11-15 | 22,916.9610 | 1,034.0239 | 641.6749 | 309.3790 | 92.3771 | 45.8339 | (64.5659) | 1,163.5430 | 7,026.6312 | 2.0759 | 560.4879 |
| 9 | 2035-11-15 | 23,764.8885 | 1,221.2856 | 499.0627 | 332.7084 | 105.1201 | 47.5298 | (4.5590) | 1,230.4310 | 7,022.0722 | 2.2744 | 540.9898 |
| 10 | 2036-11-15 | 24,676.5097 | 1,410.5343 | 345.4711 | 345.4711 | 112.9783 | 49.3530 | 54.0025 | 1,302.2055 | 7,076.0747 | 2.4918 | 522.5878 |

Terminal revenue is $25,623.1006m and owner cash is $1,345.7858m. Terminal value is $23,511.2831m and its PV is $9,435.3083m.

| Explicit PV | Terminal PV | Excess assets | Per-share value |
|---:|---:|---:|---:|
| $6,100.9558 | $9,435.3083 | $197.0938 | $9.1624350397 |

### O4 — Integration erosion

| P | End date | Revenue | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | End debt | DF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 18,617.1600 | (771.9972) | 1,482.8164 | 186.1716 | (317.3402) | 148.9373 | (487.3749) | 205.6757 | 8,682.6251 | 1.0956 | 187.7288 |
| 2 | 2028-11-15 | 18,197.6228 | (798.7867) | 1,438.9322 | 181.9762 | (83.2259) | 145.5810 | (397.4058) | (1.5916) | 8,285.2194 | 1.2003 | (1.3259) |
| 3 | 2029-11-15 | 17,969.8684 | (717.2009) | 1,408.8979 | 179.6987 | (53.0440) | 125.7891 | (384.7156) | 54.5377 | 7,900.5038 | 1.3151 | 41.4706 |
| 4 | 2030-11-15 | 17,969.8684 | (559.9419) | 1,406.0000 | 179.6987 | (17.9699) | 107.8192 | (378.0615) | 198.4486 | 7,522.4423 | 1.4408 | 137.7336 |
| 5 | 2031-11-15 | 18,149.5671 | (38.3243) | 980.0766 | 199.6452 | 27.3142 | 90.7478 | (220.3492) | 403.6958 | 7,302.0931 | 1.5786 | 255.7374 |
| 6 | 2032-11-15 | 18,512.5584 | 191.5587 | 851.5777 | 212.8944 | 36.6621 | 74.0502 | (175.6392) | 543.8905 | 7,126.4539 | 1.7295 | 314.4846 |
| 7 | 2033-11-15 | 18,975.3724 | 465.4145 | 721.0642 | 227.7045 | 69.8849 | 56.9261 | (121.9391) | 710.0241 | 7,004.5148 | 1.8948 | 374.7218 |
| 8 | 2034-11-15 | 19,544.6335 | 715.3512 | 586.3390 | 244.3079 | 66.4138 | 48.8616 | (75.4344) | 866.6725 | 6,929.0804 | 2.0759 | 417.4830 |
| 9 | 2035-11-15 | 20,228.6957 | 1,023.3986 | 445.0313 | 262.9730 | 102.6093 | 40.4574 | (12.9712) | 1,049.4189 | 6,916.1091 | 2.2744 | 461.4033 |
| 10 | 2036-11-15 | 21,004.6685 | 1,090.2265 | 315.0700 | 273.0607 | 116.3959 | 42.0093 | 38.7212 | 1,012.5518 | 6,954.8304 | 2.4918 | 406.3470 |

Terminal revenue is $21,810.4076m and owner cash is $934.6781m. Terminal value is $16,329.1073m and its PV is $6,553.0308m.

| Explicit PV | Terminal PV | Excess assets | Per-share value |
|---:|---:|---:|---:|
| $2,595.7840 | $6,553.0308 | $197.0938 | $5.4426576329 |

## Applied-finding audit

The sources were reopened on November 15, 2026 at 03:19 CST.

| Finding | Source check | Effect reproduced | Review |
|---|---|---|---|
| R1 — preferred double count | QXO says both the numerator and denominator are adjusted for assumed issuance under the if-converted method. [Q3 2026 Form 10-Q, Note 8, pp. 32–33](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm) | O1 +$1.1260; O2 +$1.1260; O3 +$1.1260; O4 +$1.8217; weighted +$1.1757 | Supported; retained. |
| R2 — forecast NOLs | The 2025 filing reports $102.5m federal NOLs with indefinite carryforward; Q3 says realization of the benefit of YTD losses is at least more likely than not. [2025 Form 10-K, Note 14, pp. 68–69](https://www.sec.gov/Archives/edgar/data/1236275/000162828026012601/qxo-20251231.htm); [Q3 2026 Form 10-Q, Income Taxes, pp. 49–50](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm) | O3 +$0.0052; O4 +$0.1462; weighted +$0.0190 | Supported within the model’s stated book-tax convention; retained. |
| R3 — D&A floor | Q3 depreciation was $83m; the filing gives amortization of $288m for Q4 2026, $1,152m for 2027, $1,100m for 2028 and $1,074m for 2029–2030. [Q3 2026 Form 10-Q, Note 5, pp. 13–14](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm) | O2 +$0.0150; O3 +$0.0273; O4 +$0.0105; weighted +$0.0152 | Source supports the amortization schedule and current depreciation run rate; estimate retained. |
| R4 — November 15 claim | The mandatory convertible has 11.5m depositary shares, $50 liquidation preference per depositary share, a 5.5% rate and November 15 payment date. [Q3 2026 Form 10-Q, Note 7, pp. 28–29](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm) | O1–O4 −$0.0046 each; weighted −$0.0045 | $7.90625m claim and $197.09375m excess assets confirmed. |
| R6 — segment classification | QXO reported one consolidated operating segment and said revised reporting would begin with the 2026 Form 10-K. [Q3 2026 Form 10-Q, Note 6, pp. 26–27](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm) | $0 for every outcome and weighted value | Classification correction supported; retained. |

## Final integrity checks

- Probabilities sum to exactly 1.00.
- IDs O1–O5 and names are unique and complete.
- Every value changed by R1–R4 appears in the refute change log; R6’s classification-only change is also recorded.
- Compare adopted no discrepancies, so no additional change-log rows were required.
- The JSON was parsed successfully as a five-element bare array.
- Every JSON object has exactly `name`, `probability` and `fair_value`.
- JSON names, probabilities and cent-rounded values match the final table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Tuck-in compounder | 15% | $17.56 |
| O2 | Deleveraging integrator | 42% | $12.77 |
| O3 | Standalone portfolio | 28% | $9.16 |
| O4 | Integration erosion | 12% | $5.44 |
| O5 | Leveraged recap | 3% | $0.00 |

**Weighted fair value: $11.22**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The refute and compare tables displayed cent-rounded outcome values but reported $11.21 from unrounded values. The displayed outcomes and final JSON calculate to $11.2150, which rounds to $11.22. The underlying unrounded model remains $11.214798408. Correct the final reported weighted value from $11.21 to $11.22 so it reproduces from `outcomes.json`. | Confirmed | Yes | O1–O5: $0.00; reported weighted value **+$0.01**. Presentation-only arithmetic difference between rounded and unrounded weighted inputs: +$0.000201592. |

```json
[
  {"name":"Tuck-in compounder","probability":0.15,"fair_value":17.56},
  {"name":"Deleveraging integrator","probability":0.42,"fair_value":12.77},
  {"name":"Standalone portfolio","probability":0.28,"fair_value":9.16},
  {"name":"Integration erosion","probability":0.12,"fair_value":5.44},
  {"name":"Leveraged recap","probability":0.03,"fair_value":0.00}
]
```