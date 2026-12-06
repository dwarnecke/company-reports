# Duolingo, Inc. (NASDAQ: DUOL) — research stage

**Valuation date:** November 24, 2026, read from the local shell.  
**Latest financial period:** September 30, 2026. The latest material filing found before the valuation date is the Q3 2026 Form 10-Q filed November 4, 2026.

Unless stated otherwise, financial amounts are USD millions. Labels are:

- **Sourced:** directly reported by Duolingo or another primary source.
- **Derived:** arithmetic from sourced figures.
- **Judgment:** an analytical classification or normalization.

## Identity and security

The legal entity is **Duolingo, Inc.**, a Delaware corporation. DUOL names its **Class A common stock**, $0.0001 par value, listed on the Nasdaq Stock Market. Class A and Class B shares have identical economic rights, but each Class A share has one vote while each Class B share has 20 votes and is convertible one-for-one into Class A. The unlisted Class B shares therefore create governance, not economic, differences. [Duolingo Q3 2026 Form 10-Q, cover and Note 12](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm).

The latest disclosed counts are:

- **47.178 million actual common shares outstanding on November 3, 2026:** 40.779 million Class A and 6.399 million Class B (sourced).
- **50.8 million estimated fully diluted shares at September 30, 2026** (sourced): 47.1 million common shares, 0.6 million Founder Awards, 0.4 million treasury-stock-method option dilution, and 2.6 million RSUs. This is the best available “today” diluted count, although the components were measured eight weeks before the valuation date. [Q3 2026 shareholder letter, pp. 9 and 10](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm).
- Outstanding RSUs carried **$375.8 million of unrecognized compensation expense**, expected over approximately three years, at September 30. Management expects 2026 SBC near 14% of revenue and 3.5%–4.0% dilution from grants before repurchases. The $400 million repurchase authorization had bought 781,439 shares for $82.0 million through October 30. These repurchases are capital allocation, not evidence that dilution has ceased. [Form 10-Q, Note 9; shareholder letter, pp. 9–10](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm).

## Financial baseline and normalization

TTM figures use:

> FY2025 − nine months ended September 30, 2025 + nine months ended September 30, 2026.

The audited annual figures come from the 2025 Form 10-K statements of operations and cash flows, pp. 84 and 86; interim figures come from the Q3 2026 Form 10-Q, pp. 7 and 10. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm) and [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm).

### Cash generation and reinvestment

TTM operating cash flow was **$435.753 million**. Duolingo’s free-cash-flow convention subtracts $28.728 million of property and equipment purchases and $11.537 million of capitalized software/intangible purchases, producing **$395.488 million**. Subtracting the further $5.006 million of cash acquisitions gives **$390.482 million** after acquisitions (all derived).

This cash conversion benefits materially from advance subscription billing. The defined operating-working-capital accounts supplied **$75.904 million** of TTM cash. This is not permanent free capital: slower bookings or renewal weakness could reduce or reverse the benefit.

The principal reinvestment is expensed rather than capitalized:

- TTM R&D expense was **$362.473 million**, or 30.7% of revenue (derived).
- Physical capex plus capitalized software/intangibles was only **$40.265 million**.
- TTM SBC was **$156.596 million**, or 13.25% of revenue. It is noncash in the cash-flow statement but economically relevant because it creates dilution or requires repurchases.
- These lines are not additive: R&D includes SBC and D&A allocated to R&D.

### One-offs and normalization

| Item | Reported effect | Treatment |
|---|---:|---|
| 2025 valuation-allowance release | The final 10-K identifies a **$256.7 million one-time tax benefit**. The earlier Q3 disclosure identified $222.7 million for that quarter; the annual figure reflects year-end refinement. | Subtracting $256.7 million from reported FY2025 net income gives **$157.365 million** as a simple normalized result. This is derived, not a full normalized-tax model. |
| TTM proposed legal settlement charge | Approximately **$5.0 million** was accrued in 2026; Duolingo did not disclose the underlying matter, and insurance is expected to fund the remainder. | Potential add-back, but recurrence cannot be assessed because details are missing. |
| TTM acquisition transaction/integration costs | **$0.310 million** derived from $4.847 million FY2025 − $4.794 million 9M2025 + $0.257 million 9M2026. | Potential add-back. |
| TTM acquisition earn-out expense | **$1.412 million**, similarly derived. | Potential add-back. |
| Capitalized-software impairment | **$2.134 million** in 9M2026. | Potential add-back. |
| Founder Award modification | The TTM bridge contains a derived **$2.841 million net compensation benefit**, because a 2026 award modification reversed previously recognized expense. | Reverse the benefit when estimating a steady operating base. |
| Q3 DAU performance bonus | Q3 expenses included an **$11.4 million accrual**, with further Q4 expense expected. | Retained as operating compensation; treating performance pay as a one-off would overstate normalized profitability. |

