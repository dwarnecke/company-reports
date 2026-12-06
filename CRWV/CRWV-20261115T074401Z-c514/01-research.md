# CoreWeave, Inc. (NASDAQ: CRWV) — Research stage

## Scope and conventions

**Valuation date:** November 15, 2026, obtained from the shell with `Get-Date` at 02:01:51 CST.

**Security:** CoreWeave, Inc. Class A common stock, par value $0.000005, listed on the Nasdaq Stock Market LLC under **CRWV**. At October 30, 2026, 465,847,732 Class A and 90,277,992 Class B shares were outstanding; no Class C shares were outstanding. Class A has one vote per share, Class B ten votes, and their dividend and liquidation rights are identical. Class B converts one-for-one and sunsets no later than May 31, 2032. The valuation therefore attaches to the Class A economic interest. ([P1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), Cover and Note 13.)

All monetary amounts are USD millions unless otherwise stated.

- **S** = sourced fact.
- **D** = derived from sourced figures.
- **J** = judgment.
- **M** = not established from available disclosure.
- Negative working-capital investment means working capital was a cash source.
- No market quote, analyst estimate, target price, consensus forecast, or reverse DCF entered the analysis.

CoreWeave has only four filed audited fiscal years: 2022 through 2025. All four were reviewed, together with the September 2026 interim filing. The 2025 10-K contains audited 2023–2025 statements; the IPO registration statement supplies audited 2022 information. No filed 2021 financial statements are available. ([P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), audited financial statements; [P3](https://www.sec.gov/Archives/edgar/data/1769628/000119312525058309/d899798ds1a.htm), audited financial statements.)

## Principal findings

1. **CoreWeave is scaling extraordinarily quickly, but the business has not yet demonstrated positive owner economics.** TTM revenue was $9.886 billion, while reported and common-attributable net loss was $2.527 billion. Cash capex was $27.618 billion—279.4% of revenue—and reported owner cash before borrowing was a $23.635 billion outflow. Net borrowing supplied $23.377 billion, leaving a $258 million outflow before equity financing. These are derived amounts, not forecasts.

2. **Customer funding is a central part of the economic model.** TTM working capital provided $2.470 billion, driven by a $6.264 billion deferred-revenue cash source that more than offset receivables, prepayments and lease-liability uses. This improves liquidity but is not operating margin and creates delivery obligations. The September filing also reclassified $1.9 billion from deferred revenue to customer liabilities after contracts became cancellable.

3. **Concentration remains high despite visible diversification.** Microsoft represented 67% of 2025 revenue. In the September 2026 quarter, two anonymized customers represented 24% and 30% of revenue, and four customers represented 77% of receivables. CoreWeave also relies on NVIDIA GPUs and had no long-term supplier contract guaranteeing capacity or commercial terms.

4. **The balance sheet contains substantial refinancing and fixed-commitment exposure.** Debt principal was $47.505 billion, with $10.974 billion contractually due in 2027. Operating-lease liabilities were another $18.697 billion; undiscounted operating-lease payments were $32.954 billion, and leases not yet commenced represented a further $47.4 billion of future payments.

5. **Two present barriers may qualify as moats, but neither is established as structural:** contractual switching costs during committed customer terms, and exclusive access to already contracted or installed powered data-center capacity. The former expires contract by contract; the latter produces a benefit only while power and accelerated-compute capacity remain scarce and the installed hardware remains economically relevant.

6. **No cohort return on capital can yet be established.** CoreWeave does not disclose utilization, revenue and gross profit by active-MW cohort, maintenance/replacement capex, customer-level profitability, power cost per workload, or GPU residual realization. Snapshot revenue per MW therefore cannot establish lifetime economics.

## Baseline financial inputs

### Trailing twelve months

The required bridge is FY2025 plus nine months ended September 2026 less nine months ended September 2025. All figures come from the consolidated statements and cash-flow statements in [P1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm) and [P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm).

| Line | Calculation | TTM result | Classification |
|---|---:|---:|---|
| Revenue | $5,131 + $8,314 − $3,559 | **$9,886** | D |
| Consolidated net loss | $(1,167) + $(2,075) − $(715) | **$(2,527)** | D |
| Net loss attributable to common, basic | $(1,196) + $(2,075) − $(744) | **$(2,527)** | D |
| D&A | $2,454 + $4,429 − $1,633 | **$5,250** | D |
| Cash capex | $10,309 + $23,558 − $6,249 | **$27,618** | D |
| Working-capital investment | $(632) + $(1,623) − $215 | **$(2,470)**, a cash source | D |
| SBC expense | $630 + $478 − $473 | **$635** | D |

The TTM common-attributable loss equals consolidated loss because the $29 million 2025 preferred-stock dividends and accretion occurred wholly within the comparative nine-month period and cancel in the bridge. ([P1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), Note 13; [P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Note 13.)

The TTM working-capital cash source comprised:

| Component | TTM cash effect | Classification |
|---|---:|---|
| Accounts receivable | $(2,630) | D, use |
| Prepayments and other assets | $(1,321) | D, use |
| Accounts payable and accrued expenses | $533 | D, source |
| Deferred revenue | $6,264 | D, source |
| Lease liabilities | $(376) | D, use |
| **Net working-capital cash effect** | **$2,470** | **D, source** |

This composition matters: the working-capital benefit is predominantly advance customer funding, not a release of ordinary inventory or receivables.

### Owner-cash diagnostic

The following is a **reported, unnormalized** bridge. The research stage identifies normalization candidates but does not select outcome assumptions.

- Common-attributable net loss: $(2,527)
- Plus D&A: $5,250
- Less cash capex: $(27,618)
- Less working-capital investment: minus $(2,470), therefore plus $2,470
- Less other identified reinvestment: $(1,210)
- **Owner cash before borrowing: $(23,635)** (D)
- Plus net borrowing: $23,377
- **Owner cash after borrowing: $(258)** (D)

Other identified reinvestment was $212 million in FY2025, $1.177 billion in 9M2026, and $179 million in 9M2025. It includes acquisitions, notes receivable, strategic investments and JV/VIE funding, but excludes purchases and sales of ordinary marketable securities. Net borrowing was proceeds less repayments: $8.430 billion in FY2025, $19.485 billion in 9M2026 and $4.538 billion in 9M2025. ([P1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), cash-flow statement; [P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), cash-flow statement.)

Equity proceeds are not included in net borrowing. CoreWeave received approximately $2.982 billion from private placements in 9M2026, helping reconcile the cash increase despite negative owner cash after borrowing.

### Filed annual history

| Fiscal year | Revenue | Operating margin | Net margin | D&A / revenue | Capex / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2022 | $15.830 S | (144.5%) D | (196.2%) D | 73.9% D | 457.4% D | (49.9%) D | 9.4% D |
| 2023 | $228.943 S | (6.3%) D | (259.3%) D | 45.1% D | 1,285.5% D | (742.8%) D | 6.6% D |
| 2024 | $1,915.426 S | 16.9% D | (45.1%) D | 45.1% D | 454.3% D | (87.6%) D | 1.6% D |
| 2025 | $5,131 S | (0.9%) D | (22.7%) D | 47.8% D | 200.9% D | (12.3%) D | 12.3% D |
| TTM Sep. 2026 | $9,886 D | — | (25.6%) D | 53.1% D | 279.4% D | (25.0%) D | 6.4% D |

Sources: [P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), consolidated statements and Note 12; [P3](https://www.sec.gov/Archives/edgar/data/1769628/000119312525058309/d899798ds1a.htm), consolidated statements and SBC table.

The 2023 working-capital source was 743% of revenue because customer advances and deferred revenue financed construction well ahead of recognized revenue. Capex ratios therefore describe a business building future capacity; they are not sustainable-margin measures.

Technology equipment is depreciated over six years. CoreWeave changed the estimated life from five years to six effective January 1, 2023, reducing 2023 depreciation expense by approximately $20 million. No material impairment was recorded in 2023–2025. The accounting life is sourced; whether it matches economic life and residual value is unresolved. ([P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Note 2, property and equipment.)

### Current company guidance

CoreWeave’s November 10, 2026 guidance was: ([P4](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/), “2026 Full-Year Financial Guidance.”)

| Guidance item | Company guidance | Classification |
|---|---:|---|
| 2026 revenue | $13.0–$13.3 billion | S, forward-looking |
| Adjusted operating income | $1.275–$1.375 billion | S, non-GAAP and forward-looking |
| Capex | $37–$39 billion | S, forward-looking |
| Q4 interest expense | $1.05–$1.15 billion | S, forward-looking |
| Year-end active power | More than 1.85 GW | S, forward-looking |
| Exit ARR | $20–$21 billion | S, forward-looking |

The company did not provide a GAAP reconciliation for adjusted operating income because it said the excluded amounts could not be predicted without unreasonable effort. This guidance is not adopted as a forecast here.

## Segments

CoreWeave reports **one operating and reportable segment**. The CEO is the chief operating decision maker, and the disclosed segment profit measure is consolidated net loss. No unallocated corporate-cost line exists outside the segment. ([P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Note 17, Segment Information.)

For context, consolidated GAAP operating income was a $46 million loss in 2025 and $324 million income in 2024, while the segment measure was a $1.167 billion and $863 million net loss, respectively. Interest and fair-value effects therefore materially separate operating income from the disclosed segment measure.

## One-offs and normalization candidates

| Period | Item | Amount | Financial-statement location | Treatment for later work |
|---|---|---:|---|---|
| 2022 | Discontinued crypto-related operations | $(0.189) net loss | Discontinued operations | Non-recurring S |
| 2022 | Fair-value loss on financial instruments | $2.884 | Other expense | Normalization candidate S |
| 2023 | Fair-value loss on financial instruments | $533.952 | Other expense | Normalization candidate S |
| 2024 | Fair-value loss on financial instruments | $755.929 | Other expense | Normalization candidate S |
| 2024 | Loss on debt extinguishment | $11.708 | Other expense | Non-recurring financing cost S |
| 2025 | Fair-value gain | $27 | Other income | Normalization candidate S |
| 2025 | Loss on debt extinguishment | $19 | Other expense / cash-flow reconciliation | Non-recurring financing cost S |
| 2025 | IPO-triggered SBC | $177 | Distributed across operating-expense lines | Expense is real dilution; timing is non-recurring S |
| 2025 | Acquisition transaction costs | $29 | G&A | Non-recurring S |
| 2025 | OBBBA tax benefit | Exact amount not separately disclosed | Income tax provision | M; cannot normalize precisely |
| 9M2026 | Fair-value gains on strategic investments | $108 | Other income | Normalization candidate S |
| 9M2026 | Foreign-exchange gain | $34 | Other income | Normalization candidate S |
| 9M2026 | Equity-method JV loss | $(77) | Other income/expense | Reinvestment-related; not automatically excluded S |

Sources: [P1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), statements, Notes 5 and 12; [P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), statements, Notes 4, 10 and 12; [P3](https://www.sec.gov/Archives/edgar/data/1769628/000119312525058309/d899798ds1a.htm), audited statements.

The 2025 warrant fair-value gain and IPO SBC occurred within the 9M2025 comparative period and therefore cancel from the TTM bridge. The precise TTM loss on debt extinguishment cannot be established from the latest comparative disclosure because it is not separately disaggregated there. No restructuring, material impairment or material settlement was disclosed in the reviewed periods.

The OBBBA disclosure is internally important: the 2026 filing says period-over-period tax expense changed because a one-time 2025 benefit reflected deductible business interest and deferred-tax effects, but it does not quantify the benefit separately. Any exact tax normalization would therefore be unsupported.

## Balance sheet, debt and excess assets

### Assets and operating-liquidity judgment

At September 30, 2026, CoreWeave reported:

- Cash: $4.122 billion S.
- Marketable securities: $62 million S.
- Restricted cash: $2.282 billion S—$1.405 billion current and $877 million noncurrent.
- Gross property and equipment: $64.554 billion S.
- Net property and equipment: $56.778 billion S.
- Operating-lease right-of-use assets: $18.922 billion S.
- Accounts receivable: $4.280 billion S.
- Deferred revenue: $10.002 billion S.
- Total assets: $91.481 billion S.
- Total liabilities: $87.456 billion S.
- Equity: $4.025 billion S.

Source: [P1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), balance sheet and Notes 3, 7 and 8.

**Minimum operating cash: $2.0 billion J.** This judgment is based on historical unrestricted cash of $1.361 billion at December 2024, $3.127 billion at December 2025 and $4.122 billion at September 2026, coupled with $23.558 billion of nine-month capex, $9.1 billion of nine-month debt service and construction obligations. It is a minimum liquidity buffer, not a forecast.

Accordingly:

- Cash plus marketable securities: $4.184 billion S.
- Less minimum operating cash: $2.000 billion J.
- **Excess cash and marketable securities: $2.184 billion D.**
- Level 3 strategic investments: $356 million S.
- **Potential excess assets including strategic investments at carrying value: $2.540 billion D.**

The $356 million of strategic investments is separately identified because carrying value may not equal realizable value. Restricted cash is excluded. Investments in operating VIEs and the data-center JV—$859 million and $57 million carrying amounts, respectively—are operating reinvestment, not excess assets.

### Debt

Debt principal totaled $47.505 billion at September 30, 2026; balance-sheet carrying value was approximately $46.873 billion after discounts and issuance costs. Recourse debt represented approximately $41.6 billion carrying value and nonrecourse debt $5.273 billion. Effective rates on major facilities ranged approximately from 7% to 15%. ([P1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), Note 10.)

| Contractual principal maturity | Amount |
|---|---:|
| Remainder of 2026 | $2,433 S |
| 2027 | $10,974 S |
| 2028 | $5,479 S |
| 2029 | $4,727 S |
| 2030 | $4,247 S |
| Thereafter | $19,645 S |
| **Total** | **$47,505 D; agrees to disclosed principal** |

The debt is frequently secured by customer contracts, equipment, data-center assets and bankruptcy-remote special-purpose entities. Covenants restrict additional debt, distributions, liens, investments and repurchases; some facilities require excess-cash prepayments. The company reported covenant compliance at September 30.

CoreWeave also had:

- $18.697 billion operating-lease liability S.
- $649 million finance-lease liability S.
- $32.954 billion undiscounted operating-lease payments S.
- $47.4 billion of payments for leases not yet commenced, expected to begin between 2026 and 2029 S.
- Approximately $2.1 billion of construction commitments S.
- Approximately $4 billion of other goods and software commitments S.

These are not added to debt principal above but remain claims on future cash.

### Shares

The best-supported valuation-date share count is:

| Component | Shares, millions | Treatment |
|---|---:|---|
| Class A outstanding, October 30 | 465.848 S | Include |
| Class B outstanding, October 30 | 90.278 S | Include; same economic interest |
| Basic outstanding | **556.126 D** |  |
| Options, September 30 | 23 S | Gross include |
| RSUs and RSAs | 31 S | Gross include |
| Warrants | 4 S | Gross include |
| **Gross diluted count excluding convertible notes** | **614.126 D** | Baseline count |

The filing also lists approximately 100 million shares underlying convertible notes as anti-dilutive. They are excluded from this count because the associated debt remains in debt. A later valuation that assumes conversion must add the relevant shares and remove the corresponding debt once, not count both claims. The count is deliberately gross rather than treasury-stock adjusted because no market quote is used and complete strike-price detail is insufficient for a quote-independent treasury calculation. ([P1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), Cover and Note 13.)

## Company investigation

### Business model

CoreWeave sells accelerated cloud infrastructure optimized for AI and other high-performance workloads. Its platform combines:

- NVIDIA GPU compute.
- CPU, storage and high-speed networking.
- Data-center power and physical infrastructure.
- Kubernetes and infrastructure-control software.
- “Mission Control” monitoring and orchestration.
- Runtime and model-development tooling.
- Weights & Biases experiment tracking and developer tools.

The business remains one segment. Cost of revenue includes facility rent, power and customer-support costs, while much server depreciation, software and engineering expense appears in technology and infrastructure. This classification means reported cost of revenue is not a full measure of the infrastructure’s economic cost. ([P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Business and Note 2.)

There are two principal selling modes:

1. **Committed capacity:** multi-year, take-or-pay arrangements for specified capacity, generally with initial terms of one to six years. Weighted-average contract length was approximately five years at year-end 2025. Revenue is generally recognized ratably as the combined infrastructure and support obligation is delivered.
2. **On-demand:** hourly consumption without the same long-duration commitment.

Committed arrangements generated more than 98%, 96% and 88% of revenue in 2025, 2024 and 2023, respectively. Historically, upfront customer payments averaged approximately 15%–25% of total contract value. Service credits, delivery delays, customer resale rights and contract modifications can reduce or defer consideration. ([P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Business, MD&A and Note 3.)

Remaining performance obligations were $132.3 billion at September 2026: 36% expected through September 2028, another 38% in months 25–48, and the balance in months 49–86. RPO is contracted revenue, not earned revenue or cash flow; it remains subject to capacity delivery, credits and other contract terms. ([P1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), Note 3.)

The principal owner-cash drivers are therefore:

- Active powered MW and deployment timing.
- Utilization and revenue per available accelerator.
- Contract price and duration.
- Service credits and delay penalties.
- Power, facility and network costs.
- GPU cost, useful life, residual value and replacement cadence.
- Customer prepayments and deferred revenue.
- Financing cost, refinancing access and debt amortization.
- Maintenance and replacement capex versus growth capex.

### Operating scale

Active power expanded from approximately 70 MW across ten data centers in 2023 to 360 MW across 32 sites in 2024, more than 850 MW across 43 sites at year-end 2025, and more than 1.7 GW across 52 sites by Q3 2026. Contracted power reached more than 4.6 GW. ([P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Business and MD&A; [P4](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/), operating highlights.)

This scale is an output, not itself a moat. The relevant barriers are the signed site/power arrangements and installed assets underneath it.

### Customers and bargaining power

Microsoft represented 67% of 2025 revenue. The two largest 2024 customers represented 77% in aggregate; the three largest 2023 customers represented 73%. ([P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), customer-concentration disclosure.)

In Q3 2026, anonymized Customer A and B represented 24% and 30% of quarterly revenue. For the nine months, they represented 33% and 26%. Four customers represented 18%, 33%, 12% and 14% of receivables at September 30. Customer letters are not stable identifiers between reporting periods, so they cannot reliably be mapped to named customers. ([P1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), Note 3.)

Disclosed named contracts include:

- OpenAI arrangements of up to $11.9 billion through October 2030 and up to another $6.5 billion through May 2031.
- Meta arrangements initially totaling $14.2 billion through December 2031 and expanded in March 2026 to up to $21 billion through December 2032.

These are maximum or committed contract values under their terms, not incremental revenue forecasts.

Large customers possess meaningful bargaining power because they can negotiate bespoke capacity, prepayment, credit and delivery terms; some are themselves major cloud providers. The $1.9 billion 2026 reclassification from deferred revenue to customer liabilities after contracts became cancellable is direct evidence that headline contracted amounts do not all have identical firmness.

### Suppliers

All GPUs currently deployed by CoreWeave are NVIDIA products, and customers frequently specify NVIDIA models. Three suppliers represented 23%, 20% and 17% of 2025 purchases; the corresponding concentrations were 46%, 16% and 14% in 2024 and 57%, 22% and 11% in 2023. CoreWeave generally purchases through orders and does not have long-term contracts guaranteeing capacity, delivery or terms. NVIDIA ultimately relies on semiconductor manufacturing partners including TSMC. ([P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Business and concentration disclosures.)

NVIDIA is also a major shareholder and commercial counterparty. CoreWeave paid or accrued approximately $326.3 million to NVIDIA in 2025 and another $59.6 million in Q1 2026 under their master agreement; NVIDIA purchased approximately $2 billion of shares in January 2026. This relationship improves access and alignment but does not establish exclusive supply. ([P5](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000191/crwv-20260422.htm), Related Person Transactions.)

### Industry and competitors

CoreWeave identifies AWS, Microsoft Azure, Google Cloud and Oracle Cloud as broad-cloud competitors and Crusoe and Lambda among specialized accelerated-cloud providers. Hyperscalers can bundle compute with databases, networking, proprietary accelerators and existing enterprise relationships; some are simultaneously CoreWeave customers. Substitution threats include customer-owned infrastructure, alternative accelerators and hyperscaler custom silicon. ([P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Competition and Risk Factors.)

Entry requires accelerator supply, sites, power, network engineering, orchestration software and large amounts of capital. Those barriers limit small entrants, but they do not exclude well-funded hyperscalers or private rivals.

A primary-source Q3 2026 economics comparison is:

| Company/segment | Q3 revenue | Operating income | Operating margin | Comparability |
|---|---:|---:|---:|---|
| CoreWeave | $3.661bn | $0.207bn | 5.7% D | Specialized AI cloud |
| AWS | $45.984bn | $17.773bn | 38.7% D | Much broader, mature platform |
| Google Cloud | $30.709bn | $11.121bn | 36.2% D | Broader cloud and software |
| Microsoft Azure | $33.165bn | Not separately disclosed | M | Broader ecosystem |
| Nebius | $0.981bn | $0.050bn | 5.1% D | Closer specialist, but quarter included non-recurring partnership revenue |

Sources: CoreWeave [P1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), income statement; Amazon [P6](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000038/amzn-20260930xex991.htm), supplemental segment table; Alphabet [P7](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), segment table; Microsoft [P8](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm), revenue by product and service; Nebius [P9](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-1.htm), financial statements.

An outside estimate placed AWS, Azure, Google Cloud, Oracle and CoreWeave at approximately 26%, 19%, 16%, 4% and 2% of broad cloud-infrastructure revenue in Q3 2026. This is a differently scoped external estimate rather than a primary-source market-share fact, and there is no reliable primary estimate of the narrower “neocloud” market. ([O1](https://www.crn.com/news/cloud/2026/cloud-market-share-q3-google-cloud-gains-as-aws-loses-ground-anthropic-and-spacex-crack-into-top-10), Q3 market-share table.)

### Unit economics and capital returns

Derived snapshot measures are:

- Q3 GAAP operating margin: $207 / $3,661 = **5.7% D**.
- Q3 annualized revenue divided by the 1,700 MW active-power floor: **no more than approximately $8.61 million per active MW D**.
- Gross PPE divided by the same floor: **no more than approximately $37.97 million per active MW D**.
- 9M2026 capex divided by the minimum 850 MW increase from year-end 2025: **no more than approximately $27.72 million per incremental MW D**.

These are not cohort economics. The PPE denominator includes construction in progress and assets supporting future deployments; quarter-end active MW is not average utilized MW; and revenue incorporates hardware mix, contracts and services. The filing does not disclose enough to calculate customer acquisition payback, lifetime gross profit, maintenance capex, accelerator-level utilization, residual value, or a mature-cohort return on invested capital.

The most consequential accounting judgment is the six-year technology-equipment life. At TTM D&A of $5.250 billion and capex of $27.618 billion, small changes in useful life, replacement cadence or residual value would materially affect both reported margins and economic owner cash.

### Management and capital allocation

Michael Intrator, co-founder, has served as CEO and chair since 2017. Co-founders Brian Venturo and Brannin McBee remain chief strategy and development officers. CFO Nitin Agrawal joined in 2024 after finance roles at Google Cloud and AWS; COO Sachin Jain previously held senior roles at Oracle, Google and Amazon. ([P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Directors and Executive Officers.)

Management’s established record is the pivot from a small crypto-oriented operator to a rapidly scaled AI cloud. The same record does not yet establish durable GAAP profitability, positive owner cash before financing or attractive lifetime returns on the deployed asset base.

Capital deployment included:

- $10.309 billion of 2025 capex and $23.558 billion in 9M2026.
- $1.029 billion consideration for Weights & Biases in May 2025, including approximately $793 million of goodwill and $208 million of identifiable intangibles.
- Approximately $348 million of other 2025 acquisition consideration.
- $1.177 billion of TTM other identified reinvestment.
- $1.058 billion for convertible-note capped calls in 9M2026.
- No ordinary common dividend or open-market common-stock repurchase program.

Weights & Biases’ post-acquisition financial contribution was described as immaterial. Approximately $29 million of transaction expense and substantial equity consideration accompanied the acquisition. The acquisition may strengthen tooling and distribution, but a measurable return has not yet been disclosed. ([P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Note 4.)

Executive annual bonuses are based substantially on discretionary qualitative assessment; 2025 named executives received 100% of target bonuses. Equity awards—primarily RSUs—are the major long-term incentive. This aligns value with equity outcomes but, without explicit return-on-capital metrics, does not directly reward owner-cash efficiency. ([P5](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000191/crwv-20260422.htm), Executive Compensation.)

### Governance, ownership and related parties

At April 15, 2026, directors and executive officers as a group controlled approximately 72.32% of voting power; Michael Intrator alone controlled approximately 38.70%. NVIDIA owned approximately 10.66% of Class A shares but 3.27% of voting power. The board is classified, the CEO is chair, and a lead independent director provides the principal independent-board counterweight. ([P5](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000191/crwv-20260422.htm), Security Ownership and Corporate Governance.)

Related-party or formerly related transactions include:

- NVIDIA commercial purchases and its $2 billion equity investment.
- Jane Street commercial payments and its approximately $1 billion April 2026 equity investment.
- A Magnetar-related refundable deposit originally totaling $230 million; the agreement carried a 12% return/breakup feature if terminated. The remaining balance was approximately $195 million at September 2026.
- Employment of a named executive’s brother in a nonexecutive role.

These transactions are disclosed, but founder voting control limits minority holders’ ability to alter the board or governance structure.

### Audit and controls

RSM was dismissed in June 2024 and Deloitte engaged. The company reported no accounting disagreements with RSM; RSM had identified insufficient qualified accounting personnel as a material weakness. ([P3](https://www.sec.gov/Archives/edgar/data/1769628/000119312525058309/d899798ds1a.htm), “Change in Independent Registered Public Accounting Firm.”)

Deloitte gave an unqualified opinion on the 2023–2025 financial statements. Its critical audit matters were revenue recognition—including service-versus-lease classification and variable consideration—and VIE consolidation. It did not audit internal control over financial reporting because the emerging-growth-company transition permitted omission of that opinion. ([P2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Auditor’s Report.)

Disclosure controls remained ineffective at September 30, 2026. Outstanding material weaknesses involved:

- IT general controls.
- Segregation of duties.
- Insufficient qualified accounting, finance and operational personnel.

No material financial-statement misstatement was identified as a result, and remediation was ongoing. The first management Section 404 assessment is expected with the 2026 10-K. ([P1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), Item 4, Controls and Procedures.)

### Litigation

A securities class action filed January 12, 2026 in the District of New Jersey alleges Exchange Act Sections 10(b) and 20(a) violations. Related derivative actions were filed in New Jersey and Delaware and were stayed or consolidated. Damages are unspecified; CoreWeave says the claims lack merit. No liability was accrued and no loss range was disclosed. ([P1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), Note 9, Commitments and Contingencies.)

The absence of an accrual is not evidence of zero exposure; the missing damages range prevents quantification.

### Regulation

- **US export controls:** The Commerce Department rescinded the prior AI Diffusion Rule in May 2025, but advanced-chip restrictions and diversion controls remain. These affect customer screening, permitted destinations and GPU deployment. ([G1](https://www.bis.gov/press-release/department-commerce-rescinds-biden-era-artificial-intelligence-diffusion-rule-strengthens-chip-related); [G2](https://www.bis.gov/media/documents/bis-guidance-may-31-2026.pdf), advanced-computing guidance.)
- **EU Data Act:** Cloud-switching obligations have applied since September 12, 2025, with switching charges scheduled to be eliminated from January 12, 2027. This directly erodes non-contractual switching friction in the EU. ([G3](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A32023R2854), Articles 23–31 and 50.)
- **EU AI Act:** General-purpose AI provisions and the broader staged implementation may create indirect compliance demands for CoreWeave customers and direct exposure where CoreWeave assumes a regulated provider role. ([G4](https://digital-strategy.ec.europa.eu/en/policies/regulatory-framework-ai), implementation timeline.)
- **Power, water and permitting:** New York launched a one-year environmental-permit moratorium for new hyperscale data centers of at least 50 MW. Pennsylvania imposed development, grid, local-approval and energy-cost commitments, and New Jersey legislation requires energy and water reporting. These rules can extend delivery schedules and raise site costs. ([G5](https://www.governor.ny.gov/news/first-statewide-moratorium-new-hyperscale-data-centers-launched-governor-kathy-hochul); [G6](https://www.pa.gov/governor/newsroom/2026-press-releases/governor-shapiro-signs-executive-order-on-data-center-developmen); [G7](https://pub.njleg.state.nj.us/Bills/2026/S3500/3379_R1.HTM).)

Approximately 89% of long-lived assets were in the United States, making state and utility rules economically significant.

## Outside evidence and contrary leads

Outside material was used to identify issues, not to set assumptions.

| Lead | Outside evidence | Primary-source check and disposition |
|---|---|---|
| Performance/reliability | SemiAnalysis’ ClusterMAX 3.0 ranked CoreWeave in its top “Platinum” group. ([O2](https://newsletter.semianalysis.com/p/clustermax-30-the-industry-standard), rankings and reliability sections.) | Supports current product merit. It does not show a price premium, unmatched cost or barrier preventing rivals from earning the same rating; therefore not a moat. |
| Debt and refinancing | Trade/news commentary highlighted rising concern about CoreWeave’s borrowing burden. ([O3](https://www.axios.com/2026/10/16/coreweave-ai-borrowing-yields), article body.) | Primary filing independently confirms $47.505bn principal, 7%–15% facility rates, $10.974bn due in 2027 and large lease commitments. Market yields and sentiment were not used. |
| GPU life | Practitioner and investor-forum discussion questions whether six-year depreciation reflects economic obsolescence. ([O4](https://www.reddit.com/r/ValueInvesting/comments/1mxevp1/coreweave_is_it_even_worth_to_to_deep_dive_on_it/), discussion thread.) | Filing confirms the six-year accounting life and 2023 extension, but neither the forum nor the filing establishes realized residual value. Remains open. |
| Execution/culture | Glassdoor showed 3.5/5 across 93 reviews, 51% recommending the employer, with lower work-life and culture scores; a separate employee-style Reddit discussion described a demanding rapid-growth environment. ([O5](https://www.glassdoor.com/Reviews/CoreWeave-Reviews-E5711823.htm); [O6](https://www.reddit.com/r/CRWV/comments/1uo6swe/).) | Self-selected and unverifiable as representative. Consistent with, but does not prove the cause of, disclosed staffing and control weaknesses. Judgment-only execution lead. |

## Competitive-advantage assessment

### Qualifying barriers

**1. Contractual switching costs and lock-in**

- **Benefit:** captive committed demand, advance funding and reduced near-term revenue volatility.
- **Barrier:** signed take-or-pay capacity contracts, upfront payments and the monetary/time cost of moving large AI workloads during their term.
- **End condition:** expiry, renegotiation, cancellation rights, delivery failure, service-credit remedies or displacement; the currently disclosed RPO schedule runs as far as approximately month 86 after September 2026.
- **Durability:** time-boxed.
- **Evidence against durability:** $1.9 billion became cancellable in 2026; customers receive credits and sometimes resale rights; customers include powerful hyperscalers; EU switching rules lower technical and contractual friction.

**2. Contracted and installed power/site access**

- **Benefit:** prospective ability to monetize capacity sooner and potentially sustain pricing when powered sites and advanced accelerators are scarce.
- **Barrier:** installed facilities, power interconnections, signed leases, permitting, and committed sites that rivals cannot simultaneously use.
- **End condition:** lease or power-contract expiry; failure to energize; hardware obsolescence; demand moving to alternative accelerators; or enough competing power entering the market.
- **Durability:** outcome-dependent. It creates an economic advantage only while scarce capacity remains valuable and CoreWeave converts it into profitable utilization.
- **Evidence against durability:** $47.4 billion of uncommenced leases and significant construction remain subject to execution; state regulation can delay energization; hyperscalers and other rivals are also investing; technology change can strand specialized assets.

### Items rejected as moats

- Current benchmark leadership is product merit, not a protected barrier.
- The 4.6 GW contracted pipeline, 52 data centers, revenue growth and RPO are results; the contracts and exclusive site/power rights underneath them are the relevant mechanisms.
- NVIDIA alignment is valuable supplier support but is nonexclusive and increases single-vendor dependence.
- Scale does not create a demonstrated lower unit cost: hyperscalers are much larger and report far higher segment margins.
- The integrated software stack and employee expertise are capability claims until they produce a measured cost, retention or performance advantage rivals cannot match.
- Liquidity, prepayments and access to debt buy time but do not create a structural funding advantage; disclosed borrowing costs indicate the opposite.
- No measurable brand price premium, customer preference, proprietary-data feedback loop, regulatory license, exclusive standard, counter-positioning barrier or protected-IP benefit was established.

## Evidence limitations that matter

- RPO does not disclose customer-level margins, capital requirements or cancellation/credit exposure.
- Customer letters cannot reliably be mapped between periods.
- No utilization, accelerator-hour pricing, power cost or gross profit by hardware cohort is disclosed.
- Growth versus maintenance/replacement capex is not disaggregated.
- No realized GPU resale or residual-value history is disclosed.
- The OBBBA tax benefit and TTM extinguishment loss cannot be quantified precisely from the comparative disclosures.
- The strategic investments are Level 3 and lack readily observable realizable values.
- Private competitors do not publish comparable audited segment economics.
- The internal-control remediation has not yet been tested through a management or auditor Section 404 opinion.

## Source register

All sources were retrieved November 15, 2026, between 01:44 and 02:02 CST.

- **P1 — CoreWeave/SEC:** [CoreWeave, Inc. Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), Cover; condensed financial statements; Notes 2, 3, 5, 7–10, 13–16; MD&A; Item 4.
- **P2 — CoreWeave/SEC:** [CoreWeave, Inc. 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Business; Risk Factors; audited statements; auditor report; Notes 2–4, 10, 12–14 and 17; Controls.
- **P3 — CoreWeave/SEC:** [CoreWeave Form S-1/A, filed March 20, 2025](https://www.sec.gov/Archives/edgar/data/1769628/000119312525058309/d899798ds1a.htm), pp. 23–24 financial summary; audited 2022–2024 statements; Notes 1, 2 and 13; pp. 258–259 auditor change.
- **P4 — CoreWeave:** [CoreWeave Reports Strong Third Quarter 2026 Results](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/), operating highlights and 2026 guidance.
- **P5 — CoreWeave/SEC:** [2026 Definitive Proxy Statement](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000191/crwv-20260422.htm), ownership, governance, executive compensation and related-person transactions.
- **P6 — Amazon/SEC:** [Amazon Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000038/amzn-20260930xex991.htm), supplemental AWS sales and operating-income table.
- **P7 — Alphabet/SEC:** [Alphabet Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), segment information, Google Cloud table.
- **P8 — Microsoft/SEC:** [Microsoft Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm), revenue by product and service and segment information.
- **P9 — Nebius/SEC:** [Nebius Q3 2026 financial results](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-1.htm), operating highlights and condensed statements.
- **G1–G2 — US Bureau of Industry and Security:** [AI Diffusion Rule rescission](https://www.bis.gov/press-release/department-commerce-rescinds-biden-era-artificial-intelligence-diffusion-rule-strengthens-chip-related) and [May 31, 2026 advanced-chip guidance](https://www.bis.gov/media/documents/bis-guidance-may-31-2026.pdf).
- **G3 — European Union:** [Regulation (EU) 2023/2854, Data Act](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A32023R2854), Articles 23–31 and 50.
- **G4 — European Commission:** [AI Act regulatory framework and implementation timeline](https://digital-strategy.ec.europa.eu/en/policies/regulatory-framework-ai).
- **G5 — New York Governor:** [Statewide moratorium on new hyperscale data centers](https://www.governor.ny.gov/news/first-statewide-moratorium-new-hyperscale-data-centers-launched-governor-kathy-hochul), July 14, 2026.
- **G6 — Pennsylvania Governor:** [Executive order on data-center development](https://www.pa.gov/governor/newsroom/2026-press-releases/governor-shapiro-signs-executive-order-on-data-center-developmen), August 18, 2026.
- **G7 — New Jersey Legislature:** [Senate Bill 3379](https://pub.njleg.state.nj.us/Bills/2026/S3500/3379_R1.HTM), energy and water reporting provisions.
- **O1 — CRN/Synergy Research:** [Cloud Market Share Q3 2026](https://www.crn.com/news/cloud/2026/cloud-market-share-q3-google-cloud-gains-as-aws-loses-ground-anthropic-and-spacex-crack-into-top-10), market-share table.
- **O2 — SemiAnalysis:** [ClusterMAX 3.0](https://newsletter.semianalysis.com/p/clustermax-30-the-industry-standard), rankings and reliability sections.
- **O3 — Axios:** [CoreWeave AI borrowing yields](https://www.axios.com/2026/10/16/coreweave-ai-borrowing-yields), financing discussion.
- **O4 — Reddit / r/ValueInvesting:** [CoreWeave depreciation and asset-life discussion](https://www.reddit.com/r/ValueInvesting/comments/1mxevp1/coreweave_is_it_even_worth_to_to_deep_dive_on_it/).
- **O5 — Glassdoor:** [CoreWeave employee reviews](https://www.glassdoor.com/Reviews/CoreWeave-Reviews-E5711823.htm), displayed aggregate ratings.
- **O6 — Reddit / r/CRWV:** [Workload and culture discussion](https://www.reddit.com/r/CRWV/comments/1uo6swe/).

## Required closing tables

### Baseline

| Line | Latest fiscal year: FY2025 | Current year-to-date: 9M2026 | Prior-year year-to-date: 9M2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $5,131 S | $8,314 S | $3,559 S | **$9,886 D** |
| Consolidated net income/(loss) | $(1,167) S | $(2,075) S | $(715) S | **$(2,527) D** |
| Net income/(loss) attributable to common, basic | $(1,196) S | $(2,075) S | $(744) S | **$(2,527) D** |
| D&A | $2,454 S | $4,429 S | $1,633 S | **$5,250 D** |
| Cash capex | $10,309 S | $23,558 S | $6,249 S | **$27,618 D** |
| Working-capital investment; positive is cash use | $(632) S | $(1,623) S | $215 S | **$(2,470) D** |
| SBC expense | $630 S | $478 S | $473 S | **$635 D** |
| Debt issuance | $11,829 S | $27,048 S | $7,517 S | **$31,360 D** |
| Debt repayments | $3,399 S | $7,563 S | $2,979 S | **$7,983 D** |
| Net borrowing | $8,430 D | $19,485 D | $4,538 D | **$23,377 D** |
| Other identified reinvestment | $212 D | $1,177 D | $179 D | **$1,210 D** |
| Reported owner cash before borrowing | — | — | — | **$(23,635) D** |
| Reported owner cash after borrowing | — | — | — | **$(258) D** |

### Segments

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| CoreWeave single reportable segment | $5,131 S | $1,915 S | $(1,167) S consolidated net-loss segment measure; GAAP operating loss $(46) S | $(863) S consolidated net-loss segment measure; GAAP operating income $324 S |
| Unallocated costs | None separately reported | None separately reported | Not applicable | Not applicable |

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Committed capacity contracts | Whole company | Switching costs and lock-in | Captive contracted demand, customer funding and lower near-term churn | Signed take-or-pay terms, upfront payments, workload-migration time and monetary cost | Individual contract expiry, cancellation or renegotiation; delivery failure, credits, resale or displacement; disclosed RPO extends to approximately month 86 | **Time-boxed** |
| Installed and contractually controlled power/site capacity | Whole company | Cornered resource | Prospective faster delivery and potential pricing benefit while powered AI capacity is scarce | Installed facilities plus exclusive site, power, lease and interconnection rights that rivals cannot use simultaneously | Lease/power expiry, energization failure, rival capacity, regulation, hardware obsolescence or demand substitution | **Outcome-dependent**: benefit exists only while scarce capacity converts to profitable utilization |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| ClusterMAX performance and reliability ranking | Product merit; rivals can attain the same rating and no protected price premium was shown | Customer retention and execution evidence |
| 4.6 GW contracted power, 52 data centers and rapid revenue growth | Result mistaken for cause | Operating scale; underlying site/power rights assessed separately |
| $132.3bn RPO and high committed-revenue share | Result mistaken for cause | Contracted demand and funding; contractual lock-in assessed separately |
| NVIDIA relationship and ownership | Support rivals can obtain; nonexclusive and creates supplier dependence | Supplier availability, execution and concentration risk |
| Integrated software platform and W&B | Capability/product merit without evidenced unmatched cost, retention or network effect | Operating execution and acquisition-return analysis |
| Talent, culture and management | Capability claim without a demonstrated result rivals cannot match | Execution and governance |
| Large capex budget and access to debt | Support rivals can obtain; disclosed rates do not show cheaper funding | Funding capacity and refinancing risk |
| Customer prepayments and liquidity | Cushion, not a barrier | Working capital and financing |
| Geographic/data-center breadth | Cushion/diversification | Delivery resilience and regulatory exposure |
| First-mover speed in specialized AI cloud | Head start | Outcome probability only if later evidence shows it persists |
| Patents, trade secrets and know-how generally | No disclosed issued portfolio or measured protected economic benefit | Legal risk and capability; nowhere in terminal return absent evidence |
| AI market growth and power scarcity | Market opportunity that attracts entry | Industry demand and later outcome analysis |
| Security certifications and customer trust | Product requirement; no measured premium or preference | Customer qualification and execution |
| Multi-class founder control | Governance mechanism, not customer or cost advantage | Governance discount/risk |
| Broad-cloud competitors’ slower specialization | Rival weakness/head start | Competitive risk, not terminal moat |
| Revenue recurrence | Cushion/result; recurrence follows contracts rather than an independent barrier | Contract quality and working capital |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How much of RPO is firm, profitable and deliverable on schedule? | $132.3bn RPO, but service credits, delays, resale provisions and a $1.9bn cancellability reclassification show heterogeneous firmness. [P1], Note 3. | Customer-level RPO by cancellation right, required capex, delivery date and gross margin; subsequent delivery/credit history. |
| What does a mature data-center/GPU cohort earn after all capital costs? | Q3 operating margin was 5.7%, but capex was 279.4% of TTM revenue and D&A 53.1%. No cohort disclosure. [P1], statements and PPE note. | Revenue, utilization, power cost, maintenance capex, replacement capex and residual proceeds by commissioning cohort. |
| Is the six-year GPU life economically valid? | Six-year accounting life; 2023 extension reduced D&A by $20m. No material impairment or realized residual-value data. [P2], Note 2. | Fleet retirement ages, resale proceeds, impairment tests and performance/pricing by GPU generation. |
| How durable is customer diversification? | Microsoft was 67% of 2025 revenue; two customers remained 54% of Q3 2026 revenue. [P2] and [P1], concentration disclosures. | Named-customer revenue, renewal and margin disclosures over several reporting periods. |
| Can 2027 maturities be refinanced without further dilution or expensive concessions? | $10.974bn principal due in 2027; facility rates approximately 7%–15%; covenants and excess-cash sweeps apply. [P1], Note 10. | Executed refinancing terms, prepayment receipts, free cash before borrowing and collateral coverage. |
| How much of the 4.6 GW contracted pipeline will energize on time and on budget? | More than 1.7 GW active versus more than 4.6 GW contracted; $47.4bn of uncommenced leases plus regulatory/permitting constraints. [P1], lease note; [P4]; [G5–G7]. | Site-by-site energization milestones, utility interconnection status, committed customer demand and total completed cost. |
| Does performance leadership produce pricing or retention after contracts expire? | ClusterMAX supports current technical merit, but no price-premium or post-expiry retention metric is disclosed. [O2]; [P2]. | Comparable workload pricing, renewal rates, migration rates and gross margin versus alternatives. |
| Will controls be remediated as complexity rises? | Disclosure controls remained ineffective because of ITGC, staffing and segregation weaknesses. [P1], Item 4. | Clean 2026 management assessment, auditor ICFR opinion and absence of subsequent restatement. |
| What value is realizable from strategic investments? | $356m Level 3 carrying value with limited observable pricing. [P1], Note 5. | Liquidity events, third-party financing rounds or audited fair-value evidence. |
| What is the quantifiable litigation exposure? | Securities and derivative actions are pending; no accrual or estimable range. [P1], Note 9. | Dismissal, settlement, court ruling or a disclosed probable-loss range. |