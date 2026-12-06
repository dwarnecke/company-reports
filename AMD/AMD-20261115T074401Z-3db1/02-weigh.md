# AMD — Weigh stage

## Conclusion

Five mutually exclusive outcomes survive the evidence. The most likely is that AMD becomes a large but co-designed, non-exclusive supplier in a multi-vendor AI market. A broader open-platform breakthrough is credible but not yet demonstrated outside a few anchor customers. The principal downside is not necessarily low revenue: AMD may achieve substantial deployments while warrants, working capital, equity investments, capacity commitments, leases and guarantees absorb much of the cash economics.

The final unconditional probabilities are:

- Open platform: **30%**
- Co-designed supplier: **43%**
- Subsidized scale: **17%**
- Platform displacement: **8%**
- Funding rupture or restructuring: **2%**

They sum to exactly **1.00** without rescaling. No market quote, analyst estimate, rating, price target or reverse DCF entered the outcome definitions, economics or probabilities.

## Scope and evidence conventions

- **Valuation date:** November 15, 2026, from PowerShell at `2026-11-15 02:13:37 -06:00`.
- **Security:** Advanced Micro Devices, Inc. common stock, $0.01 par value, ticker **AMD**, listed on the Nasdaq Global Select Market.
- **Sourced fact** means reported in a cited primary source.
- **Derived** means arithmetic from disclosed inputs.
- **Judgment** means an outcome definition, probability or forecast assumption selected from the primary evidence.
- New web sources were retrieved on November 15, 2026 between 02:08 and 02:13 CST. The core filings carried forward from research were retrieved at approximately 02:02 CST.
- Calculations were reproduced with decimal arithmetic in `02-weigh-outcomes.ps1`; the script checks `2 + 3 = 5`, the owner-cash bridge, management-target implications and the probability sum.

Outside commentary was used only to identify questions. Probabilities and assumptions were chosen from filings, official transcripts, contractual disclosures and company or partner announcements.

## Important update to the research stage

No research-stage baseline figure has been found wrong. Two later disclosures materially sharpen it:

