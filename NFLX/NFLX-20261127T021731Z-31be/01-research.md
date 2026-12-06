# Netflix, Inc. (NFLX) — Research stage

**Valuation date:** November 26, 2026, from the shell in America/Chicago.  
**Security:** Netflix, Inc. common stock, ticker **NFLX**, listed on the Nasdaq Global Select Market. Netflix has one publicly traded common share class, with one vote per share; there is no ADR or ADS conversion. The November 2025 ten-for-one stock split is reflected in all share figures below. [S1, cover; S2, pp. 18, 39–43]

**Reporting and valuation currency:** U.S. dollars. No currency conversion is required.

**Latest financial period available:** Nine months ended September 30, 2026. “TTM” below means fiscal 2025 plus the nine months ended September 2026 less the corresponding 2025 period.

Legend throughout:

- **S** — directly sourced.
- **D** — derived from sourced figures.
- **J** — judgment or normalization assumption.

The calculations are reproducible in [01-research-baseline.ps1](</C:/Users/Dylan/projects/company-reports/NFLX/NFLX-20261127T021731Z-31be/workings/01-research-baseline.ps1>). The script first checks that decimal arithmetic gives `100 / 4 = 25`, uses `[decimal]` inputs, and prints every calculation.

## Financial position and accounting

Netflix’s reported operating margin rose from 20.6% in 2023 to 26.7% in 2024, 29.5% in 2025 and 31.3% for the September 2026 TTM period [D]. The latest quarter alone had a 34.6% margin, but management said part of the upside was expense timing, so that quarter should not be annualized as a steady-state margin [S3, pp. 1–2].

Netflix’s economics are more capital-intensive than conventional capex suggests:

- September 2026 TTM cash content spending was **$20.04 billion**, versus **$17.53 billion** of content amortization, a ratio of 1.14 times [D].
- At September 30, Netflix had **$34.61 billion** of content assets and **$25.22 billion** of content obligations [S1, pp. 6, 12, 19–20].
- Only approximately $5.6 billion of those obligations was already recognized as current and non-current content liabilities. Approximately **$19.6 billion was off balance sheet**, principally for future licensed and produced content [S1, pp. 19–20].
- More than 90% of licensed and produced content assets are expected to be amortized within four years. Amortization is accelerated according to expected viewing, making assumptions about viewing patterns important to both reported profit and asset values [S2, Notes to financial statements, content accounting policy and critical audit matter].
- Production tax incentives reduced reported content amortization by approximately **$1.0 billion in 2025**, following $899 million in 2024 and $835 million in 2023 [S2, content accounting policy]. These are part of ordinary production economics, but their magnitude matters when comparing content costs across jurisdictions.

Traditional capex primarily covers offices, studios and technology infrastructure. Technology and development spending is expensed; Netflix does not separately disclose capitalized software or R&D. Content additions, acquisitions and changes in operating assets therefore provide a more complete reinvestment picture than capex alone.

## One-offs and normalization

Several items make TTM net income and free cash flow materially different from recurring operations:

- Netflix received a **$2.8 billion pre-tax termination fee** after Warner Bros. Discovery selected Paramount Skydance’s proposal in February 2026. It is recorded in interest and other income, not operating income [S1, Note 6 and MD&A].
- Netflix recognized approximately **$85 million of accelerated debt-issuance-cost amortization** associated with the terminated acquisition financing [S1, MD&A]. This was an accounting financing charge rather than recurring operating expense.
- Using the nine-month 2026 effective tax rate of approximately 17% as a judgmental proxy, TTM net income excluding the after-tax termination fee and restoring the after-tax $85 million charge is approximately **$12.51 billion**, versus reported TTM net income of $14.77 billion [D/J]. The actual tax treatment of the individual items is not separately disclosed.
- Netflix recorded a **$619 million Brazilian non-income-tax charge** in cost of revenues in 2025. Management said it did not expect the matter to be material to future periods, but tax interpretation remains uncertain [S2, MD&A and tax contingencies]. Adding the charge back would raise 2025 operating income from $13.33 billion to **$13.95 billion** [D/J].
- Nine-month 2026 cash flow included **$729 million of non-routine payments or deposits** related to Brazilian non-income-tax assessments [S1, MD&A]. Subtracting the $2.8 billion termination receipt and adding back this payment produces cash-normalized TTM free cash flow of approximately **$9.30 billion**, versus reported $11.38 billion [D/J].
- Netflix paid approximately **$586 million** for a business combination in March 2026 [S1, Note 6]. Its contribution is not separately disclosed.
- General and administrative expense growth included $91 million of higher third-party expenses, driven partly by legal and transaction costs, but the acquisition-related portion is not disclosed and therefore is not normalized [S1, MD&A].

