# Adobe Inc. (ADBE) — Weigh stage

**Valuation and evidence date:** November 12, 2026, obtained from PowerShell at 18:34:56 CT.  
**Security:** Adobe Inc. common stock, ticker ADBE, Nasdaq Global Select Market. Adobe has one issued common-stock class.  
**Units:** USD millions unless stated otherwise. `S` = sourced fact, `D` = derived amount, `J` = judgment.

No market quote, reverse DCF, analyst estimate, consensus forecast, rating, or price target entered the outcomes, assumptions, or probabilities. This stage defines business outcomes and probabilities only; it does not calculate fair values.

Calculations reproduce from [02-weigh-probabilities.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261113T000648Z-66b8/workings/02-weigh-probabilities.ps1). The decimal arithmetic check and the 1.000 probability-sum check both passed.

## Correction to the research stage

The research report said the approximately $340 million Topaz Labs acquisition had not closed by the valuation date. That is **wrong**. Adobe announced completion on September 23, 2026, after the August 28 balance-sheet date. `(S: P12.)`

Treating the entire approximate consideration as cash is conservative because Adobe described it as “primarily cash”:

- August cash and short-term investments: **$5,639 S**.
- Less approximate Topaz consideration: **$340 S/J**.
- Pro-forma cash and investments: **$5,299 D**.
- Less the research-stage minimum operating balance: **$2,000 J**.
- Revised pro-forma excess cash: **$3,299 D**.

The final purchase-price allocation and exact cash paid were not yet disclosed. The model stage should adjust excess assets for Topaz once, rather than also charging the same transaction to forecast owner cash.

## Evidence register

All sources were retrieved or last checked on November 12, 2026 at 18:34 CT.

