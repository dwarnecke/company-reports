# Adient plc (NYSE: ADNT) — Research stage

All monetary amounts are USD millions unless stated otherwise.

- **Fact** means directly reported by a cited primary source.
- **Derived** means calculated from cited inputs.
- **Judgment** means an analytical classification or estimate rather than a reported fact.
- The market price, analyst estimates, ratings and price targets were excluded.
- The reproducible PowerShell calculation is [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261110T211343Z-3623/workings/01-research-baseline.ps1).

## Valuation date and security

**Valuation date: November 10, 2026.** PowerShell `Get-Date` returned `2026-11-10 15:35:41 -06:00`.

**Security:** Adient plc ordinary shares, par value $0.001 per share, listed on the New York Stock Exchange under ticker **ADNT**. This is the single publicly traded ordinary-share class addressed by the valuation. Each ordinary share has one vote. [S1, cover page; S6, pp. 2, 46.]

## Principal research findings

1. **Adient is a high-volume, low-margin automotive supplier, not a patent-rent business.** Customers award multi-year vehicle programs, but can cancel without cause; firm price and volume arise only through purchase orders or releases, and annual price reductions are common. Adient also says no individual patent or patent group is critical. [S1, Item 1 pp. 4-7; Note 2 pp. 66, 70.]

2. **Its defensible advantages are narrow and operational:** time-boxed switching costs on already awarded and tooled vehicle programs, the sunk global plant/JIT footprint that deters greenfield entrants, and an installed China JV/customer network. These protect incumbent access and continuity—not premium pricing—from new entrants. They do little to restrain Lear, Forvia, Toyota Boshoku, Magna, Yanfeng, or OEM insourcing.

3. **Customer bargaining power is substantial.** Ford represented 11% and Volkswagen and Stellantis 10% each of FY2025 sales. Contracts generally lack firm lifetime volume and price commitments, while Adient faces annual price-downs and sometimes cannot recover all input inflation. [S1, Note 2 pp. 66, 70; Item 1A pp. 9-23.]

4. **Reported earnings contain recurring “one-offs.”** Restructuring or impairment costs appeared in each of FY2021-FY2026. Therefore, adding back every restructuring charge would overstate normalized earnings. FY2025’s $333 EMEA goodwill impairment is clearly noncash, but the repeated cash costs indicate a continuing cost of adapting capacity.

5. **Geographic economics differ sharply.** Filed TTM adjusted EBITDA margins through June 2026 were 5.87% in the Americas, 2.57% in EMEA and 13.35% in Asia. Asia includes equity income from unconsolidated affiliates and therefore is not directly comparable with the wholly consolidated regions. [S1, Note 17 pp. 96-100; S2, Note 18 pp. 42-44.]

6. **Leverage has been extended but remains expensive.** Preliminary FY2026 cash was $886 and debt was $2,352, for company-defined net debt of $1,466. The material debt now matures in 2031 and 2033, but coupons of 8.25% and 7.5% refute any structural funding advantage. [S4, financial tables; S5, slide 14; S8.]

7. **The FY2026 cash result is not a clean run rate.** Management identified about $60 of favorable working-capital timing in FY2026 and a separate roughly $35 affiliate-dividend timing headwind for FY2027. These are timing disclosures, not forecasts adopted here. [S5, slides 13, 18.]

---

# Baseline inputs

## Filed trailing twelve months through June 30, 2026

The required bridge is FY2025 plus nine months FY2026 less nine months FY2025. Sources are the FY2025 10-K and Q3 FY2026 10-Q. [S1, consolidated statements pp. 58-62; S2, pp. 3-6.]

| Line | FY2025 | 9M FY2026 | 9M FY2025 | Filed TTM | Classification |
|---|---:|---:|---:|---:|---|
| Revenue | 14,535 | 11,438 | 10,847 | **15,126** | Derived |
| Net income attributable to Adient | (281) | 30 | (299) | **48** | Derived |
| Depreciation and amortization | 325 | 246 | 242 | **329** | Derived |
| Capital expenditures | 245 | 205 | 166 | **284** | Derived |
| Trade working-capital investment | (37) | 36 | 10 | **(11)** | Derived |
| Stock compensation expense | 32 | 26 | 20 | **38** | Derived; not added back |
| Net borrowing | (7) | (9) | (7) | **(9)** | Derived |

Trade working-capital investment is defined as the inverse of the cash-flow-statement changes in receivables, inventory, and accounts payable/accrued liabilities. A negative $11 means trade working capital released $11 of cash. It excludes tax, pension, restructuring and miscellaneous “other assets and liabilities.”

The owner-cash bridge before normalization and unidentified reinvestment is:

\[
48 + 329 - 284 - (-11) + (-9) = \mathbf{95}
\]

This **$95 is mechanical, not normalized owner cash flow**. It:

- includes the effect of restructuring and other non-recurring items in net income;
- does not add back SBC because SBC is already an expense borne by common shareholders;
- does not separately subtract customer-program engineering, tooling, launch costs or other reinvestment that is expensed or embedded in working capital and not separately disclosed; and
- does not deduct noncontrolling-interest dividends a second time, because net income attributable to Adient already excludes minority claims.

## Five-year filed history

