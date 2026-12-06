# CoreWeave, Inc. (Nasdaq: CRWV) — Weigh

**Valuation date:** November 10, 2026, America/Chicago.  
**Security:** CoreWeave, Inc. Class A common stock, listed on Nasdaq under CRWV. Class A and Class B have equal economic rights; the ticker represents Class A.

**Evidence cutoff:** November 10, 2026, 3:45 p.m. CST. CoreWeave’s Q3 infographic and outlook were available, but the Q3 call had not begun and neither a September 10‑Q nor earnings 8‑K was yet visible on EDGAR. Q3 figures below therefore use the company’s same-day materials, not an SEC-filed income statement. No earlier research fact was found wrong; the new materials strengthen the evidence of demand, deployment, and near-term funding without resolving long-term owner economics.

No market quotation, rating, price target, analyst estimate, or reverse DCF influenced an outcome, assumption, or probability.

Notation:

- **Sourced fact (S):** directly stated in a primary source.
- **Derived amount (D):** reproduced arithmetic from sourced inputs.
- **Judgment (J):** outcome definition, economic assumption, threshold, or probability.

## Evidence that changes the distribution

CoreWeave’s Q3 materials materially reinforce near-term demand:

- Revenue backlog reached **$132.5 billion**, Q3 revenue was approximately **$3.7 billion**, adjusted operating income was **$379 million**, and adjusted operating margin reached **10%**. Active power exceeded **1.7 GW**, versus more than **4.6 GW** contracted. CoreWeave also raised FY2026 guidance to $13.0–$13.3 billion of revenue, $1.275–$1.375 billion of adjusted operating income, $37–$39 billion of company-defined capex, and $20–$21 billion of exit ARR. These are sourced facts or management guidance, not forecasts adopted here. (P4, P5)
- Management expects approximately **$9 billion of customer prepayments and deposits during the next three months**. This is prospective and may not arrive on time or in full. (P4)
- Using guidance midpoints, adjusted operating margin is **10.08%** and company-defined capex equals **288.97% of revenue**. Contracted power is **2.71 times** active power, while backlog equals **10.08 times** midpoint FY2026 revenue. These are derived scale diagnostics, not unit returns.
- The demand evidence therefore reduces the likelihood of an immediate operating collapse, but it does not establish that the undelivered backlog can be financed, commissioned, and renewed at returns sufficient for common shareholders.

The filing evidence still exposes the central tension:

- At June 30, CoreWeave had $35.551 billion of debt principal, including $31.405 billion of net recourse debt and $3.663 billion of net non-recourse debt, plus $16.3 billion of operating-lease liabilities. H1 debt service was $6.2 billion—$5.2 billion of principal and $982 million of interest—against $3.7 billion of operating cash flow. (P1)
- CoreWeave subsequently completed a $4.2 billion convertible issue, drew $1.2 billion under DDTL 5.5, and drew $1.2 billion on its revolver. Current debt cannot be established by simply adding these amounts because repayments and other post-June movements are not yet filed. (P1, P9, P10)
- The June RPO balance was $103.7 billion: 41% expected within 24 months, 39% in months 25–48, and the balance in months 49–78. RPO is already net of estimated credits, delivery delays, and capacity CoreWeave can resell, but recognition still depends on delivery. (P1)
- Q2 customers represented 36%, 26%, and 10% of revenue; the two largest receivable balances were each 32% of accounts receivable. The identities of the quarterly anonymous customers cannot be reliably inferred. (P1)
- CoreWeave’s customers are also building competing infrastructure. Microsoft reported $215.9 billion of gross servers, networking equipment, and software at June 2026 and expects first-party silicon to become a larger part of its fleet. Meta expects $135–$145 billion of 2026 capex and is developing custom silicon while simultaneously contracting with CoreWeave. This is evidence of both aggregate demand and eventual insourcing/substitution risk. (P6, P11, P12)

## Owner-cash diagnostic

The required bridge is:

> normalized net income attributable to common + D&A − cash capex − working-capital investment − other identified reinvestment + net borrowing.

SBC remains expensed and is not added back.

The following TTM calculation uses reported—not normalized—common net income and omits unidentified other reinvestment, so it is only a financing-dependence diagnostic:

| TTM component | USD millions |
|---|---:|
| Reported net loss attributable to common | (1,928) |
| D&A | 3,991 |
| Cash capex | (20,566) |
| Working-capital investment | 3,680 source, shown as subtraction of (3,680) |
| Other identified reinvestment included here | 0 |
| Before net borrowing | **(14,823)** |
| Net borrowing | 17,137 |
| After net borrowing | **2,314** |

