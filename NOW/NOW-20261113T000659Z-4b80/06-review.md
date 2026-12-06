# ServiceNow (NOW) — Final Review

## Conclusion

The corrected model reproduces without a valuation change. The four surviving outcomes, their probabilities, per-share values, and **$87.99 weighted fair value** all reconcile independently from the drivers.

One small Compare-stage wording error was corrected: $16.231 billion of FY2026 revenue was described as entirely “reported plus guided.” Only subscription revenue is guided; the total also includes the model’s $118 million professional-services assumption. This has no valuation effect. Two previously identified larger assumption limitations remain unapplied.

All calculations use decimal arithmetic and are reproduced in [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261113T000659Z-4b80/workings/06-review-final-check.ps1).

## Control checks

| Check | Result |
|---|---:|
| TTM revenue | $15,431m |
| TTM common net income | $1,445m |
| TTM D&A | $1,267m |
| TTM capex | $584m |
| TTM working-capital investment | $428m |
| Owner cash before acquisitions and borrowing | $1,700m |
| Equity hurdle | 5.10% Treasury + 4.41% ERP = **9.51%** |
| Diluted shares | **1,045.986m** |
| Correct excess assets | **$7,511m** |
| Probability sum | **1.000000000** |
| Maximum balance-sheet/leverage identity error | Less than \(2\times10^{-24}\) |
| Weighted value from unrounded outcomes | $87.9894358 → **$87.99** |
| Weighted value from displayed outcome values | $87.9873 → **$87.99** |
| Change-log completeness | Every changed or removed O1–O5 present |
| JSON parse and schema | Passed; four objects and exactly three required fields each |

