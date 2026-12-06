# Molina Healthcare, Inc. (NYSE: MOH) — Weigh stage

## Scope and conventions

Valuation date: **November 15, 2026**.

Security: **Molina Healthcare, Inc. common stock, ticker MOH, listed on the NYSE**. The latest filing shows one issued common class; the outcomes therefore apply to the publicly traded common stock. [SEC, Molina September 2026 Form 10-Q, cover](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm).

Sources newly investigated for this stage were retrieved November 15, 2026, between 09:44 and 09:53 CST. Research-stage sources were retrieved between 09:27 and 09:38 CST. Figures are marked:

- **[F]** sourced fact.
- **[D]** derived from cited inputs.
- **[J]** judgment.

Outside commentary was used to identify questions, not to set assumptions or probabilities. No analyst estimate, price target, consensus figure, market quotation, or reverse DCF entered the choices.

Calculations reproduce in [02-weigh-outcomes.ps1](C:/Users/Dylan/projects/company-reports/MOH/MOH-20261115T151639Z-01a5/workings/02-weigh-outcomes.ps1).

## Decision

The leading mechanism is a gradual repair of Molina’s existing Medicaid rate-cost spread, with only partial realization of its contract backlog. It receives a **44% probability [J]**. The complete distribution is:

- Rate repair: 44%
- Backlog compounding: 20%
- Policy downsizing: 22%
- Cost squeeze while solvent: 12%
- Capital break/restructuring: 2%

The probabilities were entered independently and sum to exactly **1.000000000000 [D]**; they were not rescaled.

No research-stage fact required correction. One forward assumption did become stale: management’s October and early-November expectation of approximately 6% Medicaid membership attrition in 2027 preceded CMS’s November 13 optional enforcement pause. That assumption remains relevant over 2027–2029 but is no longer reliable as a near-term timing input.

## Evidence that separates the outcomes

### 1. Medicaid rates can repair earnings, but the spread remains unproven

