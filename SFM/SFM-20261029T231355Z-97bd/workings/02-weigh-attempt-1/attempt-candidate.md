# SFM — Weigh

**Valuation date:** October 29, 2026, America/Chicago.  
**Security:** Sprouts Farmers Market, Inc. common stock, $0.001 par value, Nasdaq Global Select Market, ticker SFM.

This stage sets operating outcomes and unconditional probabilities only. It does not use the market quote, consensus, analyst ratings, estimates, or price targets and does not run a DCF.

## Finding

The central uncertainty is not whether Sprouts can open stores. It is whether the established-store traffic problem can be repaired without surrendering the economics that financed expansion.

That divergence is already observable: Q3 2026 total sales grew 5% and new stores contributed $128.8 million, while comparable sales fell 0.9%, comparable transactions fell 3.3%, and ticket rose 2.5%. Management said traffic, units and frequency had failed to recover against easier comparisons and characterized the pressure as not cyclical, while recent new-store vintages continued to perform well.

I retain five causal outcomes:

- An engagement and personalization flywheel.
- A conventional, margin-costly value repair.
- Expansion that masks an unrepaired core.
- Broad core erosion.
- A separately valued capital failure.

The probabilities are **14%, 39%, 31%, 15%, and 1%**, respectively. They are disclosed subjective judgments from primary evidence, not empirical frequencies.

Research established no structural moat. Consequently, none of the outcomes may assume a perpetual return on new capital above the 9.18% common-equity hurdle merely because SFM recently earned high margins or ROIC. The model stage must fade excess returns unless later evidence establishes a structural barrier.

## Evidence and calculations

Facts are labeled **sourced facts**, arithmetic from cited inputs is **derived**, and scenario ranges and probabilities are **judgments**. Dollar amounts are millions unless noted.

Owner cash flow uses:

`normalized common net income + D&A − capex − working-capital investment − other identified reinvestment`

SBC remains an expense and is not added back. Owner-cash margin is owner cash flow divided by revenue.

PowerShell `[decimal]` arithmetic, run October 29, 2026 at 18:25:44 CDT, reproduced the material calculations:

```text
Known test: 2 + 3 = 5

Probability sum:
0.14 + 0.39 + 0.31 + 0.15 + 0.01 = 1.00

Q2 FY26 EBIT-guidance midpoint:
(675 + 685) / 2 = 680

Q3 FY26 EBIT guidance:
605
Change = 605 - 680 = -75
Percentage change = -75 / 680
                  = -11.02941176470588235294117647%

Q2 FY26 EPS-guidance midpoint:
(5.32 + 5.40) / 2 = 5.36

Q3 FY26 EPS guidance:
4.80
Change = 4.80 - 5.36 = -0.56
Percentage change = -0.56 / 5.36
                  = -10.44776119402985074626865672%

TTM owner-cash margin:
271.143 / 9,108.394
= 0.029768475101099052149039666
= 2.9768475101099052149039666%

Core-repair branch:
0.14 + 0.39 = 0.53

No-core-repair or distress branch:
0.31 + 0.15 + 0.01 = 0.47

Within repaired paths:
O1 = 0.14 / 0.53 = 26.4150943396%
O2 = 0.39 / 0.53 = 73.5849056604%

Within solvent unrepaired paths:
O3 = 0.31 / 0.46 = 67.3913043478%
O4 = 0.15 / 0.46 = 32.6086956522%
```

### Source register

- **S1 — SEC, Sprouts Farmers Market, Inc., Form 10-Q for the quarter ended September 27, 2026, filed October 28, 2026.** [Filing](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000060/sfm-20260927.htm). Locators: MD&A pp. 21–28, especially the comparable-store and transaction tables; Liquidity and Capital Resources, pp. 30–32; Note 6, Commitments and Contingencies. Retrieved October 29, 2026, 18:11–18:25 CDT.

