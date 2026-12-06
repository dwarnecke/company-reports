# RKLB — Final Review

The final review found and fixed one small calculation omission. The assumed June 30, 2027 transaction close requires repayment of the Aireon term loan, but the closing-cash bridge omitted the contractual **1% prepayment premium** applicable through October 10, 2027.

This adds **$1.553125 million** to acquisition cash use, reduces deal-path excess assets from **$489.621567 million to $488.068442 million**, and lowers I1 and I2 by **$0.002115 per share each**. The probability-weighted value moves from $3.379364 to **$3.378095**, still **$3.38 to the cent**.

## Source and change checks

The sources behind every applied Refute finding were reopened:

- **R1:** Iridium reported quarterly D&A of $62.094 million. The corrected deal-case period-1 D&A of $183.141 million reproduces as $90 million plus 4.5/12 of annualized Iridium D&A. [Iridium Q3 2026 Form 10-Q, statement of operations](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm).
- **R2 and V1:** The S-4/A identifies cash consideration, debt payoff, $18 million issuance costs, and $229.236 million closing costs. Iridium’s filing establishes the $175 million Aireon term loan, its amortization, the $183.4 million seller loan, and the 1% prepayment premium applicable after October 10, 2026 and through October 10, 2027. [Rocket Lab/Iridium S-4/A, Note 5](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001606/g085885_s4a.htm); [Iridium Q3 2026 Form 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm).
- **R3:** The full-year interest charge on Rocket Lab’s legacy debt and partial-year charge on acquired debt reproduce.
- **R4:** Rebuilding period 11 from revenue, margin, D&A, capex, working capital, interest, taxes, and net borrowing reproduces the corrected terminal values.
- **R5:** The signed exchange-ratio range is 0.2400–0.4000, supporting the maximum-share dilution bound rather than the quotation-dependent 0.3894 ratio. [Rocket Lab Q3 2026 Form 10-Q, Note 1 “Iridium Transaction”](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm).
- **R6:** Rocket Lab attributes Electron’s falling cost per launch to scale efficiencies; the filing does not demonstrate an exclusive process barrier. The non-moat reclassification remains supported and has no valuation effect. [Rocket Lab 2025 Form 10-K, “Revenue and Cost Per Launch”](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000013/rklb-20251231.htm).
- Compare applied no findings, so it introduced no schedule, probability, or valuation edit requiring correction.

## V1 closing-cash correction

| Component | Amount |
|---|---:|
| Previously reconstructed cash need | $3,452.227433m |
| Aireon term principal at assumed close | 155.312500 |
| Contractual prepayment premium | 1.0000% |
| **Added cash use** | **1.553125** |
| **Reviewed cash need** | **$3,453.780558m** |
| Standalone excess assets before transaction | 3,941.849000 |
| **Reviewed deal excess assets** | **$488.068442m** |

Deal opening debt remains $1,771.760250 million and deal \(L\) remains 18.659379%; the premium is cash use, not retained debt.

## Recomputed valuations

| Outcome | Prior value | Reviewed value | PV explicit owner cash | Terminal owner cash | Terminal value at t10 | PV terminal | Excess assets |
|---|---:|---:|---:|---:|---:|---:|---:|
| I1 Integrated Network | $4.465368 | **$4.463253** | $(176.380) | $521.743 | $7,390.134 | $2,965.733 | $488.068 |
| I2 Network Anchor | 2.056252 | **2.054137** | (329.572) | 237.476 | 3,363.688 | 1,349.881 | 488.068 |
| I3 Merger Overreach | 0.000000 | **0.000000** | (1,970.719) | 12.306 | 174.310 | 69.952 | 488.068 |
| I4 Capital Restructuring | 0.000000 | **0.000000** | (2,482.632) | — | — | — | 488.068 |
| I5 Launch Prime | 6.384510 | **6.384510** | (1,277.564) | 308.365 | 4,367.775 | 1,752.831 | 3,941.849 |
| I6 Standalone Platform | 6.478635 | **6.478635** | (339.199) | 154.740 | 2,191.787 | 879.585 | 3,941.849 |

Deal outcomes allocate value to existing owners at 94.217256%. I3 and I4 remain below zero before the common-equity floor: I3 is negative $1.923839 per share and I4 negative $2.716234.

## Changed schedules

Only schedules changed by Refute are reprinted. I7 was never changed and was independently included only in the probability and weighted-value checks.

### I1 — Integrated Network

