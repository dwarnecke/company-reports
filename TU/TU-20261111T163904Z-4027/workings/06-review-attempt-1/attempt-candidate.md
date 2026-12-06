The final check found one small timing error: Refute finding R1 incorrectly shortened the September 30–November 11 bridge to 41 days. Restoring the 42-day interval changes unrounded values slightly and moves O2’s rounded value from C$17.99 to C$18.00. The weighted fair value remains C$15.08.

## Review result

The September 30 balance-sheet date is confirmed by TELUS’s filed interim statements. The filing reports September 30, 2026 balances including C$31,360 million gross debt, C$13,443 million common equity and C$808 million NCI. [U.S. SEC, TELUS Corporation, “Condensed Interim Consolidated Financial Statements (Unaudited), September 30, 2026,” pp. 2–3](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-1.htm), retrieved November 11, 2026 at 12:49 CST.

Date subtraction from September 30 to the November 11 valuation date equals 42 days. Using the required anniversary convention, P1 ends November 11, 2027. The elapsed and forecast intervals are `(September 30, November 11]` and `(November 11, November 11, 2027]`, respectively, so no day is duplicated.

The independent rebuild is in [06-review-final.ps1](/C:/Users/Dylan/projects/company-reports/TU/TU-20261111T163904Z-4027/workings/06-review-final.ps1:29), with reproduced output in [06-review-output.txt](/C:/Users/Dylan/projects/company-reports/TU/TU-20261111T163904Z-4027/workings/06-review-output.txt:1).

No changes were required to:

- The trailing baseline or operating drivers.
- `r = 9.39%`.
- `L = 69.4527495%`.
- C$458 million excess assets or 1,618 million diluted shares.
- The outcomes, partition or probabilities.
- Refute finding R2’s explicit P11 terminal-reinvestment correction.
- Any Compare-stage item; Compare applied no valuation change.

### Opening bridge correction

C$ millions.

| Opening bridge | Refute, 41 days | Review, 42 days |
|---|---:|---:|
| Net investment | (104.578) | **(107.129)** |
| Net borrowing | (72.632) | **(74.404)** |
| Opening debt | 31,287.368 | **31,285.596** |
| Opening invested capital | 45,048.422 | **45,045.871** |

### Recomputed valuations

| Outcome | Compare-stage value | Review recomputation | Signed change |
|---|---:|---:|---:|
| O1 Integrated renewal | 22.650522372 | **22.651133246** | +0.000610874 |
| O2 Focused core | 17.994709517 | **17.995276468** | +0.000566951 |
| O3 Managed stagnation | 13.926156476 | **13.926707912** | +0.000551437 |
| O4 Competitive erosion | 3.287643927 | **3.288178125** | +0.000534198 |
| O5 Financing break | 0.000000000 | **0.000000000** | 0 |
| Probability-weighted | 15.079937971 | **15.080488870** | +0.000550899 |

O5’s recomputed unfloored equity is negative C$202.021 million, so its C$0 floor still binds.

## Terminal check

R2 remains supported. P11 investment must equal terminal growth multiplied by P10 invested capital; merely growing P10’s ratio-derived investment would create an unsupported continuing increase in capital turnover.

C$ millions.

| ID | Required P11 investment | Ratio-derived investment | Required increment | Terminal owner cash | Terminal PV |
|---|---:|---:|---:|---:|---:|
| O1 | 1,351.655 | 1,233.026 | 118.629 | 3,356.456 | 21,409.370 |
| O2 | 1,062.576 | 1,005.499 | 57.076 | 2,666.430 | 15,773.743 |
| O3 | 856.746 | 733.859 | 122.888 | 2,054.537 | 11,331.651 |
| O4 | 0 | 0 | 0 | 373.047 | 1,619.277 |

## Changed schedule lines

Only lines affected by the opening timing correction are reprinted. Revenue, EBITDA, D&A, capex, working capital, other reinvestment and partition tests are unchanged. Amounts are C$ millions.

### O1 Integrated renewal

