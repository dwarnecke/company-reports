# HubSpot refutation

**Corrected fair value is $293.82 per diluted share as of December 19, 2026**, down from $300.10. The independent rebuild reproduced all eight original values to the cent before corrections. Two findings changed the result. The model’s opening customer count exceeded management’s Q4 indication, and the outcomes missed a path in which outside agents capture paid work while customers keep HubSpot as their CRM. The discount rate remains **9.60%**, diluted shares **51.424461M**, and excess assets **$1,303.128M**.

## Challenge

The pre-mortem considered two ways the valuation could be too low: HubSpot could capture a durable share of the labor budget through paid agents, or become the default platform for larger companies consolidating several applications. It could be too high if AI search raised acquisition costs, outside agents took paid work, or portable workflows let customers switch CRM altogether. Execution and trust failures could also compound through slower implementations, weaker renewals and reduced upfront cash collection. A separate valuation risk was that rising earnings would require more reinvestment than the historical cash-flow conversion suggested.

I tested B and A first because they contributed the most to the original weighted value. HubSpot lists $0.50 per resolved conversation and $1 per qualified prospecting lead. Salesforce’s acquisition of Fin establishes that customers can deploy a competing agent alongside an existing help desk. Salesforce’s 7.2B quarterly work units span multiple products and are distinct from paid resolutions. These sources support both the opportunity and the competition. They leave HubSpot’s paid conversion, repeat usage and loaded delivery cost unresolved. B’s $11.55B of period-20 paid AI revenue remains a conditional judgment. The evidence supports keeping the upside outcome and gives no reliable basis for a narrower volume estimate or a probability change. [HubSpot outcomes pricing][Agent] [Salesforce Fin acquisition][Fin] [Salesforce FY2027 Q3 release, company highlights][Salesforce]

**F1 changes the opening fiscal-year count from 317,000 to 316,204.** The September filing reported 311,704 customers. The modeled year-end count implied 5,296 Q4 additions, while the CFO expected fewer than the 5,000 level discussed on the call. I used **4,500** additions as a judgment and retained the $946M Q4 revenue guidance midpoint. The Q3 actual was $947.565M, so Q4 guidance implied a broadly flat sequential exit. Corrected weighted period-1 revenue is $4,155.1M, up 12.7% from the $3,686.301M FY2026 anchor. A grows 14.5% on improved acquisition and expansion. The company had yet to guide FY2027 revenue. Its comments on lower net new ARR and retention make that improvement an assumption to test. [HubSpot Q3 Form 10-Q, Business Overview][Q] [Q3 earnings call, CFO prepared remarks][Call] [Q3 earnings release, Business Outlook][Release]

**F2 adds I, Interface Displacement.** Customers retain the HubSpot record layer and configured workflows while doing more work in outside agents. Ordinary connector use comes with paid seats, and customers can bring their own agents through existing plan APIs. HubSpot expressly identifies reduced direct engagement, fewer upsells and difficulty monetizing third-party access as risks. Its counterevidence matters. Early connector users had 13 points higher gross revenue retention and upgraded paid seats at three times the rate of other users. Those cohort comparisons do not isolate the effect of connector use. I receives **0.05** from A because it accounts for a distinct way the installed suite can renew with lower monetization. D concerns acquiring new customers. E concerns losing the configured workflow and its switching friction. [HubSpot Q3 Form 10-Q, Risk Factors][Q] [HubSpot November 18 headless pricing][HeadPrice] [HubSpot December headless release][Headless] [Q3 earnings call, connector cohorts][Call]

**I operating path.** Core annual yield falls 2.5% in period 3 and 2.0% in period 4 as customers shift work to outside interfaces. Paid HubSpot usage stays modest. The model assumes $0.40 per billable equivalent and 600 equivalents per average paid logo by period 10. Customer retention and modest repricing of the remaining platform support recovery. HubSpot serves less of the compute-heavy work, while integration, support and selling costs persist. Period-5 and period-10 research-scale estimates for this new path are $6.0B and $8.3B. The rebuild gives $5.786B and $7.925B. Final growth is 4.71% and operating margin is 16.91%. M1 continues in the configured record layer, supporting \(R=13.5\%\) and a 20.37% terminal NOPAT reinvestment rate. **Resolved by FY2031** if renewals in connected accounts hold while paid seats, HubSpot-billed actions and revenue per account lag comparable direct-use cohorts. Evidence of broad CRM migration would instead meet E’s test. [HeadPrice] [Headless] [Q] [Call]

### Moat, capital and filing checks

- **M1 survives the test as an outcome-dependent moat.** The November pricing note lets work move across interfaces, and the EU Data Act lowers switching friction. HubSpot’s permissions, audit history and deployed processes still have to be recreated when an account leaves. D and I can therefore retain M1 while selling economics weaken. E loses M1 and retains its positive operating margin, with \(R=r\). The investor deck also clarifies the high-80s retention statistic. It weights fully canceled customers by opening ARR. It does not measure unweighted logo churn or capture all spend contraction. The forecast churn rates remain judgments. [HeadPrice] [Headless] [EU Data Act, Arts. 23–30][DataAct] [HubSpot Q3 investor deck, glossary][Deck]
- **Returns above \(r\) remain plausible and conditional.** To test the thin-book-capital explanation, I capitalized three years of expensed R&D, deducted straight-line amortization and applied the prior 25% tax convention. FY2024 recast operating profit and average capital were $257.2M and $1,285.2M, for **15.0%** ROIC. FY2025 was $300.5M on $1,668.7M, for **13.5%**. The recast is a check, since some R&D sustains existing revenue and the economic life is unobservable. It puts the 14.0% used in A–D and 13.5% in F, G and I in the range of company economics rather than relying on the original 55.8% trailing book return. The sector benchmark is 22.95% normalized over ten years. Each premium remains tied to configured accounts that carry the economics beyond the forecast. [HubSpot FY2022 and FY2025 Forms 10-K, operating statements][K22] [K] [Damodaran January 2026 U.S. sector ROIC][ROIC]
- **The cash and share bridge remains an estimate.** The underlying balance sheet, disclosed repurchase cash, guided cash flow, geographic cash disclosure and award count reconcile to the source documents. September financial cash and investments were $1,310.503M. The resulting date-of-value excess assets remain $1,303.128M. Unreported Q4 flows and the current vesting register remain uncertain. Halligan’s 310,000-unit contingent award becomes effective January 1, 2027. The issuer filing list through December 20 shows the December 17 compensation amendment as its latest current report. The post-valuation review found no material filing or announcement requiring a change. [Q, cover, balance sheet, Note 3 and liquidity][Q] [Release] [December 17 Form 8-K/A, Item 5.02][December8K] [HubSpot filing index][Filings]

