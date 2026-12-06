# SPCX weigh stage

## Basis and forecast clock

Valuation date remains **November 9, 2026**. Forecast periods are twelve-month intervals from that date:

| Period | End date |
|---|---|
| P1 | November 9, 2027 |
| P2 | November 9, 2028 |
| P3 | November 9, 2029 |
| P4 | November 9, 2030 |
| P5 | November 9, 2031 |
| P6 | November 9, 2032 |
| P7 | November 9, 2033 |
| P8 | November 9, 2034 |
| P9 | November 9, 2035 |
| P10 | November 9, 2036 |

Probabilities and economic assumptions below are subjective judgments based solely on primary evidence. Outside commentary identified topics but supplied no probability or assumption. No share price, analyst forecast, consensus estimate, price target, or reverse DCF was used. Linked material was retrieved November 9, 2026, between 17:56 and 18:05 Central Time.

Calculations and the exact probability check are in [02-weigh-probabilities.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261109T234032Z-476b/workings/02-weigh-probabilities.ps1).

## Starting economics

The research-stage TTM bridge was:

\[
-3{,}431+10{,}851-54{,}960-(-2{,}009)-866+16{,}253=-30{,}144
\]

Thus reported, unnormalized owner cash flow after net borrowing was **negative $30.144 billion**, or **negative 94.074% of $32.043 billion of TTM revenue**. Before the $16.253 billion of net borrowing, the shortfall was $46.397 billion, or negative 144.796%.

Nine-month segment capital-cash proxies—operating income plus D&A less capex, before tax, working capital, other reinvestment, and financing—show where the divergence originates:

| Segment | Calculation | Capital-cash proxy | Margin |
|---|---:|---:|---:|
| Space | $(1,211) + $509 − $3,832 | $(4,534) | (135.4%) |
| Connectivity | $5,211 + $2,574 − $4,242 | $3,543 | **27.7%** |
| Solutions and Infrastructure | $(3,295) + $5,851 − $39,995 | $(37,439) | **(342.3%)** |

These are derived from the company’s nine-month segment disclosures. They are not substitutes for full segment owner cash flow, but they establish that Connectivity presently funds cash while Starship and especially terrestrial compute consume it. [SEC/SpaceX, Q3 earnings release, segment tables pp. 4–7](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066482/spaceexplorationtechnologi.htm)

## Candidate-outcome investigation

### Orbital platform

The favorable mechanism is not simply “more growth.” It is successful transfer of Falcon’s process advantage to a fully reusable Starship, allowing SpaceX to deploy Starlink capacity and revenue-generating orbital compute at a cost that terrestrial and launch competitors cannot match.

Evidence supporting the candidate:

