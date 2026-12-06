# Cadence Design Systems, Inc. — Weigh stage

**Ticker:** CDNS  
**Security:** Cadence Design Systems, Inc. common stock, Nasdaq Global Select Market  
**Valuation date:** November 15, 2026, read from PowerShell in America/Chicago  
**Units:** USD millions unless stated otherwise

Classification: **F** = sourced fact, **D** = derived from sourced facts, **J** = judgment. Probabilities and forecast envelopes are judgments based only on primary evidence. No market quotation, analyst estimate, consensus forecast, price target, or reverse DCF was used.

## Conclusion

Five distinct mechanisms remain after investigation:

1. Cadence turns agentic AI and its expanded physical-engineering portfolio into an incremental paid platform.
2. Its existing EDA renewal engine continues to compound, but AI is mainly defensive and D&E remains supplementary.
3. Core EDA remains healthy, but repeated acquisitions and integration spending consume too much owner cash.
4. Open, multi-vendor agentic workflows and stronger integrated competitors erode Cadence’s core position outside China.
5. Cadence’s ex-China business remains sound, but export controls and local substitution remove most China revenue.

The highest probability is **Renewal engine at 43%**. Present evidence strongly supports continuing demand and near-term revenue visibility but does not yet establish a separately monetized AI profit pool or an acceptable return on the $3.124 billion D&E acquisition. **Agentic platform receives 24%**, leaving a combined 67% probability that Cadence’s competitive position remains strong without an acquisition-driven owner-cash impairment.

The unfavorable probabilities are **15% Acquisition treadmill**, **10% Open workflow shift**, and **8% China decoupling**. These are not generic downside bands: each has a different cause, observable evidence, and owner-cash consequence.

## Baseline carried into the outcomes

| Indicator | Amount | Classification | Interpretation |
|---|---:|---|---|
| TTM revenue, September 2026 | $6,132.096 | **D** | Starting operating scale |
| TTM net income | $1,380.619 | **D** | Already after interest, tax, minority claims and SBC expense |
| TTM D&A | $384.718 | **D** | Elevated by acquired intangibles |
| TTM capex | $204.295 | **D** | 3.33% of revenue |
| TTM working-capital investment | $311.745 | **D** | 5.08% of revenue, including inventory and liability movements |
| TTM net borrowing | $150.000 | **D** | Revolver borrowing; not assumed to persist |
| Owner cash before other reinvestment | $1,399.297, or 22.82% of revenue | **D** | Net income + D&A − capex − working-capital investment + net borrowing |
| TTM acquisition cash | $2,322.272 | **D** | Dominated by D&E |
| Owner cash after acquisition cash | $(922.975), or (15.05)% | **D** | Not treated as a normal annual run rate, but demonstrates acquisition funding requirements |
| FY2026 revenue guidance midpoint | $6,402.000 | **D** | From management’s $6.387–$6.417 billion range |
| FY2026 GAAP operating-margin guidance midpoint | 28.7% | **D** | Current margin anchor |
| FY2026 management CFO less capex | $1,760.000, or 27.49% of guided revenue | **D** | Not policy owner cash because CFO adds back SBC and contains other non-owner-cash adjustments |
| Backlog | $8,200 | **F** | 128.08% of FY2026 guided revenue midpoint |
| Next-12-month RPO | $4,200 | **F** | 65.60% of FY2026 guided revenue midpoint |
| TTM recurring-revenue mix | 78% | **F** | Down from 80% one year earlier; hardware, IP, SD&A and acquisitions increased upfront mix |
| China TTM revenue | $855.573, or 13.95% of revenue | **D** | Material but not controlling geographic exposure |

Sources: [W1]–[W3]. Calculations reproduce in the accompanying PowerShell script.

## Candidate investigation

### 1. Agentic AI: incremental platform or defensive feature?

Evidence supporting an incremental platform:

- Cadence reported more than 100 active AI Super Agent customer engagements, 20% Core EDA growth, 16 new digital/signoff full-flow wins, 24% IP growth and 30% System Design and Analysis growth in Q3 2026. These are company-reported facts, not independent market measurements. [W2]
- ChipStack was in early deployment at Altera, NVIDIA, Qualcomm and Tenstorrent. Customer statements in Cadence’s announcement cited roughly 10× improvement in selected Altera verification work and up to 4× on three Tenstorrent design blocks. [W6]
- Socionext stated that it was deploying InnoStack in production, while Cadence and NVIDIA reported more than ten early AgentStack deployments. [W5, W7]
- Cadence’s architecture can use its own post-trained models, frontier models or open-weight models, while deploying in Cadence cloud, public cloud or customer-controlled on-premises environments. This addresses customer security and model-choice objections. [W5]

Contrary evidence:

- The first Maestro models were available only to selected early-access customers in Q4 2026. The cited 30% quality and 5× token-efficiency results were initial workflow results selected and reported by Cadence. [W5]
- Cadence has not disclosed paid production seats, incremental annual contract value, pricing, usage, renewal, gross margin, churn, or revenue attributable to Maestro or the Super Agents.
- Analysts repeatedly asked about monetization and revenue attribution. Management explained that Cadence intends to monetize agents and orchestration and benefit from increased calls to underlying tools, but supplied no quantified commercial result or multi-year target. [W4]
- Siemens launched its own multi-tool Fuse EDA AI Agent with open third-party integration, NVIDIA infrastructure and physics-based verification. Siemens therefore provides primary evidence that domain agents, model choice and NVIDIA support are not exclusive to Cadence. [W11, W12]
- TSMC identifies Cadence, Synopsys and Siemens as major certified partners. Foundry qualification is important, but the relationship is multi-vendor rather than exclusive. [W13]

Disposition: retained as **O1 Agentic platform**, while the possibility that AI mainly defends and increases consumption of the existing tools is retained separately as **O2 Renewal engine**. The missing paid-production evidence is the principal reason O1 does not receive the highest probability.

### 2. Existing EDA renewal engine

Support:

- Approximately 78% of TTM revenue was recurring, and the $8.2 billion backlog included $4.2 billion expected in the following twelve months. [W1–W3]
- Cadence’s beginning backlog was expected to supply approximately 64% of FY2026 revenue. Backlog has risen from $5.8 billion in 2022 to $8.2 billion at Q3 2026. [W3]
- Q3 Core EDA revenue grew 20%, including 16 reported full-flow wins. Software growth contributed across all six reported geographies during 9M26. [W1, W2]
- EDA licenses commonly run two to three years, while retraining, flow reconstruction, requalification and tape-out risk impede rapid switching. The European Commission found that customers nevertheless mix best-of-breed products and that competition varies by individual tool. [W16]

Contrary evidence:

- TTM recurring mix declined from 80% to 78%; the remaining mix is more exposed to hardware deliveries, IP timing and upfront SD&A sales. [W1, W3]
- Backlog includes $0.9 billion of non-cancelable commitments for which customers had not selected specific products. Actual recognition timing can change with installations, deliveries, modifications and terminations. [W1]
- Cadence does not disclose organic revenue, seat growth, renewal rate, realized price, functional-market share or competitive loss rates.
- The strongest current growth occurred during an unusually strong hardware and acquisition period. It should not be treated as an indefinite organic growth rate.

Disposition: retained as **O2 Renewal engine**. It is the leading outcome because the contractual base and current competitive results are observable, while a separate AI revenue layer is not.

### 3. D&E integration and acquisition reinvestment

Support for successful expansion:

- D&E adds structural analysis, acoustics and multibody dynamics to Cadence’s existing electronics, CFD, BETA CAE and multiphysics portfolio. [W9]
- SD&A revenue grew 30% in Q3 2026. Cadence cited PCB, advanced packaging, Millennium and physical-SDA demand. [W2]
- AuraStack links electrical, thermal and mechanical analysis and includes the acquired MSC Nastran and Marc solvers. Cadence presented customer deployments involving NVIDIA, TSMC, Socionext, FORVIA HELLA and Schneider Electric. [W8]

Evidence of financial risk:

- Total D&E consideration was $3,123.931 million, including $2.2 billion cash and 3.2 million Cadence shares valued at $902.2 million. Goodwill was $2,170.179 million, or **69.47% D** of consideration; identifiable intangibles were $1,248 million, or **39.95% D**. The totals exceed consideration because liabilities were assumed. [W1]
- Management stated on the Q3 call that D&E would contribute roughly $160 million of partial-year 2026 revenue—**2.50% D** of guided revenue—but little operating profit in 2026. Management expects improvement in 2027, but this is a forward statement rather than achieved evidence. [W4]
- The 9M26 pro forma table showed $4,755.577 million revenue versus $4,691.982 million reported, a $63.595 million difference **D**, and $978.842 million pro forma net income versus $992.483 million reported, a $(13.641) million difference **D**. The filing explicitly says the table is not indicative of results actually achieved or future results. [W1]
- Q3 GAAP operating margin declined 5.6 percentage points, to 26.2% from 31.8%. Acquisition amortization, integration expense, restructuring and SBC contributed to the gap between GAAP and management’s non-GAAP measure. [W2]
- Cadence has repeatedly acquired businesses: BETA CAE, Secure-IC, Artisan, VLAB, D&E and several smaller transactions. Treating acquisition cash as automatically non-recurring would therefore overstate owner cash.

Disposition: successful cross-selling is a required condition of **O1**; acceptable but non-transformative integration belongs to **O2**; sustained low returns and repeated acquisition spending drive **O3 Acquisition treadmill**.

### 4. Global competitive and open-workflow shift

Evidence supporting erosion risk:

- Siemens’ Fuse Agent is explicitly designed to orchestrate Siemens and third-party tools using an open MCP architecture, multiple models and NVIDIA infrastructure. Open orchestration can reduce the benefit of controlling every layer of an EDA stack. [W11, W12]
- Synopsys reported 42% Q3 revenue growth, led by EDA, Design IP returning to growth and Ansys. Most of the reported growth was acquisition-related, so it is not evidence of equivalent organic share gains, but it confirms that Cadence faces a larger silicon-to-systems competitor. [W10]
- TSMC certifies multiple suppliers, and the European Commission found that sophisticated customers combine best-of-breed tools. [W13, W16]
- Cadence’s own risk factors identify foreign competitors, open-source alternatives and customer-developed solutions as potential substitutes. Export restrictions can accelerate their adoption. [W1]
- Agentic layers could lower retraining, scripting and workflow-reconstruction costs—the mechanisms supporting Cadence’s switching-cost moat.

Contrary evidence:

- Cadence reported 16 full-flow wins, strong recurring growth and gains across core digital, verification and analog tools. [W2]
- Customer-specific data, scripts, tool qualification and tape-out risk remain barriers even when the orchestration layer is open.
- Siemens’ and Cadence’s claimed AI results are selected vendor claims. No independent benchmark establishes that rivals have matched Cadence across production flows.

Disposition: retained as **O4 Open workflow shift**. This is defined by global ex-China competitive displacement, not merely slower semiconductor demand.

### 5. China regulation and substitution

Evidence supporting decoupling:

- China contributed $855.573 million, or 13.95%, of TTM revenue. Q3 China revenue was $255.2 million, 16% of the quarter. [W1]
- Temporary 2025 EDA license requirements reduced China revenue before BIS rescinded them. Cadence warns that future restrictions could lead customers to foreign or open-source alternatives and accelerate China’s technology-independence policy. [W1]
- Cadence remains subject to three years of probation, compliance reporting and annual audits after its export-control guilty plea. Failure to comply could produce further proceedings or denial of export privileges. [W1, W18]
- BIS’s affiliates-rule suspension was formally extended only through January 10, 2027. The post-2027 regulatory position is unresolved. [W14]
- Losing 70%–90% of current China revenue would remove $598.901–$770.016 million, equal to **9.77%–12.56% D** of current consolidated revenue before mitigation or growth elsewhere.

Contrary evidence:

- Q3 2026 China revenue increased 4% year over year, and 9M26 China revenue increased 35%. Decoupling has not occurred in reported results. [W1]
- The affiliates rule remains suspended at the valuation date.
- No customer accounts for 10% or more of total revenue, reducing single-customer exposure.
- There is no reported post-settlement compliance breach.

