# Alibaba Group Holding Limited | Refutation | December 21, 2026

**Revised fair value is $141.32 per NYSE ADS**, down from $144.93. Three corrections account for the change. I removed restricted merchant funds from both sides of working capital, reconciled terminal interest with the borrowing policy, and reserved for the accrued AliExpress fine. The seven outcome probabilities still sum to 1.00.

Figures are in U.S. dollars and billions except per-ADS values and percentages. The model uses 2.504100 billion diluted ADSs and eight ordinary shares per ADS. The ECB’s December 21 rates imply RMB 6.704212 per U.S. dollar. The discount rate is \(0.0498+0.0462=0.0960\). The official 10-year series, updated at 3:17 p.m. Central on December 21, still ended at December 18. December 21 market quotes provided an indication, while the Treasury table did not provide a verifiable newer observation. Source retrieval throughout this report was December 21, 2026. [Alibaba FY2026 Form 20-F, cover and Item 12.D](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm) · [ECB, December 21 reference rates, USD and CNY rows](https://www.ecb.europa.eu/stats/policy_and_exchange_rates/euro_reference_exchange_rates/html/index.en.html) · [U.S. Treasury, December daily par curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612) · [Federal Reserve Board H.15 via FRED, latest observation and release time](https://fred.stlouisfed.org/series/DGS10/data) · [Damodaran, December 1 adjusted-payout implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## Challenge and corrections

**F1. Merchant protection funds.** The annual filing identifies RMB 35.965 billion of restricted merchant funds in March and explicitly pairs them with a payable. The September half-year cash-flow bridge shows a RMB 0.346 billion increase, implying a September balance of RMB 36.311 billion, or **$5.42 billion**. The prior model removed the asset and retained the liability as a source of financing. I removed the matched liability and projected its exclusion at 12.10% of marketplace revenue, the ratio implied by annualizing September customer-management revenue. That forecast ratio is a judgment. The separate residual restricted-cash balance remains excluded from excess assets. Together with F3, the correction raises invested capital to **$85.23 billion**, reduces \(L\) from **49.7695% to 46.2420%**, and raises opening operating working capital to **−$18.82 billion**. [Alibaba FY2026 Form 20-F, Notes 10 and 19](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm) · [Alibaba FY2027 interim report, p. 18 FCF reconciliation and F-4 balance sheet](https://data.alibabagroup.com/ir_filings/HKEX/09988/en/202612012026120103239/2026120103239.pdf)

**F2. Terminal financing.** Let \(B_1\) be first terminal-year borrowing, \(D_n\) the last explicit closing debt, and \(g=3\%\). Growing \(B_1\) at \(g\) implies a normalized opening debt stock \(D_*=B_1/g\). The difference \(D_*-D_n\) stays constant as debt rolls forward. The prior Gordon calculation implicitly grew the interest benefit of that difference at \(g\). I used the Gordon formula on normalized cash flow and valued the constant after-tax interest difference at \(r\). The first terminal cash flow still charges interest on actual opening debt. The same treatment applies to all four sensitivities, including zero new borrowing. A 600-year debt and cash-flow roll-forward reproduced each corrected terminal value. [PowerShell correction and reconciliation](<C:/Users/Dylan/projects/company-reports/BABA/BABA-20261221T202740Z-4518/workings/03-refute-corrections.ps1>)

**F3. AliExpress fine.** As of September 30, Alibaba had accrued the **€550 million** fine, with **RMB 4.186 billion** recorded. I removed that accrual from recurring operating payables and allowed **$0.588885 billion** once in the valuation-date cash bridge at the ECB rate. Payment timing through December 21 was unverified, so the bridge treats the amount as a cash reserve. The full reserve also applies to A6 because the fine precedes its rights reset. The Commission’s December 16 update gives AliExpress until September 4, 2027 to implement corrective measures. It supplies no incremental operating-cost estimate. The separate July U.S. settlement already appeared in research. DOJ’s year-end fund audit supports carrying no second post-September charge for it. [Alibaba FY2027 interim report, Note 15(h)](https://data.alibabagroup.com/ir_filings/HKEX/09988/en/202612012026120103239/2026120103239.pdf) · [European Commission, July DSA decision and December action plan](https://digital-strategy.ec.europa.eu/en/news/aliexpress-outlines-corrective-measures-terminate-breaches-digital-services-act) · [U.S. DOJ OIG, FY2026 forfeiture-fund audit, p. 13](https://oig.justice.gov/sites/default/files/reports/27-009_non508.pdf#page=18)

### Independent operating rebuild

I rebuilt the eight revenue lines from September sales, fiscal-quarter seasonality, marketplace monetization, fulfillment volume, cloud usage and realized rates. I modeled cash costs, product development, SBC, depreciation by asset vintage, working capital, taxes and interest separately. The rebuild used the run’s common share count, discount rate and scenario definitions. Its revenue, cost and capital inputs did not come from the earlier schedules. I froze the results before reading outside valuations. [Independent PowerShell rebuild](<C:/Users/Dylan/projects/company-reports/BABA/BABA-20261221T202740Z-4518/workings/03-refute-rebuild.ps1>)

| ID | P5 revenue, prior / rebuild / research | P10 revenue, prior / rebuild / research | Rebuilt final operating margin |
|---|---:|---:|---:|
| A1, A6 | 260.44 / 252.00 / 225 | 358.72 / 338.00 / 320 | 18.77% |
| A2 | 322.82 / 303.00 / 285 | 490.55 / 455.00 / 455 | 20.67% |
| A3 | 226.30 / 216.00 / 191 | 276.36 / 262.00 / 246 | 15.44% |
| A4 | 217.87 / 214.00 / 190 | 275.36 / 265.00 / 249 | 11.09% |
| A5 | 240.91 / 234.00 / 204 | 306.51 / 294.00 / 273 | 16.02% |

The largest original revenue difference from research was **18.48%**, in A3 P5. The filed cloud mix and gross quick-commerce sales support a larger starting base. The evidence does not establish a better long-run take rate or paid compute volume. A4 had the largest value disagreement. The rebuild lets sales and fulfillment costs fall faster when shoppers migrate. The earlier model retains more of those costs and reaches an 8.4% margin. Alibaba reports commerce as a combined segment, so the evidence cannot settle how much marketplace cost would come out during a sustained loss of merchant demand. [Alibaba September 2026 results, segment table and commerce review](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm) · [PDD September 2026 results, online marketing services and transaction services](https://investor.pddholdings.com/news-releases/news-release-details/pdd-holdings-announces-third-quarter-2026-unaudited-financial)

The independent P1 forecast was **$188.05 billion of revenue, $18.55 billion of EBIT and $38.70 billion of capex**. Its December 2026 quarterly revenue estimate was RMB 309.46 billion, versus RMB 312.20 billion in the prior model and RMB 271.519 billion reported for September. The prior December quarter had RMB 284.843 billion of revenue. September’s 10.7% operating margin compares with 9.9% in the rebuild and 5.4% in the adopted P1. The main uncertainty is how quickly higher cloud revenue and better delivery economics offset new depreciation and application spending. Management’s FY28 cloud growth range of 30%–45%, expectation of faster growth in calendar 2028, and cash-flow improvement target for the second half of 2028 support a possible faster recovery. The call gives neither a quarterly group profit forecast nor a firm timetable for deployed capacity. P2 in this model ends in December 2028 and includes the heavier first-half investment period. [Alibaba September results, consolidated income statement and capex](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm) · [Alibaba December 2025 results, quarterly summary](https://www.sec.gov/Archives/edgar/data/1577552/000110465926032060/tm269353d1_ex99-1.htm) · [Alibaba November 19 call, pp. 8–10](https://data.alibabagroup.com/ecms-files/1508695866/87d58f6a-5e0e-4114-a706-92716642156a/EN%20Sep%202026%20Q%20-%20Alibaba%20Earnings%20Call.pdf)

### Outcomes, moats and legal exposure

A1 and A2 depend on different purchase decisions. A1 earns from a mix of public and private deployments. A2 depends on customers moving production workflows and paying for managed services that replace systems they operate themselves. A3 loses deliverable compute, A5 loses workloads and realized price despite having compute, and A4 loses merchant access to shopping intent. A6 restricts the offshore claim, while A7 requires failed refinancing after spending cuts and asset-sale attempts. December BIS guidance supplied a decision date of **February 17, 2027** for specified remote-access authorizations. It strengthens the case for monitoring A3. Its published scope leaves room for domestic substitution and for unaffected workloads, so it does not establish a higher probability of a sustained bottleneck. The modeled downturn remains in each going concern. The original FY21–FY22 operating-margin fall remains the stress reference. [BIS, December 1 Remote Access FAQ, Q1](https://www.bis.gov/media/documents/faq-12.1.2026.pdf) · [Alibaba FY2023 Form 20-F, Item 5 operating review](https://www.sec.gov/Archives/edgar/data/1577552/000095017023033752/baba-20230331.htm)

Both moats remain **outcome-dependent**. Alibaba’s own cross-cloud migration case shows that moving a private database creates security and connection costs, and that tooling can remove some of those costs. That supports captivity for some integrated stateful workloads and supports the A5 failure mechanism for portable ones. Marketplace merchant access has value where shoppers continue to discover and buy through Taobao and Tmall. September customer-management revenue fell 5% as reported and rose 1% on management’s like-for-like basis excluding one program’s contra-revenue effect. PDD’s competing merchant services and SAMR’s restrictions on foreclosure limit what Alibaba can capture. Neither cohort renewal rates nor realized merchant take rates are disclosed. [Alibaba Cloud, Database Gateway customer case, challenges and results](https://www.alibabacloud.com/help/en/dms/customer-case) · [Alibaba November call, p. 7](https://data.alibabagroup.com/ecms-files/1508695866/87d58f6a-5e0e-4114-a706-92716642156a/EN%20Sep%202026%20Q%20-%20Alibaba%20Earnings%20Call.pdf) · [SAMR, December 18 Meituan decision, §§IV and VI](https://www.samr.gov.cn/fldys/tzgg/ftj/art/2026/art_fa9234cc5526497cb8bb079dee014107.html)

Correcting the escrow treatment reduces Alibaba’s derived FY24–FY26 historical operating ROIC to **22.46%, 27.40% and 8.46%**. I retained \(R\) of 12%, 14%, 11%, 10.5%, 11% and 9.60% for A1–A6, respectively. A1 and A2 rely on both barriers. A3 and A5 rely mainly on merchant distribution, and A4’s small premium rests on the surviving installed-cloud barrier. A6 earns \(r\) on new capital attributable to the residual offshore claim. Amazon’s 16.7% after-tax AWS proxy is an average based on gross segment assets, so it provides a reference range for judgment about incremental returns. The Alibaba record supports periods both above and below \(r\). [Alibaba FY2024 Form 20-F, Notes 10 and 19](https://www.sec.gov/Archives/edgar/data/1577552/000095017024063767/baba-20240331.htm) · [Alibaba FY2026 Form 20-F, consolidated statements and Notes 7, 10 and 19](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm) · [Amazon FY2025 Form 10-K, segment operating income and assets](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm)

Two legal developments change the risk inventory. Alibaba remains named on the U.S. Section 1260H list. The October 26 injunction concerns a specified lobbying-related contracting restriction. The securities complaint in *Bihan* alleges disclosures about compute access were inadequate. The December 11 related-case order addresses consolidation, and neither document establishes a loss amount or a wider sanction against Alibaba. In the December 16 frontier-AI suit, the states seek compliance measures from Alibaba in the main complaint. Their expedited motion names five U.S. defendants and the announced relief exempts ordinary commercial AI. An enforceable order affecting Alibaba’s frontier releases would bear most heavily on A2. At the cutoff, the record established neither an Alibaba-specific order nor the amount of affected paid usage. I found no further material Alibaba filing or operative order after the valuation cutoff through this review. [Federal Register, June 10 designation list](https://www.govinfo.gov/content/pkg/FR-2026-06-10/html/2026-11571.htm) · [N.D. California, *Alibaba v. Department of Defense*, Doc. 51, §VII](https://www.govinfo.gov/content/pkg/USCOURTS-cand-5_26-cv-06227/pdf/USCOURTS-cand-5_26-cv-06227-0.pdf#page=25) · [S.D.N.Y., *Bihan*, Doc. 1](https://ksfcounsel.com/wp-content/uploads/2026/11/Alibaba-Group-Holding-Complaint-11.2026-rd.pdf) · [S.D.N.Y., *Wistisen*, Doc. 33](https://cases.justia.com/federal/district-courts/new-york/nysdce/1%3A2026cv06654/669841/33/0.pdf#page=1) · [New Mexico DOJ, December 16 release and motion scope](https://nmdoj.gov/press-release/attorney-general-raul-torrez-leads-bipartisan-lawsuit-against-major-ai-companies-seeking-independent-safety-oversight-and-safer-development-practices/) · [Alibaba SEC filing index](https://home.alibabagroup.com/en-US/ir-filings-sec)

### Outside views

- **Bull case.** Mingyang’s March 19 research puts its bullish 12-month multiple case at **$268 per ADS**, or **$256.86** using this run’s share count and the same implied equity value. Its separate 10-year unlevered DCF uses 11.5% WACC and 3.5% terminal growth. The bull case assumes 32% FY27 EBITDA margin and a 14× exit multiple. Alibaba’s September cloud results support demand growth. The later placement, export constraints and continued capex weaken the case for that combination of near-term margins and cash conversion. The managed-workflow mechanism already has its own branch in A2. [Mingyang, *Alibaba Group Equity Research*, pp. 6–7, DCF and scenario table](https://mingyang.fund/pitches/BABA_Equity_Research_March2026.pdf#page=7) · [Alibaba September results, adjusted EBITDA and FCF reconciliations](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm)
- **Bear case.** Investomine’s September 27 six-year DCF assumes RMB −80, −50, 20, 60, 90 and 110 billion of FCF, 13% discounting, 2% terminal growth, RMB 278 billion of pro forma net cash and 2.4 billion ADS equivalents. The published cash path reproduces **$50.36** using the run’s FX. It yields **$48.27** with this run’s share count and **$71.02** when also using this run’s discount rate and retaining the author’s 2% growth rate. The author gives a company FCF series and a net-cash bridge. This run uses owner cash flow after SBC and debt flows. Alibaba’s latest quarter confirms the spending risk: reported FCF was negative **RMB 34.47 billion**. The outside case combines weak commerce, slower cloud and persistent application losses. The primary evidence supports each risk, with less evidence that they share one cause. [Investomine, *The Cloud Is Accelerating. The Cash Flow Is Disappearing*, DCF section](https://investomine.substack.com/p/in-depth-analysis-the-cloud-is-accelerating) · [Alibaba September results, FCF reconciliation](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm)
- **Dilution and funding.** Michael Burry’s August post treats the placement as evidence that future equity issuance could consume returns. It gives no underwriting horizon, discount rate or diluted earnings path. The August filing confirms 710 million newly issued ordinary shares, already in the model’s share and cash bridges. Oracle’s December results establish that customer-supplied equipment, advance payments and vendor financing can materially reduce upfront cloud spending when contracts exist. I found no comparable quantified Alibaba commitments. The gross if-converted ADS convention also excludes the potential cash value of Alibaba’s capped calls. The filing identifies the contracts and a cash-settlement election, but supplies no realizable value at the cutoff. [Burry, August post, archived original](https://zamantika.com/michaeljburry/status/2091519948476830137) · [Alibaba, August 26 placement completion](https://data.alibabagroup.com/ecms-files/1532295521/ce161b89-a1b9-40d9-8cdf-3f180ba45df0/Alibaba%20Group%20Announced%20Completion%20of%20HK%2480%20Billion%20Placing%20of%20New%20Shares%20in%20Hong%20Kong.pdf) · [Oracle FY27 Q2, Capital Investment Program](https://investor.oracle.com/investor-news/news-details/2026/Oracle-announces-Strong-Q2-Results-beating-revenue-guidance-by-nearly-1-billion/default.aspx) · [Alibaba FY2027 interim report, Notes 5 and 12](https://data.alibabagroup.com/ir_filings/HKEX/09988/en/202612012026120103239/2026120103239.pdf)

### Corrected schedules

Annual owner cash flows are in P1-to-final-period order. A6 includes the reduction to 30% of underlying owner cash flows beginning in P3. The full schedule reconciles all 90 explicit operating balance sheets and records each year’s interest, capital investment, working capital and debt. [Corrected annual schedules](<C:/Users/Dylan/projects/company-reports/BABA/BABA-20261221T202740Z-4518/workings/03-refute-corrected-schedule.md>)

| ID | Annual owner cash flow |
|---|---|
| A1 | −5.80, −5.97, −9.93, 3.09, 17.58, 20.82, 24.65, 29.41, 34.22, 39.35, 42.36, 44.70, 47.00, 49.22, 51.39, 53.77, 55.89, 55.97, 55.30, 53.75 |
| A2 | −5.73, −11.89, −17.50, −1.47, 19.98, 24.10, 30.13, 37.81, 46.29, 55.78, 61.15, 65.69, 70.11, 74.31, 78.33, 82.47, 86.21, 88.87, 90.25, 90.88 |
| A3 | −6.01, −1.90, −8.32, 2.35, 11.95, 14.32, 16.94, 18.89, 20.34, 20.86 |
| A4 | −5.95, −9.08, −17.59, −8.84, 2.04, 2.40, 3.97, 7.20, 9.89, 11.50 |
| A5 | −5.88, −2.98, −8.15, 3.75, 15.34, 18.04, 20.71, 22.85, 24.09, 24.16 |
| A6 | −5.80, −5.97, −2.98, 0.93, 5.27, 6.25, 7.40, 8.82, 10.27, 11.81, 12.71, 13.41, 14.10, 14.77, 15.42, 16.13, 16.77, 16.54, 16.04, 15.17 |

| ID | Final debt | Terminal borrowing | First terminal NI | First terminal owner CF | Normalized debt | Gordon value at horizon | Legacy interest PV at horizon | Terminal PV today | Explicit PV | Excess assets |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A1 | 116.73 | 8.20 | 64.74 | 55.21 | 273.38 | 760.91 | 51.96 | 129.96 | 189.74 | 91.42 |
| A2 | 226.77 | 11.74 | 107.09 | 93.45 | 391.27 | 1,336.48 | 54.57 | 222.40 | 264.16 | 91.42 |
| A3 | 54.78 | 3.60 | 25.60 | 21.42 | 120.00 | 289.48 | 24.09 | 125.38 | 39.32 | 91.42 |
| A4 | 76.66 | 2.36 | 14.59 | 11.85 | 78.76 | 178.40 | 0.76 | 71.64 | −15.33 | 91.42 |
| A5 | 59.89 | 4.14 | 29.62 | 24.81 | 137.91 | 335.70 | 27.64 | 145.28 | 50.77 | 91.42 |
| A6 | 120.41 | 10.10 | 63.62 | 15.56 | 336.72 | 204.50 | 21.53 | 36.14 | 49.44 | 41.42 |

A7’s corrected P4 gross recovery is **$78.10 billion** against **$92.00 billion** of claims. Its unfloored present value moves from −$3.81 to **−$3.85 per ADS**, leaving zero for common. The independent waterfall also floored at zero, from an unfloored −$3.15 per ADS.

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome or finding |
|---|---|---|---|
| Cheaper inference moves enterprise workflows from private systems to paid managed services. | Alibaba captures mainly infrastructure spending. | Recurring external cloud demand and local chip ramp. [Alibaba November call, pp. 7–9](https://data.alibabagroup.com/ecms-files/1508695866/87d58f6a-5e0e-4114-a706-92716642156a/EN%20Sep%202026%20Q%20-%20Alibaba%20Earnings%20Call.pdf) | A2. |
| T-Head becomes a large merchant silicon supplier. | Chip economics accrue primarily through Alibaba Cloud. | Confidential listing application and retained control. [Alibaba T-Head proposal, pp. 1–3](https://www.hkexnews.hk/listedco/listconews/sehk/2026/1110/2026111001061.pdf) | F7. Independent chip profit remains unverified. |
| Delivery competitors reduce subsidies and dense routes turn profitable sooner. | Fulfillment losses take years to subside. | Meituan core local commerce moved from a RMB 14.1 billion operating loss to RMB 5.7 billion profit a year later. [Meituan September 2026 results, Core Local Commerce](https://www.hkexnews.hk/listedco/listconews/sehk/2026/1127/2026112700341.pdf#page=4) | A1 and A2 cover loss reduction. F6 addresses a faster sector-wide improvement. |
| Ant pays substantially more cash to Alibaba. | The portfolio must be realized at a significant discount. | Alibaba received a RMB 3.286 billion Ant dividend in the September half. [Alibaba FY2027 interim, Significant Investments](https://data.alibabagroup.com/ir_filings/HKEX/09988/en/202612012026120103239/2026120103239.pdf) | F7. No verified larger distribution or exit. |
| Software routes inference to cheaper private or rival compute. | Integrated workloads protect realized cloud prices. | Eligible batch model calls cost half the real-time token price. Migration can be done with Alibaba’s own tools. [Alibaba Cloud, Model Studio pricing](https://www.alibabacloud.com/help/en/model-studio/model-pricing) · [Database Gateway case, results](https://www.alibabacloud.com/help/en/dms/customer-case) | A5. |
| Export enforcement strands capacity, then pushes financing past what creditors will roll. | Overseas rented capacity bridges local supply and maturities remain financeable. | Specified remote-access restrictions and disclosed debt puts. [BIS December 1 FAQ, Q1](https://www.bis.gov/media/documents/faq-12.1.2026.pdf) · [Alibaba FY2027 interim, Notes 11–13](https://data.alibabagroup.com/ir_filings/HKEX/09988/en/202612012026120103239/2026120103239.pdf) | A3 for the compute shortage. A7 if refinancing fails after remediation. |
| Shopping discovery leaves Taobao and merchants follow. | Alibaba can still charge for access to purchase intent. | Rival merchant-service growth and Alibaba’s reported monetization pressure. [PDD September results, revenue highlights](https://investor.pddholdings.com/news-releases/news-release-details/pdd-holdings-announces-third-quarter-2026-unaudited-financial) · [Alibaba November call, p. 7](https://data.alibabagroup.com/ecms-files/1508695866/87d58f6a-5e0e-4114-a706-92716642156a/EN%20Sep%202026%20Q%20-%20Alibaba%20Earnings%20Call.pdf) | A4. |
| Weak demand and prolonged subsidies keep adding cash losses until marginal coverage is cut. | Gross delivery sales generate acceptable returns. | November general retail sales grew 0.5% year over year, while Jan–Nov online goods grew 2.5%. [China NBS, January–November retail release, summary and table](https://www.stats.gov.cn/english/PressRelease/202612/t20261217_1966110.html) | F6. Conditions cash costs and the pace of retrenchment. |
| Regulatory action blocks cash transfers or limits the listed company’s rights. | ADS owners retain access to domestic business cash. | Restricted net assets and parent-level transfer disclosures. [Alibaba FY2026 Form 20-F, Item 3.D and Schedule I](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm) | A6. F8 addresses separate U.S. contracting restrictions. |
| Legal approval delays frontier releases even with chips available. | Paid managed products can launch as soon as compute and customer demand align. | Requested independent safety certification in the December complaint. [D.R.I., filed complaint, §VII](https://nmdoj.gov/wp-content/uploads/1-Filed-Complaint-12.16.2026-1.pdf#page=106) | F10. The expedited motion leaves Alibaba outside its scope. |
| Reported earnings recover while financing and replacement cash costs stay high. | Cash realization follows earnings. | Capex, restricted advances, convertible hedges and accrued claims. [Alibaba FY2027 interim, FCF reconciliation and Notes 5, 12 and 15](https://data.alibabagroup.com/ir_filings/HKEX/09988/en/202612012026120103239/2026120103239.pdf) | F1–F3, F9, F12 and F13. |

## Findings

| ID | Type | Finding and source | Disposition | Signed effect per ADS on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | Applicant funds and their matching payable were treated asymmetrically. Alibaba FY26 Form 20-F, Notes 10 and 19, and interim cash-flow bridge. | Confirmed | −1.9442 |
| F2 | Calculation error | The terminal Gordon calculation grew interest at a rate inconsistent with the modeled debt stock. Opening and closing debt reconciliation. | Confirmed | −1.3523 |
| F3 | Calculation error | The AliExpress DSA accrual was included in recurring payables without a discrete cash reserve. Alibaba interim Note 15(h). | Confirmed | −0.3070 |
| F4 | Assumption | December 21 market quotes did not establish a new official Treasury par input. Federal Reserve H.15 release timestamp. | Rejected | — |
| F5 | Assumption | The rebuild supports a faster margin recovery in parts of the range and all P5/P10 sizes pass the required test. September segment release and November guidance. | Partly confirmed | — |
| F6 | Assumption | The evidence supports narrow stateful and marketplace barriers and improving delivery economics. It does not establish a market-wide subsidy truce or a complete loss of switching friction. SAMR, Meituan and Alibaba product documents. | Rejected | — |
| F7 | Assumption | Merchant-chip sales, portfolio realizations and customer-funded compute have plausible mechanisms and insufficient Alibaba cash-flow evidence for separate outcomes. T-Head filing, Alibaba interim report and Oracle FY27 Q2. | Partly confirmed | — |
| F8 | Assumption | The legal inventory omitted the 1260H designation, limited lobbying relief and the subsequent securities complaint. Federal Register and court documents. | Confirmed, disclosure only | — |
| F9 | Assumption | Capped calls can offset gross convertible dilution. Realizable proceeds are unverified. Alibaba interim Notes 5 and 12. | Partly confirmed | — |
| F10 | Assumption | The December state AI suit introduces a frontier release risk. The expedited motion applies to five U.S. defendants. Filed complaint and New Mexico DOJ’s description of the motion. | Confirmed, disclosure only | — |
| F11 | Outside discrepancy | Mingyang’s bull case combines a high near-term margin with a higher exit multiple. The original report discloses its inputs and predates material financing and export news. | Rejected | — |
| F12 | Outside discrepancy | Investomine’s low DCF reproduces and its cash-burn thesis checks out. Its six-year horizon, discount rate and combined causal assumptions explain much of the gap. Original dated DCF, auditable arithmetic. | Partly confirmed | — |
| F13 | Outside discrepancy | Burry’s placement warning identifies a real funding risk. The archived primary post supplies no priced forecast of repeat dilution. Alibaba’s placement filing verifies the completed issue. | Partly confirmed | — |
| F14 | Assumption | Corrected historical ROIC is lower. The surviving barriers and historical return range still support the scenario-dependent premiums as judgments. Alibaba 20-Fs and Amazon FY2025 10-K. | Partly confirmed | — |

## Workings

| Outcome | Prior modeled value | Independently recomputed value |
|---|---:|---:|
| A1 Hybrid Cloud Adoption | $168.18 | $167.73 |
| A2 Managed Agent Adoption | $236.25 | $231.32 |
| A3 Compute Supply Bottleneck | $105.59 | $114.22 |
| A4 Shopping Channel Migration | $59.97 | $77.44 |
| A5 Portable Cloud Workloads | $118.68 | $125.01 |
| A6 Offshore Rights Reset | $52.82 | $54.15 |
| A7 Funding Restructuring | $0.00 | $0.00 |

## Consensus

P1 ends December 21, 2027 and P2 ends December 21, 2028. I used MarketScreener’s published quarterly estimates, allocating December quarters by 10/92 or 82/92 at the cutoff. The missing December 2028 revenue estimate comes from the FY29 annual residual after the first two forecast quarters, allocated by prior-year seasonality. FY29 quarterly net income uses the published annual estimate and FY28 quarterly proportions. EPS divides the rebased net-income series by this run’s ADS count. The weighted diagnostic represents A7’s pre-distress P1–P2 operations with A3’s near-term figures because A7 has a recovery schedule only. The earnings gap is substantially larger than the revenue gap. The model gives more weight to near-term depreciation and application spending, and removes investment gains and affiliate earnings from operating income. The vendor does not disclose the contributing analysts’ normalization choices, so the gap cannot be fully allocated. [MarketScreener, BABA projected annual and quarterly income statements, net sales and net income rows](https://www.marketscreener.com/quote/stock/ALIBABA-GROUP-HOLDING-LIM-17916677/finances/) · [Alibaba September results, interest and investment income and share of equity-method results](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm)

| Period | Series | Revenue | Net income to common | EPS per ADS |
|---|---|---:|---:|---:|
| P1 | MarketScreener consensus rebased | 177.91 | 16.43 | 6.56 |
| P1 | Probability-weighted model | 191.90 | 5.94 | 2.37 |
| P1 | A1 Hybrid Cloud Adoption | 191.90 | 5.99 | 2.39 |
| P2 | MarketScreener consensus rebased | 202.85 | 23.70 | 9.47 |
| P2 | Probability-weighted model | 207.17 | 5.49 | 2.19 |
| P2 | A1 Hybrid Cloud Adoption | 206.91 | 5.98 | 2.39 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |
|---|---:|---:|---:|---:|
| A1 | $195.11 | $141.57 | $147.83 | $169.93 |
| A2 | $281.63 | $194.10 | $199.22 | $239.62 |
| A3 | $118.01 | $90.77 | $92.49 | $102.28 |
| A4 | $67.55 | $52.89 | $47.25 | $58.99 |
| A5 | $133.13 | $101.38 | $103.04 | $114.80 |
| A6 | $58.70 | $44.61 | $40.50 | $52.74 |
| A7 | $0.00 | $0.00 | $0.00 | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | A1 | 0.35 → 0.35 | $168.18 → $165.97 |
| F1 | A2 | 0.20 → 0.20 | $236.25 → $232.80 |
| F1 | A3 | 0.15 → 0.15 | $105.59 → $104.34 |
| F1 | A4 | 0.15 → 0.15 | $59.97 → $59.35 |
| F1 | A5 | 0.10 → 0.10 | $118.68 → $117.15 |
| F1 | A6 | 0.04 → 0.04 | $52.82 → $51.64 |
| F2 | A1 | 0.35 → 0.35 | $165.97 → $164.45 |
| F2 | A2 | 0.20 → 0.20 | $232.80 → $231.21 |
| F2 | A3 | 0.15 → 0.15 | $104.34 → $102.57 |
| F2 | A4 | 0.15 → 0.15 | $59.35 → $59.29 |
| F2 | A5 | 0.10 → 0.10 | $117.15 → $115.12 |
| F2 | A6 | 0.04 → 0.04 | $51.64 → $51.02 |
| F3 | A1 | 0.35 → 0.35 | $164.45 → $164.18 |
| F3 | A2 | 0.20 → 0.20 | $231.21 → $230.81 |
| F3 | A3 | 0.15 → 0.15 | $102.57 → $102.28 |
| F3 | A4 | 0.15 → 0.15 | $59.29 → $58.99 |
| F3 | A5 | 0.10 → 0.10 | $115.12 → $114.80 |
| F3 | A6 | 0.04 → 0.04 | $51.02 → $50.72 |

## Outcome table

| ID | Name | Probability | Fair value per ADS |
|---|---|---:|---:|
| A1 | Hybrid Cloud Adoption | 0.35 | $164.18 |
| A2 | Managed Agent Adoption | 0.20 | $230.81 |
| A3 | Compute Supply Bottleneck | 0.15 | $102.28 |
| A4 | Shopping Channel Migration | 0.15 | $58.99 |
| A5 | Portable Cloud Workloads | 0.10 | $114.80 |
| A6 | Offshore Rights Reset | 0.04 | $50.72 |
| A7 | Funding Restructuring | 0.01 | $0.00 |

**Weighted fair value is $141.32 per ADS.** The printed values sum to $141.3243 when weighted, and the full-precision model rounds to the same cent.

```json
[
  {"name": "Hybrid Cloud Adoption", "probability": 0.35, "fair_value": 164.18},
  {"name": "Managed Agent Adoption", "probability": 0.20, "fair_value": 230.81},
  {"name": "Compute Supply Bottleneck", "probability": 0.15, "fair_value": 102.28},
  {"name": "Shopping Channel Migration", "probability": 0.15, "fair_value": 58.99},
  {"name": "Portable Cloud Workloads", "probability": 0.10, "fair_value": 114.80},
  {"name": "Offshore Rights Reset", "probability": 0.04, "fair_value": 50.72},
  {"name": "Funding Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```