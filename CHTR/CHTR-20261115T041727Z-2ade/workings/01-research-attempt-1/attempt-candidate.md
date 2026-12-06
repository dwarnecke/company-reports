# Charter Communications, Inc. (NASDAQ: CHTR) — Research stage

## Research conclusion

Charter is now a materially larger but more financially complex company following its August 2026 Cox acquisition. Its defensible competitive position rests principally on the sunk cost, local density and replacement difficulty of its fixed network—not on customer contracts, brand, proprietary technology or network effects. That barrier remains real, but its economic benefit is being eroded by fiber construction, fixed-wireless access, satellite service, weak customer satisfaction and continued broadband customer losses.

Three findings are especially important for the later valuation stages:

1. The statutory trailing twelve months are not representative of the current company. They contain only roughly six weeks of Cox operations, while the current pro forma footprint is 70.7 million passings, 36.7 million customer relationships and 34.3 million Internet customers. Statutory and pro forma figures must not be mixed.

2. The $6.326 billion Q3 2026 franchise impairment reverses the latest annual filing’s conclusion that no impairment existed. Charter attributed it to lower expected customer and revenue growth and higher replacement cost. The remaining legacy Charter reporting unit had only an 8% estimated cushion; a 50-basis-point discount-rate increase would eliminate that cushion and produce an estimated further $1.9 billion impairment.

3. Charter produced only $2.102 billion of reported TTM owner cash flow before acquisition reinvestment under the prescribed bridge, and negative $2.056 billion after the $4.158 billion Cox cash purchase. These are unnormalized amounts: TTM net income contains the franchise impairment and debt-exchange gain, while statutory revenue and cash flow contain only a partial Cox period.

No market quote, sell-side target, consensus estimate or reverse DCF was used. No outcomes or probabilities are assigned in this stage.

### Figure classification

- **S** — sourced fact.
- **D** — amount or ratio derived from sourced inputs.
- **J** — analytical judgment.
- Unless otherwise indicated, dollar amounts are USD millions.
- All sources were last retrieved on **2026-11-14 at 22:31 CST**.

The reproducible calculations, including a successful `2 + 3 = 5` decimal-arithmetic test and input assertions, are in [01-research-calculations.ps1](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261115T041727Z-2ade/workings/01-research-calculations.ps1).

---

## Valuation date and security

**Valuation date:** **November 14, 2026**. This is the local date returned by PowerShell in America/Chicago: `2026-11-14T22:31:12-06:00`. **S**

**Security:** Charter Communications, Inc. **Class A common stock**, par value $0.001, listed on the **Nasdaq Global Select Market** under **CHTR**. Charter also has one Class B and one Class C common share outstanding and a separately quoted preferred security, CHTRP; those are not the security named by the ticker in this assignment. [P1]

At September 30, 2026:

| Share measure | Shares | Type |
|---|---:|---|
| Class A common | 114,433,916 | S |
| Class B and C common | 2 | S |
| Restricted stock included in outstanding common | 20,304 | S |
| Total outstanding common | 114,454,222 | D |
| Exchangeable CCH partnership units | 61,665,168 | S |
| As-converted/as-exchanged shares | 176,119,390 | D |
| RSUs and treasury-stock-method options | 1,262,770 | S |
| **Best-supported fully diluted count** | **177,382,160** | **D** |

The 177.382 million count is the best-supported diluted count at the valuation date because it includes publicly traded shares, Cox and Advance/Newhouse exchangeable interests, restricted stock, RSUs and options. It is dated September 30; no later company filing supplied a full equivalent bridge through November 14. [P5]

Post-transaction economic ownership was approximately 63.2% other Charter holders, 26.2% Cox and 10.6% Advance/Newhouse. These are economic interests, not identical voting percentages. **D** [P4, P5]

---

# Baseline financial inputs

## Trailing twelve months

The statutory TTM is FY2025 plus nine months ended September 30, 2026 less nine months ended September 30, 2025. The calculations were independently rerun and asserted in the PowerShell working. [P1, P2]

| Line | Calculation | TTM | Type |
|---|---:|---:|---|
| Revenue | 54,774 + 42,045 − 41,173 | **55,646** | D |
| Net income attributable to Charter shareholders | 4,987 + 58 − 3,655 | **1,390** | D |
| Depreciation and amortization | 8,711 + 7,029 − 6,517 | **9,223** | D |
| Capital expenditures | 11,659 + 8,753 − 8,324 | **12,088** | D |
| Working-capital investment | 653 − 206 − 243 | **204** | D |
| Stock compensation expense | 673 + 518 − 530 | **661** | D |

Working-capital investment is narrowly defined from the cash-flow statement as the cash use from accounts receivable, prepaid/other assets, and accounts payable/accrued/other liability changes, net of acquisition accounting:

- FY2025: `−(−416 − 517 + 280) = 653`.
- 9M2026: `−(−216 − 284 + 706) = −206`, a cash release.
- 9M2025: `−(−334 − 355 + 446) = 243`.
- TTM: `653 + (−206) − 243 = 204`.

This definition avoids treating acquired working capital as organic investment but does not capture every possible operating liability, device-financing or integration timing effect. **D/J**

## Owner cash-flow bridge

