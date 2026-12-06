# Alphabet Inc. — Weigh Stage

**Valuation date:** November 12, 2026  
**Security:** Alphabet Class A common stock, Nasdaq: GOOGL

Probabilities and assumptions were chosen from primary evidence only. Analyst questions, Reuters coverage, and practitioner commentary were used to identify disputed topics, not to import forecasts, consensus, price targets, or market-implied probabilities. No market quote or reverse DCF was used.

The calculations are in [02-weigh-outcomes.ps1](/C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261113T000700Z-e10b/workings/02-weigh-outcomes.ps1). The probabilities sum to exactly 1.00 and the script reproduces every owner-cash margin below. SHA-256: `FBA6AA4712E0D91BEFB667FA895471B1A68F35857A0F0CB58A3E819D99234153`.

## Conclusion

The outcome distribution separates two independently uncertain mechanisms:

1. Whether Alphabet retains and monetizes the consumer search/agent relationship as AI changes how users obtain information and complete transactions.
2. Whether the current Cloud, TPU, and data-center investment cycle converts binding demand into attractive incremental owner cash rather than low-margin hardware revenue and stranded capacity.

That produces five mutually exclusive outcomes:

| Consumer/search mechanism | Cloud and infrastructure mechanism | Outcome |
|---|---|---|
| AI expands Search and monetization; user relationship remains with Google | Cloud/TPU contracts convert at attractive returns | O1 Platform Flywheel |
| Search remains broadly captive but AI monetization catches up only gradually | Cloud grows, but capital intensity remains elevated | O2 Managed Migration |
| Remedies and third-party agents erode Google’s consumer interface | Cloud, Gemini, and TPU become the replacement profit engine | O3 Cloud Offset |
| Search remains resilient | Cloud/TPU becomes an overbuilt or low-return subsidy recipient | O4 Search Subsidy |
| Search interface erodes | Infrastructure demand, margins, or utilization also disappoint | O5 Dual Erosion |

O2 is not a renamed “base case.” Its mechanism is continuing Search distribution and advertiser demand combined with incomplete AI monetization and a contract-supported—but capital-intensive—Cloud build. O3 and O4 are retained separately because current evidence supports either engine succeeding while the other disappoints.

The unconditional probabilities are:

- O1 Platform Flywheel: **25%**
- O2 Managed Migration: **35%**
- O3 Cloud Offset: **17%**
- O4 Search Subsidy: **15%**
- O5 Dual Erosion: **8%**

## Findings that changed the candidate set

### 1. Search usage is expanding, but current AI monetization is demonstrably lower

