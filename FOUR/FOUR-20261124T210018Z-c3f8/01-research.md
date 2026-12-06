# Shift4 Payments, Inc. (NYSE: FOUR) — Research

**Valuation date:** November 24, 2026, read from the shell.  
**Financial cutoff:** September 30, 2026, except for later disclosed events through the valuation date.  
**Fiscal year-end:** December 31.

Notation:

- **[S]** directly sourced.
- **[D]** derived from sourced inputs using decimal arithmetic.
- **[J]** analytical judgment.
- Dollar amounts are USD millions unless otherwise stated.

The reproducible calculations, including the TTM roll-forward and dilution bridge, are in [01-research-baseline.ps1](/C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261124T210018Z-c3f8/workings/01-research-baseline.ps1). The script first verifies that decimal multiplication produces `100 × 1.10 × 1.10 = 121.00`.

## Security and reporting entity

Shift4 Payments, Inc. is a Delaware corporation. **FOUR denotes its Class A common stock, par value $0.0001, listed on the New York Stock Exchange.** Its Series A mandatory convertible preferred stock is separately listed as FOUR.PRA. At September 30, 2026, the company reported 74.864 million Class A shares, no Class B or C shares, and 10.253 million preferred shares; the cover reports 74.944 million common shares outstanding on October 31, 2026. [S] ([Shift4, Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), cover page and Consolidated Balance Sheets, filed November 5, 2026, retrieved November 24, 2026.)

The latest reported point-in-time basic count is therefore **74.944 million**, but no exact fully diluted count exists “today” because:

- Q3’s GAAP diluted weighted-average count of **78.214 million** is an average, not a point-in-time count.
- There were **2.897 million unvested awards** at September 30. Their GAAP incremental dilution depends on the share price and treasury-stock method.
- The preferred converts at 0.9780–1.2224 common shares per preferred share, implying **10.028–12.534 million** common shares [D], with mandatory conversion scheduled for May 1, 2028.
- The $633 million 2027 convertible notes correspond to 5.160 million underlying shares at their initial conversion rate [D], but principal is payable in cash and only conversion value above principal may be settled in shares. Incremental dilution therefore depends on the share price relative to the $122.66 initial conversion price.

A deliberately conservative gross-claims bridge—basic shares plus all unvested awards plus preferred conversion—is **87.869–90.375 million shares** [D], before any note dilution. It is not a GAAP diluted share count. ([Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), “Earnings Per Share,” “Stockholders’ Equity,” and debt conversion disclosures, retrieved November 24, 2026; [Shift4, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), 2027 convertible-note and preferred-stock terms, filed February 27, 2026, retrieved November 24, 2026.)

## Financial baseline and earnings quality

TTM figures are FY2025 plus the nine months ended September 2026 less the comparable nine months of 2025. The underlying fiscal-year figures are audited; interim figures are unaudited.

