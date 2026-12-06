**Constants — `r = 9.56% = 5.15% + 4.41%`**, using the U.S. Treasury’s November 13, 2026 nominal 10-year par yield and Damodaran’s November 1, 2026 implied U.S. ERP, trailing 12-month adjusted payout; valuation date **November 15, 2026**; diluted shares **7,957.746241 million**; excess assets **$4,867 million**; `L = $57,243m debt / $161,124m invested capital = 35.5272957474%`; schedules are **USD millions except per-share amounts**. Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, Nov. 13 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, Equity Risk Premiums, Nov. 1, 2026 current-ERP line](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm); [Walmart FY2027 Q2 Form 10-Q, cover page and Note 2](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000154/wmt-20260731.htm). All sources were retrieved November 15, 2026, 02:16–02:27 CST.

# Walmart Inc. — Model Stage

Labels: **S** = sourced fact, **D** = derived calculation, **J** = judgment. All calculations use unrounded decimal arithmetic in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/WMT/WMT-20261115T074405Z-1637/workings/03-model-dcf.ps1). The script reconciles all 40 annual owner-cash bridges, keeps debt/invested capital equal to `L`, and verifies that probabilities total 1.000000000.

## Principal result

The probability-weighted scenario value is **$32.29 per WMT share D**. This is a scenario value, not a statistical expectation or a comparison with the market quote.

No new evidence contradicted a weigh-stage outcome or probability. The model does supersede the weigh stage’s indicative net-borrowing percentages: the required financing rule makes borrowing equal to `35.5273% × net investment` in every outcome. This raises modeled financing relative to the earlier qualitative paths, particularly O4, but does not change its operating mechanism or probability.

## Rate, shares, excess assets and opening operating balance sheet

The equity hurdle uses only the required two terms:

\[
r=0.0515+0.0441=0.0956
\]

No company beta, debt spread, WACC or reverse DCF enters the rate.

Shares are the August 26, 2026 cover-page count of 7,933.746241 million plus the latest quarter’s 24 million dilutive share-based awards: **7,957.746241 million D**. Shares remain constant; there is no buyback accretion. [Walmart Q2 FY2027 10-Q, cover page and Note 2, lines 477–492](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000154/wmt-20260731.htm).

The $4,867 million excess asset is the July 31 fair value of Walmart’s equity and debt investments. Investment gains, losses and income are excluded from forecast earnings before adding the asset once to equity value. Cash excess remains zero because $5.0 billion was not freely transferable and the research-stage minimum operating-cash judgment exceeded freely available cash. [Walmart Q2 FY2027 10-Q, Note 4, lines 542–557; Liquidity, lines 1116–1120](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000154/wmt-20260731.htm).

Opening invested capital is:

| Opening operating balance sheet | Amount |
|---|---:|
| Current assets | 88,703 |
| Less accounts payable, accrued liabilities and accrued taxes | (95,138) |
| Operating working capital | **(6,435)** |
| PP&E, operating- and finance-lease ROU assets, goodwill and other long-term operating assets | **200,344** |
| Less operating-lease obligations and deferred tax/other operating liabilities | **(32,785)** |
| Invested capital | **161,124 D** |
| Debt, including finance leases | **57,243 D** |
| `L` | **35.5273% D** |

The underlying balance-sheet figures are in Walmart’s July 31, 2026 balance sheet, pages 5–6. Debt is $10,479 short-term borrowing + $3,470 current long-term debt + $36,462 long-term debt + $880 current and $5,952 long-term finance leases. Operating leases remain operating liabilities. [Walmart Q2 FY2027 10-Q, Condensed Consolidated Balance Sheets, lines 218–275](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000154/wmt-20260731.htm).

Because owner cash flow is after interest and includes net borrowing, debt is not subtracted again from equity value.

## Baseline and historical anchors

TTM segment revenue through July 31, 2026 is:

| Segment | Calculation | TTM revenue |
|---|---|---:|
| Walmart U.S. | 485,599 + 244,034 − 234,359 | **495,274 D** |
| Walmart International | 131,988 + 71,159 − 61,715 | **141,432 D** |
| Sam’s Club U.S. | 95,540 + 50,446 − 46,926 | **99,060 D** |
| Corporate and support | 36 + 49 − 11 | **74 D** |
| Total | Sum | **735,840 D** |

Sources: [Walmart FY2026 Form 10-K, segment information, pp. 76–78](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm); [Walmart Q2 FY2027 10-Q, segment table, lines 663–703](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000154/wmt-20260731.htm).

Historical ratios supporting margin and reinvestment assumptions are:

| Fiscal year | Common NI margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| 2022 | 2.387% | 1.861% | 2.288% | 1.152% | 0.203% |
| 2023 | 1.911% | 1.790% | 2.758% | (0.418)% | 0.258% |
| 2024 | 2.393% | 1.829% | 3.179% | (0.300)% | 0.323% |
| 2025 | 2.854% | 1.905% | 3.492% | (0.027)% | 0.407% |
| 2026 | 3.070% | 1.992% | 3.736% | (0.105)% | 0.505% |
| TTM July 2026 | 3.000% | 2.051% | 3.997% | 0.104% | Not separately filed |

