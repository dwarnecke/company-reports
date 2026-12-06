# Humana Inc. (NYSE: HUM) — Research stage

## Evidence convention and scope

Valuation date: **November 15, 2026**, read from the shell as `2026-11-15 02:00:58 -06:00` in America/Chicago.

Security: **Humana Inc. common stock, $0.16⅔ par value, ticker HUM, listed on the New York Stock Exchange**. Humana has one outstanding common class; 10 million preferred shares are authorized but none are issued. The September 30, 2026 cover page reported 120,103,250 common shares outstanding. [Humana, Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), cover page and balance sheet, retrieved 2026-11-15 CST.

Notation:

- **S** — sourced fact.
- **D** — derived from stated sourced inputs.
- **J** — judgment.
- Dollar amounts are millions unless stated otherwise.
- The five-year review uses the 2021–2025 fiscal years. Current information extends through September 30, 2026.
- All web sources were retrieved 2026-11-15 CST. The calculations are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/HUM/HUM-20261115T074401Z-6999/workings/01-research-baseline.ps1).

The principal evidence is Humana’s [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm), Business pp. 6–14, Risk Factors pp. 19–34, MD&A pp. 41–56, statements pp. 65–70, Notes 2, 9, 13 and 16–18, and auditor report pp. 112–115; the [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/49071/000004907124000012/hum-20231231.htm), MD&A pp. 43–55, statements pp. 69–74 and related notes; and the [2026 Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm), statements pp. 3–8, debt, business-combination, claims, legal and regulatory notes, and MD&A pp. 37–52.

## Research conclusion

Humana is predominantly a government-funded health insurer: 83% of 2025 premiums and services revenue came from federal contracts and 93% from government programs when states are included. Insurance supplies almost all external revenue, while CenterWell is an increasingly integrated care-delivery arm whose reported revenue is predominantly internal.

Three facts frame later valuation work:

1. **Scale has not prevented substantial margin compression.** Revenue rose from $83.1 billion in 2021 to $129.7 billion in 2025, while consolidated net margin fell from 3.53% to 0.92% and return on average equity fell from 19.3% in 2022 to 7.0% in 2025. These are derived results from the filed statements.

2. **The latest owner-cash bridge is unusually favorable but not normalized.** TTM working capital was a $1.04 billion cash release, driven principally by a $3.16 billion 2026 year-to-date increase in benefits payable, and net borrowing added $632 million. The mechanical $3.089 billion subtotal therefore is not a sustainable cash-earnings estimate.

3. **The clearest current barriers are regulatory and contractual, and most are time-boxed.** Humana has approved CMS and state contracts, current Star ratings and regulated home-health assets. Scale, membership, an integrated-care narrative and recurring government revenue are not themselves moats. The strongest potentially long-lived barrier is CenterWell’s portfolio of certificate-of-need and Medicare licences, but recent impairments are evidence that legal scarcity does not guarantee attractive economics.

No market quotation, analyst price target, consensus estimate, reverse DCF, outcome or probability is used.

## Baseline inputs

### Trailing twelve months

TTM equals fiscal 2025 plus the nine months ended September 30, 2026 less the comparable 2025 nine months.

| Line, USD millions | FY2025 S | 9M2026 S | 9M2025 S | TTM D |
|---|---:|---:|---:|---:|
| Revenue | 129,664 | 121,670 | 97,149 | **154,185** |
| Net income attributable to Humana | 1,188 | 2,042 | 1,984 | **1,246** |
| Depreciation and amortization | 824 | 569 | 630 | **763** |
| Capital expenditures, reported basis | 546 | 390 | 344 | **592** |
| Working-capital investment | 1,797 | (2,477) | 360 | **(1,040)** |
| Net borrowing | 533 | 809 | 710 | **632** |

Sources: Humana 2025 Form 10-K, consolidated income and cash-flow statements, pp. 65–70; Humana 2026 Q3 Form 10-Q, statements of income and cash flows, pp. 3–8.

Rechecks and definitions:

- Revenue: `129,664 + 121,670 − 97,149 = 154,185` D.
- Net income: `1,188 + 2,042 − 1,984 = 1,246` D.
- D&A: `824 + 569 − 630 = 763` D. This cash-flow amount exceeds D&A visible in operating-expense lines because some depreciation is included in benefit expense.
- Reported capex: `546 + 390 − 344 = 592` D. The annual filing reports gross property and equipment purchases while the interim filing describes net purchases. Deducting FY2025’s $23 million disposal proceeds gives a like-for-like net TTM alternative of **$569 million D**.
- Working-capital investment is the negative of cash-flow changes in receivables, other assets, benefits payable, other liabilities, unearned revenue and other net operating balances. Positive investment consumes cash; a negative value releases cash.
- Net borrowing follows the required definition of new debt less principal repayment. Debt-issuance fees are not deducted. The 2026 amount includes a $100 million Federal Home Loan Bank advance carried in accrued liabilities.

The 9M2026 working-capital components were a $439 million receivable source, $1.274 billion other-asset use, $3.160 billion benefits-payable source, $221 million other-liability source, $86 million unearned-revenue use and $17 million other source, totaling a **$2.477 billion cash source S/D**. This concentration in claims liabilities makes the TTM release unsuitable as a normalized assumption.

### Mechanical owner cash

