# BBW — Weigh stage

**Security and date:** Build-A-Bear Workshop, Inc. common stock, NYSE: BBW. Valuation date **November 9, 2026**, obtained with PowerShell `Get-Date`.

**Evidence notation:** **Fact** means directly sourced; **Derived** means reproduced from cited inputs; **Judgment** means an analytical choice. Sources were retrieved November 9, 2026, 15:55–16:12 CST. Outside ratings, estimates, price targets and BBW’s market quote were excluded from probabilities and economics. No reverse DCF was used.

The retained distribution is:

- **O1 Brand platform — 15%**
- **O2 Store engine — 41%**
- **O3 External pivot — 18%**
- **O4 Managed contraction — 23%**
- **O5 Solvency break — 3%**

The probabilities sum directly to **1.000000000**, without rescaling. Calculations are reproducible in [02-weigh-outcomes.ps1](C:/Users/Dylan/projects/company-reports/BBW/BBW-20261109T213921Z-ac9d/workings/02-weigh-outcomes.ps1).

## Prominent correction to research

The research-stage statement that store cohort investment and returns were not disclosed was wrong.

**Fact:** Build-A-Bear’s May 2026 investor presentation reports fiscal-2025 results for corporate stores opened in 2019–2022:

- Discovery stores: $1.015 million average revenue, $290,000 four-wall EBITDA, 29% four-wall margin and $280,000 average net investment.
- Concourse/shop-in-shop stores: $915,000 average revenue, $210,000 four-wall EBITDA, 23% four-wall margin and $54,000 average net investment.

