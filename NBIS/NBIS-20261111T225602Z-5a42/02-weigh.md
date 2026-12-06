# NBIS weigh-stage report

## Decision summary

Five mutually exclusive outcomes are retained:

- **O1 Platform Breakout — 25%**
- **O2 Contracted Scale — 40%**
- **O3 Buildout Shortfall — 17%**
- **O4 Demand Reset — 13%**
- **O5 Capital Restructuring — 5%**

The combined probability of commercial execution without material impairment is 65%, but the most likely individual path is a capital-intensive contracted-infrastructure business, not a software-like platform. Operational impairment without restructuring totals 30%. The formal restructuring tail is 5%.

These are unconditional subjective judgments derived from primary company, partner, competitor, and regulator evidence. They are not empirical frequencies and were not influenced by NBIS’s market quote, consensus forecasts, analyst price targets, or the valuation result. PowerShell verified that the probabilities total exactly `1.000000000`.

The valuation date remains **November 11, 2026**. Nebius is scheduled to publish Q3 results on November 12, so no Q3 Nebius results are incorporated. [W18]

## Material correction to the research stage

The research report’s June 30 balance sheet remains correct for that date, but its valuation-date capital structure was incomplete. Although no newer financial statements had been filed, Nebius completed material financing transactions after June:

- On August 24, Nebius closed **$5.75 billion** of new convertible notes: $3.45 billion of 0.50% notes due 2030 and $2.30 billion of 4.50% notes due 2034.
- It simultaneously exchanged **$800 million** of older original-principal notes for approximately **15.8 million Class A shares**.
- The new notes can initially convert into approximately **18.091 million shares**, subject to their conversion conditions.
- In October, the company added access to a **$3.5 billion, 364-day secured Citi facility**. The disclosure establishes availability, not the amount drawn, so it is not included in known debt. [W8–W9]

Derived post-transaction reference amounts are:

| Capital-structure item | Amount |
|---|---:|
| June convertible original principal | $8.000bn S |
| Less old notes exchanged for shares | $(0.800)bn S |
| New August convertible original principal | $5.750bn S |
| July secured facility | $0.775bn S |
| June other current debt | $0.047bn S |
| **Known original-principal debt after transactions** | **$13.772bn D** |
| Approximate contractual maturity/accreted principal | **$16.574bn D** |
| Additional Citi capacity, not assumed drawn | $3.500bn S |
| Post-exchange ordinary shares | **approximately 287.655m D** |
| Economic basic shares including NVIDIA warrant | **approximately 308.721m D** |
| Full-award count before any new-note conversion | **approximately 321.696m D** |
| Potential shares from August notes at initial conversion rates | **approximately 18.091m D** |

The maturity-principal estimate reflects the new notes accreting to 110% and 125% of original principal and removes the proportionate maturity claims associated with the exchanged old notes. A later model must still choose a consistent debt-versus-conversion treatment for every convertible series.

This new evidence reduces near-term liquidity risk but increases known dilution and the refinancing burden. It does not fund the entire growth ambition.

## Economic anchors

### Contracted demand

At June 30, remaining performance obligations were $37.491 billion. Derived from the filing’s recognition percentages:

- First 24 months: **$13.497 billion**
- Months 25–48: **$14.996 billion**
- Thereafter: **$8.998 billion**

Microsoft committed up to $17.393 billion across nine five-year tranches, subject to delivery and availability. The first two tranches had been delivered by February 2026, and management stated in August that every tranche then due had been delivered. Microsoft may receive credits or terminate individual tranches for specified delays or repeated availability failures. [W1–W5]

Meta’s 2026 orders consist of:

- $12 billion of five-year dedicated capacity beginning in early 2027.
- Up to $15 billion for capacity Nebius intends to sell to other cloud customers, with Meta obligated to purchase qualifying unsold capacity for the remainder of the relevant five-year period.

The headline $27 billion is therefore not equivalent to $27 billion of premium third-party cloud demand. The backstop reduces utilization risk but could leave Nebius earning lower-value infrastructure revenue if third-party demand is weak. [W6]

### Capacity and capital

Management expects 800 MW–1 GW of connected power at year-end 2026, but stated that commissioning, networking, cluster deployment, platform installation, and customer onboarding mean that much of this power will not be revenue-active until H1 2027. [W4, Q&A lines 356–365]

Management’s September conference explanation estimated that deploying 5 GW could require approximately **$250 billion**, or about **$50 million per MW**. The Q2 deals were reported at $20–$25 million of annual contract value per MW, while selected short contracts were being negotiated at $40–$50 million per MW. Mechanical—not forecast—revenue capacity would therefore be:

