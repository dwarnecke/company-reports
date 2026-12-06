# UnitedHealth Group Incorporated — Weigh Stage

## Conclusion

UnitedHealth Group has six materially different, collectively exhaustive operating outcomes. The largest probability, **44%**, belongs to selective normalization: underwriting and pricing recover while UnitedHealthcare deliberately sheds unattractive risk membership, but Optum’s integrated model does not achieve management’s full ambitions. The principal adverse alternative is a **22% public-program squeeze** from Medicare, Medicaid and PBM changes without a forced breakup.

The remaining probability is assigned to integration-led compounding (**17%**), legally compelled separation (**10%**), customer- and trust-led erosion while remaining solvent (**6.5%**) and parent restructuring (**0.5%**). These are subjective judgments based only on company, regulator, legislative and court evidence. Analyst estimates, ratings, price targets, the market quote and reverse-DCF reasoning were not used.

No fair value or DCF is calculated here. Ten-year revenue paths and owner-cash margins only size the economics the model stage must schedule.

## Scope and evidence conventions

- **Valuation date:** November 15, 2026, returned by PowerShell in America/Chicago.
- **Security:** UnitedHealth Group Incorporated common stock, $0.01 par value, traded as **UNH on the New York Stock Exchange**. [UNH Q3 2026 Form 10-Q, cover](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf), retrieved November 15, 2026.
- **F** means sourced fact, **D** derived amount and **J** judgment.
- Monetary amounts are USD millions unless stated otherwise.
- The five annual filings for 2021–2025 and the Q3 2026 interim filing reviewed in Research remain the financial baseline. New weigh-stage online sources were retrieved November 15, 2026, principally between 02:06 and 02:10 CST.
- The calculations are reproducible in [02-weigh-outcomes.ps1](C:/Users/Dylan/projects/company-reports/UNH/UNH-20261115T074123Z-7ed9/workings/02-weigh-outcomes.ps1). The script passed the required known-decimal test and verified that probabilities sum directly to **1.000**, without rescaling.

## Starting owner cash

### TTM earnings normalization

The TTM period is fiscal 2025 plus the nine months ended September 30, 2026, less the corresponding 2025 period.

Reported TTM common net income was **$15,884 million** (D). The earnings normalization is:

| Normalization | Pretax amount | Treatment |
|---|---:|---|
| Change Healthcare provider-loan/customer reserve | 799 expense | Add back |
| Portfolio and South America items | 648 net gain | Remove |
| Restructuring and other | 2,600 expense | Add back |
| Excess favorable prior-year reserve development | 850 benefit | Remove |
| **Net pretax adjustment** | **1,901** | **D** |
| Tax at 21% | (399.21) | J; statutory-rate proxy |
| **After-tax adjustment** | **1,501.79** | **D** |
| **Normalized common net income** | **17,385.79** | **D** |

