**Constants —** `r = 9.39% = 4.98%` U.S. Treasury nominal 10-year par yield observed November 10, 2026 [F] + `4.41%` Damodaran implied U.S. ERP dated November 1, 2026, trailing 12-month adjusted payout [F]; valuation date November 10, 2026; diluted shares `337.860181 million` [D/J]; excess assets `$2,103 million` [D/J]; `L = $1,602 million debt / $4,971 million invested capital = 32.2269161%` [D]; schedules are US$ millions except stores, percentages and per-share values. [S1][S2][S3]

# YUMC model-stage report

Labels: **[F] sourced fact**, **[D] derived**, **[J] judgment**. Calculations use unrounded decimal inputs; displayed figures are rounded. The complete reproducible calculation is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/YUMC/YUMC-20261110T211345Z-dd7e/workings/03-model-dcf.ps1).

## Prominent findings and conflicts

- The weigh-stage financing descriptions generally contemplated zero or negative later net borrowing. The model policy instead requires every ordinary outcome to use the filed financing share unless evidence supports a different lender-provided share. No such outcome-specific lender evidence was available, so O1–O4 use `L = 32.2269161%` and therefore carry positive borrowing when net investment is positive and repayment when net investment is negative. Outcomes and probabilities are unchanged.
- O3’s modeled pre-financing owner-cash margin is 5.26%–6.34%, above the weigh stage’s preliminary 2%–5% range, because capex falls below D&A during retrenchment. It still passes O3 through persistent network retreat and operating margins below 9.5%. The outcome and probability are retained.
- Each representative forecast belongs to its intended outcome: O1 passes the flywheel test at P5; O3 first passes its two-period test at P4; O4 first passes at P3; O2 remains the residual; O5 is valued through the restructuring waterfall. No forecast passes another higher-priority outcome’s complete test.

## Rate, capitalization and timing

The Treasury table reports a 4.98% 10-year par yield on November 10, 2026. Damodaran reports a 4.41% implied ERP on November 1, 2026. Thus:

\[
r=0.0498+0.0441=0.0939
\]

No country premium, debt spread, beta, market quote or valuation result enters `r`. [S1][S2]

Debt is `$1,549 million` of short-term borrowings plus `$53 million` of finance-lease liabilities. Invested capital is:

\[
6{,}096\ \text{equity}+1{,}602\ \text{debt}-2{,}337\ \text{treasury assets}-390\ \text{equity investments}
=4{,}971
\]

Operating leases remain operating liabilities; finance leases are debt. [S3, balance sheet pp. 6 and Note 10 pp. 18–19]

Excess assets added once to equity value are:

- Cash, short-term investments and long-term deposits: `$2,337 million` [F].
- Less restricted deposits: `$21 million` [F].
- Less minimum operating liquidity: `$500 million` [J].
- Excess liquidity: `$1,816 million` [D/J].
- Equity investments: `$390 million` carrying amount, adjusted by replacing the `$244 million` Sunner carrying amount with its `$141 million` quoted value, giving `$287 million` [D].
- Total separately valued excess assets: **$2,103 million** [D/J].

Interest and investment income from those assets is excluded from forecast income. [S3, balance sheet and Note 3]

### Period 1 construction

P1 covers November 11, 2026 through November 10, 2027. The October 1–November 10 interval after the latest balance-sheet date is not counted as a future receipt. Because no November 10 balance sheet exists, September 30 operating capital and debt are carried unchanged to the valuation date; unreported intervening cash generation or spending is conservatively treated as absorbed by operations or capital returns and is neither added to excess assets nor forecast again.

The 51-day November 11–December 31 stub uses the latest-quarter annualized revenue rate:

\[
\$3{,}477\times4\times51/365=\$1{,}943.31
\]

The remaining 314 days use the outcome’s store, ownership, maturity and same-store-sales drivers.

| Line | O1 | O2 | O3 | O4 | Company guidance | Q3 annualized run rate | Management target/contract |
|---|---:|---:|---:|---:|---|---:|---|
| Revenue | 14,801.46 | 14,560.69 | 14,277.92 | 14,416.79 | None | 13,908 | 2027 SSS target 0%–2%; no consolidated-revenue target |
| Operating margin | 11.80% | 11.20% | 10.50% | 10.60% | None | 13.00% | At least 11.5% by FY2028, not a P1 target |
| Capex | 675.00 | 650.00 | 625.00 | 625.00 | FY2026: 600–700 | 584 | No full-P1 target |
| D&A | 532.85 | 538.75 | 542.56 | 533.42 | None | 484 | None |
| Tax rate | 28.00% | 28.00% | 29.00% | 29.00% | None | 28.20% adjusted | None |

Q3 facts and guidance come from the latest filing and earnings release. [S3, pp. 3, 25–26 and 30–33; S5, pp. 1–3]

Required deviation explanations:

- O1 capex is 3.85% above the `$650 million` guidance midpoint and 15.58% above the Q3 annualized rate. Its 2,650 P1 net additions require the high end of the filed capex range.
- O2 capex is 11.30% above the Q3 annualized rate but equals guidance midpoint.
- P1 D&A is 10.09%–12.10% above the Q3 annualized rate because every operating path begins with a materially larger company-store base than the latest quarter; the forecasts remain close to the historical 3.49%–4.25% brand ratios.
- O2–O4 operating margins are more than 10% below the seasonally strong 13.0% Q3 run rate. O2 reflects full-year mix normalization; O3 reflects weak cohorts and retrenchment; O4 reflects platform and rider-cost capture. FY2025 operating margin was 10.94%, and Q2 2026 was 11.1%, supporting the lower full-period anchor. [S3][S4][S5]
- All P1 revenue and tax assumptions are within 10% of their latest-quarter run rates.

## Assumption register

