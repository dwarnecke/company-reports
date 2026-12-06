# NTLA — Compare

**Conclusion:** the prior **$4.0448** probability-weighted value was overstated. The corrected value is **$3.4402 per share**. Outcome probabilities are unchanged.

Two outside findings require corrections:

1. The broad-HAE outcomes valued **380 treatments annually in perpetuity**, although lonvo-z is a one-time treatment and management explicitly says successful treatment shrinks the eligible pool and that few new patients enter it. Capping the existing U.S. prevalent pool reduces O1 to **$11.9947** and O2 to **$3.1238**.
2. The model’s 18%–22% lonvo-z COGS assumptions conflict with management’s stated expectation of **greater than 95% gross margin** at prices encompassing the modeled $2.0–$2.25 million range. COGS is corrected to a conservative **5% cap**. Because the model forecasts absolute EBIT independently of COGS, this only reallocates expense between COGS and R&D/SG&A and has **no valuation effect**.

All external sources were retrieved November 12, 2026, 19:10–19:24 CST. Calculations are reproduced in [05-compare-consensus.ps1](</C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261113T000652Z-40e9/workings/05-compare-consensus.ps1>) and [05-compare-finite-hae.ps1](</C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261113T000652Z-40e9/workings/05-compare-finite-hae.ps1>).

## Corrections

### Finite HAE demand

The original O1/O2 schedules treat 4,695 patients through period 10, leaving 2,805 of Intellia’s approximately 7,500 currently treated U.S. adults. The original terminal value then perpetuated another 380 treatments annually.

