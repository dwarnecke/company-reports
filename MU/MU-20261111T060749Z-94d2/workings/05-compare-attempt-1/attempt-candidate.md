# Micron Technology, Inc. (NASDAQ: MU) — Compare stage

## Conclusion

No outside discrepancy warrants changing the corrected model. The probability-weighted scenario value remains a derived **$814.57 per diluted share**, with probabilities unchanged at **18% / 30% / 38% / 12% / 2%**.

Outside research divides sharply between:

- A durable-shortage thesis, represented by UBS, which assumes contract-supported margins and scarcity lasting well beyond 2028.
- A conventional-cycle thesis, represented by Morningstar, which expects a peak in early 2028 and a severe downturn beginning in 2029.

Micron’s primary disclosures support both mechanisms as possibilities: current contracts and supply constraints are real, but so are cyclicality, new cleanrooms, competitor investment, substitution, and demand-elasticity risks. They do not establish either outside forecast’s timing or magnitude. Those mechanisms were already partitioned into O1/O2 and O3/O4, respectively.

Current outside consensus is materially above the model in P1 and P2. The disagreement remains unresolved because consensus is normalized rather than GAAP, assumes a changing share count, and supplies no owner-cash, capex, working-capital, or terminal bridge. Micron gives numerical guidance only for FQ1 2027, not the two rolling periods.

Security: Micron Technology, Inc. common stock, Nasdaq ticker **MU**. Valuation date: **2026-11-11**. Model constants retained: `r = 9.39%`, diluted shares **1.150 billion**, excess assets **$53.633 billion**. All forecast amounts below are USD billions except EPS and per-share values.

The calculations are reproduced in [05-compare-consensus-bridge.ps1](C:/Users/Dylan/projects/company-reports/MU/MU-20261111T060749Z-94d2/workings/05-compare-consensus-bridge.ps1:1).

## Outside-source quality and alignment

| Rank | Source | Quality and alignment |
|---:|---|---|
| 1 | Micron filings, results and prepared remarks | Primary evidence. Governs factual inputs, contract terms, guidance, shares, financing, capacity and risks |
| 2 | S&P Global/Visible Alpha | Named institutional consensus provider with disclosed estimates; still an outside forecast rather than primary evidence |
| 3 | Morningstar Equity Research | Named analyst and current direct-publisher thesis, but its detailed DCF schedule, rate and share assumptions were inaccessible |
| 4 | UBS via Hilo Research | Original sell-side report was inaccessible. Hilo provides a detailed secondary interpretation, so unverified contract and valuation claims receive less weight |
| 5 | StockAnalysis and QDD | Data aggregators. StockAnalysis identifies S&P Global as its provider; QDD supplies the complete FY2027–FY2029 series required for rolling P1/P2 rebasing |
| 6 | Focus Taiwan/CNA and trade press | Useful leads and attributed company comments, but not substitutes for a filing or direct company release |
| 7 | Fundamentalytics and practitioner DCFs | Transparent enough for convention diagnostics, but automated or individual analysis with incompatible cash-flow definitions |

The original notes from most sell-side firms were not publicly accessible. Their ratings and price targets were excluded. The latest SEC filing identified through the retrieval cutoff remained Micron’s November 5 director-retirement Form 8-K, which contains no operating evidence affecting an outcome.

## What the primary evidence settles

Micron reported:

