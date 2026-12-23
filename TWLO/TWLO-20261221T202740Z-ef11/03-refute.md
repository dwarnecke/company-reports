# Twilio refutation · December 21, 2026

The probability-weighted fair value is **$104.83 per NYSE Class A share**, up **$0.04** from Model. Twilio’s own estimate of incremental carrier fees supersedes the earlier approximation. The independent rebuild reproduced all six original values to the cent before that correction. The evidence supports the six existing outcomes and their probabilities.

The valuation uses **162.101876 million diluted shares** (derived estimate), **$2,617.560 million of excess assets** (derived from filed balances and estimated fourth-quarter movements), and **15.65421% debt funding** (derived). The discount rate is **9.60%**, the sum of the latest official 10-year nominal par yield I could verify, **4.98% on December 18**, and Damodaran’s **4.62%** December 1 trailing-12-month implied U.S. premium with adjusted payout. All sources were retrieved December 21, 2026. Dollar figures are USD millions unless shown per share. [U.S. Treasury, Daily Treasury Par Yield Curve CMT Rates, December 18 row](https://home.treasury.gov/?trk=organization_guest_main-feed-card-text), [Damodaran, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Twilio Q3 Form 10-Q, cover, balance sheet and Notes 8 and 11–15](https://www.sec.gov/Archives/edgar/data/1447669/000144766926000110/twlo-20260930.htm).

## Findings and working

**Independent reconstruction.** I rebuilt revenue from volume, price and fees, then applied direct product costs, R&D, sales and marketing, G&A, SBC, depreciation and cash tax. I calculated reinvestment from the change in reconstructed operating capital and checked the equity and debt roll against that balance each year. No prior forecast schedule was used as an input. In F, the independent recovery bridge gives **$1,022.56m** of realized assets against **$1,545.00m** of claims and wind-down costs at the third anniversary. The unfloored present value is **−$2.45 per share** and common recovery is **$0.00**. [Twilio Q3 Form 10-Q, statements of operations and cash flows, and Notes 4–8 and 10–14](https://www.sec.gov/Archives/edgar/data/1447669/000144766926000110/twlo-20260930.htm). [PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/TWLO/TWLO-20261221T202740Z-ef11/workings/03-refute-rebuild.ps1).

**The terminal financing convention is the largest verified modeling limitation.** In A, P10 closes with **$1,189.1m** of debt and P11 borrows **$86.4m**, so opening-debt interest rises from **$72.5m** in P11 to **$77.8m** in P12. That is **7.3%** growth, versus the **3%** implicit in applying one growth rate to all terminal owner cash flow. The same mismatch occurs in A–E. I rolled debt, interest and taxes forward separately and verified the result against the closed-form financing adjustment. On the corrected inputs, that diagnostic reduces weighted value by **$1.03 per share**. The final valuation uses the prescribed single Gordon formula. [Twilio Q3 Form 10-Q, Note 8, maturities and coupons](https://www.sec.gov/Archives/edgar/data/1447669/000144766926000110/twlo-20260930.htm).

**The P1 anchor and later sizes hold up.** P1 includes ten days of FY2026 at the **$1,600m** Q4 midpoint and the remaining interval through December 21, 2027. Q3 sales annualized were **$6,238.1m**. Management’s preliminary FY2027 outlook was at least **10% organic revenue growth** and at least **$1,350m** each of non-GAAP operating income and company-defined free cash flow. As a check, I added forecast SBC and acquired amortization to P1 EBIT along with a judgment of **$48m** for other exclusions, four times the Q4 estimate. C and E fall modestly below the operating-income outlook because of early pricing or access pressure. Management’s organic definition also adjusts acquisitions and ages carrier fees back into growth, so the model’s fee split cannot reproduce it precisely. [Twilio Q3 earnings release, Outlook and reconciliation](https://www.sec.gov/Archives/edgar/data/1447669/000144766926000106/twloq326ex991.htm), [Twilio Q3 earnings call, Aidan Viggiano’s prepared FY2027 outlook, transcript lines 238–251](https://www.roic.ai/quote/VIE-TWLO/transcripts/2026-year/3-quarter).

| ID | P1 sales above Q3 run rate | P1 adjusted EBIT check | Rebuilt P5 / P10 revenue | Difference from Research size, P5 / P10 |
|---|---:|---:|---:|---:|
| A | 8.61% | 1,373.4 | 9,336.2 / 12,862.9 | −1.72% / −2.55% |
| B | 11.94% | 1,384.1 | 12,325.0 / 21,616.1 | +1.86% / +2.93% |
| C | 6.51% | 1,311.9 | 7,071.9 / 8,854.5 | +10.50% / +10.68% |
| D | 8.26% | 1,364.4 | 7,516.3 / 10,375.7 | +1.57% / +0.73% |
| E | 6.94% | 1,316.8 | 6,248.9 / 8,463.7 | +4.15% / +1.97% |

**The causes and moat survive the challenge.** M1, embedded production workflows, has value for customers with production code, registered senders and established failure handling. Customers can also move routing upstream or operate multiple providers, and Google’s RCS directory lists competing integrators in the same markets. Paid orchestration can raise B’s margin even with competition. Evidence of durable excess returns on *new* deployments is still missing. Historical pretax returns on average book operating capital were **−13.66%, −0.88% and +2.60%** in FY2023–25, so the audit found no basis for raising any terminal return above **9.60%**. The resulting **31.25% of NOPAT** terminal reinvestment is an economic model requirement. Product-level capital and marginal returns are unreported. C, D and E remain distinct because route repricing, removal of authentication events and loss of network access cut cash flows through different mechanisms. F models a creditor resolution. [Google, RCS for Business partner directory, Twilio, Infobip and Sinch entries](https://rcsforbusiness.google/find-a-partner/), [Twilio FY2025 Form 10-K, Items 7–8](https://www.sec.gov/Archives/edgar/data/1447669/000144766926000021/twlo-20251231.htm), [Twilio FY2023 Form 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/1447669/000144766924000022/twlo-20231231.htm).

I found no operating disclosure after the valuation cutoff that changed a case. The December 17 insider filings document individual awards and transactions. They cannot reconcile company-wide December issuance, dilution or buybacks, so **162.101876 million** remains a point estimate. Product contract margins, December liquidity, tax pools by legal entity and Syniverse’s common-equity recovery also remain estimated. [Twilio SEC filing index, December entries](https://investors.twilio.com/financial-information/sec-filings), [Twilio December 17 Form 4, table and footnotes](https://investors.twilio.com/node/15156/html), [Twilio Q3 Form 10-Q, Notes 13–15](https://www.sec.gov/Archives/edgar/data/1447669/000144766926000110/twlo-20260930.htm).

## Outside views

I recorded the independent findings and ran the first rebuild before reviewing outside valuations. The strongest accessible cases tested software attachment on the upside and whether large platforms would buy only commodity transport on the downside.

| View and date | Cash-flow basis, horizon, shares and discount rate | Primary-source test |
|---|---|---|
| **Argus, November 3.** DCF in the **$500s**, blended value in the **$380s**, 12-month target **$320**. | Uses FY2026–27 adjusted EPS in its multiple comparison and separately quotes discounted free cash flow. It does not publish the DCF’s forecast horizon, share count, discount rate or SBC bridge. | Twilio reports stronger usage and describes paid add-ons. The Q3 reconciliation shows that adjusted income excludes material SBC. B captures the paid-add-on thesis. The public note does not establish how its DCF converts that evidence into owner cash flow. [Argus Market Update, November 3, pp. 19–22, Twilio thesis and Valuation](https://public.fidelityresearch.com/NationalFinancialNet/Api/PDF?doctag=MU_100_20261103&feedID=1463&versionTag=48749MU#page=19), [Twilio Q3 earnings release, GAAP-to-non-GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1447669/000144766926000106/twloq326ex991.htm). |
| **HSBC, October, as reported by Investing.com.** Even its favorable Muse traffic case adds only **$49.2m** of annual revenue and about **$14** per share in its framework. | A product-level revenue and valuation estimate. The public account gives call-frequency assumptions and cites a forward P/E, with no cash-flow horizon, diluted share count or discount rate for the $14 increment. | Meta distributes Muse in its own app and WhatsApp and is developing an open agent protocol. OpenAI’s SIP setup supports a buyer choosing its telephony vendor. Those facts establish the routing alternatives behind C. They do not establish Meta’s provider allocation, net contract rates or volume to Twilio. The UK CMA interim order also shows that platform exclusion faces regulatory limits. [Investing.com, HSBC’s Muse argument](https://www.investing.com/news/stock-market-news/hsbc-cuts-twilio-to-reduce-says-muse-rally-has-gone-too-far-4917678), [Meta, Introducing Muse, availability](https://about.fb.com/news/2026/09/introducing-muse-personal-ai-agent/), [Meta Q3 call, p. 13, Personal Agent Protocol](https://s21.q4cdn.com/399680738/files/content_files/META-Q3-2026-Earnings-Call-Transcript.pdf#page=13), [UK CMA, December 14 interim measures](https://www.gov.uk/government/news/cma-orders-meta-to-allow-rival-ai-agents-access-to-whatsapp). |
| **ValueInvesting.io, December 10.** Five-year central DCF **$141.27**, low endpoint **$81.50**, and ten-year central DCF **$225.30**. | Midyear-discounted enterprise cash flow, followed by a net-debt bridge and division by **154.73m basic shares**. A nearby detailed five-year snapshot shows **7.5% central WACC**, a **6.0–9.1%** range and a **3–5%** terminal growth range. The December summary does not specify the exact input combination for $81.50. | Its lower endpoint is a valuation sensitivity with no separate operating cause. Twilio’s cover supports its basic count, while Note 13 shows material diluted equivalents. Both the valuation date and the discount and share bases differ from this run. [ValueInvesting.io, December 10 Valuation Summary](https://valueinvesting.io/TWLO/valuation/intrinsic-value), [five-year DCF inputs](https://valueinvesting.io/TWLO/valuation/dcf-growth-exit-5y), [DCF methodology](https://valueinvesting.io/docs/dcf), [Twilio Q3 Form 10-Q, cover and Note 13](https://www.sec.gov/Archives/edgar/data/1447669/000144766926000110/twlo-20260930.htm). |
| **New Constructs, October 8, 2024.** Its short thesis emphasized cash burn and poor returns. The update removed Twilio from its cash-burn list and retained the negative return argument. | Company-specific short research based on economic NOPAT, ROIC and free cash flow. Its Twilio section supplies no current comparable per-share cash-flow valuation, share count, horizon or discount rate. The financial evidence predates the valuation by over two years. | The returns critique remains relevant to terminal reinvestment. The cash-burn premise has weakened. Twilio reported **$914.755m** of operating cash flow and **$60.136m** in capex through September 2026, with SBC still a material economic expense. F remains a compound operating and funding failure. [New Constructs, Back from the Dead, Twilio section](https://www.newconstructs.com/wp-content/uploads/2024/10/Back-from-the-Dead-Updating-the-Zombie-Stock-List.pdf#page=6), [Twilio Q3 Form 10-Q, cash flows and Note 12](https://www.sec.gov/Archives/edgar/data/1447669/000144766926000110/twlo-20260930.htm). |

## Corrected schedules

Twilio’s CFO put FY2026 incremental pass-through carrier fees at **approximately $245m**. I reduced the zero-contribution fee base by **$1m** and assigned the residual to transport, preserving the consolidated FY2026 sales anchor. The filed nine-month contribution was **$167.8m**. The resulting **$77.2m** Q4 residual is consistent with management’s rounded **approximately $75m** Q4 statement. The transport and fee lines compound separately, so the small starting-mix change affects all five going-concern values. [Twilio Q3 call, Aidan Viggiano’s FY2026 outlook, lines 238–244](https://www.roic.ai/quote/VIE-TWLO/transcripts/2026-year/3-quarter), [Twilio Q3 Form 10-Q, Item 2, nine-month revenue discussion](https://www.sec.gov/Archives/edgar/data/1447669/000144766926000110/twlo-20260930.htm).

Each cell shows **revenue / EBIT / normalized net income to common / owner cash flow**. The [line-item schedule](/C:/Users/Dylan/projects/company-reports/TWLO/TWLO-20261221T202740Z-ef11/workings/03-refute-independent-paths.csv) includes the corresponding costs, capital, financing and balances.

| P | A | B | C | D | E |
|---:|---|---|---|---|---|
| 1 | 6,775.3 / 646.9 / 569.5 / 476.1 | 6,983.0 / 627.4 / 549.8 / 415.4 | 6,644.5 / 598.0 / 522.3 / 451.3 | 6,753.7 / 640.0 / 562.9 / 477.1 | 6,671.2 / 597.1 / 521.3 / 432.6 |
| 2 | 7,325.5 / 715.6 / 633.4 / 555.9 | 8,020.6 / 760.2 / 674.0 / 525.3 | 6,806.8 / 567.5 / 491.2 / 410.6 | 6,928.1 / 645.1 / 566.2 / 498.1 | 6,060.9 / 192.9 / 128.7 / 15.0 |
| 3 | 7,468.2 / 619.4 / 538.4 / 498.0 | 8,704.8 / 719.7 / 630.6 / 505.0 | 6,520.1 / 380.4 / 309.1 / 327.4 | 6,455.4 / 500.9 / 426.7 / 480.1 | 5,382.1 / −86.9 / −146.4 / −49.7 |
| 4 | 8,441.5 / 1,086.5 / 977.2 / 869.4 | 10,419.3 / 1,394.3 / 1,269.6 / 1,061.3 | 6,773.8 / 648.2 / 552.6 / 589.6 | 6,876.5 / 849.7 / 750.9 / 763.5 | 5,711.3 / 412.4 / 320.9 / 475.3 |
| 5 | 9,336.2 / 1,462.4 / 1,290.1 / 1,167.5 | 12,325.0 / 2,069.8 / 1,748.2 / 1,489.6 | 7,071.9 / 820.1 / 719.4 / 678.6 | 7,516.3 / 1,131.4 / 1,022.3 / 942.2 | 6,248.9 / 737.8 / 638.0 / 571.1 |
| 6 | 10,150.3 / 1,778.6 / 1,397.0 / 1,273.8 | 14,441.3 / 2,776.7 / 2,128.3 / 1,825.2 | 7,444.9 / 941.4 / 817.3 / 757.3 | 8,200.9 / 1,370.8 / 1,145.8 / 1,048.0 | 6,751.2 / 978.9 / 848.6 / 776.3 |
| 7 | 10,932.6 / 2,085.7 / 1,585.2 / 1,458.1 | 16,648.0 / 3,542.1 / 2,635.8 / 2,304.9 | 7,815.2 / 1,049.9 / 850.4 / 784.2 | 8,813.5 / 1,595.7 / 1,206.2 / 1,110.0 | 7,246.0 / 1,124.8 / 986.1 / 903.5 |
| 8 | 11,662.0 / 2,094.7 / 1,544.5 / 1,414.7 | 18,796.8 / 3,817.6 / 2,823.0 / 2,473.8 | 8,170.4 / 1,019.6 / 759.2 / 697.1 | 9,394.2 / 1,610.3 / 1,208.4 / 1,109.3 | 7,710.1 / 1,125.6 / 916.3 / 834.5 |
| 9 | 12,322.9 / 2,194.5 / 1,601.7 / 1,493.8 | 20,616.8 / 4,167.2 / 3,083.8 / 2,795.7 | 8,525.6 / 1,061.4 / 765.9 / 710.8 | 9,921.2 / 1,699.4 / 1,246.7 / 1,163.6 | 8,123.7 / 1,188.0 / 888.4 / 821.7 |
| 10 | 12,862.9 / 2,273.0 / 1,660.0 / 1,570.5 | 21,616.1 / 4,320.3 / 3,196.9 / 3,016.6 | 8,854.5 / 1,099.2 / 794.6 / 742.9 | 10,375.7 / 1,777.6 / 1,285.6 / 1,213.0 | 8,463.7 / 1,241.9 / 901.0 / 846.0 |

| ID | P11 net income | P11 net investment | P11 net borrowing | P11 owner cash flow | PV of P1–P10 | PV of terminal value |
|---|---:|---:|---:|---:|---:|---:|
| A | 1,710.6 | 551.7 | 86.4 | 1,245.3 | 6,080.8 | 7,544.4 |
| B | 3,293.2 | 1,048.5 | 164.1 | 2,408.8 | 8,763.3 | 14,593.2 |
| C | 796.6 | 266.8 | 41.8 | 571.6 | 3,633.0 | 3,463.1 |
| D | 1,325.1 | 431.4 | 67.5 | 961.2 | 5,056.4 | 5,823.3 |
| E | 897.9 | 301.4 | 47.2 | 643.7 | 3,082.6 | 3,899.7 |

## Futures

| Story | Assumption it breaks | Strongest evidence today, cited | Outcome that covers it or finding |
|---|---|---|---|
| Agent identity, consent and audit history make Twilio the system of record. | Orchestration earns an ordinary return on new capital at maturity. | Twilio has a private beta and offers open-source, self-hostable Agent Connect. Enterprise lock-in and paid deployment economics are unproven. [Twilio, Agent Identity Overview and availability](https://www.twilio.com/docs/agent-identity/overview), [Twilio, Agent Connect launch and deployment](https://www.twilio.com/en-us/blog/products/launches/agent-connect). | B covers paid adoption. F2 tests the stronger mandatory-layer claim. |
| Carrier-backed identity recaptures transactions lost to passwordless login. | Paid verification shrinks when SMS codes disappear. | FIDO documents customer SMS savings. Twilio offers a carrier-backed alternative within Verify, subject to coverage. [FIDO Alliance, Passkey Index 2026, customer SMS savings](https://fidoalliance.org/passkey-index-2026/), [Twilio, Verify Silent Network Auth, coverage](https://www.twilio.com/docs/verify/sna). | D covers substitution and surviving verification. Modest recapture also fits A. |
| Large agents own consent and routing, then buy commodity capacity or use their own channels. | Transport retains pricing and share as agent traffic grows. | SIP lets a buyer choose providers. Meta can keep interactions on WhatsApp. UK interim measures restrain exclusion of rival agents. [OpenAI, Telephony and SIP, provider setup](https://developers.openai.com/api/docs/guides/voice-sip), [Meta, Introducing Muse, WhatsApp access](https://about.fb.com/news/2026/09/introducing-muse-personal-ai-agent/), [UK CMA, December 14 interim directions](https://www.gov.uk/government/news/cma-orders-meta-to-allow-rival-ai-agents-access-to-whatsapp). | C covers lower net take through routing bypass. |
| Network enforcement drives customers to reroute, then cash collateral and lawsuits tighten funding. | Route restrictions remain contained and refinancing stays open. | The FCC previously warned Twilio and in September 2026 ordered disconnections of other providers. The Virginia case adds litigation exposure. [FCC Twilio warning, pp. 1–3](https://docs.fcc.gov/public/attachments/DOC-390811A1.pdf), [FCC September 2026 notice, pp. 1–2](https://docs.fcc.gov/public/attachments/DOC-424692A1.pdf), [Virginia district court, December 2026 opinion, discussion and conclusion](https://law.justia.com/cases/federal/district-courts/virginia/vawdce/6%3A2025cv00116/137374/99/). | E covers restrictions with operating recovery. F covers a compound funding failure. |
| Reuse of software reduces growth investment, or repeated acquisitions and equity pay consume the gains. | The terminal reinvestment requirement captures mature economics. | Historical capex is modest, but expensed engineering and equity compensation are material and acquisitions have produced impairments. [Twilio FY2025 Form 10-K, financial statements and goodwill and stock-compensation notes](https://www.sec.gov/Archives/edgar/data/1447669/000144766926000021/twlo-20251231.htm). | F4–F5. No evidence establishes an additional standalone path with a different valuation. |

## Findings

| ID | Type | Finding and source | Disposition | Signed effect per share on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | Post-P11 debt interest diverges from constant-growth interest under the required Gordon convention. [Twilio Q3 Form 10-Q, Note 8](https://www.sec.gov/Archives/edgar/data/1447669/000144766926000110/twlo-20260930.htm). | Partly confirmed | |
| F2 | Assumption | A mandatory, proprietary agent-identity layer is unproven. [Twilio, Agent Identity Overview](https://www.twilio.com/docs/agent-identity/overview). | Rejected | |
| F3 | Assumption | The bypass, authentication and access outcomes have distinct causes and evidence. [OpenAI SIP](https://developers.openai.com/api/docs/guides/voice-sip), [FIDO Passkey Index](https://fidoalliance.org/passkey-index-2026/), [FCC disconnect notice](https://docs.fcc.gov/public/attachments/DOC-424692A1.pdf). | Rejected | |
| F4 | Assumption | Switching costs protect some embedded workflows, with insufficient evidence for a company-wide excess return past P10. [Google RCS partner directory](https://rcsforbusiness.google/find-a-partner/), [Twilio FY2025 Form 10-K, Items 7–8](https://www.sec.gov/Archives/edgar/data/1447669/000144766926000021/twlo-20251231.htm). | Partly confirmed | |
| F5 | Assumption | P1, the P5 and P10 sizes, and the available as-of filings give no basis for revising the operating paths or probabilities beyond F6. [Twilio Q3 release, Outlook](https://www.sec.gov/Archives/edgar/data/1447669/000144766926000106/twloq326ex991.htm), [Twilio SEC filing index](https://investors.twilio.com/financial-information/sec-filings). | Rejected | |
| F6 | Assumption | The CFO’s FY2026 estimate supersedes the starting carrier-fee proxy. [Twilio Q3 call, CFO FY2026 outlook](https://www.roic.ai/quote/VIE-TWLO/transcripts/2026-year/3-quarter). | Confirmed | **+$0.04** |
| F7 | Outside discrepancy | Argus makes a testable software adoption case, with insufficient public DCF details to establish its valuation premium. Direct analyst research. [Argus, Valuation, p. 22](https://public.fidelityresearch.com/NationalFinancialNet/Api/PDF?doctag=MU_100_20261103&feedID=1463&versionTag=48749MU#page=22). | Rejected | |
| F8 | Outside discrepancy | HSBC’s bypass mechanism is supported. Specific Muse economics remain unverified. Public secondary account of analyst research. [Investing.com, HSBC’s Muse analysis](https://www.investing.com/news/stock-market-news/hsbc-cuts-twilio-to-reduce-says-muse-rally-has-gone-too-far-4917678). | Partly confirmed | |
| F9 | Outside discrepancy | The lower outside valuations rely on a different discount and share basis or use older cash-burn evidence. The public DCF tool is partly reproducible and the historical short report is dated. [ValueInvesting.io, Valuation Summary](https://valueinvesting.io/TWLO/valuation/intrinsic-value), [New Constructs, Twilio section](https://www.newconstructs.com/wp-content/uploads/2024/10/Back-from-the-Dead-Updating-the-Zombie-Stock-List.pdf#page=6). | Rejected | |

## Workings

| Outcome | Modeled value | Independently recomputed value after F6 |
|---|---:|---:|
| A Channel Transition | $100.16 | $100.20 |
| B Orchestration Adoption | $160.18 | $160.23 |
| C Routing Unbundled | $59.89 | $59.92 |
| D Authentication Bypass | $83.23 | $83.26 |
| E Access Restricted | $59.20 | $59.22 |
| F Creditor Restructuring | $0.00 | $0.00 |

## Consensus

I rebased the December-year GAAP consensus by adding `10/92 × (prior Q4 − current Q4)` to each fiscal-year estimate and dividing rebased net income by this run’s diluted shares. MarketScreener’s FY2027/FY2028 consensus inputs are **$6,776m/$7,509m revenue** and **$555.6m/$738.0m net income**. Its Q4 2026 and 2027 estimates are **$1,604m/$1,769m revenue** and **$108.4m/$146.7m net income**. I estimated the missing Q4 2028 stub as the annual estimate less the first three quarterly estimates, yielding **$2,005m revenue** and **$182.2m net income**. Annual and quarterly analyst panels can differ. F has a recovery waterfall with no operating earnings schedule. The weighted operating diagnostic assigns its 1% weight zero revenue and earnings. [MarketScreener, Twilio Projected Income Statement, annual and quarterly net sales and net income rows](https://www.marketscreener.com/quote/stock/TWILIO-INC-28734706/finances/).

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 to December 21, 2027 | Rebased GAAP consensus | 6,758.1 | 551.4 | $3.40 |
| P1 | Weighted model | 6,733.5 | 549.2 | $3.39 |
| P1 | A, most likely | 6,775.3 | 569.5 | $3.51 |
| P2 to December 21, 2028 | Rebased GAAP consensus | 7,483.3 | 734.1 | $4.53 |
| P2 | Weighted model | 7,257.9 | 589.0 | $3.63 |
| P2 | A, most likely | 7,325.5 | 633.4 | $3.91 |

The material gap is P2. The weighted forecast is **$225.4m lower on revenue** and **$145.1m lower on net income**. A accounts for much of the difference on its own. Its **1.50-point cyclical gross-margin charge** costs about **$110m before tax**. The access and substitution cases further reduce weighted results. The published GAAP series also uses its contributors’ tax and nonoperating-income assumptions, while the model normalizes cash tax and removes interest on excess cash. The comparison is diagnostic only. [MarketScreener, projected annual income statement](https://www.marketscreener.com/quote/stock/TWILIO-INC-28734706/finances/), [Twilio Q3 Form 10-Q, Notes 13–14 and statements of operations](https://www.sec.gov/Archives/edgar/data/1447669/000144766926000110/twlo-20260930.htm).

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| A | $113.27 | $89.92 | $96.71 | $104.96 |
| B | $184.89 | $140.96 | $153.46 | $167.25 |
| C | $66.03 | $55.07 | $58.28 | $62.41 |
| D | $93.39 | $75.28 | $80.61 | $86.00 |
| E | $65.94 | $53.91 | $57.43 | $61.20 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F6 | A | 0.45 → 0.45 | $100.16 → $100.20 |
| F6 | B | 0.25 → 0.25 | $160.18 → $160.23 |
| F6 | C | 0.15 → 0.15 | $59.89 → $59.92 |
| F6 | D | 0.10 → 0.10 | $83.23 → $83.26 |
| F6 | E | 0.04 → 0.04 | $59.20 → $59.22 |

**Weighted fair value is $104.83 per share.** Probabilities sum to **1.00**. The printed outcome values and JSON both recompute to **$104.83030** before rounding.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Channel Transition | 0.45 | $100.20 |
| B | Orchestration Adoption | 0.25 | $160.23 |
| C | Routing Unbundled | 0.15 | $59.92 |
| D | Authentication Bypass | 0.10 | $83.26 |
| E | Access Restricted | 0.04 | $59.22 |
| F | Creditor Restructuring | 0.01 | $0.00 |

```json
[
  {"name": "Channel Transition", "probability": 0.45, "fair_value": 100.20},
  {"name": "Orchestration Adoption", "probability": 0.25, "fair_value": 160.23},
  {"name": "Routing Unbundled", "probability": 0.15, "fair_value": 59.92},
  {"name": "Authentication Bypass", "probability": 0.10, "fair_value": 83.26},
  {"name": "Access Restricted", "probability": 0.04, "fair_value": 59.22},
  {"name": "Creditor Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```