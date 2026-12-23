# Manhattan Associates (MANH) — Refute

**Probability-weighted fair value is $105.52 per diluted share as of December 21, 2026, down from $106.60.** The largest correction comes from management’s preliminary FY2027 outlook. It shifts the base case toward services and away from faster-growing cloud subscriptions. A new outcome for paid AI subscriptions adds $0.30 to the weighted value.

The valuation uses 58.586893 million diluted Nasdaq common shares, $23.046 million of excess assets, zero financial debt and new borrowing, and 3.25% perpetual growth. The 9.60% discount rate is the sum of the latest official 10-year par yield I could verify, 4.98% on December 18, and Damodaran’s December 1 trailing-12-month adjusted-payout premium of 4.62%. The share count combines 58.061893 million shares on the October 28 filing cover with 0.525 million Q3 diluted equivalents. Figures are in USD millions except per-share values and ratios. Sources were retrieved December 21, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, December 18 row](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve) · [NYU Stern, Damodaran Online, Equity Risk Premiums update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Manhattan Associates, September 2026 Form 10-Q, cover and income statement](https://www.sec.gov/Archives/edgar/data/1056696/000119312526441094/manh-20260930.htm)

## Challenge

The upside pre-mortem had two routes to a large miss. Customers could standardize several products at once, letting Manhattan win accounts it previously could not serve. Separately, existing customers could pay recurring fees for agents across the warehouses they already run. The downside pre-mortem began with a project freeze that also delayed cash collection. An ERP-led replacement wave or a prolonged outage could then turn delayed spending into lost renewals. The pre-mortem also considered hosting repricing, a forced sale, litigation and a strategic bid. I recorded it before opening new sources and saved the independent findings before reading outside valuations. [Pre-mortem](/C:/Users/Dylan/projects/company-reports/MANH/MANH-20261221T202740Z-9cdc/workings/03-refute-pre-mortem.md) · [Independent findings](/C:/Users/Dylan/projects/company-reports/MANH/MANH-20261221T202740Z-9cdc/workings/03-refute-independent-findings.md)

### Independent rebuild

The rebuild starts with reported geographic and product sales, then reconstructs recognized subscriptions from the installed base, migrations and new awards. It builds labor and hosting costs, R&D, selling, G&A, SBC, taxes and the operating balance sheet before discounting owner cash flow. It uses the prior model’s declared driver assumptions as inputs and reproduces all six original values to the cent without using its forecast schedules. The corrected operating balance sheets balance in every period, with the largest residual below $0.000001 million. [Independent PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/MANH/MANH-20261221T202740Z-9cdc/workings/03-refute-rebuild.ps1)

- **Period 1.** The midpoint of FY2026 guidance implies Q4 revenue of $290.804 million and EBIT of $72.671 million after subtracting filed nine-month results. Q3 reported $306.187 million and $80.995 million, respectively. The first period now uses 10/92 of the implied Q4 sales and earnings and removes the corresponding FY2027 tail. The revenue cutoff is applied throughout the forecast. The valuation-date cash balance remains an estimate built from the September statement and a fourth-quarter cash bridge. There was no newer balance sheet in the filings checked. [Manhattan Associates, Q3 2026 Form 8-K, Exhibit 99.1, Guidance](https://www.sec.gov/Archives/edgar/data/1056696/000119312526434178/manh-ex99_1.htm) · [September 2026 Form 10-Q, income and cash-flow statements](https://www.sec.gov/Archives/edgar/data/1056696/000119312526441094/manh-20260930.htm)
- **The operating correction.** The CFO’s October 27 preliminary FY2027 outlook specified about 20% cloud growth, low-single-digit services growth and operating-margin expansion. The prior central build implied about 24% cloud growth and a roughly 3% services decline. A and E now use 20% cloud growth and 3% services growth for fiscal 2027, with 3% a modeling judgment. The recognized-equivalent contribution from new cloud awards drops from $78.0 million to $53.6 million, and the implementation contribution rises. D follows the same path through P2, before its P3 outage. The different P1 figures in B and C reflect their distinct adoption and competitive paths. A’s revised P1 sales are about 4% above four times Q3 sales, while its EBIT is about 1% below four times Q3 EBIT. [Manhattan Associates, Q3 2026 earnings webcast, CFO’s prepared FY2027 remarks](https://ir.manh.com/events/event-details/manhattan-associates-q3-2026-earnings-call) · [Stock Analysis, transcript of CFO remarks](https://stockanalysis.com/stocks/manh/transcripts/717275-q3-2026/)
- **Downturn and recovery.** Every going concern still has a 5.1% P2 sales decline. FY2020 provides the consolidated analogue, with services down 15.8%, cloud up 70.5%, and a slightly higher EBIT margin despite lower EBIT dollars. The model’s larger installed cloud book forces a deeper decline in projects to reach the same consolidated depth. B’s roughly 35% P3 rebound is materially faster than the roughly 13% FY2021 rebound. It requires postponed installations and a concurrent channel ramp. Public contracts do not establish that timing. [Manhattan Associates, FY2020 Form 10-K, MD&A Results of Operations and consolidated income statement](https://www.sec.gov/Archives/edgar/data/1056696/000156459021004542/manh-10k_20201231.htm) · [FY2022 Form 10-K, consolidated income statement](https://www.sec.gov/Archives/edgar/data/1056696/000095017023001892/manh-20221231.htm)
- **Moat and returns.** Repeatable software interfaces make replacement easier. Existing sites still have staff training, configurations, equipment integration and cutover risk. Those switching costs support M1 in A, B, E and G. An outage can make customers willing to incur those costs in D, and competitive displacement erodes the benefit in C. There is no verified standalone pricing premium. Manhattan’s FY2023–25 after-tax EBIT on average assets excluding cash was 46.4%, 47.9% and 43.0%. A rough incremental check, using changes in average assets excluding cash and EBIT at a common 25% tax rate, yields 60.1% in FY2024 and 10.1% in FY2025 after removing unusual health-claim and restructuring items. Both are sensitive to the small capital base. Descartes’ comparable average-asset return is about 10.7%. I retained 11% for M1 cases and used \(R=r\) in C and D while retaining their operating margins. [DHL, Mexican Marvel fulfillment case, implementation](https://www.dhl.com/at-en/microsites/supply-chain/fulfillment-network/knowledge-hub/mexican-marvel-how-an-international-business-got-a-much-needed-health-boost-with-flexible-scalable-fulfillment.html) · [SAP Learning, Warehouse Management in S/4HANA Cloud Public Edition](https://learning.sap.com/courses/applying-sap-s-4hana-cloud-public-edition-warehouse-management/contextualizing-warehouse-management-in-s-4hana-cloud-public-edition_bd13ab0e-5798-44e8-b1bd-4cf3c892ed40) · [Manhattan Associates, FY2025 Form 10-K, financial statements](https://www.sec.gov/Archives/edgar/data/1056696/000119312526037138/manh-20251231.htm) · [Descartes, FY2026 Form 40-F exhibit, statements of operations and financial position](https://www.sec.gov/Archives/edgar/data/1050140/000110465926026450/dsgx-20260131xex99d2.htm)
- **Cash, tax and recovery.** Manhattan asserts permanent reinvestment of foreign earnings. A remittance would have no additional U.S. income tax, but local withholding, entity-level cash and timing are unknown. Full release of the excluded $147.572 million before withholding would add $2.52 per going-concern share. The modeled $50.025 million of deferred-tax use remains a timing judgment. The company identifies accelerated domestic R&D relief in 2025–26 and reports other deferred tax assets, without a realization schedule for the remaining balance. For F, repurchases stop and the business pursues cuts, financing and a sale before wind-down. Estimated proceeds of $241.7 million less $246.0 million in claims yield an unfloored present value of **−$0.06 per share** and zero common recovery. Transfer proceeds, refunds and exit claims are judgments. [Manhattan Associates, FY2025 Form 10-K, Note 3](https://www.sec.gov/Archives/edgar/data/1056696/000119312526037138/manh-20251231.htm) · [September 2026 Form 10-Q, Notes 5 and 7 and Liquidity](https://www.sec.gov/Archives/edgar/data/1056696/000119312526441094/manh-20260930.htm)

The outcome probabilities continue to distinguish conversion, suite wins, competitive displacement, reliability failure, litigation and funding failure. Recession remains a condition within outcomes. I verified no subsequent issuer filing or court disposition that changes an outcome as of the valuation date. The relevant recent issuer news includes Rensa’s December 14 selection of Manhattan and the December 15 release on obstacles to agent adoption. [Manhattan Associates, SEC Filings, newest rows](https://ir.manh.com/sec-filings) · [Manhattan Associates, Press Releases, December entries](https://ir.manh.com/node/5816) · [September 2026 Form 10-Q, Note 7, litigation](https://www.sec.gov/Archives/edgar/data/1056696/000119312526441094/manh-20260930.htm)

## Outside views

| Outside view | Date and valuation basis | Test against primary evidence |
|---|---|---|
| **Higher cash-flow value** | Simply Wall St’s December 16 two-stage FCFE model gives $185.76. It uses ten FY2027–36 flows, an 8.60% equity rate and roughly 58.1 million shares inferred from its rounded outputs. Holding its published terminal dollars fixed and applying this run’s rate, shares and excess cash gives $171.21. | Its $425.4 million first-year cash flow is close to consensus CFO less capex. From the filings, September TTM CFO less capex was $379.607 million and $258.927 million after the $120.680 million SBC expense. Revised A starts at $258.4 million of owner cash flow. The starting cash-flow basis still explains much of the difference after aligning rates and shares. [Simply Wall St, Valuation, Raw data](https://simplywall.st/stocks/us/software/nasdaq-manh/manhattan-associates/valuation) · [Manhattan Associates, FY2025 and September 2026 cash-flow statements](https://www.sec.gov/Archives/edgar/data/1056696/000119312526441094/manh-20260930.htm) |
| **Highest sell-side price view** | December 17–18 public analyst data show a $310 high target and $284.45 average over 12 months. Cash-flow basis, forecast horizon beyond the target date, diluted denominator and required return are unavailable in the public entries. | The product and operating evidence can be tested through the filings and management’s remarks. The target figures lack the inputs for a comparable owner-cash-flow calculation. [Stock Analysis, S&P Global consensus, Stock Price Forecast and Latest Forecasts](https://stockanalysis.com/stocks/manh/forecast/) |
| **Paid AI upside** | Artisan’s Q3 letter cites customer feedback, early savings and potential monetization. It gives no company DCF, horizon, rate or share count. Aries’ December analyst summary separately identified the preliminary FY2027 outlook. | Manhattan’s release notes show the paid add-on and metered AI units. Management describes four usage tiers priced as a percentage of base subscriptions, with margin targeted near the rest of cloud. Pilot reports lack a denominator and disclosed uplift, but paid subscriptions for existing customers are established. This changed the outcome set. [Artisan Small Cap Fund, Q3 2026 Commentary, Portfolio Activity](https://www.artisanpartners.com/content/dam/documents/quarterly-commentary/vr/2026/3q/ARTSX-APDSX-APHSX-QCommentary-3Q26-vR.pdf#page=3) · [Aries, MANH Analysts, Bull Case](https://www.aries.com/us/en/stocks/MANH/analysts) · [Manhattan Associates, Waypoints Omni 26.1, Agent Foundry access](https://www.manh.com/releases/2026/waypoints-omnichannel-26.1) · [Waypoints Omni 26.2, Agent Observability and Usage Analytics](https://www.manh.com/releases/2026/waypoints-omnichannel-26.2) · [Manhattan Associates, Citi Global TMT webcast, pricing Q&A](https://ir.manh.com/events/event-details/citi-2026-global-tmt-conference) · [Stock Analysis, transcript of pricing Q&A](https://stockanalysis.com/stocks/manh/transcripts/740928-citi-s-2026-global-tmt-conference/) |
| **Lower structural and cyclical cases** | MCH’s October 21 model gives $72.57 for structural AI disruption. Its five-year FCFF model gives $170 with a 26× exit multiple and $115 with a 2.5% Gordon terminal, at 9% WACC and about 58 million starting diluted shares. It treats stock pay through dilution. Trading Advisor’s April 2025 bear DCF gives $70.29–$92.22 and lists 61.82 million shares, with insufficient detail on its rate, annual path and stock-pay bridge. | The project-deferral mechanism appears in Manhattan’s FY2020 results. ERP displacement is a separate cause covered by C. The reviewed product evidence supports automation of tasks within warehouse software, with no verified broad replacement of the underlying warehouse execution systems. Changing from the outside exit multiple to its own Gordon method substantially narrows the valuation gap. [MCH Analysis, Scenario Tree and Model Appendix](https://www.mchanalysis.com/research/manh-research-2026.html) · [Trading Advisor, April 2025 report, valuation section](https://tradingadvisorstorage.blob.core.windows.net/pdfs/manh_2025_04_report_v2.1.pdf#page=12) · [Manhattan Associates, FY2020 Form 10-K, MD&A](https://www.sec.gov/Archives/edgar/data/1056696/000156459021004542/manh-10k_20201231.htm) |
| **Lower after-SBC cross-check** | Fundamentalytics’ November 11 model gives about $100 centrally and about $80–$140 across growth cases. It starts with $239 million of after-stock-pay firm cash flow, uses five years then a fade, an 8.5% firm rate and 2.5% terminal growth. Its exact valuation share denominator is unclear. | Its starting cash-flow basis is closer to owner cash flow. A smooth growth forecast handles deferrals differently from the early downturn and recovery in this run. The public short-thesis material reviewed gave no stronger documented cause for another outcome. [Fundamentalytics, MANH, How We Value This Business](https://fundamentalytics.com/stocks/manh/) |

### G — Agent Subscription Scale

**Operating path.** Manhattan’s existing warehouse customers buy and expand separately priced agent subscriptions while core cloud migrations and new core awards follow A. This can occur with selective suite attachment and without a breakout in smaller accounts. The middle case assumes incremental paid attachment to 12%, 30% and 50% of eligible opening cloud subscription dollars at P5, P10 and P20, at a 20% uplift on attached spend. Those inputs are judgments. Management confirms the commercial structure and intended cloud-like margin. The model uses the same direct cloud cost rates and adds the incremental subscriptions to the existing cloud book. It assumes no extra project-hours uplift and applies the same P2 group downturn. Incremental fiscal agent sales are about $24 million, $105 million and $302 million at those three horizons. [Manhattan Associates, Citi Global TMT webcast, management pricing and margin Q&A](https://ir.manh.com/events/event-details/citi-2026-global-tmt-conference) · [Manhattan Associates, Waypoints Omni 26.2, usage credits](https://www.manh.com/releases/2026/waypoints-omnichannel-26.2)

**Probability and resolution.** I moved 0.05 from A to G. Launch and paid conversions support a separate path. Management’s early pilots were selected, and neither population-wide attach nor realized price is public. The path is resolved by December 2036 through recurring paid attachment across independent installed customers, disclosed agent subscription revenue or equivalent contract evidence. The size anchors are $1.95 billion and $3.00 billion at P5 and P10. The same operating-software spend proxy, including older solutions, is $23.0 billion today and $45.3 billion at P10. The model implies about 5.1% and 6.5% share, respectively, with revenue growing 10.2% annually to P5 and 9.0% from P5 to P10. The return premium in G comes from M1 in the core platform. Agent fees receive no separate moat. [STIQ, 2025 WMS Software Report, pp. 2 and 9](https://hy-tek.com/wp-content/uploads/2025/09/STIQ-2025-WMS-SOFTWARE-REPORT-v1.pdf) · [Manhattan Associates, September 2026 Form 10-Q, revenue and FY2026 guidance context](https://www.sec.gov/Archives/edgar/data/1056696/000119312526441094/manh-20260930.htm)

## Corrected schedules

Each period ends December 21. NI is normalized income to common after SBC. WC is operating working-capital investment. Other includes commissions, minimum cash changes, tax timing and the late-period investment allowance. Net operating assets are before financing. The allowance makes the transition to terminal reinvestment explicit, and its amount remains a judgment. No new borrowing is available in the model.

### Revenue size and persistence checks

| ID | P5 sales / size anchor | P10 sales / size anchor | Largest absolute gap | Final revenue growth | Final EBIT margin |
|---|---:|---:|---:|---:|---:|
| A | 1,890.1 / 1,900.0 | 2,833.2 / 2,850.0 | 0.6% | 3.6% | 28.8% |
| B | 2,397.5 / 2,350.0 | 4,243.7 / 4,000.0 | 6.1% | 3.5% | 30.5% |
| C | 1,273.7 / 1,350.0 | 1,501.9 / 1,650.0 | 9.0% | 3.6% | 24.8% |
| D | 1,365.9 / 1,450.0 | 2,269.2 / 2,350.0 | 5.8% | 3.6% | 27.0% |
| E | 1,890.1 / 1,900.0 | 2,833.2 / 2,850.0 | 0.6% | 3.6% | 28.8% |
| G | 1,913.7 / 1,950.0 | 2,937.5 / 3,000.0 | 2.1% | 3.9% | 29.4% |

B’s gap comes from larger recognized awards and higher installed-base expansion. C’s gap comes from competitive renewal and pricing pressure. The dollar gaps in D reflect the outage’s impact on the recognized subscription base. Every gap is within the 25% reconciliation threshold.

### A — Cloud Conversion

| P | Sales | Cloud | Services | EBIT | NI | Capex − D&A | WC | Other | Owner CF | Net op. assets |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,278.6 | 614.2 | 530.2 | 320.8 | 240.6 | 5.2 | -28.8 | 5.7 | 258.4 | 13.0 |
| 2 | 1,213.4 | 690.9 | 406.5 | 310.9 | 232.9 | 5.0 | 25.0 | -6.8 | 209.7 | 36.2 |
| 3 | 1,467.1 | 835.8 | 521.7 | 396.2 | 291.6 | 6.0 | -119.2 | 23.6 | 381.2 | -53.4 |
| 4 | 1,700.5 | 991.3 | 605.9 | 458.7 | 337.2 | 6.9 | -58.5 | 24.8 | 364.0 | -80.2 |
| 5 | 1,890.1 | 1,144.0 | 649.8 | 517.0 | 380.0 | 7.7 | -62.7 | 22.4 | 412.6 | -112.8 |
| 6 | 2,069.3 | 1,292.8 | 686.5 | 573.3 | 421.4 | 8.4 | -62.5 | 21.6 | 453.9 | -145.3 |
| 7 | 2,261.0 | 1,444.2 | 731.7 | 631.4 | 464.1 | 9.2 | -61.4 | 27.9 | 488.4 | -169.7 |
| 8 | 2,457.4 | 1,595.7 | 780.7 | 689.8 | 507.0 | 9.9 | -61.3 | 27.9 | 530.4 | -193.1 |
| 9 | 2,648.2 | 1,744.1 | 826.3 | 746.7 | 548.9 | 10.7 | -60.6 | 28.5 | 570.3 | -214.5 |
| 10 | 2,833.2 | 1,889.1 | 869.3 | 802.1 | 589.5 | 11.4 | -59.5 | 27.7 | 609.9 | -234.8 |
| 11 | 3,015.6 | 2,031.1 | 911.9 | 856.4 | 629.4 | 12.1 | -58.5 | 27.2 | 648.5 | -253.9 |
| 12 | 3,197.2 | 2,171.6 | 954.9 | 910.0 | 668.9 | 12.8 | -57.9 | 27.0 | 686.9 | -272.0 |
| 13 | 3,360.0 | 2,302.4 | 988.7 | 959.1 | 705.0 | 13.5 | -54.7 | 24.8 | 721.4 | -288.5 |
| 14 | 3,514.4 | 2,427.1 | 1,019.9 | 1,005.6 | 739.1 | 14.1 | -52.4 | 23.6 | 753.9 | -303.2 |
| 15 | 3,673.4 | 2,548.8 | 1,058.1 | 1,053.7 | 774.4 | 14.7 | -50.3 | 23.5 | 786.5 | -315.3 |
| 16 | 3,834.4 | 2,668.8 | 1,099.6 | 1,101.5 | 809.6 | 15.3 | -49.3 | 23.5 | 820.1 | -325.9 |
| 17 | 3,993.4 | 2,786.4 | 1,141.1 | 1,148.5 | 844.1 | 16.0 | -48.4 | 87.8 | 788.8 | -270.5 |
| 18 | 4,147.9 | 2,900.9 | 1,181.1 | 1,194.2 | 877.8 | 16.6 | -47.2 | 156.2 | 752.2 | -144.9 |
| 19 | 4,302.8 | 3,014.2 | 1,222.5 | 1,239.7 | 911.2 | 17.2 | -46.6 | 229.5 | 711.1 | 55.3 |
| 20 | 4,457.2 | 3,125.9 | 1,264.7 | 1,284.8 | 944.3 | 17.8 | -45.8 | 307.0 | 665.3 | 334.3 |

### B — Suite Standardization

| P | Sales | Cloud | Services | EBIT | NI | Capex − D&A | WC | Other | Owner CF | Net op. assets |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,304.1 | 656.8 | 515.4 | 335.0 | 251.3 | 5.3 | -49.4 | 12.3 | 283.0 | -0.9 |
| 2 | 1,237.6 | 755.1 | 370.8 | 334.0 | 250.2 | 5.1 | 13.6 | -3.6 | 235.1 | 14.2 |
| 3 | 1,664.9 | 954.9 | 600.7 | 449.9 | 331.1 | 6.9 | -138.9 | 42.2 | 420.9 | -75.6 |
| 4 | 2,046.0 | 1,195.3 | 746.1 | 552.4 | 406.0 | 8.6 | -96.8 | 45.7 | 448.5 | -118.1 |
| 5 | 2,397.5 | 1,454.8 | 843.3 | 659.1 | 484.5 | 10.1 | -114.0 | 47.1 | 541.2 | -174.9 |
| 6 | 2,741.8 | 1,722.3 | 924.8 | 768.4 | 564.8 | 11.7 | -122.5 | 48.3 | 627.3 | -237.4 |
| 7 | 3,102.0 | 2,001.3 | 1,009.5 | 883.2 | 649.1 | 13.3 | -120.0 | 56.3 | 699.6 | -287.9 |
| 8 | 3,478.3 | 2,288.7 | 1,100.8 | 1,002.4 | 736.7 | 15.0 | -123.7 | 58.5 | 787.0 | -338.1 |
| 9 | 3,864.1 | 2,581.2 | 1,195.6 | 1,124.4 | 826.5 | 16.8 | -126.1 | 59.1 | 876.6 | -388.3 |
| 10 | 4,243.7 | 2,870.6 | 1,286.6 | 1,245.6 | 915.5 | 18.6 | -125.4 | 58.3 | 964.0 | -436.7 |
| 11 | 4,536.6 | 3,102.7 | 1,348.8 | 1,342.9 | 987.0 | 20.0 | -101.4 | 46.0 | 1,022.4 | -472.1 |
| 12 | 4,824.6 | 3,329.7 | 1,410.5 | 1,438.5 | 1,057.3 | 21.4 | -99.4 | 45.1 | 1,090.1 | -504.9 |
| 13 | 5,106.2 | 3,550.1 | 1,472.2 | 1,531.7 | 1,125.8 | 22.8 | -96.4 | 43.9 | 1,155.5 | -534.6 |
| 14 | 5,386.2 | 3,767.2 | 1,535.2 | 1,624.1 | 1,193.7 | 24.2 | -94.9 | 43.5 | 1,220.9 | -561.8 |
| 15 | 5,666.4 | 3,978.7 | 1,603.4 | 1,712.3 | 1,258.6 | 25.5 | -91.8 | 42.8 | 1,282.1 | -585.3 |
| 16 | 5,934.1 | 4,182.1 | 1,667.1 | 1,797.1 | 1,320.9 | 26.7 | -88.7 | 41.1 | 1,341.7 | -606.2 |
| 17 | 6,194.4 | 4,379.1 | 1,729.5 | 1,879.3 | 1,381.3 | 27.9 | -85.9 | 146.4 | 1,292.9 | -517.8 |
| 18 | 6,444.3 | 4,567.9 | 1,789.7 | 1,958.2 | 1,439.3 | 29.0 | -82.3 | 258.4 | 1,234.2 | -312.7 |
| 19 | 6,688.6 | 4,751.0 | 1,849.8 | 2,034.9 | 1,495.6 | 30.1 | -79.7 | 377.9 | 1,167.3 | 15.6 |
| 20 | 6,925.2 | 4,927.2 | 1,908.8 | 2,108.9 | 1,550.0 | 31.2 | -76.6 | 503.4 | 1,092.1 | 473.6 |

### C — Switching Costs Erode

| P | Sales | Cloud | Services | EBIT | NI | Capex − D&A | WC | Other | Owner CF | Net op. assets |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,200.6 | 609.3 | 462.0 | 309.3 | 232.0 | 4.9 | -33.7 | 0.2 | 260.6 | 2.3 |
| 2 | 1,139.4 | 659.8 | 368.8 | 288.9 | 216.4 | 4.6 | 54.8 | -11.0 | 168.1 | 50.6 |
| 3 | 1,198.6 | 697.1 | 401.7 | 318.3 | 234.3 | 4.7 | -56.9 | -2.6 | 289.1 | -4.2 |
| 4 | 1,235.0 | 730.3 | 415.1 | 322.5 | 237.1 | 4.7 | 9.2 | -3.2 | 226.3 | 6.6 |
| 5 | 1,273.7 | 767.5 | 425.5 | 328.1 | 241.1 | 4.8 | 7.9 | -1.9 | 230.3 | 17.4 |
| 6 | 1,307.8 | 806.7 | 428.4 | 337.8 | 248.3 | 4.8 | 7.0 | -1.7 | 238.1 | 27.5 |
| 7 | 1,349.8 | 851.8 | 432.3 | 345.7 | 254.1 | 4.8 | -13.1 | 27.1 | 235.3 | 46.3 |
| 8 | 1,399.4 | 899.6 | 439.9 | 354.7 | 260.7 | 4.9 | -13.9 | 51.2 | 218.5 | 88.5 |
| 9 | 1,450.2 | 948.0 | 447.2 | 363.7 | 267.3 | 4.9 | -14.4 | 76.9 | 199.8 | 156.0 |
| 10 | 1,501.9 | 995.8 | 455.4 | 372.1 | 273.5 | 5.0 | -14.3 | 101.9 | 180.9 | 248.6 |

### D — Reliability Shock

| P | Sales | Cloud | Services | EBIT | NI | Capex − D&A | WC | Other | Owner CF | Net op. assets |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,278.6 | 614.2 | 530.2 | 320.8 | 240.6 | 5.2 | -28.8 | 5.7 | 258.4 | 13.0 |
| 2 | 1,213.4 | 690.9 | 406.5 | 310.9 | 232.9 | 5.0 | 25.0 | -6.8 | 209.7 | 36.2 |
| 3 | 1,189.0 | 677.9 | 407.2 | 244.7 | 180.1 | 4.9 | 26.6 | -12.1 | 160.6 | 55.6 |
| 4 | 1,233.2 | 728.7 | 411.0 | 288.5 | 212.0 | 5.2 | -10.2 | 1.0 | 216.1 | 51.6 |
| 5 | 1,365.9 | 825.2 | 454.6 | 364.4 | 267.8 | 5.8 | -109.4 | 12.7 | 358.8 | -39.3 |
| 6 | 1,527.8 | 938.9 | 508.6 | 411.7 | 302.6 | 6.5 | -34.6 | 16.8 | 313.9 | -50.6 |
| 7 | 1,712.6 | 1,070.7 | 566.2 | 459.8 | 338.0 | 7.3 | -46.9 | 25.6 | 351.9 | -64.6 |
| 8 | 1,901.6 | 1,210.3 | 619.5 | 510.0 | 374.9 | 8.2 | -51.1 | 26.5 | 391.2 | -81.0 |
| 9 | 2,088.5 | 1,351.7 | 668.3 | 560.0 | 411.6 | 9.1 | -52.7 | 27.5 | 427.8 | -97.1 |
| 10 | 2,269.2 | 1,490.7 | 712.8 | 608.2 | 447.0 | 9.9 | -52.5 | 26.8 | 462.8 | -112.9 |
| 11 | 2,433.5 | 1,621.0 | 749.4 | 652.2 | 479.4 | 10.7 | -49.9 | 24.8 | 493.7 | -127.2 |
| 12 | 2,592.3 | 1,747.9 | 783.4 | 694.2 | 510.3 | 11.5 | -48.9 | 24.1 | 523.6 | -140.6 |
| 13 | 2,720.2 | 1,858.7 | 802.9 | 728.9 | 535.8 | 12.2 | -44.0 | 20.3 | 547.3 | -152.1 |
| 14 | 2,842.1 | 1,963.1 | 822.3 | 760.9 | 559.3 | 12.8 | -41.4 | 19.3 | 568.6 | -161.4 |
| 15 | 2,965.8 | 2,061.6 | 848.9 | 796.9 | 585.7 | 13.3 | -38.1 | 18.7 | 591.8 | -167.5 |
| 16 | 3,092.8 | 2,158.7 | 879.6 | 832.8 | 612.1 | 13.9 | -37.1 | 18.8 | 616.5 | -171.9 |
| 17 | 3,220.4 | 2,253.8 | 912.4 | 868.2 | 638.1 | 14.5 | -36.2 | 73.4 | 586.4 | -120.2 |
| 18 | 3,344.5 | 2,346.4 | 944.2 | 902.7 | 663.5 | 15.1 | -35.3 | 131.5 | 552.3 | -9.0 |
| 19 | 3,469.0 | 2,438.1 | 977.1 | 937.1 | 688.7 | 15.6 | -34.8 | 193.8 | 514.2 | 165.6 |
| 20 | 3,593.1 | 2,528.4 | 1,010.6 | 971.0 | 713.7 | 16.2 | -34.3 | 259.7 | 472.1 | 407.2 |

### E — Litigation Cash Loss

The E schedule follows A except for these litigation cash losses. The losses reduce net income and owner cash flow by the same amount.

| P | Cash loss | E net income | E owner cash flow |
|---:|---:|---:|---:|
| 2 | 2.0 | 230.9 | 207.7 |
| 3 | 3.0 | 288.6 | 378.2 |
| 4 | 25.0 | 312.2 | 339.0 |

### G — Agent Subscription Scale

| P | Sales | Cloud | Services | EBIT | NI | Capex − D&A | WC | Other | Owner CF | Net op. assets |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,278.6 | 614.2 | 530.2 | 320.8 | 240.6 | 5.2 | -28.8 | 5.7 | 258.4 | 13.0 |
| 2 | 1,213.4 | 693.3 | 404.2 | 311.7 | 233.5 | 5.0 | 23.8 | -6.6 | 211.3 | 35.2 |
| 3 | 1,473.8 | 842.6 | 521.6 | 398.8 | 293.5 | 6.0 | -121.1 | 24.6 | 384.0 | -55.3 |
| 4 | 1,713.7 | 1,004.6 | 605.9 | 463.8 | 340.9 | 7.0 | -61.5 | 25.9 | 369.5 | -83.8 |
| 5 | 1,913.7 | 1,167.6 | 649.8 | 526.1 | 386.7 | 7.8 | -67.4 | 24.2 | 422.1 | -119.2 |
| 6 | 2,105.7 | 1,329.1 | 686.5 | 587.3 | 431.7 | 8.6 | -68.4 | 23.8 | 467.7 | -155.3 |
| 7 | 2,312.4 | 1,495.7 | 731.7 | 651.1 | 478.5 | 9.4 | -68.3 | 30.5 | 506.9 | -183.7 |
| 8 | 2,526.5 | 1,664.7 | 780.7 | 716.2 | 526.4 | 10.2 | -69.3 | 31.0 | 554.5 | -211.8 |
| 9 | 2,734.1 | 1,830.1 | 826.3 | 779.5 | 572.9 | 11.0 | -68.3 | 31.4 | 598.8 | -237.7 |
| 10 | 2,937.5 | 1,993.4 | 869.3 | 841.8 | 618.7 | 11.8 | -68.0 | 30.9 | 643.9 | -262.9 |
| 11 | 3,136.2 | 2,151.8 | 911.9 | 902.2 | 663.1 | 12.6 | -66.0 | 30.1 | 686.4 | -286.1 |
| 12 | 3,335.1 | 2,309.5 | 954.9 | 962.3 | 707.3 | 13.4 | -65.8 | 30.0 | 729.6 | -308.5 |
| 13 | 3,516.1 | 2,458.6 | 988.7 | 1,018.1 | 748.3 | 14.1 | -63.1 | 27.9 | 769.4 | -329.5 |
| 14 | 3,689.1 | 2,601.9 | 1,019.9 | 1,071.5 | 787.6 | 14.8 | -60.9 | 26.8 | 806.9 | -348.9 |
| 15 | 3,867.3 | 2,742.7 | 1,058.1 | 1,126.8 | 828.2 | 15.5 | -59.1 | 26.8 | 845.0 | -365.7 |
| 16 | 4,048.2 | 2,882.6 | 1,099.6 | 1,182.1 | 868.9 | 16.2 | -58.5 | 26.9 | 884.2 | -381.0 |
| 17 | 4,228.0 | 3,021.0 | 1,141.1 | 1,236.9 | 909.2 | 16.9 | -57.9 | 97.4 | 852.7 | -324.6 |
| 18 | 4,403.9 | 3,156.9 | 1,181.1 | 1,290.8 | 948.8 | 17.6 | -57.0 | 172.9 | 815.2 | -191.0 |
| 19 | 4,581.0 | 3,292.3 | 1,222.5 | 1,344.7 | 988.3 | 18.3 | -56.7 | 254.3 | 772.4 | 24.9 |
| 20 | 4,758.3 | 3,427.0 | 1,264.7 | 1,398.4 | 1,027.8 | 19.0 | -56.3 | 340.9 | 724.1 | 328.6 |

### Valuation bridge

| ID | PV annual owner CF | PV terminal value | Terminal NI / NOPAT | Terminal net investment | Terminal owner CF | R | NOPAT reinvested |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 4,303.3 | 1,729.5 | 975.0 | 288.1 | 686.9 | 11.0% | 29.5% |
| B | 6,251.7 | 2,838.9 | 1,600.4 | 472.8 | 1,127.5 | 11.0% | 29.5% |
| C | 1,425.9 | 1,176.3 | 282.4 | 95.6 | 186.8 | 9.6% | 33.9% |
| D | 3,200.9 | 1,227.3 | 736.9 | 249.5 | 487.4 | 9.6% | 33.9% |
| E | 4,282.1 | 1,729.5 | 975.0 | 288.1 | 686.9 | 11.0% | 29.5% |
| G | 4,504.6 | 1,882.4 | 1,061.2 | 313.5 | 747.7 | 11.0% | 29.5% |

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome that covers it or finding |
|---|---|---|---|
| More customers buy warehouse and transport together, then smaller sites adopt the same platform | Suite adoption remains selective | Rensa selected the combined deployment and Editions offers a smaller-site entry point. [Manhattan Associates, December 14 release and September 22 Editions launch](https://ir.manh.com/node/5816) | B |
| Paid agents spread across existing sites | AI contributes mainly through ordinary product demand | Agent subscriptions are priced in usage tiers and metered in production. [Manhattan Associates, Waypoints Omni 26.2, Agent Observability and Usage Analytics](https://www.manh.com/releases/2026/waypoints-omnichannel-26.2) | F12, G |
| Faster deployments accelerate wins or compress consulting revenue | Service hours keep tracking new awards | Management describes faster fixed-scope conversions and a larger partner channel. [Manhattan Associates, Citi webcast, conversions and channel Q&A](https://ir.manh.com/events/event-details/citi-2026-global-tmt-conference) | B for accelerated rollouts. F8 for a separate consulting decline. |
| The conversion wave runs out before new logos fill the gap | Migrations keep supplying early cloud growth | Maintenance is declining as subscribers migrate. [Manhattan Associates, September 2026 Form 10-Q, MD&A maintenance](https://www.sec.gov/Archives/edgar/data/1056696/000119312526441094/manh-20260930.htm) | A covers the fade. C covers competitive losses. |
| ERP integration and open robotics interfaces make replacement easier | Warehouse workflows retain their switching costs | SAP embeds warehouse functionality and Blue Yonder connects multiple robotics vendors. [SAP Learning, warehouse management](https://learning.sap.com/courses/applying-sap-s-4hana-cloud-public-edition-warehouse-management/contextualizing-warehouse-management-in-s-4hana-cloud-public-edition_bd13ab0e-5798-44e8-b1bd-4cf3c892ed40) · [Blue Yonder, Robotics Hub integration](https://info.blueyonder.com/warehouse-management/how-does-blue-yonder-robotics-hub-integrate-with-wms) | C |
| An outage causes credits, delayed orders and churn | Critical operations remain reliable | A comparable disruption generated customer commitments and costs. [CrowdStrike, July 2024 Form 10-Q, Note 8 and incident MD&A](https://www.sec.gov/Archives/edgar/data/1535527/000153552724000020/crwd-20240731.htm) | D |
| Hosting repricing cuts gross margin despite steady demand | Cloud hosting remains affordable as volume rises | The issuer reports hosting commitments, while custom prices and terms are private. [Manhattan Associates, FY2025 Form 10-K, Aggregate Contractual Obligations](https://www.sec.gov/Archives/edgar/data/1056696/000119312526037138/manh-20251231.htm) · [Google Cloud, platform terms](https://cloud.google.com/terms/) | F8 |
| Weak collections and smaller advance payments force a sale | Customer advances keep funding delivery | Contracted revenue includes future invoices, and collections already drive cash-flow variation. [Manhattan Associates, September 2026 Form 10-Q, Note 3 and Liquidity](https://www.sec.gov/Archives/edgar/data/1056696/000119312526441094/manh-20260930.htm) | A–E and G for the cycle. F for funding failure. |
| A buyer values the installed base or foreign cash becomes distributable | Shareholders earn the standalone operating cash flows with limited excess cash | Descartes has bought adjacent assets, and Manhattan can elect to remit earnings. [Descartes, December 2026 interim financials, 3GTMS acquisition](https://www.sec.gov/Archives/edgar/data/1050140/000092963826004568/exhibit99-1.htm) · [Manhattan Associates, FY2025 Form 10-K, Note 3](https://www.sec.gov/Archives/edgar/data/1056696/000119312526037138/manh-20251231.htm) | F6 for foreign cash. F8 for a bid. |
| Securities litigation produces a cash payment beyond available coverage | Legal expense remains ordinary | Some claims survived dismissal, with unspecified damages. [Manhattan Associates, September 2026 Form 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/1056696/000119312526441094/manh-20260930.htm) | E |

## Findings

Effects use the published scenario-price precision for the valuation bridge, except F2, whose sub-cent effect is shown before rounding.

| ID | Type | Finding and source | Disposition | Signed effect per share on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | Later rows used fiscal-year sales at December 21 dates. Rebuilt the annual cutoff and retied the P2 decline. [Original DCF, Get-Sales](/C:/Users/Dylan/projects/company-reports/MANH/MANH-20261221T202740Z-9cdc/workings/02-model-dcf.ps1) | Confirmed | −$0.1961 |
| F2 | Calculation error | The FY2026 guide margin was unused in the cost forecast. The P1 historical stub now uses the implied Q4 EBIT. [Manhattan Associates, Q3 2026 release, Guidance](https://www.sec.gov/Archives/edgar/data/1056696/000119312526434178/manh-ex99_1.htm) | Confirmed | +$0.0006 |
| F3 | Calculation error | C and D rate sensitivities changed terminal \(R\) while retaining the base rate in linked explicit reinvestment. Both now move together. [Original DCF, projection and DCF functions](/C:/Users/Dylan/projects/company-reports/MANH/MANH-20261221T202740Z-9cdc/workings/02-model-dcf.ps1) | Confirmed | $0.0000 base |
| F4 | Assumption | Historical deferrals support the downturn. B’s faster rebound requires concurrent rollout wins, with insufficient public evidence to revise its timing. [Manhattan Associates, FY2020 Form 10-K, MD&A](https://www.sec.gov/Archives/edgar/data/1056696/000156459021004542/manh-10k_20201231.htm) | Partly confirmed | — |
| F5 | Assumption | Easier integration weakens M1, while the evidence still supports costly site cutovers and an 11% return in protected outcomes. [DHL, Mexican Marvel, implementation](https://www.dhl.com/at-en/microsites/supply-chain/fulfillment-network/knowledge-hub/mexican-marvel-how-an-international-business-got-a-much-needed-health-boost-with-flexible-scalable-fulfillment.html) · [Descartes, FY2026 Form 40-F exhibit](https://www.sec.gov/Archives/edgar/data/1050140/000110465926026450/dsgx-20260131xex99d2.htm) | Rejected | — |
| F6 | Assumption | Repatriation is possible. Permanent reinvestment and unknown local withholding leave the accessible balance uncertain. [Manhattan Associates, FY2025 Form 10-K, Note 3](https://www.sec.gov/Archives/edgar/data/1056696/000119312526037138/manh-20251231.htm) | Rejected | — |
| F7 | Assumption | The issuer confirms front-loaded domestic R&D relief. It provides insufficient detail to independently fix the forecast drawdown of remaining tax assets. [Manhattan Associates, FY2025 Form 10-K, Note 3](https://www.sec.gov/Archives/edgar/data/1056696/000119312526037138/manh-20251231.htm) | Partly confirmed | — |
| F8 | Assumption | An independent consulting collapse, persistent hosting repricing or a strategic bid lacks issuer-specific evidence sufficient for a separate valuation path. [Manhattan Associates, Citi webcast Q&A](https://ir.manh.com/events/event-details/citi-2026-global-tmt-conference) · [Google Cloud, platform terms](https://cloud.google.com/terms/) | Rejected | — |
| F9 | Assumption | The latest official nominal par rate I could verify remained December 18. The filing and release check yielded no later operating event as of the date. [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve) · [Manhattan Associates, SEC Filings](https://ir.manh.com/sec-filings) | Rejected | — |
| F10 | Outside discrepancy | Aries’ secondary analyst summary led to management’s primary FY2027 outlook. It changes A, E and the pre-outage baseline in D. [Aries, Bull Case](https://www.aries.com/us/en/stocks/MANH/analysts) · [Manhattan Associates, Q3 webcast, CFO outlook](https://ir.manh.com/events/event-details/manhattan-associates-q3-2026-earnings-call) | Confirmed | −$1.1881 |
| F11 | Outside discrepancy | The higher published FCFE has a disclosed discount rate and cash-flow schedule, while price targets disclose little of their basis. The issuer’s cash-flow bridge explains much of the comparable gap. [Simply Wall St, DCF Raw Data](https://simplywall.st/stocks/us/software/nasdaq-manh/manhattan-associates/valuation) · [Stock Analysis, Analyst Targets](https://stockanalysis.com/stocks/manh/forecast/) | Rejected | — |
| F12 | Outside discrepancy | Artisan’s early monetization thesis has primary corroboration in paid, metered subscriptions for the installed base. The issuer gives no cohort-wide uptake or realized price. [Artisan, Portfolio Activity](https://www.artisanpartners.com/content/dam/documents/quarterly-commentary/vr/2026/3q/ARTSX-APDSX-APHSX-QCommentary-3Q26-vR.pdf#page=3) · [Manhattan Associates, Waypoints Omni 26.2](https://www.manh.com/releases/2026/waypoints-omnichannel-26.2) | Confirmed | +$0.3020 |
| F13 | Outside discrepancy | MCH publishes its terminal methods and Trading Advisor supplies a bear range with limited inputs. Their supported operating risks already appear in the recession and displacement paths. [MCH, Model Appendix](https://www.mchanalysis.com/research/manh-research-2026.html) · [Trading Advisor, valuation section](https://tradingadvisorstorage.blob.core.windows.net/pdfs/manh_2025_04_report_v2.1.pdf#page=12) | Rejected | — |

## Workings

| Outcome | Modeled value | Independently recomputed before corrections |
|---|---:|---:|
| A | $105.64 | $105.64 |
| B | $155.88 | $155.88 |
| C | $44.86 | $44.86 |
| D | $77.39 | $77.39 |
| E | $105.28 | $105.28 |
| F | $0.00 | $0.00 |
| G | — | $109.41, new outcome |

## Consensus

The December 18 consensus fiscal-year sales inputs are $1,178 million, $1,274 million and $1,391 million for FY2026–28. Earnings are $215.0 million, $249.1 million and $282.2 million. I moved 10/92 of estimated Q4 across each boundary, using the FY2026 implied Q4 share of sales and of full-year net income. Future Q4 consensus earnings were unavailable for this calculation. EPS equals rebased income divided by 58.586893 million shares. The weighted model is conditional on the 0.99 going-concern probability because the recovery case has no interim operating forecast. The P2 sales and earnings gaps largely reflect the project recession built into every going concern. The comparison is diagnostic. [Simply Wall St, S&P Global estimates, Earnings and Revenue Growth Forecasts](https://simplywall.st/stocks/us/software/nasdaq-manh/manhattan-associates/future) · [Manhattan Associates, September 2026 Form 10-Q, consolidated income statement](https://www.sec.gov/Archives/edgar/data/1056696/000119312526441094/manh-20260930.htm)

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | Consensus, GAAP basis | 1,271.4 | 248.2 | $4.24 |
| P1 | Weighted going concerns | 1,273.2 | 242.0 | $4.13 |
| P1 | A, Cloud Conversion | 1,278.6 | 240.6 | $4.11 |
| P2 | Consensus, GAAP basis | 1,387.9 | 281.3 | $4.80 |
| P2 | Weighted going concerns | 1,208.3 | 234.7 | $4.01 |
| P2 | A, Cloud Conversion | 1,213.4 | 232.9 | $3.97 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | $122.72 | $89.12 | $103.37 | $103.37 (P20) |
| B | $186.73 | $132.72 | $155.56 | $155.56 (P20) |
| C | $50.14 | $40.49 | $44.81 | $47.23 (P3) |
| D | $87.90 | $66.55 | $75.98 | $75.98 (P20) |
| E | $122.34 | $88.77 | $103.00 | $103.00 (P20) |
| F | $0.00 | $0.00 | $0.00 | — |
| G | $130.30 | $94.06 | $109.41 | $109.41 (P20) |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.50 → 0.50 | $105.64 → $105.45 |
| F1 | B | 0.25 → 0.25 | $155.88 → $155.56 |
| F1 | C | 0.15 → 0.15 | $44.86 → $44.81 |
| F1 | D | 0.05 → 0.05 | $77.39 → $77.27 |
| F1 | E | 0.04 → 0.04 | $105.28 → $105.09 |
| F2 | A | 0.50 → 0.50 | $105.45363 → $105.45411 |
| F2 | B | 0.25 → 0.25 | $155.55730 → $155.55779 |
| F2 | C | 0.15 → 0.15 | $44.80683 → $44.80842 |
| F2 | D | 0.05 → 0.05 | $77.26976 → $77.27025 |
| F2 | E | 0.04 → 0.04 | $105.09058 → $105.09107 |
| F10 | A | 0.50 → 0.50 | $105.45 → $103.37 |
| F10 | D | 0.05 → 0.05 | $77.27 → $75.98 |
| F10 | E | 0.04 → 0.04 | $105.09 → $103.00 |
| F12 | A | 0.50 → 0.45 | $103.37 → $103.37 |
| F12 | G | 0.00 → 0.05 | — → $109.41 |

**Weighted fair value is $105.52 per share.** Probabilities sum to 1.00. Multiplying the published per-share values by their probabilities gives $105.5175 before rounding, and the JSON reproduces the same calculation. [PowerShell publishing and reconciliation script](/C:/Users/Dylan/projects/company-reports/MANH/MANH-20261221T202740Z-9cdc/workings/03-refute-publish.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Cloud Conversion | 0.45 | $103.37 |
| B | Suite Standardization | 0.25 | $155.56 |
| C | Switching Costs Erode | 0.15 | $44.81 |
| D | Reliability Shock | 0.05 | $75.98 |
| E | Litigation Cash Loss | 0.04 | $103.00 |
| F | Funding Failure | 0.01 | $0.00 |
| G | Agent Subscription Scale | 0.05 | $109.41 |

```json
[
  {"name": "Cloud Conversion", "probability": 0.45, "fair_value": 103.37},
  {"name": "Suite Standardization", "probability": 0.25, "fair_value": 155.56},
  {"name": "Switching Costs Erode", "probability": 0.15, "fair_value": 44.81},
  {"name": "Reliability Shock", "probability": 0.05, "fair_value": 75.98},
  {"name": "Litigation Cash Loss", "probability": 0.04, "fair_value": 103.00},
  {"name": "Funding Failure", "probability": 0.01, "fair_value": 0.00},
  {"name": "Agent Subscription Scale", "probability": 0.05, "fair_value": 109.41}
]
```