| ID | Definition and units | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| A1 | Equity hurdle | 9.39% throughout | All | 4.98% Treasury + 4.41% ERP [F/D]. No intermediate rounding. [S1][S2] |
| A2 | Diluted shares | 337.860181m, constant | All | 336.860181m cover-page shares on October 30 plus 1.0m incremental dilution proxy [D/J]. No buyback accretion. [S3, cover] |
| A3 | Opening store counts | 20,216.7 estimated November 10 | O1–O4 | September 30 actual 19,989 plus 41/92 of the additions needed to reach the >20,500 year-end target [D/J]. [S3][S5] |
| A4 | Mature equivalent annual company sales/store | KFC $0.876m; PH $0.648m; Other $0.168m | O1–O4 | Q3 company sales and operating-unit data, adjusted for partial-year maturation [D/J]. Cohort disclosure is absent, so this is a major uncertainty. [S3][S5] |
| A5 | New-unit first-year contribution | 35% of full-year mature equivalent for positive net additions; 50% for closures | O1–O4 | Openings are distributed through the year and management says Pizza Hut maturity takes about three years [J]. |
| A6 | Franchise fee | 5.5% of modeled franchise system sales | O1–O4 | Filing says approximately 6%; 5.5% is a conservative central estimate [J]. [S3, MD&A; S4, Business] |
| A7 | Transactions with franchisees | 25% of modeled franchise system sales | O1–O4 | Calibrated to 9M2026 revenue of $494m; associated procurement expense remains in operating margin [D/J]. [S3, p. 3] |
| A8 | Other revenue | $173.33m annualized, growing 3% | O1–O4 | 9M2026 consolidated other revenue of $130m [D/J]. [S3, p. 3] |
| A9 | Operating margins | Exact annual paths in schedules | Outcome-specific | Historical FY2021–25 operating margins were 6.57%–10.94%, excluding the 2021 gain; Q3 2026 was 13.0%. Outcome mechanisms determine the paths [F/J]. [S3][S4] |
| A10 | D&A/revenue | 3.0%–3.8% | O1–O4 | FY2021–25 consolidated history 3.80%–6.29%; 2025 brand ratios KFC 3.49%, PH 4.25% [F/D/J]. [S4, segment tables] |
| A11 | Capex/revenue | P1 $625m–$675m; later exact paths in schedules | O1–O4 | FY2021–25 5.31%–7.10%; current guidance $600m–$700m. Terminal ratios reflect slower unit growth [F/J]. [S4][S5] |
| A12 | Working-capital investment | O1 0.20% revenue; O2 0.15%; O3 –0.10% to 0.15%; O4 0.10%–0.15% | O1–O4 | TTM investment was $8m or 0.06%; FY2025 was $109m or 0.92%. Volatility warrants narrow normalized rates [D/J]. [S3][S4] |
| A13 | Tax | 28% O1/O2; 29% O3/O4 | O1–O4 | Q3 adjusted effective rate 28.2%; statutory and repatriation taxes cause uncertainty [F/J]. [S3, MD&A and reconciliation] |
| A14 | NCI | 0.60% of revenue | O1–O4 | 9M2026 NCI was $66m on $9,886m revenue [D/J]. [S3, p. 3] |
| A15 | Debt interest | 2.5% P1; 3.0% P2 onward | O1–O4 | Latest weighted short-term rate was 1.8%; bridge was approximately 1.9%, while replacement facilities reference HIBOR/LPR/SOFR. Permanent refinancing is unexecuted, so 3.0% is a judgment. [S3, Note 9 and Liquidity] |
| A16 | Financing share | 32.2269161% of net investment | O1–O4 | Required policy application of latest debt/invested capital. Available facilities do not establish a different outcome-specific sustainable share. [S3] |
| A17 | SBC | Remains an operating expense; no add-back | O1–O4 | FY2025 SBC was $42m and TTM $43m; historical ratio approximately 0.36%–0.58% [F/D]. |
| A18 | Other reinvestment | Zero after valuation date | O1–O4 | Pizza Hut IP acquisition closed before valuation. No required future acquisition is identified. Acquisitions and dividends are not separately forecast [F/J]. |
| A19 | Terminal growth | O1 3.0%; O2 2.5%; O3/O4 1.5% | Outcome-specific | Nominal long-run judgments; each lies within about two points of P10 revenue growth [J]. |
| A20 | FX | No independent translation gain or loss | O1–O4 | USD unit-sales paths combine local demand, price and translation. RMB/USD movement is an unresolved uncertainty [J]. |
| A21 | Liquidation haircuts | PP&E 40%, intangibles 50%, other assets 25%, goodwill and ROU assets zero, costs 5% of assets | O5 | No filed liquidation appraisal exists; all are explicit recovery judgments. |

# Outcome schedules

For revenue tables, “Franchise/other” is the reconciling sum of franchise fees, franchise transactions, other-brand company sales and other revenue. Unit sales are US$ millions per mature-equivalent company store.

For cash schedules:

\[
\text{Owner cash}=\text{NI attributable}+\text{D\&A}-\text{capex}-\Delta WC-\text{other reinvestment}+\text{net borrowing}
\]

## O1 — IP franchise flywheel, 33%

### Drivers and revenue

| P | End date | KFC stores | PH stores | Total | Net adds | KFC unit sales | PH unit sales | KFC sales | PH sales | Franchise/other | Revenue | System sales |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 16,176 | 5,648 | 22,867 | 2,650 | 0.885 | 0.654 | 10,766.95 | 2,835.03 | 1,199.48 | 14,801.46 | 16,834.60 |
| 2 | 2028-11-10 | 17,876 | 6,498 | 25,517 | 2,650 | 0.898 | 0.664 | 11,757.43 | 3,184.16 | 1,522.57 | 16,464.16 | 19,194.11 |
| 3 | 2029-11-10 | 19,476 | 7,298 | 28,017 | 2,500 | 0.912 | 0.678 | 12,722.83 | 3,541.12 | 1,864.89 | 18,128.84 | 21,599.37 |
| 4 | 2030-11-10 | 20,976 | 8,048 | 30,317 | 2,300 | 0.923 | 0.688 | 13,601.06 | 3,859.70 | 2,208.20 | 19,668.96 | 23,885.80 |
| 5 | 2031-11-10 | 22,276 | 8,698 | 32,317 | 2,000 | 0.933 | 0.696 | 14,364.47 | 4,140.14 | 2,535.77 | 21,040.38 | 25,974.11 |
| 6 | 2032-11-10 | 23,276 | 9,198 | 33,817 | 1,500 | 0.940 | 0.703 | 14,984.89 | 4,370.55 | 2,823.50 | 22,178.94 | 27,741.79 |
| 7 | 2033-11-10 | 24,076 | 9,598 | 35,017 | 1,200 | 0.946 | 0.709 | 15,470.57 | 4,553.78 | 3,049.09 | 23,073.44 | 29,129.23 |
| 8 | 2034-11-10 | 24,726 | 9,923 | 35,992 | 975 | 0.950 | 0.713 | 15,867.62 | 4,701.00 | 3,233.90 | 23,802.51 | 30,257.87 |
| 9 | 2035-11-10 | 25,226 | 10,173 | 36,742 | 750 | 0.954 | 0.716 | 16,187.65 | 4,820.81 | 3,384.64 | 24,393.10 | 31,169.76 |
| 10 | 2036-11-10 | 25,626 | 10,373 | 37,342 | 600 | 0.957 | 0.719 | 16,436.48 | 4,915.35 | 3,504.32 | 24,856.15 | 31,882.71 |

### Income and owner cash

| P | Revenue | Rest. margin | OP margin | OP | Interest | Pretax | Tax | NCI | NI common | D&A | Capex | ΔWC | Other | Net borrowing | Owner cash | Pre-fin. margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 14,801.46 | 17.69% | 11.80% | 1,746.57 | 40.05 | 1,706.52 | 477.83 | 88.81 | 1,139.89 | 532.85 | 675.00 | 29.60 | 0 | 55.35 | 1,023.49 | 6.54% |
| 2 | 16,464.16 | 17.94% | 12.10% | 1,992.16 | 49.72 | 1,942.44 | 543.88 | 98.78 | 1,299.77 | 576.25 | 740.89 | 32.93 | 0 | 63.67 | 1,165.87 | 6.69% |
| 3 | 18,128.84 | 18.20% | 12.50% | 2,266.10 | 51.63 | 2,214.47 | 620.05 | 108.77 | 1,485.65 | 616.38 | 797.67 | 36.26 | 0 | 70.11 | 1,338.21 | 6.99% |
| 4 | 19,668.96 | 18.31% | 12.60% | 2,478.29 | 53.73 | 2,424.56 | 678.88 | 118.01 | 1,627.67 | 649.08 | 845.77 | 39.34 | 0 | 76.06 | 1,467.70 | 7.08% |
| 5 | 21,040.38 | 18.41% | 12.70% | 2,672.13 | 56.02 | 2,616.11 | 732.51 | 126.24 | 1,757.36 | 673.29 | 883.70 | 42.08 | 0 | 81.37 | 1,586.24 | 7.15% |
| 6 | 22,178.94 | 18.40% | 12.80% | 2,838.90 | 58.46 | 2,780.45 | 778.53 | 133.07 | 1,868.85 | 698.64 | 909.34 | 44.36 | 0 | 82.20 | 1,695.99 | 7.28% |
| 7 | 23,073.44 | 18.30% | 12.80% | 2,953.40 | 60.92 | 2,892.48 | 809.89 | 138.44 | 1,944.14 | 715.28 | 922.94 | 46.15 | 0 | 81.79 | 1,772.13 | 7.33% |
| 8 | 23,802.51 | 18.20% | 12.70% | 3,022.92 | 63.38 | 2,959.54 | 828.67 | 142.82 | 1,988.06 | 725.98 | 928.30 | 47.61 | 0 | 80.54 | 1,818.67 | 7.30% |
| 9 | 24,393.10 | 18.10% | 12.60% | 3,073.53 | 65.79 | 3,007.74 | 842.17 | 146.36 | 2,019.21 | 731.79 | 926.94 | 48.79 | 0 | 78.61 | 1,853.89 | 7.28% |
| 10 | 24,856.15 | 18.00% | 12.50% | 3,107.02 | 68.15 | 3,038.87 | 850.88 | 149.14 | 2,038.85 | 745.68 | 944.53 | 49.71 | 0 | 80.10 | 1,870.39 | 7.20% |

