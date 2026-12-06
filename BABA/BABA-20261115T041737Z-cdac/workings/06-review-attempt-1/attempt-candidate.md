# BABA — Final Review

The final DCF passes. All five outcomes independently reproduce to the cent, probabilities sum exactly to 1.00, and both the unrounded schedules and rounded outcome table produce **US$168.57/ADS**.

One small error was fixed: Refute finding R1 reported O2’s sensitivity effect as −$1.59 by subtracting rounded endpoints. The unrounded calculation is −$1.598925, which rounds to **−$1.60**. This affects only the sensitivity’s displayed effect—not either endpoint, any primary valuation, or the weighted value.

No numerical schedule changed after Model, so no schedule is reprinted.

## Independent recomputation

RMB millions except USD/ADS. Calculated independently from the recorded segment drivers, margins, reinvestment ratios, leverage, discount rate and terminal assumptions in [06-review-baba-final.ps1](</C:/Users/Dylan/projects/company-reports/BABA/BABA-20261115T041737Z-cdac/workings/06-review-baba-final.ps1>).

| ID | Timing checked | PV explicit owner cash | Terminal value | PV terminal | Equity value | Recomputed USD/ADS | Earlier USD/ADS |
|---|---|---:|---:|---:|---:|---:|---:|
| O1 | 2027-11-14–2036-11-14 | 1,320,179.17 | 6,851,898.36 | 2,749,733.95 | 4,851,835.12 | **288.95** | **288.95** |
| O2 | 2027-11-14–2036-11-14 | 789,104.99 | 3,324,300.00 | 1,334,074.17 | 2,905,101.16 | **173.01** | **173.01** |
| O3 | 2027-11-14–2036-11-14 | 411,242.39 | 2,245,082.29 | 900,973.52 | 2,094,137.91 | **124.71** | **124.71** |
| O4 | 2027-11-14–2036-11-14 | 191,186.40 | 892,939.92 | 358,345.54 | 1,331,453.94 | **79.29** | **79.29** |
| O5 | 2027-11-14–2036-11-14 | 75,093.40 | 422,957.13 | 169,736.84 | 1,026,752.24 | **61.15** | **61.15** |

No post-model finding touched the trailing baseline, opening operating balance sheet, discount timing, terminal growth, diluted count or excess assets.

## Applied-change checks

- **R1:** Recalculation confirms the corrected year-5-ratios sensitivity at O1–O5 values of **$251.19, $166.34, $118.46, $87.63 and $64.25**, weighted **$157.12**, versus the incorrectly constructed terminal-only sensitivity of **$160.12**. The corrected signed effects are **−$10.30, −$1.60, −$2.05, +$3.36 and +$0.94**, weighted **−$3.00**.

- **R5:** The Federal Register identifies Alibaba on the Section 1260H list. Alibaba’s filed Exhibit 99.1 states that the present prohibition concerns Defense Department procurement, says Alibaba has no such business, and says the listing itself imposes no other export controls, sanctions or securities restriction. The O1/O4 narrative condition remains supported; no numerical effect can be sourced. [Federal Register, 91 FR 35189, Alibaba entry](https://www.federalregister.gov/documents/2026/06/10/2026-11571/notice-of-availability-of-designation-of-chinese-military-companies); [Alibaba Form 6-K Exhibit 99.1, paragraphs 1–3](https://www.sec.gov/Archives/edgar/data/1577552/000110465926071542/tm2617210d1_ex99-1.htm).

- **C7:** Management explicitly targeted overall quick-commerce profitability in FY2029 and said the business could contribute approximately 30% of platform GMV in the long term. This supports adding the observable to O2/O3/O5, but does not supply revenue, margin, capital or timing inputs suitable for changing their values or probabilities. [Alibaba June-quarter 2026 call, p. 10](https://data.alibabagroup.com/ecms-files/1567773279/9ce4254c-6ac3-4fea-a278-cbb999f5306a/CN%20Jun%202026%20Q%20-%20Alibaba%20Earnings%20Call.pdf).

## Final checks

- Probability sum: **1.000000000**
- Weighted value from unrounded recomputed DCFs: **US$168.57**
- Weighted value from displayed outcome values:  
  `0.24×288.95 + 0.31×173.01 + 0.25×124.71 + 0.12×79.29 + 0.08×61.15 = 168.5654`, rounded to **US$168.57**
- Every outcome has an ID, name, probability and value.
- R5 covers O1/O4 and C7 covers O2/O3/O5 in their respective change logs.
- Final JSON parses as five objects, contains exactly `name`, `probability` and `fair_value`, and matches the table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | AI Flywheel | **0.24** | **US$288.95/ADS** |
| **O2** | Disciplined Core | **0.31** | **US$173.01/ADS** |
| **O3** | Investment Treadmill | **0.25** | **US$124.71/ADS** |
| **O4** | Cloud Overbuild | **0.12** | **US$79.29/ADS** |
| **O5** | Commerce Erosion | **0.08** | **US$61.15/ADS** |

**Weighted fair value: US$168.57/ADS**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **V1** | Calculation error | Refute R1 stated O2’s sensitivity effect as −$1.59 from rounded endpoints. Unrounded values are $167.9348722016 before and $166.3359469131 after; the difference is −$1.5989252885, which rounds to **−$1.60**. | **Confirmed** | **Yes; R1 effect corrected from −$1.59 to −$1.60** | Primary O1–O5 and weighted values: **$0.00**. O2 sensitivity-effect display: **−$0.01 correction**; sensitivity endpoints remain $167.93 and $166.34, and weighted sensitivity effect remains **−$3.00**. |

```json
[
  {"name": "AI Flywheel", "probability": 0.24, "fair_value": 288.95},
  {"name": "Disciplined Core", "probability": 0.31, "fair_value": 173.01},
  {"name": "Investment Treadmill", "probability": 0.25, "fair_value": 124.71},
  {"name": "Cloud Overbuild", "probability": 0.12, "fair_value": 79.29},
  {"name": "Commerce Erosion", "probability": 0.08, "fair_value": 61.15}
]
```