- **S2 — Sprouts Farmers Market, “Q3 2026 Earnings Call,” October 28, 2026.** [Management remarks and Q&A transcript/audio hosted by StockAnalysis/Quartr](https://stockanalysis.com/stocks/sfm/transcripts/718715-q3-2026/). Locators: CFO prepared remarks, transcript lines 132–148; incoming-CEO remarks, 153–171; affordability-test Q&A, 179–209 and 389–418; new-store/core divergence, 224–243 and 252–278; loyalty, e-commerce and data, 476–526; competition, 571–591. Retrieved October 29, 2026, 18:11–18:25 CDT. Management’s spoken statements are primary content; the transcript is a third-party reproduction. Quantitative claims were checked against S1 or company exhibits where available.

- **S3 — SEC, Sprouts Farmers Market, Exhibit 99.1, “Reports Second Quarter 2026 Results,” July 29, 2026.** [Exhibit](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000036/sfm-20260628xex991.htm). Locator: “Third Quarter and Full-Year 2026 Outlook,” exhibit lines 36–60. Retrieved October 29, 2026, 18:18 CDT.

- **S4 — SEC, Sprouts Farmers Market, Exhibit 99.3, “Investor Deck July 2026.”** [Exhibit](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000036/sfm-ex993.htm). Locators: slides 9–16, white space, supply chain, new-store economics and long-term targets; slides 19–22, Sprouts Brand, e-commerce and rewards. Retrieved October 29, 2026, 18:11–18:25 CDT.

- **S5 — SEC, Sprouts Farmers Market, Form 8-K dated August 31, 2026.** [Filing](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000041/sfm-20260831.htm). Locator: Item 5.02, “Chief Executive Officer Succession.” Retrieved October 29, 2026, 18:11 CDT.

- **S6 — SEC, Sprouts Farmers Market, Form 8-K dated October 12, 2026.** [Filing](https://www.sec.gov/Archives/edgar/data/1575515/000157551526000051/sfm-20261012.htm). Locator: Item 5.02, CTO departure. Retrieved October 29, 2026, 18:11 CDT.

- **S7 — Walmart Inc., Exhibit 99.2 to Form 8-K, “Q2 FY27 Financial Presentation,” August 20, 2026.** [Company filing exhibit](https://stock.walmart.com/sec-filings/all-sec-filings/content/0000104169-26-000145/earningspresentationfy27.htm). Locator: slide 11, Walmart U.S. comparable sales and share gains. Retrieved October 29, 2026, 18:11 CDT.

- **S8 — Amazon, “Amazon doubles down on online grocery delivery and Whole Foods Market expansion,” May 12, 2026.** [Company announcement](https://www.aboutamazon.com/news/company-news/amazon-fresh-go-stores-closing-expanding-whole-foods). Locator: “Key takeaways.” Retrieved October 29, 2026, 18:11 CDT.

- **O1 — Grocery Dive, “Sprouts ‘must evolve faster,’ incoming CEO tells investors,” October 29, 2026.** [Trade-press report](https://www.grocerydive.com/news/sprouts-farmers-market-third-quarter-earnings-affordability-pricing-strategy/873111/). Locators: “Dive Brief” and “Dive Insight.” Retrieved October 29, 2026, 18:24 CDT. Used to identify topics, not to select assumptions.

- **O2 — r/Sproutsfarmersmarket, “Suddenly Cut Hours — I won’t make it,” October 2026.** [Practitioner discussion](https://www.reddit.com/r/Sproutsfarmersmarket/comments/1x8s0ma/suddenly_cut_hours_i_wont_make_it/). Locators: comments describing reduced hours, lean crews and post-opening staffing reductions. Retrieved October 29, 2026, 18:24 CDT. These anonymous anecdotes are unverified leads, not sourced company facts.

## Starting evidence

### Financial and operating baseline

- **Sourced and derived:** TTM revenue was $9,108.394 and TTM owner cash flow was $271.143, producing a **2.97685% owner-cash margin**. Owner-cash margins were 4.17% in 2021, 3.68% in 2022, 2.96% in 2023, 5.22% in 2024 and 5.08% in 2025; the 2019–2025 range was 2.87%–5.80%. These define an evidence range, not a forecast.

- **Sourced fact:** SFM ended Q3 with 504 stores after opening 15 and closing one during the quarter. It opened 28 and closed one during the first 39 weeks. Q3 comparable sales were -0.9%, transactions -3.3%, and ticket +2.5%. New stores contributed $128.8 to quarterly sales, exceeding the $104.3 total sales increase. First-39-week comps were -1.2%, while new stores contributed $403.6. New-store contribution, not established-store demand, currently drives reported growth. [S1, MD&A pp. 22–28]

- **Sourced fact:** Management said the 2026 vintage was outperforming expectations, recent vintages were comping positively, and the pipeline contained more than 105 executed leases and 160 approved stores. [S2, prepared remarks]

- **Sourced fact:** July four-wall targets were $13 of annualized first-year sales, 20%–25% growth during the following four years, approximately 8% year-five EBITDA margin and a low-to-mid-30% year-five cash-on-cash return. The company explicitly calls these targets, not projections or disclosed actual cohort results. [S4, slide 14]

- **Sourced fact:** July’s long-term targets were approximately 10% annual unit growth, low-single-digit comps and stable EBIT margins. By October, management said 2027 unit growth must be balanced against investment in the core. The July targets therefore size upside rather than establish a baseline. [S2; S4, slide 15]

- **Sourced fact:** Q3 gross margin declined 50 basis points to 38.2%, with shrink, lower sales, the outbreak and fuel partly offset by self-distribution. Fixed-cost deleverage affected SG&A. First-39-week new-store expenses increased $127.1 and e-commerce fees increased $8.1. These are the causal links from weak transactions and expansion to owner cash. [S1, p. 27; S2, lines 137–138]

- **Sourced and derived:** The latest balance sheet had $228.664 cash, no revolver borrowing and $600 of revolver capacity. Research identified $78.664 of excess cash after a $150 minimum operating balance and $133.086 of finance obligations. SFM generated $555.127 of first-39-week operating cash flow, expected to self-fund approximately $310 of FY26 capex and had no long-term debt outstanding. This makes near-term capital failure remote, although lease commitments, repurchases and a ten-year horizon prevent assigning zero probability. [S1, Liquidity and Capital Resources]

### Guidance reset

- **Sourced fact:** July guidance was 5.5%–6.5% FY26 sales growth, -0.5% to +0.5% comparable sales, $675–$685 EBIT and $5.32–$5.40 diluted EPS. [S3]

- **Sourced fact:** October guidance, on the same 52-week basis, was approximately 4.3% sales growth, -1.7% comps, $605 EBIT, $4.80 EPS, 42 net openings and approximately $310 capex. Q4 guidance was -2% to -4% comps and $0.47–$0.51 EPS. [S2, lines 142–148]

- **Derived:** EBIT guidance fell $75, or 11.03%, from the July midpoint; EPS guidance fell $0.56, or 10.45%. This rapid reset indicates that the traffic and margin problem is more than a narrow forecasting miss.

- **Sourced fact:** Management expects affordability, technology and supply-chain investments to pressure near-term margins. Its hope that EBIT margin remains above 5% is contingent on customer response, not a contractual or evidenced floor. [S1, p. 21; S2, lines 144–148 and 361–418]

## Candidate mechanisms investigated

### Affordability repair

**Supporting evidence:** The national reset targets three specific gaps: affordable entry prices, high-frequency trust-builders such as conventional produce, and target-customer key-value items. Prior item/category tests produced unit responses. Sprouts Brand can provide opening-price items, while self-distribution may partly fund lower prices. The company has the liquidity to invest. [S1; S2]

**Contrary evidence:** Management conceded that earlier tests were too narrow and did not improve total-store traffic. Weakness spread from less-engaged customers to softer trips and smaller baskets among core customers and across income cohorts. Management characterized the failure to recover as non-cyclical and has not issued 2027 guidance. Competition is intensifying in conventional produce. [S2, lines 142–148, 257–266, 323–341, 389–418 and 571–591]

**Disposition:** Retained but split by mechanism. A price-and-assortment repair that restores transactions while accepting lower economics is **O2 Value Repair**. A repair accompanied by measured loyalty and personalization adoption that raises repeat behavior is **O1 Health Flywheel**. This is not a renamed high/low margin ladder: O1 requires an additional customer-engagement mechanism.

### Expansion while the core remains weak

**Supporting evidence:** This divergence already exists. New stores more than explained the Q3 sales increase; recent vintages reportedly comp positively; and 105 executed leases provide near-term opening momentum. The smaller-box targets provide a credible expansion mechanism. [S1; S2; S4]

**Contrary evidence:** Targets are not actual cohort disclosures. New stores add pre-opening expense, labor, D&A and capex before maturity. Management may slow openings to fund core repairs, and cannibalization is an identified drag. With no structural moat, new markets remain exposed when rivals improve assortment, produce, delivery or price.

**Disposition:** Retained as **O3 Expansion Mask** only when established-store traffic remains unrepaired but store-count growth, revenue growth and positive owner cash continue. If core and rollout economics both fail, the path is O4.

### Loyalty, data, e-commerce and private label

**Supporting evidence:** Sprouts Brand reached approximately 26% of sales; e-commerce grew 12% and exceeded 16% of sales; and the July deck said identified customers generated about 55% of sales, with rewards members shopping more often and spending more. These elements could reinforce one another: private label supports value, loyalty identifies demand, personalization raises frequency, and omnichannel broadens access. [S2; S4, slides 19–22]

**Contrary evidence:** Management said the loyalty program was only about one year old, progress was not sufficiently advanced, and the company had barely begun using its data. Research found no present switching-cost or proprietary-data moat. E-commerce also carries incremental fees, while rivals have loyalty programs, private labels and delivery systems. [S1; S2, lines 476–483]

**Disposition:** Retained only as O1’s observable mechanism. It is not a baseline assumption or a structural terminal moat. Growth in one channel alone does not qualify.

### Competitive response and substitution

**Downside evidence:** Walmart reported U.S. comparable sales growth of 2.6%, transactions growth of 1.5%, e-commerce growth of 24% and share gains across categories and income tiers. Amazon plans more than 100 Whole Foods openings over the next several years and is expanding same-day grocery reach. SFM management acknowledged intensifying produce competition and customer movement toward value channels. [S2; S7; S8]

**Contrary evidence:** Amazon’s decision to close Amazon Fresh and Go locations demonstrates that physical grocery formats are difficult to execute. SFM’s differentiated assortment, smaller box and current new-store reception are genuine product merits, but they are not barriers preventing replication or substitution.

**Disposition:** Competition is a cause within O2–O4, not a separate outcome. Successful response gives O2; expansion temporarily outrunning substitution gives O3; persistent share loss gives O4.

### Leadership, technology and store execution

**Supporting evidence:** Nick Konat becomes CEO January 4, 2027, after serving as COO with responsibility for operations, merchandising, marketing, supply chain and innovation. Jack Sinclair becomes executive chair. This provides continuity with authority to reset pricing and operations. [S5]

The CTO stepped down October 12 but remains an adviser through March 2027, with no disclosed disagreement. [S6]

**Contrary evidence and outside lead:** The data and AI program requires execution during a technology-leadership transition. Anonymous employee discussions describe reduced hours and lean staffing, including post-opening reductions at new stores. These reports are nonrepresentative and unverified. Filed evidence does verify store-labor pressure, shrink, fixed-cost deleverage and management’s desire to simplify execution. [O2; S1; S2]

**Disposition:** Leadership, staffing and technology are conditions inside O1–O4. The anecdotes specify metrics to monitor—service, freshness, in-stock levels, shrink, productivity and cohort maturity—but do not independently change probabilities.

### Liquidity, litigation and capital failure

**Resilience evidence:** Positive cash generation, cash on hand, unused revolver capacity and no funded long-term debt materially reduce near-term insolvency risk. [S1]

**Residual risk:** A ten-year path could still contain severe operating losses, lease burdens, imprudent repurchases, food-safety or cyber losses, or loss of credit access. Harvest Sherwood and shareholder litigation are disclosed, but no evidence supports treating litigation as a separate operating future. [S1, Note 6]

**Disposition:** Retain **O5 Capital Failure** as a separately tested default, restructuring or liquidation mechanism with a 1% probability. Litigation affects an outcome only through actual operating or cash consequences.

### Rejected or folded candidates

- Generic bull/base/bear cases and uniform growth or margin bands are rejected because they describe results rather than mechanisms.

- Cyclospora or another food-safety event is cross-cutting. The 2026 event reduced Q3 comps by approximately 60 basis points, but future events are assigned based on their effects on traffic, cash and solvency.

- Macro weakness, tariffs, inflation/deflation, cyber incidents and regulation are conditions within outcomes, not separate outcomes.

- No pending SFM acquisition or sale was disclosed in the latest 10-Q or subsequent reviewed 8-Ks. A future solvent transaction follows the missing-data rule below; a creditor-driven transaction is O5.

- Management’s long-term targets size O1/O2’s upper operating paths but are explicitly targets rather than projections.

- The new-store pipeline is not a moat. Executed leases provide rollout visibility and obligations, but do not prevent rival entry.

## Economic sizing

All ranges are **judgments**, anchored to the 2.98% TTM owner-cash margin, the 2.87%–5.80% observed 2019–2025 range, disclosed affordability investment and the July store-growth targets. They are not DCF schedules.

| ID | Revenue and operating mechanism | Owner-cash margin |
|---|---|---|
| O1 | P1–P2 price, technology and supply-chain investment. By P3–P5 established-store transactions turn positive, annual unit growth is generally 8%–10%, and loyalty/personalization and omnichannel add frequency. Revenue grows approximately 7%–10% before slowing as the footprint expands. Without a newly proven structural moat, excess returns fade beyond the explicit period. | Approximately 1%–3% in P1–P2, recovering to a **4.5%–6.0% P6–P10 average**. The upper end requires engagement offsets, not price alone. |
| O2 | Broad price and assortment changes restore core transactions, but part of the gross-margin concession is permanent. New stores remain productive while openings are balanced against core investment. Revenue subsequently grows approximately 4%–7%. | Approximately 1%–3% in P1–P2 and a **2.5%–4.0% P6–P10 average**, below the 2024–2025 owner-cash margins. |
| O3 | Established-store transactions remain weak; 6%–9% unit growth and maturing cohorts keep total revenue positive, initially around 2%–5%. Pre-opening expense, capex, shrink and fixed-cost deleverage absorb much of the contribution. | Approximately 1%–2.5% in P1–P2 and a **0.5%–3.0% P6–P10 average**, positive but volatile. |
| O4 | Affordability and assortment changes do not restore core demand. Competition, execution problems and lower velocity worsen freshness and shrink. New-store productivity also weakens or unit growth generally falls below 4%; revenue ranges approximately from -3% to +2%, with closures and impairments possible. | **-2.0% to +1.5% average in P6–P10**. Repurchases cease before essential liquidity is consumed. Solvent impairment remains O4. |
| O5 | Cash losses, leases, other funding obligations or a severe shock exhaust liquidity and cause default, restructuring or liquidation. | A continuing owner-cash margin is not meaningful after the trigger. Recovery, priority claims and dilution require a separate model-stage recovery valuation. |

## Probability judgments

- **O1 Health Flywheel — 0.14.** Support comes from private-label penetration, e-commerce growth, identified-customer share, productive new stores and current cash generation. Against it, loyalty is early, prior price tests did not move whole-store traffic, competitors possess similar tools and no data or switching moat is proven. O1 represents 26.42% of the 53% core-repair branch.

- **O2 Value Repair — 0.39.** Support comes from item/category responses, three specific pricing levers, private label as an entry-price tool, self-distribution offsets and sufficient financial capacity. Against it, traffic weakness has spread across customer groups, the current strategy failed, guidance reset quickly and competition is strengthening. O2 receives 73.58% of repaired paths because a conventional price-funded repair requires less evidence than a data flywheel.

- **O3 Expansion Mask — 0.31.** This mechanism is already observable and the lease pipeline gives it momentum. Against it, cohort economics are presented as targets, growth consumes capital, management may slow openings and no moat protects new markets. Among the 46% solvent paths without core repair, 67.39% retain sufficient rollout economics and cash generation for O3.

- **O4 Core Erosion — 0.15.** Support comes from three negative-comp quarters, -3.3% Q3 transactions, spreading core-customer softness, management’s non-cyclical diagnosis, shrink and fixed-cost feedback, and rival investment. Current new-store success, liquidity and private-label/e-commerce growth argue against a higher probability. O4 represents 32.61% of solvent no-repair paths.

- **O5 Capital Failure — 0.01.** The supporting mechanisms are long-horizon tails: operating collapse, lease burden, shock or capital-allocation error. No funded debt, positive cash generation, cash, unused revolver capacity and discretionary repurchases make it remote but not impossible.

The probability sum was reproduced as exactly **1.00** without rescaling; the probabilities were selected individually and checked afterward.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Engagement and ordinary price repair separated because the former requires an additional observed mechanism | O1 | Unset → 0.14 | Not set → not set |
| Specific pricing tools support repair, but prior tests did not move total-store traffic | O2 | Unset → 0.39 | Not set → not set |
| Current new-store/core divergence and the contractual pipeline support expansion without repair | O3 | Unset → 0.31 | Not set → not set |
| Non-cyclical traffic diagnosis, rival response and operating deleverage support a solvent erosion path | O4 | Unset → 0.15 | Not set → not set |
| Strong liquidity makes default remote but not impossible over ten years | O5 | Unset → 0.01 | Not set → not set |

## Partition rule

### Periods and measurements

The valuation instant is October 29, 2026.

| Period | Twelve-month endpoint |
|---|---|
| P1 | 2027-10-29 |
| P2 | 2028-10-29 |
| P3 | 2029-10-29 |
| P4 | 2030-10-29 |
| P5 | 2031-10-29 |
| P6 | 2032-10-29 |
| P7 | 2033-10-29 |
| P8 | 2034-10-29 |
| P9 | 2035-10-29 |
| P10 | 2036-10-29 |

At every endpoint, use the latest trailing-twelve-month information covering that date rather than SFM’s fiscal-year label.

1. **Comparable transactions:** Use reported comparable transaction count. If that ceases, use reported traffic; if neither is available, use comparable sales as the conservative fallback. “Core repaired” means this measure is nonnegative in at least five of P2–P10 and is nonnegative in P9 or P10.

2. **Owner-cash margin:** Use normalized common net income + D&A − capex − working-capital investment − other identified reinvestment, divided by revenue. SBC is not added back. Multi-period tests use the arithmetic mean of annual margins.

3. **Engagement step-up:** At least two of these three tests must be reached by P5 and still be met at P10:

   - Sprouts Brand is at least 30% of sales, versus approximately 26% in 2025/2026.
   - E-commerce is at least 20% of sales, versus more than 16% in Q3 2026.
   - Identified customers generate at least 65% of sales and members are still reported to transact more often or spend more, versus approximately 55% at the end of 2025.

   These thresholds are classification judgments. A metric that management stops disclosing cannot satisfy O1 unless an audited filing or acquirer disclosure supplies it.

4. **Strong rollout:** Year-over-year store-count growth is at least 8% in at least three of P2–P5.

5. **Continuing rollout:** Year-over-year store-count growth is at least 6% in at least three of P2–P5.

6. **Solvent acquisition or disclosure loss:** If SFM is acquired while solvent and standalone disclosure ceases, use separately reported SFM data from the acquirer where available. Otherwise carry the final available trailing-twelve-month operating measures forward solely for classification. Transaction consideration never affects outcome assignment. A creditor-driven sale or distressed exchange is tested under O5.

### Ordered assignment test

Test in this order and stop at the first satisfied condition:

1. **O5 Capital Failure:** At any time in P1–P10, SFM enters Chapter 7, Chapter 11 or an equivalent proceeding; commences a court- or creditor-supervised restructuring or distressed exchange; liquidates substantially all operations; or has a payment or covenant default unresolved for more than 90 days. O5 triggers immediately.

2. **O1 Health Flywheel:** No O5 trigger; core repaired; engagement step-up satisfied; strong rollout satisfied; and average P6–P10 owner-cash margin is at least 4.0%.

3. **O2 Value Repair:** No O5 trigger and O1 not met; core repaired; and average P6–P10 owner-cash margin is greater than zero.

4. **O3 Expansion Mask:** No O5 trigger, O1/O2 not met, and core not repaired; continuing rollout satisfied; revenue is higher year over year in at least three of P2–P5 and P5 revenue exceeds P1 revenue; and average P2–P10 owner-cash margin is greater than zero.

5. **O4 Core Erosion:** Every remaining future, including a solvent core repair that consumes cash on average, an unrepaired core without continuing profitable rollout, or a solvent wind-down.

Macro, tariff, inflation/deflation, food-safety, cyber, regulatory, labor, technology and competitive shocks are not separate outcomes. They are assigned by the operating tests. A shock causing a restructuring or default is O5; a temporary shock leaving repair and cash tests intact remains O1/O2; one obscured by new-store growth can be O3; persistent impairment falls to O4.

**Overlap and coverage:** O5 preempts every operating outcome. O1 is removed before O2. O2 requires core repair while O3 requires no core repair. O4 is the residual. Every pair is therefore disjoint, and the ordered tests plus residual cover every future, including missing disclosure, solvent sale and cross-cutting shocks.

### Outcomes

| ID | Name | Operating path | Probability | Rationale |
|---|---|---|---:|---|
| O1 | Health Flywheel | Affordability restores core transactions; loyalty/data, private label and omnichannel demonstrably raise engagement; strong rollout continues; P6–P10 owner-cash margin averages at least 4%. | 0.14 | Private-label, e-commerce and new-store evidence is real, but loyalty is early, prior tests did not move whole-store traffic and no structural moat is proven. |
| O2 | Value Repair | Broader price and assortment changes restore core transactions; new stores remain productive, but part of the gross-margin concession is permanent and engagement does not meet O1. | 0.39 | Most plausible repair mechanism given the pricing levers and financial capacity; constrained by broad traffic softness and competition. |
| O3 | Expansion Mask | Core traffic is not repaired, yet store growth, cohort maturation and positive owner cash keep reported revenue growing through P5. | 0.31 | This divergence already exists and the lease pipeline supplies momentum; cohort targets remain unverified and capex/deleverage constrain cash conversion. |
| O4 | Core Erosion | Core demand remains impaired and rollout also fails the positive-growth and cash tests; closures, impairment and solvent contraction follow. | 0.15 | Non-cyclical traffic weakness, competition and shrink/fixed-cost feedback support the path; liquidity and current new-store success argue against a higher weight. |
| O5 | Capital Failure | Default, creditor/court restructuring, distressed exchange or liquidation interrupts the going concern. | 0.01 | Required separate tail path; ten-year shocks are possible, but no funded debt, current cash generation and unused liquidity make it remote. |

### Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Affordability reset and whether tests moved total-store traffic | Analysts in Q3 call Q&A; trade press; management | Management said earlier tests produced item/category response but were too narrow to change total traffic; national pricing changes begin in January. [S2, lines 179–209 and 389–418] | **Drives O1/O2/O4.** Whole-store transaction recovery distinguishes repair. Ratings, targets, consensus and market reaction were excluded. |
| Strong new stores versus weakening core stores | Analysts in Q3 Q&A; management | New stores added $128.8 against a $104.3 total sales increase; management called the divergence unusual and disclosed 105 executed leases and more than 160 approved sites. [S1; S2] | **Drives O3** and conditions O1/O2. It is an observed causal split rather than a growth band. |
| Potentially slower unit growth to fund core repair | Analyst Q&A; management | CFO said new stores are high-return vehicles but capital must be balanced against traffic and core needs; July targets called for approximately 10% unit growth. [S2; S4] | **Conditions O1–O4.** Classification uses observed store growth rather than assuming the target. |
| Margin floor and funding price investment | Analysts in Q3 Q&A; management | Management hopes EBIT remains above 5%, with price investment partly offset by supply chain, media and self-help, but customer response remains untested. [S2, lines 200–209 and 361–418] | **Conditions O1/O2/O3; rejected as a guaranteed floor.** Owner-cash margin, not EBIT alone, sizes the outcomes. |
| Loyalty, first-party data, media and personalization | Analysts; management | Identified customers were approximately 55% of sales at the end of 2025; management said the program was about one year old and data use had barely begun. [S4, slide 22; S2, lines 476–483] | **Drives O1 only when measured engagement tests are met; otherwise conditions O2/O3.** Prospective benefit is not a present moat. |
| E-commerce growth and agentic shopping | Analysts; management | E-commerce grew 12% to more than 16% of sales with larger omnichannel baskets; management had not observed an adverse agentic-shopping effect. [S2, lines 502–526 and 552–563] | **Conditions O1/O2/O3.** Channel growth alone is not an outcome, and incremental fees remain in cash economics. |
| Private-label expansion and self-distribution | Management; trade press | Sprouts Brand was approximately 26% of sales; self-distribution partly offset Q3 pressure; management plans selected private-label self-distribution. [S2; S4, slides 10 and 19] | **Conditions O1/O2.** It can fund value and differentiation, but research found no structural barrier. |
| Intensifying grocery competition | Analyst Q&A; news; competitor announcements | SFM acknowledged produce competition; Walmart reported transaction and share gains; Amazon plans more than 100 Whole Foods stores and broader delivery. [S2; S7; S8] | **Drives O2/O4 and conditions O3.** Rival action is causal evidence rather than a standalone outcome. |
| CEO succession and CTO transition | Company announcements; call Q&A | Konat becomes CEO January 4, 2027 after serving as COO; Sinclair becomes executive chair. The CTO departed without disclosed disagreement and advises through March 2027. [S5; S6] | **Conditions O1–O4.** Continuity supports execution while the technology transition adds delivery risk; neither independently defines an outcome. |
| Store labor hours and execution | Employee social discussion; management | Anonymous posts allege hours cuts; filings and management verify labor pressure, shrink and fixed-cost deleverage but do not verify systematic understaffing. [O2; S1; S2] | **Conditions O3/O4; unverified lead.** Monitor service, freshness, shrink and cohort maturity. Anecdotes do not independently change probabilities. |
| Cyclospora and future food-safety disruption | Management; analyst Q&A; news | Management estimated approximately 60 basis points of Q3 comp pressure and said the effect was fading; filings identify broader traffic problems. [S1; S2] | **Rejected as a standalone outcome.** Assigned by resulting core, cash and solvency tests. |
| Litigation and shareholder claims | News/social discussion; filing | Note 6 discloses Harvest Sherwood and shareholder matters; management’s recorded estimates were not material and some losses could not be estimated. [S1, Note 6] | **Rejected as standalone.** Actual cash or operating consequences enter whichever outcome’s tests they change. |
| M&A or strategic sale | Outside speculation check; company filings | No pending acquisition or sale was disclosed in the latest 10-Q or subsequent reviewed 8-Ks. [S1; S5; S6] | **Rejected as an evidence-supported outcome.** A future solvent sale follows the carry-forward rule; a distressed sale is O5. |