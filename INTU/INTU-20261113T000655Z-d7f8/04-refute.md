# INTU refutation

## Findings

The main DCF arithmetic reproduces to the cent, but the forecast did not consistently implement the outcomes defined in the Weigh stage. Correcting that mismatch raises the probability-weighted scenario value from **$392.61 to $435.06 per share**, a **+$42.45 estimate**.

The material issue is upward, not downward:

- O2 and O4 were modeled with consolidated growth materially below their defined outcome ranges.
- O3 was also below its range late in the forecast.
- O5 assumed initial declines of 5.4%–5.5%, although the defined mechanism specified negative 3% to positive 2%.
- O1 entered its terminal fade earlier than its outcome definition implied.

I corrected the schedules to the midpoints of the defined ranges, then began the terminal fade in periods 8–10 to comply with the separate requirement that period-10 growth be within about two percentage points of terminal growth. This midpoint-and-fade placement is a judgment; therefore the resulting value changes are tagged estimates.

Three other errors do not change the main values:

1. The baseline bridge classified SPV loan funding as financial borrowing. Under the policy it is an operating liability. Correct classification changes other reinvestment from $292 million to $336 million and corporate net borrowing from $1.692 billion to $1.736 billion; owner cash remains $6.587 billion.
2. The loan-funding denominator omitted $94 million of consumer loans. The supported funded share is approximately **54.710%**, not 57.772%.
3. The “pre-fade” sensitivity changed only the terminal-year ratios. A true hold sensitivity must also hold period-5 growth and operating ratios through periods 6–10.

The principal competitive barriers are in place today, but their durability should be called **outcome-dependent**, not structural across the entire distribution: O1–O4 assume the QuickBooks and Consumer barriers persist, while O5 explicitly assumes material erosion. This relabeling has no value effect because the schedules already condition excess returns that way.

