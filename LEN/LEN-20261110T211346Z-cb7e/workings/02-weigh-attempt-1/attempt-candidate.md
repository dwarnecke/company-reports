# Lennar Corporation (LEN) — Weigh stage

**Valuation date:** November 10, 2026, obtained with `Get-Date` at 15:44 CST.  
**Security:** Lennar Corporation Class A common stock, ticker **LEN**, New York Stock Exchange. Lennar also has publicly traded Class B stock, LEN.B. The outcome distribution below applies to the Class A security. [Lennar, October 29, 2026 Form 8-K, cover page](https://www.sec.gov/Archives/edgar/data/920760/000119312526437818/d123936d8k.htm).

All sources were retrieved November 10, 2026, approximately 15:20–15:55 CST. Figures are marked:

- **F:** sourced fact.
- **D:** derived from stated facts.
- **J:** judgment for the later model stage.

No market quote, analyst rating, price target, consensus estimate, or reverse DCF entered the outcome or probability choices.

## Conclusion

The leading path is not a generic “base case.” It is **Land-Light Continuity**: Lennar keeps its volume-led, third-party-land strategy intact but does not demonstrate the margin, working-capital, and unborrowed owner-cash improvement required to validate management’s flywheel thesis.

The unconditional probabilities are:

- **O1 Scale Flywheel: 25%**
- **O2 Land-Light Continuity: 47%**
- **O3 Demand Reset: 20%**
- **O4 Architecture Reset: 6%**
- **O5 Financial Failure: 2%**

These total exactly **1.000000000000**. They are subjective judgments based only on company, peer, counterparty, regulator, and government evidence.

## Starting economics

The Research-stage TTM bridge remains the common starting point:

| TTM line, $ millions | Amount | Classification |
|---|---:|---|
| Revenue | 31,973.076 | F |
| Net income attributable to Lennar | 1,308.268 | F |
| D&A | 139.594 | F |
| Capex | 126.034 | F |
| Working-capital investment | 1,148.711 | F |
| Other separately identified reinvestment | 0 | F; none separately established, with land deposits included in working capital |
| Net conventional borrowing | 497.548 | F |
| Pre-financing owner cash | 173.117 | D |
| Policy owner cash | 670.665 | D |
| Pre-financing owner-cash margin | 0.5414% | D |
| Policy owner-cash margin | 2.0976% | D |

The bridge is:

`net income + D&A – capex – working-capital investment – other reinvestment + net borrowing`

Thus, the current 2.10% policy owner-cash margin includes 1.56 percentage points of net borrowing. This is an important distinction: current volume has not yet produced strong owner cash independently of financing.

The probability and margin arithmetic is reproduced in [02-weigh-probabilities.ps1](C:/Users/Dylan/projects/company-reports/LEN/LEN-20261110T211346Z-cb7e/workings/02-weigh-probabilities.ps1).

## Evidence that separates the outcomes

### Volume and margin

Lennar’s Q3 2026 operating evidence supports both the scale thesis and its contrary case:

- Q3 deliveries were 20,840, orders were 20,879, home-sales gross margin was 15.8%, and incentives were 12.0% of home-sales revenue. Nine-month deliveries were 58,222. **F** [Lennar Q3 2026 Form 10-Q, MD&A and Summary of Homebuilding Data, pp. 30–37](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).
- Construction cost per square foot declined about 6% year over year to approximately $80 and cycle time reached 116 days. **F** Management attributed those improvements partly to consistent volume. [Lennar Q3 2026 Form 10-Q, Outlook, pp. 30–31](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).
- Land cost per home and option-maintenance fees increased, and management said those costs would pressure margin while older commitments run through the system. **F** Same source and [Lennar Q3 2026 earnings-call transcript, pp. 6–12](https://investors.lennar.com/~/media/Files/L/Lennar-IR-V3/reports-and-presentations/q3-2026-len-earnings-call-transcript.pdf).
- Q4 guidance was 22,000–23,000 deliveries and a 15.5%–16.0% gross margin. **F** [Lennar Q3 2026 Form 10-Q, Outlook, p. 31](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).
- Analysts repeatedly asked management to quantify the land-fee burden and timing of technology savings. Management said the benefits would arrive gradually, extending through 2027, but did not give a reproducible total. **F** [Lennar Q2 transcript, pp. 15–25](https://investors.lennar.com/~/media/Files/L/Lennar-IR-V3/reports-and-presentations/q2-26-len-earnings-call-transcript.pdf) and [Q3 transcript, pp. 14–19](https://investors.lennar.com/~/media/Files/L/Lennar-IR-V3/reports-and-presentations/q3-2026-len-earnings-call-transcript.pdf).

The cost and cycle improvements are credible evidence for O1. The continuing margin gap, unquantified savings, land-fee pressure, and working-capital use prevent treating that thesis as already validated.

### Land-light economics and architecture

At August 31, 2026:

- Lennar owned approximately 2% of its homesites and sourced about 86% of Q3 deliveries through land-bank arrangements. **F**
- Deposits and pre-acquisition costs were $7.327 billion; exposure on non-refundable option deposits and pre-acquisition costs was $7.236 billion. **F**
- Deposits associated with three major land banks were $2.7 billion, including $1.3 billion with Millrose. **F**
- Nine-month cash use included a $795 million increase in deposits and pre-acquisition costs. **F**
- Nine-month valuation adjustments and write-offs were $223.9 million, including $100.0 million of community valuation adjustments across 38 communities, versus $25.6 million across 21 communities one year earlier. **F**

Sources: [Lennar Q3 2026 Form 10-Q, balance sheet, Notes 8–9 and MD&A, pp. 3, 24–26 and 40–41](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).

Management’s June presentation illustrated the intended trade-off: lower peak capital and higher asset turns in exchange for a lower project margin, while claiming $18.5 billion of third-party land-bank capital. **F as management’s illustration, not an achieved company-wide result.** [Lennar June 2026 investor presentation, pp. 4–18](https://www.sec.gov/Archives/edgar/data/920760/000119312526268580/d31288dex991.htm).

The architecture is functioning, but it is neither free nor fully proven through a cycle. That supports O2 as the most likely outcome and preserves O4 as a distinct low-probability failure mechanism.

### Millrose and completed-home transactions

An investigative article raised questions about Lennar’s sales of completed homes to Millrose. The allegations are an outside lead, not a verified fact, and the publisher disclosed a short position. [Hunterbrook Media, “Exclusive: Lennar’s Big New Customer”](https://newsletter.hntrbrk.com/p/exclusive-lennars-big-new-customer).

Primary evidence establishes that:

- Millrose acquired 1,233 completed single-family properties from Lennar during Q3 for approximately $333 million, financed with about $213 million of asset-level borrowing, and agreed to acquire another 620 for about $150.3 million. **F**
- Lennar supplied 69% of Millrose’s Q3 revenue and 71% of its nine-month revenue. **F**
- Millrose’s homesites under option contracts reached $9.902 billion; it reported no delinquencies or defaults since inception and concluded expected credit loss was immaterial. **F**
- Millrose revised its prior-year cash-flow presentation by $2.3 billion between operating and investing activities, calling the correction immaterial. **F**
- A securities class action was filed October 9, 2026 concerning statements about Millrose’s activities and objectives; Millrose says the claims lack merit. **F**

Source: [Millrose Q3 2026 Form 10-Q, Note 2 p. 8, Notes 4 and 7 pp. 15–17, Major Customer Concentration, and Legal Proceedings p. 47](https://www.sec.gov/Archives/edgar/data/2017206/000119312526447297/ck0002017206-20260930.htm).

The verified transactions do not prove misconduct or economic loss to Lennar. They do make the scale and terms of completed-home transfers an observable validation condition for O1, and an accounting, legal, or counterparty-driven change in that architecture a possible O4 mechanism.

### Demand and affordability

- Freddie Mac’s latest available 30-year mortgage rate was 7.18% on November 5, 2026, versus 6.22% one year earlier. **F** [Freddie Mac Primary Mortgage Market Survey, November 5, 2026](https://www.freddiemac.com/pmms).
- September new-home sales were a 676,000 SAAR, down 5.3% year over year within a wide sampling interval; for-sale inventory was 476,000, or 8.4 months’ supply. **F** [U.S. Census Bureau/HUD, September 2026 New Residential Sales](https://www.census.gov/construction/nrs/current/).
- September single-family starts were an 859,000 SAAR, down from 900,000 in August. **F** [U.S. Census Bureau/HUD, September 2026 New Residential Construction](https://www.census.gov/construction/nrc/current/index.html).
- Lennar said qualification had become harder and resale inventory in Texas and Florida was increasing. **F** [Lennar Q3 2026 Form 10-Q, Outlook, pp. 30–31](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).

Peer evidence confirms a broad demand slowdown but also shows that Lennar’s margin is not determined by macro conditions alone:

- D.R. Horton closed 84,202 homes, earned an 11.8% consolidated pre-tax margin, and generated $3.5 billion of operating cash in FY2026. **F** [D.R. Horton FY2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/882184/000088218426000119/a9302026exhibit991.htm).
- PulteGroup reported a 24.8% Q3 home-sale gross margin despite orders declining 6%. **F** [PulteGroup Q3 2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/822416/000082241626000041/ex991earningspr9302026.htm).
- NVR’s Q3 orders and settlements fell 7%, its order ASP declined 5%, and cancellations increased to 21%. **F** [NVR Q3 2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/906163/000090616326000099/q32026ex991_earningsrelease.htm).

This evidence supports O3 but also supports a more moderate O2 path.

### Financing and distress evidence

At August 31, Lennar had $4.297 billion of homebuilding debt, $1.150 billion of homebuilding cash, $3.147 billion of net homebuilding debt, and $3.6 billion of reported liquidity. **F** [Lennar Q3 2026 Form 10-Q, Capital Resources, pp. 40–41](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm).

On October 26 Lennar:

- Increased revolving commitments to $3.795 billion.
- Extended $3.545 billion of those commitments to November 2031.
- Retained a $750 million accordion, creating $4.545 billion of potential revolving capacity.
- Increased its outstanding delayed-draw term loan to $1.75 billion, maturing in May 2028 with a conditional extension to May 2029. **F**

Source: [Lennar October 29, 2026 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/920760/000119312526437818/d123936d8k.htm).

The weak pre-financing owner cash and growing net debt prevent assigning zero probability to O5. The new bank commitments, long maturity, option rights, and lender syndicate are strong contrary evidence and keep O5 at 2%.

### Regulation and management actions

Executive Order 14394 directed federal agencies to review permitting, wetlands, energy-code, and housing-finance rules. HUD subsequently rescinded the 2021 IECC requirement for FHA/USDA-financed construction and announced state/local best practices and additional FHA process changes. **F** [White House, Executive Order 14394, §§2–3](https://www.whitehouse.gov/presidential-actions/2026/03/removing-regulatory-barriers-to-affordable-home-construction/), [HUD release 26-029](https://www.hud.gov/news/hud-no-26-029), [HUD release 26-036](https://www.hud.gov/news/hud-no-26-036), and [HUD release 26-051](https://www.hud.gov/news/hud-no-26-051).

These actions can reduce selected costs, but they are available to rivals and many land-use constraints remain local. They condition O1–O3 rather than form a separate outcome.

Jim Parker became COO and David Grove became EVP, Homebuilding, on June 5, 2026; both continued to report to Stuart Miller. **F** [Lennar June 5, 2026 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/920760/000162828026041334/len-20260605.htm). This is an execution variable inside the operating outcomes, not a separate mechanism.

## Outcome economics

All ranges below are **J**, except the owner-cash ranges, which are **D from the stated judgmental inputs**. They are sizing envelopes for the model stage, not separate sub-outcomes.

### Operating paths

| ID | P1–P3 operating path | P4–P10 operating path | Financing assumption |
|---|---|---|---|
| O1 | 78,000–88,000 annual deliveries; $30–$36 billion revenue; home gross margin rises from roughly 16%–19% as incentives and older land costs recede | 80,000–95,000 deliveries; $31–$40 billion revenue; 19%–22% gross margin; net margin 7.5%–9.5% | Net conventional borrowing of -1% to 0% of revenue; debt repayment precedes discretionary repurchases |
| O2 | 70,000–85,000 deliveries; $27–$34 billion revenue; 15%–18% gross margin; price and mortgage incentives preserve throughput | 75,000–90,000 deliveries; $28–$36 billion revenue; 15%–18% gross margin and 5%–7% net margin; land fees remain a recurring cost | Net borrowing 0%–0.5% of revenue; revolver and term debt bridge deposits and construction working capital |
| O3 | Demand-led reduction to 55,000–70,000 deliveries and $22–$28 billion revenue; 12%–16% gross margin; impairments and option abandonment | Production re-sized to 65,000–80,000 deliveries and $25–$33 billion revenue; gross margin stabilizes at 15%–18% | Working-capital liquidation supports early cash; net borrowing -1% to +1% initially and -1% to 0% after stabilization |
| O4 | Land-bank, completed-home, accounting, or counterparty changes require more owned land, replacement contracts, or transaction restructuring; 60,000–75,000 deliveries and $23–$30 billion revenue | Rebuilt sourcing model supports 65,000–85,000 deliveries and $25–$34 billion revenue, but with greater on-balance-sheet capital | Net borrowing 2%–5% of revenue during reset and 0%–2% after rebuilding; availability of the October facilities is assumed |
| O5 | Continuing operating ranges cease to be meaningful because covenant pressure, unavailable refinancing, distressed exchange, bankruptcy, or liquidation determines cash allocation | No normalized operating continuation is assumed | Ordinary borrowing is unavailable or subordinated to a court or creditor process; model stage must value security recovery separately |

### Owner-cash assumptions

Percentages are of revenue.

| Phase | Net-income margin | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Pre-financing owner-cash margin | Policy owner-cash margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 stabilized | 7.5%–9.5% | 0.4% | 0.5%–0.6% | 1.0%–2.0% | 0%–0.3% | -1.0%–0% | 5.0%–8.4% | 4.0%–8.4% |
| O2 continuing | 5.0%–7.0% | 0.4% | 0.5%–0.6% | 2.0%–4.0% | 0%–0.3% | 0%–0.5% | 0.5%–4.9% | 0.5%–5.4% |
| O3 contraction | -2.0%–3.0% | 0.4% | 0.4%–0.6% | -6.0% to -2.0% | 0%–0.5% | -1.0%–1.0% | -0.7%–9.0% | -1.7%–10.0% |
| O3 stabilized | 3.5%–6.0% | 0.4% | 0.5%–0.6% | 1.0%–3.0% | 0%–0.3% | -1.0%–0% | 0%–4.9% | -1.0%–4.9% |
| O4 reset | -1.0%–3.0% | 0.4% | 0.5%–0.7% | 3.0%–7.0% | 1.0%–2.0% | 2.0%–5.0% | -10.3% to -1.1% | -8.3%–3.9% |
| O4 rebuilt | 2.5%–6.0% | 0.4% | 0.5%–0.7% | 1.5%–4.0% | 0.2%–1.0% | 0%–2.0% | -2.8%–4.2% | -2.8%–6.2% |

O3’s high temporary cash result is not strong underlying economics: it arises from liquidating working capital and releasing inventory and deposits. O4’s policy cash can likewise look less negative because it assumes substantial new borrowing.

The only outcome allowed to rest on the Research-stage scale and process moats as durable economic contributors is O1. O2 assumes those advantages merely offset competitive and land-fee pressure. O3 assumes option rights limit some land losses but do not preserve volume. O4 assumes the land-sourcing barrier or funding advantage erodes. O5 assumes the operating advantages are insufficient to protect the capital structure.

## Probability judgments

### O1 Scale Flywheel — 25%

**Supporting evidence:** falling construction cost per square foot, a 116-day cycle, national purchasing scale, trade allocation, lower Q3 incentives, and continued high deliveries.

**Contrary evidence:** 15.8% gross margin, 12% incentives, rising land fees, $795 million of nine-month deposit investment, unquantified technology savings, and a 7.18% mortgage rate. Pulte’s much higher margin also shows that Lennar’s margin gap is not purely a shared macro effect.

**Conditional interpretation:** after excluding O5, O4, and O3, O1 receives 34.7222% of the remaining probability. It requires validation in cash and margins, not just management’s claimed cost savings.

### O2 Land-Light Continuity — 47%

**Supporting evidence:** management continues to prioritize volume and land-light operations; 86% of Q3 deliveries already came from land-bank sites; bank capacity was expanded; and counterparties continue funding and taking down sites.

**Contrary evidence:** deposit growth, option fees, impairments, completed-home transactions, and low pre-financing owner cash could force either a production or architecture reset.

**Conditional interpretation:** after excluding O5, O4, and O3, this is 65.2778% of the remaining probability. It includes moderate improvement or moderate deterioration that never satisfies the stronger reset or validation tests.

### O3 Demand Reset — 20%

**Supporting evidence:** 7.18% mortgage rates, 8.4 months of national new-home supply, declining starts, Lennar’s 9% order decline, higher impairments, and broadly weaker peer orders.

**Contrary evidence:** Lennar still expects roughly 80,000–81,000 FY2026 deliveries; Q3 deliveries were near the prior year; options permit abandonment; and new borrowing capacity can carry working capital.

The implied conditional probability is 21.7391% after excluding O5 and O4.

### O4 Architecture Reset — 6%

**Supporting evidence:** $7.2 billion of non-refundable option-related exposure, concentration with three land banks, $1.3 billion of Lennar deposits tied to Millrose, the completed-home purchase program, Millrose’s $2.3 billion cash-flow presentation correction, and pending securities litigation.

**Contrary evidence:** Millrose reported no delinquencies or defaults and immaterial expected credit loss; Lennar says substitute land banks are available; and the verified completed-home transactions do not establish improper accounting or economic loss.

The implied conditional probability is 6.1224% after excluding O5.

### O5 Financial Failure — 2%

**Supporting evidence:** cyclicality, weak pre-financing owner cash, higher net debt, non-refundable deposits, and the possibility that a combined demand and land loss exhausts liquidity.

**Contrary evidence:** $3.795 billion of committed revolver capacity, a $750 million accordion, predominantly 2031 revolver maturity, a $1.75 billion term loan, $3.6 billion of reported Q3 liquidity, option walk-away rights, and continuing access to a broad lender syndicate.

## Change log

None. The Research stage intentionally contained no outcomes, probabilities, or per-share values; this is the initial outcome distribution. Per-share values remain for the Model stage.

# Partition rule

Periods are twelve-month intervals measured from the valuation date, not Lennar fiscal years:

| Period | Endpoint |
|---|---|
| P1 | 2027-11-10 |
| P2 | 2028-11-10 |
| P3 | 2029-11-10 |
| P4 | 2030-11-10 |
| P5 | 2031-11-10 |
| P6 | 2032-11-10 |
| P7 | 2033-11-10 |
| P8 | 2034-11-10 |
| P9 | 2035-11-10 |
| P10 | 2036-11-10 |

At each endpoint, use the latest company filings available at that date and the trailing four reported quarters. Earlier triggering of O5 or O4 is absorbing. Test the outcomes in this order:

1. **O5 Financial Failure.** Assign O5 if, on or before P10, Lennar enters bankruptcy or liquidation, completes a distressed debt exchange or restructuring involving creditor principal reduction or maturity extension under financial distress, defaults on funded debt after any cure period, receives a going-concern warning, or loses access to refinancing required to meet a filed maturity.

2. **O4 Architecture Reset.** If O5 has not occurred, assign O4 when a land-bank or completed-home transaction issue causes any of:

   - A material restatement, regulator-enforced accounting change, or contract revision that reduces previously reported home-sales revenue or net income by at least 5%;
   - At least $3.0 billion of incremental on-balance-sheet land funding attributed to unavailable or uneconomic land-bank capacity;
   - Owned homesites above 15% of controlled plus owned homesites at two consecutive endpoints because third-party arrangements became unavailable or uneconomic;
   - At least $1.5 billion of cumulative post-valuation-date deposit, pre-acquisition, or related architecture write-offs; or
   - Loss or suspension for six months or more of a major land-bank/completed-home channel that causes Lennar to cut starts or deliveries by at least 15%.

3. **O3 Demand Reset.** If neither O5 nor O4 applies, assign O3 if at any endpoint:

   - TTM deliveries and TTM net orders are each below 65,000; and
   - Either home-sales gross margin is below 14% or TTM inventory, option-deposit, and pre-acquisition write-offs exceed $500 million;

   or Lennar formally announces a demand- or affordability-driven production reduction of at least 20%. An architecture-caused reduction remains O4 because O4 is tested first.

4. **O1 Scale Flywheel.** If no prior outcome applies, assign O1 only if all the following are met at two consecutive endpoints no later than P5 and again at P10:

   - TTM deliveries of at least 80,000;
   - Home-sales gross margin of at least 19%;
   - Sales incentives no more than 8% of home-sales revenue;
   - Working-capital investment no more than 2% of revenue;
   - Policy owner-cash margin of at least 5%;
   - Net conventional borrowing no greater than zero; and
   - Completed-home portfolio or bulk sales to land-bank counterparties no more than 5% of deliveries.

   If Lennar does not disclose enough information to test incentives or completed-home transfers, O1 is not established.

5. **O2 Land-Light Continuity.** Assign every remaining future to O2. This includes continuation with moderate growth, recovery, or contraction that does not satisfy O1, O3, O4, or O5.

Macroeconomic, mortgage-rate, regulatory, tariff, labor, cyber, construction-quality, acquisition, and natural-disaster shocks are assigned by their realized mechanism through the same ordering: financial failure first, architecture failure second, deep demand/production reset third, validated flywheel fourth, and continuity as the residual.

### Pairwise overlap and coverage test

- O5 cannot overlap any other final outcome because it is tested first and is absorbing.
- O4 cannot overlap O3 because an architecture-caused production decline is assigned to O4.
- O3 cannot overlap O1 because its deep production and impairment conditions are tested first.
- O1 and O2 are mutually exclusive because O2 is defined as failure to meet O1 after the earlier tests.
- O2 captures every future that fails the first four tests; therefore the five outcomes are jointly exhaustive.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | Scale Flywheel | Scale savings, lower incentives, normalized land fees, and disciplined working capital produce at least 5% owner-cash margin without net borrowing while volume remains at least 80,000 homes | 25% | Cost and cycle evidence is real, but current margin, fees, and cash use do not yet validate it | Two consecutive endpoint tests by P5 and confirmation at P10 |
| O2 | Land-Light Continuity | Volume-led pricing and third-party land continue, but recurring land costs and competition prevent full cash-and-margin validation | 47% | Best fit with current strategy, current economics, and financing access; also the exhaustive residual | P10, or provisionally at each endpoint after the earlier tests fail |
| O3 | Demand Reset | Affordability causes a material production reduction, impairments, option abandonment, and temporary working-capital release without architecture failure | 20% | Rates, orders, inventory supply, and impairments support a material but non-distress contraction | First endpoint satisfying the demand-reset test or a qualifying company announcement |
| O4 | Architecture Reset | Land-bank, completed-home, counterparty, legal, or accounting changes force more owned land, replacement contracts, and heavier financing | 6% | Exposure and transaction complexity are material, but current contracts are performing and no verified Lennar misstatement exists | First qualifying filing, regulator action, contract event, or endpoint threshold |
| O5 | Financial Failure | Refinancing failure, distressed restructuring, bankruptcy, or liquidation supersedes normal operations | 2% | Weak unborrowed cash is offset by substantial recently extended bank capacity and option rights | Immediately upon the qualifying credit or court event |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Volume-led margin recovery | Management and analyst Q&A | Q3 10-Q Outlook; Q3 transcript pp. 6–19; June presentation pp. 14–18 | **Drives O1; conditions O2.** Requires cash and margin validation, not cost claims alone |
| Land-bank maintenance fees and deal duration | Analyst Q&A and management | Q2 transcript pp. 15–25; Q3 transcript pp. 6–19; Q3 10-Q Notes 8–9 | **Drives O1/O2; conditions O4.** Current fees are real, while eventual equilibrium is prospective |
| Millrose completed-home purchases | Investigative news | Millrose Q3 10-Q, Note 7 and MD&A | **Conditions O1/O2; drives O4 only upon a qualifying architecture event.** Transactions are verified; alleged wrongdoing is not |
| Millrose accounting and litigation | News and company filing | Millrose Q3 10-Q, Note 2 and Legal Proceedings | **Conditions O4.** Correction and litigation increase uncertainty but do not currently establish Lennar loss |
| Mortgage rates and affordability | Management, call Q&A, government data | Lennar Q3 Outlook; Freddie Mac PMMS; Census/HUD sales and starts | **Drives O3; conditions O1/O2.** It is cross-cutting rather than a standalone outcome |
| Technology savings | Management and analyst Q&A | June presentation pp. 19–20; Q2 and Q3 transcripts | **Conditions O1/O2.** Rejected as a separate outcome because timing and amount remain unquantified |
| Expanded bank capacity | Company announcement | October 29 Form 8-K, Item 1.01 | **Conditions all operating outcomes and lowers O5.** It changes financing capacity, not the business mechanism |
| Federal housing deregulation | Government announcements and management | Executive Order 14394; HUD releases 26-029, 26-036 and 26-051 | **Conditions O1–O3.** Rejected as a separate outcome because benefits are shared with rivals and much zoning remains local |
| New operating leadership | Company announcement | June 5 Form 8-K, Item 5.02 | **Conditions O1/O2.** No separate causal path or quantified target |
| Peer demand and margin divergence | Earnings releases and trade discussion | D.R. Horton FY2026; Pulte and NVR Q3 releases | **Conditions O1–O3.** Confirms demand pressure while showing strategy and buyer mix materially affect margins |
| Buybacks versus liquidity | Management and analyst Q&A | Q3 release and 10-Q financing cash flows | **Conditions financing within O1/O2/O3.** Not a separate business mechanism |
| Construction-quality concerns | Customer reviews and practitioner discussion | Lennar’s 10-Q reports ordinary-course construction-defect and warranty proceedings but no public claim-frequency series establishing a company-wide discontinuity | **Rejected as a separate outcome.** Remains an execution and cash-cost condition inside every operating outcome |
| Standalone housing-shortage boom | Management and investor presentation | June presentation pp. 12–14; Census current supply data | **Rejected as a separate outcome.** Market opportunity is not a barrier and is already expressed through O1/O2 probabilities |

## Canonical outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scale Flywheel | 25% | Not set — Model stage |
| O2 | Land-Light Continuity | 47% | Not set — Model stage |
| O3 | Demand Reset | 20% | Not set — Model stage |
| O4 | Architecture Reset | 6% | Not set — Model stage |
| O5 | Financial Failure | 2% | Not set — Model stage |