The required bridge starts with common net income, already after interest, noncontrolling interests and SBC expense. SBC is therefore not added back.

| Owner cash-flow bridge | TTM | Type |
|---|---:|---|
| Net income attributable to Charter shareholders | 1,390 | D |
| Plus D&A | 9,223 | D |
| Less capex | (12,088) | D |
| Less working-capital investment | (204) | D |
| Plus net borrowing | 3,781 | D |
| **Owner cash before identified acquisition reinvestment** | **2,102** | **D** |
| Less Cox cash purchase, net of cash acquired | (4,158) | S |
| **All-in reported owner cash flow** | **(2,056)** | **D** |

Net borrowing is cash borrowing under long-term debt and the EIP facility less long-term-debt repayments:

- FY2025: `15,485 + 375 − 14,797 = 1,063`.
- 9M2026: `25,010 + 247 − 21,149 = 4,108`.
- 9M2025: `12,019 + 292 − 10,921 = 1,390`.
- TTM: `1,063 + 4,108 − 1,390 = 3,781`. **D**

This is a reported, not normalized, bridge. It excludes noncash Cox debt assumed and does not reclassify the separately reported deferred-payment program because its gross borrowing and repayment components are not provided. The $4.158 billion Cox cash payment is counted once as identified reinvestment. [P1, P2]

## Five-year history

These audited periods span FY2021–FY2025. The 2025 10-K supplies 2023–2025 and the 2023 10-K supplies 2021–2023. [P2, P3]

| Fiscal year | Revenue | Operating margin | Common NI margin | D&A / revenue | Capex / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2025 | 54,774 S | 23.57% D | 9.10% D | 15.90% D | 21.29% D | 1.19% D | 1.23% D |
| 2024 | 55,085 S | 23.81% D | 9.23% D | 15.74% D | 20.46% D | 1.90% D | 1.18% D |
| 2023 | 54,607 S | 23.00% D | 8.35% D | 15.92% D | 20.35% D | 0.82% D | 1.27% D |
| 2022 | 54,022 S | 22.14% D | 9.36% D | 16.48% D | 17.36% D | 0.73% D | 0.87% D |
| 2021 | 51,682 S | 20.37% D | 9.01% D | 18.08% D | 14.77% D | (0.31)% D | 0.83% D |

Revenue ceased growing materially after 2022. Operating margin improved, but the capital burden rose much faster: capex increased from 14.8% of revenue in 2021 to 21.3% in 2025. The decline in D&A as a percentage of revenue does not by itself establish lower maintenance needs because recent network and rural construction may not yet be fully represented in depreciation. **D/J**

SBC has remained modest relative to revenue but is already included in common net income and owner cash flow. It must not be added back in valuation. **S**

## Current company guidance and targets

Management’s current disclosed targets are:

- Approximately **$13.0 billion of 2026 capital expenditures**, excluding transition capex. **S**
- At least **$1 billion of Cox cost synergies** and a separate **$2 billion annualized operating-cost reduction target** over approximately 18 months. These are management targets, not demonstrated savings. **S**
- Net leverage of **3.93×** at Q3 2026, excluding transition adjustments, with a target of approximately **3.5× within three years** and an expectation of debt reduction. **S** [P1, P4, P6]

No company revenue, broadband-customer or owner-cash guidance was located that should substitute for later-stage outcome assumptions.

---

# Non-recurring and volatile items

## Items affecting the TTM

| Item | TTM amount | Financial-statement location | Treatment |
|---|---:|---|---|
| Franchise impairment | 6,326 expense S | Impairment expense | Noncash and non-recurring in form; economic warning should not be ignored |
| Restructuring and special charges | 239 expense D | Operating expenses | Normalize only after separating enduring cost reductions from recurring reorganization |
| Merger and acquisition expense | 245 expense D | Operating expenses | Cox transaction-related |
| Loss on sale/retirement of assets | 20 expense D | Operating expenses | Net amount; components differ in recurrence |
| Transition expense | 180 expense D | Operating expenses | Acquisition/integration-related |
| Debt extinguishment | 1,630 gain D | Other income/expense | Non-operating and non-recurring |
| Equity-method/Xumo losses | approximately 304 loss D | Other expense | Not treated as a one-off; recurring investment losses unless separately valued |

The $6.326 billion franchise impairment carried an associated approximately $1.6 billion deferred-tax benefit. It should not simply be reversed without preserving the economic information in the impairment test. [P1]

The $1.630 billion TTM debt-extinguishment gain arose principally from the August 2026 debt exchange, supplemented by open-market repurchases; it is not operating cash generation. [P1]

## Historical non-recurring items

Positive numbers are expenses or losses; negative numbers are gains.

| Item | 2025 | 2024 | 2023 | 2022 | 2021 | Source/detail |
|---|---:|---:|---:|---:|---:|---|
| Special/restructuring charges | 157 | 139 | 198 | 273 | 249 | S; restructuring, litigation and other special items were not always separately quantified |
| M&A expense | 129 | — | — | — | — | S; principally Cox |
| Loss/(gain) on asset sale or retirement | 130 | (12) | (251) | 8 | 80 | S; 2025 included a $90 impairment, 2023 included a $262 tower-sale gain, and 2021 included a $36 impairment |
| Debt-extinguishment loss/(gain) | (28) | 1 | (3) | 3 | 144 | S |
| Transition expense separately disclosed | 19 | not separately disclosed | not separately disclosed | not separately disclosed | not separately disclosed | S |
| Franchise impairment | — | — | — | — | — | S; the first material recorded amount in this review is Q3 2026 |

