# CoreWeave, Inc. (Nasdaq: CRWV) — Research Stage

**Valuation date:** November 24, 2026, read from PowerShell `Get-Date` in America/Chicago.  
**Reporting currency:** U.S. dollars. No foreign-currency translation is required.  
**Units:** USD millions unless stated otherwise. Parentheses indicate losses or cash outflows.  
**Evidence labels:** **S** = sourced; **D** = derived from sourced inputs; **J** = judgment.

## Source register

All sources were retrieved November 24, 2026.

- **S1:** U.S. SEC, CoreWeave, Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), filed November 12, 2026. Exact locations used: cover p. 1; financial statements pp. 6–12; Notes 2, 5, 8–10 and 13, pp. 15–31 and 43–45; MD&A pp. 46–54; controls pp. 55–57; litigation Note 9 p. 29; Risk Factors pp. 64–110.
- **S2:** U.S. SEC, CoreWeave, Inc., [Form 10-K for the fiscal year ended December 31, 2025](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm). Exact locations used: Business pp. 5–12; Risk Factors pp. 13–54; MD&A pp. 67–75; audited financial statements pp. 84–89; Notes 1, 4–6 and 10–12, pp. 90–126.
- **S3:** U.S. SEC, CoreWeave, Inc., [2026 Definitive Proxy Statement](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000191/crwv-20260422.htm), filed April 22, 2026. Exact locations used: directors pp. 3–9; executive officers p. 24; compensation pp. 29–41; security ownership pp. 51–54.
- **S4:** U.S. SEC, CoreWeave, Inc., [Exhibit 99.1, “CoreWeave Reports Strong Third Quarter 2026 Results”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm), November 10, 2026. Exact locations: financial highlights, backlog definition, operating highlights and outlook.
- **S5:** U.S. SEC, CoreWeave, Inc., [Exhibit 99.2, September 2026 investor presentation](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000429/crwv2026convertpresentat.htm), especially slides 7, 10, 28–30 and 32–34.
- **S6:** U.S. SEC, CoreWeave, Inc., [Form S-1/A](https://www.sec.gov/Archives/edgar/data/1769628/000119312525058309/d899798ds1a.htm), filed March 20, 2025, “Our Market Opportunity,” pp. 11 and 144.
- **C1:** Reproducible decimal-arithmetic file: [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261125T035123Z-60d6/workings/01-research-baseline.ps1). It checks `5 + 8 − 3 = 10` before calculating the TTM figures.

## Security being valued

The legal issuer is **CoreWeave, Inc.**, a Delaware corporation. The security to value is its **Class A common stock**, ticker **CRWV**, listed on the Nasdaq Stock Market. This is the company’s U.S. exchange-listed security, not an ADR or ADS. Class A carries one vote per share. Class B has identical dividend and liquidation economics but ten votes and converts one-for-one into Class A; Class C has no votes and none was outstanding at the latest reported date. Therefore enterprise value must be divided over both outstanding Class A and Class B economic interests. (S1, cover p. 1 and Note 13 p. 43.)

As of October 30, 2026, the latest company-wide count was:

- Class A: **465.847732 million** (**S**).
- Class B: **90.277992 million** (**S**).
- Basic economic shares: **556.125724 million** (**D**).
- Potential shares excluded from GAAP diluted EPS at September 30 because of the loss: **100 million** from convertible notes, **23 million** options, **31 million** RSUs/RSAs and **4 million** warrants (**S**).
- Fully diluted potential count: **714.125724 million** (**D**).
- Excluding convertible-note shares but including equity awards and warrants: **614.125724 million** (**D**).

The Q3 GAAP diluted weighted-average count of 559 million is neither a current share count nor an economically fully diluted denominator. The valuation should use one of two internally consistent treatments:

1. Use approximately **714.1 million shares** and remove convertible debt assumed converted, including the effects of the capped-call instruments; or
2. Keep convertible debt in enterprise value and begin from approximately **614.1 million equity-award-diluted shares**, applying a treasury-stock treatment to options and warrants.

Using 714.1 million shares while retaining all convertible debt would double-count the same claim. The 35 million-share ATM authorization is future issuance capacity, not current dilution: no ATM shares had been sold through September 30. (S1, cover p. 1; Notes 10 and 13, pp. 30–45; MD&A pp. 53–54.)

## Financial baseline and calculation method

TTM figures cover the twelve months ended September 30, 2026 and use:

> FY2025 + nine months ended September 30, 2026 − nine months ended September 30, 2025.

Working-capital investment is defined as the negative of the cash-flow-statement effects of accounts receivable, prepaid/other operating assets, accounts payable/accruals and deferred revenue. A negative investment therefore means working capital supplied cash. Lease-liability changes are excluded because they are financing/debt-like rather than ordinary working capital.

The main observations are:

- TTM revenue was **$9.886 billion** (**D**), but TTM operating income was **$(76) million** and net income was **$(2.527) billion** (**D**). TTM operating margin was **(0.77)%** and net margin **(25.56)%**.
- TTM D&A was **$5.250 billion**, equal to **53.11% of revenue**, and cash capex was **$27.618 billion**, equal to **279.36% of revenue** (**D**). This is an asset-heavy economic model even though the product is sold as cloud software and services.
- TTM operating cash flow was **$7.197 billion**, but **$2.846 billion** came from the defined working-capital source, mainly customer prepayments and deferred revenue. Cash flow before acquisitions but after capex was **$(20.421) billion** (**D**).
- Revenue grew from $229 million in 2023 to $1.915 billion in 2024 and $5.131 billion in 2025. The corresponding annual growth rates were approximately **736%** and **168%** (**D**). Nine-month 2026 revenue was 134% above the comparable 2025 period (**D**). These rates establish rapid historical scaling, not a sustainable future rate. (S1, financial statements pp. 7 and 12; S2, MD&A pp. 67–75 and financial statements pp. 84–89.)

### Reinvestment not visible in ordinary capex

Cash capex includes purchases of property and equipment and capitalized internal-use software, but software additions are not separately disclosed. Gross software property increased from **$140 million** at December 2024 to **$802 million** at December 2025 and **$904 million** at September 2026; those balance changes are not equivalent to cash additions because they also reflect acquisitions, capitalization and amortization. R&D remains expensed and was $21 million, $56 million and $352 million in 2023–2025 and $484 million TTM. (S1, Note 5 and Note 1, pp. 21–23; S2, Notes 1 and 5, pp. 94–95 and 107–108.)

CoreWeave bought Weights & Biases in May 2025 for **$1.029 billion**: $96 million cash, $929 million stock/RSAs and $4 million replacement RSUs. Purchase accounting assigned $208 million to identifiable intangibles and $793 million to goodwill. Other 2025 acquisitions cost **$348 million**, consisting of $81 million cash, $80 million stock, $167 million convertible promissory notes and $20 million contingent consideration. Cash-flow-statement acquisition outflow, net of acquired cash, was $108 million. These purchase-price components must not be added together again as separate reinvestment. (S2, Note 4, pp. 105–107.)

## One-offs and normalization

The following items distort period comparisons:

- **IPO-triggered SBC:** 2025 included **$177 million** of expense, net of $17 million capitalized, when the IPO satisfied a liquidity-event vesting condition. This is a discrete event, while the remaining SBC is an ongoing labor cost. (S2, Note 1 p. 90 and Note 11 pp. 123–125.)
- **Weights & Biases transaction costs:** **$29 million** was expensed in G&A in 2025. Additional post-acquisition retention compensation is recurring over its vesting period and should not automatically be removed. (S2, Note 4 pp. 105–107.)
- An illustrative 2025 operating-income normalization is therefore reported operating loss of **$(46) million + $177 million + $29 million = $160 million** (**D/J**). It is deliberately narrower than management’s non-GAAP adjustments and does not remove ordinary SBC, D&A or ongoing integration costs.
- **Fair-value remeasurement:** below operating income, CoreWeave reported a $27 million gain in 2025, versus losses of $756 million in 2024 and $534 million in 2023. These related principally to pre-IPO derivative and warrant liabilities. Management states that the relevant instruments were settled or no longer require recurring remeasurement. TTM fair-value gain/loss calculated from the statements is zero. (S2, MD&A pp. 68–74.)
- **Debt extinguishment:** cash-flow reconciliation reported losses of $19 million in 2025 and $12 million in 2024. These are financing normalization candidates, not operating adjustments. (S2, cash-flow statement p. 89.)
- **Taxes:** the 2025 tax benefit included a one-time effect from enactment of the One Big Beautiful Bill Act, while U.S. deferred tax assets retain a valuation allowance. Tax benefits should not be extrapolated mechanically. (S1, Note 12 pp. 42–43; S2, Note 12 pp. 126–129.)
- **Useful-life change:** effective January 2023, the estimated life of data-center computing equipment increased from five to six years, reducing 2023 expense by $20 million and raising EPS by $0.10. This is an accounting estimate, not evidence that technological replacement cost fell. (S2, Note 1 pp. 94–95.)

No adjustment should remove the core D&A, interest or ordinary SBC simply because management’s adjusted EBITDA excludes them.

## Capital structure and contractual obligations

At September 30, 2026:

- Gross future debt principal was **$47.505 billion** (**S**).
- Net carrying debt was **$46.873 billion**: $41.600 billion recourse and $5.273 billion non-recourse (**S**).
- Cash was $4.122 billion and marketable securities $62 million. Restricted cash of approximately $2.282 billion is not freely available and is not netted from debt.
- Gross debt less unrestricted cash and marketable securities was **$43.321 billion** (**D**).
- TTM net interest expense was **$2.410 billion** (**D**), more than the absolute amount of TTM operating income.
- Reported liquidity was **$9.837 billion**, comprising $4.122 billion cash, $62 million marketable securities and $5.653 billion availability under existing facilities. Availability is additional borrowing capacity, not cash or net debt reduction. (S1, balance sheet p. 6, Note 10 pp. 30–39 and MD&A pp. 51–54.)

| Debt principal maturity | USD millions |
|---|---:|
| Remainder of 2026 | 2,433 |
| 2027 | 10,974 |
| 2028 | 5,479 |
| 2029 | 4,727 |
| 2030 | 4,247 |
| Thereafter | 19,645 |
| **Total** | **47,505** |

The schedule contains term loans, senior notes, three convertible-note series, a revolver, OEM/software financing and other secured arrangements. Effective rates shown in the filing range from approximately 2% on convertibles to 15% on DDTL 1.0. The large 2027 maturity requirement makes refinancing terms and the timing of customer cash receipts material. CoreWeave was in covenant compliance at September 30. (S1, Note 10 pp. 30–39.)

Recognized operating-lease liabilities were **$18.697 billion** and finance-lease liabilities **$649 million**. Gross debt plus recognized lease liabilities was therefore **$66.851 billion** (**D**). Undiscounted recognized lease payments were $32.954 billion operating and $822 million finance. (S1, Note 8 pp. 25–27.)

Additional obligations outside that $66.851 billion include:

- **$47.4 billion** of undiscounted leases not yet commenced, scheduled to commence during 2026–2029 with seven- to seventeen-year terms.
- A separate site with up to **$16.9 billion** of contractual rent over sixteen years, dependent on construction costs and delivery of 453 MW.
- Other variable construction-based leases covering 354 MW of undelivered power.
- Approximately **$4 billion** of other binding commitments, mainly technology equipment, software and services.
- $188 million–$817 million of estimated equipment commitments for leased premises.

These are not all debt today, but they are claims on future project economics and should be scenario-matched to the contracted revenue and capacity they support. (S1, Note 8 pp. 26–27 and MD&A pp. 53–54.)

## How the business works

CoreWeave reports one operating and reportable segment. It sells access to an AI-oriented cloud stack comprising:

- GPU compute and associated servers;
- high-bandwidth networking;
- object, file and local-tier storage;
- bare-metal and workload orchestration;
- CoreWeave Mission Control for fleet management, observability and security;
- runtime acceleration for training and inference; and
- model-development, evaluation and monitoring tools, including acquired Weights & Biases capabilities.

Customers are AI laboratories, technology companies and enterprises. Revenue is earned through committed contracts and on-demand usage. Committed contracts generally last one to six years, provide specified capacity and are usually take-or-pay; on-demand customers are billed by actual usage. Customers do not take possession of the hardware or software. (S1, MD&A pp. 46–47; S2, Business pp. 5–10 and Note 2 pp. 98–100.)

Revenue recognized from customer commitments represented **98%** of revenue in both the three- and nine-month periods ended September 2026 and 2025. Consequently, current revenue is driven less by short-term utilization than by:

1. signed capacity and price;
2. whether data centers, power, GPUs and networking are delivered on schedule;
3. the start dates and ramp of contracted deployments;
4. service availability and customer-credit adjustments; and
5. renewal pricing after the contracted term.

On-demand usage currently contributes only a small share. (S1, Note 2 pp. 15–16.)

### Capacity and operating drivers

Active power grew from approximately 70 MW across 10 data centers at year-end 2023, to 360 MW across 32 in 2024, and more than 850 MW across 43 in 2025. By Q3 2026, management reported more than **1.7 GW** active and more than **4.6 GW** contracted, including over 1.3 GW internationally. Contracted power is not equivalent to operating capacity: much remains dependent on utility, data-center and financing delivery. (S2, Business p. 5; S4, operating highlights.)

RPO increased from **$15.1 billion** at year-end 2024 to **$60.7 billion** at year-end 2025. At September 2026, GAAP unsatisfied RPO was **$132.3 billion**: management expected 36% within 24 months, 38% during months 25–48 and the remainder during months 49–86. The filing’s variable-consideration adjustment includes possible availability credits, delivery delays and capacity CoreWeave may resell. (S1, Note 2 pp. 15–16; S2, Business p. 5.)

The Q3 release separately calls revenue backlog **$132.5 billion** because backlog includes GAAP RPO plus other amounts management estimates will be recognized under committed contracts. The $0.2 billion difference is definitional and is not reconciled further. During Q3, $1.9 billion of beginning deferred revenue was reclassified to customer liabilities when contracts became cancellable, illustrating why neither backlog nor customer prepayments are unconditional revenue. (S1, Note 2 pp. 15–16; S4, backlog footnote.)

### Unit economics and costs

CoreWeave does not disclose customer-level revenue, profitability, utilization, GPU counts, capex per MW or mature-cohort returns. The closest disclosed unit measure is management’s September presentation, which reported approximately **$40 million of annualized revenue per MW** for recently signed three- to six-month contracts and said Q2-signed contracts carried expected contribution margins 5–10 percentage points, or about 25%, above recent quarters. The same presentation illustrated a mid-20% stabilized contribution margin. These are management-selected, forward-looking, non-GAAP unit claims, not observed company-wide economics. (S5, slides 7 and 29.)

Audited/GAAP economics provide the necessary counterweight:

- Q3 revenue was $3.661 billion and operating income $207 million, a 6% margin.
- TTM operating margin was negative 0.77%.
- TTM D&A was 53.11% of revenue.
- TTM cash capex was 279.36% of revenue.
- Q3 adjusted EBITDA margin was 62%, chiefly because adjusted EBITDA excludes the D&A arising from the GPU and data-center assets that produce revenue.

Cost of revenue includes facilities, rent, utilities, some D&A and data-center personnel. Technology and infrastructure includes most server, networking and internally developed software D&A, R&D personnel and infrastructure maintenance. Gross margin therefore cannot be read from cost of revenue alone. (S1, MD&A pp. 46–50; S4, financial highlights.)

## Customers, suppliers and competition

### Customers

Microsoft supplied **67% of 2025 revenue**. Concentration improved but remained high in Q3 2026: the two largest customers supplied 30% and 24% of quarterly revenue, while the two largest supplied 33% and 26% of nine-month revenue. The filing warns that anonymized customer letters can represent different customers in different periods. Four customers represented 18%, 33%, 12% and 14% of receivables at September 2026. (S1, Note 2 pp. 15–16; S2, Risk Factors pp. 18–20.)

Named future commitments include up to **$6.5 billion from OpenAI through May 31, 2031** and up to **$21 billion from Meta through 2032**. These contracts diversify the named customer base but also make the economics of a few deployments material to enterprise value. (S1, Risk Factors pp. 64–66.)

Contracted capacity creates near-term visibility and switching friction, but large customers have bargaining power, can split workloads among clouds, develop internal infrastructure or compete directly. CoreWeave’s filing specifically identifies some customers as competitors.

### Suppliers

All GPUs in CoreWeave infrastructure were NVIDIA GPUs because current contracts specify them. The three largest suppliers provided **23%, 20% and 17%** of 2025 purchases—60% combined (**D**). CoreWeave states that component suppliers generally operate under individual purchase orders and that it has no long-term supplier contracts guaranteeing capacity or payment terms. NVIDIA bought approximately $2 billion of CoreWeave stock in January 2026, but NVIDIA also supplies competitors. The relationship supports access and technical coordination; it is not disclosed as exclusive. (S2, Risk Factors pp. 13–15; S1, MD&A p. 53.)

The supplier structure leaves CoreWeave exposed to NVIDIA product cycles, semiconductor fabrication capacity, export controls, tariffs and Taiwan-related disruption. It also limits CoreWeave’s ability to differentiate solely through hardware.

### Industry and competitive position

The only quantified market-size estimate in the filings is a Bloomberg Intelligence estimate repeated in the S-1/A: AI inference/fine-tuning, workload monitoring and training infrastructure was estimated to grow from approximately **$79 billion in 2023 to $399 billion in 2028**, a 38% CAGR. That estimate is broad: it includes servers, storage, compute, cloud workloads, networking, licensing and monitoring. It is therefore not a clean estimate of CoreWeave’s directly addressable cloud revenue and is not a company market-share measure. (S6, “Our Market Opportunity,” pp. 11 and 144.)

CoreWeave identifies AWS, Google Cloud, Microsoft Azure and Oracle as major general-purpose cloud competitors. These rivals possess broader products, distribution, customer relationships, lower financing costs and the ability to bundle services. Specialized providers and new entrants add pricing pressure, while customers and suppliers may also compete. CoreWeave does not disclose a reliable market share, so capacity size and revenue growth should not be presented as market share. (S2, Risk Factors pp. 24–26.)

CoreWeave’s stated differentiation is rapid deployment of new NVIDIA generations, an integrated AI-specific network/storage/orchestration stack and willingness to build specialized clusters. Evidence establishes product positioning and execution speed, but not yet persistent pricing power or superior returns after full depreciation and financing costs.

## Management and governance

Michael Intrator is co-founder, CEO, president and board chair. Brian Venturo is co-founder, chief strategy officer and a director; Brannin McBee is co-founder and chief development officer. Nitin Agrawal is CFO and treasurer. Other executive roles include chief revenue, product and engineering, operations, and legal. Intrator’s pre-CoreWeave background included managing energy and natural-gas investments. (S3, pp. 3–9 and 24–26.)

Following Jack Cogen’s 2026 departure, the disclosed board consisted of five members, three independent. Glenn Hutchins serves as lead independent director, but the CEO also chairs the board. (S3, pp. 3–9.)

At April 15, 2026, executive officers and directors as a group controlled **72.32% of voting power**. Class B carries ten votes per share; all outstanding Class B was held collectively by the co-founders at September 30. The Class B super-vote automatically sunsets no later than May 31, 2032, or earlier following specified events. This control facilitates long-horizon execution but limits outside owners’ influence and can impede a change of control. (S3, pp. 51–54; S1, Risk Factors pp. 104–108.)

The 2025 compensation program used salary, a corporate-performance cash bonus and four-year RSUs. The compensation committee awarded executives 100% of target bonuses based on its assessment of company performance. The proxy does not disclose a direct return-on-invested-capital or free-cash-flow hurdle for those bonuses. **Judgment:** large founder ownership provides economic alignment, but subjective performance assessment, revenue growth and time-vested RSUs may not by themselves restrain capital-intensive growth. (S3, pp. 29–41.)

## Legal, regulatory and control matters

- A January 2026 putative securities class action alleges false or misleading statements under Exchange Act Sections 10(b) and 20(a) and Rule 10b-5. Related derivative actions were consolidated or stayed pending the securities case. Damages are unspecified, no loss range was estimable and no accrual was recorded. CoreWeave considers the claims meritless. That is management’s position, not an independent merits assessment. (S1, Note 9 p. 29.)
- Disclosure controls were ineffective at September 30, 2026 because of continuing material weaknesses involving IT general controls, segregation of duties and insufficient qualified finance/accounting personnel. Management said the deficiencies had not produced an identified material misstatement and described remediation in progress. (S1, Item 4, pp. 55–57.)
- Export controls, sanctions, tariffs and semiconductor restrictions can affect GPU availability and the markets CoreWeave can serve. Data-center construction also depends on utilities, grid interconnection, zoning, environmental permits and third-party landlords. Current compliance costs were not historically material, but the company identifies power, energy policy and permitting as areas capable of requiring material investment or operational change. (S1, Risk Factors pp. 93–110; S2, Business p. 12 and Risk Factors pp. 13–17.)
- Customer data, cybersecurity, privacy and AI regulation could add compliance cost or impair customer trust. No disclosed regulatory license creates an exclusive right to operate, so regulation is presently more risk than moat.

## Moat judgment

No candidate moat is sufficiently evidenced as **structural** today. The existing contract book creates a real but finite customer-captivity barrier. Power positions, deployment know-how, financing scale and NVIDIA coordination may protect economics in some outcomes, but their value depends on capacity arriving on time, customer renewals, hardware relevance and returns exceeding financing and replacement costs.

The evidence argues against treating market growth, headline backlog, GPU spending or current scale as moats by themselves:

- Contract value is subject to delivery, service and credit conditions.
- Much contracted power is not active.
- Hyperscalers have greater financial and distribution resources.
- Hardware is sourced from a shared supplier.
- TTM operating returns remain below the capital and financing burden.
- Customer- and cohort-level returns are not disclosed.

## Required closing tables

**Table conventions:** financial amounts are USD millions; negative working-capital investment is a cash source. Baseline sources are S1 financial statements pp. 6–12 and S2 financial statements pp. 84–89 unless otherwise noted.

| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |
|---|---:|---:|---:|---:|
| Period | 12 months ended Sep. 30, 2026 | FY2025 | FY2024 | FY2023 |
| Revenue | 9,886 **D** | 5,131 **S** | 1,915 **S** | 229 **S** |
| Operating income (loss) | (76) **D** | (46) **S** | 324 **S** | (14) **S** |
| Net income (loss) | (2,527) **D** | (1,167) **S** | (863) **S** | (594) **S** |
| Depreciation and amortization | 5,250 **D** | 2,454 **S** | 863 **S** | 103 **S** |
| Cash capex, including capitalized internal-use software | 27,618 **D** | 10,309 **S** | 8,702 **S** | 2,943 **S** |
| Working-capital investment; negative = cash source | (2,846) **D** | (894) **D** | (1,766) **D** | (1,712) **D** |
| Stock-based compensation expense | 635 **D** | 630 **S** | 31 **S** | 15 **S** |
| Expensed R&D | 484 **D** | 352 **S** | 56 **S** | 21 **S** |
| Cash business acquisitions, net of cash acquired | 52 **D** | 108 **S** | — **S** | — **S** |
| Other investing cash use, excluding capex, acquisitions and marketable securities | 1,141 **D** | 14 **S** | 50 **S** | 39 **S** |
| Cash from operations | 7,197 **D** | 3,058 **S** | 2,749 **S** | 1,833 **S** |
| Cash flow from operations less cash capex | (20,421) **D** | (7,251) **D** | (5,953) **D** | (1,110) **D** |
| Capitalized internal-use software additions | Not separately disclosed; included in capex | Not separately disclosed; gross software balance $802 | Not separately disclosed; gross software balance $140 | Not separately disclosed |
| Bought intangibles | Not separately determinable; acquisition accounting rather than additive cash capex | W&B identifiable intangibles $208 **S**; other acquisitions not separately allocated | Not material/disclosed separately | Not material/disclosed separately |
| Reported fair-value gain (loss), below operating income | — **D** | 27 **S** | (756) **S** | (534) **S** |
| Illustrative normalized operating income | No discrete adjustment applied | 160 **D/J**: (46) + 177 IPO SBC + 29 transaction costs | 324 reported; no adjustment established | (14) reported; 2023 useful-life change reduced expense by 20 |
| Current fully diluted potential shares, millions | 714.126 **D**, based on Oct. 30 basic count plus Sep. 30 potential securities | — | — | — |

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| CoreWeave Cloud — the sole reportable segment | GPU compute, networking, storage, infrastructure control, Mission Control, runtime acceleration and model-development software. Revenue is principally ratable take-or-pay committed capacity, with a small on-demand component. | 5,131 **S** | 1,915 **S** | (46) **S**; consolidated operating result because CODM formally uses consolidated net loss as segment profit/loss |
| Unallocated costs | None separately reported. Corporate, sales, R&D, infrastructure and administrative costs are included in the single segment. | — | — | — |

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Existing take-or-pay contracts and integrated workloads | Whole company | Customer captivity | Protects booked revenue, supports customer prepayments and can finance deployment assets | Multi-year committed capacity, workload migration effort, validated production environments and customer-specific deployments | Contract expiry, cancellation rights, service/delivery failure, customer insolvency, migration to internal or competing capacity, or materially lower renewal prices | Time-boxed |
| Contracted power, sites and grid positions | Whole company | Scarce resources and know-how | Provides the physical ability to deploy dense AI capacity where power and interconnection are constrained | Long-lead power, land, cooling, utility interconnection, permits and data-center construction | Failure to energize sites, excess industry capacity, regulatory restriction, uneconomic lease terms or insufficient customer demand | Outcome-dependent |
| AI-cluster deployment and orchestration experience | Whole company | Scarce resources and know-how | May reduce deployment time, improve reliability/utilization and support early use of new GPU generations | Accumulated operating data, engineering integration across compute/network/storage and fleet-management software | Hyperscalers or specialists match performance, open standards reduce differentiation, key staff leave, or new architectures obsolete the stack | Outcome-dependent |
| Contract-backed asset financing and deployment scale | Whole company | Cost and scale | Can match asset amortization with contracted cash flows and spread platform engineering across a larger installed base | Lender relationships, contracted counterparties, repeatable financing structures and purchasing volume | Financing costs remain above operating returns, refinancing fails, customer credit weakens or larger hyperscalers exploit lower capital costs | Outcome-dependent |
| NVIDIA technical and ownership relationship | Whole company | Strategic position | Supports technical coordination, early deployment credibility and access discussions | Current customer specifications, engineering collaboration and NVIDIA’s equity ownership | NVIDIA allocates equivalent supply to rivals, no capacity is guaranteed, customers adopt other accelerators, or supplier dependence outweighs access benefits | Outcome-dependent |

| Question | Evidence so far | What would settle it |
|---|---|---|
| What are mature deployment economics after all power, rent, maintenance, D&A and replacement capex? | Management illustrates mid-20% contribution margins and about $40 million annualized revenue per MW for selected short contracts; company-wide TTM operating margin is negative and customer/cohort profitability is undisclosed. | Audited cohort revenue, utilization, power/rent cost, maintenance, GPU depreciation, residual value and return on invested capital by deployment vintage. |
| How much of the $132.3 billion RPO will be delivered on time and at contracted economics? | 36% is expected within 24 months, but RPO is reduced for estimated credits/delays, much power is not yet active, and $1.9 billion deferred revenue became cancellable in Q3. | Contract delivery milestones, energization schedules, required capex and financing, cancellation/service-credit terms, and quarterly RPO-to-revenue conversion. |
| How durable is customer pricing once current capacity shortages ease? | Current contracts are take-or-pay and management reports improved short-contract pricing, but two customers still provide 54% of quarterly revenue and hyperscalers can bundle services. | Renewal prices, customer retention, workload migration data and contribution margins on renewed versus first-time contracts. |
| What is the true economic life and residual value of GPU infrastructure? | Technology equipment is depreciated over six years after a 2023 estimate change; rapid accelerator generations could differ from accounting life. | Retirement ages, resale proceeds, impairment history, utilization and pricing of older GPU generations, and replacement capex by asset vintage. |
| Can CoreWeave refinance and service the 2027–2030 maturity wall without value-destructive equity issuance? | Gross debt is $47.5 billion, 2027 maturities are $11.0 billion, TTM net interest is $2.4 billion and current ATM capacity is 35 million shares. | Refinancing rates and covenants, unrestricted project cash distributions, cash interest coverage and debt reduction after deployments stabilize. |
| Are contracted power and uncommenced leases economically matched to customer contracts? | More than 4.6 GW is contracted versus over 1.7 GW active; $47.4 billion of uncommenced lease payments plus other uncertain lease commitments sit outside recognized liabilities. | Site-level customer matching, lease commencement dates, power delivery guarantees, exit rights, projected site returns and counterparty financing. |
| Does proprietary software create measurable pricing, retention or cost advantage? | CoreWeave describes integrated orchestration, Mission Control and runtime acceleration, but does not disclose software revenue, attach rates or controlled performance/cost comparisons. | Independent benchmarks, software revenue and gross margin, customer retention by product adoption, and utilization/cost differences versus competitors. |
| Will financial-reporting controls be remediated without restatement? | Material weaknesses in IT controls, segregation of duties and finance staffing persisted at September 30, though no material misstatement was identified. | Auditor-tested remediation and an effective-control conclusion in a subsequent 10-K or 10-Q. |
| How much dilution will ultimately come from awards, convertibles and the ATM? | 556.126 million basic economic shares, 58 million award/warrant shares, 100 million potential convertible shares and 35 million unissued ATM capacity. | Current award exercises/forfeitures, actual ATM issuance, conversion-price outcomes, capped-call settlement and the treasury-stock treatment used by the valuation model. |