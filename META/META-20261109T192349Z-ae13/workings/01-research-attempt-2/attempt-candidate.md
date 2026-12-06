# META — research stage

## Research conclusion

META is two economically different businesses:

- Family of Apps (FoA) is a scaled advertising network with a 2025 operating margin of 51.55%.
- Reality Labs (RL) generated only $2.21 billion of 2025 revenue while losing $19.19 billion.

The principal valuation issue is no longer whether FoA currently earns exceptional margins; it does. It is whether that franchise can earn adequate returns on sharply higher AI infrastructure investment while absorbing regulatory, litigation, platform-dependency, and RL costs. At September 30, 2026, META had $454.52 billion of non-cancelable contractual commitments and $355.73 billion of uncommenced leases; those categories may overlap and must not be added together. The same filing disclosed an October $25 billion New Mexico judgment, 15% post-judgment interest, and an unspecified accrual.

I find two current competitive barriers: the live multi-sided FoA network and its proprietary first-party interaction/performance data. Both are outcome-dependent rather than demonstrably structural beyond year 10 because TikTok, YouTube, Apple, Google, privacy regulation, and user multi-homing have already shown concrete erosion channels. Size, margins, AI spending, brand recognition, liquidity, and the installed base are not themselves moats.

No outcomes or probabilities are assigned in this stage.

Figures below are marked:

- **F:** sourced fact.
- **D:** derived from sourced figures.
- **J:** research-stage judgment.

All calculations are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/META/META-20261109T192349Z-ae13/workings/01-research-baseline.ps1), which completed successfully using decimal arithmetic.

## Valuation date and security

**Valuation date:** November 9, 2026, read from the shell at `2026-11-09 13:49:24 -06:00`.

**Security:** Meta Platforms, Inc., a Delaware corporation; Class A Common Stock, $0.000006 par value, listed on The Nasdaq Stock Market LLC under **META**. Class A has one vote per share; Class B has ten. The valuation therefore attaches to the publicly traded Class A security. [S1][S2]

As of October 16, 2026, META reported:

- Class A outstanding: 2,214,472,367 shares **F**
- Class B outstanding: 341,768,886 shares **F**
- Total basic shares: 2,556,241,253 **D**
- Q3 treasury-stock-method dilution: 21 million, from 2,552 million basic to 2,573 million diluted weighted-average shares **F**
- Best valuation-date diluted estimate: **2,577,241,253 shares D**

This estimate is more supportable than simply adding all 134.474 million unvested RSUs because GAAP dilution reflects vesting and the treasury-stock method. META also had $75.59 billion of unrecognized RSU compensation expected over approximately three years and 20 million options with a $2,788 weighted-average exercise price. [S1, cover and pp. 7, 28–30]

A non-voting Class C class becomes effective January 19, 2027, followed by a one-for-one Class C dividend to Class A and B holders on dates not yet fixed. Because neither event had occurred on the valuation date, this report does not double the share count. A later post-dividend valuation must restate both equity value per security and share count consistently. [S1, Note 14; S9, “Recapitalization and Dividend”]

## Baseline financial inputs

### Five-year consolidated history

USD billions except ratios. Capex includes purchases of property and equipment plus finance-lease principal. Working-capital investment is the negative of the aggregate operating cash-flow changes in receivables, prepaid/current assets, other assets, payables, accrued/current liabilities, and other liabilities; a negative figure is a cash release. All dollar lines are **F** and ratios **D**. [S2–S6]

| Fiscal year | Revenue | Net income | Operating margin | Capex / revenue | D&A / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $117.929 | $39.370 | 39.65% | $19.244 / 16.32% | $7.967 / 6.76% | $(0.700) / (0.59)% | $9.164 / 7.77% |
| 2022 | 116.609 | 23.200 | 24.82% | 32.036 / 27.47% | 8.686 / 7.45% | (5.683) / (4.87)% | 11.992 / 10.28% |
| 2023 | 134.902 | 39.098 | 34.66% | 28.103 / 20.83% | 11.178 / 8.29% | (3.836) / (2.84)% | 14.027 / 10.40% |
| 2024 | 164.501 | 62.360 | 42.18% | 39.225 / 23.84% | 15.498 / 9.42% | (1.048) / (0.64)% | 16.690 / 10.15% |
| 2025 | 200.966 | 60.458 | 41.44% | 72.215 / 35.93% | 18.616 / 9.26% | 0.885 / 0.44% | 20.427 / 10.16% |

SBC is already expensed in net income and is not added back to owner cash flow.

### Segment history

USD billions; margins are derived. [S2–S5]