The cyber, portfolio and restructuring amounts come from the [2025 Form 10-K, Note 2 and cash-flow statement](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm), the [2026 proxy, Appendix A pp. 92–93](https://www.sec.gov/Archives/edgar/data/731766/000110465926046125/tm261387-6_def14a.htm) and the [Q3 2026 earnings release, pp. 13 and 15–16](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm), retrieved November 15, 2026.

TTM favorable reserve development was **$1,550 million** (D): $140 million in 2025 plus $1,440 million in 9M 2026 less $30 million in 9M 2025. The annual 2021–2025 series was $1,700 million, $410 million, $840 million, $700 million and $140 million, giving a median of **$700 million**. [2025 Form 10-K, Note 7, Medical Costs Payable](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm); [2022 Form 10-K, MD&A “Medical Cost Estimates”](https://www.sec.gov/Archives/edgar/data/731766/000073176623000008/unh-20221231.htm); [Q3 2026 Form 10-Q, Note 4, p. 11](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf), retrieved November 15, 2026.

Favorable development is a recurring feature of insurance accounting, so removing all $1,550 million would be misleading. Only the **$850 million excess over the five-year median** is normalized away (J).

### Owner-cash bridge

| Component | TTM amount |
|---|---:|
| Normalized common net income | 17,385.79 |
| Plus D&A | 4,259 |
| Less capex | (3,369) |
| Less working-capital investment | +3,832 |
| Less other identified reinvestment | (3,951) |
| Plus net borrowing | (4,787) |
| **TTM owner cash after earnings normalization** | **13,369.79** |
| Revenue | 449,662 |
| **Owner-cash margin** | **2.973%** |

Other reinvestment is $1,611 million of acquisitions plus $2,759 million of ordinary loan-portfolio investment less $419 million of Change-provider-loan recoveries (D). SBC remains an expense and is not added back.

The 2.973% margin is a provenance anchor rather than a steady-state forecast. It retains the actual TTM **$3,832 million working-capital release** and **$4,787 million net debt repayment**. Each outcome therefore replaces those volatile items with its own working-capital, reinvestment and financing assumptions.

## Candidate investigation

### 1. Underwriting normalization

UnitedHealthcare’s medical-care ratio rose from 83.2% in 2023 to 89.1% in 2025, demonstrating that national scale did not prevent material pricing and reserving mistakes. Nine-month 2026 MCR improved to 86.3%, although Q3 was 88.4% and included $610 million of favorable prior-year reserve development. Commercial risk, Medicare Advantage and Medicaid membership were each down approximately 10% from year-end 2025, while commercial fee-based membership grew. [Q3 2026 earnings release, pp. 3 and 9](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm); [Q3 2026 Form 10-Q, MD&A pp. 18–23](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf), retrieved November 15, 2026.

Management identified persistent specialty and acute-care costs, commercial trends above 11%, Independent Dispute Resolution awards approaching 6% of commercial medical spending and continued Medicaid rate inadequacy. Its response is repricing, product redesign and selective membership contraction. [UnitedHealth, Q3 2026 prepared remarks, pp. 2–5](https://docs.publicnow.com/viewDoc?filename=38871%5CEXT%5C35AC05B308EA224D40BF784F0224BA524632C149_9BDD73A9D7966DBE8FA2E783D3C1760A29F4C657.PDF), retrieved November 15, 2026, 02:06–02:10 CST.

This evidence supports a distinct underwriting-led normalization mechanism. It does not establish that integrated Optum growth must also accelerate, so underwriting normalization and integrated compounding remain separate outcomes.

### 2. Integrated Optum compounding

Optum Health lost $278 million in 2025 and required a $623 million loss-contract reserve, but its nine-month 2026 operating margin recovered to 4.3%. Management says the portfolio exit and remediation program are substantially complete and targets further improvement through 2028. Optum Insight’s nine-month margin was 22.6%, while Optum Rx reported that more than half its membership was external to UnitedHealthcare. [2025 Form 10-K, Note 15 and Note 2](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm); [Q3 2026 Form 10-Q, segment results pp. 20–23](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf); [Q3 2026 prepared remarks, pp. 5–7](https://docs.publicnow.com/viewDoc?filename=38871%5CEXT%5C35AC05B308EA224D40BF784F0224BA524632C149_9BDD73A9D7966DBE8FA2E783D3C1760A29F4C657.PDF), retrieved November 15, 2026.

Management also reported a 40% increase in AI-assisted chart review, a one-third reduction in review time and 26% fewer appeals. These are useful operating indicators, but not yet evidence of a protected data moat or consolidated return on invested capital.

The contrary evidence is substantial:

- Optum Health’s 2025 loss demonstrates that physician and patient scale alone is not sufficient.
- In 2025, affiliated customers supplied 62.4% of Optum Health revenue, 66.7% of Optum Insight revenue and 62.6% of Optum Rx revenue (D from segment disclosures). Internal distribution can create efficiencies but also obscures external competitiveness.
- UNH does not disclose Optum Health PMPM economics or capital returns by acquisition cohort.
- Optum Insight’s backlog includes anticipated renewals and affiliated business rather than only firm third-party commitments.

Integrated compounding is therefore retained as an upside mechanism, not treated as an extension of the normalization case.

### 3. Medicare, Medicaid and coding pressure

CMS’s 2027 Medicare Advantage rate announcement provides a 2.48% base-payment change before expected coding trends. Its components include a 5.33% effective growth rate, a 1.12% risk-model normalization reduction and a 1.53% reduction for coding-pattern differences, with the 2024 risk model fully phased in. [CMS, “2027 Medicare Advantage and Part D Rate Announcement,” Net Impact table](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-rate-announcement), retrieved November 15, 2026, 02:06–02:10 CST.

For payment year 2028, UnitedHealth expects approximately 75% of its Medicare members to be in four-star-or-better plans. CMS reported that 71% of Medicare Advantage prescription-drug-plan enrollees nationally were in four-star-or-better contracts. The company’s expected result is favorable but remains exposed to annual rating changes. [CMS, “2027 Medicare Advantage and Part D Star Ratings,” Table 1](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-star-ratings), retrieved November 15, 2026, 02:06–02:10 CST.

The company also faces RADV audits and a False Claims Act case concerning risk adjustment. A Special Master recommended summary judgment for UNH in March 2025, while DOJ requested rejection of that recommendation in April 2025; the company cannot estimate the outcome. [Q3 2026 Form 10-Q, Note 7, pp. 12–13](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf).

A Senate staff report based on company documents alleged aggressive chart-review, home-assessment and risk-coding practices. Those are congressional staff findings, not adjudicated liability. [Senator Charles Grassley, “Report Details UnitedHealth’s Record of Appearing to Game the Medicare Advantage System,” January 12, 2026](https://www.grassley.senate.gov/news/news-releases/grassley-report-details-unitedhealths-record-of-appearing-to-game-the-medicare-advantage-system-turning-risk-adjustment-into-its-own-business), “Report Findings” section, retrieved November 15, 2026, 02:06–02:10 CST. UnitedHealth’s contrary position is that its practices follow CMS requirements and that audits support payment accuracy. [UnitedHealth, 2026 annual-meeting FAQ, pp. 6–8](https://docs.publicnow.com/viewDoc?filename=38871%5CEXT%5C683133E4AE8C24C34974FA22D91E461658511CF3_3E422C41ADFC344C90C132CD4F7687AE57DF86F8.PDF), retrieved November 15, 2026.

Beginning January 1, 2027, federal law requires certain Medicaid expansion beneficiaries to complete 80 hours per month of qualifying community engagement. CMS expects implementation across 43 states and the District of Columbia. Lower enrollment can reduce managed-care membership, while state rate lags can continue to compress margins on remaining members. [CMS, “Medicaid Community Engagement Requirement,” implementation and applicability sections](https://www.cms.gov/newsroom/fact-sheets/medicaid-community-engagement-requirement-certain-individuals-interim-final-rule-comment-period-cms), retrieved November 15, 2026, 02:06–02:10 CST.

These mechanisms are combined in the public-program squeeze outcome because they jointly change government-program membership, payments and permitted coding rather than representing independent businesses.

### 4. PBM reform

Federal PBM rules require expanded fee disclosure and, for affected ERISA plan years beginning after August 3, 2028, passage of 100% of rebates, fees and other remuneration to the plan, while allowing transparent bona fide service fees. [U.S. Department of Labor, final rule, preamble p. 34 and operative amendments](https://www.dol.gov/sites/dolgov/files/ebsa/laws-and-regulations/laws/erisa/improving-transparency-pharmacy-benefit-manager-fee-disclosure/final-rule.pdf), retrieved November 15, 2026, 02:06–02:10 CST.

The FTC’s insulin-rebate case against Optum Rx remains pending. It was withdrawn from administrative adjudication in June 2026 so the Commission could consider a proposed consent agreement, but no accepted Optum settlement terms were public at retrieval. [FTC, *Caremark Rx, Zinc Health Services et al.*, Docket 9437, case-status section](https://www.ftc.gov/legal-library/browse/cases-proceedings/221-0114-caremark-rx-zinc-health-services-et-al-matter-insulin); [FTC order dated June 12, 2026](https://search.ftc.gov/system/files/ftc_gov/pdf/d9437_2026.06.12_order_withdrawing_matter_from_adjudication_optum_.pdf), retrieved November 15, 2026, 02:06–02:10 CST.

The FTC’s separate Express Scripts settlement illustrates possible remedies—net-cost formularies, delinking compensation, limits on spread and rebate guarantees, and reporting—but does not establish the terms that will apply to Optum. [FTC, “Landmark Settlement with Express Scripts,” February 2026](https://search.ftc.gov/news-events/news/press-releases/2026/02/ftc-secures-landmark-settlement-express-scripts-lower-drug-costs-american-patients), remedy summary, retrieved November 15, 2026.

PBM reform is therefore a condition within public-program squeeze unless it becomes part of a legally compelled ownership separation.

### 5. Forced structural separation

The “Patients Before Monopolies Act,” S. 3822, would prohibit covered common ownership of health insurers, PBMs and provider or management-service businesses and could require divestiture within one year. It was introduced on February 10, 2026 and referred to the Senate Judiciary Committee; no enactment or further action was recorded at retrieval. [Congress.gov/GovInfo, S. 3822 status](https://www.govinfo.gov/app/details/BILLS-119s3822is); [bill text, pp. 6–9](https://www.govinfo.gov/content/pkg/BILLS-119s3822is/pdf/BILLS-119s3822is.pdf), retrieved November 15, 2026, 02:06–02:10 CST.

DOJ has separately identified insurer-provider self-preferencing and healthcare vertical integration as enforcement concerns. Its Amedisys settlement required monitored divestitures before allowing the transaction to proceed, but it did not order separation of UNH’s existing businesses. [DOJ, Deputy Assistant Attorney General Nicole Sarrine, May 2026 remarks, “Healthcare” section](https://www.justice.gov/index.php/opa/speech/deputy-assistant-attorney-general-nicole-sarrine-delivers-remarks-transparency-rising); [DOJ, “Court Approves Settlement in UnitedHealth–Amedisys Merger,” April 15, 2026](https://www.justice.gov/opa/pr/court-approves-justice-departments-settlement-unitedhealth-group-and-amedisys-merger), retrieved November 15, 2026.

Forced separation is retained because it changes ownership, internal distribution and reported economics rather than merely reducing a margin. Its probability is limited by the absence of enacted legislation, a final judgment or an accepted consent order.

### 6. Customer and trust erosion

The Change Healthcare breach affected approximately 192.7 million individuals according to HHS’s latest published count, and the OCR investigation remains open. [HHS OCR, “Change Healthcare Cybersecurity Incident FAQs,” investigation and affected-individual sections](https://www.hhs.gov/hipaa/for-professionals/special-topics/change-healthcare-cybersecurity-incident-frequently-asked-questions/index.html), retrieved November 15, 2026.

In October 2026, six employer-sponsored plans alleged that UNH’s third-party administrator approved improper or fraudulent claims, charged excessive or undisclosed fees, restricted audits and steered transactions toward affiliates. These are allegations in an early complaint; briefing remains ongoing and no finding of liability exists. [*Aramark Services Inc. et al. v. UnitedHealth Group Inc. et al.*, complaint, E.D. Tex. No. 2:26-cv-00949, pp. 2–4 and 14](https://litigationtracker.law.georgetown.edu/wp-content/uploads/2026/10/Aramark_2026.10.20_COMPLAINT.pdf), retrieved November 15, 2026, 02:06–02:10 CST.

These facts support a distinct erosion mechanism: employers, providers and members reduce business with UNH because they distrust claims handling, affiliated pricing, access or operational reliability. It is not merged with forced separation because voluntary customer attrition can occur without a legal ownership remedy.

### 7. Parent funding and restructuring

At September 30, 2026, UNH reported $74.331 billion of debt, but only $1.2 billion of consolidated cash was available for general corporate use. Much of the remaining cash and investment portfolio sits in regulated subsidiaries and supports insurance obligations.

The company had three $7 billion revolving facilities, maturing in November 2026, November 2028 and November 2030, and reported compliance with its covenants. Its senior-unsecured ratings were A2/A+/A, all with negative outlooks, while A.M. Best was A−/stable. [Q3 2026 Form 10-Q, “Financial Condition and Liquidity,” pp. 24–25](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf).

The December 2025 debt schedule had $6.082 billion due in 2026, followed by $3.530–$3.855 billion annually in 2027–2030 and $58.657 billion thereafter. [2025 Form 10-K, Note 8](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm).

Current liquidity and long-dated maturities make restructuring remote. It nevertheless remains a separate outcome because simultaneous operating, legal and capital shocks could prevent the parent from accessing regulated-subsidiary cash or refinancing maturities. A common-equity restructuring cannot be modeled as merely a low operating margin.

## Candidate dispositions and non-overlap

The candidate review produced these dispositions:

- **Retained separately:** underwriting-led normalization, integration-led compounding, public-program/PBM squeeze, legally forced separation, voluntary trust-led erosion and parent restructuring.
- **Merged into public-program squeeze:** Medicare payment-model changes, RADV/coding enforcement, Medicaid rate and enrollment changes, PBM pass-through rules and an Optum consent remedy that does not require ownership separation.
- **Conditions rather than outcomes:** medical-cost inflation, recession, cyber recurrence, Star ratings, provider consolidation, specialty-drug growth and commercial IDR awards. Each affects one or more complete outcomes but does not independently specify the company’s business mechanism.
- **Rejected as an independent outcome:** the Amedisys acquisition. It has closed under a divestiture settlement; successful integration conditions O1, while additional antitrust restrictions condition O3 or O4.
- **Rejected as a forecast input:** management’s 13%–16% long-term adjusted-EPS target. EPS incorporates share repurchases and management adjustments and does not establish owner cash. It is an observable test of O1, not an assumption used to construct it.
- **No separate liquidation case:** insolvency, default, restructuring or liquidation is contained only in O6.

To prevent overlapping tails, outcomes are classified in this order:

1. Parent default or restructuring → **O6**.
2. Otherwise, binding legal separation → **O4**.
3. Otherwise, durable government-program/PBM compression dominates → **O3**.
4. Otherwise, customer/trust erosion dominates → **O5**.
5. Otherwise, integration produces sustained external growth and margin gains → **O1**.
6. All remaining continuing-business paths → **O2**.

## Outcome economics

All margin components are percentages of revenue. Owner-cash margin is:

> common net margin + D&A − capex − working-capital investment − other reinvestment + net borrowing.

| ID | Revenue sizing judgment | Year-10 revenue | Owner-cash bridge | Financing and reinvestment |
|---|---:|---:|---|---|
| O1 | 7.0% CAGR | 884,553 | 5.20% + 1.00% − 0.90% − 0.10% − 1.10% + 0.00% = **4.10%** | Acquisition/product reinvestment remains high; no net borrowing |
| O2 | 5.0% CAGR | 732,452 | 4.50% + 1.00% − 0.85% − 0.10% − 0.90% + 0.00% = **3.65%** | Selective reinvestment; acquisitions roughly funded internally |
| O3 | 2.5% CAGR | 575,605 | 3.20% + 0.90% − 0.75% − 0.10% − 0.50% − 0.10% = **2.65%** | Lower M&A and modest annual net debt repayment |
| O4 | 3.5% combined external-equivalent CAGR | 634,293 | 3.40% + 0.70% − 0.65% − 0.10% − 0.40% − 0.40% = **2.55%** | Material debt paydown; one-time separation proceeds excluded |
| O5 | 0.0% CAGR | 449,662 | 1.70% + 0.90% − 0.60% − 0.20% − 0.20% − 0.30% = **1.30%** | Acquisitions and buybacks stop; cash is directed to debt and remediation |
| O6 | Not meaningful | Not meaningful | Common owner-cash margin **≤0% until reorganization** | Refinancing is unavailable or insufficient; regulated cash remains constrained |

The revenue rates are judgments, not management guidance. CMS projects national health expenditure growth averaging 5.4% during 2025–2034, including 7.7% for Medicare and 5.0% for private insurance and Medicaid. [CMS, *National Health Expenditure Projections 2024–2033/forecast summary*, p. 1](https://www.cms.gov/files/document/nhe-projections-forecast-summary.pdf), retrieved November 15, 2026, 02:06–02:10 CST. O1 requires share and service-mix gains above that market anchor; O2 approximately tracks it; O3 and O5 fall materially below it.

In O4, intercompany eliminations and legal ownership changes make reported consolidated revenue incomparable with today. The 3.5% path is therefore a combined external-economic proxy. The model stage must separately value retained businesses, distributed shares and net transaction proceeds without counting them twice.

## Probability judgments

### O1 — Integrated compounding: 17%

Support includes the 2026 margin recovery, favorable expected 2028 Star positioning, more than 50% external Optum Rx membership, Insight’s installed contracts and management’s operating evidence from AI-assisted claims review. CMS’s expenditure outlook also supplies a growing underlying market.

Contrary evidence includes the 2025 Optum Health loss, high affiliated revenue, lack of cohort returns, regulatory pressure on PBM and risk-adjustment economics, and five years of acquisition spending followed by divestitures and restructuring.

The 17% probability requires several conditions jointly: underwriting recovery must persist without unusual reserve releases; Optum Health must produce acceptable cohort returns; Insight and Rx must grow externally; and integration must remain legally and commercially acceptable.

### O2 — Selective normalization: 44%

This is the largest probability because UNH can restore earnings by repricing and shrinking unattractive risk membership without proving that all Optum investments create superior returns. The 2026 results already show that mechanism: risk-bearing membership declined, fee-based membership grew and MCR improved.

The case is held below a majority probability because current-period medical trends remain elevated, favorable reserve development aided results, Medicaid reimbursement remains weak and regulatory changes beginning in 2028 can interrupt normalization.

### O3 — Public-program squeeze: 22%

This probability reflects enacted PBM disclosure/pass-through requirements, the phased Medicare risk model, Medicaid work requirements, pending RADV/FCA matters and the FTC Optum proceeding. It does not assume that allegations against the company are true; the mechanism also occurs through prospective payment and contracting changes.

The probability is limited because UNH can redesign benefits, reprice commercial products, exit unprofitable counties or contracts, charge transparent service fees and use its existing scale under the new rules. It also excludes any remedy requiring actual ownership separation, which belongs in O4.

### O4 — Forced separation: 10%

An explicit federal bill now describes a divestiture mechanism applicable to an insurer/PBM/provider combination, and DOJ has publicly identified vertical healthcare self-preferencing as an enforcement concern. PBM and Medicare investigations provide potential consent-order channels in addition to legislation.

The probability remains 10% because S. 3822 is only introduced and referred, the Amedisys settlement allowed the transaction after targeted divestitures and no current judgment or accepted consent order requires breakup of UNH’s existing operations.

### O5 — Trust-led erosion: 6.5%

The Change breach, employer complaint, provider-access evidence and restructuring establish credible trust and execution risks. This path becomes distinct if losses arise primarily from voluntary non-renewal, reduced referrals and customer migration rather than government payment reform or forced separation.

Its probability is limited by annual-contract repricing, national network scale, multi-year Insight switching costs and the absence of a demonstrated nationwide retention collapse.

### O6 — Parent restructuring: 0.5%

Restricted subsidiary capital, $74.3 billion of debt and negative rating outlooks make a parent-liquidity tail real. It would require multiple shocks: severe operating compression, legal or remediation payments, reduced subsidiary dividends and loss of refinancing access.

Undrawn facilities, covenant compliance, investment-grade ratings and long-dated maturities make the outcome remote. It is nevertheless separate because common-equity recovery after restructuring cannot be represented by a going-concern margin haircut.

## Limitations and unresolved evidence

The following information is not publicly available and could materially alter the probability or economic sizing:

- Optum Health revenue, medical costs and invested capital by risk cohort.
- Optum Rx operating profit separated among administration, rebates, spread, specialty pharmacy and affiliated GPO economics.
- Arm’s-length comparisons between affiliated and unaffiliated provider payments.
- Parent-only cash flows and ordinary dividend capacity by regulated subsidiary.
- Quantified loss ranges for the DOJ, FTC, IRS, OCR and RADV matters.
- Customer retention and renewal data for major external Optum accounts.
- Acquisition-cohort cash returns for the $54.3 billion spent during 2021–2025.
- Terms of any FTC consent agreement with Optum.
- Transaction costs, tax leakage and debt allocation under a forced separation.

Change log: none. The Research stage deliberately set no outcomes, probabilities or values, so this is the initial outcome ledger.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | Integrated compounding | Underwriting repricing holds; Optum Health’s value-based cohorts become durably profitable; Insight and Rx win external business; integration remains lawful. Revenue CAGR 7.0%; year-10 owner-cash margin 4.10%; no net borrowing. | **17.0%** | 2026 recovery, Star positioning and external Optum activity support the mechanism, but 2025 losses, affiliated dependence, regulatory exposure and missing cohort returns prevent a higher assignment. | By year-end 2028: sustained current-year MCR improvement, Optum Health cohort margins, external Insight/Rx retention, 2028 Star-payment results and no binding separation remedy. |
| O2 | Selective normalization | UHC reprices and sheds unattractive risk membership; fee-based and selected service businesses grow; Optum improves only partially. Revenue CAGR 5.0%; owner-cash margin 3.65%; neutral net borrowing. | **44.0%** | Matches the observable 2026 mix shift and does not require full integration success. Elevated medical trends, reserve-release assistance and 2028 regulation keep it below a majority probability. | Fiscal 2029 results showing stable current-year development, sustainable UHC margins, membership retention and Optum Health profitability without exceptional releases. |
| O3 | Public-program squeeze | Medicare coding/rate changes, Medicaid rate/enrollment pressure and PBM rules compress economics, but common ownership remains intact. Revenue CAGR 2.5%; owner-cash margin 2.65%; modest deleveraging. | **22.0%** | Multiple payment and PBM changes are enacted or pending, while remedies and monetary exposure remain uncertain. UNH retains substantial pricing, product-design and market-exit responses. | 2028–2030 CMS payment/RADV results, DOJ resolution, actual PBM renewals under pass-through rules, Optum FTC terms and state Medicaid rate actions. |
| O4 | Forced separation | A law, judgment or consent order requires separation of provider, PBM or insurance operations; internal distribution and affiliate economics are lost. Combined external-equivalent CAGR 3.5%; post-transition owner-cash margin 2.55%; debt paydown 0.40% of revenue. | **10.0%** | An explicit divestiture bill and enforcement scrutiny establish a mechanism, but no current law or final order requires breakup. One-time proceeds and distributed shares are reserved for separate model-stage valuation. | Enactment, final judgment or accepted consent order, most plausibly during 2027–2029; the operative divestiture deadline and debt allocation settle the economics. |
| O5 | Trust-led erosion | Employers, providers and members migrate because of claims, access, affiliated-pricing, cyber or execution concerns; no forced separation or dominant public-program reset occurs. Flat revenue; owner-cash margin 1.30%; acquisitions and buybacks stop. | **6.5%** | The breach and customer/provider allegations are credible warning signs, but evidence does not yet establish nationwide retention failure and several businesses have meaningful switching barriers. | 2027–2030 renewal, retention, provider-access and appeal data; major external-client losses; recurring cyber/control findings; goodwill impairments. |
| O6 | Parent restructuring | Severe operating and legal shocks restrict subsidiary dividends and eliminate refinancing access, causing parent default, restructuring or liquidation. Common owner cash is non-positive until reorganization. | **0.5%** | Parent-available cash is small relative to debt, but investment-grade ratings, facilities, covenant compliance and long maturities make this a remote tail. | Refinancing or non-refinancing of facilities and 2026–2030 maturities, covenant compliance, rating actions and statutory-dividend restrictions. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Medical trend, repricing and reserve quality | Analysts in Q3 call Q&A; management | [Q3 2026 call transcript, Q&A lines 258–290 and 369–432](https://gloom.sh/stocks/unh/transcripts/q3-2026) identified the questions; [Q3 2026 Form 10-Q, MD&A pp. 18–23](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf) confirms elevated trends, membership contraction and results; Note 4 documents reserve development. | **Drives O2; conditions O1, O3 and O5.** Repricing with selective contraction is a distinct mechanism; medical inflation alone is cross-cutting. |
| Optum Health margin recovery | Analysts and management | [Q3 call Q&A, transcript lines 326–356 and 493–501](https://gloom.sh/stocks/unh/transcripts/q3-2026); [2025 10-K, Notes 2 and 15](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm) records the loss and loss-contract reserve; [Q3 2026 10-Q, segment table](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf) records the 4.3% nine-month margin. | **Drives O1; conditions O2 and O5.** Adequate value-based-care returns, rather than clinician count, decide whether integration compounds. |
| Insight AI, remediation and contract conversion | Management announcement and call remarks | [Q3 2026 prepared remarks, pp. 1–2 and 5–7](https://docs.publicnow.com/viewDoc?filename=38871%5CEXT%5C35AC05B308EA224D40BF784F0224BA524632C149_9BDD73A9D7966DBE8FA2E783D3C1760A29F4C657.PDF) reports operational improvements; [2025 10-K, Optum Insight business and backlog sections](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm) shows the backlog includes expected renewals and affiliated business. | **Conditions O1 and O2.** Retained as prospective evidence, not classified as a proven data moat or independent outcome. |
| Medicare rates, Stars and risk coding | Analysts, management, CMS and congressional staff | [CMS 2027 rate announcement](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-rate-announcement); [CMS 2027 Star ratings](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-star-ratings); [Q3 2026 10-Q, Note 7](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf); [Grassley report announcement](https://www.grassley.senate.gov/news/news-releases/grassley-report-details-unitedhealths-record-of-appearing-to-game-the-medicare-advantage-system-turning-risk-adjustment-into-its-own-business). | **Drives O3; conditions O1 and O2.** Staff allegations remain unadjudicated; prospective rate/model changes are independently verified. A remedy requiring divestiture instead moves the company to O4. |
| Medicaid funding and enrollment | Analyst Q&A and management | [Q3 2026 prepared remarks, Medicaid discussion pp. 3–5](https://docs.publicnow.com/viewDoc?filename=38871%5CEXT%5C35AC05B308EA224D40BF784F0224BA524632C149_9BDD73A9D7966DBE8FA2E783D3C1760A29F4C657.PDF); [CMS community-engagement rule](https://www.cms.gov/newsroom/fact-sheets/medicaid-community-engagement-requirement-certain-individuals-interim-final-rule-comment-period-cms). | **Conditions O2 and O3.** Rate adequacy and enrollment are components of the public-program mechanism, not separate outcomes. |
| Commercial IDR and provider cost | Analysts and management | [Q3 2026 Form 10-Q, “Business Trends,” pp. 18–19](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf); [Q3 prepared remarks, pp. 2–4](https://docs.publicnow.com/viewDoc?filename=38871%5CEXT%5C35AC05B308EA224D40BF784F0224BA524632C149_9BDD73A9D7966DBE8FA2E783D3C1760A29F4C657.PDF). | **Conditions O1, O2 and O5.** Provider bargaining and dispute outcomes affect pricing adequacy across several complete outcomes. |
| PBM pass-through, disclosure and FTC remedies | Regulators, analysts and management | [DOL final rule](https://www.dol.gov/sites/dolgov/files/ebsa/laws-and-regulations/laws/erisa/improving-transparency-pharmacy-benefit-manager-fee-disclosure/final-rule.pdf); [FTC Optum case status](https://www.ftc.gov/legal-library/browse/cases-proceedings/221-0114-caremark-rx-zinc-health-services-et-al-matter-insulin); [FTC June 12, 2026 order](https://search.ftc.gov/system/files/ftc_gov/pdf/d9437_2026.06.12_order_withdrawing_matter_from_adjudication_optum_.pdf). | **Drives O3; may trigger O4.** Transparent service-fee economics fit O3; an ownership or affiliated-pharmacy divestiture mandate fits O4. |
| Vertical integration and breakup | Legislators, DOJ and public debate | [S. 3822 status](https://www.govinfo.gov/app/details/BILLS-119s3822is) and [bill pp. 6–9](https://www.govinfo.gov/content/pkg/BILLS-119s3822is/pdf/BILLS-119s3822is.pdf); [DOJ May 2026 healthcare remarks](https://www.justice.gov/index.php/opa/speech/deputy-assistant-attorney-general-nicole-sarrine-delivers-remarks-transparency-rising); [DOJ Amedisys settlement](https://www.justice.gov/opa/pr/court-approves-justice-departments-settlement-unitedhealth-group-and-amedisys-merger). | **Drives O4.** Retained because it changes ownership and distribution, but the introduced bill and targeted merger remedy do not establish that separation will occur. |
| Customer trust, claims administration and cyber | Employer complaint, regulatory investigation and practitioner/customer discussion | [*Aramark* complaint, pp. 2–4 and 14](https://litigationtracker.law.georgetown.edu/wp-content/uploads/2026/10/Aramark_2026.10.20_COMPLAINT.pdf); [HHS Change Healthcare FAQ](https://www.hhs.gov/hipaa/for-professionals/special-topics/change-healthcare-cybersecurity-incident-frequently-asked-questions/index.html); [2025 10-K, Note 2](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm). | **Drives O5; conditions O6.** The complaint is unproven, but the breach and remediation costs are factual. Only widespread voluntary attrition creates O5. |
| Amedisys and further acquisition-led expansion | Company announcement and DOJ | [DOJ court-approved settlement, April 15, 2026](https://www.justice.gov/opa/pr/court-approves-justice-departments-settlement-unitedhealth-group-and-amedisys-merger); [2025 10-K, acquisitions and goodwill notes](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm). | **Rejected as a separate outcome.** The acquisition has closed with divestitures. Its operating success conditions O1; additional enforcement conditions O3 or O4. |
| Long-term 13%–16% adjusted-EPS target and 2026 guidance | Management | [Q3 2026 prepared remarks, pp. 7–8](https://docs.publicnow.com/viewDoc?filename=38871%5CEXT%5C35AC05B308EA224D40BF784F0224BA524632C149_9BDD73A9D7966DBE8FA2E783D3C1760A29F4C657.PDF); [Q3 earnings release, guidance pp. 15–16](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm). | **Rejected as an outcome assumption.** EPS is not owner cash and includes repurchases and adjustments. Achievement is evidence for O1; partial near-term recovery is consistent with O2. |
| Parent liquidity and deleveraging | Management and rating agencies as reported by the company | [Q3 2026 Form 10-Q, liquidity pp. 24–25](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf); [2025 Form 10-K, Note 8](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm). | **Conditions O1–O5 and drives O6 only if refinancing fails.** Restricted subsidiary cash prevents consolidated cash from being treated as parent liquidity. |