| Fiscal year | Revenue | Gross margin | Net-income margin | Adjusted EBITDA margin | D&A/revenue | Capex/revenue | Trade-WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 13,680 | 6.038% | 8.099% | 6.703% | 2.412% | 1.901% | 1.228% | 0.263% |
| 2022 | 14,121 | 5.715% | (0.850%) | 4.780% | 2.479% | 1.608% | 0.680% | 0.205% |
| 2023 | 15,395 | 6.710% | 1.332% | 6.093% | 2.209% | 1.637% | (1.143%) | 0.221% |
| 2024 | 14,688 | 6.318% | 0.123% | 5.991% | 2.260% | 1.811% | (1.328%) | 0.211% |
| 2025 | 14,535 | 6.612% | (1.933%) | 6.061% | 2.236% | 1.686% | (0.255%) | 0.220% |
| Filed TTM | 15,126 | 6.320% | 0.317% | 5.824% | 2.175% | 1.878% | (0.073%) | 0.251% |

**Sources:** FY2021-FY2023 figures are from S3, consolidated statements and segment reconciliation; FY2023-FY2025 figures from S1, consolidated statements and Note 17. Ratios are derived.

FY2021’s 8.1% net margin is not representative: it includes substantial divestiture gains, principally the Yanfeng transaction. FY2025’s loss includes the $333 EMEA goodwill impairment. Adjusted EBITDA has remained near 6% in four of the past five years, but the necessary recurring adjustments and uneven cash conversion make it an imperfect measure of owner earnings.

## Segment history and current economics

| Period/segment | Revenue | Adjusted EBITDA | Margin |
|---|---:|---:|---:|
| TTM Americas | 7,240 | 425 | 5.87% |
| TTM EMEA | 4,833 | 124 | 2.57% |
| TTM Asia | 3,146 | 420 | 13.35% |
| Corporate/eliminations | (93) | (88) | n/m |
| **Consolidated TTM** | **15,126** | **881** | **5.82%** |

TTM amounts are derived from FY2025 plus 9M FY2026 less 9M FY2025. [S1, Note 17; S2, Note 18.]

Asia’s margin includes equity earnings from unconsolidated affiliates, while its affiliate sales are not consolidated into revenue. At June 2026, Adient reported $276 of investments in partially owned affiliates; nine-month affiliate sales declined to $2,368 from $2,644, while affiliate net income was nearly flat at $122 versus $123. [S2, Notes 7 and 18.] These are operating interests and must not also be counted as excess financial assets if their income remains in forecast owner cash flow.

## Preliminary FY2026 information and company guidance

The November 4 release is preliminary and unaudited; it does not replace the filed TTM baseline.

| Preliminary FY2026 item | Amount |
|---|---:|
| Revenue | 15,168 |
| Gross profit / margin | 958 / 6.32% |
| Adjusted EBITDA / margin | 884 / 5.83% |
| D&A | 333 |
| Capital expenditures | 311 |
| Cash from operations | 533 |
| Company-defined free cash flow | 222 |
| Net income attributable to Adient | (17) |
| Cash / debt / net debt | 886 / 2,352 / 1,466 |

[Fact and derived ratios; S4, consolidated and non-GAAP tables.]

For every $100 of preliminary FY2026 sales, Adient earned approximately $6.32 of gross profit and $5.83 of adjusted EBITDA and spent $2.05 on capital expenditures. Sales divided by average FY2025-FY2026 net PP&E was 10.80 times. This is an asset-turnover indicator, **not** a contract ROIC, because it excludes working capital, tooling, engineering assets, acquired intangibles, leases and affiliate capital.

Adient’s FY2027 guidance—not adopted as a valuation assumption—is:

- revenue of $14.8-$15.0 billion;
- adjusted EBITDA of $900-$925;
- equity income of $70-$75;
- interest expense of $180-$185;
- cash taxes of $105-$115;
- capital expenditures of $300-$325; and
- free cash flow above $100.

Its planning production assumptions were global light-vehicle production of 91.5 million, down 1%, including North America down 1%, Europe down 2%, China down 3% and Asia excluding China flat. [S5, slides 17-18.]

## Non-recurring and adjustment items

Positive amounts below are expenses or losses; negative amounts are gains or benefits. These are candidates for examination, not automatic add-backs.

