# Molina Healthcare, Inc. (NYSE: MOH) — research stage

**Valuation date:** November 24, 2026, from PowerShell `Get-Date` in America/Chicago.

**Security:** Molina Healthcare, Inc. common stock, $0.001 par value, listed on the New York Stock Exchange under ticker MOH. The October 16, 2026 legal share count was approximately 52.2 million. ([SEC, Q3 2026 Form 10-Q, cover page, filed October 22, 2026; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm))

Figure labels used below:

- **[S]** directly sourced.
- **[D]** derived from sourced figures.
- **[J]** judgment.
- Dollar figures are USD millions unless stated otherwise.
- TTM means the twelve months ended September 30, 2026 and is calculated as FY2025 plus 9M 2026 minus 9M 2025.

The reproducible decimal-arithmetic calculation is in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/MOH/MOH-20261124T202006Z-de18/workings/01-research-baseline.ps1).

## Research conclusion

Molina is a government-sponsored managed-care underwriter, not a healthcare provider. It receives mostly fixed per-member-per-month premiums and bears the risk that provider claims, drugs, acuity and utilization cost more than those premiums. The key valuation variable is therefore not nominal healthcare growth but the spread between regulated rates and medical costs.

That spread deteriorated sharply after 2024. TTM revenue was $44.127 billion [D], but operating income was only $172 million [D], a 0.39% operating margin [D], and net income was negative $48 million [D]. The consolidated medical-care ratio rose from 88.1% in 2023 to 89.1% in 2024, 91.7% in 2025 and 92.7% TTM [D]. A one-percentage-point change in medical costs is economically large: Molina disclosed that a one-point increase in its 2025 MCR would have reduced 2025 diluted EPS from $8.92 to about $2.72. ([SEC, 2025 Form 10-K, risk factors pp. 19–20 and financial statements pp. 56–59, filed February 10, 2026; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm))

There are real entry barriers—licenses, statutory capital, government contracting qualifications, state-specific operating systems and provider networks—but none presently qualifies as a structural moat [J]. Contracts are rebid or renewed, members can switch, competitors are larger, and recent medical-cost results show that scale and data have not prevented margin compression. The best potential strategic advantage is Molina’s overlapping Medicaid and Medicare footprint for integrated dual-eligible products, but its durability is outcome-dependent.

## Financial baseline and accounting interpretation

The audited FY2023–FY2025 figures come from Molina’s statements of income and cash flows. The interim bridge uses the corresponding 9M 2026 and 9M 2025 figures. ([SEC, 2025 Form 10-K, pp. 56 and 59; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm); [SEC, Q3 2026 Form 10-Q, pp. 3 and 6; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm))

The TTM inputs and arithmetic are:

- Revenue: $45,426 + $32,752 − $34,051 = **$44,127** [D].
- Operating income: $781 + $334 − $943 = **$172** [D].
- Net income: $472 + $112 − $632 = **negative $48** [D].
- D&A: $195 + $117 − $151 = **$161** [D].
- Capex: $101 + $94 − $102 = **$93** [D].
- SBC: $47 + $85 − $27 = **$105** [D].
- Acquisition cash: $245 + $0 − $245 = **$0** [D].

The TTM loss includes the weak fourth quarter of 2025, so it is not inconsistent with Molina reporting $112 million of net income during the first nine months of 2026. On November 6, management reaffirmed—not independently established—full-year 2026 guidance of at least $2.38 GAAP EPS and $5.25 adjusted EPS. ([SEC, November 6, 2026 Form 8-K, Item 7.01; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000143774926035576/moh20261106_8k.htm))

### Working capital

For an insurer, conventional working capital is noisy because government premium settlements, risk corridors and medical claims payable dominate the movements. I define operating working-capital investment as the negative of the cash-flow-statement changes in receivables, prepaids, medical claims payable, amounts due government agencies, accounts payable/accruals and deferred revenue. Income taxes and acquisition effects are excluded. Positive is a use of cash.

The cash-flow-statement inputs were:

