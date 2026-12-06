# AVGO research

**Valuation date:** November 24, 2026, read from the local shell.  
**Company/security:** Broadcom Inc., Delaware; common stock, $0.001 par value; ticker **AVGO**; Nasdaq Global Select Market. There is no Section 12(g) security. ([2025 Form 10-K, cover and Item 5](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf))

Fiscal 2026 ended November 1, 2026, but Broadcom will not report it until December 9. The latest filed financial statements therefore end August 2, 2026. TTM below means fiscal 2025 plus the first nine months of fiscal 2026 less the first nine months of fiscal 2025—not the unreported fiscal 2026 year.

Amounts are USD millions unless stated otherwise. **S** means sourced, **D** derived, and **J** judgment.

## Conclusions that matter for the next stages

Broadcom is now two economically different businesses:

- A semiconductor and increasingly complete AI-infrastructure business that sells custom accelerators, Ethernet networking, connectivity, storage, wireless, broadband and industrial products.
- A highly profitable infrastructure-software portfolio led by VMware Cloud Foundation, with mainframe, cybersecurity, enterprise software and FC SAN businesses.

The TTM revenue and margin acceleration is real in the filed accounts, but its quality cannot be read from the headline alone. TTM revenue was $89.1 billion and GAAP operating income $42.8 billion, while operating working-capital investment reached $11.0 billion. AI customers and distributors have become exceptionally concentrated, Broadcom has assumed potentially enormous off-balance-sheet risk to finance customers’ AI deployments, and software revenue increasingly includes large upfront license recognition.

The clearest present barriers are custom-silicon design integration, accumulated networking/process know-how, and migration costs around mission-critical software. They are counterbalanced by hyperscalers’ bargaining power and internal design resources, rapid product cycles, common reliance on TSMC, customer resistance to VMware commercial changes, and competition from NVIDIA, Marvell, Nutanix and public-cloud alternatives.

## Financial baseline and calculation method

The reproducible calculation is in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261124T202025Z-1389/workings/01-research-baseline.ps1). It uses `[decimal]` arithmetic and begins with a known `1 + 2 = 3` check.

TTM calculations from the [2025 Form 10-K, statements of operations and cash flows, pp. 49–51](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf) and [Q3 2026 Form 10-Q, pp. 3–5](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm) are:

- Revenue: $63,887 + $71,089 − $45,872 = **$89,104 D**.
- Operating income: $25,484 + $35,306 − $17,976 = **$42,814 D**.
- Net income: $23,126 + $29,747 − $14,608 = **$38,265 D**.
- D&A: ($8,201 amortization + $574 depreciation) + ($6,047 + $484) − ($6,116 + $426) = **$8,764 D**. Amortization includes intangible and right-of-use assets.
- Capex: $623 + $1,013 − $386 = **$1,250 D**.
- SBC: $7,568 + $6,287 − $5,373 = **$8,482 D**.
- R&D expense: $10,977 + $8,855 − $7,996 = **$11,836 D**.
- Operating cash flow: $27,537 + $32,950 − $19,834 = **$40,653 D**; less capex gives **$39,403 D**.
- Cash acquisitions: zero in all three constituent periods, hence **zero TTM D**.

“Working-capital investment” is defined consistently as the negative of the cash-flow-statement changes in receivables, inventory, payables, employee compensation and other current assets/current liabilities, net of acquisitions:

- FY2025 cash effect: −$2,717 − $510 − $118 + $300 − $1,837 = −$4,882; investment **$4,882 D**.
- Nine months 2026 cash effect: **−$9,996**.
- Nine months 2025 cash effect: **−$3,860**.
- TTM investment: $4,882 + $9,996 − $3,860 = **$11,018 D**.

This definition excludes long-term operating balances. Including those adds $287 million of TTM investment, producing a total operating-balance-sheet cash investment of **$11,305 D**. The unusually large current investment arose primarily from receivables and inventory, partly offset by payables.

No separately identifiable cash line for internally capitalized software or GAAP-capitalized R&D was disclosed. Broadcom expenses R&D; the “capitalized research and development” balance in its tax note is a deferred-tax item, not evidence of book capitalization. Purchased intangibles predominantly arise through business combinations.