| Period end | Revenue | Margin | D&A | Capex | WC | Interest | Net income | Net borrowing | Owner cash | Closing debt | Discount factor |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | $1,590.000 | −8.0% | $183.141 | $260.000 | $90.000 | $48.957 | $(191.157) | $31.135 | $(326.881) | $1,802.895 | 1.095600 |
| 2028-11-15 | 2,515.000 | −2.0% | 400.000 | 450.000 | 80.000 | 126.203 | (191.503) | 24.257 | (297.245) | 1,827.152 | 1.200339 |
| 2029-11-15 | 2,903.600 | 4.0% | 410.000 | 550.000 | 60.000 | 124.246 | (23.102) | 37.319 | (185.784) | 1,864.471 | 1.315092 |
| 2030-11-15 | 3,287.400 | 9.0% | 420.000 | 650.000 | 50.000 | 121.191 | 134.081 | 52.246 | (93.673) | 1,916.717 | 1.440815 |
| 2031-11-15 | 3,660.000 | 14.0% | 430.000 | 1,000.000 | 50.000 | 119.795 | 301.364 | 115.688 | (202.948) | 2,032.405 | 1.578556 |
| 2032-11-15 | 4,032.700 | 17.0% | 440.000 | 900.000 | 40.000 | 127.025 | 428.730 | 93.297 | 22.027 | 2,125.702 | 1.729466 |
| 2033-11-15 | 4,310.500 | 19.0% | 450.000 | 800.000 | 30.000 | 132.856 | 526.680 | 70.906 | 217.586 | 2,196.608 | 1.894803 |
| 2034-11-15 | 4,554.400 | 20.5% | 460.000 | 750.000 | 20.000 | 137.288 | 611.289 | 57.844 | 359.133 | 2,254.452 | 2.075947 |
| 2035-11-15 | 4,804.400 | 21.0% | 455.000 | 700.000 | 15.000 | 140.903 | 666.293 | 48.514 | 454.807 | 2,302.966 | 2.274407 |
| 2036-11-15 | 4,897.500 | 21.0% | 450.000 | 650.000 | 10.000 | 143.935 | 678.973 | 39.185 | 508.157 | 2,342.151 | 2.491840 |

### I2 — Network Anchor

| Period end | Revenue | Margin | D&A | Capex | WC | Interest | Net income | Net borrowing | Owner cash | Closing debt | Discount factor |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | $1,590.000 | −7.0% | $183.141 | $240.000 | $80.000 | $48.957 | $(175.257) | $25.537 | $(286.579) | $1,797.297 | 1.095600 |
| 2028-11-15 | 2,375.000 | 1.0% | 390.000 | 400.000 | 60.000 | 125.811 | (117.061) | 13.062 | (173.999) | 1,810.359 | 1.200339 |
| 2029-11-15 | 2,593.600 | 6.0% | 395.000 | 420.000 | 40.000 | 123.104 | 17.512 | 12.129 | (35.360) | 1,822.487 | 1.315092 |
| 2030-11-15 | 2,737.400 | 10.0% | 400.000 | 450.000 | 30.000 | 118.462 | 119.192 | 14.928 | 54.119 | 1,837.415 | 1.440815 |
| 2031-11-15 | 2,800.000 | 13.0% | 405.000 | 900.000 | 25.000 | 114.838 | 191.256 | 97.029 | (231.715) | 1,934.444 | 1.578556 |
| 2032-11-15 | 2,932.700 | 15.0% | 410.000 | 800.000 | 20.000 | 120.903 | 244.866 | 76.503 | (88.630) | 2,010.947 | 1.729466 |
| 2033-11-15 | 3,039.150 | 16.0% | 415.000 | 700.000 | 15.000 | 125.684 | 276.781 | 55.978 | 32.759 | 2,066.925 | 1.894803 |
| 2034-11-15 | 3,152.000 | 17.0% | 420.000 | 620.000 | 10.000 | 129.183 | 312.150 | 39.185 | 141.335 | 2,106.110 | 2.075947 |
| 2035-11-15 | 3,267.500 | 17.0% | 420.000 | 570.000 | 8.000 | 131.632 | 325.342 | 29.482 | 196.824 | 2,135.592 | 2.274407 |
| 2036-11-15 | 3,329.000 | 17.0% | 420.000 | 540.000 | 5.000 | 133.474 | 331.953 | 23.324 | 230.277 | 2,158.916 | 2.491840 |

### I3 — Merger Overreach