The TTM inputs reconcile to the [2025 Form 10-K, income and cash-flow statements pp.71–73](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm) and [Q3 2026 Form 10-Q, financial statements pp.1–6](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

## Applied-finding audit

### R1 — Terminal transition

The original Gordon calculation began while debt was growing at rates different from terminal growth, so interest, net income, and FCFE had not reached steady state. Reprojecting the terminal cash flows recursively for 500 periods leaves a residual below $0.000000001 per share.

| Outcome | Before R1 | After R1 | Effect |
|---|---:|---:|---:|
| O1 | $127.33 | $126.14 | $(1.18) |
| O2 | $96.17 | $95.48 | $(0.68) |
| O3 | $45.86 | $45.21 | $(0.64) |
| O4 | $58.06 | $57.12 | $(0.94) |
| O5, before removal | $48.44 | $48.66 | +$0.22 |
| Weighted | $88.98 | $88.20 | **$(0.78)** |

The effect reproduces. No correction is required.

### R2 — Unsupported cash roll-forward

The removed $224.91 million equaled an estimated post-September owner-cash amount based on an unnormalized TTM margin. The filing confirms that:

- 9M2026 cash flow removes a $367 million unrealized strategic-investment gain.
- During the same period, ServiceNow paid $9.167 billion for business combinations, repurchased $2.225 billion of shares, and completed substantial borrowing and repayment transactions.
- The last sourced balance sheet reports $2.393 billion cash, $4.568 billion marketable securities, and $2.050 billion strategic investments.

These facts do not establish the November 12 cash balance. [ServiceNow Q3 2026 Form 10-Q, balance sheet p.1 and cash-flow statement p.6](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

Removing $224.91 million reduces every outcome by $0.2150, rounded to **$0.22 per share**, and reduces the weighted value by the same amount. The effect reproduces.

### R3 — Federal condition

The filing reconfirms that the federal channel partner represented 12% of revenue and 20% of receivables, while DOJ commenced an investigation and the Army Suspension and Debarment Office was notified. The company cannot predict the outcome. [Q3 Form 10-Q, Note 2 p.8 and Note 18 pp.27–28](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

The calculation also reproduces:

\[
95.27-48.45=46.82
\]

\[
3\%\times46.82=1.40\text{ per share}
\]

Moving O5’s 3% commercial-core probability to O2 and deducting the $1.40 condition from every surviving outcome has exactly zero unrounded weighted effect. O5 is eliminated, O2 rises from 48% to 51%, and the probabilities total exactly 1.

## Changed valuation schedules

The operating drivers were not changed by Refute or Compare. The schedules below reprint only the four outcomes whose valuation schedules changed through the recursive terminal value, corrected excess assets, and federal-condition adjustment. Amounts are USD millions except per-share values.

### O1 — Control Layer

| Year | End | Revenue | Net income | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 19,207.11 | 2,333.26 | 1,536.57 | 576.21 | 192.07 | 384.14 | (220.48) | 2,496.92 | 2,280.09 |
| 2 | 2028-11-12 | 23,048.53 | 3,118.78 | 1,613.40 | 691.46 | 207.44 | 460.97 | (145.52) | 3,226.79 | 2,690.69 |
| 3 | 2029-11-12 | 27,421.22 | 4,364.03 | 1,645.27 | 822.64 | 219.37 | 548.42 | (31.48) | 4,387.40 | 3,340.76 |
| 4 | 2030-11-12 | 32,341.62 | 5,474.46 | 1,617.08 | 1,051.10 | 226.39 | 646.83 | 176.35 | 5,343.56 | 3,715.48 |
| 5 | 2031-11-12 | 37,166.04 | 6,667.27 | 1,672.47 | 1,300.81 | 223.00 | 743.32 | 341.31 | 6,413.92 | 4,072.44 |
| 6 | 2032-11-12 | 41,605.93 | 7,884.87 | 1,768.25 | 1,560.22 | 208.03 | 832.12 | 477.60 | 7,530.35 | 4,366.09 |
| 7 | 2033-11-12 | 45,339.45 | 9,051.33 | 1,858.92 | 1,813.58 | 226.70 | 906.79 | 624.55 | 8,587.74 | 4,546.76 |
| 8 | 2034-11-12 | 48,501.31 | 10,173.47 | 1,940.05 | 1,940.05 | 242.51 | 970.03 | 695.94 | 9,656.88 | 4,668.81 |
| 9 | 2035-11-12 | 51,398.78 | 11,301.48 | 2,055.95 | 2,055.95 | 256.99 | 1,027.98 | 737.52 | 10,754.02 | 4,747.74 |
| 10 | 2036-11-12 | 54,205.85 | 12,467.35 | 2,168.23 | 2,168.23 | 271.03 | 1,084.12 | 777.80 | 11,889.99 | 4,793.40 |

| Valuation component | Amount |
|---|---:|
| Explicit PV | $39,222.27m |
| Recursive terminal PV | $84,987.67m |
| Excess assets | $7,511.00m |
| Stand-alone value | $125.93/share |
| Federal condition | $(1.40)/share |
| Final value | **$124.53/share** |

### O2 — Workflow Compounder

| Year | End | Revenue | Net income | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 18,824.83 | 1,854.19 | 1,505.99 | 564.74 | 150.60 | 282.37 | (291.73) | 2,070.73 | 1,890.91 |
| 2 | 2028-11-12 | 22,093.11 | 2,491.16 | 1,546.52 | 662.79 | 176.74 | 331.40 | (215.57) | 2,651.17 | 2,210.70 |
| 3 | 2029-11-12 | 25,916.90 | 3,280.86 | 1,555.01 | 777.51 | 181.42 | 388.75 | (119.00) | 3,369.20 | 2,565.46 |
| 4 | 2030-11-12 | 30,389.49 | 4,122.33 | 1,519.47 | 942.07 | 212.73 | 455.84 | 52.33 | 4,083.49 | 2,839.33 |
| 5 | 2031-11-12 | 34,309.46 | 4,964.86 | 1,543.93 | 1,097.90 | 205.86 | 514.64 | 157.54 | 4,847.93 | 3,078.13 |
| 6 | 2032-11-12 | 37,715.35 | 5,799.36 | 1,584.04 | 1,244.61 | 188.58 | 565.73 | 238.12 | 5,622.61 | 3,259.98 |
| 7 | 2033-11-12 | 40,714.70 | 6,629.37 | 1,628.59 | 1,384.30 | 203.57 | 610.72 | 327.16 | 6,386.52 | 3,381.33 |
| 8 | 2034-11-12 | 43,346.94 | 7,450.62 | 1,647.18 | 1,517.14 | 216.73 | 650.20 | 422.95 | 7,136.67 | 3,450.37 |
| 9 | 2035-11-12 | 45,716.10 | 8,271.95 | 1,645.78 | 1,600.06 | 228.58 | 685.74 | 498.54 | 7,901.88 | 3,488.56 |
| 10 | 2036-11-12 | 47,991.56 | 9,118.40 | 1,679.70 | 1,679.70 | 239.96 | 719.87 | 550.90 | 8,709.47 | 3,511.19 |

| Valuation component | Amount |
|---|---:|
| Explicit PV | $29,675.97m |
| Recursive terminal PV | $62,463.70m |
| Excess assets | $7,511.00m |
| Stand-alone value | $95.27/share |
| Federal condition | $(1.40)/share |
| Final value | **$93.86/share** |

### O3 — Suite Compression

| Year | End | Revenue | Net income | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 17,911.68 | 1,650.21 | 1,343.38 | 716.47 | 268.68 | 447.79 | 51.40 | 1,612.05 | 1,472.06 |
| 2 | 2028-11-12 | 19,867.60 | 1,690.98 | 1,291.39 | 794.70 | 238.41 | 496.69 | 136.84 | 1,589.41 | 1,325.34 |
| 3 | 2029-11-12 | 21,833.67 | 1,932.74 | 1,200.85 | 873.35 | 218.34 | 545.84 | 250.63 | 1,746.69 | 1,330.01 |
| 4 | 2030-11-12 | 23,776.77 | 2,245.63 | 1,141.29 | 951.07 | 190.21 | 594.42 | 341.17 | 1,992.38 | 1,385.34 |
| 5 | 2031-11-12 | 25,423.88 | 2,551.85 | 1,067.80 | 1,016.96 | 177.97 | 635.60 | 437.77 | 2,226.90 | 1,413.94 |
| 6 | 2032-11-12 | 26,807.22 | 2,849.54 | 1,018.67 | 1,072.29 | 160.84 | 670.18 | 507.74 | 2,472.65 | 1,433.64 |
| 7 | 2033-11-12 | 28,004.30 | 3,142.73 | 1,008.15 | 1,120.17 | 140.02 | 700.11 | 546.49 | 2,737.08 | 1,449.14 |
| 8 | 2034-11-12 | 29,118.12 | 3,440.27 | 1,019.13 | 1,164.72 | 145.59 | 727.95 | 584.94 | 3,006.08 | 1,453.35 |
| 9 | 2035-11-12 | 30,205.14 | 3,747.68 | 1,057.18 | 1,208.21 | 151.03 | 755.13 | 606.78 | 3,297.28 | 1,455.70 |
| 10 | 2036-11-12 | 31,258.95 | 4,063.66 | 1,094.06 | 1,250.36 | 156.29 | 781.47 | 627.95 | 3,597.55 | 1,450.34 |

| Valuation component | Amount |
|---|---:|
| Explicit PV | $14,168.86m |
| Recursive terminal PV | $25,386.73m |
| Excess assets | $7,511.00m |
| Stand-alone value | $45.00/share |
| Federal condition | $(1.40)/share |
| Final value | **$43.59/share** |

### O4 — Acquisition Overreach

| Year | End | Revenue | Net income | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 18,094.58 | 970.04 | 1,628.51 | 633.31 | 180.95 | 542.84 | (155.78) | 1,085.67 | 991.39 |
| 2 | 2028-11-12 | 20,281.68 | 1,376.51 | 1,622.53 | 709.86 | 202.82 | 608.45 | (58.20) | 1,419.72 | 1,183.84 |
| 3 | 2029-11-12 | 22,518.70 | 2,065.06 | 1,576.31 | 788.15 | 202.67 | 675.56 | 51.70 | 2,026.68 | 1,543.21 |
| 4 | 2030-11-12 | 24,770.57 | 2,513.24 | 1,560.55 | 928.90 | 198.16 | 743.12 | 177.72 | 2,381.32 | 1,655.78 |
| 5 | 2031-11-12 | 26,752.22 | 2,975.31 | 1,524.88 | 1,070.09 | 187.27 | 802.57 | 307.09 | 2,747.36 | 1,744.40 |
| 6 | 2032-11-12 | 28,487.10 | 3,446.19 | 1,481.33 | 1,210.70 | 170.92 | 854.61 | 433.28 | 3,124.57 | 1,811.62 |
| 7 | 2033-11-12 | 30,049.63 | 3,928.40 | 1,472.43 | 1,352.23 | 150.25 | 901.49 | 534.66 | 3,531.52 | 1,869.76 |
| 8 | 2034-11-12 | 31,543.16 | 4,431.40 | 1,482.53 | 1,419.44 | 157.72 | 946.29 | 597.45 | 3,987.92 | 1,928.04 |
| 9 | 2035-11-12 | 33,034.49 | 4,963.22 | 1,519.59 | 1,486.55 | 165.17 | 991.03 | 644.65 | 4,484.70 | 1,979.93 |
| 10 | 2036-11-12 | 34,516.20 | 5,522.59 | 1,553.23 | 1,553.23 | 172.58 | 1,035.49 | 693.38 | 5,007.90 | 2,018.92 |

| Valuation component | Amount |
|---|---:|
| Explicit PV | $16,726.89m |
| Recursive terminal PV | $35,285.56m |
| Excess assets | $7,511.00m |
| Stand-alone value | $56.91/share |
| Federal condition | $(1.40)/share |
| Final value | **$55.50/share** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Control Layer | 0.22 | **$124.53** |
| O2 | Workflow Compounder | 0.51 | **$93.86** |
| O3 | Suite Compression | 0.19 | **$43.59** |
| O4 | Acquisition Overreach | 0.08 | **$55.50** |

**Weighted fair value: $87.99 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Compare C4 described $16.231bn FY2026 revenue as entirely “reported plus guided.” The release guides only Q4 subscription revenue of $4.245–$4.255bn. Correct construction: $11.863bn 9M total revenue + $4.250bn subscription midpoint + $0.118bn modeled professional services = $16.231bn. Even excluding all Q4 services, $16.108bn exceeds the outside report’s $15.8bn upper estimate. Wording corrected; conclusion unchanged. [Q3 release, Financial Outlook](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000092/erq3fy26.htm) | Confirmed | Yes | O1–O4 and weighted **$0.00**; narrative-source correction only |
| V2 | Assumption | “Other reinvestment” may combine genuine future acquisition cash with integration, security, hosting, R&D, and platform spending already included in GAAP expenses. The filing confirms those operating-expense classifications. Recommendation remains to separate unexpensed acquisitions from operating costs when disclosure permits. [Q3 Form 10-Q, MD&A pp.34–35](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm) | Partly confirmed | No | O1–O4 and weighted: cannot compute because disclosures do not separate forecast acquisition cash from already-expensed activity |
| V3 | Assumption | Structural switching costs support a moat, but available segment reporting does not verify the modeled terminal incremental returns. ServiceNow reports one consolidated segment and no product-level profitability or reinvestment. Recommendation remains to treat terminal RONIC as a material uncertainty. [Q3 Form 10-Q, Notes 10 and 19 and MD&A](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm) | Unresolved | No | O1–O4 and weighted: cannot compute without product-level revenue, retention, operating profit, and reinvestment |

```json
[
  {"name": "Control Layer", "probability": 0.22, "fair_value": 124.53},
  {"name": "Workflow Compounder", "probability": 0.51, "fair_value": 93.86},
  {"name": "Suite Compression", "probability": 0.19, "fair_value": 43.59},
  {"name": "Acquisition Overreach", "probability": 0.08, "fair_value": 55.50}
]
```