These imply company-presented cash-on-cash returns of 104% and 391%, respectively. They are non-GAAP, exclude corporate overhead, cover stores that survived and operated a full year in 2025, and do not disclose 2023–2026 cohorts. They support a real store-expansion mechanism but do not prove that current openings will reproduce the results or establish a competitive barrier. [Build-A-Bear, “Investor Presentation,” pp. 14 and 24](https://ir.buildabear.com/static-files/62fbc2db-5335-416c-ac50-8434771bd665).

## Starting economics

**Derived:** TTM segment revenue is:

- DTC: $485.956m FY2025 + $220.010m H1 FY2026 − $234.224m H1 FY2025 = **$471.742m**.
- Commercial: $38.750m + $19.034m − $16.260m = **$41.524m**.
- International franchise: $5.126m + $1.517m − $2.158m = **$4.485m**.
- Total: **$517.751m**; commercial plus franchise is **$46.009m, or 8.89%**.

The source figures are in the fiscal-2025 segment disclosures and latest interim segment and MD&A tables. [Build-A-Bear FY2025 10-K, MD&A pp. 29–31 and Note 15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm); [Q2 FY2026 10-Q, Note 11 pp. 14–15 and MD&A pp. 20–23](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm).

**Derived owner cash context:**

- Reported TTM: $51.576m net income + $15.698m D&A − $34.638m capex − $10.620m working-capital investment − $0.338m other film reinvestment + zero net borrowing = **$21.678m**, or **4.19% of revenue**.
- Approximate normalization: removing the disclosed $7.000m prior-year tariff benefit at management’s 24% tax-rate guidance reduces net income by $5.320m. Approximate owner cash becomes **$16.358m, or 3.16%**. This is a derived approximation because the exact tax attached to that refund was not separately filed.

SBC remains expensed in net income and is not added back.

## What decides the future

### Core-store productivity

**Supporting evidence:** Fiscal 2025 DTC revenue rose 5.6%; existing stores contributed $17.2m and new stores $15.9m. The disclosed mature cohorts show attractive four-wall returns, while shorter and variable-rent leases provide some ability to adjust the fleet. [FY2025 10-K, MD&A pp. 30–32](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm); [investor presentation, pp. 13–14](https://ir.buildabear.com/static-files/62fbc2db-5335-416c-ac50-8434771bd665).

**Contrary evidence:** In H1 FY2026, existing stores reduced DTC revenue by $18.450m and digital sales by $4.018m; new stores added only $7.679m. Q2 existing-store weakness, e-commerce softness and promotions produced occupancy deleverage. Management said domestic traffic lagged broader U.S. traffic and acknowledged that summer products strayed too far from the customizable core. [Q2 10-Q, MD&A pp. 21–23](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm); [Q2 call, prepared remarks and Beder/Cox Q&A](https://www.fool.com/earnings/call-transcripts/2026/08/31/build-a-bear-bbw-q2-2026-earnings-call-transcript/).

**Disposition:** Retained as the O2 mechanism and a necessary component of O1.

### Commercial, partner and franchise scaling

**Supporting evidence:** Commercial revenue grew from $4.4m in FY2020 to $38.8m in FY2025 while partner-operated locations rose from 56 to 178. FY2025 commercial segment contribution was $20.589m on $38.750m revenue, a 53.1% segment contribution margin. Partners finance their real estate, labor and inventory, which they purchase wholesale. International franchise locations increased from 77 to 109 during FY2020–2025. [Investor presentation, pp. 13, 15–16](https://ir.buildabear.com/static-files/62fbc2db-5335-416c-ac50-8434771bd665); [Q2 10-Q, pp. 19–20](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm).

A new Hard Rock Cafe Piccadilly Circus shop opened in October, demonstrating continued partner access, although no contract economics were disclosed. [Build-A-Bear, “Becomes First Brand Partner to Open a Store Experience Inside Hard Rock Cafe Piccadilly Circus,” October 21, 2026](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-becomes-first-brand-partner-open-store).

**Contrary evidence:** H1 commercial plus franchise revenue grew 11.6%, but Q2 declined 9.0%. Fourteen partner shops closed in H1 against thirteen openings. Management says wholesale remains program-driven, lacks broad replenishment capability and has developed more slowly than expected. The prior multimillion-dollar Walmart order was not repeated, taking commercial guidance from at least 20% growth to approximately flat. [Q2 10-Q, pp. 20–22](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm); [Q2 call, Moore and Gibas Q&A](https://www.fool.com/earnings/call-transcripts/2026/08/31/build-a-bear-bbw-q2-2026-earnings-call-transcript/).

**Disposition:** Retained as O3 rather than assumed automatically additive to DTC.

### Brand, adults, licensing and destination retail

**Supporting evidence:** Company research reports that approximately 40% of sales are to teens and adults, approximately 80% of store visits are planned and Build-A-Bear has more than 20 million loyalty/data contacts. Those figures are company-sponsored and do not establish willingness to pay or retention. Management has launched the 30th-anniversary program, Mellow Moodies for teens and young adults, new Sanrio assortments, Hard Rock and McDonald’s collaborations, and the 30,000-plus-square-foot ICON Park flagship. ICON Park opened on November 5 and now appears on the official store locator. [Investor presentation, pp. 4–6](https://ir.buildabear.com/static-files/62fbc2db-5335-416c-ac50-8434771bd665); [Q2 call, prepared remarks](https://www.fool.com/earnings/call-transcripts/2026/08/31/build-a-bear-bbw-q2-2026-earnings-call-transcript/); [ICON Park announcement](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-unveils-three-specialty-shop-experiences); [official ICON Park store listing](https://www.buildabear.com/locations?StoreID=530).

**Contrary evidence:** The company’s summer product miss, subsequent promotions and continued web weakness show that awareness does not assure product acceptance. Its 10-K describes low industry entry barriers and licensing relationships of limited terms that can be terminated. Pop Mart illustrates both competitive intensity and category volatility: plush revenue rose 560.6% in 2025, but company-reported Q3 2026 revenue subsequently declined 45%–50%, including 70%–75% in America. This does not prove a direct loss of BBW sales to Pop Mart; it shows how quickly collectible demand can reverse. [BBW FY2025 10-K, pp. 8–13](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm); [Pop Mart 2025 annual report, p. 29](https://prod-out-res.popmart.com/cms/ANNUAL_REPORT_2025_bd4e173872.pdf); [Pop Mart HKEX Q3 2026 update, p. 1](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1027/2026102700268.pdf).

**Disposition:** Retained as O1, but only if external channels become additive rather than substituting for DTC.

### Managed contraction versus failure

**Fact:** BBW had no revolver borrowing at August 1, 2026, $14.0m cash and $39.5m available after a $0.5m letter of credit. Its $40m facility matures December 31, 2030. Management said operating cash should meet material requirements for at least twelve months. [Q2 10-Q, liquidity and capital resources pp. 23–24](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm); [FY2025 10-K, Note 9 pp. 59–60](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm).

This balance sheet makes gradual store rationalization much more plausible than imminent default. Nevertheless, a separate failure path is required because the business carries $125.5m of lease liabilities, $126.8m of purchase obligations, concentrated Asian sourcing and exposure to discretionary demand. A severe demand or operational shock could consume the revolver and weaken its borrowing base.

## Moat discipline and outcome economics

The new store-return evidence does **not** change the research conclusion: no structural moat has been verified. The issued patents expire in 2032–2033, and the filing does not identify the earnings protected by them. Brand awareness, store returns, partners, scale and loyalty contacts are results or capabilities without a demonstrated barrier. [FY2025 10-K, Item 1, p. 8](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm).

Accordingly:

- Early growth is paid for through capex and working capital rather than treated as costless.
- Successful margins fade by P10.
- No P10 margin or growth rate should be extrapolated indefinitely in the model stage without new moat evidence.
- The O1 “brand platform” name describes an observable operating result, not a finding that brand is currently a moat.

All figures below are **judgment inputs**, not management guidance or DCF schedules. Each owner-cash margin uses normalized net income attributable to common + D&A − capex − working-capital investment − other reinvestment + net borrowing.

| ID | Nominal revenue path | Owner-cash midpoint bridge (% of revenue) | Financing |
|---|---|---|---|
| O1 | P1–P5 CAGR 6%–10%; P6–P10 2%–4%. Both DTC and external channels add revenue. | P1: 8.5 + 3.1 − 5.0 − 1.0 − 0.1 + 0 = **5.5%**; P5: 10.0 + 2.8 − 3.8 − 1.5 − 0.1 = **7.4%**; P10 fade: 6.0 + 2.6 − 3.0 − 1.0 − 0.1 = **4.5%**. | Operating reinvestment is self-funded; seasonal revolver use may occur but net borrowing is zero over a cycle. |
| O2 | P1–P5 CAGR 2%–5%; P6–P10 −1% to 1%. New stores and formats offset ordinary maturity in the core. | P1 **5.2%** = 8.0 + 3.1 − 4.8 − 1.0 − 0.1; P5 **6.5%** = 8.5 + 2.9 − 4.0 − 0.8 − 0.1; P10 **3.5%** = 5.0 + 2.7 − 3.5 − 0.6 − 0.1. | Self-funded with no structural debt; capital returns remain subordinate to store capex and operating liquidity. |
| O3 | P1–P5 CAGR 0%–4%; P6–P10 0%–2%. External growth offsets a smaller real DTC business. | P1 **4.5%** = 7.0 + 3.1 − 4.0 − 1.5 − 0.1; P5 **5.1%** = 7.0 + 2.7 − 2.7 − 1.8 − 0.1; P10 **3.3%** = 4.5 + 2.3 − 2.2 − 1.2 − 0.1. | Partner capital reduces BBW capex, but wholesale receivables and inventory require working capital. Seasonal borrowing is possible; assumed net zero by the end of a cycle. |
| O4 | P1–P5 CAGR −8% to −3%; P6–P10 −5% to −1% until a smaller fleet stabilizes. | P1 can still be **5.7%** because inventory/receivables release cash: 4.0 + 3.2 − 2.5 − (−1.5) − 0.5. P5 **2.8%**; P10 **0.5%**. | Buybacks and dividends cease; capex falls toward maintenance. Temporary revolver draws are allowed, but this outcome requires continued solvency and eventual repayment or maintained capacity. |
| O5 | Timing-dependent revenue collapse or liability shock; no CAGR is meaningful after restructuring or liquidation. | Illustrative first distress period: −12.0 + 4.0 − 1.0 − (−3.0) − 2.0 + 7.0 net borrowing = **−1.0%**. Before borrowing it is **−8.0%**. | Facility and vendor/lease credit are drawn, then become unavailable or insufficient. Default, distressed exchange, restructuring or liquidation follows. |

## Probability judgments

**O1, 15%:** This requires three things to work together: current store openings reproduce disclosed mature-cohort economics; existing-store and digital demand recover; and commercial/licensing systems become replenishable rather than episodic. The record store cohorts, partner expansion, commercial margins and completed ICON Park/Hard Rock openings support the branch. The failed summer assortment, reduced guidance, non-repeat Walmart order, lack of current-cohort disclosure and absence of a structural moat keep it a minority outcome.

**O2, 41%:** This is the largest probability because BBW has five consecutive record fiscal years, remains profitable despite current weakness, has attractive disclosed mature-store economics and retains lease flexibility and ample undrawn liquidity. The contrary branch is that H1 FY2026 growth came from additions while existing stores and e-commerce contracted, which could convert the apparent store engine into O4.

**O3, 18%:** Commercial contribution margins and partner-funded locations give the mechanism real economic support. It is below O2 because external channels begin at only 8.89% of TTM revenue, the first Walmart program was limited and not repeated, replenishment capability is unfinished, and partner openings have included substantial closures.

**O4, 23%:** Current existing-store, web, promotion and occupancy-deleverage evidence makes a solvent contraction materially plausible. Low industry entry barriers, licensed-IP dependence and product-trend volatility support it. Against that, BBW has corrected product misses before, retains positive cash generation and can use lease events and reduced capital returns to shrink without default.

**O5, 3%:** Discretionary demand, leases, supplier concentration, tariffs, cyber/product-safety exposure and an asset-based borrowing formula create a genuine tail. Zero debt, $39.5m availability, continuing profitability and flexible leases make restructuring much less likely than managed contraction.

## Partition rule

### Measurements

At every period end, use the latest TTM information available on or before that date:

- **E:** commercial plus international-franchise revenue divided by consolidated revenue.
- **D:** DTC revenue in constant November 2026 dollars. Use the BLS all-items CPI-U as a consistent inflation proxy; this is imperfect because DTC also includes Canada, the UK and Ireland. BLS identifies CPI-U as its broadest consumer index and notes that CPI is used to translate series into inflation-free dollars. [BLS CPI overview](https://www.bls.gov/cpi/overview.htm).
- **C:** corporately managed location count.
- **M:** pre-financing normalized cash margin = normalized common net income + D&A − capex − working-capital investment − other reinvestment, divided by revenue. Net borrowing is recorded separately so borrowing cannot conceal operating contraction.
- Starting values are **E₀ = 8.89%**, **D₀ = $471.742m**, and **C₀ = 379**.

Thresholds are analytical judgments chosen to identify a material change rather than minor measurement noise:

- External channels become material at **E ≥ 20%**.
- A contraction symptom exists if real DTC is at least **20% below D₀**, corporate locations are at least **15% below C₀**—379 × 85% = 322.15, implemented as **C ≤ 322**—or three-year average M is below **3%**.

### Period-end tests

| Period | End date | Required observation |
|---|---:|---|
| P1 | 2027-11-09 | Test O5 continuously; record E, D, C and M after the 30th-anniversary program and current store openings. |
| P2 | 2028-11-09 | Repeat all tests; observe whether recent corporate and partner cohorts retain acceptable economics. |
| P3 | 2029-11-09 | Repeat; first date on which two-year persistence can begin resolving O1, O3 or O4 provisionally. |
| P4 | 2030-11-09 | Repeat; include compliance cost and channel effects from EU Toy Safety Regulation 2025/2509, applicable from August 1, 2030. [EUR-Lex, application date and digital-product-passport provisions](https://eur-lex.europa.eu/legal-content/EN/LSU/?uri=CELEX%3A32025R2509). |
| P5 | 2031-11-09 | Repeat; observe refinancing or replacement of the facility that matured December 31, 2030. |
| P6 | 2032-11-09 | Repeat; observe the beginning of disclosed patent expirations and whether economics persist without them. |
| P7 | 2033-11-09 | Repeat after the remaining disclosed patent expiry year. |
| P8 | 2034-11-09 | Begin final three-period averaging of E, real DTC and M. |
| P9 | 2035-11-09 | Continue final averaging; repeat failure test. |
| P10 | 2036-11-09 | Final classification using the ordered rules below. |

### Ordered classification

1. **O5 Solvency break is tested first and continuously.** Assign O5 immediately upon bankruptcy/administration, liquidation, an uncured payment or borrowing-covenant default that causes enforcement, a distressed exchange that impairs principal, or a sale of substantially all assets followed by discontinuation of BBW operations.

2. If O5 has not occurred, assign **O1 Brand platform** when the P8–P10 average external share is at least 20%, average real DTC is at least D₀, external segment contribution is positive, and pre-financing owner cash is positive in at least two of P8–P10.

3. If external share is at least 20% but O1’s additive-DTC and cash conditions fail, assign **O3 External pivot**.

4. If external share is below 20%, assign **O4 Managed contraction** when at least two of these are true:

   - P8–P10 average real DTC is at least 20% below D₀;
   - P10 corporate location count is 322 or fewer;
   - P8–P10 average pre-financing margin M is below 3%.

5. Assign every remaining solvent future to **O2 Store engine**. This residual includes stable, modest-growth and mild-decline paths that never become externally dominated or meet the material-contraction test.

Tariffs, macro conditions, cyber incidents, recalls, regulation, competitor moves, licensing changes and geopolitical shocks are assigned according to the operating result they produce. They enter O5 only if they cause an O5 trigger. An acquisition that continues BBW operations is classified using acquirer or regulatory disclosures and the same tests; a transaction that liquidates or discontinues substantially all operations is O5. If separate post-acquisition metrics cease to be reported, observable channel/store facts are used and ambiguous solvent paths fall to O2.

The outcomes do not overlap: O5 has precedence; O1 and O3 both require E ≥ 20% but O3 explicitly fails O1; O4 requires E < 20%; and O2 is the remaining solvent set. Together they cover every future.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | Brand platform | DTC remains at least as large in real terms while commercial, franchise, licensing, gifting and destination concepts become additive; P8–P10 E ≥ 20%, external contribution positive and operating cash positive. P1–P5 revenue CAGR 6%–10%, fading to 2%–4%; owner-cash margin 5.5% / 7.4% / 4.5% at P1/P5/P10. Self-funded. | **15%** | Mature-store returns, commercial contribution, partner growth and executed new formats support it. Current DTC contraction, episodic wholesale, missing current-cohort economics and no structural moat oppose it. | Leading evidence: two successive periods from P3 showing additive DTC and external growth. Final resolution: P10 three-period tests. |
| O2 | Store engine | Corporate and partner formats remain the principal mechanism; external share stays below 20%, and the business avoids the material-contraction test. P1–P5 CAGR 2%–5%, then −1% to 1%; owner-cash margin 5.2% / 6.5% / 3.5%. | **41%** | Five profitable record years, disclosed mature-store returns, lease flexibility and liquidity outweigh—but do not erase—current existing-store and web weakness. | Persistence becomes evident during P3–P5; because this is the residual solvent path, final resolution is P10. |
| O3 | External pivot | Commercial, partner, franchise or licensing revenue reaches at least 20% of total, but DTC or cash generation fails O1’s additive test. Revenue grows 0%–4% then 0%–2%; owner-cash margin 4.5% / 5.1% / 3.3%. | **18%** | Commercial margins and partner-funded sites support the mechanism. Starting share is only 8.89%, Walmart did not repeat and replenishment capability is incomplete. | Two successive periods from P3 with E ≥ 20% and failed O1 conditions; final P10 test. |
| O4 | Managed contraction | External share remains below 20%, and at least two of real-DTC decline, corporate-fleet shrinkage or sub-3% pre-financing margin occur. Revenue contracts 3%–8% annually in P1–P5 and 1%–5% thereafter. Working-capital release can keep early owner cash positive before it falls toward 0.5%. | **23%** | Existing-store and digital declines, promotions, occupancy deleverage, low entry barriers and trend volatility support it. Profits, liquidity and lease flexibility argue for solvency rather than immediate failure. | Two persistent symptoms can identify it provisionally from P3; final P8–P10 averages and P10 location count decide it. |
| O5 | Solvency break | Demand or an operational/liability shock produces negative owner cash despite inventory release and borrowing, followed by default, distressed exchange, restructuring or liquidation. | **3%** | Leases, purchase obligations, supplier concentration and discretionary demand create a tail; no debt, $39.5m availability and continuing profits make it small. | Immediately when the first O5 legal or payment trigger occurs, at any time P1–P10. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Store traffic, consumer trade-down and summer product miss | Analyst Q&A; news; management | Q2 10-Q pp. 21–23 documents existing-store, digital and margin declines; Q2 call Beder/Cox Q&A identifies weaker traffic, promotions and products that did not support customization. | **Conditions O2 and O4.** Product mistakes can reverse; persistent traffic and occupancy deleverage produce O4. |
| New-store economics and at least 50 FY2026 openings | Management presentation and call; analyst questions | Investor presentation pp. 12–14 discloses mature 2019–2022 cohort economics; Q2 call and release retain at least 50 openings, mostly partner-operated. | **Drives O2; conditions O1.** Not accepted as a moat or automatic success because current cohorts and corporate overhead returns are absent. |
| Walmart and traditional wholesale | Company announcement; analyst Q&A | Walmart launch covered 1,500-plus stores but was expressly limited through May 15; management later said it was not repeated and wholesale lacks broad replenishment. [Walmart announcement](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-expands-its-paw-print-first-ever-wholesale/); [Q2 call, Moore/Gibas Q&A](https://www.fool.com/earnings/call-transcripts/2026/08/31/build-a-bear-bbw-q2-2026-earnings-call-transcript/). | **Drives O3; conditions O1.** Repeatable replenishment would support O1; episodic programs with DTC weakness support O3. |
| International partner and franchise expansion | Analysts; management; Hard Rock announcement | Q2 10-Q pp. 19–20 reports 177 partner and 118 franchise locations; partners bear site, labor and inventory costs. Hard Rock opened a new London site. | **Drives O3; conditions O1/O2.** Capital-light but dependent on partner execution and contract continuity. |
| Adult, nostalgia, licensing, gifting and collectibles | Management; trade/news discussion | Investor presentation pp. 4–6; Q2 call prepared remarks; Mellow Moodies, Sanrio and 30th-anniversary announcements. | **Conditions O1 and O2.** Retained symmetrically as upside, but product merit and company-sponsored demographic data do not establish a moat. |
| ICON Park flagship and premium personalization | Management announcement; local and fan discussion | Company announced Pokémon, Hello Kitty, Promise Pets, design studio and personalization concepts; official location listing confirms operation. | **Conditions O1/O2.** The opening proves execution, but no sales, capex, rent or return information yet supports a separate outcome. |
| Tariffs, China/Vietnam sourcing and oil prices | Analyst Q&A; news; management | Q2 release guidance includes $10m–$11m of ongoing tariff costs at 12.5%; 10-K pp. 9–10 and Q2 10-Q pp. 24–25 describe sourcing and pricing exposure. | **Conditions every ID; rejected as standalone.** Its business effect determines the outcome; default only if an O5 trigger follows. |
| CEO transition and Chief Growth Officer termination | Management and news | Planned succession installed Chris Hurt in June; August 26 8-K records David Henderson’s without-cause termination and conditional severance. [August 26 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029054/bbw20260826_8k.htm). | **Conditions all outcomes; rejected as standalone.** Execution evidence, not the personnel event itself, assigns the future. |
| Plush competition and trend volatility | Trade press, social discussion and competitor announcements | BBW 10-K p. 8 names Pop Mart, Jazwares, Jellycat and others; Pop Mart’s annual report and Q3 update show both explosive plush growth and rapid subsequent reversal. | **Conditions O1, O2 and O4.** Demonstrates entry/substitution and trend risk, but no source establishes BBW sales directly lost to Pop Mart. |
| Product quality, pricing and employee selling pressure | Customer and employee forums/reviews | Reddit users report inconsistent clothing/plush quality, shipping-price frustration and sales pressure; these are anecdotes. BBW’s 10-K instead reports product returns historically below 0.5%, one store voting to unionize and higher store compensation expense, but does not publish defect, turnover or engagement rates. [Customer-quality discussion](https://www.reddit.com/r/buildabear/comments/1vojafd/anyone_else_disappointed/); [employee discussion](https://www.reddit.com/r/buildabear/comments/1wsoubg/hi_im_an_employee_and_im_thinking_of_quitting/); [10-K, pp. 7 and Note 3](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm). | **Conditions O4 with low evidentiary weight.** Complaints are unverified and did not change probabilities; store-level defect, turnover and engagement data would be required. |
| EU Toy Safety Regulation and digital product passports | Regulator; management risk disclosures | Regulation (EU) 2025/2509 applies from August 1, 2030 and requires toy-model digital product passports and registry information. [EUR-Lex, Articles 19–22 and application date](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A32025R2509). | **Conditions all surviving outcomes from P4; rejected as standalone.** It may add systems/compliance cost or favor scaled operators, but no BBW-specific amount is available. |
| Dividends, repurchases and lower cash | Company announcement; investor discussion | H1 financing used $17.0m for repurchases and $5.8m for dividends; cash was $14.0m while the revolver remained undrawn. The quarterly dividend remained $0.23. [Q2 10-Q pp. 23–24](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm); [September dividend 8-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029998/0001437749-26-029998-index.htm). | **Financing condition, not an operating outcome.** O4/O5 stop capital returns first; O1–O3 fund operating reinvestment before repurchases. |
| Pending acquisitions, backlog or transformational contract | Required management-topic search | No pending acquisition, order backlog or binding transformational contract was disclosed in the latest 10-Q, subsequent SEC filings through November 9, or company announcements reviewed. Absence of disclosure is not proof none will occur. | **Rejected as a current driver.** A later acquisition is assigned by the acquired operating mechanism under the partition rule. |