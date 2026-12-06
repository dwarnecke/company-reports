# ANT — Research

All monetary amounts are USD millions unless stated otherwise. Share counts are millions. Evidence labels: **[F]** sourced fact, **[D]** derived from sourced figures, **[J]** judgment, **[O]** outside or unverified evidence. No market quote, outside estimate, price target, or desired valuation entered the analysis.

## Source register

- **S1** — Anthropic, PBC / SEC, *Form S-1/A Amendment No. 2*, registration no. 333-299633, accession 0001628280-26-072484, filed November 10, 2026. [Filing](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm). Retrieved November 11, 2026, 10:39–10:58 a.m. CT.
- **GOOG** — Alphabet Inc. / SEC, *Form 10-Q for the quarter ended September 30, 2026*. [Filing](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm). Retrieved November 11, 2026, 10:55 a.m. CT.
- **OAI** — OpenAI, Sarah Friar, *A business that scales with the value of intelligence*, January 18, 2026. [Company publication](https://openai.com/index/a-business-that-scales-with-the-value-of-intelligence/). Retrieved November 11, 2026, 10:55 a.m. CT.
- **MV** — Menlo Ventures, *2026: The State of Enterprise AI*, especially “Key Findings” and “Methodology.” [Report](https://menlovc.com/perspective/2026-the-state-of-enterprise-ai/). Retrieved November 11, 2026, 10:56 a.m. CT.
- **Reviews** — Gartner Peer Insights, [*Claude Reviews & Ratings 2026*](https://www.gartner.com/reviews/product/claude?marketSeoName=enterprise-ai-assistants); G2, [*Claude Reviews & Product Details*](https://ai.g2.com/product/anthropic-claude); Glassdoor, [*Anthropic Reviews*](https://www.glassdoor.ca/Reviews/Anthropic-Reviews-E8109027.htm). Retrieved November 11, 2026, 10:56 a.m. CT.
- **Practitioner anecdotes** — Reddit r/ClaudeAI threads [*Enterprise pricing may make Claude untenable*](https://www.reddit.com/r/ClaudeAI/comments/1rnb6rw/enterprise_pricing_may_make_claude_untenable/) and [*Anthropic cancelled the wrong org…*](https://www.reddit.com/r/ClaudeAI/comments/1vkwdbe/anthropic_cancelled_the_wrong_org_kept_3900_of/). Retrieved November 11, 2026. These are unverified anecdotes, not facts.

## Required tables

### Baseline

| Line | Latest fiscal year: FY2025 | Current year-to-date: 9M2026 | Prior-year year-to-date: 9M2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 4,585 [F] | 33,242 [F] | 2,545 [F] | **35,282 [D]** |
| Net loss | (41,965) [F] | (104,039) [F] | (25,107) [F] | **(120,897) [D]** |
| D&A | 40 [F] | 250 [F] | 24 [F] | **266 [D]** |
| Capital expenditure | 131 [F] | 925 [F] | 111 [F] | **945 [D]** |
| Working-capital investment; negative denotes release | (3,257) [D] | (438) [D] | (2,340) [D] | **(1,355) [D]** |
| Lease/equipment prepayments—other identified reinvestment | 54 [F] | 1,955 [F] | 51 [F] | **1,958 [D]** |
| Stock-based compensation, functional-expense presentation | 1,165 [F] | 3,255 [F] | 591 [F] | **3,829 [D]** |
| Net borrowing | 3,450 [D] | (88) [D] | 2,050 [D] | **1,312 [D]** |

Formula for every TTM row: FY2025 + 9M2026 − 9M2025. Revenue and net loss come from S1 F-7; D&A, capex, SBC, cash-flow working-capital components, lease/equipment prepayments and financing cash flows come from S1 F-12–F-14 and related notes. The working-capital definition is the negative of the cash-flow-statement effects from receivables, prepaid and other operating assets, payables/accruals and other operating liabilities, and deferred revenue; it excludes cash, borrowings and lease liabilities.

### Moats

No presently evidenced moat qualifies as **structural** beyond forecast year 10. Each current barrier is either vulnerable to rapid technical imitation or depends on Anthropic continuing to convert its present assets into superior economics.

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Hosted model weights, training methods and protected technical IP | Protected IP | Reduces direct copying and can preserve differentiated capability, pricing or unit economics [J] | Hosted-only access; trade-secret controls; confidentiality/IP-assignment agreements; 40 issued U.S. and 26 issued foreign patents at September 30, 2026 [F] | Patent expiry or invalidation; weight theft or leakage; successful distillation/design-around; independent rival development; model obsolescence | Outcome-dependent |
| Proprietary realistic post-training task portfolio | Proprietary data and evidence base | May improve reliability on professional and agentic work and shorten post-training cycles [J] | Anthropic says it has made substantial proprietary investment in complete, realistic tasks whose breadth and realism are difficult to observe and replicate [F] | Rival datasets catch up; tasks or data diffuse; synthetic-data methods substitute; customer workloads change; claimed advantage fails independent comparison | Outcome-dependent |
| Multi-chip training and inference orchestration | Process power and learning curve | Prospective lower compute cost, broader chip supply and faster deployment of new hardware [J] | Existing proprietary orchestration across AWS Trainium, Google TPUs, NVIDIA and AMD hardware; demonstrated revenue growth faster than disclosed compute expense, although not against a rival benchmark [F] | Standard runtimes commoditize orchestration; rivals imitate it; hardware/model architecture changes; key staff loss; measured cost advantage disappears | Outcome-dependent |
| Contracted frontier-compute capacity and Anthropic Direct buildout | Efficient scale and entry deterrence | Prospective capacity availability and lower long-run cost than emergency short-term compute [J] | Signed commitments, long lead times, power/site access and large capital requirements; $900.9 billion aggregate committed spend, including $451.6 billion before 2031 [F] | Capacity becomes abundant; open models reduce frontier demand; infrastructure is underutilized; counterparties fail; Anthropic cannot fund or execute the buildout | Outcome-dependent |
| FedRAMP High authorization and facility clearance for sensitive government work | Regulatory and reimbursement standing | Eligibility for workloads unavailable to an ordinary software entrant [F/J] | Granted authorization/clearance and compliance systems already in place [F] | Revocation; adverse procurement decision; Section 4713 designation; clearance or rule change; displacement by another authorized supplier | Outcome-dependent and narrow |

Sources: S1 pp. 143–148, 198–205, 235–246, especially pp. 238–240 for post-training and inference, pp. 244–246 for IP and competition, and F-60 for commitments.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Approximately 900% Net Revenue Retention | Result mistaken for cause; internal, unaudited, three-month cohort calculation with a $1 base-period threshold, and not proof of contractual lock-in | Customer expansion evidence and an open question about sustainable retention |
| Revenue growth, customer counts, run-rate revenue, gross margin and claimed market share | Results mistaken for causes | Operating evidence and outcome questions; never terminal returns by themselves |
| Claude’s capability, safety, coding quality or speed | Product merit until a protected mechanism prevents replication | Product-performance and customer-demand evidence |
| Large and rapidly growing AI market | Market opportunity that attracts competitors | Industry demand and competitive intensity |
| New models, agents, planned products, pending patents and future Public Benefit Fund issuances | Contingent or unproven | Execution, dilution and outcome questions |
| Research talent, culture, founder expertise, R&D spending and “talent density” | Capability claims without independently measured rival-resistant results | Execution and management assessment |
| Cash balance, subscription revenue and model/product breadth | Cushion or diversification | Funding resilience and operating volatility |
| Amazon, Google, Microsoft, NVIDIA, AMD and other strategic relationships | Support rivals can obtain; several partners are also suppliers, channels, investors or competitors | Funding, channel concentration and bargaining power |
| First-mover position and competitors’ temporary model problems | Head start or rival weakness | Near-term commercial evidence only |
| Enterprise workflow integrations and annual contracts | No demonstrated broad switching-cost barrier; many customers may reduce or cease use and multi-provider deployment is common | Retention, gross-churn and contract-duration questions |
| Customer-feedback or usage “flywheel” | No evidence that each additional customer increases value to other customers or that usable customer data is exclusive | Potential product improvement, not a present network effect |
| Claude brand and safety reputation | No independently measured price premium or preference; reputation can reverse after a model or safety incident | Demand, customer trust and risk |
| CSP marketplaces and the partner network | Distribution access is valuable but non-exclusive and available to well-funded competitors | Growth and channel economics |
| SOC, ISO and ordinary enterprise certifications | Obtainable by rivals | Cost of entry and enterprise sales readiness |
| Anthropic’s current scale | Scale is a result; the qualifying mechanism, where present, is the contracted capacity and sunk infrastructure above | Efficient-scale analysis only through the underlying contracts and capital barrier |
| Partner financing and falling chip costs | Support rivals can obtain | Funding availability and industry cost |
| Management’s claim that post-training data is durable | Claim alone is not a moat | Counted only because an installed proprietary task portfolio exists; durability still requires independent economic evidence |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How much revenue survives enforcement against policy-violating customers? | Anthropic says 5%–7% of 9M2026 revenue came from customers later determined to violate usage policies or commercial terms, with restrictions beginning in August–September 2026 [F; S1 risk factors and operating-metric discussion, pp. 72–74, 202–203] | Several post-enforcement quarters showing revenue, churn and cohort expansion without those accounts |
| Is the 85.5% 9M2026 serving gross margin sustainable? | Gross margin rose from negative 94.8% in FY2024 to 85.5% in 9M2026, but total compute includes large research/internal usage outside cost of revenue; $5.0 billion of high-priced short-term compute reduced Q3 operating results [F/D; S1 pp. 143–148, F-7, F-40] | Token-level serving cost, model mix, committed-versus-short-term capacity rates and subsequent quarterly margins |
| Can demand absorb $900.9 billion of commitments? | $451.6 billion is expected before 2031, $70.7 billion within 12 months, while TTM revenue is $35.3 billion; some commitments are subject to termination or contingencies [F/D; S1 pp. 146–148 and F-60] | Capacity delivery schedule, contracted customer demand, cancellation rights, power economics, utilization and revenue-to-capacity reconciliation |
| What will the final economic share count and Amazon-note liability be? | The preliminary pro forma supports 15,670.720 million gross diluted economic shares, but $110.873 billion of note liability remains because of Amazon’s ownership cap [F/D; S1 cover, Capitalization and Dilution pp. 130–139] | Effective final prospectus, closing share schedule, final concurrent placement and post-closing Amazon conversion/liability table |
| Does customer embedding create real lock-in? | 900% NRR and expanding enterprise use are strong adoption results, but many customers lack long-term commitments and may use several providers [F; S1 definition p. 3, risk factors and pp. 203–205] | Gross retention, logo churn, contract duration, workload portability, multi-vendor share and migration cost by customer vintage |
| Is the performance advantage durable against OpenAI, Google and open-weight models? | Anthropic identifies OpenAI and Google as primary rivals; both have substantial capital, customer bases and first-party distribution [F; S1 pp. 244–245]. Outside benchmark and survey evidence changes rapidly [O] | Reproducible independent price/performance and reliability evaluations across several model generations |
| What is the cash exposure from copyright, antitrust, consumer, FTC and government-procurement matters? | Except for Bartz, losses are not estimable; several cases are preliminary, and nonmonetary remedies could matter [F; S1 pp. 249–251 and F-60–F-62] | Judgments or settlements, insurance recovery, legal reserves, final FTC response and final appellate disposition of the government designation |
| What are the actual supplier and marketplace economics? | CSP marketplaces produced 44% of 9M2026 revenue and 52% of September receivables; substantially all earlier compute came from three CSPs [F; S1 pp. 64–69 and F-24–F-29] | Contract pricing, marketplace fees, chip/provider volumes, renewal rights and cost per delivered token |
| How will PBC control affect capital allocation for Class A owners? | The Founder LLC will hold 50.1% of general voting power; the LTBT elects a board majority; future benefit-fund equity issuances may dilute owners [F; S1 cover and pp. 251–256] | Post-IPO board decisions, public-benefit reports, milestone issuances and returns on compute/capital commitments |
| What is sustainable dilution? | TTM SBC is $3.829 billion; the S-1 discloses large unrecognized compensation and an expected effectiveness-related charge, plus donation matching and potential benefit-fund issuances [F/D; S1 pp. 132–139, F-50–F-55] | Final grant and vesting schedules, tax withholding, donation settlement, post-IPO grants and diluted-share disclosures |

# Valuation date and security

**Valuation date: November 11, 2026.** This was read from the shell with `Get-Date`; the recorded local time was 10:57:46 a.m. CST, UTC−06:00.

**Security: Anthropic, PBC Class A common stock, proposed Nasdaq Global Select Market ticker ANT.** The legal issuer is a Delaware public benefit corporation. The preliminary prospectus is dated November 10, 2026 and offers 825.0 million Class A shares, of which 801.351 million are primary and 23.649 million are secondary, at an indicated $70–$78 range. The company has applied for listing, but the filing remains “Subject to Completion,” and there was no public market before the offering. Consequently, ANT was a **proposed rather than an effective traded security** on the valuation date. [F; S1 cover pp. i–ii]

The valuation must be tied to Class A: each Class A share has one vote and the same economic rights as Class N. Class N is normally nonvoting and generally converts to Class A on permitted transfers to unaffiliated third parties. Classes T, F and E have governance rights but no economic rights. [F; S1 cover and Description of Capital Stock]

# Baseline inputs

## Filing history and scope

Anthropic was founded in 2021, but the S-1 contains audited financial statements only for FY2023–FY2025 and unaudited nine-month statements for 2025 and 2026. Those are **all filed fiscal years**, satisfying the policy’s “every year filed if fewer than five” rule. EY audited FY2025; Grant Thornton audited FY2023 and FY2024. [F; S1 F-2–F-5]

## TTM bridge and recheck

The TTM period ends September 30, 2026.

- Revenue: 4,585 + 33,242 − 2,545 = **35,282**.
- Net loss: (41,965) + (104,039) − (25,107) = **(120,897)**.
- D&A: 40 + 250 − 24 = **266**.
- Capex: 131 + 925 − 111 = **945**.
- Working-capital investment: (3,257) + (438) − (2,340) = **(1,355)**, meaning a $1.355 billion release.
- Other reinvestment in lease/equipment prepayments: 54 + 1,955 − 51 = **1,958**.
- Net borrowing: 3,450 + (88) − 2,050 = **1,312**.
- SBC: 1,165 + 3,255 − 591 = **3,829**.

The arithmetic was rerun in decimal PowerShell and all reconciliation checks passed. The reusable calculation is in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261111T163904Z-4c21/workings/01-research-baseline.ps1).

## Historical ratios

| Period | Gross margin | Operating margin | Capex / revenue | D&A / revenue | WC investment / revenue | SBC / revenue | Revenue / total compute expense |
|---|---:|---:|---:|---:|---:|---:|---:|
| FY2023 | 36.6% | (1,343.9%) | 4.9% | 7.3% | 2,858.5% | 70.7% | 0.095x |
| FY2024 | (94.8%) | (772.0%) | 3.9% | 5.4% | 786.8% | 49.7% | 0.153x |
| FY2025 | 39.5% | (175.8%) | 2.9% | 0.9% | (71.0%) | 25.4% | 0.626x |
| 9M2025 | 29.4% | (205.3%) | 4.4% | 0.9% | (91.9%) | 23.2% | 0.581x |
| 9M2026 | 85.5% | (3.8%) | 2.8% | 0.8% | (1.3%) | 9.8% | 1.767x |
| TTM | **83.6%** | **(11.6%)** | **2.7%** | **0.8%** | **(3.8%)** | **10.9%** | **1.622x** |

[F/D; S1 F-7–F-14 and F-40]

The early working-capital ratios are distorted by very small revenue denominators and rapid pre-revenue investment. Gross margin is serving gross margin: substantial research, model-development and internal compute sits below gross profit. It therefore should not be treated as token-level contribution margin. [J]

SBC differs by $7 million between the functional-expense and cash-flow addback presentations in FY2025 and 9M2025. The difference relates to share-repurchase accounting disclosed in Note 10 and cancels in the TTM bridge; the functional-expense figures are used for ratio consistency. [F/D; S1 F-50–F-55]

## Revenue composition and operating indicators

TTM revenue was:

- Consumption/pay-for-intelligence: **$27.977 billion, 79.3%** [D].
- Subscription: **$7.305 billion, 20.7%** [D].
- United States: **$25.022 billion, 70.9%** [D].
- International: **$10.260 billion, 29.1%** [D].

Customers pay primarily by token, with spending driven by model class and usage. Subscription terms are generally 12 months or less. A growing group of enterprises accepts noncancelable annual or multiyear minimum-spend commitments in exchange for a committed price list. Payment terms are generally under 60 days, and subscriptions are commonly prepaid. [F; S1 pp. 144–146 and Note 2, F-24–F-29]

Remaining performance obligations were $13.8 billion at September 30, 2026, with approximately 75% expected to be recognized in the next 12 months. [F; S1 Note 2, F-27]

## One-offs and normalization inventory

| Item | Amount and period | Line and treatment |
|---|---|---|
| Convertible-note, derivative-liability and SAFE fair-value expense | **$108,525 TTM [D]** | Separate nonoperating line: 34,308 FY2025 + 94,324 9M2026 − 20,107 9M2025. Noncash valuation expense; a normalization candidate only if the related liability/conversion shares are treated consistently. [S1 F-7] |
| Other financial-instrument fair-value expense | **$10,277 TTM [D]** | Identified within other income/expense and the fair-value liability note. Financing-related and noncash, but cannot be removed while also ignoring the associated liability. |
| Donation-matching liability charge | **$2,627 TTM [D]** | 541 FY2025 + 2,086 9M2026. Economically dilutive and part of an ongoing program; it is not a free addback. |
| Bartz copyright settlement | **$1,500 in FY2025; zero TTM bridge effect [F/D]** | Separate operating line. The same $1.5 billion was included in 9M2025, so it cancels from TTM. $450 million remained accrued at September 30, 2026. [S1 F-7 and F-60–F-61] |
| Stock-based compensation | **$3,829 TTM [D]** | Already expensed in net income. Under the owner-cash policy it is not added back. |
| IPO-effectiveness SBC | **Approximately $14,200, not in TTM [F]** | Expected cumulative charge tied to performance conditions/modifications upon offering effectiveness. It is a forward accounting/dilution issue, not a TTM adjustment. [S1 Pro Forma and Dilution, pp. 132–139] |
| Impairment, restructuring or sale gain/loss | **None separately disclosed** | No such material line appeared in the filed statements or notes for 2023–9M2026. This is an absence of disclosure, not proof that no immaterial item existed. |

The statements also contain **$2.551 billion of TTM interest income [D]**. Because excess cash and investments are separately valued, later owner-cash normalization must remove this investment income to avoid counting cash twice.

## Owner-cash bridge

Using reported, not normalized, net income:

\[
-120{,}897 + 266 - 945 - (-1{,}355) - 1{,}958 + 1{,}312
= \mathbf{-120{,}867}
\]

Thus mechanical reported TTM owner cash is **negative $120.867 billion [D]**.

This figure is not economically representative because it contains large noncash fair-value changes. A diagnostic that removes the two identified financing-related fair-value expenses and investment income is:

\[
-120{,}867 + 108{,}525 + 10{,}277 - 2{,}551
= \mathbf{-4{,}616}
\]

The **negative $4.616 billion [D]** result is only a provisional operating owner-cash diagnostic. It retains SBC and donation matching, as required, but remains before tax normalization and cannot become a valuation input until the final note liability, conversion shares and financing instruments are reconciled exactly once.

## Balance sheet and excess assets

At September 30, 2026:

| Item | Amount |
|---|---:|
| Cash and cash equivalents | 95,562 |
| Short-term investments | 36,283 |
| Cash plus short-term investments | **131,845** |
| Restricted cash—excluded from excess assets | 2,540 |
| Accounts receivable | 7,892 |
| Property and equipment, net | 3,061 |
| Operating-lease right-of-use assets | 2,839 |
| Goodwill | 595 |
| Total assets | 154,320 |
| Accounts payable, accrued expenses and other current liabilities | 9,426 |
| Deferred revenue | 1,971 |
| Convertible notes at fair value | 130,502 |
| Total liabilities | 146,683 |
| Redeemable convertible preferred stock | 157,510 |
| Stockholders’ deficit | (149,873) |

[F; S1 F-6–F-7]

**Minimum operating balance: $75.700 billion [J].** This equals the $70.700 billion of disclosed commitments due during the following 12 months plus a $5.000 billion covenant/liquidity buffer. It is deliberately conservative: future revenue can fund some commitments, but the obligations are unusually large and the credit facility requires at least $5 billion of liquidity beginning December 31, 2026.

- Actual excess cash/investments: 131,845 − 75,700 = **$56.145 billion [D]**.
- Preliminary pro-forma-adjusted cash/investments: 212,684 − 75,700 = **$136.984 billion [D]**.
- Restricted cash remains excluded.
- Every $1 change in the minimum operating-balance judgment changes excess assets by $1.

The pro forma amount assumes the preliminary offering and concurrent private placement close on disclosed terms; it is not cash actually held on the valuation date. [F/J; S1 Capitalization pp. 130–133]

## Debt, leases and commitments

### Convertible notes

Amazon’s notes have only **$6.203 billion of cash principal** but were carried at **$130.502 billion fair value** at September 30, 2026 because the conversion feature had become highly valuable. [F; S1 F-6 and pp. 172–173]

- 2023 Amazon NPA: $2.186 billion principal, $2.0928 conversion price, maturity March 2034.
- 2024 Amazon NPA: $4.017 billion principal, $5.0478 conversion price; tranches mature January, May and November 2035.
- The notes are noninterest-bearing and roll over quarterly to the extent conversion would breach Amazon’s approximately 12% ownership cap.
- Without the cap, up to approximately 1.840 billion Class N shares could be issued.
- The preliminary pro-forma-adjusted balance sheet still carries **$110.873 billion** of note liability.

The later valuation must either deduct the residual liability or include the corresponding conversion shares as appropriate—never both.

### Revolver

The $15.0 billion amended credit facility matures September 4, 2031. At September 30, 2026 there were no revolver borrowings, $205 million of letters of credit, and $14.795 billion available. The minimum liquidity covenant becomes $5.0 billion from December 31, 2026. [F; S1 Liquidity and Capital Resources]

### Leases

Finance-lease liabilities were **$1.674 billion**, comprising $349 million current and $1.325 billion noncurrent. Undiscounted payments were $121 million in the remainder of 2026, $438 million in 2027, $422 million in 2028, $406 million in 2029, $390 million in 2030 and $173 million thereafter. Operating-lease present value was $2.810 billion; operating leases are not treated as borrowing in the owner-cash bridge. [F; S1 lease note]

### Compute and infrastructure commitments

- Fixed/minimum guaranteed commitments at September 30, 2026: **$313.8 billion**.
- Aggregate commitments as of and subsequent to September 30, including short-term commitments and leases not yet commenced: **$900.9 billion**.
- Expected before December 31, 2030: **$451.6 billion**.
- Due within the next 12 months: **$70.7 billion**.
- Substantially all of the remainder is expected during 2031–2045.
- Additional agreements without fixed amounts are estimated to require another **$150–$175 billion**, but those estimates are not included in fixed contractual commitments.
- Approximately $186.2 billion of the aggregate commitment set has termination or other contingencies disclosed by the company.
- Data-center reimbursement arrangements could require up to $4.2 billion, and a power-contract guarantee exposes Anthropic to up to $500 million through no later than 2038.

[F; S1 pp. 146–148 and Note 13, F-60]

The aggregate $900.9 billion is **25.5 times TTM revenue [D]**. That ratio is not a forecast; it identifies utilization, funding and execution as decisive questions.

## Shares

There was no effective publicly traded ANT share count on the valuation date. The best-supported count is therefore the S-1’s conditional post-offering economic capitalization.

### Gross fully diluted economic count

| Component | Shares |
|---|---:|
| Pro-forma-adjusted Class A | 7,427.991791 |
| Outside-held Class N | 4,811.839840 |
| Base economic shares | **12,239.831631** |
| Outstanding options | 1,774.342693 |
| Unvested and post-period RSUs | 1,073.701297 |
| Post-period acquisition shares | 1.410845 |
| Vested/issued donation-matching shares | 581.433147 |
| **Gross fully diluted economic shares** | **15,670.719613** |

[D; S1 cover, Capitalization, Dilution and Note 10]

The 846.840960 million Class N shares issued to the wholly owned Anthropic Public Benefit Fund are excluded from outside-held economic shares while held in consolidation. They become economic dilution when transferred or donated outside the group.

Gross option shares are used instead of the treasury-stock method. Consequently, later valuation must add **$5.163 billion of option exercise proceeds [D]** once. The underwriters’ 123.750 million-share option is excluded because exercise was not established at the valuation date. Ungranted plan and employee-purchase reserves are also excluded.

This count is conditional. The final prospectus and closing schedules could change the offering shares, private placement, Amazon conversion and residual note liability.

## Management’s current guidance

Anthropic did not provide formal numerical revenue, earnings or cash-flow guidance. It disclosed an approximately $81 billion run-rate revenue measure at October 31, 2026 but expressly said run-rate revenue is not GAAP revenue or a forecast and can be distorted by short measurement periods, seasonality and policy-violating usage. [F; S1 pp. 72–74 and 203]

Qualitative guidance was that:

- revenue growth will decline over time;
- compute will remain the largest cost and investment;
- margins may fluctuate when large capacity blocks arrive;
- the infrastructure buildout will be a significant use of operating and investing cash for the foreseeable future.

[F; S1 pp. 143–148]

# Company investigation

## Business model

Anthropic operates as one reportable segment; the CEO and President jointly serve as chief operating decision makers and assess the business primarily using consolidated net loss and other company-wide metrics. [F; S1 Note 17, F-63–F-64]

It sells access to its proprietary Claude intelligence service through:

- Claude applications on web, desktop and mobile;
- APIs for developers and enterprises;
- direct enterprise contracts;
- CSP marketplaces;
- subscriptions for enterprise and “prosumer” users.

Claude’s four disclosed model classes—Mythos, including Fable, Opus, Sonnet and Haiku—target different capability, cost and speed points. Models and weights are hosted rather than delivered for customer-controlled deployment. [F; S1 pp. 191–201]

The primary revenue model is consumption: customers pay for metered tokens, with spend driven by model selection and volume. Subscriptions provide specified usage and capabilities. Higher tiers or incremental consumption monetize usage above subscription limits. [F; S1 pp. 144–146]

The principal owner-cash drivers are therefore:

1. paid token/task volume;
2. price per model and mix among model classes;
3. inference cost per task;
4. utilization and pricing of contracted compute;
5. customer retention and expansion;
6. research and personnel investment needed to remain competitive;
7. sales/channel fees;
8. working-capital timing and infrastructure prepayments;
9. dilution from SBC, donation matching and benefit-fund issuance;
10. funding and eventual conversion of partner notes.

## Customers and demand

At September 30, 2026 Anthropic reported more than 11,900 customers with at least $100,000 of TTM revenue, more than 1,900 above $1 million and approximately 250 above $10 million. Customers above $100,000 generated $26.1 billion, or 74% of TTM revenue; approximately 40 million smaller customers generated the remaining 26%. [F; S1 pp. 143, 203–204]

The approximately 900% NRR metric compares revenue in the latest three-month period with revenue from the same cohort three months one year earlier. A qualified customer needs only $1 of base-period revenue; fixed-price Claude Pro, Max and Ultra subscriptions are excluded. The measure is internally generated, unaudited and not independently verified. [F; S1 definition p. 3 and risk factors pp. 72–74]

This is powerful evidence of rapid cohort expansion, but not of lock-in: a tiny initial base can mechanically create a very high percentage, and expansion can reverse if model advantage or customer budgets change. [J]

Concentration improved but remains meaningful:

- Top five customers generated 25% of 9M2026 revenue; none individually exceeded 10%.
- Two customers each generated 12% of FY2025 revenue but fell below 10% in 9M2026.
- One customer represented 13% of receivables at September 30, 2026.
- Many large customers lack long-term commitments or have near-term expirations and may reduce or cease use.

[F; S1 risk factors and Note 2]

Anthropic also said 5%–7% of 9M2026 revenue came from customers violating its usage policies or commercial terms. Restrictions and terminations began in August and September 2026, so the reported TTM and October run rate contain revenue that may not recur. [F; S1 operating-metric risk factors]

## Suppliers, channels and bargaining power

CSP marketplaces accounted for 11%, 32%, 47% and 44% of revenue in FY2023, FY2024, FY2025 and 9M2026, respectively. CSP-related receivables were 42%, 60% and 52% of total receivables at FY2024, FY2025 and September 2026. Anthropic treats itself as principal and reports customer revenue gross because it controls the service and establishes pricing, while CSPs bill, collect and remit net of fees. [F; S1 Note 2]

Until 2026, substantially all compute came from three CSPs; a substantial majority still came from a limited number of CSPs and hardware suppliers in 9M2026. Amazon, Google and Microsoft can simultaneously be suppliers, distribution channels, financiers, customers and competitors; Broadcom, NVIDIA, AMD and other semiconductor providers influence chip access and cost. [F; S1 risk factors and Related-Party/Partner Agreements]

That structure gives suppliers material bargaining power:

- compute must be contracted 12–18 months ahead;
- emergency short-term compute costs significantly more than multiyear capacity;
- workloads and infrastructure may require provider-specific engineering;
- marketplaces control billing relationships and a large portion of receivables;
- several suppliers have their own models and applications.

A $5.0 billion block of short-term compute was the principal reason Q3 2026 operating income fell from $974 million in Q2 to a $567 million loss in Q3; adjusted operating margin declined from 19% to 15%. [F; S1 p. 143]

Anthropic Direct—leased chips hosted at dedicated third-party facilities—seeks to separate long-lead data-center reservations from later accelerator purchases. It may reduce supplier dependence, but it simultaneously increases direct execution, utilization and capital risk. [F/J; S1 pp. 146–148]

## Unit economics and return on capital

Serving cost of revenue was approximately **$5.789 billion TTM [D]**, producing **$29.493 billion gross profit [D]** and an 83.6% gross margin. Total compute and infrastructure expense was approximately **$21.753 billion TTM [D]**, so TTM revenue was 1.622 times total compute expense.

These are not complete customer unit economics:

- serving cost excludes much of the research and internal compute required to produce the models;
- customer acquisition and marketplace fees are not disclosed by customer;
- mix changes rapidly across models and products;
- usage-based revenue varies with customer workloads;
- capacity may be paid for before it produces revenue.

Anthropic disclosed that the top 5% of Claude Enterprise users who used Claude Code spent roughly 20 times as much as Enterprise users who did not, whose average monthly spend was below $75 in Q3 2026. It also said newer models reduced customer cost per task by approximately 25%–45% for Fable 5.1 and approximately 40% for Opus 5.5 through a mix of lower prices and improved efficiency. These are company measurements, not independent unit-cost data. [F; S1 pp. 203–205]

Revenue per employee exceeded $6.6 million TTM versus $1.4 million one year earlier, according to Anthropic. That is a productivity result, not a barrier. [F/J; S1 p. 190]

A defensible gross profit per token, customer acquisition cost, customer lifetime value, payback period or return on invested capital cannot be established from the filing. The missing items are model-level serving cost, customer/channel acquisition cost, capacity utilization, task mix and a stable capital base. Historical ROIC is not meaningful while fair-valued partner instruments, rapidly changing infrastructure commitments and early-stage losses dominate invested capital. [J]

## Industry structure and competitors

Anthropic identifies OpenAI and Google as its primary frontier-model competitors. It also competes with:

- other well-capitalized technology companies;
- specialist and state-backed AI laboratories;
- open-weight and open-source models;
- enterprise application vendors;
- customers’ internally developed models;
- the status quo, because deployment requires retraining, workflow redesign and policy changes.

[F; S1 pp. 244–245]

The frontier-model layer has oligopolistic characteristics because training runs require scarce chips, power, research talent, software systems and very large advance commitments. Those barriers deter a conventional new entrant. They do not protect Anthropic from OpenAI, Google or well-funded open-model projects, and interfaces make multi-provider use and substitution possible. [J]

### Rival economics

Alphabet’s 9M2026 Google Cloud revenue was $75.505 billion and operating income $26.533 billion; Q3 revenue was $30.709 billion and operating income $11.121 billion. Alphabet excludes certain general-AI research and development and technical-infrastructure costs from Cloud and reports them in Alphabet-level activities. Google Cloud margins therefore overstate the standalone economics of Gemini, but the filing demonstrates that Google has a profitable enterprise channel, first-party applications, proprietary TPUs and substantial centralized AI funding. [F/J; GOOG Note 15, pp. 41–44]

OpenAI reported company-selected ARR of $2 billion in 2023, $6 billion in 2024 and more than $20 billion in 2025, alongside compute capacity of 0.2, 0.6 and approximately 1.9 GW. It described consumer, workplace, API, commerce and advertising monetization. Those are unaudited company assertions and do not disclose comparable margins, costs or balance-sheet obligations. [O; OAI lines 34–49]

No primary source provides an auditable overall market-share table. Menlo Ventures estimated Anthropic at 55%, OpenAI 31% and Google 9% of 2026 U.S. enterprise production-API spend. Its methodology surveyed nearly 400 U.S. enterprise decision-makers responsible for more than $4 billion in AI spending and weighted reported workloads by spend. Menlo is an Anthropic investor, the figures are estimates rather than audited revenue, and the scope excludes much consumer and first-party usage. The estimates are useful evidence that Anthropic is commercially significant, not a valuation assumption or proof of durable share. [O; MV “Key Findings” and “Methodology”]

## Outside customer and employee evidence

Gartner Peer Insights showed 4.6/5 from 98 ratings; G2 showed 4.4/5 from 68 reviews. Reviewers commonly highlighted complex multi-step work, coding and long-document handling. These small, self-selected samples support product usefulness but cannot establish share, retention, pricing power or a moat. [O; Reviews]

Glassdoor showed 4.2/5 from 43 reviews, 86% willing to recommend Anthropic and 88% positive business outlook, with visible comments also mentioning stress and product-culture concerns. The sample is tiny relative to the company and anonymous, so it is only a lead on recruiting and execution. [O; Reviews]

Practitioner posts raised enterprise-pricing, billing, cancellation and support complaints. They are unauthenticated anecdotes and were not used as facts. They point to customer support, billing controls and price sensitivity as items to test against future churn and complaint disclosures. [O; practitioner anecdotes]

## Management and capital allocation

Dario Amodei, 43, is co-founder and CEO; he previously served as OpenAI’s VP of Research and worked at Google Brain. Daniela Amodei, 39, is co-founder, President and board Chair; she previously held safety, policy, people and engineering roles at OpenAI. Krishna Rao, 43, has been CFO since April 2024 after CFO roles at Fanatics Commerce and Cedar. Seven co-founders remain involved in the business. [F; S1 Management pp. 257–263]

The operating record is mixed in a way typical of a very young frontier lab:

- Revenue grew from $41 million in 2023 to $35.282 billion TTM.
- Operating margin improved to negative 11.6% TTM.
- Gross margin and revenue per compute dollar improved sharply.
- The company nevertheless accumulated a $156.193 billion deficit and entered commitments many times current revenue.

[F/D; S1 F-6–F-14]

Capital has primarily been used for compute, employees, infrastructure prepayments, limited acquisitions and liquidity:

- Preferred-stock cash proceeds: approximately $445 million in 2023, $1.188 billion in 2024, $16.548 billion in 2025 and $110.432 billion in 9M2026.
- Convertible-note proceeds: approximately $1.750 billion, $6.050 billion and $3.450 billion over the relevant financing periods.
- Preliminary offering and concurrent placement net proceeds: approximately $84.6 billion at the $74 midpoint, not closed as of the valuation date.
- 2026 acquisitions included Stainless and other smaller technical teams; goodwill reached $595 million.

[F; S1 cash flows, acquisitions and Use of Proceeds]

Anthropic repurchased 27.942 million shares in 2025 for approximately $156.7 million. An April 2026 third-party tender purchased 179.884 million employee and stockholder shares for approximately $4.661 billion; because it was third-party funded, it was not a company cash use. Dario and Daniela Amodei and the CFO’s household participated. [F; S1 Certain Relationships and Related-Party Transactions pp. 293–294]

The company has never paid dividends and expects to retain earnings. [F; S1 Dividend Policy]

The largest capital-allocation issue is no longer ordinary capex; it is the attempt to convert hundreds of billions of contracted compute and infrastructure into utilized, profitable capacity without excessive financing or equity dilution. [J]

## Governance and ownership

The governance structure separates economics from control.

- Class A carries one vote per share.
- Class N has the same economic rights but is generally nonvoting.
- The single Class F share, owned by the seven-founder Founder LLC, has 50.1% of general voting power and no economics.
- Class T, held by the Long-Term Benefit Trust, has no economics but generally elects and removes a majority of the authorized board.
- Class E, for nonfounder employees, has only limited governance rights and no economics.
- Anthropic will be a Nasdaq “controlled company.”

[F; S1 cover and pp. 251–256]

As a Delaware PBC, the board must balance stockholders’ pecuniary interests, the interests of those materially affected by company conduct, and Anthropic’s public-benefit purpose. The filing expressly says this may produce decisions that negatively affect short-, medium- or long-term financial performance or the Class A price. Public-benefit performance need not be measured against an objective third-party standard. [F; S1 pp. 251–252]

After the preliminary offering, Dario Amodei would hold approximately 241.881 million Class A shares and Daniela 238.031 million. Executive officers and directors as a group would hold approximately 489.604 million, representing 6.6% of Class A shown in the ownership table but only approximately 3.3% of general economic voting before the Class F control mechanism. [F; S1 Principal and Selling Stockholders pp. 299–300]

The Public Benefit Fund received 846.841 million Class N shares, equal to 5% of fully diluted shares at June 30, 2026 under the company’s stated assumption. The board may issue up to an additional 2% of a broad diluted-share base each time the share price meets a 50% milestone, subject to board discretion. Shares held inside the consolidated subsidiary are not current outside economic shares, but sales or donations would become dilution. [F; S1 pp. 243–244]

Related-party items include funding for the LTBT, founder-control legal costs, employment of Daniela Amodei’s spouse, donation-matching arrangements and proxy agreements over certain donated shares. These are disclosed but reinforce that governance and philanthropic allocation cannot be inferred solely from ordinary public-company ownership. [F; S1 related-party section]

## Auditor and reporting controls

Grant Thornton audited FY2023–FY2024. Anthropic dismissed it and appointed EY on October 30, 2025 for the FY2025 audit. The prior reports contained no adverse opinion, disclaimer or qualification, and Anthropic disclosed no disagreement or reportable event in connection with the change. [F; S1 p. 349]

The company was not required to obtain an auditor attestation over internal control in the S-1. No material weakness was disclosed, but the absence of an attestation and the rapid expansion of revenue, financing instruments, global operations and infrastructure commitments increase the importance of post-IPO control reporting. [F/J; S1 controls and auditor sections]

## Litigation

### Copyright and content acquisition

The Bartz authors’ case settled for $1.5 billion plus interest and was approved in July 2026. Anthropic paid $300 million during 2025; $450 million remained accrued at September 30, 2026. [F; S1 F-60–F-61]

Other unresolved matters include:

- Concord I over song lyrics, with cross-motions for summary judgment heard October 21, 2026;
- four Canadian copyright actions involving books and news content;
- Reddit claims narrowed in September 2026 to breach of contract, interference and unfair competition;
- several 2026 U.S. music-publisher cases involving training materials and model outputs;
- Bartz opt-out cases;
- notices and demands from other rights-holders.

Anthropic disputes wrongdoing. Other than recorded amounts, it says losses or ranges cannot be estimated or are immaterial; nonmonetary remedies could still be significant. [F; S1 F-61–F-62]

### Antitrust, consumer and government matters

A September 2026 putative Sherman Act class action alleges frontier laboratories agreed to slow model development and seeks treble damages. It is preliminary and unquantified. Consumer complaints allege misleading subscription-plan advertising. [F; S1 Legal Proceedings pp. 249–251]

In February 2026 the U.S. President directed government entities to cease using Anthropic products, and the Department of War designated Anthropic a supply-chain risk. Anthropic obtained partial relief in the Northern District of California, but a divided D.C. Circuit panel upheld the Section 4713 designation in September; an en banc petition remained pending. The direct government-revenue exposure is not disclosed, and effects on contractors or regulated customers cannot be quantified. [F; S1 pp. 249–251]

The FTC issued an October 2026 civil investigative demand concerning consumer protection, data, privacy and product safety. A CID is an investigation, not a finding of wrongdoing. [F; S1 pp. 249–251 and F-62]

## Regulation

Anthropic is exposed to:

- EU AI Act obligations for general-purpose and systemic-risk models, including documentation, copyright policies, training-content summaries, evaluation, incident reporting and cybersecurity;
- GDPR, UK GDPR, CCPA and other privacy regimes;
- the EU Digital Services Act, Data Act and Network and Information Security Directive;
- export controls, sanctions and entity-list restrictions;
- government procurement and security-clearance requirements;
- sector rules in healthcare, financial services and other regulated industries;
- competition, consumer-protection and intellectual-property laws.

[F; S1 pp. 246–249]

In June 2026 the Commerce Department imposed worldwide export restrictions on Fable 5 and Mythos 5. Anthropic modified safeguards and redeployed the models after the restrictions were lifted. This is direct evidence that regulatory action can interrupt products globally rather than merely impose compliance cost. [F; S1 p. 248]

## Competitive-advantage assessment and erosion channels

The strongest present barriers are nonpublic model assets, the proprietary post-training task portfolio, cross-chip orchestration and already-contracted infrastructure. None is independently demonstrated to protect pricing or returns for more than a decade.

Evidence against durability is substantial:

- **Rival entry or imitation:** OpenAI and Google already operate at the frontier; open-weight models can substitute for lower-value tasks.
- **Customer power:** usage is largely consumption based, many contracts are short or terminable, and customers can deploy several providers.
- **Supplier power:** a limited set of CSPs, chip vendors and power/data-center counterparties controls essential inputs.
- **Technology change:** new architectures, distillation or more efficient models can devalue existing training assets and capacity.
- **Regulation and price control:** export restrictions, procurement action and the EU AI Act can delay products or increase cost.
- **Legal challenge:** copyright judgments or licensing requirements can impair training-data access.
- **Execution failure:** underutilized infrastructure would turn the efficient-scale candidate into a liability.
- **Reputation:** safety incidents could attack the narrow trust benefit before it becomes a measurable brand moat.

The filing supports genuine current barriers, but not a structural moat that can yet carry terminal growth, margin or return assumptions without later evidence.

## Research-stage findings

Anthropic is a real, rapidly scaled enterprise-AI supplier rather than a prerevenue laboratory: TTM revenue is $35.282 billion, serving gross margin is 83.6%, and customer adoption is broad. Its financial statements are nevertheless dominated by partner-instrument fair values, stock/donation dilution and infrastructure commitments. Reported TTM owner cash is negative $120.867 billion; the provisional operating diagnostic after removing identified financing fair values and separately valued interest income is negative $4.616 billion.

The security itself remains conditional: ANT was only a proposed Nasdaq Class A listing on November 11, 2026. The most defensible conditional diluted count is 15,670.720 million economic shares, accompanied by $5.163 billion of option proceeds and a still-unresolved $110.873 billion pro-forma Amazon-note liability.

The decisive later-stage work is therefore not extrapolating the reported growth rate. It is establishing post-enforcement recurring revenue, normalized compute economics, utilization of the $900.9 billion commitment set, true customer switching costs, final liability/share conversion, sustainable dilution and the cash consequences of legal and government action.