| Year | FoA revenue | FoA operating income / margin | RL revenue | RL operating loss / margin |
|---|---:|---:|---:|---:|
| 2021 | $115.655 | $56.946 / 49.24% | $2.274 | $(10.193) / (448.24)% |
| 2022 | 114.450 | 42.661 / 37.27% | 2.159 | (13.717) / (635.34)% |
| 2023 | 133.006 | 62.871 / 47.27% | 1.896 | (16.120) / (850.21)% |
| 2024 | 162.355 | 87.109 / 53.65% | 2.146 | (17.729) / (826.14)% |
| 2025 | 198.759 | 102.469 / 51.55% | 2.207 | (19.193) / (869.64)% |
| TTM Sep. 2026 | 239.374 | 98.177 / 41.01% | 2.231 | (18.797) / (842.54)% |

The TTM FoA margin rises to 45.98% if only the $11.89 billion 2026 multistate settlement charge is added back before tax. This is a diagnostic, not a full normalization: ordinary legal costs, the New Mexico accrual, severance, and infrastructure start-up costs cannot be isolated from disclosed data.

### Mechanical owner-cash bridge

USD millions, all inputs derived from the TTM table:

```text
Net income attributable to common                         75,249
+ D&A                                                     24,920
- Capex                                                 (107,961)
- Working-capital investment [release of 1,007]            1,007
- Other identified reinvestment                           (6,614)
+ Net borrowing                                           54,816
                                                        --------
Mechanical reported owner cash flow                       41,417
```

Other reinvestment comprises $4.000 billion of TTM acquisition spending and $2.614 billion of non-marketable investment purchases. Net borrowing comprises senior-note proceeds; finance-lease principal is already in capex and is not counted again.

This $41.417 billion is **D and not normalized**. It includes the $11.89 billion legal charge, $1.18 billion severance expense, $8.03 billion CAMT tax benefit, and effects of legal accruals in working capital. If non-marketable investments are later separately valued, their purchases should not also be projected as recurring operating reinvestment.

### One-offs and comparability items

| Period | Amount | Statement line and treatment | TTM presence |
|---|---:|---|---|
| 2021 | No separately quantified material restructuring or impairment located | Limitation: legal and other ordinary items were not separately quantified. | No identified adjustment |
| 2022 | $4.611bn expense | Restructuring across operating-expense lines; included $2.506bn facilities impairment before estimate changes and abandonment reversal. | No |
| 2022 | $0.860bn lower D&A; $0.693bn higher net income | Server/network useful-life extensions. Accounting-estimate benefit, not cash income. | No |
| 2023 | $3.455bn expense | $2.255bn remaining 2022-plan charges plus $1.200bn 2023 severance; facilities impairment was a component, not an additional charge. | No |
| 2024 | $0.389bn expense | Restructuring, including $0.383bn facilities impairment. | No |
| 2024 | $1.550bn benefit | Favorable legal-cost impact from lower accrued losses in G&A. | No |
| 2025 | $15.930bn tax expense | OBBBA discrete tax charge, including a $14.030bn valuation allowance. | Cancels from TTM because it was in both FY2025 and 9M2025 |
| 2025 | $2.920bn lower D&A; $2.590bn higher net income | Servers/network useful lives extended to 5.5 years. Comparability adjustment whose lower depreciation continues prospectively. | Partly, through Q4 2025 |
| 2025 | $1.138bn gain | Unrealized equity-investment gain in interest and other income. | Exact TTM portion unavailable |
| 9M 2026 | $11.890bn expense | Multistate attorneys-general agreement in G&A; $9.890bn was recorded in Q3. | Yes |
| 9M 2026 | $1.180bn expense | Severance for approximately 8,000 employees, in segment employee compensation. | Yes |
| 9M 2026 | $8.030bn tax benefit | CAMT transitional relief. | Yes |
| 9M 2026 | $2.680bn loss | Unrealized marketable-equity loss in interest and other income. | Yes |
| Q3 2026 | Not material | Gain on divestiture of goodwill; no impairment on reclassification. | Yes, but immaterial |
| October 2026 | Amount accrued not disclosed | $25bn New Mexico judgment plus 15% post-judgment interest; META says it accrued an amount but does not disclose it. | Accounting effect cannot be isolated |

Sources: [S1, Notes 4, 6, 8, 10, 12–14 and MD&A pp. 34–51]; [S2, Note 1, pp. 60–79 and cash-flow statement]; [S3–S5, restructuring notes].

### Balance sheet and excess assets

At September 30, 2026: [S1, pp. 6, 15–20]

