**Constants —** `r = 0.0515 + 0.0441 = 0.0956`, comprising the **5.15%** nominal 10-year Treasury par yield on **November 13, 2026** `[S: U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/26 row, 10-year column]` and Damodaran’s **4.41%** implied U.S. ERP on **November 1, 2026**, trailing 12 months with adjusted payout `[S: Damodaran, Equity Risk Premium update]`; valuation date **November 15, 2026**; diluted shares **516.470244 million**; excess assets **$240 million**; `L = $20,769 million debt / $36,260 million invested capital = 57.2779922779923%`; schedules are **USD millions except per-share values and percentages**. [U.S. Treasury](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [FIS September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), cover, pp. 2, 19–21. All sources were retrieved November 15, 2026 at approximately 02:26 CT.

`[S]` denotes a sourced fact, `[D]` a calculation from sourced or disclosed inputs, and `[J]` a modeling judgment.

# FIS model stage

## Result

The probability-weighted scenario value is **$56.53 per share** `[D]`. No market quote, analyst estimate, price target, consensus figure, or reverse DCF entered the assumptions.

The six weigh-stage outcomes and probabilities are retained unchanged. No new filing evidence contradicts their definitions. The model does, however, replace the weigh stage’s illustrative net-borrowing percentages with the policy-required financing formula:

`net borrowing = L × (capex − D&A + working-capital investment + other reinvestment)`.

The resulting representative values are:

| ID | Outcome | Probability | Per-share value | Value with net borrowing set to zero |
|---|---|---:|---:|---:|
| O1 | Portfolio separation | 15% | **$63.19** | $60.26 |
| O2 | Platform acceleration | 17% | **$77.18** | $72.86 |
| O3 | Recurring normalization | 38% | **$61.55** | $58.44 |
| O4 | Captive stagnation | 20% | **$43.17** | $41.66 |
| O5 | Core displacement | 8% | **$23.82** | $23.72 |
| O6 | Funding failure | 2% | **$0.00** | $1.18 mechanical sensitivity |

The calculations are reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/FIS/FIS-20261115T074401Z-ce29/workings/03-model-dcf.ps1).

## Valuation timing and opening balance sheet

Each period covers the twelve months ending on November 15 of the displayed year, with cash at period end. Period 1 therefore combines:

- 46/92 of fourth-quarter 2026, from November 15 through December 31; and
- 319/365 of calendar 2027.

The latest balance sheet is September 30, 2026. No November 15 balance sheet exists. Accordingly:

