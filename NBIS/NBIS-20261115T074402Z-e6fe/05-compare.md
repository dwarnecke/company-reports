# NBIS — Compare

**Result:** No outside discrepancy warrants changing the refute-stage model, outcomes, probabilities, or values. The strongest accessible consensus dataset puts first-period revenue only **$3.6 million [D]** above O2, but assumes substantially less negative earnings. Its accounting basis is not disclosed, its free-cash-flow estimates remain approximately **$(22) billion** in both 2027 and 2028, and its implied 2027 capex is below current company guidance. Consequently, the earnings difference cannot be adopted as an owner-cash-flow correction.

The outcome table remains O1 **$89.62**, O2–O4 **$0**, and probability-weighted scenario value **$21.51 per share**.

`[S]` denotes a sourced fact, `[D]` a reproduced calculation, and `[J]` a judgment. Sources were retrieved **November 15, 2026, 03:13–03:18 CST**. Monetary amounts are USD millions except per-share figures. Calculations are reproduced in [05-compare-consensus.ps1](<C:/Users/Dylan/projects/company-reports/NBIS/NBIS-20261115T074402Z-e6fe/workings/05-compare-consensus.ps1>).

## Evidence quality and alignment

| Rank | Source | Use and alignment | Limitation |
|---|---|---|---|
| 1 | Nebius SEC filings and shareholder letter | Controls reported figures, share count, debt, guidance, capex, RPO and financing. [Q3 2026 interim statements, F-2–F-3 and Notes 4, 12 and 14](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm); [Q3 shareholder letter, Financial Update and Capital Requirements, pp. 14–17](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm). | Forward guidance remains management evidence rather than an achieved result. |
| 2 | S&P Global Market Intelligence consensus displayed by Simply Wall St | Provides 2026–2028 issuer revenue, “earnings,” CFO and FCF with 17–20 analyst observations; updated November 13. [“Nebius Group Future Growth,” Earnings and Revenue Growth Forecasts and Data Sources](https://simplywall.st/stocks/at/software/vie-nbis/nebius-group-shares/future). | Data are normalized; underlying reports and accounting definitions are inaccessible. “Earnings” cannot be confirmed as model-comparable GAAP net income. |
| 3 | BofA research summarized by trade press | Supplies revenue, capacity, funding and multiple-method disagreements. [Blockspace, “BofA reiterates Buy on Nebius…,” October 29, estimates, Funding, and Risks sections](https://blockspace.media/insight/nebius-buy-rating-310-target/). | The sell-side report itself is inaccessible, and it predates Q3 guidance. |
| 4 | QDD, PerpEquities, DailyIQ and Quotelinks aggregators | Cross-checks estimate dispersion and exposes share-count/accounting-basis problems. [QDD, Estimates and Valuation](https://www.qddresearch.com/int/nbis/); [PerpEquities, Outlook](https://perpequities.com/stocks/nbis-perp/financials); [DailyIQ, Analyst Consensus Estimates](https://dailyiq.me/stock/NBIS); [Quotelinks, EPS and Revenue Estimates](https://www.quotelinks.com/forecast/nbis.html). | Their EPS series conflict materially and often represent adjusted earnings. |
| Coverage gap | Morningstar Q2 note | The search record says Morningstar raised its fair value after Q2 on higher GPU pricing. [Morningstar, “Nebius Earnings: GPU Spot Prices Triple…”](https://www.morningstar.com/stocks/nebius-earnings-gpu-spot-prices-triple-neoclouds-exploit-short-term-scarcity). | The article and valuation method were inaccessible; no discount rate, horizon, cash-flow schedule or share count could be inspected. |

The market quote, price targets, analyst ratings and reverse-DCF reasoning were excluded.

## Consensus rebasing

The S&P dataset reports calendar years. I rebased it as follows:

- Period 1, ending November 15, 2027:

  - Revenue  
    `46/92 × ($3,205.0 FY2026 estimate − $1,962.1 reported 9M) + 319/365 × $12,298.0 FY2027 = $11,369.6 [D]`
  - Net-income proxy  
    `46/92 × ($(45.0) FY2026 earnings estimate − $393.3 reported 9M GAAP NI) + 319/365 × $(932.0) = $(1,033.7) [D]`

- Period 2, ending November 15, 2028:

  - Revenue  
    `46/365 × $12,298.0 + 320/366 × $26,024.0 = $24,303.1 [D]`
  - Net-income proxy  
    `46/365 × $(932.0) + 320/366 × $325.0 = $166.7 [D]`

Reported 9M figures come from Nebius’s [Q3 statement of operations, F-3](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm). EPS is each rebased earnings figure divided by the model’s fixed **326.197152 million** diluted shares.

The outside “earnings” series is treated as a proxy because S&P’s normalization is not disclosed. Other aggregators reinforce that limitation: current 2027 EPS ranges from approximately **$(3.38)** to **$(6.16)**, while QDD labels historical EPS normalized and reports Q3 actual EPS of $0.30 even though filed GAAP diluted EPS was $(0.13). No aggregate EPS series was substituted into the model.

## Principal disagreements

### Revenue

Period-1 S&P revenue is only **0.03% [D]** above O2. Period-2 S&P revenue is **$2,588.1 million, or 11.9% [D]**, above O2.

Primary evidence supports a material revenue ramp but not the outside 2028 amount:

- Management guides to **$12–$13 billion in 2027**, not 2028.
- September RPO was **$38.7 billion**, with 40% expected within the following 24 months, 40% in months 25–48 and the balance later. Timing remains subject to performance constraints. [Q3 interim Note 4, Remaining Performance Obligations, F-20](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm).
- RPO increased only 3% sequentially, from $37.5 billion, while more than $12 billion of new TCV had been signed since the start of Q3. This does not disclose quarterly recognition or active utilization. [Q3 shareholder letter, Financial Update](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm).

The 2028 revenue difference remains unresolved and unapplied.

### Earnings and owner cash

The outside earnings proxy is **$2,305.3 million [D]** above O2 in period 1 and **$9,510.7 million [D]** above O2 in period 2. Almost none of the first difference is scale; both are principally margin/accounting differences.

Management targets Q4 2027 pre-tax breakeven after financing costs and using a five-year compute life. That supports improving quarterly economics but does not establish full-year 2028 net income, capex, interest or owner cash. [Q3 shareholder letter, 2027 Initial Outlook](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm).

The same S&P dataset forecasts:

- 2027 CFO **$11,098**, FCF **$(22,319)** and therefore conventionally implied capex of **$33,417 [D]**; and
- 2028 CFO **$21,711**, FCF **$(21,217)** and implied capex of **$42,928 [D]**.

The 2027 implied capex is below management’s current **$40–$45 billion** guidance, suggesting either a definition difference or incomplete estimate updating. Conventional FCF also omits the policy’s net-borrowing treatment and is not owner cash. The negative outside FCF therefore identifies the same reinvestment burden without supplying a replacement owner-cash bridge.

Even if the two outside earnings gaps were assumed to flow one-for-one into O2 owner cash, with all other model inputs unchanged, O2 would gain **$36.22/share [D] unfloored** but remain deeply negative at approximately **$(195.80)/share** and therefore remain at the **$0 common-equity floor**. This is a diagnostic, not an applied estimate.

### Shares and debt

QDD displays **272 million** shares, but the filing already shows 292.902405 million Class A and B shares outstanding, before 21.065936 million nominal-price prefunded warrants, 5.493478 million RSUs and 6.735333 million options. The model’s **326.197152 million [D]** denominator remains supported. [Q3 interim balance sheet and Note 14, F-2 and F-35–F-37](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm).

Likewise, outside pages showing $10.1 billion or $14.003 billion of debt are respectively Q2-stale or long-term-debt-only figures. September balance-sheet debt is **$14,190.8 million [S]**, comprising $187.5 million current and $14,003.3 million non-current debt.

### Financing

BofA’s pre-Q3 estimate that Nebius might raise $18 billion in 2027 is not a disclosed commitment. Management instead states that prepayments, contract-backed financing and balance-sheet resources should cover 75%–85% of $40–$45 billion of capex, with $17–$20 billion of expected customer prepayments. It expressly retains debt and equity options. [Q3 shareholder letter, Capital Requirements](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm).

The outside estimate confirms financing as a decisive topic but does not establish lender share, financing terms or dilution. Under the accepted policy, owners fund any residual at `r` with constant shares, so the $18 billion estimate alone does not change value.

## Required tables

### Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | **QDD, data aggregator,** displays 272m shares. Primary Q3 evidence supports 292.902405m issued A+B shares, 21.065936m prefunded warrants, 5.493478m RSUs and 6.735333m options, producing 326.197152m under the model’s conservative convention. Retain the filed denominator. | Rejected | **No** | If the incorrect 272m denominator were used: O1 **+$17.85 estimate**; O2–O4 $0 because their floors bind; weighted **+$4.29 estimate**. |
| **C2** | Outside discrepancy | **PerpEquities/QDD, data aggregators,** show $10.1bn or $14.003bn debt. The first is Q2-stale and the second is long-term debt only. September F-2 reports $187.5m current plus $14,003.3m non-current debt. Retain $14,190.8m. | Rejected | **No** | Cannot compute without rebuilding `L`, interest and every debt roll-forward; primary evidence independently rejects the inputs. |
| **C3** | Outside discrepancy | **S&P consensus via Simply Wall St, data aggregator,** produces rebased NI proxies of $(1,033.7)m and $166.7m versus O2’s $(3,339.0)m and $(9,344.0)m. The provider does not disclose treatment of investment revaluations, excess-cash interest, SBC or customer-funding costs; its implied 2027 capex is also below company guidance. Do not replace the owner-cash bridge. | Unresolved | **No** | Two-period NI-only diagnostic: O2 **+$36.22 unfloored estimate**, but reported O2 remains **$0**; weighted reported effect **$0**, unfloored **+$16.66 estimate**. |
| **C4** | Outside discrepancy | **S&P consensus and BofA summarized by trade press** put 2028 revenue above O2. Rebased S&P period-2 revenue is $24,303.1m versus O2’s $21,715m; BofA estimated CY2028 revenue of $27.26bn. Company guidance ends in 2027 and RPO lacks quarterly allocation. | Unresolved | **No** | Not computable: adopting revenue without its active MW, prices, capex, D&A, working capital and financing would not define owner cash. |
| **C5** | Outside discrepancy | **BofA summarized by Blockspace, sell-side via trade press,** estimated an $18bn 2027 raise. Primary evidence establishes a large residual funding need but no $18bn issuance, debt/equity split or terms. | Unresolved | **No** | **$0 under the accepted owner-funding policy**; any different effect requires financing terms and lender share that are absent. |
| **C6** | Outside discrepancy | **BofA summarized by Blockspace** estimated 525 active MW and 675 connected MW exiting Q3. Nebius disclosed that four sites began producing revenue and that active capacity had its largest quarterly increase, but not active or connected MW. O2’s 430 MW is a period-average assumption, not a quarter-end claim. | Unresolved | **No** | Not computable because quarter-end active MW, utilization, acceptance dates and revenue per active MW are undisclosed. |
| **C7** | Outside discrepancy | **BofA’s October 29 estimate, summarized by trade press,** used $35bn of 2027 capex. The later primary Q3 outlook guides to $40–$45bn, and O2 uses $42.5bn. The outside estimate is stale. | Rejected | **No** | Not computable as a standalone change because capex alters D&A, borrowing, interest, working capital and capacity; primary guidance rejects the input. |
| **C8** | Outside discrepancy | Outside Q3 commentary highlighted the approximately $325m asset-light contribution. Primary MD&A calls partnership revenue non-recurring and unpredictable, and management expects asset-light capacity at only small scale in 2027. The model already removed it from recurring run rate and treated recurrence only inside O1. | Rejected as an omitted-model issue | **No** | **$0**; already represented in the model. |

### Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| **2027-11-15** | S&P consensus rebased; “earnings” proxy, basis undisclosed | **11,369.6** | **(1,033.7)** | **(3.17)** |
| **2027-11-15** | Probability-weighted model | **10,450.8** | **(3,428.4)** | **(10.51)** |
| **2027-11-15** | O2 Contracted build, highest probability | **11,366.0** | **(3,339.0)** | **(10.24)** |
| **2028-11-15** | S&P consensus rebased; “earnings” proxy, basis undisclosed | **24,303.1** | **166.7** | **0.51** |
| **2028-11-15** | Probability-weighted model | **20,011.7** | **(8,524.2)** | **(26.13)** |
| **2028-11-15** | O2 Contracted build, highest probability | **21,715.0** | **(9,344.0)** | **(28.65)** |

### Gaps

Gap equals outside consensus minus O2. `B₁` and `B₂` are the uncomputable accounting-basis components.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| **2027-11-15** | **+2,305.3** | **Not computable (`B₁`)**: consensus treatment of investment gains, interest on excess assets, SBC and customer-funding cost is undisclosed | **(1.0)** at O2’s (29.3771)% net margin | **2,306.4 − B₁** |
| **2028-11-15** | **+9,510.7** | **Not computable (`B₂`)** for the same reason | **(1,113.7)** at O2’s (43.0302)% net margin | **10,624.4 − B₂** |

The algebra adds exactly: `gap = basis + scale + margin`.

### Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| 2027 capex and external financing | O1/O2/O3; drives O4 if unavailable | **Already weighed.** Primary guidance is $40–$45bn capex with 75%–85% coverage; BofA’s exact $18bn raise is unsupported. | Financing terms could alter interest and lender share; equity issuance is superseded by the policy’s fixed-share owner-funding convention. |
| 2028 revenue acceleration | O1/O2 versus O3 | **Missing primary guidance.** Outside estimates are $22.9bn–$27.3bn, but company guidance stops at 2027. | Would raise revenue paths only if accompanied by active capacity, pricing, capex and financing evidence. |
| Q4 2027 pre-tax breakeven | O1/O2 | **Already weighed, but central to the outside earnings gap.** Target includes financing costs and five-year depreciation. | Achieving a durable rather than single-quarter breakeven would raise O1/O2 margins; no full-year 2028 bridge is disclosed. |
| RPO conversion and only 3% sequential RPO growth | O2/O3 | **Under-argued outside topic.** Filing gives 40%/40%/20% recognition buckets but not quarterly commissioning. | Persistent weak bookings would shift later paths toward O3; one quarter does not establish that condition. |
| Active versus contracted MW | O1/O2/O3 and O4 | **Missing.** BofA estimates active MW; company does not publish it. | Verified active MW, utilization and acceptance dates would materially refine periods 1–3. |
| Asset-light recurrence | O1 | **Already weighed.** $325m was non-recurring; capacity contribution is expected at small scale in 2027. | Separate recurring revenue and margin disclosure could strengthen O1; current evidence does not. |
| Spot pricing and short-contract scarcity | O1/O2 near term; erosion into O3 | **Already weighed.** Company reports live spot prices, reserve auctions and >$25m weighted ACV/MW. | Sustained prices after industry supply expansion would improve returns; current scarcity is not a structural moat. |
| Lifecycle replacement and financing costs | O2/O3 | **Already weighed.** Five-year compute life, debt and customer-funding costs drive the negative owner-cash paths. | Lower replacement capex or independently verified residual GPU value would raise O2/O3. |
| Strategic equity stakes and non-core businesses | Common to all outcomes | **Under-specified externally.** Analysts mention upside, but ownership percentages and realizable values are not fully disclosed. | A primary-supported fair value above carrying value would increase excess assets equally across outcomes. |

### Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| **BofA: 8× CY2027 EV/sales** | No valid single DCF-convention change. The method replaces owner cash, explicit horizon and terminal economics with a sales multiple. | — | Full report, valuation-date net debt, diluted shares, treatment of converts and a DCF-to-multiple mapping are inaccessible. The price target is excluded from the DCF. |
| **Morningstar Q2 fair value** | None; method and assumptions could not be accessed. | — | Discount rate, explicit horizon, terminal return, moat life, cash-flow definition and share count. |
| **Other aggregator targets** | None. Aggregators provide targets without inspectable valuation schedules. | — | No stated cash-flow method capable of a one-variable bridge. |

### Outcome table after comparison

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | **Platform scale** | **24%** | **$89.62** |
| **O2** | **Contracted build** | **46%** | **$0.00** |
| **O3** | **Capacity trap** | **22%** | **$0.00** |
| **O4** | **Delivery break** | **8%** | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$21.51** |

### Change log

No outside discrepancy was adopted; there are no changes to outcomes, probabilities or values.