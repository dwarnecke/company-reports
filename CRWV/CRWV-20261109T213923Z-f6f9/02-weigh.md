# CoreWeave, Inc. (Nasdaq: CRWV) — weigh stage

## Scope and evidence convention

**Valuation date:** November 9, 2026, read from PowerShell at `2026-11-09T16:11:27-06:00`.

**Security:** CoreWeave, Inc. Class A common stock, $0.000005 par value, ticker **CRWV**, Nasdaq Global Select Market. Class B has the same economic rights but enhanced voting rights.

**Information cutoff:** November 9, 2026, 4:15 p.m. CST. CoreWeave’s Q3 2026 results are scheduled for November 10, so the latest filed financial statements remain the June 30, 2026 Form 10-Q. Consequently, current cash, debt repayment, ATM issuance and share count are not yet known.

Labels:

- **Fact** — directly reported in a primary source.
- **Derived** — reproduced from reported inputs.
- **Judgment** — a subjective outcome, probability or economic range.
- No market quote, analyst forecast, rating, price target, consensus estimate or reverse DCF entered the outcome selection.

Calculations, including the probability and owner-cash checks, are reproduced in [02-weigh-outcomes.ps1](/C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261109T213923Z-f6f9/workings/02-weigh-outcomes.ps1).

## Material correction to the research stage

**The earlier research report’s description of OpenAI as a single approximately $6.5 billion commitment was incomplete and therefore materially wrong.**

CoreWeave’s 2025 Form 10-K separately describes:

1. a March 2025 OpenAI agreement under which OpenAI committed up to approximately **$11.9 billion through October 2030**; and
2. a May 2025 MSA and September 2025 order under which OpenAI committed up to approximately **$6.5 billion through May 31, 2031**.

They are separately disclosed agreements and appear as separate exhibits. The additive disclosed amount is therefore **$18.4 billion**, derived as `$11.9bn + $6.5bn`, unless later filings disclose overlap or amendment. The June 2026 10-Q repeats the second commitment but does not supersede or say that it replaces the first. [SEC, CoreWeave 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm), Business—Customer Concentration and Risk Factors, and Exhibits 10.35–10.36; retrieved November 9, 2026, 4:15 p.m. CST.

## Source register

Unless otherwise stated, all sources were retrieved November 9, 2026 at 4:15 p.m. CST.