- FY2025: −145 + 52 −132 −591 −221 −51 = negative $1,088 cash contribution, hence **$1,088 investment** [D].
- FY2024: −78 −57 −40 −453 +115 −367 = negative $880, hence **$880 investment** [D].
- FY2023: −778 −69 +580 +196 +328 +59 = positive $316, hence **negative $316 investment**, a cash source [D].
- 9M 2026 investment was negative $205 [D]; 9M 2025 investment was $1,006 [D]. Therefore TTM investment was $1,088 − $205 − $1,006 = **negative $123**, a cash source [D].

This convention is useful for cash-flow reconciliation, but it should not be modeled as a stable percentage of revenue [J]. Molina itself attributed the change from negative $237 million of operating cash flow in 9M 2025 to positive $629 million in 9M 2026 principally to the timing and magnitude of government receivable and payable settlements. ([SEC, Q3 2026 Form 10-Q, pp. 6 and 32; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm))

### Reinvestment

Reported capex combines property, equipment and capitalized internal-use software; the filings do not provide a separate cash figure for each. Gross capitalized-software balances increased by $88 million in 2025, $101 million in 2024 and $72 million in 2023 [D]. These gross balance changes are memo items and must not be added to capex because they may include amounts already in the capex line, acquired assets and other noncash movements. No separate R&D or capitalized-R&D line is reported. ([SEC, 2025 Form 10-K, Note 7, pp. 71–72; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm); [SEC, 2024 Form 10-K, Note 7, pp. 71–72; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992925000023/moh-20241231.htm))

Acquisition cash outlays were $245 million, $344 million and $3 million in 2025, 2024 and 2023 [S]. Identifiable intangibles acquired within those transactions were $61 million for ConnectiCare in 2025, $141 million for Bright Health’s Medicare business in 2024 and $18 million for My Choice Wisconsin in 2023 [S]. These intangibles are part of, not additions to, acquisition spending. ([SEC, 2025 Form 10-K, Note 4 pp. 66–67; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm); [SEC, 2024 Form 10-K, Note 4 pp. 65–66; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992925000023/moh-20241231.htm); [SEC, 2023 Form 10-K, Note 4 pp. 64–65; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992924000033/moh-20231231.htm))

ConnectiCare cost $350 million gross, of which $287 million was assigned to goodwill and $61 million to identifiable intangibles. Net acquisition cash was $245 million after cash acquired. Its higher initial MCR and integration costs mean its eventual return remains unestablished [J].

### One-offs and normalization

The identifiable 9M 2026 adjustments were:

- $93 million pre-tax noncash impairment after deciding to exit Medicare Advantage Prescription Drug products in 2027 [S].
- $33 million of acquisition transaction and integration costs [S].
- $21 million of “other” adjustments, principally termination benefits [S].
- $29 million of acquired-intangible amortization [S].
- Management’s total adjustments were $176 million pre-tax and $131 million after tax, producing adjusted net income of $243 million versus GAAP net income of $112 million [S]. ([Molina/SEC, Q3 2026 earnings release, non-GAAP reconciliation pp. 9–10, furnished October 21, 2026; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000042/moh3q26_er.htm))

Normalization judgment:

- The $93 million impairment and the $21 million termination-benefit category are the clearest nonrecurring items [J].
- Acquisition costs are intermittent, but acquisitions are an explicit part of Molina’s growth strategy; treating every such cost as permanently absent would be aggressive [J].
- Acquired-intangible amortization corresponds mainly to contract rights, member lists and provider networks obtained through acquisitions. It is noncash but reflects assets that may need replacement through future acquisitions or contract wins; it should not automatically be ignored [J].
- Prior-year reserve development is part of insurance estimation, not an external one-off. Favorable development was $352 million in 9M 2026 versus $124 million in 9M 2025; full-year development was $98 million in 2025, $675 million in 2024 and $427 million in 2023 [S]. The TTM favorable release is approximately $326 million [D], but part was absorbed by minimum MLR and cost-corridor provisions. It should be examined through claims runout rather than simply removed or capitalized. ([SEC, Q3 2026 Form 10-Q, Note 6 pp. 13–14 and MD&A p. 24; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm); [SEC, 2025 Form 10-K, Note 10 pp. 74–76; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm))
- FY2025’s 19.8% effective tax rate included a $19 million benefit from transferable energy-related tax credits, versus effective rates of 25.8% in 2024 and 25.5% in 2023 [S]. A normalized tax rate should not assume that discrete benefit recurs unchanged [J].

