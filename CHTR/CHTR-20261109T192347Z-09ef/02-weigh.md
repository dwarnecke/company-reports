# Charter Communications (CHTR) — weigh stage

## Scope and evidence convention

Valuation date remains **November 9, 2026**. The security is Charter Communications, Inc. Class A common stock, Nasdaq Global Select Market ticker **CHTR**.

All dollar amounts are USD millions unless stated otherwise. All linked sources were retrieved **2026-11-09 at 14:01 CST**. Probabilities and forward paths are disclosed judgments based on primary operating, financial, competitor, and regulatory evidence. Analyst questions, news, and forums were used only to identify topics. No market quote, consensus estimate, price target, or reverse DCF entered the outcome choices.

No research-stage fact required correction. The principal refinement is that Charter has now supplied enough pro forma Cox history to establish a combined-company starting point. That is more useful for weighing future paths than the research-stage actual TTM, which contained only six weeks of Cox operations.

The reproducible calculations are in `02-weigh-outcomes.ps1`. Decimal arithmetic passed its smoke test; probabilities sum exactly to **1.00**.

## Combined-company starting point

Charter’s pro forma presentation treats Cox as acquired from the beginning of each comparative period. Derived LTM figures are:

| Line | FY2025 | 9M26 | 9M25 | Pro forma LTM |
|---|---:|---:|---:|---:|
| Revenue | 67,359 | 49,720 | 50,615 | **66,464** |
| Adjusted EBITDA | 27,972 | 20,310 | 20,983 | **27,299** |
| D&A | 12,043 | 9,008 | 9,016 | **12,035** |
| Capex | 13,906 | 9,924 | 10,052 | **13,778** |

