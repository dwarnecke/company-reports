# NVIDIA Corporation — Research stage

All monetary amounts are USD unless stated otherwise. Figures are marked:

- **Sourced fact (S):** reported directly in a cited primary source.
- **Derived amount (D):** arithmetic from cited filing inputs.
- **Judgment (J):** an analytical choice, not a reported fact.

Sources were retrieved on **November 9, 2026, 15:40–15:50 CST**. The calculations are reproduced in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261109T213929Z-0dbd/workings/01-research-baseline.ps1).

## Research conclusion

NVIDIA is now predominantly an AI-infrastructure business: Data Center supplied $89.0 billion, or 92.5% (D), of Q2 FY2027 revenue. The strongest evidenced competitive advantage is not any one GPU generation. It is the interaction of CUDA switching costs, a proprietary developer/complement network, qualified distribution across major clouds and server makers, and the fixed cost of reproducing an integrated chip-networking-software platform.

The most consequential research findings for later stages are:

- TTM revenue is **$302.970 billion (D)** and operating margin is **65.21% (D)**, but the TTM **63.66% net margin is not a clean operating measure**: net income includes **$30.552 billion (D) of pre-tax equity-security gains**.
- Growth is consuming substantial operating capital. TTM working-capital investment is **$40.745 billion (D)**, driven principally by receivables and inventory. Certain large investment-grade customers now receive 90-day-to-one-year payment terms.
- NVIDIA has become a financier and risk bearer within its ecosystem: $98.897 billion (S/D) of public and nonmarketable investments, another $25 billion of equity commitments, $36 billion of AI-cloud commitments, $20 billion of leases intended for third parties, and maximum disclosed guarantees of $108.5 billion. These facts establish counterparty and demand-quality exposure; they do **not**, by themselves, establish that reported revenue is circular.
- Supply commitments rose from $119 billion in the previous quarter to **$279 billion**, much larger than current balance-sheet inventory. This secures capacity but makes product transitions, export controls and demand estimates unusually consequential.
- Export controls have effectively foreclosed NVIDIA from China’s data-center compute market. The company says this is enabling competitors to develop larger ecosystems.
- On November 8, 2026, the board opened an independent investigation after reporting that CEO Jensen Huang had been targeted by a foreign-intelligence effort. The board said it had no reason to believe national security or NVIDIA secrets were compromised; that is an interim company statement, not a completed finding.

No market quotation, analyst target, consensus estimate, reverse DCF or desired valuation result was used.

## Valuation date and security

**Valuation date:** November 9, 2026, America/Chicago, obtained with `Get-Date` (S).