Using the prescribed bridge before normalization or other identified reinvestment:

`1,246 NI + 763 D&A − 592 capex − (−1,040 WC investment) + 632 net borrowing = $3,089 million D`

This is explicitly an **unnormalized mechanical subtotal**, not forecast owner cash. It includes both the working-capital release and debt funding. SBC remains an expense in net income and is not added back. The disclosed one-offs cannot simply be added net of tax because their tax effects, recurrence and overlap with operating reinvestment are not fully disclosed.

### Five-year operating history

Raw financial amounts are S; ratios are D.

| Fiscal year | Revenue | Net margin | Operating margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue | Benefits/premiums | ROE |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 83,064 | 3.531% | 3.790% | 1.616% | 0.858% | 0.621% | 0.217% | 86.692% | n/a |
| 2022 | 92,870 | 3.021% | 4.092% | 1.224% | 0.910% | (0.650)% | 0.233% | 86.294% | 19.326% |
| 2023 | 106,374 | 2.340% | 3.773% | 0.944% | 0.862% | (0.182)% | 0.165% | 87.265% | 15.739% |
| 2024 | 117,761 | 1.025% | 2.176% | 0.488% | 0.822% | (0.222)% | 0.176% | 89.845% | 7.384% |
| 2025 | 129,664 | 0.916% | 2.085% | 0.421% | 0.635% | 1.386% | 0.186% | 90.241% | 6.982% |

Underlying amounts:

| Year | Net income | Operating income | D&A | Capex | WC investment | SBC |
|---|---:|---:|---:|---:|---:|---:|
| 2021 | 2,933 | 3,148 | 713 | 1,342 | 516 | 180 |
| 2022 | 2,806 | 3,800 | 845 | 1,137 | (604) | 216 |
| 2023 | 2,489 | 4,013 | 917 | 1,004 | (194) | 175 |
| 2024 | 1,207 | 2,562 | 968 | 575 | (262) | 207 |
| 2025 | 1,188 | 2,704 | 824 | 546 | 1,797 | 241 |

ROE uses net income divided by average opening and closing Humana equity. 2021 is omitted because the script’s loaded history starts in 2021. Sources: Humana 2023 Form 10-K, statements and cash-flow notes pp. 69–74; Humana 2025 Form 10-K, statements pp. 65–70 and stock-compensation note.

### Current company guidance

As of November 6, 2026, Humana guided to the following full-year 2026 figures:

| Measure | Guidance S |
|---|---:|
| GAAP EPS | At least $15.09 |
| Adjusted EPS | At least $9.50 |
| Consolidated revenue | At least $160 billion |
| Insurance revenue | At least $155 billion |
| CenterWell revenue | At least $25 billion |
| Individual MA membership growth | Approximately 25% |
| Group MA membership change | Approximately +150,000 |
| PDP membership change | Approximately +1 million |
| State-based membership growth | Approximately 25,000–100,000 |
| Insurance benefit ratio | 92.75% ±25 bps |
| Consolidated operating-cost ratio | 10.0% ±25 bps |
| Insurance operating income | Approximately break-even |
| CenterWell GAAP operating income | $1.3–$1.8 billion |
| CenterWell adjusted operating income | $1.5–$2.0 billion |
| Tax rate | Approximately 25.5% |
| Diluted shares | Approximately 121 million |
| Operating cash flow | $2.5–$2.9 billion |
| Capital expenditures | Approximately $650 million |

Source: Humana, [Q3 2026 detailed earnings release](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm), “Full Year 2026 Financial Guidance,” p. 13, retrieved 2026-11-15 CST. Adjusted guidance is a management non-GAAP measure and is not substituted for owner cash.

### Segments

| Segment | 2025 external revenue S | 2024 external revenue S | 2025 operating income S | 2024 operating income S |
|---|---:|---:|---:|---:|
| Insurance | 123,842 | 113,070 | 1,664 | 1,289 |
| CenterWell | 4,816 | 3,465 | 1,339 | 1,329 |
| Eliminations/corporate | 0 | 0 | (299) | (56) |

Source: Humana 2025 Form 10-K, Note 18, “Segment Financial Information.”

Insurance total segment revenue, including investment and intersegment revenue, was $124.563 billion in 2025 and $113.764 billion in 2024. CenterWell total revenue was $22.473 billion and $19.936 billion. Eliminations were $(17.372) billion and $(15.939) billion. CenterWell’s 2025 internal revenue was therefore **78.57% of total segment revenue D**, making external revenue alone a poor denominator for its margin.

Derived 2025 operating margins were:

- Insurance: `1,664 / 123,842 = 1.344%` of external revenue.
- CenterWell: `1,339 / 22,473 = 5.958%` of total segment revenue.

CenterWell’s 2025 revenue included $2.127 billion internal home-health revenue, $11.741 billion internal pharmacy revenue and $3.789 billion internal primary-care revenue; external revenue was $1.401 billion, $1.218 billion and $2.197 billion, respectively. Source: Humana 2025 Form 10-K, segment note and CenterWell MD&A.

### One-offs and normalization candidates

TTM amounts:

