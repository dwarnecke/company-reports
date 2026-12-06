**Constants — `r = 9.27% = 4.86%` Treasury 10-year nominal par yield (2026-11-06) `+ 4.41%` Damodaran implied U.S. ERP, trailing 12-month adjusted payout (2026-11-01); valuation date 2026-11-09; diluted CHTR-equivalent shares 177.382160 million; excess assets $73 million; `L = 78.465737% = $108,391m debt / $138,138m invested capital`; schedules are USD millions except customers/lines in millions, percentages, and per-share values.**

# CHTR model

## Result

The probability-weighted scenario value is **$344.88 per CHTR share**. This is a scenario value, not a statistical expectation or market-price comparison.

| Outcome | Probability | Per-share value | No-net-borrowing value |
|---|---:|---:|---:|
| O1 Converged Revival | 24% | $618.50 | $572.63 |
| O2 Cash Harvest | 49% | $361.84 | $338.57 |
| O3 Access Erosion | 22% | $86.99 | $86.72 |
| O4 Credit Break | 5% | $0.00 | $0.00 |
| **Probability weighted** | **100%** | **$344.88** | **$322.41** |

The decimal-arithmetic smoke test `(2 + 3) × 4 = 20` passed. Probabilities sum to `1.000000000`, and the model’s representative paths classify O1→O1, O2→O2, O3→O3, and O4→O4 under the weigh-stage partition.

### Correction to research

Research understated financing claims by **$159 million** because the September balance sheet classifies the publicly traded CHTRP mandatory-redeemable preferred stock in other long-term liabilities rather than the debt caption. The model reclassifies it as financing debt because it must be redeemed in March 2039 and its dividends are recorded as interest. CHTRP is not included in the 177.382160 million CHTR-equivalent common shares.

Debt for `L` is therefore:

`$107,052 reported carrying debt + $1,180 deferred-payment borrowings + $159 mandatory preferred = $108,391`.

The $1,696 EIP facility is excluded from debt because it is asset-tied operating financing under the policy.

## Primary evidence

All sources were retrieved 2026-11-09 at approximately 14:15 CST.