| Item | Amount | Classification |
|---|---:|---|
| Cash and cash equivalents | $11.222bn **F** | Liquid |
| Marketable securities | 71.227 **F** | Liquid |
| Total liquid assets | 82.449 **D** | Starting pool |
| Minimum operating liquidity | (25.000) **J** | Approximately 1.8 months of Q3 costs excluding the $9.89bn legal charge; below the $40.74bn historical liquid-asset trough at year-end 2022 |
| Excess liquid assets | **57.449 D** | Candidate excess asset |
| Non-marketable equity investments | 32.624 **F** | Separate carrying-value bucket; includes Scale AI, Jio, and strategic data-center ventures |
| Candidate excess assets at carrying value | **90.073 D** | Do not assume realizable at book value |
| Face debt | (84.000) **F** | Count separately |
| Candidate excess less face debt | **6.073 D** | Not a valuation result |
| Restricted cash | 12.826 **F** | Excluded; $10.80bn is infrastructure escrow |
| Debt carrying value | 83.669 **D** | $2.747bn current plus $80.922bn non-current |

The $32.624 billion non-marketable portfolio is not automatically excess: $11.547 billion is equity-method investment, including data-center ventures tied to operating capacity. Later stages should value those holdings separately or treat the operating ventures as reinvestment—but not both.

Debt principal maturities are $2.75 billion in 2027, $1.50 billion in 2028, $1.00 billion in 2029, $5.00 billion in 2030, and $73.75 billion thereafter. Coupon ranges by issuance are 3.50%–6.45%. Future interest obligations disclosed were $4.40 billion current and $84.51 billion long-term. [S1, Note 9 and MD&A p. 50]

Commitments matter even though they are not all balance-sheet debt:

- Uncommenced lease obligations: $355.73 billion, commencing through 2036, with terms up to 30 years.
- Non-cancelable contractual commitments: $454.52 billion, mostly cloud capacity, servers, networks, energy, data centers, and RL hardware; $45.85 billion was due during 2026 and $121.41 billion in 2027.
- Contingent cloud-capacity purchases: up to $14.72 billion.
- These categories may overlap and therefore are not summed. [S1, Note 10]

### Current company guidance

META’s October 21, 2026 guidance is company guidance, not a research forecast: [S7]

- Q4 2026 revenue: $73–76 billion.
- FY2026 expenses: $175–179 billion, including the Q3 $9.9 billion legal charge.
- 2026 operating income excluding that charge: expected above 2025.
- 2026 RL operating loss: $18–19 billion.
- 2026 capex including finance-lease principal: $135–145 billion.
- Q4 tax rate: 15%–17%.
- No full 2027 revenue outlook; management said investment would remain aggressive.
- Management expects RL loss of approximately $15 billion in 2027.

These statements do not establish returns on the infrastructure investment.

## Company investigation

### Business model and owner-cash drivers

FoA comprises Facebook, Instagram, Messenger, WhatsApp, Threads, and related services. Advertising represented $196.175 billion, or 97.6% of 2025 revenue **D**. Marketers pay directly or through agencies/resellers for delivered impressions or actions such as clicks; revenue is recognized as the impression or action occurs. Most marketers use the self-service platform, have no long-term commitment, and spend only a fraction of their budgets with META. [S2, Business pp. 7–8; MD&A pp. 60–73; Note 2]

FoA other revenue was $2.584 billion in 2025 **D**, principally paid WhatsApp messaging, Meta Verified, payment fees, and other subscriptions. RL sells Quest devices, AI glasses, software, and content through third-party retailers, resellers, Meta.com, and Meta stores. [S2]

The few operating drivers of owner cash are:

1. DAP, engagement, and ad load, which determine available impressions.
2. Advertiser demand and measured return, which determine price per ad.
3. Geographic and product mix: growth in lower-monetizing regions and Reels can dilute average price.
4. Data-signal availability and ranking/measurement quality.
5. Infrastructure, cloud, AI-token, employee, safety, legal, and RL costs.
6. Capex and fixed cloud/data-center commitments.
7. Cash taxes and the conversion of legal accruals into payments.

### Industry structure and competition

Users generally pay nothing and can multi-home. Advertisers can move budgets without long contract terms. Competition therefore occurs simultaneously for user time, creators, advertiser outcomes, distribution, data signals, computing inputs, and AI talent.

A December 2025 federal-court opinion found strong substitution among Facebook, Instagram, TikTok, and YouTube. In the FTC expert’s narrower proposed market, META’s estimated 2025 shares were 54% of time, 59% of monthly users, and 62% of daily users; third-party data META used internally produced 42% time and 56% daily-user shares, although the court gave that dataset less weight. TikTok outages and India’s TikTok ban produced substantial shifts of time to Meta apps. The court entered judgment for META, but the FTC appealed on January 20, 2026. [S1, Legal Proceedings; S10, pp. 41–54 and 84–87]

