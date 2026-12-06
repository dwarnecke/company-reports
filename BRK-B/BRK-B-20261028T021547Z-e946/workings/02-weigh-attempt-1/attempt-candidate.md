Saved to [weigh.md](</C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BRK-B-20261028T021547Z-e946/weigh.md>).

# Berkshire Hathaway Inc. (BRK.B) — Weigh

Valuation date: 2026-10-27 CDT. Security: Berkshire Hathaway Inc. Class B common stock, NYSE, ticker BRK.B. This stage sets business outcomes and unconditional probabilities; it does not use the market quote, analyst estimates, price targets, consensus or a reverse DCF.

Notation: S = sourced fact; D = derived from sourced inputs; J = judgment or outcome-definition choice. Dollars are millions unless stated otherwise. Sources were retrieved 2026-10-27, 21:27–21:34 CDT.

## Finding

The central uncertainty is whether three visible transitions—insurance pricing and GEICO retention, BHE’s regulatory compact, and BNSF’s competitive response—remain contained while Greg Abel converts Berkshire’s liquidity into owner cash without relaxing underwriting or acquisition discipline.

Seven mechanisms survive investigation:

1. Capital fracture: default, regulatory seizure, restructuring or liquidation.
2. Insurance erosion: sustained loss of the negative-cost float advantage.
3. Utility compact break: wildfire, disallowance or policy divergence makes regulated reinvestment uneconomic.
4. Rail displacement: access, rival consolidation or truck substitution converts BNSF’s margin gap into persistent cash erosion.
5. Deployment drag: a material operating-capital program earns less than the common-equity hurdle.
6. Productive renewal: material operating deployment earns more than the hurdle and validates operating repairs.
7. Disciplined continuity: the residual where Berkshire keeps substantial liquidity because neither franchise failure nor sufficiently large, clearly successful deployment occurs.

These are causal mechanisms rather than renamed bull/base/bear cases. Owner-cash ranges can overlap because the assignment tests use causes and observable conditions, not a margin ladder.

## Common baseline and owner cash

The research-stage TTM inputs through 2026-06-30 remain: revenue $384,687; D&A $13,998; capex $22,419; working-capital investment negative $5,932, representing a cash release; and acquisition outlays $10,677 (all D).

Reported attributable net income is unsuitable as the normalized starting point because Berkshire records unrealized equity marks in earnings and says those marks have little predictive value. [Berkshire Q2 2026 Form 10-Q, MD&A, lines 2182–2183](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm).