- **S1 — U.S. Treasury**, *Daily Treasury Par Yield Curve Rates*, 2026-11-06 row, 10-year column: 4.86%. [Treasury rate table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).
- **S2 — Aswath Damodaran/NYU Stern**, *Equity Risk Premiums*, “Implied ERP on November 1, 2026,” trailing 12 months with adjusted payout: 4.41%. [Damodaran homepage](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- **S3 — SEC/Charter**, 2026 Q3 Form 10-Q: cover; balance sheet pp. 1–2; Cox and Liberty transactions Notes 2–3 pp. 6–9; working-capital and deferred-payment Note 5 pp. 9–10; Debt and EIP Notes 6–7 pp. 10–13; adjusted-EBITDA reconciliation p. 31; liquidity and leverage pp. 32–33. [2026 Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).
- **S4 — Charter**, *Third Quarter 2026 Results*, pro-forma product revenue, customer, adjusted EBITDA, capex and management-target tables. [Q3 results](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new).
- **S5 — Charter**, *3Q26 Trending Schedules*, annual and quarterly pro-forma revenue, EBITDA, D&A and capex tables. [Trending schedules](https://charter.gcs-web.com/static-files/57ea4452-6383-4d68-9f74-cb4b86bc3b8c).
- **S6 — Charter**, *3Q26 Debt Schedules*, pp. 7–9: maturity schedule, 5.3% weighted cost, 11.1-year average life, fixed-rate percentage, leverage and diluted economic claims. [Debt schedules](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318).
- **S7 — SEC/Charter**, 2025 Form 10-K, financial statements pp. F-5–F-7 and Notes 14–15: historical revenue, operating expenses, D&A, capex, working capital, SBC, interest and taxes. [2025 10-K](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm).
- **S8 — Federal Reserve**, September 2026 Summary of Economic Projections, Table 1: 2.0% longer-run PCE inflation and 2.0% median longer-run real GDP growth. [September 2026 SEP](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm).
- **S9 — FCC**, *Applications of Charter Communications and Cox Enterprises*, DA 26-211, ¶¶16–25: local footprint overlap, fixed-wireless and satellite growth, and remaining facilities competition. [FCC order](https://docs.fcc.gov/public/attachments/DA-26-211A1.pdf).

The complete calculation record is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261109T192347Z-09ef/workings/03-model-dcf.ps1).

## Common model construction

### Opening operating balance sheet and financing

| Opening line, 2026-09-30 | Amount | Treatment |
|---|---:|---|
| Total assets | 178,465 | Sourced fact, S3 |
| Less excess cash | (73) | Research judgment; cash income removed and $73 added once to equity |
| Operating assets | 178,392 | Derived |
| AP/accruals excluding deferred-payment debt | 13,464 | `14,644 − 1,180`, derived |
| EIP operating financing | 1,696 | Netted against EIP receivables |
| Deferred taxes | 18,819 | Operating liability |
| Other long-term liabilities excluding CHTRP | 6,275 | `6,434 − 159`, derived |
| Operating liabilities | 40,254 | Derived |
| **Invested capital** | **138,138** | `178,392 − 40,254` |
| Financing debt | 108,391 | Derived above |
| Common-equivalent book financing | 29,747 | `29,820 total equity − 73 excess cash` |
| **Debt share `L`** | **78.465737%** | `108,391 / 138,138` |

Opening net fixed and intangible operating assets are $166,540 million. Other net operating assets and liabilities are therefore negative $28,402 million.

The EIP facility funds `1,696 / 2,400 = 70.6667%` of pledged device receivables. The remaining 29.3333% of changes in the EIP asset is other owner reinvestment. EIP borrowing costs remain inside operating margins; the facility is not also counted as debt.

### Historical anchors

For 2021–2025, Charter’s sourced ratios were:

| Ratio | 2021 | 2022 | 2023 | 2024 | 2025 |
|---|---:|---:|---:|---:|---:|
| GAAP operating margin | 20.37% | 22.14% | 23.00% | 23.81% | 23.57% |
| D&A/revenue | 18.08% | 16.48% | 15.93% | 15.75% | 15.90% |
| Capex/revenue | 14.77% | 17.36% | 20.36% | 20.46% | 21.29% |
| Working-capital investment/revenue | (0.31%) | 0.73% | 0.82% | 1.90% | 1.19% |
| SBC/revenue | 0.83% | 0.87% | 1.27% | 1.18% | 1.23% |

The combined-company pro-forma LTM anchors were revenue $66,464 million, adjusted EBITDA $27,299 million or 41.07%, D&A $12,035 million or 18.11%, and capex $13,778 million or 20.73%. These are derived from FY2025 plus 9M26 less 9M25 in S4–S5.

Adjusted EBITDA excludes SBC, so every modeled income statement separately deducts SBC. The model removes the $6,326 million franchise impairment, debt-extinguishment gains, and other identified transaction one-offs from normalized income. Integration cash is instead deducted as other identified reinvestment.

### Assumption register

| ID | Definition and units | Value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| A1 | Starting customers, millions | Internet 34.314; mobile 13.452; video 13.801; voice 6.143; passings 70.706 | All | S4. Customers and product allocation remain management-defined measures. |
| A2 | Starting annual revenue per unit | Internet $827.31; mobile $344.34; video $1,046.30; voice $238.32 | All | Derived from Q3 revenue annualized divided by ending units; average-unit timing makes these approximate driver anchors. |
| A3 | Adjusted EBITDA margin | O1 41.3%→44.6%; O2 40.8%→41.6%; O3 39.5%→38.0%; O4 38.0%→24.0% before event | By outcome | Q3 pro-forma 39.91%; management’s >$1bn Cox synergies and $2bn operating-model target, S4. Realized savings and customer losses are principal uncertainties. |
| A4 | SBC/revenue | O1 1.00%→0.80%; O2 1.00%→0.90%; O3/O4 1.00% | By outcome | Historical 0.83%–1.27%, S3 and S7. SBC is expensed and never added back. |
| A5 | D&A/revenue | O1 18.3%→14.5%; O2 18.3%→16.0%; O3 18.5%→19.0% | By outcome | Historical and combined-company anchors above. Cox purchase-accounting amortization remains uncertain. |
| A6 | Capex/revenue | O1 17.2%→16.5%; O2 17.3%→17.2%; O3 18.0%→18.5% | By outcome | Historical ratios, FY2026 approximately $13bn and FY2027 at or below $11bn targets, S4–S5. Maintenance/growth split is not disclosed. |
| A7 | Working-capital investment | O1 0.50%→0.32% of revenue; O2 0.45%→0.40%; O3 0.30%→negative 0.10% | By outcome | S3/S7 history is volatile. Negative O3 amounts are releases from contraction. |
| A8 | Normalized cash tax rate | 25% of positive pretax income; no benefit on losses | All | Approximately consistent with pre-one-off historical rates, S7. Tax attributes and interest deductibility could change actual cash tax. |
| A9 | Net borrowing | `L × (capex − D&A + WC investment + other reinvestment)` | O1–O3 and O4 before event | Required policy formula. No acquisitions, dividends or buybacks are separately forecast. |
| A10 | Debt interest rate | O1 5.35%→6.00%; O2 5.35%→6.20%; O3 5.50%→6.50%; O4 5.50%, 6.50%, 9.50%, 12.00% | By outcome | Current 5.3% weighted cost, 87% fixed, but August secured issuance ranged 6.05%–7.85%, S3/S6. Later rates are judgments conditioned on credit quality. |
| A11 | Integration and transition reinvestment | O1 $1,000m→$0 by P6; O2 $1,200m→$0 by P7; O3 $1,400m→$0 by P9; O4 includes $3,000m event cost in P4 | By outcome | Management’s integration program and savings targets, S4. Cash timing is not separately guided. |
| A12 | Terminal nominal growth | O1 2.0%; O2 1.0%; O3 (1.5%) | By outcome | S8 provides 2% inflation and 2% real-GDP reference points. Outcome growth is capped below nominal GDP because competition and customer erosion persist. |
| A13 | Common recovery after O4 credit event | $0 | O4 | Judgment: liabilities exceed modeled operating value under the event conditions. Positive pre-event cash is trapped for creditors; owner shortfalls remain negative receipts. |
| A14 | Shares | 177.382160m, constant | All | Research count from S3/S6. No buyback accretion. |
| A15 | Excess assets | $73m, income removed | All | Research’s $500m operating-cash judgment; added once to equity. |

### Period definitions and discount factors

| Period | End date | PV factor at 9.27% |
|---|---|---:|
| P1 | 2027-11-09 | 0.915164 |
| P2 | 2028-11-09 | 0.837526 |
| P3 | 2029-11-09 | 0.766474 |
| P4 | 2030-11-09 | 0.701449 |
| P5 | 2031-11-09 | 0.641941 |
| P6 | 2032-11-09 | 0.587482 |
| P7 | 2033-11-09 | 0.537642 |
| P8 | 2034-11-09 | 0.492031 |
| P9 | 2035-11-09 | 0.450289 |
| P10 | 2036-11-09 | 0.412089 |

### Period 1 construction and checks

P1 starts after the valuation date. The 52 days from November 10 through December 31 use the latest Q3 annualized run rate; the remaining 313 days use the modeled 2027 path. For example, the common revenue stub is `66,020 × 52 / 365 = 9,405.6`.

The time-weighted capex target is:

`$13,000 × 52/365 + $11,000 × 313/365 = $11,285`.

The September 30 balance sheet is the latest available primary evidence. Unreported cash generated or spent from October 1 through November 9 is pre-valuation and is not counted as a future receipt. With no later balance-sheet disclosure, opening debt and excess cash remain at September 30 amounts; this is a timing limitation.

| Outcome | Line | P1 model | Company guidance | Latest-quarter annualized run rate excluding identified one-offs | P1 target/contract |
|---|---|---:|---|---:|---|
| O1 | Revenue | 64,798.8 | None | 66,020.0 | None |
| O1 | Adjusted EBITDA margin | 41.30% | No margin guidance | 39.91% | >$3bn combined savings targets, not a margin target |
| O1 | Capex | 11,145.4 | FY26 ≈13,000; FY27 ≤11,000 | 12,940.0 | Time-weighted 11,285 |
| O1 | D&A | 11,858.2 | None | 12,176.0 | None |
| O1 | Tax | 2,114.2; 25% | None | Known-item-adjusted Q3 rate 55.6%, still transaction-distorted | None |
| O2 | Revenue | 64,349.9 | None | 66,020.0 | None |
| O2 | Adjusted EBITDA margin | 40.80% | None | 39.91% | Savings targets as above |
| O2 | Capex | 11,132.5 | Same | 12,940.0 | 11,285 |
| O2 | D&A | 11,776.0 | None | 12,176.0 | None |
| O2 | Tax | 2,009.1; 25% | None | Same distorted rate | None |
| O3 | Revenue | 63,576.4 | None | 66,020.0 | None |
| O3 | Adjusted EBITDA margin | 39.50% | None | 39.91% | Savings partly offset by erosion |
| O3 | Capex | 11,443.7 | Same | 12,940.0 | 11,285 |
| O3 | D&A | 11,761.6 | None | 12,176.0 | None |
| O3 | Tax | 1,688.4; 25% | None | Same distorted rate | None |
| O4 | Revenue | 63,233.9 | None | 66,020.0 | None |
| O4 | Adjusted EBITDA margin | 38.00% | None | 39.91% | Savings fail to offset stress |
| O4 | Capex | 11,698.3 | Same | 12,940.0 | 11,285 |
| O4 | D&A | 11,698.3 | None | 12,176.0 | None |
| O4 | Tax | 1,434.2; 25% | None | Same distorted rate | None |

No P1 revenue, margin or D&A figure is more than 10% from the latest-quarter run rate. O4 capex is 3.7% above the time-weighted guidance amount, exceeding the 2% explanation threshold: the credit-break path assumes network and customer-equipment commitments cannot be stopped immediately while integration and remediation costs increase.

The latest quarter’s tax rate cannot be cleanly annualized: removing the $6,326 million impairment and approximately $1,391 million quarterly debt gain leaves approximately $1,433 million of partly normalized pretax income and about $797 million of tax expense after reversing the approximate $1.6 billion impairment benefit. The resulting 55.6% is still contaminated by transaction items, so the model uses the 25% normalized historical rate.

# O1 — Converged Revival

## Product and revenue schedule

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Internet customers | 33.864 | 33.764 | 33.864 | 34.064 | 34.314 | 34.614 | 34.914 | 35.164 | 35.364 | 35.514 |
| Internet net adds | (0.450) | (0.100) | 0.100 | 0.200 | 0.250 | 0.300 | 0.300 | 0.250 | 0.200 | 0.150 |
| Mobile lines | 15.052 | 16.552 | 17.852 | 18.952 | 19.852 | 20.602 | 21.202 | 21.702 | 22.102 | 22.402 |
| Video customers | 12.201 | 10.751 | 9.451 | 8.301 | 7.301 | 6.451 | 5.751 | 5.151 | 4.651 | 4.251 |
| Passings | 72.206 | 73.556 | 74.756 | 75.806 | 76.706 | 77.506 | 78.206 | 78.806 | 79.306 | 79.706 |
| Internet revenue | 28,060.8 | 27,834.5 | 27,973.7 | 28,378.7 | 28,995.2 | 29,754.6 | 30,613.8 | 31,473.1 | 32,308.7 | 33,118.4 |
| Mobile-service revenue | 4,956.5 | 5,561.5 | 6,145.1 | 6,692.1 | 7,196.9 | 7,653.0 | 8,066.5 | 8,444.3 | 8,793.9 | 9,113.1 |
| Video revenue | 13,463.2 | 11,884.0 | 10,512.4 | 9,329.9 | 8,281.9 | 7,372.9 | 6,607.3 | 5,962.4 | 5,414.4 | 4,966.4 |
| Voice revenue | 1,355.0 | 1,178.0 | 1,029.8 | 908.4 | 808.6 | 728.8 | 665.7 | 616.3 | 578.4 | 552.4 |
| Commercial revenue | 10,871.6 | 11,034.7 | 11,255.4 | 11,536.8 | 11,825.2 | 12,120.8 | 12,423.9 | 12,734.5 | 13,014.6 | 13,274.9 |
| Advertising/other | 6,091.6 | 6,274.3 | 6,493.9 | 6,753.7 | 7,023.8 | 7,269.7 | 7,487.8 | 7,697.4 | 7,889.8 | 8,063.4 |
| **Revenue** | **64,798.8** | **63,767.1** | **63,410.3** | **63,599.6** | **64,131.7** | **64,899.7** | **65,865.0** | **66,928.0** | **67,999.9** | **69,088.8** |

## Income, owner cash and operating balance sheet

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Adjusted EBITDA | 26,761.9 | 27,419.8 | 28,090.8 | 28,747.0 | 29,179.9 | 29,464.4 | 29,771.0 | 30,117.6 | 30,464.0 | 30,813.6 |
| Less SBC | (648.0) | (624.9) | (602.4) | (591.5) | (577.2) | (571.1) | (566.4) | (562.2) | (557.6) | (552.7) |
| Less D&A | (11,858.2) | (11,478.1) | (11,160.2) | (10,875.5) | (10,645.9) | (10,513.7) | (10,406.7) | (10,240.0) | (10,132.0) | (10,017.9) |
| EBIT | 14,255.7 | 15,316.9 | 16,328.1 | 17,280.0 | 17,956.9 | 18,379.6 | 18,797.9 | 19,315.4 | 19,774.4 | 20,243.0 |
| Interest on opening debt | (5,798.9) | (5,882.6) | (5,996.0) | (6,093.9) | (6,192.2) | (6,297.9) | (6,360.6) | (6,437.7) | (6,533.5) | (6,648.6) |
| Pretax income | 8,456.8 | 9,434.3 | 10,332.1 | 11,186.1 | 11,764.7 | 12,081.7 | 12,437.3 | 12,877.7 | 13,240.9 | 13,594.4 |
| Tax | (2,114.2) | (2,358.6) | (2,583.0) | (2,796.5) | (2,941.2) | (3,020.4) | (3,109.3) | (3,219.4) | (3,310.2) | (3,398.6) |
| **Common-equivalent net income** | **6,342.6** | **7,075.7** | **7,749.1** | **8,389.6** | **8,823.5** | **9,061.3** | **9,328.0** | **9,658.3** | **9,930.7** | **10,195.8** |
| + D&A | 11,858.2 | 11,478.1 | 11,160.2 | 10,875.5 | 10,645.9 | 10,513.7 | 10,406.7 | 10,240.0 | 10,132.0 | 10,017.9 |
| − Capex | (11,145.4) | (10,585.3) | (10,272.5) | (10,175.9) | (10,196.9) | (10,383.9) | (10,604.3) | (10,842.3) | (11,152.0) | (11,399.6) |
| − Working-capital investment | (324.0) | (318.8) | (317.1) | (305.3) | (288.6) | (272.6) | (263.5) | (254.3) | (238.0) | (221.1) |
| − Other reinvestment | (1,083.7) | (678.5) | (318.0) | (157.6) | (97.1) | (39.3) | (31.4) | (26.2) | (20.9) | (15.7) |
| + Net borrowing | 545.3 | 82.1 | (198.2) | (185.8) | (49.6) | 142.8 | 386.4 | 692.7 | 1,003.5 | 1,270.0 |
| **Owner cash flow** | **6,193.0** | **7,053.2** | **7,803.5** | **8,440.5** | **8,837.1** | **9,022.1** | **9,221.9** | **9,468.2** | **9,655.2** | **9,847.3** |
| Net fixed/intangible assets | 165,827.2 | 164,934.5 | 164,046.7 | 163,347.1 | 162,898.2 | 162,768.4 | 162,966.0 | 163,568.4 | 164,588.4 | 165,970.1 |
| Other net operating assets/(liabilities) | (26,994.3) | (25,996.9) | (25,361.8) | (24,899.0) | (24,513.3) | (24,201.5) | (23,906.6) | (23,626.1) | (23,367.2) | (23,130.4) |
| **Invested capital** | **138,832.9** | **138,937.5** | **138,684.9** | **138,448.1** | **138,384.9** | **138,566.9** | **139,059.4** | **139,942.2** | **141,221.2** | **142,839.7** |
| Financing debt | 108,936.3 | 109,018.4 | 108,820.1 | 108,634.3 | 108,584.7 | 108,727.6 | 109,114.0 | 109,806.7 | 110,810.2 | 112,080.2 |

“Common-equivalent” net income includes the operating partnership and Cox common/conversion claims represented in the denominator. It remains after interest, SBC and tax; SBC is not added back.

## Partition-rule tests

| P | Internet customers | Internet add ≥0 | Connectivity revenue/passings | Three-period decline | Normalized owner-cash margin | Two periods ≤2% | Net income | Net leverage | Default |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 33.864 | 0 | 457.27 | 0 | 9.89% | 0 | 6,342.6 | 4.07× | 0 |
| P2 | 33.764 | 0 | 454.02 | 0 | 11.26% | 0 | 7,075.7 | 3.98× | 0 |
| P3 | 33.864 | 1 | 456.40 | 0 | 12.39% | 0 | 7,749.1 | 3.87× | 0 |
| P4 | 34.064 | 1 | 462.64 | 0 | 13.31% | 0 | 8,389.6 | 3.78× | 0 |
| P5 | 34.314 | 1 | 471.83 | 0 | 13.80% | 0 | 8,823.5 | 3.72× | 0 |
| P6 | 34.614 | 1 | 482.64 | 0 | 13.90% | 0 | 9,061.3 | 3.69× | 0 |
| P7 | 34.914 | 1 | 494.60 | 0 | 14.00% | 0 | 9,328.0 | 3.67× | 0 |
| P8 | 35.164 | 1 | 506.53 | 0 | 14.15% | 0 | 9,658.3 | 3.65× | 0 |
| P9 | 35.364 | 1 | 518.28 | 0 | 14.20% | 0 | 9,930.7 | 3.64× | 0 |
| P10 | 35.514 | 1 | 529.84 | 0 | 14.25% | 0 | 10,195.8 | 3.64× | 0 |

O1 passes: P3 and P4 provide two consecutive nonnegative net-add periods by P5; P10 customers exceed P5; all three P8–P10 periods have nonnegative net adds; average P8–P10 normalized owner-cash margin is 14.20%, with none below 4%.

## Valuation

| Component | Amount |
|---|---:|
| PV of P1–P10 owner cash | 52,472.1 |
| P10-end terminal value | 138,723.2 |
| PV of terminal value | 57,166.2 |
| Excess assets | 73.0 |
| **Equity value** | **109,711.4** |
| **Per share** | **$618.50** |
| Per share, net borrowing set to zero | $572.63 |

The representative mechanism is stabilization of internet relationships followed by modest recovery, continued mobile additions, realization of much of the announced operating savings, and video losses that reduce both revenue and programming cost. The path does not assume video stabilization.

# O2 — Cash Harvest

## Product and revenue schedule

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Internet customers | 33.664 | 33.064 | 32.514 | 32.014 | 31.564 | 31.164 | 30.814 | 30.514 | 30.264 | 30.064 |
| Internet net adds | (0.650) | (0.600) | (0.550) | (0.500) | (0.450) | (0.400) | (0.350) | (0.300) | (0.250) | (0.200) |
| Mobile lines | 14.752 | 15.902 | 16.902 | 17.752 | 18.452 | 19.002 | 19.452 | 19.802 | 20.052 | 20.252 |
| Video customers | 12.001 | 10.351 | 8.851 | 7.501 | 6.301 | 5.251 | 4.351 | 3.601 | 3.001 | 2.551 |
| Passings | 72.106 | 73.306 | 74.356 | 75.256 | 76.006 | 76.656 | 77.206 | 77.656 | 78.006 | 78.306 |
| Internet revenue | 27,978.5 | 27,464.1 | 27,125.7 | 26,904.9 | 26,773.9 | 26,680.1 | 26,624.7 | 26,608.9 | 26,634.0 | 26,701.2 |
| Mobile-service revenue | 4,880.1 | 5,346.4 | 5,778.7 | 6,165.6 | 6,518.7 | 6,824.6 | 7,090.9 | 7,325.3 | 7,526.5 | 7,702.9 |
| Video revenue | 13,292.2 | 11,457.3 | 9,842.7 | 8,423.7 | 7,166.9 | 6,046.6 | 5,066.1 | 4,229.1 | 3,539.2 | 3,000.2 |
| Voice revenue | 1,349.1 | 1,160.3 | 1,000.2 | 864.8 | 751.2 | 658.9 | 585.8 | 528.8 | 485.8 | 454.6 |
| Commercial revenue | 10,817.8 | 10,926.0 | 11,057.1 | 11,223.0 | 11,391.3 | 11,562.2 | 11,735.6 | 11,911.6 | 12,054.6 | 12,175.1 |
| Advertising/other | 6,032.1 | 6,152.8 | 6,275.8 | 6,401.4 | 6,516.6 | 6,614.3 | 6,693.7 | 6,760.6 | 6,828.2 | 6,896.5 |
| **Revenue** | **64,349.9** | **62,506.9** | **61,080.1** | **59,983.3** | **59,118.6** | **58,386.7** | **57,796.9** | **57,364.5** | **57,068.4** | **56,930.4** |

## Income, owner cash and operating balance sheet

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Adjusted EBITDA | 26,254.7 | 26,252.9 | 26,142.3 | 25,792.8 | 25,302.8 | 24,814.3 | 24,390.3 | 24,093.1 | 23,854.6 | 23,683.1 |
| Less SBC | (643.5) | (612.6) | (586.4) | (569.8) | (555.7) | (543.0) | (531.7) | (522.0) | (513.6) | (512.4) |
| Less D&A | (11,776.0) | (11,251.2) | (10,811.2) | (10,437.1) | (10,109.3) | (9,867.4) | (9,652.1) | (9,465.1) | (9,302.1) | (9,108.9) |
| EBIT | 13,835.2 | 14,389.1 | 14,744.7 | 14,785.9 | 14,637.8 | 14,404.0 | 14,206.5 | 14,105.9 | 14,038.8 | 14,061.8 |
| Interest | (5,798.9) | (6,001.0) | (6,231.1) | (6,440.4) | (6,536.2) | (6,634.7) | (6,684.5) | (6,742.8) | (6,757.6) | (6,786.0) |
| Pretax income | 8,036.3 | 8,388.1 | 8,513.7 | 8,345.5 | 8,101.5 | 7,769.3 | 7,522.0 | 7,363.2 | 7,281.2 | 7,275.8 |
| Tax | (2,009.1) | (2,097.0) | (2,128.4) | (2,086.4) | (2,025.4) | (1,942.3) | (1,880.5) | (1,840.8) | (1,820.3) | (1,819.0) |
| **Common-equivalent net income** | **6,027.2** | **6,291.1** | **6,385.2** | **6,259.1** | **6,076.2** | **5,827.0** | **5,641.5** | **5,522.4** | **5,460.9** | **5,456.9** |
| + D&A | 11,776.0 | 11,251.2 | 10,811.2 | 10,437.1 | 10,109.3 | 9,867.4 | 9,652.1 | 9,465.1 | 9,302.1 | 9,108.9 |
| − Capex | (11,132.5) | (10,376.1) | (9,895.0) | (9,657.3) | (9,518.1) | (9,458.6) | (9,478.7) | (9,522.5) | (9,644.6) | (9,792.0) |
| − Working capital | (289.6) | (281.3) | (262.6) | (251.9) | (236.5) | (233.5) | (231.2) | (229.5) | (228.3) | (227.7) |
| − Other reinvestment | (1,268.0) | (860.2) | (452.3) | (244.5) | (136.6) | (78.8) | (23.6) | (18.3) | (13.1) | (10.5) |
| + Net borrowing | 717.3 | 209.0 | (157.9) | (222.3) | (171.1) | (75.6) | 63.8 | 239.4 | 458.1 | 722.9 |
| **Owner cash flow** | **5,830.4** | **6,233.7** | **6,428.6** | **6,320.1** | **6,123.1** | **5,847.7** | **5,624.0** | **5,456.7** | **5,335.2** | **5,258.5** |
| Net fixed/intangible assets | 165,896.5 | 165,021.4 | 164,105.2 | 163,325.4 | 162,734.2 | 162,325.5 | 162,152.1 | 162,209.5 | 162,551.9 | 163,235.1 |
| Other net operating assets/(liabilities) | (26,844.4) | (25,702.9) | (24,987.9) | (24,491.5) | (24,118.4) | (23,806.1) | (23,551.4) | (23,303.6) | (23,062.2) | (22,824.0) |
| **Invested capital** | **139,052.1** | **139,318.5** | **139,117.3** | **138,833.9** | **138,615.8** | **138,519.4** | **138,600.8** | **138,905.9** | **139,489.7** | **140,411.0** |
| Financing debt | 109,108.3 | 109,317.3 | 109,159.4 | 108,937.0 | 108,765.9 | 108,690.3 | 108,754.1 | 108,993.6 | 109,451.6 | 110,174.6 |

## Partition-rule tests

| P | Internet customers | Add ≥0 | Connectivity/passings | Three-period decline | Normalized owner-cash margin | Two periods ≤2% | Net income | Leverage | Default |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 33.664 | 0 | 455.70 | 0 | 9.46% | 0 | 6,027.2 | 4.16× | 0 |
| P2 | 33.064 | 0 | 447.58 | 0 | 10.25% | 0 | 6,291.1 | 4.16× | 0 |
| P3 | 32.514 | 0 | 442.52 | 0 | 10.67% | 0 | 6,385.2 | 4.18× | 0 |
| P4 | 32.014 | 0 | 439.44 | 1 | 10.61% | 0 | 6,259.1 | 4.22× | 0 |
| P5 | 31.564 | 0 | 438.03 | 1 | 10.39% | 0 | 6,076.2 | 4.30× | 0 |
| P6 | 31.164 | 0 | 437.08 | 1 | 10.03% | 0 | 5,827.0 | 4.38× | 0 |
| P7 | 30.814 | 0 | 436.70 | 1 | 9.73% | 0 | 5,641.5 | 4.46× | 0 |
| P8 | 30.514 | 0 | 436.98 | 0 | 9.51% | 0 | 5,522.4 | 4.52× | 0 |
| P9 | 30.264 | 0 | 437.92 | 0 | 9.35% | 0 | 5,460.9 | 4.59× | 0 |
| P10 | 30.064 | 0 | 439.35 | 0 | 9.24% | 0 | 5,456.9 | 4.65× | 0 |

O2 fails O1 because internet net additions never become nonnegative. It does not satisfy O3: P5 and P10 internet customers remain above 29.167 million and 27.451 million, owner-cash margin stays above 2%, and P10 net income remains positive. It is therefore the residual outcome.

## Valuation

| Component | Amount |
|---|---:|
| PV of P1–P10 owner cash | 37,561.2 |
| P10-end terminal value | 64,429.4 |
| PV of terminal value | 26,550.6 |
| Excess assets | 73.0 |
| **Equity value** | **64,184.8** |
| **Per share** | **$361.84** |
| Per share, net borrowing set to zero | $338.57 |

This outcome converts a shrinking customer base into substantial cash through mobile growth, lower programming cost, cost reduction and controlled investment. It does not assume customer stabilization.

# O3 — Access Erosion

## Product and revenue schedule

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Internet customers | 33.314 | 32.214 | 31.014 | 29.764 | 28.464 | 27.214 | 26.064 | 25.014 | 24.064 | 23.214 |
| Internet net adds | (1.000) | (1.100) | (1.200) | (1.250) | (1.300) | (1.250) | (1.150) | (1.050) | (0.950) | (0.850) |
| Mobile lines | 14.252 | 14.902 | 15.402 | 15.752 | 15.952 | 16.052 | 16.102 | 16.102 | 16.052 | 16.002 |
| Video customers | 11.801 | 9.901 | 8.101 | 6.451 | 4.951 | 3.651 | 2.551 | 1.651 | 0.951 | 0.451 |
| Passings | 71.906 | 72.906 | 73.756 | 74.456 | 75.006 | 75.456 | 75.806 | 76.106 | 76.356 | 76.556 |
| Internet revenue | 27,694.6 | 26,566.3 | 25,428.7 | 24,321.2 | 23,300.8 | 22,280.4 | 21,362.6 | 20,541.9 | 19,816.5 | 19,185.2 |
| Mobile-service revenue | 4,722.0 | 4,919.5 | 5,088.0 | 5,230.7 | 5,323.0 | 5,373.4 | 5,398.6 | 5,407.0 | 5,398.6 | 5,381.8 |
| Video revenue | 13,122.2 | 10,956.4 | 8,997.6 | 7,236.9 | 5,670.3 | 4,277.9 | 3,084.3 | 2,089.7 | 1,294.0 | 697.2 |
| Voice revenue | 1,330.5 | 1,108.1 | 917.5 | 755.7 | 616.9 | 501.3 | 408.8 | 339.5 | 289.7 | 255.1 |
| Commercial revenue | 10,764.0 | 10,764.0 | 10,710.2 | 10,656.6 | 10,550.1 | 10,444.6 | 10,340.1 | 10,236.7 | 10,154.8 | 10,104.0 |
| Advertising/other | 5,943.0 | 5,913.3 | 5,854.2 | 5,766.3 | 5,651.0 | 5,538.0 | 5,427.2 | 5,345.8 | 5,292.4 | 5,265.9 |
| **Revenue** | **63,576.4** | **60,227.5** | **56,996.2** | **53,967.4** | **51,112.2** | **48,415.5** | **46,021.7** | **43,960.6** | **42,246.1** | **40,889.2** |

## Income, owner cash and operating balance sheet

| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Adjusted EBITDA | 25,112.7 | 23,789.9 | 22,228.5 | 20,939.3 | 19,678.2 | 18,640.0 | 17,672.3 | 16,836.9 | 16,138.0 | 15,537.9 |
| Less SBC | (635.8) | (602.3) | (570.0) | (539.7) | (511.1) | (484.2) | (460.2) | (439.6) | (422.5) | (408.9) |
| Less D&A | (11,761.6) | (11,262.6) | (10,772.3) | (10,307.8) | (9,864.6) | (9,441.0) | (9,020.2) | (8,616.3) | (8,238.0) | (7,769.0) |
| EBIT | 12,715.3 | 11,925.1 | 10,886.3 | 10,091.9 | 9,302.4 | 8,714.8 | 8,191.9 | 7,781.0 | 7,477.6 | 7,360.1 |
| Interest | (5,961.5) | (6,237.1) | (6,494.0) | (6,738.0) | (6,861.9) | (6,975.3) | (7,082.9) | (7,184.8) | (7,172.7) | (7,155.4) |
| Pretax income | 6,753.8 | 5,688.0 | 4,392.2 | 3,353.9 | 2,440.5 | 1,739.5 | 1,108.9 | 596.3 | 304.8 | 204.7 |
| Tax | (1,688.4) | (1,422.0) | (1,098.1) | (838.5) | (610.1) | (434.9) | (277.2) | (149.1) | (76.2) | (51.2) |
| **Common-equivalent net income** | **5,065.3** | **4,266.0** | **3,294.2** | **2,515.4** | **1,830.4** | **1,304.6** | **831.7** | **447.2** | **228.6** | **153.5** |
| + D&A | 11,761.6 | 11,262.6 | 10,772.3 | 10,307.8 | 9,864.6 | 9,441.0 | 9,020.2 | 8,616.3 | 8,238.0 | 7,769.0 |
| − Capex | (11,443.7) | (10,901.2) | (10,430.3) | (9,984.0) | (9,558.0) | (9,150.5) | (8,744.1) | (8,352.5) | (7,942.3) | (7,564.5) |
| − Working capital | (190.7) | (150.6) | (114.0) | (81.0) | (51.1) | (24.2) | — | 22.0 | 42.2 | 40.9 |
| − Other reinvestment | (1,441.9) | (1,034.0) | (726.2) | (518.3) | (310.5) | (205.2) | (102.6) | (50.0) | 2.6 | 2.6 |
| + Net borrowing | 1,031.6 | 645.9 | 390.9 | 216.1 | 43.1 | (47.9) | (136.1) | (185.0) | (267.2) | (194.6) |
| **Owner cash flow** | **4,782.2** | **4,088.7** | **3,186.9** | **2,456.1** | **1,818.6** | **1,317.8** | **869.1** | **498.0** | **302.0** | **206.9** |
| Net fixed/intangible assets | 166,222.1 | 165,860.8 | 165,518.8 | 165,195.0 | 164,888.3 | 164,597.8 | 164,321.7 | 164,057.9 | 163,762.2 | 163,557.7 |
| Other net operating assets/(liabilities) | (26,769.4) | (25,584.8) | (24,744.7) | (24,145.4) | (23,783.8) | (23,554.4) | (23,451.8) | (23,423.7) | (23,468.6) | (23,512.1) |
| **Invested capital** | **139,452.7** | **140,275.9** | **140,774.1** | **141,049.6** | **141,104.5** | **141,043.4** | **140,869.9** | **140,634.2** | **140,293.6** | **140,045.6** |
| Financing debt | 109,422.6 | 110,068.5 | 110,459.4 | 110,675.6 | 110,718.7 | 110,670.8 | 110,534.6 | 110,349.6 | 110,082.4 | 109,887.8 |

Positive working-capital and other amounts in P8–P10 are cash releases, hence the sign reversal in the bridge.

## Partition-rule tests

| P | Internet customers | Add ≥0 | Connectivity/passings | Three-period decline | Normalized owner-cash margin | Two periods ≤2% | Net income | Leverage | Default |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 33.314 | 0 | 450.82 | 0 | 8.00% | 0 | 5,065.3 | 4.36× | 0 |
| P2 | 32.214 | 0 | 431.87 | 0 | 7.15% | 0 | 4,266.0 | 4.63× | 0 |
| P3 | 31.014 | 0 | 413.75 | 0 | 5.86% | 0 | 3,294.2 | 4.97× | 0 |
| P4 | 29.764 | 0 | 396.90 | 1 | 4.75% | 0 | 2,515.4 | 5.29× | 0 |
| P5 | 28.464 | 0 | 381.62 | 1 | 3.68% | 0 | 1,830.4 | 5.63× | 0 |
| P6 | 27.214 | 0 | 366.49 | 1 | 2.81% | 0 | 1,304.6 | 5.94× | 0 |
| P7 | 26.064 | 0 | 353.02 | 1 | 1.94% | 0 | 831.7 | 6.25× | 0 |
| P8 | 25.014 | 0 | 340.96 | 1 | 1.16% | 1 | 447.2 | 6.55× | 0 |
| P9 | 24.064 | 0 | 330.23 | 1 | 0.71% | 1 | 228.6 | 6.82× | 0 |
| P10 | 23.214 | 0 | 320.90 | 1 | 0.51% | 1 | 153.5 | 7.07× | 0 |

O3 is assigned by both operating tests: P5 customers are below 29.167 million and P10 below 27.451 million while connectivity revenue per passing declines for three consecutive periods; normalized owner-cash margin is also at or below 2% for consecutive periods beginning P7–P8. P10 net income remains slightly positive, so the separate “nonpositive NI plus leverage above 4.5×” test is not needed.

## Valuation

| Component | Amount |
|---|---:|
| PV of P1–P10 owner cash | 14,841.5 |
| P10-end terminal value | 1,253.1 |
| PV of terminal value | 516.4 |
| Excess assets | 73.0 |
| **Equity value** | **15,430.9** |
| **Per share** | **$86.99** |
| Per share, net borrowing set to zero | $86.72 |

The operating path remains solvent over the named forecast despite very high leverage because owner cash stays positive and secured refinancing remains available. That distinguishes O3 from O4. The modeled terminal remains a contracting operation rather than an eventual revival.

# O4 — Credit Break

The representative credit event occurs in P4, aligned with the $16.6 billion 2030 maturity concentration. Pre-event financing follows `L`; funding availability ends at the event.

## Pre-event operating and restructuring schedule

| Line | P1 | P2 | P3 | P4 event |
|---|---:|---:|---:|---:|
| Internet customers | 33.214 | 31.914 | 30.414 | 28.814 |
| Mobile lines | 14.052 | 14.402 | 14.502 | 14.402 |
| Video customers | 11.701 | 9.601 | 7.601 | 5.801 |
| Passings | 71.706 | 72.506 | 73.106 | 73.506 |
| Internet revenue | 27,653.7 | 26,270.8 | 24,638.5 | 22,827.7 |
| Mobile-service revenue | 4,664.3 | 4,728.9 | 4,683.6 | 4,543.1 |
| Video revenue | 13,004.2 | 10,591.0 | 8,338.7 | 6,334.2 |
| Voice revenue | 1,317.9 | 1,074.1 | 862.0 | 679.9 |
| Commercial revenue | 10,710.2 | 10,603.1 | 10,391.0 | 10,079.3 |
| Advertising/other | 5,883.6 | 5,765.9 | 5,592.9 | 5,313.3 |
| **Revenue** | **63,233.9** | **59,033.7** | **54,506.7** | **49,777.5** |
| Adjusted EBITDA | 24,028.9 | 20,661.8 | 16,352.0 | 11,946.6 |
| SBC | (632.3) | (590.3) | (545.1) | (497.8) |
| D&A | (11,698.3) | (11,216.4) | (10,901.3) | (10,453.3) |
| EBIT | 11,698.3 | 8,855.1 | 4,905.6 | 995.5 |
| Interest | (5,961.5) | (7,138.3) | (10,532.5) | (13,394.6) |
| Pretax income | 5,736.8 | 1,716.8 | (5,626.9) | (12,399.0) |
| Tax | (1,434.2) | (429.2) | — | — |
| **Net income/(loss)** | **4,302.6** | **1,287.6** | **(5,626.9)** | **(12,399.0)** |
| + D&A | 11,698.3 | 11,216.4 | 10,901.3 | 10,453.3 |
| − Capex | (11,698.3) | (11,216.4) | (10,901.3) | (10,951.0) |
| − Working capital | (189.7) | (118.1) | (54.5) | — |
| − Other reinvestment/event cost | (1,631.4) | (1,218.3) | (905.2) | (2,994.8) |
| + Net borrowing | 1,428.9 | 1,048.6 | 753.1 | 2,740.4 |
| **Owner cash before creditor trap** | **3,910.4** | **999.8** | **(5,833.6)** | **(13,151.1)** |
| Invested capital | 139,959.1 | 141,295.5 | 142,255.2 | 145,747.8 |
| Debt | 109,819.9 | 110,868.5 | 111,621.6 | 114,362.1 |
| Net leverage | 4.57× | 5.37× | 6.83× | 9.57× |
| Default-event flag | 0 | 0 | 0 | 1 |

Positive P1–P2 cash is assumed trapped for creditors and is not a common receipt. Owners fund the negative P3–P4 shortfalls, consistent with the policy. The modeled common recovery at restructuring is zero.

After P4, default remains the first-tested partition condition through P10; operating customer, margin and terminal-growth tests are no longer applicable to the common recovery valuation.

## Valuation

| Component | Amount |
|---|---:|
| PV of P3–P4 owner shortfalls | (13,696.1) |
| Common restructuring recovery | 0.0 |
| Excess assets before creditor claims | 73.0 |
| **Unfloored common value** | **(13,623.1)** |
| Equity floor | 13,623.1 |
| **Reported common value** | **0.0** |
| **Per share** | **$0.00** |

# Terminal economics and sensitivities

## Terminal year

| Line | O1 Revival | O2 Harvest | O3 Erosion |
|---|---:|---:|---:|
| Terminal revenue | 70,470.5 | 57,499.7 | 40,275.9 |
| Growth `g` | 2.00% | 1.00% | (1.50%) |
| P10 revenue growth | 1.60% | (0.24%) | (3.21%) |
| Adjusted EBITDA margin | 44.60% | 41.60% | 38.00% |
| D&A | 10,218.2 | 9,200.0 | 7,652.4 |
| Capex | 11,627.6 | 9,890.0 | 7,451.0 |
| Working-capital investment/(release) | 225.5 | 230.0 | (40.3) |
| Other reinvestment/(release) | 23.4 | 10.6 | (12.6) |
| Net investment | 1,658.4 | 930.6 | (254.2) |
| Net borrowing | 1,301.4 | 730.2 | (199.5) |
| Owner cash | 10,085.2 | 5,328.3 | 135.0 |
| Total-capital reinvestment rate | 10.71% | 8.74% | (4.68%) |
| `g / reinvestment rate` | 18.68% | 11.45% | 32.08%* |
| Terminal book ROIC | 10.72% | 7.54% | 3.89% |
| Equity hurdle `r` | 9.27% | 9.27% | 9.27% |

\*O3’s 32.08% is a mechanical ratio of negative growth to negative reinvestment—a capital-release rate, not a return on new capital. Its positive-capital book return is only 3.89%, below `r`.

A rough current combined-company return is about **7.90%**, derived as:

`[(27,299 adjusted EBITDA − 708 annualized SBC − 12,035 D&A) × 75%] / 138,138 invested capital`.

That estimate is below `r` and is limited by the acquisition-perimeter mismatch.

O1’s incremental return above `r` rests on the research-stage structural efficient-scale moat—the sunk, dense local HFC/fiber network—and installed distribution ecosystem, plus the outcome-dependent Wi-Fi-offload cost advantage. It ends if fiber/FWA substitution prevents customer stabilization or the offload economics fail.

O2’s 11.45% marginal return is supported only by the same installed-network efficient scale, not brand or contractual captivity. Its 7.54% book return remains below `r`, so the model does not capitalize a broad permanent excess-return franchise.

O3 has no positive terminal growth or new-capital moat claim.

## Sensitivities

The “P5 ratios held” sensitivity keeps product drivers unchanged but freezes adjusted EBITDA margin, SBC, D&A, capex and working-capital ratios at P5 for P6–P10 and terminal value.

| Outcome | `r − 100bp` | Base 9.27% | `r + 100bp` | P5 ratios held | Net borrowing zero |
|---|---:|---:|---:|---:|---:|
| O1 | $720.37 | $618.50 | $541.36 | $637.52 | $572.63 |
| O2 | $408.14 | $361.84 | $325.36 | $383.01 | $338.57 |
| O3 | $89.88 | $86.99 | $84.33 | $92.08 | $86.72 |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 | $0.00 |
| **Probability weighted** | **$392.65** | **$344.88** | **$307.91** | **$360.94** | **$322.41** |

## Limitations and unresolved model questions

- The September balance sheet predates the valuation date by 40 days. No primary source establishes the intervening debt, cash or working-capital movements.
- Cox purchase accounting is preliminary, and no full-year audited combined income statement exists.
- Charter does not disclose mobile contribution margin, MVNO wholesale rates, detailed Wi-Fi-offload savings, or EIP losses by cohort.
- Maintenance capex is not separated from rural construction, network evolution, customer equipment and growth capital.
- The $3 billion savings targets are run-rate targets rather than audited cash savings or margin guidance.
- Tax expense may differ materially because of interest limitations, acquisition basis, deferred taxes and the allocation of income among Charter and noncontrolling economic claims.
- O4 recovery cannot be sourced from a current restructuring plan; zero is a labeled judgment, not a sourced recovery fact.
- No market quote, sell-side estimate, price target or reverse DCF entered any assumption, outcome or probability.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Converged Revival | 24% | $618.50 |
| O2 | Cash Harvest | 49% | $361.84 |
| O3 | Access Erosion | 22% | $86.99 |
| O4 | Credit Break | 5% | $0.00 |
| **Weighted** | **Scenario value** | **100%** | **$344.88** |