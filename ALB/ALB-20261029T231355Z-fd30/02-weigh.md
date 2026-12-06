# ALB — Weigh

**Valuation date:** 2026-10-29. **Evidence cut-off:** the same date. Albemarle scheduled Q3 2026 results for 2026-11-04, so Q2/H1 2026 is the latest available interim period. No market quote, rating, price target, consensus estimate, or reverse DCF entered the probabilities.

The full analysis is saved in [weigh.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/ALB-20261029T231355Z-fd30/weigh.md).

## Finding

The leading path is not a renamed lithium-price base case. It is a mixed, self-correcting commodity cycle in which demand continues growing, announced supply partly arrives, marginal capacity is periodically curtailed, and Albemarle limits expansion to resource-backed projects.

The resulting probabilities are:

- Adaptive Cycle: 35%
- Scarcity Expansion: 27%
- Supply Abundance: 20%
- Demand Displacement: 8%
- Operating Fracture: 8%
- Financial Restructuring: 2%

Primary evidence points both ways. Battery deployment and storage are growing quickly, inventories were tight in H1 2026, and recycling cannot provide comparable end-of-life feedstock until the mid-2030s. Conversely, Albemarle describes aggressive entry, while MinRes, Rio Tinto, and SQM have announced or commissioned material supply additions through 2030. CATL has moved sodium-ion into initial commercial production, but the IEA still places current sodium-ion capacity just above 1% of lithium-ion capacity and announced 2030 capacity around 7%.

## Candidate investigation

### Demand and storage

- **Sourced fact:** Albemarle reported Q2 2026 Energy Storage volume of 65 kt LCE, up 11% year over year. Its 2026 stationary-storage forecast rose to 900–1,100 GWh and its 2030 range to 1,500–2,000 GWh. Its 2026 sales-volume guidance is 225–235 kt LCE despite the Greenbushes CGP3 fire [S3, S17].
- **Independent primary check:** the IEA reports 2025 EV battery deployment of approximately 1.2 TWh, up almost 30%, and 108 GW of new battery-storage capacity, up 40%. Under current- and stated-policy cases, EV battery deployment approaches 3 TWh in 2030 and approximately 4–5 TWh in 2035 [S6–S7].
- **Contrary evidence:** U.S. clean-vehicle credits ended after 2025-09-30, the EU proposed a 90% rather than 100% tailpipe reduction from 2035, and China is reducing some EV tax support [S13–S15]. Policy therefore conditions R1–R4 rather than defining a separate outcome.

### Supply response

- **Sourced fact:** Albemarle describes lithium as highly competitive and characterized by aggressive expansion and entry by OEMs, traders, junior miners, and large diversified miners [S1].
- **Sourced fact:** MinRes restarted Bald Hill, with 140 ktpa SC6-equivalent capacity; Rio lists Rincon at 60 ktpa, Sal de Vida at 15 ktpa, Fénix expansion at 10 ktpa, and Nemaska at 28 ktpa; SQM expects 280–290 kt LCE production in 2026, over 300 kt capacity by end-2027, and approved the Mt Holland expansion for first output in 2030 [S10–S12].
- **Contrary evidence:** projects have slipped, physical inventories were low, and the CGP3 fire reduced 2026 output. Supply additions are therefore neither assumed to arrive on schedule nor discarded [S3, S17].

### Substitution and recycling

- **Sourced fact:** CATL says Naxtra sodium-ion entered passenger-vehicle production in 2026, storage lines were commissioned, and full-scale production was planned by year-end. China temporarily exempts sodium-ion and solid-state batteries from its new battery consumption tax while taxing lithium-ion batteries at 2% from 2026-09-01 and 4% from 2027-09-01 [S9, S15].
- **Contrary evidence:** the IEA says sodium-ion remains constrained by energy density and an immature hard-carbon supply chain. Current manufacturing capacity is just over 1% of lithium-ion capacity and announced 2030 capacity approximately 7%. It also estimates roughly a 15-year lag before comparable EV/storage battery volumes become recycling feedstock [S6].

### Execution and capital allocation

