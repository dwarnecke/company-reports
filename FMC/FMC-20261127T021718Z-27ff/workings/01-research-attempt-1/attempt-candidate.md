# FMC Corporation — Research Stage

**Valuation date:** November 26, 2026  
**Security:** FMC Corporation common stock, $0.10 par value, listed on the New York Stock Exchange under **FMC**. This is the U.S. primary listing and the security to value; there is no ADR conversion.  
**Reporting and valuation currency:** U.S. dollars. No foreign-exchange translation is required.

Unless noted otherwise, monetary figures are **USD millions**. “S” means sourced, “D” derived from sourced figures, and “J” judgment. TTM means the twelve months ended September 30, 2026.

## Principal-source register

All sources were retrieved November 26, 2026.

- **E1 — FMC Corporation**, [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm): cover; Part I, Item 1, pp. 3–24, especially Notes 3, 8, 9, 11 and 12; Item 2, pp. 37–59.
- **E2 — FMC Corporation**, [2025 Annual Report/Form 10-K](https://www.sec.gov/Archives/edgar/data/37785/000130817926000058/fmc015327-ars.pdf): Business pp. 2–12; Risk Factors pp. 17–25; MD&A and non-GAAP reconciliations pp. 33–35; financial statements pp. 52–56; Notes 3, 5, 8, 13 and 15 at pp. 64, 66, 68–69, 79–80 and 84; contingencies pp. 97–98.
- **E3 — FMC Corporation**, [Form 10-K for the year ended December 31, 2023](https://www.sec.gov/Archives/edgar/data/37785/000003778524000033/fmc-20231231.htm): adjusted EBITDA reconciliation p. 26; income statement p. 49; cash flows pp. 52–53; share compensation pp. 87–88.
- **E4 — FMC Corporation**, [2026 definitive proxy statement](https://www.sec.gov/Archives/edgar/data/37785/000130817926000056/fmc015089-def14a.htm): beneficial ownership p. 42; executive biographies p. 44; compensation discussion pp. 46–62; summary compensation p. 63.
- **E5 — FMC Corporation**, [“FMC Corporation Reports Third Quarter 2026 Results and Revised Fourth Quarter Outlook”](https://investors.fmc.com/news/news-details/2026/FMC-Corporation-Reports-Third-Quarter-2026-Results-and-Revised-Fourth-Quarter-Outlook/default.aspx): consolidated-results, commercial-action, non-GAAP-reconciliation and outlook sections.
- **E6 — FMC Corporation**, [Form 8-K concerning Tessenderlo Group](https://www.sec.gov/Archives/edgar/data/37785/000095010326014390/dp253498_8k.htm): Items 1.01 and 3.02.
- **E7 — FMC Corporation**, [Form 8-K appointing Luc Tack](https://www.sec.gov/Archives/edgar/data/37785/000095010326015974/dp255332_8k.htm): Item 5.02.
- **E8 — FMC Corporation**, [“FMC Corporation Announces Agreement to Divest India Commercial Business to Crystal Crop Protection Limited”](https://investors.fmc.com/news/news-details/2026/FMC-Corporation-Announces-Agreement-to-Divest-India-Commercial-Business-to-Crystal-Crop-Protection-Limited/default.aspx): opening four paragraphs and transaction-terms section.
- **E9 — FMC Corporation**, [Form 10-Q for the quarter ended March 31, 2026](https://www.sec.gov/Archives/edgar/data/37785/000003778526000096/fmc-20260331.htm): contingencies, “Securities Litigation.”
- **E10 — Corteva, Inc.**, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/30554/000175567226000004/ctva-20251231.htm): Item 7, Crop Protection results.
- **E11 — Syngenta Group**, [Financial Report 2025](https://www.syngenta.com/sites/default/files/2026-03/Financial%20Report%202025_0.pdf): pp. 4–7 and 30.
- **E12 — U.S. Federal Trade Commission**, [Complaint, *Syngenta Crop Protection AG et al.*](https://www.ftc.gov/system/files/ftc_gov/pdf/SygentaComplaint.pdf): p. 2 ¶3 and pp. 14–16. This is a complaint and its allegations are not findings against FMC.
- **E13 — Competition Commission of India/Press Information Bureau**, [CCI approval of Crystal Crop Protection’s acquisition of FMC’s India commercial business](https://www.pib.gov.in/PressReleaseIframePage.aspx?PRID=2317164&lang=2&reg=48): announcement and transaction-description paragraphs.
- **E14 — FMC Corporation**, [2019 Form 8-K](https://www.sec.gov/Archives/edgar/data/37785/000119312519250945/d625764d8k.htm): Item 1.01, issuance of 2029 and 2049 notes.
- **E15 — FMC Corporation**, [2023 debt prospectus supplement](https://www.sec.gov/Archives/edgar/data/37785/000119312523146773/d499332d424b2.htm): cover, terms of 2033 and 2053 notes.
- **E16 — FMC Corporation**, [2026 secured-notes indenture](https://www.sec.gov/Archives/edgar/data/37785/000119312526259541/d148295dex41.htm): cover, recitals and collateral provisions concerning the $1.2 billion 8% notes due 2031.

## Security and measurement baseline

FMC had **155,558,399 common shares outstanding on September 30, 2026**. That count already includes the September 23 issuance of 30,319,166 shares to Tessenderlo at $13.30 per share for $403.2 million, which gave Tessenderlo approximately 20% ownership. FMC’s fourth-quarter guidance uses approximately **156.0 million diluted shares**, the best current valuation denominator. This is a judgment because a loss-period GAAP diluted count excludes 5.5 million potentially dilutive shares, including awards and above-market options, rather than demonstrating that all are economically dilutive. (E1, cover and Note 12; E5, outlook; E6, Items 1.01 and 3.02; S/J)

The TTM figures are calculated as FY2025 plus nine months 2026 less nine months 2025. Working-capital investment is the negative of the cash-flow-statement changes in trade receivables, vendor-financing guarantees, customer advances, customer rebates, inventory and trade payables. Positive values therefore represent cash invested; negative values represent a release. This measure excludes taxes, restructuring, environmental and miscellaneous accrual changes. (E1, cash-flow statement; E2, pp. 55–56; D)

The auditable PowerShell calculation is in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/FMC/FMC-20261127T021718Z-27ff/workings/01-research-baseline.ps1). It uses `[decimal]` arithmetic and passes checks for TTM revenue, TTM working capital, adjusted EBITDA and net debt.

### Longer cycle context

Crop protection is both seasonal and exposed to distributor inventory cycles. The three statutory comparison years therefore understate the range:

| USD millions | FY2025 | FY2024 | FY2023 | FY2022 | FY2021 |
|---|---:|---:|---:|---:|---:|
| Revenue | 3,467.4 | 4,246.1 | 4,486.8 | 5,802.3 | 5,045.2 |
| Operating profit | (1,628.3) | 506.5 | 555.6 | 1,144.3 | 1,034.5 |
| Company adjusted EBITDA | 842.7 | 902.6 | 978.0 | 1,406.8 | 1,313.8 |

The FY2021–2022 figures come from E3, pp. 26, 49 and 52–53; the later figures come from E1–E2. All are S except formatting. “Operating profit” is FMC’s income before non-operating pension, interest and tax.

Revenue peaked in 2022 before severe industry channel destocking in 2023. Subsequent impairments, India-related adjustments and the 2026 commercial action make GAAP earnings unsuitable as a stand-alone normalized base. Even the company’s adjusted EBITDA declined each year from 2022 through 2025, so the deterioration is not solely accounting noise. TTM adjusted EBITDA was **$(53.5) million**, derived from FY2025 $842.7 million plus nine-month 2026 $(333.9) million less nine-month 2025 $562.3 million. (E1, Item 2 non-GAAP table; E2, pp. 33–35; E3, p. 26; D)

## Earnings quality and normalization items

### FY2025

FMC recorded approximately **$421.9 million of India-related revenue deductions**. Total India held-for-sale adjustments were approximately **$521.7 million**, including returns, pricing and reserve changes and asset impairments. (E2, pp. 33–35 and Notes 3 and 5; S)

The $1,960.3 million “restructuring and other charges” line included:

- **$1,356.2 million goodwill impairment**.
- **$271.5 million** of Project Foundation and Project Focus charges: $172.4 million for Foundation, including $155.7 million noncash, and $99.1 million for Focus.
- Environmental, Furadan asset-retirement, foreign-currency and other special charges.

FMC’s separate non-GAAP bridge reported $1,794.4 million of pre-tax corporate special charges. These classifications overlap and must not be added together. Company-adjusted EBITDA was $842.7 million and adjusted after-tax earnings were $372.0 million. (E2, pp. 33–35, 52 and 66–69; S)

### FY2024 and FY2023

FY2024 restructuring and other charges were $219.8 million. They included $303.0 million of restructuring charges, partly offset by a $174.4 million gain connected with the global specialty-solutions transaction, plus environmental and other charges. FY2023’s corresponding line was $212.3 million and included restructuring, environmental, currency and acquired in-process R&D items. (E2, pp. 68–69; E3, p. 49 and restructuring note; S)

FY2023 net income included an unusually large tax benefit. Net income attributable to FMC was $1,321.5 million despite operating profit of only $555.6 million, making FY2023 GAAP net income a poor operating-performance measure. (E3, p. 49; S/J)

### 2026 commercial reset and restructuring

In the third quarter, FMC recorded approximately **$671.6 million** of commercial actions, of which approximately **$639 million reduced revenue**. Management described approximately $500 million as changes to North American pricing and rebate mechanics that did not change its aggregate forward cash obligation; approximately $175 million reduced prices on high-priced channel inventory and relinquished future collections. The latter is economically more than a timing reclassification, even if both measures are intended to reset channel economics. (E1, Item 2; E5, commercial-actions section; S/J)

Excluding the action and the held-for-sale India business, management presented third-quarter revenue of approximately $745 million, down 22%, with volume down 21%, price down 2% and currency adding 1%. Underlying adjusted EBITDA was $113 million. Thus, the action is not the only reason operating performance weakened. These are company non-GAAP figures. (E5, consolidated-results section; S)

Nine-month 2026 restructuring and other charges were $779.9 million, including:

- $401.3 million of Project Foundation charges, including $285.7 million noncash and a $92.6 million receivables write-off.
- $287.5 million of intangible-asset impairment.
- $70.1 million associated with India impairment and provider matters.
- $13.1 million of environmental charges.

FMC also recorded a nine-month tax valuation allowance of $933.5 million, including an $808.8 million third-quarter deferred-tax charge. These charges explain much of the TTM net loss but also evidence that prior asset values and expected tax benefits no longer supported their carrying values. (E1, Notes 8 and tax note; S/J)

Project Foundation is now expected by management to cost **$700–775 million pre-tax**, including $490–505 million noncash and $210–270 million cash, with substantial completion by the end of 2027. Management targets $200 million of annual run-rate savings by then. The savings are a target, not an established result, and must later be tested against lost sales, stranded costs and implementation cash. (E1, Note 8 and Item 2; S/J)

FMC received a **$200 million initial prepurchase payment** under its rimisoxafen arrangement. It is deferred revenue for future product supply, not current earnings or free cash flow available without a delivery obligation. (E1, Note 3 p. 13; S)

## Capital structure and liquidity

At September 30, 2026:

- Short-term debt was **$222.8 million** and long-term debt **$3,954.9 million**, giving **$4,177.7 million** carrying debt.
- Cash was **$735.8 million**.
- Derived net debt was therefore **$3,441.9 million**.
- FMC stockholders’ deficit was $19.4 million; total equity, including noncontrolling interests, was $9.5 million. (E1, balance sheet and Note 9; S/D)

The debt schedule by principal instrument is:

| Instrument | Face amount | Due | Key terms |
|---|---:|---:|---|
| Foreign short-term borrowings | approximately $63 carrying amount | Within one year | Weighted-average rate 12.8% at September 30 |
| Revolver borrowing | $150 | Facility matures 2028 | 5.2% reported rate; classified current |
| Senior notes | $500 | 2029 | 3.45% |
| Secured senior notes | $1,200 | 2031 | 8.0%; secured by substantially all relevant U.S., Canadian and Swiss guarantor assets and equity pledges |
| Pollution-control bonds | approximately $50 | 2032 | Included in long-term debt |
| Senior notes | $500 | 2033 | 5.65% |
| Senior notes | $500 | 2049 | 4.50% |
| Senior notes | $500 | 2053 | 6.375% |
| Subordinated notes | $750 | 2055 | Subordinated |

Carrying debt differs from face value because of discounts, issuance costs and foreign borrowings. (E1, Note 9; E14, Item 1.01; E15, cover; E16, cover and collateral provisions; S)

The $2.0 billion revolver had $150 million borrowed, $188.6 million of letters of credit and $1,661.4 million of stated availability. The current classification of the revolver should not be mistaken for contractual maturity in 2026. (E1, Note 9; S)

Following amendments, the total leverage covenant is not tested in the first three quarters of 2026 and permits up to 6.75 times through 2027 before stepping down to 3.75 times in March 2029. Minimum interest coverage rises from 2.0 times through June 2027 to 3.5 times in March 2029; secured leverage may not exceed 3.5 times. At September 30, FMC reported interest coverage of **2.28 times** and secured leverage of **1.37 times**, and was compliant. The 0.28-turn interest-coverage margin is thin even though the covenant was passed. (E1, Note 9 and liquidity section; S/J)

### Equity issuance and India proceeds

Tessenderlo purchased 30,319,166 newly issued shares for $403.2 million on September 23, 2026. The cash and shares are already reflected in the September 30 balance sheet and share count; adding them again would double count the transaction. Tessenderlo has preemptive rights, a 36-month lock-up, a board nomination or observer right while owning at least 10%, and a right to maintain approximately 20%. (E6, Items 1.01 and 3.02; S)

FMC agreed to sell its India commercial business for **$252 million**, subject to customary adjustment, and said proceeds would repay debt. CCI approved the transaction on September 30, but no primary-source closing announcement was found through the valuation date; the third-quarter filing continued to describe closing as expected in 2026. The proceeds therefore should not yet be netted from debt. FMC is to remain a preferred supplier and continue pipeline collaboration, so the sale does not represent a clean exit from all India economics. (E1, held-for-sale discussion; E8, transaction terms; E13, approval announcement; S/J)

## How the business works

### Products and customers

FMC is one reportable and operating segment: a global agricultural-sciences business selling crop-protection chemicals and biological products. It sells insecticides, herbicides, fungicides and Plant Health products primarily to distributors, retailers and cooperatives, with direct sales to large growers in selected countries such as Brazil. Revenue is generally recognized on shipment or customer receipt, depending on shipping terms. Normal payment terms are commonly 30–90 days, but seasonal and Latin American arrangements can extend much longer. (E1, segment note and Item 2; E2, pp. 2–12 and revenue-recognition note; S)

The product mix was:

| Product category, USD millions | FY2025 | FY2024 | FY2023 |
|---|---:|---:|---:|
| Insecticides | 1,572.7 | 2,377.9 | 2,639.4 |
| Herbicides | 1,246.9 | 1,280.5 | 1,278.4 |
| Fungicides | 362.8 | 352.5 | 317.6 |
| Plant Health | 190.9 | 200.5 | 186.9 |
| Other | 94.1 | 34.7 | 64.5 |
| **Total** | **3,467.4** | **4,246.1** | **4,486.8** |

FY2025 includes the approximately $421.9 million India-related revenue deductions, so year-over-year product-category comparisons are not clean volume measures. (E2, Note 3 p. 64 and pp. 33–35; S)

Rynaxypyr products generated approximately **$0.8 billion** of 2025 revenue and Cyazypyr approximately **$0.4 billion**. The three newest launched active ingredients—fluindapyr, Isoflex and Dodhylex—generated approximately $200 million, up 54%. The diamide franchises therefore remained economically central even after erosion, while the newer products were still much smaller. (E2, Business and MD&A pp. 7–12 and 33–35; S/J)

### Geography and seasonality

FY2025 revenue by region was North America $1,102.2 million, Latin America $1,351.4 million, EMEA $871.5 million and Asia $142.3 million. The U.S. generated $923.1 million and Brazil $1,116.5 million. Asia’s unusually small reported result is affected by the India adjustments and pending divestiture. (E2, Note 3 p. 64; S)

Northern Hemisphere demand is concentrated from March through September, while Southern Hemisphere demand is concentrated roughly July through February. Distributor purchases can precede, lag or exceed grower consumption. This creates substantial working-capital and revenue volatility when channels destock, delay purchases or demand price protection. (E2, Business and Risk Factors pp. 7–25; S/J)

### Unit economics and operating drivers

FMC does not disclose contribution profit per customer, acre, active ingredient or product family. The closest consolidated unit measure is gross profit. FY2025 gross profit was approximately $1,283 million, or a derived **37 cents per sales dollar**, before SG&A, R&D, restructuring, interest and tax. The ratio is distorted by India contra-revenue and inventory effects and is not a normalized product margin. (E2, income statement p. 52; D/J)

Revenue is driven principally by:

- Acres planted and pest pressure.
- Product volume and distributor replenishment.
- Price, rebates and channel inventory protection.
- Product launches, patent expiry and generic competition.
- Crop prices, grower economics and weather.
- Currency translation and regulation.

The 2026 commercial reset demonstrates that reported sell-in revenue can materially exceed sustainable channel economics when price, rebates or collections are not aligned with sell-through. (E1, Item 2; E5, commercial-actions section; S/J)

### Manufacturing, suppliers and reinvestment

FMC reported 19 manufacturing sites in 14 countries and major active-ingredient facilities in Mobile, Manatí, Jinshan, Ronland and Panoli. It also uses contract manufacturers. Critical intermediates and finished products are sourced from multiple suppliers, substantially outside the United States and particularly in China and India, although some products or stages depend on sole facilities or limited suppliers. (E2, Business and Risk Factors pp. 7–25; S)

The company had $179.9 million of take-or-pay commitments at December 31, 2025. Plant exits and supplier-contract abandonment can therefore create cash or impairment costs even when they lower future fixed costs. (E2, contractual obligations and restructuring notes; S/J)

R&D was $266.1 million in 2025 and $251.3 million TTM. It is expensed as incurred. Capital spending was $96.3 million in 2025 and $55.7 million TTM. Cash acquisitions were only $2.5 million and $1.0 million, respectively. FMC does not separately disclose a clean annual amount for internally capitalized software, purchased intangibles or other development investment; “other investing activities” combines receipts and expenditures and is not a valid substitute. (E1, financial statements; E2, pp. 52–56; S/D)

## Industry and competitive position

FMC describes the global crop-protection market by value as approximately 41% herbicides, 30% insecticides and 27% fungicides. It identifies six leading innovators—FMC, Syngenta, Bayer, BASF, Corteva and UPL—as representing approximately 76% of global sales. This describes concentration among large innovators but does not establish pricing power for FMC because generics, distributors and farmers remain alternatives or negotiating constraints. (E2, Business pp. 7–12; S/J)

A reliable current global market-size and growth figure could not be established from a primary regulator or issuer source. The FTC estimated in its 2022 complaint that U.S. farmers spend more than $10 billion annually on crop-protection products, but that is dated, U.S.-only and an allegation in litigation rather than a global market census. (E12, p. 2 ¶3; S/limitation)

Primary-source peer results show modest sector sales growth but continuing price pressure in 2025:

- Syngenta Crop Protection sales were $13.252 billion versus $13.208 billion, flat as reported and up 1% at constant exchange rates; volume added 3% while price reduced sales 2%. (E11, pp. 4–7 and 30; S)
- Corteva Crop Protection sales were $7.503 billion versus $7.363 billion, up 2%; volume added 5%, price reduced sales 2% and currency reduced sales 1%. (E10, Item 7 Crop Protection; S)

FMC’s $3.467 billion of 2025 revenue was far below either peer’s crop-protection sales. This argues against a company-wide scale-cost moat, although FMC may still have product-level manufacturing or formulation advantages. (E2, p. 52; E10–E11; S/J)

U.S. pesticide registration under FIFRA ordinarily provides an initial period of data exclusivity before generic applicants can rely on incumbent data, while product registrations, tolerance reviews and re-registration create cost and delay. FMC says discovery through launch commonly takes eight to ten years. These barriers slow entry but expire and do not prevent generic competition indefinitely. (E2, Business and regulation pp. 7–12; E12, pp. 14–16; S/J)

## Intellectual property and moat evidence

At December 31, 2025, FMC reported 162 active U.S. patents, 2,133 active foreign patents and 1,648 pending applications. Its diamide portfolio included 22 U.S. and 393 foreign patents; most of the identified diamide patent protection expires between 2026 and 2030. Pipeline-related patents extended principally from 2031 to 2040. (E2, patents section pp. 10–11; S)

The fundamental composition patents for Rynaxypyr and Cyazypyr have expired in major markets. FMC retains formulation, mixture, manufacturing-process, intermediate, data and trademark protections, but the company acknowledges generic entry and related price pressure. Its Atticus settlement permits Atticus to commercialize specified CTPR products. The remaining diamide barrier is consequently a slowing mechanism rather than a fresh, long-lived product monopoly. (E2, pp. 10–11 and Risk Factors; S/J)

The commercial record also argues against broad customer captivity: distributors sharply reduced replenishment during destocking, and FMC accepted approximately $672 million of channel-related action in 2026. Relationships, registrations and technical support may aid retention, but customers demonstrated an ability to defer purchases and force economic concessions. (E1, Item 2; E5; S/J)

## Management, incentives and governance

Pierre Brondeau has served as chairman and CEO since June 11, 2024 and became president in December 2025. He previously served as FMC CEO from 2010 to 2020. Andrew Sandifer has served as CFO since May 2018. At December 31, 2025, Brondeau beneficially owned 493,202 shares and Sandifer 149,467, each less than 1%. (E4, pp. 42 and 44; S)

Brondeau’s 2025 reported compensation was $12.0 million. The annual incentive weighted adjusted EBITDA 70% and individual goals 30%. Against a $910 million adjusted-EBITDA target, actual $842.7 million produced a 63% financial factor; a 150% individual factor raised the weighted result to 89.1%, producing a $1.8 million CEO cash incentive. The discretionary individual component cushioned a financial miss. (E4, pp. 46–63; S/J)

The 2023–2025 performance-share cycle was more punitive: relative TSR was negative 83.8%, ranked in the second percentile and earned a zero rating; cumulative operating cash flow of $2.521 billion was below the $3.597 billion threshold and also earned zero. Banked interim results left an aggregate 9.3% payout. That structure did transmit substantial shareholder underperformance into lower long-term pay. (E4, long-term incentive discussion pp. 56–62; S/J)

Execution credibility is currently weak. The evidence is the 2025 India reset followed by the 2026 commercial action, rising Project Foundation costs, goodwill and intangible impairments, covenant amendments, secured 8% borrowing and the dividend reduction. These are historical facts, while the conclusion about credibility is judgment. (E1–E2, E5 and E16; S/J)

Tessenderlo’s 20% stake adds a knowledgeable industrial shareholder and board monitor, but also creates concentration, potential related strategic interests and an overhang when the 36-month lock-up ends. Luc Tack, Tessenderlo’s CEO, joined FMC’s board on October 21, 2026, expanding it from nine to ten directors. (E6–E7; S/J)

## Regulation, litigation and environmental obligations

Pesticides require country-by-country registration and periodic review. Loss of a registration, tighter residue or environmental limits, resistance, or a regulator’s refusal to approve a new active ingredient can remove sales despite completed R&D spending. These risks are particularly important where a small number of active ingredients account for substantial revenue. (E2, Business and Risk Factors; S/J)

At September 30, 2026, FMC’s environmental reserve was **$679.1 million**, comprising $113.1 million current and $566.0 million long-term. FMC estimated reasonably possible additional losses of up to **$304 million** beyond recorded reserves. Portland and other legacy sites are material, and management expected 2026 environmental spending of approximately $80–100 million. The possible additional loss is not a booked liability and its timing is uncertain. (E1, Note 11 and liquidity section; S)

A putative securities class action alleges that FMC made misleading statements concerning channel inventory, sales practices and India. Damages are unspecified, and FMC moved to dismiss in March 2026. These are unproven allegations, not established misconduct or a quantifiable valuation liability. (E9, “Securities Litigation”; S)

FMC also reports paraquat and asbestos claims. It says it never registered paraquat in the United States and was dismissed from the first paraquat trial; approximately 11,070 premises and product asbestos claims were pending at year-end 2025. Excess future losses cannot be reliably estimated from the filings. (E2, contingencies pp. 97–98; S)

## Overall research findings

FMC still owns valuable registered products, brands, technical know-how and a global crop-protection platform. However, the currently demonstrated economics are dominated by channel correction, generic diamide pressure, asset impairments, restructuring cash needs and leverage. No company-wide moat can presently be classified as clearly structural beyond year ten.

The principal valuation problem is not selecting a single historical margin. It is separating:

1. Temporary channel and accounting dislocations.
2. Permanent price and volume loss in mature diamides.
3. Real savings from restructuring versus lost capacity and stranded cost.
4. Commercial contribution from already-launched newer active ingredients.
5. Cash that must remain available for debt, environmental obligations and working-capital normalization.

## Required end tables

### Baseline

| Line | Trailing twelve months | Latest fiscal year (2025) | Prior fiscal year (2024) | Two fiscal years ago (2023) |
|---|---:|---:|---:|---:|
| Revenue | 2,814.9 (D) | 3,467.4 (S) | 4,246.1 (S) | 4,486.8 (S) |
| Operating income/(loss) | (2,729.5) (D) | (1,628.3) (S) | 506.5 (S) | 555.6 (S) |
| Net income/(loss) attributable to FMC | (4,255.6) (D) | (2,238.9) (S) | 341.1 (S) | 1,321.5 (S) |
| Depreciation and amortization | 167.1 (D) | 173.6 (S) | 176.3 (S) | 184.3 (S) |
| Capital expenditures | 55.7 (D) | 96.3 (S) | 67.9 (S) | 133.9 (S) |
| Working-capital investment; positive = cash use | (217.6) release (D) | 8.3 use (D) | (318.8) release (D) | 761.9 use (D) |
| Stock-based compensation | 24.1 (D) | 24.0 (S) | 23.8 (S) | 25.9 (S) |
| Expensed R&D | 251.3 (D) | 266.1 (S) | 278.0 (S) | 328.8 (S) |
| Cash acquisitions | 1.0 (D) | 2.5 (S) | 4.8 (S) | 16.5 (S) |
| Bought intangibles/capitalized software | Not separately disclosed | Not separately disclosed | Not separately disclosed | Not separately disclosed |
| Company adjusted EBITDA, non-GAAP | (53.5) (D) | 842.7 (S) | 902.6 (S) | 978.0 (S) |
| Period-end gross debt | 4,177.7 (S, at Sep. 30) | 4,071.3 (S) | 4,047.7 (S) | 4,153.1 (S) |
| Period-end cash | 735.8 (S, at Sep. 30) | 446.5 (S) | 648.1 (S) | 415.6 (S) |
| Period-end net debt | 3,441.9 (D, at Sep. 30) | 3,624.8 (D) | 3,399.6 (D) | 3,737.5 (D) |
| Diluted valuation shares | 156.0 million (J, company guidance denominator) | 125.0 million approximate weighted average (S) | 124.8 million approximate weighted average (S) | 125.5 million approximate weighted average (S) |
| Sources | E1, E2; TTM arithmetic in calculation script | E2 pp. 33–35, 52–56, 79–84 | E2 pp. 52–56, 79–84 | E2/E3 pp. 49, 52–53 |

### Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| FMC crop protection — only reportable and operating segment | Insecticides, herbicides, fungicides and Plant Health products sold mainly to distributors, retailers and cooperatives, plus direct grower sales in selected markets. Revenue depends on volume, price/rebates, channel replenishment, launches, pest pressure, acreage and currency. (E1–E2; S) | 3,467.4 | 4,246.1 | (1,628.3), consolidated operating profit |
| Unallocated/corporate costs | FMC does not report a separate corporate or unallocated segment; corporate, R&D, restructuring and impairment costs are embedded in the single reported segment. (E1, segment note; S) | — | — | Not separately disclosed; included above |

### Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Remaining diamide formulation, mixture, process, data and trademark protection | Insecticides | Legal and regulatory position | Slows substitution and supports residual branded Rynaxypyr/Cyazypyr pricing and licensing | Product registrations, technical data, manufacturing knowledge and remaining patents | Patent/data expiry, successful workarounds, generic registration, price parity or loss of registration. Composition patents have expired and most identified diamide patents expire by 2030. (E2 pp. 10–11) | **Time-boxed** |
| Launched fluindapyr, Isoflex and Dodhylex rights | Fungicides/herbicides | Legal and regulatory position | Temporary exclusivity and differentiated labelled uses for products already commercialized | Patents, regulatory data, registrations and eight-to-ten-year development burden | Patent/data expiry, resistance, regulatory loss, superior alternatives or failure to achieve repeat grower demand | **Time-boxed** |
| Discovery, formulation, registration and manufacturing capability | Whole company | Scarce resources and know-how | Can produce formulations, expand labels and replenish mature products | Scientists, regulatory datasets, process knowledge and global facilities that take time to reproduce | R&D reductions, talent loss, repeated pipeline failure, outsourcing dependence or inability to fund registrations | **Outcome-dependent**; impairments and restructuring prevent a structural classification |
| Distributor relationships, brands and technical support | Whole company | Customer captivity | Can aid placement, recommendations and sell-through | Installed registrations, product familiarity, local agronomy and distribution relationships | Distributor consolidation, excess inventory, generics, price concessions or channel switching. The 2023 destocking and 2026 commercial action show weak captivity. | **Outcome-dependent; not currently proven as a moat** |
| Manufacturing and purchasing scale | Whole company | Cost and scale | Potentially lowers active-ingredient and formulation costs | Plant network, supplier volume and shared regulatory/R&D infrastructure | Lower utilization, supplier concentration, plant closures or larger rivals’ cost advantage. Syngenta and Corteva have materially larger crop-protection revenue. | **Outcome-dependent; no company-wide scale moat established** |
| Rimisoxafen collaboration and future supply position | Whole company | Strategic position | Could create future supply revenue without FMC bearing all commercialization functions | Contractual collaboration, prepurchase and technical integration | Development or registration failure, weak launch economics, counterparty changes or expiry of supply rights | **Outcome-dependent**; the $200 million is deferred revenue, not proof of a moat |
| Overall assessment | Whole company | Other: aggregate conclusion | Product-level legal and technical barriers retain value | Multiple overlapping rights, registrations and know-how | Continued generic erosion, commercial underperformance or inability to finance renewal | **No clearly structural company-wide moat established** |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| What is recurring demand after the 2026 channel reset? | Ex-action third-quarter revenue was about $745 million, down 22%, with volume down 21%; approximately $639 million of reported revenue was reversed through the action. (E1, E5) | Several quarters of distributor sell-in reconciled to grower sell-through, channel inventory by region and stable rebate/collection terms |
| How much diamide revenue and margin survive generic competition? | Rynaxypyr and Cyazypyr still produced about $1.2 billion in 2025, but composition patents have expired and most identified remaining diamide patents expire by 2030. (E2) | Product-level volume, price and contribution margin; generic registrations and market shares by country; licensing royalty disclosure |
| Are Project Foundation savings incremental and durable? | Management targets $200 million annual run-rate savings, but expected costs rose to $700–775 million and include substantial receivable write-offs and noncash charges. (E1) | Reported gross-margin and cash-SG&A/R&D bridges that distinguish savings from volume loss, inflation and exited activities |
| Can FMC meet tightening covenants without further dilution or asset sales? | September interest coverage was 2.28 times versus a 2.0-times minimum; gross debt was $4.178 billion. India proceeds remain pending, while Tessenderlo issuance proceeds are already reflected. (E1, E6, E8, E13) | India closing and net proceeds, quarterly covenant certificates, 2027 cash EBITDA, cash restructuring and environmental spending |
| What are the mature economics of the three launched newer active ingredients? | Fluindapyr, Isoflex and Dodhylex generated about $200 million in 2025, up 54%, but product margins and working capital are undisclosed. (E2) | Product-level sales, gross margin, launch spending, repeat purchase, registrations and cannibalization data |
| How much of the working-capital release is sustainable? | TTM working capital released $217.6 million, but nine-month 2026 alone consumed $414.6 million and the 2026 commercial action altered receivables, rebates and customer advances. (E1; D) | A normalized receivables/rebate/channel-inventory bridge after the commercial reset and through a full northern and southern season |
| What is the ultimate environmental and litigation cash requirement? | Environmental reserves were $679.1 million with up to $304 million of additional reasonably possible loss; securities damages are unspecified and other legacy claims are not estimable. (E1, E2, E9) | Updated remedial designs and regulator agreements, annual cash schedules, court rulings and settlement or damages disclosures |
| Does Tessenderlo improve operating discipline or create strategic conflicts? | It owns about 20%, has maintenance and board rights, and Luc Tack joined the board; its 36-month lock-up limits near-term sale. (E6–E7) | Disclosed board actions, related-party arrangements, capital-allocation changes and operating results under the new oversight |