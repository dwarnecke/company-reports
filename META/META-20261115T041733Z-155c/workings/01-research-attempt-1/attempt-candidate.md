# META — Stage 1 Research

## Research conclusion

Meta Platforms is economically two very different businesses:

- Family of Apps (“FoA”) generated 98.9% of 2025 revenue and $102.5 billion of segment operating income.
- Reality Labs (“RL”) generated $2.2 billion of revenue and lost $19.2 billion. Its cumulative operating loss was $77.0 billion in 2021–2025 and $89.7 billion through September 2026.

The current analytical break is no longer revenue growth; it is whether rapidly rising infrastructure investment earns enough incremental cash return. TTM revenue was $241.6 billion and net income $75.2 billion, but $104.4 billion of cash capex plus $5.3 billion of other identified reinvestment reduced reported owner cash before financing to negative $5.8 billion. Net borrowing supplied $51.3 billion.

Two current competitive advantages meet the stated moat test, both in FoA: its active two-sided network and the first-party behavioral/ad-response data produced by that network. Neither establishes monopoly: the federal district court found TikTok and YouTube to be substitutes, and platform, privacy, and youth regulation directly attack Meta’s data advantage.

A second break is capital structure. After September 30, Meta issued an additional $15 billion and €9 billion of senior notes, issued mandatory-convertible preferred securities carrying a $14.375 billion liquidation preference, and committed to issue up to 46 million common shares under forward agreements. The best-supported pre-Class-C-dividend diluted-and-committed count is therefore 2.642 billion shares, not simply the latest quarterly diluted average of 2.573 billion.

All monetary amounts below are USD millions unless otherwise stated. **F** means sourced fact, **D** derived amount, and **J** judgment. All linked sources were retrieved between 2026-11-14 22:17 and 22:40 CST. The decimal calculations, including a known-answer test, are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/META/META-20261115T041733Z-155c/workings/01-research-baseline.ps1).

## Valuation date and security

