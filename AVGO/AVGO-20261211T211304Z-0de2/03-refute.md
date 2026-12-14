# Broadcom Inc. (Nasdaq: AVGO) | Refute

The corrected probability-weighted fair value is **$281.09 per common share** as of **December 11, 2026**, down **$5.07** from the model. The independent rebuild reproduced all seven original values. It found one correction to apply. The forecast added back scheduled PP&E depreciation in owner cash flow while operating costs still reflected the historical depreciation allowance. The correction changes all six going-concern values. The evidence supports retaining the seven outcomes and their probabilities.

## Findings

### Independent reconstruction

The discount rate recomputes exactly to **9.55%**, using the latest official 10-year Treasury par yield I could verify, **4.93% on December 10**, and Damodaran’s **4.62% on December 1** trailing-12-month implied U.S. premium with adjusted payout. The forecast discounts cash to December 11, 2026, from each December 11 period end. The share denominator is **4.882bn**, the reported Q4 GAAP diluted weighted average. A point-in-time diluted count on December 11 is unavailable. All financial amounts below are USD billions except per-share figures. Sources were retrieved December 11, 2026. Filed figures are sourced, calculations are derived, and forecast inputs and probabilities are judgments. [U.S. Treasury, December daily par curve, December 10 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?page=28&type=daily_treasury_yield_curve) · [Damodaran, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Broadcom, December 9 Form 8-K Exhibit 99.1, statements of operations and diluted-share reconciliation](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000089/avgo-11012026x8kxex99.htm)

I rebuilt the forecast from the driver inputs and reported history with separate PowerShell code. All **70 annual periods** matched the original revenue, owner cash flow and invested capital to within `1e-9` in model units. The original terminal investment, discounted values, unfloored outcomes and four sensitivities also reproduced. The balance-sheet check sums operating assets less operating liabilities and compares the result with debt plus operating equity. It passed for every year in the corrected model as well. [Independent rebuild](/C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261211T211304Z-0de2/workings/08-refute-independent.ps1) · [Corrected model](/C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261211T211304Z-0de2/workings/09-refute-dcf.ps1) · [Final recheck](/C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261211T211304Z-0de2/workings/10-refute-consensus-and-recheck.ps1)

### Revenue, outcomes and financing