These normalizations are analytical judgments rather than alternative GAAP results.

## Debt, liquidity and contractual commitments

At September 30, 2026, Netflix reported:

- Debt carrying value: **$15.132 billion** [S].
- Debt principal: **$15.337 billion** [S].
- Cash: **$8.194 billion** [S].
- Short-term investments: **$29 million** [S].
- Reported-date net debt: **$6.909 billion** [D].
- A $3.0 billion revolving facility due April 2029 and a $3.0 billion commercial-paper program, both undrawn [S1, Note 7].
- A minimum EBITDA-to-interest covenant of three times, with Netflix reporting compliance [S1, Note 7].
- Approximately $2.4 billion of fixed-rate debt was swapped to floating SOFR exposure; a one-percentage-point rise in SOFR would increase annual interest expense by approximately $24 million [S1, Note 7].
- Lease obligations of approximately $2.62 billion, including $505 million due within twelve months [S1, contractual obligations].

September 2026 debt principal schedule:

| Maturity | Principal and coupon |
|---|---:|
| November 2026 | $1.000bn at 4.375% |
| May 2027 | $1.476bn equivalent at 3.625% |
| April 2028 | $1.600bn at 4.875% |
| November 2028 | $1.900bn at 5.875% |
| May 2029 | $1.249bn equivalent at 4.625%; $0.800bn at 6.375% |
| November 2029 | $1.363bn equivalent at 3.875%; $0.900bn at 5.375% |
| June 2030 | $1.249bn equivalent at 3.625%; $1.000bn at 4.875% |
| August 2034 | $1.000bn at 4.900% |
| August 2036 | $1.000bn at 5.250% |
| August 2054 | $0.800bn at 5.400% |
| **Total** | **$15.337bn** |

All figures in that schedule are sourced from the September 2026 debt note and are U.S.-dollar principal or reporting-date equivalents [S1, Note 7].

The $1.0 billion November 2026 notes legally matured on November 15, before this valuation date [S9]. Netflix’s July 2026 prospectus said the proceeds of the new 2036 notes were intended to repay them [S10]. The sources reviewed do not contain a post-maturity balance sheet confirming settlement. Consequently, the $6.909 billion net-debt figure is the latest audited-style reporting-date calculation, not an assertion about November 26 cash.

Content obligations are economically more important than lease obligations: $11.78 billion was due within one year, $9.90 billion in years one through three, $3.03 billion in years three through five and $523 million thereafter [S1, pp. 19–20]. Unknown future titles are excluded; management estimated a further $1–4 billion could be paid over the following three years, mainly beyond the next twelve months [S1]. These commitments should be reflected through forecast content cash spending rather than simply added to debt, which would risk double counting.

## Share count

At September 30, 2026:

- Actual common shares outstanding were **4.106326 billion** [S1, cover].
- Q3 diluted weighted-average shares were **4.195127 billion** [S1, p. 3].
- Nine-month diluted weighted-average shares were 4.251298 billion [S1, p. 3].
- Netflix repurchased 130.350 million shares for approximately $10.7 billion during the first nine months of 2026 and had $22.3 billion of authorization remaining [S1, equity note and liquidity discussion].

For an enterprise-value-to-equity bridge, 4.106 billion is the latest reported actual denominator. For per-share earnings, 4.195 billion is the latest quarterly diluted denominator. Continued repurchases and employee equity issuance mean neither establishes the exact November 26 diluted count; later valuation stages should reconcile the next filing or sensitivity-test both.

## How the business earns money

