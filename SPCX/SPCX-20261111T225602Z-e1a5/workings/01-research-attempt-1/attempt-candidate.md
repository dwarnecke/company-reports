# SPCX — Research stage

All dollar amounts are US dollars; financial-statement amounts are in millions unless stated otherwise. “Fact” means reported by a cited primary source, “Derived” means reproduced from filed inputs, and “Judgment” identifies an analytical choice. No market quote, analyst target, reverse DCF, outcome probability, or forecast assumption was used.

## Security and valuation date

- **Valuation date:** November 11, 2026, 5:10 p.m. CST, read from the shell. **[Fact]**
- **Issuer:** Space Exploration Technologies Corp., a Texas corporation. **[Fact]**
- **Security represented by SPCX:** Class A common stock, $0.001 par value, listed on The Nasdaq Stock Market LLC and Nasdaq Texas LLC under `SPCX`. **[Fact]**
- Each Class A share has one vote. Class B shares have ten votes, and the Class B holders separately elect a majority of the board. The valuation must therefore attach to publicly traded **Class A**, while the economic share count includes both classes. **[Fact]**
- Only three audited years—2023 through 2025—have been filed. All three are included. There is not yet a five-year public-company history. **[Fact]**
- The prospectus retrospectively combines X.AI Holdings, acquired under common control on February 2, 2026, and X Holdings, acquired March 28, 2025, and gives effect to a five-for-one stock split. Consequently, the 2023–2025 history is comparable to the current group on the filing’s recast basis, but it is not the contemporaneously reported history of the old legal parent. **[Fact; important comparability limitation]**

Primary sources are the final prospectus and latest 10-Q: [SpaceX final prospectus, cover, basis of presentation, audited statements and notes](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm) (“S1”) and [SpaceX September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm) (“S2”).

## Financial baseline

### Trailing twelve months

The TTM period is fiscal 2025 plus the nine months ended September 30, 2026, less the nine months ended September 30, 2025. The filed inputs come from S1, Consolidated Statements of Operations and Cash Flows, pp. F-6 and F-9–F-10, and S2, pp. 5 and 9–10.

- Revenue: $18,674 + $27,083 − $13,714 = **$32,043**. **[Derived]**
- Net income attributable to common: $(4,937) + $(1,084) − $(2,590) = **$(3,431)**. **[Derived]**
- D&A: $6,701 + $8,934 − $4,784 = **$10,851**. **[Derived]**
- Capex: $20,737 + $48,069 − $13,846 = **$54,960**. **[Derived]**
- Working-capital investment: $(2,089) + $(375) − $(455) = **$(2,009)**. A negative investment is a cash source, driven principally by deferred revenue and operating liabilities. **[Derived]**
- SBC expense: $1,947 + $3,833 − $1,044 = **$4,736**. **[Derived; not added back to owner cash flow]**
- Other identified reinvestment—payments for intangible assets: $0 + $866 − $0 = **$866**. **[Derived]**
- Net borrowing, including finance-lease principal:
  - 2025: $16,055 proceeds − $6,858 repayments − $295 lease principal = $8,902.
  - 9M26: $51,834 − $39,845 − $270 = $11,719.
  - 9M25: $10,947 − $6,014 − $213 = $4,720.
  - TTM: $8,902 + $11,719 − $4,720 = **$15,901**. **[Derived]**

The required owner-cash-flow bridge, before normalization, is:

\[
-3{,}431+10{,}851-54{,}960-(-2{,}009)-866+15{,}901
=\mathbf{-30{,}496}
\]

This is **reported, debt-supported owner cash flow**, not normalized owner cash flow. It properly leaves SBC inside net income and does not add it back. **[Derived]**

The calculations are reproduced in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261111T225602Z-e1a5/workings/01-research-baseline.ps1).

### Filed history and ratios

| Period | Revenue | Operating income | Operating margin | Capex / revenue | D&A / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2023 | $10,387 | $(3,505) | (33.74%) | 42.51% | 25.37% | (19.31%) | 6.54% |
| 2024 | 14,015 | 466 | 3.33% | 79.65% | 27.29% | (11.94%) | 5.59% |
| 2025 | 18,674 | (2,589) | (13.86%) | 111.05% | 35.88% | (11.19%) | 10.43% |
| TTM | 32,043 | (668) | (2.08%) | 171.52% | 33.86% | (6.27%) | 14.78% |

All amounts are **sourced facts** from S1/S2; ratios and the TTM amounts are **derived**. The ratios expose the central starting condition: revenue has scaled rapidly, but current reinvestment is far larger than revenue and is being financed partly through debt and IPO cash.