- **Sourced fact:** Kemerton Trains 1 and 2 are in care and maintenance and Trains 3 and 4 were stopped. Albemarle expects another $70–90 million of Kemerton charges through 2027 [S1, S2, S16]. The CGP3 fire demonstrates site-specific risk, although its restart shows that outages can be repaired [S3, S17].
- **Sourced fact:** Chile’s environmental filing contemplates up to six hybrid-DLE trains, construction beginning in H2 2028 and lasting nine years. Chile’s mining ministry identifies contemplated investment of $3.1 billion [S18–S19]. This prospective project is not a current moat.
- **Sourced fact:** DOE completed a final environmental assessment for Kings Mountain, but that is not a final investment decision or evidence of commercial returns [S20]. Greenbushes and Wodgina brownfields still require partner agreement and FID [S17].
- **Sourced fact:** Ragnar Udd becomes CEO on 2027-02-01 and Kent Masters transitions to Executive Chair [S21]. Succession conditions execution but is not an outcome.

### Contracts, price transmission, and Specialties

- **Sourced fact:** approximately 40% of salt volume—roughly one-third of total Energy Storage volume—was under long-term agreements. Management said the proportion protected by floors and ceilings is declining as China and spodumene become more important [S3, S17].
- **Sourced fact:** Albemarle’s mechanical 2026 sensitivities show total adjusted EBITDA of $0.9–1.0 billion, $2.4–2.6 billion, and $4.2–4.4 billion at observed lithium-price cases around $10, $20, and $30/kg LCE [S3]. These demonstrate economic sensitivity but do not define or weight outcomes.
- **Sourced fact:** Specialties’ 2026 outlook is $1.4–1.6 billion sales and $275–325 million adjusted EBITDA, with expected second-half bromine normalization and Middle East uncertainty [S3]. This cushions each solvent path but does not supersede Energy Storage’s mechanism.

### Solvency

At 2026-06-30 Albemarle reported $1.6 billion cash, a $1.5 billion undrawn revolver, $78 million of other lines, $1.9 billion debt, and 0.5x net debt/adjusted EBITDA. It was covenant-compliant and had no significant long-term maturity before Q4 2028 [S2–S3]. This makes restructuring a low-probability tail, but it must remain separate from operating impairment.

## Owner-cash evidence

Owner cash follows:

`common net income + D&A - capex - working-capital investment - other identified reinvestment`

SBC is already expensed and is not added back. Dollar figures are USD millions. PowerShell’s known-value test `2 + 3 = 5` succeeded; calculations used `[decimal]` arithmetic.

| Period | Revenue | Common net income | D&A | Capex | WC investment | Mechanical owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2021 | 3,327.957 | 123.672 | 254.000 | 953.667 | (111.722) | (464.273) | (13.9507%) |
| 2022 | 7,320.104 | 2,689.816 | 300.841 | 1,261.646 | 1,414.702 | 314.309 | 4.2938% |
| 2023 | 9,617.203 | 1,573.476 | 429.944 | 2,154.542 | 905.982 | (1,057.104) | (10.9918%) |
| 2024 | 5,377.526 | (1,316.096) | 588.638 | 1,680.529 | (852.905) | (1,555.082) | (28.9182%) |
| 2025 | 5,142.733 | (677.378) | 658.678 | 589.801 | (355.085) | (253.416) | (4.9277%) |
| TTM 2026-06-30 | 5,907.904 | 57.427 | 641.799 | 457.956 | (398.722) | 639.992 | 10.8328% |

Annual inputs are sourced from filed financial statements [S1, S5]; owner cash and margins are derived. TTM inputs were rechecked as 2025 + H1 2026 − H1 2025 [S1–S3].

These figures are not normalized. TTM benefits from a $398.722 million working-capital release and unusual items, while consolidated D&A and capex omit Albemarle’s proportionate Windfield reinvestment even though Windfield earnings enter net income.