- **Valuation date — 2026-11-14 (F):** PowerShell `Get-Date` returned `2026-11-14T22:40:12-06:00`, America/Chicago.
- **Security (F):** Meta Platforms, Inc. Class A common stock, par value $0.000006, listed on the Nasdaq Global Select Market under **META**. Class A has one vote per share; Class B has ten and is not listed. The Q3 cover reported 2,214,472,367 Class A and 341,768,886 Class B shares outstanding on October 16, 2026. [Meta, Q3 2026 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).
- **Pending recapitalization (F):** Non-voting Class C becomes authorized January 19, 2027. Meta declared one C share for every outstanding A or B share, with record and payment dates still to be set. At this valuation date no C shares existed, so all share counts and future per-share valuation should be expressed as pre-dividend META-equivalent units. After distribution, a current META holder will own one A and one C; simply halving the value of the A without including the attached C would be wrong. [Meta, 2026 Information Statement, pp. 1–9 and 63–67](https://www.sec.gov/Archives/edgar/data/1326801/000162828026068935/meta-20261102.htm).

## Baseline financial inputs

### Trailing twelve months

TTM is mechanically FY2025 + 9M2026 − 9M2025. The annual inputs come from the audited statements, pages 89 and 92, and interim inputs from pages 7 and 10. [Meta, 2025 Form 10-K, pp. 89 and 92](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm); [Meta, Q3 2026 Form 10-Q, pp. 7 and 10](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

Working-capital investment is the inverse of the cash effects from accounts receivable, prepaids, accounts payable, partner payables where separately reported, and accrued current liabilities. Negative investment means a cash release. It excludes marketable-security transactions, acquisitions, and non-marketable investments.

The resulting TTM figures are:

- Revenue: **$241,605 (D)**
- Operating income: **$79,380 (D)**; 32.86% margin
- Net income attributable to Meta common shareholders: **$75,249 (D)**; 31.15% margin
- D&A: **$24,920 (D)**; 10.31% of revenue
- Cash purchases of property and equipment: **$104,438 (D)**; 43.23%
- Working-capital investment: **negative $3,773 (D)**, a cash release equal to 1.56% of revenue
- SBC expense: **$26,943 (D)**; 11.15% of revenue. SBC remains an expense and is not added back.

### Owner-cash bridge

Following the specified policy:

| Owner-cash line | Amount | Classification |
|---|---:|---|
| Reported TTM net income | 75,249 | D |
| Plus D&A | 24,920 | D |
| Less cash capex | (104,438) | D |
| Less working-capital investment; negative means release | +3,773 | D |
| Owner cash before other reinvestment and financing | **(496)** | D |
| Non-marketable investments | (2,614) | D |
| Assets held for sale, principally data-center-related | (2,247) | D |
| Acquisitions | (4,000) | D |
| Less: data-center venture distributions | +3,591 | D |
| Owner cash before financing | **(5,766)** | D |
| Net borrowing | +51,293 | D |
| Owner cash after net borrowing | **45,527** | D |

Other reinvestment is FY2025 + 9M2026 − 9M2025 for each cash-flow line. Net borrowing is:

`(29,906 debt proceeds − 2,524 finance-lease principal) + (24,910 − 2,769) − (0 − 1,770) = 51,293.`

[Meta, 2025 Form 10-K, p. 92](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm); [Meta, Q3 2026 Form 10-Q, pp. 10–11](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

Two cautions matter:

1. **The owner-cash figure is reported, not normalized.** TTM earnings contain legal, severance, tax-benefit, and other items discussed below.
2. **Non-marketable investments are treated as reinvestment, not excess assets.** If a later valuation separately values any such holding, it must remove the same asset from reinvestment to prevent double counting.

### Five-year operating history

The five-year period includes the 2022 advertising slowdown and the subsequent margin recovery. Sources are the audited income and cash-flow statements in the 2023 and 2025 annual reports. [Meta, 2023 Form 10-K, pp. 90 and 93](https://www.sec.gov/Archives/edgar/data/1326801/000132680124000012/meta-20231231.htm); [Meta, 2025 Form 10-K, pp. 89 and 92](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm).

| Year | Revenue (F) | Operating margin (D) | Net margin (D) | D&A/revenue (D) | Capex/revenue (D) | WC investment (D) | WC/revenue (D) | SBC/revenue (D) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 117,929 | 39.65% | 33.38% | 6.76% | 15.74% | (108) | (0.09%) | 7.77% |
| 2022 | 116,609 | 24.82% | 19.90% | 7.45% | 26.74% | (4,903) | (4.20%) | 10.28% |
| 2023 | 134,902 | 34.66% | 28.98% | 8.29% | 20.05% | (3,292) | (2.44%) | 10.40% |
| 2024 | 164,501 | 42.18% | 37.91% | 9.42% | 22.65% | 1,487 | 0.90% | 10.15% |
| 2025 | 200,966 | 41.44% | 30.08% | 9.26% | 34.68% | 841 | 0.42% | 10.16% |
| TTM Sep. 2026 | 241,605 | 32.86% | 31.15% | 10.31% | 43.23% | (3,773) | (1.56%) | 11.15% |

The cash-release character of 2022–2023 and TTM 2026 working capital should not automatically be projected. The TTM release includes growth in accrued current liabilities during a period when legal accruals rose sharply.

### Accounting estimate affecting comparability

Effective January 1, 2025, Meta lengthened the useful lives of most servers and network assets to five-and-a-half years. The estimate change reduced 2025 depreciation by $2.92 billion and increased net income by $2.59 billion, or approximately $1.00 per diluted share. This is not a one-off charge, but it means 2025 D&A and margins are not strictly comparable with prior years and raises the question of whether accounting lives reflect rapid AI-hardware obsolescence. **F.** [Meta, 2025 Form 10-K, Note 1, pp. 94–95](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm).

## Non-recurring and unusual items

| Period | Item and amount | Income-statement location and treatment |
|---|---|---|
| 2021 | No separately disclosed material restructuring, impairment, settlement, or disposal gain identified in the audited statements. | Absence finding, not proof that every expense recurs. |
| 2022 | **$4,611 pre-tax restructuring charges (F):** $2,295 facilities consolidation, $975 severance and related personnel costs, and $1,341 data-center asset and contract charges. | Included across operating expense lines; FoA $4,096 and RL $515. |
| 2023 | **$3,452 pre-tax restructuring charges (D):** $1,197 from the 2023 employee plan plus $2,255 of continuing charges from the 2022 plan. | Operating costs; facility impairment embedded in D&A must not be added again. |
| 2024 | **$383 facility impairment charge (F).** | Included in D&A. |
| 2025 | **$15,930 tax charge (F)** from enactment of the One Big Beautiful Bill Act, including a $14,030 valuation allowance. | Income-tax provision. It depressed the annual net margin but is excluded from TTM by the FY + YTD − prior-YTD construction. |
| 9M2026 and TTM | **$11,890 legal-related charge (F)**, including $9,890 in Q3, principally for the multistate attorneys-general agreement. | General and administrative expense. |
| 9M2026 and TTM | **$1,180 severance charge (F)** associated with a May 2026 reduction of approximately 8,000 employees. | Allocated to both segments’ operating expenses. |
| 9M2026 and TTM | **$8,030 discrete corporate alternative-minimum-tax benefit (F).** | Income-tax benefit. |
| 9M2026 and TTM | Goodwill disposal gain described as immaterial; amount not disclosed. | No numerical adjustment can be established. |
| 9M2026 and TTM | Tax provision increase following a September 2026 supplemental opinion in Meta’s IRS litigation; amount not disclosed. | No numerical adjustment can be established. |

Sources: [Meta, 2023 Form 10-K, Note 3, pp. 103–105](https://www.sec.gov/Archives/edgar/data/1326801/000132680124000012/meta-20231231.htm); [Meta, 2025 Form 10-K, pp. 75, 92 and Note 14](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm); [Meta, Q3 2026 Form 10-Q, pp. 19, 30, 32 and 47](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

A fully normalized TTM net-income amount cannot yet be reported because Meta did not disclose the tax effect of the legal and severance charges or the size of the additional IRS provision. The $8.03 billion tax benefit can be removed directly, but applying an assumed tax rate to the pre-tax charges would turn the result into a forecast assumption rather than a sourced normalization.

## Balance sheet, debt, excess assets, and shares

### Excess assets

At September 30, 2026, Meta reported $11.222 billion of cash and $71.227 billion of marketable securities, or **$82.449 billion (F)**. Total restricted cash and equivalents were **$13.132 billion (F)**—$597 million current and $12.535 billion non-current—and are excluded. The financial-instruments note separately identifies $12.826 billion of restricted cash equivalents, including $10.8 billion in infrastructure escrow expected to be released only in 2028–2030. [Meta, Q3 2026 Form 10-Q, pp. 10, 15–16 and 50](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

- **Minimum operating liquidity: $40 billion (J).** This approximates the five-year low of $40.738 billion at year-end 2022 and roughly one quarter of Q3 2026 costs excluding the $9.89 billion legal charge. The current scale, debt service, capex, and contractual commitments argue against treating all liquidity as distributable. [Meta, 2023 Form 10-K, pp. 83 and 108](https://www.sec.gov/Archives/edgar/data/1326801/000132680124000012/meta-20231231.htm); [Meta, Q3 2026 Form 10-Q, pp. 34–35](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).
- **Reported excess cash and marketable securities: $42.449 billion (D)** = $82.449 billion − $40 billion.
- The result changes dollar-for-dollar with the chosen operating-liquidity floor.
- Meta’s **$32.624 billion of non-marketable equity investments (F)** is not included in excess assets. It comprised $21.077 billion under the measurement alternative and $11.547 billion of equity-method investments, including 20% interests in Louisiana and Texas data-center ventures. These are strategic/operating and lack a clean realizable market value. [Meta, Q3 2026 Form 10-Q, Note 5, pp. 16–17](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

The September 30 cash number is not a valuation-date cash balance. Subsequent preferred and note offerings supplied substantial proceeds, but intervening capex and other cash uses have not been reported. A pro-forma cash balance therefore cannot be established.

### Debt and commitments

At September 30 Meta had **$84 billion face value of senior notes (F)**. Scheduled face maturities were $2.75 billion in 2027, $1.5 billion in 2028, $1 billion in 2029, $5 billion in 2030, and $73.75 billion thereafter through 2066. Carrying amounts were $2.747 billion current and $80.922 billion non-current. The notes have no financial covenants. [Meta, Q3 2026 Form 10-Q, Note 9, p. 20](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

Before the valuation date Meta added:

- **$15 billion face value of USD notes (F):** $3.25 billion due 2031, $3.25 billion due 2033, $4 billion due 2036, $1.75 billion due 2046, and $2.75 billion due 2056. [Meta, November 5, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450074/d166273d8k.htm).
- **€9 billion face value of euro notes (F):** €1.75 billion due 2031, €1.25 billion due 2033, €1 billion due 2035, €1.75 billion due 2038, €1.75 billion due 2044, and €1.5 billion due 2065. [Meta, November 12, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1326801/000119312526458525/d177728d8k.htm).

Thus valuation-date face debt is **$99 billion plus €9 billion (D)**. It is deliberately left dual-currency because no market FX quote is permitted to enter the analysis.

Other fixed claims include:

- $31.173 billion of reported operating-lease liabilities at September 30, comprising $2.522 billion current and $28.651 billion non-current.
- $355.73 billion of undiscounted obligations for leases not yet commenced.
- $454.52 billion of non-cancelable contractual commitments, mainly cloud, server, networking, energy, and RL hardware arrangements, including $45.85 billion due during the rest of 2026 and $121.41 billion in 2027.
- A further $14.72 billion of contingent cloud commitments.

These amounts should not be added mechanically to debt because lease commencement, purchasing volume, and accounting treatment differ, but they constrain future cash allocation. **F.** [Meta, Q3 2026 Form 10-Q, Note 10, pp. 20–21 and MD&A p. 50](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

### Preferred and common issuance

- Meta issued 287.5 million Series A depositary shares after full exercise of the over-allotment, each representing one-twentieth of a preferred share. This equals **14.375 million preferred shares with a $14.375 billion liquidation preference (D)**.
- Cash proceeds before issuer expenses were approximately **$14.327 billion (D)**: $12.458375 billion from the initial sale plus approximately $1.869 billion from the over-allotment.
- The preferred pays cumulative 6.5% dividends and mandatorily converts in August 2029. Each full preferred share converts into 1.362–1.600 common shares, implying **19.579–23.000 million common equivalents (D)**.
- After the Class C trigger, conversion is expected into Class C rather than Class A.

[Meta, Mandatory Convertible Preferred Prospectus Supplement, cover and pp. S-1, S-31 and S-33](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436405/d133631d424b5.htm); [Meta, subsequent prospectus disclosure, p. S-2](https://www.sec.gov/Archives/edgar/data/1326801/000119312526444440/d135326d424b5.htm).

Meta also entered forward sale agreements covering 40 million Class A shares and an exercised option for another 6 million. The borrowed shares were sold to investors, but Meta initially received no proceeds. Physical settlement, expected by November 19, 2027 and subject to forward-price adjustments, would require Meta to issue up to **46 million shares** and was initially expected to produce approximately $28.7 billion before expenses. [Meta, Common Stock Forward Prospectus Supplement, cover and pp. S-14, S-31–S-34](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436410/d94886d424b5.htm); [Meta, November 5, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450074/d166273d8k.htm).

### Best-supported diluted count

- Q3 2026 diluted weighted-average shares: 2.573 billion.
- Plus committed forward issuance: 46 million.
- Plus maximum contractual mandatory-convertible issuance: 23 million.
- **Best-supported diluted-and-committed count: 2.642 billion pre-Class-C-dividend META-equivalent shares (D).**

This is conservative because it uses the maximum conversion ratio. It is not an exact spot count: the 2.573 billion quarterly average incorporates ordinary RSU dilution but is not a November 14 closing count. Adding all 134.474 million unvested RSUs would be wrong because Q3 diluted shares already capture treasury-stock dilution and many awards remain forfeitable. Meta also had 20 million options with a $2,788 average exercise price, which were antidilutive at issuance. [Meta, Q3 2026 Form 10-Q, pp. 7 and 28](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

## Current guidance

Meta’s October 21, 2026 guidance was:

- Q4 revenue: **$73–76 billion**, assuming approximately a 1% currency headwind.
- FY2026 expenses: **$175–179 billion**, including the Q3 legal charge.
- FY2026 operating income excluding that legal charge: above 2025.
- FY2026 Reality Labs loss: **$18–19 billion**.
- FY2026 capex, including finance-lease principal: **$135–145 billion**.
- Q4 tax rate: **15%–17%** absent tax-law changes.
- No full-year 2027 revenue forecast. Management said it expected strong overall growth, aggressive AI/core investment, and an RL loss around $15 billion in 2027.

These are management statements, not valuation assumptions. **F.** [Meta, Q3 2026 earnings release, CFO Outlook Commentary, pp. 1–2](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066700/meta-09302026xexhibit991.htm).

## Company investigation

### Business model

**Family of Apps.** Facebook, Instagram, Messenger, WhatsApp, and related services aggregate users, creators, businesses, and advertisers. Substantially all revenue comes from advertising displayed on Facebook and Instagram. Advertisers buy directly or through agencies/resellers and pay for impressions delivered or actions such as clicks. Revenue is recognized as impressions are displayed or contracted actions occur. Contracts generally have original expected durations of one year or less. Other FoA revenue includes paid WhatsApp messaging, subscriptions such as Meta Verified, and payment fees. **F.** [Meta, 2025 Form 10-K, Business and Note 1, pp. 7–10 and 94–101](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm); [Meta, Q3 2026 Form 10-Q, pp. 42–45](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

FoA’s principal owner-cash drivers are:

1. Daily active people and engagement.
2. Ad impressions, including ad load and product mix.
3. Price per ad, which reflects advertiser demand and measured return.
4. Infrastructure, cloud, AI-token, content, safety, and employee costs.
5. Cash capex and asset utilization.
6. Legal, regulatory, and tax cash payments.

**Reality Labs.** RL sells Quest hardware, AI glasses, related accessories, software, and content. Hardware revenue is recognized on delivery, while content and related fees follow the underlying transaction. The filing does not disclose headset/glasses units, average selling price, bill of materials, customer-acquisition cost, attach rate, repeat purchase, or retention. [Meta, 2025 Form 10-K, pp. 7–10 and 94–101](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm).

### Unit economics

FoA’s closest disclosed unit is a daily active person:

- September 2026 DAP: **3.64 billion**, up 3%.
- Q3 2026 ARPP: **$17.72**, up 23%.
- Q3 ad impressions: up 10%.
- Q3 average price per ad: up 14%.
- 2025 FoA segment margin: **51.55% (D)**.

The company attributes the Q3 price increase primarily to advertising demand and targeting/measurement improvements. ARPP is top-line revenue per average DAP, not profit per user; Meta does not allocate segment costs or invested capital by user, application, geography, or advertiser. [Meta, Q3 2026 Form 10-Q, pp. 39–45](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

RL’s disclosed economics are unfavorable but incomplete:

- 2025 revenue: $2.207 billion.
- 2025 operating loss: $19.193 billion.
- Segment margin: **negative 869.64% (D)**.
- 9M2026 revenue: $1.276 billion.
- 9M2026 operating loss: $12.775 billion.

Without units, gross profit, retention, or segment assets, an RL unit return or segment ROIC cannot be established. [Meta, 2025 Form 10-K, Note 15, pp. 125–126](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm); [Meta, Q3 2026 Form 10-Q, pp. 31–32](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

### Industry structure and competitors

Meta participates in a two-sided attention-and-advertising industry. Users and creators supply attention and content; advertisers pay to reach, measure, and convert that audience. Rivals compete both for user time and marketing budgets.

The December 2025 federal district-court antitrust opinion is useful contrary evidence. The court found that TikTok and YouTube were current substitutes and rejected the FTC’s asserted personal-social-networking monopoly. Even under a market definition excluding YouTube, trial evidence placed Meta at approximately 54% of time, 59% of monthly active users, and 62% of daily active users; the court concluded a properly defined share would be lower. **F.** [U.S. District Court for D.C., *FTC v. Meta Platforms — Memorandum Opinion*, pp. 1–2 and 84–87](https://www.ftc.gov/system/files/ftc_gov/pdf/MemorandumofOpinion.pdf). The FTC appealed in January 2026. [FTC, “FTC Appeals Ruling in Meta Monopolization Case,” January 2026](https://www.ftc.gov/news-events/news/press-releases/2026/01/ftc-appeals-ruling-meta-monopolization-case).

The UK CMA has separately documented direct and two-sided network effects in social platforms and historically high Meta shares of UK social-media time, while also imposing commitments limiting use of certain advertising data. [UK CMA, *Meta Platforms, Inc. Commitments Decision*, paragraphs 3.3–3.4 and data/remedy discussion](https://assets.publishing.service.gov.uk/media/6543a5b7d36c910012935c7a/Meta_Final_Commitments_Decision_final.pdf).

Selected 2025 competitor economics, which are not perfectly comparable:

| Competitor | Relevant disclosed economics |
|---|---|
| Alphabet | $294.691bn Google advertising revenue, including $40.367bn YouTube advertising; Google Services revenue $342.721bn and operating income $139.404bn. [Alphabet, 2025 Form 10-K, pp. 33 and 37](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm) |
| Amazon | $68.635bn advertising-services revenue; no separate advertising profit. [Amazon, 2025 Form 10-K, Note 8, p. 71](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm) |
| Snap | $5.186bn advertising revenue, $5.931bn total revenue, and $532m operating loss. [Snap, 2025 Form 10-K, pp. 86 and 95](https://www.sec.gov/Archives/edgar/data/1564408/000156440826000013/snap-20251231.htm) |
| Pinterest | $4.222bn revenue, $319.9m operating income, and 619m monthly active users. [Pinterest, 2025 Form 10-K, p. 47](https://www.sec.gov/Archives/edgar/data/1506293/000150629326000021/pins-20251231.htm) |

ByteDance is a critical user-attention competitor, but audited public segment economics were not available. Apple and Google also compete in devices, operating systems, app distribution, AI, and advertising while controlling mobile platforms on which Meta depends.

Entry into a single social or AI product has become easier, but entry at Meta’s scale still requires content supply, recommendation quality, moderation, global infrastructure, advertiser demand, and distribution. Substitution remains significant because users and advertisers can multi-home, recommendation-driven services rely less on pre-existing friend graphs, and Google, Amazon, TikTok, YouTube, Snap, and Pinterest compete for overlapping budgets or time.

### Customers and suppliers

**Advertisers.** No individual customer represented 10% or more of 2025 revenue. Short contract duration and auction pricing limit contractual captivity. Individual advertisers therefore have low concentration power, but collectively have meaningful power because campaigns can move among search, commerce, video, retail media, and other social platforms. [Meta, 2025 Form 10-K, Note 1, p. 101](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm).

**Users and creators.** Users generally pay no monetary price. They supply attention, social connections, content, and feedback. Creator and business audiences can be costly to rebuild elsewhere, but multi-homing and the court’s TikTok/YouTube substitution finding limit captivity.

**Mobile platforms.** Apple and Google control important operating systems, app distribution, billing rules, browsers, and data signals. Meta states that mobile-platform and browser changes have already reduced targeting and measurement effectiveness. These counterparties have substantial bargaining power. [Meta, 2025 Form 10-K, Risk Factors, pp. 17–18 and 62–64](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm); [Meta, Q3 2026 Form 10-Q, pp. 34–35](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

**Infrastructure and hardware suppliers.** Meta depends on a small number of third parties, many in Asia, for RL manufacturing, logistics, and hardware components. Its rapidly growing cloud, server, network, energy, and data-center commitments increase supplier exposure. A related-party disclosure reported $2.3 billion of 2025 payments to Broadcom while its CEO Hock Tan served as a Meta director. [Meta, 2025 Form 10-K, pp. 27 and 31](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm); [Meta, 2026 Proxy Statement, p. 36](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025532/meta-20260416.htm).

### Management and capital allocation

Mark Zuckerberg remains founder, chairman, and CEO. Susan Li is CFO, Javier Olivan COO, Chris Cox chief product officer, and Andrew Bosworth CTO. Zuckerberg receives a $1 salary and no ordinary bonus or equity award; his $25.126 million of 2025 reported compensation was principally security-related. Other named executives are compensated primarily through equity and performance incentives. **F.** [Meta, 2026 Proxy Statement, pp. 39 and 46–55](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025532/meta-20260416.htm).

Capital allocation record:

- **Buybacks:** $148.285 billion in 2021–2025. Diluted weighted-average shares fell from 2.859 billion to 2.574 billion, a **9.97% reduction (D)**. SBC and share settlement absorbed part of the repurchases.
- **Dividends:** initiated in 2024; $2.00 per share was declared in 2024 and $2.10 in 2025.
- **Reality Labs:** cumulative operating losses were **$76.952 billion in 2021–2025** and **$89.727 billion through 9M2026 (D)**.
- **Reinvestment:** 2025 cash capex was $69.691 billion, non-marketable investments $18.330 billion, and acquisitions $4.231 billion.
- **Leverage and issuance:** debt rose rapidly during 2025–2026, followed by the October/November 2026 preferred, forward-common, USD-note, and euro-note financings.

[Meta, 2023 Form 10-K, pp. 90, 93 and segment note](https://www.sec.gov/Archives/edgar/data/1326801/000132680124000012/meta-20231231.htm); [Meta, 2025 Form 10-K, pp. 89, 92 and 125–126](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm); [Meta, Q3 2026 Form 10-Q, pp. 10 and 31–32](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

The record demonstrates highly profitable FoA reinvestment and substantial repurchase capacity, but it does not yet demonstrate an acceptable return on the accumulated RL losses or the latest infrastructure commitments. That is a return-on-capital question, not a conclusion about a future outcome.

### Governance and ownership

As of October 1, 2026, Zuckerberg beneficially held approximately 1.221 million Class A and 341.215 million Class B shares, representing **13.4% economic ownership and 60.6% of voting power**. Vanguard held 7.4% of Class A but 2.9% of voting power; BlackRock held 7.1% of Class A and 2.8% of voting power. **F.** [Meta, 2026 Information Statement, beneficial-ownership table, pp. 64–67](https://www.sec.gov/Archives/edgar/data/1326801/000162828026068935/meta-20261102.htm).

The dual-class structure makes Meta a controlled company and gives outside shareholders no practical ability to replace the controller. The pending non-voting Class C authorization permits capital raising, compensation, or acquisitions with less erosion of Zuckerberg’s voting control. This is a governance characteristic, not a competitive moat.

Related-party matters include the Broadcom payments and $17.5 million of compensation to John Hegeman, a Zuckerberg family member and Meta employee. [Meta, 2026 Proxy Statement, p. 36](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025532/meta-20260416.htm).

Ernst & Young has served as auditor since 2007. It issued unqualified financial-statement and internal-control opinions for 2025; Meta reported no accountant disagreements. Audit fees were $25.942 million and total EY fees $41.363 million. The auditor identified loss contingencies and uncertain tax positions as critical audit matters. **F.** [Meta, 2025 Form 10-K, pp. 87 and 127–130](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm); [Meta, 2026 Proxy Statement, pp. 37–38](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025532/meta-20260416.htm).

### Litigation and regulation

At September 30 Meta reported **$11.577 billion current plus $8.304 billion non-current legal accruals, or $19.881 billion total (D)**. The total does not reveal the amount assigned to each case. [Meta, Q3 2026 Form 10-Q, pp. 6 and 20–26](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

Material matters include:

- **Multistate attorneys-general agreement:** potential payments up to $18.59 billion. Approximately $12.7 billion plus $75 million of costs is payable over ten years. A further approximately $5.3 billion is contingent on specified competing platforms implementing comparable protections and payments and therefore was not accrued. **F.**
- **New Mexico privacy case:** a September jury found more than 43 million violations; an October 21 order imposed approximately $25 billion plus 15% post-judgment interest and injunctive relief. Meta is appealing and expects to post a bond. Meta disclosed an accrual but not its amount, so it cannot be determined whether the $19.881 billion total covers a substantial part of the judgment. **F.**
- **Separate New Mexico youth case:** a March 2026 jury award of $375 million was followed by approximately $567 million of abatement relief and an injunction in August; enforcement was stayed pending appeal. **F.**
- **IRS:** a May 2025 Tax Court decision valued transferred IP at $7.79 billion, $1.48 billion above Meta’s position. The IRS later issued a $15.89 billion notice for 2017–2019 plus interest and penalties; Meta petitioned the Tax Court. The eventual cash amount is unresolved. **F.**
- **Antitrust:** the FTC lost at trial but appealed. EU and UK rules and commitments constrain data combination, interoperability, conduct, and platform practices.
- **Privacy, DSA/DMA, and youth rules:** Meta says these rules have already limited targeting and measurement and may restrict service provision to younger users. This is a direct attack on ad economics and the proprietary-data moat.

[Meta, Q3 2026 Form 10-Q, Note 10, pp. 20–26, Note 12, p. 30, and Risk Factors, pp. 52–61](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

## Competitive-advantage assessment

### Advantages that pass the moat test

**FoA network effects.** The benefit is retained user/creator participation and advertiser access to a large engaged audience. The barrier is the current set of social connections, creator audiences, business presences, messaging relationships, and advertiser demand: participation on each side raises value for the others. The mechanism is evidenced by 3.64 billion DAP and the CMA’s two-sided-network analysis, not by size alone. There is no contractual expiry; the end condition is migration or multihoming that weakens cross-side value, mandated interoperability/data separation, or recommendation-led substitutes making the existing graph less important. It is classified structural because the barrier exists now and has no dated expiry, while TikTok/YouTube substitution is clear evidence against permanence.

**FoA proprietary data and evidence base.** The benefit is improved ranking, targeting, measurement, and advertiser return, supporting demand and price. The barrier is continuous private feedback from interactions and ad responses across Meta’s applications that a rival cannot directly access. Q3 2026 ad price rose 14%, and Meta attributed demand growth primarily to targeting and measurement improvements. The end condition is privacy or platform restrictions removing usable signals, regulatory data separation, user migration, or rivals accumulating equivalent data. It is structural but under active erosion by mobile-platform rules and regulation.

### Evidence against durability

- The FTC trial record found TikTok and YouTube to be current substitutes.
- Meta says substantially all advertising revenue is still generated on Facebook and Instagram despite broader app reach.
- Apple/Google platform rules and privacy legislation have already reduced signal availability.
- Users and advertisers can multi-home.
- Recommendation-based content makes an inherited social graph less decisive.
- Legal and youth-safety remedies can directly reduce engagement or data use.

No RL item currently meets the barrier-and-benefit test. Quest, AI glasses, Horizon, and underlying R&D may have product merit or a head start, but Meta does not disclose protected exclusivity, captive demand, unmatched unit cost, or a scarce input that prevents entry.

## Outside views and unresolved evidence

Outside evidence was used only to identify questions:

- Advertisers on r/FacebookAds reported account disabling, checkpoint failures, billing interruption, and difficulty reaching human support. These are unverified anecdotes, not established churn or financial evidence. They identify advertiser-service automation and enforcement errors as a topic to test. [Reddit, “Ad account disabled,” September 2026](https://www.reddit.com/r/FacebookAds/comments/1vwvmjp/ad_account_disabled/); [Reddit, “Meta’s checkpoint failed…,” September 2026](https://www.reddit.com/r/FacebookAds/comments/1wfzbos/metas_checkpoint_failed_now_im_locked_out_while_a/).
- Practitioner discussion questions whether expanding AI automation reduces advertiser control or creates opaque failure modes. This remains judgment; the filing confirms growing automation and targeting dependence but does not disclose error or advertiser-retention rates.
- Investor forum discussion focuses on whether AI infrastructure investment is a temporary build or a permanently higher capital share. That outside view is not used as an assumption; the primary filings verify the underlying issue through $104.4 billion TTM cash capex and $454.5 billion of purchase commitments. [Reddit r/ValueInvesting, “The Meta version of my Microsoft capex breakdown”](https://www.reddit.com/r/ValueInvesting/comments/1umbmng/the_meta_version_of_my_microsoft_capex_breakdown/).

The market quote, analyst targets, consensus estimates, and reverse-DCF reasoning were not used.

## Required concluding tables

### Baseline

Underlying filing values are facts; TTM and working-capital figures are derived. Sources: [Meta, 2025 Form 10-K, pp. 89 and 92](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm) and [Meta, Q3 2026 Form 10-Q, pp. 7 and 10](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm).

| Line | Latest fiscal year: FY2025 | Current year-to-date: 9M2026 | Prior-year year-to-date: 9M2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 200,966 F | 181,712 F | 141,073 F | **241,605 D** |
| Net income attributable to Meta | 60,458 F | 52,481 F | 37,690 F | **75,249 D** |
| D&A | 18,616 F | 19,509 F | 13,205 F | **24,920 D** |
| Cash capex—purchases of property and equipment | 69,691 F | 83,055 F | 48,308 F | **104,438 D** |
| Working-capital investment; negative is a release | 841 D | (1,406) D | 3,208 D | **(3,773) D** |
| Operating income | 83,276 F | 54,635 F | 58,531 F | **79,380 D** |
| SBC expense; not added back | 20,427 F | 21,053 F | 14,537 F | **26,943 D** |

### Segments

Meta allocates direct and indirect costs to its two reportable segments; it reports no separate unallocated corporate-cost line. Source: [Meta, 2025 Form 10-K, Note 15, pp. 125–126](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm).

| Segment | Revenue, latest fiscal year 2025 | Revenue, prior fiscal year 2024 | Operating income, latest fiscal year 2025 | Operating income, prior fiscal year 2024 |
|---|---:|---:|---:|---:|
| Family of Apps | 198,759 F | 162,355 F | 102,469 F | 87,109 F |
| Reality Labs | 2,207 F | 2,146 F | (19,193) F | (17,729) F |
| Unallocated/corporate costs | — | — | 0; none separately reported | 0; none separately reported |
| Consolidated | **200,966 F** | **164,501 F** | **83,276 F** | **69,380 F** |

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Active user/creator/business/advertiser network | Family of Apps | Network effects | Retained demand and advertiser access to a large engaged audience | Current social relationships, creator audiences, business presences, messaging connections, and cross-side advertiser demand make participation more valuable as the other sides participate; evidenced by 3.64bn DAP and CMA’s two-sided-network findings | Sustained user or creator migration, multihoming that weakens cross-side value, mandated interoperability/data separation, or substitutes making the inherited graph unimportant | **Structural**, with erosion from TikTok/YouTube substitution, recommendation-led discovery, regulation, and execution failure |
| First-party interaction and ad-response data | Family of Apps | Proprietary data and evidence base | Better ranking, targeting, measurement, advertiser return, and therefore demand/price | Continuous private feedback across Meta applications and ads is unavailable directly to rivals; Meta attributed Q3 ad-demand improvement principally to targeting and measurement improvements | Privacy or platform rules remove usable signals; data separation or deletion; user migration; or rivals build equivalent evidence | **Structural**, with erosion from Apple/Google signal restrictions, privacy/youth regulation, rival data accumulation, and technology change |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Quest, Horizon, and AI glasses | Product merit/head start; no disclosed protected exclusivity, captive repeat demand, or unmatched unit cost | RL execution and future-outcome analysis |
| Llama, recommendation models, “personal superintelligence,” and other new AI products | Contingent or unproven; models and prospective products do not yet demonstrate a rival-blocking benefit | Outcome assumptions only after evidence of monetization and defensibility |
| Patent, trademark, and trade-secret portfolio | Protected IP not established as a material exclusionary barrier; Meta says competitors offer similar products and it uses open-source technology | Legal risk and product capability, not terminal return |
| Brand and trust | No measured price premium or preference established; privacy, youth, and content proceedings are contrary evidence | Engagement/reputation risk |
| 3.64bn DAP, revenue scale, FoA margin, and installed base by themselves | Result mistaken for cause | Counted only through the network and data mechanisms above |
| FoA product quality, recommendation speed, and ad-tool quality | Product merit that rivals may imitate unless protected by the identified network/data barriers | Operating assumptions and competitive risk |
| Advertiser tools, campaign history, and business/creator followers | Possible switching cost, but no disclosed churn, switching expense, or contractual lock-in; advertisers and creators can multi-home | Outcome probability/retention evidence, not a current moat |
| Cash balance, business breadth, and recurring advertising revenue | Cushion or diversification; buys time but does not block rivals | Funding and risk |
| R&D spending, capex, engineering talent, and management culture | Capability claims unless evidenced by an unmatched result and barrier | Reinvestment efficiency and execution |
| Cloud providers, semiconductor suppliers, contract manufacturers, and commercial partners | Support rivals can obtain; some instead have bargaining power over Meta | Supplier and funding risk |
| Digital-ad and AI market size or growth | Market opportunity, which attracts entry | Industry demand assumptions |
| Mobile distribution through Apple and Google | Meta does not control the channel; the platform owners constrain data and distribution | Supplier/platform risk |
| Regulatory “gatekeeper” status | Obligation and constraint, not preferential standing | Regulatory risk |
| Dual-class and future Class C structure | Preserves founder voting control but does not protect customer economics | Governance and dilution risk |
| Access to debt and equity markets | No evidence of an unmatched cost or availability of funding | Funding assumptions |
| Reality Labs cumulative investment | Sunk investment/result, not a barrier without demonstrated customer benefit and rival exclusion | Capital-allocation record |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What incremental after-tax cash return will Meta earn on its AI and infrastructure build? | TTM cash capex is $104.438bn; 2026 guidance including lease principal is $135–145bn; non-cancelable commitments are $454.52bn. [Q3 2026 10-Q, pp. 20–21 and 50](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm) | Disclosure of asset cohorts, utilization, incremental revenue/gross profit, maintenance versus growth capex, and cash returns separated between core ads and frontier AI |
| Is the five-and-a-half-year server/network life economically appropriate? | The 2025 estimate change increased net income $2.59bn while AI hardware is changing rapidly. [2025 10-K, Note 1, pp. 94–95](https://www.sec.gov/Archives/edgar/data/1326801/000162828026025534/meta-12312025x10kars.htm) | Retirement ages, resale/redeployment, impairment experience, utilization, and depreciation by hardware generation |
| How much of the $25bn New Mexico judgment is included in legal accruals, and when could cash leave? | Total legal accrual is $19.881bn, but case-level amounts are undisclosed; Meta is appealing and expects a bond. [Q3 2026 10-Q, pp. 20–26](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm) | Appeal rulings, bond terms, case-specific accrual disclosure, settlement, or cash-payment schedule |
| Is the TTM working-capital release repeatable? | TTM release is $3.773bn while accrued liabilities and legal accruals increased materially | Reconciliation of accrued liabilities, settlement payments, capex payables, and normalized non-legal working capital |
| Is FoA’s network strengthening or losing relevance to recommendation-led substitutes? | DAP rose 3% and ARPP 23%, but the federal court found TikTok and YouTube to be substitutes. [FTC v. Meta opinion, pp. 84–87](https://www.ftc.gov/system/files/ftc_gov/pdf/MemorandumofOpinion.pdf) | Time-spent and retention by cohort, creator cross-posting, advertiser incremental ROI, youth engagement, and switching/multihoming data |
| Can Reality Labs produce positive unit economics? | $89.727bn cumulative segment loss through 9M2026; units, ASP, product gross margin, attach rate, and retention are undisclosed | Hardware units/ASP/gross margin, content economics, repeat purchase, installed-base engagement, and segment invested capital |
| What is the final dilution and cash result from the 2026 financings? | Up to 46m forward shares and 19.579–23m mandatory-convertible shares; forward proceeds are not yet received and conversion is price-dependent | Forward settlement method/price, preferred conversion rate, Class C record/payment date, and use of proceeds |
| What is the eventual IRS cash exposure? | IRS notice is $15.89bn plus interest and penalties; provision increase after the supplemental opinion is undisclosed. [Q3 2026 10-Q, Note 12, p. 30](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm) | Final Tax Court rulings, appeals, settlement, provision reconciliation, and payment timing |