| Fiscal period | Identified item | Amount | Reported line / interpretation |
|---|---|---:|---|
| FY2021 | Restructuring and impairment | 21 | Restructuring and impairment costs |
|  | Purchase-accounting amortization | 50 | Cost of sales/SG&A; recurring and already in D&A |
|  | Restructuring-related charges | 9 | Cost of sales/SG&A |
|  | Net divestiture gains | (1,188) | Gain on divestitures: Yanfeng $1,160, SJA $33, less $5 disposal loss |
|  | Other identified benefit | (22) | Mainly Brazil/YFAS benefits, net of transaction costs |
|  | Debt-repurchase premium | 49 | Net financing charges |
|  | Derivative loss | 30 | Net financing charges |
|  | Other pension income | (24) | Net financing charges; exact recurring/mark-to-market split not separately established |
| FY2022 | Restructuring and impairment | 25 | Includes Russia and held-for-sale impairments |
|  | Purchase-accounting amortization | 54 | Cost of sales/SG&A; recurring and already in D&A |
|  | Restructuring-related charges | 6 | Cost of sales/SG&A |
|  | Other identified expense | 4 | Net of impairments, transaction/settlement costs and Brazil benefit |
|  | Pension mark-to-market gain | (8) | Net financing charges |
|  | Debt-repurchase premium | 38 | Net financing charges |
|  | Financing-fee write-off | 8 | Net financing charges |
| FY2023 | Restructuring and impairment | 40 | Restructuring and impairment costs |
|  | Purchase-accounting amortization | 52 | Recurring and already in D&A |
|  | Net restructuring-related benefit | (2) | Facility gains exceeded charges |
|  | Disposal/affiliate impairment loss | 6 | Other operating/equity items |
|  | Other identified benefit | (5) | Affiliate divestiture and Brazil benefits, net of transaction costs |
|  | Insurance recovery | (29) | Cost of sales |
|  | Pension mark-to-market charge | 19 | Net financing charges |
|  | Pension settlement/curtailment charge | 8 | Net financing charges |
|  | Debt premium and financing fee | 11 | $7 premium plus $4 fee |
| FY2024 | Restructuring and impairment | 168 | $159 restructuring plus $9 impairment |
|  | Purchase-accounting amortization | 48 | Recurring and already in D&A |
|  | Restructuring-related charges, net | 0 | $10 charges offset by $10 facility gain |
|  | Disposal loss | 7 | LFADNT disposal |
|  | Other identified benefit | (2) | Contract/Brazil benefits net of costs |
|  | Pension mark-to-market and settlement charges | 14 | $13 plus $1 |
| FY2025 | Restructuring and impairment | 392 | Includes $333 EMEA goodwill impairment, $8 Aero Seating impairment and $51 restructuring |
|  | Purchase-accounting amortization | 47 | Recurring and already in D&A |
|  | Restructuring-related charges, net | 11 | $34 gross charges less $23 facility gains |
|  | Setex disposal gain | (4) | Disposal gain |
|  | Other identified expense | 9 | Mainly strategic consulting, affiliate loss and contract gain |
|  | Pension mark-to-market/settlement charges | 7 | $3 plus $4 |
|  | Financing-fee write-off | 2 | Net financing charges |
| Filed TTM | Restructuring and impairment | 45 | FY2025 + 9M FY2026 − 9M FY2025 |
|  | Purchase-accounting amortization | 47 | Recurring; overlaps D&A |
|  | Restructuring-related charges | 19 | Cost of sales/SG&A |
|  | Disposal gains/losses | 0 | Net |
|  | Other identified net benefit | (2) | Net |
|  | Pension mark-to-market/settlement charges | 9 | Net financing charges |
|  | Debt financing charges | 0 | Net |
| Preliminary FY2026 | Restructuring and impairment | 108 | Unaudited full-year release |
|  | Purchase-accounting amortization | 47 | Recurring; overlaps D&A |
|  | Restructuring-related charges | 30 | Cost of sales/SG&A |
|  | Other identified expense | 4 | Net of settlement gain, transaction/FX costs and reserve release |
|  | Pension mark-to-market/settlement gain | (15) | Net financing charges |
|  | Term-loan modification fee | 2 | Net financing charges |
|  | Debt premium and financing write-off | 13 | $10 plus $3 |

**Sources:** S1, Note 17 pp. 96-100 and Notes 8, 9 and 14; S2, Note 18 pp. 42-44; S3, segment reconciliation and relevant restructuring, pension, financing and divestiture notes; S4, adjusted EBITDA and adjusted net-income reconciliations.

The main normalization cautions are:

- purchase-accounting amortization has occurred every year and cannot be added back again after D&A;
- restructuring has occurred every year, making some ongoing cash restructuring burden economically recurring;
- gains on asset sales, insurance recoveries, pension remeasurement and debt repurchases are genuinely non-operating or episodic;
- tax effects are jurisdiction-specific and should be taken from the disclosed after-tax reconciliations rather than applying a single statutory rate; and
- the June-quarter 10-Q reported a 53% nine-month effective tax rate, affected by a $22 foreign tax-audit settlement including $12 of interest, partly offset by audit/statute benefits and an IP-transfer tax benefit. [S2, income-tax note.]

## Debt, cash and excess assets

At September 30, 2026, preliminary debt composition was:

| Instrument | Principal | Maturity |
|---|---:|---|
| Term Loan B | 1,118 | January 2031 |
| 8.25% secured notes | 465 | 2031 |
| 7.5% notes | 795 | 2033 |
| Other debt | 5 | Various |
| Less issuance costs | (31) | — |
| **Reported debt** | **2,352** | — |

The August 2026 refinancing added $500 to the term loan and redeemed the former $500 7% notes due 2028. The amended ABL matures in 2030 and had approximately $857 of availability in the FY2026 presentation. [S5, slide 14; S8.]

**Minimum operating cash: $600 — judgment.** This is approximately 4% of FY2026 revenue and is below reported year-end cash of $1,521, $947, $1,110, $945 and $958 in FY2021-FY2025 and the preliminary $886 at FY2026 year-end. It recognizes Adient’s need to fund payroll, material purchases, launch and restructuring expenditures, interest, tax, and cash movements across a large global legal-entity structure.

**Excess cash: $286 — derived judgment**, equal to $886 less $600. Every $100 change in the required operating-cash estimate changes excess cash by $100. The filings do not quantify how much cash is restricted, trapped, or costly to repatriate, so the estimate should not be treated as freely distributable with certainty.

No separately reported marketable-security portfolio was identified. Affiliate investments are operating assets, not excess assets. Held-for-sale assets should not be counted until proceeds are realized.

## Diluted share count

