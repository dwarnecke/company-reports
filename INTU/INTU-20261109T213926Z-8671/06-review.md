# Intuit Inc. — Review stage

The corrected model passes the final review. All five outcome values and the $415.54 weighted value recompute to the cent. Probabilities sum to exactly 1.000, the change log reconciles, and Compare made no applied changes.

One small implementation error was fixed: Refute’s R4 correction had not been carried into the reusable stage-3 script. The TurboTax share test now checks the current, intervening, and two-period-prior observations. The representative E path still passes, so the valuation effect is $0.00.

Calculations are reproduced in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/INTU/INTU-20261109T213926Z-8671/workings/06-review-final.ps1). The corrected test is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/INTU/INTU-20261109T213926Z-8671/workings/03-model-dcf.ps1:256).

## Applied-source verification

The applied Refute findings remain supported:

- **R1:** Intuit reports $388 million of SPV cash and $764 million of notes receivable pledged against secured facilities. Removing the cash from excess assets and adding it to operating invested capital is supported. [Intuit FY2026 Form 10-K, Note 1, p. 61](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm).
- **R2:** The filing states a $1.38 dividend payable October 16, 2026. Using the August 31 cover count gives `1.38 × 267.236 = $368.78568 million`. [Intuit FY2026 Form 10-K, Item 5, p. 31](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm).
- **R3:** Intuit reported $180 million of FY2026 interest income and cash-equivalent/investment balances supporting the normalized 3.990688% yield. [Intuit FY2026 Form 10-K, pp. 44 and 70](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm).
- **R4:** The written partition requires no recovery during the intervening period. The corrected code now implements that rule.

The corrected baseline reproduces:

| Input | Recomputed value |
|---|---:|
| Excess assets | `3,698 − 388 − 368.78568 = 2,941.21432` |
| Operating invested capital | `21,243 + 388 = 21,631` |
| Corporate financing share `L` | `6,699 / 21,631 = 30.9694420%` |
| Normalized cash yield | `180 / 4,510.5 = 3.990688%` |
| After-tax income on required operating cash | `3,000 × 3.990688% × 76% = 90.98770` |
| Equity hurdle | 9.29% |
| Diluted shares | 268.236 million |

## Change-log reconciliation

| Stage | Weighted value | Increment |
|---|---:|---:|
| Original model | $415.042728 | — |
| After R1 | $413.273229 | $(1.769500) |
| After R2 | $411.905248 | $(1.367981) |
| After R3 | $415.538311 | +$3.633063 |
| After R4 | $415.538311 | $0.000000 |

Every A/C/M/E change appears in the Refute change log. D remained floored at zero. Compare adopted no discrepancy, so it required no additional outcome change rows.

## Reprinted corrected schedules

Cash is received at each period end and discounted through repeated decimal multiplication by `1.0929`. USD millions.

### A — Agentic expansion

| Period end | Revenue | Net income | Owner cash | PV owner cash | Ending debt |
|---|---:|---:|---:|---:|---:|
| 2027-11-08 | 24,034.19 | 5,798.48 | 5,632.57 | 5,153.78 | 6,023.43 |
| 2028-11-08 | 27,277.49 | 6,816.10 | 6,458.34 | 5,407.04 | 6,183.94 |
| 2029-11-08 | 31,025.76 | 7,995.65 | 7,395.97 | 5,665.70 | 6,452.98 |
| 2030-11-08 | 35,103.61 | 9,183.33 | 8,286.74 | 5,808.48 | 6,855.22 |
| 2031-11-08 | 39,587.51 | 10,505.99 | 9,276.25 | 5,949.36 | 7,406.92 |
| 2032-11-08 | 45,254.41 | 12,179.87 | 10,617.91 | 6,230.98 | 8,107.67 |
| 2033-11-08 | 51,037.77 | 13,734.51 | 11,902.46 | 6,391.07 | 8,929.59 |
| 2034-11-08 | 56,755.95 | 15,050.85 | 13,013.54 | 6,393.70 | 9,843.59 |
| 2035-11-08 | 61,653.92 | 16,101.91 | 13,931.35 | 6,262.81 | 10,817.38 |
| 2036-11-08 | 65,041.75 | 16,717.43 | 14,427.60 | 5,934.58 | 11,844.68 |

### C — Platform compounding

