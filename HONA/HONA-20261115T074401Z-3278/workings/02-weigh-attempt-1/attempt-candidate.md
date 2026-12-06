# Honeywell Aerospace — Stage 02: Weigh

**Security:** Honeywell Aerospace Inc. common stock, $0.01 par value, Nasdaq: HONA.  
**Valuation and evidence date:** November 15, 2026.  
**Evidence retrieved:** November 15, 2026, 02:10 CT unless otherwise stated.

**Evidence labels:** **[S]** sourced fact; **[D]** reproduced calculation; **[J]** judgment; **[U]** unresolved.

No market quote, consensus estimate, analyst rating, price target, desired result, or reverse DCF entered the outcome choices or probabilities. Outside commentary supplied questions only; every applied finding was checked against company, SEC, government, counterparty, or court evidence. This is the initial outcome table, so there is no prior distribution or change log.

## Conclusion

The central outcome is **Installed-base conversion**, not management’s full 2030 plan and not a collapse. Demand is demonstrably stronger than reported sales: third-quarter backlog was $19.324 billion, up 12%, trailing-twelve-month orders rose 9%, and book-to-bill was 1.1. Yet the company cut 2026 organic-growth guidance from 7–9% to 4–5% only two months after Investor Day, and every critical mechanical-supply category remained below required output in the third quarter.

That combination supports a franchise that continues converting its embedded positions, but at an ordinary rather than exceptional rate. The full upside requires two successes together: supplier qualification and insourcing must work, and recent platform/RMU awards must mature into profitable production and aftermarket streams. The principal operating downside is therefore a **supplier-capacity trap**, distinct from structural customer loss. A restructuring tail remains separate because of the $16 billion debt load, although current liquidity and the absence of financial maintenance covenants make it remote.

The unconditional distribution is:

- Platform compounding: **25%**
- Installed-base conversion: **49%**
- Supplier trap: **20%**
- Franchise erosion: **5%**
- Debt restructuring: **1%**

The PowerShell calculation verifies a probability sum of exactly **1.000000000**.

## Evidence constraining the distribution

### 1. Demand is strong, but backlog is not revenue

