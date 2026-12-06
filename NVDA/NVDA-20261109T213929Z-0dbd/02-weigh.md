# NVIDIA Corporation — Weigh stage

All monetary amounts are USD. Figures are marked:

- **S:** sourced fact.
- **D:** derived from cited inputs.
- **J:** analytical judgment.

Sources were retrieved on **November 9, 2026, 15:56–16:02 CST**. Calculations are reproduced in [02-weigh-probabilities.ps1](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261109T213929Z-0dbd/workings/02-weigh-probabilities.ps1), SHA-256 `D5A4D5FC0474AC22C32FEB26B0E8424E35E4A4D9262FF4EF89968FC30B0F45D7`.

No market quotation, analyst estimate, price target, consensus forecast, desired valuation result or reverse DCF entered the outcome or probability choices.

## Conclusion

The primary evidence supports five complete paths:

1. NVIDIA turns its GPU lead into a broader CPU, networking, systems, software and usage-linked platform.
2. NVIDIA remains the leading merchant standard, but customers increasingly multi-source and margins normalize.
3. Custom accelerators, AMD and portable software displace enough NVIDIA capacity to impair its economics.
4. AI infrastructure is overbuilt relative to profitable demand, causing NVIDIA-supported customers and commitments to crystallize losses.
5. An otherwise unmodeled extreme event produces default, restructuring or liquidation.

The highest probability is assigned to **Contested standard, 41.0% (J)**. The evidence already shows coexistence: hyperscalers and model makers are deploying Rubin at scale while simultaneously developing or buying TPUs, Trainium, AMD Instinct and custom inference silicon.

The combined probability that NVIDIA remains either an expanding platform or the durable merchant standard is **73.0% (D/J)**. The combined probability of operating impairment through substitution or financed overbuild is **26.5% (D/J)**. A separate **0.5% (J)** solvency tail makes the partition exhaustive without embedding default inside an operating case.

No research-stage fact was found to be wrong. New evidence, especially OpenAI’s operating custom inference chip, Anthropic’s multi-gigawatt alternative deployments, and NVIDIA’s November 9 NVLink Fusion announcement, sharpens the competing mechanisms.

## Valuation date, security and starting point

**Valuation date:** November 9, 2026, America/Chicago, obtained with `Get-Date` (S).

