# RDDT final review

The corrected model passes the final review. All four outcomes changed in Refute and were therefore rebuilt from their retained drivers. Compare adopted no discrepancies.

One immaterial display error was corrected: Refute’s valuation-components table understated the rounded equity values for O2 and O3 by $0.001 million. Exact per-share values, probabilities, and the weighted fair value were already correct, so the correction has no per-share effect.

All amounts are USD millions except per-share values. The reproducible calculations are in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261115T074403Z-8123/workings/06-review-recompute.ps1).

## Constants and baseline affected by the changes

- Valuation date: November 15, 2026.
- Equity hurdle: 9.56%.
- Diluted shares: 206.3 million.
- Excess assets: $2,570.265492 million.
- Debt and financing share `L`: zero.
- Period `t` ends exactly `t` years after the valuation date.
- Owner cash equals net income plus D&A, less capex, working-capital investment and other identified reinvestment. Net borrowing is zero.

| Baseline item | Recomputed value |
|---|---:|
| TTM costs and expenses | 2,180.838 |
| TTM SBC expense | 385.772 |
| TTM D&A | 16.879 |
| Cash operating costs | 1,778.187 |
| Opening operating cash | 600.000 |
| Cash-cost coverage ratio | 0.337422330 |
| Coverage period | 4.049068 months |
| Opening operating NWC | 474.248 |
| Opening net fixed/other operating assets | 74.028 |
| Opening invested capital | 1,148.276 |
| Debt | 0 |
| `L` | 0% |

The $600 million starting balance and its derivation are recorded in [01-research.md](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261115T074403Z-8123/01-research.md:154). The original model then held that balance constant, as shown in [03-model.md](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261115T074403Z-8123/03-model.md:123).

The underlying primary source was rechecked: **SEC, Reddit, Inc., Form 10-Q for the quarter ended September 30, 2026**, liquidity discussion pp. 31–32 and Notes 8–9, retrieved November 15, 2026 at 03:02 CST. It supports Reddit’s working-capital, seasonal-liquidity and cloud-commitment exposure, but does not prescribe a minimum-cash formula. The 4.049-month coverage rule therefore remains a labeled judgment. ([SEC filing](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm))

## Applied-change verification

### R1 — retained endpoints

The Weigh stage fixed the following endpoints in [02-weigh.md](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261115T074403Z-8123/02-weigh.md:170). The original Model schedules did not reproduce them, and no sourced finding changed them.

| Outcome | Period-5 revenue | Period-10 revenue | Fixed-cash owner margin P5 / P10 |
|---|---:|---:|---:|
| O1 | 6,212.841 | 9,128.702 | 27% / 28% |
| O2 | 4,752.625 | 6,065.687 | 21% / 22% |
| O3 | 6,772.209 | 10,906.710 | 30% / 32% |
| O4 | 2,843.250 | 3,296.106 | 7% / 10% |

The review reproduces R1’s exact effects:

| Outcome | Original model | Endpoint-corrected | Exact effect |
|---|---:|---:|---:|
| O1 | 158.888044 | 157.317164 | −1.570880 |
| O2 | 87.648940 | 85.973936 | −1.675004 |
| O3 | 211.388981 | 202.835109 | −8.553873 |
| O4 | 33.230893 | 32.762804 | −0.468089 |
| Probability-weighted | 112.421309 | 110.314691 | −2.106618 |

This remains a confirmed calculation error under the change rule.

### R2 — operating-cash roll

R2 rolls the same historical coverage ratio with cash operating costs and records the annual change as other identified reinvestment. The filing supports the need for operating liquidity, while the exact coverage ratio remains an estimate rather than a company fact.

| Outcome | After R1 | Final value | Exact R2 effect |
|---|---:|---:|---:|
| O1 | 157.317164 | 151.908794 | −5.408371 |
| O2 | 85.973936 | 82.887390 | −3.086546 |
| O3 | 202.835109 | 196.831070 | −6.004039 |
| O4 | 32.762804 | 31.262133 | −1.500672 |
| Probability-weighted | 110.314691 | 106.498410 | −3.816281 |

R2 remains partly confirmed and properly labeled as an estimate. Its evidence, treatment and limitations are stated in [04-refute.md](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261115T074403Z-8123/04-refute.md:42).