Before borrowing, the diagnostic margin is **−195.30%** of $7.590 billion of TTM revenue. After borrowing, it is **+30.49%**. Both are derived amounts. The result does not mean CoreWeave generated normalized distributable cash; it demonstrates that the policy bridge can appear positive while the operating and investment path remains dependent on new debt.

## Candidate investigation

### O1 — Platform compounding: retained

Mechanism: CoreWeave’s managed inference, W&B tooling, Forge, storage, networking, and orchestration become a material, higher-margin platform rather than accessories to rented GPUs. Customer workflows and operating data then create demonstrated switching or data advantages, customer concentration falls, and the installed infrastructure can support multiple workloads and silicon generations.

Supporting primary evidence:

- Managed-inference booked ARR rose from approximately $1 million to more than $100 million, with management targeting at least $250 million by year-end; storage, CPU, networking, and software exceeded $400 million of ARR in Q2. (P3)
- CoreWeave launched Forge in Q3, delivered Vera Rubin at production scale, and announced additional agent and physical-AI services. (P4)
- The NVIDIA collaboration contemplates testing CoreWeave’s software for possible inclusion in NVIDIA reference architectures. (P7)

Contrary evidence:

- CoreWeave still reports one segment and does not disclose software revenue, gross margin, retention, or attach rates.
- The $400 million of ancillary ARR was small relative to Q2 annualized revenue, while managed-inference ARR remained prospective.
- The NVIDIA framework expressly requires future agreements and conditions. It is not a distribution guarantee.
- Research classified the software stack as product merit or contingent capability, not a current moat. This outcome requires that it become an outcome-dependent switching-cost or proprietary-data moat before receiving durable economics.

Decision: retained as a distinct upside mechanism, but not treated as the leading outcome.

### O2 — Contracted utility: retained

Mechanism: software remains ancillary, but take-or-pay contracts, prepayments, scarce powered sites, asset-level debt, and successful recontracting allow infrastructure cohorts to repay their financing and then produce modest owner cash.

Supporting primary evidence:

- Committed arrangements generated 98% of Q2 revenue. Historical active-contract prepayments averaged 15%–25% of TCV, while approximately 70% of Q2-signed deals included a customer prepayment. (P1, P2)
- Management states that asset-level facilities are sized against customer contracts, amortize with contractual payments, and ordinarily repay by initial contract expiry. Investment-grade customer collateral has supported lower-cost project debt. (P2)
- A100 capacity launched in 2020 was contracted through 2029, and an H200 renewal received a three-year term at a premium to the original contract. These are useful examples, although they do not establish fleet-wide residual values. (P2, P3)
- Q2-signed contracts carried expected contribution margins 5–10 percentage points above recent cohorts; the Q3 adjusted operating margin subsequently reached 10%. (P3, P4)
- Meta’s approximately $21 billion agreement runs through December 2032, while Jane Street committed approximately $6 billion and invested $1 billion of equity. (P6, P8)

Contrary evidence:

- DDTL 5.5 finances debt with an approximately five-year maturity against customer contracts averaging approximately three years, placing explicit renewal risk on the asset. It requires at least 1.35× debt-service coverage. (P9)
- Contract-level capex, power costs, depreciation, financing expense, refresh requirements, and lifetime cash returns are not disclosed.
- The present contractual moat is time-boxed: much of June RPO is expected to run off by late 2032, and no structural terminal moat was established in research.

Decision: retained as the self-funding infrastructure mechanism.

### O3 — Capital treadmill: retained

Mechanism: demand and revenue remain strong, but every new cohort requires so much equipment, power, lease capacity, interest, and refresh capital that CoreWeave continues to require net borrowing and/or equity. The company survives and grows, but common-owner cash remains near zero.

Supporting primary evidence:

- FY2026 company-defined capex guidance is $37–$39 billion against $13.0–$13.3 billion of revenue, while Q4 interest guidance alone is $1.05–$1.15 billion. (P5)
- The TTM diagnostic was −$14.823 billion before $17.137 billion of net borrowing.
- H1 debt service exceeded operating cash flow, and the company says future capital investments will continue to use debt, equity, OEM financing, and balance-sheet cash. (P1)
- The 2033 convertible issue adds $4.2 billion of principal even though its 2.875% coupon is lower than the unsecured notes outstanding at June. (P10)
- Current advantages are contractual or site-specific, not structural. Continued scale or backlog is a result rather than a barrier that assures returns.