## Debt, liquidity and diluted shares

Gross senior-note principal was $3.8 billion at September 30, 2026 [S]:

- $800 million, 4.375%, due June 15, 2028.
- $650 million, 3.875%, due November 15, 2030.
- $850 million, 6.500%, due February 15, 2031.
- $750 million, 3.875%, due May 15, 2032.
- $750 million, 6.250%, due January 15, 2033.

There are no senior-note principal maturities in 2026, 2027 or 2029. The balance-sheet carrying amount was $3.771 billion after issuance costs. The $1.25 billion revolving facility was undrawn and available, with a November 20, 2030 maturity. ([SEC, Q3 2026 Form 10-Q, Note 7 pp. 14–15 and MD&A pp. 32–33; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm))

The covenant picture warrants attention. A February 2026 amendment temporarily reduced the minimum interest-coverage covenant from 3.0 times to 1.75 times through December 2026, then 2.0 times in Q1 2027, 2.5 times in Q2 and 2.75 times in Q3. Molina remained in compliance at September 30. S&P lowered the senior-note rating to BB− in April 2026; Moody’s rating was Ba2. ([SEC, Q3 2026 Form 10-Q, Note 7 p. 15 and MD&A p. 33; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm))

Consolidated cash of $4.479 billion and current investments of $4.100 billion should not be treated as unrestricted parent cash. Only $608 million of cash and investments was held at the parent [S]. Regulated subsidiaries had an estimated $3.0 billion minimum capital requirement, and Molina disclosed only that aggregate capital exceeded the minimum—not the precise September surplus. Subsidiaries could distribute only about $170 million without prior regulatory approval. The parent had contributed $130 million to selected health plans during 9M 2026 while receiving $329 million of dividends and returned capital. ([SEC, Q3 2026 Form 10-Q, balance sheet p. 4 and MD&A pp. 30–33; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm))

For modeling today’s diluted share count:

- Legal shares outstanding on October 16: 52.2 million [S].
- Q3 treasury-stock dilution: 0.3 million [S].
- Approximate current diluted count: **52.5 million** [D].

This is only a price-dependent proxy. Another 0.280 million awards were anti-dilutive in Q3 and could become dilutive at another share price. The most recent actual weighted-average diluted count was 51.5 million for Q3 and 51.3 million for 9M 2026. ([SEC, Q3 2026 Form 10-Q, Note 3 pp. 9–10; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm))

## How the business earns money

Molina’s principal customers are state Medicaid agencies and the federal government. Premiums are generally fixed in advance on a PMPM basis. Molina then arranges and pays for medical services and retains the premium less provider claims and administrative expense. Investment income on premium cash received before claims are paid is a secondary profit source.

Medical providers are therefore both essential suppliers and the largest cost base. Primary-care providers may be paid capitation or fee-for-service, specialists are generally fee-for-service, and hospitals may be paid fee-for-service, per diem, diagnosis-related group, capitation or case rates. Pharmacy-benefit management is outsourced under a long-standing agreement with CVS Caremark. ([SEC, 2025 Form 10-K, Item 1 pp. 6–16, especially “Basis for Premium Rates,” “Providers,” “Pharmacy” and “Competitive Conditions”; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm))

### Medicaid

Medicaid represented 75% of FY2025 premium revenue [S]. It includes TANF, aged/blind/disabled, CHIP, Medicaid expansion and LTSS populations. Contracts are normally awarded through state RFPs, typically last three to five years, have renewal options, and can generally be terminated with or without cause.

Revenue is driven by membership, PMPM rates, risk and program mix, and contract wins or losses. Costs are driven by utilization, acuity, provider unit cost, LTSS and pharmacy. In 2025, revenue rose despite lower membership because of rate, mix and new-contract effects. However, MCR increased from 90.3% to 91.8% as higher acuity, behavioral health, LTSS, inpatient/outpatient utilization and high-cost drugs outpaced rates. In 9M 2026, premium revenue was essentially unchanged year over year while membership fell; MCR increased another 140 basis points to 92.6%, particularly from outpatient services and high-cost drugs. ([SEC, 2025 Form 10-K, MD&A pp. 43–44; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm); [SEC, Q3 2026 Form 10-Q, MD&A pp. 28–29; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm))