| Item | FY2025 S | 9M2026 S | 9M2025 S | TTM D | Income-statement location |
|---|---:|---:|---:|---:|---|
| Put/call valuation | 513 expense | (181) gain | 460 expense | **(128) gain** | Other expense/income |
| Value-creation initiatives | 449 | 179 | 320 | **308** | Operating costs |
| Separate impairment charges | 253 | 24 | 32 | **245** | Operating costs and investment income |
| Loss on sale | 67 | 0 | 63 | **4** | Other operating/investment line |
| Litigation settlement | 15 | 0 | 15 | **0** | Operating costs |
| Total | 1,297 | 22 | 890 | **429 expense** | Multiple lines |

Source: Humana 2025 Form 10-K, Note 2 and MD&A; Humana 2026 Q3 Form 10-Q, non-GAAP reconciliation and notes. Because the items occupy different tax and segment lines, the $429 million pre-tax total is not itself an earnings normalization.

Historical items:

- **2025:** $449 million value-creation charges, including $329 million severance and $40 million asset impairment; $253 million of other impairment; $67 million loss on sale; $15 million settlement; and $513 million put/call valuation expense.
- **2024:** $281 million value-creation charges, including $25 million severance and $256 million asset impairment; $200 million of other impairment; and $296 million put/call expense.
- **2023:** $436 million value-creation charges, comprising $199 million severance and $237 million impairment; $70 million severance connected with the commercial exit; and $91 million of separate impairment.
- **2022:** $473 million value-creation charges, comprising $248 million impairment, $116 million severance and $109 million consulting expense; partly offset by a $237 million Gentiva sale gain.
- **2021:** $1.129 billion gain from remeasuring Humana’s existing Kindred at Home interest.

Sources: Humana 2023 Form 10-K, Note 2 and cash-flow reconciliation; Humana 2025 Form 10-K, Note 2 and MD&A.

The recurrence of “value-creation” charges from 2022 through 2026 is evidence against treating the whole category as nonrecurring. The later valuation stage should distinguish genuine exit or severance costs from recurring restructuring and operating reinvestment.

A separate estimated $255 million initial liability for the new BlackRock joint venture and reversal of the existing approximately $1.2 billion put/call liability are expected after the September quarter. They are **not included** in this TTM bridge. Source: Humana 2026 Q3 Form 10-Q, subsequent-events and put/call disclosures.

## Balance sheet, debt and excess assets

At September 30, 2026, Humana reported:

| Balance-sheet item | Amount S |
|---|---:|
| Cash and cash equivalents | 6,935 |
| Current investment securities | 18,174 |
| Long-term investment securities | 606 |
| Benefits payable | 13,127 |
| Accounts payable and accrued expenses | 9,390 |
| Short-term debt | 949 |
| Long-term debt | 11,555 |

Source: Humana 2026 Q3 Form 10-Q, consolidated balance sheet.

Debt carrying value by stated due year:

| Year | Carrying value S |
|---|---:|
| 2027 | 949 |
| 2028 | 989 |
| 2029 | 864 |
| 2030 | 498 |
| 2031 | 1,458 |
| 2032 | 485 |
| 2033 | 707 |
| 2034 | 774 |
| 2035 | 693 |
| 2038 | 240 |
| 2042 | 343 |
| 2044 | 652 |
| 2047 | 362 |
| 2049 | 478 |
| 2053 | 672 |
| 2054 | 911 |
| 2055 | 443 |
| 2056 | 986 |
| **Total** | **12,504** |

A $100 million FHLB advance is in accrued liabilities rather than the debt caption, producing **$12.604 billion D** of interest-bearing debt-like liabilities.

Updated contractual principal maturities, derived from the 2025 schedule, 2026 repurchases and the new 2056 notes, are approximately $950 million in 2027, $993 million in 2028, $868 million in 2029, $500 million in 2030 and $9.888 billion thereafter, or **$13.199 billion D** in total principal. Carrying value differs because of discounts, premiums and issuance costs. Source: Humana 2025 Form 10-K, debt-note maturity table; Humana 2026 Q3 Form 10-Q, debt issuance and tender disclosures.

### Excess-asset judgment

The insurer-level $25.715 billion of consolidated cash and investments is not treated as excess. Those assets support claims, reserves and statutory capital, and transfers to the parent are regulated.

Parent-company cash and short-term investments were **$528 million S** at September 30, down from approximately $1.5 billion at year-end 2025. Regulated subsidiaries had approximately $15.7 billion of statutory capital and surplus at June 30 versus a stated minimum of $8.9 billion, but the resulting nominal $6.8 billion surplus is not freely distributable; only about $0.6 billion of dividends had been transferred year to date. Source: Humana Q3 detailed release, supplemental balance-sheet data; Humana Q3 Form 10-Q, statutory-capital discussion.

A **$500 million minimum parent operating-liquidity balance J** is reasonable given the observed $528 million balance, debt service, acquisition commitments and the holding company’s dependence on regulated dividends. This leaves only **$28 million D of identified excess cash** and produces debt-like liabilities net of excess parent cash of **$12.576 billion D**. No value is assigned here to nominal statutory surplus.

## Shares

The best-supported valuation-date diluted count is **approximately 121.0 million shares S/J**:

- 120.103250 million common shares outstanding on September 30, 2026.
- 120.164 million weighted-average basic and 121.205 million weighted-average diluted shares for 9M2026.
- Management’s November 6 guidance: approximately 121 million diluted shares for FY2026.

