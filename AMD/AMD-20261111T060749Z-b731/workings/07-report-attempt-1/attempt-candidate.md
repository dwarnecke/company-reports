# Advanced Micro Devices, Inc. — Equity Valuation Report

**Security:** Advanced Micro Devices, Inc. common stock, $0.01 par value, ticker AMD, Nasdaq Global Select Market  
**Valuation date:** November 11, 2026  
**Quote date:** November 10, 2026 regular-session close  
**Currency:** U.S. dollars

Every outcome values owner cash flow after stock-based compensation expense over ten annual periods plus a terminal value, discounted at the common discount rate $r$ defined below. The share count remains constant at 1,668 million, while debt is maintained at 11.0482% of operating invested capital through net borrowing equal to that share of net investment.

## 1. Valuation Summary

The probability-weighted fair value is **\$157 per share**.

| Outcome | Probability | Value per share | Resolved by |
|---|---:|---:|---|
| Broad platform | 30% | **\$286** | Preliminary deployments by P3; independent repeat-generation test by P5; current-generation customer and channel persistence at P10 |
| Concentrated scale | 37% | **\$150** | First deployments and warrant vesting in P1–P3; repeat and customer-concentration evidence by P5; anchor persistence at P10 |
| Core fallback | 21% | **\$69** | Failure of the Broad platform and Concentrated scale tests at P5 and P10 without a retrenchment or capital-structure trigger |
| Operating retrenchment | 10% | **\$12** | Any P1–P10 test at which the specified commitment-damage or three-period negative-owner-cash trigger occurs |
| Balance-sheet break | 2% | **\$0.00** | Any P1–P10 legal, payment, going-concern or forced-recapitalization trigger |

