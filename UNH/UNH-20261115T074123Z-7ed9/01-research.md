# UnitedHealth Group Incorporated (NYSE: UNH) — Research Stage

## Research conclusion

UnitedHealth Group is four economically distinct businesses joined by a large internal distribution system: regulated health insurance, risk-bearing care delivery, health-system technology/services, and pharmacy benefits. Its strongest defensible positions are UnitedHealthcare’s national scale, Optum Insight’s installed-workflow switching costs, Optum Rx’s purchasing and processing scale, and the captive distribution created by common ownership of UnitedHealthcare and Optum.

The principal counter-evidence is equally important:

- UnitedHealthcare’s medical-care ratio rose from 83.2% in 2023 to 89.1% in 2025, showing that scale did not prevent a major pricing/cost mismatch.
- Optum Health lost $278 million in 2025 and required a $623 million loss-contract reserve for structurally unprofitable 2026 arrangements.
- More than 62% of each Optum segment’s 2025 revenue came from affiliated customers, creating both captive demand and dependence on UnitedHealthcare.
- The Change Healthcare breach, Medicare risk-adjustment proceedings, PBM reform, customer complaints and provider-access complaints attack trust, vertical integration and reimbursement economics.
- Management spent $54.3 billion on acquisitions in 2021–2025, but 2025 ended with $110.5 billion of goodwill, major divestitures and restructuring. The acquired-asset return cannot be established from disclosed segment data.

No outcomes or probabilities are assigned in this stage.

## Evidence conventions and scope

- **F** — sourced fact.
- **D** — amount derived from cited filing inputs.
- **J** — analytical judgment.
- Monetary amounts are USD millions unless stated otherwise.
- All linked sources were retrieved on **November 15, 2026, between 01:41 and 02:00 CST**.
- Calculations were performed with PowerShell decimal arithmetic in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/UNH/UNH-20261115T074123Z-7ed9/workings/01-research-baseline.ps1).

The reviewed financial statements comprise the latest interim filing and the five latest annual filings:

- [UNH Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/731766/000073176626000266/0000731766-26-000266-index.htm), filed November 3, 2026; cover, condensed statements, Notes 5–9, MD&A, controls and legal proceedings.
- [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm), Consolidated Financial Statements pp. 41–45; Notes 2, 7–15; Business, MD&A, Risk Factors and Controls.
- [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/731766/000073176625000063/unh-20241231.htm), Consolidated Financial Statements and Notes 6, 7, 12–14.
- [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/731766/000073176624000081/unh-20231231.htm), Consolidated Financial Statements and segment information.
- [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/731766/000073176623000008/unh-20221231.htm), Consolidated Financial Statements, cash flow statement and business-combination note.
- [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/731766/000073176622000008/unh-20211231.htm), Consolidated Financial Statements and Notes.

## Valuation date and security

**Valuation date:** November 15, 2026. The shell returned `2026-11-15 01:52:26 -06:00` in America/Chicago.

**Security:** UnitedHealth Group Incorporated common stock, $0.01 par value, trading under **UNH on the New York Stock Exchange**. This is the common class identified on the latest 10-Q cover; no second publicly traded common class exists. There were **896,022,611 shares outstanding on October 30, 2026**. [Latest 10-Q, cover page](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf) (F).

The valuation-date diluted-share proxy is **901.023 million**: 896.023 million cover-page shares plus the latest quarter’s approximately 5 million dilutive common-share equivalents (D). This is better supported than using the nine-month weighted average of 906 million because it begins with the latest point-in-time share count. It remains sensitive to the share price through the treasury-stock method.

## Baseline financial inputs

### Trailing twelve months

The TTM period is fiscal 2025 plus the nine months ended September 30, 2026, less the comparable 2025 period. Inputs come from the 2025 cash-flow and operating statements and the latest 10-Q’s condensed statements, particularly pp. 2 and 6. [2025 10-K, cash flows](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm) and [Q3 2026 10-Q](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf).

Working-capital investment is the opposite sign of the cash contribution from accounts receivable, other operating assets, medical costs payable, accounts payable/other liabilities and unearned revenue. Thus a negative investment is a cash release.

| Line | FY 2025 (F) | 9M 2026 (F) | 9M 2025 (F) | TTM calculation | TTM (D) |
|---|---:|---:|---:|---:|---:|
| Revenue | 447,567 | 336,447 | 334,352 | 447,567 + 336,447 − 334,352 | **449,662** |
| Net income attributable to common | 12,056 | 15,874 | 12,046 | 12,056 + 15,874 − 12,046 | **15,884** |
| D&A | 4,361 | 3,142 | 3,244 | 4,361 + 3,142 − 3,244 | **4,259** |
| Capital expenditure | 3,622 | 2,421 | 2,674 | 3,622 + 2,421 − 2,674 | **3,369** |
| Working-capital investment | (2,282) | (4,327) | (2,777) | (2,282) + (4,327) − (2,777) | **(3,832)** |
| SBC expense | 971 | 843 | 795 | 971 + 843 − 795 | **1,019** |

The TTM working-capital cash source is unusually favorable and includes timing of government payments, pharmacy-rebate legislation and other operating-liability movements. It should not be treated as a recurring growth assumption without further evidence. The company attributed the 2026 operating-cash-flow increase partly to those timing items in the latest 10-Q, MD&A “2026 Cash Flows Compared to 2025 Cash Flows” (F).