- **Fact:** 77,096,932 ordinary shares were outstanding on June 30, 2026. [S2, cover.]
- **Fact:** preliminary September 30, 2026 period-end shares were 74.8 million following repurchases. [S4.]
- **Fact:** the Q4 non-GAAP diluted-share reconciliation identified 1.3 million incremental dilutive awards. [S4.]
- **Judgment:** the best-supported valuation-date diluted count is therefore **76.1 million**, equal to 74.8 million outstanding plus 1.3 million dilutive awards.

The exact treasury-stock-method dilution and any repurchases between September 30 and November 10 are not disclosed. The 76.1 million estimate should be updated when the FY2026 10-K cover page and share-footnote details are filed.

---

# Company investigation

## Business model and operating drivers

Adient designs and manufactures complete seating systems and components including frames, mechanisms, foam, headrests, armrests and trim. It operates about 200 facilities in 29 countries and employed approximately 65,000 people at FY2025 year-end. Operations are organized geographically into Americas, EMEA and Asia. [S1, Item 1 pp. 4-7.]

Complete seats are commonly assembled on a just-in-time basis near an OEM assembly plant. Adient earns revenue when products are shipped under customer purchase orders or releases. Program awards normally cover a vehicle platform’s production life, but:

- customers can generally cancel without cause;
- awards do not constitute firm lifetime volume or price commitments;
- annual price reductions are common; and
- engineering and launch economics may be funded through customer reimbursements, upfront payments, piece pricing, or a combination.

At FY2025, Adient had $174 of deferred customer upfront payments that are amortized as revenue reductions over approximately three to seven years, and $365 of customer-reimbursable engineering and R&D assets. FY2025 R&D expenditure was $387. [S1, Note 2.]

The few operating drivers of owner cash flow are:

- global light-vehicle production and Adient’s platform/customer mix;
- content per vehicle and new-program wins/losses;
- launch execution, scrap, freight, quality and warranty costs;
- capacity utilization, particularly in EMEA;
- annual customer price-downs versus recoveries for materials, labor, tariffs and engineering changes;
- affiliate equity earnings and actual dividend remittances;
- capital expenditure and tooling/engineering investment;
- working-capital timing;
- interest expense, tax cash payments and restructuring cash costs.

## Industry structure and competitors

Adient identifies Lear, Toyota Boshoku, Forvia, Magna and Yanfeng as principal competitors and states that OEM insourcing is another competitive threat. Suppliers compete on technology, quality, reliability and price. [S1, Item 1.]

The industry has a small group of global incumbent suppliers, plus regional suppliers and OEM-controlled or affiliated operations. Greenfield entry into complete seating is difficult because it requires validated engineering, tooling, quality systems, sequenced/JIT delivery, launch capability and facilities close to assembly plants. Entry into components or individual regional programs is easier, and Chinese OEM/local-supplier growth increases that threat.

Adient does not disclose a reliable current global seating share. Lear states, based on independent studies and its own analysis, that it was one of the top two global seating suppliers and held about 26% of the 2025 global complete-seat market. This is Lear’s estimate, not an independently verified Adient figure. [S11, Item 1 pp. 8-10.]

Comparable incumbent economics show a competitive, modest-margin industry:

| Competitor | Period and business | Sales | Segment profit measure | Margin |
|---|---|---:|---:|---:|
| Lear | FY2025 Seating | $17,283m | Segment earnings $948.8m | 5.5% |
| Forvia | FY2025 Seating | €8,159m | Operating income €464m | 5.7% |
| Magna | FY2024 Seating Systems | $5,800m | Adjusted EBIT $223m | 3.8% |

[S11, segment results; S12, pp. 9-10; S13, pp. 10-14.] The measures are not fully comparable, but they show several scaled competitors operating in the same broad margin range. This weighs against a broad pricing or cost moat over established rivals.

Seats are not displaced by battery-electric propulsion in the same manner as internal-combustion powertrain components, but EV architectures, autonomous features, cockpit redesign, local Chinese OEM growth and platform consolidation can change content and supplier selection. [S1, Item 1.]

## Customers and suppliers

Ford accounted for 11% of FY2025 sales; Volkswagen and Stellantis each accounted for 10%. Thus the top three represented approximately **31%**. Essentially all revenue comes from automotive manufacturers or their supply chains. [S1, Note 2.]

Customer power is high because:

- OEM purchasing volumes are large relative to individual programs;
- contracts permit cancellation and do not assure full platform volumes;
- annual cost reductions are common;
- OEMs direct some supplier selections;
- price recovery can lag or fail to cover inflation; and
- OEMs can insource or resource future platforms.

Switching an active JIT program remains disruptive, but the OEM has stronger leverage when awarding the replacement platform or negotiating annual productivity reductions.

Important inputs include steel, aluminum, polyurethane chemicals, fabric, leather, vinyl and polypropylene. Adient generally has multiple suppliers but reports some sole-source, customer-directed or technically unique sources that can be difficult or expensive to replace. [S1, Item 1 and Item 1A.] Supplier bargaining power is consequently mixed: commodities and standard components may be contestable, while sole-source tooling, electronics, mechanisms and customer-directed inputs can exercise leverage during a shortage.

Adient reported $157 of factored receivables at June 2026 versus $185 at September 2025, and approximately $93 of supplier-financing obligations. [S2, cash-flow/liquidity discussion.] These programs affect working-capital timing and must be held consistent when forecasting cash conversion.

## Unit economics and capital returns