Netflix has one reportable operating segment. Its chief operating decision makers—the co-CEOs—evaluate consolidated operating margin and net income rather than separate regional, advertising, gaming or content-unit profit [S1, Note 12].

The core product is a monthly membership providing access to television series, films, live programming and games. Revenue is driven by:

1. Average paid memberships.
2. Average revenue per membership, affected by plan pricing, country and plan mix, foreign exchange and extra-member purchases.
3. Advertising impressions, viewer engagement, ad load, fill rate and price.
4. Other activities such as consumer products and live experiences, which remained immaterial in 2023–2025 [S2, Business and revenue-recognition sections].

Current U.S. monthly list prices are $8.99 for Standard with ads, $19.99 for Standard and $26.99 for Premium. Extra-member slots cost $7.99 with ads or $9.99 without ads. Plans can be changed or cancelled monthly, indicating low contractual switching costs [S6].

Netflix stopped routinely reporting membership counts during 2025. The 2026 proxy says it ended 2025 with more than **325 million paid memberships**, up from 301.626 million at the end of 2024 [S4, shareholder letter; S5, operating metrics]. Management describes the audience as approaching one billion people, but that audience estimate is not the same as paid households [S3, pp. 2–3].

Advertising revenue exceeded **$1.5 billion in 2025**, or more than approximately 3.3% of total revenue [S/D]. Management’s current 2026 forecast is approximately **$2.7 billion**, below its previous $3.0 billion expectation due to slower advertising-product rollout, while subscription revenue performed better than expected [S3, pp. 1–2]. Using management’s $51.1 billion full-year revenue forecast, advertising would be about 5.3% of revenue [D]. Netflix does not separately disclose advertising costs, contribution margin, advertisers, ad-supported memberships or average revenue by tier, preventing independent assessment of ad economics.

### Last available membership unit economics

Netflix’s final complete membership dataset was fiscal 2024:

| 2024 unit measure | Result |
|---|---:|
| Average paid memberships | 277.730m [S] |
| Year-end paid memberships | 301.626m [S] |
| Year-end membership growth | 15.9% [D] |
| Revenue per average paid membership per month | $11.70 [D] |
| Cost of revenue per average paid membership per month | $6.31 [D] |
| Gross profit per average paid membership per month | $5.39 [D] |
| Cash content spending per average paid membership per month | $5.10 [D] |

Extra-member subscriptions were excluded from the reported paid-membership count, so these are revenue and cost ratios, not literal prices or household contribution margins [S5, operating metrics definitions]. They also allocate all cost of revenue equally despite substantial geographic, plan and advertising differences.

## Geography and growth mix

TTM revenue by customer billing location was:

| Geography | TTM revenue | Share of TTM revenue |
|---|---:|---:|
| UCAN | $21.644bn [D] | 43.5% [D] |
| EMEA | $16.011bn [D] | 32.2% [D] |
| LATAM | $6.102bn [D] | 12.3% [D] |
| APAC | $5.977bn [D] | 12.0% [D] |

For the first nine months of 2026, reported regional revenue grew 12% in UCAN, 14% in EMEA, 19% in LATAM and 16% in APAC. Foreign-exchange-neutral growth was 12%, 10%, 15% and 17%, respectively [S1, Note 12 and MD&A]. Netflix does not disclose geographic operating income, content spending or customer-acquisition cost, so faster regional revenue growth cannot automatically be treated as equally profitable growth.

Non-English-language content now accounts for more than one-third of viewing, versus under 10% a decade earlier [S3, pp. 2–3]. This supports the strategic value of local commissioning and worldwide distribution, but it does not establish that every local production travels profitably.

## Industry and competitive position

Netflix competes for consumer time and content—not only against subscription streaming services, but also linear television, YouTube and other user-generated platforms, social media, games and piracy [S2, Business and Risk Factors].

Nielsen provides a useful but limited size proxy for the U.S. television-screen market:

- Streaming accounted for **49.6% of U.S. television viewing in August 2026**, up from 46.4% in August 2025, a 3.2-percentage-point increase [S7; S8; D].
- On Nielsen’s U.S. television distributor measure, YouTube represented 15.8% of viewing, Disney 9.3% and Netflix 7.7% in August 2026 [S7].
- Netflix’s comparable share was 8.7% in August 2025, a one-percentage-point decline [S8; D].