| Period end | Revenue | Margin | D&A | Capex | WC | Interest | Net income | Net borrowing | Owner cash | Closing debt | Discount factor |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | $1,550.000 | −12.0% | $183.141 | $280.000 | $100.000 | $54.022 | $(255.022) | $36.733 | $(415.148) | $1,808.493 | 1.095600 |
| 2028-11-15 | 2,204.000 | −8.0% | 390.000 | 450.000 | 80.000 | 153.722 | (345.042) | 26.123 | (458.919) | 1,834.616 | 1.200339 |
| 2029-11-15 | 2,336.400 | −3.0% | 400.000 | 500.000 | 50.000 | 165.115 | (250.207) | 27.989 | (372.218) | 1,862.605 | 1.315092 |
| 2030-11-15 | 2,377.600 | 2.0% | 410.000 | 550.000 | 30.000 | 176.947 | (144.395) | 31.721 | (282.675) | 1,894.326 | 1.440815 |
| 2031-11-15 | 2,358.750 | 5.0% | 420.000 | 950.000 | 20.000 | 179.961 | (77.023) | 102.627 | (524.397) | 1,996.953 | 1.578556 |
| 2032-11-15 | 2,408.600 | 7.0% | 430.000 | 850.000 | 10.000 | 179.726 | (26.124) | 80.235 | (375.888) | 2,077.188 | 1.729466 |
| 2033-11-15 | 2,469.700 | 9.0% | 440.000 | 750.000 | 5.000 | 176.561 | 30.712 | 58.777 | (225.511) | 2,135.965 | 1.894803 |
| 2034-11-15 | 2,519.400 | 10.0% | 450.000 | 650.000 | 5.000 | 170.877 | 62.224 | 38.252 | (104.524) | 2,174.217 | 2.075947 |
| 2035-11-15 | 2,580.450 | 10.5% | 440.000 | 580.000 | 5.000 | 163.066 | 82.809 | 27.056 | (35.134) | 2,201.273 | 2.274407 |
| 2036-11-15 | 2,630.000 | 11.0% | 430.000 | 540.000 | 5.000 | 154.089 | 103.788 | 21.458 | 10.246 | 2,222.731 | 2.491840 |

### I4 — Capital Restructuring

| Period end | Revenue | Margin | D&A | Capex | WC | Interest | Net income | Net borrowing | Owner cash | Closing debt | Discount factor |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | $1,488.333 | −15.0% | $183.141 | $350.000 | $150.000 | $60.774 | $(299.024) | $59.124 | $(556.760) | $1,830.884 | 1.095600 |
| 2028-11-15 | 2,200.000 | −20.0% | 400.000 | 900.000 | 120.000 | 201.397 | (656.397) | 115.688 | (1,160.709) | 1,946.572 | 1.200339 |
| 2029-11-15 | 2,099.800 | −25.0% | 420.000 | 1,000.000 | 50.000 | 272.520 | (812.470) | 117.554 | (1,324.916) | 2,064.126 | 1.315092 |

Periods 4–10 contain no further operating receipts or modeled common recovery under the restructuring mechanism. Closing debt remains $2,064.126 million; discount factors continue through 2.491840.

### I5 — Launch Prime

| Period end | Revenue | Margin | D&A | Capex | WC | Interest | Net income | Net borrowing | Owner cash | Closing debt | Discount factor |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | $1,200.000 | −12.0% | $90.000 | $300.000 | $90.000 | $0.869 | $(149.869) | $4.715 | $(445.154) | $22.094 | 1.095600 |
| 2028-11-15 | 1,375.000 | −5.0% | 110.000 | 530.000 | 80.000 | 1.160 | (74.910) | 60.000 | (514.910) | 82.094 | 1.200339 |
| 2029-11-15 | 1,658.600 | 2.0% | 130.000 | 660.000 | 70.000 | 4.515 | 21.493 | 60.000 | (518.507) | 142.094 | 1.315092 |
| 2030-11-15 | 1,952.400 | 8.0% | 150.000 | 690.000 | 60.000 | 8.170 | 111.016 | 30.000 | (458.984) | 172.094 | 1.440815 |
| 2031-11-15 | 2,245.000 | 13.0% | 160.000 | 610.000 | 50.000 | 10.326 | 211.143 | 7.859 | (280.998) | 179.953 | 1.578556 |
| 2032-11-15 | 2,527.700 | 16.0% | 170.000 | 430.000 | 40.000 | 10.797 | 295.226 | 4.715 | (0.059) | 184.669 | 1.729466 |
| 2033-11-15 | 2,720.500 | 18.0% | 175.000 | 345.000 | 30.000 | 11.080 | 358.957 | 3.144 | 162.101 | 187.812 | 1.894803 |
| 2034-11-15 | 2,884.400 | 18.5% | 180.000 | 310.000 | 20.000 | 11.269 | 391.759 | 2.358 | 244.117 | 190.170 | 2.075947 |
| 2035-11-15 | 3,040.400 | 18.0% | 180.000 | 285.000 | 15.000 | 11.410 | 401.896 | 1.886 | 283.783 | 192.056 | 2.274407 |
| 2036-11-15 | 3,093.500 | 18.0% | 180.000 | 280.000 | 10.000 | 11.523 | 408.980 | 1.729 | 300.709 | 193.785 | 2.491840 |

### I6 — Standalone Platform