### Segment history

| Period | Space revenue / operating income | Connectivity revenue / operating income | Superintelligence revenue / operating income |
|---|---:|---:|---:|
| 2023 | $3,557 / $(1) | $3,869 / $469 | $2,961 / $(3,973) |
| 2024 | 3,796 / 21 | 7,599 / 2,006 | 2,620 / (1,561) |
| 2025 | 4,086 / (657) | 11,387 / 4,423 | 3,201 / (6,355) |
| 9M26 | 3,348 / (1,211) | 12,796 / 5,211 | 10,939 / (3,295) |
| TTM | 4,157 / (1,687) | 16,024 / 6,487 | 11,862 / (5,468) |

TTM operating margins are approximately **(40.6%) Space, 40.5% Connectivity, and (46.1%) Superintelligence**. **[Derived]** Segment assets are not disclosed because the CODM does not use them, so segment invested capital and segment ROIC cannot be established from the filings. **[Fact—S1 Note 19; S2 Note 18]**

### Non-recurring and normalization candidates

These items are identified here; whether and how to normalize them belongs in a later modeling stage. Fixed-asset impairment/disposal cash-flow add-backs may overlap operating-statement impairment and should not be independently added twice.

| Period | Item, amount and filed line |
|---|---|
| 2023 | $3,775 X/Twitter brand-intangible impairment in impairment expense; $237 restructuring expense; $36 fixed-asset impairment/disposal cash-flow add-back. |
| 2024 | $213 restructuring; $63 impairment; $135 fixed-asset impairment/disposal add-back; $955 unrealized Bitcoin gain in other income; $80 deemed dividend to preferred holders. Net income attributable to common was only $18 million because $693 million was allocated to participating preferred holders in addition to the deemed dividend. |
| 2025 | $487 restructuring; $38 Space impairment; $88 fixed-asset impairment/disposal add-back; $112 unrealized Bitcoin loss; $588 incremental SBC from modifying awards to remove a performance condition. |
| TTM | $1,545 debt-extinguishment loss; $1,217 acquisition-related SBC; $8 acquisition costs; $565 Bitcoin fair-value loss; $532 net fair-value gain on unconsolidated affiliates; $449 provisional tax benefit; $671 deemed dividend; $9 restructuring and $9 impairment. |

**[Facts and derived TTM amounts—S1, pp. F-6, F-9–F-10 and relevant notes; S2, pp. 5, 9–10, 26–35]**

### Balance sheet, debt and excess assets

At September 30, 2026:

- Cash and equivalents: **$51,294**.
- Current marketable securities: **$38,561**.
- Long-term marketable securities: **$297**.
- Restricted cash: **$2,092**, excluded from excess assets.
- Bitcoin: **$1,573**, kept separate to avoid double counting.
- Investments in unconsolidated affiliates: **$653**, also kept separate. **[Facts—S2, balance sheet and Notes 5–7]**

A minimum operating-liquidity balance of **$25,000** is a **judgment**, not a company disclosure. The cross-check is one quarter’s cash operating cost and capex:

\[
\$11{,}784\text{ costs}-\$3{,}644\text{ D\&A}-\$2{,}363\text{ SBC}
+\$19{,}593\text{ capex}=\$25{,}370.
\]

Accordingly, excess cash and marketable securities are:

\[
51{,}294+38{,}561+297-25{,}000
=\mathbf{65{,}152}.
\]

**[Derived/Judgment]** The filing does not quantify foreign, trapped, or otherwise unavailable cash beyond restricted cash, so $65,152 million is not proven fully distributable.

Debt principal was **$38,006**, plus **$983** of finance-lease obligations, or **$38,989** combined. Contractual principal maturities were:

| Maturity | Principal |
|---|---:|
| Remainder of 2026 | $495 |
| 2027 | 2,425 |
| 2028 | 2,867 |
| 2029 | 3,422 |
| 2030 | 3,597 |
| Thereafter | 25,200 |

The balance includes $25 billion of unsecured notes bearing 5.35%–6.65% coupons, with a 5.855% weighted coupon and maturities from 2031 through 2056. Other financing includes **$12,897** owed under failed sale-leaseback transactions with Valor entities, a related party. **[Facts—S2 Note 9, pp. 20–21, and related-party note]**

Unconditional purchase commitments totaled **$37,840**, concentrated in Superintelligence infrastructure, cloud, equipment and spectrum; $25,569 was due in 2027. Letters of credit were $1,470, secured primarily by restricted cash, and surety bonds were $470. **[Facts—S2 Note 16, pp. 28–29]**