This measure excludes phones, computers and most global consumption and can be affected by sports schedules, individual releases and seasonality. It nevertheless shows that streaming’s aggregate share can expand while Netflix’s share of U.S. television time declines. That is a material counterpoint to management’s report of improved year-over-year churn and better-than-forecast price response [S3].

No issuer or regulator primary source reviewed supplies a reliable worldwide streaming-industry revenue total. Viewing share, membership count, price and cash content spending are therefore more defensible measures of market position than third-party market-size estimates.

## Customers, suppliers and operating dependencies

Netflix’s customers are dispersed households and, increasingly, advertisers. No material customer concentration is disclosed. The relevant demand risk is aggregate churn, engagement and willingness to accept price increases rather than the loss of one large buyer.

Important suppliers and counterparties include:

- Studios and other rights holders, which can withhold content, raise prices or build competing services.
- Actors, writers, directors and other creative talent.
- Device makers, app stores, pay-TV and telecom operators, which affect placement, billing and access. Agreements generally last one to three years.
- Amazon Web Services, which supplies the vast majority of Netflix’s computing capacity and cannot be replaced quickly.
- Internet service providers.
- Payment processors, advertising-technology providers and measurement vendors [S2, Business and Risk Factors].

Netflix operates its proprietary Open Connect content-delivery network, reducing dependence on third-party delivery for video traffic, but it remains dependent on local ISPs accepting or interconnecting with that infrastructure [S2].

Content costs are substantially committed before viewing is known, while subscriptions can be cancelled monthly. That mismatch gives viewers flexibility and leaves Netflix bearing content-demand risk.

## Management, incentives and capital allocation

Ted Sarandos and Greg Peters serve as co-CEOs. Sarandos’s experience is concentrated in content and production; Peters’s is concentrated in product, technology and operations. Spencer Neumann is CFO [S4, director and executive biographies].

After Reed Hastings left the board, independent director Jay Hoag became board chair in June 2026 [S11]. Directors are elected annually by majority vote, and the capital structure is one share, one vote [S4].

Executive annual incentives are weighted 65% to foreign-exchange-neutral operating margin and 35% to foreign-exchange-neutral revenue. Long-term awards are split between restricted stock and performance stock units, with PSUs tied to three-year relative total shareholder return against the S&P 500 and target performance at the 55th percentile [S4, Compensation Discussion and Analysis]. The design supports both growth and profitability but can still encourage repurchases that improve per-share outcomes.

Management’s stated capital allocation order is to reinvest in the business and return excess cash through repurchases [S3]. No dividend is paid [S2]. The scale and pace of 2026 buybacks make price discipline an important valuation issue.

## Regulation, litigation and labor

Netflix is subject to local content quotas, production-investment requirements, levies, privacy regulation, consumer-protection rules, tax rules and net-neutrality regimes. The EU Audiovisual Media Services framework can require at least 30% European works in applicable catalogs and appropriate prominence [S2, Risk Factors].

Advertising adds privacy, audience-measurement, brand-safety and ad-technology risks that are less important to the subscription-only business [S2].

As of September 30, 2026, Netflix said it was involved in ordinary-course litigation but did not consider any individual or aggregate matter material [S1, Item 1]. That conclusion does not eliminate content, privacy or employment claims that are individually small.

On November 20, 2026, SAG-AFTRA’s national board approved tentative Netflix-specific agreements for member ratification, with voting scheduled to end December 15. The union estimated the agreement would provide approximately $33 million of additional residuals for Netflix-produced theatrical films, among other changes [S12]. Because ratification remained pending on the valuation date, the agreement reduces but does not eliminate near-term labor uncertainty. Its broader production-cost effect has not been quantified by Netflix.

## Moat assessment

Netflix’s strongest present barrier is its scale across subscribers, content commissioning, technology and worldwide distribution. Scale can spread fixed content, product and delivery costs over a large revenue base and gives a title more opportunities to find an audience. It is not invulnerable: content suppliers can capture part of the benefit, YouTube has greater U.S. television viewing share, and consumers can subscribe to several services or leave monthly.