### Preliminary owner-cash bridge

This is a mechanical, **unnormalized** starting point—not the later valuation-stage forecast:

| Owner-cash component | TTM amount | Classification |
|---|---:|---|
| Net income attributable to common | 15,884 | F/D |
| Plus D&A | 4,259 | D |
| Less capex | (3,369) | D |
| Less working-capital investment | +3,832 | D; negative investment is a release |
| Less acquisition reinvestment | (1,611) | D/J |
| Less ordinary loan-portfolio reinvestment | (2,759) | D/J |
| Plus recovery of prior cyber provider loans | 419 | D |
| Plus net borrowing | (4,787) | D; repayment exceeded issuance |
| **Preliminary unnormalized owner cash** | **11,868** | D |

Acquisition reinvestment is `4,509 + 1,538 − 4,436 = 1,611`. Ordinary loan reinvestment is `(4,795 − 1,980) + (4,533 − 2,301) − (3,282 − 994) = 2,759`. Cyber-provider-loan repayments contributed `1,680 + 282 − 1,543 = 419`. Net borrowing was `726 − 3,075 − 2,438 = −4,787`.

SBC is **not added back**, consistent with the owner-cash policy. The bridge still starts from GAAP rather than normalized net income. The one-offs below must be normalized before it becomes an outcome input. Disposition proceeds also require consistent treatment with removal of disposition gains; they are therefore not mixed into this preliminary bridge.

### Five-year history and ratios

All ratios below are derived from the cited annual statements. Working-capital investment is positive when cash was consumed.

| Fiscal year | Revenue | Operating income | Common NI | Operating margin | Common net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 287,597 | 23,970 | 17,285 | 8.335% | 6.010% | 1.079% | 0.853% | (0.529)% | 0.278% |
| 2022 | 324,162 | 28,435 | 20,120 | 8.772% | 6.207% | 1.049% | 0.864% | (0.693)% | 0.285% |
| 2023 | 371,622 | 32,358 | 22,381 | 8.707% | 6.023% | 1.069% | 0.911% | (0.442)% | 0.285% |
| 2024 | 400,278 | 32,287 | 14,405 | 8.066% | 3.599% | 1.024% | 0.874% | 0.202% | 0.254% |
| 2025 | 447,567 | 18,964 | 12,056 | 4.237% | 2.694% | 0.974% | 0.809% | (0.510)% | 0.217% |

Revenue increased **55.6%** from 2021 to 2025, while common net income fell **30.3%** (D). The deterioration was not caused by capital intensity—capex remained below 1% of revenue—but by medical costs, the South America exit, cyber costs and 2025 restructuring/portfolio actions.

The reported medical-care ratio was **82.6%, 82.0%, 83.2%, 85.5% and 89.1%** in 2021–2025, respectively (2021 and 2022 derived from premiums and medical costs; 2023–2025 reported). Nine-month 2026 MCR improved to **86.3%**, but Q3 alone was 88.4%. [Q3 2026 earnings schedule, pp. 3 and 9](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm).

### Current guidance

As of the October 13, 2026 earnings release, management guided to:

- GAAP net income attributable to common above **$17.650 billion**;
- GAAP diluted EPS of at least **$19.50**;
- adjusted common net income above **$18.585 billion**;
- adjusted EPS of at least **$20.50**;
- approximately $1.405 billion of intangible amortization, approximately $205 million of net portfolio/South America gains and approximately $265 million of combined adjustment tax effects; and
- year-end debt-to-capital near 40%.

These are management facts, not valuation assumptions. The owner-cash framework begins with GAAP common earnings and does not automatically adopt management’s non-GAAP exclusions. [Q3 2026 earnings release, pp. 15–16](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm).

## One-offs and normalization record

Amounts are pretax unless stated otherwise. The adjustment lines are management’s reconciliations; later stages should independently decide which are genuinely non-recurring.

| Period | Item | Amount and statement location | Interpretation |
|---|---|---|---|
| 2021 | Material impairment/restructuring/settlement | None separately disclosed; no goodwill or intangible impairment in 2020–2022 | F; absence of separately disclosed material item, not proof that all costs were recurring |
| 2022 | Business-disposition gain | Approximately 600 gain: $1.2bn cash received less approximately $600m carrying value | D from rounded figures; operating-statement location not separately quantified |
| 2023 | Net disposition/strategic-transaction gains | 489 gain, cash-flow reconciliation | F; non-recurring |
| 2024 | Change cyber direct-response costs | 2,223 expense, operating and medical costs | F |
| 2024 | Net portfolio divestitures and South America | 8,459 net expense in management reconciliation | F; includes South America exit impacts and exclusion of significant disposition gains |
| 2024 | Major disclosed components | 7,100 Brazil sale loss, 1,200 remaining South America held-for-sale loss, and 3,333 other portfolio gains | F; do not add to the 8,459 adjustment because it is the company’s net adjustment |
| 2025 | Cyber provider-loan/customer reserve | 799 expense in Optum Insight operating costs | F |
| 2025 | Net portfolio divestitures/South America | 442 net gain in management reconciliation | F; raw cash-flow statement shows 910 disposition gains and 265 sale/held-for-sale loss, but management’s adjustment also includes other South American effects |
| 2025 | Restructuring and other | 2,521 expense: workforce/real estate 746; contract reassessments 573; loss-contract reserve 623; equity valuation losses 329; foundation contribution 250 | F |
| 9M 2026 | Net portfolio/South America | 206 net gain; includes businesses previously held for sale and incremental South America losses | F |
| 9M 2026 | Restructuring and other | 79 net expense: 400 foundation contribution, partly offset by 282 loss-contract reserve release and 39 equity valuation gain plus presentation effects | F |
| 9M 2026 | Loss on sale/held for sale | 209 expense on statement of operations | F; already within the broader net portfolio adjustment and must not be counted twice |
| **TTM** | Cyber reserve | **799 expense** | D |
| **TTM** | Portfolio/South America | **648 net gain** | D: 442 + 206 |
| **TTM** | Restructuring and other | **2,600 expense** | D: 2,521 + 79 |

