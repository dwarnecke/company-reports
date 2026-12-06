# Intuit Inc. (NASDAQ: INTU) — weigh stage

## Scope and evidence standard

Valuation date: **November 12, 2026**, America/Chicago, from `Get-Date` at 18:34:12 CST.

Security: **Intuit Inc. voting common stock, listed on the Nasdaq Global Select Market under INTU.**

This stage creates the first outcome set, so there is no before-to-after change log. It assigns no fair value and uses no market quote, analyst estimate, consensus, price target or reverse DCF. Outside commentary identified questions; probabilities and economics were determined from company, competitor, regulator and government primary sources.

All stage-specific sources were retrieved November 12, 2026, 18:27–18:34 CST. SEC filings inherited from research were retrieved 18:07–18:23 CST. References to the September 17 Investor Day use Intuit’s [official presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf) and [official broadcast and Q&A](https://investors.intuit.com/news-events/investor-day). The [StockAnalysis transcript](https://stockanalysis.com/stocks/intu/transcripts/612260-investor-day-2026/) is used only to locate individual analysts’ questions and was checked against the official event.

Revenue growth and owner-cash ranges below are judgments, not company guidance unless explicitly labeled. Calculations reproduce in [02-weigh-outcomes.ps1](</C:/Users/Dylan/projects/company-reports/INTU/INTU-20261113T000655Z-d7f8/workings/02-weigh-outcomes.ps1>).

## Starting economics

### FY2026 normalized owner cash

The policy bridge is normalized net income attributable to common plus D&A, less capex, working-capital investment and other identified reinvestment, plus net borrowing. SBC remains expensed.

| Bridge, USD millions | Amount |
|---|---:|
| Net income attributable to common | 4,566.0 |
| D&A | +846.0 |
| Capex | (221.0) |
| Working-capital investment | (4.0) |
| Other reinvestment: net business-loan growth | (292.0) |
| Net borrowing | +1,692.0 |
| Mechanical reported owner cash | **6,587.0** |
| Mechanical margin | **30.711%** |

The $1.692 billion of net borrowing is financing, not recurring operating cash generation. Setting normalized net borrowing to zero gives $4.895 billion, or 22.823% of revenue.

The one-off inventory is $293 million of restructuring, $4 million disposal loss and $3 million net deferred-compensation mismatch, less $180 million of investment gains: a derived $120 million pretax adjustment. Applying a labeled 24% tax-rate judgment adds $91.2 million to normalized net income. The resulting starting owner cash is **$4.986 billion, or 23.248% of revenue**.

| Normalized bridge margin | FY2026 |
|---|---:|
| Normalized net income | 21.714% |
| D&A | +3.944% |
| Capex | (1.030)% |
| Working-capital investment | (0.019)% |
| Other reinvestment | (1.361)% |
| Net borrowing | 0.000% |
| **Normalized owner-cash margin** | **23.248%** |

These inputs come from the [Intuit FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), financial statements pp.55–59 and Notes 3 and 13, pp.72–74 and 90–91. The tax effect is not disclosed by item, so the normalization is necessarily approximate.

### Near-term anchor

The FY2027 guidance midpoint is derived as:

- Revenue: **$23.396 billion**, 9.080% above FY2026.
- GAAP operating income: **$7.449 billion**.
- GAAP operating margin: **31.839%**.

Company guidance is $23.279–$23.512 billion of revenue, including Business Platform growth of 13–14%, Consumer growth of 4–6% and Mailchimp of negative 1% to flat. It calls for approximately 32% GAAP operating margin. ([Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), slides 154–157.)

No FY2027 interim filing existed on the valuation date; first-quarter results were scheduled for November 19. The guidance is therefore an anchor, not observed FY2027 performance.

## What the evidence says

### Business Platform: retention and expansion are proven; renewed acquisition is not

The strongest evidence supporting continued business-platform growth is:

- 7.9 million online paid customers, up 4%, including 5.3 million U.S. QBO Core customers, also up 4%.
- 83% U.S. QBO retention.
- Online Ecosystem ARPC of approximately $1,100, up 18%.
- Mid-market ecosystem revenue of $1.6 billion, up 39%; 449,000 mid-market customers, up 28%; and $146 million of IES annualized revenue.
- Business Money TPV of $229 billion, up 30%; Online Money revenue of $1.8 billion, up 31%; bill-pay volume of $54 billion, up 89%; and loan volume of $7 billion, up 75%.
- The construction edition produced a 20% increase in new IES contracts and 19 percentage points of incremental QBO Advanced customer-addition growth during its first six months. ([Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), slides 73–84, 86–92 and 158.)

The contrary evidence is equally important:

- Customer growth decelerated two percentage points year over year and six points since FY2023.
- The below-$200 ARPC cohort declined at an 8% three-year rate.
- QuickBooks Free had only 20,000 active or monetized customers after six months. Connecting a bank in month one correlated with a tenfold greater upgrade likelihood, but neither cohort retention nor contribution profit was disclosed.
- Management acknowledged that earlier low-end offerings lacked a clear upgrade or monetization path and that the company had underestimated the effort needed to scale its big bets while continuing to acquire core customers. ([Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), slides 74–76; official Investor Day Q&A, Siti Panigrahi and Brad Zelnick questions.)

The accountant channel is becoming more tangible: Intuit reported that Accountant Suite had been adopted by more than 250,000 firms by October, versus 150,000 at Investor Day. However, Agentic Books Close and several industry capabilities remained beta or “coming soon.” ([Intuit, “Intuit Expands Intelligence Platform,”](https://investors.intuit.com/news-events/press-releases/detail/1329/intuit-expands-intelligence-platform-to-power-the-next-era-of-accounting-firm-and-business-growth) “Fueling Accounting Firm Growth,” “Fueling Mid-Market Growth” and “Availability.”)

This supports a greater probability of business-led growth than consumer-led growth, but does not establish that the low-end funnel has been repaired.

### Competitors can deploy the same AI distribution model

AI is not exclusive to Intuit:

- Xero’s November 12 interim filing reported 5.1 million customers globally, 455,000 U.S. customers and 51% pro-forma U.S. revenue growth. Monthly customers using JAX chat increased sixfold; usage through external AI assistants rose 40% month over month. Xero connects into ChatGPT, Claude, Gemini and Microsoft 365 Copilot. ([Xero, FY2027 Interim Report](https://brandfolder.xero.com/NE531UQB/at/nt6f563sxp6pwtxxt7563f/Interim_Report_H1_FY27.pdf), pp.3–7.)
- Xero previously reported more than 500,000 customers using its generative-AI features, 97% automated bank-reconciliation accuracy and more than 40 million reconciled transactions. ([Xero FY2026 Annual Report](https://announcements.asx.com.au/asxpdf/20260514/pdf/06zkqxbympw940.pdf), p.18.)
- Sage reported U.S. Sage Intacct ARR growth above 20%, AI agents embedded in core finance workflows, and AI-powered implementations intended to reduce migration difficulty. ([Sage H1 FY2026 release](https://www.sage.com/investors/-/media/files/investors/documents/pdf/downloads/results/half%20year%202026%20results/half%20year%202026%20results%20press%20release.pdf), “Strategic progress,” pp.4–5.)

These are credible erosion channels against QuickBooks switching costs. They do not yet show material Intuit retention loss: 83% QBO retention remained stable. Therefore competitor AI supports a low-probability structural-displacement outcome and raises the probability of ordinary under-execution, but does not justify making displacement the central outcome.

### Mid-market and money can carry growth, but require capital and execution

Mid-market and Money are already producing measurable revenue and usage, not merely pipeline claims. The remaining uncertainty is economic:

- IES is still small relative to Intuit, and only about 25% of new IES contracts were accountant-driven.
- Mid-market payment pricing is lower than retail pricing.
- Management said lending revenue depends on how much funding comes from Intuit’s balance sheet versus external capital.
- FY2026 business-loan purchases were approximately $6.2 billion, with $292 million of net loan-book growth, a $199 million provision and $165 million of net charge-offs. Vintage yields and capital returns remain undisclosed. ([FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), Note 3, pp.72–74; official Investor Day Q&A, Alex Zukin response.)

Sequence adds contract-to-cash, usage pricing, billing, collection and revenue-recognition capabilities, but the purchase price, existing revenue and integration cost were undisclosed. Its effect is therefore a condition within the business outcomes, not a separate outcome. ([Intuit, “Intuit to Acquire AI-Native Revenue Management Platform Sequence,”](https://investors.intuit.com/news-events/press-releases/detail/1327/intuit-to-acquire-ai-native-revenue-management-platform-sequence) transaction and integration sections.)

### Consumer Platform: monetization improved while the acquisition funnel weakened

The FY2026 consumer evidence is mixed:

- Consumer revenue increased 11%, Credit Karma revenue 20%, TurboTax Live revenue 37% and Live customers 38%.
- Consumer Platform customers increased only 2%, while ARPC rose 11% to $198.
- TurboTax lost one percentage point of IRS e-file share; units declined 2%, concentrated in price-sensitive DIY cohorts.
- TurboTax Online retention was 76%.
- More than 75% of Live additions were upgrades from DIY, limiting how long that source can support growth without renewed acquisition.
- The greater-than-$200 customer band grew at a 22% three-year rate, while the below-$20 and $20–$120 bands declined 34% and 11%. ([Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), slides 103, 107 and 118–119.)

This is evidence of successful mix and cross-sell, but also of demand depletion if the low end is not replenished.

### Credit Karma Tax could repair the funnel, but the proof is still early

Credit Karma Tax offers federal filing for $0 and state filing for $15, with optional $29 support and $39 expert-review bundles. The prior pilot reportedly produced approximately 80% incremental customers, three times TurboTax Online’s net-new share and a recommendation score 14 points above TurboTax overall. More than 60% of prior TurboTax defectors have a Credit Karma account. ([Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), slides 120–123; [October launch announcement](https://investors.intuit.com/news-events/press-releases/detail/1328/intuit-launches-credit-karma-tax-free-federal-filing-with-faster-refunds-expanding-its-daily-ai-powered-financial-assistance), “Simple, Flat-Rate Pricing.”)

Those figures support a genuine recovery mechanism. They do not establish:

- Retention after the free first filing;
- Conversion into Credit Karma Money or referral revenue;
- Migration into paid TurboTax or Assisted;
- Contribution after marketing, AI and expert-support costs;
- Cannibalization of existing paid DIY returns.

Consequently, consumer recovery receives meaningful but lower probability than business-led growth.

### Assisted Tax offers a second consumer mechanism

Assisted Tax has observable product-market evidence:

- Assisted share increased approximately 1.8 times.
- Full Service conversion rose 36%.
- About 25% of Full Service growth came from the transparent $150 offer.
- Approximately 40% of customers acquired locally were new to TurboTax.
- Intuit plans to expand its local footprint by more than 30%. ([Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), slides 124–126.)

The contrary evidence is that only a minority of recent Assisted growth was new-to-franchise. H&R Block also remains a scaled expert competitor, reporting $2.561 billion of FY2026 assisted-tax revenue. ([H&R Block FY2026 Form 10-K](https://investors.hrblock.com/node/33641/xbrl-viewer), Note 13 revenue table.)

The IRS Direct File pilot ended for the 2026 filing season, removing an immediate government product but not longer-term government filing, Free File or tax-data portability risk. ([Taxpayer Advocate Service, “Filing Season Resources,”](https://www.taxpayeradvocate.irs.gov/get-help/filing-returns/filing-season-resources/) “Review Tax Return Filing Options.”)

### Credit Karma has reach, but partner dependence remains

Management reported more than 45 million monthly active Credit Karma users and said tax use through Credit Karma increased 50%. The audited filing does not disclose active users, partner concentration or referral conversion. Revenue remains dependent on lender, card and insurer budgets and approval decisions. The FTC’s Credit Karma order also demonstrates that recommendation claims and data practices face continuing regulatory constraints. ([Official Investor Day Q&A](https://investors.intuit.com/news-events/investor-day), Arjun Bhatia and Dan Jester questions; [FTC Credit Karma matter](https://www.ftc.gov/legal-library/browse/cases-proceedings/2023138-credit-karma-llc), case summary and final-order timeline.)

Credit Karma is therefore a real consumer recovery mechanism, but not yet evidence of captive monetization.

### AI can improve both revenue and cost, but its distribution advantage is contestable

Intuit reported:

- 2.5 million monthly customers using Intuit Intelligence;
- More than 75% monthly engagement among IES customers;
- More than 400 million monthly AI-recommended transaction categorizations;
- Approximately $110 million of FY2026 token spending;
- More than $135 million of customer-service efficiencies;
- An approximately fourfold realized return on developer-tool investment. ([Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), slides 68–72 and 146.)

These are company-measured operational metrics, not audited unit economics. They support margin expansion where automation replaces support and development effort. They do not show direct incremental revenue or long-term model-input cost.

The OpenAI and Anthropic agreements allow Intuit experiences to appear inside third-party AI interfaces, reducing the risk that a “headless” interface wholly excludes Intuit. The OpenAI agreement includes more than $100 million of model purchases over multiple years. These partnerships also create platform and bargaining dependence because competitors can access the same interfaces and frontier models. ([Intuit–OpenAI announcement](https://investors.intuit.com/news-events/press-releases/detail/1284/intuit-and-openai-join-forces-to-revolutionize-financial-intelligence-powering-every-person-business-and-dream-with-personalized-experiences), partnership and contract sections; [Intuit–Anthropic announcement](https://investors.intuit.com/news-events/press-releases/detail/1305/intuit-and-anthropic-partner-to-bring-trusted-financial-intelligence-and-custom-ai-agents-to-consumers-and-businesses), product and rollout sections.)

### Mailchimp is an earnings-management issue, not a stand-alone company outcome

Mailchimp’s FY2027 revenue guidance is $1.256–$1.266 billion, down as much as 1%. Intuit reported 4.9 points of FY2026 operating-margin improvement, 9% growth in sales-assisted high-value bookings MRR, and one point of improved high-value customer dollar churn. Management said the product would be run for profitability while lead and quote-to-cash workflows increasingly reside natively inside QuickBooks. ([Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), slide 100; official Q&A, Kirk Materne question.)

Mailchimp can affect margins, goodwill impairment and acquisition-return conclusions, but its present scale and revised mandate do not support a separate complete-company outcome.

## Candidate disposition and non-overlap

The retained outcomes form a causal two-platform matrix. A fifth outcome supersedes the matrix only if current switching and trust barriers structurally break.

| | Consumer acquisition/cross-sell works | Consumer acquisition/cross-sell does not work |
|---|---|---|
| **Business acquisition/attach works** | O1 Platform flywheel | O2 Business-led growth |
| **Business acquisition/attach does not work, barriers remain intact** | O3 Consumer-led recovery | O4 Installed-base harvest |
| **Current barriers structurally break** | O5 Workflow displacement supersedes all four cells | O5 Workflow displacement supersedes all four cells |

The following candidates were investigated but not retained separately:

- **Mailchimp turnaround or impairment:** a condition inside every outcome because its current revenue scale cannot independently determine Intuit’s company-wide path.
- **Sequence success/failure:** folded into the business-platform mechanism; financial terms and acquired revenue are unavailable.
- **International expansion:** folded into O1 and O2. Intuit Intelligence is rolling out internationally, but many functions remain beta and Intuit disclosed no associated revenue. ([International launch announcement](https://investors.intuit.com/news-events/press-releases/detail/1326/intuit-intelligence-now-available-internationally-fueling-success-for-businesses-and-accountants-on-one-unified-platform), “Availability.”)
- **Macroeconomic, credit, cyber, tax-policy or regulatory shock:** cross-cutting conditions within the outcomes. They become O5 only if they cause lasting loss of trust, distribution, data access or retention.
- **Litigation loss:** not separate because the company could not estimate a loss or range for the Ontario and securities cases. A later reserve or judgment belongs in the affected outcome.
- **Default, restructuring or liquidation:** rejected. Current positive earnings, investment-grade funding objective, excess liquidity and FY2027 margin guidance do not support a separately probable financing-failure mechanism. O5 assumes operating impairment without default.
- **Generic bull/base/bear ladders:** rejected because they describe magnitude rather than distinct business mechanisms.

## Probabilities and owner-cash economics

The probabilities are unconditional subjective judgments. They sum to exactly **1.0000000000** without rescaling.

The implied probability that the business-platform acquisition/attach mechanism succeeds is 55%: O1 plus O2. The corresponding consumer success probability is 37%: O1 plus O3. These are not independent empirical frequencies.

### Owner-cash assumptions

| Outcome | Normalized NI margin | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Midpoint owner-cash margin | Range |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 Platform flywheel | 27.0% | +3.0% | (1.0)% | (0.2)% | (1.3)% | 0.0% | **27.5%** | 26–29% |
| O2 Business-led growth | 24.0% | +3.2% | (1.1)% | (0.2)% | (1.2)% | 0.0% | **24.7%** | 23–26% |
| O3 Consumer-led recovery | 22.0% | +3.2% | (1.2)% | (0.3)% | (0.7)% | 0.0% | **23.0%** | 21–25% |
| O4 Installed-base harvest | 24.0% | +3.2% | (0.9)% | (0.1)% | (0.5)% | 0.0% | **25.7%** | 23–28% |
| O5 Workflow displacement | 12.0% | +3.8% | (1.8)% | (0.5)% | (0.2)% | 0.0% | **13.3%** | 8–15% |

The 24.534% probability-weighted mature margin is a calculation memo, not a forecast schedule or valuation.

All normalized mature margins assume zero net borrowing. The model stage must separately schedule debt maturities, repayment or refinancing:

- O1 and O2 retain roughly the current loan-book reinvestment intensity and assume access to external funding remains available. Greater external funding can lower reported lending revenue even where customer volume remains strong.
- O3 relies more on partner-funded tax and consumer products and therefore assumes less balance-sheet reinvestment.
- O4 deliberately reduces growth investment and loan-book expansion, producing a higher cash margin despite slower revenue growth.
- O5 assumes no rescue borrowing or permanent releveraging. Debt remains serviceable from positive cash flow, but reduced operating cash limits buybacks and discretionary acquisitions.
- Sequence consideration is excluded because terms were undisclosed. The model must add it when purchase accounting becomes available.

## Required ending tables

### Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| **O1** | **Platform flywheel** | Both platform acquisition systems work. QuickBooks Free/Lite and external-AI distribution produce paid or transaction customers; accountant referrals, vertical editions, Sequence, IES and Money deepen business relationships. Credit Karma Tax recaptures price-sensitive filers, while Assisted/local acquisition and Credit Karma cross-sell turn those customers into higher-value relationships. Mailchimp stabilizes around profitable high-value customers. FY2027 remains near 9–10% consolidated growth; years 2–5 grow roughly 10–12%, then 7–9% in years 6–10. Business grows roughly 12–15% and Consumer 6–8% during the initial period. Mature owner-cash margin 26–29%, midpoint 27.5%. Funding remains investment grade; business-lending reinvestment is approximately 1.3% of revenue with no permanent net borrowing. | **25%** | Supporting evidence: 83% QBO retention, 39% mid-market revenue growth, 31% Money growth, 250,000 Accountant Suite firms, 38% Live customer growth, approximately 80% CK Tax pilot incrementality and measurable AI cost efficiencies. Contrary evidence: simultaneous execution is required after both core acquisition funnels missed expectations; QB Free has only 20,000 early users, DIY lost share, most Live additions were upgrades, Mailchimp is not growing, and Xero/Sage can use the same AI interfaces. | FY2028–FY2029 disclosures show Business Platform within its 10–15% three-year target and Consumer within 4–8%, accompanied by accelerating total online paid customers, stable or improving QBO retention, sustained mid-market/Money growth, renewed TurboTax e-file share and new-to-franchise Assisted growth. |
| **O2** | **Business-led growth** | QuickBooks switching costs, accountants, IES verticals and embedded Money work, but CK Tax, Assisted acquisition and Credit Karma cross-sell only partly repair the consumer funnel. Business grows approximately 10–13% in years 2–5; Consumer grows 1–4%; Mailchimp remains flat to declining but profitable. Consolidated growth is roughly 7–9% in years 2–5 and 5–7% in years 6–10. Mature owner-cash margin 23–26%, midpoint 24.7%. Loan reinvestment is about 1.2% of revenue with external funding used selectively. | **30%** | This is the largest individual probability because business evidence is broader and more mature: stable 83% retention, $1.6 billion of mid-market revenue, 449,000 customers, $229 billion of Money TPV, accountant distribution and early vertical results. Consumer evidence is less complete: units and e-file share declined, 76% retention weakened slightly, and free/Assisted lifetime value remains unproven. Contrary evidence is business customer-growth deceleration, a small IES base, lower upmarket payment take rates and increasingly capable Xero and Sage offerings. | By FY2029, Business Platform remains within or near its target with customer and service-attachment growth, while Consumer persistently misses 4–8%, TurboTax share fails to recover or Assisted remains mainly DIY upgrades. |
| **O3** | **Consumer-led recovery** | Credit Karma Tax becomes an effective low-cost acquisition engine; CK Money and referrals monetize free filers; Assisted Tax gains new-to-franchise customers through local and AI-enabled expert service. Meanwhile, QBO low-end acquisition, IES verticalization or accountant distribution underperform and business-service attachment faces stronger rivalry. Consumer grows about 7–10% in years 2–5, Business 4–8%, and consolidated revenue 5–7%, tapering to 4–6%. More expert labor and consumer marketing limit mature owner-cash margin to 21–25%, midpoint 23.0%. Consumer financing remains partner-led; own-balance-sheet reinvestment is approximately 0.7% of revenue. | **12%** | Supporting evidence: CK Tax pilot incrementality, the 45-million-plus reported monthly Credit Karma audience, Live growth, higher Full Service conversion and meaningful new-to-franchise local acquisition. Contrary evidence: the consumer mechanism is not yet proven across a tax cycle, while the business platform currently has materially stronger retention, service-attach and mid-market evidence. This outcome also requires business execution to disappoint without a broader structural displacement. | FY2028–FY2029 tax seasons show renewed e-file share, retained CK Tax cohorts, rising cross-platform customers and a greater new-to-franchise share of Assisted growth, while Business customer, IES and Money growth remain below the 10–15% target. |
| **O4** | **Installed-base harvest** | Neither new acquisition reset scales, but present workflow/data switching costs and trust remain intact. Intuit monetizes retained QBO, tax and Credit Karma relationships through price, mix and service attachment while reducing marginal acquisition, lending and development programs. Mailchimp is managed for cash. FY2027 can remain 7–9% because of backlog, price/mix and restructuring savings, but years 2–5 slow to 3–6% and years 6–10 to 2–4%. Lower acquisition and reinvestment lift normalized owner-cash margin to 23–28%, midpoint 25.7%, despite slower revenue. Net borrowing remains zero; excess cash first services debt and then supports restrained returns of capital. | **25%** | Current results already resemble the early version of this mechanism: customer growth is modest, low-value cohorts are declining, yet QBO retention is 83%, ARPC is rising, high-value consumer cohorts are expanding and management expects substantial efficiency. It does not require new funnels to work. Contrary evidence is that the three Big Bets are already growing above 30% and may prevent growth from falling this far. | By FY2029, both segment growth targets are missed and new-customer metrics remain weak, but QBO and TurboTax retention remain around current levels, ARPC/service attachment continue rising, owner cash stays strong and no material platform-share break occurs. |
| **O5** | **Workflow displacement** | Rival accounting systems, AI-native interfaces, free tax alternatives and partner-owned distribution materially reduce Intuit’s ability to own the customer workflow. AI-assisted migration weakens QBO switching costs; price concessions and support/R&D spending rise; tax customers shift to free or embedded filing; Credit Karma partners increasingly acquire directly; and Mailchimp continues declining. FY2027 growth falls to roughly 3–7%; years 2–5 range from negative 3% to positive 2%, followed by only 0–3% in years 6–10 after restructuring. Owner-cash margin falls to 8–15%, midpoint 13.3%. Lending growth is curtailed and no permanent rescue borrowing is assumed; this is operating impairment, not default or liquidation. | **8%** | The mechanism is credible because Xero and Sage already combine ledgers, payments, accountants and external AI interfaces; Intuit’s customer growth has slowed; price-sensitive tax filers left; Mailchimp lacks a demonstrated barrier; and platform or trust failures could erode several moats together. It remains a tail because QBO retention is still 83%, tax retention 76%, high-value cohorts are growing, Intuit is profitable and its own OpenAI/Anthropic distribution reduces complete disintermediation risk. | Two or more reporting periods show broad paid-customer contraction, materially deteriorating retention or high-value cohorts, failed ARPC/service attachment, persistent share loss to rival or embedded interfaces, shrinking partner access, major trust damage, or guidance and goodwill revisions indicating a structural rather than cyclical break. |

### Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| FY2027 deliberate reset versus structurally slower growth | Siti Panigrahi, Mizuho, Investor Day Q&A | Management called FY2027 a deliberate reset; official guidance is 9–10%, followed by three-year Business and Consumer targets of 10–15% and 4–8%. Customer-growth metrics will be disclosed regularly. ([Official Investor Day](https://investors.intuit.com/news-events/investor-day), Q&A; presentation slides 154–159.) | **Drives all IDs.** Reacceleration separates O1/O2/O3 from O4; structural deterioration is O5. |
| Ability to pursue big bets and low-end acquisition simultaneously | Brad Zelnick, Deutsche Bank; management | Management created separate teams and monitoring systems, but the CEO acknowledged underestimating the resources needed for the big bets. ([Official Investor Day Q&A](https://investors.intuit.com/news-events/investor-day), Brad Zelnick and Siti Panigrahi questions.) | **Drives O1–O4.** Organizational execution, rather than TAM, determines which platform mechanisms work. |
| Big bets versus slow core-growth arithmetic | Alex Zukin, Wolfe Research | Big Bets represent about 30% of the company and were growing about 30%; management said FY2027 assumptions remain cautious on DIY monetization timing, Assisted upgrades, mid-market conversion and Money funding/take rates. ([Official Investor Day Q&A](https://investors.intuit.com/news-events/investor-day), Alex Zukin question.) | **Conditions O1–O4.** Rejected as a separate outcome because “core” includes several different mechanisms. |
| AI commoditization and headless interfaces | Alex Zukin, Wolfe Research; competitor announcements | Intuit distributes through ChatGPT and Claude, but Xero also connects to ChatGPT, Claude, Gemini and Microsoft. Xero reported 40% month-over-month growth in usage via AI assistants. ([Intuit–OpenAI](https://investors.intuit.com/news-events/press-releases/detail/1284/intuit-and-openai-join-forces-to-revolutionize-financial-intelligence-powering-every-person-business-and-dream-with-personalized-experiences); [Xero H1 FY2027 report](https://brandfolder.xero.com/NE531UQB/at/nt6f563sxp6pwtxxt7563f/Interim_Report_H1_FY27.pdf), pp.4–6.) | **Conditions O1–O4 and drives O5 if it weakens retention or ownership of workflows.** |
| QuickBooks Free economics and comparison with Self-Employed | Paul Mason, E&P Capital | QB Free is on the same platform as paid QuickBooks and reported 20,000 early active/monetized customers; bank-connected customers had higher upgrade likelihood. CAC, retention and contribution are undisclosed. ([Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), slides 75–76.) | **Drives O1/O2 versus O4.** The claimed attractive LTV/CAC is not independently verifiable. |
| Accountant-channel conflict and distribution | Paul Mason, E&P Capital; management announcements | More than 250,000 firms adopted Accountant Suite; 25% of IES contracts were accountant-driven, but some key agent and vertical functions remain beta. ([Intuit Connect announcement](https://investors.intuit.com/news-events/press-releases/detail/1329/intuit-expands-intelligence-platform-to-power-the-next-era-of-accounting-firm-and-business-growth), Accountant and Availability sections.) | **Drives O1/O2; conditions O3/O4.** Successful accountant distribution reinforces the business flywheel; conflict or weak adoption impairs it. |
| Intuit Intelligence adoption, monetization and token cost | Adam Wood, Morgan Stanley; management | 2.5 million monthly users, 400 million categorized transactions, approximately $110 million token spending and $135 million-plus service efficiencies; direct incremental revenue is not disclosed. ([Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), slides 68–72 and 146.) | **Conditions every ID.** Revenue attachment and support efficiency help O1/O2; unmonetized cost belongs in O3/O4; rival-led commoditization contributes to O5. |
| IES vertical depth and Sequence | Management announcements and call Q&A | Construction produced early contract/addition gains; manufacturing and nonprofit functionality was beta. Sequence adds contract-to-cash and revenue recognition, but terms and acquired revenue were undisclosed. ([Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), slides 90–92; [Sequence announcement](https://investors.intuit.com/news-events/press-releases/detail/1327/intuit-to-acquire-ai-native-revenue-management-platform-sequence).) | **Conditions O1/O2; rejected as a separate outcome.** Its current disclosed scale is insufficient to determine the company path independently. |
| Lending capital and lower upmarket payment take rates | Management Q&A | Management said external rather than own-balance-sheet capital changes recognized revenue and that upmarket payment pricing is lower. FY2026 loan purchases were approximately $6.2 billion. ([FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), Note 3; official Investor Day Q&A, Alex Zukin response.) | **Conditions O1/O2 and owner-cash margins.** It changes reinvestment and revenue mix, not the outcome by itself. |
| TurboTax Live pricing and DIY/Assisted tradeoff | Michael Turrin, Wells Fargo; Noah Naparst, Goldman Sachs | Management positioned $150 Full Service and $99 Sign & File as disruptive; 75% of recent Live additions came from DIY upgrades, while DIY units and e-file share declined. ([Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), slides 107 and 124–126.) | **Drives O1/O3 versus O2/O4.** Sustainable growth requires more new-to-franchise Assisted customers, not only conversion of the existing DIY base. |
| Credit Karma Tax cannibalization and lifetime value | Raimo Lenschow, Barclays; management launch | $0 federal/$15 state pricing, approximately 80% pilot incrementality, and optional paid support; no retained-cohort or contribution data. ([Credit Karma Tax launch](https://investors.intuit.com/news-events/press-releases/detail/1328/intuit-launches-credit-karma-tax-free-federal-filing-with-faster-refunds-expanding-its-daily-ai-powered-financial-assistance); Investor Day slides 120–123.) | **Drives O1/O3.** Partial monetization or cannibalization is embedded in O2/O4; persistent price-led erosion can contribute to O5. |
| Assisted new-to-franchise acquisition and local distribution | Jared Levine, TD Cowen | About 40% of local-channel customers were new to TurboTax; Intuit plans more than 30% footprint expansion, while most overall Live additions were DIY upgrades. ([Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), slides 124–126.) | **Drives O1/O3.** Existing proof is positive but too limited to presume national scale. |
| Credit Karma engagement, brand and partner monetization | Arjun Bhatia, William Blair; Dan Jester, BMO | Management reported more than 45 million monthly users, while the filed financials reported 20% revenue growth but omitted active users, partner concentration and conversion. ([Official Investor Day Q&A](https://investors.intuit.com/news-events/investor-day); [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), MD&A p.42.) | **Drives O1/O3; conditions O2/O4/O5.** Audience scale is real company evidence, but monetization durability cannot yet be independently measured. |
| Mailchimp realignment and international role | Kirk Materne, Evercore ISI; management | FY2027 revenue guidance is negative 1% to flat; margin improved 4.9 points and management said it would run Mailchimp for profitability while QuickBooks handles more AI-native lead and quote-to-cash work. ([Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), slide 100; official Q&A.) | **Conditions every ID; rejected as a separate outcome.** It principally changes consolidated margin, impairment risk and acquisition-return conclusions. |
| Workforce reduction and promised margin expansion | Management guidance | FY2027 guidance calls for 440 basis points of GAAP margin expansion while funding organic growth; the FY2026 filing recorded $293 million of restructuring charges. ([Investor Day presentation](https://investors.intuit.com/_assets/_1dd06c04c67bf383f19eaab5661c4ac7/intuit/db/1058/10409/document/ID_FY27_PRINT_FINAL-rev2.pdf), slides 145 and 153–157; [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), restructuring note.) | **Conditions all owner-cash margins.** Efficiency supports O1/O2/O4; service, product or retention damage would push toward O5. |
| Government filing and recommendation regulation | Government and regulator records | IRS Direct File ended for the 2026 filing season, while IRS Free File remains; Credit Karma remains subject to an FTC order governing misleading recommendation claims. ([Taxpayer Advocate Service](https://www.taxpayeradvocate.irs.gov/get-help/filing-returns/filing-season-resources/), filing options; [FTC Credit Karma matter](https://www.ftc.gov/legal-library/browse/cases-proceedings/2023138-credit-karma-llc), final order.) | **Conditions O1–O4; contributes to O5 only if a durable government substitute, data restriction or trust loss materially changes customer retention or partner access.** |