Customer captivity is weaker than the brand’s prominence might suggest. Profiles, recommendations, accumulated preferences and viewing habit can reduce churn, but there is no contractual lock-in, and current plans explicitly permit monthly cancellation.

Exclusive rights are legally enforceable barriers, but individual titles are time-boxed. The short amortization life of content and continuing high content additions demonstrate that the library must be continually replenished.

Netflix’s advertising platform, games and live programming are not yet counted as moats. Advertising missed its rollout target and lacks disclosed unit economics; games and live programming have not demonstrated a separate recurring return. A cash balance, high spending and large membership base are likewise not moats by themselves.

## Primary-source register

All sources were read directly and retrieved on **November 26, 2026**.

- **S1 — U.S. SEC, Netflix, Inc., Form 10-Q for the quarter ended September 30, 2026, accession 0001065280-26-000291.** Cover; Consolidated Statements pp. 3–6; Notes 5–12 pp. 12–25; MD&A pp. 28–38; Legal Proceedings and Risk Factors pp. 39–40. [Filing](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000291/nflx-20260930.htm)
- **S2 — U.S. SEC, Netflix, Inc., 2025 Form 10-K, accession 0001065280-26-000034.** Business pp. 1–3; Risk Factors pp. 4–15; stock-split discussion p. 18; MD&A pp. 20–28; financial statements pp. 39–43; accounting policies and notes pp. 44–69. [Filing](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000034/nflx-20251231.htm)
- **S3 — U.S. SEC, Netflix, Inc., “Q3 2026 Shareholder Letter,” Exhibit 99.1 to Form 8-K, accession 0001065280-26-000290.** Operating discussion pp. 1–7 and financial schedules. [Exhibit](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000290/ex991_q326.htm)
- **S4 — U.S. SEC, Netflix, Inc., 2026 Definitive Proxy Statement, accession 0001193125-26-159286.** Shareholder letter; governance and biographies; Compensation Discussion and Analysis. [Proxy](https://www.sec.gov/Archives/edgar/data/1065280/000119312526159286/d20613ddef14a.htm)
- **S5 — U.S. SEC, Netflix, Inc., 2024 Form 10-K, accession 0001065280-25-000044.** MD&A membership and regional operating metrics; financial statements and cash flows. [Filing](https://www.sec.gov/Archives/edgar/data/1065280/000106528025000044/nflx-20241231.htm)
- **S6 — Netflix Help Center, “Plans and Pricing.”** Current U.S. plan prices, extra-member prices and cancellation terms. [Page](https://help.netflix.com/en/node/24926/)
- **S7 — Nielsen, “TV Viewing Cools Off in Nielsen’s August Gauge Report as Sports Take a Breather and School Resumes,” 2026.** August 2026 Gauge and distributor-share figures. [Release](https://www.nielsen.com/news-center/2026/tv-viewing-cools-off-in-nielsens-august-gauge-reports-as-sports-take-a-breather-and-school-resumes/)
- **S8 — Nielsen, “Football and Back-to-School Dynamics Spark First Gains Since April for Traditional TV,” 2025.** August 2025 Gauge and distributor-share figures. [Release](https://www.nielsen.com/news-center/2025/football-and-back-to-school-dynamics-spark-first-gains-since-april-for-traditional-tv/)
- **S9 — U.S. SEC, Netflix, Inc., 2016 Form 8-K.** Description of 4.375% senior notes and November 15, 2026 maturity. [Filing](https://www.sec.gov/Archives/edgar/data/1065280/000119312516749686/d277764d8k.htm)
- **S10 — U.S. SEC, Netflix, Inc., 2026 Form 424B5.** 5.25% notes due 2036 and intended use of proceeds to repay the November 2026 notes. [Prospectus](https://www.sec.gov/Archives/edgar/data/1065280/000119312526310568/d171956d424b5.htm)
- **S11 — U.S. SEC, Netflix, Inc., Form 8-K filed June 5, 2026.** Item 8.01, Jay Hoag’s appointment as independent board chair. [Filing](https://www.sec.gov/Archives/edgar/data/1065280/000106528026000189/nflx-20260604.htm)
- **S12 — SAG-AFTRA, “2026 Netflix Agreements,” November 20, 2026.** Board approval, proposed terms and ratification timetable. [Union release](https://www.sagaftra.org/contracts-industry-resources/2026-netflix-agreements)

## Baseline

Amounts are **USD millions**, except percentages. Negative working-capital investment means a source of cash. TTM figures are derived as FY2025 plus 9M 2026 less 9M 2025.

| Line | Trailing twelve months | Latest fiscal year: 2025 | Prior fiscal year: 2024 | Two fiscal years ago: 2023 |
|---|---:|---:|---:|---:|
| Revenue | 49,734.633 **D** | 45,183.036 **S** | 39,000.966 **S** | 33,723.297 **S** |
| Operating income | 15,564.870 **D** | 13,326.603 **S** | 10,417.614 **S** | 6,954.003 **S** |
| Operating margin | 31.30% **D** | 29.50% **D** | 26.71% **D** | 20.62% **D** |
| Net income, GAAP | 14,766.653 **D** | 10,981.201 **S** | 8,711.631 **S** | 5,407.990 **S** |
| Illustrative normalized net income | 12,513.203 **D/J** | Not calculated | Not calculated | Not calculated |
| Content amortization | 17,528.899 **D** | 16,422.166 **S** | 15,301.517 **S** | 14,197.437 **S** |
| Other depreciation and amortization | 392.188 **D** | 333.389 **S** | 328.914 **S** | 356.947 **S** |
| Total D&A including content | 17,921.087 **D** | 16,755.555 **D** | 15,630.431 **D** | 14,554.384 **D** |
| Capital expenditure | 932.875 **D** | 688.220 **S** | 439.538 **S** | 348.552 **S** |
| Current operating working-capital investment | 714.031 **D** | (337.435) **D** | (413.276) **D** | (194.772) **D** |
| Broad non-content operating-asset investment, including non-current balances | 1,656.585 **D** | 456.220 **D** | 33.075 **D** | 116.148 **D** |
| Stock-based compensation | 540.064 **D** | 368.449 **S** | 272.588 **S** | 339.368 **S** |
| Content additions | 19,991.442 **D** | 17,096.617 **S** | 16,223.617 **S** | 12,554.703 **S** |
| Cash content spending | 20,044.307 **D** | 17,707.455 **D** | 17,002.752 **D** | 13,140.305 **D** |
| Cash acquisitions | 602.938 **D** | 17.194 **S** | — **S** | — **S** |
| Cash from operations | 12,307.938 **D** | 10,149.273 **S** | 7,361.364 **S** | 7,274.301 **S** |
| Free cash flow: CFO less capex | 11,375.063 **D** | 9,461.053 **D** | 6,921.826 **D** | 6,925.749 **D** |
| Illustrative cash-normalized free cash flow | 9,304.063 **D/J** | Not calculated | Not calculated | Not calculated |

## Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Netflix streaming entertainment—single reportable segment | Monthly access to film, series, live programming and games; principally membership fees, with growing advertising revenue. Price, memberships, country/plan mix, extra members and advertising activity drive revenue. | $45,183.036m **S** | $39,000.966m **S** | $13,326.603m **S** |
| Unallocated costs | None separately reported. Corporate, content, marketing, technology and administrative costs are included in the consolidated segment result. | Not applicable **S** | Not applicable **S** | Not applicable **S** |

## Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Global content and delivery scale | Whole company | Cost and scale | Spreads content, product, marketing and delivery costs across a very large worldwide revenue base; increases the possible audience for each title. | More than 325m paid memberships, worldwide commissioning and distribution, proprietary Open Connect delivery and established product infrastructure. | Rivals reach comparable economics; content suppliers capture the scale benefit; engagement falls enough that fixed content spending no longer earns attractive returns. YouTube’s higher U.S. viewing share and low consumer switching costs are counterevidence. | **Structural**, but not invulnerable |
| Profiles, personalization and viewing habit | Whole company | Customer captivity | Supports discovery, repeat use, retention and acceptance of a broad catalog. | Accumulated household profiles, preferences, viewing data and an established entertainment habit. | Recommendation quality becomes commoditized, profiles lose relevance, or churn and viewing deteriorate after price increases. Monthly cancellation and multi-homing materially weaken captivity. | **Outcome-dependent** |
| Owned and exclusive content rights | Whole company | Legal and regulatory position | Temporarily prevents direct rivals from offering the same titles and can attract or retain viewers. | Copyright ownership and enforceable licensing/exclusivity contracts. | Licenses expire, franchise relevance decays, piracy undermines exclusivity or replacement content fails. More than 90% of content assets being amortized within four years demonstrates limited duration. | **Time-boxed** |
| Global commissioning, localization and content-travel know-how | Whole company | Scarce resources and know-how | Allows locally produced titles to serve domestic audiences and occasionally travel worldwide, improving the addressable audience per production. | Experienced local teams, creative relationships, localization systems and accumulated viewing feedback across many markets. | Talent and methods diffuse to competitors, local regulation fragments distribution, or international productions fail to travel economically. | **Outcome-dependent** |
| Device, telecom, billing and delivery integrations | Whole company | Strategic position | Reduces sign-up and viewing friction and improves availability and playback quality. | Numerous operating integrations, device presence, bundles and Open Connect relationships that would take time to reproduce in aggregate. | Gatekeepers reduce prominence, demand more economics, agreements lapse or competing applications receive preferential access. Individual agreements generally last only one to three years. | **Outcome-dependent** |

## Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| How much current growth comes from memberships, price, advertising and mix? | Netflix no longer publishes regular membership counts or regional ARM. Management says subscriptions, memberships, pricing and ads all contributed, but gives no reconciliation. | Regular disclosure of ending and average memberships, ARM, price/mix effects and advertising revenue by region or tier. |
| Does advertising generate incremental contribution profit rather than merely lower-priced acquisition? | Advertising exceeded $1.5bn in 2025 and management expects about $2.7bn in 2026, below its former $3bn goal because of slower product rollout. No ad-tier membership, cost or margin data is disclosed. | Ad-supported memberships, impressions, CPM/fill, churn, incremental content/technology costs and advertising contribution margin. |
| Is engagement keeping pace with revenue and price increases? | Management reports improved churn, but Nielsen’s U.S. television measure fell from 8.7% to 7.7% for Netflix while total streaming gained share. The measures cover different scopes. | Consistent global hours viewed per membership, retention by cohort and tier, and independent cross-device measurement. |
| Can content cash spending produce durable growth without continuing to outpace amortization? | TTM cash content spending was $20.04bn versus $17.53bn amortization; content assets were $34.61bn and obligations $25.22bn. | Cohort-level content returns, viewing longevity, retention attribution and cash spending/amortization guidance by owned versus licensed content. |
| How durable is the current operating margin? | TTM margin reached 31.3%, but Q3 benefited from expense timing, and production incentives reduced content amortization. Advertising, live events and labor terms may alter the cost mix. | Several quarters of cost detail, cash content intensity, ad contribution margin, production-incentive disclosure and normalized transaction/tax costs. |
| What is the true price elasticity by country and plan? | Management says price response and churn were better than forecast; plans remain cancel-anytime, and no churn or downgrade data is published. | Churn, downgrade, reactivation and net-add data by price action, country and ad/non-ad tier. |
| What ongoing costs arise from Brazil tax disputes and new labor agreements? | 2025 included a $619m Brazil charge; 2026 cash flow included $729m of related payments/deposits. The Netflix SAG-AFTRA agreement was still awaiting ratification. | Final tax determinations and recoverability of deposits; ratified agreements and Netflix disclosure of prospective residual and production-cost effects. |
| What are net debt and diluted shares on the valuation date? | Latest reported net debt is $6.909bn at September 30, before a $1bn November maturity; actual shares were 4.106bn and Q3 diluted shares 4.195bn, with continuing repurchases. | A post-maturity liquidity statement and the next filing’s balance sheet, actual shares outstanding, option dilution and repurchase activity. |