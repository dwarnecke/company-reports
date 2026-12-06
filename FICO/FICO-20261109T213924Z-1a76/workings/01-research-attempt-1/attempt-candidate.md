# Fair Isaac Corporation (NYSE: FICO) — research stage

## Scope and evidence conventions

Valuation date: **November 9, 2026**, as returned by PowerShell `Get-Date` at `2026-11-09T15:53:02-06:00`.

Security: **Fair Isaac Corporation common stock, $0.01 par value, listed on the New York Stock Exchange under FICO**. The company has one publicly traded common class, with one vote per share. There were 21,380,929 shares outstanding on October 23, 2026. [F26, cover page](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

Figures are USD millions except per-share amounts and percentages.

- **S** — sourced fact.
- **D** — derived from sourced inputs.
- **J** — judgment.
- No market quote, analyst estimate, target price, consensus forecast, or reverse DCF was used.
- Calculations are reproduced in [01-research-baseline.ps1](/C:/Users/Dylan/projects/company-reports/FICO/FICO-20261109T213924Z-1a76/workings/01-research-baseline.ps1).

### Principal sources

All links were retrieved or access-confirmed November 9, 2026, at 15:53 CST.

- **F26:** Fair Isaac Corporation, *Form 10-K for the year ended September 30, 2026*, filed November 6, 2026; cover, Business pp. 3–12, executives p. 17, risks pp. 18–32, financial statements pp. 54–60, debt pp. 68–70, revenue pp. 71–74, restructuring p. 76, stock compensation pp. 80–84, segments pp. 84–86, contingencies p. 89, controls p. 90. [SEC filing](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)
- **F24:** Fair Isaac Corporation, *Form 10-K for the year ended September 30, 2024*, filed 2024; financial statements pp. 55–57, Siron sale p. 62, segment information pp. 80–82, and FY2023 MD&A one-offs p. 40. [SEC filing](https://www.sec.gov/Archives/edgar/data/814547/000162828024045719/fico-20240930.htm)
- **Q326:** Fair Isaac Corporation, *Form 10-Q for the quarter ended June 30, 2026*; cover and financial statements pp. 2–4. [SEC filing](https://www.sec.gov/Archives/edgar/data/814547/000081454726000030/fico-20260630.htm)
- **ER26:** Fair Isaac Corporation, *Fourth Quarter Fiscal 2026 Results*, November 4, 2026; segment results, software metrics, restructuring and outlook sections. [Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/814547/000081454726000037/exhibit991erq42026.htm)
- **Proxy26:** Fair Isaac Corporation, *2026 Proxy Statement*; compensation pp. 43–54, related parties p. 88, ownership pp. 91–92. [SEC filing](https://www.sec.gov/Archives/edgar/data/814547/000119312526024403/d27709ddef14a.htm)
- **FHFA:** Federal Housing Finance Agency, *Credit Scores*, updated October 2, 2026; “Current Status” and implementation sections. [FHFA](https://www.fhfa.gov/credit-scores)
- **Fannie:** Fannie Mae, *Credit Score Models* and Selling Guide B3-5.1-01, updated November 4, 2026; adoption statistics and eligible-model requirements. [Implementation page](https://singlefamily.fanniemae.com/originating-underwriting/credit-score-models) and [Selling Guide](https://guide-selling.fanniemae.com/sel/b3-5.1-01/general-requirements-credit-scores)
- **HUD:** US Department of Housing and Urban Development, *FHA Single Family Housing Information*, October 8, 2026; Mortgagee Letter 2026-11 implementation notice. [HUD](https://www.hud.gov/hud-partners/single-family-fha-info)
- **Rocket:** Rocket Companies, *Rocket Mortgage Becomes First Home Lender to Use VantageScore as Its Preferred Scoring Model on All Eligible Loans*, September 28, 2026; testing and Q4 implementation paragraphs. [Rocket Companies](https://www.rocketcompanies.com/press-release/rocket-mortgage-becomes-first-home-lender-to-use-vantagescore-as-its-preferred-scoring-model-on-all-eligible-loans/)
- **Preferred:** Fair Isaac Corporation, *FICO Holds Mortgage Score Pricing to $10 for Lenders Enrolled in FICO Preferred Program*, October 23, 2026; program price and participation requirements. [FICO](https://investors.fico.com/news-releases/news-release-details/fico-holds-mortgage-score-pricing-10-lenders-enrolled-preferred)
- **TU:** TransUnion, *2025 earnings investor presentation*, Exhibit 99.2, slides 22–23; mortgage-score costs and VantageScore economics. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/1552033/000155203326000006/exhibit99212312025.htm)
- **Pega:** Pegasystems, *2025 Form 10-K*, p. 38; revenue, gross margin, operating income and R&D. [SEC filing](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000017/pega-20251231.htm)
- **IBM:** IBM, *2025 Annual Report*, MD&A pp. 16–17; Software revenue and margins. [SEC filing](https://www.sec.gov/Archives/edgar/data/51143/000005114326000010/ibm-20251231_d2.htm)
- **Vantage:** VantageScore, *VantageScore Credit Score Usage Climbs 55% to 42 Billion Scores in 2024*; claimed institutional usage. This is competitor-supplied evidence, not audited market share. [VantageScore](https://www.vantagescore.com/resources/knowledge-center/press_releases/vantagescore-credit-score-usage-climbs-55-to-42-billion-scores-in-2024)
- **Outside views:** Gartner Peer Insights, *FICO Platform Reviews*; self-selected customer reviews. [Gartner](https://www.gartner.com/reviews/product/fico-platform) HousingWire, *FICO Preferred program: analyst reaction* and *FICO’s new program draws mixed reviews*; trade-press discussion. [HousingWire](https://www.housingwire.com/articles/fico-preferred-program-analyst-reaction/) Practitioner discussion included the loan-originator thread *Vantage Score*; anecdotal and unverified. [Reddit](https://www.reddit.com/r/loanoriginators/comments/1wcje8r/vantage_score/)

## Central findings

1. **The Scores segment remains the economic engine, but its US mortgage regulatory exclusivity has already ended.** Scores supplied 65.2% of FY2026 revenue and earned a 90.2% segment operating margin. At the same time, VantageScore 4.0 became eligible for GSE lending, appeared in 37% of Fannie Mae conventional Desktop Underwriter applications in September 2026, and Rocket designated it the default score for eligible loans. FICO Classic remains eligible and FICO 10T is expected to become eligible later, but the old “only FICO is permissible” framing is no longer correct. [F26, pp. 84–86](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm) [Fannie, “Adoption”](https://singlefamily.fanniemae.com/originating-underwriting/credit-score-models) [FHFA, “Current Status”](https://www.fhfa.gov/credit-scores)

2. **FY2026 growth was unusually price-led and highly incremental.** Scores revenue rose to $1,652.222 million, while the company said B2B score revenue increased 39% despite lower volumes. The FY2026 incremental Scores operating margin was 95.9%—a derived result that illustrates the low marginal cost of price increases, not a forecast of sustainable economics. [ER26, Scores results](https://www.sec.gov/Archives/edgar/data/814547/000081454726000037/exhibit991erq42026.htm)

3. **The Software transition is real but bifurcated.** Overall software ARR was $850.9 million and dollar-based net retention was 112%; platform DBNRR was 156%, while legacy-product DBNRR was only 82%. Platform growth is partly offset by deliberate or competitive runoff in the legacy base. [ER26, Software metrics](https://www.sec.gov/Archives/edgar/data/814547/000081454726000037/exhibit991erq42026.htm)

4. **Capital allocation is unusually aggressive.** FICO spent $6.792 billion on repurchases during FY2022–FY2026, including $3.046 billion in FY2026. FY2026 repurchases were funded substantially by $2.210 billion of net borrowing. Face debt reached $5.285 billion, while book equity was negative $3.873 billion because treasury stock was $10.539 billion. [F26, pp. 57–60](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

5. **Reported FY2026 working-capital cash generation is not a clean recurring baseline.** The $51.216 million working-capital cash contribution occurred while FICO accrued a $65 million proposed antitrust settlement and retained a $22.794 million restructuring liability. Those payments can reverse part of the apparent cash benefit. [F26, pp. 60, 76, 89](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

## Baseline financial inputs

### TTM date and interim recheck

The FY2026 10-K was filed November 6, three days before the valuation date. No FY2027 interim filing existed, so the latest twelve months are exactly the fiscal year ended September 30, 2026. It would be incorrect to splice the June 2026 10-Q into that later annual period.

The latest interim was nevertheless read and reconciled:

| Nine months ended June 30 | 2026 | 2025 | Classification |
|---|---:|---:|---|
| Revenue | $1,877.824 | $1,475.118 | S |
| Net income | 660.003 | 496.932 | S |
| D&A | 12.123 | 10.931 | S |
| Capex, including capitalized internal-use software | 27.846 | 26.582 | S |

Source: [Q326, financial statements pp. 2–4](https://www.sec.gov/Archives/edgar/data/814547/000081454726000030/fico-20260630.htm). These amounts are nested within FY2026 and are not added again.

### Owner cash flow bridge

| TTM owner-cash item | Amount | Status and interpretation |
|---|---:|---|
| Net income attributable to common | $834.967 | S |
| Plus D&A | 16.718 | S |
| Less capex | (37.690) | S; $2.140 property/equipment plus $35.550 capitalized internal-use software |
| Working-capital investment | **(51.216)** | D; negative investment means a cash release, so subtracting it adds cash |
| Other identified reinvestment | — | S; none identified outside capex |
| Owner cash before net borrowing | **865.211** | D |
| New debt | 4,095.000 | S |
| Debt repayments | (1,885.000) | S |
| Net borrowing | **2,210.000** | D |
| Mechanical owner cash flow | **$3,075.211** | D |

The bridge follows the specified policy exactly:

`834.967 + 16.718 − 37.690 − (−51.216) + 2,210.000 = 3,075.211`

SBC is already expensed in net income and is not added back. The resulting $3.075 billion is financing-driven and should not be mistaken for normalized operating cash generation. The corresponding pre-borrowing amount is $865.211 million. [F26, pp. 58–60](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

### Five-year operating history

| FY | Revenue | Op. margin | Net margin | D&A / revenue | Capex / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2022 | $1,377.270 | 39.38% | 27.12% | $20.465 / 1.49% | $6.029 / 0.44% | $35.911 / 2.61% | $115.355 / 8.38% |
| 2023 | 1,513.557 | 42.47% | 28.37% | 14.638 / 0.97% | 4.237 / 0.28% | 63.448 / 4.19% | 123.847 / 8.18% |
| 2024 | 1,717.526 | 42.71% | 29.86% | 13.827 / 0.81% | 25.551 / 1.49% | 20.485 / 1.19% | 149.439 / 8.70% |
| 2025 | 1,990.869 | 46.45% | 32.75% | 14.952 / 0.75% | 39.407 / 1.98% | 18.547 / 0.93% | 156.667 / 7.87% |
| 2026 | 2,534.873 | 49.93% | 32.94% | 16.718 / 0.66% | 37.690 / 1.49% | **(51.216) / (2.02%)** | 185.457 / 7.32% |

All dollar amounts are S; ratios and the sign-converted working-capital investment are D. Capex includes property/equipment and capitalized internal-use software. Working-capital cash-flow components were independently summed for each year and reconciled to the filed totals with zero difference. Sources: [F24, pp. 55–57](https://www.sec.gov/Archives/edgar/data/814547/000162828024045719/fico-20240930.htm) and [F26, pp. 58–60](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm).

### Segment history

| FY | Scores revenue | Scores operating income | Scores margin | Software revenue | Software operating income | Software margin |
|---|---:|---:|---:|---:|---:|---:|
| 2022 | $706.643 | $619.355 | 87.65% | $670.627 | $183.122 | 27.31% |
| 2023 | 773.828 | 681.071 | 88.01% | 739.729 | 241.191 | 32.61% |
| 2024 | 919.650 | 813.354 | 88.44% | 797.876 | 257.529 | 32.28% |
| 2025 | 1,168.575 | 1,026.243 | 87.82% | 822.294 | 247.694 | 30.12% |
| 2026 | 1,652.222 | 1,489.862 | 90.17% | 882.651 | 249.621 | 28.28% |

Amounts are S and margins D. The FY2025 and FY2026 incremental Scores margins were 85.5% and 95.9%, respectively. Software revenue grew in FY2026 but segment margin continued its decline from FY2023, reflecting platform investment and the business mix. [F24, pp. 80–82](https://www.sec.gov/Archives/edgar/data/814547/000162828024045719/fico-20240930.htm) [F26, pp. 84–86](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

### Guidance

FICO did **not** issue quantitative FY2027 guidance. Management cited bespoke mortgage pricing arrangements and macroeconomic uncertainty. That absence matters because FY2026 score revenue reflected large price changes at the same time mortgage volumes were under pressure. [ER26, “Outlook”](https://www.sec.gov/Archives/edgar/data/814547/000081454726000037/exhibit991erq42026.htm)

## Items requiring normalization

| Year | Item | Filed line and amount | Research-stage treatment |
|---|---|---|---|
| FY2022 | Marketable-security loss | Other income/expense: $9.269 loss | S; volatile, but securities support deferred-compensation obligations, so do not adjust without considering the related compensation cost |
| FY2023 | Siron business disposal | Operating gain: $1.941 | S; identifiable disposal gain |
| FY2023 | Data-center reimbursement and favorable office-lease termination | Operating expenses; amount not separately disclosed | S limitation; cannot responsibly normalize because the filing gives no amount |
| FY2023 | Marketable-security gain | Other income/expense: $2.908 gain | S; same paired-compensation limitation |
| FY2024 | Marketable-security gain | Other income/expense: $9.834 gain | S; same limitation |
| FY2025 | Workforce restructuring | Operating expenses: $10.922; 226 positions | S; identifiable restructuring charge, paid primarily in FY2026 |
| FY2025 | Marketable-security gain | Other income/expense: $5.024 gain | S; same limitation |
| FY2026 | Proposed antitrust settlement | SG&A: $65.000 expense; related deferred tax asset $15.600 | S; proposed settlement still required final approval |
| FY2026 | Workforce restructuring | Operating expenses: $27.293; approximately 15% of positions; $22.794 unpaid at year-end | S; identifiable charge and prospective cash outflow |
| FY2026 | Minority equity-interest sale | Non-operating gain/receivable: $47.927; related deferred tax liability $11.503 | S; noncash at September 30 and separately identifiable |
| FY2026 | Marketable-security gain | Other income/expense: $2.195 gain | S; same paired-compensation limitation |

No material impairment was identified in the five-year statements, and no goodwill impairment was recorded. Sources: F24 pp. 40, 55–62 and F26 pp. 58–60, 76, and 89.

## Balance sheet and financing

### Debt

| Instrument | Face amount | Maturity | Rate/terms at September 30, 2026 |
|---|---:|---|---|
| Revolver | $700.000 | 2030 | 5.873% effective rate |
| Term loan | 1,185.000 | $337.5 FY2027; $847.5 FY2028 | 5.761% effective rate |
| Senior notes | 900.000 | 2028 | 4.00% |
| Senior notes | 1,500.000 | 2033 | 6.00% |
| Senior notes | 1,000.000 | 2034 | 6.25% |
| **Total face debt** | **$5,285.000** |  |  |
| Carrying amount | 5,259.104 |  | Net of discounts and issuance costs |

FICO’s maximum permitted leverage ratio is 4.5× through December 30, 2026, 4.0× through December 30, 2027, and 3.5× thereafter. It reported compliance at September 30. FY2026 interest expense was $223.314 million. [F26, Note 7, pp. 68–70](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

### Excess assets

- **Cash:** $217.599 million, of which $165.9 million was held outside the United States. Management expected repatriation tax consequences to be immaterial; no amount was identified as restricted. **S**
- **Minimum operating cash:** $150 million. **J** This is anchored to fiscal year-end cash of $133.202 million, $136.778 million, $150.667 million, $134.136 million, and $217.599 million in FY2022–FY2026, while allowing some buffer for the larger FY2026 revenue base.
- **Excess cash:** $67.599 million. **D**
- **Net face debt after excess cash:** $5,217.401 million. **D**
- **Marketable securities:** $51.714 million, principally held for nonqualified deferred-compensation obligations. **S** They are excluded from excess assets because recognizing the securities without the associated employee obligation would double count value.
- **Equity-sale receivable:** $47.927 million gross, or $36.424 million after the associated $11.503 million deferred tax liability. **S/D** This is a separately identified non-operating asset rather than cash. Its ultimate collection and tax settlement must be checked before it is added to valuation.

[F26, balance sheet p. 57 and Notes 2, 7, and 11](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

### Diluted share count

The best-supported valuation-date count is **21.684871 million shares**, derived as follows:

| Component | Millions | Status |
|---|---:|---|
| Actual shares outstanding, October 23, 2026 | 21.380929 | S |
| Unvested RSUs | 0.212000 | S |
| PSUs at target | 0.042000 | S/J; ultimate payout 0%–200% |
| MSUs at target | 0.039000 | S/J; ultimate payout 0%–200% |
| Treasury-stock dilution from in-the-money options | 0.010942 | D; $6.483 million intrinsic value divided by $592.47 September 30 share price |
| **Target diluted shares** | **21.684871** | **D** |

An alternative using the FY2026 diluted weighted-average increment produces 21.505929 million. The target-award count is more complete for a valuation-date denominator, but PSU/MSU outcomes remain uncertain. [F26, cover and Note 13, pp. 80–84](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

## Company investigation

### Business model

#### Scores

Scores produced $1,652.222 million, or 65.2% of FY2026 revenue. B2B represented $1,422.193 million, approximately 86% of Scores revenue, with B2C contributing $230.029 million. **S/D**

FICO generally does not own or store the underlying consumer credit-bureau data. It licenses algorithms and trademarks to the three major credit-reporting agencies, which calculate and distribute scores to lenders. The bureau generally collects the customer fee and pays FICO a royalty for each score. Consequently, the key drivers are:

- Score volumes, particularly mortgage, credit-card and personal-loan originations.
- The royalty or contractual price per score.
- Regulatory eligibility and lender adoption.
- The continued willingness of the bureaus—simultaneously customers, distributors, data suppliers and owners of VantageScore—to carry FICO products.
- B2C subscription and transaction volume.

The segment’s 90.2% operating margin and FY2026 95.9% incremental margin demonstrate extremely low incremental production cost. They do not, by themselves, prove an entry barrier. [F26, Business pp. 3–7 and Note 15](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

FICO Preferred offers participating mortgage lenders a $10 wholesale bundle of Classic FICO and FICO 10T through participating resellers, with contractual commitments. Mortgage Direct attempts to shorten the distribution chain. Both are active commercial initiatives, but neither yet demonstrates control of mortgage-score distribution. [FICO Preferred, program terms](https://investors.fico.com/news-releases/news-release-details/fico-holds-mortgage-score-pricing-10-lenders-enrolled-preferred)

#### Software

Software generated $882.651 million, or 34.8% of revenue. Subscription and license revenue was $808.118 million and services revenue was $74.533 million. SaaS contributed $505.689 million and on-premises products $302.429 million within product revenue. Approximately 90% of software product revenue is recognized over time. **S**

Products cover decision management, fraud detection, loan origination, customer engagement, collections and optimization. Contract economics include:

- SaaS and maintenance recognized over time.
- Fixed subscriptions, usage charges, and sometimes contractual minimums.
- Point-in-time license revenue where applicable.
- Professional services billed on time-and-materials or fixed-price terms.
- ACV bookings based principally on contracts of at least 24 months.

At September 30, software ARR was $850.9 million, including $452.6 million from the platform. FICO reported more than 150 platform customers, implying platform ARR of **less than approximately $3.02 million per platform customer** because the exact customer count exceeds 150. This is only an aggregate ceiling; the filing does not disclose customer cohorts, acquisition cost, implementation cost, lifetime value, or ARR concentration. [ER26, Software results](https://www.sec.gov/Archives/edgar/data/814547/000081454726000037/exhibit991erq42026.htm)

### Industry and competitors

#### Scores

The principal named substitutes are VantageScore, models produced by CRIF or LexisNexis, and lender-built models. The most important competitor is VantageScore because it is owned by Equifax, Experian and TransUnion—the same bureaus on which FICO depends for data and distribution.

The transition is no longer hypothetical:

- FHFA permits either Classic FICO or VantageScore 4.0 for current GSE processes; FICO 10T remains a future eligible model. Classic is expected to be retired eventually, although no retirement date has been set. **S**
- Fannie Mae said 37% of its conventional Desktop Underwriter applications in September 2026 included VantageScore 4.0. This is an adoption statistic, not a full mortgage market share. **S**
- Rocket reported that, after testing approximately 1.4 million reports, it would default to VantageScore for eligible loans beginning in Q4 2026 while continuing FICO for excluded products. Rocket’s cost and inclusion claims are its own claims, but the implementation decision is observable. **S**
- FHA Mortgagee Letter 2026-11 adds VantageScore 4.0 and FICO 10T alongside Classic FICO for case numbers assigned beginning January 1, 2027. **S**

[FHFA](https://www.fhfa.gov/credit-scores) [Fannie](https://singlefamily.fanniemae.com/originating-underwriting/credit-score-models) [Rocket](https://www.rocketcompanies.com/press-release/rocket-mortgage-becomes-first-home-lender-to-use-vantagescore-as-its-preferred-scoring-model-on-all-eligible-loans/) [HUD](https://www.hud.gov/hud-partners/single-family-fha-info)

VantageScore claims 41.7 billion scores used in 2024 by more than 3,700 institutions, up 55%. Those company-supplied figures are not comparable to FICO’s royalty volumes and do not establish market share. [VantageScore, usage release](https://www.vantagescore.com/resources/knowledge-center/press_releases/vantagescore-credit-score-usage-climbs-55-to-42-billion-scores-in-2024)

TransUnion’s February 2026 investor material characterized VantageScore at $4 versus FICO’s then higher mortgage cost and expected the switch to increase bureau profit. TransUnion also warned of operational complexity. That is useful evidence of the bureaus’ economic incentive, but its expectation of little 2026 direct-channel movement became stale when Fannie and Rocket later reported adoption. [TU, slides 22–23](https://www.sec.gov/Archives/edgar/data/1552033/000155203326000006/exhibit99212312025.htm)

A reliable, apples-to-apples total score-market share for FICO, VantageScore and other models is not publicly disclosed.

#### Software

Principal alternatives include Pegasystems, SAS, IBM, specialist application vendors, and internally developed bank systems. Generative AI and cloud tooling lower the cost of building some decision workflows, although regulated model validation, auditability, integration and historical performance remain barriers to replacing production systems.

Comparable economics illustrate the competitive field but not market share:

- Pegasystems reported $1.746 billion of 2025 revenue, 75.9% gross margin and 15.1% operating margin. Subscription gross margin was approximately 88.8%, but consulting was gross-loss-making. [Pega, p. 38](https://www.sec.gov/Archives/edgar/data/1013857/000101385726000017/pega-20251231.htm)
- IBM Software reported $29.962 billion of 2025 revenue, 83.5% gross margin and a 33.1% segment pretax margin, but IBM Software is far broader than FICO’s decisioning market. [IBM, pp. 16–17](https://www.sec.gov/Archives/edgar/data/51143/000005114326000010/ibm-20251231_d2.htm)

No defensible product-level market share is available from the primary disclosures.

### Customers and suppliers

- The three major credit-reporting agencies generated approximately **60% of consolidated revenue** in FY2026, and each accounted for more than 10% of receivables. **S**
- These relationships create unusually high bilateral dependence: FICO supplies high-margin scoring IP, while the bureaus control much of the underlying data and distribution and jointly own the primary rival.
- Software was approximately 92% exposed to financial-services customers and 89% to the Americas. **S**
- Large financial institutions have meaningful bargaining power because sales, implementation, regulatory validation and renewals are lengthy. Conversely, those same implementation costs can make an installed system costly to replace.
- FICO had $292.569 million of purchase commitments through FY2030, principally involving cloud, data-center and related service arrangements. **S** No unique, exclusive cloud or infrastructure supplier was identified.
- FICO employed 3,747 people at year-end: 37% in the US, 37% in India and 7% in the UK. The company announced elimination of approximately 15% of positions during FY2026, although reported headcount fell by only 64 because the restructuring was offset partly by hiring and timing. **S/J**

[F26, Business pp. 3–9, revenue Note 9, restructuring Note 11](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

### Unit economics and capital requirements

- **Scores:** FY2026 segment margin was 90.2%; incremental margin was 95.9%. The filing does not disclose score units or average royalty by product, so price, volume and mix cannot be reconstructed separately. **S/D**
- **Software:** Segment margin was 28.3%, versus 32.6% in FY2023. Platform DBNRR of 156% indicates strong expansion among the platform population, but legacy DBNRR of 82% shows meaningful contraction. **S**
- **Capital intensity:** Consolidated capex was only 1.5% of revenue and D&A 0.7% in FY2026. Much of capex is capitalized internal-use software rather than physical plant. **S/D**
- **Return on capital:** A defensible segment ROIC cannot be calculated because FICO does not disclose segment assets, segment capex, customer acquisition costs or platform implementation investment. Negative consolidated book equity also makes book-equity returns misleading.
- **Working capital:** Deferred revenue tends to provide financing, but FY2026’s apparent benefit is contaminated by legal and restructuring accruals. **S/J**

### Management, incentives and capital allocation

William Lansing has served as CEO since January 2012. Steven Weber became CFO in May 2023, and Nikhil Behl became president of Software in March 2025. [F26, executive officers p. 17](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

Annual and performance-share incentives emphasize adjusted revenue and adjusted EBITDA, each at a 50% weighting; market-share units are tied to relative S&P 500 total shareholder return. Lansing’s FY2025 total reported compensation was $36.045 million and his annual long-term incentive target was $30 million. Approximately 95.4% of CEO compensation was variable or equity-based. **S**

Adjusted EBITDA excludes SBC and restructuring, while owner cash flow properly leaves SBC inside net income. **J:** this creates a potential incentive gap because management can receive credit on a performance measure that excludes an economically real compensation expense. [Proxy26, pp. 43–54](https://www.sec.gov/Archives/edgar/data/814547/000119312526024403/d27709ddef14a.htm)

Capital allocation record:

- Cash repurchases totaled **$6,791.901 million** during FY2022–FY2026. **D**
- FY2026 alone used $3,045.991 million for repurchases and raised a net $2,210.000 million of debt. **S/D**
- Outstanding shares fell from approximately 27.568 million at September 2021 to 21.381 million on October 23, 2026—a 22.4% reduction. **D**
- FY2026 treasury-stock cost increased by $3,017.396 million for 2.514 million shares acquired, or approximately **$1,200.24 per share**. **D**
- FICO has not paid a dividend since 2017 and made no material acquisition during the reviewed five-year period. **S**
- FY2026 EPS growth exceeded net-income growth partly because repurchases reduced the denominator. The tradeoff is substantially higher refinancing and covenant exposure.

The record demonstrates successful share-count reduction, but it does not establish whether repurchases created value because this stage does not compare purchase prices with intrinsic value.

### Governance and ownership

- One common share class; no controlling founder or dual-class voting arrangement.
- Independent chair: Braden Kelly, chair since 2016.
- Standing audit, compensation, and nominating/governance committees were composed of independent directors.
- As of November 28, 2025, Vanguard held 12.78%, BlackRock 8.60%, Lansing 1.77%, and all directors and named executives as a group 3.02%. These are the newest proxy figures available but predate the FY2026 repurchases. [Proxy26, pp. 91–92](https://www.sec.gov/Archives/edgar/data/814547/000119312526024403/d27709ddef14a.htm)
- No FY2025 related-party transaction requiring disclosure was reported; FY2026 related-party disclosure will not be complete until the next proxy.
- Deloitte has audited FICO since 2004. It issued an unqualified opinion on the FY2026 statements and internal control. Revenue recognition was the critical audit matter. FICO reported effective disclosure controls and no material weakness or restatement. [F26, pp. 54–55 and 90](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)
- Lansing adopted a Rule 10b5-1 plan on August 3, 2026, covering up to 85,148 shares through May 14, 2027. This is disclosed but does not itself establish an adverse inference.

### Litigation and regulation

FICO accrued $65 million for a proposed settlement of consolidated antitrust litigation. Final approval had not been received at September 30, 2026. This is both a normalization item and evidence that mortgage-score pricing and distribution are attracting legal scrutiny. [F26, contingency Note 17 p. 89](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm)

The principal regimes identified in the 10-K include:

- Fair Credit Reporting Act and CFPB service-provider oversight.
- Equal Credit Opportunity Act, Regulation B and fair-lending requirements.
- Gramm-Leach-Bliley privacy and security obligations.
- GDPR and US state privacy laws, including CCPA/CPRA.
- Rules governing automated decision-making and AI, including the EU AI Act and California and Colorado measures becoming applicable in stages during 2026–2027.
- Model validation, explainability, cybersecurity and third-party risk requirements imposed on financial institutions.

The most immediate structural regulatory change is the expansion from Classic FICO-only GSE eligibility to competing score models. That increases lender choice and weakens regulatory exclusivity, even though it does not eliminate FICO’s installed workflows, validation history or brand.

No material cybersecurity incident or material weakness was reported, but the company identifies model error, data misuse, cyberattack and regulatory noncompliance as potentially material risks.

### Outside views and how they were used

Outside material was treated only as a source of questions:

- Gartner reviewers generally described FICO implementations as initially demanding but stable after integration, with governance and reliability as strengths. This is consistent with switching costs, but the sample is self-selected and cannot establish retention or market share. [Gartner Peer Insights](https://www.gartner.com/reviews/product/fico-platform)
- Mortgage-industry trade coverage and loan-originator discussions raised uncertainty around reseller participation, implementation details and whether FICO Preferred adequately reduces lender costs. Those views were not used as factual evidence. Their underlying theme—actual Vantage adoption—was verified through Fannie Mae and Rocket primary sources.
- TransUnion’s early-2026 expectation of slow direct-channel movement was contradicted by later Fannie and Rocket evidence. The later primary evidence controls.

## Competitive-advantage assessment

FICO has genuine barriers, but not every favorable metric is a moat. The strongest barriers are the embedded cost of changing decision systems, regulatory eligibility, legally protected model IP, and accumulated trust in high-consequence decisions. None makes mortgage demand permanently captive now that VantageScore has an approved route.

Evidence against durability includes:

- **Rival entry and customer power:** VantageScore is owned by the bureaus and already has GSE adoption.
- **Regulation:** regulators have deliberately expanded eligible-model choice.
- **Substitution and technology:** lender-built models, cloud decision tools and AI can replace parts of the software stack.
- **Legal challenge and price control:** antitrust litigation and public scrutiny attack pricing power.
- **Execution:** legacy software DBNRR of 82% shows that installed systems can still contract or be displaced.
- **Patent expiry/design-around:** FICO does not publish a maturity schedule for its patent portfolio.

## Required closing tables

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | **S $2,534.873** | N/A—no post-FY2026 interim filed | N/A | **D $2,534.873** |
| Net income attributable to common | **S 834.967** | N/A | N/A | **D 834.967** |
| D&A | **S 16.718** | N/A | N/A | **D 16.718** |
| Capex | **S 37.690** | N/A | N/A | **D 37.690** |
| Working-capital investment | **D (51.216)** | N/A | N/A | **D (51.216)** |

Latest fiscal year and TTM both cover October 1, 2025–September 30, 2026. Source: [F26, pp. 58–60](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm).

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Current credit-score regulatory eligibility | Regulatory and reimbursement standing | Retained eligible demand from regulated mortgage and consumer-credit workflows | Classic FICO is presently accepted in GSE/FHA rules; unapproved models cannot be substituted in those workflows | Classic retirement, rule change, revocation, or displacement by VantageScore/FICO 10T selection | **Time-boxed**; Classic retirement is expected, but no date is published |
| Embedded score-model workflows and validation history | Switching costs and lock-in | Retained demand and some capacity to charge more because lenders must revalidate models, policies, systems and securitization processes | Installed lender/bureau integrations, governance procedures, backtests and historical performance records already exist | Rival performance history and integration mature enough that migration and revalidation cost no longer deters switching | **Structural**, but already eroding in mortgage |
| FICO name in high-consequence credit decisions | Brand, trust and reputation | Customer preference and willingness to continue paying for FICO despite approved alternatives | Decades of observed performance, widespread terminology and stakeholder familiarity make an unproven replacement risky | Sustained rival performance, lender adoption, regulatory displacement, or loss of trust following model failure | **Structural**, with measurable erosion through Vantage adoption |
| Issued patent portfolio | Protected IP | Temporary exclusion of copied scoring and decisioning methods | 206 US and 37 foreign issued patents were legally enforceable at year-end | Patent-by-patent expiry, invalidation, non-enforcement or design-around | **Time-boxed**; FICO does not disclose the expiry schedule |
| Model source code, algorithms and operating know-how kept secret | Protected IP | Differentiated models without disclosing implementation details | Trade-secret protections, access controls and retained source code prevent direct copying | Independent replication, leakage, cyber theft, loss of secrecy or superior alternative technology | **Structural** while secrecy is maintained |
| Embedded FICO Platform and production decision systems | Switching costs and lock-in | Retained subscription demand and expansion within installed customers | Integration with customer data, decision rules, audits, staff processes and regulated model governance makes migration costly | Successful replatforming, in-house replacement or rival tools that automate migration and validation | **Structural** for well-integrated platform customers; legacy DBNRR of 82% is evidence against universality |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| 90.2% Scores margin and 95.9% incremental margin | Result mistaken for cause | Baseline margins and operating leverage; not a barrier |
| Revenue growth, score share, ARR, DBNRR and installed customer count | Result mistaken for cause | Operating evidence used to test the barriers above |
| FICO 10T predictive performance | Product merit until protected adoption and customer preference are demonstrated | Outcome probability and competitive-product analysis |
| FICO Mortgage Direct and FICO Preferred | Contingent or unproven | Channel/pricing execution and outcome probability |
| Pending patent applications | Contingent or unproven | Outcome probability only until issued |
| Claims of superior AI, analytics talent, culture or R&D | Capability claim without evidence rivals cannot match | Execution assessment |
| Breadth of products, geographic reach and recurring revenue | Cushion or diversification | Reduces volatility and may fund adaptation, but does not block entry |
| Cloud providers, external data and commercial partners | Support rivals can obtain | Supplier and execution risk |
| FICO’s 1989 mortgage head start | Head start or rival weakness | Relevant only where converted into present validation history, workflow switching costs or trust |
| Large credit and decisioning market | Market opportunity | Addressable demand; also attracts entry |
| Low marginal cost of producing another score | Product economics that VantageScore and other algorithmic rivals can also possess | Margin analysis, not cost-advantage moat |
| Consumer credit-bureau data | No cornered resource: FICO generally does not own the underlying data | Supplier dependence and bureau bargaining power |
| Falcon or other data-consortium claims | Proprietary-data advantage not sufficiently established: exclusivity, access duration and rival data are not disclosed | Open question and outcome probability |
| Bureau distribution | Not distribution control: the bureaus control the channel and jointly own VantageScore | Customer/supplier concentration risk |
| Large repurchase program and access to debt | Capital allocation/funding, not structural funding advantage | Share count, leverage and refinancing risk |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How quickly will VantageScore displace Classic FICO in mortgage? | VS4 was present in 37% of Fannie conventional DU applications in September; Rocket is defaulting to it for eligible loans; Classic remains eligible. [Fannie](https://singlefamily.fanniemae.com/originating-underwriting/credit-score-models) [Rocket](https://www.rocketcompanies.com/press-release/rocket-mortgage-becomes-first-home-lender-to-use-vantagescore-as-its-preferred-scoring-model-on-all-eligible-loans/) | Quarterly GSE score-model mix, lender-level adoption, securitization data, and a firm Classic retirement schedule |
| Can FICO preserve per-score economics after regulatory choice expands? | FY2026 B2B revenue grew 39% despite lower volume; Preferred offers a $10 Classic-plus-10T bundle; Vantage advertises materially lower pricing. [ER26](https://www.sec.gov/Archives/edgar/data/814547/000081454726000037/exhibit991erq42026.htm) [Preferred](https://investors.fico.com/news-releases/news-release-details/fico-holds-mortgage-score-pricing-10-lenders-enrolled-preferred) | Product-level units, royalty rates, discounts, renewal terms, and volume response to price changes |
| Will the bureau relationship remain economically stable? | Three bureaus generate about 60% of revenue, distribute FICO and own VantageScore. F26, revenue Note 9 | Customer-level revenue, contract duration, minimums, pricing rights, direct-channel adoption and bureau renewal disclosures |
| Is platform expansion sufficient to outrun legacy decline? | Overall DBNRR 112%, platform 156%, legacy 82%; platform ARR $452.6 million. ER26, Software metrics | Cohort ARR bridges, customer count, gross retention, platform gross margin, migration rates and ACV-to-revenue conversion |
| What is normalized working-capital investment? | Five-year investment ranged from $63.448 million use to $51.216 million source; FY2026 includes large legal and restructuring accruals. F24/F26 cash flows and notes | FY2027 settlement/restructuring payments and a receivables/deferred-revenue bridge excluding one-offs |
| How much leverage will management tolerate after the FY2026 buyback? | Face debt $5.285 billion; net borrowing $2.210 billion; covenant ceiling declines to 3.5× after 2027. F26, Note 7 | FY2027 capital-allocation policy, repurchase authorization use, debt repayment schedule and covenant calculations |
| How long does the protected patent barrier last? | FICO reports 206 US and 37 foreign issued patents but no expiry schedule. F26, Intellectual Property | Patent list with claims, jurisdictions, expiry dates and revenue mapped to protected products |
| Will the $65 million settlement end the principal antitrust exposure? | Settlement was proposed and accrued but not finally approved at September 30. F26, Note 17 | Final court order, opt-outs, related actions, and any regulator rulemaking or pricing restrictions |
| Does FICO possess a proprietary data advantage rivals cannot reproduce? | FICO describes consortium and proprietary analytics, but generally does not own consumer bureau data and does not disclose exclusivity or comparable rival datasets. F26, Business | Dataset contribution terms, exclusivity, scale/history, measured model lift, and evidence that rivals cannot assemble equivalent data |
| What is the real Software unit return on invested capital? | FICO discloses ARR and segment profit but not segment assets, implementation costs, acquisition cost or capitalized development by product. F26/ER26 | Product-level gross margin, customer acquisition and implementation cost, churn cohorts, segment capex and capitalized development amortization |