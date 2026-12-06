**Constants —** `r = 9.56% = 5.15%` U.S. Treasury nominal 10-year par yield, observed 2026-11-13 ([Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)) `+ 4.41%` Damodaran implied U.S. ERP, trailing 12-month adjusted payout, dated 2026-11-01 ([Damodaran, “Equity Risk Premiums,” November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date **2026-11-15**; diluted shares **1,151.677 million ADS-equivalent shares**, held constant; valuation-date excess assets **€12,838.494 million**; `L = €10,234m debt / €43,719m operating invested capital = 23.408587%`; schedules are **nominal € millions**, except percentages and **€ per ADS-equivalent share**.

# SAP SE — Model Stage

All sources were retrieved on 2026-11-15, approximately 02:16–02:28 CST. Facts are reported amounts; derived figures reproduce in [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/SAP/SAP-20261115T074403Z-000a/workings/03-model-dcf.ps1>); judgments are identified. The script begins with the known decimal check `10 / 4 = 2.5`, uses decimal arithmetic and repeated decimal discount-factor multiplication, and verifies probabilities sum exactly to 1.00.

No market quote, consensus estimate, analyst price target or reverse DCF entered the model.

## Common balance-sheet and timing construction

### Excess assets

Research identified:

- Excess liquid assets: **€6,260 million**, comprising €9,364 million September cash less the €4,000 million operating-cash judgment plus €896 million of specifically identified liquid securities.
- Equity investments: **€6,716 million** at 2025 year-end.
- Total before the valuation-date bridge: **€12,976 million**.

SAP spent **€137.505885 million** repurchasing shares from 2026-10-01 through 2026-11-06. Because the diluted share estimate already recognizes those purchases, that cash is deducted from excess assets: `12,976 − 137.505885 = €12,838.494115 million`. [SAP, “Share Buy-Back Program 2026,” Tranche 2 daily table, October 1–November 6](https://www.sap.com/investors/en/stock/share-buy-back/2026.html).

Operating cash generated or spent from October 1 through November 15 is not disclosed and is conservatively assigned zero. No TechWolf acquisition cash is included because the acquisition remained pending and its consideration was undisclosed.

### Debt, invested capital and financing

Debt is the €8,550 million September nominal funded debt plus the latest separately disclosed €1,684 million lease liability, or **€10,234 million**. September total equity was €46,461 million. Opening operating invested capital is therefore:

`€46,461m equity + €10,234m debt − €12,976m separately valued assets = €43,719m`.

The lease figure is from December 2025 because SAP did not disclose an exact September lease balance; that date mismatch is a limitation. [SAP Q3 2026 Statement, balance sheet pp. 9–10 and cash-flow statement p. 11](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm); [SAP 2025 Form 20-F, Notes D.5 and E.1, including lease liabilities and capital structure](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

Each outcome uses:

`net borrowing = 23.408587% × (capex − D&A + working-capital investment + other reinvestment)`.

Existing debt is sustainably refinanced. Interest is charged on opening debt at 3.5% in period 1, 3.75% in periods 2–3 and 4.0% thereafter. This is a judgment anchored to SAP’s 2023–25 effective debt rates of 3.49%, 3.84% and 3.23%, its A1/A+ stable ratings, lack of financial covenants and its 2027–33 maturity profile. [SAP 2025 Form 20-F, Note E.3, “Financial Debt,” including effective rates and covenants](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm); [SAP, Fixed Income, ratings, commercial-paper program and maturity profile](https://www.sap.com/investors/en/stock/fixed-income.html).

Because the cash flows are levered equity cash flows and include net borrowing, debt is not deducted again from value.

## Period 1 construction

Period 1 ends 2027-11-15. It contains only receipts after the valuation date:

- SAP’s derived FY2026 total-revenue guide proxy is `€36,800m × 1.106 = €40,700.8m`.
- Less reported nine-month revenue of €29,703 million gives implied Q4 revenue of €10,997.8 million.
- Only 46 of Q4’s 92 days remain after November 15: **€5,498.9 million**.
- The rest is 319/365 of each outcome’s FY2027 representative revenue.

SAP’s 10.6% total-revenue statement is constant-currency guidance, so the €40,700.8 million proxy is derived rather than directly guided nominal revenue. [SAP Q3 2026 Statement, outlook pp. 3–4](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm).

The Q3 annualized run rates are derived as follows:

- Revenue: `€10,270m × 4 = €41,080m`.
- Non-IFRS operating margin excluding acquisition, restructuring and litigation adjustments: **29.5%**.
- Capex: `(€521m nine-month − €354m H1) × 4 = €668m`, or **1.6261%** of revenue.
- D&A: `(€954m nine-month − €621m H1) × 4 = €1,332m`, or **3.2425%**.
- Non-IFRS tax rate: **25.8%**.

[SAP Q3 2026 Statement, pp. 2, 9–15 and adjustment tables pp. 16–17](https://www.sec.gov/Archives/edgar/data/1000184/000110465926118617/tm2628113d1_ex99-1.htm); [SAP H1 2026 Interim Report, cash-flow and supplementary tables pp. 27 and 45–46](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm).

### Period 1 comparison

“Margin” is operating margin; outcome margins are IFRS-like and include SBC and acquisition-related charges. Guidance and run-rate margins are non-IFRS.

| Outcome | Line | Outcome | Guidance or derived midpoint | Latest quarter annualized, excluding one-offs | Management target or signed-contract evidence |
|---|---|---:|---:|---:|---|
| O1 | Revenue | 44,627 | 40,701 FY2026 proxy | 41,080 | 2027 growth expected to accelerate; current cloud backlog €24,144m |
| O1 | Margin | 27.0% | 29.483% non-IFRS | 29.5% non-IFRS | 2027 non-IFRS expense growth targeted at 80%–90% of revenue growth |
| O1 | Capex | 937; 2.1% | €1.1bn combined capex/proceeds/leasing; not capex-only | 668; 1.626% | No quantified period-1 capex target |
| O1 | D&A | 1,428; 3.2% | None | 1,332; 3.243% | None |
| O1 | Tax | 29.0% | Approximately 29% non-IFRS | 25.8% non-IFRS | None |
| O2 | Revenue | 43,205 | 40,701 | 41,080 | Same unquantified acceleration target and backlog |
| O2 | Margin | 24.0% | 29.483% | 29.5% | Expense-growth target, but deferral limits operating leverage |
| O2 | Capex | 951; 2.2% | €1.1bn combined measure | 668; 1.626% | None |
| O2 | D&A | 1,426; 3.3% | None | 1,332; 3.243% | None |
| O2 | Tax | 29.0% | Approximately 29% | 25.8% | None |
| O3 | Revenue | 45,695 | 40,701 | 41,080 | Acceleration target, €24,144m backlog and live paid AI-unit contracts/pricing |
| O3 | Margin | 29.0% | 29.483% | 29.5% | 80%–90% expense-growth target; no quantified AI-profit target |
| O3 | Capex | 1,142; 2.5% | €1.1bn combined measure | 668; 1.626% | €20bn-plus long-term sovereign-cloud investment is not period-specific |
| O3 | D&A | 1,508; 3.3% | None | 1,332; 3.243% | None |
| O3 | Tax | 29.0% | Approximately 29% | 25.8% | None |
| O4 | Revenue | 41,426 | 40,701 | 41,080 | Backlog exists, but no management disintermediation target |
| O4 | Margin | 20.0% | 29.483% | 29.5% | Expense-growth target is not achieved in this outcome |
| O4 | Capex | 1,036; 2.5% | €1.1bn combined measure | 668; 1.626% | None |
| O4 | D&A | 1,450; 3.5% | None | 1,332; 3.243% | None |
| O4 | Tax | 29.0% | Approximately 29% | 25.8% | None |

SAP’s guidance and targets are from the [Q3 2026 Statement, outlook pp. 3–4](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf). The €1.1 billion combined expenditure/lease measure is from the [H1 2026 Interim Report, p. 19](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm). AI pricing is from [SAP, “Software Packages and Pricing—Business AI,” Base AI, Premium AI and AI Unit sections](https://www.sap.com/products/artificial-intelligence/pricing.html). Sovereign-cloud commitments are from [SAP Sovereign Cloud, investment and customer statistics](https://www.sap.com/products/security-and-sovereignty.html).

Required deviation explanations:

- O1, O2 and O3 period-1 revenue is respectively 9.6%, 6.2% and 12.3% above the FY2026 proxy because period 1 consists principally of 2027, when management expects acceleration. O3 is also 11.2% above the Q3 run rate because paid AI consumption becoming material defines that outcome.
- O2 and O4 operating margins are more than 10% below the adjusted Q3 run rate because migration deferral and disintermediation respectively prevent the guided operating leverage. The forecast remains IFRS-like, while the comparator excludes acquisition charges.
- Capex ratios exceed the Q3 run rate by 29%–54%. The Q3 rate is below SAP’s 2021–25 range of approximately 2.0%–3.0%; the forecasts retain spending on cloud capacity, sovereign deployments and AI infrastructure.
- The 29% tax rate is 12.4% above the adjusted Q3 rate because the quarter benefited from equity-security tax effects. Those investments are separately valued and their income and related tax effects are removed.
- D&A differs by less than 10% from its run rate.

## Assumption register

| Assumption | Definition and units | Period and value | Outcomes | Evidence and classification | Uncertainty |
|---|---|---|---|---|---|
| Revenue path | Total revenue; ATS is residual after Core Services | O1 growth P2–P10: 10%, 10%, 8%, 8%, 6%, 6%, 6%, 6%, 5%; O2: 6%, 6%, 4%, 4%, then 3%; O3: 13%, 13%, 11%, 11%, 10%, 10%, 9%, 8%, 5%; O4: 1%, −2%, −2%, −2%, −4%, −4%, −3%, −1.5%, 0.5% | Outcome-specific | Judgment based on Q3 cloud backlog growth of 26% constant currency, Cloud ERP growth of 28%, support decline and each retained mechanism. [Q3 Statement, pp. 1–4](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf) | SAP does not disclose migration cohorts, AI revenue or agent-driven churn |
| Core Services | Segment revenue; period-1 share, then annual growth | P1 shares: O1 9.5%, O2 10.5%, O3 8.5%, O4 11.5%. Subsequent growth ranges from −8% to +1% depending on outcome | Outcome-specific | H1 Core revenue €1,910m versus €1,989m; SAP expected only a slight 2026 increase while directing services toward cloud adoption. [H1 Report, segment table pp. 32–33 and outlook p. 18](https://www.sec.gov/Archives/edgar/data/1000184/000110465926087251/tm2621275d1_ex99-2.htm) | Segment reporting is non-IFRS and only half-yearly |
| Gross and operating margins | Percent of revenue; operating margin includes SBC and acquisition charges | Gross P1/Y5/Y10: O1 73.1/75.0/76.5%; O2 72.5/72.0/73.0%; O3 74.0/78.0/80.0%; O4 70.0/63.0/58.0%. Operating: O1 27.0/31.5/32.5%; O2 24.0/24.5/26.0%; O3 29.0/36.0/39.0%; O4 20.0/15.0/11.0% | Outcome-specific | Q3 IFRS gross/operating margins were 73.1%/28.5%. Five-year operating margins ranged from 13.6% to 26.1%; management expects 2027 expense growth below revenue growth. [Q3 Statement, pp. 2 and 13](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf); SAP Forms 20-F 2021–25, Item 18 consolidated income statements | O3 requires paid AI usage and delivery leverage not yet disclosed; O4 assumes substantial pricing and utilization loss |
| D&A and capex | Percent of revenue | D&A P1/Y5/Y10: O1 3.2/2.5/2.0%; O2 3.3/3.0/2.5%; O3 3.3/2.5/2.0%; O4 3.5/3.5/3.0%. Capex: O1 2.1/2.0/1.8%; O2 2.2/2.2/2.0%; O3 2.5/2.2/2.2%; O4 2.5/2.5/2.2% | Outcome-specific | Five-year capex was 2.0%–3.0% of revenue; D&A declined from 5.7% to 3.6%. Q3 annualized rates were 1.63% and 3.24%. [SAP Forms 20-F 2021–25, Item 18 cash flows and Note B.3](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm) | Cloud infrastructure may reside with hyperscalers and appear in operating costs rather than capex |
| Working capital | Cash investment as percent of incremental revenue | O1 5%; O2 2%; O3 8%; O4 2%, causing releases when revenue falls | Outcome-specific | TTM investment €195m against a €2,587m revenue increase, about 7.5%; annual WC/revenue ranged from −1.7% to +1.8%. [Q3 Statement, cash-flow statement p. 11](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf); Forms 20-F 2021–25 | Contract-billing timing makes annual movements volatile |
| Other reinvestment | Acquisitions and other identified reinvestment, percent of revenue | P1/Y5/Y10: O1 3.0/2.5/2.9%; O2 3.0/3.0/3.6%; O3 4.0/3.5/2.8%; O4 3.0/2.5/2.03% | Outcome-specific | TTM acquisition cash was €1,831m, or 4.65% of revenue; 2025 was €702m. Goodwill reached €31,216m. [Q3 Statement, pp. 11 and 18–21](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf) | SAP does not disclose acquisition-cohort returns; this is the largest reinvestment judgment |
| SBC | Expense embedded in operating profit and NI; never added back | P1/Y5/Y10: O1 4.5/4.0/3.5%; O2 5.0/4.8/4.5%; O3 5.0/4.5/4.0%; O4 5.5/5.5/5.0% | Outcome-specific | Historical SBC/revenue was approximately 4.6%–7.9%. [SAP Forms 20-F 2021–25, Note B.3 and cash flows](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm) | Award mix and share-price movements remain uncertain |
| Tax and NCI | Tax on PBT; NCI deducted after tax | Tax 29% in P1, fading to 28%; NCI 0.2% of revenue | All | 2026 non-IFRS guidance approximately 29%; nine-month IFRS rate 26.6%, affected by equity securities. NCI was €63m on €29,703m nine-month revenue. [Q3 Statement, pp. 4, 9 and 13](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf) | Country mix, equity gains and tax disputes can change IFRS tax |
| Terminal growth | Nominal perpetual growth | O1 3.0%; O2 2.5%; O3 3.5%; O4 1.5% | Outcome-specific | Judgment anchored to the ECB’s 2% medium-term inflation objective. [ECB, “Two per cent inflation target,” quantitative-target section](https://www.ecb.europa.eu/mopo/strategy/pricestab/html/index.en.html) | Real growth overlay is outcome-dependent; all rates remain below `r` |
| Financial income | Income from excess assets | Zero | All | Investments are valued separately, so their finance income and equity gains are removed | Also removes income on the operating-cash minimum, making the treatment conservative |
| Shares | ADS-equivalent diluted count | 1,151.677m, constant | All | Derived from issued shares, buybacks through November 6, employee reissuance and the latest diluted increment | Exact post-June award reissuance and purchases after November 6 were unavailable |

## Owner-cash and valuation method

For every period:

`Owner cash = NI attributable to common + D&A − capex − WC investment − other reinvestment + net borrowing`.

SBC remains inside NI. Dividends and buybacks are distributions and are not forecast. Any owner funding need would be a negative owner-cash flow discounted at `r`; none of the representative schedules produces a negative annual owner-cash flow.

Terminal value is `period-11 owner cash / (r − g)`, measured at the end of period 10. All values below are positive before applying the common-equity floor, so the floor does not bind.

---

# O1 — Suite migration compounding

RISE/S/4HANA migration remains the principal mechanism. ATS revenue compounds while Core Services contracts and later stabilizes. AI improves suite economics but does not become a separately material paid platform. Revenue reaches €62,985 million in period 5 and €83,492 million in period 10.

### Income and segment schedule

| P | End date | ATS rev. | Core rev. | Revenue | Growth | Gross profit | Gross margin | Operating profit | Op. margin | Interest | PBT | Tax | NCI | NI common | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 40,388 | 4,240 | 44,627 | 13.3% | 32,623 | 73.1% | 12,049 | 27.0% | 358 | 11,691 | 3,390 | 89 | 8,212 | 2,008 |
| 2 | 2028-11-15 | 45,020 | 4,070 | 49,090 | 10.0% | 36,118 | 73.6% | 13,807 | 28.1% | 394 | 13,413 | 3,856 | 98 | 9,459 | 2,148 |
| 3 | 2029-11-15 | 50,092 | 3,907 | 53,999 | 10.0% | 39,986 | 74.1% | 15,795 | 29.3% | 404 | 15,391 | 4,386 | 108 | 10,897 | 2,295 |
| 4 | 2030-11-15 | 54,529 | 3,790 | 58,319 | 8.0% | 43,462 | 74.5% | 17,714 | 30.4% | 443 | 17,272 | 4,879 | 117 | 12,276 | 2,406 |
| 5 | 2031-11-15 | 59,270 | 3,714 | 62,985 | 8.0% | 47,238 | 75.0% | 19,840 | 31.5% | 456 | 19,385 | 5,428 | 126 | 13,831 | 2,519 |
| 6 | 2032-11-15 | 63,087 | 3,677 | 66,764 | 6.0% | 50,273 | 75.3% | 21,164 | 31.7% | 470 | 20,694 | 5,794 | 134 | 14,766 | 2,604 |
| 7 | 2033-11-15 | 67,092 | 3,677 | 70,770 | 6.0% | 53,502 | 75.6% | 22,575 | 31.9% | 485 | 22,091 | 6,185 | 142 | 15,764 | 2,689 |
| 8 | 2034-11-15 | 71,320 | 3,695 | 75,016 | 6.0% | 56,937 | 75.9% | 24,080 | 32.1% | 502 | 23,578 | 6,602 | 150 | 16,826 | 2,776 |
| 9 | 2035-11-15 | 75,784 | 3,732 | 79,517 | 6.0% | 60,592 | 76.2% | 25,684 | 32.3% | 521 | 25,163 | 7,046 | 159 | 17,958 | 2,863 |
| 10 | 2036-11-15 | 79,723 | 3,770 | 83,492 | 5.0% | 63,872 | 76.5% | 27,135 | 32.5% | 542 | 26,593 | 7,446 | 167 | 18,980 | 2,922 |

### Owner-cash bridge and operating balance sheet

| P | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | OCF margin | Invested capital, open→close | Debt, open→close | Closing operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 8,212 | 1,428 | 937 | 262 | 1,339 | 260 | 7,361 | 16.5% | 43,719→44,829 | 10,234→10,494 | 34,335 |
| 2 | 9,459 | 1,485 | 1,019 | 223 | 1,411 | 273 | 8,564 | 17.4% | 44,829→45,997 | 10,494→10,767 | 35,230 |
| 3 | 10,897 | 1,539 | 1,107 | 245 | 1,485 | 304 | 9,902 | 18.3% | 45,997→47,295 | 10,767→11,071 | 36,224 |
| 4 | 12,276 | 1,560 | 1,181 | 216 | 1,531 | 320 | 11,228 | 19.3% | 47,295→48,663 | 11,071→11,391 | 37,272 |
| 5 | 13,831 | 1,575 | 1,260 | 233 | 1,575 | 349 | 12,687 | 20.1% | 48,663→50,156 | 11,391→11,741 | 38,415 |
| 6 | 14,766 | 1,602 | 1,309 | 189 | 1,723 | 379 | 13,527 | 20.3% | 50,156→51,774 | 11,741→12,120 | 39,654 |
| 7 | 15,764 | 1,628 | 1,359 | 200 | 1,882 | 425 | 14,375 | 20.3% | 51,774→53,588 | 12,120→12,544 | 41,044 |
| 8 | 16,826 | 1,650 | 1,410 | 212 | 2,055 | 475 | 15,273 | 20.4% | 53,588→55,615 | 12,544→13,019 | 42,597 |
| 9 | 17,958 | 1,670 | 1,463 | 225 | 2,242 | 529 | 16,227 | 20.4% | 55,615→57,876 | 13,019→13,548 | 44,328 |
| 10 | 18,980 | 1,670 | 1,503 | 199 | 2,421 | 574 | 17,101 | 20.5% | 57,876→60,329 | 13,548→14,122 | 46,207 |

### Terminal and value

| Terminal revenue | Op. margin | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 85,997 | 32.5% | 1,720 | 1,548 | 125 | 2,494 | 2,447 | 573 | 17,670 |

Terminal reinvestment rate is **12.16%** of NOPAT; `g / reinvestment rate = 24.67%`. The operating-balance-sheet incremental return is **23.95%** and overall terminal ROIC is **32.69%**.

| PV periods 1–10 | Terminal value at P10 | PV terminal | Excess assets | Unfloored/reportable equity | Per share | Zero-net-borrowing | Hold P5 ratios | r−100 bp | r+100 bp |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 73,976 | 269,365 | 108,099 | 12,838 | 194,913 | **€169.24** | €165.01 | €168.30 | €200.10 | €146.64 |

---

# O2 — Migration deferral

Customers retain SAP as a system of record but extend maintenance, use hybrid support or postpone cloud transformation. ATS grows more slowly and Core Services declines gradually. Revenue reaches €52,506 million in period 5 and €60,869 million in period 10.

### Income and segment schedule

| P | End date | ATS rev. | Core rev. | Revenue | Growth | Gross profit | Gross margin | Operating profit | Op. margin | Interest | PBT | Tax | NCI | NI common | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 38,668 | 4,536 | 43,205 | 9.7% | 31,323 | 72.5% | 10,369 | 24.0% | 358 | 10,011 | 2,903 | 86 | 7,021 | 2,160 |
| 2 | 2028-11-15 | 41,487 | 4,310 | 45,797 | 6.0% | 33,145 | 72.4% | 11,048 | 24.1% | 392 | 10,657 | 3,064 | 92 | 7,501 | 2,267 |
| 3 | 2029-11-15 | 44,450 | 4,094 | 48,545 | 6.0% | 35,074 | 72.3% | 11,772 | 24.3% | 400 | 11,372 | 3,241 | 97 | 8,034 | 2,379 |
| 4 | 2030-11-15 | 46,556 | 3,930 | 50,486 | 4.0% | 36,413 | 72.1% | 12,306 | 24.4% | 437 | 11,870 | 3,353 | 101 | 8,415 | 2,449 |
| 5 | 2031-11-15 | 48,693 | 3,812 | 52,506 | 4.0% | 37,804 | 72.0% | 12,864 | 24.5% | 447 | 12,417 | 3,477 | 105 | 8,835 | 2,520 |
| 6 | 2032-11-15 | 50,345 | 3,736 | 54,081 | 3.0% | 39,047 | 72.2% | 13,412 | 24.8% | 458 | 12,954 | 3,627 | 108 | 9,219 | 2,563 |
| 7 | 2033-11-15 | 52,005 | 3,699 | 55,704 | 3.0% | 40,329 | 72.4% | 13,982 | 25.1% | 470 | 13,511 | 3,783 | 111 | 9,617 | 2,607 |
| 8 | 2034-11-15 | 53,676 | 3,699 | 57,375 | 3.0% | 41,654 | 72.6% | 14,573 | 25.4% | 484 | 14,089 | 3,945 | 115 | 10,029 | 2,651 |
| 9 | 2035-11-15 | 55,397 | 3,699 | 59,096 | 3.0% | 43,022 | 72.8% | 15,188 | 25.7% | 499 | 14,688 | 4,113 | 118 | 10,457 | 2,695 |
| 10 | 2036-11-15 | 57,170 | 3,699 | 60,869 | 3.0% | 44,434 | 73.0% | 15,826 | 26.0% | 516 | 15,310 | 4,287 | 122 | 10,902 | 2,739 |

### Owner-cash bridge and operating balance sheet

| P | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | OCF margin | Invested capital, open→close | Debt, open→close | Closing operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7,021 | 1,426 | 951 | 76 | 1,296 | 210 | 6,334 | 14.7% | 43,719→44,616 | 10,234→10,444 | 34,172 |
| 2 | 7,501 | 1,477 | 1,008 | 52 | 1,374 | 224 | 6,769 | 14.8% | 44,616→45,573 | 10,444→10,668 | 34,905 |
| 3 | 8,034 | 1,529 | 1,068 | 55 | 1,456 | 246 | 7,230 | 14.9% | 45,573→46,623 | 10,668→10,914 | 35,709 |
| 4 | 8,415 | 1,552 | 1,111 | 39 | 1,515 | 260 | 7,564 | 15.0% | 46,623→47,734 | 10,914→11,174 | 36,560 |
| 5 | 8,835 | 1,575 | 1,155 | 40 | 1,575 | 280 | 7,920 | 15.1% | 47,734→48,930 | 11,174→11,454 | 37,476 |
| 6 | 9,219 | 1,568 | 1,168 | 32 | 1,687 | 309 | 8,209 | 15.2% | 48,930→50,249 | 11,454→11,762 | 38,486 |
| 7 | 9,617 | 1,560 | 1,181 | 32 | 1,805 | 341 | 8,500 | 15.3% | 50,249→51,707 | 11,762→12,104 | 39,603 |
| 8 | 10,029 | 1,549 | 1,193 | 33 | 1,928 | 376 | 8,800 | 15.3% | 51,707→53,312 | 12,104→12,480 | 40,833 |
| 9 | 10,457 | 1,536 | 1,206 | 34 | 2,057 | 412 | 9,109 | 15.4% | 53,312→55,072 | 12,480→12,892 | 42,181 |
| 10 | 10,902 | 1,522 | 1,217 | 35 | 2,191 | 450 | 9,429 | 15.5% | 55,072→56,995 | 12,892→13,342 | 43,653 |

### Terminal and value

| Terminal revenue | Op. margin | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 62,390 | 26.0% | 1,560 | 1,248 | 30 | 2,246 | 1,965 | 460 | 9,666 |

Terminal reinvestment rate is **16.82%**; `g / reinvestment rate = 14.86%`. The balance-sheet incremental return is **14.50%** and overall terminal ROIC is **20.14%**.

| PV periods 1–10 | Terminal value at P10 | PV terminal | Excess assets | Unfloored/reportable equity | Per share | Zero-net-borrowing | Hold P5 ratios | r−100 bp | r+100 bp |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 48,445 | 136,909 | 54,943 | 12,838 | 116,227 | **€100.92** | €97.66 | €99.50 | €116.16 | €89.48 |

---

# O3 — AI platform breakout

Premium AI Units, agents and Business Data Cloud become material paid layers across SAP and non-SAP data. The representative path requires both high ATS growth and operating leverage after paying inference, infrastructure and acquisition costs. Revenue reaches €71,890 million in period 5 and €107,521 million in period 10.

### Income and segment schedule

| P | End date | ATS rev. | Core rev. | Revenue | Growth | Gross profit | Gross margin | Operating profit | Op. margin | Interest | PBT | Tax | NCI | NI common | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 41,811 | 3,884 | 45,695 | 16.0% | 33,814 | 74.0% | 13,251 | 29.0% | 358 | 12,893 | 3,739 | 91 | 9,063 | 2,285 |
| 2 | 2028-11-15 | 48,062 | 3,573 | 51,635 | 13.0% | 38,726 | 75.0% | 15,878 | 30.8% | 401 | 15,477 | 4,450 | 103 | 10,924 | 2,517 |
| 3 | 2029-11-15 | 55,060 | 3,287 | 58,347 | 13.0% | 44,344 | 76.0% | 18,963 | 32.5% | 420 | 18,543 | 5,285 | 117 | 13,142 | 2,772 |
| 4 | 2030-11-15 | 61,708 | 3,057 | 64,766 | 11.0% | 49,870 | 77.0% | 22,182 | 34.3% | 470 | 21,712 | 6,134 | 130 | 15,449 | 2,995 |
| 5 | 2031-11-15 | 69,016 | 2,874 | 71,890 | 11.0% | 56,074 | 78.0% | 25,880 | 36.0% | 494 | 25,386 | 7,108 | 144 | 18,134 | 3,235 |
| 6 | 2032-11-15 | 76,349 | 2,730 | 79,079 | 10.0% | 61,998 | 78.4% | 28,943 | 36.6% | 521 | 28,422 | 7,958 | 158 | 20,305 | 3,479 |
| 7 | 2033-11-15 | 84,366 | 2,621 | 86,987 | 10.0% | 68,546 | 78.8% | 32,359 | 37.2% | 550 | 31,809 | 8,907 | 174 | 22,728 | 3,740 |
| 8 | 2034-11-15 | 92,273 | 2,542 | 94,815 | 9.0% | 75,094 | 79.2% | 35,840 | 37.8% | 581 | 35,259 | 9,872 | 190 | 25,197 | 3,982 |
| 9 | 2035-11-15 | 99,909 | 2,492 | 102,401 | 8.0% | 81,511 | 79.6% | 39,322 | 38.4% | 615 | 38,707 | 10,838 | 205 | 27,664 | 4,198 |
| 10 | 2036-11-15 | 105,029 | 2,492 | 107,521 | 5.0% | 86,017 | 80.0% | 41,933 | 39.0% | 649 | 41,284 | 11,559 | 215 | 29,509 | 4,301 |

### Owner-cash bridge and operating balance sheet

| P | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | OCF margin | Invested capital, open→close | Debt, open→close | Closing operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,063 | 1,508 | 1,142 | 505 | 1,828 | 460 | 7,556 | 16.5% | 43,719→45,686 | 10,234→10,694 | 34,991 |
| 2 | 10,924 | 1,601 | 1,252 | 475 | 2,001 | 498 | 9,294 | 18.0% | 45,686→47,813 | 10,694→11,192 | 36,621 |
| 3 | 13,142 | 1,692 | 1,371 | 537 | 2,188 | 563 | 11,300 | 19.4% | 47,813→50,217 | 11,192→11,755 | 38,462 |
| 4 | 15,449 | 1,749 | 1,473 | 513 | 2,348 | 605 | 13,468 | 20.8% | 50,217→52,803 | 11,755→12,361 | 40,443 |
| 5 | 18,134 | 1,797 | 1,582 | 570 | 2,516 | 672 | 15,936 | 22.2% | 52,803→55,674 | 12,361→13,032 | 42,641 |
| 6 | 20,305 | 1,898 | 1,740 | 575 | 2,657 | 720 | 17,951 | 22.7% | 55,674→58,748 | 13,032→13,752 | 44,996 |
| 7 | 22,728 | 2,001 | 1,914 | 633 | 2,801 | 783 | 20,165 | 23.2% | 58,748→62,094 | 13,752→14,535 | 47,559 |
| 8 | 25,197 | 2,086 | 2,086 | 626 | 2,920 | 830 | 22,480 | 23.7% | 62,094→65,641 | 14,535→15,366 | 50,275 |
| 9 | 27,664 | 2,150 | 2,253 | 607 | 3,011 | 871 | 24,815 | 24.2% | 65,641→69,361 | 15,366→16,236 | 53,124 |
| 10 | 29,509 | 2,150 | 2,365 | 410 | 3,011 | 851 | 26,725 | 24.9% | 69,361→72,996 | 16,236→17,087 | 55,909 |

### Terminal and value

| Terminal revenue | Op. margin | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 111,284 | 39.0% | 2,226 | 2,448 | 301 | 3,116 | 3,640 | 852 | 27,746 |

Terminal reinvestment rate is **11.65%**; `g / reinvestment rate = 30.05%`. The balance-sheet incremental return is **29.03%** and overall terminal ROIC is **41.77%**.

| PV periods 1–10 | Terminal value at P10 | PV terminal | Excess assets | Unfloored/reportable equity | Per share | Zero-net-borrowing | Hold P5 ratios | r−100 bp | r+100 bp |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 96,162 | 457,859 | 183,743 | 12,838 | 292,744 | **€254.19** | €247.24 | €236.67 | €308.72 | €215.38 |

---

# O4 — Agent disintermediation

Outside agents capture the user interface and orchestration layer while SAP increasingly supplies lower-value transaction records. Revenue contracts before stabilizing as a smaller nominally growing system-of-record business.

### Income and segment schedule

| P | End date | ATS rev. | Core rev. | Revenue | Growth | Gross profit | Gross margin | Operating profit | Op. margin | Interest | PBT | Tax | NCI | NI common | SBC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 36,662 | 4,764 | 41,426 | 5.2% | 28,998 | 70.0% | 8,285 | 20.0% | 358 | 7,927 | 2,299 | 83 | 5,545 | 2,278 |
| 2 | 2028-11-15 | 37,362 | 4,478 | 41,840 | 1.0% | 28,556 | 68.3% | 7,845 | 18.8% | 391 | 7,454 | 2,124 | 84 | 5,246 | 2,301 |
| 3 | 2029-11-15 | 36,794 | 4,209 | 41,003 | −2.0% | 27,267 | 66.5% | 7,176 | 17.5% | 398 | 6,777 | 1,898 | 82 | 4,798 | 2,255 |
| 4 | 2030-11-15 | 36,226 | 3,957 | 40,183 | −2.0% | 26,019 | 64.8% | 6,530 | 16.3% | 431 | 6,098 | 1,677 | 80 | 4,341 | 2,210 |
| 5 | 2031-11-15 | 35,660 | 3,719 | 39,380 | −2.0% | 24,809 | 63.0% | 5,907 | 15.0% | 437 | 5,470 | 1,477 | 79 | 3,914 | 2,166 |
| 6 | 2032-11-15 | 34,271 | 3,534 | 37,805 | −4.0% | 23,439 | 62.0% | 5,368 | 14.2% | 443 | 4,925 | 1,330 | 76 | 3,520 | 2,041 |
| 7 | 2033-11-15 | 32,900 | 3,392 | 36,292 | −4.0% | 22,138 | 61.0% | 4,863 | 13.4% | 448 | 4,416 | 1,192 | 73 | 3,151 | 1,923 |
| 8 | 2034-11-15 | 31,913 | 3,290 | 35,204 | −3.0% | 21,122 | 60.0% | 4,436 | 12.6% | 452 | 3,984 | 1,076 | 70 | 2,838 | 1,831 |
| 9 | 2035-11-15 | 31,451 | 3,225 | 34,676 | −1.5% | 20,459 | 59.0% | 4,092 | 11.8% | 456 | 3,635 | 982 | 69 | 2,584 | 1,768 |
| 10 | 2036-11-15 | 31,624 | 3,225 | 34,849 | 0.5% | 20,212 | 58.0% | 3,833 | 11.0% | 460 | 3,373 | 911 | 70 | 2,393 | 1,742 |

### Owner-cash bridge and operating balance sheet

| P | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | OCF margin | Invested capital, open→close | Debt, open→close | Closing operating equity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5,545 | 1,450 | 1,036 | 41 | 1,243 | 203 | 4,880 | 11.8% | 43,719→44,588 | 10,234→10,437 | 34,151 |
| 2 | 5,246 | 1,464 | 1,046 | 8 | 1,203 | 186 | 4,638 | 11.1% | 44,588→45,381 | 10,437→10,623 | 34,758 |
| 3 | 4,798 | 1,435 | 1,025 | −17 | 1,128 | 164 | 4,261 | 10.4% | 45,381→46,082 | 10,623→10,787 | 35,295 |
| 4 | 4,341 | 1,406 | 1,005 | −16 | 1,055 | 149 | 3,853 | 9.6% | 46,082→46,718 | 10,787→10,936 | 35,782 |
| 5 | 3,914 | 1,378 | 984 | −16 | 984 | 135 | 3,474 | 8.8% | 46,718→47,293 | 10,936→11,071 | 36,222 |
| 6 | 3,520 | 1,285 | 922 | −32 | 910 | 121 | 3,125 | 8.3% | 47,293→47,808 | 11,071→11,191 | 36,617 |
| 7 | 3,151 | 1,198 | 864 | −30 | 839 | 111 | 2,787 | 7.7% | 47,808→48,283 | 11,191→11,302 | 36,981 |
| 8 | 2,838 | 1,127 | 817 | −22 | 781 | 105 | 2,494 | 7.1% | 48,283→48,732 | 11,302→11,408 | 37,325 |
| 9 | 2,584 | 1,075 | 784 | −11 | 737 | 102 | 2,252 | 6.5% | 48,732→49,167 | 11,408→11,509 | 37,658 |
| 10 | 2,393 | 1,045 | 767 | 3 | 707 | 101 | 2,062 | 5.9% | 49,167→49,599 | 11,509→11,610 | 37,989 |

### Terminal and value

| Terminal revenue | Op. margin | D&A | Capex | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 35,372 | 11.0% | 1,061 | 778 | 10 | 718 | 446 | 104 | 2,089 |

Terminal reinvestment rate is **15.69%**; `g / reinvestment rate = 9.56%`. The balance-sheet incremental return is **9.42%** and overall terminal ROIC is **5.70%**.

| PV periods 1–10 | Terminal value at P10 | PV terminal | Excess assets | Unfloored/reportable equity | Per share | Zero-net-borrowing | Hold P5 ratios | r−100 bp | r+100 bp |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 22,730 | 25,922 | 10,403 | 12,838 | 45,971 | **€39.92** | €38.94 | €45.20 | €42.93 | €37.52 |

## Terminal returns and moat requirement

Research’s 2025 reported ROIC check was **19.50%**. The marginal terminal returns are 24.67%, 14.86%, 30.05% and 9.56% for O1–O4.

- **O1:** The excess return is assigned to the ATS segment’s named **operational/data/process switching-cost moat**. Mission-critical workflows, custom code, integrations, data conversion, retraining and interruption risks protect retained demand beyond period 10. It ends through replatforming, open interoperability, AI abstraction, regulation or failed migration.
- **O2:** The same structural switching-cost moat persists because customers defer migration but retain SAP cores. Lower growth and margin reduce the marginal return to 14.86%.
- **O3:** The 30.05% marginal return requires both the structural switching-cost moat and the **outcome-dependent Business Network network effect** to remain active. The network component ends if multi-homing, interoperability, rival density or transaction migration prevents SAP from retaining paid activity.
- **O4:** No moat-supported excess return is assumed; marginal return is set equal to `r`, and overall terminal ROIC is below `r`.

The support-contract component of switching costs is time-boxed by the European Commission’s July 2026 commitments through July 2036. It therefore contributes no terminal excess return. [European Commission, “Commission accepts binding commitments by SAP,” duration and global-remedy sections, July 9, 2026](https://competition-policy.ec.europa.eu/about/news/commission-accepts-binding-commitments-sap-address-competition-concerns-about-services-its-popular-2026-07-09_en).

## Combined sensitivity and scenario value

| Measure | O1 | O2 | O3 | O4 | Probability-weighted |
|---|---:|---:|---:|---:|---:|
| Main value | 169.24 | 100.92 | 254.19 | 39.92 | **154.52** |
| Net borrowing set to zero | 165.01 | 97.66 | 247.24 | 38.94 | **150.36** |
| Ratios held at period 5 | 168.30 | 99.50 | 236.67 | 45.20 | **151.10** |
| `r = 8.56%` | 200.10 | 116.16 | 308.72 | 42.93 | **182.95** |
| `r = 10.56%` | 146.64 | 89.48 | 215.38 | 37.52 | **133.81** |

The **€154.52** weighted result is a scenario value, not a statistical expectation.

## Limitations

- €6,324 million of the separately valued equity portfolio was Level 3 at 2025 year-end. Carrying amount may differ materially from realizable value. [SAP 2025 Form 20-F, Note D.6 and auditor critical-audit-matter discussion](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).
- The September lease liability, exact valuation-date shares and October-to-November operating cash are unavailable.
- SAP does not disclose AI revenue, paid consumption, migration-cohort economics, churn, acquisition-cohort returns or mature cloud contribution margins. O3 therefore has the greatest assumption risk.
- O1–O3 terminal values remain sensitive to sustained margins and acquisition efficiency. The period-5-ratio sensitivity explicitly removes the modeled post-period-5 ratio improvement.
- Constant-currency guidance is used to anchor nominal euro schedules; currency differences remain in the outcome uncertainty.
- The owner-cash treatment assumes acquisitions are necessary recurring reinvestment. Treating them as discretionary would increase value but would also assume acquired revenue and technology persist without replenishment.

## Change log

The Weigh stage’s O4 net-debt-repayment statement was inconsistent with the required financing rule: no facility, covenant, rating or lender evidence supported a different lender share in O4. The model therefore applies common `L` to O4 without changing its mechanism or probability.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 | O4 | 10% → 10% | Not previously valued → **€39.92**; negative net borrowing replaced by `L × net investment` |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Suite migration compounding | 47% | **€169.24** |
| O2 | Migration deferral | 25% | **€100.92** |
| O3 | AI platform breakout | 18% | **€254.19** |
| O4 | Agent disintermediation | 10% | **€39.92** |
|  | **Probability-weighted scenario value** | **100%** | **€154.52** |