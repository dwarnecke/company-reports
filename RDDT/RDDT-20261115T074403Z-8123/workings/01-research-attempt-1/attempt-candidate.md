# Reddit, Inc. (NYSE: RDDT) — Research stage

## Scope and evidence convention

Valuation date: **November 15, 2026**, read from the shell at 02:02:55 CST.

Security: **Reddit, Inc. Class A common stock**, $0.0001 par value, listed on the New York Stock Exchange under **RDDT**. Class A receives one vote per share; Class B receives ten votes per share, but the classes have the same economic rights. This research and any later per-share valuation therefore relate to the publicly traded Class A economic interest. No market quote, analyst estimate, price target, consensus forecast, or reverse DCF was used. (P1, cover page; P3, Note 11.)

Labels used below:

- **Fact** — reported in a cited primary source.
- **Derived** — reproduced arithmetic from cited facts.
- **Judgment** — analytical conclusion rather than a company-reported fact.
- Dollar amounts are **USD millions** unless otherwise stated.

The reproducible PowerShell calculations are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/RDDT/RDDT-20261115T074403Z-8123/workings/01-research-baseline.ps1). The script begins with a known decimal-arithmetic test and prints every material calculation from stated inputs.

## Source register

All sources were retrieved November 15, 2026, between 01:44 and 02:03 CST.

Primary company and regulatory evidence:

