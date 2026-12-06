# Charter Communications, Inc. — Weigh stage

**Evidence cutoff:** November 14, 2026, 22:40 CST.

## Conclusion

Five causally distinct outcomes remain after investigating Charter’s customer trajectory, Cox integration, cost program, network investment, competitive buildouts and financing:

| ID | Outcome | Probability |
|---|---|---:|
| O1 | Convergence recovery | 23% |
| O2 | Managed runoff | 42% |
| O3 | Costly defense | 20% |
| O4 | Network displacement | 12% |
| O5 | Debt restructuring | 3% |
|  | **Total** | **100%** |

The center of the distribution is not a return to growth. It is a durable network experiencing modest customer erosion while Cox synergies, lower construction spending, programming savings and mobile attachment preserve cash generation. A genuine recovery remains material because Cox’s early sales response, rural additions, mobile growth and the identifiable cost/capex reductions are real. The principal adverse alternative is not immediate technological obsolescence; it is that Charter must sacrifice price, margin and capital efficiency to defend the connectivity base.

Debt restructuring is separate from operating displacement. Charter presently has enough EBITDA, liquidity, staggered maturities and capital-market access that restructuring is unlikely, but the combination of $108.6 billion of debt, a large 2030 maturity concentration and declining operating cash could create that outcome if network displacement becomes sufficiently severe.

No market quote, analyst estimate, price target, consensus forecast, merger valuation or reverse DCF entered these probabilities.

### Figure classification

- **S** — sourced fact.
- **D** — reproduced calculation from sourced facts or stated judgments.
- **J** — subjective outcome assumption or probability.

The probability sum and owner-cash midpoint calculations are reproduced in [02-weigh-outcome-margins.ps1](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261115T041727Z-2ade/workings/02-weigh-outcome-margins.ps1). The script’s probability sum is exactly `1.0000000000`.

---

# Starting point and owner-cash convention

## Pro forma operating starting point

The statutory TTM contains only approximately six weeks of Cox. Outcome economics therefore start from Charter’s separate pro forma combined-company disclosures, while retaining the research stage’s statutory owner-cash bridge as a cross-check.

| Starting observation | Amount | Ratio to $66.5bn pro forma revenue | Type |
|---|---:|---:|---|
| Pro forma LTM revenue | approximately 66,500 | 100.00% | S |
| Pro forma LTM adjusted EBITDA | 27,299 | 41.05% | S/D |
| Pro forma LTM interest expense | 6,032 | 9.07% | S/D |
| Pro forma LTM SBC | 661 | 0.99% | S/D |
| 2026 pro forma capex guidance | approximately 13,000 | 19.55% | S/D |
| 2027 capex ceiling, excluding transition capex | at or below 11,000 | 16.54% | S/D |
| Annual Cox preferred cash dividend | 412.5 | 0.62% | D |
| Actual TTM owner cash before Cox purchase | 2,102 | 3.78% of actual TTM revenue | D |
| Actual TTM owner cash after Cox purchase | (2,056) | (3.69)% of actual TTM revenue | D |

The Cox preferred dividend is `$6.0bn × 6.875% = $412.5m`. It is cumulative if suspended. [W1, W2]

### Numerator/share-count refinement

The research stage correctly identified 177.382 million fully diluted shares and common-equivalent units, but the reported net-income starting line was net income attributable only to Charter shareholders. Those figures must not be combined directly. If the model uses the fully as-converted share count, it must also restore the earnings and cash attributable to exchangeable common noncontrolling interests, while deducting the Cox preferred claim exactly once. Alternatively, it can retain the parent-attributable numerator and use only the corresponding parent share count.

The outcome margins below use an **as-converted common-equivalent economic basis** so the eventual model can use the fully diluted count consistently.

## Owner-cash calculation

Because adjusted EBITDA adds SBC and excludes financing and capital investment, the outcome bridge is:

```text
Normalized common-equivalent net income + D&A
  = Adjusted EBITDA
  - SBC
  - normalized cash interest
  - normalized cash tax
  - recurring other items and preferred claims

Owner cash
  = the amount above
  - capex
  - working-capital investment
  - other identified reinvestment
  + net borrowing
```

Net borrowing is negative when debt is repaid. No new acquisition reinvestment is assumed in O1–O4. An acquisition would have to be deducted separately rather than hidden in normalization.

### Reproduced midpoint economics

