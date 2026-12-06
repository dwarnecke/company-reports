# IREN Limited — Review stage

## Conclusion

No errors required correction. The independently rebuilt schedules reproduce the Refute-stage values, the Compare stage made no changes, and all balance-sheet, cash-flow, probability, weighted-value and JSON checks pass.

- Exact weighted value: **$22.011135 per share**.
- Weighted value from displayed two-decimal outcome values: **$22.011200**.
- Final rounded value under either calculation: **$22.01 per share**.
- Probability total: **1.000000000000**.
- No new finding meets the policy’s change rule.
- No Review-stage change log is required.

Calculations are in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/IREN/IREN-20261115T074402Z-4820/workings/06-review-recompute.ps1). Values below are derived USD millions except rates, shares and per-share amounts.

## Source and applied-change verification

Sources were re-opened November 15, 2026, approximately 03:24–03:25 CST.

- **S1 — SEC/IREN, Form 10-Q for September 30, 2026**, filed November 5, 2026. Locators: [filing index](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/0001878848-26-000066-index.html); [cover-page security and shares table](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R1.htm), lines 20–39; [Note 22 potential securities table](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000066/R28.htm), lines 7–31; Note 11 for debt.
- **S2 — SEC/IREN, [Form 10-K for June 30, 2026](https://www.sec.gov/Archives/edgar/data/1878848/000187884826000052/iren-20260630.htm)**, filed August 27, 2026. Locators: Note 17, pp. F-37–F-38, capped calls; Note 23, pp. F-45–F-47, note principal, maturities, conversion prices and settlement; Note 24, p. F-49, NVIDIA Investment Rights.

| Finding | Evidence re-opened | Reproduced effect | Review conclusion |
|---|---|---:|---|
| R1 | S2 Note 24 reports rights for 30m shares at $70, expiring May 7, 2031, and says vested rights use the treasury-stock method only when dilutive. S1 Note 22 lists all 30m as anti-dilutive at September 30. These are sourced facts. | O1 +$2.788826; O2 +$0.391992; weighted +$1.041381. | Supported; no correction. |
| R2 | S2 reports $6.7457bn of outstanding convertible principal, six maturity/conversion-price combinations, issuer election of cash, shares or both, and capped calls that offset dilution or cash payments up to filed caps. S1 Note 22 lists 127.225107m potential note shares. Cash settlement/refinancing remains the disclosed model judgment. | O1 +$6.458097; O2 −$4.000459; weighted +$0.546417, reported as +$0.55. | Supported; no correction. |
| R3 | O3’s retained definition prohibits speculative debt-financed refresh. The prior schedule nevertheless borrowed in periods 8–10 and terminal. | O3 unfloored −$8.390433 → −$9.140624, a −$0.750191 effect; reported value remains $0. | Supported; no correction. |
| R4 | O4’s model rolls $3.617bn of aggregate tax losses into the terminal period but previously taxed the first positive terminal income immediately. This is a reproduced internal formula error, not a new tax assumption. | NOL shield PV $32.628222m; unfloored −$9.102966 → −$9.032209; reported value remains $0. | Supported; no correction. |

The Compare stage adopted no discrepancies, so it changed no outcome, probability or value.

## Touched baseline inputs

S1’s cover reports 424.357381m ordinary shares outstanding on October 30, 2026. S1 Note 22 reports 5.050763m options, 31.720097m RSUs, 30m NVIDIA rights and 127.225107m potential note shares.

The corrected denominator is therefore a derived amount:

`424.357381 + 5.050763 + 31.720097 = 461.128241m shares`

The $70 NVIDIA rights are excluded below the strike. Convertible notes remain debt claims under R2 rather than being included automatically as shares. Opening debt remains $10.208bn, comprising $6.745bn of convertible principal and $3.463bn of other debt and leases. No operating baseline was otherwise changed.

## Recomputed changed schedules

Each period ends on the anniversary of the November 15, 2026 valuation date. Owner cash equals:

`NI + D&A − capex − working-capital investment − other reinvestment + net borrowing`

Ending debt includes convertible principal. All balance-sheet roll-forwards and owner-cash bridges balance within $0.000000001m.

### O1 — Platform compounding

| End date | Revenue | EBIT | Interest | Tax | NI | D&A | Capex | WC invest. | Other reinvest. | Net borrow | Owner cash | PV | End debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 4,645.00 | 1,138.03 | 370.24 | 0.00 | 767.79 | 1,858.00 | 14,000.00 | −426.75 | 46.45 | 7,057.02 | −3,936.89 | −3,593.37 | 17,265.02 |
| 2028-11-15 | 11,966.00 | 3,350.48 | 917.48 | 308.51 | 2,124.49 | 5,025.72 | 11,000.00 | −433.95 | 119.66 | 3,395.99 | −139.51 | −116.22 | 20,661.01 |
| 2029-11-15 | 16,575.00 | 4,723.88 | 1,119.58 | 756.90 | 2,847.39 | 7,127.25 | 10,000.00 | −269.55 | 165.75 | 1,661.37 | 1,739.81 | 1,322.96 | 22,322.38 |
| 2030-11-15 | 19,200.00 | 5,664.00 | 1,179.46 | 941.75 | 3,542.79 | 8,256.00 | 10,000.00 | −68.75 | 192.00 | 1,120.35 | 2,795.89 | 1,940.49 | 23,442.73 |
| 2031-11-15 | 20,680.00 | 6,307.40 | 1,324.19 | 1,046.48 | 3,936.74 | 8,789.00 | 10,000.00 | −26.00 | 206.80 | 835.08 | 3,380.02 | 2,141.21 | 24,277.81 |
| 2032-11-15 | 21,712.00 | 6,665.58 | 1,457.97 | 1,093.60 | 4,114.02 | 9,119.04 | 10,200.00 | −48.40 | 217.12 | 749.81 | 3,614.15 | 2,089.75 | 25,027.62 |
| 2033-11-15 | 22,320.00 | 6,762.96 | 1,577.38 | 1,088.97 | 4,096.61 | 9,262.80 | 10,400.00 | −69.60 | 223.20 | 774.48 | 3,580.29 | 1,889.53 | 25,802.10 |
| 2034-11-15 | 22,656.00 | 6,774.14 | 1,806.15 | 1,043.28 | 3,924.72 | 9,288.96 | 10,600.00 | −83.20 | 226.56 | 872.64 | 3,342.96 | 1,610.33 | 26,674.74 |
| 2035-11-15 | 22,925.00 | 6,762.88 | 1,867.23 | 1,028.09 | 3,867.56 | 9,284.63 | 10,800.00 | −86.55 | 229.25 | 994.85 | 3,204.33 | 1,408.86 | 27,669.59 |
| 2036-11-15 | 23,229.00 | 6,852.56 | 1,936.87 | 1,032.29 | 3,883.39 | 9,291.60 | 11,000.00 | −84.80 | 232.29 | 1,113.53 | 3,141.03 | 1,260.53 | 28,783.12 |

### O2 — Contract harvest

| End date | Revenue | EBIT | Interest | Tax | NI | D&A | Capex | WC invest. | Other reinvest. | Net borrow | Owner cash | PV | End debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 3,842.00 | 729.98 | 370.24 | 0.00 | 359.74 | 1,613.64 | 9,000.00 | −166.90 | 19.21 | 4,343.20 | −2,535.73 | −2,314.46 | 14,551.20 |
| 2028-11-15 | 5,250.00 | 1,076.25 | 700.38 | 0.00 | 375.87 | 2,415.00 | 3,000.00 | 470.40 | 26.25 | 648.99 | −56.79 | −47.31 | 15,200.19 |
| 2029-11-15 | 4,950.00 | 990.00 | 710.02 | 0.00 | 279.98 | 2,376.00 | 1,500.00 | 585.00 | 24.75 | −159.75 | 386.48 | 293.88 | 15,040.44 |
| 2030-11-15 | 4,572.50 | 891.64 | 669.72 | 0.00 | 221.91 | 2,194.80 | 1,000.00 | 581.13 | 22.86 | −354.49 | 458.24 | 318.04 | 14,685.95 |
| 2031-11-15 | 4,292.00 | 901.32 | 711.21 | 0.00 | 190.11 | 1,974.32 | 800.00 | 485.98 | 21.46 | −400.13 | 456.86 | 289.42 | 14,285.82 |
| 2032-11-15 | 4,075.50 | 916.99 | 758.53 | 0.00 | 158.46 | 1,793.22 | 800.00 | 289.18 | 20.38 | −410.20 | 431.93 | 249.75 | 13,875.62 |
| 2033-11-15 | 3,920.00 | 940.80 | 796.74 | 0.00 | 144.06 | 1,646.40 | 1,000.00 | 142.23 | 19.60 | −290.75 | 337.89 | 178.32 | 13,584.88 |
| 2034-11-15 | 3,836.40 | 959.10 | 950.94 | 1.38 | 6.77 | 1,534.56 | 1,200.00 | 45.82 | 19.18 | −161.73 | 114.60 | 55.20 | 13,423.14 |
| 2035-11-15 | 3,808.60 | 1,028.32 | 939.62 | 18.63 | 70.07 | 1,447.27 | 1,400.00 | −1.39 | 19.04 | −17.77 | 81.92 | 36.02 | 13,405.37 |
| 2036-11-15 | 3,836.00 | 1,074.08 | 938.38 | 28.50 | 107.21 | 1,419.32 | 1,550.00 | 1.37 | 19.18 | 90.74 | 46.71 | 18.75 | 13,496.11 |

### O3 — Renewal squeeze

| End date | Revenue | EBIT | Interest | Tax | NI | D&A | Capex | WC invest. | Other reinvest. | Net borrow | Owner cash | PV | End debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 3,842.00 | 691.56 | 370.24 | 0.00 | 321.32 | 1,613.64 | 8,000.00 | −166.90 | 19.21 | 3,743.20 | −2,174.15 | −1,984.43 | 13,951.20 |
| 2028-11-15 | 5,250.00 | 918.75 | 652.38 | 0.00 | 266.37 | 2,520.00 | 2,500.00 | 770.40 | 26.25 | 465.99 | −44.29 | −36.90 | 14,417.19 |
| 2029-11-15 | 4,500.00 | 585.00 | 651.30 | 0.00 | −66.30 | 2,340.00 | 1,000.00 | 662.50 | −400.00 | −892.71 | 118.49 | 90.10 | 13,524.48 |
| 2030-11-15 | 3,420.00 | 307.80 | 563.61 | 0.00 | −255.81 | 1,846.80 | 600.00 | 646.00 | −400.00 | −829.17 | −84.17 | −58.42 | 12,695.31 |
| 2031-11-15 | 2,500.00 | 162.50 | 571.87 | 0.00 | −409.37 | 1,300.00 | 500.00 | 454.00 | −300.00 | −535.21 | −298.58 | −189.15 | 12,160.10 |
| 2032-11-15 | 1,890.00 | 132.30 | 609.73 | 0.00 | −477.43 | 907.20 | 500.00 | 269.50 | −200.00 | −279.79 | −419.51 | −242.57 | 11,880.31 |
| 2033-11-15 | 1,530.00 | 122.40 | 657.07 | 0.00 | −534.67 | 657.90 | 500.00 | 82.00 | 0.00 | −62.88 | −521.65 | −275.31 | 11,817.43 |
| 2034-11-15 | 1,320.00 | 145.20 | 827.22 | 0.00 | −682.02 | 501.60 | 500.00 | 39.50 | 0.00 | 0.00 | −719.92 | −346.79 | 11,817.43 |
| 2035-11-15 | 1,280.00 | 198.40 | 827.22 | 0.00 | −628.82 | 435.20 | 500.00 | 18.00 | 0.00 | 0.00 | −711.62 | −312.88 | 11,817.43 |
| 2036-11-15 | 1,296.00 | 246.24 | 827.22 | 0.00 | −580.98 | 414.72 | 500.00 | 0.80 | 0.00 | 0.00 | −667.06 | −267.70 | 11,817.43 |

R3 removes $31.40m, $68.60m and $71.32m of borrowing from periods 8–10, respectively, plus $70.82m from the terminal year.

### O4 — Delivery breach

| End date | Revenue | EBIT | Interest | Tax | NI | D&A | Capex | WC invest. | Other reinvest. | Net borrow | Owner cash | PV | End debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 1,520.00 | −836.00 | 439.50 | 0.00 | −1,275.50 | 1,368.00 | 5,000.00 | 932.20 | 0.00 | 0.00 | −5,839.70 | −5,330.14 | 10,208.00 |
| 2028-11-15 | 2,240.00 | −470.40 | 422.18 | 0.00 | −892.58 | 1,568.00 | 1,000.00 | 1,043.20 | −800.00 | −324.80 | −892.58 | −743.61 | 9,883.20 |
| 2029-11-15 | 2,800.00 | 56.00 | 358.32 | 0.00 | −302.32 | 1,540.00 | 600.00 | 433.60 | −600.00 | −1,106.40 | −302.32 | −229.89 | 8,776.80 |
| 2030-11-15 | 2,835.00 | 340.20 | 251.59 | 0.00 | 88.61 | 1,360.80 | 500.00 | 202.10 | −200.00 | −858.70 | 88.61 | 61.50 | 7,918.10 |
| 2031-11-15 | 2,665.00 | 439.73 | 249.19 | 0.00 | 190.53 | 1,172.60 | 500.00 | 89.80 | 0.00 | 0.00 | 773.33 | 489.90 | 7,918.10 |
| 2032-11-15 | 2,500.00 | 500.00 | 318.65 | 0.00 | 181.35 | 1,000.00 | 600.00 | 40.10 | 0.00 | 0.00 | 541.25 | 312.96 | 7,918.10 |
| 2033-11-15 | 2,340.00 | 514.80 | 379.72 | 0.00 | 135.08 | 865.80 | 700.00 | 20.40 | 0.00 | 0.00 | 280.48 | 148.03 | 7,918.10 |
| 2034-11-15 | 2,242.00 | 515.66 | 554.27 | 0.00 | −38.61 | 784.70 | 800.00 | 14.12 | 0.00 | 0.00 | −68.03 | −32.77 | 7,918.10 |
| 2035-11-15 | 2,218.40 | 554.60 | 554.27 | 0.00 | 0.33 | 732.07 | 900.00 | −1.42 | 0.00 | 0.00 | −166.18 | −73.06 | 7,918.10 |
| 2036-11-15 | 2,237.20 | 581.67 | 554.27 | 0.00 | 27.41 | 715.90 | 1,000.00 | 1.13 | 0.00 | 0.00 | −257.82 | −103.47 | 7,918.10 |

### Terminal and valuation reconciliation

| ID | Terminal revenue | Terminal NI | D&A | Capex | WC invest. | Other | Net borrow | Owner cash | Terminal value | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 23,809.73 | 3,957.15 | 9,523.89 | 11,275.00 | −110.96 | 238.10 | 1,126.95 | 3,205.85 | 45,408.67 | 18,222.95 |
| O2 | 3,893.54 | 114.92 | 1,440.61 | 1,573.25 | −6.12 | 19.47 | 87.59 | 56.52 | 701.27 | 281.43 |
| O3 | 1,308.96 | −578.52 | 418.87 | 505.00 | −0.65 | 0.00 | 0.00 | −664.00 | −7,756.99 | −3,112.96 |
| O4 | 2,259.57 | 26.25 | 723.06 | 1,010.00 | −0.66 | 0.00 | 0.00 | −260.03 | −3,037.78 | −1,219.09 |

| ID | Periods 1–10 PV | Terminal PV | NOL shield | Excess assets | Equity before capped-call residual | Residual claim | Unfloored/share | Reported/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 9,954.06 | 18,222.95 | 0.00 | 2,522.00 | 30,699.01 | 1,214.12 | 63.940762 | **63.94** |
| O2 | −922.40 | 281.43 | 0.00 | 2,522.00 | 1,881.03 | 0.00 | 4.079187 | **4.08** |
| O3 | −3,624.04 | −3,112.96 | 0.00 | 2,522.00 | −4,215.00 | 0.00 | −9.140624 | **0.00** |
| O4 | −5,500.54 | −1,219.09 | 32.63 | 2,522.00 | −4,165.01 | 0.00 | −9.032209 | **0.00** |

O1’s capped-call residual is solved simultaneously with its per-share value. O2–O4 have no residual conversion claim at their outcome values. All use 461.128241m shares.

### O5 — Capital restructuring

| Recovery item | Amount |
|---|---:|
| Gross recoverable assets | 12,200.60 |
| Resolution costs, 5% | −610.03 |
| Debt and senior claims | −15,497.00 |
| Common recovery | **−3,906.43** |
| Shares, millions | 461.128241 |
| Unfloored value per share | **−$8.471461** |
| Reported common value after floor | **$0.00** |

## Final validation

The prior change-log sequence reproduces as follows:

| Convention | O1 | O2 | O3 unfloored | O4 unfloored | O5 unfloored | Weighted reported value |
|---|---:|---:|---:|---:|---:|---:|
| Original model | 54.693838 | 7.687654 | −0.631027 | −1.914131 | −6.317472 | 20.423337 |
| After R1 | 57.482664 | 8.079646 | −0.663203 | −2.011732 | −6.639598 | 21.464718 |
| After R2 | 63.940762 | 4.079187 | −8.390433 | −9.102966 | −8.471461 | 22.011135 |
| Final after R3/R4 | 63.940762 | 4.079187 | −9.140624 | −9.032209 | −8.471461 | 22.011135 |

The final JSON parses as a five-element array, contains exactly `name`, `probability` and `fair_value`, and matches the outcome table row for row.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | 32% | **$63.94** |
| O2 | Contract harvest | 38% | **$4.08** |
| O3 | Renewal squeeze | 15% | **$0.00** |
| O4 | Delivery breach | 10% | **$0.00** |
| O5 | Capital restructuring | 5% | **$0.00** |

**Weighted fair value: $22.01 per share**

## Ledger

No errors needed fixing and no larger unsupported applied change was found; therefore no Review-stage ledger rows are added.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {"name": "Platform compounding", "probability": 0.32, "fair_value": 63.94},
  {"name": "Contract harvest", "probability": 0.38, "fair_value": 4.08},
  {"name": "Renewal squeeze", "probability": 0.15, "fair_value": 0.00},
  {"name": "Delivery breach", "probability": 0.10, "fair_value": 0.00},
  {"name": "Capital restructuring", "probability": 0.05, "fair_value": 0.00}
]
```