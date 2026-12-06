# SPCX research — Space Exploration Technologies Corp.

## Scope and evidence convention

**Valuation date:** November 9, 2026, obtained from the shell at `2026-11-09 17:56:19 -06:00`.

**Security:** Space Exploration Technologies Corp. Class A common stock, $0.001 par value, ticker **SPCX**, registered on the Nasdaq Stock Market LLC and Nasdaq Texas LLC. Class B shares have the same economic rights and convert one-for-one into Class A, but carry ten votes versus one vote for Class A. The valuation denominator therefore includes both classes on an as-converted economic basis. [SEC/SpaceX, Q3 2026 Form 10-Q, cover and Note 12](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm)

SPCX previously identified another security before SpaceX’s June 2026 listing. The latest SEC cover page, rather than any prelisting ticker history, controls this analysis.

Unless otherwise noted:

- Dollars are USD millions.
- **Fact** means directly reported by a primary source.
- **Derived** means reproduced from reported inputs.
- **Judgment** means an analytical classification or assumption.
- All linked sources were retrieved November 9, 2026, between 17:40 and 17:56 Central Time.
- No market quote, analyst target, consensus forecast, rating, or reverse DCF entered the analysis.
- The reproducible decimal calculations are in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261109T234032Z-476b/workings/01-research-baseline.ps1).

## Critical comparability finding

SpaceX has not yet filed a Form 10-K. Its June 2026 final prospectus supplies audited statements for 2023–2025—the complete fiscal-year history filed so far, but fewer than the requested five years.

Those statements are **not historical stand-alone SpaceX results**. SpaceX’s February 2026 acquisition of xAI was a common-control transaction, so the prospectus retrospectively combined the businesses at carrying value for all periods presented. xAI’s March 2025 common-control acquisition of X was similarly reflected in the combined history. Consequently, 2023–2025 include businesses that were not legally inside SpaceX at the time. This makes historical consolidated growth, margins, and capital intensity useful accounting baselines but poor evidence of the contemporaneous company’s organic trajectory. [SEC/SpaceX, final prospectus filed June 12, 2026, Summary and Note 1](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm)

## Financial baseline and history

### Consolidated history

The following figures come from the audited income and cash-flow statements; ratios are derived.

| Fiscal year | Revenue | Operating income | Operating margin | Net income attributable to common | Common NI margin | Capex / revenue | D&A / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2023 | 10,387 | (3,505) | (33.744%) | (4,628) | (44.556%) | 42.505% | 25.368% | (19.313%) | 6.537% |
| 2024 | 14,015 | 466 | 3.325% | 18 | 0.128% | 79.650% | 27.285% | (11.937%) | 5.594% |
| 2025 | 18,674 | (2,589) | (13.864%) | (4,937) | (26.438%) | 111.047% | 35.884% | (11.187%) | 10.426% |

Negative working-capital investment means working capital was a cash source. The underlying cash sources were $2,006 million, $1,673 million, and $2,089 million in 2023–2025. [SEC/SpaceX prospectus, audited statements, pp. F-6–F-9](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm)

### Segment history

| Segment | 2023 revenue / operating income | 2024 revenue / operating income | 2025 revenue / operating income | 2025 margin |
|---|---:|---:|---:|---:|
| Space | 3,557 / (1) | 3,796 / 21 | 4,086 / (657) | (16.1%) |
| Connectivity | 3,869 / 469 | 7,599 / 2,006 | 11,387 / 4,423 | 38.8% |
| Solutions and Infrastructure | 2,961 / (3,973) | 2,620 / (1,561) | 3,201 / (6,355) | (198.5%) |

Connectivity produced the only demonstrated sustained segment-margin improvement. Space and Solutions and Infrastructure consumed that profit at the consolidated level. Internal launches are not recorded as Space segment revenue, which depresses Space’s reported economics relative to its integrated contribution. [SEC/SpaceX prospectus, Note “Segment Information”](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm)

Derived TTM segment results were:

| Segment | TTM revenue | TTM operating income | TTM margin |
|---|---:|---:|---:|
| Space | 4,157 | (1,687) | (40.6%) |
| Connectivity | 16,024 | 6,487 | 40.5% |
| Solutions and Infrastructure | 11,862 | (5,468) | (46.1%) |

### Owner-cash-flow diagnostic

Using the prescribed bridge and reported cash debt proceeds and repayments:

- Net borrowing: $9,197 FY2025 + $11,989 nine-month 2026 − $4,933 nine-month 2025 = **$16,253 derived**.
- Unnormalized owner cash flow before other reinvestment:  
  $(3,431) + 10,851 − 54,960 − (−2,009) + 16,253 = **$(29,278) derived**.
- After $866 million of identified purchased intangibles, the diagnostic becomes **$(30,144) derived**.

This is not normalized owner cash flow. It includes acquisition-affected earnings, exceptional financing, and unusually heavy growth capex. SBC is already expensed in net income and is not added back. [SEC/SpaceX 10-Q, consolidated cash flows, p. 9](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm)

### Current management guidance

Management’s Q3 remarks—not established future facts—were:

- December 2026 annualized revenue of approximately $100 billion.
- Q4 2026 capex of $35–40 billion.
- Q1 2027 revenue of $33–37 billion.
- 2.5–3.0 GW of compute nameplate capacity by Q4 year-end.

The “annualized revenue” figure is a point-in-time run rate, not contracted revenue, and should not be substituted for GAAP revenue. [SpaceX, Q3 2026 webcast transcript, pp. 6–7](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf)

## Non-recurring and normalization items

| Period | Item | Amount | Reported line or treatment | Interpretation |
|---|---|---:|---|---|
| 2023 | X/Twitter-brand impairment | 3,775 | Impairment | Non-cash acquisition-related impairment. |
| 2023 | Restructuring | 237 | Operating expenses | Workforce, leasehold, and right-of-use asset charges. |
| 2024 | Impairments | 63 | Impairment | Damaged Space vehicle and abandoned/damaged Connectivity assets. |
| 2024 | Restructuring | 213 | Operating expenses | Workforce and facility charges. |
| 2024 | Bitcoin unrealized gain | 955 | Other income | Non-operating mark-to-market item. |
| 2024 | R&D-credit valuation-allowance release | 659 | Income-tax benefit | Non-recurring tax benefit. |
| 2025 | Impairment | 38 | Impairment | Damaged flight vehicle. |
| 2025 | Restructuring | 487 | Operating expenses | Primarily workforce/severance. |
| 2025 | Bitcoin unrealized loss | 112 | Other expense | Non-operating mark-to-market item. |
| TTM | Impairment | 9 derived | $38 + $0 − $29 | Residual Q4 2025 amount in the TTM window. |
| TTM | Restructuring | 9 derived | $487 − $6 − $472 | Residual Q4 2025 amount. |
| TTM | Bitcoin unrealized loss | 565 derived | $112 + $64 − $(389) | Non-operating volatility. |
| Nine months 2026 | Debt-extinguishment loss | 1,545 | Other expense/cash-flow reconciliation | Financing one-off. |
| Nine months 2026 | Preferred-share deemed dividend | 671 | Allocation to common shareholders | Reduces common NI but is non-cash. |
| Nine months 2026 | TBC investment fair-value gain | 561 | Other income | Related-party investment remeasurement. |
| Q3 2026 | Connectivity tariff refund | Amount undisclosed; about 3 margin points | Cost of revenue | One-time benefit to reported Connectivity gross margin. |
| Q3 2026 | Acquisition-related SBC | 1,217 | SBC expense | Economically dilutive and not added back; a portion continues over roughly three years. |
| Q3 2026 | Cursor transaction costs | 8 | Operating expense | Acquisition one-off. |

Historical impairment, restructuring, digital-asset, and tax details are in the prospectus notes; TTM items come from the latest 10-Q and are reproduced in the calculation script. [SEC/SpaceX prospectus, Notes “Impairment,” “Restructuring,” “Digital Assets,” and “Income Taxes”](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm) [SEC/SpaceX 10-Q, pp. 5–9 and Notes 8, 17, and 20](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm)

## Balance sheet and excess assets

At September 30, 2026:

- Cash and equivalents: **$51,294 fact**.
- Current marketable securities: **$38,561 fact**.
- Long-term marketable securities: **$297 fact**.
- Bitcoin: **$1,573 fact**.
- Unconsolidated investments: **$653 fact**.
- PP&E: **$89,483 fact**.
- Goodwill: **$48,423 fact**.
- Intangibles: **$6,354 fact**.
- Total assets: **$254,045 fact**.
- Restricted cash: **$2,092 fact**, excluded from excess assets. [SEC/SpaceX 10-Q, balance sheet p. 4 and Notes 6–8](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm)