After quarter-end, SpaceX agreed to a GPU-pod master finance-lease program with Apollo. The contemplated schedules have approximately five- to 5.25-year terms, quarterly principal payments equal to 1/20 of initial principal, fixed interest, and approximately **$40 billion aggregate principal**. Closing was expected before year-end with delivery and lease commencement in first-half 2027. This was not included in September debt or commitments. **[Fact—SpaceX, Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm) (“S5”)**

### Shares

As of October 15, 2026, the cover page reported:

- Class A: **8,246.541 million**.
- Class B: **5,334.522 million**.
- Total basic outstanding: **13,581.064 million**. **[Fact—S2 cover]**

Adding the Q3 treasury-stock-method increments of 457 million options, 75 million RSUs and one million ESPP share produces a best-supported valuation-date diluted count of:

\[
13{,}581.064+457+75+1=\mathbf{14{,}114.064\ million}.
\]

**[Derived estimate]** This combines October 15 basic shares with Q3 average-price dilution, so it is not an exact November 11 count. Nineteen million anti-dilutive awards are excluded. The 1.302 billion Class B restricted shares issued to Elon Musk are already included in the basic cover count and must not be added again.

## Company investigation

### Business model and owner-cash-flow drivers

#### Space

Space sells launch, human-spaceflight and development services to governments and commercial customers. Launch-service contracts are commonly fixed-price, run one to five years and recognize revenue at launch. Development contracts may run one to fourteen years and use cost-to-cost recognition. Internal Starlink launches generate no segment revenue; their launch costs are capitalized into Connectivity PP&E. **[Fact—S1 Note 2 and Business, pp. 130–225]**

The segment’s cash economics depend on customer launch volume and mix, rocket and recovery cost per flight, booster reuse, manufacturing throughput, failure rates, contract pricing, development cost overruns and the share of capacity consumed by internal payloads.

During 9M26, launch-services revenue was $2,108 from 29 customer Falcon launches, or **$72.7 million per customer launch**. Q3 alone was $1,130 from 12 customer launches, or **$94.2 million**. Both are rough, mix-distorted indicators because missions differ substantially and development revenue is excluded. **[Derived from SpaceX Q3 release, pp. 3–4](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066482/spaceexplorationtechnologi.htm) (“S3”)**

SpaceX reported 170 missions and 2,200 tonnes placed in orbit in 2025, versus 138/1,699 in 2024 and 98/1,210 in 2023. The prospectus reported approximately 650 cumulative launches, more than 540 using flight-proven vehicles, boosters flown as many as 34 times, and Falcon mission success above 99%. It also won 11 of 12 2025 US medium/heavy national-security launch awards and operated all five US ISS crew/cargo missions. **[Facts—S1 Business, approximately pp. 141–143]**

Despite that record, TTM Space operating loss was $1,687 because current launch and Starship development spending exceeds customer revenue.

#### Connectivity

Connectivity comprises Starlink consumer broadband and enterprise/government services, including Starshield. Consumer broadband is generally month-to-month; mobile contracts may last one to five years, but customers can terminate at any time. Subscription revenue is recurring; terminal hardware is recognized on delivery. Starshield and other development contracts can use cost-to-cost accounting. **[Fact—S1/S2 revenue-recognition notes]**

Consumer subscribers increased from 7.2 million in September 2025 to **13.6 million** in September 2026, while Q3 ARPU fell from $83 to **$69** and 9M ARPU from $84 to **$67**. Year-end subscribers/ARPU were 2.3 million/$99 in 2023, 4.4 million/$91 in 2024 and 8.9 million/$81 in 2025. **[Facts—S1 MD&A; S2 MD&A, pp. 36–44]**

Nine-month revenue was $12,796, comprising $7,754 consumer and $5,042 enterprise/government revenue. Operating income was $5,211, a **40.7% margin**. The principal cash drivers are subscribers, ARPU, customer and ground-network support cost, terminal subsidies, satellite and launch replacement cost, gateway utilization, bad debt, spectrum charges and network capacity.

