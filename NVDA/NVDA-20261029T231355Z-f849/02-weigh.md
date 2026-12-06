# NVDA weigh stage

**Valuation date:** October 29, 2026.  
**Forecast periods:** successive twelve-month periods from that date.  
**Financial units:** USD millions unless stated otherwise.

No market quote, analyst estimate, price target or valuation result entered the outcome selection.

## Starting economics

The research baseline is TTM revenue of $302,970, reported net income of $192,880 and working-capital investment of $40,745. Reported earnings include substantial investment gains and therefore overstate the operating starting point.

Using the TTM effective tax rate as an approximation for the undisclosed tax allocation produces this provisional normalization:

```text
TTM pretax income = 141,450 + 141,410 - 53,117 = 229,743
TTM tax expense = 21,383 + 23,400 - 7,920 = 36,863
TTM effective tax rate = 36,863 / 229,743 = 16.0453202%

TTM pre-tax equity gains = 8,918 + 23,707 - 2,073 = 30,552
Estimated after-tax gains = 30,552 × (1 - 0.160453202) = 25,649.834

Provisional normalized net income = 192,880 - 25,649.834 = 167,230.166
Normalized net margin = 167,230.166 / 302,970 = 55.20%

Conventional owner cash
= normalized net income + D&A - capex - working-capital investment
= 167,230.166 + 3,687 - 7,354 - 40,745
= 122,818.166
Owner-cash margin before unusual acquisitions = 40.54%

After TTM Groq payments, other acquisitions and financed-capex principal:
122,818.166 - 15,944 - 1,156 - 120 = 105,598.166
Owner-cash margin after those unusual items = 34.85%
```

The exact tax on equity gains remains unavailable, so 40.54% is a **derived provisional operating baseline**, not a sourced normalized margin. The outcome margins below are disclosed judgments using the required bridge—normalized common net income plus D&A, less capex, working-capital investment and other reinvestment. SBC remains an expense.

## Candidate investigation

### Platform compounding — retained

The supporting evidence is unusually strong:

- H1 FY2027 Data Center revenue was $164.269 billion, Q2 Data Center revenue was $89.023 billion, and the formal Q3 company outlook is $108 billion of total revenue. [NVIDIA Q2 FY2027 10-Q, pp. 21-30](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)
- Management’s preliminary FY2028 statement calls for approximately 70% revenue growth despite claimed supply constraints; Rubin was expected to be about 20% of Q3 Data Center revenue, with FY2028 gross margin expected to settle around 72%-73% after memory-cost pressure. This is treated as a topic and near-term bound, not an adopted forecast. [NVIDIA Q2 FY2027 call transcript, pp. 2 and 6-9](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf)
- AWS announced an additional two million NVIDIA GPUs through Q2 FY2029 even while developing Trainium, direct evidence that proprietary accelerators can coexist with large NVIDIA deployments. [AWS and NVIDIA partnership announcement, August 26, 2026](https://press.aboutamazon.com/aws/2026/8/aws-and-nvidia-to-deliver-2-million-additional-gpus-and-next-generation-infrastructure-for-agentic-and-physical-ai)
- The existing CUDA switching-cost and complement-network moats provide a causal basis for retained demand and margins. Product speed alone does not.

Contrary evidence is the large customer concentration, custom-silicon programs, emerging portability layers, margin pressure from memory, China exclusion, and NVIDIA’s need to help finance customers. Those prevent this path from becoming a majority-probability certainty.

### Workload bifurcation — retained

This mechanism is not simply “lower growth.” AI demand remains healthy, but hyperscalers and model companies direct standardized, high-volume inference and selected training workloads to purpose-built silicon while continuing to buy NVIDIA for frontier training, flexible workloads, networking and customers outside their own estates.

Primary evidence already demonstrates the coexistence:

- Microsoft says Maia 200 is in production and that Maia will become the primary inference system for Microsoft products and services as it scales to multi-gigawatt deployments. Maia 300 is scheduled for production deployment in 2027. [Microsoft, “Microsoft to expand Azure Maia system to multi-gigawatt deployments,” October 12, 2026](https://blogs.microsoft.com/blog/2026/10/12/microsoft-to-expand-azure-maia-system-to-multi-gigawatt-deployments/)
- Meta reports hundreds of thousands of MTIA chips in use, four generations planned over two years, and an inference-first strategy using PyTorch, vLLM, Triton and Open Compute standards. It nevertheless describes a portfolio containing third-party silicon. [Meta, “Expanding Meta’s Custom Silicon to Power Our AI Workloads,” March 2026](https://about.fb.com/news/2026/03/expanding-metas-custom-silicon-to-power-our-ai-workloads/amp/)
- Google and Oracle announced that Google TPUs will become available outside Google Cloud beginning in 2027, extending custom silicon beyond captive internal workloads. [Google Cloud, “Bringing Google TPUs to Oracle Cloud Infrastructure,” October 27, 2026](https://cloud.google.com/blog/products/infrastructure/bringing-google-tpus-to-oracle-cloud-infrastructure)
- Amazon says its custom-chip business exceeded a $25 billion annual run rate, while its separate NVIDIA agreement adds two million GPUs. [Amazon, “How Amazon became one of the world’s top chip companies,” July 31, 2026](https://www.aboutamazon.com/news/aws/amazon-ai-chips-business-history)
- In the NVIDIA call, an analyst directly raised the conflict between NVIDIA financing AI labs and those same labs developing custom chips. Management distinguished NVIDIA’s general platform from inference-specific XPUs but did not dispute that the custom programs exist. [NVIDIA transcript, pp. 10-11](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf)

This evidence supports a distinct workload-allocation mechanism. It does not yet establish wholesale CUDA displacement, which is why it remains separate from Open Compute.

### Open compute — retained

Here, healthy AI demand persists, but CUDA’s switching-cost and network-effect end conditions occur: software frameworks, open standards or a competing ecosystem make hardware substitution routine across clouds and enterprises. Competition then moves toward price, availability and workload-specific performance.

Supporting evidence:

- Amazon’s TorchNeuron is intended to run existing PyTorch code on Trainium with minimal or no rewriting and contributes hardware-neutral changes upstream to PyTorch. [Amazon, “TorchNeuron runs PyTorch on AWS Trainium,” October 20, 2026](https://www.aboutamazon.com/news/innovation-at-amazon/torchneuron-pytorch-aws-trainium-chips-ai)
- Modular reports one stack supporting NVIDIA and AMD GPUs, AWS Trainium, Google TPUs and Qualcomm accelerators; Qualcomm’s pending acquisition explicitly targets a silicon-agnostic layer. These are functioning deployments and development tools, though not yet evidence of CUDA-scale adoption. [Modular, “ModCon 2026,” August 18, 2026](https://www.modular.com/blog/modcon-announcements); [Qualcomm acquisition announcement, June 24, 2026](https://www.qualcomm.com/news/releases/2026/06/qualcomm-to-acquire-modular)
- AMD reported $6.7 billion of Q2 2026 Data Center revenue, up 107%, and deployments involving Anthropic, Meta, Microsoft, OpenAI and Oracle. Meta and AMD are jointly developing a custom MI450-based GPU and ROCm stack. [AMD Q2 2026 results](https://ir.amd.com/news-events/press-releases/detail/1295/amd-reports-second-quarter-2026-financial-results); [AMD–Meta announcement, July 23, 2026](https://newsroom.amd.com/news/meta-ai-infrastructure-update/)
- NVIDIA itself warns that open models deployed primarily on competing platforms could reduce demand and that China exclusion is helping competing developer ecosystems. [NVIDIA 10-Q, pp. 25-27 and Risk Factors](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)

Contrary evidence is CUDA’s installed code, libraries and developer network, NVIDIA’s present growth, and the fact that many portability claims are vendor assertions rather than evidence of comparable production breadth. Open Compute consequently receives less probability than either continued platform strength or workload bifurcation.

### Demand retrenchment — retained

This mechanism is an end-demand and customer-economics failure rather than competitive displacement. AI capacity pricing, utilization or customer monetization fails to support planned construction; customers cancel or become insolvent; NVIDIA absorbs inventory, receivable, lease, guarantee and investment losses.

Primary evidence makes this more than a generic recession case:

- NVIDIA increased supply and capacity commitments from $119 billion to $279 billion in one quarter. That equals 92.09% of TTM revenue and 227.17% of the provisional $122.818 billion conventional owner cash. [NVIDIA 10-Q, pp. 25-27 and Note 10](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)
- The company had $36 billion of AI-cloud agreements, $20 billion of uncommenced third-party data-center leases, $99 billion of equity investments and $25 billion of additional investment commitments. It warns that unsuccessful resale of supported AI-cloud capacity could make NVIDIA purchase capacity it cannot use or resell. [NVIDIA 10-Q, pp. 24-27 and 31-32](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm)
- NVIDIA guaranteed residual value on OpenAI-related leases, capped at $105 billion. That cap is 108.37% of the research-stage $96.892 billion gross excess-asset estimate. The guarantee is triggered by specified payment defaults or insolvency and can run for up to twenty years. [NVIDIA Form 8-K, Items 1.01 and 2.03](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000069/nvda-20260817.htm)
- Management said the frontier labs are growing faster than their balance sheets and credit profiles support, that NVIDIA had invested nearly $50 billion in them, and that balance-sheet-supported labs could represent roughly one quarter of next year’s business. An analyst described the commitments and guarantees as roughly $500 billion and explicitly raised circular-financing concerns. [NVIDIA transcript, pp. 5 and 10-11](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf)
- Extended customer payment terms increased DSO to 60 days, consistent with the $40.745 billion TTM working-capital investment. [NVIDIA transcript, p. 6](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf)

Contrary evidence is current full utilization, accelerated revenue growth, Q3 and preliminary FY2028 guidance, the AWS order, and the large current cash-generation capacity. These support a material but minority probability.

### Corporate restructuring — retained separately

No present evidence indicates imminent default. NVIDIA had $33.366 billion of debt, substantial excess assets and strongly positive normalized operating cash generation. A restructuring path nevertheless must be separate if severe demand failure, guarantees, supply commitments, litigation, sanctions, cyber loss or a prolonged manufacturing interruption overwhelms those resources.

It receives only 1%. This is not a zero-recovery judgment; any common recovery must be investigated and valued on the restructuring mechanism in the model stage.

## Candidates merged or rejected

| Candidate | Disposition | Reason |
|---|---|---|
| China reopening | Rejected as a standalone outcome | Current guidance assumes no China Data Center compute revenue, and shipments were below 1% of recent Data Center revenue. Reopening or further closure changes each retained path but is not a complete global business mechanism. |
| Taiwan or memory supply disruption | Condition inside outcomes | A temporary shortage affects timing and margins; prolonged disruption is assigned according to whether it causes demand loss, competitive migration or insolvency. |
| Rubin execution failure | Condition inside outcomes | Product-transition execution changes near-term share, margins and commitments but does not alone define the ten-period industry structure. |
| Physical AI, sovereign AI and enterprise adoption | Merged into Platform Compounding | These are demand channels for the same full-stack platform mechanism. Current evidence does not establish a separate economic model. |
| Accelerator price war | Merged | If caused by captive/custom silicon it belongs in Workload Bifurcation; if caused by portable multivendor competition it belongs in Open Compute. |
| Hugging Face acquisition | Condition, not an outcome | The transaction is pending, and NVIDIA must keep the platform open and support other silicon, so it could strengthen developer reach without independently reinforcing CUDA lock-in. [NVIDIA Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm) |
| Groq inference product | Condition, not an outcome | The license was non-exclusive and initially brought no contracts or products; it can improve inference coverage within Platform Compounding or Workload Bifurcation. |
| Antitrust action | Cross-cutting condition | Information requests span several jurisdictions, but no present remedy defines a complete path. A remedy that opens the ecosystem belongs in Open Compute; financing restrictions or demand damage belong in Demand Retrenchment. |
| Liquidation | Merged into Corporate Restructuring | Both are valued through the event and common recovery rather than going-concern owner cash. |

## Probability construction

These are disclosed subjective judgments, not empirical frequencies.

1. **Corporate Restructuring: 1%.** Current liquidity and owner cash make insolvency remote, while the $105 billion conditional guarantee and other multi-year commitments prevent assigning zero.
2. **Demand Retrenchment: 15%.** Current demand is strong, but customer financing, commitments, concentration and extended terms create a credible negative feedback loop if AI service economics disappoint.
3. The remaining 84% assumes durable aggregate AI-compute demand. It is divided among:

   - Platform Compounding: `37% / 84% = 44.0476%`
   - Workload Bifurcation: `31% / 84% = 36.9048%`
   - Open Compute: `16% / 84% = 19.0476%`

```text
Probability sum = 0.37 + 0.31 + 0.16 + 0.15 + 0.01 = 1.00
```

Platform Compounding receives the largest individual probability because current revenue, formal guidance, orders and installed software support it. Workload Bifurcation is nearly as likely because custom silicon is already deployed while major customers continue ordering NVIDIA. Open Compute receives a lower probability because the portability mechanisms are real but have not yet matched CUDA’s demonstrated production ecosystem.

## Source register

All sources below were retrieved on October 29, 2026 at 18:25:47 CDT.

- **SEC / NVIDIA**, [Form 10-Q for the quarter and six months ended July 26, 2026](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), filed August 26, 2026; statements pp. 3-8, segments pp. 21-23, MD&A and commitments pp. 25-32, Risk Factors.
- **NVIDIA Investor Relations**, [Q2 FY2027 results](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Second-Quarter-Fiscal-2027/), August 26, 2026; “Outlook.”
- **NVIDIA Investor Relations**, [Q2 FY2027 corrected earnings-call transcript](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf), August 26, 2026; management remarks pp. 2-6 and analyst Q&A pp. 7-14.
- **SEC / NVIDIA**, [Form 8-K dated August 17, 2026](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000069/nvda-20260817.htm); Items 1.01 and 2.03, particularly lines 60-74.
- **SEC / NVIDIA**, [Form 8-K dated September 2, 2026](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm); Item 8.01, lines 59-75.
- **Microsoft**, [“Microsoft to expand Azure Maia system to multi-gigawatt deployments”](https://blogs.microsoft.com/blog/2026/10/12/microsoft-to-expand-azure-maia-system-to-multi-gigawatt-deployments/), October 12, 2026; Maia 200 production and Maia 300 deployment sections.
- **Meta**, [“Expanding Meta’s Custom Silicon to Power Our AI Workloads”](https://about.fb.com/news/2026/03/expanding-metas-custom-silicon-to-power-our-ai-workloads/amp/), March 2026; “Four Chips in Two Years,” “Inference-First Focus” and “Portfolio Approach.”
- **Google Cloud**, [“Bringing Google TPUs to Oracle Cloud Infrastructure”](https://cloud.google.com/blog/products/infrastructure/bringing-google-tpus-to-oracle-cloud-infrastructure), October 27, 2026; deployment timing and “TPUs: Co-designed from silicon to software.”
- **Amazon**, [“How Amazon became one of the world’s top chip companies”](https://www.aboutamazon.com/news/aws/amazon-ai-chips-business-history), July 31, 2026; custom-chip run-rate and Trainium sections.
- **Amazon**, [“TorchNeuron runs PyTorch on AWS Trainium”](https://www.aboutamazon.com/news/innovation-at-amazon/torchneuron-pytorch-aws-trainium-chips-ai), October 2026; code portability and upstream PyTorch sections.
- **AWS and NVIDIA**, [two-million-GPU partnership announcement](https://press.aboutamazon.com/aws/2026/8/aws-and-nvidia-to-deliver-2-million-additional-gpus-and-next-generation-infrastructure-for-agentic-and-physical-ai), August 26, 2026.
- **AMD**, [Q2 2026 financial results](https://ir.amd.com/news-events/press-releases/detail/1295/amd-reports-second-quarter-2026-financial-results), Data Center segment and recent highlights; and [AMD–Meta infrastructure announcement](https://newsroom.amd.com/news/meta-ai-infrastructure-update/), July 23, 2026.
- **Qualcomm**, [agreement to acquire Modular](https://www.qualcomm.com/news/releases/2026/06/qualcomm-to-acquire-modular), June 24, 2026; silicon-agnostic compute-layer discussion.
- **Modular**, [“ModCon 2026: Open source, open cloud, open silicon”](https://www.modular.com/blog/modcon-announcements), August 18, 2026; supported hardware and open-stack sections.
- **U.S. Bureau of Industry and Security**, [“Department of Commerce Revises License Review Policy for Semiconductors Exported to China”](https://www.bis.gov/press-release/department-commerce-revises-license-review-policy-semiconductors-exported-china), January 13, 2026; H200 case-by-case licensing requirements.
- **Axios**, [“The AI chip war is turning Nvidia’s customers into rivals”](https://www.axios.com/2026/10/13/big-tech-ai-chips-nvidia-rivals), October 13, 2026; secondary lead, verified through customer primary sources above.
- **EE Times**, [“Qualcomm Bets on Modular to Break Nvidia Moat”](https://www.eetimes.com/qualcomm-bets-open-source-ai-software-can-break-nvidias-lock-in/), August 27, 2026; secondary portability lead, verified through Qualcomm and Modular sources.

## Partition rule

Periods are measured from the valuation date, not NVIDIA’s fiscal calendar:

| Period | End date |
|---|---|
| P1 | 2027-10-29 |
| P2 | 2028-10-29 |
| P3 | 2029-10-29 |
| P4 | 2030-10-29 |
| P5 | 2031-10-29 |
| P6 | 2032-10-29 |
| P7 | 2033-10-29 |
| P8 | 2034-10-29 |
| P9 | 2035-10-29 |
| P10 | 2036-10-29 |

At each period end, classify the complete future using this ordered decision tree:

1. **Corporate Restructuring first.** Assign O5 immediately if NVIDIA files or enters a court-supervised restructuring or liquidation, misses debt or guarantee payments without cure, completes an out-of-court restructuring that impairs creditors, or otherwise ceases to be a going concern. Later operational recovery remains part of O5.
2. **Demand Retrenchment second.** If no O5 event, assign O4 when two consecutive period ends show a broad AI-capacity demand/economics failure not primarily caused by customers moving to competing silicon, with at least two confirming observations: declining utilization or compute pricing across suppliers; broad customer capex or lease cancellations; AI-cloud/model-maker insolvency; NVIDIA guarantee/credit losses; or material inventory, supply-commitment or capacity write-offs. At P10, an in-force contractual or deployed state expected beyond P10 substitutes for the second observation.
3. **Open Compute third.** If aggregate AI demand remains durable, assign O3 when two consecutive period ends show that CUDA’s switching-cost/network end condition has occurred: production workloads move routinely among at least three major accelerator families or a rival ecosystem achieves comparable reach, accompanied by broad NVIDIA share or pricing loss across both hyperscale and non-hyperscale markets. A loss limited to captive internal workloads does not satisfy O3.
4. **Workload Bifurcation fourth.** If demand remains durable and CUDA retains material external-platform captivity, assign O2 when specialized or captive processors become the primary systems for routine internal inference or other standardized workloads at multiple hyperscalers/model companies, while NVIDIA remains important for frontier training, flexible workloads, networking and ACIE customers.
5. **Platform Compounding residual.** Assign every remaining future to O1: aggregate demand remains adequate, CUDA switching costs/network effects remain operative, and custom or rival chips coexist without structurally unbundling NVIDIA’s platform.

Temporary macroeconomic, cyber, export-control, antitrust, power, manufacturing, memory, Taiwan or international shocks do not form separate outcomes. They follow the decision tree: O5 if they cause insolvency; O4 if they break aggregate demand/economics; O3 if they cause broad competitive migration; O2 if they accelerate captive-workload substitution; otherwise they remain conditions within O1.

Pairwise overlap is eliminated by order and mechanism: O5 is event-based; O4 requires broad demand failure while O2/O3 require durable demand; O3 requires broad portability or rival-ecosystem displacement while O2 requires continued platform captivity outside specialized workloads; O1 is the residual. The ordered residual makes the set jointly exhaustive.

## Outcomes

| ID | Name | Operating path | Probability | Rationale |
|---|---|---|---:|---|
| O1 | Platform Compounding | AI training, inference, enterprise, sovereign and physical-AI demand expands while CUDA and the complement network remain the general platform. P1 revenue growth is approximately 50%-70%; growth moderates toward 20%-30% around P3, 10%-18% around P5 and 5%-8% by P10. Near-term gross margin follows the disclosed 71%-74% range and remains roughly 66%-72% through P10. Owner-cash margin is 34%-39% in P1 and 31%-35% by P10 after ongoing capex, working capital and ecosystem reinvestment. Structural switching/network moats support terminal returns above `r`, subject to model-stage reinvestment consistency. | **37%** | Present revenue, guidance, Rubin production, AWS orders and CUDA deployment support the mechanism. Custom silicon, customer financing and portability evidence keep it below 50%. |
| O2 | Workload Bifurcation | Aggregate AI demand stays strong, but Microsoft, Amazon, Google, Meta and model companies shift routine inference and selected training to captive or purpose-built systems. NVIDIA remains central to frontier training, flexible workloads, networking and non-hyperscaler full-stack deployments. P1 growth is roughly 40%-65%; it slows toward 10%-18% in P3-P5 and 4%-7% by P10. Gross margin fades toward 56%-62%; owner-cash margin falls from roughly 31%-36% in P1 to **20%-26% by P10** as customer mix and pricing change. CUDA remains a narrower structural moat outside captive workloads. | **31%** | Custom silicon is already in production, yet AWS’s simultaneous two-million-GPU commitment shows coexistence rather than immediate wholesale displacement. |
| O3 | Open Compute | Hardware-neutral frameworks, open standards, AMD/other merchant systems or a rival ecosystem make production migration routine. Aggregate AI demand remains healthy, but NVIDIA loses broad pricing power and share; the switching-cost and network-effect end conditions occur. P1 growth remains approximately 30%-55% because existing orders and deployments arrive, followed by flat or contracting periods during P2-P5 and only 2%-5% growth by P10. Gross margin fades toward 40%-50%; normalized owner-cash margin falls to **10%-18% in P5 and 10%-16% by P10**. Terminal return on new capital cannot remain above `r` solely on the former CUDA moats. | **16%** | Portability tools and competitors are real and increasingly deployed, but their breadth remains well below CUDA’s demonstrated ecosystem. |
| O4 | Demand Retrenchment | AI-service monetization, utilization or financing fails to support planned capacity. Customers cancel builds or become distressed; extended receivables, supply commitments, investments, leases and guarantees cause charges and owner funding. P1 can still grow 20%-55% because committed deployments arrive, but at least one P2-P4 period contracts approximately 20%-40%. Trough owner-cash margin is **negative 15% to positive 5%** after write-offs and commitment payments. A smaller installed market eventually stabilizes, with 0%-4% P10 growth, 45%-55% gross margin and **5%-12% P10 owner-cash margin**. CUDA may remain technically strong, but weak customer economics prevent the previous reinvestment and margin structure. | **15%** | NVIDIA’s own disclosures identify customer funding gaps, capacity repurchase obligations, large commitments and a $105 billion conditional guarantee. Strong present utilization and cash generation are the contrary evidence. |
| O5 | Corporate Restructuring | A combination of demand loss, guarantee/lease calls, supply commitments, legal or regulatory loss, cyber damage or prolonged supply interruption exhausts available liquidity and causes restructuring or liquidation. Going-concern owner-cash margins become negative and cease to be the valuation basis after the trigger; the model must use pre-event cash receipts plus evidence-supported common recovery. | **1%** | Current liquidity and cash generation make this remote, but conditional obligations and concentration make zero probability unjustified. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Preliminary FY2028 growth of approximately 70% | Management and analyst Q&A | NVIDIA transcript pp. 2, 6-9; current Q3 formal outlook | **Conditions O1 and near-term O2/O3.** It supports P1 demand and supply visibility but is not adopted as an unconditional forecast or separate outcome. |
| Inference share and custom accelerators | Analyst Q&A; Axios; customer announcements | Microsoft Maia, Meta MTIA, Google TPU/Oracle, Amazon Trainium and NVIDIA–AWS sources | **Drives O2; can drive O3 if portability becomes broad.** Existing coexistence with NVIDIA makes immediate complete displacement unsupported. |
| Circular financing, customer credit and guarantees | Analyst Q&A and management disclosures | NVIDIA 10-Q commitments; August 17 8-K; transcript pp. 5 and 10-11 | **Drives O4; conditions O5.** The risk is demand financed by NVIDIA or its partners rather than independent end economics. |
| CUDA alternatives and portable software | EE Times, announcements, developer discussion | Amazon TorchNeuron, Qualcomm–Modular, Modular MAX/Mojo, AMD ROCm | **Drives O3.** Current deployments establish a mechanism, but not yet CUDA-scale breadth. |
| Open versus closed models | Analyst Q&A and management | NVIDIA transcript pp. 11-12; 10-Q; Hugging Face 8-K | **Conditions O1 and O3.** Open models expand demand if they remain concentrated on NVIDIA, but accelerate portability if they normalize deployment across silicon. |
| Hugging Face acquisition | Company announcement | September 2 Form 8-K, Item 8.01 | **Conditions O1/O3; rejected as a separate outcome.** It is pending, must remain open and must support other silicon. |
| Groq inference architecture | Management announcement and analyst Q&A | NVIDIA 10-K acquisition note and transcript pp. 3 and 8-9 | **Conditions O1/O2; rejected as a separate outcome.** It broadens workload coverage but the acquired license was non-exclusive and its economics are not established. |
| Rubin transition and memory-cost margin pressure | Management | NVIDIA 10-Q and transcript p. 6 | **Conditions every operating outcome.** Transition success supports O1; delays or cost overruns reduce early margins without independently determining the ten-period market structure. |
| Supply, power, land and shell constraints | Management and analyst Q&A | NVIDIA 10-Q pp. 25-27; transcript pp. 7 and 13-14 | **Conditions O1-O3; can contribute to O4.** Scarcity limits near-term delivery; overcommitment becomes damaging only if underlying demand fails. |
| China export controls and domestic competitors | Government action and management | BIS January 13 rule; NVIDIA 10-Q Risk Factors | **Cross-cutting condition.** Reopening improves revenue across paths; continued exclusion encourages a rival ecosystem and can help trigger O3, but China alone is not a complete outcome. |
| Antitrust and competition inquiries | Regulators, disclosed by management | NVIDIA 10-Q Risk Factors | **Conditions O1-O3; rejected as standalone.** No present remedy is known. A portability or access remedy belongs in O3; financing restrictions can reinforce O4. |
| Enterprise, sovereign and physical AI | Management announcements | NVIDIA transcript pp. 3-5 and Q2 segment disclosures | **Conditions O1 and partly O2.** They diversify demand away from customers able to design chips but currently share the same platform mechanism. |