P1 bridge: `1,139.89 + 532.85 − 675.00 − 29.60 − 0 + 55.35 = 1,023.49`.

### Operating balance sheet and PV

| P | Fixed/other capital | Working capital | Invested capital | Opening debt | Ending debt | Debt/IC | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,975.15 | (832.40) | 5,142.75 | 1,602.00 | 1,657.35 | 32.23% | 1.094 | 935.63 |
| 2 | 6,139.79 | (799.47) | 5,340.32 | 1,657.35 | 1,721.02 | 32.23% | 1.197 | 974.31 |
| 3 | 6,321.08 | (763.21) | 5,557.87 | 1,721.02 | 1,791.13 | 32.23% | 1.309 | 1,022.33 |
| 4 | 6,517.77 | (723.87) | 5,793.89 | 1,791.13 | 1,867.19 | 32.23% | 1.432 | 1,025.01 |
| 5 | 6,728.17 | (681.79) | 6,046.38 | 1,867.19 | 1,948.56 | 32.23% | 1.566 | 1,012.70 |
| 6 | 6,938.87 | (637.43) | 6,301.44 | 1,948.56 | 2,030.76 | 32.23% | 1.713 | 989.82 |
| 7 | 7,146.53 | (591.29) | 6,555.24 | 2,030.76 | 2,112.55 | 32.23% | 1.874 | 945.48 |
| 8 | 7,348.85 | (543.68) | 6,805.17 | 2,112.55 | 2,193.10 | 32.23% | 2.050 | 887.02 |
| 9 | 7,544.00 | (494.90) | 7,049.10 | 2,193.10 | 2,271.71 | 32.23% | 2.243 | 826.58 |
| 10 | 7,742.85 | (445.18) | 7,297.66 | 2,271.71 | 2,351.81 | 32.23% | 2.453 | 762.35 |

### Partition tests

Abbreviations: `D/C` = delivery percentage/channel-cause flag; `RM/OCM` = restaurant/pre-financing owner-cash margins; `U/Cl` = unit growth/closure-impairment percentage; `Pay/SSS/CR` = payback years/two-period SSS/capital-retrenchment flag; `Sys/F/PH` = system-sales CAGR/cumulative franchise-addition percentage/PH margin. `Pl`, `Rt` and `Fw` are complete platform, retrenchment and flywheel pass flags.

| P | Default | D/C | RM/OCM | Pl | Stores/DD | U/Cl | Pay/SSS/CR | OP margin | Rt | Sys/F/PH | Fw |
|---:|---:|---|---|---:|---|---|---|---:|---:|---|---:|
| 1 | 0 | 55/0 | 17.69/6.54 | 0 | 22,867/0.00 | 13.11/0.20 | 3.0/1.00/0 | 11.80 | 0 | 8.12/45.00/16.00 | 0 |
| 2 | 0 | 56/0 | 17.94/6.69 | 0 | 25,517/0.00 | 11.59/0.20 | 2.9/1.25/0 | 12.10 | 0 | 11.03/46.00/16.50 | 0 |
| 3 | 0 | 57/0 | 18.20/6.99 | 0 | 28,017/0.00 | 9.80/0.20 | 2.8/1.63/0 | 12.50 | 0 | 11.53/47.28/17.00 | 0 |
| 4 | 0 | 58/0 | 18.31/7.08 | 0 | 30,317/0.00 | 8.21/0.20 | 2.8/1.58/0 | 12.60 | 0 | 11.29/48.36/17.20 | 0 |
| 5 | 0 | 59/0 | 18.41/7.15 | 0 | 32,317/0.00 | 6.60/0.20 | 2.8/1.25/0 | 12.70 | 0 | 10.78/49.45/17.30 | **1** |
| 6 | 0 | 60/0 | 18.40/7.28 | 0 | 33,817/0.00 | 4.64/0.20 | 2.8/1.00/0 | 12.80 | 0 | 10.11/50.07/17.30 | 0 |
| 7 | 0 | 60/0 | 18.30/7.33 | 0 | 35,017/0.00 | 3.55/0.20 | 2.8/0.80/0 | 12.80 | 0 | 9.36/50.47/17.20 | 0 |
| 8 | 0 | 60/0 | 18.20/7.30 | 0 | 35,992/0.00 | 2.78/0.20 | 2.8/0.63/0 | 12.70 | 0 | 8.66/50.75/17.10 | 0 |
| 9 | 0 | 60/0 | 18.10/7.28 | 0 | 36,742/0.00 | 2.08/0.20 | 2.8/0.50/0 | 12.60 | 0 | 8.02/50.94/17.00 | 0 |
| 10 | 0 | 60/0 | 18.00/7.20 | 0 | 37,342/0.00 | 1.63/0.20 | 2.8/0.40/0 | 12.50 | 0 | 7.43/51.08/16.90 | 0 |

O1 passes every joint flywheel condition at P5; P3–P5 average pre-financing owner-cash margin is 7.07%.

### Terminal and valuation

| Terminal item | Amount |
|---|---:|
| Growth `g` | 3.00% |
| Revenue | 25,601.84 |
| Operating margin | 12.50% |
| D&A | 768.06 |
| Capex | 972.87 |
| Working-capital investment | 51.20 |
| Net reinvestment | 256.02 |
| Net borrowing | 82.51 |
| Owner cash | 1,926.24 |
| Terminal invested capital | 7,553.68 |
| Reinvestment rate | 11.11% of NOPAT |
| `g/reinvestment rate` | 27.00% |
| Incremental balance-sheet return | 26.21% |
| Terminal value | 30,144.66 |
| PV terminal value | 12,286.67 |

The 27.0% return above `r` rests on the structural KFC territorial licence through 2066, owned Pizza Hut IP and procurement/logistics cost advantage. Rolling ten-year franchise contracts do not independently support terminal excess returns.

Valuation:

- Explicit-period PV: `$9,381.24`.
- Terminal PV: `$12,286.67`.
- Excess assets: `$2,103.00`.
- Equity value: `$23,770.91`.
- **Per share: $70.36**.
- Net borrowing set to zero: **$67.85**.
- P5 growth, margin, D&A, capex and WC ratios held through P10: **$78.29**.
- Rate sensitivity: **$82.65 at 8.39%; $70.36 at 9.39%; $61.40 at 10.39%**.

## O2 — Durable core, 41%

### Drivers and revenue