Sources: Humana 2026 Q3 Form 10-Q cover; Q3 detailed release, EPS table and guidance. This avoids combining a spot basic count with unquantified awards and is more current than the annual weighted average.

## Company investigation

### Business model

Insurance sells Medicare Advantage, group Medicare, stand-alone Part D, state-based Medicaid, Medicare supplement and specialty-benefit products. CMS and state agencies generally pay fixed, risk-adjusted per-member amounts; members can also pay premiums and cost-sharing. Pricing, benefits and provider networks are reset through annual bids and contract renewals. Medicare’s principal annual election period runs October 15 through December 7, giving members a regular opportunity to switch. [Humana 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm), Business, “Insurance segment,” pp. 6–10.

TRICARE is different: Humana generally earns administrative and performance fees while the federal government retains the underlying claims risk. State products earn capitation under awarded state contracts. Part D economics include member and CMS payments, risk corridors and manufacturer rebates; Humana reports Part D rebates to CMS and incorporates them in bids.

September 2026 membership was:

| Product | Members S |
|---|---:|
| Individual Medicare Advantage | 6.4569 million |
| Group Medicare Advantage | 0.7283 million |
| Total Medicare Advantage | 7.1852 million |
| Stand-alone PDP | 4.0275 million |
| State-based contracts | 1.6141 million |
| Military services | 4.6410 million |
| Total medical membership | 18.0387 million |

Approximately 350,000 group MA members are also counted in PDP because their drug coverage is decoupled. Source: Humana Q3 detailed release, statistical supplement pp. S3–S6.

Q3/9M2026 approximate premium per member per month was $1,477/$1,485 for individual MA, $1,278/$1,305 for group MA, $251/$244 for PDP and $745/$719 for state-based contracts. These are revenue-yield indicators, not unit profit, because claim cost and risk mix differ materially. Source: same release, membership and premium-yield tables.

CenterWell comprises:

- Pharmacy: mail-order, specialty and retail dispensing.
- Primary care: clinics and physician associations paid through capitation, value-based arrangements and fee-for-service.
- Home health: episodic and value-based home-health services.

At September 2026 it reported 399 centers, 1,512 providers and 637,900 patients, including 116,400 associated with independent physician associations. Physical-clinic patients per center, excluding IPA patients, increased from approximately **1,189 in 2025 to 1,307 in September 2026 D**. Q3 generic dispensing was 90.3%, mail penetration 23.2%, and episodic admissions were 85,679 for the quarter and 254,479 year to date. Source: Q3 detailed release, CenterWell operating-statistics tables.

The principal owner-cash drivers are therefore membership and mix; CMS and state rate yield; risk-score accuracy; Star-related bonuses; medical utilization and unit cost; prior-period claims development; administrative-cost ratio; CenterWell patient and prescription volume; regulated capital; working capital; acquisitions and clinic investment; and debt funding.

### Industry structure and competitors