| P | End | Interest | Common NI | Owner cash | Debt | Invested capital | PV |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 1,514.223 | 955.832 | 1,185.420 | 30,763.601 | 44,294.288 | 1,083.664 |
| 2 | 2028-11-11 | 1,507.416 | 1,301.579 | 1,516.622 | 30,274.674 | 43,590.317 | 1,267.425 |
| 3 | 2029-11-11 | 1,498.596 | 1,723.999 | 1,905.402 | 29,862.232 | 42,996.472 | 1,455.639 |
| 4 | 2030-11-11 | 1,493.112 | 2,250.446 | 2,396.872 | 29,529.314 | 42,517.127 | 1,673.919 |
| 5 | 2031-11-11 | 1,476.466 | 2,529.721 | 2,625.447 | 29,311.669 | 42,203.756 | 1,676.159 |
| 6 | 2032-11-11 | 1,465.583 | 2,815.900 | 2,844.014 | 29,247.749 | 42,111.722 | 1,659.839 |
| 7 | 2033-11-11 | 1,462.387 | 3,099.791 | 3,049.258 | 29,362.643 | 42,277.150 | 1,626.862 |
| 8 | 2034-11-11 | 1,468.132 | 3,322.727 | 3,196.790 | 29,648.976 | 42,689.420 | 1,559.169 |
| 9 | 2035-11-11 | 1,482.449 | 3,582.546 | 3,225.562 | 30,460.622 | 43,858.050 | 1,438.159 |
| 10 | 2036-11-11 | 1,523.031 | 3,656.563 | 3,290.878 | 31,292.050 | 45,055.163 | 1,341.330 |

### O2 Focused core

| P | End | Interest | Common NI | Owner cash | Debt | Invested capital | PV |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 1,514.223 | 886.299 | 1,148.192 | 30,690.151 | 44,188.533 | 1,049.631 |
| 2 | 2028-11-11 | 1,503.817 | 1,180.758 | 1,426.509 | 30,131.407 | 43,384.038 | 1,192.118 |
| 3 | 2029-11-11 | 1,491.505 | 1,545.995 | 1,763.685 | 26,636.462 | 39,671.402 | 1,347.374 |
| 4 | 2030-11-11 | 1,318.505 | 2,196.808 | 2,236.062 | 26,547.214 | 39,542.900 | 1,561.613 |
| 5 | 2031-11-11 | 1,314.087 | 2,354.374 | 2,346.388 | 26,565.371 | 39,569.043 | 1,498.000 |
| 6 | 2032-11-11 | 1,314.986 | 2,519.686 | 2,468.238 | 26,682.345 | 39,737.466 | 1,440.526 |
| 7 | 2033-11-11 | 1,320.776 | 2,596.460 | 2,494.449 | 26,914.280 | 40,071.412 | 1,330.857 |
| 8 | 2034-11-11 | 1,332.257 | 2,707.602 | 2,558.828 | 27,252.536 | 40,558.442 | 1,248.016 |
| 9 | 2035-11-11 | 1,349.001 | 2,872.478 | 2,578.123 | 27,921.787 | 41,522.048 | 1,149.490 |
| 10 | 2036-11-11 | 1,382.128 | 2,917.460 | 2,617.799 | 28,603.101 | 42,503.023 | 1,066.989 |

### O3 Managed stagnation

| P | End | Interest | Common NI | Owner cash | Debt | Invested capital | PV |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 1,514.223 | 1,070.129 | 1,391.363 | 30,555.235 | 43,994.277 | 1,271.928 |
| 2 | 2028-11-11 | 1,497.207 | 1,192.034 | 1,470.704 | 29,921.647 | 43,082.019 | 1,229.051 |
| 3 | 2029-11-11 | 1,496.082 | 1,325.607 | 1,550.055 | 29,411.338 | 42,347.262 | 1,184.170 |
| 4 | 2030-11-11 | 1,499.978 | 1,486.348 | 1,656.513 | 29,024.449 | 41,790.209 | 1,156.869 |
| 5 | 2031-11-11 | 1,509.271 | 1,629.037 | 1,744.451 | 28,762.042 | 41,412.388 | 1,113.706 |
| 6 | 2032-11-11 | 1,495.626 | 1,776.723 | 1,836.552 | 28,626.013 | 41,216.530 | 1,071.859 |
| 7 | 2033-11-11 | 1,488.553 | 1,902.265 | 1,905.445 | 28,618.784 | 41,206.120 | 1,016.607 |
| 8 | 2034-11-11 | 1,488.177 | 2,023.259 | 1,962.221 | 28,757.560 | 41,405.935 | 957.033 |
| 9 | 2035-11-11 | 1,495.393 | 2,253.697 | 2,036.226 | 29,252.007 | 42,117.853 | 907.878 |
| 10 | 2036-11-11 | 1,521.104 | 2,267.569 | 2,047.791 | 29,751.698 | 42,837.322 | 834.660 |

### O4 Competitive erosion

