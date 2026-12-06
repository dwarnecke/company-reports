# Anthropic, PBC — research stage

## Scope, valuation date, and evidence

**Valuation date:** November 15, 2026, obtained with PowerShell `Get-Date` at 01:59 CST.

**Security:** ANT identifies the proposed Nasdaq Global Select Market listing of **Anthropic, PBC Class A common stock**. The latest registration statement remains preliminary and subject to completion; consequently ANT was **not yet a publicly traded security on the valuation date**, and there was no market quote to use. Class A carries economic rights and one vote per share. Class N has the same economic rights but generally no voting rights and converts to Class A on qualifying unaffiliated transfers. Class F and Class T have governance rights but no economic rights. [SEC, Anthropic Form S-1/A No. 2, cover and pp. 19–25, filed November 10, 2026](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm) (“S-1/A”; retrieved November 15, 2026, 02:00 CST).

The latest filing contains audited statements only for fiscal 2023–2025 and unaudited statements through September 30, 2026. Anthropic has not filed 2021 or 2022 financial statements, so three years is the complete filed history rather than the requested five-year minimum.

Evidence notation:

- **Sourced fact:** directly reported by a primary source.
- **Derived:** arithmetic reproduced in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/ANT/ANT-20261115T074401Z-b434/workings/01-research-baseline.ps1).
- **Judgment:** an analytical classification or estimate, clearly labeled.
- **Outside view:** non-primary evidence used only to identify issues, never to choose an outcome, probability, or forecast assumption.

Unless stated otherwise, monetary figures are USD millions.

## Baseline findings

### Trailing twelve months