1. **Anthropic commitment and AMD funding:** Anthropic’s November 10 S-1/A says its initial 2027 AMD capacity is subject to satisfactory deployment proposals covering pricing, financing, purchase and capacity terms. If fully procured, that initial capacity would cost Anthropic more than $20 billion. It also says AMD agreed to buy approximately **$2.5 billion** of Anthropic Class N shares in the concurrent IPO placement, reducing dollar-for-dollar AMD’s earlier up-to-$5 billion equity commitment. Therefore, the $2.5 billion is **not additive** to AMD’s September 2026 conditional equity commitments; it is a proposed draw against them. The placement had not closed by the valuation date. [Anthropic, November 10, 2026 Form S-1/A, “AMD Agreement,” pp. 171 and 180, and cover/concurrent private placement](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

2. **Current 2027 management marker:** AMD now says 2027 company revenue should grow more than 80%, Data Center should exceed 80% of company revenue, server revenue should approximately double, and Data Center AI should grow significantly more than double. These are management forecasts, not analytical assumptions. [AMD, Q3 2026 earnings-call transcript, prepared remarks pp. 2–6 and Q&A pp. 6–12](https://d1io3yog0oux5.cloudfront.net/_c6535fc3a678e68d3bb60c4bb4dc902e/amd/db/841/9247/webcast_transcript/AMD_Q3_2026_Earnings_Call.pdf).

## Starting economics

### Current owner-cash reference

The research-stage TTM bridge is reproduced below. It is reported and unnormalized; SBC remains an expense.

| Owner-cash line | Amount, USD millions | Status |
|---|---:|---|
| Net income attributable to common | 7,619 | Derived TTM |
| Plus D&A | 3,046 | Derived TTM |
| Less capex | (2,075) | Derived TTM |
| Less working-capital investment | (4,164) | Derived TTM |
| Less long-term investment purchases | (1,152) | Derived TTM |
| Less cash acquisitions | (173) | Derived TTM |
| Owner cash before net borrowing | **3,101** | Derived; **6.82%** of revenue |
| Plus net borrowing | 3,851 | Derived |
| Owner cash after net borrowing | **6,952** | Derived; **15.30%** of revenue |

This contrast is decisive: the current bridge produces a 15.30% owner-cash margin only after $3.851 billion of net borrowing; without borrowing it is 6.82%. Both figures remain distorted by tax, warrant, investment and transaction one-offs described in research. The outcome margins below are normalized judgments rather than extrapolations of either figure.

### Guidance and scale markers

| Item | Amount | Classification |
|---|---:|---|
| 9M 2026 revenue | $35.166 billion | Sourced fact |
| Q4 2026 guidance midpoint | $17.000 billion | Sourced management forecast |
| Implied FY2026 revenue midpoint | **$52.166 billion** | Derived |
| Revenue implied by “greater than 80%” growth in 2027 | **Greater than $93.899 billion** | Derived management marker, not an analytical forecast |
| Data Center revenue implied if it also exceeds 80% of that total | **Greater than $75.119 billion** | Derived management marker |
| FY2025 revenue compounded at exactly 35% for three years | $85.225 billion | Derived illustration |
| FY2025 revenue compounded at exactly 35% for five years | $155.322 billion | Derived illustration |

The 35% calculations illustrate AMD’s November 2025 three-to-five-year target; the current 2027 marker is already above the three-year illustration. AMD’s targets remain non-GAAP and exclude recurring SBC, acquired-intangible amortization and other items, so they cannot be used directly as owner cash. [AMD, “AMD Unveils Strategy to Lead the $1 Trillion Compute Market,” “Long-Term Growth Targets”](https://ir.amd.com/news-events/press-releases/detail/1266/amd-unveils-strategy-to-lead-the-1-trillion-compute-market-and-accelerate-next-phase-of-growth).

### Cash-conversion and financing evidence

- Q3 Data Center operating margin was **34.03% derived** from $2.908 billion of operating income and $8.546 billion of revenue.
- Q3 company-reported free cash flow was $554 million, or **4.14% derived** of $13.377 billion revenue. This is AMD’s FCF measure, not the policy’s owner cash.
- Inventory rose approximately $3 billion sequentially in Q3. Across 9M 2026, inventory, receivables and prepayments consumed $3.543 billion, $2.894 billion and $2.061 billion respectively. [AMD Q3 2026 Form 10-Q, MD&A, “Operating Activities,” pp. 31–33](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).
- Maximum OpenAI and Meta warrants equal **19.22% derived** of the research-stage diluted-share proxy. At September 26 no warrant shares had vested; $4.5 billion of grant-date value remained to reduce qualifying revenue. [AMD Q3 2026 Form 10-Q, Note 14, pp. 22–23](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).
- Unconditional purchase commitments of $48.761 billion equal **107.32% derived** of TTM revenue. Of these, $33.4 billion falls in the remainder of 2026 and 2027.
- AMD separately disclosed $6.175 billion of cloud-capacity commitments, $13.3 billion of uncommenced data-center leases intended for assignment or sublease, $8.5 billion of maximum guarantees and up to $5.1 billion of conditional equity commitments. These amounts must not simply be added because their purposes and potential overlaps differ. [AMD Q3 2026 Form 10-Q, Notes 8 and 10–12, pp. 16–21, and MD&A pp. 31–32](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).
- Against $15.776 billion of liquidity, AMD had an undrawn $5 billion revolving facility and a $5.5 billion commercial-paper program. No supported partner was in default at quarter-end. This makes near-term restructuring unlikely, but does not make the commercial commitments equivalent to cash. [AMD Q3 2026 Form 10-Q, Notes 9 and 11 and MD&A “Liquidity and Capital Resources”](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

## Candidate investigation

### Contracted deployment versus headline capacity

The announced gigawatts are not homogeneous backlog.

- **OpenAI:** the initial one gigawatt of MI450 products is a binding purchase commitment. The remaining capacity up to six gigawatts is linked to later purchases and warrant milestones. The 160 million-share warrant expires in October 2030 and has additional technical, commercial and AMD stock-performance conditions. [AMD October 6, 2025 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/2488/000119312525230895/d28189d8k.htm).

- **Meta:** the amended master purchase agreement contains a binding initial one-gigawatt commitment. Further purchases up to six gigawatts determine later warrant tranches. In October 2026 AMD reported that initial Helios racks had been installed and were being tested, while existing Instinct products were already used in production for training, ranking and recommendations. [AMD February 24, 2026 Form 8-K, Item 1.01](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000045/amd-20260223.htm); [AMD, “AMD and Meta Advance Strategic Partnership,” “AMD Powering Meta Infrastructure, Today”](https://ir.amd.com/news-events/press-releases/detail/1302/amd-and-meta-advance-strategic-partnership-to-power-metas-superintelligence-infrastructure?read=full).

- **Anthropic:** the initial 2027 tranche has contractual force only after pricing, financing and capacity proposal conditions are met or waived. Full procurement would exceed $20 billion, while a similar-sized additional tranche remains potential rather than committed. AMD’s proposed $2.5 billion IPO investment would satisfy part of its up-to-$5 billion equity support. [Anthropic Form S-1/A, “AMD Agreement” and “Contractual Obligations,” pp. 171 and 180](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).

- **Broader cloud channel:** HPE reported a $1.2 billion Vultr Helios order; Oracle announced an initial 50,000-MI450 public-cloud deployment; and Microsoft says MI455X/Helios infrastructure is being integrated into Azure. These are important because they extend beyond the warrant-bearing anchor customers. [HPE, “HPE Secures Its First AMD Helios Order in $1.2 Billion Deal with Vultr,” lines 342–361](https://www.hpe.com/us/en/newsroom/press-release/2026/09/hpe-secures-its-first-amd-helios-order-in-12-billion-deal-with-vultr.html); [Oracle, “Oracle and AMD Expand Partnership,” announcement and availability section](https://www.oracle.com/news/announcement/ai-world-oracle-and-amd-expand-partnership-to-help-customers-achieve-next-generation-ai-scale-2025-10-14/); [Microsoft Azure, “Visit Azure and AMD at Microsoft Ignite and SC26,” MI455X section](https://techcommunity.microsoft.com/blog/azureinfrastructureblog/visit-azure-and-amd-at-microsoft-ignite-and-sc26/4570345).

This establishes a real 2026–27 deployment ramp. It does not establish that all advertised gigawatts will ship or that a self-sustaining, broad platform has formed.

### Platform breadth and customer bargaining power

The strongest contrary evidence comes from AMD’s own customers:

- OpenAI says NVIDIA remains the foundation of its infrastructure and the majority of its inference stack, while its silicon portfolio also includes AMD, AWS Trainium, Cerebras and a Broadcom-developed custom accelerator. [OpenAI, “Accelerating the Next Phase of AI,” infrastructure strategy section](https://openai.com/index/accelerating-the-next-phase-ai/).
- OpenAI and Broadcom separately announced plans for ten gigawatts of OpenAI-designed accelerators, with deployment targeted through 2029. [OpenAI, “OpenAI and Broadcom Announce Strategic Collaboration,” announcement details](https://openai.com/index/openai-and-broadcom-announce-strategic-collaboration/).
- Anthropic says it trains and serves Claude across AWS Trainium, Google TPUs, NVIDIA GPUs and AMD GPUs and has deliberately built a fungible compute pool that routes workloads by price and performance. [Anthropic Form S-1/A, “Multi-Chip Compute Approach,” pp. 141 and 196–197](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm).
- Meta is co-developing multiple MTIA generations with Broadcom and expressly describes a portfolio approach matching silicon to workloads. [Meta, “Meta Partners With Broadcom to Co-Develop Custom AI Silicon,” April 14, 2026](https://about.fb.com/news/2026/04/meta-partners-with-broadcom-to-co-develop-custom-ai-silicon/).
- Alphabet is selling TPU systems to external customers and says nearly 100 customers use them. It is also reducing PyTorch migration friction. [Alphabet, Q3 2026 earnings call, Google Cloud and TPU discussion](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx).

NVIDIA’s scale remains formidable: its July 2026 quarter produced $89.023 billion of Data Center revenue and a 75.0% corporate gross margin, compared with AMD’s $8.546 billion of Data Center revenue and 54% corporate GAAP gross margin in its September quarter. NVIDIA also disclosed $279 billion of supply and capacity commitments. [NVIDIA Q2 FY2027 Form 10-Q, Note 13 and MD&A](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm). NVIDIA describes CUDA’s cross-generation compatibility, libraries and installed base as lowering customer operating cost; that is NVIDIA’s characterization, but the revenue scale and customer disclosures show the ecosystem is not merely promotional. [NVIDIA FY2026 annual report, “CUDA Installed Base Powering AI Flywheel”](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000038/a2026-annualxreportxwebxfi.pdf).

Therefore AMD can win large deployments without becoming the default platform. That causal distinction separates Open platform from Co-designed supplier.

### ROCm evidence

Evidence is mixed:

- Positive primary evidence includes production Instinct use at Meta, general availability of MI300X on Azure, first Helios racks at five named customers and Anthropic’s ability to use four chip families.
- Practitioner reports continue to identify default-backend selection, performance and stability issues on particular vLLM/ROCm configurations. A September 2026 vLLM issue, for example, showed large performance differences between default and explicitly selected AMD attention backends. [vLLM GitHub issue 56945](https://github.com/vllm-project/vllm/issues/56945). These reports are workload-specific and not proof of platform-wide failure.
- The practitioner evidence was used only to identify production friction to test. It did not set the probabilities.

The deciding evidence will be repeat deployments, unassisted migration time, uptime and workload coverage outside the co-designed anchor customers.

### Cash economics and sponsored demand

AMD’s Q3 Data Center operating margin demonstrates that accelerator scale can produce accounting operating profit. The cash evidence remains less mature:

- Q3 company free cash flow was only $554 million during a $13.377 billion revenue quarter because of inventory and capacity investment.
- The current owner-cash bridge falls from 15.30% to 6.82% when net borrowing is excluded.
- Warrants reduce qualifying revenue and can transfer up to 320 million shares to customers.
- AMD is supporting infrastructure through compute purchases, leases, guarantees and equity stakes.
- The Anthropic proposal expressly couples GPU delivery milestones with AMD equity financing.
- Management says it is selectively investing alongside customers and supply-chain partners, including infrastructure identified years before delivery. [AMD Q3 2026 earnings-call transcript, Q&A pp. 7–8](https://d1io3yog0oux5.cloudfront.net/_c6535fc3a678e68d3bb60c4bb4dc902e/amd/db/841/9247/webcast_transcript/AMD_Q3_2026_Earnings_Call.pdf).

Contrary evidence is meaningful: no supported partner was in default; AMD has liquidity and unused borrowing capacity; initial customer deployments are operating; and Data Center’s Q3 operating margin was 34%. This supports a distinct Subsidized scale outcome rather than treating capital intensity as proof of failure.

### Other businesses and portfolio resilience

The non-accelerator franchises prevent Platform displacement from meaning the disappearance of AMD:

- Q3 server sales more than doubled year over year, and AMD reported more than 540 public-cloud EPYC instance types and more than 240 planned Venice platforms.
- Meta has deployed millions of EPYC processors.
- Embedded revenue grew 29% in Q3 and earned a 41% segment operating margin. AMD expects more than $18 billion of 2026 design wins, although design wins are not revenue.
- Client remains profitable, but management expects 2027 PC market units to decline by a double-digit percentage.
- Gaming revenue declined 40% year over year in Q3 as the existing console generation aged.

These businesses are cushions inside each outcome, not separate outcomes. They share the same capital base and cannot be valued independently here without double counting. [AMD Q3 2026 earnings-call transcript, prepared remarks pp. 1–6](https://d1io3yog0oux5.cloudfront.net/_c6535fc3a678e68d3bb60c4bb4dc902e/amd/db/841/9247/webcast_transcript/AMD_Q3_2026_Earnings_Call.pdf).

### Acquisitions

Taalas and World Labs are conditions, not separate outcomes. AMD agreed to approximately $2.9 billion of cash, stock and contingent consideration for Taalas and $8.2 billion of stock for World Labs, but disclosed no acquired revenue, owner cash or return threshold. Successful integration may improve inference silicon, workload knowledge and future systems; failure would raise SBC, amortization, retention costs and potential impairment without creating a distinct external demand mechanism. [AMD Q3 2026 Form 10-Q, Note 5, pp. 12–13](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

### Regulation and cross-cutting shocks

Export controls, tariffs, cyber events, macro demand and power constraints are conditions inside all five outcomes rather than independent outcomes.

Current rules restrict various Instinct, Venice and Versal products for China and other D-group jurisdictions. MI325 products licensed for China must undergo U.S. inspection and incur a 25% tariff on re-importation for that process. Further restriction could create inventory charges or promote domestic Chinese alternatives. [AMD Q3 2026 Form 10-Q, Risk Factors, “Legal and Regulatory Risks,” pp. 50–53](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm).

## Candidate disposition

| Candidate | Disposition | Reason |
|---|---|---|
| Broad, open second accelerator platform | Retained as **O1 Open platform** | Actual deployments and third-party cloud orders support it, but broad repeat demand and developer captivity are not yet demonstrated. |
| Large, co-designed multi-vendor supplier | Retained as **O2 Co-designed supplier** | Best matches customer disclosures: AMD is important, but customers deliberately preserve NVIDIA, TPU, Trainium and custom-silicon alternatives. |
| High revenue with weak owner cash | Retained as **O3 Subsidized scale** | Distinct mechanism: deployments occur, but AMD finances or guarantees enough of the ecosystem that shareholder cash conversion remains poor. |
| Software or roadmap exclusion | Retained as **O4 Platform displacement** | CUDA, custom silicon, TPUs and customer fungibility can displace AMD beyond its initial commitments, while EPYC and Embedded survive. |
| Default, recapitalization or restructuring | Retained separately as **O5 Funding rupture** | Required by its different financing and valuation mechanism; it does not overlap ordinary operating impairment. |
| Separate OpenAI, Meta and Anthropic outcomes | Merged | Customer identities differ, but the decisive mechanism is whether anchor deployments create a broad platform, remain co-designed, or require continuing support. |
| Generic AI-demand boom or bust | Rejected as a separate outcome | Market growth is cross-cutting and attracts rivals; it does not specify AMD’s competitive or cash mechanism. |
| Export, macro, power or cyber shock | Conditions inside all outcomes | Their effects depend on the operating and financing path and would otherwise create overlapping tails. |
| EPYC/Embedded rescue | Condition inside O4 | Those franchises cushion accelerator displacement but do not create a separate company-level causal path. |
| Acquisition success/failure | Condition inside O1–O4 | Taalas and World Labs influence execution and reinvestment but have no disclosed standalone economics. |

## Outcome economics and probability judgments

The owner-cash margins below use normalized net income attributable to common, already after interest, minority claims and SBC expense, plus D&A, less capex, working-capital investment and other identified reinvestment, plus net borrowing. They are stabilized ranges for the later model stage, not DCF schedules or fair values.

### O1 Open platform — 30%

AMD’s open rack, ROCm and Ethernet architecture becomes a broadly procured second platform rather than a collection of bespoke anchor deployments. OpenAI, Meta and Anthropic complete large follow-on tranches; Oracle, Azure, HPE/Vultr and additional clouds generate repeat demand; MI500 and later products retain workload competitiveness; and EPYC benefits from host-CPU and agentic demand.

The path can meet or exceed the current 2027 management marker and approach the greater-than-35% medium-term company growth objective. Data Center remains the dominant segment. Mature owner-cash margin is judged at **15%–20%**: below the greater-than-35% non-GAAP operating target because SBC, taxes, capex, working capital and ecosystem reinvestment remain economic costs. Early years are below that range.

Initial supply and working-capital investment may require further borrowing, but net borrowing falls to zero and then turns into repayment after the ramp. More customer warrants are likely to satisfy purchase milestones, although exercise still depends on separate contractual conditions.

The 30% probability reflects real production deployments, binding initial commitments and broader cloud orders. It is held below O2 because customers explicitly retain multiple chip architectures, NVIDIA remains much larger and independent ROCm adoption is not yet broad enough to prove platform status.

### O2 Co-designed supplier — 43%

AMD becomes a major but non-default supplier used where customer co-design, memory capacity, open standards or price-performance justify it. The binding initial commitments and much of the 2027 ramp occur, but customers continue allocating substantial workloads to NVIDIA, TPU, Trainium and internal ASICs. Follow-on purchases are customer- and workload-specific rather than ecosystem-driven.

Revenue grows materially during the initial deployment period, then converges toward high-single- to low-double-digit growth before slowing further. EPYC and Embedded contribute meaningful profit; accelerators remain large but lack default-platform pricing power.

Normalized mature owner-cash margin is judged at **9%–14%**. It improves from the current 6.82% ex-borrowing reference as inventory and prepayments normalize, but remains below O1 because large customers retain bargaining power and R&D must support several custom roadmaps. Initial borrowing is repaid after the deployment cycle; AMD does not materially expand customer guarantees or equity financing beyond announced arrangements.

This is the highest-probability outcome because it directly matches OpenAI’s, Anthropic’s and Meta’s disclosed multi-vendor strategies while recognizing that AMD products are already deployed in production.

### O3 Subsidized scale — 17%

Helios and EPYC sell in large volumes, potentially allowing AMD to meet the 2027 revenue marker, but continuing demand depends on warrants, equity purchases, capacity reservations, leases, guarantees or below-normal commercial economics. Reported revenue and segment operating profit therefore overstate the cash accruing to common owners.

Normalized owner cash averages **0%–6% of revenue** through the forecast even after including net borrowing under the prescribed bridge. Before net borrowing it can be negative in build years, while repayment and the unwind of customer support create negative owner cash in later years. Buybacks are suspended; debt and customer-related assets rise; and some investments or infrastructure support is impaired.

The 17% probability follows from the current 4.14% reported quarterly FCF margin, the 6.82% TTM owner-cash margin before net borrowing, customer warrants, Anthropic equity linkage and the scale of AMD’s commercial commitments. It is limited by the absence of current partner defaults, AMD’s available liquidity and the strong Q3 Data Center operating margin.

### O4 Platform displacement — 8%

The initial binding purchases are partly delivered, but ROCm coverage, rack reliability, TCO or successive-product execution fails to keep pace. NVIDIA’s ecosystem and customer-designed accelerators absorb follow-on capacity; non-binding gigawatt extensions lapse; and customer warrants largely fail to vest.

Accelerator revenue contracts after the initial ramp. Inventory, supply prepayments, acquired intangibles and customer-related investments incur impairments. EPYC, Client and Embedded prevent total operating collapse, but Data Center AI ceases to be a durable growth engine.

Owner cash is negative during the reset and stabilizes at **2%–7% of revenue**, funded initially from liquidity and the revolver. Net borrowing is repaid or refinanced from the remaining CPU and Embedded cash flows; no assumption is made that AMD continues large ecosystem-financing programs.

The probability is only 8% because first systems are online, several initial commitments are binding and the CPU/Embedded franchises are profitable. It remains material because each anchor customer has credible alternatives and AMD lacks demonstrated accelerator switching costs after contract expiry.

### O5 Funding rupture — 2%

A supported commercial partner defaults, AMD’s guarantees or unassigned leases crystallize, supply obligations cannot be matched to customer collections, and ordinary borrowing becomes unavailable or prohibitively costly. The resulting recapitalization, covenant negotiation, distressed asset sale or restructuring is separate from an operating disappointment.

There is no meaningful mature owner-cash margin or normal terminal-return assumption in this state. Owner cash is materially negative, buybacks cease, dilution or debt exchange is substantial, and the later model must use a restructuring or recovery framework rather than an ordinary going-concern DCF.

The probability is 2% because the gross commercial exposures are large and partner financing is integral to some deployments. It remains low because AMD had $15.776 billion of liquidity, unused revolving and commercial-paper capacity, no near-term debt maturity and no partner default at the last filing date.

## Required closing tables

### Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | **Open platform** | Anchor commitments expand into repeat, third-party demand; ROCm/Helios becomes a broadly procured second platform; Data Center remains dominant. Current 2027 marker can be met or exceeded. Mature owner-cash margin **15%–20% judgment**; temporary ramp borrowing is followed by zero net borrowing and repayments. | **30%** | Actual racks are online at major customers; OpenAI and Meta have binding initial gigawatts; Anthropic has a conditional initial tranche; OCI, Azure and HPE/Vultr broaden distribution. Contrary evidence is customer multi-sourcing, custom silicon and NVIDIA’s much larger scale. | 2027–28 shipment, utilization, uptime and gross-margin disclosures; repeat purchases outside warrant customers; MI500 deployments; independent ROCm workload coverage; post-warrant renewals around 2030–31. |
| O2 | **Co-designed supplier** | AMD remains an important workload-specific supplier inside multi-vendor fleets. Initial ramps occur, but follow-on allocations remain customer-specific. EPYC and Embedded stay profitable. Mature owner-cash margin **9%–14% judgment**; borrowing falls after the ramp. | **43%** | OpenAI, Anthropic and Meta expressly preserve multiple silicon options while deploying AMD in production. This directly supports large revenue without default-platform status. | Customer procurement mix and renewals through 2027–31; proportion of deployments outside OpenAI/Meta/Anthropic; cloud utilization; warrant tranches; disclosed CPU-versus-GPU economics. |
| O3 | **Subsidized scale** | Large deployments and reported growth continue, but warrants, equity funding, working capital, capacity commitments, leases and guarantees consume most shareholder cash. Owner-cash margin **0%–6% judgment**, with negative unwind or repayment years; debt rises and buybacks stop. | **17%** | TTM owner cash is only 6.82% before net borrowing; Q3 reported FCF margin was 4.14%; commercial support is substantial and Anthropic links deployment milestones to AMD equity financing. No current default and strong Data Center operating profit are contrary evidence. | Quarterly inventory turns, receivable collections and prepayment conversion; lease assignments and subleases beginning 2027; guarantee fair values or payments; partner credit; cash return per deployed gigawatt; warrant-related dilution. |
| O4 | **Platform displacement** | Initial commitments partly ship, but software, TCO, reliability or roadmap execution loses follow-on demand to CUDA, TPUs, Trainium and custom accelerators. Accelerator assets are impaired; EPYC and Embedded preserve a smaller company. Owner cash is initially negative, later **2%–7% judgment**. | **8%** | Customers have credible alternatives and actively develop custom silicon. Against that, AMD has binding initial demand, current production use and profitable non-accelerator franchises. | 2027 Helios acceptance and uptime; MI500 schedule and customer allocations; cancellation or non-renewal of later gigawatt tranches; ROCm production incidents; inventory and goodwill impairments. |
| O5 | **Funding rupture** | Partner default or failed infrastructure financing crystallizes guarantees, leases and supply obligations while capital access closes. AMD undergoes a recapitalization, distressed sale or restructuring; no ordinary mature owner-cash margin applies. | **2%** | Large contingent exposures support a separate financing tail. $15.776 billion liquidity, unused borrowing facilities, no near-term maturity and no current partner default keep it small. | Partner defaults, guarantee calls, failed lease assignments, credit-rating or covenant events, revolver/CP access and liquidity disclosures, principally during 2027–31. |

### Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| 2027 supply and greater-than-80% growth | Tom O’Malley Q&A; management guidance | [AMD Q3 2026 earnings-call transcript, pp. 2–7](https://d1io3yog0oux5.cloudfront.net/_c6535fc3a678e68d3bb60c4bb4dc902e/amd/db/841/9247/webcast_transcript/AMD_Q3_2026_Earnings_Call.pdf): management says supply is secured for the forecast, demand still exceeds supply, revenue should grow more than 80%, and Data Center should exceed 80% of 2027 revenue. | **Conditions O1–O3; failure supports O4.** It is a management forecast backed by customer plans, not booked revenue or an analytical base case. |
| Land, power, shell and customer financing | Vivek Arya Q&A | [AMD Q3 call, pp. 7–8](https://d1io3yog0oux5.cloudfront.net/_c6535fc3a678e68d3bb60c4bb4dc902e/amd/db/841/9247/webcast_transcript/AMD_Q3_2026_Earnings_Call.pdf): AMD says it knows the intended 2027 sites and is selectively investing alongside partners. [Meta Q3 2026 10-Q, Note 10 and MD&A](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm) reports $454.52 billion of contractual commitments and $135–145 billion of 2026 capex. | **Conditions O1–O3 and drives O5.** Physical infrastructure exists at scale, but its financing and completion remain critical. |
| Residual-value guarantees and ecosystem support | Vivek Arya Q&A; trade and financing discussion | [AMD Q3 2026 10-Q, Notes 8 and 11](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm): $8.5 billion maximum guarantees, $13.3 billion uncommenced leases and $6.2 billion compute commitments; no partner default at quarter-end. | **Drives O3; extreme realization drives O5.** The exposure is current and contractual, not merely a hypothetical industry practice. |
| Custom ASIC allocation versus AMD GPUs | Vivek Arya Q&A; customer announcements | [OpenAI–Broadcom ten-gigawatt announcement](https://openai.com/index/openai-and-broadcom-announce-strategic-collaboration/); [Meta–Broadcom MTIA announcement](https://about.fb.com/news/2026/04/meta-partners-with-broadcom-to-co-develop-custom-ai-silicon/); [Alphabet Q3 2026 call, TPU discussion](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx). | **Drives O2 and O4; contrary condition for O1.** Custom silicon is funded and deploying, not a remote design concept. |
| HBM/component inflation and customer pass-through | Joshua Buchalter Q&A | [AMD Q3 call, p. 9](https://d1io3yog0oux5.cloudfront.net/_c6535fc3a678e68d3bb60c4bb4dc902e/amd/db/841/9247/webcast_transcript/AMD_Q3_2026_Earnings_Call.pdf): management cites supplier and customer long-term agreements and says cost increases are being shared. | **Conditions O1–O3.** Sharing costs mitigates but does not remove supplier bargaining power or gross-margin risk. |
| 2027 gross margin and operating leverage | Joshua Buchalter and Stacy Rasgon Q&A | [AMD Q3 call, pp. 9–12](https://d1io3yog0oux5.cloudfront.net/_c6535fc3a678e68d3bb60c4bb4dc902e/amd/db/841/9247/webcast_transcript/AMD_Q3_2026_Earnings_Call.pdf): AMD expects opex growth below half the revenue growth rate but says quarterly gross margin depends on AI-GPU/server mix and lacks detailed visibility. | **Separates O1 from O2/O3.** Operating leverage is possible, but AI GPUs are currently somewhat dilutive to corporate gross margin. |
| Warrant dilution and accounting | Tim Arcuri Q&A; AMD filings | [AMD Q3 2026 10-Q, Note 14](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm): up to 320 million shares, none vested at quarter-end, $4.5 billion unrecognized grant-date value. [AMD Q3 call, pp. 10–11](https://d1io3yog0oux5.cloudfront.net/_c6535fc3a678e68d3bb60c4bb4dc902e/amd/db/841/9247/webcast_transcript/AMD_Q3_2026_Earnings_Call.pdf): revenue guidance is already net of warrant contra-revenue. | **Conditions O1–O3.** The quarterly remeasurement charge is noncash and therefore rejected as owner-cash use, but contra-revenue and issued shares are real economics. |
| Treating “up to” gigawatts as backlog | Company announcements and headline discussion | [OpenAI 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/2488/000119312525230895/d28189d8k.htm) and [Meta 8-K, Item 1.01](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000045/amd-20260223.htm) make only the initial one-gigawatt purchases binding. [Anthropic S-1/A, “AMD Agreement”](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm) conditions the initial tranche on deployment proposals and describes later capacity as potential. | **Rejected.** The full headline capacity is neither homogeneous backlog nor unconditional revenue. Initial commitments still support O1–O3. |
| Third-party Helios distribution | HPE, Oracle, Microsoft and AMD announcements | [HPE/Vultr $1.2 billion order](https://www.hpe.com/us/en/newsroom/press-release/2026/09/hpe-secures-its-first-amd-helios-order-in-12-billion-deal-with-vultr.html); [Oracle initial 50,000-GPU deployment](https://www.oracle.com/news/announcement/ai-world-oracle-and-amd-expand-partnership-to-help-customers-achieve-next-generation-ai-scale-2025-10-14/); [Microsoft Azure MI455X integration](https://techcommunity.microsoft.com/blog/azureinfrastructureblog/visit-azure-and-amd-at-microsoft-ignite-and-sc26/4570345). | **Drives O1 and supports O2.** It is the best evidence that Helios can extend beyond warrant-bearing customers, although broad utilization data are not yet available. |
| ROCm production maturity | Practitioner GitHub and forum discussion; customer announcements | Practitioner issues identify configuration-specific performance and stability problems. Primary counterevidence includes [Meta production use](https://ir.amd.com/news-events/press-releases/detail/1302/amd-and-meta-advance-strategic-partnership-to-power-metas-superintelligence-infrastructure?read=full), [Azure MI300X availability](https://techcommunity.microsoft.com/blog/azureinfrastructureblog/visit-azure-and-amd-at-microsoft-ignite-and-sc26/4570345), and [Anthropic’s four-chip architecture](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm). | **Conditions O1/O2 and can drive O4.** Outside reports are leads, not probability inputs; broad production evidence remains incomplete. |
| PC correction in 2027 | Tom O’Malley and Harsh Kumar Q&A; management | [AMD Q3 call, pp. 3, 7 and 14](https://d1io3yog0oux5.cloudfront.net/_c6535fc3a678e68d3bb60c4bb4dc902e/amd/db/841/9247/webcast_transcript/AMD_Q3_2026_Earnings_Call.pdf): management plans for a double-digit PC-unit decline while emphasizing premium and enterprise segments and fungible supply. | **Conditions every ID; not a separate outcome.** Data Center’s expected scale makes PC weakness cross-cutting rather than company-defining. |
| Taalas and World Labs acquisitions | Management announcements and Q3 filing | [AMD Q3 2026 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm): approximately $2.9 billion for Taalas and $8.2 billion for World Labs, with no target revenue or cash-flow disclosure. | **Conditions O1–O4.** Successful integration supports future platforms; weak returns deepen O3 or produce O4 impairments. No evidence supports a separate outcome. |
| China export controls and tariffs | Filing risk disclosures and regulatory discussion | [AMD Q3 2026 10-Q, Risk Factors pp. 50–53](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm): product licensing restrictions, U.S. inspection and a 25% tariff on licensed MI325 China shipments, and risk of further controls. | **Conditions every ID.** Geography and regulation can change each operating path but would create overlapping tails if made a standalone outcome. |
| AI-lab capital availability and circular financing | Analyst financing questions; customer filings | [Anthropic S-1/A, “Compute Investments” and liquidity, pp. 143–144](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm): approximately $900.9 billion of aggregate commitments, $146.6 billion of pre-offering liquidity and expected IPO/private-placement proceeds; AMD’s proposed $2.5 billion investment reduces its existing commitment. | **Drives O3 and O5; supports near-term O1/O2 deployment.** Large customer financing capacity and very large fixed commitments coexist, so neither demand certainty nor failure can be inferred from headline capital alone. |