The 2022 special-charge disclosure says that a nonstrategic impairment was partly offset by a pension-settlement gain, but the gross components needed for independent normalization were not separately provided. Derivative and pension gains/losses were also volatile during 2021–2025, but they are not labeled categorically non-recurring because the associated exposures continue. [P2, P3]

---

# Balance sheet, debt and excess assets

## Debt and financing

At September 30, 2026, Charter reported:

- Debt principal of **$108.574 billion** and balance-sheet carrying debt of approximately **$107.052 billion**. **S**
- Fair value of approximately **$92.622 billion**, below principal because much of the fixed-rate debt traded below par. **S**
- A separately reported **$1.696 billion EIP receivables-financing facility**, secured by approximately $2.4 billion of receivables and associated with $43 million of restricted cash. **S**
- A separate **$1.180 billion deferred-payment short-term borrowing balance**. **S**
- Approximately **87% fixed-rate debt** and a **5.3% blended cost**. **S** [P1, P5]

| Principal maturity | Amount | Type |
|---|---:|---|
| Remainder of 2026 | 75 | D |
| 2027 | 2,305 | D |
| 2028 | 6,516 | D |
| 2029 | 7,183 | D |
| 2030 | 16,588 | D |
| Thereafter | 75,907 | D |
| **Total** | **108,574** | **D** |

The 2030 maturity concentration and the large post-Cox debt load make refinancing conditions and actual deleveraging central later-stage questions. The EIP facility’s final maturity is November 2030 and is outside the table above. [P1]

The Cox acquisition included assumed debt and multiple equity-like instruments. The preliminary purchase allocation recorded approximately $10.165 billion of acquired long-term debt on a carrying-value basis, within an approximately $15.197 billion purchase price. Those noncash assumed liabilities are not included as TTM cash borrowing. [P1]

## Excess assets

| Asset | Amount | Treatment |
|---|---:|---|
| Unrestricted cash | 573 S | Starting cash balance |
| Minimum operating cash | (500) J | Lower end of Charter’s recent $459–$709 year-end cash range, considering current operating scale |
| **Excess cash** | **73 D** | Separately valued asset candidate |
| Restricted cash | 43 S | Excluded |
| 2025 equity and other investments | 597 S | No excess-asset credit |

The $500 million minimum operating balance is a judgment, not company guidance. It is near the lower end of historical cash balances and avoids assuming the company can distribute nearly all liquidity while operating a much larger post-Cox business.

Charter’s reported investments included a loss-making 50/50 Xumo interest with Comcast and other strategic holdings. They lack a current independently realizable value and are operationally connected to video, advertising and distribution strategy, so no excess-asset value is credited at this stage. [P2]

---

# Company investigation

## Business model

Charter sells broadband connectivity and related communications services primarily under the Spectrum brand. Its single reportable segment combines:

- Residential Internet, mobile, video and voice.
- Small-business connectivity.
- Enterprise fiber, managed-network and communications services.
- Advertising.
- Local news and regional sports programming.
- Device sales and other ancillary services. [P2]

### 2025 revenue composition

| Product or activity | Revenue | Type |
|---|---:|---|
| Residential Internet | 23,765 | S |
| Residential mobile | 3,762 | S |
| Residential video | 13,703 | S |
| Residential voice | 1,350 | S |
| Commercial | 7,315 | S |
| Advertising sales | 1,468 | S |
| Other | 3,411 | S |
| **Total** | **54,774** | **S** |

Residential and small-business customers generally receive monthly service, are billed in advance and can cancel without contractual penalty. Promotions usually step up to standard pricing over time. Revenue therefore has recurring billing characteristics but little contractual customer lock-in. [P2]

The key owner-cash drivers are:

- Customer relationships and penetration of passed premises.
- Internet ARPU, promotional roll-offs and retention discounts.
- Mobile attachment and the balance between Wi-Fi/offload traffic and wholesale MVNO traffic.
- Video subscriber attrition versus programming-cost savings.
- Commercial connections and service mix.
- Programming, Verizon MVNO and customer-service costs.
- Network evolution, rural construction and maintenance capex.
- Interest expense, refinancing and debt repayment.
- Device receivables, payables and other working-capital timing.

### Cox transaction and comparability

The Cox transaction closed on August 19, 2026, and statutory results include Cox only from August 20. Charter paid cash, issued common and preferred partnership interests and assumed Cox debt. [P1, P7]

Current pro forma operating scale is:

| Metric | Q3 2026 pro forma | Type |
|---|---:|---|
| Revenue, LTM basis | 66.5 billion | S |
| Adjusted EBITDA, LTM basis | 27.3 billion | S |
| Passings | 70.7 million | S |
| Customer relationships | 36.7 million | S |
| Internet customers | 34.3 million | S |
| Mobile lines | 13.5 million | S |
| Video customers | 13.8 million | S |