### Outside views

The independently recorded findings preceded these comparisons. Each outside figure retains the horizon and accounting basis of its publisher.

| Outside view | Alignment and primary-source test |
|---|---|
| **RBC Capital Markets, July 26, $350.** Original sell-side research with disclosed inputs. | Uses 4.0x FY2027 sales of $4.269B and shows 52.6M shares outstanding. It is a sales-multiple target with no DCF rate or explicit terminal investment. Its upmarket and multi-Hub case fits C. Later HubSpot evidence supports consolidation but adds meaningful pricing and buying-cycle pressure. The earlier target supplies neither a new cause nor a reason to raise C’s weight. [RBC, *The DIY Tax*, HubSpot valuation and catalysts][RBC] [Call] [Q] |
| **Fundamentalytics, November 11, approximately $220–$370.** Automated DCF with a published headline method. | Starts with $182M of September TTM after-SBC firm cash flow, uses five high-growth years before fading to 2.5%, and discounts at 8.5%. The valuation section does not specify its diluted denominator. Our owner cash flows build capex, software, working capital and cash tax separately, and discount at 9.60%. The cash-flow families are comparable. Timing, terminal economics and rates account for much of the difference. [Fundamentalytics, HUBS valuation methodology][Fundamentalytics] [K] [Q] |
| **Aardvark Labs, November Q3 recap, $147 bear.** Self-published research with transparent scenario inputs. | Uses 9x FY2027 adjusted EPS of $16.31, with approximately 47.6M diluted shares in its framework. Holding the earnings numerator and multiple fixed and using this run’s shares gives $135.87. The multiple has no explicit discount rate or cash-flow horizon beyond the FY2027 anchor. Management’s filings support slow inbound demand and pilot ASP pressure. They leave a companywide installed-base repricing unverified. D and I cover the supported mechanisms. [Aardvark Labs, Q3 recap, valuation framework][Aardvark] [Q] [Call] |
| **Gabelli Dividend Growth Fund, June 30 shareholder letter.** First-hand portfolio-manager view. | Argues that the installed base can remain sticky and has value to a strategic buyer. The commentary gives no per-share target, cash-flow basis, share count, horizon or rate. The filings and product evidence support workflow stickiness. The issuer’s filing record supplies no verified bid to anchor a separate transaction outcome. [Gabelli Q2 shareholder commentary, HubSpot paragraph][Gabelli] [Q] [Filings] |
| **FrontierPicks, December 18 valuation snapshot.** Automated equity note with visible historical inputs. | The note’s roughly $842M September TTM cash figure is operating cash less PP&E. Subtracting reported cash software development gives $699.229M. Deducting expensed SBC as in the run’s cash diagnostic gives $195.483M. Its short-horizon call and point-in-time share measures do not provide a comparable DCF rate or diluted denominator. The existing model already includes both costs. [FrontierPicks, cash-flow table and thesis][Frontier] [K] [Q] |

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome that covers it |
|---|---|---|---|
| Paid agents capture labor budgets and generate more work as adoption spreads | AI contributes mainly to suite retention and modest cross-sell | Outcome pricing exists, and Fin’s acquisition and deployment show commercial demand alongside strong competition. [Agent] [Fin] | B |
| Growing companies replace several vendors with one suite | HubSpot mainly wins smaller accounts and incremental seats | Actual multi-tool replacements and Q3 management’s multi-Hub adoption data. [Marq] [Call] | C |
| External assistants become the main work surface while the CRM remains installed | Keeping the account preserves the economics of paid seats and native agents | HubSpot’s included connector access, plan APIs and warning about forgone upsell. [HeadPrice] [Q] | F2 → I |
| AI answers reduce qualified traffic, then higher selling cost slows net adds | Alternative channels restore the acquisition economics | Preregistered U.S. field experiment with 1,100 participants found AI search reduced publisher referrals. HubSpot separately disclosed discovery pressure. The study does not measure HubSpot lead conversion. [Search study, abstract and methods][SearchStudy] [Q] | D |
| Migration tools make full workflow cutovers inexpensive | Deployed workflows preserve captivity | Export, API and statutory switching mechanisms lower migration barriers. Evidence for routine transfer of complex permissions and automation remains limited. [HubSpot export documentation][Export] [DataAct] | E |
| Reorganization weakens implementation, then renewals and prepayments fall | The partner and pricing reset improves productivity during the handover | The October restructuring, partner eligibility changes and new leadership create overlapping execution demands. [Q] [Partner] [December8K] | F |
| Serious security or agent failure interrupts deployments and invites claims | Prior limited incidents predict future loss severity | HubSpot’s incident archive describes exposure and containment. A broad renewal shock remains a scenario. [Trust] [Q] | G |
| Workspace gatekeepers require new access routes and charge for capacity | Interface access and supplier costs stay broadly stable | Google’s February 2027 rules require approved access routes for external agents, with standard and scaled tiers. Available routes and the lack of a quantified HubSpot exposure favor a cost condition. [Google Workspace API tiers and rollout][Google] | F7, conditions B and I |
| Severe cumulative losses exhaust liquidity and leave creditors in control | Cash, optional buybacks and undrawn credit are enough to bridge distress | Collateral, acceleration and vendor obligations matter after cash is depleted. [Q] [Loan] | H |
| A strategic buyer pays for the installed base | HubSpot stays independent throughout | The fund letter makes the commercial case for a buyer. The filings establish no specific bid. [Gabelli] [Filings] | F12 |