TTM revenue was **$4.924 billion**, operating income **$403 million**, consolidated net income **$129 million**, and operating cash flow **$642 million** [D]. The resulting operating margin was **8.18%** [D]. ([Shift4 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Consolidated Statements of Operations and Cash Flows; [Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), Consolidated Statements of Operations and Cash Flows; both retrieved November 24, 2026.)

These results require several cautions:

1. **Growth is materially acquisition-driven.** Shift4 bought Global Blue in July 2025 for $2.719 billion of cash consideration and Smartpay for $186 million. Global Blue alone brought $2.098 billion of identifiable intangibles and $1.083 billion of goodwill. Shift4’s acquisition pro formas put combined revenue at $4.468 billion for 2025 versus $4.180 billion reported, and $3.857 billion for 2024 versus $3.331 billion reported. [S] ([Shift4 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), “Business Combinations—Global Blue and Smartpay” and unaudited pro-forma table, retrieved November 24, 2026.)

2. **Amortization has become economically important.** FY2025 D&A was $432 million, of which $253 million was acquired-intangible amortization. These charges are noncash in the period, but the underlying merchant relationships and technology cost real acquisition capital and may require replacement spending. Treating all amortization as irrelevant would overstate sustainable economics. [J] ([Shift4 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), property, equipment and intangible-amortization footnotes, retrieved November 24, 2026.)

3. **FY2024 net income is not representative of operating earnings.** The company recorded a $296 million income-tax benefit despite a $1 million pretax loss, principally connected with releasing a valuation allowance. Management’s adjusted EBITDA reconciliation also excluded a $289 million tax-receivable-agreement remeasurement loss and a $67 million investment gain. [S] ([Shift4 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), Consolidated Statements of Operations, income-tax MD&A, and adjusted EBITDA reconciliation, retrieved November 24, 2026.)

4. **Management’s “one-off” adjustments recur.** Issuer-defined TTM EBITDA was **$934 million** and adjusted EBITDA **$1.132 billion**, a $198 million difference [D]. Acquisition, restructuring and integration costs contributed **$82 million** of the TTM adjustment [D], after $84 million in FY2025 and $39 million in FY2024. Given the acquisition-led strategy, these costs should not automatically be normalized to zero. [J] ([Shift4 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), non-GAAP reconciliation; [Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), non-GAAP reconciliation, retrieved November 24, 2026.)

5. **SBC is recurring and economically relevant.** Recognized TTM SBC was **$91 million** [D]. The FY2025 compensation footnote reports $66 million for FY2024, while the cash-flow statement reports $65 million; the baseline uses the more specific footnote and discloses the inconsistency.

6. **Reported acquisition cash flows can be misleading.** TTM acquisition outlay net of acquired cash computes to only **$135 million** [D] because the 2026 cash-flow statement shows a $42 million acquisition cash inflow. Bambora brought $185 million of merchant settlement cash, which Shift4 excludes from ordinary acquired cash in its purchase-price discussion and which is not freely deployable. ([Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), “Business Combinations—Bambora” and Consolidated Statements of Cash Flows, retrieved November 24, 2026.)

### Reinvestment

TTM reinvestment included:

- $150 million of leased equipment and property/equipment additions [D].
- $121 million of capitalized software [D].
- $76 million of capitalized customer-acquisition costs [D], classified in operating cash flow.
- $11 million of residual-commission buyouts [D].
- $28 million of core operating working-capital investment [D].

The working-capital measure includes accounts receivable, prepaid/current assets, accounts payable, accrued expenses and deferred revenue. It excludes merchant-settlement balances and separately presented capitalized customer-acquisition costs to avoid double counting. It is an analytical definition, not a company KPI.

Expensed R&D was only $6 million in FY2025, $4 million in FY2024 and $1 million in FY2023, but that does not capture the full product-development commitment because Shift4 capitalizes substantial software spending. [S]

## Debt, liquidity and senior claims

At September 30, 2026, debt principal was **$5.539 billion**:

| Instrument | Principal | Maturity | Reported terms |
|---|---:|---|---|
| 2027 convertible senior notes | $633m | August 1, 2027 | 0% coupon; 0.90% effective rate |
| Term loan | $1.990bn | July 3, 2032 | 6.35% effective rate |
| Senior notes | $1.650bn | August 15, 2032 | 6.75% coupon; 6.90% effective rate |
| Euro senior notes | $1.266bn equivalent | May 15, 2033 | 5.50% coupon; 5.55% effective rate |

Scheduled principal maturities were $5 million for the balance of 2026, $653 million in 2027, $20 million in each of 2028–2030, and $4.821 billion thereafter. Shift4 also reported $1.845 billion of future interest, including $306 million due within 12 months, and an undrawn $550 million revolver maturing in July 2031. [S] ([Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), debt footnote and “Liquidity and Capital Resources—Contractual Obligations,” retrieved November 24, 2026.)

Balance-sheet cash was $1.242 billion, implying **$4.297 billion of net debt** on a principal basis [D]. This calculation deliberately does not net the additional $396 million of settlement cash: Shift4 says these funds are held to settle merchant obligations, generally within days. Including settlement cash would produce $3.901 billion, but that is not an appropriate free-liquidity measure. ([Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), cash-flow reconciliation and “Liquidity and Capital Resources,” retrieved November 24, 2026.)

The preferred stock is not included in debt, but it represents approximately **$1.0 billion of liquidation preference** and carries a 6% dividend, with approximately $61 million due over the following year. [S]

### Post-balance-sheet acquisition

On the valuation date, Shift4 announced that it had completed its acquisition of Paramount Commerce, a Canadian pay-by-bank and account-to-account payments provider. The September 30 balance sheet and TTM cash flows therefore exclude its closing funding and purchase accounting. Previously disclosed terms were approximately $143 million of initial consideration plus up to $174 million contingent consideration, or $317 million maximum. Paramount participates in Interac e-Transfer and Canada’s Real-Time Rail and has exposure to gaming, sports betting, remittance and billing. [S] ([Shift4, “Shift4 Completes Acquisition of Paramount Commerce,”](https://investors.shift4.com/news-events/press-releases/detail/312/shift4-completes-acquisition-of-paramount-commerce) November 24, 2026, retrieved the same date; [Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), subsequent/pending acquisition disclosure, retrieved November 24, 2026.)

Consequently, actual valuation-date cash, debt and net debt cannot yet be established from filed financial statements. [J]

## How the business earns money

Shift4 reports one operating and reportable segment. It manages the business as a unified commerce and payments platform, but discloses three revenue streams.

### Payments-based revenue

Payments-based revenue was $3.471 billion in FY2025 and **$3.982 billion TTM** [S/D]. Shift4 provides:

- End-to-end merchant acquiring and payment processing.
- A proprietary gateway integrated with hundreds of software suites.
- SkyTab point-of-sale products for restaurants and hospitality.
- SkyTab Venue for stadiums, resorts, entertainment and other complex venues.
- Mobile, online, tokenization, fraud, analytics and omnichannel functions.

Revenue includes percentage-based and transaction charges, gateway fees and equipment-related economics. Shift4 presents much processing revenue gross of card-network and interchange-related fees because it controls pricing and bears merchant credit risk. Consequently, reported revenue is not equivalent to economic take rate.

Disclosed end-to-end payment volume was **$237 billion TTM**, versus $209 billion in FY2025 and $165 billion in FY2024 [D/S]. Revenue growth depends on merchant wins and losses, transaction count and value, mix of gateway-only versus end-to-end processing, vertical and geographic mix, and price. Management says migrating a gateway customer to end-to-end processing produces materially higher fees. Large enterprise merchants, however, ordinarily receive lower unit pricing. ([Shift4 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), “Business—Products and Services,” “Revenue,” and MD&A discussion of volume and pricing, retrieved November 24, 2026.)

### Tax Free Shopping

Tax Free Shopping, obtained principally through Global Blue, generated $255 million in FY2025 and **$483 million TTM** [S/D]. It facilitates VAT refunds for international travelers. The traveler receives the VAT amount less a commission; Shift4 recognizes its commission-based amount as revenue once the purchase is validated and the refund is processed. It can also invoice merchants or governments depending on the arrangement.

Revenue is driven by international travel, traveler spending, VAT rates, participating merchant locations, refund-point availability, country regulation and Shift4’s retained commission. It is seasonal, with summer travel important, and differs materially from card-processing volume economics. ([Shift4 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), revenue-recognition policy and TFS risk factors; [Shift4, Q1 2026 Form 10-Q, TFS revenue disaggregation](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000020/R11.htm), retrieved November 24, 2026.)

### Subscription and other revenue

Subscription and other revenue was $454 million in FY2025 and **$459 million TTM** [S/D]. It includes software subscriptions, POS services, equipment and other recurring or ancillary products. TTM growth was modest because acquisition contributions and price changes were partly offset by other declines.

### Economic unit disclosure

Shift4 does not disclose enough current merchant counts, retention, churn, merchant-acquisition costs, contract-level gross margins or cohort data to calculate reliable per-customer economics. [J]

As an imperfect scale check, TTM consolidated figures equal:

- $1.026 of gross revenue less network fees per $100 of disclosed end-to-end volume [D].
- $0.697 of gross profit per $100 of disclosed end-to-end volume [D].

These are not take rates: TFS and subscription revenue are not necessarily tied to the disclosed payment-volume denominator, gateway economics can differ, and acquisitions entered the figures at different dates.

## Current operating composition

TTM revenue by stream was payments $3.982 billion, TFS $483 million and subscription/other $459 million [D]. TTM gross revenue less network fees was $2.431 billion and gross profit $1.653 billion [D].

For the nine months ended September 30, 2026:

- Revenue rose 25% to $3.735 billion.
- Payments revenue rose 20%; management attributed approximately $158 million of the increase to recent acquisitions.
- Gross revenue less network fees rose 33%; management attributed approximately $320 million to recent acquisitions.
- End-to-end payment volume rose 19% to $178 billion.
- TFS growth chiefly reflected the Global Blue acquisition.
- Subscription and other revenue rose 2%.

These disclosures demonstrate that headline growth and legacy organic growth are materially different concepts. [S/J] ([Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), MD&A “Results of Operations” and KPI tables, retrieved November 24, 2026.)

Management’s Q3 shareholder letter revised its FY2026 outlook to $240–250 billion of volume, $2.45–2.46 billion of gross revenue less network fees and $1.11–1.13 billion of adjusted EBITDA, while affirming $465–475 million of adjusted free cash flow. It described the GRLNF and adjusted EBITDA outlooks as approximately 4% and 6% below their original midpoints. These are issuer judgments, not research-stage forecasts. ([Shift4, Q3 2026 Shareholder Letter](https://d1io3yog0oux5.cloudfront.net/_f28129066f1ecca5cca9f7126587b59d/shift4/db/3583/33872/pdf/Shareholder_Letter_Q3_2026.pdf), pp. 11–12 and outlook tables, retrieved November 24, 2026.)

## Industry, customers and competitive position

The addressable transaction pool is large, but available industry measures are not directly comparable with Shift4’s disclosed volume:

- The Federal Reserve counted 187.7 billion US card payments worth $11.5 trillion in 2024, including 120.6 billion debit-card payments worth $4.99 trillion. Card count and value grew at respective 2021–2024 CAGRs of approximately 6.0% and 6.8%. [S] ([Federal Reserve, “2025 Federal Reserve Payments Study: 2024 Noncash Payments Data,”](https://www.federalreserve.gov/paymentsystems/frps_cy2015_24_topline.htm) Table 1, retrieved November 24, 2026.)
- The ECB reported 47.81 billion euro-area card payments worth €1.85 trillion in the second half of 2025, up 7.9% by count and 6.9% by value year over year. [S] ([European Central Bank, “Payment statistics: second half of 2025—Annex,”](https://www.ecb.europa.eu/press/pdf/pis/ecb.pis2025h2_annex~db1a0e95c6.et.pdf) Table 1, retrieved November 24, 2026.)

These data support continued secular electronic-payment growth, but do not establish Shift4 market share because geography, merchant-acquiring scope, gateway-only transactions and TFS differ. [J]

Shift4 identifies Chase, Elavon, Worldpay, Fiserv, Global Payments, Adyen, Lightspeed, Shopify, Square and Toast as competitors. TFS also competes with specialist providers and merchants or governments performing refunds in-house. [S] ([Shift4 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), “Competition,” retrieved November 24, 2026.)

No merchant represented more than 3% of revenue, and no value-added reseller represented more than 2%, reducing single-customer and partner concentration. Distribution nevertheless depends on thousands of software, referral, enterprise and reseller relationships. [S]

An important supplier concentration remains: the filing says North American processing is facilitated through one principal processing vendor, while sponsor-bank relationships provide access to card networks. A breach of a sponsor-bank agreement can require a replacement relationship within 180 days. Shift4 is a direct acquirer in parts of Europe and the UK, but not everywhere. [S] ([Shift4 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), “Supplier Concentration,” “Payment Network and Sponsor Bank Relationships,” and related risk factors, retrieved November 24, 2026.)

Seasonality is visible: second and third quarters are normally strongest and first quarter weakest, with TFS particularly influenced by summer travel. This seasonality and acquisition timing make quarterly annualization unsafe. [S]

## Management, ownership and capital allocation

Taylor Lauber has been chief executive officer since June 2025 and also chairs the board. He previously served as president and chief strategy officer. Chris Cruz became CFO in September 2025. The proximity of both transitions matters because Shift4 is integrating multiple large acquisitions while refinancing and repurchasing shares. [S/J] ([Shift4, 2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/1794669/000119312526197191/d34878ddef14a.htm), “Executive Officers” and director biographies, retrieved November 24, 2026.)

Founder Jared Isaacman beneficially owned 22.736 million shares, or 28.66%, at the proxy’s measurement date. That percentage is not a current valuation-date percentage because Shift4 subsequently repurchased stock. The board has seven directors, five classified as independent. It remains classified, and directors can generally be removed only for cause by a two-thirds vote. Shift4 ceased to be a controlled company in December 2025 but was using NYSE transition provisions available until December 17, 2026. [S] ([Shift4 2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/1794669/000119312526197191/d34878ddef14a.htm), “Security Ownership,” “Controlled Company Exemption,” and “Board Structure,” retrieved November 24, 2026.)

During the first nine months of 2026, Shift4 repurchased 10.304 million common shares for $511 million at an average $49.52, as well as 170,000 preferred shares for $10 million. It subsequently authorized a new $1 billion common-stock repurchase program, effective after the existing authorization is exhausted or from January 1, 2027. [S] ([Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), equity footnote and subsequent events, retrieved November 24, 2026.)

The combination of acquisitions, buybacks, mandatory preferred conversion and $5.539 billion of debt makes capital allocation a central valuation issue. [J]

In January 2025, the SEC found that Shift4’s 2021–2023 filings failed to disclose certain related-person transactions involving family employment and commissions. Shift4 settled without admitting or denying the findings, accepted a cease-and-desist order and paid a $750,000 penalty. This is evidence of a past disclosure-control weakness, though not evidence that the underlying operating figures were misstated. [S/J] ([SEC, “In the Matter of Shift4 Payments, Inc.,” Exchange Act Release No. 102146](https://www.sec.gov/files/litigation/admin/2025/34-102146.pdf), pp. 2–7, January 10, 2025, retrieved November 24, 2026.)

## Regulation and litigation

Payments operations are exposed to card-network rules, PCI standards, state and federal money-transmission and financial-services rules, interchange regulation, sponsor-bank oversight and privacy/cybersecurity requirements. Rule changes can affect both price and operating cost.

TFS is especially policy-sensitive. Shift4 operates through licenses or regulated entities in jurisdictions including Malta, the UK and Italy and facilitates refunds across roughly 50–60 countries. Governments may change commission limits, refund procedures or eligibility or bring refund processing in-house. The UK ended its retail VAT-refund scheme, demonstrating that the service can be eliminated rather than merely repriced. The filing also identified a Japan operating-model change scheduled for November 2026. [S] ([Shift4 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), “Government Regulation” and TFS risk factors, retrieved November 24, 2026.)

More than 35% of Global Blue’s refund points were located in airports. Airport concessions are frequently nonexclusive and approximately three years long, creating both renewal and concentration risk. TFS merchant contracts are typically nonexclusive and average approximately three years. [S]

As of September 30, 2026, Shift4 reported no material legal proceeding or material litigation reserve. That statement does not rule out ordinary-course claims or future regulatory action. [S] ([Shift4 Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), “Commitments and Contingencies—Legal Proceedings,” retrieved November 24, 2026.)

## Moat assessment

No moat is sufficiently demonstrated as **structural** from the public evidence. [J] The strongest candidates depend on sustained execution, integration quality, reliability and contract retention and are therefore classified as **outcome-dependent**.

The gateway integrations, POS products and international licenses are useful assets, but a good product, large transaction pool, high spending level or large acquired footprint is not itself a moat. Shift4 says it owns dozens of patents but also says patent expiration is not expected to be material; patents therefore do not establish a separate barrier. [S/J]

The evidence for customer captivity is mixed. Payments are embedded in merchant workflow and switching can be disruptive, but Shift4 itself identifies switching difficulty as an obstacle when trying to win customers from rivals. In TFS, average three-year, nonexclusive contracts weaken captivity.

Scale helps spread platform, security, support and distribution costs, but several competitors are larger and have their own integrated ecosystems. The processing-vendor and sponsor-bank dependencies also mean Shift4 does not control every critical layer.

## Required tables

### Baseline

All monetary values are USD millions except percentages and per-share data. Positive working-capital investment denotes a cash use. TTM is the twelve months ended September 30, 2026.

| Line | Trailing twelve months | Latest fiscal year (2025) | Prior fiscal year (2024) | Two fiscal years ago (2023) |
|---|---:|---:|---:|---:|
| Revenue | **4,924 [D]** | 4,180 [S] | 3,331 [S] | 2,565 [S] |
| Operating income | **403 [D]** | 351 [S] | 247 [S] | 115 [S] |
| Operating margin | **8.18% [D]** | 8.40% [D] | 7.42% [D] | 4.48% [D] |
| Consolidated net income | **129 [D]** | 147 [S] | 295 [S] | 123 [S] |
| Cash from operations | **642 [D]** | 634 [S] | 500 [S] | 346 [S] |
| D&A, including acquired-intangible amortization | **537 [D]** | 432 [S] | 297 [S] | 215 [S] |
| Capex: leased equipment plus property/equipment | **150 [D]** | 135 [D] | 108 [D] | 92 [D] |
| Core operating working-capital investment | **28 [D]** | 6 [D] | 25 [D] | 44 [D] |
| Stock-based compensation recognized | **91 [D]** | 82 [S] | 66 [S]* | 57 [S] |
| Capitalized software | **121 [D]** | 99 [S] | 65 [S] | 44 [S] |
| Capitalized customer-acquisition costs | **76 [D]** | 61 [S] | 39 [S] | 34 [S] |
| Residual-commission buyouts | **11 [D]** | 27 [S] | 16 [S] | 9 [S] |
| Cash acquisitions, net of acquired cash | **135 [D]** | 2,745 [S] | 555 [S] | 170 [S] |
| Purchased intangibles paid separately | **0 [D]** | 0 [S] | 0 [S] | 2 [S] |
| Expensed R&D | Not separately disclosed | 6 [S] | 4 [S] | 1 [S] |
| End-to-end payment volume ($bn) | **237 [D]** | 209 [S] | 165 [S] | Not used—not consistently available in cited record |
| Gross revenue less network fees | **2,431 [D]** | 1,981 [S] | 1,355 [S] | Not used—not consistently available in cited record |

\*The FY2024 compensation footnote reports $66 million; the cash-flow statement reports $65 million. The table uses the footnote.

### Segments

Shift4 has one reportable segment. The revenue streams below are “of which” disclosures, not separate accounting segments; their operating income is not disclosed.

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Shift4 consolidated—one reportable segment | Integrated payments, gateway, POS/software, TFS and related commerce services | **4,180 [S]** | **3,331 [S]** | **351 [S]** |
| Of which: payments-based revenue stream | Processing, acquiring, gateway, transaction and equipment economics; frequently reported gross of network fees | 3,471 [S] | 2,990 [S] | Not disclosed |
| Of which: Tax Free Shopping revenue stream | VAT-refund commissions and related international traveler services | 255 [S] | 0 [S] | Not disclosed |
| Of which: subscription and other revenue stream | POS/software subscriptions, equipment and ancillary services | 454 [S] | 341 [S] | Not disclosed |
| Unallocated costs | No separately reported unallocated-cost segment; all costs are included in the consolidated segment | — | — | Not separately disclosed |

### Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Embedded payments and software workflow | Payments | Customer captivity | Supports retention, cross-selling and migration from gateway-only to higher-revenue end-to-end processing | Hundreds of software integrations, stored payment credentials, staff training and operational disruption from changing a mission-critical system. Counterevidence: contracts and churn are not disclosed, powerful rivals offer integrated alternatives, and the same switching friction impedes Shift4 winning customers. | Reliability problems, data portability, standardized integrations or a rival offering enough savings to fund migration | Outcome-dependent |
| Transaction and distribution scale | Whole company | Cost and scale | Spreads security, compliance, support and product costs; supports hardware subsidies and partner economics | $237bn of TTM volume, broad distribution and hundreds of thousands of merchants. Counterevidence: several competitors are larger; large merchants command lower prices; one principal processor and sponsor banks remain critical. | Volume stagnates, merchant pricing compresses faster than fixed costs, or vendor/network dependence prevents cost control | Outcome-dependent |
| Complex venue and hospitality implementation know-how | Payments | Scarce resources and know-how | Helps win and retain stadium, resort, restaurant and entertainment accounts with difficult omnichannel requirements | Domain expertise, integrations and implementation history across POS, mobile, online and venue workflows. Counterevidence: know-how is not legally exclusive and established processors and vertical software vendors can invest to match it. | Competitors duplicate the integrations, implementations fail, or merchants standardize on rival software ecosystems | Outcome-dependent |
| Global Blue merchant/refund network | TFS | Strategic position | Connects international travelers, retailers and refund points and provides a base for payments cross-selling | Existing merchant relationships, refund locations, country processes and traveler recognition. Counterevidence: contracts average about three years and are nonexclusive; over 35% of refund points are at airports; governments or merchants can internalize the service. | Merchant/airport concessions are lost, mobile competitors disintermediate refund points, or governments eliminate/in-source the scheme | Outcome-dependent |
| Regulated acquiring and TFS access | International payments and TFS | Legal and regulatory position | Permits direct or licensed operation in markets where regulatory access is required | Existing regulated entities, licenses and network relationships in Europe and the UK. Counterevidence: licenses are not exclusive, compliance is costly, and government action can remove the market, as in the UK VAT-refund scheme. | License loss, adverse rule change, commission caps, scheme nationalization or inability to meet capital/compliance requirements | Outcome-dependent |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| What is the organic growth rate of the legacy businesses, separate from acquisitions and FX? | Nine-month payments revenue benefited by about $158m and GRLNF by about $320m from recent acquisitions; management supplies selected constant-currency measures but not an audited cohort bridge. | Audited revenue and GRLNF bridges by acquisition cohort, legacy business and currency for several periods |
| What are retention, churn and customer-acquisition paybacks by merchant type? | No customer exceeds 3% of revenue and switching can be disruptive, but merchant counts, gross retention, net retention, CAC and cohort margins are not disclosed. | Merchant counts and volume by cohort, churn, gross/net retention, CAC, contract length and contribution margin by vertical |
| Will Global Blue deliver durable organic growth and integration savings? | The purchase added $2.1bn of identifiable intangibles; management targets nearly $50m of exit synergies and $70m for 2027, but those are issuer forecasts. | Reported organic TFS growth, merchant renewals, realized cost savings, cross-sold payments revenue and integration spending |
| How exposed is TFS to country, merchant and airport concentration? | TFS operates across roughly 50–60 countries; more than 35% of refund points are at airports; merchant and airport contracts can be short and nonexclusive. | TFS revenue/volume by country and merchant, airport concession renewal data, commission schedules and outcomes of Japan/other rule changes |
| What is Paramount’s valuation-date effect on cash, debt, earnings and dilution? | The acquisition closed November 24, after the latest balance sheet; previously disclosed consideration was approximately $143m initially and up to $174m contingent. | Closing 8-K, financing disclosure, earnout metrics and preliminary purchase-price allocation |
| How much reinvestment is maintenance rather than growth? | TTM spending included $150m equipment/PPE, $121m capitalized software, $76m capitalized customer acquisition and $11m residual buyouts. | Management’s maintenance/growth split, software project returns, hardware replacement cycles and customer-acquisition amortization/retention cohorts |
| How will the 2027 convert be repaid or refinanced? | $633m is due August 2027; principal is cash-settled and the conversion value above principal can create share dilution. | Formal repayment/refinancing plan, cash deployment, borrowing terms and the share price near the conversion date |
| What is the true point-in-time diluted share count? | Latest basic count is 74.944m; gross known claims imply 87.869–90.375m before price-dependent note dilution, but this is not a GAAP treasury-method calculation. | Updated share count, award strike prices, treasury-method calculation, preferred conversion rate and note settlement election |
| How resilient are processor and sponsor-bank dependencies? | North American processing relies on a principal vendor and sponsor-bank replacement can be required within 180 days after a breach. | Contract duration, renewal economics, volume by processor/sponsor, tested failover capability and alternative capacity |
| How will governance change after the controlled-company transition ends? | Five of seven directors are independent, but the CEO is chair, the board is classified, removal generally requires two-thirds, and the founder retained a large disclosed stake and nomination rights. | Post-December 17, 2026 committee composition, updated beneficial-ownership filings and any board or nomination-right changes |