| P | End date | KFC stores | PH stores | Total | Net adds | KFC unit | PH unit | KFC sales | PH sales | Franchise/other | Revenue | System sales |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 15,876 | 5,448 | 22,317 | 2,100 | 0.876 | 0.648 | 10,609.76 | 2,782.01 | 1,168.92 | 14,560.69 | 16,528.46 |
| 2 | 2028-11-10 | 17,126 | 6,048 | 24,217 | 1,900 | 0.880 | 0.653 | 11,311.43 | 3,027.11 | 1,406.19 | 15,744.73 | 18,224.76 |
| 3 | 2029-11-10 | 18,226 | 6,598 | 25,917 | 1,700 | 0.885 | 0.658 | 11,936.73 | 3,256.96 | 1,627.80 | 16,821.49 | 19,777.74 |
| 4 | 2030-11-10 | 19,176 | 7,098 | 27,417 | 1,500 | 0.887 | 0.662 | 12,462.27 | 3,462.10 | 1,829.28 | 17,753.65 | 21,139.81 |
| 5 | 2031-11-10 | 19,976 | 7,548 | 28,717 | 1,300 | 0.889 | 0.664 | 12,897.21 | 3,640.54 | 2,010.67 | 18,548.42 | 22,318.36 |
| 6 | 2032-11-10 | 20,576 | 7,898 | 29,717 | 1,000 | 0.891 | 0.666 | 13,248.21 | 3,789.72 | 2,167.60 | 19,205.54 | 23,303.29 |
| 7 | 2033-11-10 | 21,056 | 8,178 | 30,517 | 800 | 0.893 | 0.668 | 13,523.79 | 3,909.87 | 2,292.46 | 19,726.12 | 24,078.65 |
| 8 | 2034-11-10 | 21,446 | 8,408 | 31,167 | 650 | 0.895 | 0.670 | 13,751.44 | 4,009.58 | 2,395.54 | 20,156.57 | 24,715.57 |
| 9 | 2035-11-10 | 21,746 | 8,588 | 31,667 | 500 | 0.896 | 0.672 | 13,939.62 | 4,093.05 | 2,480.71 | 20,513.37 | 25,239.30 |
| 10 | 2036-11-10 | 21,986 | 8,728 | 32,067 | 400 | 0.898 | 0.674 | 14,092.79 | 4,161.30 | 2,550.01 | 20,804.10 | 25,661.44 |

### Income and owner cash

| P | Revenue | Rest. margin | OP margin | OP | Interest | Pretax | Tax | NCI | NI common | D&A | Capex | ΔWC | Other | Net borrowing | Owner cash | Pre-fin. margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 14,560.69 | 17.28% | 11.20% | 1,630.80 | 40.05 | 1,590.75 | 445.41 | 87.36 | 1,057.97 | 538.75 | 650.00 | 21.84 | 0 | 42.89 | 967.77 | 6.35% |
| 2 | 15,744.73 | 17.41% | 11.30% | 1,779.15 | 49.35 | 1,729.81 | 484.35 | 94.47 | 1,150.99 | 566.81 | 708.51 | 23.62 | 0 | 53.28 | 1,038.95 | 6.26% |
| 3 | 16,821.49 | 17.45% | 11.30% | 1,900.83 | 50.95 | 1,849.88 | 517.97 | 100.93 | 1,230.99 | 588.75 | 740.15 | 25.23 | 0 | 56.92 | 1,111.28 | 6.27% |
| 4 | 17,753.65 | 17.36% | 11.20% | 1,988.41 | 52.65 | 1,935.76 | 542.01 | 106.52 | 1,287.22 | 603.62 | 763.41 | 26.63 | 0 | 60.08 | 1,160.88 | 6.20% |
| 5 | 18,548.42 | 17.23% | 11.10% | 2,058.87 | 54.45 | 2,004.42 | 561.24 | 111.29 | 1,331.89 | 621.37 | 779.03 | 27.82 | 0 | 59.78 | 1,206.18 | 6.18% |
| 6 | 19,205.54 | 17.13% | 11.00% | 2,112.61 | 56.25 | 2,056.36 | 575.78 | 115.23 | 1,365.35 | 633.78 | 787.43 | 28.81 | 0 | 58.80 | 1,241.69 | 6.16% |
| 7 | 19,726.12 | 17.02% | 10.90% | 2,150.15 | 58.01 | 2,092.13 | 585.80 | 118.36 | 1,387.98 | 645.04 | 798.91 | 29.59 | 0 | 59.12 | 1,263.65 | 6.11% |
| 8 | 20,156.57 | 16.92% | 10.80% | 2,176.91 | 59.79 | 2,117.12 | 592.79 | 120.94 | 1,403.39 | 655.09 | 806.26 | 30.23 | 0 | 58.46 | 1,280.44 | 6.06% |
| 9 | 20,513.37 | 16.82% | 10.80% | 2,215.44 | 61.54 | 2,153.90 | 603.09 | 123.08 | 1,427.73 | 656.43 | 820.53 | 30.77 | 0 | 62.80 | 1,295.66 | 6.01% |
| 10 | 20,804.10 | 16.71% | 10.70% | 2,226.04 | 63.42 | 2,162.61 | 605.53 | 124.82 | 1,432.26 | 665.73 | 832.16 | 31.21 | 0 | 63.69 | 1,298.31 | 5.93% |

P1 bridge: `1,057.97 + 538.75 − 650.00 − 21.84 − 0 + 42.89 = 967.77`.

### Operating balance sheet and PV

| P | Fixed/other | Working capital | Invested capital | Opening debt | Ending debt | Debt/IC | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,944.25 | (840.16) | 5,104.10 | 1,602.00 | 1,644.89 | 32.23% | 1.094 | 884.70 |
| 2 | 6,085.96 | (816.54) | 5,269.42 | 1,644.89 | 1,698.17 | 32.23% | 1.197 | 868.24 |
| 3 | 6,237.35 | (791.31) | 5,446.04 | 1,698.17 | 1,755.09 | 32.23% | 1.309 | 848.97 |
| 4 | 6,397.13 | (764.68) | 5,632.45 | 1,755.09 | 1,815.17 | 32.23% | 1.432 | 810.73 |
| 5 | 6,554.79 | (736.86) | 5,817.94 | 1,815.17 | 1,874.94 | 32.23% | 1.566 | 770.06 |
| 6 | 6,708.44 | (708.05) | 6,000.39 | 1,874.94 | 1,933.74 | 32.23% | 1.713 | 724.68 |
| 7 | 6,862.30 | (678.46) | 6,183.84 | 1,933.74 | 1,992.86 | 32.23% | 1.874 | 674.19 |
| 8 | 7,013.48 | (648.22) | 6,365.25 | 1,992.86 | 2,051.32 | 32.23% | 2.050 | 624.51 |
| 9 | 7,177.58 | (617.45) | 6,560.13 | 2,051.32 | 2,114.13 | 32.23% | 2.243 | 577.69 |
| 10 | 7,344.02 | (586.25) | 6,757.77 | 2,114.13 | 2,177.82 | 32.23% | 2.453 | 529.18 |

### Partition tests