**Security:** NVIDIA Corporation common stock, $0.001 par value, ticker **NVDA**, listed on the **Nasdaq Global Select Market**. This is the class to which later per-share valuation should be tied. NVIDIA has one outstanding common class; preferred stock is authorized but none was issued at FY2026 year-end. [NVIDIA, FY2027 Q2 Form 10-Q, cover page; NVIDIA, FY2026 Form 10-K, Consolidated Balance Sheets](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

The latest available periodic filing is the Q2 FY2027 Form 10-Q for the quarter ended July 26, 2026. Q3 results were scheduled for November 17, 2026 and therefore were not available on the valuation date.

## Evidence base

The financial history was read from NVIDIA’s five latest filed annual reports and the latest interim filing:

- [NVIDIA FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), especially Business, MD&A, pp. 40–43, financial statements pp. 51–54, Notes 5–16, pp. 64–80.
- [NVIDIA FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581025000023/nvda-20250126.htm), Consolidated Statements and Notes 9 and 13.
- [NVIDIA FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581024000029/nvda-20240128.htm), Consolidated Statements and inventory/tax notes.
- [NVIDIA FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581023000017/nvda-20230129.htm), MD&A, Consolidated Statements and segment reconciliation.
- [NVIDIA FY2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581022000036/nvda-20220130.htm), MD&A and tax note.
- [NVIDIA FY2027 Q2 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), financial statements and Notes 5–14, pp. 6–22, MD&A and risk factors, pp. 26–39.
- [NVIDIA 2026 proxy statement](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000036/nvda-20260512.htm), governance, ownership, related parties and executive compensation.

## Baseline financial inputs

### TTM construction and working capital

The final required baseline table appears at the end. The underlying formula is:

\[
TTM = FY2026 + H1\ FY2027 - H1\ FY2026
\]

Revenue, net income, D&A and capex come from the statements of income and cash flows. [NVIDIA FY2026 Form 10-K, pp. 51 and 55; NVIDIA FY2027 Q2 Form 10-Q, income and cash-flow statements](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

Working-capital investment is the negative of the reported cash-flow effects of accounts receivable, inventory, prepaid/other operating assets, accounts payable, accrued/current liabilities and other long-term liabilities, net of acquisitions:

- FY2026: `-15,399 - 11,324 + 577 + 3,096 + 5,257 + 1,844 = -15,949`; therefore **$15.949 billion investment (D)**.
- H1 FY2027: `-24,590 - 10,204 - 6,480 + 4,125 + 8,015 + 1,970 = -27,164`; therefore **$27.164 billion investment (D)**.
- H1 FY2026: `-4,743 - 4,880 + 946 + 2,255 + 3,075 + 979 = -2,368`; therefore **$2.368 billion investment (D)**.
- TTM: `15,949 + 27,164 - 2,368 = 40,745`, or **$40.745 billion (D)**.

This definition excludes investment-security purchases, acquisitions and financing flows.

### Five-year history

All amounts used to calculate the ratios are filing facts; the ratios are derived.

| Fiscal year | Revenue ($m) | Gross margin | Operating margin | Net margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2022 | 26,914 | 64.93% | 37.31% | 36.23% | 3.63% | 4.36% | 12.50% | 7.45% |
| 2023 | 26,974 | 56.93% | 15.66% | 16.19% | 6.80% | 5.72% | 8.18% | 10.04% |
| 2024 | 60,922 | 72.72% | 54.12% | 48.85% | 1.75% | 2.48% | 6.11% | 5.83% |
| 2025 | 130,497 | 74.99% | 62.42% | 55.85% | 2.48% | 1.43% | 7.19% | 3.63% |
| 2026 | 215,938 | 71.07% | 60.38% | 55.60% | 2.80% | 1.32% | 7.39% | 2.96% |
| TTM Jul. 2026 | 302,970 | 74.67% | 65.21% | 63.66% | 2.43% | 1.22% | 13.45% | Not derived—TTM SBC cash-flow adjustment is not the expense itself |

Sources: [NVIDIA FY2023 Form 10-K, income and cash-flow statements and segment reconciliation](https://www.sec.gov/Archives/edgar/data/1045810/000104581023000017/nvda-20230129.htm); [NVIDIA FY2026 Form 10-K, pp. 51, 55 and Note 16](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm); [NVIDIA FY2027 Q2 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm).

The cycle is visible: revenue was almost unchanged in FY2023, while gross margin fell eight percentage points and operating margin fell from 37.3% to 15.7%. The subsequent AI-infrastructure ramp produced large operating leverage. This history argues against treating current margin as an industry constant.

### Segment history and current operating economics

Segment operating income excludes SBC, corporate infrastructure, acquisition-related costs and other unallocated items, so it is not consolidated operating profit.

| Period | Compute & Networking revenue | Segment operating margin | Graphics revenue | Segment operating margin |
|---|---:|---:|---:|---:|
| FY2024 | $47.405bn | 67.54% | $13.517bn | 43.25% |
| FY2025 | $116.193bn | 71.33% | $14.304bn | 35.55% |
| FY2026 | $193.479bn | 67.26% | $22.459bn | 40.77% |
| H1 FY2027 | $162.850bn | 71.25% | $14.987bn | 45.64% |

Compute & Networking includes data-center accelerated compute, networking, AI software and automotive. Graphics includes GeForce gaming/PC GPUs and RTX professional visualization. [NVIDIA FY2026 Form 10-K, Note 16, pp. 76–77](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm); [NVIDIA FY2027 Q2 Form 10-Q, Note 13, pp. 21–22](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

FY2026 end-market revenue was:

- Data Center: **$193.737 billion (S)**, comprising $162.361 billion compute and $31.376 billion networking.
- Gaming: $16.042 billion.
- Professional Visualization: $3.191 billion.
- Automotive: $2.349 billion.
- OEM and Other: $619 million.

The FY2027 presentation changed to Data Center and Edge Computing. Q2 FY2027 revenue was $89.023 billion Data Center and $7.198 billion Edge Computing. [NVIDIA FY2026 Form 10-K, Note 16, revenue by specialized markets](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm); [NVIDIA FY2027 Q2 Form 10-Q, MD&A, p. 27](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

### Current company guidance—not a research-stage forecast

For Q3 FY2027 NVIDIA guided to:

- Revenue of **$108.0 billion ±2%**.
- GAAP and non-GAAP gross margin of **74.0% ±50 basis points**.
- GAAP operating expenses of approximately $9.2 billion and non-GAAP operating expenses of $9.0 billion.
- FY2027 GAAP and non-GAAP tax rates of 16%–18%, excluding discrete items and material tax-environment changes.
- No assumed China Data Center compute revenue.

FY2027 is a 53-week year and Q4 contains 14 weeks. [NVIDIA, “Financial Results for Second Quarter Fiscal 2027,” Outlook and non-GAAP definitions](https://nvidianews.nvidia.com/news/nvidia-announces-financial-results-for-second-quarter-fiscal-2027); [NVIDIA FY2027 Q2 Form 10-Q, Note 1, p. 9](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

## One-offs and normalization inventory

The table distinguishes specific non-recurring events from recurring-but-volatile provisions. Removing every inventory or acquisition-related charge would overstate normalized earnings.

| Period | Item and income-statement location | Amount | Classification and implication |
|---|---|---:|---|
| FY2022 | IP domestication, income tax expense | $244m benefit | Specific one-time tax benefit; a normalization candidate. [FY2022 10-K, income-tax reconciliation](https://www.sec.gov/Archives/edgar/data/1045810/000104581022000036/nvda-20220130.htm) |
| FY2022 | Acquisition-related/other and IP/legal costs, unallocated operating expenses | $636m and $10m expense | Mixed amortization/integration/legal costs; not automatically removable. |
| FY2023 | Arm acquisition termination cost, operating expenses | $1.353bn expense | Specific failed-transaction cost; normalization candidate. [FY2023 10-K, MD&A and segment reconciliation](https://www.sec.gov/Archives/edgar/data/1045810/000104581023000017/nvda-20230129.htm) |
| FY2023 | Restructuring/other; IP/legal settlement | $54m; $23m expense | Identified non-recurring operating charges. |
| FY2023 | Acquisition-related/other | $674m expense | Mixed category; includes items that may recur economically. |
| FY2024 | Acquisition-related/other | $613m expense | Mixed category. |
| FY2025 | Acquisition-related/other | $599m expense | Mixed category. |
| FY2026 | Acquisition-related/other | $527m expense | Mixed category. |
| TTM | Acquisition-related/other | `527 + 469 - 263 = $733m` expense (D) | Mixed category; the filing does not support removing the full amount. |
| FY2022–FY2026 | Inventory provisions in cost of revenue | $354m, $1.000bn, $774m, $1.600bn, $4.000bn | Recurring estimates tied to product transitions and demand; normalize only identified unusual portions. [FY2025 10-K, Note 9](https://www.sec.gov/Archives/edgar/data/1045810/000104581025000023/nvda-20250126.htm); [FY2026 10-K, Note 9](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) |
| FY2026 | H20 export-control excess inventory and purchase obligations, cost of revenue | $4.5bn expense | Specific regulatory charge included within broader inventory/purchase-obligation provisions; do not add it twice. |
| H1 FY2027 | H200 export-control excess inventory and purchase obligations, cost of revenue | $0.4bn expense | Specific regulatory charge. The prior H20 charge rolls out of the TTM comparison. [Q2 FY2027 10-Q, Risk Factors, pp. 37–38](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) |
| TTM | Inventory provisions alone | `4,000 + 1,600 - 3,200 = $2.400bn` (D) | Mostly recurring/transition-related; only the separately identified $0.4bn H200 amount is clearly regulatory-specific. |
| FY2026 | Equity-security gains, other income | $8.918bn gain | Non-operating; related investment assets are separately identified below. |
| H1 FY2027/prior H1 | Equity-security gains, other income | $23.707bn/$2.073bn gain | Mainly unrealized. |
| TTM | Equity-security gains, other income | `8,918 + 23,707 - 2,073 = $30.552bn` pre-tax gain (D) | Must be removed from operating earning power if the investment assets are valued separately. The item-specific tax effect is not disclosed, preventing an exact after-tax normalization. |
| FY2026 | State deferred-tax valuation allowance release | $711m benefit | Discrete tax benefit; normalization candidate. [FY2026 10-K, MD&A and Note 13](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) |

PwC’s sole FY2026 critical audit matter was the valuation of inventories and excess purchase commitments, specifically management’s assumptions about future demand, export controls and technological change. That reinforces why the provision history cannot be treated mechanically. [NVIDIA FY2026 Form 10-K, auditor’s report, pp. 47–50](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

## Owner-cash-flow diagnostic

Under the required definition, SBC is already expensed in net income and is **not** added back.

TTM cash capex includes $7.354 billion of purchases plus $120 million of principal payments on financed property/intangibles:

\[
\begin{aligned}
OCF\ before\ other\ reinvestment &= 192{,}880 + 3{,}687\\
&- 7{,}474 - 40{,}745 + 24{,}896\\
&= \$173{,}244m
\end{aligned}
\]

The $24.896 billion is TTM net borrowing from the June 2026 debt issue. NVIDIA paid $13.0 billion for the Groq license/hiring transaction in FY2026 and another $2.944 billion in H1 FY2027. Treating that $15.944 billion as identified other reinvestment gives:

\[
\$173{,}244m-\$15{,}944m=\$157{,}300m
\]

Both figures are **unnormalized diagnostics (D), not forecast cash flow**. They still include the after-tax effect of the $30.552 billion pre-tax investment gains, for which the precise tax is missing. Equity-security purchases are not deducted here because the acquired investments are separately identified for later valuation; deducting them and then valuing the assets would double count.

## Balance sheet, debt and shares

### Excess assets

At July 26, 2026:

- Cash and cash equivalents: **$22.443 billion (S)**.
- Marketable debt securities: **$34.143 billion (S)**.
- Publicly held equity securities: **$47.740 billion (D)**, comprising $42.783 billion current and $4.957 billion in other assets.
- Nonmarketable and equity-method securities: **$51.157 billion (S)**.
- Total separately identified public/nonmarket equity assets: **$98.897 billion (D)**. [NVIDIA FY2027 Q2 Form 10-Q, balance sheet and Notes 5–6, pp. 6 and 12–14](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

Liquidity constraints matter:

- $36.934 billion of Level 1 public equities were subject to short-term lockups, including $4.957 billion locked through December 2027.
- The remaining $10.806 billion of public equities consisted of Level 2 unregistered warrants and convertible preferred stock, so it is not a cash equivalent.
- $47.898 billion of the nonmarketable balance is private equity carried using observable transactions and impairment adjustments; $3.3 billion is principally equity-method infrastructure-financier interests.
- NVIDIA had another $25 billion of contingent equity-investment commitments.

**Minimum operating cash judgment:** $20 billion (J). Historical cash balances were $3.389 billion at FY2023, $7.280 billion at FY2024, $8.589 billion at FY2025, $10.605 billion at FY2026 and $22.443 billion currently. The higher judgment reflects the current revenue scale, $40.745 billion TTM working-capital investment, extended customer terms and $366 billion of scheduled commitments. It is not management guidance.

FY2026 also disclosed $1.7 billion held outside the U.S. for which repatriation-related foreign/state tax had not been accrued. Conservatively excluding the entire amount pending tax quantification produces:

\[
22.443 + 34.143 - 20.000 - 1.700
= \mathbf{\$34.886\ billion}
\]

This is a **lower-bound readily deployable excess cash/debt-security amount (D/J)**. Excluding the full $1.7 billion is more conservative than estimating an unknown tax liability. [NVIDIA FY2026 Form 10-K, Liquidity and Capital Resources, p. 43](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

The $98.897 billion of equity investments must be valued separately with liquidity, tax and concentration discounts; it must not be included again in normalized earnings.

### Debt and maturities

NVIDIA had $33.5 billion principal and $33.366 billion carrying amount of unsecured fixed-rate notes at July 26, 2026. Rates range from 1.55% to 5.625%, and maturities extend from 2026 through 2060. No commercial paper was outstanding under the $25 billion program.

| Maturity bucket | Principal |
|---|---:|
| Due within one year | $1.0bn |
| One to five years | $15.0bn |
| Five to ten years | $7.5bn |
| More than ten years | $10.0bn |
| Total principal | $33.5bn |
| Less unamortized discount/issuance costs | $(0.134)bn |
| Carrying amount | $33.366bn |

The June 2026 issue added $25 billion across seven tranches. [NVIDIA FY2027 Q2 Form 10-Q, Note 9 and Liquidity, pp. 16–17 and 32](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

### Share count

- Common shares outstanding: **24.147 billion** on July 26, 2026; the cover page reported **24.1 billion** on August 21, 2026.
- Q2 weighted-average basic shares: 24.190 billion.
- Q2 weighted-average diluted shares: 24.285 billion; therefore the disclosed quarter’s dilutive effect was 95 million.
- Best-supported valuation-date diluted count: `24.147bn + 0.095bn = 24.242bn` **(D)**.

This is preferable to the six-month weighted average because it begins with current quarter-end shares. It remains an estimate: treasury-stock dilution varies with share price and vesting. [NVIDIA FY2027 Q2 Form 10-Q, cover, shareholders’ equity statement and EPS note](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

## Company investigation

### Business model

NVIDIA designs accelerated-computing platforms but uses a fabless/contract-manufacturing model. Its platforms combine GPUs, CPUs, DPUs, network adapters and switches, interconnects, systems, CUDA and domain-specific libraries, models and software.

Revenue is predominantly hardware and systems:

- Product revenue is recognized when control transfers.
- Standard payment is due shortly after delivery, but certain investment-grade data-center customers now receive 90-day-to-one-year terms.
- Most sales are purchase-order based; customers can generally cancel, change or delay commitments with little notice and no penalty.
- Stocking-distributor returns are limited to a contractual percentage of prior-quarter shipments. Most other customers lack general return rights.
- Rebates, marketing-development funds and channel incentives reduce reported revenue.
- Hardware warranties generally run one to three years.
- Support and extended-warranty revenue is recognized over the service period.
- NVIDIA AI Enterprise, virtual-GPU software, cloud services and license/development arrangements generate deferred or ratable revenue, but NVIDIA does not disclose software ARR, churn, renewal rates or a clean software gross margin.

At July 2026, remaining performance obligations on contracts longer than one year were only $3.2 billion against $302.970 billion TTM revenue. Customer advances in H1 FY2027 were $15.6 billion, with $13.0 billion recognized as revenue. Thus, the present business is not supported by a large disclosed contractual backlog. [NVIDIA FY2026 Form 10-K, revenue-recognition policy and customer risk, pp. 21–24 and 56–58](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm); [NVIDIA FY2027 Q2 Form 10-Q, Notes 7 and MD&A](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

The few decisive owner-cash-flow drivers are:

1. Data-center systems and networking volume and price/mix.
2. Manufacturing yield, memory/packaging costs and product-transition execution.
3. CUDA/platform retention and customers’ ability to port workloads.
4. Advanced-package, HBM, substrate and power availability.
5. Customer utilization, financing and credit quality.
6. Export controls and antitrust remedies.
7. Receivable terms, inventory build and purchase commitments.
8. R&D and data-center infrastructure reinvestment.

### Industry structure, market position and competitors

The most precise primary market-share evidence is dated. In its December 2024 NVIDIA/Run:ai merger decision, the European Commission found that NVIDIA held **90%–100% of the value** of worldwide discrete data-center GPUs in each year from 2021 through H1 2024; its H1 2024 volume share was 70%–80%. The Commission found high barriers, high margins, difficult customer switching and little countervailing buyer power. This is useful evidence of the installed position, but it is not a 2026 share estimate. [European Commission, Case M.11766 NVIDIA/Run:ai, Tables 1–2 and recitals 140–158, pp. 20–22 and 35–38](https://eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=CELEX%3A32024M11766)

Current competition includes:

- Merchant GPU/accelerator suppliers AMD, Intel and Huawei.
- Hyperscalers developing internal accelerators: Alphabet, Amazon, Microsoft, Alibaba, Baidu and Huawei.
- Broadcom and other custom-ASIC/networking suppliers.
- CPU and networking suppliers including AMD, Intel, Broadcom, Arista, Cisco and Marvell.
- Customer-designed silicon and open/multi-backend software stacks.

Current primary competitor economics show meaningful scale, but the scopes are not directly comparable:

| Company and period | Relevant revenue | Relevant operating income/margin | Scope limitation |
|---|---:|---:|---|
| NVIDIA H1 FY2027 Compute & Networking | $162.850bn | $116.031bn / 71.25% | Includes GPU systems, networking, software and automotive; excludes unallocated SBC/corporate costs. |
| AMD Q3 2026 Data Center | $8.546bn | $2.882bn / 33.72% | Includes EPYC CPUs and Instinct GPUs. [AMD Q3 2026 Form 10-Q, segment table](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm) |
| Intel Q3 2026 DCAI | $7.318bn | $3.039bn / 41.53% | Primarily CPUs plus accelerators, NICs and purpose-built silicon. [Intel Q3 2026 Form 10-Q, Note 2, pp. 10–11](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm) |
| Broadcom FY2025 AI semiconductor | $20.2bn | Not separately disclosed | Custom accelerators and networking; 55% of Broadcom semiconductor revenue. [Broadcom 2026 proxy, business performance discussion](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085691/d49254ddef14a.htm) |

AMD’s Q3 Data Center revenue grew 97% year over year and Intel’s DCAI revenue grew 78%, so competitor scale is increasing even though neither filing isolates directly comparable discrete-AI-GPU revenue.

Amazon reported a combined annual revenue run rate above $10 billion for Trainium and Graviton, with 1.4 million Trainium2 chips landed and Trainium3 supply largely committed. This is primary evidence that customer-designed substitutes are operating at scale, although it combines AI accelerators and CPUs. [Amazon, FY2025 earnings exhibit, custom silicon highlights](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000002/amzn-20251231xex991.htm)

No current primary source provides a like-for-like 2026 market share across merchant GPUs, custom ASICs, complete systems and cloud services. Reporting one combined share would imply comparability that the disclosures do not support.

### Customers, channels and bargaining power

Customer concentration increased sharply:

- FY2026 direct customers represented 22% and 14% of revenue, versus 12%, 11% and 11% for the leading customers in FY2025.
- One unidentified AI research/deployment company drove a “meaningful” amount of indirect revenue through cloud customers in both FY2026 and H1 FY2027.
- Five direct customers represented 22%, 14%, 13%, 11% and 10% of receivables at July 2026.
- Accounts receivable rose from $38.466 billion in January to $63.059 billion in July.
- NVIDIA attributed part of the increase to extended payment terms on large multi-quarter investment-grade agreements. [NVIDIA FY2026 Form 10-K, customer concentration, Note 16](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm); [NVIDIA FY2027 Q2 Form 10-Q, Notes 7 and 13 and Liquidity](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

Bargaining power is mixed. CUDA and platform switching costs favor NVIDIA, but hyperscalers are financially larger, concentrate purchases, can design substitutes and generally buy by cancellable purchase order. The resulting commercial response increasingly includes investment, longer credit and infrastructure support.

### Ecosystem financing and demand quality

As of July 26, 2026, scheduled commitments were:

| Commitment | Amount |
|---|---:|
| Supply and capacity | $279bn |
| Cloud service agreements for NVIDIA R&D | $29bn |
| NVIDIA data-center leases not commenced | $25bn |
| Equity investments | $25bn |
| Capital expenditures | $8bn |
| Total scheduled commitments | $366bn |

Additional commitments comprised $36 billion of AI-cloud agreements and $20 billion of approximately 15-year data-center leases intended for reassignment to third parties.

Under the AI-cloud agreements, the partner buys NVIDIA infrastructure while NVIDIA commits to cloud capacity. The partner can stop supplying that capacity to NVIDIA and sell it to third parties at better rates; NVIDIA’s commitment declines as third parties or NVIDIA consume capacity, and NVIDIA may receive revenue share. Those contractual features contradict the strongest version of the claim that all related sales are automatically self-funded revenue. They do not eliminate counterparty, utilization, collectability or cancellation risk.

Guarantees were:

- $3.5 billion of land/power/shell guarantees for selected AI clouds, partly mitigated by $712 million held in escrow.
- Up to $105 billion on behalf of an OpenAI affiliate for approximately 4.25GW of SB Energy leases in Ohio. Nine phases begin from FY2029; exposure increases as phases complete and declines over each 20-year lease. It terminates upon specified events, including OpenAI achieving a satisfactory credit rating. The site is to host NVIDIA infrastructure subject to limited exceptions.
- Total maximum gross disclosed exposure: **$108.5 billion**. [NVIDIA FY2027 Q2 Form 10-Q, Note 10, pp. 17–19](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

This is both distribution support and contingent credit exposure, not a moat in itself.

### Suppliers and bargaining power

NVIDIA relies on:

- TSMC and Samsung for wafers.
- SK Hynix, Micron and Samsung for memory.
- CoWoS advanced packaging.
- Hon Hai/Foxconn, Wistron and Fabrinet for assembly, testing and packaging.

The supply chain remains concentrated mainly in Asia. NVIDIA’s scale provides access and the ability to reserve capacity, but the relationships are not disclosed as exclusive and rivals can use the same suppliers. Supplier bargaining power remains material because qualification is slow, advanced packaging and HBM are scarce, and NVIDIA lacks direct control over quantity, quality and timing. [NVIDIA FY2026 Form 10-K, Manufacturing and Competition, pp. 7–9](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

The $279 billion commitment secures supply but can become excess inventory or purchase-obligation expense if demand, regulation or architecture timing changes. The commitment increased $160 billion in one quarter, while inventory reached $31.575 billion.

### Unit economics and return on capital

NVIDIA does not disclose GPU units, average selling prices, bill of materials, customer acquisition cost, software ARR, churn or segment assets. A reliable per-GPU or per-customer contribution calculation therefore cannot be established.

Available economics are:

- Per $100 of TTM revenue: $74.67 gross profit, $65.21 consolidated operating profit and $63.66 reported net income (D). The last figure is distorted by investment gains.
- H1 FY2027 segment operating profit per $100 revenue: $71.25 for Compute & Networking and $45.64 for Graphics, before unallocated costs.
- FY2026 capital intensity: cash purchases of property/intangibles were only 2.80% of revenue, but that understates the capital needed by the business because foundry investment sits with suppliers, $18.497 billion of R&D was expensed, and large capacity/cloud/lease commitments are off balance sheet until recognized.

An approximate FY2026 consolidated operating return on capital is reproducible:

- Operating capital definition: receivables + inventory + prepaid operating assets − accounts payable − accrued/current liabilities + PP&E + goodwill + intangibles + net operating-lease assets.
- FY2025 year-end operating capital: **$31.421 billion (D)**.
- FY2026 year-end operating capital: **$66.701 billion (D)**.
- Average: **$49.061 billion (D)**.
- FY2026 NOPAT: `130.387 × (1 − 21.383/141.450) = $110.676bn (D)`.
- Approximate ROIC: `110.676/49.061 = 225.59% (D)`.

This confirms extraordinary capital productivity but is not a clean prospective ROIC: R&D is expensed, the consolidated tax rate includes non-operating gains and discrete items, Groq goodwill arrived late in the year, commitments are excluded and segment assets are undisclosed.

### Management and capital allocation

Jensen Huang co-founded NVIDIA in 1993 and has served continuously as CEO and director. Colette Kress has been CFO since 2013; Ajay Puri joined in 2005, Debora Shoquist in 2007 and Timothy Teter in 2017. At FY2026 NVIDIA had 42,000 employees, including 31,000 in R&D, and reported 3.7% turnover. [NVIDIA FY2026 Form 10-K, Human Capital and Executive Officers, pp. 10–12](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

Capital use demonstrates both a strong operating record and rapidly rising risk appetite:

- FY2026 R&D was $18.497 billion; H1 FY2027 R&D was $13.375 billion.
- Mellanox was acquired for $7.13 billion in 2020. FY2026 networking revenue reached $31.376 billion, but NVIDIA does not disclose standalone Mellanox cash flows, so an acquisition return cannot be calculated.
- The Groq non-exclusive license and employee transaction cost $17 billion: $13 billion paid at closing and $4 billion payable within a year. It created $14.4 billion of goodwill and $2.5 billion of intangibles; commercial return is not yet established.
- NVIDIA invested $17.444 billion in nonmarketable equities in FY2026 and another $31.005 billion in H1 FY2027.
- FY2026 buybacks were $40.4 billion for 282 million shares; H1 FY2027 buybacks were $39.8 billion for 203 million shares.
- Dividends were $974 million in FY2026 and $6.3 billion in H1 FY2027 after the quarterly dividend increased from $0.01 to $0.25.
- Common shares fell from 24.477 billion at January 2025 to 24.147 billion at July 2026 despite $10.341 billion of reported SBC expense over FY2026 and H1 FY2027.
- The company issued $25 billion of debt in June 2026 while simultaneously making investments, repurchases and ecosystem commitments.

CEO FY2026 target compensation was $35.5 million: $4.5 million cash and $31 million performance equity. Metrics were revenue, non-GAAP operating income and three-year TSR relative to the S&P 500. Export controls triggered automatic downward adjustment of the stretch revenue and operating-income goals. These incentives align management with growth, margins and shareholders, but not explicitly with owner cash flow, investment returns or counterparty risk. Huang owned 3.58% as of March 23, 2026. [NVIDIA 2026 proxy, pp. 34, 38 and 44–46](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000036/nvda-20260512.htm)

### Governance and ownership

- One common class, one vote per share; no controlling shareholder.
- BlackRock owned 7.43%, Vanguard 7.31%, Huang 3.58%, and directors/executive officers collectively 3.94% as of March 23, 2026.
- All directors except Huang were considered independent.
- NVIDIA has no board chair; Stephen Neal served as independent lead director.
- PwC has audited NVIDIA since 2004 and gave clean opinions on FY2026 financial statements and internal control.
- No restatement or auditor disagreement was disclosed.

Related-party disclosures include:

- Huang’s daughter and son received approximately $1.232 million and $1.320 million of FY2026 compensation; director Aarti Shah’s son received approximately $265,000.
- The Huang Foundation had purchased $108.3 million of CoreWeave compute for donation to research institutions. NVIDIA may provide free engineering support to certain recipients, as it does for other developers. [NVIDIA 2026 proxy, Related Person Transactions, pp. 33–34](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000036/nvda-20260512.htm)

On November 8, 2026 the board initiated an investigation overseen by independent directors and outside counsel after reports that Huang had been targeted by a foreign-intelligence effort. The board’s statement said it had no reason to believe secrets or national security were compromised and retained confidence in Huang. The investigation was unresolved at the valuation date. [NVIDIA Board, “Statement from NVIDIA Board of Directors,” November 8, 2026](https://www.globenewswire.com/news-release/2026/11/08/3398017/0/en/statement-from-nvidia-board-of-directors.html)

### Litigation and regulation

**Securities litigation.** The Northern District of California certified an investor class on March 25, 2026 in *In re NVIDIA Corporation Securities Litigation*, concerning alleged 2017–2018 misstatements about channel inventory and cryptocurrency-mining demand. Related derivative cases remain stayed. NVIDIA had accrued no loss because it viewed liability as reasonably possible but not probable; it could not estimate a possible loss or range. [NVIDIA FY2027 Q2 Form 10-Q, Note 10, pp. 19–20](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

**Export controls.** Current rules and Chinese restrictions effectively foreclose NVIDIA from wide distribution in China’s data-center compute market. H200 shipments were less than 1% of the latest quarter’s Data Center revenue and were subject to a 25% U.S. import tariff that NVIDIA had not passed to customers. The H20 and H200 charges demonstrate direct inventory consequences.

**Competition.** Regulators in the EU, U.S., U.K., China and South Korea have sought information concerning GPU sales, supply allocation, foundation models, investments, partnerships, customer/supplier contracts and strategy. France is examining GPU product-market definitions. China published a preliminary finding in September 2025 that degraded products required by U.S. controls discriminated against Chinese customers and violated Mellanox approval terms. Potential remedies and penalties remain unquantified. [NVIDIA FY2027 Q2 Form 10-Q, Risk Factors, pp. 35–38](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

**AI regulation.** The EU AI Act became effective August 1, 2024 with a multi-year transition; several U.S. state AI laws took effect January 1, 2026. These can raise model-development/compliance costs or slow customers’ deployment.

**Tax.** NVIDIA is under IRS examination for FY2023 and FY2024. Unrecognized tax benefits were $5.0 billion at July 2026, including $503 million of accrued interest and penalties.

## Outside-view leads and verification

Outside evidence was used only to identify questions, not to select assumptions or outcomes:

- Reuters reporting highlighted investor concern about “circular” ecosystem financing. The filings verify the underlying investments, cloud commitments, longer payment terms, third-party leases and guarantees. They also show contractual third-party-use reductions and independent capital-provider underwriting, so the broad allegation remains a judgment rather than a sourced fact. [Reuters, “Nvidia faces growth test as Rubin debut meets AI financing scrutiny,” August 25, 2026](https://www.investing.com/news/stock-market-news/nvidia-faces-growth-test-as-rubin-debut-meets-ai-financing-scrutiny-4874842)
- Practitioner discussions report that ROCm is improving and can approach NVIDIA performance after substantial engineering effort, while still citing software compatibility and stability friction. This is anecdotal evidence of both current CUDA switching costs and a possible erosion route; the European Commission’s customer investigation provides the primary confirmation of the current switching cost. [r/ROCm practitioner discussion, August 26, 2026](https://www.reddit.com/r/ROCm/comments/1vymi5v/we_tested_whether_software_not_hardware_is/)
- Employee reviews raise work-intensity and work-life-balance concerns. These are self-selected anecdotes and cannot establish workforce-wide conditions. NVIDIA’s 3.7% disclosed turnover is contrary evidence but does not measure burnout or succession depth. [Indeed, NVIDIA employee reviews](https://www.indeed.com/cmp/Nvidia/reviews)

## Competitive-advantage durability and erosion evidence

The moat table follows the required benefit–barrier–end-condition test. The main attacks are:

- **Rival entry and imitation:** AMD’s accelerating Instinct/ROCm roadmap, Huawei in China and hyperscaler custom ASICs.
- **Software abstraction:** PyTorch, open frameworks and multi-backend compilers can move code above CUDA-specific layers.
- **Customer power:** concentrated hyperscalers can multi-source or design their own accelerators.
- **Supplier power:** TSMC, HBM and advanced-packaging suppliers are scarce and not exclusive.
- **Regulation:** antitrust remedies could constrain bundling, allocation, partnerships or interoperability; export controls directly transfer ecosystem-building opportunity to non-U.S. rivals.
- **Technology change:** inference specialization, custom accelerators, open interconnects and annual architecture transitions can reduce the value of installed CUDA code.
- **Execution:** $279 billion of supply commitments and annual product cadence magnify a yield, demand or transition error.

## Required ending tables

### Baseline

Amounts are $ millions. Capex is purchases of property, equipment and intangibles; the additional $120 million TTM principal paid on financed property/intangibles is separately included in the owner-cash-flow bridge.

| Line | Latest fiscal year FY2026 | Current year-to-date H1 FY2027 | Prior-year year-to-date H1 FY2026 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 215,938 (S) | 177,837 (S) | 90,805 (S) | **302,970 (D)** |
| Net income attributable to common | 120,067 (S) | 118,010 (S) | 45,197 (S) | **192,880 (D)** |
| Depreciation and amortization | 2,843 (S) | 2,124 (S) | 1,280 (S) | **3,687 (D)** |
| Capex purchases | 6,042 (S) | 4,434 (S) | 3,122 (S) | **7,354 (D)** |
| Working-capital investment | 15,949 (D) | 27,164 (D) | 2,368 (D) | **40,745 (D)** |

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| CUDA code, libraries, tools and trained workforce | Switching costs and lock-in | Retained demand, reduced price sensitivity and lower cost of selling successive hardware generations | Porting existing workloads can require code changes, validation, retraining and parallel operating stacks; the EC customer investigation confirmed material switching friction | Multi-backend frameworks, automated porting or rival stacks reduce rewrite, validation and retraining cost to immaterial levels | **Structural** |
| CUDA developer and complement ecosystem | Network effects | More libraries, models, developers and deployed systems make the platform more useful, attracting further users and complements | More than 7.5 million developers use CUDA/NVIDIA tools; proprietary CUDA compatibility causes developers and complementors to target NVIDIA’s installed base | Open standards or a rival/multi-backend ecosystem reaches comparable complement breadth without NVIDIA-specific dependence | **Structural** |
| Qualified availability across clouds, OEMs, server makers and system integrators | Distribution and ecosystem control | Broad availability, faster deployment and lower customer qualification/integration cost | Platforms are available through virtually every major server maker and CSP; application engineers, qualified designs, networking and software complements are already installed | Major clouds/OEMs standardize on equally supported alternatives or regulatory remedies force equivalent access/interoperability | **Structural** |
| Integrated accelerator-networking-software development at scale | Efficient scale and entry deterrence | Spreads fixed architecture, compiler, library, systems and networking development across a large base, supporting lower unit fixed cost and high margins | Entry requires competitive silicon plus drivers, compilers, libraries, networking, systems qualification and developer support; EC found limited entry and high barriers, not merely high share | Custom-silicon and merchant rivals gain enough volume and software portability to amortize equivalent full-stack development | **Structural** |
| Issued patents and trade secrets | Protected IP | Exclusion/licensing power and protection of design and software know-how | Issued patents, NDAs, trade-secret controls and licensing arrangements currently exist; patent expirations run from March 2026 to June 2045 | Individual patent expiry, invalidation, non-enforcement, leakage or design-around; latest disclosed current-patent expiry June 2045 | **Structural** as a portfolio, though individual rights are time-boxed |

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| Blackwell/Rubin benchmark speed, energy efficiency and annual product cadence | Product merit; competitors can imitate or surpass a product generation | Current demand, margins and execution risk |
| AI infrastructure market size and growth | Market opportunity that attracts merchant and custom-chip entry | Revenue opportunity and industry cyclicality |
| Market share, revenue growth and 70%+ segment margin | Result mistaken for cause | Evidence used to test the underlying CUDA, distribution and scale mechanisms |
| Engineering talent, culture and $76.7bn cumulative R&D | Capability claim/spending without a separately measured result rivals cannot reproduce | Execution quality, succession and reinvestment needs |
| TSMC, CoWoS and HBM access | Support rivals can obtain; no exclusivity disclosed | Supply availability, supplier power and working capital |
| Cash, investment portfolio and access to debt | Cushion/diversification; it buys time but blocks no rival | Funding, excess assets and counterparty capacity |
| Ecosystem investments, longer customer terms and guarantees | Funding support, not demonstrated cheaper structural funding unavailable to rivals | Demand quality, credit exposure and future reinvestment |
| NVIDIA/GeForce brand | No measured price premium or preference isolated from CUDA/product merit | Customer-acquisition or pricing evidence if later established |
| MLPerf and other benchmark leadership | Product merit and a current result | Product competitiveness and transition execution |
| Open models, proprietary models and associated training data | Contingent/unproven; third-party/open data is available and no exclusive data advantage is quantified | Product adoption and outcome probability |
| First-mover status in accelerated computing | Head start unless protected by another barrier | Already captured through the evidenced software, ecosystem and distribution mechanisms |
| Recurring support/deferred revenue | Cushion; disclosed contractual revenue is small relative to product sales and renewal economics are missing | Revenue visibility and working-capital analysis |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| How much reported demand is independent of NVIDIA investment, credit support or committed capacity? | $98.9bn of equity assets, $25bn future equity commitments, $36bn AI-cloud commitments, $20bn third-party leases, extended customer terms and $108.5bn maximum guarantees; contracts also allow third-party use to reduce NVIDIA commitments. [Q2 FY2027 10-Q, Notes 5, 6 and 10](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) | Counterparty-by-counterparty revenue, investment and receivable disclosure; utilization and third-party sales; receivable aging; defaults, cancellations, impairments and cash collections |
| Can CUDA switching costs survive custom silicon and improving multi-backend software? | EC confirmed current code/retraining costs; AMD, Intel, Amazon and other hyperscalers are scaling alternatives. [EC Case M.11766, recitals 140–158](https://eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=CELEX%3A32024M11766) | Workload-level win/loss data, porting time/cost, competitive token economics, multi-vendor adoption and long-run accelerator/software margins |
| Are $279bn of supply commitments backed by durable end demand, or can they become excess obligations? | Commitments rose from $119bn in one quarter; inventory is $31.6bn; FY2026/H1 FY2027 contained large inventory and purchase-obligation provisions. [Q2 FY2027 10-Q, Note 10 and MD&A](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) | Firm customer commitments, cancellation/rescheduling rights, Rubin yields, inventory turns, backlog conversion and future provision/release experience |
| What is normalized earnings after removing separately valued investment gains? | TTM pre-tax equity gains are $30.552bn (D), while item-specific tax is undisclosed; investments total $98.897bn. | Investment-by-investment tax basis, realized/unrealized split, jurisdictional tax and future impairments/exits |
| How will export controls and antitrust remedies reshape the ecosystem? | China data-center compute is effectively foreclosed; H20/H200 caused $4.9bn of identified charges; broad competition inquiries and China’s preliminary Mellanox finding remain open. [Q2 FY2027 10-Q, pp. 35–38](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) | Final U.S./China licensing rules, actual licensed shipments, final competition decisions, penalties and any interoperability/allocation remedies |
| What are the findings and succession implications of the board investigation concerning Jensen Huang? | Independent-director/outside-counsel investigation began November 8; board currently reports no reason to believe secrets or national security were compromised. [NVIDIA board statement](https://www.globenewswire.com/news-release/2026/11/08/3398017/0/en/statement-from-nvidia-board-of-directors.html) | Published investigative findings, any government action, remediation and a specific CEO/senior-team succession plan |
| What does a unit of product or software actually earn after full-stack support and ecosystem costs? | NVIDIA discloses segment margins but not units, ASPs, product gross margins, software ARR/churn or segment assets. | Unit shipments/ASPs, product and software gross margins, support cost, license renewals, customer cohort retention and segment capital disclosures |