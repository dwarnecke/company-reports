# CoreWeave, Inc. (CRWV) — research-stage report

## Evidence cut-off, valuation date, and security

**Valuation date:** November 10, 2026. PowerShell returned `2026-11-10 15:28:24 -06:00` in America/Chicago.

CoreWeave’s Q3 earnings slides became publicly accessible during the research window, before the scheduled 5:00 p.m. ET call. However, no September 2026 Form 10-Q or Q3 earnings 8-K was on EDGAR by the 3:33 p.m. CT evidence cut-off. Accordingly:

- The filing-based balance sheet, TTM calculation, and diluted-share baseline use the June 30, 2026 Form 10-Q.
- The same-day Q3 company slides are used only for current guidance and the latest operating indicators.
- No market quote, analyst estimate, consensus figure, rating, price target, or reverse DCF enters this report.

All linked sources were retrieved November 10, 2026 between 3:13 and 3:33 p.m. CT.

The security is **CoreWeave, Inc. Class A common stock**, par value $0.000005, ticker **CRWV**, listed on the **Nasdaq Global Select Market**. The July 31, 2026 cover-page count was 458,871,690 Class A shares, 92,664,912 Class B shares, and no Class C shares. Class A has one vote per share, Class B ten votes, and Class C no vote; their dividend and liquidation rights are otherwise the same. The eventual per-share valuation therefore must include Class B in the economic denominator even though CRWV itself is the traded Class A. ([SEC, CoreWeave Q2 2026 Form 10-Q, cover and Note 11](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm); [SEC, September 2026 prospectus supplement, “Description of Capital Stock,” pp. S-21–S-22](https://www.sec.gov/Archives/edgar/data/1769628/000162828026062362/coreweave-424b5.htm))

## Filing coverage and calculation convention

CoreWeave has only four filed audited fiscal years available. The 2025 10-K contains 2023–2025, while the IPO prospectus provides audited 2022–2024 statements. I used every filed year, 2022–2025, rather than manufacturing a fifth year. ([SEC, CoreWeave 2025 Form 10-K, pp. 81–90](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [SEC, CoreWeave IPO prospectus, pp. 93 and F-1 onward](https://www.sec.gov/Archives/edgar/data/1769628/000119312525067651/d899798d424b4.htm))

Notation:

- **Sourced fact:** transcribed from a primary source.
- **Derived:** reproduced with decimal arithmetic in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261110T211344Z-0b6b/workings/01-research-baseline.ps1).
- **Judgment:** explicitly identified and not represented as a filed fact.

## Baseline financial inputs

### TTM reconciliation

All amounts are USD millions. The TTM period is July 1, 2025 through June 30, 2026 and equals FY2025 + H1 2026 − H1 2025.

The filing sources are the 2025 audited statements and the June 2026 unaudited statements. ([SEC, 2025 10-K, statements of operations and cash flows, pp. 85 and 89](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [SEC, Q2 2026 10-Q, statements of operations and cash flows, pp. 7–13](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm))

- Revenue: `5,131 + 4,653 − 2,194 = 7,590` — **derived**.
- Net loss attributable to common, basic: `−1,196 + (−1,366) − (−634) = −1,928` — **derived**.
- D&A: `2,454 + 2,540 − 1,003 = 3,991` — **derived**.
- Cash capex: `10,309 + 14,117 − 3,860 = 20,566` — **derived**.
- Operating working-capital source: `894 + 1,665 − (−1,121) = 3,680`; therefore working-capital investment is **negative $3,680**, meaning customer funding and other operating liabilities supplied cash — **derived**.
- SBC expense: `630 + 318 − 329 = 619` — **derived**. SBC remains in net income and is not added back.
- Net borrowing: `(11,829−3,399)+(16,747−5,219)−(4,396−1,575) = 17,137` — **derived**.
- Non-cash PPE additions, principally OEM-financed assets and accrued purchases: `11,151 + 9,796 − 2,155 = 18,792` — **derived**.
- Cash capex plus non-cash PPE additions: `20,566 + 18,792 = 39,358` — a **derived deployment proxy**, not a substitute for cash capex in the owner-cash-flow bridge.

Working capital here comprises the cash-flow-statement changes in accounts receivable, prepaid expenses and other assets, accounts payable/accruals, and deferred revenue. Lease-liability movements are excluded. The TTM cash source is dominated by customer prepayments and deferred revenue, so it should not be assumed permanent.

The owner-cash-flow formula cannot yet be normalized mechanically because other reinvestment must also be deducted. H1 2026 separately reports $550 million invested in joint ventures and $138 million of strategic investments versus $32 million and zero in H1 2025, but FY2025 did not present fully comparable separate cash-flow lines. A later model must reconcile those investments rather than silently setting “other reinvestment” to zero. ([Q2 2026 10-Q, cash-flow statement and Note 3, pp. 12 and 15–17](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm))

### Historical operating and reinvestment ratios

“Revenue less cost of revenue” is used instead of calling it a conventional gross margin because CoreWeave records substantial infrastructure D&A and engineering costs in a separate technology-and-infrastructure line.

| Period | Revenue ($m) | Revenue less cost of revenue | Operating margin | Net margin | Cash capex / revenue | D&A / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2022 | 15.8 | 23.42% | (144.54%) | (196.18%) | 457.38% | 73.88% | (49.94%) | 9.41% |
| 2023 | 228.9 | 69.96% | (6.31%) | (259.34%) | 1,285.53% | 45.08% | (747.53%) | 6.62% |
| 2024 | 1,915.4 | 74.24% | 16.93% | (45.08%) | 454.32% | 45.08% | (92.17%) | 1.64% |
| 2025 | 5,131.0 | 71.68% | (0.90%) | (22.74%) | 200.92% | 47.83% | (17.42%) | 12.28% |
| TTM June 2026 | 7,590.0 | 67.42% | (3.04%) | (25.40%) | 270.96% | 52.58% | (48.48%) | 8.16% |

All ratios are **derived**. Active power expanded from approximately 70 MW at 2023 year-end to more than 360 MW in 2024, more than 850 MW in 2025, 1.5 GW in June 2026, and more than 1.7 GW in the same-day Q3 materials. Revenue per ending active MW was at most $3.27 million in 2023, $5.32 million in 2024, and $6.04 million in 2025; those figures use ending rather than average capacity and are therefore only scale indicators. ([2025 10-K, “Business,” pp. 5–6](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [CoreWeave, Q3 2026 results infographic, “Scaling our capacity”](https://investors.coreweave.com/files/content_files/CoreWeave-3Q-2026-Infographic.pdf))

### Current company guidance

CoreWeave’s November 10 company slides raised FY2026 guidance to:

- Revenue: **$13.0–$13.3 billion**.
- Adjusted operating income: **$1.275–$1.375 billion**.
- Company-defined capex: **$37–$39 billion**.
- Exit annualized run-rate revenue: **$20–$21 billion**.
- Q4 interest expense: **$1.05–$1.15 billion**.

The same materials report about $132.5 billion of backlog, more than 1.7 GW of active power, more than 4.6 GW of contracted power, and approximately $9 billion of customer prepayments and deposits expected over the next three months. These are **company statements**, unaudited and not part of the filing-based TTM baseline. ([CoreWeave, Q3 2026 results infographic](https://investors.coreweave.com/files/content_files/CoreWeave-3Q-2026-Infographic.pdf); [CoreWeave, Q3 2026 outlook presentation, p. 3](https://investors.coreweave.com/files/content_files/CoreWeave-4Q-and-FY2026-Outlook-Presentation-_1_.pdf))

### Non-recurring and normalization items

| Period | Item and amount | Financial-statement line | Treatment for later work |
|---|---|---|---|
| 2022 | $2.9m fair-value loss | Gain/loss on fair-value adjustments | Non-cash instrument remeasurement; candidate normalization |
| 2023 | $534m fair-value loss | Same | Non-cash remeasurement; candidate normalization |
| 2024 | $756m fair-value loss | Same | Non-cash remeasurement; candidate normalization |
| 2025 | $27m fair-value gain | Same | Final warrant remeasurement before equity classification; candidate normalization |
| TTM | `27 + 0 − 27 = 0` fair-value adjustment | Same | No TTM amount, but historical margins are heavily distorted |
| 2024 | $12m debt-extinguishment loss | Other income/expense and CFO reconciliation | Non-recurring financing loss |
| 2025 | $19m debt-extinguishment loss | Same | Non-recurring financing loss |
| H1 2025 | $10m debt-extinguishment loss | Same | Produces a $9m TTM loss after the bridge |
| 2025 | $177m IPO-triggered SBC within $630m total SBC | Operating expenses | One-time vesting trigger, but SBC is still a real common-shareholder expense |
| 2025 | $29m Weights & Biases acquisition costs | G&A | Transaction-specific expense |
| H1 2026 / 2025 | $2m / $36m company-defined acquisition costs | Non-GAAP reconciliation | Definitions are not sufficiently comparable to construct a clean TTM number |
| 2025 / H1 2026 / H1 2025 | $27m / $22m / $6m acquired-intangible amortization | Cost of revenue, technology/infrastructure and S&M | TTM $43m; separately identified but not automatically excluded |
| 2023 | $20m reduction in expense from extending computing-equipment life from five to six years | D&A | Accounting-estimate change, not cash |
| 2023–2025 | No material impairment recorded | Operating expenses | No normalization amount |

Sources: [2025 10-K, statements and Notes 1, 4, 5 and 11, pp. 85, 94–95, 106–109 and 123–125](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [Q2 2026 10-Q, acquisition and reconciliation disclosures](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm).

No material restructuring, settlement, sale-of-business gain, or long-lived-asset impairment was reported in the filed years. Foreign-exchange and strategic-investment fair-value movements exist, but they are recurring exposures rather than clearly isolated one-offs.

## Balance sheet, funding, and shares

### Debt

At June 30, 2026 CoreWeave had **$35.551 billion of gross principal**: $31.832 billion of recourse principal before discounts and $3.719 billion of non-recourse principal. Net carrying debt was $35.068 billion. ([Q2 2026 10-Q, Note 10, pp. 26–31](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm))

| Instrument | June principal ($m) | Effective rate | Maturity |
|---|---:|---:|---|
| DDTL 1.0 | 1,300 | 15% | March 2028 |
| DDTL 2.0 | 3,190 | 11% | August 2030 |
| DDTL 2.1 | 3,000 | 9% | March 2031 |
| DDTL 3.0 | 2,215 | 9% | August 2030 |
| DDTL 5.0 | 1,101 | 9% | November 2031 |
| 2030 senior notes | 2,000 | 10% | June 2030 |
| 2031 9.00% notes | 1,750 | 10% effective | February 2031 |
| 2031 9.75% notes | 2,750 | 10% effective | October 2031 |
| 2032 9.625% notes | 1,250 | 10% effective | July 2032 |
| 2032 euro notes | 2,279 | 9% effective | July 2032 |
| 2031 convertible notes | 2,588 | 2% effective | December 2031 |
| 2032 convertible notes | 4,000 | 2% effective | October 2032 |
| Recourse OEM/software financing | 4,220 | 11% | December 2026–July 2030 |
| Magnetar loan | 189 | 12% | January 2029 |
| Non-recourse DDTL 4.0 | 2,837 | 7% | March 2032 |
| Non-recourse OEM financing | 882 | 9% | August 2026–August 2028 |

June principal maturities were $4.413 billion in the remainder of 2026, $6.184 billion in 2027, $4.416 billion in 2028, $2.421 billion in 2029, $3.221 billion in 2030, and $14.896 billion thereafter.

Subsequent disclosed borrowing included:

- A $1.2 billion draw from the new DDTL 5.5 facility, priced at SOFR plus 5.5% and due September 2031.
- A $1.2 billion revolving-credit draw.
- $4.2 billion of 2.875% convertible notes due April 2033, initially convertible into 42.921 million shares. Capped calls cost $566.2 million and have an initial $199.70 cap price.

The simple gross-up is `35.551 + 1.2 + 1.2 + 4.2 = $42.151 billion`, but this is **not a current debt balance** because subsequent amortization, repayments, and any other draws are unavailable until the next filing. ([SEC, August 2026 DDTL 5.5 Form 8-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000357/crwv-20260807.htm); [SEC, September 2026 convertible-note Form 8-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000432/crwv-20260917.htm))

### Lease and off-balance-sheet commitments

Debt alone understates fixed infrastructure commitments:

- Recognized operating-lease liabilities: **$16.319 billion present value**, with $29.135 billion undiscounted payments.
- Finance-lease liabilities: $221 million.
- Executed leases not yet commenced: **$35.5 billion** of undiscounted payments, commencing 2026–2029 with seven-to-sixteen-year terms.
- A separate site with 393 MW undelivered could require as much as **$14.7 billion** over sixteen years; that amount is excluded from the $35.5 billion.
- Other sites had 355 MW undelivered.
- Lessee-owned equipment obligations attached to leases were estimated at $500 million–$1.2 billion through 2028.
- Unconsolidated data-center VIE commitments were up to $1.7 billion.

These obligations must not be added indiscriminately to debt and also embedded in future operating costs; the later model should either capitalize the relevant leases or leave rent in operating cash flow, not both. ([Q2 2026 10-Q, Notes 3 and 8, pp. 15–17 and 22–25](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm))

### Cash and excess assets

At June 30 CoreWeave held:

- $5.524 billion unrestricted cash.
- $15 million marketable securities.
- $1.380 billion restricted cash, excluded from excess assets.
- $479 million carrying value in unconsolidated VIE investments and $44 million in another JV. These are illiquid operating investments with associated funding commitments, not excess assets.

**Judgment:** maintain a $2.0 billion minimum operating-cash balance. This reflects more than $1 billion of guided quarterly interest expense, lumpy equipment payments and customer deliveries, and a company whose unrestricted cash rose from $217 million in 2023 to $1.361 billion in 2024, $3.127 billion in 2025 and $5.524 billion in June 2026 as its scale expanded.

June excess cash is therefore `5,524 + 15 − 2,000 = $3,539 million` — **derived judgment**, not a valuation-date sourced fact. The same-day Q3 material says roughly $9 billion of prepayments and deposits are expected, but without a Q3 balance sheet the current unrestricted balance cannot be established.

### Diluted share count

The best supportable count without using a market price for the treasury-stock method is:

- Actual Class A plus Class B at July 31: `458.871690 + 92.664912 = 551.536602 million`.
- Options: 23.641274 million.
- 2019-plan RSUs: 14.221812 million.
- 2025-plan RSUs: 15.106561 million.
- Warrants: 11.864667 million.
- **Gross potential diluted count before convertibles and ATM shares: 616.370916 million.**

The September ATM program permits up to 35 million Class A shares. Actual sales were not disclosed by the evidence cut-off, producing an upper bound of **651.370916 million** if all were sold. The additional 77.262 million shares reserved for future plan grants are not outstanding awards and are excluded.

Convertible notes are also excluded while their principal is treated as debt. The later valuation must choose debt or dilution for each convertible and reflect the related capped calls; counting both would double count the claim. ([SEC, September 2026 prospectus supplement, pp. S-7–S-8](https://www.sec.gov/Archives/edgar/data/1769628/000162828026062362/coreweave-424b5.htm))

## Company investigation

### Business model

CoreWeave operates one reportable segment. Its product categories are:

- **Infrastructure Services:** GPU, CPU, storage, network and related cloud capacity.
- **Managed Software:** orchestration, Kubernetes, observability, inference, storage and workload-management tools.
- **Application Software:** principally Weights & Biases and acquired developer tools.

The economic engine remains contracted infrastructure. Customers—AI labs, technology companies, hyperscalers and enterprises—buy specified capacity under one-to-six-year arrangements, usually take-or-pay, at fixed dollar-per-contracted-GPU-hour pricing. Revenue is generally recognized ratably over the reserved-capacity period. On-demand customers pay monthly in arrears for hourly compute, storage and other consumption. At 2025 year-end, committed contracts averaged about five years and customer prepayments averaged 15%–25% of total contract value. Committed capacity produced more than 98% of 2025 revenue and 98% of H1 2026 revenue. ([2025 10-K, Business and revenue-recognition policy, pp. 5–9 and 97–99](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [Q2 2026 10-Q, Note 2, pp. 14–15](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm))

At June 30, deferred revenue was $9.7 billion and RPO was $103.7 billion: 41% expected within 24 months, 39% in months 25–48, and 20% in months 49–78. RPO already deducts estimates for service-availability credits, delivery delays, and capacity CoreWeave can resell. It is contracted consideration, not unconditional cash profit. ([Q2 2026 10-Q, Note 2, pp. 14–15](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm))

The few operating drivers of owner cash flow are:

1. Contracted MW commissioned and converted to billable capacity.
2. Revenue per MW, utilization and ancillary software/storage/network revenue.
3. Power, rent and support cost per active MW.
4. GPU acquisition cost, useful life and residual earnings after the first contract.
5. Delivery timing relative to when rent, depreciation and interest begin.
6. Customer prepayments and deferred revenue.
7. Cash and non-cash capex, borrowing cost and debt amortization.
8. Credits, liquidated damages or resell rights when delivery or availability fails.

### Customers and bargaining power

Customer concentration is substantial:

- Microsoft represented 67% of 2025 revenue.
- The top two customers represented 77% in 2024.
- The top three represented 73% in 2023.
- In Q2 2026, three unnamed customers represented 36%, 26% and 10% of revenue.
- In H1 2026, two unnamed customers represented 40% and 23%.
- Two customers each represented 32% of June receivables.

The Q2 filing anonymizes customer identities, so outside posts that assign those precise percentages to Microsoft, OpenAI and Meta are unverified. ([2025 10-K, Risk Factors and Note 1, pp. 18–19 and 91](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [Q2 2026 10-Q, Note 2, pp. 14–15](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm))

Large disclosed commitments include OpenAI arrangements extending to May 2031 and a Meta agreement through December 2032. Those contracts support demand visibility but also give sophisticated counterparties bargaining power through delivery milestones, availability credits and resell rights. The customers are themselves actual or potential competitors with other cloud options and the ability to build capacity internally.

### Suppliers and sites

All GPUs in CoreWeave’s infrastructure were NVIDIA GPUs because of current customer commitments. CoreWeave’s three largest suppliers represented 23%, 20% and 17% of 2025 purchases; corresponding figures were 46%, 16% and 14% in 2024 and 57%, 22% and 11% in 2023. NVIDIA is simultaneously supplier, commercial counterparty and a large shareholder, having purchased approximately 22.9 million shares for $2 billion in January 2026. ([2025 10-K, Risk Factors, pp. 14–16](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [Q2 2026 10-Q, liquidity section, p. 47](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm))

CoreWeave generally leases data-center shells and contracts with utilities, developers, OEMs and lenders. Its bargaining position is therefore split: large demand and pre-signed customers help it secure financing and equipment, but it remains dependent on NVIDIA allocations, utilities, permitting, construction and third-party landlords. Long lead times and fixed lease commitments transfer delay and stranded-capacity risk to CoreWeave.

### Unit economics and capital return

The filings do not disclose GPU count, utilization, customer-level pricing, cohort capex, power cost by site, or contract-level profit. Therefore a defensible contract ROIC, payback period, or margin by GPU vintage cannot be established.

Available **derived proxies** at June 30 are:

- Annualized Q2 revenue / ending active MW: `(2,575 × 4) / 1,500 = $6.87 million per MW`.
- Gross PPE / ending active MW: `52,622 / 1,500 = $35.08 million per MW`.
- Net PPE / ending active MW: `46,736 / 1,500 = $31.16 million per MW`.

The denominator is ending capacity while the income statement covers a ramping quarter; these are not stabilized economics. September’s disclosed short-term contracts were priced at approximately $40 million of annualized revenue per MW for three-to-six-month terms, but this is a small, short-dated subset and not representative of the multi-year portfolio. ([SEC, September 2026 prospectus supplement, “New Contracts and Customer Commitments,” p. S-6](https://www.sec.gov/Archives/edgar/data/1769628/000162828026062362/coreweave-424b5.htm))

Technology equipment is depreciated over six years; data-center equipment and improvements over up to twelve years. The 2023 change from five to six years reduced expense by $20 million. Whether six years matches economic life remains open: no impairment was recorded through 2025, but absence of impairment does not prove future residual cash generation. ([2025 10-K, Note 1, pp. 94–96](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm))

### Industry and competitors

CoreWeave competes with AWS, Microsoft Azure, Google Cloud and Oracle, as well as specialist providers such as Crusoe, Nebius, Lambda, Fluidstack and Together AI. Customers and semiconductor suppliers can also build competing services.

An outside industry estimate put Q3 2026 global cloud-infrastructure shares at AWS 26%, Azure 19% and Google 16%; CRN’s presentation of the same Synergy data put CoreWeave near 2%. This broad market includes far more than GPU cloud and is not an exact market-share denominator for CoreWeave. ([Synergy Research Group, “Cloud Market Growth Rate Surges…,” October 29, 2026](https://www.srgresearch.com/articles/cloud-market-growth-rate-surges-to-well-over-50-per-year-q3-revenues-reach-168-billion); [CRN, “Cloud Market Share Q3,” November 3, 2026](https://www.crn.com/news/cloud/2026/cloud-market-share-q3-google-cloud-gains-as-aws-loses-ground-anthropic-and-spacex-crack-into-top-10))

The economics of scaled incumbents are materially stronger, albeit not directly comparable:

- AWS reported Q2 revenue of $42.232 billion and operating income of $16.621 billion, a 39.4% margin.
- Google Cloud reported $24.768 billion and $8.814 billion respectively, a 35.6% margin.
- CoreWeave’s Q2 GAAP operating margin was negative 2%, and its TTM margin negative 3.04%.

AWS and Google Cloud include higher-margin software and broader services, but their scale, customer relationships, balance sheets, proprietary chips and ability to bundle services weaken any claim that CoreWeave’s capital intensity alone deters entry. ([Amazon Q2 2026 Form 10-Q, segment table, pp. 28–30](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000026/amzn-20260630.htm); [Alphabet Q2 2026 earnings exhibit, segment results](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000066/googexhibit991q22026.htm))

Entry requires power, data-center sites, networking, GPU supply and substantial financing. Those are meaningful barriers for startups, but less so for hyperscalers. Substitution can also come from customers’ internal capacity, competing clouds, alternative accelerators, improved model efficiency, and workloads shifting to less costly hardware.

### Management and capital allocation

Michael Intrator co-founded CoreWeave and has served as CEO since 2017; he is also board chair. Nitin Agrawal is CFO. Management’s operating record includes extraordinary deployment and revenue growth, but also persistent common-stockholder losses, rapidly rising interest, heavy equity issuance and a balance sheet whose asset and liability duration must still be tested through a full hardware cycle.

Capital allocation has overwhelmingly favored expansion:

- TTM cash capex was $20.566 billion, with another $18.792 billion of non-cash PPE additions.
- TTM net borrowing was $17.137 billion.
- Weights & Biases cost $1.029 billion, including $929 million of equity; $793 million was goodwill and its post-acquisition financial contribution was immaterial.
- Other 2025 acquisitions cost $348 million and were immaterial in aggregate.
- No common dividends have been declared and there is no material repurchase program.

The acquisition returns are unproven because segment or acquired-business earnings are not disclosed. ([2025 10-K, Note 4, pp. 106–109](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm))

Executive bonuses use committee assessments of corporate and individual performance; long-term awards are predominantly equity vesting over several years. The CEO guideline is five times salary and other executives generally two times, but unvested RSUs count toward the guideline. Incentives therefore provide equity exposure but do not specifically require return-on-invested-capital or per-share owner-cash-flow performance. ([SEC, CoreWeave 2026 proxy, “Executive Compensation” and “Stock Ownership Guidelines”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000191/crwv-20260422.htm))

### Governance and ownership

At April 15, 2026:

- Michael Intrator controlled 38.70% of voting power.
- Brian Venturo controlled 20.30%.
- Brannin McBee controlled 14.59%.
- Directors and executive officers together controlled 72.32%.
- Magnetar beneficially owned 77.7 million Class A shares, NVIDIA 47.2 million and Jane Street 28.9 million.

Class B’s ten votes per share, founder exchange rights, the staggered board, CEO-chair combination and two-thirds removal provisions substantially insulate management. A lead independent director and eventual Class B sunset mitigate but do not eliminate this control. ([SEC, 2026 proxy, “Security Ownership” and “Corporate Governance”](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000191/crwv-20260422.htm))

Related-party and multi-role relationships include NVIDIA as supplier, customer/partner and shareholder; Jane Street as customer and shareholder; and Magnetar as major holder and lender/capacity counterparty. These relationships provide capital and demand but create potential conflicts and correlated counterparty exposure.

Deloitte issued an unmodified opinion on the 2023–2025 financial statements. It did not audit internal control over financial reporting. Management reported material weaknesses in IT general controls, segregation of duties, and qualified accounting/finance staffing; disclosure controls remained ineffective at June 30, 2026. No material misstatement had been identified, but the weaknesses were not remediated. Revenue recognition/lease-versus-service judgments and VIE consolidation were critical audit matters. ([2025 10-K, auditor report, pp. 81–84](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [Q2 2026 10-Q, Item 4, pp. 49–50](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm))

### Litigation and regulation

A January 2026 securities class action alleges false or misleading statements under Exchange Act Sections 10(b) and 20(a). Related derivative actions were filed in New Jersey and Delaware; the consolidated New Jersey derivative case was stayed pending the securities action. Damages are unspecified, no material loss was accrued, and CoreWeave could not estimate a range. Exposure is therefore **unresolved**, not zero. ([Q2 2026 10-Q, Note 9, pp. 25–26](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm))

Applicable regulation includes export controls and sanctions, privacy and cybersecurity, energy and environmental rules, utility interconnection, local zoning and permits, critical-infrastructure requirements, and AI governance. The company said compliance costs had not yet been material but could require future operating or capital changes.

The U.S. Commerce Department’s proposed IaaS customer-identification rule would require risk-based identity verification for foreign customers and oversight of foreign resellers if finalized. It remains a regulatory exposure rather than a current moat. ([U.S. Department of Commerce, proposed IaaS Customer Identification Program rule, §§7.301–7.304](https://public-inspection.federalregister.gov/2024-01580.pdf))

The EU AI Act became generally applicable August 2, 2026, with transparency enforcement beginning then; high-risk rules apply from December 2027 or August 2028 depending on the system. CoreWeave is primarily an infrastructure provider rather than a general-purpose-model developer, so its direct obligations depend on the software and systems it provides, while customers’ compliance needs can affect demand, data handling and product design. ([European Commission, “AI Act—Application timeline”](https://digital-strategy.ec.europa.eu/en/policies/regulatory-framework-ai))

### Outside views and contrary leads

Practitioner debate concentrates on four issues: debt and lease commitments, customer concentration, whether new capacity temporarily depresses margins, and whether six-year GPU depreciation exceeds economic life. The debate is useful for identifying questions, but many posts combine debt and undiscounted leases, assign anonymous customers by name, or assert a three-year GPU life without cohort evidence. ([Reddit, “CoreWeave credit breakdown,” September 29, 2026](https://www.reddit.com/r/stocks/comments/1wtb85n/coreweave_crwv_credit_breakdown_514b_in_debt_and/); [Reddit, “GAAP numbers,” August 11, 2026](https://www.reddit.com/r/CRWV/comments/1vlx5o6/gaap_numbers/); [Reddit, “CoreWeave just paid $640 million in interest,” August 25, 2026](https://www.reddit.com/r/SecurityAnalysis/comments/1vxkk8s/coreweave_just_paid_640_million_in_interest_in_a/))

The filings confirm the leverage, lease, concentration and six-year accounting-life facts. They do not establish a three-year economic life, stabilized cohort margins, or durable residual demand for older GPUs. Those remain judgments to test, not sourced conclusions.

## Competitive-advantage assessment

Only two currently demonstrated mechanisms meet the required moat definition, and neither is structural beyond year ten.

The first is contractual lock-in. Take-or-pay contracts, prepayments and workload integration retain committed demand and support financing. The barrier is the executed customer contract, not generic “relationships” or backlog. It ends at expiry, termination, delivery failure, availability credits or resell rights.

The second is scarce contracted power and site access. Executed leases, power arrangements and installed high-density infrastructure provide near-term ability to serve customers when grid interconnection and construction lead times are long. The benefit for undeployed capacity is prospective, and it depends on successful delivery. It ends as leases/power rights expire, rivals secure capacity, grid supply expands, technology lowers power requirements, or CoreWeave fails to commission the site.

Evidence against durability includes hyperscaler entry and bundling, customer and supplier concentration, alternative chips, rapid technology change, delivery and permitting risk, long landlord commitments, and the possibility that scarce power ceases to translate into attractive contract economics.

## Concluding tables

### Baseline

USD millions. `S` = sourced fact; `D` = derived. Working-capital investment uses the opposite sign of the cash-flow source.

| Line | Latest fiscal year: FY2025 | Current YTD: H1 2026 | Prior-year YTD: H1 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 5,131 S | 4,653 S | 2,194 S | 7,590 D |
| Net loss attributable to common, basic | (1,196) S | (1,366) S | (634) S | (1,928) D |
| D&A | 2,454 S | 2,540 S | 1,003 S | 3,991 D |
| Cash capex | 10,309 S | 14,117 S | 3,860 S | 20,566 D |
| Working-capital investment | (894) D | (1,665) D | 1,121 D | (3,680) D |
| SBC expense; no add-back | 630 S | 318 S | 329 S | 619 D |
| Net borrowing | 8,430 D | 11,528 D | 2,821 D | 17,137 D |
| Non-cash PPE additions | 11,151 S | 9,796 S | 2,155 S | 18,792 D |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Executed take-or-pay customer contracts | Switching costs and lock-in | Retained committed demand, customer prepayments and financeable cash-flow claims | Legally executed multi-year capacity commitments, prepayments and the monetary/time cost of migrating integrated workloads | Individual contract expiry; termination; delivery or availability failure; credits or capacity-resale rights; current RPO runs no later than roughly December 2032 | Time-boxed |
| Executed power, site and installed high-density capacity rights | Cornered resource | Near-term ability to deliver scarce AI capacity; undeployed benefit remains prospective | Signed leases and power arrangements, installed equipment, sunk interconnection work and long utility/construction lead times | Lease/power expiry, failure to deliver, rival/grid capacity expansion, lower-power technology, regulation or loss of customer economics | Outcome-dependent |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Purpose-built GPU platform, speed and benchmark results | Product merit; rivals can imitate or exceed it | Customer demand and outcome probability |
| Proprietary software and full-stack integration | No measured price premium, lock-in or rival-excluded data evidence | Product quality, cross-sell and margin evidence if later demonstrated |
| Patents, trade secrets and know-how | No material issued-IP portfolio or protected economic benefit established | Execution risk; nowhere as a moat until evidence exists |
| Weights & Biases and developer ecosystem | Product merit; no demonstrated network effect or captive demand | Acquisition return and software monetization |
| NVIDIA relationship and access to new GPUs | Support rivals can obtain; also supplier concentration | Supply risk and deployment probability |
| Active MW, data-center count and backlog | Result mistaken for cause | Scale, funding need and delivery workload |
| Rapid revenue growth | Result mistaken for cause | Historical evidence only |
| Large AI-compute market | Market opportunity that attracts entrants | Industry demand and outcome probability |
| Customer relationships | Capability claim unless protected by a current contract | Renewal probability |
| Cluster deployment expertise and engineering talent | Capability claim without unmatched cost, yield or cycle-time evidence | Execution |
| First-mover or “neocloud” head start | Head start; hyperscalers and other neoclouds are already competing | Outcome probability |
| AI-only counter-positioning | Incumbents already offer AI infrastructure and have no demonstrated inability to copy | Nowhere as a moat |
| Security certifications and government initiatives | Baseline qualification, not exclusive regulatory standing | Customer eligibility and compliance cost |
| Customer prepayments and deferred revenue | Funding cushion; creates delivery obligations | Working capital and liquidity |
| Contract-backed DDTL financing | Funding support, but rates remain high and hyperscalers have cheaper capital | Financing cost and survival risk |
| Breadth of customers and applications | Diversification/cushion; concentration remains high | Customer risk |
| High gross spread before infrastructure expense | Result mistaken for cause | Operating-cost and depreciation analysis |
| Access to third-party landlords, OEM finance and capital markets | Support competitors can obtain | Funding and execution risk |
| Management ambition, culture and capex spending | Capability claim without demonstrated superior per-share return | Capital-allocation assessment |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What does a delivered contract earn after power, rent, support, D&A, interest and refresh capex? | Company discloses consolidated results only; Q2 annualized revenue/ending MW was $6.87m while gross PPE/ending MW was $35.08m. [Q2 10-Q, statements and Note 5](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm) | Cohort revenue, operating cost, capex, financing and utilization by GPU generation and commissioning date |
| Can contracted power become active on schedule and within budget? | More than 4.6 GW contracted versus more than 1.7 GW active; large undelivered-site and lease commitments. [Q3 infographic](https://investors.coreweave.com/files/content_files/CoreWeave-3Q-2026-Infographic.pdf); [Q2 10-Q, Note 8](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm) | Site-by-site commissioning schedule, budget, power interconnection and customer commencement disclosures |
| Do older GPUs retain profitable demand through and after their first contract? | Six-year accounting life; committed contracts averaged five years; no material impairment through 2025. That does not establish residual economics. [2025 10-K, Notes 1 and 5](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm) | Utilization, price, energy efficiency and maintenance cash flow by GPU vintage, plus renewal/resale results |
| How concentrated is current backlog by customer? | Microsoft was 67% of 2025 revenue; Q2 2026 customers are anonymized; RPO was $103.7b. [2025 10-K, p. 18 and Note 1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [Q2 10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm) | RPO, prepayment, receivable and renewal concentration by named counterparty |
| What are current cash, debt and ATM shares after June? | June principal was $35.551b; at least $6.6b of new gross borrowing was disclosed; ATM sales and intervening repayments are unknown. | September 2026 10-Q and ATM sales disclosure |
| How much working-capital funding is renewable? | TTM working capital supplied $3.680b, chiefly through deferred revenue; Q3 materials expect about $9b of near-term prepayments/deposits. | Contract-level payment schedules and the recurring versus one-time prepayment mix |
| Are lease terms aligned with customer contracts? | Operating leases average twelve years; committed customer contracts averaged five years at 2025 year-end; $35.5b of uncommenced lease payments. | Site-level matching of lease term, customer term, renewal rights and alternative-use economics |
| Has the software acquisition strategy generated returns? | Weights & Biases cost $1.029b, including $793m goodwill; its results were immaterial after acquisition. [2025 10-K, Note 4](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm) | Software revenue, gross margin, retention, cross-sell and incremental cash-flow disclosure |
| Will financial controls be remediated? | ITGC, segregation-of-duties and staffing weaknesses persisted at June 30; disclosure controls were ineffective. [Q2 10-Q, Item 4](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm) | Sustained management testing and an auditor ICFR opinion |
| What is the range of litigation loss? | Securities and derivative actions seek unspecified damages; no accrual or estimable range. [Q2 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm) | Class-certification, dismissal, settlement or damages developments |