# NVIDIA Corporation (NVDA): research-stage valuation foundation

**Valuation date:** November 24, 2026, confirmed from the PowerShell shell in America/Chicago.

**Security:** NVIDIA Corporation common stock, $0.001 par value, ticker **NVDA**, listed on the **Nasdaq Global Select Market**. NVIDIA has one publicly traded common-share class; preferred stock is authorized but none was issued at January 25, 2026. [SEC Form 10-K, cover and balance sheet](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

**Status notation:** **S** = directly sourced; **D** = derived from sourced inputs; **J** = judgment. Dollar figures are USD billions unless stated otherwise.

## Core findings

NVIDIA is now overwhelmingly an AI-infrastructure company. Compute & Networking was 89.6% of FY2026 revenue, and the specialized Data Center market was 89.7%. Data Center revenue rose from $47.5 billion in FY2024 to $115.2 billion in FY2025 and $193.7 billion in FY2026. In Q3 FY2027 alone, Data Center revenue reached $107.6 billion, up 110% year over year. [FY2026 10-K, Note 16](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) [Q3 FY2027 CFO commentary, Revenue](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)

Its software and developer ecosystem remains the clearest present barrier to competition, but NVIDIA does not disclose software revenue separately. The reported economics are therefore still predominantly system and hardware economics enhanced by embedded software, rather than a separately measurable subscription business.

The financial profile is exceptional but increasingly capital- and counterparty-intensive:

- TTM revenue was **$361.808 billion**, operating income **$239.090 billion**, and GAAP net income **$226.257 billion**.
- TTM gross and operating margins were **74.92%** and **66.08%**, respectively.
- TTM net income included **$30.966 billion of pre-tax equity-security gains**, so GAAP net income is not an appropriate stand-alone operating earnings base.
- TTM working-capital investment was **$55.482 billion**, primarily from receivables, inventory, and other operating assets.
- At October 25, NVIDIA disclosed **$518 billion of contractual commitments**, up to **$32 billion of additional contingent neocloud commitments**, and **$118 billion of maximum gross guarantee exposure**. These are not recognized debt and should not be added mechanically, but they materially change the downside risk.
- NVIDIA also held a derived **$114.416 billion** of public and non-marketable equity securities, many in customers, model developers, infrastructure financiers, or ecosystem companies.

The central research issue is consequently no longer only whether AI demand grows. It is how much demand is economically independent of NVIDIA’s investments, cloud purchases, extended customer terms, guarantees, and infrastructure commitments.

## Financial baseline and calculation method

The TTM period ends October 25, 2026. Because the Q3 Form 10-Q had not yet been filed on the valuation date, TTM figures use NVIDIA’s SEC-furnished Q3 earnings exhibits:

\[
TTM = FY2026 + 9M\ FY2027 - 9M\ FY2026
\]

The Q3 figures are company-issued and SEC-hosted but unaudited. NVIDIA stated that the 10-Q would be filed in the following weeks. [Q3 FY2027 earnings exhibit, financial statements](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27pr.htm)

The complete decimal-only calculation is in [01-research-baseline.ps1](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261124T201942Z-d181/workings/01-research-baseline.ps1). It begins with a 2 + 3 = 5 decimal arithmetic check.

### Reinvestment definitions

- **Capital expenditure and purchased intangibles:** cash purchases of property, equipment, and intangible assets plus principal payments on those items. NVIDIA does not separately disclose the PP&E and purchased-intangible portions.
- **Working-capital investment:** negative of the cash-flow effects from accounts receivable, inventory, prepaid/other operating assets, accounts payable, and accrued current liabilities. Other long-term liabilities are excluded.
- **Other external reinvestment:** acquisitions net of acquired cash plus payments for the Groq technology license. Strategic equity purchases are shown separately because they are financial/ecosystem investments rather than conventional operating capex.
- **R&D:** expensed under book accounting. NVIDIA does not disclose a separate material capitalized internal-software or book R&D balance; tax capitalization of R&D creates a deferred tax asset but is not equivalent to accounting capitalization.

The TTM working-capital calculation was:

- Accounts receivable: **$47.716 billion cash use**
- Inventory: **$19.973 billion cash use**
- Prepaid expenses and other assets: **$8.126 billion cash use**
- Accounts payable: **$9.614 billion cash source**
- Accrued current liabilities: **$10.719 billion cash source**
- Net investment: **$55.482 billion**

The Q3 commentary attributed the receivable build partly to Rubin shipment timing and extended payment terms on large, multi-quarter agreements with certain investment-grade customers. DSO rose to 64 days from 60 days sequentially. [Q3 CFO commentary, Balance Sheet and Cash Flow](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)

### One-offs and normalization issues

**Equity-security gains.** Pre-tax equity gains were $8.918 billion in FY2026, $1.030 billion in FY2025, $0.238 billion in FY2024, and a derived $30.966 billion in the TTM period. They should be excluded from normalized operating earnings and valued separately with the underlying investments. Q3 alone included $1.8 billion of net equity gains, including a $1.8 billion impairment within the non-marketable portfolio. [FY2026 10-K, cash-flow statement and Notes 7–8](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) [Q3 CFO commentary, Other Income](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)

**Export-control inventory charges.** FY2026 included a $4.5 billion charge for H20 excess inventory and purchase obligations. Total inventory and excess-purchase-obligation provisions were $7.2 billion, partly offset by $1.5 billion of releases. The $4.5 billion charge is identifiable, but inventory provisions are recurrent consequences of NVIDIA’s product cadence and commitments; a full add-back would therefore be a modeling judgment rather than a clean normalization. The TTM bridge excludes the FY2026 first-quarter H20 charge because it is also subtracted with 9M FY2026. [FY2026 10-K, MD&A, Gross Margin](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

**FY2027 export-control charges.** NVIDIA reported a $0.4 billion H200 excess-inventory and purchase-obligation charge in the first half of FY2027, while the subsequent earnings reconciliation described the net first-nine-month H20 charge/release as insignificant. The gross charge and later releases should not be confused. [Q2 FY2027 10-Q, Risk Factors](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) [Q3 earnings exhibit, reconciliation footnotes](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27pr.htm)

**Groq technology arrangement.** In December 2025 NVIDIA entered into a non-exclusive license for Groq’s language-processing-unit technology and hired selected employees, but acquired no customer contracts, existing products, or Groq equity. It recorded $14.4 billion of goodwill and $2.5 billion of developed technology. Consideration was $13.0 billion at closing plus $4.0 billion payable within one year. TTM cash paid was a derived $15.944 billion. This is substantial technology reinvestment and not an ordinary recurring operating expense. [FY2026 10-K, Note 2](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

**SBC.** TTM stock-based compensation was $7.675 billion. It is a recurring employee cost and should not be treated as a free add-back without recognizing dilution or an equivalent replacement cash cost.

**Comparability.** FY2027 is a 53-week year, with a 14-week fourth quarter. NVIDIA also changed its market-platform presentation in FY2027 and changed its non-GAAP treatment of SBC, so prior non-GAAP histories are not fully comparable. [FY2026 10-K, Note 1](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

## Debt, liquidity, commitments, and share count

### Debt

NVIDIA issued $25.0 billion of senior unsecured notes in June 2026 and repaid the $1.0 billion 2026 notes during Q3. At October 25, debt had a carrying value of **$32.371 billion** and derived face principal of **$32.500 billion**. There was no short-term debt. [Q2 FY2027 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) [Q3 earnings exhibit, balance sheet](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27pr.htm)

| Calendar maturity | Principal | Coupon tranches |
|---|---:|---|
| 2028 | $4.750B | $3.500B at 4.25%; $1.250B at 1.55% |
| 2029 | $3.500B | 4.35% |
| 2030 | $1.500B | 2.85% |
| 2031 | $5.250B | $4.000B at 4.50%; $1.250B at 2.00% |
| 2033 | $3.500B | 4.75% |
| 2036 | $4.000B | 4.95% |
| 2040 | $1.000B | 3.50% |
| 2046 | $3.000B | 5.55% |
| 2050 | $2.000B | 3.50% |
| 2056 | $3.500B | 5.625% |
| 2060 | $0.500B | 3.70% |
| **Total** | **$32.500B** | **Derived** |

Cash plus marketable debt securities were $53.512 billion, producing **$21.141 billion of net cash before equity investments**. That conventional net-cash measure does not capture the commitments or guarantees below.

### Contractual and contingent exposure

At October 25, 2026:

| Exposure | Amount | Status |
|---|---:|---|
| Supply and capacity commitments | $390B | Contractual; primarily multi-year memory procurement |
| Cloud-service agreements | $28B | Contractual |
| Uncommenced data-center leases | $74B | Contractual; leases expected to commence FY2027–FY2033 |
| Equity-investment commitments | $20B | Contractual |
| Capex commitments | $6B | Contractual |
| **Total disclosed future commitments** | **$518B** | Derived sum/check |
| Neocloud agreements | Up to $32B | Additional and contingent on financing/deployment/acceptance |
| Land, power, and shell guarantees | $3.5B | Gross maximum |
| SB Energy/OpenAI credit support | $105.0B | Gross maximum, phased as buildings enter service |
| Power and systems credit support | $9.5B | Gross maximum |
| **Total guarantee exposure** | **$118.0B** | Derived sum/check |

These amounts are not equivalent to current liabilities. Lease obligations may be assigned, contingent commitments may never activate, and guarantees decline with counterparty payments. Nevertheless, they expose NVIDIA to demand, credit, construction, power, and refinancing risks that are not visible in ordinary net debt. [Q3 CFO commentary, Commitments and Guarantees](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)

### Investments and potential demand circularity

At October 25 NVIDIA held:

- $44.219 billion of current marketable equity securities;
- $4.669 billion of longer-term publicly held securities subject to lockups;
- $65.528 billion of non-marketable securities;
- derived public plus private equity securities of **$114.416 billion**.

During the first nine months of FY2027 it purchased $58.1 billion of equity securities, while non-marketable-security net additions were $46.436 billion. NVIDIA states that its private investments include AI model makers that buy NVIDIA products directly or through cloud providers. It has also committed to buy cloud services and, under some neocloud arrangements, earns revenue from an upfront infrastructure sale and potentially from subsequent revenue sharing. [Q3 supplemental financial information](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/supplementalfinancialinfor.htm) [FY2026 10-K, Investments and Commitments](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

**Judgment:** this does not establish improper revenue recognition or artificial sales. It does mean that gross customer demand, customer financing, NVIDIA’s investment portfolio, and NVIDIA’s own cloud and lease commitments are increasingly interdependent. The economic independence and return on capital of these arrangements are important unresolved valuation questions.

### Diluted shares

The latest disclosed diluted weighted-average share count was **24.186 billion** for Q3 FY2027. The latest exact point-in-time common count in a filed 10-Q was 24.147 billion at July 26, before $22.122 billion of Q3 repurchases and later issuances/withholding. Because the Q3 Form 10-Q was not yet available, **24.186 billion is the best disclosed diluted valuation base**, but it is not an exact November 24 point-in-time count. [Q3 earnings exhibit, per-share reconciliation](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27pr.htm) [Q2 FY2027 10-Q, shareholders’ equity](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

## How the business works

### Compute & Networking

This segment sells integrated accelerated-computing infrastructure:

- GPUs, CPUs and DPUs;
- NVLink, InfiniBand and Ethernet adapters, switches, cables and networking software;
- rack-scale systems, modules, boards, and supercomputers;
- CUDA, CUDA-X libraries, models, APIs, SDKs and application frameworks embedded in the platform;
- paid NVIDIA AI Enterprise and vGPU licenses;
- automotive DRIVE compute, software, development systems and services.

Direct customers include OEMs, ODMs, system integrators, distributors, cloud providers and AI model makers. Indirect customers include hyperscalers, AI clouds, enterprises, public-sector entities and AI laboratories. Revenue is mainly earned from hardware or integrated-system delivery; software and service revenue is not separately disclosed. [FY2026 10-K, Business, pp. 4–7](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

FY2026 Compute & Networking revenue was $193.479 billion and segment operating income was $130.141 billion, a derived **67.26% segment margin**. Revenue increased 67%; Data Center compute grew 59% and networking 142%, driven by Blackwell and the NVLink, Ethernet and InfiniBand ramps.

Q3 FY2027 Compute & Networking revenue was $106.0 billion. Under the new market presentation:

- Hyperscale revenue was $60.1 billion;
- AI Clouds, Industrial & Enterprise was $47.5 billion;
- combined Data Center revenue was $107.6 billion;
- Edge Computing was $8.2 billion.

The market-platform presentation crosses reportable segments and therefore does not reconcile one-for-one to Compute & Networking. [Q3 CFO commentary, segment and platform tables](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)

### Graphics

Graphics sells:

- GeForce RTX desktop and notebook GPUs;
- GeForce NOW cloud gaming;
- console SoCs and development services;
- RTX/RTX PRO workstation GPUs and related software for design, engineering and content creation.

FY2026 revenue was $22.459 billion, up 57%, and segment operating income was $9.156 billion, a derived **40.77% segment margin**. Specialized-market revenue was $16.042 billion for Gaming and $3.191 billion for Professional Visualization. The remaining Graphics/Compute classification differences arise because specialized markets and accounting segments are different views of the business.

Gaming demand depends on product cycles, channel inventories, PC and memory prices, game support, and performance per dollar. Professional Visualization depends on workstation demand and software vendors optimizing applications for RTX.

### Specialized-market movement

| Specialized market | FY2026 revenue | FY2025 revenue | FY2024 revenue | FY2026 movement |
|---|---:|---:|---:|---|
| Data Center | $193.737B | $115.186B | $47.525B | +68%; Blackwell compute and networking |
| Gaming | $16.042B | $11.350B | $10.447B | +41%; Blackwell GeForce |
| Professional Visualization | $3.191B | $1.878B | $1.553B | +70%; Blackwell workstations and DGX Spark |
| Automotive | $2.349B | $1.694B | $1.091B | +39%; DRIVE adoption |
| OEM and Other | $0.619B | $0.389B | $0.306B | +59% |

All figures are sourced from [FY2026 10-K, Note 16](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm).

### Unit and customer economics

NVIDIA does **not** disclose GPU or rack volumes, average selling prices, bill-of-material costs, software attach rates, utilization, or gross profit per customer. It also does not split growth between price, units and system content. Segment margins and product-mix commentary are therefore the best available proxies.

FY2026’s two largest direct customers represented 22% and 14% of revenue, equivalent to derived revenue of approximately **$47.506 billion** and **$30.231 billion**. During the first half of FY2027, three direct customers represented 16%, 15% and 13% of revenue. NVIDIA also estimated that one AI research and deployment company contributed a meaningful amount indirectly through cloud-service purchases, but did not identify or quantify it. [FY2026 10-K, Note 16, Concentration of Revenue](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) [Q2 FY2027 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

This concentration can work in both directions: scarce supply and differentiated performance support pricing, while a small number of very large customers have the resources and incentive to develop custom accelerators or negotiate more aggressively.

## Industry position and competition

A precise accelerator-industry size or NVIDIA unit share cannot be established from audited primary disclosures because:

- NVIDIA does not disclose units, ASPs or market share;
- the relevant market has expanded from chips to complete racks, networking, software, power and financing;
- hyperscalers’ internal accelerators are not usually sold externally;
- market-platform classifications have changed.

The directly observable lower bound is NVIDIA’s own $193.7 billion FY2026 Data Center revenue and $107.6 billion Q3 FY2027 Data Center revenue. NVIDIA management estimated that the top five hyperscalers’ total capex would approach $800 billion in calendar 2026 and $1.3 trillion in 2027. That is management judgment, not an audited market-size figure and not all of the spending is addressable by NVIDIA. [NVIDIA Q2 FY2027 earnings call transcript, p. 3](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf)

NVIDIA identifies the following competitors:

- GPU and accelerator suppliers: AMD, Huawei and Intel;
- hyperscaler/custom chips: Alphabet, Amazon, Microsoft, Alibaba, Baidu and Huawei;
- CPUs: Amazon, Huawei and Microsoft;
- automotive and embedded SoCs: Ambarella, AMD, Broadcom, Intel, Qualcomm, Renesas, Samsung and Tesla;
- networking: AMD, Arista, Broadcom, Cisco, HPE, Huawei, Intel, Lumentum and Marvell.

The economically important alternative is not only another merchant GPU. It is a customer-designed ASIC that is cheaper for a stable, high-volume workload, even if it has less general programmability.

## Suppliers and operating leverage

NVIDIA uses a fabless manufacturing model:

- TSMC and Samsung manufacture wafers;
- SK Hynix, Micron and Samsung supply memory;
- CoWoS is used for advanced packaging;
- Hon Hai/Foxconn, Wistron and Fabrinet perform assembly, testing, packaging or final-system work.

This avoids the fixed cost of owning fabs and lets NVIDIA focus on architecture and software, but exposes it to foundry, HBM, packaging, geopolitical and supplier-pricing risk. [FY2026 10-K, Manufacturing, pp. 7–8](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

The $390 billion of supply commitments provides evidence of scale and access, but is not itself a moat: it becomes a barrier only while components are scarce and underlying demand remains sufficient. Otherwise it becomes a source of inventory provisions and purchase-obligation losses.

## Leadership, incentives, and governance

As of the valuation date, Jensen Huang was again President, CEO and a director. The unusual sequence was:

- November 8: the board initiated an independent investigation after reports that Huang had been targeted by a foreign-intelligence effort; it stated it had no reason at that point to believe secrets or national security had been compromised.
- November 11–12: Huang resigned; CFO Colette Kress became interim CEO and Harvey Jones became independent board chair.
- November 23: the board unanimously reinstated Huang after discussions with him and input from senior U.S. government officials. The board said the independent investigation would continue.
- The board also established a National Security and Export Control Committee and began searching for a Chief Compliance Officer reporting to the Nominating and Corporate Governance Committee.

The reinstatement was announced in an NVIDIA press release one day before the valuation date; no corresponding new SEC filing had appeared in the reviewed sources. [NVIDIA, November 8 board statement](https://investor.nvidia.com/news/press-release-details/2026/Statement-from-NVIDIA-Board-of-Directors/) [SEC November 12 Form 8-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000082/nvda-20261111.htm) [NVIDIA, November 23 reinstatement announcement](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Board-Reinstates-Jensen-Huang-as-President-CEO-and-Board-Director/default.aspx)

Huang beneficially owned 870.6 million shares, or 3.58%, at the proxy measurement date. FY2026 executive incentives used revenue, non-GAAP operating income and three-year TSR relative to the S&P 500. Approximately 96% of the CEO’s target compensation and 48% of other named executives’ target compensation depended on corporate performance. [SEC 2026 proxy, Beneficial Ownership and Compensation Discussion](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000036/nvda-20260512.htm)

**Judgment:** founder ownership and performance pay align management with shareholder value, but revenue and non-GAAP operating-income incentives do not directly measure return on the rapidly growing investments, commitments and guarantees.

## Regulation, litigation, and acquisition risk

**Export controls.** NVIDIA reported that it was effectively foreclosed from China’s data-center compute market at the end of FY2026. It shipped $2.4 billion of Hopper Data Center products to China in Q3 FY2027, but assumed no China Data Center compute revenue in its Q4 outlook. Export restrictions can strand inventory, encourage foreign ecosystems, and make customers design out U.S. chips. [FY2026 10-K, Government Regulation and Risk Factors](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) [Q3 CFO commentary](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)

**Antitrust and competition inquiries.** NVIDIA has received information requests from regulators in the United States, European Union, United Kingdom, China and South Korea covering product sales, supply allocation, foundation models, investments, partnerships and market practices. China’s regulator preliminarily found in September 2025 that compliance with U.S. controls may have violated conditions attached to the Mellanox acquisition. No quantified probable loss was disclosed. [Q2 FY2027 10-Q, Part II Risk Factors](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

**Securities litigation.** A federal court certified a class of investors who acquired shares between August 10, 2017 and November 15, 2018 in litigation concerning cryptocurrency demand and channel inventory. Damages remain unspecified. [Q2 FY2027 10-Q, Note 10, Litigation](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

**Hugging Face.** NVIDIA agreed to acquire Hugging Face for approximately $11.9 billion payable to stockholders plus up to $1.0 billion of employee retention awards. Closing requires regulatory approvals and was expected in the first half of 2027. NVIDIA committed to keeping the platform open and supporting other silicon vendors, which limits some obvious foreclosure strategies and may be relevant to antitrust review. [SEC September 2, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm)

## Source register

All sources were retrieved November 24, 2026.

1. **U.S. SEC, “NVIDIA Corporation Form 10-K for the fiscal year ended January 25, 2026,” filed February 25, 2026.** Exact locations: Part I Item 1, Business, pp. 4–10; Item 7, MD&A, pp. 36–44; consolidated statements, pp. 51–55; Notes 2–17, pp. 60–79. [Filing](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)
2. **U.S. SEC, “NVIDIA Corporation Form 10-Q for the quarter ended July 26, 2026,” filed August 26, 2026.** Exact locations: financial statements, pp. 3–8; Note 9, Debt; Note 10, Commitments and Contingencies; Note 13, Segment Information; Part I Item 2; Part II Item 1A. [Filing](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)
3. **U.S. SEC/NVIDIA, “NVIDIA Announces Financial Results for Third Quarter Fiscal 2027,” Exhibit 99.1 to Form 8-K, November 17, 2026.** Exact locations: Condensed Consolidated Statements of Income, Balance Sheets and Cash Flows; GAAP/non-GAAP reconciliation. [Exhibit](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27pr.htm)
4. **U.S. SEC/NVIDIA, “CFO Commentary on Third Quarter Fiscal 2027 Results,” Exhibit 99.2, November 17, 2026.** Exact locations: Revenue by Reportable Segments; Revenue by Market Platform; Commitments; Additional Commitments; Guarantees; Balance Sheet and Cash Flow. [Exhibit](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)
5. **U.S. SEC/NVIDIA, “Supplemental Financial Information for the Quarter Ended October 25, 2026,” Exhibit 99.3.** Exact locations: cash equivalents and securities; non-marketable securities; inventory; geographic revenue. [Exhibit](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/supplementalfinancialinfor.htm)
6. **U.S. SEC, “NVIDIA Corporation 2026 Definitive Proxy Statement,” filed May 12, 2026.** Exact locations: Beneficial Ownership table; Compensation Discussion and Analysis; performance metrics and goals. [Proxy](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000036/nvda-20260512.htm)
7. **NVIDIA Investor Relations, board and leadership announcements dated November 8, 10, 12 and 23, 2026.** Exact locations: investigation announcements, CEO transition, reinstatement, new board committees and compliance-officer search. [Initial statement](https://investor.nvidia.com/news/press-release-details/2026/Statement-from-NVIDIA-Board-of-Directors/) [Reinstatement](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Board-Reinstates-Jensen-Huang-as-President-CEO-and-Board-Director/default.aspx)
8. **U.S. SEC, “NVIDIA Corporation Form 8-K,” September 2, 2026.** Exact location: Item 8.01, Hugging Face transaction terms and risks. [Filing](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm)
9. **NVIDIA, “Q2 FY2027 Earnings Call Corrected Transcript,” August 26, 2026.** Exact location: management discussion, p. 3, hyperscaler backlog and capex estimate. [Transcript](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf)

## Required ending tables

### Baseline

| Line | Trailing twelve months | Latest fiscal year | Prior fiscal year | Two fiscal years ago |
|---|---:|---:|---:|---:|
| Period | Through Oct. 25, 2026 | FY2026, Jan. 25, 2026 | FY2025, Jan. 26, 2025 | FY2024, Jan. 28, 2024 |
| Revenue | **$361.808B D** | $215.938B S | $130.497B S | $60.922B S |
| Gross margin | **74.92% D** | 71.1% S | 75.0% S | 72.7% D |
| Operating income | **$239.090B D** | $130.387B S | $81.453B S | $32.972B S |
| Operating margin | **66.08% D** | 60.38% D | 62.42% D | 54.12% D |
| Net income | **$226.257B D** | $120.067B S | $72.880B S | $29.760B S |
| D&A | **$4.190B D** | $2.843B S | $1.864B S | $1.508B S |
| Capex and purchased intangibles, cash paid | **$10.291B D** | $6.143B D | $3.365B D | $1.143B D |
| Working-capital investment | **$55.482B D** | $17.793B D | $10.604B D | $4.236B D |
| SBC | **$7.675B D** | $6.386B S | $4.737B S | $3.549B S |
| R&D expense, not capitalized | **$26.341B D** | $18.497B S | $12.914B S | $8.675B S |
| Acquisitions, net of cash acquired | **$3.196B D** | $1.535B S | $1.007B S | $0.083B S |
| Groq technology-license cash paid | **$15.944B D** | $13.000B S | — | — |
| Other external reinvestment: acquisitions plus Groq | **$19.140B D** | $14.535B D | $1.007B D | $0.083B D |
| Private ecosystem investments, net additions | TTM not derivable; **9M FY2027 $46.436B S** | $17.444B S | $1.309B S | Not separately disclosed |
| Pre-tax equity-security gains | **$30.966B D** | $8.918B S | $1.030B S | $0.238B S |
| Debt carrying value, period end | **$32.371B S at Oct. 25** | $8.468B S | $8.463B S | Not reproduced |
| Diluted shares | **24.186B S, Q3 weighted average** | 24.514B S | 24.804B S | 24.940B S |
| Material normalization items | Equity gains; $0.4B H200 charge/release effects; acquisition/legal costs | $4.5B H20 charge; equity gains; Groq accounting | Equity gains and inventory provisions | Equity gains and inventory provisions |

### Segments

| Segment (unallocated costs as a row) | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Compute & Networking | Data Center GPUs, CPUs, DPUs, rack systems, NVLink, InfiniBand/Ethernet, AI software and licenses, and DRIVE automotive hardware/software. Earns principally from product/system delivery plus licenses, support and development arrangements; hardware/software split not disclosed. | **$193.479B S** | $116.193B S | **$130.141B S** |
| Graphics | GeForce gaming GPUs, GeForce NOW, console SoCs/development services, and RTX/RTX PRO workstation graphics. Earns through GPU/system sales, cloud-gaming services and development arrangements. | **$22.459B S** | $14.304B S | **$9.156B S** |
| Unallocated costs | No revenue; SBC, corporate infrastructure/support, acquisition costs and other enterprise items excluded from segment profit. | — | — | **$(8.910)B D** |
| Consolidated | Sum of segment revenue and operating income after unallocated costs. | **$215.938B S** | $130.497B S | **$130.387B S** |

### Moats

| Item | Segment (or whole company) | Bucket (or Other: mechanism) | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|---|
| CUDA and developer ecosystem | Whole company, strongest in Compute & Networking | Customer captivity | Supports adoption, repeat platform use and premium system economics | More than 7.5 million developers; accumulated CUDA libraries, frameworks, trained personnel and optimized applications create switching and retraining costs | Hardware abstraction, open standards or rival compatibility make backend choice economically interchangeable; developers migrate at scale | **Structural** |
| Full-stack compute/network/software co-design | Compute & Networking | Scarce resources and know-how | Higher performance and lower customer total cost can protect price, volume and margins | Coordinated design across GPU, CPU, DPU, NVLink, networking, systems, compilers and libraries; rapid platform cadence | Rivals or customers match workload-level price/performance and reliability, or standards let customers substitute individual layers without performance loss | **Outcome-dependent** |
| Shared architecture and operating scale | Whole company | Cost and scale | Spreads R&D and software across Data Center, graphics, automotive and edge; can improve time-to-market and unit economics | Very large revenue base, supplier relationships and ability to fund reusable architecture/software | Demand falls below committed capacity, platform reuse weakens, suppliers capture the economics, or rivals achieve comparable volumes | **Outcome-dependent** |
| Scarce supply reservation | Compute & Networking | Cost and scale | Can improve availability of HBM, packaging and systems during shortages | Volume and willingness to make multi-year commitments; $390B of supply commitments at October 25 | Capacity ceases to be scarce, suppliers favor rivals, or commitments exceed end demand and become inventory losses | **Outcome-dependent** |
| Platform distribution and qualification | Whole company | Strategic position | Shortens customer deployment time and broadens reach without owning fabrication or all system assembly | Availability through major CSPs, server makers, ODMs, integrators and ISVs; design support and reference systems | Large customers vertically integrate, alternative standards become dominant, or channel partners qualify competing platforms equally | **Outcome-dependent** |
| RTX/DLSS application support and brand | Graphics | Customer captivity | Supports GeForce demand and premium gaming/workstation pricing | Installed user base, game and application optimization, DLSS/RTX features and developer relationships | Competitors match application support and performance, or gaming/workstation workloads move to interchangeable cloud or integrated solutions | **Outcome-dependent** |
| Patents and trade secrets | Whole company | Legal and regulatory position | Protects specific designs, implementation knowledge and licensing value | Patents, proprietary rights, trade secrets and employee/third-party confidentiality arrangements; current patents expire from 2026 through 2045 | Patent expiry, workarounds, invalidation, leakage or weak foreign enforcement | **Time-boxed** |

### Open questions

| Question | Evidence so far | What would settle it |
|---|---|---|
| How much AI-infrastructure demand is independent of NVIDIA financing and support? | $58.1B of 9M equity purchases, $518B of commitments, $32B of contingent neocloud commitments, $118B of guarantees, cloud purchases, revenue sharing, and extended customer payment terms | Counterparty-level disclosure; customer third-party revenue and utilization; independent financing terms; defaults; returns on investments; revenue excluding NVIDIA-supported counterparties |
| Are the $390B supply commitments an availability advantage or future stranded cost? | Commitments rose from $119B to $279B to $390B in two quarters; prior export controls caused large inventory and purchase-obligation charges | Cancellation terms, customer deposits/backlog, architecture allocation, HBM and packaging utilization, and future inventory provisions |
| What are the true unit, price and customer economics? | No unit volumes, ASPs, bill of materials, software attach, utilization or customer gross profit are disclosed; Compute & Networking segment margin was 67.3% | Unit and system shipments, ASP/mix bridge, software revenue, service obligations, customer ROI and utilization |
| How durable is CUDA captivity against custom accelerators and open software layers? | More than 7.5M developers and broad CSP/server support, but the largest customers design internal chips and have large financial resources | Workload-level accelerator share, developer surveys, porting costs, software revenue/renewal, and comparable inference/training economics |
| Can present margins survive system mix and rapid product transitions? | TTM gross margin was 74.9%; FY2026 margin fell on full-rack mix and H20 charges; Rubin’s initial ramp reduced Q3 margin slightly | Margin by architecture and system level, BOM and warranty data, networking/software mix and mature Rubin margins |
| What is the final governance and national-security outcome? | Huang was reinstated November 23, but the independent investigation continues; a National Security and Export Control Committee and CCO role were created | Final independent report, government conclusions, CCO appointment, any remedial actions and subsequent SEC disclosure |
| What long-run access to China and other controlled markets remains? | NVIDIA had been effectively excluded from China Data Center compute, shipped $2.4B of Hopper products there in Q3, and assumed zero China Data Center compute revenue in Q4 guidance | Stable U.S. export rules, licensing outcomes, PRC import approval, compliant product competitiveness and regulator treatment of Mellanox conditions |
| Will the Hugging Face transaction preserve or weaken ecosystem neutrality? | $11.9B pending purchase plus up to $1B retention; NVIDIA promised continued openness and support for other silicon | Regulatory decision, closing terms, post-closing access rules, developer behavior and monetization disclosure |