Berkshire reported $44,500 of 2025 operating earnings (S). H1 2026 after-tax operating components sum to $24,329 and H1 2025 to $20,801 (D). The components are in the [Q2 2026 10-Q, lines 1623–1634](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm); the annual amount is in the [2025 CEO letter, pp. 7–8](https://www.berkshirehathaway.com/letters/2025ltr.pdf).

The mechanical TTM operating-earnings proxy is $48,028. I remove the $2,165 H1 year-over-year swing in non-U.S.-dollar debt remeasurement—$575 gain in H1 2026 versus $1,590 loss in H1 2025—because it is not normalized owner cash. This produces a normalized attributable-income proxy of $45,863 (D). The FX figures and composition of “other” are in the [Q2 2026 10-Q, lines 2187–2213](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm).

The policy bridge is:

```text
normalized net income attributable to common                 $45,863
+ D&A                                                        13,998
- capex                                                     (22,419)
- normalized working-capital investment (J: zero)                 —
= normalized owner cash before acquisitions                 $37,442
/ revenue                                                   $384,687
= normalized owner-cash margin                                 9.73%
```

The 9.73% margin is the common operating anchor (D/J), not a forecast. Using the filed TTM working-capital release gives $43,374 and 11.28%; subtracting the lumpy $10,677 acquisition outlay as other identified reinvestment gives $26,765 and 6.96% (D).

PowerShell decimal reproduction:

```powershell
$annualOp=[decimal]44500
$h126=[decimal]24329
$h125=[decimal]20801
$fx26=[decimal]575
$fx25=[decimal]-1590
$ni=$annualOp+($h126-$fx26)-($h125-$fx25)  # 45,863
$oc=$ni+[decimal]13998-[decimal]22419       # 37,442
$margin=$oc/[decimal]384687                 # 0.097331076953...
```

The prior research stage’s 10.30% mechanical margin retained the FX swing. This stage refines rather than changes the filed inputs: 9.73% is the normalized anchor; 10.30% remains the unadjusted proxy.

The deployment test uses $65,846 (D/J), equal to 20% of the research-stage $329,230 excess-cash judgment:

```powershell
([decimal]359230-[decimal]30000)*[decimal]0.20
# 65,846
```

The $359,200 net cash/T-bill balance and $30,000 repurchase floor are sourced in the [Q2 2026 10-Q, lines 2217–2224 and 2296–2317](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm). The 20% cutoff is a J definition: large enough to affect Berkshire but well below the entire reserve.

The common-equity hurdle carried from Research is 9.19% (D): 4.99% Treasury ten-year par yield on 2026-10-27 plus 4.20% Damodaran trailing-12-month adjusted-payout implied U.S. ERP on 2026-10-01, without intermediate rounding. [U.S. Treasury daily rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value=2026); [Damodaran implied ERP data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/implpr.html).

## Candidate investigation

### Insurance funding advantage

Evidence for persistence is strong. Berkshire’s 2025 group P&C combined ratio was 87.1%, versus 90.7%, 93.0% and 92.2% over five, ten and twenty years. Float grew to $176,000 from $88,000 in 2015 (S). At 2026-06-30 float was $177,500 and its average cost remained negative. [2025 CEO letter, pp. 8–10](https://www.berkshirehathaway.com/letters/2025ltr.pdf); [Q2 2026 10-Q, lines 1816–1845](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm).

The contrary evidence is current. GEICO’s H1 combined ratio worsened to 89.3% from 81.7%; pre-tax underwriting earnings fell to $2,410 from $3,994 as claims frequency, severity and expenses rose (S). Group underwriting still improved because Primary and Reinsurance offset GEICO. Management also says prior GEICO rate increases restored margins at the cost of retention, competitors are cutting rates, primary and reinsurance pricing softened, and casualty inflation has outpaced reinsurance pricing. [Q2 2026 10-Q, lines 1664–1703](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm); [2025 CEO letter, pp. 8–10](https://www.berkshirehathaway.com/letters/2025ltr.pdf).

The Tokio Marine whole-account quota share is favorable but not decisive: it began 2026-04-01, runs ten years, and contributed $483 of H1 premiums written; without it, BHRG P&C premiums written declined 3.8% (S). [Q2 2026 10-Q, lines 1753–1768](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm).

Disposition: retain Insurance erosion only for sustained loss of the funding mechanism. One catastrophe year or a temporary pricing cycle is insufficient.

### Utility regulatory compact

BHE produced $8,400 of 2025 operating cash flow, but management explicitly conditions future capital on utilities being allowed a reasonable return (S). BHE forecasts $33,600 of 2026–2028 growth and operating capex and $15,000 of cash flow above operating capex. These are management forecasts, not adopted assumptions. [2025 CEO letter, pp. 11–12](https://www.berkshirehathaway.com/letters/2025ltr.pdf); [BHE 2026 Investor Presentation, “Capital Expenditures and Cash Flows”](https://www.berkshirehathaway.com/bhenergy/BHE2026InvestPresent.pdf).

The adverse mechanism is already evidenced. PacifiCorp had accrued $2,850 of probable wildfire losses and paid $2,300 through 2026-06-30; no further insurance recovery is expected, and material additional losses are reasonably possible but not estimable (S). [Q2 2026 10-Q, Note 22, lines 1238–1278](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm).

PacifiCorp agreed to sell its Washington territory for $1,900 after divergent state policies pressured financial stability, liquidity and ratings. [PacifiCorp SEC exhibit, lines 4–12](https://www.sec.gov/Archives/edgar/data/75594/000007559426000004/pressreleaseofpacificorpda.htm).

Contrary evidence: an Oregon appellate court reversed the James Phase I verdict on jury-instruction grounds; BHE remained cash-generative; and the Washington transaction is a targeted remedy rather than a group exit.

Disposition: retain Utility compact break, but require documented cost-recovery failure plus sustained cash damage. Wildfire alone is a condition, not an outcome.

### Rail access and substitution

BNSF’s 2025 operating margin improved to 34.5% from 32.0%, but management says the gap to the best peer remains too wide. Each one-point improvement is approximately $230 of operating cash flow; a three-point repair would therefore add approximately $690 annually (S/D). [2025 CEO letter, p. 11](https://www.berkshirehathaway.com/letters/2025ltr.pdf).

Near-term evidence is favorable: H1 2026 revenue rose 9.8%, volume 4.3%, and net earnings to $2,935 from $2,680 (S). [Q2 2026 10-Q, BNSF MD&A, lines 1870–1894](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm).

The adverse mechanism remains observable. The proposed Union Pacific–Norfolk Southern merger could change Eastern access, while autonomous trucks could erode intermodal economics. The Surface Transportation Board accepted the revised application and set a schedule; its 2026-09-18 denial of summary-denial motions explicitly was not a merits decision. [STB UP–NS resources, Docket FD 36873](https://www.stb.gov/resources/major-railroad-mergers/); [STB release 26-23](https://www.stb.gov/news-communications/latest-news/pr-26-23/).

Disposition: retain Rail displacement only when access or substitution evidence and sustained owner-cash deterioration occur together. The merger’s approval, denial or remedies are conditions rather than outcomes.

### Capital deployment

Abel says Berkshire prefers productive businesses to Treasuries but will remain patient, use strict criteria, and repurchase only below conservatively determined intrinsic value (management policy, S). [2025 CEO letter, pp. 4–6](https://www.berkshirehathaway.com/letters/2025ltr.pdf).

H1 2026 repurchases were $4,800, mostly in Q2. OxyChem cost approximately $9,400 and Taylor Morrison $6,800, making a disclosed opening acquisition cohort of $16,200 (S/D). [Q2 2026 10-Q, lines 2217–2224](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm).

The cohort is cyclical:

- OxyChem predecessor operating cash less disclosed investing cash, mostly capex, was negative $190 in 2025, positive $151 in 2024 and $1,583 in 2023 (D). This is a cash-flow proxy, not the policy bridge. [Occidental 2025 10-K, lines 1580–1589, 1680–1693 and 1729–1732](https://www.sec.gov/Archives/edgar/data/797468/000162828026009059/oxy-20251231.htm).

- Taylor Morrison’s proxy—CFO less PP&E purchases and investments in unconsolidated entities—was $691.395 in 2025, $43.940 in 2024 and $708.154 in 2023. Its 2025 proxy margin was 8.51%, and its 2025 amount divided by Berkshire’s $6,800 equity consideration was 10.17% (D, not a normalized acquisition yield). Year-end backlog units and value fell 40.6% and 41.8%. [Taylor Morrison 2025 10-K, cash-flow statement and backlog discussion](https://www.sec.gov/Archives/edgar/data/1562476/000162828026009030/tmhc-20251231.htm).

These facts support both sides: Berkshire bought understandable assets without financing contingencies, but the histories do not establish stable returns above 9.19%.

Disposition: retain separate Deployment drag and Productive renewal outcomes. Public-equity purchases and buybacks remain separately valued assets or capital actions and do not count toward operating deployment unless reproducible look-through owner cash becomes available.

### Solvency and cross-cutting shocks

At 2026-06-30 Berkshire reported $747,900 of equity, $359,200 of insurance-and-other cash/T-bills net of unsettled purchases, and no senior-security default. Insurance float cost was negative. These make parent insolvency remote, but not impossible: the 10-Q identifies catastrophe, cyber, war, pandemic, capital-market access and regulation as risks. [Q2 2026 10-Q, lines 2217–2225, 2266–2272 and 2317–2321](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm).

Disposition: retain Capital fracture at low probability and test it first. Macro, rates, inflation, tariffs, war, catastrophe and cyber are cross-cutting conditions assigned to the first mechanism they trigger.

### Rejected standalone candidates

| Candidate | Decision | Evidence and reason |
|---|---|---|
| Leadership transition | Condition inside O2, O5, O6 and O7 | Greg Abel became CEO 2026-01-01; Nancy Pierce became GEICO CEO; Charles Chang became CFO; Howard Buffett became chair. Roles matter only through later results. [CEO 8-K](https://www.sec.gov/Archives/edgar/data/1067983/000119312525115695/d28310d8k.htm); [management appointments](https://www.sec.gov/Archives/edgar/data/1067983/000119312525314935/d10933dex991.htm); [chair announcement](https://www.berkshirehathaway.com/news/sep1826.pdf). |
| One catastrophe or cyber event | Cross-cutting condition | A temporary loss remains within its assigned outcome; sustained insurance damage becomes O2, while seizure/default becomes O1. |
| Recession, inflation, rates, tariffs or war | Cross-cutting condition | These affect several segments and do not identify a Berkshire-specific business mechanism. |
| UP–NS merger | Condition inside O4 or another outcome | The application is pending and merits remain undecided. |
| PacifiCorp wildfire or Washington sale alone | Condition inside O3 | The outcome requires regulatory-compact failure and sustained cash damage. |
| OxyChem or Taylor alone | Condition inside O5 or O6 | The $16,200 opening cohort is only 24.6% of the $65,846 material-deployment test (D). |
| Breakup | Rejected unless it becomes O1 | Management rejects a group breakup; selective sale or wind-down remains possible for an unsustainable subsidiary. |
| Buffett share donations | Rejected | The plan to donate remaining shares by 2034 changes ownership, not operating cash. [Berkshire 2026-07-14 release](https://www.berkshirehathaway.com/news/jul1426.pdf). |
| Equity mark-to-market decline | Separately valued asset condition | It enters O1 only if it causes an actual capital or liquidity trigger. No market quote enters the probabilities. |

## Probability judgments

Probabilities are unconditional subjective judgments based only on the primary evidence. Outside commentary identified topics but supplied no probability or assumption.

- Capital fracture, 1% (J): enormous liquidity, equity and unlevered parent resources are strong contrary evidence. The remaining branch is an extreme correlated insurance, cyber or legal shock, or core-subsidiary restructuring.

- Insurance erosion, 9% (J): current GEICO deterioration, retention tradeoffs, softening reinsurance prices and casualty inflation are real. Against them stand the twenty-year 92.2% group combined ratio, growing negative-cost float and Tokio agreement.

- Utility compact break, 7% (J): PacifiCorp already has uninsured and unbounded additional wildfire exposure and sold territory because policy divergence impaired financial stability. Against that, BHE remains cash-generative, the James verdict was reversed on appeal, and the sale is a corrective action.

- Rail displacement, 5% (J): the UP–NS proceeding and autonomous trucking create a credible access/substitution branch. Against it, H1 volume and earnings grew, BNSF retains efficient-scale infrastructure, and margin work is producing results.

- Deployment drag, 13% (J): OxyChem and Taylor expose Berkshire to chemical and housing cycles, and future allocation occurs under a new CEO. Against it, the opening cohort is small relative to liquidity, cash-funded, and subject to explicit discipline.

- Productive renewal, 24% (J): ten years provides time to deploy $65,846, with several routes through acquisitions, Tokio, BNSF efficiency and BHE investment. Against it, Berkshire’s scale narrows the opportunity set and only structural moats can sustain terminal excess returns.

- Disciplined continuity, 41% (J): management prefers patience to forced deployment; liquidity and diversified owner cash permit it. This is the residual and modal path, not an assumption that all segments remain unchanged.

PowerShell check:

```powershell
[decimal]0.01+[decimal]0.09+[decimal]0.07+[decimal]0.05+[decimal]0.13+[decimal]0.24+[decimal]0.41
# 1.00
```

## Limitations carried forward

- Berkshire does not consistently disclose maintenance versus growth capex. Capex above D&A cannot automatically be classified as growth.
- Regulatory capital by insurance subsidiary and freely distributable insurance cash do not establish one consolidated excess-cash figure. The $30,000 minimum is a labeled judgment anchored to the repurchase floor, not a statutory-capital conclusion.
- OxyChem and Taylor lack three post-acquisition years under Berkshire. Seller cash-flow proxies include working-capital timing and are not policy owner cash.
- BHE says further wildfire loss is material and reasonably possible but not estimable. No unsupported upper bound is inserted.
- The UP–NS record remains pending. The primary record does not establish approval probability or remedy economics.
- Berkshire does not hold quarterly earnings calls. Its proxy says communication is generally through the annual Q&A and filings. The annual-event transcript was therefore used only as a topic lead and checked against filings or announcements. [2026 proxy, pp. 5–6](https://www.berkshirehathaway.com/meet01/2026proxystatement.pdf).

## Source register

Primary sources:

- Berkshire Hathaway, [Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1067983/000119312526341032/brka-20260630.htm), Note 2 pp. 8–9; Note 22 pp. 24–26; segment MD&A pp. 32–48; liquidity and repurchases pp. 47–51. Retrieved 2026-10-27, 21:27–21:34 CDT.
- Berkshire Hathaway, [2025 CEO letter](https://www.berkshirehathaway.com/letters/2025ltr.pdf), pp. 4–12. Retrieved same time.
- Berkshire Hathaway, [2025 Annual Report/Form 10-K](https://berkshirehathaway.com/2025ar/2025ar.pdf), consolidated statements, Notes 1, 3, 6, 11, 17 and 24, and MD&A. Retrieved same time.
- Occidental Petroleum, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/797468/000162828026009059/oxy-20251231.htm), MD&A pp. 40–44 and discontinued-operations footnote pp. 79–80. Retrieved same time.
- Taylor Morrison, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562476/000162828026009030/tmhc-20251231.htm), backlog section and cash-flow statement lines 2209–2239. Retrieved same time.
- Surface Transportation Board, [UP–NS resources](https://www.stb.gov/resources/major-railroad-mergers/) and [release 26-23](https://www.stb.gov/news-communications/latest-news/pr-26-23/). Retrieved same time.
- Bureau of Labor Statistics, [Consumer Price Index](https://www.bls.gov/cpi/), CPI-U, U.S. city average, all items, not seasonally adjusted. Retrieved same time.
- PacifiCorp, [Washington sale announcement filed as SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/75594/000007559426000004/pressreleaseofpacificorpda.htm), lines 4–12. Retrieved same time.
- Berkshire Hathaway, [CEO succession 8-K](https://www.sec.gov/Archives/edgar/data/1067983/000119312525115695/d28310d8k.htm), Item 5.02; [management changes](https://www.sec.gov/Archives/edgar/data/1067983/000119312525314935/d10933dex991.htm); [chair release](https://www.berkshirehathaway.com/news/sep1826.pdf). Retrieved same time.

Outside sources, used only to identify topics:

- Morningstar, [“10 Questions for Berkshire Hathaway’s 2025 Annual Meeting”](https://www.morningstar.com/stocks/10-questions-berkshire-hathaways-2025-annual-meeting), questions concerning GEICO, BNSF, Abel and capital allocation.
- Associated Press, [“Berkshire Hathaway’s new CEO Greg Abel spends a chunk of the company’s massive cashpile”](https://apnews.com/article/berkshire-hathaway-warren-buffett-greg-abel-buybacks-e36ed92787eef9c9c67502501b345174), 2026-08-08.
- Good Investing, [2026 Berkshire annual-meeting transcript](https://www.good-investing.net/berkshire-hathaway-annual-meeting/transcripts/2026-transcript/), capital/cyber and BNSF/breakup sections.
- Reddit r/BerkshireHathaway, [“Why Everyone is Wrong” discussion](https://www.reddit.com/r/BerkshireHathaway/comments/1vm1sv9/why_everyone_is_wrong/). Its GEICO, wildfire, BNSF and acquisition claims were treated only as unverified leads.

## Partition rule

Measurement:

- P1 ends 2027-10-27; P2 2028-10-27; P3 2029-10-27; P4 2030-10-27; P5 2031-10-27; P6 2032-10-27; P7 2033-10-27; P8 2034-10-27; P9 2035-10-27; P10 2036-10-27. Each is a twelve-month period from the valuation date, not a fiscal year.
- At each period end, use the latest subsequently filed or restated TTM figures whose measurement date is closest to the anniversary, with a maximum 92-day gap.
- If an exact segment amount is absent, derive it from filed segment and footnote data. Missing data cannot manufacture a trigger; it sends the future to a later test or the residual.
- Owner cash means normalized common-attributable net income after interest, minorities and SBC expense, plus D&A, minus capex, working-capital investment and other identified reinvestment. SBC is not added back. Debt and separately valued assets are not counted twice.
- Inflation-adjusted means converted to 2026 dollars using CPI-U, U.S. city average, all items, not seasonally adjusted, with the observation nearest the period end.
- Operating deployment starts with the $16,200 OxyChem/Taylor cohort and adds consideration for controlled acquisitions and identified internal growth projects, less disposal proceeds. It excludes maintenance capex, public equities and repurchases unless reproducible look-through owner cash becomes available.
- Seasoned deployment means deployed by P7 and operating during P8–P10. The material threshold is $65,846. Return is P8–P10 average attributable owner cash divided by average deployed capital, compared with r = 9.19%.

Ordered assignment—stop at the first satisfied test:

1. Capital fracture (O1), tested continuously through P10: assign if Berkshire parent enters bankruptcy or liquidation, misses an obligation beyond its cure period, or ceases to be a going concern; or if a core insurer is seized or placed in compulsory run-off, or BNSF/BHE enters court-supervised restructuring/default and cannot remit owner cash for three years.

2. Insurance erosion (O2), tested at P3–P10: absent O1, assign at the first rolling three-period window where group P&C combined ratio is at least 100 in every period and either average float cost is positive or nominal float is more than 10% below the 2026-06-30 opening amount, with primary evidence that regulatory capital, dividends or retention at a major unit is impaired. One catastrophe year does not qualify.

3. Utility compact break (O3), tested at P3–P10: absent O1–O2, assign if either BHE policy owner cash is non-positive for three consecutive periods because regulators or courts do not permit recovery of prudent investment or wildfire costs, or cumulative after-tax unrecovered, disallowed or uninsured losses exceed $8,400 and BHE cancels or defers at least 25% of its disclosed three-year capital plan or divests a material territory for regulatory-compact reasons.

4. Rail displacement (O4), tested at P3–P10: absent O1–O3, assign if BNSF’s operating margin is no more than 34.5% and inflation-adjusted policy owner cash is below the 2025 base in every one of three consecutive periods, with primary evidence that lost Eastern access, rival-merger effects, autonomous-truck substitution or rail regulation—not only recession—caused the persistence.

5. Deployment drag (O5), tested at P10: absent O1–O4, assign if operating deployment reaches $65,846 by P7, its seasoned P8–P10 owner-cash return is below 9.19%, and either cumulative impairments or disposal losses exceed 10% of deployed capital or P10 normalized owner cash per B-equivalent share does not exceed the valuation-date nominal baseline.

6. Productive renewal (O6), tested at P10: absent O1–O5, assign if operating deployment reaches $65,846 by P7, its seasoned return exceeds 9.19%, P10 normalized owner cash per B-equivalent share exceeds the opening nominal baseline, and at least two validations hold:

   - Three-period P&C combined ratio below 95 with negative-cost float.
   - Three-period BNSF operating margin at least 37.5%.
   - BHE’s three-period owner-cash return on net new invested capital exceeds 9.19% without a material unrecovered-cost finding.

7. Disciplined continuity (O7): every future not assigned above, including moderate or late deployment, exact-hurdle returns, temporary shocks, successful public-equity or repurchase actions that cannot meet the operating-deployment test, and missing data.

Cross-cutting shocks are assigned to the first test they cause. Catastrophe or cyber goes to O1 if it causes seizure/default, O2 if it destroys the float mechanism, and otherwise remains a condition in O3–O7. UP–NS goes to O4 only if the rail test follows. Macro, rates, inflation, tariffs and war remain inside the assigned outcome. Public-equity marks remain separately valued unless they cause O1.

Pairwise overlap test: O1 versus O2–O7 is excluded by the “absent O1” condition, covering six pairs. O2 versus O3–O7 is excluded by the next priority condition, covering five. O3 versus O4–O7 covers four; O4 versus O5–O7 covers three. O5 versus O6 is also economically exclusive because the same return cannot be below and above 9.19%; O5 versus O7 and O6 versus O7 are exclusive because O7 is the complement. This tests all 21 pairs. O7 makes the outcomes jointly exhaustive.

## Outcomes

| ID | Name | Operating path | Probability | Rationale |
|---|---|---|---:|---|
| O1 | Capital fracture | Default, seizure or restructuring test fires. Group owner-cash margin is negative or not meaningful during the event; distributions to common are impaired. A later 0–4% margin is a reorganization recovery range, not a going-concern terminal assumption (J). | 1% | S: $747,900 equity, $359,200 cash/T-bills and no current default argue strongly against it. S: catastrophe, cyber, regulation and funding access remain disclosed risks. |
| O2 | Insurance erosion | GEICO retention/pricing or reinsurance-cycle errors make underwriting unprofitable for three years, float ceases to be negative-cost capital and distributions tighten. Nominal revenue CAGR 1–4%; P10 group owner-cash margin 6–9% (J). | 9% | S: GEICO’s H1 ratio rose to 89.3% and earnings fell; management reports retention pressure, softer pricing and casualty inflation. Contrary S: twenty-year group ratio 92.2%, negative-cost float of $177,500 and a ten-year Tokio agreement. |
| O3 | Utility compact break | BHE cannot recover wildfire or infrastructure investment, curtails capex or divests territory. Nominal revenue CAGR 1–4%; high reinvestment and unrecovered costs pull P10 owner-cash margin to 6–9% (J). | 7% | S: $2,850 probable wildfire loss, no further insurance, unestimable additional exposure and a sale driven by policy divergence. Contrary S: $8,400 of 2025 CFO, an appellate reversal and the targeted-sale remedy. |
| O4 | Rail displacement | Access changes, trucking automation or regulation make BNSF’s 34.5% margin gap persistent. Nominal revenue CAGR 1–4%; P10 group owner-cash margin 8–10% (J). | 5% | S: pending merger and acknowledged peer gap support the branch. Contrary S/D: H1 volume, revenue and earnings improved; three margin points would add about $690 of annual OCF; efficient-scale track remains installed. |
| O5 | Deployment drag | At least $65,846 is committed by P7, but the seasoned cohort earns below 9.19%; impairments, disposals or stagnant per-share owner cash confirm failure. Acquired revenue produces 4–7% CAGR while P10 owner-cash margin falls to 6–9% (J). | 13% | S/D: OxyChem’s cash proxy ranged from negative $190 to positive $1,583; Taylor’s from $43.940 to $708.154, while backlog fell 41.8%. Contrary S: the opening cohort is only $16,200, cash-funded, and subject to stated discipline. |
| O6 | Productive renewal | At least $65,846 is deployed by P7 and earns above 9.19%; two of insurance discipline, BNSF repair and BHE return validation occur. Nominal revenue CAGR 4–7%; P10 owner-cash margin 10.5–13% (J). | 24% | S: acquisitions, Tokio, BNSF efficiency and BHE investment offer several routes. Contrary S/J: scale limits opportunities; OxyChem and housing are cyclical; only structural moats support terminal excess returns. |
| O7 | Disciplined continuity | No severe franchise trigger and no qualifying large successful or failed operating deployment. Berkshire retains substantial Treasuries, writes insurance only at adequate prices and accepts moderate segment variation. Nominal revenue CAGR 2–4%; P10 owner-cash margin 8.5–10.5% (J). | 41% | S: management prefers patience and liquidity to forced action; operations remain broadly profitable. Contrary S: lower rates already reduced insurance investment income, and idle scale can dilute owner-cash growth. J: this residual is the modal path. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Cash deployment, buybacks and cash reserve | Analyst; AP news; annual Q&A; management | Q2 10-Q lines 2217–2224: $359,200 net cash/T-bills, $4,800 H1 repurchases, $9,400 OxyChem and $6,800 Taylor; CEO letter pp. 4–6 states patience and preference for productive businesses. | Drives O5, O6 and O7. No analyst estimate, market quote or expected buyback amount enters the tests. |
| GEICO technology, retention and Progressive comparison | Morningstar; AP; practitioner discussion; management | CEO letter pp. 8–9 states the retention cost and technology program; Q2 10-Q lines 1680–1703 shows the 89.3% H1 ratio and claims/expense deterioration. | Drives O2; conditions O6/O7. Rival claims not verified in a primary Berkshire source were excluded from assumptions. |
| Soft insurance pricing and Tokio | Management announcement and annual event | CEO letter pp. 8–10; Q2 10-Q lines 1753–1768 documents $483 of H1 Tokio premium, the ten-year term and 3.8% ex-Tokio decline. | Conditions O2 versus O6. Retained because the benefit is prospective and uncertain. |
| Cyber aggregation and internal cyber risk | Annual Q&A; practitioner discussion | Q2 10-Q risk factors lines 2266–2272 list cyber-attack; management says aggregation cannot be confidently bounded. | Conditions O1 or O2 if a trigger follows; otherwise remains inside O7. Rejected standalone. |
| BNSF margin, autonomous trucks and UP–NS | Morningstar; annual Q&A; management; trade discussion | CEO letter p. 11 gives 34.5%, $230 per point and Eastern-access concern; Q2 filing shows H1 improvement; STB Docket FD 36873 remains undecided. | Drives O4; conditions O6/O7. The merger itself is not an outcome. |
| BHE wildfire, regulatory compact and data-center capex | Management; practitioner discussion; news | Q2 Note 22 gives $2,850 accrued and unestimable additional loss; CEO letter conditions investment on recovery; PacifiCorp documents policy divergence; BHE supplies the $33,600 plan. | Drives O3; conditions O6/O7. The company forecast is a topic and test reference, not an adopted assumption. |
| OxyChem/Taylor economics and housing cycle | Company announcements; AP/Axios; practitioner discussion | Berkshire Note 2 gives consideration and dates; Occidental and Taylor filings supply cash histories and backlog. | Drives O5 or O6. Initial acquisitions alone are too small to classify the whole future. |
| Leadership transition | Analyst; news; company announcements | CEO 8-K, management-change exhibit and chair release identify the roles and dates. | Conditions O2, O5, O6 and O7; rejected standalone because titles do not determine economics. |
| Berkshire breakup or divestiture | Annual Q&A | PacifiCorp’s sale is targeted; official releases say Howard chairs while Abel runs the company; no filing announces a breakup. | Rejected standalone. Core restructuring is O1; selective divestiture is a condition in O3, O5 or O7. |
| Buffett share donations | News and company announcement | Berkshire’s 2026-07-14 release states the plan. | Rejected because ownership transfers do not alter business owner cash. |
| Equity marks and named stock purchases | AP/news; practitioner discussion | Q2 10-Q lines 2182–2183 says marks have little predictive value; securities are separately valued assets. | Rejected as an operating outcome. Only an actual capital/liquidity trigger can cause O1. |
| Rates, recession, inflation, tariffs, war and catastrophe | News; annual Q&A; risk factors | Q2 10-Q lines 1637–1647 and 2266–2272; insurance investment income fell with rates, while the filing identifies the broader risks. | Cross-cutting conditions assigned through the ordered rule; none is a standalone Berkshire mechanism. |