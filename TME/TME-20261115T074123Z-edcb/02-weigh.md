# TME — weigh stage

## Scope and conclusion

**Valuation date:** November 15, 2026, America/Chicago, obtained with PowerShell `Get-Date`.

**Security:** Tencent Music Entertainment Group’s NYSE-listed ADSs under ticker **TME**, each representing two Class A ordinary shares.

The latest available financial period is H1 2026. TME scheduled Q3 results for November 17, 2026, after the valuation date, so they were unavailable. [P14]

Four mutually exclusive outcomes are retained:

- **Ecosystem flywheel:** Tencent distribution, premium products and Ximalaya integration restore broader growth.
- **Premium defense:** high-value users remain resilient while casual-user leakage continues.
- **Traffic displacement:** free, socially distributed rivals increasingly impair acquisition and monetization.
- **Operating restriction:** a court, licence, VIE or regulatory action materially restricts operations.

The probability hierarchy tests **Operating restriction first**. If no such material action occurs, the company falls into one of the three competitive paths. This prevents legal and competitive tails from overlapping. Macroeconomic, cyber, AI and general advertising shocks are conditions within these paths, not separate outcomes.

Tags used below:

- **[F]** sourced fact.
- **[D]** reproduced calculation from sourced inputs.
- **[J]** disclosed judgment or outcome assumption.

No market quote, consensus estimate, price target, analyst rating or reverse DCF entered the outcomes, assumptions or probabilities. Outside commentary was used only to identify topics requiring investigation.

Calculations are reproducible in [02-weigh-outcomes.ps1](</C:/Users/Dylan/projects/company-reports/TME/TME-20261115T074123Z-edcb/workings/02-weigh-outcomes.ps1>).

## Correction to the research stage

The research report overstated the uncertainty around Guangzhou Kugou’s commercial-performance licence.

**Corrected fact:** Guangzhou’s regulator approved its renewal on September 8, 2026. The renewed licence runs from October 1, 2026 through September 30, 2028. [P15] Consequently, expiry of that particular licence is no longer evidence supporting near-term operating interruption.

The Shenzhen regulator also posted a network-culture-licence action for Shenzhen Lanren on August 11, 2026, indicating that the licence was addressed administratively, although the accessible index did not disclose the new expiry date. [P16] Current status of the earlier publication and radio/television-program permits still could not be established.

This correction reduces, but does not eliminate, the regulatory tail because the group still depends on multiple licences, VIE contractual arrangements and compliance with the Ximalaya remedies.

## Evidence register

Unless otherwise noted, sources were retrieved November 15, 2026 between 2:09 and 2:16 a.m. CST. The annual and interim filings were initially retrieved between 1:42 and 2:05 a.m. and re-read for this stage.