The statutory TTM revenue of $55.646 billion must not be divided by these pro forma customer counts to infer ARPU.

## Unit economics

Available data support only partial unit-economics estimates:

| Metric | Calculation | Result | Type |
|---|---|---:|---|
| Customer relationships / passings | 36.7 / 70.7 | 51.91% | D |
| Internet customers / passings | 34.3 / 70.7 | 48.51% | D |
| Annualized legacy Charter residential revenue per relationship | $117.85 × 12 | $1,414.20 | D |
| Q3 pro forma adjusted EBITDA margin proxy | 6,587 / 16,505 | 39.91% | D |

These are not customer contribution margins or returns on capital. Charter does not disclose, at a decision-useful consolidated level:

- Customer acquisition cost.
- Churn by tenure, promotional cohort or competitive overlap.
- Gross margin by Internet, mobile, video or commercial product.
- Maintenance versus expansion and network-upgrade capex.
- Incremental rural-build returns.
- Mobile wholesale cost or Wi-Fi/offload savings.
- Return on capital by geographic network.

Consequently, a defensible customer lifetime value or incremental network ROIC cannot yet be established. This is a material missing input for later stages.

## Network and suppliers

Charter’s fixed network uses a fiber backbone and predominantly hybrid fiber-coaxial last-mile infrastructure. Management is upgrading the network through DOCSIS 4.0 and related high-split projects rather than replacing the full last mile with fiber. That can preserve a replacement-cost advantage if performance remains competitive, but it is an execution claim until cost, reliability and retention results are demonstrated. [P2]

Since 2022, Charter reported approximately $7.7 billion of rural investment and about 1.3 million activated rural passings, supported in part by more than $2 billion of awarded government support. Grants reduce Charter’s funding burden but do not themselves exclude rivals. [P2]

Important supplier dependencies are:

- **Verizon:** principal mobile virtual-network operator for consumer mobile.
- **T-Mobile:** multi-year mobile-network arrangement for business services.
- **Programming suppliers:** generally paid per subscriber under written contracts, with volume and penetration discounts; continued supplier consolidation increases bargaining power.
- **Pole owners and municipalities:** access and rights-of-way are necessary for network operation.
- **Equipment and device suppliers:** relevant to network upgrades and customer equipment.

At December 2025, disclosed programming commitments totaled approximately **$17.122 billion**. Charter paid approximately $526 million of franchise fees and $273 million of pole-rental expense in 2025. [P2]

The mobile offering can improve bundle retention and utilize Charter’s Wi-Fi network, but Charter does not own a nationwide mobile radio-access network. Its mobile economics therefore remain partly dependent on terms negotiated with nationwide carriers.

## Industry and competitors

The fixed broadband market remains locally concentrated because cable and telephone networks historically occupy different franchise territories. The FCC found only 37,498 overlapping locations between pre-merger Charter and Cox—less than 0.09% of their combined 44.1 million locations—and noted that those overlapping locations had at least one other 100/20 Mbps provider. This supports local efficient scale but also shows that the Cox transaction chiefly enlarged geographic reach rather than removing a direct facilities-based competitor. [G2]

Nationally, the FCC reported 122.383 million residential connections capable of at least 10/1 Mbps as of June 2025:

| Technology | Connections/share | Significance |
|---|---:|---|
| Coaxial cable | 69.085 million / approximately 56% | Still largest, but down from approximately 69% in June 2021 |
| Fiber | approximately 29% | Principal high-capacity wireline substitute |
| Fixed wireless | approximately 8% | Lower-last-mile-cost entrant |
| Other, including satellite and legacy technologies | approximately 6% | Includes increasingly credible satellite substitution |

The technology mix demonstrates that cable’s barrier remains substantial but is eroding. [G1]

### Major competitors

Customer definitions and dates differ, so these are scale indicators rather than directly additive market shares.

| Company | Latest primary-source customer measure | Date |
|---|---|---|
| Charter/Cox | 34.3m pro forma Internet customers; Q3 loss of 233,000 | Q3 2026 |
| Comcast | 28.343m domestic residential broadband customers; Q3 loss of 144,000; 59.712m passings | Q3 2026 |
| AT&T | 16.248m Internet connections: 13.310m fiber and 2.938m fixed wireless; Q3 additions of 769,000 | Q3 2026 |
| Verizon | 17.4m broadband connections; Q3 additions of 314,000 | Q3 2026 |
| T-Mobile | 9.447m broadband customers, including 8.450m 5G and 0.997m fiber | Q4 2025 |

Charter disclosed terrestrial-network overlap with AT&T at approximately 27% of its footprint and Verizon at approximately 16%, in addition to fixed wireless, satellite and remaining DSL competition. [P2, C1–C4]

Entry barriers differ by technology:

- A new wireline network requires large sunk construction expense, pole and right-of-way access, permits and sufficient local density.
- Government-subsidized and open-access fiber can overcome part of that economic barrier.
- Fixed wireless reuses an existing mobile radio network, avoiding a new wired last mile.
- Low-earth-orbit satellite bypasses local infrastructure entirely, though capacity and pricing constraints remain.
- Video has limited barriers because streaming alternatives are widely available.
- Mobile incumbents retain the nationwide spectrum and radio-network infrastructure Charter lacks.