- **26 strategic customer agreements**, approximately **$150 billion RPO**, take-or-pay contracted volumes, and fixed-price or floor-and-ceiling frameworks for agreements represented in RPO. Management says contractual floor prices would produce margins meaningfully above prior cycle peaks. These are sourced facts, not proof of UBS’s claimed 65%–70% through-cycle gross-margin floor. [Micron, “Fiscal Q4 2026 Earnings Call Prepared Remarks,” pp. 5–6](https://s25.q4cdn.com/621799436/files/doc_financials/2026/q4/Q4-FY26-Prepared-Remarks.pdf).
- The vast majority of calendar-2027 HBM supply is under agreements, while industry DRAM and NAND are expected to remain supply-constrained through 2028. Cleanroom additions are intended to become available in late 2028 and beyond. [Micron prepared remarks, pp. 3–5](https://s25.q4cdn.com/621799436/files/doc_financials/2026/q4/Q4-FY26-Prepared-Remarks.pdf).
- FQ1 2027 guidance of **$61.5 billion revenue**, **85.95% GAAP gross margin**, **$2.31 billion GAAP operating expenses**, and **$37.84 GAAP diluted EPS**, using approximately **1.15 billion shares**. Management expects sequential revenue growth during FY2027 and FQ1 to be its FY2027 gross-margin floor. [Micron FY2026 results, “Business Outlook”](https://investors.micron.com/news/press-release/2026/Micron-Technology-Inc--Reports-Record-Fiscal-Fourth-Quarter-and-Full-Year-2026-Results/); [prepared remarks, pp. 8–9](https://s25.q4cdn.com/621799436/files/doc_financials/2026/q4/Q4-FY26-Prepared-Remarks.pdf).
- Its industry remains exposed to severe cyclicality, oversupply, competitor and subsidized capacity, qualification loss, technology change and demand volatility. These are primary risks in [Micron’s 2026 Form 10-K, Item 1 “Competitive Conditions” and Item 1A](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

Consequently:

- UBS’s shortage mechanism belongs in O2 and its platform claims in O1, but the reported assertion that prices must fall more than 70% before customers walk away is not disclosed by Micron.
- Morningstar’s cyclical mechanism belongs in O3/O4, but its specific early-2028 peak and 2029–2031 downturn are analyst judgments.
- Neither provides primary evidence requiring a probability change.

## Consensus alignment and calculation

QDD’s November 10 consensus series reports these sourced outside estimates:

| Fiscal year | Revenue | Normalized basic EPS |
|---|---:|---:|
| FY2027 | $276.194bn | $173.76 |
| FY2028 | $321.250bn | $206.08 |
| FY2029 | $312.216bn | $204.20 |

Source: [QDD Research, “Estimates and valuation,” FY2027–FY2029 table](https://www.qddresearch.com/us/mu/). S&P Global’s October 8 Visible Alpha series independently reported FY2027 revenue of $277.375 billion and net income of $196.010 billion, and FY2028 revenue of $326.897 billion and net income of $228.575 billion. [S&P Global, “Behind the Earnings Call: Micron Technology Inc. Q4 2026,” financial-performance table](https://www.spglobal.com/market-intelligence/en/news-insights/research/2026/10/behind-the-earnings-call-micron-technology-inc-q4-2026).

P1 and P2 are not fiscal years. They were rebased using the model’s period construction:

> Current-fiscal-year weight  
> `= 3/4 + (22/91)/4 = 0.8104395604`

> Following-fiscal-year weight  
> `= (69/91)/4 = 0.1895604396`

The weights sum to exactly 1. Annual consensus was allocated evenly across its four fiscal quarters because a complete quarterly FY2027–FY2029 series was unavailable. That is a labeled calculation convention, not an outside estimate.

Consensus net income was derived as:

> `normalized EPS × fixed 1.150 billion diluted shares`

This removes consensus buyback accretion but does not transform normalized earnings into GAAP-attributable income.

The consensus-minus-O3 gap was decomposed as:

> `Gap = Basis + Scale + Margin residual`

> `Scale = (consensus revenue − O3 revenue) × O3 net margin`

QDD publishes no reconciliation from normalized EPS to GAAP net income. Basis is therefore not separately computable. Zero dollars are allocated to basis solely to make the numerical identity explicit; the reported margin residual necessarily contains any normalization-basis difference.

## Outside valuation diagnostics

These diagnostics do not change the model.

- **Morningstar:** Its October 1 note reduced fair value to **$700**, retained a no-moat rating, anticipated an early-2028 peak and a steep 2029–2031 downturn. The exact discount rate, share count and cash-flow schedule were unavailable. [Morningstar, “Micron Earnings: Beware Attempting to Time the Peak,” Key Metrics and earnings assessment](https://www.morningstar.com/stocks/micron-earnings-beware-attempting-time-peak).
- **UBS:** Hilo’s report interpretation says UBS used approximately 7× calendar-2029 EPS and a **13.6%** equity rate, including a 5.25% Treasury assumption, 2.22 beta and 3.75% market ERP. The original report was inaccessible, and the method is a discounted forward-P/E target rather than this policy’s DCF. [Hilo Research, “Micron: longer memory tightness and larger potential buybacks strengthen UBS’s bullish case,” Methodology Notes](https://www.xxquant.com/en/institution/institutional-research/61731399001fbe0f45e73c15094317ef).
- **Fundamentalytics:** Its automated ten-year DCF reports approximately **$1,800** using 8.5%, 2.5% terminal growth, 1.131 billion shares and $38.3 billion net cash. Its normalized FCF basis is incompatible with the prescribed owner-cash bridge. [Fundamentalytics, “Micron Technology Fair Value & 5-Year Forecast,” Valuation Models and Assumptions](https://fundamentalytics.com/stocks/mu/valuation/).
- **Practitioner DCF:** The July Reddit model uses $73–$82 billion starting FCF, 1.15 billion shares, $24.4 billion net cash and a 10.9% rate. It does not publish enough annual cash-flow and terminal detail to align the rest of the model. [Reddit, “I conducted a DCF model on MU,” assumptions and results](https://www.reddit.com/r/Micron/comments/1v1k9bm/i_conducted_a_dcf_model_on_mu_providing_bear_base/).

All sources were retrieved **2026-11-11 at approximately 01:27 CST**.

## Partition audit

The corrected assignment order remains:

1. O5 Solvency Failure.
2. O1 Platform Lock-in.
3. O4 Competitive Erosion, including persistent industrywide overcapacity or substitution that leaves Micron impaired despite retained share.
4. O2 Contracted Scarcity.
5. O3 Managed Reversion as the residual solvent path.

The outside topics do not create a sixth outcome:

- Contract durability and slow capacity additions affect O1/O2.
- A 2028–2031 supply response or AI-memory optimization affects O3/O4.
- Taiwan disruption follows its consequence: temporary recovery to O3, persistent impairment to O4, creditor transfer to O5.
- Repurchases affect capital allocation, not the operating mechanism.

The ordered tests prevent pairwise overlap, and O3 preserves exhaustive coverage. No outcome or probability changes.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | QDD consensus is materially above the model in P1/P2. S&P/Visible Alpha shows a similar near-term direction. Micron’s FQ1 guide supports strength but supplies no two-period figures or owner-cash bridge | Unresolved | No | Cannot compute a valuation correction: normalized-to-GAAP basis, capex, working capital, financing and terminal implications are unavailable |
| C2 | Outside discrepancy | UBS/Hilo asserts contracts protect earnings until prices fall more than 70% and support a 65%–70% through-cycle gross-margin floor. Micron confirms take-or-pay volumes, pricing frameworks and floors above prior peaks, but not UBS’s thresholds | Partly confirmed | No | Cannot compute by outcome without contract-level volumes, floor prices, renewal probabilities and product mix |
| C3 | Outside discrepancy | UBS uses a 13.6% equity rate versus the policy rate of 9.39%. This is a methodological disagreement, not a sourced correction to either prescribed rate term | Rejected | No | Rate-only estimate: O1 **−$732.27**; O2 **−$298.13**; O3 **−$125.50**; O4 **−$23.29**; O5 **+$1.96**; weighted **−$271.69** |
| C4 | Outside discrepancy | Morningstar assigns no moat and expects an early-2028 peak followed by a severe downturn. Primary evidence confirms cyclicality and future capacity but not that timing or depth; O3/O4 already represent the mechanism | Partly confirmed | No | No-moat terminal-only estimate: O1 **−$52.17**; O2–O5 $0.00; weighted **−$9.39**. Full downturn effect cannot be computed without its schedules |
| C5 | Outside discrepancy | Fundamentalytics uses an 8.5% rate, 2.5% terminal growth, 1.131bn shares, $38.3bn net cash and normalized FCF. Micron’s guide supports 1.150bn diluted shares, while its cash-flow basis does not match owner cash | Rejected | No | Combined outcome effects not computable because the outside cash-flow schedule is unavailable; isolated weighted diagnostics appear in Bridge |
| C6 | Outside discrepancy | Practitioner DCF uses a 10.9% rate and $73–$82bn starting FCF, versus 9.39% and outcome-specific owner cash here. The FCF input is stale and not the prescribed bridge | Rejected | No | Rate-only estimate: O1 **−$360.30**; O2 **−$144.93**; O3 **−$61.44**; O4 **−$11.22**; O5 **+$0.73**; weighted **−$133.01** |
| C7 | Outside discrepancy | News reported a Taoyuan construction pause. Micron’s attributed response says Taiwan operations remain normal but does not directly settle construction status. The Weigh stage already treated Taiwan disruption as cross-cutting | Unresolved | No | Cannot compute without a confirmed project schedule, affected capacity, capex and labor-cost settlement |
| C8 | Outside discrepancy | UBS estimates repurchases could retire roughly 30% in two years and potentially half by 2029. Micron confirms an intention to return excess cash, primarily through repurchases, but not UBS’s amount or price assumptions | Partly confirmed | No | Not computable and not applicable under the mandated constant-share convention |

## Consensus

USD billions except EPS. “Outside consensus” is derived from QDD’s fiscal estimates using the stated rolling-period weights and 1.150 billion shares.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, ending 2027-11-10 | Outside consensus | **284.735** | **206.870** | **179.89** |
| P1, ending 2027-11-10 | Probability-weighted model | **248.293** | **167.581** | **145.72** |
| P1, ending 2027-11-10 | O3 Managed Reversion | **243.431** | **168.803** | **146.78** |
| P2, ending 2028-11-10 | Outside consensus | **319.538** | **236.582** | **205.72** |
| P2, ending 2028-11-10 | Probability-weighted model | **266.046** | **136.143** | **118.38** |
| P2, ending 2028-11-10 | O3 Managed Reversion | **257.569** | **122.675** | **106.67** |

## Gaps

Positive amounts mean outside consensus exceeds O3. USD billions.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | **38.067** | **Not computable; $0 assigned for arithmetic identity** | **28.641** | **9.426 residual**, including any unseparated normalized-to-GAAP basis |
| P2 | **113.907** | **Not computable; $0 assigned for arithmetic identity** | **29.514** | **84.393 residual**, including any unseparated normalized-to-GAAP basis |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| SCA coverage, floors and duration | O1/O2; conditions O3/O4 | Already weighed. Current RPO, deposits and pricing frameworks are primary facts; UBS’s walkaway threshold is unverified | Stronger verified floors lengthen O2; demonstrated platform-specific renewals support O1 |
| 2028–2031 capacity response | O2/O3/O4 | Already weighed. Micron identifies late-2028 cleanroom availability; competitors are also expanding | Delayed ramps favor O2; successful synchronized ramps favor O3; persistent impairment favors O4 |
| HBM4, custom HBM4E and SSD qualifications | O1; conditions O4 | Already weighed | Successive-generation renewal and retained returns satisfy O1; qualification loss supports O4 |
| AI efficiency, compression and reduced memory intensity | O3/O4 | **Under-argued:** UBS identifies the risk, but no primary evidence quantifies its effect | A temporary demand slowdown goes to O3; durable substitution and impaired cash returns go to O4 |
| Conventional DRAM/NAND pricing versus HBM mix | O2/O3 | Already weighed; current high conventional-memory margins show scarcity is broader than HBM | Broad pricing durability supports O2; price normalization with HBM remaining differentiated supports O3 |
| Construction capex versus productive equipment | O2/O3 | **Under-argued:** primary remarks say most incremental FY2027 capex is construction for late-2028 and later cleanrooms | Slower productive supply lengthens O2 but raises near-term reinvestment; later capacity contributes to O3 |
| Taoyuan labor dispute and reported project pause | O2/O3/O4/O5 | Already weighed; updated company response confirms normal current operations but leaves construction status unresolved | A delay may tighten near-term supply but hurt Micron’s later volume; assignment follows persistence and financing consequence |
| Repurchase acceleration | None as an operating outcome | Already weighed and excluded by constant-share policy | Would affect outside EPS/share assumptions, not the operating partition or this model’s share count |
| PC/mobile unit contraction and price elasticity | O3/O4 | Already weighed | Temporary demand response is O3; sustained customer migration or substitution with weak late cash returns is O4 |
| China/export restrictions and subsidized entry | O3/O4/O5 | Already weighed | Temporary effects go to O3; persistent competitive damage to O4; creditor-control failure to O5 |

## Bridge

Each amount changes one convention at a time from the corrected **$814.57** probability-weighted value. None is applied.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar $700 fair value | Cap O1 terminal return on new capital at `r`, representing no terminal moat | **−$9.39**, resulting value **$805.18** | Exact 2029–2031 downturn path, rate, share count and detailed cash-flow schedule |
| UBS 2029-P/E method; outside target excluded | Discount rate 9.39% → 13.6% | **−$271.69**, resulting value **$542.88** | Forward-P/E terminal convention, buyback-shrunk 2029 EPS and target-date alignment |
| Fundamentalytics automated ten-year DCF | Discount rate 9.39% → 8.5% | **+$117.09**, resulting value **$931.67** |  |
| Fundamentalytics automated ten-year DCF | Terminal growth 3.8% → 2.5%, including recomputed terminal revenue and reinvestment | **−$69.25**, resulting value **$745.33** |  |
| Fundamentalytics automated ten-year DCF | Diluted shares 1.150bn → 1.131bn | **+$13.68**, resulting value **$828.26** |  |
| Fundamentalytics automated ten-year DCF | Excess assets $53.633bn → outside net cash $38.3bn | **−$13.33**, resulting value **$801.24** | Normalized FCF operating path and failure-probability adjustment |
| Practitioner DCF | Discount rate 9.39% → 10.9% | **−$133.01**, resulting value **$681.56** | $73–$82bn starting-FCF basis, annual growth, reinvestment and terminal schedules |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Lock-in | **18%** | **$1,887.97** |
| O2 | Contracted Scarcity | **30%** | **$952.39** |
| O3 | Managed Reversion | **38%** | **$446.42** |
| O4 | Competitive Erosion | **12%** | **$152.96** |
| O5 | Solvency Failure | **2%** | **$51.30** |
|  | **Probability-weighted scenario value** | **100%** | **$814.57** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| No adopted outside discrepancy | O1–O5 | **Unchanged** | **Unchanged; weighted $814.57 → $814.57** |