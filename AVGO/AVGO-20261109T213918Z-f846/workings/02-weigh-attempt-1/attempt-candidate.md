# Broadcom Inc. (NASDAQ: AVGO) — Weigh

## Scope and conclusion

Valuation date: **November 9, 2026**, from the shell in America/Chicago.

The evidence supports four distinct AI mechanisms:

1. Broadcom establishes a durable, multi-generation custom-accelerator and networking platform on schedule.
2. The same durable platform emerges only after deployment delays.
3. Current contracts produce a large but temporary design-cycle boom before customers diversify or internalize later generations.
4. Deployment, financing, supply or competition prevents the AI platform from becoming durable.

VMware retention is an independent axis because its roughly $30 billion of high-margin annual revenue materially changes cash generation under every AI mechanism. Customer/SPV default and Broadcom’s own restructuring are separately valued paths because they cannot be represented by lower operating margins alone.

The resulting distribution contains ten mutually exclusive outcomes. The largest single outcome, **Integrated Platform**, has a 30% probability. The marginal judgments are:

- On-time durable AI platform: **46%**.
- Delayed durable AI platform: **6%**.
- Temporary AI platform: **14%**.
- AI reset without later durability: **26%**.
- VMware retained through the stated tests: **58%**.
- VMware eroded or sold: **34%**.
- Customer financing loss or Broadcom restructuring: **8%**.

These are subjective judgments based on primary evidence, not empirical frequencies. No market quotation, analyst price target, consensus forecast or reverse DCF entered the choices.

Unless otherwise stated, sources were retrieved or last checked November 9, 2026 at approximately 4:08 p.m. CST. Monetary amounts are US dollars. “Fact” means reported by the cited source, “derived” means reproduced from reported inputs, and “judgment” identifies an analytical choice.

The probability arithmetic, classification thresholds, valuation-period dates and exhaustive Boolean partition test are reproducible in [02-weigh-outcomes.ps1](</C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261109T213918Z-f846/workings/02-weigh-outcomes.ps1>).

## Material update to the research stage

The research stage left unresolved whether Broadcom’s October $63 billion Anthropic financing was new demand, a replacement for the June financing or an additional structure.

That uncertainty is now partly resolved by Anthropic’s subsequently available registration statement:

- Anthropic disclosed aggregate rent of approximately **$161.2 billion**, excluding interest, under five-year Broadcom-related equipment leases.
- A portion of those leases was assigned to another party in Q2 2026 and another portion to a new SPV in October.
- Anthropic explicitly said those assignments **did not increase aggregate rent**.

