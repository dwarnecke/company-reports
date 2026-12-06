# Reddit, Inc. (NYSE: RDDT) — research-stage valuation foundation

Valuation date: **November 24, 2026**, read from the shell in America/Chicago. Latest reported financial period: **September 30, 2026**.

Unless stated otherwise, dollar figures are USD millions.

- **[S] Sourced**: directly reported.
- **[D] Derived**: calculated from sourced inputs.
- **[J] Judgment**: analytical interpretation rather than a disclosed fact.

The TTM and normalization calculations are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261124T210020Z-915f/workings/01-research-baseline.ps1). The script uses PowerShell `[decimal]` arithmetic and begins with a known-value arithmetic check.

## Primary sources

All sources were retrieved November 24, 2026.

1. **Reddit, Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm)** — cover; Part I, Items 1 and 1A; Part II, Items 7 and 8; audited statements pp. 71–75; Notes 2, 3, 5, 8, 11, 13, 15 and 16.
2. **Reddit, Inc., [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm)** — cover; Part I, Item 1, pp. 6–20, including Notes 3, 8–14; Item 2, pp. 22–33; Part II, Items 1 and 1A, pp. 36–69.
3. **Reddit, Inc., [Q3 2026 Letter to Shareholders, Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000114/exhibit992q326.htm)** — pp. 2–5, 10 and 15–19.
4. **Reddit, Inc., [2026 Definitive Proxy Statement](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000060/rddt-20260423.htm)** — executive officers p. 23 and executive compensation pp. 30–31.
5. **Google, [“An expanded partnership with Reddit”](https://blog.google/company-news/inside-google/company-announcements/expanded-reddit-partnership/)** — February 22, 2024, partnership description.
6. **OpenAI, [“OpenAI and Reddit Partnership”](https://openai.com/index/openai-and-reddit-partnership/)** — May 16, 2024, partnership terms summary.
7. **IAB/PwC, [Internet Advertising Revenue Report: Full-year 2025](https://www.iab.com/wp-content/uploads/2026/04/IAB_PwC_Internet_Ad_Revenue_Report_Full_Year_2025_April_2026.pdf)** — p. 4 and methodology appendix, pp. 38–40.

## Security and capital structure

**[S]** The issuer is **Reddit, Inc.**, a Delaware corporation. RDDT represents its **Class A common stock**, $0.0001 par value, listed on the **New York Stock Exchange**. Class A has one vote per share. Unlisted Class B has ten votes per share; Class C, none outstanding, has no vote. (2025 10-K, cover and Item 1A, “multi-class structure.”)

The latest basic count was **146.942 million Class A plus 46.152 million Class B, or 193.094 million shares [D]**, as of October 28, 2026. No Class C shares were outstanding. At September 30, there were also 9.612 million options and 3.565 million RSUs. Reddit reported **206.3 million fully diluted shares outstanding [S]** at September 30; a simple sum of September 30 basic shares and these awards is 206.293 million [D]. This is the best available current valuation denominator, but it is not a November 24 count and future grants under the equity plan remain possible. (Q3 10-Q, cover and Notes 10–11; Q3 letter, p. 2.)

Founder/CEO Steve Huffman had the right, through voting agreements, to vote shares representing approximately **75% of combined Class A and B voting power** at December 31, 2025. Reddit qualified as a controlled company but said it did not then expect to use the NYSE governance exemptions. Advance Magazine Publishers also has specified director-designation and consent rights. This is a material governance difference between economic ownership of RDDT and control of Reddit. (2025 10-K, Item 1A, pp. 43–44.)

## Financial baseline and calculation definitions

TTM is **FY2025 + nine months 2026 − nine months 2025**. The interim figures are unaudited; the fiscal-year figures were audited by KPMG. (2025 10-K, Item 8; Q3 10-Q, Item 1.)

### Cash generation

**[D]** TTM operating cash flow was **$1,204.733 million** and conventional free cash flow, defined as operating cash flow less property and equipment purchases, was **$1,198.116 million**. FY2025/FY2024/FY2023 free cash flow calculated on the same basis was $684.169 million, $215.820 million and negative $84.838 million. The company uses the same FCF definition. (2025 10-K, cash-flow statement and Item 7; Q3 10-Q, cash-flow statement.)

This FCF is not automatically an owner-earnings figure:

- It includes the cash benefit from **$385.772 million of TTM SBC [D]**, which is economically relevant through dilution even though it is noncash in the period.
- It includes working-capital movements. The reported cash-flow components imply **$174.029 million of TTM working-capital investment [D]**, defined as the negative of changes in receivables, prepaid/other assets, payables and accrued/other liabilities. Lease-accounting changes are excluded.
- It deducts very little physical capex because Reddit hosts primarily through third-party infrastructure. Some economic investment therefore appears in hosting expense, R&D and SBC rather than capex.
- It does not capitalize most product development: the 10-K says development costs meeting capitalization criteria were not material. (2025 10-K, Note 2, “Software Development Costs.”)

### Current cost structure

**[D]** TTM gross profit was $2,827.800 million, or a **91.55% gross margin**. TTM R&D was 29.17% of revenue, sales and marketing 23.33%, G&A 9.65%, and GAAP operating margin 29.40%. These ratios come from reported expense lines rather than management’s adjusted expenses.

Cost of revenue principally comprises hosting and support for the website and apps, advertising delivery, targeting and measurement services, transaction processing, and payments to content partners. During the first nine months of 2026, cost growth reflected higher hosting usage for product enhancements and user activity, partly offset by lower hosting prices and efficiency. (Q3 10-Q, Item 2, “Cost of Revenue”; 2025 10-K, Note 2.)

### Reinvestment

R&D is the largest reported reinvestment line: **$900.938 million TTM [D]**, after $783.145 million in FY2025, $935.152 million in FY2024 and $438.346 million in FY2023. It is expensed and includes SBC; it should not be added to SBC as though the two were separate total costs.

Cash acquisitions were zero in FY2025 and the TTM period. In July 2024 Reddit acquired technology and workforce for $19.9 million of consideration: $17.1 million cash and $2.8 million equity. The purchase accounting included $4.3 million of developed technology and $15.9 million of goodwill; a further $10.7 million related mainly to future-service compensation rather than purchase consideration. (2025 10-K, Note 8.)

### Normalization issues

- **2024 IPO-triggered SBC:** The IPO satisfied the performance condition on double-trigger RSUs, producing a **$534.7 million cumulative SBC charge [S]**. Removing only that specified charge changes FY2024 operating loss from $560.568 million to **$25.868 million [D]**. It is a legitimate historical one-off, but removing all SBC would be inappropriate because Reddit continues to use equity compensation: TTM SBC was $385.772 million, or 12.49% of revenue [D]. (2025 10-K, Note 13.)
- **2023 restructuring:** Reddit recorded $8.098 million of primarily severance and benefit costs. Excluding it changes the 2023 operating loss to **$132.063 million [D]**. (2025 10-K, Item 7, non-GAAP reconciliation.)
- **Taxes:** Reddit maintained a full valuation allowance against U.S. federal and state deferred-tax assets at September 30, 2026. It said a significant release could become supportable within twelve months, which would create a large accounting tax benefit. Consequently, recent GAAP net income and tax expense are not a sound steady-state cash-tax assumption. At FY2025 Reddit had $1.7 billion of federal NOLs, generally indefinite but subject to the 80%-of-taxable-income limitation, and $806.1 million of state NOLs beginning to expire in 2026. (Q3 10-Q, Note 12; 2025 10-K, Note 15.)
- **Interest and investment income:** A large cash and securities portfolio contributes other income, helping net income exceed operating income. That income should be separated from operating earnings in valuation.
- **UK penalty:** The £14.5 million UK ICO penalty is being appealed. The filing does not establish its final amount or timing, so no normalization adjustment is made here. (Q3 10-Q, Note 9.)

## Liquidity, debt and fixed commitments

At September 30, 2026 Reddit held **$1.358 billion cash and equivalents and $1.676 billion marketable securities [S]**. (Q3 10-Q, balance sheet.)

The company has a $500 million revolving facility accessible through **July 1, 2030**. Outstanding letters of credit totaled $5.7 million and aggregate availability was $494.3 million. Thus there were **no funded revolver borrowings [D]** at September 30. The facility is secured by substantially all assets, including IP, and contains leverage and other restrictive covenants. (Q3 10-Q, Note 8 and Item 1A.)

At FY2025 Reddit had $372.2 million of purchase commitments, primarily cloud infrastructure, comprising $207.0 million due in 2026 and $165.2 million over the following two years. These are operating commitments rather than balance-sheet debt but matter to future gross profit. Operating-lease commitments were $26.0 million. (2025 10-K, Item 7, “Contractual Obligations and Commitments.”)

## How the business works

Reddit reports **one operating and reportable segment**. CEO Steve Huffman is the chief operating decision maker and evaluates consolidated profitability. Advertising and other revenue are revenue streams, not GAAP segments, and Reddit does not disclose their separate operating profits. (Q3 10-Q, Note 14; 2025 10-K, segment note.)

### Users, communities and content

Reddit organizes user-created posts and comments into more than **100,000 active topic communities**. Users rank content through voting; volunteer moderators set and enforce community-specific rules on top of site-wide policies. This creates both the consumer product and the content inventory used for search, advertising and licensing. (2025 10-K, Item 1, “The Power of Reddit’s Communities.”)

At Q3 2026:

- Global DAUq was **130.3 million**, up 12% year over year.
- U.S. DAUq was **50.7 million**, down 2%.
- International DAUq was **79.6 million**, up 24%.
- Logged-in DAUq was **53.5 million**, up 7%; logged-out DAUq was 76.8 million.
- WAUq was **515.2 million**, up 16%.
- DAUq/WAUq was approximately 25%, versus 27% in earlier periods reported in the 10-Q. (Q3 letter, pp. 3 and 15; Q3 10-Q, Item 2.)

A DAUq is a unique identifier, not necessarily a unique human. Reddit acknowledges that people can use multiple accounts, bots may not all be removed, and cross-device deduplication is imperfect. The figures should therefore be treated as consistent platform activity metrics, not verified counts of individual people. (2025 10-K, Item 1A, “metrics may not accurately reflect actual people.”)

### Advertising

Advertising generated **$2,062.480 million, or approximately 94% of FY2025 revenue [S]**, versus $1,185.456 million and approximately 91% in FY2024. Advertisers generally buy clicks, impressions, views or fixed-duration campaigns. Revenue is consequently driven by monetizable impressions or other ad units multiplied by auction or contracted pricing. (2025 10-K, Note 3 and Note 2, “Revenue Recognition.”)

Q3 2026 advertising revenue was **$847 million**, up 54%. The 10-Q attributes nine-month advertising growth primarily to higher pricing and, to a lesser extent, more impressions. Reddit sells full-funnel formats and is expanding measurement, conversion APIs, automated campaign optimization, product ads and agency integrations. (Q3 letter, p. 3; Q3 10-Q, Item 2, “Revenue.”)

Customer concentration is meaningful but not dominated by one disclosed advertiser:

- Top ten advertisers produced approximately **21% of FY2025 revenue**, down from 25% in FY2024.
- Advertisers generally make no long-term commitments.
- No individual customer accounted for 10% or more of total revenue or receivables. (2025 10-K, Item 1A and Note 2, “Concentration of Credit Risk.”)

### User monetization

Quarterly ARPU at Q3 2026 was:

- Global: **$6.87**, up 36%.
- United States: **$13.82**, up 53%.
- International: **$2.43**, up 32%. (Q3 letter, p. 15.)

ARPU combines all revenue with DAUq and is not a pure advertising price or cohort-LTV measure. The more than fivefold U.S./international gap shows where monetization differs, but Reddit does not disclose per-user hosting expense, gross profit by geography, advertiser acquisition cost, retention by cohort, or LTV. Those omissions prevent a complete unit-economics calculation.

Logged-in and app users represented more than 80% of monetization according to management, despite logged-in users being less than half of DAUq. This is management-provided operating evidence, not an audited revenue disaggregation. (Q3 letter, p. 5.)

### Other revenue and content licensing

Other revenue was **$140.026 million in FY2025** and $114.749 million in FY2024. It primarily comprises content licensing; Premium and Gold were not material. Licensing contracts generally provide time-limited API access for fixed or usage-based fees recognized as the customer consumes access, usually ratably. (2025 10-K, Notes 2–3.)

At September 30, 2026, remaining obligations from long-term contracts were **$62.4 million**, comprising $31.9 million expected during the remainder of 2026 and $30.5 million in 2027, down from $143.7 million at FY2025. Contracted backlog therefore does not by itself establish durable licensing revenue beyond 2027. (Q3 10-Q, Note 3.)

Substantially all licensing contract value was derived from **two partners** at FY2025. The filing does not name them in that disclosure. Google and OpenAI separately announced Data API partnerships in 2024, confirming commercial demand for real-time structured Reddit content, but their public announcements omit contract economics and should not be assumed to identify the two concentrated partners without further disclosure. (2025 10-K, Item 1A; Google and OpenAI partnership announcements.)

### Search distribution versus direct use

Google and other search engines historically supplied a large logged-out audience. Q3 2026 search referrals fell meaningfully, with the decline accelerating late in the quarter; in October management observed more than one million fewer referrals per week on average. Management said continuation of that rate could reduce Q4 DAUq by a low-double-digit percentage from the 130 million base. This was a conditional management warning, not an established Q4 result. (Q3 letter, pp. 4–5.)

The company also disclosed plans to test login requirements in international markets during Q4 2026 and later some form of restriction globally. The potential benefit is better first-party identity, personalization and data protection; the disclosed risks are fewer users and reduced ad reach. (Q3 10-Q, Item 1A, “logged-in requirements.”)

This creates a central operating tension: open web access maximizes reach and search discovery, while direct logged-in use is more monetizable and makes content harder to scrape.

## Industry position and competition

IAB/PwC reported **$294.6 billion of U.S. internet advertising revenue in 2025, up 13.9%**. The study combines directly supplied company information, public information and estimates and is not an audited census. Reddit’s advertising revenue is global, while the IAB total is U.S.-only, so a defensible market-share percentage cannot be obtained by dividing the two. Reddit remains much smaller in advertising revenue than the largest digital platforms, but it has demonstrated materially faster recent company-reported growth. (IAB/PwC report, p. 4 and methodology appendix; Reddit 2025 10-K.)

Competition is multidimensional:

- For information and answers: Google, Amazon, YouTube, Wikipedia, X, ChatGPT, Gemini and Anthropic.
- For time, content and community: Meta platforms, TikTok, YouTube, X and other social/community products.
- For advertising budgets: Google, Meta, Snap, TikTok, Pinterest, X and specialist ad platforms.
- AI summaries and agents can either surface Reddit content or replace visits to Reddit.
- Unauthorized scraping can train competing products without paying Reddit. (2025 10-K, Item 1, “Competition”; Q3 10-Q, Item 1A.)

The competitive position is therefore not simply “social media.” Reddit simultaneously competes in interest-based social participation, web search results, product research, entertainment, performance advertising and AI training data.

## Customers, suppliers and operating dependencies

- **Advertisers:** numerous, but the top ten provided 21% of FY2025 revenue and have no long-term commitments.
- **Licensing partners:** high contract-value concentration in two medium-term partners.
- **Content suppliers:** Redditors and volunteer moderators. The 10-K warns that a large portion of content comes from a small group of prolific contributors.
- **Infrastructure suppliers:** primarily AWS and Google Cloud. Reddit considers alternatives available, but migration could disrupt operations. The October 2025 AWS outage temporarily made Reddit inaccessible.
- **Distribution:** search engines and app platforms. The 2026 referral decline demonstrates that search algorithms and AI summaries can alter audience volume quickly.
- **Labor:** 2,555 employees at FY2025, up from 2,233. Product development, sales and moderation-support capabilities are labor- and SBC-intensive. (2025 10-K, Items 1 and 1A and Note 2.)

Google occupies several roles at once: infrastructure supplier, search distributor, advertising competitor, AI competitor and content-access partner. That relationship provides reach and revenue but is not independence.

## Management, incentives and capital allocation

Steve Huffman is co-founder, CEO, president and a director. Jennifer Wong has been COO since 2018 and Andrew Vollero CFO since 2021. Founding engineer Christopher Slowe moved from CTO to Senior Technical Fellow in April 2026. Benjamin Lee is Chief Legal Officer. (2026 proxy, p. 23.)

For 2025, executive annual bonuses were weighted **40% DAUq, 40% revenue and 20% adjusted EBITDA**, resulting in 165% aggregate funding. Long-term compensation relies heavily on options and RSUs. Adjusted EBITDA excludes SBC and related taxes. **[J]** The plan rewards growth and profitability, but the use of an SBC-excluding profit measure means shareholders must separately monitor dilution and repurchase economics. (2026 proxy, pp. 30–31.)

Reddit spent $340.0 million repurchasing Class A shares during the first nine months of 2026 under a $1.0 billion authorization. It repurchased about 670,000 shares for $100 million in Q3 at an average $149.81. Reported fully diluted shares declined 0.3% sequentially, although they would have been approximately flat excluding the repurchase. (Q3 10-Q, cash-flow statement and Note 10; Q3 letter, pp. 2 and 10.)

## Regulation and litigation

### Content liability and online-safety rules

Section 230 currently limits some U.S. liability for third-party content and moderation decisions, but proposed restrictions and litigation theories based on platform design could reduce those protections. This is an industry framework, not a Reddit-specific legal moat. (Q3 10-Q, Item 1A, “regulation of content.”)

Reddit was formally designated a **Very Large Online Platform** under the EU Digital Services Act in August 2026, with additional obligations applying by January 2027. These include content moderation, transparency, advertising and child-safety requirements. Age-verification and minimum-age rules could add cost, create privacy challenges and restrict user access. (Q3 10-Q, Item 1A.)

### Privacy and data licensing

The Dutch Data Protection Authority has inquired into whether Reddit’s content licensing complies with GDPR principles. Unauthorized scraping complicates user deletion and privacy rights, while restrictions on licensing could reduce data revenue or require product changes. Potential GDPR fines can reach the greater of €20 million or 4% of global annual turnover in the EU, with a separate UK regime. These are statutory maxima, not estimates of Reddit’s probable liability. (Q3 10-Q, Item 1A, “content licensing” and “data privacy.”)

The UK ICO issued a **£14.5 million penalty notice** in February 2026. Reddit is appealing. The filing did not establish the final outcome or cash timing. (Q3 10-Q, Note 9.)

### Shareholder litigation

A securities class action alleges misstatements concerning Google Search and AI Overviews. The first amended complaint was dismissed with leave to amend on August 13, 2026; plaintiffs filed a second amended complaint on October 23. Related derivative complaints were also filed, and damages are unspecified. These are allegations, not established facts. (Q3 10-Q, Note 9.)

The 10-Q stated that Reddit’s next motion was due November 23, 2026. I did not establish a later company filing or primary court update as of the November 24 valuation date, so the current procedural status beyond the 10-Q is missing.

## Moat assessment

### Community network and accumulated participation

**[J]** Reddit’s strongest current barrier is the combination of many established niche communities, their norms and an accumulated archive of discussions. New participants find existing communities and content; contributors seek existing audiences; each reinforces the other. The platform has operated for 21 years, supports more than 100,000 active communities, and management describes a corpus of more than 27 billion posts and comments. This protects engagement, ad inventory and direct usage.

Against it: users can multi-home, there is no contractual lock-in, contribution is concentrated among prolific users, moderators can disrupt communities, and search/AI products can extract the informational value without sending traffic back.

### Content corpus and freshness

**[J]** Continuously updated human conversation, organized by subject and ranked by users, is scarcer than generic public text. It supports search, recommendations, contextual advertising and licensing. The Google and OpenAI agreements provide external validation that structured, fresh access has value.

Against it: public pages have already been scraped, contractual protections are difficult to enforce globally, licensing is concentrated and medium-term, privacy rules may restrict use, and low-quality or AI-generated content could reduce corpus value. Its durability is therefore outcome-dependent rather than assured.

### First-party interest and contextual signals

**[J]** Community membership, visits, votes, posts and discussion context provide interest signals that do not require real-world identity. These can improve personalization and ad targeting when third-party identifiers are constrained.

Against it: Google and Meta have much larger data and advertiser ecosystems; only 53.5 million of 130.3 million Q3 DAUq were logged in; and Reddit has not disclosed advertiser retention, incremental return on ad spend or independently verified measurement sufficient to establish equivalent performance.

### Community identity and reputation

**[J]** Accounts can accumulate history, reputation, community relationships and moderator status, creating soft switching costs for committed users. This protects repeat direct participation more than casual search visits.

Against it: switching is technically easy, pseudonymous users can recreate accounts, and most Q3 DAUq were logged out. This is a narrow, outcome-dependent captivity rather than broad customer lock-in.

### Volunteer moderation network

**[J]** Experienced moderators and community-specific rules allow Reddit to operate a very broad set of communities without centrally producing or reviewing every item of content. This supports operating scale and topic breadth.

Against it: moderators are independent volunteers, can leave or protest, and regulatory requirements may force more centralized moderation and compliance spending. Moderator concentration can itself become a source of bargaining power or disruption.

### Items not counted as moats

- The cash balance is financial capacity, not a barrier.
- Large ad-market growth is an opportunity, not a company advantage.
- AWS and Google Cloud dependence does not demonstrate lower infrastructure cost than competitors.
- Patents, trademarks and copyrights were not shown to exclude major rivals.
- Section 230 and similar rules apply broadly and may change.
- Google/OpenAI contracts are medium-term commercial arrangements, not permanent barriers.
- Current revenue growth and scale are outcomes, not moats by themselves.

## Limitations carried to later stages

- Q3 2026 statements are unaudited, and no Q4 actual results were available.
- Revenue streams have no disclosed separate operating profit or gross margin.
- Advertiser count, retention, cohort spending, CAC and campaign-level return data are absent.
- User retention cohorts and per-user service costs are absent.
- Licensing partner economics and renewal terms are undisclosed.
- DAUq identifies devices/accounts probabilistically and is not a count of unique people.
- The £14.5 million UK penalty and shareholder cases remain unresolved.
- The tax valuation-allowance release could distort a future GAAP period without equivalent recurring cash economics.
- FY2024’s IPO SBC catch-up is nonrecurring, but ongoing SBC and dilution are material.
- No probability or forecast is assigned here; those belong to the weigh stage.

## Findings to carry forward

Reddit is presently a single-segment, high-gross-margin advertising platform with a small but strategically relevant content-licensing stream. Its balance sheet has substantial cash and no funded debt, while physical capex is low because cloud suppliers provide the infrastructure. The resulting cash conversion is strong, but reported FCF benefits from material SBC and should not be treated as dilution-free.

The most important operating distinction is between Reddit’s large search-supplied, logged-out audience and its smaller but more monetizable direct, logged-in audience. Advertising pricing and monetization increased sharply through Q3 2026 even as U.S. users and search referrals weakened. The unresolved question is whether direct usage and monetization can remain strong if open-web discovery falls or login restrictions reduce reach.

The defensible assets are established communities, their accumulated and continually refreshed conversations, and the interest signals generated around them. Their value depends on continued voluntary participation, effective moderation, enforceable control of data, advertiser performance and the company’s ability to convert casual international traffic into durable direct usage.

### Baseline

| Line | Trailing twelve months to Sep. 30, 2026 | Latest fiscal year: 2025 | Prior fiscal year: 2024 | Two fiscal years ago: 2023 |
|---|---:|---:|---:|---:|
| Revenue | **$3,088.880 [D]** | $2,202.506 [S] | $1,300.205 [S] | $804.029 [S] |
| Operating income (loss) | **$908.042 [D]** | $441.984 [S] | $(560.568) [S] | $(140.161) [S] |
| Net income (loss) | **$991.696 [D]** | $529.721 [S] | $(484.276) [S] | $(90.824) [S] |
| Depreciation and amortization | **$16.879 [D]** | $15.948 [S] | $15.643 [S] | $13.702 [S] |
| Capital expenditures | **$6.617 [D]** | $6.706 [S] | $6.248 [S] | $9.724 [S] |
| Operating working-capital investment | **$174.029 [D]** | $169.581 [D] | $65.071 [D] | $24.233 [D] |
| Stock-based compensation | **$385.772 [D]** | $343.180 [S] | $801.646 [S] | $47.598 [S] |
| R&D expense / primary expensed reinvestment | **$900.938 [D]** | $783.145 [S] | $935.152 [S] | $438.346 [S] |
| Cash acquisitions, net of cash acquired | **$0 [D]** | $0 [S] | $17.137 [S] | $0 [S] |
| Capitalized software development | Not separately disclosed; annual policy says qualifying amounts were not material [S] | Not material; amount undisclosed [S] | Not material; amount undisclosed [S] | Not material; amount undisclosed [S] |
| Operating cash flow | **$1,204.733 [D]** | $690.875 [S] | $222.068 [S] | $(75.114) [S] |
| Free cash flow: CFO less capex | **$1,198.116 [D]** | $684.169 [D] | $215.820 [D] | $(84.838) [D] |

### Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Reddit — single operating/reportable segment | User-created communities monetized through advertising, content licensing and immaterial user products; CEO manages consolidated profitability | **$2,202.506 [S]** | **$1,300.205 [S]** | **$441.984 [S]** |
| Advertising revenue stream; not a reportable segment | CPC, CPM, CPV and fixed-fee ads; revenue varies with delivered units and pricing | $2,062.480 [S] | $1,185.456 [S] | Not disclosed |
| Other revenue stream; not a reportable segment | Primarily fixed- or usage-fee content licensing recognized over access periods; Premium and Gold immaterial | $140.026 [S] | $114.749 [S] | Not disclosed |
| Unallocated/consolidated costs | Hosting and ad delivery, R&D, sales and marketing, and G&A are managed and disclosed only on a consolidated basis | — | — | No separate allocation; consolidated costs and expenses were $1,760.522 [S] |

### Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Established community network and norms | Whole company | Strategic position | Protects engagement, content supply, direct use and ad inventory | More than 100,000 active niche communities, longstanding norms, voting and community-specific moderation; counterevidence is easy multi-homing and contributor concentration | Core contributors or moderators leave, communities fragment, or substitute products provide comparable participation and belonging | **Structural [J]** |
| Accumulated and continually refreshed discussion corpus | Whole company; especially other revenue and discovery | Scarce resources and know-how | Supports search, recommendations, advertising context and data licensing | Decades of topic-organized, ranked human conversation and fresh updates; Google/OpenAI API demand validates utility, but public scraping weakens exclusivity | Scraping commoditizes the corpus, privacy/IP rules restrict use, quality declines, or users stop contributing | **Outcome-dependent [J]** |
| First-party community interest graph and ad context | Advertising | Scarce resources and know-how | Improves personalization, contextual targeting and potentially pricing without requiring real-world identity | Proprietary history of community visits, joins, votes and contributions integrated into product and auction systems; larger rivals have broader data and ad stacks | Measurement or advertiser returns disappoint, direct-user signals fail to grow, or privacy rules restrict their use | **Outcome-dependent [J]** |
| Account reputation, relationships and community roles | Whole company | Customer captivity | Supports repeat direct use and content contribution among committed users | Post history, karma, subreddit relationships and moderator status create soft switching costs; most users remain logged out and technical switching is easy | Users recreate identity elsewhere or direct engagement fails to deepen | **Outcome-dependent [J]** |
| Volunteer moderator network | Whole company | Cost and scale | Enables broad community coverage and community-specific governance without centrally producing all content | Experienced moderator teams, tools and accumulated local knowledge are difficult to recreate at platform breadth; moderators can also exercise disruptive leverage | Moderator loss or revolt, failure to control abuse, or regulation requires much more centralized moderation | **Outcome-dependent [J]** |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| Can direct and logged-in use offset declining search referrals? | Q3 global DAUq grew 12%, but U.S. DAUq fell 2%; search referrals declined meaningfully and by more than one million per week on average in October. Logged-in/app users supplied over 80% of monetization according to management. | Actual Q4 and subsequent DAUq by logged-in/out, app/web and geography; retention cohorts; direct visits; impressions and revenue after controlling for paid user marketing |
| Do login requirements improve value per user without destroying reach? | Management plans international tests followed by some global restriction; disclosed benefits are stronger signals and data protection, while disclosed risks include lower users and ad reach. | Test-cohort conversion, retention, contribution, ad load, ARPU and total revenue versus control groups, followed by scaled U.S. evidence |
| How durable is advertising pricing growth? | Q3 ad revenue rose 54%, driven primarily by pricing and secondarily by impressions; U.S. ARPU rose 53% despite U.S. DAUq declining. Advertisers have no long-term commitments. | Price versus mix disclosure, advertiser count and retention, spend cohorts, auction density, conversion measurement and independently verified incremental return on ad spend |
| How much of international usage can be monetized economically? | International DAUq grew 24%, but international ARPU was $2.43 versus $13.82 in the U.S.; company does not disclose geographic margins. | Country-level ad demand, ARPU and retention, localized sales costs, hosting/content-moderation costs and geographic contribution margin |
| Will concentrated licensing contracts renew on attractive terms? | Other revenue was 6% of FY2025 revenue; substantially all contract value came from two partners, and remaining long-term obligations fell to $62.4 million through 2027. | Named partner concentration, renewal dates, pricing, usage volumes, incremental costs, backlog beyond 2027 and enforceable outcomes against unauthorized commercial scraping |
| Can Reddit sustain content quality and moderation as it scales? | More than 100,000 active communities and a large corpus create value, but a small group supplies much content and moderators are volunteers who can disrupt communities. | Contributor and moderator retention, concentration trends, healthy-community metrics, abuse prevalence, moderation cost per unit and outcomes from product/policy changes |
| What is steady-state dilution and cash taxation? | TTM SBC was $385.8 million; buybacks partly offset issuance. U.S. deferred-tax assets retain a full valuation allowance, while a significant accounting release may occur. | Annual grant policy, fully diluted share progression net of buybacks, cash taxes by jurisdiction, Section 382 limitations and the eventual valuation-allowance release reconciliation |
| What is the final legal and regulatory cash cost? | UK ICO imposed a £14.5 million appealed penalty; Dutch AP is examining licensing; DSA VLOP obligations begin by January 2027; shareholder litigation is unresolved. | Final administrative and court decisions, cash settlements, required product changes, compliance headcount and any post-November 23 securities-case docket update |