Sources: [Walmart FY2026 10-K, Statements of Income and Cash Flows, pp. 52 and 56; Notes 3 and 7, pp. 63 and 77–78](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm); [Walmart FY2023 10-K, financial statements and share-compensation note](https://www.sec.gov/Archives/edgar/data/104169/000010416923000020/wmt-20230131.htm); [Walmart Q2 FY2027 10-Q, pp. 3, 7 and 14–19](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000154/wmt-20260731.htm).

SBC remains an operating expense and is not added back. The approximately 0.5% forward SBC burden is embedded in segment margins. FY2026 SBC included a $0.7 billion PhonePe modification charge, so the 0.5% assumption is conservative relative to recurring FY2026 expense. [Walmart FY2026 10-K, Note 3, lines 1945–1959](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm).

## Period 1 construction and comparisons

Period 1 runs from November 15, 2026 through November 15, 2027. It is modeled as 2.5 months at the FY2027 guidance run rate and 9.5 months at the relevant next-year outcome run rate.

| Outcome | FY2027 guided total-revenue proxy, annual rate | Implied next-year annual rate | Blended period-1 revenue |
|---|---:|---:|---:|
| O1 | 745,255 | 781,533 | **773,975** |
| O2 | 745,255 | 775,992 | **769,589** |
| O3 | 745,255 | 767,055 | **762,514** |
| O4 | 745,255 | 749,717 | **748,787** |

The proxy is FY2026 total revenue of $713,163 million grown by the 4.5% FY2027 net-sales guidance midpoint. It is not a company-provided total-revenue forecast because management’s formal guide applies to constant-currency net sales.

| Metric | O1 outcome | O2 outcome | O3 outcome | O4 outcome | Guidance | Latest-quarter annualized run rate, excluding one-offs | Outside-topic target |
|---|---:|---:|---:|---:|---|---|---|
| Revenue | 773,975; +5.18% | 769,589; +4.59% | 762,514; +3.62% | 748,787; +1.76% | FY2027 net sales +4% to +5% | 751,748 | About 4% annual sales |
| Operating margin | 4.54% | 4.43% | 4.01% | 2.57% | Adjusted OI growth +7% to +8.5%; no margin guide | **4.61% D** | OI grows faster than sales |
| Capex | 29,798; 3.85% | 29,244; 3.80% | 29,738; 3.90% | 29,952; 4.00% | About 4% of net sales | 29,988; 3.99% | 3.0%–3.5% |
| D&A | 15,866; 2.05% | 15,777; 2.05% | 15,632; 2.05% | 15,725; 2.10% | None | 15,700; 2.09% | None |
| Tax | 24.0% | 24.0% | 24.0% | 24.5% | 23.5%–24.5% | 24.8% adjusted | None |

Latest-quarter annual rates are Q2 multiplied by four: $187,937 million revenue, $7,497 million capex and $3,925 million D&A. The underlying operating-margin run rate is:

\[
7{,}876 \times (1+17.4\%-7.5\%) / 187{,}937=4.61\%.
\]

Management said the reported 17.4% adjusted operating-income growth contained approximately 750 basis points from tariff refunds. [Walmart Q2 FY2027 earnings release, pp. 1, 4, 10 and 15](https://corporate.walmart.com/content/dam/corporate/documents/newsroom/2026/08/20/walmart-releases-q2-fy27-earnings/q2-fy27-earnings-release.pdf); [Q2 call transcript, pp. 5–8](https://corporate.walmart.com/content/dam/corporate/documents/newsroom/2026/08/20/walmart-releases-q2-fy27-earnings/q2-fy27-earnings-call-transcript.pdf).

The longer-term target is management’s approximately 4% sales growth, operating income faster than sales and 3.0%–3.5% capex. [Walmart 2025 Investment Community Meeting, p. 13, lines 390–405](https://corporate.walmart.com/content/dam/corporate/documents/newsroom/events/walmart-investment-community-meeting-and-q-and-a-session/icm-2025-prepared-remarks-and-q-and-a.pdf).

### Required deviation explanations

- O1–O3 period-1 revenue is more than 2% above the guided total-revenue proxy because the period contains 9.5 months of the next fiscal year. O1 and O2 are also more than 10% above the long-term 4% growth target because their International and Sam’s Club growth is accretive and O1 additionally assumes platform monetization.
- O3’s 4.01% margin is more than 10% below the 4.61% underlying quarterly run rate because sustained rollbacks transfer procurement and platform gains to customers before volume elasticity recovers the gross-profit dollars.
- O4’s 2.57% margin is more than 10% below the run rate, and its revenue growth is materially below the 4% target, because its defining mechanism is unsuccessful conversion of ecommerce and automation investment into operating profit.
- Every outcome’s early capex ratio is more than 10% above the 3.25% long-term target midpoint. This is intentional: current guidance is approximately 4%, TTM capex is approximately 4%, and the schedules fade toward rather than begin at the long-term range.
- D&A and tax remain within 10% of their adjusted run rates. No quantified signed customer contract exists to override these figures.

### Cash between July 31 and November 15

Cash generated or spent from August 1 through the valuation date is not counted as a future receipt. Because no later balance sheet had been filed, July 31 operating assets and debt are used as a proxy for the valuation-date opening balance sheet, with no invented cash bridge.

Walmart completed the Vibe.co acquisition on August 4, but did not disclose consideration. Consequently, the model cannot adjust opening cash, debt, goodwill or invested capital for that transaction. This is an unresolved limitation; any undisclosed consideration reduces value unless offset by incremental cash flows already captured in the outcome paths. [Walmart, “Walmart Completes Acquisition of Vibe.co,” Aug. 4, 2026, lines 134–178](https://corporate.walmart.com/news/2026/08/04/walmart-completes-acquisition-of-vibe-co).

## Assumption register

| Assumption | Definition and units | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Segment growth | Annual revenue growth | See anchors below; annual interpolation is visible in schedules | All | Q2 U.S. sales +3.5%, International +7.9% constant currency and Sam’s transactions +7%; platform growth is faster but absolute platform revenue is undisclosed. |
| Segment margins | Segment OI/revenue; corporate cost/total revenue | See anchors below | All | Anchored to TTM segment results and platform, price-investment and cost evidence. Absolute ecommerce and advertising profit remain undisclosed. |
| Capex | Capex/revenue | 3.25%–4.00% | All | FY2022–FY2026 rose from 2.29% to 3.74%; TTM about 4%; current guide 4%; long-term target 3.0%–3.5%. |
| D&A | D&A/revenue | 2.05%–2.25% | All | FY2022–FY2026 range 1.79%–1.99%; current run rate 2.09%; elevated investment raises later depreciation. |
| Working capital | Annual operating WC investment/revenue | 0% O1/O2; 0.05% O3; 0.10% O4 | As stated | Five-year range −0.42% to +1.15%; TTM +0.10%. Downside paths assume less favorable supplier/inventory funding. |
| Other reinvestment | Capitalized technology/strategic assets outside reported capex; excludes acquisitions | 0.05%–0.15% revenue | All | Judgment reflecting other operating-asset requirements. If recurring acquisitions prove necessary, values are overstated because acquisitions are not separately forecast. |
| Tax | Tax/pre-tax income | 24%; O4 24.5% | All | FY2027 guidance 23.5%–24.5%; adjusted Q2 rate 24.8%. |
| NCI | NCI deduction/revenue | 0.08% | All | H1 FY2027 NCI was $323m, 0.088% of revenue; FY2026 was $377m, 0.053%. |
| SBC | Expense included in segment operating margins | About 0.5% revenue | All | FY2026 SBC/revenue 0.505%. It is not added back. |
| Interest | Interest/opening debt | 3.60%, 3.85%, 4.10%, 4.30%, 4.45%, 4.55%, 4.65%, 4.70%, 4.75%, 4.75% | All | H1 debt and finance-lease interest annualizes near 3.5% on average debt; April 2026 notes carry 4.00%–4.75% coupons. |
| Financing | Net borrowing | `L × (capex − D&A + WC + other)` | All | $15b undrawn facilities, AA/Aa2/AA ratings and no financial covenants support continued refinancing, but not an outcome-specific departure from `L`. |
| Terminal growth | Nominal revenue and cash growth | O1/O2 2.50%; O3 2.25%; O4 1.50% | As stated | Below the 4.04% derived longer-run nominal macro rate from 2% real GDP and 2% PCE inflation. |
| Shares | Diluted shares | 7,957.746241m, constant | All | Latest cover shares plus latest quarterly dilution; no buyback accretion. |
| Excess assets | Separately valued investments | $4,867m | All | July 31 fair-value table; investment income and valuation changes excluded from forecasts. |

Financing evidence: [Walmart Q2 FY2027 10-Q, Note 3, lines 497–523; Liquidity, lines 1135–1201](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000154/wmt-20260731.htm). The company had $15 billion of undrawn facilities, investment-grade ratings and new 2026 notes maturing from 2029 to 2036.

Terminal macro source: [Federal Reserve, September 2026 Summary of Economic Projections, Table 1, longer-run real GDP and PCE inflation](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm).

### Revenue-growth anchors

| ID | Segment | Year 1 | Year 5 | Year 10 |
|---|---|---:|---:|---:|
| O1 | Walmart U.S. | 4.4% | 4.1% | 3.1% |
| O1 | International | 7.0% | 5.0% | 3.1% |
| O1 | Sam’s Club | 6.5% | 4.6% | 3.0% |
| O2 | Walmart U.S. | 4.0% | 3.5% | 2.8% |
| O2 | International | 6.0% | 4.1% | 2.8% |
| O2 | Sam’s Club | 5.5% | 3.9% | 2.8% |
| O3 | Walmart U.S. | 3.2% | 3.4% | 2.5% |
| O3 | International | 4.5% | 3.5% | 2.5% |
| O3 | Sam’s Club | 4.5% | 3.5% | 2.5% |
| O4 | Walmart U.S. | 1.5% | 1.5% | 1.7% |
| O4 | International | 2.5% | 1.8% | 1.8% |
| O4 | Sam’s Club | 2.0% | 1.5% | 1.7% |

### Margin and reinvestment anchors

| ID | U.S. OI margin Y1/Y5/Y10 | International | Sam’s | Corporate cost/total revenue | Capex | D&A | WC | Other |
|---|---|---|---|---|---|---|---|---|
| O1 | 5.55% / 6.15% / 6.60% | 4.10% / 4.50% / 5.00% | 2.80% / 3.20% / 3.50% | 0.35% / 0.31% / 0.26% | 3.85% / 3.45% / 3.25% | 2.05% / 2.20% / 2.10% | 0% | 0.05% / 0.09% / 0.10% |
| O2 | 5.45% / 5.65% / 5.70% | 4.00% / 4.20% / 4.30% | 2.75% / 2.95% / 3.00% | 0.37% / 0.35% / 0.32% | 3.80% / 3.60% / 3.55% | 2.05% / 2.10% / 2.05% | 0% | 0.05% |
| O3 | 5.00% / 5.20% / 5.15% | 3.70% / 3.90% / 3.80% | 2.50% / 2.70% / 2.70% | 0.40% / 0.38% / 0.38% | 3.90% / 3.70% / 3.65% | 2.05% / 2.10% / 2.10% | 0.05% | 0.05% |
| O4 | 3.60% / 3.30% / 3.60% | 2.50% / 2.20% / 2.70% | 1.60% / 1.50% / 1.80% | 0.55% / 0.57% / 0.50% | 4.00% / 3.90% / 3.85% | 2.10% / 2.25% / 2.20% | 0.10% | 0.15% / 0.12% / 0.10% |

Walmart disclosed 23% global ecommerce growth, 38% advertising growth, 52% marketplace growth, double-digit U.S. ecommerce incremental margins and more than half of ecommerce fulfillment volume processed through automated facilities. It also disclosed that higher depreciation, healthcare and claims costs more than offset some productivity benefits. These observations separate O1/O2 from O3/O4. [Walmart Q2 FY2027 call transcript, pp. 5–8 and 12–13](https://corporate.walmart.com/content/dam/corporate/documents/newsroom/2026/08/20/walmart-releases-q2-fy27-earnings/q2-fy27-earnings-call-transcript.pdf).

## O1 — Platform Flywheel

Platform businesses reinforce traffic and improve mix while automation lowers marginal fulfillment cost. The strongest growth is initially in International and Sam’s, while U.S. margins rise as advertising, membership and marketplace economics scale.

### Income schedule

| P | End date | U.S. revenue | Intl. revenue | Sam’s revenue | Total revenue | OI | OI margin | Interest | Pre-tax | Tax | NCI | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 517,066 | 151,332 | 105,499 | 773,975 | 35,147 | 4.54% | 2,061 | 33,086 | 7,941 | 619 | 24,526 |
| 2 | 2028-11-15 | 540,334 | 161,169 | 111,829 | 813,413 | 38,046 | 4.68% | 2,400 | 35,646 | 8,555 | 651 | 26,440 |
| 3 | 2029-11-15 | 564,649 | 170,839 | 117,979 | 853,553 | 41,101 | 4.82% | 2,758 | 38,343 | 9,202 | 683 | 28,458 |
| 4 | 2030-11-15 | 588,929 | 180,235 | 123,878 | 893,132 | 44,248 | 4.95% | 3,097 | 41,151 | 9,876 | 715 | 30,560 |
| 5 | 2031-11-15 | 613,075 | 189,247 | 129,577 | 931,992 | 47,478 | 5.09% | 3,410 | 44,067 | 10,576 | 746 | 32,746 |
| 6 | 2032-11-15 | 636,985 | 197,763 | 135,019 | 969,864 | 50,455 | 5.20% | 3,689 | 46,766 | 11,224 | 776 | 34,766 |
| 7 | 2033-11-15 | 660,553 | 205,673 | 140,150 | 1,006,477 | 53,458 | 5.31% | 3,975 | 49,483 | 11,876 | 805 | 36,802 |
| 8 | 2034-11-15 | 683,673 | 213,283 | 145,055 | 1,042,115 | 56,421 | 5.41% | 4,226 | 52,195 | 12,527 | 834 | 38,835 |
| 9 | 2035-11-15 | 706,234 | 220,535 | 149,697 | 1,076,572 | 59,397 | 5.52% | 4,487 | 54,910 | 13,178 | 861 | 40,870 |
| 10 | 2036-11-15 | 728,127 | 227,372 | 154,188 | 1,109,796 | 61,936 | 5.58% | 4,711 | 57,225 | 13,734 | 888 | 42,603 |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | Margin | Long-lived assets | Op. WC | Invested capital | Debt | Op. equity | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 15,866 | 29,798 | 0 | 387 | 5,087 | 15,295 | 1.98% | 214,663 | (6,435) | 175,443 | 62,330 | 113,113 | 13,960 |
| 2 | 17,082 | 30,503 | 0 | 488 | 4,942 | 17,472 | 2.15% | 228,572 | (6,435) | 189,352 | 67,272 | 122,080 | 14,556 |
| 3 | 18,351 | 31,155 | 0 | 597 | 4,761 | 19,818 | 2.32% | 241,973 | (6,435) | 202,753 | 72,033 | 130,720 | 15,069 |
| 4 | 19,470 | 31,706 | 0 | 715 | 4,601 | 22,211 | 2.49% | 254,923 | (6,435) | 215,703 | 76,633 | 139,070 | 15,415 |
| 5 | 20,504 | 32,154 | 0 | 839 | 4,437 | 24,694 | 2.65% | 267,412 | (6,435) | 228,192 | 81,070 | 147,121 | 15,643 |
| 6 | 21,337 | 32,781 | 0 | 970 | 4,410 | 26,762 | 2.76% | 279,826 | (6,435) | 240,606 | 85,481 | 155,125 | 15,474 |
| 7 | 21,941 | 33,415 | 0 | 1,006 | 4,434 | 28,756 | 2.86% | 292,306 | (6,435) | 253,086 | 89,915 | 163,172 | 15,176 |
| 8 | 22,405 | 34,181 | 0 | 1,042 | 4,554 | 30,570 | 2.93% | 305,124 | (6,435) | 265,904 | 94,469 | 171,436 | 14,726 |
| 9 | 22,823 | 34,989 | 0 | 1,077 | 4,704 | 32,333 | 3.00% | 318,366 | (6,435) | 279,146 | 99,173 | 179,973 | 14,216 |
| 10 | 23,306 | 36,068 | 0 | 1,110 | 4,929 | 33,659 | 3.03% | 332,239 | (6,435) | 293,019 | 104,102 | 188,917 | 13,508 |

Period-1 owner-cash bridge:

\[
24{,}526+15{,}866-29{,}798-0-387+5{,}087=15{,}295.
\]

### Terminal and value

| Terminal item | Value |
|---|---:|
| Revenue | 1,137,541 |
| OI / margin | 63,484 / 5.58% |
| Common NI / margin | 43,580 / 3.83% |
| D&A / revenue | 23,888 / 2.10% |
| Capex / revenue | 36,970 / 3.25% |
| WC investment | 0 |
| Other reinvestment | 1,138 |
| Net investment | 14,219 |
| Net borrowing | 5,052 |
| Owner cash / margin | 34,413 / 3.03% |
| `g` | 2.50% |
| Reinvestment rate | 29.47% |
| `g / reinvestment rate` | **8.48%** |
| `ΔNOPAT / Δ invested capital` | **8.28%** |
| Terminal average ROIC | 16.08% |

\[
PV_{\text{explicit}}=147{,}745;\quad
PV_{\text{terminal}}=195{,}610;\quad
Equity=147{,}745+195{,}610+4{,}867=348{,}222.
\]

**O1 value: $43.76 per share.** With net borrowing set to zero: **$38.14**.

## O2 — Store-Led Compounder

Stores and clubs remain productive fulfillment nodes. Platform income and automation offset delivery and depreciation pressure without producing O1’s transformation.

### Income schedule

| P | End date | U.S. revenue | Intl. revenue | Sam’s revenue | Total revenue | OI | OI margin | Interest | Pre-tax | Tax | NCI | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 515,085 | 149,918 | 104,508 | 769,589 | 34,095 | 4.43% | 2,061 | 32,035 | 7,688 | 616 | 23,731 |
| 2 | 2028-11-15 | 534,658 | 158,163 | 109,734 | 802,636 | 35,915 | 4.47% | 2,393 | 33,521 | 8,045 | 642 | 24,834 |
| 3 | 2029-11-15 | 554,441 | 166,072 | 114,781 | 835,377 | 37,844 | 4.53% | 2,750 | 35,094 | 8,423 | 668 | 26,003 |
| 4 | 2030-11-15 | 574,400 | 173,545 | 119,602 | 867,634 | 39,714 | 4.58% | 3,095 | 36,619 | 8,789 | 694 | 27,136 |
| 5 | 2031-11-15 | 594,504 | 180,660 | 124,267 | 899,521 | 41,695 | 4.64% | 3,422 | 38,273 | 9,185 | 720 | 28,368 |
| 6 | 2032-11-15 | 614,718 | 187,525 | 128,740 | 931,076 | 43,519 | 4.67% | 3,724 | 39,795 | 9,551 | 745 | 29,499 |
| 7 | 2033-11-15 | 635,003 | 194,089 | 133,118 | 962,306 | 45,166 | 4.69% | 4,045 | 41,121 | 9,869 | 770 | 30,482 |
| 8 | 2034-11-15 | 655,323 | 200,299 | 137,377 | 993,099 | 46,750 | 4.71% | 4,335 | 42,415 | 10,180 | 794 | 31,441 |
| 9 | 2035-11-15 | 674,983 | 206,308 | 141,499 | 1,022,892 | 48,317 | 4.72% | 4,640 | 43,677 | 10,483 | 818 | 32,376 |
| 10 | 2036-11-15 | 693,883 | 212,085 | 145,461 | 1,051,533 | 49,670 | 4.72% | 4,907 | 44,763 | 10,743 | 841 | 33,178 |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | Margin | Long-lived assets | Op. WC | Invested capital | Debt | Op. equity | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 15,777 | 29,244 | 0 | 385 | 4,921 | 14,799 | 1.92% | 214,197 | (6,435) | 174,977 | 62,164 | 112,812 | 13,508 |
| 2 | 16,695 | 30,099 | 0 | 401 | 4,905 | 15,933 | 1.99% | 228,002 | (6,435) | 188,782 | 67,069 | 121,713 | 13,274 |
| 3 | 17,543 | 30,909 | 0 | 418 | 4,897 | 17,117 | 2.05% | 241,786 | (6,435) | 202,566 | 71,966 | 130,600 | 13,016 |
| 4 | 18,220 | 31,669 | 0 | 434 | 4,932 | 18,186 | 2.10% | 255,668 | (6,435) | 216,448 | 76,898 | 139,550 | 12,622 |
| 5 | 18,890 | 32,383 | 0 | 450 | 4,953 | 19,379 | 2.15% | 269,610 | (6,435) | 230,390 | 81,851 | 148,539 | 12,276 |
| 6 | 19,366 | 33,333 | 0 | 466 | 5,127 | 20,195 | 2.17% | 284,042 | (6,435) | 244,822 | 86,979 | 157,843 | 11,677 |
| 7 | 19,920 | 34,258 | 0 | 481 | 5,265 | 20,928 | 2.17% | 298,862 | (6,435) | 259,642 | 92,244 | 167,398 | 11,045 |
| 8 | 20,458 | 35,255 | 0 | 497 | 5,433 | 21,581 | 2.17% | 314,155 | (6,435) | 274,935 | 97,677 | 177,258 | 10,396 |
| 9 | 20,969 | 36,313 | 0 | 511 | 5,633 | 22,154 | 2.17% | 330,010 | (6,435) | 290,790 | 103,310 | 187,480 | 9,741 |
| 10 | 21,556 | 37,329 | 0 | 526 | 5,791 | 22,670 | 2.16% | 346,309 | (6,435) | 307,089 | 109,100 | 197,989 | 9,098 |

Period-1 bridge:

\[
23{,}731+15{,}777-29{,}244-0-385+4{,}921=14{,}799.
\]

### Terminal and value

| Terminal item | Value |
|---|---:|
| Revenue | 1,077,822 |
| OI / margin | 50,912 / 4.72% |
| Common NI / margin | 33,892 / 3.14% |
| D&A / revenue | 22,095 / 2.05% |
| Capex / revenue | 38,263 / 3.55% |
| WC / other reinvestment | 0 / 539 |
| Net investment / net borrowing | 16,706 / 5,935 |
| Owner cash / margin | 23,121 / 2.15% |
| `g` | 2.50% |
| Reinvestment rate | 43.18% |
| Formula / balance-sheet RONIC | 5.79% / 5.65% |
| Terminal average ROIC | 12.27% |

\[
Equity=116{,}652+131{,}427+4{,}867=252{,}945.
\]

**O2 value: $31.79 per share.** With net borrowing set to zero: **$25.37**.

## O3 — Price Defense

Walmart uses procurement savings and platform income to maintain price gaps. Units and share improve, but gross-profit recovery lags and working capital becomes less favorable.

### Income schedule

| P | End date | U.S. revenue | Intl. revenue | Sam’s revenue | Total revenue | OI | OI margin | Interest | Pre-tax | Tax | NCI | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 511,123 | 147,796 | 103,518 | 762,514 | 30,562 | 4.01% | 2,061 | 28,502 | 6,840 | 610 | 21,051 |
| 2 | 2028-11-15 | 529,012 | 154,004 | 107,865 | 790,961 | 32,077 | 4.06% | 2,407 | 29,670 | 7,121 | 633 | 21,916 |
| 3 | 2029-11-15 | 548,057 | 160,164 | 112,180 | 820,483 | 33,754 | 4.11% | 2,779 | 30,975 | 7,434 | 656 | 22,885 |
| 4 | 2030-11-15 | 567,238 | 166,250 | 116,443 | 850,017 | 35,469 | 4.17% | 3,140 | 32,329 | 7,759 | 680 | 23,890 |
| 5 | 2031-11-15 | 586,525 | 172,069 | 120,518 | 879,200 | 37,123 | 4.22% | 3,485 | 33,638 | 8,073 | 703 | 24,862 |
| 6 | 2032-11-15 | 605,293 | 177,575 | 124,375 | 907,335 | 38,311 | 4.22% | 3,805 | 34,506 | 8,281 | 726 | 25,499 |
| 7 | 2033-11-15 | 623,452 | 182,903 | 128,106 | 934,555 | 39,299 | 4.21% | 4,140 | 35,159 | 8,438 | 748 | 25,973 |
| 8 | 2034-11-15 | 640,909 | 188,024 | 131,693 | 960,722 | 40,279 | 4.19% | 4,444 | 35,835 | 8,600 | 769 | 26,466 |
| 9 | 2035-11-15 | 657,572 | 192,912 | 135,117 | 985,701 | 41,222 | 4.18% | 4,759 | 36,463 | 8,751 | 789 | 26,923 |
| 10 | 2036-11-15 | 674,012 | 197,735 | 138,495 | 1,010,344 | 42,126 | 4.17% | 5,033 | 37,093 | 8,902 | 808 | 27,382 |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | Margin | Long-lived assets | Op. WC | Invested capital | Debt | Op. equity | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 15,632 | 29,738 | 381 | 381 | 5,283 | 11,465 | 1.50% | 214,832 | (6,054) | 175,993 | 62,526 | 113,467 | 10,464 |
| 2 | 16,452 | 30,452 | 395 | 395 | 5,255 | 12,380 | 1.57% | 229,227 | (5,658) | 190,784 | 67,780 | 123,004 | 10,314 |
| 3 | 17,230 | 31,178 | 410 | 410 | 5,247 | 13,363 | 1.63% | 243,586 | (5,248) | 205,553 | 73,027 | 132,525 | 10,161 |
| 4 | 17,850 | 31,876 | 425 | 425 | 5,285 | 14,299 | 1.68% | 258,036 | (4,823) | 220,428 | 78,312 | 142,116 | 9,925 |
| 5 | 18,463 | 32,530 | 440 | 440 | 5,310 | 15,225 | 1.73% | 272,543 | (4,383) | 235,374 | 83,622 | 151,752 | 9,645 |
| 6 | 19,054 | 33,390 | 454 | 454 | 5,416 | 15,671 | 1.73% | 287,332 | (3,930) | 250,618 | 89,038 | 161,580 | 9,061 |
| 7 | 19,626 | 34,205 | 467 | 467 | 5,512 | 15,971 | 1.71% | 302,379 | (3,462) | 266,131 | 94,549 | 171,582 | 8,429 |
| 8 | 20,175 | 35,066 | 480 | 480 | 5,632 | 16,246 | 1.69% | 317,750 | (2,982) | 281,983 | 100,181 | 181,802 | 7,826 |
| 9 | 20,700 | 35,978 | 493 | 493 | 5,778 | 16,438 | 1.67% | 333,521 | (2,489) | 298,247 | 105,959 | 192,288 | 7,227 |
| 10 | 21,217 | 36,878 | 505 | 505 | 5,923 | 16,634 | 1.65% | 349,687 | (1,984) | 314,918 | 111,882 | 203,036 | 6,675 |

Period-1 bridge:

\[
21{,}051+15{,}632-29{,}738-381-381+5{,}283=11{,}465.
\]

### Terminal and value

| Terminal item | Value |
|---|---:|
| Revenue | 1,033,076 |
| OI / margin | 43,073 / 4.17% |
| Common NI / margin | 27,870 / 2.70% |
| D&A / capex | 21,695 / 37,707 |
| WC / other reinvestment | 517 / 517 |
| Net investment / net borrowing | 17,046 / 6,056 |
| Owner cash / margin | 16,881 / 1.63% |
| `g` | 2.25% |
| Reinvestment rate | 52.07% |
| Formula / balance-sheet RONIC | 4.32% / 4.23% |
| Terminal average ROIC | 10.12% |

\[
Equity=89{,}727+92{,}672+4{,}867=187{,}267.
\]

**O3 value: $23.53 per share.** With net borrowing set to zero: **$17.00**.

## O4 — Omnichannel Retrenchment

Automation, ecommerce, claims, delivery and depreciation costs fail to convert into adequate profit. Walmart slows investment and eventually stabilizes, but owner cash is negative in periods 2–4 even after permitted borrowing.

### Income schedule

| P | End date | U.S. revenue | Intl. revenue | Sam’s revenue | Total revenue | OI | OI margin | Interest | Pre-tax | Tax | NCI | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 502,703 | 144,968 | 101,041 | 748,787 | 19,220 | 2.57% | 2,061 | 17,159 | 4,204 | 599 | 12,356 |
| 2 | 2028-11-15 | 507,730 | 147,142 | 102,052 | 757,000 | 17,030 | 2.25% | 2,424 | 14,606 | 3,579 | 606 | 10,422 |
| 3 | 2029-11-15 | 510,269 | 147,142 | 102,052 | 759,539 | 15,531 | 2.04% | 2,819 | 12,712 | 3,114 | 608 | 8,990 |
| 4 | 2030-11-15 | 515,371 | 148,614 | 103,072 | 767,135 | 16,530 | 2.15% | 3,194 | 13,336 | 3,267 | 614 | 9,455 |
| 5 | 2031-11-15 | 523,102 | 151,289 | 104,618 | 779,088 | 17,719 | 2.27% | 3,542 | 14,177 | 3,473 | 623 | 10,081 |
| 6 | 2032-11-15 | 532,518 | 154,617 | 106,501 | 793,716 | 19,000 | 2.39% | 3,857 | 15,143 | 3,710 | 635 | 10,798 |
| 7 | 2033-11-15 | 543,168 | 158,173 | 108,631 | 810,055 | 20,360 | 2.51% | 4,184 | 16,176 | 3,963 | 648 | 11,565 |
| 8 | 2034-11-15 | 554,032 | 161,653 | 110,804 | 826,572 | 21,765 | 2.63% | 4,477 | 17,289 | 4,236 | 661 | 12,392 |
| 9 | 2035-11-15 | 564,004 | 164,886 | 112,798 | 841,774 | 22,413 | 2.66% | 4,780 | 17,633 | 4,320 | 673 | 12,640 |
| 10 | 2036-11-15 | 573,592 | 167,854 | 114,716 | 856,249 | 22,965 | 2.68% | 5,042 | 17,923 | 4,391 | 685 | 12,847 |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC inv. | Other reinv. | Net borrowing | Owner cash | Margin | Long-lived assets | Op. WC | Invested capital | Debt | Op. equity | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 15,725 | 29,952 | 749 | 1,123 | 5,720 | 1,977 | 0.26% | 215,694 | (5,686) | 177,223 | 62,963 | 114,260 | 1,804 |
| 2 | 16,276 | 30,659 | 757 | 1,136 | 5,782 | **(71)** | (0.01)% | 231,213 | (4,929) | 193,498 | 68,745 | 124,754 | (59) |
| 3 | 16,710 | 30,382 | 760 | 1,139 | 5,532 | **(1,049)** | (0.14)% | 246,024 | (4,170) | 209,069 | 74,277 | 134,792 | (797) |
| 4 | 17,261 | 30,302 | 767 | 1,151 | 5,315 | **(190)** | (0.02)% | 260,216 | (3,403) | 224,028 | 79,591 | 144,437 | (132) |
| 5 | 17,529 | 30,384 | 779 | 935 | 5,176 | 688 | 0.09% | 274,006 | (2,623) | 238,597 | 84,767 | 153,830 | 436 |
| 6 | 17,859 | 30,796 | 794 | 952 | 5,217 | 1,331 | 0.17% | 287,896 | (1,830) | 253,281 | 89,984 | 163,297 | 770 |
| 7 | 18,064 | 31,268 | 810 | 810 | 5,267 | 2,008 | 0.25% | 301,909 | (1,020) | 268,105 | 95,250 | 172,854 | 1,060 |
| 8 | 18,350 | 31,823 | 827 | 827 | 5,374 | 2,639 | 0.32% | 316,209 | (193) | 283,231 | 100,624 | 182,607 | 1,271 |
| 9 | 18,519 | 32,408 | 842 | 842 | 5,533 | 2,599 | 0.31% | 330,940 | 649 | 298,804 | 106,157 | 192,647 | 1,143 |
| 10 | 18,837 | 32,966 | 856 | 856 | 5,628 | 2,634 | 0.31% | 345,925 | 1,505 | 314,644 | 111,785 | 202,860 | 1,057 |

Negative owner cash is an equity contribution valued at `r`; it does not change shares.

Period-1 bridge:

\[
12{,}356+15{,}725-29{,}952-749-1{,}123+5{,}720=1{,}977.
\]

### Terminal and value

| Terminal item | Value |
|---|---:|
| Revenue | 869,092 |
| OI / margin | 23,310 / 2.68% |
| Common NI / margin | 12,895 / 1.48% |
| D&A / capex | 19,120 / 33,460 |
| WC / other reinvestment | 869 / 869 |
| Net investment / net borrowing | 16,078 / 5,712 |
| Owner cash / margin | 2,528 / 0.29% |
| `g` | 1.50% |
| Reinvestment rate | 91.36% |
| Formula / balance-sheet RONIC | 1.64% / 1.62% |
| Terminal average ROIC | 5.45% |

\[
Equity=6{,}552+12{,}589+4{,}867=24{,}008.
\]

**O4 value: $3.02 per share.** With net borrowing set to zero, unfloored value is **negative $3.08 per share**, so the reported zero-borrowing sensitivity is **$0.00**.

## Terminal economics and sensitivities

The terminal receipt is the period-11 owner cash generated from period 10:

\[
TV_{10}=\frac{OCF_{11}}{r-g}.
\]

All period-10 segment growth rates have faded to within approximately two percentage points of terminal `g`. The Federal Reserve’s 2% longer-run real growth and 2% inflation medians imply approximately 4.04% nominal growth, so every terminal rate is below the economy-wide nominal anchor.

| ID | Terminal `g` | Reinvestment rate | `g / rate` RONIC | `ΔNOPAT / ΔIC` | Average terminal ROIC | `r` |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 2.50% | 29.47% | 8.48% | 8.28% | 16.08% | 9.56% |
| O2 | 2.50% | 43.18% | 5.79% | 5.65% | 12.27% | 9.56% |
| O3 | 2.25% | 52.07% | 4.32% | 4.23% | 10.12% | 9.56% |
| O4 | 1.50% | 91.36% | 1.64% | 1.62% | 5.45% | 9.56% |

No outcome assumes a return on new capital above `r`; therefore no terminal excess-return justification is needed. O1–O3 average ROIC remains above `r` because installed capital retains some benefit from the research-stage structural distribution/fulfillment network and procurement-scale moats, but marginal returns are modeled below the hurdle and therefore continue fading beyond period 10.

| ID | `r − 100 bp` | Base `r` | `r + 100 bp` | Net borrowing zero | Years 6–10 held at year-5 pre-fade ratios |
|---|---:|---:|---:|---:|---:|
| O1 | $51.53 | **$43.76** | $37.94 | $38.14 | $40.51 |
| O2 | $37.07 | **$31.79** | $27.82 | $25.37 | $31.79 |
| O3 | $27.22 | **$23.53** | $20.73 | $17.00 | $24.27 |
| O4 | $3.47 | **$3.02** | $2.67 | $0.00 | $0.82 |

The pre-fade sensitivity holds year-5 segment growth, margins, capex, D&A, working capital and other-reinvestment ratios through years 6–10, while retaining the stated terminal growth rate. O1’s value falls because holding year-5 margins removes more later margin expansion than the higher pre-fade growth adds.

## Valuation limitations

- Vibe’s undisclosed acquisition consideration prevents a valuation-date balance-sheet bridge.
- Absolute advertising revenue, ecommerce operating profit, marketplace GMV and platform invested capital remain undisclosed. O1’s margin path is therefore a judgment anchored to incremental-margin disclosures, not a directly reported platform P&L.
- The operating balance sheet holds other operating liabilities at $32,785 million and rolls long-lived assets by capex less D&A plus other reinvestment. Separate lease additions, disposals and currency translation are not forecast because outcome-specific evidence is unavailable.
- No acquisition is separately forecast. If platform growth requires recurring acquisitions or financing beyond `L`, the stated values are too high by the present value of owners’ incremental funding.
- The latest filed balance sheet predates the valuation date by 107 days. Unknown changes in cash, debt, investments and working capital are not invented.
- Reported investment gains, the Q2 tariff-refund benefit, the tax-matter benefit and reorganization charges are excluded from recurring earnings. This is why period-1 operating margins are compared with an underlying rather than reported Q2 run rate.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Flywheel | 30% | **$43.76** |
| O2 | Store-Led Compounder | 45% | **$31.79** |
| O3 | Price Defense | 20% | **$23.53** |
| O4 | Omnichannel Retrenchment | 5% | **$3.02** |
| — | Probability-weighted scenario value | **100%** | **$32.29** |