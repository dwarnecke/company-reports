# Sprouts Farmers Market valuation model

December 4, 2026. Discount rate 0.0970, comprising the December 3 Treasury 10-year nominal par yield of 0.0508 and December 1 Damodaran adjusted payout implied U.S. ERP of 0.0462. Nominal growth 2.50%. 92.770635 million diluted shares. Excess assets $143.205 million. Opening financing share 8.56547%. All results are conditional on the research outcomes and their probabilities. Forecast and evidence runs are reproducible with `02-model-dcf.ps1 -WriteSchedules`.

| ID | Last period | Operating margin | Terminal moat | Return on new capital | Share of NOPAT reinvested |
|---|---:|---:|---|---:|---:|
| A | 20 | 6.64% | Fresh-distribution density across several new self-supporting regions | 12.00% | 20.83% |
| B | 20 | 5.00% | Fresh-distribution density in established and adjacent clusters | 12.00% | 20.83% |
| C | 10 | 4.61% | None | 9.70% | 25.77% |
| D | 10 | 1.57% | None | 9.70% | 25.77% |

| ID | Assumption | Baseline and range | Weighted value at low / high input | Decision |
|---|---|---|---|---|
| N1 | Wage escalation, A–D | 3.00%, 2.40% to 3.70% | $93.71 / $59.51 | Keep. BLS data bound nominal wage escalation but cannot establish a twenty-year Sprouts series. |
| N2 | Mature traffic in P2–P10, A/B | Zero adjustment, −0.8 to +0.6 percentage points per year | $60.31 / $93.13 | Keep. Sprouts checkouts and Placer physical visits tell different stories about conversion. |
| N3 | Starting ticket and mature-store sales, A–D | $43, $41.95 to $44.57 at fixed model trip count | $68.84 / $93.42 | Updated ticket representation from $41 based on historical company disclosure, with visits recalibrated and baseline store productivity held. |
| N4 | Merchandise ratio, A/B | Zero adjustment, −0.60 to +1.00 percentage points of sales | $85.69 / $66.97 | Keep. Kroger demonstrates potential sourcing offsets and continuing cost of affordability. |
| N5 | Paid store hours, A/B | 1.0× phase schedules, 0.970 to 1.045× | $84.98 / $69.20 | Keep. Store staffing and BLS hours bound the denominator. No Sprouts cohort-hours series was disclosed. |

| ID | Rate −100 bp | Rate +100 bp | No new borrowing | Pre-fade ratios |
|---|---:|---:|---:|---:|
| A | $157.71 | $113.89 | $131.22 | $145.91 |
| B | $96.29 | $71.57 | $81.39 | $88.79 |
| C | $48.57 | $39.00 | $42.63 | $44.68 |
| D | $7.81 | $6.02 | $6.70 | $6.29 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |

| ID | Outcome | Probability | Value per share | Unfloored |
|---|---|---:|---:|---:|
| A | National Replication | 0.20 | $132.70 | $132.70 |
| B | Cluster Expansion | 0.50 | $82.22 | $82.22 |
| C | Advantage Erodes | 0.25 | $43.28 | $43.28 |
| D | Safety Reset | 0.03 | $6.81 | $6.81 |
| E | Financial Restructuring | 0.02 | $0.00 | −$3.79 |
| | Probability-weighted | 1.00 | $78.68 | |