No financial filing or earnings release published after the valuation date was available. Intuit scheduled FY2027 first-quarter results for November 19, seven days after the valuation date. [Intuit, “Intuit to Announce First-Quarter Fiscal Year 2027 Results on Nov. 19,” released October 29, 2026, announcement paragraphs 1–2; retrieved November 12, 2026, 19:13 CST](https://investors.intuit.com/news-events/press-releases/detail/1330/intuit-to-announce-first-quarter-fiscal-year-2027-results-on-nov-19).

## Source register

All factual financial inputs below come from primary company or government records:

- **S1 — Fiscal 2026 filing:** [Intuit Inc., Form 10-K for the year ended July 31, 2026, SEC accession 0000896878-26-000037](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), particularly pp. 55–59, 72–77 and 92–94; retrieved November 12, 2026, 19:13 CST.
- **S2 — Guidance:** [Intuit, “Intuit Hosts Investor Day, Reaffirms First-Quarter and Fiscal 2027 Guidance,” September 17, 2026](https://investors.intuit.com/news-events/press-releases/detail/1323/intuit-hosts-investor-day-reaffirms-first-quarter-and-fiscal-2027-guidance), full-year and first-quarter guidance tables; retrieved November 12, 2026, 19:13 CST.
- **S3 — Latest reported quarter:** [Intuit, FY2026 fourth-quarter earnings release, SEC Exhibit 99.01](https://investors.intuit.com/sec-filings/all-sec-filings/content/0000896878-26-000029/fy26q4earningspressrelease.htm), Tables A, B1 and D; retrieved November 12, 2026, 19:13 CST.
- **S4 — Treasury:** [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 12, 2026 row, 10-year column; retrieved November 12, 2026, 19:13 CST.
- **S5 — ERP:** [Aswath Damodaran, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), November 1, 2026 trailing-12-month adjusted-payout ERP; retrieved November 12, 2026, 19:13 CST.
- **S6 — Competitive evidence:** [Intuit, 2026 Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), particularly slides 73–76, 90–92, 103–107 and 118–126; retrieved November 12, 2026, 19:13 CST.
- **S7 — Pending acquisition:** [Intuit, “Intuit to Acquire AI-Native Revenue Management Platform Sequence,” October 15, 2026](https://investors.intuit.com/news-events/press-releases/detail/1327/intuit-to-acquire-ai-native-revenue-management-platform-sequence), transaction-description and financial-terms paragraph; retrieved November 12, 2026, 19:13 CST.

The independent calculation is in [04-refute-audit.ps1](/C:/Users/Dylan/projects/company-reports/INTU/INTU-20261113T000655Z-d7f8/workings/04-refute-audit.ps1). It passed the required decimal test, uses repeated decimal discount factors, and does not import the Model-stage calculation.

## Constants reverified

**Facts and derived amounts:** \(r=9.51\%=5.10\%+4.41\%\). Treasury’s November 12, 2026 nominal 10-year par yield was 5.10% [S4]; Damodaran’s November 1 trailing-12-month adjusted-payout ERP was 4.41% [S5]. Decimal addition reproduced 0.0510 + 0.0441 = 0.0951.

Valuation date: **November 12, 2026**. Diluted shares: **268.236 million**. Provisional excess assets: **$3,298.214 million**. Corporate debt: **$5,949 million**. Opening invested capital: **$21,243 million**. Thus:

\[
L=\frac{5{,}949}{21{,}243}=28.0045191\%.
\]

Schedules are USD millions except percentages and per-share amounts.

The Treasury rate, ERP, share count, excess assets, debt, invested capital and probabilities all withstand recomputation.

## Baseline and owner-cash bridge

No FY2027 interim filing existed by the valuation date, so current- and prior-year YTD components are zero for the latest-filed TTM calculation.

| Line | Latest fiscal year | Current YTD | Prior-year YTD | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 21,448 | 0 | 0 | **21,448** |
| Net income attributable to common | 4,566 | 0 | 0 | **4,566** |
| D&A | 846 | 0 | 0 | **846** |
| Capex | 221 | 0 | 0 | **221** |
| Working-capital investment | 4 | 0 | 0 | **4** |

These figures agree with Intuit’s statements of operations and cash flows [S1, pp. 55–59].

### Corrected mechanical bridge

| Owner-cash line | USD millions | Classification |
|---|---:|---|
| Net income attributable to common | 4,566 | Sourced fact |
| Plus D&A | 846 | Sourced fact |
| Less capex | (221) | Sourced fact |
| Less working-capital investment | (4) | Derived from filed operating-asset/liability changes |
| Less owner-funded loan reinvestment | (336) | Derived |
| Plus corporate net borrowing | 1,736 | Sourced fact |
| **Mechanical owner cash** | **6,587** | **Derived** |

The corrected loan-reinvestment derivation is:

| Period | Net notes investment | Net SPV operating funding | Owner-funded reinvestment | Percent of revenue |
|---|---:|---:|---:|---:|
| FY2024 | 236 | 155 | 81 | 0.497% |
| FY2025 | 724 | 429 | 295 | 1.567% |
| FY2026 | 292 | (44) | 336 | 1.567% |

For FY2026, net notes investment is \(6{,}755-2{,}210-4{,}253=292\). Because SPV borrowing fell $44 million, owners supplied \(292-(-44)=336\). The $1.736 billion senior-note proceeds are the financial net borrowing. Intuit states that the $970 million SPV facilities are non-recourse and may be settled only from the corresponding SPV assets [S1, pp. 59 and 77].

The TTM one-off inventory also rechecks: $293 million restructuring, $174 million of gains in the earnings reconciliation/$180 million in the broader long-term-investment disclosure, a roughly $3 million deferred-compensation asset/liability mismatch, and a $4 million business-disposal loss [S1, pp. 42, 55 and 93; S3, Table B1]. No omitted impairment was found.

### Loan funding share

The prior denominator used $1.679 billion. The filing instead supports, approximately:

\[
\frac{\$970}{\$1{,}500\text{ business HFI}+\$94\text{ consumer HFI}+\$179\text{ HFS}}
=54.710\%.
\]

The $1.5 billion business amount is rounded by Intuit, so 54.710% is itself approximate [S1, Notes Receivable and Debt notes, pp. 73–77]. This correction does not change value because the forecasts directly model the owner-funded residual rather than multiplying gross loan growth by this share.

## Corrected outcome implementation

The original versus defined consolidated growth paths were:

| Outcome | Defined periods 2–5 | Originally modeled periods 2–5 | Defined periods 6–10 | Originally modeled periods 6–10 |
|---|---:|---:|---:|---:|
| O1 | 10%–12% | 10.18% falling to 7.94% | 7%–9% | 7.26% falling to 4.48% |
| O2 | 7%–9% | 5.71% falling to 4.95% | 5%–7% | 4.47% falling to 3.31% |
| O3 | 5%–7% | 5.75% falling to 4.82% | 4%–6% | 4.24% falling to 2.53% |
| O4 | 3%–6% | approximately 1.7% | 2%–4% | approximately 1.4%–1.6% |
| O5 | (3)%–2% | (5.48)% to (2.49)% | 0%–3% | (1.32)% recovering to 1.98% |

The corrected growth assumptions are judgments chosen without reference to a market quote or resulting valuation:

| Outcome | Periods 2–5 | Periods 6–7 | Period 8 | Period 9 | Period 10 | Terminal \(g\) |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 11.0% | 8.0% | 6.5% | 5.5% | 4.8% | 3.8% |
| O2 | 8.0% | 6.0% | 5.0% | 4.5% | 4.0% | 3.5% |
| O3 | 6.0% | 5.0% | 4.0% | 3.5% | 3.0% | 3.0% |
| O4 | 4.5% | 3.0% | 2.7% | 2.4% | 2.2% | 2.0% |
| O5 | (0.5)% | 1.5% | 1.8% | 2.0% | 2.0% | 1.5% |

The original relative Business, Consumer and Mailchimp revenue mix is retained within each period. Only consolidated scale is corrected. Margins, D&A, capex, working capital, other reinvestment, interest, tax, \(L\), terminal growth and probabilities are unchanged.

## Period-1 tests

Period 1 ends November 12, 2027. FY2027 guidance is $23.279–$23.512 billion of revenue and $7.408–$7.490 billion of GAAP operating income [S2, full-year guidance table]. The latest quarter had $4.354 billion of revenue and $475 million of reported operating income; adding back the quarter’s $293 million restructuring charge gives a 17.64% normalized quarterly margin [S3, Table A].

| Outcome | Revenue | Versus guidance midpoint | Margin | Guidance midpoint | Capex | D&A |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 24,105.82 | +3.036% | 32.30% | 31.839% | 265.16 | 855.76 |
| O2 | 23,802.90 | +1.741% | 31.84% | 31.839% | 249.93 | 845.00 |
| O3 | 23,733.71 | +1.446% | 31.20% | 31.839% | 261.07 | 842.55 |
| O4 | 23,565.41 | +0.726% | 31.50% | 31.839% | 212.09 | 836.57 |
| O5 | 22,348.55 | (4.475)% | 25.00% | 31.839% | 290.53 | 793.37 |

O1 is more than 2% above the FY2027 midpoint because period 1 includes approximately three and a half months of the following fiscal year and represents the high-growth platform mechanism. O5 is below guidance because it assumes the displacement mechanism becomes visible during the period.

Every period-1 revenue is 28%–38% above the annualized fourth quarter. That does not establish an error: Intuit’s tax revenue is concentrated from November through April, while the May–July fourth quarter is seasonally weak [S1, “Seasonality,” p. 46]. D&A is within 10% of the $872 million fourth-quarter annualized run rate. Capex is above the approximately $154 million quarterly run rate but uses 0.9%–1.3% of revenue, within the filed five-year range and around FY2026’s 1.03%.

Known post-balance-sheet debt repayment, dividend and repurchase movements are reflected in opening debt, equity and excess assets. Unknown August–November operating cash and Sequence consideration are not separately counted.

## Corrected annual schedules

P1 through P10 end on November 12 of 2027 through 2036, respectively. Owner cash follows the policy bridge and SBC remains expensed in net income.

### O1 — Platform flywheel

| P | Revenue | Growth | Op. margin | NI common | D&A | Capex | WC | Other reinv. | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 24,105.82 | — | 32.30% | 5,697.31 | 855.76 | 265.16 | 48.21 | 313.38 | (64.13) | 5,862.19 |
| 2 | 26,757.46 | 11.00% | 33.50% | 6,583.01 | 869.62 | 321.09 | 53.51 | 347.85 | (41.21) | 6,688.96 |
| 3 | 29,700.78 | 11.00% | 34.50% | 7,559.71 | 891.02 | 386.11 | 59.40 | 386.11 | (16.64) | 7,602.48 |
| 4 | 32,967.87 | 11.00% | 35.50% | 8,663.56 | 906.62 | 461.55 | 65.94 | 428.58 | 13.85 | 8,627.96 |
| 5 | 36,594.33 | 11.00% | 36.20% | 9,824.13 | 914.86 | 548.91 | 73.19 | 475.73 | 51.24 | 9,692.40 |
| 6 | 39,521.88 | 8.00% | 36.80% | 10,805.40 | 909.00 | 632.35 | 79.04 | 513.78 | 88.54 | 10,577.77 |
| 7 | 42,683.63 | 8.00% | 37.30% | 11,847.24 | 939.04 | 725.62 | 85.37 | 554.89 | 119.53 | 11,539.93 |
| 8 | 45,458.07 | 6.50% | 37.60% | 12,729.08 | 954.62 | 818.25 | 90.92 | 590.95 | 152.76 | 12,336.35 |
| 9 | 47,958.26 | 5.50% | 37.80% | 13,509.90 | 959.17 | 911.21 | 95.92 | 623.46 | 188.03 | 13,026.51 |
| 10 | 50,260.26 | 4.80% | 38.00% | 14,238.59 | 1,005.21 | 1,005.21 | 100.52 | 653.38 | 211.13 | 13,695.81 |

### O2 — Business-led growth

| P | Revenue | Growth | Op. margin | NI common | D&A | Capex | WC | Other reinv. | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23,802.90 | — | 31.84% | 5,539.74 | 845.00 | 249.93 | 47.61 | 285.63 | (73.32) | 5,728.24 |
| 2 | 25,707.13 | 8.00% | 32.50% | 6,120.58 | 835.48 | 282.78 | 51.41 | 308.49 | (53.99) | 6,259.39 |
| 3 | 27,763.70 | 8.00% | 33.20% | 6,778.36 | 832.91 | 333.16 | 55.53 | 333.16 | (31.10) | 6,858.32 |
| 4 | 29,984.80 | 8.00% | 33.80% | 7,472.77 | 824.58 | 389.80 | 59.97 | 359.82 | (4.20) | 7,483.57 |
| 5 | 32,383.59 | 8.00% | 34.20% | 8,175.71 | 809.59 | 453.37 | 64.77 | 388.60 | 27.21 | 8,105.77 |
| 6 | 34,326.60 | 6.00% | 34.50% | 8,755.66 | 789.51 | 514.90 | 68.65 | 411.92 | 57.68 | 8,607.38 |
| 7 | 36,386.20 | 6.00% | 34.70% | 9,347.67 | 800.50 | 582.18 | 72.77 | 436.63 | 81.52 | 9,138.10 |
| 8 | 38,205.51 | 5.00% | 34.80% | 9,849.88 | 802.32 | 649.49 | 76.41 | 458.47 | 106.99 | 9,574.82 |
| 9 | 39,924.75 | 4.50% | 34.90% | 10,330.36 | 798.50 | 718.65 | 79.85 | 479.10 | 134.17 | 9,985.43 |
| 10 | 41,521.74 | 4.00% | 35.00% | 10,778.82 | 830.43 | 830.43 | 83.04 | 498.26 | 162.79 | 10,360.30 |

### O3 — Consumer-led recovery

| P | Revenue | Growth | Op. margin | NI common | D&A | Capex | WC | Other reinv. | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23,733.71 | — | 31.20% | 5,407.55 | 842.55 | 261.07 | 71.20 | 166.14 | (96.37) | 5,655.32 |
| 2 | 25,157.73 | 6.00% | 31.50% | 5,794.58 | 817.63 | 301.89 | 75.47 | 176.10 | (73.98) | 5,984.76 |
| 3 | 26,667.20 | 6.00% | 32.00% | 6,260.16 | 800.02 | 346.67 | 80.00 | 186.67 | (52.28) | 6,394.56 |
| 4 | 28,267.23 | 6.00% | 32.50% | 6,754.83 | 777.35 | 395.74 | 84.80 | 197.87 | (27.71) | 6,826.06 |
| 5 | 29,963.26 | 6.00% | 33.00% | 7,277.02 | 749.08 | 449.45 | 89.89 | 209.74 | 0.00 | 7,277.02 |
| 6 | 31,461.43 | 5.00% | 33.30% | 7,722.32 | 723.61 | 503.38 | 94.38 | 220.23 | 26.43 | 7,654.37 |
| 7 | 33,034.50 | 5.00% | 33.50% | 8,168.66 | 726.76 | 561.59 | 99.10 | 231.24 | 46.26 | 8,049.75 |
| 8 | 34,355.88 | 4.00% | 33.60% | 8,526.17 | 721.47 | 618.41 | 103.07 | 240.49 | 67.35 | 8,353.03 |
| 9 | 35,558.33 | 3.50% | 33.70% | 8,857.37 | 711.17 | 675.61 | 106.67 | 248.91 | 89.62 | 8,626.97 |
| 10 | 36,625.08 | 3.00% | 33.80% | 9,153.69 | 732.50 | 732.50 | 109.88 | 256.38 | 102.57 | 8,890.01 |

### O4 — Installed-base harvest

| P | Revenue | Growth | Op. margin | NI common | D&A | Capex | WC | Other reinv. | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 23,565.41 | — | 31.50% | 5,421.37 | 836.57 | 212.09 | 23.57 | 117.83 | (135.29) | 5,769.18 |
| 2 | 24,625.85 | 4.50% | 32.50% | 5,855.92 | 800.34 | 246.26 | 24.63 | 123.13 | (113.79) | 6,148.46 |
| 3 | 25,734.02 | 4.50% | 33.50% | 6,329.65 | 772.02 | 283.07 | 25.73 | 128.67 | (93.69) | 6,570.51 |
| 4 | 26,892.05 | 4.50% | 34.50% | 6,828.68 | 739.53 | 322.70 | 26.89 | 134.46 | (71.54) | 7,012.61 |
| 5 | 28,102.19 | 4.50% | 35.20% | 7,286.97 | 702.55 | 365.33 | 28.10 | 140.51 | (47.22) | 7,408.36 |
| 6 | 28,945.25 | 3.00% | 35.70% | 7,622.38 | 665.74 | 405.23 | 28.95 | 144.73 | (24.32) | 7,684.90 |
| 7 | 29,813.61 | 3.00% | 36.00% | 7,926.15 | 655.90 | 447.20 | 29.81 | 149.07 | (8.35) | 7,947.62 |
| 8 | 30,618.58 | 2.70% | 36.20% | 8,190.38 | 642.99 | 489.90 | 30.62 | 153.09 | 8.57 | 8,168.34 |
| 9 | 31,353.43 | 2.40% | 36.30% | 8,416.02 | 627.07 | 533.01 | 31.35 | 156.77 | 26.34 | 8,348.30 |
| 10 | 32,043.20 | 2.20% | 36.40% | 8,628.70 | 640.86 | 576.78 | 32.04 | 160.22 | 35.89 | 8,536.42 |

### O5 — Workflow displacement

| P | Revenue | Growth | Op. margin | NI common | D&A | Capex | WC | Other reinv. | Net borrowing | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 22,348.55 | — | 25.00% | 4,026.04 | 793.37 | 290.53 | 111.74 | 44.70 | (97.01) | 4,275.43 |
| 2 | 22,236.80 | (0.50)% | 20.00% | 3,151.84 | 722.70 | 333.55 | 111.18 | 44.47 | (65.39) | 3,319.94 |
| 3 | 22,125.62 | (0.50)% | 16.00% | 2,464.87 | 663.77 | 376.14 | 110.63 | 44.25 | (37.18) | 2,560.44 |
| 4 | 22,014.99 | (0.50)% | 13.00% | 1,946.99 | 605.41 | 396.27 | 110.07 | 44.03 | (15.41) | 1,986.61 |
| 5 | 21,904.92 | (0.50)% | 12.00% | 1,758.48 | 547.62 | 438.10 | 109.52 | 43.81 | 12.27 | 1,726.94 |
| 6 | 22,233.49 | 1.50% | 13.00% | 1,954.73 | 511.37 | 511.37 | 111.17 | 44.47 | 43.58 | 1,842.68 |
| 7 | 22,566.99 | 1.50% | 14.50% | 2,242.23 | 496.47 | 586.74 | 112.83 | 45.13 | 69.52 | 2,063.51 |
| 8 | 22,973.20 | 1.80% | 16.00% | 2,542.83 | 482.44 | 666.22 | 114.87 | 45.95 | 96.50 | 2,294.73 |
| 9 | 23,432.66 | 2.00% | 17.00% | 2,772.66 | 468.65 | 749.85 | 117.16 | 46.87 | 124.68 | 2,452.12 |
| 10 | 23,901.32 | 2.00% | 18.00% | 3,008.60 | 478.03 | 836.55 | 119.51 | 47.80 | 147.26 | 2,630.03 |

Every capital roll balances: closing invested capital equals opening invested capital plus net investment; closing debt equals opening debt plus net borrowing; and operating equity changes by the owner-funded share of net investment. The maximum reproduced imbalance was less than \(1.1\times10^{-24}\) million.

## Terminal economics and corrected valuation

| Outcome | Terminal revenue | Margin | NI common | D&A | Capex | WC | Other | Net investment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 52,170.15 | 38.0% | 14,781.10 | 1,043.40 | 1,043.40 | 104.34 | 678.21 | 782.55 | 219.15 | 14,217.69 |
| O2 | 42,975.01 | 35.0% | 11,158.39 | 859.50 | 859.50 | 85.95 | 515.70 | 601.65 | 168.49 | 10,725.23 |
| O3 | 37,723.84 | 33.8% | 9,431.53 | 754.48 | 754.48 | 113.17 | 264.07 | 377.24 | 105.64 | 9,159.94 |
| O4 | 32,684.06 | 36.4% | 8,804.45 | 653.68 | 588.31 | 32.68 | 163.42 | 130.74 | 36.61 | 8,710.33 |
| O5 | 24,259.84 | 18.0% | 3,051.32 | 485.20 | 849.09 | 121.30 | 48.52 | 533.72 | 149.46 | 2,667.07 |

| Outcome | Reinvestment rate | \(g/\)reinvestment | Balance-sheet RONIC | Relation to \(r\) |
|---|---:|---:|---:|---|
| O1 | 5.194% | 73.163% | 70.484% | Above \(r\); conditional on QuickBooks and Consumer barriers persisting |
| O2 | 5.263% | 66.500% | 64.251% | Above \(r\); conditional mainly on QuickBooks workflow captivity |
| O3 | 3.893% | 77.064% | 74.819% | Above \(r\); conditional on Consumer trust/familiarity and remaining Business barriers |
| O4 | 1.446% | 138.320% | 135.608% | Above \(r\); accounting-light harvest path, conditional on retained customer captivity |
| O5 | 16.082% | 9.327% | 9.189% | Below the 9.51% hurdle; no terminal moat invoked |

The high O1–O4 returns are not calculation errors. Intuit expenses substantial R&D, customer acquisition and workflow development through the income statement, so accounting invested capital understates the full economic investment base. Nevertheless, Intuit does not disclose product-level invested capital or maintenance reinvestment. The exact magnitude of sustainable excess return therefore remains unresolved; there is no primary-evidence basis for substituting a different terminal return.

| Outcome | PV periods 1–10 | Terminal value at P10 | PV terminal value | Excess assets | Equity value | Per share | Per share, no net borrowing |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 58,352.34 | 248,996.40 | 100,381.87 | 3,298.21 | 162,032.43 | **604.07** | 598.02 |
| O2 | 49,065.58 | 178,456.44 | 71,943.98 | 3,298.21 | 124,307.77 | **463.43** | 459.11 |
| O3 | 44,521.51 | 140,705.65 | 56,724.90 | 3,298.21 | 104,544.62 | **389.75** | 387.46 |
| O4 | 44,717.83 | 115,983.03 | 46,758.08 | 3,298.21 | 94,774.12 | **353.32** | 353.26 |
| O5 | 16,513.18 | 33,296.77 | 13,423.45 | 3,298.21 | 33,234.84 | **123.90** | 121.04 |

The corrected probability-weighted value is:

\[
0.25(604.07)+0.30(463.43)+0.12(389.75)+0.25(353.32)+0.08(123.90)
=\mathbf{\$435.06}.
\]

This is a scenario value, not a statistical expectation.

### Sensitivities

| Outcome | \(r-100\) bp | Corrected value | \(r+100\) bp | Full period-5-ratio hold |
|---|---:|---:|---:|---:|
| O1 | 738.51 | 604.07 | 510.02 | 690.48 |
| O2 | 557.06 | 463.43 | 396.63 | 512.84 |
| O3 | 460.27 | 389.75 | 338.08 | 415.26 |
| O4 | 407.49 | 353.32 | 311.95 | 371.91 |
| O5 | 138.98 | 123.90 | 112.19 | 100.90 |
| **Weighted** | **519.97** | **435.06** | **374.03** | **477.35** |

The corrected hold sensitivity keeps period-5 consolidated growth, margin, D&A, capex, working-capital and other-reinvestment ratios through periods 6–10, then applies the stated terminal growth. The original sensitivity changed only terminal-year ratios.

## Outcome, probability and moat challenges

### Outcomes and probabilities

The outcomes remain mutually exclusive:

- O1: both acquisition systems work.
- O2: Business works while Consumer only partly repairs.
- O3: Consumer repairs while Business underperforms.
- O4: neither acquisition reset scales, but incumbent barriers remain.
- O5: structural workflow displacement supersedes the four intact-barrier combinations.

Macroeconomic, regulation, cyber and tax-policy events remain conditions within these mechanisms, not overlapping standalone outcomes. O5 is operating impairment without default; the filing’s positive earnings, liquidity and unsecured facility do not support a separate default outcome [S1, Liquidity and Debt sections].

The probabilities sum exactly to 1.00. Their rationales are subjective but not missing or contradicted by the primary evidence, so they remain 25%, 30%, 12%, 25% and 8%.

### Competitive advantages

The moat mechanisms remain correctly assigned by segment:

| Item | Segment | Barrier conclusion | Corrected durability |
|---|---|---|---|
| QuickBooks accounting-data and workflow captivity | Global Business Solutions | In place: accumulated ledgers, payroll, payment, permission and accountant workflows create migration and retraining costs | **Outcome-dependent:** persists in O1–O4; AI/interoperability displacement is O5 |
| Embedded QuickBooks distribution | Global Business Solutions | In place: control of the ledger workflow provides an in-product attachment channel | **Outcome-dependent:** persists in O1–O4; loss of workflow control is O5 |
| TurboTax trust and preference | Consumer | In place but annually contestable: paid demand persists despite free substitutes, while annual purchasing and rival imports are erosion channels | **Outcome-dependent:** persists in O1–O4; trust/free-substitute displacement is O5 |
| Prior-return data and filing familiarity | Consumer | In place: prior returns and learned workflows lower repeat effort, although portability and prefill can erode it | **Outcome-dependent** |
| Credit Karma permissioned data and Lightbox evidence | Consumer | In place subject to continued user, bureau and lender access | **Outcome-dependent** |

The barriers’ benefits, end conditions and segment assignments do not change. Mailchimp still has no established terminal moat. Size, growth, recurring revenue and AI investment remain results or capabilities rather than independent barriers.

## Remaining limitation: excess assets

The $3.298 billion excess-asset figure remains provisional. Intuit disclosed July 31 cash and investments, the August $750 million debt repayment and October dividend, but not August–November operating cash, subsequent repurchases, or Sequence consideration. Sequence’s financial terms were expressly undisclosed [S1, pp. 46–48 and 77; S7].

No signed correction is supportable. Each $1 billion difference changes every outcome and the weighted value by:

\[
\$1{,}000\text{ million}/268.236\text{ million shares}=\$3.73\text{ per share}.
\]

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Assumption | The forecast’s consolidated growth did not implement the outcome definitions: O2 and O4 were below their ranges throughout most of the forecast; O3 faded below its range; O5 began below its stated downside range; and O1 faded early. Recommendation: use range midpoints through P5, midpoint late growth in P6–P7 and a P8–P10 terminal fade, retaining segment mix and every non-revenue assumption. | **Confirmed** | **Yes** | **Estimate:** O1 +$46.45; O2 +$56.60; O3 +$17.32; O4 +$41.62; O5 +$17.15; weighted **+$42.45** |
| **R2** | Calculation error | The TTM bridge treated SPV funding as financial borrowing, contrary to the policy and Intuit’s disclosure that the non-recourse SPV liabilities settle only from SPV assets. Correct bridge: other reinvestment $336 million and corporate net borrowing $1.736 billion, rather than $292 million and $1.692 billion. Mechanical owner cash remains $6.587 billion. FY2026 10-K, pp. 59 and 77. | **Confirmed** | **Yes** | O1–O5 and weighted: **$0.00 exact** |
| **R3** | Calculation error | The SPV-funded-share denominator omitted $94 million of consumer HFI loans. Correct approximate denominator is $1.773 billion, producing 54.710% rather than 57.772%. FY2026 10-K, Notes Receivable and Debt, pp. 73–77. | **Confirmed** | **Yes** | O1–O5 and weighted: **$0.00 exact** because the DCF directly models owner-funded reinvestment |
| **R4** | Calculation error | The reported “pre-fade” sensitivity changed only the terminal-year ratios. Recomputing periods 6–10 with period-5 growth and ratios changes the original-path sensitivities from O1 $549.53, O2 $408.51, O3 $373.35, O4 $310.63 and O5 $95.23 to $587.54, $424.76, $391.76, $312.20 and $86.53. | **Confirmed** | **Yes** | Main values: O1–O5 and weighted **$0.00**. Sensitivity correction: O1 +$38.02; O2 +$16.25; O3 +$18.42; O4 +$1.56; O5 −$8.70; weighted **+$16.28 exact** |
| **R5** | Assumption | Research labeled the current QuickBooks, TurboTax and Credit Karma barriers structural, but O5 explicitly assumes their material erosion. Recommendation: retain the barrier classifications but label durability outcome-dependent. Current company evidence still supports the barriers in O1–O4. | **Partly confirmed** | **Yes** | O1–O5 and weighted: **$0.00 exact**; this aligns labels with schedules |
| **R6** | Assumption | Challenge: the outcomes might overlap or omit a default tail. Evidence shows a two-axis intact-barrier grid with O5 superseding it; current earnings, liquidity and debt access do not support a separate default mechanism. | **Rejected** | **No** | O1–O5 and weighted: **$0.00** |
| **R7** | Assumption | Terminal RONIC of 64%–138% in O1–O4 is unusually high. It is arithmetically correct and conditional on named segment barriers, while O5 falls below \(r\). Product-level invested capital and maintenance reinvestment are not disclosed, so an evidence-based alternative return cannot be computed. | **Unresolved** | **No** | Cannot compute a signed effect without inventing product-level capital or a replacement fade |
| **R8** | Assumption | Period-1 revenue, margin, capex and D&A were retested against FY2027 guidance and the latest quarter. O1’s +3.036% revenue deviation is explained by the period extending into FY2028; fourth-quarter annualization is distorted by tax seasonality; capex ratios remain inside history. | **Rejected** | **No** | O1–O5 and weighted: **$0.00** |
| **R9** | Outside discrepancy | The $3.298 billion excess-asset figure cannot be updated for Sequence consideration or August–November cash because those amounts were undisclosed at the valuation date. The prior report already labeled it provisional. | **Unresolved** | **No** | Sign unknown; every $1 billion difference affects O1–O5 and weighted value by **±$3.73 per share** |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 Platform flywheel | $557.62 | **$557.62** |
| O2 Business-led growth | $406.83 | **$406.83** |
| O3 Consumer-led recovery | $372.43 | **$372.43** |
| O4 Installed-base harvest | $311.70 | **$311.70** |
| O5 Workflow displacement | $106.75 | **$106.75** |
| **Probability-weighted** | **$392.61** | **$392.61** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform flywheel | 25% | **$604.07** |
| O2 | Business-led growth | 30% | **$463.43** |
| O3 | Consumer-led recovery | 12% | **$389.75** |
| O4 | Installed-base harvest | 25% | **$353.32** |
| O5 | Workflow displacement | 8% | **$123.90** |
|  | **Probability-weighted scenario value** | **100%** | **$435.06** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 25% → 25% | $557.62 → **$604.07** |
| R1 | O2 | 30% → 30% | $406.83 → **$463.43** |
| R1 | O3 | 12% → 12% | $372.43 → **$389.75** |
| R1 | O4 | 25% → 25% | $311.70 → **$353.32** |
| R1 | O5 | 8% → 8% | $106.75 → **$123.90** |
| R2 | O1–O5 | Unchanged | Unchanged; bridge classification only |
| R3 | O1–O5 | Unchanged | Unchanged; supporting funding ratio only |
| R4 | O1–O5 | Unchanged | Main values unchanged; sensitivity corrected |
| R5 | O1–O5 | Unchanged | Unchanged; durability labels corrected |