All entries are percentages of revenue. These are sizing judgments for the later model, not forecasts or fair values.

| Outcome | EBITDA | SBC | Cash interest | Cash tax | Capex | WC investment | Other reinvestment | Preferred claim | Net borrowing | Owner-cash margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 Convergence recovery | 44.0% | (1.0)% | (7.2)% | (3.5)% | (15.0)% | (0.3)% | (0.2)% | (0.7)% | (1.5)% | **14.6% D** |
| O2 Managed runoff | 41.0% | (1.0)% | (8.0)% | (2.8)% | (16.5)% | — | (0.2)% | (0.7)% | (1.5)% | **10.3% D** |
| O3 Costly defense | 37.0% | (1.0)% | (8.5)% | (1.5)% | (19.0)% | — | (0.4)% | (0.7)% | (0.5)% | **5.4% D** |
| O4 Network displacement | 32.0% | (0.8)% | (10.0)% | (0.5)% | (18.0)% | 0.5% release | (0.2)% | (0.7)% | (1.0)% | **1.3% D** |
| O5 Debt restructuring | 28.0% | (0.5)% | — | — | (17.0)% | 1.0% release | (0.2)% | (0.7)% | — | **(1.4)% D before restructuring costs** |

The outcome descriptions give ranges around these midpoints. Cash tax rises in successful outcomes because taxable income improves; it falls in the downside outcomes because operating and interest deductions absorb taxable income. The model should independently schedule tax attributes rather than apply these margin assumptions mechanically.

---

# Candidate-outcome investigation

## Retained and merged candidates

| Candidate mechanism | Decision |
|---|---|
| Cox integration, improved go-to-market and mobile/video convergence restore broadband growth | Retained as O1 |
| Broadband units decline modestly but network economics, cost removal and lower capex preserve cash | Retained as O2 |
| Charter arrests larger unit losses only through price concessions, promotions and continued reinvestment | Retained as O3 |
| Fiber, FWA and possibly satellite materially weaken cable’s local scale and pricing advantage | Retained as O4 |
| Operating decline plus refinancing pressure forces an exchange, recapitalization or bankruptcy process | Retained separately as O5 |
| Cox integration failure | Condition inside O3–O5, not a separate outcome; integration failure produces its value effect through cost, customer, capex and financing deterioration |
| Mobile becomes an independent second engine | Condition inside O1/O2, not a separate outcome; mobile remains tied to Internet relationships and wholesale network access |
| Cox business-services breakout | Condition inside O1; commercial revenue currently grew only 0.3% pro forma and management says expansion will take time |
| Capex “cliff” | Condition in O1/O2 rather than an outcome; the official evidence supports approximately $13bn in 2026 and at most $11bn in 2027, not an independently sourced $8bn steady state |
| Satellite shock | Condition in O4; current Charter evidence says impact is minimal, although new rural territories show higher satellite penetration |
| Cyber, recession, rate or regulatory shock | Cross-cutting conditions inside outcomes, not standalone outcomes |
| Charter–Comcast merger | Rejected: news speculation exists, but no primary announcement, agreement or pending regulatory filing supports it |

---

# Evidence by decisive mechanism

## Broadband demand and competition

Q3 2026 pro forma results were unambiguously weak:

- Total Internet customers fell by **233,000** in the quarter and **2.5% year over year**.
- Legacy Charter lost 156,000 Internet customers versus 109,000 one year earlier.
- Legacy Cox lost 77,000 Internet customers despite being roughly one-fifth the size of legacy Charter.
- Pro forma Internet revenue fell **3.7%**, residential revenue fell **4.1%**, total revenue fell **1.5%**, and adjusted EBITDA fell **4.0%**, or 3.0% excluding transition expense.
- Residential revenue per relationship fell 1.6%; excluding the streaming-app accounting allocation, it was approximately flat. [W1, W3]

The deterioration was driven principally by lower connects rather than a sudden legacy Charter churn spike. Management said legacy Charter churn was essentially flat, but connects were pressured by expanded fixed wireless, lower sales to lower-income consumers, mobile substitution, fiber overlap and aggressive competitor promotions. This supports O2 and O3 more than an abrupt collapse.

Competitor construction is not merely a narrative:

- AT&T reached more than 39 million fiber locations and added 442,000 fiber plus 327,000 fixed-wireless connections in Q3 2026. It continues to target more than 60 million fiber locations by 2030. [W7]
- T-Mobile’s stated plan is 12 million fixed-wireless customers by 2028 and at least 12–15 million fiber passings by 2030. [W8]
- Verizon’s plan calls for 8–9 million fixed-wireless customers by 2028 and more than 30 million combined fiber passings by then. It added 314,000 broadband connections in Q3 2026. [W9]

These commitments make “fiber overbuild soon stops” unsuitable as a central factual premise. However, they do not show that every Charter passing will receive a capacity-unconstrained alternative, nor that FWA can economically serve all high-usage households. Charter continues to report rural additions and believes its upstream speed, latency and ease of installation remain superior to satellite.

## Cox integration and go-to-market reset

Charter launched Spectrum pricing and packaging across more than 11 million former Cox homes and businesses on September 16, 2026. Management said that within the short post-launch period:

- Cox’s Internet-loss run rate had been cut approximately in half.
- The improvement came mainly from higher sales.
- Cox churn remained approximately 10% above legacy Charter.
- Cox monthly mobile additions had approximately tripled.
- Video customers grew slightly in October. [W3]

This is direct favorable evidence for O1, but it covers only several weeks following a major launch and may include an initial promotional burst. It does not yet establish annual retention, pricing or contribution margin.

The integration also carries explicit filed risks: system and control integration, loss of key employees or customers, unexpected capex, billing and technology conversion, cultural differences and management distraction. Charter states it cannot assure the amount or timing of expected synergies. [W2, “Risks Related to the Integration of the Cox Transactions”]

New COO Nick Jeffery began on September 1, 2026 and leads marketing, sales, field operations and customer operations. His mandate directly connects management execution to O1 and O3, but his prior turnaround record is not itself evidence that Charter’s reset will succeed. [W6]

## Cost removal and capex

Management identified more than $1 billion of annual Cox transaction synergies:

- Nearly half the run-rate target is expected during the first half of 2027.
- Approximately 90% is expected within 24 months.

A separate $2 billion annualized cost-reduction plan is targeted over 18 months. Charter says it will come primarily from eliminating projects that do not contribute to Internet growth, reducing management layers and concentrating vendor spending. Management says its objective is for those savings to reach EBITDA and free cash flow, while acknowledging no assurance that they will be achieved. [W2, W3]

The capex reduction has more direct support:

- Pro forma Q3 capex fell to $3.235 billion from $3.642 billion.
- Subsidized rural line-extension spending declined.
- Full-year 2026 pro forma capex guidance is approximately $13 billion.
- Management expects 2027 capex, excluding transition capex, at or below $11 billion.

The reduction is not a demonstrated permanent $8 billion maintenance level. Upgrade/rebuild spending was still increasing, customer-premise equipment remains material, and the combined network requires transition and system-integration capital. This distinction drives the split between O1/O2 and O3/O4.

## Mobile, CBRS and video

Mobile provides genuine demand diversification:

- Pro forma mobile lines grew **15.4% year over year**.
- Charter added 508,000 pro forma lines in Q3.
- Mobile service revenue rose 17.3%.
- Video losses narrowed to 77,000 pro forma from 121,000, with legacy Charter losses approximately half the prior-year amount. [W1]

But other mobile costs grew as the line base expanded. Charter does not disclose product contribution margin or wholesale-network cost, so mobile line growth cannot be translated directly into owner cash.

Management says CBRS deployment has attractive current ROI and expects approximately 50 markets by the end of 2026. Cox did not accelerate the deployment schedule, and management is pacing investment according to actual traffic and customer density. That evidence supports CBRS as a margin condition inside O1/O2, not a separate transformative outcome. [W3]

Seamless Entertainment appears to help video retention and lowers some programming expense as customers move to lighter packages. It also shifts streaming-app costs against reported video revenue, complicating revenue comparisons. Video stabilization is useful for bundle retention but remains subordinate to Internet penetration.

## Commercial services

Pro forma commercial revenue grew only 0.3% in Q3:

- Legacy Charter small business: +0.1%.
- Legacy Charter mid-market and large business: +2.1%.
- Legacy Cox business: −1.1%. [W1]

Management sees an opportunity to extend Cox’s hospitality, Segra and RapidScale capabilities across Charter’s larger footprint, but said it will take time. Commercial expansion therefore improves O1’s path but does not warrant a distinct outcome.

## Financing and capital allocation

