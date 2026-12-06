# AMD research

**Valuation date:** November 24, 2026, taken from the shell at `2026-11-24T14:30:57-06:00`.

**Evidence notation:** **[S]** directly sourced; **[D]** derived from sourced inputs; **[J]** judgment. Dollar figures are USD millions unless stated otherwise. Every linked source was retrieved November 24, 2026.

The trailing period is the twelve months ended September 26, 2026, calculated as FY2025 plus nine months 2026 less nine months 2025. The reproducible decimal-arithmetic bridge is in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/AMD/AMD-20261124T202023Z-c198/workings/01-research-baseline.ps1).

## Corporate and security baseline

Advanced Micro Devices, Inc. is a Delaware corporation. Ticker AMD denotes its only listed class: common stock, $0.01 par value, traded on the Nasdaq Global Select Market. [AMD Form 10-Q for the quarter ended September 26, 2026, cover page](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

FY2025 ended December 27, 2025; FY2024 ended December 28, 2024; and FY2023 ended December 30, 2023. Annual financial figures come from AMD’s audited statements and segment note. [AMD 2025 Form 10-K, Part II, Item 8, pp. 61–70](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm). Interim and TTM inputs come from the latest 10-Q. [AMD Q3 2026 Form 10-Q, Part I, Item 1, pp. 3–24](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

### Earnings, cash flow and reinvestment

TTM revenue was **$45.436 billion [D]**, operating income **$8.050 billion [D]**, and net income **$7.619 billion [D]**. Continuing-operations net income was **$7.725 billion [D]**; the bridge contains a **$106 million discontinued-operations loss [D]** associated with the divested ZT manufacturing business.

TTM cash from continuing operations was **$8.827 billion [D]** and continuing-operations capex was **$2.067 billion [D]**, leaving **$6.760 billion [D]** of free cash flow before acquisitions and long-term investments. This is not owner earnings: operating cash flow adds back **$1.999 billion [D]** of stock compensation, which creates an economic cost through dilution, and working-capital cash requirements are unusually large.

Working-capital investment—defined as the negative sum of the cash-flow-statement changes in receivables, inventory, prepaid/other assets, payables, and accrued/other liabilities—was **$4.164 billion TTM [D]**, versus $2.378 billion in FY2025, $2.098 billion in FY2024 and $3.049 billion in FY2023. Inventory alone reached **$11.463 billion** at September 2026, up from $7.920 billion at FY2025, including $7.416 billion work in process. Construction in progress rose to $1.317 billion, primarily for data-center network infrastructure. [AMD Q3 2026 Form 10-Q, balance sheet, cash flows and Note 3, pp. 5–11](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

R&D is expensed rather than capitalized and was **$10.058 billion TTM [D]**, 22.1% of revenue. AMD does not separately disclose internally capitalized software or R&D. Cash acquisitions were $173 million TTM [D], but this excludes the post-quarter World Labs and Taalas closings. Purchases of long-term investments were $1.152 billion TTM [D], also excluding a further $1 billion public-company equity investment made in October 2026.

### Comparability and normalization items

Several items make reported earnings a poor stand-alone run-rate:

- **Export-control inventory accounting:** AMD recorded an $800 million MI308 inventory charge in Q2 2025 and reversed $360 million in Q4 after obtaining licenses and beginning shipments, producing a $440 million FY2025 net charge. Because the original charge falls outside the TTM bridge but the recovery falls inside it, TTM operating income is **boosted by $360 million [D]**. Mechanically excluding only this recovery gives **$7.690 billion [D]** of operating income; that is not a complete normalized result. [AMD 2025 Form 10-K, Note 3 and MD&A, pp. 52–53 and 68](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm).

- **Customer warrants:** Q3 2026 included a **$1.179 billion noncash expense [S]** below operating income from remeasuring the OpenAI and Meta warrant liability. AMD also had **$4.5 billion of unrecognized grant-date warrant value [S]** that would reduce future qualifying customer revenue. Neither the expense nor future contra-revenue is ordinary product cost, but both represent real consideration transferred to customers. [AMD Q3 2026 Form 10-Q, Notes 2 and 14, pp. 9 and 22–23](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

- **Investment gains:** TTM net income includes **$896 million of net gains on long-term investments [D]**, which should not be treated as operating profit.

- **Taxes:** nine-month 2026 tax expense included a **$918 million stock-compensation tax benefit [S]**. FY2025 included an $853 million benefit from releasing uncertain tax positions; the same benefit was in nine-month 2025 and therefore cancels from the TTM bridge. FY2024 tax expense included a $373 million intercompany-integration tax effect. [AMD Q3 2026 Form 10-Q, Note 13, p. 21](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm); [AMD 2025 Form 10-K, Note 17, pp. 88–90](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm).

- **Acquired-intangible amortization:** $2.186 billion TTM [D], $2.254 billion FY2025, $2.393 billion FY2024 and $2.811 billion FY2023. It is noncash in the current period, but originates in cash-and-stock acquisition spending and should be considered together with acquisition reinvestment.

- **Stock compensation:** $1.999 billion TTM [D]. This is recurring compensation, not a one-off. Excluding it from operating performance without recognizing dilution overstates owner economics.

- **Other unallocated items:** FY2025’s $4.007 billion All Other operating loss consisted principally of $2.254 billion acquired-intangible amortization, $1.638 billion SBC and $228 million acquisition costs, partly offset by inventory and licensing recoveries. FY2024 additionally included $186 million restructuring expense and a $65 million inventory loss. [AMD 2025 Form 10-K, Note 16, pp. 70–71](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm).

AMD amended its 2025 10-K because the original MD&A transposed Client unit and ASP growth. The correct FY2025 drivers are **15% unit growth and 31% ASP growth**, not the reverse. No financial-statement totals changed. [AMD Form 10-K/A, Explanatory Note and corrected Item 7, p. 52](https://www.sec.gov/Archives/edgar/data/2488/000000248826000021/amd-20251227.htm).

## Debt, liquidity and commitments

At September 26, 2026, debt principal was **$7.125 billion [S]**, with $7.079 billion net carrying value and no maturity within twelve months:

| Maturity | Coupon | Principal |
|---|---:|---:|
| 2028 | 4.319% | $625 |
| 2029 | 4.600% | $1,250 |
| 2030 | 2.375% | $750 |
| 2031 | 5.000% | $1,500 |
| 2032 | 3.924% | $500 |
| 2033 | 5.250% | $1,000 |
| 2036 | 5.500% | $1,000 |
| 2052 | 4.393% | $500 |

AMD had $15.776 billion of cash and short-term investments, giving **$8.651 billion quarter-end net cash [D]**. It also had an undrawn $5 billion revolver expiring in 2031 and a $5.5 billion commercial-paper program with no borrowings outstanding. [AMD Q3 2026 Form 10-Q, Note 9 and MD&A, pp. 17–18 and 31](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

That net-cash figure is not a valuation-date balance. After quarter-end AMD invested $1 billion in a public company and closed Taalas for a mixture of cash, stock and contingent consideration; the final closing cash outflow has not yet been disclosed.

More consequential than funded debt are AMD’s commitments as of September 2026:

- $48.8 billion of unconditional operating purchase commitments, primarily wafers, substrates, memory, packaging, internal cloud capacity and licenses; $33.4 billion is payable in the remainder of 2026 and FY2027.
- $6.175 billion of cloud-compute commitments, reduced to the extent third parties buy the capacity.
- $13.3 billion of future payments on data-center leases not yet commenced, which AMD expects to assign or sublease.
- Up to $8.5 billion of guarantees of partners’ lease and debt obligations.
- Up to $5.1 billion of conditional equity-investment commitments through FY2028.
- $2.7 billion of lease payments already recognized on the balance sheet, against $0.9 billion of noncancelable sublease receipts.

These are not all debt and should not simply be summed, but they create demand-forecast, counterparty and liquidity risk far beyond reported capex. No partner was in default at quarter-end. [AMD Q3 2026 Form 10-Q, Notes 10–12 and “Material Cash Requirements,” pp. 19–21 and 31–32](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

## Share count and post-quarter acquisitions

The latest sourced legal count is **1,656,317,509 common shares outstanding on November 18, 2026 [S]**, after World Labs and Taalas closed. Q3’s weighted-average diluted count was 1.661 billion, but the customer warrants were excluded because their conditions had not been satisfied.

Adding Taalas exchangeable and maximum contingent shares produces **1.658257 billion economic shares before customer warrants [D]**. Adding the maximum 160 million OpenAI and 160 million Meta warrants produces **1.978257 billion shares [D]**, a potential **19.32% increase [D]** over reported November 18 shares. This maximum is not a GAAP diluted count because vesting depends on purchases, technical/commercial milestones and AMD stock-price conditions. [AMD November 23, 2026 Form S-3ASR, “Selling Stockholders,” pp. 13–18](https://www.sec.gov/Archives/edgar/data/2488/000119312526472370/d171551ds3asr.htm).

Post-quarter transactions are material:

- World Labs closed November 13 for 14,978,322 AMD shares; the announced all-stock value was approximately $8.2 billion. [AMD Form 8-K/A filed November 16, 2026, Item 3.02](https://www.sec.gov/Archives/edgar/data/2488/000119312526462340/d105780d8ka.htm).
- Taalas closed November 17. The announced value was approximately $2.9 billion in cash and stock, including up to $1.4 billion contingent consideration. The exact final cash paid and purchase-price allocation remain unavailable. [AMD Q3 2026 Form 10-Q, Note 5, p. 13](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm); [AMD Form S-3ASR, pp. 13–14](https://www.sec.gov/Archives/edgar/data/2488/000119312526472370/d171551ds3asr.htm).
- ZT Systems was acquired in March 2025 for $4.409 billion—$3.2 billion cash, $860 million stock and $361 million contingent consideration. AMD retained the design operation and divested manufacturing. [AMD Q3 2026 Form 10-Q, Note 5, pp. 12–14](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

## Business economics

### Data Center

AMD sells EPYC server CPUs, Instinct accelerators, Pensando DPUs and networking, FPGAs, adaptive SoCs and rack-scale design capability. Customers include hyperscale cloud operators, OEMs, ODMs, system integrators, enterprises and distributors. Revenue is driven by accelerator and server volumes, mix, platform adoption and product-generation ramps; AMD does not disclose accelerator units or ASPs.

FY2025 revenue was $16.635 billion, up 32%, while operating income was $3.603 billion, little changed from $3.482 billion because the export charge and spending absorbed much of the revenue increase. In the first nine months of 2026, revenue rose 87% and operating income reached $6.584 billion. TTM revenue and operating income were **$26.419 billion and $8.336 billion [D]**, a **31.6% segment margin [D]**. Growth came from both EPYC and Instinct. [AMD corrected 2025 Form 10-K/A, Item 7, pp. 51–52](https://www.sec.gov/Archives/edgar/data/2488/000000248826000021/amd-20251227.htm); [AMD Q3 2026 Form 10-Q, Item 2, pp. 27–28](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

OpenAI and Meta each received a warrant for up to 160 million AMD shares at $0.01. Their arrangements can secure large volumes and learning opportunities, but the warrants, contra-revenue accounting and AMD-backed infrastructure commitments demonstrate substantial customer bargaining power. This is not evidence that all associated revenue will have attractive owner economics.

### Client and Gaming

Client products include Ryzen CPUs/APUs and chipsets for notebooks and desktops. Revenue depends on processor units, ASP/mix, PC replacement cycles, OEM placements and channel inventory. FY2025 Client revenue was $10.640 billion; the corrected drivers were 15% unit growth and 31% ASP growth. During the first nine months of 2026, Client revenue grew 18% on 21% unit growth partly offset by a 2% ASP decline.

Gaming includes Radeon discrete GPUs and semi-custom console SoCs. Semi-custom revenue comprises nonrecurring engineering fees plus product sales, making platform design wins and console cycles more important than generic unit share. Gaming revenue was $3.910 billion in FY2025 but declined 26% in nine-month 2026 as semi-custom demand weakened; Q3 Gaming revenue fell 40%. [AMD 2025 Form 10-K, Item 1 and Note 16, pp. 5–8 and 70](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm); [AMD Q3 2026 Form 10-Q, Item 2, pp. 28–29](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

Combined TTM revenue was **$15.108 billion [D]**, operating income $2.455 billion and margin **16.2% [D]**, down from 19.6% in FY2025.

### Embedded

Embedded sells CPUs/APUs, FPGAs, adaptive SoCs and system-on-modules into industrial, aerospace and defense, communications, automotive, healthcare, test and measurement, data-center and other markets. Vivado and Vitis provide hardware and software development environments, making design qualification and engineer tooling part of the purchase decision. [AMD 2025 Form 10-K, “Embedded” and “Software Development Platform,” pp. 6–8](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm).

FY2025 revenue declined 3% because demand remained mixed, but nine-month 2026 revenue grew 18%. TTM revenue was **$3.909 billion [D]**, operating income $1.534 billion and margin **39.2% [D]**. The margin supports the presence of valuable designs and product specialization, but AMD does not disclose renewal, retention or per-design economics.

### Unit and customer economics limitation

AMD reports Client unit and ASP changes, semi-custom engineering and product revenue mechanics, and segment operating margins. It does **not** disclose product units or ASPs for EPYC, Instinct, Gaming or Embedded; customer-level revenue after FY2023; gross profit by product; warrant-adjusted customer margin; or lifetime economics of an embedded or hyperscale design. Purchase orders can be revised or canceled, so backlog is not a dependable revenue measure. [AMD 2025 Form 10-K, “Backlog,” p. 10](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm).

## Industry, competitive position, customers and suppliers

Global semiconductor sales were $791.7 billion in 2025, up 25.6%. WSTS’s latest available forecast at the valuation date projected approximately $1.51 trillion in 2026, up about 90%, dominated by an extraordinary memory cycle; logic was forecast to grow 37% and microprocessors 20%. This is the whole semiconductor market, not AMD’s addressable market, and memory inflation makes it a poor direct growth proxy for AMD. [Semiconductor Industry Association, “Global Annual Semiconductor Sales Increase 25.6%,” February 6, 2026](https://www.semiconductors.org/global-annual-semiconductor-sales-increase-25-6-to-791-7-billion-in-2025/); [WSTS, “Global Semiconductor Market Surges Beyond $1.5T 2026,” November 23, 2026](https://www.wsts.org/esraCMS/extension/esrapdf/generate/105).

AMD separately estimates that AI is expanding its silicon TAM across data center, PC, edge and embedded to about **$2 trillion by 2030**. This is a management estimate with a broader scope than the $1 trillion compute-market figure AMD used at its November 2025 analyst day; the change should not be interpreted as observed market growth. [AMD, “AAI 2026: AMD Delivers Full-Stack Compute,” July 23, 2026](https://ir.amd.com/news-events/press-releases/detail/1294/aai-2026-amd-delivers-full-stack-compute-for-the-agentic-ai-era); [AMD, “Strategy to Lead the $1 Trillion Compute Market,” November 11, 2025](https://ir.amd.com/news-events/press-releases/detail/1266/amd-unveils-strategy-to-lead-the-1-trillion-compute-market-and-accelerate-next-phase-of-growth).

AMD identifies Intel and Nvidia as principal Data Center competitors, Nvidia as the discrete-GPU share leader, Intel and Arm-based suppliers in Client, and Altera, Lattice, Broadcom, Marvell, Analog Devices, NXP, Qualcomm and Nvidia across Embedded. Hyperscalers’ internally designed accelerators and CPUs are also competitors. AMD does not provide audited current market share. [AMD 2025 Form 10-K, “Competition,” pp. 8–9](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm).

No customer was at least 10% of revenue in FY2025 or FY2024; one Client and Gaming customer was 18% in FY2023. That historical measure understates forward concentration risk because hyperscalers already buy a substantial portion of Data Center products and OpenAI/Meta arrangements can become very large. FY2025 billing-location revenue included $11.363 billion United States, $7.751 billion China including Hong Kong, $5.186 billion Taiwan and $4.284 billion Singapore; billing location is not necessarily end use. [AMD 2025 Form 10-K, Note 18, pp. 91–92](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm).

AMD is fabless. TSMC manufactures all microprocessor and GPU wafers at 7nm and smaller nodes; GlobalFoundries primarily supplies larger nodes; TSMC, UMC and Samsung supply programmable-logic devices; and packaging/testing relies on Asian partners, including Tongfu joint ventures. This lowers owned-fab capital intensity but transfers foundry capacity, yield, advanced packaging and geopolitical bargaining power to suppliers. [AMD Q3 2026 Form 10-Q, “Operational and Technology Risks,” pp. 41–43](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

## Management and governance

Lisa Su is Chair, President and CEO. Jean Hu is CFO and Treasurer; Mark Papermaster leads technology and engineering; Forrest Norrod leads Data Center; and Darren Grasby leads sales and strategic partnerships. The leadership team has overseen AMD’s transition from a primarily PC/console supplier into a broad data-center and adaptive-computing company. [AMD 2026 Proxy Statement, executive biographies, pp. 37–43](https://www.sec.gov/Archives/edgar/data/2488/000119312526129057/d85856ddef14a.htm).

Approximately 96% of Su’s 2025 target compensation and 92% of other named executives’ average target compensation was variable. The annual incentive used adjusted non-GAAP net income at 50%, revenue at 40%, adjusted free cash flow at 10%, plus strategic milestones; payout was 121% of target. The compensation version of adjusted net income excluded $3.3 billion including SBC, acquired-intangible amortization, tax-reserve releases and investment gains. Long-term awards use stock performance and non-GAAP EPS. [AMD 2026 Proxy Statement, Compensation Discussion and Analysis, pp. 44–56](https://www.sec.gov/Archives/edgar/data/2488/000119312526129057/d85856ddef14a.htm).

**Governance judgment [J]:** equity incentives align management with share-price appreciation, but adjusted metrics can underweight recurring dilution and acquisition costs. Capital allocation is aggressive: large acquisitions and investment commitments, rapidly expanded supply obligations, customer warrants, and only $221 million of nine-month 2026 open-market repurchases. The essential governance test is value created per fully diluted share, not reported non-GAAP EPS.

## Regulation and litigation

The principal current regulatory risk is export control. Restrictions cover certain Instinct, EPYC and Versal products for China and other D:1/D:4/D:5 destinations. Some MI325 licenses require U.S. inspection, creating a 25% import tariff. U.S. officials have also expressed an expectation of receiving 15% of licensed MI308 China revenue, but AMD stated that no implementing regulation had been published by the filing date. China has adopted countermeasures that can create conflicting obligations for companies following foreign controls. [AMD Q3 2026 Form 10-Q, “Legal and Regulatory Risks,” pp. 50–52](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

AMD reported no material legal proceedings during Q3 2026, while cautioning that ordinary-course litigation outcomes remain uncertain. [AMD Q3 2026 Form 10-Q, Note 11 and Part II, Item 1, pp. 20 and 35](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

## Moat assessment

AMD’s patent portfolio—approximately 12,600 issued patents worldwide—supports its know-how but is not itself a moat: AMD says no individual patent or expiration is material. [AMD 2025 Form 10-K, “Intellectual Property and Licensing,” p. 10](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm).

The 2009 Intel patent cross-license provides broad, fully paid, nonexclusive rights covering AMD products and remains incorporated into AMD’s current filing exhibits. It provides freedom to compete in x86 but does not prevent Intel from competing. [AMD–Intel Patent Cross License Agreement, Sections 1.5 and 3.2](https://www.sec.gov/Archives/edgar/data/2488/000119312509236705/dex102.htm).

ROCm, large R&D spending, AMD’s cash balance, fabless access to TSMC and a large AI market are not counted as moats by themselves. ROCm may become an ecosystem barrier, but current filings still identify Nvidia as the discrete-GPU leader and AMD is transferring substantial consideration and infrastructure support to accelerate adoption. Nor is TSMC access a demonstrated cost moat: the same supplier concentration gives TSMC bargaining power.

## Findings: required closing tables

Baseline table sources: [AMD 2025 Form 10-K, audited statements and Notes 3 and 16](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm) and [AMD Q3 2026 Form 10-Q, financial statements and segment note](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). TTM and FCF figures are derived in the cited PowerShell script.

| Baseline: Line | Trailing twelve months | Latest fiscal year: FY2025 | Prior fiscal year: FY2024 | Two fiscal years ago: FY2023 |
|---|---:|---:|---:|---:|
| Revenue | $45,436 [D] | $34,639 [S] | $25,785 [S] | $22,680 [S] |
| Operating income | $8,050 [D] | $3,694 [S] | $1,900 [S] | $401 [S] |
| Net income | $7,619 [D] | $4,335 [S] | $1,641 [S] | $854 [S] |
| Depreciation/amortization excluding acquired intangibles | $860 [D] | $750 [S] | $671 [S] | $642 [S] |
| Acquired-intangible amortization | $2,186 [D] | $2,254 [S] | $2,393 [S] | $2,811 [S] |
| Total D&A | $3,046 [D] | $3,004 [D] | $3,064 [D] | $3,453 [D] |
| Capex, continuing operations | $2,067 [D] | $974 [S] | $636 [S] | $546 [S] |
| Working-capital investment | $4,164 [D] | $2,378 [D] | $2,098 [D] | $3,049 [D] |
| Stock-based compensation | $1,999 [D] | $1,638 [S] | $1,407 [S] | $1,384 [S] |
| R&D expense | $10,058 [D] | $8,091 [S] | $6,456 [S] | $5,872 [S] |
| Acquisitions, net of cash acquired | $173 [D] | $1,760 [S] | $548 [S] | $131 [S] |
| Purchases of long-term investments | $1,152 [D] | $502 [S] | $341 [S] | $11 [S] |
| Cash from continuing operations | $8,827 [D] | $6,493 [S] | $3,041 [S] | $1,667 [S] |
| FCF before acquisitions and investments | $6,760 [D] | $5,519 [D] | $2,405 [D] | $1,121 [D] |
| Diluted weighted-average shares | Latest quarter: 1,661 [S] | 1,636 [S] | 1,637 [S] | 1,625 [S] |
| Current share-count finding | 1,656.318 legal shares outstanding; 1,658.257 economic before warrants; 1,978.257 maximum including customer warrants | — | — | — |

| Segments: Segment | What it sells and how it earns | Revenue, FY2025 | Revenue, FY2024 | Operating income, FY2025 |
|---|---|---:|---:|---:|
| Data Center | EPYC CPUs, Instinct GPUs, DPUs/networking, FPGAs, adaptive SoCs and rack design; earns from product volume, platform adoption and product mix | $16,635 [S] | $12,579 [S] | $3,603 [S] |
| Client and Gaming | Ryzen CPUs/APUs and chipsets; Radeon GPUs; console/handheld semi-custom SoCs plus nonrecurring engineering fees | $14,550 [S], comprising Client $10,640 and Gaming $3,910 | $9,649 [S], comprising Client $7,054 and Gaming $2,595 | $2,855 [S] |
| Embedded | CPUs/APUs, FPGAs, adaptive SoCs and modules sold into industrial, communications, automotive, defense and other qualified designs | $3,454 [S] | $3,557 [S] | $1,243 [S] |
| All Other / unallocated costs | No revenue; principally acquired-intangible amortization, SBC, acquisition and other corporate items | $0 | $0 | $(4,007) [S] |

| Moats: Item | Segment (or whole company) | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| x86 freedom to operate and installed compatibility ecosystem [J] | Data Center and Client | Legal and regulatory position | Preserves access to the large x86 software, OEM and customer base | Intel cross-license plus decades of x86 software and platform compatibility | License disruption, x86 losing relevance, or customers broadly replatforming to Arm/custom architectures | Structural |
| Embedded design-in and tooling friction [J] | Embedded | Customer captivity | Supports repeat sales and high segment margins during a qualified product’s life | Customer-specific hardware design, qualification, Vivado/Vitis workflows and engineer familiarity | End product reaches end of life, customer requalifies a rival, or abstraction removes tool dependence | Time-boxed per design |
| Semi-custom console incumbency [J] | Client and Gaming | Customer captivity | Engineering fees and product revenue through a console generation | Joint development, custom IP integration, qualification and production learning | Next platform generation is lost, console demand declines, or customer internalizes the design | Time-boxed |
| Chiplet, CPU/GPU and heterogeneous-system execution know-how [J] | Whole company | Scarce resources and know-how | Can improve performance per watt, reuse IP and reduce time/cost of building differentiated products | Tacit architecture, packaging, interconnect, software and product-execution capability accumulated across teams | Repeated roadmap misses, talent loss, or rivals match the system-level capability | Outcome-dependent |
| Hyperscaler co-design and rack-scale position [J] | Data Center | Strategic position | Can secure large deployments, workload feedback and faster platform learning | Customer validation, joint technical work, networking/software integration and demonstrated deployment capability | AMD misses technical/commercial milestones, customers switch to rivals or their own silicon, or warrants/credits transfer away the economics | Outcome-dependent |

| Open questions: Question | Evidence so far | What would settle it |
|---|---|---|
| What are the warrant-adjusted margins and cash returns from OpenAI and Meta? | Binding purchase milestones exist, but AMD has already recognized a $1.2 billion liability and expects $4.5 billion of future contra-revenue; supporting commitments and guarantees may add further cost | Customer revenue, warrant-related revenue reductions, product gross profit, capacity support and cash collection disclosed by arrangement |
| Will the $48.8 billion purchase commitment convert into profitable sales rather than excess inventory? | Commitments quadrupled from FY2025 levels while inventory reached $11.5 billion; $33.4 billion is due by the end of FY2027 | Supplier-delivery schedule, contracted customer coverage, cancellation protections, inventory turns and write-down history |
| Is ROCm becoming a durable workload ecosystem or merely closing a product gap? | AMD reports expanding deployments, but discloses no workload retention, developer share or software-linked pricing power; Nvidia remains the acknowledged discrete-GPU leader | Independent workload migration/retention, production utilization, developer adoption and customer switching-cost evidence |
| What did AMD actually pay for Taalas, and what returns are expected from Taalas and World Labs? | Announced values total about $11.1 billion; World Labs issued 14.98 million shares, while Taalas includes undisclosed cash and up to $1.4 billion contingent consideration | FY2026 purchase-price allocations, acquired cash/intangibles, revenue, operating expense, milestones and post-acquisition segment contribution |
| How much value do customers capture from AMD’s AI expansion? | Two customers can receive 320 million shares; AMD also supplies cloud commitments, leases, investments and guarantees | Net realized pricing, product/customer margins, renewal terms, actual warrant vesting and third-party assumption of infrastructure obligations |
| How resilient is supply economics if AI demand or export rules change? | AMD relies on TSMC for all advanced CPU/GPU wafers, holds $11.5 billion inventory, and has already recorded material export-related charges | Wafer/HBM/packaging coverage, cancellation terms, geographic alternatives, yields, product-specific inventory and future export-license outcomes |