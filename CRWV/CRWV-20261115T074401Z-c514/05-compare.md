# CRWV — Compare

No outside disagreement warranted a model correction. The corrected probability-weighted scenario value remains **$120.07 per share D**, with the refute-stage outcomes, probabilities, and values unchanged.

The comparison did uncover an omission in the earlier outside-topic review: NVIDIA’s November 11 CEO transition occurred before the valuation date and was not discussed. The earlier table also did not separately identify CoreWeave’s Solidigm supply agreement or 35-million-share ATM authorization. These facts are added below, but primary evidence does not establish changed CoreWeave contract terms, an ATM sale, or enough economics to revise an outcome or probability.

`S` denotes a sourced fact, `D` a reproduced calculation, and `J` a judgment. The security remains **CoreWeave, Inc. Class A common stock, Nasdaq: CRWV S**, valued as of **November 15, 2026**.

## Result and source quality

Outside research was ranked as follows:

1. **Primary evidence:** CoreWeave and NVIDIA SEC filings, company financial releases, presentations, transcripts, and counterparty announcements. These determined factual discrepancies.
2. **Professional research and ratings:** Morningstar and S&P. Useful for topics, but their valuation assumptions and forecasts remain outside opinions.
3. **Transparent independent research:** TON618, Sonde, and JT Capital. Their disclosed mechanics permit method diagnostics, but they use different dates, capital structures, cash-flow definitions, and forecast paths.
4. **Data aggregators:** QDD Research and Tenet. These provide current consensus estimates but not analyst-level model details.
5. **AI summaries and inaccessible sell-side excerpts:** BofA/Bloomberg estimates appeared through a Terminal-X summary, but the original report was unavailable. They were excluded from the quantitative consensus series.

Outside price targets and the market quote were excluded. No reverse DCF was performed.

## Consensus basis and rebasing

QDD’s current consensus table reports:

| Fiscal year | Revenue | EPS |
|---|---:|---:|
| 2026 | $13.066bn S | $(3.74) S |
| 2027 | $27.019bn S | $(1.91) S |
| 2028 | $44.283bn S | $1.53 S |