Contrary evidence:

- Q3 operating leverage exceeded prior guidance.
- CoreWeave expects $9 billion of customer funding shortly, and some recent contracts had substantial prepayments.
- Asset-level financing partly matches debt service with contracted cash flows, so gross debt growth alone does not establish poor contract economics.

Decision: retained and assigned the highest probability because it best matches the current observable funding mechanism without assuming either contract failure or a yet-unproven platform moat.

### O4 — Recontracting squeeze: retained

Mechanism: major customers increasingly use internal clouds or custom silicon, renewal pricing weakens after the present shortage, or older fleets do not find economic second uses. CoreWeave suffers impairments and contraction but avoids a formal restructuring through capex cuts, asset sales, equity, and negotiated customer or lender changes.

Supporting primary evidence:

- Customer and receivable concentration remains high, and the filing explicitly identifies customer insourcing, fewer required services, competing cloud relationships, and inability to finance customer obligations as risks. (P1)
- Microsoft is increasing first-party silicon and global capacity; Meta is nearly doubling capacity and pursuing custom silicon. (P11, P12)
- June RPO extends only 78 months, making the 2030–2033 renewal period decisive.
- Existing old-GPU evidence consists of selected A100 and H200 deals. CoreWeave said only a limited portion of its fleet was then coming up for renewal, so those deals do not test a full-cycle fleet. (P2, P3)
- CoreWeave experienced a third-party data-center delay in 2025 that deferred capex and revenue, although the customer extended the contract rather than canceling it. That history confirms execution sensitivity while providing contrary evidence against automatic contract loss. (P14)

Contrary evidence:

- Backlog, higher recent pricing, 4.6+ GW of contracted power, the A100/H200 renewals, and customer equity investments all argue against making this the leading path.
- Hyperscaler internal investment can expand total AI demand while still using CoreWeave for scarce or fast-to-market capacity.

Decision: retained as an operating-impairment path separate from restructuring.

### O5 — Balance-sheet break: retained

Mechanism: a delivery failure, customer nonperformance, prepayment shortfall, covenant breach, or financing closure prevents CoreWeave from meeting debt, lease, or committed-build obligations and produces a distressed exchange, foreclosure, court restructuring, or liquidation that materially impairs existing common equity.

Supporting primary evidence:

- June net recourse debt was $31.405 billion, lease liabilities were $16.3 billion, and most credit-facility debt was variable-rate and largely unhedged. (P1)
- June scheduled principal payments were $4.413 billion for the rest of 2026, $6.184 billion in 2027, and $4.416 billion in 2028, before subsequent financing.
- DDTL and note agreements contain financial covenants, material-contract defaults, cross-defaults, acceleration, and collateral remedies. (P1, P9, P10)
- CoreWeave states that insufficient cash or capital could require delayed investment, asset sales, new equity, refinancing, or restructuring. (P1)

Contrary evidence:

- $132.5 billion of backlog, expected customer funding, improving adjusted operating margins, continuing asset-level credit availability, and the September convertible issue all reduce near-term break risk. (P4, P9, P10)
- Some project debt is non-recourse and supported by investment-grade customer contracts.

Decision: retained because default or restructuring is economically different from an operating squeeze and must be valued separately.

## Candidates rejected as standalone outcomes

| Candidate | Disposition |
|---|---|
| Power or regulatory shock | Condition inside outcomes. FERC is attempting to accelerate large-load connections while protecting ratepayers, whereas the IEA documents real grid and equipment bottlenecks. A delay belongs in O2 or O3; demand destruction belongs in O4; a financing-triggered default belongs in O5. (P13, P14) |
| Cyberattack, export restriction, or macro recession | Cross-cutting condition assigned by its business effect under the partition rule. |
| NVIDIA support or “rescue” | Not a complete outcome. The existing $2 billion investment is complete, but the broader 5 GW collaboration and software distribution depend on future agreements. It conditions O1–O3 and reduces O5 risk only to the extent funding actually becomes contractual. (P7) |
| Backlog bull case | Rejected as a result mistaken for a mechanism. Backlog can coexist with either self-funding O2 or financing-dependent O3. |
| Generic high/medium/low growth cases | Rejected because they are variable ladders rather than distinct causal paths. |
| Single-customer loss | Not a complete outcome. It is assigned to O4 if absorbed without restructuring or O5 if it causes a distressed balance-sheet event. |
| Data-center acquisition path | No pending acquisition supported as sufficiently decisive to create a separate outcome. Acquisitions remain conditions within O1–O3. |