Management had already described the problem directly: the eligible population should shrink if lonvo-z succeeds, the market is a prevalent pool, and “we don’t have a lot of new patients coming in.” The same discussion estimates 20%–25% early adopters but acknowledges the declining out-year opportunity. Source: Intellia management at the March 9 Leerink conference, confirmed as an official company webcast by [Intellia, “Leerink Global Healthcare Conference”](https://ir.intelliatx.com/events/event-details/leerink-global-healthcare-conference), and transcribed in [Investing.com, “Intellia Therapeutics at Leerink Global Healthcare Conference,” manufacturing Q&A and out-year-tail Q&A](https://ng.investing.com/news/transcripts/intellia-therapeutics-at-leerink-global-healthcare-conference-gene-editing-prospects-93CH-2382328). Intellia’s current pool estimate appears in its [November 12 Exhibit 99.1, slide 48](https://www.sec.gov/Archives/edgar/data/1652130/000119312526458422/ntla-ex99_1.htm).

The correction therefore:

- Retains 380 annual treatments for seven additional years and 145 in the eighth year, exhausting the remaining 2,805-person current pool.
- Uses 60 annual patients thereafter. This is a labeled judgment derived from 3,612,012 U.S. births and diagnosed type I/II HAE prevalence of 1.62 per 100,000: \(3,612,012\times1.62/100,000=58.5146\), rounded to 60. This is a steady-state cohort proxy, not a reported incidence figure. Sources: CDC/NCHS, [“Births in the United States, 2025,” key findings and Figure 1](https://www.cdc.gov/nchs/products/databriefs/db571.htm); Zuraw et al., [“Prevalence and Incidence of Hereditary Angioedema,” diagnosed-prevalence results](https://pmc.ncbi.nlm.nih.gov/articles/PMC13585417/).
- Excludes international economics because no international partnership, retained share, price, or launch schedule is contracted.
- Preserves O1’s nex-z terminal component. Its terminal owner cash is allocated between HAE and nex-z/collaboration by terminal revenue share; HAE represents **36.973642%**.

| Result, USDm except per share | O1 | O2 |
|---|---:|---:|
| Original terminal value at period 10 | 2,570.728335 | 841.094310 |
| Corrected terminal value | 2,109.538488 | 415.375165 |
| Original PV of terminal value | 1,036.378500 | 339.083694 |
| Corrected PV of terminal value | 850.451720 | 167.456781 |
| Original per-share value | 13.215032 | 4.250236 |
| Corrected per-share value | **11.994697** | **3.123758** |

The 60-patient judgment is not decisive to the correction: zero sustainable patients produce a weighted value of **$3.3792**, while 100 produce **$3.4809**. The material error was the perpetual 380-patient flow.

### Lonvo-z gross margin

At the official Leerink event, Intellia’s CFO said lonvo-z involved relatively simple chemistry and should produce **greater than 95% gross margin** at prices equal to two to five times the $650,000–$700,000 annual cost of existing therapy. The modeled $2.0–$2.25 million prices lie inside that range. Source: [full conference transcript, manufacturing and margin Q&A](https://ng.investing.com/news/transcripts/intellia-therapeutics-at-leerink-global-healthcare-conference-gene-editing-prospects-93CH-2382328).

Accordingly, HAE COGS is capped at 5%, versus 18% in O1/O2 and 22% in O3. For example:

- O1/O2 period-1 COGS falls from **$20.250 million to $5.625 million**.
- O3 period-1 COGS falls from **$2.200 million to $0.500 million**.

Absolute EBIT was separately specified in the schedules, so residual R&D/SG&A rises by the same amount. Owner cash and value do not change. This exposes a model-presentation weakness: the reported expense categories were not independent drivers of EBIT.

## Outside research and source quality

The evidence was weighted in this order:

1. **Primary evidence:** SEC filings, Intellia presentations and official webcasts, CDC data, and clinical/epidemiological publications.
2. **Sell-side research:** Wolfe and Wedbush, but only third-party summaries were accessible; the full reports and their complete DCF schedules were unavailable.
3. **Independent analyst research:** Morningstar’s public article was accessible, but its current company-specific valuation report and assumptions were gated.
4. **Aggregators:** MarketScreener and QDD provide useful consensus snapshots but do not disclose every estimate’s basis.
5. **Algorithmic/blog research:** Stocklytics and similar sites rank lowest because their standardized inputs can conflict with the filings.

Outside price targets were excluded from the DCF.

### Wolfe Research

A July 16 summary reports Wolfe’s HAE-only DCF value of $4, using approximately a **$2 million net price**, nearly **one-third penetration**, at least **$200 million SG&A**, immaterial 2027 revenue, and $4.5 billion cumulative lonvo-z revenue. [Investing.com, “Intellia stock downgraded by Wolfe Research,” paragraphs 2–5](https://au.investing.com/news/stock-market-news/intellia-stock-downgraded-by-wolfe-research-on-valuation-concerns-93CH-4535860).

The penetration and SG&A assumptions are already embedded mechanically in the model: broad outcomes treat 32% of the pool in their first five periods, and O2 SG&A remains above $200 million. The $2 million price and slower 2027 launch remain unresolved because Intellia has announced neither price nor numerical revenue guidance. Its illustrative launch curve places first revenue in months 3–6 and full network activation around months 9–12. Source: [Intellia November 12 presentation, slide 70](https://ir.intelliatx.com/static-files/9dc3d61f-3772-4cf4-82a4-3bbf9f68c1e7).

### Commercial skepticism

Wedbush’s concern is that breakthrough attacks after an irreversible treatment may limit adoption versus improving chronic therapies. [TipRanks/TheFly, “Intellia Therapeutics price target raised,” paragraphs 24–26](https://www.tipranks.com/news/the-fly/intellia-therapeutics-price-target-raised-to-13-from-12-at-wedbush-thefly-news).

The underlying fact was already weighed: 62% were attack- and therapy-free, not 100%, although mean attacks fell 87%. That risk already conditions O3 and does not justify a second probability reduction. CarelonRx likewise identifies uncertain pricing, durability and demand against established prophylaxis, while suggesting a price of at least $1 million. [CarelonRx, “Drug and Biologic Pipeline,” p. 6, Financial Impact and CarelonRx View](https://www.carelonrx.com/content/dam/digital/carelon/crx-assets/documents/Q1-2026-Drug-biologic-pipeline.pdf).

## Consensus comparison

MarketScreener’s November 10 projected income statement reports 2026–2028 revenue of $43.66 million, $121.7 million and $370.4 million and net losses of $439.9 million, $395.4 million and $251.5 million. [MarketScreener, “Financial Data Forecasts,” projected income statement, 2026–2028 columns](https://www.marketscreener.com/quote/stock/INTELLIA-THERAPEUTICS-INC-27506682/finances/).

QDD’s November 10 snapshot is materially lower on revenue—$46.9 million, $80.0 million and $198 million—and gives normalized EPS of $(3.21), $(2.83) and $(2.29). [QDD Research, “NTLA Stock Report,” Estimates and Valuation table](https://www.qddresearch.com/us/ntla/). Its implied net income below is derived using this run’s 152.357158 million shares, not QDD’s own share convention.

Rebasing formulas are:

- Period 1: \(49/365\times FY2026+316/365\times FY2027\).
- Period 2: \(49/365\times FY2027+317/366\times FY2028\).
- All EPS figures equal rebased net income divided by **152.357158 million** shares.

The main gap analysis uses MarketScreener because it publishes net income directly. Consensus basis cannot be isolated: the model excludes income and fair-value changes on separately valued investments, whereas the latest quarter reported $5.837 million interest income and a $10.386 million investment fair-value loss. MarketScreener does not disclose how analysts treat those items. Source: Intellia [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), statement of operations, p. 4.

## Final tables

### Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | QDD reports $474m “cash and short-term investments” and roughly $400m net cash. The filing reports $156.098m cash, $318.012m current securities and **$140.697m noncurrent securities**, plus $73.731m debt. QDD’s figure is a classification subtotal, not total liquidity. Intellia Q3 2026 10-Q, balance sheet pp. 3–4. | **Rejected** | **No** | Erroneous omission bound: O1/O2/O4 **−$0.9235** each; O3/O5/O6 $0 after floors; weighted **−$0.5541**. |
| **C2** | Outside discrepancy | MarketScreener’s rebased revenue is $111.223m/$337.149m for periods 1/2 versus O2’s $132.500m/$703.500m. QDD’s normalized series is still lower. No primary source supplies treatment counts, price or revenue guidance with which to settle the disagreement. | **Unresolved** | **No** | O1–O3 and weighted effect **not computable** without a sourced launch curve, price and cost response; O4–O6 $0. |
| **C3** | Outside discrepancy | Wolfe’s HAE-only case uses a $2m price, nearly one-third penetration, at least $200m SG&A and immaterial 2027 revenue. Penetration and SG&A are already represented; price and first-year revenue remain unverified. Full report, rate, horizon and terminal assumptions were inaccessible. | **Partly confirmed** | **No** | O1–O3 and weighted effect **not computable** from the published summary; O4–O6 $0. |
| **C4** | Outside discrepancy | The model perpetuated 380 annual HAE treatments although management says successful one-time treatment shrinks the pool and few new patients enter. Cap the remaining 2,805 patients at seven years of 380 plus 145, then use a derived 60-patient sustainable flow. | **Confirmed** | **Yes** | Estimate: O1 **−$1.2203**; O2 **−$1.1265**; O3–O6 $0; weighted **−$0.6045**. Sustainable-flow range of 0–100 patients gives weighted values of $3.3792–$3.4809. |
| **C5** | Outside discrepancy | Management expects greater than 95% lonvo-z gross margin at prices encompassing the modeled range; the schedules used 18%–22% COGS. Correct HAE COGS to a conservative 5% cap. | **Confirmed** | **Yes** | O1–O6 and weighted **$0.0000** because absolute EBIT is unchanged and the reduction is reallocated to residual R&D/SG&A. |
| **C6** | Outside discrepancy | Wedbush highlights breakthrough attacks and irreversibility as commercial limitations. Primary trial evidence confirms that 62%, not all patients, were attack- and therapy-free. This risk was already included in O3 and the 48% combined probability of niche, reset or distress paths. | **Confirmed** | **No** | O1–O6 and weighted **$0.0000**; already incorporated. |
| **C7** | Outside discrepancy | Morningstar publicly reports a $27 fair value and no-moat rating, but its current company-specific forecast, rate, horizon, probabilities and terminal assumptions were inaccessible. [Morningstar, “Best Biotech Stocks,” Intellia section](https://www.morningstar.com/stocks/best-biotech-stocks-buy). | **Unresolved** | **No** | O1–O6 and weighted effect **not computable**; methodological coverage gap. |
| **C8** | Outside discrepancy | Stocklytics reports a $16.69 hybrid value using a 10-year DCF, 12% discount rate, 3% terminal growth and an earnings multiple. Its positive $0.14 starting FCF/share and $1.10 next-year EPS conflict with NTLA’s filings and negative consensus. [Stocklytics, “NTLA Fair Value & DCF,” Worked Example](https://stocklytics.com/stocks/ntla/fair-value). | **Rejected** | **No** | Rate-only diagnostic: O1 **−$3.2788**, O2 **−$0.8076**, O4 **−$0.5211**, other outcomes $0; weighted **−$0.9559** to $2.4843. This is not applied. |

### Consensus

USD millions except EPS; every amount is derived after calendar rebasing.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| **1 — 2027-11-12** | MarketScreener consensus | 111.223397 | (401.373973) | (2.634428) |
| **1 — 2027-11-12** | QDD normalized consensus | 75.556438 | (438.943059), implied | (2.881014) |
| **1 — 2027-11-12** | Probability-weighted model | 80.200000 | (439.184000) | (2.882595) |
| **1 — 2027-11-12** | O2, highest probability | 132.500000 | (468.184000) | (3.072937) |
| **2 — 2028-11-12** | MarketScreener consensus | 337.148737 | (270.910331) | (1.778127) |
| **2 — 2028-11-12** | QDD normalized consensus | 182.231529 | (360.070716), implied | (2.363333) |
| **2 — 2028-11-12** | Probability-weighted model | 388.580000 | (266.966120) | (1.752239) |
| **2 — 2028-11-12** | O2, highest probability | 703.500000 | (259.375000) | (1.702414) |

### Gaps

Gap equals MarketScreener consensus net income minus O2 net income. Basis is not separately computable; zero is used in the arithmetic and any basis difference remains in the residual. Scale equals the revenue difference multiplied by O2’s net margin.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| **1 — 2027-11-12** | **+66.810027** | N/C; $0 used | +75.180113 | −8.370086, including unseparated basis |
| **2 — 2028-11-12** | **−11.535331** | N/C; $0 used | +135.070872 | −146.606203, including unseparated basis |

### Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| March 10, 2027 PDUFA and no planned advisory committee | O1/O2 versus O3/O5 | Already weighed; Intellia Exhibit 99.1, slide 7 | No additional probability change without an FDA decision |
| Launch access and first revenue timing | O1–O3 | Already weighed, but outside consensus and Wolfe are materially slower; company timeline remains illustrative | A slower launch reduces periods 1–2 cash and O1/O2 values; amount not computable |
| Lonvo-z price and payer access | O1–O3 | Missing: no published price, binding coverage or outcomes contract | A $2m price would lower broad-outcome revenue; value effect cannot be isolated from margin and uptake |
| Gross margin above 95% | O1–O3 | Previously missed; management statement now applied as C5 | Expense presentation corrected; no value effect under fixed EBIT |
| Breakthrough attacks and treatment irreversibility | O3 | Evidence already weighed; Wedbush framing makes the commercial mechanism explicit | Already conditions O3; no double-counted probability change |
| Finite prevalent pool | O1/O2 | Previously under-argued; management expressly confirms depletion | Applied as C4 |
| International partnership or distribution | O1/O2 | **Missing:** management reported active interest but no signed agreement or retained economics | Could support a larger terminal flow; excluded until contracted |
| Competing oral and long-interval prophylaxis | O3 | Already weighed | Slower conversion or lower price, already inside O3 |
| Nex-z liver risk and genotype/monitoring strategy | O1/O4 versus O2/O3/O5 | Already weighed | Phase 3 and regulatory evidence remains outcome-resolving |
| Additional financing | O3–O6 | Already weighed; loan tranches remain lonvo-linked | Policy owner-funding convention unchanged |

### Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Wolfe HAE-only DCF, reported $4 | Starting from corrected $3.4402 weighted model | N/C | Wolfe’s discount rate, horizon, terminal return, share count and launch schedule are undisclosed |
| Wolfe 2× EV/peak-sales value, reported $6 | Replace owner cash DCF with peak-sales multiple | N/C | Not an owner-cash method; peak year, net debt and share basis undisclosed |
| Morningstar fair value, reported $27 | Company-specific DCF conventions | N/C | Current analyst report and assumptions inaccessible |
| Stocklytics hybrid, reported $16.69 | Discount rate only: 9.51% → 12.00% | **−$0.9559**, corrected weighted value **$2.4843** | Diagnostic only |
| Stocklytics hybrid | Explicit horizon: 10 years → 10 years | **$0.0000** | Same explicit horizon |
| Stocklytics hybrid | Terminal growth → 3% | N/C | No terminal reinvestment or return-on-capital assumption; changing growth alone would violate the model policy |
| Stocklytics hybrid | Earnings-multiple half of method | N/C | Positive EPS input conflicts with filings and both consensus series |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | Dual franchise | **20%** | **$11.9947** |
| **O2** | HAE franchise | **32%** | **$3.1238** |
| **O3** | HAE niche | **20%** | **$0.0000** |
| **O4** | ATTR rescue | **8%** | **$0.5211** |
| **O5** | Funded reset | **14%** | **$0.0000** |
| **O6** | Distressed exit | **6%** | **$0.0000** |
|  | **Probability-weighted value** | **100%** | **$3.4402** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| **C4** | O1 | 20% → 20% | $13.2150 → **$11.9947** |
| **C4** | O2 | 32% → 32% | $4.2502 → **$3.1238** |
| **C4** | Weighted | — | $4.0448 → **$3.4402** |
| **C5** | O1 | 20% → 20% | $11.9947 → $11.9947 |
| **C5** | O2 | 32% → 32% | $3.1238 → $3.1238 |
| **C5** | O3 | 20% → 20% | $0.0000 → $0.0000 |
| **C5** | Weighted | — | $3.4402 → $3.4402 |