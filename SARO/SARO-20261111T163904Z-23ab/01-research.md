# StandardAero, Inc. (NYSE: SARO) — Research

## Scope and evidence convention

Valuation date: **November 11, 2026**, read from the shell in America/Chicago at `2026-11-11T10:56:28-06:00`.

Security: **StandardAero, Inc. common stock, $0.01 par value, listed on the New York Stock Exchange under SARO**. StandardAero has one publicly traded common class; no preferred shares were outstanding. The valuation therefore pertains to the common stock traded as SARO. This is a sourced fact from the latest filing’s cover and balance sheet. [P1, cover; P2, consolidated balance sheets]

All currency figures are USD millions unless stated otherwise.

- **Fact** means directly disclosed in a filing or regulator document.
- **Derived** means arithmetic from sourced facts, reproduced in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/SARO/SARO-20261111T163904Z-23ab/workings/01-research-baseline.ps1).
- **Judgment** means an analytical classification or estimate rather than a company-disclosed fact.
- **Outside lead** means non-primary evidence used to identify an issue, not to set an assumption, outcome, or probability.

No market quote, analyst estimate, consensus forecast, price target, or reverse DCF was used.

## Sources

All online sources were retrieved November 11, 2026 at approximately 10:52 CST.

Primary sources:

- **P1 — SEC, StandardAero, Inc., Form 10-Q for the quarter ended September 30, 2026, filed November 6, 2026, accession 0002025410-26-000022.** [Filing](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000022/saro-20260930.htm). Locators: cover; financial statements pp. 4–9; Notes 3, 6, 8, 13, 15 and 19–21; MD&A pp. 32–42; controls pp. 43–46; legal proceedings p. 47.
- **P2 — SEC, StandardAero, Inc., 2025 Form 10-K, accession 0001193125-26-072618.** [Filing](https://www.sec.gov/Archives/edgar/data/2025410/000119312526072618/saro-20251231.htm). Locators: Item 1 pp. 6–10; Risk Factors pp. 11–45; MD&A pp. 54–68; auditor reports pp. 71–74; financial statements and notes pp. 75–132, particularly Notes 2, 3, 6, 8, 13, 15 and 19.
- **P3 — SEC, StandardAero, Inc., Form S-1/A, accession 0001193125-24-223245.** [Filing](https://www.sec.gov/Archives/edgar/data/2025410/000119312524223245/d838237ds1a.htm). Locators: historical MD&A pp. 72–75; Management EBITDA reconciliation pp. 72–73; audited 2021–2023 financial statements and notes.
- **P4 — SEC, StandardAero, Inc., 2026 definitive proxy statement, accession 0001193125-26-194138.** [Filing](https://www.sec.gov/Archives/edgar/data/2025410/000119312526194138/d317955ddef14a.htm). Locators: board and governance pp. 11–20; compensation pp. 31–48; ownership and related parties pp. 49–54.
- **P5 — SEC, StandardAero, Inc., Form 8-K dated June 2, 2026, accession 0001193125-26-252483.** [Filing](https://www.sec.gov/Archives/edgar/data/2025410/000119312526252483/d28906d8k.htm). Locator: Item 5.02.
- **P6 — StandardAero, Inc., third-quarter 2026 results, Exhibit 99.1 to Form 8-K.** [Release](https://www.sec.gov/Archives/edgar/data/2025410/000202541026000019/saro-ex99_1.htm). Locators: 2026 guidance table; segment results; cash flow and share-repurchase discussion.
- **P7 — Federal Aviation Administration, Delegated Organizations and Organization Designation Authorization Types.** [Delegated organizations](https://www.faa.gov/other_visit/aviation_industry/designees_delegations/delegated_organizations), [ODA types](https://www.faa.gov/other_visit/aviation_industry/designees_delegations/delegated_organizations/types), and [FAA Order 8100.15C](https://www.faa.gov/regulations_policies/orders_notices/index.cfm/go/document.information/documentID/1044319), issued October 1, 2025. Locators: ODA overview; STC and major-repair ODA descriptions; Order 8100.15C.

Outside sources used only as leads:

- **O1 — Aviation Week, “Inside MRO,” June 2024.** [PDF](https://aviationweek.com/sites/default/files/2024-05/AWSTMRO_2024-6.pdf), pp. 20–21. Discusses long new-generation engine repair cycles, limited repair capacity and StandardAero’s advance parts provisioning.
- **O2 — Indeed, “Working at StandardAero: Employee Reviews.”** [Reviews](https://www.indeed.com/cmp/Standardaero/reviews), reviews displayed through 2026. Anonymous and unverified; some allege training, parts-availability and turnover problems, while others cite safety and workplace-community strengths.
- **O3 — Reddit, r/aviationmaintenance, “PT6A-140A repair.”** [Discussion](https://www.reddit.com/r/aviationmaintenance/comments/1nqjrhm/pt6a140a_repair/). Anonymous and unverified; it illustrates that customer experience and authorization can differ by engine variant and location.

## Baseline financial inputs

### Trailing twelve months

The TTM period is the year ended September 30, 2026. Each amount is calculated as fiscal 2025 plus nine months ended September 30, 2026 less nine months ended September 30, 2025. The calculation was rechecked in PowerShell using decimal arithmetic. [P1, statements of operations and cash flows pp. 5–9; P2, statements of operations and cash flows; calculation script]

TTM revenue was **$6,384.019 million**, net income attributable to StandardAero was **$348.648 million**, D&A was **$195.528 million**, capex was **$83.018 million**, and working-capital investment was **$142.656 million**. These are derived amounts.

Working-capital investment includes the cash effects of accounts receivable, contract assets, inventories, prepaid items, accounts payable and accrued liabilities, contract liabilities, related-party balances and income taxes. The TTM cash-flow effect was negative $142.656 million; the owner-cash bridge therefore treats $142.656 million as a positive reinvestment use. [P1, cash-flow statement pp. 8–9; P2, cash-flow statement]

### Owner cash bridge

The unnormalized TTM owner cash calculation is:

\[
348.648 + 195.528 - 83.018 - 142.656 - 180.998 - 33.142 + 134.616
= \mathbf{238.978}
\]

Where:

- Net income attributable to common: **$348.648 million**, derived.
- Plus D&A: **$195.528 million**, derived.
- Less capex: **$83.018 million**, derived.
- Less working-capital investment: **$142.656 million**, derived.
- Less acquired licences and other intangible assets: **$180.998 million**, derived.
- Less business acquisitions: **$33.142 million**, derived.
- Plus net borrowing: **$134.616 million**, derived as debt proceeds less debt repayments and repayments of long-term financing arrangements.

The result is **$238.978 million of unnormalized TTM owner cash**. It deliberately does not add back $18.963 million of SBC because SBC was already expensed in net income. It also treats the large licence payment and acquisition spending as identified reinvestment. Whether portions of transformation costs or other company adjustments should be normalized is left for the valuation stages.

StandardAero’s adjusted free-cash-flow guidance is not equivalent to this bridge because the company’s measure excludes purchases of intangible assets, among other adjustments. [P6, guidance definitions]

### Five-year history

The following ratios are derived from the audited statements. Working-capital investment is positive when cash was invested and negative when working capital released cash. The 2021–2023 figures are from the IPO registration statement because StandardAero did not yet have five annual Exchange Act filings. [P2, financial statements and segment Note 19; P3, audited statements and Management EBITDA tables]

| Fiscal year | Revenue | Operating margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $3,479.886 | 4.531% | (0.883%) | 5.643% | 1.051% | (0.117%) | 0.000% |
| 2022 | $4,150.478 | 6.328% | (0.506%) | 4.704% | 0.994% | 3.469% | 0.000% |
| 2023 | $4,563.284 | 7.393% | (0.768%) | 4.319% | 1.208% | 2.176% | 0.000% |
| 2024 | $5,237.161 | 7.699% | 0.210% | 3.572% | 1.965% | 2.751% | 0.332% |
| 2025 | $6,062.513 | 9.090% | 4.576% | 3.194% | 1.359% | 2.680% | 0.218% |

The operating-margin improvement is factual as a derived historical result, not proof of a moat. Part of the net-margin improvement also reflects lower interest expense after IPO proceeds were used to repay and refinance debt: interest expense fell from $309.645 million in 2023 to $174.217 million in 2025. [P2, statements of operations and Note 8]

### Segment history

StandardAero reports two segments:

- **Engine Services, or ES:** maintenance, repair, overhaul, component repair and related engine services.
- **Component Repair Services, or CRS:** repair and overhaul of engine components and accessories.

Revenue is a sourced fact; margins below are derived from the company’s non-GAAP segment Management EBITDA. They are useful operating evidence but are not GAAP operating margins or owner cash. [P2, Note 19; P3, segment tables; P1, Note 19]

| Period | ES revenue | ES Management EBITDA margin | CRS revenue | CRS Management EBITDA margin |
|---|---:|---:|---:|---:|
| 2021 | $3,122.927 | 11.576% | $356.959 | 21.672% |
| 2022 | $3,723.313 | 12.024% | $427.165 | 22.632% |
| 2023 | $4,049.868 | 12.818% | $513.416 | 24.407% |
| 2024 | $4,644.739 | 13.153% | $592.422 | 26.119% |
| 2025 | $5,353.953 | 13.203% | $708.560 | 28.608% |
| TTM | $5,633.763 | 13.790% | $750.256 | 26.920% |

The TTM CRS margin is below 2025’s level. Management attributed recent variation to military timing, mix and productivity, but the company does not disclose platform-level margins sufficient to separate those effects. [P1, MD&A segment results pp. 35–39]

For the third quarter of 2026, material represented **67.868%** of cost of revenue, labor **24.232%**, and other cost **7.899%**, all derived from Note 19. Material availability and pricing are therefore central cash-flow and margin drivers. [P1, Note 19 cost-of-revenue table]

### One-offs and recurring adjustments

These amounts are sourced facts from the company’s Management EBITDA reconciliations, debt note and cash-flow statements. A company adjustment is not automatically non-recurring. Transformation, integration and broadly defined “other” costs recur across years, and SBC is recurring compensation.

| Period | Disclosed item and amount | Statement line or disclosure | Research treatment |
|---|---|---|---|
| 2021 | Integration/severance $12.761; acquisition costs $8.434; other $2.109 | Management EBITDA reconciliation | Flagged; no normalization decision |
| 2022 | Integration $4.717; acquisition costs $1.282; other $9.226 | Management EBITDA reconciliation | Flagged; no normalization decision |
| 2022 | Impairment $5.834, comprising approximately $2.2 of rental engines and $3.6 of an OEM licence | Cost of revenue; impairment/cash-flow disclosure | Identified impairment; company did not separately add it back in Management EBITDA |
| 2023 | Transformation $11.363; refinancing $19.921; debt extinguishment/modification $6.182; integration $1.374; acquisition $1.514; other $8.896 | Management EBITDA reconciliation; interest/debt note | Flagged; transformation and “other” may contain recurring costs |
| 2024 | Transformation $43.238; IPO $26.909; refinancing $23.700; debt extinguishment/modification $15.255; integration $2.782; acquisition $1.374; other $7.470; SBC $17.376 | Management EBITDA reconciliation; interest/debt note; SBC note | IPO/refinancing clearly event-specific; SBC remains an expense |
| 2025 | Transformation $26.028; integration $5.601; insurance recovery $(3.000); loss on disposal $2.764; secondary-offering costs $4.990; other $13.820; SBC $13.237 | Management EBITDA reconciliation; operating-expense disclosures | Flagged; “other” and transformation are not automatically one-offs |
| TTM | Transformation $14.915; integration $1.771; secondary-offering costs $2.022; other $12.648; SBC $18.963 | Derived from FY2025 plus 9M2026 less 9M2025 reconciliations | No normalization applied; SBC explicitly retained |

Insurance recoveries and disposal losses net to zero in the TTM reconstruction because both were in fiscal 2025 and the prior/current YTD comparison removes them. There were no TTM IPO, refinancing, debt-extinguishment or acquisition-cost adjustments in the company’s reconciliation. [P1, MD&A reconciliation; P2, MD&A reconciliation]

### Balance sheet, debt and excess assets

At September 30, 2026, StandardAero reported:

- Cash and cash equivalents: **$191.329 million**.
- Accounts receivable: **$912.770 million**.
- Contract assets: **$1,335.587 million**.
- Inventory: **$752.715 million**.
- Total current assets: **$3,251.825 million**.
- Derived net working capital: **$1,815.779 million**.
- Debt carrying amount: **$2,470.833 million**.
- Available liquidity, including revolver availability: **approximately $657.1 million**. [P1, balance sheet pp. 4–5; Note 8; MD&A liquidity pp. 39–42]

Gross debt principal was **$2,499.233 million**, consisting of:

| Instrument | Principal |
|---|---:|
| Term loan | $2,210.625 |
| Revolver | $270.000 |
| Finance leases | $17.640 |
| Other debt | $0.968 |
| **Total** | **$2,499.233** |

The term loan matures in 2031 and generally bears SOFR plus 2.0%; the revolver matures in 2029 and generally bears SOFR plus 1.5%. The weighted-average rate for the first nine months of 2026 was approximately 5.7%. [P1, Note 8]

Contractual debt and finance-lease maturities, including finance-lease interest, were:

| Period | Amount |
|---|---:|
| Remainder of 2026 | $6.035 |
| 2027 | $25.091 |
| 2028 | $24.113 |
| 2029 | $294.113 |
| 2030 | $24.113 |
| Thereafter | $2,134.733 |
| **Total contractual payments** | **$2,508.198** |

Subtracting $8.965 million of finance-lease interest, $16.704 million of discounts and $11.696 million of deferred financing charges reconciles to the $2,470.833 million carrying amount. [P1, Note 8 maturity table]

Operating leases are separate: their September 2026 liability was **$247.099 million**, with **$353.008 million** of undiscounted minimum payments. These should not be added to debt and then separately capitalized again. [P1, lease note]

**Minimum operating cash judgment:** $100 million. This is based on reported year-end cash of $57.982 million in 2023 and $102.581 million in 2024, the present revenue scale, sizeable payroll and material purchases, and volatile contract-asset and receivable balances. It is not company guidance.

On that basis, current excess cash is a derived **$91.329 million**. Approximately $1.5 million of restricted cash associated with an unconsolidated VIE at December 2025 is not treated as excess. No material marketable-securities portfolio was disclosed. [P2, cash and VIE disclosures; P1, balance sheet]

Derived net debt is therefore:

- Carrying debt less excess cash: **$2,379.504 million**.
- Gross principal less excess cash: **$2,407.904 million**.

The board authorized up to $1 billion of repurchases and management announced an intended **$350 million accelerated share repurchase** funded with cash and revolver borrowings after quarter-end. It had not been completed in P1/P6, so the excess-cash, debt and share figures are not adjusted pro forma. If completed as described, excess cash could fall to zero and debt could rise. [P1, Note 21; P6, repurchase discussion]

### Shares

The filing cover reports **328.231433 million shares outstanding on October 30, 2026**. [P1, cover]

The third-quarter diluted calculation included 6.091 million dilutive shares, but 5.823554 million restricted stock awards were already included in actual shares outstanding while excluded from the weighted-average basic denominator and then added to the diluted denominator. Adding all 6.091 million to the cover count would double-count those shares.

The best-supported valuation-date diluted count is therefore:

\[
328.231433 + (6.091000 - 5.823554)
= \mathbf{328.498879\ million}
\]

This is derived. The filing excluded approximately 2.2 million anti-dilutive securities for the quarter, and this estimate likewise excludes them rather than assuming a future share price. The unexecuted ASR is also excluded. [P1, Note 15 EPS table]

### Approximate return on invested capital

As a scale-level check, not a forecast:

- 2025 effective tax rate: **26.386%**, derived.
- 2025 NOPAT: **$405.666 million**, derived from operating income after the effective tax rate.
- Average invested capital: **$4,647.224 million**, derived from debt plus equity less excess cash, retaining goodwill and acquired intangibles.
- Approximate 2025 ROIC: **8.729%**.

For the TTM period:

- Effective tax rate: **24.194%**.
- NOPAT: **$471.422 million**.
- Average invested capital: **$4,936.433 million**.
- Approximate ROIC: **9.550%**.

These are judgments implemented through derived calculations. They are all-in corporate returns, not incremental returns on a particular licence, acquisition, shop expansion or engine program. The company does not disclose enough asset- or program-level profit and capital data to calculate those returns.

### Current company guidance

Management’s November 2026 fiscal-year guidance was: [P6, guidance table]

| 2026 measure | Guidance |
|---|---:|
| Revenue | $6,525–$6,645 |
| ES revenue | $5,770–$5,870 |
| CRS revenue | $755–$775 |
| Adjusted EBITDA | $905–$920 |
| ES Management EBITDA | $810–$820 |
| CRS Management EBITDA | $205–$210 |
| Adjusted free cash flow | $270–$300 |
| Adjusted diluted EPS | $1.57–$1.62 |

Management also guided commercial-aviation revenue to low-double-digit to mid-teens growth, military/helicopter to low-double-digit growth, and business aviation to high-single-digit to low-double-digit growth. Revenue guidance includes an expected elimination of approximately $300 million of material pass-through revenue. These are management’s current claims, not research assumptions.

## Company investigation

### Business model

StandardAero maintains, repairs and overhauls aircraft engines and components rather than manufacturing complete new engines. Its approximately 5,000 customers include commercial airlines, business-aviation operators, governments, militaries, helicopter operators, OEMs and other MRO providers. [P2, Item 1 pp. 6–10]

ES generates revenue through:

- Time-and-material contracts, where billed material and labor drive revenue.
- Fixed-price-per-event contracts, where repair scope and execution determine profit.
- A smaller number of utilization or flight-hour arrangements, where revenue follows engine use.
- Engine and component work performed under OEM authorizations, licences and technical specifications.

CRS repairs engine components and accessories. Its economics depend on repair yield, labor productivity, the extent to which used serviceable material can replace new OEM parts, throughput and customer mix. [P2, Item 1; revenue-recognition Note 3]

Contracts generally last one to 30 years, but many contain no minimum purchase commitment, some are terminable without penalty, and others specify only a minimum share of the customer’s work. Roughly 80% of revenue was generated under long-term agreements, yet that percentage is a contractual framework rather than guaranteed backlog. [P2, customer-contract discussion and Risk Factors]

At September 2026, remaining performance obligations were **$408.6 million**, with 47.2% expected to be recognized within two years. That figure excludes most fixed-price and time-and-material contracts with original durations of one year or less, so it is not a complete revenue backlog. [P1, Note 3]

The few operating drivers that most directly govern owner cash are:

1. Engine shop visits and component-repair volume by platform.
2. Material price, availability and pass-through treatment.
3. Labor availability, certification and productivity.
4. Fixed-price scope control, repair yield and turnaround time.
5. Receivable and contract-asset conversion into cash.
6. Licence, tooling, facility and acquisition spending needed for newer platforms.
7. Debt cost and leverage, because owner cash is measured after interest and includes net borrowing.

### End-market and platform mix

Fiscal 2025 revenue by end market was: [P2, Note 19]

| End market | Revenue |
|---|---:|
| Commercial aviation | $3,607.269 |
| Military and helicopter | $1,065.011 |
| Business aviation | $1,173.575 |
| Other | $216.658 |

This breadth reduces exposure to a single end market, but it does not itself stop a competitor from offering MRO services.

The installed aircraft fleet, engine age, flight utilization and required maintenance intervals create demand. However, mature engines eventually retire, while newer engines require new licences, tooling, repair development and technician training. A one-time qualification does not automatically transfer to another engine variant.

### Industry structure and competitors

The company competes with three groups:

- OEM-affiliated service businesses, including GE/CFM, Pratt & Whitney, Rolls-Royce, Safran and Honeywell.
- Independent MRO companies, including MTU Maintenance, ST Engineering, SR Technics, OGMA and Duncan Aviation.
- Airline captive shops, military depots and specialized component-repair businesses. [P2, Item 1, “Competition”]

OEMs occupy an unusually powerful position: they can be StandardAero’s licensor, proprietary-parts supplier, customer and competitor at the same time. OEMs control technical data and authorization for many programs and may require the use of OEM or designated suppliers. Alternative sources can require lengthy regulatory and technical approval. This creates barriers to unapproved entrants but also gives suppliers substantial bargaining power over StandardAero. [P2, supplier and competition Risk Factors]

StandardAero calls itself the largest independent pure-play aerospace engine aftermarket provider. That is a company claim. Neither its filings nor the located regulator records provide comparable market shares for all captive, OEM and independent competitors, so a defensible industry-share table cannot be established.

The main substitutes for StandardAero are OEM shops, another approved independent MRO, airline or military in-house maintenance, component replacement rather than repair, and engine retirement. Technology change attacks the economics where a new platform needs different approvals or where an old platform’s installed base declines.

Aviation Week’s outside reporting describes limited new-generation engine repair capacity and some shop visits lasting more than 200 days, and says StandardAero has pre-provisioned parts. This supports investigating capacity and working capital, but does not prove durable pricing power. The primary filings independently confirm supply delays, high material intensity, elevated inventory and contract assets, and capital spending for new platforms. [O1, pp. 20–21; P1, Risk Factors and cash-flow statement]

### Customers

One customer represented **13.8% of 2025 revenue**, down from 21.8% in 2024 and 24.7% in 2023. The four largest OEM customers represented approximately **36%**, **41%**, and **43%** of revenue in 2025, 2024 and 2023, respectively. [P2, customer-concentration disclosure]

Concentration has declined but remains material. The company does not disclose the customer’s identity, expiry schedule, program contribution, minimum purchase obligations or profitability. The absence of such data prevents a reliable customer-level retention or renewal calculation.

Customer bargaining power is substantial where:

- Contracts can be terminated without penalty.
- Contracts have no minimum volume.
- An airline, OEM or military customer can redirect work to another authorized provider.
- A large customer represents enough volume to negotiate price and turnaround commitments.

The countervailing factor is authorization and operational disruption: a customer cannot always move a particular engine variant instantly to an unapproved shop. That is platform-specific rather than universal customer lock-in.

### Suppliers

The four largest OEM suppliers accounted for a substantial majority of purchases. Exact purchase percentages were not disclosed. Material was almost 68% of third-quarter 2026 cost of revenue, demonstrating the economic importance of parts availability and pricing. [P2, supplier Risk Factors; P1, Note 19]

Supplier bargaining power is high because:

- Some licences require OEM parts or designated suppliers.
- Proprietary technical data and approved repair procedures can restrict alternatives.
- Alternative parts and repairs can require lengthy FAA or equivalent foreign certification.
- The same OEM may compete for the end customer.

StandardAero can sometimes use repaired or used serviceable material and can pre-provision parts, but the company does not disclose a quantified cost advantage or a proprietary supply source unavailable to competitors. These are execution tools, not established moats.

### Unit economics

The company does not disclose revenue, contribution margin, capital employed or cash conversion per engine shop visit, customer, repair, facility or platform. That missing disclosure matters because aggregate growth could combine high-return mature-platform work with capital-intensive new-platform entry.

The best available evidence is therefore aggregate:

- ES TTM Management EBITDA margin: **13.790%**, derived.
- CRS TTM Management EBITDA margin: **26.920%**, derived.
- Corporate TTM approximate ROIC: **9.550%**, derived judgment.
- Material: **67.868% of Q3 cost of revenue**, derived.
- TTM working-capital investment: **$142.656 million**, derived.
- TTM licence/intangible investment: **$180.998 million**, derived.

The large contract-asset balance of $1,335.587 million relative to TTM revenue reflects substantial work performed before unconditional billing. Contract terms, shop-visit length and billing milestones therefore materially affect cash conversion even if accounting margins remain stable. [P1, balance sheet and revenue Note 3]

StandardAero paid approximately **$180 million** in 2026 for an OEM licence from one partner. The filing does not disclose the OEM, engine platform, licence term, royalty schedule, minimum purchases or expected capital return. OEM licences are generally amortized over three to 30 years, but that accounting range does not identify this contract’s economic life. [P1, Note 6; P2, Note 2]

### Management and capital allocation

Paul McElhinney became president and CEO on October 1, 2026. He has approximately 35 years of aerospace experience. Former CEO Russell Ford became executive chair through December 31, 2026, after which McElhinney is expected to become chair. Daniel Satterfield has been CFO since January 2023 and previously held senior Honeywell Aerospace finance roles; Kimberly Ernzen became COO in May 2024 after a career at Raytheon. [P5, Item 5.02; P4, executive biographies]

The new CEO has not yet operated StandardAero through a full public-company fiscal year, so his capital-allocation record in the role cannot yet be measured.

Management incentives in 2025 weighted revenue at 10%, Management EBITDA at 50%, and company-defined “operating cash flow” at 40%. That cash-flow measure excludes interest, taxes and identified non-recurring items and is not the owner-cash definition used here. The 2025 annual incentive paid at 90% of target. Long-term equity opportunities were approximately 500% of salary for the CEO and 250% for the CFO. [P4, compensation discussion pp. 31–48]

The incentive plan rewards cash generation, but two caveats remain:

- Management EBITDA adds back transformation and other costs that have recurred.
- Company operating cash flow excludes interest and taxes, although common shareholders bear both.

Capital allocation has included:

- IPO proceeds of approximately **$1,202.8 million**, largely used to repay/refinance debt.
- Organic tooling, facilities and capex.
- New OEM licences, including the $180 million 2026 payment.
- Acquisitions, including Aero Turbine in 2024 for approximately $130.7 million.
- Share repurchases of approximately $150.1 million through September 2026 and an announced but uncompleted $350 million ASR.
- No expected regular cash dividend. [P2, IPO, debt and acquisition notes; P1, cash-flow statement and Notes 6/21]

Aero Turbine contributed approximately $64.5 million of 2025 revenue, but StandardAero does not disclose its standalone earnings, cash flow or invested-capital return. Approximately $126.7 million of its purchase price was allocated to customer relationships and goodwill. Its financial success therefore cannot yet be established from disclosed data. [P2, acquisition note]

The announced ASR would return capital while increasing revolver usage unless operating cash finances it. Given elevated working capital, the $180 million licence payment and approximately $2.5 billion of gross debt, execution and funding are material capital-allocation questions rather than a completed fact.

### Governance and ownership

As disclosed in the 2026 proxy:

| Holder | Shares | Ownership |
|---|---:|---:|
| Carlyle | 84.587 million | 25.4% |
| T. Rowe Price | 35.295 million | 10.6% |
| BlackRock | 19.735 million | 5.9% |
| GIC | 19.094 million | 5.7% |
| Paul McElhinney | 0.288 million | Less than 1% |

These percentages use the proxy record date and may differ from valuation-date ownership. [P4, beneficial-ownership table pp. 49–51]

Under the stockholders agreement, Carlyle could designate six of nine directors while owning at least 25%, four directors below 25% but at least 15%, two below 15% but at least 5%, and none below 5%. Its reported 25.4% stake was close to the first threshold. StandardAero also has a classified board. [P4, board rights and governance pp. 11–20]

Related-party arrangements included:

- Carlyle advisory fees of approximately $2.4 million annually until the agreement ended October 2, 2026.
- A GIC fee arrangement that ended January 29, 2026.
- Underwriting fees to related parties of approximately $2.4 million in March 2025, $1.9 million in May 2025 and $2.9 million in January 2026.
- Approximately $3.7 million of 2025 expense involving CFGI, a Carlyle portfolio company, of which approximately $3.2 million had been paid; no new third-quarter 2026 expense was reported. [P2, related-party note; P1, Note 13]

The termination of advisory agreements reduces ongoing related-party payments, but Carlyle’s board rights and ownership remain relevant.

### Reporting and internal controls

PwC issued an unqualified opinion on the 2025 financial statements but an adverse opinion on internal control over financial reporting. Material weaknesses involved insufficient trained accounting resources, monitoring and period-end controls, complex estimates, and information-technology general controls. Revenue recognition was a critical audit matter. [P2, auditor reports pp. 71–74]

Management reported that the material weaknesses were still not remediated at September 30, 2026, and internal control remained ineffective. [P1, controls and procedures pp. 43–46]

This does not establish that reported financial statements are misstated, but it raises the risk of errors in estimates, contract accounting, systems access and closing procedures. The issue is not resolved until management completes remediation and the external auditor provides a clean ICFR opinion.

### Litigation, regulation and environmental exposure

StandardAero reported no individual legal proceeding expected to have a material adverse effect and described current litigation as ordinary-course. That is management’s assessment rather than a guarantee about future claims. [P1, Legal Proceedings p. 47]

The business depends on FAA, Department of Defense, foreign aviation and export approvals. Government work is subject to FAR/DFARS, truthful cost or pricing requirements, audit and suspension/debarment remedies. Facilities and technicians must maintain applicable certifications. [P2, Item 1 and regulatory Risk Factors]

StandardAero states that it has FAA Organization Designation Authorization and supplemental type-certificate capabilities. The FAA explains that ODA grants delegated authority under continuing FAA oversight; STC and major-repair ODAs can approve defined design or repair data. This is a real current regulatory position, but authority is limited to the approved functions and can be overseen, restricted or revoked. [P2, Item 1; P7, ODA overview and Order 8100.15C]

The company has known or suspected environmental contamination at some current and former facilities. It stated that known current compliance and remediation obligations were not expected to be material, but did not provide a comprehensive quantified upper bound. [P2, environmental Risk Factors]

The filings identify trade restrictions, tariffs, export controls, privacy rules, procurement changes and aviation regulation as risks. No specific pending rule change with a quantified company-level financial effect was disclosed. New FASB standards disclosed in the filings primarily concern reporting presentation and disclosure rather than a demonstrated change in business economics.

### Outside views and contrary evidence

Outside evidence was used only to identify issues:

- Aviation Week’s capacity and long-turnaround discussion is consistent with the filed supply-chain and working-capital evidence. It does not establish that StandardAero captures the economic benefit rather than absorbing higher inventory and delay costs. [O1; P1, Risk Factors and cash-flow statement]
- Anonymous Indeed reviews allege localized training, parts and turnover problems; other reviews cite safety and workplace strengths. The specific allegations cannot be verified. The primary filings independently confirm competition for skilled technicians, training requirements and the operational risk of labor shortages. [O2; P2, human-capital and labor Risk Factors]
- The Reddit PT6A discussion suggests that reputation and capability do not automatically extend to every variant and geography. The anecdote is unverified; the primary evidence supports only the broader fact that approvals are platform- and function-specific. [O3; P2, Item 1; P7]

These sources do not change any baseline figure or create a forecast assumption.

## Required concluding tables

### Baseline

All figures are USD millions. Positive working-capital investment is a cash use; acquisition spending uses a positive-outflow convention, so fiscal 2025’s negative amount is a cash receipt/adjustment. [P1, financial statements pp. 4–9; P2, financial statements; calculation script]

| Line | Latest fiscal year: 2025 | Current YTD: 9M 2026 | Prior-year YTD: 9M 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue — fact/derived TTM | 6,062.513 | 4,783.999 | 4,462.493 | **6,384.019** |
| Net income attributable to common — fact/derived TTM | 277.417 | 270.007 | 198.776 | **348.648** |
| D&A — fact/derived TTM | 193.664 | 147.193 | 145.329 | **195.528** |
| Capex — fact/derived TTM | 82.408 | 67.343 | 66.733 | **83.018** |
| Working-capital cash effect — derived | (162.500) | (348.087) | (367.931) | **(142.656)** |
| Working-capital investment — derived cash use | 162.500 | 348.087 | 367.931 | **142.656** |
| Purchases of intangibles — fact/derived TTM | 30.403 | 180.595 | 30.000 | **180.998** |
| Business acquisitions — fact/derived TTM | (1.285) | 33.142 | (1.285) | **33.142** |
| SBC, retained as expense — fact/derived TTM | 13.237 | 15.743 | 10.017 | **18.963** |
| Net borrowing — derived | (25.507) | 251.047 | 90.924 | **134.616** |
| Unnormalized owner cash — derived | 171.548 | 39.080 | (28.350) | **238.978** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Exclusive or semi-exclusive OEM authorizations on specified engines, including the RB211-535, AE 1107/2100/3007, HTF7000 and Safran Arriel families | Cornered resource | Retained access to authorized aftermarket demand and, where contractually provided, OEM technical data, parts economics, warranty recognition or use of the OEM name | Existing OEM-granted exclusive or semi-exclusive in-licences that another independent shop cannot simply reproduce; StandardAero states it is the only independent North American provider on the named programs [P2, Item 1, OEM authorizations] | Contract expiry or non-renewal, revocation for noncompliance, OEM insourcing, rival authorization, platform retirement, or an OEM change in commercial terms | **Outcome-dependent**: barrier exists now, but contract expiries, renewal economics and platform lives are not disclosed |
| Current FAA and equivalent foreign certifications, together with FAA ODA/STC and repair-approval authority | Regulatory and reimbursement standing | Eligibility to perform regulated work and, within delegated scope, approve defined designs or repairs more directly, supporting customer access and turnaround | Issued approvals, certified facilities and personnel, approved quality systems, and continuing FAA oversight; a new entrant must qualify before legally providing the work [P2, Item 1; P7] | Revocation, restriction, failure to renew or maintain personnel/facility qualifications, rule change, or displacement by another already-approved provider | **Structural** if maintained beyond year 10, but narrow: it deters unapproved entrants and does not prevent competition from existing certified OEM and independent shops |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| “Largest independent pure-play” position, historical growth, market share, installed base or rising margins | Result mistaken for cause; comparative shares are not disclosed and size alone does not stop OEM or approved independent competition | Evidence of scale and historical execution; not a growth or terminal-return foundation without a barrier |
| Approximately 80% of revenue under long-term agreements | Cushion or result mistaken for cause; many contracts have no minimum volume and some are terminable without penalty | Cash-flow stability and customer-concentration risk |
| Approximately 5,000 customers and diversified commercial, military, helicopter and business-aviation exposure | Cushion or diversification | Outcome resilience and funding risk, not pricing power |
| First independent North American LEAP-1A/1B Premier MRO provider | Head start; the filing does not show permanent exclusivity or a cost/yield result rivals cannot match | Later assessment of LEAP execution, licensing and ramp risk |
| $180 million 2026 OEM licence | Contingent or unproven; partner, platform, contract life, royalties and return are undisclosed | Reinvestment requirement and later outcome assumptions |
| Company patents, trade secrets and Reliability Centered Maintenance tools | Contingent/unproven protected IP; patent numbers, expiries, claim scope and measurable economic benefit are not disclosed | Investigate if later evidence identifies enforceable IP and associated benefit; currently nowhere in terminal economics |
| More than a century of operating history and reputation | Brand assertion without a measured price premium, customer preference or lower acquisition cost | Qualitative customer-trust and execution evidence only |
| Required aviation maintenance and fleet growth | Market opportunity; it attracts OEM and independent competitors | Industry demand and outcome probability |
| New-platform repair development, tooling, facilities, technician training, capex and R&D | Capability claim unless tied to exclusive authorization or demonstrated unmatched yield/cost | Reinvestment, execution and program-ramp risk |
| Component repair quality, turnaround time and used serviceable material | Product merit or operating capability that rivals may match; no quantified protected advantage disclosed | Margin and execution assumptions |
| Pre-provisioned inventory and supplier relationships | Capability/support rivals may obtain; no exclusive input source established | Working-capital, availability and supplier-risk analysis |
| Recurring revenue or remaining performance obligations | Cushion/result; RPO excludes much short-duration work and does not equal total backlog | Near-term revenue visibility |
| Customer contracts as universal switching costs | Rejected: termination rights, weak minimums and multiple approved alternatives prevent a company-wide lock-in finding | Platform-specific customer-retention assessment only |
| Skilled workforce, culture and management expertise | Capability claim; no measured result that rivals cannot reproduce, with outside evidence also identifying localized labor/training concerns | Execution and labor-risk assessment |
| Liquidity and revolver access | Cushion, not structural funding advantage; no evidence of capital unavailable to rivals | Funding and solvency risk |
| Partnerships, grants or OEM support available on non-exclusive programs | Support rivals can obtain | Program execution and funding |
| Network effects | No evidence that each additional user, supplier or complement increases the product’s value to other users | Nowhere |
| Counter-positioning | No evidence incumbents avoid StandardAero’s model because copying it would cannibalize a protected profit pool | Nowhere |
| Distribution or ecosystem control beyond specific licences | No evidence that customers or complements are inaccessible to rival approved shops | Nowhere |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What are the platform, term, renewal, royalty and minimum-purchase economics of the $180 million licence? | The payment and general three-to-30-year intangible-life range are disclosed, but the partner, platform and contract economics are not. [P1, Note 6; P2, Note 2] | Contract exhibit, platform identification, licence term, royalty/minimum-purchase schedule and platform-level profit/capital disclosure |
| Will the $1.336 billion contract-asset balance and working-capital build convert to cash, or is more capital structurally required? | 9M2026 contract assets used $263.884 million of cash and receivables used $257.237 million; management cites billing and collection timing. [P1, cash-flow statement and MD&A] | FY2026 cash-flow statement, contract-asset aging, billing milestones, collections, DSO and program-level working-capital disclosure |
| What are LEAP and other new-platform shop visits, revenue, repair yield, margin and invested capital? | StandardAero discloses authorization and capacity investment but not platform unit economics. [P2, Item 1; P1, MD&A] | Platform-level visits, revenue, contribution margin, turnaround, repair yield, licence/tooling investment and returns |
| How durable are the largest customer relationships? | One customer was 13.8% of 2025 revenue and the four largest OEM customers were 36%; contracts can lack minimums or be terminable. [P2, customer disclosures and Risk Factors] | Customer identities, contract expiry and renewal dates, termination rights, minimum shares, profitability and renewal outcomes |
| Can StandardAero offset OEM supplier pricing and parts scarcity? | The four largest OEM suppliers account for a substantial majority of purchases, and material was 67.868% of Q3 cost of revenue. [P2, supplier Risk Factors; P1, Note 19] | Purchase concentration, contract price-escalation/pass-through clauses, parts fill rates, alternative approvals and used-material penetration |
| Why did CRS TTM margin fall from its 2025 level, and is it mix or execution? | CRS Management EBITDA margin was 28.608% in 2025 and 26.920% TTM; management cites military timing, mix and productivity. [P1, MD&A; P2, Note 19] | Platform/customer margin bridge, repair yield, labor hours, pricing and subsequent-period margins |
| When will the internal-control weaknesses be remediated? | PwC gave an adverse ICFR opinion for 2025, and management still reported ineffective controls at September 2026. [P2, auditor report; P1, controls pp. 43–46] | Management remediation completion followed by a clean external-auditor ICFR opinion |
| How much of the announced $350 million ASR will be funded with debt, and at what final share count and price? | The authorization and intended cash/revolver funding are disclosed, but execution was not complete. [P1, Note 21; P6] | Subsequent filing showing completion price, shares retired, cash used, revolver draw and post-transaction debt |
| How quickly will mature-platform demand erode relative to new-platform authorization and repair development? | Mature engines support present demand, while newer variants require separate licences, repair data, tooling and approvals; platform fleet and retirement data are not disclosed. [P2, Item 1 and Risk Factors; P7] | Independent installed-fleet and retirement data reconciled with company shop visits, authorizations, capacity and platform revenue |