| Capacity | At $20m ACV/MW | At $25m ACV/MW |
|---|---:|---:|
| 1 GW | $20bn | $25bn |
| 5 GW | $100bn | $125bn |

Only a portion of the planned power is likely to be simultaneously connected, equipped, active, accepted by customers, and priced at the Q2 deal rate. The mechanical values are upper capacity anchors, not forecasts.

Evidence of physical progress includes completion of the main Vineland building, delivered Microsoft tranches, a 75 MW operating Finnish site, a 310 MW Lappeenranta project, 65 MW of planned UK capacity, and construction commencement on the 1.2 GW Missouri campus. Contrary evidence includes the power-source change at Vineland, the months-long gap between connected and revenue-active capacity, permitting and community opposition, and the unprecedented pace required to deploy more than 1 GW annually. [W4, W12]

### Pricing and demand

Positive evidence:

- Four new AI-cloud contracts averaged more than $1 billion each and reportedly carried $20–$25 million ACV/MW.
- Prepayments covered 50%–60% of associated capex.
- A Blackwell capacity auction cleared 15% above the previous highest Nebius price.
- Management said it could have sold its planned 2027 capacity at the then-current mid-term terms.
- CoreWeave’s November results showed continued industry demand: $3.661 billion quarterly revenue, 62% adjusted EBITDA margin, $132.5 billion backlog, and a higher 2026 capex plan. [W3–W4, W15]

Contrary evidence:

- The reported short-duration prices apply to three-to-six-month, time-sensitive capacity and should not be treated as durable five-year pricing.
- Hyperscalers are adding enormous internal capacity and custom accelerators. Microsoft added roughly 1 GW in one quarter and reported material GPU-cost efficiency gains.
- Microsoft explicitly discussed the possibility of overcapacity and said it can slow purchases of short-lived CPUs and GPUs.
- Meta is considering direct compute sales and uses external partnerships partly to preserve flexibility over 2028-and-later needs.
- Meta and Microsoft have far broader first-party applications and customer portfolios with which to absorb excess capacity than Nebius does. [W13–W14]

Demand is therefore well evidenced through 2027 and under contract into the early 2030s, but long-term pricing and renewal economics are not.

### Funding

Supportive evidence:

- More than $9 billion of 2026 prepayments was expected.
- The $775 million asset-backed facility, together with customer cash flow, covers more than 100% of the underlying facility’s GPU capex.
- August added $5.75 billion of long-dated convertible funding.
- October added access to $3.5 billion of secured capital.
- Microsoft and Meta commitments support project-level borrowing.
- NVIDIA invested $2 billion and agreed to engineering collaboration supporting a 5 GW ambition. [W7–W10]

Contrary evidence:

- Management’s 5 GW build implies roughly $250 billion of cumulative financing—far beyond the capital already secured.
- The Citi facility matures after 364 days and therefore requires rapid refinancing or repayment.
- Contract-backed financing becomes available only after collateral and contracted assets satisfy lender requirements.
- Merchant and short-duration capacity is less suitable collateral than investment-grade take-or-pay contracts.
- Equity and equity-linked issuance have already been material.
- CoreWeave demonstrates that strong demand and backlog can coexist with heavy financing costs: Q3 operating income was $207 million but net interest expense was $846 million. [W9, W15]

The funding evidence supports continuing expansion, but not the full 5 GW plan without substantial additional debt, partner capital, customer cash, or dilution.

### Platform evidence

Evidence supporting a higher-quality platform mechanism includes:

- The asset-light model places facility financing, construction, and operation with infrastructure partners while Nebius supplies its cloud platform and demand.
- Palantir named Nebius its preferred sovereign AI infrastructure partner and plans to expose Nebius compute and inference inside Palantir’s enterprise perimeter.
- Tavily’s reported developer community grew from one million to more than 2.5 million between February and Q2.
- Token Factory production inference workloads reportedly more than tripled in Q2.
- Inferize, Eigen, and ClarifAI target model deployment, orchestration, utilization, and inference efficiency.
- European customers publicly described throughput and cost improvements using Token Factory. [W4, W11, W16]

Contrary evidence:

- Management called the asset-light model “very early.”
- Palantir disclosed no minimum revenue, committed capacity, or guaranteed customer volume.
- Software and inference revenue, retention, gross margin, and attach rates remain undisclosed.
- Acquisitions have created substantial goodwill and integration obligations.
- Open models and NVIDIA software are also accessible to competitors.
- No structural software moat was established in research.

The evidence supports a platform outcome as plausible but not the leading outcome.

### Non-core businesses

