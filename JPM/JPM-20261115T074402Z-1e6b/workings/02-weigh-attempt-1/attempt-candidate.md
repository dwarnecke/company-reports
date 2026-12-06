# JPMorgan Chase & Co. — Weigh stage

**Security:** JPMorgan Chase & Co. common stock, NYSE: JPM.  
**Valuation date:** November 15, 2026, from PowerShell `Get-Date`; exact reading 2026-11-15 02:08:57 CST.  
**Evidence retrieval:** November 15, 2026, through 02:09 CST.

Facts, derived amounts and judgments are identified below. No market quotation, analyst rating, price target, consensus forecast or reverse DCF entered the outcome definitions or probabilities.

## Material correction to Research

The Research-stage statement that JPMorgan Chase Bank’s 2024 OCC trade-surveillance consent order remained open was **wrong**.

The OCC terminated the order on March 30, 2026, stating that safety, soundness and compliance no longer required its continued existence. [OCC, *Order Terminating the Consent Order*, AA-ENF-2026-17, p. 1](https://www.occ.gov/static/enforcement-actions/eaAA-ENF-2026-17.pdf). **Fact.**

A controls outcome is nevertheless retained at low probability because:

- The SEC entered a separate cease-and-desist order on October 2, 2026, finding supervision failures involving a statutorily disqualified person and security-based swaps. JPM self-reported and remediated, and the order imposed a censure and cease-and-desist obligation rather than a monetary penalty. [SEC, Exchange Act Release 106569, pp. 1–6](https://www.sec.gov/files/litigation/admin/2026/34-106569.pdf). **Fact.**
- The OCC’s October 2026 fair-access review found that all nine reviewed large banks had maintained problematic policies between 2020 and September 2025; further supervisory changes remain under consideration. The finding is industry-wide, not evidence that JPM alone will suffer a material restriction. [OCC, *Report on Large Banks’ Debanking Activities*, paragraphs 138–149](https://www.occ.gov/news-issuances/news-releases/2026/nr-occ-2026-90.html). **Fact.**
- JPM reports reasonably possible legal losses above reserves of $0–$1.3 billion, while some matters remain unquantifiable. [3Q26 Form 10-Q, Note 24, pp. 184–186](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). **Fact.**

This correction materially lowers the evidence for a broad controls constraint, but does not eliminate the tail.

## Baseline carried into the outcomes

### Normalized earnings starting point

The reported trailing-twelve-month bridge remains:

- Revenue: `182,447 + 157,355 − 136,649 = $203,153 million`.
- Net income applicable to common: `55,949 + 52,065 − 43,204 = $64,810 million`.
- Reported common-income margin: `64,810 / 203,153 = 31.9021%`.

The interim inputs are reported in JPM’s 3Q26 filing; 9M26/9M25 revenue was $157.355/$136.649 billion and common-attributable income was $52.065/$43.204 billion. [3Q26 Form 10-Q, consolidated results and Note 18, pp. 9 and 174](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). The fiscal-year inputs come from the [2025 Form 10-K, pp. 169–170](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). **Fact inputs; bridge and margin derived.**

Identified TTM pretax one-offs are:

| Item | Signed pretax amount |
|---|---:|
| Visa-share gain | +$4.600bn |
| Certain equity-investment gains | +$1.026bn |
| Investment-securities losses | −$1.061bn |
| Apple Card forward-commitment provision | −$2.200bn |
| Derived 4Q25 FDIC-assessment release | +$0.326bn |
| **Net pretax benefit** | **+$2.691bn** |

Sources are the [2025 Form 10-K, Corporate results and Notes 6 and 34](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm) and [3Q26 Form 10-Q, pp. 3 and 8–10](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). Individual reported amounts are **facts**; the TTM securities loss, FDIC release and net total are **derived**.

Using the 9M26 effective tax rate:

`$15.175bn tax / $68.129bn pretax income = 22.2739%`

the estimated after-tax one-off benefit is:

`$2.691bn × (1 − 22.2739%) = $2.092bn`

and normalized common income is:

`$64.810bn − $2.092bn = $62.718bn`

Normalized common-income margin is therefore:

`$62.718bn / $203.153bn = 30.8725%`

The tax inputs are reported in the [3Q26 Form 10-Q, income-tax table, p. 14](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). The normalization is a **derived estimate**, not a company non-GAAP measure.

### Bank-specific owner-cash convention

Industrial capex, working capital and net borrowing remain unsuitable without adjustment because loans, securities, deposits, repos and wholesale funding are operating balances for a bank. For this stage, the bridge used to size outcome economics is:

`normalized common income + D&A − maintenance capex − working-capital investment − CET1 retention + net borrowing`

with these explicit judgments:

- D&A less maintenance capex is set to zero until JPM separately discloses purchases of premises, equipment and software. This is a neutral convention, not a factual claim that the two amounts are equal.
- Industrial working-capital investment is zero/not meaningful.
- Required CET1 retained for RWA growth or regulatory buffers is “other identified reinvestment.”
- Net borrowing is zero because bank debt and deposits are operating funding.
- SBC remains an expense inside net income and is not added back.
- No liquidity balance or regulatory capital cushion is separately valued as an excess asset.

Thus the provisional bank owner-cash margin is:

`normalized common-income margin − required CET1-retention margin`

All stated owner-cash margins below are **judgment assumptions anchored to the 30.87% normalized starting margin and historical 2021–2025 margins**, not DCF results.

### Capital translation

At September 30, 2026:

- CET1 capital: $304.146 billion.
- Standardized RWA: $2,177.516 billion.
- Current required CET1 ratio: 11.5%.
- Derived current dollar requirement: `2,177.516 × 11.5% = $250.414bn`.
- Derived apparent cushion: `$304.146bn − $250.414bn = $53.732bn`.

[3Q26 Form 10-Q, Capital Risk Management, pp. 45–52](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). Reported balances and ratio are **facts**; dollar requirement and cushion are **derived**. The cushion is not freely distributable cash.

JPM estimates that the Basel III and GSIB reproposals together would increase required CET1 capital by approximately 4% relative to the current-rule 2028 requirement, before mitigation. [3Q26 Form 10-Q, “U.S. Basel III Finalization and GSIB Surcharge,” pp. 45–46](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). **Fact: company estimate.**

Applied mechanically to today’s 11.5% requirement, this means:

- Incremental required CET1: `$250.414bn × 4% = $10.017bn`.
- Equivalent ratio: `11.5% × 1.04 = 11.96%`.
- Remaining current-balance cushion: `$304.146bn − $260.431bn = $43.715bn`.

These are **derived illustrations**, not forecasts of the final rule. The filing does not say the CET1 ratio rises by four percentage points.

The calculations and exact probability check are reproducible in [02-weigh-outcomes.ps1](/C:/Users/Dylan/projects/company-reports/JPM/JPM-20261115T074402Z-1e6b/workings/02-weigh-outcomes.ps1).

## Targeted investigation

### Scale investments: compounding or defense

Evidence for compounding is unusually strong but not conclusive. From 2015 to 2025, JPM reports:

- U.S. retail-deposit share rising from 8.1% to 11.1%.
- Credit-card sales share from 20.9% to 23.6%.
- Markets revenue share from 9.3% to 11.8%.
- Treasury Services revenue share from 4.6% to 10.0%.
- Securities Services revenue share from 8.1% to 10.7%.
- Client assets from $2.3 trillion to $7.1 trillion.

[SEC-filed 2026 Company Update, Firm Overview, slide 3](https://www.sec.gov/Archives/edgar/data/19617/000162828026010693/firmoverview.htm). **Facts using company and cited third-party market-share data.**

JPM plans more than 160 branch openings and nearly 600 renovations in 2026. It identified $600 million of efficiencies, some AI-related, while increasing major-project spending by approximately $1.2 billion. [JPMorganChase, *2026 Company Update Transcript*, Firm Overview pp. 3–4](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/events/2026/jpmc-company-update-2026/company-update-full-event-transcript.pdf). **Management statements.**

The Security and Resiliency Initiative has produced $5 billion of committed equity investments and more than $230 billion of financing and facilitation in its first year. The headline $1.5 trillion is a ten-year amount to **facilitate, finance and invest**, not $1.5 trillion of JPM cash spending or balance-sheet assets. [JPMorganChase, *One year in, Security and Resiliency Initiative*, October 19, 2026](https://www.jpmorganchase.com/newsroom/press-releases/2026/one-year-security-resiliency-initiative-helping-strengthen-industries). **Fact.**

Contrary evidence is material:

- FY26 adjusted-expense guidance is $108.6 billion, versus $95.6 billion reported expense in 2025. Current guidance also calls for $106.2 billion of NII and a 3.2% Card net charge-off rate. [3Q26 Form 10-Q, Outlook, p. 8](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). **Management guidance.**
- Management says generative and agentic AI benefits are not yet observable in the financial statements and could take considerable time to appear. [3Q26 earnings transcript, pp. 8–9](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf). **Management statement.**
- Management explicitly says competitor strength has improved and the earlier tailwind from weak competitors has faded. [2026 Company Update transcript, Line-of-Business Q&A, pp. 8–9](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/events/2026/jpmc-company-update-2026/company-update-full-event-transcript.pdf). **Management judgment.**
- JPM’s 17% through-cycle ROTCE target remains unchanged because current 20% returns and record results are not assumed to persist in every environment. [SEC-filed 2026 Company Update, slides 17–20](https://www.sec.gov/Archives/edgar/data/19617/000162828026010693/firmoverview.htm). **Management target.**

The evidence therefore supports separate **Scale Compounding** and **Franchise Durability** outcomes rather than assuming every investment either succeeds or fails together.

### Distribution and AI disruption

Analysts repeatedly asked whether personal agents could accelerate deposit movement, weaken primary-bank status or disintermediate financial advice. JPM acknowledged that agents combine two real existing pressures: yield-seeking deposit flows and fintech customer experience. It also acknowledged that it may lose in areas such as rent payments, lower-income accounts and cross-border payments. [3Q26 earnings transcript, pp. 1–2; 2026 Company Update Q&A, pp. 22–23](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf). **Management statements.**

Evidence against rapid erosion includes 4% year-over-year CCB deposit growth, a large branch network, long-standing primary-bank relationships and the reported decade of market-share gains. Management also reports approximately $1.5 trillion of cash, HQLA and unencumbered marketable securities. [3Q26 Form 10-Q, pp. 6 and 53–55](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). **Facts.**

The uncertainty is therefore retained as a distinct **Distribution Erosion** mechanism, not assumed in the central outcome and not treated as an immediate liquidity-run scenario.

### Capital and liquidity constraints

The 4% proposed increase in required CET1 capital is manageable against the current balance-sheet cushion, but regulation is not the only demand on capital:

- Management says the CET1 ratio fell from about 15.7% to 13.9% while JPM funded organic RWA growth and repurchases.
- The 3Q26 repurchase was $1 billion versus a much higher recent cadence; management attributed the reduction principally to attractive organic deployment and keeping dry powder.
- Management’s approximate $30 billion “excess” estimate depends on uncertain final rules and is not treated as a separately valued asset.
- JPM says liquidity requirements are closer to binding than capital requirements and could constrain balance-sheet deployment.

[3Q26 earnings transcript, pp. 4–5](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf); [2026 Company Update transcript, Firm Overview pp. 4–5](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/events/2026/jpmc-company-update-2026/company-update-full-event-transcript.pdf). **Management statements.**

This supports a **Capital Constraint** outcome in which the franchise remains profitable but required retention and balance-sheet repricing reduce owner cash.

### Credit impairment versus resolution

Credit risks identified by management include:

- Looser covenants, greater payment-in-kind usage and priming of existing lenders.
- Consumer credit dependence on continued labor-market strength.
- Private-credit stress potentially spreading across the broader public and private credit system in a downturn.
- Hedge-fund leverage and AI-infrastructure financing concentration.
- AI disruption of software borrowers.

[3Q26 earnings transcript, pp. 6 and 10–12](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf); [2026 Company Update transcript, CIB Q&A pp. 11–17 and CEO Q&A pp. 22–23](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/events/2026/jpmc-company-update-2026/company-update-full-event-transcript.pdf). **Management statements.**

The Federal Reserve’s 2026 severely adverse test provides the best primary quantitative boundary:

- $96.9 billion of nine-quarter loan losses, including $34.4 billion in cards and $28.4 billion in C&I.
- $95.0 billion of provisions, $8.9 billion of trading/counterparty losses and $13.6 billion of other losses.
- Approximately zero cumulative pretax income.
- CET1 falls from 14.6% to a 12.6% minimum and recovers to 15.0% by 2028Q1 under the prescribed capital-action assumptions.

[Federal Reserve, *2026 Stress Test Results*, Table A.17, pp. 44–45](https://www.federalreserve.gov/publications/files/2026-dfast-results-20260624.pdf). **Regulator estimates under a hypothetical scenario.**

That evidence separates:

- **Credit Impairment:** JPM absorbs a severe credit/market loss cycle, stops discretionary distributions and retains recovery earnings but remains solvent.
- **Resolution Event:** a combined credit, counterparty, operational or liquidity event materially worse than the supervisory test exhausts private recapitalization capacity and invokes restructuring or resolution.

The second is retained at only 0.5% because the stress result, $1.5 trillion of reported liquidity sources and current capital cushion provide strong contrary evidence.

### Apple Card and management succession

Apple Card is not large enough to define an entire firmwide outcome by itself. Chase expects to acquire more than $20 billion of card balances around late 2027, subject to approvals, and recorded a $2.2 billion provision for the forward commitment. [JPMorganChase, *Chase to become new issuer of Apple Card*, January 7, 2026](https://www.jpmorganchase.com/newsroom/press-releases/2026/chase-to-become-new-issuer-of-apple-card); [3Q26 Form 10-Q, Notes 12 and 22](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). **Facts.** Its customer acquisition, loss and capital performance condition O1, O2 and O6.

Likewise, succession is a cross-cutting execution condition rather than a separate causal outcome at present. Doug Petno and Troy Rohrbaugh became co-presidents in June 2026, with Petno leading CIB and Rohrbaugh leading CCB. [JPMorganChase, 2Q26 corporate supplement, “Recent events”](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/2nd-quarter/corp-q2-2026.pdf). **Fact.** No successor or transition date has been announced, so a separate succession outcome would be speculative.

## Candidate disposition

| Candidate | Disposition | Reason |
|---|---|---|
| Scale-led share gains | Retained as O1 | A decade of multi-business share gains and installed investments supports a causal scale-and-cross-sell mechanism. |
| Stable diversified franchise | Retained as O2 | This is the complete residual path if investments defend the franchise without producing an additional share-gain flywheel and no adverse mechanism dominates. |
| Binding capital/liquidity rules | Retained as O3 | Final rules and organic RWA deployment can reduce distributions without impairing the customer franchise. |
| Agent/open-rail disintermediation | Retained as O4 | Management concedes credible areas of loss; sustained deposit, payment or wealth disintermediation would be economically distinct. |
| Material control failure | Retained as O5, but reduced | OCC order termination is strong contrary evidence; current fair-access scrutiny and the new SEC order preserve a low-probability path. |
| Severe credit cycle | Retained as O6 | Primary stress-test results size a severe but survivable impairment. |
| Default/restructuring/resolution | Retained separately as O7 | It cannot be combined with a survivable operating impairment. |
| Apple Card success or failure | Condition, not outcome | Material to CCB but insufficient alone to determine the whole company’s path. |
| Dimon succession | Condition, not outcome | No named successor, date or evidence of present operating disruption. |
| AI productivity | Condition inside O1/O2/O4 | Productivity and disruption can occur simultaneously across different businesses. |
| Macro, geopolitical or cyber shock | Cross-cutting condition | Its placement depends on whether it causes credit impairment, a control constraint, distribution erosion or resolution. |
| SRI deployment | Condition inside O1/O3/O6 | The $1.5 trillion headline includes client financing and facilitation; it is not a distinct firmwide outcome or JPM spending commitment. |

## Probability construction and non-overlap

The probabilities are unconditional subjective judgments based only on the primary evidence above. They are not historical failure frequencies.

To prevent overlapping tails, a realized path is assigned by its dominant causal mechanism:

1. O7 applies if capital/liquidity exhaustion requires resolution, restructuring or outside recapitalization on terms impairing common equity.
2. Otherwise O6 applies when a loss cycle resembling the supervisory severe case dominates results.
3. Otherwise O5 applies when a formal control or regulatory restriction materially limits activities.
4. Otherwise O4 applies when sustained customer disintermediation causes multi-year share and margin loss.
5. Otherwise O3 applies when regulation or RWA growth makes capital retention the binding constraint while customer economics remain intact.
6. O1 applies when investments produce continuing share gains and scale economics.
7. O2 is the remaining durable-franchise path.

A recession, cyber event, inflation, rates, management succession or AI adoption can occur within several outcomes; none receives a separate probability.

The exact decimal sum is:

`0.230 + 0.500 + 0.100 + 0.075 + 0.020 + 0.070 + 0.005 = 1.000000000`

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | Scale Compounding | Branches, bankers, payments infrastructure, AI tools, Apple Card and SRI relationships reinforce cross-sell and continue the 2015–2025 share-gain pattern. Mature normalized common-income margin is **30%–33%**; CET1 retention is **5%–8% of revenue**; owner-cash margin is therefore **22%–28%**. Internal earnings and deposits fund growth; dividends continue and repurchases remain residual. **Judgment assumptions.** | **23.0%** | Support: demonstrated gains in retail deposits, cards, Markets, Treasury Services, Securities Services and client assets; high current segment returns; SRI already financed/facilitated $230bn. Contrary evidence: AI benefits are not visible in reported results, competition has strengthened, expenses are rising and incremental investments can earn below the 17% firm target while maturing. | Sustained 2027–2030 gains in retail deposits, card spend, payments, securities services, IB/Markets and client-asset share while ROTCE remains near or above 17% on a growing tangible-equity base; disclosed AI productivity; Apple Card post-migration losses and returns. |
| O2 | Franchise Durability | Investments largely defend existing positions rather than accelerating share. Deposit and market revenues normalize, but diversified CCB, CIB and AWM earnings remain above the cost of equity through the cycle. Normalized common-income margin is **27%–31%**; CET1 retention **4%–7%**; owner-cash margin **20%–27%**. Stable deposit/wholesale funding and internal capital suffice. **Judgment assumptions.** | **50.0%** | Support: broad franchises, structural funding, decade-long share gains, a 17% through-cycle ROTCE target and a stress-tested balance sheet. Contrary evidence: current results are unusually strong; rate, market and asset-price conditions can normalize, expenses may absorb investment benefits, and leadership transition remains unresolved. This receives the largest probability because it requires neither continued acceleration nor a new adverse mechanism. | 2027–2030 market shares broadly stable, ROTCE clustering around the through-cycle target, normal deposit betas and credit costs, and expense growth supported by comparable revenue and client-retention evidence. |
| O3 | Capital Constraint | The franchise remains healthy, but final Basel/GSIB/liquidity rules and organic RWA deployment force higher retention, product repricing and lower balance-sheet intensity. Normalized common-income margin is **24%–29%**; CET1 retention **8%–12% of revenue**; owner-cash margin **12%–21%**. Buybacks are sharply reduced; no external common equity is assumed. **Judgment assumptions.** | **10.0%** | Support: proposed rules add an estimated 4% to required CET1 capital, organic deployment has already reduced the CET1 ratio, and management says liquidity is becoming the nearer constraint. Contrary evidence: the mechanical proposal increment is only about $10bn against a derived $53.7bn current cushion, the SCB stays at 2.5% through 2027, and management can mitigate through pricing and balance-sheet changes. | Final Basel III, GSIB, SLR and liquidity rules; the January 2028 effective capital requirement; JPM’s internal target; mitigation actions; RWA growth and the sustainable dividend/repurchase rate. |
| O4 | Distribution Erosion | Personal agents, fintechs, open payment rails and passive/low-cost wealth products weaken primary-bank status and pricing. Deposit betas rise, low-cost balances and payment/wealth share decline, while fixed network and compliance costs limit expense flexibility. Normalized common-income margin falls to **18%–25%**; retention is **2%–5%**; owner-cash margin **13%–23%**. Funding remains available but becomes more expensive; no equity raise is assumed. **Judgment assumptions.** | **7.5%** | Support: management acknowledges potential losses in payments and lower-income accounts and that agentic tools make yield-seeking and fintech competition easier. AI benefits are not yet observable. Contrary evidence: Chase’s primary-bank relationships, trust, branches and integrated product set have generated sustained share gains, while CCB deposits were still growing in 3Q26. | Multi-year deterioration in noninterest-bearing deposits, primary-bank share, deposit margin, payment volumes or pricing, AWM organic flows and fee rates, paired with material adoption of third-party agents or open-rail substitutes. |
| O5 | Controls Constraint | A new compliance, cyber, market-conduct or fair-access failure produces formal activity limits, customer loss and a multi-year remediation program. During remediation, normalized common-income margin is **8%–20%**, capital retention **5%–10%**, and owner-cash margin **−2% to 15%**. Repurchases stop and dividends may be reduced; if capital or liquidity fails, the path transfers to O7. **Judgment assumptions.** | **2.0%** | Support: the October 2026 SEC order, ongoing fair-access scrutiny, unquantifiable legal matters and JPM’s operational complexity. Contrary evidence: the old OCC surveillance order was terminated, the new SEC matter was self-reported and remediated, and quantified legal exposure above reserves is small relative to earnings and capital. | A new consent order or activity restriction, fair-access enforcement result, material cyber/control loss, remediation spending and duration, customer attrition, and regulator confirmation that defects have been cured. |
| O6 | Credit Impairment | A labor-market, leveraged-credit, CRE, software/AI-finance or counterparty cycle produces losses comparable with the Fed’s severe scenario. For roughly two to three years, common-income margin is **−2% to 3%** and all positive earnings are retained, giving owner cash of **−2% to 0%**. During repair, owner cash rises to roughly **5%–15%**, later returning toward **20%–25%** if the franchise survives intact. Dividends and repurchases cease during stress; no external common equity is assumed. **Judgment assumptions anchored to the Fed test.** | **7.0%** | Support: management is tightening against loose covenants and PIK structures; consumer health depends on employment; private credit, hedge-fund leverage and AI financing can transmit losses. The Fed estimates $96.9bn of loan losses and essentially zero nine-quarter pretax income. Contrary evidence: current credit remains healthy, the FY26 Card-loss guide is 3.2%, and the severe test still leaves CET1 at a 12.6% minimum and 15.0% endpoint. | Unemployment, card and C&I charge-offs, criticized wholesale and CRE exposures, private-credit/counterparty defaults, provisions, CET1 trajectory, and suspension and restoration of common distributions. |
| O7 | Resolution Event | A combined loss, liquidity, operational or counterparty event materially worse than the supervisory severe case exhausts usable buffers and private funding. Resolution, restructuring or dilutive outside recapitalization governs common recovery; operating owner-cash margin is not meaningful and no common distribution is assumed. | **0.5%** | Support: $1.781tn of estimated uninsured deposits, global market and counterparty complexity, and the impossibility of ruling out correlated operational and financial shocks. Contrary evidence dominates: $1.5tn of reported liquidity sources, a $53.7bn derived current CET1 cushion and survival of the Fed’s severe scenario. | Breach of regulatory minima, inability to fund without emergency support, invocation of Title I/II resolution planning, a distressed capital raise, debt conversion, bankruptcy or formal restructuring. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Agentic AI, deposit mobility and bank disintermediation | Bank of America, Wells Fargo and Evercore analysts in 3Q26 and Company Update Q&A; investor/forum discussion also highlighted deposit-flight risk | [3Q26 earnings transcript, pp. 1–2 and 8–12](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf); [2026 Company Update transcript, pp. 22–23](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/events/2026/jpmc-company-update-2026/company-update-full-event-transcript.pdf) | **Drives O4; conditions O1 and O2.** Management recognizes real payment/account niches at risk but reports no present broad deposit or customer erosion. |
| AI productivity and rising technology expense | Wells Fargo analyst and management | AI use cases have increased and some efficiencies are identified, but generative/agentic benefits are not yet observable in reported financial statements. [3Q26 transcript, pp. 8–9](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf) | **Conditions O1, O2 and O4.** Not a standalone outcome because AI can simultaneously improve internal productivity and intensify customer competition. |
| Expense step-up and operating leverage | Company Update analyst Q&A and financial press | FY26 adjusted-expense guidance is $108.6bn; management says it prioritizes long-term investment over annual operating leverage. [3Q26 10-Q, p. 8](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm); [Company Update transcript, pp. 15–16](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/events/2026/jpmc-company-update-2026/company-update-full-event-transcript.pdf) | **Conditions O1 and O2; contributes to O4 if investments fail to defend share.** The spending itself is not an outcome mechanism. |
| Branch expansion | Company announcement and [Axios coverage](https://www.axios.com/2026/02/18/jpmorgan-chase-bank-branches) | More than 160 planned openings across over 30 states and nearly 600 renovations. [2026 Company Update transcript, Firm Overview p. 3](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/events/2026/jpmc-company-update-2026/company-update-full-event-transcript.pdf) | **Conditions O1 and O2.** It supports customer acquisition and primary-bank status but is not independently large enough to define a complete firmwide outcome. |
| Apple Card acquisition | Company/Apple announcement and management | More than $20bn of balances expected to transition around late 2027; $2.2bn commitment provision already recognized. [JPMorganChase announcement](https://www.jpmorganchase.com/newsroom/press-releases/2026/chase-to-become-new-issuer-of-apple-card); [3Q26 10-Q, Notes 12 and 22](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm) | **Conditions O1, O2 and O6.** Rejected as a separate whole-company outcome because its principal effect is within CCB. |
| Lower buybacks and organic capital deployment | UBS analyst, management, and outside investor discussion | Management attributes lower repurchases principally to organic opportunities and preserving dry powder; CET1 declined as RWA was deployed. [3Q26 transcript, pp. 4–5](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf) | **Conditions O1 and O3.** No market price or stated earnings yield enters the probabilities or assumptions. |
| Security and Resiliency Initiative | Management announcement | First-year $5bn equity commitments and more than $230bn financed/facilitated; ten-year headline is $1.5tn. [JPMorganChase, October 19, 2026](https://www.jpmorganchase.com/newsroom/press-releases/2026/one-year-security-resiliency-initiative-helping-strengthen-industries) | **Conditions O1, O3 and O6.** Rejected as a standalone outcome and not treated as $1.5tn of JPM spending. |
| Basel III, GSIB and liquidity rules | UBS analyst, management and regulatory filings | JPM estimates the capital reproposals together add approximately 4% to required CET1 capital versus current-rule 2028 requirements; the SCB remains 2.5% through 2027. [3Q26 10-Q, pp. 45–52](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm) | **Drives O3; conditions every other outcome’s distributable cash.** The 4% refers to required capital, not four CET1-ratio points. |
| Private credit, hedge-fund leverage and AI financing concentration | Reuters/private-credit coverage, IMF topic raised by RBC analyst, and management | Management is tightening loose structures, acknowledges leverage and says broader credit stress need not remain confined to private credit. [3Q26 transcript, pp. 6 and 10–12](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf); [Company Update transcript, pp. 11–17 and 22–23](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/events/2026/jpmc-company-update-2026/company-update-full-event-transcript.pdf) | **Conditions O6.** Rejected as a separate outcome because the relevant firmwide mechanism is credit and counterparty impairment. |
| Consumer durability under higher rates | KBW analyst and management | Consumer credit remains healthy while employment is strong; management says an extended restrictive-rate cycle producing unemployment would weaken credit. [3Q26 transcript, p. 6](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf) | **Conditions O2 and O6.** Rates and unemployment are cross-cutting conditions, not separate outcomes. |
| Controls, surveillance and fair access | OCC, SEC, company filings and news | The 2024 OCC surveillance order was terminated; a separate October 2026 SEC order and the OCC fair-access review remain relevant. [OCC termination](https://www.occ.gov/static/enforcement-actions/eaAA-ENF-2026-17.pdf); [SEC order](https://www.sec.gov/files/litigation/admin/2026/34-106569.pdf); [OCC fair-access report](https://www.occ.gov/news-issuances/news-releases/2026/nr-occ-2026-90.html) | **Drives O5.** The order termination is strong contrary evidence and is why O5 receives only 2%. |
| Dimon succession and June leadership changes | Management and board disclosures | Petno and Rohrbaugh became co-presidents; no CEO successor or transition date is disclosed. [2Q26 corporate supplement, “Recent events”](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/2nd-quarter/corp-q2-2026.pdf); [2026 proxy, pp. 14 and 28](https://www.sec.gov/Archives/edgar/data/19617/000001961726000096/jpm-20260402.htm) | **Conditions O1, O2 and O4.** Rejected as a separate outcome until a successor, transition timetable or observable operating break exists. |