Revenue concentration is material. FY2025 Medicaid premium revenue included California $4.170 billion/13%, New York $3.221 billion/10%, Texas $5.735 billion/18%, and Washington $4.194 billion/13% [S]. Together these states were 54% of Medicaid premium revenue and approximately 40% of consolidated premium revenue [D]. Washington was extended through 2026, with a further 2027 renewal expected, but a procurement for a 2028 start remained pending. ([SEC, 2025 Form 10-K, “Status of Significant Contracts,” pp. 6–7; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm))

### Medicare

Molina sells MAPD, dual-eligible special-needs plans, highly and fully integrated dual plans, coordination-only D-SNPs, chronic special-needs plans and formerly Medicare-Medicaid demonstration products. Revenue varies with enrollment, member risk scores, geography, benefits and Star ratings.

Molina is exiting MAPD in 2027 to concentrate on dual-eligible members. MAPD represented 117,000 members and $1.566 billion, or 25% of 2025 Medicare premium revenue [S]. The company transitioned five states’ Medicare-Medicaid demonstration members into integrated dual products during 2026; those members generated approximately $1.9 billion of 2025 premium revenue [S]. Medicare MCR rose from 89.1% in 2024 to 92.4% in 2025, principally due to high-acuity dual members, LTSS, drugs and MAPD compression. The 9M 2026 MCR was 91.2%; product mix from the integrated-dual transition was the main year-over-year pressure. ([SEC, 2025 Form 10-K, pp. 8–10 and MD&A pp. 44–45; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm); [SEC, Q3 2026 Form 10-Q, MD&A pp. 27–29; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm))

### Marketplace

Marketplace products require annual federal or state certification and one-year contracts. Rates are filed each spring based on expected utilization, provider unit costs, member acuity, federal risk-adjustment transfers, administration and taxes. The statutory minimum MLR is 80%.

Membership and revenue can move sharply with price, subsidy eligibility, broker activity, special-enrollment rules and risk-adjustment estimates. Molina expanded to 655,000 members in 2025, but Marketplace MCR deteriorated from an unusually low 75.4% in 2024 to 90.6% in 2025. Management cited utilization, insufficient risk-adjustment revenue, high-acuity special-enrollment members, ConnectiCare and program-integrity reconciliations. By September 2026 membership had fallen to 267,000, 446,000 below September 2025, following deliberate pricing and product reductions. The 9M MCR was 88.3%, but Q3 alone was 92.5%, with results affected by risk-adjustment estimate revisions and current-year acuity. ([SEC, 2025 Form 10-K, Item 1 pp. 10–11 and MD&A pp. 44–45; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm); [SEC, Q3 2026 Form 10-Q, MD&A pp. 28–30; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm))

### Approximate unit economics

These PMPM calculations use the arithmetic mean of beginning and ending membership. They are approximations, particularly for seasonal Marketplace enrollment, and are medical margin before centralized G&A, D&A, interest and tax.

| Period and segment | Approx. average members | Premium PMPM | Medical-cost PMPM | Medical-margin PMPM |
|---|---:|---:|---:|---:|
| FY2025 Medicaid | 4.729m [D] | $568.13 [D] | $521.39 [D] | $46.73 [D] |
| FY2025 Medicare | 0.252m [D] | $2,061.84 [D] | $1,904.76 [D] | $157.08 [D] |
| FY2025 Marketplace | 0.529m [D] | $706.84 [D] | $640.20 [D] | $66.64 [D] |
| 9M 2026 Medicaid | 4.470m [D] | $600.92 [D] | $556.35 [D] | $44.57 [D] |
| 9M 2026 Medicare | 0.242m [D] | $2,157.02 [D] | $1,967.40 [D] | $189.62 [D] |
| 9M 2026 Marketplace | 0.461m [D] | $480.60 [D] | $424.44 [D] | $56.16 [D] |