Scale has expanded margin, but declining ARPU and reported congestion mean subscriber count cannot be extrapolated independently of capacity investment. The FCC itself found that satellite broadband reliability can vary by location and time because of congestion and capacity constraints. **[Fact—FCC, Report FCC 26-55, §IV.B.1 p. 16 and ¶132 p. 64](https://docs.fcc.gov/public/attachments/FCC-26-55A1.pdf) (“S10”)**

#### Superintelligence

Superintelligence includes X advertising and subscriptions, Grok/API/data services, cloud/AI infrastructure, Cursor and other acquired operations. Advertising contracts are short and cancellable; X/Grok subscriptions generally range from monthly to annual; data/API terms range from monthly to two years; and cloud capacity is generally a fixed monthly stand-ready service. **[Fact—S1/S2 revenue-recognition notes]**

9M26 revenue was $10,939: $1,248 advertising and $9,691 Superintelligence solutions and infrastructure. Q3 revenue was $7,560, including $7,022 solutions/infrastructure and $538 advertising. Cursor contributed $608 after its August 14 acquisition. **[Facts—S3, pp. 5–6; S2 Note 20]**

Nameplate compute capacity rose from 0.6 GW to **1.7 GW** year over year. Management said current capacity pricing was slightly above $50 per watt and new deployment had less than a one-year payback. These are **unaudited management assertions**, not demonstrated unit economics. Q3 segment operating income was $431 but included $1,217 of acquisition-related SBC; 9M operating loss remained $3,295.

The Cursor transaction carried **$42,474** purchase consideration, including $38,293 of equity and $4,181 of replacement awards; it created $36,646 of goodwill and $5,300 of identifiable intangibles. A further $23,376 of post-acquisition retention/replacement equity value is expected to be recognized over roughly 2.8 years. **[Facts—S2 Note 20, pp. 34–35]**

Backlog across the group was **$62,959**, with deferred revenue of $17,520; 67% of backlog was expected within one year, 27% in one to three years and 6% thereafter. Backlog is not equivalent to irrevocable recurring revenue.

### Industry and competitors

#### Launch

The filing identifies ULA, Arianespace, Northrop Grumman, Blue Origin, Rocket Lab, Firefly and Relativity among launch competitors. Entry requires large fixed investment, launch/test infrastructure, licenses, reliability evidence and customer qualification.

SpaceX says it has delivered more than 80% of global mass to orbit since 2023. OECD government research independently reports that the United States accounted for 55% of global launches and 87% of launched objects in 2025, driven largely by SpaceX. **[OECD, “Shifting market dynamics in the space economy,” Figure 2.3 and accompanying text](https://www.oecd.org/en/publications/the-space-economy-at-a-glance-2026_cbf9b240-en/full-report/shifting-market-dynamics-in-the-space-economy-concentration-diversification-and-value-creation_6d4bd29d.html) (“S11”)**

Rocket Lab’s November 2026 primary release reported Q3 revenue of $268 million, $3.57 billion backlog, 117 launches under contract and Neutron commercial missions with a $70 million base price, but first launch no earlier than 2027. It is commercially credible but far smaller in orbital capacity and flight heritage. **[Rocket Lab Q3 2026 results](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000073/rklb-11092026ex991.htm) (“S12”)**

No independently audited global market-share series by provider was found. Mass, missions and revenue also measure different markets.

#### Satellite connectivity

Competitors include terrestrial fiber/cable/mobile, GEO satellite providers, Eutelsat OneWeb and Amazon Leo. Terrestrial networks are strong substitutes in dense areas; low-earth-orbit economics are most differentiated where terrestrial coverage is weak or mobility matters.

Eutelsat reported FY2025/26 LEO revenue of €297 million. Its broader operating vertical generated €1,197.1 million revenue and €632.4 million adjusted EBITDA; that margin is not specifically a OneWeb margin. **[Eutelsat FY2025/26 results](https://www.eutelsat.com/media-press/media-centre/news/full-year-2025-26-results) (“S13”)**

Amazon reported completing its 1,000th production satellite, with nearly 400 then in orbit, hundreds flight-ready, more than 100 missions booked and initial service expected later in 2026. It remains behind Starlink’s more than 9,600 satellites reported at March 2026, but is a well-funded, vertically integrated entrant. **[Amazon Leo, November 9, 2026](https://www.aboutamazon.com/news/amazon-leo/amazon-leo-vulcan-satellites-launch) (“S14”)**

#### AI infrastructure, models and social media

Superintelligence competes with hyperscalers, CoreWeave, Nebius and other compute providers; OpenAI, Anthropic, Google, Meta and open-source models; and Threads, Reddit, TikTok and other attention platforms.

CoreWeave’s November 2026 primary release reported Q3 revenue of $3,661 million, operating income of $207 million, net loss of $709 million, $132.5 billion backlog and the same 1.7 GW active footprint that SpaceX reports as nameplate capacity. This is evidence that deployed GW alone is not a protected capability or evidence of superior returns. **[CoreWeave Q3 2026 results](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm) (“S15”)**

Reliable market shares for AI capacity, foundation-model usage and social attention are unavailable on a common audited basis.

### Customers and suppliers

Customer A represented 16.6% of Q3 and 17.3% of 9M26 consolidated revenue. Customer B represented 34.5% of Q3 and 24.2% of 9M26 Superintelligence revenue. One customer accounted for 27.7% of receivables. **[Facts—S2 customer-concentration note]**

The prospectus separately discloses an Anthropic agreement covering approximately 325,000 GPUs and $1.25 billion per month through May 2029, but after the first three months either party can terminate on 90 days’ notice. Bloomberg Law attributed Customer B to Anthropic based on a confidential source; the filing itself does not make that identification, so it remains **unverified**. [Bloomberg Law, “SpaceX’s Largest $3 Billion-a-Month ‘Customer B’ Is Anthropic”](https://news.bloomberglaw.com/ip-law/spacexs-largest-3-billion-a-month-customer-b-is-anthropic).

Government customers are important to launch, crew, national security and Starshield. Qualification and mission sensitivity give SpaceX some leverage, but procurement concentration, fixed-price terms and cost-to-cost estimates give customers meaningful bargaining power.

AI infrastructure depends on GPUs and processors from a limited number of qualified suppliers, concentrated semiconductor fabrication, power, water and telecommunications. The filing says it does not generally have long-term direct chip-supply agreements and relies on purchase orders. These suppliers also serve competitors and can prioritize other customers. Supplier power is therefore high despite internal datacenter construction.

SpaceX purchased $480 million of Megapacks from Tesla during 9M26 and has other related-party equipment transactions. Mobile operators and national regulators are also required for direct-to-device and country deployment.

### Unit economics and capital returns

- Consumer Connectivity demonstrates positive operating leverage: subscribers approximately sextupled between 2023 year-end and September 2026 while segment margin moved from 12.1% in 2023 to 40.7% in 9M26. ARPU declined roughly one-third, however, and ongoing satellite, launch and gateway investment is not charged directly against segment operating income. **[Facts/Derived]**
- Launch-service revenue per customer launch was approximately $72.7 million in 9M26 and $94.2 million in Q3. This is not a contribution margin because mission mix and development activity differ. **[Derived]**
- Superintelligence’s claimed sub-one-year incremental deployment payback cannot be reproduced without utilization, power cost, maintenance capex, customer churn, contract duration and segment asset data. **[Unresolved]**
- Group TTM reported owner cash flow was $(30.5) billion despite $15.9 billion of net borrowing. Current return on incremental capital is therefore not established by reported cash generation. **[Derived]**
- Segment ROIC cannot be calculated because segment assets and maintenance-versus-growth capex are absent. **[Limitation]**

### Management and capital allocation

Elon Musk is founder, CEO, CTO and chair; Gwynne Shotwell is president, COO and a director; Bret Johnsen is CFO. The combination of technical, executive and board authority is unusually concentrated.

Capital allocation has overwhelmingly favored expansion:

- Capex rose from $4,415 in 2023 to $11,163 in 2024, $20,737 in 2025 and $48,069 in 9M26.
- R&D rose from $2,105 to $3,464 to $8,643, then $11,658 in 9M26.
- The IPO issued approximately 638.9 million shares at $135 and provided $85,675 net proceeds.
- Repurchases were $170/$1,021/$1,125 in 2023–2025 and $4,426 in 9M26, including purchases associated with the xAI combination. Repurchased shares were retired.
- No dividend has been paid. **[Facts—S1/S2]**

Musk received one billion Class B restricted shares with market-capitalization tranches from $500 billion to $7.5 trillion and an operational condition of a permanent one-million-person Mars colony. He also received 302.1 million Class B shares tied to market-capitalization tranches from $1.065 trillion to $6.565 trillion and non-Earth datacenter deployment of 100 TWh per year. The shares were issued and vote while unvested; SBC is deferred until achievement becomes probable. These arrangements align Musk with extreme expansion but add dilution, unusual performance definitions and further voting entrenchment. **[Fact—S1 Executive Compensation and Note 14]**

### Governance, ownership and audit

Musk’s June 30 Schedule 13G reported 6.419 billion Class-A-equivalent beneficial shares, or 48.4% of the equivalent class. The prospectus reported that after full option exercise he would control approximately 82.3% of voting power. [Musk Schedule 13G, Item 4](https://www.sec.gov/Archives/edgar/data/1181412/000110465926095936/xslSCHEDULE_13G_X02/primary_doc.xml).

Other disclosed holders included:

- Alphabet: 551.190 million Class A shares, 7.2% of that class. [Alphabet Schedule 13G, Item 4](https://www.sec.gov/Archives/edgar/data/1181412/000119312526352289/xslSCHEDULE_13G_X02/primary_doc.xml).
- Founders Fund/Peter Thiel entities: 427.306 million Class A shares, 5.5%. [Founders Fund Schedule 13G, Item 4](https://www.sec.gov/Archives/edgar/data/1181412/000142601226000004/xslSCHEDULE_13G_X02/primary_doc.xml).

SpaceX qualifies as a controlled company. Class B’s ten votes per share and separate right to elect a board majority mean public Class A shareholders cannot displace control through ordinary voting.

Related-party exposure includes Tesla purchases, the $12.897 billion Valor financing associated with director Antonio Gracias, investments in The Boring Company and transactions around Musk-controlled entities.

PwC issued an unqualified opinion on the recast financial statements, with an explanatory related-party paragraph. Its critical audit matter was cost-to-cost revenue recognition. Management reported effective disclosure controls at September 30 and no material change in internal control. **[Facts—S1, pp. F-3–F-4; S2, p. 55]**

Director Donald Harrison resigned November 4, 2026; the filing states that it was not due to a disagreement. [SpaceX November 2026 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/1181412/000162828026071689/spcx-20261104.htm).

### Litigation and regulation

Material disclosed matters include:

- A €120 million European Commission Digital Services Act fine imposed in December 2025, appealed in February 2026.
- A Vidstream judgment of $105 million plus approximately $67 million interest, under appeal.
- Dutch privacy collective proceedings alleging harm to millions of X users; class admissibility, financing and stays remain contested.
- Litigation and regulatory inquiries concerning Grok-generated images, including a Virginia Attorney General notice.
- Clean Air Act litigation concerning Colossus II turbines.
- A construction dispute in which SpaceX seeks more than $500 million and faces $569 million of counterclaims/liens.
- Recorded litigation accruals of $350 at September 30; additional reasonably possible losses generally were not estimable. **[Facts—S2 Note 16, pp. 29–30]**

Launch and re-entry require FAA licenses; satellite operations require FCC spectrum and orbital authorizations, generally with 10–15-year renewal periods; exports are subject to ITAR; government work is subject to FAR/DFARS and debarment risk. X and AI operations face the DSA, GDPR, EU AI Act and evolving US state AI/privacy rules. These rules can constrain data use, content, pricing, deployment and eligibility for public contracts. **[Facts—S1 Business and Risk Factors]**

The FCC approved transfer of EchoStar spectrum to a trust in May 2026, but the assets remain in trust pending an expected November 30, 2027 closing. The arrangement includes significant cash and equity consideration. Because closing and operational deployment remain pending, it is not a current moat. **[Fact—S2 MD&A and spectrum note]**

### Current management guidance—not adopted as forecast assumptions

The October 2026 company webcast supplied the following management targets:

- Company annualized December 2026 revenue run-rate of approximately $100 billion.
- Q1 2027 revenue of $33–$37 billion.
- Q4 2026 capex of $35–$40 billion.
- Superintelligence compute capacity of 2.5–3.0 GW at year-end 2026 and more than 13 GW at year-end 2027.
- Q4 gross margin expected to resemble Q2 after favorable Q3 mix and one-offs.
- Starship cadence targeted at weekly in first-half 2027 and twice-weekly in the second half.

No separate formal Connectivity financial guidance was issued. These are management assertions and operating targets, not baseline facts or model inputs. [SpaceX Q3 2026 webcast transcript, pp. 1–7](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf) (“S4”).

### Outside evidence and contrary leads

Outside sources were used only to identify questions:

- Starlink Reddit discussions and Trustpilot reviews frequently allege price increases, congestion and weak support. Trustpilot showed 1.6/5 from 855 reviews, but the sample is self-selected and the company had not invited reviews; it is not statistically representative. [Reddit discussion](https://www.reddit.com/r/Starlink/comments/1xqa7wg/i_love_my_starlink_but_they_are_quickly/) and [Trustpilot Starlink reviews](https://www.trustpilot.com/review/starlink.com). The congestion concern is independently supported by FCC findings; review-score prevalence is not.
- Employee reviews reported strong mission appeal but weak work-life balance. Again, the sample is self-selected; it is a lead about execution and retention, not a measured company-wide fact.
- Trade press has highlighted a tightening launch-capacity market, but no secondary estimate is used in place of filed launch counts or government evidence.
- Bloomberg Law’s Customer B identification remains unverified because the SEC filing anonymizes the customer.

All cited online sources were retrieved November 11, 2026, between approximately 4:56 and 5:30 p.m. CST. SEC page locators refer to the filing’s printed page numbers or named notes/tables.

## Required closing tables

### Baseline

| Line | Latest fiscal year: 2025 | Current YTD: 9M26 | Prior-year YTD: 9M25 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $18,674 | $27,083 | $13,714 | **$32,043** |
| Net income attributable to common | $(4,937) | $(1,084) | $(2,590) | **$(3,431)** |
| D&A | $6,701 | $8,934 | $4,784 | **$10,851** |
| Capex | $20,737 | $48,069 | $13,846 | **$54,960** |
| Working-capital investment | $(2,089) | $(375) | $(455) | **$(2,009)** |
| SBC expense—no owner-cash-flow add-back | $1,947 | $3,833 | $1,044 | **$4,736** |
| Other reinvestment | $0 | $866 | $0 | **$866** |
| Net borrowing after repayments and lease principal | $8,902 | $11,719 | $4,720 | **$15,901** |
| Reported owner cash flow | — | — | — | **$(30,496)** |

Source: S1, pp. F-6 and F-9–F-10; S2, pp. 5 and 9–10. TTM and owner-cash-flow amounts are derived; filed period amounts are sourced facts.

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Reusable launch operations | Process power and learning curve | Lower marginal launch cost, high cadence and reliability | Approximately 650 flights, more than 540 flight-proven missions, boosters flown up to 34 times, recovery infrastructure and accumulated flight data rivals have not yet matched | Rival matches cost, cadence and reliability; major failure; or superior launch technology | **Structural** |
| Human-spaceflight and national-security qualification | Regulatory and reimbursement standing | Eligibility for safety-critical and classified demand; customer preference | FAA licensing plus demonstrated NASA crew/cargo and NSSL qualification and performance | License/certification loss, debarment, serious failure or rival qualification with equivalent record | **Structural** |
| Integrated launch and constellation deployment | Cost advantage | Lower internal deployment/replenishment cost and faster capacity placement | Ownership of reusable launch fleet, satellite production, constellation and ground network; rivals must buy launch or build both systems | Rival matches combined launch/constellation cost and cadence, or launch ceases to be a bottleneck | **Structural** |
| Starlink constellation scale | Efficient scale and entry deterrence | Lower average network cost, broad coverage and retained demand where terrestrial service is weak | More than 9,600 satellites, extensive gateways, spectrum authorizations, sunk capital and self-launch capability | Rival reaches comparable capacity/economics; spectrum constraint; regulation; or replenishment failure | **Structural**, attacked by Amazon Leo, OneWeb and terrestrial substitution |
| Existing country and spectrum permissions | Regulatory and reimbursement standing | Ability to sell connectivity where unlicensed entrants cannot | Active FCC and country authorizations and coordination already obtained | Each license’s renewal, revocation, rule change, price control or loss of spectrum | **Time-boxed** to license/renewal events |
| Fixed-price launch, government and enterprise contracts | Switching costs and lock-in | Retained contractual revenue and planning visibility | Enforceable multi-year obligations, technical integration and $62.959 billion backlog | Delivery, expiry, termination right, default or customer program cancellation; 67% of backlog is expected within one year | **Time-boxed** |
| X participation graph and live content | Network effects | Users, creators and advertisers can increase value for one another, supporting retained attention | Existing user/creator graph and real-time conversation cannot be instantly recreated | User/creator migration, multihoming, advertiser loss or substitution | **Outcome-dependent**; retention and engagement data are not disclosed |
| X historical and real-time data | Proprietary data and evidence base | Differentiated training, retrieval and data-licensing inputs for Grok and customers | Owned access to the platform’s live and historical content on terms not equally available to all rivals | User decline, privacy/content restrictions, licensing requirements or rival datasets/models | **Outcome-dependent**; benefit is present but pricing power is unmeasured |
| Safety-critical flight reputation | Brand, trust and reputation | Contract preference and retained crew, defense and enterprise demand | Above-99% Falcon success plus human-spaceflight and NSSL record; 11 of 12 relevant 2025 NSSL awards and all five US ISS crew/cargo missions evidence preference | High-profile failure or a rival matching the record and economics | **Structural**, vulnerable to execution failure |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Starship, Starlink V3, direct-to-device expansion, orbital datacenters and Terafab | Contingent or unproven | Future-outcome definitions and execution probability |
| Subscriber count, launch share, backlog, installed compute, margins and revenue growth | Result mistaken for cause | Evidence for scale mechanisms and baseline economics, never a moat by themselves |
| Large space, broadband and AI addressable markets | Market opportunity | Demand assumptions and entry pressure |
| Grok model quality, Cursor product quality or terminal performance | Product merit that rivals may match | Revenue/retention assumptions unless protected by data, contracts or switching costs |
| R&D spending, engineering talent, culture and management speed | Capability claim without a disclosed result rivals cannot reproduce | Execution probability and labor risk |
| $90.2 billion gross unrestricted liquidity before minimum balance | Cushion or diversification | Funding runway and excess-asset calculation |
| Nvidia/processor access, Tesla equipment, MNO partnerships, grants and capital markets | Support rivals can obtain | Supplier, funding and execution risk |
| Three-segment diversification | Cushion or diversification | Cash-flow volatility and funding resilience |
| First-mover status | Head start or rival weakness | Temporary timing advantage unless converted into scale, licensing, data or process power |
| General patent portfolio | No disclosed patent-by-patent term, claim scope or economic benefit sufficient to prove protected IP | Legal risk; no terminal moat assigned |
| SI construction speed and 1.7 GW footprint | Result/head start; CoreWeave also reports 1.7 GW and no rival-adjusted unit-cost evidence exists | Deployment assumptions and execution probability |
| Starlink subscribers as a “network effect” | Result mistaken for cause: an additional broadband subscriber does not inherently improve another subscriber’s service and may worsen congestion | Efficient-scale analysis, capacity and capex |
| AI infrastructure backlog/customer concentration | Contracts are concentrated and at least the disclosed Anthropic arrangement permits 90-day termination | Revenue durability and customer-bargaining risk |
| Broad SpaceX/X brand | No general measured price premium or preference | Nowhere; only the evidenced safety-critical flight reputation is classified as a moat |
| Pending EchoStar spectrum acquisition | Contingent or unproven until closing and authorization | Outcome probability, funding and regulatory risk |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How durable is Superintelligence’s concentrated revenue? | Customer B is 34.5% of Q3 SI revenue; the disclosed Anthropic contract can be terminated on 90 days’ notice. S2 customer note; S1 contract discussion. The Customer B identity is not verified in primary evidence. | Named-customer disclosure, renewal/termination history, remaining contract value by customer and revenue after any termination window |
| Does AI infrastructure earn an attractive return after full capital cost? | Management claims sub-one-year deployment payback, but segment assets, utilization, electricity cost, maintenance capex and churn are absent. S4; S2 segment note. | Audited segment assets/capex, utilization, revenue and contribution margin per deployed watt, energy cost and customer-life data |
| Can Connectivity maintain margin while ARPU declines and congestion rises? | Subscribers rose to 13.6 million while 9M ARPU fell to $67; FCC confirms location/time congestion effects. S2 MD&A; S10. | Cohort churn, terminal subsidy, support cost, capacity per satellite/beam, gateway utilization and maintenance-capex disclosure |
| Will Starship convert development spending into a repeatable economic system? | Space TTM operating loss is $1.687 billion; weekly/twice-weekly cadence is only a management target. S2/S4. | Demonstrated orbital missions, full reuse, payload, turnaround, failure rate and cost per flight |
| What are the true obligations and returns from the Apollo GPU financing? | Approximately $40 billion finance-lease principal is contemplated after quarter-end, on top of $38.989 billion existing debt/leases and $37.840 billion commitments. S2/S5. | Executed schedules, interest rates, asset ownership/residual guarantees, utilization contracts and consolidated balance-sheet treatment |
| How much capex is maintenance versus discretionary growth? | TTM capex is $54.960 billion versus $32.043 billion revenue, but no split is provided. S1/S2 cash-flow statements. | Management or audited disclosure by replacement, committed growth project and optional growth project |
| How much dilution remains economically likely? | Current diluted estimate is 14.114 billion shares; Cursor retention awards total $23.376 billion and Musk has 1.302 billion issued but unvested Class B awards already included in basic shares. S1 compensation note; S2 Note 20/EPS note. | Award-level vesting schedules, forfeitures, settlement method, and updated fully diluted capitalization |
| Can governance constrain related-party allocation and control risk? | Musk controls management, technology and the board; Class B elects a board majority; Valor/Tesla/TBC dealings are material. S1 governance/related-party sections; S2 related-party note. | Independent-committee records, related-party pricing evidence, minority approval rights and any proposed combination terms |
| What is the ultimate legal and regulatory cash exposure? | $350 million is accrued, while several proceedings and regulatory matters remain unestimable. S2 Note 16. | Final judgments, settlements, class certification, regulator decisions and quantified ranges of loss |