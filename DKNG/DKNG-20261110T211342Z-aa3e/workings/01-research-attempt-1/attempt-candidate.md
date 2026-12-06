# DraftKings Inc. — Research stage

## Scope, date, and evidence convention

**Valuation date:** November 10, 2026, obtained from PowerShell `Get-Date` at 15:31:36 CST.

**Security:** DraftKings Inc. Class A Common Stock, $0.0001 par value, ticker **DKNG**, listed on **The Nasdaq Stock Market LLC**. The valuation security is Class A. Class B shares carry ten votes per share but no separate economic participation; they are therefore relevant to control, not the per-share economic denominator. [DraftKings Q3 2026 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm) (filed November 6, 2026; retrieved November 10, 2026, 15:32 CST).

Unless otherwise stated:

- **Sourced fact** means reported by the cited primary source.
- **Derived** means reproduced from cited inputs using [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/DKNG/DKNG-20261110T211342Z-aa3e/workings/01-research-baseline.ps1).
- **Judgment** identifies an analytical choice, not a company-reported fact.
- Monetary amounts are USD millions.
- No market quote, analyst estimate, rating, target price, consensus forecast, or reverse DCF was used.

I reviewed the financial statements spanning fiscal 2021–2025 and the latest interim filing: [FY2025 10-K](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm), [FY2024 10-K](https://www.sec.gov/Archives/edgar/data/1883685/000188368525000010/dkng-20241231.htm), [FY2023 10-K](https://www.sec.gov/Archives/edgar/data/1883685/000188368524000010/dkng-20231231.htm), [FY2022 10-K](https://www.sec.gov/Archives/edgar/data/1883685/000188368523000013/dkng-20221231.htm), and [Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm), particularly the consolidated statements, cash-flow statements, MD&A, revenue, debt, acquisitions, stock-compensation, tax, commitments, and litigation notes. All were retrieved or rechecked November 10, 2026, by 15:32 CST.

## Baseline findings

### Five-year operating history

DraftKings has one reportable operating segment. Product-vertical disclosures are supplementary and do not provide vertical profit or capital employed. Thus no defensible segment-level margin or return on capital can be calculated. [FY2025 10-K, Note “Segment Information,” F-37](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm).

| Fiscal year | Revenue | Operating margin | Net margin | D&A/revenue | Capex/revenue | Core WC investment/revenue | SBC/revenue | Adjusted EBITDA margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $1,296.025 | (120.49%) | (117.53%) | 9.35% | 4.82% | (12.04%) | 52.72% | (52.17%) |
| 2022 | 2,240.461 | (67.48%) | (61.50%) | 7.55% | 4.30% | (3.19%) | 25.83% | (32.22%) |
| 2023 | 3,665.393 | (21.53%) | (21.88%) | 5.51% | 2.76% | (2.99%) | 10.87% | (4.12%) |
| 2024 | 4,767.699 | (12.77%) | (10.64%) | 5.68% | 2.22% | 1.14% | 8.00% | 3.80% |
| 2025 | 6,054.525 | (0.26%) | 0.06% | 4.55% | 2.42% | (0.96%) | 5.60% | 10.24% |

Figures are derived from the consolidated statements and cash-flow statements in the FY2023 and FY2025 10-Ks. Capex is property/equipment plus capitalized internal software; gaming-access and license purchases are shown separately below. Core working capital is receivables, prepaids, and accounts payable/accruals. It excludes cash reserved for users and matching user liabilities because those are segregated player funds rather than company working capital.

The five-year evidence shows genuine fixed-cost absorption: D&A, capex, and SBC fell sharply as percentages of revenue, while adjusted EBITDA moved from a $676.1 million loss in 2021 to $620.0 million profit in 2025. However, GAAP operating income only approached break-even in 2025, and the 2026 prediction-market investment reversed part of that progress. These are historical results, not a forecast.

Product revenue was:

| Period | Sports/Sportsbook | iGaming | Other | Total |
|---|---:|---:|---:|---:|
| 2023 | $2,106.403 | $1,216.749 | $342.241 | $3,665.393 |
| 2024 | 2,902.857 | 1,507.808 | 357.034 | 4,767.699 |
| 2025 | 3,827.091 | 1,804.613 | 422.821 | 6,054.525 |
| 9M 2026 | 2,770.062 | 1,384.153 | 264.159 | 4,418.374 |

Sources: [FY2025 10-K, MD&A KPI table and Note “Revenue Disaggregation”](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm) and [Q3 2026 10-Q, Note 7 “Revenue Recognition”](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm). A comparability break matters: 2026 “Sports” includes prediction markets; 2025 predictions were included in “Other.”

For 2025, sports, iGaming, and other were respectively 63.21%, 29.81%, and 6.98% of revenue (derived). Gaming taxes were $2,110.590 million, or 34.86% of revenue. Cost of revenue was 58.75%, sales and marketing 22.79%, product and technology 7.60%, and G&A 11.13% of revenue. [FY2025 10-K, MD&A and segment expense table](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm).

### Owner cash flow

Reported TTM owner cash flow under the required policy is:

> Net loss attributable to common **$(378.834)**  
> + D&A **$303.385**  
> − capex **$210.569**  
> − working-capital investment **$(169.226)**, i.e. a release  
> − gaming-access/license reinvestment **$5.681**  
> + net borrowing **$381.419**  
> = **$258.946 million reported TTM owner cash flow** — derived.

SBC remains inside net income and is not added back.

This amount is not an operating run-rate. It includes $381.4 million of net borrowing and a $169.2 million working-capital release. Before those two sources, the same bridge is negative $291.7 million, derived. The 10-Q attributes much of the 2026 working-capital improvement to vendor-payment and accrued-expense timing, not a permanent economic reduction. [Q3 2026 10-Q, MD&A, “Operating Activities”](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

### One-offs and normalization candidates

Negative amounts are gains or income. Acquired-intangible amortization is inside D&A and therefore already added back in the owner-cash bridge. The other rows are company-identified non-GAAP adjustments; their classification does not automatically justify normalization.

| Item and GAAP location | 2021 | 2022 | 2023 | 2024 | 2025 | TTM |
|---|---:|---:|---:|---:|---:|---:|
| Acquired-intangible amortization; principally cost of revenue/D&A | $80.100 | $106.100 | $117.300 | $159.800 | $149.300 | $149.000 |
| Transaction costs; embedded across operating expense lines | 25.316 | 17.315 | 3.060 | 26.386 | 13.213 | 6.353 |
| Litigation/settlement; primarily G&A | 10.392 | 7.010 | 34.500 | 81.246 | — | — |
| Advocacy and related legal expense; primarily G&A | 40.415 | 16.558 | — | 16.049 | 2.000 | 61.063 |
| Warrant remeasurement, separate non-operating line | (30.065) | (29.396) | (57.543) | 4.945 | (4.747) | (3.870) |
| “Other” company adjustments; mixed operating/non-operating items | (9.739) | (16.764) | 1.190 | 38.386 | (33.203) | (68.408) |

Sources: [FY2023 10-K, non-GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1883685/000188368524000010/dkng-20231231.htm), [FY2025 10-K, non-GAAP reconciliation and MD&A](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm), and [Q3 2026 10-Q, non-GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

Important qualifications:

- TTM non-D&A adjustments net to only **$(4.862) million income**, derived, because $61.1 million of advocacy cost is more than offset by “other” gains and warrant income.
- “Other” is not uniformly non-recurring. It includes convertible-note repurchase gains, contingent-consideration remeasurement, equity-method gains/losses, tax credits, product closures, and market-access termination costs. The later model should normalize constituent items individually.
- 2024 included $81.2 million of litigation/settlement cost, $27.8 million for discontinuing Reignmakers, $7.5 million of market-access termination cost, and $5.8 million associated with VSiN, partly offset by $20.9 million of gaming-tax credits. 2025 included approximately $38 million of contingent-consideration remeasurement income. These are sourced facts from FY2025 MD&A.
- DraftKings reported discrete acquisition-related tax benefits of approximately $87.3 million in 2024 and $14.6 million in 2025. The interim filing does not provide enough like-for-like gross detail to construct a reliable TTM discrete-tax adjustment, so no TTM tax normalization is reported.

### Current company guidance and the main contradiction

DraftKings’ November 2026 guidance is:

| Company guidance | 2026 | 2027 |
|---|---:|---:|
| Total revenue | $6.35–$6.55bn | $7.35–$7.75bn |
| Adjusted EBITDA | $175–$275m | $800m–$1.0bn |
| Core revenue | Not separately guided | $6.7–$7.0bn |
| Core adjusted EBITDA | $875–$925m | $1.15–$1.25bn |
| Predictions revenue | Described as immaterial after promotions | $650–$750m |
| Predictions investment | $650–$700m | $250–$350m |

Source: DraftKings, [Q3 2026 Business Update, pp. 1–3](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf) (November 5, 2026; retrieved November 10, 2026, 15:32 CST).

The Q2 range had been $6.5–$6.9 billion revenue and $700–$900 million adjusted EBITDA. The Q3 ranges reduce the respective midpoints by $250 million, or 3.73%, and $575 million, or 71.88%, derived. [DraftKings Q2 2026 results](https://ir.aboutdraftkings.com/news/news-details/2026/DraftKings-Reports-Second-Quarter-Results/default.aspx) (retrieved November 10, 2026, 15:32 CST).

The $225 million current EBITDA midpoint equals the $900 million “core” midpoint less the $675 million Predictions-investment midpoint. Thus the principal 2026 earnings surprise is a deliberate new-business investment rather than solely a deterioration in the mature products. Whether that investment creates durable customer economics is unresolved because the company has not published audited cohort contribution, CAC, retention, or cash payback data.

## Balance sheet and share count

### Debt and excess assets

At September 30, 2026:

| Item | Amount | Treatment |
|---|---:|---|
| Cash and equivalents | $1,100.921 | Unrestricted; already excludes separately reported user-reserved and restricted cash |
| Minimum operating cash | (600.000) | **Judgment**: approximately one month of $567.6m TTM GAAP operating expense, and below the $788.3m lowest recent year-end cash balance |
| Excess cash | 500.921 | Derived |
| Equity-method investments | 46.572 | Separately valued non-operating asset; recovery remains to be tested |
| Other derivatives/equity securities | 16.186 | Separately valued non-operating assets |
| Total excess assets | **563.679** | Derived |
| Debt principal | **2,236.000** | $945m convertible notes plus $591m and $700m term loans |
| Debt less excess assets | **1,672.321** | Derived |

DraftKings separately held $11.4 million restricted cash and $557.0 million cash reserved for users. Neither amount is included in excess assets. [Q3 2026 10-Q, balance sheet and liquidity section](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

Debt principal matures:

| Period | Principal |
|---|---:|
| Q4 2026 | $3.250 |
| 2027 | 13.000 |
| 2028 | 958.000 |
| 2029 | 13.000 |
| 2030 | 13.000 |
| Thereafter | 1,235.750 |
| **Total** | **$2,236.000** |

The $945 million zero-coupon convertible notes mature in March 2028. Term Loan B-1 bears approximately 5.54% and matures in March 2032; B-2 bears approximately 5.67% and matures in August 2033. Both term loans are first-lien obligations. DraftKings also had a $750 million revolver, no drawn balance, $11.9 million of letters of credit, and $738.1 million availability. [Q3 2026 10-Q, Note “Debt”](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

Other funding claims include $2.324 billion of contractual vendor obligations and $510 million of surety bonds. These are not counted as debt here, but they constrain future cash and demonstrate the capital required to support regulated operations.

### Diluted share basis

- Class A outstanding on November 4, 2026: **498.291 million**, sourced from the 10-Q cover.
- Gross outstanding options and RSUs: **47.087 million**, sourced from the stock-compensation note.
- Conservative gross diluted Class A count: **545.378 million**, derived.
- The approximately **9.963 million** shares potentially issuable on the convertible notes are excluded because the full $945 million principal is treated as debt. Including both would double-count the convert.
- Class B’s 393.014 million shares are excluded from the economic denominator because they carry control rights rather than an additional economic claim.
- No treasury-stock offset was used because that would require a market quote, expressly excluded by policy. Performance vesting and option exercise conditions mean the 545.4 million figure is conservative rather than a forecast of actual dilution.

## Company investigation

### Business model and owner-cash drivers

DraftKings operates one integrated digital gaming segment with six principal offerings:

- **Sportsbook:** Revenue is wagers less customer payouts and promotional incentives. The main drivers are active users, handle, gross hold, promotional reinvestment, gaming taxes, market-access revenue shares, payment processing, and data costs.
- **iGaming:** House economics on online casino play; revenue depends on wagering volume, game hold, incentives, state availability, taxes, and supplier revenue shares.
- **Daily fantasy sports:** Entry fees less prizes and promotions.
- **Lottery courier:** Service and transaction commissions rather than exposure to lottery-ticket outcomes.
- **Predictions:** Customer transaction and brokerage fees through the FCM, DKeX exchange fees, and market-making income. Since August 2026 DraftKings has operated the FCM, DCM, and a market maker rather than merely acting as an introducing broker.
- **Media/other:** Ancillary content and advertising activities.

Sources: [FY2025 10-K, Item 1 “Business” and revenue-recognition note](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm); [Q3 2026 10-Q, Note 1 and Note 7](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

Customers generally transact on demand rather than under recurring contracts. Promotional awards produce short-duration deferred-revenue obligations, but no disclosed financial or contractual switching penalty prevents users from keeping multiple betting apps. This makes retention and habitual use important while limiting conventional contractual lock-in.

The few operating variables most important to owner cash are:

1. active users and wagers per user;
2. sportsbook handle and net revenue margin;
3. iGaming wagering volume and hold;
4. promotional reinvestment and acquisition cost;
5. gaming tax rates and market-access revenue sharing;
6. product, data, payment, geolocation, and cloud expense;
7. capitalized software, access/license payments, and SBC;
8. working-capital timing and debt funding.

### Unit economics

DraftKings’ sportsbook handle was $37.436 billion, $48.061 billion, and $53.554 billion in 2023–2025. Net revenue margin improved from 5.6% to 6.0% and 7.1%, producing 2025 sportsbook revenue of $3.827 billion. Management attributes the improvement to hold and promotional reinvestment. [FY2025 10-K, MD&A KPI table](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm).

The strongest primary-source comparison is FanDuel:

- FanDuel reported approximately 41% 2025 U.S. online-sportsbook gross-gaming-revenue share and 27% iGaming share.
- FanDuel’s 2025 sportsbook handle was $53.822 billion—almost identical to DraftKings—but its net revenue margin was 8.6%, versus DraftKings’ 7.1%.
- Flutter’s U.S. segment reported $6.967 billion revenue and $922 million adjusted EBITDA in 2025, compared with DraftKings’ $6.055 billion and $620 million.

Sources: Flutter Entertainment, [FY2025 Form 10-K, U.S. segment KPI and MD&A tables](https://www.sec.gov/Archives/edgar/data/1635327/000163532726000005/flut-20251231.htm) (retrieved November 10, 2026, 15:32 CST).

This is evidence against a unique DraftKings pricing, risk-management, or unit-cost advantage: the leading rival monetized similar sportsbook volume more effectively. It does not establish that the difference is permanent.

For Predictions, management reports more than 1.6 million customers year to date, an approximately 11.1% September/October take rate, approximately two-thirds capture of gross revenue, and estimated 2026 cohort payback of about 20 months. These are unaudited management measures from the [Q3 2026 Business Update, pp. 1–2](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf), not established unit economics. Heavy promotions make current revenue immaterial, and there is not yet audited evidence of post-promotion retention or contribution.

### Industry structure and competitors

The American Gaming Association reports 2025 U.S. commercial gaming revenue of $78.72 billion, including $16.96 billion of sports-betting revenue on $166.94 billion of handle and $10.74 billion of iGaming revenue. These figures aggregate state-regulator data but come from an industry trade association and are used as an industry benchmark, not an outcome assumption. [AGA, “Commercial Gaming Revenue Hits $78.7 Billion in 2025,” revenue tables](https://americangaming.org/commercial-gaming-revenue-hits-78-7-billion-in-2025-driving-record-18-1-billion-in-gaming-taxes-nationwide/) (February 26, 2026; retrieved November 10, 2026, 15:32 CST).

The industry has:

- two national scale leaders, FanDuel and DraftKings;
- other well-funded sportsbook/iGaming rivals including BetMGM, Caesars, Fanatics, and Rush Street;
- state-by-state licensing, market-access, tax, responsible-gaming, and suitability requirements;
- substitutes including retail casinos, lotteries, fantasy products, offshore betting, other entertainment, and federally regulated event-contract exchanges;
- low consumer multi-homing friction but high regulatory and national-scale operating costs.

By Q3 2026, Flutter reported FanDuel U.S. online-sportsbook gross-revenue share of approximately 36%, handle share of 33%, and iGaming share of 27%; it was also investing in prediction markets. [Flutter Q3 2026 results exhibit, U.S. segment KPI table](https://www.sec.gov/Archives/edgar/data/1635327/000119312526446166/d141532dex991.htm) (retrieved November 10, 2026, 15:32 CST).

DraftKings does not disclose a directly comparable current market-share measure in its SEC filing. Consequently, an exact DraftKings share is not reported here. The comparable handle and the competitor’s primary-source share disclosures support the narrower conclusion that DraftKings is one of two national-scale leaders.

### Customers, distribution, and suppliers

No individual customer concentration is disclosed. Customers are millions of retail users, and no country other than the United States represents more than 10% of revenue. This reduces single-customer risk but does not reduce user price sensitivity or promotional switching.

Distribution is primarily through Apple, Google, and the web. DraftKings says Apple and Google do not currently receive a share of gaming revenue, although platform-policy changes remain a risk. Its ESPN agreement provides official sportsbook and odds-provider placement across Disney properties; the public filings do not disclose complete economics or expiry terms. [FY2025 10-K, Item 1 “Distribution and Strategic Relationships”](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm).

Supplier concentration is more material:

- AWS is the single primary cloud provider; termination for convenience generally requires two years’ notice.
- A limited number of payment processors handle deposits and withdrawals.
- Sportradar and Genius provide important official sports data.
- Geolocation and identity-verification suppliers are mandatory for regulated operations.
- State market access can require a retail-casino or lottery partner and a revenue share.

These suppliers and partners possess bargaining power. Most are also available to competitors, so the relationships are not themselves moats. DraftKings’ $2.324 billion of vendor purchase obligations further indicates meaningful contractual dependence. [FY2025 10-K, Item 1 and risk factors](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm); [Q3 2026 10-Q, commitments note](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

### Management and capital allocation

Jason Robins is co-founder, chairman, and CEO; Paul Liberman is co-founder and President, Global Technology and Product; Alan Ellingson has served as CFO since May 2024. Management’s record includes rapid revenue growth, national product deployment, and reaching positive adjusted EBITDA in 2024–2025, but also substantial cumulative SBC, acquisition spending, product closures, litigation costs, and the large 2026 Predictions investment.

Capital allocation evidence:

- Through September 2026, DraftKings had repurchased 22.7 million Class A shares for $773.8 million, including $154.2 million in 9M 2026. It made no Q3 2026 repurchases. Despite repurchases, Class A shares outstanding rose from 495.1 million at year-end 2025 to 498.0 million at September 2026, showing that issuance and compensation continue to offset buybacks.
- SBC was $683.3 million in 2021, $578.8 million in 2022, $398.5 million in 2023, $381.4 million in 2024, and $339.3 million in 2025. Its revenue burden fell materially, but it remains an economic cost.
- GNOG consideration was approximately $603.5 million; Jackpocket $773.1 million; Simplebet $134.6 million; and Railbird $84.8 million initially, with contingent future payments. DraftKings says standalone Jackpocket and Simplebet results are impracticable to determine and Railbird’s results were immaterial. Therefore acquisition returns cannot currently be established.
- The August 2026 Railbird acquisition supplied a DCM operating license and related platform assets; $58.1 million of value was assigned to a four-year operating license.
- DraftKings repurchased $320 million of convertible-note principal for $300.4 million in August 2026, recording an $18.6 million gain.
- No common dividend is disclosed.

Sources: [FY2025 10-K, acquisition and stock-compensation notes](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm); [Q3 2026 10-Q, acquisitions, debt, equity compensation, and liquidity sections](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

The inability to observe acquired-business cash flows is a central limitation: purchase consideration and goodwill are known, but incremental owner cash flow is not.

### Governance, ownership, and reporting

Each Class A share carries one vote; each Class B share carries ten. At the 2026 proxy record date, Robins beneficially owned approximately 11.5 million Class A shares and all 393.0 million Class B shares, giving him approximately 88.3% of voting power. Vanguard, Janus Henderson, and BlackRock were disclosed as large Class A holders, but none could counter Robins’ voting control. [DraftKings 2026 proxy statement, “Security Ownership” and “Controlled Company” sections](https://www.sec.gov/Archives/edgar/data/1883685/000110465926035176/tm261526-1_def14a.htm) (filed April 2026; retrieved November 10, 2026, 15:32 CST).

Consequences include the ability to determine director elections and shareholder proposals and use of Nasdaq controlled-company exemptions. This is a governance risk rather than an operating moat.

Executive refresh awards were split approximately 50% RSUs and 50% performance units. Performance awards use revenue and adjusted EBITDA measures that can exclude new states and acquisitions. This encourages growth and adjusted earnings but can diverge from per-share owner cash flow because SBC, acquisition cost, and dilution remain economic.

Related-party items include:

- investments by DraftKings-related funds in which insiders may co-invest or receive carried interests;
- the approximately $25.5 million 2026 purchase of an aircraft from a Robins-related entity, supported by an independent appraisal and board/audit-committee approval;
- an agreement allowing up to $30 million over three years with Hardscope, wholly owned by co-founder Matthew Kalish, with commissions up to 14%; none had been incurred as of the proxy date.

BDO was dismissed as auditor effective after FY2026, and Deloitte was appointed for FY2027. DraftKings reported no adverse opinions, disagreements, reportable events, or consultations. Disclosure controls were reported effective at September 2026. The auditor transition merits monitoring but is not evidence of a present reporting failure. [DraftKings September 25, 2026 Form 8-K, Item 4.01](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000034/dkng-20260925.htm) and [Q3 2026 10-Q, Item 4](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

### Regulation and litigation

Core sportsbook and iGaming operations require state licenses, continuing suitability reviews, responsible-gaming controls, segregated customer funds, market-access agreements in some states, and gaming taxes. DraftKings held sportsbook access in 29 of 33 live U.S. online-sportsbook jurisdictions at September 2026, plus Ontario and Alberta, and iGaming operations in Connecticut, Michigan, New Jersey, Pennsylvania, and West Virginia. [Q3 2026 10-Q, Note 1](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm).

Prediction markets create a direct federal/state conflict:

- DraftKings’ DKeX is a CFTC-regulated designated contract market, with associated FCM and market-making operations.
- The CFTC states that DCMs offering sports-event contracts remain responsible for Commodity Exchange Act compliance and opened broader rulemaking concerning event contracts. Approximately 1,600 event contracts had been certified during 2025. [CFTC Staff Advisory 26-08](https://www.cftc.gov/PressRoom/PressReleases/9193-26) and [CFTC Event Contracts ANPR](https://www.cftc.gov/LawRegulation/FederalRegister/proposedrules/2026-05105.html) (retrieved November 10, 2026, 15:32 CST).
- State authorities dispute federal preemption. The [New York Attorney General’s January 2026 industry alert](https://ag.ny.gov/sites/default/files/2026-02/prediction-market-industry-alert-oag-1.30.26-final.pdf), pp. 1–2, states that unlicensed sports-event contracts can violate state gambling law. This is the state’s enforcement position, not a final controlling adjudication.
- The [California Attorney General’s DFS opinion](https://oag.ca.gov/system/files/opinions/pdfs/23-1001_1.pdf), particularly its conclusion, finds specified paid DFS formats unlawful under California Penal Code §337a. DraftKings contests related claims.

Material litigation disclosed in the Q3 10-Q includes:

- fourteen cases alleging defective product design, compulsive-gambling harm, VIP practices, or inadequate safeguards;
- consumer cases regarding promotions, VIP treatment, account restrictions, and related practices;
- patent cases seeking damages, potential trebling, and injunctions;
- prediction-market cases seeking injunctions, disgorgement, or declarations that sports-event contracts violate state law;
- California DFS/Pick6 litigation;
- NCAA trademark claims.

DraftKings generally states that it cannot reasonably estimate loss or range of loss. Accordingly, no litigation liability beyond booked amounts is invented here. The company also carried an approximately $91.8 million indirect-tax liability at September 2026.

### Outside checks

Outside evidence was treated as a lead, not an input to outcomes or probabilities:

- DraftKings’ consumer app has strong aggregate ratings; one November 2026 review compilation reports at least 4.8 on both major app stores across more than 1.6 million ratings. This supports product acceptance but does not establish a price premium or switching cost. [CBS Sports, “Best Betting Apps 2026,” ratings table](https://www.cbssports.com/betting/news/best-betting-apps/) (retrieved November 10, 2026, 15:32 CST).
- Employee reviews were 3.8/5, with approximately 69% recommending the employer and 76% CEO approval. These are self-selected, unverifiable reviews and are used only as a culture/retention signal. [Glassdoor, DraftKings reviews](https://www.glassdoor.com/Reviews/DraftKings-Reviews-E902154.htm) (retrieved November 10, 2026, 15:32 CST).
- Customer-review and forum themes include identity/geolocation failures, locked accounts or withdrawals, outages, and disputed settlement. The anecdotes are nonrepresentative and not treated as established incidence rates. The underlying dependency is nevertheless verified by company filings: regulated access requires identity/geolocation systems, a limited number of processors, and continuous platform availability.
- Public discussion of gambling harm and VIP practices is corroborated as a material topic by the company’s own product-liability and consumer litigation disclosures. The scale or ultimate liability is not established.

## Required concluding tables

### Baseline

USD millions. TTM equals FY2025 + 9M 2026 − 9M 2025. Negative working-capital investment means a cash release.

| Line | Latest fiscal year: 2025 | Current YTD: 9M 2026 | Prior-year YTD: 9M 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $6,054.525 | $4,418.374 | $4,065.332 | **$6,407.567** |
| Net income attributable to common | 3.710 | (515.260) | (132.716) | **(378.834)** |
| D&A | 275.488 | 229.383 | 201.486 | **303.385** |
| Property/equipment purchases | 15.352 | 55.431 | 11.396 | **59.387** |
| Capitalized software | 131.154 | 113.460 | 93.432 | **151.182** |
| **Capex: PPE plus software** | **146.506** | **168.891** | **104.828** | **210.569** |
| Core working-capital investment | (58.064) | (123.380) | (12.218) | **(169.226)** |
| Gaming access/license reinvestment | 7.956 | 2.068 | 4.343 | **5.681** |
| SBC expense—remains in net income | 339.311 | 233.794 | 236.020 | **337.085** |
| Operating income/(loss) | (15.817) | (555.456) | (167.577) | **(403.696)** |
| Adjusted EBITDA | 619.987 | (34.449) | 276.785 | **308.753** |
| Net borrowing | 583.616 | 382.919 | 585.116 | **381.419** |
| **Reported owner cash flow** | — | — | — | **$258.946** |

Sources: [FY2025 10-K, consolidated statements and cash-flow statement](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000013/dkng-20251231.htm); [Q3 2026 10-Q, condensed statements and cash-flow statement](https://www.sec.gov/Archives/edgar/data/1883685/000188368526000041/dkng-20260930.htm). Derived and independently rechecked in the calculation script.

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| State gaming licenses, suitability approvals, market access, and installed compliance | Regulatory and reimbursement standing | Lawful access to regulated demand; excludes unlicensed operators and raises the cost/time of entry | Issued approvals in 29 live U.S. online-sportsbook jurisdictions, iGaming approvals, state partnerships, segregated funds, compliance systems, and $510m of surety support | Each license expires, is not renewed, is revoked, or becomes uneconomic after rule/tax change; licenses typically require renewal within one to four years | **Time-boxed**, with a rolling portfolio; meaningful against entrants, less so against FanDuel and other already licensed rivals |
| National operating scale | Efficient scale and entry deterrence | Spreads technology, compliance, data, and national marketing costs over roughly $54bn annual sportsbook handle; supports multiple product launches | Large sunk software/compliance spend, state-by-state entry, customer-acquisition expense, and demonstrated concentration in two national leaders | Ends if DraftKings loses sufficient volume, prediction exchanges bypass state barriers, or subsidized rivals build comparable scale | **Structural**, but vulnerable to substitution and sustained rival subsidy |
| Historical customer and transaction data | Proprietary data and evidence base | Potentially improves personalization, pricing, fraud control, and cross-sell, particularly against new entrants | More than a decade of first-party regulated activity that a new entrant cannot instantly recreate | Privacy restrictions, data portability, model commoditization, lower engagement, or rivals building equally rich data | **Outcome-dependent**; unproven against FanDuel, which has comparable scale |
| ESPN/Disney integrated distribution agreement | Distribution and ecosystem control | Preferential audience access and potentially lower acquisition friction | Contracted official sportsbook and odds-provider access across Disney properties that competitors cannot use on equal terms during the agreement | Expiry, termination, adverse renegotiation, or loss of audience conversion; complete term and economics are undisclosed | **Time-boxed** |
| DKeX DCM, FCM, and market-maker registrations | Regulatory and reimbursement standing | Permits exchange, brokerage, and liquidity revenue and currently gives access outside some state sportsbook jurisdictions | Acquired/issued CFTC-regulated infrastructure and registrations, including Railbird’s operating license | CFTC restriction, adverse federal/state preemption decision, state injunction, revocation, or economics failing after promotions | **Outcome-dependent** |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| DraftKings brand and high app ratings | Product merit/brand evidence without a demonstrated price premium; FanDuel earned higher 2025 net revenue margin on similar handle | Customer-acquisition and retention assumptions; outcome probability if future evidence shows durable preference |
| Top-two share, handle, MUPs, growth, and revenue scale | Result mistaken for cause | Evidence supporting efficient scale only after identifying the sunk-cost mechanism; otherwise nowhere |
| Single wallet, product breadth, same-game products, and app quality | Product merit that rivals can imitate; users can multi-home | Revenue, engagement, and execution assumptions |
| Patents, source code, and trade secrets in the aggregate | Protected assets exist, but filings do not show that a particular issued patent or trade secret presently excludes principal rivals or creates measurable economic benefit | Litigation risk and product capability; not terminal value without exclusion evidence |
| Predictions customer count, liquidity, and exchange network | Contingent or unproven; launch is promotion-heavy and post-promotion retention has not been demonstrated | Outcome probabilities and reinvestment needs |
| Market growth, legalization, and unmet demand | Market opportunity attracts entrants and state taxation | Industry growth and outcome probability, not moat |
| AWS, league, media, official-data, payment, and geolocation relationships generally | Support rivals can obtain; several create supplier dependence and bargaining power | Cost structure, concentration, operating and outage risk |
| Management expertise, culture, engineering talent, and R&D spend | Capability claim without an evidenced result rivals cannot match | Execution probability and compensation/reinvestment assumptions |
| Cash balance and revolver availability | Cushion/diversification that buys time but blocks no rival | Funding risk and excess-asset calculation |
| Acquisitions and broad product portfolio | Cushion/diversification; acquired-business returns are not separately disclosed | Capital-allocation record and execution risk |
| Customer promotions and loyalty programs | Replicable inducements rather than contractual switching costs | CAC, retention, revenue deductions, and working capital |
| First-mover history in DFS and U.S. online wagering | Head start; FanDuel and other rivals have already matched or exceeded important economics | Historical explanation and execution probability |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Do Predictions customers remain profitable after promotions? | Management claims approximately 20-month cohort payback and 11.1% recent take rate, but plans $650–$700m of 2026 investment and says revenue is immaterial after promotions. [Q3 2026 Business Update, pp. 1–3](https://s21.q4cdn.com/869500724/files/doc_earnings/2026/q3/generic/BU-Q3-26.pdf) | Audited product revenue, promotions, CAC, repeat volume, churn, contribution profit, and cash payback by cohort |
| Will federal event-contract regulation preempt state gambling enforcement? | DKeX has CFTC standing; CFTC rulemaking remains open; state AGs and plaintiffs contend sports contracts violate state law. [CFTC ANPR](https://www.cftc.gov/LawRegulation/FederalRegister/proposedrules/2026-05105.html); [NY AG alert](https://ag.ny.gov/sites/default/files/2026-02/prediction-market-industry-alert-oag-1.30.26-final.pdf); Q3 10-Q legal proceedings | Final CFTC rule, controlling appellate decisions, and resolution of state injunction cases |
| What is normalized core profitability after the 2026 Predictions investment? | Company guides to $875–$925m core adjusted EBITDA but does not provide audited segment reporting; reported TTM operating loss is $403.7m | Audited product-level contribution, promotion, tax, support-cost, and capitalized-software disclosure over several quarters |
| Can the scale advantage survive prediction-market substitution and rival subsidy? | DraftKings and FanDuel have similar sportsbook handle; FanDuel’s monetization is higher and it is also investing in predictions. Flutter FY2025 10-K and Q3 2026 exhibit | Stable post-promotion shares, unit marketing cost, retention, and fixed-cost absorption across both regulatory models |
| Did GNOG, Jackpocket, Simplebet, and Railbird earn acceptable returns? | Consideration is disclosed, but standalone Jackpocket/Simplebet results are “impracticable” and Railbird results immaterial. FY2025 10-K acquisition notes; Q3 2026 10-Q | Acquired-product revenue, owner cash flow, capital employed, retention, and impairment testing |
| What is the eventual product-design and responsible-gaming liability? | Fourteen product-liability cases plus consumer/VIP matters are disclosed; no reasonable loss range is available. Q3 2026 10-Q, Legal Proceedings | Class certification, trial outcomes, settlements, insurance recovery, and new responsible-gaming rules |
| Will buybacks reduce per-share dilution? | $773.8m repurchased, yet Class A outstanding rose between year-end 2025 and September 2026; TTM SBC is $337.1m | Fully diluted share count after vesting, option exercises, tax withholding, buybacks, and acquisition consideration |
| What are the term and economics of the ESPN agreement? | Exclusive/official distribution access is disclosed but material economics and expiry are not | Filed contract or detailed management disclosure of term, commitments, CAC benefit, and termination rights |
| How much supplier bargaining power is embedded in long-term obligations? | AWS is the single primary cloud provider; limited processors and mandatory data/geolocation vendors; vendor obligations total $2.324bn | Vendor-level commitments, renewal pricing, redundancy tests, and migration cost |
| Is California DFS/Pick6 participation sustainable? | California AG concluded specified DFS formats violate state law; DraftKings is defending related litigation | Final court judgment, legislative authorization, or an enforceable settlement |