| Period end | Revenue | Net income | Owner cash | PV owner cash | Ending debt |
|---|---:|---:|---:|---:|---:|
| 2027-11-08 | 23,826.95 | 5,638.80 | 5,622.35 | 5,144.43 | 5,956.38 |
| 2028-11-08 | 25,999.32 | 6,295.53 | 6,205.79 | 5,195.61 | 5,996.64 |
| 2029-11-08 | 28,335.65 | 6,974.25 | 6,719.97 | 5,147.85 | 6,110.72 |
| 2030-11-08 | 30,784.14 | 7,649.63 | 7,245.87 | 5,078.89 | 6,291.86 |
| 2031-11-08 | 33,227.49 | 8,306.83 | 7,733.41 | 4,959.85 | 6,549.12 |
| 2032-11-08 | 35,623.66 | 8,901.95 | 8,139.62 | 4,776.63 | 6,891.12 |
| 2033-11-08 | 37,927.36 | 9,417.31 | 8,474.77 | 4,550.56 | 7,313.98 |
| 2034-11-08 | 40,761.81 | 10,025.00 | 8,871.34 | 4,358.59 | 7,831.55 |
| 2035-11-08 | 43,489.17 | 10,589.41 | 9,268.50 | 4,166.64 | 8,424.15 |
| 2036-11-08 | 45,425.35 | 10,978.13 | 9,513.74 | 3,913.33 | 9,081.13 |

### M — Franchise maturity

| Period end | Revenue | Net income | Owner cash | PV owner cash | Ending debt |
|---|---:|---:|---:|---:|---:|
| 2027-11-08 | 23,658.02 | 5,544.03 | 5,756.33 | 5,267.03 | 5,853.75 |
| 2028-11-08 | 24,971.25 | 5,760.67 | 6,002.00 | 5,024.99 | 5,745.48 |
| 2029-11-08 | 26,056.17 | 5,916.85 | 6,132.69 | 4,697.96 | 5,648.65 |
| 2030-11-08 | 27,010.59 | 6,034.75 | 6,183.92 | 4,334.53 | 5,581.73 |
| 2031-11-08 | 27,939.06 | 6,138.58 | 6,196.44 | 3,974.11 | 5,555.77 |
| 2032-11-08 | 28,820.32 | 6,223.42 | 6,163.74 | 3,617.11 | 5,582.55 |
| 2033-11-08 | 29,697.65 | 6,302.88 | 6,077.37 | 3,263.27 | 5,683.72 |
| 2034-11-08 | 30,550.10 | 6,367.43 | 5,945.65 | 2,921.16 | 5,872.94 |
| 2035-11-08 | 31,372.85 | 6,415.81 | 5,809.42 | 2,611.61 | 6,144.99 |
| 2036-11-08 | 32,180.51 | 6,451.58 | 5,718.50 | 2,352.22 | 6,473.87 |

### E — Open-stack erosion

| Period end | Revenue | Net income | Owner cash | PV owner cash | Ending debt |
|---|---:|---:|---:|---:|---:|
| 2027-11-08 | 23,454.20 | 5,138.73 | 5,219.68 | 4,775.99 | 5,912.68 |
| 2028-11-08 | 23,745.51 | 4,386.94 | 4,518.07 | 3,782.62 | 5,853.85 |
| 2029-11-08 | 23,468.04 | 3,440.13 | 3,537.33 | 2,709.78 | 5,810.24 |
| 2030-11-08 | 22,843.75 | 2,474.39 | 2,537.46 | 1,778.60 | 5,781.95 |
| 2031-11-08 | 22,488.37 | 1,917.82 | 1,917.82 | 1,230.00 | 5,781.95 |
| 2032-11-08 | 22,374.71 | 1,562.96 | 1,547.52 | 908.14 | 5,788.87 |
| 2033-11-08 | 22,430.61 | 1,566.94 | 1,489.52 | 799.80 | 5,823.61 |
| 2034-11-08 | 22,603.66 | 1,664.61 | 1,539.78 | 756.51 | 5,879.61 |
| 2035-11-08 | 22,856.14 | 1,769.40 | 1,595.84 | 717.41 | 5,957.47 |
| 2036-11-08 | 23,198.98 | 1,883.14 | 1,642.92 | 675.79 | 6,065.24 |

### D — Funding failure receipts