**Minimum operating cash: $25,000 judgment.** Unrestricted cash was $4,620 million in 2023, $11,385 million in 2024, and $24,747 million in 2025. The selected minimum reflects the current scale, $19.6 billion of Q3 capex, $37.8 billion of existing purchase commitments, and management’s $35–40 billion Q4 capex guidance. It is not claimed to be cash legally trapped or contractually required.

Derived excess/separate assets:

- Cash plus current securities: $51,294 + $38,561 = **$89,855**.
- Less operating minimum: **$64,855 excess cash and current securities**.
- Plus Bitcoin, unconsolidated investments, and long-term securities: **$67,378 total separately identifiable excess assets**.

This judgment is highly sensitive to near-term capex and supplier commitments and must be revisited in valuation.

### Debt

Debt principal was **$38,006 million**, plus **$983 million** of finance-lease liabilities, or **$38,989 million derived**. Reported carrying value was approximately $38,844 million.

| Contractual maturity | Principal |
|---|---:|
| Remainder of 2026 | 495 |
| 2027 | 2,425 |
| 2028 | 2,867 |
| 2029 | 3,422 |
| 2030 | 3,597 |
| Thereafter | 25,200 |
| **Total** | **38,006** |

The balance includes $25 billion of unsecured SpaceX notes with coupons of 5.35%–6.65%, weighted coupon 5.855%, and maturities from 2031 through 2056. [SEC/SpaceX 10-Q, Note 9, pp. 16–20](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm)

Existing non-cancelable commitments were **$37,840 million**, including $25,569 million due in 2027. After quarter-end, SpaceX signed a binding commitment for up to **$40 billion** of GPU finance leases, expected to fund equipment delivered in the first half of 2027 and repayable over 20 quarterly installments. That facility is not September 30 debt but is a material valuation-date funding commitment. [SEC/SpaceX 10-Q, Note 16, p. 28](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm) [SEC/SpaceX, October 24, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm)

## Share count

As of October 15, 2026:

- Class A outstanding: **8,246,541,218 fact**.
- Class B outstanding: **5,334,522,491 fact**.
- Total economic shares outstanding: **13,581,063,709 derived**.
- Unissued awards outstanding at September 30: approximately **158 million Class A options, 350 million Class B options, and 142 million Class A RSUs**, or **650 million**.
- Conservative fully diluted count before unmet performance awards: **14,231,063,709 derived**.

The conservative count adds all 650 million awards because consolidated exercise-price detail sufficient for a spot treasury-stock calculation was unavailable. The nine-month GAAP diluted weighted-average count was 12.475 billion versus 11.942 billion basic, but those averages predate much of the IPO issuance and are unsuitable as a valuation-date denominator.

A further **1.333 billion** performance- and market-based awards are excluded because their conditions were unmet. They remain a major contingent dilution risk. [SEC/SpaceX 10-Q, cover and Note 12](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm)

## Company investigation

### Business model

**Space**

Space sells Falcon 9, Falcon Heavy, and Dragon launch and spacecraft services to commercial and government customers. Commercial launch contracts are generally fixed-price arrangements lasting one to five years, with revenue recognized at launch. Government launch and development arrangements can run one to fourteen years and often recognize revenue cost-to-cost.

Internal launches for Starlink and AI infrastructure do not produce Space revenue; their costs are capitalized or charged to the receiving segment. The segment’s reported losses therefore do not measure the value of self-launch capacity to the combined enterprise. Important cash drivers are external launch cadence and mix, vehicle reuse and refurbishment cost, government cost estimates, Starship development expense, and internal launch requirements. [SEC/SpaceX prospectus, Business and MD&A, pp. 98 and 180–201; revenue policy Note 2](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm)

**Connectivity**

Connectivity sells Starlink broadband to consumers, enterprises, aviation, maritime, government, and mobile partners, plus terminals and installation. Consumer broadband is generally month-to-month. Mobile arrangements are one to five years but generally terminable. Starshield government work is frequently multi-year and cost-to-cost. Terminals are recognized at delivery or installation.

Owner-cash-flow drivers are subscriber count, ARPU, enterprise and government mix, capacity utilization, terminal economics, satellite manufacturing and launch cost, constellation replacement, and depreciation. [SEC/SpaceX prospectus, revenue recognition policy, Note 2](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm)

