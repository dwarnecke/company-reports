# Broadcom Inc. (NASDAQ: AVGO) — Research Stage

**Valuation date: November 12, 2026**

All amounts are USD millions unless stated otherwise. Labels: **S** = sourced fact; **D** = derived from sourced inputs; **J** = judgment. No market quote, analyst estimate, reverse DCF, outcome, or probability was used. There was no preceding stage report to correct.

The calculations were reproduced in PowerShell with decimal arithmetic: [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261113T000657Z-3e90/workings/01-research-baseline.ps1).

## Evidence register

All online sources were retrieved November 12, 2026, between 18:07 and 18:27 CST.

- **S1 — Primary:** Broadcom Inc., [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm), filed December 18, 2025. Principal locators: Business and IP, filing pp. 4–9; risks, pp. 13–24; MD&A, pp. 34–43; financial statements, pp. 47–50; revenue, Note 2, pp. 55–61; acquisition accounting, Note 4; cash and factoring, Note 5, pp. 64–65; income taxes, pp. 80–82; segments, Note 13, pp. 83–84; restructuring, Note 15, pp. 86–87.
- **S2 — Primary:** Broadcom Inc., [Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm), filed September 10, 2026. Locators: cover and statements, filing pp. 1–5; remaining performance obligations and cash/factoring, pp. 10–11; EPS, p. 13; debt, pp. 15–17; segments, pp. 19–20; commitments, pp. 20–21; MD&A, pp. 23–31; risks, pp. 32–49.
- **S3 — Primary:** Broadcom Inc., [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1730168/000173016824000139/avgo-20241103.htm), filed December 20, 2024. Locators: Consolidated Statements of Operations and Cash Flows; VMware and EUC acquisition/disposition notes; restructuring and debt notes.
- **S4 — Primary:** Broadcom Inc., [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1730168/000173016823000096/avgo-20231029.htm), filed December 14, 2023. Locators: Consolidated Statements of Operations and Cash Flows, filing pp. 50–53; restructuring and legal-settlement note, pp. 85–86.
- **S5 — Primary:** Broadcom Inc., [FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1730168/000173016822000118/avgo-20221030.htm), filed December 16, 2022. Locators: Consolidated Statements of Operations and Cash Flows; restructuring, debt-extinguishment and investment tables.
- **S6 — Primary:** Broadcom Inc., [FY2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1730168/000173016821000153/avgo-20211031.htm), filed December 17, 2021. Locators: Consolidated Statements of Operations and Cash Flows; restructuring and debt notes.
- **S7 — Primary:** Broadcom Inc., [2026 definitive proxy statement](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085691/d49254ddef14a.htm), filed March 2, 2026. Locators: beneficial ownership; board independence; executive compensation; related-party transactions.
- **S8 — Primary:** Broadcom Inc., [Form 8-K—CFO transition](https://www.sec.gov/Archives/edgar/data/1730168/000119312526140574/d109450d8k.htm), Item 5.02, lines 86–105, filed June 2026.
- **S9 — Primary:** Broadcom Inc., [Form 8-K—AI infrastructure backstop](https://www.sec.gov/Archives/edgar/data/1730168/000119312526434271/d148323d8k.htm), Item 2.03, lines 79–84, filed October 27, 2026.
- **S10 — Primary:** Broadcom Inc., [Q3 FY2026 results and Q4 guidance, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000076/avgo-08022026x8kxex99.htm), filed September 2, 2026; “Fourth Quarter Fiscal Year 2026 Business Outlook.”
- **S11 — Primary counterparty filing:** Anthropic PBC, [Amendment No. 2 to Form S-1](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm), filed November 10, 2026. Locators: Broadcom lease arrangement, lines 6,586–6,592 and 14,835–14,869; convertible notes, lines 14,341 and 29,372–29,383; September 2026 cash, revenue and cash-flow statements.
- **S12 — Primary regulator:** European Commission, [Case M.10806—Broadcom/VMware decision](https://ec.europa.eu/competition/mergers/cases1/202520/M_10806_10624386_6538_3.pdf), July 2023. Locators: virtualization shares, decision pp. 101–104; FC-HBA market and entry, pp. 135–140; customer concerns, pp. 164–165; commitments/remedies.
- **S13 — Primary regulator:** U.S. FTC, [FTC Charges Broadcom with Illegal Monopolization; Orders Semiconductor Supplier to Cease Anticompetitive Conduct](https://www.ftc.gov/news-events/news/press-releases/2021/07/ftc-charges-broadcom-illegal-monopolization-orders-semiconductor-supplier-cease-its-anticompetitive), July 2, 2021.
- **S14 — Outside industry estimate:** IDC, [Semiconductor Market Outlook](https://www.semi.org/sites/semi.org/files/2025-09/1%20%EA%B9%80%EC%88%98%EA%B2%B8_IDC%20Semiconductor%20Market%20Outlook.pdf), slide 17.
- **S15 — Outside industry estimate:** 650 Group, [Ethernet and AI networking presentation](https://www.oiforum.com/wp-content/uploads/650-Group-February-2025-OIF-Presentation-rev2.pdf), slide 30.
- **S16–S19 — Primary competitor filings:** NVIDIA, [FY2026 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), Item 7 and financial statements; Marvell, [FY2026 10-K](https://www.sec.gov/Archives/edgar/data/1835632/000183563226000011/mrvl-20260131.htm), statements and end-market table; Cisco, [FY2026 10-K](https://www.sec.gov/Archives/edgar/data/858877/000085887726000132/csco-20260725.htm), statements and product-category revenue; Nutanix, [FY2026 10-K](https://www.sec.gov/Archives/edgar/data/1618732/000119312526394793/ntnx-20260731.htm), statements and ARR disclosure.
- **S20–S21 — Outside leads, not treated as established facts:** Ars Technica, [“A long, costly road ahead for customers abandoning Broadcom’s VMware”](https://arstechnica.com/information-technology/2025/01/a-long-costly-road-ahead-for-customers-abandoning-broadcoms-vmware/), January 2025; practitioner discussion on [r/vmware](https://www.reddit.com/r/vmware/comments/1ichsnn), January 2025.

## Required deliverable tables

### Baseline

TTM equals FY2025 plus the 39 weeks ended August 2, 2026, less the comparable 39 weeks ended August 3, 2025. All inputs are sourced facts; TTM values are derived.

| Line | Latest fiscal year FY2025 | Current YTD FY2026 | Prior-year YTD FY2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 63,887 S | 71,089 S | 45,872 S | **89,104 D** |
| Net income attributable to common | 23,126 S | 29,747 S | 14,608 S | **38,265 D** |
| D&A | 8,775 S | 6,531 S | 6,542 S | **8,764 D** |
| Capital expenditure | 623 S | 1,013 S | 386 S | **1,250 D** |
| Current operating working-capital investment | 4,882 D | 9,996 D | 3,860 D | **11,018 D** |
| Other long-term operating reinvestment | 3,618 D | (1,036) D | 2,295 D | **287 D** |
| Stock compensation, memo only | 7,568 S | 6,287 S | 5,373 S | **8,482 D** |
| Gross profit | 43,294 S | 49,028 S | 31,045 S | **61,277 D** |
| Operating income | 25,484 S | 35,306 S | 17,976 S | **42,814 D** |

Sources: S1, Consolidated Statements of Operations and Cash Flows, filing pp. 47–50; S2, statements, filing pp. 2–5. Working-capital investment reverses the cash-flow sign of changes in receivables, inventory, payables, employee compensation and other current assets/liabilities.

### Segments

Broadcom’s segment operating income is its CODM measure before unallocated SBC, acquired-intangible amortization, restructuring, acquisition costs and certain other corporate items.

| Segment | Revenue, FY2025 | Revenue, FY2024 | Operating income, FY2025 | Operating income, FY2024 |
|---|---:|---:|---:|---:|
| Semiconductor solutions | 36,858 S | 30,096 S | 21,232 S | 16,759 S |
| Infrastructure software | 27,029 S | 21,478 S | 20,765 S | 13,977 S |
| Unallocated corporate costs | — | — | **(16,513) S** | **(17,273) S** |
| **Total** | **63,887 S** | **51,574 S** | **25,484 S** | **13,463 S** |

Source: S1, Note 13, filing pp. 83–84.

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Rolling semiconductor patent, trade-secret and proprietary-process portfolio | Semiconductor solutions | Protected IP | Supports licensing income, differentiated performance and some pricing power | More than 19,000 issued patents, trade secrets, customer-specific designs and internally controlled FBAR/III-V processes already exist | Individual patents expire, are invalidated or designed around; trade secrets leak; architectures substitute away from protected technology. Stated patent expirations span 2025–2044 | **Structural** for the renewed portfolio; individual patents are time-boxed |
| Proprietary enterprise-software source code and associated IP | Infrastructure software | Protected IP | Prevents direct copying and supports license and support revenue | Customers generally receive executable functionality rather than source code; copyrights and trade secrets are already embedded in VMware, CA and security products | Source leakage, legal challenge, open-source or cloud substitution, or architecture displacement | **Structural** |
| Custom-silicon design-cycle lock-in | Semiconductor solutions | Switching costs and lock-in | Retains production demand and NRE recovery during a customer’s deployed accelerator/network generation | Years of customer-specific co-design, validation, software integration, process qualification and non-resalable custom silicon create time and redesign costs | The next architecture/design award, customer insourcing, competitor replacement or technology substitution | **Time-boxed** to each design generation |
| Workload, data, compatibility and operational migration costs | Infrastructure software | Switching costs and lock-in | Retains support, subscription and license demand and enables non-cancellable upfront license economics | Installed mission-critical workloads, application compatibility, retraining, migration expense/outage risk and contractual termination provisions | Completed migration to public cloud, Nutanix, Microsoft, Red Hat or another platform; regulation or commercial concessions reduce the cost | **Structural**, but actively eroded by customer migration and supplier pricing power |
| Fibre Channel HBA market structure and OEM qualification | Semiconductor solutions | Efficient scale and entry deterrence | Retains OEM design slots and demand in a narrow market with few suppliers | The EC found Broadcom and Marvell were the two material suppliers; entry required roughly 18–24 months of engineering plus 6–9 months of OEM qualification | Fibre Channel demand depletion, successful new entry, Marvell displacement, or use of the EC interoperability/source-code remedies | **Outcome-dependent** on Fibre Channel remaining economically relevant |

Evidence: S1, Business/IP and competition, filing pp. 4–9; S2, risks, pp. 32–49; S12, FC-HBA entry and remedies, pp. 135–140. The VMware migration-cost evidence is supported directionally by the regulator’s customer record, while S20–S21 are only outside leads.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| AI accelerator and networking market growth | Market opportunity; growth attracts NVIDIA, Marvell, hyperscaler internal design and new capital | Outcome probabilities and operating assumptions |
| AI design wins, RPO and backlog | Result or contingent demand, not the barrier causing it | Revenue conversion and counterparty-risk assumptions |
| Revenue growth, margins and market share | Result mistaken for cause | Evidence used to test whether the actual barriers are producing benefits |
| TSMC relationship and fabless manufacturing | Support rivals can also obtain; it also creates supplier concentration | Supplier and execution risk |
| Product speed, power efficiency and VCF feature quality | Product merit until protected by a demonstrable barrier | Product competitiveness and outcome probabilities |
| Engineering talent, management quality, culture, R&D or capex spending | Capability claim without separate evidence that rivals cannot replicate the result | Execution probability and cost structure |
| Product breadth, recurring revenue and liquidity | Cushion or diversification; it buys time but does not block a rival | Funding, volatility and survivability |
| $126.8 billion of purchase commitments, equipment financing and Broadcom’s backstop | Funding and reinvestment exposure, not a competitive barrier | Cash reinvestment, counterparty and balance-sheet risk |
| Malaysian and Singapore tax concessions | Time-boxed government support, not a customer or competitive barrier | Tax assumptions; material concessions expire in 2028 and 2030 |
| Open Ethernet standards/ecosystem | Rivals can join an open standard; this is not a proprietary network effect | Market adoption and product demand |
| Broadcom brand or trust | No measured price premium or preference was found | Nowhere as a moat; investigate only if measurable evidence emerges |
| Installed base considered alone | Result mistaken for cause | Only the underlying migration, compatibility and qualification costs count |
| Head start in custom AI silicon | Temporary unless protected by renewed design wins, IP or switching costs | Outcome probabilities |
| AI leases and financing structures | Counterparty and funding structure | Owner-cash reinvestment, credit and recovery risk |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How much of the $179.2 billion RPO becomes cash revenue at attractive margins? | RPO was $179.2 billion at August 2, 2026, with about 25% expected in the following 12 months; it includes a large custom-AI contract. S2, Note 2, p. 10 | Delivery schedules, cancellation/acceptance clauses, product gross margin, cash collections and contract-asset movement |
| What is Broadcom’s maximum exposure to the AI-infrastructure counterparty? | The Q3 filing described a $29 billion maximum backstop; the October 8-K states $43 billion. Anthropic says assignments did not increase aggregate rent, but the documents do not explicitly reconcile the two guarantees. S2, Note 10; S9, Item 2.03; S11, lease-arrangement footnotes | Full financing and lease agreements or a subsequent filing reconciling the $29 billion and $43 billion figures |
| Can Anthropic fund the committed equipment and rent? | Anthropic reports substantial liquidity and positive operating cash flow, but also approximately $125.2 billion of five-year rent and $161.2 billion of aggregate Broadcom/financing-entity equipment leases. S11 | Actual revenue, free cash flow, equity and debt funding, restricted-cash terms, collateral and Broadcom payment history |
| Who are the concentrated AI and distribution customers, and how durable are their orders? | One distributor represented 46% of YTD revenue; five end customers represented about half. S2, risks, pp. 32–49 | Named-customer disclosure, direct-versus-distribution economics, customer-level order and renewal history |
| How much VMware pricing uplift survives customer migration? | Company filings show stronger software revenue and high segment margin; the EC record and outside practitioner reports identify price, bundling and migration concerns. S1; S2; S12, pp. 164–165; S20–S21 | Cohort renewals, seats/workloads, churn, ARR and customer migration-completion data |
| What is normalized working-capital and equipment reinvestment? | TTM current working-capital investment was $11.0 billion, while capex was only $1.25 billion; receivables, inventory and commitments rose sharply. S1; S2 | Quarterly collections, factoring, inventory consumption, contract assets, rack-payment timing and supplier advances |
| Is custom-AI silicon lock-in renewed after each architecture generation? | Current design wins and customer-specific engineering establish lock-in only within the current generation. S1; S2 | Successive-generation awards, customer insourcing, yields, performance/cost comparisons and share by customer |
| What return did the VMware acquisition earn? | Consideration and accounting are disclosed, but Broadcom says standalone results became impracticable after integration and does not disclose segment assets. S3; S1 | Incremental acquired cash flows, invested capital, retention and segment asset data |
| What is the normalized tax rate after incentives and unusual benefits? | FY2024 contained a large intra-group IP-transfer tax expense; FY2025 included statute/settlement and excess-SBC benefits; concessions expire in 2028/2030. S1, income-tax note, pp. 80–82 | Cash taxes by jurisdiction, concession-renewal terms, CAMT utilization and an ordinary-period tax reconciliation |

## Valuation date and security

The shell returned **November 12, 2026**, in the America/Chicago timezone.

The security is **Broadcom Inc. common stock, $0.001 par value, ticker AVGO, listed on the Nasdaq Global Select Market**. Broadcom is incorporated in Delaware. The latest filing cover shows a single traded common class; 100 million preferred shares are authorized but none were outstanding at August 2, 2026. This research therefore relates to AVGO common, not a separate economic or voting class. Sources: S2, cover and balance sheet; S9, cover.

## Baseline inputs

### TTM owner-cash bridge

The policy-prescribed bridge produces:

\[
38{,}265 + 8{,}764 - 1{,}250 - 11{,}018 - 287 - 4{,}721
= 29{,}753
\]

| Bridge line | TTM amount | Classification |
|---|---:|---|
| Net income attributable to common | 38,265 | D |
| Plus D&A | 8,764 | D |
| Less capex | (1,250) | D |
| Less current working-capital investment | (11,018) | D |
| Less other long-term operating reinvestment | (287) | D |
| Plus net borrowing | **(4,721)** | D; debt repayment exceeds new borrowing |
| **Preliminary, unnormalized owner cash** | **29,753** | **D** |

SBC is already expensed in net income and is **not** added back. This is not yet normalized for one-offs, unusual tax items, factoring, or the prospective AI-equipment obligations. It is therefore a baseline cash bridge, not sustainable owner earnings.

TTM ratios were:

- Gross margin: **68.77% D**
- Operating margin: **48.05% D**
- Net margin: **42.94% D**
- D&A/revenue: **9.84% D**
- Capex/revenue: **1.40% D**
- Current working-capital investment/revenue: **12.37% D**
- Other long-term operating reinvestment/revenue: **0.32% D**
- SBC expense/revenue: **9.52% D**

Sources: S1, statements pp. 47–50; S2, statements pp. 2–5. Reproduction: working script cited above.

### Working-capital reconciliation

The large TTM investment is not an arbitrary balance-sheet change. It is the negative of operating cash-flow changes in receivables, inventory, payables, employee compensation, and other current assets/liabilities:

| Period | Receivables | Inventory | Payables | Employee compensation | Other current items | WC investment |
|---|---:|---:|---:|---:|---:|---:|
| FY2025 | (2,717) | (510) | (118) | 300 | (1,837) | **4,882 D** |
| YTD FY2026 | (6,544) | (2,253) | 2,313 | (619) | (2,893) | **9,996 D** |
| Prior YTD | (2,066) | (420) | (236) | (110) | (1,028) | **3,860 D** |
| **TTM** |  |  |  |  |  | **11,018 D** |

The growth in receivables and inventory is especially important because Broadcom also sold receivables without recourse: $7.401 billion in FY2025, $5.900 billion in FY2024, $3.975 billion in FY2023, and $3.950 billion in YTD FY2026 versus $5.651 billion in the prior YTD. Those sales accelerate reported operating cash collections and complicate comparisons. Sources: S1, Note 5, pp. 64–65; S2, pp. 10–11.

### Five-year history

| FY | Revenue | Gross margin | Operating margin | Common net margin | D&A/revenue | Capex/revenue | WC investment/revenue | Other LT reinvestment/revenue | SBC/revenue | Year-end cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 27,450 | 61.36% | 31.03% | 23.45% | 22.01% | 1.61% | (0.61)% | 1.07% | 6.21% | 12,163 |
| 2022 | 33,203 | 66.55% | 42.84% | 33.80% | 15.01% | 1.28% | 3.67% | 1.31% | 4.62% | 12,416 |
| 2023 | 35,819 | 68.93% | 45.25% | 39.31% | 10.71% | 1.26% | 2.40% | 2.19% | 6.06% | 14,189 |
| 2024 | 51,574 | 63.03% | 26.10% | 11.43% | 19.41% | 1.06% | 5.13% | 3.86% | 11.13% | 9,348 |
| 2025 | 63,887 | 67.77% | 39.89% | 36.20% | 13.74% | 0.98% | 7.64% | 5.66% | 11.85% | 16,178 |

All dollar inputs are sourced from S1 and S3–S6, Consolidated Statements of Operations and Cash Flows; ratios are derived. FY2021 and FY2022 common net income deducts preferred dividends from consolidated net income.

The series spans the pre-VMware period, the November 2023 acquisition, and two post-closing years. The accounting mix changed materially: lower gross margin and higher D&A/SBC in FY2024 were followed by software integration and stronger reported profitability in FY2025. Working-capital and other operating reinvestment increased much faster than conventional PP&E capex.

### Current company guidance

For Q4 FY2026, a quarter that had ended by the valuation date but had not yet been reported, Broadcom guided to approximately:

- **$34.8 billion of revenue**
- **$21.7 billion of AI semiconductor revenue**
- **66% adjusted EBITDA margin**

These are management’s non-GAAP projections, not baseline facts or forecast assumptions adopted here. Source: S10, “Fourth Quarter Fiscal Year 2026 Business Outlook.”

### Segment TTM economics

| Segment | TTM revenue | TTM segment operating income | TTM segment margin |
|---|---:|---:|---:|
| Semiconductor solutions | 59,435 D | 36,057 D | 60.67% D |
| Infrastructure software | 29,669 D | 23,713 D | 79.93% D |
| Unallocated corporate costs | — | (16,956) D | — |
| **Consolidated** | **89,104 D** | **42,814 D** | **48.05% D** |

The segment figures are not equivalent to consolidated operating economics because $16.956 billion of TTM costs—including SBC and acquired-intangible amortization—are outside segment profit. Sources: S1, Note 13; S2, segment table pp. 19–20.

### One-offs and normalization record

| Period | Item, amount and statement line | Treatment for later normalization |
|---|---|---|
| FY2021 | $149 restructuring plus $16 impairment/disposal within restructuring and other; $198 debt-extinguishment loss; $45 sale proceeds with the gain not separately disclosed | Separately identify restructuring and debt loss; sale gain cannot be established |
| FY2022 | $55 restructuring plus $7 impairment/disposal; $100 debt-extinguishment loss; $169 investment loss in other income | Separately identify; determine recurrence of investment marks |
| FY2023 | $36 restructuring, $204 IP litigation settlement, and $8 impairment/disposal, totaling $248; $252 acquisition-related expense | The $204 Caltech item and acquisition costs are identifiable; ordinary restructuring policy remains a judgment |
| FY2024 | $1,787 VMware-related restructuring; $549 acquisition-related expense, including $255 of VMware transaction expense; $157 debt-extinguishment loss | Identifiable integration and financing costs |
| FY2024 | EUC sale: $3.5 billion cash consideration; $12 pretax loss and $273 after-tax loss from discontinued operations | Discontinued operation; exact disposal gain components are not separately disclosed |
| FY2024 | Intra-group IP-transfer tax expense: 39.6% × $9,916 pretax income = **$3,926.736 D** | Unusual tax item |
| FY2025 | $597 restructuring plus $70 held-for-sale impairment; $216 acquisition-related expense; $138 debt-extinguishment loss | Identifiable unusual items |
| FY2025 | Business-sale cash proceeds of $300; exact gain not separately disclosed | No unsupported normalization amount |
| FY2025 | Statute expiration/settlement tax benefit: −7.9% × $22,729 = **$(1,795.591) D** | Unusual tax benefit |
| FY2025 | Excess-SBC tax benefit: −9.6% × $22,729 = **$(2,181.984) D** | Volatile tax benefit, though related to recurring equity compensation |
| FY2025 | $1,321 CAMT valuation-allowance expense | Separately identifiable tax item |
| TTM | Restructuring/impairment and related items: **$466 D**; acquisition-related expense: **$14 D**; debt-extinguishment loss: **$181 D** | Derived as FY2025 + current YTD − prior YTD |
| YTD FY2026 | $315 gain from reversal of an excise-tax accrual | Identifiable gain |

Sources: S1, tax and restructuring notes pp. 80–82 and 86–87; S2, statements, Note 9 and MD&A; S3–S6, corresponding notes.

A precise TTM tax normalization cannot be produced from the available tables because Broadcom discloses several tax-reconciliation items only annually, while the TTM crosses two fiscal years. The exact sale gains also are not disclosed. The unnormalized $29.753 billion owner-cash figure should therefore not be presented as normalized earnings.

### Balance sheet, debt and excess assets

At August 2, 2026:

- Cash and cash equivalents were **$23.975 billion S**, including approximately $5.050 billion of time deposits, $5.251 billion of money-market funds and $2.987 billion of Treasury bills. Broadcom did not report these amounts as restricted. S2, cash note, pp. 10–11.
- Minimum operating cash is set at **$10.000 billion J**. This is grounded in five year-end balances of $9.348–$16.178 billion, the company’s larger current scale and $20.8 billion of current liabilities. It is not management guidance.
- Excess cash is therefore **$13.975 billion D**.
- Debt principal was **$61.079 billion S**; carrying debt was $59.419 billion, comprising $2.252 billion current and $57.167 billion long-term. S2, pp. 15–17.
- Debt principal less excess cash was **$47.104 billion D**.
- Broadcom reported $1.606 billion of earnings permanently reinvested abroad and a related $169 million deferred tax liability at FY2025, but it did not identify a trapped cash balance. No unsupported “trapped cash” deduction is made. S1, income-tax note.

| Contractual debt maturity | Principal |
|---|---:|
| Remainder of 2026 | 2,252 |
| 2027 | — |
| 2028 | 5,127 |
| 2029 | 2,405 |
| 2030 | 6,406 |
| Thereafter | 44,889 |
| **Total** | **61,079** |

Broadcom reported compliance with its debt covenants. Source: S2, debt note, pp. 15–17.

### Shares

- Cover-page common shares outstanding: **4,773,629,865 S**, as of August 28, 2026. S2, cover.
- Q3 weighted-average basic shares: 4,766 million; dilutive effect of equity awards: **121 million S**; diluted weighted-average shares: 4,887 million. S2, EPS note, p. 13.
- Best-supported valuation-date diluted estimate:  
  **4,773.629865 million + 121 million = 4,894.629865 million shares D**.

This is an approximation, not a transfer-agent count at November 12. The actual dilutive effect is price-sensitive, and no later filing supplies both an updated outstanding count and a current treasury-stock-method calculation.

### AI commitments and financing exposure

This is the largest disconnect between conventional capex and the company’s prospective reinvestment burden.

- Purchase commitments increased from **$132 million at FY2025 to $126.821 billion at August 2, 2026**, primarily legally binding inventory-related commitments. The disclosed schedule was $1.110 billion for the remainder of 2026, $52.674 billion in 2027, $72.952 billion in 2028 and $85 million in 2029. Other commitments were $3.941 billion. S1, commitments note; S2, Note 10, pp. 20–21.
- The Q3 filing disclosed a potential maximum **$29 billion** backstop and financing entities able to issue as much as **$42 billion** of convertible notes; no notes had been issued at that filing date. S2, Note 10.
- The October 27 8-K disclosed a **$43 billion maximum potential backstop**, calculated as 72.5% of specified differences. This is the latest Broadcom figure. S9, Item 2.03.
- The $29 billion and $43 billion amounts are **not added together**: Broadcom has not said they are cumulative, and Anthropic says the assignments did not increase aggregate rent. The filings still do not explicitly reconcile them.
- Anthropic identifies itself as the counterparty and reports approximately **$125.2 billion** of five-year rent, excluding interest, and **$161.2 billion** of aggregate Broadcom/financing-entity equipment leases. Those figures are on a different basis from Broadcom’s purchase commitments and backstop, so they also cannot be added mechanically. S11, lease footnotes.
- At September 30, 2026, Anthropic reported $95.6 billion cash, $36.3 billion short-term investments, and $2.6 billion restricted cash, primarily collateral; nine-month revenue was $33.2 billion, operating loss $1.3 billion, and operating cash flow $6.6 billion. These facts show meaningful funding capacity but do not eliminate the counterparty exposure. S11, statements and lease footnotes.
- The prospective racks, inventory and guarantees mean the historical **1.40% TTM capex/revenue ratio materially understates the capital tied to AI delivery**. The accounting may initially appear in inventory, working capital, supplier commitments or financing support rather than PP&E.

## Company investigation

### Business model

Broadcom operates two reportable segments.

**Semiconductor solutions**

The segment sells:

- Custom AI accelerators/XPU and related platform technology
- Ethernet switching, routing, NIC, PHY and optical components
- Wireless RF filters, connectivity and touch-control products
- Storage adapters, PCIe/SAS/RAID and Fibre Channel products
- Broadband, industrial and other mixed-signal products

Customers include hyperscale cloud and AI operators, OEMs, distributors and systems integrators. Product revenue is generally unit volume multiplied by negotiated selling price and recognized upon control transfer. Custom-silicon arrangements can also contain non-recurring engineering revenue recognized over development as work progresses. IP royalties are recognized from customer usage or sales. S1, Business and Note 2, pp. 4–9 and 55–61.

The main owner-cash drivers are custom-AI design awards and shipment volume, networking content per cluster, wireless product cycles, product mix, semiconductor yields and supplier pricing, receivables/inventory requirements, R&D/SBC and the cash timing of AI-equipment commitments.

**Infrastructure software**

The segment includes VMware Cloud Foundation and private-cloud infrastructure, CA mainframe and enterprise software, Symantec/Carbon Black security and Fibre Channel SAN-management software.

Customers are large enterprises, financial institutions and governments. The economic terms depend heavily on contract language:

- Non-cancellable licenses can be recognized upfront when control transfers.
- Agreements with termination-for-convenience rights are recognized daily or ratably during the enforceable period.
- Support is recognized ratably.
- Professional services are recognized over time.

Broadcom reports that most new software agreements do not contain termination-for-convenience rights, helping produce upfront license revenue. YTD FY2026 license revenue was $7.184 billion. This increases reported margin and cash potential, but also makes contract timing and renewals important when comparing periods. Sources: S1, Note 2; S2, Note 2 and MD&A.

The primary owner-cash drivers are VMware renewal pricing and retention, new non-cancellable licenses, mainframe and security renewal activity, support costs, integration savings, SBC/amortization excluded from segment results and customer migration away from Broadcom platforms.

### Industry structure and competitors

Broadcom participates in several markets rather than one coherent industry, so no single market-share statistic represents the company.

| Market | Available share evidence | Structure and principal competitors |
|---|---|---|
| AI accelerator value | IDC estimated CY2Q25 NVIDIA 85.2%, Broadcom 10.3%, Marvell 2.1%, AMD 1.8%, other 0.5% | NVIDIA dominates merchant accelerators; Broadcom and Marvell compete in custom ASICs; hyperscalers can insource designs. IDC’s Broadcom ASIC value is an outside estimate, not a filed number |
| Merchant data-center switching silicon | 650 Group’s chart indicates roughly 70% for Broadcom on a trailing basis; approximate visual reading | Broadcom competes with NVIDIA, Marvell and internally designed silicon. Systems vendors include Cisco and Arista |
| Server virtualization | EC’s 2021 volume evidence: VMware 40–50%, Microsoft 20–30%, IBM/Red Hat 10–20%; the Commission believed VMware’s actual share was likely above the range but below its 70–80% revenue share | Public cloud, Microsoft, Red Hat and Nutanix are material substitutes. Evidence is regulator-grade but stale |
| Fibre Channel HBA | EC found a two-supplier market: Broadcom and Marvell | Narrow market, long engineering and OEM qualification; also exposed to protocol substitution |
| Wireless RF/connectivity | No reliable current Broadcom share found | Qualcomm, Skyworks, Qorvo and internal customer designs |
| Storage connectivity | No reliable aggregate share found | Marvell and internal/OEM alternatives |
| Enterprise security/mainframe | Product boundaries prevent one useful aggregate share | Microsoft, Cisco, Palo Alto, CrowdStrike, IBM, BMC and specialist vendors |

Sources: S12, S14 and S15. The IDC and 650 Group figures are independent estimates and are not used to select assumptions.

Latest-filed competitor economics illustrate the very different models:

| Company | Revenue | Gross margin | Operating margin | Relevant concentration |
|---|---:|---:|---:|---|
| Broadcom, TTM | 89,104 D | 68.8% D | 48.1% D | Semiconductor and infrastructure software |
| NVIDIA, FY2026 | 215,938 | 71.1% | 60.4% | Compute and networking revenue 193,479 |
| Marvell, FY2026 | 8,194.6 | 51.0% | 16.1% | Data center 6,100.3, about 74% |
| Cisco, FY2026 | 63,325 | 64.5% | 24.3% | Networking product revenue 34,668 |
| Nutanix, FY2026 | 2,853.5 | 86.8% | 9.6% | ARR 2,548.8 |

Sources: S16–S19, consolidated statements and segment/end-market tables. These are not directly comparable with Broadcom segment margins because Broadcom excludes large unallocated expenses from segment profit.

Entry threats differ by market. Semiconductor entry requires architecture expertise, EDA/IP, foundry access, packaging, validation and customer design qualification, but well-funded hyperscalers and NVIDIA/Marvell can bear these costs. Software entry is easier at the product layer than migration at the customer layer: public cloud and Nutanix can offer alternatives, while replacing installed workloads remains expensive and slow.

### Customers and suppliers

**Customers and channels**

- One semiconductor distributor represented **46% of YTD FY2026 revenue**.
- Broadcom’s five largest end customers represented approximately **50% of revenue**.
- Distributors represented **56% of YTD revenue**.
- Distribution agreements are generally non-exclusive, do not require minimum purchases and can be terminated. S2, risks, pp. 32–49.

This concentration gives a small number of customers and the distributor meaningful bargaining power. It also means reported distributor sales can precede ultimate consumption and should be read alongside receivables, inventory and channel returns.

**Suppliers**

- TSMC manufactured approximately **95% of Broadcom’s semiconductor wafers in FY2025**.
- Broadcom generally has purchase orders rather than broad long-term guaranteed foundry capacity, allowing TSMC to reprice or reprioritize.
- More than three-quarters of manufacturing materials came from five suppliers in YTD FY2026, up from roughly two-thirds in FY2025.
- Some products and materials are single-sourced.
- Broadcom’s Fort Collins FBAR and Breinigsville indium-phosphide facilities are sole internal sources for certain products.
- Assembly/test partners include TSMC, ASE, Foxconn, Amkor and SPIL.

Sources: S1, Business and risks; S2, risks, pp. 32–49.

The manufacturing structure is capital-light in reported PP&E but supplier-heavy. TSMC concentration is therefore not a cost moat: TSMC can serve competitors and has bargaining power over Broadcom.

### Unit economics and return on capital

Broadcom does not disclose units shipped, ASPs, product-family COGS, customer acquisition cost or customer-level contribution profit. A true per-chip, per-cluster or per-software-customer unit-economic model cannot be established.

The best disclosed proxies are:

- Semiconductor TTM segment margin: **60.67% D**
- Software TTM segment margin: **79.93% D**
- Consolidated TTM operating margin after unallocated costs: **48.05% D**
- Consolidated TTM working-capital investment: **12.37% of revenue D**
- Conventional capex: only **1.40% of revenue D**, but this excludes much of the prospective AI-rack/inventory commitment

Broadcom also does not disclose segment assets, so segment ROIC cannot be reproduced. At August 2, 2026, goodwill and acquired intangibles were approximately **$97.8 billion and $26.3 billion**, respectively, making any return calculation highly sensitive to acquisition accounting and asset attribution. Sources: S2, balance sheet and segment note.

For VMware, total consideration was approximately $86.290 billion and net cash purchase cost approximately $79.648 billion after acquired cash. Broadcom states that standalone VMware results became impracticable to present after integration. The acquisition’s incremental return therefore cannot be separated from the reported software segment. Source: S3, VMware acquisition note; S1, subsequent reporting.

### Management and capital allocation

Hock Tan has led Broadcom and its predecessors since March 2006. Amie Thuener became CFO in June 2026 after serving as Alphabet’s chief accounting officer/controller. Sources: S1, management; S8, Item 5.02.

Five-year cash allocation, FY2021–FY2025:

| Use/source | Amount | Classification |
|---|---:|---|
| Cash acquisitions, net | 26,285 | D |
| Dividends | 41,845 | D |
| Open-market repurchases | 22,450 | D |
| Shares withheld for employee taxes | 13,691 | D |
| Net borrowing | 15,114 | D |

In YTD FY2026 Broadcom paid $9.281 billion of dividends, spent $8.450 billion on repurchases and repaid $6.054 billion more debt than it issued. Sources: S1 and S3–S6, cash-flow statements; S2, cash-flow statement.

Reported revenue and margins improved following VMware integration, but this does not by itself establish an adequate acquisition return. The absence of acquired standalone cash flow and segment assets is the decisive limitation.

Compensation is strongly performance-oriented in form: approximately 96% of the CEO’s and 95% of other named executives’ target compensation was variable. Tan received a front-loaded PSU award with vesting tied partly to FY2028–FY2030 AI revenue and service/holding conditions. The proxy reports $205.278 million of SEC compensation for FY2025, versus a supplemental annualized amount of $35.035 million. AI-revenue incentives reward scale, but do not directly require owner cash flow or return on invested capital. Source: S7, executive-compensation tables and PSU description.

The filings identify dependence on Hock Tan but no employment contract or key-person insurance. Source: S1, risk factors.

### Governance and ownership

Broadcom has one outstanding common class and no controlling shareholder.

The proxy reported:

- Vanguard: 468.545 million shares, 9.9%, based on its cited Schedule 13G
- BlackRock: 347.024 million, 7.3%
- Henry Samueli: 85.560 million, 1.8%
- Hock Tan: 0.908 million, below 1%
- All directors and executives as a group: 89.467 million, 1.9%

The institutional filings cited by the proxy predate the proxy by more than a year, so these are not November 2026 holdings. Samueli had 16.175 million shares pledged, approximately 0.3% of common shares; this creates potential forced-sale risk but not control. Source: S7, beneficial-ownership table.

Seven of eight director nominees were classified as independent, and the CEO and chair roles were separated. Related transactions were described as ordinary-course and arm’s-length purchases or sales with entities connected to directors or management, but counterparties and amounts were not disclosed. The audit committee maintains a related-party approval policy. Source: S7, governance and related-party sections.

PwC has audited Broadcom since 2006 and issued unqualified opinions on the FY2025 financial statements and internal control. The sole critical audit matter was infrastructure-software revenue recognition, reflecting judgment around termination rights, upfront license recognition and allocation among license/support/services. This identifies an audit-sensitive area, not evidence of misstatement. S1, auditor report, pp. 45–46. Broadcom reported no material Q3 change in internal control. S2, controls section.

### Litigation and regulation

- Broadcom reports ordinary-course litigation and says it does not currently expect pending matters to have a material adverse effect, but often cannot estimate a loss range. This is management’s assessment, not proof of zero exposure. S2, legal proceedings/Note 9.
- The 2023 Caltech IP settlement required $160 million of payments over five years. S4, legal and restructuring note.
- The FTC’s 2021 order prohibited specified exclusive or loyalty arrangements involving certain broadband and set-top-box semiconductor products. S13.
- The EC approved VMware subject to interoperability, API/support/certification, source-code licensing and organizational-separation commitments designed to protect Marvell and possible future FC-HBA entrants. The commitments run for ten years following closing, approximately through November 2033. S12, commitments.
- The EC remedy is evidence **against** treating control of VMware as an unrestricted distribution moat for Broadcom’s FC-HBA products.
- Broadcom is exposed to U.S. EAR/entity-list restrictions, tariffs, antitrust rules, privacy/cyber requirements, environmental and recycling rules, and hazardous-material regulation. Q3 management said tariffs had not then produced a material financial impact, but policies remained changeable. S2, risk factors.
- Preferential tax arrangements in Malaysia and Singapore are scheduled to expire in 2028 and 2030. S1, income-tax note.
- No primary evidence was found for a presently quantified material litigation loss beyond disclosed settlements and accruals.

### Outside views and contrary evidence

Outside reports and practitioner comments describe VMware renewal increases, bundling dissatisfaction and migrations lasting many months. Ars cited an unnamed customer reporting roughly fourfold pricing and Gartner estimates of 18–48 months and substantial per-VM migration costs; a Reddit enterprise practitioner alleged roughly 300% renewal inflation. S20–S21.

These are not verified company-wide facts. They are useful because they identify what the primary evidence should be tested for:

- Broadcom’s filings confirm high software margin, substantial upfront license revenue and contract terms that can reduce cancellation rights.
- The EC’s pre-acquisition customer record independently documented concern about post-merger pricing, bundling and lock-in. S12, pp. 164–165.
- The company does not disclose VMware churn, workload losses, seats, renewal cohorts or migration completion, so the size and durability of the pricing benefit remain unresolved.

## Findings

Broadcom combines unusually strong current semiconductor and software economics with an equally unusual prospective reinvestment and counterparty structure.

The defensible competitive barriers are narrower than the headline results: protected IP, customer-specific semiconductor design cycles, enterprise-software migration costs and the efficient scale of the Fibre Channel HBA niche. Market growth, AI backlog, installed base, TSMC access, product quality and reported margins are not independent moats.

The TTM baseline is $89.104 billion revenue, $38.265 billion common net income and $29.753 billion preliminary unnormalized owner cash. That cash figure is burdened by $11.018 billion of working-capital investment and $4.721 billion of net debt repayment, and it must not be normalized upward by adding back SBC.

Historical capex materially understates forward capital needs. Broadcom reported $126.821 billion of purchase commitments, a latest disclosed maximum potential $43 billion backstop and a counterparty reporting $125.2 billion of rent obligations. The documents do not allow those figures to be added or fully reconciled, making contract conversion, cash timing and counterparty recovery the central unresolved research issues.

The strongest evidence against moat durability is customer and supplier concentration, VMware migration pressure, TSMC dependence, hyperscaler insourcing, regulatory remedies and the need to renew custom-silicon wins every architecture generation.