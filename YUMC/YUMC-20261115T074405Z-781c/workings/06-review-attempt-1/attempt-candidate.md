# YUMC Review

The final probability-weighted fair value remains **$46.37 per share**. W1 and W2, the only outcomes changed by Refute, independently reproduce their prior corrected values. Compare made no applied changes.

One small disclosure error was fixed: Refute stated R4’s weighted effect as −$0.956974; the reproduced amount is −$0.956974637, which rounds to **−$0.956975**. This does not change any outcome value or the weighted fair value.

All primary sources below were retrieved on **November 15, 2026 at 03:24 CST**.

## Inputs rechecked

Units are USD millions except ratios and per-share values.

| Input | Final value | Classification and derivation |
|---|---:|---|
| Valuation date | November 15, 2026 | Sourced from the shell |
| Equity hurdle `r` | 9.5600% | 5.1500% Treasury yield + 4.4100% ERP; unchanged |
| Issued shares, November 12 | 337.262762m | Sourced fact |
| Shares pending cancellation | 0.996186m | Derived sum of disclosed pending cancellations |
| Dilutive securities | 1.000000m | Existing model judgment |
| Diluted shares | **337.266576m** | Derived: 337.262762 − 0.996186 + 1.000000 |
| Post-balance-sheet repurchases | 2.584231m | Derived from mandate usage |
| Estimated post-balance-sheet cash use | $122.327532m | Derived estimate using the nine-month average price and 1% excise tax |
| Sunner markdown | $103.000000m | Derived: $244m carrying value − $141m quoted value |
| Excess assets | **$1,980.672468m** | Derived: $2,206m − $122.327532m − $103m |
| Opening operating invested capital | $5,439m | Unchanged; buybacks reduce cash and equity together, and the Sunner change affects only its equity-value add-back |
| Debt | $1,549m | Sourced balance-sheet amount |
| `L` | **28.4795%** | Derived: $1,549m ÷ $5,439m |

The November 13 return reports 337.262762 million closing issued shares and 10.655474 million repurchases under the mandate; its pending-cancellation schedule supports the 0.996186 million deduction. The October 2 return reports 8.151674 million mandate repurchases, including 0.080431 million purchased October 1. Thus post-September 30 repurchases equal `10.655474 − (8.151674 − 0.080431) = 2.584231m`. [HKEX, “Next Day Disclosure Return,” November 13, 2026, Section I pp.1–6 and Section II pp.8–9](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1113/2026111300659.pdf); [HKEX, October 2 return, Sections I–II pp.2–6](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1002/2026100202963.pdf).

