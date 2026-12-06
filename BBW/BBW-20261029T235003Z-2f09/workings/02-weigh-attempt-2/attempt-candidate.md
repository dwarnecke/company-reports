# BBW weigh

**Company/security:** Build-A-Bear Workshop, Inc. common stock (NYSE: BBW)  
**Valuation date:** 2026-10-29  
**Evidence cutoff:** 2026-10-29, approximately 19:22–19:32 CDT  
**Saved report:** [weigh.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BBW-20261029T235003Z-2f09/weigh.md)

**Labels:** **[F]** sourced fact; **[D]** reproduced calculation; **[J]** judgment. Forward guidance is a sourced management forecast, not a fact about future results.

## Conclusion

The evidence supports six causal outcomes rather than a bull/base/bear ladder. The most likely path is **Core endurance** (40%): Build-A-Bear’s owned experience remains relevant and cash-generative, but wholesale and licensing stay opportunistic rather than becoming a second durable platform.

The two external-channel paths total 30%: **Brand flywheel** (18%) if repeatable wholesale, licensing and partner distribution reinforce a healthy DTC core, and **Channel migration** (12%) if those channels scale while owned DTC loses importance. **Expansion overreach** receives 8% because capex and the location/digital program could consume cash without destroying brand demand. **Relevance fade** receives 21% for persistent consumer and product erosion without restructuring. **Capital crisis** receives 1% and is separate because default, distressed restructuring or liquidation is a different mechanism from operating decline. [J]

No market quote, consensus estimate, target price or valuation result entered the choices.

## Baseline carried from research

The common starting point is TTM revenue of **$517.751 million**, including derived DTC revenue of **$471.742 million** and commercial plus international-franchise revenue of **$46.009 million**, or **8.8863%** of total. Adjusted owner cash is **$16.340 million**, or **3.1560%** of revenue, after removing the company-identified $5.338 million after-tax prior-period tariff refund. [F/D; W1 pp. 45, 47, 65–66; W2 pp. 5–6, 14; W3 “First Half Fiscal 2026 Results”]

PowerShell `[decimal]` reproductions:

- TTM DTC: `485,956 + 220,010 - 234,224 = 471,742`.
- TTM external channels: `(38,750 + 5,126) + (19,034 + 1,517) - (16,251 + 2,167) = 46,009`.
- External share: `46,009 / 517,751 = 8.8863179405%`.
- Owner-cash margin: `16,340 / 517,751 = 3.1559572072%`.
- DTC revenue per ending corporate location: `471,742 / 379 = $1.244702 million`. Ending locations are used consistently because average-location data are unavailable. [D]

The owner-cash measure used in every outcome is:

`normalized net income attributable to common + D&A - capex - working-capital investment - other identified reinvestment`

SBC remains an expense in net income and is never added back. The five filed fiscal years produced a cumulative **6.8105%** owner-cash margin before other reinvestment not separately available for every historical year:

`(252,043 + 68,139 - 84,921 - 72,367) / 2,391,809 = 6.8104936473%`

This is a historical anchor, not a forecast; adjusted TTM margin of 3.1560% shows the current capex and working-capital burden. [D/J]

## Source register

All sources were retrieved at the evidence-cutoff time above.