Starting with $146.122 million of reported TTM operating income, adding the legal, acquisition, earn-out, and impairment items gives **$154.978 million**. Reversing the $2.841 million Founder Award benefit gives **$152.137 million**, a **12.9% normalized operating margin**. This is a judgment bridge, not company guidance. The reported TTM operating margin is 12.36%. Supporting adjustments are in the [Q3 2026 Form 10-Q, Notes 9–10 and MD&A pp. 26–34](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm).

The reproducible decimal-arithmetic bridge is in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/DUOL/DUOL-20261124T202033Z-2259/workings/01-research-baseline.ps1).

## How the business earns money

Duolingo is legally and operationally a **single reportable segment**. Its economics nevertheless divide into five revenue streams:

1. **Subscriptions:** Super Duolingo and, until its announced sunset, Duolingo Max. Monthly and annual subscriptions remove ads and add features. Family plans cover up to six users, but Duolingo’s paid-subscriber metric counts the paying account and excludes non-paying family members. Revenue is recognized ratably; most subscriptions are annual, so bookings and deferred revenue lead reported revenue.
2. **Advertising:** Display and video impressions served to free users. Revenue depends on free-user engagement, lessons completed, available inventory, and ad-network yields.
3. **Duolingo English Test:** A one-time fee for a remotely proctored English-proficiency assessment. Revenue is generally recognized after proctoring and certification.
4. **In-app purchases:** Consumable virtual goods such as streak freezes and timer boosts, recognized as used.
5. **Other:** Small restaurant and miscellaneous revenues.

Subscriptions contributed a derived **$1.021 billion, or 86.4%, of TTM revenue**. Advertising contributed $82.7 million; the English Test $41.6 million; IAPs $32.9 million; and other revenue $3.9 million. The filing does not allocate cost of revenue or operating expenses to these streams, so stream-level margins are unavailable. [2025 Form 10-K, MD&A pp. 58–69 and Note 5 pp. 99–100](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm).

In November 2026, management announced that new Max subscriptions would stop and unlimited Video Call would be included in Super. Existing individual Max customers are to move to a Super family plan at the same price; treatment of Max family customers remains undecided until 2027. Management said the immediate bookings effect should be minimal, but the change removes the clearest premium-price tier and makes future monetization dependent on conversion, retention, advertising, and IAP rather than Max mix. [Q3 shareholder letter, pp. 4–5](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm).

## Users, revenue drivers, and unit economics

### Operating trajectory

At Q3 2026:

- MAUs were **153.1 million**, up 13%.
- DAUs were **64.9 million**, up 29%.
- Period-end paid subscribers were **13.1 million**, up 14%.
- DAU/MAU was a derived **42.4%**, versus 37.3% a year earlier, indicating more frequent use among active users.
- Quarterly subscription bookings rose 16%, total bookings 12%, revenue 14%, and gross margin was 72.9%.
- Subscription revenue rose 18%; advertising declined 1%; Test revenue rose 2%; and IAP revenue declined 38%.

The 2025 annual comparison was stronger: MAUs rose 14%, DAUs 30%, paid subscribers 28%, total bookings 33%, subscription revenue 44%, and total revenue 39%. User metrics are internally generated and have not been independently validated. [2025 Form 10-K, MD&A pp. 60–61](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm); [Q3 2026 Form 10-Q, MD&A pp. 24–33](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm).

Management’s current outlook—not this research stage’s prediction—is FY2026 revenue of $1.221 billion, bookings of $1.296 billion, and adjusted EBITDA of $323 million. [Q3 shareholder letter, pp. 9–10](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm).

### Per-user economics

The filing does not provide churn, customer-acquisition cost, cohort conversion, renewal rate, lifetime value, or stream-level gross costs. Therefore a defensible LTV/CAC calculation is not possible.