## Findings

| ID | Type | Finding and source | Disposition | Signed effect per share on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | Opening logo count exceeded the CFO’s Q4 additions indication. Replace 5,296 implied additions with 4,500. [Q] [Call] | Confirmed | -$0.6886 |
| F2 | Assumption | The outcomes omitted displacement of seat and native-agent monetization while the configured record layer remains installed. Add I and move 0.05 from A. [Q] [HeadPrice] [Headless] | Confirmed | -$5.5950 |
| F3 | Assumption | The high-80s retention measure is ARR-weighted retention through full cancellations. Correct the metric interpretation and retain proxy churn assumptions. [Deck] | Confirmed | |
| F4 | Assumption | The paid-agent category exists. Public work-unit and connector metrics do not settle HubSpot’s billable intensity, unit costs or durable share. [Agent] [Fin] [Salesforce] | Partly confirmed | |
| F5 | Assumption | Reject the proposed removal of every premium over \(r\). The R&D-adjusted company check supports the order of magnitude, conditional on M1. [K22] [K] [ROIC] | Rejected | |
| F6 | Calculation error | The proposed independent-rebuild failure did not reproduce. Original values tied to the cent, and all corrected period-5 and period-10 sizes pass the 25% gate. [Q] [K] [Release] | Rejected | |
| F7 | Assumption | Google’s new access rules create friction. Available compliant routes and unmeasured HubSpot exposure do not establish a separate outage or cutoff. [Google] | Partly confirmed | |
| F8 | Outside discrepancy | RBC’s original $350 sell-side target uses FY2027 EV/sales. Its supported suite thesis fits C, with later Q3 disclosures tempering its demand assumptions. [RBC] [Call] | Partly confirmed | |
| F9 | Outside discrepancy | Fundamentalytics’ disclosed automated DCF uses an earlier TTM cash-flow starting point, 8.5% discounting and a five-year high-growth phase. The range supplies no independent correction to a driver. [Fundamentalytics] | Rejected | |
| F10 | Outside discrepancy | Aardvark’s transparent $147 adjusted-EPS bear case identifies acquisition and seat risks. Primary evidence supports D and I, with no subsequent evidence of broad installed-base repricing. [Aardvark] [Q] [Call] | Partly confirmed | |
| F11 | Outside discrepancy | FrontierPicks’ automated $842M cash measure leaves out cash software capex and expensed SBC. The model already deducts those costs. [Frontier] [K] [Q] | Confirmed | |
| F12 | Outside discrepancy | Gabelli’s original investor letter describes potential bidder appeal. Reject a separate sale outcome on the available issuer evidence. [Gabelli] [Filings] | Rejected | |

## Workings

I rebuilt fiscal subscription revenue from average logos, core yield and billable action volumes, with separate services revenue and delivery costs. I derived investment independently from the change in operating assets less operating liabilities, then checked it against PP&E less D&A plus working capital and other reinvestment. The owner cash flow is after SBC, cash taxes and the facility cost. Existing debt and new borrowing are zero in the going-concern cases. The 12-day Q4 2026 stub and December anniversary convention are unchanged. December 19 remains the valuation date. [Q] [K] [Release]

| Outcome | Modeled value | Independently recomputed value after corrections |
|---|---:|---:|
| A. Suite Renewal | $297.24 | $296.56 |
| B. Agent Monetization | $614.52 | $613.04 |
| C. Vendor Consolidation | $366.48 | $365.63 |
| D. Inbound Erosion | $135.64 | $135.37 |
| E. Workflow Commoditization | $60.32 | $60.23 |
| F. Execution Fracture | $139.28 | $138.99 |
| G. Trust Break | $79.31 | $79.17 |
| H. Creditor Restructuring | $0.00 | $0.00 |
| I. Interface Displacement | — | $184.66 |

H independently yields $710M in realizable assets less $1,015M of priority claims in period 5. The unfloored present value is **-$3.75 per share**. The zero equity floor applies.

| ID | P1 revenue | P5 revenue | P10 revenue | P5 / P10 variance from research scale | PV explicit CF | PV terminal value | PV finite tax benefits after forecast |
|---|---:|---:|---:|---|---:|---:|---:|
| A | 4,222 | 7,204 | 10,569 | +7.5% / +2.6% | 5,533.2 | 8,414.2 | 0.0 |
| B | 4,306 | 9,274 | 18,847 | +3.0% / +10.9% | 17,571.8 | 12,650.6 | 0.0 |
| C | 4,310 | 8,126 | 12,682 | +0.3% / -9.4% | 6,378.1 | 11,120.9 | 0.0 |
| D | 4,123 | 5,668 | 7,357 | +6.9% / +5.1% | 2,375.5 | 3,282.6 | 0.0 |
| E | 4,001 | 3,425 | 3,746 | -2.1% / -6.4% | 601.7 | 1,165.2 | 27.4 |
| F | 4,038 | 5,084 | 7,609 | +8.2% / +10.3% | 1,862.8 | 3,981.4 | 0.0 |
| G | 4,170 | 3,716 | 5,478 | -2.2% / -0.4% | 624.7 | 2,125.8 | 17.6 |
| I | 4,180 | 5,786 | 7,925 | -3.6% / -4.5% against new anchors | 3,266.2 | 4,926.9 | 0.0 |

