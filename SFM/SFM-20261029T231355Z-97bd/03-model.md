# SFM — Model

**Valuation date:** October 29, 2026.  
**Security:** Sprouts Farmers Market, Inc. common stock, Nasdaq Global Select Market, ticker SFM.  
**Units:** $ millions except per-share values.

P1–P10 end October 29 of 2027–2036. Outcome IDs and Weigh-stage probabilities remain unchanged.

## Valuation conclusion

| ID | Representative value |
|---|---:|
| O1 Health Flywheel | **$68.93** |
| O2 Value Repair | **$50.21** |
| O3 Expansion Mask | **$35.72** |
| O4 Core Erosion | **$15.13** |
| O5 Capital Failure | **$0.00** |

The probability-weighted scenario value is:

```text
0.14 × $68.93 =  $9.6502
0.39 × $50.21 = $19.5819
0.31 × $35.72 = $11.0732
0.15 × $15.13 =  $2.2695
0.01 ×  $0.00 =  $0.0000
Total           = $42.5748 ≈ $42.58 per share
```

This is a scenario value, not a statistical expectation. No market quote, consensus estimate, analyst target or reverse DCF entered the model.

The PowerShell reproduction is in [model_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/SFM-20261029T231355Z-97bd/model_calc.ps1).

## Sources and historical anchors

- **S1 — SEC, Sprouts Farmers Market, Form 10-Q for September 27, 2026.** [Filing](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm). Locators: balance sheet and income statement, pp. 4–5; cash flows, p. 7; debt, Note 4; MD&A pp. 21–32. Retrieved October 29, 2026, 18:30–18:40 CDT.

- **S2 — SEC, Sprouts Farmers Market, 2025 Form 10-K.** [Filing](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000008/sfm-20251228.htm). Locators: MD&A pp. 37–45; financial statements pp. 55–58; Property and Equipment, Note 6; Share-Based Compensation, Note 22. Retrieved October 29, 2026, 18:30–18:40 CDT.