## Customers and bargaining power

Charter has no disclosed material single-customer concentration. Residential and small-business demand is spread over millions of customers, which limits individual-customer concentration risk. **S/J**

Customer bargaining power is nevertheless meaningful because:

- Most residential services can be cancelled monthly without penalty.
- Fiber, fixed wireless and satellite alternatives are expanding.
- Promotional roll-offs can provoke retention calls and discounts.
- Video substitutes are abundant.
- Bulk multifamily agreements protect only a subset of locations.

At September 2026, Charter reported 101,800 customers more than 60 days past due, 11,700 more than 90 days past due and 17,700 more than 120 days past due. The filing does not establish a material credit-loss problem, but the figures should be followed as potential affordability indicators. [P6]

### Outside evidence

Outside evidence was used only to identify issues and was not used to choose assumptions or probabilities:

- The 2026 American Customer Satisfaction Index scored Spectrum Internet at **71**, equal to the non-fiber ISP average and below Verizon 5G at 79, T-Mobile at 78 and Starlink at 76. This does not evidence a measurable Spectrum brand premium. [O1]
- J.D. Power’s 2026 study reported materially higher average satisfaction and perceived affordability for fixed wireless than wired Internet. The survey covered 31,548 respondents but is not a company filing or regulator measurement. [O2]
- Nonrepresentative Reddit comments describe repeated promotional-price expiration and retention calls. The individual accounts are unverified; the underlying mechanism is verified by Charter’s own disclosure that promotional prices generally step toward standard rates. [O3]

## Management and capital allocation

Christopher Winfrey has been CEO since December 2022, after serving as Charter’s CFO and COO. Kevin Howard became interim CFO on October 15, 2026, after Jessica Fischer resigned to pursue another opportunity; Charter said the departure was not the result of a disagreement concerning operations, policies or practices. [P8, P9]

### Incentives

For 2026, the CEO’s disclosed compensation framework included:

- $2.5 million salary.
- Target annual bonus of 300% of salary.
- Approximately $23 million target long-term incentive.
- An additional approximately $6 million option award. [P9]

Annual incentive weightings were approximately:

- Revenue: 15%.
- Adjusted EBITDA: 55%.
- Strategic objectives, including free cash flow and operating priorities: 30%.

This framework emphasizes EBITDA, cash generation and share price. It does not directly disclose a quantified leverage, customer-retention or return-on-invested-capital hurdle. **S/J**

### Capital allocation record

| Use of capital | Evidence |
|---|---|
| Treasury-stock purchases, 2021–2025 | $35.268 billion D |
| Shares/units repurchased since 2016 through Q3 2026 | 188.1 million for $80.6 billion S |
| 2025 capex | $11.659 billion S |
| 2026 capex guidance | Approximately $13.0 billion excluding transition capex S |
| Rural construction since 2022 | Approximately $7.7 billion S |
| Cox cash acquisition payment | $4.158 billion net of cash acquired S |
| Xumo | Continuing equity-method losses and funding exposure S |

Buybacks were very large relative to the company’s subsequent balance-sheet capacity, while organic revenue stagnated and capex increased. The Cox transaction then issued substantial new economic interests and increased debt. The later stages should evaluate buybacks on realized per-share owner cash and leverage outcomes rather than the number of shares retired in isolation.

Charter does not pay a regular common dividend. Cash returns historically centered on repurchases, but management now says deleveraging toward 3.5× is the near-term priority. [P1, P2]

## Governance and ownership

The Cox transaction materially changed governance:

- Cox received approximately 26.2% economic ownership.
- Advance/Newhouse retained approximately 10.6%.
- Cox and Advance/Newhouse each obtained board-nomination rights subject to continuing ownership thresholds.
- Cox ownership and voting are capped under the transaction agreements.
- Alex Taylor became chair for an initial three-year period, with Eric Zinterhofer as lead independent director. [P4, P7]

Pre-transaction proxy ownership is now stale but provides public-holder context. At February 20, 2026, disclosed holders included Liberty Broadband at 29.07%, Advance/Newhouse at 13.21%, Dodge & Cox at 10.34%, Vanguard at 7.26% and State Street at 5.64%; directors and executive officers as a group held approximately 1.10%. Liberty’s position was subsequently eliminated/restructured through the Cox-related transactions, so those percentages must not be treated as current. [P9]

Related-party and aligned-party exposures include:

- Partnership-unit exchange and registration rights.
- Tax-receivable arrangements.
- Share-repurchase rights and ownership caps.
- Cox and Advance/Newhouse board rights.
- Charter’s 50/50 Xumo venture with Comcast.
- Approximately $154 million of 2025 payments to equity-method investees. [P2, P7]

KPMG issued an unqualified opinion on the 2025 financial statements and internal control over financial reporting. Revenue-system controls were a critical audit matter because of billing-system complexity, not because KPMG found a misstatement. Charter reported effective controls at Q3 2026 but was still integrating Cox systems and controls. No restatement or auditor disagreement was identified. [P1, P2]

## Litigation and regulation

### Cable franchises and rights-of-way