Disposition: retained as **O5 China decoupling**. It applies only if the ex-China core remains consistent with O2. If ex-China displacement also becomes material, the company is classified under O4, preventing the tails from overlapping. A separate probation-breach or export-privilege-denial outcome was investigated but rejected because no post-settlement violation is evidenced.

### 6. Hardware, financing and other cross-cutting conditions

Hardware is not retained as a separate outcome. It affects the timing, margins and working-capital requirements inside each outcome:

- Hardware had another record quarter, but management acknowledged that deliveries and installations make quarterly revenue lumpy. [W2, W4]
- Inventory rose $145.279 million, or 47.86%, from FY2025 to September 2026. Management said the build supported backlog and that it did not then reflect capacity or supply constraints. [W1, W4]
- The outcome bridges therefore retain 3.5% capex and positive working-capital investment even in the mature paths.

Financing assumptions:

- Cadence had $1.452 billion cash and $2.650 billion debt principal at September 2026, including $500 million due September 2027. It was in covenant compliance and stated that cash, operating cash flow and financing capacity were sufficient for the 2027 notes and operating requirements. [W1]
- Every outcome assumes **zero persistent net borrowing**. Temporary repayment or refinancing belongs in the model-stage annual schedule.
- O1 and O2 can repay or refinance the 2027 note and continue selective acquisitions without permanent leverage growth.
- O3 assumes approximately 4% of revenue continues to be spent on cash acquisitions or similar acquired assets; this is the mechanism that suppresses owner cash.
- O4 and O5 assume buybacks and discretionary acquisitions are reduced before solvency is threatened.
- A default, restructuring or liquidation outcome was not retained: current liquidity, expected cash generation, maturity spacing and covenant compliance do not provide primary evidence for a separately material insolvency path. O4 remains an operating-impairment outcome and does not assume default.

Macroeconomic weakness, cyber events, hardware timing and semiconductor cycles are cross-cutting conditions inside the outcomes, not separate cases.

## Economic sizing for the model stage

These are forecast envelopes and normalized margin destinations, not annual DCF schedules. Growth and margin assumptions are **J**.

| ID | Revenue consequence during forecast | Mature GAAP operating margin | Normalized owner-cash bridge |
|---|---|---:|---|
| O1 | 13%–16% annual growth in the first forecast half as paid agents and cross-domain SDA expand; 8%–10% later as adoption matures | 34% | 25.0% NI + 4.5% D&A − 3.5% capex − 1.0% WC − 1.0% other reinvestment + 0% net borrowing = **24.0%** |
| O2 | 8%–11% first-half growth from renewals, design complexity, IP and hardware; 5%–7% later | 30% | 23.0% NI + 4.5% D&A − 3.5% capex − 1.5% WC − 1.5% other reinvestment + 0% net borrowing = **21.0%** |
| O3 | 4%–7% first-half and 3%–5% later; core EDA grows, but acquired operations remain lower margin and acquisition spending recurs | 25% | 19.0% NI + 5.0% D&A − 3.5% capex − 1.5% WC − 4.0% other reinvestment + 0% net borrowing = **15.0%** |
| O4 | (1)%–3% first-half and 0%–2% later as global win rates, pricing and renewals erode | 19% | 11.5% NI + 4.0% D&A − 3.5% capex − 0.5% WC − 1.5% other reinvestment + 0% net borrowing = **10.0%** |
| O5 | (5)%–2% during a two-to-three-year China reset, followed by 5%–7% growth from the intact ex-China business | 21% during reset; 26% mature | Reset: 14.5% NI + 4.5% D&A − 3.5% capex − 0.5% WC − 1.5% other reinvestment = **13.5%**. Mature: 20.0% + 4.5% − 3.5% − 1.5% − 1.5% = **18.0%** |

Net income in every bridge is after interest, tax and SBC expense. SBC is not added back. D&A is added once; capex, working-capital investment and other acquisition reinvestment are separately deducted. Existing debt and excess assets will be treated once in the model stage.

## Probability judgments