**Solutions and Infrastructure**

This segment includes X advertising and subscriptions, Grok subscriptions and API access, AI training and inference, infrastructure/cloud services, and Cursor following the August 2026 acquisition.

X advertising is generally short-term and cancellable. X and Grok subscriptions range from month-to-month to one year; data and API contracts generally range from monthly to two years. Compute economics depend on energized capacity, GPU deployment and utilization, customer concentration, pricing per watt or accelerator, power, networking, depreciation, and refresh cycles.

The May 2026 Anthropic arrangement covers approximately 325,000 NVIDIA GPUs at $1.25 billion per month through May 2029, but after the first three months either party can terminate on 90 days’ notice. The contract transfers no IP. Its headline term therefore materially overstates committed duration. [SEC/SpaceX prospectus, pp. 13 and 143](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm)

### Customers and bargaining power

The Q3 filing shows substantial customer concentration:

- Customer A supplied 16.6% of Q3 2026 revenue and 17.3% of nine-month revenue, across all three segments.
- Customer B supplied 34.5% of Q3 revenue and 24.2% of nine-month revenue, entirely in Solutions and Infrastructure.
- One customer represented 27.7% of accounts receivable at September 30; no customer exceeded 10% at December 31, 2025.

The customers are not named. It would be a judgment—not a sourced fact—to identify Customer B as Anthropic. [SEC/SpaceX 10-Q, Note 3, p. 13](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm)

Management reported approximately $63 billion of backlog and $17.5 billion of deferred revenue, with $42 billion of backlog expected within one year. Backlog supports near-term visibility but is not itself a competitive barrier and is subject to termination, scope, and performance provisions. [SpaceX Q3 transcript, p. 7](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf)

Aviation had approximately 12,000 contracted aircraft, roughly one-quarter already available, and agreements with three of the four largest US airlines. Installation and certification create more captivity than consumer broadband. [SpaceX Q3 transcript, p. 4](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf)

### Suppliers

The prospectus identifies sole- or limited-source inputs across the businesses. Advanced accelerators and networking equipment come from few vendors whose chips depend on a concentrated foundry base. SpaceX did not have long-term direct supply agreements with the principal chip manufacturers and generally relied on purchase orders.

This gives critical suppliers meaningful bargaining power. SpaceX’s in-house vehicle, satellite, and terminal manufacturing mitigates some dependence but does not eliminate reliance on leading-edge foundries, GPU vendors, power infrastructure, water, and environmental permits. [SEC/SpaceX prospectus, risk factors pp. 35–36 and 42–49](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm)

### Unit economics and returns on capital

**Connectivity:** Q3 revenue was $5,248 million and cost of revenue $2,368 million, producing a **54.878% derived gross margin**. About three percentage points came from a one-time tariff refund. At 13.6 million consumer subscribers and $69 monthly ARPU, derived annualized consumer service revenue is approximately **$11,260.8 million**. This excludes enterprise, government, mobile, and equipment revenue and is not directly comparable with segment revenue.

The filing does not disclose churn, acquisition cost, terminal subsidy, customer lifetime, capacity utilization, satellite-level capital cost, or replacement capex. Full customer LTV and invested-capital return therefore cannot be established.

**Space:** No internal transfer price is reported. External TTM operating margin was negative 40.6%, but internal launches construct assets for other segments. Stand-alone cost per launch and integrated return cannot be derived from public disclosures.

**Solutions and Infrastructure:** Q3 revenue was $7,560 million and operating income $431 million, but the nine-month segment loss remained $3,295 million. Management said new compute deployments could achieve more than $50 per watt and pay back in under one year. That is a management claim, not independently verified unit economics, and it sits uneasily beside 90-day customer termination rights and enormous infrastructure commitments.

**Cursor:** Purchase consideration was **$42,474 million**, including 271 million shares and replacement awards. The preliminary allocation included **$36,646 million of goodwill** and **$5,300 million of identified intangibles**. Cursor contributed $608 million of revenue from August 14 through September 30. The company also assumed approximately $23,376 million of post-acquisition service awards recognized over roughly 2.8–3 years. The acquisition’s return cannot yet be evaluated. [SEC/SpaceX 10-Q, Note 20, pp. 34–36](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm)

### Industry and competitors

