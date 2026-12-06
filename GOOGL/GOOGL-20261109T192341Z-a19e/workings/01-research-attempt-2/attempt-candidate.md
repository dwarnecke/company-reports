# Alphabet Inc. (GOOGL) — Research Stage

## Scope and conventions

Valuation date: **November 9, 2026**, obtained from PowerShell `Get-Date` in America/Chicago.

All dollar amounts are **USD millions** unless stated otherwise.

- **F — sourced fact:** reported directly by Alphabet or another primary source.
- **D — derived:** reproduced arithmetic from cited filing inputs.
- **J — judgment:** analytical classification or assumption.
- TTM means the twelve months ended September 30, 2026.
- No market quote, analyst estimate, price target, outcome, probability, or reverse DCF enters this research.
- Calculations are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261109T192341Z-a19e/workings/01-research-baseline.ps1) and [01-research-balance.ps1](C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261109T192341Z-a19e/workings/01-research-balance.ps1). Both begin with a decimal-arithmetic self-test.

## Security identified

**F.** The security is **Alphabet Inc. Class A Common Stock**, par value $0.001, listed on the **Nasdaq Global Select Market** under **GOOGL**. This report therefore ties any subsequent per-share valuation to Class A, not the non-voting Class C shares traded as GOOG. Alphabet also has Class B common stock, depositary shares representing mandatory convertible preferred stock, and related securities. As of October 21, 2026, 5,888 million Class A, 827 million Class B, and 5,579 million Class C shares were outstanding. [Alphabet, Q3 2026 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved November 9, 2026, 13:34–13:49 CST.

**F.** The common classes have the same economic rights, but Class A has one vote per share, Class B ten votes, and Class C no vote except where legally required. [Alphabet, 2025 Form 10-K, Note 11, “Stockholders’ Equity”](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), retrieved November 9, 2026, 13:34–13:49 CST.

## Baseline financial position

### TTM construction and recheck

The TTM figures use:

\[
\text{TTM}=\text{FY 2025}+\text{9M 2026}-\text{9M 2025}
\]

The filing inputs come from Alphabet’s audited 2025 statements and the comparative Q3 2026 statements. [2025 Form 10-K, pp. 49–52, Consolidated Statements of Income and Cash Flows](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm); [Q3 2026 Form 10-Q, pp. 5 and 9, same tables](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

Key derived results are:

- **Revenue:** $402,836 + $357,269 − $289,007 = **$471,098**.
- **Net income available to common:** $132,170 + $200,855 − $97,715 = **$235,310**.
- **Operating income:** $129,039 + $121,042 − $93,105 = **$156,976**, or **33.32%** of revenue.
- **Depreciation:** $21,136 + $21,955 − $15,096 = **$27,995**.
- **Capex:** $91,447 + $131,953 − $63,596 = **$159,804**, or **33.92%** of revenue.
- **CFO:** $164,713 + $127,149 − $112,311 = **$179,551**.
- **Conventional CFO less capex:** **$19,747**. This is not the required owner-cash measure.

**D/limitation.** Alphabet did not separately disclose full-year 2025 intangible amortization. The best reproducible TTM D&A figure is therefore a **known minimum of $28,915**: FY 2025 depreciation plus at least the $375 of amortization disclosed through 9M 2025, plus 9M 2026 D&A, less 9M 2025 D&A. The true figure is higher by the undisclosed Q4 2025 amortization. Treating $28,915 as exact would overstate the precision.

### Working-capital bridge

**D.** The broad working-capital definition is the negative of the cash-flow effects of accounts receivable, inventory where separately shown, other assets, accounts payable, accrued liabilities, accrued revenue share where reported, and deferred revenue. Income-tax movements are excluded.

- FY 2025 investment: **−$3,844**, meaning a release.
- 9M 2026 investment: **$35,132**.
- 9M 2025 investment: **$797**.
- TTM: −$3,844 + $35,132 − $797 = **$30,491**.

The largest judgment is “other assets,” which can include items beyond ordinary working capital. Excluding it produces a narrower TTM investment of **$11,098**. Both should be tested later; the broad $30,491 is the baseline because omitting the line could overlook genuine operating reinvestment.

### Owner-cash bridge

The policy-compliant mechanical bridge is:

| Item | TTM |
|---|---:|
| Net income available to common | $235,310 |
| Plus known-minimum D&A | 28,915 |
| Less capex | (159,804) |
| Less broad working-capital investment | (30,491) |
| Less acquisitions and intangible purchases | (34,270) |
| Plus net borrowing | 96,572 |
| **Mechanical owner cash flow, known minimum** | **$136,232** |

**D.** Acquisition and intangible-purchase reinvestment is $1,592 + $34,103 − $1,425 = **$34,270**. The interim filing reports $34,103 for 9M 2026. [Q3 2026 Form 10-Q, p. 9, Consolidated Statements of Cash Flows, lines “Acquisitions, net of cash acquired, and purchases of intangible assets”](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

**Important limitation.** The $136,232 result is mechanical, not normalized owner earnings:

- TTM net income contains **$129,109 of pretax net gains on debt and equity securities**, dominated by investment remeasurement.
- Alphabet does not disclose the tax attributable specifically to those gains, preventing an evidence-based after-tax normalization at this stage.
- TTM net borrowing of **$96,572** is unusually large and is a financing source, not proof of sustainable operating cash generation.
- D&A is only a known minimum.
- Some capex represents future capacity, while some replaces consumed assets; Alphabet does not disclose this split.
- Purchases of nonmarketable securities were not subtracted as operating reinvestment because those securities remain separately identifiable assets. Subtracting their purchase and separately valuing the resulting asset would count the same use twice.

### Five-year history

| Fiscal year | Revenue | Operating margin | Net margin | Capex/revenue | Depreciation/revenue | Broad WC investment/revenue | SBC expense/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $257,637 | 30.55% | 29.51% | 9.56% | 3.99% | 0.35% | 6.09% |
| 2022 | 282,836 | 26.46% | 21.20% | 11.13% | 4.76% | 1.00% | 6.89% |
| 2023 | 307,394 | 27.42% | 24.01% | 10.49% | 3.89% | 1.42% | 7.19% |
| 2024 | 350,018 | 32.11% | 28.60% | 15.01% | 4.37% | 1.71% | 6.51% |
| 2025 | 402,836 | 32.03% | 32.81% | 22.70% | 5.25% | −0.95% | 6.73% |
| TTM | 471,098 | 33.32% | 49.95% | 33.92% | 5.94% | 6.47% | 6.45%¹ |

¹ TTM SBC uses the cash-flow-statement adjustment because an exact comparable TTM total expense is available there. It remains an expense and is **not added back** to owner cash flow.

**F/D.** The 2021–2025 data come from the comparative financial statements and SBC notes in the 2023, 2024, and 2025 10-Ks. Depreciation is shown as the reproducible D&A floor because annual intangible amortization was not separately presented consistently. [2023 Form 10-K, Consolidated Statements of Income and Cash Flows and Note 13](https://www.sec.gov/Archives/edgar/data/1652044/000165204424000022/goog-20231231.htm); [2024 Form 10-K, same tables and notes](https://www.sec.gov/Archives/edgar/data/1652044/000165204425000014/goog-20241231.htm); [2025 Form 10-K, pp. 49–52 and Note 13](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm).

The important historical change is not merely revenue growth: capex rose from 9.6% of revenue in 2021 to 33.9% TTM, while depreciation rose much more slowly. That gap is evidence of rapid capacity construction but does not establish how much is maintenance, committed growth capacity, or excess capacity.

### Segment history

| Period | Services revenue | Services margin | Cloud revenue | Cloud margin | Other Bets revenue | Other Bets margin |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | $237,529 | 37.10% | $19,206 | −11.88% | $753 | −537.98% |
| 2022 | 253,528 | 32.62% | 26,280 | −7.31% | 1,068 | −434.08% |
| 2023 | 272,543 | 35.17% | 33,088 | 5.19% | 1,527 | −268.17% |
| 2024 | 304,930 | 39.77% | 43,229 | 14.14% | 1,648 | −269.66% |
| 2025 | 342,721 | 40.68% | 58,705 | 23.69% | 1,537 | −488.94% |
| TTM | 376,341 | 42.36% | 93,169 | 34.18% | 1,535 | −623.00% |

**D.** TTM segment revenue and operating income use the same FY-plus-current-YTD-minus-prior-YTD construction. TTM Alphabet-level unallocated operating loss is **$24,729**. [Q3 2026 Form 10-Q, Note 12, “Segment Information,” p. 41](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm); [2025 Form 10-K, Note 15, “Segment Information”](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm).

Cloud’s reported margin improvement is material, but it is not yet clean unit-economics evidence: 2026 revenue includes meaningful TPU-system product sales, acquired Wiz operations, and capacity bridged through third-party compute. Alphabet does not disclose the revenue or gross-margin split between recurring cloud services, Workspace, and hardware.

### Advertising and TAC

**D.** TTM advertising revenue is **$323,178** and TTM traffic-acquisition costs are **$64,370**, producing a **19.92% TAC rate**. The comparable rate declined from approximately 21.8% in 2022 to 20.3% in 2025. That is evidence of improved gross traffic economics, but does not by itself identify whether the cause is favorable mix, contractual pricing, owned distribution, or lower partner power. [2025 Form 10-K, MD&A, “Google Services,” and Consolidated Statements](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm); [Q3 2026 Form 10-Q, MD&A, pp. 44–50](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

### Current company guidance

**F.** Alphabet maintained 2026 capex guidance of **$195–$205 billion** and said 2027 capex would “increase significantly,” without giving a number. Management also identified:

- higher depreciation and energy expense;
- a near-term Cloud margin headwind from third-party compute;
- scaling TPU-system sales in Q4 2026 and 2027;
- lower Q3 monetization in AI Mode than conventional Search;
- tougher Search comparisons and foreign-exchange effects in Q4.

Alphabet issued no numerical consolidated revenue or EPS guidance. [Alphabet, “Q3 2026 Earnings Call,” October 28, 2026, CEO, CBO and CFO prepared remarks and outlook sections](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx), retrieved November 9, 2026.

## One-offs and normalization inventory

| Period | Item | Amount and line | Treatment/limitation |
|---|---|---|---|
| 2021 | Net debt/equity securities gain | **+$12,270 pretax**, CFO reconciliation | Nonoperating; tax not separately disclosed. |
| 2022 | Net debt/equity securities loss | **−$5,519 pretax** | Nonoperating. |
| 2023 | Net debt/equity securities loss | **−$823 pretax** | Nonoperating. |
| 2024 | Net debt/equity securities gain | **+$2,671 pretax** | Nonoperating. |
| 2025 | Net debt/equity securities gain | **+$24,620 pretax** | Nonoperating. |
| TTM | Net debt/equity securities gain | **+$129,109 pretax** = $24,620 + ($127,282 − $526) − ($21,778 + $489) | Dominant distortion in TTM net income; exact after-tax amount unavailable. |
| 2023 | Workforce reduction | **$2,088** | Restructuring charge. |
| 2023 | Office exits and accelerated rent/depreciation | **$2,114** | $1,845 office-exit charges plus $269 accelerated rent/depreciation. |
| 2023 | Useful-life estimate change | Reduced depreciation **$3,900** and raised net income **$3,000** | Accounting estimate, not a cash item; comparability adjustment. |
| 2024 | Severance | **$1,000** | Restructuring. |
| 2024 | Office exits/accelerated depreciation | **$796** | Restructuring. |
| 2025 | EC adtech fine | **$3,500** legal charge | Appealed; distinct from ordinary operations. |
| 2025 | Privacy settlement accrual | **$1,400** | Settlement approved/paid subsequently; exact tax effect unavailable. |
| TTM | PriceRunner and DMA charges | **$3,100** total: $2,100 PriceRunner judgment plus $1,000 DMA charge | Both appealed. |
| 2026 cash flow | Android fine payment | **$5,200 cash payment** | Previously accrued in 2018; reduces current CFO but not TTM income. |
| 2026 | Inventory investment | **$10,959 9M cash use** | Partly linked to TPU systems, but not labeled one-off because hardware inventory can recur. |

Sources: [2023 Form 10-K, MD&A and restructuring disclosures](https://www.sec.gov/Archives/edgar/data/1652044/000165204424000022/goog-20231231.htm); [2024 Form 10-K, MD&A and Note 8](https://www.sec.gov/Archives/edgar/data/1652044/000165204425000014/goog-20241231.htm); [2025 Form 10-K, MD&A, Cash Flows, and Legal Matters](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm); [Q3 2026 Form 10-Q, pp. 9, 29–32 and 60–63](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

No material goodwill impairment was reported for 2023–2025. Alphabet disclosed a 2023 tax benefit related to foreign-tax-credit and R&D capitalization rules but did not provide enough disaggregation to isolate a reliable normalized amount.

## Balance sheet, debt, excess assets, and commitments

### Excess assets

At September 30, 2026:

| Item | Amount | Classification |
|---|---:|---|
| Cash and equivalents | $56,334 | F |
| Marketable securities | 208,764 | F |
| Less restricted marketable equity | (75,200) | F; excluded |
| Nonmarketable securities | 135,230 | F; included before haircut |
| Less minimum operating cash | (30,000) | J |
| **Gross eligible excess assets** | **$295,128** | D |
| Less all deferred-tax liabilities | (27,833) | Conservative sensitivity |
| **Excess after all DTL** | **$267,295** | D |

[Q3 2026 Form 10-Q, p. 4 and Notes 2–3, pp. 13–18](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

**J. Minimum operating balance.** The $30,000 assumption is based on year-end cash of $20,945 in 2021, $21,879 in 2022, $24,048 in 2023, $23,466 in 2024 and $30,708 in 2025, together with Alphabet’s larger present operating scale, transaction volume and near-term obligations. It is about 6.4% of TTM revenue. It is a labeled judgment, not company guidance.

**Limitations:**

- The excluded $75,200 consists of equity subject to transfer restrictions; it is not treated as available operating liquidity.
- The $135,230 of nonmarketable securities is highly concentrated in a private-company exposure and can change sharply when an observable financing transaction resets fair value. Including it at carrying value is not the same as asserting it can be liquidated at that amount.
- The conservative tax sensitivity subtracts every deferred-tax liability, although some may reverse through operations rather than upon immediate liquidation.
- No separate restricted-cash balance was disclosed.
- These investments are separately valued assets. Their investment income must not also be capitalized as operating earnings.

### Debt and maturities

September 30 debt had **$127,485 face value** and **$126,118 carrying value**, including $1,016 current and $125,102 long-term. [Q3 2026 Form 10-Q, Note 5, pp. 26–27](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

| Issuance/currency | Face amount | Contractual maturity range | Coupon range |
|---|---:|---|---:|
| 2020 USD notes | $9,000 | 2027–2060 | 0.80%–2.25% |
| 2025 USD notes | 22,500 | 2028–2075 | 3.88%–5.70% |
| 2025 euro notes | 15,057 | 2028–2064 | 2.38%–4.38% |
| 2026 USD notes | 45,000 | 2028–2066 | 3.70%–6.50% |
| Sterling notes | 7,287 | 2029–2126 | filing table |
| Swiss franc notes | 3,671 | 2029–2051 | filing table |
| Additional euro notes | 10,228 | 2030–2063 | filing table |
| Canadian-dollar notes | 6,001 | 2031–2056 | filing table |
| Yen notes | 3,659 | 2029–2066 | filing table |
| Australian-dollar notes | 3,861 | 2029–2046 | filing table |
| Other | 1,221 | Various | filing table |
| **Total** | **$127,485** |  |  |

Alphabet also had $10 billion of undrawn revolving facilities and a $25 billion commercial-paper program with no reported commercial paper outstanding.

After quarter-end:

- Waymo borrowed **$5 billion**, due October 2032 at SOFR plus 5.25%, secured by Waymo assets and not guaranteed by Alphabet.
- Alphabet issued **€6 billion** of senior unsecured notes on November 5: €750 million floating-rate 2028 notes and six fixed-rate tranches from 3.70% due 2028 through 5.25% due 2045. [Alphabet, November 5, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1652044/000119312526449835/d174184d8k.htm), retrieved November 9, 2026.

The post-quarter borrowings are not simply subtracted from September assets: the corresponding proceeds were also received after the balance date. Future uses of those proceeds must be traced before measuring net debt at a later valuation point.

At September 30, gross excess assets less carrying debt were **$169,010**; subtracting all deferred-tax liabilities as well gives **$141,177**. Before debt and tax, gross eligible excess assets were **$23.69 per conservative diluted share**; September face debt was **$10.23 per share**.

### Commitments and contingent claims

**F.** Alphabet disclosed approximately:

- **$924.4 billion** of purchase commitments, roughly $213.4 billion within 12 months;
- **$802.1 billion** of long-term obligations, principally technical infrastructure, inventory, energy and content, with most payments through 2031, production commitments through 2032 and some energy agreements through 2054;
- **$130.5 billion** of leases not yet commenced, expected to begin in 2026–2031 with terms of one to 26 years;
- **$31.9 billion** of future funding/support commitments, including a $20 billion private-company milestone commitment through 2030 and up to $10 billion of Crux backstops;
- **$75.7 billion** of contingent support commitments;
- **$22.8 billion** of guarantees, including $16.2 billion related to energy and $6.6 billion of TPU repurchase commitments.

[Q3 2026 Form 10-Q, Notes 6 and 10 and MD&A “Contractual Obligations,” pp. 31–32 and 54–57](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

These commitments are not all current liabilities and should not be mechanically deducted from enterprise value. They are, however, direct evidence that much future capacity is already contracted and can create take-or-pay, obsolescence and utilization risk.

### Backlog

Alphabet reported **$567.7 billion** of remaining performance obligations, of which $560.8 billion related to Cloud; approximately 55% was expected to be recognized within 24 months. The amount includes $16.8 billion from Crux, a related-party investee, and now includes some shorter-duration contracts following a methodology change. Backlog is therefore a demand indicator, not a moat or equivalent to non-cancellable cash revenue.

## Share count

The best-supported diluted count at the valuation date is:

| Component | Shares, millions |
|---|---:|
| Cover-page Class A + B + C outstanding, October 21 | 12,294.000 |
| Q3 treasury-method dilution: 12,368 diluted less 12,256 basic | 112.000 |
| Mandatory preferred contractual conversion, minimum | 43.563 |
| Mandatory preferred contractual conversion, maximum | 54.458 |
| **Diluted count, low conversion case** | **12,449.563** |
| **Conservative diluted count** | **12,460.458** |

**J.** The conservative count uses the contractual maximum conversion because the preferred securities must convert by May 15, 2029. They were excluded from Q3 diluted EPS as anti-dilutive, but that accounting result does not eliminate contractual future shares. Capped-call transactions may reduce economic dilution, but their payoff depends on the future share price and cannot be netted without a valuation assumption. [Q3 2026 Form 10-Q, Note 11 and EPS tables, pp. 36–39](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

## Company investigation

### Business model

**Google Services.** The segment includes Search, YouTube, Network partner properties, Android, Chrome, Maps, Google Play, devices and subscriptions.

- Performance ads are generally recognized when users click or take another specified action.
- Brand ads are generally recognized on impressions or views.
- Network partner revenue is reported gross, with the partner’s share recorded as TAC.
- YouTube pays creators and other content owners revenue shares, subscriber-based payments or flat fees.
- Subscription revenue is generally recognized ratably; app and Play revenue is generally a service fee; devices are recognized on sale.

In 2025, advertising revenue was $294,691 and subscriptions, platforms and devices contributed $48,030. [2025 Form 10-K, Business and MD&A, pp. 4–14 and 28–39](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm).

**Google Cloud.** GCP earns consumption-based and subscription fees for infrastructure, platform, database, analytics, cybersecurity and AI services. Workspace is subscription-based. In 2026, sales of TPU systems became a meaningful additional product stream. Contracts can run longer than one year, but the reported backlog also includes shorter arrangements and contracts with termination provisions.

**Other Bets.** Revenue primarily comes from autonomous transportation and internet services, especially Waymo and GFiber. The segment remains economically small relative to its losses.

**Operating drivers of owner cash flow:**

1. Search query and commercial-query volume, paid clicks/engagements, and price per click.
2. YouTube watch time, ad load/yield, subscription members, and content revenue shares.
3. TAC and the relative mix of owned-and-operated versus partner traffic.
4. Cloud workload consumption, Workspace seats, price realization, contract duration and hardware mix.
5. Data-center/server utilization, power availability, depreciation, and third-party compute expense.
6. Inventory requirements for systems products.
7. SBC, legal charges, tax, capex, acquisitions and working-capital requirements.
8. Nonoperating investment remeasurement, which must be removed from normalized operating earnings.

### Industry and competitors

Alphabet competes across several distinct structures rather than one market:

- Search and AI assistants: Microsoft/Bing/Copilot, OpenAI, Perplexity and specialized vertical services.
- Digital advertising and video: Meta, TikTok, Amazon and other ad networks and streaming platforms.
- Public cloud: AWS and Microsoft Azure.
- Productivity software: Microsoft and other collaboration suites.
- Mobile platforms/devices: Apple and Samsung.
- Autonomous transport: multiple technology developers, ride-hailing networks and vehicle manufacturers.

These rival identifications are consistent with Alphabet’s risk disclosures, but current worldwide shares outside Search and public cloud could not be established from a sufficiently comparable primary dataset.

**Search structure.** The US Department of Justice states that Google maintained approximately **90% of US general-search queries for years** and that exclusive default-distribution contracts reinforced that position. The final remedy prohibits exclusive distribution for Search, Chrome, Assistant and Gemini, limits certain revenue-share conditions to one-year terms, and requires specified search-index and user-interaction data access and syndication. Appeals remain pending. [US DOJ, “Department of Justice Wins Significant Remedies Against Google,” September 2, 2025, remedy provisions](https://www.justice.gov/opa/pr/department-justice-wins-significant-remedies-against-google), retrieved November 9, 2026.

**Adtech structure.** In September 2026 the court required DFP and AdX interoperability with Prebid and competing publisher servers, publisher-data export, nondiscriminatory AdWords access, and six years of monitoring, but did not order the structural divestiture DOJ sought. [US DOJ, “Department of Justice Again Wins Substantial Relief Against Google,” September 16, 2026, remedy summary](https://www.justice.gov/index.php/opa/pr/department-justice-again-wins-substantial-relief-against-google), retrieved November 9, 2026.

**Cloud structure.** The UK Competition and Markets Authority estimated 2024 UK/EEA IaaS shares of 30–40% each for AWS and Microsoft and only 5–10% for Google; Google also had 5–10% of PaaS. The CMA found high sunk investment, scale economies in purchasing, energy, utilization and R&D, and technical switching costs involving interfaces, APIs, skills, latency, redesign, data migration and testing. [UK CMA, *Cloud Services Market Investigation—Final Decision Report*, July 31, 2025, pp. 95–96, 223–225 and 259–261](https://assets.publishing.service.gov.uk/media/688b8891fdde2b8f73469544/final_decision_report.pdf), retrieved November 9, 2026.

Entry is therefore difficult in hyperscale cloud, but the same structure supports two larger rivals. AI services also create substitution risk for traditional Search, while Google’s own AI products create a migration path inside its ecosystem.

### Customers and suppliers

**Customers.**

- No customer represented 10% or more of revenue in 2023–2025.
- In 2025, approximately 48% of revenue came from the United States, 29% from EMEA, 17% from APAC and 6% from other Americas.
- Advertising customers can generally shift budgets quickly; there is little contractual captivity at the advertiser level.
- Enterprise Cloud contracts and embedded workloads have higher switching costs, although customers can negotiate using multicloud strategies.
- YouTube creators and viewers can multi-home across competing platforms, limiting exclusivity.
- $16.8 billion of Cloud backlog is with Crux, an equity-method related party; the relationship should not be treated as arm’s-length validation without separate evidence.

**Suppliers and channels.**

- Alphabet depends on a limited number of qualified suppliers and manufacturing partners for advanced chips, equipment and devices.
- Data-center expansion depends on land, power, water, grid interconnection and construction.
- Browsers, OEMs, carriers and software developers historically provided important Search distribution.
- The search judgment weakens Alphabet’s ability to use exclusivity and long contractual duration to secure those channels.
- Long-duration capacity agreements improve availability but shift risk toward take-or-pay commitments, technology obsolescence and underutilization.
- Content owners and creators supply YouTube programming and share the economics.

Supplier concentration details, TPU wafer allocation, power availability by region and partner-contract profitability are not disclosed sufficiently for a quantitative bargaining-power model.

### Unit economics and returns on capital

The most useful disclosed unit indicators are:

- 2025 paid clicks rose **6%** and cost per click rose **7%**.
- Network impressions declined **7%**, while cost per impression rose **7%**.
- TTM TAC was 19.92% of advertising revenue.
- Services TTM operating margin was 42.36%.
- Cloud TTM operating margin was 34.18%.
- TTM capex was $159,804 against depreciation of $27,995.
- Q3 2026 infrastructure capex was approximately 65% servers/network equipment, generally depreciated over six years, and 35% data-center land/buildings, generally depreciated over seven to 40 years.

These figures do not establish per-query, per-customer or per-workload contribution margin. Alphabet does not disclose:

- acquisition cost or lifetime value by advertiser or Cloud customer;
- segment assets and segment capex;
- Cloud gross margin by service versus TPU-system sale;
- Search cost per query or incremental AI-query cost;
- maintenance versus growth capex;
- utilization and return by data-center vintage;
- Waymo economics per paid ride or vehicle.

Consequently, a defensible segment ROIC cannot be calculated from the filings. Management’s statement that aggregate investment returns exceed cost of capital is a company assertion, not a reproducible return calculation.

### Management and capital allocation

Sundar Pichai has led Google since October 2015 and Alphabet since December 2019. Anat Ashkenazi became CFO in July 2024; Ruth Porat became President and Chief Investment Officer in September 2023. [Alphabet, 2026 Proxy Statement, pp. 17 and 21–22](https://www.sec.gov/Archives/edgar/data/1652044/000130817926000342/goog-20260424.htm), retrieved November 9, 2026.

**D. Five-year cash allocation:**

- Repurchases: **$279,005** during 2021–2025.
- Common dividends: $7,363 in 2024 and $10,049 in 2025.
- 9M 2026 repurchases: **zero**, compared with $39,810 in 9M 2025.
- 9M 2026 dividends: $8,167.
- 9M 2026 common-stock proceeds: $42,870; preferred proceeds: $19,063; net debt issuance: $76,343.

The allocation pattern shifted abruptly in 2026 from large repurchases toward financing acquisitions and infrastructure.

**Acquisitions.**

- Wiz was acquired March 11, 2026 for **$29,467**, including $8,300 of identifiable intangibles, $22,705 of goodwill and $1,538 of net liabilities assumed. Goodwill was attributed primarily to expected Cloud synergies and is not tax-deductible.
- Intersect was acquired March 10, 2026 for **$5,868**, including approximately $5,129 of PP&E, $2,174 of goodwill and $1,214 of debt.
- Alphabet agreed to sell control of GFiber while retaining 49.99%; consideration includes $1.5 billion cash and a $2 billion note. Assets of $7.1 billion were held for sale without a disclosed impairment.

[Q3 2026 Form 10-Q, Note 8, pp. 30–31](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

The returns on Wiz and Intersect cannot yet be measured separately because Alphabet does not disclose acquired revenue, acquired operating profit or organic-versus-acquired Cloud growth.

**Incentives.** The 2026 CEO triennial award targets $84 million of restricted stock, two $63 million Alphabet relative-TSR performance tranches, and business-performance units tied to Waymo and Wing value. Other named officers have relative S&P 100 TSR awards paying from 0% to 200%. **J:** these incentives align management with share-price and subsidiary-value creation but do not directly reward owner cash flow or incremental ROIC. [2026 Proxy, pp. 42–46](https://www.sec.gov/Archives/edgar/data/1652044/000130817926000342/goog-20260424.htm).

### Governance and ownership

As of April 6, 2026:

- Larry Page held approximately 389.1 million Class B shares and 27.4% of total voting power.
- Sergey Brin held approximately 358.9 million Class B shares and 25.3% of voting power.
- Directors and executive officers together controlled approximately **54.3%** of votes.
- BlackRock held approximately 356.9 million Class A shares, 6.1% of that class but only 2.5% of voting power.

[2026 Proxy, “Security Ownership,” p. 35](https://www.sec.gov/Archives/edgar/data/1652044/000130817926000342/goog-20260424.htm).

**J.** Founder control is durable absent voluntary conversion or sale of Class B shares. It protects long-duration decision-making but prevents public Class A holders from replacing control through ordinary voting.

Related-party items include aircraft-hangar arrangements with founder affiliates, immaterial co-investments with venture firms connected to directors, and the more material $16.8 billion Cloud backlog with Crux. [2026 Proxy, pp. 38–39](https://www.sec.gov/Archives/edgar/data/1652044/000130817926000342/goog-20260424.htm); [Q3 2026 Form 10-Q, related-party and commitments disclosures](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

Ernst & Young has audited Alphabet since 1999. It issued an unqualified 2025 opinion, reported internal controls effective at year-end, and identified loss contingencies as a critical audit matter. Alphabet reported effective controls and no material control change through September 2026. No auditor disagreement was disclosed.

### Litigation and regulation

Material current exposures include:

- **US Search:** liability judgment and final behavioral remedy; appeals pending. Restrictions directly target exclusive distribution, contract duration and proprietary-data access.
- **US adtech:** court-ordered interoperability, data export, nondiscrimination and six-year monitoring; Google plans to appeal.
- **European Commission adtech:** approximately $3.5 billion charge, appealed.
- **EU DMA:** approximately $1 billion combined charge for Play and Search matters, appealed in October 2026.
- **Android:** $5.2 billion fine paid in July 2026 after earlier accrual.
- **PriceRunner:** $2.1 billion judgment, appealed.
- **Play litigation:** state settlement approved in August 2026; Epic remedies are being implemented.
- Additional privacy, competition, copyright and IP cases remain unresolved and are not reliably quantifiable.

Alphabet carried **$13,807** of legal accruals at September 30, 2026. This is not an upper bound on exposure.

Applicable rules include the EU Digital Markets Act, GDPR, DSA and AI Act; US federal and state antitrust, privacy and AI rules; Japan’s smartphone competition rules; copyright and intermediary-liability regimes; and global minimum-tax rules. Alphabet also faces accounting changes for expense disaggregation beginning in 2027 and internal-use software beginning in 2028. [2025 Form 10-K, Risk Factors and Legal Matters, pp. 17–19 and applicable notes](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm); [Q3 2026 Form 10-Q, Legal Proceedings and Risk Factors, pp. 60–65](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

The principal analytical point is that the remedies do not merely create fines: they attack the distribution, integration and data barriers that historically supported Search and adtech economics.

## Outside views used only as leads

A November 2026 practitioner discussion focused on the gap between quarterly capex and depreciation and questioned how much capex is genuinely growth rather than maintenance. [Reddit, r/ValueInvesting, “GOOGL spent $51B on capex last quarter…,” November 5, 2026](https://www.reddit.com/r/ValueInvesting/comments/1xoig50/googl_spent_51b_on_capex_last_quarter_i_think_the/), retrieved November 9, 2026. The factual lead is confirmed: Q3 capex was approximately $51.4 billion and TTM capex was $159.8 billion against $28.0 billion of depreciation. The poster’s maintenance-capex conclusion remains a judgment because Alphabet does not disclose the split.

Trade coverage highlighted concern that generative AI might cannibalize conventional Search economics even as Cloud demand rises. [Reuters via MarketScreener, “Alphabet’s Google Cloud unit beats quarterly revenue estimates on steady AI demand,” October 28–29, 2026](https://uk.marketscreener.com/news/alphabet-s-google-cloud-unit-beats-quarterly-revenue-estimates-on-steady-ai-demand-ce785cd3d981ff26), retrieved November 9, 2026. The primary-source facts supporting investigation are management’s statement that AI Mode monetization remained below traditional Search and the rapid infrastructure-spending increase. Analyst estimates and valuation conclusions were not used.

Social-media claims that Alphabet guided to more than $300 billion of 2027 capex could not be verified. The primary source says only that capex will “increase significantly.” The numerical claim is rejected.

## Source register

All sources were read and retrieved November 9, 2026, approximately 13:34–13:49 CST unless another time is stated.

1. **Alphabet Inc., Q3 2026 Form 10-Q**, accession 0001652044-26-000084: cover; financial statements pp. 4–9; revenue and securities Notes 2–3, pp. 13–18; debt Note 5, pp. 26–27; acquisitions and commitments pp. 30–32; equity/EPS pp. 36–39; segments p. 41; MD&A pp. 44–57; controls p. 59; legal/risk pp. 60–65. [SEC filing](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).
2. **Alphabet Inc., 2025 Form 10-K**, accession 0001652044-26-000018: Business/Risk Factors; MD&A; audited income and cash-flow statements pp. 49–52; Notes 2–3, 11, 13 and 15. [SEC filing](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm).
3. **Alphabet Inc., 2024 Form 10-K**, comparative statements, MD&A, restructuring, securities, SBC and segment notes. [SEC filing](https://www.sec.gov/Archives/edgar/data/1652044/000165204425000014/goog-20241231.htm).
4. **Alphabet Inc., 2023 Form 10-K**, comparative statements, accounting-estimate change, restructuring, SBC and segment notes. [SEC filing](https://www.sec.gov/Archives/edgar/data/1652044/000165204424000022/goog-20231231.htm).
5. **Alphabet Inc., 2026 Proxy Statement**, management pp. 17 and 21–22; ownership p. 35; related parties pp. 38–39; compensation pp. 42–46. [SEC filing](https://www.sec.gov/Archives/edgar/data/1652044/000130817926000342/goog-20260424.htm).
6. **Alphabet Inc., November 5, 2026 Form 8-K**, Item 8.01, euro senior-note issuance. [SEC filing](https://www.sec.gov/Archives/edgar/data/1652044/000119312526449835/d174184d8k.htm).
7. **Alphabet Inc., Q3 2026 Earnings Call**, October 28, 2026, CEO/CBO/Cloud/CFO remarks and outlook. [Company transcript](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx).
8. **US Department of Justice**, “Department of Justice Wins Significant Remedies Against Google,” September 2, 2025, remedy provisions. [DOJ release](https://www.justice.gov/opa/pr/department-justice-wins-significant-remedies-against-google).
9. **US Department of Justice**, “Department of Justice Again Wins Substantial Relief Against Google,” September 16, 2026, adtech remedy provisions. [DOJ release](https://www.justice.gov/index.php/opa/pr/department-justice-again-wins-substantial-relief-against-google).
10. **UK Competition and Markets Authority**, *Cloud Services Market Investigation—Final Decision Report*, July 31, 2025, pp. 95–96, 223–225 and 259–261. [CMA report](https://assets.publishing.service.gov.uk/media/688b8891fdde2b8f73469544/final_decision_report.pdf).

## Required closing tables

### Baseline

| Line | Latest fiscal year: FY 2025 | Current YTD: 9M 2026 | Prior-year YTD: 9M 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $402,836 F | $357,269 F | $289,007 F | **$471,098 D** |
| Net income available to common | 132,170 F | 200,855 F | 97,715 F | **235,310 D** |
| Operating income | 129,039 F | 121,042 F | 93,105 F | **156,976 D** |
| D&A, known minimum | ≥21,511 D | 22,875 F/D | 15,471 F/D | **≥28,915 D** |
| Capex | 91,447 F | 131,953 F | 63,596 F | **159,804 D** |
| Broad working-capital investment | −3,844 D | 35,132 D | 797 D | **30,491 D** |
| Acquisitions/intangible purchases | 1,592 F | 34,103 F | 1,425 F | **34,270 D** |
| Debt proceeds | 64,564 F | 85,222 F | 38,002 F | **111,784 D** |
| Debt repayments | 32,427 F | 8,879 F | 26,094 F | **15,212 D** |
| Net borrowing | 32,137 D | 76,343 D | 11,908 D | **96,572 D** |
| Mechanical owner cash flow, known minimum | — | — | — | **136,232 D; not normalized** |
| CFO | 164,713 F | 127,149 F | 112,311 F | **179,551 D** |
| CFO less capex | 73,266 D | −4,804 D | 48,715 D | **19,747 D** |
| SBC cash-flow adjustment | 24,953 F | 23,338 F | 17,882 F | **30,409 D** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Search interaction data and index | Proprietary data and evidence base | Better relevance and ad matching support retained query and advertiser demand | Historic query scale—approximately 90% of US general searches—produces interaction data and an index that a new entrant lacks at launch | Ends if mandated data access/syndication, privacy limits, AI substitution or superior rival interaction volume neutralizes the data advantage | **Structural**, but directly attacked by the search remedy |
| Chrome/Android and owned service surfaces | Distribution and ecosystem control | Retains direct query access and reduces dependence on paid reacquisition | Alphabet controls Chrome and Google service placement across its own ecosystem and installed software surfaces | Ends through platform displacement, user migration, regulation requiring choice/interoperability, or loss of service placement | **Structural** |
| Current paid default and distribution arrangements | Distribution and ecosystem control | Retained default demand and reduced customer-acquisition friction | Contracted browser, OEM and carrier placement remains effective for the contract term | Search remedy prohibits exclusivity and restricts covered revenue-share terms to no more than one year; ends at each renewal or adverse appeal outcome | **Time-boxed**, generally ≤1 year under the remedy |
| YouTube viewer–creator–advertiser system | Network effects | More creators attract viewers; more viewers attract creators and advertisers, improving selection and monetization | The simultaneous scale of viewers, creators, content and advertiser demand is costly to reproduce; Alphabet reports over 20 million daily uploads and roughly three million creator partnerships | Ends if creator/viewer multi-homing, rival formats, content costs, regulation or lower monetization breaks cross-side reinforcement | **Structural** |
| Installed ad-publisher stack | Switching costs and lock-in | Retains publisher inventory and advertiser demand across DFP, AdX and buying tools | Publisher integrations, workflow, historical data and linked demand create migration and implementation costs | Required interoperability, data export, nondiscriminatory access or successful rival migration removes those costs; six-year monitor supplies a visible erosion window | **Time-boxed/eroding through the remedy period** |
| Installed GCP and Workspace workloads | Switching costs and lock-in | Retains consumption and subscription demand | APIs, interfaces, skills, data migration, testing, latency and application redesign make workload movement costly; CMA independently documents these mechanisms | Ends when portability standards, multicloud abstraction, regulation or customer redesign reduces migration costs | **Structural** |
| Hyperscale cloud infrastructure | Efficient scale and entry deterrence | Purchasing, utilization, energy and R&D scale can lower unit cost and improve service reach | Very high sunk investment in data centers, servers, networks, software and global operations limits the market to a few hyperscalers; CMA found these barriers operating now | Ends if technology makes distributed entry economical, sovereign/rival funding neutralizes sunk cost, or overcapacity destroys scale economics | **Structural**, shared with AWS and Azure rather than exclusive to Google |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| TPU performance claims | Product merit; comparisons are principally with prior Google generations, not proof rivals cannot match them | Cloud margin, capex productivity and future-outcome evidence |
| Gemini usage and AI Mode features | Product merit/head start; users can access rival models and monetization remains lower than traditional Search | Search substitution risk and later outcome assumptions |
| Waymo technology and first-mover position | Contingent or unproven; no disclosed ride-level returns, and a one-time ride does not lock in repeat demand | Other Bets outcome evidence and reinvestment requirements |
| Patents, trade secrets and R&D | Capability claim; Alphabet has not tied a specified issued right or protected secret to a measurable price, cost or retention benefit | Technology risk and outcome evidence |
| “Google” brand | Capability claim; no measured price premium or preference was disclosed that isolates brand from distribution, data and product quality | Demand resilience judgment, not terminal moat support |
| Revenue growth, market share, installed base, margins and backlog | Results mistaken for causes | Evidence used only after identifying the underlying data, network, switching or distribution mechanism |
| Large cash and investment balance | Cushion or diversification; liquidity blocks no competitor | Funding capacity, balance-sheet risk and separately valued assets |
| Recurring subscriptions | Result mistaken for cause; recurrence alone does not prevent switching | Revenue visibility and working capital |
| Signed chip, power and capacity contracts | Support rivals can also obtain; filings do not establish exclusive access unavailable to competitors | Funding, supply security, take-or-pay and utilization risk |
| Wiz acquisition and technology partnerships | Support rivals can obtain through acquisition, contract or capital | Reinvestment, integration risk and Cloud product capability |
| Management, engineering talent, culture and R&D spending | Capability claim without a measured protected result rivals lack | Execution quality and outcome evidence |
| Business diversification | Cushion; breadth buys time but does not stop entry | Funding and consolidated risk |
| Low TAC or high Services margin | Result mistaken for cause | Used to measure economics generated by distribution, data and network mechanisms |
| $567.7 billion backlog | Result mistaken for cause; includes short-duration and related-party contracts and may contain termination rights | Revenue visibility, customer concentration and capacity planning |
| Advanced infrastructure commitments | Head start/support rivals can obtain; large commitments can become liabilities | Reinvestment, supply and obsolescence risk |
| AI market size and demand growth | Market opportunity, which also attracts entrants | Industry demand and later outcome construction |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Can AI Mode reach conventional Search monetization without weakening query economics? | Management said AI Mode had the strongest query growth but lower monetization in Q3; Search remains the largest operating cash source. Q3 2026 earnings call, CEO/CBO remarks. | Cohort query, engagement, ad-load, revenue-per-query and inference-cost disclosure for AI Mode versus conventional Search. |
| How much of $159.8 billion TTM capex is maintenance, committed growth or prospective excess capacity? | Capex is 33.9% of revenue versus 5.9% depreciation; 2026 guidance is $195–$205 billion and 2027 will rise significantly. Q3 2026 10-Q pp. 9 and 54–57; earnings call outlook. | Asset-vintage utilization, maintenance/growth split, segment capex, retirements and cash return by data-center cohort. |
| What is the quality of Cloud growth and margin after hardware and acquisitions? | TTM Cloud revenue is $93.2 billion and margin 34.2%, but TPU-system sales became meaningful and Wiz was acquired. Q3 2026 10-Q Note 8, Note 12 and MD&A. | Organic revenue growth and gross margin split among GCP services, Workspace, TPU systems and acquired businesses. |
| Are the infrastructure commitments economically cancellable and likely to be fully utilized? | $924.4 billion purchase commitments, $130.5 billion precommencement leases and $75.7 billion contingent support. Q3 2026 10-Q Notes 6 and 10. | Annual maturity schedule, minimum volumes, cancellation clauses, unit prices, capacity delivery and utilization. |
| How much of the Search and adtech barrier survives final appeals and remedy implementation? | Search remedy attacks exclusivity, contract duration and data access; adtech remedy mandates interoperability and export. DOJ remedy releases and Q3 2026 legal disclosures. | Final appellate decisions, compliance terms, partner renewal decisions, data-license uptake and publisher switching rates. |
| What portion of the investment portfolio is truly realizable excess value? | $75.2 billion of marketable equity is restricted and $135.2 billion is nonmarketable and concentrated. Q3 2026 10-Q Notes 2–3. | Restriction expiry, tax basis, liquidity rights, issuer concentration, secondary-market evidence and realization tax. |
| Can Waymo earn an adequate return after vehicle, compute, fleet and financing costs? | Other Bets lost $9.6 billion TTM; Waymo borrowed $5 billion after quarter-end; ride-level economics are not disclosed. Q3 2026 10-Q segment and subsequent-event disclosures. | Paid rides, revenue per ride, direct cost, vehicle utilization, fleet capex, insurance and maintenance per mile. |
| Will Wiz and Intersect earn above the cost of their purchase and integration capital? | Combined purchase prices exceed $35 billion; Wiz generated $22.7 billion goodwill and Intersect added infrastructure assets and debt. Q3 2026 10-Q Note 8. | Acquired revenue/profit, retention, organic growth, realized synergies, incremental capex and impairment testing. |
| How constrained are advanced chips and power in practice? | Alphabet reports limited qualified suppliers and unprecedented supply, energy and guarantee commitments, but not allocation or delivery economics. 2025 10-K Risk Factors; Q3 2026 commitments. | Supplier concentration, alternative-source qualification, committed wafer/power delivery, pricing and delay penalties. |
| What is the sustainable working-capital requirement of the new hardware mix? | Broad TTM working-capital investment is $30.5 billion, including $11.0 billion of 9M inventory use and $17.8 billion of other-asset use. Q3 2026 cash-flow statement. | Inventory turns, systems-product gross margin, customer deposits, contract manufacturing terms and the composition of other assets. |

**Research-stage finding:** Alphabet has evidenced structural advantages in Search data, owned distribution, YouTube network effects, installed Cloud workloads and hyperscale infrastructure, but its TTM net income is not a usable owner-earnings baseline without removing the extraordinary investment gains, while unprecedented capex and regulatory remedies directly test the durability and cash cost of those advantages.