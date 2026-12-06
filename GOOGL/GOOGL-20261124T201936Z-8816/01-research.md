# Alphabet Inc. (GOOGL) — Research

**Valuation date:** November 24, 2026, read from PowerShell in America/Chicago.  
**Security:** Alphabet Inc. Class A common stock, ticker **GOOGL**, listed on the Nasdaq Global Select Market. Each Class A share has one vote. Class B has ten votes; Class C, traded as GOOG, generally has no vote. The three common classes have the same dividend and liquidation rights. ([Alphabet 2025 Form 10-K, cover and Note 11, pp. 78–79](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), retrieved 2026-11-24.)

Figures are in US dollars and billions unless stated otherwise.

- **Sourced** means reported directly by Alphabet, a regulator, or the cited primary survey.
- **Derived** means calculated from sourced figures.
- **Judgment** means an analytical classification or interpretation.
- The trailing twelve months, or **TTM**, are the twelve months ended September 30, 2026, calculated as FY2025 plus nine months 2026 less nine months 2025.
- The calculations are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261124T201936Z-8816/workings/01-research-baseline.ps1). It uses decimal arithmetic and passed the required known-value check.

## Research conclusion

Alphabet remains economically led by Google advertising, particularly Search, but its reported 2026 financial profile is being changed by three developments that must not be conflated:

1. Google Cloud has grown rapidly, but 2026 revenue now includes TPU system sales in addition to recurring consumption and subscription revenue.
2. Investment in technical infrastructure has increased far faster than operating cash flow, while Alphabet has entered unusually large supply, energy, content, lease, guarantee and equity-funding commitments.
3. TTM net income is not representative of operating earning power because it contains $129.6 billion of equity-security gains, predominantly unrealized.

The current facts therefore support separate analysis of:

- core operating income rather than consolidated net income;
- recurring Cloud services versus TPU hardware;
- maintenance and growth capital expenditure;
- investment-portfolio value and tax leakage;
- common-share dilution from employee awards, the ATM program, and mandatory convertible preferred stock; and
- the economic effects of court-ordered search, ad-tech and Play remedies.

The strongest barriers visible today are Search’s data/scale and distribution position, YouTube’s creator-audience network, and the installed ecosystems around Android, Chrome, Play and Google’s advertising tools. Court findings also establish that parts of these positions were maintained through unlawful exclusionary conduct. The barriers are real, but several are now outcome-dependent because remedies directly require data sharing, syndication, interoperability, portability and less restrictive distribution.

## Financial baseline and cash generation

### TTM bridge