The discount rate is the **4.98%** U.S. Treasury nominal ten-year par yield observed November 10, 2026, plus Damodaran’s **4.41%** trailing-12-month adjusted-payout implied U.S. equity risk premium observed November 1, 2026, producing $r=9.39\%$ for every outcome. Sources are the [U.S. Treasury Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Damodaran’s Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

As a judgment, a market participant could use an AMD-specific cost of equity around **10%–12%**, approximately one to three percentage points above $r$, because low financial leverage is offset by semiconductor cyclicality, customer concentration, rapid substitution and the lack of a demonstrated structural moat. A blended cost of debt and equity would normally be below that pure equity cost, but the required valuation convention uses the equity rate alone. Section 6 shows the available one-factor rate diagnostics; corrected outcome-level ±100 basis-point sensitivities were not recorded.

AMD closed at **\$515** in the regular session on November 10, 2026, in U.S. dollars, according to [StockAnalysis historical data supplied by S&P Global Market Intelligence](https://stockanalysis.com/stocks/amd/history/). The quote is above the modeled range of **\$0.00 to \$286**. It did not influence the outcomes, probabilities or cash-flow assumptions. The gap could reflect a lower market discount rate, a longer period of excess returns, stronger accelerator economics, a longer explicit forecast horizon, or different share and funding conventions.

The principal valuation driver is whether initial AI deployments become independently funded, repeat demand across customers and product generations. Large signed or announced anchor deployments support substantial scale, but customer warrants, investments, guarantees, leases and cloud-capacity support make cash conversion and economic independence uncertain. EPYC server CPUs, embedded design-ins and semi-custom platforms provide a credible fallback, while the purchase commitments and infrastructure exposure make a solvent retrenchment path material. Terminal economics are deliberately constrained: no outcome receives perpetual return on new capital above the 9.39% discount rate. The largest limitation is disclosure. AMD does not report accelerator units, ASPs, product gross margins, customer incentives, yields, HBM and packaging costs or segment capital. The 1,668-million-share denominator is also a forecasted quarterly weighted average rather than an observed valuation-date diluted count; V1 records that unresolved issue.

## 2. Business Overview

AMD is a fabless semiconductor designer. It sells processors, accelerators, adaptive devices, software and system-level intellectual property while relying on external foundries and assembly, packaging and test partners.

Data Center includes Instinct accelerators, EPYC server CPUs, GPUs and APUs, DPUs, AI NICs, FPGAs and adaptive SoCs. Its economics depend on product volume and mix, ASPs, foundry yield, HBM and advanced-packaging availability, software adoption, product cadence and customer infrastructure readiness. TTM Data Center revenue was \$26.42 billion, approximately 58% of consolidated revenue, with a reported segment margin of 31.6%. That margin excludes major corporate costs, stock compensation and acquisition-related amortization.

Client and Gaming sells desktop and notebook CPUs, APUs, chipsets, discrete GPUs and semi-custom SoCs. Standard products are generally shipment-based and distributor arrangements can include rebates, returns and price protection. Semi-custom programs earn engineering fees and chip revenue over a platform generation. Embedded sells CPUs, APUs, FPGAs, system-on-modules and adaptive SoCs; qualification and redesign costs make revenue more persistent during a customer program.

AMD usually lacks long-duration customer minimums. Remaining performance obligations with an initial duration longer than one year were only \$246 million in September 2026. OpenAI and Meta agreements are economically larger but milestone-dependent, while Anthropic and Microsoft deployments add breadth without yet establishing independent repeat demand. No customer exceeded 10% of 2025 revenue, but that period predates the current AI ramp.

Supplier power is substantial. AMD depends on TSMC for leading-edge CPU, GPU, FPGA and adaptive-SoC wafers, with concentrated HBM, substrate and advanced-packaging supply. These inputs cannot be replaced quickly. Hyperscalers also have bargaining power because they can design proprietary accelerators and CPUs or use AMD as a second source.

Owner cash flow is driven by Data Center units and mix, foundry and memory costs, R&D cadence, inventory and supplier prepayments, receivable collection, infrastructure support, customer warrants, acquisitions, export controls and net borrowing.

Lisa Su has led AMD since 2014 and is both CEO and board chair; Nora Denzel is lead independent director. Compensation is heavily equity-based and also uses adjusted revenue, earnings and cash metrics. AMD has one common class, no controlling shareholder and an unqualified audit opinion. No material legal proceeding was reported in Q3 2026. Regulatory exposure is concentrated in advanced-computing export controls, tariffs and customer-side AI regulation.

## 3. Competitive Moat

| Bucket | Moat | Benefit | Barrier | Durability class | End condition |
|---|---|---|---|---|---|
| Protected IP | Issued patents and trade secrets | Can protect differentiation, pricing and negotiating leverage; the benefit is not separately quantified | Approximately 12,600 issued patents, contracts and existing trade secrets | Outcome-dependent | Expiry, invalidation, design-around, disclosure, cross-licensing, substitution or technology displacement |
| Cornered resource | Intel patent cross-license | Provides legal freedom to design, outsource and sell covered compatible processors | Paid-up, worldwide, non-transferable licence; a rival needs separate rights | Time-boxed | Expiry of the final covered patent or earlier contractual termination |
| Switching costs | Embedded and adaptive-product design-ins | Retains demand and supports pricing during a customer product life | Qualification, redesign, software, validation and certification costs | Time-boxed to each program | Redesign, requalification, program end, ASIC substitution or rival replacement |
| Switching costs | Semi-custom platform generation | Produces engineering and chip revenue after incorporation into a customer platform | Deep co-design, non-cancellable custom orders and high mid-generation redesign cost | Time-boxed to each platform generation | Platform replacement, program failure or a rival design win |

The evidence does **not establish a structural moat** capable of supporting perpetual returns above the discount rate.

Patent expiry, design-around and industry cross-licensing attack the protected-IP barrier. Customer platform redesign windows erode embedded and semi-custom switching costs. CUDA-specific optimization, custom accelerators and open software frameworks attack accelerator retention. Foundry, HBM and packaging suppliers can capture product economics, while export controls and customer incentives reduce realized pricing.

ROCm, product performance, announced customers, current market share, purchase commitments and the scale of the AI opportunity are not moats. They enter product adoption, operating economics and outcome probabilities. Following R1, the terminal economics in Section 7 cap return on new capital at the discount rate for Broad platform, Concentrated scale and Core fallback.

## 4. Financial Analysis

Amounts are USD millions.

| Line | FY2025 | 9M2026 | 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 34,639 | 35,166 | 24,369 | **45,436** |
| Gross profit | 17,152 | 18,829 | 11,575 | **24,406** |
| Operating income | 3,694 | 6,298 | 1,942 | **8,050** |
| Net income attributable to common | 4,335 | 6,108 | 2,824 | **7,619** |
| Ordinary D&A | 750 | 666 | 556 | **860** |
| Acquired-intangible amortization | 2,254 | 1,629 | 1,697 | **2,186** |
| Total D&A | 3,004 | 2,295 | 2,253 | **3,046** |
| Capex | 1,012 | 1,845 | 782 | **2,075** |
| Working-capital investment | 2,378 | 3,631 | 1,845 | **4,164** |
| SBC expense | 1,638 | 1,513 | 1,152 | **1,999** |
| R&D | 8,091 | 7,728 | 5,761 | **10,058** |
| Cash acquisitions | 1,760 | 129 | 1,716 | **173** |
| Long-term investments | 502 | 1,082 | 432 | **1,152** |
| Debt proceeds | 2,441 | 4,726 | 2,441 | **4,726** |
| Debt repayments | 950 | 875 | 950 | **875** |
| Net borrowing | 1,491 | 3,851 | 1,491 | **3,851** |
| Owner cash before acquisitions and investments | — | — | — | **8,277** |
| Owner cash after acquisitions and investments | — | — | — | **6,952** |

TTM net income contains a \$1.10 billion warrant-liability loss, \$897 million of investment gains, a \$918 million discrete stock-compensation tax benefit and a \$106 million discontinued-operations loss. Reported segment margins also exclude \$4.28 billion of TTM All Other expense, principally stock compensation and acquired-intangible amortization. These items make both reported net income and segment margins poor direct proxies for sustainable owner cash.

Acquired-intangible amortization accounts for most D&A and declines over the filed amortization schedule. Physical capex was only 4.6% of TTM revenue, but this understates economic reinvestment because AMD funds strategic investments, cloud capacity, partner infrastructure, guarantees and supply commitments outside reported capex.

Working-capital intensity increased sharply. Inventory rose by \$3.54 billion during the first nine months of 2026, and the TTM working-capital investment was 9.2% of revenue. This is consistent with a large product ramp but also creates obsolescence and write-down risk if demand or product cadence disappoints.

SBC remains an expense in every outcome and is not added back. The share count is held constant under the valuation convention, although customer warrants and acquisition consideration create unresolved economic dilution.

AMD had \$7.13 billion of debt principal, fixed-rate maturities extending from 2028 to 2052, a \$5 billion undrawn revolver and a \$5.5 billion commercial-paper program. That liquidity is balanced against \$48.76 billion of unconditional purchase commitments, \$6.2 billion of cloud-capacity commitments, \$13.3 billion of future partner leases and \$8.5 billion of maximum guarantees. The categories may overlap and therefore cannot be summed mechanically.

## 5. Outcomes

### Partition rule

1. **Balance-sheet break first.** Assign this outcome upon bankruptcy, liquidation, creditor impairment, an uncured payment default, uncured substantial doubt about going concern, or a forced recapitalization leaving existing common holders with less than 50% of voting and economic ownership.

2. **Operating retrenchment second.** Absent a claim break, assign retrenchment when identified commitment losses, impairments or settlements reach \$4.54 billion and cumulative pre-financing owner cash is negative; or when pre-financing owner cash is negative for three consecutive periods alongside a material accelerator cancellation, Data Center loss, platform discontinuation or demand-driven commitment renegotiation. A later capital-structure break supersedes retrenchment.

3. **Broad platform third.** By P5, at least three unaffiliated production customers and two independently funded repeat deployments must exist. By P10, at least two customers must use an accelerator generation introduced within the preceding 36 months, with at least one public-cloud, OEM or enterprise channel.

4. **Concentrated scale fourth.** If broad adoption fails, assign concentrated scale when anchor deployments or warrant vesting demonstrate scale by P5 and at least one anchor or associated cloud still offers a current AMD accelerator at P10.

5. **Core fallback residual.** Every remaining solvent future that does not trigger retrenchment is assigned to Core fallback.

Export controls, tariffs, foundry interruptions, cyber incidents, recessions, power constraints, regulation, acquisitions and competitor actions are assigned according to their operating or financing consequence.

### Broad platform — 30%

Initial OpenAI, Meta, Anthropic, Microsoft and other deployments progress into repeat demand across unaffiliated customers and later accelerator generations. Repeat orders no longer require new AMD warrants, equity investments, guarantees, leases or cloud backstops. Data Center scale and operating leverage produce strong owner-cash growth, while EPYC remains competitive.

Supporting evidence includes production workloads, rapid Data Center growth, multiple named customers and Microsoft cloud distribution. The strongest contrary evidence is NVIDIA’s software and financing position, deployed custom silicon, undisclosed accelerator unit economics and the incentives attached to several anchor programs. Net borrowing remains the standing 11.0482% share of investment; no special financing assumption is used.

### Concentrated scale — 37%

The major anchor programs proceed and generate large revenue, but demand remains concentrated, customized or dependent on warrants, investments, guarantees, leases, cloud purchases or extended terms. Revenue approaches the broad-platform path initially, while customer bargaining power, working capital and infrastructure support suppress owner-cash conversion.

This is the modal outcome because announced first deployments have stronger evidence than broad independent repeat demand. Meta’s first gigawatt is binding, and OpenAI, Anthropic and Microsoft provide additional scale. Contrary evidence includes the \$4.5 billion unrecognized warrant value, AMD’s Anthropic investment, custom accelerators and the possibility that supported deployments eventually become independent. Financing follows the standing convention.

### Core fallback — 21%

AI accelerators remain limited, late or transitory and do not satisfy either scale outcome. EPYC, embedded design-ins, semi-custom platforms and Client/Gaming preserve a profitable semiconductor business. Embedded and semi-custom switching costs support product-program economics, while lower infrastructure requirements gradually normalize working capital.

EPYC and Embedded already produce meaningful segment profit and supply observable fallback franchises. The strongest contrary evidence is management’s strong 2027 Data Center visibility and the scale of the announced accelerator deployments. The path also includes initial AI shipments that fail the sustained P5 and P10 tests. Most customer warrants remain unvested, and no outcome-specific departure from the financing convention is made.

### Operating retrenchment — 10%

Product, customer-funding, infrastructure, supply or acquisition assumptions fail badly enough to generate material inventory, commitment, lease, guarantee or impairment losses while AMD remains legally solvent. Pre-financing owner cash is negative during the early damage period, followed by only partial recovery after renegotiation and cost reduction.

The exposure is supported by the scale of purchase commitments, partner infrastructure and pending acquisitions relative to current liquidity. Contrary evidence includes current profitability, visible demand, unused credit facilities and no debt due within twelve months. The representative path triggers retrenchment in P2. It remains subject to the standard debt-investment share; owners fund residual shortfalls without an assumed share-count increase.

### Balance-sheet break — 2%

A combination of operating losses, guarantees, commitments or refinancing needs causes bankruptcy, creditor impairment, liquidation or a forced recapitalization. Current common holders are valued through pre-event cash requirements plus a separate recovery, rather than through a going-concern terminal value.

The large contingent exposure makes this path possible. Positive earnings, substantial liquidity, unused borrowing capacity, long-dated debt and valuable CPU and embedded franchises are strong contrary evidence. The representative path breaks the common claim in P2. Its unfloored equity value is negative, and the common-equity floor binds at \$0.00. No terminal value or positive restructuring recovery is assumed.

### Decisive questions

| Question | How it is settled, and in which outcome |
|---|---|
| Are OpenAI and Meta economically profitable after incentives and dilution? | Repeat orders without new support favor Broad platform; supported or warrant-dependent scale maps to Concentrated scale |
| Can ROCm support broad production without costly customer-specific engineering? | Independent repeat deployment by P5 favors Broad platform; customization or failed scale maps to Concentrated scale or Core fallback |
| Do purchase commitments convert to profitable shipments? | Profitable sell-through supports the operating outcomes; \$4.54 billion of damage with negative owner cash triggers Operating retrenchment |
| How much partner lease and guarantee risk remains? | Solvent losses map to Operating retrenchment; a creditor or common-claim break maps to Balance-sheet break |
| Is AI demand broad or concentrated? | The P5 customer and independently funded repeat tests distinguish Broad platform from Concentrated scale |
| What China economics remain under export controls? | Assigned by consequence to Core fallback, Operating retrenchment or Balance-sheet break |
| Will Taalas and World Labs earn their capital cost? | Product success supports Broad platform or Concentrated scale; impairment and integration failure contribute to Operating retrenchment |
| What is the normalized cash tax rate? | Not settled; outcome schedules fade toward 17%–18%, with no tax benefit recognized on losses |
| What are product-level units, margins and maintenance reinvestment? | Not settled; this remains a limitation across every operating outcome |
| What is the valuation-date diluted share count? | Not settled; the valuation uses 1,668 million and V1 states the resulting limitation |

## 6. Risks and Findings

Principal risks are:

- AI deployment remains concentrated in customers receiving warrants, investments or infrastructure support.
- NVIDIA’s software ecosystem, financial resources and installed base slow independent AMD adoption.
- Hyperscaler custom accelerators reduce addressable merchant-GPU demand or pricing.
- Inventory, supplier prepayments and purchase commitments do not convert into profitable shipments.
- TSMC, HBM and advanced-packaging concentration constrains supply or transfers economics to suppliers.
- Export controls, tariffs and customer-side AI regulation reduce demand or cause inventory charges.
- Taalas, World Labs or other acquisitions dilute shareholders without earning their capital cost.
- Customer warrants and the final acquisition share issuances make the diluted denominator uncertain.
- Reported tax benefits, investment gains and warrant remeasurement make net income volatile and difficult to normalize.

### Findings ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | Issued IP establishes a legal barrier, but no evidence maps it to the benefit required to support perpetual RONIC of 45.3%, 22.1% and 11.5%. AMD identifies cross-licensing, pricing, NVIDIA’s ecosystem and customer ASICs as erosion channels. Terminal return on new capital was capped at $r$. | Partly confirmed | Yes | Broad platform **−\$51**; Concentrated scale **−\$19**; Core fallback **−\$2.12**; others \$0.00; weighted **−\$23**, included |
| R2 | Assumption | The valuation-date bridge rolled operating capital and debt forward but discarded \$698.99 million of owner cash without a balancing asset, distribution or reinvestment. It was restored to excess assets. | Confirmed | Yes | Broad platform through Operating retrenchment **+\$0.42 each**; Balance-sheet break \$0.00; weighted **+\$0.41**, included |
| R3 | Assumption | Retrenchment was described as irrevocable despite the rule that a later capital-structure break supersedes it. The priority wording was corrected. | Confirmed | Yes | All outcomes and weighted value **\$0.00** |
| R4 | Assumption | Broad platform and Concentrated scale P1 revenue is materially above the latest run rate, but management’s 2027 statement and signed initial deployments support retaining the conditional paths. | Rejected | No | All outcomes and weighted value **\$0.00** |
| R5 | Calculation error | The TTM baseline, owner-cash bridges, balance sheets, discount factors, terminal values, floors and no-fade calculations reproduced to the cent. | Rejected | No | All outcomes and weighted value **\$0.00** |
| C1 | Outside discrepancy | AMD’s filed Q3 deck estimates 1,668 million Q4 diluted weighted-average shares, including potential acquisition shares and excluding customer warrants. The constant denominator was changed from 1,665.087251 million. | Confirmed | Yes | Broad platform **−\$0.50**; Concentrated scale **−\$0.26**; Core fallback **−\$0.12**; Operating retrenchment **−\$0.02**; weighted **−\$0.27**, included |
| C2 | Outside discrepancy | Public adjusted consensus produces P1/P2 net income materially above Concentrated scale. Identifiable accounting and revenue scale explain only part; no segment GAAP, reinvestment or owner-cash bridge supports adoption. | Unresolved | No | Not computable |
| C3 | Outside discrepancy | S&P Global and Morningstar emphasize Data Center growth offset by PC weakness. Primary evidence confirms the mechanism, which is already represented in the operating outcomes. | Confirmed | No | **\$0.00** incremental effect |
| C4 | Outside discrepancy | Outside research emphasizes weak cash conversion and inventory accumulation. AMD confirms the underlying inventory and cash-flow facts, already reflected through reinvestment. | Confirmed | No | **\$0.00** incremental effect |
| C5 | Outside discrepancy | Morningstar assigns a narrow moat based on design intangibles and x86 rights, but neither current public research nor primary evidence quantifies a company-wide benefit supporting perpetual excess RONIC. | Partly confirmed | No | Not computable |
| C6 | Outside discrepancy | BusinessQuant’s displayed Q4 revenue estimate was below AMD’s filed guidance range and therefore stale. | Rejected | No | **\$0.00** |
| C7 | Outside discrepancy | WestPeak uses a five-year FCFF model, 12.3% WACC, 3% growth and 1,628 million shares but predates material current evidence and is inconsistent with the required owner-cash convention. | Rejected | No | Not computable as a full-method effect |
| C8 | Outside discrepancy | Fair Price Index reports a blended DCF, relative-value and consensus method without disclosing the DCF schedules or conventions. | Unresolved | No | Not computable |
| V1 | Assumption | The 1,668-million denominator is a Q4 weighted-average forecast containing potential acquisition shares, not an observed November 11 diluted count. The correct date-specific count is unavailable, so the larger issue was left unchanged. | Partly confirmed | No | Reversion to 1,665.087251 million would estimate Broad platform **+\$0.50**, Concentrated scale **+\$0.26**, Core fallback **+\$0.12**, Operating retrenchment **+\$0.02** and weighted **+\$0.27** |

### Sensitivities

The required corrected per-outcome ±100 basis-point and zero-new-borrowing sensitivities were not recorded after R1, R2 and C1. Reporting the earlier figures would mix obsolete terminal, excess-asset and share-count conventions.

| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing |
|---|---|---|---|
| Broad platform | Not verified after corrections | Not verified after corrections | Not verified after corrections |
| Concentrated scale | Not verified after corrections | Not verified after corrections | Not verified after corrections |
| Core fallback | Not verified after corrections | Not verified after corrections | Not verified after corrections |
| Operating retrenchment | Not verified after corrections | Not verified after corrections | Not verified after corrections |
| Balance-sheet break | \$0.00 floor | \$0.00 floor | \$0.00 floor |

The external comparison did record two final-schedule, one-factor weighted diagnostics: changing the discount rate from 9.39% to 9.0% increased value by approximately **\$10 per share**, while changing it to 12.3% reduced value by approximately **\$50 per share**. These are diagnostics, not alternate fair values or ±100 basis-point sensitivities.

Unsettled questions remain around accelerator units and ASPs, customer-specific margins and incentives, commitment overlap, warrant vesting, acquisition share issuance, product-level capital, maintenance reinvestment, normalized cash taxes and recoveries in an actual restructuring.

Outside evidence ranged from AMD filings and company releases to professional research, aggregators, student research and practitioner discussion. Current full sell-side models were not publicly accessible. QDD and StockAnalysis provided adjusted consensus series; S&P Global and Morningstar supplied thematic and segment comparisons. Consensus adjusted net income exceeded Concentrated scale GAAP net income by about \$15.07 billion in P1 and \$24.81 billion in P2. Identifiable SBC, acquired amortization and revenue scale did not explain residual gaps of approximately \$9.27 billion and \$15.36 billion. Without a GAAP bridge and owner-cash schedule, the disagreement was not applied.

## 7. Sources and Calculations

### Source register

| Publisher | Document | Locator | Use | Retrieved |
|---|---|---|---|---|
| AMD | [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm) | Cover; pp. 3–7; Notes 3, 4, 9, 11, 14 and 15; MD&A; Item 1A | Security, baseline, segments, debt, commitments, warrants, tax and risks | November 11, 2026, 00:26 CST; reopened through 01:36 CST |
| AMD | [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm) | pp. 9–11, 58, 62–63, 69–71 and 88–94 | History, competition, IP, financial statements, segments and audit | November 11, 2026, 00:26 CST; reopened 01:36 CST |
| AMD | [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/2488/000000248823000047/amd-20221231.htm) | Statements, cash flows and Note 4 | Five-year history | November 11, 2026, 00:26 CST |
| AMD | [Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2488/000000248826000123/amd-20260627.htm) | Note 13, pp. 20–21 | Tax-rate comparator | November 11, 2026, 00:55 CST |
| AMD | [Q3 2026 Financial Results](https://ir.amd.com/news-events/press-releases/detail/1303/amd-reports-third-quarter-2026-financial-results) | Current Outlook and GAAP reconciliation | Guidance and earnings quality | November 11, 2026, 00:39–01:29 CST |
| AMD | [Q3 2026 earnings slides](https://www.sec.gov/Archives/edgar/data/2488/000000248826000188/amdq32026earningsslidesf.htm) | Slide 24 | Q4 weighted-average share estimate | November 11, 2026, 01:29 CST; reopened 01:36 CST |
| AMD/OpenAI | [Filed OpenAI announcement](https://www.sec.gov/Archives/edgar/data/2488/000119312525230895/d28189dex991.htm) | News Highlights | Deployment scale and warrant structure | November 11, 2026, 00:39 CST |
| AMD/Meta | [February 2026 Form 8-K](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000045/amd-20260223.htm) | Items 1.01 and 3.02 | Binding initial deployment and warrant terms | November 11, 2026, 00:39 CST |
| AMD/Anthropic | [Strategic partnership announcement](https://newsroom.amd.com/news/amd-anthropic-strategic-partnership/) | News Highlights | Deployment timing, ROCm work and investment | November 11, 2026, 00:39 CST |
| AMD/Microsoft | [Helios deployment announcement](https://ir.amd.com/news-events/press-releases/detail/1291/microsoft-to-deploy-next-gen-amd-instinct-and-amd-epyc-processors-as-the-companies-expand-their-long-term-strategic-partnership) | News Highlights | Public-cloud distribution | November 11, 2026, 00:39 CST |
| AMD | [2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/2488/000119312526129057/d85856ddef14a.htm) | pp. 13, 20–40 and 89–90 | Management, incentives, ownership and governance | November 11, 2026, 00:26 CST |
| AMD/Intel | [2009 Patent Cross-License Agreement](https://www.sec.gov/Archives/edgar/data/2488/000119312509236705/dex102.htm) | §§1.11, 1.28, 3.2 and 5.1–5.2 | x86 licence barrier and expiry | November 11, 2026, 00:26 CST |
| AMD | [ROCm HIP programming documentation](https://rocmdocs.amd.com/en/latest/reference/hip-programming.html) | CUDA-porting discussion | Software portability and engineering cost | November 11, 2026, 00:26 CST |
| U.S. Treasury | [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | November 10, 2026 row; ten-year column | 4.98% risk-free component | Observation November 10, 2026; retrieved November 11, 2026, 01:15 CST |
| Aswath Damodaran | [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | November 1, 2026 update; trailing-12-month adjusted payout | 4.41% implied ERP | Observation November 1, 2026; retrieved November 11, 2026, 01:15 CST |
| Morningstar | [AMD Equity Analyst Report](https://invest.firstrade.com/ms/equity_reports/sr/2025/0P0000006A_20251006_RT.pdf) | pp. 4, 16 and 19 | Outside moat and DCF-method comparison | November 11, 2026, 01:29 CST |
| QDD Research | [AMD research page](https://www.qddresearch.com/us/amd/) | Consensus estimates and balance sheet | Public consensus diagnostic | November 11, 2026, 01:29 CST |
| S&P Global Market Intelligence | [AMD Q3 Data Center review](https://www.spglobal.com/market-intelligence/en/news-insights/research/2026/10/data-center-strength-powers-amd-s-revenue-in-q3) | Data Center outlook | Outside segment disagreement | November 11, 2026, 01:29 CST |
| StockAnalysis/S&P Global | [AMD price history](https://stockanalysis.com/stocks/amd/history/) | November 10, 2026 daily row | \$515.21 regular-session close | Observation November 10, 2026; retrieved November 11, 2026, 01:41 CST |
| BusinessQuant, WestPeak and Fair Price Index | Outside models described in the external comparison | Direct URLs and complete schedules were not retained | Lower-quality or incomplete diagnostics | November 11, 2026, 01:29 CST; source-detail gap disclosed |

### Valuation bridge

USD billions except per-share values. For Balance-sheet break, the first two numeric columns are pre-event owner funding and common recovery rather than going-concern cash and terminal value.

| Outcome | PV periods 1–10 / pre-event | PV terminal / common recovery | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|
| Broad platform | 200.20 | 265.84 | 11.72 | 477.77 | **\$286** |
| Concentrated scale | 102.77 | 135.91 | 11.72 | 250.40 | **\$150** |
| Core fallback | 45.96 | 57.95 | 11.72 | 115.64 | **\$69** |
| Operating retrenchment | (0.25) | 7.78 | 11.72 | 19.26 | **\$12** |
| Balance-sheet break | (21.12) | 0.00 | 11.72 | **\$0.00 floor; unfloored $(9.40)$** | **\$0.00** |

### Terminal economics

| Outcome | Terminal growth | Reinvestment rate | Return on new capital | Moat behind return above discount rate |
|---|---:|---:|---:|---|
| Broad platform | 3.0% | 31.9% | **9.39%** | None; return is capped at the discount rate |
| Concentrated scale | 3.0% | 31.9% | **9.39%** | None; return is capped at the discount rate |
| Core fallback | 2.5% | 26.6% | **9.39%** | None; return is capped at the discount rate |
| Operating retrenchment | 2.0% | 42.2% | **4.7%** | None; return is below the discount rate |
| Balance-sheet break | — | — | — | No terminal value |

### Key-year schedules

USD billions. In the terminal column, “present value” is the discounted capitalized terminal value.

#### Broad platform

| Line | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | 92.00 | 182.16 | 238.43 | 245.58 |
| Owner-cash margin | 8.3% | 19.8% | 22.3% | 17.0% |
| Owner cash flow | 7.61 | 36.13 | 53.24 | 41.68 |
| Present value | 6.95 | 23.07 | 21.70 | 265.84 |

#### Concentrated scale

| Line | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | 87.50 | 140.06 | 168.74 | 173.80 |
| Owner-cash margin | 5.7% | 13.5% | 13.9% | 12.3% |
| Owner cash flow | 5.00 | 18.84 | 23.41 | 21.31 |
| Present value | 4.57 | 12.03 | 9.54 | 135.91 |

#### Core fallback

| Line | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | 69.50 | 84.54 | 98.71 | 101.18 |
| Owner-cash margin | 6.1% | 9.8% | 7.2% | 9.7% |
| Owner cash flow | 4.22 | 8.32 | 7.13 | 9.80 |
| Present value | 3.86 | 5.31 | 2.91 | 57.95 |

#### Operating retrenchment

| Line | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | 49.00 | 37.77 | 45.66 | 46.57 |
| Owner-cash margin | (3.4%) | 1.7% | 5.6% | 3.0% |
| Owner cash flow | (1.66) | 0.64 | 2.54 | 1.41 |
| Present value | (1.51) | 0.41 | 1.03 | 7.78 |

#### Balance-sheet break

| Line | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | 45.00 | 0.00 | 0.00 | — |
| Owner-cash margin | (20.9%) | 0.0% | 0.0% | — |
| Owner cash flow | (9.42) | 0.00 | 0.00 | 0.00 recovery |
| Present value | (8.61) | 0.00 | 0.00 | 0.00 |

### Discount and terminal workings

For period-end owner cash:

$$
PV_t=\frac{OCF_t}{(1+r)^t}
$$

For operating outcomes:

$$
TV_{10}=\frac{OCF_{11}}{r-g}
$$

Owner cash in the terminal year is:

$$
OCF_{11}=NI_{11}-(1-L)I_{11}
$$

Where the unconstrained terminal return exceeded the discount rate, R1 sets:

$$
I_{11}=\frac{g}{r}\times NOPAT_{11}
$$

Equity value is:

$$
Equity=\max\left(0,\sum_{t=1}^{10}PV_t+PV(TV_{10})+ExcessAssets\right)
$$

Per-share value is:

$$
V=\frac{Equity}{1{,}668\text{ million shares}}
$$

The 1,668-million denominator is AMD’s November 3, 2026 estimate of Q4 diluted weighted-average shares in its filed Q3 results deck, slide 24. It includes potential Taalas and World Labs shares; V1 records why this is not a fully observed valuation-date count.

Concentrated scale provides a worked example:

- $PV(OCF_{1\text{–}10})=102{,}768.889591$ million.
- $PV(TV)=135{,}905.017887$ million.
- Excess assets are $11{,}722.986304$ million.
- Equity value is $250{,}396.893782$ million.
- Dividing by 1,668 million shares gives $150.118041836$ per share, reported as **\$150**.

### Checks

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| Broad platform | \$286 | \$286 |
| Concentrated scale | \$150 | \$150 |
| Core fallback | \$69 | \$69 |
| Operating retrenchment | \$12 | \$12 |
| Balance-sheet break | \$0.00 | \$0.00 |

The probability total is exactly **1.00**. The weighted calculation is:

$$
0.30(\$286)+0.37(\$150)+0.21(\$69)+0.10(\$12)+0.02(\$0.00)\approx \$157
$$

The complete annual schedules for every outcome are part of the valuation model and are not reprinted.