Avride’s fleet exceeded 200 vehicles, completed more than one million autonomous miles in 2026 and more than 60,000 commercial Uber rides, while robot deliveries exceeded 600,000 since inception. Uber confirms that Avride is live in Dallas. However, the initial robotaxi service retained an onboard specialist, Uber has many autonomous-driving partners, and Avride lost $74.2 million of adjusted EBITDA in H1. [W17]

Avride is retained as optional upside or a funding burden inside the outcomes rather than as a separate company-wide outcome. TripleTen is treated similarly because its scale is too small and its unit economics are not disclosed.

## Candidate-outcome investigation

| Candidate mechanism | Supporting evidence | Contrary evidence | Decision |
|---|---|---|---|
| Full-stack platform becomes a differentiated software, inference and asset-light cloud | Four diversified AI-native contracts; Token Factory usage; Tavily developer growth; Palantir preferred integration; asset-light partner interest; inference acquisitions | No separately disclosed software economics; asset-light model explicitly early; no demonstrated structural moat | **Retain as O1 Platform Breakout** |
| Microsoft/Meta and similar contracts create a large but capital-intensive infrastructure utility | $37.5bn RPO; $40bn management backlog; delivered Microsoft tranches; Meta backstop; secured financing | Customer concentration, high capex, refresh burden, contract expiry and termination rights | **Retain as O2 Contracted Scale** |
| Demand remains strong but construction, power, permitting, chip deployment or acceptance cannot keep pace | Connected-to-active lag; Vineland power pivot; $7.8bn assets not in use; more than 1 GW annual deployment target; local opposition | All required Microsoft tranches delivered to August; building complete; multiple approvals and construction starts | **Retain as O3 Buildout Shortfall** |
| Capacity is delivered but AI efficiency, custom silicon, hyperscaler supply and merchant competition reduce price and utilization | Microsoft/Meta direct capacity plans; custom accelerators; hyperscaler compute sales; large software efficiency gains; flexible short-lived capex | Current supply constraints; premium auctions; long-term contracts; Meta utilization backstop | **Retain as O4 Demand Reset** |
| Financing fails and debt or lease claims force restructuring, default or liquidation | Approximately $13.8bn known original-principal debt after post-June transactions; 364-day Citi maturity; approximately $250bn stated 5 GW financing need; peer interest burden | Large cash balance, prepayments, new converts, asset-backed funding, investment-grade counterparties and undrawn facility access | **Retain separately as O5 Capital Restructuring** |
| Avride commercial breakthrough | Commercial Uber rides, expanding fleet and delivery operations | Material losses, human safety operators, many Uber partners, undisclosed unit economics | **Not standalone; condition inside O1 and funding burden elsewhere** |
| TripleTen turnaround | Updated AI curriculum and employment outcomes | H1 loss, no customer acquisition or cohort profitability data | **Not standalone; modest condition inside all outcomes** |
| Regulatory, cyber or geopolitical shock | Export controls, AI regulation, site approvals and infrastructure security are material | No presently identified company-specific action large enough to define a complete path | **Cross-cutting condition, not an outcome** |
| NVIDIA “circular financing” as its own failure mechanism | NVIDIA invested $2bn while Nebius buys NVIDIA systems | Securities filing contains no purchase mandate or revenue guarantee; investment is equity funding, not customer revenue | **Rejected as standalone; supplier concentration and capital dependence condition O1–O5** |

## Outcome boundary rules

To prevent overlapping tails, later stages should classify the realized path in this order:

1. **O5** applies if default, a coercive debt exchange, court or out-of-court restructuring, going-concern failure, or liquidation occurs before the business reaches stable self-funding.
2. If O5 does not occur, **O3** applies when the principal cause of impairment is inability to connect, equip, commission, or obtain customer acceptance for capacity.
3. If capacity is available but demand, utilization, pricing, or renewals structurally fail, **O4** applies.
4. If delivery succeeds and software, inference, distribution, or asset-light revenue becomes a material independent profit engine, **O1** applies.
5. Timely execution that remains predominantly capital-intensive contracted infrastructure is **O2**.

A cyber incident, regulation, macro shock, customer default, or export-control change is assigned to whichever operating mechanism it ultimately causes rather than becoming a sixth outcome.

## Owner-cash sizing

The current TTM reported bridge before net borrowing and before normalization was:

`$42.4m net income + $765.3m D&A − $11,141.8m capex − (−$4,841.6m working-capital investment) = −$5,492.5m`

The working-capital source is principally customer prepayments and is accompanied by future service obligations.

For outcome sizing, stabilized owner-cash margin is:

`normalized net income attributable to common + D&A − capex − working-capital investment + net borrowing`

Normalized net income remains after interest, minority claims, and SBC; SBC is not added back. The following are judgmental stabilized points for the model stage, after the initial financing cycle and with net borrowing at zero:

| Outcome | Normalized net-income margin | D&A / revenue | Capex / revenue | WC investment / revenue | Net borrowing / revenue | Stabilized owner-cash margin |
|---|---:|---:|---:|---:|---:|---:|
| O1 Platform Breakout | 24% J | 17% J | 25% J | 1% J | 0% J | **15% D** |
| O2 Contracted Scale | 15% J | 22% J | 31% J | 1% J | 0% J | **5% D** |
| O3 Buildout Shortfall | 5% J | 25% J | 30% J | 0% J | 0% J | **0% D** |
| O4 Demand Reset | 1% J | 25% J | 24% J | 0% J | 0% J | **2% D** |
| O5 Capital Restructuring | Not meaningful |  |  |  |  | **Negative before restructuring; no stabilized common-owner margin** |

O4’s small stabilized cash margin reflects halted growth capex and harvesting of already-built contracted assets; it is preceded by negative cash flow, impairment, and debt-service pressure. It is not a healthy terminal franchise.

Positive net borrowing during construction may make reported owner cash temporarily less negative, but it does not improve operating economics and must be reversed through repayment, conversion, or dilution.

## Economic size by outcome

These ranges size mechanisms rather than construct DCF schedules.

| Outcome | FY 2026 anchor | 2030 revenue scale | Year-10 revenue scale | Financing path |
|---|---|---:|---:|---|
| O1 Platform Breakout | $3.0–$3.4bn guidance achieved | $35–$50bn J | $50–$70bn J | Prepayments, project debt and partner-funded sites carry most build; additional equity-linked funding remains but declines relative to revenue |
| O2 Contracted Scale | $3.0–$3.4bn achieved | $20–$30bn J | $25–$35bn J | Continued project debt and converts; Citi refinanced into longer-term facilities; meaningful dilution but no restructuring |
| O3 Buildout Shortfall | Approximately $2.6–$3.1bn J | $8–$15bn J | $12–$18bn J | Asset-backed funding delayed until delivery; additional equity or convertibles bridge construction; no formal default |
| O4 Demand Reset | 2026 can still meet guidance because the reset occurs after current shortage | $10–$16bn J | $8–$14bn J | New build sharply curtailed; contract and Meta-backstop cash used to service debt; little or no new growth borrowing |
| O5 Capital Restructuring | Revenue may initially grow | Not a meaningful standalone operating forecast | Not applicable to existing common claims | Liquidity or refinancing failure leads to debt exchange, reorganization or liquidation before stable owner cash |

O1 remains well below the mechanical $100–$125 billion ACV implied by fully active 5 GW at Q2 pricing. O2 assumes much of the $37.5 billion RPO is delivered but the business does not sustain today’s shortage pricing or develop material software economics.

## Probability judgments

### O1 Platform Breakout — 25%

Support comes from competitive AI-native wins, higher-value short-term capacity, growing inference usage, the Palantir distribution arrangement, and the possibility of placing Nebius software on partner-funded infrastructure. These mechanisms could raise revenue per unit of owned capital and reduce hyperscaler concentration.

The probability is capped because the software contribution is not separately quantified, the asset-light model is early, acquisitions are unproven, and no durable network, IP, data, or switching-cost moat beyond the existing contracts has been demonstrated.

Conditional branch: if asset-light/software revenue becomes material while customer concentration falls and realized capex per dollar of revenue declines, O1 becomes observable. Merely growing capacity or adjusted EBITDA does not qualify.

### O2 Contracted Scale — 40%

This is the leading outcome because the strongest evidence is contractual rather than aspirational: delivered Microsoft tranches, $37.5 billion RPO, Meta orders and backstop, customer prepayments, asset-backed financing, and completed convertible raises.

The contrary evidence is capital intensity. A business can execute its contracts and still produce only modest owner cash after depreciation, refresh capex, interest, and dilution. O2 therefore assumes successful delivery but not a software moat or permanently elevated shortage pricing.

### O3 Buildout Shortfall — 17%

The company must turn contracted power into accepted revenue capacity at a pace it has never previously demonstrated. Management itself identified multiple sequential steps between connection and revenue. Vineland required a power-source redesign, future projects depend on permitting and interconnections, and billions of dollars of assets were not yet in use.

The probability is held below O2 because all required Microsoft tranches had been delivered through August, the main Vineland structure was complete, and the company has secured multiple sites and financing sources.

O3 explicitly excludes restructuring: the company remains funded but incurs delays, credits, partial tranche losses, idle assets, and greater dilution.

### O4 Demand Reset — 13%