The $63 billion announcement must therefore **not** be added to the $161.2 billion lease rent or treated as incremental customer demand. It finances a portion of the existing lease arrangement. [Anthropic, November 2, 2026 Form S-1/A, “Infrastructure Equipment Leases,” p. 176](https://www.sec.gov/Archives/edgar/data/2130357/000162828026068676/anthropicpbc-sx1ax1.htm).

Broadcom separately disclosed maximum backstops of $29 billion for the June assignment and $43 billion for the October SPV. Neither filing says the earlier backstop was terminated. The best supportable gross bound, assuming both remain in force, is therefore **$72 billion**, before equipment-sale recoveries and other remedies. This is a derived bound—not an expected loss—and Broadcom has not provided a formal reconciliation of the two instruments. [Broadcom Q3 2026 Form 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm); [Broadcom October 26, 2026 Form 8-K, Item 2.03](https://investors.broadcom.com/static-files/0ee4f6b7-4a23-4de0-8f3e-48f147ae30d3).

## Candidate-mechanism investigation

### 1. On-time AI platform

Broadcom reported $16.7 billion of Q3 AI semiconductor revenue, up 221% year over year, and guided to $21.7 billion in Q4. On its official Q3 call, management projected approximately $58 billion for FY2026, $115 billion for FY2027 and $230 billion for FY2028, with six custom-XPU customers and supply purportedly secured for the two forward years. The official audio is the primary record; the linked transcript supplies question and line locators. [Broadcom September 2, 2026 earnings release, results and outlook](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial); [Broadcom official Q3 earnings-call archive and webcast](https://investors.broadcom.com/company-information/past-events); [Q3 call transcript locator, prepared remarks and Q&A](https://www.fool.com/earnings/call-transcripts/2026/09/09/broadcom-avgo-q3-2026-earnings-call-transcript/).

The forward demand is supported by more than management assertion:

- Google contracted for future generations of custom TPUs and next-generation AI-rack networking through as late as 2031. The same filing described approximately 3.5 GW of Anthropic TPU capacity beginning in 2027, expressly contingent on Anthropic’s continued commercial success. [Broadcom April 6, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1730168/000119312526144028/d87999d8k.htm).
- OpenAI and Broadcom announced a 10 GW collaboration, with rack deployment targeted from the second half of 2026 through 2029. [OpenAI, “OpenAI and Broadcom announce strategic collaboration,” October 13, 2025](https://openai.com/index/openai-and-broadcom-announce-strategic-collaboration/).
- OpenAI’s first custom accelerator, Jalapeño, was running workloads at target frequency and power in June 2026; the parties described it as the first product in a multi-generation platform. Final performance testing was still incomplete. [OpenAI, “OpenAI and Broadcom unveil LLM-optimized inference chip,” June 24, 2026, “Building a multi-generation platform”](https://openai.com/index/openai-broadcom-jalapeno-inference-chip/).
- Anthropic reported that Broadcom/Google TPU capacity had begun coming online in 2026, with additional capacity expected in 2027. Its Broadcom-related leases are noncancelable except following default. [Anthropic Form S-1/A, pp. 76 and 176](https://www.sec.gov/Archives/edgar/data/2130357/000162828026068676/anthropicpbc-sx1ax1.htm).

These facts support a real production ramp. They do not establish that $230 billion is achievable or durable. The on-time test is deliberately lower than management’s target but requires breadth and repeated customer qualification, not revenue alone.

### 2. Delayed AI platform

Analysts repeatedly asked management about land, power, data-center shells, HBM, substrates, advanced wafers and financing. Management acknowledged that chips cannot generate deployment revenue until data-center sites are ready and that different inputs can become bottlenecks at different times. Broadcom expects its Singapore substrate capacity to begin contributing during FY2027 and said it was materially expanding optical-component capacity. [Broadcom Q3 call, Joseph Moore, Blayne Curtis, Will Stein and Jim Schneider Q&A; official webcast](https://edge.media-server.com/mmc/p/xgg97b75); [transcript locator, Q&A lines 284–390](https://www.fool.com/earnings/call-transcripts/2026/09/09/broadcom-avgo-q3-2026-earnings-call-transcript/).

OpenAI independently describes power, land, permitting, transmission, workforce and partner readiness as constraints on its infrastructure buildout. [OpenAI, “Building the compute infrastructure for the Intelligence Age,” April 29, 2026](https://openai.com/index/building-the-compute-infrastructure-for-the-intelligence-age/).

A delay is therefore causally distinct from failure:

- The custom products may be qualified and contracted.
- Supply or data-center readiness can postpone deployment beyond P2.
- If customers ultimately deploy across several generations, the protected-IP and qualification moats still operate at P10.

This mechanism becomes the two delayed outcomes, distinguished by whether VMware also remains durable.

### 3. Temporary design-cycle boom

Research classified custom-chip switching costs as time-boxed to each platform generation. Current contracts can succeed while later generations move to other vendors or internal teams.

Primary evidence for this erosion channel is unusually concrete:

- Marvell and Google entered a broad custom-silicon agreement covering inference accelerators, network, storage, memory-interface and near-memory products. Warrant vesting is tied to discretionary purchases through fiscal 2033 in 240 tranches, each corresponding to $500 million of custom-product revenue. Full vesting would correspond to $120 billion of purchases, although Google has no obligation to reach it. [Marvell August 19, 2026 Form 8-K, Item 1.01](https://investor.marvell.com/sec-filings/all-sec-filings/content/0001193125-26-356217/0001193125-26-356217.pdf).
- Qualcomm and Amazon announced a multi-generation custom inference-silicon and optical-connectivity collaboration. [Qualcomm, September 8, 2026 announcement](https://investor.qualcomm.com/news-events/press-releases/news-details/2026/Qualcomm-Announces-Multi-Generational-Product-Collaboration-with-Amazon-to-Build-Next-Generation-AI-Data-Center-Infrastructure/default.aspx).
- AMD reported that Anthropic, Meta, Microsoft and OpenAI were already running workloads on AMD Helios systems. AMD’s Q3 data-center revenue was $8.546 billion, up 97% year over year. [AMD Q3 2026 earnings release, Segment Summary and Recent Highlights](https://ir.amd.com/news-events/press-releases/detail/1303/amd-reports-third-quarter-2026-financial-results).
- Anthropic separately committed to deploy up to 2 GW of AMD systems beginning in 2027, while continuing to use AWS Trainium, Google TPUs and NVIDIA GPUs. [AMD–Anthropic announcement, July 22, 2026](https://ir.amd.com/news-events/press-releases/detail/1292/amd-and-anthropic-announce-strategic-partnership-to-deploy-up-to-2-gigawatts-of-amd-instinct-mi450-series-gpus); [Anthropic April 6, 2026 compute announcement](https://www.anthropic.com/news/google-broadcom-partnership-compute).
- OpenAI describes a deliberately diversified infrastructure portfolio spanning Broadcom custom silicon, NVIDIA, AMD, AWS Trainium and Cerebras. [OpenAI, “Accelerating the next phase of AI,” April 2026](https://openai.com/index/accelerating-the-next-phase-ai/).
- NVIDIA’s OpenAI arrangement also targets at least 10 GW and identifies NVIDIA as a preferred compute and networking partner. [NVIDIA–OpenAI announcement, September 22, 2025](https://investor.nvidia.com/news/press-release-details/2025/OpenAI-and-NVIDIA-Announce-Strategic-Partnership-to-Deploy-10-Gigawatts-of-NVIDIA-Systems/default.aspx).

Thus a large 2027–28 Broadcom ramp does not prove a terminal moat. The **Transient Platform** and **Concentration Fade** outcomes capture successful current designs followed by multi-vendor substitution, internalization or loss of later-generation bids.

### 4. AI reset without default

This mechanism requires neither customer bankruptcy nor Broadcom insolvency. It can arise through:

- Data-center delays or financing conditions preventing deliveries.
- Supply constraints.
- Customers choosing merchant GPUs or another ASIC partner.
- Customer demand being lower than contracted forecasts.
- Excess inventory or purchase commitments being renegotiated or impaired.
- AI economics failing to support the planned rate of deployment.

Broadcom’s own risk factors say design wins are lengthy and expensive, do not guarantee production purchases, and can be displaced by competitors or customers’ internal development. Top-five customer concentration was approximately 50%, and TSMC manufactured approximately 95% of contract-manufactured wafers during 9M FY2026. [Broadcom FY2025 Form 10-K, Semiconductor Business and Risk Factors](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm); [Broadcom Q3 2026 Form 10-Q, Risk Factors](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm).

The contrary evidence is the current production ramp, Google’s contract through 2031, working OpenAI samples, noncancelable Anthropic leases and committed third-party financing. Consequently, operating reset has a material but minority probability.

### 5. AI financing loss

Anthropic’s filing materially reduces the case for an imminent default:

- 9M 2026 revenue was **$33.242 billion**.
- Adjusted operating income was **$4.081 billion**.
- Operating cash flow was **$6.569 billion**.
- Cash was **$95.562 billion** and short-term investments **$36.298 billion**.
- Its revolving facility had $14.8 billion available.

[Anthropic Form S-1/A, Summary Financial Data pp. 23–24; Non-GAAP reconciliation p. 159; Liquidity p. 166](https://www.sec.gov/Archives/edgar/data/2130357/000162828026068676/anthropicpbc-sx1ax1.htm).

The risk remains unusually large:

- Anthropic disclosed approximately **$895.4 billion** of compute and infrastructure commitments, of which $69.8 billion was due within 12 months and $447.5 billion before the end of 2030.
- Broadcom-related lease rent was **$161.2 billion**, excluding interest.
- The core 2026 lease component was approximately $125.2 billion.
- Default can accelerate a substantial portion of lease obligations.
- Up to $42 billion of 9% payment-in-kind convertible notes may be used to finance quarterly rent, subject to revenue-growth, liquidity and performance conditions.
- The note rate rises to 13% and conversion terms become more favorable to the holder when specified revenue conditions are missed.
- Anthropic itself says the buildout changes its cash-flow profile and may require additional financing sooner than expected.

[Anthropic Form S-1/A, Risk Factors pp. 76–78; Convertible Notes p. 170; Contractual Obligations and Infrastructure Equipment Leases pp. 173–176](https://www.sec.gov/Archives/edgar/data/2130357/000162828026068676/anthropicpbc-sx1ax1.htm).

Broadcom’s October backstop remedies include assuming a lease, reselling racks to the seller under specified conditions, or arranging another sale. Its liability is the difference between 72.5% of outstanding lease amounts and rack value. These remedies reduce loss but depend on specialized equipment retaining transferable value. [Broadcom October 26 Form 8-K, Item 2.03](https://investors.broadcom.com/static-files/0ee4f6b7-4a23-4de0-8f3e-48f147ae30d3).

OpenAI is financially less transparent. Its Broadcom accelerator is physically in testing and Microsoft, Amazon and NVIDIA have disclosed large strategic relationships or prospective investment commitments, but no public OpenAI financial statement establishes its ability to fund the full Broadcom program. [Microsoft FY2026 Form 10-K, OpenAI investment note](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm); [Amazon Q1 2026 Form 10-Q, OpenAI investment commitment](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000014/amzn-20260331.htm).

A qualifying customer/SPV default is therefore kept as its own 7% outcome.

### 6. VMware retained franchise

Evidence for retention includes:

- Q3 infrastructure-software revenue of $8.8 billion, up 29% year over year, with management stating ARR growth of 15%.
- Q4 software revenue guidance of approximately $8.7 billion.
- A ten-year comprehensive VMware agreement with NTT DOCOMO.
- A continuing VCF, Avi and Tanzu agreement with FedEx.
- VMware Private AI Cloud and AI Factory products that can run VMs, containers and AI workloads within one private-cloud control plane.

[Broadcom Q3 call, software prepared remarks](https://edge.media-server.com/mmc/p/xgg97b75); [NTT DOCOMO agreement, October 19, 2026](https://investors.broadcom.com/news-releases/news-release-details/broadcom-advance-ntt-docomos-private-cloud-vmware-cloud); [FedEx agreement, October 20, 2026](https://investors.broadcom.com/news-releases/news-release-details/broadcom-announces-continued-infrastructure-agreement-fedex); [VMware Private AI Cloud announcement, August 31, 2026](https://investors.broadcom.com/news-releases/news-release-details/broadcom-introduces-vmware-private-ai-cloud-enabling-enterprises).

The current economics are supported by migration costs already classified as a moat. The European Commission found that moving installed workloads could be costly and disruptive, particularly for legacy, mission-critical, security-sensitive and regulated workloads. [European Commission, Broadcom/VMware merger decision ¶¶433–443](https://ec.europa.eu/competition/mergers/cases1/202520/M_10806_10624386_6538_3.pdf).

Broadcom’s November 9 contribution of a vendor-neutral VM API to the CNCF can increase compatibility and ecosystem participation. It can also reduce lock-in by making workloads more portable. It is therefore a retention-path condition, not a separate upside mechanism. [Broadcom, “Broadcom Contributes VM API Open Source Project to CNCF,” November 9, 2026](https://investors.broadcom.com/news-releases/news-release-details/broadcom-contributes-vm-api-open-source-project-cloud-native).

### 7. VMware erosion

Evidence against durability is also primary or regulator-supported:

- The European Commission issued a compulsory information request in Case AT.40924 concerning VMware software licensing. The General Court dismissed most of Broadcom’s application for interim relief. This is evidence of an active investigation, not a finding of infringement. [EU General Court, Case T-280/26 R, background ¶¶1–13 and order ¶¶114–117](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62026TO0280(01)).
- Nutanix states that VMware portfolio, pricing and partner-program changes caused customers to explore alternatives, while also acknowledging that contracts, migration expense and refresh cycles can keep customers on VMware. [Nutanix FY2026 Form 10-K, Risk Factors, “We may not be able to capitalize on opportunities arising from Broadcom’s acquisition of VMware”](https://www.sec.gov/Archives/edgar/data/1618732/000119312526394793/ntnx-20260731.htm).
- Tesco’s reported litigation and 40,000-workload migration are outside-source claims based on court papers that were not directly available in the primary-source set. The specific price increases and damages are therefore not treated as facts. The topic remains relevant because the EU information request and Nutanix filing independently confirm licensing scrutiny and active migration attempts.

Software revenue can initially rise through price and contract changes even while workload attrition accumulates. The retention test therefore looks beyond near-term revenue to P5 and P10.

### 8. Cross-cutting factors

The following do not define separate outcomes:

- **Gross-margin dilution:** management expects higher XPU and HBM content to reduce consolidated gross margin even while operating leverage supports operating margin. This affects every AI path.
- **Non-AI semiconductor cycles:** wireless, broadband, storage and industrial fluctuations alter revenue and working capital within each outcome.
- **Export controls and geopolitics:** these affect demand, supply and customer deployment within each path.
- **Tax:** management’s latest Q4 non-GAAP tax-rate indication was approximately 16%, while Singapore and Malaysian incentives expire during the forecast. Tax changes affect owner-cash margins in all outcomes.
- **Management succession:** Hock Tan’s eventual succession affects design wins, capital allocation and financing discipline inside each path.
- **Cybersecurity, earthquakes, foundry interruption or macro recession:** these are assigned according to whether they cause customer default, Broadcom restructuring, or failure of an operating test.
- **VMware litigation and regulation:** these drive the software-retained/software-eroded test unless they cause Broadcom’s own restructuring.
- **AI demand above management guidance:** it remains within an on-time platform outcome because it uses the same custom-silicon and networking mechanism; it is not an independent outcome.

## Owner-cash economics

The research-stage TTM owner-cash bridge was:

\[
38{,}265 + 8{,}764 - 1{,}250 - 11{,}018 - 5{,}209
= 29{,}552
\]

On $89.104 billion of revenue:

- Reported-basis owner-cash margin: **33.1657%**.
- Margin before the $5.209 billion net debt repayment: **39.0117%**.

SBC remains inside net income and is not added back. The outcome margins use the policy bridge:

\[
\text{normalized common NI}+\text{D\&A}-\text{capex}
-\text{working-capital investment}-\text{other reinvestment}
+\text{net borrowing}
\]

The ranges below are judgments for sizing mechanisms, not DCF schedules:

| Outcome | P1–P2 owner-cash margin | P3–P5 | P6–P10 | Financing assumption |
|---|---:|---:|---:|---|
| O1 Integrated Platform | 27–34% | 34–40% | 32–38% | SPVs and customers finance infrastructure; backstops are not called; Broadcom continues net debt repayment |
| O2 Silicon Platform | 25–32% | 29–35% | 27–34% | Same no-default financing, but high-margin software erodes and AI mix carries more memory/rack content |
| O3 Delayed Integration | 20–28% | 28–36% | 31–37% | Cash/revolver and temporarily slower debt repayment cover inventory and capex until deployment; external project funding remains available |
| O4 Delayed Silicon | 18–26% | 25–33% | 27–34% | Same deployment delay, plus software erosion; modest temporary net borrowing is permitted without restructuring |
| O5 Transient Platform | 26–33% | 29–36% | 26–33% | Current programs fund normally; later commitments and capex are reduced without customer default |
| O6 Concentration Fade | 24–31% | 22–30% | 19–27% | AI and software concentration unwind; buybacks and debt repayment slow, but ordinary refinancing remains available |
| O7 Software Ballast | 21–29% | 28–35% | 26–33% | AI commitments are renegotiated or allowed to expire without default; cash release and software fund debt service |
| O8 Dual Erosion | 14–24% | 18–27% | 20–27% | Cash and revolver absorb restructuring and working-capital losses; dividends/buybacks are curtailed; debt remains serviceable |
| O9 Financing Loss | −45% to 5% in trigger period | 18–32% after workout if solvent | Depends on loss timing and recovery | Broadcom uses cash, new debt/equity, equipment recoveries or asset sales; inability to refinance moves the future to O10 |
| O10 Corporate Restructuring | Non-positive at inability-to-pay trigger | Not a going-concern forecast | Recovery or liquidation treatment required | Ordinary financing is unavailable or debt is formally restructured |

The upper margins in O1 and O3 rest on repeated custom-design qualification and retained VMware switching costs. No terminal AI growth is justified merely by market size, backlog or management’s $230 billion outlook. O5 and O6 explicitly recognize that current design qualification is time-boxed.

Broadcom’s Q3 release used a conventional CFO-minus-capex “free cash flow” measure of 46% of revenue. It is not substituted for the policy owner-cash bridge.

## Probability judgments

### AI timing and durability

The unconditional 46% on-time durable probability reflects:

- Current production revenue rather than an unqualified pipeline.
- Google’s agreement through 2031.
- Working OpenAI silicon and a multi-generation program.
- Anthropic’s enforceable leases and current liquidity.
- Secured third-party financing and the company’s claim of secured supply.

It remains below 50% because management’s FY2028 target is approximately four times its FY2026 AI target, deployment depends on power and facilities, two frontier laboratories require financing assistance, customers explicitly use multiple compute platforms, and Marvell and Qualcomm have secured new custom-silicon programs.

Delayed durability receives 6%. The same contracts and IP can survive infrastructure delays, but prolonged delay also increases the likelihood of customer redesign, financing failure or excess inventory, preventing a larger allocation.

Transient AI receives 14%. This is supported by time-boxed qualification costs and strong current contracts, combined with visible multi-sourcing and next-generation competition.

AI reset receives 26%. It captures weak deployment without default. The probability is material because of customer and supplier concentration, yet below the combined durable and transient cases because several major programs are already contracted or in production.

### Software retention

The unconditional retained-software probability is 58%, or 63.04% conditional on avoiding O9 and O10.

Supporting evidence is current segment growth, switching costs, large mission-critical workloads, the DOCOMO ten-year agreement, FedEx renewal and private-AI product development.

Contrary evidence is customer migration, credible competitors, open standards, a regulator’s compulsory information request, contract-renewal cliffs and the possibility that price increases pull cash forward while shrinking the future installed base.

Retention is modestly less likely in the AI-reset states because a broad execution or capital-allocation failure can affect both divisions. That correlation produces:

- O1/O2 on-time AI split: 30% retained, 16% eroded.
- O3/O4 delayed AI split: 4% retained, 2% eroded.
- O5/O6 transient AI split: 9% retained, 5% eroded.
- O7/O8 AI-reset split: 15% retained, 11% eroded.

### Default and restructuring

O9 receives 7%, reflecting the asymmetry between Anthropic’s strong current liquidity and extraordinary multi-year commitments. The probability also covers OpenAI financing because comparable public financial statements are unavailable.

O10 receives 1%. Broadcom entered the forecast with $23.975 billion of cash, $29.552 billion of TTM reported-basis owner cash, a $7.5 billion revolver and long-dated debt. Corporate restructuring therefore requires a severe combination of backstop losses, operating erosion and closed refinancing markets. The gross disclosed backstop bound and purchase commitments make a nonzero tail necessary.

The probabilities were chosen directly and sum to exactly 1.000000000000; they were not rescaled.

## Limitations

- FY2026 actual results will not be reported until December 9, 2026. The management AI figures beyond Q4 are call statements, not audited guidance schedules.
- Broadcom does not disclose customer-specific revenue, contract gross profit, cash margin, cancellation rights or equipment residual values.
- The company has not reconciled the June and October backstops; $72 billion is a gross derived bound, not an expected payout.
- Anthropic’s filing improves visibility into one customer but OpenAI remains private and financially opaque.
- Infrastructure-software revenue does not disclose renewal rate, workload attrition, net retention or price-volume decomposition.
- The owner-cash margin ranges require later model-stage schedules for tax, amortization, working capital, capex, other reinvestment and debt.
- If Broadcom stops disclosing AI or software metrics, the partition deliberately treats unproven tests as failed. This prevents missing disclosure from being interpreted as success.

## Partition rule

The ten periods are twelve-month periods from the valuation date:

| Period | End date | Tests made at that date |
|---|---|---|
| P1 | November 9, 2027 | O10 corporate-restructuring test, then O9 customer/SPV-default test |
| P2 | November 9, 2028 | O10, O9, then initial AI-platform test |
| P3 | November 9, 2029 | O10, then O9 |
| P4 | November 9, 2030 | O10, then O9 |
| P5 | November 9, 2031 | O10, O9, then first software-retention observation |
| P6 | November 9, 2032 | O10, then O9 |
| P7 | November 9, 2033 | O10, then O9 |
| P8 | November 9, 2034 | O10, then O9 |
| P9 | November 9, 2035 | O10, then O9 |
| P10 | November 9, 2036 | O10, O9, close default window, then AI-durability and final software tests |

The ordered assignment rule is:

1. **Broadcom restructuring test — O10.** Assign O10 if, by any period end, Broadcom or a material operating subsidiary enters bankruptcy, liquidation, receivership or a debt exchange/restructuring caused by inability to pay obligations as due. This overrides every other test.
2. **Customer-financing test — O9.** If O10 has not occurred, assign O9 upon an uncured payment default or consensual/judicial restructuring under a material AI lease, SPV or related financing that causes Broadcom to make a backstop payment, assume or repurchase assets, or recognize a related credit or asset loss. A cured technical breach with no Broadcom obligation does not trigger O9. O9 is overridden only if Broadcom itself subsequently satisfies O10.
3. **Initial AI-platform test at P2.** It passes only if all are publicly evidenced:
   - TTM AI semiconductor revenue is at least **$150 billion**;
   - production custom accelerators are shipping for at least four distinct end-customer programs; and
   - at least three programs have a qualified, contracted or production next generation extending beyond P2.

   The $150 billion threshold is 2.586 times management’s FY2026 AI-revenue anchor but only 65.2% of its FY2028 outlook. It distinguishes broad production adoption from isolated shipments without requiring full achievement of management’s target.
4. **AI-durability test at P10.** It passes only if:
   - at least three distinct end-customer custom-accelerator programs shipped in both P9 and P10;
   - at least two have a contracted or qualified next generation extending beyond P10; and
   - P10 AI semiconductor revenue, converted to November 2026 dollars, is at least 75% of the highest annual AI semiconductor revenue reported during P2–P5.

   Inflation conversion uses the BLS All Items CPI-U, US city average. [BLS CPI FAQ, “official CPI”](https://www.bls.gov/cpi/questions-and-answers.htm).
5. **Software-retention test.** It passes only if at both P5 and P10:
   - TTM infrastructure-software revenue is at least **$30 billion in November 2026 dollars**;
   - Broadcom still owns and commercially supports VMware Cloud Foundation as a strategic private-cloud platform; and
   - no final divestiture or regulatory/court remedy has removed the core licensing and support economics.

   The threshold approximates the $29.669 billion research-stage TTM baseline. A sale of the business fails the operating test; sale proceeds are recognized inside the applicable software-eroded outcome.
6. **Operating outcome grid.** If O9 and O10 never occur:

   - P2 AI pass + P10 AI pass + software pass → **O1**.
   - P2 AI pass + P10 AI pass + software fail → **O2**.
   - P2 AI fail + P10 AI pass + software pass → **O3**.
   - P2 AI fail + P10 AI pass + software fail → **O4**.
   - P2 AI pass + P10 AI fail + software pass → **O5**.
   - P2 AI pass + P10 AI fail + software fail → **O6**.
   - P2 AI fail + P10 AI fail + software pass → **O7**.
   - P2 AI fail + P10 AI fail + software fail → **O8**.

7. **Missing evidence and residual rule.** A test passes only on filed or otherwise primary, publicly observable evidence. Renamed metrics are mapped to their economic equivalent; if no reliable equivalent can be established, the test fails. This assigns the residual to the corresponding fail branch rather than creating an unobservable outcome.
8. **Cross-cutting shocks.** A shock causing Broadcom restructuring goes to O10; a qualifying customer/SPV default goes to O9; every other macro, regulatory, cyber, export-control, supply, tax, succession or geopolitical shock affects the P2, P5 or P10 tests and is assigned to O1–O8.
9. **Overlap and coverage confirmation.** O10 and O9 are priority conditions. O1–O8 are the eight unique Boolean combinations of P2 AI pass/fail, P10 AI durability pass/fail and software pass/fail. Consequently, no pair can overlap and the outcomes cover every future. The script enumerated all 32 combinations after including the two priority default flags; every combination mapped to exactly one outcome.

### Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | Integrated Platform | AI passes P2 and P10; software passes P5/P10. Current Google, OpenAI and Anthropic programs become repeated multi-generation wins; VMware renewals and private AI retain its real revenue base. Owner-cash margin: 27–34% P1–2, 34–40% P3–5, 32–38% P6–10. External SPVs fund deployments and backstops are not called; net debt declines. | **30%** | Current AI production, Google through 2031, working OpenAI silicon, Anthropic leases and current software growth support it. Multi-sourcing, supply/power constraints, financing dependence and software migration keep the joint probability below one-third. | Provisionally observable at P2 and P5; final after no O9/O10 and both terminal tests at **P10, November 9, 2036** |
| O2 | Silicon Platform | AI passes P2/P10 but software fails. Custom accelerators and networking become durable while VMware is migrated, regulated, sold or falls below the real-revenue test. Owner-cash margin: 25–32%, 29–35%, then 27–34%. AI mix lowers gross margin and high-margin software contributes less. | **16%** | AI contracts can succeed independently of VMware. Active software scrutiny, credible alternatives and customer migration make this a substantial alternative to O1. | P2 AI evidence, P5 software observation and final P10 tests; **November 9, 2036** |
| O3 | Delayed Integration | AI misses P2 because of power, supply, facility or financing timing but passes P10 durability; software passes. Owner-cash margin: 20–28%, 28–36%, then 31–37%. Cash/revolver bridge inventory and capacity until deployments mature. | **4%** | Long-lived contracts and IP permit recovery after delay, but delay raises redesign, substitution and financing risk. Retained software provides the bridge. | AI delay visible at P2; final durability and software retention at **P10, November 9, 2036** |
| O4 | Delayed Silicon | AI misses P2 but becomes durable by P10 while software fails. Owner-cash margin: 18–26%, 25–33%, then 27–34%. Temporary borrowing is repaid after the late ramp. | **2%** | Requires both an unusually late successful AI platform and software erosion, a supported but narrow combination. | P2 failure and final P10 durability/software tests; **November 9, 2036** |
| O5 | Transient Platform | AI passes P2 but fails durability at P10; software passes. Current qualified programs monetize, then later generations diversify to merchant GPUs, Marvell, Qualcomm or internal designs. Owner-cash margin: 26–33%, 29–36%, then 26–33%. | **9%** | Qualification costs protect current programs, while customer multi-sourcing and competitor design wins weaken terminal durability. VMware switching costs cushion the later decline. | P2 pass, software observation at P5, and AI durability failure at **P10, November 9, 2036** |
| O6 | Concentration Fade | AI passes P2 but fails P10, and software also fails. Early AI revenue concentration masks later design losses and VMware attrition. Owner-cash margin: 24–31%, 22–30%, then 19–27%; debt repayment and shareholder distributions slow. | **5%** | Both time-boxed AI qualification and software lock-in erode, but no customer default or Broadcom restructuring occurs. | Final P10 AI and software failures, absent O9/O10; **November 9, 2036** |
| O7 | Software Ballast | AI fails both P2 and P10; software passes. AI commitments are reduced or renegotiated without default, while VMware and other infrastructure software fund debt service. Owner-cash margin: 21–29%, 28–35%, then 26–33%. | **15%** | AI deployment and competition risks are material, while VMware’s installed workload and current renewals provide an independent cash engine. | P2 AI failure, P5 software evidence and final tests at **P10, November 9, 2036** |
| O8 | Dual Erosion | AI fails P2/P10 and software fails, but Broadcom remains solvent. Inventory, purchase commitments, restructuring and customer migration impair operations. Owner-cash margin: 14–24%, 18–27%, then 20–27%. Cash/revolver absorb the adjustment; dividends, buybacks and debt repayment are curtailed. | **11%** | Simultaneous operating disappointment is plausible because both businesses face powerful customers and substitutes, but current cash generation, contracts and diversification prevent assigning it the restructuring probability. | Final operating tests at **P10, November 9, 2036**, provided O9/O10 never trigger |
| O9 | Financing Loss | A material AI customer or SPV defaults or restructures and causes a Broadcom backstop payment, asset assumption/repurchase or related loss; Broadcom remains solvent. Trigger-period owner-cash margin is −45% to 5%, with 18–32% after workout if operations recover. Financing can include debt, equity or asset sales. | **7%** | Anthropic’s $131.9 billion liquid resources and positive operating cash reduce near-term risk; $895.4 billion of commitments, $161.2 billion of Broadcom lease rent, conditional note funding and OpenAI opacity preserve a material tail. | First qualifying default/restructuring through P10; otherwise impossible after **November 9, 2036** for this forecast |
| O10 | Corporate Restructuring | Broadcom cannot meet or refinance obligations and enters bankruptcy, liquidation, receivership or a coercive debt restructuring. Owner cash is non-positive at the trigger; later value requires a recovery or liquidation analysis rather than a going-concern DCF. | **1%** | Strong current owner cash, cash balances and long-dated debt make this remote. Gross backstop exposure, purchase commitments and concentrated operating risk make zero inappropriate. | Immediately upon the qualifying event through **November 9, 2036** |

### Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| FY2027 and FY2028 AI-revenue trajectory | Management prepared remarks; analyst follow-ups | [Broadcom official Q3 webcast](https://edge.media-server.com/mmc/p/xgg97b75); actual Q3 and Q4 guidance in [September 2 earnings release](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial) | **Drives O1–O8.** Converted into P2 breadth/revenue and P10 durability tests; $115/$230 billion statements are evidence of management expectations, not adopted forecasts. |
| Supply bottlenecks and data-center readiness | Joseph Moore, Blayne Curtis, Will Stein and Jim Schneider in Q3 Q&A | Management acknowledged land, power, shell, HBM, substrates and wafers as constraints; [official call archive](https://investors.broadcom.com/company-information/past-events) | **Drives O3/O4 and conditions O1/O2/O5/O6.** Timing can delay a valid platform without destroying it. |
| Revenue and content per gigawatt | Stacy Rasgon in Q3 Q&A | Management described $20–30 billion of Broadcom content per deployed GW but also said not every announced GW would be ready in FY2027–28; [Q3 webcast](https://edge.media-server.com/mmc/p/xgg97b75) | **Conditions O1–O6.** Useful for deployment mechanics, rejected as a standalone outcome because gigawatts and content are not independently enforceable revenue. |
| Maximum off-balance-sheet exposure | Melius Q&A; financial press | [Q3 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm); [October 8-K, Item 2.03](https://investors.broadcom.com/static-files/0ee4f6b7-4a23-4de0-8f3e-48f147ae30d3); [Anthropic S-1/A p. 176](https://www.sec.gov/Archives/edgar/data/2130357/000162828026068676/anthropicpbc-sx1ax1.htm) | **Drives O9 and conditions all AI paths.** The October SPV finances existing lease rent; $72 billion is a gross two-instrument bound, not expected loss. |
| Whether frontier labs control silicon choice | Vivek Arya in Q3 Q&A | OpenAI and Anthropic disclose diversified chip portfolios; [OpenAI infrastructure strategy](https://openai.com/index/accelerating-the-next-phase-ai/); [Anthropic compute announcement](https://www.anthropic.com/news/google-broadcom-partnership-compute) | **Drives O5/O6 and O7/O8.** Partners and cloud providers can redirect workload even when Broadcom has a current design. |
| Anthropic solvency and compute commitments | News coverage of Anthropic IPO; management financing comments | [Anthropic November 2 Form S-1/A, pp. 23, 166, 170 and 173–176](https://www.sec.gov/Archives/edgar/data/2130357/000162828026068676/anthropicpbc-sx1ax1.htm) | **Drives O9.** Primary filing rejects both “risk-free backlog” and “imminent collapse”: current liquidity is strong, but commitments are extraordinary. |
| OpenAI custom accelerator | Joint company announcement; management | [OpenAI Jalapeño announcement, June 24, 2026](https://openai.com/index/openai-broadcom-jalapeno-inference-chip/) | **Drives O1–O6.** Working engineering samples and multi-generation intent are stronger than a term sheet; final performance and large-scale deployment remain prospective. |
| Google and Anthropic TPU expansion | Company announcement | [Broadcom April 6 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1730168/000119312526144028/d87999d8k.htm) | **Drives O1–O6.** Google agreement extends to 2031; Anthropic consumption is explicitly contingent on commercial success. |
| Marvell custom-silicon win at Google | Competitor announcement and trade press | [Marvell August 19 Form 8-K, Item 1.01](https://investor.marvell.com/sec-filings/all-sec-filings/content/0001193125-26-356217/0001193125-26-356217.pdf) | **Drives O5/O6 and conditions O1–O4.** Demonstrates customer multi-sourcing and credible competition for products attached to the TPU ecosystem. |
| AMD, NVIDIA and Qualcomm alternatives | Competitor announcements | [AMD Q3 results](https://ir.amd.com/news-events/press-releases/detail/1303/amd-reports-third-quarter-2026-financial-results); [NVIDIA–OpenAI partnership](https://investor.nvidia.com/news/press-release-details/2025/OpenAI-and-NVIDIA-Announce-Strategic-Partnership-to-Deploy-10-Gigawatts-of-NVIDIA-Systems/default.aspx); [Qualcomm–Amazon collaboration](https://investor.qualcomm.com/news-events/press-releases/news-details/2026/Qualcomm-Announces-Multi-Generational-Product-Collaboration-with-Amazon-to-Build-Next-Generation-AI-Data-Center-Infrastructure/default.aspx) | **Conditions every AI operating path.** Confirms substitution and bargaining power; rejected as separate outcomes because the observable result is captured by the P2/P10 platform tests. |
| XPU/HBM gross-margin dilution | Management and analyst Q&A | Management guided Q4 consolidated gross margin to approximately 73%, down from 78%, while maintaining 66% non-GAAP operating margin; [Q3 webcast](https://edge.media-server.com/mmc/p/xgg97b75) | **Conditions O1–O6.** Entered in owner-cash ranges; rejected as a separate outcome because mix is not a distinct business mechanism. |
| VMware customer migration and pricing backlash | CIO/trade press, practitioner discussion and customer litigation reports | Primary confirmation is limited; regulator request in [Case T-280/26 R](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62026TO0280(01)) and competitor evidence in [Nutanix FY2026 10-K, Risk Factors](https://www.sec.gov/Archives/edgar/data/1618732/000162828026062216/ntnx-20260731.htm) | **Drives software-fail branches O2/O4/O6/O8.** Specific survey, pricing and Tesco figures remain unverified leads and were not used quantitatively. |
| VMware long-term renewals | Broadcom announcements and customer statements | [DOCOMO ten-year agreement](https://investors.broadcom.com/news-releases/news-release-details/broadcom-advance-ntt-docomos-private-cloud-vmware-cloud); [FedEx continuation](https://investors.broadcom.com/news-releases/news-release-details/broadcom-announces-continued-infrastructure-agreement-fedex) | **Drives software-pass branches O1/O3/O5/O7.** Demonstrates that some mission-critical customers accept the post-acquisition platform and contract structure. |
| VMware Private AI Cloud and VM API | Management announcements | [Private AI Cloud announcement](https://investors.broadcom.com/news-releases/news-release-details/broadcom-introduces-vmware-private-ai-cloud-enabling-enterprises); [VM API contribution, November 9](https://investors.broadcom.com/news-releases/news-release-details/broadcom-contributes-vm-api-open-source-project-cloud-native) | **Conditions software paths.** Could improve relevance and ecosystem participation but also portability; rejected as an independent outcome until revenue or retention is disclosed. |
| EU VMware licensing inquiry | Regulator and legal reporting | [EU General Court Case T-280/26 R, ¶¶1–13 and 114–117](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62026TO0280(01)) | **Conditions software-fail outcomes.** It is a compulsory information request and active proceeding, not a current infringement finding. |
| Management’s FY2028 adjusted-EPS statement | Management prepared remarks; analysts | [Broadcom official Q3 webcast](https://edge.media-server.com/mmc/p/xgg97b75) | **Rejected as an outcome and valuation input.** EPS is a result of revenue, margin, tax and shares—not a causal mechanism—and lacks a GAAP bridge over the forecast. |
| Tax incentives and global minimum tax | Management and latest filings | [Broadcom FY2025 10-K, income-tax note](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm); Q3-call Q4 non-GAAP tax commentary | **Conditions every outcome.** It changes owner cash but does not determine which business mechanism occurs. |
| Hock Tan succession and CFO transition | Proxy and company filing | [Broadcom 2026 proxy, Board and Compensation sections](https://www.sec.gov/Archives/edgar/data/1730168/000119312526085691/d49254ddef14a.htm); [June 12 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/1730168/000119312526140574/d109450d8k.htm) | **Conditions all outcomes.** Succession affects execution and capital allocation; no announced CEO departure supports a separate path. |