| P | Default | D/C | RM/OCM | Pl | Stores/DD | U/Cl | Pay/SSS/CR | OP | Rt | Sys/F/PH | Fw |
|---:|---:|---|---|---:|---|---|---|---:|---:|---|---:|
| 1 | 0 | 55/0 | 17.28/6.35 | 0 | 22,317/0.00 | 10.39/0.25 | 3.1/0.00/0 | 11.20 | 0 | 6.16/45.00/15.50 | 0 |
| 2 | 0 | 56/0 | 17.41/6.26 | 0 | 24,217/0.00 | 8.51/0.25 | 3.1/0.30/0 | 11.30 | 0 | 8.19/45.48/15.80 | 0 |
| 3 | 0 | 57/0 | 17.45/6.27 | 0 | 25,917/0.00 | 7.02/0.25 | 3.1/0.63/0 | 11.30 | 0 | 8.30/45.93/16.00 | 0 |
| 4 | 0 | 58/0 | 17.36/6.20 | 0 | 27,417/0.00 | 5.79/0.25 | 3.2/0.55/0 | 11.20 | 0 | 7.95/46.36/16.00 | 0 |
| 5 | 0 | 59/0 | 17.23/6.18 | 0 | 28,717/0.00 | 4.74/0.25 | 3.2/0.38/0 | 11.10 | 0 | 7.47/46.92/15.80 | 0 |
| 6 | 0 | 60/0 | 17.13/6.16 | 0 | 29,717/0.00 | 3.48/0.25 | 3.2/0.28/0 | 11.00 | 0 | 6.95/47.24/15.70 | 0 |
| 7 | 0 | 60/0 | 17.02/6.11 | 0 | 30,517/0.00 | 2.69/0.25 | 3.2/0.25/0 | 10.90 | 0 | 6.43/47.46/15.60 | 0 |
| 8 | 0 | 60/0 | 16.92/6.06 | 0 | 31,167/0.00 | 2.13/0.25 | 3.2/0.25/0 | 10.80 | 0 | 5.95/47.61/15.50 | 0 |
| 9 | 0 | 60/0 | 16.82/6.01 | 0 | 31,667/0.00 | 1.60/0.25 | 3.2/0.25/0 | 10.80 | 0 | 5.51/47.71/15.40 | 0 |
| 10 | 0 | 60/0 | 16.71/5.93 | 0 | 32,067/0.00 | 1.26/0.25 | 3.2/0.25/0 | 10.70 | 0 | 5.12/47.79/15.30 | 0 |

O2 fails O1’s store-count and margin tests at P5, and no higher-priority test passes. It is assigned through the residual rule at P10.

### Terminal and valuation

| Terminal item | Amount |
|---|---:|
| Growth | 2.50% |
| Revenue | 21,324.20 |
| Operating margin | 10.70% |
| D&A | 682.37 |
| Capex | 852.97 |
| Working-capital investment | 31.99 |
| Net reinvestment | 202.58 |
| Net borrowing | 65.29 |
| Owner cash | 1,330.54 |
| Terminal invested capital | 6,960.35 |
| Reinvestment rate | 12.33% |
| Implied RONIC | 20.27% |
| Balance-sheet RONIC | 19.78% |
| Terminal value / PV | 19,311.11 / 7,871.02 |

The return above `r` rests on the surviving structural KFC licence, Pizza Hut IP and logistics cost advantage.

- Explicit PV: `$7,312.95`.
- Equity value including excess assets: `$17,286.97`.
- **Per share: $51.17**.
- No net borrowing: **$49.27**.
- P5 ratios held through P10: **$55.55**.
- Rate sensitivity: **$58.77 / $51.17 / $45.48** at 8.39% / 9.39% / 10.39%.

## O3 — Store retrenchment, 15%

### Drivers and revenue

| P | End date | KFC stores | PH stores | Total | Net adds | KFC unit | PH unit | KFC sales | PH sales | Franchise/other | Revenue | System sales |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 15,426 | 5,198 | 21,617 | 1,400 | 0.867 | 0.638 | 10,437.19 | 2,712.24 | 1,128.49 | 14,277.92 | 16,154.45 |
| 2 | 2028-11-10 | 15,826 | 5,378 | 22,217 | 600 | 0.854 | 0.626 | 10,655.94 | 2,775.18 | 1,232.28 | 14,663.40 | 16,751.97 |
| 3 | 2029-11-10 | 15,476 | 5,253 | 21,717 | (500) | 0.837 | 0.610 | 10,481.16 | 2,724.32 | 1,230.57 | 14,436.05 | 16,504.95 |
| 4 | 2030-11-10 | 14,626 | 4,953 | 20,517 | (1,200) | 0.820 | 0.598 | 9,958.76 | 2,589.15 | 1,142.17 | 13,690.07 | 15,549.70 |
| 5 | 2031-11-10 | 14,066 | 4,753 | 19,717 | (800) | 0.812 | 0.592 | 9,486.98 | 2,467.10 | 1,056.33 | 13,010.41 | 14,666.67 |
| 6 | 2032-11-10 | 13,856 | 4,678 | 19,417 | (300) | 0.812 | 0.592 | 9,283.73 | 2,414.22 | 1,017.05 | 12,715.00 | 14,268.33 |
| 7 | 2033-11-10 | 13,856 | 4,678 | 19,417 | 0 | 0.816 | 0.595 | 9,274.44 | 2,411.80 | 1,014.75 | 12,700.99 | 14,230.21 |
| 8 | 2034-11-10 | 13,926 | 4,708 | 19,517 | 100 | 0.820 | 0.598 | 9,331.86 | 2,427.31 | 1,028.64 | 12,787.81 | 14,327.46 |
| 9 | 2035-11-10 | 14,066 | 4,768 | 19,717 | 200 | 0.824 | 0.601 | 9,421.37 | 2,452.82 | 1,053.17 | 12,927.36 | 14,501.06 |
| 10 | 2036-11-10 | 14,276 | 4,858 | 20,017 | 300 | 0.829 | 0.604 | 9,543.44 | 2,488.49 | 1,088.50 | 13,120.44 | 14,752.14 |

### Income and owner cash

| P | Revenue | Rest. margin | OP margin | OP | Interest | Pretax | Tax | NCI | NI common | D&A | Capex | ΔWC | Other | Net borrowing | Owner cash | Pre-fin. margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 14,277.92 | 16.44% | 10.50% | 1,499.18 | 40.05 | 1,459.13 | 423.15 | 85.67 | 950.32 | 542.56 | 625.00 | 14.28 | 0 | 31.17 | 884.77 | 5.98% |
| 2 | 14,663.40 | 15.44% | 9.70% | 1,422.35 | 49.00 | 1,373.35 | 398.27 | 87.98 | 887.10 | 557.21 | 557.21 | 14.66 | 0 | 4.73 | 877.16 | 5.95% |
| 3 | 14,436.05 | 13.95% | 8.80% | 1,270.37 | 49.14 | 1,221.24 | 366.37 | 86.62 | 768.25 | 534.13 | 433.08 | 0 | 0 | (32.57) | 836.73 | 6.02% |
| 4 | 13,690.07 | 12.96% | 8.20% | 1,122.59 | 48.16 | 1,074.43 | 322.33 | 82.14 | 669.96 | 492.84 | 342.25 | (13.69) | 0 | (52.94) | 781.30 | 6.09% |
| 5 | 13,010.41 | 13.46% | 8.70% | 1,131.91 | 46.57 | 1,085.33 | 325.60 | 78.06 | 681.67 | 455.36 | 325.26 | (13.01) | 0 | (46.12) | 778.66 | 6.34% |
| 6 | 12,715.00 | 14.45% | 9.20% | 1,169.78 | 45.19 | 1,124.59 | 331.75 | 76.29 | 716.55 | 432.31 | 356.02 | 0 | 0 | (24.59) | 768.25 | 6.24% |
| 7 | 12,700.99 | 15.23% | 9.50% | 1,206.59 | 44.45 | 1,162.14 | 337.02 | 76.21 | 748.92 | 425.48 | 406.43 | 12.70 | 0 | (2.05) | 753.22 | 5.95% |
| 8 | 12,787.81 | 15.75% | 9.70% | 1,240.42 | 44.39 | 1,196.03 | 346.85 | 76.73 | 772.45 | 422.00 | 460.36 | 19.18 | 0 | 18.55 | 733.45 | 5.59% |
| 9 | 12,927.36 | 15.95% | 9.80% | 1,266.88 | 44.95 | 1,221.94 | 354.36 | 77.56 | 790.01 | 426.60 | 504.17 | 19.39 | 0 | 31.25 | 724.30 | 5.36% |
| 10 | 13,120.44 | 16.07% | 9.80% | 1,285.80 | 45.88 | 1,239.92 | 359.58 | 78.72 | 801.62 | 432.97 | 524.82 | 19.68 | 0 | 35.94 | 726.04 | 5.26% |

