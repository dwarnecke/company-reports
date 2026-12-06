# DraftKings Inc. (NASDAQ: DKNG) — Research stage

All monetary amounts are USD millions unless stated otherwise. “Fact” means directly reported by the cited source; “Derived” means reproduced arithmetic from cited inputs; “Judgment” means an analytical classification. Calculations were performed with decimal arithmetic in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261115T074401Z-c93b/workings/01-research-baseline.ps1).

No earlier-stage findings were supplied, so there are no prior facts to correct. No market quote, analyst estimate, consensus forecast, price target, or reverse DCF was used.

## Valuation date and security

- **Valuation date:** November 15, 2026, read from the shell at `2026-11-15 02:00:15 -06:00` in America/Chicago.
- **Legal issuer:** DraftKings Inc., a Nevada corporation. **Security valued:** Class A common stock, par value $0.0001, listed on the Nasdaq Global Select Market under **DKNG**. [Fact; S1, cover page]
- Class A carries one vote per share and the economic rights. Class B carries ten votes per share but no economic rights and is not publicly traded. Jason Robins controls the Class B shares. The valuation therefore belongs to the publicly traded Class A economic interest. [Fact; S1, cover; S4, “Voting Securities” and “Security Ownership”]

## Baseline financial inputs

### TTM construction and owner cash

The trailing period is the twelve months ended September 30, 2026:

\[
TTM = FY2025 + 9M2026 - 9M2025
\]

The fiscal-year and interim inputs come from the audited 2025 cash-flow statement and unaudited nine-month 2026 comparative cash-flow statement. [S1, consolidated financial statements; S2, consolidated financial statements]

Working-capital investment is the negative of the cash-flow changes in accounts receivable, prepaid expenses/other assets, and accounts payable/accrued liabilities. Player-reserve assets and liabilities are excluded because movements in customer funds do not represent capital reinvested for common shareholders.

**Owner-cash bridge, TTM:** [Derived]

- Net income attributable to common: **$(378.834)**
- Plus D&A: **$303.385**
- Less physical PPE capex: **$(59.387)**
- Less core working-capital investment: **minus $(169.226)**, meaning a **$169.226 cash release**
- Less capitalized software: **$(151.182)**
- Less gaming licenses and market-access rights: **$(5.681)**
- Less cash acquisitions: **$(16.381)**
- **Owner cash before net borrowing: $(138.854)**
- Plus net borrowing: **$381.419**
- **Reported, unnormalized owner cash after borrowing: $242.565**

Thus the positive policy-defined owner-cash result is financed by incremental debt. Operations and reinvestment produced negative $138.854 million before borrowing. SBC is already an expense in net income and is **not** added back.

Capitalized software and gaming rights are identified reinvestment rather than D&A-adjusted free cash: total TTM capital investment was **$216.250**—$59.387 PPE, $151.182 software, and $5.681 licenses. [Derived; S1–S2]

I have not produced normalized net income because the filings do not disclose an item-by-item tax effect for all adjustments, several “adjusted” expenses recur, and acquired-intangible amortization is economically recurring while the acquired assets continue to generate revenue.

### Five-year operating history

| Fiscal year | Revenue | Operating margin | Net margin | Adjusted EBITDA margin | D&A / revenue | PPE capex / revenue | Software + licenses / revenue | Core WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $1,296.025 | (120.49%) | (117.53%) | (52.17%) | 9.35% | 1.23% | 6.35% | (12.04%) | 52.72% |
| 2022 | $2,240.461 | (67.48%) | (61.50%) | (32.22%) | 7.55% | 1.45% | 3.18% | (3.19%) | 25.83% |
| 2023 | $3,665.393 | (21.53%) | (21.88%) | (4.12%) | 5.51% | 0.57% | 2.52% | (2.99%) | 10.87% |
| 2024 | $4,767.699 | (12.77%) | (10.64%) | 3.80% | 5.68% | 0.21% | 2.32% | 1.14% | 8.00% |
| 2025 | $6,054.525 | (0.26%) | 0.06% | 10.24% | 4.55% | 0.25% | 2.30% | (0.96%) | 5.60% |
| TTM 9/30/26 | $6,407.567 | Not available from bridge | (5.91%) | Not used | 4.73% | 0.93% | 2.45% | (2.64%) | 5.26% |

[Fact for statement amounts; Derived for ratios; S1–S3]

Revenue and adjusted EBITDA scaled sharply through 2025, and SBC intensity fell from 52.72% to 5.60% of revenue. That improvement did not establish durable GAAP profitability: 2025 net income was only $3.710 million, and TTM net income was a $378.834 million loss, principally during the prediction-market investment period.

### Product-revenue bridge

DraftKings has one reportable segment, but it discloses revenue by product. The 2026 “Sports” line includes sportsbook and prediction-market services; therefore its TTM bridge is not a pure sportsbook comparison.

| Product | FY2025 | 9M2026 | 9M2025 | TTM | TTM mix |
|---|---:|---:|---:|---:|---:|
| Sports | $3,827.091 | $2,770.062 | $2,475.948 | $4,121.205 | 64.32% |
| iGaming | $1,804.613 | $1,384.153 | $1,304.431 | $1,884.335 | 29.41% |
| Other | $422.821 | $264.159 | $284.953 | $402.027 | 6.27% |
| **Total** | **$6,054.525** | **$4,418.374** | **$4,065.332** | **$6,407.567** | **100.00%** |

