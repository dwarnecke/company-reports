# LULU — Refute

The independently rebuilt DCF reproduced the original $126.54 scenario value before corrections. One material assumption failed the stated moat standard: neither the filings nor the research established a measured price premium or customer preference sufficient to support above-hurdle terminal returns. Correcting O1 and O2 terminal reinvestment reduces the scenario value to **$119.05 per share [D/J]**.

Figures are USD millions unless stated otherwise. `[SF]` is a sourced fact, `[D]` a derived amount, `[J]` a judgment, and `[E]` an estimated valuation effect.

## Findings

### R1 — The terminal brand moat was not established

The model assigns terminal returns on new capital of 16.04% in O1 and 13.24% in O2 against a 9.51% hurdle, supported solely by an outcome-dependent brand moat.

That classification does not meet the policy’s requirement for a measured price premium or preference:

- The research acknowledged that the company does not disclose controlled price realization, customer cohorts, retention, or repeat-purchase measures.
- High margins are not sufficient because lululemon’s owned-store and e-commerce mix differs materially from wholesale-heavy competitors.
- The FY2025 filing says the company has limited exclusive product technology, rivals can make products with similar performance and styling, and lower-priced imitation products can erode differentiation and the brand premium. [SEC FY2025 Form 10-K, Item 1A, “Competition,” particularly the discussion of limited IP and imitation products](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).
- Q2 evidence is contrary to durable preference: global comps fell 9%; Americas comps fell 12%; traffic, conversion, and average order value weakened; and every reportable segment had negative Q2 comps. [SEC Q2 FY2026 Form 10-Q, MD&A pp. 20–30, especially “Market Conditions and Trends” and segment results](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

The evidence does not show that the brand has no value. It shows that the present barrier is not sufficiently measured to carry a terminal return above `r`. Product recovery and renewed preference remain valid explicit-period outcome mechanisms.

**Correction applied:** reclassify accumulated brand preference from a current economic moat to **contingent or unproven for terminal valuation**. Registered marks remain narrow structural protected IP, but they prevent confusing use of identifiers rather than competing apparel and cannot support companywide excess terminal returns. The explicit ten-year paths and probabilities remain unchanged; O1 and O2 terminal return on new capital is capped at `r`.

### R2 — Invested capital double-counted the current lease liability

The model’s $754.199 working-capital balance equals current assets less cash and all current liabilities. It therefore already deducts the $366.649 current lease liability. The model then deducted that liability again when calculating:

`ROU asset − current lease liability − non-current lease liability`.

The August 2 balance sheet reports the relevant amounts directly. [SEC Q2 FY2026 Form 10-Q, balance sheet p. 3](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

Correct invested capital is:

| Component | Amount |
|---|---:|
| Minimum operating cash [J] | 1,000.000 |
| Working capital excluding cash [SF] | 754.199 |
| Net PP&E [SF] | 2,046.363 |
| ROU asset less non-current lease liability [D] | 172.599 |
| Goodwill and intangibles [SF] | 188.370 |
| Other non-current operating assets, net [D] | 239.906 |
| **Correct August 2 invested capital [D]** | **4,401.437** |
| Prior reported amount | 4,034.788 |
| **Understatement [D]** | **366.649** |

The judgmental $110 million pre-valuation net investment produces corrected November 12 opening invested capital of **$4,511.437 million**, not $4,144.788 million.

Because financial debt is zero, `L` remains `0 / 4,401.437 = 0`. This error changes no DCF value. It reduces the previously disclosed TTM-net-income/opening-capital proxy from 34.21% to **31.43% [D]**.

### R3 — The “year-5 ratios held” sensitivity did not hold growth

The model said growth, margin, and capex faded during the forecast, but its sensitivity held only operating and reinvestment ratios at year 5. It retained the base case’s years 6–10 revenue fade and terminal growth. That is not a full pre-fade-ratios-held test.

The corrected sensitivity holds each outcome’s consolidated year-5 growth and its year-5 operating, tax, D&A, capex, working-capital, and other-reinvestment ratios through periods 6–10 and perpetuity:

| Outcome | Year-5 growth held | Reported sensitivity | Correct sensitivity | Change |
|---|---:|---:|---:|---:|
| O1 | 6.574% | $224.09 | **$430.94** | +$206.85 |
| O2 | 3.418% | $138.46 | **$149.04** | +$10.58 |
| O3 | 0.577% | $92.69 | **$82.01** | −$10.68 |
| O4 | (5.630)% | $26.69 | **$19.00** | −$7.69 |
| **Weighted** | — | **$132.78** | **$182.32** | **+$49.54** |

This does not change the principal values. The extreme O1 result demonstrates why the fade is economically important: maintaining 6.574% perpetual growth leaves only about 294 basis points between growth and the discount rate.

### R4 — The foreign-cash tax reserve remains unresolved

The excess-asset calculation deducts the entire $89.1 million unrecognized tax exposure on $1.6 billion of indefinitely reinvested Canadian net investment from only $389.737 million of gross potential excess cash. The filing does not map that exposure to the particular cash treated as excess, and only discloses that $935.1 million of year-end cash was outside the United States. [SEC FY2025 Form 10-K, Note 20, pp. 69–71](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

The reserve is conservative, but the evidence cannot establish that the full amount would be payable to distribute the modeled excess cash. It remains unapplied. Removing it would add an upper bound of:

`$89.1m / 110.731025m = $0.80 per share`

to every outcome and the weighted value. This bound is not included in the corrected valuation.

## Corrections

### Baseline re-performance

The TTM baseline was independently rebuilt from the statements rather than copied from the modeled schedule:

| Line | FY2025 | H1 FY2026 | H1 FY2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 11,102.600 [SF] | 4,887.234 [SF] | 4,895.879 [SF] | **11,093.955 [D]** |
| Net income attributable to common | 1,579.183 | 524.271 | 685.477 | **1,417.977** |
| D&A | 496.228 | 277.667 | 234.244 | **539.651** |
| Capex | 680.802 | 277.056 | 330.161 | **627.697** |
| Working-capital investment | 25.261 [D] | 129.817 [D] | 377.031 [D] | **(221.953) [D]** |
| Other identified reinvestment | 70.351 | 40.626 | 33.330 | **77.647** |
| Net borrowing | 0 | 0 | 0 | **0** |

Owner cash remains:

`1,417.977 + 539.651 − 627.697 − (−221.953) − 77.647 + 0 = $1,474.237 million [D]`.

The working-capital definition consistently excludes tax and lease-liability timing; those lines are separately identifiable in the cash-flow statements. That definitional choice is not an arithmetic error. SBC remains expensed in net income and was not added back. [SEC FY2025 Form 10-K, statements of operations and cash flows pp. 44–47](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm); [SEC Q2 FY2026 Form 10-Q, statements pp. 4 and 7](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

### Rate, shares, and excess assets

These inputs survived challenge:

- `r = 0.0510 + 0.0441 = 0.0951 [D]`. Treasury reports a 5.10% nominal 10-year par yield on November 12, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 12 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Damodaran reports a 4.41% November 1 trailing-12-month adjusted-payout ERP. [Damodaran Online, Equity Risk Premiums, November 1, 2026 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Shares remain **110.731025 million [D]**: 105.594064 million common shares plus 5.115961 million exchangeables at August 28 plus 0.021 million Q2 incremental dilution. The Q2 filing’s cover and EPS note support those amounts. [SEC Q2 FY2026 Form 10-Q, cover and Note 9](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).
- The $118.8 million post-August 2 repurchase was correctly deducted when pairing August 28 shares with excess cash. [SEC Q2 FY2026 Form 10-Q, Note 9, subsequent repurchases](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).
- Excess assets remain **$181.837 million [D/J]**, subject to R4.

### Period-1 tests

The independently recomputed period-1 values match the schedules:

| Line | Guidance/run rate | O1 | O2 | O3 | O4 |
|---|---:|---:|---:|---:|---:|
| Revenue | FY2026 guide 10,350–10,500; Q2 run rate 9,662.524 | 10,741.487 | 10,477.503 | 9,685.302 | 8,538.320 |
| Operating margin | Guide 14.611%; 13.311% ex-refund; Q2 ex-refund 13.212% | 13.50% | 12.50% | 10.50% | 4.00% |
| Capex | Guide 680–700; latest-quarter run rate 598.8 | 698.197 | 649.605 | 464.894 | 298.841 |
| D&A | Q2 run rate 569.328 | 558.557 | 555.308 | 532.692 | 512.299 |
| Tax | Guide about 30%; Q2 29.6% | 30.0% | 30.0% | 30.0% | 30.0% |

The guidance, tariff-refund treatment, revenue, tax rate, and latest results are supported by the [company’s Q2 release, “2026 Outlook” and financial tables](https://corporate.lululemon.com/newsroom/press-releases/2026/09-03-2026-210528733) and the Q2 filing. Period 1 covers a different twelve-month interval from fiscal 2026, so the differences are not direct guidance misses. O3 and O4’s departures implement their stated demand mechanisms.

### Corrected terminal economics

With no qualifying terminal moat, the O1 and O2 terminal reinvestment rate is set so:

`g / reinvestment rate = r`

or:

`required net reinvestment = terminal NOPAT × g / r`.

The additional requirement is allocated to capex [J] because stores, distribution, and technology are the filing-identified capital channels.

| Item | O1 original | O1 corrected | O2 original | O2 corrected |
|---|---:|---:|---:|---:|
| Terminal revenue | 17,679.420 | unchanged | 13,987.746 | unchanged |
| Operating margin | 22.00% | unchanged | 17.75% | unchanged |
| Terminal NOPAT | 2,742.078 | unchanged | 1,750.392 | unchanged |
| D&A | 742.536 | unchanged | 657.424 | unchanged |
| Capex | 1,113.803 | **1,466.109** | 909.203 | **1,051.681** |
| WC investment | 70.718 | unchanged | 55.951 | unchanged |
| Other reinvestment | 70.718 | unchanged | 55.951 | unchanged |
| Net reinvestment | 512.703 | **865.009** | 363.681 | **506.159** |
| Reinvestment rate | 18.70% | **31.55%** | 20.78% | **28.92%** |
| `g / reinvestment rate` | 16.04% | **9.51%** | 13.24% | **9.51%** |
| Balance-sheet incremental RONIC | 15.58% | **9.23%** | 12.88% | **9.26%** |
| Terminal owner cash | 2,229.375 | **1,877.069** | 1,386.710 | **1,244.232** |
| PV terminal value | 13,805.888 | **11,624.158** | 8,269.918 | **7,420.222** |

O3’s implied 9.47% terminal return and O4’s 7.00% return already lie at or below `r`; neither changes.

### Corrected values

| Component | O1 | O2 | O3 | O4 |
|---|---:|---:|---:|---:|
| PV periods 1–10 owner cash | 10,000.231 | 6,806.656 | 4,842.209 | 1,475.464 |
| Corrected PV terminal value | 11,624.158 | 7,420.222 | 3,784.664 | 803.931 |
| Excess assets | 181.837 | 181.837 | 181.837 | 181.837 |
| Equity value | **21,806.226** | **14,408.715** | **8,808.710** | **2,461.232** |
| Per share | **$196.93** | **$130.12** | **$79.55** | **$22.23** |

Net borrowing remains zero, so the no-borrow values are identical. The common-equity floor does not bind.

### Operating-balance-sheet checks

After correcting opening invested capital, every outcome’s operating-capital roll-forward equals opening capital plus cumulative net investment:

| Outcome | Correct opening IC | Cumulative periods 1–10 investment | Period-10 IC | Check |
|---|---:|---:|---:|---|
| O1 | 4,511.437 | 3,465.179 | 7,976.616 | Pass |
| O2 | 4,511.437 | 2,536.504 | 7,047.941 | Pass |
| O3 | 4,511.437 | (12.363) | 4,499.074 | Pass |
| O4 | 4,511.437 | (933.514) | 3,577.923 | Pass |

Debt and interest remain zero. Revenue, income, owner-cash, discount-factor, terminal-value, and probability totals also passed.

### Outcome and probability challenge

The four outcomes remain distinct:

- O1 requires an Americas product recovery.
- O2 requires Americas stabilization with international mature-store economics carrying growth.
- O3 requires management to remove capital and costs faster than demand erodes.
- O4 requires multi-region brand erosion to outrun those actions.

Default remains a separate rejected alternative because the latest filing reports $1.390 billion of cash, no financial borrowing, positive owner cash, and $593.7 million of revolver availability. The evidence therefore does not support changing the outcomes or probabilities. Their sum independently recomputes to exactly **1.00**.

### Reproducibility and sources

The complete independent decimal calculation is in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/LULU/LULU-20261113T000650Z-9c2a/workings/04-refute-recompute.ps1). It uses repeated decimal discount factors and imports no schedule from the model script.

Primary sources were re-read on November 12, 2026, with final verification at 19:04 CST:

- SEC, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm), accession 0001397187-26-000020; audited statements pp. 44–47, tax Note 20 pp. 69–71, segment Note 24, and Item 1A.
- SEC, [Q2 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), accession 0001397187-26-000127; cover, financial statements pp. 3–7, Notes 4–11, and MD&A pp. 20–34.
- SEC, [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1397187/000139718725000013/lulu-20250202.htm), audited statements and cash-flow statement.
- SEC, [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1397187/000139718724000010/lulu-20240128.htm), audited statements and Studio impairment note.
- SEC, [FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1397187/000139718723000012/lulu-20230129.htm), audited statements and Studio impairment note.
- SEC, [FY2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1397187/000139718722000014/lulu-20220130.htm), audited statements and cash-flow statement.
- lululemon, [Second Quarter Fiscal 2026 Results](https://corporate.lululemon.com/newsroom/press-releases/2026/09-03-2026-210528733), financial highlights and 2026 Outlook.
- U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 12 row, 10 Yr column.
- Aswath Damodaran, [Damodaran Online—Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 adjusted-payout ERP entry.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Assumption | The broad brand item lacks the policy-required measured premium or preference and cannot support terminal RONIC above `r`. Filings disclose limited exclusive product IP, imitation risk, and current deterioration in traffic, conversion, AOV, and regional comps. Reclassify it as contingent for terminal valuation and raise O1/O2 terminal reinvestment until `g / reinvestment rate = r`. | **Confirmed** | **Yes** | O1 **−$19.70 estimate**; O2 **−$7.67 estimate**; O3 $0.00; O4 $0.00; weighted **−$7.49 estimate** |
| **R2** | Calculation error | Current lease liabilities were deducted in working capital and again from the ROU asset. Correct August 2 invested capital is $4,401.437m and opening IC is $4,511.437m. `L` remains zero. | **Confirmed** | **Yes** | O1/O2/O3/O4 and weighted **$0.00 exact** |
| **R3** | Calculation error | The year-5-ratios-held sensitivity retained the base revenue-growth fade. Holding year-5 growth too changes the sensitivity from $132.78 to $182.32 weighted. | **Confirmed** | **Yes** | Base values $0.00; sensitivity effects: O1 **+$206.85**, O2 **+$10.58**, O3 **−$10.68**, O4 **−$7.69**, weighted **+$49.54** |
| **R4** | Assumption | The full $89.1m unrecognized repatriation-tax exposure is charged against gross excess cash although the filing does not map that exposure to the cash being distributed. Evidence is insufficient to remove the conservative reserve. | **Unresolved** | **No** | O1/O2/O3/O4 and weighted **+$0.80 upper bound** if entirely removed; not included in corrected value |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Product Renewal | $216.632648 | **$196.929685** |
| O2 Global Rebalance | $137.797068 | **$130.123554** |
| O3 Managed Contraction | $79.550513 | **$79.550513** |
| O4 Brand Unwind | $22.227123 | **$22.227123** |
| **Probability-weighted** | **$126.540179** | **$119.049002** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Product Renewal | 24% | **$196.93** |
| O2 | Global Rebalance | 36% | **$130.12** |
| O3 | Managed Contraction | 28% | **$79.55** |
| O4 | Brand Unwind | 12% | **$22.23** |
| **Weighted** | **Scenario value** | **100%** | **$119.05** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 24% → 24% | **$216.63 → $196.93** |
| R1 | O2 | 36% → 36% | **$137.80 → $130.12** |
| R2 | All | Unchanged | Per-share values unchanged; invested capital corrected |
| R3 | All | Unchanged | Base values unchanged; weighted no-fade sensitivity **$132.78 → $182.32** |