P1 bridge: `950.32 + 542.56 − 625.00 − 14.28 − 0 + 31.17 = 884.77`.

### Operating balance sheet and PV

| P | Fixed/other | Working capital | Invested capital | Opening debt | Ending debt | Debt/IC | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,915.44 | (847.72) | 5,067.72 | 1,602.00 | 1,633.17 | 32.23% | 1.094 | 808.82 |
| 2 | 5,915.44 | (833.06) | 5,082.38 | 1,633.17 | 1,637.89 | 32.23% | 1.197 | 733.04 |
| 3 | 5,814.39 | (833.06) | 4,981.33 | 1,637.89 | 1,605.33 | 32.23% | 1.309 | 639.23 |
| 4 | 5,663.80 | (846.75) | 4,817.05 | 1,605.33 | 1,552.39 | 32.23% | 1.432 | 545.64 |
| 5 | 5,533.69 | (859.76) | 4,673.93 | 1,552.39 | 1,506.26 | 32.23% | 1.566 | 497.12 |
| 6 | 5,457.40 | (859.76) | 4,597.64 | 1,506.26 | 1,481.68 | 32.23% | 1.713 | 448.37 |
| 7 | 5,438.35 | (847.06) | 4,591.29 | 1,481.68 | 1,479.63 | 32.23% | 1.874 | 401.86 |
| 8 | 5,476.71 | (827.88) | 4,648.84 | 1,479.63 | 1,498.18 | 32.23% | 2.050 | 357.73 |
| 9 | 5,554.28 | (808.49) | 4,745.79 | 1,498.18 | 1,529.42 | 32.23% | 2.243 | 322.94 |
| 10 | 5,646.12 | (788.80) | 4,857.32 | 1,529.42 | 1,565.36 | 32.23% | 2.453 | 295.93 |

### Partition tests

| P | Default | D/C | RM/OCM | Pl | Stores/DD | U/Cl | Pay/SSS/CR | OP | Rt pair | Sys/F/PH | Fw |
|---:|---:|---|---|---:|---|---|---|---:|---:|---|---:|
| 1 | 0 | 54/0 | 16.44/5.98 | 0 | 21,617/0.00 | 6.92/0.40 | 3.0/(1.25)/0 | 10.50 | 0 | 3.75/42.00/14.50 | 0 |
| 2 | 0 | 55/0 | 15.44/5.95 | 0 | 22,217/0.00 | 2.78/0.50 | 3.5/(1.50)/0 | 9.70 | 0 | 3.73/42.00/13.50 | 0 |
| 3 | 0 | 55/0 | 13.95/6.02 | 0 | 21,717/2.25 | (2.25)/0.70 | 4.5/(2.00)/1 | 8.80 | 0 | 1.96/42.67/12.00 | 0 |
| 4 | 0 | 54/0 | 12.96/6.09 | 0 | 20,517/7.65 | (5.53)/0.80 | 5.0/(2.13)/1 | 8.20 | **1** | (0.03)/73.33/11.00 | 0 |
| 5 | 0 | 53/0 | 13.46/6.34 | 0 | 19,717/11.25 | (3.90)/0.70 | 5.0/(1.50)/1 | 8.70 | 1 | (1.19)/12.00/11.50 | 0 |
| 6 | 0 | 53/0 | 14.45/6.24 | 0 | 19,417/12.60 | (1.52)/0.60 | 4.5/(0.50)/1 | 9.20 | 1 | (1.44)/20.63/12.50 | 0 |
| 7 | 0 | 53/0 | 15.23/5.95 | 0 | 19,417/12.60 | 0.00/0.50 | 4.0/0.25/1 | 9.50 | 1 | (1.28)/20.63/13.20 | 0 |
| 8 | 0 | 53/0 | 15.75/5.59 | 0 | 19,517/12.15 | 0.52/0.40 | 3.8/0.50/0 | 9.70 | 0 | (1.03)/17.14/13.80 | 0 |
| 9 | 0 | 53/0 | 15.95/5.36 | 0 | 19,717/11.25 | 1.02/0.40 | 3.7/0.50/0 | 9.80 | 0 | (0.79)/6.00/14.00 | 0 |
| 10 | 0 | 53/0 | 16.07/5.26 | 0 | 20,017/9.90 | 1.52/0.40 | 3.6/0.50/0 | 9.80 | 0 | (0.54)/(52.50)/14.20 | 0 |

The cumulative-franchise percentage becomes economically meaningless after cumulative net closures approach or cross zero; it is shown because it is a partition variable, but it is only operative in O1’s P1–P5 success test. O3 first qualifies at P4 through consecutive P3–P4 weak-return/network-retreat observations. Later recovery does not erase the historical assignment.

### Terminal and valuation

| Terminal item | Amount |
|---|---:|
| Growth | 1.50% |
| Revenue | 13,317.24 |
| Operating margin | 9.80% |
| D&A | 439.47 |
| Capex | 532.69 |
| Working-capital investment | 19.98 |
| Net reinvestment | 113.20 |
| Net borrowing | 36.48 |
| Owner cash | 736.65 |
| Terminal invested capital | 4,970.51 |
| Reinvestment rate | 12.22% |
| Implied RONIC | 12.28% |
| Balance-sheet RONIC | 12.10% |
| Terminal value / PV | 9,336.52 / 3,805.47 |

The modest excess return above `r` assumes the protected KFC rights, owned Pizza Hut IP and logistics system survive the retrenchment.

- Explicit PV: `$5,050.67`.
- Equity value: `$10,959.14`.
- **Per share: $32.44**.
- No net borrowing: **$31.96**.
- P5 ratios held through P10: **$30.01**.
- Rate sensitivity: **$35.96 / $32.44 / $29.70**.

## O4 — Platform squeeze, 9%

### Drivers and revenue

| P | End date | KFC stores | PH stores | Total | Net adds | KFC unit | PH unit | KFC sales | PH sales | Franchise/other | Revenue | System sales |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-10 | 15,676 | 5,348 | 22,017 | 1,800 | 0.872 | 0.642 | 10,523.16 | 2,741.84 | 1,151.79 | 14,416.79 | 16,346.07 |
| 2 | 2028-11-10 | 16,676 | 5,798 | 23,517 | 1,500 | 0.872 | 0.638 | 11,064.87 | 2,908.93 | 1,342.05 | 15,315.85 | 17,651.23 |
| 3 | 2029-11-10 | 17,476 | 6,148 | 24,717 | 1,200 | 0.867 | 0.632 | 11,453.15 | 3,024.08 | 1,493.23 | 15,970.46 | 18,622.48 |
| 4 | 2030-11-10 | 18,126 | 6,448 | 25,717 | 1,000 | 0.863 | 0.626 | 11,750.65 | 3,108.25 | 1,614.04 | 16,472.94 | 19,371.95 |
| 5 | 2031-11-10 | 18,626 | 6,698 | 26,517 | 800 | 0.863 | 0.622 | 12,034.23 | 3,189.43 | 1,719.23 | 16,942.88 | 20,052.07 |
| 6 | 2032-11-10 | 19,006 | 6,878 | 27,117 | 600 | 0.863 | 0.622 | 12,251.60 | 3,266.63 | 1,804.03 | 17,322.26 | 20,595.32 |
| 7 | 2033-11-10 | 19,306 | 7,028 | 27,617 | 500 | 0.865 | 0.624 | 12,443.50 | 3,331.31 | 1,874.65 | 17,649.46 | 21,053.76 |
| 8 | 2034-11-10 | 19,546 | 7,148 | 28,017 | 400 | 0.866 | 0.625 | 12,601.33 | 3,385.92 | 1,934.79 | 17,922.05 | 21,432.46 |
| 9 | 2035-11-10 | 19,726 | 7,238 | 28,317 | 300 | 0.868 | 0.626 | 12,731.10 | 3,430.41 | 1,984.47 | 18,145.98 | 21,740.06 |
| 10 | 2036-11-10 | 19,876 | 7,313 | 28,567 | 250 | 0.870 | 0.627 | 12,837.66 | 3,466.52 | 2,025.53 | 18,329.70 | 21,988.85 |