**Security:** NVIDIA Corporation common stock, $0.001 par value, ticker **NVDA**, listed on the Nasdaq Global Select Market. NVIDIA has one outstanding common class. [NVIDIA, FY2027 Q2 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

Research-stage starting inputs retained here are:

- TTM revenue: **$302.970 billion (D)**.
- TTM operating margin: **65.21% (D)**.
- Q2 FY2027 Data Center revenue: **$89.023 billion**, 92.5% of company revenue (S/D).
- H1 FY2027 Compute & Networking segment operating margin: **71.25% (D)**.
- TTM working-capital investment: **$40.745 billion (D)**.
- TTM pretax equity-security gains: **$30.552 billion (D)**.
- Supply and capacity commitments: **$279 billion (S)**.
- Total scheduled supply, cloud, lease, equity and capital-expenditure commitments: **$366 billion (S)**.
- Additional AI-cloud commitments: **$36 billion (S)**.
- Maximum guarantees: **$108.5 billion (S)**.
- Public and nonmarketable equity securities: **$98.897 billion (D)**.

[NVIDIA, FY2027 Q2 Form 10-Q, Notes 5, 6, 10 and 13, pp. 12–23, and MD&A pp. 25–32](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

## Owner-cash starting anchor

The required bridge is:

\[
\text{Owner cash}
=\text{normalized common net income}
+\text{D\&A}
-\text{capex}
-\text{working-capital investment}
-\text{other identified reinvestment}
+\text{net borrowing}
\]

SBC remains an expense and is not added back.

The TTM diagnostic reported in research was:

\[
192{,}880+3{,}687-7{,}474-40{,}745-15{,}944+24{,}896
=\$157{,}300m
\]

That equals a **51.92% unnormalized owner-cash margin (D)**, but includes equity-security gains and the temporary benefit of $24.896 billion of net borrowing.

NVIDIA did not disclose the item-specific tax on the $30.552 billion of pretax equity gains. Using management’s 16%–18% FY2027 tax-rate guidance solely as a normalization range gives:

| Starting owner-cash measure | Amount | Margin | Classification |
|---|---:|---:|---|
| After estimated tax removal of equity gains, including TTM net borrowing | $131.636bn–$132.247bn | 43.45%–43.65% | D/J |
| After estimated tax removal of equity gains, with net borrowing set to zero | $106.740bn–$107.351bn | **35.23%–35.43%** | D/J |

The **35.23%–35.43% debt-neutral margin** is the operating anchor used to size outcomes. It is approximate because the equity-gain tax is not disclosed and other discrete tax items remain. Outcome margins subtract capex, working-capital investment and operating-path reinvestment; separately valued investment securities must not also be deducted or counted as operating assets.

## Candidate investigation

### 1. Full-stack platform expansion

The mechanism is not simply higher GPU demand. NVIDIA captures more of each AI installation through GPUs, CPUs, networking, rack systems, software, inference accelerators and infrastructure revenue sharing.

Evidence supporting the mechanism:

- Q2 management said Rubin increases NVIDIA’s indicated revenue opportunity from approximately $25 billion per gigawatt for Grace Blackwell to $40 billion for Vera Rubin by adding Vera CPU, networking and Groq. That is a management claim, not disclosed unit revenue or profit. Management also gave a preliminary expectation of approximately 70% FY2028 revenue growth, with supply remaining the constraint through FY2028. [NVIDIA, Q2 FY2027 corrected call transcript, pp. 4–9 and 14–15](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf)
- Rubin was already in production, with systems running or planned at CoreWeave, Google Cloud, Azure, Oracle and Nebius. Q3 guidance was $108 billion revenue with no China Data Center compute assumed. [NVIDIA, “Financial Results for Second Quarter Fiscal 2027,” Outlook and Data Center highlights](https://nvidianews.nvidia.com/news/nvidia-announces-financial-results-for-second-quarter-fiscal-2027)
- AWS announced that it would add more than one million NVIDIA GPUs, including Blackwell and Rubin, beginning in 2026. [AWS, “AWS and NVIDIA deepen strategic collaboration,” “Scaling AI infrastructure”](https://aws.amazon.com/blogs/machine-learning/aws-and-nvidia-deepen-strategic-collaboration-to-accelerate-ai-from-pilot-to-production/)
- Microsoft said it had deployed hundreds of thousands of liquid-cooled Grace Blackwell GPUs and was beginning Rubin deployment. Google Cloud announced A5X Rubin instances, while Oracle made Rubin NVL72 and Vera CPUs generally available and planned multi-gigawatt expansion. [Microsoft, “Microsoft at NVIDIA GTC,” AI infrastructure section](https://blogs.microsoft.com/blog/2026/03/16/microsoft-at-nvidia-gtc-new-solutions-for-microsoft-foundry-azure-ai-infrastructure-and-physical-ai/); [Google Cloud, “Infrastructure at NVIDIA GTC Berlin 2026,” A5X section](https://cloud.google.com/blog/topics/ai-infrastructure/google-cloud-infrastructure-at-nvidia-gtc-berlin-2026); [Oracle, “NVIDIA and Oracle Expand NVIDIA Vera Rubin,” October 27, 2026](https://www.oracle.com/news/announcement/ai-world-nvidia-and-oracle-expand-nvidia-vera-rubin-to-multi-gigawatt-scale-2026-10-27/)
- NVIDIA’s November 9 NVLink Fusion agreement shows a possible route to earn networking, rack and ecosystem revenue even when the accelerator is a third-party NPU. Rebellions plans to connect its R200 inference processor to NVLink and MGX, with deployment expected in 2028. [NVIDIA, Rebellions and SK Telecom, “Collaboration to Advance Sovereign AI Infrastructure,” November 9, 2026, “Scaling Silicon Innovation” and “Availability”](https://www.globenewswire.com/news-release/2026/11/09/3398037/0/en/nvidia-rebellions-and-sk-telecom-announce-collaboration-to-advance-sovereign-ai-infrastructure-with-nvidia-nvlink-fusion.html)

Contrary evidence:

- NVIDIA does not separately disclose CPU, networking, software, Groq or revenue-sharing economics. The claimed $40 billion per gigawatt is therefore not a model input.
- Customers able to justify custom silicon are building competing full stacks, not merely substituting an isolated chip.
- NVIDIA expects gross margin to fall to 71%–72% in Q4 before settling at 72%–73% in FY2028, reflecting extreme memory costs and the broader system mix. [NVIDIA Q2 FY2027 transcript, pp. 6–7](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf)

**Disposition:** retained as **O1 Platform compounds**. The outcome requires demonstrated non-GPU monetization and retained owner-cash economics, not merely management’s revenue-per-gigawatt claim.

### 2. Durable but contested standard

This mechanism assumes AI demand remains substantial and CUDA switching costs persist, but hyperscalers and frontier labs use custom silicon and alternative merchant accelerators where workload scale justifies optimization. NVIDIA remains the default merchant platform outside the largest vertically integrated customers.

Evidence:

- Q2 Data Center revenue was almost evenly divided between Hyperscale at $48.710 billion and AI Clouds, Industrial & Enterprise at $40.313 billion. The latter group generally lacks the scale or desire to create a complete custom stack. [NVIDIA FY2027 Q2 10-Q, Note 13, revenue by market platform, pp. 22–23](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)
- The European Commission’s market investigation confirmed current software-porting and retraining friction, while also finding orchestration alternatives and in-house software possible. [European Commission, Case M.11766 NVIDIA/Run:ai, especially recitals 140–158 and 223–228](https://ec.europa.eu/competition/mergers/cases1/202516/M_11766_10599589_2740_3.pdf)
- AWS is expanding both NVIDIA GPU and Trainium capacity. Anthropic runs Claude across Trainium, Google TPU and NVIDIA GPUs. Microsoft, Google and Oracle continue deploying NVIDIA systems while developing their own surrounding infrastructure. These are direct examples of multi-sourcing, not evidence that either platform has eliminated the other.
- NVIDIA’s NVLink Fusion strategy expressly accommodates custom ASICs inside its networking and rack ecosystem.

Contrary evidence:

- A standard can cease being economically dominant before its installed software disappears. Large customers can port their highest-volume workloads first, leaving NVIDIA with heterogeneous but lower-volume demand.
- NVIDIA’s direct-customer and receivable concentration gives a few customers substantial bargaining power.
- Open frameworks, compiler layers and customer-specific kernels can gradually move workloads above CUDA-specific interfaces.

**Disposition:** retained as **O2 Contested standard** and made the residual operating path. It is not a midpoint growth case: its defining mechanism is coexistence of CUDA-based merchant infrastructure with customer-owned and rival stacks.

### 3. Custom and open-stack displacement

The mechanism is customer control of models, workloads and deployment software enabling specialized accelerators to capture the most repetitive, high-volume inference and selected training workloads. Scale then funds better software, reducing CUDA switching costs and NVIDIA pricing power.

Evidence:

- OpenAI’s Jalapeño inference chip is working silicon, not a pending concept. OpenAI reported 1.5–1.9 times more work per watt and materially lower latency than its comparison systems across several models. OpenAI also described it as the first generation of a multi-generation, gigawatt-scale platform. These are issuer-selected tests, so they establish execution progress but not an independently verified industry lead. [OpenAI, “Jalapeño’s first results,” Results and Appendix](https://openai.com/index/jalapeno-first-results/); [OpenAI and Broadcom, “Unveil LLM-optimized inference chip,” “Building a multi-generation platform”](https://openai.com/index/openai-broadcom-jalapeno-inference-chip/)
- Anthropic contracted multiple gigawatts of Google/Broadcom TPU capacity beginning in 2027 and separately agreed to deploy up to two gigawatts of AMD MI450 systems, with the first AMD gigawatt expected in the first half of 2027. Anthropic and AMD are also collaborating to optimize ROCm. [Anthropic, “Expands partnership with Google and Broadcom,” April 6, 2026](https://www.anthropic.com/news/google-broadcom-partnership-compute); [AMD and Anthropic, “Strategic Partnership,” July 22, 2026](https://ir.amd.com/news-events/press-releases/detail/1292/amd-and-anthropic-announce-strategic-partnership-to-deploy-up-to-2-gigawatts-of-amd-instinct-mi450-series-gpus)
- Alphabet said TPU system sales were a meaningful contributor to Q3 Google Cloud growth. Google Cloud revenue grew 103% year over year to $30.7 billion. [Alphabet, Q3 2026 earnings exhibit, Cloud results](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000080/googexhibit991q32026.htm)
- NVIDIA itself warns that some customers possess similar internal-development capabilities and can replace its solutions. It also says open models deployed on competitors’ platforms could reduce demand. [NVIDIA FY2026 10-K, Risk Factors, pp. 14 and 36](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

Contrary evidence:

- OpenAI said it would continue widely deploying accelerators from NVIDIA and other partners. Anthropic likewise uses NVIDIA alongside alternatives.
- AMD does not manufacture or sell the complete Helios rack. Its Q3 filing says customers and manufacturing partners must source networking, memory, power, cooling and mechanical components, exposing deployments to integration and supply risk. [AMD Q3 2026 Form 10-Q, Risk Factors, pp. 45–47](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/0000002488-26-000191.pdf)
- AWS, Azure, Google Cloud and Oracle all continue making large Rubin deployments.
- CUDA’s switching-cost, developer-network and distribution moats exist today.

**Disposition:** retained as **O3 Open-stack displacement**. A mere increase in alternative-chip revenue is insufficient; the partition requires sustained majority deployment shifts at several major demand complexes plus observable damage to NVIDIA’s segment economics.

### 4. Financed-capacity overbuild

The mechanism is not competition. NVIDIA remains technically preferred, but profitable token demand, customer balance sheets or power deployment fail to support the capacity ordered. Falling utilization and rental pricing then impair customers, investments, receivables, supply commitments and guarantees.

Evidence:

- Supply commitments rose from $119 billion to $279 billion in one quarter. Of the $279 billion, $267 billion was scheduled through FY2029. Agreements may sometimes be cancelled or rescheduled, but changes can create additional costs. [NVIDIA FY2027 Q2 10-Q, Note 10, pp. 17–18](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)
- NVIDIA had $99 billion of ecosystem equity investments and another $25 billion of commitments, $36 billion of six-year AI-cloud commitments, $29 billion of other cloud-service agreements, and $108.5 billion maximum guarantees.
- The $105 billion SB Energy guarantee begins in phases, expected from FY2029, supports OpenAI leases, declines as payments are made, and terminates if OpenAI achieves a satisfactory credit rating. The phased terms reduce near-term exposure but do not remove counterparty concentration.
- Days sales outstanding reached 60 days. Certain investment-grade customers receive terms of 90 days to one year. Accounts receivable rose to $63.059 billion, with five customers representing 70% in aggregate. [NVIDIA FY2027 Q2 10-Q, Note 4, pp. 10–11; transcript p. 6](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)
- Management said customers supported using NVIDIA’s balance sheet were expected to contribute roughly one quarter of the next year’s business. It also acknowledged that observers could regard the arrangements as circular financing. [NVIDIA Q2 FY2027 transcript, pp. 5–6](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf)
- Similar structures exist at customers: Microsoft disclosed $10.0 billion of quarterly revenue from OpenAI and $7.2 billion of OpenAI receivables; Amazon tied a potential $20 billion Anthropic financing facility to compute-capacity milestones; Alphabet included $16.8 billion of related-party Crux AI revenue backlog; Meta disclosed $454.52 billion of non-cancelable commitments and $355.73 billion of not-yet-commenced leases. [Microsoft Q1 FY2027 Form 10-Q, OpenAI related-party disclosure](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm); [Amazon Q3 2026 Form 10-Q, Anthropic investment and commercial arrangement](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm); [Alphabet Q3 2026 Form 10-Q, Revenue Backlog and Crux AI](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm); [Meta Q3 2026 Form 10-Q, Leases and Contractual Commitments](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm)

Contrary evidence:

- Customer operating results show current monetization, not just expenditure. Google Cloud grew 103%, Azure grew 48%, and AWS grew 39% year over year in their latest reported quarters. Alphabet disclosed $560.8 billion of Google Cloud backlog, excluding cancelable contracts, although related-party backlog is present. [Alphabet Q3 2026 results and 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000080/googexhibit991q32026.htm); [Microsoft Q1 FY2027 earnings exhibit](https://www.sec.gov/Archives/edgar/data/789019/000119312526436122/msft-ex99_1.htm); [Amazon Q3 2026 10-Q, AWS results](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm)
- NVIDIA’s AI-cloud commitments decrease as third parties use capacity, and the clouds can sell capacity at more attractive third-party rates.
- Independent capital providers are supposed to underwrite proposed infrastructure-financing platforms, although the $500 billion arrangements were only memoranda of understanding.
- NVIDIA has strong current cash generation, liquid debt securities and access to capital.

**Disposition:** retained as **O4 Financed overbuild**. It requires both a demand/utilization break and material crystallization of NVIDIA support; a temporary product transition or ordinary inventory provision does not qualify.

### 5. Default, restructuring or liquidation

NVIDIA does not currently exhibit a solvency problem:

- The debt-neutral normalized owner-cash anchor is approximately $107 billion.
- Cash and marketable debt securities totaled $56.586 billion at July 2026.
- Debt principal was $33.5 billion, with $1 billion due within one year.
- No commercial paper was outstanding under the $25 billion program.

The company nevertheless has ten years of product, supplier, geopolitical, legal, counterparty and guarantee exposure. The partition therefore retains a separately valued solvency outcome rather than hiding an extreme default inside an operating-impairment case.

**Disposition:** retained as **O5 Solvency break**, with **0.5% probability (J)**.

## Cross-cutting topics

### Regulation and China

China Data Center compute is already excluded from management’s guidance. Licensed H200 shipments were less than 1% of Q2 Data Center revenue and incurred a 25% tariff. BIS permits case-by-case H200 licensing subject to supply, inspection and compliance conditions, while NVIDIA states that current controls effectively foreclose broad participation in China. [BIS, “License Review Policy for Semiconductors Exported to China,” January 13, 2026](https://media.bis.gov/sites/default/files/documents/DoC%20Revises%20License%20Review%20Policy%20for%20Semiconductors%20Exports.pdf); [NVIDIA FY2027 Q2 10-Q, Risk Factors, pp. 35–38](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

China’s competition regulator made a preliminary finding that NVIDIA violated its antitrust law and the Mellanox approval decision, and continued its investigation. NVIDIA also reports information requests from authorities in the U.S., EU, U.K., China and South Korea. [SAMR, “NVIDIA violated the Anti-Monopoly Law,” September 15, 2025](https://www.samr.gov.cn/xw/zj/art/2025/art_66b8363c3a194ba0a394a843d6cf3fd1.html); [NVIDIA FY2026 10-K, Risk Factors, pp. 24–28](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)

Export controls, antitrust remedies and AI regulation are conditions within the outcomes:

- Rules that accelerate non-U.S. substitutes or require interoperability support O3.
- Rules that strand supply or financed infrastructure support O4.
- Manageable restrictions with continued global deployment remain in O1 or O2.
- A resulting default or restructuring is assigned to O5.

### Leadership investigation

On November 8, NVIDIA’s board began an independent investigation, overseen by independent directors and outside counsel, after reporting that Jensen Huang had been targeted by a foreign-intelligence effort. The board said it had no reason to believe secrets or national security were compromised and retained confidence in Huang. [NVIDIA Board, “Statement from NVIDIA Board of Directors,” November 8, 2026](https://www.globenewswire.com/news-release/2026/11/08/3398017/0/en/statement-from-nvidia-board-of-directors.html)

The investigation is unresolved. It does not support a standalone outcome because its economic effect could range from none to management distraction, succession, IP loss or regulatory action. It enters whichever operating mechanism it causes under the partition.

### Rubin and supply execution

Rubin had begun production shipments, but NVIDIA disclosed current supply constraints, $31.575 billion of inventory and $279 billion of supply commitments. Management expects 20% of Q3 Data Center revenue from Rubin and approximately 70% FY2028 company growth, while warning that demand estimates can be inaccurate. The forecast is supportive evidence, not an independently verified order book.

A Rubin delay, memory shortage or yield problem is assigned according to its lasting effect:

- Temporary timing and margin pressure: O1 or O2.
- Sustained customer shift to alternatives: O3.
- Excess inventory and supported-capacity losses: O4.
- Default or restructuring: O5.

## Outcome economics and financing

The following ranges are judgments for sizing mechanisms, not DCF schedules. Revenue growth is measured against the preceding twelve months. Owner-cash margins use normalized common net income plus D&A, less capex, working-capital investment and other operating-path reinvestment, with no SBC addback.

For comparability, the stated margin ranges are **debt-neutral**. Any new debt and later repayment must enter the model separately through net borrowing.

### O1 Platform compounds

- **Revenue:** P1 growth of 45%–70%; P2–P5 growth of 15%–35%; P6–P10 growth of 8%–15% (J).
- **Economics:** expansion in CPUs, networking, systems, software and usage-linked revenue offsets declining accelerator unit prices. Debt-neutral owner-cash margin is 34%–42% in P1–P3 and 36%–44% in P4–P10 (J).
- **Moats required:** CUDA switching costs, developer/complement network, distribution, and integrated full-stack efficient scale remain effective. NVLink Fusion allows some competing accelerators without losing the surrounding platform.
- **Reinvestment:** working capital remains elevated during Rubin expansion; ecosystem support continues but losses remain limited. Investments separately valued as securities are not deducted again.
- **Financing:** internally funded after the current debt issue; no continuing net borrowing assumed.

### O2 Contested standard

- **Revenue:** P1 growth of 30%–55%; P2–P5 growth of 5%–18%; P6–P10 growth of 2%–7% (J).
- **Economics:** NVIDIA remains the merchant default, particularly for ACIE, sovereign and heterogeneous workloads, but hyperscaler custom silicon and AMD take selected volume. Debt-neutral owner-cash margin is 30%–38% in P1–P3 and 25%–34% in P4–P10 (J).
- **Moats required:** switching costs and distribution persist but no longer prevent workload-level multi-sourcing.
- **Reinvestment:** annual architecture development, system qualification and software support remain high. Working-capital investment normalizes from the TTM 13.45% of revenue but remains above pre-AI-cycle levels.
- **Financing:** self-funded; no structural net borrowing. Debt can be refinanced from operating cash.

### O3 Open-stack displacement

- **Revenue:** current commitments allow P1 growth of 20%–45%; during P2–P5, annual growth ranges from a 10% contraction to 5% growth; P6–P10 settles around 0%–4% (J).
- **Economics:** custom and alternative stacks take high-volume workloads, reducing price and fixed-cost absorption. Debt-neutral owner-cash margin falls to 15%–30% in P1–P3 and 10%–22% in P4–P10 (J).
- **Moat failure:** software portability and customer engineering scale reduce CUDA switching costs; scale economies migrate toward large customers and alternative stacks.
- **Reinvestment:** transition inventory, purchase-obligation provisions and continued R&D depress cash conversion. Acquired and ecosystem assets may be impaired.
- **Financing:** no growth borrowing is assumed. The company can initially fund restructuring internally and later repays debt; any net repayment reduces owner cash under the required bridge.

### O4 Financed overbuild

- **Revenue:** P1 can still grow 20%–45% from committed deployments, followed by at least one 20%–40% twelve-month contraction during P2–P5; P6–P10 recovery is 0%–8% annually from the reduced base (J).
- **Economics:** customer utilization, rental rates and capital availability weaken; receivables, capacity commitments, investments and guarantees crystallize. Debt-neutral owner-cash margin ranges from **negative 10% to positive 15%** during the loss period and recovers to 15%–28% in P6–P10 (J).
- **Moats:** CUDA can remain preferred, but a technical moat cannot make excess capacity economically productive.
- **Reinvestment:** inventory write-downs, unavoidable supply/capacity payments, credit losses and guarantee payments are included; public/private investments are impaired or separately marked down, not double counted.
- **Financing:** current liquidity and the disclosed $25 billion commercial-paper program are available initially. Additional borrowing may occur and must be added through the net-borrowing line, followed by repayments. No equity issuance is assumed unless solvency conditions force O5.

### O5 Solvency break

- **Revenue and margins:** no stable operating path; owner cash is negative before restructuring, and a going-concern terminal margin is inappropriate.
- **Financing:** access to unsecured funding is lost or insufficient; a payment default, court-supervised restructuring or liquidation occurs.
- **Model treatment:** value separately from the operating DCF, based on recoverable assets and senior claims.

## Probability judgments

The probabilities are unconditional subjective judgments selected from primary evidence, not empirical frequencies.

| Outcome | Probability | Evidence supporting the probability | Contrary evidence and conditional branches |
|---|---:|---|---|
| O1 Platform compounds | **32.0%** | Rubin production; 101% H1 Compute & Networking growth; current 71.25% segment margin; multi-cloud Rubin deployment; million-plus AWS GPU plan; NVIDIA CPU/networking/Groq expansion; NVLink Fusion route to monetize third-party ASICs | Requires separate non-GPU monetization that NVIDIA has not disclosed; custom accelerators are working; memory costs and customer concentration limit economics; falls to O2 if the platform remains strong but expansion tests are not met |
| O2 Contested standard | **41.0%** | Direct evidence of simultaneous NVIDIA and custom deployments; current CUDA switching costs; broad merchant distribution; ACIE already supplies nearly half of Data Center revenue | Moves to O1 if platform layers become material; to O3 if alternative stacks take sustained majority deployment share and damage NVIDIA economics; to O4 if customer monetization and financing fail |
| O3 Open-stack displacement | **16.0%** | Working OpenAI custom silicon; multi-gigawatt Anthropic TPU and AMD commitments; Alphabet TPU contribution; AMD/Meta and ROCm development; NVIDIA’s own customer-insourcing warning | AWS, Azure, Google Cloud and Oracle still deploy Rubin; OpenAI and Anthropic continue using NVIDIA; alternatives face integration and supply constraints |
| O4 Financed overbuild | **10.5%** | $366bn scheduled commitments; $99bn investments plus $25bn commitments; $36bn AI-cloud support; $108.5bn guarantees; longer customer terms; management says supported labs may supply about one quarter of next year’s business | Current cloud revenue and backlog are growing rapidly; guarantees are phased; third parties can consume capacity; proposed institutional capital is independently underwritten |
| O5 Solvency break | **0.5%** | Ten-year tail covers extreme combinations of guarantees, supply obligations, litigation, geopolitics, leadership/IP compromise and funding loss | Current operating cash, liquidity and debt maturity profile do not show solvency stress |

The script sums these judgments to **1.000000000000**, within the required \(10^{-9}\) tolerance. They were chosen directly; no rescaling was used.

## Limitations that the model stage must preserve

- NVIDIA does not disclose accelerator units, ASPs, product-level gross margins, CPU/networking/software revenue, cloud-rental utilization, revenue-sharing receipts or customer-level returns.
- The $40 billion Rubin revenue opportunity per gigawatt is management commentary, not audited realized revenue or owner cash.
- No complete market-share series exists for new AI capacity across custom accelerators, merchant accelerators and geographic markets.
- NVIDIA does not identify which customers correspond to its investments, extended receivables, AI-cloud commitments and guarantees.
- The tax attributable to the $30.552 billion TTM equity gains remains unavailable.
- The board investigation is unresolved.
- The financing platforms intended to mobilize more than $500 billion were memoranda of understanding, not definitive funded commitments.
- Outcome ranges are economic boundaries for the next stage; they are not annual DCF schedules.

# Partition rule

## Periods

The ten periods are twelve-month periods from the day after the valuation date:

| Period | Dates |
|---|---|
| P1 | November 10, 2026–November 9, 2027 |
| P2 | November 10, 2027–November 9, 2028 |
| P3 | November 10, 2028–November 9, 2029 |
| P4 | November 10, 2029–November 9, 2030 |
| P5 | November 10, 2030–November 9, 2031 |
| P6 | November 10, 2031–November 9, 2032 |
| P7 | November 10, 2032–November 9, 2033 |
| P8 | November 10, 2033–November 9, 2034 |
| P9 | November 10, 2034–November 9, 2035 |
| P10 | November 10, 2035–November 9, 2036 |

Tests are applied at every period end using the latest trailing-twelve-month disclosures. The starting materiality anchors are:

- 5% of TTM revenue: **$15.1485 billion (D)**.
- 10% of TTM revenue: **$30.2970 billion (D)**.

The six named demand complexes used to observe deployment choices are AWS, Microsoft, Alphabet/Google, Meta, OpenAI and Anthropic. “Majority of new capacity” is measured from customer or supplier primary disclosures of installed or ordered chips, systems, megawatts/gigawatts, or attributable capital spending. If primary disclosures do not establish a majority, that test is not met.

## Ordered assignment

Every possible future is assigned once, in this order:

1. **O5 Solvency break:** assign O5 if, at any time through P10, NVIDIA enters bankruptcy, liquidation, court-supervised or contractually compelled restructuring, or suffers an uncured payment default or cross-default lasting at least 90 days. O5 overrides every operating outcome.

2. **O4 Financed overbuild:** absent O5, assign O4 if by any period end both conditions occur:

   - cumulative NVIDIA credit losses, guarantee payments, ecosystem-investment impairments, or unavoidable unused cloud, lease and capacity charges reach at least $15.1485 billion; and
   - Data Center trailing-twelve-month revenue is at least 20% below its previous trailing-twelve-month peak, with NVIDIA or affected customers attributing the decline principally to inadequate utilization, customer monetization or financing rather than competing accelerators.

   O4 has priority over O3 because a future containing both substitution and crystallized financed overcapacity is valued through the balance-sheet and demand-loss mechanism.

3. **O3 Open-stack displacement:** absent O5 and O4, assign O3 if, for two consecutive period ends:

   - at least three of the six named demand complexes disclose that non-NVIDIA custom or merchant accelerators constitute a majority of their new AI accelerator capacity; and
   - NVIDIA Compute & Networking trailing revenue is at least 10% below its prior peak or its segment operating margin is below 50%, with primary evidence tying the deterioration principally to substitution, price competition or software portability.

4. **O1 Platform compounds:** absent O5, O4 and O3, assign O1 if, for two consecutive period ends beginning no earlier than P3:

   - current-generation NVIDIA systems remain material deployments at at least four of the six named demand complexes and continue broad adoption in ACIE/sovereign markets;
   - disclosed annual revenue from NVIDIA’s non-GPU platform layers—CPU, networking/interconnect, system/software and usage-linked or revenue-sharing streams—collectively reaches at least $30.297 billion, or at least 10% of then-current Data Center revenue; and
   - debt-neutral normalized owner-cash margin is at least 35%.

   If NVIDIA does not disclose enough information to establish non-GPU monetization, the test is not met.

5. **O2 Contested standard:** assign every remaining future to O2. This includes continued GPU leadership without enough disclosed platform-layer economics for O1, ordinary cyclicality, manageable regulatory or leadership disruption, and mixed customer adoption that does not satisfy O3 or O4.

Cross-cutting macroeconomic, regulatory, export-control, cyber, geopolitical, supplier and leadership shocks are assigned by their realized mechanism:

- default or restructuring → O5;
- supported-capacity and counterparty losses → O4;
- sustained substitution and margin damage → O3;
- successful platform expansion → O1;
- otherwise → O2.

If causal attribution is unresolved, the higher-evidence operating trigger is not deemed met and the future remains O2 unless another ordered condition applies.

## Overlap and coverage tests

- O5 cannot overlap another final outcome because it overrides all operating paths.
- O4 cannot overlap O3 or O1 in final assignment because it is tested first.
- O3 cannot overlap O1 because it is tested first and requires sustained substitution plus economic impairment.
- O1 excludes the three adverse triggers and requires positive platform monetization and owner-cash tests.
- O2 is the residual after all preceding tests.

Therefore every future either satisfies the first applicable ordered condition or reaches O2. The outcomes are mutually exclusive and jointly exhaustive.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | **Platform compounds** | Rubin and successors remain broadly deployed; NVIDIA expands from accelerators into CPU, networking, systems, software and usage-linked revenue. Revenue grows 45%–70% in P1, 15%–35% in P2–P5 and 8%–15% in P6–P10; debt-neutral owner-cash margin 34%–42% initially and 36%–44% thereafter (J). Self-funded, with no continuing net borrowing. | **32.0%** | Current segment growth and margins, multi-cloud Rubin deployments, AWS’s million-plus NVIDIA GPU plan and NVLink Fusion support the mechanism. Working custom silicon, missing layer-level disclosure and memory/customer power oppose it. | Platform tests first can be met for two consecutive period ends at P4; subject to O5/O4/O3 override through P10. |
| O2 | **Contested standard** | NVIDIA remains the leading merchant platform and CUDA persists, while large customers multi-source custom, TPU, Trainium and AMD capacity. Revenue grows 30%–55% in P1, 5%–18% in P2–P5 and 2%–7% in P6–P10; debt-neutral owner-cash margin 30%–38%, then 25%–34% (J). Self-funded. | **41.0%** | Primary evidence already shows simultaneous Rubin and alternative-stack deployment. ACIE demand and switching costs support durability, but customer scale prevents exclusive dominance. | Provisionally observable around P4–P6; final residual assignment at P10 after confirming no higher-priority trigger. |
| O3 | **Open-stack displacement** | Custom and alternative stacks take sustained majority deployment share at several major customers; portability weakens CUDA’s economic lock-in. P1 still grows 20%–45%, followed by −10% to +5% annual growth in P2–P5 and 0%–4% in P6–P10; debt-neutral owner-cash margin falls to 15%–30%, then 10%–22% (J). No growth borrowing; later debt repayment. | **16.0%** | OpenAI has working custom inference silicon; Anthropic has multi-gigawatt TPU and AMD commitments; Alphabet reports TPU contribution; NVIDIA acknowledges customer insourcing. Continuing NVIDIA use and alternative-stack integration risks are contrary evidence. | First possible after two consecutive period-end deployment/economic tests, normally P3–P6; final no later than P10. |
| O4 | **Financed overbuild** | Profitable demand and financing fail to absorb built capacity; utilization and rental economics weaken, crystallizing NVIDIA receivable, investment, capacity and guarantee exposure. After 20%–45% P1 growth, at least one 20%–40% contraction occurs in P2–P5; debt-neutral owner-cash margin is −10% to +15% during losses and 15%–28% in recovery (J). Liquidity and borrowing fund part of the loss, with repayments modeled later. | **10.5%** | $366bn scheduled commitments, $99bn investments, $25bn further equity commitments, $36bn AI-cloud support, $108.5bn guarantees and extended terms create exposure. Current cloud growth, phased guarantees and third-party usage oppose it. | When both the $15.1485bn crystallized-loss and 20% Data Center decline/causation tests are met at a period end; monitored through P10. |
| O5 | **Solvency break** | Payment default, compelled restructuring, bankruptcy or liquidation; owner cash is negative and no going-concern terminal applies. Funding access is insufficient and recoverable assets are valued separately. | **0.5%** | No present solvency stress exists, but this separate tail covers extreme ten-year combinations of guarantees, commitments, litigation, geopolitics, leadership/IP compromise and funding loss. | Immediately upon the specified filing, restructuring or 90-day uncured default; otherwise rejected at end P10. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| FY2028 growth and supply gap | Morgan Stanley call Q&A; management | NVIDIA’s preliminary FY2028 revenue-growth expectation was approximately 70%; management said supply, not stated demand, limited delivery and expected the bottleneck through FY2028. [Q2 FY2027 transcript, pp. 7–9](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf) | **Drives O1 and conditions O2.** It sizes near-term opportunity but is management guidance rather than a customer order book. |
| Inference share and Groq | Cantor Fitzgerald call Q&A; management announcement | NVIDIA describes one system spanning training through inference and Groq as an optional low-latency accelerator; Groq 3 was in production. [Transcript, pp. 8–9](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf) | **Conditions O1 and O3.** Groq supports platform breadth, but NVIDIA has not disclosed its revenue, cost or customer adoption. |
| Custom chips at supported labs | Bank of America call Q&A; company and partner announcements | OpenAI has working Jalapeño silicon; Anthropic contracted TPU and AMD capacity; NVIDIA says customers can develop replacement solutions. | **Drives O3; conditions O2.** Retained despite continuing NVIDIA purchases because high-volume workload control is a distinct displacement mechanism. |
| Open models | UBS call Q&A; management | Anthropic uses multiple hardware stacks; NVIDIA says open models can increase platform demand if deployed on CUDA and reduce it if deployed on competitors. [NVIDIA 10-Q, MD&A pp. 25–26](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) | **Conditions O1–O3; rejected as a separate outcome.** Model licensing does not itself determine accelerator or platform share. |
| Agentic AI and recursive workloads | Melius call Q&A; management | Management says agentic workloads use far more compute and continuously running agents could expand inference. No audited workload economics were supplied. [Transcript, pp. 12–13](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf) | **Conditions O1 and O2.** Rejected as its own outcome because rising aggregate compute demand can coexist with either NVIDIA share gains or losses. |
| Revenue per gigawatt | Bernstein and Wells Fargo call Q&A; management | Management described $18bn Hopper, $25bn Blackwell and $40bn Rubin revenue opportunity per gigawatt. No corresponding units, customer spending, margin or owner cash were disclosed. | **Conditions O1; rejected as a forecast input.** It identifies platform-layer monetization to test, not a sourced unit-economic result. |
| Memory and system costs | Goldman Sachs call Q&A; management | Management expects Q4 gross margin of 71%–72% and FY2028 of 72%–73% after price increases; NVIDIA disclosed broad supply constraints. | **Conditions all operating outcomes.** Temporary pass-through supports O1/O2; sustained supplier power depresses margins; stranded components support O4. |
| Ecosystem or “circular” financing | Analyst Q&A, news and management | NVIDIA disclosed $366bn scheduled commitments, $36bn AI-cloud agreements, $108.5bn guarantees, $99bn investments, longer terms and supported-lab revenue exposure. | **Drives O4; conditions O1/O2.** The filings verify exposure but do not establish that recognized revenue lacks end demand. |
| Independent AI monetization | News and hyperscaler announcements | Latest primary reports show Google Cloud +103%, Azure +48% and AWS +39%, alongside large backlogs and related-party or investment-linked arrangements. | **Conditions O1, O2 and O4.** Current monetization weighs against immediate overbuild, while intertwined financing prevents treating all demand as independent. |
| Rubin cloud deployment | Management and partner announcements | AWS, Azure, Google Cloud and Oracle independently announced Blackwell/Rubin deployments; Oracle Rubin was generally available by October 2026. | **Drives O1/O2.** Confirms current distribution and qualification, not ten-year retention. |
| NVLink Fusion with custom ASICs | NVIDIA/Rebellions/SK Telecom announcement | Rebellions plans to connect a non-NVIDIA inference processor to NVLink and MGX for 2028 deployment. | **Conditions O1 and O2; mitigates O3.** It could let NVIDIA monetize networking and infrastructure despite accelerator substitution; the deployment remains prospective. |
| China export controls | Management, news and regulators | BIS permits case-by-case H200 licensing; NVIDIA assumes no China Data Center compute revenue and says broad market access is effectively foreclosed. | **Conditions O2–O4; rejected as a separate outcome.** Its classification depends on whether it merely removes China revenue, accelerates substitutes or strands commitments. |
| Antitrust remedies | Regulatory inquiries and company disclosures | China issued a preliminary Mellanox-related finding; NVIDIA reports broad inquiries concerning GPUs, allocation, investments, partnerships and contracts. | **Conditions O1–O4; rejected as a separate outcome.** Interoperability remedies can aid O3, while fines or contract restrictions affect margins without necessarily changing the core mechanism. |
| CEO investigation and succession | News; November 8 board announcement | Independent directors and outside counsel are investigating a reported foreign-intelligence effort; the board currently reports no evidence of compromised secrets and retains confidence in Huang. | **Conditions every outcome; rejected as standalone.** No completed finding establishes an economic mechanism. Default maps to O5; execution/share effects map to O2/O3/O4. |
| Gaming, automotive and physical AI | Management announcements | Edge Computing was $7.198bn in Q2 versus $89.023bn Data Center; NVIDIA announced automotive, robotics and PC initiatives but no separate long-term owner economics. | **Conditions O1/O2; rejected as a separate outcome.** These businesses are not yet large enough to define the company-wide path. |
| Equity-security gains | Filings and management results | TTM pretax gains were $30.552bn; the underlying investment assets are separately identified. | **Rejected as an outcome.** This is an earnings-normalization and separate-asset valuation issue, not an operating future. |