| Period end | Revenue | Margin | D&A | Capex | WC | Interest | Net income | Net borrowing | Owner cash | Closing debt | Discount factor |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | $1,200.000 | −10.0% | $90.000 | $220.000 | $70.000 | $0.869 | $(125.869) | $3.144 | $(322.725) | $20.523 | 1.095600 |
| 2028-11-15 | 1,274.000 | −4.0% | 95.000 | 220.000 | 55.000 | 1.077 | (57.037) | 2.829 | (234.208) | 23.352 | 1.200339 |
| 2029-11-15 | 1,357.500 | 2.0% | 100.000 | 210.000 | 40.000 | 1.284 | 19.399 | 2.358 | (128.243) | 25.710 | 1.315092 |
| 2030-11-15 | 1,440.000 | 7.0% | 105.000 | 205.000 | 30.000 | 1.478 | 74.491 | 2.043 | (53.465) | 27.753 | 1.440815 |
| 2031-11-15 | 1,532.500 | 11.0% | 110.000 | 210.000 | 20.000 | 1.665 | 125.182 | 1.886 | 7.069 | 29.639 | 1.578556 |
| 2032-11-15 | 1,613.800 | 14.0% | 110.000 | 195.000 | 15.000 | 1.778 | 168.115 | 1.572 | 69.687 | 31.211 | 1.729466 |
| 2033-11-15 | 1,696.450 | 15.0% | 105.000 | 175.000 | 10.000 | 1.873 | 189.446 | 1.257 | 110.704 | 32.468 | 1.894803 |
| 2034-11-15 | 1,757.800 | 15.0% | 108.000 | 170.000 | 8.000 | 1.948 | 196.291 | 1.100 | 127.392 | 33.569 | 2.075947 |
| 2035-11-15 | 1,820.600 | 15.0% | 110.000 | 173.000 | 5.000 | 2.014 | 203.307 | 1.069 | 136.376 | 34.637 | 2.274407 |
| 2036-11-15 | 1,872.000 | 15.0% | 120.000 | 175.000 | 4.000 | 2.078 | 209.041 | 0.927 | 150.969 | 35.565 | 2.491840 |

## Final checks

- Probability sum: **1.000000000000**.
- Every outcome has an ID, unique name, probability, and value.
- Every Refute or Review value change appears in its respective change log.
- Refute’s sequential R1–R6 effects reproduce.
- Reviewed weighted value from unrounded schedules: **$3.378094990**.
- Weighted value from the cent-rounded final table and JSON: **$3.375400**.
- Both round to **$3.38**.
- The final JSON parses, contains exactly seven objects and exactly the fields `name`, `probability`, and `fair_value`, sums to one within \(10^{-9}\), and matches the final table.

## Review change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | I1 | 32% → 32% | $4.465368 → **$4.463253** |
| V1 | I2 | 28% → 28% | $2.056252 → **$2.054137** |
| V1 | I3 | 15% → 15% | $0.000000 → **$0.000000**; unfloored −$1.921724 → −$1.923839 |
| V1 | I4 | 3% → 3% | $0.000000 → **$0.000000**; unfloored −$2.714119 → −$2.716234 |
| V1 | Weighted | 100% → 100% | $3.379364 → **$3.378095** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| I1 | Integrated Network | 32% | **$4.46** |
| I2 | Network Anchor | 28% | **$2.05** |
| I3 | Merger Overreach | 15% | **$0.00** |
| I4 | Capital Restructuring | 3% | **$0.00** |
| I5 | Launch Prime | 12% | **$6.38** |
| I6 | Standalone Platform | 8% | **$6.48** |
| I7 | Standalone Retrenchment | 2% | **$4.51** |

**Weighted fair value: $3.38**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute’s corrected transaction bridge assumes repayment of the $155.312500 million Aireon term balance at the June 30, 2027 close but omitted the Credit Agreement’s 1% prepayment premium applicable through October 10, 2027. Add $1.553125 million to transaction cash use and reduce deal excess assets to $488.068442 million. | Confirmed | Yes | I1 −$0.002115; I2 −$0.002115; I3/I4 $0 reported because the equity floor binds, with unfloored effects of −$0.002115 each; I5–I7 $0; weighted **−$0.001269 exact conditional on the modeled close date**. |

```json
[
  {"name": "Integrated Network", "probability": 0.32, "fair_value": 4.46},
  {"name": "Network Anchor", "probability": 0.28, "fair_value": 2.05},
  {"name": "Merger Overreach", "probability": 0.15, "fair_value": 0.00},
  {"name": "Capital Restructuring", "probability": 0.03, "fair_value": 0.00},
  {"name": "Launch Prime", "probability": 0.12, "fair_value": 6.38},
  {"name": "Standalone Platform", "probability": 0.08, "fair_value": 6.48},
  {"name": "Standalone Retrenchment", "probability": 0.02, "fair_value": 4.51}
]
```