- **O1 — 24%:** Production endorsements, more than 100 engagements and broad product growth make a paid platform credible. Early access status, absent pricing/ARR disclosure, rival agent offerings and unproven D&E returns prevent a higher probability.
- **O2 — 43%:** This requires the fewest unobserved developments. It is supported by recurring contracts, backlog, full-flow wins and switching costs, while allowing AI to increase underlying-tool usage without becoming a separately disclosed revenue pool.
- **O3 — 15%:** The purchase price, goodwill, current lack of D&E operating profit and repeated acquisition pattern support a meaningful chance that accounting growth exceeds owner-cash growth. Current SD&A growth and management’s integration progress are contrary evidence.
- **O4 — 10%:** Multi-vendor purchasing, open orchestration and stronger integrated competitors provide a real erosion mechanism. Present Cadence growth and customer wins show that displacement is not yet observable.
- **O5 — 8%:** China exposure, the January 2027 regulatory cliff, prior temporary revenue damage and local-substitution incentives justify a separate outcome. Current China growth, the active suspension and lack of a new compliance breach are strong contrary evidence.

The probabilities total **1.0000000000 D** without rescaling.

## What remains unresolved

- No disclosed metric separates AI-agent revenue from increased consumption of underlying EDA tools.
- No standalone D&E revenue, operating profit, cash conversion or cross-sell disclosure establishes acquisition returns.
- Functional-market shares, competitive win rates and renewal losses are unavailable.
- Backlog visibility does not establish long-term organic growth or price realization.
- China rules can change before or after January 10, 2027.
- Other reinvestment is necessarily a judgment because Cadence does not identify a normalized acquisition requirement.
- Management has issued formal guidance only through FY2026; it deferred the next annual outlook rather than supplying a medium-term target.

The calculations, inputs and probability check are reproduced in [02-weigh-outcomes.ps1](C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261115T151639Z-5851/workings/02-weigh-outcomes.ps1).

## Source register

All sources were retrieved on **2026-11-15 at 09:40 Central Time**.

