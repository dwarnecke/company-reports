# Alibaba Group Holding Limited — Weigh stage

## Decision

As of November 9, 2026, Alibaba’s future is best partitioned into five causal outcomes:

- **O1 AI Flywheel — 20%**
- **O2 Cloud Utility — 37%**
- **O3 Commerce Retrenchment — 24%**
- **O4 Capital Spiral — 17%**
- **O5 Claim Failure — 2%**

The principal uncertainty is not whether Alibaba can sell more AI compute—the June evidence supports that—but whether its infrastructure, proprietary chips, models, applications and commerce data become a self-funding system. The most likely path is narrower: cloud becomes a profitable utility while application-layer monetization remains insufficient to create a group-wide flywheel.

The probabilities are unconditional subjective judgments based on primary evidence. They total exactly **1.000000000000**. No market quote, reverse DCF, analyst estimate, rating, price target or desired valuation entered the choice.

## Identity, date and evidence cutoff

- **Valuation date:** November 9, 2026, obtained with PowerShell `Get-Date`.
- **Security:** Alibaba Group Holding Limited American depositary shares, ticker **BABA**, listed on the NYSE; each ADS represents eight ordinary shares. This stage concerns the economic claim represented by the ADS. Source: Alibaba, [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), cover page and “Definitions.”
- **Latest available operating results:** quarter ended June 30, 2026. Alibaba had scheduled September-quarter results for November 19, 2026, after the valuation date, so those results were unavailable and are not inferred. Source: Alibaba, [Investor Relations—Events](https://www.alibabagroup.com/en-US/ir-events), “Upcoming Events,” lines describing the November 19 release.
- Unless stated otherwise, linked sources were retrieved November 9, 2026 at approximately 16:08 CST.

## Starting economics

All amounts below are RMB millions. “Sourced fact” means transcribed from a filing; “derived” means reproduced from those inputs.

| Owner-cash input | FY ended Mar. 31, 2026 | Jun. 2026 YTD | Jun. 2025 YTD | TTM |
|---|---:|---:|---:|---:|
| Revenue — sourced fact | 1,023,670 | 268,953 | 247,652 | **1,044,971 derived** |
| Net income attributable to ordinary shareholders — sourced fact | 105,904 | 10,537 | 43,116 | **73,325 derived** |
| D&A-like amount — derived from depreciation, impairment, land-use lease cost and intangible/copyright amortization | 47,118 | 12,479 | 7,698 | **51,899** |
| Capital expenditure — sourced fact | 126,063 | 67,678 | 38,676 | **155,065 derived** |
| Operating working-capital investment — derived balance-sheet proxy | 14,272 | (8,734) | (10,237) | **15,775** |
| Other separately identified reinvestment | — | — | — | **0 identified; limitation** |
| Net borrowing — derived debt issuance less repayment | 39,032 | 11,005 | 3,287 | **46,750** |

Sources: Alibaba, [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), consolidated financial statements, cash-flow statement and relevant debt notes; Alibaba, [“Alibaba Group Announces June Quarter 2026 Results,” Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm), “June Quarter Summary Financial Results,” balance sheets and cash-flow sections.

The policy bridge is:

\[
73{,}325 + 51{,}899 - 155{,}065 - 15{,}775 + 46{,}750
= \mathbf{1{,}134}
\]

Therefore:

- **TTM owner cash after net borrowing:** RMB1,134 million, or **0.1085% of revenue** — derived.
- **TTM owner cash before net borrowing:** RMB(45,616) million, or **(4.3653)% of revenue** — derived.
- **TTM capex/revenue:** **14.8392%** — derived.

This is a raw, unnormalized starting point. TTM common income contains approximately RMB66,652 million of investment, disposal and revaluation gains, while the company’s non-GAAP reconciliations identify approximately RMB25,935 million of impairment and other excluded items. These amounts are flags for later normalization, not automatic add-backs. Tax effects and overlaps remain to be resolved in the model stage.

Historical crude pre-borrowing owner-cash margins, calculated consistently from common income plus D&A-like expense less capex, working-capital investment and identified other reinvestment, were:

| Fiscal year | Pre-borrow owner cash | Margin |
|---|---:|---:|
| 2022 | 20,337 | 2.38% |
| 2023 | 98,599 | 11.35% |
| 2024 | 78,409 | 8.33% |
| 2025 | 61,969 | 6.22% |
| 2026 | 4,412 | 0.43% |
| TTM June 2026 | (45,616) | (4.37)% |

FY2022 includes RMB18,228 million of separately identified regulatory reinvestment/fine expense. The series is deliberately crude because the model stage must normalize gains and impairments period by period.

The calculations, probability check and period-end dates reproduce in [02-weigh-probabilities.ps1](C:/Users/Dylan/projects/company-reports/BABA/BABA-20261109T213920Z-0974/workings/02-weigh-probabilities.ps1).

## What the latest filing changed

### Cloud demand is real; group cash conversion is not yet established

June-quarter AI Cloud and Compute Services generated RMB48,437 million of revenue and RMB5,628 million of adjusted EBITA, a derived **11.62% margin**. Revenue and external revenue grew 45%, AI-related product revenue was RMB12,376 million and the segment’s adjusted EBITA rose 133%. These are sourced facts. [Alibaba June-quarter release](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm), “AI Cloud and Compute Services” and segment tables, pp. 3 and 8.

The contrary evidence is at least as material:

- AI Labs and Applications had only RMB3,338 million of revenue but an adjusted EBITA loss of RMB13,861 million, principally from AI investment and Qwen inference costs. [June-quarter release](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm), “AI Labs and Applications,” pp. 7–9.
- Quarterly capex was RMB67,678 million, up 75%, while company-defined free cash flow was a RMB44,670 million outflow. [June-quarter release](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm), “Capital Expenditures” and “Net cash provided by operating activities and free cash flow,” pp. 4 and 14.
- The 20-F itself warns that large AI investments may not generate returns and depend on the availability and price of equipment, chips and infrastructure. [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), Item 3.D, “Risks Related to Our Business and Industry—investments in innovations and new technologies.”

Management said it had spent RMB190 billion—50% of the announced RMB380 billion three-year program—through June. It claimed that current AI infrastructure can repay capex in roughly three years and potentially 2–2.5 years through a higher model-service mix, proprietary chips, partner-built data centers and customer prepayments. These are **management claims**, not reproduced investment-cohort returns. Source: Alibaba’s official [June 2026 webcast/transcript listing](https://www.alibabagroup.com/en-US/ir-financial-reports-quarterly-results); transcript reproduction, [August 20 Q&A, speakers #7–#8](https://earningscalls.dev/transcripts/alibaba-group-holding-limited_baba_earnings_call_transcript_2026-08-20).

### The full application flywheel remains prospective

Positive evidence includes:

- AI-related products were 35% of cloud external revenue in June, according to management, and model/application ARR exceeded RMB16 billion by August.
- Qwen’s commerce integration reportedly supplied 250 million users with an initial AI shopping experience.
- Zhenwu chips were used by more than 650 external customers.
- The V900 is scheduled for commercial release in the first quarter of 2027.
- Alibaba targets over 20 GW of global data-center capacity by 2032.

Sources: [June-quarter release](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm), pp. 3–4; Alibaba, [“2026 Apsara Conference: Full-Stack AI Roadmap”](https://home.alibabagroup.com/en-US/document-2041268239081668608), “Qwen 4,” “New silicon from T-Head” and introductory capacity target.

The central contrary evidence is that Alibaba disclosed no stand-alone profit, customer retention, cohort return or owner-cash conversion for the model/application products. Management also acknowledged that where value ultimately accrues is uncertain and expressed only a near-term view that chips and infrastructure capture most value. [August 20 call Q&A, JPMorgan question and management response, speakers #20–#21](https://earningscalls.dev/transcripts/alibaba-group-holding-limited_baba_earnings_call_transcript_2026-08-20).

Consequently, model quality, an open-source ecosystem and a large user count remain product merit, market opportunity or results—not additional moats. O1 requires observable application profits and self-funding, not just usage.

### Commerce is profitable but faces weak demand and costly adjacency expansion

June Alibaba E-commerce adjusted EBITA was RMB39,749 million on RMB205,862 million of segment revenue, a derived 19.31% margin. China customer-management revenue declined 7% as reported and grew only 1% excluding contra-revenue effects; Alibaba attributed the slowdown to weaker transaction activity. Quick-commerce unit economics improved sequentially, but the company disclosed neither its loss nor a path-level return on capital. [June-quarter release](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm), “Alibaba E-commerce Group,” pp. 2 and 7.

Management expects quick commerce to reach overall profitability in fiscal 2029 and non-food transaction volume to exceed food within the next fiscal year. These are forward statements, not current economics. [August 20 call Q&A, HSBC question and management response, speakers #10–#12](https://earningscalls.dev/transcripts/alibaba-group-holding-limited_baba_earnings_call_transcript_2026-08-20).

Demand is not providing a strong tailwind: January–September 2026 Chinese retail sales increased 1.1%, online goods sales 3.8%, and online goods-and-services sales 4.4%. Source: National Bureau of Statistics of China, [“Total Retail Sales of Consumer Goods from January to September 2026”](https://www.stats.gov.cn/english/PressRelease/202610/t20261020_1965662.html), opening paragraph and September table.

Competitive intensity remains live rather than hypothetical. JD reported continued narrowing of its food-delivery loss while JD Retail earned a 4.6% operating margin. [JD.com, “Second Quarter and Interim 2026 Results”](https://www.sec.gov/Archives/edgar/data/1549802/000119312526347753/d143720dex991.htm), “Highlights” and CEO/CFO comments, pp. 1–2.

### Regulation can improve industry discipline or limit Alibaba’s expansion tool

On June 17, SAMR proposed rules prohibiting long-term or large subsidies that exclude competition, forced merchant participation and below-cost sales. This could reduce irrational competition—a favorable O2/O3 condition—or prevent Alibaba from buying share rapidly, an O1/O4 constraint. It is not a stand-alone outcome. Source: State Administration for Market Regulation, [“Public Consultation on Ten Rules Regulating Food-Delivery Platform Subsidies”](https://www.samr.gov.cn/zt/ndzt/2025n/zhzznjsjzwhgpjzsczx/zjbs/art/2026/art_5a4d1c0322b14c25a15399a0b2fe3c8f.html), paragraphs 5–10.

SAMR also reported combined RMB3.597 billion penalties across seven platforms—including Ele.me, Taobao and Tmall—for vendor-verification failures. Alibaba’s individual share was not disclosed and therefore cannot be used as a company amount. [SAMR-hosted China Daily release, “Seven food platforms penalized 3.6b yuan”](https://english.samr.gov.cn/News/PressReleases/art/2026/art_7efce00b5ec646fdacb1485416642299.html).

### Funding is ample today, but the August placement makes capital dependence observable

Alibaba completed a placement of 710 million new ordinary shares for HK$80 billion and directed approximately 60% of net proceeds to global compute infrastructure and 40% to hyperscale AI data centers and Agentic Cloud upgrades. Source: Alibaba, [“Completion of HK$80 Billion Placing,” SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1577552/000119312526365894/baba-ex99_1.htm), paragraphs 1–2.

The placement equaled approximately **3.57% of post-placement issued shares**, derived from 710 million divided by 19.902 billion ordinary shares. The identities and investment horizons of buyers were not disclosed; claims that sovereign or “long-only” investors validated the strategy were therefore rejected.

At June 30:

- Debt carrying amount was RMB266,530 million — sourced fact.
- Unrestricted cash and treasury investments were RMB474,505 million — sourced fact.
- After adding estimated RMB69,223 million of placement proceeds and subtracting the post-quarter dividend and Alibaba’s DOJ payment, pro-forma liquid assets were approximately RMB524,561 million — derived.
- After a judgmental RMB150 billion minimum operating balance, estimated excess liquidity was RMB374,561 million — derived judgment.

This balance-sheet cushion lowers near-term default risk, but does not make the investment economic. O4 is a dilution and reinvestment failure mechanism, not necessarily immediate insolvency.

Alibaba has demonstrated an ability to reverse capital allocation: it sold Sun Art and Intime, recording disposal losses of RMB13,123 million and RMB8,515 million, respectively. This supports a genuine retrenchment alternative. [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), Note 4(c)–(d), “Disposal of Sun Art” and “Disposal of Intime.”

### Domestic semiconductor progress reduces but does not remove supply risk

Alibaba says V900 will enter commercial production in early 2027 and existing Zhenwu products serve more than 650 customers. These are issued products and installed use, but performance and cost comparisons remain company claims. [Apsara Conference announcement](https://home.alibabagroup.com/en-US/document-2041268239081668608), “New silicon from T-Head.”

U.S. rules still make advanced imported chips conditional rather than freely available: BIS said H200, MI325X and similar chips would be reviewed case by case, subject to security, screening and testing conditions. Source: U.S. Department of Commerce, Bureau of Industry and Security, [“Department of Commerce Revises License Review Policy for Semiconductors Exported to China”](https://media.bis.gov/sites/default/files/documents/DoC%20Revises%20License%20Review%20Policy%20for%20Semiconductors%20Exports.pdf), p. 1.

Rivals can obtain substantial support and infrastructure:

- Tencent disclosed RMB5 billion of adjusted cloud operating profit in 2025, plans to expand GPU capacity during 2026 and reported over 40% international cloud growth in 1Q26. [Tencent corporate overview presentation](https://static.www.tencent.com/uploads/2026/06/17/8bc964b385a06fabaecb8b6ce0bffff4.pdf), p. 12.
- Huawei launched agentic infrastructure, model training/inference and enterprise-agent products with more than 20 model partners. [Huawei, “Huawei Cloud Announces Agentic AI Products”](https://www.huawei.com/en/news/2026/6/inspire-agenticera-agenticinfra), “Agentic Infra” and “AI Model Partner Program.”

Alibaba therefore has no established exclusive resource in general AI infrastructure. The relevant research-stage moat is the combination of installed cloud workloads, switching costs and commerce-derived data, not access to chips or capital by itself.

### Legal and holder-claim risks are real but currently bounded

Two material compliance matters are already reflected in the starting economics:

- Alibaba agreed to pay a US$125 million criminal penalty and forfeit US$200 million concerning illegal-product transactions on Alibaba.com and AliExpress. It admitted approximately 80,000 unlawful sales with over US$200 million of GMV. [U.S. Department of Justice, “Alibaba Group and AUS Merchant Services Agree to Pay $600 Million…”](https://www.justice.gov/opa/pr/alibaba-group-and-aus-merchant-services-agree-pay-600-million-resolve-allegations-they), paragraphs 64–77.
- The European Commission fined AliExpress €550 million for Digital Services Act violations and required corrective action. [European Commission, “Commission fines AliExpress €550 million”](https://digital-strategy.ec.europa.eu/en/news/commission-fines-aliexpress-eu550-million-breaching-digital-services-act), paragraphs 3–12.

Alibaba was designated a Chinese military company in February 2026. On October 26, the Northern District of California preliminarily enjoined the shared-lobbyist restriction, but the order did not eliminate the designation itself. [Alibaba Group Holding Limited v. U.S. Department of Defense, Order Granting Preliminary Injunction](https://law.justia.com/cases/federal/district-courts/california/candce/5:2026cv06227/472746/51/), pp. 1–4 and order conclusion.

The VIE structure also remains contractual rather than direct ownership. Contrary evidence materially lowers the immediate claim-failure probability: Alibaba states that subsidiaries—not VIEs—directly hold the significant majority of assets, operations, revenue, profit and operating cash flow. [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), Item 3, condensed consolidating information, pp. 5–6, and Item 3.D corporate-structure risks.

## Moats that may support the paths

The outcome economics rest only on the research-stage moats:

| Moat | Use in outcomes | Erosion test |
|---|---|---|
| Marketplace network effects | Supports commerce retention and possible AI-commerce distribution in O1–O3 | Merchant/user multi-homing, subsidy-driven switching, rival traffic acquisition or regulation |
| Proprietary transaction and behavioral data | Supports recommendation, advertising and commerce-agent economics in O1–O3 | Data restrictions, inability to convert data into better paid products, rival data accumulation |
| Cloud switching costs | Supports O1 and O2 cloud retention and margin | Open/multi-cloud standards, workload portability, Huawei/Tencent imitation, price competition |
| Preferential Alipay commercial agreement | Supports commerce transaction economics in O1–O3 | Agreement change, regulation or service displacement; initial 50-year term automatically renews |

The Alipay agreement provides preferential terms, has an initial 50-year term and automatically renews for further 50-year periods, although annual fee rates can change. [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), Item 7.B, “Alipay Commercial Agreement.”

The 20 GW target, Qwen model quality, open-source downloads, market growth, management ambition, current cloud share and financial liquidity are not treated as moats.

## Candidate investigation and disposition

| Candidate | Disposition | Reason |
|---|---|---|
| Full-stack AI and commerce reinforce each other | Retained as **O1 AI Flywheel** | Distinct mechanism supported by cloud growth, installed chips, data and distribution, but requires application profitability and self-funding not yet demonstrated |
| Cloud prospers without application-layer dominance | Retained as **O2 Cloud Utility** | Distinct mechanism: switching costs and compute demand support profitable infrastructure while model/application value remains contested |
| Management abandons or sharply scales back expansion | Retained as **O3 Commerce Retrenchment** | Alibaba has demonstrated disposal and portfolio-pruning capacity; lower capex can restore commerce cash even with lower revenue growth |
| Expansion continues despite poor cash returns | Retained as **O4 Capital Spiral** | Distinct mechanism of persistent reinvestment, dilution, debt and asset sales rather than merely lower growth |
| ADS economic claim becomes inaccessible | Retained separately as **O5 Claim Failure** | VIE, sanctions, blocking regulation, default or restructuring affects the security claim rather than only operating margins |
| International commerce breakout | Folded into O1, O2 or O3 | It can change commerce growth and mix but current evidence does not make it independently decisive for group capital structure |
| General recession, cyber event, tariffs or chip restrictions | Conditions within outcomes | Their classification depends on whether they are absorbed, force retreat, cause financing dependence or impair the holder’s claim |
| Food-delivery regulation | Condition within O2–O4 | It can rationalize competition or impede share acquisition; it does not define a complete future |
| Ant revaluation or IPO | Rejected as an operating outcome | Ant is a separately valued equity-method asset; using it as an Alibaba operating outcome would mix asset valuation with owner cash |
| Sovereign investors “validating” the placement | Rejected | Buyer identity and holding horizon were not disclosed |
| Customer and sports partnerships | Rejected as separate outcomes | They demonstrate distribution or adoption but disclose no material contract economics or backlog |
| Banma or other subsidiary listings | Rejected as separate outcomes | No evidence that the contemplated transaction is large enough to define Alibaba’s group path |

## Economic sizing principles

“Owner-cash margin” below always means:

\[
\frac{\text{normalized common NI + D\&A – capex – WC investment – other reinvestment + net borrowing}}{\text{revenue}}
\]

SBC is already an expense in common net income and is not added back. “Pre-borrow margin” excludes net borrowing and is shown where financing could obscure operating economics.

The ranges are judgments for later DCF construction, not forecasts or fair values:

- O1’s later margins require the cloud switching-cost and commerce-data moats to produce application revenue, utilization and lower unit cost.
- O2’s margins rely on cloud switching costs and stable commerce economics, without assuming an application moat.
- O3’s margins rely principally on existing commerce network, data and Alipay economics, coupled with reduced reinvestment.
- O4 assumes moat erosion and continuing capex; revenue growth alone does not cure negative owner cash.
- O5 is based on cash distributable to the ADS claim, not the operating company’s reported margin.

## Probability judgments

### O1 AI Flywheel — 20%

Supporting evidence is the 45% cloud growth, improving cloud adjusted-EBITA margin, AI-related product mix, more than 650 Zhenwu customers and direct commerce distribution. Alibaba has also organized cloud, chips, model labs and applications into separately observable segments.

Contrary evidence is stronger than a 20%-plus certainty would allow: TTM pre-borrow owner cash is negative; AI Labs and Applications lost more than four times its quarterly revenue on adjusted EBITA; customer-level returns and retention are undisclosed; and management itself acknowledges uncertainty over where value accrues.

Conditional branches inside the 20% require proprietary chips to lower cost, applications to become independently profitable, commerce data to improve monetization and the group to self-fund while continuing material investment.

### O2 Cloud Utility — 37%

This is the modal outcome because infrastructure demand and cloud switching costs are already observable, while the more ambitious flywheel is not required. Cloud can earn a reasonable return even if Qwen applications do not dominate and open-source models shift value toward compute and orchestration.

Contrary evidence includes Tencent and Huawei competition, export controls, the possibility of commoditized compute and the risk that supply expansion destroys current scarcity pricing. The outcome also requires core commerce to remain economically stable.

### O3 Commerce Retrenchment — 24%

Alibaba has sold Sun Art, Intime and other assets and has previously reduced low-margin cloud work, showing that retreat is institutionally possible. The current cash outflow, subsidy regulation and weak consumption increase the incentive to lower capex and emphasize commerce cash generation.

The primary contrary evidence is management’s explicit commitment to aggressive AI investment, its 20 GW target, the RMB190 billion already spent and the August equity placement dedicated to infrastructure. O3 therefore requires an observable capital-allocation reversal, not merely slower AI growth.

### O4 Capital Spiral — 17%

The mechanism is supported by the negative TTM pre-borrow owner cash, 14.84% capex/revenue, the August equity issuance, the 20 GW plan, weak consumer demand and capable cloud and commerce rivals. It can occur even while reported revenue grows.

Contrary evidence is Alibaba’s large liquidity cushion, positive cloud adjusted EBITA, improving quick-commerce unit economics and ability to dispose of assets. For that reason, the probability is below O2 and O3 and does not presume insolvency.

### O5 Claim Failure — 2%

This encompasses default, restructuring, liquidation, sanctions or a VIE/control/remittance failure that blocks the ADS from material business economics. The CMC designation and contractual VIE structure establish a non-zero mechanism.

The probability is limited by substantial liquidity, the absence of current payment default, the preliminary injunction, and the filing evidence that subsidiaries directly capture the significant majority of revenue, assets, profit and operating cash.

## Limitations and unresolved evidence

- The September quarter was not available at the valuation date. It will be the first test of whether the June capex spike, cloud acceleration and application losses persisted.
- Alibaba’s new segment structure has only one reported comparative quarter. It does not yet establish cycle-level margins.
- Management’s AI-capex payback claim is not supported by disclosed asset cohorts, utilization, depreciation, customer prepayments or maintenance capex.
- Quick-commerce revenue is disclosed, but its loss, acquisition cost, repeat rate and return on front-warehouse capital are not.
- The 20 GW target discloses neither required capital nor ownership, partner-financing, utilization or electricity economics.
- The official IR page lists the June webcast and transcript. The accessible transcript reproduction contains transcription errors—for example, confusing adjusted EBITA with EBITDA—so quantitative statements were cross-checked against the SEC-filed release. Unverified transcript wording is treated only as a management claim.
- Partner and customer announcements establish adoption, not contract value, duration, renewal rate or owner-cash return.
- Regulatory and claim-failure thresholds below are classification judgments, not legal predictions.

# Partition rule

## Measurement periods

The periods are consecutive twelve-month periods from the valuation date, not fiscal years:

| Period | End date |
|---|---|
| P1 | 2027-11-09 |
| P2 | 2028-11-09 |
| P3 | 2029-11-09 |
| P4 | 2030-11-09 |
| P5 | 2031-11-09 |
| P6 | 2032-11-09 |
| P7 | 2033-11-09 |
| P8 | 2034-11-09 |
| P9 | 2035-11-09 |
| P10 | 2036-11-09 |

At every period end, use the trailing twelve months to record:

1. policy and pre-borrow owner cash;
2. consolidated and segment revenue and adjusted EBITA;
3. capex/revenue and disclosed AI-capacity utilization;
4. AI model/application revenue and profit;
5. quick-commerce profit or loss;
6. new equity, debt, asset sales and change in excess liquidity;
7. any default, restructuring, sanction, VIE, remittance or control event.

P3 is an intermediate test of management’s fiscal-2029 quick-commerce target and claimed roughly three-year AI-capex payback. P6 tests the 2032 capacity target and financing path. Neither date alone overrides the final priority order below.

## Assignment order

Apply these tests in order. Once a future satisfies a test, stop; it cannot enter another outcome.

1. **O5 Claim Failure first, tested continuously and at each P1–P10 end.** Assign O5 if any of the following occurs:

   - bankruptcy, liquidation, restructuring or an uncured material payment default lasting more than 90 days;
   - a binding court, regulatory or governmental action prevents the ADS issuer from controlling, receiving cash from or retaining its economic claim on businesses representing at least 20% of consolidated revenue or assets for at least twelve months; or
   - blocking sanctions, mandatory disposal, delisting without an economically equivalent claim, or a VIE failure makes a material part of the business inaccessible to BABA holders.

   A smaller or temporary legal shock remains a condition inside O1–O4.

2. **O3 Commerce Retrenchment next.** Assign O3 if, by the end of P6, Alibaba has cancelled, indefinitely deferred or materially reduced the 20 GW/full-stack application/quick-commerce expansion; capex is no more than 5% of revenue for two consecutive P4–P6 periods; and commerce supplies at least 70% of positive segment adjusted EBITA in a majority of P7–P10. A temporary procurement pause does not qualify. If aggressive investment subsequently resumes, the future fails O3.

3. **O1 AI Flywheel next.** Assign O1 only if, by P10, all of the following are observed:

   - AI Cloud and Compute plus AI Labs and Applications represent at least 30% of consolidated third-party revenue;
   - their combined adjusted-EBITA margin is at least 15% for two consecutive P7–P10 periods;
   - separately identifiable AI applications or commerce-agent products produce positive segment economics in at least two P7–P10 periods rather than merely generating infrastructure demand;
   - group pre-borrow owner-cash margin is at least 8% in at least three P7–P10 periods while capex remains at least 6% of revenue; and
   - core commerce revenue has not declined for three consecutive periods.

4. **O4 Capital Spiral next.** Assign O4 if O5, O3 and O1 fail and all of the following hold:

   - aggressive expansion persists, evidenced by capex of at least 8% of revenue in at least four P1–P6 periods or continued execution of the more-than-20-GW program;
   - cumulative pre-borrow owner cash through P6 is negative; and
   - the expansion requires at least one of: cumulative new primary equity after the August 2026 placement equal to at least 5% of then-outstanding shares, an increase of more than RMB100 billion in net debt, more than RMB100 billion of material core-asset disposals, or a reduction exceeding RMB150 billion in the starting excess-liquid-asset balance.

5. **O2 Cloud Utility is the residual.** It receives every future that does not meet O5, O3, O1 or O4. This includes profitable cloud without profitable applications, delayed or partial retrenchment, moderate operating underperformance that does not trigger financing dependence, and mixed futures.

## Cross-cutting shocks and overlap tests

- A macroeconomic, regulatory, cyber, tariff or semiconductor shock causing a claim trigger goes to O5.
- A shock that forces durable withdrawal from expansion goes to O3.
- A shock absorbed while all flywheel gates are met goes to O1.
- A shock that contributes to persistent negative cash and qualifying external finance goes to O4.
- All other shock-affected futures fall into O2.

Pairwise overlap is eliminated as follows:

- O5 precedes every operating outcome.
- O3 requires durable retreat, while O4 requires persistent expansion.
- O1 requires profitable applications and self-funding; O4 requires cumulative negative pre-borrow cash and external financing.
- O1’s explicit gates distinguish it from O2.
- O4’s financing gates distinguish it from moderate O2 underperformance.
- O2 is residual, so the five outcomes jointly cover every possible future.

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| **O1** | **AI Flywheel** | Commerce data/distribution, cloud switching costs, proprietary compute and Qwen applications reinforce each other. Revenue CAGR: **8–12% P1–P3; 8–12% P4–P6; 6–9% P7–P10**. Owner-cash margin: **P1–P3 pre-borrow (4)% to 1%, policy (2)% to 2%; P4–P6 policy 5–8%; P7–P10 policy 9–12%**. Placement and cash fund the build; modest debt may bridge P1–P3, with no further material primary equity and self-funding from P4. | **20%** | Cloud demand, improving cloud margin, installed chips and commerce distribution support the mechanism. Application losses, absent cohort returns and negative current pre-borrow cash keep it below the utility outcome. | Intermediate evidence at **P3** and **P6**; final only when all O1 gates are met at **P10**. |
| **O2** | **Cloud Utility** | Cloud and AI compute become a profitable utility, but applications/Qwen do not develop independent high-return economics. Commerce remains stable. Revenue CAGR: **5–8% P1–P3; 5–8% P4–P6; 3–6% P7–P10**. Owner-cash margin: **P1–P3 pre-borrow (3)% to 1%, policy (1)% to 2%; P4–P6 policy 3–6%; P7–P10 policy 5–8%**. Existing liquidity funds early capex, which moderates; limited debt and no recurring material equity issuance. | **37%** | Existing cloud growth and switching costs are more established than application economics. Management’s own near-term value-accrual view favors infrastructure, while Tencent, Huawei and open/multi-cloud substitution cap the upside. | **P10 residual** after O5, O3, O1 and O4 tests. |
| **O3** | **Commerce Retrenchment** | Management cuts or defers AI applications, data-center and quick-commerce ambitions, uses partnerships or disposals, and restores commerce cash generation. Revenue CAGR: **(1)% to 3% P1–P3; 1–4% P4–P6; 2–5% P7–P10**. Owner-cash margin: **P1–P3 pre-borrow (2)% to 3%, policy 0–4%; P4–P6 policy 6–9%; P7–P10 policy 7–10%**. Existing liquidity and asset sales cover transition; no recurring equity and no structural increase in net debt. | **24%** | Sun Art and Intime show portfolio reversibility, and current cash outflow plus subsidy regulation can force discipline. The 20 GW commitment, RMB190 billion already spent and August placement are the principal contrary evidence. | Retrenchment and capex gates by **P6**, confirmed by commerce profit mix through **P10**. |
| **O4** | **Capital Spiral** | Alibaba persists with an AI/cloud/quick-commerce arms race while weak demand, competition or regulation prevents adequate monetization. Revenue may still grow: **2–6% P1–P3; 1–5% P4–P6; 0–4% P7–P10**. Owner-cash margin: **P1–P3 pre-borrow (6)% to (2)%, policy (4)% to 0%; P4–P6 policy (4)% to 1%; P7–P10 policy 0–4%**. Policy margins can be temporarily improved by borrowing; the mechanism requires repeat equity, convertibles, rising debt, major asset sales or depletion of excess liquidity. | **17%** | Negative pre-borrow cash, 14.84% TTM capex/revenue, placement dilution and the 20 GW target make the mechanism credible. Liquidity, positive cloud EBITA and the ability to retreat limit its probability. | Expansion, cumulative cash and external-finance gates at **P6**; final classification at **P10** after O1 failure. |
| **O5** | **Claim Failure** | Default, restructuring, liquidation, sanctions or VIE/control/remittance failure prevents BABA ADS holders from receiving a material share of operating economics. Operating revenue is not determinative; **distributable policy owner-cash margin to the ADS claim is no more than 0%**. Ordinary financing is unavailable, coercive or irrelevant to holders. | **2%** | CMC designation and contractual VIE rights establish the mechanism. Large liquidity, subsidiary-held economics, the injunction and absence of current default keep it a tail outcome. | Immediately upon a qualifying trigger in **P1–P10**; otherwise it fails at P10. |

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| AI capex payback and funding duration | Citi call Q&A; sell-side and practitioner discussion | [Alibaba IR June webcast/transcript listing](https://www.alibabagroup.com/en-US/ir-financial-reports-quarterly-results); [call Q&A speakers #7–#8](https://earningscalls.dev/transcripts/alibaba-group-holding-limited_baba_earnings_call_transcript_2026-08-20); [June release, capex/cash-flow sections](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm) | **Drives O1/O2/O4.** Three-year payback is a management claim; negative current pre-borrow cash and the placement make actual cohort returns decisive. |
| Where full-stack AI value accrues | JPMorgan call Q&A | [Call Q&A speakers #20–#21](https://earningscalls.dev/transcripts/alibaba-group-holding-limited_baba_earnings_call_transcript_2026-08-20) | **Drives O1; conditions O2.** Management acknowledged uncertainty and expects near-term value in chips and infrastructure, so application profits are required for O1. |
| Cloud and AI external-revenue targets | Management announcements and call Q&A | Alibaba, [“Cloud Revenue Growth Accelerates to 40%”](https://www.alibabagroup.com/en-US/document-1991364841188622336), “Cloud Hits Stride”; [June release, AI Cloud section](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm) | **Conditions O1/O2.** The over-US$100 billion five-year target and 50% AI-product-mix target are evidence of intent, not assumed forecasts. |
| 20 GW data-center expansion | Management/Apsara announcement; news | [Alibaba 2026 Apsara roadmap](https://home.alibabagroup.com/en-US/document-2041268239081668608), introductory capacity target | **Drives O1/O4; conflicts with O3.** It supplies an observable 2032 commitment but no capex, utilization or return data. |
| Proprietary chips and imported-chip access | Management; technology press | [Apsara roadmap, “New silicon from T-Head”](https://home.alibabagroup.com/en-US/document-2041268239081668608); [BIS semiconductor licensing release](https://media.bis.gov/sites/default/files/documents/DoC%20Revises%20License%20Review%20Policy%20for%20Semiconductors%20Exports.pdf), p. 1 | **Conditions O1/O2/O4.** Domestic chips can improve supply and cost, but their relative economics are unverified and advanced imports remain conditional. |
| Cloud and agent competition | Analyst discussion and competitor announcements | [Tencent presentation, p. 12](https://static.www.tencent.com/uploads/2026/06/17/8bc964b385a06fabaecb8b6ce0bffff4.pdf); [Huawei Agentic AI announcement](https://www.huawei.com/en/news/2026/6/inspire-agenticera-agenticinfra) | **Conditions O1/O2/O4.** Capable rivals reject any assumption that Alibaba’s AI infrastructure or partner access is exclusive. |
| Quick-commerce profitability | HSBC call Q&A; management; sell-side commentary | [June release, E-commerce section](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm); [call Q&A speakers #10–#12](https://earningscalls.dev/transcripts/alibaba-group-holding-limited_baba_earnings_call_transcript_2026-08-20); [JD Q2 2026 results](https://www.sec.gov/Archives/edgar/data/1549802/000119312526347753/d143720dex991.htm) | **Drives O1/O3/O4; conditions O2.** FY2029 profitability is prospective, while JD’s continuing presence makes competitive retreat unsafe to assume. |
| Subsidies and food-platform regulation | Regulator, news and practitioner discussion | [SAMR subsidy-rule consultation](https://www.samr.gov.cn/zt/ndzt/2025n/zhzznjsjzwhgpjzsczx/zjbs/art/2026/art_5a4d1c0322b14c25a15399a0b2fe3c8f.html); [SAMR-hosted platform-penalty release](https://english.samr.gov.cn/News/PressReleases/art/2026/art_7efce00b5ec646fdacb1485416642299.html) | **Conditions O2/O3/O4.** Regulation may rationalize competition or impede share acquisition; it is cross-cutting, not a separate future. |
| Weak Chinese consumption and core-commerce growth | Management; news; analyst questions | [NBS January–September retail release](https://www.stats.gov.cn/english/PressRelease/202610/t20261020_1965662.html); [June release, China E-commerce section](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm) | **Conditions O1–O4.** Weak demand lowers commerce funding capacity but does not determine management’s capital-allocation response. |
| Equity-placement dilution | News, sell-side and practitioner forums | [SEC-filed placement completion](https://www.sec.gov/Archives/edgar/data/1577552/000119312526365894/baba-ex99_1.htm); outside lead example: [Reuters report](https://www.investing.com/news/stock-market-news/alibaba-proposes-hong-kong-share-placement-worth-10-billion-4872416) | **Drives O4; conditions O1/O2.** The primary filing confirms 710 million new shares and use of funds. Buyer-quality claims are rejected because identities were not disclosed. |
| Adjusted EBITA versus cash generation | Practitioner discussion | [June release, adjusted EBITA and cash-flow reconciliations](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm) | **Drives O1/O2/O4 classification.** Practitioner concern is confirmed by the primary evidence: positive cloud adjusted EBITA coexists with negative group free cash and pre-borrow owner cash. |
| Marketplace compliance and international fines | News and regulator announcements | [DOJ resolution](https://www.justice.gov/opa/pr/alibaba-group-and-aus-merchant-services-agree-pay-600-million-resolve-allegations-they); [European Commission DSA decision](https://digital-strategy.ec.europa.eu/en/news/commission-fines-aliexpress-eu550-million-breaching-digital-services-act) | **Conditions O2/O4/O5.** Settled amounts are in the starting position; recurrence can impair margins, while a blocking action is assigned to O5. |
| CMC designation and U.S. restrictions | News, litigation and company risk disclosures | [October 26 preliminary-injunction order](https://law.justia.com/cases/federal/district-courts/california/candce/5:2026cv06227/472746/51/); [FY2026 20-F, U.S./China risk factors](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm) | **Drives O5 only if the claim trigger is reached; otherwise conditions O2/O4.** The injunction is favorable but did not eliminate the underlying designation. |
| VIE and remittance access | Company filing; legal and investor discussion | [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), Item 3 condensed consolidating information and Item 3.D corporate-structure risks | **Drives O5.** Contractual rights create tail risk; direct subsidiary capture of the majority of economics is contrary evidence. |
| International-commerce profitability | Management and call Q&A | [June release, International E-commerce discussion](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm); [call Q&A speakers #11–#12](https://earningscalls.dev/transcripts/alibaba-group-holding-limited_baba_earnings_call_transcript_2026-08-20) | **Conditions O1–O3; rejected as a separate outcome.** AliExpress reached operating profit, but no group-material owner-cash path was disclosed. |
| Customer and distribution partnerships | Company announcements and technology press | [Apsara roadmap](https://home.alibabagroup.com/en-US/document-2041268239081668608); [May cloud/AI update](https://www.alibabagroup.com/en-US/document-1991364841188622336) | **Conditions O1/O2; rejected as separate outcomes.** Named customers and integrations establish adoption, not material contract economics or retention. |
| Alipay and Ant value | Investor discussion and company filing | [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), Item 7.B “Agreements and Transactions Related to Ant Group and Its Subsidiaries” | **Rejected as an operating outcome.** Preferential Alipay terms support commerce; the 33% Ant interest is a separately valued asset and must not be counted through operating growth. |
| September-quarter evidence | Management announcement | [Alibaba IR Events](https://www.alibabagroup.com/en-US/ir-events), November 19, 2026 event | **Unresolved at the valuation date.** It will test cloud acceleration, application losses and capex, but later information cannot enter the November 9 probability choice. |