### Comparability and normalization

| Item | Evidence and amount | Treatment for later modeling |
|---|---|---|
| Acquisition-related intangible amortization | $7,994 TTM D; $8,062 FY2025 S, $9,267 FY2024 S, $3,247 FY2023 S. ([10-K Note 13, pp. 84–85](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf); [10-Q Note 9, pp. 19–20](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm)) | A mechanical noncash add-back is possible, but acquisitions are central to Broadcom’s strategy; an add-back should be paired with modeled replacement acquisition/reinvestment costs. |
| Restructuring and other charges | $466 TTM D; $667 FY2025 S, $1,787 FY2024 S and $248 FY2023 S. | Program-specific charges may be removed from a normalized year, but repeated acquisition integration makes a zero long-run assumption aggressive. |
| Acquisition-related costs | $14 TTM D; $216, $549 and $252 in FY2025–2023 S. | Reasonable transaction-specific add-back, subject to the same recurring-acquisition caveat. |
| SBC | $8,482 TTM D and $18,221 unrecognized at August 2, 2026 over a 2.9-year weighted period S. ([10-Q Note 7, pp. 17–18](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm)) | Recurring economic compensation and dilution—not a one-off. FY2024 cash-flow-statement SBC of $5,741 includes discontinued operations; continuing-operations SBC was $5,670. |
| Debt extinguishment | $181 TTM D from $138 FY2025 + $161 nine months 2026 − $118 nine months 2025. | Financing-specific normalization candidate. |
| Excise-tax reversal | Nine-month 2026 other income included a $315 gain when acquisition share purchases were exempted from excise tax. ([10-Q MD&A, p. 29](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm)) | Remove from normalized operating/recurring earnings. |
| Income tax volatility | FY2025 effective tax rate was negative 1.7%, primarily statute expirations/audit settlements and excess SBC tax benefits, partly offset by a $1,321 CAMT-credit valuation allowance. FY2024 was 37.8%, including a nonrecurring intra-group IP transfer; FY2023 was 6.7%. ([10-K Note 12, pp. 81–83](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf)) | Do not extrapolate any of the three reported rates directly. Later modeling needs a jurisdictional cash-tax rate and explicit incentive expirations. |
| Discontinued operations | FY2024 contains a $273 after-tax loss from the divested VMware EUC business. | Remove from continuing normalized earnings. |
| VMware transaction | VMware acquired November 22, 2023 for $30,788 cash plus 544 million Broadcom shares valued at $53,398 million; $8,250 million of VMware notes were assumed. The EUC business was sold in July 2024. ([10-K Item 7, pp. 33–34](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf)) | FY2023 has no VMware; FY2024 contains about eleven months and was a 53-week year; FY2025 is the first full 52-week year. Historical growth is not organic growth. |
| Upfront software licenses | Broadcom classified $7,800 of upfront license revenue as products in FY2025 and $7,184 in the first nine months of FY2026. The related costs were immaterial. ([10-K Note 3, pp. 57–58](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf); [10-Q pp. 9 and 27](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm)) | Not automatically a one-off, but it pulls revenue forward and makes product/service mix and quarter-to-quarter software growth poor proxies for underlying usage or renewal economics. |

## Balance sheet, debt and dilution

At August 2, 2026, Broadcom had **$23,975 million cash**, **$61,079 million debt principal**, and a **$59,419 million carrying value**. Net debt using carrying value was therefore **$35,444 million D**. It also had an undrawn $7.5 billion revolving facility and no commercial paper outstanding. All debt covenants were met. ([10-Q balance sheet and Note 6, pp. 2 and 14–17](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm))

The latest filed principal maturity schedule was:

| Fiscal maturity | Principal |
|---|---:|
| Remainder of FY2026 | $2,252 S |
| FY2027 | — S |
| FY2028 | $5,127 S |
| FY2029 | $2,405 S |
| FY2030 | $6,406 S |
| Thereafter | $44,889 S |
| **Total** | **$61,079 S** |

The “remainder of FY2026” has elapsed by the valuation date, but neither repayment nor refinancing has yet appeared in a post-year-end 10-K. It should not be assumed resolved without the December filing.