Every outcome affected by R1 and R2 appears in Refute’s change log. Compare adopted no discrepancy and therefore correctly added no change-log rows.

## Recomputed corrected schedules

`Δ operating cash` is other identified reinvestment. Discount factors are cumulative at 9.56%. Owner cash is discounted at each period end.

### O1 — Direct Destination

| End date | Revenue | Operating margin | Net income | D&A | Capex | WC investment | Operating cash | Δ operating cash | Owner cash | Discount factor | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 4,196.277 | 30.0000% | 1,195.939 | 23.080 | 14.687 | 177.184 | 770.967 | 170.967 | 856.181 | 1.095600000 | 781.472 |
| 2028-11-15 | 4,756.158 | 32.7339% | 1,370.051 | 25.683 | 18.073 | 89.581 | 862.214 | 91.247 | 1,196.833 | 1.200339360 | 997.079 |
| 2029-11-15 | 5,290.281 | 34.4678% | 1,495.225 | 28.038 | 21.161 | 85.460 | 946.120 | 83.906 | 1,332.737 | 1.315091803 | 1,013.417 |
| 2030-11-15 | 5,773.634 | 36.2017% | 1,630.322 | 30.023 | 24.249 | 77.337 | 1,018.461 | 72.341 | 1,486.418 | 1.440814579 | 1,031.651 |
| 2031-11-15 | 6,212.841 | 36.9356% | 1,744.012 | 31.685 | 27.958 | 70.273 | 1,101.724 | 83.263 | 1,594.204 | 1.578556453 | 1,009.913 |
| 2032-11-15 | 6,836.811 | 37.0681% | 1,926.051 | 34.184 | 32.133 | 99.835 | 1,209.547 | 107.823 | 1,720.444 | 1.729466450 | 994.783 |
| 2033-11-15 | 7,452.901 | 37.4006% | 2,118.447 | 37.265 | 36.519 | 98.574 | 1,322.757 | 113.210 | 1,907.408 | 1.894803442 | 1,006.652 |
| 2034-11-15 | 8,050.385 | 37.7331% | 2,308.620 | 40.252 | 41.057 | 95.597 | 1,419.768 | 97.011 | 2,115.206 | 2.075946652 | 1,018.912 |
| 2035-11-15 | 8,612.644 | 37.9656% | 2,485.077 | 43.063 | 45.647 | 89.961 | 1,526.703 | 106.935 | 2,285.597 | 2.274407151 | 1,004.920 |
| 2036-11-15 | 9,128.702 | 38.0980% | 2,643.170 | 45.644 | 50.208 | 82.569 | 1,614.100 | 87.397 | 2,468.639 | 2.491840475 | 990.689 |

### O2 — Search Symbiosis

| End date | Revenue | Operating margin | Net income | D&A | Capex | WC investment | Operating cash | Δ operating cash | Owner cash | Discount factor | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 3,797.885 | 29.0000% | 1,046.317 | 20.888 | 13.293 | 106.351 | 710.587 | 110.587 | 836.975 | 1.095600000 | 763.943 |
| 2028-11-15 | 4,075.201 | 28.7416% | 1,054.150 | 22.006 | 15.078 | 41.597 | 779.914 | 69.327 | 950.153 | 1.200339360 | 791.570 |
| 2029-11-15 | 4,330.807 | 28.4832% | 1,048.519 | 22.953 | 16.890 | 38.341 | 847.368 | 67.453 | 948.788 | 1.315091803 | 721.461 |
| 2030-11-15 | 4,558.052 | 28.2248% | 1,029.200 | 23.702 | 18.688 | 34.087 | 911.339 | 63.971 | 936.156 | 1.440814579 | 649.741 |
| 2031-11-15 | 4,752.625 | 27.9664% | 1,023.435 | 24.238 | 20.436 | 29.186 | 962.564 | 51.226 | 946.826 | 1.578556453 | 599.805 |
| 2032-11-15 | 5,004.448 | 28.3434% | 1,078.007 | 25.022 | 22.520 | 37.774 | 1,015.812 | 53.248 | 989.488 | 1.729466450 | 572.135 |
| 2033-11-15 | 5,269.643 | 28.7204% | 1,150.233 | 26.348 | 24.767 | 39.779 | 1,071.828 | 56.016 | 1,056.018 | 1.894803442 | 557.323 |
| 2034-11-15 | 5,522.658 | 29.0975% | 1,221.285 | 27.613 | 26.509 | 37.952 | 1,116.265 | 44.436 | 1,140.001 | 2.075946652 | 549.147 |
| 2035-11-15 | 5,787.812 | 29.4745% | 1,296.506 | 28.939 | 28.360 | 39.773 | 1,172.260 | 55.996 | 1,201.316 | 2.274407151 | 528.189 |
| 2036-11-15 | 6,065.687 | 29.8515% | 1,376.133 | 30.328 | 30.328 | 41.681 | 1,220.824 | 48.564 | 1,285.887 | 2.491840475 | 516.039 |

