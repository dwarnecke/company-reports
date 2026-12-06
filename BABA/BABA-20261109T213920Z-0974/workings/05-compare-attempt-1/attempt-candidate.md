# BABA — Compare stage

No outside disagreement met the policy’s adoption test. The refute-corrected probabilities, operating schedules and values remain unchanged. The scenario value is **$123.93 per ADS**.

The comparison did reveal two important diagnostics:

- Date-rebased GAAP consensus profit is materially above the model, but much of the gap is attributable to forecast investment/equity income that the owner-cash model excludes because the underlying assets are valued separately.
- Outside fair values primarily differ because of cash-flow basis, discount rate, terminal growth and stale share counts—not a reproduced error in this model.

All calculations are reproduced in [05-compare-diagnostics.ps1](C:/Users/Dylan/projects/company-reports/BABA/BABA-20261109T213920Z-0974/workings/05-compare-diagnostics.ps1). Its decimal sanity check was `7.5 × 0.04 = 0.300`.

## Evidence quality and coverage

| Rank | Source | Use and limitation |
|---|---|---|
| Primary | Alibaba SEC filings and company releases | Used to settle reported figures, placement dilution, capex and signed partnerships. Alibaba’s [FY2026 Form 20-F](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm), Item 5 and consolidated cash-flow statement; [June-quarter Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm), “Capital Expenditures,” “June Quarter Segment Results” and “Other Financial Results”; [placement Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1577552/000119312526365894/baba-ex99_1.htm), paragraphs 1–2. Retrieved 2026-11-09 18:08 CST. |
| High secondary | Direct sell-side research | [UOB Kay Hian, “AI Capex: Returns Remain Attractive, Funding Risk Diverging”](https://uobkh.com.sg/en/research/sector-gc-internet-03092026), “Analysis”; [DBS, “Alibaba Group—Jun quarter 2026 results: Cloud inflection lands”](https://www.dbs.com.sg/treasures/aics/templatedata/article/recentdevelopment/data/en/DBSV/082026/9988_HK_08212026.xml), paragraphs 48–68; [CMB International, “Strong cloud business development prospects”](https://pdf.dfcfw.com/pdf/H3_AP202605141822301593_1.pdf?1778748854000.pdf=), Figure 2. Forecasts remain judgments, not primary evidence. Retrieved 2026-11-09 18:08 CST. |
| Independent analyst | Morningstar | [Morningstar, “1Q26 Asia Equity Outlook”](https://www.morningstar.com/content/cs-assets/v3/assets/blt9415ea4cc4157833/bltfd81c5eef6c09467/1Q26_Asia_Equity_Outlook.pdf), p. 24, supplies its moat, delivery-share and fair-value views, but not enough current DCF detail for a full bridge. Retrieved 2026-11-09 18:08 CST. |
| Aggregator | MarketScreener | [MarketScreener, “Projected Income Statement: Alibaba Group Holding Limited”](https://ca.marketscreener.com/quote/stock/ALIBABA-GROUP-HOLDING-LIM-103501141/finances/), FY2027–FY2029 rows, snapshot November 6, 2026. Used for a coherent GAAP consensus series; the estimates themselves are not primary facts. Retrieved 2026-11-09 18:08 CST. |
| Trade-press relay | Nomura through Moneycontrol | [Moneycontrol, “Alibaba: Nomura retains Buy…”](https://www.moneycontrol.com/news/business/stocks/alibaba-nomura-retains-buy-target-price-of-178-as-ai-cloud-growth-offsets-ecommerce-pressures-14048364.html), paragraphs 335–358. The underlying October 8 Nomura note was inaccessible; its price target was excluded. Retrieved 2026-11-09 18:08 CST. |
| Low secondary | Self-published or automated models | [Mingyang/Fund PDF, “Alibaba Group—AI-First Pivot”](https://mingyang.fund/pitches/BABA_Equity_Research_March2026.pdf), §§3.1, 4.3; [GuruFocus, “Is BABA Overvalued? DCF Says Worth $41”](https://www.gurufocus.com/news/9049332/is-baba-overvalued-dcf-says-worth-41), “What Is BABA Worth?” and “What Does the Free Cash Flow DCF Say?” Mingyang gives no identifiable analyst or institutional provenance; GuruFocus labels its article automated. Retrieved 2026-11-09 18:08 CST. |

Coverage gaps include the inaccessible full Nomura report, current detailed Morningstar model assumptions, proprietary analyst-level Bloomberg/S&P submissions and a Trefis page whose dynamic model inputs did not render. None was inferred from search snippets.

## Consensus alignment

The selected MarketScreener series was the freshest complete FY2027–FY2029 GAAP revenue/net-income series available. These are sourced facts about the aggregator’s estimates, not facts about Alibaba’s future.

| Fiscal year ending March | Revenue | EBIT | Interest paid | EBT | Net income |
|---|---:|---:|---:|---:|---:|
| 2027 | 1,120,468 | 92,518 | (9,451) | 117,980 | 86,544 |
| 2028 | 1,262,702 | 143,082 | (9,771) | 163,967 | 129,855 |
| 2029 | 1,444,791 | 195,744 | (10,167) | 215,583 | 176,013 |

Units are RMB millions. Period rebasing is derived:

- P1: `142/365 × FY2027 + 223/365 × FY2028`.
- P2: `143/366 × FY2028 + 223/366 × FY2029`; P2 contains February 29, 2028.
- EPS is derived using this run’s constant **2,515.205948 million ADS**, not the aggregators’ share assumptions.
- USD EPS uses the model’s RMB6.6760/USD translation solely for presentation.

The probability-weighted operating comparison treats O5 Claim Failure’s representative operating revenue and net income as zero.

## Net-income gap interpretation

The gap is consensus net income less O2 Cloud Utility net income.

The basis estimate is:

\[
(\text{consensus EBT}-\text{consensus EBIT}-\text{consensus Interest Paid})\times(1-23\%)
\]

Because Interest Paid is displayed as a negative number, the formula isolates a proxy for investment, equity-method and other non-operating income after retaining debt interest on both sides. It is a derived estimate, not a consensus subtotal.

This treatment is supported directionally by Alibaba’s primary statements: the June quarter contained RMB9,004 million of net interest and investment income and RMB934 million of equity-method income. The model removes income on separately valued excess assets, while GAAP consensus retains it. [Alibaba June-quarter Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1577552/000110465926099220/tm2623667d1_ex99-1.htm), “Interest and investment income, net” and “Share of results of equity method investees.”

- In P1, the RMB23,711 million gap is more than explained by RMB24,880 million of estimated basis income plus RMB7,158 million of revenue scale. The residual margin component is **negative RMB8,328 million**, meaning consensus does not imply a stronger operating margin after this decomposition.
- In P2, the RMB59,964 million gap contains RMB23,300 million of basis, RMB16,736 million of scale and **RMB19,927 million of residual margin recovery**.

Consensus lacks D&A, capex, working-capital, financing and terminal schedules aligned with this model. The P1/P2 disagreement therefore cannot be converted into a defensible valuation correction.

## Outside theses tested

### AI returns and funding

UOB estimates approximately 20% infrastructure IRR, two-to-three-year payback and Alibaba’s largest structural funding gap among Chinese hyperscalers. Primary evidence confirms only the funding-pressure side:

- June-quarter capex was RMB67,678 million, up 75%.
- FY2026 capex was RMB126,063 million, or US$18,275 million.
- Alibaba issued 710 million new ordinary shares for HK$80 billion, dedicating the proceeds to compute infrastructure and hyperscale AI data centers.

The primary sources do not disclose cohort utilization, contracted revenue, maintenance capex or realized after-tax returns sufficient to verify 20% IRR. Thus the outside thesis remains a condition across O1, O2 and O4, not a correction.

### Cloud and quick-commerce recovery

DBS and the Nomura relay expect rapid cloud growth, narrowing AI Labs losses, lower quick-commerce losses and earlier margin recovery. June primary evidence supports the starting direction—AI Cloud revenue rose 45%, cloud adjusted EBITA rose 133%, and quick-commerce unit economics improved—but AI Labs still lost RMB13,861 million of adjusted EBITA.

Alibaba will publish the September-quarter results on November 19, 2026. Until then, the forecasts remain unverified. [Alibaba, “Will Announce September Quarter 2026 Results on November 19, 2026”](https://home.alibabagroup.com/en-US/document-2054756418245885952), announcement paragraph, retrieved 2026-11-09 18:08 CST.

### Moat disagreement

Morningstar labels Alibaba wide-moat and forecasts roughly 40% on-demand-delivery share by 2027. The research stage already recognized the marketplace network mechanism, but classified it as outcome-dependent because multi-homing, social-commerce substitution, subsidy regulation and traffic loss can erode it. Forecast market share is a result, not the barrier itself.

No primary evidence establishes that quick-commerce share creates retained demand or excess returns beyond year 10. Morningstar’s view therefore does not justify restoring the cloud/AI terminal excess returns removed in R6.

### New partnerships

Official releases confirm:

- An exclusive AI, cloud and e-commerce partnership with UEFA running from 2027/28 through 2032/33.
- A multi-year Brooklyn Nets technology and cloud partnership.
- A Dakar Youth Olympic deployment whose private cloud is to become Senegal’s national cloud platform.

Sources: Alibaba, [UEFA partnership](https://home.alibabagroup.com/en-US/document-1998211029250605056), paragraphs 13–25; [Brooklyn Nets partnership](https://home.alibabagroup.com/en-US/document-2041385426245124096), paragraphs 12–18; [Dakar 2026 deployment](https://home.alibabagroup.com/en-US/document-2054013976894767104), paragraphs 13–29. Retrieved 2026-11-09 18:08 CST.

They establish adoption and distribution, but disclose no contract value, minimum purchase, margin or renewal economics. They condition O1/O2 but do not change either outcome or its probability.

## Corrections

No discrepancy was adopted:

- The model’s diluted count already incorporates the August placement and dilutive securities. The approximately 2.4 billion ADS used by the March outside report is stale.
- The model’s removal of excess-asset income is consistent with adding those assets separately to equity value.
- Funding pressure, margin recovery, partnership adoption, quick-commerce economics and the 20 GW build were already assigned to observable outcome gates.
- No new primary evidence available by November 9 changes the partition, representative operating paths or probabilities.
- No reverse DCF was used, and no outside price target or market quote entered the valuation.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | **MarketScreener aggregator:** date-rebased GAAP consensus is above O2 by RMB23,711m in P1 and RMB59,964m in P2. The model excludes income on separately valued assets; the gap decomposition below shows that basis explicitly. Consensus provides no owner-cash or terminal schedule. | Unresolved | No | O1–O5 and weighted value cannot be computed from revenue and net income alone; D&A, capex, WC, financing and terminal inputs are missing. |
| **C2** | Outside discrepancy | **UOB Kay Hian direct sell-side:** estimates approximately 20% infrastructure IRR, two-to-three-year payback and a structural funding gap. Primary evidence confirms RMB67,678m June capex and the HK$80bn equity placement, but not cohort IRR or an absence of future equity issuance. Retain the existing O1/O2/O4 funding tests. | Partly confirmed | No | Cannot be computed: disclosed utilization, maintenance capex and contracted cohort receipts are insufficient. |
| **C3** | Outside discrepancy | **DBS direct sell-side and Nomura via trade press:** forecast faster cloud margins, narrowing quick-commerce and AI Labs losses, and near-term cloud-plus-applications breakeven. June primary evidence confirms improving cloud EBITA but also a RMB13,861m applications loss; September results are not available until November 19. | Unresolved | No | Cannot be computed until segment revenue, loss, capex and cash conversion are reported together. |
| **C4** | Outside discrepancy | **Morningstar independent analyst:** assigns a wide moat and forecasts about 40% on-demand-delivery share. Primary evidence establishes a marketplace network mechanism but not structural quick-commerce retention or protected cloud returns beyond P10. Keep the network moat outcome-dependent. | Rejected | No | Cannot be computed from the outside report: it supplies neither terminal RONIC nor an evidenced moat end date for cloud/AI capital. |
| **C5** | Outside discrepancy | **Mingyang/Fund self-published report:** uses approximately 2.4bn ADS. It predates the August placement; primary evidence confirms 710m new ordinary shares, equivalent to 88.75m ADS, while this run uses 2.515206bn diluted ADS. Keep the current count. | Rejected | No | Hypothetical estimate using 2.4bn ADS: O1 **+$9.69**, O2 **+$5.68**, O3 **+$5.72**, O4 **+$3.16**, O5 **$0.00**, weighted **+$5.95**. Not applied. |
| **C6** | Outside discrepancy | **Mingyang/Fund self-published report:** its DCF assumes 10 years, 11.5% WACC, 3.5% terminal growth and capex peaking near US$14bn in FY2026 before declining. Actual FY2026 capex was US$18.275bn and the following June quarter added US$9.975bn. Its operating and FCFF schedules are therefore stale and use a different cash-flow basis. | Rejected | No | No single effect is computable because the report simultaneously changes cash-flow basis and operating drivers. Isolated weighted convention effects appear in the Bridge table and are not applied. |
| **C7** | Outside discrepancy | **GuruFocus automated model:** reports a $41.35 earnings DCF using normalized EPS, 7.8% earnings growth, 11% discounting and a finite second ten-year 4% growth stage; it separately reports a $53.99 FCF result without a complete owner-cash bridge. This is not the policy’s common-equity owner-cash method. | Rejected | No | No single effect is computable because the starting cash flow and terminal structure differ. Isolated rate/g effects appear below and are not applied. |

## Consensus

RMB millions except EPS. EPS is shown as RMB/ADS with USD/ADS in parentheses.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| **P1 ending 2027-11-09** | MarketScreener GAAP consensus, date-rebased | 1,207,367 | 113,005 | RMB44.929 (**$6.730**) |
| P1 | Probability-weighted model | 1,091,644 | 77,622 | RMB30.861 (**$4.623**) |
| P1 | O2 Cloud Utility, highest probability | 1,117,764 | 89,294 | RMB35.502 (**$5.318**) |
| **P2 ending 2028-11-09** | MarketScreener GAAP consensus, date-rebased | 1,373,647 | 157,979 | RMB62.809 (**$9.408**) |
| P2 | Probability-weighted model | 1,140,117 | 88,072 | RMB35.016 (**$5.245**) |
| P2 | O2 Cloud Utility, highest probability | 1,173,304 | 98,015 | RMB38.969 (**$5.837**) |

## Gaps

Positive amounts mean consensus exceeds O2. Basis is the derived after-tax investment/equity-income proxy; scale is the revenue difference at O2’s net margin; margin is the exact remainder.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| **P1** | **+23,711** | **+24,880**; pre-tax proxy RMB32,312 | **+7,158** at 7.9887% O2 net margin | **(8,328)** |
| **P2** | **+59,964** | **+23,300**; pre-tax proxy RMB30,260 | **+16,736** at 8.3537% O2 net margin | **+19,927** |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| AI infrastructure utilization, IRR and funding duration | O1/O2/O4 | **Already weighed; return evidence under-argued.** Capex and placement are primary facts; 20% IRR is an outside estimate without cohort data. | Verified high returns would strengthen O1/O2 economics; repeated equity, debt or asset sales would move futures toward O4 under existing gates. |
| September cloud growth and Cloud-plus-AI-Labs breakeven | O1/O2/O4 | **Missing.** Nomura relay forecasts rapid growth and near-term breakeven; primary September results arrive November 19. | Verified breakeven with sustained capex would strengthen O1/O2 and reduce O4; continuing large losses would do the reverse. |
| Quick-commerce loss reduction and FY2029 profitability | O1/O2/O3/O4 | **Under-argued.** June filing reports improving unit economics but not separate loss, acquisition cost, repeat rate or return on fulfillment capital. | Verified profit and retention would raise operating margins inside O1/O2; withdrawal supports O3; prolonged subsidy losses support O4. |
| 20 GW build and proprietary silicon | O1/O2/O4 | **Already weighed.** Official roadmap confirms the 2032 target and commercial V900 deployment, but no capital, utilization or energy economics. | Efficient utilization supports O1/O2; financing dependence or low utilization supports O4. |
| UEFA, Brooklyn Nets and Dakar/Senegal cloud partnerships | O1/O2 | **Specific agreements absent from the earlier generic partnership row; economics missing.** Official releases confirm duration or deployment but not contract value. | Material minimum revenue, renewal or margin evidence would increase cloud distribution and retention assumptions; current disclosures do not. |
| Wide moat and 40% on-demand-delivery share | O1/O2/O3 | **Under-argued.** Morningstar forecast; no primary evidence of protected future share or retained-demand economics. | If durable retention and excess returns were demonstrated, it could support commerce margins and terminal returns; forecast share alone cannot. |
| CMC, compliance, VIE and remittance restrictions | O5; otherwise O2/O4 | **Already weighed.** No new qualifying claim-failure event was found. | A partition-rule claim trigger enters O5 first; lesser restrictions remain conditions in O2/O4. |
| September-quarter filing | All outcomes | **Missing by valuation date.** Alibaba scheduled release for November 19. | It will test capex, cloud acceleration, application losses, quick-commerce economics and the unreported June-to-November cash bridge. |

## Bridge

These are one-convention-at-a-time diagnostics from the corrected **$123.934219** weighted value. They are not model corrections or corroboration.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Mingyang/Fund PDF DCF, stated $215/ADS DCF | Equity hurdle 9.29% → 11.50%, holding cash flows and terminal cash fixed | **−$23.58**; diagnostic value $100.36 | — |
| Mingyang/Fund PDF DCF | Outcome-specific terminal growth → uniform 3.50%, holding P1–P10 and `r` fixed | **+$3.58**; diagnostic value $127.51 | — |
| Mingyang/Fund PDF DCF | Explicit horizon 10 years → 10 years | **$0.00** | — |
| Mingyang/Fund PDF DCF | 2.515206bn ADS → approximately 2.400bn ADS | **+$5.95**; diagnostic value $129.88 | Approximate outside count predates placement; diagnostic not applied. |
| Mingyang/Fund PDF DCF | Owner cash after net borrowing → unlevered FCFF | — | Full conversion cannot be reproduced without the outside debt, reinvestment and equity-bridge schedules. |
| Mingyang/Fund PDF DCF | Terminal RONIC and moat life | — | Neither is disclosed sufficiently to reproduce. |
| GuruFocus earnings DCF, stated $41.35/ADS | Equity hurdle 9.29% → 11.00%, holding model cash flows fixed | **−$19.43**; diagnostic value $104.51 | — |
| GuruFocus earnings DCF | Outcome-specific terminal growth → 4.00%, while retaining this model’s perpetuity convention | **+$7.25**; diagnostic value $131.19 | GuruFocus instead uses a finite second ten-year stage, so this isolates only the growth rate. |
| GuruFocus earnings DCF | Owner cash → normalized EPS; perpetuity → finite second stage | — | Starting earnings, reinvestment and terminal structures are incompatible; no full bridge is possible. |
| Morningstar HKD251 fair value | Current detailed rate, horizon, RONIC, moat fade and share count | — | Not disclosed in the accessible p. 24 summary; detailed current report unavailable. |
| Trefis dynamic valuation | Model inputs | — | Direct page did not render its current inputs, so indexed metadata was not used as evidence. |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | **AI Flywheel** | **20%** | **$201.83** |
| **O2** | **Cloud Utility** | **37%** | **$118.33** |
| **O3** | **Commerce Retrenchment** | **24%** | **$119.12** |
| **O4** | **Capital Spiral** | **17%** | **$65.88** |
| **O5** | **Claim Failure** | **2%** | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$123.93** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| — | — | **No adopted discrepancy; all probabilities unchanged** | **No values changed** |