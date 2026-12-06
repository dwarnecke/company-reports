Constants — `r = 9.27% = 0.0486 + 0.0441`: 4.86% U.S. nominal 10-year par yield observed November 6, 2026 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/06/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) plus 4.41% November 1, 2026 trailing-12-month adjusted-payout implied U.S. ERP ([Aswath Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026”); valuation date November 9, 2026; diluted shares 533.847720 million; excess assets $0; `L = 55.6182377% = $26,422m financing debt / $47,506m invested capital`; schedules are USD millions except percentages and per-share amounts.

# Fiserv, Inc. (FISV) — Model

All forecast assumptions are judgments (“J”); company-reported historical figures are sourced facts (“F”); schedule outputs are derived (“D”). No market quote, outside estimate, consensus forecast or reverse DCF enters the model. Probabilities and outcome definitions remain unchanged.

The reproducible PowerShell model is [03-model-fisv-dcf.ps1](C:/Users/Dylan/projects/company-reports/FISV/FISV-20261109T192341Z-4ebe/workings/03-model-fisv-dcf.ps1), SHA-256 `13BD7132DED8C22BA6275B958C3F086C8DA43E52EB5D82E97D072F74486AB4A3`. It begins with the required decimal arithmetic test, rolls each balance sheet, checks every owner-cash bridge, uses repeated decimal multiplication for discount factors and reproduces every value below.

## Common mechanics

Period ends are November 8 of 2027 through 2036. Owner cash is:

`NI attributable to common + D&A − capex − WC investment − other identified reinvestment + net borrowing`.

SBC remains an operating expense and is never added back. NCI is modeled at 0.04% of revenue. Interest is charged on opening financing debt. Each period:

`net borrowing = L × (capex − D&A + WC investment + other reinvestment)`.

Reported September 30 debt was $27,063m. The $641m foreign lines that specifically fund Latin American settlement-anticipation advances are reclassified as an operating liability, leaving $26,422m financing debt. Their 16.548% cost remains in operating margin. Gross merchant and settlement advances were $1,354m, of which 47.34% was operating-liability funded and $713m owner funded. [Fiserv Q3 2026 Form 10-Q, balance sheet and Note 10, pp.3 and 22–24; settlement-advance discussion pp.7 and 50](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

The ordered partition-test abbreviations below are:

- `D`: default/restructuring trigger.
- `A/S/E`: agentOS, stablecoin and embedded-finance revenue shares.
- `Σ/F`: aggregate emerging share / number of families at least 2%.
- `G`, `FG`, `Clv`: consolidated, Financial and Clover growth.
- `Attr`: core attrition as a percentage of Financial revenue.
- `OCFpre`: owner cash before net borrowing as a percentage of revenue.
- `CE/Cum`: causal-erosion flag / cumulative named loss or repricing.
- Pass flags use 1 for pass and 0 for fail.

The thresholds are the Weigh partition rule: E5 is tested first; E1 requires at least two 2% families, at least 10% combined, recurring revenue, three-year growth of at least 5%, and two consecutive OCFpre margins of at least 18%; E2 requires two consecutive periods of attrition no more than 0.9%, Financial growth at least 2%, Clover growth at least 10%, and OCFpre at least 17%, with P10 maintenance tests; E4 requires a causal signal plus two consecutive P7–P10 periods with growth no more than −2% and OCFpre no more than 10%, unrecovered at P10; E3 is residual.

# E1 — Ecosystem breakout

Central path: multiple emerging families become recurring businesses using Fiserv’s installed integrations, while Merchant and Financial both accelerate. The path is worth **$179.21 per share**, or **$169.38 with net borrowing set to zero**.

Prominent partition finding: E1 also satisfies the raw E2 renewal test beginning in P3. The ordered rule assigns it to E1 once the higher-priority emerging-family test passes in P6 and remains satisfied at P10.

### Segment drivers and revenue

`M driver` is volume plus price/mix; `F driver` is account/transaction growth plus price/cross-sell less core attrition. `CB` is the corporate burden applied to Merchant plus Financial revenue.

| P / end | M driver | Merchant revenue / margin | F driver | Financial revenue / margin | Corporate revenue | CB | Total revenue / growth | Clover |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-08 | 4.5% + 2.0% | 10,661.77 / 30.0% | 4.0% + 2.5% − 1.0% | 9,779.67 / 39.0% | 1,399.56 | 10.0% | 21,840.99 / 5.01% | 12% |
| 2 / 2028-11-08 | 5.0% + 2.5% | 11,461.40 / 31.5% | 4.2% + 3.0% − 0.85% | 10,400.68 / 40.5% | 1,427.55 | 9.5% | 23,289.62 / 6.63% | 14% |
| 3 / 2029-11-08 | 5.5% + 2.5% | 12,378.31 / 33.0% | 4.5% + 3.2% − 0.75% | 11,123.53 / 42.0% | 1,456.10 | 9.0% | 24,957.93 / 7.16% | 16% |
| 4 / 2030-11-08 | 5.5% + 2.5% | 13,368.58 / 34.5% | 4.5% + 3.3% − 0.70% | 11,913.30 / 43.5% | 1,485.22 | 8.5% | 26,767.09 / 7.25% | 18% |
| 5 / 2031-11-08 | 5.0% + 2.5% | 14,371.22 / 35.5% | 4.4% + 3.2% − 0.70% | 12,735.31 / 44.5% | 1,514.92 | 8.0% | 28,621.46 / 6.93% | 18% |
| 6 / 2032-11-08 | 4.7% + 2.3% | 15,377.20 / 36.5% | 4.2% + 3.0% − 0.70% | 13,563.11 / 45.0% | 1,545.22 | 7.5% | 30,485.54 / 6.51% | 17% |
| 7 / 2033-11-08 | 4.2% + 2.3% | 16,376.72 / 37.5% | 4.0% + 2.8% − 0.70% | 14,390.46 / 45.5% | 1,576.13 | 7.2% | 32,343.31 / 6.09% | 16% |
| 8 / 2034-11-08 | 3.8% + 2.2% | 17,359.33 / 38.0% | 3.8% + 2.7% − 0.70% | 15,225.10 / 46.0% | 1,607.65 | 7.0% | 34,192.08 / 5.72% | 15% |
| 9 / 2035-11-08 | 3.5% + 2.0% | 18,314.09 / 38.5% | 3.6% + 2.6% − 0.70% | 16,062.49 / 46.5% | 1,639.80 | 6.8% | 36,016.38 / 5.34% | 14% |
| 10 / 2036-11-08 | 3.5% + 2.0% | 19,321.36 / 39.0% | 3.5% + 2.5% − 0.70% | 16,913.80 / 47.0% | 1,672.60 | 6.5% | 37,907.76 / 5.25% | 13% |

### Income and owner cash

OI includes the operating funding cost. Tax is 21.5%; NCI is 0.04% of revenue. “Other” is net owner-funded advance investment.

| P | OI / margin | Interest | Tax | NI common | SBC memo | D&A | Capex | WC | Other | Net borrowing | OCFpre / margin | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,862.38 / 22.26% | 1,383.34 | 747.99 | 2,722.31 | 393.14 | 3,385.35 | 2,031.21 | 218.41 | 65.52 | (595.23) | 3,792.52 / 17.36% | 3,197.29 |
| 2 | 5,629.90 / 24.17% | 1,364.97 | 916.96 | 3,338.65 | 419.21 | 3,446.86 | 2,259.09 | 256.19 | 81.51 | (472.79) | 4,188.72 / 17.99% | 3,715.93 |
| 3 | 6,513.61 / 26.10% | 1,352.55 | 1,109.63 | 4,041.45 | 449.24 | 3,494.11 | 2,495.79 | 299.50 | 99.83 | (333.15) | 4,640.44 / 18.59% | 4,307.29 |
| 4 | 7,502.68 / 28.03% | 1,347.20 | 1,323.43 | 4,821.34 | 481.81 | 3,479.72 | 2,757.01 | 321.21 | 120.45 | (156.32) | 5,102.40 / 19.06% | 4,946.08 |
| 5 | 8,439.76 / 29.49% | 1,351.16 | 1,524.05 | 5,553.10 | 515.19 | 3,434.57 | 2,948.01 | 372.08 | 143.11 | 15.92 | 5,524.48 / 19.30% | 5,540.40 |
| 6 | 9,363.55 / 30.71% | 1,364.43 | 1,719.81 | 6,267.11 | 548.74 | 3,353.41 | 3,109.52 | 426.80 | 152.43 | 186.51 | 5,931.77 / 19.46% | 6,118.28 |
| 7 | 10,269.01 / 31.75% | 1,374.69 | 1,912.28 | 6,969.10 | 582.18 | 3,299.02 | 3,266.67 | 452.81 | 161.72 | 323.80 | 6,386.92 / 19.75% | 6,710.72 |
| 8 | 11,090.44 / 32.44% | 1,392.50 | 2,085.06 | 7,599.21 | 615.46 | 3,248.25 | 3,419.21 | 512.88 | 170.96 | 475.43 | 6,744.40 / 19.73% | 7,219.83 |
| 9 | 11,928.20 / 33.12% | 1,418.65 | 2,259.55 | 8,235.59 | 648.29 | 3,241.47 | 3,601.64 | 540.25 | 180.08 | 600.95 | 7,155.10 / 19.87% | 7,756.05 |
| 10 | 12,848.56 / 33.89% | 1,451.70 | 2,450.33 | 8,931.38 | 682.34 | 3,222.16 | 3,790.78 | 568.62 | 189.54 | 737.93 | 7,604.60 / 20.06% | 8,342.53 |

### Operating balance sheet and discounting

| P | Ordinary NWC | Owner advances | Funding liability | Long/other net | Invested capital | Debt / rate | Operating equity | DF | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,063.32 | 778.52 | 699.91 | 44,463.41 | 46,305.26 | 25,754.17 / 5.25% | 20,551.09 | 0.915164 | 2,926.04 |
| 2 | 1,319.51 | 860.04 | 773.19 | 43,275.64 | 45,455.18 | 25,281.37 / 5.30% | 20,173.81 | 0.837526 | 3,112.19 |
| 3 | 1,619.00 | 959.87 | 862.94 | 42,277.32 | 44,856.19 | 24,948.22 / 5.35% | 19,907.97 | 0.766474 | 3,301.42 |
| 4 | 1,940.21 | 1,080.32 | 971.23 | 41,554.61 | 44,575.14 | 24,791.91 / 5.40% | 19,783.23 | 0.701449 | 3,469.43 |
| 5 | 2,312.29 | 1,223.43 | 1,099.88 | 41,068.05 | 44,603.76 | 24,807.83 / 5.45% | 19,795.94 | 0.641941 | 3,556.61 |
| 6 | 2,739.09 | 1,375.86 | 1,236.92 | 40,824.16 | 44,939.10 | 24,994.34 / 5.50% | 19,944.77 | 0.587482 | 3,594.38 |
| 7 | 3,191.89 | 1,537.57 | 1,382.31 | 40,791.82 | 45,521.28 | 25,318.13 / 5.50% | 20,203.15 | 0.537642 | 3,607.97 |
| 8 | 3,704.77 | 1,708.53 | 1,536.00 | 40,962.78 | 46,376.08 | 25,793.56 / 5.50% | 20,582.52 | 0.492031 | 3,552.38 |
| 9 | 4,245.02 | 1,888.61 | 1,697.90 | 41,322.94 | 47,456.58 | 26,394.51 / 5.50% | 21,062.06 | 0.450289 | 3,492.46 |
| 10 | 4,813.63 | 2,078.15 | 1,868.30 | 41,891.56 | 48,783.35 | 27,132.44 / 5.50% | 21,650.91 | 0.412089 | 3,437.86 |

### Partition tests

| P | D | A/S/E | Σ/F | G | FG | Clv | Attr | OCFpre | CE/Cum | Pass E1/E2/E4/E5 | Assignment |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0 | 0.2/0.1/0.6% | 0.9% / 0 | 5.01% | 4.60% | 12% | 1.00% | 17.36% | 0 / 0% | 0/0/0/0 | E3 |
| 2 | 0 | 0.6/0.4/1.2% | 2.2% / 0 | 6.63% | 6.35% | 14% | 0.85% | 17.99% | 0 / 0% | 0/0/0/0 | E3 |
| 3 | 0 | 1.1/0.8/2.0% | 3.9% / 1 | 7.16% | 6.95% | 16% | 0.75% | 18.59% | 0 / 0% | 0/1/0/0 | E2 |
| 4 | 0 | 1.7/1.3/2.8% | 5.8% / 1 | 7.25% | 7.10% | 18% | 0.70% | 19.06% | 0 / 0% | 0/1/0/0 | E2 |
| 5 | 0 | 2.3/1.9/3.7% | 7.9% / 2 | 6.93% | 6.90% | 18% | 0.70% | 19.30% | 0 / 0% | 0/1/0/0 | E2 |
| 6 | 0 | 3.0/2.5/4.5% | 10.0% / 3 | 6.51% | 6.50% | 17% | 0.70% | 19.46% | 0 / 0% | 1/1/0/0 | E1 |
| 7 | 0 | 3.4/2.8/4.8% | 11.0% / 3 | 6.09% | 6.10% | 16% | 0.70% | 19.75% | 0 / 0% | 1/1/0/0 | E1 |
| 8 | 0 | 3.8/3.1/5.1% | 12.0% / 3 | 5.72% | 5.80% | 15% | 0.70% | 19.73% | 0 / 0% | 1/1/0/0 | E1 |
| 9 | 0 | 4.1/3.3/5.3% | 12.7% / 3 | 5.34% | 5.50% | 14% | 0.70% | 19.87% | 0 / 0% | 1/1/0/0 | E1 |
| 10 | 0 | 4.3/3.5/5.5% | 13.3% / 3 | 5.25% | 5.30% | 13% | 0.70% | 20.06% | 0 / 0% | 1/1/0/0 | E1 |

### Terminal and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue / growth | 39,234.53 / 3.50% |
| Operating margin / NI common | 33.85% / 9,237.58 |
| D&A / capex / WC / other | 3,334.94 / 3,923.45 / 588.52 / 196.17 |
| Net investment / net borrowing | 1,373.21 / 763.75 |
| Owner cash | 8,628.13 |
| Reinvestment rate / `g ÷ rate` | 13.17% / 26.57% |
| Direct balance-sheet incremental RONC | 24.66% |
| Terminal value / PV | 149,534.30 / 61,621.38 |
| Explicit PV / total equity value | 34,050.74 / 95,672.12 |
| Per share / no-net-borrowing per share | **$179.21 / $169.38** |

# E2 — Integrated renewal

Central path: core attrition normalizes, signed core wins ramp, Clover returns to broad double-digit reported growth and Project Elevate offsets service and modernization spending. Value is **$132.43 per share**, or **$126.95 without net borrowing**.

### Segment drivers and revenue

| P / end | M driver | Merchant revenue / margin | F driver | Financial revenue / margin | Corporate revenue | CB | Total revenue / growth | Clover |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-08 | 3.5% + 2.0% | 10,575.45 / 29.0% | 3.0% + 1.7% − 1.2% | 9,620.05 / 38.5% | 1,399.56 | 10.0% | 21,595.05 / 3.83% | 8% |
| 2 / 2028-11-08 | 3.8% + 2.2% | 11,209.98 / 30.0% | 3.0% + 1.8% − 1.0% | 9,985.61 / 40.0% | 1,427.55 | 9.5% | 22,623.13 / 4.76% | 11% |
| 3 / 2029-11-08 | 4.0% + 2.2% | 11,904.99 / 31.5% | 3.3% + 2.0% − 0.85% | 10,429.97 / 41.5% | 1,456.10 | 9.0% | 23,791.06 / 5.16% | 12% |
| 4 / 2030-11-08 | 4.0% + 2.0% | 12,619.29 / 33.0% | 3.4% + 2.0% − 0.80% | 10,909.75 / 42.5% | 1,485.22 | 8.5% | 25,014.26 / 5.14% | 13% |
| 5 / 2031-11-08 | 3.8% + 2.0% | 13,351.21 / 34.0% | 3.4% + 1.9% − 0.75% | 11,406.14 / 43.0% | 1,514.92 | 8.0% | 26,272.28 / 5.03% | 14% |
| 6 / 2032-11-08 | 3.5% + 1.8% | 14,058.83 / 35.0% | 3.2% + 1.8% − 0.75% | 11,890.90 / 43.5% | 1,545.22 | 7.8% | 27,494.95 / 4.65% | 14% |
| 7 / 2033-11-08 | 3.2% + 1.6% | 14,733.65 / 35.5% | 3.0% + 1.7% − 0.75% | 12,360.59 / 44.0% | 1,576.13 | 7.5% | 28,670.37 / 4.28% | 13% |
| 8 / 2034-11-08 | 3.0% + 1.5% | 15,396.67 / 36.0% | 2.8% + 1.5% − 0.75% | 12,799.39 / 44.5% | 1,607.65 | 7.3% | 29,803.71 / 3.95% | 12% |
| 9 / 2035-11-08 | 2.8% + 1.3% | 16,027.93 / 36.5% | 2.7% + 1.3% − 0.75% | 13,215.37 / 45.0% | 1,639.80 | 7.2% | 30,883.11 / 3.62% | 11% |
| 10 / 2036-11-08 | 2.5% + 1.2% | 16,620.96 / 37.0% | 2.5% + 1.0% − 0.75% | 13,578.80 / 45.0% | 1,672.60 | 7.0% | 31,872.36 / 3.20% | 10.5% |

### Income and owner cash

Tax is 21.5%; “Other” is net owner-funded advance investment.

| P | OI / margin | Interest | Tax | NI common | SBC memo | D&A | Capex | WC | Other | Net borrowing | OCFpre / margin | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,644.98 / 21.51% | 1,383.34 | 701.25 | 2,551.74 | 388.71 | 3,347.23 | 1,986.74 | 151.17 | 43.19 | (648.58) | 3,717.88 / 17.22% | 3,069.29 |
| 2 | 5,231.16 / 23.12% | 1,362.14 | 831.84 | 3,028.13 | 407.22 | 3,348.22 | 2,103.95 | 180.99 | 56.56 | (559.93) | 4,034.86 / 17.84% | 3,474.93 |
| 3 | 5,947.45 / 25.00% | 1,345.04 | 989.52 | 3,603.38 | 428.24 | 3,330.75 | 2,260.15 | 190.33 | 71.37 | (449.89) | 4,412.27 / 18.55% | 3,962.38 |
| 4 | 6,669.51 / 26.66% | 1,333.31 | 1,147.28 | 4,178.91 | 450.26 | 3,251.85 | 2,401.37 | 225.13 | 87.55 | (299.12) | 4,716.72 / 18.86% | 4,417.60 |
| 5 | 7,318.91 / 27.86% | 1,329.36 | 1,287.75 | 4,691.29 | 472.90 | 3,152.67 | 2,548.41 | 262.72 | 105.09 | (131.51) | 4,927.74 / 18.76% | 4,796.23 |
| 6 | 7,908.86 / 28.76% | 1,334.32 | 1,413.53 | 5,150.02 | 494.91 | 3,024.44 | 2,694.51 | 302.44 | 137.47 | 61.17 | 5,040.04 / 18.33% | 5,101.21 |
| 7 | 8,456.40 / 29.50% | 1,337.68 | 1,530.52 | 5,576.72 | 516.07 | 2,867.04 | 2,809.70 | 315.37 | 172.02 | 239.19 | 5,146.67 / 17.95% | 5,385.85 |
| 8 | 8,973.98 / 30.11% | 1,350.84 | 1,638.98 | 5,972.25 | 536.47 | 2,831.35 | 2,920.76 | 357.64 | 208.63 | 364.68 | 5,316.57 / 17.84% | 5,681.24 |
| 9 | 9,454.32 / 30.61% | 1,370.90 | 1,737.94 | 6,333.14 | 555.90 | 2,779.48 | 3,026.54 | 370.60 | 216.18 | 463.77 | 5,499.29 / 17.81% | 5,963.06 |
| 10 | 9,876.80 / 30.99% | 1,396.40 | 1,823.28 | 6,644.36 | 573.70 | 2,709.15 | 3,123.49 | 382.47 | 223.11 | 567.26 | 5,624.45 / 17.65% | 6,191.70 |

### Operating balance sheet and discounting

| P | Ordinary NWC | Owner advances | Funding liability | Long/other net | Invested capital | Debt / rate | Operating equity | DF | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 996.08 | 756.19 | 679.83 | 44,457.06 | 46,209.33 | 25,700.82 / 5.25% | 20,508.52 | 0.915164 | 2,808.91 |
| 2 | 1,177.06 | 812.75 | 730.68 | 43,212.79 | 45,202.60 | 25,140.89 / 5.30% | 20,061.71 | 0.837526 | 2,910.34 |
| 3 | 1,367.39 | 884.12 | 794.84 | 42,142.19 | 44,393.71 | 24,691.00 / 5.35% | 19,702.71 | 0.766474 | 3,037.06 |
| 4 | 1,592.52 | 971.67 | 873.55 | 41,291.71 | 43,855.90 | 24,391.88 / 5.40% | 19,464.02 | 0.701449 | 3,098.72 |
| 5 | 1,855.24 | 1,076.76 | 968.03 | 40,687.45 | 43,619.45 | 24,260.37 / 5.45% | 19,359.08 | 0.641941 | 3,078.90 |
| 6 | 2,157.69 | 1,214.23 | 1,091.62 | 40,357.51 | 43,729.43 | 24,321.54 / 5.50% | 19,407.89 | 0.587482 | 2,996.87 |
| 7 | 2,473.06 | 1,386.26 | 1,246.27 | 40,300.17 | 44,159.48 | 24,560.73 / 5.50% | 19,598.76 | 0.537642 | 2,895.66 |
| 8 | 2,830.71 | 1,594.88 | 1,433.83 | 40,389.58 | 44,815.17 | 24,925.41 / 5.50% | 19,889.76 | 0.492031 | 2,795.35 |
| 9 | 3,201.30 | 1,811.06 | 1,628.18 | 40,636.64 | 45,649.01 | 25,389.17 / 5.50% | 20,259.84 | 0.450289 | 2,685.10 |
| 10 | 3,583.77 | 2,034.17 | 1,828.76 | 41,050.98 | 46,668.93 | 25,956.43 / 5.50% | 20,712.49 | 0.412089 | 2,551.53 |

### Partition tests

| P | D | A/S/E | Σ/F | G | FG | Clv | Attr | OCFpre | CE/Cum | Pass E1/E2/E4/E5 | Assignment |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0 | 0.1/0.1/0.3% | 0.5% / 0 | 3.83% | 2.89% | 8% | 1.20% | 17.22% | 0 / 0% | 0/0/0/0 | E3 |
| 2 | 0 | 0.3/0.2/0.5% | 1.0% / 0 | 4.76% | 3.80% | 11% | 1.00% | 17.84% | 0 / 0% | 0/0/0/0 | E3 |
| 3 | 0 | 0.5/0.3/0.8% | 1.6% / 0 | 5.16% | 4.45% | 12% | 0.85% | 18.55% | 0 / 0% | 0/0/0/0 | E3 |
| 4 | 0 | 0.8/0.5/1.1% | 2.4% / 0 | 5.14% | 4.60% | 13% | 0.80% | 18.86% | 0 / 0% | 0/1/0/0 | E2 |
| 5 | 0 | 1.1/0.7/1.4% | 3.2% / 0 | 5.03% | 4.55% | 14% | 0.75% | 18.76% | 0 / 0% | 0/1/0/0 | E2 |
| 6 | 0 | 1.4/0.9/1.7% | 4.0% / 0 | 4.65% | 4.25% | 14% | 0.75% | 18.33% | 0 / 0% | 0/1/0/0 | E2 |
| 7 | 0 | 1.6/1.1/2.0% | 4.7% / 1 | 4.28% | 3.95% | 13% | 0.75% | 17.95% | 0 / 0% | 0/1/0/0 | E2 |
| 8 | 0 | 1.8/1.2/2.2% | 5.2% / 1 | 3.95% | 3.55% | 12% | 0.75% | 17.84% | 0 / 0% | 0/1/0/0 | E2 |
| 9 | 0 | 1.9/1.3/2.4% | 5.6% / 1 | 3.62% | 3.25% | 11% | 0.75% | 17.81% | 0 / 0% | 0/1/0/0 | E2 |
| 10 | 0 | 2.0/1.4/2.5% | 5.9% / 2 | 3.20% | 2.75% | 10.5% | 0.75% | 17.65% | 0 / 0% | 0/1/0/0 | E2 |

### Terminal and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue / growth | 32,828.53 / 3.00% |
| Operating margin / NI common | 30.91% / 6,832.38 |
| D&A / capex / WC / other | 2,790.42 / 3,217.20 / 393.94 / 229.80 |
| Net investment / net borrowing | 1,050.51 / 584.28 |
| Owner cash | 6,366.14 |
| Reinvestment rate / `g ÷ rate` | 13.19% / 22.75% |
| Direct balance-sheet incremental RONC | 20.27% |
| Terminal value / PV | 101,533.33 / 41,840.72 |
| Explicit PV / total equity value | 28,858.44 / 70,699.16 |
| Per share / no-net-borrowing per share | **$132.43 / $126.95** |

# E3 — Processing utility

Central path: switching costs preserve the installed base, but service repair, Clover monetization, cross-selling and emerging products remain incomplete. Value is **$82.82 per share**, or **$81.66 without net borrowing**.

### Segment drivers and revenue

| P / end | M driver | Merchant revenue / margin | F driver | Financial revenue / margin | Corporate revenue | CB | Total revenue / growth | Clover |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-08 | 2.0% + 0.5% | 10,316.50 / 28.5% | 2.0% + 0.25% − 1.25% | 9,420.52 / 38.0% | 1,399.56 | 10.0% | 21,136.57 / 1.62% | 6% |
| 2 / 2028-11-08 | 2.2% + 0.6% | 10,605.36 / 29.0% | 2.2% + 0.30% − 1.20% | 9,542.98 / 38.5% | 1,427.55 | 9.8% | 21,575.89 / 2.08% | 7% |
| 3 / 2029-11-08 | 2.3% + 0.7% | 10,923.52 / 29.5% | 2.3% + 0.35% − 1.15% | 9,686.13 / 39.0% | 1,456.10 | 9.6% | 22,065.75 / 2.27% | 8% |
| 4 / 2030-11-08 | 2.3% + 0.7% | 11,251.23 / 30.0% | 2.3% + 0.40% − 1.10% | 9,841.11 / 39.5% | 1,485.22 | 9.4% | 22,577.56 / 2.32% | 8% |
| 5 / 2031-11-08 | 2.2% + 0.6% | 11,566.26 / 30.5% | 2.2% + 0.40% − 1.10% | 9,988.72 / 40.0% | 1,514.92 | 9.2% | 23,069.91 / 2.18% | 8% |
| 6 / 2032-11-08 | 2.1% + 0.5% | 11,866.98 / 31.0% | 2.1% + 0.40% − 1.10% | 10,128.57 / 40.0% | 1,545.22 | 9.0% | 23,540.77 / 2.04% | 8% |
| 7 / 2033-11-08 | 2.0% + 0.5% | 12,163.66 / 31.5% | 2.0% + 0.40% − 1.10% | 10,260.24 / 40.5% | 1,576.13 | 8.8% | 24,000.02 / 1.95% | 8% |
| 8 / 2034-11-08 | 1.8% + 0.5% | 12,443.42 / 32.0% | 1.9% + 0.40% − 1.10% | 10,383.36 / 40.5% | 1,607.65 | 8.7% | 24,434.43 / 1.81% | 7% |
| 9 / 2035-11-08 | 1.7% + 0.5% | 12,717.18 / 32.5% | 1.8% + 0.40% − 1.10% | 10,497.58 / 41.0% | 1,639.80 | 8.6% | 24,854.56 / 1.72% | 7% |
| 10 / 2036-11-08 | 1.5% + 0.5% | 12,971.52 / 33.0% | 1.8% + 0.40% − 1.10% | 10,613.05 / 41.0% | 1,672.60 | 8.5% | 25,257.17 / 1.62% | 6% |

### Income and owner cash

Tax is 22%; “Other” is net owner-funded advance investment.

| P | OI / margin | Interest | Tax | NI common | SBC memo | D&A | Capex | WC | Other | Net borrowing | OCFpre / margin | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 4,440.22 / 21.01% | 1,383.34 | 672.51 | 2,375.91 | 380.46 | 3,339.58 | 1,902.29 | 63.41 | 21.14 | (752.37) | 3,728.65 / 17.64% | 2,976.28 |
| 2 | 4,665.85 / 21.63% | 1,356.64 | 728.03 | 2,572.55 | 388.37 | 3,279.54 | 1,941.83 | 64.73 | 21.58 | (696.01) | 3,823.95 / 17.72% | 3,127.94 |
| 3 | 4,909.08 / 22.25% | 1,332.20 | 786.91 | 2,781.13 | 397.18 | 3,199.53 | 1,985.92 | 88.26 | 33.10 | (607.49) | 3,873.39 / 17.55% | 3,265.90 |
| 4 | 5,162.58 / 22.87% | 1,311.85 | 847.16 | 2,994.53 | 406.40 | 3,115.70 | 2,077.14 | 90.31 | 45.16 | (502.29) | 3,897.64 / 17.26% | 3,395.35 |
| 5 | 5,416.07 / 23.48% | 1,296.62 | 906.28 | 3,203.94 | 415.26 | 2,999.09 | 2,145.50 | 115.35 | 57.67 | (378.52) | 3,884.50 / 16.84% | 3,505.99 |
| 6 | 5,617.94 / 23.86% | 1,287.70 | 952.65 | 3,368.17 | 423.73 | 2,824.89 | 2,236.37 | 117.70 | 70.62 | (222.58) | 3,768.37 / 16.01% | 3,545.79 |
| 7 | 5,870.49 / 24.46% | 1,275.46 | 1,010.91 | 3,574.53 | 432.00 | 2,640.00 | 2,352.00 | 144.00 | 84.00 | (33.37) | 3,634.53 / 15.14% | 3,601.15 |
| 8 | 6,045.57 / 24.74% | 1,273.62 | 1,049.83 | 3,712.35 | 439.82 | 2,443.44 | 2,443.44 | 146.61 | 97.74 | 135.90 | 3,468.00 / 14.19% | 3,603.90 |
| 9 | 6,270.43 / 25.23% | 1,281.10 | 1,097.65 | 3,881.74 | 447.38 | 2,286.62 | 2,560.02 | 173.98 | 99.42 | 304.12 | 3,334.94 / 13.42% | 3,639.06 |
| 10 | 6,442.28 / 25.51% | 1,297.82 | 1,131.78 | 4,002.57 | 454.63 | 2,146.86 | 2,652.00 | 176.80 | 101.03 | 435.48 | 3,219.60 / 12.75% | 3,655.08 |

### Operating balance sheet and discounting

| P | Ordinary NWC | Owner advances | Funding liability | Long/other net | Invested capital | Debt / rate | Operating equity | DF | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 908.32 | 734.14 | 660.00 | 44,380.27 | 46,022.72 | 25,597.03 / 5.25% | 20,425.70 | 0.915164 | 2,723.79 |
| 2 | 973.05 | 755.71 | 679.40 | 43,042.56 | 44,771.32 | 24,901.02 / 5.30% | 19,870.30 | 0.837526 | 2,619.73 |
| 3 | 1,061.31 | 788.81 | 709.16 | 41,828.94 | 43,679.07 | 24,293.53 / 5.35% | 19,385.54 | 0.766474 | 2,503.22 |
| 4 | 1,151.62 | 833.97 | 749.75 | 40,790.38 | 42,775.97 | 23,791.24 / 5.40% | 18,984.73 | 0.701449 | 2,381.66 |
| 5 | 1,266.97 | 891.64 | 801.60 | 39,936.79 | 42,095.40 | 23,412.72 / 5.45% | 18,682.68 | 0.641941 | 2,250.64 |
| 6 | 1,384.68 | 962.26 | 865.09 | 39,348.27 | 41,695.21 | 23,190.14 / 5.50% | 18,505.07 | 0.587482 | 2,083.08 |
| 7 | 1,528.68 | 1,046.26 | 940.61 | 39,060.27 | 41,635.21 | 23,156.77 / 5.50% | 18,478.44 | 0.537642 | 1,936.13 |
| 8 | 1,675.28 | 1,144.00 | 1,028.48 | 39,060.27 | 41,879.55 | 23,292.67 / 5.50% | 18,586.88 | 0.492031 | 1,773.23 |
| 9 | 1,849.27 | 1,243.42 | 1,117.86 | 39,333.67 | 42,426.35 | 23,596.79 / 5.50% | 18,829.56 | 0.450289 | 1,638.63 |
| 10 | 2,026.07 | 1,344.45 | 1,208.68 | 39,838.81 | 43,209.33 | 24,032.27 / 5.50% | 19,177.06 | 0.412089 | 1,506.22 |

### Partition tests

| P | D | A/S/E | Σ/F | G | FG | Clv | Attr | OCFpre | CE/Cum | Pass E1/E2/E4/E5 | Assignment |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0 | 0.1/0.1/0.2% | 0.4% / 0 | 1.62% | 0.75% | 6% | 1.25% | 17.64% | 0 / 0% | 0/0/0/0 | E3 |
| 2 | 0 | 0.2/0.1/0.3% | 0.6% / 0 | 2.08% | 1.30% | 7% | 1.20% | 17.72% | 0 / 0% | 0/0/0/0 | E3 |
| 3 | 0 | 0.3/0.2/0.4% | 0.9% / 0 | 2.27% | 1.50% | 8% | 1.15% | 17.55% | 0 / 0% | 0/0/0/0 | E3 |
| 4 | 0 | 0.4/0.3/0.5% | 1.2% / 0 | 2.32% | 1.60% | 8% | 1.10% | 17.26% | 0 / 0% | 0/0/0/0 | E3 |
| 5 | 0 | 0.5/0.4/0.6% | 1.5% / 0 | 2.18% | 1.50% | 8% | 1.10% | 16.84% | 0 / 0% | 0/0/0/0 | E3 |
| 6 | 0 | 0.6/0.5/0.7% | 1.8% / 0 | 2.04% | 1.40% | 8% | 1.10% | 16.01% | 0 / 0% | 0/0/0/0 | E3 |
| 7 | 0 | 0.7/0.6/0.8% | 2.1% / 0 | 1.95% | 1.30% | 8% | 1.10% | 15.14% | 0 / 0% | 0/0/0/0 | E3 |
| 8 | 0 | 0.8/0.7/0.9% | 2.4% / 0 | 1.81% | 1.20% | 7% | 1.10% | 14.19% | 0 / 0% | 0/0/0/0 | E3 |
| 9 | 0 | 0.9/0.8/1.0% | 2.7% / 0 | 1.72% | 1.10% | 7% | 1.10% | 13.42% | 0 / 0% | 0/0/0/0 | E3 |
| 10 | 0 | 1.0/0.9/1.1% | 3.0% / 0 | 1.62% | 1.10% | 6% | 1.10% | 12.75% | 0 / 0% | 0/0/0/0 | E3 |

### Terminal and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue / growth | 25,888.60 / 2.50% |
| Operating margin / NI common | 25.47% / 4,101.15 |
| D&A / capex / WC / other | 2,200.53 / 2,718.30 / 181.22 / 103.55 |
| Net investment / net borrowing | 802.55 / 446.36 |
| Owner cash | 3,744.96 |
| Reinvestment rate / `g ÷ rate` | 15.61% / 16.02% |
| Direct balance-sheet incremental RONC | 14.64% |
| Terminal value / PV | 55,317.04 / 22,795.52 |
| Explicit PV / total equity value | 21,416.34 / 44,211.86 |
| Per share / no-net-borrowing per share | **$82.82 / $81.66** |

# E4 — Client erosion

Central path: sustained client losses, weak Clover monetization and remediation spending overcome part of the installed-base advantage without triggering default. Value is **$7.62 per share**, or **$11.90 without net borrowing**. Net borrowing lowers value because the mandated financing rule produces debt repayment during early asset runoff.

### Segment drivers and revenue

| P / end | M driver | Merchant revenue / margin | F driver | Financial revenue / margin | Corporate revenue | CB | Total revenue / growth | Clover |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-08 | −1.0% − 0.5% | 9,971.23 / 27.0% | 0.5% − 1.9% − 1.6% | 9,101.27 / 36.0% | 1,364.22 | 10.5% | 20,436.73 / −1.74% | −2% |
| 2 / 2028-11-08 | −1.5% − 0.5% | 9,771.81 / 26.0% | 0.0% − 2.0% − 1.8% | 8,755.42 / 35.0% | 1,350.58 | 11.0% | 19,877.81 / −2.73% | −3% |
| 3 / 2029-11-08 | −2.0% − 0.5% | 9,527.51 / 25.0% | −0.5% − 1.8% − 2.0% | 8,378.94 / 34.0% | 1,337.07 | 11.5% | 19,243.53 / −3.19% | −4% |
| 4 / 2030-11-08 | −2.5% − 0.5% | 9,241.69 / 24.0% | −1.0% − 1.5% − 2.0% | 8,001.89 / 32.0% | 1,323.70 | 12.0% | 18,567.28 / −3.51% | −5% |
| 5 / 2031-11-08 | −2.5% − 0.5% | 8,964.44 / 23.0% | −1.0% − 1.5% − 2.0% | 7,641.80 / 30.0% | 1,310.47 | 12.5% | 17,916.70 / −3.50% | −5% |
| 6 / 2032-11-08 | −2.5% − 0.5% | 8,695.50 / 22.0% | −1.0% − 1.5% − 2.0% | 7,297.92 / 29.0% | 1,297.36 | 13.0% | 17,290.79 / −3.49% | −5% |
| 7 / 2033-11-08 | −2.5% − 0.5% | 8,434.64 / 21.0% | −0.5% − 1.5% − 2.0% | 7,006.01 / 28.0% | 1,284.39 | 13.5% | 16,725.03 / −3.27% | −5% |
| 8 / 2034-11-08 | −2.0% − 0.5% | 8,223.77 / 20.0% | −0.5% − 1.0% − 2.0% | 6,760.80 / 27.0% | 1,271.54 | 14.0% | 16,256.11 / −2.80% | −4% |
| 9 / 2035-11-08 | −2.0% − 0.5% | 8,018.18 / 19.0% | −0.25% − 0.75% − 2.0% | 6,557.97 / 26.0% | 1,258.83 | 14.0% | 15,834.98 / −2.59% | −3% |
| 10 / 2036-11-08 | −1.5% − 0.5% | 7,857.81 / 19.0% | 0.0% − 0.5% − 2.0% | 6,394.02 / 25.0% | 1,246.24 | 14.0% | 15,498.08 / −2.13% | −2% |

### Income and owner cash

Tax is 23% when pretax income is positive; no tax benefit is assumed for losses. Other reinvestment combines advance release with recurring remediation.

| P | OI / margin | Interest | Tax | NI common | SBC memo | D&A | Capex | WC | Other | Net borrowing | OCFpre / margin | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,860.00 / 18.89% | 1,515.09 | 539.33 | 1,797.41 | 408.73 | 3,269.88 | 1,941.49 | (102.18) | 347.42 | (602.43) | 2,880.56 / 14.09% | 2,278.13 |
| 2 | 3,470.12 / 17.46% | 1,544.82 | 442.82 | 1,474.53 | 397.56 | 3,081.06 | 1,888.39 | (99.39) | 337.92 | (530.67) | 2,428.67 / 12.22% | 1,897.99 |
| 3 | 3,083.40 / 16.02% | 1,576.02 | 346.70 | 1,152.98 | 384.87 | 2,886.53 | 1,828.13 | (96.22) | 346.38 | (449.52) | 1,961.21 / 10.19% | 1,511.69 |
| 4 | 2,627.03 / 14.15% | 1,609.84 | 233.95 | 775.81 | 371.35 | 2,692.26 | 1,671.05 | (55.70) | 315.64 | (423.40) | 1,537.06 / 8.28% | 1,113.67 |
| 5 | 2,198.99 / 12.27% | 1,582.32 | 141.83 | 467.67 | 358.33 | 2,508.34 | 1,522.92 | (53.75) | 268.75 | (428.49) | 1,238.09 / 6.91% | 809.59 |
| 6 | 1,870.67 / 10.82% | 1,554.47 | 72.73 | 236.56 | 345.82 | 2,334.26 | 1,383.26 | (34.58) | 207.49 | (432.76) | 1,014.65 / 5.87% | 581.89 |
| 7 | 1,568.88 / 9.38% | 1,526.34 | 9.78 | 26.06 | 334.50 | 2,174.25 | 1,254.38 | (16.73) | 167.25 | (427.90) | 795.42 / 4.76% | 367.52 |
| 8 | 1,292.74 / 7.95% | 1,498.52 | 0 | (212.29) | 325.12 | 1,950.73 | 1,219.21 | 0 | 130.05 | (334.53) | 389.19 / 2.39% | 54.66 |
| 9 | 1,108.27 / 7.00% | 1,476.78 | 0 | (374.84) | 316.70 | 1,662.67 | 1,345.97 | 0 | 79.17 | (132.11) | (137.32) / −0.87% | (269.42) |
| 10 | 1,016.64 / 6.56% | 1,468.19 | 0 | (457.75) | 309.96 | 1,394.83 | 1,472.32 | 0 | 46.49 | 68.96 | (581.74) / −3.75% | (512.78) |

### Operating balance sheet and discounting

| P | Ordinary NWC | Owner advances | Funding liability | Long/other net | Invested capital | Debt / rate | Operating equity | DF | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 742.73 | 651.69 | 585.88 | 44,897.90 | 46,292.32 | 25,746.97 / 5.75% | 20,545.35 | 0.915164 | 2,084.86 |
| 2 | 643.34 | 592.06 | 532.27 | 44,102.79 | 45,338.18 | 25,216.30 / 6.00% | 20,121.88 | 0.837526 | 1,589.62 |
| 3 | 547.12 | 553.57 | 497.67 | 43,429.26 | 44,529.96 | 24,766.78 / 6.25% | 19,763.18 | 0.766474 | 1,158.67 |
| 4 | 491.42 | 535.00 | 480.98 | 42,742.27 | 43,768.70 | 24,343.38 / 6.50% | 19,425.32 | 0.701449 | 781.18 |
| 5 | 437.67 | 535.00 | 480.98 | 42,025.61 | 42,998.28 | 23,914.88 / 6.50% | 19,083.39 | 0.641941 | 519.71 |
| 6 | 403.09 | 535.00 | 480.98 | 41,282.10 | 42,220.19 | 23,482.13 / 6.50% | 18,738.07 | 0.587482 | 341.85 |
| 7 | 386.36 | 535.00 | 480.98 | 40,529.48 | 41,450.84 | 23,054.23 / 6.50% | 18,396.61 | 0.537642 | 197.59 |
| 8 | 386.36 | 535.00 | 480.98 | 39,928.00 | 40,849.37 | 22,719.70 / 6.50% | 18,129.67 | 0.492031 | 26.89 |
| 9 | 386.36 | 535.00 | 480.98 | 39,690.48 | 40,611.84 | 22,587.59 / 6.50% | 18,024.25 | 0.450289 | (121.32) |
| 10 | 386.36 | 535.00 | 480.98 | 39,814.46 | 40,735.83 | 22,656.55 / 6.50% | 18,079.28 | 0.412089 | (211.31) |

### Partition tests

| P | D | A/S/E | Σ/F | G | FG | Clv | Attr | OCFpre | CE/Cum | Pass E1/E2/E4/E5 | Assignment |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0 | 0.1/0.1/0.2% | 0.4% / 0 | −1.74% | −2.66% | −2% | 1.60% | 14.09% | 0 / 0% | 0/0/0/0 | E3 |
| 2 | 0 | 0.1/0.1/0.2% | 0.4% / 0 | −2.73% | −3.80% | −3% | 1.80% | 12.22% | 0 / 2% | 0/0/0/0 | E3 |
| 3 | 0 | 0.1/0.1/0.2% | 0.4% / 0 | −3.19% | −4.30% | −4% | 2.00% | 10.19% | 1 / 4% | 0/0/0/0 | E3 |
| 4 | 0 | 0.1/0.1/0.2% | 0.4% / 0 | −3.51% | −4.50% | −5% | 2.00% | 8.28% | 1 / 6% | 0/0/0/0 | E3 |
| 5 | 0 | 0.1/0.1/0.2% | 0.4% / 0 | −3.50% | −4.50% | −5% | 2.00% | 6.91% | 1 / 8% | 0/0/0/0 | E3 |
| 6 | 0 | 0.1/0.1/0.2% | 0.4% / 0 | −3.49% | −4.50% | −5% | 2.00% | 5.87% | 1 / 10% | 0/0/0/0 | E3 |
| 7 | 0 | 0.1/0.1/0.2% | 0.4% / 0 | −3.27% | −4.00% | −5% | 2.00% | 4.76% | 1 / 12% | 0/0/0/0 | E3 |
| 8 | 0 | 0.1/0.1/0.2% | 0.4% / 0 | −2.80% | −3.50% | −4% | 2.00% | 2.39% | 1 / 14% | 0/0/0/0 | E3 |
| 9 | 0 | 0.1/0.1/0.2% | 0.4% / 0 | −2.59% | −3.00% | −3% | 2.00% | −0.87% | 1 / 16% | 0/0/0/0 | E3 |
| 10 | 0 | 0.1/0.1/0.2% | 0.4% / 0 | −2.13% | −2.50% | −2% | 2.00% | −3.75% | 1 / 18% | 0/0/1/0 | E4 |

### Terminal and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue / growth | 15,498.08 / 0% |
| Operating margin / NI common | 6.56% / (462.23) |
| D&A / capex / WC / other | 1,394.83 / 1,472.32 / 0 / 46.49 |
| Net investment / net borrowing | 123.98 / 68.96 |
| Owner cash | (517.26) |
| Reinvestment rate / `g ÷ rate` | 15.84% / 0% |
| Direct balance-sheet incremental RONC | 0% |
| Terminal value / PV | (5,579.94) / (2,299.43) |
| Explicit PV / unfloored equity | 6,367.75 / 4,068.32 |
| Per share / no-net-borrowing per share | **$7.62 / $11.90** |

Owners continue funding the negative terminal cash flow. The equity floor does not bind because positive earlier receipts exceed the negative terminal contribution. Its rate sensitivity is consequently non-monotonic: a higher discount rate reduces the present burden of the negative terminal value.

# E5 — Financial restructuring

Representative mechanism: severe client loss and recurring remediation consume cash, refinancing cost rises, and a restructuring trigger occurs at P3. Value equals pre-event receipts and owner contributions plus common recovery. Common recovery is **$0 judgment** because the evidence establishes large senior claims but does not establish distributable value above them. The unfloored equity value is **negative $2,693.82m**, so the reported value is **$0 per share**, also $0 with net borrowing set to zero.

### Pre-event schedule

| P / end | Merchant driver / revenue / margin | Financial driver / revenue / margin | Corporate revenue | Total revenue / growth | Clover |
|---|---:|---:|---:|---:|---:|
| 1 / 2027-11-08 | −3% − 1% / 9,755.44 / 25% | −1% − 2.5% − 1.5% / 8,941.65 / 33% | 1,364.22 | 20,061.31 / −3.55% | −5% |
| 2 / 2028-11-08 | −7% − 1% / 8,975.00 / 15% | −5% − 5% − 2% / 7,868.65 / 20% | 1,323.30 | 18,166.95 / −9.44% | −10% |

| P | OI / margin | Interest | Tax | NI common | D&A | Capex | WC | Other reinvestment | Net borrowing | OCFpre / margin | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,039.88 / 15.15% | 1,712.71 | 305.25 | 1,013.90 | 3,209.81 | 2,006.13 | (200.61) | 2,908.89 | 836.83 | (490.70) / −2.45% | 346.13 |
| 2 | (203.03) / −1.12% | 2,174.90 | 0 | (2,385.19) | 2,725.04 | 1,453.36 | (363.34) | 4,360.07 | 1,515.62 | (5,110.23) / −28.13% | (3,594.61) |

| P | Ordinary NWC | Owner advances | Funding liability | Long/other net | Invested capital | Debt / rate | Operating equity | DF | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 644.30 | 612.69 | 550.82 | 47,623.07 | 48,880.06 | 27,186.23 / 6.5% | 21,693.83 | 0.915164 | 316.76 |
| 2 | 280.96 | 431.02 | 387.50 | 50,893.12 | 51,605.11 | 28,701.85 / 8.0% | 22,903.26 | 0.837526 | (3,010.58) |

### Partition tests

| P | Default | Other tested variables | Pass E5 | Assignment |
|---|---:|---|---:|---|
| 1 | 0 | Growth −3.55%; FG −4.37%; Clover −5%; attrition 1.5%; OCFpre −2.45% | 0 | E3 provisional |
| 2 | 0 | Growth −9.44%; FG −12%; Clover −10%; attrition 2.0%; OCFpre −28.13% | 0 | E3 provisional |
| 3 | 1 | Operating tests cease to be meaningful after restructuring | 1 | E5 |
| 4 | 1 | N/A after permanent trigger | 1 | E5 |
| 5 | 1 | N/A after permanent trigger | 1 | E5 |
| 6 | 1 | N/A after permanent trigger | 1 | E5 |
| 7 | 1 | N/A after permanent trigger | 1 | E5 |
| 8 | 1 | N/A after permanent trigger | 1 | E5 |
| 9 | 1 | N/A after permanent trigger | 1 | E5 |
| 10 | 1 | N/A after permanent trigger | 1 | E5 |

| Valuation component | Amount |
|---|---:|
| PV of pre-event owner cash | (2,693.82) |
| Common recovery at P3 | 0 |
| Unfloored equity / floored equity | (2,693.82) / 0 |
| Per share / no-net-borrowing per share | **$0 / $0** |

# Period-one comparison and justifications

P1 covers November 9, 2026 through November 8, 2027. Revenue is built from:

- 53/92 of estimated Q4 2026 segment revenue after the valuation date.
- Q1–Q3 2027 plus 39/92 of Q4 2027.
- Q3 2026 annualized segment revenue multiplied by each outcome’s 2027 drivers.

The Q4 2026 segment estimates—Merchant $2,550m, Financial $2,360m and Corporate $344m—are judgments anchored to Q3 and management’s statement that revenue would accelerate in Q4. No cash receipt before November 9 is valued.

Common comparator evidence:

- FY2026 GAAP-revenue guidance midpoint: $20,981.07m, derived from 2025 revenue of $21,193m and the filed −1.5% to −0.5% GAAP range.
- Latest-quarter annualized revenue: $20,784m.
- Latest-quarter normalized GAAP operating margin: 19.83%. This removes goodwill impairment, the net facility/disposition item, merger costs and severance, but retains multi-year transformation expense and recurring acquisition amortization; it also moves settlement-funding interest into operating cost.
- Q3 annualized capex: `(1,438 − 956) × 4 = $1,928m`.
- Q3 annualized D&A: `(2,554 − 1,701) × 4 = $3,412m`.
- Current adjusted tax rate: 19.5%.

These figures come from the [Q3 2026 release, pp.2, 7–10 and 13–15](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm), [Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm), and [Q2 Form 10-Q, cash flow and MD&A p.44](https://www.sec.gov/Archives/edgar/data/798354/000079835426000031/fisv-20260630.htm).

| Outcome | Metric | Forecast | Company guidance | Latest-quarter annualized run rate | P1 target or signed-contract evidence |
|---|---|---:|---|---:|---|
| E1 | Revenue | 21,840.99 | FY26 organic −1% to 0%; GAAP midpoint 20,981.07 | 20,784 | 2026–29 adjusted revenue CAGR 4–6%; Merchant 6–8%; Financial 2–4%; Clover medium-term revenue 10–15% |
| E1 | Operating margin | 22.26% GAAP | About 34% 2026 adjusted | 19.83% normalized GAAP; 31.2% adjusted | 37%+ adjusted in 2029 |
| E1 | Capex | 2,031.21 / 9.30% | No separate P1 dollar guide | 1,928 / 9.28% | 7.5–9.0% of adjusted revenue in 2027–29 |
| E1 | D&A | 3,385.35 / 15.50% | None | 3,412 / 16.42% | None |
| E1 | Tax | 21.5% | About 19.5% adjusted for 2026 | 19.5% | 21–22% by 2029 |
| E2 | Revenue | 21,595.05 | Same | 20,784 | Same targets; Flagstar Finxact and UW DNA agreements are signed but have no disclosed revenue |
| E2 | Operating margin | 21.51% | About 34% adjusted | 19.83% normalized GAAP | 37%+ adjusted in 2029 |
| E2 | Capex | 1,986.74 / 9.20% | None | 1,928 / 9.28% | 7.5–9.0% |
| E2 | D&A | 3,347.23 / 15.50% | None | 3,412 / 16.42% | None |
| E2 | Tax | 21.5% | About 19.5% | 19.5% | 21–22% |
| E3 | Revenue | 21,136.57 | Same | 20,784 | Below management’s medium-term growth range |
| E3 | Operating margin | 21.01% | About 34% adjusted | 19.83% normalized GAAP | Does not reach the 2029 target |
| E3 | Capex | 1,902.29 / 9.00% | None | 1,928 / 9.28% | Top of target range |
| E3 | D&A | 3,339.58 / 15.80% | None | 3,412 / 16.42% | None |
| E3 | Tax | 22.0% | About 19.5% | 19.5% | 21–22% |
| E4 | Revenue | 20,436.73 | Same | 20,784 | Signed wins fail to offset losses |
| E4 | Operating margin | 18.89% | About 34% adjusted | 19.83% normalized GAAP | 2029 target fails |
| E4 | Capex | 1,941.49 / 9.50% | None | 1,928 / 9.28% | Above medium-term range because remediation persists |
| E4 | D&A | 3,269.88 / 16.00% | None | 3,412 / 16.42% | None |
| E4 | Tax | 23.0% | About 19.5% | 19.5% | 1 point above target for foreign/discrete-tax uncertainty |
| E5 | Revenue | 20,061.31 | Same | 20,784 | Contracts do not prevent broad deterioration |
| E5 | Operating margin | 15.15% | About 34% adjusted | 19.83% normalized GAAP | Targets fail |
| E5 | Capex | 2,006.13 / 10.00% | None | 1,928 / 9.28% | Emergency remediation exceeds target |
| E5 | D&A | 3,209.81 / 16.00% | None | 3,412 / 16.42% | None |
| E5 | Tax | 23.0% | About 19.5% | 19.5% | Same downside judgment as E4 |

Required deviation explanations:

- E1 revenue is 4.10% and E2 revenue 2.93% above the FY2026 GAAP-guidance midpoint because P1 contains almost eleven months of 2027 and those outcomes adopt mechanisms consistent with management’s 2027–29 segment growth targets. E1 remains within 5.09% of the Q3 annualized run rate.
- E1’s 22.26% operating margin is 12.26% above the normalized Q3 margin because its mechanism includes early cross-selling and service-cost recovery; it remains far below management’s 34% adjusted baseline because recurring acquisition amortization and transformation spending remain.
- E5’s operating margin is 23.59% below the run rate because recurring remediation and client-loss costs are its causal mechanism.
- E1/E2 tax is 10.26% above the current adjusted rate, and E3–E5 are 12.82%–17.95% above it. The current rate includes 2026 discrete items; the model normalizes toward management’s 21–22% target, with an extra point in E4/E5 for foreign-tax and valuation-allowance risk.
- No P1 revenue forecast is more than 10% from the latest annualized run rate. No capex or D&A forecast is more than 10% from its run rate.

# Assumption register

| Assumption | Definition, units and period | Value / outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| Equity hurdle | Common equity discount rate | 9.27%, all outcomes and periods | Treasury 4.86% plus Damodaran ERP 4.41%; newest published observations | Published inputs can change after the valuation date |
| P1 timing | Future receipts only | 2026-11-09 to 2027-11-08 | Valuation date and Q3 filing date | Q4 seasonality approximated using segment estimates |
| Starting segment revenue | TTM GAAP revenue | Merchant 10,040; Financial 9,350; Corporate 1,409 | FY2025 plus 9M2026 less 9M2025, [2025 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm) and Q3 2026 10-Q | Portfolio exits complicate constant-scope comparisons |
| Revenue drivers | Volume/account growth, price/mix, attrition | Annual schedule above | Q3 results and Investor Day volume/attrition disclosures | Fiserv does not disclose enough product-level revenue to independently forecast every subline |
| Medium-term targets | Company forward statements, not adopted wholesale | Total 4–6%, Merchant 6–8%, Financial 2–4%, Clover 10–15%, margin 37%+, capex 7.5–9%, tax 21–22% | [2026 Investor Day, revenue, margin, cash-flow and target slides](https://www.sec.gov/Archives/edgar/data/798354/000119312526224085/d127045ddefa14a.htm) | Non-GAAP definitions and execution risk |
| Segment margins | GAAP segment OI margins | Outcome schedules | 2023–2025 segment history and 9M2026 Merchant 28.4%, Financial 38.3% | Corporate allocation and acquired amortization are not segment expenses |
| Corporate burden | Unallocated operating cost as percentage of Merchant plus Financial revenue | E1 10%→6.5%; E2 10%→7%; E3 10%→8.5%; E4 10.5%→14% | FY2025 and 2026 Corporate results; Q3 adjustment reconciliation | Savings timing and recurring transformation expense |
| D&A | Percentage of revenue | Schedules; terminal 8.5% E1–E3, 9% E4 | Five-year history 15.1%–20.0%; acquired amortization is declining | Future capitalized software and acquired intangibles |
| Capex | Property, equipment, capitalized software and intangibles | Terminal 10.0%, 9.8%, 10.5%, 9.5% for E1–E4 | Five-year history 7.15%–8.34%; TTM 9.04%; management 7.5–9.0% medium-term target | Terminal ratios exceed history where growth investment must replace declining acquired amortization |
| Working capital | Cash investment, positive for use | Outcome schedules | Five-year ratio 0.10%–4.92%; TTM 1.30% | Historical line is timing-sensitive |
| Other reinvestment | Owner-funded advances plus recurring remediation | E1–E3 0.1%–0.7%; E4 advance release plus 0.3%–2% remediation; E5 15%–25% remediation | $350m merchant advances, $1,004m settlement advances, $641m related funding; transformation disclosures | Gross originations and future third-party funding are not fully disclosed |
| Advance funded share | Operating-liability funded portion of advance assets | 47.34%, all outcomes | `641 / 1,354`; Q3 10-Q Note 1 and debt discussion | Individual advance programs have different funding arrangements |
| Advance funding cost | Cost retained in operating margin | 16.548% | Q3 10-Q foreign-lines table | Latin American rates are volatile |
| Financing leverage | Financing debt divided by operating invested capital | 55.6182%, all operating outcomes | `26,422 / 47,506` | Book invested capital contains goodwill and does not measure replacement cost |
| Debt-rate path | Interest on opening financing debt | E1–E3 5.25%→5.50%; E4 5.75%→6.50%; E5 6.5%→8% | TTM interest, 2027–29 maturities, revolver pricing and up-to-2-point below-investment-grade note adjustment; Q3 10-Q Note 10 | Actual refinance mix, currency and ratings |
| SBC | Expense retained in margins | 1.8% revenue E1–E3; 2% E4/E5 | Five-year history 1.47%–1.82%; TTM 1.92% | Award values and forfeitures |
| Tax | Effective tax on positive pretax income | 21.5% E1/E2, 22% E3, 23% E4/E5 | Management 21–22% medium-term target; Q3 reconciliation | Jurisdictional mix and discrete items |
| Terminal growth | P11 and perpetuity | E1 3.5%, E2 3.0%, E3 2.5%, E4 0% | Federal Reserve longer-run real GDP 2.0% and PCE inflation 2.0%; CBO 2027–36 real GDP average 1.8% | Mature-company growth can differ materially from nominal GDP |
| Shares | Fixed diluted count | 533.847720m | October 30 shares plus Q3 profitable-case dilution | No buyback accretion; future equity grants held constant |
| Excess assets | Added to equity value | $0 | Accessible cash below $500m operating minimum; strategic affiliates retained in operations | Entity-level affiliate value unavailable |
| E5 recovery | Common recovery after P3 trigger | $0 judgment | $26.4bn financing debt and senior claim structure; no evidence of value above claims | Recovery cannot be established without a restructuring balance sheet |

Terminal macro anchors are from the [Federal Reserve’s September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) and [CBO, The Budget and Economic Outlook: 2026 to 2036, GDP and Components](https://www.cbo.gov/publication/62105).

# Terminal moat and return audit

E1–E3 terminal returns exceed `r`. They rest only on the structural moats identified in Research:

- switching costs in core, issuer and embedded processing;
- STAR/Accel network participation;
- issued regulatory licences and network standing; and
- efficient scale in regulated, resilient core-processing infrastructure.

The time-boxed Clover and alliance-distribution moats support forecast-period revenue only. They receive no separate terminal asset or premium after P10. E1’s emerging services receive no independent “technology moat”; in that outcome they earn returns only by becoming integrated with the existing structural processing relationships. Terminal growth of 2.5%–3.5% remains at or below the approximately 4% nominal macro anchor. E4 earns no terminal excess return.

| Outcome | Terminal growth | Reinvestment rate | `g ÷ reinvestment` | Balance-sheet RONC | `r` | Support |
|---|---:|---:|---:|---:|---:|---|
| E1 | 3.50% | 13.17% | 26.57% | 24.66% | 9.27% | Structural switching, network, regulatory standing and scale |
| E2 | 3.00% | 13.19% | 22.75% | 20.27% | Same structural moats after service repair |
| E3 | 2.50% | 15.61% | 16.02% | 14.64% | Lower but continuing structural captivity and scale |
| E4 | 0% | 15.84% | 0% | 0% | Moats eroded; no excess terminal return |
| E5 | N/A | N/A | N/A | N/A | N/A | No going-concern terminal value |

# Sensitivities

“P7 ratios held” rebuilds P8–P10 and terminal economics using P7 growth, segment margins, D&A, capex, working-capital and other-reinvestment ratios, while retaining the same terminal growth rate.

| Outcome | `r − 100bp` | Central | `r + 100bp` | P7 ratios held | Net borrowing zero |
|---|---:|---:|---:|---:|---:|
| E1 | 220.27 | **179.21** | 150.43 | 177.27 | 169.38 |
| E2 | 159.06 | **132.43** | 113.19 | 132.51 | 126.95 |
| E3 | 96.93 | **82.82** | 72.32 | 85.57 | 81.66 |
| E4 | 6.89 | **7.62** | 8.13 | 15.58 | 11.90 |
| E5 | 0 | **0** | 0 | N/A | 0 |

E4’s rate sensitivity reverses because its terminal contribution is negative: raising the discount rate reduces the present value of future owner funding.

# Post-balance-sheet cash treatment

The latest balance sheet is September 30, 2026, but valuation is November 9. The model rolls September 30 capital through November 8 using a 39/92 Q4 operating stub:

- Stub revenue: $2,227.24m.
- D&A: TTM ratio × stub revenue.
- Capex: TTM ratio × stub revenue.
- Working-capital investment: TTM ratio × stub revenue.
- Net investment: $(130.54)m.
- Net borrowing: `L × (130.54) = $(72.60)m`.

This produces valuation-date opening financing debt of $26,349.40m and invested capital of $47,375.46m. Stub owner cash is not discounted or counted as a future receipt. Unknown acquisitions, repurchases or other financing between September 30 and November 8 cannot be established and are not invented; this is a limitation. The planned Q4 repurchase receives no accretion because shares are held constant.

# Evidence and limitations

Primary filings and model-specific sources were retrieved November 9, 2026, approximately 14:14–14:28 CST:

- [Fiserv Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm): balance sheet pp.3–4; advance assets Note 1 pp.7–8; debt Note 10 pp.22–24; segment Note 18 pp.30–34; MD&A pp.35–52.
- [Fiserv Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm): outlook p.2; adjustment reconciliations pp.7–10; balance sheet/cash flow and non-GAAP detail pp.13–15.
- [Fiserv Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/798354/000079835426000031/fisv-20260630.htm): statements and D&A detail; capex and operating-cash discussion p.44.
- [Fiserv 2026 Investor Day presentation](https://www.sec.gov/Archives/edgar/data/798354/000119312526224085/d127045ddefa14a.htm): core attrition, Clover, revenue growth, margin, capex, tax, leverage and 2029 target slides.
- [Fiserv 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm): audited financial statements, segment history, capex, D&A, debt and tax notes.
- [Federal Reserve, September 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm): Table 1, longer-run real GDP and PCE inflation.
- [Congressional Budget Office, The Budget and Economic Outlook: 2026 to 2036](https://www.cbo.gov/publication/62105): “GDP and Its Components.”
- [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve): November 6, 2026 row.
- [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm): November 1, 2026 implied ERP update.

No new primary evidence contradicts the Weigh outcome definitions or probabilities. Model values therefore do not alter them.

Material limitations are product-level revenue disclosure, the absence of gross advance-originations guidance, the inability to observe post-September balance-sheet transactions, the use of book invested capital containing acquisition goodwill, and the absence of an E5 restructuring balance sheet. These limitations widen value uncertainty but do not support changing probabilities without new evidence.

# Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 | E1 | 8% → 8% | Not previously modeled → $179.21 |
| M2 | E2 | 27% → 27% | Not previously modeled → $132.43 |
| M3 | E3 | 47% → 47% | Not previously modeled → $82.82 |
| M4 | E4 | 16% → 16% | Not previously modeled → $7.62 |
| M5 | E5 | 2% → 2% | Not previously modeled → $0.00 |

# Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| E1 | Ecosystem breakout | 8% | $179.21 |
| E2 | Integrated renewal | 27% | $132.43 |
| E3 | Processing utility | 47% | $82.82 |
| E4 | Client erosion | 16% | $7.62 |
| E5 | Financial restructuring | 2% | $0.00 |
| **Probability-weighted scenario value** |  | **100%** | **$90.24** |