### Corrected schedules

USD millions, except logos in thousands and margins in percent. Revenue splits are **core/AI/services**. Costs are **COGS/R&D/sales and marketing/G&A**. SBC is included in those costs. Investment is **PP&E/D&A/working capital/other/net**. Balance sheet is **operating assets/liabilities/equity**. Periods end each December 19. A–G reflect F1 and I reflects F2. All 90 annual cash-flow and balance-sheet identities reconcile before rounding.

#### A. Suite Renewal

| P | Logos | Revenue | Costs | SBC/event | EBIT/margin | Tax/NI | Investment | Owner CF | Balance sheet |
|---:|---:|---|---|---|---|---|---|---:|---|
| 1 | 348 | 4106/40/77 | 726/984/1744/385 | 558/0 | 383/9.1% | 31/350 | 78/222/-24/264/96 | 255 | 2625/2242/383 |
| 2 | 384 | 4676/72/85 | 827/1095/1942/421 | 605/0 | 547/11.3% | 45/502 | 86/263/-77/291/37 | 465 | 2965/2545/420 |
| 3 | 423 | 5334/135/93 | 950/1225/2171/462 | 657/0 | 754/13.6% | 62/690 | 95/301/-92/323/25 | 666 | 3350/2906/444 |
| 4 | 461 | 6057/218/100 | 1085/1356/2440/514 | 712/0 | 980/15.4% | 119/860 | 105/337/-112/352/8 | 853 | 3755/3303/452 |
| 5 | 498 | 6802/295/107 | 1218/1478/2703/562 | 758/0 | 1242/17.2% | 216/1025 | 115/374/-116/378/4 | 1021 | 4157/3701/456 |
| 6 | 533 | 7541/373/113 | 1354/1591/2958/611 | 814/0 | 1513/18.8% | 347/1165 | 124/408/-103/444/58 | 1107 | 4590/4077/513 |
| 7 | 564 | 8234/453/119 | 1483/1684/3187/652 | 861/0 | 1800/20.4% | 413/1386 | 132/439/-97/521/118 | 1268 | 5051/4419/631 |
| 8 | 593 | 8864/519/123 | 1595/1751/3376/685 | 895/0 | 2098/22.1% | 482/1616 | 138/465/-86/609/196 | 1419 | 5542/4714/828 |
| 9 | 616 | 9405/567/127 | 1704/1839/3624/732 | 944/0 | 2200/21.8% | 505/1694 | 144/488/-65/683/274 | 1421 | 6066/4964/1102 |
| 10 | 636 | 9840/600/130 | 1792/1903/3835/771 | 983/0 | 2267/21.5% | 520/1746 | 148/512/-48/755/343 | 1403 | 6595/5150/1445 |

#### B. Agent Monetization

| P | Logos | Revenue | Costs | SBC/event | EBIT/margin | Tax/NI | Investment | Owner CF | Balance sheet |
|---:|---:|---|---|---|---|---|---|---:|---|
| 1 | 351 | 4129/88/89 | 759/1021/1767/392 | 578/0 | 368/8.5% | 30/337 | 84/227/-5/291/142 | 195 | 2695/2265/429 |
| 2 | 397 | 4776/220/102 | 899/1191/2019/442 | 651/0 | 548/10.7% | 45/502 | 103/284/-69/349/100 | 402 | 3164/2634/529 |
| 3 | 452 | 5615/479/117 | 1106/1429/2369/510 | 753/0 | 797/12.8% | 66/730 | 130/348/-96/432/118 | 612 | 3799/3151/647 |
| 4 | 515 | 6625/881/132 | 1377/1712/2825/600 | 876/0 | 1123/14.7% | 138/985 | 160/424/-122/514/128 | 856 | 4580/3804/776 |
| 5 | 582 | 7744/1383/147 | 1690/2023/3323/696 | 1003/0 | 1542/16.6% | 303/1238 | 195/511/-129/603/157 | 1081 | 5466/4533/933 |
| 6 | 652 | 8948/1986/164 | 2058/2387/3930/822 | 1180/0 | 1900/17.1% | 436/1463 | 229/610/-164/709/165 | 1298 | 6462/5364/1098 |
| 7 | 718 | 10152/2682/177 | 2452/2759/4555/952 | 1360/0 | 2292/17.6% | 526/1765 | 264/720/-166/818/196 | 1569 | 7512/6218/1294 |
| 8 | 782 | 11341/3388/192 | 2845/3120/5164/1078 | 1533/0 | 2713/18.2% | 623/2090 | 298/836/-159/922/225 | 1865 | 8568/7049/1519 |
| 9 | 845 | 12528/4163/205 | 3257/3482/5781/1205 | 1706/0 | 3171/18.8% | 728/2442 | 331/956/-158/1025/243 | 2199 | 9653/7890/1763 |
| 10 | 904 | 13673/4957/218 | 3667/3828/6373/1327 | 1870/0 | 3653/19.4% | 838/2813 | 363/1076/-148/1124/262 | 2551 | 10723/8699/2025 |
| 11 | 963 | 14803/5714/231 | 4063/4151/6932/1442 | 2022/0 | 4159/20.0% | 955/3204 | 393/1194/-137/1215/276 | 2928 | 11763/9462/2301 |
| 12 | 1020 | 15934/6469/243 | 4457/4463/7476/1553 | 2167/0 | 4697/20.7% | 1078/3618 | 421/1309/-132/1301/281 | 3337 | 12816/10234/2582 |
| 13 | 1076 | 17054/7209/256 | 4843/4759/7996/1659 | 2302/0 | 5262/21.5% | 1208/4053 | 447/1419/-173/1382/238 | 3815 | 13872/11052/2819 |
| 14 | 1130 | 18149/7920/267 | 5216/5033/8484/1757 | 2426/0 | 5847/22.2% | 1342/4504 | 471/1524/-169/1457/235 | 4269 | 14895/11841/3054 |
| 15 | 1181 | 19204/8588/278 | 5567/5280/8930/1847 | 2536/0 | 6446/23.0% | 1480/4965 | 492/1622/-162/1522/230 | 4735 | 15872/12588/3284 |
| 16 | 1228 | 20203/9254/287 | 5909/5506/9344/1930 | 2635/0 | 7056/23.7% | 1620/5436 | 511/1713/-158/1750/391 | 5045 | 16979/13305/3674 |
| 17 | 1274 | 21151/9863/297 | 6225/5702/9711/2002 | 2719/0 | 7671/24.5% | 1761/5909 | 527/1795/-150/2010/592 | 5317 | 18236/13970/4267 |
| 18 | 1317 | 22058/10473/306 | 6535/5881/10052/2070 | 2793/0 | 8299/25.3% | 1905/6393 | 542/1869/-147/2308/834 | 5559 | 19713/14612/5100 |
| 19 | 1358 | 22913/11017/315 | 6859/6146/10628/2174 | 2911/0 | 8437/24.6% | 1937/6499 | 556/1936/-110/2555/1066 | 5433 | 21371/15205/6166 |
| 20 | 1396 | 23710/11549/322 | 7176/6404/11203/2277 | 3024/0 | 8522/24.0% | 1957/6565 | 569/1996/-102/2818/1290 | 5275 | 23218/15763/7456 |