The TTM period ends September 30, 2026 and equals fiscal 2025 plus nine months 2026 less nine months 2025. Revenue, net loss, D&A, cash capex, and working-capital components come from the consolidated operations and cash-flow statements; cost of revenue comes from Note 8’s functional-expense table. [S-1/A, pp. F-7–F-14 and Note 8, pp. F-43–F-44](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

Key derived results are:

- Revenue: **$35,282 million**.
- Net loss attributable to Anthropic: **$(120,897) million**.
- Operating loss: **$(4,096) million**.
- D&A: **$266 million**.
- Cash purchases of property and equipment: **$945 million**.
- Working-capital investment: **$(1,333) million**, meaning a $1,333 million cash release rather than investment.
- Stock-based compensation: **$3,829 million**; it remains an expense and is not added back to owner cash flow.
- Cost of revenue: **$5,789 million**, producing an 83.6% derived gross margin.
- Total compute and infrastructure expense: **$21,753 million**, giving revenue/compute expense of **1.622x**.

The 83.6% gross margin is not a complete measure of model economics: substantial training and research compute is classified in R&D below gross profit. Total compute expense, not cost of revenue alone, is therefore a more informative operating driver. [S-1/A, MD&A pp. 141–142; Note 8](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

Working-capital cash effects include accounts receivable, prepaids and other operating assets, accounts payable and other operating liabilities, lease liabilities, and deferred revenue. The TTM release reflects unusually large prepayment reversals, supplier payables, and deferred revenue and should not be treated as a sustainable cash margin.

### Capex and financed infrastructure

The $945 million TTM capex figure is the cash-flow statement’s purchases of PP&E. It omits material noncash and accrued infrastructure investment:

- Finance-lease ROU assets obtained in 9M26: **$1,759 million sourced fact**.
- TTM increase in PP&E acquired but not yet paid: **$353 million derived**.
- Expanded TTM capital investment: $945 + $1,759 + $353 = **$3,057 million derived**.
- Finance-lease principal payments were $88 million, while the liability increased from zero to **$1,674 million**.

A later owner-cash-flow model must either use cash capex and lease repayments or include financed capex with the matching finance-lease borrowing. Mixing the two treatments would understate reinvestment or double-count debt. [S-1/A, Note 7, pp. F-35–F-36; supplemental cash-flow disclosures, p. F-44](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

Anthropic also paid **$1,958 million derived TTM** as prepayments for leased assets and equipment: $54 million in FY25 plus $1,955 million in 9M26 less $51 million in 9M25. This is identified other reinvestment rather than working capital.

### Filed history and ratios

| Fiscal period | Revenue | Gross margin | Operating margin | Net margin | Cash capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2023 | $41 | 36.59% | (1,343.90%) | (3,734.15%) | 4.88% | 7.32% | 2,860.98% | 70.73% |
| 2024 | $386 | (94.82%) | (772.02%) | (2,152.59%) | 3.89% | 5.44% | 786.79% | 49.74% |
| 2025 | $4,585 | 39.52% | (175.79%) | (915.27%) | 2.86% | 0.87% | (71.32%) | 25.26% |
| TTM Sep. 2026 | $35,282 | 83.59% | (11.61%) | (342.66%) | 2.68% | 0.75% | (3.78%) | 10.85% |

All ratios are derived from S-1/A financial statements and Note 8. Negative working-capital ratios mean a cash source. The extreme 2023–2024 percentages reflect a pre-revenue-scale business and should not be extrapolated.

The filing’s FY25 cash-flow statement reports **$1,158 million** of SBC, while the non-GAAP operating reconciliation reports **$1,165 million**. The $7 million difference is the excess of a company repurchase price over fair value classified as compensation in Note 10. The baseline uses the direct financial-statement SBC amount. [S-1/A, pp. F-12, F-54 and non-GAAP reconciliation pp. 164–165](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

### Current guidance

Anthropic did not give formal quantitative revenue, earnings, capex, or cash-flow guidance. It did disclose that:

- consumption revenue should remain the substantial majority for the foreseeable future;
- revenue growth will decline over time and seasonality should become more visible;
- compute and infrastructure investment will remain significant;
- operating margins may fluctuate or compress when new capacity enters service; and
- public-benefit spending and donation matching are expected to increase.

These are qualitative statements, not forecast inputs. The company separately reported approximately **$81 billion of “run-rate revenue” at October 31, 2026**, but that metric annualizes a short recent period and is neither GAAP revenue nor guidance. [S-1/A, MD&A pp. 140–150 and Business p. 203](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

### One-offs and normalization candidates

| Item | 2023 | 2024 | 2025 | 9M25 | 9M26 | TTM | Treatment |
|---|---:|---:|---:|---:|---:|---:|---|
| Fair-value expense on notes, derivatives and SAFEs | $1,045 | $5,434 | $34,308 | $20,107 | $94,324 | $108,525 derived | Noncash, non-operating normalization candidate; expected to change substantially as instruments convert or settle. |
| Partner-financing arrangement mark-to-market | — | — | — | — | $10,277 | $10,277 derived | Non-operating mark-to-market normalization candidate. |
| Bartz copyright settlement | — | — | $1,500 | $1,500 | — | $0 derived | Non-recurring history item; cancels from the TTM bridge. |
| Noncash charitable and donation-matching expense | — | — | $541 | — | $2,086 | $2,627 derived | Not treated as non-recurring: management expects the program’s cadence and magnitude to increase. |
| SBC | $29 | $192 | $1,158 | $584 | $3,255 | $3,829 derived | Recurring compensation expense; no owner-cash-flow addback. |

The enormous difference between TTM operating loss of $4.1 billion and net loss of $120.9 billion is primarily the fair-value and financing marks, not an equivalent operating cash loss. No material restructuring, impairment, or gain/loss on a business sale was disclosed. Acquisition costs were not material. [S-1/A, cash flows pp. F-12–F-13; Notes 9, 13 and 15](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

The IPO would also trigger approximately **$14.2 billion sourced fact** of cumulative SBC on outstanding RSUs, with another **$24.1 billion** of unrecognized compensation expected over roughly two years. These amounts are not in the TTM result but are important future common-owner expenses. [S-1/A, Capitalization pp. 26–27 and Critical Accounting Estimates pp. 187–188](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

## Balance sheet, debt, and commitments

### Cash and excess assets

At September 30, 2026 Anthropic reported:

- Cash and equivalents: **$95,562 million**.
- Short-term investments: **$36,283 million**.
- Restricted cash: **$2,540 million**, excluded from excess assets.
- Total assets: **$154,320 million**.
- PP&E: **$3,061 million**.
- Operating-lease ROU assets: **$2,839 million**.

The securities portfolio was primarily investment-grade. Equity-method investments were not material. [S-1/A, balance sheet p. F-7; Notes 2–3](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

**Minimum operating balance: $70,700 million judgment.** This equals disclosed aggregate contractual obligations payable in the twelve months after September 30, 2026. It is conservative relative to historical cash balances—$3.1 billion at FY24, $17.4 billion at FY25, and $95.6 billion at September 2026—but appropriate to the current scale and fixed commitments.

**Excess cash and investments: $61,145 million derived**, calculated as $95,562 + $36,283 − $70,700. Restricted cash and unclosed IPO/private-placement proceeds are excluded. This estimate must be revisited as commitments enter service and operating cash requirements become observable.

### Debt

- Amazon convertible notes: **$6,203 million principal sourced fact**, comprising $2,186 million maturing March 2034 and $4,017 million across January, May, and November 2035 maturities. They are non-interest-bearing rollover notes.
- Balance-sheet fair-value liability for convertible notes: **$130,502 million**. This is not the cash principal amount.
- Full conversion would issue **1,840,444,962 Class N shares** at the fixed conversion prices, subject to Amazon’s 12% ownership cap and quarterly rollover mechanics.
- Finance-lease liability: **$1,674 million**, with undiscounted payments of $121 million in 2026, $438 million in 2027, $422 million in 2028, $406 million in 2029, $390 million in 2030, and $173 million thereafter.
- Revolver: $15.0 billion capacity, no borrowings and $205 million of letters of credit, leaving approximately **$14.795 billion availability derived**. It matures September 4, 2031 and requires at least $5 billion quarterly liquidity beginning December 31, 2026.
- Undrawn note-purchase facilities: up to **$77 billion**, subject to conditions. This is financing capacity, not current debt.

[S-1/A, MD&A pp. 170–177; Note 7 pp. F-35–F-36; balance sheet p. F-7](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

For later per-share valuation, the Amazon notes must be treated only once: either as debt with a pre-conversion share count, or as conversion shares with the related liability removed. The conditional diluted share count below includes full rollover-note conversion.

### Compute and infrastructure commitments

Anthropic reports approximately **$900.9 billion** of aggregate contractual, short-term, subsequent, and uncommenced-lease obligations, substantially all for compute and infrastructure. A further **$150–175 billion estimate** relates to arrangements without fixed dollar commitments. Approximately $186.2 billion of the $900.9 billion is subject to termination rights or conditions before commencement. [S-1/A, MD&A pp. 178–181](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

The fixed September 30 table contained:

| Obligation | Total | 2026 | 2027 | 2028 | 2029 | 2030 | Thereafter |
|---|---:|---:|---:|---:|---:|---:|---:|
| Operating leases | $4,224 | $57 | $303 | $462 | $445 | $466 | $2,491 |
| Finance leases | 1,950 | 121 | 438 | 422 | 406 | 390 | 173 |
| Purchase commitments | 313,819 | 5,053 | 28,424 | 43,473 | 46,901 | 44,214 | 145,754 |
| Total | **$319,993** | **$5,231** | **$29,165** | **$44,357** | **$47,752** | **$45,070** | **$148,418** |

The table excludes $17.4 billion of short-term commitments, $451.2 billion of signed but uncommenced leases, $105.7 billion entered after September 30, and $6.6 billion of subsequent short-term commitments. Significant contracts include at least $47.2 billion with Microsoft through June 2033, at least $121.3 billion with Google through July 2033, and $110 billion with Amazon through April 2036, generally payable regardless of usage subject to specified breach and delivery exceptions. [S-1/A, MD&A pp. 178–181](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

The commitments secure capacity but also create material utilization, funding, counterparty, and technology-obsolescence risks.

## Diluted shares

The best-supported count for valuing the proposed ANT security is a **conditional post-offering diluted economic count of 18,012,993,379 shares derived**, comprising:

| Component | Shares |
|---|---:|
| Class A outstanding after identified adjustments | 7,430,143,944 |
| Class N outstanding after identified adjustments | 7,804,580,273 |
| Incremental option shares under treasury-stock method | 1,704,567,865 |
| Outstanding RSUs | 1,073,701,297 |
| **Diluted economic shares** | **18,012,993,379** |

Class T and Class F each have one share but no economic rights. The count includes full rollover-note conversion, acquisition and holdback shares, issued and vested donation-matching obligations, and the initial public-benefit issuance. It excludes ungranted future equity-plan, ESPP, and donation reserves. These future reserves, annual plan increases, and possible additional public-benefit issuances remain dilution risks. [S-1/A, pp. 23–25](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

Because the offering had not closed on the valuation date, this is expressly conditional. The cover-page post-offering basic count is lower because it excludes many dilutive and specifically identified subsequent items.

## Company investigation

### Business model

Anthropic develops and operates the Claude family of frontier AI models and earns revenue through one reportable segment:

- **Claude Platform:** APIs and cloud-marketplace access for developers and enterprises.
- **First-party applications:** Claude web/mobile, Claude Code, Cowork, and vertical applications.
- **Model classes:** Mythos, Fable, Opus, Sonnet, and Haiku, differentiated by capability, cost, and latency.

Consumption revenue is based primarily on input and output token volume and model selected. Subscription revenue uses access and usage tiers. Most subscription contracts are twelve months or shorter. Larger enterprise agreements increasingly contain annual or multiyear non-cancelable minimum-spend commitments and contracted price lists. Anthropic generally retains the direct customer contract even when distributed through AWS, Google Cloud, or Azure and pays the CSP a fee. [S-1/A, Business pp. 226–245; Revenue Recognition, Note 1; MD&A pp. 144–149](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

Revenue mix:

| Period | Consumption | % | Subscription | % |
|---|---:|---:|---:|---:|
| 2024 | $288 | 75% | $98 | 25% |
| 2025 | $3,796 | 83% | $789 | 17% |
| 9M26 | $26,306 | 79% | $6,936 | 21% |

Remaining performance obligations were **$13.8 billion** at September 30, 2026, with about 75% expected in the next twelve months. This provides partial visibility but is small relative to TTM revenue and the compute obligations.

Operating drivers of owner cash flow are token consumption and subscription volume, model and application mix, pricing per task/token, compute cost and capacity utilization, CSP distribution fees, research and sales spending, customer receivables and prepayments, deferred revenue, infrastructure capex and leases, and financing/dilution.

### Industry and competitors

The market contains:

- vertically integrated frontier labs, principally Google and OpenAI;
- other large technology companies with cloud, distribution, and capital;
- specialist AI laboratories;
- open-weight models and model-serving platforms;
- first-party enterprise applications; and
- substitution by conventional software, human labor, or delaying adoption.

Anthropic itself names Google and OpenAI as principal direct competitors. It also identifies open models, smaller labs, and incumbent software companies as threats. [S-1/A, Competition pp. 244–245](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

No primary source provides comparable, audited model-provider market shares or standalone competitor model economics. Outside evidence is therefore only triangulation:

- Menlo Ventures estimates Anthropic at 55% of enterprise LLM API spend, OpenAI at 31%, Google at 9%, and others below 5%. Its estimate comes from a survey of nearly 400 U.S. enterprise decision-makers responsible for over $4 billion of spending, weighted and modeled rather than audited. [Menlo Ventures, “2026: The State of Enterprise AI,” key findings and methodology](https://menlovc.com/perspective/2026-the-state-of-enterprise-ai/) (retrieved November 15, 2026).
- Ramp transaction data found Anthropic used by 42.4% of AI-spending businesses in its U.S. customer sample in June 2026. Among the small cohort using model-serving platforms, 93.2% also used Anthropic, evidence of multi-homing rather than exclusivity. [Ramp Economics Lab, “Our latest data on China vs. the American AI Labs,” July 8, 2026](https://ramp.com/data/ai-index-july-2026) (retrieved November 15, 2026).

The measures use different denominators and cannot be combined into a reliable market share.

Google’s broader Cloud segment generated **$75.505 billion revenue and $26.533 billion operating income in 9M26**, a **35.14% derived operating margin**. That segment includes infrastructure and applications well beyond Gemini, but demonstrates a rival’s scale, profitability, distribution, and ability to fund AI. [SEC, Alphabet Form 10-Q, Note 15 and Segment Results, quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) (retrieved November 15, 2026). OpenAI does not publish audited financial statements, so its standalone economics cannot be established.

Entry requires talent, data, compute, capital, and distribution, but those barriers do not eliminate competition from well-funded incumbents. Substitution pressure is reinforced by rapid model turnover: model versions released during the six months to September 2026 generated over 80% of Q3 revenue. This makes technological lead erosion unusually fast. [S-1/A, MD&A p. 149](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

### Customers and suppliers

Customer concentration improved materially:

- No customer exceeded 10% of revenue in 9M26.
- Customers A and B each represented 12% of FY25 revenue.
- The top five represented 21% of Q3 2026 revenue.
- One marketplace counterparty represented 52% of receivables at September 30, 2026.
- Cloud marketplaces generated 44% of 9M26 revenue and 47% of FY25 revenue.

[S-1/A, Note 1, pp. F-15–F-16; MD&A p. 149](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

Anthropic has more than 11,900 customers generating at least $100,000 TTM revenue, including over 1,900 above $1 million and approximately 250 above $10 million. The company reports approximately 900% net revenue retention, but this is a hypergrowth expansion result rather than evidence of durable contractual lock-in. Most consumption can be reduced quickly, most subscriptions are no longer than a year, and Ramp’s data shows sophisticated customers commonly use multiple providers.

Supplier bargaining power is substantial. A limited group of CSPs and chip suppliers provide the majority of compute; the same firms may be investors, lenders, customers, distributors, and competitors. Anthropic has committed hundreds of billions regardless of actual usage, and cloud-related payables were approximately $4.2 billion at September 30, 2026. Multi-chip capability reduces single-vendor technical dependence but does not eliminate economic dependence on a small number of infrastructure counterparties.

### Unit economics

The filing does not disclose model-level token volume, average token price, inference cost per token, customer acquisition cost, churn, gross profit by customer cohort, or returns by product. Consequently, full unit economics cannot be established.

Available indicators are:

- TTM revenue/total compute expense: **1.622x derived**.
- More-than-$100,000 cohort: $26.1 billion revenue across more than 11,900 customers, a **$2.193 million derived skewed average**.
- Remaining cohort: approximately $9.182 billion across roughly 40 million customers, a **$229.55 derived average**.
- Q3 customer cost per task fell about 40% for Opus 5.5 versus Opus 5, while management says margins were preserved.
- Q3 revenue grew 1,127% year over year versus 382% growth in compute expense.
- TTM revenue per employee exceeded $6.6 million with approximately 5,300 employees.

[S-1/A, MD&A pp. 141–149 and Business pp. 203–205](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

These show operating leverage from a very small base, not yet a stable return on capital. The $900.9 billion commitment stack, substantial R&D compute below gross profit, and lack of product-level capital allocation prevent a reliable current ROIC calculation.

### Management and capital allocation

Dario Amodei, 43, is CEO and co-founder; Daniela Amodei, 39, is President, Chair, and co-founder; Krishna Rao, 43, has been CFO since April 2024. Dario previously led research at OpenAI and worked at Google Brain; Daniela previously held senior roles at OpenAI and Stripe. Other directors include Reed Hastings, Christopher Liddell, Vas Narasimhan, and Yasmin Razavi. [S-1/A, Management pp. 262–278](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

2025 reported compensation was $18.0 million for Dario and $16.4 million for Daniela, principally stock awards, options, and security-related benefits. Dario and Daniela would each own roughly 3.2%–3.3% of post-offering Class A; all directors and executive officers together would own 6.6% of Class A but only 3.3% of voting power before considering Founder LLC’s Class F control. [S-1/A, Executive Compensation pp. 279–290; Principal Stockholders pp. 298–302](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

Capital allocation has been dominated by:

- compute, infrastructure prepayments, leases, and long-duration commitments;
- research, sales, and product hiring;
- acquisitions, including Bun for $171 million, Stainless for $306 million, and other 9M26 acquisitions for $283 million;
- a $149 million company-funded share repurchase in 2025;
- employee liquidity through a $4.661 billion third-party tender in 2026, which did not use company cash; and
- public-benefit and employee donation-matching share issuances.

The filing does not disclose acquired-business revenue, profit, or capital returns, so acquisition performance cannot be judged. No dividends have been paid or announced. [S-1/A, Notes 10 and 15; Related Person Transactions pp. 291–297](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

### Governance and ownership

Governance differs sharply from ordinary public-company control:

- Founder LLC, initially owned by seven co-founders, will hold the sole Class F share and **50.1% of general voting power**.
- Class F is redeemable when fewer than three continuing founders remain for 90 consecutive days and the transition process completes, or earlier under specified founder actions.
- The Long-Term Benefit Trust holds the sole Class T share and elects a majority of the board—four of seven authorized directors—with one such seat expected to be vacant immediately after the offering.
- Class A public holders therefore cannot elect board control or determine most general stockholder matters.
- Amazon and Google each hold more than 5% of economic capital after identified conversions, but primarily through nonvoting Class N.
- Dario and Daniela are siblings.

[S-1/A, Management and LTBT pp. 252–261; Founder Voting Structure pp. 255–261; Capital Stock pp. 302–311](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

The initial public-benefit issuance is 846.8 million Class N shares, 5% of June 2026 fully diluted shares. The board may issue up to an additional 2% when specified sustained 50% share-price milestones are reached. Donation-matching reserves can rise by up to 1% of economic shares annually from 2027 through 2036. These are explicit common-owner dilution channels.

Related-party transactions include Spark Capital investments associated with director Yasmin Razavi, including $440 million in the Series H round and smaller investments in prior rounds, and $10 million from a director-owned entity. They were disclosed as participating in the relevant financings. Anthropic also funded the LTBT by $8.4 million in 9M26. [S-1/A, Related Person Transactions pp. 291–297 and LTBT p. 255](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

Ernst & Young replaced Grant Thornton in October 2025. Grant Thornton’s 2023–2024 reports were unqualified; the filing reports no disagreements or reportable events. EY’s FY25 opinion was also unqualified. No disclosed auditor dispute or identified material weakness was found, although a newly public issuer has limited public-company control history. [S-1/A, Change in Independent Accountant pp. 348–349 and audit reports pp. F-2–F-6](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

Anonymous employee reviews are directionally positive—4.2/5 from 43 reviews, with 4.9 for compensation and 3.9 for work/life balance—but the sample is small, self-selected, and unverifiable. It is not evidence of a durable talent advantage. [Glassdoor, “Anthropic Reviews,” lines corresponding to ratings and sample size](https://www.glassdoor.com/Reviews/Anthropic-Reviews-E8109027.htm) (retrieved November 15, 2026).

### Litigation and regulation

Material matters include:

- **Bartz:** $1.5 billion copyright settlement approved in July 2026; $450 million remained accrued at September 30.
- **Copyright and data cases:** Concord, BMG, Round Hill, Sony, other music publishers, Canadian authors/news organizations, Reddit, and Bartz opt-outs. Except for Bartz, no reliable loss range is disclosed.
- **Consumer actions:** subscription and advertising claims.
- **Antitrust:** a September 2026 putative class action alleges frontier labs restrained model progress and seeks treble damages and injunctive relief.
- **Indemnification:** some customer IP indemnities are uncapped and perpetual.
- **Government procurement:** the U.S. government’s 2026 supply-chain-risk actions produced conflicting court results. Anthropic largely prevailed in the Northern District of California, while a divided D.C. Circuit upheld a separate designation; rehearing was pending.
- **Export controls:** Commerce temporarily imposed worldwide restrictions on Fable 5 and Mythos 5. Anthropic disabled them until safeguards were updated and restrictions lifted, demonstrating direct regulatory exposure rather than a hypothetical risk.

[S-1/A, Risk Factors pp. 73–106 and Note 13 pp. F-61–F-63](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

The EU AI Act’s general-purpose-model rules require technical documentation, downstream information, a copyright policy, and a training-content summary, with additional risk, incident-reporting, and cybersecurity duties for systemic-risk models. Full Commission enforcement began August 2, 2026. [European Commission, “General-purpose AI obligations under the AI Act”](https://digital-strategy.ec.europa.eu/en/factpages/general-purpose-ai-obligations-under-ai-act) and [“Enforcement framework of the AI Act”](https://digital-strategy.ec.europa.eu/en/policies/enforcement-ai-act) (retrieved November 15, 2026).

The NIST AI Risk Management Framework remains voluntary and therefore supplies no exclusive regulatory license or standing. [NIST, “AI Risk Management Framework FAQs,” question 5](https://www.nist.gov/itl/ai-risk-management-framework/ai-risk-management-framework-faqs) (retrieved November 15, 2026).

Anthropic has testing agreements with California’s AI security institute and the U.K. AI Security Institute and supported California SB 53, but these arrangements are not exclusive approvals and do not prevent competitors from complying.

### Reliability and practitioner evidence

Practitioner discussions repeatedly surfaced service availability as a concern. A November 13 Reddit incident thread is self-selected and not independently reliable, but Anthropic’s own status page confirms incidents affecting Claude.ai, the API, Claude Code, connectors, and managed products on November 8, 10, 13, and 14. [Reddit, r/ClaudeAI incident discussion](https://www.reddit.com/r/ClaudeAI/comments/1xv7hxz/discussion_hub_for_new_claude_incident_elevated/) and [Anthropic, Claude Status, November 2026 incident history](https://anthropic.statuspage.io/) (retrieved November 15, 2026). These incidents are evidence against treating trust or production reliability as an already-proven moat.

## Required concluding tables

### Baseline

Amounts are USD millions. Parenthetical amounts are losses or cash releases.

| Line | Latest fiscal year: FY25 | Current YTD: 9M26 | Prior-year YTD: 9M25 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $4,585 sourced | $33,242 sourced | $2,545 sourced | **$35,282 derived** |
| Net income attributable to Anthropic | $(41,965) sourced | $(104,039) sourced | $(25,107) sourced | **$(120,897) derived** |
| D&A | $40 sourced | $250 sourced | $24 sourced | **$266 derived** |
| Cash capex: PP&E purchases | $131 sourced | $925 sourced | $111 sourced | **$945 derived** |
| Working-capital investment | $(3,270) derived | $(427) derived | $(2,364) derived | **$(1,333) derived** |
| Supplemental: finance-lease ROU additions | — | $1,759 sourced | — | **$1,759 derived** |
| Supplemental: prepayments for leased assets/equipment | $54 sourced | $1,955 sourced | $51 sourced | **$1,958 derived** |

### Segments

Anthropic has one operating and reportable segment. The CODM formally uses consolidated net loss as the segment profit measure; operating income is supplied below to match the required table. There are no unallocated costs outside the segment.

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year | Operating income, prior fiscal year |
|---|---:|---:|---:|---:|
| Anthropic consolidated — one reportable segment | $4,585 | $386 | $(8,060) | $(2,980) |
| Unallocated costs | — | — | None | None |

The filed CODM segment measure was net loss of $(41,965) million in FY25 and $(8,309) million in FY24. [S-1/A, Note 14, p. F-63](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

### Moats

No moat is sufficiently evidenced as structural beyond year 10. Two present barriers qualify only as outcome-dependent because the filing does not establish the duration or quantified economic benefit.

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Issued patents and protected model technology | Whole company | Protected IP | Prospective higher pricing, retained demand, or lower unit cost from differentiated model and infrastructure technology | 40 issued U.S. patents, 26 issued foreign patents, trade-secret controls, confidentiality and IP-assignment agreements, and restricted access to critical systems | Patent expiry, invalidation, successful challenge, design-around, independent invention, model-weight or trade-secret leakage; filing does not disclose patent-by-patent expiry or revenue coverage | Outcome-dependent |
| Proprietary realistic-task portfolio used in post-training and evaluation | Whole company | Proprietary data and evidence base | Prospective higher model usefulness and reliability, supporting price and retained enterprise demand | Installed proprietary portfolio of complete professional tasks that management says is difficult for outsiders to observe and replicate; building comparable breadth requires data, design work, and time | Leakage, competitor construction of an equivalent portfolio, synthetic-data substitution, or task distributions becoming obsolete as models and workflows change | Outcome-dependent |

Evidence: S-1/A, Intellectual Property pp. 245–246 and Research pp. 238–239. Evidence against durability includes more than 80% of Q3 revenue coming from models released in the prior six months, larger competitor patent portfolios, model substitution, outages, and continuing legal challenges.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Current model capability, speed, and lower cost per task | Product merit; improvements can be matched and models turn over rapidly | Operating assumptions and future competitive-position evidence |
| 900% NRR and workflow embedding | Result mistaken for cause; hypergrowth expansion does not prove switching costs, while short contracts and multi-homing point the other way | Customer-retention evidence and outcome probability |
| Revenue growth, customer count, run-rate revenue, and estimated market share | Result mistaken for cause | Scale evidence; not a terminal return |
| Claimed premium enterprise trust and safety reputation | Brand claim without a measured price premium or controlled preference study; outages and government actions are contrary evidence | Outcome probability and operational risk |
| Multi-chip orchestration and inference process | Capability claim: Anthropic shows improvement versus its prior products but does not demonstrate a unit-cost gap competitors have not matched | Cost assumptions; potential future moat if comparative evidence emerges |
| Long-duration compute contracts and $900.9 billion commitments | No demonstrated exclusivity or enduring lower price; rivals can contract for compute, while commitments can become stranded costs | Funding, utilization, supplier, and execution risk |
| Availability on AWS, Google Cloud, and Azure | Support rivals can obtain; the same marketplaces distribute competing models | Distribution and partner concentration risk |
| Large cash balance, undrawn revolver, partner funding, and proposed IPO | Cushion or support rivals can obtain | Funding and survival risk |
| Research talent, culture, management quality, and 5,300-person workforce | Capability claim without evidence of an output advantage rivals cannot reproduce; employee-review sample is small | Execution and outcome probability |
| “Closing the loop” and self-improving development | Capability claim, not a network effect: one user does not demonstrably increase product value for other users | Research productivity assumption |
| Broad customer base and recurring consumption | Cushion/diversification; does not block customer switching | Revenue volatility and customer-concentration risk |
| Large market opportunity and unmet demand | Market opportunity attracts entry | Industry-growth evidence only |
| Pending patent applications | Contingent or unproven | Outcome probability after grant and claim review |
| Public-benefit structure, CAISSI/U.K. testing, and support for SB 53 | Governance and compliance choices, not exclusive regulatory approval | Governance, regulation, talent, and reputation |
| First-mover position and competitors’ temporary model stumbles | Head start or rival weakness | Near-term competitive evidence only |
| Compute scale and sunk infrastructure spending | Efficient scale not demonstrated: well-capitalized rivals are making comparable investments, and the market may support several providers | Capital requirements and downside risk |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What are normalized model and customer-cohort economics after all training compute, CSP fees, support, and capacity underutilization? | Aggregate TTM revenue/compute is 1.622x, but Note 8 reports no model-level costs, token volumes, CAC, or cohort gross profit. | Audited model/application gross profit, token volume and cost, CSP fees, cohort churn, CAC/payback, and capacity-utilization disclosures. |
| Can demand economically absorb the compute commitment stack? | $900.9 billion aggregate obligations, another estimated $150–175 billion without fixed amounts, and $70.7 billion due in twelve months; termination protections cover only part. [S-1/A, MD&A pp. 178–181] | Provider-by-provider capacity delivery, utilization, price/unit, cancellation rights, financing plan, and revenue attached to minimum-spend commitments. |
| Does customer expansion become durable retention when growth normalizes? | Approximately 900% NRR and 11,900 customers above $100,000, but most subscriptions are no longer than one year and Ramp shows multi-provider use. | Gross retention, logo churn, cohort NRR after two or more years, contract duration, renewal rates, and migration costs. |
| Is Anthropic’s process or data advantage better than rivals’ after accounting for price? | Proprietary task portfolio and multi-chip orchestration exist, but no controlled rival comparison or unit-cost data is disclosed; over 80% of Q3 revenue came from very recent models. | Independent task-level quality/price testing, comparative inference cost, patent claim mapping, and persistent share or price premium through several model generations. |
| How should the Amazon notes and conditional offering shares be treated at closing? | $6.203 billion principal converts subject to a 12% cap; the 18.013 billion diluted count assumes full rollover conversion, while the offering remained preliminary. | Final prospectus, closing Form 8-A/8-K, actual note conversion schedule, final equity issuances, and post-closing capitalization table. |
| What is the eventual dilution from equity compensation and public-benefit programs? | $14.2 billion IPO-trigger SBC, $24.1 billion unrecognized SBC, large ungranted reserves, annual plan increases, donation matching through 2036, and discretionary public-benefit milestone issuances. | Quarterly award grants, forfeitures, settlement taxes, benefit-fund sales, board milestone decisions, and fully diluted weighted-average shares. |
| What is the financial exposure from copyright, government, antitrust, and consumer litigation? | Bartz is settled, but the remaining claims have no estimable loss range; government procurement rulings conflict and export restrictions have already interrupted products. | Final judgments or settlements, quantified accruals/ranges, government-contract revenue exposure, and stable export/control treatment. |
| Will governance allocate capital for common owners as well as the public-benefit purpose? | Founder LLC controls 50.1% of general votes; LTBT elects a board majority; Class A cannot obtain control; benefit and matching shares create dilution. | Post-listing board conduct, related-party approvals, capital-return policy, benefit-fund transactions, and results of major compute and acquisition investments. |