## Economic sizing

These are later-model starting ranges, not DCF schedules. The central calculations use percentages of revenue and the required owner-cash bridge.

| ID | Window | Normalized NI | D&A | Cash capex | WC investment | Other reinvestment | Net borrowing | Derived central owner-cash margin | Judgment range |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | P8–P10 | 15.0% | 27.0% | 26.0% | 1.5% | 0.5% | −1.0% | **13.0%** | **10%–16%** |
| O2 | P8–P10 | 7.0% | 31.0% | 30.0% | 1.0% | 0.5% | −1.0% | **5.5%** | **3%–8%** |
| O3 | P8–P10 | 2.0% | 36.0% | 44.0% | 0.5% | 0.5% | 6.0% | **−1.0%** | **−5% to 2%** |
| O4 | First three periods after trigger | −15.0% | 30.0% | 20.0% | 5.0% | 2.0% | −5.0% | **−17.0%** | **−25% to −10%** |
| O4 | P8–P10, downsized | −3.0% | 32.0% | 19.0% | 4.0% | 1.0% | −4.0% | **1.0%** | **−3% to 3%** |
| O5 | Before resolution | −20.0% | 30.0% | 22.0% | 5.0% | 2.0% | −8.0% | **−27.0%** | **−35% to −15%** |

All component percentages and ranges in this table are judgments. The central owner-cash margins are derived from those judgments.

Important interpretation:

- O1’s late margin requires an outcome-dependent moat to become demonstrated: material software/inference revenue, customer workflow lock-in, or proprietary operating data with measurable retention or pricing benefit.
- O2 rests only on time-boxed contracts and scarce installed power. It does not assume a structural terminal moat.
- O3’s −1% central margin already includes six percentage points of net borrowing. Before borrowing, its central margin is −7%; continued financing is part of the mechanism.
- O4 assumes working-capital outflow as customer prepayments and deferred revenue run off.
- O5’s post-restructuring owner cash attributable to today’s common shares is not meaningful; the old claim is separately valued in the model stage.

## Probability judgments

The probabilities are unconditional subjective judgments from primary evidence. They were set separately and sum to exactly 1.00; they were not rescaled.

- **O1, 14%:** the software and inference trajectory is real but starts from a small disclosed base and has no separately reported revenue, retention, or margin evidence. It requires a moat not yet demonstrated.
- **O2, 29%:** take-or-pay contracts, prepayments, project debt, current pricing, and selected renewals give this mechanism strong support. Its probability is limited by absent contract-level returns and by the short-contract/long-debt mismatch in DDTL 5.5.
- **O3, 33%:** this is closest to the current observed mechanism—strong demand plus very large recurring external financing—and does not require either failure or an unproven platform transformation.
- **O4, 14%:** customer concentration, insourcing, custom silicon, and the 2030–2033 renewal wall support a material impairment path, but current contracted demand and pricing make it less likely than O2 or O3.
- **O5, 10%:** leverage, lease commitments, covenants, and near-term debt service make the path plausible. Backlog, prepayments, asset-level financing, and improving operations keep it below the operating paths.

## Limitations that the model stage must preserve

- No Q3 10‑Q or filed earnings release was available at cutoff. Exact Q3 GAAP revenue, net income, D&A, cash capex, working capital, cash, debt repayments, and shares therefore do not replace the research baseline.
- Backlog is not a cash-flow measure. Contract-level price, contribution margin, required capex, site lease, power, financing, availability credits, and customer prepayment are not jointly disclosed.
- CoreWeave does not disclose revenue or gross profit by infrastructure, managed software, application software, or inference.
- Current gross debt cannot be established by adding post-June issuances and draws to June debt because subsequent repayments are unknown.
- No fleet-wide evidence establishes residual pricing or useful life for each GPU generation. The A100 and H200 examples are supportive but selected.
- The company does not identify the anonymous quarterly customer-concentration rows. Assigning them to Microsoft, OpenAI, Meta, or another customer would be speculation.
- The $9 billion of expected customer prepayments is forward-looking and was not treated as cash already received.

## Source register

Retrieval timestamp for every source below: **November 10, 2026, 3:45 p.m. CST**.

### Primary sources