| P | End | Interest | Common NI | Owner cash | Debt | Invested capital | PV |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 1,564.280 | 479.136 | 921.962 | 30,278.779 | 43,596.228 | 842.821 |
| 2 | 2028-11-11 | 1,589.636 | 317.889 | 759.883 | 29,273.853 | 42,149.307 | 635.026 |
| 3 | 2029-11-11 | 1,610.062 | 154.678 | 594.718 | 28,273.370 | 40,708.785 | 454.337 |
| 4 | 2030-11-11 | 1,625.719 | 4.184 | 420.894 | 27,325.931 | 39,344.636 | 293.942 |
| 5 | 2031-11-11 | 1,639.556 | (83.807) | 300.749 | 26,451.597 | 38,085.745 | 192.007 |
| 6 | 2032-11-11 | 1,653.225 | (74.844) | 275.297 | 25,655.512 | 36,939.519 | 160.670 |
| 7 | 2033-11-11 | 1,667.608 | 7.149 | 310.262 | 24,966.349 | 35,947.243 | 165.533 |
| 8 | 2034-11-11 | 1,622.813 | 157.544 | 360.608 | 24,504.659 | 35,282.489 | 175.879 |
| 9 | 2035-11-11 | 1,592.803 | 382.918 | 382.918 | 24,504.659 | 35,282.489 | 170.729 |
| 10 | 2036-11-11 | 1,592.803 | 373.047 | 373.047 | 24,504.659 | 35,282.489 | 152.050 |

### O5 Financing break

Only the two pre-trigger periods change; P3–P10 remain zero-recovery rows.

| P | End | Interest | Common NI | Owner cash | Debt | Invested capital | PV |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-11 | 1,720.708 | (172.317) | 346.530 | 30,105.938 | 43,347.366 | 316.784 |
| 2 | 2028-11-11 | 2,257.945 | (1,770.528) | (1,168.862) | 28,737.979 | 41,377.741 | (976.805) |

## Validation checks

- Probability total: `1.000000000`.
- IDs are unique and every outcome has a name, probability and value.
- The exact weighted value is `15.080488870`.
- Weighting the cent-rounded final table gives `15.0828`; both calculations round to C$15.08.
- The final JSON parses successfully, contains numeric probabilities and values, has unique IDs and matches the cent-rounded table.
- All four changed outcome values appear in the change log.
- No unsupported applied Compare-stage change was found.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| V1 | O1 | 24% → 24% | C$22.650522 → **C$22.651133** |
| V1 | O2 | 29% → 29% | C$17.994710 → **C$17.995276** |
| V1 | O3 | 28% → 28% | C$13.926156 → **C$13.926708** |
| V1 | O4 | 16% → 16% | C$3.287644 → **C$3.288178** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated renewal | 24% | **C$22.65** |
| O2 | Focused core | 29% | **C$18.00** |
| O3 | Managed stagnation | 28% | **C$13.93** |
| O4 | Competitive erosion | 16% | **C$3.29** |
| O5 | Financing break | 3% | **C$0.00** |

**Weighted fair value: C$15.08 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute R1 used a 41-day bridge despite the filed September 30 balance date and November 11 valuation date being 42 days apart. The November 11 anniversary period labels were correct; the opening balance-sheet roll was not. Restore the 42-day bridge while retaining R2’s explicit P11 terminal calculation. | Confirmed | Yes | Exact: O1 **+C$0.000611**; O2 **+0.000567**; O3 **+0.000551**; O4 **+0.000534**; O5 **C$0**; weighted **+C$0.000551**. At cents, only O2 changes, from C$17.99 to C$18.00; weighted value remains C$15.08. |

```json
[
  {
    "id": "O1",
    "name": "Integrated renewal",
    "description": "TELUS retains Health and Digital while core telecom, savings and contracted AI infrastructure restore growth and deleverage the balance sheet.",
    "probability": 0.24,
    "fair_value": 22.65
  },
  {
    "id": "O2",
    "name": "Focused core",
    "description": "TELUS sells a controlling or material interest in Health or Digital, applies proceeds to debt and focuses investment on core telecom.",
    "probability": 0.29,
    "fair_value": 18.00
  },
  {
    "id": "O3",
    "name": "Managed stagnation",
    "description": "Core telecom remains viable but savings, deleveraging and platform recovery remain incomplete, producing prolonged low growth.",
    "probability": 0.28,
    "fair_value": 13.93
  },
  {
    "id": "O4",
    "name": "Competitive erosion",
    "description": "Persistent competition, wholesale access and substitution erode core economics without a formal restructuring.",
    "probability": 0.16,
    "fair_value": 3.29
  },
  {
    "id": "O5",
    "name": "Financing break",
    "description": "Funding access fails and TELUS enters default, distressed exchange, court protection or a materially dilutive rescue.",
    "probability": 0.03,
    "fair_value": 0.00
  }
]
```