**[S]** Third-quarter backlog reached $19.324 billion, up 12% year over year; trailing-twelve-month orders rose 9%; and book-to-bill was 1.1. Commercial OE grew 8% organically, while commercial aftermarket grew only 2% despite 12% aftermarket order growth because mechanical parts remained constrained. Defense demand also exceeded available supply for international deliveries. [Honeywell Aerospace, “3Q 2026 Earnings Results,” slides 5 and 8](https://investor.honeywellaerospace.com/static-files/53989310-efae-4a23-9306-723fe1120540).

**[S]** HONA reported more than $20 billion of 2026 wins by estimated lifetime value. The evidence is not homogeneous: more than $2 billion covers navigation and RF awards with some initial contracts, while SkyShot had reached only Preliminary Design Review and Phoenix SURF-A remained a study/pilot. [Honeywell Aerospace, “Third Quarter Results,” pp. 2–3](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000031/exhibit991q32026earningsre.htm).

**[J]** Lifetime award value is neither current backlog nor committed annual revenue. Funded missile contracts support O1 and O2; preliminary design, memoranda of understanding, and pilot work remain conditions inside those outcomes rather than standalone successes.

**[S]** An analyst asked whether constrained customers were shifting repairs to DER/PMA alternatives. Management said it was not seeing repair, overhaul, or spares demand move away from HONA. This is current company evidence, not independent customer confirmation. [Honeywell Aerospace, “2Q26 Earnings Call Transcript,” pp. 17–18](https://investor.honeywellaerospace.com/static-files/a9890fcf-c95a-4b0a-997f-a9e4a98c94bb).

### 2. The supply problem is narrow, measurable, and still unresolved

**[S]** In August HONA reduced 2026 organic-growth guidance from 7–9% to 4–5% and pro-forma standalone adjusted EBIT from $4.65–$4.75 billion to $4.35–$4.45 billion. Management attributed the revision principally to mechanical supply and related mix. [Honeywell Aerospace, “Second Quarter Results,” outlook table and pp. 1–3](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000020/exhibit991q22026earningsre.htm).

**[S]** By Q3:

- Complex machining, castings, and forgings remained below required output.
- Bearings remained well below required output despite more than 20% sequential growth.
- HONA committed to insource about 700 machined parts representing $100 million of annual spend.
- New casting sources were scheduled to begin production in 2027.
- Additional forging capacity was secured for 2027 and later.

[Honeywell Aerospace, “3Q 2026 Earnings Results,” slide 5](https://investor.honeywellaerospace.com/static-files/53989310-efae-4a23-9306-723fe1120540).

**[S]** HONA acknowledged that its outsourcing, supplier consolidation, lower capital investment, and cost cutting continued longer than at some peers, including through the pandemic. Approximately 2% of suppliers were critical or constrained and ten were pacing output. Alternate-source transitions remain subject to engineering qualification and customer approvals. [Honeywell Aerospace, “Supply Chain Frequently Asked Investor Questions,” questions 1–2](https://investor.honeywellaerospace.com/news-releases/news-release-details/hona-investor-horizons-supply-chain-frequently-asked-investor); [HONA 3Q 2026 Form 10-Q, MD&A supply-chain discussion](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm).

This evidence supports both recovery and persistence. It does not support treating the constraint as already solved.

### 3. Management’s 2030 target is possible but no longer the default

**[S]** Management targets 2025–2030 organic sales CAGR of 6–8%, adjusted EBIT above $6.5 billion, and free cash flow above $4.0 billion. The plan assumes volume leverage, pricing catch-up and productivity, partly offset by mix and growth investment. Management expects the commercial aftermarket-to-OE ratio to decline modestly as OE expands. [Honeywell Aerospace Investor Day Presentation, slides 115 and 117–121](https://investor.honeywellaerospace.com/static-files/9bf56c71-cf2d-4d07-bbfc-6b8f4176067a).

Starting with Investor Day’s $17.716 billion adjusted 2025 sales:

- **[D]** 6% five-year CAGR implies 2030 revenue of **$23.708 billion**.
- **[D]** 8% five-year CAGR implies **$26.031 billion**.
- **[D]** $4.0 billion of management-defined FCF would equal more than **15.37%–16.87%** of that revenue.

These calculations use repeated decimal multiplication in [02-weigh-outcome-economics.ps1](/C:/Users/Dylan/projects/company-reports/HONA/HONA-20261115T074401Z-3278/workings/02-weigh-outcome-economics.ps1).

**[S]** Management subsequently said near-term incremental margins may be below the roughly 30% average implicit in its 2025–2030 target. [Honeywell Aerospace supply-chain FAQ, margin question](https://investor.honeywellaerospace.com/news-releases/news-release-details/hona-investor-horizons-supply-chain-frequently-asked-investor).

**[J]** The first annual target was missed quickly enough that management’s target belongs in O1 rather than the median outcome. Conversely, rising orders and platform positions make wholesale rejection of the plan too pessimistic.

### 4. Platform and capacity investments are meaningful but not yet completed

**[S]** The Department of War entered a framework agreement intended to supply long-term demand signals for navigation systems, actuators, and electronic-warfare products, supporting a $500 million multi-year HONA production investment. The announcement did not disclose minimum purchase quantities, prices, or a revenue guarantee. [U.S. Department of War, “Agreement to Surge Production of Critical Munitions Technology,” March 25, 2026](https://www.war.gov/News/Releases/Release/Article/4441635/department-of-war-and-honeywell-aerospace-forge-agreement-to-surge-production-o/).

**[S]** HONA separately described an approximately $500 million, 300,000-square-foot Tempe expansion expected to open in late 2028. It is intended to add vertical integration and capacity for Control Systems. [Honeywell Aerospace, “3Q 2026 Earnings Results,” slide 7](https://investor.honeywellaerospace.com/static-files/53989310-efae-4a23-9306-723fe1120540).

**[U]** The public documents do not establish whether these two $500 million descriptions fully overlap, so they are not added together.

**[S]** GE Aerospace agreed to acquire casting supplier CPP for $11.75 billion, with closing expected in the second half of 2027 subject to approvals. GE says it intends to increase casting capacity. HONA says the CPP parts it uses do not materially overlap GE’s parts and that long-term supply agreements protect continuity. [GE Aerospace, “GE Aerospace to Acquire CPP,” transaction details](https://www.geaerospace.com/news/press-releases/ge-aerospace-acquire-consolidated-precision-products-cpp-expanding-mission-critical); [HONA supply-chain FAQ, CPP question](https://investor.honeywellaerospace.com/news-releases/news-release-details/hona-investor-horizons-supply-chain-frequently-asked-investor).

**[J]** This is a potential capacity benefit and a supplier-governance risk. It conditions O1–O3 rather than defining a separate outcome.

### 5. Financing can absorb operating disappointment, but not indefinite impairment

**[S]** At September 26, 2026, HONA had $15.856 billion of recorded borrowings, $1.6 billion of cash, and no revolver or commercial-paper balance. Its $4.0 billion revolving facilities contain no financial covenants. Principal due is $1.251 billion in 2028, $1.751 billion in 2029, $2.0 billion in 2031, and $11.0 billion thereafter. [HONA 3Q 2026 Form 10-Q, Note 9, pp. 17–18; MD&A, pp. 50–52](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm).

**[S]** Disclosed long-term ratings were BBB+, A-, and A3, while management’s medium-term leverage target was 2.5 times. Ratings are corroborating liquidity evidence only; no agency forecast or opinion entered the probability. [HONA 3Q 2026 Form 10-Q, “Credit Ratings”](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm); [Investor Day presentation, slide 121](https://investor.honeywellaerospace.com/static-files/9bf56c71-cf2d-4d07-bbfc-6b8f4176067a).

**[J]** O5 therefore requires a multi-year combination of operating cash impairment, liability payments, and loss of refinancing access—not merely a missed growth target.

### 6. Legal and environmental matters are cross-cutting cash risks

**[S]** HONA recorded $815 million of environmental liabilities and disclosed that reasonably possible aggregate liability could be approximately two to three times the recorded amount, with payments extending beyond two decades. [HONA 3Q 2026 Form 10-Q, Note 16, pp. 28–29](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm).

**[S]** The same filing could not estimate a Paradigm loss and disclosed the early-stage Green securities action. A public federal-docket index shows an amended complaint, answer, and activity through November 10 rather than an established verdict. The complete PACER record was not available here, so the current Paradigm amount and trial schedule remain **[U]**. [Paradigm docket index, case 2:23-cv-00030](https://docketnexus.com/case/paradigm-powerboats-incorporated-v-honeywell-international-incorporated-66703647/).

These items affect reinvestment, liquidity, and potentially O3–O5. Without evidence of a distinct recurring operating mechanism, they are not standalone outcomes.

## Candidate resolution and non-overlap

The retained outcomes follow this classification precedence:

1. An actual default, distressed exchange, court restructuring, or liquidation is **O5**, regardless of its original operating cause.
2. Absent restructuring, demonstrated loss of installed-base demand, platform content, pricing, or sole-source positions is **O4**.
3. If demand and franchise positions hold but qualified supply remains inadequate through 2028, the result is **O3**.
4. If supply clears, achievement of management-scale platform and RMU compounding is **O1**; otherwise the still-profitable conversion of existing positions is **O2**.

Temporary macro weakness, tariffs, defense-budget changes, cyber incidents, regulation, and ordinary program timing are conditions within these outcomes. This prevents overlapping tails.

Prospective technologies and individual awards—SkyShot, Shield AI/Hivemind, SURF-A, new RMUs, and the Phoenix capacity expansion—were rejected as separate outcomes. Their current stages range from MOU or pilot to initial funded contracts; collectively they distinguish O1 from O2.

## Probability judgments

### O1 — Platform compounding: 25%

**[J]** Supporting evidence is rising orders and backlog, large selectable-equipment and defense awards, embedded platform positions, measurable supplier investment, and new capacity. Contrary evidence is the rapid 2026 guide reset, every constrained category remaining below need, and the long qualification and construction timetable. Both supplier recovery and profitable conversion of new wins must occur, so this remains a substantial but non-central outcome.

### O2 — Installed-base conversion: 49%

**[J]** This is most likely because existing installed-base demand, sole-source positions, backlog, and current customer retention can support growth without every emerging program succeeding. It permits supply to recover gradually and management to miss the 6–8% target. Its contrary evidence is the possibility that supplier investment works faster than expected, moving the company into O1, or that constraints persist long enough for O3.

### O3 — Supplier trap: 20%

**[J]** The company already overestimated recovery once, identified long qualification cycles, and still showed four constrained categories below need. Its earlier cost-cutting and supplier consolidation created a company-specific deficit. Against that, output improved sequentially, second sources are ramping, insourcing is committed, and new capacity is funded. O3 requires demand and platform positions to remain intact while delivery capacity fails to normalize.

### O4 — Franchise erosion: 5%

**[J]** This requires evidence of customer substitution, lower retained content on new platforms, loss of sole-source positions, or sustained pricing/aftermarket erosion—not merely delayed shipments. Current evidence argues against it: backlog and awards are rising and management reports no PMA/DER shift. The probability is nevertheless non-zero because prolonged shortages give customers an incentive to qualify alternatives, and management itself identifies lower content on certain newer commercial platforms as a medium-term headwind.

### O5 — Debt restructuring: 1%

**[J]** The $16 billion debt load makes financing a separate tail, but current positive cash generation, staggered maturities, $4 billion of unused revolvers without financial covenants, and investment-grade market access strongly oppose near-term distress. This probability covers a compound operational, legal, and refinancing failure severe enough to require creditor action.

## Outcome economics for the model stage

The following are **[J] normalized steady-state assumptions**, not valuations. Every component is a percentage of revenue. SBC remains an expense in net income and is not added back. “Other reinvestment” captures recurring environmental/legal cash requirements, technology and qualification spending not already in capex or working capital, and similar identified needs.

Owner cash is:

> normalized net income attributable to common + D&A − capex − working-capital investment − other reinvestment + net borrowing

| ID | Net-income margin | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Pre-financing owner cash | Owner-cash margin | Financing assumption |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| O1 | 15.0% | 2.5% | 3.0% | 0.8% | 0.7% | −1.0% | 13.0% | **12.0%** | Debt reduction toward the 2.5× leverage target; no buyback-funded leverage |
| O2 | 12.5% | 2.5% | 2.8% | 0.6% | 0.6% | −0.8% | 11.0% | **10.2%** | Scheduled refinancing plus moderate net repayment |
| O3 | 8.0% | 2.7% | 3.5% | 1.2% | 0.8% | 0.0% | 5.2% | **5.2%** | Debt refinanced but not reduced; buybacks suspended |
| O4 | 2.0% | 2.8% | 2.5% | −0.8% | 1.2% | 0.5% | 1.9% | **2.4%** | Working-capital release and limited incremental borrowing temporarily support cash |
| O5 | −8.0% | 3.0% | 1.5% | −3.0% | 3.0% | 0.0% | −6.5% | **−6.5% before restructuring** | New ordinary funding unavailable; model stage should use a recovery analysis, not an operating terminal DCF |

The 12.0% O1 owner-cash margin is below management’s implied 15.37%–16.87% FCF margin because the policy bridge additionally preserves SBC as an expense, deducts other reinvestment, and assumes net debt repayment. The reproduced script output is:

```text
Decimal test: 2 + 3 = 5
2025 adjusted revenue input: 17.716
2030 revenue implied by 6% CAGR: 23.708
2030 revenue implied by 8% CAGR: 26.031
Management >4.0 FCF target / low implied revenue: >16.87%
Management >4.0 FCF target / high implied revenue: >15.37%
Probability sum: 1.000000000
O1 owner cash margin: 12.0%
O2 owner cash margin: 10.2%
O3 owner cash margin: 5.2%
O4 owner cash margin: 2.4%
O5 owner cash margin before restructuring: -6.5%
```

## Limitations

- HONA has operated independently only since June 29, 2026. Historical carve-out accounts do not contain a full standalone interest, trademark, tax, and corporate-cost structure.
- No 2027 formal guidance was available. The most important near-term evidence will therefore be supplier output against need, not management’s qualitative confidence.
- HONA does not disclose annual delivery schedules, pricing, or expected margins for the reported lifetime-value wins.
- Supplier KPIs are company-produced categorical measures; absolute required and delivered quantities are not disclosed.
- The November 10 Baird conference occurred, but no company-published written transcript was located. Third-party reports of incremental statements from that event were not used to change assumptions or probabilities.
- The current amount and procedural schedule of Paradigm cannot be established from the accessible primary record.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | Platform compounding | Supply qualifications and insourcing restore aftermarket and international-defense allocation during 2027–28; major commercial, RMU, missile and autonomy wins enter profitable production. Organic growth reaches the 6–8% 2025–30 target range, then moderates to 4–5%; normalized owner-cash margin is 12.0% after 1.0% of revenue net debt repayment. | **25%** | Demand, platform positions, funded awards and capacity investment support it; the 2026 guidance miss, below-need supplier categories and prospective status of several programs prevent it from being central. | Supplier-category output reaches required levels during 2027; past-due work begins falling; Tempe opens around late 2028; and the FY2030 filing shows 6–8% organic CAGR, adjusted EBIT above $6.5B, and profitable production/RMU conversion. |
| O2 | Installed-base conversion | Supply gradually normalizes and existing embedded positions convert, but new platforms and RMUs do not compound enough to meet the full target. Organic growth is approximately 4–6% through 2030 and 3–4% thereafter; normalized owner-cash margin is 10.2% after moderate debt repayment. | **49%** | Rising backlog and retained demand support durable conversion; this path accommodates slower qualification, OE mix pressure and partial target delivery without assuming franchise damage. | By FY2030, supply is broadly on plan and backlog converts, but cumulative organic growth remains below 6%, adjusted EBIT remains below $6.5B, or new-program aftermarket is insufficient to produce O1 economics. |
| O3 | Supplier trap | Demand and sole-source positions survive, but castings, forgings, bearings or complex machining remain insufficient through 2028; HONA continues prioritizing lower-margin OE and domestic defense, accumulates inventory and spends heavily on resilience. Growth remains 0–3% while trapped and only 2–4% after partial recovery; owner-cash margin is 5.2% with no net deleveraging. | **20%** | The guide reset, long qualification cycle, below-need Q3 categories and company-specific underinvestment support it; sequential output improvement, new sources and funded insourcing argue against permanence. | At least two pacing categories remain below required output through 2028, past-due deliveries/backlog continue rising while orders remain healthy, and aftermarket or international-defense allocation stays constrained despite completed investment. |
| O4 | Franchise erosion | Customers qualify substitutes or HONA loses selectable content, sole-source positions, pricing power or aftermarket retention; adequate capacity no longer restores demand. Revenue is roughly −2% to +1% through 2030 and flat-to-declining later; pre-financing owner cash is 1.9%, temporarily lifted to 2.4% by working-capital release and borrowing. | **5%** | Prolonged shortages and lower content on some new platforms create an erosion channel, but current backlog, awards and lack of observed PMA/DER substitution strongly oppose it. | Customer/OEM awards, tenders, renewal data or filings show material content loss, substitution, price compression or aftermarket retention decline while supply is available; orders and backlog fall for franchise rather than delivery reasons. |
| O5 | Debt restructuring | A severe operating and liability shock produces sustained negative owner cash, ratings and market access deteriorate, and the company cannot refinance maturities or support revolver drawings. Pre-restructuring owner-cash margin is −6.5%; creditor recovery replaces an operating terminal value. | **1%** | $16B of debt creates exposure, but positive cash generation, staggered maturities, $4B undrawn revolvers and no financial covenants make restructuring remote. | A missed payment, distressed exchange, restructuring filing, going-concern disclosure, exhausted revolvers, or inability to refinance the 2028–31 maturities. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Timing of the 2027 supply recovery | RBC, Jefferies, Wells Fargo and management in call Q&A; practitioner discussion | Q2 transcript pp. 14–23; Q3 presentation slide 5; Form 10-Q supply-chain MD&A | **Drives O1, O2 and O3.** Output against need and alternate-source qualification—not demand—is the observable fork. |
| Margin recovery and OE/aftermarket mix | Jefferies, JPMorgan, management FAQ | Q2 transcript pp. 15–21; supply-chain FAQ margin question; Investor Day slides 118–120 | **Conditions O1–O3.** OE priority preserves platforms but deprives the higher-margin aftermarket; margin recovery depends on available mechanical parts and price renewals. |
| Customer substitution through DER/PMA or alternate sourcing | Melius call Q&A; customer-risk discussion | Q2 transcript pp. 17–18; supply FAQ customer-loss question | **Conditions O4.** Management reports no current shift, so structural erosion is not the base case; the evidence is company-supplied and does not eliminate the risk. |
| Credibility of the 2030 financial targets | Management Investor Day and subsequent reaffirmations; analyst questions after the guidance cut | Investor Day slides 115–122; Q2 earnings release outlook table; Q3 guidance presentation slide 10 | **Drives O1 versus O2/O3.** The target is retained as a supported upside mechanism, but the early 2026 miss prevents adopting it as the central case. |
| Commercial platform, RMU and defense wins | Management announcements, news and call Q&A | Q2 release pp. 1–2; Q3 release pp. 2–3; Q3 presentation slide 6 | **Conditions O1 and O2.** Funded missile awards carry more weight than PDRs, MOUs, pilots, or undifferentiated lifetime value. |
| SkyShot, Shield AI/Hivemind and SURF-A | Company announcements and investor-event discussion | Q3 release pp. 2–3; September Investor Horizons announcement | **Conditions O1; otherwise O2.** These are prospective or early-stage programs, not complete outcomes and not yet evidence of recurring production economics. |
| Department of War framework and Tempe expansion | Government and company announcements; analyst capital-funding question | Department of War March 25 release; Q3 presentation slide 7 | **Conditions O1 and O3.** The capacity commitment is real, but purchase guarantees and the degree of overlap between the two $500M descriptions are not disclosed. |
| GE acquisition of CPP | News and investor questions | GE September 8 acquisition announcement; HONA supply FAQ CPP question | **Conditions O1–O3.** It may increase casting output, but closing is not expected until H2 2027 and ownership by a major industry participant creates execution and allocation uncertainty. |
| Leverage, dividends and buybacks | Management capital-allocation plan; practitioner concern about post-spin debt | Form 10-Q Note 9 and MD&A pp. 50–55; Investor Day slide 121 | **Conditions all operating outcomes and drives O5.** The $3.5B authorization is not an obligation and no program shares had been repurchased by Q3; debt repayment is assumed ahead of material discretionary buybacks in O1–O3. |
| Environmental and litigation exposure | SEC filing, legal/news review | Form 10-Q Note 16, pp. 28–30; current Paradigm docket index | **Conditions O3–O5.** The environmental range is material, but its long payment period and the unquantified litigation record do not establish a separate operating mechanism. |
| Tariffs, defense budgets, macro, cyber and regulation | Management risk disclosures, call questions and government announcements | Form 10-Q risk factors and Q3 release forward-looking-statement section | **Conditions all IDs; rejected as standalone outcomes.** They cut across supply, demand, margin and financing and do not define mutually exclusive company mechanisms. |
| November 10 Baird conference commentary | Latest management investor event and third-party transcript coverage | Company event listing confirms the event; no official written transcript located | **No incremental claim applied.** Related supply, mix and 2030 topics were already verified in filed releases, presentations and the company-hosted Q2 transcript. |