| ID | Owner-cash economics for Model |
|---|---|
| R1 | **Scarcity Expansion:** P1–P3 margin 8–16%; P4–P8 5–14% while DLE/brownfields consume cash; P9–P10 12–20% only after commissioned assets operate. |
| R2 | **Adaptive Cycle:** normalized through-cycle margin 4–9%, with individual years plausibly from −5% to 14%. Sustaining capex plus proportionate JV reinvestment broadly tracks economic D&A. |
| R3 | **Supply Abundance:** P1–P6 −4% to 3%; P7–P10 1–6% after idling, impairment, and lower maintenance needs. |
| R4 | **Demand Displacement:** P1–P6 −8% to 0%; P7–P10 0–4% from a smaller resource/Specialties portfolio. Closure and rehabilitation cash is deducted. |
| R5 | **Operating Fracture:** −10% to 0% during failure and −3% to 3% at P9–P10 because the partition requires the ALB-specific problem to remain unresolved late in the forecast. |
| R6 | **Financial Restructuring:** negative owner cash before the event. Model should value creditor/common recovery rather than run an operating DCF through default. |

## Probability judgments

- **R1 27%.** Storage/EV deployment, tight inventory, curtailments, and project lead times support it [S3, S6–S8]. Committed competitor capacity and sodium-ion oppose it [S9–S12]. It requires persistent shortage plus successful ALB execution.
- **R2 35%.** Both demand and supply are expanding, while ALB has demonstrated capital discipline and retains resource options [S1–S3, S16]. It applies when no single mechanism controls at least five of P3–P10.
- **R3 20%.** Aggressive entry and specific MinRes, Rio, and SQM additions support it [S1, S10–S12]. Present tightness, project delays, and demand growth are contrary [S3, S6–S8].
- **R4 8%.** CATL commercialization and policy changes support the mechanism [S9, S13–S15]. Low sodium-ion scale, energy-density limitations, lithium demand growth, and the recycling lag keep the probability low [S6].
- **R5 8%.** Kemerton, CGP3, partner dependence, and the long DLE plan demonstrate execution exposure [S1–S3, S16, S18–S19]. The CGP3 restart, Wodgina performance, and liquidity are contrary [S2–S3, S17].
- **R6 2%.** Ten years encompass refinancing and deep-cycle risk, but current liquidity, leverage, covenant compliance, and maturity runway strongly oppose restructuring [S2–S3].

PowerShell check:

`0.27 + 0.35 + 0.20 + 0.08 + 0.08 + 0.02 = 1.0000000000`

## Pairwise overlap test

| Pair | Test result |
|---|---|
| R1/R2 | R1 needs at least five S labels in P3–P10; R2 is the residual when no D/A/S label reaches five. |
| R1/R3 | S and A are mutually exclusive at each date and cannot each occur five times among eight dates. |
| R1/R4 | S and D are mutually exclusive and cannot each occur five times. |
| R1/R5 | A qualifying unresolved ALB-specific fracture is tested first and assigned R5. |
| R1/R6 | Any formal capital event is assigned R6 first. |
| R2/R3 | Five A dates assign R3; otherwise the residual may be R2. |
| R2/R4 | Five D dates assign R4; otherwise the residual may be R2. |
| R2/R5 | Qualifying unresolved ALB-specific fracture is assigned before residual. |
| R2/R6 | A formal capital event is assigned before residual. |
| R3/R4 | D is tested before A; D requires demand-side causation, while A requires growing demand and supply-side causation. |
| R3/R5 | ALB-specific failure takes priority; industry-wide economic curtailment remains A/R3. |
| R3/R6 | If supply abundance leads to a formal capital event, R6 controls. |
| R4/R5 | ALB-specific failure takes priority; industry-wide displacement remains D/R4. |
| R4/R6 | If displacement leads to a formal capital event, R6 controls. |
| R5/R6 | A formal capital event is tested first; R5 expressly requires continued solvency. |

## Evidence register

All sources were retrieved 2026-10-29 at 18:28 CDT.