### O3 — Data Utility

| End date | Revenue | Operating margin | Net income | D&A | Capex | WC investment | Operating cash | Δ operating cash | Owner cash | Discount factor | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 4,335.941 | 31.0000% | 1,236.610 | 26.016 | 17.344 | 199.530 | 781.265 | 181.265 | 864.487 | 1.095600000 | 789.054 |
| 2028-11-15 | 4,952.275 | 33.8129% | 1,423.332 | 29.218 | 21.295 | 98.613 | 878.902 | 97.637 | 1,235.005 | 1.200339360 | 1,028.880 |
| 2029-11-15 | 5,577.275 | 36.6258% | 1,634.178 | 32.348 | 25.655 | 100.000 | 974.713 | 95.812 | 1,445.059 | 1.315091803 | 1,098.827 |
| 2030-11-15 | 6,191.818 | 39.4387% | 1,855.900 | 35.293 | 30.959 | 98.327 | 1,044.447 | 69.733 | 1,692.174 | 1.440814579 | 1,174.456 |
| 2031-11-15 | 6,772.209 | 41.2516% | 2,123.171 | 37.924 | 36.570 | 92.863 | 1,124.001 | 79.554 | 1,952.108 | 1.578556453 | 1,236.642 |
| 2032-11-15 | 7,675.634 | 42.4289% | 2,475.080 | 42.216 | 44.519 | 144.548 | 1,256.663 | 132.662 | 2,195.567 | 1.729466450 | 1,269.505 |
| 2033-11-15 | 8,584.453 | 43.1061% | 2,812.323 | 47.214 | 53.224 | 145.411 | 1,400.322 | 143.659 | 2,517.244 | 1.894803442 | 1,328.499 |
| 2034-11-15 | 9,458.803 | 43.2834% | 3,111.508 | 52.023 | 61.482 | 139.896 | 1,537.292 | 136.970 | 2,825.183 | 2.075946652 | 1,360.913 |
| 2035-11-15 | 10,214.964 | 43.4606% | 3,374.010 | 56.182 | 69.462 | 120.986 | 1,654.077 | 116.786 | 3,122.959 | 2.274407151 | 1,373.087 |
| 2036-11-15 | 10,906.710 | 43.6379% | 3,617.187 | 59.987 | 76.347 | 110.679 | 1,759.566 | 105.489 | 3,384.658 | 2.491840475 | 1,358.296 |

### O4 — Extracted Forum

| End date | Revenue | Operating margin | Net income | D&A | Capex | WC investment | Operating cash | Δ operating cash | Owner cash | Discount factor | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 3,326.096 | 23.0000% | 765.002 | 18.294 | 6.652 | 23.722 | 689.653 | 89.653 | 663.269 | 1.095600000 | 605.393 |
| 2028-11-15 | 3,067.171 | 14.7761% | 453.210 | 15.949 | 5.521 | −25.892 | 731.737 | 42.084 | 447.446 | 1.200339360 | 372.767 |
| 2029-11-15 | 2,912.036 | 9.5523% | 278.166 | 14.269 | 5.242 | −15.514 | 756.176 | 24.439 | 278.269 | 1.315091803 | 211.596 |
| 2030-11-15 | 2,833.544 | 6.3284% | 170.353 | 13.034 | 5.667 | −7.849 | 776.464 | 20.289 | 165.281 | 1.440814579 | 114.714 |
| 2031-11-15 | 2,843.250 | 7.6046% | 194.596 | 12.226 | 6.824 | 0.971 | 776.763 | 0.298 | 198.729 | 1.578556453 | 125.893 |
| 2032-11-15 | 2,908.792 | 9.2993% | 229.922 | 11.635 | 7.854 | 6.554 | 788.145 | 11.382 | 215.768 | 1.729466450 | 124.760 |
| 2033-11-15 | 2,990.305 | 10.9940% | 263.002 | 11.363 | 8.971 | 8.151 | 803.423 | 15.279 | 241.965 | 1.894803442 | 127.699 |
| 2034-11-15 | 3,088.969 | 12.1886% | 293.673 | 11.120 | 9.885 | 9.866 | 817.688 | 14.265 | 270.777 | 2.075946652 | 130.435 |
| 2035-11-15 | 3,190.868 | 13.0833% | 321.453 | 11.168 | 10.849 | 10.190 | 835.137 | 17.449 | 294.133 | 2.274407151 | 129.323 |
| 2036-11-15 | 3,296.106 | 13.5780% | 340.134 | 11.536 | 11.536 | 10.524 | 857.179 | 22.042 | 307.569 | 2.491840475 | 123.430 |

