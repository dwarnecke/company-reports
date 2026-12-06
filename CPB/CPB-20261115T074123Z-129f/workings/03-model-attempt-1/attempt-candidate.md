**Constants —** `r = 0.0515` U.S. Treasury 10-year nominal par yield (5.15%, November 13, 2026, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 0.0441` Damodaran implied U.S. ERP, trailing-12-month adjusted payout (4.41%, November 1, 2026, [Implied ERP data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)) `= 0.0956`, without intermediate rounding; valuation date November 15, 2026; diluted shares 308 million; excess assets $177 million; `L = $7,137m debt / $10,899m invested capital = 65.4830718415%`; schedules are USD millions except per-share values and ratios.

# CPB model stage

The probability-weighted scenario value is **$20.61 per share**. This is a scenario value, not a statistical expectation, and does not use CPB’s market quotation, analyst estimates, price targets or a reverse DCF.

The reproducible calculation is [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/CPB/CPB-20261115T074123Z-129f/workings/03-model-dcf.ps1). It uses PowerShell decimal arithmetic and a repeated decimal discount accumulator. Its arithmetic check gives `100 / 1.10 = 90.909090909`.

## Evidence and conventions

- **Sourced fact (S):** directly reported by the source.
- **Derived amount (D):** calculated from sourced inputs in the model script.
- **Judgment (J):** an outcome-specific forecast assumption selected from primary evidence.
- Displayed schedules are rounded; the valuation uses unrounded decimal results.

Primary sources:

- **S1:** U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 13, 2026 row, 10-year column. Retrieved November 15, 2026, approximately 02:10 CST.
- **S2:** Aswath Damodaran, NYU Stern, [Implied Equity Risk Premium data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), November 1, 2026 monthly observation, trailing-12-month adjusted-payout measure. Retrieved November 15, 2026, approximately 02:10 CST.
- **S3:** The Campbell’s Company, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm), filed September 24, 2026; financial statements pp. 42–45; Notes 3, 8, 9 and 14, pp. 50–75; cost-savings, debt and segment disclosures. Retrieved November 15, 2026, approximately 01:55 CST.
- **S4:** Campbell’s [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/16732/000001673225000112/cpb-20250803.htm), [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/16732/000001673224000130/cpb-20240728.htm), [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/16732/000001673223000109/cpb-20230730.htm) and [FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/16732/000001673222000093/cpb-20220731.htm), consolidated earnings and cash-flow statements and segment notes. Retrieved November 15, 2026, approximately 01:55 CST.
- **S5:** The Campbell’s Company, [FY2026 fourth-quarter presentation](https://investor.thecampbellscompany.com/static-files/696e0071-dbef-40a4-85ec-5630006e8a0d), pp. 9–12, 26–27 and 36; FY2027 guidance, segment trends, savings and capital allocation. Retrieved November 15, 2026.
- **S6:** The Campbell’s Company, [FY2026 fourth-quarter earnings release](https://www.sec.gov/Archives/edgar/data/16732/000001673226000020/exhibit991-q42026.htm), “Fiscal 2027 Guidance” and financial tables. Retrieved November 15, 2026.
- **S7:** The Campbell’s Company, [prepared remarks](https://investor.thecampbellscompany.com/static-files/a16fcf63-c781-48b6-b360-21d519970027), pp. 4–12, and [earnings-call Q&A](https://investor.thecampbellscompany.com/static-files/ad3ea152-741b-475f-a3d7-aa57287f8d3c), pp. 2–16. Retrieved November 15, 2026.
- **S8:** The Campbell’s Company, [8.5% junior subordinated notes prospectus](https://www.sec.gov/Archives/edgar/data/16732/000119312526412539/d120599d424b2.htm), pp. S-1 and S-11, and [September 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/16732/000001673226000023/cpb-20260916.htm), Item 1.01, revolving-facility extension. Retrieved November 15, 2026.
- **S9:** The Campbell’s Company, [Form 10-Q for the nine months ended May 3, 2026](https://www.sec.gov/Archives/edgar/data/16732/000001673226000012/cpb-20260503.htm), consolidated cash flows. Retrieved November 15, 2026.

## Important carry-forward correction

The weigh-stage owner-cash margins and discretionary debt-repayment percentages were preliminary sizing sketches. The detailed schedules supersede them because the model policy requires:

\[
\text{Net borrowing}_t=L(\text{capex}-\text{D\&A}+\Delta WC+\text{other reinvestment})
\]

Absent primary evidence that lenders provide a different share, this rule applies even when net investment is negative. Consequently:

- O1 ends period 10 with $7,808 million debt and 3.53× debt/EBITDA, rather than the earlier sketch’s 1.5%-of-sales annual debt repayment.
- O2 ends with $7,238 million debt and 4.41× debt/EBITDA, rather than 1.2%-of-sales repayment.
- O3’s net disinvestment mechanically reduces debt to $6,668 million, rather than holding it exactly flat.
- O4 receives no new net borrowing because loss of refinancing access is part of that outcome’s defining mechanism.

The outcome mechanisms and probabilities remain unchanged.

## Period 1 construction

Period 1 is November 15, 2026 through November 15, 2027. It comprises approximately 2.5 months of FY2027 Q2, FY2027 Q3 and Q4, FY2028 Q1, and 0.5 month of FY2028 Q2. The following time-apportioned total-revenue bridge reconciles exactly to each period-1 schedule. Fiscal-year outcome estimates and monthly allocation are judgments.

| Outcome | FY2027 estimate | Remaining Q2 | Q3 | Q4 | FY2028 annual run | FY2028 Q1 | First 0.5 month Q2 | Period 1 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $9,549.1 | $1,989.4 | $2,387.3 | $2,387.3 | $9,730.1 | $2,432.5 | $405.4 | **$9,601.9** |
| O2 | 9,451.7 | 1,969.1 | 2,362.9 | 2,362.9 | 9,472.7 | 2,368.2 | 394.7 | **9,457.8** |
| O3 | 9,354.2 | 1,948.8 | 2,338.6 | 2,338.6 | 9,237.4 | 2,309.3 | 384.9 | **9,320.2** |
| O4 | 9,200.0 | 1,916.7 | 2,300.0 | 2,300.0 | 9,147.1 | 2,286.8 | 381.1 | **9,184.6** |

The FY2027 guide implies revenue of $9,354.2–$9,549.1 million and adjusted EBIT of $1,039.3–$1,098.3 million, with midpoint adjusted margin of 11.31%. The Q4 annualized diagnostics are $8,548 million revenue, 11.32% adjusted EBIT margin, $256 million capex and $428 million D&A. These are diagnostics, not independent forecast estimates. [S3, S5, S6, S9]

# O1 — Brand Renewal

**Summary:** Rao’s and cooking retain positive demand, Snacks stabilizes and recovers, and savings exceed inflation and recurring restructuring. Period-10 revenue is $11,741.9 million and owner cash is $919.1 million. Value is **$32.38 per share**, or **$29.31** with net borrowing set to zero.

### Period-1 comparison

The modeled margin includes economic restructuring and unallocated costs; management’s comparison is adjusted EBIT.

| Line | O1 model | FY2027 guidance | Latest-quarter annualized run rate | Management target or contract |
|---|---:|---:|---:|---|
| Revenue | $9,601.9 | $9,354.2–$9,549.1 | $8,548.0 | 4%–5% pricing across about 60% of the portfolio and 1.5× assumed elasticity; no signed revenue contract. [S7, pp. 3, 15–16] |
| EBIT margin | 10.25% | 11.31% adjusted midpoint | 11.32% adjusted | More than $100 million FY2027 savings and more than 4% productivity. [S5, p. 27] |
| Capex | $307.3 | Approximately $300 | $256.0 | Approximately $300; no signed capex contract. |
| D&A | $408.1 | Not guided | $428.0 | None disclosed. |
| Tax | 24.0% | Approximately 24% | 23.6% adjusted | Approximately 24%. |

### Income schedule

| Period | End date | M&B revenue / margin | Snacks revenue / margin | Corporate | Restructuring | EBIT | Interest | Tax | NCI | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | $5,957.6 / 15.5% | $3,644.3 / 8.0% | $144.0 | $86.4 | $984.5 | $347.6 | $152.9 | $20.0 | $464.1 |
| 2 | 2028-11-15 | 6,136.4 / 16.5% | 3,680.7 / 10.0% | 147.3 | 58.9 | 1,174.4 | 355.6 | 196.5 | 21.0 | 601.3 |
| 3 | 2029-11-15 | 6,320.5 / 17.3% | 3,754.3 / 12.0% | 149.1 | 40.3 | 1,354.6 | 362.1 | 238.2 | 22.0 | 732.3 |
| 4 | 2030-11-15 | 6,497.4 / 18.0% | 3,848.2 / 13.0% | 150.0 | 20.7 | 1,499.1 | 370.0 | 271.0 | 23.0 | 835.1 |
| 5 | 2031-11-15 | 6,659.9 / 18.3% | 3,944.4 / 14.0% | 148.5 | 10.6 | 1,611.9 | 372.3 | 297.5 | 24.0 | 918.1 |
| 6 | 2032-11-15 | 6,819.7 / 18.3% | 4,031.2 / 14.0% | 151.9 | 10.9 | 1,649.6 | 376.2 | 305.6 | 25.0 | 942.8 |
| 7 | 2033-11-15 | 6,976.6 / 18.2% | 4,111.8 / 13.9% | 155.2 | 11.1 | 1,674.9 | 380.7 | 310.6 | 25.0 | 958.6 |
| 8 | 2034-11-15 | 7,130.0 / 18.1% | 4,185.8 / 13.8% | 158.4 | 11.3 | 1,698.4 | 385.9 | 315.0 | 26.0 | 971.5 |
| 9 | 2035-11-15 | 7,279.8 / 18.0% | 4,252.8 / 13.6% | 161.5 | 11.5 | 1,715.7 | 391.9 | 317.7 | 26.0 | 980.1 |
| 10 | 2036-11-15 | 7,425.4 / 18.0% | 4,316.6 / 13.5% | 164.4 | 11.7 | 1,743.2 | 398.6 | 322.7 | 27.0 | 994.9 |

### Owner cash and operating balance sheet

`IC` is invested capital; equity funding is `IC − debt`. Working-capital investment is a cash-flow amount, not the ending balance.

| Period | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Debt end | IC end | Operating NWC end | Equity funding | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $408.1 | $307.3 | $48.0 | $14.4 | $(38.4) | $(25.2) | $477.3 | $7,111.8 | $10,860.6 | $133.0 | $3,748.7 | 0.912742 | $435.7 |
| 2 | 412.3 | 343.6 | 39.3 | 11.8 | (17.7) | (11.6) | 607.4 | 7,100.3 | 10,842.9 | 172.3 | 3,742.6 | 0.833098 | 506.0 |
| 3 | 421.1 | 403.0 | 30.2 | 10.1 | 22.2 | 14.5 | 724.6 | 7,114.8 | 10,865.1 | 202.5 | 3,750.3 | 0.760403 | 551.0 |
| 4 | 429.3 | 465.6 | 20.7 | 10.3 | 67.2 | 44.0 | 811.9 | 7,158.8 | 10,932.3 | 223.2 | 3,773.5 | 0.694052 | 563.5 |
| 5 | 434.8 | 530.2 | 10.6 | 10.6 | 116.6 | 76.4 | 877.9 | 7,235.2 | 11,049.0 | 233.8 | 3,813.8 | 0.633490 | 556.1 |
| 6 | 442.7 | 558.8 | 5.4 | 10.9 | 132.4 | 86.7 | 897.1 | 7,321.9 | 11,181.4 | 239.2 | 3,859.5 | 0.578213 | 518.7 |
| 7 | 450.2 | 587.7 | 4.4 | 11.1 | 153.0 | 100.2 | 905.8 | 7,422.1 | 11,334.4 | 243.7 | 3,912.3 | 0.527759 | 478.0 |
| 8 | 457.2 | 616.7 | 3.4 | 11.3 | 174.3 | 114.1 | 911.3 | 7,536.2 | 11,508.6 | 247.1 | 3,972.4 | 0.481708 | 439.0 |
| 9 | 463.6 | 645.8 | 2.3 | 11.5 | 196.1 | 128.4 | 912.5 | 7,664.6 | 11,704.7 | 249.4 | 4,040.1 | 0.439675 | 401.2 |
| 10 | 469.7 | 675.2 | 2.3 | 11.7 | 219.6 | 143.8 | 919.1 | 7,808.4 | 11,924.3 | 251.7 | 4,115.9 | 0.401310 | 368.9 |

### Terminal year and value

| Terminal item | Amount |
|---|---:|
| Revenue / growth | $11,976.8 / 2.0% |
| EBIT / margin | $1,778.0 / 14.85% |
| Common NI / margin | $1,015.7 / 8.48% |
| D&A | $479.1 |
| Capex | $690.0 |
| WC investment | $2.3 |
| Other reinvestment | $12.0 |
| Net investment | $225.2 |
| Net borrowing | $147.5 |
| Owner cash / margin | $938.0 / 7.83% |
| Reinvestment rate | 16.67% |
| Implied return on new capital | 12.00% |
| Balance-sheet return cross-check | 11.76% |
| Historical reported ROIC comparison | 6.06% |
| Terminal value / PV | $12,407.2 / $4,979.1 |

Owner-cash bridge:

\[
1{,}015.7+479.1-690.0-2.3-12.0+147.5=\mathbf{938.0}
\]

Valuation:

| Component | Value |
|---|---:|
| PV periods 1–10 | $4,818.1 |
| PV terminal | 4,979.1 |
| Excess assets | 177.0 |
| Equity value | **$9,974.3** |
| Per share | **$32.38** |
| Net borrowing set to zero | **$29.31** |
| `r − 100 bp` | $37.42 |
| `r + 100 bp` | $28.53 |
| Period-5 ratios held thereafter | $34.59 |

The 12% terminal return exceeds `r`. It is supported only in O1 by the research-stage structural Rao’s and Campbell/Swanson brand positions in Meals & Beverages and by the structural DSD network plus outcome-dependent Goldfish/Pepperidge brand position in Snacks. La Regina’s time-boxed contractual position is not used to support terminal excess returns because its call-right horizon reaches approximately period 10.

# O2 — Portfolio Reset

**Summary:** Meals grows modestly while weaker Snacks volume contracts and the network is simplified. Savings largely defend rather than expand margins. Period-10 revenue is $9,987.9 million and owner cash is $589.8 million. Value is **$20.43 per share**, or **$19.47** with net borrowing set to zero.

### Period-1 comparison

| Line | O2 model | FY2027 guidance | Latest-quarter annualized run rate | Management target or contract |
|---|---:|---:|---:|---|
| Revenue | $9,457.8 | $9,354.2–$9,549.1 | $8,548.0 | Core-SKU focus and narrower assortment; no signed revenue contract. [S7, pp. 7–8, 13–16] |
| EBIT margin | 9.51% | 11.31% adjusted midpoint | 11.32% adjusted | More than $100 million savings, offset by inflation and volume deleverage. |
| Capex | $302.6 | Approximately $300 | $256.0 | Network and environmental spending remains within the guide. |
| D&A | $406.7 | Not guided | $428.0 | None disclosed. |
| Tax | 24.0% | Approximately 24% | 23.6% adjusted | Approximately 24%. |

### Income schedule

| Period | End date | M&B revenue / margin | Snacks revenue / margin | Corporate | Restructuring | EBIT | Interest | Tax | NCI | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | $5,928.0 / 15.0% | $3,529.8 / 7.0% | $141.9 | $94.6 | $899.8 | $347.6 | $132.5 | $20.0 | $399.7 |
| 2 | 2028-11-15 | 6,016.9 / 15.5% | 3,423.9 / 7.5% | 141.6 | 85.0 | 962.8 | 353.9 | 146.1 | 20.0 | 442.8 |
| 3 | 2029-11-15 | 6,107.2 / 16.0% | 3,355.4 / 8.0% | 141.9 | 66.2 | 1,037.4 | 365.7 | 161.2 | 20.0 | 490.5 |
| 4 | 2030-11-15 | 6,198.8 / 16.3% | 3,321.9 / 8.5% | 140.9 | 47.6 | 1,104.3 | 367.6 | 176.8 | 20.0 | 539.8 |
| 5 | 2031-11-15 | 6,279.4 / 16.5% | 3,321.9 / 9.0% | 139.2 | 28.8 | 1,167.0 | 367.5 | 191.9 | 20.0 | 587.6 |
| 6 | 2032-11-15 | 6,354.7 / 16.5% | 3,321.9 / 9.0% | 140.3 | 29.0 | 1,178.2 | 368.3 | 194.4 | 20.0 | 595.5 |
| 7 | 2033-11-15 | 6,424.6 / 16.5% | 3,328.5 / 9.0% | 141.4 | 29.3 | 1,188.9 | 369.7 | 196.6 | 20.0 | 602.7 |
| 8 | 2034-11-15 | 6,488.9 / 16.5% | 3,338.5 / 9.0% | 142.5 | 29.5 | 1,199.1 | 371.7 | 198.6 | 20.0 | 608.9 |
| 9 | 2035-11-15 | 6,553.8 / 16.5% | 3,351.9 / 9.0% | 143.6 | 29.7 | 1,209.7 | 374.1 | 200.5 | 20.0 | 615.0 |
| 10 | 2036-11-15 | 6,619.3 / 16.5% | 3,368.6 / 9.0% | 144.8 | 30.0 | 1,220.6 | 376.9 | 202.5 | 20.0 | 621.2 |

### Owner cash and operating balance sheet

| Period | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Debt end | IC end | Operating NWC end | Equity funding | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $406.7 | $302.6 | $0.0 | $14.2 | $(89.8) | $(58.8) | $430.7 | $7,078.2 | $10,809.2 | $85.0 | $3,731.0 | 0.912742 | $393.2 |
| 2 | 406.0 | 302.1 | 18.9 | 14.2 | (70.8) | (46.4) | 467.2 | 7,031.8 | 10,738.3 | 103.9 | 3,706.5 | 0.833098 | 389.2 |
| 3 | 406.9 | 331.2 | 18.9 | 11.4 | (45.4) | (29.7) | 506.2 | 7,002.1 | 10,692.9 | 122.8 | 3,690.9 | 0.760403 | 384.9 |
| 4 | 407.5 | 380.8 | 14.3 | 9.5 | (2.9) | (1.9) | 540.8 | 7,000.2 | 10,690.1 | 137.1 | 3,689.9 | 0.694052 | 375.4 |
| 5 | 408.1 | 412.9 | 9.6 | 9.6 | 24.0 | 15.7 | 579.4 | 7,015.9 | 10,714.1 | 146.7 | 3,698.2 | 0.633490 | 367.0 |
| 6 | 411.3 | 435.4 | 4.8 | 9.7 | 38.7 | 25.3 | 582.1 | 7,041.2 | 10,752.8 | 151.5 | 3,711.5 | 0.578213 | 336.6 |
| 7 | 412.6 | 458.4 | 3.9 | 9.8 | 59.5 | 39.0 | 582.1 | 7,080.2 | 10,812.3 | 155.4 | 3,732.1 | 0.527759 | 307.2 |
| 8 | 414.7 | 471.7 | 2.9 | 9.8 | 69.8 | 45.7 | 584.8 | 7,125.9 | 10,882.0 | 158.4 | 3,756.1 | 0.481708 | 281.7 |
| 9 | 417.0 | 485.4 | 2.0 | 9.9 | 80.2 | 52.5 | 587.3 | 7,178.4 | 10,962.3 | 160.4 | 3,783.8 | 0.439675 | 258.2 |
| 10 | 419.5 | 499.4 | 1.0 | 10.0 | 90.9 | 59.5 | 589.8 | 7,238.0 | 11,053.2 | 161.4 | 3,815.2 | 0.401310 | 236.7 |

### Terminal year and value

| Terminal item | Amount |
|---|---:|
| Revenue / growth | $10,087.8 / 1.0% |
| EBIT / margin | $1,232.8 / 12.22% |
| Common NI / margin | $628.1 / 6.23% |
| D&A | $423.7 |
| Capex | $510.6 |
| WC investment | $1.0 |
| Other reinvestment | $10.1 |
| Net investment | $98.0 |
| Net borrowing | $64.2 |
| Owner cash / margin | $594.3 / 5.89% |
| Reinvestment rate | 10.46% |
| Implied return on new capital | 9.56% |
| Balance-sheet return cross-check | 9.47% |
| Historical reported ROIC comparison | 6.06% |
| Terminal value / PV | $6,942.6 / $2,786.1 |

Owner-cash bridge:

\[
628.1+423.7-510.6-1.0-10.1+64.2=\mathbf{594.3}
\]

Valuation:

| Component | Value |
|---|---:|
| PV periods 1–10 | $3,330.1 |
| PV terminal | 2,786.1 |
| Excess assets | 177.0 |
| Equity value | **$6,293.3** |
| Per share | **$20.43** |
| Net borrowing set to zero | **$19.47** |
| `r − 100 bp` | $23.13 |
| `r + 100 bp` | $18.30 |
| Period-5 ratios held thereafter | $21.19 |

O2’s terminal return is set equal to `r`, so no perpetual excess return or terminal moat premium is assumed.

# O3 — Elasticity Trap

**Summary:** pricing, promotion and private-label or branded affordability actions sustain volume pressure. Meals weakens and Snacks contracts more sharply; savings are absorbed by deleverage and restructuring. Period-10 revenue is $8,729.2 million and owner cash is $289.2 million. Value is **$9.33 per share**, or **$9.95** with net borrowing set to zero.

The zero-borrowing value is higher because the policy’s base calculation applies `L` to negative net investment, requiring debt repayment. Removing that repayment initially releases more owner cash, although the resulting higher debt also increases subsequent interest.

### Period-1 comparison

| Line | O3 model | FY2027 guidance | Latest-quarter annualized run rate | Management target or contract |
|---|---:|---:|---:|---|
| Revenue | $9,320.2 | $9,354.2–$9,549.1 | $8,548.0 | Pricing elasticity and competitive response prevent realization of the guide’s midpoint. |
| EBIT margin | 7.41% | 11.31% adjusted midpoint | 11.32% adjusted | Savings are absorbed by fixed-cost deleverage, promotion and recurring restructuring. |
| Capex | $270.3 | Approximately $300 | $256.0 | Maintenance and committed projects continue, but discretionary work is reduced. |
| D&A | $410.1 | Not guided | $428.0 | None disclosed. |
| Tax | 24.0% | Approximately 24% | 23.6% adjusted | Approximately 24% while pretax income remains positive. |

### Income schedule

| Period | End date | M&B revenue / margin | Snacks revenue / margin | Corporate | Restructuring | EBIT | Interest | Tax | NCI | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | $5,809.4 / 14.0% | $3,510.7 / 5.0% | $158.4 | $139.8 | $690.6 | $347.6 | $82.3 | $18.0 | $242.7 |
| 2 | 2028-11-15 | 5,722.3 / 13.8% | 3,335.2 / 4.0% | 163.0 | 163.0 | 597.0 | 368.9 | 54.7 | 17.0 | 156.3 |
| 3 | 2029-11-15 | 5,665.1 / 13.8% | 3,201.8 / 3.5% | 159.6 | 159.6 | 574.6 | 380.6 | 46.6 | 16.0 | 131.5 |
| 4 | 2030-11-15 | 5,636.8 / 14.0% | 3,105.7 / 3.5% | 157.4 | 131.1 | 609.3 | 393.2 | 51.9 | 15.0 | 149.2 |
| 5 | 2031-11-15 | 5,636.8 / 14.2% | 3,043.6 / 4.0% | 156.2 | 104.2 | 661.8 | 406.4 | 61.3 | 14.0 | 180.1 |
| 6 | 2032-11-15 | 5,636.8 / 14.3% | 3,013.2 / 4.5% | 155.7 | 86.5 | 699.5 | 403.7 | 71.0 | 13.0 | 211.8 |
| 7 | 2033-11-15 | 5,648.0 / 14.4% | 3,013.2 / 5.0% | 155.9 | 69.3 | 738.8 | 402.1 | 80.8 | 12.0 | 243.9 |
| 8 | 2034-11-15 | 5,665.0 / 14.5% | 3,013.2 / 5.5% | 156.2 | 52.1 | 778.9 | 401.1 | 90.7 | 11.0 | 276.1 |
| 9 | 2035-11-15 | 5,687.6 / 14.5% | 3,013.2 / 5.5% | 156.6 | 43.5 | 790.3 | 400.4 | 93.6 | 10.0 | 286.3 |
| 10 | 2036-11-15 | 5,716.1 / 14.5% | 3,013.2 / 5.5% | 157.1 | 43.6 | 793.8 | 400.1 | 94.5 | 10.0 | 289.2 |

### Owner cash and operating balance sheet

| Period | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Debt end | IC end | Operating NWC end | Equity funding | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $410.1 | $270.3 | $(46.6) | $18.6 | $(167.8) | $(109.9) | $300.6 | $7,027.1 | $10,731.2 | $38.4 | $3,704.1 | 0.912742 | $274.4 |
| 2 | 398.5 | 253.6 | (45.3) | 27.2 | (163.0) | (106.8) | 212.6 | 6,920.4 | 10,568.2 | (6.9) | 3,647.8 | 0.833098 | 177.1 |
| 3 | 390.1 | 266.0 | (26.6) | 26.6 | (124.1) | (81.3) | 174.3 | 6,839.1 | 10,444.1 | (33.5) | 3,605.0 | 0.760403 | 132.5 |
| 4 | 384.7 | 279.8 | (17.5) | 21.9 | (100.5) | (65.8) | 183.9 | 6,773.3 | 10,343.5 | (51.0) | 3,570.3 | 0.694052 | 127.7 |
| 5 | 381.9 | 303.8 | (8.7) | 17.4 | (69.4) | (45.5) | 204.0 | 6,727.8 | 10,274.1 | (59.7) | 3,546.3 | 0.633490 | 129.3 |
| 6 | 380.6 | 328.7 | 0.0 | 13.0 | (38.9) | (25.5) | 225.2 | 6,702.3 | 10,235.2 | (59.7) | 3,532.9 | 0.578213 | 130.2 |
| 7 | 381.1 | 346.4 | 0.0 | 8.7 | (26.0) | (17.0) | 252.8 | 6,685.3 | 10,209.2 | (59.7) | 3,523.9 | 0.527759 | 133.4 |
| 8 | 381.8 | 355.8 | 0.0 | 8.7 | (17.4) | (11.4) | 282.1 | 6,673.9 | 10,191.8 | (59.7) | 3,517.9 | 0.481708 | 135.9 |
| 9 | 382.8 | 365.4 | 0.0 | 8.7 | (8.7) | (5.7) | 289.3 | 6,668.2 | 10,183.1 | (59.7) | 3,514.9 | 0.439675 | 127.2 |
| 10 | 384.1 | 375.4 | 0.0 | 8.7 | 0.0 | 0.0 | 289.2 | 6,668.2 | 10,183.1 | (59.7) | 3,514.9 | 0.401310 | 116.1 |

### Terminal year and value

| Terminal item | Amount |
|---|---:|
| Revenue / growth | $8,729.2 / 0.0% |
| EBIT / margin | $793.8 / 9.09% |
| Common NI / margin | $289.2 / 3.31% |
| D&A | $384.1 |
| Capex | $375.4 |
| WC investment | $0.0 |
| Other reinvestment | $8.7 |
| Net investment / net borrowing | $0.0 / $0.0 |
| Owner cash / margin | $289.2 / 3.31% |
| Reinvestment rate / RONIC | 0.0% / not meaningful |
| Terminal value / PV | $3,025.1 / $1,214.0 |

Owner-cash bridge:

\[
289.2+384.1-375.4-0.0-8.7+0.0=\mathbf{289.2}
\]

Valuation:

| Component | Value |
|---|---:|
| PV periods 1–10 | $1,483.8 |
| PV terminal | 1,214.0 |
| Excess assets | 177.0 |
| Equity value | **$2,874.8** |
| Per share | **$9.33** |
| Net borrowing set to zero | **$9.95** |
| `r − 100 bp` | $10.44 |
| `r + 100 bp` | $8.44 |
| Period-5 ratios held thereafter | $7.85 |

No terminal excess return or moat premium is assumed.

# O4 — Funding Break

**Summary:** operating erosion and refinancing stress eliminate new lender funding. Interest rises while revenue, segment margins and liquidity fall; restructuring occurs after period 3. Pre-event cash flows plus a zero common recovery produce an unfloored value of **negative $1,056.3 million**. The common-equity floor binds, giving **$0.00 per share**, unchanged when net borrowing is set to zero because it is already zero.

### Period-1 comparison

| Line | O4 model | FY2027 guidance | Latest-quarter annualized run rate | Management target or contract |
|---|---:|---:|---:|---|
| Revenue | $9,184.6 | $9,354.2–$9,549.1 | $8,548.0 | Guidance failure precedes the financing break; no signed revenue contract. |
| EBIT margin | 2.51% | 11.31% adjusted midpoint | 11.32% adjusted | Outcome assumes severe volume deleverage and cash restructuring. |
| Capex | $229.6 | Approximately $300 | $256.0 | Liquidity preservation restricts capex to minimum projects. |
| D&A | $413.3 | Not guided | $428.0 | None disclosed. |
| Tax | 0.0% | Approximately 24% | 23.6% adjusted | No tax benefit is recognized on the pretax loss. |

### Pre-event schedule

| Period | End date | M&B revenue / margin | Snacks revenue / margin | Corporate | Restructuring | EBIT | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | $5,750.2 / 12.0% | $3,434.4 / 0.0% | $183.7 | $275.5 | $230.8 | $347.6 | $0.0 | $(116.8) |
| 2 | 2028-11-15 | 5,462.7 / 9.0% | 3,022.3 / (3.0%) | 212.1 | 339.4 | (150.5) | 463.9 | 0.0 | (614.5) |
| 3 | 2029-11-15 | 5,025.6 / 5.0% | 2,568.9 / (8.0%) | 227.8 | 379.7 | (561.8) | 606.6 | 0.0 | (1,168.4) |

| Period | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | Debt end | IC end | Operating NWC end | Equity funding | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | $413.3 | $229.6 | $(91.8) | $91.8 | $(183.7) | $0.0 | $66.9 | $7,137.0 | $10,715.3 | $(6.8) | $3,578.3 | 0.912742 | $61.1 |
| 2 | 381.8 | 169.7 | (84.8) | 169.7 | (127.3) | 0.0 | (487.2) | 7,137.0 | 10,588.0 | (91.7) | 3,451.0 | 0.833098 | (405.9) |
| 3 | 303.8 | 113.9 | (38.0) | 227.8 | 0.0 | 0.0 | (1,168.4) | 7,137.0 | 10,588.0 | (129.7) | 3,451.0 | 0.760403 | (888.5) |

Period-1 owner-cash bridge:

\[
-116.8+413.3-229.6-(-91.8)-91.8+0.0=\mathbf{66.9}
\]

| Valuation component | Value |
|---|---:|
| PV pre-event owner cash | $(1,233.3) |
| Common restructuring recovery | 0.0 |
| Excess assets | 177.0 |
| Unfloored common value | **$(1,056.3)** |
| Floored common value | **$0.0** |
| Per share | **$0.00** |
| Net borrowing set to zero | **$0.00** |
| `r − 100 bp`, unfloored / floored | $(1,088.0) / $0.00 |
| `r + 100 bp`, unfloored / floored | $(1,025.6) / $0.00 |

The zero recovery is a judgment: $7.137 billion of opening debt, rising cash interest and cumulative negative owner funding leave no evidenced recovery for common shareholders. The higher discount rate makes the unfloored value less negative because it discounts future required owner contributions more heavily; the reported value remains zero.

# Assumption register

| Assumption | Definition, period and units | O1 | O2 | O3 | O4 | Evidence and uncertainty |
|---|---|---|---|---|---|---|
| Segment revenue growth | Annual growth, periods 1–10 | M&B: 0.5%, 3.0%, 3.0%, 2.8%, 2.5%, 2.4%, 2.3%, 2.2%, 2.1%, 2.0%. Snacks: −4.5%, 1.0%, 2.0%, 2.5%, 2.5%, 2.2%, 2.0%, 1.8%, 1.6%, 1.5%. | M&B: 0%, 1.5%, 1.5%, 1.5%, 1.3%, 1.2%, 1.1%, 1%, 1%, 1%. Snacks: −7.5%, −3%, −2%, −1%, 0%, 0%, 0.2%, 0.3%, 0.4%, 0.5%. | M&B: −2%, −1.5%, −1%, −0.5%, 0%, 0%, 0.2%, 0.3%, 0.4%, 0.5%. Snacks: −8%, −5%, −4%, −3%, −2%, −1%, then 0%. | M&B: −3%, −5%, −8%. Snacks: −10%, −12%, −15%. | FY2026 segment revenues were $5,928 million and $3,816 million. Meals Q4 organic sales rose 3%; Snacks fell 6%, and management expects negative FY2027 Snacks consumption. Rao’s and cooking are the principal upside evidence. [S3, Note 8; S5 pp. 9–12; S7] High uncertainty after period 3. |
| Segment margins | Segment operating profit/revenue | M&B 15.5% to 18%; Snacks 8% to 13.5%. | M&B 15% to 16.5%; Snacks 7% to 9%. | M&B 14% to 14.5%; Snacks 5% to 5.5%. | M&B 12%, 9%, 5%; Snacks 0%, −3%, −8%. | FY2026 margins were 15.91% and 10.12%; FY2025 margins were 17.77% and 13.21%. O1 requires successful savings and recovery; O2 remains below historical Snacks economics; O3/O4 reflect deleverage. [S3, Note 8] |
| Corporate expense | Revenue percentage | 1.5% fading to 1.4%. | 1.5% fading to 1.45%. | 1.7%–1.8%. | 2%–3%. | FY2026 segment earnings of $1,329 million less adjusted EBIT of $1,181 million imply approximately 1.52% recurring corporate/unallocated cost. (D) O3/O4 include diseconomies. |
| Economic restructuring | Revenue percentage included in EBIT | 0.9% to 0.1%. | 1.0% to 0.3%. | 1.5%–1.8%, fading to 0.5%. | 3%, 4%, 5%. | Cost-savings and optimization costs were $202 million, $125 million and $130 million in FY2026–FY2024. Blanket add-backs are rejected because restructuring recurred. [S3–S4] |
| D&A | Revenue percentage | 4.25% to 4.0%. | 4.3% to 4.2%. | 4.4%. | 4.5%, 4.5%, 4.0%. | Historical range was 3.94%–4.27% of revenue. O3/O4 initially retain depreciation on a shrinking revenue base. [S3–S4] |
| Capex | Revenue percentage | 3.2% rising to 5.75%. | 3.2% rising to 5.0%. | 2.9% rising to 4.3%. | 2.5%, 2.0%, 1.5%. | Historical range was 2.83%–5.37%; FY2027 guidance is approximately $300 million, or 3.08% of FY2026 revenue. Terminal capex is solved to fund growth rather than assumed equal to D&A. [S3–S6] |
| Working-capital investment | Revenue percentage, except terminal year uses 1% of incremental revenue | 0.5% fading to 0.02%. | 0% to 0.2%, then 0.01%. | Releases of 0.5% to 0.1% through period 5, then zero. | Releases of 1%, 1%, 0.5%. | Historical cash investment was 0.97%–2.85% of revenue. Forecasts assume inventory and network actions lower that burden; this is one of the model’s more uncertain assumptions. [S3–S4] |
| Other reinvestment | Route, intangible and network cash investment not already charged in EBIT, as revenue percentage | 0.15% fading to 0.1%. | 0.15% fading to 0.1%. | 0.2%–0.3%, fading to 0.1%. | 1%, 2%, 3%. | FY2026 net route purchases were $3 million; the larger stressed amounts represent required cash remediation distinct from the restructuring expense already included in EBIT. [S3, cash flows and Note 20] |
| Tax | Pretax income | 24%; zero if pretax income is negative. | Same | Same | Zero on modeled losses. | FY2027 guidance is approximately 24%; FY2026 reported effective rate was 23.4%. No uncertain loss-period tax benefit is valued. [S3, S5] |
| Interest rate | Opening-debt rate by period | 4.87% rising to 5.2%. | 4.87% rising to 5.25%. | 4.87% rising to 6%. | 4.87%, 6.5%, 8.5%. | FY2027 adjusted interest guidance of $345–$350 million over $7.137 billion debt implies 4.83%–4.90%. The $300 million hybrid carries 8.5%; longer paths reflect refinancing and stress. [S5, p. 27; S8] |
| NCI/common claims | Annual reduction from common income | $20 million rising to $27 million. | $20 million annually. | $18 million falling to $10 million. | Zero because the company is loss-making. | FY2027 NCI earnings guidance is $15–$20 million. La Regina growth raises the O1 claim; contraction lowers O3. [S3, Note 3; S5] |
| Financing share | Net borrowing/net investment | 65.4831% | 65.4831% | 65.4831% | 0% | Default `L` is opening debt/invested capital. O4’s defining mechanism removes new lender financing. Interest is charged on opening debt each year; maturities are assumed refinanced at the stated rate path in O1–O3. |
| Terminal growth / RONIC | Perpetual growth and return on new capital | 2.0% / 12.0%. | 1.0% / 9.56%. | 0% / not meaningful. | No terminal path. | Growth is within two percentage points of terminal growth by period 5 in every going-concern case. Only O1 assumes terminal RONIC above `r`; its named structural and outcome-dependent moats provide the justification. |
| SBC | Memo ratio; remains expensed | 0.6% revenue | 0.6% | 0.6% | 0.6% | Historical SBC was 0.56%–1.03% of revenue. It is embedded in operating margins and is never added back. [S3–S4] |
| Shares | Diluted millions | 308, constant | 308 | 308 | 308 | FY2027 company guidance; no buyback accretion or equity issuance is modeled. [S5, p. 27] |
| Excess assets | Added once to equity | $177 million | Same | Same | Added against negative pre-event cash flows | $394 million cash less $92 million restricted to La Regina obligations and a $125 million minimum operating balance. The minimum balance is a judgment. [S3, Notes 3 and 5] |

## Period-1 deviations requiring explanation

- No outcome’s period-1 revenue is more than 2% above the $9,451.7 million guidance midpoint. O1 is 1.59% above it.
- O1 and O2 revenue are 12.3% and 10.6% above the annualized Q4 run rate. Q4 is seasonally weak and its $8,548 million annualization conflicts with management’s much higher full-year guide; the component bridge therefore gives greater weight to the guide.
- O1 and O2 capex are more than 10% above the $256 million Q4 annualized rate because both remain near management’s $300 million full-year guide.
- O2–O4 economic EBIT margins are more than 10% below both adjusted guidance and the Q4 adjusted run rate. The comparisons are not accounting equivalents: the model retains recurring economic restructuring, while the reported comparator excludes company-designated adjustments. O3 and O4 also incorporate their defining volume-deleverage mechanisms.
- O4 capex is 10.3% below the Q4 annualized rate because the outcome assumes liquidity rationing. Its zero tax rate differs from the 23.6% run rate because modeled pretax income is negative.

## Treatment of the balance-sheet-date gap

The latest reported balance sheet is August 2, 2026, while the valuation date is November 15, 2026.

- Receipts earned before November 15 are not included in future owner cash.
- There is no filed interim balance sheet from which to establish the exact November 15 debt, working capital or cash balance. August 2 balances are therefore used as the opening proxy, a limitation.
- The October $300 million hybrid issuance is treated as refinancing composition rather than incremental net debt because its proceeds were designated for the March 2027 notes, commercial paper or general corporate purposes. It affects the forecast rate path but does not create an extra $300 million asset and liability. [S8, p. S-11]
- The $1.85 billion revolving facility extension through April 2031 supports refinancing access in O1–O3 but does not change `L`. [S8, Form 8-K Item 1.01]
- Dividends and acquisitions are not separate forecast items. Shortfalls are owner-funded and discounted at `r`, with no change to the 308 million shares.
- Excess-cash income is removed: the schedules contain interest on debt but no income on the separately added $177 million excess asset.

## Terminal fade and sensitivities

Period 5, ending November 15, 2031, is the pre-fade reference. Holding its growth, segment margins, corporate costs, restructuring, D&A, capex, working capital and other-reinvestment ratios through periods 6–10 produces:

| Outcome | Base value | Period-5 ratios held | Effect |
|---|---:|---:|---:|
| O1 | $32.38 | $34.59 | +$2.21 |
| O2 | 20.43 | 21.19 | +0.76 |
| O3 | 9.33 | 7.85 | −1.48 |
| O4 | 0.00 | Not applicable | No terminal path |
| **Probability-weighted** | **$20.61** | **$21.24** | **+$0.63** |

Rate and financing sensitivities:

| Case | O1 | O2 | O3 | O4 | Probability-weighted |
|---|---:|---:|---:|---:|---:|
| Base, `r = 9.56%` | $32.38 | $20.43 | $9.33 | $0.00 | **$20.61** |
| `r = 8.56%` | 37.42 | 23.13 | 10.44 | 0.00 | **23.52** |
| `r = 10.56%` | 28.53 | 18.30 | 8.44 | 0.00 | **18.35** |
| Net borrowing zero | 29.31 | 19.47 | 9.95 | 0.00 | **19.45** |

## Limitations

- Campbell does not disclose segment assets, so terminal segment-level returns on invested capital cannot be independently calculated. The balance-sheet RONIC checks are consolidated.
- Period-1 fiscal-quarter apportionment is necessarily approximate because the valuation date falls between reported quarters.
- Working-capital normalization is uncertain: reported cash investment was materially higher than the modeled mature amounts, while management is actively reducing inventory and simplifying the network.
- Terminal capex is solved from growth and RONIC. It is higher than near-term guidance, especially in O1, and should not be confused with management’s present capex plan.
- O4’s event date and zero common recovery are judgments, not filed restructuring terms.
- The $125 million minimum operating cash balance underlying excess assets is a judgment. Each $25 million change moves every going-concern value by about $0.081 per share.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 — Completed the Brand Renewal DCF under the required financing rule. | O1 | 28% → 28% | Not previously valued → **$32.38** |
| M2 — Completed the Portfolio Reset DCF under the required financing rule. | O2 | 46% → 46% | Not previously valued → **$20.43** |
| M3 — Completed the Elasticity Trap DCF under the required financing rule. | O3 | 23% → 23% | Not previously valued → **$9.33** |
| M4 — Valued Funding Break from pre-event receipts and zero common recovery; equity floor binds. | O4 | 3% → 3% | Not previously valued → **$0.00** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Brand Renewal | 28% | **$32.38** |
| O2 | Portfolio Reset | 46% | **$20.43** |
| O3 | Elasticity Trap | 23% | **$9.33** |
| O4 | Funding Break | 3% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$20.61** |