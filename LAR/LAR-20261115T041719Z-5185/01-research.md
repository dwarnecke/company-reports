# Lithium Argentina AG (NYSE/TSX: LAR) — Research stage

## Scope and conventions

- **Valuation date:** November 14, 2026. The shell returned `2026-11-14T22:17:32-06:00` in America/Chicago.
- **Security:** Lithium Argentina AG registered common shares, par value $0.01 per share, listed under **LAR** on both the NYSE and TSX. The company is incorporated in Switzerland. There is one common-share class; each share carries one vote. This is the security to which a later per-share valuation should be tied. [SEC, 2025 Form 20-F, cover page and shareholder-rights disclosures](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-20251231.htm)
- Amounts are US dollars unless stated otherwise.
- **SF** = sourced fact; **D** = derived from cited sourced inputs; **J** = analytical judgment.
- Financial history covers fiscal 2021–2025 plus the nine months ended September 30, 2026. The 2021 information comes from the predecessor company and is not fully comparable because the North American business was separated in 2023.
- Calculations were executed with PowerShell decimal arithmetic and are reproducible in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/LAR/LAR-20261115T041719Z-5185/workings/01-research-baseline.ps1).

## Central research finding

LAR is no longer economically well described by its consolidated revenue line. The parent reports **no revenue** because its producing asset, Minera Exar, is equity-accounted and because LAR acts as an agent—not principal—when marketing its 49% of Cauchari-Olaroz production. Its value-bearing positions are principally:

1. A **44.8% equity interest in Minera Exar**, the operator of Cauchari-Olaroz.
2. A contractual **49% share of Cauchari-Olaroz offtake and construction funding** through Exar Capital.
3. A **33% non-controlling position** in the new Pastos Grandes joint venture, after the October 2026 transaction with Ganfeng.
4. Parent cash, corporate debt and continuing corporate costs.

Accordingly, reported net income, revenue and consolidated capex cannot be inserted mechanically into an owner-cash model. A later model will have to reconstruct LAR’s share of project D&A, capex, working capital and debt movements, then reconcile those economics with distributions or shareholder-loan repayments received by the parent. The project interest, Exar Capital loans and distributions must not be counted twice.

The current competitive protections are access-based: mineral tenure, operating approvals, water rights, tax/regulatory stabilization and contracted demand. The evidence does **not** establish global pricing power, an unmatchable cost curve, protected lithium-processing IP, a network effect or a globally efficient-scale market.

# Baseline financial inputs

## Trailing twelve months

The TTM period is October 1, 2025 through September 30, 2026. It is derived as fiscal 2025 plus nine months 2026 less nine months 2025.

| $ millions except ratios | FY 2025 SF | 9M 2026 SF | 9M 2025 SF | TTM D |
|---|---:|---:|---:|---:|
| Revenue | 0.000 | 0.000 | 0.000 | **0.000** |
| Net income attributable to common shareholders | (75.449) | 23.268 | (75.711) | **23.530** |
| D&A | 0.489 | 0.260 | 0.262 | **0.487** |
| PP&E capex | 0.875 | 0.000 | 0.273 | **0.602** |
| Working-capital investment/(release) | 1.270 | 0.832 | 4.980 | **(2.878)** |
| Share-based compensation | 15.055 | 13.183 | 11.792 | **16.446** |

Sources: [2025 Form 20-F, consolidated statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-20251231.htm), and [September 2026 interim financial statements, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm).

Rechecks:

- Common-attributable net income: `-75.449 + 23.268 - (-75.711) = 23.530`.
- D&A: `0.489 + 0.260 - 0.262 = 0.487`.
- Capex: `0.875 + 0.000 - 0.273 = 0.602`.
- Working-capital investment: `1.270 + 0.832 - 4.980 = -2.878`, a release.
- SBC: `15.055 + 13.183 - 11.792 = 16.446`.

“Working-capital investment” reverses the sign of the aggregate operating cash-flow changes in receivables, payables and prepayments. It is not project-wide working capital because Minera Exar is equity-accounted.

### Owner-cash implication

No defensible owner-cash figure can yet be produced from those consolidated lines:

- TTM common net income includes equity-accounted Minera Exar earnings but does not include LAR’s proportionate project capex, D&A or working-capital investment.
- Parent capex excludes the bulk of the capital required at Minera Exar.
- Cash received from Exar Capital is described as principal and interest on shareholder loans, not simply dividends.
- Pastos Grandes became a 33% equity-accounted interest only after the October 2026 transaction.

A later owner-cash bridge should therefore start with common-attributable earnings, replace the equity-method project result with LAR’s proportionate project economics, include parent costs and net borrowing, and classify project-loan principal repayments consistently. If the project is valued separately, its cash, debt and intercompany loans must remain inside that separately valued asset.

## Five-year history

Because consolidated revenue is zero, net margin, D&A/revenue, capex/revenue, working-capital/revenue and SBC/revenue are mathematically not meaningful. The table preserves the requested inputs and shows SBC relative to parent cash overhead as a supplemental dilution indicator.

| Fiscal year | Revenue SF | Common/net income SF | D&A SF | Capex SF | WC investment/(release) D | SBC SF | Revenue-based ratios | SBC / cash overhead D |
|---|---:|---:|---:|---:|---:|---:|---|---:|
| 2021 predecessor | 0 | (38.488) | 0.925 | 3.478 | (1.894) | 5.393 | N/M | 10.4% |
| 2022 | 0 | (93.568) | 0.222 | 0.353 | (4.531) | 2.602 | N/M | 12.6% |
| 2023 | 0 | 1,288.369 | 1.067 | 5.348 | 2.362 | 8.399 | N/M | 16.5% |
| 2024 | 0 | (15.234) | 0.758 | 0.971 | (8.235) | 7.229 | N/M | 22.6% |
| 2025 | 0 | (75.449) | 0.489 | 0.875 | 1.270 | 15.055 | N/M | 40.2% |