Charter had $108.6 billion of debt principal, $573 million of cash and approximately $2.4 billion of unused credit capacity at September 30, 2026. Its reported leverage was 3.93×, and management targets 3.5× within three years. [W2]

The latest financing shows both access and cost:

- New secured notes carried rates ranging from 6.050% to 7.850%.
- Charter exchanged approximately $5.5 billion of old notes for $622 million of cash plus approximately $3.4 billion of new notes due in 2038 and 2041.
- Open-market repurchases retired $1.2 billion principal for approximately $1.0 billion cash.
- Management expects a majority of near-term free cash flow to reduce debt, while retaining some equity-repurchase flexibility. [W1–W3]

This is favorable for O1/O2 because debt can be retired below face value and maturities extended. It is adverse for O3/O4 because new-money costs exceed the average rate on existing debt. O5 requires both operating underperformance and impaired refinancing access; operating erosion alone belongs in O4.

---

# Outcome definitions and probability judgments

## O1 — Convergence recovery: 23%

### Mechanism

The operating reset improves distribution, pricing transparency and service sufficiently to restore Internet connects and reduce churn. Spectrum pricing improves Cox penetration; mobile and video attachment lower Internet churn; Cox business capabilities expand across Charter markets. Most Cox synergies and cost reductions reach EBITDA, while rural and network-evolution capex step down.

### Operating economics

- Internet losses narrow during 2027 and become sustained net additions by approximately 2028.
- Revenue is initially flat to modestly down, then grows approximately 2–3% as Internet, mobile and commercial growth exceed video and voice decline.
- EBITDA margin reaches approximately 43–46%.
- Capex declines toward approximately 14–16% of revenue after the current upgrade and rural cycle.
- Owner-cash margin reaches approximately **12–16%**, including 1–2% of revenue of annual net debt repayment; reproduced midpoint **14.6%**.
- Most cash initially reduces debt. Repurchases remain secondary until leverage is near 3.5×.
- No additional major acquisition is assumed.

### Probability rationale

**Supporting evidence:** Cox’s early sales improvement, lower Cox starting penetration, mobile growth, improving video losses, positive rural additions, specified synergy timing and a supported 2027 capex reduction.

**Contrary evidence:** Legacy Internet losses worsened, Cox churn remains higher, pro forma revenue and EBITDA declined, management supplied no date for resumed growth, and prior offer changes did not restore Internet additions.

**Conditional branch:** This outcome requires both customer and cost execution. Cost savings without restored customer demand lead to O2; customer stabilization purchased through lower economics leads to O3.

## O2 — Managed runoff: 42%

### Mechanism

Cable remains technically and economically relevant, but fiber and FWA capture enough movers and price-sensitive customers to prevent a durable return to Internet growth. Charter protects average pricing and controls churn rather than maximizing unit share. Mobile attachment, lower programming expense, Cox synergies and reduced line-extension capex offset modest customer attrition.

### Operating economics

- Internet customers decline modestly rather than collapse; losses improve from the current 2.5% year-over-year decline but do not reverse sustainably.
- Revenue declines approximately 0–1.5% initially and is roughly flat later as mobile and commercial growth offset Internet-unit, video and voice erosion.
- EBITDA margin remains approximately 39–43% because cost removal offsets most revenue pressure.
- Capex settles near approximately 16–18% of revenue—consistent with, but not materially below, the stated 2027 ceiling.
- Owner-cash margin is approximately **7–11%**, including continuing debt repayment; midpoint **10.3%**.
- Debt receives most cash through the three-year deleveraging period. Buybacks are limited and financed only from surplus after progress toward 3.5×.

### Probability rationale

**Supporting evidence:** Legacy churn was flat; the network remains capable of gigabit service; rural additions remain positive; video losses and programming expense improved; synergies and lower capex do not require customer growth to exist.

**Contrary evidence:** Customer losses and Internet revenue declines are already material, competitors have funded multiyear build plans, and remaining cost reductions could be consumed by service and sales investment.

**Conditional branch:** O2 requires Charter to retain pricing and network relevance despite lower connects. If price and capex must be sacrificed to preserve the base, O3 results. If customers continue to leave despite that defense, O4 results.

## O3 — Costly defense: 20%

### Mechanism

The network remains viable and customer losses can be moderated, but aggressive fiber and FWA offers force Charter to change the economic bargain. Lower effective pricing, retention discounts, sales spending, service investment, customer equipment and continued network upgrades consume much of the announced savings.