There were **4,773.630 million actual shares outstanding on August 28, 2026** and **4,887 million diluted weighted-average shares in Q3**; the difference was 121 million treasury-method dilutive shares during the quarter. Broadcom also reported 165 million outstanding RSUs at August 2. I use **4,887 million J** as the best filed current diluted denominator, but it is not a literal November 24 count and is share-price dependent. ([10-Q cover and Notes 5 and 7, pp. 13–18](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm))

## Off-balance-sheet and committed AI financing risk

This is now material enough to treat separately from ordinary debt.

As of August 2, Broadcom disclosed **$126.821 billion of purchase commitments**, including $52.674 billion in FY2027 and $72.952 billion in FY2028. It described these as enforceable commitments primarily for inventory. A financing partner had assumed certain AI-rack purchase and lease agreements, while Broadcom backstopped the customer’s five-year lease obligations. The filed August maximum potential liability was approximately **$29 billion**, and no amount had been paid. ([Q3 10-Q Note 10, pp. 20–21](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm))

On October 26, after the quarter, Broadcom entered another/modified financing arrangement in which an SPV took a portion of AI-rack purchase and customer lease agreements. Broadcom’s liability is the shortfall between 72.5% of outstanding lease amounts and realized rack value, with a disclosed maximum of approximately **$43 billion** after deployment. Broadcom judges occurrence low probability, but the amount is a contingent liability rather than debt included above. ([Broadcom Form 8-K, Item 2.03, filed October 27, 2026](https://www.sec.gov/Archives/edgar/data/1730168/000119312526434271/d148323d8k.htm))

The filing does not reconcile whether the $43 billion October maximum is additive to, replaces, or overlaps the August $29 billion maximum, nor does it update the $126.8 billion purchase-commitment schedule. The related announcement identified Anthropic as the October customer and said the $63 billion SPV transaction would begin deliveries in calendar 2027. ([Broadcom, “$63 Billion Financing Structure,” October 26, 2026](https://investors.broadcom.com/news-releases/news-release-details/bank-america-blackstone-citi-and-morgan-stanley-announce))

## How the business earns money

### Semiconductor solutions

Products span five end markets:

- **Networking connectivity:** custom XPUs/ASICs, Ethernet switching and routing, NICs, PHYs, optical components and, increasingly, complete racks or systems. Revenue depends on design wins, customer deployment schedules, cluster size, product mix and the timing of large orders.
- **Wireless connectivity:** FBAR filters and RF modules, Wi-Fi/Bluetooth chips, touch controllers and charging ASICs. Revenue follows device platform wins, launches and production volumes.
- **Servers and storage:** PCIe switches, SAS/RAID, Fibre Channel, HDD/SSD controllers and preamplifiers.
- **Broadband:** set-top-box and broadband-access SoCs.
- **Industrial:** factory automation, renewable-energy, automotive, medical, defense and aerospace components.

Broadcom does not disclose shipment units, ASPs, per-XPU economics, rack bill of materials or revenue by these five end markets. Price, unit volume and mix therefore cannot be separated. Management attributes the FY2025 and 2026 acceleration mainly to custom AI accelerators and AI networking. ([2025 10-K Item 1, pp. 3–5](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf); [Q3 10-Q MD&A, pp. 27–29](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm))

FY2025 AI semiconductor revenue was **$20.2 billion**, up 65% and equal to 55% of semiconductor revenue. In Q3 2026 alone, company-reported AI semiconductor revenue was **$16.7 billion**, up 221% year over year. These are management-defined subsets, not separately audited reportable segments. ([2026 proxy, pp. 1–3](https://investors.broadcom.com/node/63961/html); [Broadcom Q3 2026 results](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial))

Broadcom outsources most wafer fabrication, including to TSMC, and most assembly/test to TSMC, ASE, Foxconn, Amkor and Siliconware. It retains internal fabrication for proprietary FBAR filters and III-V optical devices. This gives an asset-light model but leaves substantial supplier, advanced-node, packaging and geopolitical dependence. ([10-K Item 1, pp. 7–8](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf))

### Infrastructure software

The portfolios are:

- VMware private cloud, led by VMware Cloud Foundation, vSphere, telco cloud, private AI, security, recovery, load balancing and Tanzu.
- Mainframe AIOps, databases, DevOps, security and foundational software.
- Symantec and Carbon Black cybersecurity.
- Enterprise AIOps, automation, network observability, DevOps and value-stream management.
- FC SAN hardware and management software.

Revenue comes from licenses, subscriptions, support and professional services. Broadcom sells directly and through resellers, distributors, hyperscalers, OEMs and cloud-service partners. The company is emphasizing enterprise-wide licenses and VCF bundles.

By Q3 2026, the majority of new software contracts no longer had termination-for-convenience provisions. This permits substantial upfront license recognition when the contract is enforceable, explaining part of software growth and its very high segment operating margin. ([10-K Item 1, pp. 5–7](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf); [10-Q MD&A, pp. 27–29](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm))

### Unit economics available from disclosure

There is no customer-level profitability. The closest usable unit is the reportable segment:

| TTM unit | Revenue D | Segment operating income D | Direct and allocated segment costs D | Operating margin D |
|---|---:|---:|---:|---:|
| Semiconductor solutions | $59,435 | $36,057 | $23,378 | 60.7% |
| Infrastructure software | $29,669 | $23,713 | $5,956 | 79.9% |
| Unallocated expenses | — | $(16,956) | $16,956 | — |
| **Consolidated** | **$89,104** | **$42,814** | **$46,290** | **48.0%** |

Segment operating income excludes SBC, acquisition-intangible amortization, restructuring and acquisition costs. The TTM unallocated total reconciles almost exactly to $8,482 SBC, $7,994 acquisition-intangible amortization, $466 restructuring and $14 acquisition costs. Segment margins should not be treated as shareholder-level margins.

## Customers, concentration and bargaining power

In FY2025, distributors represented 48% of revenue and the top five end customers approximately 40%. One semiconductor customer represented 32% of consolidated revenue and 44% of accounts receivable. In the first nine months of FY2026:

- Distributors represented 56% of total revenue.
- Direct sales to one semiconductor distributor were 46% of total revenue.
- The top five end customers represented approximately 50% of revenue.
- In Q3 alone, the same distributor represented 50% of total revenue and the top five end customers approximately 55%.

Broadcom does not identify the distributor or reconcile distributor concentration to the underlying end customers. This is both evidence of deep platform integration and a serious bargaining-power and deployment-timing risk. ([10-K Item 1 and Note 13, pp. 7 and 84–85](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf); [10-Q MD&A, p. 27](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm))

Software customers are large enterprises and government agencies across finance, telecommunications, transportation, manufacturing, retail, education and health care. Broadcom says most Fortune 500 companies use its infrastructure/security solutions, but it provides no customer count, VCF seat/workload data, renewal rate, ARR or churn.

## Industry and competitive position

WSTS reported **$795.6 billion of global semiconductor sales in calendar 2025, up 26.2%**, driven particularly by computer/data-center and AI demand. It subsequently reported **$702 billion in first-half 2026 sales, up 102% year over year**, with memory accounting for much of the extraordinary increase. These totals are broad industry context, not Broadcom’s addressable market: Broadcom does not sell commodity memory, and its semiconductor segment includes modules, racks and IP licensing. ([WSTS, “Global Semiconductor Market grows 26% in 2025 to $796B”](https://www.wsts.org/76/103/Global-Semiconductor-Market-grows-26-in-2025-to-796B); [WSTS Q2 2026 update](https://www.wsts.org/76/Global-Semiconductor-Market-records-exceptional-growth-in-Q2-2026))

Broadcom’s FY2025 semiconductor revenue was about 4.6% of that global calendar-year total D, but this is not a valid market-share estimate because definitions and periods differ.

The relevant competitive sets include:

- NVIDIA’s GPUs, NVLink, InfiniBand and Ethernet networking; NVIDIA also permits hyperscalers/custom-ASIC designers to integrate custom processors into its platform.
- Marvell and other custom-ASIC, SerDes, optical-interconnect and networking vendors.
- Hyperscalers’ own hardware-design teams, which can be Broadcom customers and potential competitors.
- VMware alternatives including Nutanix, Microsoft, Red Hat and public clouds such as AWS, Azure, Google Cloud and Oracle Cloud.

NVIDIA identifies Broadcom among its networking competitors, while Marvell identifies Broadcom as a direct competitor across custom silicon and networking. Nutanix reports that Broadcom’s post-acquisition changes to VMware pricing, licensing, support and partner programs have caused customers to evaluate alternatives, although migration cost and risk can keep them captive. ([NVIDIA FY2026 10-K, Item 1 “Competition”](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm); [Marvell FY2026 10-K, Item 1](https://www.sec.gov/Archives/edgar/data/1835632/000183563226000011/mrvl-20260131.htm); [Nutanix FY2026 10-K, Item 1 and risk factors](https://www.sec.gov/Archives/edgar/data/1618732/000119312526394793/ntnx-20260731.htm))

No defensible, non-overlapping primary-source market denominator was found for Broadcom’s combined private-cloud, mainframe, cybersecurity, enterprise and FC SAN software portfolios. Broadcom’s $27.0 billion FY2025 software revenue and 26% reported growth are therefore more reliable than a synthetic third-party “infrastructure software market” estimate.

## Management, capital allocation and incentives

Hock Tan has been CEO since March 2006. Charlie Kawwas runs Semiconductor Solutions, Mark Brazeal is Chief Legal and Corporate Affairs Officer, and Amie Thuener became CFO on June 12, 2026 after serving as Alphabet’s controller and chief accounting officer. ([10-K Item 1, pp. 10–11](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf); [Broadcom CFO transition announcement and related 8-K](https://investors.broadcom.com/news-releases/news-release-details/broadcom-announces-planned-chief-financial-officer-transition))

Broadcom’s stated operating model combines concentrated R&D investment, disciplined operating costs and large acquisitions. VMware is the latest example. Capital allocation also includes dividends, repurchases and debt reduction: during the first nine months of 2026, Broadcom repurchased $8.45 billion of stock and repaid/repurchased $10.54 billion of senior notes while issuing $4.5 billion of new notes.

The board has a separate independent chair and seven of eight 2026 nominees were independent. It says it maintains both long-term and contingency CEO succession plans. However, filings explicitly identify dependence on Tan as a risk. ([2026 proxy, pp. 2–10](https://investors.broadcom.com/node/63961/html); [Q3 10-Q risk factors, pp. 32–49](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm))

Management compensation is heavily equity- and performance-based: the proxy says 96% of CEO target compensation and 95% of other named executives’ average target compensation was variable. Tan’s 2025 PSU award, intended to cover fiscal 2028–2030, pays nothing at or below $60 billion of four-quarter AI revenue, 100% at $90 billion and 300% at $120 billion, subject to service requirements. This strongly aligns management with AI revenue growth and share value, but the metric does not directly penalize weak margins, working-capital absorption, customer credit support or poor returns on the AI financing commitments. ([2026 proxy, pp. 27–48, especially pp. 41–42](https://investors.broadcom.com/node/63961/html))

The 2026 say-on-pay vote passed, but 1.233 billion shares voted against versus 2.434 billion for, material dissent that should not be ignored. ([Broadcom April 21, 2026 Form 8-K, Item 5.07](https://investors.broadcom.com/static-files/f8162009-1562-4785-8d99-878ebbedd87f))

## Regulation, tax and legal exposure

- China/Hong Kong delivery locations represented 17% of FY2025 revenue and 20% of FY2024 revenue. These locations do not necessarily identify the ultimate end customer. Export controls, restricted-entity rules and China–Taiwan tensions can affect customers, TSMC supply and sales simultaneously.
- Broadcom has been or may be involved in regulatory investigations in Korea, Japan and the EU concerning contracting and business practices. Adverse outcomes could require changes in contracting, product sales, fines or disgorgement.
- The company reported no individually or collectively material probable litigation loss and no material related accrual at August 2, 2026. This is management’s assessment, not proof that exposures are zero.
- Singapore tax incentives expire through November 2030 and a Malaysian tax holiday expires in 2028. These incentives reduced tax provisions by $2.709 billion in FY2025, $2.261 billion in FY2024 and $2.104 billion in FY2023 before indirect tax effects.
- Broadcom states that global minimum-tax rules have already materially increased and may further increase its effective and cash tax rates.

([2025 10-K Items 1/1A and Notes 12–14, pp. 9, 12–28 and 81–87](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf); [Q3 10-Q risk factors and Note 10](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm))

## Moat assessment

The strongest moat evidence is not Broadcom’s size by itself. It is the combination of reusable custom-silicon/networking IP, engineering embedded in customer road maps, proprietary specialty processes, and software migration costs. The principal counterevidence is equally concrete: very large customers possess internal design resources and bargaining power, major suppliers are shared with competitors, each semiconductor generation must be re-won, and competitors report customers actively evaluating VMware alternatives.

Patents, R&D spending, market share, financing capacity and a broad product range are supporting inputs, not standalone moats. The AI XPV financing platform is not counted as a moat: capital availability may help close sales, but financial institutions and competitors can structure similar vehicles, while Broadcom retains potentially material residual-value and customer-credit exposure.

## Primary-source register

All sources retrieved November 24, 2026.

1. **SEC — [Broadcom Inc. 2025 Annual Report on Form 10-K](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085733/d46845dars.pdf), filed December 18, 2025.** Locations used: cover; Item 1 pp. 3–11; Item 1A pp. 12–28; Item 7 pp. 33–44; financial statements pp. 48–51; Notes 3, 7, 10, 12–15 pp. 57–88.
2. **SEC — [Broadcom Inc. Form 10-Q for the quarter ended August 2, 2026](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm), filed September 10, 2026.** Locations used: cover; financial statements pp. 2–5; Notes 5–10 pp. 13–21; MD&A pp. 23–31; risk factors pp. 32–49.
3. **SEC — [Broadcom Inc. Form 8-K](https://www.sec.gov/Archives/edgar/data/1730168/000119312526434271/d148323d8k.htm), filed October 27, 2026.** Location: Item 2.03, off-balance-sheet AI-rack backstop.
4. **Broadcom/SEC — [2026 definitive proxy statement](https://investors.broadcom.com/node/63961/html), filed March 2, 2026.** Locations: pp. 2–10 governance; pp. 27–48 compensation; particularly pp. 41–42 AI-revenue PSU.
5. **Broadcom — [Third Quarter Fiscal 2026 Results](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial), September 2, 2026.** Location: headline financial results and CEO/CFO discussion of AI semiconductor revenue.
6. **WSTS — [2025 semiconductor market results](https://www.wsts.org/76/103/Global-Semiconductor-Market-grows-26-in-2025-to-796B), March 2026; [Q2/first-half 2026 market update](https://www.wsts.org/76/Global-Semiconductor-Market-records-exceptional-growth-in-Q2-2026), August 2026.**
7. **SEC — [NVIDIA FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), Item 1 “Competition”; [Marvell FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1835632/000183563226000011/mrvl-20260131.htm), Item 1 products and competition; [Nutanix FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1618732/000119312526394793/ntnx-20260731.htm), Item 1 competition and VMware-related risk factors.**

## Required ending tables

### Baseline

| Line | Trailing twelve months | Latest fiscal year: 2025 | Prior fiscal year: 2024 | Two fiscal years ago: 2023 |
|---|---:|---:|---:|---:|
| Revenue | $89,104 D | $63,887 S | $51,574 S | $35,819 S |
| Operating income | 42,814 D | 25,484 S | 13,463 S | 16,207 S |
| Net income | 38,265 D | 23,126 S | 5,895 S | 14,082 S |
| D&A, including intangible and ROU amortization | 8,764 D | 8,775 D | 10,010 D | 3,835 D |
| Capex | 1,250 D | 623 S | 548 S | 452 S |
| Working-capital investment, current accounts | 11,018 D | 4,882 D | 2,647 D | 858 D |
| SBC | 8,482 D | 7,568 S | 5,741 S | 2,171 S |
| R&D expensed | 11,836 D | 10,977 S | 9,310 S | 5,253 S |
| Cash acquisitions, net of cash acquired | — D | — S | 25,978 S | 53 S |
| Separately purchased intangibles / capitalized software or book R&D | Not separately disclosed | Not separately disclosed | Not separately disclosed outside acquisitions | Not separately disclosed outside acquisitions |
| Cash from operations | 40,653 D | 27,537 S | 19,962 S | 18,085 S |
| Cash from operations less capex | 39,403 D | 26,914 D | 19,414 D | 17,633 D |
| Acquisition-intangible amortization | 7,994 D | 8,062 S | 9,267 S | 3,247 S |
| Restructuring and other charges | 466 D | 667 S | 1,787 S | 248 S |
| Acquisition-related costs | 14 D | 216 S | 549 S | 252 S |

### Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Semiconductor solutions | Custom AI accelerators/ASICs, Ethernet switches and routing, NICs, optics, wireless/RF, server/storage, broadband and industrial products; earns from product/rack shipments, design wins and IP licensing. Unit, ASP and product-line revenue are not disclosed. | $36,858 S | $30,096 S | $21,232 S |
| Infrastructure software | VCF/private cloud, mainframe, cybersecurity, enterprise software and FC SAN; earns through upfront and term licenses, subscriptions, support, professional services and related products. | 27,029 S | 21,478 S | 20,765 S |
| Unallocated costs | SBC, acquisition-intangible amortization, restructuring and acquisition-related costs excluded from segment measures. | — | — | (16,513) S |
| **Consolidated** | — | **$63,887 S** | **$51,574 S** | **$25,484 S** |

### Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| Custom-silicon co-development and design-in | Semiconductor | Customer captivity | Protects multi-generation program revenue and makes replacement during deployment expensive and risky. | Years of collaboration, customer-specific silicon/system knowledge, qualification and integration. Counterevidence: customers are highly concentrated, exert pricing power and possess internal chip-design teams. | Customer brings implementation in-house, changes architecture/vendor, or Broadcom misses a generation, cost or deployment target. | Outcome-dependent |
| Mission-critical mainframe installed base | Infrastructure software | Customer captivity | Supports renewals and pricing because failure or migration can disrupt critical workloads. | Decades of workflow, security, data and operational integration plus scarce customer migration resources. Counterevidence: modernization and open-source/cloud tools reduce dependence at the margin. | Workloads leave the mainframe or a compatible competitor removes migration risk and cost. | Structural |
| VMware/VCF migration and ecosystem costs | Infrastructure software | Customer captivity | Protects contract renewal and cross-selling across compute, storage, networking, management and security. | Application certification, operational knowledge, installed tools and workload-migration cost. Counterevidence: Nutanix reports Broadcom’s licensing and partner changes are prompting customers to evaluate alternatives. | Alternatives become operationally simpler/cheaper and customers complete migrations, or public cloud absorbs the workloads. | Outcome-dependent |
| Reusable platform IP and engineering scale | Semiconductor | Cost and scale | Spreads SerDes, switching, packaging, optics and implementation work over multiple customers/products, supporting time-to-market and margins. | Cumulative platform investment, many reusable IP blocks and ability to fund advanced-node development. Counterevidence: TSMC and packaging resources are shared with well-funded rivals; size alone does not ensure design wins. | Rivals/customers match the reusable platform or architecture shifts make the IP obsolete. | Structural |
| FBAR, III-V optics, Ethernet and ASIC implementation know-how | Semiconductor | Scarce resources and know-how | Protects specialized performance, product qualification and selected high-margin niches. | Proprietary processes, internal specialty fabs, trade secrets, engineering talent and approximately 19,000 patents. Counterevidence: no single patent is material and each technology must keep pace with rapid standards and process changes. | Talent loss, process-performance reversal, patent expiry/workaround, or a superior technical standard. | Structural at portfolio level; time-boxed for individual products |
| Broad complementary Ethernet/AI infrastructure portfolio | Semiconductor | Strategic position | Lets Broadcom sell custom accelerators with switching, NICs, PHYs, optics and racks, increasing content and integration relevance. | Interoperable, standards-based components across scale-up, scale-out and scale-across networks plus hyperscaler relationships. Counterevidence: NVIDIA’s integrated proprietary ecosystem and customer-owned designs are powerful alternatives. | Ethernet loses workload relevance, an integrated rival wins the platform, or customer financing/deployment plans contract. | Outcome-dependent |
| Patent, copyright and trade-secret portfolio | Whole company | Legal and regulatory position | Limits direct copying and protects software source code, specialty processes and licensing revenue. | Roughly 19,000 issued patents, 2,170 pending applications, copyrights, trade secrets and contracts. No single patent or related group is material. | Expiry through 2044, invalidation, successful workaround, leakage or failure to enforce. | Time-boxed for individual rights; outcome-dependent as a portfolio |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| What were actual Q4 and full-year FY2026 revenue, margins, cash flow and working-capital movements? | Fiscal 2026 ended November 1, but latest filed statements stop August 2; Q3 receivables and inventory produced a large cash investment. | December 9 earnings release and FY2026 10-K, including Q4 cash flow and balance sheet. |
| Does the October $43 billion backstop replace, overlap with or add to the August $29 billion backstop? | Both relate to SPV-financed AI racks and customer leases, but the October 8-K does not reconcile them. | FY2026 10-K commitment note, SPV documentation or an explicit company reconciliation. |
| How did the October financing change the $126.8 billion purchase commitments? | August commitments were concentrated in FY2027–2028; October financial partners assumed only “a portion” of purchase/lease agreements. | Updated contractual-commitment schedule and explanation of which inventory obligations remain with Broadcom. |
| What are AI accelerator and rack unit volumes, ASPs, gross margins and customer-level returns? | Broadcom discloses AI revenue and segment profit only; the top distributor and top five customers dominate revenue. | Units, customer/program revenue, rack bill of materials, gross margin and cash-collection disclosures. |
| How concentrated is AI revenue among Anthropic, OpenAI and other hyperscalers, and what credit exposure remains? | Public announcements identify Anthropic and OpenAI; filings do not reconcile them to the distributor concentration or segment receivables. | End-customer concentration, receivable aging, contract funding and backstop utilization by customer. |
| How durable is VCF growth after upfront recognition? | $7.184 billion of upfront licenses were recognized in nine months 2026; most new contracts no longer allow termination for convenience. | ARR, annual contract value, renewal/churn, customer/workload counts, remaining performance obligations and cash collections by cohort. |
| How much VMware business is being lost to alternatives versus retained through migration costs? | Nutanix reports increased customer evaluations; Broadcom reports strong VCF demand and very high segment margins. | Independent workload-share data, renewal cohorts, migrations and competitive win/loss disclosures. |
| What portion of semiconductor growth came from price, units, mix and complete racks? | Broadcom attributes growth to AI accelerators/networking but discloses none of these components. | Shipment, ASP, product-mix and systems-versus-chip revenue data. |
| What supplier capacity and prepayment obligations support the AI commitments? | Broadcom depends heavily on TSMC and other Asian manufacturers; inventory and purchase commitments rose sharply. | Foundry/packaging/HBM capacity contracts, cancellation terms, supplier prepayments and inventory ownership details. |
| What is a sustainable cash-tax rate? | Reported rates ranged from negative 1.7% to 37.8%; global minimum tax is increasing cost and Malaysia/Singapore incentives expire in 2028/through 2030. | FY2026 tax reconciliation, Pillar Two cash taxes and a jurisdictional long-run tax bridge. |
| What is current net debt after the elapsed FY2026 maturities? | August net debt was $35.444 billion D and $2.252 billion principal was scheduled before fiscal year-end. | FY2026 year-end balance sheet and debt note. |
| What is the correct current diluted share denominator? | 4.774 billion actual shares at August 28, 4.887 billion Q3 diluted average, 165 million RSUs outstanding and $18.221 billion unrecognized SBC. | Year-end actual shares, treasury-method dilution and award-level vesting/market-condition data. |
| Who succeeds Hock Tan and how dependent is execution on him? | Board says it has long-term and contingency plans but does not name candidates; the filing explicitly identifies Tan dependence as a risk. | Named succession bench, division-level decision authority and transition milestones. |
| What are Broadcom’s market shares in custom AI silicon, Ethernet AI networking, VCF/private cloud, mainframe and security? | The company discloses revenue but no reliable niche market denominators or shipment shares. | Consistent primary shipment/revenue data by niche and product generation. |