[Fact for filing inputs; Derived for bridge and mix; S1, Note 7; S2, Note 3]

### Current company guidance

Management’s November 5, 2026 guidance was: [Fact; S5, “Guidance”]

- **2026 revenue:** $6.35–$6.55 billion.
- **2026 adjusted EBITDA:** $175–$275 million.
- **2026 core adjusted EBITDA:** $875–$925 million.
- **2026 prediction-market adjusted EBITDA investment:** $650–$700 million; management said promotions would offset most 2026 prediction-market revenue.
- **2027 revenue:** $7.35–$7.75 billion.
- **2027 adjusted EBITDA:** $800 million–$1.0 billion.
- Within 2027, management indicated core revenue of $6.7–$7.0 billion and core adjusted EBITDA of $1.15–$1.25 billion, plus prediction-market revenue of $650–$750 million and related investment of $250–$350 million.

These are management targets, not forecast assumptions selected here.

## Candidate one-offs and normalization issues

The following are company-selected adjusted-EBITDA reconciliation items. Positive numbers are expenses/losses added back; negative numbers are gains or income deducted. Their presence in multiple years argues against automatically treating every category as non-recurring. [Fact; S2–S3, Item 7 adjusted-EBITDA reconciliation; S1, management discussion]

| Period | Transaction costs | Litigation | Advocacy | Warrant remeasurement | Other gains/costs | Net pre-tax amount |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | $25.316 | $10.392 | $40.415 | $(30.065) | $(9.739) | $36.319 |
| 2022 | $17.315 | $7.010 | $16.558 | $(29.396) | $(16.764) | $(5.277) |
| 2023 | $3.060 | $34.500 | — | $57.543 | $1.190 | $96.293 |
| 2024 | $26.386 | $81.246 | $16.049 | $4.945 | $38.386 | $167.012 |
| 2025 | $13.213 | — | $2.000 | $(4.747) | $(33.203) | $(22.737) |
| TTM 9/30/26 | $6.353 | — | $61.063 | $(3.870) | $(68.408) | **$(4.862)** |

Notable underlying items include:

- 2024 “other” costs included the Reignmakers shutdown, termination of a market-access arrangement, and the loss on the VSiN sale, partly offset by prior-period gaming-tax credits. [Fact; S2, Item 7]
- 2025 other income included a gain from remeasuring acquisition contingent consideration. [Fact; S2, Item 7 and acquisition note]
- The Jackpocket transaction produced an identified **$87.3 million** discrete tax benefit in 2024; Railbird produced an identified **$14.6 million** benefit in 2025. [Fact; S2, income-tax and acquisition notes]
- TTM acquired-intangible amortization was **$149.000 million**: $149.300 + $112.700 − $113.000. It is not classified as a one-off. [Derived; S1–S2]
- Advocacy, litigation, transaction activity, and warrant/contingent-value remeasurement have appeared repeatedly. Later normalization should distinguish genuinely terminated matters from the continuing cost of operating in a heavily regulated, acquisitive industry. [Judgment]

## Balance sheet, debt, excess assets, and shares

### Cash and excess assets

At September 30, 2026: [Fact; S1, balance sheet and liquidity note]

- Unrestricted company cash and equivalents: **$1,100.921**
- Restricted cash: **$11.402**, excluded from excess assets.
- Cash reserved for users: **$557.020**, excluded because it supports customer liabilities.
- Equity-method investments: **$46.572** carrying value, not treated as liquid excess cash.

**Minimum operating cash: $750 million [Judgment].** DraftKings’ year-end unrestricted cash was approximately $1,309.2 million, $1,270.5 million, $1,127.5 million, and $788.3 million for 2022–2025. The $750 million floor is near the observed minimum and reflects wagering settlement needs, seasonal volatility, regulatory capital, promotion funding, and the present prediction-market buildout. [S2–S3]

Therefore:

\[
\$1{,}100.921-\$750.000=\mathbf{\$350.921}
\]

of estimated excess cash. This amount must be counted only once in valuation.

### Debt and maturities

| Instrument | Principal | Terms |
|---|---:|---|
| Convertible notes | $945.000 | Zero coupon, due March 15, 2028; conversion price approximately $94.85; capped-call cap approximately $135.50 |
| Term Loan B-1 | $591.000 | Approximately 5.54%; matures 2032 |
| Term Loan B-2 | $700.000 | Approximately 5.67%; matures 2033 |
| **Total principal** | **$2,236.000** | Carrying amount $2,193.480 |

Principal maturities are $3.250 million in Q4 2026, $13.000 million in 2027, $958.000 million in 2028, $13.000 million in 2029, $13.000 million in 2030, and $1,235.750 million thereafter. [Fact; S1, Note 4]

The $750 million revolving facility had no funded borrowings; $11.9 million of letters of credit left $738.1 million available. The term loans are first-lien secured. [Fact; S1, Note 4]

Gross debt less estimated excess cash is **$1,885.079 million**. [Derived] This is not conventional net debt because the $750 million operating-cash reserve remains within the operating business.

### Diluted share count