## Terminal and valuation recomputation

| Outcome | Terminal revenue | Net income | D&A | Capex | WC investment | Operating cash | Δ operating cash | Terminal owner cash | Terminal value | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 9,493.850 | 2,748.897 | 47.469 | 52.216 | 58.424 | 1,678.664 | 64.564 | 2,621.162 | 47,143.207 | 18,919.031 |
| O2 | 6,247.658 | 1,417.417 | 31.238 | 31.238 | 27.296 | 1,257.449 | 36.625 | 1,353.496 | 20,632.564 | 8,280.050 |
| O3 | 11,342.979 | 3,761.874 | 62.386 | 79.401 | 69.803 | 1,829.949 | 70.383 | 3,604.674 | 64,832.268 | 26,017.824 |
| O4 | 3,378.509 | 348.638 | 11.825 | 11.825 | 8.240 | 878.609 | 21.429 | 318.968 | 4,517.962 | 1,813.102 |

| Outcome | Explicit PV | Operating value | Excess assets | Equity value | Shares | Exact per-share value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 9,849.488 | 28,768.519 | 2,570.265 | 31,338.784 | 206.3 | 151.908794 |
| O2 | 6,249.353 | 14,529.403 | 2,570.265 | **17,099.669** | 206.3 | 82.887390 |
| O3 | 12,018.160 | 38,035.984 | 2,570.265 | **40,606.250** | 206.3 | 196.831070 |
| O4 | 2,066.010 | 3,879.113 | 2,570.265 | 6,449.378 | 206.3 | 31.262133 |

Every annual owner-cash bridge and invested-capital roll has a zero residual at decimal precision. The terminal values, discount factors and per-share divisions reproduce the Refute values within $0.000001 per share.

The probability sum is exactly 1.000000000000. Exact weighted value is:

\[
0.34(151.908793586)+0.31(82.887389917)+0.11(196.831069550)+0.24(31.262132942)
=\mathbf{106.498410250}
\]

Using the displayed cent-rounded outcome values gives $106.499, which also rounds to $106.50.

The final JSON was parsed successfully as a bare four-element array. Every element has exactly `name`, `probability`, and `fair_value`, and all entries match the final table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Direct Destination | 34% | $151.91 |
| O2 | Search Symbiosis | 31% | $82.89 |
| O3 | Data Utility | 11% | $196.83 |
| O4 | Extracted Forum | 24% | $31.26 |
| **Total** | **Probability-weighted scenario value** | **100%** | **$106.50** |

**Weighted fair value: $106.50 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute’s “Corrected valuation components” table displayed O2 equity value as $17,099.668m and O3 as $40,606.249m. Exact operating value plus exact excess assets rounds to $17,099.669m and $40,606.250m. Corrected above; exact per-share values and the outcome table were already correct. | Confirmed | Yes | O1 $0.00; O2 $0.00; O3 $0.00; O4 $0.00; weighted $0.00 |

```json
[
  {"name":"Direct Destination","probability":0.34,"fair_value":151.91},
  {"name":"Search Symbiosis","probability":0.31,"fair_value":82.89},
  {"name":"Data Utility","probability":0.11,"fair_value":196.83},
  {"name":"Extracted Forum","probability":0.24,"fair_value":31.26}
]
```