| ID | Publisher and source | Precise locator |
|---|---|---|
| P1 | Adobe/SEC, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) | Cover; Business pp. 4–12; Risk Factors pp. 17–28; MD&A pp. 33–43; financial statements pp. 47–51; Notes 2, 7, 12, 14–16 pp. 52–84 |
| P2 | Adobe/SEC, [Q3 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) | Statements pp. 3–8; Notes 2–4, 7, 9 and 12–15 pp. 9–25; MD&A pp. 26–37; Risk Factors pp. 41–49 |
| P3 | Adobe Investor Relations, [Q3 FY2026 prepared remarks](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/01906202/c6yetrerew.pdf), Sept. 10, 2026 | Product and customer-group discussion pp. 3–13; financial results and guidance pp. 15–19 |
| P4 | Adobe Investor Relations, [Q3 FY2026 investor data sheet](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/01906202/b75st5a4rwea.pdf) | Quarterly revenue, ARR and RPO tables |
| P5 | Adobe Investor Relations, [Q2 FY2026 corrected earnings-call transcript](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/adbe-q2fy26-transcript.pdf) | Prepared remarks and Q&A on freemium investment, Creative Cloud packaging, AI credits, partner distribution and capital allocation |
| P6 | Adobe Investor Relations, [Q1 FY2026 earnings-call transcript](https://www.adobe.com/cc-shared/assets/investor-relations/pdfs/adbe-q1fy26-transcript.pdf) | Prepared remarks and Q&A on Acrobat/Creative conversion, agents and acquisition policy |
| P7 | Adobe, [“Adobe Powers a New Era of Creativity”](https://news.adobe.com/news/2026/11/adobe-powers-new-era-of-creativity), Nov. 10, 2026 | Creative Agent, local MCP, Firefly model choice and partner-distribution product announcements |
| P8 | Google, [Adobe and Google partnership announcement](https://blog.google/company-news/inside-google/company-announcements/adobe-google-partnership-integration/), Nov. 10, 2026 | Google AI Mode, Gemini, Drive and Gmail integration descriptions |
| P9 | OpenAI, [Adobe plugins](https://openai.com/business/plugins/adobe/) | Adobe application capabilities and distribution through ChatGPT |
| P10 | Anthropic, [“Claude for creative work”](https://www.anthropic.com/news/claude-for-creative-work) | Adobe creative connectors and agent workflow description |
| P11 | Adobe, [Adobe–Disney multi-year alliance](https://news.adobe.com/news/2026/11/adobe-and-the-walt-disney-company-alliance), Nov. 9, 2026 | Firefly Foundry and custom-model alliance terms disclosed publicly |
| P12 | Adobe, [Topaz acquisition completion](https://blog.adobe.com/en/publish/2026/09/23/adobe-completes-acquisition-of-topaz-labs), Sept. 23, 2026, and [original transaction announcement](https://news.adobe.com/news/2026/06/adobe-to-acquire-topaz-labs) | Closing status, approximate consideration, customer base and on-device technology |
| P13 | Figma, [Q3 2026 financial results](https://investor.figma.com/news-events/news/news-details/2026/Figma-Announces-Third-Quarter-2026-Financial-Results/), Nov. 4, 2026 | Financial highlights, customer metrics, AI usage and FY2026 guidance |
| P14 | Figma/SEC, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1579878/000162828026070272/fig-20260930.htm) | Statements; MD&A revenue and cost discussion; AI infrastructure costs; competition and risk factors |
| P15 | Canva, [Creative Operating System announcement](https://www.canva.com/newsroom/news/creative-operating-system/?cid=482) | Affinity integration, professional design suite and “free forever” description |
| P16 | Canva, [Canva AI 2.0 announcement](https://www.canva.com/newsroom/news/canva-create-2026-ai/) | Conversational editable-design system, agentic orchestration, memory and disclosed user reach |
| P17 | Salesforce, [Q2 FY2027 results](https://www.salesforce.com/news/press-releases/2026/09/03/fy27-q2-earnings/?bc=OTH) | Revenue guidance and Agentforce/Data 360 ARR disclosures |
| P18 | Salesforce/SEC, [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm) | Statements, MD&A, acquisition effects and AI-related competition |
| P19 | U.S. Department of Justice, [Adobe settlement and injunction](https://www.justice.gov/opa/pr/adobe-agrees-150-million-settlement-and-injunction-resolve-alleged-violations-restore-online), Mar. 13, 2026, updated Oct. 20, 2026 | Civil penalty, service component and required subscription disclosures and cancellation practices |
| P20 | Adobe/SEC, [September 2, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/796343/000079634326000144/adbe-20260902.htm) | Item 5.02, CEO succession |
| P21 | Adobe/SEC, [June 8, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/796343/000079634326000109/adbe-20260608.htm) | Item 5.02, CFO departure and interim appointment |
| P22 | Adobe, [Adobe Brand Visibility](https://news.adobe.com/news/2026/06/introducing-adobe-brand-visibility) | Product scope, Semrush data integration and generative-search monitoring |
| O1 | The Motley Fool, [Q3 FY2026 earnings-call transcript](https://www.fool.com/earnings/call-transcripts/2026/09/11/adobe-adbe-q3-2026-earnings-call-transcript/) | Outside lead only: analyst questions concerning paywalls, pricing, RPO, credit consumption and leadership |

## Current operating and owner-cash anchor

Adobe guided to FY2026 revenue of $26,576–$26,626. The $26,601 midpoint is **11.91% D** above FY2025 revenue. Q3 ending ARR was $27,500, up 11.2%, while RPO was $22,160, up 8%, and current RPO grew 9%. These figures support continued growth but not acceleration by themselves. `(S: P1; P3 pp. 15–19; P4.)`

The TTM owner-cash reference is:

| Line | Amount | Classification |
|---|---:|---|
| TTM net income attributable to Adobe | $7,284 | S: P1 and P2 |
| Add identified one-offs after 22.5% tax: $187 × 77.5% | $144.925 | D; the tax rate is Adobe’s FY2026 guidance |
| Normalized net income | $7,428.925 | D |
| Add D&A | $766 | S |
| Less capex | $(214) | S |
| Working-capital investment | $0 | J; the TTM $467 cash release is not assumed recurring |
| Other identified reinvestment | $0 | J for the operating anchor |
| Net borrowing | $0 | J; no recurring debt funding assumed |
| Normalized operating owner cash | **$7,980.925** | D |
| Owner-cash margin on $25,970 TTM revenue | **30.73%** | D |

The identified pre-tax items are the $70 Publishing & Advertising goodwill impairment, $92 legal contingency and other legal matters, and $25 acquisition-related expense. Adding them back provides a reference, not a conclusion that legal and acquisition costs never recur. `(S: P2 Notes 7, 13 and 15.)`

The reported mechanical bridge was $8,546, or 32.91% of revenue, before acquisition cash and $6,986, or 26.90%, after $1,560 of Semrush acquisition cash. SBC remains in net income and was not added back. The outcome margins below are after normal capital expenditure, normalized working capital, stated acquisition reinvestment, and stated net borrowing.

## What the new evidence establishes

### AI adoption is strong, but paid economics remain under-disclosed

Adobe reported more than one billion monthly active users, up over 20%, including more than 100 million Creative freemium users, up over 70%. Acrobat and Express exceeded 900 million MAU, AI Assistant MAU doubled sequentially, and Firefly application and credit-pack ARR increased more than 40% sequentially. `(S: P3 pp. 3–13.)`

AI-first ending ARR exceeded $650 million and grew more than 150% year over year. Nevertheless, $650 million is only **2.36% D** of $27.5 billion total ARR. Rapid growth from this relatively small base supports the platform outcome, but does not establish that AI revenue already offsets possible seat substitution or computing cost. `(S: P3; D: calculation script.)`

Management said it intentionally routed traffic into freemium products without immediate paywalls and deferred some Creative Cloud packaging and pricing changes. It expects later conversion and cited Acrobat Reader as an analogue, but supplied no freemium cohort conversion, retention, CAC, payback period or compute-cost-per-credit data. The evidence therefore supports prospective conversion while leaving its magnitude uncertain. `(S: P5 and P6.)`

Subscription cost rose 24% in Q3 and 17% over nine months. Adobe attributed substantial portions of those increases to hosting and data-center costs, including AI inference. R&D also increased partly because of AI model development and training. AI revenue cannot therefore be treated as software revenue with negligible incremental cost. `(S: P2 MD&A pp. 26–37.)`

### Distribution is broad, but partner economics are unknown

Adobe has placed or announced creative and document capabilities across Google, Microsoft, ChatGPT and Claude surfaces. The Google agreement contemplates Adobe access from AI Mode, Gemini, Drive and Gmail; Adobe also announced local MCP support and agent access across its own applications. `(S: P7–P10.)`

These agreements increase reach and may make Adobe the execution layer behind conversational interfaces. None of the reviewed announcements discloses minimum commitments, revenue shares, referral conversion, exclusivity or launch-level usage. They can therefore drive W1 only when monetization becomes observable; they also create the possibility that another company owns the customer interface and bargaining power in W4.

The Disney alliance validates demand for custom, commercially controlled models and Firefly Foundry. It does not disclose contract value, volume commitments or margins, so it is evidence of product demand—not quantified backlog. `(S: P11.)`

### Competitors are establishing credible alternative interfaces

Figma reported Q3 revenue of $391.4 million, up 43%, net-dollar retention of 131%, 16,566 customers above $10,000 ARR and 1,717 above $100,000. It said more than 65% of customers above $10,000 ARR used its agent weekly and more than 80% consumed AI credits. Figma also reported rapid MCP and write-back usage growth. `(S: P13.)`

Figma’s 80% quarterly gross margin and positive 12% non-GAAP operating margin show that a collaborative challenger can scale, although its GAAP operating loss and rising AI infrastructure expense show that competition and AI delivery are costly. Its results do not measure Adobe customer losses or establish market-wide share. `(S: P13 and P14.)`

Canva announced an integrated creative operating system, a professional Affinity photo/vector/layout suite described as free forever, and an AI design system producing editable rather than merely flattened results. It reports more than 250 million monthly users. This increases low-end and prosumer pricing pressure, but Canva provides no audited product-level migration rate from Adobe. `(S: P15 and P16.)`

Salesforce reported nearly $3.9 billion of Agentforce and Data 360 ARR, up over 210%, including more than $1.5 billion of Agentforce ARR. The definitions include Salesforce’s own portfolio and acquisitions and are not comparable to Adobe’s AI-first ARR. They nevertheless demonstrate aggressive enterprise-agent competition in customer-experience workflows. `(S: P17 and P18.)`

### Enterprise demand can partly decouple from low-end creation

Adobe reported more than 20% ending-ARR growth for AEM and agentic web applications, GenStudio, and AEP/native applications. Brand Visibility paid customers doubled sequentially, and management described strong enterprise retention. These are management measures rather than audited segment results, and Adobe no longer reports Digital Experience as a separate operating segment. `(S: P2 Note 15; P3 pp. 8–13; P22.)`

This evidence supports a distinct enterprise-refuge path: low-end creation can weaken without causing immediate company-wide displacement because Experience implementations, content governance, Acrobat workflows and custom commercial models have different customers and switching costs. Conversely, Digital Experience’s FY2025 gross margin was materially below Digital Media’s, so a mix shift toward enterprise Experience does not automatically preserve Adobe’s present owner-cash margin. `(S: P1 Note 15.)`

### Leadership, regulation and acquisitions are conditions, not outcomes

Anil Chakravarthy is due to become CEO on December 1, while Shantanu Narayen becomes executive chair. Steve Day remains interim CFO following Daniel Durn’s departure. Simultaneous CEO and CFO transition affects the execution probability of every operating path, but does not itself constitute an economically complete outcome. `(S: P20 and P21.)`

The DOJ settlement requires clearer annual-plan disclosures and easier cancellation. That may expose previously obscured churn and reduce contractual friction. It is treated inside every outcome rather than as an independent regulatory case because the settlement does not, by itself, specify the resulting customer-loss rate. `(S: P19.)`

Semrush and Topaz show continued willingness to buy AI, search-visibility and image-processing capabilities. No disclosed evidence supports a separate acquisition-led conglomerate outcome. W1 and W3 allow limited tuck-in reinvestment; a future major transaction must be added explicitly rather than assumed.

## Candidate disposition and outcome boundaries

| Candidate mechanism | Disposition | Reason |
|---|---|---|
| Freemium and partner distribution convert Adobe into the execution platform for creative and document agents | Retained as W1 | Supported by adoption, AI-first ARR growth, credits, custom models and broad integrations; paid conversion and partner economics remain unproved |
| Core professional workflows compound while AI is mostly an incremental feature rather than a new platform | Retained as W2 | Requires no abrupt competitive victory or failure and is consistent with current ARR, guidance, subscriptions and switching evidence |
| Low-end creation commoditizes, but enterprise Experience, Acrobat and governed custom models preserve growth | Retained as W3 | Canva/Figma pressure and different enterprise switching mechanisms support a distinct mix-shift path |
| AI-native and collaborative interfaces own the workflow, reducing Adobe to a replaceable tool or model endpoint | Retained as W4 | Supported by Adobe’s own substitution risks and competitor traction; distinct from mere slowing because interface ownership and bargaining power change |
| Default, restructuring or liquidation | Rejected | Current positive owner cash and substantial pro-forma liquidity provide no primary evidence for a solvency mechanism. W4 remains an operating-impairment outcome |
| Standalone macro, cyber, regulatory or international shock | Rejected as a separate outcome | These factors cross-cut all operating paths and therefore belong as conditions within them |
| Acquisition spree | Rejected as a separate outcome | No announced large pending transaction or quantified acquisition pipeline supports a complete independent path |
| Publishing & Advertising impairment cascade | Rejected as a separate outcome | The $70 impairment is real, but there is no disclosed evidence that P&A drives company-wide economics |
| Generic bull/base/bear growth ladder | Rejected | It changes magnitudes without identifying different causal mechanisms |

The tails do not overlap:

- W1 requires commercially successful conversion across both consumer/professional and enterprise distribution.
- W2 applies when Adobe’s core remains durable but AI conversion is incremental or slow.
- W3 requires meaningful low-end/creator commoditization offset by enterprise, document and governed-workflow strength.
- W4 requires erosion of Adobe’s professional or enterprise interface position, not merely slower growth.

If creator demand weakens but enterprise offsets it, the result belongs to W3. If both creator/professional and enterprise interface positions deteriorate, it belongs to W4.

## Economic sizing and financing

These ranges are forecast inputs for the model stage, not DCF results.

| ID | Years 1–5 revenue CAGR | Years 6–10 revenue CAGR | Normalized owner-cash margin | Financing and reinvestment assumed |
|---|---:|---:|---:|---|
| W1 | 10%–13% J | 7%–9% J | 32%–35% J | Normal WC; other acquisition reinvestment 0%–1% of revenue within the margin; existing debt refinanced or held with net borrowing approximately zero; no recurring major acquisition |
| W2 | 7%–10% J | 4%–6% J | 28%–32% J | Normal WC; other reinvestment 0%–1%; net borrowing zero; repurchases excluded from owner cash |
| W3 | 4%–7% J | 3%–5% J | 23%–28% J | Lower-margin enterprise mix and AI delivery cost; 1%–2% of revenue for tuck-in acquisition/implementation reinvestment within the margin; funded from operating cash, with net borrowing zero |
| W4 | 0%–3% J | (3)%–1% J | 14%–22% J | Repurchases cease; no acquisition reinvestment; net debt repayment of 0%–1% of revenue in years 1–5 is included; no default or restructuring assumed |

W1’s initial growth range is anchored around current 11.91% guided growth, but its longer durability requires paid conversion that is not yet disclosed. Its margin rises above the 30.73% normalized anchor only if usage pricing and operating leverage exceed inference costs and partner economics.

W2 centers on the current anchor while allowing compute costs and slower pricing to hold margins below historical software peaks. It has the highest probability because it requires continuation of existing professional renewal and subscription behavior without assuming either a platform breakthrough or broad displacement.

W3’s lower margin reflects Experience’s lower historical segment gross margin, enterprise service burden, additional AI compute and acquisition/implementation reinvestment. W4’s margin includes pricing loss, channel bargaining, stranded R&D and sales expense, and debt repayment. Any temporary cash release from deferred-revenue runoff should not be capitalized as a durable W4 margin.

## Probability judgments

The probabilities are unconditional subjective judgments based only on the primary evidence and sum exactly to **1.000**.

**W1 — 28%.** Supporting evidence includes greater than 150% AI-first ARR growth, accelerating Firefly credit revenue, enormous freemium reach, enterprise applications growing above 20%, custom-model demand and distribution through major AI interfaces. Contrary evidence is that AI-first ARR is presently only a little over 2.36% of total ARR, Adobe has withheld cohort conversion economics, partner arrangements disclose no commercial terms, and inference costs are already affecting cost of revenue. W1 gains weight if two or more quarters show simultaneous paid conversion, credit expansion and stable or improving gross margin.

**W2 — 42%.** This is the highest-probability outcome because current revenue guidance, 11.2% ARR growth, subscription visibility and narrow professional switching evidence support continued compounding without requiring a new causal breakthrough. Contrary evidence includes slowing ARR growth from prior periods, DOJ-mandated easier cancellation, free or AI-native alternatives and Figma’s enterprise traction. W2 loses probability to W1 if AI conversion becomes independently material and loses probability to W3/W4 if professional retention or pricing visibly erodes.

**W3 — 20%.** Canva’s free Affinity suite and AI reach, Figma’s growth and Adobe’s deliberate free-user expansion make low-end commoditization plausible. Adobe’s enterprise Experience growth, Acrobat reach, custom-model governance and installed integrations provide a distinct offset. Contrary evidence is that Adobe’s creative reach and partner integrations may prevent low-end deterioration, while Salesforce and Figma could also erode the proposed enterprise refuge. W3 is resolved by a sustained divergence between weak creator economics and resilient enterprise/document economics.

**W4 — 10%.** Adobe itself recognizes AI interfaces, browser/mobile applications and specialized competitors as substitutes. Figma, Canva and Salesforce demonstrate credible alternative workflows, while partner-owned interfaces could reduce Adobe’s direct customer relationship. The probability remains limited because Adobe retains a large paid base, cash generation, professional file/workflow compatibility, distribution reach and an ability to embed its capabilities in external agents. No primary evidence supports extending W4 into default or liquidation.

No earlier outcome probabilities existed, so there is no before-to-after outcome change log. The Topaz item above is a baseline correction, not an outcome change.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| W1 | Agent Platform | Adobe remains the professional system of record and converts freemium reach, credits, custom models and partner-agent distribution into paid demand. Revenue CAGR is 10%–13% in years 1–5 and 7%–9% in years 6–10; owner-cash margin 32%–35%. Net borrowing is approximately zero and other acquisition reinvestment is 0%–1% of revenue. | **28% J** | AI-first ARR, Firefly credits, enterprise applications and MAU are growing rapidly, and Adobe is integrated across major agent surfaces. Conversion, partner economics and compute margin remain undisclosed. | FY2027–FY2028 quarterly and annual evidence showing paid freemium conversion, partner-sourced revenue, credit usage, AI gross-margin behavior and durable double-digit total ARR growth |
| W2 | Core Compounding | Professional Creative and Acrobat switching and renewal support growth while AI revenue mostly offsets compute and seat-substitution pressure rather than creating a new platform. Revenue CAGR is 7%–10% in years 1–5 and 4%–6% in years 6–10; owner-cash margin 28%–32%. Net borrowing is zero. | **42% J** | Current guidance, ARR and subscriptions support continuation; it requires neither unproved conversion success nor abrupt competitive displacement. Risks are easier cancellation, slowing ARR and free alternatives. | FY2027–FY2029 revenue, ARR, RPO, price realization and gross-margin trends showing stable core economics but no separately material platform conversion |
| W3 | Enterprise Refuge | Low-end and prosumer creation commoditizes, but Acrobat, Experience implementations, governed content, custom models and enterprise agents preserve growth through a mix shift. Revenue CAGR is 4%–7% in years 1–5 and 3%–5% in years 6–10; owner-cash margin 23%–28%. Tuck-in reinvestment of 1%–2% of revenue is internally funded. | **20% J** | Canva and Figma support creator pressure, while Adobe’s enterprise applications and Brand Visibility show separate demand. Lower Experience margins and enterprise competition limit economics. | FY2027–FY2029 creator paid-user/pricing evidence versus Experience, Acrobat and custom-model ARR, retention, gross margin and disclosed competitor migrations |
| W4 | Interface Displacement | Conversational, collaborative and free interfaces become the principal system of record; Adobe becomes a lower-bargaining-power tool or model endpoint and loses professional as well as enterprise workflow control. Revenue CAGR is 0%–3% in years 1–5 and (3)%–1% in years 6–10; owner-cash margin 14%–22%. Buybacks cease and net debt repayment is 0%–1% of revenue in years 1–5. | **10% J** | Adobe’s filings acknowledge substitution and low broad-market entry barriers; competitors show real usage and revenue traction. Adobe’s installed workflows, cash generation and broad distribution argue against a higher probability or a solvency outcome. | Four consecutive quarters, by FY2028–FY2029, of weakening total ARR/RPO, paid professional usage or renewal, enterprise losses and margin compression alongside verified migration to competitor interfaces |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Freemium conversion and paywall timing | Analyst Q&A; management | Adobe deliberately expanded free access, reported over 100 million Creative freemium MAU and did not disclose conversion cohorts or payback. `(P3, P5, P6.)` | **Drives W1; conditions W2.** Conversion with attractive serving economics is the main distinction between platform success and incremental core compounding. |
| Analyst-proposed approximately $500 million ARR effect from freemium and deferred pricing | Q2 analyst Q&A | Management confirmed the mechanisms but did not confirm the analyst’s amount. `(P5.)` | **Rejected as an amount.** No analyst estimate entered the economics or probability; the underlying conversion and pricing topics remain conditions. |
| Creative Cloud packaging and pricing optimization | Analyst Q&A; management | Adobe deferred certain optimizations and said they would occur later, without quantifying price realization or churn. `(P5.)` | **Conditions W1 and W2.** Successful price realization supports both; churn or downgrades shift weight toward W3/W4. |
| AI credits, Firefly usage and video economics | Analyst Q&A; management | Firefly application/credit ARR grew over 40% sequentially, but subscription cost and AI inference expense increased. `(P2, P3.)` | **Drives W1; conditions all outcomes.** Usage must produce owner cash after inference, licensed-model and distribution cost. |
| AI-first ARR growth | Management | AI-first ARR exceeded $650 million and grew over 150%, but was only a little over 2.36% of total ARR. `(P3, P4; D.)` | **Drives W1; conditions W2.** Strong evidence of demand, insufficient current scale to settle platform economics. |
| RPO and current RPO growth | Q3 analyst Q&A; management | RPO was $22.16 billion, up 8%; current RPO grew 9%. `(P2–P4.)` | **Conditions W1 and W2.** Provides revenue visibility but does not disclose renewal quality or AI conversion. |
| Google, ChatGPT, Claude and Microsoft distribution | Company and partner announcements; news | Adobe tools are being exposed through major external AI surfaces; no minimum commitments, referral conversion or revenue shares were disclosed. `(P7–P10.)` | **Drives W1 or W4.** Adobe may become the execution layer, or the interface owner may capture customer control and economics. |
| Disney Firefly Foundry alliance | Company announcement | Multi-year custom-model collaboration is disclosed, but contract value, minimum usage and margins are not. `(P11.)` | **Conditions W1 and W3.** Validates governed custom-model demand; economics remain unverified. |
| Brand Visibility and generative-search monitoring | Management and company announcement | Adobe reported paid-customer growth and integration of Semrush data, without standalone revenue or margin. `(P3, P22.)` | **Conditions W1 and W3.** It can extend Experience into agentic discovery, but evidence is not sufficient for a separate outcome. |
| Topaz acquisition and on-device models | Company announcement | Acquisition closed September 23 for approximately $340 million, primarily cash; Topaz brings image models, customers and on-device technology. `(P2, P12.)` | **Conditions W1/W3 and corrects liquidity.** Product integration may strengthen Adobe; no acquired revenue or return data support a separate outcome. |
| Figma enterprise and agent growth | Competitor announcement and filing | Q3 revenue grew 43%, NDR was 131%, and enterprise customers showed broad agent and credit use; AI infrastructure cost also rose. `(P13, P14.)` | **Conditions W3 and drives W4.** Demonstrates credible workflow and enterprise competition, but not verified Adobe customer loss. |
| Canva Creative OS, free Affinity and AI 2.0 | Competitor announcements | Canva joined professional photo/vector/layout tools to its suite, made Affinity free, and disclosed over 250 million MAU and editable AI design. `(P15, P16.)` | **Drives W3; conditions W4.** Direct evidence of low-end pricing and interface pressure; migration from Adobe remains unquantified. |
| Salesforce Agentforce and Data 360 | Competitor announcement and filing | Salesforce reported substantial AI/data ARR and enterprise growth; definitions are not comparable to Adobe’s AI-first ARR. `(P17, P18.)` | **Conditions W3/W4.** Establishes enterprise-agent competition but supplies no Adobe win/loss rate. |
| CEO and CFO transitions | Management and SEC filings; analyst Q&A | CEO transition is effective December 1 and the CFO remains interim. `(P20, P21.)` | **Conditions every outcome.** Execution and capital allocation affect paths but do not form a standalone operating mechanism. |
| DOJ subscription settlement | Regulator and news | Adobe agreed to penalties, service consideration and injunctions requiring clearer consent, disclosures and cancellation. `(P19.)` | **Conditions W2–W4.** Easier cancellation may reveal churn; the settlement does not specify an outcome-wide customer-loss rate. |
| Acquisitions and capital allocation | Analyst Q&A; management; filings | Semrush and Topaz were completed, while Adobe continues repurchases; management gave no quantified acquisition pipeline or return target. `(P2, P5, P6, P12.)` | **Conditions W1/W3; acquisition-spree outcome rejected.** Any future major purchase must be separately evidenced and deducted as other reinvestment. |
| AI serving and model-development cost | Management and filings | Subscription cost rose partly from hosting/data-center and inference expense; R&D rose partly from AI training and model development. `(P2.)` | **Conditions every outcome.** It limits W1 margins, holds W2 near the current anchor and contributes to W3/W4 margin compression. |