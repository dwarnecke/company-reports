**Constants —** `r = 9.51% = 5.10%` U.S. Treasury nominal 10-year par yield (November 12, 2026) + `4.41%` Damodaran trailing-12-month adjusted-payout implied U.S. ERP (November 1, 2026); valuation date November 12, 2026; diluted shares `1,045.986 million`; excess assets `$7,735.91 million`; `L = $7,524m debt / $13,109m invested capital = 57.40%`; schedules are USD millions except percentages and per-share values. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 12 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran Online, Equity Risk Premiums, November 1, 2026 observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

All cited sources were retrieved November 12, 2026 between 18:36 and 18:47 CST. **[F]** denotes a sourced fact, **[D]** a reproduced calculation, and **[J]** a modeling judgment. No market quotation, consensus estimate, analyst target, or reverse DCF entered the model.

The decimal calculation passed the test `(100 + 50 − 25) / 5 = 25`. The complete reproducible calculation is in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/NOW/NOW-20261113T000659Z-4b80/workings/03-model-dcf.ps1).

## Model conclusions

No new evidence contradicted the five weigh-stage mechanisms or their probabilities, so all five are retained unchanged. The model-specific terminal fade reduces Year-10 growth from the weigh-stage paths to within two percentage points of the 3.75% terminal rate. Terminal capex was also raised to at least replacement D&A where necessary; otherwise net fixed assets eventually became negative.

| ID | Value/share | Value with net borrowing zero | Ratios held at pre-fade Year 4 | `r − 100 bp` | `r + 100 bp` |
|---|---:|---:|---:|---:|---:|
| O1 Control Layer | **$127.33** | $121.48 | $149.71 | $156.39 | $107.02 |
| O2 Workflow Compounder | **$96.17** | $92.23 | $114.35 | $117.49 | $81.26 |
| O3 Suite Compression | **$45.86** | $40.76 | $44.10 | $54.70 | $39.66 |
| O4 Acquisition Overreach | **$58.06** | $52.79 | $52.63 | $70.29 | $49.52 |
| O5 Federal Restriction | **$48.44** | $47.10 | $42.54 | $58.21 | $41.61 |
| Probability-weighted scenario value | **$88.98** | — | — | — | — |

All unfloored values are positive, so the common-equity floor does not bind.

## Rate, timing, balance sheet, and terminal assumptions

The hurdle calculation is **[D]**:

\[
r=0.0510+0.0441=0.0951
\]