This is a later-cycle mechanism. Microsoft, Meta, Alphabet, SpaceX and other providers are expanding supply; hyperscalers have custom silicon and first-party workloads; model and software efficiency can reduce compute per task. Microsoft reported reductions of 84%–89% in GPU cost for selected workloads and described CPUs and GPUs as short-lived assets whose purchases could be slowed if demand changes. Meta is considering direct compute sales and retains flexibility over post-2028 needs.

Against this, demand currently exceeds supply, the largest Nebius contracts cover five years, Microsoft states that much of its GPU capacity is contracted for the hardware’s useful life, and Meta’s backstop protects specified utilization.

O4 therefore receives less probability than the execution shortfall but remains material because today’s $40–$50 million/MW short pricing is explicitly tied to scarce, time-sensitive capacity.

### O5 Capital Restructuring — 5%

The growth program could require financing on a scale far beyond today’s balance sheet. The Citi facility is short-dated, converts create maturity and dilution obligations, and CoreWeave demonstrates that demand and backlog do not prevent interest expense from overwhelming operating income.

The tail is limited to 5% because Nebius entered the period with substantial cash, raised $5.75 billion in August, has more than $9 billion of expected customer prepayments, secured investment-grade contract financing at SOFR + 2.50%, and added the Citi facility. Most convertibles mature from 2030 onward, giving the company time to commission assets or slow expansion.

No restructuring probability is embedded inside O3 or O4.

## Reproducibility

All calculations are in [02-weigh-outcomes.ps1](C:/Users/Dylan/projects/company-reports/NBIS/NBIS-20261111T225602Z-5a42/workings/02-weigh-outcomes.ps1). It uses decimal arithmetic and checks the probability sum without rescaling. Final SHA-256: `169B61D6D1A980DB50690828584BDC5BD1432F8017A22DCA17C283B032546307`.

## Source register

All sources were retrieved November 11, 2026, by 17:22 CST.