- Operations from October 1 through November 14 are excluded from period-1 receipts.
- Debt, invested capital, and excess cash start from the September 30 balances without inventing an intervening debt or working-capital movement.
- FIS closed the prepaid-business sale on October 20 for gross proceeds above $100 million. The updated revenue guidance is post-sale, so the sold operation is not forecast. The proceeds are not added to the $240 million excess-asset amount because FIS has not disclosed the net amount after tax and costs or its disposition between debt and cash. If the full $100 million gross floor were retained as excess cash, it would add at most approximately **$0.19 per share before tax and costs**. `[S/D limitation]` [FIS Q3 release, “Strategic Portfolio Review Update”](https://www.investor.fisglobal.com/news-releases/news-release-details/fis-reports-third-quarter-2026-results).
- The $25 million of restricted cash is excluded from excess assets. The $240 million is unrestricted cash of $740 million less a judged $500 million minimum operating balance. [FIS 10-Q, balance sheet and Note 5, “Cash and Cash Equivalents.”](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm)

## Period-1 checks

The latest-quarter run rate annualizes Q3 2026. Total D&A and capex include purchase-accounting amortization and financed additions, respectively. Management’s approximately 11.5% 2027 D&A target is an adjusted measure that excludes purchase-accounting amortization and is therefore not comparable to total GAAP D&A.

### O1 — Portfolio separation

| Line | Outcome period 1 | Guidance | Latest quarter annualized, excluding identified one-offs | Period-1 management target or signed-contract evidence |
|---|---:|---|---:|---|
| Revenue | **13,480.7** | FY2026: 13,445–13,505 | 13,816 | FY2027 total growth (0.5)%–1.0%; no signed separation or disclosed sale consideration |
| Adjusted EBITDA margin | **40.95%** | FY2026: 41.4%–41.5% | 42.9% | FY2027 flat to down 100 bps, approximately 40.4%–41.5% |
| Capex | **1,455.9 / 10.8%** | No consolidated FY2027 amount; FY2026 TIS integration capex about 40 | 1,444 / 10.45% | About 50 incremental cybersecurity capex; no total target |
| Total D&A | **2,561.3 / 19.0%** | FY2026 adjusted D&A about 1,400 | 2,700 / 19.54% | Adjusted D&A about 11.5% of revenue; purchase amortization not guided |
| Tax rate | **12.25%** | FY2026 adjusted rate about 11.2% | 10.3% adjusted | FY2027: 12%–12.5% |

### O2 — Platform acceleration

| Line | Outcome period 1 | Guidance | Latest quarter annualized, excluding identified one-offs | Period-1 management target or signed-contract evidence |
|---|---:|---|---:|---|
| Revenue | **13,569.0** | FY2026: 13,445–13,505 | 13,816 | Top of FY2027 growth range; delayed implementations are reportedly rescheduled but aggregate ACV is undisclosed |
| Adjusted EBITDA margin | **41.45%** | FY2026: 41.4%–41.5% | 42.9% | Top of FY2027 flat-to-down-100-bps framework |
| Capex | **1,424.8 / 10.5%** | Same as above | 1,444 / 10.45% | Includes security investment and implementation capacity |
| Total D&A | **2,578.1 / 19.0%** | Adjusted D&A about 1,400 | 2,700 / 19.54% | Adjusted D&A about 11.5%; purchase amortization unquantified |
| Tax rate | **12.25%** | 11.2% | 10.3% adjusted | 12%–12.5% |

### O3 — Recurring normalization

| Line | Outcome period 1 | Guidance | Latest quarter annualized, excluding identified one-offs | Period-1 management target or signed-contract evidence |
|---|---:|---|---:|---|
| Revenue | **13,480.7** | FY2026: 13,445–13,505 | 13,816 | Midpoint of FY2027 total, Banking, and Capital Markets frameworks |
| Adjusted EBITDA margin | **40.95%** | 41.4%–41.5% | 42.9% | Midpoint of approximately 40.4%–41.5% |
| Capex | **1,455.9 / 10.8%** | No total FY2027 amount | 1,444 / 10.45% | Includes incremental security expenditure |
| Total D&A | **2,561.3 / 19.0%** | Adjusted D&A about 1,400 | 2,700 / 19.54% | Adjusted D&A about 11.5%; total D&A remains near Q3 |
| Tax rate | **12.25%** | 11.2% | 10.3% adjusted | 12%–12.5% |

### O4 — Captive stagnation

| Line | Outcome period 1 | Guidance | Latest quarter annualized, excluding identified one-offs | Period-1 management target or signed-contract evidence |
|---|---:|---|---:|---|
| Revenue | **13,392.4** | FY2026: 13,445–13,505 | 13,816 | Low end of FY2027 framework |
| Adjusted EBITDA margin | **40.45%** | 41.4%–41.5% | 42.9% | Bottom of FY2027 flat-to-down-100-bps range |
| Capex | **1,473.2 / 11.0%** | No total FY2027 amount | 1,444 / 10.45% | Security and reliability spending prevents a faster decline |
| Total D&A | **2,544.6 / 19.0%** | Adjusted D&A about 1,400 | 2,700 / 19.54% | Adjusted target excludes purchase amortization |
| Tax rate | **12.25%** | 11.2% | 10.3% adjusted | 12%–12.5% |

### O5 — Core displacement

| Line | Outcome period 1 | Guidance | Latest quarter annualized, excluding identified one-offs | Period-1 management target or signed-contract evidence |
|---|---:|---|---:|---|
| Revenue | **13,215.7** | FY2026: 13,445–13,505 | 13,816 | Below FY2027 framework because the outcome assumes early deconversions and wallet loss |
| Adjusted EBITDA margin | **39.0%** | 41.4%–41.5% | 42.9% | No management target supports this outcome-specific deterioration |
| Capex | **1,585.9 / 12.0%** | No total FY2027 amount | 1,444 / 10.45% | Above the run rate by 14.8%; assumes elevated remediation and platform spending during displacement |
| Total D&A | **2,511.0 / 19.0%** | Adjusted D&A about 1,400 | 2,700 / 19.54% | Adjusted target is not comparable |
| Tax rate | **10.0%** | 11.2% | 10.3% adjusted | Below the 12%–12.5% target because lower taxable income uses available tax attributes |

### O6 — Funding failure

| Line | Outcome period 1 | Guidance | Latest quarter annualized, excluding identified one-offs | Period-1 management target or signed-contract evidence |
|---|---:|---|---:|---|
| Revenue | **13,392.4** | FY2026: 13,445–13,505 | 13,816 | Begins at the low end before the modeled 2028 shock |
| Adjusted EBITDA margin | **36.0%** | 41.4%–41.5% | 42.9% | More than 10% below both the Q3 run rate and 2027 target because this outcome requires an operating/cyber/integration shock severe enough to impair refinancing |
| Capex | **1,339.2 / 10.0%** | No total FY2027 amount | 1,444 / 10.45% | Essential investment continues initially; it is cut in the event year |
| Total D&A | **2,544.6 / 19.0%** | Adjusted D&A about 1,400 | 2,700 / 19.54% | Adjusted target excludes purchase amortization |
| Tax rate | **10.0%** | 11.2% | 10.3% adjusted | More than 10% below the 12%–12.5% target; the stress path assumes lower taxable income and use of available tax attributes |

Period-1 sources: [FIS Q3 presentation](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418), slides 11, 17–21 and 23–25; [Q3 release](https://www.investor.fisglobal.com/news-releases/news-release-details/fis-reports-third-quarter-2026-results), “Full-Year 2026 Outlook” and supplemental segment tables; [September 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), pp. 29–31.

## Assumption register

| Assumption | Definition, units and period | Value and outcomes | Evidence and uncertainty |
|---|---|---|---|
| Segment starting base | Implied FY2026 revenue, USD millions | Banking 9,818; Capital Markets 3,341; Corporate 316 | `[D]` From pro-forma FY2025 segment revenue, current segment guidance, YTD results and the 13,475 consolidated midpoint. Segment guidance is rounded, so Corporate is the balancing amount. |
| Period-1 construction | November 15, 2026–November 15, 2027 | 46/92 of implied Q4 2026 plus 319/365 of outcome FY2027 | `[D/J]` Assumes revenue accrues evenly within each component because monthly disclosures do not exist. |
| O1 segment growth | Banking/CM/Corporate, periods 2–10 | Bank: 3.5, 3.75, 3.5, 3.25, 3, 2.75, 2.5, 2.25, 2%; CM: 4, 4, 3.5, 3.25, 3, 2.75, 2.5, 2.25, 2%; Corporate: (20), (15), (10), (5), then 0% | `[J]` Retained and separated businesses grow on recurring demand after the 2027 reset. Actual separation perimeter and stranded costs are undisclosed. |
| O2 segment growth | Same | Bank: 5.5, 6, 5.5, 4.5, 4, 3.5, 3, 2.75, 2.5%; CM: 5.5, 6, 5.5, 5, 4.5, 4, 3.5, 3, 2.5% | `[J]` Supported by delayed conversions, contracted Issuer revenue and $125 million cost/$45 million revenue synergy targets; contradicted by 2026 guidance reductions. |
| O3 segment growth | Same | Bank: 3.2, 3.5, 3.5, 3, 2.75, 2.5, 2.5, 2.25, 2%; CM: 4, 4, 3.5, 3, 3, 2.75, 2.5, 2.25, 2% | `[J]` Represents recurring growth replacing the disclosed non-recurring and license headwinds. |
| O4 segment growth | Same | Bank 1% throughout; CM 1.5%, 1.5%, then 1%; Corporate declines before flattening | `[J]` Switching costs retain customers, but pricing, implementation and regulatory pressure prevent meaningful expansion. |
| O5 segment growth | Same | Bank: (2.5), (2.5), (2), (1.5), (1), (0.5), 0, 0.5, 1%; CM: 1, 1, then 1.5% | `[J]` Banking displacement is partly offset by Capital Markets. |
| O6 event path | Periods 1–2 | Period-2 Banking (12)%, CM (8)%, Corporate (20)% | `[J]` Representative severe shock; outcome ends in restructuring at period 2. |
| Adjusted EBITDA margin | Before forecast cash integration/transformation costs | O1: 40.95% to 42%; O2: 41.45%, peaks 44.5%, ends 43%; O3: 40.95% to 42%; O4: about 40%; O5: falls to 34.5%–35%; O6: 36%, then 25% | `[J]` Anchored to Q3 42.9%, FY2026 guidance 41.4%–41.5%, FY2027 flat/down 100 bps, and outcome definitions. |
| Integration/transformation cash costs | Percentage of revenue deducted below adjusted EBITDA | O1: 4.5%, 5%, 3.5%, 2%, 1%, 0.5%, then zero; O2: 4.3% fading to zero by P7; O3: 4.5% fading to zero by P8; O4: 4.8% fading to 0.5%; O5: 5.5% fading to 1.5%; O6: 7%, 10% | `[J]` FIS guides to $680–$700 million FY2026 non-GAAP cash expenses. The recurring history makes an immediate zero assumption unsupported. [Q3 presentation, slide 25.] |
| Total D&A | Includes purchase-accounting amortization | O1/O3/O4: 19% to 10%–10.5%; O2: 19% to 10.5%; O5: 19% to 11%; O6: 19%, 18% | `[J]` Q3 total D&A was 675, or 19.54% of revenue; management’s adjusted 2027 target is about 11.5% before purchase amortization. Fading reflects finite-lived acquired intangibles. |
| Capex | Cash and financed additions | O1: 10.8% to 10%; O2: 10.5% to 10.2%; O3: 10.8% to 10%; O4: 11% to 10.5%; O5: 12% to 10.2%; O6: 10%, 8% | `[J]` TTM was 11.24%; FY2022–2025 range was 8.47%–11%. Terminal ratios remain near history instead of relying on the lower cash-only measure. |
| Working capital | Positive is investment; negative is release | Period 1: (1)% release in O1–O4/O6 and (0.5)% in O5; thereafter generally 0%–1.5% investment | `[J]` Historical ratio is volatile; management identifies more than $250 million annually of working-capital initiatives. |
| Other reinvestment | Deferred implementation and contract costs | Generally 3%–3.5%; O1 period 2 is 4.5%; O4/O5 fade to 2.8%/2.5%; O6 2.5%, 1.5% | `[J]` TTM was 3.53%; FY2022–2025 range was 4.25%–5.03% before the TTM acquisition mix. |
| Tax rate | Applied to positive pretax earnings | Common path: 12.25%, 14%, 16%, 18%, 20%, 21.5%, 22.5%, 23%, 23.5%, 24%; O5 starts 10%; O6 is 10%, then zero on loss | `[J]` FY2027 guidance is 12%–12.5%, reflecting acquisition cash-tax benefits. FY2025–2023 GAAP effective rates were 22.5%, 27.9%, and 23.8%, supporting a fade toward 24%. [FIS 2025 10-K, Note 13, tax-rate reconciliation.](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm) |
| Interest rate | Applied to opening debt | 4.1%, 4.2%, 4.5%, 4.55%, 4.6%, 4.65%, 4.7%, 4.75%, 4.8%, 4.8%; O6 5%, then 7.5% | `[J]` Current effective cost is 3.9%; March 2026 fixed notes bear 4.45%–4.80%; FY2027 net interest is expected to rise about 10%. The path refinances maturities sustainably without assuming today’s 3.9% indefinitely. |
| Financing share `L` | Debt funding divided by operating invested capital | 57.2779923% in O1–O5 | `[D/J]` Latest debt 20,769 divided by debt plus equity less cash, 36,260. Liquidity and investment-grade intent do not establish a different lender-provided share in any operating outcome. |
| O6 financing | Required debt repayment before default | Net borrowing (8)% of revenue in P1 and (15)% in P2 | `[J]` Represents loss of market access and mandatory repayment before restructuring, not normal `L` financing. |
| SBC | Treatment in every outcome | Remains expensed; no add-back | Required owner-cash policy; FIS adjusted EBITDA does not identify SBC as a purchase-amortization add-back in this model. |
| Terminal growth | Year 11 and onward | O1 2%; O2 2.5%; O3 2%; O4 1%; O5 0%; O6 none | `[J]` The Federal Reserve’s reaffirmed long-run PCE objective is 2%; CBO projects 2% PCE inflation from 2030 and nominal GDP materially faster. O2 receives 0.5% real growth; stagnation and displacement are below inflation. [Federal Reserve longer-run goals](https://www.federalreserve.gov/monetarypolicy/files/fomc_longerrungoals.pdf), p. 1; [CBO 2026–2036 outlook](https://www.cbo.gov/publication/62105/), “Inflation” and Appendix D. |
| Shares | Diluted shares held constant | 516.470244 million | `[D]` Cover shares of 515.470244 million on November 2 plus approximately 1 million incremental common equivalents from the latest diluted/basic difference. No buyback accretion. |
| Excess assets | Added once to O1–O5 | 240 | `[D/J]` September cash 740 less 500 minimum operating cash; restricted cash excluded. No income on excess cash is forecast. O6 assumes it is unavailable to common in restructuring. |

FIS’s debt evidence is in the [September 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), Note 7 and “Liquidity and Capital Resources”: $20.8 billion outstanding, 3.9% effective weighted rate, 3.7-year weighted maturity, 78% fixed rate, $3.8 billion liquidity, and principal maturities of $1.710 billion in 2027, $4.301 billion in 2028, and $3.457 billion in 2029.

## O1 — Portfolio separation

Representative mechanism: a Capital Markets separation is completed at the end of period 2 as a distribution to existing owners. Because no signed transaction, price, tax basis, or debt allocation exists, the model values the retained and distributed securities on a combined look-through basis. No speculative sale premium is included. Period-2 cash costs and other reinvestment include separation and stranded-cost work.

**Owner-cash bridge, period 1:**  
`1,317.0 NI + 2,561.3 D&A − 1,455.9 capex − (−134.8 WC release) − 471.8 other − 440.1 net debt repayment = 1,645.3`.

### Income schedule

| P / end date | Banking | CM | Corp. | Revenue | Adj. EBITDA % / amount | Cash costs | D&A | EBIT | Interest | Pretax | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 9,851.5 | 3,347.8 | 281.4 | 13,480.7 | 40.95% / 5,520.4 | 606.6 | 2,561.3 | 2,352.4 | 851.5 | 1,500.9 | 183.9 | 1,317.0 |
| 2 / 2028-11-15 | 10,196.3 | 3,481.8 | 225.1 | 13,903.2 | 40.50% / 5,630.8 | 695.2 | 2,502.6 | 2,433.1 | 853.8 | 1,579.2 | 221.1 | 1,358.1 |
| 3 / 2029-11-15 | 10,578.7 | 3,621.0 | 191.3 | 14,391.0 | 41.50% / 5,972.3 | 503.7 | 2,446.5 | 3,022.1 | 906.9 | 2,115.2 | 338.4 | 1,776.8 |
| 4 / 2030-11-15 | 10,948.9 | 3,747.8 | 172.2 | 14,868.9 | 42.20% / 6,274.7 | 297.4 | 2,379.0 | 3,598.3 | 907.6 | 2,690.7 | 484.3 | 2,206.3 |
| 5 / 2031-11-15 | 11,304.8 | 3,869.6 | 163.6 | 15,337.9 | 42.50% / 6,518.6 | 153.4 | 2,300.7 | 4,064.6 | 908.6 | 3,156.0 | 631.2 | 2,524.8 |
| 6 / 2032-11-15 | 11,643.9 | 3,985.7 | 163.6 | 15,793.2 | 42.50% / 6,712.1 | 79.0 | 2,211.0 | 4,422.1 | 910.3 | 3,511.8 | 755.0 | 2,756.8 |
| 7 / 2033-11-15 | 11,964.1 | 4,095.3 | 163.6 | 16,223.0 | 42.40% / 6,878.5 | — | 2,109.0 | 4,769.6 | 915.0 | 3,854.6 | 867.3 | 2,987.3 |
| 8 / 2034-11-15 | 12,263.2 | 4,197.6 | 163.6 | 16,624.5 | 42.30% / 7,032.1 | — | 1,994.9 | 5,037.2 | 924.3 | 4,112.9 | 946.0 | 3,167.0 |
| 9 / 2035-11-15 | 12,539.2 | 4,292.1 | 163.6 | 16,994.8 | 42.20% / 7,171.8 | — | 1,869.4 | 5,302.4 | 939.5 | 4,362.9 | 1,025.3 | 3,337.6 |
| 10 / 2036-11-15 | 12,789.9 | 4,377.9 | 163.6 | 17,331.4 | 42.00% / 7,279.2 | — | 1,733.1 | 5,546.1 | 950.2 | 4,595.8 | 1,103.0 | 3,492.8 |

### Owner cash and operating balance sheet

| P | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Opening debt | Ending debt | Ending invested capital | Ending owner capital | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,455.9 | (134.8) | 471.8 | (768.4) | (440.1) | 1,645.3 | 20,769.0 | 20,328.9 | 35,491.6 | 15,162.7 | 1,501.7 |
| 2 | 1,459.8 | 111.2 | 625.6 | (305.9) | (175.2) | 1,488.8 | 20,328.9 | 20,153.7 | 35,185.7 | 15,032.0 | 1,240.3 |
| 3 | 1,439.1 | 143.9 | 503.7 | (359.8) | (206.1) | 1,930.5 | 20,153.7 | 19,947.6 | 34,826.0 | 14,878.3 | 1,467.9 |
| 4 | 1,412.5 | 148.7 | 475.8 | (342.0) | (195.9) | 2,352.4 | 19,947.6 | 19,751.7 | 34,484.0 | 14,732.2 | 1,632.7 |
| 5 | 1,411.1 | 122.7 | 460.1 | (306.8) | (175.7) | 2,655.8 | 19,751.7 | 19,576.0 | 34,177.2 | 14,601.2 | 1,682.4 |
| 6 | 1,453.0 | 94.8 | 473.8 | (189.5) | (108.6) | 2,837.7 | 19,576.0 | 19,467.5 | 33,987.7 | 14,520.2 | 1,640.8 |
| 7 | 1,525.0 | 81.1 | 486.7 | (16.2) | (9.3) | 2,994.2 | 19,467.5 | 19,458.2 | 33,971.5 | 14,513.3 | 1,580.2 |
| 8 | 1,595.9 | 83.1 | 515.4 | 199.5 | 114.3 | 3,081.7 | 19,458.2 | 19,572.4 | 34,171.0 | 14,598.5 | 1,484.5 |
| 9 | 1,665.5 | 68.0 | 526.8 | 390.9 | 223.9 | 3,170.6 | 19,572.4 | 19,796.3 | 34,561.8 | 14,765.5 | 1,394.0 |
| 10 | 1,733.1 | 69.3 | 554.6 | 623.9 | 357.4 | 3,226.3 | 19,796.3 | 20,153.7 | 35,185.8 | 15,032.1 | 1,294.7 |

## O2 — Platform acceleration

Delayed implementations convert, Issuer synergies are delivered, and Banking and Capital Markets grow above their current recurring rates before fading.

**Period-1 bridge:**  
`1,413.9 + 2,578.1 − 1,424.8 − (−135.7) − 474.9 − 466.3 = 1,761.7`.

### Income schedule

| P / end date | Banking | CM | Corp. | Revenue | Adj. EBITDA % / amount | Cash costs | D&A | EBIT | Interest | Pretax | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 9,915.9 | 3,377.0 | 276.1 | 13,569.0 | 41.45% / 5,624.4 | 583.5 | 2,578.1 | 2,462.8 | 851.5 | 1,611.3 | 197.4 | 1,413.9 |
| 2 / 2028-11-15 | 10,461.2 | 3,562.8 | 248.5 | 14,272.5 | 42.20% / 6,023.0 | 542.4 | 2,569.1 | 2,911.6 | 852.7 | 2,058.9 | 288.2 | 1,770.6 |
| 3 / 2029-11-15 | 11,088.9 | 3,776.5 | 248.5 | 15,114.0 | 43.00% / 6,499.0 | 453.4 | 2,493.8 | 3,551.8 | 902.6 | 2,649.2 | 423.9 | 2,225.3 |
| 4 / 2030-11-15 | 11,698.8 | 3,984.3 | 251.0 | 15,934.1 | 44.00% / 7,011.0 | 318.7 | 2,469.8 | 4,222.5 | 906.7 | 3,315.8 | 596.8 | 2,719.0 |
| 5 / 2031-11-15 | 12,225.3 | 4,183.5 | 253.5 | 16,662.2 | 44.50% / 7,414.7 | 166.6 | 2,416.0 | 4,832.1 | 913.7 | 3,918.3 | 783.7 | 3,134.7 |
| 6 / 2032-11-15 | 12,714.3 | 4,371.7 | 256.1 | 17,342.0 | 44.50% / 7,717.2 | 86.7 | 2,341.2 | 5,289.3 | 921.9 | 4,367.4 | 939.0 | 3,428.4 |
| 7 / 2033-11-15 | 13,159.3 | 4,546.6 | 258.6 | 17,964.5 | 44.20% / 7,940.3 | — | 2,245.6 | 5,694.7 | 933.7 | 4,761.1 | 1,071.2 | 3,689.8 |
| 8 / 2034-11-15 | 13,554.0 | 4,705.7 | 261.2 | 18,521.0 | 43.80% / 8,112.2 | — | 2,176.2 | 5,936.0 | 950.9 | 4,985.0 | 1,146.6 | 3,838.5 |
| 9 / 2035-11-15 | 13,926.8 | 4,846.9 | 263.8 | 19,037.5 | 43.40% / 8,262.3 | — | 2,094.1 | 6,168.1 | 971.9 | 5,196.3 | 1,221.1 | 3,975.1 |
| 10 / 2036-11-15 | 14,275.0 | 4,968.1 | 266.4 | 19,509.5 | 43.00% / 8,389.1 | — | 2,048.5 | 6,340.6 | 987.6 | 5,353.0 | 1,284.7 | 4,068.3 |

### Owner cash and operating balance sheet

| P | Capex | WC | Other | Net investment | Net borrowing | Owner cash | Opening debt | Ending debt | Ending IC | Owner capital | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,424.8 | (135.7) | 474.9 | (814.1) | (466.3) | 1,761.7 | 20,769.0 | 20,302.7 | 35,445.9 | 15,143.2 | 1,608.0 |
| 2 | 1,498.6 | 142.7 | 499.5 | (428.2) | (245.3) | 1,953.6 | 20,302.7 | 20,057.4 | 35,017.7 | 14,960.3 | 1,627.5 |
| 3 | 1,511.4 | 226.7 | 529.0 | (226.7) | (129.9) | 2,322.2 | 20,057.4 | 19,927.6 | 34,791.0 | 14,863.4 | 1,765.8 |
| 4 | 1,561.5 | 239.0 | 557.7 | (111.5) | (63.9) | 2,766.6 | 19,927.6 | 19,863.7 | 34,679.4 | 14,815.7 | 1,920.2 |
| 5 | 1,599.6 | 199.9 | 549.9 | (66.6) | (38.2) | 3,163.1 | 19,863.7 | 19,825.5 | 34,612.8 | 14,787.3 | 2,003.8 |
| 6 | 1,664.8 | 173.4 | 572.3 | 69.4 | 39.7 | 3,398.8 | 19,825.5 | 19,865.2 | 34,682.2 | 14,816.9 | 1,965.2 |
| 7 | 1,760.5 | 143.7 | 610.8 | 269.5 | 154.3 | 3,574.7 | 19,865.2 | 20,019.6 | 34,951.6 | 14,932.0 | 1,886.6 |
| 8 | 1,833.6 | 111.1 | 629.7 | 398.2 | 228.1 | 3,668.4 | 20,019.6 | 20,247.7 | 35,349.8 | 15,102.2 | 1,767.1 |
| 9 | 1,903.7 | 95.2 | 666.3 | 571.1 | 327.1 | 3,731.1 | 20,247.7 | 20,574.8 | 35,920.9 | 15,346.1 | 1,640.5 |
| 10 | 1,990.0 | 97.5 | 682.8 | 721.9 | 413.5 | 3,759.9 | 20,574.8 | 20,988.3 | 36,642.8 | 15,654.5 | 1,508.9 |

## O3 — Recurring normalization

The approximately $400 million 2027 non-recurring/professional-services reset occurs, followed by contracted implementations and recurring SaaS growth.

**Period-1 bridge:**  
`1,317.0 + 2,561.3 − 1,455.9 − (−134.8) − 471.8 − 440.1 = 1,645.3`.

### Income schedule

| P / end date | Banking | CM | Corp. | Revenue | Adj. EBITDA % / amount | Cash costs | D&A | EBIT | Interest | Pretax | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 9,851.5 | 3,347.8 | 281.4 | 13,480.7 | 40.95% / 5,520.4 | 606.6 | 2,561.3 | 2,352.4 | 851.5 | 1,500.9 | 183.9 | 1,317.0 |
| 2 / 2028-11-15 | 10,166.8 | 3,481.8 | 253.2 | 13,901.7 | 41.20% / 5,727.5 | 556.1 | 2,502.3 | 2,669.1 | 853.8 | 1,815.3 | 254.1 | 1,561.2 |
| 3 / 2029-11-15 | 10,522.6 | 3,621.0 | 240.6 | 14,384.2 | 41.70% / 5,998.2 | 503.4 | 2,445.3 | 3,049.4 | 905.1 | 2,144.3 | 343.1 | 1,801.2 |
| 4 / 2030-11-15 | 10,890.9 | 3,747.8 | 240.6 | 14,879.2 | 42.20% / 6,279.0 | 372.0 | 2,380.7 | 3,526.4 | 909.6 | 2,616.8 | 471.0 | 2,145.8 |
| 5 / 2031-11-15 | 11,217.6 | 3,860.2 | 240.6 | 15,318.4 | 42.50% / 6,510.3 | 229.8 | 2,297.8 | 3,982.8 | 916.4 | 3,066.4 | 613.3 | 2,453.1 |
| 6 / 2032-11-15 | 11,526.1 | 3,976.0 | 240.6 | 15,742.7 | 42.50% / 6,690.6 | 125.9 | 2,204.0 | 4,360.7 | 924.3 | 3,436.4 | 738.8 | 2,697.6 |
| 7 / 2033-11-15 | 11,814.3 | 4,085.3 | 240.6 | 16,140.2 | 42.40% / 6,843.4 | 48.4 | 2,098.2 | 4,696.8 | 934.7 | 3,762.1 | 846.5 | 2,915.6 |
| 8 / 2034-11-15 | 12,109.6 | 4,187.5 | 240.6 | 16,537.7 | 42.30% / 6,995.4 | — | 1,984.5 | 5,010.9 | 949.0 | 4,061.9 | 934.2 | 3,127.6 |
| 9 / 2035-11-15 | 12,382.1 | 4,281.7 | 240.6 | 16,904.3 | 42.20% / 7,133.6 | — | 1,859.5 | 5,274.2 | 967.7 | 4,306.5 | 1,012.0 | 3,294.5 |
| 10 / 2036-11-15 | 12,629.7 | 4,367.3 | 240.6 | 17,237.6 | 42.00% / 7,239.8 | — | 1,809.9 | 5,429.8 | 981.6 | 4,448.2 | 1,067.6 | 3,380.7 |

### Owner cash and operating balance sheet

| P | Capex | WC | Other | Net investment | Net borrowing | Owner cash | Opening debt | Ending debt | Ending IC | Owner capital | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,455.9 | (134.8) | 471.8 | (768.4) | (440.1) | 1,645.3 | 20,769.0 | 20,328.9 | 35,491.6 | 15,162.7 | 1,501.7 |
| 2 | 1,501.4 | 139.0 | 486.6 | (375.3) | (215.0) | 1,721.5 | 20,328.9 | 20,113.9 | 35,116.3 | 15,002.4 | 1,434.2 |
| 3 | 1,510.3 | 215.8 | 503.4 | (215.8) | (123.6) | 1,893.4 | 20,113.9 | 19,990.3 | 34,900.5 | 14,910.2 | 1,439.8 |
| 4 | 1,517.7 | 223.2 | 520.8 | (119.0) | (68.2) | 2,196.6 | 19,990.3 | 19,922.1 | 34,781.5 | 14,859.3 | 1,524.6 |
| 5 | 1,531.8 | 183.8 | 505.5 | (76.6) | (43.9) | 2,485.8 | 19,922.1 | 19,878.2 | 34,704.9 | 14,826.6 | 1,574.7 |
| 6 | 1,542.8 | 157.4 | 519.5 | 15.7 | 9.0 | 2,690.8 | 19,878.2 | 19,887.3 | 34,720.6 | 14,833.3 | 1,555.9 |
| 7 | 1,581.7 | 129.1 | 548.8 | 161.4 | 92.4 | 2,846.7 | 19,887.3 | 19,979.7 | 34,882.0 | 14,902.3 | 1,502.4 |
| 8 | 1,637.2 | 99.2 | 562.3 | 314.2 | 180.0 | 2,993.4 | 19,979.7 | 20,159.7 | 35,196.2 | 15,036.5 | 1,441.9 |
| 9 | 1,690.4 | 84.5 | 591.7 | 507.1 | 290.5 | 3,077.8 | 20,159.7 | 20,450.2 | 35,703.4 | 15,253.2 | 1,353.2 |
| 10 | 1,723.8 | 69.0 | 603.3 | 586.1 | 335.7 | 3,130.3 | 20,450.2 | 20,785.9 | 36,289.4 | 15,503.6 | 1,256.2 |

## O4 — Captive stagnation

Switching costs keep customers but do not produce real growth; reliability and regulatory investment absorb most productivity gains.

**Period-1 bridge:**  
`1,209.5 + 2,544.6 − 1,473.2 − (−133.9) − 468.7 − 421.9 = 1,524.1`.

### Income schedule

| P / end date | Banking | CM | Corp. | Revenue | Adj. EBITDA % / amount | Cash costs | D&A | EBIT | Interest | Pretax | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 9,787.2 | 3,318.6 | 286.6 | 13,392.4 | 40.45% / 5,417.2 | 642.8 | 2,544.6 | 2,229.8 | 851.5 | 1,378.3 | 168.8 | 1,209.5 |
| 2 / 2028-11-15 | 9,885.0 | 3,368.4 | 257.9 | 13,511.4 | 40.00% / 5,404.6 | 608.0 | 2,432.1 | 2,364.5 | 854.6 | 1,509.9 | 211.4 | 1,298.5 |
| 3 / 2029-11-15 | 9,983.9 | 3,418.9 | 245.0 | 13,647.9 | 39.80% / 5,431.9 | 545.9 | 2,320.1 | 2,565.8 | 904.5 | 1,661.3 | 265.8 | 1,395.5 |
| 4 / 2030-11-15 | 10,083.7 | 3,453.1 | 245.0 | 13,781.9 | 39.80% / 5,485.2 | 482.4 | 2,205.1 | 2,797.7 | 906.7 | 1,891.0 | 340.4 | 1,550.6 |
| 5 / 2031-11-15 | 10,184.6 | 3,487.7 | 245.0 | 13,917.3 | 40.00% / 5,566.9 | 417.5 | 2,087.6 | 3,061.8 | 911.2 | 2,150.6 | 430.1 | 1,720.5 |
| 6 / 2032-11-15 | 10,286.4 | 3,522.5 | 245.0 | 14,054.0 | 40.00% / 5,621.6 | 351.3 | 1,967.6 | 3,302.7 | 917.4 | 2,385.3 | 512.8 | 1,872.4 |
| 7 / 2033-11-15 | 10,389.3 | 3,557.8 | 245.0 | 14,192.1 | 40.00% / 5,676.8 | 283.8 | 1,845.0 | 3,548.0 | 925.8 | 2,622.3 | 590.0 | 2,032.2 |
| 8 / 2034-11-15 | 10,493.2 | 3,593.4 | 245.0 | 14,331.5 | 40.00% / 5,732.6 | 215.0 | 1,719.8 | 3,797.9 | 937.2 | 2,860.7 | 658.0 | 2,202.7 |
| 9 / 2035-11-15 | 10,598.1 | 3,629.3 | 245.0 | 14,472.4 | 40.00% / 5,789.0 | 144.7 | 1,592.0 | 4,052.3 | 952.5 | 3,099.7 | 728.4 | 2,371.3 |
| 10 / 2036-11-15 | 10,704.1 | 3,665.6 | 245.0 | 14,614.7 | 40.00% / 5,845.9 | 73.1 | 1,534.5 | 4,238.3 | 962.1 | 3,276.2 | 786.3 | 2,489.9 |

### Owner cash and operating balance sheet

| P | Capex | WC | Other | Net investment | Net borrowing | Owner cash | Opening debt | Ending debt | Ending IC | Owner capital | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,473.2 | (133.9) | 468.7 | (736.6) | (421.9) | 1,524.1 | 20,769.0 | 20,347.1 | 35,523.4 | 15,176.3 | 1,391.2 |
| 2 | 1,486.3 | 40.5 | 472.9 | (432.4) | (247.6) | 1,483.2 | 20,347.1 | 20,099.5 | 35,091.1 | 14,991.6 | 1,235.7 |
| 3 | 1,501.3 | 40.9 | 477.7 | (300.3) | (172.0) | 1,523.8 | 20,099.5 | 19,927.5 | 34,790.8 | 14,863.3 | 1,158.7 |
| 4 | 1,488.4 | 27.6 | 482.4 | (206.7) | (118.4) | 1,639.0 | 19,927.5 | 19,809.1 | 34,584.1 | 14,775.0 | 1,137.5 |
| 5 | 1,461.3 | 27.8 | 459.3 | (139.2) | (79.7) | 1,779.9 | 19,809.1 | 19,729.3 | 34,444.9 | 14,715.6 | 1,127.6 |
| 6 | 1,447.6 | 14.1 | 449.7 | (56.2) | (32.2) | 1,896.5 | 19,729.3 | 19,697.1 | 34,388.7 | 14,691.5 | 1,096.6 |
| 7 | 1,461.8 | 14.2 | 425.8 | 56.8 | 32.5 | 2,008.0 | 19,697.1 | 19,729.7 | 34,445.5 | 14,715.8 | 1,059.7 |
| 8 | 1,490.5 | 14.3 | 415.6 | 200.6 | 114.9 | 2,117.0 | 19,729.7 | 19,844.6 | 34,646.1 | 14,801.5 | 1,019.8 |
| 9 | 1,519.6 | 14.5 | 405.2 | 347.3 | 198.9 | 2,222.9 | 19,844.6 | 20,043.5 | 34,993.4 | 14,949.9 | 977.4 |
| 10 | 1,534.5 | 14.6 | 409.2 | 423.8 | 242.8 | 2,308.8 | 20,043.5 | 20,286.3 | 35,417.3 | 15,131.0 | 926.6 |

## O5 — Core displacement

Banking declines for several years as deconversions, service weakness, regulatory changes, or cloud/API alternatives reduce lock-in. Capital Markets remains modestly positive.

**Period-1 bridge:**  
`958.3 + 2,511.0 − 1,585.9 − (−66.1) − 462.6 − 302.8 = 1,184.1`.

### Income schedule

| P / end date | Banking | CM | Corp. | Revenue | Adj. EBITDA % / amount | Cash costs | D&A | EBIT | Interest | Pretax | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 9,615.5 | 3,362.4 | 237.8 | 13,215.7 | 39.00% / 5,154.1 | 726.9 | 2,511.0 | 1,916.3 | 851.5 | 1,064.8 | 106.5 | 958.3 |
| 2 / 2028-11-15 | 9,375.2 | 3,396.1 | 214.0 | 12,985.2 | 37.50% / 4,869.5 | 714.2 | 2,402.3 | 1,753.0 | 859.6 | 893.4 | 107.2 | 786.2 |
| 3 / 2029-11-15 | 9,140.8 | 3,430.0 | 203.3 | 12,774.1 | 36.00% / 4,598.7 | 638.7 | 2,299.3 | 1,660.6 | 909.3 | 751.4 | 105.2 | 646.2 |
| 4 / 2030-11-15 | 8,958.0 | 3,481.5 | 203.3 | 12,642.7 | 35.00% / 4,425.0 | 568.9 | 2,149.3 | 1,706.8 | 909.4 | 797.4 | 127.6 | 669.8 |
| 5 / 2031-11-15 | 8,823.6 | 3,533.7 | 203.3 | 12,560.6 | 34.50% / 4,333.4 | 502.4 | 2,009.7 | 1,821.3 | 912.7 | 908.6 | 163.5 | 745.0 |
| 6 / 2032-11-15 | 8,735.4 | 3,586.7 | 203.3 | 12,525.3 | 34.50% / 4,321.2 | 438.4 | 1,878.8 | 2,004.1 | 917.9 | 1,086.1 | 217.2 | 868.9 |
| 7 / 2033-11-15 | 8,691.7 | 3,640.5 | 203.3 | 12,535.5 | 34.50% / 4,324.7 | 376.1 | 1,755.0 | 2,193.7 | 924.8 | 1,268.9 | 272.8 | 996.1 |
| 8 / 2034-11-15 | 8,691.7 | 3,695.1 | 203.3 | 12,590.1 | 34.70% / 4,368.8 | 314.8 | 1,636.7 | 2,417.3 | 933.9 | 1,483.4 | 333.8 | 1,149.6 |
| 9 / 2035-11-15 | 8,735.1 | 3,750.5 | 203.3 | 12,689.0 | 35.00% / 4,441.1 | 253.8 | 1,522.7 | 2,664.7 | 945.2 | 1,719.5 | 404.1 | 1,315.4 |
| 10 / 2036-11-15 | 8,822.5 | 3,806.8 | 203.3 | 12,832.6 | 35.00% / 4,491.4 | 192.5 | 1,411.6 | 2,887.3 | 948.6 | 1,938.7 | 465.3 | 1,473.4 |

### Owner cash and operating balance sheet

| P | Capex | WC | Other | Net investment | Net borrowing | Owner cash | Opening debt | Ending debt | Ending IC | Owner capital | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,585.9 | (66.1) | 462.6 | (528.6) | (302.8) | 1,184.1 | 20,769.0 | 20,466.2 | 35,731.4 | 15,265.2 | 1,080.8 |
| 2 | 1,558.2 | (64.9) | 454.5 | (454.5) | (260.3) | 980.4 | 20,466.2 | 20,205.9 | 35,276.9 | 15,071.0 | 816.7 |
| 3 | 1,532.9 | (63.9) | 447.1 | (383.2) | (219.5) | 809.9 | 20,205.9 | 19,986.4 | 34,893.7 | 14,907.3 | 615.8 |
| 4 | 1,491.8 | (37.9) | 442.5 | (252.9) | (144.8) | 777.8 | 19,986.4 | 19,841.6 | 34,640.8 | 14,799.2 | 539.9 |
| 5 | 1,444.5 | (25.1) | 414.5 | (175.8) | (100.7) | 820.2 | 19,841.6 | 19,740.8 | 34,465.0 | 14,724.1 | 519.6 |
| 6 | 1,402.8 | (12.5) | 375.8 | (112.7) | (64.6) | 917.0 | 19,740.8 | 19,676.3 | 34,352.2 | 14,676.0 | 530.2 |
| 7 | 1,378.9 | — | 351.0 | (25.1) | (14.4) | 1,006.8 | 19,676.3 | 19,661.9 | 34,327.2 | 14,665.3 | 531.4 |
| 8 | 1,359.7 | — | 327.3 | 50.4 | 28.8 | 1,128.1 | 19,661.9 | 19,690.8 | 34,377.5 | 14,686.8 | 543.4 |
| 9 | 1,332.3 | — | 317.2 | 126.9 | 72.7 | 1,261.2 | 19,690.8 | 19,763.4 | 34,504.4 | 14,741.0 | 554.5 |
| 10 | 1,308.9 | — | 320.8 | 218.2 | 125.0 | 1,380.2 | 19,763.4 | 19,888.4 | 34,722.6 | 14,834.2 | 553.9 |

## O6 — Funding failure

The operating shock culminates in restructuring at the end of period 2. There is no going-concern terminal value. Common recovery is **zero** `[J]` because funded debt claims materially exceed the modeled pre-event cash capacity; no filing supports a positive common recovery in a default mechanism.

**Event-year bridge:**  
`(1,834.2) NI + 2,141.1 D&A − 951.6 capex − (−237.9 WC release) − 178.4 other − 1,784.3 debt repayment = (2,369.5)`.

| P / end date | Banking | CM | Corp. | Revenue | EBITDA % / amount | Cash costs | D&A | EBIT | Opening debt | Interest | Pretax | Tax | NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 9,787.2 | 3,318.6 | 286.6 | 13,392.4 | 36% / 4,821.3 | 937.5 | 2,544.6 | 1,339.2 | 20,769.0 | 1,038.4 | 300.8 | 30.1 | 270.7 |
| 2 / 2028-11-15 | 8,612.7 | 3,053.2 | 229.3 | 11,895.1 | 25% / 2,973.8 | 1,189.5 | 2,141.1 | (356.9) | 19,697.6 | 1,477.3 | (1,834.2) | — | (1,834.2) |

| P | Capex | WC | Other | Net investment | Net borrowing | Owner cash | Ending debt | Ending IC | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,339.2 | (133.9) | 334.8 | (1,004.4) | (1,071.4) | 203.7 | 19,697.6 | 35,255.6 | 186.0 |
| 2 | 951.6 | (237.9) | 178.4 | (1,249.0) | (1,784.3) | (2,369.5) | 17,913.3 | 34,006.6 | (1,974.0) |

Unfloored value is **negative $1,788.0 million, or $(3.46) per share**. The common-equity floor therefore binds and reported value is **$0**. Setting net borrowing mechanically to zero produces $1.18 per share, but that sensitivity is not economically distributable under the retained restructuring mechanism.

## Terminal schedules and valuation

Terminal figures are the period-11 amounts used in the Gordon calculation. Terminal owner cash uses the same financing share as the explicit period.

| ID | Terminal revenue | EBITDA margin | D&A | Capex | WC | Other reinvestment | Net investment | Net borrowing | Terminal owner cash | Reinvestment rate | `g / reinvestment rate` | Terminal IC | BS ROIC | PV of terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 17,678.1 | 42.0% | 1,767.8 | 1,767.8 | 70.7 | 565.7 | 636.4 | 364.5 | 3,292.2 | 14.80% | **13.51%** | 35,822.2 | **12.00%** | 17,476.2 |
| O2 | 19,997.2 | 43.0% | 2,099.7 | 2,039.7 | 100.0 | 699.9 | 739.9 | 423.8 | 3,857.6 | 14.98% | **16.69%** | 37,382.7 | **13.21%** | 21,927.4 |
| O3 | 17,582.4 | 42.0% | 1,846.1 | 1,758.2 | 70.3 | 615.4 | 597.8 | 342.4 | 3,195.6 | 14.20% | **14.08%** | 36,887.2 | **11.41%** | 16,963.1 |
| O4 | 14,760.8 | 40.0% | 1,549.9 | 1,549.9 | 14.8 | 413.3 | 428.1 | 245.2 | 2,330.4 | 13.16% | **7.60%** | 35,845.3 | **9.08%** | 10,925.2 |
| O5 | 12,832.6 | 35.0% | 1,411.6 | 1,308.9 | — | 320.8 | 218.2 | 125.0 | 1,375.6 | 9.94% | **0%** | 34,940.7 | **6.28%** | 5,774.7 |
| O6 | No terminal | — | — | — | — | — | — | — | Zero recovery | — | — | — | — | — |

O1–O3’s terminal returns on new capital exceed the 9.56% hurdle. The support is the research-stage structural **switching-cost and lock-in** moat in both Banking and Capital Markets: record-of-account conversion, historical data migration, integrations, testing, retraining, regulatory validation, and operational risk preserve retained demand beyond period 10. This credit is limited:

- Terminal growth is only 2%–2.5%, below CBO’s projected nominal-GDP range.
- Terminal capex remains 10%–10.2% of revenue rather than fading to an unusually low level.
- O4 receives no terminal excess-return credit: RONC is 7.60%, below `r`.
- O5 assumes no terminal growth and a 6.28% balance-sheet return.
- Network and proprietary-data advantages classified as outcome-dependent do not independently support terminal excess return.

### Valuation and sensitivities

| ID | PV explicit owner cash plus terminal | Excess assets | Equity PV | Per share | `r − 100 bp` | `r + 100 bp` | Hold period-5 operating ratios through P10 and terminal |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 32,395.6 | 240 | 32,635.6 | **63.19** | 73.59 | 55.25 | 61.58 |
| O2 | 39,621.0 | 240 | 39,861.0 | **77.18** | 90.71 | 67.03 | 79.49 |
| O3 | 31,547.7 | 240 | 31,787.7 | **61.55** | 71.63 | 53.85 | 57.70 |
| O4 | 22,055.8 | 240 | 22,295.8 | **43.17** | 49.33 | 38.33 | 37.50 |
| O5 | 12,060.9 | 240 | 12,300.9 | **23.82** | 26.89 | 21.35 | 16.97 |
| O6 | (1,788.0) | unavailable | (1,788.0) unfloored | **0.00 floored** | 0.00 | 0.00 | 0.00 |

The period-5 sensitivity freezes segment growth, adjusted EBITDA margin, integration cash cost, D&A, capex, working capital, and other-reinvestment ratios at period-5 levels for periods 6–10 and the terminal calculation; the outcome terminal-growth rate remains unchanged.

The sensitivities do not change any outcome probability. The output is a scenario value, not a statistical expectation.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Portfolio separation | 15% | **$63.19** |
| O2 | Platform acceleration | 17% | **$77.18** |
| O3 | Recurring normalization | 38% | **$61.55** |
| O4 | Captive stagnation | 20% | **$43.17** |
| O5 | Core displacement | 8% | **$23.82** |
| O6 | Funding failure | 2% | **$0.00** |
| **Probability-weighted total** |  | **100%** | **$56.53** |