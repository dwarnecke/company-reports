# Anthropic, PBC — Weigh

**Security:** proposed Nasdaq Global Select Market Class A common stock, ticker **ANT**. The registration statement remained preliminary at the valuation date; ANT was not yet publicly traded.

**Valuation date:** **November 15, 2026**, from `Get-Date`.

**Evidence convention:** “Fact” means reported by a primary source; “derived” means reproduced from reported inputs; “judgment” identifies an outcome assumption or probability. All linked sources were retrieved November 15, 2026, between 01:30 and 02:09 CST. No market price, IPO valuation, analyst estimate, consensus, price target, or reverse DCF entered the outcome choices.

No material research-stage finding was overturned. One bridge refinement matters: net finance-lease borrowing is **$1.671 billion**, calculated as $1.759 billion of financed assets less $88 million of principal repayments. The $1.674 billion ending lease liability is a balance-sheet amount and is not the matching flow measure.

## Conclusion

The evidence supports four complete, mutually exclusive mechanisms:

- **O1 Agent Standard:** Claude becomes a deeply embedded enterprise agent and application platform, allowing capacity to be fully used at premium economics.
- **O2 Multi-Model Utility:** Claude remains a large provider, but customers routinely use several models and price-performance competition limits returns.
- **O3 Capacity Overhang:** demand remains real but arrives too slowly to absorb contracted compute; Anthropic survives through capital, cancellations, concessions and dilution without default.
- **O4 Funding Restructuring:** the demand-capacity mismatch combines with unavailable financing and causes a default, restructuring or liquidation event affecting pre-event common equity.

The highest probability is **O2 at 45%**. Anthropic has unusually strong current adoption, but the primary evidence does not yet establish durable lock-in, a persistent price premium, or a cost advantage competitors cannot copy. O1 receives 30%, O3 20%, and the separate restructuring tail 5%. The probabilities are subjective judgments and total exactly **1.00**.

## Starting economics

### Normalized owner cash

The TTM starting bridge through September 30, 2026 is:

| Line | USD millions | Classification |
|---|---:|---|
| GAAP net loss attributable to Anthropic/common | (120,897) | Fact |
| Add back noncash convertible-note, derivative and SAFE fair-value expense | 108,525 | Derived: FY2025 + 9M2026 − 9M2025 |
| Add back partner-financing fair-value expense | 10,277 | Fact/derived TTM |
| **Normalized net income** | **(2,095)** | Derived |
| D&A | 266 | Derived TTM |
| Cash PP&E purchases | (945) | Derived TTM |
| Finance-lease assets acquired | (1,759) | Fact |
| Increase in PP&E acquired but unpaid | (353) | Derived TTM |
| Working-capital investment | **+1,333** | Derived; a cash release, because investment was $(1,333) |
| Leased-asset/equipment prepayments | (1,958) | Derived TTM, other reinvestment |
| Finance-lease net borrowing | 1,671 | Derived: $1,759 − $88 principal repayment |
| **Normalized owner cash flow** | **(3,840)** | Derived |
| TTM revenue | 35,282 | Derived |
| **Normalized owner-cash margin** | **(10.8837)%** | Derived |

This follows the required bridge and retains SBC and the recurring donation-matching charge as expenses. It includes interest income already present in net income; the model stage must remove interest attributable to excess assets if those assets are valued separately. Source: Anthropic, PBC, [Form S-1/A No. 2](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm), filed November 10, 2026, Consolidated Statements of Operations and Cash Flows, pp. F-7–F-14; Notes 4, 7, 9 and 13.

### Growth and short-term economics