| ID | Publisher and source | Precise locator | Use |
|---|---|---|---|
| P1 | Tencent Music Entertainment Group, [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), filed with SEC | Item 4 pp.72–82; Item 5 pp.111–113; Item 8 pp.136–137; financial statements F-2–F-59 | Operating metrics, revenue model, contracts, licences, litigation and historical financial inputs |
| P2 | TME, [H1 2026 unaudited condensed financial information](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm) | Income statement F-2; Note 8 F-10–F-11; Note 25 F-25–F-26; Note 28 F-28–F-29 | H1 results, Ximalaya consideration/contribution and legal claims |
| P3 | TME, [Second-Quarter 2026 Financial Results](https://www.sec.gov/Archives/edgar/data/1744676/000095010326012141/dp251620_ex9901.htm), August 11, 2026 | “Financial Highlights,” “Financial Review” and operating/product discussion | Q2 revenue, membership, social revenue, margin, Ximalaya contribution, Weixin distribution, SVIP and content initiatives |
| P4 | TME, [First-Quarter 2026 Financial Results](https://ir-sc.tencentmusic.com/2026-05-12-Tencent-Music-Entertainment-Group-Announces-First-Quarter-2026-Unaudited-Financial-Results), May 12, 2026 | Financial highlights and revenue discussion | Q1 growth and revenue mix |
| P5 | TME, [Q1 2026 earnings-call transcript](https://filecache.investorroom.com/mr5irasia_tencent_sc/229/download/TME%20Transcript%201Q26.pdf) | pp.1–7, particularly pp.4 and 6–7 | Management’s competition, casual-user churn, Weixin, SVIP, marketing and margin discussion |
| P6 | TME, [Q2 2026 prepared earnings-call remarks](https://docs.publicnow.com/viewDoc?filename=178257%5CEXT%5C900E4606B5F2ABC903D80A3F12B7786C7EE06999_5954DAFBE46421A88AEAAFC9501AE47F5DF61C65.PDF) | pp.1–8, particularly pp.4–7 | Product, Weixin, AI, Ximalaya and channel-spending discussion |
| P7 | TME Q2 2026 call, [Q&A transcript hosted by StockAnalysis/Quartr](https://stockanalysis.com/quote/hkg/1698/transcripts/666527-q2-2026/) | BofA and Goldman questions; management answers on competition and traffic; JPMorgan AI question; Citi IP question; CICC margin question | Analyst topics and attributed management responses; third-party transcript host, so used cautiously |
| P8 | TME and Tencent, [Business Cooperation Agreement dated August 14, 2023](https://www.sec.gov/Archives/edgar/data/1744676/000095017024045593/tme-ex4_80.htm), SEC Exhibit 4.80 | §§2.1, 3.2–3.3 and 4.2 | Tencent non-compete, social-graph support, technical cooperation and 2028 end dates |
| P9 | State Administration for Market Regulation, [Ximalaya acquisition review decision](https://www.samr.gov.cn/fldys/tzgg/ftj/art/2026/art_30fb31d419864948b9accee437c1b226.html), May 12, 2026 | §§IV and VI | Market-share ranges, industry conditions and mandatory acquisition remedies |
| P10 | State Administration for Market Regulation, [2021 TME music-copyright order](https://www.samr.gov.cn/xw/zj/art/2023/art_7fe51000dd5c47d993d775b504621805.html) | Findings and ordered remedies | End of broad music exclusivity and reduction of catalog-related entry barriers |
| P11 | ByteDance, [Products and Services](https://www.bytedance.com/products-services); Apple, [Soda Music App Store listing](https://apps.apple.com/cn/app/%E6%B1%BD%E6%B0%B4%E9%9F%B3%E4%B9%90-%E9%9A%8F%E6%97%B6%E5%90%AC%E5%A5%BD%E6%AD%8C/id1605585211) | Soda Music description; developer and “In-App Purchases” sections | Official evidence of Douyin integration, free distribution and paid products |
| P12 | NetEase Cloud Music, [H1 2026 interim report](https://www.hkexnews.hk/listedco/listconews/sehk/2026/0924/2026092400333.pdf), filed with HKEX | pp.4–7 and 13–15 | Rival subscription growth, content cost, profitability and acquisition spending |
| P13 | TME, [September 2026 senior-notes prospectus](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm) | Cover; pp.S-7–S-8 and S-19–S-22 | Financing, H1 cash-flow details and covenant information |
| P14 | TME, [“Third-Quarter 2026 Financial Results on November 17, 2026”](https://ir.tencentmusic.com/2026-10-13-Tencent-Music-Entertainment-Group-to-Report-Third-Quarter-2026-Financial-Results-on-November-17%2C-2026), October 13, 2026 | Entire announcement | Establishes the information cutoff |
| P15 | Guangzhou Municipal Culture, Radio, Television and Tourism Bureau, [commercial-performance licence approvals](https://wglj.gz.gov.cn/gkmlpt/content/11/11008/post_11008637.html), September 17, 2026 | Row 59, Guangzhou Kugou Computer Technology Co. | Renewal through September 30, 2028 |
| P16 | Shenzhen Municipal Culture, Radio, Television, Tourism and Sports Bureau, [administrative-licence index](https://wtl.sz.gov.cn/fzlm/xyxxsgs/xzxk/index_5.html) | August 11, 2026 entry for Shenzhen Lanren network-culture licence | Evidence of a licence action; new term unavailable |
| O1 | Caixin, [“Tencent Music Leans on Parent Ecosystem as Rivals Surge”](https://www.caixinglobal.com/2026-08-12/tencent-music-leans-on-parent-ecosystem-as-rivals-surge-102473405.html), August 12, 2026 | Discussion of third-party app traffic and Tencent ecosystem response | Outside lead only; third-party MAU estimates not used in probabilities |
| O2 | Morningstar, [“Tencent Music Earnings: Soda Bites but Doesn’t Break; Ximalaya Deal Clears With Workable Constraints”](https://www.morningstar.com/company-reports/1481880-tencent-music-earnings-soda-bites-but-doesnt-break-ximalaya-deal-clears-with-workable-constraints) | Competition and Ximalaya discussion | Outside lead only; rating and valuation excluded |
| O3 | Dolphin Research practitioner discussion, [“Tencent Music is buying back hard…”](https://www.reddit.com/user/Dolphin_research/comments/1vm2blf/tencent_music_is_buying_back_hard_can_that/) | Core-growth and Kugou/Soda discussion | Outside lead only; app-level conclusion unverified |

## Starting economics

### Revenue and competition

Reported H1 2026 revenue was RMB16,828 million versus RMB15,798 million, or **6.52% growth [D]**. Ximalaya contributed RMB407 million from May 18 through June 30. Excluding that disclosed contribution, H1 growth was **3.94% [D]**.

For Q2 alone:

- Reported revenue was RMB8,930 million versus RMB8,440 million: **5.81% growth [D]**.
- Excluding RMB407 million from Ximalaya, revenue was RMB8,523 million: **0.98% growth [D]**.

This subtraction does not present an organic constant-currency measure; it only isolates the disclosed post-acquisition revenue contribution. [P2, P3]

TME disclosed membership revenue of RMB9,360 million in H1 2026 versus RMB8,718 million and RMB4,790 million in Q2 versus RMB4,430 million. Ximalaya’s membership/advertising split was not disclosed. Therefore:

| Period | Lower bound if all RMB407m were membership | Upper bound if none were membership |
|---|---:|---:|
| H1 legacy-TME membership growth [D] | 2.70% | 7.36% |
| Q2 legacy-TME membership growth [D] | (1.06)% | 8.13% |

These are arithmetic bounds, not estimates. Ximalaya earns advertising and other revenue, so the true legacy-membership rate should lie within the interval if all of its consolidated revenue was classified within music-related services.

The longer record remains mixed: online-music MAU fell from 589 million in 2023 to 547 million in 2025, while payers rose from 100.9 million to 125.1 million and monthly ARPPU from RMB10.0 to RMB11.8. [P1, Item 5 p.111] Management subsequently said competitive pressure was greatest among casual and light users, while high-value and SVIP users were less affected. It also said music growth was slowing because of traffic pressure. [P5, P7]

That evidence supports a durable premium cohort, but not a conclusion that top-of-funnel deterioration is harmless.

### Rival economics

NetEase Cloud Music’s H1 2026 subscription revenue rose **5.31% [D]**, from RMB2,469.8 million to RMB2,600.9 million. Its selling and marketing expense rose **80.66% [D]**, from RMB163.4 million to RMB295.2 million, increasing from **4.27% to 7.46% of revenue [D]**. [P12]

This shows that paid music can still grow while acquisition spending increases sharply. It supports both the premium-defense mechanism and the risk that maintaining growth requires structurally higher marketing.

ByteDance officially describes Soda Music as connected to Douyin’s content ecosystem and offers both free access and paid subscriptions. [P11] Its audited user, revenue and contribution-profit economics are unavailable. Third-party app estimates therefore did not determine any probability.

### Owner-cash starting point

The policy bridge is:

> normalized net income attributable to common + D&A − capex − working-capital investment − other identified reinvestment + net borrowing.

SBC remains expensed and is not added back. Interest expense remains in common net income. Interest and gains on assets intended for separate valuation are removed to avoid double counting.

| Starting item | RMBm | Status |
|---|---:|---|
| TTM common net income | 8,918 | [D], from FY2025 + H1 2026 − H1 2025 |
| D&A | 1,465 | [D] |
| Capex | (1,062) | [D] |
| Approximate working-capital investment | (1,164) | [D] |
| Reported pre-acquisition/pre-borrowing owner cash | **8,157** | [D], 24.04% of revenue |
| Interest income removed | (978) | [D] |
| Other gains removed | (279) | [D] |
| Equity-method profit removed | (33) | [D] |
| Approximate normalized common-net-income proxy | **7,628** | [D] |
| Approximate normalized owner cash | **6,867** | [D], 20.24% of RMB33,932m TTM revenue |

This normalized proxy is approximate because the tax and NCI effects of the removed pre-tax amounts are not separately disclosed. It also removes all deposit interest even though the operating business requires some cash. The one-time Ximalaya purchase price is excluded from normalized recurring owner cash because it is capital already deployed; any future acquisition spending must be included as other reinvestment.

Outcome owner-cash margins below use the same bridge. O1–O3 assume maturing debt can be refinanced on a like-for-like basis, making long-run net borrowing approximately zero; they do not assume borrowing-funded distributions. O4 assumes liquidity funds remediation but no expansion borrowing.

## Investigation of the causal mechanisms

### Tencent distribution and the expiring agreement

The executed Business Cooperation Agreement provides social-graph support, technical cooperation and a defined Tencent non-compete. The non-compete ends at the earlier of Tencent ceasing to have the largest voting block or five years after August 14, 2023. The cooperation settlement period ends June 30, 2028. [P8]

TME is already distributing music through Weixin Video Accounts, Weixin Pay and light applications. Management described these as acquisition and engagement channels. [P3, P5–P7]

This can cause **Ecosystem flywheel** if the channels produce measurable payer acquisition, retention and advertising inventory at lower incremental cost. But the agreement is time-boxed, Tencent can face conflicts as controlling shareholder and commercial counterparty, and ByteDance has its own integrated distribution. Continued Tencent ownership does not itself prove renewal on equivalent terms after 2028.

### Premium conversion versus casual-user leakage

The strongest company-specific historical observation is simultaneous MAU decline, payer growth and ARPPU growth. Management says casual users are most affected while higher-value users remain comparatively resilient. [P1, P5, P7]

This creates **Premium defense** rather than a simple “base case”: TME loses part of its free audience but preserves economics through standard/SVIP subscriptions, fan products, advertising formats, concerts, digital albums and merchandise. Social-entertainment revenue continues to contract rather than recovering.

Contrary evidence is the sharp slowdown in ex-Ximalaya Q2 revenue, higher acquisition spending and the possibility that today’s light users are tomorrow’s premium conversion pool. Continued casual-user attrition can therefore migrate this path into **Traffic displacement**.

### Free socially distributed competition

Management—not merely outside commentators—acknowledged increased competition, traffic pressure, user churn challenges and higher channel spending. [P5–P7] ByteDance’s own product materials confirm Soda Music’s Douyin integration and free-to-paid model. [P11]

The resulting **Traffic displacement** mechanism is not “lower growth” by assumption. It is a causal path in which:

1. socially distributed free music captures listening occasions and discovery;
2. TME must spend more to replace casual traffic;
3. reduced traffic weakens future conversion and advertising inventory;
4. pressure eventually reaches subscription additions or pricing; and
5. a weaker or absent Tencent agreement after 2028 removes part of TME’s response.

Evidence against this outcome is TME’s still-growing music revenue, premium-user resilience, established paid base, Tencent channels and the absence of audited evidence that Soda has comparable subscriber economics.

### Ximalaya integration and regulatory constraints

Ximalaya contributed RMB407 million between May 18 and June 30. TME’s H1 pro-forma disclosure said consolidated revenue would have been no more than 10% higher had the acquisition occurred January 1 and that pro-forma profit would not have differed materially. [P2, Note 25]

SAMR found that Ximalaya held 40%–50% of online audio in 2024 and that the combined entity would hold 45%–55%. It nevertheless noted slow user growth, increasing acquisition costs and pressure from free and AI products. [P9, §IV]

For at least five years, the combined entity must preserve free content, avoid unjustified price/service changes, end exclusive online-audio licensing, permit creator multi-homing and avoid tying or foreclosing automobile channels. [P9, §VI]

Ximalaya therefore remains a condition within O1–O3:

- In O1 it creates cross-sell, content reuse, backend savings and automobile/audio distribution without violating remedies.
- In O2 it adds revenue and diversification but only modest synergies.
- In O3 it provides a partial cushion but cannot offset music-platform traffic loss; goodwill impairment may follow.

A standalone “Ximalaya succeeds/fails” outcome was rejected because its performance can coexist with any of the three competitive mechanisms, and standalone owner cash is not disclosed.

### Content, SVIP, offline products and AI

TME highlighted SVIP, fan products, concerts, merchandise, digital albums and new content relationships, including Dream Music, Huace, Ruyi, Zhejiang Satellite and THE BLACK LABEL. [P3, P6] These support greater revenue per retained user but are not independent outcomes: they are monetization levers inside O1 and O2.

Broad music-content exclusivity is not a defensible future mechanism. SAMR’s 2021 order dismantled TME’s broad exclusive-copyright arrangements, and major-label agreements are generally non-exclusive and last one to three years. [P1, P10]

Management described AI agents and Xiaowei as early-stage engagement and efficiency tools. [P3, P6, P7] No primary evidence establishes a rival-inaccessible advantage, monetization rate or durable cost reduction. AI is therefore an execution condition in O1–O3, not an outcome.

### Margins and current guidance

TME provided no quantified full-year revenue, earnings or owner-cash guidance. In Q2 Q&A, management said:

- H2 gross margin would be slightly lower year over year;
- full-year sales and operating expense would be slightly higher;
- net margin would be slightly lower, partly because of acquisition financing; and
- EBITDA would be slightly higher. [P7, CICC exchange]

These statements favor neither a long-term success nor failure outcome. They are most consistent with near-term O2 conditions: positive operating economics with financing and reinvestment pressure.

### Litigation, licences and VIE regulation

NetEase’s dominance suit seeks substantial damages and injunctive relief, but TME disputes the claims and cannot estimate the amount or possible loss. [P1, Item 8] H1 copyright claims sought approximately RMB128 million; accruals and settled judgments were described as immaterial, although early-stage ranges could not be estimated. [P2, Note 28]

The renewed Guangzhou Kugou performance licence materially weakens the immediate licence-expiry concern. [P15] Nevertheless, the following remain unresolved:

- current terms of certain ancillary permits;
- possible remedies in the NetEase proceeding;
- continuing compliance with the Ximalaya conditions;
- enforceability of VIE arrangements; and
- future changes in content, data, foreign-investment or platform regulation.

These support a small, separate **Operating restriction** tail. Ordinary remedy compliance or a manageable fine remains inside O1–O3; O4 requires a material change to product access, licensing, content procurement, distribution or VIE operation.

### Financing and default

At June 30, TME had RMB44,222 million of cash, deposits and short-term investments, versus RMB16,529 million of bank and note debt, before the September notes. It then issued US$1 billion of 2031 and 2036 senior notes. The notes contain no financial-maintenance covenants. [P2, P13]

Together with positive current owner cash, this does not support a distinct default, restructuring or liquidation outcome. Post-June repurchases, repayments and cash deployment are not fully disclosed, so liquidity should not be treated as unlimited. Nevertheless, operating impairment is materially more plausible than financial distress. Default/liquidation was therefore rejected rather than merged into O4.

## Candidate resolution

| Candidate | Supporting evidence | Contrary evidence | Resolution |
|---|---|---|---|
| Tencent-led distribution and integration flywheel | Weixin channels, premium products, positive music growth, Ximalaya integration and content partnerships [P3–P9] | Ex-Ximalaya Q2 revenue grew only 0.98% [D]; agreement expires in 2028; casual-user pressure and SAMR remedies | Retained as O1 |
| Premium cohort offsets declining casual traffic | Three years of payer/ARPPU growth despite lower MAU; management says high-value users are less affected [P1, P5, P7] | Casual users feed future conversion and advertising; acquisition spending is rising | Retained as O2 |
| Free-social distribution displaces TME traffic | Management-acknowledged traffic/churn pressure, ByteDance product integration and slower ex-acquisition growth [P3, P5–P7, P11] | Current music revenue remains positive; Tencent channels and premium cohort offer defenses | Retained as O3 |
| Material court, licence, VIE or regulatory restriction | Pending dominance suit, licence dependence, VIE structure and continuing SAMR remedies [P1, P2, P9] | Kugou licence renewed; current claims not judged material; acquisition received approval | Retained as O4 |
| Ximalaya success/failure | Large consideration and goodwill; identifiable integration opportunity and remedies | Standalone earnings unavailable; it can succeed or fail inside every competitive path | Condition within O1–O3 |
| AI breakthrough or disruption | Early product testing and engagement claims | No quantified or protected economic advantage | Condition within O1–O3 |
| IP, concerts and merchandise expansion | Current launches and partnerships | Imitable products; not a complete company mechanism | Monetization lever in O1/O2 |
| Social-entertainment recovery | Large remaining revenue base | Revenue continues declining and no primary evidence supports durable reacceleration | Rejected as separate outcome |
| Macro/advertising shock | Could affect discretionary purchases and ads | Cross-cutting rather than a company-specific mechanism | Condition within all outcomes |
| Default, restructuring or liquidation | Acquisition debt and offshore funding needs | Large liquidity, positive owner cash and no maintenance covenants | Rejected on present evidence |

## Economics and probability judgments

The numerical operating paths are **judgments for the later model stage**, not company guidance.

### O1 — Ecosystem flywheel: 24%

**Evidence for:** TME is already deploying Weixin distribution, premium tiers, fan products, offline events and new content partnerships. Ximalaya adds audio inventory, users and automobile relationships, and management has begun backend integration. Music-related revenue remains positive. [P3–P9]

**Evidence against:** the disclosed Tencent agreement is time-boxed; ex-Ximalaya Q2 group growth was only 0.98%; management acknowledged casual-user and traffic pressure; Ximalaya remedies limit exclusivity, tying and price actions.

**Economic size [J]:** group revenue growth of approximately 7%–10% in the early forecast, moderating to 4%–6%; owner-cash margin of 23%–27% once integration spending subsides. These margins require conversion, mix, backend savings and advertising/offline contribution—not merely reported revenue growth.

**Financing [J]:** like-for-like debt refinancing, no sustained net new borrowing, and acquisitions or repurchases only from owner cash remaining after reinvestment.

### O2 — Premium defense: 50%

**Evidence for:** the multi-year record directly demonstrates that payers and ARPPU can rise while MAU falls. Management says high-value and SVIP users are comparatively resilient. Rival NetEase also grew subscriptions despite higher acquisition spending. [P1, P5, P7, P12]

**Evidence against:** ex-Ximalaya Q2 revenue barely grew, casual-user churn can impair the future conversion pool, and management expects near-term margin pressure.

**Economic size [J]:** group revenue growth of 2%–5% initially and 1%–3% later; owner-cash margin of 18%–22%. Ximalaya is additive but delivers only modest synergy, social entertainment keeps shrinking, and higher acquisition/content expenditure absorbs part of premium monetization.

**Financing [J]:** debt is refinanced rather than expanded; buybacks, dividends and new acquisitions are limited to residual cash after content, integration and debt needs.

This receives the highest probability because it requires continuation of the tension already visible in reported company data rather than a reversal toward either broad acceleration or broad impairment.

### O3 — Traffic displacement: 22%

**Evidence for:** management acknowledges increasing competition, casual-user churn and traffic-driven growth deceleration. TME increased channel spending, while ByteDance has an official free/social distribution loop. The current Tencent protections expire in 2028. [P5–P8, P11]

**Evidence against:** TME retains a large paid cohort, current music revenue is still growing, Tencent is providing new distribution, and there is no audited evidence that Soda has comparable subscription economics.

**Economic size [J]:** revenue growth of approximately negative 3% to positive 1% early, followed by 0%–2% after stabilization; owner-cash margin of 8%–15%. Marketing, content and product reinvestment rise; buybacks and acquisitions pause. This is operating impairment, not default.

**Financing [J]:** existing liquidity and refinancing support operations, but no expansion debt or debt-funded distributions are assumed.

### O4 — Operating restriction: 4%

**Evidence for:** unresolved dominance litigation, licence and VIE dependence, and continuing SAMR obligations create identifiable legal mechanisms capable of changing operations. [P1, P2, P9]

**Evidence against:** SAMR allowed the acquisition subject to remedies; Kugou’s performance licence was renewed; current copyright claims are not considered materially adverse; and damages in the NetEase action remain unquantified.

**Economic size [J]:** owner cash may be negative in the action/remediation year, remain below 10% of revenue during a material restriction, and recover toward 10%–15% if remediation preserves core licences. App- and entity-level revenue are unavailable, so this range is lower-confidence and must be modeled with explicit remedy timing rather than as a permanent generic margin reduction.

**Financing [J]:** liquidity funds remediation and debt service; no new expansion borrowing. This outcome does not assume default or liquidation.

The probabilities are unconditional subjective judgments derived from primary evidence and sum directly to **1.00**, without rescaling:

| ID | Probability |
|---|---:|
| O1 | 0.24 |
| O2 | 0.50 |
| O3 | 0.22 |
| O4 | 0.04 |
| **Total** | **1.00** |

## Limitations and evidence still needed

- TME does not disclose app-level revenue, churn, cohorts, acquisition cost, SVIP retention or customer lifetime value.
- ByteDance does not publish audited Soda Music user, subscription or profit data.
- The RMB407 million Ximalaya contribution is not split between membership, advertising and other revenue; standalone owner cash and integration spending are absent.
- TME does not quantify Weixin-attributable payer additions, retention or acquisition cost.
- The company has not disclosed whether the 2023 Tencent agreement will be renewed after 2028.
- No Q3 2026 financial statements were available at the valuation date.
- Current terms of some ancillary licences and the possible NetEase remedy remain unresolved.
- The owner-cash normalization cannot precisely allocate tax and NCI effects of removed interest and investment gains.
- September debt proceeds, subsequent repayments, repurchases and valuation-date liquidity cannot be reconstructed from available filings.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | **Ecosystem flywheel** | Weixin and Tencent distribution broaden the funnel; SVIP, fan products, advertising, concerts and merchandise raise monetization; Ximalaya supplies cross-sell and backend savings; Tencent cooperation is renewed on workable terms. Revenue grows about 7%–10% early and 4%–6% later [J]; owner-cash margin reaches 23%–27% [J]. Like-for-like refinancing, no sustained net new borrowing. | **0.24 [J]** | Supported by deployed Weixin channels, premium-product traction, positive music growth, content partnerships and active Ximalaya integration. Discounted for weak ex-Ximalaya Q2 growth, casual-user pressure, SAMR constraints and the 2028 contractual expiry. [P3–P9] | Quarterly disclosure through FY2027 of Weixin-attributable acquisition/retention, legacy-TME growth and Ximalaya margins; quantified integration savings; and a replacement/renewal agreement by June–August 2028. |
| O2 | **Premium defense** | Casual traffic continues declining, but high-value and SVIP users remain; payer mix, ARPPU and adjacent monetization offset most leakage. Ximalaya is additive but only modestly synergistic; social entertainment keeps contracting. Revenue grows 2%–5% early and 1%–3% later [J]; owner-cash margin 18%–22% [J]. No net expansion borrowing. | **0.50 [J]** | Best matches the observed multi-year combination of falling MAU with rising payers/ARPPU and management’s statement that premium users are less affected. Contrary evidence is slower legacy growth, higher acquisition spending and the loss of future conversion prospects if casual traffic keeps shrinking. [P1–P7, P12] | Four or more quarters through FY2027 showing payer additions, ARPPU, legacy revenue, acquisition spending and owner-cash margins remain positive despite continued MAU pressure. |
| O3 | **Traffic displacement** | Free socially distributed rivals capture discovery and casual listening; replacement traffic costs more; reduced funnel eventually pressures subscriptions and advertising; Tencent channels and light apps fail to offset the loss, with no equally protective post-2028 agreement. Revenue is roughly (3)% to 1% early and 0%–2% later [J]; owner-cash margin falls to 8%–15% [J]. Acquisitions and repurchases pause; no default assumed. | **0.22 [J]** | Supported by management-acknowledged competition, churn and traffic pressure, 0.98% ex-Ximalaya Q2 growth, rising channel spending and ByteDance’s official Douyin/Soda integration. Offset by TME’s premium cohort, positive current music revenue and Tencent distribution response. [P3, P5–P8, P11] | FY2027–FY2028 evidence of declining payer additions or ARPPU, sustained weak legacy revenue, materially higher acquisition/content spending, failed Weixin conversion, or non-renewal of the Tencent agreement. |
| O4 | **Operating restriction** | A material dominance judgment, licence/VIE action or remedy breach changes content procurement, product access, distribution or the legal ability to operate. Owner cash may be negative in the action year, below 10% during restriction and recover to 10%–15% after remediation [J]. Liquidity funds remediation; no expansion borrowing or liquidation assumed. | **0.04 [J]** | Identifiable live mechanisms exist through the NetEase suit, licence/VIE dependence and SAMR remedies. Probability remains small because the acquisition was approved, Kugou’s licence was renewed, and current disclosed copyright matters are not judged material. [P1, P2, P9, P15–P16] | A court judgment or settlement in the NetEase case; regulator findings or remedy reports; updated permit records; or a formal change to VIE, content, data or foreign-investment rules. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Soda Music and casual-user traffic loss | Goldman call question; Caixin, Morningstar and practitioner commentary; management | TME acknowledged traffic pressure and disproportionate effects on casual/light users [P5–P7]; ByteDance confirms Soda’s Douyin integration and free/paid model [P11]. Outside MAU estimates remain unverified. | **Drives O1/O2/O3.** The decisive variable is whether Tencent channels rebuild the funnel, premium users merely offset leakage, or leakage reaches subscriptions and advertising. |
| Tencent/Weixin distribution | Management announcements and call Q&A | Current product distribution through Weixin [P3, P5–P7]; executed cooperation, social-graph and non-compete provisions [P8]. | **Drives O1/O2/O3.** It is the principal response to traffic pressure, but the contractual protection is time-boxed to 2028. |
| Ximalaya integration and returns | BofA question; acquisition announcement; outside commentary | RMB407m post-close revenue and pro-forma disclosure [P2]; integration discussion [P3, P6–P7]; SAMR findings and remedies [P9]. | **Conditions O1/O2/O3.** Not standalone because integration success can coexist with any competitive path and standalone owner cash is undisclosed. |
| Ximalaya remedy burden | Regulator announcement and outside commentary | Mandatory free-content, pricing, non-exclusivity, multi-homing and automobile-channel conditions [P9, §VI]. | **Conditions O1/O2/O3; can contribute to O4 only if breached or materially expanded.** The remedies constrain synergy but do not presently prohibit the acquisition. |
| SVIP, IP, concerts, merchandise and fan economy | BofA question and management | Product launches, content relationships and monetization initiatives [P3, P6–P7]. | **Conditions O1/O2.** These raise revenue per retained user but are not complete outcomes or protected moats. |
| AI agents and Xiaowei | JPMorgan question and management | Early-stage engagement, recommendation and efficiency initiatives [P3, P6–P7]. | **Conditions O1/O2/O3.** Rejected as a separate outcome because no protected or quantified economic effect is established. |
| H2 margin and spending guidance | CICC question and management | Slightly lower H2 gross margin, slightly higher sales/opex, slightly lower net margin and slightly higher EBITDA [P7]. | **Conditions near-term O2.** Qualitative guidance does not decide the long-term competitive mechanism. |
| Content exclusivity as a moat | Citi question and management; industry discussion | SAMR’s 2021 order ended broad exclusivity [P10]; TME’s major-label licences are generally non-exclusive and short-term [P1]. | **Rejected as an O1 mechanism.** Owned/self-produced content can aid monetization, but broad exclusive-catalog foreclosure is not available. |
| NetEase dominance case | News coverage and company disclosure | Pending Zhejiang High Court proceeding, disputed claims and unestimable loss [P1, Item 8]. | **Conditions O4.** Ordinary damages remain inside O1–O3; only a material injunction or operating remedy triggers O4. |
| Expiring operating permits | Prior research open question and regulator records | Kugou performance licence renewed through September 2028 [P15]; Shenzhen Lanren licence action posted but new term unavailable [P16]. | **Conditions O4, with reduced weight.** The most specific identified near-term expiry was resolved favorably; some ancillary status remains unavailable. |
| Buybacks, dividends and September debt | Management and financing announcement | US$1bn notes, stated uses and covenant terms [P13]; current liquidity and positive owner cash [P2]. | **Rejected as an operating outcome.** Capital returns are residual financing choices within O1–O3; current evidence does not support default or restructuring. |