### Income and owner cash

| P | Revenue | Rest. margin | OP margin | OP | Interest | Pretax | Tax | NCI | NI common | D&A | Capex | ΔWC | Other | Net borrowing | Owner cash | Pre-fin. margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 14,416.79 | 15.94% | 10.60% | 1,528.18 | 40.05 | 1,488.13 | 431.56 | 86.50 | 970.07 | 533.42 | 625.00 | 14.42 | 0 | 34.16 | 898.23 | 5.99% |
| 2 | 15,315.85 | 14.44% | 9.80% | 1,500.95 | 49.08 | 1,451.87 | 421.04 | 91.90 | 938.93 | 551.37 | 673.90 | 15.32 | 0 | 44.42 | 845.51 | 5.23% |
| 3 | 15,970.46 | 13.90% | 9.20% | 1,469.28 | 50.42 | 1,418.86 | 411.47 | 95.82 | 911.57 | 558.97 | 670.76 | 15.97 | 0 | 41.17 | 824.98 | 4.91% |
| 4 | 16,472.94 | 13.68% | 8.90% | 1,466.09 | 51.65 | 1,414.44 | 410.19 | 98.84 | 905.41 | 560.08 | 658.92 | 16.47 | 0 | 37.16 | 827.26 | 4.80% |
| 5 | 16,942.88 | 13.58% | 8.80% | 1,490.97 | 52.77 | 1,438.21 | 417.08 | 101.66 | 919.47 | 559.12 | 660.77 | 25.41 | 0 | 40.95 | 833.35 | 4.68% |
| 6 | 17,322.26 | 13.57% | 8.90% | 1,541.68 | 54.00 | 1,487.68 | 431.43 | 103.93 | 952.32 | 562.97 | 658.25 | 25.98 | 0 | 39.08 | 870.14 | 4.80% |
| 7 | 17,649.46 | 13.67% | 9.00% | 1,588.45 | 55.17 | 1,533.28 | 444.65 | 105.90 | 982.73 | 564.78 | 670.68 | 26.47 | 0 | 42.66 | 893.02 | 4.82% |
| 8 | 17,922.05 | 13.76% | 9.10% | 1,630.91 | 56.45 | 1,574.46 | 456.59 | 107.53 | 1,010.33 | 573.51 | 681.04 | 26.88 | 0 | 43.32 | 919.24 | 4.89% |
| 9 | 18,145.98 | 13.86% | 9.20% | 1,669.43 | 57.75 | 1,611.68 | 467.39 | 108.88 | 1,035.42 | 580.67 | 689.55 | 27.22 | 0 | 43.86 | 943.18 | 4.96% |
| 10 | 18,329.70 | 13.86% | 9.20% | 1,686.33 | 59.06 | 1,627.27 | 471.91 | 109.98 | 1,045.38 | 586.55 | 696.53 | 27.49 | 0 | 44.30 | 952.21 | 4.95% |

P1 bridge: `970.07 + 533.42 − 625.00 − 14.42 − 0 + 34.16 = 898.23`.

### Operating balance sheet and PV

| P | Fixed/other | Working capital | Invested capital | Opening debt | Ending debt | Debt/IC | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,924.58 | (847.58) | 5,077.00 | 1,602.00 | 1,636.16 | 32.23% | 1.094 | 821.13 |
| 2 | 6,047.11 | (832.27) | 5,214.84 | 1,636.16 | 1,680.58 | 32.23% | 1.197 | 706.58 |
| 3 | 6,158.90 | (816.30) | 5,342.60 | 1,680.58 | 1,721.76 | 32.23% | 1.309 | 630.25 |
| 4 | 6,257.74 | (799.82) | 5,457.91 | 1,721.76 | 1,758.92 | 32.23% | 1.432 | 577.74 |
| 5 | 6,359.39 | (774.41) | 5,584.98 | 1,758.92 | 1,799.87 | 32.23% | 1.566 | 532.03 |
| 6 | 6,454.67 | (748.43) | 5,706.24 | 1,799.87 | 1,838.95 | 32.23% | 1.713 | 507.84 |
| 7 | 6,560.56 | (721.95) | 5,838.61 | 1,838.95 | 1,881.60 | 32.23% | 1.874 | 476.45 |
| 8 | 6,668.10 | (695.07) | 5,973.03 | 1,881.60 | 1,924.92 | 32.23% | 2.050 | 448.34 |
| 9 | 6,776.97 | (667.85) | 6,109.12 | 1,924.92 | 1,968.78 | 32.23% | 2.243 | 420.53 |
| 10 | 6,886.95 | (640.36) | 6,246.59 | 1,968.78 | 2,013.08 | 32.23% | 2.453 | 388.11 |

### Partition tests

| P | Default | D/C | RM/OCM | Pl pair | Stores/DD | U/Cl | Pay/SSS/CR | OP | Rt | Sys/F/PH | Fw |
|---:|---:|---|---|---:|---|---|---|---:|---:|---|---:|
| 1 | 0 | 55/1 | 15.94/5.99 | 0 | 22,017/0 | 8.90/0.30 | 3.2/(0.75)/0 | 10.60 | 0 | 4.98/45.00/14.00 | 0 |
| 2 | 0 | 57/1 | 14.44/5.23 | 0 | 23,517/0 | 6.81/0.30 | 3.3/(0.50)/0 | 9.80 | 0 | 6.47/45.00/12.50 | 0 |
| 3 | 0 | 58/1 | 13.90/4.91 | **1** | 24,717/0 | 5.10/0.30 | 3.4/(0.50)/0 | 9.20 | 0 | 6.15/45.00/11.80 | 0 |
| 4 | 0 | 59/1 | 13.68/4.80 | 1 | 25,717/0 | 4.05/0.30 | 3.5/(0.75)/0 | 8.90 | 0 | 5.61/45.00/11.50 | 0 |
| 5 | 0 | 60/1 | 13.58/4.68 | 1 | 26,517/0 | 3.11/0.30 | 3.6/(0.50)/0 | 8.80 | 0 | 5.19/45.00/11.40 | 0 |
| 6 | 0 | 60/1 | 13.57/4.80 | 1 | 27,117/0 | 2.26/0.30 | 3.6/(0.13)/0 | 8.90 | 0 | 4.77/45.00/11.40 | 0 |
| 7 | 0 | 61/1 | 13.67/4.82 | 1 | 27,617/0 | 1.84/0.30 | 3.6/0.10/0 | 9.00 | 0 | 4.40/45.00/11.50 | 0 |
| 8 | 0 | 61/1 | 13.76/4.89 | 1 | 28,017/0 | 1.45/0.30 | 3.6/0.20/0 | 9.10 | 0 | 4.08/45.00/11.60 | 0 |
| 9 | 0 | 61/1 | 13.86/4.96 | 1 | 28,317/0 | 1.07/0.30 | 3.6/0.20/0 | 9.20 | 0 | 3.78/45.00/11.70 | 0 |
| 10 | 0 | 61/1 | 13.86/4.95 | 1 | 28,567/0 | 0.88/0.30 | 3.6/0.20/0 | 9.20 | 0 | 3.51/45.00/11.70 | 0 |