TTM revenue was **$471.1 billion**, operating income **$157.0 billion**, and net income **$235.7 billion**, all derived. TTM operating cash flow was **$179.6 billion**, but capital expenditure was **$159.8 billion**, leaving only **$19.7 billion** of CFO less capex. After **$34.3 billion** of acquisition and intangible-asset payments, that measure was negative **$14.5 billion**. These are not forecasts; they describe the period ending September 2026. ([2025 10-K, Item 8, pp. 49 and 52](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm); [Q3 2026 10-Q, Item 1, pp. 5 and 9](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved 2026-11-24.)

The cash figures require several qualifications:

- Alphabet’s 2025 tax cash flow benefited from immediate domestic research-expense deductions and accelerated depreciation enacted in July 2025. This raises cash flow relative to otherwise comparable tax rules without raising operating income.
- Capital expenditure is cash paid for property and equipment, not total asset additions. Accrued property-and-equipment purchases were $21.4 billion at September 30, 2026.
- Acquisition cash is presented separately because it buys businesses and intangible assets rather than being recurring operating expenditure.
- SBC is an economic cost even where it is added back in the cash-flow statement. The cash-flow add-back differs from total SBC expense because some awards are liability- or cash-settled.

### Working capital

Operating working-capital investment is derived from Alphabet’s cash-flow changes in accounts receivable, inventory where separately disclosed, other operating assets, accounts payable, accrued operating liabilities, accrued revenue share where separately disclosed, and deferred revenue. Income taxes are excluded.

The derived investments were:

- 2023: **$4.368 billion**
- 2024: **$5.988 billion**
- 2025: **negative $3.844 billion**, meaning a cash release
- Nine months 2025: **$0.797 billion**
- Nine months 2026: **$35.132 billion**
- TTM: **$30.491 billion**

The large 2026 investment principally reflects accounts receivable, inventory and other assets. Alphabet’s annual cash-flow statement did not separately identify inventory in 2023–2025, so it is included within other assets for those years. ([2025 10-K, consolidated cash flows, p. 52](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm); [Q3 2026 10-Q, consolidated cash flows, p. 9](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved 2026-11-24.)

### Reinvestment

TTM reinvestment included:

- **$159.804 billion** of capex, derived;
- **$34.270 billion** of acquisitions and purchased intangibles, derived;
- **$30.491 billion** of operating working-capital investment, derived;
- **$74.463 billion** of expensed R&D, derived; and
- approximately **$33.1 billion** of total SBC expense, derived from rounded disclosures.

R&D is already an operating expense and includes some depreciation and SBC, so it must not be added mechanically to capex or cash costs. Alphabet expenses externally marketed software development until technological feasibility and said both qualifying product-development costs and capitalized internal-use software costs were immaterial in 2023–2025. ([2025 10-K, Note 1, p. 55, and Item 7, pp. 34–35](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), retrieved 2026-11-24.)

The two principal 2026 acquisitions were:

- **Wiz:** $29.467 billion purchase price, including $8.3 billion of identifiable intangibles and $22.705 billion of goodwill, assigned to Google Cloud.
- **Intersect:** $5.868 billion, including $5.129 billion of property and equipment, $2.174 billion of goodwill and $1.214 billion of assumed debt.

Wiz expands multicloud cybersecurity; Intersect supplies renewable-energy and data-center development capability. ([Q3 2026 10-Q, Note 8, pp. 29–31](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved 2026-11-24.)

### D&A limitation

Alphabet’s annual cash-flow statement separately reports property-and-equipment depreciation, but its 2025 10-K does not separately report intangible amortization. The comparable annual figures in the baseline are therefore depreciation floors, not complete D&A.

For the TTM period:

- PPE depreciation was **$27.995 billion**, derived.
- Nine-month 2026 intangible amortization was **$0.920 billion**, sourced.
- TTM D&A was therefore **at least $28.915 billion plus undisclosed Q4 2025 intangible amortization**.

([Q3 2026 10-Q, consolidated cash flows p. 9 and Note 9 pp. 31–32](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved 2026-11-24.)

## Earnings normalization

The principal non-comparable items are:

- **Equity-security gains:** TTM gains were **$129.584 billion**, derived from $24.080 billion in FY2025, $21.778 billion in nine months 2025 and $127.282 billion in nine months 2026. These gains explain most of the gap between TTM operating and net income and were predominantly unrealized. Subtracting them directly from net income would be incomplete because associated taxes and other non-operating items must also be adjusted. Core earning power should begin with operating income. ([2025 10-K, Note 3 pp. 63–64](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm); [Q3 2026 10-Q, Note 3 pp. 18–19](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved 2026-11-24.)
- **PriceRunner:** Alphabet accrued $2.1 billion in Q2 2026: $1.5 billion in Google Services operating expense and $581 million in non-operating expense. It has appealed. ([Q2 2026 10-Q, Note 10 pp. 31–33 and Item 2 p. 46](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000071/goog-20260630.htm), retrieved 2026-11-24.)
- **EU Digital Markets Act:** Alphabet recorded a $1.0 billion Q3 2026 operating charge for €430 million and €460 million Play and Search fines. Appeals remain pending.
- **2025 EC ad-tech fine:** The $3.5 billion operating charge was recorded in Q3 2025 and is therefore outside the current TTM period.
- **Waymo valuation-based compensation:** FY2025 included a $2.1 billion Q4 employee-compensation charge, primarily in R&D. It is inside the current TTM period. Treating it as entirely non-economic would ignore compensation and dilution, even if its valuation-driven size is non-recurring.

A purely mechanical add-back of the $1.5 billion PriceRunner operating charge and $1.0 billion DMA charge produces **$159.476 billion** of TTM operating income. This is a judgmental normalization, not a claim that legal costs are economically irrelevant: repeated competition and privacy cases make some continuing legal cost structural.

## Capital structure, liquidity and shares

### Debt

At September 30, 2026, long-term debt had a reported face value of **$127.485 billion**. Carrying value was **$125.102 billion** long-term plus a **$1.016 billion** current portion, or approximately **$126.118 billion** in total. Alphabet had no commercial paper outstanding and no revolver borrowings. ([Q3 2026 10-Q, Note 6 pp. 26–27](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved 2026-11-24.)

| Issue group at September 30, 2026 | Reported amount | Contractual maturities | Coupon range |
|---|---:|---|---|
| 2020 USD notes | $9.000bn | 2027–2060 | 0.80%–2.25% |
| 2025 USD notes | $22.500bn | 2028–2075 | 3.88%–5.70% |
| 2025 euro notes, translated | $15.057bn | 2028–2064 | 2.38%–4.38% |
| 2026 USD notes | $45.000bn | 2028–2066 | 3.70%–6.50% |
| 2026 sterling notes, translated | $7.287bn | 2029–2126 | 4.13%–6.13% |
| 2026 Swiss-franc notes, translated | $3.671bn | 2029–2051 | 0.43%–1.87% |
| 2026 euro notes, translated | $10.228bn | 2030–2063 | 3.20%–4.80% |
| 2026 Canadian-dollar notes, translated | $6.001bn | 2031–2056 | 3.65%–5.00% |
| 2026 yen notes, translated | $3.659bn | 2029–2066 | 1.97%–4.60% |
| 2026 Australian-dollar notes, translated | $3.861bn | 2029–2046 | 5.20%–6.90% |
| Other long-term debt | $1.221bn | Various | Various |

Two post-quarter financings must be added to, but cannot be directly reconciled with, that September balance:

- Waymo entered a **$5.0 billion** senior secured term loan due October 2032 at term SOFR plus 5.25%. It is secured by Waymo assets and is not guaranteed by Alphabet.
- Alphabet issued **€6.0 billion** of senior unsecured notes on November 5, 2026: €1.5 billion due 2028, €1.25 billion due 2030, and €0.75 billion, €0.75 billion, €0.75 billion and €1.0 billion due 2032, 2035, 2039 and 2045. No USD conversion is made because valuation-date FX was not supplied. ([Alphabet November 5, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1652044/000119312526449835/d174184d8k.htm), retrieved 2026-11-24.)

September liquidity included **$265.1 billion** of cash, cash equivalents and marketable securities plus **$135.2 billion** of non-marketable securities. The latter is concentrated: Alphabet said the measurement-alternative portfolio primarily consisted of one private company. That portfolio should be valued separately from operations and reduced for taxes, liquidity restrictions and concentration risk rather than treated as cash. ([Q3 2026 10-Q, Note 3 pp. 18–19 and Item 2 p. 54](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved 2026-11-24.)

### Contractual commitments

At September 30 Alphabet disclosed:

- **$924.4 billion** of material purchase commitments, including **$802.1 billion** of multi-year technical-infrastructure, inventory, energy take-or-pay and content commitments;
- **$213.4 billion** of the $924.4 billion due within twelve months;
- **$130.5 billion** of payments for leases not yet commenced;
- **$21.9 billion** of future equity-investment funding; and
- **$22.8 billion** of financial guarantees.

The $802.1 billion is not equivalent to a balance-sheet liability: it reflects contractual maximum pricing and volumes, and some contracts permit partial volume reductions. Most payments are scheduled through 2031. Nevertheless, the size and rigidity of the commitments make utilization, customer demand and technology obsolescence central valuation questions. ([Q3 2026 10-Q, Note 10 pp. 32–33 and Item 2 pp. 56–57](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved 2026-11-24.)

### Share count and dilution

As of October 21, 2026, Alphabet had:

- 5.888 billion Class A shares;
- 0.827 billion Class B shares; and
- 5.579 billion Class C shares;

or **12.294 billion actual common shares**, derived. Q3’s diluted weighted-average count was **12.368 billion**. The latter is the better immediately available earnings denominator but is not a point-in-time fully diluted count. ([Q3 2026 10-Q, cover and Note 12](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved 2026-11-24.)

Additional dilution sources are:

- **284 million** unvested RSUs and PSUs, with $61.8 billion of unrecognized expense over 2.8 years. The full 284 million should not simply be added because the diluted count already includes the treasury-stock-method effect of in-the-money awards.
- A remaining **$27.6 billion** ATM authorization.
- Mandatory convertible preferred stock issued for $19.0 billion of net proceeds, paying a cumulative 6.25% dividend and converting by May 2029. Applying the contractual conversion rates to the 385 million depositary shares produces a gross range of approximately **43.563 million to 54.458 million common shares**, derived. Capped calls were purchased to reduce dilution, so net dilution depends on stock prices and settlement.
- Common dividends may be paid on all three common classes; preferred dividends can be paid in cash or stock.

([Q3 2026 10-Q, Notes 11–13 pp. 35–40](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved 2026-11-24.)

## How the business works

### Google Services

Google Services includes Search, YouTube, Google Network advertising, Android, Chrome, Maps, Play, consumer subscriptions and devices.

2025 revenue composition was:

| Product | 2025 revenue | 2024 revenue | Revenue mechanism |
|---|---:|---:|---|
| Google Search & other | $224.532bn | $198.084bn | Primarily auction-priced advertising on Search, Maps, Gmail, Play and other Google properties |
| YouTube advertising | $40.367bn | $36.147bn | Brand and direct-response advertising on YouTube |
| Google Network | $29.792bn | $30.359bn | Ads served through AdSense, AdMob and Google Ad Manager, with substantial revenue sharing |
| Subscriptions, platforms and devices | $48.030bn | $40.340bn | YouTube and Google One subscriptions; Play service fees; Pixel and other device sales |
| Google Services | $342.721bn | $304.930bn | Total above |

([2025 10-K, Item 7 pp. 32–34 and Note 2 pp. 59–60](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), retrieved 2026-11-24.)

The observable revenue drivers are:

- **Search:** paid-click volume and cost per click. In Q3 2026, paid clicks rose 8% and cost per click rose 4% year over year. For nine months, they rose 11% and 4%. Alphabet attributes changes to query usage, advertiser spending, formats, device and geography mix, and product changes.
- **Google Network:** impressions and cost per impression. Q3 impressions fell 14%, while cost per impression rose 14%; the nine-month changes were negative 11% and positive 11%. Nine-month Network revenue declined because lower AdSense revenue more than offset AdMob growth.
- **YouTube advertising:** advertiser spending on brand and direct-response campaigns.
- **Subscriptions/platforms/devices:** subscriber count and usage, Play transactions, device volume and product timing.

([Q3 2026 10-Q, Item 2 pp. 44–50](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved 2026-11-24.)

The best disclosed unit-cost measure is TAC. It includes amounts paid to browser providers, carriers, OEMs and software developers for search access points, and revenue share paid to Network publishers. Q3 2026’s aggregate TAC rate was 20.0% of Google advertising revenue versus 20.1% a year earlier. Network TAC is substantially higher than Search TAC because most Network advertiser revenue is paid to publishers. Alphabet does not disclose absolute CPC, advertiser acquisition cost, user ARPU, YouTube subscriber economics, or product-level margins.

Google Services earned $139.404 billion of 2025 operating income, a **40.7% derived segment margin**, but that margin combines businesses with substantially different economics.

### Google Cloud

Google Cloud sells:

- consumption-based and subscription infrastructure and platform services through GCP;
- Vertex AI, Gemini Enterprise, enterprise AI infrastructure, cybersecurity, data and analytics;
- Workspace subscriptions; and
- TPU systems comprising hardware, software, installation, support and warranties.

Cloud services recognize revenue as usage occurs or ratably over subscriptions. TPU-system hardware and software are generally recognized on transfer, while services are recognized over time. Some contracts give customers preset-price put rights requiring Alphabet to repurchase systems; maximum potential payments were $6.6 billion at September 30, although Alphabet recorded an immaterial fair value for the guarantee. ([Q3 2026 10-Q, Note 1 pp. 10–11 and Note 10 p. 33](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved 2026-11-24.)

Cloud revenue and operating income were:

- FY2025: **$58.705 billion** revenue and **$13.910 billion** operating income, a derived 23.7% margin.
- Nine months 2026: **$75.505 billion** revenue and **$26.533 billion** operating income, versus $41.041 billion and $8.597 billion a year earlier.
- Q3 2026: **$30.709 billion** revenue and **$11.121 billion** operating income.

Alphabet began recognizing TPU-system sales in Q2 2026 and said GCP infrastructure/platform services and TPU sales drove Q3 growth. It does not disclose the revenue, gross margin, customer concentration or working-capital contribution of TPU hardware separately. That omission prevents a clean recurring-revenue or unit-economic assessment.

Revenue backlog was **$567.7 billion** at September 30, including **$560.8 billion** for Cloud. Management expected just over 55% to be recognized within 24 months. Important limitations are:

- Alphabet changed the definition in Q1 2026 to include contracts originally expected to last one year or less, so the figure is not comparable with the prior definition.
- Revenue timing depends on customer utilization and Alphabet’s delivery.
- $16.8 billion relates to Crux AI, an unconsolidated related-party joint venture.

([Q3 2026 10-Q, Note 2 pp. 12–13](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved 2026-11-24.)

### Other Bets

Other Bets currently earns revenue principally from Waymo autonomous transportation and GFiber internet services. It produced $1.537 billion of 2025 revenue and a $7.515 billion operating loss. Nine-month 2026 revenue was $1.165 billion and the loss $5.946 billion.

Alphabet agreed to contribute GFiber to a new entity in return for $1.5 billion cash, a $2.0 billion note and a 49.99% interest. The transaction had not closed at the Q3 filing. Alphabet moved $7.1 billion of GFiber property and equipment to held-for-sale assets and ceased depreciation.

Waymo’s valuation must remain separate from the mature businesses because Alphabet does not disclose rides, revenue per ride, utilization, city-level profitability or standalone capex. The October 2026 secured loan also creates subsidiary-level leverage without an Alphabet guarantee.

### Alphabet-level activities

These are costs not allocated to the segments, principally shared advanced-AI research, frontier-model development and corporate initiatives. They produced a **$16.760 billion** 2025 operating loss and **$18.835 billion** nine-month 2026 loss.

This allocation matters: segment Cloud and Services profitability does not bear all central AI development costs. Assigning those costs among the businesses is a modeling judgment, not a disclosed fact.

## Customers, suppliers and industry position

### Customers

The economic customers differ from the users:

- advertisers pay for Search, YouTube and Network access;
- publishers supply Network inventory and receive revenue share;
- consumers pay for subscriptions, apps, in-app purchases and devices;
- enterprises pay for Cloud consumption, subscriptions and TPU systems;
- riders and internet subscribers pay Other Bets.

No individual customer or affiliated customer group accounted for more than 10% of revenue in 2023–2025. Alphabet does not disclose 2026 Cloud customer concentration or TPU customer concentration. ([2025 10-K, Note 2 p. 60](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), retrieved 2026-11-24.)

### Suppliers and capacity

Alphabet depends on contract manufacturers for devices, servers and networking equipment. Some components have one or limited sources; specialized AI-chip and infrastructure supply comes from a small number of qualified suppliers. The company also identifies power, water and land as constraints on infrastructure growth. This dependence is partly offset by custom TPU design and Alphabet’s purchasing scale, but custom silicon still depends on fabrication, packaging, memory, power and data-center supply. ([2025 10-K, Item 1A pp. 11–12](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), retrieved 2026-11-24.)

The long-term commitments can secure capacity but are not automatically a moat. They become advantageous only if they secure scarce supply at better economics than competitors while utilization remains high. Otherwise, they are fixed-cost and obsolescence risks.

### Digital advertising industry

The IAB/PwC survey reported 2025 US internet advertising revenue of **$294.6 billion**, up 13.9%. Search was **$114.2 billion**, up 11.0%; digital video was **$78.0 billion**, up 25.4%; social-media advertising was **$117.7 billion**, up 32.6%; and programmatic advertising excluding search was **$162.4 billion**, up 20.5%. Format, social and programmatic figures overlap and should not be summed. The survey uses company submissions and public data but is not audited or assured. ([IAB/PwC, *Internet Advertising Revenue Report: Full-year 2025 results*, pp. 4, 10–11, 21–25, 31 and 35](https://www.iab.com/wp-content/uploads/2026/04/IAB_PwC_Internet_Ad_Revenue_Report_Full_Year_2025_April_2026.pdf), retrieved 2026-11-24.)

Alphabet’s $294.691 billion of 2025 Google advertising revenue is global and uses Alphabet’s gross/net presentation policies. It cannot be compared directly with the survey’s US market total.

In the search antitrust record, the district court found Google had an 89.2% US general-search share, rising to 94.9% on mobile, and identified capital requirements, distribution control and brand as entry barriers. The record also found Google received nine times as many daily queries as its rivals combined, which produced a data and quality advantage. Those percentages relate to the liability record rather than a verified November 2026 market share. ([DOJ and plaintiff states, *Final Response Brief and Opening Brief on Cross-Appeal*, pp. 18–19 and 55–56](https://www.justice.gov/atr/media/1454586/dl), retrieved 2026-11-24.)

A comparable primary-source global Cloud market-size figure could not be established. Vendor disclosures use inconsistent segment boundaries and mix infrastructure, platform, applications and hardware. Alphabet’s own revenue, backlog, margins and contract mix are therefore more reliable for this stage than a fabricated market-share comparison.

## Management and governance

Sundar Pichai has been Alphabet CEO since December 2019 and Google CEO since 2015. John Hennessy is the independent, non-executive chair. The ten-member board has five standing committees: Audit; Risk and Compliance; Compensation; Governance; and Executive. The dedicated Risk and Compliance Committee was created in October 2025. The key oversight committees are composed of independent directors. ([Alphabet 2026 Proxy Statement, pp. 3, 6, 24–27](https://www.sec.gov/Archives/edgar/data/1652044/000130817926000342/goog2025_courtesy-pdf.pdf), retrieved 2026-11-24.)

The counterweight is founder voting control. At April 6, 2026, Larry Page and Sergey Brin held 46.5% and 42.9% of Class B respectively and together controlled approximately 52.7% of voting power. Minority shareholders therefore have limited practical influence over directors and major transactions. ([2026 Proxy, p. 35](https://www.sec.gov/Archives/edgar/data/1652044/000130817926000342/goog2025_courtesy-pdf.pdf), retrieved 2026-11-24.)

Capital allocation changed sharply in 2026:

- 2025 common-stock repurchases were $45.4 billion.
- There were no repurchases in the first nine months of 2026.
- Alphabet issued $30.5 billion of public/private common equity, $19.0 billion of mandatory convertible preferred stock, $12.4 billion of ATM common equity and substantial new debt.
- The proceeds accompanied $132.0 billion of nine-month capex and the Wiz and Intersect acquisitions.
- $69.5 billion of buyback authorization remained at September 30.

These are sourced facts, not a judgment that the financing choice was beneficial or harmful.

## Legal and regulatory position

### Search

The December 2025 final judgment prohibits several forms of exclusive distribution, limits conditions tying Google applications together, requires access to certain search-index and user-interaction data, and requires search and search-text-ad syndication for eligible competitors. A technical committee oversees implementation.

The judgment did not order Chrome divestiture or an absolute ban on distribution payments. Google appealed in January 2026; the DOJ and states cross-appealed in February, including the absence of a broader payment ban. Implementation was active, with the DOJ case docket showing continuing compliance and syndication proceedings through October 2026. ([DOJ, *Final Judgment: U.S. and Plaintiff States v. Google LLC*, Sections III–VIII, pp. 2–30](https://www.justice.gov/atr/media/1421546/dl); [DOJ case docket](https://www.justice.gov/atr/case/us-and-plaintiff-states-v-google-llc), retrieved 2026-11-24.)

The cash-flow consequences could arise through distribution payments, default placement, query volume, data-sharing costs, syndication economics and competitors’ improved search quality. None is yet quantified in Alphabet’s filings.

### Advertising technology

The April 2025 liability decision was mixed: the court rejected claims against advertiser tools and the DoubleClick/AdMeld acquisitions but found unlawful exclusion involving publisher tools. In September 2026 the court denied requested divestitures and instead ordered behavioral relief, including:

- integrations between Google tools, Prebid and rival publisher servers;
- publisher data access and export;
- non-discriminatory AdWords bidding;
- limits on self-preferencing; and
- a monitor and technical committee for six years.

A final judgment had not yet been entered when Alphabet filed Q3, and Alphabet indicated that it planned to appeal the adverse liability decision and might appeal remedies. The Texas state case remained pending. ([DOJ, *Department of Justice Again Wins Substantial Relief Against Google*, remedies bullet points](https://www.justice.gov/opa/pr/department-justice-again-wins-substantial-relief-against-google); [Q3 2026 10-Q, Note 10 pp. 33–34](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved 2026-11-24.)

### Play, Android and European regulation

- Google implemented the Epic/Play remedies in October 2025. Google and Epic withdrew a proposed modified injunction in July 2026, so Google reported that it was complying with the October 2024 order.
- The 2018 European Android case became final in July 2026; Alphabet paid a previously accrued $5.2 billion fine and interest.
- Alphabet appealed the 2026 DMA Play and Search fines.
- Other privacy, competition and private-damages cases remain pending. Alphabet had **$13.8 billion** of accrued legal and regulatory fines and settlements at September 30, but said losses in several structural and private cases could not be estimated.

([Q3 2026 10-Q, Note 10 pp. 33–35 and Item 2 p. 56](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), retrieved 2026-11-24.)

## Moat assessment

The following are not counted as moats by themselves: Alphabet’s cash balance, past market share, spending level, absolute R&D budget, current backlog, or the size of its infrastructure commitments.

No positive legal or regulatory moat was identified. The current legal position is a net constraint because remedies are designed to reduce distribution, data and interoperability barriers.

The remaining barriers are assessed in the final moat table. Search’s barrier is strongly supported by a court record, but that same record and the resulting remedies make durability outcome-dependent. YouTube is the clearest candidate for a structural moat because its accumulated creator catalogue, audience, advertiser demand and monetization tools reinforce one another independently of Search defaults. Cloud and frontier AI have credible but not yet proven durable barriers: large investment or a strong product is insufficient unless it produces sustained switching costs, superior economics or scarce know-how.

## Limitations and evidence disagreements

- The Q3 2026 statements are unaudited; all TTM figures are derived.
- Complete annual and TTM intangible amortization is unavailable.
- Cloud services, Workspace and TPU system sales are not separately quantified.
- Segment capex, working capital and invested capital are not disclosed.
- Search market shares are historical court findings, not current independently verified shares.
- The IAB/PwC advertising survey is US-only, unaudited and not directly comparable with Alphabet’s global revenue.
- Backlog’s definition changed in Q1 2026.
- Purchase commitments are disclosed at maximum contractual pricing and volumes; they are neither all non-cancellable nor all balance-sheet liabilities.
- The net dilution from mandatory preferred stock cannot be determined before conversion and capped-call settlement.
- Search and ad-tech appeals and detailed remedy implementation remain unresolved.
- Waymo unit economics and GFiber’s post-transaction accounting cannot be established from existing segment disclosure.
- Alphabet’s investment portfolio gains are volatile and concentrated, and the tax cost of realization is not disclosed security by security.

## Source register

All sources were retrieved November 24, 2026.

1. [Alphabet Inc., 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), filed February 5, 2026: cover; Item 1 pp. 4–9; Item 1A pp. 10–22; Item 7 pp. 28–39; Item 8 statements pp. 48–52; Notes 1–3 pp. 53–64; Notes 10–15 pp. 75–87.
2. [Alphabet Inc., Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), filed October 29, 2026: cover; Item 1 statements pp. 4–9; Notes 1–3 pp. 10–22; Notes 6–15 pp. 26–42; Item 2 pp. 44–58.
3. [Alphabet Inc., Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000071/goog-20260630.htm), filed July 23, 2026: Note 10 pp. 31–33; Item 2 pp. 45–47.
4. [Alphabet Inc., 2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/1652044/000130817926000342/goog2025_courtesy-pdf.pdf), filed April 24, 2026: pp. 3, 6, 24–27 and 35.
5. [Alphabet Inc., November 5, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1652044/000119312526449835/d174184d8k.htm): cover and Item 8.01.
6. [U.S. District Court/DOJ, *Final Judgment: U.S. and Plaintiff States v. Google LLC*](https://www.justice.gov/atr/media/1421546/dl), entered December 5, 2025: Sections III–VIII, pp. 2–30.
7. [DOJ and plaintiff states, *Final Response Brief and Opening Brief on Cross-Appeal*](https://www.justice.gov/atr/media/1454586/dl), filed October 21, 2026: merits pp. 18–19 and 55–56.
8. [DOJ, *Department of Justice Again Wins Substantial Relief Against Google*](https://www.justice.gov/opa/pr/department-justice-again-wins-substantial-relief-against-google), September 16, 2026: ordered-relief bullet points.
9. [IAB/PwC, *Internet Advertising Revenue Report: Full-year 2025 results*](https://www.iab.com/wp-content/uploads/2026/04/IAB_PwC_Internet_Ad_Revenue_Report_Full_Year_2025_April_2026.pdf), April 2026: pp. 4, 10–11, 21–25, 31 and 35.

## Baseline

| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |
|---|---:|---:|---:|---:|
| Period | 12 months ended Sep. 30, 2026 | FY2025 | FY2024 | FY2023 |
| Revenue | **$471.098bn D** | **$402.836bn S** | **$350.018bn S** | **$307.394bn S** |
| Operating income | **$156.976bn D** | **$129.039bn S** | **$112.390bn S** | **$84.293bn S** |
| Net income | **$235.694bn D** | **$132.170bn S** | **$100.118bn S** | **$73.795bn S** |
| PPE depreciation | **$27.995bn D** | **$21.136bn S** | **$15.311bn S** | **$11.946bn S** |
| D&A | **At least $28.915bn plus undisclosed Q4-25 amortization D** | **At least $21.136bn; amortization undisclosed** | **At least $15.311bn; amortization undisclosed** | **At least $11.946bn; amortization undisclosed** |
| Capital expenditure | **$159.804bn D** | **$91.447bn S** | **$52.535bn S** | **$32.251bn S** |
| Operating working-capital investment | **$30.491bn D** | **$(3.844)bn D** cash release | **$5.988bn D** | **$4.368bn D** |
| Total SBC expense | **≈$33.1bn D** | **$27.1bn S** | **$22.8bn S** | **$22.1bn S** |
| R&D expense | **$74.463bn D** | **$61.087bn S** | **$49.326bn S** | **$45.427bn S** |
| Acquisitions and purchased intangibles, net cash | **$34.270bn D** | **$1.592bn S** | **$2.931bn S** | **$0.495bn S** |
| Capitalized product/internal software | Not separately disclosed | **Not material S** | **Not material S** | **Not material S** |
| Operating cash flow | **$179.551bn D** | **$164.713bn S** | **$125.299bn S** | **$101.746bn S** |
| CFO less capex | **$19.747bn D** | **$73.266bn D** | **$72.764bn D** | **$69.495bn D** |
| CFO less capex and acquisitions/intangibles | **$(14.523)bn D** | **$71.674bn D** | **$69.833bn D** | **$69.000bn D** |
| Equity-security gains in net income | **$129.584bn D** | **$24.080bn S** | **$3.714bn S** | **$0.392bn S** |
| Mechanically legal-adjusted operating income | **$159.476bn J/D** | Not calculated | Not calculated | Not calculated |
| Debt | **$127.485bn face at Sep. 30, plus post-quarter €6bn Alphabet and $5bn Waymo debt S** | **$49.085bn face at Dec. 31 S** | Not presented here | Not presented here |
| Actual common shares | **12.294bn at Oct. 21, 2026 D** | 12.088bn at Dec. 31, 2025 S | 12.211bn S | 12.460bn S |
| Latest diluted weighted-average shares | **12.368bn for Q3 2026 S** | 12.219bn for FY2025 S | 12.447bn S | 12.630bn S |

## Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Google Services | Search, YouTube and Network ads; YouTube/Google One subscriptions; Play service fees; Pixel and other devices. Advertising earns by paid clicks, impressions and auctions; consumer products earn through subscriptions, transaction fees and product sales. | **$342.721bn S** | **$304.930bn S** | **$139.404bn S** |
| Google Cloud | Consumption and subscription GCP services, Workspace, cybersecurity and AI services, plus TPU systems and associated support. | **$58.705bn S** | **$43.229bn S** | **$13.910bn S** |
| Other Bets | Primarily Waymo autonomous transportation and GFiber internet services. | **$1.537bn S** | **$1.648bn S** | **$(7.515)bn S** |
| Hedging gains/(losses) | Revenue-level foreign-exchange hedging; not an operating segment. | **$(0.127)bn S** | **$0.211bn S** | Not allocated |
| Alphabet-level activities | No external segment revenue; primarily shared advanced-AI/frontier-model R&D and corporate initiatives. | **$0** | **$0** | **$(16.760)bn S** |
| Total | Consolidated Alphabet. | **$402.836bn S** | **$350.018bn S** | **$129.039bn S** |

## Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Search query-data, index and quality scale | Google Services | Cost and scale | Protects query volume, ad relevance, advertiser demand and monetization | The court record found far greater query volume than rivals, user data that improves ranking and long-tail results, high index/capital costs, brand and broad distribution | AI discovery materially replaces general search; mandatory data/syndication closes the quality gap; loss of defaults materially changes user choice; rival economics support comparable indexing | **Outcome-dependent J** |
| Search/Chrome/Android distribution ecosystem | Google Services | Strategic position | Protects search access, reduces user-acquisition friction and supports Play and other services | Installed browser/mobile ecosystem, OEM and developer relationships, app compatibility and integrated product distribution | Search judgment and DMA remedies make alternatives equally accessible; users switch defaults; alternative operating systems or AI agents bypass current access points | **Outcome-dependent J** |
| YouTube creator-audience-advertiser network | Google Services | Customer captivity | Protects differentiated video inventory, engagement, advertising and subscription revenue | Accumulated creator catalogue, audience, recommendations, monetization tools and advertiser demand reinforce one another | Creators and viewers successfully multi-home at scale; content costs or regulation impair monetization; a rival offers superior reach and creator economics | **Structural J**, though platform shifts remain a counterargument |
| Integrated advertising demand, publisher tools and measurement | Google Services | Strategic position | Protects auction liquidity, measurement utility and participation across advertisers and publishers | Combined demand, publisher inventory, data and workflow integration | Court-ordered interoperability, portability and non-discrimination make switching or multi-homing economical; publishers and advertisers adopt rival stacks | **Outcome-dependent J** |
| Cloud installed workloads and contracts | Google Cloud | Customer captivity | Protects consumption, subscriptions and cross-selling of infrastructure, AI, security and Workspace | Data gravity, migration cost, operational integration, multi-year contracts and security/workflow dependence | Multi-cloud tools reduce switching costs; customers shift in-house or to rivals; hardware-heavy contracts prove less sticky; backlog fails to convert economically | **Outcome-dependent J** |
| TPU, compiler, model and deployment know-how | Whole company | Scarce resources and know-how | Can protect compute cost/performance and improve products across Search, YouTube and Cloud | Proprietary silicon/software integration, accumulated engineering knowledge and feedback from large-scale deployment | Rival or open models match performance/economics; talent mobility erodes knowledge; supplier dependence prevents scale; committed infrastructure is poorly utilized | **Outcome-dependent J; provisional**, because spending and product quality alone are not moats |

## Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| Does AI change Search usage or merely change the interface through which Google monetizes queries? | Search revenue, paid clicks and CPC were still growing in Q3 2026, but court remedies mandate data sharing and syndication, and Alphabet does not disclose conventional-query versus AI-mode economics. | Query and revenue disclosure by modality; ads per query, CPC and TAC by experience; regulator or audited usage data; sustained revenue and margin evidence after remedy implementation. |
| How much of 2026 Cloud growth is recurring service consumption versus TPU hardware? | Cloud revenue reached $75.5bn in nine months, and Alphabet explicitly identifies both GCP and TPU systems as drivers. No mix or hardware margin is disclosed. | Separate services, Workspace and product revenue; gross margin and working capital by type; TPU contract concentration, return obligations and renewal data. |
| What economic value is embedded in the $567.7bn backlog? | $560.8bn is Cloud, but the definition changed in Q1 2026, utilization affects timing, and $16.8bn is a related-party contract. | Consistent-definition roll-forward; recognized revenue and margin; cancellation, utilization and pricing terms; customer concentration; related-party economics. |
| Will the infrastructure commitments earn returns above their financing and obsolescence costs? | $802.1bn of multi-year commitments is stated at maximum volumes/prices, alongside $130.5bn of uncommenced leases and sharply higher capex. | Capacity placed in service, utilization, segment invested capital, incremental gross profit, contract reductions, impairment or inventory write-downs, and commitment roll-forwards. |
| What is Search’s post-remedy distribution and TAC economics? | Exclusive arrangements are restricted, data/syndication remedies are being implemented, but a complete payment ban was not ordered and appeals continue. | Final appellate decisions; compliance reports; disclosed distribution payments, default share, TAC rate and search-query changes. |
| How much ad-tech economics survive interoperability and non-discrimination remedies? | Structural divestiture was denied, but Prebid integration, data portability, non-discriminatory bidding and monitoring were ordered. | Final judgment and appeals; take rates, publisher retention, auction win rates and ad-tech operating metrics after implementation. |
| What is the fully diluted share count? | 12.294bn actual common shares and 12.368bn Q3 diluted weighted-average shares; 284m unvested awards; $27.6bn ATM capacity; preferred gross conversion of roughly 43.6m–54.5m shares with capped-call offsets. | Future 10-Q/10-K share roll-forwards, ATM issuance, award vesting/forfeiture, preferred conversion price and capped-call settlement. |
| What are Waymo’s standalone economics and capital requirements? | Other Bets remains deeply loss-making; Waymo has a new $5bn secured loan, but rides, revenue per ride, utilization, city contribution and capex are undisclosed. | Standalone Waymo revenue, operating cash flow, capex, ride and utilization data, insurance/safety costs and subsidiary debt disclosures. |
| Will the GFiber transaction close on disclosed terms? | Alphabet expects $1.5bn cash, a $2.0bn note and a 49.99% retained interest; $7.1bn of assets are held for sale and depreciation has stopped. | Closing filing, final consideration, retained-interest valuation, debt allocation and post-close Other Bets recast. |
| What is sustainable net income excluding investment marks? | TTM net income includes $129.6bn of equity gains, primarily unrealized and concentrated in a small number of holdings. | Security-level cost, fair value, realized gains, tax basis and sale restrictions; future gains/losses; a valuation that separates operating assets from investments. |
| What is complete D&A and maintenance capex? | PPE depreciation is disclosed, but annual intangible amortization and segment/maintenance capex are not. | Full amortization disclosure, asset-age/useful-life data, replacement spending, segment capex and capacity/utilization disclosures. |