- **S3 — SEC, Sprouts Farmers Market, 2023 Form 10-K.** [Filing](https://www.sec.gov/Archives/edgar/data/1575515/000095017024018768/sfm-20231231.htm). Locators: MD&A pp. 39–47; cash-flow statement; Property and Equipment; Share-Based Compensation. Retrieved October 29, 2026, 18:37–18:40 CDT.

- **S4 — SEC, Sprouts Farmers Market, 2021 Form 10-K.** [Filing](https://www.sec.gov/Archives/edgar/data/1575515/000095017022001976/sfm-20220102.htm). Locators: MD&A, Operating and Investing Activities; financial statements; Property and Equipment; Share-Based Compensation. Retrieved October 29, 2026, 18:39 CDT.

- **S5 — Sprouts Farmers Market, Q3 2026 earnings call, October 28, 2026.** [Management remarks and Q&A hosted by StockAnalysis/Quartr](https://stockanalysis.com/stocks/sfm/transcripts/718715-q3-2026/). Locators: prepared remarks 132–171; affordability and unit-growth Q&A 179–243; core/new-store divergence 252–278; pricing tests 389–418; loyalty and e-commerce 476–526. Retrieved October 29, 2026, 18:30 CDT.

- **S6 — SEC, Sprouts Farmers Market, July 2026 Investor Deck, Exhibit 99.3.** [Exhibit](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000036/sfm-ex993.htm). Locators: slides 9–16 and 19–22; ROIC reconciliation, slide 30. Retrieved October 29, 2026, 18:30 CDT.

The history underlying the reinvestment and margin forecasts is:

| Period | Gross margin | EBIT margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|
| FY2021 | 36.22% | 5.48% | 1.68% | 2.06% | 0.22% | 0.26% |
| FY2022 | 36.67% | 5.60% | 1.94% | 1.98% | 0.45% | 0.26% |
| FY2023 | 36.88% | 5.12% | 3.30% | 2.02% | -0.46% | 0.28% |
| FY2024 | 38.11% | 6.54% | 2.98% | 1.82% | -1.45% | 0.37% |
| FY2025 | 38.80% | 7.79% | 2.82% | 1.79% | -0.17% | 0.35% |
| TTM September 2026 | 38.59% | 7.30% | 3.91% | 1.97% | 0.53% | 0.31% |

Negative working-capital investment denotes a cash release. FY2021–2025 amounts come from S2–S4; TTM equals FY2025 plus 2026 YTD minus prior-year YTD from S1.

Historical ROIC including operating leases was 12.1% in 2021, 12.4% in 2022, 12.9% in 2023, 14.8% in 2024, 18.3% in 2025 and 16.1% TTM [S1; S6, slide 30]. Those are historical results rather than terminal assumptions.

## Common model mechanics

SFM reports one segment. Revenue is modeled from established-store demand and store growth:

```text
Comparable-sales growth = (1 + transaction growth) × (1 + ticket growth) − 1
New-store contribution = net store-count growth × contribution factor
Revenue growth = comparable-sales growth + new-store contribution
```

The 0.62–0.70 contribution factors reflect openings throughout the year and stores ramping below mature productivity. Q3 provides the calibration: new stores added approximately 5.9% of prior-year sales while ending store count grew approximately 8.6% [S1].

Cost of sales equals revenue less gross profit. SG&A, including SBC, is the residual between gross profit and D&A, closure costs and EBIT. Net income is EBIT less finance interest and tax; there are no minority claims.

Owner cash flow is:

```text
net income attributable to common
+ D&A
− capex
− working-capital investment
− other reinvestment
= owner cash flow
```

Other reinvestment is the increase in the required operating-cash balance. SBC remains in SG&A and is not added back.

For each going-concern outcome:

```text
Enterprise cash value = Σ[owner cash flow_t / (1 + 9.18%)^t]
                      + owner cash flow_11 / [(9.18% − g) × (1 + 9.18%)^10]

Common equity = enterprise cash value
              + $78.664 excess cash
              − $133.086 finance obligations

Per-share value = max(common equity, 0) / 92.770635
```

Discount factors were built through repeated decimal multiplication.

Debt issuance and repayment, acquisitions, dividends and repurchases are not forecast items. Diluted shares remain **92.770635 million**. Positive owner cash is swept to owners; negative owner cash is funded by owners at 9.18% without issuing shares.

The operating balance sheet starts with:

| Starting item | Amount |
|---|---:|
| Required operating cash | $150.000 |
| Operating NWC | -55.884 |
| Net PP&E | 1,246.011 |
| Operating lease assets | 1,863.438 |
| Operating lease liabilities | 2,102.475 |
| Finance obligations | 133.086 |

Net PP&E rolls as prior PP&E + capex − D&A. Operating cash remains 1.647% of revenue. NWC, right-of-use assets and lease liabilities roll with outcome-specific revenue ratios. Distributable cash is therefore not accumulated again.

The **$78.664 excess cash is added once**, its income is removed, and the **$133.086 finance obligations are subtracted once**. Research’s frozen share and excess-cash inputs are retained. S1 disclosed an additional $30 repurchase after September 27; no second cash debit or buyback accretion is made because that would mix a post-quarter adjustment with Research’s fixed share/cash baseline. This is a limitation of the inherited baseline.

## Assumption register

| Assumption | Definition, period and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Equity hurdle | 9.18% throughout | All | Research. Sensitivity at 8.18% and 10.18%. |
| Diluted shares | 92.770635 million, constant | All | Research valuation-date count; no buyback accretion or funding dilution. |
| Excess cash / finance obligations | +$78.664 / -$133.086 | All | Research and S1; post-quarter limitation noted above. |
| Tax | 25% of positive pretax income; no O5 loss benefit | All | Q3 rate 25.07% and FY26 guidance near 25% [S1; S5]. |
| Finance interest | 0.03% of revenue | All | TTM net interest was small and revolver borrowing was zero [S1]. |
| Revenue drivers | Annual transaction, ticket and store-growth paths below | O1–O4 | Q3 transactions -3.3%, ticket +2.5%, and $128.8 new-store contribution [S1]. |
| Gross/EBIT margins | Outcome paths below, fading by P10 | O1–O4 | Filed history and Q4 affordability, shrink and fixed-cost pressure [S1; S5]. |
| D&A | 1.8%–2.15% of revenue | O1–O4 | Historical range 1.79%–2.06%. |
| Capex | 1.3%–4.0%; terminal 2.65%, 2.60%, 2.55%, 2.05% | O1–O4 | Historical range 1.68%–3.91%; FY26 guide $310 net of landlord reimbursements. |
| NWC | Ending balance from -0.65% to +0.50% of revenue | O1–O4 | Historical investment ranged from -1.45% to +0.53% of revenue. |
| SBC | 0.28%–0.32% of revenue, expensed | O1–O4 | Historical range 0.26%–0.37%. |
| Operating cash | 1.647% of revenue, starting at $150 | O1–O4 | Research minimum balance; labeled judgment. |
| Terminal growth | 2.0% for O1–O3; 1.0% for O4 | O1–O4 | Mature nominal grocery-growth judgment; no structural moat. |
| O5 event | Restructuring at P3; zero common recovery | O5 | Tail judgment; negative pre-event owner funding and creditor priority support zero recovery. |

## Period 1 construction

The latest balance sheet is September 27, while valuation is October 29. The 32 elapsed Q4 days are excluded.

Guidance implies full Q4 revenue of $2,415.121. The remaining 66/98 of the quarter is $1,626.510 before outcome adjustments. P1 then contains 299 days of FY2027:

| Outcome | Remaining Q4 | First 299 days FY2027 | FY2027 component annualized | P1 total |
|---|---:|---:|---:|---:|
| O1 | $1,642.775 | $8,032.345 | $9,805.371 | $9,675.120 |
| O2 | 1,626.510 | 7,920.850 | 9,669.265 | 9,547.360 |
| O3 | 1,610.245 | 7,903.925 | 9,648.604 | 9,514.170 |
| O4 | 1,577.715 | 7,626.085 | 9,309.435 | 9,203.800 |
| O5 | 1,545.185 | 7,224.815 | 8,819.591 | 8,770.000 |

The remaining-Q4 adjustments are +1%, 0%, -1%, -3% and -5%, respectively. They are outcome judgments, not changes to guidance. Cash generated or spent from September 28 through October 29 is treated as elapsed and excluded from P1 receipts.

Company comparators are:

- FY26 guided 53-week revenue: $9,374.824.
- Guided EBIT including the extra week: $625, or 6.67%.
- Implied Q4 EBIT margin: 3.43%.
- FY26 capex: approximately $310 net of landlord reimbursements.
- Tax: approximately 25%.
- Q3 annualized revenue: $9,218.880.
- Q3 annualized EBIT margin: 6.63%.
- Q3 annualized gross capex: $377.212.
- Q3 annualized D&A: $190.880.
- Q3 tax rate: 25.07%.

The more than 105 executed leases are occupancy commitments, not customer revenue contracts. They support store growth and capex in O1–O3; no contracted revenue or backlog is inserted.

### O1 Period 1

| Line | Outcome | Guidance | Q3 annualized | Management target |
|---|---:|---|---:|---|
| Revenue | $9,675.12 | FY26 $9,374.82; remaining Q4 $1,626.51 | $9,218.88 | Approximately 10% unit growth plus low-single-digit comps; not P1 guidance |
| EBIT margin | 5.40% | FY26 6.67%; implied Q4 3.43% | 6.63% | Stable long-term EBIT; management hoped for above 5% |
| Capex | $387.00 gross | $310 net landlord | $377.21 gross | None for P1 |
| D&A | $193.50 | None | $190.88 | None |
| Tax | 25.00% | Approximately 25% | 25.07% | None |

Revenue is 3.2% above FY26 guidance because P1 contains 299 days beyond FY26 and assumes strong pipeline execution plus recovering demand. Margin is more than 10% below the Q3 run rate because affordability investment precedes the flywheel. Gross capex exceeds the net guidance measure.

### O2 Period 1

| Line | Outcome | Guidance | Q3 annualized | Management target |
|---|---:|---|---:|---|
| Revenue | $9,547.36 | FY26 $9,374.82; remaining Q4 $1,626.51 | $9,218.88 | Long-term target; not P1 guidance |
| EBIT margin | 5.20% | FY26 6.67%; implied Q4 3.43% | 6.63% | Management hoped for above 5% |
| Capex | $362.80 gross | $310 net landlord | $377.21 gross | None for P1 |
| D&A | $190.95 | None | $190.88 | None |
| Tax | 25.00% | Approximately 25% | 25.07% | None |

Margin is more than 10% below the run rate because broad price investment is the outcome’s causal mechanism. Gross capex remains above the net guide because openings continue.

### O3 Period 1

| Line | Outcome | Guidance | Q3 annualized | Management target |
|---|---:|---|---:|---|
| Revenue | $9,514.17 | FY26 $9,374.82; remaining Q4 $1,626.51 | $9,218.88 | Unit target supports rollout but is not assumed |
| EBIT margin | 4.70% | FY26 6.67%; implied Q4 3.43% | 6.63% | Above-5% statement is not a floor |
| Capex | $371.05 gross | $310 net landlord | $377.21 gross | None for P1 |
| D&A | $190.28 | None | $190.88 | None |
| Tax | 25.00% | Approximately 25% | 25.07% | None |

Margin is more than 10% below the run rate because weak transactions create shrink and fixed-cost deleverage while expansion still requires capex.

### O4 Period 1

| Line | Outcome | Guidance | Q3 annualized | Management target |
|---|---:|---|---:|---|
| Revenue | $9,203.80 | FY26 $9,374.82; remaining Q4 $1,626.51 | $9,218.88 | Long-term target fails |
| EBIT margin | 3.50% | FY26 6.67%; implied Q4 3.43% | 6.63% | Above-5% hope fails |
| Capex | $276.11 gross | $310 net landlord | $377.21 gross | None for P1 |
| D&A | $184.08 | None | $190.88 | None |
| Tax | 25.00% | Approximately 25% | 25.07% | None |

Margin and capex are more than 10% below the Q3 run rate because demand erosion forces capital conservation and slower openings.

### O5 Period 1

| Line | Outcome | Guidance | Q3 annualized | Management target |
|---|---:|---|---:|---|
| Revenue | $8,770.00 | FY26 $9,374.82; remaining Q4 $1,626.51 | $9,218.88 | Targets fail |
| EBIT margin | 2.00% | FY26 6.67%; implied Q4 3.43% | 6.63% | Above-5% hope fails |
| Capex | $263.10 gross | $310 net landlord | $377.21 gross | None for P1 |
| D&A | $175.40 | None | $190.88 | None |
| Tax | 25% of positive pretax income | Approximately 25% | 25.07% | No later loss benefit |

Revenue, margin and capex depart materially from the run rate because this is the separate collapse mechanism.

# O1 — Health Flywheel

Affordability investment initially lowers margin. Transactions, identified-customer engagement and store growth then reinforce one another. EBIT peaks during the explicit period and fades to 4.8% by P10 because Research found no structural moat.

## Income and owner-cash schedule

| P/end date | Revenue | Growth | Tx | Ticket | Stores | Gross margin | SG&A | D&A | Closure | EBIT | Interest | Tax | Net income | SBC | Capex | WC investment | Cash reinvestment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-10-29 | 9,675.12 | 6.22% | -1.0% | 1.8% | 8.0% | 37.0% | 2,859.00 | 193.50 | 4.84 | 522.46 | 2.90 | 129.89 | 389.67 | 30.96 | 387.00 | -2.17 | 9.33 | 189.00 |
| P2 2028-10-29 | 10,428.57 | 7.79% | 0.5% | 1.5% | 8.5% | 37.4% | 3,055.57 | 213.79 | 5.21 | 625.71 | 3.13 | 155.65 | 466.94 | 33.37 | 396.29 | -6.61 | 12.41 | 278.64 |
| P3 2029-10-29 | 11,391.39 | 9.23% | 1.5% | 1.5% | 9.0% | 38.0% | 3,286.41 | 239.22 | 5.70 | 797.40 | 3.42 | 198.49 | 595.48 | 36.45 | 398.70 | -8.25 | 15.86 | 428.40 |
| P4 2030-10-29 | 12,512.53 | 9.84% | 2.0% | 1.6% | 9.0% | 38.5% | 3,547.30 | 262.76 | 6.26 | 1,001.00 | 3.75 | 249.31 | 747.94 | 38.79 | 400.40 | -8.43 | 18.46 | 600.26 |
| P5 2031-10-29 | 13,711.48 | 9.58% | 2.0% | 1.6% | 8.5% | 38.9% | 3,880.35 | 281.09 | 6.86 | 1,165.48 | 4.11 | 290.34 | 871.02 | 42.51 | 397.63 | -7.79 | 19.74 | 742.52 |
| P6 2032-10-29 | 14,853.48 | 8.33% | 1.8% | 1.6% | 7.0% | 39.0% | 4,181.25 | 297.07 | 7.43 | 1,307.11 | 4.46 | 325.66 | 976.99 | 46.05 | 415.90 | -7.42 | 18.81 | 846.78 |
| P7 2033-10-29 | 15,904.44 | 7.08% | 1.5% | 1.7% | 5.5% | 38.8% | 4,500.96 | 310.14 | 7.95 | 1,351.88 | 4.77 | 336.78 | 1,010.33 | 47.71 | 429.42 | -6.83 | 17.31 | 880.57 |
| P8 2034-10-29 | 16,814.23 | 5.72% | 1.2% | 1.7% | 4.0% | 38.2% | 4,783.65 | 319.47 | 8.41 | 1,311.51 | 5.04 | 326.62 | 979.85 | 50.44 | 437.17 | -5.91 | 14.98 | 853.08 |
| P9 2035-10-29 | 17,531.12 | 4.26% | 0.8% | 1.7% | 2.5% | 37.3% | 5,066.49 | 324.33 | 8.77 | 1,139.52 | 5.26 | 283.57 | 850.70 | 52.59 | 455.81 | -4.66 | 11.81 | 712.07 |
| P10 2036-10-29 | 18,066.72 | 3.06% | 0.3% | 1.7% | 1.5% | 36.0% | 5,302.58 | 325.20 | 9.03 | 867.20 | 5.42 | 215.45 | 646.34 | 54.20 | 478.77 | -3.48 | 8.82 | 487.43 |

Gross profit equals revenue multiplied by gross margin; cost of sales is revenue less gross profit. All listed SG&A figures include SBC.

## Operating balance sheet

| P | Operating cash | NWC | Net PP&E | ROU assets | Lease liabilities | Finance obligations | Invested capital | Common operating capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 159.33 | -58.05 | 1,439.51 | 1,979.38 | 2,233.29 | 133.09 | 4,133.92 | 1,767.55 |
| 2 | 171.74 | -64.66 | 1,622.01 | 2,133.53 | 2,407.21 | 133.09 | 4,476.37 | 1,936.07 |
| 3 | 187.60 | -72.90 | 1,781.49 | 2,330.50 | 2,629.45 | 133.09 | 4,840.43 | 2,077.89 |
| 4 | 206.06 | -81.33 | 1,919.13 | 2,559.87 | 2,888.24 | 133.09 | 5,217.48 | 2,196.15 |
| 5 | 225.81 | -89.12 | 2,035.68 | 2,805.16 | 3,165.00 | 133.09 | 5,591.26 | 2,293.18 |
| 6 | 244.61 | -96.55 | 2,154.51 | 3,038.79 | 3,428.60 | 133.09 | 5,955.11 | 2,393.42 |
| 7 | 261.92 | -103.38 | 2,273.79 | 3,253.80 | 3,671.19 | 133.09 | 6,299.88 | 2,495.60 |
| 8 | 276.90 | -109.29 | 2,391.49 | 3,439.93 | 3,881.20 | 133.09 | 6,612.78 | 2,598.49 |
| 9 | 288.71 | -113.95 | 2,522.97 | 3,586.60 | 4,046.68 | 133.09 | 6,898.07 | 2,718.31 |
| 10 | 297.53 | -117.43 | 2,676.54 | 3,696.17 | 4,170.31 | 133.09 | 7,166.55 | 2,863.16 |

## Partition tests

| Test | Threshold | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 | Pass |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Default trigger | None | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Comparable transactions | Nonnegative in ≥5 of P2–P10 and P9/P10 | -1.0% | 0.5% | 1.5% | 2.0% | 2.0% | 1.8% | 1.5% | 1.2% | 0.8% | 0.3% | 1 |
| Store growth | ≥8% in ≥3 of P2–P5 | 8.0% | 8.5% | 9.0% | 9.0% | 8.5% | 7.0% | 5.5% | 4.0% | 2.5% | 1.5% | 1 |
| Sprouts Brand | ≥30% by P5 and P10 | 27.0% | 28.5% | 30.0% | 31.0% | 32.0% | 33.0% | 34.0% | 35.0% | 35.5% | 36.0% | 1 |
| E-commerce | ≥20% by P5 and P10 | 17.5% | 18.5% | 20.0% | 21.0% | 22.0% | 23.0% | 24.0% | 25.0% | 25.5% | 26.0% | 1 |
| Identified customers | ≥65% by P5/P10; uplift maintained | 58% | 61% | 65% | 68% | 70% | 72% | 74% | 75% | 76% | 77% | 1 |
| Owner-cash margin | P6–P10 average ≥4% | 1.95% | 2.67% | 3.76% | 4.80% | 5.42% | 5.70% | 5.54% | 5.07% | 4.06% | 2.70% | 1; average 4.61% |
| **O1 overall** | First applicable outcome |  |  |  |  |  |  |  |  |  |  | **1** |

## Terminal and valuation

P10 growth is 3.06%, within 1.06 points of the 2% terminal rate.

| Terminal-year line | P11 |
|---|---:|
| Revenue | $18,428.05 |
| EBIT | 884.55 |
| Net income | 659.26 |
| D&A | 331.70 |
| Capex | 488.34 |
| Working-capital investment | -2.35 |
| Operating-cash reinvestment | 5.95 |
| Owner cash | 499.02 |

Terminal reinvestment is $160.24, or 24.15% of NOPAT:

```text
Cash-flow return on new capital = 2.00% / 24.15% = 8.28%
Balance-sheet incremental return = 5.56%
Hurdle = 9.18%
```

Both return measures are below the hurdle.

| Component | Value |
|---|---:|
| PV P1–P10 owner cash | $3,561.26 |
| Terminal value at P10 | 6,950.14 |
| PV terminal value | 2,887.79 |
| Excess cash | 78.66 |
| Finance obligations | (133.09) |
| Common equity | $6,394.63 |
| Per share | **$68.93** |

Rate sensitivity is $79.54 at 8.18%, $68.93 at 9.18%, and $60.80 at 10.18%.

Holding P5 margin, capex, D&A, NWC and closure ratios through P10 instead of fading produces **$104.26**. The difference demonstrates the material effect of enforcing the no-moat fade.

# O2 — Value Repair

Price and assortment repair transactions, but part of the gross-margin concession is permanent. Engagement improves, yet store growth fails O1’s strong-rollout test.

## Income and owner-cash schedule

| P/end date | Revenue | Growth | Tx | Ticket | Stores | Gross margin | SG&A | D&A | Closure | EBIT | Interest | Tax | Net income | SBC | Capex | WC investment | Cash reinvestment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-10-29 | 9,547.36 | 4.82% | -1.8% | 1.7% | 7.5% | 36.8% | 2,821.25 | 190.95 | 4.77 | 496.46 | 2.86 | 123.40 | 370.20 | 30.55 | 362.80 | 3.37 | 7.23 | 187.74 |
| P2 2028-10-29 | 10,153.86 | 6.35% | -0.5% | 1.5% | 8.0% | 36.5% | 2,944.62 | 208.15 | 5.08 | 548.31 | 3.05 | 136.32 | 408.95 | 32.49 | 365.54 | -6.38 | 9.99 | 247.96 |
| P3 2029-10-29 | 10,899.64 | 7.34% | 0.3% | 1.6% | 8.0% | 37.0% | 3,166.35 | 228.89 | 5.45 | 632.18 | 3.27 | 157.23 | 471.68 | 34.88 | 370.59 | -6.51 | 12.28 | 324.21 |
| P4 2030-10-29 | 11,718.51 | 7.51% | 0.8% | 1.6% | 7.5% | 37.3% | 3,404.23 | 246.09 | 5.86 | 714.83 | 3.52 | 177.83 | 533.49 | 36.33 | 374.99 | -4.91 | 13.49 | 396.01 |
| P5 2031-10-29 | 12,602.91 | 7.55% | 1.0% | 1.7% | 7.0% | 37.4% | 3,667.45 | 258.36 | 6.30 | 781.38 | 3.78 | 194.40 | 583.20 | 39.07 | 378.09 | -5.31 | 14.56 | 454.21 |
| P6 2032-10-29 | 13,441.45 | 6.65% | 0.8% | 1.7% | 6.0% | 37.2% | 3,918.18 | 268.83 | 6.72 | 806.49 | 4.03 | 200.61 | 601.84 | 41.67 | 389.80 | -5.03 | 13.81 | 472.09 |
| P7 2033-10-29 | 14,222.43 | 5.81% | 0.6% | 1.7% | 5.0% | 36.9% | 4,167.17 | 277.34 | 7.11 | 796.46 | 4.27 | 198.05 | 594.14 | 42.67 | 398.23 | -4.69 | 12.86 | 465.08 |
| P8 2034-10-29 | 14,934.57 | 5.01% | 0.4% | 1.8% | 4.0% | 36.5% | 4,383.30 | 283.76 | 7.47 | 776.60 | 4.48 | 193.03 | 579.09 | 44.80 | 403.23 | -4.27 | 11.73 | 452.16 |
| P9 2035-10-29 | 15,562.63 | 4.21% | 0.3% | 1.8% | 3.0% | 36.0% | 4,559.85 | 287.91 | 7.78 | 747.01 | 4.67 | 185.58 | 556.75 | 46.69 | 412.41 | -3.77 | 10.34 | 425.68 |
| P10 2036-10-29 | 16,037.85 | 3.05% | 0.2% | 1.8% | 1.5% | 35.6% | 4,691.07 | 288.68 | 8.02 | 721.70 | 4.81 | 179.22 | 537.67 | 48.11 | 416.98 | -2.85 | 7.83 | 404.39 |

## Operating balance sheet

| P | Operating cash | NWC | Net PP&E | ROU assets | Lease liabilities | Finance obligations | Invested capital | Common operating capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 157.23 | -52.51 | 1,417.86 | 1,953.24 | 2,203.80 | 133.09 | 4,089.57 | 1,752.69 |
| 2 | 167.22 | -58.89 | 1,575.25 | 2,077.32 | 2,343.80 | 133.09 | 4,374.64 | 1,897.76 |
| 3 | 179.50 | -65.40 | 1,716.94 | 2,229.90 | 2,515.95 | 133.09 | 4,674.69 | 2,025.66 |
| 4 | 192.98 | -70.31 | 1,845.85 | 2,397.43 | 2,704.96 | 133.09 | 4,979.69 | 2,141.64 |
| 5 | 207.55 | -75.62 | 1,965.57 | 2,578.36 | 2,909.11 | 133.09 | 5,289.61 | 2,247.42 |
| 6 | 221.36 | -80.65 | 2,086.55 | 2,749.92 | 3,102.67 | 133.09 | 5,590.92 | 2,355.17 |
| 7 | 234.22 | -85.33 | 2,207.44 | 2,909.69 | 3,282.94 | 133.09 | 5,879.76 | 2,463.74 |
| 8 | 245.95 | -89.61 | 2,326.92 | 3,055.38 | 3,447.32 | 133.09 | 6,152.39 | 2,571.98 |
| 9 | 256.29 | -93.38 | 2,451.42 | 3,183.88 | 3,592.30 | 133.09 | 6,411.95 | 2,686.57 |
| 10 | 264.12 | -96.23 | 2,579.72 | 3,281.10 | 3,701.99 | 133.09 | 6,642.45 | 2,807.38 |

## Partition tests

| Test | Threshold | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 | Pass |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Default trigger | None | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Comparable transactions | Core-repair test | -1.8% | -0.5% | 0.3% | 0.8% | 1.0% | 0.8% | 0.6% | 0.4% | 0.3% | 0.2% | 1 |
| Strong rollout | ≥8% in ≥3 of P2–P5 | 7.5% | 8.0% | 8.0% | 7.5% | 7.0% | 6.0% | 5.0% | 4.0% | 3.0% | 1.5% | 0; two years |
| Sprouts Brand | ≥30% by P5/P10 | 27% | 28% | 29% | 29.5% | 30% | 30.5% | 31% | 31.5% | 32% | 32.5% | 1 |
| E-commerce | ≥20% by P5/P10 | 17.5% | 18.5% | 19% | 19.5% | 20% | 20.5% | 21% | 21.5% | 22% | 22.5% | 1 |
| Identified customers | ≥65% by P5/P10 | 58% | 60% | 62% | 64% | 65% | 66% | 67% | 68% | 69% | 70% | 1 |
| Owner-cash margin | P6–P10 average >0 | 1.97% | 2.44% | 2.97% | 3.38% | 3.60% | 3.51% | 3.27% | 3.03% | 2.74% | 2.52% | 1 |
| **O1 test** | All O1 conditions |  |  |  |  |  |  |  |  |  |  | **0: rollout fails** |
| **O2 overall** | O1 not met; core repaired; positive owner cash |  |  |  |  |  |  |  |  |  |  | **1** |

## Terminal and valuation

P10 growth is 3.05%, within 1.05 points of 2% terminal growth.

| Terminal-year line | P11 |
|---|---:|
| Revenue | $16,358.61 |
| EBIT | 736.14 |
| Net income | 548.42 |
| D&A | 294.45 |
| Capex | 425.32 |
| Working-capital investment | -1.92 |
| Operating-cash reinvestment | 5.28 |
| Owner cash | 414.20 |

Terminal reinvestment is $134.23, or 24.31% of NOPAT. The cash-flow return is 8.23% and the balance-sheet incremental return is 5.42%, both below 9.18%.

| Component | Value |
|---|---:|
| PV P1–P10 owner cash | $2,315.85 |
| Terminal value at P10 | 5,768.80 |
| PV terminal value | 2,396.90 |
| Excess cash | 78.66 |
| Finance obligations | (133.09) |
| Common equity | $4,658.33 |
| Per share | **$50.21** |

Rate sensitivity is $58.57 at 8.18%, $50.21 at 9.18%, and $43.88 at 10.18%. Holding P5 ratios instead of fading produces **$64.04**.

# O3 — Expansion Mask

Comparable transactions never recover, but openings and cohort maturation keep revenue and owner cash positive. Growth and margins fade as white space and capital capacity decline.

## Income and owner-cash schedule

| P/end date | Revenue | Growth | Tx | Ticket | Stores | Gross margin | SG&A | D&A | Closure | EBIT | Interest | Tax | Net income | SBC | Capex | WC investment | Cash reinvestment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-10-29 | 9,514.17 | 4.46% | -2.5% | 1.8% | 8.0% | 37.4% | 2,911.34 | 190.28 | 9.51 | 447.17 | 2.85 | 111.08 | 333.23 | 30.45 | 371.05 | 13.07 | 6.68 | 132.71 |
| P2 2028-10-29 | 9,986.46 | 4.96% | -2.0% | 1.8% | 8.0% | 37.0% | 3,020.90 | 204.72 | 9.99 | 459.38 | 3.00 | 114.10 | 342.29 | 31.96 | 379.49 | 2.87 | 7.78 | 156.88 |
| P3 2029-10-29 | 10,475.09 | 4.89% | -1.5% | 1.8% | 7.0% | 36.8% | 3,153.00 | 219.98 | 10.48 | 471.38 | 3.14 | 117.06 | 351.18 | 33.52 | 377.10 | 3.28 | 8.05 | 182.72 |
| P4 2030-10-29 | 11,019.63 | 5.20% | -1.2% | 1.8% | 7.0% | 36.7% | 3,300.38 | 236.92 | 11.02 | 495.88 | 3.31 | 123.14 | 369.43 | 34.16 | 385.69 | 3.60 | 8.97 | 208.10 |
| P5 2031-10-29 | 11,596.62 | 5.24% | -1.0% | 1.9% | 6.5% | 36.7% | 3,461.59 | 249.33 | 11.60 | 533.44 | 3.48 | 132.49 | 397.47 | 35.95 | 382.69 | 4.07 | 9.50 | 250.54 |
| P6 2032-10-29 | 12,195.56 | 5.16% | -0.8% | 1.9% | 6.0% | 36.6% | 3,634.28 | 256.11 | 12.20 | 561.00 | 3.66 | 139.33 | 418.00 | 37.81 | 378.06 | 4.60 | 9.86 | 281.58 |
| P7 2033-10-29 | 12,785.58 | 4.84% | -0.6% | 2.0% | 5.0% | 36.5% | 3,816.50 | 262.10 | 12.79 | 575.35 | 3.84 | 142.88 | 428.64 | 38.36 | 370.78 | 5.21 | 9.72 | 305.03 |
| P8 2034-10-29 | 13,334.08 | 4.29% | -0.5% | 2.0% | 4.0% | 36.3% | 3,973.56 | 266.68 | 13.33 | 586.70 | 4.00 | 145.67 | 437.02 | 40.00 | 366.69 | 5.84 | 9.03 | 322.14 |
| P9 2035-10-29 | 13,839.98 | 3.79% | -0.3% | 2.0% | 3.0% | 36.0% | 4,117.39 | 262.96 | 13.84 | 588.20 | 4.15 | 146.01 | 438.04 | 41.52 | 366.76 | 6.41 | 8.33 | 319.49 |
| P10 2036-10-29 | 14,185.42 | 2.50% | -0.2% | 2.0% | 1.0% | 35.6% | 4,198.89 | 255.34 | 14.19 | 581.60 | 4.26 | 144.34 | 433.01 | 42.56 | 361.73 | 6.92 | 5.69 | 314.01 |

## Operating balance sheet

| P | Operating cash | NWC | Net PP&E | ROU assets | Lease liabilities | Finance obligations | Invested capital | Common operating capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 156.68 | -42.81 | 1,426.78 | 1,946.45 | 2,196.14 | 133.09 | 4,100.85 | 1,771.62 |
| 2 | 164.46 | -39.95 | 1,601.54 | 2,043.08 | 2,305.16 | 133.09 | 4,382.88 | 1,944.64 |
| 3 | 172.51 | -36.66 | 1,758.67 | 2,143.04 | 2,417.95 | 133.09 | 4,651.30 | 2,100.27 |
| 4 | 181.47 | -33.06 | 1,907.43 | 2,254.45 | 2,543.64 | 133.09 | 4,924.04 | 2,247.32 |
| 5 | 190.98 | -28.99 | 2,040.80 | 2,372.49 | 2,676.83 | 133.09 | 5,189.02 | 2,379.10 |
| 6 | 200.84 | -24.39 | 2,162.75 | 2,495.03 | 2,815.08 | 133.09 | 5,447.97 | 2,499.81 |
| 7 | 210.56 | -19.18 | 2,271.43 | 2,615.73 | 2,951.27 | 133.09 | 5,692.29 | 2,607.93 |
| 8 | 219.59 | -13.33 | 2,371.43 | 2,727.95 | 3,077.88 | 133.09 | 5,919.39 | 2,708.42 |
| 9 | 227.92 | -6.92 | 2,475.23 | 2,831.45 | 3,194.66 | 133.09 | 6,141.43 | 2,813.68 |
| 10 | 233.61 | 0.00 | 2,581.63 | 2,902.12 | 3,274.40 | 133.09 | 6,331.10 | 2,923.62 |

## Partition tests

| Test | Threshold | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 | Pass |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Default trigger | None | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Comparable transactions | Core must not repair | -2.5% | -2.0% | -1.5% | -1.2% | -1.0% | -0.8% | -0.6% | -0.5% | -0.3% | -0.2% | 1: no repair |
| Continuing rollout | ≥6% in ≥3 of P2–P5 | 8.0% | 8.0% | 7.0% | 7.0% | 6.5% | 6.0% | 5.0% | 4.0% | 3.0% | 1.0% | 1 |
| Revenue growth | Positive in ≥3 of P2–P5; P5>P1 | 4.46% | 4.96% | 4.89% | 5.20% | 5.24% | 5.16% | 4.84% | 4.29% | 3.79% | 2.50% | 1 |
| Owner-cash margin | P2–P10 average >0 | 1.39% | 1.57% | 1.74% | 1.89% | 2.16% | 2.31% | 2.39% | 2.42% | 2.31% | 2.21% | 1 |
| **O3 overall** | O1/O2 not met; O3 conditions met |  |  |  |  |  |  |  |  |  |  | **1** |

## Terminal and valuation

P10 growth is 2.50%, within 0.50 points of 2% terminal growth.

| Terminal-year line | P11 |
|---|---:|
| Revenue | $14,469.13 |
| EBIT | 593.23 |
| Net income | 441.67 |
| D&A | 260.44 |
| Capex | 368.96 |
| Working-capital investment | 0.00 |
| Operating-cash reinvestment | 4.67 |
| Owner cash | 328.48 |

Terminal reinvestment is $113.19, or 25.44% of NOPAT. Cash-flow return is 7.86%; balance-sheet incremental return is 5.09%. Both are below 9.18%.

| Component | Value |
|---|---:|
| PV P1–P10 owner cash | $1,467.65 |
| Terminal value at P10 | 4,574.93 |
| PV terminal value | 1,900.87 |
| Excess cash | 78.66 |
| Finance obligations | (133.09) |
| Common equity | $3,314.10 |
| Per share | **$35.72** |

Rate sensitivity is $42.18 at 8.18%, $35.72 at 9.18%, and $30.87 at 10.18%. Holding P5 ratios produces **$35.16**; higher retained capex offsets the slightly higher margin.

# O4 — Core Erosion

Transactions remain negative, store growth stalls and turns negative, and management conserves capital. The representative path remains solvent and gradually stabilizes after closures, so it belongs in O4 rather than O5.

## Income and owner-cash schedule

| P/end date | Revenue | Growth | Tx | Ticket | Stores | Gross margin | SG&A | D&A | Closure | EBIT | Interest | Tax | Net income | SBC | Capex | WC investment | Cash reinvestment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-10-29 | 9,203.80 | 1.05% | -3.5% | 1.5% | 5.0% | 36.5% | 2,834.77 | 184.08 | 18.41 | 322.13 | 2.76 | 79.84 | 239.53 | 29.45 | 276.11 | 37.48 | 1.57 | 108.44 |
| P2 2028-10-29 | 9,232.80 | 0.32% | -3.0% | 1.5% | 3.0% | 35.5% | 2,806.77 | 184.66 | 27.70 | 258.52 | 2.77 | 63.94 | 191.81 | 28.62 | 230.82 | 9.17 | 0.48 | 136.00 |
| P3 2029-10-29 | 9,195.17 | -0.41% | -2.5% | 1.5% | 1.0% | 34.5% | 2,767.75 | 183.90 | 36.78 | 183.90 | 2.76 | 45.29 | 135.86 | 27.59 | 183.90 | 9.23 | -0.62 | 127.25 |
| P4 2030-10-29 | 9,146.44 | -0.53% | -2.0% | 1.5% | 0.0% | 33.8% | 2,730.21 | 178.36 | 45.73 | 137.20 | 2.74 | 33.61 | 100.84 | 26.52 | 137.20 | 9.15 | -0.80 | 133.65 |
| P5 2031-10-29 | 9,084.93 | -0.67% | -1.5% | 1.5% | -1.0% | 33.4% | 2,698.22 | 172.61 | 54.51 | 109.02 | 2.73 | 26.57 | 79.72 | 25.44 | 118.10 | 9.02 | -1.01 | 126.22 |
| P6 2032-10-29 | 9,001.80 | -0.92% | -1.0% | 1.5% | -2.0% | 33.3% | 2,660.03 | 166.53 | 54.01 | 117.02 | 2.70 | 28.58 | 85.74 | 25.21 | 126.03 | 8.84 | -1.37 | 118.78 |
| P7 2033-10-29 | 8,946.57 | -0.61% | -0.8% | 1.7% | -2.0% | 33.4% | 2,648.18 | 161.04 | 44.73 | 134.20 | 2.68 | 32.88 | 98.64 | 25.05 | 143.15 | 8.78 | -0.91 | 108.66 |
| P8 2034-10-29 | 8,985.86 | 0.44% | -0.6% | 1.8% | -1.0% | 33.6% | 2,659.81 | 161.75 | 35.94 | 161.75 | 2.70 | 39.76 | 119.29 | 25.16 | 161.75 | 9.14 | 0.65 | 109.50 |
| P9 2035-10-29 | 9,101.87 | 1.29% | -0.5% | 1.8% | 0.0% | 33.8% | 2,694.15 | 163.83 | 27.31 | 191.14 | 2.73 | 47.10 | 141.31 | 25.49 | 177.49 | 0.58 | 1.91 | 125.16 |
| P10 2036-10-29 | 9,221.78 | 1.32% | -0.5% | 1.5% | 0.5% | 34.0% | 2,738.87 | 165.99 | 18.44 | 212.10 | 2.77 | 52.33 | 157.00 | 25.82 | 189.05 | 0.60 | 1.97 | 131.37 |

## Operating balance sheet

| P | Operating cash | NWC | Net PP&E | ROU assets | Lease liabilities | Finance obligations | Invested capital | Common operating capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 151.57 | -18.41 | 1,338.05 | 1,882.96 | 2,124.50 | 133.09 | 3,967.92 | 1,710.33 |
| 2 | 152.05 | -9.23 | 1,384.21 | 1,888.89 | 2,131.19 | 133.09 | 4,029.66 | 1,765.39 |
| 3 | 151.43 | 0.00 | 1,384.21 | 1,881.19 | 2,122.51 | 133.09 | 4,030.58 | 1,774.99 |
| 4 | 150.63 | 9.15 | 1,343.05 | 1,871.22 | 2,111.26 | 133.09 | 3,987.79 | 1,743.45 |
| 5 | 149.61 | 18.17 | 1,288.54 | 1,858.64 | 2,097.06 | 133.09 | 3,928.71 | 1,698.57 |
| 6 | 148.24 | 27.01 | 1,248.04 | 1,841.63 | 2,077.87 | 133.09 | 3,878.66 | 1,667.71 |
| 7 | 147.33 | 35.79 | 1,230.14 | 1,830.33 | 2,065.12 | 133.09 | 3,857.34 | 1,659.13 |
| 8 | 147.98 | 44.93 | 1,230.14 | 1,838.37 | 2,074.19 | 133.09 | 3,875.17 | 1,667.89 |
| 9 | 149.89 | 45.51 | 1,243.80 | 1,862.10 | 2,100.97 | 133.09 | 3,915.05 | 1,680.99 |
| 10 | 151.87 | 46.11 | 1,266.85 | 1,886.64 | 2,128.65 | 133.09 | 3,965.21 | 1,703.47 |

## Partition tests

| Test | Threshold | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 | Pass |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Default trigger | None | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Comparable transactions | Core-repair test | -3.5% | -3.0% | -2.5% | -2.0% | -1.5% | -1.0% | -0.8% | -0.6% | -0.5% | -0.5% | 0 |
| Continuing rollout | ≥6% in ≥3 of P2–P5 | 5.0% | 3.0% | 1.0% | 0.0% | -1.0% | -2.0% | -2.0% | -1.0% | 0.0% | 0.5% | 0 |
| Revenue test | Positive in ≥3 of P2–P5 and P5>P1 | 1.05% | 0.32% | -0.41% | -0.53% | -0.67% | -0.92% | -0.61% | 0.44% | 1.29% | 1.32% | 0 |
| Owner-cash margin | O3 requires P2–P10 average >0 | 1.18% | 1.47% | 1.38% | 1.46% | 1.39% | 1.32% | 1.21% | 1.22% | 1.38% | 1.42% | 1, but insufficient without rollout |
| **O4 overall** | Residual solvent future |  |  |  |  |  |  |  |  |  |  | **1** |

## Terminal and valuation

P10 growth is 1.32%, within 0.32 points of the 1% terminal rate.

| Terminal-year line | P11 |
|---|---:|
| Revenue | $9,314.00 |
| EBIT | 214.22 |
| Net income | 158.57 |
| D&A | 167.65 |
| Capex | 190.94 |
| Working-capital investment | 0.46 |
| Operating-cash reinvestment | 1.52 |
| Owner cash | 133.31 |

Terminal reinvestment is $25.26, or 15.72% of NOPAT. Cash-flow return is 6.36%; balance-sheet incremental return is 3.60%. Both are below 9.18%.

| Component | Value |
|---|---:|
| PV P1–P10 owner cash | $781.09 |
| Terminal value at P10 | 1,629.71 |
| PV terminal value | 677.12 |
| Excess cash | 78.66 |
| Finance obligations | (133.09) |
| Common equity | $1,403.79 |
| Per share | **$15.13** |

Rate sensitivity is $17.33 at 8.18%, $15.13 at 9.18%, and $13.41 at 10.18%. Holding P5 ratios produces **$15.69**.

# O5 — Capital Failure

O5 is valued on its failure mechanism rather than a going-concern terminal value. Revenue and margin deteriorate, owners fund shortfalls, and restructuring occurs at the end of P3. No tax benefit is assumed for losses.

| P/end date | Revenue | EBIT | Interest | Tax | Net income | D&A | Capex | WC investment | Other reinvestment | Owner cash | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-10-29 | 8,770.00 | 175.40 | 2.63 | 43.19 | 129.58 | 175.40 | 263.10 | 50.00 | 0.00 | -8.12 | -7.44 |
| P2 2028-10-29 | 7,696.00 | -153.92 | 2.31 | 0.00 | -156.23 | 161.62 | 115.44 | 80.00 | -20.00 | -170.05 | -142.66 |
| P3 2029-10-29 | 5,695.00 | -455.60 | 1.71 | 0.00 | -457.31 | 125.29 | 28.48 | 120.00 | -60.00 | -420.49 | -323.09 |
| P4–P10 | Post-restructuring | — | — | — | — | — | — | — | — | — | — |

## Partition tests

| Test | Threshold | P1 | P2 | P3 | P4–P10 | Pass |
|---|---|---:|---:|---:|---|---:|
| Comparable transactions | Subordinate to O5 | -6% | -9% | -12% | N/A | N/A |
| Store growth | Subordinate to O5 | 2% | -5% | -20% | N/A | N/A |
| Default/restructuring | Any trigger during P1–P10 | 0 | 0 | 1 | Triggered | 1 |
| **O5 overall** | First-tested outcome |  |  |  |  | **1** |

PV pre-event owner funding is -$473.19. Adding $78.664 excess cash and subtracting $133.086 finance obligations gives **-$527.62 unfloored equity**. The common-equity floor therefore binds:

```text
Unfloored common equity = -$527.62
Reported common equity  = max(-$527.62, 0) = $0
Per-share value         = $0.00
```

Common recovery is a labeled **zero judgment**, supported by negative pre-event owner funding and creditor priority. There is no terminal or rate sensitivity after the restructuring trigger.

## Financing findings

O1–O4 generate positive owner cash in every period and require no new borrowing, acquisitions or external equity. Maintaining the $133.086 finance obligations is consistent with sustainable refinancing; revolver borrowing remains zero.

O5 requires $598.66 of undiscounted owner funding through P3. It therefore contradicts the company’s current self-funding model by construction—this is the failure mechanism rather than an omitted funding source.

## Modeling finding versus Weigh economics

O1’s P6–P10 owner-cash margin averages 4.61% and passes its partition threshold, but declines to 2.70% in P10. That terminal decline is sharper than the informal Weigh-stage 4.5%–6.0% range because the model enforces Research’s finding that no structural moat supports permanent returns above the hurdle.

The outcome and its 14% probability are retained unchanged. The explicit terminal fade, rather than a probability change, resolves the inconsistency.

No outcome satisfies an earlier outcome’s complete tests:

- O2 reaches the engagement thresholds but fails O1’s strong-rollout condition.
- O3 never repairs comparable transactions.
- O4 fails repair and continuing rollout.
- O5 preempts all operating classifications at P3.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Engagement flywheel passes O1, but terminal excess returns fade without a structural moat | O1 | 0.14 → 0.14 | Unset → $68.93 |
| Price-funded repair passes O2; permanent margin concession constrains value | O2 | 0.39 → 0.39 | Unset → $50.21 |
| Positive rollout cash flow with unrepaired transactions passes O3 | O3 | 0.31 → 0.31 | Unset → $35.72 |
| Solvent contraction fails O1–O3 and falls to O4 | O4 | 0.15 → 0.15 | Unset → $15.13 |
| P3 restructuring produces negative unfloored common equity; floor binds | O5 | 0.01 → 0.01 | Unset → $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Health Flywheel | 0.14 | $68.93 |
| O2 | Value Repair | 0.39 | $50.21 |
| O3 | Expansion Mask | 0.31 | $35.72 |
| O4 | Core Erosion | 0.15 | $15.13 |
| O5 | Capital Failure | 0.01 | $0.00 |
| **Probability-weighted scenario value** |  | **1.00** | **$42.58** |