O4 first qualifies at P3: delivery is above 50%, platform-related costs are the modeled principal cause, and restaurant margin is below 15% for P2 and P3.

### Terminal and valuation

| Terminal item | Amount |
|---|---:|
| Growth | 1.50% |
| Revenue | 18,604.65 |
| Operating margin | 9.20% |
| D&A | 595.35 |
| Capex | 706.98 |
| Working-capital investment | 27.91 |
| Net reinvestment | 139.53 |
| Net borrowing | 44.97 |
| Owner cash | 966.18 |
| Terminal invested capital | 6,386.13 |
| Reinvestment rate | 11.48% |
| Implied RONIC | 13.06% |
| Balance-sheet RONIC | 12.87% |
| Terminal value / PV | 12,245.65 / 4,991.21 |

The continuing return above `r` rests only on the surviving protected IP and logistics cost advantage, not on platform relationships.

- Explicit PV: `$5,509.01`.
- Equity value: `$12,603.22`.
- **Per share: $37.30**.
- No net borrowing: **$36.05**.
- P5 ratios held through P10: **$37.37**.
- Rate sensitivity: **$41.82 / $37.30 / $33.80**.

## O5 — Financial rupture, 2%

The representative path assumes a P1 default or coercive refinancing before any distribution to common. Pre-event cash remains in the creditor estate.

| Partition test | P1 value | Pass |
|---|---|---:|
| Uncured default/coercive exchange/insolvency or forced IP sale | Yes | **1** |
| Platform test | Not reached under ordered rule | 0 |
| Retrenchment test | Not reached | 0 |
| Flywheel test | Not reached | 0 |

### Recovery waterfall

| Item | Recovery |
|---|---:|
| Cash, investments and deposits | 2,337.00 |
| Receivables | 117.00 |
| Inventory | 434.00 |
| PP&E at 40% | 1,064.00 |
| Intangibles at 50% | 708.00 |
| Adjusted equity investments | 287.00 |
| Prepaids, DTA and other assets at 25% | 233.75 |
| Goodwill and operating-lease ROU assets | 0 |
| Gross recovery | **5,180.75** |
| Filed liabilities | (6,311.00) |
| Restructuring costs, 5% of assets | (620.35) |
| Unfloored common value | **(1,750.60)** |
| Unfloored per share | **$(5.18)** |
| Reported common value after floor | **$0.00** |

Excess assets are already inside this waterfall and are not added again. The no-net-borrowing value is also `$0.00`.

## Terminal fade and financing interpretation

P10 revenue growth is approximately 1.90% in O1, 1.42% in O2, 1.49% in O3 and 1.01% in O4. Terminal growth of 3.0%, 2.5%, 1.5% and 1.5%, respectively, is therefore within roughly two percentage points of the final explicit growth rate.

The pre-fade sensitivity holds P5 revenue growth, operating margin, D&A/revenue, capex/revenue and working-capital/revenue through P10, but still transitions to the stated terminal growth after P10. It is not a second outcome.

Each period’s:

\[
\text{net borrowing}=32.2269161\%\times
(\text{capex}-\text{D\&A}+\Delta WC+\text{other reinvestment})
\]

The same relationship is applied to the terminal year. Interest is charged on opening debt. Where net investment is negative, O3 repays debt. Any owner funding shortfall would remain a negative owner-cash flow discounted at `r`, with no share issuance.

## Limitations

- The company does not disclose mature cohort returns, store-level maturation curves or cannibalization by distance. Store-equivalent revenue and partial-year contribution are judgments.
- Permanent bridge refinancing terms were not executed as of the valuation date. The 3.0% post-P1 rate is a judgment, not a signed borrowing rate.
- Franchise procurement revenue is visible, but franchisee system sales and the direct profitability of those transactions are not fully disclosed.
- Cash-transfer constraints, withholding taxes and the transfer-pricing audit cannot be separately quantified. No additional reserve is deducted beyond the tax-rate and O5 mechanisms.
- The terminal returns assume the structural IP and supply-chain moats remain operative. If the KFC licence is terminated, Pizza Hut IP loses relevance or logistics density erodes, terminal returns above `r` would not be justified.
- No market quote, analyst target, consensus estimate or reverse DCF was used.

## Primary sources

All were retrieved November 10, 2026, approximately 15:45–16:00 CST.

1. **U.S. Department of the Treasury**, *Daily Treasury Par Yield Curve Rates*, November 10, 2026 row, 10-year column: 4.98%. [S1]
2. **Aswath Damodaran / NYU Stern**, *Equity Risk Premiums*, November 1, 2026 trailing-12-month adjusted-payout implied ERP: 4.41%. [S2]
3. **Yum China Holdings, Inc.**, Form 10-Q for the quarter ended September 30, 2026, accession 0001193125-26-448295: cover; financial statements pp. 3–6; Notes 3, 9 and 10; segment tables pp. 25–26; MD&A pp. 29–45. [S3]
4. **Yum China Holdings, Inc.**, 2025 Form 10-K, accession 0001193125-26-082824: Business pp. 7–10; operating history pp. 66–76; statements pp. 89–91; segment tables pp. 125–127. [S4]
5. **Yum China Holdings, Inc.**, *Third Quarter 2026 Results*, November 3, 2026, pp. 1–8, including outlook and brand tables. [S5]
6. **Yum China and Yum! Brands**, *Amended and Restated KFC Master License Agreement*, §§2.1–2.3, 3.1–3.2, 13.1–13.2 and 15.4.4. [S6]
7. **Yum China Holdings, Inc.**, *2025 Investor Day/RGM 3.0 materials*, Finance presentation slide 18 and three-year targets. [S7]

[S1]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve
[S2]: https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm
[S3]: https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm
[S4]: https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm
[S5]: https://ir.yumchina.com/static-files/ab29f031-ae79-4160-aebf-5d26823fb175
[S6]: https://www.sec.gov/Archives/edgar/data/1673358/000119312526339048/yumc-ex10_1.htm
[S7]: https://ir.yumchina.com/events/event-details/investor-day-2025/

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 — First complete DCF using the required owner-cash bridge and financing share | O1 | 33% → 33% | Not set → **$70.36** |
| M2 — First complete DCF using the required owner-cash bridge and financing share | O2 | 41% → 41% | Not set → **$51.17** |
| M3 — First complete DCF; capex contraction keeps cash above the weigh-stage preliminary range | O3 | 15% → 15% | Not set → **$32.44** |
| M4 — First complete DCF; platform classification is driven by restaurant margin rather than revenue decline | O4 | 9% → 9% | Not set → **$37.30** |
| M5 — Recovery waterfall produces negative unfloored common value; zero floor applies | O5 | 2% → 2% | Not set → **$0.00** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | IP franchise flywheel | 33% | **$70.36** |
| O2 | Durable core | 41% | **$51.17** |
| O3 | Store retrenchment | 15% | **$32.44** |
| O4 | Platform squeeze | 9% | **$37.30** |
| O5 | Financial rupture | 2% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$52.42** |