Adient does not disclose seats shipped, content per vehicle, contribution margin by program, program-specific engineering/tooling capital, customer lifetime value, or contract-level ROIC. Consequently, a reliable profit per seat or return per program cannot be calculated from public filings.

The best available public proxies are:

- FY2026 preliminary gross profit of $6.32 per $100 of sales;
- FY2026 preliminary adjusted EBITDA of $5.83 per $100;
- FY2026 capex of $2.05 per $100;
- filed TTM geographic adjusted EBITDA margins of 5.87% Americas, 2.57% EMEA and 13.35% Asia; and
- sales/average net PP&E of 10.80 times.

Scale raises asset utilization when plants are full, but operating leverage works sharply in reverse when vehicle volumes fall or an OEM ends a platform. The $333 FY2025 EMEA goodwill impairment and continued European restructuring are evidence that historical capital in that region did not earn its expected return. [S1, impairment and segment notes.]

## China and unconsolidated joint ventures

Adient reported 39 China plants, seven joint ventures, more than 40 customers and approximately 1,200 engineers. It served eight of the ten largest Chinese OEM groups; its FY2025 China sales mix was 68% wholly owned, 11% consolidated joint ventures and 21% unconsolidated joint ventures. [S10, slides 5-17.]

This is meaningful installed access, but the economics are complicated:

- unconsolidated affiliate revenue does not appear in Adient’s consolidated revenue;
- only Adient’s equity share of earnings appears in income;
- cash realization depends on affiliate dividends;
- JV partners may possess their own negotiating leverage; and
- local OEM and supplier growth can either expand Adient’s opportunity or displace legacy international-OEM programs.

Management reported that 70% of FY2025 China wins were with local Chinese OEMs. That is evidence of recent commercial access, not proof of future margin or durable share.

## Management and capital allocation

Jerome Dorlack has served as CEO since January 2024 after holding operating, purchasing and CFO roles. Mark Oswald remained CFO as of the valuation date; Peter Carlin was appointed to become CFO on November 16, 2026. [S6; S7.]

Capital allocation since FY2021 has included:

- using proceeds from the Yanfeng divestiture to reduce debt;
- refinancing and extending debt maturities;
- capital expenditure of $227-$311 annually over FY2022-FY2026;
- share repurchases of $65 in FY2023, $275 in FY2024, $125 in FY2025 and approximately $100 in FY2026;
- no ordinary dividend since its suspension in FY2019; and
- repeated restructuring, especially in EMEA.

On November 4, 2026, the board added $400 to repurchase authorization. Total authorization reached $1 billion, of which approximately $565 had been used, leaving about $435. [S9.]

The record is mixed. Debt maturities are safer and the share count has fallen, but borrowing costs remain high, net debt remains $1,466, and repeated European restructuring and impairment show that earlier capital did not consistently earn acceptable returns.

Executive annual incentives in FY2025 weighted adjusted EBITDA 40%, free cash flow 40% and transformation goals 20%. Long-term PSUs weighted return on sales 25%, cumulative free cash flow 25% and relative TSR 50%. These measures broadly align with operating and cash performance, but compensation-committee adjustments increased calculated outcomes in both the annual and completed PSU cycles, reducing metric discipline. CEO FY2025 compensation was $13.1 million and the ownership guideline was six times salary. [S6, compensation discussion and tables.]

## Governance and ownership

The January 2026 proxy reported eight directors, seven independent, with an independent chair. Peter Carlin subsequently resigned from the board in connection with the CFO transition, leaving seven directors; the company had not yet issued a new complete board-independence table by the valuation date. [S6, p. 13; S7.]

Reported beneficial owners were:

- BlackRock: 12.681 million shares, 16.2%, based on its March 31, 2025 filing;
- FMR: 6.798 million, 8.7%;
- Vanguard: 4.310 million, 5.5%, based on June 30 information;
- Dimensional Fund Advisors: 4.216 million, 5.4%;
- directors and executive officers as a group: under 1%, excluding unvested awards.

Dates differ because the proxy relies on each holder’s latest Schedule 13 filing. [S6, p. 46.]

The company reported no FY2025 related-person transaction requiring disclosure. PwC issued an unqualified opinion on the financial statements and internal control, identified goodwill impairment as a critical audit matter, and has served as auditor since 1957. No material weakness was reported. Adient was implementing a phased China ERP conversion, which deserves continuing controls scrutiny but had not caused a disclosed material weakness. [S1, Item 8 pp. 55-57 and Item 9A; S2, Item 4.]

The November 2026 NOL rights plan triggers when a person acquires 4.95% or more, subject to exceptions. It expires November 4, 2027 unless shareholders ratify it, in which case it may continue until November 4, 2029. The company said its U.S. tax attributes could offset approximately $3.5 billion of future taxable income. The plan may preserve tax assets but can also impede ownership accumulation or a change of control. [S9.]

## Litigation and regulation

Adient reported ordinary-course product, warranty, employment, environmental and commercial proceedings but no pending matter expected individually or collectively to have a material adverse effect at June 30, 2026. That is management’s assessment, not a guarantee. The disclosed environmental reserve was approximately $3 million. [S1, Item 3; S2, Note 14 and Part II Item 1.]

Relevant regulation and exposure include:

- **Product safety and recalls:** seating, structures, mechanisms and restraints are safety-critical. A defect can create recall, warranty and reputational costs even if contract indemnities exist.
- **Seat-belt reminders:** NHTSA’s April 2026 interim final rule superseded the January 2025 timetable and sets a unified September 1, 2028 compliance date for enhanced front- and rear-seat belt-reminder requirements. Earlier 2026/2027 dates are obsolete. [S14, pp. 1, 4-8.]
- **EU end-of-life vehicles:** the new EU framework entered into force August 13, 2026 and generally applies from September 1, 2028. Recycled-plastic requirements begin at 15% in 2032 and rise to 25% in 2036, with steel and aluminum measures expected later. Seat materials and traceability systems will require adaptation, but public information does not isolate the cost or potential content benefit to Adient. [S15.]
- **Tariffs and trade:** Adient may incur tariffs before contractually or commercially recovering them from customers. The June 2026 filing also discusses treatment of IEEPA-related refunds and customer pass-throughs. [S2, Item 2.]
- **Global minimum tax:** Adient said OECD Pillar Two was not expected to be material in FY2025, but the company has significant tax-loss attributes, valuation allowances and uncertain tax positions. [S1, tax-risk discussion.]
- **Labor:** plant closures and transfers require consultation, severance and execution across multiple jurisdictions.

## Outside evidence and contrary indicators

Outside sources were used only to identify questions; factual conclusions above were verified against primary evidence where possible.

- Reuters reported in April 2024 that Adient was transferring and eliminating European roles as part of a plan expected to run through FY2027. Later filings confirm the restructuring and its charges, though projected savings remain management expectations. [S17; verified by S1 and S2.]
- *Le Monde* reported Czech plant closures affecting more than 1,000 jobs and quoted Adient as citing long-term volume decline. This corroborates the EMEA capacity problem reflected in the filings and goodwill impairment. [S18; verified by S1.]
- Indeed showed an aggregate Adient rating of 3.1/5 from 1,268 ratings, including 2.7 for management and 2.8 for job security/advancement as of October 8, 2026. Reviews are self-selected and cannot establish company-wide employee conditions; they are only a lead concerning retention and restructuring execution. [S16.]
- Sell-side ratings, estimates, targets and the market quotation were not used.

---

# Competitive-advantage assessment

Adient has no evidence-supported broad patent, brand, data, network-effect, counter-positioning or funding moat. Its advantages are tied to installed operations and individual awarded programs.

The strongest barrier is the OEM’s cost and operational risk of changing a validated, sequenced seat supplier in the middle of a vehicle program. The benefit is retained program demand, not assured volume, price or margin. It ends when the program expires, is cancelled, is insourced, or the next platform is awarded elsewhere.

Its global plant and engineering footprint deters a new greenfield supplier because a challenger must replicate co-located capacity, validation, launch and quality systems. That barrier does not protect Adient from established global rivals with comparable footprints.

China’s JV and plant network provides installed customer access that is difficult to reproduce quickly, but its durability depends on continued partner alignment and the ability to follow the market from multinational to local OEMs.

Evidence against durability includes annual customer price reductions, cancellable awards, EMEA underutilization, local Chinese supplier growth, OEM insourcing, sole-source supplier leverage, regulatory/material changes, and repeated restructuring.

---

# Source register

All sources were retrieved on **November 10, 2026, approximately 15:00-15:35 CST**.