| ID | Publisher, title and URL | Precise locator | Role |
|---|---|---|---|
| W1 | SEC, [Build-A-Bear Workshop Form 10-K for year ended January 31, 2026](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), filed 2026-04-16 | Business/strategy pp. 5–8; risks pp. 9–20; MD&A pp. 26–36; statements pp. 44–47; Credit Note p. 60; Segment Note pp. 65–66 | Strategy, historical results, contract and execution risks |
| W2 | SEC, [Form 10-Q for quarter ended August 1, 2026](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm), filed 2026-09-10 | Statements pp. 4–6; Segment Note pp. 14–15; MD&A pp. 17–25; Item 1A p. 27 | Latest actuals, capex, liquidity and segment paths |
| W3 | SEC-filed company release, [Fiscal Second Quarter 2026 Results](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029054/ex_1009466.htm), 2026-08-27 | Opening comments; “First Half Fiscal 2026 Results”; “Store Activity”; “Balance Sheet”; “2026 Outlook” | Latest guidance and management revisions |
| W4 | The Motley Fool transcription of company call, [Q2 2026 Earnings Call](https://www.fool.com/earnings/call-transcripts/2026/08/31/build-a-bear-bbw-q2-2026-earnings-call-transcript/), call held 2026-08-27 | Prepared remarks lines 196–242; analyst Q&A lines 244–294 | Direct management statements and analyst topics; transcription error risk noted |
| W5 | Build-A-Bear, [First Quarter Fiscal 2026 Results](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-reports-first-quarter-fiscal-2026-results), 2026-05-28 | Outlook and store activity | Prior commercial-growth and capex expectations |
| W6 | Build-A-Bear, [First-Ever Wholesale Debut at Walmart](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-expands-its-paw-print-first-ever-wholesale/), 2026-03-16 | Launch scope and availability period | Walmart program terms and scale |
| W7 | Build-A-Bear, [Completes Planned CEO Succession](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-completes-planned-ceo-succession), 2026-06-12 | CEO transition and leadership updates | Leadership/execution topic |
| W8 | Build-A-Bear, [ICON Park Specialty Shops](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-unveils-three-specialty-shop-experiences), 2026-10-20 | Scheduled November 5 opening and concepts | Destination-format test |
| W9 | Build-A-Bear, [Hard Rock Cafe Piccadilly Partnership](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-becomes-first-brand-partner-open-store), 2026-10-21 | Single London location beginning October 26 | Post-quarter partner-location evidence |
| W10 | Build-A-Bear, [Mellow Moodies Launch](https://ir.buildabear.com/news-releases/news-release-details/build-bear-introduces-whole-new-vibe-mellow-moodiestm), 2026-10-08; and [30th Anniversary Vault Launch](https://ir.buildabear.com/news-releases/news-release-details/build-bear-opens-vault-30th-anniversary-new-plush-inspired), 2026-10-27 | Product descriptions and 2027 anniversary program | Core-product and nostalgia initiatives |
| W11 | SEC, [September 9, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029998/bbw20260904_8k.htm) | Item 8.01, lines 71–73 | $0.23 quarterly dividend |
| W12 | Associated Press, [Build-A-Bear continues to rack up market gains, despite tariffs and teetering mall traffic](https://apnews.com/article/build-a-bear-stock-tariffs-mall-traffic-fb43ee7ffa62cb0c44da2e073100d922), 2025-09-23 | Practitioner discussion at lines 1777–1816 | Outside lead on destination demand and pricing |
| W13 | Reddit r/buildabear, [Build-A-Bear Leads a Dangerous Path](https://www.reddit.com/r/buildabear/comments/1vs2t65/buildabear_leads_a_dangerous_path/), 2026-08 | Discussion lines 98–208 | Unverified customer lead on digital friction and wholesale dilution |
| W14 | Reddit r/ValueInvesting, [Build a Bear tanked](https://www.reddit.com/r/ValueInvesting/comments/1w0dx43/build_a_bear_tanked/), 2026-08 | Discussion lines 232–276 and 336–370 | Outside bull/bear leads; all posted valuations excluded |
| W15 | HKEX issuer filing, Pop Mart, [Interim Results for six months ended June 30, 2026](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0820/2026082000353.pdf), pp. 1, 8; and [Q3 2026 Business Update](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1027/2026102700268.pdf), p. 1 | Revenue and channel changes | Primary evidence on named competitor/category volatility |
| W16 | Jellycat, [Jellycat Ranch at Nordstrom NorthPark Center](https://us.jellycat.com/jellycat-ranch-at-nordstrom-northpark-center-dallas/), opened 2026-10-14 | Event description | Primary evidence of experiential competitor activity |
| W17 | U.S. Bureau of Labor Statistics, [CPI databases](https://www.bls.gov/cpi/data.htm) | All Urban Consumers current series, lines 158–180 | Fixed deflator for the partition rule |

## Candidate investigation and disposition

No probability was assigned until the candidates below were tested against supporting and contrary evidence.

| Candidate mechanism | Supporting primary evidence | Contrary primary evidence | Decision |
|---|---|---|---|
| Repeatable brand platform: owned experience, external locations, wholesale and licensing reinforce one another | FY2023–FY2025 commercial revenue rose 23.5% in each of the last two years; partner locations rose from 92 to 138 to 178; FY2025 added 64 net global locations. H1 FY2026 commercial revenue rose 17.1%, and commercial contribution margin was 53.28%. [F/D; W1 pp. 28, 30, 65; W2 p. 14] | FY2026 commercial guidance was cut from at least 20% growth to approximately flat; Walmart was a limited-time spring program and was not repeated; management says wholesale remains program-driven, opportunistic and lacks broad replenishment. [F; W3 Outlook; W4 lines 217–220, 237, 246–252; W6] | **Retained as O1 Brand flywheel**, but only if the core remains healthy and the external platform becomes recurring and cash-efficient. |
| External-channel migration replaces part of owned DTC | Partner-operated locations are capital-light because partners fund real estate, labor and inventory; external channels were 8.89% of TTM revenue and H1 commercial contribution was strong. [F/D; W1 p. 28; W2 p. 14] | The experience is the principal differentiator, licensed contracts are limited-term and terminable, and external distribution may dilute rather than reinforce the Workshop. The non-repeated Walmart program shows scale without recurrence. [F/J; W1 pp. 8, 10–12; W4 lines 219–220] | **Retained separately as O2 Channel migration** because healthy external economics can coexist with a weaker owned core. |
| Core experience endures without an external-platform breakout | Five consecutive record revenue years preceded the current year; Q2 DTC was still management’s second-highest Q2 and 3% above FY2024; no FY2025 or H1 FY2026 store impairments were recorded; core customizable Halloween products improved early-Q3 traffic and sales. [F; W1 p. 34; W2 pp. 9, 21–22; W4 lines 203–206, 259–274] | H1 DTC revenue fell 6.1%, e-commerce demand fell 21.2%, domestic traffic lagged broader U.S. traffic, Q2 promotions rose and summer innovations missed. [F; W2 pp. 21–22; W3; W4 lines 229–232, 268–274] | **Retained as O3 Core endurance**. Its mechanism is a durable Workshop/occasion business with external initiatives remaining secondary. |
| Expansion and technology consume capital without adequate incremental cash | TTM capex rose to $34.638 million; H1 DTC capex was $13.101 million versus $4.021 million; unrestricted cash fell to $13.601 million after repurchases and front-loaded capex; at least 50 net openings are still planned, mostly back-half weighted. [F/D; W2 pp. 6, 14, 24; W3] | FY2025 had no impairment indicators, H1 had no lease impairment, most planned openings are partner-operated and capital-light, and FY2026 capex guidance is about $25 million rather than the mechanically high TTM figure. [F; W1 pp. 28, 34; W2 pp. 9, 24; W3] | **Retained as O4 Expansion overreach**, at only 8%, because a viable brand can still earn poor owner cash through reinvestment. |
| Brand relevance fades: traffic, product and digital problems overwhelm new units | H1 DTC and e-commerce declines, promotions, occupancy deleverage and a non-dressable summer product miss are direct evidence. The 10-K says category entry barriers are low and demand depends on fast-changing preferences and licensors. [F; W1 pp. 8, 10–12; W2 pp. 21–22; W4 lines 229–232, 268–274] | Early Q3 Halloween improved, DTC remained historically high, core customizable products had stronger dollars per transaction, and the company remains profitable with no funded debt. [F; W2 pp. 21–24; W4 lines 203–206, 259–263] | **Retained as O5 Relevance fade**. Mild and severe non-restructuring erosion are one mechanism, not separate bear rungs. |
| Default, distressed restructuring or liquidation | Cash is below the research-stage $15 million operating floor; purchase obligations were $126.8 million and lease liabilities $125.5 million; a severe demand or supply shock could create a liquidity problem. [F/J; W2 pp. 9, 24] | Funded debt was zero, borrowing-base availability was approximately $39.5 million, management expected operating cash flow to cover at least twelve months, latest adjusted owner cash was positive and there were no current impairments. [F/D; W2 pp. 9, 24] | **Retained separately as O6 Capital crisis**, with 1% probability. Operating impairment cannot be merged with legal or financial restructuring. |
| Tariff, macro, geopolitical, cyber, safety or competitor shock as its own outcome | Each can affect traffic, cost, inventory or availability. FY2026 guidance includes $10–$11 million ongoing tariff cost at the then-current 12.5% rate. [F; W2 pp. 17, 24–25; W3] | None dictates a unique business mechanism: the realized consequence appears in core vitality, external scalability, capital efficiency or restructuring. Pop Mart itself moved from H1 growth to a sharp Q3 decline, illustrating category volatility rather than a stable one-way competitive forecast. [F/J; W15] | **Rejected as standalone.** Each is a cross-cutting condition assigned through the partition metrics. |
| Product launch, ICON Park, Hard Rock, McDonald’s, anniversary, or one licensed character as its own outcome | These can create traffic, learnings or awareness. ICON Park is a large-format test; Hard Rock adds an installed partner site; the 30th anniversary provides a year of nostalgic releases. [F; W4 lines 212–226; W8–W10] | No release discloses binding revenue, margin, backlog or return targets. Product merit and single sites are not durable mechanisms by themselves; third-party licenses are limited-term and terminable. [F/J; W1 p. 8] | **Rejected as standalone; conditions O1–O5.** |
| Acquisition or regulatory action | A transaction or rule change could alter the path. | No pending acquisition, material new regulatory action or quantified backlog was disclosed in the latest 10-K, 10-Q, 8-Ks or company announcements through the cutoff. The remaining U.K. customs dispute was stated not to be materially adverse. [F; W2 pp. 16, 27] | **Rejected as a presently evidenced outcome.** Any future transaction is assigned by the continuing business mechanism. |

## Economic sizing before valuation

These are evidence-bounded operating envelopes for the later model, not DCF schedules, terminal assumptions or values. Growth and margin are supported only where the research-stage brand/IP or contract barriers operate. Because no current evidence establishes a structural distribution moat, external-channel growth fades by Period 10 even in successful outcomes. [J]

| ID | Revenue and operating mechanism | Owner-cash economics on the required bridge |
|---|---|---|
| O1 | Core DTC returns to modest organic growth while recurring wholesale/licensing and partner sites add incremental reach. Total revenue grows roughly 4%–7% annually in P1–P5, then fades toward 2%–3% by P10 as novelty and contract advantages mature. [J] | Early investment suppresses cash, then owner-cash margin reaches about 7%–9% and settles near 6%–8% by P10, bounded by the 6.81% five-year cumulative history and current high commercial contribution. [J] |
| O2 | Real DTC per location declines about 1%–4% annually, but recurring external revenue grows roughly 10%–18% and becomes at least 12% of consolidated revenue; total revenue grows about 1%–4%. [J] | Capital-light partner economics and commercial contribution support roughly 6%–8% owner-cash margins after transition, but no structural moat permits indefinite external hypergrowth. [J] |
| O3 | Core occasions, customization and licensing keep real DTC economics intact; external programs remain lumpy. Total revenue is approximately flat to +3% annually, led by price/product and measured units. [J] | Capex normalizes toward D&A and owner-cash margin is about 5%–7%, below the best historical year and around the five-year cumulative anchor. [J] |
| O4 | Brand demand or external reach remains observable, but new stores, digital systems, destination formats and inventory fail to earn adequate incremental cash. Reported revenue may still grow 0%–4%. [J] | Five-year P6–P10 cumulative owner-cash margin remains below 4%, commonly 0%–3%, because capex, working capital and impairments consume accounting profit. SBC remains expensed. [J] |
| O5 | Neither core vitality nor a recurring external platform survives. Traffic/product relevance erodes, promotions and occupancy pressure DTC contribution, and closures follow. Revenue generally declines 2%–6% annually during the erosion phase. [J] | Owner-cash margin is generally 0%–3% with negative individual periods; inventory and working-capital release can temporarily make cash look better even as the franchise shrinks. No default or restructuring occurs through P10. [J] |
| O6 | A severe demand, execution, supply, product-safety, cyber or financing event produces insolvency, a distressed sale, restructuring or liquidation. [J] | Owner cash turns materially negative before the event. Recoveries and post-restructuring economics are left to the model stage; this stage assigns no value. [J] |

## Probability judgments

- **O1, 18% [J].** Two years of 23.5% commercial growth, rapid partner-site expansion, high commercial contribution and new collaborations provide actual foundations. Walmart did not recur, broad replenishment is not operating, commercial guidance was cut to flat, and the DTC core is currently weaker. [F; W1 pp. 28, 65; W3; W4 lines 217–220, 246–252]

- **O2, 12% [J].** The capital-light partner model and current DTC/external divergence make migration plausible. It is less likely than O1 or O3 because Build-A-Bear’s differentiation is the full experience, while mass wholesale is program-driven and may dilute that experience. [F/J; W1 pp. 5–8, 28; W13–W14]

- **O3, 40% [J].** This receives the largest weight because the current miss follows five record years, DTC remains historically large, core customizable product responded better, and there are no impairment indicators. The 6.1% H1 DTC decline, 21.2% e-commerce decline and traffic shortfall prevent a majority probability. [F; W1 p. 34; W2 pp. 21–22; W3; W4 lines 203–206, 229–232]

- **O4, 8% [J].** Capex, cash depletion, a back-loaded opening plan and unproven destination/digital investments create a real path to poor owner cash without brand collapse. No current impairments, partner funding and the lower full-year capex guide keep the weight modest. [F; W2 pp. 6, 9, 14, 24; W3]

- **O5, 21% [J].** Current traffic, digital, promotion and product evidence plus low entry barriers support a meaningful fade probability. Strong early Halloween results, continued profit, no debt and no impairments are contrary evidence. [F; W1 pp. 10–12; W2 pp. 21–24; W4 lines 259–289]

- **O6, 1% [J].** Cash and commitments create vulnerability, but zero funded debt, the revolver, positive current owner cash and management’s liquidity assessment make restructuring remote. [F/D; W2 pp. 9, 24]

The probabilities were chosen individually and then added in PowerShell `[decimal]`:

`0.18 + 0.12 + 0.40 + 0.08 + 0.21 + 0.01 = 1.00`

No rescaling was performed. [D]

## Partition rule

The ten forecast periods are twelve-month periods measured from the valuation date, not fiscal years:

| Period | End date | Period | End date |
|---|---|---|---|
| P1 | 2027-10-29 | P6 | 2032-10-29 |
| P2 | 2028-10-29 | P7 | 2033-10-29 |
| P3 | 2029-10-29 | P8 | 2034-10-29 |
| P4 | 2030-10-29 | P9 | 2035-10-29 |
| P5 | 2031-10-29 | P10 | 2036-10-29 |

At every period end, use the latest twelve months ending as close as practicable to that date. Record the following four observable tests; do not assign the final outcome until P10 unless the capital-crisis test is triggered earlier.

1. **Capital-crisis event `R`.** `R = true` if at any time in P1–P10 the company enters bankruptcy or court restructuring, misses or coercively restructures a material vendor/lease/debt obligation, receives a going-concern qualification tied to liquidity, completes a distressed debt-for-equity exchange or distressed sale of substantially all operating assets, or adopts liquidation. Ordinary revolver use, a non-distressed acquisition, a dividend cut or store closures alone do not trigger `R`. [J]

2. **Recurring external platform `E_t`.** At period end `t`, `E_t = true` only if all three conditions hold: commercial plus international-franchise revenue is at least **12%** of consolidated revenue, versus 8.8863% at P0; the company evidences an operating replenishment capability or the same material wholesale/licensing relationship recognizes revenue in at least two consecutive periods rather than a one-off program; and combined commercial/franchise contribution is positive. `E = true` at P10 only if `E_t` is true at P10 and at least one immediately preceding period. [D/J]

3. **Core vitality `C_t`.** At period end `t`, `C_t = true` only if DTC revenue per ending corporate location, converted to 2026 dollars with BLS CPI-U, is at least **90%** of the P0 proxy—at least **$1.120232 million**, versus P0 $1.244702 million—and DTC contribution margin is at least **20%**. `C = true` at P10 only if `C_t` is true at P10 and at least one of P8 or P9. If DTC/location reporting ceases, use disclosed comparable-store plus e-commerce demand applied to the last observable base; if neither exists, use reported DTC revenue divided by ending corporate locations. [D/J; W17]

4. **Capital efficiency `K`.** Calculate owner cash exactly under the policy for each period, normalize only company-identified prior-period items symmetrically, and divide summed P6–P10 owner cash by summed P6–P10 revenue. `K = true` if that cumulative margin is at least **4%**. The boundary is deliberately below the five-year 6.81% pre-other-reinvestment history but above the 3.16% adjusted TTM trough; it tests whether the strategy eventually pays for capex, working capital and other reinvestment. [D/J]

Apply this ordered rule at P10:

1. If `R = true` at any point, assign **O6 Capital crisis**.
2. Otherwise, if `E = true`, `C = true` and `K = true`, assign **O1 Brand flywheel**.
3. Otherwise, if `E = true`, `C = false` and `K = true`, assign **O2 Channel migration**.
4. Otherwise, if `E = false`, `C = true` and `K = true`, assign **O3 Core endurance**.
5. Otherwise, if `K = false` and either `E = true` or `C = true`, assign **O4 Expansion overreach**.
6. Assign every remaining future to **O5 Relevance fade**. This residual consists exactly of `R = false`, `E = false` and `C = false`, regardless of whether temporary harvesting leaves `K` true.

**Cross-cutting shocks.** Tariff, recession, inflation, foreign exchange, licensor loss, competitor entry, cyber, product-safety, pandemic and geopolitical events are never freestanding outcomes. If a shock triggers `R`, it goes to O6; otherwise its effects flow through `E`, `C` and `K`. A non-distressed acquisition is classified using the continuing Build-A-Bear operating business under the buyer; if public segment disclosure ends, use the last available period tests plus transaction disclosures. A wind-down or distressed asset sale triggers O6. [J]

**Pairwise overlap and coverage check.** O6 is disjoint because it is tested first and requires `R`. For `R = false`, O1, O2 and O3 are the three distinct `E/C` combinations with `K = true` that contain at least one engine. O4 contains every case with `K = false` and at least one engine, so it cannot overlap O1–O3. O5 requires both engines false and therefore cannot overlap O1–O4. Boolean combinations of `R`, `E`, `C` and `K` are all assigned, so the six outcomes are mutually exclusive and jointly exhaustive. [D]

## Outcomes

| ID | Name | Operating path | Probability | Rationale |
|---|---|---|---:|---|
| O1 | **Brand flywheel** | Core customization and occasion demand recover; recurring replenishment, licensing and partner sites reinforce store traffic. P1–P5 revenue grows about 4%–7%, fading to 2%–3% by P10; owner-cash margin reaches 7%–9% and settles near 6%–8%. [J] | **18%** | Two years of 23.5% commercial growth, partner expansion and high contribution support the mechanism. Walmart non-recurrence, flat FY2026 commercial guidance and weak DTC are contrary evidence. [F/J; W1–W6] |
| O2 | **Channel migration** | External channels become recurring and cash-efficient while real DTC/location weakens; external revenue grows about 10%–18%, total revenue 1%–4%, and owner-cash margin 6%–8%. [J] | **12%** | The partner model is capital-light and external contribution is strong, but wholesale is not yet replenishment-based and could dilute the Workshop experience. [F/J; W1–W4, W13–W14] |
| O3 | **Core endurance** | The Workshop, occasions, customization and licensed/owned product keep real DTC economics healthy; external programs remain secondary. Revenue is flat to +3% and owner-cash margin 5%–7%. [J] | **40%** | Five record years, still-high DTC, core-product response and no impairments outweigh—but do not erase—the current traffic and digital decline. [F/J; W1–W4] |
| O4 | **Expansion overreach** | At least one demand engine remains viable, but openings, formats, IT, inventory or overhead fail to earn the capital. Revenue may grow 0%–4% while P6–P10 owner-cash margin remains below 4%, commonly 0%–3%. [J] | **8%** | TTM capex and low cash show the exposure; no current impairments, partner-funded openings and the $25 million capex guide are contrary. [F/J; W1–W3, W8–W9] |
| O5 | **Relevance fade** | Neither core vitality nor a recurring external platform survives; promotions, occupancy pressure and closures follow. Revenue declines roughly 2%–6% during the erosion phase and owner-cash margin is generally 0%–3%, with negative periods. [J] | **21%** | DTC, e-commerce, traffic and product evidence support the risk; early Halloween strength, profitability, no debt and no impairments argue against a larger weight. [F/J; W1–W4, W10, W15–W16] |
| O6 | **Capital crisis** | A severe shock produces sustained negative owner cash and bankruptcy, distressed restructuring/sale or liquidation before P10. [J] | **1%** | Low cash and contractual commitments create vulnerability, but zero funded debt, revolver availability, positive owner cash and management’s liquidity assessment make it remote. [F/J; W2–W3] |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Is Build-A-Bear a destination despite weak mall traffic? | AP practitioner discussion; investor forums | Company filings say the physical experience is central, but Q2 domestic traffic lagged broader U.S. traffic and H1 DTC fell 6.1%. [F; W1 pp. 5–6; W2 pp. 21–22] | **Conditions O1/O3 versus O5.** Destination behavior is plausible but not established strongly enough to override current traffic. |
| Consumer trade-down and whether Mini Beans weaken dollars per transaction | Analyst Q&A; investor forums | Management said units and dollars per transaction were up, while average unit retail fell and summer products were promoted. [F; W4 lines 258–283] | **Conditions O3/O5.** Trade-down is not a separate outcome; the observable result enters `C`. |
| Summer product miss versus return to core customization | Analyst Q&A; management | Less-dressable summer concepts underperformed; customizable Halloween products improved traffic and generated a record launch week. [F; W4 lines 201–206, 268–289] | **Conditions O1/O3/O5.** A product hit or miss is temporary product merit unless repeated enough to change core vitality. |
| Walmart renewal, wholesale repeatability and replenishment | Analysts; management; investor forums | The 1,500-plus-store Walmart launch was limited through May 15; management could not repeat it, lacks broad replenishment and cut commercial guidance from at least +20% to approximately flat. [F; W3–W6] | **Drives O1/O2.** Recurrence is built directly into `E`; one-off volume cannot qualify. Cannibalization and dilution concerns are unverified and enter O2/O5 probability. |
| International partner openings and four Q2 partner closures | Analyst Q&A; management | FY2025 partner locations rose to 178 and the model is capital-light; Q2 closed four net partner sites while management still expected at least 50 total net openings, mostly international partners. [F; W1 p. 28; W3; W4 lines 275–280] | **Drives O1/O2; conditions O4.** Count alone is not success; revenue contribution and owner cash must follow. |
| ICON Park as a replicable destination format | Management announcements | The November 5 opening includes Pokémon, Hello Kitty, Promise Pets, design/personalization and food concepts; no revenue, investment-return or replication target is disclosed. [F; W8; W4 lines 222–226] | **Conditions O1/O3/O4.** It is a test bed, not an outcome until economics are demonstrated. |
| Hard Rock and McDonald’s partnerships | Company announcement and call | Hard Rock is one London location beginning October 26; McDonald’s U.K. Happy Meals were described as awareness-building. No quantified recurring economics were disclosed. [F; W9; W4 lines 215–216] | **Conditions O1/O2.** They help `E` only if repeated and financially material. |
| E-commerce weakness and digital investment | Customers; analyst Q&A; management | H1 e-commerce demand fell 21.2%; the 10-K warns that increasing digital capex may fail to grow sales, and H1 corporate/DTC capex rose. [F; W1 pp. 12, 30; W2 pp. 14, 21–22] | **Conditions O3/O4/O5.** Digital recovery supports `C`; spending without recovery weakens `K`. Customer complaints remain unverified causation leads. |
| Tariffs, China response, oil and inventory | Analysts; news; management | Guidance includes $10–$11 million ongoing tariff cost at 12.5%; the filing says the ultimate tariff and macro impact cannot be estimated and may affect cost, demand and margin. [F; W2 pp. 24–25; W3; W4 lines 253–267] | **Conditions every ID; rejected standalone.** Realized effects enter `C`, `K` or `R`; the prior-period refund is not recurring profit. |
| Licensed characters, nostalgia and the 30th anniversary | Management; enthusiasts; news | Product licenses are limited-term and terminable. The company launched Mellow Moodies and a year-long 30th-anniversary vault program and is using Pokémon/Sanrio at ICON Park. [F; W1 p. 8; W8, W10] | **Conditions O1/O3/O5.** These are product and brand tests, not guaranteed barriers or backlog. |
| Rival experiential plush and collectibles | Trade press/social leads; company risk disclosure | Build-A-Bear names Jellycat and Pop Mart as competitors. Jellycat opened an experiential Nordstrom concept; Pop Mart reported H1 growth but a 45%–50% Q3 revenue decline, demonstrating both competition and fad volatility. [F; W1 p. 8; W15–W16] | **Conditions `C`; rejected standalone.** Substitution matters through observed demand and margin; rival volatility does not justify a one-direction BBW forecast. |
| CEO succession | Management announcement | Chris Hurt became CEO June 11 after 11 years at the company; the former CEO remains on the board, and CFO/growth roles expanded. [F; W7] | **Conditions O1–O4.** Planned internal succession changes execution probability but is not itself an economic outcome. |
| Dividends, buybacks and low cash | Management; investor forums | H1 returned $22.7 million, cash ended at $14.0 million, funded debt was zero, and the board later declared a $0.23 quarterly dividend. [F; W2 pp. 6, 24; W3; W11 Item 8.01] | **Conditions O4/O6 funding.** Financing distributions do not enter owner cash; they affect liquidity only. |
| Acquisition, backlog or material regulatory action | Required management-topic review | No pending acquisition or quantified backlog was found. The remaining U.K. customs dispute was stated not to be materially adverse; the 10-Q reported no material risk-factor change. [F; W2 pp. 16, 27] | **Rejected for lack of current evidence.** Any later event is assigned by the partition rule rather than receiving probability from an unevidenced thesis. |