Sources: [SEC, recast 2023/2022 financial statements](https://www.sec.gov/Archives/edgar/data/1440972/000095017024034767/laac-ex99_2.htm), [SEC, predecessor 2022/2021 financial statements](https://www.sec.gov/Archives/edgar/data/1440972/000119312523088471/d440457dex992.htm), and the [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-20251231.htm).

The 2023 profit is dominated by separation accounting and is not evidence of recurring earning power. The rising SBC/overhead ratio is a dilution and cost-allocation warning, not a substitute for a revenue margin.

### Cauchari-Olaroz operating-company margins

Minera Exar’s 100%-basis results are more informative than the parent revenue line:

| Period | Project sales SF | Gross profit SF | Gross margin D |
|---|---:|---:|---:|
| 2023 | 34.521 | 6.722 | 19.5% |
| 2024 | 197.685 | 19.705 | 10.0% |
| 2025 | 271.467 | 32.954 | 12.1% |
| 9M 2025 | 179.942 | 5.913 | 3.3% |
| 9M 2026 | 526.797 | 325.081 | **61.7%** |

The rapid change demonstrates why neither a single quarter nor the parent’s zero revenue should be used as a normalized margin. The improvement reflects volume, lithium price and operating-cost changes simultaneously. [September 2026 interim financial statements, Note 7](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm)

## Current guidance and operating performance

Management’s current 2026 production guidance is **35,000–40,000 tonnes of lithium carbonate** at Cauchari-Olaroz. Nine-month production was 28,490 tonnes, described as approximately 95% of design capacity. Q3 2026 disclosed:

- Sales: $184.4 million SF.
- Average realized price: $17,580 per tonne SF.
- Cash operating cost: $5,801 per tonne SF.
- Adjusted EBITDA: $112.5 million SF.
- Implied realized-price less cash-cost spread: **$11,779 per tonne D**.
- Implied cash operating margin before sustaining capital, taxes, interest and corporate costs: **67.0% D**.

The company has not supplied full-year revenue, earnings or parent cash-flow guidance. [September 2026 MD&A, operating results and outlook](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm)

## Segment reporting

The filing’s segment profit measure is **segment net income/(loss)**, not operating income. LAR itself recognized no segment revenue in either year because Minera Exar was equity-accounted and the offtake arrangement was accounted for on an agency basis.

| $ millions | Revenue 2025 SF | Revenue 2024 SF | Segment net income/(loss) 2025 SF | Segment net income/(loss) 2024 SF |
|---|---:|---:|---:|---:|
| Cauchari-Olaroz | 0 | 0 | (39.766) | (28.232) |
| Pastos Grandes Basin | 0 | 0 | (5.564) | 4.614 |
| Corporate/unallocated | 0 | 0 | (31.550) | 8.378 |
| Consolidated | **0** | **0** | **(76.880)** | **(15.240)** |

The difference between consolidated net loss and common-attributable loss reflects non-controlling interests. Pastos Grandes became discontinued/held for sale in the 2026 interim presentation and was contributed to the new joint venture in October 2026. [2025 Form 20-F, Note 21, segment information](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-20251231.htm)

## Non-recurring and normalization items

Positive amounts below increased pretax income; negative amounts reduced it. Foreign exchange and derivative remeasurement are volatile but can recur, so they should be normalized through a policy rather than automatically deleted.

| Period | Item | Signed amount, $m | Statement line / treatment |
|---|---|---:|---|
| 2021 | Transaction costs | (0.086) | General and administrative/transaction expense; non-recurring |
| 2021 | JEMSE transaction loss | (4.712) | Other expense; transaction-specific |
| 2021 | Fair-value derivative gain | 21.372 | Fair-value gain; volatile/financing-linked |
| 2021 | Discontinued Organoclay income | 0.122 | Discontinued operations; exclude from continuing company |
| 2022 | Loan-modification gain | 20.354 | Finance/other income; non-recurring |
| 2022 | Fair-value derivative gain | 44.570 | Fair-value gain; volatile/financing-linked |
| 2022 | Thacker Pass/discontinued loss | (61.041) | Discontinued operations; exclude |
| 2023 | Transaction costs | (7.569) | Transaction expense; separation/acquisition related |
| 2023 | Fair-value derivative gain | 22.379 | Fair-value gain; volatile |
| 2023 | Foreign-exchange gain | 19.579 | Foreign exchange; recurring exposure but abnormal magnitude |
| 2023 | Deferred-tax expense | (10.659) | Tax line; reversal relationship with 2024 requires normalization |
| 2023 | Discontinued/separation income | 1,270.788 | Discontinued operations; principally separation accounting |
| 2024 | Transaction costs | (6.818) | Transaction expense; non-recurring |
| 2024 | Fair-value derivative gain | 12.530 | Fair-value gain; volatile |
| 2024 | Foreign-exchange gain | 2.147 | Foreign exchange; recurring exposure |
| 2024 | Deferred-tax recovery | 10.659 | Tax line; reverses the 2023 charge |
| 2025 | Transaction costs | (4.030) | Transaction expense |
| 2025 | Fair-value derivative loss | (2.416) | Fair-value loss; volatile |
| 2025 | Foreign-exchange loss | (0.693) | Foreign exchange |
| 2025 | JEMSE receivable loss | (9.261) | Share of Minera Exar/other project line; transaction-specific |
| 2025 | PGCo loan-modification loss | (0.689) | Finance/other expense; non-recurring |
| 9M 2025 | Transaction costs | (3.174) | Comparative interim period |
| 9M 2025 | Fair-value derivative gain | 0.111 | Comparative interim period |
| 9M 2025 | Foreign-exchange gain | 0.082 | Comparative interim period |
| 9M 2025 | JEMSE receivable loss | (9.261) | Comparative interim period |
| 9M 2026 | Transaction costs | (2.526) | Current interim period |
| 9M 2026 | Fair-value derivative gain | 5.448 | Current interim period |
| 9M 2026 | Foreign-exchange gain | 0.119 | Current interim period |
| 9M 2026 | Pastos Grandes discontinued loss | (2.980) | Discontinued operations |

TTM-derived normalization candidates include:

- Transaction expense: **$3.382 million expense D**.
- Fair-value remeasurement: **$2.921 million gain D**.
- Foreign exchange: **$0.656 million loss D**.
- The $0.689 million PGCo modification loss falls in Q4 2025 and is therefore also inside TTM.

A clean normalized common-earnings figure is not yet supportable because the discontinued Pastos Grandes comparative, project equity income and tax effects need to be separated consistently.

# Balance sheet and share count

## Parent liquidity and excess assets

At September 30, 2026, parent-level cash and cash equivalents were **$312.332 million SF**, of which $180 million was earmarked/restricted for the subsequent note repurchase. After quarter-end:

- LAR paid **$198.4 million SF** plus **$0.943 million SF** accrued interest to repurchase $201.25 million face value of its 1.75% convertible notes.
- It received another **$13.692 million SF** from Exar Capital.
- Pro forma known cash was therefore `312.332 - 198.400 - 0.943 + 13.692 = $126.681 million D`.

This is not an exact November 14 bank balance because ordinary post-quarter cash movements are unavailable.

A **$50 million minimum operating balance J** is reasonable given:

- Parent-level cash was $61.1 million at December 2025 and $85.5 million at December 2024.
- TTM SBC and corporate expenses indicate a continuing public-company cost base.
- Cash receipts depend on an equity-accounted Argentine project and on cross-border remittance mechanics.

On that basis, known pro forma excess cash is approximately:

`$126.681m - $50.000m = $76.681m D/J`.

No separately disclosed parent investment portfolio is treated as excess. The following are operating or separately valued assets, not excess cash:

- Minera Exar investment.
- Exar Capital shareholder loans.
- Pastos Grandes joint-venture interest.
- JEMSE receivable.
- Cash held by Minera Exar, including pledged/project-restricted amounts.

At September 30, Minera Exar held approximately $187.1 million of cash and short-term investments, of which approximately $111.6 million was pledged. That cash belongs inside the project valuation, not the parent cash adjustment. [September 2026 interim statements, Notes 4, 7 and subsequent events](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm)

## Debt and maturities

### Parent debt after the disclosed October repurchase

| Instrument | Face value, $m | Coupon | Maturity | Dilution feature |
|---|---:|---:|---|---|
| Remaining 1.75% convertible notes | 58.750 | 1.75% | January 15, 2027 | Approximately 3.09m shares if converted at the existing rate |
| Ganfeng/GFL convertible note | 180.000 | 4.00% | September 15, 2032 | 14.4m shares at $12.50, subject to note terms |
| **Total face debt** | **238.750** |  |  |  |

Annual cash coupons at face amount are approximately **$8.23 million D**, not $7.2 million: $1.028 million on the remaining old notes plus $7.2 million on the GFL note.

The company also disclosed approximately $0.53 million of undiscounted office-lease commitments through 2028. [September 2026 interim statements, Notes 13 and 23](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm)

### Project-level debt

Minera Exar had approximately **$357.6 million SF** of project debt at September 30, 2026, including bank facilities and Argentine sovereign/corporate securities. Material scheduled or current amounts included:

- A $100 million bilateral facility extended into 2027.
- Approximately $86 million of bank financing with tranches extending through 2029.
- Approximately $112.5 million classified as current secured bonds/securities.
- $50 million of bonds split between May and November 2027.

LAR guaranteed Ganfeng’s share of two facilities—approximately $49 million and $42 million—but had not recorded a guarantee liability. Project debt should reduce project equity value; it should not also be deducted at parent level if the Minera Exar interest is valued on a net-debt basis.

## Shares

The best-supported current basic count is **164.2 million shares SF**, consistent with 164.181 million outstanding at September 30, 2026. The November 10 MD&A supplied the following capitalization:

| Security | Incremental shares, m SF |
|---|---:|
| Basic common shares | 164.2 |
| Restricted share units | 7.6 |
| Deferred share units | 1.1 |
| Dilutive options under treasury-stock method | 0.1 |
| Performance share units | 0.1 |
| **Fully diluted excluding convertibles** | **173.1** |

For a valuation that treats the convertibles as debt, **173.1 million D/SF-supported** is the appropriate diluted denominator.

Alternative capital structures must be handled consistently:

- If only the GFL note converts: approximately **187.5 million shares D**, and $180 million of debt is removed.
- If both convertible instruments convert: approximately **190.6 million shares D**, and the corresponding $238.75 million face debt is removed.

Using 190.6 million shares while also deducting all convertible debt would double-count dilution. [September 2026 MD&A, “Outstanding Share Data”](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm)

# Company investigation

## Business model

### Cauchari-Olaroz

Cauchari-Olaroz is the only producing asset. Ownership is:

- Lithium Argentina: **44.8%**.
- Ganfeng: **46.7%**.
- JEMSE, the Jujuy provincial mining company: **8.5%**.

LAR and Ganfeng also own Exar Capital 49%/51%. Funding and production offtake are generally divided on that 49%/51% basis. Minera Exar declared commercial production effective October 1, 2024. [2025 Form 20-F, Item 4 and Notes 7–8](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-20251231.htm)

The parent is an agent for its 49% share of offtake: it does not obtain title to inventory and does not bear inventory or price risk. In 2025, parent purchases and corresponding sales were each $133.281 million, with no marketing commission; consequently, it recognized neither revenue nor cost of sales. That is why zero consolidated revenue coexists with a producing project.

At full 40,000-tonne capacity, disclosed allocations were approximately:

- LAR/Ganfeng share marketed by LAR: **19,600 tonnes**.
- Ganfeng contracted demand: **9,800 tonnes**.
- Bangchak contracted demand: up to **6,000 tonnes**.
- Uncommitted balance: approximately **3,800 tonnes**.

Pricing is market-based. The contract expiry and renewal mechanics were not disclosed, which prevents an assessment of the length of customer captivity. [2025 Form 20-F, Note 24 and offtake disclosures](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-20251231.htm)

Cash reaches LAR principally through Exar Capital shareholder-loan principal and interest rather than ordinary dividends. In the first nine months of 2026, the project distributed $200 million, of which $100.3 million was attributable to LAR; LAR disclosed $58.6 million received during the period and $13.7 million after quarter-end. The difference emphasizes the need for a documented cash waterfall before forecasting parent owner cash.

### Pastos Grandes

On October 12, 2026, LAR contributed Millennial Lithium/Pastos Grandes and its 65% Sal de la Puna interest to a new joint venture with Ganfeng; Ganfeng contributed Pozuelos-Pastos Grandes. Post-closing ownership is **33% LAR / 67% Ganfeng**, and LAR ceased controlling the contributed businesses. At September 30, the disposed/contributed net assets had a carrying value of approximately $531.1 million. Carrying value is not evidence of fair value. [September 2026 interim statements, discontinued operations and subsequent-events notes](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm)

The venture has discussed a three-phase 150,000-tonne concept, but reserves, final feasibility, RIGI approval, final environmental permissions, funding and final investment decisions are not complete. It is therefore a development asset, not current production capacity.

### Owner-cash drivers

The few variables that dominate cash available to LAR are:

- Realized lithium price and the discount/premium for technical-grade versus battery-grade carbonate.
- Production volume, recovery/yield and product quality.
- Reagent, energy, labor and Argentine-peso costs.
- Sustaining and expansion capital.
- Minera Exar’s debt service and distribution policy.
- LAR’s 44.8% economic ownership versus 49% funding/offtake position.
- Argentine tax, royalty, foreign-exchange and remittance rules.
- Parent corporate costs, SBC and convertible financing.
- Stage 2 and Pastos Grandes capital requirements.

## Industry and competitors

Lithium is a globally traded input with multiple extraction routes. USGS estimated 2025 world mine production at approximately **290,000 tonnes of lithium content**, global consumption at 263,000 tonnes, and batteries at roughly 88% of end use. Argentina produced approximately **23,000 tonnes of lithium content** versus Australia 92,000, China 62,000, Chile 56,000 and Zimbabwe 28,000. [USGS, *Mineral Commodity Summaries 2026*, Lithium chapter](https://pubs.usgs.gov/periodicals/mcs2026/mcs2026.pdf)

Using the standard 5.323 tonnes of lithium carbonate equivalent per tonne of contained lithium:

- Cauchari’s 2026 guidance midpoint of 37,500 tonnes LCE equals approximately 7,045 tonnes lithium D.
- Using 34,100 tonnes as an annualized production reference gives 6,406 tonnes lithium D.
- That is about **2.2% of 2025 world mine production** and 27.9% of Argentina’s output D.
- LAR’s 44.8% economic share equates to approximately **1.0% of world output D**.
- Its 49% offtake share equates to approximately **1.1% of world output D**.

LAR is therefore meaningful in Argentina but not large enough to set global prices.

Important Argentine brine competitors include:

- **Rio Tinto Olaroz:** 42,500-tonne annual nameplate capacity, producing since 2014 and capable of technical- and battery-grade product. [Rio Tinto, Olaroz operation](https://www.riotinto.com/operations/south-america/olaroz)
- **Rio Tinto Fénix:** commercial production since 1997 using direct extraction; expansion activity was underway in 2026. [Rio Tinto, Fénix operation](https://www.riotinto.com/en/operations/south-america/fenix)
- **Eramet Centenario-Ratones:** 24,000-tonne annual design capacity. Eramet cited an eventual cash-cost target of approximately $5,400–$5,800 per tonne at capacity, overlapping LAR’s Q3 2026 $5,801 cost. [Eramet, FY 2025 results, Argentina section](https://www.eramet.com/wp-content/uploads/2026/02/2026-18-02-Eramet-PR-FY-2025-EN.pdf)
- Rio Tinto’s approved or announced Argentine pipeline included Rincon, Fénix expansion and Sal de Vida, illustrating active entry and supply expansion.

Substitution risk exists from alternate battery chemistries, recycling and other battery materials, although lithium remains central to prevailing lithium-ion technologies. Active hard-rock and brine supply across several countries means Cauchari’s installed capacity does not create a global efficient-scale moat.

## Customers, partners and suppliers

Ganfeng has unusually broad influence:

- 46.7% project owner.
- 51% Exar Capital owner.
- Customer for approximately half of LAR’s 49% offtake.
- 67% controller of Pastos Grandes.
- Parent lender through the $180 million convertible note.
- Approximately 9.6% parent shareholder before conversion.

This alignment brings capital, operating experience and demand, but it also gives one counterparty substantial bargaining and governance influence. Bangchak is the other named material customer. Because substantially all current production is directed through these arrangements, customer concentration is high.

Operating inputs include brine, water, lime, soda ash, hydrochloric acid, sodium hydroxide, natural gas and electricity. The filings do not quantify supplier concentration or disclose long-term pricing protection for major reagents.

Minera Exar has a five-year pond-service arrangement with a company controlled by relatives of a Minera Exar director/president. The originally disclosed contract value was approximately $68 million; project spend was approximately $19.9 million in 2025 and $20.2 million including VAT in 9M 2026. This is disclosed related-party procurement, not evidence by itself of wrongdoing, but its pricing and renewal warrant monitoring. [2025 Form 20-F, related-party note](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-20251231.htm)

The project also depends on surface-access, water, transit and community arrangements with Indigenous communities. Most disclosed contracts cover development and operations, while some extensions were under negotiation.

A separate Los Boros title arrangement requires 60 quarterly payments of $200,000 and carries a 3% net-profit interest for 40 years, cancellable for $7 million at each 20-year point. Payments resumed in 2026. These are continuing property economics, not an isolated one-off.

## Unit economics and capital returns

Q3 2026 unit economics were strong:

- Revenue per tonne: **$17,579.61 D**, reconciling to management’s $17,580 disclosure.
- Cash operating cost: **$5,801 SF**.
- Pre-sustaining-capital spread: **$11,779 per tonne D**.
- Cash operating margin: **67.0% D**.

That is a current-period result rather than demonstrated through-cycle economics. Q3 2025 cost was $6,285 per tonne; volume growth and operating efficiency contributed to the improvement, while energy and peso-linked costs partly offset it.

Minera Exar’s 9M 2026 figures were:

- Sales: $526.8 million SF.
- Gross profit: $325.1 million SF.
- Net income: $113.1 million SF.
- Operating cash flow: $272.6 million SF.
- PP&E capex: $6.5 million SF.
- Operating cash flow less reported PP&E capex: **$266.1 million D**.

The project’s historical capital cost to achieve 40,000-tonne capacity was approximately **$979 million SF**, equivalent to **$24,475 per annual tonne D**. Nine-month operating cash flow less capex represented 27.2% of that historical capital D, before normalizing price, working capital, taxes, debt service, capitalized interest and long-run sustaining capital. After approximately $36.1 million of capitalized interest, the comparison falls to $230.0 million or 23.5% D. Neither ratio is an annualized or normalized return on capital.

The reserve estimate was approximately 1.415 million tonnes LCE at December 31, 2025, with 633,778 tonnes attributable to LAR’s 44.8% interest. The technical report’s modeled reserve life extends roughly 35 years above cutoff. [SEC, Cauchari-Olaroz Technical Report Summary, reserve and capital-cost sections](https://www.sec.gov/Archives/edgar/data/1440972/000106299326005797/exhibit99-1.htm)

A material product-quality qualification remains: filings have said the current plant was not equipped to produce battery-grade carbonate consistently and that management prioritized production volume over purification during ramp-up. General project descriptions still refer to battery-grade design capability. Current achieved battery-grade yield, certification and pricing therefore remain unestablished.

## Management and capital allocation

Samuel Pigott has been CEO since March 2024 and previously led business development for Ganfeng from 2018 through 2024. John Kanellitsas is executive vice chair/chair, Alec Meikle became president effective January 2026, and Alex Shulga is CFO. The eight-person board included five directors classified as independent. [2025 Form 20-F, directors and executive officers](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-20251231.htm)

Management’s operating record is mixed:

- Positive: Cauchari reached commercial production in October 2024, production approached design capacity during 2026, unit costs declined, and the project began substantial cash distributions.
- Negative/unfinished: the ramp followed repeated delays; current product-quality economics are incompletely disclosed; development assets required large acquisitions but have not yet produced; SBC rose to $15.1 million in 2025 and $16.4 million TTM.
- Pigott’s Ganfeng background may aid coordination, but Ganfeng’s multiple roles make related-party independence and bargaining important governance questions. This is a judgment, not an allegation.

Key management compensation included approximately $14.2 million of SBC versus $4.0 million of salaries and other cash compensation in 2025. CEO total compensation was approximately $3.56 million in 2025. Management and directors collectively reported economic ownership including awards of approximately 5.7% in March 2026.

Capital allocation history includes:

- Approximately $979 million gross project investment to bring Cauchari to 40,000-tonne capacity.
- Millennial Lithium acquisition consideration of approximately $359.7 million for accounting purposes.
- Arena Minerals acquisition consideration of approximately $185.8 million.
- Combined acquisition accounting consideration: **$545.5 million D**.
- No common dividend and no material share repurchase program.
- Increased reliance on Ganfeng financing and potential share dilution through the 2032 convertible note.

In 2024, Ganfeng paid $70 million for 14.9% of PGCo, implying approximately $469.8 million for 100% D at that transaction price. This is an historical transaction reference, not current fair value or evidence of LAR’s return on its acquisitions. The October 2026 joint-venture accounting and ultimate development economics remain unavailable.

## Governance and ownership

There is one common-share class with equal voting rights.

Material ownership developments include:

- Ganfeng/GFL owns approximately 9.6% before note conversion.
- Full conversion of the GFL note could take its interest to approximately 16.1%, depending on the denominator and other issuances.
- General Motors sold all 15,002,245 of its LAR shares on March 26, 2026 at $5.85 per share and ceased to be a holder. [SEC, GM Schedule 13D/A, Item 5](https://www.sec.gov/Archives/edgar/data/1440972/000119312526131744/xslSCHEDULE_13D_X02/primary_doc.xml)
- A Ganfeng standstill entered in November 2024 was disclosed as lasting three years, subject to its terms.

PwC issued an unmodified 2025 audit opinion and concluded internal control over financial reporting was effective. However, the auditor and company disclosures also identified substantial doubt/going-concern considerations relating to project distributions, remittance, liquidity and debt repayment at the reporting date. The September 2026 filing said there had been no significant change in internal controls, but it did not replace the annual audit opinion.

## Litigation, regulation and environmental exposure

The 2025 Form 20-F reported no material legal proceedings or sanctions. That does not eliminate permitting, title, water or community risk.

Key regulatory positions are:

- Mining concessions are generally perpetual subject to annual fees, minimum-investment performance, title compliance and environmental permissions.
- Cauchari has an operating exploitation approval originally granted in 2012. A periodic update was submitted in 2025 and remained under review in the technical-report disclosure.
- The project has a 40-year North Basin water concession for 160 litres per second supporting the current operation.
- The proposed Stage 2 expansion requires additional environmental authorization and a separate South Basin water concession; neither should be assumed merely because RIGI status was granted.
- Cauchari Stage 2 received RIGI approval under Argentina’s Resolution 825/2026. RIGI offers 30 years of specified tax, customs, foreign-exchange and regulatory stability, subject to compliance. [Argentina, Ministry of Economy, Resolution 825/2026](https://www.boletinoficial.gob.ar/)
- The governing RIGI statute provides the statutory stabilization framework. [Argentina, Law 27,742, Article 201 and following](https://www.boletinoficial.gob.ar/detalleAviso/primera/310189/20240708?busqueda=1)
- Pastos Grandes Stage 1 has an environmental declaration, but the combined 150,000-tonne concept, RIGI application and subsequent phases require further work and approvals.

The company-commissioned technical report says 2024–2025 monitoring did not identify significant adverse impacts. External civil-society and media reporting has alleged basin-wide water-cycle, wetland and Indigenous-consultation risks around lithium brine projects. [Business & Human Rights Resource Centre, Argentina lithium and water discussion](https://www.business-humanrights.org/en/latest-news/argentina-lithium-mining-impacts-water-access-and-rights-of-indigenous-communities-incl-company-responses/) Those allegations have not been established in the reviewed regulator record, but the company’s own monitoring does not independently settle them. The appropriate disposition is unresolved pending regulator data, independent basin hydrology and permit decisions.

# Outside-view leads tested

- **Investor-forum bull case:** Practitioner discussion highlighted a sub-$6,000 per-tonne cost and cash-generating operation. The Q3 cost claim is confirmed at $5,801, and Minera Exar generated operating cash. The stronger claim that the listed parent is a conventional cash-generating producer is misleading: consolidated revenue remains zero, cash reaches the parent through governed shareholder-loan and distribution mechanisms, and project capex/debt sit outside consolidated lines.
- **Delay/management criticism:** Forum commentary about repeated delays is directionally supported by the multi-year construction and ramp history. It does not establish future execution failure.
- **Water and Indigenous-rights concerns:** External reporting supplies a legitimate investigation lead. It remains unresolved rather than confirmed because the company reports no significant measured impact while independent, regulator-level basin evidence sufficient to settle the conflict was not located.
- **Cost advantage:** Peer evidence weakens the claim that LAR’s current cost is unmatchable. Eramet’s stated at-capacity target overlaps LAR’s Q3 cost, while other Argentine operators use different extraction processes. Current low cost belongs in unit economics and later outcome assumptions, not in the moat table.
- No current employee-review evidence with enough role, date and verification quality was found to support a material conclusion.

# Source register

All online sources below were retrieved November 14, 2026 between 22:17 and 22:29 CST.

| ID | Publisher and title | Precise locator |
|---|---|---|
| S1 | [SEC — Lithium Argentina AG 2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-20251231.htm) | Cover; Items 3–8; financial statements; Notes 1, 7–15, 21 and 24; reserves, ownership, compensation, legal proceedings and controls |
| S2 | [SEC — Lithium Argentina AG interim financial statements, nine months ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm) | Statements of financial position, operations and cash flows; Notes 4–7, 13–15 and 20–23 |
| S3 | [SEC — Lithium Argentina AG Q3 2026 MD&A](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm) | Operations and outlook; project performance; liquidity; transactions; “Outstanding Share Data” |
| S4 | [SEC — Lithium Americas (Argentina) 2023/2022 recast financial statements](https://www.sec.gov/Archives/edgar/data/1440972/000095017024034767/laac-ex99_2.htm) | Statements of comprehensive income and cash flows; discontinued operations and acquisition notes |
| S5 | [SEC — predecessor 2022/2021 financial statements](https://www.sec.gov/Archives/edgar/data/1440972/000119312523088471/d440457dex992.htm) | Statements of comprehensive income and cash flows, pp. 2–4 and related notes |
| S6 | [SEC — Cauchari-Olaroz Technical Report Summary](https://www.sec.gov/Archives/edgar/data/1440972/000106299326005797/exhibit99-1.htm) | Mineral tenure and water rights; environmental approvals and monitoring; reserves; capital and operating assumptions |
| S7 | [USGS — Mineral Commodity Summaries 2026](https://pubs.usgs.gov/periodicals/mcs2026/mcs2026.pdf) | Lithium chapter: 2025 world production, country production, consumption, uses and substitution |
| S8 | [Argentina Official Gazette — Law 27,742](https://www.boletinoficial.gob.ar/detalleAviso/primera/310189/20240708?busqueda=1) | RIGI provisions, Article 201 and following |
| S9 | Argentina Ministry of Economy, Resolution 825/2026 | Approval of the Cauchari Stage 2 RIGI application; resolution and annex |
| S10 | [Rio Tinto — Olaroz](https://www.riotinto.com/operations/south-america/olaroz) | Ownership, operating history, product and 42,500-tonne capacity |
| S11 | [Rio Tinto — Fénix](https://www.riotinto.com/en/operations/south-america/fenix) | Operating history, extraction process and expansion |
| S12 | [Eramet — FY 2025 results](https://www.eramet.com/wp-content/uploads/2026/02/2026-18-02-Eramet-PR-FY-2025-EN.pdf) | Argentina/Centenario section: production ramp, capacity and cost target |
| S13 | [SEC — General Motors Schedule 13D/A](https://www.sec.gov/Archives/edgar/data/1440972/000119312526131744/xslSCHEDULE_13D_X02/primary_doc.xml) | Item 5: disposal of all 15,002,245 LAR shares on March 26, 2026 |
| S14 | [Business & Human Rights Resource Centre — Argentina lithium, water and Indigenous communities](https://www.business-humanrights.org/en/latest-news/argentina-lithium-mining-impacts-water-access-and-rights-of-indigenous-communities-incl-company-responses/) | Outside allegations and company responses; used only as an investigation lead |
| S15 | Reddit investor discussions of LAR/LAC | Anecdotal claims concerning cost, delays and parent cash generation; verified or rejected against S1–S3, not used as factual authority |

# Required closing tables

## Baseline

| Line | Latest fiscal year: 2025 | Current YTD: 9M 2026 | Prior-year YTD: 9M 2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue, $m | 0.000 SF | 0.000 SF | 0.000 SF | **0.000 D** |
| Net income attributable to common, $m | (75.449) SF | 23.268 SF | (75.711) SF | **23.530 D** |
| D&A, $m | 0.489 SF | 0.260 SF | 0.262 SF | **0.487 D** |
| PP&E capex, $m | 0.875 SF | 0.000 SF | 0.273 SF | **0.602 D** |
| Working-capital investment/(release), $m | 1.270 D | 0.832 D | 4.980 D | **(2.878) D** |

## Segments

| Segment | Revenue, latest fiscal year | Revenue, prior fiscal year | Filing segment profit measure, latest fiscal year | Filing segment profit measure, prior fiscal year |
|---|---:|---:|---:|---:|
| Cauchari-Olaroz | 0 | 0 | Net loss $(39.766)m | Net loss $(28.232)m |
| Pastos Grandes Basin | 0 | 0 | Net loss $(5.564)m | Net income $4.614m |
| Corporate/unallocated | 0 | 0 | Net loss $(31.550)m | Net income $8.378m |
| Consolidated | **0** | **0** | **Net loss $(76.880)m** | **Net loss $(15.240)m** |

## Moats

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Cauchari mineral tenure and contracted surface access | Cauchari-Olaroz | Cornered resource | Exclusive access to a long-life brine resource; protects production opportunity rather than price | Issued mining claims/concessions plus existing surface and community agreements | Title default or successful challenge, nonpayment/nonperformance, loss of surface access, community-contract lapse, permit loss or reserve depletion | **Structural**; reserve model extends beyond year 10 |
| Existing exploitation approval and North Basin water concession | Cauchari-Olaroz | Regulatory and reimbursement standing | Retained legal right to operate the current project and draw up to the authorized water amount | Issued exploitation authorization and 40-year, 160 L/s water concession | Revocation, failure of periodic environmental update, noncompliance, rule change, proven unacceptable basin impact or concession expiry | **Structural**, but attacked by regulation, water scarcity and community opposition |
| Cauchari Stage 2 RIGI approval | Cauchari-Olaroz | Regulatory and reimbursement standing | Prospective tax, customs, FX and regulatory stability for an eligible expansion | Issued Resolution 825/2026 under the statutory 30-year RIGI regime | Noncompliance, project cessation or end of stabilization period around 2056; does not substitute for EIA/water approval | **Structural** for fiscal status; economic benefit remains execution-dependent |
| Contracted Ganfeng and Bangchak offtake | Cauchari-Olaroz | Switching costs and lock-in | Retained demand for approximately 15,800 tonnes at full capacity, reducing placement risk but providing no demonstrated premium | Signed fixed-volume offtake arrangements and integrated project relationship | Contract expiry, termination, counterparty default or renegotiation; contractual term is undisclosed | **Time-boxed** at an undisclosed event/date |
| Pastos Grandes mineral claims | Pastos Grandes JV | Cornered resource | Prospective exclusive access to the underlying brine resource | Existing mining tenure held by the 33%/67% joint venture | Title default/challenge, community or surface-access failure, permit loss or depletion | **Outcome-dependent** because no producing reserve-backed operation is established |
| Pastos Grandes Stage 1 environmental declaration | Pastos Grandes JV | Regulatory and reimbursement standing | Prospective right to develop the authorized Stage 1 scope | Issued Stage 1 environmental declaration | Permit expiry/revocation, noncompliance, rule change or failure to obtain complementary water/construction approvals | **Outcome-dependent** |

## Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Q3 2026 cash cost of $5,801/t | Product/process merit not shown to be unmatchable; Eramet’s at-capacity target overlaps it | Unit economics and later operating assumptions |
| Technical- or battery-grade product claims | Product merit; achieved battery-grade yield and premium are not established | Realized-price and execution analysis |
| 40,000-tonne installed capacity and current production | Result mistaken for cause | Volume baseline; underlying tenure and permits are classified separately |
| Mineral-resource and reserve size | Result of exploration plus tenure, not independently a barrier | Mine life, depletion and capital planning |
| Stage 2 85,000-tonne concept | Contingent/unproven; EIA, water, funding and execution remain incomplete | Later outcome definitions and capital requirements |
| Pastos Grandes 150,000-tonne concept and DLE plan | Contingent/unproven; no final feasibility, reserve, RIGI decision, funding or FID | Later outcome probabilities, not baseline value |
| Ganfeng partnership, expertise and funding | Support competitors can also obtain; creates counterparty concentration | Funding capacity, governance and execution risk |
| Lithium-demand growth and Argentina’s resource base | Market opportunity attracts entrants | Industry demand and price assumptions |
| Market share, production growth and project cash generation | Results mistaken for causes | Operating evidence and cash-flow normalization |
| Brownfield expansion opportunity | Existing infrastructure can lower incremental capex, but comparable expansions and new entrants exist | Expansion economics and execution |
| Operational learning/management expertise | Capability claim without peer evidence of persistently superior yield, quality or cost | Execution assessment |
| Parent liquidity | Cushion; buys time but prevents no rival action | Excess-cash adjustment and refinancing risk |
| Recurring offtake/equity income | Cushion/result; depends on project performance and contract terms | Cash-conversion analysis |
| RIGI application for Pastos Grandes | Contingent and not yet approved | Later development outcome |
| Brand, network effect, proprietary data, protected process IP and counter-positioning | No present evidence of a protected mechanism producing price, cost or retention advantage | Nowhere unless later evidence establishes a barrier |
| Global efficient scale | Rejected: global supply is fragmented and material new Argentine capacity is entering | Industry structure and price risk |

## Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| What realized-price discount or premium will Cauchari receive by product grade? | Q3 realized price was $17,580/t, but the current battery-grade yield and sales mix are not disclosed; filings acknowledge purification limitations. S1–S3 | Quarterly grade mix, customer qualification, pricing formula and realized benchmark reconciliation |
| What is sustainable through-cycle cash cost and sustaining capex? | Q3 cost fell to $5,801/t, while project gross margins moved from 3.3% in 9M 2025 to 61.7% in 9M 2026. S2–S3 | Four to eight quarters of stable cost, recovery, reagent/energy, FX and sustaining-capex disclosure |
| How much project cash can reach LAR after debt service and expansion funding? | Minera Exar distributed $200m in 9M 2026, but LAR receipts are structured through shareholder-loan principal and interest; project debt was $357.6m. S2–S3 | Audited cash waterfall, Exar Capital loan schedule, dividend restrictions, debt covenants and board-approved capital plan |
| Can Cauchari Stage 2 obtain water and environmental authorization and perform at planned economics? | RIGI is approved, but expansion EIA and South Basin water rights remain pending; DLE and expansion costs are not demonstrated commercially at this project. S3, S6, S9 | Approved EIA and water concession, final feasibility/FID, vendor guarantees, commercial recovery/yield results and committed funding |
| What is the economic value and funding burden of LAR’s 33% Pastos Grandes JV interest? | Net contributed carrying assets were about $531.1m; LAR has 33%, but no final reserve-backed feasibility or funding plan is available. S2–S3 | Audited opening JV balance sheet, ownership waterfall, feasibility/reserve report, RIGI decision, FID and financing/offtake agreements |
| Are basin water and community impacts adequately controlled? | Company monitoring found no significant adverse impact; outside groups allege water-cycle and Indigenous-consultation risks. S6, S14 | Regulator-reviewed basin model, independent monitoring series, permit decisions, grievance resolution and renewed community agreements |
| How long do the Ganfeng and Bangchak offtakes last, and what bargaining protections exist? | Fixed volumes and market pricing are disclosed, but expiry, renewal and exact pricing formulas are not. S1 | Contracts or specific disclosure of term, benchmark adjustment, quality deductions, termination and renewal |
| How will the January 2027 notes and GFL conversion option be settled? | $58.75m old notes remain due January 2027; $180m GFL note matures in 2032 and could add 14.4m shares. S2–S3 | Actual January settlement and future conversion/refinancing notices |
| Will 2026 production finish within 35,000–40,000-tonne guidance? | Nine-month production was 28,490 tonnes and guidance was maintained. S3 | Q4 production release and audited FY 2026 results |
| Does the plant consistently produce battery-grade material at scale? | Project design language refers to battery-grade output, but risk disclosures and ramp decisions show current purification capability is unresolved. S1, S3 | Independent product certification, customer acceptance, grade-specific volume and yield disclosures |