| Period end | Revenue | Net income | Owner receipt/(funding) | Present value |
|---|---:|---:|---:|---:|
| 2027-11-08 | 22,921.03 | 4,583.69 | 4,033.59 | 3,690.72 |
| 2028-11-08 | 16,044.72 | (2,823.14) | (4,205.60) | (3,521.01) |
| 2029-11-08 | 0.00 | 0.00 | (6,000.00) | (4,596.32) |

D’s corrected unfloored value is **$(5.54)** per share; the common-equity floor continues to produce **$0.00**.

## Terminal and valuation recomputation

Terminal core owner cash excludes the separately modeled constant $90.9877 million operating-cash income; its perpetuity is added as `$90.9877 / 9.29%`.

| ID | PV explicit cash | Terminal revenue | Terminal core owner cash | Terminal value | PV terminal | Excess assets | Recomputed value | Prior value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 59,197.50 | 67,643.42 | 14,886.58 | 282,389.19 | 116,156.58 | 2,941.21 | **$664.70** | $664.70 |
| C | 47,292.39 | 47,015.24 | 9,738.23 | 169,169.99 | 69,585.55 | 2,941.21 | **$446.69** | $446.69 |
| M | 38,063.99 | 33,145.92 | 5,790.63 | 93,040.29 | 38,270.73 | 2,941.21 | **$295.55** | $295.55 |
| E | 18,134.65 | 23,546.97 | 1,574.49 | 21,191.07 | 8,716.63 | 2,941.21 | **$111.07** | $111.07 |
| D | — | — | — | — | — | 2,941.21 | **$0.00** | $0.00 |

The independently calculated unrounded weighted value is:

`0.17×664.69561745 + 0.48×446.69303433 + 0.27×295.54549624 + 0.075×111.06820874 + 0.005×0 = 415.53831109`

## Partition and JSON checks

- Ordered partition remains **D → E → A → C → M**.
- The order removes pairwise overlap; M remains the exhaustive residual.
- The corrected E share-loss test passes its representative `−5, −6, −7` path and rejects the `−5, 0, −5` counterexample.
- IDs are unique.
- Probabilities total exactly 1.000, within the required `1e-9`.
- JSON parses as five objects; probabilities and fair values are numeric.
- Weighted value from the JSON’s rounded values is $415.53895, which rounds to the table’s $415.54.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Agentic expansion | 17.0% | **$664.70** |
| C | Platform compounding | 48.0% | **$446.69** |
| M | Franchise maturity | 27.0% | **$295.55** |
| E | Open-stack erosion | 7.5% | **$111.07** |
| D | Funding failure | 0.5% | **$0.00** |

**Weighted fair value: $415.54**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute’s R4 correction was stated as applied, but the reusable stage-3 script still checked only TurboTax share at `t` and `t−2`. The script now also checks `t−1`. The E representative path remains persistently below the threshold. | Confirmed | Yes — [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/INTU/INTU-20261109T213926Z-8671/workings/03-model-dcf.ps1:256), before incomplete test → after complete three-observation test | A/C/M/E/D and weighted value: **$0.00**. |

```json
[
  {
    "id": "A",
    "name": "Agentic expansion",
    "description": "External AI distribution and the accountant and mid-market ecosystem become material new-customer channels while owner-cash margins remain above 21%.",
    "probability": 0.17,
    "fair_value": 664.70
  },
  {
    "id": "C",
    "name": "Platform compounding",
    "description": "Existing QuickBooks and tax workflow switching costs support renewed customer acquisition, service attachment, and durable owner cash generation.",
    "probability": 0.48,
    "fair_value": 446.69
  },
  {
    "id": "M",
    "name": "Franchise maturity",
    "description": "Customer acquisition remains weak, but switching costs preserve a mature cash-generative franchise driven by price, mix, and existing-customer cross-sell.",
    "probability": 0.27,
    "fair_value": 295.55
  },
  {
    "id": "E",
    "name": "Open-stack erosion",
    "description": "AI, migration tools, low-price tax products, or partner and regulatory displacement persistently erode customer demand, growth, and owner-cash margins.",
    "probability": 0.075,
    "fair_value": 111.07
  },
  {
    "id": "D",
    "name": "Funding failure",
    "description": "Severe operating, credit, legal, cyber, or partner losses close refinancing access and force default, rescue financing, or creditor-led restructuring.",
    "probability": 0.005,
    "fair_value": 0.00
  }
]
```