- **P1 — [SEC, Reddit, Inc., Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000116/rddt-20260930.htm)**, filed October 30, 2026. Locators: cover page; financial statements pp. 6–11; Notes 3 and 8–11, pp. 13–19; MD&A pp. 22–33; risk factors pp. 36–72.
- **P2 — [SEC, Reddit, Inc., Q3 2026 Shareholder Letter, Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000114/exhibit992q326.htm)**. Locators: guidance and share count pp. 10–11; operating metrics pp. 12–15; statements pp. 16–18.
- **P3 — [SEC, Reddit, Inc., 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000022/rddt-20251231.htm)**, filed February 6, 2026. Locators: Business pp. 5–11; audit report pp. 69–70; statements pp. 71–75; Notes 2, 4, 8, 11, 12, 16 and 17, pp. 77–96; Item 9A.
- **P4 — [SEC, Reddit, Inc., 2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1713445/000171344525000018/rddt-20241231.htm)**. Locators: statements pp. 72–75; Notes 2, 10, 12 and 17; restructuring and crypto disclosures in MD&A.
- **P5 — [SEC, Reddit, Inc., confidential draft registration statement containing audited 2020–2021 financial statements](https://www.sec.gov/Archives/edgar/data/1713445/000095012322003284/filename1.htm)**, submitted March 1, 2022. Locators: statements F-4 through F-7; stock compensation F-30–F-31; income taxes F-32. This supplies the fifth annual year because Reddit had not yet filed a public-company 10-K for 2021.
- **P6 — [SEC, Reddit, Inc., 2026 definitive proxy statement](https://www.sec.gov/Archives/edgar/data/1713445/000171344526000060/rddt-20260423.htm)**, filed April 23, 2026. Locators: board structure pp. 3–4; management pp. 23–25; compensation pp. 44–47; ownership and Advance rights pp. 48–54.
- **P7 — [UK Information Commissioner’s Office, “Reddit issued with £14.47m fine for children’s privacy failures”](https://ico.org.uk/about-the-ico/media-centre/news-and-blogs/2026/02/reddit-issued-with-1447m-fine-for-children-s-privacy-failures/)**, February 24, 2026, updated April 1, 2026. Locator: findings, fine and appeal sections.
- **P8 — [European Commission, “Commission designates ChatGPT, Reddit and Roblox under the Digital Services Act”](https://digital-strategy.ec.europa.eu/en/news/commission-designates-chatgpt-reddit-roblox-under-digital-services-act)**, August 31, 2026. Locator: Reddit designation and four-month compliance period.
- **P9 — [Reddit, Inc., “Reddit Acquires Creative Intelligence Platform Memorable AI”](https://redditinc.com/news/reddit-acquires-creative-intelligence-platform-memorable-ai-to-further-enhance-advertiser-performance)**, August 1, 2024. Locator: acquisition announcement.

Competitor primary evidence:

- **C1 — [SEC, Meta Platforms, Inc., 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm)**, Family of Apps results and revenue disaggregation.
- **C2 — [SEC, Alphabet Inc., 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm)**, Google Services segment and advertising revenue tables.
- **C3 — [SEC, Snap Inc., 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1564408/000156440826000013/snap-20251231.htm)**, statements of operations and revenue disaggregation.
- **C4 — [SEC, Pinterest, Inc., 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1506293/000150629326000021/pins-20251231.htm)**, statements of operations and business description.

Outside views, used only as leads:

- **O1 — [Digiday, “Reddit has carved out an upper funnel niche for brand advertisers”](https://digiday.com/media-buying/reddit-has-carved-out-an-upper-funnel-niche-for-brand-advertisers/)**, February 26, 2026. Locators: practitioner comments on budget allocation, conversion performance and measurement.
- **O2 — [r/ModCoord, “Today’s AMA With Spez Did Nothing to Alleviate Concerns: An Open Response”](https://www.reddit.com/r/ModCoord/comments/145l7wp/todays_ama_with_spez_did_nothing_to_alleviate/)**, June 10, 2023. Locators: organizer’s claims about participating communities and moderator concerns. These claims are self-reported and are not treated as verified counts.

## Principal findings

Reddit is now a profitable, asset-light advertising platform with unusually rapid recent monetization, but the quality of that profitability needs careful normalization. **TTM revenue was $3.089 billion and reported net income was $991.7 million**, yet $98.4 million of TTM other income—principally interest on a large investment balance—is included in net income. The business also incurred $385.8 million of SBC and absorbed $174.0 million of working capital. (P1, pp. 6 and 11; P3, pp. 71–75; derived.)

The strongest present competitive barrier is the interaction among Reddit’s communities, users, accumulated conversations, votes and volunteer moderators. That is a real network mechanism, not merely a claim based on size. It is nevertheless porous: users and advertisers can multi-home, search engines control important referral traffic, moderators are not captive, and generative-AI products can substitute for visits or extract answers from Reddit content. (P1, risk factors pp. 36–72; P3, Business pp. 5–11.)

Reddit’s accumulated, structured corpus is a second potential advantage because it supports search, contextually targeted advertising and licensing. Its durability is only outcome-dependent: much of the content is publicly visible, unauthorized scraping is difficult to stop, and substantially all current licensing contract value comes from two partners whose terms are approaching expiry. (P1, Notes 3 and 8 and risk factors.)

Advertising accounts for **94.63% of TTM revenue**. Advertisers generally make short-duration purchases and have many alternatives, while the top ten represented 21% of 2025 revenue. Reddit therefore has concentration and bargaining-power risk even though no individual advertiser exceeded 10%. (P3, revenue and customer-concentration notes; derived.)

The balance sheet is strong: $3.033 billion of cash and marketable securities at September 30, 2026, no funded debt, and $494.3 million available under its revolver after letters of credit. The economic offset is large contracted cloud purchasing: $1.46 billion with AWS and Google through 2029. Low reported capex therefore understates the operating infrastructure commitment. (P1, pp. 7, 16–17.)

Governance remains controlled despite a nominally independent board. Advance held 65.2% of voting power at the proxy date, and Steve Huffman’s reported voting power including proxies was 76.1%. Advance also has director, observer and consent rights over specified major decisions. (P6, pp. 48–54.)

## Baseline financial inputs

### Trailing twelve months

TTM is **FY2025 + nine months ended September 30, 2026 − nine months ended September 30, 2025**. The fiscal-year amounts come from P3; both interim periods come from P1. Every amount below was recomputed in decimal arithmetic.

Working-capital investment is defined consistently as the negative cash effect of changes in accounts receivable, prepaid and other operating assets, accounts payable, and accrued and other operating liabilities. It excludes operating-lease right-of-use movements. Positive amounts mean cash was absorbed.

| Line, $m | FY2025 fact | 9M2026 fact | 9M2025 fact | TTM derived |
|---|---:|---:|---:|---:|
| Revenue | 2,202.506 | 2,363.273 | 1,476.899 | **3,088.880** |
| Advertising revenue | 2,062.480 | 2,233.291 | 1,372.757 | **2,923.014** |
| Net income | 529.721 | 740.093 | 278.118 | **991.696** |
| D&A | 15.948 | 12.728 | 11.797 | **16.879** |
| Capex | 6.706 | 3.453 | 3.542 | **6.617** |
| Working-capital investment | 169.581 | 105.723 | 101.275 | **174.029** |
| SBC expense | 343.180 | 300.594 | 258.002 | **385.772** |
| Operating cash flow | 690.875 | 937.926 | 424.068 | **1,204.733** |
| Other income, net | 86.706 | 75.398 | 63.716 | **98.388** |
| R&D expense | 783.145 | 702.053 | 584.260 | **900.938** |
| Sales and marketing | 503.863 | 556.760 | 340.011 | **720.612** |

Rechecks:

- Advertising mix: $2,923.014 / $3,088.880 = **94.630%**. **Derived.**
- Capex/revenue: **0.214%**; D&A/revenue: **0.546%**. **Derived.**
- R&D/revenue: **29.167%**; sales and marketing/revenue: **23.329%**. **Derived.**
- Company-style free cash flow, CFO less capex: $1,204.733 − $6.617 = **$1,198.116 million**. **Derived, but not the owner-cash-flow definition required by the analytical policy.**

### Owner cash flow bridge

The policy bridge gives:

\[
991.696 + 16.879 - 6.617 - 174.029 - 0 + 0
= \mathbf{827.929}
\]

Thus **unnormalized TTM owner cash flow is $827.929 million**, or 26.804% of revenue. **Derived.**

Inputs and limitations:

- Net income already includes interest, taxes, minority claims and SBC. Reddit has no disclosed minority claim, and **SBC is not added back**.
- Net borrowing is zero because Reddit had no funded debt issuance or repayment.
- No additional cash acquisition or other separately identifiable reinvestment was found in the TTM cash-flow statements. This does **not** mean all economic growth investment is zero: substantial R&D and marketing investment is already expensed in net income, and the filings do not permit a reliable growth/maintenance split.
- The amount is not yet normalized. If excess cash is separately valued later, related after-tax investment income must be removed from earnings. TTM other income was $98.388 million and was principally interest income, but the filing does not disclose an exact TTM after-tax interest amount. That unresolved amount prevents a fully normalized owner-cash-flow figure.
- CFO less capex is $370.187 million higher than policy owner cash flow because CFO adds SBC and other noncash adjustments and incorporates a different working-capital presentation.

### Five-year history

Figures are facts from P3–P5; ratios are derived. Positive working-capital investment means cash absorption and a negative figure means a release.

| FY | Revenue, $m | Operating income, $m | Operating margin | Net income, $m | Net margin | D&A / revenue | Capex / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 484.916 | (127.213) | (26.234%) | (127.896) | (26.375%) | 0.580% | 0.474% | 11.349% | 30.906% |
| 2022 | 666.701 | (172.162) | (25.823%) | (158.550) | (23.781%) | 1.200% | 0.935% | (0.037%) | 8.296% |
| 2023 | 804.029 | (140.161) | (17.432%) | (90.824) | (11.296%) | 1.704% | 1.209% | 3.014% | 5.920% |
| 2024 | 1,300.205 | (560.568) | (43.114%) | (484.276) | (37.246%) | 1.203% | 0.481% | 5.005% | 61.655% |
| 2025 | 2,202.506 | 441.984 | 20.067% | 529.721 | 24.051% | 0.724% | 0.304% | 7.699% | 15.581% |

The 2024 margin deterioration is not representative of underlying cash economics because of the IPO-triggered SBC charge described below. Conversely, 2025 net margin benefited from $86.7 million of other income, principally interest. These are facts; the amount of any normalized adjustment is left for the modeling stage.

### One-offs and normalization inventory

| Period | Item | Amount | Financial-statement location | Treatment needed later |
|---|---|---:|---|---|
| 2021 | SBC arising from tender/secondary transactions | $122.8m | Operating expenses; included in $149.866m total SBC | Fact, P5 F-30–F-31. Nonrecurring transaction-linked portion; do not also add back total SBC. |
| 2021 | Cryptocurrency impairment | $0.879m | G&A | Fact, P5. Candidate normalization item. |
| 2022 | Quantified impairment, restructuring, settlement or disposal | None disclosed | — | Fact from P4 comparative statements and notes. |
| 2023 | Restructuring, primarily severance | $8.098m | Operating expenses | Fact, P4 restructuring disclosure. Candidate normalization item. |
| 2024 | IPO-triggered cumulative SBC catch-up | $534.7m | Operating expenses; included in $801.646m total SBC | Fact, P3/P4 stock-compensation note. Nonrecurring timing item; continuing SBC remains an economic expense. |
| 2024 | Sale of most crypto portfolio | Gain described as immaterial; exact gain not disclosed | Other income/expense | Fact, P4. No exact adjustment is supportable. Cash proceeds were $6.869m. |
| 2025 | Quantified impairment, restructuring, settlement or disposal | None disclosed | — | Fact, P3. |
| TTM through 9/30/26 | Quantified impairment, restructuring, settlement or sale gain/loss | None disclosed | — | Fact, P1/P3. |
| 2026 | UK ICO penalty under appeal | £14.4725m | Regulatory proceeding; P&L recognition and line not separately disclosed | Fact, P1/P7. No normalization amount is supportable from present disclosure. |
| TTM | Legal and enforcement costs | Amount not separately disclosed | Operating expenses | Unknown; matters because current litigation/regulatory activity is unusually high. |

### Current guidance

Reddit’s Q3 shareholder letter guided Q4 2026 revenue to **$1.000–$1.030 billion** and adjusted EBITDA to **$480–$510 million**. These are company estimates, not research assumptions. Reddit did not provide a forward GAAP reconciliation because the relevant adjustments could not be predicted without unreasonable effort. (P2, p. 11.)

## Reportable segment

Reddit has **one reportable segment**. The chief operating decision maker uses consolidated net income as the segment-profit measure; consequently there are no separately disclosed unallocated corporate costs. (P3, Note 17.)

| Filing segment, $m | FY2025 revenue | FY2024 revenue | FY2025 segment profit | FY2024 segment profit |
|---|---:|---:|---:|---:|
| Reddit consolidated reportable segment | 2,202.506 | 1,300.205 | 529.721 | (484.276) |
| Unallocated costs | — | — | 0 | 0 |

Segment profit above is **net income, not operating income**. Consolidated operating income was $441.984 million in 2025 and a $560.568 million loss in 2024.

## Balance sheet, debt and excess assets

At September 30, 2026 Reddit held **$1.358 billion of cash and cash equivalents and $1.676 billion of marketable securities**, totaling $3.033 billion. Approximately 3% of cash, equivalents and marketable securities was held outside the United States. No amount was identified as restricted, legally trapped or unavailable for ordinary corporate use. (P1, balance sheet and liquidity section.)

**Minimum operating balance: $600 million — judgment.** This equals approximately 4.05 months of TTM cash operating costs, calculated as:

\[
600 \div (2{,}180.838-385.772-16.879)\times12
=4.05\text{ months}
\]

This allowance is intentionally above Reddit’s modest physical capex needs because advertising demand is seasonal, the company is exposed to traffic and regulatory shocks, and it has significant cloud commitments.

**Excess assets:**

\[
1{,}357.583+1{,}675.849-600.000
=\mathbf{2{,}433.432}
\]

Thus estimated excess cash and investments are **$2.433 billion — derived from facts plus the stated operating-balance judgment**.

Reddit had **no funded debt**. Its $500 million revolving facility began July 1, 2025 and has a five-year term, implying maturity on July 1, 2030. At September 30, 2026, $5.7 million supported letters of credit and $494.3 million was available. The facility is secured by substantially all assets, including intellectual property, and contains leverage and other covenants. (P1, Note 8.)

Reddit separately committed to purchase **$880 million from AWS through June 2029 and $580 million from Google through August 2029**, or **$1.460 billion combined — derived**. Minimum commitments had been met through the reporting date. These are service-purchase commitments, not balance-sheet debt, but they are economically important fixed infrastructure obligations. (P1, Note 8.)

## Shares

The best-supported diluted count is the company’s **206.3 million fully diluted shares outstanding at September 30, 2026**. It comprises approximately 193.1 million basic shares plus 13.2 million awards. (P2, p. 10.)

Cross-checks:

- September 30, 2026: 146,964,730 Class A plus 46,151,604 Class B = **193,116,334 basic shares**. (P1.)
- October 28, 2026 cover page: 146,942,127 Class A plus 46,151,604 Class B = **193,093,731 basic shares**. (P1.)
- The very small intervening change supports continued use of the September 30 company-reported 206.3 million fully diluted count at the valuation date.
- Outstanding awards included approximately 9.6 million options and 3.6 million RSUs/RSAs at September 30. The filing reported $285.1 million of unrecognized RSU/RSA cost and $62.3 million of unrecognized option cost. (P1, Notes 10–11.)

## Company investigation

### Business model

Reddit operates a single global platform built around topic-specific communities. Users submit posts and comments, vote on content and organize communities; unpaid volunteer moderators enforce community-specific rules. The company reported more than 100,000 active communities and, by Q3 2026, more than 27 billion posts and comments. (P2, pp. 10–15; P3, Business.)

The user service is generally free. Revenue sources are:

1. **Advertising.** Advertisers buy placements priced by cost per click, cost per thousand impressions, cost per video view or fixed fees. Individual campaigns are generally delivered in less than 30 days, and advertisers ordinarily do not make long-term spending commitments. Revenue depends on ad impressions, price, advertiser demand, targeting, measurement and campaign performance. (P3, revenue-recognition note and risk factors.)

2. **Other revenue.** The largest disclosed component is content licensing, earned under fixed-fee or usage-based arrangements and generally recognized ratably as access is provided. Premium subscriptions, virtual goods and other direct-user products remain immaterial. Remaining performance obligations at September 30 were $62.4 million, of which $31.9 million was expected during the remainder of 2026 and $30.5 million in 2027. (P1, Note 3.)

The few operating drivers that matter most to owner cash flow are:

- DAUq and WAUq, particularly logged-in versus logged-out users and U.S. versus international mix;
- impressions, ad load, ad price and measurable advertiser returns;
- search and other referral traffic;
- continued user and moderator contribution;
- hosting and cloud cost per user;
- R&D and sales spending required for product and advertiser adoption;
- working-capital requirements as receivables expand;
- SBC and the resulting diluted share count;
- renewal and pricing of the two concentrated licensing relationships.

Revenue is seasonally strongest in Q4 and generally weakest in Q1. (P1, MD&A.)

### Industry structure and position

Reddit participates in overlapping markets for digital advertising, online communities, search and commercial information, and licensed data for AI/model development. Competition is not confined to like-for-like discussion forums. Reddit identifies Google/YouTube, Meta, Snap, TikTok, Pinterest, X, Discord, Roblox, Twitch and generative-AI or LLM products as competitors for users, advertising budgets or information discovery. (P3, Business and risk factors.)

Entry into a basic social or discussion application requires limited physical capital. Replicating Reddit’s accumulated communities, moderator practices and structured discussion corpus is much harder. Substitution remains high because users and advertisers can use many services simultaneously and AI products can answer questions without sending a visit to Reddit.

There is no authoritative primary-source denominator that produces a comparable “market share” across these businesses. User definitions, ad products and revenue segments differ, and important competitors such as TikTok, X and Discord do not publish comparable SEC segment data. Reporting an inferred share would therefore be false precision.

FY2025 economics illustrate Reddit’s relative scale, not market share:

| Company or segment | Revenue, $m | Advertising revenue, $m | Operating income, $m | Operating margin |
|---|---:|---:|---:|---:|
| Reddit | 2,202.506 | 2,062.480 | 441.984 | 20.067% |
| Pinterest | 4,221.767 | Not separately reported | 319.883 | 7.577% |
| Snap | 5,931.447 | 5,186.077 | (532.167) | (8.972%) |
| Meta Family of Apps | 198,759 | 196,175 | 102,469 | 51.554% |
| Alphabet Google Services | 342,721 | 294,691 | 139,404 | 40.676% |

All figures are facts from P3 and C1–C4; margins are derived. Reddit is smaller than the listed public rivals and cannot match Meta’s or Google’s breadth, data coverage or internal funding. Its position is differentiated by topic communities and conversational context, but its scale does not itself constitute a moat.

### Customers, partners and suppliers

**Advertisers.** The ten largest advertisers supplied 21% of 2025 revenue versus 25% in 2024; no individual customer accounted for more than 10%. Campaigns are short and advertisers have no general long-term commitment, giving customers considerable bargaining and switching power. (P3, concentration and risk disclosures.)

**Licensing customers.** Substantially all current licensing contract value comes from two partners. The agreements are medium-term and their terms are approaching their end. Concentration makes renewal, price and permitted-use terms decisive, while the public visibility of much Reddit content weakens enforcement leverage. (P1, risk factors.)

**Content and moderators.** Users supply the content and volunteer moderators perform meaningful governance work without ordinary employee contracts. The platform’s user agreement grants Reddit broad rights to host, use and distribute submitted content, but contribution can stop and moderators can withdraw effort. The 2023 API protests are evidence of coordinated supplier dissatisfaction; Reddit’s filings acknowledge related disruption and negative publicity but say the episode did not historically have a material financial impact. (P3/P4; O2 is a self-reported practitioner account, not a verified participation count.)

**Infrastructure.** Reddit depends principally on AWS and Google Cloud. The $1.46 billion contracted spend and the technical cost of migration give these suppliers bargaining leverage. An AWS outage in October 2025 affected service availability, illustrating concentration risk. (P1/P3.)

**Distribution.** Search engines and mobile app stores are important channels Reddit does not control. Search visitors are generally logged out and less engaged, while logged-in users are more engaged. Search algorithm changes and AI-generated summaries reduced referral traffic during Q3 2026. (P1, MD&A and risk factors.)

### Unit economics

The best disclosed unit is revenue per daily active unique:

- Q3 revenue of $894.957 million / 130.3 million DAUq = **$6.87 global quarterly ARPU**, matching the company’s reported result after rounding. **Derived.**
- U.S. ARPU was **$13.82**, versus **$2.43 internationally**, a **5.69×** gap. **Facts and derived ratio.**
- DAUq was 50.7 million in the United States, down 2% year over year, and 79.6 million internationally, up 24%.
- Logged-in DAUq rose 7% to 53.5 million; logged-out DAUq rose 17% to 76.8 million.
- Global WAUq was 515.2 million; DAUq/WAUq was therefore **25.29% — derived**.
- Q3 gross margin was **91.5%**.
- Ad price increased 34% and delivered impressions increased 15% year over year in Q3. (P1/P2, operating metrics and MD&A.)

These figures show monetization and gross-profit leverage, but they are not a full customer-level unit economy. Reddit does not disclose advertiser acquisition cost, advertiser cohort retention, incremental ROAS, user cohort retention, moderator cost, or international contribution margin. LTV/CAC and a mature international return on incremental spending therefore cannot be established.

Reported capex is exceptionally low because Reddit purchases infrastructure as cloud services. A return-on-capital calculation based only on property and equipment would overstate the economics by ignoring expensed R&D, marketing, the user/moderator content contribution and the $1.46 billion cloud commitment. A reliable adjusted invested-capital return is not currently available.

### Management and capital allocation

Steve Huffman, co-founder, has served as CEO since July 2015. Jennifer Wong has been COO since 2018 and Andrew Vollero CFO since 2021. Ben Lee is Chief Legal Officer. Chris Slowe moved from CTO to Senior Technical Fellow in April 2026. (P6, pp. 23–25.)

The current team’s record includes scaling revenue from $484.9 million in 2021 to $2.203 billion in 2025 and reaching GAAP operating profitability in 2025. That record must be read alongside $1.398 billion of cumulative 2021–2025 SBC, including transaction- and IPO-related charges. **Facts, with cumulative amount derived.**

Cash allocation:

- The 2024 IPO raised approximately **$600 million of net proceeds**. (P3.)
- No dividend has been declared; retained cash funds operations, product investment and repurchases.
- Reddit authorized a $1 billion repurchase program and spent **$340 million** on 2,193,461 shares through September 2026, leaving $660 million authorized. Average purchase cost was **$155.01 per share — derived**. No comparison with a market quote is made. (P1, Note 10.)
- 2024 acquisitions required $17.137 million of cash and $2.786 million of stock. Memorable AI was one announced acquisition, intended to add advertising creative intelligence. Because Reddit reports one segment, acquired revenue, profit and investment returns are not separately observable. (P3/P4/P9.)
- TTM R&D and sales and marketing totaled $900.9 million and $720.6 million, respectively. Their growth and maintenance portions cannot be separated.
- The company has no funded debt and substantial liquidity, but $1.46 billion of cloud commitments.

Executive incentives use revenue, DAUq and adjusted EBITDA, with revenue the most heavily weighted annual measure, plus long-term equity. **Judgment:** these measures reward user and commercial scale, but adjusted EBITDA excludes SBC and the controller structure reduces the force of outside-shareholder discipline. (P6, pp. 44–47.)

### Governance and ownership

As of the proxy record date:

- Advance Magazine Publishers and affiliates held 65.2% of voting power.
- Advance held 42.2 million Class B shares but only about 16,000 Class A shares.
- Steve Huffman held or had attributable approximately 1.9 million Class A and 3.8 million Class B shares directly/economically; including voting proxies, his reported voting power was 76.1%.
- Tencent affiliates held approximately 2.15 million Class A and 3.76 million Class B shares, representing 6.1% voting power. (P6, pp. 48–54.)

Advance may designate two directors and an observer, has specified committee participation, and has consent rights over major matters including certain CEO, change-of-control and capital actions while ownership thresholds are met. Class B conversions reduced outstanding Class B shares from 50.5 million at the March proxy date to 46.2 million by October, but the latest filing does not provide a fully refreshed beneficial-ownership table. (P1/P6.)

The board had eight directors, seven classified as independent, with an annually elected board and independent audit, compensation, and nominating/governance committees. Advance’s contractual rights and super-voting holdings are nevertheless the operative control mechanism. (P6, pp. 3–4 and 53–54.)

Related-party dealings include office subleases associated with Advance. The Chicago arrangement generated $0.5 million of 2025 expense; the New York lease carried up to $17.2 million of remaining payments through 2028 if specified conditions were met. The amounts are not financially central, but the relationships warrant continued monitoring. (P3, Note 16; P6.)

KPMG issued an unqualified opinion on the 2025 financial statements and internal control over financial reporting. Management concluded controls were effective, and no auditor disagreement was disclosed. (P3, pp. 69–70 and Item 9A.)

### Litigation and regulation

- **Securities litigation:** a June 2025 class action alleged misleading disclosure concerning Google Search and AI Overviews. A first amended complaint was dismissed with leave to amend on August 13, 2026; a second amended complaint was filed October 23, and Reddit’s response was due November 23. Related derivative actions were also pending. Loss or settlement amounts cannot be estimated from the filing. (P1, Note 9.)
- **UK children’s privacy:** the ICO imposed a **£14.4725 million** fine for age-assurance, lawful-basis and data-protection-impact-assessment failures. Reddit appealed. (P7; P1, Note 9.)
- **EU Digital Services Act:** the European Commission designated Reddit a Very Large Online Platform in August 2026. Additional risk-assessment, audit, transparency and mitigation obligations apply after the four-month transition, by January 2027. (P8; P1.)
- **Dutch privacy inquiry:** the Dutch data-protection authority is examining whether Reddit’s licensing practices comply with GDPR. Outcome and possible penalty are unknown. (P1.)
- **Section 230 and content liability:** Reddit depends on intermediary-liability protections, safe harbors and content-moderation discretion. Legislative or judicial narrowing could increase monitoring, litigation and removal costs. (P1/P3, risk factors.)
- **Age and identity rules:** privacy and child-safety laws may require age assurance or login, increasing friction and reducing logged-out reach. Reddit began login-required experiments in selected international markets in Q4 2026 and intends to use the learning before broader deployment, potentially including the U.S. The company explicitly warns that the change may reduce users and advertising reach. (P1, risk factors.)
- **AI and data rules:** copyright, privacy, model-training, content-labeling and AI regulation can affect both licensing revenue and Reddit’s own AI products. The current financial cost is not separately disclosed.

## Outside-view checks

Digiday quoted five media buyers describing Reddit as useful for contextual or upper-funnel campaigns, with some allocating 5%–20% of selected budgets. The same practitioners said conversion performance did not match Meta or TikTok and measurement consistency needed improvement. These are practitioner judgments, not verified performance statistics or forecast inputs. They support investigating advertiser retention, lower-funnel performance and measurement, but do not alter a baseline assumption here. (O1.)

The r/ModCoord post claimed broad moderator participation in the 2023 API protests and described trust and accessibility concerns. The participation counts are self-reported and not independently verified. The relevant primary-source finding is narrower: Reddit acknowledges that moderator dissatisfaction and coordinated withdrawal can disrupt the platform, although it reported no historical material financial effect from the 2023 episode. (O2; P3/P4.)

## Competitive-advantage assessment

### Genuine moats

**1. Community network effects — whole company; structural**

- **Benefit:** recurring user demand and differentiated contextual inventory for advertisers. New posts, comments, votes, community rules and moderation increase usefulness for readers and contributors.
- **Barrier:** Reddit’s existing community graph, volunteer governance practices, accumulated norms and more than twenty years of conversation cannot be reproduced merely by launching a competing interface.
- **End condition:** contributor or moderator density falls below the level needed for self-reinforcing participation, or search/AI substitution and multi-homing reduce direct community use enough to break the loop.
- **Durability judgment:** structural, meaning capable of continuing beyond year ten, but not permanent.
- **Evidence against durability:** low switching costs; DAUq is only 25.3% of WAUq; U.S. DAUq declined 2% in Q3; search algorithm and AI-summary changes already reduced referral traffic; moderator disputes can disrupt supply. These are substitution, supplier-power and technology-change erosion channels. (P1–P4.)

**2. Structured conversation corpus and live-data access — whole company; outcome-dependent**

- **Benefit:** current licensing revenue, differentiated search/context, and inputs for advertising relevance and Reddit’s own machine-learning products.
- **Barrier:** Reddit controls the live platform, API and contract access; its corpus includes time-stamped discussions, votes, moderation and community context accumulated over many years. Reproducing that structure and freshness takes time.
- **End condition:** the two material licenses expire without renewal, unauthorized scraping becomes an effective substitute, legal enforcement fails, fresh contribution declines, or privacy/copyright regulation restricts use.
- **Durability judgment:** outcome-dependent, because the barrier is presently demonstrated but porous.
- **Evidence against durability:** much of the content is publicly visible; enforcement may take years and be unsuccessful; licensing is concentrated in two partners; generative-AI systems can reduce referral traffic while consuming or paraphrasing the corpus. These are customer-power, legal-challenge, substitution and demand-depletion channels. (P1/P3.)

### Items rejected as moats

- A company-sponsored Attest survey found confidence among beauty shoppers, but it does not demonstrate a price premium or protected preference. It is evidence of potential product merit, not a brand moat. (P2, p. 12.)
- Pending utility patents, trademarks and copyrights protect names and particular works but no issued patent portfolio was identified that prevents an equivalent community platform. IP presently supports enforcement rather than a protected-IP moat. (P3, Business.)
- High gross margin, rapid growth, 100,000-plus communities and scale are results. The causal network and data mechanisms are classified above.
- Low capex is partly an accounting consequence of buying cloud services and is not an unmatchable cost advantage.
- Volunteer moderation lowers cash cost but is not exclusive and gives moderators potential collective leverage.
- AI Answers, translation, ad automation and Memorable AI functionality are products or capabilities that large rivals can attempt to imitate.
- Cash and absence of debt are a cushion, not a barrier to competition.
- AWS and Google relationships are support that rivals can obtain and also create supplier dependence.
- Current content licenses are concentrated, medium-term contracts rather than durable lock-in.
- No evidence shows incumbents avoid Reddit’s model because adopting it would cannibalize protected profits; counter-positioning is therefore unproven.
- Reddit does not control its major search and app-store distribution channels.
- The market demonstrably supports many scaled rivals, so efficient scale is absent.
- No disclosed yield, cycle-time or quality metric demonstrates process power that competitors have failed to match.
- IPO funding and public capital-market access are not a structural funding advantage.
- VLOP status and privacy regulation impose obligations; they do not grant a scarce operating license.

## Required closing tables

### Baseline

Amounts are USD millions. Facts are from P1/P3; TTM values are derived as FY2025 + 9M2026 − 9M2025.

| Line | Latest fiscal year: FY2025 | Current year-to-date: 9M2026 | Prior-year year-to-date: 9M2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 2,202.506 fact | 2,363.273 fact | 1,476.899 fact | **3,088.880 derived** |
| Advertising revenue | 2,062.480 fact | 2,233.291 fact | 1,372.757 fact | **2,923.014 derived** |
| Net income | 529.721 fact | 740.093 fact | 278.118 fact | **991.696 derived** |
| D&A | 15.948 fact | 12.728 fact | 11.797 fact | **16.879 derived** |
| Capex | 6.706 fact | 3.453 fact | 3.542 fact | **6.617 derived** |
| Working-capital investment | 169.581 derived from filing cash-flow lines | 105.723 derived | 101.275 derived | **174.029 derived** |
| SBC expense | 343.180 fact | 300.594 fact | 258.002 fact | **385.772 derived** |
| Operating cash flow | 690.875 fact | 937.926 fact | 424.068 fact | **1,204.733 derived** |
| Policy owner cash flow before normalization | — | — | — | **827.929 derived** |
| CFO less capex, for comparison only | — | — | — | **1,198.116 derived** |

### Segments

The filing’s segment-profit measure is consolidated net income.

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Reddit consolidated reportable segment | $2,202.506m | $1,300.205m | $529.721m segment profit; $441.984m consolidated operating income | $(484.276)m segment loss; $(560.568)m consolidated operating loss |
| Unallocated costs | — | — | $0 | $0 |

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Community-content-participation loop | Whole company | Network effects | Retained/recurring user demand and differentiated contextual ad inventory | Existing communities, contributors, votes, moderator practices, accumulated norms and discussion history make participation more useful as activity grows | Contributor/moderator density ceases to reinforce participation, or search/AI substitution and multi-homing break the loop | **Structural**, with supplier-power, substitution and technology-change erosion |
| Structured conversation corpus and live platform access | Whole company | Proprietary data and evidence base | Licensing revenue and better context for search, advertising and ML products | Control of the live platform/API plus years of structured posts, comments, votes and moderation that take time to reproduce | License expiry/nonrenewal, effective scraping, failed enforcement, falling content freshness, or regulatory restriction | **Outcome-dependent** on access control, renewal and continued fresh contribution |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Beauty-shopper confidence survey | Product merit; sponsored, narrow survey with no protected price premium | Advertiser demand and brand-use evidence |
| Low user switching cost | No lock-in; users can multi-home and generally own no costly enterprise workflow | Retention and traffic risk |
| Short advertising campaigns | No contractual lock-in | Customer bargaining power and revenue variability |
| Pending patents, trademarks and copyrights | No identified issued patent barrier to an equivalent platform | Legal protection and enforcement risk |
| Revenue growth, user scale and 100,000-plus communities | Result mistaken for cause | Network mechanism is classified separately |
| 91.5% Q3 gross margin | Result mistaken for cause | Unit economics and operating leverage |
| Very low reported capex | Cloud services substitute for owned infrastructure | Funding and reinvestment analysis |
| Volunteer moderation | Cost benefit without an exclusive barrier; volunteers can withdraw effort | Network-moat erosion and operating risk |
| AI Answers, translation and ad automation | Product merit/capability that rivals can imitate | Adoption, monetization and execution |
| Memorable AI acquisition | Capability claim; no separately disclosed return | Capital-allocation record |
| Large cash balance and no debt | Cushion/diversification | Funding resilience and excess-asset value |
| AWS and Google relationships | Support rivals can obtain; also concentrated suppliers | Cost and supplier risk |
| Two licensing contracts | Time-limited and concentrated rather than captive demand | Renewal and revenue risk |
| First mover/head start | Temporary unless embodied in network/data barriers | Captured only through the two classified moats |
| Counter-positioning | No evidence incumbents cannot copy without self-cannibalization | Nowhere unless contrary evidence emerges |
| Distribution control | Absent; Reddit relies materially on search engines and app stores | Traffic and channel risk |
| Efficient scale | Many much larger rivals coexist | Nowhere |
| Process power | No unmatched cost, yield, quality or cycle-time evidence | Unit-economics investigation |
| Structural funding advantage | IPO proceeds and public capital access are available to peers | Balance-sheet cushion |
| Regulatory standing | DSA/privacy status adds duties, not a scarce license | Compliance cost and operating risk |
| International growth | Market opportunity that attracts rivals | Operating drivers, not terminal return by itself |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How much traffic and monetization depend on Google/search referrals? | Search users are generally logged out; AI summaries and algorithm changes reduced Q3 referral traffic, while U.S. DAUq fell 2% (P1). Exact referral share is not disclosed. | Direct-versus-search traffic mix, referral concentration, cohort retention and revenue by acquisition channel |
| What is the effect of requiring login? | Q4 2026 experiments are under way in selected international markets; Reddit warns they may reduce users and advertising reach (P1). | Controlled-test disclosure covering traffic loss, logged-in conversion, retention, ad yield and contribution profit |
| Do Reddit ads deliver competitive lower-funnel returns and retention? | Price and impressions rose, but practitioner commentary says conversion and measurement trail larger platforms (P1/P2; O1 judgment). | Advertiser cohort retention, repeat spend, ROAS/conversion studies and churn by advertiser size |
| Can international users approach acceptable contribution economics? | International DAUq grew 24%, but U.S. ARPU of $13.82 was 5.69× international ARPU of $2.43 (P2; derived ratio). | Geography-level gross profit, sales/hosting cost, advertiser density and mature-cohort ARPU |
| Will the two data-license partners renew, and on what economics? | Substantially all contract value comes from two partners; terms are approaching expiry and remaining obligations extend mainly through 2027 (P1). | Renewal disclosures, partner concentration, term, minimum commitment and permitted-use scope |
| Is the community/moderator supply base healthy? | Volunteer moderation is essential; 2023 protests showed coordination risk, but Reddit says no historical material financial impact (P3/P4; O2 unverified practitioner account). | Contributor and moderator cohorts, moderation coverage, content-removal latency, community creation/closure and direct-visit retention |
| Are cloud unit costs falling fast enough to support reported operating leverage? | Q3 gross margin was 91.5%, but AWS/Google commitments total $1.46bn and Reddit does not disclose cost per DAU or workload (P1/P2). | Hosting and inference cost per DAU/query, commitment utilization, renewal pricing and AI-compute intensity |
| What cash cost will privacy, age assurance and DSA compliance impose? | ICO fine is under appeal; DSA VLOP duties begin by January 2027; Dutch and other inquiries remain open (P1, P7, P8). | Final orders, appeal outcomes, quantified compliance headcount/infrastructure, user-conversion effects and recognized provisions |
| What is sustainable owner cash flow after excess-cash income and unusual SBC timing? | TTM policy bridge is $827.929m before normalization; other income was $98.388m, and 2021/2024 contained transaction-linked SBC (P1, P3–P5). | Exact interest-income and tax split, normalized SBC grants/dilution, and maintenance-versus-growth spending |
| Do repurchases offset ongoing dilution at an acceptable economic cost? | $340m bought 2.193m shares while approximately 13.2m awards separated basic from fully diluted shares (P1/P2). | Quarterly net share settlement, grant-date fair value, option exercises, taxes withheld and fully diluted share progression |