2025 public-company economics illustrate the spread between scaled platforms and smaller social networks:

| Company/business | Revenue | Operating income / margin | Comparability limitation |
|---|---:|---:|---|
| META FoA | $198.759bn | $102.469bn / 51.55% | Closest disclosed META segment |
| Alphabet Google advertising | $294.691bn | Not separately disclosed | Search, YouTube, and network ads |
| Alphabet Google Services | $342.721bn | $139.404bn / 40.68% | Includes subscriptions, devices, and platforms |
| Amazon advertising services | $68.635bn | Not separately disclosed | Benefits from commerce purchase intent |
| Snap | $5.931bn | $(0.532)bn / (8.97)% | Q4 DAU 474m; Q4 ARPU $3.62 |
| Pinterest | $4.222bn | $0.320bn / 7.58% | 619m MAU |

Sources: [S13–S16]. TikTok/ByteDance audited economics and advertising share are not publicly available from a primary filing, so no figure is asserted.

Entry remains possible—TikTok demonstrated it—but replicating a live global social graph, creator inventory, advertiser demand, moderation infrastructure, and historical performance data simultaneously is costly. Substitution risk is nevertheless high because creators repost content, users multi-home, and recommendation feeds depend less on an exclusive friend graph than older social products did.

### Customers, suppliers, and bargaining power

No customer represented 10% of revenue or receivables in 2023–2025. U.S. customer-billing revenue was $74.78 billion, 37.2% of 2025 revenue **D**. China-based resellers are a meaningful but unquantified concentration. [S2, Note 2 and Risk Factors]

Advertisers are fragmented, but their absence of long commitments and ability to reallocate budgets gives them material collective power. META’s counterweight is aggregated access to users and measured conversions.

Important supplier/channel dependencies are:

- Apple and Google control the dominant mobile operating systems and browsers; Apple’s privacy changes already reduced targeting and measurement effectiveness.
- Key infrastructure components are supplied by a small number of manufacturers, often concentrated in Asia.
- Third-party cloud, power, network, construction, and AI hardware suppliers have gained leverage as META’s commitments increased.
- RL depends on component manufacturers, retailers, resellers, and distribution partners.
- META paid Broadcom approximately $2.3 billion during 2025 while Broadcom CEO Hock Tan served on META’s board—a disclosed related-party relationship. [S1][S2][S8]

No quantified supplier-concentration schedule is disclosed, so the economic dependence on any single cloud or accelerator provider cannot be established.

### Unit economics and return on capital

META reports ARPP rather than customer-level economics:

- 2025 DAP: 3.58 billion, up 7%. **F**
- 2025 annual ARPP: $57.03, up 15%. **F**
- 2025 ad impressions: up 12%; price per ad: up 9%. **F**
- September 2026 DAP: 3.64 billion, up 3%. **F**
- Q3 2026 ARPP: $17.72, up 23%. **F**
- Q3 impressions: up 10%; price per ad: up 14%. **F** [S1][S2]

A rough 2025 FoA operating-income-per-year-end-DAP diagnostic is $28.62 **D**, but it is not a cohort profit measure. DAP has an estimated error margin of approximately 3%, and period-end users are not average users.

META does not disclose advertiser acquisition cost, advertiser retention, spend cohorts, advertiser return on ad spend, creator-level economics, hardware unit margins, or segment assets. Consequently:

- CAC/LTV cannot be established.
- Incremental return on AI capex cannot be established.
- FoA and RL ROIC cannot be calculated from reported segment data.
- Maintenance versus growth capex cannot be separated.

That missing information is central because capex rose from 16.3% of revenue in 2021 to 35.9% in 2025 and 44.7% of TTM revenue **D**.

### Management and capital allocation

Mark Zuckerberg is founder, Chair, and CEO; Susan Li is CFO; Chris Cox is CPO; Javier Olivan is COO; and Andrew Bosworth is CTO. Zuckerberg received a $1 salary, no bonus, and no 2025 equity award because the board regarded his ownership as sufficient alignment. Other named executives receive salary, performance bonuses, and four-year RSUs. [S8, pp. 21, 39–52]

Five-year 2021–2025 capital allocation:

| Use/source | Amount | Classification |
|---|---:|---|
| Capex | $190.823bn | **D** |
| Cumulative RL operating losses | 76.952 | **D** |
| Class A repurchases | 148.640 | **D** |
| Dividends | 10.396 | **D** |
| Net senior-debt issuance | 58.714 | **D** |
| SBC expense | 72.300 | **D** |