- **Period 1.** Q4 FY2026 revenue was **$35.442bn**, or **$141.77bn** at four times the quarter. The Q1 FY2027 guide was **$38.7bn**, including **$26.0bn AI**, **$4.1bn other chips** and **$8.6bn software**. The bridge removes 40 of 91 days of guided Q1 FY2027 and adds 41 of 91 days of each outcome’s Q1 FY2028. P1 revenue is **$186.92bn, $193.22bn, $186.02bn, $185.51bn, $168.00bn and $178.63bn** for A through F. The increase from the latest run rate depends on the remaining FY2027 deployment ramp and the incoming FY2028 quarter. A, C and D use the **$125bn** FY2027 AI outlook. B requires incremental orders, and E and F assume earlier deployment shortfalls. A’s corrected **54.42%** P1 operating margin includes SBC and acquired amortization. Adding those two items back takes it to **63.26%** for comparison with management’s **66%** adjusted guide for the single upcoming quarter. More system and memory content later in the year accounts for part of the difference. [Broadcom, FY2026 Exhibit 99.1, Q4 results and Q1 outlook](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000089/avgo-11012026x8kxex99.htm) · [Broadcom, December 9 earnings call, prepared remarks and margin Q&A](https://backpack.exchange/stocks/AVGO/earnings/transcripts/fy2026-q4)
- **Periods 5 and 10.** Rebuilt revenue for A through F is **250.35 / 320.05**, **359.35 / 520.08**, **170.66 / 200.38**, **235.13 / 294.98**, **105.29 / 125.37** and **139.98 / 166.35**. The largest gap from its research size is **0.82%**, in F at P10. The model includes the P4 semiconductor correction in every going-concern path and a second correction in B at P14. The historical worldwide revenue drawdowns were **12.1% in 2019** and **8.2% in 2023**. The P4 company chip drawdowns run about **11–14%** across the six cases. E and F also carry separate lasting losses. [SIA, worldwide semiconductor sales in 2019](https://www.semiconductors.org/worldwide-semiconductor-sales-decrease-12-percent-to-412-billion-in-2019/) · [SIA, global semiconductor sales in 2023](https://www.semiconductors.org/global-semiconductor-sales-decrease-8-2-in-2023-market-rebounds-late-in-year/)
- **Outcome causes.** B requires repeat Broadcom content orders through independent custom-system channels. Alphabet’s disclosed TPU system sales establish one route, while repeat orders across independent channels remain unverified. C requires lost designs or attachments in a functioning AI market. Buyers’ own silicon and credible rival supply support that alternative. D requires VMware workload and pricing erosion. E requires a lasting reduction in replacement spending. F requires a realized credit or collateral loss that Broadcom can absorb. G requires Broadcom itself to restructure. The original precedence `G → F → E → D → C → B → A` assigns overlapping events to one outcome. Project delays, recession and inventory corrections can occur inside that ordering. The evidence supports the distinctions without establishing a more defensible probability split. [Alphabet, Q3 2026 earnings call, TPU systems discussion](https://s206.q4cdn.com/479360582/files/doc_events/2026/Oct/28/2026_Q3_Earnings_Transcript.pdf) · [Amazon, Q3 2026 disclosures on its custom-chip program](https://www.aboutamazon.com/news/company-news/amazon-custom-chips-demand-q3-2026-earnings) · [Broadcom, October 27 Form 8-K, Item 2.03](https://investors.broadcom.com/static-files/0ee4f6b7-4a23-4de0-8f3e-48f147ae30d3#page=2)
- **Opening cash and funding.** The bridge is `28.624 − 6.000 − 1.606 + (13.344 − 2.041) × 40/91 − 1.000 = 24.986352` of excess assets. The **$1.606bn** foreign reserve is a proxy built from indefinitely reinvested earnings. The actual December 11 balance and interim movements remain unavailable. Anthropic’s prospectus specifies **12,048,192 shares at $83** for Broadcom, and its 8-K confirms that the placement closed on November 20. This verifies the roughly **$1bn** outlay already in the bridge. Reported cash, carrying debt and equity reconcile to opening debt share `L = 57.223 / 148.693 = 38.483991%`. The operating capital roll begins at **$151.053bn** after the stub adjustments. F’s modeled **$3bn** P3 borrowing falls within the last disclosed **$7.5bn** revolving commitment and before its January 13, 2030 maturity. Availability under stress remains a judgment. The no-new-borrowing sensitivity removes the draw and formula borrowing. [Broadcom, FY2026 Exhibit 99.1, balance sheet and cash flows](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000089/avgo-11012026x8kxex99.htm) · [Broadcom, FY2025 Form 10-K, Note 14](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm) · [Broadcom, August Form 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm) · [Anthropic, final prospectus, Concurrent Private Placement](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Anthropic, November Form 8-K, Item 3.02](https://www.sec.gov/Archives/edgar/data/2130357/000162828026075973/ant-20261119.htm)

### Moats, incremental economics and the terminal year

**VMware switching costs, M1, remain outcome-dependent.** Migration, testing and operational continuity are real costs in established workloads. Nutanix’s **15%** ARR growth demonstrates a viable competing platform. The EU General Court order is procedural, and the public record provides neither a binding licensing remedy nor renewal data by customer cohort. The model already allows M1 to fail in D. **XPU integration, M2, also remains outcome-dependent.** The Google agreements support co-design continuity and supply assurance through up to 2031. Beyond that, repeat awards depend on qualification, systems integration and customer procurement. Internal development and rival designs can take new generations, as allowed in C. **M3** applies to surviving mainframe estates. **M4** expires with the relevant sockets and carries no terminal return premium. [Broadcom, April 6 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1730168/000119312526144028/d87999d8k.htm) · [EU General Court, Case T-503/25, order of October 21 and procedural history](https://juris.curia.europa.eu/juris/document/document.jsf?dir=&docid=316626&doclang=EN&mode=lst&occ=first&pageIndex=0&part=1&text=) · [Nutanix, Q1 FY2027 release, financial summary](https://ir.nutanix.com/news-releases/news-release-details/nutanix-reports-first-quarter-fiscal-2027-financial-results)

The **14% return on terminal new capital** remains a judgment for A–F. A and B retain both material barriers. D depends on M2 in its dominant chip business. In C, E and F the surviving software businesses are roughly **25%, 30% and 23%** of P10 sales, respectively, with higher modeled gross contribution per revenue dollar. Their retained VMware workloads matter to the premium. I reproduced Broadcom’s tax-normalized historical ROIC of **11.90%, 15.78% and 32.09%** in FY2024–26 and the **21.82%** Texas Instruments FY2025 comparator from operating profit after book tax and average debt plus equity less cash and investments. Neither return series measures Broadcom’s future incremental returns directly. The comparison supports a conditional **14%**, below the comparator, with narrower evidence for the software-led cases. [Broadcom, FY2025 Form 10-K, financial statements and Note 17](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm) · [Broadcom, FY2026 Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000089/avgo-11012026x8kxex99.htm) · [Texas Instruments, FY2025 annual report, pp. 26–28](https://www.sec.gov/Archives/edgar/data/97476/000009747626000080/ti2025ars.pdf)

**The margin and cash-flow challenge is independent of the moat.** A adds **$38.44bn** of sales and **$21.35bn** of EBIT from P1 to P2, a **55.5%** incremental operating margin. A’s modeled gross margin falls from **70.8%** to **63.4%** by P10. The model keeps operating leverage by spreading engineering and selling costs over the larger base, while charging SBC throughout and allowing more direct hardware cost. A’s P4 margin drop to **50.31%** reflects worse chip mix and absorption. The recovery to **53.35%** in P6 comes with renewed volumes and lower inventory costs. C, E and F release working capital when deployments or design shipments decline. The direction follows the modeled inventory and receivable days, while the amount depends on collection and supplier terms the filings do not disclose by program. Terminal GAAP margins remain sensitive to hardware content, pass-through pricing and software retention. The held-ratio sensitivity tests P2 for A, C, D, E and F, and P3 for B. [Broadcom, FY2026 Exhibit 99.1, gross margin and SBC reconciliation](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000089/avgo-11012026x8kxex99.htm) · [Broadcom, August Form 10-Q, Notes 2, 9 and 10](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm)

**Terminal growth and financing.** Last-period growth is **4.68%, 3.96%, 3.35%, 4.51%, 3.07% and 4.89%** in A–F, respectively, against perpetual growth of **3.75%**. Each terminal calculation uses `g / R × NOPAT`, or **26.785714% of NOPAT**, and charges interest on opening debt. This produces a step-up in reinvestment and borrowing. A moves from **$3.50bn** net investment in P10 to **$36.78bn** in the terminal year, of which the formula funds **$14.15bn** with borrowing. The perpetual financing path is a valuation convention whose availability is unverified. The corrected no-new-borrowing case is **$264.36 per share** on a weighted basis. G’s P4 waterfall recomputes to **$89bn** of realized assets less **$61bn** of other senior claims and **$57.223bn** of carrying debt. The residual is **−$29.223bn**, or **−$4.16 per share** discounted, with common equity floored at **$0.00**.

## Corrections

**F1 corrects the depreciation link.** Broadcom includes attributable depreciation in segment operating results and reports **$0.669bn** of FY2026 depreciation on **$106.531bn** of sales. For each forecast year I add back the historical depreciation allowance implicit in the cost ratios, proxied by `0.669 / 106.531 × forecast revenue`, then deduct the projected PP&E depreciation used in the asset roll and cash-flow add-back. Revenue allocation is a judgment because the company gives no segment depreciation split. In A, P10 depreciation is approximately **$5.14bn**, of which approximately **$2.01bn** was already implicit in the original costs. The correction reduces P10 EBIT by approximately **$3.13bn**. The forecast charges acquisition amortization separately. F’s note impairment is reconciled to funding and recovery so the impairment and the original cash draw do not both reduce owner cash flow. [Broadcom, FY2025 Form 10-K, Note 17, segment measurement](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm) · [Broadcom, FY2026 Exhibit 99.1, statements of cash flows](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000089/avgo-11012026x8kxex99.htm)

### Revised schedules

Figures within each cell run left to right by annual period. The correction changes EBIT, tax, common income and owner cash flow. The complete revised schedules include the operating balance sheets and each period’s discounted flow. [Corrected full schedules](/C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261211T211304Z-0de2/workings/09-refute-dcf-schedules.csv)

| ID | Periods | EBIT margin (%) | Cash tax ($bn) | Common net income ($bn) | Owner cash flow ($bn) |
|---|---|---|---|---|---|
| A | 1–10 | 54.42, 54.61, 54.29, 50.31, 52.89, 53.35, 53.08, 52.41, 51.71, 51.05 | 15.4, 19.5, 22.1, 19.1, 23.6, 26.0, 27.2, 28.3, 29.4, 30.4 | 83.9, 100.9, 108.9, 89.5, 105.5, 111.0, 116.1, 120.7, 125.2, 129.5 | 77.5, 95.3, 107.2, 90.8, 107.8, 110.5, 114.6, 119.2, 123.5, 127.3 |
| B | 1–10 | 54.62, 55.54, 55.22, 50.99, 53.54, 55.17, 54.71, 53.97, 53.21, 52.47 | 16.0, 25.1, 31.1, 26.9, 34.5, 40.5, 44.1, 46.6, 48.9, 51.0 | 87.1, 129.8, 153.1, 125.7, 154.1, 172.8, 187.9, 198.5, 208.3, 217.3 | 79.7, 116.0, 144.5, 126.8, 153.4, 168.9, 183.4, 194.6, 204.1, 212.5 |
| B | 11–20 | 52.42, 52.38, 52.35, 49.08, 51.09, 52.13, 52.11, 52.08, 52.04, 52.01 | 53.9, 56.8, 59.8, 49.9, 57.4, 63.3, 66.1, 68.9, 71.8, 74.6 | 229.6, 242.2, 255.0, 212.7, 244.6, 269.7, 281.8, 293.9, 306.0, 317.9 | 224.5, 237.0, 249.7, 206.1, 250.3, 262.8, 276.9, 289.0, 301.0, 313.0 |
| C | 1–10 | 54.39, 54.41, 50.88, 47.05, 48.85, 49.57, 49.68, 49.11, 48.50, 47.96 | 15.3, 18.6, 19.0, 16.2, 14.7, 16.1, 16.7, 17.0, 17.3, 17.7 | 83.4, 96.3, 93.2, 75.7, 65.5, 68.5, 71.0, 72.4, 73.7, 75.4 | 77.1, 91.2, 93.7, 77.4, 74.6, 69.4, 70.7, 72.2, 73.4, 74.7 |
| D | 1–10 | 54.17, 54.16, 52.58, 47.60, 50.10, 50.40, 50.01, 49.52, 48.71, 47.95 | 15.2, 19.1, 20.8, 17.1, 20.9, 22.8, 23.7, 24.7, 25.5, 26.2 | 82.9, 98.6, 102.1, 80.0, 93.5, 97.4, 101.2, 105.2, 108.6, 111.7 | 76.5, 93.1, 99.4, 81.6, 96.1, 97.1, 99.9, 104.0, 107.0, 109.7 |
| E | 1–10 | 53.29, 52.59, 46.18, 41.41, 41.32, 42.90, 43.74, 43.48, 43.17, 42.78 | 13.5, 14.9, 12.2, 10.0, 7.4, 8.4, 9.0, 9.2, 9.5, 9.7 | 73.6, 77.1, 60.2, 46.6, 33.2, 35.9, 38.2, 39.4, 40.3, 41.2 | 69.9, 74.6, 63.7, 49.1, 42.2, 36.8, 38.1, 39.4, 40.3, 41.0 |
| F | 1–10 | 53.92, 53.73, 48.68, 44.70, 46.76, 47.27, 47.25, 46.43, 45.57, 44.97 | 14.6, 17.4, 13.6, 11.6, 11.2, 12.3, 12.6, 12.9, 13.1, 13.6 | 79.3, 89.9, 46.1, 45.2, 50.2, 52.3, 53.8, 55.1, 55.9, 57.9 | 73.8, 75.2, 57.9, 52.0, 61.0, 55.4, 54.2, 54.8, 55.5, 57.1 |

| ID | Terminal EBIT | Terminal common NI | Terminal NOPAT | Net investment | Net borrowing | Terminal owner cash flow | Terminal value | PV of explicit flows | PV of terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 169.51 | 134.38 | 137.31 | 36.78 | 14.15 | 111.75 | 1,926.80 | 650.36 | 773.95 |
| B | 413.45 | 329.91 | 334.89 | 89.70 | 34.52 | 274.73 | 4,736.73 | 1,566.67 | 764.24 |
| C | 99.71 | 78.29 | 80.76 | 21.63 | 8.33 | 64.98 | 1,120.36 | 493.32 | 450.02 |
| D | 146.75 | 115.96 | 118.87 | 31.84 | 12.25 | 96.38 | 1,661.68 | 590.80 | 667.46 |
| E | 55.64 | 42.86 | 45.07 | 12.07 | 4.65 | 35.44 | 610.96 | 329.80 | 245.41 |
| F | 77.61 | 60.19 | 62.87 | 16.84 | 6.48 | 49.83 | 859.13 | 383.36 | 345.09 |

## Outside views

1. **Issuer filings and public records** settle the facts. Broadcom’s December 9 exhibit gives FY2026 revenue of **$106.531bn**, GAAP EBIT of **$54.742bn**, GAAP net income of **$45.466bn**, and company-defined free cash flow of **$45.281bn**. Gross reported debt less cash is **$28.599bn** using the exhibit’s carrying debt and cash balances. I found no later Broadcom financial filing or release through the December 11 cutoff. [Broadcom SEC filing index, December 9 entry](https://investors.broadcom.com/financial-information/broadcom-inc-sec-filings) · [Broadcom, FY2026 Exhibit 99.1, annual summary and balance sheet](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000089/avgo-11012026x8kxex99.htm)
2. **Published original research with disclosed models.** Dilikoglu Research’s November 27 **$415.30** weighted estimate uses August 2 opening balances, **4.939bn** diluted shares, FCFF through FY2035, an **11%** base WACC and terminal reinvestment of **10%** of NOPAT from `3% / 30%`. This valuation uses December 11 balances and timing, **4.882bn** diluted shares, equity cash flow at **9.55%**, a 10- or 20-period runway, and terminal reinvestment of **26.79%**. Dilikoglu’s FY2028 base revenue is **$295.4bn** and its economic margin assumption is **50%** in the long run. Its **10%** failure case bundles weaker shipments, margins, financing and growth. Here the **8%** F and **2%** G distinguish a loss Broadcom survives from a corporate restructuring. The filing evidence supports both risks and gives no frequency estimate for either. VertexUno’s November 12 **$315.02** estimate also uses the August 2 base, with **4.887bn** diluted shares, pre-interest cash flow through 2036, an upfront net-debt deduction, a **5%** rate and a **25×** terminal cash-flow multiple. Those inputs explain distinct valuation bases and leave the operating differences to be tested against primary evidence. [Dilikoglu Research, November initiation, pp. 4, 6 and 8](https://dilikogluresearch.com/reports/avgo-initiation-2026-11-27/pdf?download=1) · [VertexUno, November update, pp. 1, 18 and 55](https://www.vertexuno.com/research-pdf/avgo-report.pdf)
3. **Sell-side view via secondary coverage.** The December 10 AI-assisted Investing.com summary attributes Rosenblatt’s **$550** target to **17× FY2028 EPS**, implying **$32.35** on an undisclosed share and income basis. That multiple gives no explicit cash-flow horizon or discount rate. The article’s roughly **$89bn** trailing revenue is stale against the December exhibit. The **$230bn** FY2028 AI outlook did come from management in September. In December management maintained its positive assessment and declined to restate the figure when asked. The upside represented by that prior outlook remains economically relevant. In the model, P2 AI sales are **$167.69bn** in A and **$225.20bn** in B, on dates ending December 11, 2028. December disclosures about project readiness and procurement leave the realized level uncertain. [Investing.com, Rosenblatt coverage, opening paragraphs and disclosure](https://www.investing.com/news/analyst-ratings/rosenblatt-cuts-broadcom-stock-price-target-to-550-on-multiple-compression-93CH-5078872) · [Broadcom, September 2 call, CEO outlook](https://www.roic.ai/quote/AVGO/transcripts/2026-year/3-quarter) · [Broadcom, December 9 call, Q5, Q7 and Q8](https://backpack.exchange/stocks/AVGO/earnings/transcripts/fy2026-q4)
4. **Data aggregators and commentary.** MarketScreener carries FY2026 adjusted EBIT under its EBIT line, **$49.054bn** under its FY2026 free-cash-flow line, and **$24.737bn** of net debt. The exhibit determines the cash and carrying-debt inputs and reconciles company-defined FCF. MarketScreener’s revenue and net-income consensus are usable for the dated diagnostic below, with a mix of reporting bases across lines. Stock Analysis explicitly labels its FY2027 **$19.76 EPS** as adjusted. Fair Price Index’s December 10 **$349.96** is a composite of 50% DCF, 30% relative valuation and 20% analyst consensus, with insufficient detail to align its denominator and discount rate with this run. [MarketScreener, Projected Income Statement, Forecast Balance Sheet and Cash Flow Forecast](https://www.marketscreener.com/quote/stock/BROADCOM-INC-42668543/finances/) · [Stock Analysis, Financial Forecast and basis note](https://stockanalysis.com/stocks/avgo/forecast/) · [Fair Price Index, methodology weights and verdict](https://www.fairpriceindex.com/stock/AVGO/reports/2026-12-10) · [Broadcom, FY2026 Exhibit 99.1, GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000089/avgo-11012026x8kxex99.htm)

The contemporaneous **Monarch Compute Campus financing delay** tests the prior possibility of site delays and the F/G financing risks. Nscale’s prospectus and Anthropic’s prospectus identify the affected deployment as NVIDIA GPU capacity. NVIDIA’s December 9 Form 10-Q independently documents financing and site-readiness problems at its neocloud partners. Broadcom’s filed TPU and residual value support agreements describe separate arrangements. The episode strengthens the evidence that delivery delays are possible and leaves the amount of any Broadcom-specific shipment loss or guarantee draw unverified. It fits the existing project-timing condition. [Nscale, November 12 registration statement, Key Relationships](https://www.sec.gov/Archives/edgar/data/2110365/000119312526458722/ck0002110365-20261112.htm) · [Anthropic prospectus, Nscale Services Agreements](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm) · [Nscale project statement reproduced by Stock Analysis](https://stockanalysis.com/news/nscale-pauses-anthropic-data-center-west-virginia/) · [NVIDIA, December 9 Form 10-Q, Note 10 and Item 2](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000101/nvda-20261025.htm) · [Broadcom, October 27 Form 8-K, Item 2.03](https://investors.broadcom.com/static-files/0ee4f6b7-4a23-4de0-8f3e-48f147ae30d3#page=2)

### Consensus bridge

MarketScreener’s sourced fiscal-year revenue and net-income estimates are **179.153 / 81.699** for FY2027 and **280.160 / 136.953** for FY2028. Its Q1 pairs are **38.797 / 17.777** and **58.731 / 28.902**. For P1, I subtract `40/91 × Q1 FY2027` and add `41/91 × Q1 FY2028` to FY2027. For P2, I subtract `41/91 × Q1 FY2028` from FY2028 and add `43/364 × FY2029`. The FY2029 input is the December 10 S&P Global Market Intelligence snapshot via Simply Wall St, **371.2 / 166.9**. A public Q1 FY2029 revenue and net-income pair was unavailable, so P2 is a proxy using the FY2029 annual daily average. The fiscal boundaries follow Broadcom’s Sunday-closest-to-October-31 rule. EPS in all rows equals the displayed series’ unrounded net income divided by **4.882bn** shares. The probability-weighted operating rows are unconditional, with no going-concern income or sales contribution from G. [MarketScreener, annual and quarterly Projected Income Statement](https://www.marketscreener.com/quote/stock/BROADCOM-INC-42668543/finances/) · [Simply Wall St, Actuals and Forecasts, December 10 snapshot](https://simplywall.st/stocks/us/semiconductors/nasdaq-avgo/broadcom/future) · [Broadcom, FY2025 Form 10-K, Basis of Presentation](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm)

Positive gaps mean outside net income exceeds A. The revenue difference at A’s net margin accounts for **$0.74bn** of the P1 gap and **$32.31bn** of the P2 proxy gap. The share basis contributes **$0.00bn** after normalization. A full forward adjustment for investment income, acquisition items and tax basis is unavailable. The historical **$12.437bn** gap between Broadcom’s FY2026 reported and adjusted net income shows why the separately published adjusted EPS cannot fill that gap. The combined unallocated basis and margin residual is **$2.27bn** in P1 and **$10.46bn** in P2. [Broadcom, FY2026 Exhibit 99.1, GAAP to non-GAAP net income reconciliation](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000089/avgo-11012026x8kxex99.htm) · [Stock Analysis, adjusted EPS basis](https://stockanalysis.com/stocks/avgo/forecast/)

## Recheck tables

The final probabilities sum to **1.00** exactly and satisfy the required increments. The independent and corrected scripts agree within `1e-9`, and parsing the final JSON reproduces the printed outcomes and weighted value.

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The model added back projected PP&E depreciation while EBIT retained its historical expense allowance. [Broadcom FY2025 Note 17 and segment measurement](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm) · [FY2026 cash-flow statement](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000089/avgo-11012026x8kxex99.htm) | Confirmed, applied | **−$5.07** |
| F2 | Assumption | The proposed merger of A and B would discard the distinct external purchasing channel evidenced by TPU systems sales. [Alphabet Q3 call, TPU sales](https://s206.q4cdn.com/479360582/files/doc_events/2026/Oct/28/2026_Q3_Earnings_Transcript.pdf) | Rejected | $0.00 |
| F3 | Assumption | The proposed removal of the terminal return premium across all cases overlooks the installed workloads and qualified programs retained in their respective outcomes. [Nutanix Q1 results](https://ir.nutanix.com/news-releases/news-release-details/nutanix-reports-first-quarter-fiscal-2027-financial-results) · [Broadcom April 6 Item 8.01](https://www.sec.gov/Archives/edgar/data/1730168/000119312526144028/d87999d8k.htm) | Rejected | $0.00 |
| F4 | Assumption | The proposed cash or financing reset has no new Broadcom borrowing figure, and the completed Anthropic placement verifies the outlay already modeled. [Broadcom August Note 6](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm) · [Anthropic November Item 3.02](https://www.sec.gov/Archives/edgar/data/2130357/000162828026075973/ant-20261119.htm) | Rejected | $0.00 |
| F5 | Outside discrepancy | Dilikoglu and VertexUno, disclosed independent models, give higher values using different dates, financing, discount and terminal conventions. [Dilikoglu pp. 6, 8](https://dilikogluresearch.com/reports/avgo-initiation-2026-11-27/pdf?download=1) · [VertexUno pp. 18, 55](https://www.vertexuno.com/research-pdf/avgo-report.pdf) | Rejected | $0.00 |
| F6 | Outside discrepancy | The secondary, AI-assisted Rosenblatt summary carries stale trailing revenue and an EPS-multiple target, while the December call left the September FY2028 AI figure unreaffirmed. [Investing.com, opening paragraphs](https://www.investing.com/news/analyst-ratings/rosenblatt-cuts-broadcom-stock-price-target-to-550-on-multiple-compression-93CH-5078872) · [Broadcom FY2026 exhibit](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000089/avgo-11012026x8kxex99.htm) · [December call, Q5 and Q8](https://backpack.exchange/stocks/AVGO/earnings/transcripts/fy2026-q4) | Rejected | $0.00 |
| F7 | Outside discrepancy | MarketScreener, a data aggregator, presents adjusted FY2026 EBIT and different FCF and net-debt figures, while the model already uses the issuer’s figures. [MarketScreener financials](https://www.marketscreener.com/quote/stock/BROADCOM-INC-42668543/finances/) · [Broadcom FY2026 exhibit](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000089/avgo-11012026x8kxex99.htm) | Rejected | $0.00 |
| F8 | Outside discrepancy | The reported Nscale funding pause concerns a GPU project identified by issuer filings and provides no evidence of a lost Broadcom order or a guarantee call. [Nscale registration statement](https://www.sec.gov/Archives/edgar/data/2110365/000119312526458722/ck0002110365-20261112.htm) · [NVIDIA December 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000101/nvda-20261025.htm) | Rejected | $0.00 |
| F9 | Outside discrepancy | MarketScreener and Simply Wall St, consensus aggregators, imply higher P2 sales than A, with an estimated FY2029 stub and unverified shipment conversion. [MarketScreener forecasts](https://www.marketscreener.com/quote/stock/BROADCOM-INC-42668543/finances/) · [Simply Wall St December 10 snapshot](https://simplywall.st/stocks/us/semiconductors/nasdaq-avgo/broadcom/future) · [Broadcom December call, Q7–Q8](https://backpack.exchange/stocks/AVGO/earnings/transcripts/fy2026-q4) | Rejected | $0.00 |
| F10 | Outside discrepancy | Fair Price Index, a commentary composite, blends DCF, relative valuation and analyst targets in its $349.96 estimate. [Fair Price Index, December 10 weights](https://www.fairpriceindex.com/stock/AVGO/reports/2026-12-10) | Rejected | $0.00 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $301.57 | $296.86 |
| B | $491.68 | $482.57 |
| C | $202.25 | $198.35 |
| D | $267.36 | $262.85 |
| E | $125.90 | $122.94 |
| F | $157.69 | $154.33 |
| G | $0.00 | $0.00 |

### Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, December 11, 2027 | Re-based consensus | 188.56 | 86.91 | $17.80 |
| P1 | Probability-weighted model | 181.61 | 81.30 | $16.65 |
| P1 | Most likely, A | 186.92 | 83.90 | $17.19 |
| P2, December 11, 2028 | Re-based consensus proxy | 297.55 | 143.65 | $29.42 |
| P2 | Probability-weighted model | 224.75 | 100.47 | $20.58 |
| P2 | Most likely, A | 225.36 | 100.88 | $20.66 |

### Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +3.01 | Not computable in full. Share basis 0.00. | +0.74 | Not computable alone. Basis plus margin residual +2.27. |
| P2 proxy | +42.77 | Not computable in full. Share basis 0.00. | +32.31 | Not computable alone. Basis plus margin residual +10.46. |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $354.75 | $255.78 | $276.13 | $313.01 |
| B | $582.59 | $411.46 | $460.21 | $503.90 |
| C | $232.62 | $173.87 | $186.34 | $218.79 |
| D | $312.92 | $227.28 | $244.81 | $290.25 |
| E | $141.85 | $109.38 | $116.55 | $143.74 |
| F | $180.58 | $135.59 | $144.77 | $176.53 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Recurring Custom Designs | 0.35 | $296.86 |
| B | Merchant ASIC Expansion | 0.20 | $482.57 |
| C | Design Substitution | 0.15 | $198.35 |
| D | VMware Workload Exit | 0.10 | $262.85 |
| E | Compute Spending Reset | 0.10 | $122.94 |
| F | Backstop Loss Survival | 0.08 | $154.33 |
| G | Corporate Debt Restructuring | 0.02 | $0.00 |

**Weighted fair value: $281.09 per share**

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.35 → 0.35 | $301.57 → $296.86 |
| F1 | B | 0.20 → 0.20 | $491.68 → $482.57 |
| F1 | C | 0.15 → 0.15 | $202.25 → $198.35 |
| F1 | D | 0.10 → 0.10 | $267.36 → $262.85 |
| F1 | E | 0.10 → 0.10 | $125.90 → $122.94 |
| F1 | F | 0.08 → 0.08 | $157.69 → $154.33 |

```json
[
  {"name": "Recurring Custom Designs", "probability": 0.35, "fair_value": 296.86},
  {"name": "Merchant ASIC Expansion", "probability": 0.20, "fair_value": 482.57},
  {"name": "Design Substitution", "probability": 0.15, "fair_value": 198.35},
  {"name": "VMware Workload Exit", "probability": 0.10, "fair_value": 262.85},
  {"name": "Compute Spending Reset", "probability": 0.10, "fair_value": 122.94},
  {"name": "Backstop Loss Survival", "probability": 0.08, "fair_value": 154.33},
  {"name": "Corporate Debt Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```