- **S1 — Adient plc, “FY2025 Form 10-K,” filed November 18, 2025.** Cover; Item 1 pp. 4-7; Item 1A pp. 9-23; Item 3 p. 29; Item 7; Item 8 pp. 55-62; Notes 2, 8, 9, 14 and 17 pp. 66-100. [SEC filing](https://www.sec.gov/Archives/edgar/data/1670541/000167054125000152/adnt-20250930.htm)
- **S2 — Adient plc, “Q3 FY2026 Form 10-Q,” filed August 5, 2026.** Cover; statements pp. 3-6; tax, affiliate, financing and restructuring notes; Note 18 pp. 42-44; Items 1, 2 and 4 pp. 49-50. [SEC filing](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000093/adnt-20260630.htm)
- **S3 — Adient plc, “FY2023 Form 10-K,” filed November 17, 2023.** Consolidated statements, cash-flow statements and restructuring, divestiture, pension, financing and segment reconciliations covering FY2021-FY2023. [SEC filing](https://www.sec.gov/Archives/edgar/data/1670541/000167054123000153/adnt-20230930.htm)
- **S4 — Adient plc, “Fourth Quarter and Full-Year 2026 Financial Results,” Exhibit 99.1 furnished November 4, 2026.** Consolidated financial tables, cash flow, segment results and non-GAAP reconciliations. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000114/a11042026adientform8-kex991.htm)
- **S5 — Adient plc, “Q4 FY2026 Earnings Presentation,” November 4, 2026.** Slides 13-18, particularly debt composition, cash timing and FY2027 guidance. [Investor presentation](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf)
- **S6 — Adient plc, “2026 Proxy Statement,” filed January 20, 2026.** pp. 2, 13-15, 46 and executive-compensation discussion/tables. [SEC filing](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000011/adnt-20260120.htm)
- **S7 — Adient plc, “Form 8-K—CFO Transition,” filed September 17, 2026.** Item 5.02. [SEC filing](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000105/adnt-20260917.htm)
- **S8 — Adient plc, “Form 8-K—Term Loan Refinancing,” filed August 20, 2026.** Items 1.01 and 2.03. [SEC filing](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000100/adnt-20260820.htm)
- **S9 — Adient plc, “Form 8-K—NOL Rights Agreement,” and related November 4, 2026 release.** Agreement trigger/expiry; release discussion of NOLs and repurchase authorization. [SEC filing](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000115/adnt-20261104.htm) and [company release](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000115/adientnolreleasenov2026.htm)
- **S10 — Adient plc, “J.P. Morgan China Summit Presentation,” furnished May 21, 2026.** Slides 5-17. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000066/jpmorganchinasummit_adie.htm)
- **S11 — Lear Corporation, “FY2025 Form 10-K.”** Item 1 pp. 8-10 and seating segment results. [SEC filing](https://www.sec.gov/Archives/edgar/data/842162/000084216226000011/lear-20251231.htm)
- **S12 — Forvia, “FY2025 Results,” February 24, 2026.** pp. 9-10, Seating sales and operating income. [Company results](https://www.forvia.com/sites/default/files/2026-02/2026%2002%2024%20FY2025%20RESULTS%20ENG.pdf)
- **S13 — Magna International, “2024 Annual Report.”** pp. 10-14, Seating Systems sales and adjusted EBIT. [Company annual report](https://www.magna.com/docs/default-source/financial-reports-public-filings/annual-reports/2024-annual-report---magna---aoda.pdf)
- **S14 — NHTSA, “Federal Motor Vehicle Safety Standards; Occupant Crash Protection, Interim Final Rule,” April 6, 2026.** pp. 1 and 4-8, scope and September 1, 2028 compliance date. [Federal Register public-inspection PDF](https://public-inspection.federalregister.gov/2026-06614.pdf)
- **S15 — European Commission, “End-of-life vehicles.”** Regulation effective/application dates and recycled-content framework. [Commission page](https://environment.ec.europa.eu/topics/waste-and-recycling/end-life-vehicles_en)
- **S16 — Indeed, “Adient Employee Reviews.”** Aggregate ratings, updated October 8, 2026; self-selected review evidence. [Indeed](https://www.indeed.com/cmp/Adient/reviews)
- **S17 — Reuters, “Auto supplier Adient cuts jobs, transfers roles in Europe to shave costs,” April 22, 2024.** European restructuring and stated plan. [Reuters story syndicated by MarketScreener](https://www.marketscreener.com/quote/stock/ADIENT-PLC-31763210/news/Auto-supplier-Adient-cuts-jobs-transfers-roles-in-Europe-to-shave-costs-46492172/)
- **S18 — *Le Monde*, “Germany’s economic crisis is weighing on Central Europe,” February 13, 2025.** Czech plant-closure discussion. [Le Monde](https://www.lemonde.fr/en/economy/article/2025/02/13/germany-s-economic-crisis-is-weighing-on-central-europe_6738102_19.html)

---

## Baseline

| Line | Latest fiscal year FY2025 | Current YTD 9M FY2026 | Prior-year YTD 9M FY2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 14,535 | 11,438 | 10,847 | **15,126** |
| Net income attributable to common | (281) | 30 | (299) | **48** |
| Depreciation and amortization | 325 | 246 | 242 | **329** |
| Capital expenditures | 245 | 205 | 166 | **284** |
| Trade working-capital investment | (37) | 36 | 10 | **(11)** |
| Stock compensation expense | 32 | 26 | 20 | **38** |
| Net borrowing | (7) | (9) | (7) | **(9)** |
| Mechanical owner cash before normalization and other reinvestment | — | — | — | **95** |

## Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Awarded, validated and tooled vehicle programs | Switching costs and lock-in | Retains demand during an active platform and reduces mid-program displacement risk | Changing a JIT seating supplier requires new tooling, validation, launch work, sequencing changes and risks stopping the OEM’s assembly line | Customer cancellation or resourcing, insourcing, model/platform end, quality failure; customer-payment amortization indicates roughly 3-7-year program economics but contracts may end sooner | **Time-boxed** |
| Global JIT manufacturing and engineering footprint | Efficient scale and entry deterrence | Makes Adient eligible for large global programs and reduces logistics/coordination cost at sufficient plant utilization | Roughly 200 installed facilities, OEM-adjacent JIT operations, engineering, tooling, quality certification and launch systems require large sunk investment and accumulated operating capability | Sustained underutilization, OEM insourcing, established rivals taking programs, local entrants achieving equivalent scale, or production technology making co-location less important | **Structural**, but only against greenfield entrants—not established global rivals |
| China plant, JV and customer network | Distribution and ecosystem control | Provides access to multinational and local Chinese OEM programs and affiliate earnings | Existing 39-plant/seven-JV footprint, partner relationships, engineering presence and relationships with eight of the ten largest Chinese OEM groups cannot be replicated quickly by an outside entrant | JV dissolution or conflict, loss of local-OEM relevance, OEM insourcing, local rivals matching the network, or affiliate cash no longer reaching Adient | **Outcome-dependent** on partner access and successful local-OEM transition |

## Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Patents and proprietary designs | Adient states no individual patent or patent group is critical; no demonstrated exclusivity or price premium | Product merit and execution risk; nowhere in terminal moat assumptions |
| Seat quality, safety, comfort and innovation | Product merit competitors can match unless protected; no measured premium or uniquely retained demand shown | Program-win and loss considerations |
| EV, autonomous-driving and cockpit redesign opportunity | Market opportunity attracts the same established and local competitors | Industry demand and product-mix questions |
| Recent program wins and China local-OEM wins | Contingent/unproven until launched at profitable volume | Commercial execution and future-volume evidence |
| R&D spending, automation, vertical integration and management expertise | Capability claim without comparative proof of unit cost, yield, quality or cycle time that rivals cannot match | Margin execution and reinvestment requirements |
| Revenue scale, market share, installed base and adjusted EBITDA margin | Results mistaken for causes; only the underlying JIT footprint and program switching costs qualify | Scale and current competitive position |
| Customer and geographic diversification | Cushion that reduces single-customer failure risk but blocks no rival; top three customers still represent about 31% | Risk and cash-flow volatility |
| Liquidity and undrawn ABL | Cushion; established competitors can also access capital, while Adient’s high coupons show no cheaper-funding advantage | Funding and refinancing risk |
| Customer-funded engineering and upfront payments | Commercial support that competitors can negotiate; payments also reduce future reported revenue | Working capital, launch funding and contract economics |
| Raw-material purchasing scale | No comparative unit-cost evidence; commodities and customer-directed inputs remain accessible to rivals | Input-cost/recovery sensitivity |
| Regulatory compliance and material traceability | Necessary to compete but certifications are obtainable by incumbent rivals | Compliance cost and program eligibility |
| Long OEM relationships | Relationship alone is not lock-in; awards remain cancellable and next-generation platforms are competed | Program-award probability evidence |
| Brand | No measured B2B price premium or customer preference independent of program qualification | Nowhere absent new evidence |
| Network effects | One customer’s use does not materially increase the product’s value to another customer | Nowhere |
| Proprietary data/evidence base | No evidence of exclusive data improving the product in a way rivals cannot reproduce | Nowhere |
| Cornered resource | No exclusive material, site, talent or licence identified | Supplier and execution risk |
| Counter-positioning | Business model is broadly similar to incumbent seating suppliers | Nowhere |
| Structural funding advantage | Debt coupons and leverage indicate no below-market or uniquely available funding | Funding risk |
| EMEA restructuring savings | Contingent operational improvement; repeated restructuring shows the benefit has not yet become a durable barrier | Margin execution |
| NOL rights plan and tax attributes | Balance-sheet cushion subject to future taxable income; rights plan protects value but can impede control transactions | Tax cash flow and governance |

## Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Can EMEA earn an adequate return after restructuring? | Filed TTM margin was 2.57%; FY2025 included a $333 goodwill impairment and restructuring continued into FY2026. [S1 Note 17; S2 Note 18; S4.] | FY2027-FY2029 segment margin, cash restructuring, plant utilization, program wins/losses and a disclosed bridge from savings to cash profit |
| Is Asia’s 13% reported margin sustainable and cash-convertible? | Margin includes equity income while affiliate sales are excluded; 9M affiliate sales fell but net income held roughly flat. [S2 Notes 7 and 18.] | Affiliate-level revenue, margin, capital, dividends, ownership terms and customer/platform concentration |
| Can China local-OEM wins replace multinational-OEM exposure profitably? | 70% of FY2025 China wins were with local OEMs; Adient has 39 plants and seven JVs. [S10.] | Launched revenue, content, pricing, contribution margins and actual cash returns from those programs |
| How much of FY2026 cash flow was timing rather than repeatable cash generation? | Management identified roughly $60 favorable FY2026 working-capital timing and a separate $35 FY2027 affiliate-dividend timing headwind. [S5 slides 13, 18.] | FY2027 working-capital cash flow, factoring balances, supplier-finance balances and affiliate dividends |
| What are contract-level unit economics and ROIC? | Public filings omit seats, content, contribution, tooling/engineering capital and program-level return | Program-level revenue, contribution margin, engineering/tooling investment, warranty and launch cash flows |
| How much annual price-down is offset by productivity, mix and recoveries? | Contracts commonly require annual reductions; input recoveries can lag or be incomplete. [S1 Note 2 and Item 1A.] | Quantified annual price/productivity/material bridges by region and customer |
| What cash is genuinely excess and distributable? | Cash was $886; no quantified restricted/trapped cash was disclosed. The $600 operating minimum is a judgment | Legal-entity cash, repatriation restrictions, seasonal trough liquidity, collateral and customer/supplier cash requirements |
| What is the exact diluted share count after FY2026 repurchases? | 74.8 million period-end shares plus 1.3 million disclosed award dilution supports a 76.1 million estimate. [S4.] | FY2026 10-K cover, equity-award footnote and post-year-end repurchase disclosure |
| Is the repeated restructuring burden economically recurring? | Restructuring or impairment appeared in every examined fiscal year | Cash charges, facility actions and savings after the FY2026 plan is substantially complete |
| Are launch, quality and labor conditions weakening execution? | No material control weakness or litigation was disclosed, but self-selected employee reviews flag management/job-security concerns. [S1; S2; S16.] | Customer scorecards, warranty/recall data, launch-cost disclosure, turnover, vacancy and absenteeism metrics |
| What is Adient’s current global and regional market share? | Adient does not publish a reliable current share; Lear estimates 26% of complete seating for itself. [S1; S11.] | Independent platform-by-platform production and supplier-award data |
| Will new safety and recycled-content rules add profitable content or only cost? | NHTSA compliance is due September 1, 2028; EU recycled-content requirements phase in from 2032. [S14; S15.] | Awarded content, customer reimbursement terms, required capex/R&D and incremental margin disclosures |