Diluted weighted-average shares fell from 2.859 billion in 2021 to 2.574 billion in 2025, a 10.0% decline **D**, despite substantial SBC. The margin record shows both successful cost correction and capital-allocation volatility: 2022–2024 restructuring restored FoA margin, while RL losses rose each year and infrastructure commitments accelerated sharply.

During the first nine months of 2026, META made no repurchases, paid $4.06 billion of dividends, issued $24.91 billion of net debt, and incurred $85.824 billion of capex. [S1]

In 2025 META spent $18.33 billion on non-marketable investments—principally Scale AI and data-center ventures—and $4.23 billion on acquisitions. Whether those deployments earn more than their cost of capital remains undisclosed. [S2, Notes 5 and 7]

### Governance, ownership, and reporting

At October 1, 2026, Zuckerberg beneficially owned 341.215 million Class B shares and controlled approximately 60.6% of voting power while holding about 13.4% of economic interests. Vanguard-related entities held 7.4% of Class A and BlackRock-related entities 7.1%. Zuckerberg can elect all directors and determine shareholder votes. [S9, “Security Ownership”]

The 2027 Class C recapitalization permits capital raising, compensation, and acquisitions without equal voting dilution. Eighty percent of Zuckerberg’s initial Class C dividend is subject to sale restrictions that release over 32 qualifying quarters, but the structure still extends founder control. Additional Class C dividends are required after specified stock-price doubling and shareholder-return conditions. [S9]

Related-party items include the $2.3 billion paid to Broadcom, approximately $17.5 million of compensation to an executive’s family member whose unvested RSUs were cancelled on departure, and private-aircraft arrangements for Zuckerberg and Olivan. [S8, “Related Party Transactions”]

Ernst & Young issued unqualified opinions on the 2025 financial statements and internal control. Critical audit matters included uncertain tax positions and consolidation/accounting for variable-interest entities. META reported no unresolved SEC staff comments and no material weakness. [S2, auditor report and Items 1B/9A]

### Litigation and regulation

| Matter | Current primary evidence | Exposure |
|---|---|---|
| Multistate youth/social-media settlement | Up to $18.59bn: approximately $12.70bn payable over ten years plus $75m costs; approximately $5.30bn contingent and unaccrued. Product changes and five years of independent compliance review. | Fixed cash payments, possible additional $5.30bn, compliance cost, and engagement loss if peers do not adopt equivalent protections. |
| New Mexico | October 21, 2026 order imposed $25bn civil penalty and 15% post-judgment interest; injunctive relief reserved. META intends to appeal and says it accrued an undisclosed amount. Earlier $375m and $567m judgments were stayed. | Appeal bond/collateral, interest, cash loss, and product restrictions. Amount embedded in reported accounts cannot be isolated. |
| FTC antitrust | District court entered judgment for META after trial; FTC appealed January 20, 2026. Requested relief included divestiture or reconstruction of Instagram and WhatsApp. | Low-frequency but structurally severe remedy remains legally open. |
| FTC privacy order | FTC seeks restrictions including commercial use of minors’ data, board changes, and limits on new product launches; related litigation is pending/stayed. | Could directly constrain data use and product development. |
| EU DMA/GDPR/DSA | €200m DMA fine over consent-or-pay; META committed to a less-personalized-ad option. Other matters include the €798m Marketplace fine, €1.2bn data-transfer fine, DSA minors proceedings, and WhatsApp AI interoperability. Most are appealed or pending. | Fines plus reduced targeting data, ad effectiveness, and control over product design. |
| Tax | IRS asserted $15.89bn plus interest and penalties for 2017–2019; META petitioned Tax Court. | Amount is not final and offsets are disputed; timing and cash amount remain unknown. |
| AI copyright | Multiple cases challenge acquisition and use of copyrighted training material; statutory damages can be assessed per work. | Licensing cost, damages, injunction, or restrictions on training data. |
| Other youth claims | More than 200,000 mass-arbitration demands and additional individual, school, and government cases remain. | Aggregate exposure is not estimable from disclosed data. |

Sources: [S1, Note 10, Note 12, Part II Item 1 and Risk Factors]; [S11][S12].

### Outside views used only as leads

Two advertiser posts describe unexplained account suspensions, automated support, and difficulty obtaining human review. These anecdotes are unverified and subject to selection bias, but they point to a potentially material service problem among smaller self-service advertisers. META confirms in its 10-K that most marketers use self-service advertising and that it relies on self-service customer-support tools; it does not disclose support resolution times, suspension false-positive rates, or advertiser churn. The operational concern therefore remains unresolved rather than incorporated as a forecast assumption. [O1][O2][S2]

