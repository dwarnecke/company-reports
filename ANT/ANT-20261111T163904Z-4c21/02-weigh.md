# ANT — Weigh

**Valuation date:** November 11, 2026.  
**Forecast periods:** ten consecutive twelve-month periods beginning on the valuation date, not fiscal years.  
**Security:** proposed Nasdaq Class A common stock of Anthropic, PBC under ticker ANT; the offering had not become effective on the valuation date.

All monetary amounts are USD unless stated otherwise. **[F]** is a sourced fact, **[D]** a reproduced derivation, **[J]** a disclosed judgment and **[O]** an outside topic not used directly to choose assumptions.

No market quote, IPO valuation, analyst target, private forecast, consensus estimate or reverse DCF was used to choose an outcome, assumption or probability.

## Sources added in this stage

Primary sources:

- **S1** — Anthropic, PBC / SEC, *Form S-1/A Amendment No. 2*, filed November 10, 2026, especially risk factors pp. 65–74; MD&A pp. 143–180; business pp. 188–251; and financial statements F-6–F-64. [Filing](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm). Retrieved November 11, 2026, 11:02–11:08 a.m. CT.
- Anthropic, [*Claude Fable 5.2 and Mythos 5.2*](https://www.anthropic.com/claude-fable-and-mythos-5-2), November 9, 2026, sections “Performance and efficiency,” “Cybersecurity” and “Availability.” Retrieved November 11, 2026, 11:06 a.m. CT.
- Anthropic, [*Anthropic and Amazon expand collaboration for up to 5 gigawatts of new compute*](https://www.anthropic.com/news/anthropic-amazon-compute), April 20, 2026, lines 36–48. Retrieved November 11, 2026, 11:05 a.m. CT.
- Anthropic, [*Anthropic expands partnership with Google and Broadcom for multiple gigawatts of next-generation compute*](https://www.anthropic.com/news/google-broadcom-partnership-compute), April 6, 2026, lines 34–41. Retrieved November 11, 2026, 11:05 a.m. CT.
- Anthropic, [*Microsoft, NVIDIA, and Anthropic announce strategic partnerships*](https://www.anthropic.com/news/microsoft-nvidia-anthropic-announce-strategic-partnerships), November 18, 2025, lines 36–47. Retrieved November 11, 2026, 11:05 a.m. CT.
- AMD, [*AMD and Anthropic Announce Strategic Partnership*](https://newsroom.amd.com/news/amd-anthropic-strategic-partnership/), July 22, 2026, “News Highlights” and partnership terms. Retrieved November 11, 2026, 11:05 a.m. CT.
- U.S. GSA, [*GSA, Anthropic Reach OneGov Agreement on Discounted, Consumption-Based Pricing for Claude*](https://www.gsa.gov/about-gsa/newsroom/news-releases/gsa-anthropic-reach-onegov-agreement-on-discounted-consumptionbased-pricing-10272026), October 27, 2026. Retrieved November 11, 2026, 11:05 a.m. CT.
- U.S. Court of Appeals for the D.C. Circuit, *Anthropic PBC v. United States Department of War*, no. 26-1049, September 25, 2026, especially opinion p. 43. [Opinion](https://media.cadc.uscourts.gov/opinions/docs/2026/09/26-1049-2194984.pdf). Retrieved November 11, 2026, 11:05 a.m. CT.
- OpenAI, [*GPT-6 Astra: A new generation of intelligence*](https://openai.com/index/gpt-6-astra/), September 2026, “Availability,” pricing and benchmark sections; and [*The next phase of enterprise AI*](https://openai.com/index/next-phase-of-enterprise-ai/), April 8, 2026. Retrieved November 11, 2026, 11:05 a.m. CT.
- Alphabet / SEC, [*Form 10-Q for the quarter ended September 30, 2026*](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), Note 15 pp. 41–44. Retrieved November 11, 2026, 10:55 a.m. CT.
- Meta, [*Open Source AI*](https://ai.meta.com/Open/) and [model downloads](https://ai.meta.com/resources/models-and-libraries/llama-downloads/). Retrieved November 11, 2026, 11:05 a.m. CT.

Outside-topic sources used only to identify questions include Reuters reporting on revenue deceleration, infrastructure commitments, Big Tech dependence, the IPO and model competition; Axios reporting on workplace products; Menlo Ventures’ enterprise survey; practitioner forums; and customer/employee reviews. They are itemized in the final outside-topics table.

The reproducible calculations and probability check are in [02-weigh-outcomes.ps1](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261111T163904Z-4c21/workings/02-weigh-outcomes.ps1).

# Evidence that determines the outcome mechanisms

## Starting economics

The research-stage baseline remains:

- TTM revenue: **$35.282 billion [D]**.
- September-quarter revenue: **$16.956 billion [F]**.
- October 31 run-rate revenue: **$81 billion [F]**, equal to **2.296 times TTM revenue [D]**, but not GAAP revenue or a forecast.
- Provisional normalized operating owner cash: **negative $4.616 billion [D]**, or **negative 13.1% of TTM revenue [D]**.
- TTM owner cash using reported net loss: negative $120.867 billion; the difference is predominantly financial-instrument fair-value expense.
- Actual cash and short-term investments: **$131.845 billion [F]**.
- Liquidity including revolver availability before the IPO: **$146.6 billion [F]**.
- Estimated IPO and concurrent-placement proceeds at the prospectus midpoint: **$84.6 billion [F]**, not yet received.
- Commitments due within 12 months: **$70.7 billion [F]**, 53.6% of actual cash and investments.
- Commitments expected before 2031: **$451.6 billion [F]**, 12.80 times TTM revenue.
- Aggregate disclosed commitments: **$900.9 billion [F]**, 25.53 times TTM revenue, plus an estimated $150–$175 billion under arrangements without fixed dollar amounts.

Owner-cash margin throughout this stage means:

\[
\frac{\text{normalized net income attributable to common}
+\text{D\&A}
-\text{capex}
-\text{working-capital investment}
-\text{other reinvestment}
+\text{net borrowing}}{\text{revenue}}
\]

SBC and donation matching remain expenses. Excess cash, note liabilities and conversion shares are counted separately once.

## Demand: exceptional expansion, but not yet demonstrated retention

Quarterly revenue was $2.040 billion in Q4 2025, $4.731 billion in Q1 2026, $11.555 billion in Q2 and $16.956 billion in Q3. Sequential growth was therefore **131.9%, 144.2% and 46.7% [D]**. Growth remained extraordinary but decelerated sharply in Q3. [S1 pp. 164–167]

Supporting evidence:

- More than 11,900 customers generated at least $100,000 of TTM revenue, compared with more than 950 a year earlier.
- Approximately 250 customers exceeded $10 million.
- Claimed NRR was approximately 900%.
- Consumption revenue was 79% of 9M2026 revenue.
- Remaining performance obligations were $13.8 billion.
- October run-rate revenue increased by $10 billion from September.

Contrary evidence:

- NRR uses a three-month cohort, admits accounts with only $1 of base-period revenue and excludes fixed-price consumer plans.
- Many important customers may reduce or discontinue use and lack long-term commitments.
- Five to seven percent of 9M2026 revenue came from customers later found to violate policy or commercial terms.
- Anthropic expects run-rate growth to decline, possibly rapidly.
- Q3 price reductions and contractual discounts reduced revenue by approximately $600 million.
- Revenue depends on Claude remaining at the capability frontier.

[S1 definition p. 3; risk factors pp. 70–74; MD&A pp. 153–167]

**Disposition:** demand is not a standalone outcome. Durable usage expansion supports O1 or O2; usage growth without value capture supports O3; churn or loss of relevance supports O4.

## Model capability and product expansion

The November 9 Fable 5.2 and Mythos 5.2 release is favourable evidence for continued frontier relevance. Anthropic reported:

- 30% faster output than version 5.1;
- pricing of $8 per million input and $40 per million output tokens;
- company-selected benchmark leads over GPT-6 Astra and Gemini 4 Carbon on several coding and science tests;
- availability through AWS, Google Cloud and Microsoft Azure;
- improved protections against illicit distillation.

These results are primary company evidence, but the benchmarks were selected or reported by Anthropic and are not proof of durable superiority. [Anthropic, *Fable 5.2 and Mythos 5.2*]

The release also supplies contrary evidence to unqualified commercial upside:

- Fable and Mythos are one underlying model differentiated by safeguards and access.
- Anthropic deliberately limited training advances in areas that could most directly accelerate AI development.
- Mythos is restricted to verified cybersecurity and life-science users.
- Earlier models were delayed or initially restricted for safety reasons.
- Anthropic’s PBC and Responsible Scaling Policy permit it to pause capable systems.

[S1 pp. 238–243; Anthropic Fable 5.2 announcement]

Product expansion from coding into meetings, sales, legal, finance, science and enterprise workflow agents increases the potential application surface. The November 10 workplace event and Claude Meetings announcement were prospective product launches, not contracted revenue. They condition O1 and O2 but do not create another outcome.

## Competitor evidence

OpenAI says enterprise now generates more than 40% of its revenue, its APIs process more than 15 billion tokens per minute and its Codex product has three million weekly users. GPT-6 Astra is distributed through ChatGPT, OpenAI’s API, Azure and AWS Bedrock at $10 input/$50 output per million tokens, with self-reported benchmark wins over Claude on several agentic tasks. [OpenAI, *The next phase of enterprise AI* and *GPT-6 Astra*]

Alphabet reported $75.505 billion of 9M2026 Google Cloud revenue and $26.533 billion of Cloud operating income while funding some general-AI development centrally. Google possesses first-party applications, enterprise distribution, TPUs and a balance sheet that does not depend on Gemini producing standalone near-term returns. [Alphabet 10-Q, Note 15]

Meta continues to distribute open-weight models that can be hosted, modified or fine-tuned by customers. Open-weight performance does not have to lead the frontier to cap prices on routine workloads. [Meta model pages]

This evidence supports three different mechanisms:

- Anthropic can continue differentiating and become a platform: O1.
- Several frontier providers can coexist while prices normalize: O2.
- Customers can shift usage to competitors or open models: O4.

It also supports O3 because aggressive competitors can make Anthropic keep buying frontier compute while limiting prices.

## Compute contracts: scale benefit or value-transfer mechanism

The final S-1 supersedes lower amounts in earlier partner announcements:

- **Microsoft:** at least $47.2 billion and up to $49.2 billion through June 2033, generally regardless of use and noncancelable except for breach or undelivered tranches.
- **Google:** at least $121.3 billion through July 2033 regardless of use, with true-up payments for shortfalls; another estimated $125–$150 billion of TPU capacity is not in fixed commitments.
- **Amazon:** at least $110.0 billion through April 2036 regardless of use, with shortfall true-ups.
- **SpaceXAI:** up to $120.5 billion through 2029, reaching approximately $3.1 billion per month after full delivery; agreements become cancelable on 90 days’ notice after initial January/March 2027 periods.
- **AMD:** the initial capacity tranche is expected to exceed $20 billion if procured, with potential additional capacity of similar scale.
- **Nscale:** up to $44.6 billion, subject partly to Nscale obtaining financing and delivering capacity.
- **Lambda:** $41.3 billion; the $34.9 billion August agreement is presently terminable because Lambda missed a facility-lease condition, but Anthropic said it did not intend to terminate.
- **Broadcom/financing entities:** five-year equipment-lease rent of approximately $161.2 billion excluding interest, secured by equipment and subject to cross-default and acceleration provisions.

[S1 pp. 178–181]

Approximately $186.2 billion of the aggregate obligations has termination rights or unmet conditions. The remainder is substantially less flexible. Much of the capacity has not yet been delivered, making future utilization the decisive economic variable.

The contracts can become a scale barrier in O1, a necessary but manageable cost base in O2, an economic transfer to suppliers in O3, or the trigger for O5. The contracts themselves do not choose among these futures.

## Channel and ecosystem evidence

Favourable evidence includes:

- Claude is available on AWS, Google Cloud and Azure.
- More than 100,000 customers reportedly run Claude on Bedrock.
- Microsoft committed to continued Claude access across Copilot products.
- The Claude Partner Network reported more than 150,000 practitioners and more than 4,000 organizations with certified staff by September 2026.
- Accenture, Cognizant, Deloitte, KPMG, PwC, TCS and others have announced Claude practices or internal deployments.
- Anthropic committed $100 million to train 10,000 Frontier Deployed Engineers by the end of 2027.
- GSA’s October agreement offers a 40% token-usage discount, no minimum purchase and access across multiple ordering channels.

[S1 pp. 201–205; Anthropic partner announcements; GSA announcement]

Contrary evidence:

- These relationships are generally not exclusive.
- CSP marketplaces generated 44% of 9M2026 revenue.
- Channel fees were a principal reason sales, marketing and partnership expense increased.
- Google, Microsoft and Amazon distribute competing models.
- Government agreements can contain steep discounts and no minimum purchases.
- Claude’s presence inside Copilot, a CSP marketplace or a consulting engagement can leave the customer relationship and much of the economic surplus with the partner.

This is the main distinction between O1/O2 and O3: distribution can become an ecosystem controlled by Anthropic or a route through which other firms capture the value.

## Financing capacity and capital-break evidence

Evidence against an imminent break:

- $131.845 billion of cash and investments at September 30.
- $14.795 billion of revolver availability.
- Estimated offering/placement proceeds of $84.6 billion.
- Up to $77 billion of additional partner-note capacity and up to $5 billion of equity commitments, subject to conditions and reductions on closing.
- 9M2026 operating cash flow was positive $6.6 billion.
- 9M2026 adjusted operating income was $4.081 billion.
- Most existing Amazon-note principal is expected to settle in shares.
- $186.2 billion of commitment arrangements has termination rights or conditions.

[S1 pp. 143–180]

Evidence supporting a nontrivial capital-break branch:

- $70.7 billion is due within one year.
- Large Amazon, Google, Microsoft and equipment-lease obligations are payable regardless of actual use.
- The Broadcom leases have cross-default and acceleration provisions.
- Only $4.2 billion of the next-12-month commitments is subject to termination or pre-commencement conditions.
- The company expects infrastructure to consume operating and investing cash for the foreseeable future.
- The proposed IPO was not effective on the valuation date.
- Partner financing can create additional dilution, convertible liabilities or dependence on parties that are simultaneously suppliers and competitors.
- Long-duration commitments continue through 2045.

Capital failure is therefore separated from a solvent low-return path. A company that remains current on obligations through dilution, contract renegotiation or ordinary financing belongs in O3, not O5.

## Safety, government and legal evidence

The D.C. Circuit upheld the Department of War supply-chain-risk designation in a 2–1 decision. The court described the underlying dispute as contractual—whether Anthropic could restrict military use—rather than evidence that Claude was technically insecure. An en banc petition was pending. [D.C. Circuit opinion p. 43; S1 pp. 249–251]

At the same time, GSA expanded civilian access to Claude with discounted consumption pricing. This shows that “government ban” is too broad: the adverse action is concentrated in defense procurement and contractors, while other government channels remain open. [GSA announcement]

The FTC CID, copyright litigation, consumer cases, export controls and potential AI rules remain unquantified. These are cross-cutting conditions:

- ordinary compliance cost or limited damages remain inside O1 or O2;
- costs that absorb the economics but leave the company solvent enter O3;
- restrictions that cause Anthropic to cease frontier releases enter O4;
- liabilities or shutdowns that precipitate default enter O5.

Safety policy is treated the same way. A temporary delayed model release is a condition within O1–O3. A persistent withdrawal from frontier development is O4. A pause that causes covenant breach or restructuring is O5.

## Management forward statements

There is no formal public numerical revenue, owner-cash or margin guidance. Management said:

- run-rate growth will decline;
- compute is procured 12–18 months before availability;
- operating margins will fluctuate as capacity arrives;
- the infrastructure buildout will materially change cash flow;
- new model capability and lower cost per task have historically expanded usage;
- Anthropic intends to fund commitments with revenue and capital raising;
- additional compute arrangements are expected.

[S1 pp. 70–74, 143–180]

Reuters reported that investors were discussing a private $190–$200 billion 2028 revenue forecast. That figure is neither in the public S-1 nor reproducible from a primary disclosure and therefore does **not** enter any economic path or probability.

No public earnings calls existed because Anthropic had not completed its IPO. No pending material acquisition or executive leadership change was identified in the latest filing.

# Candidate disposition

The following candidates were investigated before the probabilities were fixed:

- **Frontier platform:** retained as O1. Supported by current capability, proprietary post-training assets, multicloud availability, enterprise adoption and contracted compute.
- **Competitive enterprise utility:** retained as O2. Supported by coexistence of several frontier providers, enterprise demand, multicloud distribution and price declines.
- **Supplier/channel squeeze:** broadened to **Value Squeeze**, O3, because compute suppliers, CSP marketplaces, integration partners, licensing claimants or compliance costs can capture the surplus while Claude remains widely used.
- **Model displacement:** broadened to **Frontier Exit**, O4, to include competitive displacement, a sustained safety-governance withdrawal, or regulation that causes Anthropic to stop frontier-scale releases.
- **Default/liquidation:** retained separately as **Capital Break**, O5.
- **Government ban:** rejected as a separate outcome; primary evidence shows divergent defense and civilian treatment.
- **Copyright/regulatory catastrophe:** rejected as a separate outcome because the observable economic consequence assigns it to O3, O4 or O5.
- **Safety-first niche:** rejected as separate; limited restrictions condition O1–O3, while sustained frontier withdrawal is O4.
- **Consumer breakout:** rejected as separate; consumer usage uses the same models and compute base and conditions O1–O3.
- **IPO failure:** rejected as a standalone operating outcome. If alternative financing succeeds it conditions O1–O4; if failure precipitates restructuring it is O5.
- **Strategic acquisition:** no primary evidence of a pending transaction. A solvent acquisition is classified by how the successor operates Claude; a distress sale is O5.
- **Bull/base/bear growth bands:** rejected because they do not identify distinct causal mechanisms.

# Economic sizing

The following ranges are judgments anchored to primary evidence, not DCF schedules. They describe owner-cash economics that the later model stage must translate into annual forecasts.

| Outcome | Period 1 owner-cash margin | Period 5 owner-cash margin | Period 10 owner-cash margin | Financing assumption |
|---|---:|---:|---:|---|
| O1 Frontier Platform | (10%) to 5% | 15% to 25% | 20% to 30% | IPO/placement closes or equivalent equity arrives; early partner debt may be used, but no material net borrowing is needed in the mature path |
| O2 Enterprise Utility | (12%) to 3% | 8% to 15% | 12% to 20% | IPO/equivalent funding plus internally generated cash; capacity schedule is managed or selectively renegotiated without coercive restructuring |
| O3 Value Squeeze | (20%) to (5%) | (10%) to 2% | (5%) to 5% | Repeated equity, partner financing, ordinary debt or consensual contract changes fund the gap; dilution may be large, but no default or creditor control |
| O4 Frontier Exit | (20%) to (5%) | (25%) to (10%) | (5%) to 5% after retrenchment | Cash and asset reductions fund an orderly contraction; the company remains solvent and meets obligations |
| O5 Capital Break | Not meaningful as a continuing margin after trigger | Not meaningful | Not meaningful | External financing or renegotiation fails; claims and recoveries are valued in restructuring rather than a going-concern DCF |

The ranges overlap intentionally. For example, a rapidly growing company can be O3 if suppliers capture the cash, while a slower company can be O2 if process/scale advantages sustain positive owner cash. Outcome assignment is by mechanism and the partition tests below, not by choosing the nearest margin band.

# Probability judgments

Probabilities are unconditional subjective judgments, not empirical frequencies.

## O1 Frontier Platform — 22%

Support:

- $81 billion October run rate and continued September-to-October expansion.
- More than 11,900 substantial customers and rapid usage expansion.
- Fable 5.2 remained competitive with or ahead of named rivals on several disclosed tests.
- Proprietary post-training task data, inference co-design and multi-chip orchestration are current outcome-dependent moats.
- Access across all three large clouds and an extensive professional-services ecosystem.
- Contracted capacity can become a cost and availability advantage if utilized.
- Q2 2026 reached GAAP operating profitability before short-term compute and donation costs disrupted Q3.

Contrary evidence:

- No structural moat was established.
- Q3 sequential growth fell to 46.7%.
- Price reductions already reduced Q3 revenue by $600 million.
- Safety restrictions can slow release or narrow access.
- OpenAI and Google have stronger first-party distribution in several markets.
- Much of the infrastructure benefit remains prospective.

The 22% probability requires both sustained model differentiation and conversion of that differentiation into an Anthropic-controlled product and ecosystem rather than merely more CSP consumption.

## O2 Enterprise Utility — 33%

This is the largest probability because current evidence supports durable demand without requiring lasting model dominance.

Support:

- Enterprise customers can use several models while continuing substantial Claude workloads.
- Multicloud availability, direct API access and consulting partners reduce dependence on any one route to market.
- Existing customers and integrations should outlast individual benchmark leadership.
- Process, post-training and scale barriers can preserve parity and reasonable economics even when prices fall.
- Cost per task has declined while serving gross margin improved.
- Government, regulated-industry and international distribution remain available despite the defense dispute.

Contrary evidence:

- Demonstrated contractual switching costs are weak.
- CSPs can bundle rival models.
- Price competition may be faster than cost reduction.
- Minimum infrastructure commitments are much larger than current revenue.
- “Utility” status still requires continuing frontier-scale research and capital.

O2 assumes Anthropic becomes one of several durable providers, with moderate returns rather than winner-take-most economics.

## O3 Value Squeeze — 23%

Support:

- $900.9 billion of commitments and $150–$175 billion of additional estimated payments.
- Several contracts require payment regardless of utilization and contain true-ups.
- Broadcom leases are secured and cross-defaultable.
- Channel fees, marketplace concentration and rapid infrastructure delivery already affected quarterly margins.
- Google, Amazon and Microsoft can earn infrastructure and channel revenue while also competing with Claude.
- Copyright licensing, compliance or safety measures could absorb additional surplus without eliminating demand.
- Price reductions are already material.

Contrary evidence:

- Anthropic has substantial cash and expected IPO proceeds.
- 9M2026 operating cash flow and adjusted operating income were positive.
- Some contracts are cancelable or contingent.
- Longer-term capacity is cheaper than emergency short-term compute.
- Hardware diversification may improve bargaining power.

O3 does not require commercial failure: Claude can remain important and revenue can grow while common owners receive little normalized cash because other stakeholders capture the economics.

## O4 Frontier Exit — 14%

Support:

- No structural moat or broad customer lock-in was established.
- OpenAI and Google possess larger first-party user or application ecosystems.
- Open-weight models can substitute for lower-value work.
- The company itself warns that revenue depends on staying at the frontier.
- Anthropic has delayed or limited models for safety and may pause releases.
- Government or export restrictions can remove products from important markets.
- Frontier research requires continued extraordinary investment.

Contrary evidence:

- Anthropic currently reports competitive frontier models.
- Enterprise adoption is broad and growing.
- The company has diversified hardware and distribution.
- Proprietary task data and orchestration create some imitation barrier.
- Even after losing top benchmark rank, Anthropic could remain a viable utility, which belongs in O2 rather than O4.

O4 requires an observable exit from sustained frontier competition, not merely a quarter of slower growth or an inferior benchmark.

## O5 Capital Break — 8%

Support:

- Commitments are enormous relative to present revenue and extend through 2045.
- Important contracts are noncancelable regardless of usage.
- Near-term obligations consume more than half of current cash and investments.
- Equipment leases can cross-default and accelerate.
- The IPO was not effective at the valuation date.
- Failure to maintain model relevance could reduce revenue before obligations roll off.
- Strategic financing comes from parties with their own commercial leverage.

Contrary evidence:

- $146.6 billion of pre-offering liquidity.
- Expected $84.6 billion offering/placement proceeds.
- Further partner financing and equity capacity.
- Positive 9M operating cash flow.
- Convertible notes expected largely to settle in shares.
- Some capacity arrangements have termination or delivery conditions.
- Rapid current revenue expansion can absorb obligations if sustained.

Eight percent reflects a real but noncentral insolvency/restructuring branch. Heavy dilution or voluntary renegotiation alone does not trigger it.

The calculation check is:

\[
0.22 + 0.33 + 0.23 + 0.14 + 0.08
= \mathbf{1.000000000}
\]

No probabilities were rescaled.

# Partition rule

## Periods

- **P1:** November 11, 2026–November 10, 2027
- **P2:** November 11, 2027–November 10, 2028
- **P3:** November 11, 2028–November 10, 2029
- **P4:** November 11, 2029–November 10, 2030
- **P5:** November 11, 2030–November 10, 2031
- **P6:** November 11, 2031–November 10, 2032
- **P7:** November 11, 2032–November 10, 2033
- **P8:** November 11, 2033–November 10, 2034
- **P9:** November 11, 2034–November 10, 2035
- **P10:** November 11, 2035–November 10, 2036

## Assignment order

Every future is assigned once, using the first satisfied test:

1. **Capital Break—O5, absorbing test.** Assign O5 if at any time through P10 Anthropic enters bankruptcy, insolvency administration or liquidation; misses a material payment after applicable cure periods; experiences cross-acceleration; completes a coercive debt/lease exchange; transfers control of substantially all operations to creditors or infrastructure partners because it cannot finance obligations; or completes a forced distress sale. Ordinary equity issuance, note conversion or consensual capacity rescheduling does not by itself trigger O5.

2. **Frontier Exit—O4.** If O5 has not occurred, test at the end of P5 and again at P10. Assign O4 if Anthropic has ceased frontier-scale model development or broad commercial frontier releases for at least 18 consecutive months while at least two named rivals continue, or if filings identify competitive substitution, safety withdrawal or regulatory restriction as the principal cause of both a material frontier retrenchment and two consecutive twelve-month revenue declines. An isolated delayed release, temporary export restriction or inferior benchmark is insufficient.

3. **Value Squeeze—O3.** If neither O5 nor O4 applies, assign O3 when Anthropic remains a commercially relevant frontier provider but cumulative owner cash over P1–P10 is zero or negative, P10 owner-cash margin is no more than 5%, and company evidence identifies compute underutilization or pricing, channel/supplier economics, licensing/legal claims, compliance costs or continuing frontier reinvestment as the principal reason common owners do not receive positive cash economics.

4. **Frontier Platform—O1.** If O5, O4 and O3 do not apply, assign O1 only if by P10 Anthropic still releases frontier models, operates material first-party applications and a developer/partner ecosystem, has positive cumulative P1–P10 owner cash, achieves at least a 20% P10 owner-cash margin without material net borrowing, and company evidence attributes sustained customer expansion or unit-cost advantage to at least one research-stage moat: protected IP, proprietary task data, process/learning power or efficient contracted scale.

5. **Enterprise Utility—O2, residual.** Every solvent, frontier-relevant future not assigned by tests 1–4 is O2. This includes parity with several providers, moderate positive returns, a solvent strategic acquisition whose successor continues Claude as a frontier service, or a path that misses O1’s platform/margin test without suffering O3’s persistent cash squeeze.

## Cross-cutting shocks

Cyber incidents, macro shocks, litigation, copyright licensing, regulation, export controls, safety pauses, government procurement decisions, customer-policy enforcement and international restrictions are not separate outcomes:

- restructuring consequence → O5;
- sustained frontier withdrawal or competitive exit → O4;
- continued relevance but cash economics absorbed → O3;
- temporary or manageable effect with platform conditions met → O1;
- otherwise → O2.

A solvent acquisition is tested using the combined successor’s operation of Claude through P10. A distress sale is O5. If post-acquisition evidence is unavailable, the last observable operating state plus binding transaction commitments is used in the same order.

## Pairwise overlap test

- O5 versus O1/O2/O3/O4: impossible after assignment because O5 is tested first and is absorbing.
- O4 versus O1/O2/O3: O4 requires frontier exit; the other three require continuing frontier relevance.
- O3 versus O1: O3 requires nonpositive cumulative owner cash and P10 margin no higher than 5%; O1 requires positive cumulative owner cash and at least 20%.
- O3 versus O2: O3 is tested first and requires the specified persistent value-capture mechanism; O2 is the residual.
- O1 versus O2: O1 requires all differentiated-platform and margin tests; O2 receives every remaining solvent, relevant path.

The ordered tests are mutually exclusive. O2’s residual rule makes the set jointly exhaustive.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | **Frontier Platform** | Proprietary model/post-training/process advantages continue; first-party agents and partner ecosystem deepen; contracted capacity is utilized and becomes a cost/availability barrier. Owner-cash margin progresses from roughly (10%)–5% in P1 to 15%–25% in P5 and 20%–30% in P10. IPO/equivalent funding closes; mature operations need no material net borrowing. | **22%** | Current frontier releases, $81 billion run rate, enterprise expansion, multicloud distribution and present outcome-dependent moats support it. No structural moat, price cuts, safety constraints and strong rivals limit the probability. | Early evidence by P3–P5 through retention, model releases and capacity utilization; final platform, cumulative owner-cash and ≥20% margin tests at P10 |
| O2 | **Enterprise Utility** | Claude remains one of several important enterprise models. Capability parity, multicloud access, integrations and scale sustain demand, but competition removes exceptional pricing. Owner-cash margin reaches approximately 8%–15% in P5 and 12%–20% in P10. Capacity is funded internally or renegotiated normally. | **33%** | Best fit with broad enterprise demand, multi-provider purchasing and falling cost per task without requiring permanent dominance. Weak switching costs and commitments remain the principal contrary evidence. | Customer retention, contract economics and recurring positive owner cash become visible by P3–P5; residual classification confirmed at P10 |
| O3 | **Value Squeeze** | Claude remains relevant and may keep growing, but compute suppliers, CSPs, channels, legal/licensing claimants, compliance or the frontier reinvestment race absorb the surplus. P10 owner-cash margin remains roughly (5%)–5%, and cumulative owner cash is nonpositive. Repeated financing or dilution occurs without formal distress. | **23%** | $900.9 billion commitments, use-independent true-ups, channel fees, price compression and partner bargaining power directly support this mechanism. Liquidity, positive operating cash and cancellable portions are contrary evidence. | Utilization, channel fees, contract amendments and financing needs by P2–P5; cumulative owner cash and P10 ≤5% test at P10 |
| O4 | **Frontier Exit** | Rival or open models displace Claude, or safety/regulatory action causes sustained withdrawal. Revenue peaks and contracts; Anthropic retrenches to a niche, legacy service or IP operation while remaining solvent. Owner cash remains deeply negative through contraction and approaches approximately (5%)–5% only after retrenchment. | **14%** | No structural moat, weak lock-in, powerful rivals, open weights and explicit safety/release restrictions support the branch. Current frontier performance, customers and multicloud access argue against it. | Initial 18-month cessation or two-year decline test at P5; retested and finalized at P10 |
| O5 | **Capital Break** | Underutilized long-term commitments, legal/regulatory losses or failed financing cause payment default, acceleration, coercive restructuring, creditor control, distress sale or liquidation. Going-concern owner-cash margins cease to be relevant. | **8%** | Use-independent obligations, cross-defaults and the unclosed IPO create a genuine tail. Large liquidity, partner funding, positive operating cash and equity settlement of notes keep it below the operating outcomes. | Immediately upon a qualifying event in any period; otherwise ruled out at P10 |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Revenue deceleration and quality of the October run rate | Reuters, investor commentary and practitioner forums | S1 pp. 164–167: quarterly revenue rose from $4.731 billion to $11.555 billion to $16.956 billion; Q3 sequential growth was 46.7%; pp. 70–74 warn the $81 billion run rate is not a forecast and contains policy-violating usage | **Conditions O1–O4.** Slower growth alone is not an outcome; durable expansion supports O1/O2, growth without cash supports O3, and substitution-driven decline supports O4 |
| Private $190–$200 billion 2028 revenue forecast | Reuters, attributed to investor discussions | No corresponding public S-1 guidance or other reproducible primary source | **Rejected as an assumption.** Outside/private estimate cannot set an outcome or probability |
| Whether gross margin validates the business | PitchBook analyst quoted by Reuters; investor forums | S1 F-40 and pp. 164–167 show 85.5% 9M serving gross margin, but compute below gross profit, Q3 operating loss and a provisional negative 13.1% owner-cash margin | **Drives O1/O2/O3.** Serving gross margin is insufficient; owner cash after all reinvestment decides the economics |
| $900.9 billion compute and infrastructure buildout | Reuters, financial press and investor forums | S1 pp. 178–181 details the amount, maturities, termination rights, true-ups, cross-defaults and individual partner agreements | **Drives O3 and O5; conditions O1/O2.** Utilized capacity can be a scale barrier; underutilized capacity transfers value or causes distress |
| Dependence on Amazon, Google, Microsoft and chip partners | Reuters and company announcements | S1 pp. 178–181; official Amazon, Google/Broadcom, Microsoft/NVIDIA and AMD announcements | **Conditions all IDs.** The relationships supply distribution, compute and capital but also create bargaining power and competitive conflicts |
| Frontier competition from GPT-6, Gemini and open weights | Reuters, model announcements, practitioner comparison | OpenAI GPT-6 Astra release/pricing; OpenAI enterprise disclosure; Alphabet 10-Q Note 15; Meta open-weight model pages; Anthropic Fable 5.2 release | **Drives O1 and O4; conditions O2/O3.** Sustained protected differentiation produces O1; parity produces O2; costly parity can produce O3; sustained displacement produces O4 |
| Fable/Mythos 5.2 performance and anti-distillation protections | Anthropic management announcement | November 9 model announcement reports pricing, performance, distribution and access restrictions | **Drives O1; conditions O2/O4.** Positive evidence of present frontier relevance, but company-selected benchmarks and deliberate capability restrictions prevent treating the claim as conclusive |
| Workplace agents, Claude Meetings and expansion beyond coding | Axios and Anthropic’s November 10 event | Anthropic event materials and S1 product discussion; no material contracted revenue disclosed | **Conditions O1/O2.** Broad product adoption can deepen the platform or utility; announcement alone is not a separate outcome |
| Consulting, certification and partner ecosystem | Company announcements and trade coverage | S1 pp. 201–205; Claude Partner Network, Accenture and Frontier Academy announcements | **Drives O1/O2; can condition O3.** Adoption is favourable, but nonexclusive partners may retain the customer relationship and economics |
| Defense ban versus civilian government access | News coverage, company statements and government announcements | D.C. Circuit opinion upholding the Department of War designation; GSA October 27 agreement offering discounted, no-minimum civilian access | **Conditions IDs, separate outcome rejected.** Primary evidence does not support a government-wide commercial ban |
| AI backlash, safety criticism and employee resignation | News, public officials and employee commentary | S1 Responsible Scaling Policy pp. 239–243 and PBC governance pp. 251–256 permit delayed or paused launches; Fable 5.2 disclosure shows active capability restrictions | **Conditions O1–O4.** Temporary mitigation stays within operating outcomes; sustained frontier withdrawal is O4 |
| Copyright cases, FTC CID and regulatory change | News, company disclosure and regulator activity | S1 pp. 246–251 and F-60–F-62; FTC CID asserts no claim and most litigation losses remain unquantified | **Conditions O1–O5.** Consequence, not legal label, determines assignment |
| IPO timing, valuation and investor demand | Reuters, Axios, AP and investor forums | S1 cover and Use of Proceeds: proposed offering, $70–$78 range and estimated $84.6 billion net proceeds; not effective at valuation date | **Financing condition for all IDs; market valuation rejected.** Closing supports O1–O4; failure matters only if it causes O5. The proposed price and outside valuation views do not affect probabilities |
| GSA’s 40% discount and no-minimum terms | GSA and Anthropic announcement | GSA October 27 OneGov release | **Conditions O2/O3.** It expands distribution but is evidence of buyer power and does not guarantee volume |
| Policy-violating customer usage | Reuters and practitioner discussion | S1 p. 153 and risk factors: estimated 5%–7% of 9M2026 revenue; enforcement began in August–September | **Conditions O1–O4.** Post-enforcement retention is an early observable discriminator, not a separate future |
| Public-company acquisition or leadership change | Procedure-required management topic | Latest S1 management, acquisitions and subsequent-events sections disclose no pending material acquisition or executive transition | **Rejected as a present driver.** Any later solvent acquisition follows the operating partition; a distress sale is O5 |