- Class A shares outstanding on November 4, 2026: **498.291090 million**. [Fact; S1, cover]
- Outstanding options: **15.447 million**.
- Unvested RSUs and similar awards: **31.640 million**. [Fact; S1, Note 8]
- **Gross diluted Class A count: 545.378090 million. [Derived]**

This gross count is the best-supported quote-independent diluted basis. It does not apply the treasury-stock method because that would require a market price. The approximately 9.963 million shares underlying the convertible notes are excluded while the notes are treated as debt; including both would double count the claim. Contingent acquisition shares are excluded until their conditions are met.

## Company investigation

### Business model

DraftKings operates a single consumer-facing digital gaming segment. [S2, Item 1 and Note 13]

- **Online sportsbook:** customers place fixed-odds wagers. Handle less customer payouts produces gross gaming revenue; promotions, gaming taxes, market-access payments, sports-data costs, payment processing, and platform costs reduce the amount retained.
- **iGaming:** casino games produce house hold. Third-party game suppliers generally receive revenue shares, while in-house games can retain more economics before taxes and platform costs.
- **Prediction markets:** DKeX operates through the federally designated Railbird exchange. Revenue consists of customer transaction/brokerage fees, exchange fees, and market-making economics through GUS CAP. This activity is economically and legally distinct from the state-licensed sportsbook but competes for some of the same event-based demand.
- **Daily fantasy sports:** customers pay entry fees into contests; DraftKings retains a platform fee and pays the remaining pool as prizes.
- **Jackpocket/lottery:** earns service fees and commissions and generally does not bear the lottery-ticket payout risk.
- **Other products:** advertising, media, and ancillary consumer products are comparatively small.

The shared account, wallet, identity, payment, fraud, and data infrastructure supports cross-selling among products where law permits. Revenue is seasonal around major sports calendars, while sports outcomes can create substantial quarterly hold volatility. [Fact; S2, Item 1 and risk factors]

The principal owner-cash drivers are:

1. Paying-customer count and retention.
2. Handle or transaction volume per payer.
3. Sportsbook hold and promotion intensity.
4. iGaming mix and house economics.
5. Gaming-tax rates and market-access payments.
6. Customer acquisition and reactivation spending.
7. Fixed technology, compliance, and corporate costs per payer.
8. Capitalized software and licenses.
9. Prediction-market transaction volume, fee rates, liquidity provision, and legal availability.
10. Debt-funded investment and SBC dilution.

### Industry and competitors

The regulated online market is concentrated but contestable. DraftKings identifies FanDuel, BetMGM, Caesars, Fanatics, bet365, casino operators, offshore sportsbooks, fantasy products, state lotteries, prediction markets, and other entertainment as competitors or substitutes. [Fact; S2, Item 1 and risk factors]

For scale:

- The American Gaming Association’s compilation of state-regulator data reports 2025 U.S. commercial gaming revenue of **$78.62 billion**, including **$16.89 billion** from sports betting and **$10.73 billion** from iGaming. This is outside/trade-association evidence, not a company forecast input. [S13]
- Flutter reported FanDuel 2025 U.S. sportsbook stakes of **$53.822 billion**, 4.028 million average monthly players, approximately 41% sportsbook gross-gaming-revenue share, and 27% iGaming share. Its Q3 2026 update reported approximately 36% sportsbook GGR share, 33% handle share, and 27% iGaming share. [Fact from competitor filing; S14–S15]
- DraftKings reported 2025 sportsbook handle of **$53.554 billion**, close to FanDuel’s disclosed stakes, but the definitions and geographic/product scope are not proven identical. This is useful evidence of comparable scale, not a calculated national market share. [Fact/Judgment; S2, KPI table; S14]

Entry barriers include state licensing and suitability reviews, finite market-access arrangements in some states, regulatory capital, payment/fraud infrastructure, official sports data, responsible-gaming systems, and the sunk cost of national customer acquisition. These barriers have not prevented several well-capitalized entrants, and FanDuel already matches or exceeds DraftKings’ scale.

Prediction markets lower some state-by-state access barriers through federal commodity regulation, but that channel is not legally settled. The CFTC designated Railbird as a contract market in June 2025, while many other designated exchanges exist or have entered, making DCM designation regulatory permission rather than exclusive scarcity. [S9–S10]

### Customers and suppliers

**Customers.** The customer base is atomized; DraftKings does not disclose a material individual-customer concentration. Customers transact wager by wager rather than under long-term contracts, can maintain several sportsbook accounts, compare odds and promotions, and generally face low monetary switching costs. This gives customers meaningful bargaining power. [Fact/Judgment; S2, Item 1 and risk factors]

U.S. revenue was **$5,895.465 million**, or **97.37%** of 2025 revenue. [Fact/Derived; S2, geographic revenue note] The business is therefore geographically concentrated in U.S. law and tax policy despite product breadth.

**Governments and access partners.** States control licensing and taxes. Illinois, for example, applies a graduated 20%–40% tax on online sports-wagering adjusted gross revenue plus a per-bet assessment of $0.25 for the first 20 million annual wagers and $0.50 thereafter. [Fact; S16, Sports Wagering Act §25-90] Gaming taxes were **34.86% of 2025 revenue** and **36.42% of 9M2026 revenue**. [Derived; S1–S2] Casino, tribe, and racetrack partners can also possess scarce “skin” access and demand fixed or variable payments.

