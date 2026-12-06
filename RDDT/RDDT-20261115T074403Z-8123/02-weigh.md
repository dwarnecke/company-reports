# Reddit, Inc. (RDDT) — Weigh stage

Valuation date: **November 15, 2026**.

This stage sets mutually exclusive operating outcomes and unconditional probabilities. It does not calculate fair values, use a market quote, adopt analyst estimates, or run a reverse DCF.

The calculation checks and outcome endpoints are reproducible in [02-weigh-outcomes.ps1](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261115T074403Z-8123/workings/02-weigh-outcomes.ps1).

## Evidence convention and sources

All new sources were retrieved November 15, 2026, between 02:08 and 02:15 CST.

Primary evidence:

- **W1 — [SEC, Reddit Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm)**. Locators: MD&A pp. 22–33; Notes 3, 8 and 9; risk factors pp. 36–72, particularly search/user metrics, login experiments and data licensing.
- **W2 — [SEC, Reddit Q3 2026 shareholder letter, Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000114/exhibit992q326.htm)**. Locators: operating highlights pp. 2–3; search, app retention and login strategy pp. 4–6; advertising pp. 7–8; financial metrics pp. 9–11.
- **W3 — [Reddit Investor Relations, Q3 2026 earnings materials and earnings-call transcript](https://investor.redditinc.com/financials/quarterly-results/default.aspx)**. Locator: Q3 2026 transcript, analyst Q&A on login, search traffic, paid acquisition, scraping and license renewals.
- **W4 — [Google, “An expanded partnership with Reddit”](https://blog.google/company-news/inside-google/company-announcements/expanded-reddit-partnership/)**, February 22, 2024. Locator: Data API access, Vertex AI, Search display and content usage.
- **W5 — [OpenAI and Reddit partnership announcement](https://openai.com/index/openai-and-reddit-partnership/)** and [Reddit’s corresponding announcement](https://redditinc.com/news/reddit-and-oai-partner), May 16, 2024. Locators: real-time Data API access, AI products and advertising relationship.
- **W6 — [Google, “How AI Mode is changing the way people search”](https://blog.google/products-and-platforms/products/search/ai-mode-us-insights/)**, May 19, 2026. Locator: one billion monthly users, query growth and decision/planning use.
- **W7 — [Google, “New opportunities, control and insights for website owners”](https://blog.google/products-and-platforms/products/search/new-controls-website-owners/)**, June 3 and August 31, 2026. Locator: 2.5 billion AI Overview users, AI Mode reach, links and publisher controls.
- **W8 — [Google, “More ways to connect with the web from Search”](https://blog.google/products-and-platforms/products/search/updates-ai-mode-overviews-explore-web/)**, October 15, 2026. Locator: increased inline links and source displays.
- **W9 — [Reddit, “Performance unlocked: Reddit Max campaigns are now available to all advertisers”](https://redditinc.com/news/performance-unlocked-reddit-max-campaigns-are-now-available-to-all-advertisers)**, September 3, 2026. Locator: general availability, API integration and early test results.
- **W10 — [Reddit, “We Are Testing Ad Placements in Reddit Search Pages”](https://redditinc.com/news/we-are-testing-ad-placements-in-reddit-search-pages)**, November 3, 2026. Locator: select-advertiser pilot and contextual placement.
- **W11 — [Reddit, “Introducing Reddit Reviews”](https://redditinc.com/news/introducing-reddit-reviews)**, November 10, 2026. Locator: approximately 10,000-product U.S. pilot, AI summaries and purchase links.
- **W12 — [Reddit, “Modernizing Reddit’s Infrastructure and Moderation Tools”](https://redditinc.com/news/modernizing-reddits-infrastructure-and-moderation-tools)**, August 5, 2026. Locator: API restrictions, anti-scraping measures and developer migration.
- **W13 — [Reddit, “Maria Angelidou-Smith to Depart Reddit”](https://redditinc.com/news/maria-angelidou-smith-to-depart-reddit-1)**, October 7, 2026. Locator: CPO departure, interim leadership and replacement search.
- **W14 — [Reddit, Transparency Report, January–June 2026](https://redditinc.com/policies/transparency-report-january-to-june-2026-reddit)**. Locator: content contribution and moderation shares.
- **W15 — [UK ICO penalty notice summary](https://ico.org.uk/about-the-ico/media-centre/news-and-blogs/2026/02/reddit-issued-with-1447m-fine-for-children-s-privacy-failures/)** and [European Commission DSA designation](https://digital-strategy.ec.europa.eu/en/news/commission-designates-chatgpt-reddit-roblox-under-digital-services-act). Locators: age-assurance findings, appeal and VLOP obligations.
- **W16 — [Reddit IR event listing, Steve Huffman at Yahoo Finance Invest 2026](https://investor.redditinc.com/events/)** and [Yahoo Finance video transcript](https://finance.yahoo.com/video/reddit-ceo-steve-huffman-on-surfing-todays-internet-with-ai-154153772.html), November 12–13, 2026. Locator: discussion of Google dependence, login and personalization. Huffman reiterated the Q3 strategy but supplied no new quantified target.

Outside-topic leads:

- **O1 — [TradingView/StockStory, “5 must-read analyst questions from Reddit’s Q3 earnings call”](https://www.tradingview.com/news/stockstory:4257ab322094b:0-5-must-read-analyst-questions-from-reddit-s-q3-earnings-call/)**. Analyst topics only; its estimates, quote and market reaction were excluded.
- **O2 — [Digiday, “Reddit has carved out an upper funnel niche for brand advertisers”](https://digiday.com/media-buying/reddit-has-carved-out-an-upper-funnel-niche-for-brand-advertisers/)**. Practitioner views on conversion performance and measurement; not used as forecast facts.
- **O3 — [Axios, “Reddit moves to logged-in experience as AI eats search”](https://www.axios.com/2026/10/29/reddit-logged-in-ai-search-incognito)**. Topic lead for the reach-versus-identity trade-off.
- **O4 — [TechRadar, “Reddit users criticize plan to require account logins”](https://www.techradar.com/computing/social-media/hard-disagree-reddits-mandatory-log-in-shift-sparks-backlash-as-users-worry-itll-go-the-way-of-pinterest)**. User-reaction lead; comments are anecdotal, not probability inputs.

## Starting economics

The research-stage TTM baseline through September 30, 2026 was:

- Revenue: **$3.088880 billion**.
- Advertising revenue: **$2.923014 billion**, or **94.630%** of revenue.
- Reported-input policy owner cash flow: **$827.929 million**, or **26.804%** of revenue.
- Other income: **$98.388 million**, principally interest on cash and investments.

As a cautious operating proxy, removing all pretax other income gives:

\[
(827.929-98.388)/3{,}088.880
=\mathbf{23.618\%}
\]

This is not a final normalization because the exact after-tax interest component is unavailable. It is the starting reference for outcome owner-cash margins.

Outcome owner cash follows the required bridge: normalized net income after interest, taxes and SBC, plus D&A, less capex, working-capital investment and other identified reinvestment, plus net borrowing. Interest on separately valued excess cash is excluded, and SBC is never added back.

## Candidate investigation

### 1. Identity conversion versus open-web reach

This is the decisive distribution question.

Search referral traffic declined meaningfully in Q3 and the decline accelerated late in the quarter. In October, Reddit lost more than one million search referrals per week on average. If that rate continued, management said Q4 DAUq could decline by a low-double-digit percentage from 130 million. Search changes affected mostly logged-out web use but also re-engagement by logged-in and app users. (W2, pp. 4–5.)

The contrary evidence is economically important:

- Logged-in and app DAUq grew sequentially in both the U.S. and internationally.
- Those users generate more than 80% of monetization and the great majority of engagement.
- First-week retention among new app installs increased by more than 50% year over year and by double digits sequentially.
- Only about 13% of eligible mobile-web users currently receive Reddit’s app-conversion prompt.
- Early paid app users retained at rates similar to organic app users, although management called the evidence early. (W2, pp. 5–6.)

Reddit intends to require login for parts or all of the service, beginning with international tests in Q4 2026 and later applying some form of restriction globally. Login creates stronger personalization and advertising signals and inhibits scraping, but Reddit’s own risk factor warns it may reduce users and advertising reach. (W1, risk factors; W2.)

Logged-in growth is not yet strong enough to presume success. Global logged-in DAUq growth slowed from 27% to 7% across the eight quarters shown in the filing; U.S. logged-in DAUq grew only 1% year over year in Q3. U.S. total DAUq fell 5% sequentially and 2% year over year. Sales and marketing expense rose 63% year over year in Q3 as Reddit used marketing to offset traffic losses. (W1, MD&A.)

The November 12 investor appearance reiterated that Reddit cannot control Google and must improve the first-use and personalization experience. It did not provide login-test results or change the Q3 evidence. (W16.)

**Disposition:** two retained outcomes are required. A successful direct/app identity transition is causally different from continued dependence on a cooperative external-search funnel.

### 2. Search symbiosis remains plausible

Google’s AI products are a substitution threat, but the relationship is not purely adversarial.

Google’s partnership gives it structured, real-time Reddit data and was intended to support content-forward Reddit displays while giving Reddit access to Vertex AI. Google’s 2026 product announcements say AI Mode exceeded one billion monthly users and AI Overviews 2.5 billion; Google also says it is increasing inline links and source displays and sends billions of clicks to websites through AI search. (W4, W6–W8.)

Google’s scale and incentives cut both ways:

- AI answers can satisfy a query without a Reddit visit, which is consistent with Reddit’s observed referral decline.
- Google still needs distinctive source material and officially says users increasingly seek original, first-person and forum content.
- Google’s publisher control lets Reddit opt out of grounding AI answers, but opting out also forfeits impressions and traffic from those features.
- The existing partnership combines data access, search display and cloud/AI cooperation, giving both sides more options than a binary renewal/nonrenewal.

A future in which Google and other search products continue to provide a meaningful top-of-funnel while Reddit remains substantially accessible is therefore supported, but it cannot be combined with the direct-destination outcome: in this outcome external search remains the principal discovery mechanism.

### 3. Advertising performance is a condition, not a separate outcome

Q3 ad revenue grew 54%. Ad pricing increased approximately 34% and impressions 15%, with management attributing price gains to full-funnel performance and advertiser demand. International revenue rose 67% despite international DAUq increasing 24%. (W1, MD&A; W2.)

Reddit Max moved to general availability. Reddit reported 17% lower CPA and more than 27% more conversions in early Max testing, but those are company-selected internal test results, not platform-wide retention or incremental-return data. Lead-generation pilots, CRM integrations, in-market audiences, search ads and purchase-oriented Reviews all target the previously weaker lower funnel. (W2, W9–W11.)

Contrary evidence:

- TTM advertising concentration remains 94.63%.
- The top ten advertisers represented 21% of 2025 revenue.
- Advertisers generally make no long-term commitments.
- Outside media buyers told Digiday that Reddit’s contextual/upper-funnel positioning was useful but conversion and measurement did not yet match Meta or TikTok. That is practitioner judgment, not a forecast input. (Research P3; O2.)

Successful lower-funnel execution can occur in the direct-destination, search-symbiosis or data-utility outcomes. Failure worsens each and is particularly important in the extracted-forum outcome. It therefore does not define a separate mutually exclusive future.

### 4. International monetization is also a condition

Q3 international revenue grew 67%, international DAUq 24%, and international ARPU rose from $1.84 to $2.43. U.S. ARPU of $13.82 was still 5.69 times international ARPU. (W2.)

Translation, localized communities and advertising infrastructure provide a genuine growth mechanism, but no geography-level contribution margins or mature cohorts are disclosed. International scale therefore affects revenue and margin inside the direct and search outcomes rather than defining a distinct causal outcome.

### 5. Data licensing can become a distinct utility business—but has not yet

The Google and OpenAI agreements provide real-time, structured Data API access and reciprocal product or advertising relationships. Reddit’s 27-billion-plus corpus continues to grow, and login/API restrictions can make authorized fresh access more valuable. Management said in the Q3 call that discussions were active and that potential arrangements range from model training to display and narrower product uses; management also said doing no deal remains possible. (W3–W5, W12.)

The present economics argue against treating a large data business as the leading outcome:

- TTM other revenue was only **$165.866 million**, or **5.370%** of revenue.
- Substantially all licensing contract value comes from two partners, and both agreements are approaching the ends of their current terms.
- Remaining performance obligations were only $62.4 million at September 30.
- Public content can be scraped or obtained indirectly, and enforcement can take years.
- Google states the 2024 agreement did not change its use of otherwise public, crawlable content for indexing, training or display. (W1, Note 3 and risk factors; W4.)

Nevertheless, Reddit Answers has been merged into native search, Reddit Reviews organizes product conversations, search-ad placements are being tested, and anti-scraping/login controls could turn the corpus into a broader search, commerce and live-data utility. That mechanism would alter the revenue mix and margin structure enough to merit a separate outcome.

To prevent overlap, **Data Utility** applies only if data/API, search or direct commerce revenue becomes a material incremental profit engine—defined for resolution purposes as non-advertising revenue reaching at least 15% of total revenue by year five. If data remains ancillary, a successful identity transition belongs in Direct Destination instead.

### 6. Community and moderator supply remain healthy enough to be conditions

Users contributed more than 2.3 billion posts and comments in the first half of 2026. Community moderators performed 41.3% of post-and-comment removals, versus 14.3% by company administrators. Reddit added another billion posts and comments in Q3 and reported growth in communities and contribution. (W2; W14.)

This confirms both the platform’s continuing supply and its dependence on volunteer labor. Current evidence does not support a standalone moderator-collapse outcome. A deterioration in contribution or moderation is instead an observable condition in Extracted Forum.

### 7. Regulation and leadership are cross-cutting

The UK ICO fine, EU VLOP obligations, age-assurance rules and privacy inquiries can increase cost and login friction. Conversely, required identity or age controls can accelerate Reddit’s login strategy and make controlled data access more defensible. Regulation therefore changes the severity and probability of each operating outcome but is not itself a mutually exclusive business mechanism. (W1, W15.)

Chief Product Officer Maria Angelidou-Smith departed October 14, with CTO Amit Puntambekar leading product until a replacement is appointed. The vacancy raises execution risk during the identity transition, but it does not independently determine Reddit’s distribution or revenue model. (W13.)

### 8. Default or liquidation is not supported

Reddit had $3.033 billion of cash and marketable securities, no funded debt, $494.3 million of unused revolver capacity and positive TTM owner cash flow. Even the operating-impairment outcome remains cash generative after cost adjustment. There is no primary evidence supporting a distinct default, restructuring or liquidation outcome over the forecast. Such an outcome is rejected rather than folded into the operating downside.

## Candidate disposition

| Candidate mechanism | Decision | Reason |
|---|---|---|
| Login converts open-web visitors into direct, personalized app/account users | Retain as O1 | Changes distribution, user identity, ad signals and scraping control together |
| Google/AI search continues as a cooperative discovery funnel | Retain as O2 | External discovery remains structurally different from a direct-user platform |
| Data, native search and commerce become a material utility business | Retain as O3 | Produces a different revenue mix and margin mechanism |
| AI/search extracts answers while login blocks discovery and licensing weakens | Retain as O4 | Neither direct conversion nor external distribution replaces lost discovery |
| Lower-funnel advertising step-up | Condition O1, O2 and O3 | Can succeed under several distribution structures |
| International monetization | Condition O1 and O2; weaker in O4 | Geographic driver, not a mutually exclusive business structure |
| Regulation/age assurance | Condition all outcomes | Cross-cutting shock and possible login accelerant |
| Moderator fracture | Condition O4 | Current contribution evidence does not support a standalone outcome |
| CPO transition | Condition all outcomes | Execution factor rather than an economic mechanism |
| Default/liquidation | Rejected | Cash, no debt and positive owner cash make it unsupported |

## Economic sizing

These are nominal operating endpoints for the later model, not DCF schedules or terminal assumptions. Revenue is compounded from the $3.088880 billion TTM base.

| ID | Revenue mechanism | Years 1–5 | Years 6–10 | Year-5 revenue | Year-10 revenue | Year-5 owner-cash margin | Year-10 owner-cash margin |
|---|---|---:|---:|---:|---:|---:|---:|
| O1 | Direct/app engagement, lower-funnel ads and international ARPU | 15% annual growth | 8% | $6.213bn | $9.129bn | 27% | 28% |
| O2 | Stabilized search discovery plus steady ad monetization | 9% | 5% | $4.753bn | $6.066bn | 21% | 22% |
| O3 | Ads plus material high-margin data/search/commerce revenue | 17% | 10% | $6.772bn | $10.907bn | 30% | 32% |
| O4 | Three years at −4%, then two years at 2% | 3% thereafter | 3% | $2.843bn | $3.296bn | 7% | 10% |

All growth and margin figures are **judgments**, sized from the primary evidence:

- O1 growth is well below current 53% revenue growth but assumes successful conversion of the large mobile-web funnel, continued lower-funnel ad improvement and partial closing of the international ARPU gap. The 28% year-10 owner-cash margin is only moderately above the 23.6% normalized operating proxy because later cash taxes, continued R&D, cloud purchases and user acquisition offset scale benefits.
- O2 assumes search remains useful but no longer delivers the exceptional recent user and pricing gains. Owner-cash margin remains slightly below the current operating proxy because Reddit continues spending to acquire and retain users while ad pricing normalizes.
- O3 requires non-advertising revenue to exceed 15% by year five, successful access control and renewed or expanded licensing/search arrangements. Higher gross-margin revenue supports a 32% year-10 owner-cash margin, but continuing product, AI-compute and moderation investment prevents a still higher assumption.
- O4 begins with an operating contraction rather than immediate failure. Logged-in/app users already generate more than 80% of monetization, so losing low-monetization visits does not translate one-for-one into revenue. Margins fall sharply as pricing, ad demand and contribution weaken, then recover modestly after cost reductions.

All four outcomes assume:

- No funded debt or net borrowing in the ordinary operating path.
- At least the research-stage $600 million operating-liquidity reserve remains in the business.
- Excess cash is valued separately and its interest is excluded from operating owner cash.
- SBC remains an expense and is not added back.
- Early cash taxes benefit from existing NOLs, while later owner-cash margins incorporate ordinary cash taxation.
- Repurchases and dilution are handled in the model’s per-share schedule, not inside operating owner cash.

## Probability judgments

Probabilities are unconditional subjective judgments derived solely from primary evidence. They sum exactly to **1.00**.

### O1 — Direct Destination: 34%

Support:

- Management has committed to testing and then implementing some form of global login restriction.
- Logged-in and app users already generate more than 80% of monetization.
- App and logged-in users grew sequentially in both regions.
- First-week app retention increased more than 50% year over year.
- Only 13% of eligible mobile-web users currently receive an app prompt, leaving a large conversion surface.
- Login improves personalization, ad signals, regulatory adaptation and scraping control simultaneously.

Contrary evidence:

- U.S. logged-in DAUq grew only 1% year over year.
- Search remains a source of re-engagement even for app/account users.
- Paid marketing helped offset user losses, and sales and marketing expense grew faster than revenue in Q3.
- The global login test has not reported results.
- The CPO departed just before the tests began.

A 34% probability recognizes that the strategy is concrete and supported by early retention evidence but still requires a major behavioral conversion that Reddit has never demonstrated at scale.

### O2 — Search Symbiosis: 31%

Support:

- Google and Reddit already have a multi-part data, search and cloud relationship.
- Google is adding inline links, source controls and source displays to AI search.
- Google says forum and first-person content remains valuable and that its AI features send billions of clicks to websites.
- Reddit’s advertising performance remained strong despite declining referral traffic.
- External search remains a cost-effective discovery channel if the partnership and link design stabilize referrals.

Contrary evidence:

- Reddit’s actual search referrals fell by more than one million per week in October.
- Google AI Mode has more than one billion monthly users and can answer many information queries without an outbound visit.
- Reddit is explicitly moving toward login restrictions rather than relying on the open-web status quo.
- Search algorithm decisions remain outside Reddit’s control.

The probability is slightly below O1 because the observed direction of traffic is adverse, even though both companies retain reasons to preserve a functioning exchange.

### O3 — Data Utility: 11%

Support:

- Reddit has two major live-data partners and multiple smaller data relationships.
- Its structured and continually refreshed corpus is difficult to reproduce lawfully.
- Login, API restrictions and litigation increase the practical value of authorized access.
- Reddit Answers, Reviews and search advertising can convert the corpus into native search and commercial products.
- Licensing and native utility products carry potentially attractive incremental economics.

Contrary evidence:

- Other revenue is only 5.37% of current revenue.
- Two partners account for substantially all licensing contract value.
- Both major terms are approaching expiry and no renewal has been announced.
- Remaining performance obligations are small relative to company revenue.
- Content remains publicly visible and unauthorized access is difficult to prevent.
- The product initiatives are pilots without disclosed adoption, revenue or retention.

The low probability reflects the large change in revenue mix required, not a stricter evidentiary standard for upside.

### O4 — Extracted Forum: 24%

Support:

- Search referral losses are already occurring and accelerating.
- U.S. DAUq declined both sequentially and year over year.
- Continued October trends could reduce total Q4 DAUq by a low-double-digit percentage.
- The login wall may reduce discovery and ad reach without converting enough users.
- Paid marketing and increased sales expense may fail to replace organic acquisition.
- Data licenses may not renew, while scraping and AI answers substitute for visits.
- Product-leadership transition and new regulation add execution friction.

Contrary evidence:

- Logged-in/app users already produce more than 80% of monetization and grew sequentially.
- Q3 ad revenue rose 54%, price 34%, and impressions 15%.
- Gross margin was 91.5%.
- Content contribution and community activity continue to grow.
- $3.0 billion of liquidity and no funded debt permit sustained investment and adjustment.

The evidence supports material operating impairment but not insolvency. The 24% probability is therefore assigned to a smaller, still-cash-generative forum rather than liquidation.

## Required tables

### Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | **Direct Destination** | Reddit successfully shifts from open/search-led discovery to logged-in and app habit. Identity improves personalization, retention, ad targeting and data control. Advertising remains at least 90% of revenue; international ARPU and lower-funnel products scale. Revenue grows 15% annually in years 1–5 and 8% in years 6–10; policy owner-cash margin reaches 27% in year 5 and 28% in year 10. Self-funded, no net debt. | **34%** | More than 80% of monetization already comes from logged-in/app users; sequential growth and first-week app retention support conversion. Against this, U.S. logged-in growth is only 1%, search also re-engages account users, marketing spend is rising, and login tests have no reported result. | International login-test conversion, retention and reach results beginning Q4 2026; global rollout; app/logged-in DAU, direct visits, first-week retention, user-acquisition cost and ad yield through FY2027–FY2028 |
| O2 | **Search Symbiosis** | Reddit remains materially accessible and external AI/search products continue as the principal discovery funnel. Renewed or modified partnerships stabilize referrals while Reddit monetizes contextual and lower-funnel ads. Data revenue remains ancillary. Revenue grows 9% annually in years 1–5 and 5% thereafter; owner-cash margin reaches 21% and 22%. Self-funded, no net debt. | **31%** | Google has a reciprocal Data API/Search/Vertex relationship and is increasing source links, but Reddit’s actual referrals are falling and AI Mode increasingly satisfies queries itself. Strong advertising despite traffic volatility keeps the mechanism plausible. | Google/OpenAI contract decisions; 2027 referral traffic and logged-out DAU; Google AI link design and Search Console referral data; whether Reddit keeps substantial content accessible without login |
| O3 | **Data Utility** | Reddit becomes a licensed live-data, native-search and product-discovery utility in addition to advertising. Authorized access, Answers, Reviews, search ads and commercial data uses become a material incremental profit engine; non-ad revenue reaches at least 15% by year 5. Revenue grows 17% annually in years 1–5 and 10% thereafter; owner-cash margin reaches 30% and 32%. Self-funded despite higher AI/cloud investment. | **11%** | Existing Google/OpenAI relationships and the structured corpus support the mechanism. The contrary evidence is stronger today: non-ad revenue is only 5.37%, contracts are concentrated and expiring, remaining obligations are small, scraping persists and product launches are unproven pilots. | Major partner renewals/new licenses during 2027; disclosed contract value and duration; other-revenue share; paid API adoption; Reddit Answers/Reviews usage, search-ad revenue and commerce economics by FY2028 |
| O4 | **Extracted Forum** | AI/search products answer from Reddit without sending sufficient traffic; login restrictions reduce discovery without enough conversion; licenses lapse or weaken, and contribution/ad demand slow. Revenue declines 4% annually for three years, grows 2% for two, then 3%; owner-cash margin falls to 7% in year 5 and recovers to 10% by year 10 after cost reductions. No default or funded debt; the company remains cash generative. | **24%** | Referral decline, U.S. user contraction, marketing dependence, login friction and license expiry are already observable. Logged-in monetization, strong ad pricing, high gross margin, growing content and $3 billion liquidity prevent the evidence from supporting failure or liquidation. | Q4 2026–FY2027 DAU and referral trajectory; failed login conversion; declining direct/app engagement; nonrenewal of both major licenses; slowing ad price/repeat spend; weakening post/comment and moderator activity during 2027–FY2028 |

### Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Login requirement and conversion of casual visitors | Management, analyst Q&A, Axios and user commentary | W1 risk factor; W2 pp. 5–6; W3 Q&A; W16 | **Drives O1; conditions O2 and O4.** It simultaneously changes distribution, identity, ad signals and scraping control. User backlash is anecdotal; test results decide the effect. |
| Google AI Overviews/AI Mode reducing referrals | Analyst Q&A, news and management | W1 user metrics; W2 pp. 4–5; W6–W8 | **Drives O2 and O4.** Primary evidence supports both displacement and continued link-based discovery, so uncertainty belongs in the probabilities. |
| Performance advertising and measurement | Media buyers, analyst Q&A and management | W1 ad price/impressions; W2 advertising pages; W9 | **Conditions O1, O2 and O3.** Current pricing and early tests are favorable, but company-selected cases do not establish platform-wide retention or ROAS. Not a separate outcome because it can succeed under several distribution models. |
| Paid user acquisition | Analyst Q&A and management | W1 sales-and-marketing increase; W2 pp. 5–6 | **Conditions O1 and O4.** Early paid-app retention resembles organic retention, but scale, acquisition cost and long-run contribution are undisclosed. |
| Data-license renewals with Google/OpenAI | Analyst Q&A, investor forums and management | W1 licensing risk factor; W3 Q&A; W4–W5 | **Drives O3; conditions O2 and O4.** Two partners represent substantially all contract value, terms are ending, and management says no deal is possible. |
| Anti-scraping restrictions and litigation | Management, news and developer/moderator discussion | W1 scraping risk; W12; Reddit Data API terms and filed complaints | **Conditions O1 and drives O3/O4.** Effective control strengthens identity and licensing; ineffective enforcement favors extraction. Pending complaints are allegations, not evidence that Reddit will prevail. |
| Reddit Answers and native AI search | Management and call Q&A | Reddit Answers announcement updated May 26, 2026; W2 | **Conditions O1 and drives O3.** It can improve direct habit or develop into a utility, but no revenue or cohort evidence supports treating success as established. |
| Reddit Reviews, search advertising and commerce intent | Company announcements and advertising trade discussion | W10–W11 | **Conditions O1/O2; drives O3 only if material.** Both are limited pilots with no disclosed economics. |
| International monetization and translation | Management and analyst Q&A | W1/W2 geography and ARPU; prior shareholder letters | **Conditions O1 and O2.** Revenue is growing faster than users, but a 5.69× U.S./international ARPU gap and absent contribution margins make a standalone outcome unsupported. |
| Moderator and contributor health | Forums, management and prior API protests | W2 corpus growth; W12; W14 | **Conditions all outcomes, especially O4.** Current contribution and moderation volumes reject a separate collapse candidate. |
| Privacy, age assurance and DSA compliance | Regulators, management and news | W1; W15 | **Conditions all IDs.** It may increase cost and friction but also accelerates authenticated access; as a cross-cutting factor it is not a standalone outcome. |
| Chief Product Officer departure | Management announcement | W13 | **Conditions all IDs.** It increases execution risk during the login transition but does not determine the eventual business mechanism. |
| Default, restructuring or liquidation | Research risk review | W1 balance sheet, liquidity and cash flow | **Rejected.** No debt, $3.0bn liquidity and positive owner cash do not support a separate failure outcome. |