- **P1 — SEC, [CoreWeave 2026 Q2 Form 10‑Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm):** Note 2, Revenue, pp. 14–15; Note 10, Debt, pp. 26–31; Liquidity and Capital Resources, pp. 46–48; Risk Factors, pp. 52–98. Source for revenue concentration, RPO timing, debt, leases, debt service, financing dependence, covenants, and customer/technology risks. Sourced facts.
- **P2 — SEC, [September 2026 convertible-offering presentation](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000429/crwv2026convertpresentat.htm):** slides 7, 10–11, 16, 20, 22, and 27. Source for recent-contract prepayments, expected contribution-margin improvement, old-GPU renewals, financing structure, collaboration, customer expansion, and debt-rate presentation. Sourced facts and management assertions.
- **P3 — CoreWeave IR/FactSet, [Q2 2026 corrected earnings-call transcript](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CRWV-US-CORRECTED-TRANSCRIPT-CoreWeave-Q2-2026-Earnings-Call-11August2026.pdf):** management discussion pp. 2–9 and analyst Q&A pp. 9–17. Source for managed-inference ARR, ancillary ARR, 8 GW target, pricing, recontracting, margin, financing, and analyst topics. Management assertions and analyst questions.
- **P4 — CoreWeave IR, [Q3 2026 results infographic](https://investors.coreweave.com/files/content_files/CoreWeave-3Q-2026-Infographic.pdf):** single-page financial results, capacity, innovation, customers, and CEO message. Source for Q3 rounded results, backlog, power, platform launches, and prospective $9 billion customer funding. Sourced facts and forward statements.
- **P5 — CoreWeave IR, [Q3 2026 outlook presentation](https://investors.coreweave.com/files/content_files/CoreWeave-4Q-and-FY2026-Outlook-Presentation-_1_.pdf):** p. 3, FY2026 and Q4 guidance. Management guidance.
- **P6 — SEC/CoreWeave, [Meta agreement press release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000154/ex991.htm):** paragraphs 4–14. Source for approximately $21 billion of capacity through December 2032. Sourced fact.
- **P7 — SEC/CoreWeave and NVIDIA, [January 2026 collaboration release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000044/ex991pressrelease_final.htm):** collaboration description and CoreWeave forward-looking-statement section. Source for NVIDIA’s $2 billion investment and conditional 5 GW/software framework. Sourced fact and conditional forward statement.
- **P8 — SEC/CoreWeave and Jane Street, [Jane Street agreement, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000167/ex991.htm):** agreement summary and equity-investment paragraphs. Source for the approximately $6 billion cloud commitment and $1 billion equity investment. Sourced facts.
- **P9 — SEC, [CoreWeave August 10, 2026 Form 8‑K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000357/crwv-20260807.htm):** Item 1.01, Availability and Maturity, Interest Rate and Fees, Covenants. Source for DDTL 5.5’s $2.6 billion size, SOFR+5.50% pricing, 2031 maturity, 1.35× DSCR covenant, and contract-related defaults. Sourced facts.
- **P10 — SEC, [CoreWeave September 22, 2026 Form 8‑K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000432/crwv-20260917.htm):** Item 1.01, Indenture and Notes. Source for the $4.2 billion 2.875% convertible notes, 2033 maturity, conversion settlement, and default provisions. Sourced facts.
- **P11 — Microsoft, [2026 Annual Report](https://www.microsoft.com/investor/reports/ar26/):** Infrastructure discussion and Note 6, Property and Equipment. Source for first-party silicon strategy, data-center expansion, gross server/network assets, and depreciation. Sourced facts and management strategy.
- **P12 — Meta, [Q3 2026 results](https://investor.atmeta.com/investor-news/press-release-details/2026/Meta-Reports-Third-Quarter-2026-Results/):** CFO outlook and capital-expenditure discussion. Source for $135–$145 billion of 2026 capex and continuing internal AI infrastructure investment. Management guidance.
- **P13 — International Energy Agency, [Key Questions on Energy and AI, executive summary](https://www.iea.org/reports/key-questions-on-energy-and-ai/executive-summary):** near-term bottlenecks and 2030 electricity-demand sections. Governmental/intergovernmental industry evidence.
- **P14 — Federal Energy Regulatory Commission, [“FERC Launches Aggressive Targeted Action to Speed Large Load Integration”](https://www.ferc.gov/news-events/news/ferc-launches-aggressive-targeted-action-speed-large-load-integration):** June 18, 2026 release and six regional-grid show-cause orders. Regulator evidence.
- **P15 — CoreWeave IR/FactSet, [Q3 2025 corrected earnings-call transcript](https://s205.q4cdn.com/133937190/files/doc_events/2025/Nov/10/CORRECTED-TRANSCRIPT-CoreWeave-Inc-CRWV-US-Q3-2025-Earnings-Call-10-November-2025-5-00-PM-ET.pdf):** management discussion of third-party developer delay and capex/revenue timing, pp. 3–8. Management evidence.

### Outside sources used only to identify topics

- **X1 — Axios, [“Why CoreWeave’s woes matter to the market”](https://www.axios.com/2026/10/16/coreweave-ai-borrowing-yields):** lines/sections “Why it matters,” “Zoom in,” and analyst funding comment. Raised financing availability and contract economics. Market prices and analyst conclusions were excluded.
- **X2 — Kiplinger, [“Earnings Calendar and Analysis for This Week”](https://www.kiplinger.com/investing/stocks/17494/next-week-earnings-calendar-stocks):** CoreWeave recap, especially lines 353–361. Raised capex/debt, software attach, and higher-value workloads. Rating, price action, and estimates were excluded.
- **X3 — Tom’s Hardware, [“CoreWeave proves Nvidia’s aging AI GPUs … can generate profit nine years after deployment”](https://www.tomshardware.com/tech-industry/coreweave-ceo-mike-intrator-says-it-has-signed-an-a100-contract-running-into-2029):** lines 529–555. Raised GPU obsolescence and residual demand; the A100 fact was verified against P3.
- **X4 — Reddit r/CRWV_investors, [“CoreWeave Q3 earnings preview: Q2 highlights and what to watch”](https://www.reddit.com/r/CRWV_investors/comments/1xks420/coreweave_q3_earnings_preview_q2_highlights_and/):** sections 1–7, lines 80–124. Raised deployment, pricing, financing, backlog quality, older GPUs, and software attach; facts were checked against P1–P5.
- **X5 — Reddit r/CRWV, [“Can anyone explain AR increase = revenue”](https://www.reddit.com/r/CRWV/comments/1riz0jq/can_anyone_explain_ar_increase_revenue/):** discussion around lines 138–160 and 215–288. Raised receivable collection and revenue-recognition concerns. Unsupported fraud claims were rejected; concentration, collection, RPO adjustments, and the clean financial-statement opinion remain the primary evidence.

## Partition rule

The forecast consists of ten consecutive twelve-month periods from the valuation date:

| Period | Ending date |
|---|---|
| P1 | November 10, 2027 |
| P2 | November 10, 2028 |
| P3 | November 10, 2029 |
| P4 | November 10, 2030 |
| P5 | November 10, 2031 |
| P6 | November 10, 2032 |
| P7 | November 10, 2033 |
| P8 | November 10, 2034 |
| P9 | November 10, 2035 |
| P10 | November 10, 2036 |

Every future is assigned in this order:

1. **Balance-sheet-break test, continuously and at every P1–P10 end.** Assign O5 if CoreWeave or a material recourse subsidiary enters bankruptcy, liquidation, receivership, a material foreclosure, misses debt or lease payments beyond applicable grace periods, suffers acceleration, or completes a coercive exchange or restructuring that reduces or materially defers creditor claims and materially impairs existing common equity. An ordinary refinancing, voluntary equity issue, or non-recourse project default without material common-equity impairment does not by itself pass this test. O5 overrides every later test, including if the event occurs in P9 or P10.

2. **Recontracting-squeeze test, reviewed at every period end and finally at P10.** If O5 has not occurred, assign O4 when documented customer insourcing, nonrenewal, contract reduction, substitution, or broad fleet repricing causes either:

   - recognized AI equipment/data-center impairments or early retirements equal to at least 10% of the affected cohort’s disclosed gross carrying value; or
   - both revenue and active or billable power to remain at least 20% below their prior peaks for two consecutive period ends after P3.

   Construction delays alone do not pass this test unless they lead to lost demand, economic cancellation, or impairment. A late demand reset before P10 overrides O1–O3.

3. **Platform-compounding test, first measured at P7 and confirmed through P10.** If neither O5 nor O4 applies, assign O1 only if:

   - audited or equivalent company disclosure shows managed inference, application/managed software, orchestration, storage, networking, and related services—excluding bare infrastructure rental—at 15% or more of consolidated revenue by P7;
   - the two largest customers together contribute no more than 40% of revenue by P7; and
   - policy owner-cash margin is at least 10% with net borrowing no greater than zero at each of P8, P9, and P10.

   These tests demonstrate that platform switching costs or proprietary operating data, rather than backlog or size alone, are producing the benefit. O1 has priority over O2 if both could otherwise apply.

4. **Contracted-utility test, confirmed from P8 through P10.** If O1, O4, and O5 do not apply, assign O2 if policy owner-cash margin is at least 3% in each of P8–P10, net borrowing is no greater than zero over those three periods cumulatively, and ordinary fleet refresh and maintenance require neither primary equity nor parent-level borrowing. Project debt that amortizes fully within a newly contracted cohort is permitted, provided total net borrowing over P8–P10 is non-positive.

5. **Residual capital-treadmill test.** Assign every remaining non-O5, non-O4, non-O1, non-O2 future to O3. This includes continued growth with recurring debt or equity, ambiguous software economics, modestly positive accounting earnings without self-funding owner cash, and paths where CoreWeave voluntarily restrains growth but never demonstrates the O1 or O2 economics.

Cross-cutting shocks are assigned by their consequence: restructuring to O5; demand loss or impairment without restructuring to O4; absorbed shocks leave the future subject to O1–O3. This applies to macroeconomic, regulatory, power, export-control, cyber, litigation, supply-chain, and international shocks.

Pairwise overlap is eliminated by the test order:

- O5 has priority over all operating outcomes.
- O4 has priority over O1–O3.
- O1’s software, diversification, and owner-cash tests distinguish it from infrastructure-led O2.
- O2’s self-funding test distinguishes it from O3.
- O3 is the exhaustive residual.

Accordingly, each future is assigned once and the five outcomes jointly cover all futures.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | Platform compounding | Managed inference, Forge/W&B, storage, networking, and orchestration become a material platform; workflow and data advantages become demonstrated outcome-dependent moats; customer concentration falls. P8–P10 owner-cash margin **10%–16%**, central 13%, with net repayment. | **14%** | Managed-inference and ancillary ARR are growing rapidly, Forge is launched, and NVIDIA may broaden distribution. Against that, software economics remain undisclosed, current revenue is overwhelmingly infrastructure-backed, and no present platform moat was established. | Initial evidence by **P7**; confirmed only if the platform, diversification, and owner-cash tests persist through **P10**. |
| O2 | Contracted utility | Take-or-pay contracts, prepayments, scarce powered sites, asset-level financing, and fleet recontracting allow infrastructure cohorts to amortize and produce modest cash. Software remains ancillary. P8–P10 owner-cash margin **3%–8%**, central 5.5%; net borrowing becomes non-positive. | **29%** | Supported by 98% committed revenue, recent prepayments, higher expected contribution margins, selected A100/H200 renewals, investment-grade project finance, and current backlog. Limited by absent contract-level returns, explicit renewal risk, and the time-boxed nature of contracts. | Confirmed from the audited results for **P8–P10**, after the present major contract cohorts begin to mature. |
| O3 | Capital treadmill | Backlog converts and revenue may remain strong, but capex, refresh, leases, interest, and deployment costs continue to require debt and/or equity. P8–P10 owner-cash margin **−5% to 2%**, central −1% after six points of net borrowing. | **33%** | Closest to the observed financing mechanism: strong demand alongside capex far above revenue and recurring capital raising. Q3 margin improvement and customer funding are contrary evidence but do not yet establish self-funding. | Formally the **P10 residual**; recurring external financing through P6–P8 can make it observable earlier. |
| O4 | Recontracting squeeze | Customer insourcing, custom silicon, nonrenewals, or pricing normalization reduce fleet economics. CoreWeave records impairments or contracts, but avoids formal restructuring through capex cuts, equity, asset sales, or negotiated amendments. Owner-cash margin **−25% to −10%** during the trigger and **−3% to 3%** after downsizing. | **14%** | Concentration, hyperscaler internal buildouts, contract expiry, and limited full-cycle renewal evidence support the path. Current pricing, backlog, power commitments, and customer investments are substantial contrary evidence. | When the impairment or two-consecutive-period contraction test is met, no later than **P10**. |
| O5 | Balance-sheet break | A delivery, customer, funding, covenant, or refinancing failure produces acceleration, distressed exchange, foreclosure, restructuring, or liquidation that materially impairs today’s common equity. Pre-resolution owner-cash margin **−35% to −15%**, central −27%; post-event owner cash for old common is not meaningful. | **10%** | Supported by recourse debt, leases, near-term debt service, variable rates, covenants, and continuing capital needs. Reduced by backlog, prepayments, project finance, improving operations, and recent financing access. | Immediately upon a qualifying event at any time through **P10**; otherwise rejected at P10. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Capex/debt versus eventual cash return | Oppenheimer analyst via Kiplinger; Axios/Bernstein; Reddit | P1 shows H1 debt service above operating cash and continued external-financing expectations; P4–P5 show improving adjusted margins but $37–$39 billion of capex and $1.05–$1.15 billion of Q4 interest. | **Drives O2 versus O3 and conditions O5.** The market quote, bond yield, rating, and analyst conclusion were excluded. |
| Software attach and higher-value workloads | Oppenheimer analyst; Deutsche Bank Q&A; Reddit preview; management | P3 reports managed-inference ARR above $100 million and ancillary ARR above $400 million; P4 records Forge’s launch; no segment revenue or margin is disclosed. | **Drives O1; otherwise conditions O2/O3.** Retained prospectively because the effect is unproven, not rejected for lack of current scale. |
| Older-GPU residual economics | JPMorgan and Cantor Q&A; Tom’s Hardware; Reddit | P2–P3 confirm an A100 contract through 2029 and a premium three-year H200 renewal, but management said only a limited fleet portion was then up for renewal. | **Conditions O2, O3, and O4.** Helpful evidence, but selected contracts cannot establish fleet-wide useful life or residual value. |
| Shorter contracts and financing mismatch | Cantor Q&A; financing press coverage | P9 shows DDTL 5.5’s approximately five-year debt maturity, three-year average underlying contracts, SOFR+5.50% pricing, 1.35× DSCR, and material-contract default provisions. | **Drives O2 versus O3; conditions O5.** Higher short-term pricing helps O2, while lender-assumed renewal risk supports O3/O5 if renewals disappoint. |
| Backlog quality rather than headline size | Reddit preview; analyst Q&A | P1 defines RPO net of estimated credits, delays, and resale rights and provides its 78-month recognition schedule; P4 reports $132.5 billion of broader backlog. | **Conditions O2–O5.** Rejected as a standalone outcome because backlog does not reveal contract-level cash returns. |
| Customer concentration and receivable collection | Reddit discussion; news commentary | P1 shows Q2 revenue concentrations of 36%, 26%, and 10%, two 32% receivable concentrations, deferred revenue, and cleanly defined RPO adjustments. | **Conditions O4 and O5.** Unsupported fraud allegations were rejected; the disclosed material weaknesses and clean financial-statement opinion remain separate facts. |
| Hyperscaler insourcing and custom silicon | Barclays Q&A; trade and news discussion | P11 documents Microsoft’s first-party silicon and data-center expansion; P12 documents Meta’s internal capex and custom-silicon effort; P6 confirms Meta simultaneously committed to CoreWeave through 2032. | **Drives O4 and conditions O2/O3.** Internal build and external CoreWeave use can coexist, so this is not an automatic demand-collapse assumption. |
| Power access, local opposition, and grid delays | Evercore Q&A; news coverage | P3 says management’s current 8 GW roadmap was not then affected; P13 documents genuine grid/equipment bottlenecks; P14 shows FERC action intended to accelerate connections while protecting ratepayers. | **Condition inside all outcomes.** Delay without lost demand belongs in O2/O3; impairment in O4; financing failure in O5. |
| Deployment execution | Wells Fargo Q&A; Reddit preview; news | P14 confirms a 2025 third-party delay deferred revenue and capex but preserved contract value through a schedule extension; P4 shows subsequent active-power and revenue growth. | **Conditions O2–O5.** The earlier delay confirms execution risk but does not support a separate outcome because consequences vary. |
| Customer prepayments as a funding source | Management announcement; analyst and forum debate | P1 reports historical 15%–25% weighted-average active-contract prepayments; P2 says about 70% of Q2 deals included prepayments; P4 prospectively expects about $9 billion in three months. | **Conditions O2/O3 and reduces O5 only upon receipt.** The announced $9 billion was not treated as cash already collected. |
| NVIDIA partnership and possible distribution | Company/NVIDIA announcement; analysts and forums | P7 confirms the $2 billion investment but makes the 5 GW build and software-reference-architecture work conditional on future agreements. | **Conditions O1–O3; rejected as a standalone rescue outcome.** |
| Regulatory or political data-center restriction | Evercore Q&A; Kiplinger/news | P13–P14 show both physical constraints and policy efforts to accelerate large-load integration. CoreWeave says location may shift even when demand persists. | **Cross-cutting condition, not an outcome.** Assigned by its effect under the partition rule. |