Derived ratios are a 41.073% adjusted EBITDA margin, D&A at 18.108% of revenue, and capex at 20.730%. Adjusted EBITDA adds back SBC, transition, restructuring, and similar items, so it is not owner cash. [Charter, *3Q26 Trending Schedule*, pp. 4–8](https://charter.gcs-web.com/static-files/57ea4452-6383-4d68-9f74-cb4b86bc3b8c); [Charter, *Third Quarter 2026 Results Presentation*, pp. 5, 15–17](https://ir.charter.com/static-files/f4e4ccc2-2287-4cd7-a50e-b0f99877568c).

### Customer trajectory

The combined company lost:

- 690,000 internet customers in 2024;
- 666,000 in 2025;
- 712,000 in the first nine months of 2026.

Annualizing the nine-month 2026 loss only as a pace indicator gives 949,333, or 2.77% of the September internet base. This is not adopted as a forecast.

At September 30, 2026, Charter had 34.314 million internet customers and 36.691 million customer relationships. Total relationship losses were 613,000 in 2024, 644,000 in 2025, and 771,000 in the first nine months of 2026. Monthly residential revenue per customer declined from $119.71 in Q3 2025 to $117.85 in Q3 2026; excluding the accounting allocation for included streaming applications, the decline was 0.1%. [Charter, *3Q26 Trending Schedule*, pp. 1–3](https://charter.gcs-web.com/static-files/57ea4452-6383-4d68-9f74-cb4b86bc3b8c).

The trajectory is therefore not merely a short post-pandemic fluctuation: Charter and Cox both lost internet customers throughout 2024–2026, and combined penetration declined as passings continued to grow.

### Countervailing evidence

The deterioration is not uniform across every product or cohort:

- Mobile lines increased by 2.245 million in 2024, 2.034 million in 2025, and 1.338 million in the first nine months of 2026.
- Pro forma mobile-service revenue grew 17.3% in Q3 2026.
- Q3 video losses improved to 77,000 from 121,000, although pro forma video revenue still fell 5.2% excluding the streaming-application allocation.
- Legacy Charter’s subsidized rural footprint added 48,000 relationships in Q3, had 622,000 relationships at September 30, and had reached 38.2% penetration.
- Cox internet losses reportedly fell to about half their pre-Spectrum-Day run rate shortly after new pricing launched, principally from better sales; management also said Cox churn remained about 10% higher than legacy Charter churn. This is promising but remains a short internally measured period rather than a demonstrated annual reversal.

[Charter, Q3 2026 release, operating results and rural section](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new); [Charter Q3 2026 call transcript, Cox discussion, lines 303–322](https://stockanalysis.com/stocks/chtr/transcripts/715107-q3-2026/).

## Investigation of the candidate mechanisms

### 1. End-to-end operating change could restore internet growth

Charter’s September 2024 customer commitment already introduced simpler pricing, up-to-three-year guarantees, faster base speeds, service credits, and converged discounts. Charter later reported a 16% reduction in billing calls and improved internal customer-satisfaction measures. Nevertheless, legacy Charter internet losses were 507,000 in 2024, 403,000 in 2025, and 448,000 in the first nine months of 2026. Offer and service changes alone therefore did not reverse the trajectory. [Charter, “Spectrum Announces Customer Commitment,” pricing and service sections](https://corporate.charter.com/newsroom/spectrum-announces-unprecedented-customer-commitment); [Charter, “One Year of Customer Commitment,” key results](https://corporate.charter.com/newsroom/spectrum-marks-one-year-of-industry-first-customer-commitment-accomplishments); [Charter, *3Q26 Trending Schedule*, p. 2](https://charter.gcs-web.com/static-files/57ea4452-6383-4d68-9f74-cb4b86bc3b8c).

Management now explicitly acknowledges that the prior view—that a better promotional offer would solve the problem—was wrong. The November 2026 operating model instead changes product proposition, sales channels, service-call causes, management layers, resource allocation, vendors, and pricing over customer tenure. Nick Jeffery became COO on September 1 after leading Frontier and Vodafone UK turnarounds. [Charter Q3 2026 call transcript, lines 398–417](https://stockanalysis.com/stocks/chtr/transcripts/715107-q3-2026/); [SEC, Charter February 2026 Form 8-K, Item 5.02](https://ir.charter.com/static-files/12cc5807-5574-45e4-b7ee-1a86ac436a88).

The mechanism is plausible because Charter already has the installed network, customer equipment, sales channel, mobile offering, and streaming bundles. It is not yet demonstrated because management provides no timing for a return to growth and prior pricing changes failed to achieve it. This mechanism is retained as **O1 Converged Revival**, not assumed as the central path.

### 2. Cost and capex reductions can preserve cash without customer growth

Management targets:

- More than $1 billion of Cox transaction synergies, nearly half expected by the first half of 2027 and 90% within 24 months.
- A separate $2 billion annualized operating-expense reduction within 18 months.
- 2027 capex, excluding transition capital, at or below $11 billion.
- Leverage of 3.5× within three years of the August 2026 closing.

The $3 billion gross savings target equals 4.514% of current pro forma revenue. Reducing $13,778 LTM capex to $11,000 would release another $2,778, or 4.180% of revenue. Together they are a gross 8.7% revenue lever before restructuring cost, taxes, reinvestment, service effects, customer erosion, or failure to realize the targets. The $11 billion capex level would still equal 16.55% of current revenue. [Charter Q3 2026 call transcript, lines 181–195](https://stockanalysis.com/stocks/chtr/transcripts/715107-q3-2026/); [SEC, Charter Q3 2026 Form 10-Q, MD&A pp. 21, 31–33](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).

There is historical support for cost offsets: pro forma 2025 revenue declined 1.2%, but adjusted EBITDA increased 0.6%, helped by lower programming expense. The contrary evidence is more recent: Q2 and Q3 2026 adjusted EBITDA declined 4.6% and 4.0%, respectively, as revenue losses and higher mobile-related costs overcame savings.

This produces a distinct path in which the installed network remains useful and owner cash survives, but internet demand does not genuinely recover. It is retained as **O2 Cash Harvest** and receives the highest probability.

### 3. Fiber and wireless substitution could erode cable density economics

The competitive build plans are funded, underway, and much larger than Charter’s current annual losses:

- AT&T reached 39.7 million fiber locations by September 2026 and targets more than 60 million by 2030. It added 442,000 fiber and 327,000 fixed-wireless customers in Q3. [AT&T, Q3 2026 results and outlook](https://about.att.com/story/2026/3q-earnings.html).
- Verizon expects more than 32 million fiber passings by year-end 2026 and targets 40–50 million over the medium term; it added 155,000 fiber and 159,000 FWA connections in Q3. [Verizon, Q3 2026 results, broadband section](https://www.verizon.com/about/news/verizon-delivers-another-record-breaking-quarter).
- T-Mobile raised its 2030 target to 15 million 5G broadband customers and 3–4 million fiber customers, with 12–15 million fiber passings. [T-Mobile, February 2026 Capital Markets Day update](https://www.t-mobile.com/news/business/t-mobile-capital-markets-day-update-feb-2026).
- The FCC found fixed-wireless and satellite subscriptions had grown from about 5.7 million in June 2022 to more than 12.5 million by December 2024. [FCC, *Charter/Cox Applications*, DA 26-211, ¶¶16–20](https://docs.fcc.gov/public/attachments/DA-26-211A1.pdf).

Not all announced locations overlap Charter, and competitor targets are not guaranteed. But they identify a persistent causal mechanism: each overbuilt or wireless-served location can reduce the customer density over which Charter spreads its local fixed network, service, and upgrade costs.

The downside is not that cable suddenly becomes technically unusable. Charter’s network still offers gigabit service throughout the footprint, and management reports that 87% of Spectrum Mobile traffic is offloaded to Charter’s network. The risk is a gradual reduction in penetration and pricing power that fixed costs cannot fully follow. This is retained as **O3 Access Erosion**.

### 4. Mobile is a retention and cost mechanism, not yet a replacement business

Charter has 13.452 million mobile lines, and mobile growth is material. Its 45 million wireless access points, in-home Wi-Fi, 87% offload claim, and selective CBRS deployment create an economic mechanism beyond simple resale. Management expects CBRS deployment in about 50 markets by year-end 2026, paced according to usage and returns. [Charter, *Q3 2026 Results Presentation*, p. 7](https://ir.charter.com/static-files/f4e4ccc2-2287-4cd7-a50e-b0f99877568c); [Charter Q3 call transcript, lines 303–322](https://stockanalysis.com/stocks/chtr/transcripts/715107-q3-2026/).

Contrary evidence:

- Charter does not disclose mobile contribution margin, wholesale cost, offload savings, acquisition cost, or customer-level churn improvement.
- Q3 other cost of revenue rose 15%, principally from mobile devices, direct mobile cost, and advertising cost.
- Mobile remains dependent on third-party radio networks. Charter’s T-Mobile agreement initially covers business mobile, while consumer service remains principally tied to Verizon.
- Mobile is principally sold to internet customers, so it cannot indefinitely offset a shrinking internet acquisition funnel.

Mobile therefore conditions O1 and O2. It does not support a separate “wireless transformation” outcome.

### 5. Video can improve retention but does not become a separate growth engine

Spectrum now includes up to about $132 per month of stated retail streaming-app value with some video packages, including Disney+, Hulu, ESPN, HBO Max, Paramount+, Peacock, AMC+, and others. Video losses have slowed substantially. [Charter, Q3 2026 release, Seamless Entertainment section](https://corporate.charter.com/newsroom/charter-announces-third-quarter-2026-results-and-launches-new-operating-model).

However, Q3 pro forma video revenue declined 9.8%, or 5.2% excluding the streaming allocation, and the five-year product history remains downward. Video can lower internet churn and reduce the rate of video decline; the evidence does not support a distinct video-led outcome. It is a condition within O1 and O2.

### 6. Rural and B2B expansion are useful but not large enough to define the company path

The subsidized rural cohort is growing, with 38.2% penetration and Q3 revenue of $260 million, but remains small compared with $66.5 billion of pro forma revenue. Commercial revenue grew only 0.3% in Q3; legacy Cox commercial revenue declined 1.1%. Management identifies potential to apply Cox hospitality, managed IT, Segra, and RapidScale capabilities to Charter markets, but no backlog, contract value, or quantified growth target is disclosed. [Charter, *3Q26 Trending Schedule*, pp. 4 and 7](https://charter.gcs-web.com/static-files/57ea4452-6383-4d68-9f74-cb4b86bc3b8c); [Charter Q3 call transcript, lines 338–356](https://stockanalysis.com/stocks/chtr/transcripts/715107-q3-2026/).

Rural and B2B success strengthen O1 or cushion O2. Failure contributes to O3. Neither is retained separately.

### 7. Cox integration can amplify any operating path

The transaction creates scale, underpenetrated Cox mobile/video markets, and more than $1 billion of targeted cost synergy. It also adds:

- $11.8 billion face value of assumed Cox debt;
- a $6 billion preferred claim paying 6.875%;
- system-disentanglement and integration work;
- mixed control environments;
- a Cox internet base whose churn remained higher than legacy Charter’s immediately after closing.

[SEC, Charter Q3 2026 Form 10-Q, Notes 2 and 15 and Item 4](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).

Integration is cross-cutting: success supports O1/O2; partial failure supports O3; severe failure combined with refinancing stress can produce O4. It is not a separate outcome because integration success or failure matters through those operating and financing mechanisms.

### 8. Refinancing failure must remain separate from operating impairment

Charter had $108.574 billion of debt principal, $5.8 billion run-rate annual cash interest, 3.93× reported net leverage, and $2.4 billion undrawn credit availability plus $573 million cash. Maturities from 2029–2031 total $33.154 billion, 1.214× current pro forma LTM adjusted EBITDA. [Charter, *3Q26 Debt Schedules*, pp. 6–8](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318).

Evidence against a near-term break is substantial:

- 92% of debt matures after 2028;
- 87% is fixed-rate;
- weighted average life is 11.1 years;
- current interest coverage is 4.7×;
- Charter issued $4.75 billion of long-dated secured notes in August 2026;
- it completed a $5.5 billion exchange that reduced principal by about $1.5 billion;
- management says most near-term free cash flow will be directed to debt reduction.

[Charter, *Q3 2026 Results Presentation*, p. 16](https://ir.charter.com/static-files/f4e4ccc2-2287-4cd7-a50e-b0f99877568c); [SEC, Charter Q3 2026 Form 10-Q, Liquidity and Capital Resources pp. 31–33](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).

A credit break is therefore low probability, but it cannot be embedded merely as the severe end of O3. If refinancing fails, covenants cross-default, or creditors take control, the equity mechanism and valuation method change. It is retained as **O4 Credit Break**.

## Candidate disposition

| Candidate mechanism | Supporting evidence | Contrary evidence | Decision |
|---|---|---|---|
| End-to-end customer recovery | Early Cox sales improvement; mobile/video attachment; rural growth; new COO and operating model | Two years of combined losses; prior pricing reform did not restore growth; no recovery timetable | Retain as O1 |
| Cost/capex harvest despite attrition | $3bn gross savings targets; capex indicated at or below $11bn; 2025 EBITDA resilience | Q2/Q3 2026 EBITDA declines; service and revenue risk from cuts | Retain as O2 |
| Structural fiber/FWA/satellite substitution | Competitor funded build targets and current net additions; Charter penetration decline | Cable retains performance, density, and upgrade advantages | Retain as O3 |
| Default or restructuring | $108.6bn debt; $5.8bn interest; $33.2bn 2029–31 maturities | Long duration, fixed rates, liquidity, current refinancing access | Retain separately as O4 |
| Video renaissance | Slower losses and included streaming apps | Revenue and customer base still decline | Merge into O1/O2 |
| Mobile replacement of broadband economics | 13.5m lines, 17.3% service growth, 87% offload | Economics undisclosed; MVNO dependence; requires internet funnel | Merge into O1/O2/O3 |
| Rural-led corporate growth | Positive additions and 38.2% penetration | Still small and capex intensive | Condition O1/O2 |
| B2B breakout | Cox hospitality/managed-service capabilities | Q3 commercial growth only 0.3%; no quantified backlog | Condition O1 |
| Cox-specific success/failure | Synergy and penetration opportunities; integration risk | Operates through customer, cost, and financing mechanisms | Conditions all outcomes |
| Regulatory, cyber, recession, or natural-disaster shock | Could affect service, subsidy, cost, or liquidity | Cross-cutting rather than a distinct business mechanism | Assign by resulting outcome under the partition rule |
| Further cable consolidation | News speculation exists | No announced transaction or primary evidence of a pending deal | Rejected |
| Federal net-neutrality change as a standalone future | Federal Title II order was vacated | Does not by itself determine demand, margins, or solvency; state regimes remain | Regulatory condition, not outcome |

## Outcome economics and owner-cash sizing

The owner-cash margin is:

`normalized net income attributable to economic common claims + D&A − capex − working-capital investment − other reinvestment + net borrowing`

SBC remains an expense. For consistency with the 177.382 million fully diluted denominator, the later model must construct net income as if exchangeable common units and the Cox preferred were converted. If the preferred instead remains a separate claim, its cash distribution must remain in the numerator and its conversion shares must leave the denominator. It cannot be counted both ways.

The following are path-sizing judgments, not DCF forecasts:

| Outcome | Period | Normalized NI margin | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Point owner-cash margin | Working range |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 Converged Revival | P5 | 8.5% | 16.5% | 15.0% | 0.5% | 0.5% | (2.0%) | **7.0%** | 6–9% |
| O1 Converged Revival | P10 | 9.5% | 15.5% | 14.5% | 0.5% | 0.5% | (0.5%) | **9.0%** | 8–11% |
| O2 Cash Harvest | P5 | 6.5% | 17.0% | 15.0% | 0.5% | 0.3% | (2.0%) | **5.7%** | 4–7% |
| O2 Cash Harvest | P10 | 5.5% | 16.5% | 14.5% | 0.5% | 0.5% | (1.0%) | **5.5%** | 3–6% |
| O3 Access Erosion | P5 | 2.0% | 18.0% | 16.5% | 0.5% | 0.5% | (1.0%) | **1.5%** | 0–3% |
| O3 Access Erosion | P10 | 0.0% | 19.0% | 17.0% | 0.5% | 0.5% | 0.0% | **1.0%** | (2%)–2% |
| O4 Credit Break | Before event | (2.0%) | 20.0% | 15.0% | 1.0% | 1.0% | (5.0%) | **(4.0%)** | Below 0% |

Financing assumptions:

- **O1:** Most free cash is initially used for debt reduction; net borrowing is negative through approximately P3–P5. Refinancing remains available and becomes routine after leverage reaches roughly 3.5×.
- **O2:** Debt is reduced more slowly but enough to refinance maturities. Share repurchases remain subordinate to refinancing and required investment.
- **O3:** Discretionary repurchases cease. The company can refinance, but at higher coupons and with little capacity for net new debt; leverage stays elevated because EBITDA declines.
- **O4:** Replacement financing is unavailable or conditional on creditor control. Negative net borrowing reflects forced repayment, collateral leakage, or inability to roll maturities. Post-restructuring owner cash belongs to newly allocated claims and is not comparable with pre-event CHTR equity.

## Probability judgments

### O1 Converged Revival — 24%

Supporting evidence:

- Cox sales improved promptly after Spectrum pricing and packaging launched.
- Mobile remains a strong acquisition and retention product.
- Video losses have slowed materially.
- Rural cohorts are adding relationships.
- The new strategy is broader than the prior promotional reset.
- Cost savings can fund more competitive pricing or service without necessarily sacrificing EBITDA.

Contrary evidence:

- Combined internet losses persisted in every quarter shown since early 2024.
- Nine-month 2026 losses are running faster than either full-year 2024 or 2025.
- The 2024 customer commitment improved some service metrics but did not restore growth.
- Management explicitly refuses to give a growth timetable.
- Fiber and FWA competitors have funded multi-year build programs.

A 24% probability recognizes a genuine mechanism and early Cox evidence without treating a few weeks of sales improvement as a durable reversal.

### O2 Cash Harvest — 49%

Supporting evidence:

- The local network remains installed and economically useful even with moderate customer attrition.
- Charter produced broadly stable pro forma EBITDA in 2025 despite declining revenue.
- Gross savings and capex step-down opportunities are large relative to revenue.
- Rural construction and network-evolution spending should decline from current elevated levels.
- Video programming costs fall as video customers leave.
- Long-dated fixed-rate debt gives management time to harvest cash and deleverage.

Contrary evidence:

- Customer and internet losses are accelerating rather than stabilizing.
- Q2 and Q3 2026 EBITDA declined.
- Cost reduction can damage service, sales, or network quality.
- Some mobile growth carries device, wholesale, and acquisition costs.
- Cox integration adds execution expense and complexity.

This is the highest-probability path because Charter need not restore customer growth for its installed network to generate substantial cash. It does, however, require the cost and capex response to remain ahead of customer and pricing erosion.

### O3 Access Erosion — 22%

Supporting evidence:

- Two years of combined internet losses and declining penetration are already observable.
- AT&T, Verizon, and T-Mobile are expanding fiber and FWA simultaneously.
- Cox entered the merger with worse churn and customer-loss performance.
- Charter recorded a franchise impairment using lower projected customer and revenue assumptions.
- Fixed network and service costs cannot decline proportionally with every lost customer.

Contrary evidence:

- Current annualized internet losses are still under 3% of the base.
- Cable retains a sunk-network cost advantage in locations without economic overbuild.
- Charter can upgrade HFC without rebuilding every drop.
- Mobile, video, rural, and B2B provide retention and revenue offsets.
- The cost base and capex program have meaningful flexibility.

This outcome excludes default. It represents a financed but economically impaired operator.

### O4 Credit Break — 5%

Supporting evidence:

- Debt principal is $108.6 billion and current annual cash interest is about $5.8 billion.
- The 2029–2031 maturity total is $33.2 billion.
- Cox increased debt and added a preferred cash claim.
- A sufficiently deep O3 trajectory could close refinancing markets or trigger covenant problems.

Contrary evidence:

- Near-term maturities are modest.
- Most debt is fixed-rate and long-dated.
- Charter recently issued and exchanged long-term secured debt.
- Current interest coverage is 4.7×.
- The company has positive operating cash, revolver capacity, and material capex flexibility.
- Management is directing most near-term free cash toward debt reduction.

Five percent is an unconditional ten-year judgment, not a rating-implied frequency.

Conditional on avoiding O4, the operating-path probabilities are:

- O1: **25.263%**
- O2: **51.579%**
- O3: **23.158%**

These are explanatory conditional branches; the reported outcome probabilities remain unconditional.

## Partition rule

The ten forecast periods are twelve-month periods measured from the valuation date:

- P1: November 9, 2026 to November 9, 2027
- P2 ends November 9, 2028
- P3 ends November 9, 2029
- P4 ends November 9, 2030
- P5 ends November 9, 2031
- P6–P9 end on the corresponding November anniversary
- P10 ends November 9, 2036

Each annual test uses the latest company-reported trailing-twelve-month period ending no more than 60 days before the anniversary. If reporting definitions change, Charter’s restated comparable series is used.

Apply the following tests in order:

1. **Credit-break test — O4 first.** Assign O4 if, at any time through P10, Charter or a material operating borrower has an uncured payment default, bankruptcy filing, creditor-imposed debt-for-equity recapitalization, distressed exchange undertaken because ordinary refinancing is unavailable, covenant cross-default, going-concern qualification, or forced asset/equity sale required to cure inability to meet debt obligations. A macro, cyber, regulatory, or natural-disaster shock goes to O4 only if it causes one of these events.

2. **Converged-revival test — O1.** If O4 has not occurred, assign O1 only if all three conditions hold:

   - By P5, Charter has reported nonnegative combined internet net additions for two consecutive P-periods.
   - At P10, combined internet customers are at least the P5 level, and at least two of P8–P10 have nonnegative internet net additions.
   - Average normalized owner-cash margin in P8–P10 is at least 6%, with no one of those periods below 4%.

3. **Access-erosion test — O3.** If neither O4 nor O1 applies, assign O3 when any of these observable tests is met:

   - Combined internet customers are at or below **29.167 million** at P5—15% below the September 2026 base—or at or below **27.451 million** at P10—20% below the base—and nominal connectivity revenue per passing has also declined for three consecutive P-periods; or
   - Owner-cash margin is 2% or lower for two consecutive periods from P4 onward; or
   - At P10, normalized net income attributable to the economic common claims is nonpositive and net leverage exceeds 4.5×.

   An operating shock that creates sustained impairment without a credit event is assigned here.

4. **Residual test — O2.** Every future not assigned to O4, O1, or O3 is O2. This includes moderate customer erosion, partial strategy success, temporary recession or disruption, slower savings, and futures where cash remains material but the durable customer-growth tests are not met.

Overlap and coverage tests:

- O4 can economically follow any earlier path, but its first-priority rule makes it exclusive.
- A future can have severe early losses and later recover; if it ultimately satisfies all O1 durability and cash tests, O1 takes priority over O3.
- O3 is tested only after O1 fails, so O1 and O3 cannot overlap in final assignment.
- O2 is defined as the residual and therefore cannot overlap any preceding outcome.
- Every possible future either has a credit event or does not; every no-credit future either passes O1, passes O3 after failing O1, or falls to O2. The four outcomes are therefore jointly exhaustive.

### Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | Converged Revival | P1–P2: Cox integration, new sales/service model, mobile/video attachment, and cost changes narrow internet losses; capex steps down. P3–P5: internet additions turn nonnegative, rural/B2B add growth, pricing holds, and leverage approaches 3.5×. P6–P10: installed network, offload, and distribution moats support modest customer/revenue growth; owner-cash margin 6–9% around P5 and 8–11% around P10. Financing remains available, with negative net borrowing during deleveraging and near-neutral borrowing later. | **24%** | Early Cox sales response, mobile/video improvement, and rural growth support the mechanism; persistent 2024–2026 internet losses, failed prior offer changes, and funded competitor builds keep it below the central case. | Provisional after two consecutive nonnegative periods by **P5, Nov. 9, 2031**; final after the persistence and cash tests at **P10, Nov. 9, 2036** |
| O2 | Cash Harvest | Internet customers continue declining moderately and never pass O1’s durable-revival test. Mobile, B2B, pricing, programming reductions, Cox synergies, organizational savings, and lower rural/network capex offset enough erosion to keep owner cash material. Revenue is roughly flat to modestly declining; owner-cash margin is 4–7% around P5 and 3–6% around P10. Debt is refinanced and gradually reduced; share repurchases remain secondary. | **49%** | It requires neither a customer turnaround nor a collapse. The installed local network and large gross cost/capex levers support it, while recent EBITDA declines prevent treating the savings as certain. | Final residual classification at **P10, Nov. 9, 2036**; increasingly observable after the savings deadline in P2 and leverage deadline in P3 |
| O3 | Access Erosion | Fiber, FWA, satellite, pricing pressure, or integration/service problems reduce internet density faster than costs can follow. Mobile and video cannot replace broadband economics; savings are partly consumed by retention, service, and network investment. Owner-cash margin falls toward 0–3% around P5 and (2%)–2% around P10. Charter remains financed but at higher cost, stops discretionary repurchases, and carries elevated leverage. | **22%** | Persistent losses, declining penetration, competitor build commitments, and the franchise impairment support it. Current losses remain a small percentage of the base, the network moat persists locally, and cost flexibility argues against making it central. | First provisionally observable when an O3 threshold is met from **P4 onward**; final at **P10**, provided no later O4 event supersedes it |
| O4 | Credit Break | Operating deterioration, integration failure, a severe cross-cutting shock, or closed refinancing markets leave Charter unable to roll or service debt. Owner cash is negative before the event; refinancing is unavailable or conditional on creditor control. A default, distressed exchange, bankruptcy, debt-for-equity recapitalization, or forced cure rewrites the common claim. | **5%** | Debt and 2029–2031 maturities make the mechanism possible; long duration, fixed rates, liquidity, current coverage, recent issuance, and capex flexibility keep the probability low. | Immediately upon the first qualifying credit event, no later than **P10, Nov. 9, 2036** |

### Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Price/volume tradeoff and maintaining ARPU while restoring customers | Morgan Stanley Q3 call question | Charter seeks higher connects and lower churn while maintaining revenue per customer, but supplies no detailed offer or timetable. [Q3 call, lines 205–220](https://stockanalysis.com/stocks/chtr/transcripts/715107-q3-2026/); [Q3 10-Q, MD&A pp. 21–22](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) | **Drives O1/O2/O3.** Recovery requires both volume and acceptable economics; discount-led volume without owner cash does not pass O1. |
| Debt reduction versus share repurchases | MoffettNathanson Q3 call question | Management says most near-term free cash will reduce debt, targets 3.5× in three years, but may repurchase some shares. [Q3 10-Q, Liquidity pp. 31–33](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) | **Conditions O2 and O4.** Aggressive repurchases that delay deleveraging increase O4 risk; efficient debt reduction supports O2/O1. |
| Timing of growth and how much cost saving reaches EBITDA | New Street Research Q3 question | Management gives no growth date; the $2bn savings target is 18 months and intended principally to reach EBITDA/FCF. [Q3 call, lines 277–294](https://stockanalysis.com/stocks/chtr/transcripts/715107-q3-2026/); [Q3 presentation p. 3](https://ir.charter.com/static-files/f4e4ccc2-2287-4cd7-a50e-b0f99877568c) | **Drives O1/O2/O3.** Absence of a growth timetable limits O1 probability; savings support O2 but are not assumed in full. |
| Cox customer-loss improvement | JPMorgan Q3 question and management announcement | Cox’s loss run rate reportedly halved after September 16 pricing, mostly through sales, while churn remained about 10% above legacy Charter. [Q3 call, lines 303–322](https://stockanalysis.com/stocks/chtr/transcripts/715107-q3-2026/) | **Conditions O1/O2.** Retained as early evidence, not a settled trend. |
| CBRS and owned wireless infrastructure | JPMorgan Q3 question | Charter plans roughly 50 markets by year-end, deploys on an ROI/usage basis, and says Cox did not accelerate the plan. [Q3 call, lines 309–322](https://stockanalysis.com/stocks/chtr/transcripts/715107-q3-2026/) | **Conditions O1/O2; rejected as standalone.** It can improve mobile cost but is not a national owned-radio transformation. |
| LEO satellite risk | UBS Q3 question | Management reports minimal current effect but higher satellite penetration in new rural areas; FCC documents rapid satellite/FWA growth. [FCC DA 26-211 ¶¶16–20](https://docs.fcc.gov/public/attachments/DA-26-211A1.pdf) | **Conditions O3.** It becomes decisive only through customer, revenue, and owner-cash erosion. |
| Cox B2B and hospitality cross-sell | UBS Q3 question | Cox has hospitality, Segra, RapidScale, and managed-service capabilities; Q3 commercial revenue grew 0.3% while Cox business revenue declined 1.1%. [Charter Q3 release, commercial revenue section](https://ir.charter.com/news-releases/news-release-details/charter-announces-third-quarter-2026-results-and-launches-new) | **Conditions O1/O2.** Evidence is insufficient for an independent B2B outcome. |
| Mobile/video attachment as market-equilibrium mechanism | Citi Q3 question | Charter says attachment reduces churn; mobile lines grew 508,000 and video losses improved to 77,000, but internet losses remained 233,000. [Q3 trending schedule pp. 1–3](https://charter.gcs-web.com/static-files/57ea4452-6383-4d68-9f74-cb4b86bc3b8c) | **Drives O1 versus O2/O3.** The decisive evidence is future internet retention, not mobile lines alone. |
| Whether the new strategy is genuinely different from Spectrum One and prior pricing changes | Wells Fargo Q3 question | Management concedes prior offer changes did not alter the trajectory and describes an end-to-end sales, service, pricing, and organizational redesign. [Q3 call, lines 394–417](https://stockanalysis.com/stocks/chtr/transcripts/715107-q3-2026/) | **Drives O1/O2/O3.** This supports an O1 mechanism but the admission and prior failure reduce its probability. |
| $2bn transformation plus $1bn-plus Cox synergies | Management announcement | Savings are targeted over 18–24 months; filings warn they may not be achieved in amount or timing. [Q3 10-Q, MD&A pp. 21–22](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) | **Drives O1/O2/O3.** Full realization supports O1/O2; service damage or failure supports O3. |
| Capex decline and “free cash flow explosion” | Management call and investor presentation | Pro forma LTM capex is $13.8bn; management indicates 2027 at or below $11bn, while network evolution continues. [Q3 presentation pp. 16–17](https://ir.charter.com/static-files/f4e4ccc2-2287-4cd7-a50e-b0f99877568c); [Q3 call, lines 185–195](https://stockanalysis.com/stocks/chtr/transcripts/715107-q3-2026/) | **Conditions O1/O2/O4.** The step-down is incorporated, but not assumed costless or permanent. |
| Fiber/FWA build acceleration | Competitor announcements and industry news | AT&T targets 60m-plus fiber locations; Verizon 40–50m; T-Mobile 15m FWA customers plus 3–4m fiber by 2030. [AT&T](https://about.att.com/story/2026/3q-earnings.html); [Verizon](https://www.verizon.com/about/news/verizon-delivers-another-record-breaking-quarter); [T-Mobile](https://www.t-mobile.com/news/business/t-mobile-capital-markets-day-update-feb-2026) | **Drives O3 and conditions O1/O2.** The primary plans verify sustained entry, though overlap with Charter must be observed locally. |
| Seamless Entertainment and included streaming apps | Management announcements and trade discussion | Charter includes major streaming apps; video losses slowed, but video revenue still declined. [Charter Q3 release, video section](https://corporate.charter.com/newsroom/charter-announces-third-quarter-2026-results-and-launches-new-operating-model) | **Conditions O1/O2; standalone outcome rejected.** It is principally a retention tool. |
| COO and CFO changes during integration | Management/SEC announcements | Nick Jeffery began as COO September 1; Kevin Howard is interim CFO after Jessica Fischer’s departure. [SEC, COO Form 8-K](https://ir.charter.com/static-files/12cc5807-5574-45e4-b7ee-1a86ac436a88); [Charter CFO transition release](https://www.sec.gov/Archives/edgar/data/1091667/000114036126035084/ef20081340_ex99-1.htm) | **Conditions O1/O2/O3.** New leadership enables change but adds execution and continuity risk. |
| FCC transaction commitments and customer-service onshoring | Regulator and company announcement | FCC approval includes supported-location, upgrade, and customer-service commitments; no general data-cap condition was imposed. [FCC DA 26-211, conditions and ¶¶16–25](https://docs.fcc.gov/public/attachments/DA-26-211A1.pdf) | **Conditions all operating outcomes.** Compliance can constrain cost choices but does not independently define the future. |
| Further Charter/Comcast consolidation | News speculation | Charter’s filings disclose no pending Comcast transaction; Cox and Liberty closed only in August 2026. [Charter Q3 10-Q, Notes 2–3](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) | **Rejected.** No primary evidence supports including another transaction in an outcome. |