- **W1 — SEC / Nebius**, [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm?output=1); locators: risk factors pp. 8–35, Item 4 pp. 37–47, Item 5 pp. 48–55, Note 4 Microsoft contract, Notes 12–17; retrieved 17:22 CST.
- **W2 — SEC / Nebius**, [H1 2026 unaudited financial statements](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094844/nbis-20260812xex99d2.htm); locators: pp. F-3–F-8, Notes 1, 2, 4, 7 and 12–16; retrieved 17:22 CST.
- **W3 — SEC / Nebius**, [Q2 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1513845/000110465926094568/tm2622968d1_ex99-2.htm?output=1); locators: pp. 2, 5, 7 and 11—guidance, ACV/MW, payback, capex funding, capacity and non-core KPIs; retrieved 17:22 CST.
- **W4 — Nebius call; StockAnalysis/Quartr transcript**, [Q2 2026 earnings call](https://stockanalysis.com/stocks/nbis/transcripts/655490-q2-2026/); locators: lines 124–148, 175–200, 236–271, 338–392 and 408–426; used to identify analyst questions and management statements, with material facts checked against W1–W3 and company announcements; retrieved 17:22 CST.
- **W5 — SEC / Nebius**, [Microsoft GPU-services agreement exhibit](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231xex4d4.htm) and [2025 offering disclosure](https://www.sec.gov/Archives/edgar/data/1513845/000110465925110025/tm2530771-1_424b5.htm); locators: service description, delivery/termination terms, financing condition and “Commercial Agreement with Microsoft”; retrieved 17:22 CST.
- **W6 — SEC / Nebius**, [March 2026 Meta 6-K](https://www.sec.gov/Archives/edgar/data/1513845/000110465926027886/tm268879d1_6k.htm); locators: lines 63–70—$12bn dedicated orders, $15bn unsold-capacity order, five-year terms, service levels and delay discounts; retrieved 17:22 CST.
- **W7 — SEC / Nebius**, [July 2026 secured facility announcement](https://www.sec.gov/Archives/edgar/data/1513845/000110465926084452/tm2620683d1_ex99-1.htm); locator: opening bullets and financing paragraphs—$775m, SOFR + 2.50%, October 2030 maturity and capex coverage; retrieved 17:22 CST.
- **W8 — Nebius and SEC**, [August 2026 convertible-note closing](https://nebius.com/newsroom/nebius-group-announces-closing-of-private-offering-of-convertible-senior-notes-with-aggregate-gross-proceeds-of-approximately-5-75-billion) and [pricing filing](https://www.sec.gov/Archives/edgar/data/1513845/000110465926098924/tm2623617d1_ex99-1.htm); locators: closing lines 16–25 and pricing sections for conversion rates, accretion, maturity and proceeds; retrieved 17:22 CST.
- **W9 — Nebius**, [October 2026 Citi facility announcement](https://nebius.com/newsroom/nebius-secures-3-5-billion-financing-facility-with-citi); locators: lines 23–35—amount, use, 364-day maturity and SOFR spread; retrieved 17:22 CST.
- **W10 — SEC / NVIDIA and Nebius**, [NVIDIA partnership and investment announcement](https://www.sec.gov/Archives/edgar/data/1513845/000110465926026163/tm268532d1_ex99-1.htm); locators: “NVIDIA and Nebius Partner to Scale Full-Stack AI Cloud,” partnership workstreams and 5 GW statement; retrieved 17:22 CST.
- **W11 — SEC / Palantir and Nebius**, [September 2026 partnership announcement](https://www.sec.gov/Archives/edgar/data/1513845/000110465926105749/tm2624958d1_ex99-1.htm); locators: lines 9–28—preferred partner, integration and modular deployment; retrieved 17:22 CST.
- **W12 — Nebius and government project sources**, [UK capacity announcement](https://nebius.com/newsroom/nebius-expands-in-uk-with-more-nvidia-powered-infrastructure-more-customers-and-more-cloud-capabilities-for-agentic-and-enterprise-ai), [Lappeenranta project](https://nebius.com/newsroom/nebius-to-construct-310-mw-ai-factory-in-finland), [Missouri groundbreaking](https://nebius.com/newsroom/nebius-breaks-ground-on-gigawatt-scale-ai-factory-in-independence-missouri), and [Lappeenranta municipal project page](https://www.lappeenranta.fi/en/decision-making-and-administration/pajarila-data-center); locators: opening capacity, construction and timing paragraphs; retrieved 17:22 CST.
- **W13 — Microsoft**, [FY 2026 Q4 earnings call](https://www.microsoft.com/en-us/investor/events/fy-2026/earnings-fy-2026-q4); locators: AI efficiency discussion and Q&A lines 368–385 on overcapacity, short-lived assets, custom silicon and flexible deployment; retrieved 17:22 CST.
- **W14 — Meta**, [Q2 2026 earnings-call transcript](https://s21.q4cdn.com/399680738/files/doc_financials/2026/q2/META-Q2-2026-Earnings-Call-Transcript.pdf) and [follow-up call](https://s21.q4cdn.com/399680738/files/doc_financials/2026/q2/META-Q2-2026-Follow-Up-Call-Transcript.pdf); locators: main transcript pp. 10–11 and follow-up pp. 1–3—compute sales, capacity planning, partnerships and post-2028 flexibility; retrieved 17:22 CST.
- **W15 — SEC / CoreWeave**, [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm); locators: lines 14–32 and 91–102—revenue, operating income, interest, adjusted EBITDA, active power and capex; retrieved 17:22 CST.
- **W16 — Nebius**, [Inferize acquisition announcement](https://nebius.com/newsroom/nebius-acquires-inferize-to-strengthen-nebius-token-factorys-production-inference-stack) and [European live-pricing/customer announcement](https://nebius.com/newsroom/nebius-brings-compute-pricing-into-the-open-as-europe-s-ai-builders-scale-on-its-cloud); locators: Inferize lines 16–38 and pricing/customer examples lines 16–68; retrieved 17:22 CST.
- **W17 — Uber and Nebius**, [Uber–Avride partnership](https://investor.uber.com/news-events/news/press-release-details/2024/Uber-and-Avride-Announce-Autonomous-Delivery-and-Mobility-Partnership/default.aspx), [Dallas launch](https://www.uber.com/us/en/newsroom/avride-on-uber/), and W3 p. 7; locators: launch terms, onboard specialist, fleet/rides/miles/deliveries; retrieved 17:22 CST.
- **W18 — Nebius**, [Investor events calendar](https://nebius.com/investor-events); locator: upcoming Q3 2026 results webcast, November 12, 2026; retrieved 17:22 CST.
- **O1 — Kiplinger contributor commentary**, [“Are We in an AI Earnings Bubble? 3 Warning Signs to Watch”](https://www.kiplinger.com/investing/ai-bubble-how-valuations-may-be-distorted); locator: Nebius/NVIDIA circular-financing discussion; outside topic only, rejected where primary documents did not support it; retrieved 17:22 CST.
- **O2 — KCTV5**, [“Independence council restricts future data centers after Nebius backlash”](https://www.kctv5.com/2026/10/06/independence-council-restricts-future-data-centers-after-nebius-backlash/); locator: opening and council-action paragraphs; used as a permitting lead, checked against company and municipal project evidence; retrieved 17:22 CST.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| **O1** | **Platform Breakout** | Microsoft and Meta tranches are delivered; 800 MW–1 GW connected in 2026 becomes active in H1 2027; Nebius continues deploying approximately 1 GW annually. AI-native contracts, short-duration capacity, inference, Palantir distribution and partner-funded sites materially diversify revenue. Revenue reaches $35–$50bn around 2030 and $50–$70bn by year 10. Stabilized owner-cash margin **15%**: 24% normalized NI + 17% D&A − 25% capex − 1% WC + 0% net borrowing. | **25%** | Supported by competitive billion-dollar wins, $20–$25m ACV/MW, prepayments, asset-light architecture, Palantir and inference adoption. Limited by undisclosed software economics, early asset-light execution, acquisition integration and absence of a demonstrated structural moat. | 2027–2029 disclosure of active MW, realized revenue/MW, software and asset-light revenue/gross margin, customer concentration, capex per revenue dollar, inference retention and partner-funded deployments |
| **O2** | **Contracted Scale** | Nebius delivers most existing RPO and renews enough capacity to remain a major specialist provider, but Microsoft, Meta and other large infrastructure contracts dominate. Software remains primarily an attach product. Revenue reaches $20–$30bn around 2030 and $25–$35bn by year 10. Continued debt and equity-linked funding is required; Citi is refinanced. Stabilized owner-cash margin **5%**: 15% NI + 22% D&A − 31% capex − 1% WC. | **40%** | Strongest direct evidence: delivered tranches, $37.5bn RPO, Meta backstop, customer prepayments, project financing and new converts. Capital intensity, refresh capex, interest, customer concentration and contract expiry prevent platform-like economics. | Microsoft and Meta tranche acceptance through 2027–2028; 2027 capex/funding; asset-level cash returns; 2030–2032 renewal pricing; interest and dilution per deployed MW |
| **O3** | **Buildout Shortfall** | Demand remains available, but power, construction, GPUs, commissioning, permitting or acceptance delays prevent planned deployment. Service credits and partial tranche losses occur; assets remain idle longer; external equity or converts bridge the delay without formal default. Revenue is $8–$15bn around 2030 and $12–$18bn by year 10. Owner cash is materially negative during construction and stabilizes near **0%**: 5% NI + 25% D&A − 30% capex. | **17%** | Supported by the connected-to-active lag, Vineland redesign, assets not yet in use, site opposition and unprecedented >1 GW annual target. Reduced by completed structures, delivered tranches, approvals and multiple funding sources. | Q3 2026 through H1 2028 connected versus active MW; acceptance dates; SLA credits; contract terminations; site permits; capex/MW; assets-not-in-use balance and impairment |
| **O4** | **Demand Reset** | Capacity is largely built, but custom silicon, model efficiency, hyperscaler supply and merchant competition reduce pricing and utilization. Current contracts provide a bridge; Meta’s backstop absorbs some otherwise unsold capacity, but premium short contracts and renewals weaken. Growth capex is curtailed; revenue reaches $10–$16bn around 2030 and declines or stabilizes at $8–$14bn by year 10. After impairment years, owner cash stabilizes around **2%**: 1% NI + 25% D&A − 24% capex. | **13%** | Hyperscalers are adding capacity, selling compute and improving workload efficiency; current shortage pricing is unusually high. Offsetting evidence is current supply constraint, five-year contracts, contracted-useful-life matching and Meta’s backstop. | 2028–2032 auction and renewal prices; utilization by GPU generation; Meta backstop usage; impairments; fleet resale values; custom-accelerator share and revenue/MW |
| **O5** | **Capital Restructuring** | Prepayments, project debt and new equity fail to cover construction, debt service and refinancing. A covenant breach, maturity problem, coercive exchange, court or out-of-court restructuring, or liquidation occurs before stable self-funding. Operating revenue may initially grow, but owner cash to current common remains negative and no stabilized common-owner margin is assigned. | **5%** | Approximately $13.8bn known original-principal debt after post-June transactions, a 364-day Citi facility and an approximately $250bn 5 GW capital ambition create a genuine tail. The probability is limited by cash, prepayments, long-dated converts, secured financing and investment-grade customer commitments. | Citi repayment/refinancing by October 2027; project-finance availability; covenant and collateral disclosures; 2030 convert refinancing; going-concern language, distressed exchange or formal restructuring |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Vineland timing and public hearing | Analyst/call Q&A | Management said the building was complete, fit-out was progressing, all due tranches had been delivered, and the Bloom power change was not expected to affect schedule; Microsoft retains delay and SLA remedies. [W4–W5] | **Drives O2 versus O3.** Timely acceptance supports O2; slippage, credits or termination support O3. |
| 800 MW–1 GW year-end capacity | Analyst/call Q&A and management | Management reaffirmed connected power but explained it may not become active until H1 2027. [W4] | **Conditions O1–O3.** Connected MW is not treated as revenue-generating MW. |
| 2027 pricing and capacity allocation | Analysts at Citi, BNP and Morgan Stanley | Four mid-term deals at $20–$25m ACV/MW; selected three-to-six-month capacity at $40–$50m/MW; auction 15% above prior high. [W3–W4] | **Drives O1/O2; conditions O4.** Premium short pricing is not extrapolated as a permanent long-contract rate. |
| Customer prepayments and $40bn backlog | Wolfe Research financing question and management | More than $9bn expected prepayments; $37.5bn filed RPO; $775m facility backed by deployed assets and contract cash. [W2–W4, W7] | **Drives O1/O2 and reduces O5.** Prepayments are financing with service obligations, not permanent owner cash. |
| August convertible financing and debt-for-equity exchange | Company announcement | $5.75bn new notes and approximately 15.8m exchange shares; proceeds fund data centers, GPUs and cloud development. [W8] | **Conditions all IDs.** Reduces near-term O5 probability but increases debt, accretion and known dilution. |
| Citi secured facility | Company announcement | Up to $3.5bn, 364-day maturity, SOFR + 2.75% initially and up to +3.50%. [W9] | **Conditions O1–O3 and O5.** Improves near-term liquidity but creates a rapid refinancing test. |
| Meta headline $27bn contract | Company announcement and filing | $12bn is dedicated capacity; up to $15bn is a purchase obligation only for specified capacity Nebius does not sell elsewhere. [W6] | **Drives O2 and conditions O1/O4.** Backstop reduces utilization risk but does not prove premium third-party platform demand. |
| Hyperscaler customers becoming competitors | Analyst at September conference | Meta discusses direct compute sales; Microsoft and Alphabet are adding capacity and custom silicon. [W13–W14] | **Drives O4; conditions O1/O2.** Not rejected merely because management views excess hyperscaler capacity as supply it can resell. |
| Asset-light infrastructure partnerships | Management and analyst Q&A | Partners fund, build and operate sites; Nebius supplies platform and demand; management called the model early. [W4] | **Drives O1 if it becomes material.** Otherwise it is only a condition within O2 and is not assumed to lower capital intensity. |
| Palantir preferred sovereign-AI integration | Company/partner announcement | Nebius endpoints are to be integrated inside Palantir’s enterprise perimeter; no minimum revenue or volume disclosed. [W11] | **Conditions O1.** Distribution evidence is real, but committed economics are absent. |
| Inference acquisitions and Token Factory | Management and company announcements | Tavily, ClarifAI, Eigen and Inferize expand search, orchestration and inference; usage and developer counts increased, but segment economics are undisclosed. [W3–W4, W16] | **Drives O1 only when standalone revenue, margin and retention become observable.** Otherwise acquisition cost remains in O2–O5. |
| NVIDIA partnership and alleged circular financing | Company announcement; outside commentary | NVIDIA bought a $2bn prefunded warrant and provides engineering support; the securities agreement does not require Nebius to recycle proceeds into NVIDIA purchases and creates no customer revenue. [W10; O1] | **Literal circular-revenue thesis rejected.** Supplier dependence and funding concentration condition every outcome; NVIDIA support conditions O1/O2. |
| Five-year server life and GPU depreciation | Analysts/outside commentary and management accounting change | Nebius extended server life from four to five years; Microsoft calls GPUs/CPUs short-lived assets and matches much capacity to contract life. [W2, W13] | **Conditions owner-cash margins in O1–O4.** Accounting life is not a separate outcome; impairments or refresh capex help resolve O3/O4. |
| Data-center opposition and permitting | News and company announcements | Missouri construction received approvals and began, while later local opposition led to restrictions on future centers. [W12; O2] | **Conditions O3.** It is site-specific, not evidence of a company-wide failure or a standalone macro outcome. |
| Avride commercialization | Management and Uber | More than 60,000 Uber rides and a larger fleet, but onboard specialists remained and Uber has many AV partners. [W3, W17] | **Not a standalone outcome.** Optional upside in O1; continued cash drain in O2–O5 until profitable unit economics appear. |
| AI infrastructure “bubble” and depreciation concerns | News, analysts and practitioner commentary | Primary evidence confirms enormous capex, efficiency gains, short-lived hardware and peer interest burdens, but also continuing supply constraints and contract growth. [W13–W15] | **Drives O4 or O5 only through observable pricing, utilization or funding deterioration.** Generic bubble narratives and market-price moves are rejected as probability inputs. |