Inputs are Molina’s segment revenue, cost and membership disclosures. ([SEC, 2025 Form 10-K, Note 16 pp. 84–85; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm); [SEC, Q3 2026 Form 10-Q, Note 8 pp. 16–17 and MD&A pp. 28–30; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm))

## Industry, position and competition

The government-sponsored addressable markets are large but highly regulated:

- Medicaid spending was $931.7 billion in 2024, up 6.6% [S]. CMS projects average Medicaid spending growth of 5.0% during 2025–2034, but aggregate spending growth does not establish Molina’s enrollment or margin [J]. ([CMS, “National Health Expenditure Fact Sheet,” national highlights; retrieved November 24, 2026](https://www.cms.gov/data-research/statistics-trends-and-reports/national-health-expenditure-data/nhe-fact-sheet))
- At July 1, 2024, approximately 73.7 million of 86.9 million Medicaid enrollees received some care through managed care, and 67.9 million were in comprehensive managed care [S]. Comprehensive-MCO enrollment fell 11.1% from 2023 as pandemic-era continuous coverage ended. ([CMS, “Medicaid Managed Care Enrollment and Program Characteristics: 2024,” report highlights pp. 3–4 and Table 4 p. 21; retrieved November 24, 2026](https://www.medicaid.gov/medicaid/managed-care/downloads/2024-medicaid-managed-care-enrollment-report.pdf))
- Medicare Advantage enrolled 34.9 million people, 55% of eligible beneficiaries, in 2025, with 5,492 plan options from 164 organizations and estimated payments of $537 billion excluding Part D [S]. ([MedPAC, “The Medicare Advantage Program: Status Report,” March 2026, overview; retrieved November 24, 2026](https://www.medpac.gov/document/chapter-12-the-medicare-advantage-program-status-report-march-2026-report/))
- Marketplace plan selections were 23.1 million for 2026, down 5% from 2025 but 41% above 2023 [S]. ([CMS, “Health Insurance Exchanges 2026 Open Enrollment Report,” p. 1; retrieved November 24, 2026](https://www.cms.gov/files/document/health-insurance-exchanges-2026-open-enrollment-report.pdf))

Using Molina’s September 2026 enrollment against those differently dated national figures gives rough shares of 6.44% of comprehensive Medicaid managed-care enrollment, 0.64% of MA enrollment and 1.16% of Marketplace selections [D]. These are directional enrollment comparisons, not revenue market shares, because dates and definitions are not aligned.

Competitors are substantial. Molina identifies Centene, CVS, Elevance, UnitedHealth and large nonprofits in Medicaid; CVS, Humana and UnitedHealth in Medicare; and Centene as the main low-income Marketplace competitor. State awards consider provider networks, service quality, care management, member satisfaction, reputation and financial resources. Incumbency does not guarantee renewal. ([SEC, 2025 Form 10-K, “Competitive Conditions and Environment,” pp. 15–16; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm))

Current contract activity demonstrates both opportunity and execution risk:

- Florida Kids began October 1, 2026; Molina was the sole selected plan and expects about 120,000 members, through December 2030 [S].
- Wisconsin Region 3 is expected to begin January 2027, initially one year with seven annual renewal options [S].
- Illinois HealthChoice Medicaid is expected to begin January 2027, initially 4.5 years with up to 5.5 years of extensions [S].
- Georgia and Texas implementations have slipped to late 2027 or 2028 [S]. ([SEC, Q3 2026 Form 10-Q, “Other Recent Developments—RFPs,” pp. 26–27; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm))

## Management and incentives

The principal executives disclosed in the 2026 proxy were Joseph Zubretsky, president and CEO; Mark Keim, CFO; James Woys, COO; Jeff Barlow, chief legal officer; and Debra Bacon, executive vice president of Medicaid [S].

The 2025 short-term incentive was 80% based on adjusted EPS and 20% on individual assessment. Target EPS was $24.50, threshold $22.05 and maximum $26.95; actual adjusted EPS was $11.03, and no named executive received the annual cash bonus. The 2023 PSUs also paid nothing because cumulative adjusted EPS of $54.56 was below the $59.36 threshold. The proxy expected the 2024 and 2025 PSUs and special 2024 awards to be forfeited as well. All named executives met ownership guidelines at December 2025. ([SEC, 2026 proxy statement, executive compensation pp. 32, 37–45; filed March 23, 2026; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000014/moh-20260323.htm))

The incentive framework has demonstrated downside accountability, but its heavy reliance on adjusted EPS can reward repurchases and exclusions for acquisition-related costs while not explicitly measuring reserve accuracy, statutory-capital efficiency, medical-cost forecasting or acquisition ROIC [J].

Molina repurchased $1.0 billion of shares in both 2024 and 2025 [S], reducing year-end shares from approximately 58 million in 2023 to 51 million in 2025. At the same time, gross debt increased from $2.2 billion to $3.8 billion. That does not establish whether the repurchases created value; later stages need the purchase prices, normalized earning power and statutory-capital needs [J].

## Regulation and legal matters

P.L. 119-21 changes Medicaid through work/community-engagement requirements, six-month redeterminations for expansion adults, cost sharing, provider-tax limits and state-directed-payment limits. Major eligibility changes begin in 2027, while provider-financing effects phase in over longer periods. Molina estimates the eligibility changes will reduce premium revenue at a 2%–3% annual rate through 2029, primarily in expansion Medicaid; that is management’s estimate, not an established outcome. ([Congressional Research Service, “Health Provisions in P.L. 119-21,” pp. 8–11, 20–26 and summary tables pp. 41–45, August 18, 2025; retrieved November 24, 2026](https://www.congress.gov/crs_external_products/R/PDF/R48633/R48633.3.pdf); [SEC, Q3 2026 Form 10-Q, MD&A pp. 25–26; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm))

Marketplace eligibility, marketing, risk-adjustment and program-integrity rules remain unsettled. CMS’s 2027 rule changes payment parameters and strengthens agent, broker and exchange oversight, but federal litigation vacated or stayed certain failure-to-file-and-reconcile provisions for 2026–2027. ([CMS, “HHS Notice of Benefit and Payment Parameters for 2027 Final Rule,” May 15, 2026, introduction and program-integrity sections; retrieved November 24, 2026](https://www.cms.gov/newsroom/fact-sheets/hhs-notice-benefit-payment-parameters-2027-final-rule); [CMS, “Statement Regarding the Failure to File and Reconcile Requirement for Plan Years 2026–2027,” July 22, 2026, entire statement; retrieved November 24, 2026](https://www.cms.gov/files/document/ftr-requirement-py26-27-statement.pdf))

A securities class action concerning disclosures and earnings guidance was dismissed with prejudice on October 20, 2026. The related derivative plaintiff filed a dismissal with prejudice on October 6. Ordinary-course employment, vendor and provider claims remain, but the latest filing did not identify another individually material proceeding. ([SEC, Q3 2026 Form 10-Q, Note 9 pp. 18–19; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm))

Government-program compliance remains a fundamental tail risk: violations can lead to repayment, fines, marketing restrictions or exclusion from publicly funded programs. This is more important than the recently dismissed shareholder suits [J].

## Limitations

- There is no Q4 2026 filing as of the valuation date. TTM results end September 30.
- Segment “operating income” is not reported. Molina’s disclosed segment profit measure is medical or service margin before centralized operating expense. The segment table below uses that measure and explicitly reconciles it.
- Current diluted shares are an approximation because treasury-stock dilution depends on share price.
- No precise September 2026 aggregate statutory-capital surplus was disclosed.
- PMPM calculations use average beginning/end membership and are not cohort or risk-adjusted economics.
- The national enrollment comparisons use different dates and program definitions.
- This stage identifies the possible drivers and unresolved evidence; it does not assign future probabilities or forecast fair value.

## Required concluding tables

### Baseline

| Line | Trailing twelve months | Latest fiscal year (2025) | Prior fiscal year (2024) | Two fiscal years ago (2023) |
|---|---:|---:|---:|---:|
| Total revenue | $44,127 [D] | $45,426 [S] | $40,650 [S] | $34,072 [S] |
| Premium revenue | $41,588 [D] | $43,052 [S] | $38,627 [S] | $32,529 [S] |
| Medical-care costs | $38,565 [D] | $39,488 [S] | $34,428 [S] | $28,669 [S] |
| Consolidated MCR | 92.73% [D] | 91.72% [D] | 89.13% [D] | 88.13% [D] |
| Operating income | $172 [D] | $781 [S] | $1,707 [S] | $1,573 [S] |
| Operating margin | 0.39% [D] | 1.72% [D] | 4.20% [D] | 4.62% [D] |
| Net income | $(48) [D] | $472 [S] | $1,179 [S] | $1,091 [S] |
| Depreciation and amortization | $161 [D] | $195 [S] | $186 [S] | $171 [S] |
| Capex: property, equipment and capitalized software | $93 [D] | $101 [S] | $100 [S] | $84 [S] |
| Operating working-capital investment; positive = cash use | $(123) [D] | $1,088 [D] | $880 [D] | $(316) [D] |
| Stock-based compensation expense | $105 [D] | $47 [S] | $116 [S] | $115 [S] |
| Net cash paid for acquisitions | $0 [D] | $245 [S] | $344 [S] | $3 [S] |
| Acquired identifiable intangibles, included above | $0 [D] | $61 [S] | $141 [S] | $18 [S] |
| Increase in gross capitalized-software balance; memo only | Not disclosed | $88 [D] | $101 [D] | $72 [D] |
| Separately reported R&D/capitalized R&D | Not reported | Not reported | Not reported | Not reported |
| Gross senior-note principal at period end | $3,800 [S] | $3,800 [S] | $2,950 [S] | $2,200 [S] |
| Diluted share count | Approx. 52.5m current [D]; Q3 weighted average 51.5m [S] | 52.9m weighted average [S] | 57.7m [S] | 58.1m [S] |

### Segments

The “operating income” column contains Molina’s disclosed segment margin. Molina does not allocate G&A, D&A or other corporate expenses to the insurance segments. The derived unallocated row reconciles total segment margins of $3,573 million to consolidated operating income of $781 million.

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Medicaid | State-sponsored TANF, ABD, CHIP, expansion and LTSS managed care; PMPM premiums less claims | $32,240 [S] | $30,579 [S] | $2,652 medical margin [S] |
| Medicare | MAPD, D-SNP, integrated dual and chronic-special-needs coverage; CMS/state risk-adjusted premiums less claims and benefits | $6,235 [S] | $5,542 [S] | $475 medical margin [S] |
| Marketplace | Annual ACA individual-market products; premiums and risk-adjustment receipts less claims, rebates and transfers | $4,487 [S] | $2,506 [S] | $423 medical margin [S] |
| Other | Wisconsin LTSS consulting and ConnectiCare commercial products | $177 [S] | $81 [S] | $23 combined medical/service margin [D] |
| Unallocated/corporate | Premium-tax, investment and other operating revenue, less centralized G&A, premium tax, D&A and other operating expense | $2,287 [S] | $1,942 [S] | $(2,792) operating contribution [D] |

### Moats

No identified moat is presently **structural** [J].

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| State licenses and awarded Medicaid contracts | Medicaid | Legal and regulatory position | Protects access to a defined premium pool during the contract term | State licensing, statutory capital, network adequacy, readiness reviews and winning a formal RFP; counterevidence is that contracts can often be terminated and incumbency does not guarantee renewal | Contract loss, termination, failed readiness review or inability to accept offered rates | Time-boxed |
| Government-program operating and procurement know-how | Whole company | Scarce resources and know-how | Supports bids, compliance, claims administration and state-specific implementation | Embedded systems, actuarial data, compliance staff, care-management processes and a record of operating across 21 states; counterevidence is recent medical-cost forecasting weakness | Repeated service, quality, pricing, reserve or compliance failures impair the record used in future awards | Outcome-dependent |
| Overlapping Medicaid and Medicare footprint for integrated dual eligibles | Medicaid and Medicare | Strategic position | Can coordinate both benefit streams and improve the ability to win FIDE/HIDE dual contracts | Requires both a state Medicaid position and CMS Medicare authority, plus integrated provider and administrative capabilities | States separate the awards, CMS changes alignment rules, or transition economics remain unattractive | Outcome-dependent |
| Provider-network density and centralized administrative scale | Whole company | Cost and scale | Potentially lowers provider unit costs and spreads systems, actuarial and claims costs | Existing member volume, provider contracts, data and centralized services; counterevidence is that larger competitors have at least comparable scale and Molina’s MCR has risen | Provider consolidation, competitors outbid Molina, network inadequacy, or medical costs continue to outrun rates | Outcome-dependent |
| Member/provider continuity and auto-assignment | Medicaid and Marketplace | Customer captivity | Can reduce acquisition cost and help retain members whose providers remain in-network | Existing provider relationships, family continuity and state auto-assignment rules; weak because members often choose annually and marketing is regulated | Contract or provider loss, adverse quality scores, annual switching or a change in state assignment rules | Time-boxed |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| Will Medicaid rate updates catch outpatient, drug, LTSS and acuity trends? | Medicaid MCR was 92.6% in 9M 2026, up 140 bps; rates only partly offset outpatient and high-cost-drug pressure [S] | State rate notices and actuarial certifications, plus quarterly claims frequency, unit-cost and MCR disclosures |
| What is normalized medical margin after reserve development? | Favorable development was $352m in 9M 2026 and $98m/$675m/$427m in FY2025/FY2024/FY2023; some is absorbed by MLR and corridors [S] | Detailed claims triangles, current-year versus prior-year cost disclosure and subsequent paid-claims runout |
| How much revenue, margin and stranded expense disappear with the 2027 MAPD exit? | MAPD contributed 117,000 members and $1.566bn of 2025 premium; Molina recorded a $93m impairment [S] | Final 2027 enrollment, benefit bids, medical margin and expense-runoff disclosure |
| Can integrated dual products earn adequate margins? | Five-state transitions covered products with about $1.9bn of 2025 premium, but mix raised 9M 2026 Medicare MCR [S] | Cohort-level premium, acuity, LTSS, pharmacy and margin data after a full contract year |
| Is Marketplace margin durable after the enrollment reduction? | Membership fell to 267,000; 9M MCR was 88.3%, but Q3 was 92.5% and both periods included risk-adjustment revisions [S] | 2027 effectuated enrollment, approved rates, risk-transfer settlements and statutory MLR filings |
| Will new Illinois, Florida and Wisconsin awards offset contract losses and eligibility attrition profitably? | Florida began in October 2026; Illinois and Wisconsin are expected in January 2027, while Virginia expired and Georgia/Texas slipped [S] | Final membership, PMPM rates, readiness costs and first-year medical margins by contract |
| What is the Washington procurement outcome? | Washington supplied $4.194bn, 13% of 2025 Medicaid premium revenue; the existing contract was only disclosed through 2026 with an expected 2027 renewal [S] | Washington HCA RFP, award and final contract terms |
| What is the exact current statutory-capital surplus? | Molina disclosed a $3.0bn minimum and said total capital exceeded it, but did not disclose the September aggregate; only $170m was distributable without approval [S] | State statutory filings or a company disclosure of aggregate capital and risk-based-capital ratios |
| Why was covenant relief required, and can coverage recover before the thresholds step up? | The interest-coverage threshold was reduced to 1.75 times through 2026 and steps upward during 2027; Molina was compliant at September [S] | Credit-agreement covenant calculations, Q4 2026 earnings and 2027 quarterly coverage |
| Does ConnectiCare earn an adequate return on its $350m purchase price? | $287m was assigned to goodwill; acquired products initially had higher MCRs and 9M 2026 included acquisition/integration costs [S] | Acquired-cohort retention, margin, integration spending, statutory capital and incremental cash flow |
| How much enrollment will P.L. 119-21 and Marketplace rule changes remove, and what acuity remains? | The law introduces work requirements and more frequent redeterminations; management estimates Medicaid premium attrition of 2%–3% annually through 2029, while Marketplace provisions remain in litigation [S/J] | State implementation rules, court outcomes, 2027 enrollment files and observed post-redetermination acuity |