- **P1 — SEC, CoreWeave Form 10-Q for June 30, 2026.** [Filing](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm). Locators: statements pp.5–12; revenue and RPO Note 2 pp.14–15; acquisition Note 4 pp.19–20; PP&E Note 5; leases Note 8 pp.23–25; debt Note 10 pp.26–33; subsequent events Note 16 p.40; MD&A pp.42–49; controls p.50; Risk Factors.
- **P2 — SEC, CoreWeave Form 10-K for 2025.** [Filing](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm). Locators: Business and Risk Factors pp.5–65; MD&A pp.67–80; statements pp.85–90; revenue, PP&E, debt, acquisitions and customer-concentration notes; OpenAI agreements and Exhibits 10.35–10.36.
- **P3 — CoreWeave/SEC, “CoreWeave Reports Strong Second Quarter 2026 Results.”** [Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000362/coreweave2q26earningspress.htm). Locators: financial highlights; backlog definition; active and contracted power; business outlook; statements and reconciliations.
- **P4 — CoreWeave, Q2 2026 corrected earnings-call transcript.** [PDF](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CRWV-US-CORRECTED-TRANSCRIPT-CoreWeave-Q2-2026-Earnings-Call-11August2026.pdf). Locators: pp.4–9 prepared remarks; pp.10–18 analyst Q&A, particularly renewals, inference, pricing, regulation, competition and financing.
- **P5 — CoreWeave, Q2 2026 Outlook Presentation.** [PDF](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CoreWeave-Q2-26-Earnings-Outlook-Presentation.pdf). Locator: p.3 guidance.
- **P6 — CoreWeave, Q4 2025 corrected earnings-call transcript.** [PDF](https://s205.q4cdn.com/133937190/files/doc_financials/2025/q4/CORRECTED-TRANSCRIPT-CoreWeave-Inc-CRWV-US-Q4-2025-Earnings-Call-26-February-2026-5-00-PM-ET.pdf). Locators: pp.3–4 and 7–12, platform cross-sell, storage attach, licensing and power targets.
- **P7 — SEC financing filings.** [DDTL 5.5 Form 8-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000357/crwv-20260807.htm), Item 1.01; [September 2033 convertible-note Form 8-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000432/crwv-20260917.htm), Item 1.01; [September ATM prospectus](https://www.sec.gov/Archives/edgar/data/1769628/000162828026062362/coreweave-424b5.htm), cover and offering sections.
- **P8 — Major customer and Nvidia agreements.** [Nvidia capacity Form 8-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962825000047/crwv-20250909.htm), Item 1.01; [Meta Form 8-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000154/crwv-20260331.htm), Item 8.01; [Jane Street Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000167/ex991.htm), paragraphs 1–5.
- **P9 — New customer announcements.** [Anthropic agreement](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Announces-Multi-Year-Agreement-With-Anthropic/), entire release; [Wayve agreement](https://investors.coreweave.com/news/news-details/2026/CoreWeave-to-Power-Wayves-AI-Driver-Training-in-Multi-Year-Agreement/default.aspx), paragraphs describing migration from Weights & Biases to CoreWeave Cloud.
- **P10 — Products and distribution.** [Forge launch](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Forge-Launches-Turning-the-AI-Loop-Production-Run-Into-a-Better-Model-and-Agent/default.aspx), product and initial-customer sections; [Partner Network](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Partner-Network-Accelerates-the-Path-to-AI-Innovation/default.aspx), partner categories and availability.
- **P11 — International expansion.** [India/AdaniConneX announcement](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Enters-India-Expanding-AI-Cloud-Platform-With-AdaniConneX/default.aspx), planned 240 MW and mid-2028 first phase; [Denmark and Global AI Network](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Expands-Global-AI-Cloud-Platform-With-New-Capacity-in-Denmark-and-First-Global-AI-Network-Backbone/default.aspx), deployed capacity and network timetable.
- **P12 — Pricing announcement.** [CoreWeave, “Continues to Contract New Compute Capacity at Higher Prices”](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Continues-to-Contract-New-Compute-Capacity-at-Higher-Prices/default.aspx), three-to-six-month contracts, approximately $40 million/MW annualized, additional commitments and contracted power.
- **P13 — Core Scientific evidence.** [Core Scientific Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1839341/000183934126000030/core-20260930.htm), MD&A pp.32–35, leased and billable CoreWeave MW; [CoreWeave statement on terminated acquisition](https://investors.coreweave.com/news/news-details/2025/CoreWeave-Comments-on-Core-Scientific-Stockholder-Vote/default.aspx), entire release.
- **P14 — Regulation.** [U.S. BIS AI counter-diversion guidance](https://www.bis.gov/media/documents/ai-counter-diversion-industry-guidance-may-13-2025.pdf), pp.2–5; [BIS May 2026 advanced-computing guidance](https://media.bis.gov/media/documents/bis-guidance-may-31-2026.pdf), entire document; [European Commission AI Act FAQ](https://digital-strategy.ec.europa.eu/en/faqs/navigating-ai-act), application and enforcement timetable.
- **P15 — CoreWeave Q3 reporting date.** [Company announcement](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Announces-Date-of-Third-Quarter-2026-Financial-Results-and-Conference-Call/default.aspx), entire release.

Outside leads used only to identify questions included [Axios on financing risk](https://www.axios.com/2026/10/16/coreweave-ai-borrowing-yields), [Tom’s Hardware on older GPUs](https://www.tomshardware.com/tech-industry/coreweave-ceo-mike-intrator-says-it-has-signed-an-a100-contract-running-into-2029), and practitioner discussions concerning [debt and capex](https://www.reddit.com/r/ArtificialInteligence/comments/1vqjohp/is_coreweaves_business_model_economically/) and the [claimed software edge](https://www.reddit.com/r/CRWV/comments/1oxfkwh/help_me_understand_crwv_software_edge/). None supplied an outcome assumption.

## Baseline and economic anchor

### Owner cash

The TTM bridge remains:

`normalized NI attributable to common + D&A − cash capex − working-capital investment − other reinvestment + net borrowing`

Using the research-stage filing inputs:

| TTM bridge | USD millions | Classification |
|---|---:|---|
| Net loss attributable to common | (1,928) | Derived from P1–P2 |
| Plus D&A | 3,991 | Derived |
| Less cash capex | (20,566) | Derived |
| Less working-capital investment | +3,346 | Derived; negative investment is a cash source |
| **Before net borrowing and other reinvestment** | **(15,157)** | **Derived** |
| Plus net borrowing | 17,137 | Derived |
| Less all identified other reinvestment | (842) | Derived |
| **Mechanical owner cash** | **1,138** | **Derived** |
| Mechanical owner-cash margin | **14.99%** | Derived on $7.590bn TTM revenue |
| Pre-financing margin before other reinvestment | **−199.70%** | Derived |

The positive TTM owner-cash result exists only after $17.137 billion of net borrowing and a $3.346 billion working-capital cash source. It is not evidence of normalized self-funding. TTM net interest was $1.874 billion, or **24.69% of revenue**. P1–P2.

### Operating commitments

- **Fact:** June 30 revenue backlog was approximately $104 billion, excluding more than $25 billion of early-Q3 commitments. Backlog exceeds GAAP RPO because it includes company estimates of future revenue, and both are subject to delivery and availability. P1 Note 2; P3 backlog footnote.
- **Fact:** More than 50% of the June backlog was attached to contracts where delivery had begun; management expected more than two-thirds by year-end. P4 p.8.
- **Derived:** 4.2 GW contracted in August minus 1.5 GW active at June 30 leaves **2.7 GW contracted but not then active**. P3–P4.
- **Fact:** $11.918 billion of construction in progress remained on the June balance sheet. P1 Note 5.
- **Fact:** RPO was $103.7 billion: 41% expected within 24 months, 39% in months 25–48 and 20% in months 49–78. Thus most current contractual protection expires inside the ten-period forecast. P1 Note 2.
- **Fact:** Current committed orders are generally take-or-pay, but refunds, credits, reductions and termination can arise from delivery failures, SLA breaches and other contractual causes. P1–P2.

### Financing

- **Fact:** June principal debt was $35.551 billion. June lease liabilities were approximately $16.319 billion. P1 Notes 8 and 10.
- **Derived, mixed-date and not a current balance:** adding the disclosed $1.2 billion DDTL draw, $1.2 billion revolver draw and $4.2 billion September notes gives **$42.151 billion** of pro-forma principal before undisclosed post-Q2 repayments. Adding June lease liabilities gives **$58.470 billion**.
- **Fact:** The June debt schedule called for $4.413 billion of principal during the remainder of 2026 and $6.184 billion in 2027, or **$10.597 billion combined**, before subsequent repayment or refinancing. P1 Note 10.
- **Fact:** June liquidity was $15.553 billion, including $10.014 billion of committed facility availability. Subsequent draws reduce that availability. P1 MD&A and Note 16.
- **Fact:** DDTL 5.5 bears SOFR plus 5.5%, matures in September 2031, is parent-guaranteed and secured, and requires at least 1.35× project debt-service coverage after the draw period. P7.
- **Fact:** September’s $4.2 billion convertible carries 2.875% interest and matures in 2033, showing continued capital access but adding debt and potential dilution. The ATM authorizes up to 35 million shares; sales have not been publicly quantified. P7.

### Current management topics, not forecast assumptions

Management’s August guidance called for FY2026 revenue of $12.4–$13.2 billion, adjusted operating income of $960 million–$1.15 billion, cash capex of $35–$39 billion and exiting ARR of $18.5–$19.5 billion. Q3 guidance included $860–$940 million of interest expense. These are company forward statements, not adopted assumptions. P5 p.3.

## Candidate investigation and disposition

| Candidate mechanism | Supporting primary evidence | Contrary primary evidence | Disposition |
|---|---|---|---|
| Contract-backed capacity compounding | $104bn backlog plus more than $25bn new commitments; large OpenAI, Meta and Jane Street orders; 4.2 GW contracted power; June added more than 300 MW; new Anthropic and Wayve workloads; financing continued. P3–P4, P7–P9. | 2.7 GW contracted-not-active gap; $35–$39bn 2026 capex guidance; high interest; concentrated customers; no actual cohort cash ROIC. P1, P4–P5. | Retain as **O2 Capacity compounder**. |
| Platform and software monetization | Non-GPU storage, CPU, networking and software exceeded $400m ARR; managed-inference booked ARR exceeded $100m; approximately 80% storage attach among customers spending at least $1m; Forge is available; Wayve moved from Weights & Biases into cloud usage. P4, P6, P9–P10. | More than $400m is only about 2.1% of the $19bn exit-ARR guidance midpoint; managed inference above $100m is about 0.5%; Weights & Biases results were not material to consolidated statements; no product gross margin, renewal or switching-cost data. P1, P4–P6. | Retain as **O1 Platform breakout**, conditional on the platform becoming a separately observable economic engine. |
| Orderly contract harvest | Existing orders are take-or-pay; Nvidia provides a $6.3bn residual-capacity commitment through April 2032; an A100 contract extends into 2029; capital spending can fall after delivery. P1–P2, P4, P8. | Existing contracts are finite; current renewal exposure is still “very limited”; one A100 example does not establish fleet-wide residual value; lease obligations can outlast customer orders. P1–P2, P4. | Retain as **O3 Contract harvest**. |
| Contract impairment without restructuring | Backlog is conditional on delivery; variable consideration includes future credits and delivery delays; conversion requires power, construction, hardware and financing; material control weaknesses persist. P1. | More than half of backlog had begun delivery; 300+ MW was activated in June; no material impairment, default or adverse litigation outcome was reported; June covenants were met. P1, P4. | Retain as **O4 Contract impairment**. |
| Default or restructuring | High leverage, near-term maturities, substantial lease commitments, negative pre-financing owner cash and restrictive covenants create a separate common-equity mechanism. P1, P7. | June liquidity was substantial; covenants were met; secured and unsecured markets remained accessible; take-or-pay claims and collateral support project financing. P1, P7–P8. | Retain separately as **O5 Capital restructuring**. |
| International/sovereign expansion | India includes planned 240 MW starting in mid-2028; Denmark capacity is partly online; a global backbone is planned through mid-2027. P11. | India is prospective and capital-intensive; announcements provide no customer commitment, price or return; international regulation and data localization add execution risk. P11, P14. | Condition inside O1 or O2, not a separate outcome. |
| Inference as a separate outcome | Booked ARR rose from more than $1m to more than $100m and old GPUs can be allocated to inference. P4. | It uses the same fleet and can coexist with renewals, software and infrastructure expansion; its stand-alone cash economics are not disclosed. | Merge into O1; it is not mutually exclusive with the other platform products. |
| Acquisition-led vertical integration | Acquisitions added model-development, reinforcement-learning and physical-AI tools. P1–P2, P10. | Acquired operations were not material; the proposed Core Scientific acquisition was rejected and terminated; the latest 10-Q identifies no comparable pending transaction. P1, P13. | Rejected as a separate outcome; future acquisitions are conditions within the applicable path. |
| Regulation, cyber, macro, customer default or export controls | Filings and regulators identify material power, cybersecurity, advanced-computing, privacy and customer-credit risks. P1–P2, P14. | None presently defines a unique business model; consequences range from absorbed cost to contract loss or restructuring. | Cross-cutting conditions assigned by consequence under the partition rule. |

## Probability construction

The probabilities are unconditional subjective judgments based only on primary evidence:

- **O5 Capital restructuring: 8%.**
- Of the **92%** no-restructuring branch, O4 represents a derived conditional **15.2174%**, producing 14% unconditional.
- The remaining clean-operating branch is **78%**. Within that branch, the derived conditional weights are:
  - O1: **19.2308%**
  - O2: **51.2821%**
  - O3: **29.4872%**

This gives unconditional probabilities of 15%, 40%, 23%, 14% and 8%, summing to exactly **1.00**.

Why these judgments:

- **O1 receives 15%** because software, inference and cross-sell now have reported commercial traction, including the Wayve progression from Weights & Biases to cloud usage. It is held below O2 because product revenue, gross margin, renewal, retention and switching costs remain largely undisclosed, and the acquired software business was not material.
- **O2 receives the leading 40%** because the strongest evidence is executed demand, deployment already underway, additional commitments, contracted power and repeated financing access. It is not higher because the 2.7 GW activation gap, customer concentration, interest burden and absence of actual cohort ROIC leave substantial execution and capital risk.
- **O3 receives 23%** because CoreWeave can serve the current take-or-pay book and then reduce expansion without suffering an immediate operating failure. The finite contracts, lack of a structural moat, customer self-build and uncertain residual GPU economics make this a plausible clean-operating alternative to compounding.
- **O4 receives 14%** because delivery, customer-credit or availability failures could impair the financed contract book while the enterprise continues through waivers, equity issuance or asset sales. Existing delivery progress and absence of disclosed defaults limit the weight.
- **O5 receives 8%** because default or a distressed restructuring creates a fundamentally different common-equity result. The debt and lease burden support a non-trivial weight, while current covenant compliance, liquidity, collateralized contracts and demonstrated financing access argue against making it the central case.

## Economic sizing and moat constraint

All outcome owner-cash margins below use the policy bridge and therefore include net borrowing. Early positive margins in O1 or O2 do not mean the business is internally funding its expansion; they assume continuing asset-level finance, customer prepayments or corporate financing.

The ranges are **judgments for later model construction, not DCF schedules or values**:

- **O1 Platform breakout:** P1–P3 owner-cash margin 0%–5%; P4–P6 10%–18%; P7–P10 15%–22%. Early deployment is debt-funded. By the platform-resolution test, net borrowing must be non-positive and platform products must be a separately measurable source of gross profit and retention.
- **O2 Capacity compounder:** P1–P3 −2%–4%; P4–P6 4%–10%; P7–P10 8%–14%. Asset-level debt and customer prepayments remain material through the build, with refinancing and amortization occurring inside the path.
- **O3 Contract harvest:** P1–P3 0%–8%; P4–P6 −5%–5%; P7–P10 −8%–2%. Capex falls, but negative net borrowing from debt repayment and lease obligations absorbs much of the cash generated from expiring contracts.
- **O4 Contract impairment:** P1–P3 −30% to −10%; P4–P6 −15%–0%; P7–P10 −5%–2%. The operating company survives through waivers, asset sales, rescue debt or dilutive equity, but cannot convert the original contract book as planned.
- **O5 Capital restructuring:** owner cash attributable to the pre-event common claim is no greater than zero before the trigger and zero thereafter absent a recovery assigned in the model stage.

The research stage found only narrow, time-boxed take-or-pay and Nvidia commitments plus an outcome-dependent site/power resource—no structural moat. Therefore:

- O2 growth through the contract horizon rests on those existing barriers.
- O1 is assigned only if future filings demonstrate a genuine embedded-platform retention mechanism; today’s product launches alone are not a moat.
- Neither O1 nor O2 supports perpetual excess returns merely from size, backlog, software claims or AI-market growth.
- Unless later evidence establishes a durable barrier, the model stage must fade terminal returns toward competitive levels after period 10.

## Remaining limitations

- Q3 results will make the current cash, debt, repayment, ATM and share inputs materially less uncertain, but were unavailable at the cutoff. P15.
- CoreWeave does not disclose actual capex/MW, maintenance capex, customer-level contribution, debt amortization, realized cash ROIC or renewal economics by GPU generation.
- Product ARR is a management operating metric, not an audited segment, and product gross profit is undisclosed.
- The exact customer-by-customer backlog, prepayment, termination, SLA-credit and lender-advance terms remain confidential.
- The June maturity schedule and mixed-date pro-forma debt calculation are not substitutes for the forthcoming Q3 debt footnote.
- No outcome probability changes merely because its eventual valuation is high or low.

# Partition rule

## Periods

The outcomes cover ten consecutive twelve-month periods from the valuation date, not fiscal years:

- P1 ends November 9, 2027
- P2 ends November 9, 2028
- P3 ends November 9, 2029
- P4 ends November 9, 2030
- P5 ends November 9, 2031
- P6 ends November 9, 2032
- P7 ends November 9, 2033
- P8 ends November 9, 2034
- P9 ends November 9, 2035
- P10 ends November 9, 2036

At each period end, all events since the preceding test date are reviewed. The final path is assigned in the following strict order; a higher test overrides every lower test, including if it occurs after a lower outcome initially appeared likely.

### Test 1 — Capital restructuring

Assign **O5** if at any time through P10 CoreWeave or a material operating/financing subsidiary experiences any of:

- bankruptcy, receivership, liquidation or a court-supervised restructuring;
- an uncured payment default or acceleration not waived within 90 days;
- a company-described distressed exchange that reduces principal or interest or extends maturity in return for creditor concessions; or
- an out-of-court restructuring that transfers material enterprise value from common holders to creditors.

An ordinary refinancing, voluntary conversion or non-distressed maturity extension does not trigger O5.

### Test 2 — Contract impairment

If O5 does not apply, assign **O4** when a customer default, CoreWeave delivery failure, power/supplier failure, SLA breach, regulatory prohibition, cyber event or related financing failure causes a disclosed contract termination, credit, bad-debt loss, asset abandonment or impairment that:

- is identified as material in a filing; or
- equals at least 10% of prior-period revenue; or
- causes two consecutive period-end declines in both delivered capacity and revenue and is attributed by the company to inability to perform committed contracts.

Competitive non-renewal after a normally completed contract does not trigger O4; that goes to the lower operating tests. O4 requires the enterprise to continue outside O5.

### Test 3 — Platform breakout

If neither O5 nor O4 applies, assign **O1** when two consecutive period-end reports, first testable from P3 through P10, establish all of:

1. separately quantified non-GPU/platform products—software licensing, storage, networking, developer tools or managed-service contribution—produce at least 15% of consolidated revenue or 20% of consolidated gross profit;
2. filings quantify repeat adoption, renewal or cross-sell showing the platform, rather than merely additional GPU capacity, is the principal source of that contribution; and
3. policy owner-cash margin is at least 10% while net borrowing is zero or negative.

If CoreWeave never provides sufficient disclosure to establish the test, O1 is not assigned.

### Test 4 — Capacity compounding

If O1, O4 and O5 do not apply, assign **O2** when:

1. active power or equivalent delivered compute capacity reaches at least 3 GW by P5;
2. new or renewed committed contracts signed after P3 continue to replenish consumed backlog;
3. at least three of the five P6–P10 observations show year-over-year growth in active capacity, delivered compute or comparable official capacity measures; and
4. maturing GPU cohorts are renewed, recontracted or redeployed without a material impairment.

If required capacity or contract data are not disclosed, the test fails rather than being assumed.

### Test 5 — Residual contract harvest

Assign **O3** to every remaining future: no restructuring, no material contract impairment, no demonstrated platform breakout and no demonstrated continuing capacity-compounding engine. This includes orderly capex reduction, normal customer non-renewal, customer self-build, competitive substitution, macro weakness absorbed without material impairment, and a business that completes and services existing commitments but gradually contracts.

### Cross-cutting shocks

Macro, interest-rate, regulatory, power, export-control, cyber, international, customer-credit and competitor shocks are not separate outcomes. They are assigned by consequence:

1. restructuring consequence → O5;
2. material contract/asset impairment without restructuring → O4;
3. absorbed while satisfying the platform test → O1;
4. absorbed while satisfying the capacity test → O2;
5. otherwise → O3.

International expansion, acquisitions and Nvidia supply changes follow the same order.

### Pairwise overlap test

| Pair | Why exactly one outcome applies |
|---|---|
| O1 / O2 | The platform test has priority; O2 applies only if it fails. |
| O1 / O3 | O3 is residual and therefore cannot coexist with a satisfied platform test. |
| O1 / O4 | A material contract-impairment event has priority over later platform economics. |
| O1 / O5 | A restructuring event has first priority. |
| O2 / O3 | O2 requires the capacity-compounding test; failure routes the clean path to O3. |
| O2 / O4 | Contract impairment has priority over capacity expansion. |
| O2 / O5 | Restructuring has first priority. |
| O3 / O4 | A qualifying impairment removes the future from the residual. |
| O3 / O5 | A restructuring event removes the future from the residual. |
| O4 / O5 | Restructuring takes priority; O4 expressly requires continued operation outside O5. |

The ordered tests make the outcomes mutually exclusive. O3’s residual definition captures every future that fails O1, O2, O4 and O5, making the set jointly exhaustive.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | **Platform breakout** | Contracted infrastructure funds the early build, but Forge, managed inference, storage, software licensing and developer products become a separately measurable, less capital-intensive retention engine. Owner-cash margin: **0%–5% P1–P3; 10%–18% P4–P6; 15%–22% P7–P10**. Asset debt and prepayments fund early capex; net borrowing is zero or negative when the platform test is met. No structural terminal moat is assumed unless retention barriers become documented. | **15%** | **Judgment.** Support: non-GPU ARR above $400m, managed-inference booked ARR above $100m, high reported storage attach, Forge availability and Wayve cross-sell. Contrary: these remain small against guided ARR; product gross profit and renewal are undisclosed; acquired software was not material; no present software moat. P1, P4, P6, P9–P10. | First two consecutive reports satisfying the platform test, no earlier/later O4 or O5; final confirmation at P10. |
| O2 | **Capacity compounder** | CoreWeave converts contracted power and backlog into delivered compute, repeatedly signs and finances new capacity, and recontracts or redeploys older GPUs. Owner-cash margin: **−2%–4% P1–P3; 4%–10% P4–P6; 8%–14% P7–P10**. Project debt, customer prepayments and refinancing remain available; net borrowing stays material during expansion and declines as deployed cohorts amortize. | **40%** | **Judgment.** Support: $104bn backlog plus more than $25bn commitments, 4.2 GW contracted, large named agreements, delivery underway, June activation record, higher short-contract pricing and continued financing access. Contrary: 2.7 GW activation gap, very high capex and interest, customer concentration, delivery conditions and absent actual cohort ROIC. P1, P3–P5, P7–P9, P12–P13. | Capacity test at P5 and continuing observations through P10; O4/O5 can override immediately. |
| O3 | **Contract harvest** | CoreWeave completes and serves much of the existing take-or-pay book but does not establish a durable platform or continuing capacity engine. Growth capex falls; older assets are selectively renewed or used for inference, while revenue declines after major orders expire. Owner-cash margin: **0%–8% P1–P3; −5%–5% P4–P6; −8%–2% P7–P10**, including negative net borrowing as debt is repaid. No large new growth financing is assumed. | **23%** | **Judgment.** Support: existing take-or-pay orders and Nvidia’s residual commitment permit an orderly service-and-amortize path. Contrary to compounding: contracts expire, current renewal evidence is limited, customers can self-build or multi-cloud, lease obligations can outlast orders and no structural moat protects renewal. P1–P2, P4, P8. | Residual determination at P10 after all higher tests fail; weakening renewal and backlog replenishment should be observable from P3–P6. |
| O4 | **Contract impairment** | Delivery, customer-credit, power, supplier, regulatory or cyber failures cause material credits, cancellations, bad debt, stranded construction or asset impairments, but the company avoids O5 through waivers, rescue debt, asset sales or dilutive equity. Owner-cash margin: **−30% to −10% P1–P3; −15%–0% P4–P6; −5%–2% P7–P10**. Financing is costly and defensive rather than growth-supporting. | **14%** | **Judgment.** Support: conditional backlog, 2.7 GW deployment gap, large CIP, complex supply chain, concentrated counterparties, persistent control weaknesses and finance-dependent capex. Contrary: substantial delivery already began, June capacity activation was strong, June liquidity was substantial and no material default or impairment was reported. P1, P3–P4, P7. | Immediately upon a partition-defined material impairment event; confirmed at the relevant period end, subject only to later override by O5. |
| O5 | **Capital restructuring** | A default, distressed exchange, court process or liquidation restructures creditor claims. Owner cash to the pre-event common claim is **no greater than 0% before the trigger and 0% thereafter**, absent a separately modeled common recovery. Expansion financing is unavailable on ordinary terms. | **8%** | **Judgment.** Support: approximately $42.151bn mixed-date pro-forma principal before undisclosed repayments, $16.319bn June lease liabilities, large scheduled maturities, high interest and deeply negative pre-financing owner cash. Contrary: covenant compliance, $15.553bn June liquidity, take-or-pay collateral, continuing secured-market access, the 2.875% September convertible and the authorized ATM. P1, P7–P8. | Immediately upon the first restructuring event through P10. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Debt, capex and financing availability | Axios/news, sell-side earnings previews, practitioner forums, management | June debt, maturities, liquidity and covenants in P1; DDTL 5.5, September convertible and ATM in P7; $35–$39bn capex guidance in P5. | **Drives O5; conditions O1, O2 and O4.** Financing failure is distinct only when it causes restructuring; costly but available funding remains inside the operating paths. Outside estimates of future funding needs were not used. |
| Older-GPU renewal and residual value | JPMorgan and Cantor Q&A; Tom’s Hardware | Management said only a limited fleet is currently renewing, cited an A100 contract through 2029 and described allocation among term contracts, shorter contracts and managed inference. P4 pp.10 and 16–18. | **Drives O3 versus O2; conditions O1.** One old-GPU contract is evidence of possibility, not fleet-wide residual value. |
| Managed inference and software licensing | Deutsche Bank Q&A; management announcements; practitioner debate | Inference booked ARR above $100m; non-GPU ARR above $400m; licensing excluded from initial 2026 guidance; Forge is available; W&B was financially immaterial. P1, P4, P6, P10. | **Drives O1.** Retained because commercial traction is real but economics and switching costs remain unproved. |
| Backlog conversion and delivery timing | Wells Fargo and JPMorgan Q&A; news coverage; management | $104bn backlog subject to delivery; more than 50% had begun delivery; 2.7 GW contracted-not-active gap; $11.918bn CIP; external Core Scientific MW evidence. P1, P3–P4, P13. | **Drives O2 or O4.** Timely conversion supports compounding; material failures trigger contract impairment. |
| New contracts, pricing and customer diversification | Management announcements, call Q&A and news | Approximately $40m/MW annualized short contracts; Meta $21bn, Jane Street $6bn, two OpenAI commitments totaling $18.4bn derived, plus unquantified Anthropic and Wayve agreements. P2, P8–P9, P12. | **Conditions O2 and O3; may support O1 cross-sell.** The contracts support demand but also preserve concentration and delivery risk. |
| Data-center opposition, power and permitting | Evercore Q&A and news | Management acknowledged moratoria can change where infrastructure is built; 4.2 GW was contracted, while international projects remain prospective. P4 pp.13–14; P11. | **Conditions O1, O2 or O4.** Not a separate outcome because the same rule can cause relocation, slower delivery, impairment or restructuring. |
| Edge computing, hyperscaler competition and customer self-build | Barclays Q&A; practitioner and industry discussion | CoreWeave’s 10-K identifies AWS, Google, Microsoft and Oracle as competitors and states customers may develop competing services or not renew; management argues workloads will span edge and centralized infrastructure. P2; P4 pp.14–15. | **Conditions O2 or O3; can contribute to O4 only if contracts become impaired.** No primary evidence shows a current material contract loss from edge substitution. |
| International sites and global network | Management announcements | Planned India 240 MW, majority of 22.5 MW Denmark capacity online, and network expansion through mid-2027. P11. | **Conditions O1 or O2.** Rejected as an independent outcome because it uses the same platform and capacity economics and carries no disclosed stand-alone return. |
| Acquisitions and vertical integration | Management announcements and M&A coverage | W&B, OpenPipe and Monolith were acquired; acquired results were not material; Core Scientific shareholders rejected the proposed acquisition and the agreement terminated. P1–P2, P10, P13. | **Conditions O1; acquisition-led outcome rejected.** The completed acquisitions are product inputs, while no comparable pending transaction is established. |
| Nvidia relationship and hardware supply | Management, analyst Q&A and news | Nvidia supplies GPUs, owns shares and has a $6.3bn residual-capacity order through April 2032, subject to delivery and availability. P2, P4, P8. | **Conditions O2 and O3; adverse failure can drive O4.** The executed order is a time-boxed demand backstop, not exclusive GPU supply or a permanent moat. |
| Internal-control and accounting quality | Practitioner forums and filing-focused commentary | IT controls, segregation of duties and finance-staffing material weaknesses persisted at June 30; management reported no resulting material misstatement. P1 controls p.50. | **Conditions O4 or O5 only if consequences become material; otherwise retained as risk.** No primary evidence presently supports a fraud or restatement outcome. |
| Export controls, AI rules, privacy and cyber | Company Risk Factors, regulators and news | BIS due-diligence and licensing guidance, EU AI Act timetable, and company cybersecurity/privacy risks. P1–P2, P14. | **Cross-cutting condition.** Assigned to O5 if it causes restructuring, O4 for material contract impairment, otherwise to O1, O2 or O3 according to the operating mechanism. |