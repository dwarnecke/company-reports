# Alibaba Group Holding Limited (NYSE: BABA) — Weigh

## Scope and identification

**Valuation date:** November 14, 2026, obtained from PowerShell (`Get-Date`).  
**Security:** Alibaba Group Holding Limited American depositary shares, listed on the New York Stock Exchange under **BABA**; each ADS represents eight ordinary shares. [Alibaba, proposed T‑Head spin-off announcement, cover and p. 1](https://data.alibabagroup.com/ir_filings/HKEX/09988/en/202611102026111001061/2026111001061.pdf). **[S]**

The September 2026 quarter was scheduled to be released on November 19, after the valuation date, so the June 2026 quarter remains the latest reported interim period. [Alibaba, results-date announcement, paragraphs 1–3](https://www.alibabagroup.com/en-US/document-2054756418245885952). **[S]**

No market quote, analyst estimate, consensus forecast, price target or reverse DCF entered the outcome definitions, economics or probabilities. Outside commentary was used only to identify questions for primary-source investigation.

### Evidence conventions

- **S:** sourced fact.
- **D:** calculation derived from sourced inputs.
- **J:** analytical judgment.
- Currency is RMB millions unless stated otherwise.
- Fiscal years end March 31.
- All linked sources were re-opened on November 14, 2026 at 22:53 CST (UTC−06:00), except the FY2023 filing and results-date announcement, last opened at 22:40 CST.

## Correction to the research stage

The research report omitted Alibaba’s November 10 announcement of a proposed spin-off and Hong Kong listing of T‑Head. That omission is material and is corrected here.

T‑Head submitted its confidential listing application on September 11. It is currently wholly owned and expected to remain an Alibaba subsidiary, but the offering size, structure and reduction in Alibaba’s ownership have not been finalized. Completion requires further HKEX, CSRC and corporate approvals and is not assured. Alibaba holders will not have an assured entitlement to T‑Head shares. [Alibaba, proposed T‑Head spin-off, pp. 1–3](https://data.alibabagroup.com/ir_filings/HKEX/09988/en/202611102026111001061/2026111001061.pdf). **[S]**

The proposal is therefore a **financing and economic-capture condition across O1–O4**, not a separate operating outcome. It could give T‑Head independent financing and improve customer or supplier visibility, but it could also move part of future chip economics to noncontrolling shareholders. Until terms exist, neither effect can be quantified. **[J]**

## Starting evidence

### Historical calibration

These reported and derived ratios establish the range used to size the outcome economics:

| Fiscal year | Net income attributable margin | D&A proxy / revenue | All-in capex / revenue | Working-capital investment / revenue |
|---|---:|---:|---:|---:|
| FY2022 | 7.26% | 5.63% | 6.25% | 2.13% |
| FY2023 | 8.35% | 5.40% | 3.95% | (1.55)% |
| FY2024 | 8.47% | 4.73% | 3.50% | 1.46% |
| FY2025 | 12.99% | 4.26% | 8.63% | 2.41% |
| FY2026 | 10.35% | 4.60% | 12.40% | 2.20% |

Sources: [Alibaba FY2026 Form 20‑F, financial statements F‑12–F‑13 and cash-flow notes](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm) and [Alibaba FY2023 Form 20‑F, financial statements F‑12–F‑13](https://www.sec.gov/Archives/edgar/data/1577552/000095017023033752/baba-20230331.htm). Ratios are **[D]** from reported figures.

TTM revenue was RMB1,044,971; attributable net income RMB73,325; the D&A proxy RMB51,899; and all-in capex RMB155,939. The partial owner-cash bridge before working capital, other reinvestment and net borrowing was negative RMB30,715, or negative 2.94% of revenue. A complete TTM owner-cash result remains unavailable because the quarterly filing does not provide the detailed working-capital movements and prior-year borrowing flows required by the policy bridge. **[S/D]**

FY2026 China E-commerce adjusted-EBITA margin fell to 19.4% from 38.0%, while Cloud Intelligence earned 9.0%. In the June quarter, the recast AI Cloud and Compute segment earned an 11.6% adjusted-EBITA margin; underlying customer-management revenue grew only 1% after removing the contra-revenue effect of the marketing program. [Alibaba June-quarter release, pp. 3–10 and segment tables](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm). **[S]**

### Cloud target hurdle

Management reported:

- AI-related annualized revenue of RMB49.5 billion, equal to 35% of external cloud revenue. **[S]**
- August MaaS and application ARR above RMB16 billion. **[S]**
- A calendar-2030 external-cloud revenue target of US$100 billion and expected visibility to an AI-cloud profit margin above 20%. **[S]**
- RMB190 billion spent through June 2026, or half of the RMB380 billion three-year AI/cloud plan. **[S]**
- A stated server payback period no longer than three years, with at least two subsequent years of positive free cash flow on a five-year life. This is management’s return claim, not disclosed realized ROIC. **[S/J]**

Sources: [Alibaba June 2026 earnings call, pp. 3, 6, 9 and 12–16](https://data.alibabagroup.com/ecms-files/1567773279/9ce4254c-6ac3-4fea-a278-cbb999f5306a/CN%20Jun%202026%20Q%20-%20Alibaba%20Earnings%20Call.pdf) and [RMB380 billion investment announcement](https://home.alibabagroup.com/en-US/document-1830678592242057216).

The reproduced calculation is:

- Implied external-cloud annualized revenue  
  = RMB49.5bn ÷ 35%  
  = **RMB141.429bn**. **[D]**
- Using the filing’s RMB6.7851/US$ conversion rate:  
  RMB141.429bn ÷ 6.7851  
  = **US$20.844bn**. **[D]**
- US$100bn target ÷ US$20.844bn current run rate  
  = **4.80×**. **[D]**
- Approximate 4.5-year CAGR to calendar 2030  
  = (100 ÷ 20.844)^(1/4.5) − 1  
  = **41.69%**. **[D]**
- RMB190bn ÷ RMB380bn  
  = **50% of the plan spent**. **[D]**
- TTM capex ÷ TTM revenue  
  = RMB155.939bn ÷ RMB1,044.971bn  
  = **14.92%**. **[D]**

These calculations and all outcome bridges are reproduced in [02-weigh-baba-outcomes.ps1](C:/Users/Dylan/projects/company-reports/BABA/BABA-20261115T041737Z-cdac/workings/02-weigh-baba-outcomes.ps1:1). Its decimal sanity check returns `2 + 3 = 5`, and its probability sum is exactly `1.00`.

## Candidate investigation

### 1. High-return full-stack AI

Evidence supporting this mechanism includes 45% external-cloud growth, twelve consecutive quarters of triple-digit AI-product growth, higher-than-average AI-product gross margin, RMB49.5 billion of AI annualized revenue, more than 650 T‑Head customers, and reported supply-constrained demand. Older A100 and V100 servers reportedly remain near fully utilized. Customer prepayments and co-built data centers could reduce Alibaba’s cash burden. [Alibaba earnings call, pp. 3, 8–9 and 11–16](https://data.alibabagroup.com/ecms-files/1567773279/9ce4254c-6ac3-4fea-a278-cbb999f5306a/CN%20Jun%202026%20Q%20-%20Alibaba%20Earnings%20Call.pdf). **[S]**

Alibaba has also connected Qwen to Taobao’s catalogue of more than four billion products, giving it an installed commerce distribution channel that a stand-alone model company lacks. [Alibaba, “Alibaba Opens All of Taobao to Qwen AI,” paragraphs 1–8](https://www.alibabagroup.com/en-US/document-1991231293551017984). **[S]**

Contrary evidence is substantial: the 2030 target needs approximately 41.7% annualized growth from the current run rate; Alibaba does not disclose cloud segment capex, utilization, retention, bookings, invested capital or free cash flow; and management acknowledged uncertainty about whether long-run value accrues to chips, infrastructure, models or applications. The 20GW 2032 data-center target and Q1 2027 V900 launch are plans rather than realized returns. [Alibaba Apsara roadmap, data-center and T‑Head sections](https://www.alibabacloud.com/en/press-room/alibaba-unveils-roadmap-on-full-stack-ai-strategy). **[S/J]**

**Disposition:** retained as **O1 AI Flywheel**, not treated as the expected case.

### 2. Competitive rationalization around a profitable core

Alibaba reported stable e-commerce adjusted EBITA, improving quick-commerce unit economics and an FY2029 profitability target for instant commerce. Meituan’s Q2 Core Local Commerce operating profit recovered to RMB5.7 billion and a 7.9% margin as it described more disciplined incentive and marketing spending. JD reported a 4.6% JD Retail margin and narrowing food-delivery losses. [Alibaba call, pp. 6 and 10](https://data.alibabagroup.com/ecms-files/1567773279/9ce4254c-6ac3-4fea-a278-cbb999f5306a/CN%20Jun%202026%20Q%20-%20Alibaba%20Earnings%20Call.pdf); [Meituan Q2 results, pp. 3, 6 and 10–11](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0828/2026082800435.pdf); [JD Q2 results, pp. 1–2](https://www.sec.gov/Archives/edgar/data/1549802/000119312526347753/d143720dex991.htm). **[S]**

SAMR’s proposed subsidy rules would restrict long-term large subsidies, forced merchant participation and below-cost selling. This can accelerate rationalization, although it also limits platform pricing freedom and may increase compliance costs. [SAMR, proposed food-delivery subsidy rules, paragraphs 2–5](https://www.samr.gov.cn/xw/zj/art/2026/art_a5745c4dd7124ac697521f345418cc5d.html). **[S/J]**

Contrary evidence is that Alibaba is still expanding front warehouses and explicitly chose rapid AI growth over current positive cash flow. PDD remains a well-funded competitor, with Q2 operating profit of RMB27.8 billion and RMB456.4 billion of cash, equivalents and short-term investments. [PDD Q2 results, highlights and cash-flow section](https://investor.pddholdings.com/news-releases/news-release-details/pdd-holdings-announces-second-quarter-2026-unaudited-financial/). **[S]**

**Disposition:** retained as **O2 Disciplined Core**.

### 3. Demand without owner-cash conversion

This is not an assumption that AI demand disappears. It is the mechanism in which demand remains real but recurring compute, models, consumer AI, quick-commerce and fulfillment investment absorb the economics.

June-quarter capex was RMB67.7 billion and free cash flow was negative RMB44.7 billion. Management stated that limiting cloud growth to about 33% could produce positive cash flow under current payback assumptions, but that this was not its present strategic choice. Alibaba then issued 710 million shares at HK$112.70, raising HK$79.7 billion net, with 60% earmarked for global compute and 40% for hyperscale AI data centers and cloud infrastructure. [Alibaba June release, cash-flow reconciliation](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm); [earnings call, p. 9](https://data.alibabagroup.com/ecms-files/1567773279/9ce4254c-6ac3-4fea-a278-cbb999f5306a/CN%20Jun%202026%20Q%20-%20Alibaba%20Earnings%20Call.pdf); [placement completion, pp. 2–3](https://data.alibabagroup.com/ir_filings/HKEX/09988/cn/202608262026082601206_c/2026082601206_c.pdf). **[S]**

**Disposition:** retained as **O3 Investment Treadmill**. It differs from O4 because capacity remains utilized and revenue grows; the failure is continued reinvestment intensity rather than demand collapse or asset impairment.

### 4. Cloud capacity and technology overbuild

Both demand and competing supply are increasing:

- Baidu reported AI Cloud Infrastructure revenue up 50% and GPU Cloud up 283%. [Baidu Q2 release, “AI Cloud Infra”](https://www.sec.gov/Archives/edgar/data/1329099/000119312526355431/d112854dex991.htm). **[S]**
- Tencent increased quarterly capex 176% to RMB52.8 billion and recorded negative RMB13.8 billion free cash flow while funding AI infrastructure and cloud demand. [Tencent Q2 release, pp. 1–2 and 6](https://www.tencent.com/wp-content/uploads/2026/08/Tencent-Announces-2026-Second-Quarter-Results.pdf). **[S]**
- Alibaba targets more than 20GW of global data-center capacity by 2032. **[S]**

Management itself acknowledged uncertainty over where AI value will ultimately accrue and internal disagreement about the model layer’s business model. Proprietary-chip manufacturing, deployment, yield, software compatibility and customer acceptance remain execution conditions. Export licensing continues to constrain access to advanced foreign accelerators even though H200-class applications can now be reviewed case by case. [BIS January 13 licensing policy](https://www.bis.gov/press-release/department-commerce-revises-license-review-policy-semiconductors-exported-china) and [BIS May 31 advanced-computing guidance](https://www.bis.gov/media/documents/bis-guidance-may-31-2026.pdf). **[S]**

**Disposition:** retained as **O4 Cloud Overbuild**. It requires viable commerce but weak cloud utilization, pricing, returns or impairments; it does not overlap with commerce erosion.

### 5. Structural commerce erosion

Underlying June-quarter CMR growth was only 1%. PDD’s continued profit, cash generation and marketing expenditure demonstrate that Alibaba faces a rival able to fund merchant and customer acquisition. Merchant and consumer multihoming, social-commerce substitutes and rapid-delivery expectations can weaken the marketplace liquidity loop. **[S/J]**

Contrary evidence is Alibaba’s still-large merchant catalogue, stable quarterly e-commerce adjusted EBITA, quick-commerce growth and current marketplace network effects. The balance sheet provides time to respond. **[S/J]**

**Disposition:** retained as **O5 Commerce Erosion**, but with the lowest probability because current evidence shows pressure rather than demonstrated collapse of the marketplace network.

### Candidates not retained separately

- **Instant-commerce failure or success:** merged into O2, O3 or O5 according to whether competition rationalizes, reinvestment remains chronic, or marketplace liquidity erodes. A separate instant-commerce outcome would overlap those mechanisms.
- **International-commerce success:** a condition within O1/O2, not a complete group outcome. AliExpress reached quarterly operating profit, but the business still lacks disclosed country-level cash economics and faces the €550 million DSA fine. [European Commission decision summary](https://digital-strategy.ec.europa.eu/en/news/commission-fines-aliexpress-eu550-million-breaching-digital-services-act). **[S]**
- **T‑Head listing:** condition within O1–O4 because terms are unset and T‑Head is expected to remain consolidated.
- **Apple partnership:** not retained as an independent driver. News reports raised it, but no contract economics are disclosed and Apple’s current support page says Apple Intelligence remains unavailable to mainland-China residents while regulatory requirements are addressed. [Apple Support, “For mainland China residents”](https://support.apple.com/zh-cn/121115). **[S]**
- **Regulation, export controls, macroeconomics, geopolitics and cyber events:** cross-cutting conditions within the operating outcomes, not mutually exclusive outcomes.
- **Default, restructuring or liquidation:** not retained. The current liquidity, equity placement and financing alternatives do not provide primary evidence sufficient to assign a separate default mechanism over the forecast. Severe operating impairment is represented by O4 or O5 without assuming insolvency. **[J]**

## Outcome boundaries

The following decision order prevents overlapping tails:

1. **O5** applies when China-commerce network liquidity demonstrably erodes and cloud cannot offset it, regardless of cloud’s intermediate performance.
2. If O5 does not apply, **O4** applies when commerce remains viable but AI/cloud capital is underutilized, repriced downward, impaired or materially abandoned.
3. If neither applies, **O3** applies when demand and revenue persist but capex, subsidies and other reinvestment prevent owner-cash conversion.
4. **O1** applies only when cloud growth converts to high returns and AI also strengthens commerce economics.
5. The remaining rationalized, profitable-but-less-transformative path is **O2**.

Thus O3 is not merely a milder O4: O3 has utilized capacity and growing demand but chronic reinvestment; O4 has capital misallocation, weak utilization or impaired economics. **[J]**

## Owner-cash calibration

The mature owner-cash margins in the outcome table are **judgments**, not company guidance or DCF schedules. They use the mandated bridge:

> normalized net income attributable to ordinary shareholders + D&A − capex − working-capital investment − other reinvestment + net borrowing.

SBC remains inside normalized net income and is not added back. Normalized D&A excludes unusual impairments; separately recognized impairment charges must not be added back automatically. Mature-state other reinvestment and net borrowing are set to zero. Near-term debt, equity placement proceeds, customer prepayments and possible T‑Head financing are described separately and must be reflected by the model stage rather than hidden in a permanent borrowing assumption.

The calibrations are bounded by the FY2022–FY2026 historical ratios and the current 14.92% TTM capex intensity:

- **O1, 11%:** returns to the top of the historical attributable-margin range, while D&A remains elevated and capex settles above the pre-AI historical average.
- **O2, 8%:** approximates the FY2023–FY2024 accounting-margin range with moderately higher normalized capex.
- **O3, 2%:** demand supports earnings, but capex remains near FY2026 intensity.
- **O4, 2% mature:** early owner cash is materially negative; the margin recovers only after capex retreat. Asset write-offs remain separate one-offs.
- **O5, 0%:** lower commerce earnings and continuing transition investment consume the normalized earnings base.

## Probability judgments

The probabilities are unconditional subjective judgments based only on primary evidence. They sum to exactly **1.00** without rescaling.

- **O1 — 24%.** Strong revenue growth, AI gross-margin evidence, older-server utilization, more than 650 chip customers and installed commerce distribution support a meaningful upside branch. The 4.8× target hurdle, missing segment cash-return data, competing capacity and admitted uncertainty over the value layer prevent it from receiving the highest probability.
- **O2 — 31%.** This receives the highest probability because Alibaba, Meituan and JD all report improved quick-commerce or delivery economics, while SAMR’s subsidy restrictions push against another unlimited price war. The probability remains below one-third because Alibaba still explicitly prioritizes aggressive infrastructure and front-warehouse investment.
- **O3 — 25%.** This is close to the presently observable strategy: high demand alongside negative free cash flow, 14.92% TTM capex intensity, half the investment plan already spent, an equity placement and management’s explicit choice to grow faster than the currently cash-positive threshold. Improving cloud margins and quick-commerce unit economics are contrary evidence.
- **O4 — 12%.** Simultaneous capacity additions by Alibaba, Tencent and Baidu, missing utilization and ROIC disclosure, export controls and uncertainty over value capture support this tail. Current supply constraints, AI revenue growth, customer adoption and reported use of older servers keep it below O3.
- **O5 — 8%.** PDD’s resources, weak underlying CMR growth, multihoming and substitution support the risk. Alibaba’s installed marketplace network, stable quarterly e-commerce EBITA, quick-commerce scale and liquidity make outright structural erosion less likely than investment underperformance.

## Source register

- **P1 — Alibaba Group Holding Limited, FY2026 Form 20‑F:** cover; Items 3–5; financial statements F‑12–F‑13; segment, debt, risk and revenue-recognition notes. [SEC filing](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm). Retrieved 2026-11-14 22:53 CST.
- **P2 — Alibaba Group, June Quarter 2026 Results:** pp. 1–24, especially segment tables, capex and free-cash-flow reconciliation. [SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm). Retrieved 22:53 CST.
- **P3 — Alibaba Group, June 2026 earnings call:** pp. 3–16, including Citigroup, HSBC, CICC, CITIC and JPMorgan Q&A. [Official transcript](https://data.alibabagroup.com/ecms-files/1567773279/9ce4254c-6ac3-4fea-a278-cbb999f5306a/CN%20Jun%202026%20Q%20-%20Alibaba%20Earnings%20Call.pdf). Retrieved 22:53 CST.
- **P4 — Alibaba, RMB380 billion AI/cloud investment announcement:** paragraphs 1–4. [Company announcement](https://home.alibabagroup.com/en-US/document-1830678592242057216). Retrieved 22:53 CST.
- **P5 — Alibaba, completion of equity placement:** pp. 2–3, placement terms and use of proceeds. [HKEX announcement](https://data.alibabagroup.com/ir_filings/HKEX/09988/cn/202608262026082601206_c/2026082601206_c.pdf). Retrieved 22:53 CST.
- **P6 — Alibaba, proposed T‑Head spin-off:** pp. 1–3, ownership, financing rationale, waiver, size and approval conditions. [HKEX announcement](https://data.alibabagroup.com/ir_filings/HKEX/09988/en/202611102026111001061/2026111001061.pdf). Retrieved 22:53 CST.
- **P7 — Alibaba Cloud, full-stack AI roadmap:** 20GW target and T‑Head V900 sections. [Company announcement](https://www.alibabacloud.com/en/press-room/alibaba-unveils-roadmap-on-full-stack-ai-strategy). Retrieved 22:53 CST.
- **P8 — Meituan, June 2026 results:** pp. 1–11, especially segment profit, operating margin and marketing discipline. [HKEX filing](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/0828/2026082800435.pdf). Retrieved 22:53 CST.
- **P9 — JD.com, Q2 2026 results:** pp. 1–2 and segment discussion. [SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1549802/000119312526347753/d143720dex991.htm). Retrieved 22:53 CST.
- **P10 — PDD Holdings, Q2 2026 results:** highlights, operating expenses, cash flow and liquidity. [Company release](https://investor.pddholdings.com/news-releases/news-release-details/pdd-holdings-announces-second-quarter-2026-unaudited-financial/). Retrieved 22:53 CST.
- **P11 — Baidu, Q2 2026 results:** “AI Cloud Infra” and operating cash-flow sections. [SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1329099/000119312526355431/d112854dex991.htm). Retrieved 22:53 CST.
- **P12 — Tencent, Q2 2026 results:** pp. 1–2 and 6, capex, cloud demand and free cash flow. [Company release](https://www.tencent.com/wp-content/uploads/2026/08/Tencent-Announces-2026-Second-Quarter-Results.pdf). Retrieved 22:53 CST.
- **P13 — SAMR, proposed food-delivery subsidy rules:** paragraphs 2–5. [Regulator consultation](https://www.samr.gov.cn/xw/zj/art/2026/art_a5745c4dd7124ac697521f345418cc5d.html). Retrieved 22:53 CST.
- **P14 — SAMR, online-catering food-safety responsibility rules:** Articles 6–20; effective June 1, 2026. [Regulation](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/fgs/art/2026/art_d04d512f5ad8470eb61a652c0061dc3a.html). Retrieved 22:53 CST.
- **P15 — U.S. BIS:** H200-class case-by-case policy, paragraphs 1–4, and May 31 worldwide parent-entity guidance, entire one-page document. [January policy](https://www.bis.gov/press-release/department-commerce-revises-license-review-policy-semiconductors-exported-china); [May guidance](https://www.bis.gov/media/documents/bis-guidance-may-31-2026.pdf). Retrieved 22:53 CST.
- **P16 — PRC MOFCOM, proposed technology-export catalogue:** questions 1–3 and proposed AI scope. [Official Q&A](https://english.mofcom.gov.cn/News/SpokesmansRemarks/art/2026/art_74bf283f105a4b19a11f7430df3671ae.html). Retrieved 22:53 CST.
- **P17 — Apple Support, Apple Intelligence:** “For mainland China residents.” [Apple support page](https://support.apple.com/zh-cn/121115). Retrieved 22:53 CST.
- **P18 — Alibaba, Taobao/Qwen integration:** catalogue, transaction and data-integration sections. [Company announcement](https://www.alibabagroup.com/en-US/document-1991231293551017984). Retrieved 22:53 CST.
- **P19 — European Commission, AliExpress DSA decision:** decision summary, fine and remediation. [Commission announcement](https://digital-strategy.ec.europa.eu/en/news/commission-fines-aliexpress-eu550-million-breaching-digital-services-act). Retrieved 22:53 CST.
- **O1 — Reuters, “Chinese e-commerce moves to next phase after delivery price war changes shopping habits”:** outside lead on instant commerce; share estimates were not used. [Syndicated article](https://www.investing.com/news/stock-market-news/analysischinese-ecommerce-moves-to-next-phase-after-delivery-price-war-changes-shopping-habits-4887058). Retrieved 22:53 CST.
- **O2 — Reuters, Apple/Alibaba AI report:** outside lead only; checked against Apple’s availability disclosure. [Syndicated article](https://ca.investing.com/news/stock-market-news/exclusiveapple-trains-its-own-ai-model-for-china-market-with-alibabas-support-sources-say-4800373). Retrieved 22:53 CST.
- **O3 — Associated Press, “Alibaba quarterly profit drops 75% as AI investment spending grows”:** outside lead on the cash-cost tension; figures were checked against P2. [AP article](https://apnews.com/article/8a30302d23a96fc7b9aab664b9c1897d). Retrieved 22:53 CST.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| **O1** | **AI Flywheel** | Cloud demand, utilization and pricing remain strong; T‑Head and full-stack integration reduce unit cost; AI applications improve commerce conversion and merchant ROI. Investment is initially heavy, then normalizes. Mature owner-cash margin: **13% normalized NI + 6% D&A − 7% capex − 1% WC − 0% other + 0% net borrowing = 11%**. Placement proceeds, customer prepayments/co-builds and possible T‑Head funding support the early build; any T‑Head minority interest reduces BABA’s economic capture. | **0.24 [J]** | Current AI revenue, 45% cloud growth, improving margin, supply constraints, installed distribution and chip customers support it. The 4.8× target hurdle, missing segment ROIC/FCF, competing capacity and value-layer uncertainty are contrary evidence. | FY2028–FY2031 disclosure showing sustained external-cloud growth near the target path, segment margin above 20%, positive cloud cash economics, disclosed utilization/payback, and measurable commerce conversion or merchant-ROI improvement attributable to AI. |
| **O2** | **Disciplined Core** | Subsidy competition rationalizes; traditional commerce profit remains stable; instant commerce reaches acceptable unit economics around FY2029; cloud grows profitably but below the transformative target. Capex normalizes and is internally financed without further equity. Mature owner-cash margin: **11% NI + 5% D&A − 6.5% capex − 1.5% WC = 8%**. | **0.31 [J]** | Alibaba’s UE improvement, Meituan’s restored delivery profit, JD’s narrowing losses and SAMR’s proposed subsidy restrictions support rationalization. Alibaba’s continuing front-warehouse and AI build is contrary evidence. | FY2028–FY2030 e-commerce profit stability, instant-commerce contribution after subsidies and fulfillment, capex below roughly 7% of revenue, and positive consolidated owner cash without recurring external equity. |
| **O3** | **Investment Treadmill** | AI/cloud and instant-commerce demand remain real, but repeated infrastructure, model, consumer-AI, fulfillment and subsidy spending absorbs most earnings. Capacity remains utilized—distinguishing this from O4. Mature owner-cash margin: **8.5% NI + 6% D&A − 11% capex − 1.5% WC = 2%**. Near-term owner cash can remain negative; financing uses existing liquidity, placement proceeds, debt, prepayments and possibly T‑Head capital. Resulting dilution, debt and minority claims must be counted by the model. | **0.25 [J]** | This is closest to the current cash pattern and management’s stated decision to prioritize growth above the cash-positive threshold. Improving cloud margin, quick-commerce UE and potential co-build/prepayment structures argue against permanence. | FY2028–FY2031 revenue growth with capex remaining near or above 10%, owner-cash margin at or below roughly 3%, recurring financing, and no evidence of material capacity impairment. |
| **O4** | **Cloud Overbuild** | Commerce remains viable, but competing supply, pricing pressure, export constraints, chip execution problems or technology change leave AI assets underutilized or uneconomic. Alibaba cuts capex after impairments. Forecast-period owner cash is initially deeply negative; after retrenchment the mature bridge is **5.5% NI + 7% D&A − 9.5% capex − 1% WC = 2%**. Normalized NI excludes discrete impairments; they remain separately modeled losses. Existing cash, placement proceeds and possible T‑Head financing fund the transition; no default is assumed. | **0.12 [J]** | Simultaneous competitor investment, Alibaba’s 20GW target, missing utilization/ROIC data and acknowledged uncertainty support the risk. Current supply constraints, revenue growth, customer adoption and older-server utilization are contrary evidence. | FY2028–FY2030 utilization, renewal pricing, cloud margin and segment cash disclosure; material data-center or chip impairments; delayed/cancelled capacity; abandonment of the 2030 target; or a sharp capex retreat without corresponding cash returns. |
| **O5** | **Commerce Erosion** | Merchant and consumer liquidity moves structurally toward PDD, JD or social/instant-commerce alternatives; CMR, merchant ROI and marketplace margins weaken; cloud growth cannot offset the loss of the principal profit engine. Alibaba harvests and cuts investment but transition costs persist. Mature owner-cash margin: **3.5% NI + 5% D&A − 7% capex − 1.5% WC = 0%**. Liquidity funds the transition; no perpetual net borrowing or default is assumed. | **0.08 [J]** | PDD’s resources, weak underlying CMR growth, multihoming and substitution support the tail. Alibaba’s current marketplace network, catalogue, stable quarterly e-commerce EBITA, quick-commerce scale and balance sheet oppose it. | FY2028–FY2030 comparable GMV/order trends, active-buyer cohorts, merchant retention and ROI, CMR excluding contra-revenue programs, take rate, China-commerce margin, and evidence that marketplace liquidity has migrated rather than merely been purchased temporarily with subsidies. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| AI capex, payback and ROIC | Citigroup call Q&A; AP; practitioner/forum discussion | P2–P5: RMB67.7bn quarterly capex, negative RMB44.7bn FCF, management’s sub-three-year server-payback claim, 50% of investment plan spent, and HK$79.7bn placement | **Drives O1, O3 and O4.** High returns, chronic reinvestment and overbuild are distinct mechanisms; reported segment ROIC is still absent. |
| US$100bn external-cloud target and >20% margin | CICC Q&A; management | P3: target and margin claim; derived current run rate US$20.844bn, 4.8× target and 41.69% approximate CAGR | **Drives O1; conditions O3 and O4.** The target is evidence of strategy and required scale, not evidence that it will be achieved. |
| MaaS ARR above RMB16bn and year-end RMB30bn target | CITIC Q&A; management | P3, pp. 3 and 13: reported August ARR and management’s target; hosted third-party and proprietary models said to have similar gross margins | **Conditions O1/O3/O4.** Retained as an observable milestone, but ARR definitions, customer concentration and cash conversion are undisclosed. |
| Where AI value accrues | JPMorgan Q&A | P3, pp. 14–16: management acknowledged uncertainty and internal disagreement; near-term view favors chips and infrastructure | **Drives O1 and O4.** The uncertainty is too fundamental to reject; it determines whether full-stack spending protects returns or merely duplicates investment. |
| 20GW data-center target and V900 launch | Management/Apsara announcement | P7: >20GW by 2032; V900 planned for Q1 2027; more than 650 chip customers | **Drives O1 and O4.** Existing customers support commercialization, while the scale and forward launch create execution and overcapacity risk. |
| Instant-commerce unit economics and FY2029 profitability | HSBC Q&A; Reuters; management | P3: improving UE, narrower loss, front-warehouse expansion and FY2029 profit target; P8/P9: Meituan/JD delivery economics improved | **Drives O2 and O3; conditions O5.** Rationalization supports O2; continued expansion without cash conversion supports O3; failed retention can contribute to O5. |
| Subsidy war and merchant burden | Reuters/news; SAMR | P13: regulator found capital-driven, non-rational competition and proposed restrictions on long, large and below-cost subsidies and forced merchant participation | **Conditions O2/O3/O5.** Likely to restrain spending, but also limits platform pricing choices and does not establish who retains customers. |
| Food-safety platform obligations | Regulator; management | P14, Articles 6–20: registration, verification, monitoring, inspections, recordkeeping and enforcement duties | **Conditions O2/O3/O5.** Raises compliance cost and operational risk across instant commerce but is not a distinct outcome mechanism. |
| Commerce competitors’ ability to fund competition | News and competitor announcements | P8–P10: Meituan restored Q2 core profit; JD Retail remained profitable; PDD produced RMB27.8bn operating profit and held RMB456.4bn cash and short-term investments | **Drives O2 and O5; conditions O3.** Rational behavior supports O2, while funded renewed competition supports O3/O5. No unverified market-share estimate entered the probabilities. |
| Competing AI/cloud capacity | Analyst Q&A and competitor announcements | P11/P12: Baidu AI-cloud infrastructure +50%, GPU Cloud +283%; Tencent capex +176% and negative quarterly FCF | **Drives O4; conditions O1/O3.** Confirms demand but also shows supply and capital competition are not unique to Alibaba. |
| HK$79.7bn equity placement | Company announcement | P5: 710m new shares, 3.57% of enlarged shares, with proceeds allocated 60% to compute and 40% to hyperscale AI/cloud infrastructure | **Conditions O1/O3/O4.** Funds the investment path but creates actual dilution; it is financing, not operating proof. |
| T‑Head spin-off | Company announcement; omitted from research stage | P6: expected retained control, independent capital access, no fixed size/ownership reduction, approvals outstanding, no assured BABA-holder entitlement | **Conditions O1–O4.** Rejected as a stand-alone outcome because operating performance and transaction terms remain unresolved. |
| Advanced-chip export controls and domestic substitution | Regulators; management | P15: H200-class licensing is case-by-case and worldwide licensing still applies to D:5-parent entities; P3/P7: Alibaba’s proprietary-chip deployment and roadmap | **Conditions O1 and O4.** Domestic chips can improve availability and cost if execution succeeds; export and fabrication constraints can delay capacity or impair performance. |
| PRC technology-export controls | Regulator/news | P16: proposed catalogue adds selected AI technologies to prohibited or restricted categories and introduces interim registration | **Conditions O1/O4 and international expansion.** Scope is technology-specific, so it is not treated as a blanket prohibition or separate outcome. |
| Qwen integration with Alibaba commerce | Company announcement; management | P18: Qwen connected to Taobao/Tmall’s catalogue, ordering and after-sales functions; P3 discusses AI recommendations and merchant tools | **Conditions O1.** Existing distribution is real, but no incremental revenue, conversion, retention or owner-cash economics are disclosed. |
| Apple/Alibaba AI relationship | Reuters and prior chairman comments | P17: Apple Intelligence remains unavailable in mainland China while regulatory requirements are addressed; no fee, volume or contract economics are disclosed | **Rejected as an independent driver; conditions O1 only after launch and economic disclosure.** The reported partnership alone cannot size an outcome. |
| International-commerce profitability and DSA remediation | Management; European Commission; news | P2/P3: AliExpress reached quarterly operating profit; P19: €550m fine and remediation obligations | **Conditions O2 and O5.** International improvement can diversify profit, but disclosed evidence does not support a separate group-level outcome. |
| Consumer AI adoption versus monetization | Management and company announcements | P3/P18: consumer usage and commerce integration; June AI Labs and Applications adjusted-EBITA loss was RMB13.9bn | **Conditions O1/O3/O4.** Usage supports distribution, while the segment loss and absent revenue/unit economics prevent treating users as demonstrated value. |