The terminal growth rate is **3.75% [J]**, anchored to CBO’s February 2026 projection in which nominal GDP increases from $45.431 trillion in 2035 to $47.147 trillion in 2036, or approximately 3.78%. [Congressional Budget Office, “How Changes in Economic Conditions Might Affect the Federal Budget, 2026 to 2036,” economic-effects table](https://www.cbo.gov/publication/61914?inputs1=.5,.5,.5,.5,.5,.5,.5,.5,.5,.5,.5&scenario=rates). It is also consistent with 1.8% long-run real GDP growth in that table and the Federal Reserve’s 2% longer-run inflation objective. [Federal Reserve, July 2026 Monetary Policy Report, Statement on Longer-Run Goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm).

Period 1 covers November 13, 2026 through November 12, 2027. Its revenue comprises:

\[
49/92 \text{ of Q4 2026} + 316/365 \text{ of FY2027}
\]

The Q4 subscription midpoint is $4,250 million. Professional-services revenue is held at Q3’s $118 million for the stub because management provides no guidance for it. ServiceNow guided Q4 subscription revenue to $4,245–$4,255 million, Q4 GAAP operating margin to 12%, FY2026 capex to 3% of revenue, and FY2026 SBC to 15% of revenue. [ServiceNow, “Third Quarter 2026 Financial Results,” Financial Outlook and reconciliation, lines corresponding to tables at pp. guidance and GAAP reconciliation](https://investor.servicenow.com/news/news-details/2026/ServiceNow-Reports-Third-Quarter-2026-Financial-Results/default.aspx).

The September 30 operating balance sheet is **[D]**:

| Component | Amount |
|---|---:|
| Operating NWC, including $1,500 operating cash | (3,196) |
| Net PP&E, ROU assets, and intangibles | 6,518 |
| Goodwill and other net operating assets | 9,787 |
| Invested capital | **13,109** |
| Debt carrying amount | **7,524** |
| Opening common operating capital | **5,585** |

This also reconciles as debt $7,524 + reported equity $13,096 − September non-operating assets $7,511 = $13,109. Balance-sheet inputs come from the [ServiceNow Q3 2026 Form 10-Q, balance sheet p.1](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

Excess assets comprise:

- $5,461 million excess cash and marketable securities above the $1,500 million operating-cash judgment.
- $2,050 million strategic investments, included at carrying amount as required by the policy.
- $224.91 million estimated normalized owner cash generated from October 1 through November 12:

\[
\$4{,}368 \times 43/92 \times (\$1{,}700/\$15{,}431)=\$224.91
\]

Thus excess assets are $7,735.91 million. The $224.91 million is **[D/J]**, because no November 12 balance sheet is available. It assumes no material acquisition, repurchase, or financing transaction during the 43-day roll-forward. Any error changes equity value approximately dollar-for-dollar.

Interest income on these assets and strategic-investment gains are removed from forecast income. Q3 reported $69 million of interest income and nine-month other income included strategic-investment gains; neither recurs in modeled net income. [ServiceNow Q3 2026 Form 10-Q, income statement p.2 and GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

## Assumption register

| Assumption | Definition and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Revenue drivers | Subscription and professional services forecast separately; P1 is time-aligned, later periods apply the displayed driver growth | All | Q3 subscription $3,988m and PS $118m; cRPO $13.65bn and RPO $29.7bn. [Q3 results, operating metrics](https://investor.servicenow.com/news/news-details/2026/ServiceNow-Reports-Third-Quarter-2026-Financial-Results/default.aspx). Outcome growth remains judgmental because product-level revenue is not disclosed. |
| Management target | $30bn+ 2030 subscription revenue, AI 30% of ACV, Rule of 60+, SBC below 10% of revenue by 2029 | Mainly O1/O2 | [ServiceNow Q2 results filed with SEC, Financial Analyst Day section](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000072/erq2fy26.htm), lines 43–58. These are management targets, not contracts. |
| GAAP margins | P1 owner-cash margins reproduce the weigh-stage 13%, 11%, 9%, 6%, and 7%; terminal NI margins are 23%, 19%, 13%, 16%, and 17%. Operating margins are derived after opening-debt interest and tax | Outcome-specific | FY2021–25 GAAP operating margins were 4.36%, 4.90%, 8.49%, 12.42%, and 13.74%; TTM was 9.68%. Q3 normalized for $87m severance and $35m transaction costs was 12.35%. Margin realization is a central uncertainty. |
| SBC | Included in operating expense and net income; never added back. P1 ratios 14%–15%; terminal 8%–10.5% | All | Q3 SBC was $633m; FY2026 guidance reconciliation is 15%; target below 10% by 2029. O3/O4 miss the target because lower revenue and integration costs impede dilution reduction. [Q3 reconciliation](https://investor.servicenow.com/news/news-details/2026/ServiceNow-Reports-Third-Quarter-2026-Financial-Results/default.aspx). |
| D&A | P1 7.5%–9%; fades to 3.5%–4.5% | All | Q3 D&A was $390m, derived from $1,055m 9M less $665m 6M, or 9.50% of Q3 revenue. TTM D&A was 8.21%, elevated by acquired intangibles. Fade assumes no repeated acquisition program of 2026’s scale. |
| Capex | P1 3%–4%; terminal capex is at least terminal D&A | All | Q3 capex was $91m, 2.22% of revenue; FY2026 guide is 3%. FY2021–25 ratios were 6.65%–7.76%. Higher O3–O5 P1 capex reflects defensive integration, compliance, and capacity needs. |
| Working capital | P1 ranges from a 1% release in O5 to 1.5% investment in O3; terminal 0.5% of revenue | All | Historical ratios ranged from a 2.40% source to a 1.13% use; TTM’s 2.77% use was acquisition- and timing-affected. Advance billing supports negative operating NWC. |
| Other reinvestment | 2% O1, 1.5% O2, 2.5% O3, 3% O4, 1% O5 | Outcome-specific | **[J]** Captures product acquisition, integration, security, and platform reinvestment not in capex. Acquisitions are not separately forecast. |
| Tax | 25% P1, 24% P2, 23% thereafter | All | Q3 effective tax rate was 25%; 9M was 30% and included discrete items. [Q3 10-Q, tax provision pp.26 and 35](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm). |
| Financing share | `L=57.40%`; net borrowing each period equals `L × net investment` | All | Required policy convention. The company had an undrawn $3bn revolver, was covenant-compliant, and stated liquidity was adequate. No outcome has primary evidence supporting a different lender-supplied share. [Q3 10-Q, Debt Note pp.18–19 and Liquidity pp.42–44](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm). |
| Interest | 4.169% P1, 4.35%, 4.75%, 5.10%, then 5.50% | All | P1 produces $313.7m on opening carrying debt, consistent with disclosed principal coupons. The path reflects refinancing CP and 2028–31 maturities at sustainable rates. Debt terms run from 4.25% notes due 2028 to 6.30% notes due 2056; CP was 4.05%. [Q3 10-Q, Debt Note pp.18–19](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm). |
| Shares | 1,045.986m, held constant; no buyback accretion | All | 1,037.917m balance-sheet shares plus Q3’s 8.069m dilutive effect. [Q3 10-Q, pp.1 and 26](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm). |
| Terminal fade | Year-10 subscription growth 5.5%, 5%, 3.5%, 4.5%, 4.5%; terminal growth 3.75% | Outcome-specific | Model-rule fade rather than a change to outcome probability. The pre-fade sensitivity mechanically holds Year-4 growth and ratios through Year 10 before resetting growth to 3.75%; it is not a separately sustainable forecast. |

## Period 1 comparisons

The latest-quarter references are **[D]**: revenue run rate $16,424 million; normalized GAAP operating margin 12.35%; capex 2.22%; D&A 9.50%; tax 25.14%. The guidance revenue proxy annualizes the $4,250 million Q4 subscription midpoint plus Q3’s $118 million PS revenue to $17,472 million; ServiceNow did not guide total revenue or FY2027.

### O1 — Control Layer

| Line | Outcome | Guidance | Latest-quarter annualized/run rate | Management target or contract |
|---|---:|---:|---:|---|
| Revenue | 19,207.11 | Q4 subscription $4,245–$4,255m; annualized total proxy 17,472 | 16,424 | No P1 target; 2030 subscription >30,000 |
| GAAP operating margin | 17.83% | Q4 12% | 12.35% normalized | Rule of 60 is non-GAAP and not a P1 margin contract |
| Capex/revenue | 3.00% | FY2026 3% | 2.22% | None |
| D&A/revenue | 8.00% | No total D&A guide; Q4 purchased-intangible amortization component 5% | 9.50% | None |
| Tax | 25.00% | None | 25.14% | None |

### O2 — Workflow Compounder

| Line | Outcome | Guidance | Latest-quarter annualized/run rate | Management target or contract |
|---|---:|---:|---:|---|
| Revenue | 18,824.83 | Annualized proxy 17,472 | 16,424 | No P1 target; 2030 subscription >30,000 |
| GAAP operating margin | 14.80% | Q4 12% | 12.35% normalized | No P1 target |
| Capex/revenue | 3.00% | FY2026 3% | 2.22% | None |
| D&A/revenue | 8.00% | No total guide | 9.50% | None |
| Tax | 25.00% | None | 25.14% | None |

### O3 — Suite Compression

| Line | Outcome | Guidance | Latest-quarter annualized/run rate | Management target or contract |
|---|---:|---:|---:|---|
| Revenue | 17,911.68 | Annualized proxy 17,472 | 16,424 | No P1 target |
| GAAP operating margin | 14.04% | Q4 12% | 12.35% normalized | No P1 target |
| Capex/revenue | 4.00% | FY2026 3% | 2.22% | None |
| D&A/revenue | 7.50% | No total guide | 9.50% | None |
| Tax | 25.00% | None | 25.14% | None |

### O4 — Acquisition Overreach

| Line | Outcome | Guidance | Latest-quarter annualized/run rate | Management target or contract |
|---|---:|---:|---:|---|
| Revenue | 18,094.58 | Annualized proxy 17,472 | 16,424 | No P1 target |
| GAAP operating margin | 8.88% | Q4 12% | 12.35% normalized | No P1 target |
| Capex/revenue | 3.50% | FY2026 3% | 2.22% | None |
| D&A/revenue | 9.00% | No total guide | 9.50% | None |
| Tax | 25.00% | None | 25.14% | None |

### O5 — Federal Restriction

| Line | Outcome | Guidance | Latest-quarter annualized/run rate | Management target or contract |
|---|---:|---:|---:|---|
| Revenue | 15,655.79 | Annualized proxy 17,472 | 16,424 | No P1 target |
| GAAP operating margin | 8.78% | Q4 12% | 12.35% normalized | No P1 target |
| Capex/revenue | 3.50% | FY2026 3% | 2.22% | None |
| D&A/revenue | 8.00% | No total guide | 9.50% | None |
| Tax | 25.00% | None | 25.14% | None |

### Required deviation justifications

- O1 and O2 revenue is 16.95% and 14.62% above the Q3 annualized run rate. Period 1 is predominantly FY2027 rather than a Q4 annualization: O1 applies the Control Tower mechanism’s 20% subscription growth; O2 applies the 17.4% growth needed to approach management’s 2030 subscription target.
- O4 revenue is 10.17% above the Q3 run rate because acquired products still add revenue in this mechanism; overreach appears principally in margin and reinvestment, not immediate revenue collapse.
- O1–O3 operating margins exceed the 12% Q4 guide and 12.35% normalized Q3 run rate by more than 10%. The period is mostly FY2027 and assumes severance completion, acquired-amortization fade, and operating leverage. O1 embeds the largest AI-related leverage.
- O4 and O5 margins are approximately 28% below normalized Q3 because their mechanisms require persistent integration expense or federal-channel disruption and compliance spending.
- All P1 capex ratios exceed the 2.22% Q3 run rate by more than 10%. O1/O2 use management’s 3% FY2026 guide; O3’s 4% supports defensive integrations, while O4/O5’s 3.5% supports acquired-product integration or compliance and channel remediation.
- O1, O2, O3, and O5 D&A are more than 10% below Q3’s 9.50% rate. Q3 includes unusually high acquired-intangible amortization. No outcome assumes another debt-financed acquisition program comparable to 2026; O4 retains a 9% rate because amortization and failed-integration costs persist.

## O1 — Control Layer

AI governance, security, Action Fabric, and autonomous workflows become a cross-model control layer. Subscription growth starts at 20% and fades to 5.5%; terminal NI margin is 23%. Value is **$127.33/share**, or **$121.48** with net borrowing zero.

### Income and owner cash

| P | End | Subscription | PS | Revenue | Op. margin | Op. income | Interest | Tax | Net income | SBC | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 18,662.69 | 544.42 | 19,207.11 | 17.83% | 3,424.72 | 313.70 | 777.75 | 2,333.26 | 2,689.00 | 1,536.57 | 576.21 | 192.07 | 384.14 | (220.48) | 2,496.92 | 2,280.09 |
| 2 | 2028-11-12 | 22,395.23 | 653.31 | 23,048.53 | 19.18% | 4,421.36 | 317.70 | 984.88 | 3,118.78 | 2,765.82 | 1,613.40 | 691.46 | 207.44 | 460.97 | (145.52) | 3,226.79 | 2,690.69 |
| 3 | 2029-11-12 | 26,650.32 | 770.90 | 27,421.22 | 21.91% | 6,007.58 | 340.01 | 1,303.54 | 4,364.03 | 2,742.12 | 1,645.27 | 822.64 | 219.37 | 548.42 | (31.48) | 4,387.40 | 3,340.76 |
| 4 | 2030-11-12 | 31,447.38 | 894.25 | 32,341.62 | 23.11% | 7,473.13 | 363.45 | 1,635.23 | 5,474.46 | 2,910.75 | 1,617.08 | 1,051.10 | 226.39 | 646.83 | 176.35 | 5,343.56 | 3,715.48 |
| 5 | 2031-11-12 | 36,164.48 | 1,001.56 | 37,166.04 | 24.38% | 9,060.45 | 401.66 | 1,991.52 | 6,667.27 | 3,159.11 | 1,672.47 | 1,300.81 | 223.00 | 743.32 | 341.31 | 6,413.92 | 4,072.44 |
| 6 | 2032-11-12 | 40,504.22 | 1,101.71 | 41,605.93 | 25.62% | 10,660.52 | 420.43 | 2,355.22 | 7,884.87 | 3,432.49 | 1,768.25 | 1,560.22 | 208.03 | 832.12 | 477.60 | 7,530.35 | 4,366.09 |
| 7 | 2033-11-12 | 44,149.60 | 1,189.85 | 45,339.45 | 26.91% | 12,201.68 | 446.70 | 2,703.64 | 9,051.33 | 3,627.16 | 1,858.92 | 1,813.58 | 226.70 | 906.79 | 624.55 | 8,587.74 | 4,546.76 |
| 8 | 2034-11-12 | 47,240.07 | 1,261.24 | 48,501.31 | 28.23% | 13,693.34 | 481.05 | 3,038.83 | 10,173.47 | 3,880.11 | 1,940.05 | 1,940.05 | 242.51 | 970.03 | 695.94 | 9,656.88 | 4,668.81 |
| 9 | 2035-11-12 | 50,074.48 | 1,324.30 | 51,398.78 | 29.57% | 15,196.57 | 519.32 | 3,375.77 | 11,301.48 | 4,111.90 | 2,055.95 | 2,055.95 | 256.99 | 1,027.98 | 737.52 | 10,754.02 | 4,747.74 |
| 10 | 2036-11-12 | 52,828.57 | 1,377.28 | 54,205.85 | 30.90% | 16,751.25 | 559.89 | 3,724.01 | 12,467.35 | 4,336.47 | 2,168.23 | 2,168.23 | 271.03 | 1,084.12 | 777.80 | 11,889.99 | 4,793.40 |

### Operating balance sheet

| P | NWC | Net fixed/intangibles | Other net operating assets | Invested capital | Debt | Common operating capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (3,003.93) | 5,557.64 | 10,171.14 | 12,724.86 | 7,303.52 | 5,421.34 |
| 2 | (2,796.49) | 4,635.70 | 10,632.11 | 12,471.32 | 7,158.00 | 5,313.32 |
| 3 | (2,577.12) | 3,813.07 | 11,180.54 | 12,416.48 | 7,126.52 | 5,289.96 |
| 4 | (2,350.73) | 3,247.09 | 11,827.37 | 12,723.73 | 7,302.87 | 5,420.86 |
| 5 | (2,127.73) | 2,875.43 | 12,570.69 | 13,318.38 | 7,644.18 | 5,674.21 |
| 6 | (1,919.71) | 2,667.40 | 13,402.81 | 14,150.50 | 8,121.78 | 6,028.72 |
| 7 | (1,693.01) | 2,622.06 | 14,309.60 | 15,238.65 | 8,746.33 | 6,492.32 |
| 8 | (1,450.50) | 2,622.06 | 15,279.62 | 16,451.18 | 9,442.27 | 7,008.91 |
| 9 | (1,193.51) | 2,622.06 | 16,307.60 | 17,736.15 | 10,179.79 | 7,556.37 |
| 10 | (922.48) | 2,622.06 | 17,391.72 | 19,091.30 | 10,957.58 | 8,133.72 |

Terminal revenue is $56,238.57 million; operating margin 30.90%; NI $12,918.10; D&A and capex each $2,249.54; WC investment $281.19; other reinvestment $1,124.77; net borrowing $806.96; owner cash $12,319.10. Explicit PV is $39,222.27 and terminal-value PV is $86,222.10.

Terminal business reinvestment is 10.51% of NOPAT, implying 35.69% RONIC; the balance-sheet cross-check, ΔNOPAT/ΔIC, is 34.40%. Both exceed `r`. The supporting beyond-Year-10 moat is the research-stage **structural switching-cost moat** protecting the installed workflow estate. The return remains vulnerable to AI-assisted migration, imitation, pricing resistance, and substitution.

## O2 — Workflow Compounder

Switching costs and cross-workflow expansion remain the principal engine; AI and acquired security products attach without creating a dominant new control layer. Subscription growth begins at 17.4% and fades to 5%. Value is **$96.17/share**, or **$92.23** with net borrowing zero.

### Income and owner cash

| P | End | Subscription | PS | Revenue | Op. margin | Op. income | Interest | Tax | Net income | SBC | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 18,307.37 | 517.45 | 18,824.83 | 14.80% | 2,785.95 | 313.70 | 618.06 | 1,854.19 | 2,635.48 | 1,505.99 | 564.74 | 150.60 | 282.37 | (291.73) | 2,070.73 | 1,890.91 |
| 2 | 2028-11-12 | 21,492.86 | 600.25 | 22,093.11 | 16.26% | 3,592.44 | 314.60 | 786.68 | 2,491.16 | 2,761.64 | 1,546.52 | 662.79 | 176.74 | 331.40 | (215.57) | 2,651.17 | 2,210.70 |
| 3 | 2029-11-12 | 25,232.61 | 684.28 | 25,916.90 | 17.73% | 4,594.15 | 333.29 | 980.00 | 3,280.86 | 2,591.69 | 1,555.01 | 777.51 | 181.42 | 388.75 | (119.00) | 3,369.20 | 2,565.46 |
| 4 | 2030-11-12 | 29,623.09 | 766.40 | 30,389.49 | 18.77% | 5,705.46 | 351.78 | 1,231.35 | 4,122.33 | 2,887.00 | 1,519.47 | 942.07 | 212.73 | 455.84 | 52.33 | 4,083.49 | 2,839.33 |
| 5 | 2031-11-12 | 33,474.09 | 835.37 | 34,309.46 | 19.91% | 6,830.13 | 382.25 | 1,483.01 | 4,964.86 | 3,087.85 | 1,543.93 | 1,097.90 | 205.86 | 514.64 | 157.54 | 4,847.93 | 3,078.13 |
| 6 | 2032-11-12 | 36,821.50 | 893.85 | 37,715.35 | 21.01% | 7,922.56 | 390.92 | 1,732.28 | 5,799.36 | 3,300.09 | 1,584.04 | 1,244.61 | 188.58 | 565.73 | 238.12 | 5,622.61 | 3,259.98 |
| 7 | 2033-11-12 | 39,767.22 | 947.48 | 40,714.70 | 22.14% | 9,013.59 | 404.01 | 1,980.20 | 6,629.37 | 3,460.75 | 1,628.59 | 1,384.30 | 203.57 | 610.72 | 327.16 | 6,386.52 | 3,381.33 |
| 8 | 2034-11-12 | 42,352.09 | 994.85 | 43,346.94 | 23.30% | 10,098.13 | 422.01 | 2,225.51 | 7,450.62 | 3,684.49 | 1,647.18 | 1,517.14 | 216.73 | 650.20 | 422.95 | 7,136.67 | 3,450.37 |
| 9 | 2035-11-12 | 44,681.46 | 1,034.65 | 45,716.10 | 24.47% | 11,188.06 | 445.27 | 2,470.84 | 8,271.95 | 3,885.87 | 1,645.78 | 1,600.06 | 228.58 | 685.74 | 498.54 | 7,901.88 | 3,488.56 |
| 10 | 2036-11-12 | 46,915.53 | 1,076.03 | 47,991.56 | 25.66% | 12,314.76 | 472.69 | 2,723.68 | 9,118.40 | 4,079.28 | 1,679.70 | 1,679.70 | 239.96 | 719.87 | 550.90 | 8,709.47 | 3,511.19 |

### Operating balance sheet

| P | NWC | Net fixed/intangibles | Other net operating assets | Invested capital | Debt | Common operating capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (3,045.40) | 5,576.76 | 10,069.37 | 12,600.73 | 7,232.27 | 5,368.45 |
| 2 | (2,868.66) | 4,693.03 | 10,400.77 | 12,225.15 | 7,016.71 | 5,208.44 |
| 3 | (2,687.24) | 3,915.53 | 10,789.52 | 12,017.81 | 6,897.70 | 5,120.11 |
| 4 | (2,474.51) | 3,338.13 | 11,245.36 | 12,108.98 | 6,950.03 | 5,158.95 |
| 5 | (2,268.66) | 2,892.10 | 11,760.01 | 12,383.46 | 7,107.57 | 5,275.89 |
| 6 | (2,080.08) | 2,552.67 | 12,325.74 | 12,798.32 | 7,345.69 | 5,452.64 |
| 7 | (1,876.50) | 2,308.38 | 12,936.46 | 13,368.33 | 7,672.84 | 5,695.49 |
| 8 | (1,659.77) | 2,178.34 | 13,586.66 | 14,105.23 | 8,095.79 | 6,009.44 |
| 9 | (1,431.19) | 2,132.62 | 14,272.40 | 14,973.83 | 8,594.33 | 6,379.50 |
| 10 | (1,191.23) | 2,132.62 | 14,992.28 | 15,933.67 | 9,145.24 | 6,788.43 |

Terminal revenue is $49,791.24 million; operating margin 25.66%; NI $9,450.65; D&A and capex each $1,742.69; WC investment $248.96; other reinvestment $746.87; net borrowing $571.56; owner cash $9,026.39. Explicit PV is $29,675.97 and terminal-value PV is $63,176.25.

Terminal business reinvestment is 10.12%, implying 37.05% RONIC; ΔNOPAT/ΔIC is 35.71%. The structural installed-workflow switching-cost moat supports the excess return; erosion occurs through easier migration, bundled suites, or falling expansion value.

## O3 — Suite Compression

Microsoft, Salesforce, Atlassian, and customer-built agents reduce expansion and pricing power. Switching costs slow migration but do not prevent compression. Subscription growth fades from 11% to 3.5%. Value is **$45.86/share**, or **$40.76** with net borrowing zero.

### Income and owner cash

| P | End | Subscription | PS | Revenue | Op. margin | Op. income | Interest | Tax | Net income | SBC | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 17,432.76 | 478.93 | 17,911.68 | 14.04% | 2,513.98 | 313.70 | 550.07 | 1,650.21 | 2,686.75 | 1,343.38 | 716.47 | 268.68 | 447.79 | 51.40 | 1,612.05 | 1,472.06 |
| 2 | 2028-11-12 | 19,350.36 | 517.24 | 19,867.60 | 12.86% | 2,554.51 | 329.53 | 533.99 | 1,690.98 | 2,781.46 | 1,291.39 | 794.70 | 238.41 | 496.69 | 136.84 | 1,589.41 | 1,325.34 |
| 3 | 2029-11-12 | 21,285.39 | 548.28 | 21,833.67 | 13.17% | 2,876.38 | 366.33 | 577.31 | 1,932.74 | 2,620.04 | 1,200.85 | 873.35 | 218.34 | 545.84 | 250.63 | 1,746.69 | 1,330.01 |
| 4 | 2030-11-12 | 23,201.08 | 575.69 | 23,776.77 | 13.97% | 3,322.51 | 406.11 | 670.77 | 2,245.63 | 2,615.44 | 1,141.29 | 951.07 | 190.21 | 594.42 | 341.17 | 1,992.38 | 1,385.34 |
| 5 | 2031-11-12 | 24,825.16 | 598.72 | 25,423.88 | 14.83% | 3,770.81 | 456.72 | 762.24 | 2,551.85 | 2,669.51 | 1,067.80 | 1,016.96 | 177.97 | 635.60 | 437.77 | 2,226.90 | 1,413.94 |
| 6 | 2032-11-12 | 26,190.54 | 616.68 | 26,807.22 | 15.60% | 4,181.51 | 480.80 | 851.16 | 2,849.54 | 2,747.74 | 1,018.67 | 1,072.29 | 160.84 | 670.18 | 507.74 | 2,472.65 | 1,433.64 |
| 7 | 2033-11-12 | 27,369.11 | 635.18 | 28,004.30 | 16.39% | 4,590.20 | 508.73 | 938.74 | 3,142.73 | 2,800.43 | 1,008.15 | 1,120.17 | 140.02 | 700.11 | 546.49 | 2,737.08 | 1,449.14 |
| 8 | 2034-11-12 | 28,463.88 | 654.24 | 29,118.12 | 17.19% | 5,006.67 | 538.78 | 1,027.61 | 3,440.27 | 2,911.81 | 1,019.13 | 1,164.72 | 145.59 | 727.95 | 584.94 | 3,006.08 | 1,453.35 |
| 9 | 2035-11-12 | 29,531.27 | 673.86 | 30,205.14 | 18.00% | 5,438.08 | 570.95 | 1,119.44 | 3,747.68 | 3,020.51 | 1,057.18 | 1,208.21 | 151.03 | 755.13 | 606.78 | 3,297.28 | 1,455.70 |
| 10 | 2036-11-12 | 30,564.87 | 694.08 | 31,258.95 | 18.82% | 5,881.81 | 604.33 | 1,213.82 | 4,063.66 | 3,125.89 | 1,094.06 | 1,250.36 | 156.29 | 781.47 | 627.95 | 3,597.55 | 1,450.34 |

### Operating balance sheet

| P | NWC | Net fixed/intangibles | Other net operating assets | Invested capital | Debt | Common operating capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (2,927.32) | 5,891.09 | 10,234.79 | 13,198.56 | 7,575.40 | 5,623.16 |
| 2 | (2,688.91) | 5,394.40 | 10,731.48 | 13,436.97 | 7,712.24 | 5,724.73 |
| 3 | (2,470.58) | 5,066.90 | 11,277.32 | 13,873.64 | 7,962.87 | 5,910.77 |
| 4 | (2,280.36) | 4,876.68 | 11,871.74 | 14,468.06 | 8,304.04 | 6,164.02 |
| 5 | (2,102.40) | 4,825.83 | 12,507.34 | 15,230.78 | 8,741.81 | 6,488.97 |
| 6 | (1,941.55) | 4,879.45 | 13,177.52 | 16,115.42 | 9,249.55 | 6,865.86 |
| 7 | (1,801.53) | 4,991.47 | 13,877.63 | 17,067.56 | 9,796.04 | 7,271.52 |
| 8 | (1,655.94) | 5,137.06 | 14,605.58 | 18,086.70 | 10,380.98 | 7,705.71 |
| 9 | (1,504.91) | 5,288.08 | 15,360.71 | 19,143.88 | 10,987.76 | 8,156.12 |
| 10 | (1,348.62) | 5,444.38 | 16,142.18 | 20,237.94 | 11,615.70 | 8,622.24 |

Terminal revenue is $32,431.16 million; operating margin 18.82%; NI $4,206.91; D&A $1,135.09; capex $1,297.25; WC investment $162.16; other reinvestment $810.78; net borrowing $651.49; owner cash $3,723.31. Explicit PV is $14,168.86 and terminal-value PV is $26,059.67.

Terminal business reinvestment is 24.16%, implying 15.52% RONIC; ΔNOPAT/ΔIC is 14.96%. The remaining excess over `r` is supported only by switching costs in customers that do not migrate. This outcome explicitly models substantial moat erosion.

## O4 — Acquisition Overreach

Core workflow demand remains viable, but acquired-product integration, amortization, retention expense, and product overlap prevent adequate acquisition returns. Value is **$58.06/share**, or **$52.79** with net borrowing zero.

### Income and owner cash

| P | End | Subscription | PS | Revenue | Op. margin | Op. income | Interest | Tax | Net income | SBC | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 17,569.41 | 525.16 | 18,094.58 | 8.88% | 1,607.08 | 313.70 | 323.35 | 970.04 | 2,714.19 | 1,628.51 | 633.31 | 180.95 | 542.84 | (155.78) | 1,085.67 | 991.39 |
| 2 | 2028-11-12 | 19,677.74 | 603.93 | 20,281.68 | 10.51% | 2,131.72 | 320.52 | 434.69 | 1,376.51 | 2,839.44 | 1,622.53 | 709.86 | 202.82 | 608.45 | (58.20) | 1,419.72 | 1,183.84 |
| 3 | 2029-11-12 | 21,842.30 | 676.41 | 22,518.70 | 13.45% | 3,029.12 | 347.23 | 616.84 | 2,065.06 | 2,702.24 | 1,576.31 | 788.15 | 202.67 | 675.56 | 51.70 | 2,026.68 | 1,543.21 |
| 4 | 2030-11-12 | 24,026.53 | 744.05 | 24,770.57 | 14.69% | 3,639.40 | 375.45 | 750.71 | 2,513.24 | 2,848.62 | 1,560.55 | 928.90 | 198.16 | 743.12 | 177.72 | 2,381.32 | 1,655.78 |
| 5 | 2031-11-12 | 25,948.65 | 803.57 | 26,752.22 | 15.99% | 4,278.71 | 414.67 | 888.73 | 2,975.31 | 2,942.74 | 1,524.88 | 1,070.09 | 187.27 | 802.57 | 307.09 | 2,747.36 | 1,744.40 |
| 6 | 2032-11-12 | 27,635.31 | 851.78 | 28,487.10 | 17.23% | 4,907.13 | 431.56 | 1,029.38 | 3,446.19 | 3,062.36 | 1,481.33 | 1,210.70 | 170.92 | 854.61 | 433.28 | 3,124.57 | 1,811.62 |
| 7 | 2033-11-12 | 29,155.25 | 894.37 | 30,049.63 | 18.49% | 5,557.21 | 455.39 | 1,173.42 | 3,928.40 | 3,155.21 | 1,472.43 | 1,352.23 | 150.25 | 901.49 | 534.66 | 3,531.52 | 1,869.76 |
| 8 | 2034-11-12 | 30,613.02 | 930.15 | 31,543.16 | 19.78% | 6,239.86 | 484.80 | 1,323.67 | 4,431.40 | 3,312.03 | 1,482.53 | 1,419.44 | 157.72 | 946.29 | 597.45 | 3,987.92 | 1,928.04 |
| 9 | 2035-11-12 | 32,067.13 | 967.36 | 33,034.49 | 21.08% | 6,963.39 | 517.66 | 1,482.52 | 4,963.22 | 3,468.62 | 1,519.59 | 1,486.55 | 165.17 | 991.03 | 644.65 | 4,484.70 | 1,979.93 |
| 10 | 2036-11-12 | 33,510.15 | 1,006.05 | 34,516.20 | 22.38% | 7,725.31 | 553.11 | 1,649.61 | 5,522.59 | 3,624.20 | 1,553.23 | 1,553.23 | 172.58 | 1,035.49 | 693.38 | 5,007.90 | 2,018.92 |

### Operating balance sheet

| P | NWC | Net fixed/intangibles | Other net operating assets | Invested capital | Debt | Common operating capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (3,015.05) | 5,522.80 | 10,329.84 | 12,837.58 | 7,368.22 | 5,469.36 |
| 2 | (2,812.24) | 4,610.12 | 10,938.29 | 12,736.17 | 7,310.01 | 5,426.16 |
| 3 | (2,609.57) | 3,821.97 | 11,613.85 | 12,826.25 | 7,361.71 | 5,464.54 |
| 4 | (2,411.40) | 3,190.32 | 12,356.97 | 13,135.88 | 7,539.43 | 5,596.45 |
| 5 | (2,224.14) | 2,735.53 | 13,159.53 | 13,670.92 | 7,846.52 | 5,824.40 |
| 6 | (2,053.22) | 2,464.90 | 14,014.15 | 14,425.83 | 8,279.80 | 6,146.03 |
| 7 | (1,902.97) | 2,344.70 | 14,915.63 | 15,357.37 | 8,814.47 | 6,542.90 |
| 8 | (1,745.25) | 2,281.62 | 15,861.93 | 16,398.30 | 9,411.91 | 6,986.38 |
| 9 | (1,580.08) | 2,248.58 | 16,852.96 | 17,521.47 | 10,056.57 | 7,464.90 |
| 10 | (1,407.50) | 2,248.58 | 17,888.45 | 18,729.53 | 10,749.94 | 7,979.59 |

Terminal revenue is $35,810.56 million; operating margin 22.38%; NI $5,716.30; D&A and capex each $1,611.48; WC investment $179.05; other reinvestment $1,074.32; net borrowing $719.38; owner cash $5,182.31. Explicit PV is $16,726.89 and terminal-value PV is $36,271.28.

Terminal business reinvestment is 20.31%, implying 18.46% RONIC; ΔNOPAT/ΔIC is 17.80%. The acquisition program itself earns inadequate returns, but the remaining workflow base retains structural switching costs. If integration damage spreads to the core installed base, this terminal return is too high.

## O5 — Federal Restriction

Federal contracting restrictions or channel impairment reduce revenue initially; commercial workflows continue and compliance investment redirects the business. Value is **$48.44/share**, or **$47.10** with net borrowing zero.

### Income and owner cash

| P | End | Subscription | PS | Revenue | Op. margin | Op. income | Interest | Tax | Net income | SBC | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 15,246.21 | 409.58 | 15,655.79 | 8.78% | 1,374.70 | 313.70 | 265.25 | 795.75 | 2,348.37 | 1,252.46 | 547.95 | (156.56) | 156.56 | (404.36) | 1,095.91 | 1,000.74 |
| 2 | 2028-11-12 | 14,941.28 | 389.10 | 15,330.39 | 10.86% | 1,665.61 | 309.70 | 325.42 | 1,030.49 | 1,992.95 | 1,073.13 | 536.56 | (76.65) | 153.30 | (263.97) | 1,226.43 | 1,022.67 |
| 3 | 2029-11-12 | 15,987.17 | 408.56 | 16,395.73 | 15.72% | 2,577.17 | 325.64 | 517.85 | 1,733.68 | 1,803.53 | 983.74 | 573.85 | 81.98 | 163.96 | (94.10) | 1,803.53 | 1,373.29 |
| 4 | 2030-11-12 | 17,266.15 | 437.16 | 17,703.31 | 16.87% | 2,986.99 | 344.84 | 607.70 | 2,034.46 | 1,770.33 | 885.17 | 619.62 | 177.03 | 177.03 | 50.80 | 1,996.75 | 1,388.38 |
| 5 | 2031-11-12 | 18,474.78 | 463.39 | 18,938.17 | 18.10% | 3,426.91 | 374.68 | 702.01 | 2,350.22 | 1,799.13 | 852.22 | 662.84 | 151.51 | 189.38 | 86.96 | 2,285.67 | 1,451.26 |
| 6 | 2032-11-12 | 19,583.27 | 486.56 | 20,069.82 | 19.20% | 3,853.36 | 379.46 | 799.00 | 2,674.90 | 1,856.46 | 802.79 | 702.44 | 140.49 | 200.70 | 138.23 | 2,572.29 | 1,491.41 |
| 7 | 2033-11-12 | 20,660.35 | 508.45 | 21,168.80 | 20.33% | 4,303.56 | 387.07 | 900.79 | 3,015.70 | 1,905.19 | 804.41 | 740.91 | 127.01 | 211.69 | 157.95 | 2,898.46 | 1,534.58 |
| 8 | 2034-11-12 | 21,693.36 | 528.79 | 22,222.15 | 21.47% | 4,772.07 | 395.75 | 1,006.55 | 3,369.76 | 1,999.99 | 800.00 | 777.78 | 111.11 | 222.22 | 178.56 | 3,237.22 | 1,565.10 |
| 9 | 2035-11-12 | 22,723.80 | 549.94 | 23,273.74 | 22.63% | 5,266.46 | 405.57 | 1,118.00 | 3,742.88 | 2,094.64 | 814.58 | 814.58 | 116.37 | 232.74 | 200.37 | 3,594.15 | 1,586.76 |
| 10 | 2036-11-12 | 23,746.37 | 571.94 | 24,318.31 | 23.79% | 5,785.57 | 416.59 | 1,234.86 | 4,134.11 | 2,188.65 | 851.14 | 851.14 | 121.59 | 243.18 | 209.36 | 3,978.70 | 1,604.00 |

### Operating balance sheet

| P | NWC | Net fixed/intangibles | Other net operating assets | Invested capital | Debt | Common operating capital |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (3,352.56) | 5,813.49 | 9,943.56 | 12,404.49 | 7,119.64 | 5,284.85 |
| 2 | (3,429.21) | 5,276.93 | 10,096.86 | 11,944.58 | 6,855.67 | 5,088.91 |
| 3 | (3,347.23) | 4,867.03 | 10,260.82 | 11,780.62 | 6,761.57 | 5,019.05 |
| 4 | (3,170.20) | 4,601.48 | 10,437.85 | 11,869.14 | 6,812.37 | 5,056.76 |
| 5 | (3,018.69) | 4,412.10 | 10,627.23 | 12,020.64 | 6,899.33 | 5,121.31 |
| 6 | (2,878.20) | 4,311.75 | 10,827.93 | 12,261.48 | 7,037.56 | 5,223.92 |
| 7 | (2,751.19) | 4,248.25 | 11,039.62 | 12,536.67 | 7,195.51 | 5,341.16 |
| 8 | (2,640.08) | 4,226.02 | 11,261.84 | 12,847.78 | 7,374.07 | 5,473.71 |
| 9 | (2,523.71) | 4,226.02 | 11,494.58 | 13,196.89 | 7,574.45 | 5,622.45 |
| 10 | (2,402.12) | 4,226.02 | 11,737.76 | 13,561.67 | 7,783.81 | 5,777.85 |

Terminal revenue is $25,230.24 million; operating margin 23.79%; NI $4,292.30; D&A and capex each $883.06; WC investment $126.15; other reinvestment $252.30; net borrowing $217.22; owner cash $4,131.07. Explicit PV is $14,018.19 and terminal-value PV is $28,913.58.

Terminal business reinvestment is only 8.19%, implying 45.80% RONIC; ΔNOPAT/ΔIC is 44.14%. This is the most fragile terminal-return assumption. The government-authorization moat has failed in this outcome, so only structural switching costs in the surviving commercial installed base support excess returns. Higher continuing compliance or commercial reinvestment would reduce value.

## Financing and owner-cash reconciliation

For every period:

\[
\text{Net investment}
=\text{capex}-\text{D\&A}+\Delta WC+\text{other reinvestment}
\]

\[
\text{Net borrowing}=57.40\%\times\text{net investment}
\]

\[
\text{Owner cash}
=\text{NI common}+\text{D\&A}-\text{capex}-\Delta WC-\text{other reinvestment}+\text{net borrowing}
\]

SBC remains inside GAAP operating expense and net income and is never added back.

Because the weigh-stage bridges assumed zero net borrowing while this stage must apply `L`, terminal owner-cash margins become 21.91%, 18.12%, 11.48%, 14.47%, and 16.37% for O1–O5. This is a required financing treatment, not a change in the operating outcome. The zero-borrow values show its valuation effect separately.

Existing debt is not subtracted again: current principal is represented through opening interest and the debt roll-forward. Excess assets are added once. No dividend or buyback accretion is modeled.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Control Layer | 0.22 | **$127.33** |
| O2 | Workflow Compounder | 0.48 | **$96.17** |
| O3 | Suite Compression | 0.19 | **$45.86** |
| O4 | Acquisition Overreach | 0.08 | **$58.06** |
| O5 | Federal Restriction | 0.03 | **$48.44** |
|  | **Probability-weighted scenario value** | **1.000000000** | **$88.98** |