Sources: [2025 10-K, Note 2 and cash-flow statement](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm); [2026 proxy, Appendix A pp. 92–93](https://www.sec.gov/Archives/edgar/data/731766/000110465926046125/tm261387-6_def14a.htm); [Q3 2026 earnings release, pp. 13, 15–16](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm); [2024 10-K, MD&A and Note 13](https://www.sec.gov/Archives/edgar/data/731766/000073176625000063/unh-20241231.htm).

Intangible amortization is not classified as a one-off: it recurs because UNH repeatedly acquires businesses and the acquired intangibles contribute to revenue. It is already included within D&A in the owner-cash bridge.

## Balance sheet, debt and excess assets

At September 30, 2026:

- Cash: **$25.845 billion**.
- Short-term investments: **$2.704 billion**.
- Long-term investments: **$58.064 billion**.
- Loan receivables: **$11.5 billion**.
- Current borrowings and current long-term maturities: **$5.617 billion**.
- Long-term debt: **$68.714 billion**.
- Total debt: **$74.331 billion**.
- Commercial paper was approximately $2.9 billion at a 3.9% weighted rate.
- Senior-unsecured ratings were A2/A+/A with negative Moody’s, S&P and Fitch outlooks; A.M. Best was A−/stable. [Q3 2026 10-Q, balance sheet, Note 5 and MD&A “Financial Condition”](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf).

The December 31, 2025 contractual principal schedule was:

| Maturity | Contractual amount (F) |
|---|---:|
| 2026 | 6,082 |
| 2027 | 3,530 |
| 2028 | 3,605 |
| 2029 | 3,655 |
| 2030 | 3,855 |
| Thereafter | 58,657 |

This schedule predates 2026 repayments and therefore is not the remaining September 2026 schedule. It shows the long-dated nature of most borrowing, while the September current-debt figure is the better near-term balance.

### Excess-asset judgment

The consolidated cash and investment portfolio is principally held in regulated insurance, HMO and banking subsidiaries and supports claims, statutory capital, deposits and policy obligations. Only **$1.2 billion** of September cash was disclosed as available for general corporate use; comparable figures were $1.1 billion at December 2025 and $0.8 billion at December 2024. [Q3 2026 10-Q, MD&A “Financial Condition”](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf); [2025 10-K, MD&A “Financial Condition”](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm).

**Minimum unrestricted operating cash: $1.0 billion (J).** This is based on the company’s historical $0.8–$1.2 billion parent-available balance and its scale, debt service and acquisition activity.

**Excess cash: $0.2 billion (D/J)** = $1.2 billion available less the $1.0 billion minimum.

No additional investment portfolio is treated as an excess asset. At December 2025, domestic insurance/HMO subsidiaries reported approximately $43.1 billion of statutory capital and surplus against $23.2 billion required, but the $19.9 billion difference is not freely distributable; extraordinary dividends require regulatory approval and the capital supports underwriting risk. Held-for-sale cash of approximately $318 million at September 2026 is also excluded.

This corrects the tempting but wrong interpretation that $25.845 billion of consolidated cash is available to common shareholders.

## Company investigation

### Business model and owner-cash drivers

**UnitedHealthcare**

UnitedHealthcare sells health benefits to employers, individuals, Medicare beneficiaries and state Medicaid programs.

- Risk products generally receive a fixed per-member-per-month premium for a one-year period and bear medical and administrative costs.
- Self-funded employer arrangements leave medical risk with the employer; UnitedHealthcare earns monthly administrative and management fees and provides network access and claim processing.
- Medicare Advantage receives risk-adjusted CMS payments plus quality-bonus effects from Star ratings.
- Medicaid contracts are awarded through state bids or contracts and generally pay monthly premiums.
- Short-duration health contracts are typically one year and may be cancelled on at least 30 days’ notice.

Its core cash drivers are membership and mix, premium/CMS/state rate changes, medical utilization and unit costs, risk-score accuracy, Star ratings, provider-contract rates and administrative expense.

**Optum Health**

Optum Health earns money in three ways:

- fully accountable value-based arrangements, receiving monthly premiums while accepting medical-cost risk;
- administrative arrangements with monthly fees; and
- fee-for-service clinical care at contracted prices.

It served 95 million broadly defined consumers in 2025, but that denominator includes people using different products and is not a count of capitated patients. Its economics depend on attributed patients, revenue per patient, risk-score/payment adequacy, physician productivity, referral capture and medical costs. The 2025 loss and withdrawal from markets lacking sufficient value-based-care presence show that clinician count alone does not ensure local density or profitable risk contracts. [2025 10-K, Business—Optum Health](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm).

**Optum Insight**

Optum Insight sells software, analytics, payment integrity, revenue-cycle management, advisory and outsourced managed services to providers, health plans, governments and life-science companies. Many contracts run for several years and revenue is recognized as services are delivered.

Its $31.1 billion 2025 backlog included $12.9 billion of affiliated business and incorporates anticipated renewals based on historical experience, so it is not wholly contracted revenue. The operating drivers are new bookings, renewal and conversion rates, service-delivery labor, transaction volumes, payment-integrity savings and successful implementation of long-term contracts.

**Optum Rx**

Optum Rx operates a PBM, specialty and home-delivery pharmacies, infusion services, clinical programs and network contracting. It reports drug-product revenue gross because it controls pharmacy-network pricing, formularies and network selection and is obligated to pay pharmacies.

In 2025 it managed $188 billion of drug spending, including nearly $87 billion of specialty spending, through approximately 64,000 retail pharmacies. Its cash drivers are script volume, client retention, purchasing/rebate terms, generic and biosimilar mix, specialty-drug mix, dispensing economics and regulation of rebates, spread pricing and affiliated pharmacies. [2025 10-K, Business—Optum Rx and Note 2](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm).

**Optum Financial**

Effective January 1, 2026, Optum Financial moved from Optum Health to Optum Insight. At December 2025 it had nearly 26 million accounts, more than $27 billion under management and $13.9 billion of HSA deposits. It earns account fees, investment income and loan income. HSA deposits have no defined maturity and are payable on demand.

### Industry structure and competitors

**Health benefits.** The 2025 NAIC countrywide accident-and-health direct-premium table showed UnitedHealth at **16.34%**, followed by Centene 7.35%, Kaiser 7.28%, CVS 7.00%, Humana 6.35%, Elevance 6.22%, HCSC 4.56% and Molina 2.14%. This is a broad accident-and-health measure, not a pure commercial or Medicare Advantage share. [NAIC, *2025 Market Share Reports—Accident and Health*, countrywide direct-premium table](https://content.naic.org/sites/default/files/publication-msr-hb-accident-health.pdf).

The market is national at the largest-employer and government-program level but local in provider-network economics. Entry requires insurance licences, regulatory capital, claims systems, risk expertise and viable provider contracts. Nevertheless, several national rivals already possess those assets, while provider-sponsored plans, self-funded employer plans and Original Medicare are substitutes.

UnitedHealthcare served 7.605 million Medicare Advantage members in September 2026, down 9.95% from 8.445 million at December 2025 (D). The deliberate contraction demonstrates customer mobility and annual benefit-design pressure.

**PBMs.** FTC data for 2023 claims-processing share put CVS Caremark at approximately 34%, Express Scripts at 23% and Optum Rx at 22%—about 79% collectively. This is an oligopoly, but plan sponsors can conduct competitive PBM procurements and the major networks largely multi-home. [FTC, *Pharmacy Benefit Managers: The Powerful Middlemen Inflating Drug Costs and Squeezing Main Street Pharmacies*, Figure 4](https://www.ftc.gov/system/files/ftc_gov/pdf/pharmacy-benefit-managers-staff-report.pdf).

**Care delivery.** Optum competes with hospital systems, independent groups, private-equity-backed practices and integrated competitors such as CVS/Oak Street and Humana/CenterWell. National “consumer served” figures are not comparable market shares because providers overlap and patients use multiple settings. Market power is local and specialty-specific.

**Health technology/services.** Optum Insight competes with provider and payer internal systems, EHR vendors, revenue-cycle companies, consultants and analytics vendors. No comparable primary-source market-share series was found. Its share cannot be established from backlog or revenue.

### Customers, suppliers and bargaining power

**Customer concentration.** CMS premium revenue was **44% of consolidated 2025 revenue**, up from 40% in 2023 and 2024. CMS therefore has exceptional bargaining and rule-setting power. States likewise use competitive Medicaid bids and can change eligibility, rates or contract awards. [2025 10-K, Business—Medicare & Retirement and Note 15](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm).

No other external customer concentration was quantified in the reviewed filings. However, Optum depends heavily on its affiliate:

| 2025 segment | Affiliated revenue | Total segment revenue | Affiliated share (D) |
|---|---:|---:|---:|
| Optum Health | 63,615 | 101,957 | 62.4% |
| Optum Insight | 12,948 | 19,417 | 66.7% |
| Optum Rx | 96,873 | 154,726 | 62.6% |

This creates an internal channel barrier but also means Optum’s economics cannot be assessed as though all revenue were won from independent customers. Intersegment transactions are recorded at management’s estimate of fair value.

**Providers.** Hospitals and physician groups are both suppliers to UnitedHealthcare and competitors to Optum Health. Concentrated provider systems can demand higher rates, exclude plans or steer patients; the company names provider consolidation and inability to maintain satisfactory provider relationships as risks. UnitedHealthcare’s scale helps negotiation, but the 2025 MCR shows it does not eliminate supplier power.

**Drug manufacturers and pharmacies.** Optum Rx negotiates formularies and rebates with manufacturers and reimbursement with pharmacies. Limited-distribution specialty drugs strengthen manufacturer bargaining power. The 64,000-pharmacy network is broad, but most retail pharmacies are available to other PBMs, so breadth alone is not exclusive.

**Contract duration.** UnitedHealthcare’s insurance contracts are generally annual and cancellable on 30 days’ notice. Optum Insight contracts often last several years and create greater operational switching friction. The latest interim filing reported approximately $10.2 billion of remaining performance obligations, with more than half expected over the next three years; this is narrower than the broader backlog measure.

### Unit economics and capital requirements

The available unit measures are blended and should not be mistaken for true customer cohorts.

| 2025 measure | Derived amount | Limitation |
|---|---:|---|
| UHC revenue/year-end medical member | $6,931 | Mixes risk, ASO, Medicaid, Medicare and other revenue |
| UHC operating income/year-end medical member | $189 | Year-end rather than average membership |
| UHC operating margin | 2.733% | Includes 2025 restructuring/portfolio impacts |
| Optum Health revenue/broad consumer served | $1,073 | “Consumers served” is not a capitated patient count |
| Optum Health operating income/consumer | $(2.93) | Same denominator problem; heavily distorted by restructuring |
| Optum Health operating margin | (0.273)% | Indicates no proven 2025 economic moat from footprint alone |
| Optum Insight operating margin | 13.514% | Includes cyber and portfolio effects |
| Optum Rx revenue/adjusted script | $93.26 | Gross revenue includes drug cost |
| Optum Rx operating income/script | $4.34 | More meaningful than gross revenue but still mix-sensitive |
| Optum Rx capex/script | $0.24 | Excludes acquisition spending |
| Optum Rx operating margin | 4.649% | Gross-revenue denominator suppresses apparent margin |

In nine-month 2026, segment operating margins were 4.8% for UnitedHealthcare, 4.3% for Optum Health, 22.6% for Optum Insight and 3.9% for Optum Rx. These establish a current run-rate observation but not a forecast. [Q3 2026 earnings release, p. 13](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm).

Consolidated 2025 capex was only 0.81% of revenue and D&A 0.97%. Reported ROE fell from 27.0% in 2023 to 12.8% in 2025, although sale losses and restructuring materially distort both earnings and equity comparisons.

### Management and capital allocation

Stephen Hemsley is chair and CEO, having returned to the CEO role in May 2025 after previously leading UNH from 2006–2017. Wayne DeVeydt is CFO, Timothy Noel leads UnitedHealthcare and Patrick Conway leads Optum. The November 2026 board addition of former Children’s Hospital of Philadelphia CEO Madeline Bell is current after the proxy date. [2025 10-K, executive officers](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm); [November 2026 8-K](https://www.sec.gov/Archives/edgar/data/731766/000073176626000274/unh-20261103.htm).

Cash deployment in 2021–2025 was:

| Use | Five-year cash amount (D) |
|---|---:|
| Acquisitions and other transactions | 54,332 |
| Capital expenditures | 15,763 |
| Share repurchases | 34,545 |
| Common dividends | 33,481 |

For the first nine months of 2026, acquisitions used $1.538 billion, capex $2.421 billion, buybacks $5.031 billion and dividends $6.170 billion; debt repayment exceeded issuance by $3.075 billion.

**Assessment (J):** capital allocation has produced substantial revenue scale and reduced diluted shares, but returns are mixed. Goodwill was **$110.5 billion**, or **35.7% of December 2025 assets**, and 2024–2026 included major exits, held-for-sale losses and restructuring. Disclosure does not permit a cohort-by-cohort acquired-capital return calculation.

Incentive design uses revenue, operating earnings, operating cash flow and customer/employee measures for annual awards. Long-term performance shares are weighted equally between adjusted EPS and ROE. The 2023–2025 performance shares paid zero and 2025 annual incentive payouts ranged from zero to 88% of target, indicating some downside responsiveness. Hemsley nevertheless received a one-time $60 million option grant and is ineligible for another annual equity grant until May 2028. [2026 proxy, Executive Compensation pp. 11, 45–47](https://www.sec.gov/Archives/edgar/data/731766/000110465926046125/tm261387-6_def14a.htm).

### Governance, ownership and reporting

UNH has one common class; each common share has the same economic and voting rights.

At the proxy measurement date:

- Vanguard beneficially owned approximately **91.8 million shares, 10.11%**.
- BlackRock owned approximately **72.6 million, 7.99%**.
- All directors and executive officers as a group owned approximately **1.7 million, 0.19%**; Hemsley accounted for approximately 1.34 million.

Hemsley combines the chair and CEO roles; F. William McNabb III is lead independent director. [2026 proxy, ownership table pp. 87–89 and governance sections](https://www.sec.gov/Archives/edgar/data/731766/000110465926046125/tm261387-6_def14a.htm).

Related-party disclosures included:

- non-executive employment of family members of three directors/officers;
- ordinary-course benefits and investment-management transactions with Vanguard and BlackRock; and
- a company-owned property leased to CFO Wayne DeVeydt for $25,000 monthly, represented as independently assessed market rent.

The Governance Committee approved these arrangements. [2026 proxy, pp. 90–91](https://www.sec.gov/Archives/edgar/data/731766/000110465926046125/tm261387-6_def14a.htm).

Deloitte issued unqualified opinions on the 2025 financial statements and internal control. The critical audit matter was estimation of incurred-but-not-reported medical costs. The 2025 10-K reported no unresolved SEC staff comments and no financial-statement restatement. Audit and audit-related fees were approximately $30.6 million and tax fees $4.2 million. The Change breach is a serious operational-control failure, but it did not produce a disclosed material weakness in financial-reporting controls.

### Litigation and regulation

Material proceedings and rule changes include:

- **Medicare risk adjustment.** CMS/OIG RADV audits and other reviews can retrospectively reduce payments. A 2011 False Claims Act case alleging improper risk-adjustment submissions remains unresolved: a Special Master recommended summary judgment for UNH in March 2025, while DOJ moved to reject that recommendation in April 2025. The company says it cannot estimate the result. [Latest 10-Q, Note 7](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf).
- **Massachusetts Medicaid.** Massachusetts sued UnitedHealthcare in May 2026, alleging at least $100 million of improper MassHealth payments from manipulated senior-care assessments. These remain allegations, not established liability. [Massachusetts Attorney General, complaint announcement and complaint](https://www.mass.gov/news/ag-campbell-sues-united-healthcare-for-defrauding-masshealth-out-of-100-million).
- **IRS transfer pricing.** March 2026 proposed adjustments seek a significant increase in 2017–2020 taxable income and might extend to later years. No amount is disclosed; UNH says its existing uncertain-tax reserves are adequate. [Latest 10-Q, Note 7](https://www.unitedhealthgroup.com/content/dam/UHG/PDF/investors/2026/UNH_2026.9.30_10-Q.pdf).
- **PBM enforcement.** The FTC’s administrative insulin-rebate case against Optum Rx remains pending; in June 2026 the Optum respondents and FTC staff sought to withdraw the matter from adjudication while considering a consent agreement. [FTC, *Caremark Rx, Zinc Health Services et al., In the Matter of*—Docket 9437](https://www.ftc.gov/legal-library/browse/cases-proceedings/221-0114-caremark-rx-zinc-health-services-et-al-matter-insulin).
- **PBM statutory reform.** The 2026 Consolidated Appropriations Act requires Part D compensation changes beginning in 2028 and 100% pass-through of covered rebates and remuneration to ERISA plans for plan years beginning after August 3, 2028. An October 2026 Labor rule separately expands PBM fee disclosure. These measures attack rebate retention and opaque compensation, although administration, specialty pharmacy and purchasing-scale economics remain. [Federal Register, November 2, 2026, pp. 69102 onward](https://www.govinfo.gov/content/pkg/FR-2026-11-02/pdf/2026-22306.pdf).
- **Change Healthcare.** HHS OCR opened HIPAA investigations of Change and UNH. Change reported approximately 192.7 million affected individuals as of July 31, 2025. [HHS OCR, *Change Healthcare Cybersecurity Incident FAQs*](https://www.hhs.gov/hipaa/for-professionals/special-topics/change-healthcare-cybersecurity-incident-frequently-asked-questions/index.html).
- **Antitrust and acquisition constraints.** The DOJ settlement permitting the Amedisys transaction required divestitures and was approved in 2026, evidencing scrutiny of vertical and local care-delivery concentration. [DOJ, *U.S. and Plaintiff States v. UnitedHealth Group and Amedisys*](https://www.justice.gov/atr/case/us-and-plaintiff-states-v-unitedhealth-group-inc-and-amedisys-inc).
- **Star ratings.** UNH reported at least 69% of its members in four-star-or-better contracts for the 2027 ratings, affecting 2028 quality bonuses, compared with a national enrollment-weighted 71%. [CMS, *2027 Medicare Advantage and Part D Star Ratings*, Table 1](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-star-ratings).

Loss ranges cannot be established for the DOJ, IRS, FTC or OCR matters. Their importance is not limited to fines: coding standards, PBM compensation, contract rights, vertical integration and customer trust can change.

### Outside views and contradiction checks

Outside sources were treated as leads, not as forecast inputs.

- Trade and practitioner coverage highlighted patient access, billing and staffing complaints at Optum’s Hudson Valley practices. A congressional community inquiry reported thousands of responses alleging access, billing and service problems, but it was a self-selected survey and does not establish system-wide incidence. The primary record confirms local closures/withdrawals, a New York WARN notice covering 34 of 44 workers at one site, and Optum Health’s withdrawal from markets where it lacked sufficient value-based-care density. [Congressman Pat Ryan, April 3, 2025 inquiry release](https://patryan.house.gov/media/press-releases/congressman-pat-ryan-releases-shocking-results-optum-community-inquiry-submits); [New York DOL WARN notice](https://dol.ny.gov/system/files/documents/2024/12/optum-care-inc.-2024-0107-12-4-2024.pdf).
- The 2025 New York insurance guide reported 578 reversals among 597 closed grievances for UnitedHealthcare of New York, a 96.82% reversal rate. The entity and state are too narrow to extrapolate nationally, but the evidence challenges an unqualified brand/trust moat. [New York DFS, *2025 Consumer Guide to Health Insurers*, p. 26](https://www.dfs.ny.gov/system/files/documents/2025/08/2025-nys-consumer-guide-health-insurers.pdf).
- Employee forums alleged layoffs, weak training and excessive automation. Those claims are anecdotal and unverified. The filing does independently verify a $746 million workforce-reduction and real-estate charge, so restructuring is factual while the broader culture claims remain judgments. [Example practitioner discussion](https://www.reddit.com/r/unitedhealthgroup/comments/1xdgf7g/uhgoptum_is_a_different_level_of_awful_to_work_at/); [2025 10-K, Note 2](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm).
- Trade reporting alleged that UnitedHealthcare sometimes pays Optum-affiliated providers more than non-affiliated providers. The filing says intersegment transactions use management’s estimate of fair value but provides no rate comparison. The allegation is therefore unresolved and belongs in the vertical-integration open question rather than as a sourced conclusion.

## Competitive advantages

Evidence against durability is explicit:

- UnitedHealthcare’s scale moat is attacked by provider consolidation, annual customer choice, regulation, medical-cost mispricing and large scaled rivals.
- Optum Insight switching costs are attacked by cyber incidents, AI-native or lower-cost substitutes, customer insourcing and contract expiry.
- Optum Rx scale is attacked by 2028 PBM reforms, FTC action, pass-through pricing, client migration and restrictions on affiliated pharmacies.
- The integrated ecosystem is attacked by customer conflict, antitrust intervention and rules requiring arm’s-length or transparent pricing.
- No moat is credited to patents, brand, data, clinician count, backlog or HSA-account scale without evidence of a protected benefit and barrier.

## Required closing tables

### Baseline

| Line | Latest fiscal year: 2025 | Current YTD: 9M 2026 | Prior-year YTD: 9M 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 447,567 F | 336,447 F | 334,352 F | **449,662 D** |
| Net income attributable to common | 12,056 F | 15,874 F | 12,046 F | **15,884 D** |
| D&A | 4,361 F | 3,142 F | 3,244 F | **4,259 D** |
| Capex | 3,622 F | 2,421 F | 2,674 F | **3,369 D** |
| Working-capital investment | (2,282) D | (4,327) D | (2,777) D | **(3,832) D** |
| SBC expense | 971 F | 843 F | 795 F | **1,019 D** |

### Segments

These are the 2025 annual-filing presentation. Beginning in 2026, Optum Financial moved from Optum Health to Optum Insight and interim prior periods were recast; the annual table below is intentionally kept as filed. [2025 10-K, Note 15 “Segment Financial Information”](https://www.sec.gov/Archives/edgar/data/731766/000073176626000062/unh-20251231.htm).

| Segment | Revenue, 2025 | Revenue, 2024 | Operating income, 2025 | Operating income, 2024 |
|---|---:|---:|---:|---:|
| UnitedHealthcare | 344,903 | 298,208 | 9,425 | 15,584 |
| Optum Health | 101,957 | 105,358 | (278) | 7,770 |
| Optum Insight | 19,417 | 18,757 | 2,624 | 3,097 |
| Optum Rx | 154,726 | 133,231 | 7,193 | 5,836 |
| Optum eliminations | (5,480) | (4,389) | — | — |
| Corporate and intersegment eliminations | (167,956) | (150,887) | — | — |
| **Consolidated** | **447,567** | **400,278** | **18,964** | **32,287** |

### Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| National health-plan scale | UnitedHealthcare | Efficient scale and entry deterrence | Lower claims/administration unit cost, ability to offer broad networks and negotiate discounted access | Licences, regulatory capital, national claims infrastructure, local provider contracts and 48.3m medical members cannot be reproduced quickly by a new entrant | Provider consolidation removes discounts; scaled rival wins accounts; persistent pricing errors; regulation commoditizes networks | **Structural**, but materially eroded by provider power and existing scaled rivals |
| Awarded government-program standing | UnitedHealthcare | Regulatory and reimbursement standing | Current access to Medicare and Medicaid members and eligibility for CMS quality bonuses | Existing state licences, awarded state contracts, CMS contracts and current Star ratings | Annual bid/contract loss, licence action, sub-four-star results, RADV/risk-model change or rate control | **Time-boxed** at annual contract and rating cycles |
| Installed core workflows and managed-service contracts | Optum Insight | Switching costs and lock-in | Retained service demand and lower churn; opportunity to sell additional modules | Multi-year contracts plus customer migration, data conversion, retraining and disruption costs in revenue-cycle/core processes | Contract expiry followed by re-platforming, insourcing, cyber/service failure or superior low-cost technology | **Structural** where deeply installed; barrier is tested at each renewal |
| PBM purchasing and processing scale | Optum Rx | Efficient scale and entry deterrence | Greater purchasing/formulary leverage and lower fixed processing cost per script; specialty-distribution economics | 22% claims share, $188bn managed spend, established pharmacy/specialty infrastructure and client volume | 2028 compensation reform, client migration, rebate delinking, restrictions on affiliated pharmacies or antitrust separation | **Structural**, with a named regulatory erosion channel beginning in 2028 |
| Captive internal distribution across UHC and Optum | Whole company | Distribution and ecosystem control | Retained demand for Optum services and ability to coordinate medical, pharmacy, claims and care products without paying an external channel | Common ownership, installed integrations and UnitedHealthcare’s customer base; rivals cannot access that base on equivalent terms | Forced separation, customer conflict causes external losses, arm’s-length pricing rules or UHC moves procurement outside Optum | **Structural**, conditional on vertical integration remaining lawful and commercially acceptable |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| UnitedHealthcare or Optum brand | No measured price premium or preference; complaint, denial and cyber evidence cuts against a trust premium | Customer retention, regulatory and reputational risk |
| Patents and formal IP | The company says it is not materially dependent on any patent; software and methods are exposed to imitation | Technology/competition risk, otherwise nowhere |
| 48.3m medical members, 95m Optum Health consumers or 165,000 clinicians | Result mistaken for cause; size alone does not show the protected benefit. Optum Health’s 2025 loss demonstrates the distinction | Operating scale and the probability that local density becomes economic |
| $31.1bn Optum Insight backlog | Result/cushion; includes anticipated renewals and $12.9bn affiliated business | Near-term revenue visibility and contract-conversion risk |
| Proprietary data, AI and “distinctive analytics” | Capability claim; no disclosed outcome proves a dataset or learning advantage that scaled rivals cannot build | Product merit, execution and outcome assumptions |
| Optum Health’s integrated/value-based-care model | Product merit and contingent execution; 2025 losses and market exits show no presently demonstrated protected return | Future Optum Health economics |
| 26m Optum Financial accounts and $13.9bn HSA deposits | Scale result; no comparative funding-cost or retention evidence establishes an advantage rivals cannot match | Funding and liquidity analysis; potential switching-cost hypothesis |
| Diversification and recurring government revenue | Cushion that buys time but does not stop CMS, customers, providers or rivals taking economics | Funding resilience and risk |
| Partnerships, acquisitions and access to capital | Support rivals can obtain; Amedisys also required antitrust divestitures | Capital allocation and execution risk |
| Aging population, drug growth and health-system inefficiency | Market opportunity attracts entrants and regulation | Industry demand, not terminal return |
| Q3 2026 margin recovery | Result/product merit, not the cause of a durable advantage | Current operating baseline |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Has UnitedHealthcare corrected its medical-cost pricing and reserving process? | MCR rose from 83.2% in 2023 to 89.1% in 2025, then improved to 86.3% for 9M 2026; Q3 included $610m reserve development. [Q3 release pp. 3, 9](https://www.sec.gov/Archives/edgar/data/731766/000073176626000255/uhgearnings_q32026vfinal.htm) | 2026 10-K reserve-development table, 2027 pricing versus realized utilization and several quarters without adverse current-year development |
| Can Optum Health earn an adequate return after exiting low-density markets? | 2025 operating loss of $278m, $623m loss-contract reserve and 2026 patient contraction; 9M 2026 margin recovered to 4.3% | Accountable-patient counts, PMPM revenue and medical cost by cohort, remaining loss-contract run-off and renewal economics |
| What is the monetary exposure from Medicare coding proceedings? | RADV audits and DOJ False Claims Act litigation are active; no loss range is disclosed | Final court order/settlement, CMS audit findings and quantified repayment or prospective coding changes |
| How much Optum Rx profit is exposed to rebate retention and opaque compensation? | FTC case pending; 2026 law introduces pass-through/delinking requirements beginning in 2028–2029 | Revenue and operating profit separated by administration, rebates, spread, specialty pharmacy and affiliated GPO before and after implementation |
| Does vertical integration create consolidated savings or merely transfer profit among affiliates? | More than 62% of each Optum segment’s revenue is affiliated; intersegment pricing is management-estimated fair value; outside work alleges elevated affiliated-provider payment | Arm’s-length rate comparisons, independent customer retention, total-cost outcomes and regulatory findings |
| Have Change Healthcare trust and security problems been fully remediated? | 192.7m individuals affected; OCR investigation remains; 2025 included a $799m provider-loan/customer reserve | OCR resolution, remaining litigation/notification costs, customer retention and third-party control assessments |
| Did the $54.3bn of 2021–2025 acquisitions earn above their capital cost? | Goodwill reached $110.5bn; later divestitures, held-for-sale losses and restructuring show mixed results | Acquisition-cohort cash returns, impairments and segment invested-capital disclosures |
| How durable are CMS quality bonuses? | Company reports 69% of members in four-star-plus 2027 contracts versus 71% nationally; these ratings affect 2028 payments | Contract-level enrollment and payment data in the 2028 ratings/bid cycle |
| Is customer/provider dissatisfaction localized or systemic? | Hudson Valley survey and New York grievance data are adverse but geographically narrow and partly self-selected | Standardized complaint, appeal-overturn, access-time and external-customer retention data across major states |
| How much cash is genuinely distributable from regulated subsidiaries? | Only $1.2bn of September cash was parent-available despite $78.3bn cash/securities; statutory headroom is regulator-constrained | Parent-only balance sheet, ordinary-dividend capacity by subsidiary and regulator approvals |

**Research-stage finding:** UNH has real scale and switching barriers, but none is immune to the medical-cost, regulatory, customer-conflict and capital-allocation evidence now visible in the primary record.