#### C. Vendor Consolidation

| P | Logos | Revenue | Costs | SBC/event | EBIT/margin | Tax/NI | Investment | Owner CF | Balance sheet |
|---:|---:|---|---|---|---|---|---|---:|---|
| 1 | 351 | 4175/40/95 | 768/1017/1802/393 | 570/0 | 330/7.7% | 27/302 | 84/226/-5/293/146 | 156 | 2721/2289/433 |
| 2 | 393 | 4892/66/107 | 891/1168/2053/441 | 634/0 | 511/10.1% | 42/468 | 96/277/-95/338/62 | 406 | 3188/2693/495 |
| 3 | 440 | 5752/115/119 | 1040/1348/2349/497 | 708/0 | 752/12.6% | 62/689 | 111/329/-117/392/57 | 632 | 3739/3187/552 |
| 4 | 489 | 6708/183/130 | 1206/1525/2671/559 | 784/0 | 1061/15.1% | 126/934 | 126/383/-133/441/51 | 883 | 4326/3722/603 |
| 5 | 538 | 7725/259/142 | 1379/1700/2993/618 | 855/0 | 1435/17.7% | 260/1175 | 142/438/-143/488/49 | 1126 | 4941/4289/652 |
| 6 | 586 | 8774/318/153 | 1540/1857/3324/682 | 926/0 | 1841/19.9% | 423/1418 | 156/492/-162/572/74 | 1344 | 5578/4852/726 |
| 7 | 632 | 9799/381/163 | 1692/1992/3630/739 | 984/0 | 2291/22.2% | 526/1764 | 167/539/-165/680/144 | 1621 | 6267/5397/869 |
| 8 | 670 | 10719/434/169 | 1816/2086/3875/782 | 1021/0 | 2763/24.4% | 634/2128 | 175/578/-155/807/250 | 1878 | 6994/5875/1119 |
| 9 | 701 | 11457/478/175 | 1956/2234/4165/841 | 1090/0 | 2913/24.1% | 669/2243 | 185/613/-84/880/368 | 1876 | 7712/6226/1487 |
| 10 | 723 | 11993/511/178 | 2065/2346/4387/888 | 1141/0 | 2996/23.6% | 688/2308 | 190/649/-54/966/453 | 1854 | 8399/6459/1940 |

#### D. Inbound Erosion

| P | Logos | Revenue | Costs | SBC/event | EBIT/margin | Tax/NI | Investment | Owner CF | Balance sheet |
|---:|---:|---|---|---|---|---|---|---:|---|
| 1 | 342 | 4018/33/72 | 720/961/1779/388 | 553/0 | 275/6.7% | 23/251 | 74/219/17/248/121 | 131 | 2576/2169/407 |
| 2 | 365 | 4385/46/76 | 786/1022/1969/417 | 589/0 | 314/7.0% | 26/287 | 78/252/-23/257/60 | 227 | 2803/2335/467 |
| 3 | 389 | 4743/64/81 | 852/1076/2159/445 | 621/0 | 355/7.3% | 29/325 | 81/275/-19/262/49 | 276 | 3011/2494/516 |
| 4 | 413 | 5105/84/85 | 916/1130/2326/470 | 644/0 | 433/8.2% | 36/396 | 84/293/-21/269/39 | 357 | 3206/2651/555 |
| 5 | 436 | 5469/110/89 | 981/1180/2494/493 | 664/0 | 519/9.2% | 49/469 | 88/308/-18/273/35 | 434 | 3394/2804/590 |
| 6 | 458 | 5820/133/93 | 1049/1228/2631/520 | 688/0 | 618/10.2% | 77/540 | 90/319/-30/292/32 | 508 | 3578/2956/622 |
| 7 | 478 | 6158/149/97 | 1111/1269/2755/545 | 707/0 | 725/11.3% | 90/634 | 91/328/-27/315/52 | 582 | 3766/3092/674 |
| 8 | 498 | 6479/165/100 | 1170/1303/2867/567 | 722/0 | 837/12.4% | 188/648 | 91/333/-24/345/79 | 568 | 3969/3216/753 |
| 9 | 515 | 6776/182/103 | 1229/1353/3018/597 | 756/0 | 864/12.2% | 198/665 | 94/339/-16/370/109 | 556 | 4196/3333/862 |
| 10 | 530 | 7053/198/106 | 1285/1398/3163/625 | 787/0 | 885/12.0% | 203/681 | 96/346/-13/397/134 | 547 | 4434/3438/996 |