### Operating economics

- Connectivity units are broadly stabilized, but connect ARPU and customer profitability weaken.
- Nominal revenue ranges from approximately a 1% decline to 1% growth; reported stability is supported by mobile devices and other lower-margin mix.
- EBITDA margin declines toward approximately 34–39%.
- Capex remains approximately 18–21% of revenue because network evolution and service improvement cannot be deferred.
- Owner-cash margin is approximately **2–7%**; midpoint **5.4%**.
- Debt reduction is slower than planned, net borrowing is only modestly negative, and common repurchases are largely suspended.
- No default or restructuring is assumed; Charter retains capital-market access.

### Probability rationale

**Supporting evidence:** Management says loyal long-term customers are exposed to aggressive price competition and is redesigning promotional and retail offers. Customer operations, upgrade/rebuild and support capital remain important. Competitors are combining broadband with nationwide wireless and continuing construction.

**Contrary evidence:** Management expressly intends the $2 billion savings to reach EBITDA and expects 2027 capex at or below $11 billion. Cox’s early sales improvement occurred under better pricing and packaging without a disclosed average-ARPU sacrifice.

**Conditional branch:** This outcome is observable if unit trends improve but effective Internet ARPU, EBITDA conversion and capex fail to improve with them.

## O4 — Network displacement: 12%

### Mechanism

Fiber and FWA reach enough Charter locations with adequate capacity and converged pricing to erode the local efficient-scale advantage. Satellite adds pressure in newer rural territories. Charter cannot arrest unit losses through service, mobile or pricing, while the fixed network still requires substantial reinvestment.

### Operating economics

- Internet penetration and revenue fall persistently even after the operating reset.
- Revenue declines approximately 3–5% during the most competitive years and remains on a declining path.
- EBITDA margin falls toward approximately 28–34% as revenue declines faster than costs.
- Capex remains approximately 17–20% of revenue because customer-premise, network reliability and competitive upgrades cannot fall in proportion to customers.
- Owner-cash margin ranges from approximately **(2)% to 3%** after required debt repayment; midpoint **1.3%**.
- Repurchases stop. Cash is directed to debt and network needs. Refinancing remains possible but at materially higher interest cost.
- Additional franchise impairments are likely but are not themselves cash outflows.

### Probability rationale

**Supporting evidence:** Internet customers fell 2.5%, Internet revenue fell 3.7%, the company recorded a $6.326 billion impairment based on lower customer and revenue expectations, and the remaining franchise unit had a narrow cushion. Competitors have large, funded fiber and FWA expansion plans.

**Contrary evidence:** Cable retains high capacity and lower replacement cost; Charter has not observed meaningful current satellite share loss; rural additions are positive; FWA capacity is not unlimited; and management reports that mobile/video attachment reduces churn.

**Conditional branch:** O4 requires persistent customer and ARPU loss despite the defensive measures defining O3. If the company still produces enough cash and can refinance, it remains O4 rather than O5.

## O5 — Debt restructuring: 3%

### Mechanism

Network displacement or a major integration failure causes EBITDA and owner cash to contract while refinancing rates and maturities rise. Charter cannot fund necessary capex, preferred distributions and debt maturities from internal cash or acceptable new financing. It undertakes a coercive exchange, recapitalization, equity issuance or formal restructuring.

### Operating economics and financing

- EBITDA margin falls toward the high-20% range or below while interest absorbs an increasing share of operating cash.
- Maintenance capex cannot be reduced enough to restore positive owner cash.
- Owner-cash margin is negative before restructuring costs; reproduced midpoint **(1.4)%**.
- Preferred dividends may accrue, common repurchases cease and external common capital or debt concessions are required.
- The later model should value this as a claim-recovery or recapitalization outcome, not as an ordinary going-concern DCF.

### Probability rationale

**Supporting evidence:** Debt principal is $108.6 billion, new financing costs exceed the average existing coupon, the 2030 maturity concentration is material, and debt covenants contain cross-default risk.

**Contrary evidence:** Current pro forma EBITDA is $27.3 billion, 87% of debt is fixed, maturities are staggered, Charter retains unused credit and market access, and it can repurchase debt below par. Management is already directing a majority of cash toward deleveraging.