Molina reported a 92.6% nine-month Medicaid MCR and approximately 1.6% pretax margin in its legacy Medicaid book before the new Florida contract. Management said known January 2027 rate increases were approximately 7%, with an expected full-year rate increase near 6% against 5.5%–6% medical trend. At the same time, management described the book as still approximately 300 basis points below its historical funding position. These are management estimates, not observed 2027 results. [Molina, Q3 2026 call transcript, management remarks and analyst Q&A](https://earningscalls.dev/transcripts/molina-healthcare-inc_moh_earnings_call_transcript_2026-10-22).

CMS expressly allows prospective or retrospective risk and acuity adjustment when eligibility changes create significant uncertainty. That gives states a mechanism to compensate plans for a sicker remaining population, but does not compel timely or complete funding. [CMS, *2026–2027 Medicaid Managed Care Rate Development Guide*, “Risk Adjustment” and workforce-transition discussion, p. 55](https://www.medicaid.gov/medicaid/managed-care/downloads/2026-2027-medicaid-rate-guide-022026.pdf).

The economics are highly sensitive. Molina’s Investor Day stated that 100 basis points of Medicaid MCR represents approximately $5 per share. At the valuation share count, that is approximately **$262.5 million after tax and $350 million pre-tax [D]**, using a 25% normalized tax rate. The audited 2025 filing provides an even larger consolidated sensitivity: a one-point MCR increase would have reduced EPS from $8.92 to approximately $2.72, a **$6.20-per-share difference [F]**. [Molina, *2026 Investor Day*, p. 62](https://molinahealthcare.gcs-web.com/static-files/fb34ad07-0207-4378-8bb1-43a83b0a6e7d); [SEC, Molina 2025 Form 10-K, Critical Accounting Estimates, pp. 50–55](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm).

This evidence supports Rate repair, but the narrow spread and lack of observed 2027 claims make Cost squeeze a distinct outcome rather than merely the low end of the same case.

### 2. Contract backlog is real, but timing and economics are not yet secured

The current backlog contains different levels of certainty:

- Florida Kids began October 1, 2026, covers approximately 120,000 members, and runs through December 2030. Florida’s transition documents confirm that affected members were moved to Molina. [SEC, Molina September 2026 Form 10-Q, “Other Recent Developments,” pp. 26–27](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm); [Florida AHCA, *CMS Plan Transition*, plan-transition section](https://ahca.myflorida.com/medicaid/statewide-medicaid-managed-care/2025-2030-smmc-plans/cms-plan-transition.html).
- Illinois awarded Molina a HealthChoice contract expected to start January 1, 2027. Wisconsin issued awards with initial terms and state-controlled extensions. [SEC, Molina September 2026 Form 10-Q, pp. 26–27](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm).
- Molina was the top scorer in Georgia, but protests have delayed implementation.
- Texas issued a notice of intent covering seven STAR/CHIP service areas, but the official procurement page still lists the final notice and operations date as “TBD” and publishes multiple protest records. [Texas HHS, *Procurement Opportunities*, “STAR and CHIP”](https://www.hhs.texas.gov/business/contracting-hhs/procurement-opportunities).

The May Investor Day forecast approximately $48 billion of 2027 premium revenue, assuming Georgia began July 1 and Texas September 1. By October, management’s preliminary 2027 figure had fallen to at least $45 billion as both were pushed toward late 2027 or 2028. That is a **$3 billion, or 6.25%, downward revision [D]**. The claimed 2027 embedded-earnings realization also fell from at least $4.50 to approximately $4.00 per share. [Molina, *2026 Investor Day*, pp. 59–62](https://molinahealthcare.gcs-web.com/static-files/fb34ad07-0207-4378-8bb1-43a83b0a6e7d); [Molina, Q3 2026 call transcript, management remarks](https://earningscalls.dev/transcripts/molina-healthcare-inc_moh_earnings_call_transcript_2026-10-22).

Florida entered Q4 with approximately $100 million of implementation expense and management expected it to move from an approximately negative 5% pretax margin toward breakeven in 2027. That makes successful contract conversion a mechanism distinct from same-store rate repair.

### 3. Policy can reduce the business without destroying its margins

Molina estimates the Medicaid provisions of P.L. 119-21 will reduce premium revenue at a 2%–3% compound annual rate through 2029, principally through Expansion membership. It estimates roughly two-thirds of its Expansion members already work. Provider-tax restrictions begin in 2028 and may take five to ten years to become fully effective. Both the timing and state responses remain uncertain. [SEC, Molina September 2026 Form 10-Q, “Legislative and Regulatory Developments,” pp. 26–27](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm).

On November 13, CMS allowed states to request temporary relief through June 30, 2027, including suspension of certain denials or disenrollments arising from community-engagement implementation. State requests are due December 11. This delays part of the near-term enrollment effect but does not repeal the statute or eliminate later eligibility and funding changes. [CMS, State Medicaid Director Letter #26-006, pp. 2–4](https://www.medicaid.gov/Federal-Policy-Guidance/Downloads/smd26006.pdf).

A federal court also vacated the rule’s narrow medically-frail definition. That may reduce losses among exempt populations but does not settle broader implementation. [U.S. District Court for Massachusetts, *Commonwealth of Massachusetts v. Oz*, October 29, 2026 order, pp. 1–2](https://litigationtracker.law.georgetown.edu/wp-content/uploads/2026/10/Commonwealth-of-Massachusetts_2026.10.29_ORDER-ON-MOTION-FOR-SUMMARY-JUDGMENT.pdf).

Policy downsizing is therefore a separate outcome: membership and premium contract, but state rate and acuity adjustments keep the remaining business profitable. If costs are not funded, the mechanism instead becomes Cost squeeze.

### 4. Integrated duals are a genuine but conditional growth mechanism

Beginning in 2027, a D-SNP affiliated with a Medicaid MCO generally may newly enroll full-benefit dual-eligible members only when they are aligned with that Medicaid plan. By 2030, continued enrollment generally also must be aligned, subject to specified exceptions. This can direct enrollment to organizations holding both contracts, but it disappears wherever Molina loses or lacks the Medicaid award. [CMS, *Frequently Asked Questions and Enrollment Scenarios for §422.514(h)*, pp. 1–4](https://www.cms.gov/files/document/cy-2027-updates-514hfaqs.pdf).

Molina is exiting traditional MAPD and focusing on integrated duals. Its five-state MMP transition represented approximately $1.9 billion of 2025 premium revenue. [SEC, Molina September 2026 Form 10-Q, pp. 25–27](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm).

This supports Backlog compounding when combined with contract wins. It is insufficient by itself to create another outcome because its effect depends on the same state-contract footprint.

### 5. Marketplace changes are cross-cutting, not a standalone outcome

Molina had reduced Marketplace membership to approximately 267,000 by September 2026 and expected roughly 250,000 at year-end. The 2027 federal rule removes the low-income special-enrollment pathway and expands pre-enrollment verification, while premium-tax-credit eligibility and required contributions have become less favorable for some consumers. [SEC, Molina September 2026 Form 10-Q, pp. 26–28](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm); [CMS, *HHS Notice of Benefit and Payment Parameters for 2027 Final Rule*, special-enrollment and eligibility-verification sections](https://www.cms.gov/newsroom/fact-sheets/hhs-notice-benefit-payment-parameters-2027-final-rule).

Management believes its deliberately reduced book can reach approximately breakeven. The contrary risk is that a smaller and less stable risk pool retains disproportionate morbidity. Because Marketplace is much smaller than Medicaid and the result depends mainly on risk-pool composition, it conditions O1–O4 rather than constituting a separate future.

### 6. Reserving and prior authorization affect severity, not the outcome taxonomy

Molina recognized $352 million of favorable prior-year reserve development in the first nine months of 2026 versus $124 million in the prior-year period. The claims liability remains estimate-sensitive: at FY2025, a two-point completion-factor change altered the illustrative liability by $415 million. [SEC, Molina September 2026 Form 10-Q, claims-liability tables, pp. 13–14](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm); [SEC, Molina 2025 Form 10-K, Critical Accounting Estimates, pp. 50–55](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm).

Current prior-authorization reporting does not establish a company-wide regulatory failure. Molina’s Illinois Medicaid report shows 5,070 denied physical-health requests from 79,186 requests, or **6.40% [D]**, and average response times of 33.06 hours for standard and 17.22 hours for expedited requests. Individual Texas plan reports vary more widely, including standard denial rates from 6% to 17% for major products, with substantial shares of appealed denials later approved. [Molina of Illinois, *2025 PA Reform Act Report*, physical-health and timing tables](https://www.molinahealthcare.com/-/media/Molina/PublicWebsite/PDF/Providers/il/Reports-PA-Reform-Act/MHIL_Molina_Medicaid_2025_PA_Reform_Act_Report_Final508.ashx); [Molina of Texas, *2025 Prior Authorization Reports*, plan tables](https://www.molinahealthcare.com/providers/tx/medicaid/forms/PA.aspx).

CMS’s 2026 decision-time and reporting rules and 2027 API requirements create real implementation expense and transparency, but present evidence is insufficient to make authorization performance an independent outcome. [Molina of California, *CMS-0057-F Provider Bulletin*, p. 1](https://www.molinahealthcare.com/-/media/Molina/PublicWebsite/PDF/Providers/ca/Medicaid/Provider-Bulletin-11-12-2025-CMS-Interoperability-and-Prior-Authorization-Final-Rule-CMS-0057-F-IM-IE-LA-OC-SAC-SD.ashx).

Reserve deterioration, improper denials, or quality failures therefore increase the severity or probability of O4 and O5.

### 7. Capital stress warrants a separate restructuring tail

At September 2026 Molina had:

- $3.8 billion principal amount of senior notes, including $800 million due June 2028.
- Approximately $191.4 million of annual contractual note coupons [D].
- A $1.25 billion undrawn revolver.
- $608 million of parent cash and investments.
- Approximately $170 million of ordinary subsidiary-dividend capacity.
- Approximately $3.0 billion of minimum statutory-capital requirements.
- BB− and Ba2 senior-note ratings.

The revolver’s interest-coverage covenant was temporarily reduced to 1.75 through December 2026, then steps back toward 3.0. Molina was compliant at September 30. [SEC, Molina September 2026 Form 10-Q, debt Note 7 p. 15 and Liquidity pp. 30–32](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm).

These facts make near-term restructuring unlikely, but a combination of medical losses, statutory-capital contributions and inability to refinance the 2028 notes would be economically different from a solvent operating impairment. It is therefore retained as O5 rather than buried in O4.

## Probability discipline

Management’s forecasts receive less weight than contract and regulatory facts. Molina initially guided to at least $24.50 of 2025 adjusted EPS but delivered $11.03, a **$13.47 or 54.98% shortfall [D]**. No 2025 annual cash bonus was paid because results fell below threshold. [Molina, *Fourth Quarter and Year-End 2024 Results*, 2025 guidance table](https://investors.molinahealthcare.com/news-releases/news-release-details/molina-healthcare-reports-fourth-quarter-and-year-end-2024); [SEC, Molina 2026 proxy, annual-incentive discussion, pp. 40–47](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000014/moh-20260323.htm).

That history does not prove the current rate-repair thesis false. It does, however, prevent the May 2026 $64 billion premium and $25 adjusted EPS targets from determining the distribution.

Probability reasoning:

- **O1 44%:** supported by known rate notices, CMS acuity-adjustment mechanisms, Florida’s completed launch and management’s evidence that legacy margins remain positive. Opposed by continued underfunding, narrow margins and unobserved claims.
- **O2 20%:** supported by real Florida, Illinois and Wisconsin contracts, Georgia scoring, Texas intent and aligned-dual rules. Opposed by protests, delayed starts, new-store losses and the $3 billion reduction in the 2027 premium outlook.
- **O3 22%:** supported by enacted eligibility, Marketplace and provider-tax changes. The CMS pause and court ruling reduce near-term timing confidence, while acuity adjustment can protect margins.
- **O4 12%:** supported by the 2025–2026 MCR deterioration, extreme MCR sensitivity and execution demands across Florida, duals and Marketplace. Higher 2027 rates, parent liquidity and the revolver are contrary evidence.
- **O5 2%:** supported by leverage, covenant relief, statutory-capital dependence and the 2028 maturity. Compliance, the undrawn revolver, parent cash and permitted subsidiary dividends keep it a small tail.

## Outcome economics and owner cash flow

The ranges below size mechanisms but are not DCF schedules or fair values.

Owner-cash margin follows the required bridge:

> net income attributable to common + D&A − capex − working-capital investment − other reinvestment + net borrowing.

For O1–O4, the calculation assumes:

- A normalized 25% tax rate [J].
- D&A less capex equal to 0.20% of total revenue [J], close to the recent filed relationship.
- SBC remains expensed.
- Zero normalized net borrowing.
- Zero acquisition spending; the company’s May target included $4 billion of M&A revenue, which is deliberately excluded.
- Zero normalized working-capital investment in O1–O3 and a 0.40%-of-revenue investment in O4 [J].
- Optional acquisitions must later be included as other reinvestment, with acquisition debt and acquired assets counted only once.

This produces:

| Outcome | Adjusted pretax margin [J] | Owner-cash margin of total revenue [D/J] |
|---|---:|---:|
| O1 Rate repair | 1.8%–2.3% | 1.55%–1.93% |
| O2 Backlog compounding | 2.5%–3.0% | 2.08%–2.45% |
| O3 Policy downsizing | 1.4%–1.9% | 1.25%–1.63% |
| O4 Cost squeeze | 0.0%–1.0% | (0.20)%–0.55% |
| O5 Capital break | Negative/unbounded | Negative; filings do not support a reliable bound |

The 2029 premium bands are judgments anchored to the company’s current approximately $42 billion guidance, the reduced preliminary 2027 outlook of at least $45 billion, and the Investor Day bridge. They exclude the $4 billion acquisition contribution and do not assume that all “projected initiatives” occur.

## Candidate disposition

| Candidate mechanism | Disposition |
|---|---|
| Existing-footprint rates catch medical cost | Retained as O1 |
| Florida, Georgia, Texas and aligned duals compound | Retained as O2 |
| Eligibility and funding policy shrink the business while rates preserve margins | Retained as O3 |
| Rates continue to lag cost but liquidity preserves solvency | Retained as O4 |
| Statutory-capital losses plus refinancing failure | Retained separately as O5 |
| Marketplace collapse | Merged as a condition of O3/O4; too small and cross-cutting to stand alone |
| Reserve reversal | Condition of O4/O5, not a separate business mechanism |
| Prior-authorization or quality failure | Condition of O4/O5; current evidence does not establish company-wide failure |
| M&A roll-up | Rejected as an outcome: no material transaction is pending, and purchase spending cannot be assumed away |
| Cyber or macro shock | Cross-cutting condition inside affected outcomes |
| Leadership change | Rejected: no material pending executive transition was disclosed in the latest filing |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Medicaid rate recovery versus cost trend | Q3 analyst Q&A; [Healthcare Dive, *Molina joins Medicaid recovery bandwagon despite mixed Q3*](https://www.healthcaredive.com/news/molina-q3-2026-medicaid-recovery-momentum/833650/) | Q3 filing MCR tables, pp. 23–29; CMS rate guide p. 55; company’s rate notices | **Drives O1 and O4.** The rate mechanism exists, but actual 2027 claims decide whether it works. |
| Work requirements, redeterminations and member acuity | Analysts, management and news | Molina 10-Q pp. 26–27; CMS Letter #26-006 pp. 2–4; Massachusetts court order pp. 1–2 | **Drives O3; conditions O1/O2/O4.** The November pause changes timing, not the long-run statutory mechanism. |
| Florida Kids launch and margin ramp | Analyst Q&A and company announcement | Molina 10-Q pp. 26–27; Florida AHCA transition page | **Drives O2; conditions O1/O4.** Membership transferred, but profitable operation is not yet observed. |
| Georgia and Texas timing | Analyst Q&A and management | Molina 10-Q pp. 26–27; Texas HHS “STAR and CHIP” procurement page | **Drives O2.** Georgia remains protested and Texas has only intent, with final award and start dates TBD. |
| Integrated duals and aligned enrollment | UBS conference Q&A and management | CMS §422.514(h) FAQs pp. 1–4; Molina 10-Q pp. 25–27 | **Drives O2; conditions O1.** Advantage exists only where Molina holds both Medicaid and D-SNP positions. |
| Marketplace membership and risk-pool stability | Analysts, news and management | CMS 2027 final rule; Molina 10-Q pp. 26–28 | **Conditions O1–O4.** It changes segment economics but is not large enough to define the company outcome alone. |
| Reserve development | Analyst Q&A | Molina 10-Q claims tables pp. 13–14; 2025 10-K pp. 50–55 | **Conditions O4/O5.** Rejected as a standalone outcome because reserve revisions reflect the same medical-cost mechanism. |
| Capital deployment and acquisitions | UBS conference Q&A and Investor Day | Investor Day pp. 63–74; September 10-Q liquidity pp. 30–32 | **Rejected as a standalone outcome.** No material acquisition is announced; M&A revenue is excluded unless spending and financing are modeled. |
| Prior authorization and compliance | Research open question; provider discussion | Molina 2025 Illinois and Texas PA reports; CMS-0057-F bulletin | **Conditions O4/O5.** Current plan-level variation warrants monitoring but does not prove a company-wide failure. |
| Refinancing and covenant capacity | Filing, ratings actions and analyst questions | September 10-Q debt Note 7 p. 15 and liquidity pp. 30–32 | **Drives O5; conditions O4.** The decisive test is statutory capital plus refinancing of the June 2028 notes. |

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| **O1** | **Rate repair** | State rate actions approximately catch cost in the current footprint; Florida moves toward breakeven, while Georgia/Texas or aligned-dual growth contributes only partially. Marketplace is pruned to approximately breakeven. **2029 premium: $45–$53 billion [J]. Pretax margin: 1.8%–2.3% [J]. Owner-cash margin: 1.55%–1.93% [D/J].** Existing debt is refinanced; no normalized net borrowing, large acquisition, or buyback is assumed. | **44%** | Known 2027 rates and CMS acuity mechanisms support repair, but rate sufficiency and claims trend remain unobserved. Molina’s forecast-error record and MCR sensitivity prevent a majority probability. | 2027 state rate certifications; quarterly legacy Medicaid MCR and prior-year development; Florida’s 2027 margin; FY2027 statutory-capital and dividend disclosures. |
| **O2** | **Backlog compounding** | Florida reaches target economics; Georgia and Texas survive challenge and launch by 2028; Illinois, Wisconsin and integrated D-SNP enrollment add profitable scale. **2029 premium: $53–$60 billion [J], excluding the Investor Day’s $4 billion M&A contribution. Pretax margin: 2.5%–3.0% [J]. Owner-cash margin: 2.08%–2.45% [D/J].** Organic growth is funded from retained earnings and permitted subsidiary dividends; acquisitions are excluded. | **20%** | The contracts, scoring positions and aligned-enrollment rules are real. Protests, delayed dates, Florida’s initial loss and the reduction from $48 billion to at least $45 billion of 2027 premium are material contrary evidence. | Final Georgia/Texas protest decisions and signed contracts; actual go-live dates in 2027–2028; Florida and new-contract margins; aligned D-SNP enrollment through 2029. |
| **O3** | **Policy downsizing** | Work, verification, Marketplace and later provider-tax rules materially reduce membership and premium, but rates adjust for remaining-member acuity and Molina exits unattractive markets. **Trough/2029 premium: $36–$43 billion [J]. Pretax margin: 1.4%–1.9% [J]. Owner-cash margin: 1.25%–1.63% [D/J].** M&A and repurchases stop; refinancing is met through internal capital and ordinary debt markets. | **22%** | Enacted rules support contraction; CMS’s temporary pause and the court decision make the timing less severe. This outcome requires margins to remain adequate despite a smaller business. | State pause elections after December 11, 2026; eligibility results after June 30, 2027; 2027–2029 Expansion enrollment and acuity; state budgets and provider-tax responses beginning in 2028. |
| **O4** | **Cost squeeze** | Medical trend, acuity and implementation costs continue to outrun rates; Florida, duals or Marketplace remain loss-making, and some prospective awards are delayed or abandoned. Molina remains solvent but restricts growth and capital returns. **Premium: $36–$45 billion [J]. Pretax margin: 0%–1.0% [J]. Owner-cash margin: (0.20)%–0.55% [D/J].** Parent liquidity or the revolver may be required; such actual borrowing must enter the later owner-cash bridge separately. | **12%** | The 2025–2026 MCR deterioration, one-point earnings sensitivity, reserve uncertainty and simultaneous implementations support this downside. Higher rate notices, positive legacy margins and available liquidity are contrary evidence. | Q4 2026–FY2027 rate-versus-trend results; reserve development; Florida and duals margins; statutory-capital contributions; covenant headroom. |
| **O5** | **Capital break** | Adverse medical and reserve losses require statutory-capital support while refinancing access deteriorates. Covenant failure, inability to refinance the June 2028 notes, restructuring or default produces severe equity impairment. Owner cash is negative and cannot be bounded from filings; emergency borrowing does not cure the underlying loss. | **2%** | $3.8 billion of debt, temporarily eased covenants, regulated capital and the 2028 maturity establish the mechanism. Covenant compliance, an undrawn $1.25 billion revolver, $608 million of parent liquidity and $170 million ordinary dividend capacity keep it a small tail. | Covenant tests through September 2027; rating and refinancing terms; statutory-capital disclosures; refinancing or repayment of the $800 million notes due June 15, 2028. |