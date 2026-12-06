# 04 Refute — lululemon athletica inc. (LULU)

**Corrected probability-weighted fair value is $116.85 per share, up $0.27 from $116.58.** The independent rebuild reproduced all four original base values. Two findings warranted changes. The model missed management’s regional revenue guidance, which changes the sales mix carried into A–C. A PowerShell variable collision also changed C’s forecast capex in the discount-rate sensitivities. The outcome definitions and probabilities survive both corrections.

The valuation and review cutoff is **November 30, 2026**. All external sources were retrieved on that date. I checked the issuer’s results calendar, SEC filings and subsequent-event leads. The latest filed quarter remained August 2, and Q3 results were scheduled for December 8. I found no later issuer results, share count or quantified legal or tariff recovery that superseded the inputs at the cutoff. [Lululemon, November 24 Q3 earnings announcement](https://corporate.lululemon.com/newsroom/press-releases/2026/11-24-2026-113020277) · [SEC EDGAR, Lululemon filings](https://www.sec.gov/edgar/browse/?CIK=1397187) · [Lululemon, Q2 FY2026 Form 10-Q, cover and Note 12](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm)

## Findings and checks

### R1 — C’s rate sensitivities changed explicit-period capex

The original valuation function assigns terminal return to `$R`, then reads `$r` when setting the base return used to determine period-10 capex. PowerShell treats those as the same variable name. In C, where terminal \(R=r\), the shocked rate therefore flowed into periods 6–10 capex. That contradicts the model’s stated sensitivity method of holding explicit operations fixed. I independently reproduced the published **$89.72 / $72.86** at \(r-100\) bp and \(r+100\) bp. Holding explicit capex fixed while still allowing C’s terminal \(R\) to move with the rate gives **$89.98 / $72.69** on the original sales mix. The base rate, base capex and base per-share value are unaffected by R1. [03-model-dcf.ps1, return and terminal capex logic](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261130T211020Z-ee21/workings/03-model-dcf.ps1:266) · [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261130T211020Z-ee21/workings/04-refute-recompute.ps1)

### R2 — Management gave regional guidance for Q3 and the full year

The model said there was no equivalent segment guidance. On September 3, CFO Meghan Frank guided to **3%–5% reported growth in both China Mainland and Rest of World in Q3**, with North America down in the mid-teens. For FY2026 she guided to **high-single-digit China growth, mid-single-digit Rest of World growth, and a low-double-digit North America decline**. The original allocation implied a Q3 China decline and only about **4%** full-year China growth. The error was in the model’s allocation assumption. Research’s reported history and weigh’s outcome definitions remain supported. [Lululemon, September 3 Q2 FY2026 earnings call, Meghan Frank’s Q3 and full-year outlook, transcript hosted by The Motley Fool](https://www.fool.com/earnings/call-transcripts/2026/09/09/lululemon-lulu-q2-2026-earnings-call-transcript/) · [Lululemon, September 3 Form 8-K, Exhibit 99.1, consolidated 2026 Outlook](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000126/lulu-20260802xex991.htm)

### Independent numerical audit

Treasury’s **November 30 10-year par yield of 4.93%** and Damodaran’s **November 1 adjusted-payout ERP of 4.41%** sum to exactly **0.0934** in decimal arithmetic. The probabilities **0.35 + 0.20 + 0.40 + 0.05** sum to **1.00**. The August issuer count of **105.594064 million common shares** plus **5.115961 million one-for-one exchangeables** and **0.021 million** of estimated incremental dilution reproduces **110.731025 million**. The dated dilution proxy has the same limitation identified in research. [U.S. Treasury, November 2026 Daily Treasury Par Yield Curve, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, NYU Stern, November 1 implied equity risk premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [Lululemon, Q2 FY2026 Form 10-Q, cover and Note 9](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm)

I rebuilt the common trailing baseline as FY2025 plus H1 FY2026 less H1 FY2025. Amounts are USD millions. The working-capital lines use the filed signed cash-flow movements and show investment as positive. [Lululemon, FY2025 Form 10-K, consolidated statements of operations and cash flows, pp. 45 and 47](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) · [Lululemon, Q2 FY2026 Form 10-Q, consolidated statements of operations and cash flows, pp. 4 and 7](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm)

| Baseline check | FY2025 | H1 FY2026 | H1 FY2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 11,102.600 | 4,887.234 | 4,895.879 | 11,093.955 |
| Gross profit | 6,284.132 | 2,800.696 | 2,860.328 | 6,224.500 |
| Operating income | 2,210.615 | 730.599 | 962.439 | 1,978.775 |
| Net income | 1,579.183 | 524.271 | 685.477 | 1,417.977 |
| D&A | 496.228 | 277.667 | 234.244 | 539.651 |
| Capex | 680.802 | 277.056 | 330.161 | 627.697 |
| Core working-capital investment | 87.146 | 91.890 | 286.530 | −107.494 |
| All operating asset and liability investment | 409.440 | 254.640 | 719.325 | −55.245 |
| SBC cash-flow adjustment | 62.203 | 50.275 | 21.247 | 91.231 |
| Net acquisitions, investing line | 0.000 | 0.000 | 0.000 | 0.000 |
| Other investing net outflow | 8.521 | 1.939 | 3.250 | 7.210 |
| Operating cash flow | 1,602.477 | 589.278 | 209.722 | 1,982.033 |

Removing the **$134.500 million** tariff refund gives trailing operating income of **$1,844.275 million** and a Q2 operating margin of **13.212%**. Removing the issuer’s **$0.86** after-tax benefit per Q2 diluted share from trailing net income gives approximately **$1,320.867 million**. That adjustment captures both the refund and associated interest. The realized cash is already in the August balance. [Lululemon, September 3 Form 8-K, Exhibit 99.1, refund footnote and Q2 operating statement](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000126/lulu-20260802xex991.htm)

The original group-level P1 bridge holds up. The first period contains **62 days of FY2026 and 303 days of FY2027**. Management’s September guidance reproduces **$2,305.000 million** of estimated Q3 sales and an implied **$3,232.766 million** for Q4, with **$1,793.216 million** of Q4 gross profit and **$642.751 million** of Q4 EBIT. The implied **19.88%** holiday operating margin is above Q2’s **13.212%** excluding the refund and Q3’s **6.5%** guidance. It is below FY2025 Q4’s **22.3%**. That sequence supports using a holiday stub rather than carrying the latest quarter’s margin through the year. The CFO’s **$680–700 million** FY2026 capex outlook superseded the earlier filing range of **$725–745 million**, and the model used the newer midpoint. [Lululemon, September 3 earnings call, Meghan Frank’s outlook](https://www.fool.com/earnings/call-transcripts/2026/09/09/lululemon-lulu-q2-2026-earnings-call-transcript/) · [Lululemon, FY2025 year-end earnings release, Q4 operating statement](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000019/lulu-20260201xex991.htm) · [Lululemon, FY2025 Form 10-K, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm)

The independent PowerShell run recomputed annual revenue, common income, reinvestment, owner cash flow, discounting and book balances from the inputs, then compared its results with the published schedules. All **60 annual schedule rows** matched within display rounding. The model’s zero new borrowing is consistent with **zero funded debt / $3,751.437 million invested capital**. Operating leases and the supplier-finance payable stay in operations, and SBC remains an expense in owner cash flow. Each annual operating balance sheet reconciled before rounding. The original P11 net investments were **$396.14 million, $414.17 million and $162.82 million** for A–C, calculated from \(g/R\) and NOPAT. D’s **$1,520.73 million** stress proceeds fell short of **$1,870.68 million** of claims and costs. Its unfloored **−$2.42 per share** discounts the period-3 residual at 9.34%, and common recovery floors at zero. [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261130T211020Z-ee21/workings/04-refute-recompute.ps1) · [Lululemon, Q2 FY2026 Form 10-Q, balance sheet and Notes 4–6](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm)

### Outcome, moat and economics tests

**The outcomes remain distinct.** A requires an Americas full-price recovery. B requires international repeat demand to fund attractive expansion while the Americas stays weaker. C covers continued operation with persistent discounting or lower store productivity. D requires the loss of ordinary funding. Under Armour’s ongoing operating restructuring illustrates how material cost reductions can occur within C. Allbirds’ transfer of operating assets illustrates the transaction mechanism in D, with substantially different scale and liquidity. Wilson’s governance agreement establishes board changes and a standstill. I found no disclosed bid or sale process that would warrant a separate change-of-control outcome. The reviewed evidence therefore supports retaining the original probability judgments. [Lululemon, Q2 FY2026 Form 10-Q, MD&A, Segment Results and Liquidity](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) · [Under Armour, Q2 FY2027 Form 10-Q, restructuring and liquidity disclosures](https://www.sec.gov/Archives/edgar/data/1336917/000133691726000163/ua-20260930.htm) · [Allbirds, June 2026 Form 8-K, Item 2.01](https://www.sec.gov/Archives/edgar/data/1653909/000162828026043145/bird-20260609.htm) · [Lululemon, May 27 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1397187/000121390026061531/ea0292191-8k_lululemon.htm)

**The moat judgment is conditional, especially in B.** Registered marks can be renewed and protect identity. The commercial barriers are the time needed to build local ambassador and customer relationships and the ability to protect particular fabric specifications. The filing confirms actual supplier collaboration and trade-secret or agreement-based protection, while its risk factors disclose competitive sourcing and the lack of long-term production commitments. L.E.K.’s survey found strong Lululemon appeal alongside rising competitor appeal. In China, the latest filed Lululemon quarter showed weak conversion. Amer Sports reported strong Arc’teryx comparable growth across markets, while ANTA’s October update showed declining ANTA and FILA retail sales alongside growth for its other brands. That is evidence of strong competition and uneven brand performance. It leaves commercial protection viable in the successful A and B paths, with failure represented in C. [Lululemon, FY2025 Form 10-K, Item 1, Product Design and Sourcing, and Item 1A, Vendor Risk](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) · [USPTO, Maintaining Your Federal Registration, renewal requirements](https://www.uspto.gov/trademarks/basics/maintaining-registration) · [L.E.K. Consulting, 2026 Brand Heat Index release, athletic categories](https://www.lek.com/press/competition-among-top-footwear-apparel-and-accessories-brands-reaches-new-heights-finds-lek) · [Amer Sports, Q3 2026 results, Technical Apparel](https://www.sec.gov/Archives/edgar/data/1988894/000198889426000094/pressreleaseq32026.htm) · [ANTA Sports, October 21 operational update, pp. 1–2](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1021/2026102100340.pdf)

I separately tested whether B’s protected business could carry its consolidated **11.50%** marginal return. If unprotected operations earn **9.34%** and protected operations earn the cited **15.77%** apparel benchmark, protected operations must supply about **46.07%** of marginal NOPAT growth. Corrected P10 international sales are **49.34%** of the group, including **29.28%** in China Mainland. Using sales share as a proxy for incremental NOPAT, the implied protected return is **15.08%** if the international operation broadly participates and **26.06%** if protection is restricted to China. This demonstrates the dependency on profitable international clusters or a higher share of incremental profit from China. The issuer gives regional earnings before central costs and omits regional capital, so sales share cannot establish the profit mix. Amer Sports’ weaker **8.07%** rent-adjusted consolidated ROIC also reproduced. It limits the comparison, while its stronger Technical Apparel segment leaves the conditional local case viable. I retained B’s \(R\) and probability. The evidence supports neither extending B’s moat to the Americas nor assigning C an economic premium. [Lululemon, Q2 FY2026 Form 10-Q, Note 11, segment reporting](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) · [Aswath Damodaran, January 2026 Return on Capital by Sector, Apparel row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html) · [Amer Sports, FY2025 Form 20-F, consolidated statements, Item 5 and Note 10](https://www.sec.gov/Archives/edgar/data/1988894/000198889426000004/as-20251231.htm)

**Margins and reinvestment passed the reconciliation, with operating leverage doing substantial work.** On the original sales mix, added P1–P5 revenue carried **33.88%** incremental EBIT in A and **25.92%** in B. That is a demanding recovery assumption. The schedules attribute it to less clearance and better absorption of store and central costs, with corresponding capex and working-capital investment. P5–P10 incremental EBIT per sales dollar was **16.15%, 18.24% and 17.44%** for A–C. Over those same periods the change in NOPAT relative to total net investment was **16.82%, 16.73% and 18.12%**, respectively. These calculations include changes in margin and are distinct from terminal marginal return. The margin endpoints of **17.70%, 15.20% and 10.80%** remain below FY2025’s **19.91%**, and the latest quarter’s underlying product and occupancy costs explain why full restoration of past margins would be aggressive. The corrected P10 sales growth rates of **2.99%, 3.28% and 1.78%** converge to the assigned \(g\) values of **2.75%, 3.00% and 1.75%**. [Lululemon, FY2025 Form 10-K, consolidated operations and Note 24](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) · [Lululemon, Q2 FY2026 Form 10-Q, Note 11 and MD&A, Gross Profit and SG&A](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm)

**Cash, tax and SBC checks did not support another adjustment.** I reproduced the **$1,111.501 million** estimated cutoff cash and **$611.501 million** excess after the operating minimum and access reserve. The September call described full-year repurchases in line with FY2025 but did not specify cash spent by November 30. The offshore cash disclosure also cannot identify the amount unavailable at the cutoff. Cash-tax rates of **37.88%, 22.48% and 45.35%** in FY2023–FY2025 verify the volatility behind the forecast’s tax working-capital normalization. The filing classifies hosted-cloud implementation changes in operating activities and reports related balance-sheet amounts, but the disclosures do not isolate gross cash additions and the amortization split needed to prove a second addback. I retained the net cloud convention and the disclosed tax and liquidity judgments. Tighter cash conversion weighs on the early recovery paths, and persistent funding pressure matters most in D. None of the A–C annual owner cash flows requires outside funding in the modeled middle cases. [Lululemon, FY2025 Form 10-K, Notes 2, 11 and 20](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) · [Lululemon, Q2 FY2026 Form 10-Q, cash-flow statement and Notes 4, 6 and 9](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) · [Lululemon, September 3 earnings call, FY2026 repurchase outlook](https://www.fool.com/earnings/call-transcripts/2026/09/09/lululemon-lulu-q2-2026-earnings-call-transcript/)

## Corrections and rerun

For R2, I applied the **4% midpoint** of the Q3 international guidance to both regions. For FY2026 I used **8% China growth** and **5% Rest of World growth** as the midpoints of management’s verbal ranges. Americas is the residual to the group guidance midpoint, and Q4 by region is full year less filed H1 and estimated Q3. The residual implies **−16.97%** Q3 and **−11.38%** FY2026 Americas growth. The Q3 residual is somewhat weaker than the spoken mid-teens description. This reflects the combination of the consolidated midpoint, international midpoints and the broader reportable Americas segment. The consolidated sales, Q4 profit and cutoff-cash bridges remain tied to the original group guidance. [Lululemon, September 3 earnings call, regional outlook](https://www.fool.com/earnings/call-transcripts/2026/09/09/lululemon-lulu-q2-2026-earnings-call-transcript/) · [Lululemon, Q3 FY2025 Form 10-Q, MD&A, segment revenue comparisons](https://www.sec.gov/Archives/edgar/data/1397187/000139718725000055/lulu-20251102.htm)

| FY2026 revenue, USD m | Corrected Q3 | Corrected Q4 | Corrected full year |
|---|---:|---:|---:|
| Americas | 1,439.16 | 2,276.88 | 6,954.02 |
| China Mainland | 483.98 | 525.72 | 1,895.18 |
| Rest of World | 381.86 | 430.17 | 1,575.79 |
| **Consolidated** | **2,305.00** | **3,232.77** | **10,425.00** |

I carried the corrected mix through the same segment growth, cost, tax and reinvestment drivers. For R1, the rerun keeps the base-case capex path in the rate sensitivities and moves C’s \(R\) only in the terminal calculation. The fixed-ratio runs hold P5 margins, capex, D&A and working-capital ratios through P10 and still compute P11 reinvestment from \(g/R\). The no-borrowing runs equal the corrected base cases because \(L=0\). The corrected cases also reconcile their annual operating balance sheets. [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261130T211020Z-ee21/workings/04-refute-recompute.ps1)

| Period ending November 30 | A owner cash flow | B owner cash flow | C owner cash flow |
|---|---:|---:|---:|
| 2027 | 967.93 | 763.18 | 867.63 |
| 2028 | 1,020.97 | 722.13 | 713.75 |
| 2029 | 1,148.23 | 799.01 | 670.73 |
| 2030 | 1,267.96 | 871.39 | 655.72 |
| 2031 | 1,379.87 | 932.56 | 689.47 |
| 2032 | 1,434.94 | 975.46 | 671.50 |
| 2033 | 1,479.17 | 1,018.39 | 676.40 |
| 2034 | 1,517.72 | 1,060.34 | 681.49 |
| 2035 | 1,552.45 | 1,103.37 | 687.18 |
| 2036 | 1,583.27 | 1,144.67 | 692.79 |

| ID | P1 sales | P1 EBIT | P11 NOPAT | P11 net investment | P11 owner cash flow | Terminal value | PV P1–10 | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 10,671.08 | 1,520.48 | 2,021.46 | 397.07 | 1,624.39 | 24,649.29 | 8,105.48 | 10,092.85 |
| B | 10,567.55 | 1,367.82 | 1,597.20 | 416.66 | 1,180.54 | 18,620.49 | 5,717.35 | 7,624.31 |
| C | 10,169.08 | 1,191.75 | 870.54 | 163.11 | 707.43 | 9,320.52 | 4,483.54 | 3,816.36 |

Each A–C equity value adds **$611.500884 million** of estimated excess assets to the two present values and divides by **110.731025 million** shares. R2’s signed weighted effect is **+$0.267093 per share** before display rounding. All applied effects are included in the corrected outcome table.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | C’s shocked discount rate altered explicit capex through a case-insensitive variable collision. [Original valuation function](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261130T211020Z-ee21/workings/03-model-dcf.ps1:266) | Confirmed, applied | +$0.00 |
| R2 | Assumption | September CFO guidance contradicts the original Q3 and FY2026 regional revenue allocation. [September 3 earnings call, regional outlook](https://www.fool.com/earnings/call-transcripts/2026/09/09/lululemon-lulu-q2-2026-earnings-call-transcript/) | Confirmed, applied | **+$0.27** |
| R3 | Assumption | The evidence does not support merging the Americas, international and forced-financing paths or adding a standalone takeover. [Lululemon, Q2 FY2026 Form 10-Q, segment and liquidity discussion](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) · [May cooperation agreement, Form 8-K](https://www.sec.gov/Archives/edgar/data/1397187/000121390026061531/ea0292191-8k_lululemon.htm) | Rejected | — |
| R4 | Assumption | The regional evidence does not rule out a commercial moat in A or enough protected international profit to carry B’s conditional marginal return. [Lululemon, FY2025 Form 10-K, Item 1](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) · [Amer Sports, FY2025 Form 20-F, Technical Apparel](https://www.sec.gov/Archives/edgar/data/1988894/000198889426000004/as-20251231.htm) | Rejected | — |
| R5 | Assumption | The filings support the cost and reinvestment anchors without establishing that another fade or mature margin is required. [Lululemon, Q2 FY2026 Form 10-Q, Note 11 and gross-margin discussion](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) · [FY2025 Form 10-K, cash flows and Note 24](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) | Rejected | — |
| R6 | Assumption | The disclosures do not establish a substitute cutoff cash balance, dilution estimate, cloud cash addition or normalized cash-tax rate. [Lululemon, Q2 FY2026 Form 10-Q, cover and cash flows](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) · [FY2025 Form 10-K, Notes 2, 11 and 20](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm) | Rejected | — |
| R7 | Assumption | No verified later disclosure through the review cutoff superseded the filed results or quantified a new trade or legal cash flow. [Lululemon, November 24 earnings announcement](https://corporate.lululemon.com/newsroom/press-releases/2026/11-24-2026-113020277) · [USTR, November 25 Section 301 proposed actions](https://ustr.gov/about/policy-offices/press-office/press-releases/2026/november/ustr-makes-determinations-and-proposes-actions-14-section-301-investigations-relating-structural) | Rejected | — |

## Workings

The recomputed values in this table use the original assumptions so they isolate the replication check from the corrections.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Core demand recovers | $169.55 | $169.55 |
| B — International demand compounds | $125.44 | $125.44 |
| C — Premium position erodes | $80.37 | $80.37 |
| D — Forced financial restructuring | $0.00 | $0.00 |
| **Probability-weighted** | **$116.58** | **$116.58** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $200.15 | $147.59 | $169.87 | $172.48 |
| B | $149.31 | $109.09 | $126.01 | $123.11 |
| C | $90.10 | $72.78 | $80.48 | $79.01 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core demand recovers | 0.35 | $169.87 |
| B | International demand compounds | 0.20 | $126.01 |
| C | Premium position erodes | 0.40 | $80.48 |
| D | Forced financial restructuring | 0.05 | $0.00 |
| | **Probability-weighted fair value** | **1.00** | **$116.85** |

## Change log

Effects use unrounded values before rounding to cents. The displayed endpoints are rounded independently.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | C | 0.40 → 0.40 | $80.37 → $80.37 base. In isolation, −100 bp $89.72 → $89.98 and +100 bp $72.86 → $72.69. |
| R2 | A | 0.35 → 0.35 | $169.55 → $169.87, **+$0.32** |
| R2 | B | 0.20 → 0.20 | $125.44 → $126.01, **+$0.57** |
| R2 | C | 0.40 → 0.40 | $80.37 → $80.48, **+$0.10** |