**Conditional branch:** A large impairment, equity-price decline or weak customer result does not by itself create O5. The deciding evidence is failed or coercive refinancing, covenant distress, payment default or a recapitalization that changes common claims.

---

# Source register

All sources were retrieved on **2026-11-14 at 22:40 CST**.

- **W1 — Charter Communications, Inc., [Third Quarter 2026 Earnings Release](https://www.sec.gov/Archives/edgar/data/1271834/000109166726000072/chtrex991earningsrelease93.htm).** Locators: pp. 1–9, customer results, revenue by product, adjusted EBITDA reconciliation, capex, liquidity and financing, and pro forma statements.
- **W2 — Charter Communications, Inc., [Form 10-Q for quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).** Locators: Notes 2, 6, 7 and 9; MD&A pp. 21–35; impairment discussion pp. 24–25; Liquidity and Capital Resources; Item 1A, “Risks Related to the Integration of the Cox Transactions.”
- **W3 — Charter Communications Q3 2026 investor call, [transcript dated November 6, 2026](https://stockanalysis.com/stocks/chtr/transcripts/715107-q3-2026/).** Locators: prepared remarks and Q&A with Morgan Stanley, MoffettNathanson, New Street, JPMorgan, UBS, Citi and Wells Fargo. Used to identify analyst topics and direct management statements; financial facts were checked against W1/W2.
- **W4 — Charter Communications, Inc., [Q3 2026 Results Presentation](https://ir.charter.com/static-files/f4e4ccc2-2287-4cd7-a50e-b0f99877568c).** Locators: pp. 4, 6, 11–19—operating model, pro forma scale, customer trends, capex, leverage and ownership.
- **W5 — Charter Communications, Inc., [Q3 2026 Debt Schedule and Share Count](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318).** Locators: pp. 8–9.
- **W6 — Charter Communications, Inc., [Form 8-K appointing Nick Jeffery as COO](https://www.sec.gov/Archives/edgar/data/1091667/000114036126006730/ef20066502_8k.htm), February 25, 2026.** Locator: Item 5.02 and employment-agreement exhibit.
- **W7 — AT&T Inc., [Third Quarter 2026 Earnings Release](https://investors.att.com/~/media/Files/A/ATT-IR-V2/financial-reports/quarterly-earnings/2026/3Q-2026/3Q26_ATT_Earnings_Release.pdf).** Locators: Third-Quarter Highlights and Advanced Connectivity operating statistics.
- **W8 — T-Mobile US, Inc., [2025 Annual Report](https://investor.t-mobile.com/static-files/344ed907-16f7-4081-8919-bc2a206f6b19).** Locators: pp. 16–17, “Leading Broadband Growth”—2028 FWA and 2030 fiber targets.
- **W9 — Verizon Communications Inc., [Broadband strategy update](https://www.verizon.com/about/news/verizon-updates-broadband-strategy-bring-more-choice-flexibility-and-value-millions) and [Q3 2026 earnings release](https://www.verizon.com/about/news/verizon-delivers-another-record-breaking-quarter).** Locators: fixed-wireless and fiber targets; Q3 broadband operating results.
- **W10 — Federal Communications Commission, [Internet Access Services: Status as of June 30, 2025](https://docs.fcc.gov/public/attachments/DOC-421557A1.pdf).** Locator: p. 26, Figures 22–23.
- **W11 — Broadcom, Charter and Comcast, [Unified DOCSIS chipset announcement](https://corporate.comcast.com/press/releases/broadcom-charter-comcast-unified-docsis-chipsets-capable-of-25gbps-speeds).** Locator: description of interoperable DOCSIS 4.0/next-generation chipset development.
- **W12 — Reddit r/ValueInvesting, [CHTR downside discussion](https://www.reddit.com/r/ValueInvesting/comments/1v5bhgs/charter_communications_dumping/) and [CHTR upside thesis](https://www.reddit.com/r/ValueInvesting/comments/1vi4ky5/charter_is_easy_money_and_the_train_is_leaving/).** Practitioner views used only to identify capex, FWA saturation, debt and restructuring topics; price and valuation claims were excluded.
- **W13 — Axios, [Comcast split could spark M&A](https://www.axios.com/2026/06/29/comcast-deals-nbcuniversal).** News speculation used only to investigate and reject an unsupported Charter–Comcast transaction outcome.

# Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| **O1** | **Convergence recovery** | Operating reset, Spectrum pricing in Cox, service improvement and mobile/video attachment restore Internet net additions. Revenue becomes 2–3% growth after initial stabilization; EBITDA margin 43–46%; capex 14–16% of revenue; owner-cash margin 12–16%, midpoint 14.6%, including debt repayment. Majority of early cash reduces debt. | **23% J** | Supported by Cox’s early sales response, mobile growth, lower video losses, rural additions, synergy timing and capex decline. Opposed by worsening legacy losses, higher Cox churn, declining revenue/EBITDA and no management growth date. | Four consecutive quarters of positive combined Internet net additions plus Internet revenue and EBITDA growth, likely observable during 2027–2028; synergy and capex realization reported alongside them |
| **O2** | **Managed runoff** | Internet units decline modestly but pricing, mobile attachment, programming savings, synergies and lower line-extension capex preserve economics. Revenue roughly flat to down 1.5%; EBITDA margin 39–43%; capex 16–18%; owner-cash margin 7–11%, midpoint 10.3%, after continued debt repayment. | **42% J** | Legacy churn remains controlled and the network remains useful, but competitor construction prevents a presumption of renewed growth. Cost and capex reductions can exist without customer growth. | 2027–2028 customer cohorts showing continued modest losses with stable connect ARPU, realized cost savings, capex near the $11bn ceiling and progress toward 3.5× leverage |
| **O3** | **Costly defense** | Charter stabilizes much of the connectivity base through lower effective prices, promotions, service spending and continued network/CPE investment. Revenue approximately −1% to +1% but mix quality weakens; EBITDA margin 34–39%; capex 18–21%; owner-cash margin 2–7%, midpoint 5.4%. Deleveraging slows and buybacks largely stop. | **20% J** | Management acknowledges loyal customers are exposed to price competition and is redesigning offers and service. Contrary evidence is its intention that savings reach EBITDA and capex fall to at most $11bn. | 2027–2029 disclosure showing unit stabilization accompanied by falling Internet ARPU, elevated retention/sales spending, weak EBITDA conversion or capex remaining materially above guidance |
| **O4** | **Network displacement** | Fiber/FWA and possibly satellite materially erode cable’s local scale and pricing advantage despite defensive action. Revenue declines 3–5% in competitive years; EBITDA margin 28–34%; capex remains 17–20%; owner-cash margin approximately −2% to 3%, midpoint 1.3%. No buybacks; refinancing remains possible but expensive. | **12% J** | Supported by current customer/revenue losses, the franchise impairment and competitors’ funded build plans. Opposed by cable capacity, sunk network economics, rural growth, limited current satellite impact and attachment benefits. | Multi-year penetration, ARPU and customer trends through 2028–2030; overlap-specific fiber/FWA losses, further franchise impairments and whether the reset fails even where Charter invests defensively |
| **O5** | **Debt restructuring** | Operating displacement plus refinancing stress makes required capex, preferred claims and maturities unfinanceable. Owner cash is negative, midpoint −1.4% before restructuring costs. Debt exchange, new equity, suspended/accrued preferred dividends, recapitalization or bankruptcy changes common claims. | **3% J** | Debt is large and new-money rates are high, but current EBITDA, fixed-rate structure, staggered maturities, liquidity and market access make near-term restructuring unlikely. | Refinancing of 2028–2030 maturities and actual leverage progress; resolved immediately by coercive exchange, covenant distress, missed payment, major dilutive recapitalization or formal filing |

# Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Date for renewed broadband and EBITDA growth | New Street Research Q3 call question | Charter supplied no date, said the goal is measurable sequential improvement and later growth; current pro forma Internet customers, revenue and EBITDA are declining. [W1–W3] | **Drives O1 versus O2–O4.** Lack of timing prevents management’s growth objective from being the central outcome |
| How much of $2bn savings reaches EBITDA rather than being reinvested | New Street Research and management announcement | Management intends savings to flow to EBITDA/FCF but the 10-Q says achievement and timing are not assured. [W2, W3] | **Drives O1/O2 versus O3.** Full conversion supports recovery/runoff; reinvestment or offset produces costly defense |
| New operating model and Nick Jeffery | Management announcement and analyst questions | Jeffery leads sales, marketing, field and customer operations; operating model prioritizes Internet connects, churn and simplification. [W3, W6] | **Drives O1 and O3.** It is the execution mechanism, not independent evidence of success |
| Cox loss-rate improvement | JPMorgan Q3 call question | Management says Cox’s post-launch Internet-loss run rate halved, mostly from sales; Cox churn remains about 10% above legacy Charter. [W3] | **Drives O1/O2.** Kept with uncertainty because the observation covers only weeks after launch |
| Cox synergies and $2bn transformation savings | Management | More than $1bn transaction synergy target, nearly half in H1 2027 and 90% within 24 months; separate $2bn target over 18 months. [W2, W3] | **Drives O1/O2; conditions O3.** Supported as an identified program, not as an achieved result |
| 2027 capex step-down | Management | 2026 pro forma guide approximately $13bn; 2027 expected at or below $11bn excluding transition capex. [W1, W3] | **Conditions O1/O2.** A higher sustained level is central evidence for O3/O4 |
| $8bn capex and $9bn FCF claims | Practitioner/social-media upside thesis | No Charter filing or current guidance supports either figure; official 2027 indication is at or below $11bn capex. [W1, W12] | **Rejected as a fact.** The capex-decline topic remains, but those amounts do not enter an outcome |
| Debt repurchases versus equity repurchases | MoffettNathanson Q3 call question and management | Management expects a majority of near-term FCF to reduce debt while retaining flexibility; discounted debt has already been repurchased/exchanged. [W1–W3] | **Conditions O1–O4 and drives O5 boundary.** Net borrowing is negative in all going-concern outcomes |
| CBRS/small-cell returns | JPMorgan Q3 call question | Deployment paced by actual usage and ROI; approximately 50 markets expected by year-end; Cox did not accelerate the plan. [W3] | **Conditions O1/O2.** Not a standalone outcome because scale and financial contribution are undisclosed |
| Satellite competition | UBS Q3 call question | Charter reports minimal current impact but higher satellite penetration in newly built rural areas; management acknowledges well-capitalized LEO rivals. [W3] | **Condition inside O4.** Current evidence is insufficient for a separate satellite outcome |
| Cox commercial-services opportunity | UBS Q3 call question and management | Cox has hospitality, Segra and RapidScale capabilities; current pro forma commercial revenue grew only 0.3%, and management says expansion will take time. [W1, W3] | **Condition inside O1.** Retained as upside but not large or observable enough for a separate outcome |
| Local-market “equilibrium” and mobile/video attachment | Citi Q3 call question | Management says attachment lowers Internet churn but Internet penetration remains primary and depends on local competition and execution. [W3] | **Conditions O1/O2.** It does not remove the need to restore Internet demand |
| What differs from earlier unsuccessful offer changes | Wells Fargo Q3 call question | Management says the reset changes distribution, service and organization rather than only a promotional offer. [W3] | **Drives O1 versus O3.** Kept prospective because operational evidence is not yet available |
| AT&T fiber/FWA expansion | Competitor announcement and filings | More than 39m fiber locations, 769,000 Q3 fiber/FWA adds, and a target above 60m fiber locations by 2030. [W7] | **Conditions O3/O4 and lowers O1.** This is funded observable competitive capacity |
| T-Mobile broadband expansion | Competitor capital-markets plan | Target of 12m FWA customers by 2028 and 12–15m or more fiber passings by 2030. [W8] | **Conditions O3/O4.** Rejects an assumption that FWA growth simply stops near current penetration |
| Verizon FWA and fiber expansion | Competitor announcement and Q3 results | Target of 8–9m FWA customers and more than 30m fiber passings by 2028; continuing broadband net additions. [W9] | **Conditions O3/O4.** Supports persistent converged competition |
| DOCSIS technical path | Company/partner announcement | Broadcom, Charter and Comcast are developing open, unified next-generation DOCSIS chipsets capable of materially higher speeds. [W11] | **Conditions O1/O2 and opposes O4.** It supports continued technical relevance but is not proprietary and requires execution/capital |
| Charter–Comcast transaction speculation | News | No Charter or Comcast announcement, agreement, SEC transaction filing or regulator record supports a pending combination. [W13] | **Rejected.** A speculative future merger does not define an evidence-supported operating outcome |
| Default or bankruptcy discussion | Practitioner discussion | Primary filings show $108.6bn debt, split-market access, $2.4bn unused credit, fixed-rate predominance, refinancing and deleveraging plans. [W2, W12] | **Drives O5 but only at 3%.** Kept separate from O4 as required; current liquidity contradicts an imminent default thesis |