#### E. Workflow Commoditization

| P | Logos | Revenue | Costs | SBC/event | EBIT/margin | Tax/NI | Investment | Owner CF | Balance sheet |
|---:|---:|---|---|---|---|---|---|---:|---|
| 1 | 332 | 3909/32/60 | 718/940/1738/388 | 548/0 | 216/5.4% | 18/198 | 66/213/44/220/117 | 81 | 2496/2093/404 |
| 2 | 332 | 3898/40/59 | 766/930/1787/401 | 538/0 | 113/2.8% | 15/97 | 63/231/75/206/112 | -15 | 2525/2009/516 |
| 3 | 319 | 3674/39/57 | 769/867/1733/392 | 498/20 | -10/-0.3% | 13/-25 | 57/234/92/181/96 | -121 | 2431/1819/612 |
| 4 | 309 | 3439/38/56 | 714/784/1610/361 | 443/35 | 30/0.8% | 13/16 | 49/225/40/158/22 | -6 | 2297/1663/634 |
| 5 | 306 | 3332/37/56 | 683/731/1545/343 | 405/0 | 123/3.6% | 13/109 | 43/211/29/142/3 | 106 | 2209/1571/637 |
| 6 | 308 | 3320/37/56 | 672/697/1516/336 | 386/0 | 192/5.6% | 16/175 | 42/197/0/147/-8 | 183 | 2175/1546/629 |
| 7 | 312 | 3372/37/56 | 672/677/1515/335 | 375/0 | 266/7.7% | 22/244 | 41/186/-4/161/12 | 232 | 2190/1548/641 |
| 8 | 316 | 3452/38/56 | 677/661/1526/337 | 366/0 | 346/9.8% | 28/317 | 41/177/-6/182/39 | 278 | 2244/1564/680 |
| 9 | 322 | 3546/38/57 | 694/681/1569/346 | 373/0 | 351/9.6% | 29/322 | 42/171/1/190/62 | 260 | 2332/1590/742 |
| 10 | 327 | 3649/39/58 | 713/704/1618/356 | 382/0 | 355/9.5% | 39/315 | 43/169/1/204/78 | 237 | 2440/1619/821 |

#### F. Execution Fracture

| P | Logos | Revenue | Costs | SBC/event | EBIT/margin | Tax/NI | Investment | Owner CF | Balance sheet |
|---:|---:|---|---|---|---|---|---|---:|---|
| 1 | 330 | 3937/32/69 | 727/969/1755/395 | 550/45 | 147/3.7% | 16/131 | 73/218/55/245/155 | -24 | 2554/2112/442 |
| 2 | 337 | 4082/37/70 | 776/1001/1852/415 | 568/45 | 100/2.4% | 16/83 | 72/248/40/244/108 | -25 | 2687/2137/550 |
| 3 | 347 | 4226/48/73 | 831/1035/1955/435 | 587/20 | 71/1.6% | 16/54 | 72/266/43/242/91 | -37 | 2803/2162/641 |
| 4 | 366 | 4491/71/77 | 867/1059/2047/446 | 592/0 | 219/4.7% | 19/199 | 74/279/-55/248/-11 | 211 | 2931/2301/630 |
| 5 | 392 | 4902/101/81 | 927/1110/2198/468 | 611/0 | 381/7.5% | 31/349 | 79/291/-74/260/-25 | 374 | 3120/2516/605 |
| 6 | 423 | 5406/141/88 | 1015/1196/2376/500 | 647/0 | 548/9.7% | 45/502 | 85/304/-78/296/-1 | 503 | 3384/2781/603 |
| 7 | 455 | 5953/179/93 | 1106/1283/2558/532 | 682/0 | 746/12.0% | 81/664 | 90/319/-87/345/30 | 634 | 3697/3064/633 |
| 8 | 485 | 6485/215/98 | 1189/1361/2721/558 | 708/0 | 969/14.2% | 121/847 | 95/333/-90/407/79 | 768 | 4050/3337/712 |
| 9 | 508 | 6923/242/101 | 1271/1439/2924/596 | 749/0 | 1036/14.3% | 231/804 | 100/347/-40/423/135 | 669 | 4383/3536/847 |
| 10 | 524 | 7250/257/102 | 1329/1492/3081/624 | 776/0 | 1083/14.2% | 249/834 | 103/363/-25/456/170 | 664 | 4687/3670/1017 |

#### G. Trust Break

| P | Logos | Revenue | Costs | SBC/event | EBIT/margin | Tax/NI | Investment | Owner CF | Balance sheet |
|---:|---:|---|---|---|---|---|---|---:|---|
| 1 | 345 | 4060/39/70 | 722/972/1735/384 | 555/0 | 356/8.5% | 29/326 | 77/221/-9/259/105 | 221 | 2598/2206/392 |
| 2 | 300 | 3750/12/55 | 707/911/1660/406 | 521/200 | -68/-1.8% | 13/-82 | 75/252/167/233/223 | -305 | 2516/1902/615 |
| 3 | 288 | 3355/13/62 | 703/839/1558/416 | 480/70 | -158/-4.6% | 12/-171 | 72/262/146/206/162 | -332 | 2380/1603/777 |
| 4 | 296 | 3387/20/64 | 687/825/1554/408 | 461/20 | -24/-0.7% | 12/-37 | 68/262/-40/199/-36 | -1 | 2383/1642/741 |
| 5 | 311 | 3622/30/64 | 702/856/1636/420 | 465/0 | 102/2.7% | 14/87 | 67/260/-58/203/-49 | 135 | 2472/1779/692 |
| 6 | 333 | 3953/54/69 | 763/914/1741/446 | 490/0 | 212/5.2% | 17/194 | 69/261/-50/225/-17 | 211 | 2623/1948/675 |
| 7 | 356 | 4343/78/73 | 833/981/1860/475 | 518/0 | 346/7.7% | 28/317 | 72/266/-59/256/3 | 313 | 2822/2143/678 |
| 8 | 378 | 4719/102/76 | 896/1039/1961/500 | 539/0 | 501/10.2% | 41/459 | 73/273/-61/296/35 | 424 | 3044/2330/713 |
| 9 | 396 | 5026/127/78 | 963/1099/2092/531 | 570/0 | 546/10.4% | 46/499 | 77/281/-27/300/70 | 429 | 3256/2472/784 |
| 10 | 407 | 5248/152/79 | 1015/1140/2191/553 | 592/0 | 579/10.6% | 71/507 | 79/288/-18/318/91 | 416 | 3446/2571/875 |