**Technology and data suppliers.** DraftKings relies on:

- Amazon Web Services as its primary cloud host; the filing says AWS may terminate with two years’ notice.
- A limited number of payment processors.
- Geolocation and identity-verification providers.
- Sports-data suppliers including Sportradar and Genius Sports.
- Third-party iGaming studios including Evolution, IGT, Light & Wonder, and others.
- Apple and Google app distribution, although the filing says wagering generally is not subject to the standard app-store revenue share.

These suppliers create concentration, interruption, price, and migration risks. Most are also available to competitors, so access to them is not a moat. [Fact; S2, Item 1 and risk factors]

### Unit economics and returns on capital

DraftKings does not disclose state-cohort CAC, lifetime gross profit, customer retention curves, mature-state capital, or fully loaded payback. The following is therefore a mixed-product scale proxy, not cohort economics.

Using 4.0 million average monthly unique payers in 2025, equivalent to 48 million payer-months: [Derived; S2, KPI and expense tables]

| 2025 amount per average payer-month | Amount |
|---|---:|
| Revenue | $126.14 |
| Sportsbook handle | $1,115.70 |
| Gaming taxes | $43.97 |
| Other direct cost of revenue | $24.79 |
| Contribution before operating expenses | $57.38 |
| Adjusted sales and marketing | $27.89 |
| Adjusted product and technology | $7.71 |
| Adjusted G&A | $8.86 |
| Adjusted EBITDA | $12.92 |

The proxy mixes sportsbook, iGaming, DFS, and lottery customers; sportsbook handle divided by total B2C payers is not a wager-level metric. It nevertheless shows that gaming tax alone absorbed roughly 35% of revenue and that marketing remained the largest disclosed operating expense after direct costs.

2025 GAAP return on average assets was approximately **0.08%**: $3.710 million of net income divided by $4,407.255 million of average assets. [Derived; S2] A meaningful ROIC cannot be established from public disclosure because acquisition goodwill, internally developed software, accumulated operating losses, customer acquisition spending, and product/state cohorts are not separated sufficiently. The necessary information is a cohort-level post-tax cash return including promotions, SBC, software investment, and allocated regulatory capital.

### Management and incentives

Jason Robins co-founded DraftKings in 2011 and remains chairman and CEO. Alan Ellingson became CFO in May 2024; Matt Kalish is president of North America, and Paul Liberman is president of global technology and product/operations. [Fact; S4, directors and executive officers]

Management’s operating record is mixed:

- Revenue increased from $1.296 billion in 2021 to $6.055 billion in 2025, adjusted EBITDA moved from negative $676.133 million to positive $619.987 million, and SBC intensity fell materially. [Fact/Derived; S2–S3]
- GAAP cumulative losses remain substantial, 2025 only narrowly reached net profitability, and the TTM period returned to a loss during prediction investment. [Fact; S1–S3]
- Jackpocket, Simplebet, and Railbird expanded products and capabilities, but DraftKings says separate acquired-business results are impracticable or immaterial in pro forma disclosure, preventing a direct return calculation. [Fact; S2, acquisition note]

Robins received **$22.622 million** of 2025 total compensation, approximately 285 times the disclosed median employee ratio. Annual and long-term incentives emphasize revenue and adjusted EBITDA, among other measures. Because adjusted EBITDA excludes SBC and several recurring categories, that incentive design is less aligned with per-share GAAP earnings and owner cash than a fully diluted cash-return measure would be. [Fact/Judgment; S4, executive compensation; S2, non-GAAP reconciliation]

### Capital allocation

Major acquisitions were: [Fact; S2, acquisition note]

- **Jackpocket, May 22, 2024:** $773.105 million total consideration—$452.322 million cash and $320.783 million equity; $550.421 million goodwill.
- **Simplebet, December 3, 2024:** $134.645 million—$35.965 million cash, $45.145 million equity, and $53.535 million estimated contingent consideration; $85.486 million goodwill.
- **Railbird, October 21, 2025:** $84.789 million initial fair value—$18.296 million cash, $28.708 million equity, and $37.785 million contingent consideration. Maximum contingent payments can reach $200 million, with part treated as compensation; acquired regulatory-license value was $58.1 million, amortized over four years, and goodwill was $40.195 million.

Cash share repurchases through September 30, 2026 totaled **$773.818 million** for approximately **22.642 million shares**. Yet Class A shares outstanding increased from approximately 489.1 million at year-end 2024 to 495.1 million at year-end 2025 and 498.3 million by November 4, 2026 because employee awards and acquisition equity more than offset retired shares. [Fact/Derived; S1–S2] The repurchases therefore reduced gross issuance but did not produce net shrinkage.

DraftKings paid no dividend. It raised approximately $600 million of Term B debt in 2025 and $700 million in 2026, and repurchased $320 million principal of convertible notes for approximately $300.4 million, recognizing an approximately $18.6 million gain. [Fact; S1–S2] Acquisition returns and buyback accretion cannot be established without a market quote and acquired-business cash flows, neither of which is used here.

### Governance, ownership, and related parties

