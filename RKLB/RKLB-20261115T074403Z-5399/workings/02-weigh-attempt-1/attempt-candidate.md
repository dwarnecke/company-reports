# Rocket Lab Corporation (RKLB) — Weigh

**Security:** Rocket Lab Corporation Class A common stock, Nasdaq Global Select Market, ticker RKLB.  
**Valuation and evidence date:** November 15, 2026.  
**Purpose:** Define and probability-weight distinct operating outcomes. No market quote, analyst estimate, reverse DCF, discount schedule, or per-share valuation is used.

## Conclusion

Seven mutually exclusive outcomes best represent Rocket Lab’s possible paths. They separate first on whether the Iridium acquisition closes and then on the mechanisms that govern the combined or standalone company.

The two most important gates are:

- **Iridium closes: 78% judgment.** Antitrust review, SEC registration, shareholder approval, and financing arrangements have substantially progressed. FCC and foreign approvals remain outstanding and can still impose conditions, delay closing, or terminate the transaction.
- **Neutron achieves repeat commercial service with positive owner economics: 44% judgment.** This is deliberately more demanding than completing one successful flight. Contracted demand is now visible, but qualification failures, the composite-dome manufacturing problem, schedule slippage, reusability, fleet capex, and production cadence remain unresolved.

The modal outcome is **Integrated Network at 32%**, not because either transaction completion or a first Neutron launch alone is sufficient, but because both must be followed by repeat operations, controlled integration, and economical funding of Iridium’s replacement constellation. **Network Anchor at 28%** is nearly as likely: Iridium closes and supplies recurring cash, while Neutron remains delayed, subscale, or is curtailed.

The probabilities sum to exactly **1.000000000000** without rescaling.

## Complete causal partition

The outcomes form a complete, non-overlapping tree:

```text
Iridium closes — 78%
├─ Integrated Network — 32%
├─ Network Anchor — 28%
├─ Merger Overreach — 15%       (remains solvent)
└─ Capital Restructuring — 3%   (default or restructuring)

Iridium does not close — 22%
├─ Launch Prime — 12%
├─ Standalone Platform — 8%
└─ Standalone Retrenchment — 2%
```

Cross-cutting shocks—including government budget interruptions, cyber events, launch failures, recession, customer cancellations, geopolitical restrictions, and supply-chain problems—are conditions within these outcomes rather than separate outcomes.

## Evidence that decides the distribution

### 1. The Iridium transaction is advanced, but not complete

Several material closing conditions have already been satisfied:

- The HSR waiting period expired August 12, 2026.
- The Form S-4 became effective August 26.
- Iridium shareholders approved the transaction September 24.
- The original $3.6 billion bridge commitment was terminated without a draw after Iridium’s lenders amended its existing credit agreement so approximately **$1.775 billion** of Iridium term debt can remain outstanding after closing. Rocket Lab USA will guarantee that debt after closing. These are sourced facts from Rocket Lab’s Q3 2026 10-Q, Note 1, “Pending Acquisition.” [SEC, Rocket Lab Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm)

The remaining conditions are meaningful:

- FCC consent and specified foreign investment, satellite, and communications approvals remain outstanding.
- The FCC found the applications acceptable for filing and established a pleading cycle ending November 9, 2026, but acceptance for filing is not approval. [FCC, “Applications Filed for Transfer of Control of Iridium to Rocket Lab,” DA 26-985, pp. 1–2](https://docs.fcc.gov/public/attachments/DA-26-985A1.pdf)
- The S-4/A states that the FCC may refer the transaction to Team Telecom and that approvals can be delayed or conditioned. The transaction end date is June 28, 2027, automatically extendable for specified regulatory conditions first to September 28 and then December 28, 2027. [SEC, Rocket Lab/Iridium Form S-4/A, pp. 23–32 and 101–129](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001606/g085885_s4a.htm)
- The combined-company risk factors acknowledge that customers, suppliers, distributors, and government counterparties may reduce relationships because they do not want to concentrate more work with a single company. Form S-4/A, “Risks Relating to Rocket Lab after Consummation,” pp. 30–32.

**Probability implication:** Financing availability is no longer the principal closing uncertainty. Regulatory consent, possible national-security review, foreign approvals, and imposed behavioral conditions are. I assign **78%** to closing and **22%** to non-closing. This is a subjective judgment from the completed and remaining gates, not an empirical merger-arbitrage frequency.

No general termination fee is assumed in the no-deal branch. The disclosed **$223.62 million** fee is payable by Iridium only in specified circumstances and therefore is not treated as automatic Rocket Lab cash proceeds. Form S-4/A, definition of “Termination Fee” and “Termination,” pp. x and 128–129.

### 2. Neutron demand is evidenced; repeat service is not

Positive evidence:

- Rocket Lab reported eight new Neutron missions across five operators worth more than **$515 million**, several at a **$70 million** base price.
- The first 16 missions are booked. Disclosed customers include ICEYE, Muon Space, Starcloud, Kepler Communications, and the U.S. Space Force.
- Contract dates extend from late 2028 through 2030, and Rocket Lab says its next externally available opportunities are in the 2030s. These are sourced contract announcements, although future cancellation and milestone rights are not fully disclosed. [Rocket Lab, “Lands Over $515M in Neutron Launch Deals,” November 9, 2026](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-lands-over-515m-neutron-launch-deals-constellation)
- The Department of Defense Office of Strategic Capital signed a **$150 million conditional loan commitment** intended to expand Neutron production and recovery infrastructure after the initial launch. The loan remains subject to financial, technical, legal, investment, and other diligence conditions. [Office of Strategic Capital, November 9, 2026 announcement](https://www.publicnow.com/view/E17209AD95614FE26CF409CC32AD3824AAA96D50)

Contrary evidence:

- Neutron was originally expected substantially earlier. In January 2026, a first-stage qualification tank failed during testing.
- In October 2026, Rocket Lab found voids in a composite propellant-tank dome, requiring process changes, validation, and a replacement dome. The inaugural launch is now expected in 2027, with no more precise date until manufacturing and test work is completed.
- Remaining tasks include replacement-dome inspection, first-stage assembly, and hydrostatic and cryogenic testing. Rocket Lab itself states that qualification, manufacturing, integration, and test risk can cause further delays. These are sourced facts from Rocket Lab’s Q3 2026 10-Q, MD&A, “Recent Developments—Neutron Update.” [SEC filing](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm)
- Even after a successful first flight, fleet hardware, marine recovery assets, launch infrastructure, refurbishment, and production working capital must be funded. Management’s unofficial Q3 call transcript distinguished adjusted-EBITDA timing from later cash-flow breakeven because of fleet capital needs. This statement is used only to identify the issue; outcome economics use the filings and owner-cash bridge. [StockAnalysis, Rocket Lab Q3 2026 call transcript, CFO Q&A](https://stockanalysis.com/stocks/rklb/transcripts/729286-q3-2026/)

For this analysis, “Neutron success” therefore means:

1. a successful inaugural mission;
2. repeat commercial and government missions;
3. demonstrated production cadence and acceptable reliability;
4. launch economics that cover depreciation, fleet capex, working capital, and other reinvestment; and
5. progress toward those conditions by 2030.

**Probability implication:** The unconditional probability of that complete mechanism is **44%**, represented by I1 plus I5. The booked manifest raises this judgment materially above a pre-contract development program, but it does not establish reliability, cadence, reuse economics, or owner cash.

### 3. Rocket Lab’s core platform has real contracted scale, with fixed-price and cancellation risk

Rocket Lab’s September 30, 2026 backlog was **$3.573 billion**, comprising:

- Launch Services: **$1.848 billion**
- Space Systems: **$1.725 billion**

Backlog rose from $1.847 billion at December 31, 2025. Rocket Lab excludes unexercised customer options from its reported backlog, but launch and spacecraft contracts normally include customer delay or termination rights. These are sourced facts from the Q3 2026 10-Q, MD&A, “Backlog.” [SEC filing](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm)

Evidence supporting a durable standalone business includes:

- The Space Development Agency awarded Rocket Lab a firm-fixed-price OTA with potential value of **$805 million** for 18 Tranche 3 Tracking Layer vehicles, following its earlier Tranche 2 award. Four prime teams received Tranche 3 awards, demonstrating both Rocket Lab’s qualification and continued competition. [Space Development Agency, “Awards to Build 72 Tracking Layer Satellites,” December 19, 2025](https://www.sda.mil/space-development-agency-makes-awards-to-build-72-tracking-layer-satellites-for-tranche-3/)
- Rocket Lab reported passing the Tranche 3 system requirements review in May 2026. [Rocket Lab, “Achieves Milestone for Missile Defense Constellation”](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-achieves-milestone-missile-defense-constellation)
- A **$190 million** agreement covers 20 HASTE launches over four years, providing a distinct defense-testing demand source. [Rocket Lab, “Secures $190M Contract for 20x HASTE Launches”](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-secures-190m-contract-20x-haste-launches-cements)
- Nine-month 2026 Launch Services revenue and cost imply continuing improvement in Electron/HASTE unit economics: approximately **$8.7 million revenue and $4.9 million cost per launch**, versus $8.2 million and $5.5 million in the comparable period. This is derived from the filing’s launch revenue, launch cost, and launch-count disclosures.

The contrary evidence is that the largest government spacecraft awards are firm-fixed-price, transferring execution and cost-overrun risk to Rocket Lab. Backlog can also move through termination rights. Rocket Lab was not among the eight companies selected for NASA’s new CLPS 2 framework, demonstrating that end-to-end capability does not assure every major government competition. [NASA, November 2026 CLPS 2 award announcement](https://www.nasa.gov/news-release/nasa-awards-moon-base-transportation-technology-science-projects/)

The CLPS decision is evidence against an assumed universal government win rate, not a separate company outcome: no CLPS 2 award was included in reported backlog.

### 4. Iridium supplies current cash but introduces a replacement-cycle cliff

Iridium is not simply a high-margin annuity. It combines recurring service cash with substantial network-replacement requirements and debt.

#### Iridium trailing owner-cash bridge

USD millions; TTM equals FY2025 plus nine months 2026 less nine months 2025:

| Line | FY2025 | 9M 2026 | 9M 2025 | Derived TTM |
|---|---:|---:|---:|---:|
| Revenue | 871.659 | 690.027 | 658.719 | **902.967** |
| Net income | 114.372 | 138.169 | 89.507 | **163.034** |
| D&A | 210.207 | 169.698 | 157.479 | **222.426** |
| Capex | 100.280 | 79.238 | 66.791 | **112.727** |
| Working-capital investment | 9.465 | (7.932) | 21.323 | **(19.790)** |
| Net borrowing | (33.024) | 46.719 | 16.976 | **(3.281)** |

The policy owner-cash calculation is:

```text
163.034 net income
+222.426 D&A
-112.727 capex
-(-19.790) working-capital investment
-3.281 net borrowing
=289.242 raw TTM owner cash
```

Iridium’s TTM net income contains a **$101.045 million derived equity-method remeasurement gain**. Removing only that identified gain gives:

```text
289.242 - 101.045 = 188.197
```

Thus, gain-adjusted Iridium owner cash was **$188.197 million**, or **20.84% of $902.967 million revenue**. Nine-month 2026 transaction expenses of $36.3 million are disclosed separately and not added back because their after-tax effect cannot be precisely reproduced from the aggregate disclosure.

Iridium also spent **$179.801 million cash** acquiring the remaining Aireon interest. Treating that payment as other reinvestment reduces unadjusted period owner cash from $289.242 million to **$109.441 million**. It is a non-recurring acquisition, so it is not embedded as an annual operating requirement.

Source figures are from Iridium’s consolidated statements and cash-flow working-capital lines in its [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000009/irdm-20251231.htm) and [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm), including Note 5, “Aireon Acquisition,” and Note 6, “Debt.”

#### Debt and replacement investment

At September 30, 2026, Iridium reported approximately **$2.110 billion** of Term Loan and Aireon borrowings. This included a $183.4 million seller loan due one year after the Aireon closing and a $175 million Aireon term loan bearing SOFR plus 6.25%, with a 5.0× Aireon leverage covenant. These are sourced facts from Iridium’s Q3 2026 10-Q, Notes 5 and 6.

The S-4/A’s Iridium/Aireon management forecast is unaudited prospective information, not adopted guidance. Nevertheless, it is important primary evidence of the expected replacement cycle:

| Year | Revenue | Unlevered FCF | Unlevered FCF margin |
|---|---:|---:|---:|
| 2027 | $1,039m | $395m | 38.0% |
| 2030 | 1,242 | 529 | 42.6% |
| 2031 | 1,323 | **(21)** | **(1.6%)** |
| 2033 | 1,466 | 66 | 4.5% |
| 2035 | 1,594 | 135 | 8.5% |

The S-4/A states that the extended 2031–2035 forecast was prepared to include capital expenditures for expected constellation upgrades. “Unlevered FCF” is NOPAT plus D&A less capex and working-capital changes; it is before interest and financing and therefore is not policy owner cash. [Form S-4/A, “Iridium Unaudited Prospective Financial Information,” pp. 78–80](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001606/g085885_s4a.htm)

**Implication:** Iridium improves near-term funding capacity but does not eliminate capital risk. The decisive integrated-company question is whether Rocket Lab can preserve Iridium’s service cash, finance replacement satellites, and execute Neutron and fixed-price spacecraft programs simultaneously.

### 5. Vertical integration is a conditional benefit, not a booked synergy

Management promotes the ability to manufacture satellites, launch payloads, and operate a communications network inside one company. There is a plausible causal mechanism:

- internal satellite manufacture and launch could reduce replacement procurement cost;
- Iridium service cash could fund vehicle and spacecraft capacity;
- network ownership could create recurring demand for Rocket Lab systems.

But the acquisition materials disclose no quantified, contracted synergy schedule, and the S-4/A’s financial adviser used public Rocket Lab forecasts rather than an internal Rocket Lab management forecast. Form S-4/A, pp. 78–82.

Internal launch is also not costless owner cash. It substitutes capitalized internal work for third-party procurement and still consumes engines, launch hardware, recovery infrastructure, labor, and opportunity cost. The integrated outcome therefore assumes only partial economic benefit until costs are demonstrated.

Customer conflict is a contrary mechanism. Globalstar’s original 17-satellite contract identified Rocket Lab as MDA’s principal satellite-bus subcontractor, with an initial contract price of $327 million. [Globalstar, February 24, 2022 procurement announcement](https://investors.globalstar.com/news-releases/news-release-details/globalstar-signs-contract-mda-new-satellites) Globalstar’s Q3 2026 filing shows that this replacement program is largely delivered or contracted, while its newer 50-plus-satellite generation is contracted through MDA and launches through SpaceX. [Globalstar Q3 2026 Form 10-Q, Note 9, “Satellite Procurement Agreements”](https://www.sec.gov/Archives/edgar/data/1366868/000136686826000046/gsat-20260930.htm)

Thus, potential conflicts can affect future awards and FCC conditions, but the evidence does not support assuming loss of the already delivered Globalstar work.

### 6. Launch competition can come from customers, not only other launch providers

AST SpaceMobile disclosed November 6 agreements with Firefly to build its own 20-ton Blacklift vehicle using licensed Miranda and Vira engine technology. The agreements require $400 million cash plus shares for the license and $500 million for initial engines and engineering support. AST itself warns that design, testing, approvals, funding, manufacturing, and launch reliability remain uncertain. [AST SpaceMobile Q3 2026 Form 10-Q, Note 15 and “Risk Factors”](https://www.sec.gov/Archives/edgar/data/1780312/000119312526453759/asts-20260930.htm)

This does not establish a successful Neutron competitor. It does establish that large constellation operators may internalize launch capacity when external availability or pricing is unattractive. It conditions I1 and I5 by limiting assumed pricing and terminal market share.

## Outcome economics

All outcome margins use the required bridge:

```text
normalized net income attributable to common
+ D&A
- capex
- working-capital investment
- other identified reinvestment
+ net borrowing
= owner cash
```

SBC remains an expense. Net borrowing is not treated as recurring terminal cash unless an outcome expressly requires continuing financing. The endpoint ranges below are **judgments**, not sourced forecasts or DCF values. They describe approximately 2035–2036 economics and give the model stage boundaries to investigate.

### I1 — Integrated Network

- Iridium closes.
- Neutron enters repeat commercial service.
- Rocket Lab preserves Iridium’s subscriber and government relationships.
- Internal spacecraft and launch capacity reduces part, but not all, of the replacement-cycle cost.
- Government and commercial launch remain material external businesses rather than the launch fleet becoming wholly captive.
- Financing consists of the assumed Iridium term debt and Aireon obligations, serviced or refinanced without a major distress issuance.

Endpoint judgment: **$4.0–$5.0 billion revenue**, **10%–16% owner-cash margin**, or **$400–$800 million owner cash**.

The lower end reflects the 2031–2035 replacement cycle and continuing Neutron fleet investment. The upper end requires repeat launches, competitive production cost, retained external customers, and disciplined constellation replacement. No additional unquantified acquisition synergy is assumed.

### I2 — Network Anchor

- Iridium closes and remains operationally healthy.
- Neutron either enters service slowly, fails to reach repeat economics, or is curtailed.
- Iridium and Aireon recurring services become the principal cash source.
- The replacement constellation relies materially on external launch or a mix of external and limited internal capacity.
- Rocket Lab curtails speculative launch spending before it threatens the network.

Endpoint judgment: **$2.6–$3.4 billion revenue**, **5%–10% owner-cash margin**, or **$130–$340 million owner cash**.

This path retains the recurring-network asset but receives little terminal value from Neutron. Margins reflect interest, constellation capex, and a lower-margin Space Systems business.

### I3 — Merger Overreach

- Iridium closes.
- Neutron, fixed-price spacecraft programs, integration, or customer conflicts consume more cash than expected.
- Iridium remains a functioning service network, but replacement capex overlaps with Rocket Lab program losses.
- The company remains solvent through debt rollover, equity issuance, asset sales, program retrenchment, or combinations thereof.
- This outcome expressly excludes default or a court-supervised restructuring.

Endpoint judgment: **$2.0–$2.8 billion revenue**, **−6% to 2% owner-cash margin**, or **−$120 million to $56 million owner cash**.

### I4 — Capital Restructuring

- Iridium closes.
- A severe combination of network weakness, replacement capex, Neutron losses, fixed-price overruns, customer attrition, or refinancing pressure leaves owner cash persistently negative.
- Covenant relief, distressed exchange, default, or formal restructuring becomes necessary.
- This is separate from I3 because securities and debt claims must be valued differently under restructuring.

A normal going-concern endpoint margin is not meaningful. The model stage must value the reorganized or liquidated claims separately and must not fold this tail into I3.

### I5 — Launch Prime

- The Iridium acquisition does not close, leaving Rocket Lab with its standalone liquidity rather than Iridium debt and cash consideration requirements.
- Neutron reaches repeat commercial and government service.
- Rocket Lab becomes a medium-launch and defense-space prime while retaining Electron/HASTE and Space Systems.
- Fleet expansion is funded from retained cash, the conditional OSC facility if closed, customer milestones, and later operating cash rather than Iridium cash.

Endpoint judgment: **$2.5–$3.5 billion revenue**, **8%–14% owner-cash margin**, or **$200–$490 million owner cash**.

### I6 — Standalone Platform

- The Iridium transaction does not close.
- Neutron is delayed, curtailed, or fails to achieve repeat commercial economics.
- Management stops incremental investment before it consumes the standalone liquidity base.
- Electron/HASTE, spacecraft, components, and defense constellation programs provide a viable business.
- Capital intensity declines after current government programs and acquisitions mature.

Endpoint judgment: **$1.4–$2.2 billion revenue**, **4%–9% owner-cash margin**, or **$56–$198 million owner cash**.

### I7 — Standalone Retrenchment

- The Iridium transaction does not close.
- Neutron failure or abandonment coincides with fixed-price overruns, customer cancellations, acquisition impairment, or weaker government win rates.
- Management closes facilities, reduces development work, and focuses on Electron/HASTE and defensible components.
- Retained cash prevents default, distinguishing this path from I4.

Endpoint judgment: **$0.8–$1.3 billion revenue**, **−8% to 0% owner-cash margin**, or **−$64 million to breakeven owner cash**.

## Probability judgments

### I1 Integrated Network — 32%

Supporting evidence includes the substantially advanced acquisition, Neutron’s 16 booked missions, the growing launch backlog, proven Electron operations, multiple government spacecraft awards, and Iridium’s current service cash.

Contrary evidence includes outstanding regulatory approvals, no demonstrated Neutron flight, repeated schedule and qualification problems, customer-conflict risk, integration risk, and Iridium’s 2031–2035 replacement-capex cliff.

At 32%, this is the most likely individual path but not a majority case.

### I2 Network Anchor — 28%

This outcome receives nearly as much probability because it needs only the better-supported acquisition close and continued Iridium service performance; it does not require Neutron to establish high cadence and positive owner economics. Its main contrary evidence is that Rocket Lab may continue funding Neutron too long instead of curtailing it, pushing the result toward I3.

### I3 Merger Overreach — 15%

The combination of approximately $2.1 billion of Iridium/Aireon borrowings, Rocket Lab’s currently negative owner cash, fixed-price programs, acquisition integration, and the replacement cycle supports a material solvent-overreach outcome. Rocket Lab’s large liquidity balance and Iridium’s current cash generation keep this below the combined I1 and I2 probabilities.

### I4 Capital Restructuring — 3%

A restructuring requires multiple adverse developments and therefore receives a low probability. It is not zero because acquisition closing would combine debt, network-replacement capex, launch development, and fixed-price execution risk. This tail is limited to the acquisition-close branch; without the transaction, Rocket Lab’s retained cash makes near-forecast default materially less plausible.

### I5 Launch Prime — 12%

This is the successful Neutron path conditional on the acquisition not closing. The retained standalone liquidity and absence of Iridium integration help the launch program, while the same unresolved technical and cadence risks remain.

### I6 Standalone Platform — 8%

Electron/HASTE and Space Systems have enough contracted demand to support a viable platform even if Neutron does not reach repeat service, provided management curtails spending. The low probability relative to I2 reflects that this path first requires the acquisition to fail.

### I7 Standalone Retrenchment — 2%

This outcome requires both non-closing and serious weakness in the remaining core businesses. Backlog, liquidity, and defense work make it less likely than a viable standalone platform, but termination rights and firm-fixed-price execution risk prevent assigning zero.

## Candidate disposition

- **Retained:** acquisition closing plus integrated Neutron/network success → I1.
- **Retained:** acquisition closing plus stable network but uneconomic Neutron → I2.
- **Retained:** acquisition closing plus solvent integration and capital strain → I3.
- **Retained separately:** default or restructuring → I4.
- **Retained:** no acquisition plus repeat Neutron success → I5.
- **Retained:** no acquisition plus viable Electron/HASTE and Space Systems platform → I6.
- **Retained:** no acquisition plus operating retrenchment, without default → I7.
- **Merged into conditions:** launch-capacity shortage, Golden Dome and broader missile-defense demand, direct-to-device growth, PNT opportunities, government shutdowns, and Electron launch failures.
- **Rejected as standalone outcomes:** a single successful Neutron flight, because it does not establish repeat economics; the CLPS 2 loss, because no related revenue was in backlog; AST Blacklift, because it remains a prospective competitive mechanism; and orbital data centers, because one announced launch customer does not establish an independent business path.

## Limitations and unresolved evidence

- No audited Rocket Lab management forecast covering the full forecast period was disclosed. The S-4/A used public forecasts for Rocket Lab, which are excluded under the policy.
- No quantified, contracted Iridium integration synergy has been disclosed.
- Terms governing cancellation, deposits, and milestone payments for individual Neutron contracts are not public.
- Iridium’s replacement-constellation procurement plan, vendor selection, and use of Neutron are not yet contracted or disclosed.
- The FCC docket was still pending on the valuation date. Completion of the pleading cycle is not regulatory approval.
- The Iridium projections are management prospective information, not guidance or a sourced future fact.
- The endpoint revenue and owner-cash ranges are judgments anchored to current revenue, backlog, contracts, launch pricing, Iridium’s disclosed forecast, and the replacement cycle. They are not fair values.
- Outside ratings, price targets, consensus estimates, and the market quotation were excluded from every probability and economic assumption.

The reproducible calculations are in [02-weigh-outcomes.ps1](C:/Users/Dylan/projects/company-reports/RKLB/RKLB-20261115T074403Z-5399/workings/02-weigh-outcomes.ps1). All linked sources were retrieved November 15, 2026, between approximately 01:45 and 02:23 CST.

## Outcomes

| ID | Name | Operating path | Probability | Rationale | Resolved by |
|---|---|---|---:|---|---|
| I1 | Integrated Network | Iridium closes; Neutron achieves repeat commercial service; external launch demand remains material; Rocket Lab integrates satellite manufacture, launch, and network operations while partly reducing replacement cost. Endpoint judgment: $4.0–$5.0bn revenue and 10%–16% owner-cash margin. | **32%** | Acquisition gates are advanced, Neutron has 16 booked missions, and Iridium supplies recurring cash. Offset by outstanding approvals, Neutron manufacturing and cadence risk, customer conflicts, debt, and the 2031–2035 replacement-capex cycle. | FCC and foreign approvals and closing; successful first Neutron flight followed by several repeat missions; demonstrated production/reuse economics; award and execution of Iridium replacement contracts, observable mainly during 2027–2031. |
| I2 | Network Anchor | Iridium closes and remains healthy, but Neutron is delayed, subscale, uneconomic, or curtailed. Iridium/Aireon services fund a smaller launch and systems platform; replacement launches are partly or mainly external. Endpoint: $2.6–$3.4bn revenue and 5%–10% owner-cash margin. | **28%** | Continued Iridium service performance requires fewer unproved steps than I1. The key uncertainty is whether management curtails uneconomic launch investment early enough. | Closing; Neutron schedule and initial missions; launch-capex decisions; Iridium subscriber, ARPU, government-contract, and replacement-procurement disclosures through 2028–2031. |
| I3 | Merger Overreach | Iridium closes, but integration, Neutron, fixed-price programs, customer conflict, and replacement capex cause persistent weak owner cash. The company remains solvent through equity, asset sales, program cuts, or refinancing. Endpoint: $2.0–$2.8bn revenue and −6% to 2% owner-cash margin. | **15%** | Current Rocket Lab cash burn, approximately $2.1bn of Iridium/Aireon debt, firm-fixed-price work, and the replacement cycle create a credible solvent-overreach mechanism. Liquidity and Iridium service cash limit the probability. | Combined-company owner-cash reports; program charges; customer losses; leverage and covenant disclosures; equity or asset-sale financing; constellation budget and schedule, principally 2027–2032. |
| I4 | Capital Restructuring | Iridium closes; network weakness, program losses, and replacement/refinancing demands make owner cash persistently negative and lead to covenant relief, distressed exchange, default, or restructuring. | **3%** | Multiple adverse events are required, but the combination of debt, replacement capex, and development risk creates a non-zero restructuring tail. | Going-concern or covenant disclosures, missed payments, distressed exchanges, bankruptcy filings, or a formal recapitalization. |
| I5 | Launch Prime | Iridium does not close; Rocket Lab retains standalone liquidity; Neutron reaches repeat commercial and national-security service; Electron/HASTE and Space Systems remain complementary businesses. Endpoint: $2.5–$3.5bn revenue and 8%–14% owner-cash margin. | **12%** | Strong booked Neutron demand and government qualification support the path; it still depends on non-closing and successful technical, production, and cash economics. | Transaction termination plus repeat Neutron missions, fleet-capex and refurbishment disclosures, launch gross profit, cadence, and customer renewals through 2027–2030. |
| I6 | Standalone Platform | Iridium does not close; Neutron does not achieve repeat economics and is curtailed; Electron/HASTE, spacecraft, components, and defense constellations form a viable company. Endpoint: $1.4–$2.2bn revenue and 4%–9% owner-cash margin. | **8%** | Backlog and government awards support the core platform, while fixed-price risk and the need for disciplined Neutron termination constrain it. | Transaction termination; explicit Neutron curtailment; SDA/HASTE delivery margins; continuing backlog conversion and positive owner cash. |
| I7 | Standalone Retrenchment | Iridium does not close; Neutron failure coincides with fixed-price overruns, cancellations, weaker awards, or acquisition impairment. Management cuts capacity and focuses on the most defensible products; no default. Endpoint: $0.8–$1.3bn revenue and −8% to 0% owner-cash margin. | **2%** | This requires weakness beyond Neutron because current liquidity, backlog, and defense demand otherwise support I6. | Transaction termination followed by cancellations, impairments, program charges, facility closures, workforce reductions, and sustained core-business owner-cash losses. |

## Outside topics

| Topic | Raised by | Primary evidence | Disposition and reason |
|---|---|---|---|
| Neutron first-flight timing and path to cadence | Analyst Q&A and management | Q3 2026 10-Q, MD&A “Neutron Update”: composite-dome voids, replacement work, remaining hydrostatic/cryogenic testing, inaugural flight moved to 2027. [SEC filing](https://www.sec.gov/Archives/edgar/data/1819994/000181999426000074/rklb-20260930.htm) | **Drives I1/I5 versus I2/I3/I6/I7.** A first flight alone does not resolve repeat economics. |
| Neutron bookings, availability, and $70m pricing | Management announcement and call Q&A | Eight missions across five operators worth more than $515m; 16 booked missions; several at $70m; disclosed 2028–2030 customers. [Rocket Lab announcement](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-lands-over-515m-neutron-launch-deals-constellation) | **Conditions I1 and I5.** Demonstrates demand but not reliability, cancellation protection, or owner margin. |
| Timing of profitability and cash breakeven | Analyst Q&A | Management distinguished adjusted-EBITDA timing from later cash breakeven because of fleet investment; filings show continuing Neutron R&D and capex. [Call transcript](https://stockanalysis.com/stocks/rklb/transcripts/729286-q3-2026/) and Q3 10-Q, liquidity and R&D sections. | **Conditions every Neutron outcome.** EBITDA is not owner cash and is not used as the valuation bridge. |
| Iridium closing probability | Announcement, regulators, and management | HSR expiry, S-4 effectiveness, shareholder approval, debt amendment, outstanding FCC and foreign approvals. Q3 10-Q Note 1; [FCC DA 26-985](https://docs.fcc.gov/public/attachments/DA-26-985A1.pdf); Form S-4/A regulatory sections. | **Drives I1–I4 versus I5–I7.** Financing is substantially arranged; regulatory approval remains decisive. |
| Iridium replacement constellation and internal Neutron launches | Analyst Q&A and management | S-4/A extended forecast was prepared for expected constellation-upgrade capex and shows unlevered FCF falling to −$21m in 2031. No internal launch contract or quantified synergy is disclosed. [Form S-4/A, pp. 78–80](https://www.sec.gov/Archives/edgar/data/1819994/000175392626001606/g085885_s4a.htm) | **Drives I1 versus I2/I3.** Internal launch is a prospective integration benefit, not a sourced saving. |
| Iridium PNT, direct-to-device, and Aireon growth | Management and analyst Q&A | Iridium Q3 2026 10-Q provides service, subscriber, ARPU, Aireon, government-contract, and debt disclosures. [Iridium filing](https://www.sec.gov/Archives/edgar/data/1418819/000141881926000052/irdm-20260930.htm) | **Conditions I1–I4.** Growth opportunities remain inside the network outcomes because their separate economics are not established. |
| Globalstar supplier conflict after Iridium acquisition | Trade press and FCC commentary | Globalstar’s 2022 contract identified Rocket Lab as MDA’s principal bus subcontractor for 17 satellites; Q3 2026 filing shows later-generation procurement through MDA and launch through SpaceX. [Globalstar announcement](https://investors.globalstar.com/news-releases/news-release-details/globalstar-signs-contract-mda-new-satellites); [Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1366868/000136686826000046/gsat-20260930.htm) | **Conditions I1–I3.** It can affect future awards or regulatory conditions, but does not support cancelling already delivered work. |
| Government missile-defense and proliferated-LEO demand | Government announcements and management | SDA awarded four primes 72 Tranche 3 vehicles; Rocket Lab’s firm-fixed-price potential value is $805m for 18. [SDA announcement](https://www.sda.mil/space-development-agency-makes-awards-to-build-72-tracking-layer-satellites-for-tranche-3/) | **Conditions I1, I5, and I6.** It supports demand but fixed-price execution and multiple qualified primes prevent treating it as an independent upside outcome. |
| Conditional $150m OSC loan | Government and company announcement | Facility is intended for post-first-flight Neutron production and recovery infrastructure and remains subject to financial, technical, legal, and diligence conditions. [OSC announcement](https://www.publicnow.com/view/E17209AD95614FE26CF409CC32AD3824AAA96D50) | **Conditions I1 and I5.** It can reduce scaling constraints but neither funds nor proves the inaugural vehicle. |
| AST SpaceMobile Blacklift | Analyst Q&A and competitor announcement | AST’s Q3 2026 10-Q discloses Firefly license and supply agreements and extensive development risks. [AST filing](https://www.sec.gov/Archives/edgar/data/1780312/000119312526453759/asts-20260930.htm) | **Conditions I1 and I5.** It evidences customer launch internalization and future competition; rejected as a separate outcome because Blacklift is unproved. |
| Electron/HASTE defense demand | Management announcements | Rocket Lab announced a $190m, 20-launch HASTE agreement over four years. [Rocket Lab announcement](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-secures-190m-contract-20x-haste-launches-cements) | **Conditions I5–I7 and supports I6.** It diversifies launch demand but does not remove execution or customer-termination risk. |
| CLPS 2 procurement loss | NASA announcement and procurement record | NASA selected eight CLPS 2 companies; Rocket Lab was not selected. [NASA award announcement](https://www.nasa.gov/news-release/nasa-awards-moon-base-transportation-technology-science-projects/); [SAM.gov award notice](https://sam.gov/workspace/contract/opp/c0f826659fd041a680e7d14b771bb824/view) | **Rejected as a standalone outcome.** It is contrary evidence against assuming universal government wins; no CLPS 2 revenue was in backlog. |
| Space-based data centers and proprietary applications | Customer announcement and management discussion | One disclosed Neutron mission is for Starcloud in 2029; no Rocket Lab-owned application economics are disclosed. [Neutron contract announcement](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-lands-over-515m-neutron-launch-deals-constellation) | **Conditions I1/I5 only.** Prospective customer demand, not a separate Rocket Lab business mechanism. |
| Q4 revenue and gross-margin guidance | Management | Q4 2026 revenue guidance of $270m–$290m and GAAP gross margin of 34%–36%; Q3 operating cash flow was positive $7.2m. [Rocket Lab Q3 results](https://investors.rocketlabcorp.com/news-releases/news-release-details/rocket-lab-announces-third-quarter-2026-financial-results-posts) | **Conditions all outcomes near term.** One quarter of operating cash flow does not establish owner cash after capex, working capital, acquisitions, and financing. |