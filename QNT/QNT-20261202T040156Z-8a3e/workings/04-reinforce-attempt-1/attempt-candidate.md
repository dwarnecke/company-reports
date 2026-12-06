# 04 Reinforce | Quantinuum Inc. (Nasdaq QNT)

**The weighted model value remains $3.9597 per Class A share as of December 1, 2026.** All five of the largest sensitivities concern Protected Platform revenue. New evidence shows wider use of Quantinuum’s platform and confirms that customers sign substantial contracts for dedicated systems. It leaves three inputs unresolved: conversion to paid production, the annual pace of accepted installations, and realized access and software prices after bundling. The model’s existing figures remain the middle-case judgments for Protected Platform, with its probability at **0.15**.

## How the assumptions were ranked

I reran the Model calculation at both ends of **49 input ranges**, changing one assumption at a time and applying each shared assumption across all relevant outcomes in the same run. I ranked the absolute difference between the two probability-weighted values after the common-equity floor. The ranges are judgmental brackets based on the evidence available before the new research. The endpoints measure sensitivity and have no probabilities of their own. The discount-rate formula, outcome definitions and weights were fixed in the runs. The PowerShell wrapper reproduces the Model control of **$3.959741** before applying an endpoint. [03-model.md, constants and material assumptions](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/03-model.md), [04-reinforce-sensitivity.ps1](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/workings/04-reinforce-sensitivity.ps1)

The volume tests preserve the P5 anchors. **N1** holds P10 volume fixed and changes growth after P10, with the new volume level reached by P18 so that the forecast approaches terminal growth at the original rate. **N2** changes the adoption level reached by P10 and carries that proportional difference into later periods. The five retained their rank after aligning N1’s last two years to the original growth rate. The three unit-price tests each change only one price curve, with the adjustment phased in over P6–P10 and held proportionately thereafter. Modeled gross-margin ratios continue to apply. Because the two volume tests describe successive portions of the same path and the pricing tests share buyers, their value changes cannot be added.

## Research on the five assumptions

### N1 · Protected Platform volume after P10

The Model goes from **480 paid access equivalents and 50 dedicated systems in P10** to **980 and 102 in P20**, plus 780 software equivalents. The screen tested **650 to 1,400** P20 access equivalents, with the hardware and software volumes moving in the same proportion. The lower bracket represents continued expansion with fewer deployments after P10. The upper bracket represents wider uptake in the same customer market. The derived P20 revenue endpoints are approximately **$6.90 billion and $14.86 billion**, at base prices, against **$10.40 billion** in the Model. These are conditional volumes, with customer penetration beyond P10 particularly uncertain. [02-weigh.md, U assumptions and Size table](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/02-weigh.md), [03-model.md, U schedules](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/03-model.md)