Google reports more than one billion monthly AI Mode users, queries more than doubling each quarter since launch, and average AI Mode queries three times longer than traditional searches. It attributes record query volume to the new AI features. Those are company operational claims, not audited measures. [Google, “How AI Mode is changing and expanding the way people search,” usage section](https://blog.google/products-and-platforms/products/search/ai-mode-us-insights/)

The favorable evidence is not merely engagement:

- Management says a majority of AI Mode queries are incremental.
- Q3 Search revenue still grew 12% to $63.3 billion.
- Search ad experiments are being expanded across AI Overviews and AI Mode.
- Management says click-through rates for sponsored and organic product listings in AI Mode are already similar.
- Agentic commerce may introduce transaction, subscription, and advertising opportunities. [Alphabet Q3 2026 call, prepared remarks and Doug Anmuth/Justin Post Q&A](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx)

The contrary evidence is equally explicit: management said strong AI Mode query growth reduced Q3 Search growth because AI Mode monetization remained below traditional Search. That admission prevents treating higher query volume as an established economic benefit. It is the principal distinction between O1 and O2 and supports the search-erosion branches in O3 and O5.

### 2. Apple validates Gemini but can also move the consumer interface away from Google Search

Apple and Google entered a multi-year arrangement under which the next generation of Apple Foundation Models is based on Gemini models and Google cloud technology. [Google and Apple joint statement, January 12, 2026](https://blog.google/company-news/inside-google/company-announcements/joint-statement-google-apple/)

Apple subsequently released Siri AI in beta across its operating systems. Siri can answer broad web questions and act across apps without a user entering Google Search directly. [Apple, “Siri AI … is here,” September 14, 2026, product and availability sections](https://www.apple.com/newsroom/2026/09/siri-ai-a-profoundly-more-capable-and-personal-assistant-is-here/)

The same agreement therefore supports two branches:

- It validates Gemini as an externally selected platform and may generate model/cloud revenue in O1–O3.
- It gives Apple greater control over the consumer interface and may disintermediate visible Google Search usage in O3 or O5.

The economics and whether Siri web answers generate Google search-ad opportunities were not disclosed. The partnership is a condition, not a standalone outcome.

### 3. Cloud demand has stronger contractual support than backlog alone suggested

Google Cloud’s Q3 revenue rose 103% to $30.7 billion, its operating margin reached 36.2%, and management said GCP represented the vast majority of revenue. TPU systems were a meaningful but undisclosed contributor. Management also said Cloud remained capacity constrained. [Alphabet Q3 call, Cloud results and Mark Shmulik Q&A](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx)

Cloud backlog was $560.8 billion at September 30, 2026, with just over 55% expected to be recognized within 24 months. Its quality remains imperfect because:

- The definition changed in 2026 to include contracts of one year or less.
- $16.8 billion related to Crux, an unconsolidated related party.
- Backlog includes TPU systems and therefore is not purely recurring cloud-service revenue.
- Revenue recognition still depends on capacity delivery and customer utilization. [Alphabet Q3 2026 Form 10-Q, Note 2, “Revenue Backlog”](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm)

A newly available primary source materially strengthens the demand evidence. Anthropic’s prospectus discloses:

- A minimum Google hosting commitment of approximately **$121.3 billion** through July 2033, subject to true-up if usage falls short.
- Additional TPU compute expected in 2028–2031 with estimated payments of **$125–150 billion**, although this additional amount is not a fixed-dollar obligation.
- Amazon remains Anthropic’s primary cloud and training provider.
- Anthropic also has large commitments to Amazon, Microsoft, SpaceXAI, AMD, Lambda, and others. [Anthropic prospectus, “Infrastructure Service Arrangements,” pp. 178–179](https://ipo.anthropic.com/documents/us/prospectus.pdf)

This supports O1 and O3 because part of Google’s demand is binding rather than aspirational. It also creates concentration and counterparty risk for O4 and O5: large reported demand can coexist with a customer that is itself financing extraordinary multi-provider infrastructure obligations.

### 4. TPU system sales are a different economic mechanism from hosted Cloud

Management disclosed that TPU inventory is built only after contracts are signed. Revenue and cash arrive upon delivery. Direct deployment in customer or third-party data centers can transfer some facility construction away from Alphabet. [Alphabet Q3 call, Ross Sandler Q&A](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx)

Oracle and Google separately confirmed that Oracle Cloud will deploy Google TPUs beginning in 2027. Oracle becomes the first outside hyperscaler to offer them. [Google Cloud/Oracle, “Bringing Google TPUs to Oracle Cloud Infrastructure,” October 27, 2026](https://cloud.google.com/blog/products/infrastructure/bringing-google-tpus-to-oracle-cloud-infrastructure)

This creates a genuine upside mechanism:

- Broader distribution.
- Higher production scale.
- Potentially better unit economics.
- Less need for Alphabet to own every associated data center.

But product margins are undisclosed. Q3 cost of revenue rose partly because of TPU system hardware, and management expects third-party bridging capacity to depress near-term Cloud margins. TPU system growth can therefore raise revenue while lowering consolidated revenue quality or owner-cash conversion. That mechanism defines O4 rather than merely changing a growth rate within O1.

### 5. Capital intensity is no longer a temporary rounding issue

Alphabet maintained FY2026 capex guidance of $195–205 billion and expects another significant increase in 2027. Higher depreciation, energy, and data-center operating expenses will follow. TTM company-defined free cash flow was only $19.7 billion, and Q3 free cash flow was negative $9.1 billion. [Alphabet Q3 call, CFO outlook and cash-flow discussion](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx)

At September 30, Alphabet disclosed:

- $924.4 billion of maximum purchase commitments.
- $130.5 billion of leases not yet commenced.
- $75.7 billion of data-center backstop obligations.
- $22.8 billion of guarantees.
- $21.9 billion of equity commitments.

Some commitments contain flexible price and volume terms, so the maximum is not an unavoidable liability. Nevertheless, the amounts and management’s 2027 guidance require every outcome to carry substantial early-period reinvestment. [Alphabet Q3 2026 10-Q, MD&A “Purchase Commitments and Other Contractual Obligations”](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm)

This evidence caused the early-period capex inputs to be raised after the first calculation draft. It reduced early owner cash in every outcome without changing probabilities.

### 6. Search remedies are operational, not a remote legal contingency

The U.S. search final judgment is being implemented. A September 2026 compliance report shows active work on competitor certification, data-sharing templates, syndication, source-code access, and Search Text Ads auction monitoring. Several mechanisms were not yet fully operational, which makes the ultimate effect uncertain rather than absent. [DOJ, second compliance status report, pp. 13–16](https://www.justice.gov/atr/media/1461926/dl)

In the EU, Alphabet must provide qualifying search engines—including eligible AI chatbots—with anonymized ranking, query, click, and view data. The specified implementation schedule required dataset completion by November 2026 and pricing by January 2027. [European Commission, “Sharing of Google Search data,” objective, scope and implementation schedule](https://digital-markets-act.ec.europa.eu/businesses-portal/data-access/alphabet-specification-proceedings-sharing-google-search-data_en)

The European Commission also found unlawful self-preferencing in Search and required equal treatment or removal of preferential prominence. [EUR-Lex, Case DMA.100193, §§4–5](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A52026DMA100193)

The UK CMA has imposed publisher-control, fair-ranking, and data-portability requirements and is considering stronger search-choice requirements. Publishers can opt out of content use in Search AI features. [UK CMA case page, 2026 conduct-requirement timeline](https://www.gov.uk/cma-cases/googles-general-search-and-search-advertising-services)

These measures support O3 and O5 because they directly attack distribution and proprietary-data barriers. Contrary evidence is that access remains audited, purpose-limited, and operationally incomplete, while Google Search continued growing after the remedies were announced. That supports O1, O2, and O4.

### 7. Ad-tech relief changes conduct but does not currently force a breakup

The September 2026 ad-tech order requires interoperability with Prebid and competing publisher ad servers, publisher-data portability, nondiscriminatory AdWords bidding, auction disclosures, and monitoring. Structural divestiture was not ordered. [U.S. DOJ, ad-tech remedy summary, ordered-relief bullets](https://www.justice.gov/index.php/opa/pr/department-justice-again-wins-substantial-relief-against-google)

Consequently:

- Margin and marketplace-network erosion are conditions in all outcomes.
- A forced breakup is not retained as a standalone outcome on current evidence.
- If an appellate or subsequent order later mandates divestiture, the outcome set must be reopened.

### 8. Waymo is proven at ride scale but not yet proven economically

Waymo reported 15 million rides during 2025, more than 400,000 weekly rides by February 2026, and plans for substantial city expansion. It raised $16 billion in outside equity financing. [Waymo, “Accelerating our global growth,” February 2, 2026](https://waymo.com/blog/2026/02/waymo-raises-usd16-billion-investment-round/)

It later obtained $5 billion of non-recourse debt, showing that outside lenders will finance the subsidiary without an Alphabet guarantee. [Waymo, “Closes $5 Billion Debt Financing,” October 8, 2026](https://waymo.com/blog/2026/10/waymo-closes-5-billion-debt-financing/)

Contrary evidence is material:

- Alphabet still reported a $2.0 billion Other Bets operating loss in Q3.
- No revenue per ride, contribution margin, fleet utilization, vehicle capital, or insurance economics are disclosed.
- NHTSA opened a November 2026 recall query concerning continued incidents involving stopped school buses after an earlier remedy.
- Separate 2026 recalls addressed flooded roads and construction zones. [NHTSA recall query RQ26-006](https://static.nhtsa.gov/odi/inv/2026/INOA-RQ26006-19477.pdf); [NHTSA recall 26E-035](https://static.nhtsa.gov/odi/rcl/2026/RCLRPT-26E035-7637.pdf)

Waymo therefore remains a condition:

- O1 includes eventual commercial contribution after continued investment.
- O2–O4 assume scaling but no material consolidated owner cash until late in the forecast.
- O5 includes safety, regulatory, or funding constraints and continuing losses.

Its private financing valuation was not used to select probabilities or forecast owner cash.

## Candidate-outcome disposition

| Candidate mechanism | Supporting evidence | Contrary evidence | Disposition |
|---|---|---|---|
| Search AI flywheel | Incremental AI queries, one billion AI Mode users, Q3 Search growth, ad experiments, Apple/Gemini agreement | Current AI Mode monetization is lower; compute cost is higher; remedies attack defaults and data | Retained as O1; partial version drives O2 |
| Controlled Search migration | Search still grew 12%; owned distribution and advertisers remain; monetization experiments are scaling | Third-party agents, choice screens, data sharing, and publisher controls may accelerate disintermediation | Retained as O2 |
| Cloud replaces part of Search economics | Cloud growth and margin, large backlog, binding Anthropic commitment, Oracle distribution | Hardware mix, customer concentration, capital intensity, and third-party-capacity costs | Retained as O3 |
| Search funds an AI overbuild | Search remains highly profitable; capex, inventory, commitments, and undisclosed TPU margins are unusually large | TPU inventory follows signed contracts; Anthropic commitment is substantially non-cancellable; Cloud margin is currently strong | Retained as O4 |
| Both engines weaken | Search remedies and AI substitution can coincide with infrastructure oversupply or low hardware returns | Current Search/Cloud growth, liquidity, signed contracts, and owned distribution make simultaneous failure less likely | Retained as O5 |
| Forced breakup | DOJ sought structural remedies; regulatory scrutiny is broad | Search and ad-tech courts imposed behavioral remedies and rejected the principal divestiture requests | Rejected as a current standalone outcome; reopening condition |
| Default or restructuring | Commitments and borrowing are large | $265.1 billion cash and marketable securities, additional investments, profitable operations, and long-dated debt provide substantial capacity | Rejected; none of the retained outcomes assumes default |
| Waymo breakout | Rapid rides, geographic expansion, outside equity and non-recourse debt | No unit economics; continuing losses; safety investigations | Condition inside outcomes, not a mutually exclusive Alphabet outcome |
| Standalone macro or FX shock | Advertising is cyclical and Q4 FX is a management-identified headwind | It affects every business mechanism and does not define a distinct company future | Cross-cutting condition inside all outcomes |
| Litigation fine case | Accrued legal liabilities and DMA fines are material | Fines alone do not define a distinct operating mechanism | Cash and margin condition inside outcomes |

## Operating economics

### Normalized-income anchor

FY2025 supplies a useful, though incomplete, normalized-net-income anchor:

\[
(158{,}826\ \text{pretax income}
-24{,}080\ \text{equity gain}
-540\ \text{debt gain})
\times(1-16.8\%)
=111{,}659.392
\]

Dividing by FY2025 revenue of $402,836 million produces a **27.72% normalized-net-income anchor margin**. [DA]

This calculation removes security gains but does not add back legal charges, so it is not a final normalized figure. Its purpose is to anchor the outcome net-income margins rather than derive them from reported TTM net income, which is dominated by securities gains. Source inputs are in [Alphabet 2025 Form 10-K, p. 36, consolidated income statement and Note 3](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm).

### Owner-cash margins

“Early” means the average operating profile during 2027–2029. “Mature” means the operating profile expected during years 7–10, not a terminal-growth assumption. These are judgments to size the outcomes; the model stage will build the annual schedules.

All figures are percentages of outcome revenue:

| ID | Period | Normalized net-income margin | D&A | Capex | Working-capital investment | Other reinvestment | Net borrowing | Owner-cash margin |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | Early | 28.0% | 9.0% | (35.0)% | (2.0)% | (1.0)% | 4.0% | **3.0%** |
| O1 | Mature | 28.5% | 9.0% | (15.0)% | (1.0)% | (0.5)% | 0.0% | **21.0%** |
| O2 | Early | 24.5% | 9.5% | (38.0)% | (2.0)% | (1.0)% | 6.0% | **(1.0)%** |
| O2 | Mature | 25.0% | 9.0% | (17.0)% | (1.0)% | (0.5)% | 0.0% | **15.5%** |
| O3 | Early | 19.0% | 10.0% | (36.0)% | (2.0)% | (1.0)% | 7.0% | **(3.0)%** |
| O3 | Mature | 21.0% | 10.0% | (18.0)% | (1.5)% | (0.5)% | 0.0% | **11.0%** |
| O4 | Early | 23.0% | 10.0% | (42.0)% | (3.0)% | (1.0)% | 8.0% | **(5.0)%** |
| O4 | Mature | 22.0% | 10.0% | (22.0)% | (1.0)% | (0.5)% | 1.0% | **9.5%** |
| O5 | Early | 13.0% | 11.0% | (39.0)% | (3.0)% | (2.0)% | 8.0% | **(12.0)%** |
| O5 | Mature | 16.0% | 11.0% | (19.0)% | (1.5)% | (1.0)% | 1.0% | **6.5%** |

The calculation is:

\[
\text{Owner cash margin}
=\text{normalized NI margin}
+\text{D\&A}
-\text{capex}
-\text{working capital}
-\text{other reinvestment}
+\text{net borrowing}.
\]

SBC is not added back. Other reinvestment includes normalized acquisition spending. Equity issuance is not treated as owner cash; where an outcome needs equity financing, the later model must reflect dilution separately.

The early pre-financing owner-cash margins—before net borrowing—are:

- O1: **(1.0)%**
- O2: **(7.0)%**
- O3: **(10.0)%**
- O4: **(13.0)%**
- O5: **(20.0)%**

These negative early profiles are intentional. Management has guided to at least two more years of very high investment, and TTM company free cash flow has already compressed to $19.7 billion.

### Financing assumptions

- **O1:** Average early net borrowing of 4% of revenue bridges the peak build. Capital spending then falls toward depreciation plus growth investment; no continuing mature net borrowing.
- **O2:** Early net borrowing averages 6%. Cash and selected security sales may supplement funding. Repurchases remain constrained until owner cash recovers.
- **O3:** Early net borrowing averages 7% while Alphabet builds the Cloud replacement engine. Mature borrowing returns to zero once contracted infrastructure is delivered.
- **O4:** Early borrowing averages 8%, with possible additional equity issuance or asset monetization because Search cash does not fully fund the overbuild. Mature net borrowing remains 1%.
- **O5:** Early borrowing averages 8%, but additional equity issuance, security sales, capex cancellations, and restructuring would also be required. The outcome assumes retrenchment, not default. Mature borrowing remains 1%.

Alphabet’s TTM net borrowing was approximately 20.5% of TTM revenue, so these multi-year averages are below the current financing spike while still acknowledging that the old debt-light capital structure no longer describes the investment cycle.

## Probability judgments

### O1 Platform Flywheel — 25%

**Supporting evidence**

- AI Mode has reached large scale and most AI Mode queries are reportedly incremental.
- Search revenue still grew 12% even while lower-monetizing AI queries expanded.
- Cloud grew 103% and produced a 36.2% operating margin.
- Anthropic’s minimum hosting commitment, Oracle TPU deployment, and Apple’s Gemini selection are binding or implemented external validations.
- TPU inventory is reportedly procured only after signed contracts.
- Direct customer and third-party deployment can reduce Alphabet-owned facility requirements.

**Contrary evidence**

- AI Mode currently monetizes below traditional Search.
- Search-data sharing and choice requirements directly weaken existing barriers.
- Cloud growth contains an undisclosed TPU hardware contribution.
- Third-party capacity will reduce near-term Cloud margins.
- The capital program produces negative pre-financing owner cash during the early years.

**Conditional branches**

O1 requires both engines to work: AI interactions must expand commercial activity without transferring the customer relationship to another agent, and Cloud/TPU gross profit must grow fast enough to absorb depreciation, energy, inventory, and financing costs. A Search success combined with infrastructure disappointment becomes O4, not O1.

### O2 Managed Migration — 35%

**Supporting evidence**

- Current Search, YouTube, subscription, and advertiser demand remains resilient.
- Google controls major owned distribution and retains the largest body of search interactions.
- AI ads are being introduced progressively rather than replacing the entire format at once.
- Cloud’s signed demand provides growth even if margins are below O1.
- Regulatory access is restricted to qualified recipients and remains operationally complex.

**Contrary evidence**

- The AI Mode monetization gap is already visible.
- Search remedies are now in implementation rather than merely under appeal.
- The Cloud build is much larger than the historical capital cycle.
- Binding customer contracts do not reveal Alphabet’s unit margin.

**Conditional branches**

O2 is resolved when Search remains a major consumer interface, AI monetization narrows but does not fully close the gap, and Cloud contracts convert without either exceptional returns or material impairment. Stronger monetization and infrastructure returns move the result to O1; structural Search erosion or infrastructure overbuild moves it to O3 or O4.

### O3 Cloud Offset — 17%

**Supporting evidence**

- Regulators are opening Search data, ranking, defaults, and publisher controls.
- Siri and other agents can answer and act without a visible Google Search session.
- Google can still earn through Gemini, Cloud, TPU systems, cybersecurity, Workspace, and subscriptions even if another interface owns the user.
- Anthropic’s minimum commitment and Oracle distribution provide observable Cloud demand.

**Contrary evidence**

- Search continues to grow and Google says most AI Mode usage is incremental.
- The Apple arrangement itself selects Gemini and Google cloud technology.
- Search remains substantially larger and more profitable than Cloud.
- Replacing Search owner cash requires Cloud economics that are not yet disclosed.

**Conditional branches**

O3 requires sustained loss of Search’s user-interface economics while Cloud and TPU contracts still produce attractive utilization and operating profit. If Cloud does not offset the Search decline, the path is O5.

### O4 Search Subsidy — 15%

**Supporting evidence**

- Search remains resilient enough to fund substantial investment.
- TPU systems introduce hardware and inventory economics into a historically service-heavy segment.
- Product-level gross margin is undisclosed.
- Commitments, depreciation, third-party capacity, and energy costs are exceptionally large.
- Anthropic and Crux create customer and related-party concentration.

**Contrary evidence**

- Cloud’s current margin is strong.
- Management reports that TPU inventory is tied to signed contracts.
- Anthropic disclosed a substantial minimum-spend obligation.
- Direct and third-party TPU deployment can reduce Alphabet’s facility capital.

**Conditional branches**

O4 requires Search to remain economically durable while Cloud/TPU utilization, margins, or cash conversion disappoint. A general Search collapse is excluded from O4 and belongs in O5.

### O5 Dual Erosion — 8%

**Supporting evidence**

- Search barriers face simultaneous pressure from AI substitution, data sharing, choice requirements, publisher controls, and ad-tech interoperability.
- Capital commitments and depreciation continue even if demand or monetization weakens.
- Cloud demand is concentrated partly among customers carrying their own extraordinary infrastructure commitments.
- Alphabet-level AI R&D, Cloud capacity, and Waymo losses could remain high together.

**Contrary evidence**

- Search and Cloud are currently growing strongly.
- Alphabet has multiple distribution points, a large advertiser base, signed Cloud contracts, substantial liquidity, and separately valuable investments.
- Courts have imposed behavioral remedies rather than breakups.
- Alphabet can reduce repurchases, sell securities, issue debt/equity, and cancel flexible commitments before facing insolvency.

**Conditional branches**

O5 is a simultaneous operating impairment, not a default case. A future finding that restructuring or liquidation becomes plausible would require a new, separately valued outcome.

## Source register

Sources below were retrieved November 12, 2026, approximately 18:28–18:32 CST. Figures labeled **DA** are reproduced in the accompanying script; probabilities and outcome definitions are **J**.

- **W1 — SEC/Alphabet**, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm). Locators: statements, pp. 4–9; Notes 2, 3, 6, 8, 10, 12 and 15, pp. 10–43; MD&A, pp. 44–57; legal proceedings and risks, pp. 60–64.
- **W2 — Alphabet Investor Relations**, [Q3 2026 earnings call](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx), October 28, 2026. Locators: Search/ads, Cloud, capex and ROIC prepared remarks; Q&A with Doug Anmuth, Brian Nowak, Eric Sheridan, Ross Sandler, Justin Post, Mark Shmulik, and Michael Nathanson.
- **W3 — SEC/Alphabet**, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm). Locators: MD&A pp. 29–43; consolidated income statement; Note 3 investments; Note 14 income taxes; Note 15 segments.
- **W4 — Google**, [How AI Mode is changing and expanding the way people search](https://blog.google/products-and-platforms/products/search/ai-mode-us-insights/), May 19, 2026. Locator: AI Mode usage and query-behavior bullet list.
- **W5 — Google and Apple**, [Joint statement from Google and Apple](https://blog.google/company-news/inside-google/company-announcements/joint-statement-google-apple/), January 12, 2026. Locator: multi-year Gemini/Foundation Models collaboration.
- **W6 — Apple**, [Siri AI is here](https://www.apple.com/newsroom/2026/09/siri-ai-a-profoundly-more-capable-and-personal-assistant-is-here/), September 14, 2026. Locators: “An Entirely New Siri,” web answers, app actions and availability.
- **W7 — Google Cloud and Oracle**, [Bringing Google TPUs to Oracle Cloud Infrastructure](https://cloud.google.com/blog/products/infrastructure/bringing-google-tpus-to-oracle-cloud-infrastructure), October 27, 2026. Locators: 2027 deployment, system architecture, portability and OCI distribution.
- **W8 — Anthropic**, [U.S. prospectus](https://ipo.anthropic.com/documents/us/prospectus.pdf), November 2026. Locators: “Infrastructure Service Arrangements,” pp. 178–179; Google, Amazon and other compute obligations.
- **W9 — Anthropic**, [Expansion of Google and Broadcom compute partnership](https://www.anthropic.com/news/google-broadcom-partnership-compute), April 6, 2026. Locators: multiple-gigawatt TPU commitment, multi-cloud strategy and AWS-primary-provider statement.
- **W10 — U.S. DOJ/Plaintiff States**, [Second status report on enforcement and Google’s compliance](https://www.justice.gov/atr/media/1461926/dl), filed September 17, 2026. Locators: competitor certification, user-data safeguards, auction monitoring and Google responses, pp. 13–16.
- **W11 — European Commission**, [Alphabet specification proceedings—sharing of Google Search data](https://digital-markets-act.ec.europa.eu/businesses-portal/data-access/alphabet-specification-proceedings-sharing-google-search-data_en). Locators: objective, data scope, eligible recipients, privacy limits, pricing and implementation schedule.
- **W12 — EUR-Lex/European Commission**, [DMA.100193 Google Search decision summary](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A52026DMA100193). Locators: §§1, 4 and 5; self-preferencing finding, cease-and-desist order and fine.
- **W13 — UK Competition and Markets Authority**, [Google general search and search-advertising case](https://www.gov.uk/cma-cases/googles-general-search-and-search-advertising-services). Locator: 2026 publisher, fair-ranking, data-portability and user-choice actions.
- **W14 — U.S. DOJ**, [Ad-tech behavioral remedies](https://www.justice.gov/index.php/opa/pr/department-justice-again-wins-substantial-relief-against-google), September 16, 2026. Locator: ordered-relief bullet list.
- **W15 — Waymo**, [Accelerating our global growth](https://waymo.com/blog/2026/02/waymo-raises-usd16-billion-investment-round/), February 2, 2026. Locators: financing, rides, autonomous mileage and city-expansion claims.
- **W16 — Waymo**, [Waymo closes $5 billion debt financing](https://waymo.com/blog/2026/10/waymo-closes-5-billion-debt-financing/), October 8, 2026. Locator: financing structure and intended use; non-recourse terms confirmed in W1 Note 6.
- **W17 — NHTSA**, [Recall Query RQ26-006](https://static.nhtsa.gov/odi/inv/2026/INOA-RQ26006-19477.pdf), opened November 6, 2026; and [Recall 26E-035](https://static.nhtsa.gov/odi/rcl/2026/RCLRPT-26E035-7637.pdf), June 2026. Locators: investigation summary; defect, chronology and remedy.
- **W18 — Reuters**, [Alphabet Q3 coverage syndicated by MarketScreener](https://www.marketscreener.com/news/alphabet-s-google-cloud-unit-beats-quarterly-revenue-estimates-on-steady-ai-demand-ce785cd3d981ff26), October 28, 2026. Locator: capex, Search monetization and free-cash-flow concerns. Outside-topic lead only.
- **W19 — Reuters**, [Ad-tech remedy coverage syndicated by MarketScreener](https://www.marketscreener.com/news/google-defeats-us-bid-to-force-ad-tech-sale-ce7858d3d980f425), September 2, 2026. Locator: behavioral relief versus requested divestiture. Outside-topic lead only.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| **O1** | **Platform Flywheel** | AI Mode and agentic commerce expand commercial queries while monetization approaches traditional Search; Google retains the user relationship. YouTube, subscriptions and Apple/Gemini add distribution. Cloud backlog converts, TPU systems scale through Google, Oracle and customer facilities, and infrastructure utilization produces attractive returns. Consolidated growth remains high-single to low-double digit through the middle years before moderating. Early owner-cash margin **3.0%** after 4.0% net borrowing; mature margin **21.0%** with no net borrowing. Waymo can begin contributing late in the path, but is not required for the mechanism. | **0.25** | Search and Cloud are already growing, AI Mode usage is large, external partners selected Gemini/TPUs, and Anthropic has a binding minimum commitment. The probability is limited by current AI monetization drag, remedy implementation, undisclosed TPU margins, and exceptionally high capital intensity. | By 2028–2031: AI Search revenue per commercial interaction and Services margin; continued Search share and advertiser return; Cloud revenue excluding TPU sales; TPU gross margin and inventory conversion; backlog cash collection; capex/depreciation relative to incremental gross profit; Oracle and Anthropic capacity delivery. |
| **O2** | **Managed Migration** | Google retains most Search demand through owned distribution, data, advertiser liquidity and product quality, but AI Mode monetization closes only part of the gap. Cloud grows from signed contracts, while third-party capacity, depreciation and hardware mix keep returns below O1. Consolidated growth moves from high-single toward mid-single digits. Early owner-cash margin **(1.0)%** after 6.0% net borrowing; mature margin **15.5%** with no net borrowing. Waymo scales but remains immaterial to consolidated owner cash until late. | **0.35** | This best fits the coexistence of strong current demand and unresolved monetization/capital-return evidence. Search has not shown structural contraction, while remedies and capex make a clean flywheel outcome premature. | By 2029–2032: Search remains a major user interface without full AI monetization parity; Services margin remains durable but below O1; Cloud contracts convert without large impairments; capex falls toward 17% of revenue and debt financing ceases. |
| **O3** | **Cloud Offset** | AI assistants, choice requirements, publisher controls and data sharing weaken Google’s direct Search interface and advertising economics. Google nevertheless monetizes the transition as a model, cloud, cybersecurity and TPU provider to Apple, Anthropic, Oracle and enterprises. Cloud becomes the principal incremental profit engine, but the consolidated mix is more capital intensive than historic Search. Early owner-cash margin **(3.0)%** after 7.0% net borrowing; mature margin **11.0%** with no net borrowing. | **0.17** | Regulatory erosion and agent substitution are observable, while Cloud demand has contractual support. The probability remains below O1/O2 because Search continues to grow and replacing its owner cash requires Cloud unit economics not yet disclosed. | By 2028–2031: sustained Search share/revenue and Services-margin erosion attributable to changed interfaces or remedies; simultaneous successful Anthropic/Oracle/TPU deployment, Cloud utilization, cash collection, and positive segment economics sufficient to offset part of the lost Services profit. |
| **O4** | **Search Subsidy** | Google retains Search and advertiser demand, but AI infrastructure becomes a low-return hardware/capacity business. Backlog converts more slowly or at lower margins, third-party capacity persists, inventory and depreciation rise, and Search cash subsidizes the build. Consolidated revenue can still grow mid-single digits, but owner-cash conversion remains weak. Early owner-cash margin **(5.0)%** after 8.0% net borrowing; mature margin **9.5%**, including continuing 1.0% net borrowing. Additional equity issuance or asset monetization may be needed. | **0.15** | Large commitments, hardware mix, related-party backlog and undisclosed TPU margins support this mechanism. Binding contracts, current Cloud profitability and customer-funded facilities keep it below O2. | By 2028–2031: Search and Services remain resilient, while Cloud margin deteriorates after normalizing TPU hardware, backlog recognition misses delivery schedules, inventory/asset impairments appear, third-party capacity remains necessary, or capex stays above 20% of revenue without matching gross-profit growth. |
| **O5** | **Dual Erosion** | Third-party agents and remedies erode Search distribution, data and ad economics while infrastructure demand, customer credit, delivery or margins also disappoint. Depreciation and commitments lag the revenue slowdown; Other Bets and legal costs add pressure. Alphabet retrenches, sells securities, reduces optional spending, issues debt/equity and preserves solvency. Revenue is flat or contracts initially before low-single-digit recovery. Early owner-cash margin **(12.0)%** after 8.0% net borrowing; mature margin **6.5%**, including 1.0% continuing net borrowing. This is operating impairment, not default. | **0.08** | Both mechanisms are individually evidenced, but their simultaneous severe realization is constrained by Alphabet’s current growth, signed contracts, distribution, liquidity and ability to reduce investment. | By 2028–2032: sustained Search/Services decline attributable to substitution or remedies together with Cloud contract stress, material utilization or margin failure, impairments, capex cancellation, equity dilution, and no compensating subscription, YouTube, or Waymo owner cash. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| AI query growth versus Search revenue growth | Doug Anmuth, JPMorgan, Q3 call | W2: management said AI Mode query growth reduced Search growth because monetization was lower, while most AI Mode queries were incremental | **Drives O1, O2, O3 and O5.** This is the central Search mechanism, not a one-quarter comparison issue. |
| Internal AI productivity | Doug Anmuth and management | W2: management described recent internal coding productivity gains but said the relevant deployment was only about four weeks old | **Conditions O1 and O2.** Rejected as a separate outcome because there is no disclosed expense, headcount, quality or cash-flow result yet. |
| Agentic commerce and possible Search disintermediation | Justin Post, Bank of America | W2: management described Universal Cart, agent payments and new ad/subscription formats; W6 shows Siri acting across apps and the web | **Drives O1 versus O3/O5.** Agentic activity can enlarge Google commerce or transfer the interface to another platform. |
| Compute allocation and capital return | Eric Sheridan, Goldman Sachs; management; Reuters | W1–W2 confirm capex guidance, 2027 increase, commitments and current cash-flow pressure | **Conditions every outcome.** It determines owner-cash conversion but is not a standalone macro outcome. |
| TPU system margin and transfer of customer capex | Ross Sandler, Barclays | W2: inventory follows signed contracts; delivery produces revenue; customer/third-party sites can reduce Alphabet facility needs; product margins undisclosed | **Drives O1/O3 versus O4/O5.** This is a distinct Cloud economic mechanism. |
| Cloud growth excluding TPU systems and capacity constraints | Mark Shmulik, Bernstein | W2: GCP was the majority of Cloud revenue, growth excluding TPU was described only qualitatively, and management said more demand could be served with added capacity | **Drives all Cloud paths.** Lack of quantitative separation remains decisive. |
| Apple/Gemini agreement | Company announcement and Reuters coverage | W5–W6 confirm a multi-year collaboration and deployed Siri AI | **Conditions O1–O3.** Validates Gemini and Cloud, but Siri can also own the consumer interface; economics are undisclosed. |
| Anthropic compute commitment | Company announcement, news reports and Anthropic prospectus | W8–W9 disclose the $121.3 billion minimum Google spend, additional TPU demand, and multi-cloud dependence | **Drives O1/O3; conditions O4/O5.** Strong demand evidence paired with customer concentration and financing risk. |
| Oracle TPU distribution | Company/partner announcement | W7 confirms OCI deployment beginning in 2027 | **Conditions O1 and O3.** Broadens distribution and can transfer data-center capital, but no volume or margin is disclosed. |
| 2027 capex and management’s “attractive ROIC” expectation | Management | W2 confirms both the investment increase and the ROIC claim | **Conditions every ID.** The spending is incorporated; the unspecific ROIC statement is not adopted as a fact. |
| Search remedies and possible breakup | Regulators, DOJ, Reuters and legal news | W10–W14 show live behavioral remedies and data-sharing implementation; requested divestitures were not ordered | **Conditions O1–O5; standalone breakup rejected.** Reopen only if an appellate or later order requires structural separation. |
| EU/UK search data, publisher control and choice | European Commission and CMA announcements | W11–W13 specify data access, fair ranking, publisher opt-out and choice-screen processes | **Drives O3/O5 and conditions O1/O2/O4.** These directly weaken existing barriers, but implementation effect is not yet observable. |
| Ad-tech interoperability and auction transparency | DOJ announcement and news coverage | W14 confirms Prebid integration, data portability, nondiscrimination and monitoring | **Conditions every ID.** Expected to affect ad-tech economics but does not define a separate complete company outcome. |
| Waymo ride growth and external financing | Waymo announcements, news and call Q&A | W15–W17 confirm rides, equity/debt funding and current safety proceedings | **Conditions all IDs; standalone Waymo outcome rejected.** The evidence supports scale but not ride-level owner cash. |
| Wiz acquisition | Management and filing | W1 confirms the $29.5 billion completed acquisition and Cloud segment inclusion | **Conditions O1–O4.** Security cross-selling and integration may help Cloud, but no acquisition-specific revenue or margin is disclosed. |
| Share repurchases, debt and equity issuance | Management and filing | W1 shows no 2026 repurchases, remaining authorization, ATM issuance, preferred financing and debt issuance | **Conditions financing in every ID.** It affects dilution and owner cash, not the operating mechanism itself. |
| FX, advertising cyclicality and vertical-specific demand | Management call Q&A | W2 identifies Q4 FX, prior-year comparisons, retail and media timing | **Conditions every ID.** Rejected as a standalone outcome because it does not create a distinct long-term business mechanism. |