- **[S1] SEC/Albemarle, 2025 Form 10-K**, [filing](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm), Part I Item 1, “Energy Storage—Competition”; Item 1A, non-lithium technology, development-project and lithium-demand risks; Part II Item 8; “2025 Highlights.”
- **[S2] SEC/Albemarle, Q2 2026 Form 10-Q**, [filing](https://www.sec.gov/Archives/edgar/data/915913/000091591326000102/alb-20260630.htm), Notes 2, 3, 6, 10 and 18; MD&A “Financial Condition and Liquidity,” “Long-Term Debt,” and “Liquidity Outlook.”
- **[S3] SEC/Albemarle, “Albemarle Reports Second Quarter 2026 Results,” Exhibit 99.1**, [release](https://www.sec.gov/Archives/edgar/data/915913/000091591326000101/a2q26earningsreleaseex991.htm), “Energy Storage Results,” “2026 Outlook Considerations,” “Specialties Outlook,” and “Balance Sheet and Liquidity.”
- **[S4] Albemarle, “Albemarle Corporation to Release Third Quarter 2026 Earnings Results on Wednesday, November 4, 2026,”** [announcement](https://investors.albemarle.com/news-and-events/news/news-details/2026/Albemarle-Corporation-to-Release-Third-Quarter-2026-Earnings-Results-on-Wednesday-November-4-2026/default.aspx), lines 32–48.
- **[S5] SEC/Albemarle annual filings:** [2024 10-K](https://www.sec.gov/Archives/edgar/data/915913/000091591325000026/alb-20241231.htm), [2023 10-K](https://www.sec.gov/Archives/edgar/data/915913/000091591324000016/alb-20231231.htm), and [2022 10-K](https://www.sec.gov/Archives/edgar/data/915913/000091591323000039/alb-20221231.htm), Part II Item 8 income and cash-flow statements.
- **[S6] International Energy Agency, “Electric vehicle batteries—Global EV Outlook 2026,”** [report](https://www.iea.org/reports/global-ev-outlook-2026/electric-vehicle-batteries), sections on deployment, emerging chemistry, demand outlook, and recycling.
- **[S7] International Energy Agency, “Battery storage—Global Energy Review 2026,”** [report](https://www.iea.org/reports/global-energy-review-2026/technology-battery-storage), deployment table and accompanying discussion.
- **[S8] International Energy Agency, “Outlook—Global Critical Minerals Outlook 2026,”** [report](https://www.iea.org/reports/global-critical-minerals-outlook-2026/outlook), “Demand outlook.”
- **[S9] CATL**, [sodium-ion passenger vehicle](https://www.catl.com/en/news/6720.html), [sodium-ion BESS](https://www.catl.com/en/news/6861.html), and [Naxtra production timing](https://www.catl.com/en/news/6811.html). Performance statements remain company claims.
- **[S10] Mineral Resources**, [Bald Hill restart](https://www.mineralresources.com.au/news/company-updates/minres-to-restart-bald-hill-lithium-mine/) and [Q4 FY26 activity report](https://www.mineralresources.com.au/news/company-updates/q4-fy26-quarterly-activity-report/), “Lithium—Bald Hill/Wodgina.”
- **[S11] Rio Tinto**, [key project updates](https://www.riotinto.com/en/invest/reports/annual-report/key-project-updates), Rincon, Fénix, Sal de Vida and Nemaska rows; [capacity target](https://www.riotinto.com/en/news/stories/supplying-new-era-of-growth).
- **[S12] SQM**, [Q2 2026 Form 6-K/earnings release](https://ir.sqm.com/static-files/7349167c-4521-408c-9a1b-8a5229486815), p. 2; [Mt Holland FID announcement](https://ir.sqm.com/static-files/dcd749e0-36e5-414f-90ff-01f1a74b1fb2).
- **[S13] Internal Revenue Service, “Working Families Tax Cuts,”** [guidance](https://www.irs.gov/newsroom/working-families-tax-cuts), “Clean vehicle credit expirations.”
- **[S14] European Commission, “Automotive package,”** [policy page](https://transport.ec.europa.eu/transport-themes/action-plan-future-automotive-sector/automotive-package_en), review of CO₂ standards. Proposed measures are not treated as final enacted law.
- **[S15] China Ministry of Finance et al., Announcement No. 20 of 2026**, [official notice](https://szs.mof.gov.cn/zhengcefabu/202607/t20260717_3993743.htm), paragraphs 1–3; State Taxation Administration, [NEV purchase-tax policy](https://www.chinatax.gov.cn/eng/c102962/c102967/c102997/c103002/c5246324/content.html), paragraph I.
- **[S16] Albemarle, “Albemarle Announces Plans to Idle its Kemerton Lithium Hydroxide Processing Plant,”** [announcement](https://investors.albemarle.com/news-and-events/news/news-details/2026/Albemarle-Announces-Plans-to-Idle-its-Kemerton-Lithium-Hydroxide-Processing-Plant/default.aspx).
- **[S17] StockAnalysis, “Albemarle Q2 2026 Earnings Call Transcript,”** [transcript](https://stockanalysis.com/stocks/alb/transcripts/662065-q2-2026/), management discussion lines 125–176 and Q&A lines 180–546. Analyst topics were leads; material facts were checked against primary sources.
- **[S18] Chile Servicio de Evaluación Ambiental, EIA “Proyecto TED,”** [official dossier](https://infofirma.sea.gob.cl/DocumentosSEA/MostrarDocumento?docId=2026%2F03%2F25%2Fa44d-16fa-4d7f-b5b3-a4918094aa24), “Antecedentes Generales,” “Descripción,” and “Objetivo.”
- **[S19] Chile Ministerio de Minería**, [official announcement](https://www.minmineria.gob.cl/?noticia=biministro-daniel-mas-destaca-confianza-de-inversionistas-en-chile-tras-ingreso-a-tramitacion-ambiental-de-proyectos-mineros-por-us-17-320-millones), paragraph identifying contemplated $3.1 billion DLE investment.
- **[S20] Department of Energy, “DOE/EA-2265: Final Environmental Assessment,”** [NEPA record](https://www.energy.gov/nepa/articles/doeea-2265-final-environmental-assessment-march-2026), project description.
- **[S21] Albemarle, “Albemarle Announces CEO Succession Plan,”** [announcement](https://investors.albemarle.com/news-and-events/news/news-details/2026/Albemarle-Announces-CEO-Succession-Plan/default.aspx), lines 32–49.
- **[O1] Outside lead—Mizuho storage thesis**, [syndicated summary](https://ava.fund/news/mizuho-upgrades-albemarle-to-outperform-on-surging-energy-storage-demand-14102026). Rating and target excluded; only the topic was investigated.
- **[O2] Outside lead—UBS oversupply thesis**, [Investing.com summary](https://www.investing.com/news/stock-market-news/ubs-downgrades-albemarle-to-sell-on-prolonged-lithium-glut-price-risk-4132350). Rating, target, forecast, and consensus comparison excluded.
- **[O3] Practitioner/social leads**, [Kemerton and sodium-ion discussion](https://www.reddit.com/r/perth/comments/1r2mhwe/hundreds_of_jobs_to_go_as_albemarle_turns_off/) and [ALB supply-adjustment discussion](https://www.reddit.com/r/stocks/comments/1kqhjqn/would_love_to_hear_opinions_on_alb_albemarle/). These judgments were not used; CATL, IEA, and filings were used instead.

## Partition rule

**Period ends:** P1 2027-10-29; P2 2028-10-29; P3 2029-10-29; P4 2030-10-29; P5 2031-10-29; P6 2032-10-29; P7 2033-10-29; P8 2034-10-29; P9 2035-10-29; P10 2036-10-29.

At each date use the trailing twelve months and only information observable by that date. P1–P2 are transition observations; persistence is measured across P3–P10 so the current inventory/restocking phase cannot decide the ten-year outcome.

Apply these tests at P10 after scanning P1 through P10:

1. **R6 Financial Restructuring.** Assign R6 if Albemarle or the common-equity parent enters bankruptcy or insolvency, misses principal or interest beyond its cure period, completes a creditor-led distressed exchange or restructuring, liquidates, or cancels/materially impairs the common in such a transaction. This controls regardless of operating cause.
2. **R5 Operating Fracture.** If R6 is false, assign R5 when an ALB-specific site, partner, permit/resource-right, or project failure—not industry-wide economic curtailment—causes at least a 25% shortfall in saleable Energy Storage volume or a comparable disclosed unit-cost disadvantage at three or more period ends, and remains present at P9 or P10. Temporary repaired outages fail this test.
3. **Label every period D, A, S, or B:**
   - **D—Demand displacement:** rolling three-year global lithium-demand growth is 5% or less and primary evidence identifies non-lithium substitution, recycling, policy reversal, or EV/storage weakness—not mine additions—as the dominant cause.
   - If D is false, **A—Supply abundance:** rolling three-year lithium demand is above 5%, commissioned operable supply exceeds realized demand by at least 10%, inventories rise, and at least two independent producers disclose price/economics-led curtailment, impairment, or closure.
   - If D and A are false, **S—Scarcity expansion:** operable supply fails to meet realized demand, physical inventory is below one month or comparably described as tight by independent primary evidence, at least two planned projects are delayed or curtailed, and ALB sanctions or ramps a material resource-backed project.
   - Otherwise label **B—Balanced/mixed**.
4. **Persistent industry outcome:** five or more D labels among P3–P10 assign R4; five or more A labels assign R3; five or more S labels assign R1. Two labels cannot each occur five times in eight periods.
5. **R2 Adaptive Cycle residual:** if no prior test assigns the future, assign R2. This includes alternating shortages and surpluses, a 4–4 split, transient macro/policy/cyber/geopolitical shocks, and paths where no mechanism persists for five dates.

Cross-cutting shocks are assigned by realized causal channel: demand destruction or substitution to D/R4; supply removal and project delay to S/R1; excess commissioned capacity to A/R3; ALB-specific damage meeting test 2 to R5; any capital event to R6; transient or mixed effects to R2. Specialties and Middle East effects modify economics but never select an outcome by themselves.

The rule is mutually exclusive and jointly exhaustive: every future either has a capital event, has the qualifying unresolved ALB-specific fracture, produces a five-of-eight D/A/S majority, or falls into R2.

## Outcomes

| ID | Name | Operating path | Probability | Rationale |
|---|---|---|---:|---|
| R1 | Scarcity Expansion | Persistent S labels: EV/storage demand outgrows operable supply; marginal projects slip; ALB uses Atacama, Greenbushes, Wodgina, and Kings Mountain rights for phased growth. Owner-cash margin: 8–16% P1–P3, 5–14% during P4–P8 construction, and 12–20% P9–P10 after commissioning. | 27% | Current deployment and low inventories support it [S3, S6–S8]; announced capacity and sodium-ion oppose it [S9–S12]. |
| R2 | Adaptive Cycle | No mechanism dominates five dates. Supply and demand alternately lead; ALB idles or restarts conversion and sanctions only high-return brownfields. Normalized owner-cash margin 4–9%, with annual −5% to 14% swings. | 35% | Both demand and supply evidence are strong; commodity self-correction and ALB’s capex cuts make this the largest residual [S1–S3, S6–S12, S16]. |
| R3 | Supply Abundance | Persistent A labels: demand grows, but commissioned mine/conversion/recycling capacity exceeds it; broad curtailments and impairments follow. Owner-cash margin −4% to 3% P1–P6, then 1–6%. | 20% | Aggressive entry and identifiable MinRes/Rio/SQM additions support it [S1, S10–S12]; current tightness and project delay oppose it [S3, S6–S8]. |
| R4 | Demand Displacement | Persistent D labels: sodium-ion or another chemistry, recycling, policy reversal, or weak EV/storage deployment—not mine supply—reduces lithium demand. Owner-cash margin −8% to 0% P1–P6, then 0–4%. | 8% | CATL commercialization and policy changes support it [S9, S13–S15]; sodium scale, energy-density limits, and recycling lag keep it low [S6–S8]. |
| R5 | Operating Fracture | ALB-specific resource, permit, JV/partner, operating, or project failure creates persistent relative underperformance while the company remains solvent. Owner-cash margin −10% to 0% during failure and −3% to 3% at P9–P10. | 8% | Kemerton, CGP3, and the long DLE program demonstrate exposure [S1–S3, S16, S18–S19]; restart, Wodgina performance, and liquidity are contrary [S2–S3, S17]. |
| R6 | Financial Restructuring | Formal default, distressed exchange, creditor-led restructuring, bankruptcy, or liquidation. Common value requires recovery analysis rather than an operating DCF. | 2% | A ten-year commodity tail exists, but 0.5x net leverage, $3.2 billion liquidity, compliance, and maturity runway strongly oppose it [S2–S3]. |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Initial Weigh partition | R1 | — → 27% | — → not set in Weigh |
| Initial Weigh partition | R2 | — → 35% | — → not set in Weigh |
| Initial Weigh partition | R3 | — → 20% | — → not set in Weigh |
| Initial Weigh partition | R4 | — → 8% | — → not set in Weigh |
| Initial Weigh partition | R5 | — → 8% | — → not set in Weigh |
| Initial Weigh partition | R6 | — → 2% | — → not set in Weigh |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Stationary-storage demand persists | Mizuho thesis [O1]; Citi and BofA call Q&A [S17] | ALB raised its storage ranges; IEA records 40% storage additions and near-30% EV-battery growth [S3, S6–S7] | **Drives R1; conditions R2/R3/R4.** Supported today, but persistence—not one year—selects the outcome. |
| Prolonged glut / flatter cost curve | UBS thesis [O2] | ALB identifies aggressive entry; MinRes, Rio, and SQM document restarts and capacity [S1, S10–S12] | **Drives R3.** Analyst rating, target, forecast, and consensus comparison were rejected. |
| China/Africa restarts and project timing | Mizuho/RBC call Q&A and news | Bald Hill restart; Rio/SQM schedules; ALB reports tight inventory and slower lepidolite/Africa ramp [S3, S10–S12] | **Conditions R1/R3.** Realized commissioning and curtailment select S or A. |
| Sodium-ion replaces lithium | Practitioner/social discussion [O3], news, management risk factor | CATL commercial launches; China tax preference; IEA’s capacity and energy-density evidence [S6, S9, S15] | **Drives R4.** Retained symmetrically despite current small scale. |
| Recycling caps virgin demand | News and sustainability discussion | IEA estimates a roughly 15-year feedstock lag and end-of-life dominance only from the mid-2030s [S6] | **Conditions R4 late; rejected as an early-cycle driver.** |
| U.S./EU/China policy support | UBS Q&A and news | U.S. credits expired; EU proposed 90% 2035 reduction; China reduced support and temporarily favors sodium [S13–S15] | **Conditions R1/R2/R4.** Assigned by demand effect, not as its own outcome. |
| Spot exposure and contract protection | UBS Q&A; management | 40% of salt volume—about one-third total—on long-term agreements; growing China/spodumene mix reduces protected share [S3, S17] | **Conditions R1–R4 economics.** Rejected as a moat or outcome. |
| DLE economics and approval | BofA/Jefferies Q&A; announcement | Six-train hybrid project, H2 2028 start, nine-year construction, contemplated $3.1 billion [S18–S19] | **Conditions R1/R2; failure can drive R5.** Prospective project is not a current moat. |
| Brownfield growth / cash deployment | BMO/RBC Q&A | CGP3 restarted; other Australian projects lack partner agreement/FID; Kings Mountain has DOE EA but no FID [S17, S20] | **Conditions R1/R2; failure can drive R5.** |
| Government critical-minerals funding | Deutsche Bank Q&A | DOE review and prior awards support process work, but no new material funding agreement appeared in the latest filings [S2, S20] | **Rejected as an independent mechanism.** An issued award would reduce reinvestment inside the applicable outcome. |
| Specialties normalization / Middle East | Morgan Stanley Q&A; management | 2026 guidance and explicit second-half normalization/Middle East uncertainty [S3] | **Conditions every solvent ID.** Cushion, not a lithium outcome. |
| Cost savings and Kemerton closure | Management; news | $100 million YTD run-rate savings, $100–150 million target, $500 million capex guide, and further Kemerton charges [S2–S3, S16] | **Drives R2/R3; failure conditions R5.** Savings are not extrapolated as a moat. |
| Balance sheet and refinancing | BMO Q&A; management | $3.2 billion liquidity, 0.5x net leverage, compliance, and no significant maturity before Q4 2028 [S2–S3] | **Sets R6 at 2%; conditions R1/R2 capital pace.** |
| CEO succession | Management announcement | Udd effective 2027-02-01; Masters becomes Executive Chair [S21] | **Conditions R2/R5.** Leadership change is not itself an outcome. |
| Contracts/backlog added in last twelve months | Procedure-required management topic | Existing 2025 prepayment runs through 2029; no material new backlog or default-placement contract was disclosed [S1–S3] | **Rejected as a new mechanism.** Existing obligations affect cash timing and mix. |
| Pending acquisition / portfolio change | Procedure-required management topic | Ketjen controlling-stake and Eurecat sales completed in H1 2026; no pending material acquisition was disclosed [S2] | **Rejected as a current driver.** A future deal is assigned by its realized operating and capital effect. |