Glassdoor showed a 3.4/5 overall rating from 18,946 reviews, with culture/work-life at 2.7 and senior management at 2.6. Fast Company reported that negative Meta-related AI posts on Blind had more than quadrupled since 2024. Anonymous-review selection bias prevents treating those as established facts about the whole workforce. The primary filing independently confirms an approximately 8,000-person May 2026 reduction and 15% year-over-year headcount decline, but not the claimed morale effect. [O3][O4][S1]

No outside rating, estimate, price target, consensus, or market quote entered any assumption.

## Source register

Unless otherwise stated, all sources were retrieved November 9, 2026 at 13:49 CST.

- **[S1]** SEC, [Meta Platforms, Inc. Form 10-Q for quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm), cover; financial statements pp. 6–10; Notes 4–14 pp. 15–33; MD&A pp. 34–51; Legal Proceedings pp. 53–60.
- **[S2]** SEC, [Meta Platforms, Inc. 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1326801/000162828026003942/meta-20251231.htm), Business pp. 7–8; Risk Factors pp. 14–47; MD&A pp. 60–79; audited statements pp. 88–92; Notes 1–16, especially pp. 94–122.
- **[S3]** SEC, [Meta Platforms, Inc. 2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1326801/000132680125000017/meta-20241231.htm), MD&A pp. 70–78; financial statements pp. 87–91; Note 3 pp. 100–102.
- **[S4]** SEC, [Meta Platforms, Inc. 2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1326801/000132680124000012/meta-20231231.htm), MD&A pp. 72–80; financial statements pp. 87–91; Note 3 pp. 103–105.
- **[S5]** SEC, [Meta Platforms, Inc. 2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1326801/000132680123000013/meta-20221231.htm), MD&A pp. 54–70; financial statements pp. 86–90; restructuring and useful-life disclosures.
- **[S6]** SEC, [Meta Platforms, Inc. 2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1326801/000132680122000018/fb-20211231.htm), MD&A and audited financial statements, including 2021/2020 comparative tables.
- **[S7]** Meta Investor Relations, [“Meta Reports Third Quarter 2026 Results,” October 21, 2026](https://investor.atmeta.com/investor-news/press-release-details/2026/Meta-Reports-Third-Quarter-2026-Results/), “CFO Outlook Commentary” and segment/cash-flow tables.
- **[S8]** SEC, [Meta Platforms, Inc. 2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025532/meta-20260416.htm), pp. 21, 35–52, 63–65 and “Related Party Transactions.”
- **[S9]** SEC, [Meta Platforms, Inc. Information Statement filed November 2, 2026](https://www.sec.gov/Archives/edgar/data/1326801/000162828026068935/meta-20261102.htm), “Recapitalization,” “Founder Alignment Agreement,” “Security Ownership,” and pp. 36–38.
- **[S10]** U.S. District Court for D.C./FTC, [Memorandum Opinion, FTC v. Meta Platforms, Inc., Case 1:20-cv-03590-JEB, Document 705](https://www.ftc.gov/system/files/ftc_gov/pdf/705.pdf), filed December 2, 2025, especially pp. 14–16, 41–54 and 84–87.
- **[S11]** European Commission, [“Commission finds Apple and Meta in breach of the Digital Markets Act,” April 23, 2025](https://digital-strategy.ec.europa.eu/en/news/commission-finds-apple-and-meta-breach-digital-markets-act), “Meta’s consent or pay model.”
- **[S12]** European Commission, [“Meta commits to give EU users choice on personalised ads under Digital Markets Act,” December 8, 2025](https://digital-markets-act.ec.europa.eu/meta-commits-give-eu-users-choice-personalised-ads-under-digital-markets-act-2025-12-08_en?prefLang=hu), paragraphs describing January 2026 options.
- **[S13]** SEC, [Alphabet Inc. 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), MD&A revenue table p. 33 and Note 15 segment table pp. 86–87.
- **[S14]** SEC, [Amazon.com, Inc. 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm), revenue-recognition policy and “Net Sales by Group” table.
- **[S15]** SEC, [Snap Inc. 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1564408/000156440826000013/snap-20251231.htm), MD&A pp. 64–68 and consolidated statement of operations p. 85.
- **[S16]** SEC, [Pinterest, Inc. 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1506293/000150629326000021/pins-20251231.htm), 2025 results pp. 47–56 and geographic revenue table p. 91.
- **[O1]** Reddit/r/FacebookAds, [“Meta has restricted my business from advertising and I can’t get a human review”](https://www.reddit.com/r/FacebookAds/comments/1wshggw/meta_has_restricted_my_business_from_advertising/), original post and responses, retrieved November 9, 2026.
- **[O2]** Reddit/r/metaads, [“Meta/Facebook Ads: 5 months of account suspension, no solution, no explanation”](https://www.reddit.com/r/metaads/comments/1xj9yjv/meta_facebook_ads_5_months_of_account_suspension/), original post, retrieved November 9, 2026.
- **[O3]** Glassdoor, [“Meta Reviews”](https://www.glassdoor.co.uk/Reviews/Meta-Reviews-E40772.htm), aggregate rating and category ratings, retrieved November 9, 2026.
- **[O4]** Fast Company, [“‘Dead and depressing’: Meta staff vent about AI and layoffs on Blind,” April 29, 2026](https://www.fastcompany.com/91533829/dead-and-depressing-meta-staff-vent-about-ai-and-layoffs-on-blind), headline and reported Blind trend, retrieved November 9, 2026.

## Required closing tables

### Baseline

USD millions. Filing figures are **F**; TTM is **D**. [S1][S2]

| Line | Latest fiscal year: FY2025 | Current YTD: 9M2026 | Prior-year YTD: 9M2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $200,966 | $181,712 | $141,073 | **$241,605** |
| Net income | 60,458 | 52,481 | 37,690 | **75,249** |
| D&A | 18,616 | 19,509 | 13,205 | **24,920** |
| Capex: PP&E plus finance-lease principal | 72,215 | 85,824 | 50,078 | **107,961** |
| Working-capital investment | 885 | 657 | 2,549 | **(1,007)** |
| SBC expense | 20,427 | 21,053 | 14,537 | **26,943** |
| FoA revenue | 198,759 | 180,436 | 139,821 | **239,374** |
| FoA operating income | 102,469 | 67,410 | 71,702 | **98,177** |
| RL revenue | 2,207 | 1,276 | 1,252 | **2,231** |
| RL operating income/(loss) | (19,193) | (12,775) | (13,171) | **(18,797)** |
| Net borrowing | 29,906 | 24,910 | — | **54,816** |
| Acquisitions plus non-marketable investments | 22,561 | 3,128 | 19,075 | **6,614** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| FoA user/creator/business network | Network effects | Retained demand, organic user acquisition, abundant ad inventory, and aggregated advertiser reach | Each user’s contacts, creators, businesses, and interactions make the network more useful to other participants; recreating all sides at once imposes coordination and content-acquisition costs. Organic friend invitations and 3.64bn DAP show the network is live now. [S1][S2] | Ends or materially erodes if engagement migrates to recommendation-led substitutes, creators/users multi-home enough to equalize inventory, regulation mandates effective interoperability/data portability, or trust/safety failures reduce participation. FTC trial evidence already shows TikTok/YouTube substitution. [S10] | **Outcome-dependent** |
| Proprietary first-party interaction and advertising-performance data | Proprietary data and evidence base | Better content ranking, targeting, conversion measurement, advertiser results, and therefore ad demand/price | Rivals cannot lawfully copy META’s historical social graph, interaction history, campaign feedback, and live conversion/engagement signals; the data improves models as users and advertisers transact. 2025 price per ad rose 9%, which META attributed mainly to ad-performance improvements. [S2] | Ends or erodes through privacy/DMA/DSA restrictions, Apple/Google signal loss, engagement migration, model commoditization, data-quality failure, or rules prohibiting combination/use of data. | **Outcome-dependent** |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Product quality, recommendation performance, Reels, Meta AI, Quest, and AI glasses | **Product merit** unless protected by a demonstrated barrier | Operating drivers and later outcome probabilities |
| AI models, superintelligence, neural interfaces, and future wearables | **Contingent or unproven**; current monetization and return data are insufficient | Outcome probabilities and reinvestment |
| $135–145bn 2026 capex and very large commitments | **Capability claim/support rivals can obtain**; spending and access to suppliers do not prove differentiated returns | Reinvestment, funding, and execution risk |
| Engineering talent, culture, founder vision, R&D, and custom infrastructure | **Capability claim** without a matched-rival cost, yield, speed, or quality result | Execution probability |
| 3.64bn DAP, installed base, revenue growth, share, retention, and 51.55% FoA margin | **Result mistaken for cause**; the network/data mechanisms are classified separately | Baseline and evidence of moat benefit, not independent moats |
| Brand and recognition | No measured price premium or preference; trust and safety controversy supplies contrary evidence | Demand risk; nowhere as a terminal moat absent measurement |
| User history and account portability friction | **Contingent or unproven switching cost**; products are free, users multi-home, and churn/retention are undisclosed | Outcome probability |
| Scale/cost advantage | No comparable unit-cost disclosure proving rivals cannot match META at their volume | Margin evidence only |
| Efficient scale | TikTok entered and achieved substantial substitution; the market supports several global platforms | Entry/substitution risk |
| Patents, trademarks, trade secrets, and Llama | No single issued right or exclusivity period shown to protect material earnings; some technology is open sourced | Legal protection and outcome probability |
| Facebook/Instagram/WhatsApp regulatory status and payment licences | Primarily compliance burdens; no demonstrated pricing or access privilege | Regulatory risk |
| Self-service ad distribution | Installed base/result; advertiser complaints and low switching costs provide contrary evidence | Operating efficiency and customer-service risk |
| Cash generation and liquidity | **Cushion or diversification**, not a barrier | Funding and survival |
| FoA funding of RL/AI | **Cushion**; Alphabet, Amazon, and other rivals also have large funding capacity | Reinvestment capacity |
| App-store, cloud, component, energy, and distribution partners | **Support rivals can obtain** and currently sources of supplier power | Supplier and funding risk |
| First-mover status and acquired Instagram/WhatsApp position | **Head start**; present protection must come from the network/data barriers | Historical explanation and antitrust risk |
| Broad product portfolio | **Cushion or diversification**; it buys optionality but does not itself prevent competition | Risk and outcome probability |
| Open-source AI counter-positioning | Incumbent inability or unwillingness to copy is not demonstrated; open access also assists rivals | Outcome probability |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What economic amount will META pay or secure for the $25bn New Mexico order? | $25bn judgment, 15% interest, appeal planned, and an unspecified accrual; possible appeal bond. [S1, Note 10 and Legal Proceedings] | Appellate orders, bond disclosure, settlement, and a filing that quantifies the accrual and cash schedule |
| What return will the AI infrastructure program earn? | 2026 capex guidance is $135–145bn; commitments rose to $454.52bn plus $355.73bn of possibly overlapping uncommenced leases. Management asserts incremental ad revenue but gives no amount. [S1][S7] | Incremental revenue/cost disclosure, utilization, asset lives, maintenance/growth capex split, and realized cash returns |
| Can FoA price and impressions continue to outrun slowing user growth? | September DAP +3%, Q3 impressions +10%, price +14%, ARPP +23%; user-time substitution and privacy restrictions are established. [S1][S10][S11] | Geographic engagement/ad-load data, advertiser cohorts, measured ROAS, retention, and price/impression trends |
| How durable is first-party data advantage under regulation and platform control? | Apple changes already impaired measurement; EU requires a less-personalized option; META still attributes price improvement to ad-performance tools. [S2][S11][S12] | Uptake and monetization of restricted-data products, regulator decisions, and disclosed performance gaps |
| Can RL losses narrow without eliminating its option value? | 2025 revenue $2.207bn against $19.193bn loss; 2026 guidance $18–19bn loss and 2027 approximately $15bn. Unit shipments and gross margin are undisclosed. [S1][S2][S7] | Hardware shipments, unit gross margins, installed base, developer economics, and actual 2027 segment results |
| Are advertiser-support problems economically material? | Repeated outside anecdotes allege unexplained suspensions and poor escalation; META confirms reliance on self-service support but reports no service metrics. [O1][O2][S2] | Suspension error rates, resolution time, advertiser churn, support-contact data, and independently verified surveys |
| What share of non-marketable investments is genuinely excess? | $32.624bn carrying value includes Scale AI, Jio, and operating data-center ventures with funding, lease, and residual-value links. [S1][S2] | Investee fair values, liquidity restrictions, operating purpose, guarantees, and realizable sale proceeds |
| What is the fixed versus variable cash schedule inside the infrastructure commitments? | $45.85bn was due in 2026 and $121.41bn in 2027, but overlap with leases and capex is not disclosed. [S1, Note 10] | Contract-level maturity schedule, overlap reconciliation, cancellation rights, and capitalized-versus-expensed split |
| What is the fully diluted count after the Class C dividend and future financing? | Class C becomes effective in January 2027; record/payment dates and future issuances are unknown. [S1][S9] | Board record/payment dates, listing terms, adjusted award count, and subsequent equity issuance |
| What are TikTok/ByteDance economics and ad share? | Court evidence proves meaningful user-time substitution, but no audited public financial filing supplies comparable economics. [S10] | Audited ByteDance/TikTok statements or regulator-verified market data |
| What recurring tax rate follows the 2025 charge and 2026 CAMT benefit? | 2025 included a $15.93bn charge; 9M2026 included an $8.03bn benefit; IRS separately asserts $15.89bn plus interest and penalties. [S1][S2] | Final CAMT rules, normalized cash-tax disclosure, and resolution of Tax Court proceedings |