Available approximations are:

- TTM subscription revenue divided by the average of Q3 2025 and Q3 2026 period-end paid accounts gives approximately **$83.03 per paid account per year**. This is derived and imprecise because the denominator uses two point-in-time counts and family members are excluded.
- Q3 subscription revenue divided by ending paid accounts was approximately **$20.61 per paid account for the quarter**.
- Q3 total revenue per average quarterly MAU was approximately **$2.02**, with $0.55 of total cost of revenue and $1.47 of gross profit per MAU.
- These are monetization-density measures, not customer unit margins. Cost of revenue combines app-store/payment fees, hosting, AI inference, support, and amortization.

Cost of revenue is dominated by distribution/payment processing and hosting/AI costs. Apple and Google generally receive **15%–30%** of payments processed through their in-app systems. This is a material supplier take-rate that limits Duolingo’s gross-margin control. [2025 Form 10-K, Risk Factors pp. 21–23 and Note 2 p. 89](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm).

## Market, position, customers, and suppliers

### Industry size and growth

There is no audited, primary-source estimate of the global paid language-learning market or Duolingo’s market share. The 10-K cites third-party HolonIQ estimates of approximately two billion potential language learners and $123 billion of online and offline consumer language-learning expenditure by 2027. Because the underlying methodology is not in the filing, these are management-reported third-party estimates and should not be used as established TAM facts.