Tenet’s November 14 aggregation is similar on revenue—$13.0bn, $27.1bn, and $44.4bn—and reports 30–31 revenue analysts and 15–20 EPS analysts, but warns that its implied share counts and analyst panels change materially between years. [QDD Research, “CoreWeave Stock Report,” consensus table lines 93–121](https://www.qddresearch.com/us/crwv/); [Tenet Investing, “CoreWeave Earnings Forecast,” full consensus lines 319–357](https://tenetinvesting.com/stock/CRWV/analyst); retrieved November 15, 2026, 03:17–03:28 CST.

The EPS series is adjusted rather than filed GAAP. QDD labels Q3 2026 reported EPS as $(0.95), while CoreWeave reported GAAP diluted EPS of $(1.27), GAAP net loss of $709m, and adjusted net loss of $529m. The latter divided by approximately 559m quarterly diluted shares is about $(0.95). CoreWeave’s reconciliation shows that adjusted net loss excludes SBC, acquisition costs, acquired-intangible amortization, selected gains and losses, and their tax effects. [CoreWeave, “Third Quarter 2026 Results,” financial highlights and GAAP/non-GAAP reconciliation](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/default.aspx), reconciliation of adjusted net loss, lines corresponding to pp.17–21; retrieved November 15, 2026, 03:18 CST.

Therefore:

- Consensus revenue is compared directly.
- Consensus EPS is converted to **adjusted net income** using this run’s constant `0.614125724bn` diluted shares.
- It is not substituted for the model’s GAAP-based common net income, which retains SBC expense.

The exact rebasing is:

- FY2026 adjusted NI: `−$3.74 × 0.614125724bn = −$2.296830bn D`.
- FY2027 adjusted NI: `−$1.91 × 0.614125724bn = −$1.172980bn D`.
- FY2028 adjusted NI: `$1.53 × 0.614125724bn = $0.939612bn D`.
- Period 1 revenue:  
  `0.5 × ($13.066bn − $8.314bn) + 319/365 × $27.019bn = $25.989866bn D`.
- Period 1 adjusted NI:  
  `0.5 × (−$2.296830bn − (−$1.685bn)) + 319/365 × (−$1.172980bn) = −$1.331068bn D`.
- Period 2 revenue:  
  `46/365 × $27.019bn + 320/366 × $44.283bn = $42.122511bn D`.
- Period 2 adjusted NI:  
  `46/365 × (−$1.172980bn) + 320/366 × $0.939612bn = $0.673691bn D`.

CoreWeave’s nine-month inputs were revenue of $8.314bn, GAAP net loss of $2.075bn, adjusted net loss of $1.685bn, and SBC of $478m. [CoreWeave Q3 2026 release, nine-month tables and adjusted-net-loss reconciliation](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/default.aspx), financial tables and reconciliation.

## What the earnings gap means

O2, the highest-probability outcome, has:

- Period 1 revenue of $26.889bn and GAAP NI of $1.048bn D.
- Period 2 revenue of $38.998bn and GAAP NI of $3.539bn D.

Consensus is approximately $0.899bn below O2 revenue in period 1 and $3.125bn above it in period 2. Yet consensus adjusted NI is $2.379bn below O2 in period 1 and $2.866bn below it in period 2.

The difference is therefore principally a margin and financing disagreement, not a scale disagreement. It is particularly notable because consensus has the favorable adjusted basis that excludes SBC:

- Modeled O2 SBC is $1.344bn in period 1 and $1.755bn in period 2.
- Removing those expenses makes the remaining implied consensus margin disagreement even larger.
- Forward acquired-intangible amortization, investment gains, acquisition costs, and other analyst adjustments are not disclosed, so the reported margin residual is not a pure operating-margin component.

This discrepancy is not adopted because consensus provides no coherent capex, borrowing, working-capital, interest, or owner-cash schedule with which to replace the outcome.

## Outside fair-value methods

The comparisons below are diagnostics only.

### Sonde

Sonde’s August report used an unlevered DCF, five-year explicit period, scenario-weighted 9.5% discount rate, 3% terminal growth, lease liabilities excluded from net debt, and terminal share counts ranging from 540m to 620m. Its weighted value was $117. [Sonde, “CRWV stock fair value,” assumptions and scenarios lines 132–159 and method note lines 394–397](https://sondemarkets.com/research/crwv/), retrieved November 15, 2026, 03:20 CST.

Applying its conventions one at a time to this run produces:

- `r: 9.56% → 9.50%`: **+$1.06** weighted.
- `g: 3.5% → 3.0%`: **$(5.19)** weighted.
- Explicit horizon `10 → 5 years`: **$(11.65)** weighted.
- Excluding finance-lease debt: **+$0.35** weighted.

Sonde’s unlevered cash-flow construction, June balance-sheet date, old net debt, and dynamic share-count assumptions prevent a complete bridge.

### JT Capital

JT Capital’s September DCF used a 12.1% discount rate, a harvest beginning in 2030, terminal capex approximately equal to depreciation, and approximately $258bn of growth capex during 2027–2029. It reported a DCF value of $118.65. [JT Capital, “CoreWeave Update,” operating build lines 22–42 and sensitivity lines 51–62](https://jmtcapitalresearch.com/coreweave-crwv-update), retrieved November 15, 2026, 03:20 CST.

Changing only this run’s rate from 9.56% to 12.1% reduces the weighted value by **$34.24** to **$85.83 D**. JT’s higher reported value therefore comes from its different revenue, capex, terminal, and financing path, not from the rate convention. Its Q2-based backlog and balance-sheet inputs have also been superseded by Q3 disclosures.

### TON618

TON618’s November update uses a fleet-and-financing FCFE model through 2036, a 14% initial cost of equity that rises to 16% through 2030 and approximately 18.3% with terminal leverage, explicit distress/bear/base/bull weights, and an option treatment for terminal equity. Its reported weighted value is $48.57. [TON618, “The Floor Moved to the Fleet,” method bridge and sensitivities lines 200–216](https://ton618capital.com/ton618-research/crwv-q3-update/), retrieved November 15, 2026, 03:19 CST.

Changing only this run’s constant rate to 14% reduces the weighted value by **$50.57** to **$69.51 D**. Replacing the run’s 614.126m shares with TON618’s cited 575m current-share convention increases it by **$8.17** to **$128.24 D**. The dynamic rate path, fleet renewals, equity issuance, scenario definitions, and terminal call option cannot be isolated without replacing the model rather than bridging a convention.

### Coverage gaps

- Morningstar’s August article publicly identifies a $115 fair value and no-moat rating, but direct access returned HTTP 403; its detailed assumptions could not be inspected. [Morningstar, “CoreWeave Earnings: Diversified Customer Base and Software Traction Strengthen Fundamentals”](https://www.morningstar.com/stocks/coreweave-earnings-diversified-customer-base-software-traction-strengthen-fundamentals).
- Second Order AI exposes an interactive October 14 DCF, but its saved CRWV assumptions did not load in the accessible page.
- Original post-Q3 sell-side reports were unavailable. Estimates reproduced by AI summaries were not used.

## Newly identified topics

### NVIDIA leadership transition

NVIDIA’s board accepted Jensen Huang’s resignation as CEO and director effective November 11 and appointed CFO Colette Kress interim CEO. NVIDIA’s release states that customer commitments and the product roadmap are expected to continue without interruption. [NVIDIA Form 8-K, filed November 12, 2026, Item 5.02 and Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000082/nvda-20261111.htm), retrieved November 15, 2026, 03:26 CST.

This is a real omitted topic because CoreWeave depends on NVIDIA supply, financing support, platform access, and a residual-capacity order. However:

- The relevant CoreWeave/NVIDIA agreements are executed contracts.
- Neither company disclosed an amendment or termination.
- NVIDIA expressly stated that customer commitments and the roadmap continue.
- No primary evidence quantifies a different allocation, financing, or pricing policy under interim management.

It is therefore an unresolved condition within O1, O2, O4, and O5—not a new outcome or probability change.

### Solidigm storage supply

CoreWeave entered a multi-year agreement with Solidigm for priority access to enterprise SSD capacity. This partially mitigates a component-supply channel inside O3, but neither party disclosed volume, pricing, exclusivity, remedies, or the share of CoreWeave deployments covered. [Solidigm, “CoreWeave Signs Multi-Year Agreement With Solidigm,” August 5, 2026](https://news.solidigm.com/en-WW/268913-coreweave-signs-multi-year-agreement-with-solidigm-to-strengthen-its-integrated-ai-cloud-platform/); [CoreWeave Q3 presentation, p.6](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Earnings-Presentation-Final.pdf).

### ATM authorization

CoreWeave authorized sales of up to 35m Class A shares through an ATM or collared forward structure. The prospectus requires quarterly reporting of actual sales. The latest filing did not establish that shares had been issued under it. [CoreWeave, September 17, 2026 ATM prospectus supplement, cover and “Sales Through Sales Agents”](https://d18rn0p25nwr6d.cloudfront.net/CIK-0001769628/af6b6a93-c3e0-48b9-a1a6-fd34386a37a4.pdf), pp.S-1 and S-27–S-28; retrieved November 15, 2026, 03:23 CST.

Authorization supports the financing flexibility already included in O3 and O5, but it is not evidence of actual dilution. A per-share effect cannot be computed before sale quantity, price, proceeds, and use are known.

## Calculation record

All compare-stage calculations use PowerShell decimal arithmetic. The test calculation was `100 / 4 = 25`. The script states its inputs, reconstructs both forecast periods, rebases consensus, verifies the gap components, and reruns the outside-method diagnostics.

Core constants remained:

- `r = 9.56% D`.
- Diluted shares: `0.614125724bn D`.
- Excess assets: `$2.540bn D/J`.
- Debt: `$47.522bn D`.
- Invested capital: `$49.007bn D`.
- `L = 96.969821% D`.
- Probability sum: `1.000000000 D`.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | Current QDD/Tenet consensus expects lower adjusted earnings than O2 despite a similar two-period revenue scale. The outside series supplies no capex, debt, interest, WC, or owner-cash path. Recommend treating it as a margin/financing disagreement, not substituting it for an outcome. Sources are current data aggregators, below primary filings in quality. | Unresolved | No | Cannot compute by outcome: adopting revenue and EPS without the missing reinvestment and financing path would not define owner cash or equity value. |
| C2 | Outside discrepancy | QDD’s $(0.95) Q3 “reported EPS” matches CoreWeave’s adjusted loss, while filed GAAP diluted EPS was $(1.27). Forward consensus is therefore adjusted/non-GAAP and excludes SBC and other items that the policy retains. Recommend comparing on a labeled adjusted basis only. QDD is a data aggregator; CoreWeave’s reconciliation is primary. | Partly confirmed | No | O1–O5 and weighted value $0 applied. A hypothetical DCF effect cannot be computed because forward adjustments other than modeled SBC are undisclosed. |
| C3 | Outside discrepancy | TON618 uses approximately 575m current shares and earlier outside DCFs used about 560m; Tenet’s implied denominators range from 330m to 900m. The Q3 filing and diluted-security schedule support 614.125724m for this run. Recommend retaining the filed, internally consistent count. | Rejected | No | If 575m were substituted: O1 **+$20.40**, O2 **+$7.00**, O3–O5 $0 after floors; **weighted +$8.17 estimate**. |
| C4 | Outside discrepancy | Sonde excludes lease liabilities from net debt. CoreWeave reports $649m of finance-lease liabilities, a 9% discount rate, interest, and amortization; under the policy these are financing obligations. Recommend retaining the refute-stage classification. Sonde is transparent independent research; the 10-Q is primary. | Rejected | No | If finance leases were excluded: O1 **+$0.50**, O2 **+$0.56**, O3–O5 $0 after floors; **weighted +$0.35 estimate**. |
| C5 | Outside discrepancy | Outside DCFs use materially different conventions: Sonde 9.5%/3%/five years, JT 12.1%, and TON618 an initial 14% rising thereafter. The policy fixes this run’s 9.56% from Treasury plus implied ERP and requires ten explicit periods. No primary company evidence supports replacing those conventions. | Rejected | No | Sonde one-at-a-time: rate O1 +$2.67/O2 +$0.88/weighted +$1.06; `g=3%` O1 $(11.63)/O2 $(5.41)/weighted $(5.19); five-year horizon O1 $(41.17)/O2 $(1.41)/weighted $(11.65). JT 12.1%: O1 $(86.18), O2 $(28.88), weighted $(34.24). TON618 14%: O1 $(127.18), O2 $(42.70), weighted $(50.57). O3–O5 remain at $0 floors. All are diagnostics, not applied. |
| C6 | Outside discrepancy | The earlier outside-topic review omitted NVIDIA’s November 11 CEO transition. NVIDIA’s 8-K confirms the departure, while its exhibit says customer commitments and product roadmap should continue uninterrupted; no filing discloses a CoreWeave contract amendment. Recommend retaining it as a monitored condition inside O1/O2/O4/O5. Primary-source quality. | Unresolved | No | Cannot compute: no changed supply allocation, contract, funding amount, or price has been disclosed. |
| C7 | Outside discrepancy | Independent reports use sharply different capex mechanics: JT assumes about $258bn of 2027–2029 growth capex and terminal capex equal to D&A; TON618 uses a fleet model; Sonde uses a fading full path. Current Q3 guidance and company-defined capex supersede their Q2 starting points, but do not settle long-run replacement economics. | Unresolved | No | Cannot compute as a standalone effect: each outside capex path also changes capacity, revenue, borrowing, depreciation, interest, and terminal fleet economics. |

## Consensus

USD billions except EPS. “Weighted contribution” assigns O5 zero revenue and NI because O5 is a claim-recovery mechanism without a representative continuing income statement. The solvent-conditional row divides the O1–O4 contribution by 91%.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1, ending 2027-11-15 | Current consensus, rebased; adjusted basis | $25.990 | $(1.331) | $(2.17) |
| 1, ending 2027-11-15 | Model probability-weighted O1–O4 contribution | $24.069 | $(0.048) | $(0.08) |
| 1, ending 2027-11-15 | Model solvent-conditional | $26.450 | $(0.052) | $(0.09) |
| 1, ending 2027-11-15 | O2 Contracted Buildout | $26.889 | $1.048 | $1.71 |
| 2, ending 2028-11-15 | Current consensus, rebased; adjusted basis | $42.123 | $0.674 | $1.10 |
| 2, ending 2028-11-15 | Model probability-weighted O1–O4 contribution | $34.028 | $1.815 | $2.96 |
| 2, ending 2028-11-15 | Model solvent-conditional | $37.394 | $1.995 | $3.25 |
| 2, ending 2028-11-15 | O2 Contracted Buildout | $38.998 | $3.539 | $5.76 |

## Gaps

Gap is consensus adjusted NI minus O2 GAAP NI. Basis quantifies modeled SBC only; other forward non-GAAP adjustments are not computable and remain embedded in the margin residual.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| 1 | $(2.379)bn | **+$1.344bn** SBC excluded by consensus; other adjustments not computable | **$(0.035)bn** | **$(3.688)bn residual** |
| 2 | $(2.866)bn | **+$1.755bn** SBC excluded by consensus; other adjustments not computable | **+$0.284bn** | **$(4.904)bn residual** |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Project-finance access versus parent unsecured stress | O1, O2, O5 | Weighed. Q3 transcript identifies existing DDTLs, prepayments, OEM financing, less than $5bn expected incremental parent capital, and flexibility to moderate capex. | Already represented in outcome financing and O5 probability. |
| Approximately $9bn expected customer prepayments | O1, O2, O3, O5 | Weighed. Signed-contract receipts expected within three months, but not collected at September 30. | Failure or delay pushes toward O3/O5; receipt supports O1/O2. |
| RPO conversion and commissioning | O1, O2, O3 | Weighed. $132.5bn backlog, more than 1.7 GW active power, and more than 4.6 GW contracted power. | Delivery schedule determines O2 versus O3. |
| Short contracts and paid-off 2027–2028 fleet renewals | O1, O4 | Weighed. Renewal economics are outside backlog and unproved at fleet scale. | Higher retained pricing supports O1; lower price or utilization supports O4. |
| Oversupply, hyperscaler self-build, and custom silicon | O1, O2, O4 | Weighed through analyst Q&A and customer announcements. | Changes renewal pricing and utilization, not a separate outcome. |
| GPU life and replacement economics | O1, O2, O4 | Weighed; outside reports disagree materially. No realized fleet-wide residual history exists. | Alters owner-cash margins and terminal reinvestment inside these outcomes. |
| NVIDIA CEO transition | O1, O2, O4, O5 | **Absent earlier.** NVIDIA 8-K confirms transition; NVIDIA says commitments and roadmap continue. No CoreWeave agreement amendment disclosed. | A changed allocation, financing, or order would affect the mapped outcomes; current evidence supports no change. |
| NVIDIA investment and residual-capacity order | O1, O2, O4, O5 | Weighed. Contracted but conditional and nonexclusive. | Supports access and downside protection; concentration remains a risk. |
| Solidigm priority SSD agreement | O3; conditions O1/O2 | **Missing earlier.** Primary agreement confirms priority access but not volume, pricing, exclusivity, or remedies. | Mitigates one supply channel in O3; effect cannot be quantified. |
| 35m-share ATM authorization | O3, O5 | Present in financing rationale but absent as its own outside-topic row. Authorization is primary; no sale established. | Actual issuance could bridge liquidity and dilute per-share value; not adopted before quantity, price, and proceeds are reported. |
| Forge and Omni | O1, O2 | Weighed. Named customers exist, but material revenue and owner-cash economics remain undisclosed. | Capital-light revenue would support O1; immaterial adoption remains inside O2. |
| Leidos, DARPA, sovereign, and public-sector relationships | O1, O2 | Under-argued earlier. Q3 presentation names deployments but discloses no material contract value. | Supports customer diversification; insufficient to alter the distribution. |
| Management’s positive adjusted-NI target for 2028 | O1, O2 | Weighed. Consensus also turns adjusted-positive during period 2. | It is a non-GAAP target, not a causal outcome or owner-cash result. |
| International buildout and regulation | O1, O2, O3 | Weighed. More than 1.3 GW contracted outside the US adds delivery and regulatory dependencies. | Affects execution within O3 and capacity within O1/O2. |
| Analyst forecast of debt above $100bn | O2, O5 | Under-argued outside judgment; not verified by a company financing schedule. | Would increase O5 risk if unsupported by matched contracts and cash flows; not adopted. |
| Acquisition or CoreWeave leadership transition | None | No material pending acquisition or CoreWeave leadership change disclosed. | Rejected as an outcome topic. |

## Bridge

Each row changes one convention from the corrected $120.07 probability-weighted value. Effects are diagnostics and were not applied.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Sonde weighted DCF | `r: 9.56% → 9.50%` | +$1.06 | — |
| Sonde weighted DCF | `g: 3.5% → 3.0%` | $(5.19) | — |
| Sonde weighted DCF | Explicit horizon `10 → 5 years` | $(11.65) | — |
| Sonde weighted DCF | Exclude $0.649bn finance-lease debt | +$0.35 | — |
| Sonde weighted DCF | Unlevered FCFF, June net debt, and dynamic 540m–620m shares | — | Incompatible cash-flow basis, date, debt construction, and share path |
| JT Capital DCF | `r: 9.56% → 12.10%` | $(34.24) | — |
| JT Capital DCF | Terminal capex equal to D&A and its $258bn growth-capex path | — | Cannot change without also replacing capacity, revenue, debt, interest, and depreciation |
| TON618 current FCFE | Constant `r: 9.56% → 14.00%` | $(50.57) | — |
| TON618 current FCFE | Shares `614.126m → 575m` | +$8.17 | — |
| TON618 current FCFE | Dynamic 16%–18.3% rate, fleet renewal model, terminal equity call, and different scenario weights | — | Different valuation mechanism and nonmatching outcomes |
| Morningstar $115 fair value | Detailed method | — | Report inaccessible; assumptions could not be inspected |
| Second Order AI interactive DCF | Saved CRWV assumptions | — | Interactive model did not load accessible assumptions |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scarcity Flywheel | 27% | **$299.84** |
| O2 | Contracted Buildout | 38% | **$102.94** |
| O3 | Delivery Impairment | 12% | **$0** |
| O4 | Demand Reset | 14% | **$0** |
| O5 | Capital Restructuring | 9% | **$0** |
|  | **Probability-weighted scenario value** | **100%** | **$120.07** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| No outside discrepancy met the primary-evidence standard for adoption | O1–O5 | Unchanged | Unchanged |