**Launch:** The US licensed launch market is concentrated. FAA data show SpaceX conducted 118 of 142 FAA-licensed launches in FY2024, or **83.099% derived**. This is a US regulatory launch-count share, not worldwide revenue share. Competitors named by SpaceX include United Launch Alliance, Arianespace, Northrop Grumman, Blue Origin, Rocket Lab, Firefly, and Relativity. [FAA, Aerospace Forecast FY2025–2045, p. 44](https://www.faa.gov/data_research/aviation/aerospace_forecasts/FY-2025-2045-Full-Forecast-Document-and-Tables.pdf)

Rocket Lab reported 18 Electron launches and $161.3 million of launch-services revenue with $66.1 million of gross profit for the first nine months of 2026. Its payload, mission, and integrated-product mix differ materially from SpaceX, so this is scale context rather than a direct margin comparison. [SEC/Rocket Lab, Q3 2026 Form 10-Q, segment table and Note “Revenues”](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm)

**Connectivity:** Starlink competes with terrestrial fiber, cable, and cellular service as well as EchoStar, SES, Viasat, Telesat, Eutelsat OneWeb, Amazon LEO, Iridium, AST SpaceMobile, Lynk, Globalstar, and Skylo. The FCC authorized an additional 7,500 Gen2 satellites in January 2026, bringing authorized Gen2 deployment to 15,000, subject to conditions and milestones. [FCC, January 9, 2026 authorization](https://docs.fcc.gov/public/attachments/DA-26-36A1.pdf)

Viasat reported $1.640 billion of six-month communications revenue, approximately $6.6 billion of debt, $54.5 million of overall operating income, and a $180.4 million attributable net loss. Its GEO fleet and service mix differ from Starlink. [SEC/Viasat, Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/797721/000119312526452035/vsat-20260930.htm)

No comparable audited market-share series could be established for global broadband or direct-to-device service.

**AI, cloud, and social platforms:** Competitors include OpenAI, Anthropic, Google, Meta, Microsoft, open-source models, CoreWeave, Nebius, hyperscale clouds, Threads, Reddit, and TikTok. Products evolve rapidly, users can multi-home, and the principal rivals have large capital bases. Private-company and conglomerate disclosures do not permit reliable comparable market shares or segment economics.

### Management and capital allocation

Elon Musk has served as CEO, CTO, and chair since 2002. Gwynne Shotwell joined in 2002 and has served as president and COO since 2008. Bret Johnsen is CFO. [SEC/SpaceX prospectus, Management, p. 226](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm)

Capital allocation has been aggressive:

- Capex: $4,415 million in 2023, $11,163 million in 2024, $20,737 million in 2025, and $48,069 million in the first nine months of 2026.
- Share repurchases: $170 million, $1,021 million, and $1,125 million in 2023–2025, plus $4,426 million in the first nine months of 2026.
- No cash dividends.
- Cursor purchase consideration: $42,474 million.
- IPO proceeds: approximately $85,675 million net.
- New 2026 bond financing: $25 billion.

Connectivity’s margin expansion is a demonstrated positive result. The combined company nevertheless has not demonstrated a satisfactory consolidated return on the recent capital program: TTM capex was $54,960 million, TTM operating income remained negative, and most Cursor consideration became goodwill.

### Incentives

Musk received a January 2026 award for one billion Class B restricted shares tied to market-capitalization tranches from $500 billion to $7.5 trillion and establishment of a permanent one-million-person Mars colony. A March award of 302.1 million Class B shares uses market-cap targets and a 100-TWh annual non-Earth data-center condition.

The CFO’s options vest partly against 2025–2029 adjusted EBITDA, which excludes SBC, D&A, impairment, and restructuring. This metric can diverge significantly from owner cash flow. [SEC/SpaceX prospectus, Executive Compensation, pp. 237–246](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm)

### Governance, ownership, and related parties

The post-IPO prospectus estimated Musk’s voting control at approximately 84.4%. A June 30 Schedule 13G reported beneficial ownership of approximately 6.419 billion economic shares, or 48.4% on an as-converted basis, including restricted shares and options. The percentages measure different rights and dates, but both establish effective control. [SEC, Elon Musk Schedule 13G, June 30, 2026](https://www.sec.gov/Archives/edgar/data/1181412/000110465926095936/xslSCHEDULE_13G_X02/primary_doc.xml)

Material related-party matters include:

- $480 million of Tesla Megapack purchases in the first nine months of 2026, after $506 million of Megapacks and $131 million of Cybertrucks in 2025.
- A failed Valor equipment sale-leaseback involving director Antonio Gracias; related debt was $12,897 million and nine-month interest expense $864 million.
- A $653 million investment in The Boring Company and a $561 million remeasurement gain.
- Special committees considering a possible Tesla combination; no determination had been made. [SEC/SpaceX 10-Q, Note 17, pp. 31–33](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm)

PwC issued an unqualified opinion on the 2023–2025 financial statements. Its critical audit matter concerned total-cost estimates for long-term contracts. Management reported effective disclosure controls at September 30, 2026 and no material change in internal control during the quarter. [SEC/SpaceX prospectus, auditor report; SpaceX 10-Q, Controls and Procedures](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm)

### Outside views

Outside evidence was treated only as a lead:

- The Council of Institutional Investors and 16 member organizations objected to supervoting control, mandatory arbitration, related-party risks, and shareholder-right restrictions. These are judgments by an advocacy group, but the underlying control and governance provisions are confirmed by the prospectus. [CII, “CII, 16 CII Members Raise Alarm on the Governance Gap in SpaceX IPO,” June 9, 2026](https://www.cii.org/june6-2026-spacex-ipo-letter)
- Glassdoor showed 3.8/5 overall across roughly 2,800 reviews but only 2.5/5 for work-life balance. Reddit and Indeed discussions also repeatedly alleged long hours and burnout. These anonymous reports are unverifiable and were not used as facts or valuation assumptions. The prospectus reports that fewer than 2% of engineering applicants were accepted in 2025 and that broader leadership averaged 12 years’ tenure, but does not disclose company-wide turnover. [Glassdoor, SpaceX overview](https://www.glassdoor.com/Overview/Working-at-SpaceX-EI_IE40371.11%2C17.htm) [Reddit, practitioner discussion, April 16, 2026](https://www.reddit.com/r/aerospace/comments/1smupwg/is_spacex_worth_it_for_experienced_engineers/)
- Trade coverage highlighted chip scarcity and the difficulty of in-house advanced semiconductor production. The decision-relevant portion is independently confirmed by SpaceX’s primary-source disclosure of concentrated foundries, limited suppliers, and no long-term direct chip contracts. [Reuters, “SpaceX targets in-house GPUs as it warns investors of chip supply, costs,” April 23, 2026](https://ca.investing.com/news/stock-market-news/exclusivespacex-targets-inhouse-gpus-as-it-warns-investors-of-chip-supply-costs-4581411)

### Litigation and regulation

Litigation accruals were $350 million at September 30, down from $399 million at year-end, but several matters were not estimable. [SEC/SpaceX 10-Q, Note 16, pp. 28–31](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm)

| Matter | Status and exposure |
|---|---|
| EU Digital Services Act | €120 million fine imposed December 5, 2025; appeal pending. Creates monetary and operating-rule exposure for X. |
| Vidstream | $105 million verdict plus approximately $67 million interest; appeals pending. |
| Dutch X privacy proceedings | Claims reference approximately 11 million users and requested per-person damages of €250–€2,500. Admissibility and scope remain contested; no reliable loss estimate. |
| Grok explicit-image matters | Multiple civil and governmental proceedings seeking injunctions and damages; exposure not estimable. |
| NAACP Clean Air Act case | Challenges turbines used for COLOSSUS II. An injunction could constrain compute operations. |
| Darana contractor dispute | SpaceX claims more than $500 million; counterclaims and liens total approximately $569 million. |
| Mississippi environmental matter | Preliminary penalties of approximately $6.1 million. |

Key regulatory dependencies are:

- **Space:** FAA launch and re-entry licenses, environmental review, mishap investigations, export control, government security requirements, and federal contracting rules.
- **Connectivity:** FCC spectrum licenses, ITU coordination, deployment milestones, orbital-debris obligations, and country-by-country market access.
- **AI/X:** privacy, copyright, content moderation, EU DSA and AI rules, state AI laws, power and water permits, and environmental approvals.
- **Government work:** FAR compliance, classified-facility rules, cybersecurity, export control, and potential termination for convenience.

The principal exposures are launch delays, service-market exclusion, fines, mandatory product changes, permit-driven data-center constraints, and loss of government eligibility. [SEC/SpaceX prospectus, Regulation pp. 220–225 and Risk Factors pp. 29–49](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm)

## Required closing tables

### Baseline

| Line | Latest fiscal year: 2025 | Current YTD: nine months 2026 | Prior-year YTD: nine months 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 18,674 fact | 27,083 fact | 13,714 fact | **32,043 derived** |
| Net income attributable to common | (4,937) fact | (1,084) fact | (2,590) fact | **(3,431) derived** |
| D&A | 6,701 fact | 8,934 fact | 4,784 fact | **10,851 derived** |
| Capex—PP&E purchases | 20,737 fact | 48,069 fact | 13,846 fact | **54,960 derived** |
| Working-capital investment | (2,089) derived from cash-flow components | (375) derived | (455) derived | **(2,009) derived** |
| SBC | 1,947 fact | 3,833 fact | 1,044 fact | **4,736 derived** |

Formula for every TTM line: FY2025 + nine-month 2026 − nine-month 2025. Inputs are from the [audited prospectus financial statements, pp. F-6–F-9](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm) and [Q3 2026 10-Q, pp. 5 and 9](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm). Each line was rechecked in the calculation script.

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Falcon reuse, launch cadence, and accumulated flight learning | Process power and learning curve | Lower unit launch cost, fast cadence, and higher mission availability | More than 650 launches, over 540 flight-proven missions, over 570 landings, accumulated refurbishment data, and integrated manufacturing that rivals cannot reproduce immediately | A rival matches cost, reliability, and cadence; a major mishap; or Falcon retirement without successful transfer of know-how to Starship | **Outcome-dependent**—valuable beyond Falcon only if know-how transfers to repeated Starship operations |
| Existing FAA launch and FCC constellation authorizations | Regulatory and reimbursement standing | Lawful access to launch, spectrum, and service markets | Issued licenses, existing coordination, and deployment authorizations; FCC currently authorizes 15,000 Gen2 satellites | Revocation, non-renewal, missed deployment milestone, spectrum reallocation, environmental restriction, or rule change | **Time-boxed** by license conditions, milestones, and renewals |
| Human-spaceflight and national-security operating record | Brand, trust and reputation | Procurement preference and retained demand in safety- and mission-critical contracts | More than 99% reported Falcon mission success, NASA human-flight certification/history, security infrastructure, and demonstrated government performance | Serious safety or security failure, loss of certification, or procurement displacement | **Structural**, while the safety and government-performance record remains intact |
| Integrated Starlink constellation and deployment scale | Efficient scale and entry deterrence | Lower deployment/network cost and broader service availability | Approximately 9,600 satellites by March 2026, more than 400 ground sites, in-house satellite production, launch capacity, terminals, licenses, and global network operations require large sunk investment | A competing constellation or terrestrial substitute reaches comparable cost, capacity, coverage, and licensing | **Outcome-dependent**, because Amazon and other well-funded entrants are actively deploying |
| Aviation and secure-government installations | Switching costs and lock-in | Retained demand and lower churn after installation | Aircraft hardware installation and certification, fleet integration, and government security/mission integration impose time, operational, and monetary switching costs | Contract expiry, aircraft refit, competing certification, or government reprocurement | **Time-boxed** to contracts, equipment cycles, and certifications |
| X real-time content and social graph | Network effects | Retained attention, advertiser reach, and a proprietary real-time signal for products | Each active user and content producer adds material for other users; the established interaction graph cannot be recreated instantly | User or advertiser departure, multi-homing, moderation failure, regulation, or superior substitutes | **Outcome-dependent**; multi-homing and short-term advertising contracts make the barrier vulnerable |

Evidence for the operating record and installed infrastructure comes from the [SpaceX prospectus, Business pp. 180–225](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm), the [FCC Gen2 order](https://docs.fcc.gov/public/attachments/DA-26-36A1.pdf), and the [Q3 transcript, pp. 3–7](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf).

The main durability attacks are rival entry and imitation against launch learning and Starlink scale; terrestrial substitution and customer bargaining power against Connectivity; regulatory or spectrum action against existing authorizations; major safety failure against trust; and multi-homing, regulation, and user departure against X’s network effect.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Starship, orbital compute, TeraFab, Mars infrastructure | Contingent or unproven | Weigh-stage outcome definitions and execution risk |
| Management’s under-one-year compute payback and greater-than-$50/watt pricing | Product-merit and capability claim without disclosed lifetime costs | Unit economics and outcome assumptions only after customer retention, utilization, and full capex are established |
| Cursor technology and acquired staff | Capability claim; no demonstrated protected result rivals lack | Acquisition execution, retention, and return-on-capital analysis |
| Starlink subscriber count, segment margin, backlog, and revenue growth | Result mistaken for cause | Operating baseline; only the installed-scale mechanism can support a moat |
| Recurring consumer subscriptions | Cushion or diversification; service is generally month-to-month | Revenue visibility and churn risk |
| IPO cash, bonds, and access to finance leases | Cushion/support rivals can obtain | Funding capacity, dilution, leverage, and liquidity |
| Patents and trade secrets in the aggregate | Capability claim; no specific issued right, protected benefit, and expiry was disclosed sufficiently to underwrite a moat | Legal-risk monitoring; nowhere in terminal economics without specific evidence |
| Starlink speed and coverage, Grok model quality, and launch performance alone | Product merit unless protected by a separate barrier | Customer adoption and outcome probability |
| Large addressable markets and unmet demand | Market opportunity that attracts entrants | Industry growth and competitive-entry analysis |
| Pending spectrum acquisition and broader direct-to-device approvals | Contingent or unproven | Funding requirements, regulatory risk, and outcome probability |
| Talent, culture, management ambition, R&D, and capex spending | Capability claim without an evidenced result rivals cannot match | Execution risk and capital efficiency |
| NVIDIA, Qualcomm, Tesla, government grants, and other partner support | Support rivals can obtain; in some cases creates supplier dependence | Supplier and related-party risk |
| First-mover position and delays at rivals | Head start or rival weakness | Near-term competitive position, not terminal advantage |
| 63 billion backlog | Result mistaken for cause | Contracted visibility and customer concentration; not a barrier |
| Consumer Starlink installed base by itself | Result mistaken for cause | Scale evidence only when paired with the sunk network and regulatory barrier |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Are compute contracts durable enough to earn a return on the infrastructure? | Customer B was 34.5% of Q3 revenue; the Anthropic contract is terminable on 90 days’ notice after three months; capex and GPU commitments are exceptionally large. [10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm) | Customer-level revenue, renewal/termination history, utilization, pricing, power cost, accelerator refresh, and full lifetime capex |
| How much capex is maintenance versus expansion, and what return does each segment earn? | TTM capex was $54,960 million versus $10,851 million of D&A, with no segment capex disclosure. | Segment capex, maintenance/replacement schedules, asset utilization, and cohort cash returns |
| Can Starship reproduce Falcon’s reuse economics and regulatory cadence? | Falcon’s record is demonstrated; Starship remains in development and drove rising production, engineering, launch, and test costs. | Repeated recoveries and reflights, customer missions, stable FAA licensing, demonstrated turnaround, and disclosed cost per flight |
| What are Starlink’s complete customer and satellite economics? | Connectivity TTM operating margin was 40.5% and Q3 gross margin 54.9%, but churn, CAC, kit subsidy, capacity utilization, and replacement capex are absent. | Subscriber cohorts, churn, CAC, terminal gross margin, satellite life, replacement cost, and capacity by geography |
| Will the proposed Tesla combination proceed, and on what terms? | Special committees are evaluating a transaction; Musk controls both sides and no determination exists. [10-Q, Note 17](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm) | Committee recommendation, fairness materials, exchange ratio, financing, shareholder vote, and definitive agreement |
| What is the actual valuation-date diluted share count? | 13.581 billion economic shares were outstanding and approximately 650 million conventional awards remained; 1.333 billion performance awards were unearned. | Award-by-award exercise prices, vesting status, treasury-stock calculation, and subsequent issuances |
| Will spectrum and direct-to-device plans become commercially usable? | FCC authorizations exist, but broader market access, handset support, deployment milestones, and a pending spectrum transaction remain. | Transaction close, final licenses, OEM integration, service launch, capacity, and paying-customer data |
| Could litigation or environmental permitting constrain X or compute operations? | DSA, privacy, explicit-image, clean-air, and contractor matters remain partly unquantified. | Final judgments, settlements, permits, injunction rulings, and disclosed loss ranges |
| What is the normalized post-Cursor earning power of Solutions and Infrastructure? | Cursor contributed only a partial quarter; the segment’s TTM operating margin was negative 46.1%, and acquisition awards are large. | Several full quarters of organic revenue, operating cost, SBC, retention, amortization, utilization, and segment capital employed |