Charter operates under nonexclusive local, state or effectively perpetual franchise arrangements. Federal law generally caps franchise fees at 5% of covered cable revenue and provides orderly-renewal protections, but it does not exclude competing networks. Franchise status is an operating prerequisite and regulatory risk, not a moat. [P2]

### Broadband classification and state regulation

Charter’s annual filing described broadband Internet as an information service rather than a Title II telecommunications service, while noting continuing federal and state disputes over net neutrality, digital discrimination, privacy, broadband labels and affordable-service requirements. California, Maine and Vermont have state net-neutrality rules, and New York’s low-income broadband law took effect in 2025. Regulatory reclassification could change rates, practices, reporting and compliance costs. [P2]

### Merger conditions and government support

The FCC approved the Charter-Cox transaction and accepted commitments including:

- Bringing all sales and customer-service positions onshore within approximately 18 months.
- Returning overlapping Rural Digital Opportunity Fund support where appropriate.
- Continuing compliance with buildout and service obligations attached to subsidies. [G2]

Failure to meet rural-support construction and service milestones can produce support recovery, penalties or disqualification. Government grants lower Charter’s capital burden but are not exclusive structural advantages because competitors can receive similar support.

### Mobile and privacy

Spectrum Mobile remains subject to E911, number portability, privacy, CALEA, universal-service and consumer-label requirements. State privacy and AI legislation add further compliance exposure. The more material economic exposure remains the terms under which Verizon and T-Mobile supply network access. [P2]

### Litigation

Charter disclosed:

- Long-running California waste-related investigations.
- Intellectual-property claims that could seek damages or injunctions.
- Ordinary-course litigation, including disputes tied to government programs.
- No estimable aggregate loss range beyond recorded amounts and no material update in the latest interim filing. [P1, P2]

The company says these matters are not presently expected to be material individually, but that is management’s assessment rather than a quantified upper bound.

---

# Competitive-advantage assessment

The central moat is the cost and replacement barrier created by Charter’s installed local network. Evidence against its durability is substantial:

- Coaxial cable’s national connection share declined from roughly 69% in 2021 to 56% in 2025, attacking the network’s local scarcity.
- Charter lost 233,000 pro forma Internet customers in Q3 2026 while fiber and fixed-wireless rivals added connections.
- The $6.326 billion impairment explicitly incorporated lower expected customer and revenue growth, attacking the benefit earned from installed network density.
- Monthly cancellation rights and merely average customer satisfaction attack any switching-cost or brand claim.
- Programming consolidation attacks purchasing leverage.
- Verizon and T-Mobile control critical mobile inputs, limiting Charter’s ability to retain all convergence economics.
- MDU and sports-rights advantages expire contractually.
- Spectrum licenses remain subject to regulatory renewal, technology change and economic execution.

No network effect, protected IP moat, demonstrated brand premium, proprietary-data moat, counter-positioning advantage or structural funding advantage was established.

---

# Source register

All links were last retrieved **2026-11-14 at 22:31 CST**.

### Charter and SEC primary sources