Quarterly revenue rose from $2.040 billion in Q4 2025 to $4.731 billion, $11.555 billion and $16.956 billion in Q1–Q3 2026. The reproduced sequential growth rates are **131.91%, 144.24% and 46.74%**, respectively. October run-rate revenue of approximately $81 billion was 14.08% above September’s $71 billion, but Anthropic defines this measure using only 28 days of consumption and one month of subscriptions and explicitly says it is not a forecast. [S-1/A, MD&A—Quarterly Trends, pp. 165–168; Run-Rate Revenue risk discussion, pp. 70–71](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

Other relevant facts:

- Q2 adjusted operating margin was 19%; Q3 was 15%, while Q3 GAAP operating margin was (3%). Adjusted results exclude SBC and charitable charges and therefore are not owner cash.
- Q3 included $5.0 billion of high-cost short-term compute. Revenue per compute dollar declined from **2.08x in Q2 to 1.72x in Q3**.
- Remaining performance obligations were only $13.8 billion, with approximately 75% expected within twelve months. This offers some contractual visibility but does not substantiate the $81 billion run rate.
- Consumption accounted for 79% of 9M2026 revenue. Subscriptions are generally twelve months or less, although a growing number of enterprise customers enter non-cancelable annual or multi-year minimum-spend agreements.

Sources: [S-1/A, MD&A pp. 143–168 and Note 8, p. F-27](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm); Anthropic, [IPO roadshow presentation, slides 5–7](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072949/anthropicpbc-fwpipowebsi.htm).

## The capacity test

Anthropic reported:

- **$900.9 billion** of aggregate committed spend, substantially all compute and infrastructure.
- **$451.6 billion** expected before December 31, 2030.
- **$70.7 billion** due in the twelve months after September 30, 2026.
- **$186.2 billion** subject to identified termination rights or conditions before commencement.
- Another estimated **$150–175 billion** under arrangements without a fixed dollar commitment.

A directional, non-ratable average of the pre-2031 commitments is:

\[
\$451.6\text{bn} \div 4.25\text{ years} = \$106.259\text{bn annually}
\]

At the disclosed Q2 revenue/compute ratio, that amount corresponds to approximately **$221.018 billion** of annual revenue; at Q3’s ratio, approximately **$182.765 billion**. These are not break-even calculations: commitment spend includes leases and capital investment whose recognition differs from operating compute expense. They are scale checks showing how much demand the infrastructure decision presupposes.

The commitments are not homogeneous:

- Microsoft: at least $47.2 billion through June 2033, largely regardless of use.
- Google: at least $121.3 billion through July 2033, plus an estimated $125–150 billion of additional TPU capacity under arrangements without a fixed commitment.
- Amazon: at least $110 billion through April 2036, with a true-up if usage falls short.
- SpaceXAI: up to $120.5 billion through 2029, but agreements can be canceled on 90 days’ notice after initial periods ending in January and March 2027.
- Some Nscale and Anthropic Direct projects depend on third-party financing, facility delivery, permits and other conditions.
- Some dedicated power and data-center agreements have 20-year terms, annual escalators, take-or-pay provisions and uncapped fuel-cost pass-throughs.

Source: [S-1/A, MD&A—Liquidity and Capital Resources—Contractual Obligations, pp. 178–181; risk factors pp. 77–81](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

## Candidate investigation

### Enterprise-agent standardization

Evidence supporting O1 is unusually strong for such a young business:

- More than 11,900 customers produced at least $100,000 of TTM revenue, including more than 1,900 above $1 million and approximately 250 above $10 million.
- Approximate enterprise NRR was 900%.
- More than half of enterprise customers used both Anthropic’s platform and at least one first-party product, up from 30% in Q4 2025.
- The top 5% of Claude Enterprise users who used Claude Code spent approximately twenty times as much as enterprise users who did not use it.
- No customer exceeded 10% of 9M2026 revenue, and the top-five share declined to approximately 21% in Q3 even as each top-five customer reached record revenue.
- Claude has direct customer contracts even when billing runs through cloud marketplaces. It is available through AWS, GCP and Azure.

Sources: [S-1/A, Customers and Business Model, pp. 144–154 and Business section pp. 203–206](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm); [Anthropic IPO presentation, slides 5–6](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072949/anthropicpbc-fwpipowebsi.htm); Microsoft, [“Claude in Microsoft Foundry is now generally available”](https://azure.microsoft.com/en-us/blog/claude-in-microsoft-foundry-is-now-generally-available/), availability and partnership sections.

The contrary evidence prevents treating this as already durable:

- Model versions released in the six months before September 30 produced more than 80% of Q3 revenue. Current demand therefore depends on continuous frontier performance rather than a proven installed-base annuity.
- Most subscriptions are no longer than twelve months.
- Anthropic says the early-adoption expansion may be unsustainable and expects growth to decline.
- The research stage found no structural moat: Anthropic’s issued IP, task portfolio and orchestration know-how are outcome-dependent, not demonstrated barriers lasting beyond year ten.
- Falling customer cost is part of the growth mechanism. Fable 5.1 and Opus 5.5 reduced customer cost per task by approximately 25% and 40%, respectively, so increased task volume must outrun price compression.
- The 900% NRR figure comes from an exceptional early expansion period and is not evidence of mature gross retention.

Disposition: retained as **O1** only if workflow integration becomes economically sticky across several model generations. Otherwise the same adoption evidence leads to O2.

### Multi-model coexistence and price competition

Claude’s three-cloud presence expands distribution, but it also places Anthropic alongside rival and open models. Its main CSPs are simultaneously investors, suppliers, distributors, customers and competitors, with visibility into platform pricing and commercial terms. CSP marketplace sales were 44% of 9M2026 revenue. [S-1/A, risk factors pp. 60 and 77–78; Note 12, CSP marketplace transactions](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

Primary rival evidence is substantial:

- Alphabet reported Google Cloud Q3 revenue of $30.7 billion, 36.2% segment operating margin, 32 billion first-party model-API tokens per minute, more than 100 million knowledge-work seats, and nearly 90% Fortune 100 adoption of Gemini Enterprise. Google can integrate models with proprietary chips, data, security, agents and consumer distribution. These are broader Google Cloud economics, not directly comparable model margins. Alphabet, [Q3 2026 earnings call](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx), Sundar Pichai, Thomas Kurian and Anat Ashkenazi prepared remarks.
- OpenAI’s GPT-6 Astra is available through its API, Azure and AWS Bedrock. GPT-6 Sol and Luna cut API prices by 50% from their prior promotional prices. OpenAI, [“GPT-6 Astra: A new generation of intelligence”](https://openai.com/index/gpt-6-astra/), Availability and Pricing; [“Introducing GPT-6 Sol and Luna”](https://openai.com/index/introducing-gpt-6-sol-and-luna/), API Pricing.
- Alphabet’s and OpenAI’s evidence shows both expanding demand and credible substitution. It supports a large multi-provider market more directly than a winner-take-most market.

Disposition: retained as **O2**, and assigned the highest probability. Claude remains important, but price reductions and customer choice pass a material share of efficiency gains to users.

### Capacity overhang without default

O3 is supported by the mismatch between customer commitment duration and infrastructure duration:

- $13.8 billion of RPO is small beside $70.7 billion due within twelve months and $451.6 billion expected through 2030.
- The directional commitment burden would require roughly $183–221 billion of annual revenue merely to reproduce recent revenue/compute ratios.
- Q3 demonstrated that capacity can arrive in large steps: the $5 billion short-term compute addition moved GAAP operating results from $974 million of Q2 income to a $567 million Q3 loss despite 46.7% revenue growth.
- Fixed infrastructure can become technologically obsolete or poorly matched to demand, and some agreements have take-or-pay terms.

Survival is nevertheless more likely than immediate default because Anthropic reported $146.6 billion of liquidity—$95.6 billion cash, $36.3 billion short-term investments and $14.8 billion revolver availability—and $77 billion of conditional partner financing facilities. SpaceXAI capacity is cancelable after early 2027, and $186.2 billion of total arrangements has identified termination rights or conditions.

The facilities are not equivalent to cash. Amazon draws require capacity milestones; Google draws depend on compute conditions and revenue targets and can be deferred; Broadcom facilities depend on lease performance and include default acceleration. The proposed IPO and concurrent private placement had not closed at the valuation date.

Disposition: retained as **O3**, defined to exclude a default, restructuring or liquidation through 2036. It assumes capital is available, uneconomic capacity is canceled or renegotiated where possible, and common holders accept material dilution.

### Funding failure and restructuring

The adverse operating mechanism alone is O3. O4 begins only when the company cannot fund or renegotiate it.

Triggers include:

- Failure or material delay of the proposed offering or substitute financing.
- Third-party project financing failures that leave committed capacity delayed or more expensive.
- Revenue or utilization missing the milestones needed for partner facilities.
- Breach of the revolver’s $5 billion minimum-liquidity covenant, lease defaults, cross-defaults or an inability to satisfy minimum-spend true-ups.
- Contract acceleration, an out-of-court exchange, Chapter 11 or liquidation.

The probability remains small because near-term liquidity exceeds the next twelve months’ disclosed obligations and Anthropic raised $110.7 billion of financing cash in 9M2026. It is not zero because at least $714.7 billion of the $900.9 billion stack was not specifically identified as terminable or conditional, the company expects significant operating and investing cash use for the foreseeable future, and several funding arrangements are themselves conditional.

Disposition: retained as **O4** as required for the default/restructuring tail. The model stage should use a recovery framework rather than extending the pre-restructuring common-equity DCF.

### Topics not retained as separate outcomes

- **Scientific discovery and new verticals:** management is investing in science, cyber, life sciences and physical-device applications, but current segment revenue is not disclosed. This is an O1 demand source, not yet a complete separate mechanism.
- **Regulation, copyright and government procurement:** these can change demand, cost or available markets in every outcome. They are cross-cutting conditions, not standalone outcomes. Remaining copyright cases have no estimable loss range. Conflicting government-procurement rulings and prior temporary export restrictions establish real exposure but not a separately measurable business path. [S-1/A, Legal Proceedings and government-risk discussion, pp. 72–75 and 322–326](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).
- **Cyber or model-safety incident:** a major incident could accelerate O2, O3 or O4, but overlaps their demand and financing tails.
- **Governance/public-benefit spending:** this affects reinvestment, dilution and owner-cash margins in all operating outcomes. It is not a separate source of customer economics.
- **IPO valuation or aftermarket performance:** rejected. A financing failure is relevant to O4, but the offered valuation, market quote and desired return are excluded.

## Economic sizing for the model stage

These figures are **judgments, not management guidance**. Anthropic supplied no conventional multi-year revenue, margin or owner-cash target. Management instead warned that revenue growth would decline and that compute investment would consume significant cash for the foreseeable future.

The revenue anchors are consequences of each mechanism:

- O1’s 2030 revenue is 3.01 times the directional $106.259 billion annual commitment burden.
- O2’s 2.07 times approximately reproduces the disclosed Q2 revenue/compute ratio.
- O3’s 1.08 times implies substantial unused or uneconomic capacity.
- The implied revenue CAGRs are derived, not separate assumptions: O1 38.67% for 2027–30 and 12.54% for 2030–36; O2 30.06% and 8.55%; O3 12.86% and 3.33%.

Owner-cash margins use normalized attributable net income plus D&A, less total capex, working-capital investment and other reinvestment, plus net borrowing. SBC remains an expense. The stated margins are after routine asset-backed and finance-lease borrowing but before equity issuance; equity financing affects share count rather than owner cash.

Financing assumptions:

- **O1:** the proposed offering or equivalent capital closes; milestone facilities and leases fund the build-out; ordinary compensation and public-benefit dilution continue, but no rescue equity is needed.
- **O2:** the offering or equivalent financing closes, and additional lease/debt/equity capital is periodically required because owner cash turns positive slowly.
- **O3:** existing liquidity, cancellations, concessions, asset-backed borrowing and substantial new equity keep the company solvent. Default or restructuring would move the result to O4.
- **O4:** expected financing is unavailable or inadequate. No post-event going-concern anchors are assigned to the pre-restructuring common stock.

## Limitations that remain decisive

The filing does not disclose model-level or application-level gross profit, tokens served, inference cost per token or task, capacity utilization, mature cohort gross retention, CAC/payback, partner/customer revenue separated from independent demand, or quantified exposure for unresolved litigation. It also does not reconcile the full $900.9 billion stack to an annual expense/capex schedule.

Consequently:

- The revenue/commitment comparisons are directional, not accounting break-even tests.
- Owner-cash margins are explicit judgments constrained by recent operating evidence.
- Outcome resolution depends on several years of renewals, utilization and financing disclosures.
- Final offering proceeds, capitalization and dilution remain model-stage inputs once the transaction closes.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| **O1** | **Agent Standard** | Claude becomes a standard enterprise virtual-collaborator layer across API, Claude Code, Cowork and vertical applications. Deep workflow integration and mature long-term contracts sustain usage through several model generations; Anthropic Direct and multi-chip optimization reduce unit cost faster than customer pricing falls. **Judgment anchors:** revenue $120bn in 2027, $320bn in 2030 and $650bn in 2036; owner-cash margins 2%, 18% and 24%. Capacity is substantially utilized. Offering/equivalent capital and partner financing close; no rescue equity is needed. | **0.30** | Support: 900% early NRR, >11,900 large customers, >50% platform-plus-product use, $81bn October run rate and direct distribution through all three clouds. Contrary: short contracts, >80% of Q3 revenue from very recent models, price reductions, no demonstrated structural moat, and powerful integrated competitors. | By FY2030, after several renewal cycles: mature cohort retention and expansion, app/platform penetration, sustained frontier position, revenue/compute near the 3.01x path, high capacity utilization and positive owner cash despite full reinvestment. |
| **O2** | **Multi-Model Utility** | Enterprise AI expands, and Claude remains a major provider, but customers routinely combine Claude, Gemini, OpenAI and open models. Capability and cost gains are largely passed through in lower task prices; CSPs retain channel power. **Judgment anchors:** revenue $100bn in 2027, $220bn in 2030 and $360bn in 2036; owner-cash margins (4)%, 6% and 10%. The company uses leases/debt and periodic equity while ordinary dilution continues. | **0.45** | Best fit with current primary evidence: strong demand and multicloud access coexist with rapid price reductions, weak contractual duration, model-version dependence, CSP conflicts and rival distribution. The 2030 revenue/commitment ratio of 2.07x approximates recent Q2 economics without assuming monopoly-like lock-in. | By FY2030: Claude retains large enterprise usage but customers multi-home, price/task keeps declining, mature NRR normalizes sharply, capacity is mostly used, and owner-cash returns remain positive but modest. |
| **O3** | **Capacity Overhang** | Claude remains commercially relevant, but adoption and pricing do not absorb infrastructure delivered ahead of demand. Anthropic cancels eligible SpaceXAI/conditional capacity, renegotiates other terms, raises dilutive capital and uses partner facilities; it remains solvent and avoids restructuring through 2036. **Judgment anchors:** revenue $80bn in 2027, $115bn in 2030 and $140bn in 2036; owner-cash margins (25)%, (15)% and 2%. | **0.20** | Support: only $13.8bn RPO versus $70.7bn due within twelve months; $451.6bn expected through 2030; Q3 showed margin sensitivity to capacity delivery; contracts are much longer than customer commitments. Contrary: $146.6bn liquidity, conditional financing, some cancellation rights and rapidly growing current demand provide time to adjust. | During 2028–31 capacity delivery: persistent low utilization, weak renewals or price compression, negative owner cash, cancellations/concessions and substantial dilution—but no payment default, court restructuring or liquidation. |
| **O4** | **Funding Restructuring** | Demand-capacity mismatch combines with unavailable IPO/equity, partner-financing or project-financing capacity. Liquidity falls below covenants or minimum-spend/lease obligations cannot be met, causing an exchange, creditor-led recapitalization, Chapter 11 or liquidation in 2028–31. **Judgment anchor:** 2027 revenue $70bn and owner-cash margin (35)% before the event; no post-event pre-restructuring common-equity operating path is assigned. | **0.05** | Low because current liquidity exceeds next-twelve-month disclosed obligations and Anthropic has repeatedly raised capital. Nonzero because most commitments are not identified as terminable, undrawn facilities depend on milestones and counterparties, some debt can accelerate, and the offering remained unclosed. | A missed payment, covenant breach, accelerated lease/note, coercive exchange, bankruptcy filing, liquidation or equivalent transaction that impairs or replaces pre-event common equity. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Q3 revenue deceleration and October rebound | Reuters, [“Anthropic revenue growth slows, compute financing risks mount ahead of IPO”](https://www.investing.com/news/stock-market-news/anthropics-quarterly-loss-shrinks-revenue-jumps-ahead-of-blockbuster-ipo-4992139); prospective-investor reporting | S-1/A quarterly table reports Q2 revenue $11.555bn and Q3 $16.956bn, derived growth 46.74% after 144.24% in Q2. October run-rate revenue rose to $81bn, but the filing says run rate is not a forecast. | **Conditions O1/O2/O3.** The slowdown is confirmed; October activity is favorable but too short to settle durability. |
| Sustainable margins and returns on compute | IFR, [“Anthropic takes to stormy waters with US$100bn sink-or-swim IPO”](https://www.ifre.com/equities/2505731/anthropic-takes-to-stormy-waters-with-us100bn-sink-or-swim-ipo); TechCrunch; investor forums | S-1/A reports $900.9bn commitments, $451.6bn through 2030, Q2/Q3 revenue per compute of 2.08x/1.72x, and significant future cash use. The reproduced owner-cash baseline is $(3.840)bn, or (10.8837)%. | **Drives O1/O2/O3 and ultimately O4.** The concern is confirmed; outside margin estimates were not used. |
| Capacity and third-party financing | Reuters and IFR | S-1/A identifies $77bn of conditional NPA capacity, milestone- and revenue-linked draws, project financing dependencies, cross-defaults and $186.2bn of terminable/conditional commitments. | **Drives O3/O4.** Financing capacity is real but not equivalent to committed cash. |
| Enterprise-agent adoption and Claude Code | Management roadshow and product announcements; outside investors questioning durability | S-1/A and SEC-filed roadshow materials report ~900% NRR, >11,900 large customers, >50% platform-plus-product adoption and twentyfold spending by the top Claude Code user cohort. | **Drives O1; conditions O2.** Adoption is verified, but mature retention and customer switching costs remain unreported. |
| Rival model quality, distribution and price cuts | News and investor discussion; Alphabet earnings call | Alphabet’s Q3 call reports 32bn model-API tokens per minute, >100m knowledge seats and integrated Gemini distribution. OpenAI’s official releases show GPT-6 availability through API, Azure and AWS and 50% Sol/Luna price cuts. | **Drives O2; conditions O1/O3.** Primary evidence confirms substitution and price pressure while also confirming broad category growth. |
| Big-Tech commercial entanglement and alleged circular demand | Reuters, SEC rulemaking petition and practitioner forums | S-1/A confirms Amazon, Google and Microsoft are simultaneously investors, suppliers, customers, distributors and competitors; CSP marketplaces produced 44% of 9M2026 revenue. It does not quantify CSP internal purchases or establish that end-customer revenue is artificial. | **Conditions O2/O3; stronger “circular revenue” claim rejected as unverified.** Channel power and conflicts are factual; fake demand is not established. |
| Government restrictions, safety policy and copyright exposure | Management statements, news and legal commentary | S-1/A describes conflicting government-procurement rulings, a pending rehearing request, temporary 2026 export restrictions and unresolved copyright cases without an estimable loss range. | **Conditions every ID; rejected as a standalone outcome.** Effects operate through demand, cost, access and financing and overlap the operating paths. |
| Science, life sciences and new markets | Management announcements and roadshow | Anthropic’s growth strategy names science and emerging domains, but the single-segment filing provides no separate revenue, backlog or unit economics for them. | **Conditions O1; rejected as a separate outcome.** It remains prospective and is included in O1’s demand mechanism. |
| IPO timing, offered valuation and outside price targets | Reuters, AP, financial press and potential investors | The November 10 S-1/A and subsequent FWPs remained preliminary; concurrent private placements were contingent on completion of the offering. | **Financing condition for O4 only; valuation topic rejected.** The offered valuation, market quote, analyst targets and consensus did not enter any probability or operating assumption. |