Robins’ high-vote Class B ownership represented approximately **88.3% of voting power**; all directors and executive officers together held approximately 88.5%. Class A holders therefore cannot determine director elections or major corporate actions opposed by the founder. [Fact; S4, security ownership]

Reported major Class A holders included Vanguard at 39.264 million shares/7.5%, FMR at 26.590 million/5.1%, Janus at 25.314 million/4.8%, and BlackRock at 24.834 million/4.7%. These percentages do not confer comparable voting influence because of Class B. [Fact; S4]

Related-party matters include: [Fact; S1 and S4, related-person transactions]

- DKFS, in which DraftKings holds 49.9% while Robins serves as manager; participating executives may receive carried interests.
- Aircraft leasing from a Robins-related entity, historically about $0.6 million annually. DraftKings purchased the aircraft in August 2026 for **$25.5 million**, supported by an independent appraisal.
- Hardscope, wholly owned by Matt Kalish, under an arrangement permitting up to **$30 million** over three years and commissions of up to 14%.

These were disclosed and reviewed under related-party procedures, but founder control limits the practical force of an unaffiliated-shareholder check.

BDO is scheduled to be dismissed after completing the fiscal-2026 audit, with Deloitte appointed for fiscal 2027. DraftKings reported no accounting disagreements or reportable events during the covered period. BDO’s 2025 financial-statement and internal-control opinions were unqualified; its critical audit matter involved Railbird contingent consideration. [Fact; S2, auditor report; S7, Item 4.01]

A genuine reporting concern nevertheless exists: in September 2024 the SEC imposed a **$200,000** civil penalty after finding that CEO social-media posts selectively disclosed growth information and the company waited seven days to make broad disclosure. [Fact; S8, order §§II–IV] It was a disclosure-control failure, not a restatement.

### Litigation and regulation

The business requires state-by-state sportsbook/iGaming authorization, federal and state tax compliance, responsible-gaming controls, anti-money-laundering procedures, geolocation, age verification, and—in prediction markets—Commodity Exchange Act compliance. Regulatory change can affect both revenue access and unit economics.

Material matters disclosed at September 30, 2026 include: [Fact; S1, Part II, Item 1]

- **Fourteen product-liability cases** initiated beginning March 2026 alleging that continuous betting, promotions, VIP programs, and personalized data features encouraged harmful gambling. DraftKings disputes the claims; no probable-loss range is disclosed.
- **Interactive Games patent litigation:** a court declined to dismiss claims on two patents, inter partes review proceedings were pending, and damages or injunctive relief remain possible.
- **Macek promotion litigation,** where some promotional claims were permitted to proceed.
- **Baltimore litigation** challenging data use, promotions, and responsible-gaming practices, then on appeal.
- **California Zhen litigation,** scheduled for trial in February 2027; monetary claims were dismissed, but prospective injunctive relief remained.
- Prediction-market cases including Chan/Gordon, Hughes, Andrio, and Seminole Tribe claims seeking combinations of injunctions, restitution, disgorgement, or other relief.
- An IRS audit concerning prior-year fantasy-sports excise tax and withholding positions.

Prediction-market federal/state conflict is especially important:

- Railbird received CFTC DCM designation in June 2025. [Fact; S9]
- The CFTC’s designation is not exclusivity; its public list shows multiple other designated markets, and subsequent no-action relief has facilitated additional event-contract infrastructure. [Fact; S10]
- The Ninth Circuit permitted Nevada’s enforcement position against Kalshi to continue, with rehearing denied in November 2026. Massachusetts separately obtained an order blocking unlicensed Kalshi sports contracts. Although these rulings did not adjudicate DraftKings’ own final liability, they challenge the same broad federal-preemption thesis. [Fact/Judgment; S11–S12]
- DraftKings and FanDuel previously withdrew pending Nevada gaming applications after pursuing prediction markets, illustrating possible channel conflict between federal event contracts and state gaming relationships. [Fact; S11]

No reliable loss range is publicly available for the aggregate litigation or the operational effect of a final adverse prediction-market ruling.

### Outside views and contrary evidence

Outside material was used only to locate risks, not to set assumptions or probabilities.

- Glassdoor showed approximately **3.7/5 across 935 reviews**, 65% recommending DraftKings, 69% CEO approval, and a weaker 3.1 senior-management rating. These are self-selected employee reviews and cannot establish workforce-wide sentiment. [Outside evidence; S17]
- BBB complaints repeatedly allege account restrictions, identity checks, delayed withdrawals, and promotion disputes. BBB itself warns that complaints are not a representative sample. [Outside evidence; S18]
- Recent Reddit reports include prolonged account-lock complaints, but also a withdrawal-delay report later resolved or bypassed through another payment method. These are unverified anecdotes. [Outside evidence; S19]
- The recurring themes—withdrawal controls, promotions, VIP practices, and personalization—overlap with filed litigation and regulator concerns, making them useful investigative leads. They do not prove systematic misconduct or quantify customer churn.

## Source register

Unless noted otherwise, every linked source was retrieved November 15, 2026 at approximately 02:00 CST.

**S1 — SEC/DraftKings.** [DraftKings Inc., Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm). Locators: cover page; consolidated balance sheets, operations, and cash flows; Notes 4 “Debt,” 7 “Revenue,” 8 “Stock-Based Compensation,” 9 “Earnings per Share,” 10 “Related Party Transactions,” 11 “Commitments and Contingencies,” and 12 “Segment Information”; Part II, Item 1 “Legal Proceedings” and Item 1A “Risk Factors.”