#### I. Interface Displacement

| P | Logos | Revenue | Costs | SBC/event | EBIT/margin | Tax/NI | Investment | Owner CF | Balance sheet |
|---:|---:|---|---|---|---|---|---|---:|---|
| 1 | 347 | 4073/33/74 | 719/974/1735/381 | 557/0 | 371/8.9% | 30/340 | 75/220/-7/259/107 | 233 | 2605/2211/394 |
| 2 | 382 | 4525/42/81 | 817/1079/1940/416 | 600/0 | 396/8.5% | 33/363 | 81/258/-41/278/60 | 302 | 2879/2425/454 |
| 3 | 419 | 4854/49/89 | 899/1153/2096/440 | 625/0 | 404/8.1% | 33/370 | 85/288/-23/289/63 | 307 | 3085/2568/517 |
| 4 | 456 | 5198/57/96 | 948/1200/2198/463 | 635/0 | 542/10.1% | 45/496 | 87/310/-33/292/36 | 460 | 3267/2714/554 |
| 5 | 490 | 5618/66/102 | 1004/1257/2322/492 | 649/0 | 711/12.3% | 86/624 | 90/325/-41/297/21 | 603 | 3467/2892/574 |
| 6 | 520 | 6062/78/107 | 1063/1324/2475/523 | 676/0 | 863/13.8% | 111/752 | 94/339/-50/330/36 | 716 | 3702/3092/610 |
| 7 | 548 | 6501/96/112 | 1120/1385/2624/553 | 699/0 | 1026/15.3% | 232/793 | 97/351/-49/372/69 | 724 | 3966/3286/680 |
| 8 | 573 | 6923/114/116 | 1172/1439/2762/580 | 716/0 | 1200/16.8% | 275/924 | 100/361/-47/423/115 | 808 | 4264/3468/795 |
| 9 | 596 | 7316/133/120 | 1237/1518/2929/609 | 750/0 | 1276/16.9% | 293/982 | 104/372/-35/467/165 | 817 | 4598/3637/960 |
| 10 | 615 | 7657/145/123 | 1291/1585/3075/634 | 777/0 | 1340/16.9% | 308/1032 | 107/384/-27/514/210 | 821 | 4945/3775/1171 |

| ID | Terminal NOPAT | Terminal net income | Terminal net investment | Terminal owner CF | Terminal value |
|---|---:|---:|---:|---:|---:|
| A | 1,794.7 | 1,794.0 | 352.5 | 1,441.5 | 21,043.6 |
| B | 6,746.0 | 6,745.3 | 1,325.1 | 5,420.2 | 79,126.4 |
| C | 2,371.8 | 2,371.1 | 465.9 | 1,905.2 | 27,812.9 |
| D | 700.7 | 700.0 | 137.6 | 562.4 | 8,209.7 |
| E | 280.8 | 280.1 | 80.4 | 199.6 | 2,914.2 |
| F | 857.5 | 856.7 | 174.7 | 682.1 | 9,957.4 |
| G | 458.2 | 457.5 | 93.3 | 364.2 | 5,316.4 |
| I | 1,060.9 | 1,060.1 | 216.1 | 844.0 | 12,321.8 |

## Consensus

MarketScreener’s annual income-statement consensus gives FY2027/FY2028 sales of $4,093M/$4,529M and net income of $343.1M/$503.5M. I rebased each year by adding the preceding Q4’s last 12 days and subtracting its own last 12 days, using the published Q4 estimates for FY2026 and FY2027. The missing FY2028 Q4 estimate uses 26% of its annual estimate. I then divided each net-income result by 51.424461M diluted shares. Annual and quarterly consensus samples can differ. This is a diagnostic from the vendor’s net-income series. The separate adjusted EPS series of $16.72 and $19.50 uses a different earnings basis. [MarketScreener, projected annual and quarterly income statements][Consensus] [QDD Research, December 18 consensus snapshot][QDD]

| Period | Series | Revenue, USD M | Net income, USD M | EPS |
|---:|---|---:|---:|---:|
| 1 | Rebased consensus | 4,078.9 | 337.1 | $6.56 |
| 1 | Weighted corrected model | 4,155.1 | 296.7 | $5.77 |
| 1 | Most likely outcome A | 4,222.2 | 350.4 | $6.81 |
| 2 | Rebased consensus | 4,513.0 | 499.1 | $9.70 |
| 2 | Weighted corrected model | 4,646.0 | 369.4 | $7.18 |
| 2 | Most likely outcome A | 4,832.5 | 501.6 | $9.75 |

The weighted model has higher sales and lower earnings. The cost of selling, supporting and restructuring the platform in weaker cases produces that combination. E and F already have weak earnings in period 2, and G turns loss-making. The model also excludes income on assets valued separately. A’s period-2 net income is near the consensus despite higher revenue, reflecting its cost assumptions. None of these diagnostics changed a forecast or probability.

## Sensitivities