A primary demand indicator is UNESCO’s 2026 higher-education data: global tertiary enrolment reached **269 million in 2024**, more than double the level two decades earlier, while nearly **7.3 million students studied abroad**, roughly triple the earlier level. That supports a large English-learning and assessment population, but does not measure Duolingo’s obtainable market. [UNESCO, “Number of students in higher education more than doubled in 20 years,” May 12, 2026](https://www.unesco.org/en/articles/number-students-higher-education-more-doubled-20-years-inequalities-remain).

Duolingo describes itself as the world’s most popular language-learning service and the top-grossing Education-category app on Apple and Google. This is a management assertion; the filing supplies no independent app-store market-share series. What is verifiable is its absolute scale—153.1 million MAUs, 64.9 million DAUs, and 13.1 million paid subscribers in Q3 2026.

Competition is broader than dedicated language apps. Users can substitute offline classes, tutors, general learning platforms, free media, assessment providers, and increasingly general-purpose generative-AI tools. Math, music, chess, and literacy also expose Duolingo to subject-specific platforms. The company does not disclose users, revenue, or retention by subject, so success beyond languages remains unproven rather than a present moat.

### Customers and geography

The principal customers are individual learners and test takers. Advertisers buy impressions indirectly through advertising networks, while universities and other programs create utility for Test users by accepting the credential.

In 2025, the United States generated **38% of revenue**, down from 45% in 2023; no other individual country exceeded 10%. International breadth reduces single-country demand exposure but introduces currency, localization, privacy, consumer-law, and immigration-policy risk. [2025 Form 10-K, Note 5 p. 100](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm).

The English Test was accepted by more than **6,100 education programs** at year-end 2025, including over 5,300 higher-education programs. Acceptance is the key demand driver. The test is exposed to institutional confidence, test security, immigration and student-visa policy, and competing assessment standards. Test revenue declined 1% in 9M2026 and represented only about 3.5% of TTM revenue. [2025 Form 10-K, Item 1 pp. 7–10 and Risk Factors pp. 27–29](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm).

### Distribution and infrastructure suppliers

Supplier concentration is much greater than customer concentration:

- Apple, Google, and Stripe processed **59.8%, 23.1%, and 11.8%**, respectively, of 9M2026 revenue—94.7% in aggregate.
- Apple and Google agreements may generally be terminated without cause on 30 days’ notice where local law permits.
- Substantially all significant traffic, data storage, and processing relies on AWS and Google Cloud. An AWS us-east-1 outage took Duolingo offline for more than 12 hours in October 2025.
- Third-party AI model and infrastructure pricing, availability, and terms can affect product quality and gross margin.

This weakens Duolingo’s bargaining position despite its user scale. [2025 Form 10-K, Risk Factors pp. 21–23 and 39–40](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm); [Q3 2026 Form 10-Q, Note 5 p. 17](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm).

## Management, governance, and capital allocation

Luis von Ahn remains co-founder, CEO, president, and board chairman; Severin Hacker remains co-founder, CTO, and a director. Gillian Munson became CFO in February 2026. At April 7, 2026, von Ahn and Hacker controlled approximately **40.0% and 35.8% of voting power**, respectively; directors and executives collectively controlled 76.0%. This supports long-horizon founder execution but limits Class A shareholders’ ability to change strategy or management. [2026 proxy statement, pp. 22 and 59–60](https://www.sec.gov/Archives/edgar/data/1562088/000162828026025728/duol-20260417.htm).

At year-end 2025, Duolingo had more than 900 employees, including more than 430 engineers. The cash deployment pattern is product-led: substantial expensed R&D, modest physical capex, occasional small acquisitions, and a new repurchase program. Headcount or spending alone is not a moat; the relevant question is whether the experimentation system and learning know-how produce persistent retention and monetization advantages.

## Balance sheet, debt, and commitments

At September 30, 2026, Duolingo reported:

- Cash and equivalents: **$1,239.607 million**
- Short-term investments: **$134.294 million**
- Long-term investments: **$110.120 million**
- Total cash and marketable investments: **$1,484.021 million** (derived)
- Funded debt: **none reported**
- Long-term operating-lease obligation: **$84.216 million**

There are therefore no funded-debt maturities. Leases are the principal fixed financial commitment. The latest full maturity schedule, dated December 31, 2025, showed undiscounted payments of $13.931 million in 2026, $15.969 million in 2027, $14.606 million in 2028, $15.053 million in 2029, $14.217 million in 2030, and $64.042 million thereafter. The total was $137.818 million with a $100.983 million present-value liability. No updated maturity schedule was included in the Q3 filing. [2025 Form 10-K, Note 8 pp. 103–104](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm); [Q3 2026 Form 10-Q, balance sheet p. 6](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm).

The $513.6 million deferred-revenue balance is expected to become revenue within 12 months. It is an operating obligation to deliver service, not debt, but it explains much of the business’s favorable working capital.

## Regulation and litigation

The main rules affecting cash flow and risk are:

- COPPA and foreign age-gating requirements because children use the products.
- GDPR, UK GDPR, U.S. state privacy laws, and cross-border data-transfer rules.
- Subscription renewal and consent laws such as ROSCA and state analogues.
- Developing AI, copyright, data-training, and automated-decision rules.
- App-store distribution and payment rules.
- Test validity, security, institutional acceptance, immigration, and education-policy decisions.

Duolingo’s U.S. users identifying as under 13 receive an ad-free version with restricted data practices. Regulatory changes could reduce ad inventory, personalization, data collection, or AI use. [2025 Form 10-K, Item 1 pp. 13–17 and Risk Factors pp. 32–43](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm).

Litigation evidence is incomplete:

- Duolingo accrued approximately $5 million in 2026 for proposed settlements but did not identify the matters; insurance is expected to cover the balance.
- An October 7, 2026 putative securities class action alleges Exchange Act Sections 10(b) and 20(a) violations, seeks unspecified damages, and had no accrual at September 30.
- The company simultaneously stated it was not party to any material legal proceeding. This is not a contradiction in accounting terms—the proposed insured settlements and unquantified class action may not meet management’s materiality threshold—but the missing details prevent an independent loss estimate. [Q3 2026 Form 10-Q, Notes 10 and 13 pp. 21–23](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm).

## Moat assessment

The strongest present evidence is the combination of brand/habit, engagement data, and a high-velocity experimentation system. The counterevidence is equally important: switching costs are low, foundational AI can reduce the scarcity of content generation, Duolingo depends on powerful distribution suppliers, and no non-language subject has yet demonstrated separate economics.

The English Test has a smaller but more explicit acceptance network. It is not protected by an exclusive regulatory license; its barrier is accumulated institutional acceptance and trust.

Duolingo owns trademarks, character copyrights, domains, and two disclosed patent applications relating to test questions and proficiency evaluation. These legal rights protect brand assets and some techniques, but do not prevent independent competitors from offering language instruction or AI conversation.

## Sources and limitations

Primary sources retrieved November 24, 2026:

1. **U.S. SEC / Duolingo, “Quarterly Report on Form 10-Q for the quarter ended September 30, 2026,” accession 0001628280-26-069692.** Cover; financial statements pp. 6–10; Notes 5, 7, 9, 10, 12, and 13, pp. 17–23; MD&A pp. 24–37. [Filing](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm).
2. **U.S. SEC / Duolingo, “Annual Report on Form 10-K for the year ended December 31, 2025,” accession 0001628280-26-012494.** Item 1 pp. 6–17; Risk Factors; MD&A pp. 58–75; statements pp. 83–87; Notes 2, 5, 7, 8, and 10. [Filing](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm).
3. **U.S. SEC / Duolingo, “Q3 2026 Shareholder Letter,” Exhibit 99.2 to the November 3, 2026 Form 8-K.** pp. 3–10 and appendix pp. 19–22. [Exhibit](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm).
4. **U.S. SEC / Duolingo, “2026 Proxy Statement,” accession 0001628280-26-025728.** Executive officers p. 22; voting rights pp. 4–5; ownership pp. 59–60. [Proxy](https://www.sec.gov/Archives/edgar/data/1562088/000162828026025728/duol-20260417.htm).
5. **UNESCO, “Number of students in higher education more than doubled in 20 years, but inequalities remain,” May 12, 2026.** Headline global enrolment and international-mobility statistics. [UNESCO](https://www.unesco.org/en/articles/number-students-higher-education-more-doubled-20-years-inequalities-remain).

Material limitations are the absence of independently validated user metrics, churn, renewal rates, acquisition cost, cohort conversion, subject-level usage, stream-level margins, direct-billing mix, test volume/price, and a primary-source global language-learning market estimate.

## Baseline

Amounts are USD millions except shares. TTM values are derived as FY2025 − 9M2025 + 9M2026; fiscal-year values are sourced. Working-capital investment equals the inverse of the cash-flow effects from deferred revenue, receivables, deferred revenue costs, prepaids, payables, and accrued liabilities. Negative values indicate a source of cash. Taxes and noncurrent accounts are excluded.

| Line | Trailing twelve months through 2026-09-30 | Latest fiscal year: 2025 | Prior fiscal year: 2024 | Two fiscal years ago: 2023 |
|---|---:|---:|---:|---:|
| Revenue | $1,182.296 derived | $1,037.589 sourced | $748.024 sourced | $531.109 sourced |
| Operating income | $146.122 derived | $135.570 sourced | $62.595 sourced | $(13.259) sourced |
| Net income | $145.737 derived | $414.065 sourced | $88.574 sourced | $16.067 sourced |
| D&A | $16.526 derived | $14.391 sourced | $10.854 sourced | $7.095 sourced |
| Capex—property and equipment | $28.728 derived | $18.096 sourced | $12.116 sourced | $3.191 sourced |
| Working-capital investment | $(75.904) derived | $(52.997) derived | $(70.758) derived | $(35.162) derived |
| Stock-based compensation | $156.596 derived | $137.437 sourced | $110.477 sourced | $95.221 sourced |
| Other reinvestment—expensed R&D | $362.473 derived | $306.323 sourced | $235.298 sourced | $194.352 sourced |
| Other reinvestment—capitalized software and bought intangibles | $11.537 derived | $9.303 sourced | $9.024 sourced | $10.493 sourced |
| Other reinvestment—cash acquisitions | $5.006 derived | $33.100 sourced | $6.595 sourced | $0 sourced |

## Segments

These are revenue streams, not separate GAAP segments. Duolingo reports one consolidated segment and does not allocate operating income by stream. The consolidated row duplicates the stream revenue total and should not be added again.

| Segment | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Subscription | Super and Max monthly/annual access; ad-free use and additional features; revenue recognized over the subscription term | $873.442 | $607.531 | Not disclosed |
| Advertising | Display/video impressions served to free users through advertising networks | $79.725 | $54.907 | Not disclosed |
| Duolingo English Test | One-time remotely proctored proficiency test fee, recognized after certification | $42.006 | $45.640 | Not disclosed |
| In-app purchases | Consumable virtual goods such as streak freezes and timer boosts | $40.479 | $38.653 | Not disclosed |
| Other | Restaurant and miscellaneous revenue | $1.937 | $1.293 | Not disclosed |
| Consolidated single reportable segment, including all shared/unallocated costs | Company-wide result; this row duplicates revenue above | $1,037.589 | $748.024 | $135.570 |

## Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Brand, characters, streaks, and learning habit | Whole company | Customer captivity | Supports retention, frequent use, conversion, and word-of-mouth acquisition | 43 million DAUs had at least a seven-day streak and 15 million at least a 365-day streak at year-end 2025; Duo and the product’s game-like identity are highly recognizable. Counterpoint: data and courses are portable only informally, and users can switch or multi-home at little monetary cost. | Engagement mechanics lose appeal; trust or efficacy deteriorates; an alternative forms an equally strong daily habit | Outcome-dependent |
| Learner-data and experimentation loop | App and subscriptions | Cost and scale | More experiments and interaction data can improve engagement, personalization, content, and monetization faster per user | Nearly two billion daily exercises, hundreds of quarterly A/B tests, 153.1 million MAUs, and shared infrastructure. Counterpoint: raw scale is not exclusive, and general AI may commoditize content and personalization. | Competitors match experimentation speed; privacy limits data use; foundation models make Duolingo’s data advantage economically immaterial | Outcome-dependent |
| Embedded learning/product experimentation know-how | App, Test, and new subjects | Scarce resources and know-how | Integrates learning science, product design, analytics, animation, and engineering into rapid releases | More than a decade of internal tools and organizational practice. The barrier is the integrated process, not headcount or R&D spending. Counterpoint: employees can leave and tools can be copied. | Key processes diffuse to rivals or product velocity no longer produces better retention and learning outcomes | Outcome-dependent |
| Institutional acceptance network for the English Test | Duolingo English Test | Strategic position | Each additional accepting program increases the test’s utility to students; established trust supports volume and pricing | More than 6,100 accepting programs, including over 5,300 higher-education programs. Counterpoint: there is no exclusive license and institutions can accept several competing tests. | Security or validity failure; material rescissions; immigration/education policy reduces demand; competing tests remain mandatory | Outcome-dependent |
| Trademarks, character copyrights, domains, and test-related patent applications | Whole company | Legal and regulatory position | Prevents direct copying of the Duolingo name, mascot, and protected creative assets; supports brand distinctiveness | Renewable registered marks and copyrights are legally enforceable. Counterpoint: only two test-related patent applications were disclosed, and the rights do not prevent independent competing instruction or AI products. | Rights lapse, are invalidated, cannot be enforced internationally, or the protected brand assets lose relevance | Structural, but narrow |

## Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| Can engagement growth continue to convert into paying accounts rather than mainly more activity by existing users? | Q3 DAUs grew 29% and DAU/MAU rose to 42.4%, but MAUs and paid subscribers grew only 13% and 14%. | Cohort retention, new/reengaged user counts, paid conversion by tenure and geography, and renewal/churn disclosures |
| What replaces Max as a monetization and pricing ladder? | Max is being sunset and Video Call moved into Super; Q3 subscription bookings grew 16%, but IAP revenue fell 38%. | 2027 tier mix, renewal price, paid conversion, revenue per paid account, Video Call usage, and IAP event economics |
| Do AI features improve learning and retention at attractive incremental cost? | Lower feature-based AI costs helped Q3 gross margin, but management expects feature rollout to reduce Q4 gross margin by 90 basis points sequentially. | Inference cost per active user, controlled efficacy results, feature-level retention/conversion, and gross margin after broad Video Call access |
| Can math, music, chess, and other subjects become material businesses? | Management says all subjects are growing, but provides no subject-level users, retention, bookings, or revenue. | Subject-level DAUs, cohort retention, paid conversion, course-completion data, and standalone or incremental revenue |
| Can the English Test return to sustained growth while preserving institutional trust? | More than 6,100 programs accept it, but 9M2026 Test revenue declined 1%; price, test volume, and acceptance additions are not disclosed. | Tests taken, average realized fee, acceptance gains/losses by country, government recognition, security incidents, and immigration/student-mobility trends |
| Will repurchases sustainably offset SBC without consuming value? | TTM SBC was $156.6 million and unrecognized RSU cost was $375.8 million; management expects 3.5%–4.0% pre-repurchase dilution, while $82 million of repurchases had offset management’s measure of 2024–2025 dilution. | Annual net diluted-share change, grant-date value and vesting cadence, repurchase prices, employee retention, and SBC as a share of revenue |