- **P1 — Charter Communications, Inc., [Form 10-Q for quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm), filed November 6, 2026.** Locators: cover page; Consolidated Statements of Operations, Cash Flows and Balance Sheets; Notes 2, 4, 6, 8, 10 and 14; impairment discussion; contractual obligations; Items 1A and 4.
- **P2 — Charter Communications, Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm).** Locators: Business—Products and Services, Competition, Network Technology, Regulation; MD&A; Consolidated Statements of Operations and Cash Flows; Notes 2, 5, 6, 8, 15, 18 and 19; Reports of Independent Registered Public Accounting Firm; Item 9A.
- **P3 — Charter Communications, Inc., [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1091667/000109166724000028/chtr-20231231.htm).** Locators: Consolidated Statements of Operations and Cash Flows and related notes for FY2021–FY2023, including special charges, asset dispositions, debt extinguishment, pension and financial-instrument items.
- **P4 — Charter Communications, Inc., [Third Quarter 2026 Results Presentation](https://ir.charter.com/static-files/f4e4ccc2-2287-4cd7-a50e-b0f99877568c).** Locators: pp. 4, 6, 14 and 19—cost targets, pro forma operating scale, customer metrics and post-transaction ownership.
- **P5 — Charter Communications, Inc., [Q3 2026 Debt Schedule and Share Count](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318).** Locators: pp. 8–9—debt, leverage, common shares, partnership units, RSUs and fully diluted count.
- **P6 — Charter Communications, Inc., [Third Quarter 2026 Earnings Release](https://www.sec.gov/Archives/edgar/data/1271833/000109166726000072/chtrex991earningsrelease93.htm).** Locators: operating highlights; capital-expenditure outlook; customer and past-due footnotes.
- **P7 — Charter Communications, Inc., [Form 8-K reporting Cox transaction closing](https://www.sec.gov/Archives/edgar/data/1091667/000114036126033909/ef20080687_8k.htm).** Locators: Items 1.01, 2.01, 3.02 and 5.02—consideration, issued interests, governance, board rights and ownership limitations.
- **P8 — Charter Communications, Inc., [Form 8-K reporting CFO transition](https://www.sec.gov/Archives/edgar/data/1091667/000114036126035084/ef20081340_8k.htm).** Locator: Item 5.02.
- **P9 — Charter Communications, Inc., [2026 Definitive Proxy Statement](https://www.sec.gov/Archives/edgar/data/1091667/000114036126009220/ny20062718x1_def14a.htm).** Locators: beneficial ownership table; executive biographies; compensation discussion and tables; annual-incentive weightings.

### Government and competitor primary sources

- **G1 — Federal Communications Commission, [Internet Access Services: Status as of June 30, 2025](https://docs.fcc.gov/public/attachments/DOC-421557A1.pdf).** Locator: p. 26, Figures 22–23—residential connection counts and technology shares.
- **G2 — Federal Communications Commission, [Charter–Cox transaction order, DA 26-211](https://docs.fcc.gov/public/attachments/DA-26-211A1.pdf).** Locators: ¶¶20–25 and 30–31—overlap, competition findings, RDOF and onshoring commitments.
- **C1 — Comcast Corporation, [Form 10-Q for quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1166691/000162828026066863/cmcsa-20260930.htm).** Locator: Cable Communications operating statistics table.
- **C2 — AT&T Inc., [Form 10-Q for quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/732717/000073271726000372/t-20260930.htm).** Locator: Consumer Wireline broadband operating statistics.
- **C3 — Verizon Communications Inc., [Q3 2026 earnings release, Exhibit 99](https://www.sec.gov/Archives/edgar/data/732712/000073271226000049/a2026q3exhibit99.htm).** Locator: broadband operating statistics.
- **C4 — T-Mobile US, Inc., [Q4 and FY2025 operating supplement](https://www.sec.gov/Archives/edgar/data/1283699/000128369926000007/tmus12312025ex992.htm).** Locator: broadband customer table.

### Outside evidence

- **O1 — American Customer Satisfaction Index, [Internet Service Providers Study 2026](https://theacsi.com/industries/telecommunications/internet-service-providers/).** Locator: provider satisfaction table. Survey evidence, not a company fact.
- **O2 — J.D. Power, [2026 U.S. Internet Service Provider Satisfaction Study](https://www.jdpower.com/business/press-releases/2026-u-s-internet-service-provider-satisfaction-study/).** Locators: survey methodology and wireless-versus-wired findings. Outside survey evidence.
- **O3 — Reddit r/Spectrum, [customer discussion of promotional pricing and retention](https://www.reddit.com/r/Spectrum/comments/1syciz6/price_increased_make_that_call/).** Nonrepresentative and unverified anecdotal evidence; used only as a lead.

---

# Required concluding tables

## Baseline

USD millions.

| Line | Latest fiscal year: FY2025 | Current YTD: 9M2026 | Prior-year YTD: 9M2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 54,774 S | 42,045 S | 41,173 S | **55,646 D** |
| Net income attributable to Charter shareholders | 4,987 S | 58 S | 3,655 S | **1,390 D** |
| Depreciation and amortization | 8,711 S | 7,029 S | 6,517 S | **9,223 D** |
| Capital expenditures | 11,659 S | 8,753 S | 8,324 S | **12,088 D** |
| Working-capital investment | 653 D | (206) D | 243 D | **204 D** |
| Stock compensation expense | 673 S | 518 S | 530 S | **661 D** |

## Segments

Charter has one reportable segment. Its disclosed segment profit measure is net income attributable to Charter shareholders rather than segment operating income. [P2, Note 15]

| Segment | Revenue, FY2025 | Revenue, FY2024 | Segment profit measure, FY2025 | Segment profit measure, FY2024 |
|---|---:|---:|---:|---:|
| Converged broadband connectivity—one reportable segment | 54,774 S | 55,085 S | 4,987 S | 5,083 S |
| Unallocated costs/eliminations | — | — | — | — |

## Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Installed local fixed network and service density | Whole company | Efficient scale and entry deterrence | Lower incremental cost to connect and serve already-passed locations; existing capacity supports multiple products | Large sunk HFC/fiber construction, pole/right-of-way access, permitting and the need for sufficient local density before a duplicate network earns an adequate return | Fiber overbuild, subsidized/open-access construction, fixed-wireless or satellite capacity, or technology/execution failure reduces utilization enough to remove the unit-cost benefit | **Structural**, but actively eroding |
| Purchasing and operating scale | Whole company | Cost advantage | Volume discounts in programming/equipment and shared central operating costs; Cox synergies are prospective | Executed supplier arrangements and a customer base too large for small local entrants to reproduce | Customer-base erosion, supplier repricing/consolidation, or comparable aggregation by large cable and mobile rivals | **Structural but narrow**; large rivals can match it |
| Bulk multifamily and building-access arrangements | Whole company | Switching costs and lock-in | Retained building-level demand and lower installation/acquisition cost during the agreement term | Signed bulk-billing, access or preinstallation arrangements that a competing provider cannot immediately displace | Contract expiration, landlord nonrenewal, mandated competitive access or successful overbuild | **Time-boxed**; individual dates undisclosed |
| CBRS priority-access spectrum licences | Whole company | Regulatory and reimbursement standing | Prospective reduction in mobile wholesale cost through owned-network offload | 210 FCC-issued priority-access licences and associated local network infrastructure | Nonrenewal, revocation, rule change, technology obsolescence or failure to achieve economic offload | **Outcome-dependent** |
| Los Angeles regional sports rights | Whole company | Cornered resource | Potentially retained video demand and advertising/affiliate value in the covered region | Contracted exclusive or controlled distribution rights for Lakers content through 2032 and SportsNet LA content through 2038 | Contract expiry in 2032/2038, renegotiation, sports-rights displacement or cord-cutting making the rights uneconomic | **Time-boxed** |

## Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Spectrum brand | No measured price premium or preference; ACSI score is approximately average for non-fiber providers | Customer-retention and pricing evidence; otherwise nowhere |
| Broadband speed, reliability and DOCSIS 4.0 | Product merit that fiber and other technologies can match; execution benefits are not yet demonstrated | Outcome assumptions for customer retention, capex and pricing |
| Customer count, passings, market share and installed base by themselves | Results mistaken for causes | Underlying efficient-scale mechanism is classified separately |
| Mobile convergence and bundled pricing | Product merit widely offered by cable and mobile rivals | Customer and margin assumptions |
| Wi-Fi hotspots as a “network effect” | No evidence that each additional user increases value for all others or that rivals cannot build/join a comparable system | Product cost and distribution economics |
| $1bn Cox synergies and $2bn savings target | Contingent and unproven | Later cost assumptions and execution risk |
| Government rural grants and RDOF support | Support rivals can obtain | Funding, capex and regulatory-compliance analysis |
| Cable franchises | Nonexclusive regulatory prerequisites; they do not prevent rival entry | Regulatory and operating risk |
| Monthly recurring revenue | Cushion, not a competitive barrier; customers can generally cancel without penalty | Cash-flow stability and churn assumptions |
| Xumo, audience data and addressable advertising | No quantified evidence that data or evidence improve the product in a way rivals cannot replicate | Product opportunity and investment-loss assumptions |
| Management expertise, culture and integration capability | Capability claim without an evidenced, rival-inaccessible result | Execution assessment |
| Liquidity and access to debt markets | Cushion rather than structural funding advantage; leverage and credit ratings indicate funding exposure | Financing and refinancing risk |
| Cox’s larger geographic reach | Head start/result rather than a barrier | Scale inputs; underlying network-density mechanism is classified separately |
| Broadband market growth and unmet rural demand | Market opportunity that attracts entry | Demand and competition assumptions |

## Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Can Internet customer losses stabilize as fiber and fixed wireless expand? | Pro forma Internet customers fell 233,000 in Q3; cable’s national technology share has declined while AT&T, Verizon and T-Mobile added broadband customers. [P4, G1, C2–C4] | Quarterly gross additions, churn, penetration and pricing by competitive-overlap technology |
| Are the $1bn Cox synergies and $2bn savings durable and net of integration disruption? | They are management targets; Q3 pro forma revenue and EBITDA declined, and Cox control integration remains in progress. [P1, P4, P6] | Audited cost bridge, cash restructuring cost, service levels and customer retention during integration |
| What is steady-state maintenance capex after rural construction and network evolution? | Capex rose from 14.8% to 21.3% of revenue between 2021 and 2025; 2026 guidance is approximately $13bn excluding transition capex. [P2, P3, P6] | Maintenance/upgrade/expansion split, asset-condition evidence and post-upgrade steady-state capex |
| What are Spectrum Mobile’s contribution margin and offload economics? | Mobile is growing, Charter owns CBRS licences and extensive Wi-Fi infrastructure, but relies on Verizon and T-Mobile and does not disclose wholesale cost or traffic offload. [P2] | MVNO renewal economics, offload percentage, product contribution margin and required network capex |
| Can standard-price increases be retained without excessive discounts or churn? | Charter uses promotional step-ups; customer anecdotes and surveys point to affordability pressure; broadband customers are falling. [P2, P4, O1–O3] | Cohort ARPU, churn by promotional tenure, retention-discount expense and competitive-overlap data |
| Will deleveraging occur before the 2030 maturity concentration? | Debt principal is $108.574bn, 2030 maturities are $16.588bn, leverage is 3.93× and the target is 3.5× within three years. [P1, P5] | Quarterly debt reduction, interest cost, owner cash generation and repurchase activity |
| Does the remaining franchise value require another impairment? | Q3 recorded $6.326bn; the remaining legacy unit had only an 8% cushion and a 50bp discount-rate increase would eliminate it and imply another estimated $1.9bn charge. [P1] | Year-end impairment model, final Cox purchase allocation and updated discount rate, growth and replacement-cost sensitivity |
| What return does Charter earn on a new rural passing or an incremental customer? | Charter discloses cumulative rural spending and activated passings but not churn, contribution margin, maintenance capex or incremental invested capital. [P2] | Cohort-level revenue, subsidy, construction cost, customer acquisition cost, churn and maintenance data |
| How will Cox and Advance/Newhouse influence capital allocation? | Together they hold approximately 36.8% of economic interests and possess board-nomination and governance rights. [P4, P7] | Board actions, related-party decisions, future repurchases/exchanges and updated beneficial-ownership filings |