The 10-Q confirms the repurchase history used to estimate cash and the 1% excise-tax treatment. The precise post-balance-sheet cash amount remains an estimate because Refute used the nine-month average purchase price rather than summing every subsequent transaction. [Yum China, Q3 2026 Form 10-Q, Note 6 p.15 and issuer-purchases table p.47](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

The filing reports equity investments of $390 million, including Sunner at a $244 million carrying amount versus approximately $141 million quoted market value. This supports R2’s $103 million markdown. [Yum China, Q3 2026 Form 10-Q, Note 3 pp.10–11 and Note 7 p.16](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

R3 and R4 remain supported as internal consistency corrections. The retained W1 definition specified a 12%–13% operating margin in years 1–5, while W2 specified 11.5%–12.0%; the original schedules exceeded those definitions. See the W1 and W2 rows in [02-weigh.md](C:/Users/Dylan/projects/company-reports/YUMC/YUMC-20261115T074405Z-781c/02-weigh.md). Management’s primary evidence separately targets 11.5% or higher in 2028; it does not override the representative paths already assigned to W1 and W2. [Yum China, “2025 Investor Day,” pp.43–44](https://ir.yumchina.com/static-files/49043920-a006-40d5-9828-aac117585ecc).

R7 also remains supported: the KFC licence automatically renews for successive 50-year terms, subject to good standing and Yum China not electing against renewal. [Yum China, Q3 2026 Form 10-Q, Note 1 p.9](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

The TTM operating baseline was not changed by Refute or Compare and therefore required no schedule correction. Post-September 30 repurchase cash is deducted from excess assets rather than from forecast owner cash, preventing double counting.

## Independent valuation comparison

| Outcome | Earlier corrected value | Review recomputation | Difference | PV owner cash | PV terminal | Excess assets | Equity value |
|---|---:|---:|---:|---:|---:|---:|---:|
| W1 | $64.752402 | **$64.752402** | $0.000000 | $8,663.939 | $11,194.209 | $1,980.672 | $21,838.821 |
| W2 | $54.277879 | **$54.277879** | $0.000000 | $7,515.370 | $8,810.072 | $1,980.672 | $18,306.114 |

Period 1 timing also reproduced:

- W1: `46/92 × $3,100m + $10,304m + 46/92 × $3,300m = $13,504m`.
- W2: `46/92 × $3,075m + $10,227.4m + 46/92 × $3,250m = $13,389.9m`.

## Changed schedule: W1 Brand platform

### Operations

| Period | End date | KFC revenue | PH revenue | Other revenue | Total revenue | OP margin | OP | Interest | Tax | NCI | Net income common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 10,040.6 | 2,631.2 | 832.2 | 13,504.0 | 12.00% | 1,620.5 | 27.9 | 433.2 | 60.3 | 1,099.1 |
| 2 | 2028-11-15 | 10,794.5 | 2,914.3 | 923.7 | 14,632.5 | 12.50% | 1,829.1 | 48.4 | 484.3 | 67.4 | 1,228.9 |
| 3 | 2029-11-15 | 11,585.2 | 3,215.2 | 1,016.1 | 15,816.6 | 12.90% | 2,040.3 | 63.8 | 537.6 | 74.8 | 1,364.1 |
| 4 | 2030-11-15 | 12,364.0 | 3,513.5 | 1,107.5 | 16,985.1 | 13.00% | 2,208.1 | 66.3 | 582.6 | 81.1 | 1,478.2 |
| 5 | 2031-11-15 | 13,086.8 | 3,795.9 | 1,196.1 | 18,078.8 | 13.00% | 2,350.2 | 68.7 | 620.6 | 86.4 | 1,574.6 |
| 6 | 2032-11-15 | 13,747.3 | 4,053.9 | 1,279.9 | 19,081.1 | 13.17% | 2,513.0 | 70.8 | 664.3 | 92.5 | 1,685.5 |
| 7 | 2033-11-15 | 14,341.4 | 4,285.2 | 1,356.7 | 19,983.3 | 13.33% | 2,663.8 | 72.9 | 704.7 | 98.1 | 1,788.1 |
| 8 | 2034-11-15 | 14,873.8 | 4,490.6 | 1,424.5 | 20,788.9 | 13.50% | 2,806.5 | 75.0 | 743.0 | 103.4 | 1,885.1 |
| 9 | 2035-11-15 | 15,347.3 | 4,663.1 | 1,481.5 | 21,491.9 | 13.66% | 2,935.8 | 77.1 | 777.6 | 108.2 | 1,972.9 |
| 10 | 2036-11-15 | 15,773.6 | 4,803.7 | 1,533.3 | 22,110.6 | 13.83% | 3,057.9 | 79.2 | 810.2 | 112.8 | 2,055.7 |

### Owner cash and balance sheet

| Period | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Ending debt | Ending IC | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 492.9 | 679.9 | 27.0 | 13.5 | 64.8 | 936.4 | 1,613.8 | 5,666.5 | 1.095600 | 854.7 |
| 2 | 519.5 | 702.4 | 29.3 | 14.6 | 64.6 | 1,066.7 | 1,678.4 | 5,893.3 | 1.200339 | 888.7 |
| 3 | 545.7 | 727.6 | 31.6 | 15.8 | 65.3 | 1,200.1 | 1,743.7 | 6,122.7 | 1.315092 | 912.5 |
| 4 | 577.5 | 747.3 | 34.0 | 17.0 | 62.9 | 1,320.2 | 1,806.6 | 6,343.5 | 1.440815 | 916.3 |
| 5 | 614.7 | 759.3 | 36.2 | 18.1 | 56.6 | 1,432.4 | 1,863.2 | 6,542.4 | 1.578556 | 907.4 |
| 6 | 639.2 | 782.3 | 34.3 | 19.1 | 56.0 | 1,544.9 | 1,919.2 | 6,738.9 | 1.729466 | 893.3 |
| 7 | 659.4 | 799.3 | 34.0 | 20.0 | 55.2 | 1,649.4 | 1,974.4 | 6,932.7 | 1.894803 | 870.5 |
| 8 | 675.6 | 810.8 | 33.3 | 20.8 | 53.9 | 1,749.8 | 2,028.3 | 7,121.9 | 2.075947 | 842.9 |
| 9 | 687.7 | 827.4 | 32.2 | 21.5 | 55.1 | 1,834.6 | 2,083.4 | 7,315.3 | 2.274407 | 806.6 |
| 10 | 707.5 | 840.2 | 33.2 | 22.1 | 53.5 | 1,921.3 | 2,136.9 | 7,503.3 | 2.491840 | 771.1 |

Terminal year: revenue **$22,663.346m**, operating margin **13.83%**, operating profit **$3,134.341m**, net income common **$2,107.105m**, D&A **$725.227m**, capex **$861.207m**, working-capital investment **$33.995m**, other reinvestment **$22.663m**, net investment **$192.638m**, net borrowing **$54.862m**, and owner cash **$1,969.329m**. Terminal value is **$27,894.184m**, discounted to **$11,194.209m**.

## Changed schedule: W2 White-space compounding

### Operations

| Period | End date | KFC revenue | PH revenue | Other revenue | Total revenue | OP margin | OP | Interest | Tax | NCI | Net income common |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 9,962.1 | 2,610.5 | 817.3 | 13,389.9 | 11.80% | 1,580.0 | 27.9 | 422.2 | 58.8 | 1,071.2 |
| 2 | 2028-11-15 | 10,595.8 | 2,855.0 | 890.9 | 14,341.7 | 12.00% | 1,721.0 | 48.1 | 455.0 | 63.3 | 1,154.6 |
| 3 | 2029-11-15 | 11,273.5 | 3,116.4 | 962.1 | 15,352.0 | 12.00% | 1,842.2 | 63.1 | 483.9 | 67.4 | 1,227.9 |
| 4 | 2030-11-15 | 11,938.7 | 3,372.6 | 1,029.5 | 16,340.7 | 12.00% | 1,960.9 | 65.2 | 515.6 | 71.8 | 1,308.3 |
| 5 | 2031-11-15 | 12,551.8 | 3,608.4 | 1,091.2 | 17,251.4 | 12.00% | 2,070.2 | 67.5 | 544.7 | 75.8 | 1,382.2 |
| 6 | 2032-11-15 | 13,124.3 | 3,820.1 | 1,151.3 | 18,095.7 | 12.00% | 2,171.5 | 69.7 | 571.7 | 79.6 | 1,450.5 |
| 7 | 2033-11-15 | 13,649.4 | 4,010.7 | 1,208.8 | 18,868.9 | 12.00% | 2,264.3 | 71.9 | 596.3 | 83.0 | 1,513.0 |
| 8 | 2034-11-15 | 14,142.1 | 4,178.6 | 1,263.2 | 19,583.9 | 12.00% | 2,350.1 | 74.2 | 619.0 | 86.2 | 1,570.7 |
| 9 | 2035-11-15 | 14,592.3 | 4,318.3 | 1,313.8 | 20,224.3 | 12.00% | 2,426.9 | 76.5 | 639.3 | 89.0 | 1,622.1 |
| 10 | 2036-11-15 | 14,997.6 | 4,448.5 | 1,359.7 | 20,805.8 | 12.00% | 2,496.7 | 78.9 | 657.6 | 91.5 | 1,668.6 |

### Owner cash and balance sheet

| Period | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Ending debt | Ending IC | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 495.4 | 657.8 | 20.1 | 6.7 | 53.9 | 935.9 | 1,602.9 | 5,628.2 | 1.095600 | 854.2 |
| 2 | 516.3 | 688.4 | 21.5 | 7.2 | 57.2 | 1,011.0 | 1,660.1 | 5,829.0 | 1.200339 | 842.2 |
| 3 | 545.0 | 713.9 | 23.0 | 7.7 | 56.8 | 1,085.1 | 1,716.9 | 6,028.6 | 1.315092 | 825.1 |
| 4 | 571.9 | 743.5 | 24.5 | 8.2 | 58.2 | 1,162.2 | 1,775.1 | 6,232.8 | 1.440815 | 806.6 |
| 5 | 603.8 | 776.3 | 25.9 | 8.6 | 59.0 | 1,234.1 | 1,834.0 | 6,439.8 | 1.578556 | 781.8 |
| 6 | 624.3 | 796.2 | 27.1 | 9.0 | 59.3 | 1,301.7 | 1,893.3 | 6,647.9 | 1.729466 | 752.7 |
| 7 | 641.5 | 811.4 | 28.3 | 9.4 | 59.1 | 1,364.6 | 1,952.4 | 6,855.5 | 1.894803 | 720.2 |
| 8 | 656.1 | 832.3 | 29.4 | 9.8 | 61.4 | 1,416.6 | 2,013.8 | 7,070.9 | 2.075947 | 682.4 |
| 9 | 667.4 | 849.4 | 30.3 | 10.1 | 63.4 | 1,463.0 | 2,077.1 | 7,293.4 | 2.274407 | 643.2 |
| 10 | 686.6 | 863.4 | 31.2 | 10.4 | 62.2 | 1,512.4 | 2,139.3 | 7,511.8 | 2.491840 | 606.9 |

Terminal year: revenue **$21,325.963m**, operating margin **12.00%**, operating profit **$2,559.116m**, net income common **$1,710.053m**, D&A **$703.757m**, capex **$885.027m**, working-capital investment **$31.989m**, other reinvestment **$10.663m**, net investment **$223.923m**, net borrowing **$63.772m**, and owner cash **$1,549.903m**. Terminal value is **$21,953.295m**, discounted to **$8,810.072m**.

## Applied-finding audit

| Finding | Reproduced effect | Prior disclosure | Review result |
|---|---:|---:|---|
| R1 | W1 −$0.247181; W2 −$0.261771; W3 −$0.283838; W4 −$0.311107; W5 −$0.336509; weighted −$0.278323 | Same | Reproduced |
| R2 | Every outcome and weighted −$0.305396 | Same | Reproduced |
| R3 | W1 −$0.350531; weighted −$0.042064 | Same | Reproduced |
| R4 | W2 −$2.518354; exact weighted −$0.956974637 | Weighted disclosed as −$0.956974 | Corrected to **−$0.956975** |
| R7 | Every outcome and weighted $0.00 | Same | Reproduced |

The prior change log contains R1 and R2 rows for all five outcomes, R3 for W1, R4 for W2, and R7’s non-valuation descriptive correction. All probabilities remain unchanged. No additional outcome or valuation change log is required in this stage.

The calculations, full-precision schedules, probability check, prior change-log check, and parsed JSON validation are reproducible in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/YUMC/YUMC-20261115T074405Z-781c/workings/06-review-final.ps1), SHA-256 `BB9456D9923DD9B9B00918869734AD1BDB1EF5D38A19834FAF00AD58FF1EABD6`.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Brand platform | 12% | **$64.75** |
| W2 | White-space compounding | 38% | **$54.28** |
| W3 | Value-volume balance | 28% | **$44.23** |
| W4 | Network saturation | 17% | **$28.71** |
| W5 | Brand displacement | 5% | **$14.24** |
|  | **Probability-weighted scenario value** | **100%** | **$46.37** |

**Weighted fair value: $46.37 per share.**

Exact calculation from unrounded values:

`0.12($64.752401829) + 0.38($54.277878515) + 0.28($44.232821313) + 0.17($28.707719195) + 0.05($14.244815258) = $46.373625049`.

The probabilities sum to **1.000000000**, and the JSON parses with exactly the required three fields and matches the rounded table.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute’s R4 ledger rounded the exact weighted effect `38% × −$2.518354308181 = −$0.956974637109` to −$0.956974. Correct six-decimal rounding is **−$0.956975**. The underlying outcome and weighted valuation already used the exact schedule, so only the disclosed effect required correction. | Confirmed | Yes | W1–W5 $0; weighted fair value **$0.00 exact**; R4’s reported weighted-effect line changes by **−$0.000001** |

```json
[
  {"name": "Brand platform", "probability": 0.12, "fair_value": 64.75},
  {"name": "White-space compounding", "probability": 0.38, "fair_value": 54.28},
  {"name": "Value-volume balance", "probability": 0.28, "fair_value": 44.23},
  {"name": "Network saturation", "probability": 0.17, "fair_value": 28.71},
  {"name": "Brand displacement", "probability": 0.05, "fair_value": 14.24}
]
```