- Flight 14 was Starship’s first orbital mission and delivered 26 operational V3 Starlink satellites. SpaceX says this added roughly ten times the downlink capacity of a Falcon 9 Starlink mission. [SpaceX, “Starship Flight 14,” September 28, 2026](https://www.spacex.com/launches/starship-flight-14)
- The company has moved from an aspirational vehicle to a revenue-generating payload mission.
- Its filed roadmap calls for orbital compute deployment as early as 2028. [SEC/SpaceX IPO presentation, roadmap slide 44 and risk supplement](https://www.sec.gov/Archives/edgar/data/1181412/000162828026040610/spacexfwp.htm)
- Full reuse would reinforce the research-stage process-power and efficient-scale moats: lower launch cost, faster capacity additions, and control of a bottleneck competitors must buy externally.

Contrary evidence:

- SpaceX has not demonstrated full-stack recovery and reflight, rapid turnaround, orbital AI hardware, orbital-compute customers, or orbital-compute economics.
- Its prospectus says no company has previously operated orbital AI compute; full Starship reuse is required for it to be economically compelling; markets may never develop; and the investments may never become profitable. [SEC/SpaceX IPO risk supplement, sections 1.1–1.5](https://www.sec.gov/Archives/edgar/data/1181412/000162828026040610/spacexfwp.htm)
- FAA approval remains launch- and site-dependent. The FAA began a new environmental review in October 2026 for higher Starbase launch and landing cadence. [FAA, Starship–Super Heavy project at Boca Chica](https://www.faa.gov/space/stakeholder_engagement/spacex_starship)
- NASA’s Inspector General found Starship HLS at least two years late and identified cryogenic propellant transfer as a major unresolved milestone. [NASA OIG, “NASA’s Management of the Human Landing System Contracts,” pp. 13–19](https://oig.nasa.gov/wp-content/uploads/2026/03/final-report-ig-26-004-nasas-management-of-the-human-landing-system-contracts.pdf)

This remains a distinct outcome because it creates a new production location and cost structure, rather than merely increasing the volume of terrestrial compute.

### Terrestrial platform

The second mechanism is that orbital compute remains immaterial during the forecast, but SpaceX earns durable returns by combining terrestrial compute, cloud services, Grok, Cursor, and X distribution.

Evidence supporting the candidate:

- Q3 SI revenue reached $7.560 billion and operating income $431 million despite $1.217 billion of acquisition-related SBC.
- Nameplate compute rose from 0.6 GW to 1.7 GW year over year.
- Management reported additional cloud agreements, higher renewal pricing, and current deployment payback below one year.
- SpaceX secured a binding commitment for up to $40 billion of Vera Rubin GPU finance leases.
- Q1 2027 revenue guidance of $33–37 billion and Q4 capex guidance of $35–40 billion indicate that terrestrial compute, not orbital compute, drives the immediate financial path. [SpaceX, Q3 2026 webcast transcript, pp. 6–9](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf) [SEC/SpaceX, October 24, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm)

Contrary evidence:

- Nine-month SI capex was $39.995 billion, leaving the negative $37.439 billion capital-cash proxy above.
- Customer B represented 24.2% of nine-month consolidated revenue and 34.5% of Q3 revenue, all within SI.
- The identified Anthropic contract is terminable by either party on 90 days’ notice after the first three months.
- Management intends to price much capacity near spot rates and allocate it dynamically between internal and external uses. This benefits current pricing but provides little duration protection.
- Anthropic separately says it has commitments for up to 5 GW from Amazon, 5 GW of Google/Broadcom TPU capacity, Azure/NVIDIA capacity, and SpaceX capacity. SpaceX therefore has no demonstrated captivity over this major source of demand. [Anthropic, “Anthropic and Amazon expand collaboration for up to 5 gigawatts,” April 20, 2026](https://www.anthropic.com/news/anthropic-amazon-compute) [Anthropic, Series H announcement, May 28, 2026](https://www.anthropic.com/news/series-h)
- SpaceX itself warns that GPU rental rates may fall as supply, efficiency, custom accelerators, and competition increase. [SEC/SpaceX IPO materials, AI risk factors](https://www.sec.gov/Archives/edgar/data/1181412/000162828026040610/spacexfwp.htm)

This candidate is retained, but it requires customer diversification and positive capital-cash generation—not installed gigawatts or adjusted EBITDA alone.

### Connectivity core

The third mechanism is that the AI build fails to earn adequate returns or is deliberately constrained, while Starlink broadband, mobile, aviation, Starshield, and Falcon/Starship launch become the self-funding economic core.

Evidence supporting the candidate:

- Connectivity already generated the only positive nine-month segment capital-cash proxy: $3.543 billion, or 27.7% of segment revenue.
- Q3 Connectivity operating income was $2.367 billion on $5.248 billion of revenue.
- Consumer subscribers reached 13.6 million, enterprise and government revenue increased 91% year over year, and 3,800 aircraft were equipped.
- Flight 14 demonstrated that Starship can deploy materially more capacity per mission.
- The FCC authorized 15,000 Gen2 satellites and expanded relevant spectrum use. [FCC, January 9, 2026 Gen2 authorization](https://docs.fcc.gov/public/attachments/DA-26-36A1.pdf)
- The pending EchoStar transaction covers 65 MHz for approximately $19.6 billion, while the later 800-MHz agreement addresses indoor coverage. Qualcomm will supply terrestrial 5G base-station platforms, with rollout planned from 2027. [SEC/SpaceX 10-Q, Liquidity—Spectrum Transaction](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm) [Qualcomm, “SpaceX Selects Qualcomm,” November 4, 2026](https://www.qualcomm.com/news/releases/2026/11/spacex-selects-qualcomm-to-accelerate-starlink-mobile-s-nationwi)

Contrary evidence:

- Consumer ARPU was $69 in Q3 2026 versus $83 in Q3 2025.
- The V2 Mobile system depends on Starship, regulatory approvals, spectrum closings, and—in some international bands—phone hardware modifications for which SpaceX has no direct manufacturer agreements. [SEC correspondence, May 7, 2026, pp. 17–18](https://www.sec.gov/Archives/edgar/data/1181412/000162827926000584/filename1.htm)
- Amazon Leo had begun full-scale deployment, manufactured its 1,000th satellite, secured more than 100 launches, planned initial service in 2026, and signed AT&T for enterprise and public-sector distribution. [Amazon, Leo Vulcan announcement, November 9, 2026](https://www.aboutamazon.com/news/amazon-leo/amazon-leo-vulcan-satellites-launch) [Amazon Q3 2026 earnings release](https://ir.aboutamazon.com/files/doc_earnings/2026/q3/earnings-result/AMZN-Q3-2026-Earnings-Release.pdf)
- Terrestrial fiber, cable, and cellular remain substitutes in dense markets.
- Management’s stated preference is aggressive reinvestment, making a disciplined AI retrenchment less certain even if returns weaken.

The candidate is retained because Connectivity has demonstrated positive capital economics independent of orbital AI.

### Capital trap

The fourth mechanism is continued solvency without adequate returns: SpaceX keeps building terrestrial compute, Terafab, Starship infrastructure, satellites, and mobile networks faster than customer duration and cash economics justify. Revenue can grow rapidly while owner cash remains negative and existing shareholders absorb debt, leases, SBC, and equity issuance.

Evidence supporting it:

- TTM owner cash flow was negative $30.144 billion even after $16.253 billion of net borrowing.
- Management targets roughly 13 GW of terrestrial compute by the end of 2027, versus 1.7 GW at September 2026.
- Q4 capex guidance alone is $35–40 billion.
- Existing non-cancelable commitments were $37.840 billion before the $40 billion GPU lease.
- The EchoStar spectrum transaction requires about $11.1 billion of fixed-price equity consideration and up to $8.5 billion for debt payoff or cash.
- Cursor created $36.646 billion of goodwill and $23.376 billion of post-acquisition service awards.
- Customer duration is materially shorter than the useful and financing lives of the infrastructure.

Contrary evidence:

- Cash and current securities totaled $89.855 billion.
- Nine-month CFO was positive $13.097 billion.
- Connectivity already generates positive capital cash.
- SpaceX had $5.25 billion of undrawn credit capacity and successfully issued $25 billion of long-term notes.
- Management says compute capacity is currently renewing at higher prices and could be rented several times over.

This candidate remains separate from restructuring because the company can remain liquid and operational for years while earning poor returns.

### Restructuring

Default, bankruptcy, coercive recapitalization, or liquidation is a separate mechanism rather than the bottom rung of an operating scenario.

Evidence for a non-zero probability:

- Debt principal plus finance leases was approximately $39 billion.
- Existing commitments, the GPU lease, spectrum payments, and management’s compute plan can consume much of current liquidity.
- SpaceX says future funding needs could change materially and that additional finance may not be available on acceptable terms. [SEC/SpaceX 10-Q, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm)

Evidence against a large probability:

- Current liquidity is substantial.
- Debt maturities are staggered, with most principal after 2030.
- Connectivity is profitable and could be separately financed or monetized.
- The company has demonstrated access to equity, unsecured debt, secured/vendor finance, and customer-related capital.

The resulting restructuring probability is low but cannot be zero.

## Candidates not retained as standalone outcomes

**Tesla combination:** Both companies formed independent committees, but no terms had been agreed, Musk described a 50% vote of all Tesla shares as a high hurdle, and the transaction can coexist with any operating mechanism above. It is therefore a condition inside every outcome, not a standalone operating outcome. Any signed terms would require the model stage to replace the share denominator and include the exact consideration and acquired economics. [Tesla Q3 2026 Form 10-Q, Item 5](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm) [SpaceX Q3 transcript, pp. 9–10](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf)

**Starlink Mobile alone:** Mobile uses the same constellation, spectrum, launch, terminal, and distribution system as Connectivity. It changes the size of Orbital platform, Terrestrial platform, or Connectivity core but does not define which economic mechanism prevails.

**Terafab alone:** A successful fab improves chip availability and cost in O1 or O2; failure raises capex and impairment in O3 or O4. It is not a complete company path.

**Macro, regulatory, cyber, litigation, or political shock:** Each is cross-cutting and is assigned to the operating outcome its consequences produce.

**Don Harrison’s board departure:** The company announced his November 4 departure but disclosed no disagreement or strategy change. It is rejected as an outcome mechanism. [SpaceX Investor Relations, November 6, 2026 update](https://ir.spacex.com/updates/)

## Economic sizing principles

All owner-cash margins below use:

\[
\frac{\text{normalized common NI + D\&A - capex - WC investment - other reinvestment + net borrowing}}{\text{revenue}}
\]

SBC remains an expense. Equity issuance does not enter owner cash; it appears through dilution. Debt proceeds enter once as net borrowing, and the corresponding debt is not separately added again to operating value.

The margin and growth ranges are judgments bounded by primary evidence, not DCF schedules:

- Connectivity’s 27.7% current capital-cash proxy supports mature positive consolidated margins if SI investment is controlled.
- The negative 342.3% SI proxy prevents assuming current adjusted EBITDA converts to owner cash.
- The company’s $100 billion December run-rate objective and $33–37 billion Q1 2027 guidance support unusually high near-term revenue growth, but not its duration.
- Current cash, debt access, and finance leases support early investment; none proves terminal returns.

## Probability judgments

**O1 Orbital platform — 18%.** First orbital payload delivery materially improves the evidence compared with the pre-Flight-14 position. SpaceX also controls launch, satellite manufacturing, networking, and terrestrial AI know-how. Against that, full reuse, rapid reflight, space-qualified compute, paying orbital customers, and positive orbital capital economics remain wholly unproven. The 18% applies to commercially material orbital compute by P6, not merely a demonstration satellite.

**O2 Terrestrial platform — 37%.** This is the largest probability because it extrapolates an already operating 1.7-GW platform, current cloud revenue, Q3 operating profit, signed GPU financing, and verified customer demand. It is held below one-half because customer concentration, short termination rights, competing Anthropic capacity, spot pricing, $39.995 billion of nine-month SI capex, and refresh risk leave returns unproven.

**O3 Connectivity core — 26%.** Connectivity already supplies the strongest evidence of positive capital economics and has several issued regulatory and installed-scale barriers. The probability is constrained by Amazon Leo, declining year-over-year consumer ARPU, mobile-device dependencies, spectrum costs, and management’s demonstrated preference for continued AI investment rather than early retrenchment.

**O4 Capital trap — 15%.** The combination of short-duration compute demand and long-duration infrastructure, management’s 13-GW ambition, very high commitments, acquisition goodwill, and contingent dilution creates a meaningful path to prolonged negative owner cash without immediate insolvency. Strong liquidity and a profitable Connectivity segment keep this below the combined profitable-platform paths.

**O5 Restructuring — 4%.** This reflects the possibility that capex, commitments, or a demand reversal exhaust funding before assets can be monetized. Cash, securities, staggered maturities, credit access, positive CFO, and saleable Connectivity assets make formal restructuring a tail outcome.

The probabilities were set individually and sum to exactly **1.000000000000**; they were not rescaled.

## Partition rule

The following tests classify every future exactly once. Tests use audited filings, regulator records, binding transaction documents, and other official company disclosures. Where a segment owner-cash figure is not reported, the observable capital-cash proxy is segment operating income plus D&A less capex, supplemented by disclosed working capital and other reinvestment.

1. **Restructuring test—at every P1–P10 end.** Assign **O5 Restructuring** if at any time through P10 SpaceX or its principal operating holding company files bankruptcy, enters receivership, misses a material debt payment beyond its cure period, completes a distressed exchange involving principal reduction or involuntary equity conversion, or completes a going-concern recapitalization that transfers control to creditors. Test this first even if another operating condition had previously been met.

2. **Orbital-platform test—technology by P6, persistence through P10.** If O5 does not apply, assign **O1 Orbital platform** only if by P6:

   - at least three paid missions have used both a previously flown Starship booster and previously flown upper stage, demonstrating repeatable full-stack reuse;
   - SpaceX provides production orbital-compute service to at least two unaffiliated paying customers, rather than demonstrations or internal experiments; and
   - by P10 the orbital-compute activity remains in commercial operation and has produced two consecutive trailing-twelve-month periods of positive capital cash.

   A pilot beginning after P6 is a condition inside the later-tested outcome, not O1, because it does not operate long enough to define the ten-period economics.

3. **Terrestrial-platform test—assessed annually from P3 through P8 and confirmed at P10.** If neither O5 nor O1 applies, assign **O2 Terrestrial platform** if terrestrial SI:

   - has at least three unaffiliated material customers and no single customer supplies more than 25% of consolidated revenue;
   - produces positive operating income plus D&A less capex for two consecutive trailing-twelve-month periods;
   - coincides with positive consolidated owner cash **before net borrowing** for those periods; and
   - remains commercially material and capital-cash positive at P10.

   Internal Grok/Cursor use can contribute, but installed gigawatts, adjusted EBITDA, or revenue without these cash tests do not satisfy the rule.

4. **Connectivity-core test—assessed annually from P3 through P8 and confirmed at P10.** If O5, O1, and O2 do not apply, assign **O3 Connectivity core** if:

   - consolidated owner cash before net borrowing is positive for two consecutive trailing-twelve-month periods;
   - Connectivity remains capital-cash positive and, together with Space, supplies the majority of positive segment capital cash;
   - SI investment is funded within consolidated internally generated cash rather than requiring recurring net new borrowing; and
   - those conditions remain in place at P10.

   This includes explicit AI retrenchment and quieter paths where SI remains a smaller application business.

5. **Residual test.** Assign every remaining solvent future to **O4 Capital trap**. This includes late orbital pilots, temporary compute profits, mixed operating paths that fail the persistence tests, continued losses despite revenue growth, and cases where Connectivity weakens while the company remains financed.

6. **Cross-cutting events.** A Tesla combination, acquisition, regulatory ban, cyberattack, litigation loss, geopolitical event, recession, launch mishap, or spectrum decision is assigned to whichever of tests 1–5 its actual operating and financing consequences satisfy. A Tesla transaction does not override the rule; its consideration and dilution are modeled within the assigned outcome.

7. **Unobservable information.** If the company ceases providing enough segment disclosure to apply a positive O1–O3 test, the test is not presumed satisfied. The future remains O4 unless official evidence establishes O5.

Pairwise overlap is eliminated by ordering: O5 precedes all operating outcomes; O1 precedes terrestrial outcomes; O2 precedes O3; O3 requires O2 to fail; and O4 is the residual. Every future is therefore covered.

### Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| O1 | **Orbital platform** | P1–P3: Starship recovery/reflight and V3/Mobile deployment require heavy capex; judgmental revenue growth 35–60% and owner-cash margin negative 70% to negative 20%. P4–P6: paid orbital compute begins, launch cadence and reuse lower deployment cost, and Connectivity supplies distribution. P7–P10: orbital compute, Connectivity, and terrestrial applications form one integrated platform; revenue growth judgment 15–25% and P10 owner-cash margin 20–30%. Financing uses existing cash, GPU/vendor leases, debt, and possible equity in early periods; net borrowing then falls as operations self-fund. | **18%** | Supported by Flight 14, integrated launch/constellation moats, and filed 2028 roadmap. Limited by wholly untested orbital compute, lack of full reuse, regulatory cadence, and absent customer economics. | Technology/customer test by **P6, November 9, 2032**; positive commercial persistence confirmed at P10 |
| O2 | **Terrestrial platform** | Orbital compute remains immaterial. P1–P3: terrestrial compute, cloud contracts, Cursor, and Grok drive judgmental 30–50% growth; capex keeps owner-cash margin negative 60% to negative 10%. P4–P6: customer diversification and utilization slow growth to 15–25% while owner cash turns positive. P7–P10: mature terrestrial SI plus Connectivity produces 8–15% growth and 15–25% owner-cash margin. Terafab may assist but is not required. Early funding uses cash, the $40 billion GPU lease, vendor/customer finance, and debt; no recurring net borrowing after the positive-cash test. | **37%** | Existing revenue, 1.7 GW, Q3 SI operating profit, signed leases, and external demand support it. Short contracts, concentration, alternative Anthropic suppliers, price competition, refresh cycles, and extreme capex oppose it. | Earliest after two qualifying annual periods; final persistent classification by **P10, November 9, 2036** |
| O3 | **Connectivity core** | SI fails the durable-return test and is curtailed or held within internally generated cash. Broadband, enterprise, aviation, Starshield, mobile, and launch dominate. P1–P3 growth judgment 10–25%; existing compute, spectrum, and satellite commitments keep owner-cash margin negative 40% to negative 10%. By P5 core cash generation covers investment. P6–P10 growth settles at 5–12% with 15–25% owner-cash margin. Financing pays existing commitments from cash and core cash flow, avoids repeated mega-leases, and uses little or no sustained net borrowing. | **26%** | Connectivity already has a 27.7% capital-cash proxy, issued spectrum authority, scale, and government/aviation demand. Amazon Leo, mobile-device dependencies, ARPU pressure, and reluctance to retrench SI are contrary evidence. | Two consecutive core-funded periods, earliest P3–P5; persistence confirmed at P10 |
| O4 | **Capital trap** | Revenue can grow 15–35% initially, but short contracts, falling compute prices, low utilization, competitive connectivity, or repeated Starship delays prevent returns. Management continues large SI, Terafab, constellation, and launch-site investment. P1–P3 owner-cash margin is negative 70% to negative 20%; by P10 it remains negative 15% to positive 5%. The company stays solvent through cash consumption, secured/vendor debt, leases, asset monetization, and repeated equity/SBC dilution. | **15%** | TTM owner cash was negative 94.1% after net borrowing; SI’s capital-cash proxy was negative 342%; commitments and customer-duration mismatch are large. Cash, positive CFO, Connectivity, and financing access keep this from being the leading path. | Residual determination at **P10, November 9, 2036**, after O1–O3 persistence tests fail |
| O5 | **Restructuring** | Compute or launch investment and commitments outrun available cash and refinancing. Before the event, owner-cash margin is generally below negative 50%. Operations are reorganized through bankruptcy, distressed exchange, creditor recapitalization, forced asset sale, or liquidation. Post-event owner-cash margin is not a meaningful common-equity valuation input; recoveries replace the DCF. | **4%** | Non-zero because of debt, $37.8 billion of prior commitments, the GPU lease, spectrum obligations, and management’s capex ambition. Low because liquidity is $89.9 billion, maturities are staggered, CFO is positive, and Connectivity is financeable. | Immediately upon a qualifying legal or financing event in any P1–P10 |

### Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Orbital AI deployment | Management, IPO promotion, news and trade coverage | Flight 14 reached orbit, but filings say orbital compute has never been operated and may never be commercial. [SpaceX Flight 14](https://www.spacex.com/launches/starship-flight-14) [SEC IPO risk supplement](https://www.sec.gov/Archives/edgar/data/1181412/000162828026040610/spacexfwp.htm) | **Drives O1.** Kept despite valuation difficulty because it creates a distinct cost and production mechanism. |
| Full Starship reuse and launch cadence | Management; NASA and regulatory scrutiny | Management targeted recovery and much higher cadence; NASA OIG and FAA records document unresolved refueling, mishap, and environmental constraints. [Q3 transcript pp. 1–3](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf) [NASA OIG](https://oig.nasa.gov/wp-content/uploads/2026/03/final-report-ig-26-004-nasas-management-of-the-human-landing-system-contracts.pdf) | **Drives O1; conditions O3 and O4.** Full reuse is required for O1, while partial capability still supports V3 and Mobile in other outcomes. |
| Terrestrial compute payback and 13-GW plan | Adam Jonas, Doug Anmuth, company management | Management claimed sub-one-year payback and targeted roughly 13 GW by end-2027, while filings show $39.995 billion of nine-month SI capex. [Q3 transcript pp. 6–9](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf) [Q3 release pp. 4–7](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066482/spaceexplorationtechnologi.htm) | **Drives O2 or O4.** Installed capacity is not sufficient; customer diversification and owner cash decide between them. |
| Anthropic contract durability | Filings, news, customer announcements | SpaceX contract can terminate on 90 days’ notice; Anthropic reports large alternative Amazon, Google, Microsoft, and NVIDIA capacity. [SpaceX prospectus p. 13](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm) [Anthropic compute announcement](https://www.anthropic.com/news/anthropic-amazon-compute) | **Conditions O2 and O4.** Strong demand is favorable, but alternative capacity rejects customer captivity. |
| GPU lease and funding | Company announcement; Doug Anmuth call question | Up to $40 billion binding finance-lease commitment; management identifies operating cash, debt, and vendor/customer capital as sources. [SpaceX GPU lease 8-K](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm) | **Conditions O1, O2, O4, and O5.** Accelerates build if demand persists; raises fixed funding exposure otherwise. |
| Starlink Mobile and 800-MHz spectrum | Kutgun Maral call question, company and Qualcomm announcements | FCC authorizations, pending spectrum, Qualcomm terrestrial equipment, and a 2027 rollout plan are real; handset and closing dependencies remain. [FCC order](https://docs.fcc.gov/public/attachments/DA-26-36A1.pdf) [Qualcomm announcement](https://www.qualcomm.com/news/releases/2026/11/spacex-selects-qualcomm-to-accelerate-starlink-mobile-s-nationwi) | **Conditions O1–O3.** Not separate because it extends the Connectivity platform shared by those outcomes. |
| Amazon Leo competition | News and trade press | Amazon reports full-scale deployment, more than 100 secured launches, initial service in 2026, and AT&T enterprise distribution. [Amazon Leo overview](https://www.aboutamazon.com/what-we-do/devices-services/amazon-leo) [Amazon Q3 release](https://ir.aboutamazon.com/files/doc_earnings/2026/q3/earnings-result/AMZN-Q3-2026-Earnings-Release.pdf) | **Conditions O3 and O4.** It attacks Starlink’s efficient-scale durability but does not independently define SpaceX’s path. |
| Tesla combination | Analyst Q&A, news, management | Both companies formed special committees; no terms; Tesla shareholder hurdle remains. [Tesla Q3 10-Q, Item 5](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm) | **Conditions every ID; rejected as standalone.** It can accompany any operating mechanism and cannot be economically specified before terms. |
| Terafab | Adam Jonas call question and company announcement | Research-fab test chip targeted for mid-2027 and volume production aspirationally targeted for late 2028; management expressly applied large error bars. [Q3 transcript p. 8](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf) [SpaceX Terafab update](https://new.spacex.com/updates) | **Conditions O1, O2, and O4.** Success may lower chip cost; delay or failure adds capital loss. Not a complete outcome itself. |
| Cursor integration | Company announcement and filing | $42.474 billion GAAP consideration, $36.646 billion goodwill, $23.376 billion service awards, and $608 million partial-quarter revenue. [SpaceX 10-Q, Note 20](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm) | **Conditions O2 and O4.** Retention and monetization affect terrestrial SI returns; acquisition alone is not a company path. |
| Spectrum consideration and dilution | Company and EchoStar filings | Approximately $19.6 billion total consideration, including about 261.8 million Class A shares and up to $8.5 billion of debt payoff/cash. [SpaceX 10-Q, Spectrum Transaction](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm) | **Conditions O1–O4.** Must enter financing and diluted-share schedules in the model; it does not choose the operating mechanism. |
| Regulation, litigation, cyber, and political action | News, advocacy groups, and company risk disclosures | FAA, FCC, DSA, environmental, privacy, AI, government-contract, and pending litigation exposures are confirmed in filings and agency orders. [SpaceX 10-Q, Note 16](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm) | **Conditions the outcome its consequences create.** Rejected as a standalone cross-cutting shock. |
| Board departure | Company announcement | Don Harrison stepped down November 4 after more than a decade; no dispute or strategy change disclosed. [SpaceX Investor Updates](https://ir.spacex.com/updates/) | **Rejected.** No primary evidence connects the departure to a material change in operating mechanism. |