USD per share. The first peak periods for A, B, C, D, E, F, G and I are 8, 18, 8, 8, 8, 9, 10 and 10. The peak test holds that period’s margin, capex, D&A and working-capital ratios through the last period.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | $349.06 | $257.63 | $296.56 | $301.80 |
| B | $753.18 | $511.09 | $613.04 | $628.02 |
| C | $434.45 | $314.70 | $365.63 | $373.47 |
| D | $156.03 | $120.01 | $135.37 | $137.62 |
| E | $66.20 | $55.48 | $60.23 | $61.03 |
| F | $163.50 | $120.88 | $138.99 | $139.16 |
| G | $92.07 | $69.68 | $79.17 | $79.17 |
| H | $0.00 | $0.00 | $0.00 | — |
| I | $215.37 | $161.89 | $184.66 | $184.66 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | A | 0.35 → 0.35 | $297.24 → $296.56 |
| F1 | B | 0.20 → 0.20 | $614.52 → $613.04 |
| F1 | C | 0.10 → 0.10 | $366.48 → $365.63 |
| F1 | D | 0.15 → 0.15 | $135.64 → $135.37 |
| F1 | E | 0.10 → 0.10 | $60.32 → $60.23 |
| F1 | F | 0.05 → 0.05 | $139.28 → $138.99 |
| F1 | G | 0.04 → 0.04 | $79.31 → $79.17 |
| F2 | A | 0.35 → 0.30 | $296.56 → $296.56 |
| F2 | I | 0.00 → 0.05 | New → $184.66 |

Sources were retrieved December 19–20, 2026, America/Chicago.

[Q]: https://www.sec.gov/Archives/edgar/data/1404655/000119312526447363/hubs-20260930.htm
[K]: https://www.sec.gov/Archives/edgar/data/1404655/000119312526046646/hubs-20251231.htm
[K22]: https://www.sec.gov/Archives/edgar/data/1404655/000095017023003077/hubs-20221231.htm
[Release]: https://www.sec.gov/Archives/edgar/data/1404655/000119312526447249/hubs-ex99_1.htm
[Call]: https://hubspot.gcs-web.com/static-files/29c2f046-2284-4440-a56c-157bb935a34b
[Deck]: https://hubspot.gcs-web.com/static-files/f5cb200c-96b3-422e-afa4-d973eca4f506
[HeadPrice]: https://www.hubspot.com/company-news/pricing-headless
[Headless]: https://www.hubspot.com/company-news/headless-vision
[Agent]: https://www.hubspot.com/company-news/hubspots-customer-agent-and-prospecting-agent-now-you-pay-when-the-task-is-complete
[Fin]: https://www.salesforce.com/news/press-releases/2026/09/10/salesforce-completes-acquisition-of-fin/
[Salesforce]: https://investor.salesforce.com/news/news-details/2026/Salesforce-Delivers-Record-Third-Quarter-Fiscal-2027-Results/
[Marq]: https://www.hubspot.com/case-studies/marq
[SearchStudy]: https://arxiv.org/abs/2608.18352
[Export]: https://knowledge.hubspot.com/account-management/export-your-content-and-data
[DataAct]: https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A32023R2854
[Trust]: https://trust.hubspot.com/?LanguageId=1
[Partner]: https://www.hubspot.com/2026-entry-and-tiers-policy-for-hubspot-solutions-partners
[Google]: https://developers.google.com/workspace/guides/quota-usage-tiers
[Loan]: https://www.sec.gov/Archives/edgar/data/1404655/000119312526212122/hubs-ex10_2.htm
[ROIC]: https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html
[December8K]: https://www.sec.gov/Archives/edgar/data/1404655/000119312526500224/hubs-20261112.htm
[Filings]: https://hubspot.gcs-web.com/financials/sec-filings
[RBC]: https://wealthwise.rbc.com/docs/6923fbda-86d3-4773-8bed-fa4f40571108.pdf#page=42
[Fundamentalytics]: https://fundamentalytics.com/stocks/hubs/
[Aardvark]: https://research.aardvarklabs.co/research/hubs/earnings/2026-q3/hubs-2026-q3-recap
[Gabelli]: https://alpha-file.com/content/31066
[Frontier]: https://frontierpicks.com/dossiers/HUBS/
[Consensus]: https://uk.marketscreener.com/quote/stock/HUBSPOT-INC-45166580/finances/
[QDD]: https://www.qddresearch.com/us/hubs/

## Outcome table

**Weighted fair value is $293.82 per share.** The printed probabilities sum to 1.00. Multiplying the printed values by those probabilities gives $293.8168 before rounding. The change log, schedules, table and JSON reconcile.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Suite Renewal | 0.30 | $296.56 |
| B | Agent Monetization | 0.20 | $613.04 |
| C | Vendor Consolidation | 0.10 | $365.63 |
| D | Inbound Erosion | 0.15 | $135.37 |
| E | Workflow Commoditization | 0.10 | $60.23 |
| F | Execution Fracture | 0.05 | $138.99 |
| G | Trust Break | 0.04 | $79.17 |
| H | Creditor Restructuring | 0.01 | $0.00 |
| I | Interface Displacement | 0.05 | $184.66 |

```json
[
  {"name": "Suite Renewal", "probability": 0.30, "fair_value": 296.56},
  {"name": "Agent Monetization", "probability": 0.20, "fair_value": 613.04},
  {"name": "Vendor Consolidation", "probability": 0.10, "fair_value": 365.63},
  {"name": "Inbound Erosion", "probability": 0.15, "fair_value": 135.37},
  {"name": "Workflow Commoditization", "probability": 0.10, "fair_value": 60.23},
  {"name": "Execution Fracture", "probability": 0.05, "fair_value": 138.99},
  {"name": "Trust Break", "probability": 0.04, "fair_value": 79.17},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00},
  {"name": "Interface Displacement", "probability": 0.05, "fair_value": 184.66}
]
```