CMS reported average 2025 Medicare Advantage enrollment of approximately 34.9 million. For 2026, 97% of beneficiaries had access to at least ten MA plans and the market offered approximately 5,600 plans. [CMS, 2026 Fast Facts](https://data.cms.gov/sites/default/files/2026-04/CMSFastFacts2026_508.pdf), Medicare enrollment tables; [CMS, “Medicare Advantage and Medicare Prescription Drug Programs Expected to Remain Stable in 2026”](https://www.cms.gov/newsroom/press-releases/medicare-advantage-medicare-prescription-drug-programs-expected-remain-stable-2026), plan-choice section.

Approximate 2025 MA shares, using CMS’s 34.9 million average-enrollment denominator but issuer year-end enrollment numerators, are:

| Issuer | Enrollment input | Approximate share D |
|---|---:|---:|
| UnitedHealth | 8.4 million | 24.1% |
| Humana | 5.8177 million | 16.7% |
| CVS/Aetna | 4.267 million | 12.2% |
| Centene | 1.0 million | 2.9% |

The numerator/denominator timing mismatch means these are scale indications, not precise market shares. Sources: [UnitedHealth 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm), segment enrollment table; [CVS Health 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/64803/000006480326000010/cvs-20251231.htm), Health Care Benefits membership; [Centene 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1071739/000107173926000049/cnc-20251231.htm), membership table; Humana 2025 Form 10-K, membership table.

Other important competitors include Elevance, Blue Cross plans, Kaiser, regional insurers and provider-sponsored plans. Original Medicare combined with Medigap and a stand-alone drug plan is the principal product substitute.

Peer medical ratios demonstrate the thin, mix-sensitive economics but are not perfectly comparable:

- Humana’s 2025 consolidated benefits-to-premiums ratio was 90.2%, and Insurance’s ratio was 90.4%.
- UnitedHealth’s consolidated medical-care ratio was 89.1%.
- CVS Health Care Benefits reported a 91.2% benefit ratio and approximately 1.3% GAAP operating margin.
- Centene reported a 91.9% health-benefits ratio.

Sources: the issuers’ 2025 Form 10-K MD&A and segment tables cited above.

Humana itself says barriers to new managed-care entry are not substantial, customers can switch annually, and price is important. Scale can improve purchasing leverage, but this is offset by hospitals and specialists that can decline a network or demand higher rates. These admissions argue against treating market share as a durable barrier. Humana 2025 Form 10-K, Risk Factors, “competition” and “provider relationships,” pp. 19–34.

### Customers, channels and suppliers

Government concentration is the dominant customer risk:

- Federal contracts produced 83% of 2025 premium and service revenue; including states, government programs produced 93%.
- Florida individual MA represented approximately one million members and $17.8 billion of premiums—about 20% of individual MA premiums and 14% of consolidated premium and services revenue.
- CMS approved or renewed Humana’s material MA and Part D contracts for 2027, but contracts, bids and benefits remain subject to annual review.

Sources: Humana 2025 Form 10-K, concentration and revenue notes; Humana 2026 Q3 Form 10-Q, government-contract discussion.

There is no disclosed material private-customer concentration comparable with CMS. Individual members retain bargaining power through annual switching and broad plan choice, although underwriting, network familiarity and care continuity can create practical friction.

Provider bargaining power is mixed. Humana states that membership scale helps negotiate discounts, but hospital systems and specialists can demand higher rates or refuse participation. Hospital agreements are often multiyear; physician agreements commonly renew annually and can generally be terminated with 90–120 days’ notice. At year-end 2025, 37.1% of individual MA membership was under shared-risk arrangements. At September 2026, Humana characterized 64% as value-based, including 31% shared risk and 33% on a path to risk. Humana 2025 Form 10-K, provider-contract discussion; Q3 detailed release, value-based-care statistics.

Delegated providers processed claims for approximately 299,100 members, and Humana paid approximately $3.7 billion of capitation in 2025. Delegation reduces direct processing but can reduce claims visibility and creates counterparty and oversight risk.

Pharmaceutical manufacturers are economically significant suppliers through drug pricing and rebates. Humana had approximately $1.9 billion of manufacturer rebate receivables at year-end 2025. Part D rebates are reported to CMS and embedded in plan pricing, limiting Humana’s ability to retain them independently. No individual manufacturer concentration is disclosed.

Independent brokers and call centers are important sales channels and receive CMS-regulated commissions. Walmart is a named PDP co-brand partner, but the relationship is not exclusive evidence of channel control. The DOJ broker litigation discussed below makes channel conduct a legal and reputational risk.

### Unit economics and returns

Insurance’s 2025 external-revenue operating margin was only **1.344% D**. The 90.4% benefit ratio included approximately $1.0 billion of favorable prior-period claims development, reducing the reported ratio by roughly 80 basis points. Therefore, even a modest claims-estimation change can absorb a large fraction of segment profit. Humana 2025 Form 10-K, Insurance MD&A.

For 9M2026, Insurance reported $116.282 billion revenue and $1.952 billion operating income, a **1.68% margin D**, with a 91.4% benefit ratio. Q3 alone produced a $303 million operating loss and a 93.7% benefit ratio. Management states newer members generally begin at a higher benefit ratio, which is relevant to the 2026 enrollment surge. Source: Humana Q3 detailed release, segment results and guidance commentary.

CenterWell’s 2025 operating margin on total segment revenue was **5.958% D**, falling to approximately **4.98% D** for 9M2026 and **3.40% D** in Q3. Because 78.57% of 2025 revenue was internal, CenterWell’s reported profit partly depends on transfer pricing and the economics of the Insurance population it serves.

Humana does not disclose clinic-level earnings, home-health capital by cohort, contract-level contribution, or pharmacy capital. Consequently, a reliable return on invested capital for one clinic, patient, prescription, admission or risk contract cannot be established. Patient density has improved, but density is not proof of attractive incremental return.

### Management, incentives and capital allocation

The current senior team is relatively new:

- James Rechtin joined in January 2024 and became CEO in July 2024.
- Celeste Mellet became CFO in January 2025.
- Aaron Martin became Insurance president after joining Humana in 2026.
- Sanjay Shetty has led CenterWell since April 2023.

Source: Humana, [Management Team](https://humana.gcs-web.com/corporate-governance/management), biographies. The limited joint tenure means the present team does not yet have a long, observable owner-return record.

Cash deployed during 2021–2025 was:

| Use | Five-year total D |
|---|---:|
| Acquisitions | 4,927 |
| Capital expenditures | 4,604 |
| Share repurchases | 4,716 |
| Dividends | 2,038 |

Sources: Humana 2023 and 2025 Forms 10-K, cash-flow statements. These figures exclude noncash consideration and are not adjusted for proceeds from disposals.

The $4.187 billion cash purchase of the remaining Kindred at Home interest in 2021 dominates acquisitions. By year-end 2025, Home Solutions carried approximately $4.4 billion of goodwill and $1.052 billion of certificate-of-need and Medicare-licence assets. Related impairment charges in 2023–2025 and the auditor’s Home Solutions valuation critical audit matter are evidence that acquisition returns are uncertain.

Humana paid approximately $908 million net for MaxHealth in 2026. The provisional allocation included roughly $800 million of goodwill and $71 million of intangibles, making goodwill approximately **88% of net purchase consideration D**. Source: Humana Q3 Form 10-Q, business-combination note.

The BlackRock partnership purchased WCAS’s CenterWell interest at an indicated $2.8 billion enterprise value. Humana retains control, while BlackRock has an exit mechanism and Humana can begin exercising calls in 2028. Disclosed possible calls are approximately $1.1 billion, $1.1 billion and $1.2 billion in 2028–2030. This is a future funding commitment rather than a moat.

The 2025 long-term incentive mix was 40% restricted stock units and 60% performance stock units. Metrics included three-year relative total shareholder return, Star recovery and productivity. CEO stock-ownership requirements are seven times salary and direct reports’ three times. [Humana 2026 proxy statement](https://www.sec.gov/Archives/edgar/data/49071/000110465926024393/tm2518709-2_def14a.htm), executive compensation pp. 51–61 and ownership guidelines. These incentives address quality and shareholder return, but adjusted measures and relative TSR can diverge from owner cash.

### Governance and ownership

Humana has no dual-class voting control and no disclosed controlling shareholder. At the proxy measurement date:

| Holder | Shares S | Ownership S |
|---|---:|---:|
| Vanguard | 14.199 million | 11.8% |
| Dodge & Cox | 10.198 million | 8.5% |
| BlackRock | 9.310 million | 7.7% |

Individual directors and executives each held less than 1%. Source: Humana 2026 proxy, “Security Ownership,” pp. 40–42.

The proxy reported no material related-person transaction involving a current director or nominee. Humana does consolidate physician professional associations through exclusive management arrangements and variable-interest-entity accounting; these are operating structures, not disclosed insider dealings.

PwC has served as auditor since 1968 and issued an unqualified opinion on the 2025 statements and internal control. Its critical audit matters were incurred-but-not-reported claims reserves and Home Solutions goodwill and certificate-of-need/Medicare-licence valuation. Humana reported effective disclosure controls at September 30, 2026 and no material control change. Humana 2025 Form 10-K, auditor report pp. 112–115; 2026 Q3 Form 10-Q, Controls and Procedures.

### Litigation and regulation

The main exposures are:

- **RADV:** CMS’s 2023 rule eliminated the fee-for-service adjuster and allowed extrapolation beginning with payment year 2018. Selected Humana contracts covering 2018–2021 and 2024 remain subject to audit. A district court vacated the rule on procedural grounds in September 2025; the government’s Fifth Circuit appeal remains pending. Humana 2026 Q3 Form 10-Q, “Government Contracts” and legal proceedings.
- **DOJ risk adjustment:** Federal information requests remain open. No reliable loss amount is disclosed.
- **Broker False Claims Act case:** DOJ partially intervened in allegations that Humana paid non-commission amounts to three call-center brokers and facilitated marketing to people under age 65. Damages and penalties are unspecified. [U.S. Department of Justice, “United States Files False Claims Act Complaint Against Three National Health Insurance Companies and Brokers”](https://www.justice.gov/opa/pr/united-states-files-false-claims-act-complaint-against-three-national-health-insurance), allegations and intervention description.
- **Securities and derivative cases:** Plaintiffs allege misleading disclosures concerning medical costs, performance, Stars and distribution between July 2022 and October 2024. Damages are unspecified.
- **Star-rating litigation:** Humana’s challenge concerning earlier ratings was rejected in district court in October 2025 and remains on appeal.
- **TCPA:** A class was certified and an appellate challenge denied; exposure is not reliably quantified.
- **Operating regulation:** Claims administration, reserves, marketing, broker compensation, risk adjustment, prior authorization, network adequacy, privacy, PBM conduct and statutory capital are all regulated.

For 2027, CMS estimated an average MA payment increase of 2.48% before risk-score trend and 4.98% including its expected risk trend. CMS retained the phase-in of the revised risk model and excluded certain audio-only and unlinked chart-review diagnoses. These are industry averages, not Humana-specific realized rates. [CMS, “2027 Medicare Advantage and Part D Rate Announcement”](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-rate-announcement), payment-update and risk-model sections.

The 2027 final rule alters Star and Part D administration, while prior-authorization rules require decisions within 72 hours for urgent requests and seven days for standard requests beginning in 2026, with electronic prior-authorization APIs generally required from January 2027. [CMS, “Contract Year 2027 Medicare Advantage and Part D Final Rule”](https://www.cms.gov/newsroom/fact-sheets/contract-year-2027-medicare-advantage-part-d-final-rule), Star and Part D sections; [CMS, “Moving Prior Authorization into the 21st Century”](https://www.cms.gov/newsroom/blog/moving-prior-authorization-21st-century), implementation timeline.

Humana reported that final 2027 Star ratings exceeded its top-quartile goal, creating prospective quality-bonus and rebate standing for payment year 2028. Management also cautioned that some outperformance was one-time. [Humana, Form 8-K dated October 9, 2026](https://www.sec.gov/Archives/edgar/data/49071/000004907126000057/hum-20261009.htm), Item 7.01. CMS recalculates rating cut points annually, and 71% of MA enrollment was in four-star-or-better contracts for 2027, so Humana’s rating is not a permanent competitive position. [CMS, “2027 Medicare Advantage and Part D Star Ratings”](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-star-ratings), summary and methodology.

### Outside views and contrary leads

These sources are not used to set assumptions or probabilities.

- J.D. Power’s 2025 survey of 10,888 members found industry-wide MA satisfaction and trust declined, with first-year members reporting particular difficulty with benefits, networks and prior authorization. Humana ranked second in Florida but was not the top-ranked plan there. This supports investigating onboarding and retention rather than assuming dissatisfaction unique to Humana. [J.D. Power, “2025 U.S. Medicare Advantage Study”](https://www.jdpower.com/business/press-releases/2025-us-medicare-advantage-study), key findings, methodology and Florida ranking.
- Reddit threads contain both denial/friction reports and examples of quick approval after switching to Humana. These anecdotes are neither representative nor verified, but they identify prior authorization and formulary transparency as customer-retention issues. [“Humana experience”](https://www.reddit.com/r/medicare/comments/1wvkvz2/humana_experience/) and [“Road to Part D Prior Authorizations”](https://www.reddit.com/r/medicare/comments/1wx196k/road_to_part_d_prior_authorizations/).
- Glassdoor reviews describe repeated restructuring and layoffs. They are unverified employee judgments, but the primary filings independently confirm $329 million of 2025 severance and $179 million of 9M2026 transformation charges. [Glassdoor, “Frequent Downsizing”](https://www.glassdoor.com/Reviews/Employee-Review-Humana-E340-RVW102808257.htm).

The primary evidence validates the topics—prior authorization, onboarding and restructuring—but not every outside allegation.

## Limitations

- The latest audited year is 2025; 2026 is only through September.
- TTM capex mixes an annual gross-purchase presentation with interim net purchases; both $592 million reported-basis and $569 million like-for-like net alternatives are given.
- The tax effects and genuine recurrence of one-offs cannot be established sufficiently to calculate normalized net income here.
- Claims reserves are actuarial estimates, and the large 2026 working-capital release may reverse.
- Segment reporting does not provide clinic-, admission-, prescription- or contract-level profit and invested capital.
- Market-share estimates combine CMS average enrollment with year-end company enrollment and therefore are approximate.
- Parent cash is observable, but distributable insurer capital is not established by consolidated statements alone.
- Litigation losses, including RADV and broker cases, cannot be quantified from current disclosures.
- Current management guidance and announced Star results are company representations, not audited results.

## Required concluding tables

### Baseline

| Line | Latest fiscal year 2025 S | Current YTD 9M2026 S | Prior-year YTD 9M2025 S | TTM D |
|---|---:|---:|---:|---:|
| Revenue | 129,664 | 121,670 | 97,149 | **154,185** |
| Net income attributable to Humana | 1,188 | 2,042 | 1,984 | **1,246** |
| Depreciation and amortization | 824 | 569 | 630 | **763** |
| Capital expenditures, reported basis | 546 | 390 | 344 | **592** |
| Working-capital investment | 1,797 | (2,477) | 360 | **(1,040)** |
| Net borrowing | 533 | 809 | 710 | **632** |

### Segments

| Segment | Revenue, latest FY2025 S | Revenue, prior FY2024 S | Operating income, FY2025 S | Operating income, FY2024 S |
|---|---:|---:|---:|---:|
| Insurance | 123,842 | 113,070 | 1,664 | 1,289 |
| CenterWell | 4,816 | 3,465 | 1,339 | 1,329 |
| Eliminations/corporate | 0 | 0 | (299) | (56) |

Revenue is external revenue. CenterWell total revenue including internal sales was $22.473 billion in 2025 and $19.936 billion in 2024.

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Approved 2027 MA and Part D contracts and bids | Insurance | Regulatory and reimbursement standing | Legal access to CMS reimbursement and enrolled demand for approved products | Issued CMS contracts, approved bids and current compliance standing; rivals cannot sell under Humana’s approvals | December 31, 2027; earlier termination, sanction, bid/rate change or member switching. Annual repricing and broad choice are erosion channels | Time-boxed |
| Final 2027 Star ratings supporting payment-year 2028 quality bonuses | Insurance | Regulatory and reimbursement standing | Prospective higher quality-bonus and rebate funding for qualifying contracts | Final CMS-assigned rating based on completed measurement periods; competitors cannot retroactively take Humana’s rating | End of the 2028 payment effect, audit adjustment, contract-mix change or subsequent annual rating. Recalculated cut points and one-time measure performance attack durability | Time-boxed |
| Awarded state Medicaid contracts | Insurance | Regulatory and reimbursement standing | Access to state capitation and assigned/enrolled members | Executed state contracts and programme approvals | Contract expiry, rebid loss, termination, rate inadequacy or rule change | Time-boxed |
| Home-health certificate-of-need and Medicare licences | CenterWell | Regulatory and reimbursement standing | Legal ability to operate and receive Medicare reimbursement in restricted markets | Issued CONs and Medicare licences that entrants must obtain or acquire; approximately $1.052 billion carrying value at FY2025 | Revocation, CON-law repeal, reimbursement displacement or asset impairment. 2023–2025 impairments are evidence against the economic benefit, though not necessarily the legal barrier | Structural |
| Exclusive management agreements with physician professional associations | CenterWell | Cornered resource | Exclusive access to manage specific practices and retain their operating economics where direct ownership is restricted | Executed exclusive agreements and consolidated VIE control over the named practices | Contract termination, provider departure, restructuring or corporate-practice enforcement; contractual terms are not fully disclosed | Time-boxed |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Medicare Advantage market size and ageing population | Market opportunity; attractive demand also attracts incumbents and new provider-sponsored plans | Outcome probability and addressable demand |
| 7.185 million MA members and approximate 16.7% share | Result mistaken for cause; members can switch annually | Starting revenue base, scale sensitivity and retention |
| Negotiating leverage from membership scale | Result/cost claim without peer-adjusted unit-cost proof; concentrated providers retain leverage | Medical-cost and margin assumptions |
| 64% value-based membership and provider network | Result mistaken for cause; many provider contracts renew annually or are terminable | Claims sharing, provider risk and operating assumptions |
| CenterWell integrated-care model | Product merit/capability claim; no disclosed comparative patient outcome, unit cost or return that rivals cannot match | Outcome probability and CenterWell economics |
| 399 clinics, 637,900 patients and broad geographic presence | Installed-base result without demonstrated customer captivity | Capital needs, clinic maturation and outcome probability |
| CenterWell’s 78.57% internal revenue share | Cushion/diversification; end customers can leave Insurance and intersegment pricing does not block rivals | Segment-margin quality and concentration risk |
| Humana and CenterWell brands | No measured price premium or preference sufficient to establish a protected benefit | Nowhere until supported by retention or price-premium evidence |
| 2027 Star recovery beyond its specific 2028 payment effect | Head start/current result; ratings and cut points reset annually | Outcome probability and reimbursement |
| Company scale as a cost advantage | No proof of structurally lower peer-adjusted unit cost; United is larger | Operating assumptions, not terminal return |
| Data, analytics and clinical expertise | Capability claim; no evidence rivals lack access or time to reproduce the result | Outcome probability |
| Walmart co-brand and broker distribution | Support/channel access rivals can also obtain; no exclusivity shown | Distribution cost and enrollment |
| BlackRock joint venture | Support rivals can obtain; financing creates future calls rather than protected demand | Funding and capital commitments |
| Insurance float, credit ratings and capital-market access | Industry-wide funding mechanisms, not a demonstrated structural funding advantage over major peers | Funding cost and liquidity |
| Recurring government revenue, business breadth and liquidity | Cushion/diversification; they buy time but do not prevent competition or regulatory repricing | Risk and funding |
| Acquisitions, capex, culture and management expertise | Capability and capital-allocation claims without evidenced protected results | Management execution and return on capital |
| Patents, trade secrets and proprietary IP | No material issued IP barrier is identified in the filings | Nowhere unless specific protected assets are documented |
| Provider discounts, margins and retention | Results mistaken for cause unless the inaccessible mechanism is shown | Baseline operating performance |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What proportion of actual 2028 membership and revenue will earn four-star-or-better bonuses, and how many dollars result? | Humana’s October 9, 2026 8-K says final 2027 ratings exceeded its top-quartile objective, but contract-level membership and dollar impact are not provided. CMS recalculates ratings annually | CMS contract-level Star files matched with Humana enrollment, 2028 bids and rebate disclosures |
| Can approximately 25% 2026 individual MA growth mature without persistently elevated claims costs? | Management guides to a 92.75% Insurance benefit ratio and says newer members normally begin at higher ratios; Q3’s ratio was 93.7% | Audited 2026 claims triangles and 2027 cohort benefit ratios, retention and risk-score development |
| How much of the $2.477 billion 9M2026 working-capital release is timing rather than durable cash? | Benefits payable supplied $3.160 billion; favorable prior-period claims development remained material | 2026 Form 10-K reserve roll-forward, subsequent claim payments and multi-year actuarial development tables |
| What member attrition and risk-mix changes follow 2027 plan benefits, formularies and market exits? | Contracts are approved, but members can switch annually and the market offers broad choice. Outside anecdotes focus on prior authorization and formularies | Final plan-level benefits and formularies followed by completed annual-enrollment membership and disenrollment data |
| What returns do CenterWell clinics, pharmacy, home health, MaxHealth and the BlackRock venture earn independently? | Segment profit is disclosed, but most revenue is internal and line-level capital and contribution are absent | Audited line-of-business contribution, cash investment, mature-cohort returns and transfer-pricing reconciliation |
| Do the home-health CON and Medicare licences still produce scarcity rents? | The assets are legally scarce, but Humana recorded repeated Home Solutions impairments and PwC identified valuation as a critical audit matter | State-by-state licence cash flows, utilization, reimbursement and transaction evidence for comparable licences |
| How much statutory capital is genuinely distributable? | Subsidiaries reported $15.7 billion capital versus $8.9 billion minimum, but transfers are regulated and only about $0.6 billion was paid to the parent through 9M2026 | State statutory filings, risk-based-capital targets, approved dividends and capital required for 2027 enrollment |
| What is the loss exposure from RADV, broker FCA, securities, TCPA and Star litigation? | Proceedings are active but the filings do not provide reliable loss estimates | Final judgments or settlements, CMS audit notices and recorded accruals |
| Are “value-creation” charges actually ending? | Charges recur across 2022–2026 and include severance, consulting and impairment | A completed programme, cessation of charges and evidence that the activities are absent from ordinary operations |
| Can the new leadership team improve owner returns without repeated acquisitions or restructuring? | CEO and CFO tenure is short; five-year ROE and margins declined while acquisition and restructuring charges were substantial | Several years of normalized owner cash, claims accuracy, segment returns and capital allocation under the current team |