**S2 — SEC/DraftKings.** [DraftKings Inc., Form 10-K for the fiscal year ended December 31, 2025](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm). Locators: cover; Item 1 “Business”; Item 1A “Risk Factors”; Item 7 “Management’s Discussion and Analysis,” including KPI and adjusted-EBITDA tables; Item 8 consolidated statements and notes covering acquisitions, revenue, debt, tax, stock compensation, and segment reporting; independent auditor reports.

**S3 — SEC/DraftKings.** [DraftKings Inc., Form 10-K for the fiscal year ended December 31, 2023](https://www.sec.gov/Archives/edgar/data/1883685/000188368524000010/dkng-20231231.htm). Locators: Item 7 adjusted-EBITDA reconciliation; Item 8 consolidated operations, balance sheets, cash flows, and stock-compensation disclosures. Provides the audited 2021–2023 history.

**S4 — SEC/DraftKings.** [DraftKings Inc., 2026 definitive proxy statement](https://www.sec.gov/Archives/edgar/data/1883685/000110465926035176/tm261526-1_def14a.htm). Locators: “Voting Securities,” “Security Ownership,” “Directors and Executive Officers,” “Compensation Discussion and Analysis,” “CEO Pay Ratio,” and “Related Person Transactions.”

**S5 — DraftKings investor relations.** [“DraftKings Reports Third Quarter Revenue Growth of 16%,” November 5, 2026](https://ir.aboutdraftkings.com/news/news-details/2026/DraftKings-Reports-Third-Quarter-Revenue-Growth-of-16/). Locators: operating highlights, KPI tables, and 2026/2027 guidance.

**S6 — DraftKings investor relations.** [Q3 2026 shareholder letter](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf). Locators: pp. 4–5, prediction-market customers, take rate, volume, ranking, and payback claims. These are management claims, not independently verified cohort results.

**S7 — SEC/DraftKings.** [Form 8-K, September 25, 2026](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000034/dkng-20260925.htm). Locator: Item 4.01, change in certifying accountant.

**S8 — U.S. Securities and Exchange Commission.** [“SEC Charges DraftKings with Regulation FD Violations,” September 26, 2024](https://www.sec.gov/newsroom/press-releases/2024-149) and [administrative order](https://www.sec.gov/files/litigation/admin/2024/34-101198.pdf). Locators: order §§II–IV and ordering paragraphs.

**S9 — Commodity Futures Trading Commission.** [Railbird Exchange DCM filing record](https://www.cftc.gov/IndustryOversight/IndustryFilings/TradingOrganizations/50090) and [designation order, June 13, 2025](https://www.cftc.gov/sites/default/files/filings/documents/2025/orgdcmrexorderdesign250613.pdf). Locators: designation and conditions.

**S10 — Commodity Futures Trading Commission.** [Designated Contract Markets list](https://www.cftc.gov/IndustryOversight/IndustryFilings/TradingOrganizations?Status=Designated&Type=DCM) and [event-contract no-action announcement](https://www.cftc.gov/PressRoom/PressReleases/9226-26). Locators: active DCM table and relief described in the release.

**S11 — Nevada Gaming Control Board.** [Timeline of actions against prediction markets](https://www.gaming.nv.gov/about-us/press-releases-public-statements/timeline-of-nevada-gaming-control-board-ngcb-actions-against-prediction-markets/), [Ninth Circuit decision](https://prod.gaming.nv.gov/siteassets/content/about/press-release/25-7516---kalshi-ninth-circuit-decision.pdf), and [notice concerning DraftKings/FanDuel application withdrawals](https://www.gaming.nv.gov/contentassets/7568a04a6f774450a186ee4e28e1d614/notice-to-licensees-2025-90-11-12-25.pdf). Locators: dated timeline entries; opinion conclusion; notice text.

**S12 — Massachusetts Attorney General.** [“AG Campbell Secures Court Order That Will Block Kalshi from Offering Unlawful Sports Wagers in Massachusetts”](https://www.mass.gov/news/ag-campbell-secures-court-order-that-will-block-kalshi-from-offering-unlawful-sports-wagers-in-massachusetts). Locator: description of injunction and licensing rationale.

**S13 — American Gaming Association.** [State of the States 2026](https://www.americangaming.org/resources/state-of-the-states-2026/). Locator: nationwide 2025 commercial-gaming revenue by vertical. Outside trade-association compilation based on state-regulator reports.

**S14 — SEC/Flutter Entertainment.** [Flutter Entertainment plc, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1635327/000163532726000005/flut-20251231.htm). Locators: Item 1 U.S./FanDuel business and U.S. operating KPI tables.

**S15 — SEC/Flutter Entertainment.** [Q3 2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1635327/000119312526446166/d141532dex991.htm). Locator: U.S. performance table and market-share footnote.

**S16 — Illinois General Assembly.** [Sports Wagering Act](https://ilga.gov/legislation/ILCS/details?ActID=3996&ActName=Sports+Wagering+Act.). Locator: §25-90, privilege tax and per-wager assessment.

**S17 — Glassdoor.** [DraftKings employee reviews](https://www.glassdoor.com/Reviews/DraftKings-Reviews-E902154.htm). Locator: headline rating, review count, recommendation, CEO approval, and category ratings visible at retrieval. Outside, self-selected evidence.

**S18 — Better Business Bureau.** [DraftKings complaint page](https://www.bbb.org/us/ma/boston/profile/sports-betting/draftkings-inc-0021-134635/complaints). Locator: complaint narratives and BBB representativeness disclaimer. Outside, self-selected evidence.

**S19 — Reddit.** [DraftKings withdrawal discussion](https://www.reddit.com/r/DraftKingsDiscussion/comments/1xrxuv2/withdrawal_taking_so_long/) and [account-lock discussion](https://www.reddit.com/r/sportsbook/comments/1x1bmcw/month_4_of_my_draft_kings_account_being_locked/). Locators: original posts and follow-up comments. Outside, unverified anecdotes.

## Required concluding tables

### Baseline

| Line | Latest fiscal year: FY2025 | Current YTD: 9M2026 | Prior-year YTD: 9M2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $6,054.525 | $4,418.374 | $4,065.332 | **$6,407.567** |
| Net income attributable to common | $3.710 | $(515.260) | $(132.716) | **$(378.834)** |
| D&A | $275.488 | $229.383 | $201.486 | **$303.385** |
| PPE capex | $15.352 | $55.431 | $11.396 | **$59.387** |
| Capitalized software | $131.154 | $113.460 | $93.432 | **$151.182** |
| Gaming licenses/market-access rights | $7.956 | $2.068 | $4.343 | **$5.681** |
| **Total capital investment** | **$154.462** | **$170.959** | **$109.171** | **$216.250** |
| Core working-capital investment | $(58.064) | $(123.380) | $(12.218) | **$(169.226)** |
| SBC, not added back | $339.311 | $233.794 | $236.020 | **$337.085** |
| Net borrowing | $583.616 | $382.919 | $585.116 | **$381.419** |
| Cash acquisition reinvestment | $16.381 | — | — | **$16.381** |

Source: S1–S2. Filing amounts are facts; TTM values and classifications are derived. Negative working-capital investment is a cash release.

### Segments

DraftKings reports one segment; product lines are not reportable segments. Adjusted EBITDA is the CODM segment-profit measure. [S2, Note 13]

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income/segment profit, latest fiscal year | Operating income/segment profit, prior fiscal year |
|---|---:|---:|---:|---:|
| DraftKings—single reportable segment | $6,054.525 | $4,767.699 | $619.987 adjusted EBITDA | $181.307 adjusted EBITDA |
| Unallocated/reconciling expense to GAAP operating income | — | — | $(635.804) | $(790.306) |
| **GAAP consolidated operating income/(loss)** | **$6,054.525** | **$4,767.699** | **$(15.817)** | **$(608.999)** |

Reconciling amounts are derived as GAAP operating loss less adjusted EBITDA. They include SBC, D&A, transaction and litigation items, and other company adjustments rather than expenses of a separately reported segment.

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Existing state gaming licenses and suitability approvals | Whole company—the sole segment | Regulatory and reimbursement standing | Retained legal demand and avoided re-entry delay in licensed sportsbook/iGaming jurisdictions | Issued licenses, completed suitability reviews, compliance systems, and contracted market access already exist; an unlicensed entrant cannot legally take wagers | Revocation/nonrenewal, loss of market-access partner, rule change to open direct access, or federal/state displacement | **Structural**, but attacked by regulation, license challenge, and prediction-market substitution |
| National fixed-cost platform scale | Whole company | Efficient scale and entry deterrence | Lower technology, compliance, data, media, and corporate cost per payer/wager than a subscale entrant; greater ability to absorb promotion and sports-outcome volatility | One platform across roughly four million 2025 MUPs, a broad licensed footprint, and billions of cumulative technology/marketing/compliance expenditure; 2021–2025 cost ratios demonstrate scale effects | A deep-pocketed entrant reaches comparable volume, regulation fragments the platform, or prediction/open infrastructure sharply lowers entry cost | **Structural**, with erosion through rival entry, imitation, and technology change; FanDuel already matches the scale |
| Accumulated first-party wagering, identity, fraud, and response data | Whole company | Proprietary data and evidence base | Lower prospective acquisition/fraud/risk cost and more retained demand through personalization and cross-sell | A decade of customer-level transaction and response history in the common account system cannot be purchased or recreated immediately by a new entrant | Customer migration, data portability, privacy restrictions, limits on personalized/VIP targeting, or rivals accumulating comparable histories | **Structural**, but the economic benefit is not separately quantified and is attacked by rival data scale, regulation, and responsible-gaming litigation |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| DraftKings brand | No measured price premium or independently established preference; customer complaints and multihoming weaken a trust-lock-in claim | Customer acquisition, retention, and reputational-risk assumptions |
| Shared wallet/account | Convenient product merit, but customers can hold multiple apps and balances | Cross-sell and retention assumptions |
| DKeX/Railbird DCM status | Regulatory permission is current, but numerous rivals can obtain DCM access and state-law conflict remains unresolved | Prediction-market legal access and execution risk |
| Prediction volume, management’s take-rate claim, and “number-three exchange” claim | Result/head start, not a demonstrated exclusionary mechanism; data are management-selected and very recent | Evidence for the prediction-market open question |
| Patents, proprietary technology, and trade secrets generally | No identified DraftKings-owned issued right was shown to produce an economically measured benefit rivals cannot design around; DraftKings is itself defending patent claims | Product capability and intellectual-property litigation risk |
| ESPN, league relationships, official data, AWS, app stores, payment processors, and game studios | Contractual/support inputs competitors can also obtain; several suppliers possess bargaining power | Direct costs, supplier concentration, distribution, and outage risk |
| Product speed, same-game parlays, in-house games, personalization, and reported hold | Product merit rivals can imitate unless protected by data/scale already classified above | Revenue, hold, retention, and margin assumptions |
| Revenue growth, MUPs, market share, installed users, and improving margins | Results mistaken for causes; only the underlying scale and data mechanisms qualify | Evidence that tests the scale/data moats |
| Large legal gaming opportunity | Market opportunity attracts entrants rather than excluding them | Industry demand and competitive intensity |
| Management, culture, product expertise, R&D, and capital spending | Capability claims without an evidenced result rivals lack | Execution risk and operating-cost assumptions |
| Cash balance and unused revolver | Funding cushion; large rivals also have capital access | Liquidity, financing, and survival risk |
| Sportsbook/iGaming/lottery breadth | Diversification cushions volatility but does not prevent rivalry | Revenue mix and risk |
| DFS first-mover history | A head start; only accumulated data and present scale constitute current barriers | Data/scale evidence |
| Buybacks and low physical capex | Capital-allocation choices/results, not competitive barriers | Per-share dilution, reinvestment, and owner cash |
| 2026–2027 prediction guidance | Contingent and unproven | Evidence to test, not a moat or selected forecast |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What are prediction-market cohort economics after promotions, market-making capital, clearing, tax, legal, and cannibalization costs? | Management claims 1.6 million customers, an approximately 20-month payback, 11.1% take rate, and rapid volume, while guiding to $650–$700 million of 2026 adjusted-EBITDA investment and immaterial net revenue after promotions. [S5–S6] | Audited cohort retention, gross profit, CAC, maker capital, chargebacks, fully loaded cash flow, and sportsbook/iGaming cannibalization |
| Can sports event contracts remain federally available despite state gaming and tribal enforcement? | CFTC designated Railbird, but DCM access is nonexclusive; Nevada and Massachusetts decisions challenge federal preemption, and DraftKings faces direct prediction litigation. [S1, S9–S12] | Final appellate judgments, any Supreme Court ruling, definitive CFTC rulemaking, and resolved state/tribal cases against DraftKings |
| What do mature-state sportsbook and iGaming cohorts earn? | Consolidated margins improved, but DraftKings does not disclose state-level revenue, promotion, support, CAC, retention, or invested capital. [S2] | State-cohort contribution profit and cash return after promotions, allocated technology, compliance, SBC, software, and market-access capital |
| Is recent sports hold durable or primarily product mix, promotions, and favorable outcomes? | 2025 sportsbook net revenue margin was approximately 7.1%; 9M2026 Sports revenue/volume was approximately 6.7%, with known quarter-to-quarter outcome volatility. [S2, S5] | Multi-year gross and net hold by sport/bet type, separately showing promotions and customer-friendly/adverse outcomes |
| Will iGaming access expand without tax rates absorbing the economics? | DraftKings operated iGaming in five states representing about 11% of the U.S. population; gaming taxes consumed 34.86% of 2025 revenue and 36.42% of 9M2026 revenue. [S1–S2, S5] | Enacted state laws, final license awards, statutory tax rates, and mature-state post-tax contribution margins |
| Did Jackpocket, Simplebet, and Railbird earn acceptable returns on purchase price and subsequent investment? | Consideration and goodwill are disclosed, but separate acquired-business results are not practicably reported. [S2] | Audited acquired revenue, gross profit, owner cash, incremental reinvestment, contingent payments, and any impairment |
| What is the aggregate responsible-gaming, promotion, privacy, and patent exposure? | Fourteen product-liability cases plus promotion, municipal, patent, and regulatory matters are pending; no reliable aggregate loss range is disclosed. [S1] | Class-certification rulings, final judgments or settlements, regulatory remedies, insurance recovery, and disclosure of probable ranges |
| Can repurchases produce net per-share contraction? | $773.818 million repurchased approximately 22.642 million shares, but Class A shares outstanding still rose because awards and acquisition equity exceeded retirements. [S1–S2] | Net diluted share count after future grants, vesting, option exercise, acquisition consideration, and convert treatment |
| Which adjusted costs should be normalized? | Transaction, litigation, advocacy, remeasurement, and other categories recur; TTM acquired-intangible amortization was $149.0 million and is not a one-off. [S1–S3] | Multi-year after-tax cash separation of terminated matters from continuing legal, advocacy, acquisition, and intangible-replacement costs |
| How replaceable are AWS, sports data, payments, geolocation, and market-access partners? | The filings identify concentration and termination risks but do not disclose complete vendor economics or tested migration times. [S2] | Contract expiries, cost shares, alternate-provider capacity, disaster-recovery evidence, and completed migration tests |