ASML recognized **4 EUV systems in 2016, 11 in 2017 and 48 in 2025**. In 2025, field upgrades also contributed to growing installed-base revenue. This is an observed example of a complex system moving into repeat purchases with an upgrade business alongside it. The same evidence puts Quantinuum’s **102 annual installations** in perspective. IBM reported **over 90 cumulative quantum systems** deployed by June 2026, including its own cloud fleet and dedicated installations. VTT’s follow-on IQM contract covers two generations, along with cloud access and two years of maintenance. It demonstrates repeat procurement while showing that a single buyer can account for multiple machines and many users. Quantinuum’s own Commerce agreement funds work on components and prototypes that could ease manufacturing constraints. The agreement supplies no annual manufacturing or commissioning rate. [ASML, FY2017 Form 20-F, Financial Performance, net system sales](https://www.sec.gov/Archives/edgar/data/937966/000093796618000007/a2017integratedreportbased.htm), [ASML, FY2025 Form 20-F, Financial Performance, systems sold and field options](https://www.sec.gov/Archives/edgar/data/937966/000162828026011377/asml-2025xannualxreportx.htm), [IBM, June 2 quantum investment announcement, Global Quantum Fleet](https://newsroom.ibm.com/2026-06-02-ibm-commits-more-than-10-billion-to-quantum-computing,-funding-its-roadmap-from-todays-leading-systems-to-the-worlds-first-fault-tolerant-quantum-computers), [VTT, May 20 IQM procurement announcement, delivery and maintenance terms](https://www.vttresearch.com/en/news-and-ideas/iqm-quantum-computers-supply-finland-world-leading-superconducting-300-qubit-quantum), [U.S. Commerce and Quantinuum, Other Transaction Agreement, Article II and Attachment 1](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/exhibit101crdo-quantinuumx.htm)

**Kept 980 access equivalents and 102 dedicated deliveries in P20.** The comparables establish that replacement cycles can support growth and show how widely the distribution model can vary. They leave the pace for a mature Quantinuum platform unsettled. Repeated customer acceptances, manufacturing throughput and renewal counts across a replacement cycle would support a different figure.

### N2 · Protected Platform volume through P10

The Model’s **480** P10 access equivalents sit between a slower conversion case of **365** and wider adoption at **600**. Those values represent roughly **7.3% to 12.0%** of Weigh’s estimated **5,000** annual buyers before adding dedicated buyers. The low end is closer to Competitive Utility’s 300 access equivalents. The high end assumes that more buyers of classical cloud, accelerators or simulation also buy production quantum computing. Applying the volume change across the three product lines gives **$2.7375 billion to $4.5000 billion** of derived P10 revenue versus **$3.6000 billion** in Model. The denominator remains Weigh’s market judgment. [02-weigh.md, C and U Size rows](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/02-weigh.md), [03-model.md, U product schedule](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/03-model.md)

Quantinuum reports Nexus adoption by **more than 200 organizations**, approximately **45% growth**, **more than 1,000 active developers** and a **tenfold increase** in annual job submissions across the two August-to-August periods ending in 2025 and 2026. Those are direct measures of platform use. The published terms permit free evaluation, trial and beta access. Oak Ridge’s program also allocates access to Quantinuum and other systems and reports that most projects focus on proof of principle or new methods. IBM’s **more than 340 network members** and **more than $1.1 billion of quantum contracts signed since 2017** provide a separate industry scale check. The network count and cumulative contract value do not reveal a paid production cohort or annual recurring spend. A Japanese government technology case study documents a gate-model molecular workflow run with IBM, RIKEN and Cleveland Clinic, classifies it as validation, and reports continuing dependence on classical computing. [Quantinuum, Quantum World Congress 2026, §4, Nexus adoption](https://www.quantinuum.com/blog/quantum-world-congress-2026-cutting-through-the-noise-to-deliver-the-next-era-of-compute), [Quantinuum, Nexus Platform Terms v5.0, free-access terms](https://nexus.quantinuum.com/auth/terms_and_conditions/current/), [ORNL, Quantum Computing User Program, priorities and allocations](https://docs.olcf.ornl.gov/quantum/quantum_access.html), [IBM, June 2 announcement, Expanding Adoption](https://newsroom.ibm.com/2026-06-02-ibm-commits-more-than-10-billion-to-quantum-computing,-funding-its-roadmap-from-todays-leading-systems-to-the-worlds-first-fault-tolerant-quantum-computers), [NEDO, IBM–RIKEN–Cleveland Clinic use case, pp. 313–315](https://www.quantum-computing-use-cases.nedo.go.jp/english/use_cases/78-e.pdf)

**Kept 480 P10 access equivalents and the 0.15 outcome probability.** The adoption count establishes a larger starting pool. The share already paying, the proportion of paying accounts running recurring production, and the conversion rate after a validated cost advantage remain unknown. Those are the quantities that would move the conditional count or the probability.

### N3 · Protected Platform access price

The P10 model price is **$4.00 million per annual access equivalent**, excluding software revenue recognized on the same customer relationship. The **$2.25–5.00 million** bracket is informed by the original H2 menu prices and the range between capacity commitments and larger enterprise contracts. D-Wave’s Q Alliance booking is **€10 million** recognized over five years after installation. That is **$2.1814 million per year**, derived by straight-line annualization and translation. The same disclosure identifies a **$10 million, two-year** enterprise agreement as a bundle of cloud access and professional services, equivalent to **$5 million per year** before allocating services. The two contracts have different terms and use annealing, which limits their comparability to gate-model production. [Microsoft, Azure Quantum pricing, Quantinuum subscriptions](https://learn.microsoft.com/en-us/azure/quantum/pricing#quantinuum), [D-Wave, July investor presentation filed with SEC, slide 77, Revenue Recognition](https://www.sec.gov/Archives/edgar/data/1907982/000190798226000078/d-waveinvestorday_fullda.htm)

Quantinuum’s public system terms place actual subscription terms in signed order forms and meter use in job-dependent hardware credits. IBM offers metered use, prepaid use, a negotiated enterprise subscription and dedicated on-premises access. Its compute-minute equivalent cannot be converted directly to Quantinuum credits or to comparable cost per result. The new contracts establish that customers can support multimillion-dollar spending. They also show why headline contract value can overstate realized recurring access revenue. [Quantinuum, System Access Terms, Subscription Agreement definition and §1](https://nexus.quantinuum.com/auth/terms_and_conditions/quantum_system), [IBM Quantum Documentation, Plans overview, Resource Units and plan descriptions](https://quantum.cloud.ibm.com/docs/en/ibm-quantum-platform/plans-overview)

**Kept $4.00 million in P10 and $5.33 million in P20.** Protected Platform assumes multiple validated paid workloads per account. The evidence does not settle the incremental price of those workloads or the amount the cloud channel retains. A renewal disclosing usage, services, discounts and net cash received would carry more weight than a new headline booking.

### N4 · Protected Platform software and services price

The Model uses **$1.60 million** per P10 software or implementation equivalent and **$2.32 million** in P20. The screen tested **$0.75–2.10 million** at P10. The lower endpoint allows a narrower implementation or less revenue allocated to software in bundled contracts. The upper endpoint assumes broader enterprise deployment. Quantinuum’s InQuanto manual says some licenses include access to H1. Q-CTRL offers both a direct software license and an enterprise package with IBM hardware and services under one contract. These are concrete packaging choices that can shift the software share of an order. [Quantinuum, InQuanto 2.1.1 user guide, §4.1](https://docs.quantinuum.com/inquanto/_downloads/d505e28b3c05e5ef3239f87afb9f832a/inquanto211.pdf#page=16), [Q-CTRL, Fire Opal on IBM Quantum, enterprise offering and FAQ](https://q-ctrl.com/fire-opal/fire-opal-ibm-quantum)

New buyer-side evidence includes a Medical Research Council purchase order for **$18,877** of Schrödinger software and courses. It prices one research purchase with limited scope. At the enterprise end, Schrödinger reported **$3.9 million** average 2025 annual contract value among its commercial customers above $1 million and described a three-year expansion with Novartis. Its June 2026 filing distinguishes licenses, hosted subscriptions, maintenance and professional services. Six-month professional services were **$5.857 million** of **$68.104 million** software revenue, and some implementation is billed for one-time work. The contract amount and the enterprise average measure different customer scopes. [UK Research and Innovation, Medical Research Council purchase order 4050949834, p. 1](https://www.contractsfinder.service.gov.uk/Notice/Attachment/ed1810a2-2efc-44e2-a3a7-af2323ff8a55#page=1), [Schrödinger, FY2025 annual report, commercial customer cohort and expanded Novartis software agreement](https://www.sec.gov/Archives/edgar/data/1490978/000149097826000030/schrodingerformars2026.pdf#page=9), [Schrödinger, Q2 2026 Form 10-Q, Software Products and Services and related revenue table](https://www.sec.gov/Archives/edgar/data/1490978/000149097826000068/sdgr-20260630.htm)

**Kept $1.60 million in P10 and $2.32 million in P20.** The new evidence tests the difference between an ordinary license and a broad deployment. It does not establish the mix within the modeled 300 P10 equivalents. The crucial missing figure is incremental annual spending on software and integration after allocating bundled compute and excluding one-time work. That also limits how much weight to place on the modeled software price independently of N3.

### N5 · Protected Platform dedicated hardware price

The P10 Model price is **$24 million** per dedicated installation. The **$20–35 million** bracket runs from an observed single-system sale to the approximate commercial package size for newer systems. IonQ disclosed **$25 million** for deploying Superion 256 at Florida International University. The buyer confirms the signed agreement and gives **late 2027** as expected arrival. IonQ’s **$33 million** SDT contract includes a separate quantum-memory platform. It supports a higher package amount and leaves the standalone system price unresolved. Neither announcement establishes final acceptance or realized net revenue. [IonQ, Q3 2026 Form 8-K Exhibit 99.1, Recent Commercial Highlights](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449779/ionq-ex99_1.htm), [Florida International University, September 23 procurement announcement](https://news.fiu.edu/2026/miamis-first-quantum-computer-coming-to-fiu), [IonQ and SDT, September 21 announcement, contract scope](https://ionq.com/news/ionq-and-sdt-announce-the-first-strategic-partnership-to-bring-both-advanced-quantum-computing-and-quantum-networking-to-the-asia-pacific-region)

On the lower side, EuroHPC’s Euro-Q-Exa contract covers **two systems for €25 million**, or **$27.27 million total** and a **$13.63 million** simple average. The actual price split is undisclosed. GENCI’s **€8.5 million** Lucy package, **$9.27 million** translated, includes delivery, installation and software and hardware maintenance for a smaller photonic machine. These procurements show that buyers can choose materially cheaper systems with different capabilities. I give greater weight to the FIU order as a single dedicated trapped-ion deployment. The EUR conversions use the December 1 ECB reference rate of **$1.0907 per EUR** for procurement comparison only. Quantinuum’s financial statements and model are in USD. [EuroHPC JU, Euro-Q-Exa contract signature, scope and total](https://www.eurohpc-ju.europa.eu/signature-procurement-contract-eurohpc-quantum-computer-located-germany-2024-10-15_en), [GENCI and CEA, EuroQCS-France acquisition, p. 1](https://genci.fr/sites/default/files/brique/fichier/09-2024/CP_Acquisition%20EuroQCS-France_EN_24092024_V0.pdf#page=1), [ECB, Euro Foreign Exchange Reference Rates, Dec. 1, USD row](https://www.ecb.europa.eu/stats/shared/pdf/eurofxref.pdf?18201383c7211f26633c164c009ba750=#page=1)

**Kept $24 million in P10 and $33 million in P20.** The closest new order is near the P10 model price. The P20 figure still assumes larger system configurations and nominal price growth. Repeat accepted orders with the hardware, services and upgrade amounts disclosed would establish whether that assumption is sustainable.

## Remaining input screen

All figures below are judgments or derived values. Endpoints are shown in input order, so a higher expense can produce a lower value. Development brackets reflect different program scopes anchored to the current R&D budget and the other model paths. Market brackets use the Weigh buyer and installation anchors. Margin brackets use earlier utilization and mature cost profiles. Reinvestment and financing brackets use historical spending, the planned build, opening balances and lending capacity. Tax brackets use statutory rates, historical cash taxes and the reported loss asset. Liquidation brackets represent realizable claims and proceeds rather than September book value. Specific endpoint transformations are in the rerun script. [01-research.md, baseline, liquidity and one-offs](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/01-research.md), [02-weigh.md, Assumptions and Size](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/02-weigh.md), [03-model.md, material assumptions](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/03-model.md)

| Assumption | Low → high input | Weighted $/share at low → high |
|---|---:|---:|
| U mature EBIT margin | 19.2% → 33.0% | 3.0867 → 4.6718 |
| R P2 R&D | $175m → $435m | 4.2777 → 3.1887 |
| U return on new terminal capital | 11.0% → 22.82% | 3.6856 → 4.3483 |
| U P2 R&D | $435m → $825m | 4.0923 → 3.5640 |
| U perpetual growth | 2.0% → 4.5% | 3.6589 → 4.0709 |
| R P10 scale, dedicated system equivalents | 7 → 11 | 3.8677 → 4.2106 |
| Minimum operating cash, all going concerns | $50m → $175m | 4.0802 → 3.7747 |
| Core working capital, shared P1 ratio and later path shift | 8% → 22% of sales in P1 | 3.7878 → 3.4827 |
| Combined U.S. statutory tax | 21% → 28% | 4.0891 → 3.7871 |
| Additional purchased intangibles after P1 | 0% → 2% of sales | 3.9597 → 3.6975 |
| C mature EBIT margin | 6.2% → 19.0% | 3.9597 → 4.2181 |
| U P10 capex | $425m → $700m | 4.0485 → 3.8068 |
| FY2027 R&D feeding shared P1 | $390m → $500m | 4.0566 → 3.8197 |
| Extra October–November cash use versus base bridge | −$42.12m → $48.80m | 4.0692 → 3.8329 |
| R mature EBIT margin | 3.5% → 16.0% | 4.0089 → 4.1781 |
| C and U early capex, U P2 anchor and shared dollar shift | $85m → $220m | 4.0598 → 3.8950 |
| P P2 R&D | $81m → $251m | 4.0380 → 3.8907 |
| FY2027 capex feeding shared P1 | $85m → $145m | 4.0308 → 3.9016 |
| FY2027 SBC feeding shared P1 | $120m → $175m | 4.0136 → 3.8951 |
| Commerce first tranche, with related shares | $0m → $56m | 3.9597 → 4.0724 |
| FY2027 sales and G&A feeding shared P1 | $135m → $180m | 4.0007 → 3.9037 |
| Refinancing rate | 8.4% → 11.5% | 3.9764 → 3.8900 |
| U.S. operating losses available to listed parent | 0% → 25% | 3.9154 → 3.9787 |
| Financing share of net investment | 0% → 8% | 3.9183 → 3.9778 |
| Scalable operating reserve | 1% → 4% of sales | 3.9729 → 3.9262 |
| Shared P1 access gross margin, with delivery-cost shift across lines | 22% → 48% | 3.9353 → 3.9814 |
| P P10 scale, software equivalents | 140 → 195 | 3.9432 → 3.9868 |
| FY2027 D&A feeding shared P1 | $35.201m → $50m | 3.9430 → 3.9748 |
| U.S. share of operating profit | 60% → 90% | 3.9739 → 3.9451 |
| P mature EBIT margin | 4.0% → 18.0% | 3.9663 → 3.9880 |
| FY2027 access revenue feeding shared P1 | $42m → $70m | 3.9493 → 3.9702 |
| Exercise proceeds with gross options already counted | $0m → $7.367m | 3.9597 → 3.9789 |
| Dedicated hardware revenue feeding shared P1 | $0m → $21.6m | 3.9476 → 3.9622 |
| Opening usable U.K. losses | $0m → $218.184m | 3.9532 → 3.9603 |
| FY2027 software feeding shared P1 | $1.05m → $6m | 3.9571 → 3.9639 |
| Annual minimum cash tax proxy | $0.233m → $0.613m | 3.9626 → 3.9575 |
| F liquidation asset proceeds | $5m → $70m | 3.9597 → 3.9640 |
| R perpetual growth | 2.0% → 3.75% | 3.9575 → 3.9616 |
| P perpetual growth | 2.0% → 3.25% | 3.9595 → 3.9601 |
| F trade, lease and wind-down claims | $30m → $75m | 3.9597 → 3.9597 |
| C perpetual growth | 2.0% → 4.0% | 3.9597 → 3.9597 |
| Replacement timing, linked capex and D&A | 5 → 8 years | 3.9597 → 3.9597 |
| C P2 R&D | $340m → $625m | 3.9597 → 3.9597 |
| C P10 scale, dedicated system equivalents | 24 → 35 | 3.9597 → 3.9597 |

## Drivers and schedules after research

All drivers, schedules and probabilities in Model carry forward. The original script was rerun after testing and reproduced the scenario values and all four sensitivities. The three lowest top-five screening results of **$1.5115** occur when U reaches the equity floor. They capture the loss of its contribution at the current weight. They should be read alongside the unfloored outcome logic, particularly the substantial owner funding required before commercial scale. [03-model.md, outcome schedules, terminal valuation and sensitivities](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/03-model.md)

## Evidence

All external sources were retrieved December 1, 2026. Base figures and ranges are judgments. Weighted values are derived in USD per share. Criteria in the fifth column were recorded before the new source search. [04-reinforce-sensitivity.ps1, research tests and reruns](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261202T040156Z-8a3e/workings/04-reinforce-sensitivity.ps1)

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence, cited | Figure after or kept and why |
|---|---|---|---:|---|---|---|
| N1 | U paid volume after P10 | 980 P20 access equivalents, range 650–1,400. Other product volumes scale with access in the test. | $1.5115 → $7.6567 | Raise for replenishing installations, shorter acceptance cycles and multi-generation renewals. Lower for stalled second purchases or a persistent commissioning ceiling. | Repeat high-complexity system sales are possible. Current fleet and contract disclosures do not measure annual mature production. [ASML FY2025 Form 20-F, Financial Performance](https://www.sec.gov/Archives/edgar/data/937966/000162828026011377/asml-2025xannualxreportx.htm), [IBM, June 2, Global Quantum Fleet](https://newsroom.ibm.com/2026-06-02-ibm-commits-more-than-10-billion-to-quantum-computing,-funding-its-roadmap-from-todays-leading-systems-to-the-worlds-first-fault-tolerant-quantum-computers), [VTT, IQM delivery agreement](https://www.vttresearch.com/en/news-and-ideas/iqm-quantum-computers-supply-finland-world-leading-superconducting-300-qubit-quantum) | **Kept 980.** Annual acceptance and repeat-purchase rates remain unverified. |
| N2 | U paid volume through P10 | 480 P10 access equivalents, range 365–600. Other product volumes scale with access in the test. | $1.5115 → $6.7326 | Raise for independently documented paid production, repeat orders and rollout capacity. Lower for pilot-only use, delays or a smaller qualified buyer pool. | Nexus’s 200-plus organizations demonstrate reach. Trial access and research allocations leave conversion to recurring production open. [Quantinuum, QWC Nexus adoption](https://www.quantinuum.com/blog/quantum-world-congress-2026-cutting-through-the-noise-to-deliver-the-next-era-of-compute), [Quantinuum, Nexus Terms v5.0](https://nexus.quantinuum.com/auth/terms_and_conditions/current/), [ORNL, QCUP priorities](https://docs.olcf.ornl.gov/quantum/quantum_access.html) | **Kept 480.** The size of the paying production cohort is unknown. |
| N3 | U realized annual access price | $4.00m in P10, range $2.25m–$5.00m. | $1.5115 → $5.4579 | Raise for repeat net payments on multiple valuable workloads. Lower for cheaper comparable results, channel discounts or bundled prices with a smaller compute allocation. | Capacity and bundled enterprise contracts support different annual amounts. Quantinuum’s net order-form prices are unavailable. [D-Wave, SEC exhibit, slide 77](https://www.sec.gov/Archives/edgar/data/1907982/000190798226000078/d-waveinvestorday_fullda.htm), [Quantinuum, System Access Terms, subscription and credit definitions](https://nexus.quantinuum.com/auth/terms_and_conditions/quantum_system) | **Kept $4.00m.** Customer usage, renewals and channel fees would resolve the gap. |
| N4 | U realized software and implementation price | $1.60m in P10, range $0.75m–$2.10m. | $2.7255 → $4.6847 | Raise for paid deployments and renewals with independent software prices. Lower for cheaper substitutes, bundled access or one-time custom work. | A buyer invoice and enterprise cohort show a wide spread. Quantinuum and Q-CTRL document bundling. [UKRI, order 4050949834](https://www.contractsfinder.service.gov.uk/Notice/Attachment/ed1810a2-2efc-44e2-a3a7-af2323ff8a55#page=1), [Schrödinger, FY2025 annual report, commercial cohort](https://www.sec.gov/Archives/edgar/data/1490978/000149097826000030/schrodingerformars2026.pdf#page=9), [Quantinuum, InQuanto manual §4.1](https://docs.quantinuum.com/inquanto/_downloads/d505e28b3c05e5ef3239f87afb9f832a/inquanto211.pdf#page=16) | **Kept $1.60m.** The mix of paid licenses and implementation and the allocation of compute revenue are unsettled. |
| N5 | U dedicated hardware price | $24m in P10, range $20m–$35m. | $3.4941 → $5.2381 | Raise for accepted repeat orders at higher standalone prices. Lower for cheaper comparable installations or package values mainly attributable to services and other equipment. | FIU’s $25m trapped-ion deployment is near the input. SDT includes memory and EuroHPC specifies two systems in one lower-priced package. [IonQ, Q3 Exhibit 99.1, Commercial Highlights](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449779/ionq-ex99_1.htm), [FIU, signed installation agreement](https://news.fiu.edu/2026/miamis-first-quantum-computer-coming-to-fiu), [EuroHPC, Euro-Q-Exa procurement](https://www.eurohpc-ju.europa.eu/signature-procurement-contract-eurohpc-quantum-computer-located-germany-2024-10-15_en) | **Kept $24m.** The closest new order supports the current scale. Future unit mix and accepted prices remain open. |

## Sensitivities

USD per Class A share after the floor. The table gives the rerun values from the unchanged Model. Parentheses show unfloored values when the floor applies.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| R | 2.61 | 2.66 | 2.63 | 2.45 |
| C | 0.00 (−1.87) | 0.00 (−2.02) | 0.00 (−2.03) | 0.00 (−5.20) |
| U | 24.50 | 10.99 | 16.06 | 17.42 |
| P | 3.25 | 3.31 | 3.27 | 3.19 |
| F | 0.00 (−0.0416) | 0.00 (−0.0380) | 0.00 (−0.0398) | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| R | Research Supplier | 0.45 | $2.6307 |
| C | Competitive Utility | 0.20 | $0.0000 |
| U | Protected Platform | 0.15 | $16.3218 |
| P | Software Pivot | 0.10 | $3.2766 |
| F | Financial Failure | 0.10 | $0.0000 |
| | **Probability-weighted value** | **1.00** | **$3.9597** |

## Change log

No evidence row changed an outcome probability or value.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|