- **W1 — SEC / Cadence Design Systems, Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm).** Locators: Note 2, “Acquisitions”; Note 3, “Revenue”; Note 5, “Debt”; MD&A, “Revenue by Product Category,” “Revenue by Geography,” and “Liquidity and Capital Resources”; Part II Item 1A, export-control, competition, acquisition and cybersecurity risk factors.
- **W2 — Cadence Investor Relations, [Cadence Reports Third Quarter 2026 Financial Results](https://investor.cadence.com/news/news-details/2026/Cadence-Reports-Third-Quarter-2026-Financial-Results/), October 26, 2026.** Locators: “Third Quarter 2026 Financial Results,” “Business Outlook,” “Business Highlights,” and GAAP operating-margin reconciliation.
- **W3 — SEC / Cadence, [Q3 2026 CFO Commentary, Exhibit 99.02](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm), October 26, 2026.** Locators: pp. 1–4, FY2026 outlook, profitability trends, backlog, recurring-revenue mix, geography and product-category tables.
- **W4 — Cadence Q3 2026 earnings call, [transcript hosted by StockAnalysis](https://stockanalysis.com/stocks/cdns/transcripts/716231-q3-2026/), October 26, 2026.** Locators: Q&A with Jason Celino and Jim Schneider on Maestro and monetization; Vivek Arya on multi-year targets; Siti Panigrahi on hardware and inventory; Joe Quatrochi on D&E margins; Charles Shi and Lee Simpson on model strategy; Kelsey Chia on AI revenue attribution. The host is secondary, but the underlying management and analyst remarks are the call record; headline financial figures were checked against W2 and W3.
- **W5 — Cadence, [Cadence Introduces Maestro, a Domain-Specialized AI Model Portfolio](https://www.cadence.com/en_US/home/company/newsroom/press-releases/pr/2026/cadence-introduces-maestro-a-domain-specialized-ai-model.html), October 26, 2026.** Locators: “Highlights,” customer statements, “A Self-Improving Learning Environment,” “Domain Intelligence,” and “Availability.”
- **W6 — Cadence, [Cadence Unleashes ChipStack AI Super Agent](https://www.cadence.com/en_US/home/company/newsroom/press-releases/pr/2026/cadence-unleashes-chipstack-ai-super-agent-pioneering-a-new.html), February 10, 2026.** Locators: deployment status, Altera/Qualcomm/Tenstorrent statements, more-than-1,000-tapeout claim and early-access availability.
- **W7 — Cadence, [Cadence and NVIDIA Expand Partnership to Reinvent Engineering](https://www.cadence.com/en_US/home/company/newsroom/press-releases/pr/2026/cadence-and-nvidia-expand-partnership-to-reinvent-engineering.html), April 15, 2026.** Locators: “Accelerating Cadence Tools,” “AgentStack,” early deployments and NVIDIA adoption.
- **W8 — Cadence, [Cadence Introduces AuraStack AI Super Agent](https://www.cadence.com/en_US/home/company/newsroom/press-releases/pr/2026/cadence-introduces-aurastack-ai-super-agent-the-worlds-first.html), July 16, 2026.** Locators: workflow scope, customer and partner statements, acquired solver integration and availability.
- **W9 — Cadence, [Cadence Completes Acquisition of Hexagon’s Design and Engineering Business](https://www.cadence.com/en_US/home/company/newsroom/press-releases/pr/2026/cadence-completes-acquisition-of-hexagons-design-and-engineering.html), February 23, 2026.** Locators: portfolio description, completion and transaction structure.
- **W10 — SEC / Synopsys, Inc., [Form 10-Q for the quarter ended July 31, 2026](https://www.sec.gov/Archives/edgar/data/883241/000088324126000025/snps-20260731.htm).** Locators: MD&A “Financial Performance Summary,” “Business Summary,” Design Automation and Design IP revenue tables, Ansys integration, trade restrictions and competition risk.
- **W11 — Siemens, [Siemens Launches Fuse EDA AI Agent](https://news.siemens.com/en-us/siemens-fuse-eda-ai-agent/), March 16, 2026.** Locators: release highlights, supported workflows, open third-party integration and multi-model architecture.
- **W12 — Siemens, [Siemens Advances Self-Verifying Agentic AI Workflows for Semiconductor and PCB Design](https://news.siemens.com/en-us/siemens-nvidia-dac-2026/), July 26, 2026.** Locators: NVIDIA partnership, physics-based verification, token efficiency and workflow coverage.
- **W13 — TSMC, [EDA Alliance](https://www.tsmc.com/english/dedicatedFoundry/oip/eda_alliance).** Locators: partner list dated September 23, 2026; major-partner certification discussion; A14, A16, N2P, N3C and 3DFabric certification tables dated October 1, 2026.
- **W14 — U.S. Department of Commerce, BIS, [Extension of the Suspension of Expansion of End-User Controls for Affiliates of Certain Listed Entities](https://public-inspection.federalregister.gov/2026-22793.pdf), 91 FR 70789.** Locators: pp. 1–2, “Summary,” “Dates” and “Background”; suspension extended through January 10, 2027.
- **W15 — Cadence, [Form 10-K for the year ended December 31, 2025](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm).** Locators: Items 1, 1A, 7 and 8; revenue, acquisitions, customer contracts, competition and five-year financial statements.
- **W16 — European Commission, [Buying Ansys: A Synopsys of a Chip Design Story](https://competition-policy.ec.europa.eu/document/download/71e29aa7-4a67-4e0c-b2f7-b32e544c8419_en?filename=kd0125015enn_mergers_brief_2025-2.pdf), Competition Merger Brief 2/2025.** Locators: pp. 9–10, best-of-breed purchasing, design flows, interoperability, switching and proprietary interfaces.
- **W17 — U.S. FTC, [FTC to Require Synopsys and Ansys to Divest Assets to Proceed with Merger](https://www.ftc.gov/news-events/news/press-releases/2025/05/ftc-require-synopsys-ansys-divest-assets-proceed-merger), May 2025.** Locators: identified overlapping tool markets and divestiture requirements.
- **W18 — U.S. Department of Justice, [Cadence Design Systems Agrees to Plead Guilty and Pay Over $140 Million](https://www.justice.gov/opa/pr/cadence-design-systems-agrees-plead-guilty-and-pay-over-140-million-unlawfully-exporting), July 28, 2025.** Locators: conduct summary, cooperation and disclosure findings, penalties, probation and compliance obligations.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | **Agentic platform** | Paid Maestro/Super Agent orchestration becomes a production layer; increased agent calls also expand underlying EDA use; D&E/BETA cross-selling creates an integrated multiphysics platform. Revenue grows 13%–16% in the first forecast half and 8%–10% later; mature GAAP operating margin 34%; owner-cash margin 24%. Selective acquisition reinvestment is 1% of revenue and persistent net borrowing is zero. | **24% J** | Support: more than 100 engagements, production and early deployments, 20% Core EDA growth, 30% SD&A growth and customer productivity evidence. Contrary: Maestro remains early access, no paid-seat/ARR/pricing disclosure, D&E currently contributes little operating profit, and rivals offer similar agent/model architectures. [W2, W4–W12] | Paid production contracts, incremental agent revenue or contract value, renewals, usage economics and D&E operating contribution become observable during 2027–2028. |
| O2 | **Renewal engine** | AI primarily improves retention and increases use of existing engines; D&E integrates acceptably but does not create a separate profit pool. Revenue grows 8%–11% in the first half and 5%–7% later; mature GAAP operating margin 30%; owner-cash margin 21%. Other reinvestment is 1.5% of revenue and persistent net borrowing is zero. | **43% J** | Most directly supported by 78% recurring revenue, $8.2 billion backlog, $4.2 billion next-12-month RPO, switching costs and current full-flow wins. Against it: recurring mix has declined, current growth includes hardware/acquisitions, and functional win rates and renewals are undisclosed. [W1–W4, W16] | The next two-to-three-year license-renewal cycle, through 2028–2029, reveals recurring organic growth, price/seat contribution and whether AI is incremental or defensive. |
| O3 | **Acquisition treadmill** | Core EDA remains competitive, but D&E/BETA and subsequent acquisitions generate low incremental profit while amortization, integration, restructuring and recurring cash acquisitions absorb returns. Revenue grows 4%–7% initially and 3%–5% later; mature GAAP operating margin 25%; owner-cash margin 15%, including other reinvestment equal to 4% of revenue. | **15% J** | Support: $3.124 billion D&E cost, 69.47% goodwill ratio, little disclosed 2026 operating profit, negative TTM owner cash after acquisition spending and a recurring acquisition record. Contrary: SD&A grew 30%, management reports integration progress, and current acquisitions expand a coherent technical portfolio. [W1, W2, W4, W8, W9] | Standalone or inferable D&E revenue, margin, cash conversion, cross-selling, goodwill testing and the cash-acquisition rate become visible through 2027–2029. |
| O4 | **Open workflow shift** | Open agent layers, multi-vendor orchestration and broader Synopsys-Ansys/Siemens portfolios lower switching costs and erode Cadence’s ex-China win rates and pricing. Revenue ranges from (1)% to 3% growth initially and 0%–2% later; mature GAAP operating margin 19%; owner-cash margin 10%. Buybacks and acquisitions are reduced; no default is assumed. | **10% J** | Support: best-of-breed purchasing, multi-vendor certification, Siemens’ open Fuse architecture, Synopsys-Ansys breadth and Cadence’s own substitution warnings. Contrary: current full-flow wins, 20% Core EDA growth and customer-specific migration costs. This outcome takes classification priority if ex-China core displacement occurs, even if China also weakens. [W1, W2, W10–W13, W16, W17] | Competitive renewal losses, functional-market win rates, pricing, recurring organic growth and production adoption of multi-vendor agents become observable through the 2028–2029 renewal cycle. |
| O5 | **China decoupling** | Ex-China operations follow O2, but regulation and local substitution remove 70%–90% of current China revenue, a direct 9.77%–12.56% consolidated-revenue headwind. Revenue ranges from (5)% to 2% during a two-to-three-year reset, then grows 5%–7%; owner-cash margin is 13.5% during the reset and 18% mature. | **8% J** | Support: 13.95% TTM exposure, prior temporary license damage, January 10, 2027 rule horizon, technology-independence incentives and continuing probation. Contrary: Q3 China revenue grew, the affiliates rule remains suspended, customers are diversified and no post-settlement breach is reported. This outcome applies only where ex-China core economics remain intact; otherwise O4 controls. [W1, W3, W14, W18] | BIS rules after January 10, 2027; license approvals or denials; 2027–2028 China bookings, revenue and receivables; probation audits and evidence of local-tool replacement. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Maestro and Super Agent monetization | KeyBanc, Goldman Sachs, Morgan Stanley, Citi call Q&A; management announcements | More than 100 engagements and selected production/early deployments, but first Maestro models are early access and no pricing, ARR or incremental revenue is disclosed. [W2, W4–W7] | **Drives O1; conditions O2 and O4.** Paid incremental monetization distinguishes O1 from defensive use in O2; commoditized or multi-vendor agents contribute to O4. |
| Rival model and agent strategy | Needham and Morgan Stanley Q&A; Siemens and NVIDIA announcements | Siemens offers multi-tool agents, open third-party integration, multiple models and NVIDIA infrastructure; Synopsys has combined EDA with Ansys. [W4, W10–W12] | **Drives O4; conditions O1 and O2.** The topic is not rejected because comparable rival architectures directly test whether Cadence’s agent layer is differentiated. |
| D&E integration and incremental margin | Wells Fargo Q&A; Cadence acquisition announcement and filings | $3.124 billion consideration, $2.170 billion goodwill, approximately $160 million partial-year revenue and little stated 2026 operating profit; standalone cash flow is absent. [W1, W4, W9] | **Drives O3; conditions O1.** Successful cross-selling is necessary for O1, while persistent low returns and continued acquisition spending define O3. |
| Backlog and recurring growth quality | Goldman Sachs and StoneX Q&A; management guidance | $8.2 billion backlog, $4.2 billion next-12-month RPO and 78% TTM recurring mix; mix declined two percentage points and recognition timing remains variable. [W1–W4] | **Conditions O1, O2 and O3.** Backlog provides visibility but is a result and cushion, not a separate causal outcome. |
| Hardware sustainability and inventory | Mizuho Q&A; management commentary | Record hardware quarter; inventory increased 47.86%; management said the build supported backlog and acknowledged delivery/install lumpiness. [W1, W2, W4] | **Conditions every outcome; rejected as a separate outcome.** Evidence supports timing, gross-margin and working-capital variation, not a distinct long-term business mechanism. |
| China export controls and compliance | Management’s formal outlook assumption; regulator actions; call Q&A | 13.95% TTM China exposure, prior temporary restriction impact, probation obligations and affiliates-rule suspension only through January 10, 2027. [W1, W4, W14, W18] | **Drives O5.** Broader ex-China competitive deterioration is allocated to O4, preventing overlap. A new compliance breach was not evidenced. |
| NVIDIA, TSMC and foundry partnerships | Company and partner announcements | NVIDIA is testing and adopting Cadence workflows, but Siemens also partners with NVIDIA; TSMC certifies Cadence, Synopsys and Siemens. [W7, W8, W11–W13] | **Conditions O1 and O2; rejected as an exclusive advantage.** Partnerships provide adoption evidence but are support rivals can also obtain. |
| Multi-year growth, margins and royalty model | Bank of America Q&A | Management discussed structural demand and possible business models but deferred the next annual outlook; no formal post-2026 target was supplied. [W4] | **Rejected as a numerical forecast input.** The model will use outcome evidence rather than an unstated target or a rival’s target. |
| Buybacks and capital returns | Management guidance and board announcement | Cadence plans to use more than 50% of 2026 free cash flow for repurchases and added $2.5 billion of authorization, but repurchases remain discretionary. [W2, W3] | **Conditions financing and share count; rejected as an operating outcome.** Later valuation must reflect dilution and repurchases without allowing them to determine business probabilities. |
| Leadership changes, pending acquisitions and regulatory actions | Management disclosures required in latest filings | No material CEO/CFO transition or pending material acquisition was disclosed; D&E completed in February 2026. The material pending regulatory issue is the post-January 2027 export-control regime and continuing probation. [W1, W9, W14] | **Leadership/pending-deal topic rejected; regulation drives O5.** No evidenced leadership or uncompleted transaction mechanism warrants another outcome. |