# 04 Refute — Microsoft Corporation

**Valuation and evidence cutoff:** 26 November 2026. **Units:** USD billions except per-share amounts and percentages. **Notation:** S = sourced, D = derived, J = judgment.

The refutation changes probability-weighted value from **$330.36 to $331.95 per share**, a **+$1.59** effect. The only valuation correction is the debt and net cash created by Microsoft’s 4 November 2026 note issuance. The four outcomes and their probabilities remain intact.

Because the valuation date and retrieval date coincide, there is no subsequent period to investigate. I nevertheless checked Microsoft’s SEC filings through the cutoff; the material disclosure missed previously was issued before valuation but after the latest balance sheet. [SEC, Microsoft filings index, filings through 26 November 2026](https://www.sec.gov/cgi-bin/browse-edgar?action=getcompany&CIK=0000789019&type=&dateb=&owner=exclude&count=40) (S; retrieved 26 November 2026).

## Findings and evidence

### R1 — Three years of recast segment history were available

The research and model stages said Microsoft had reported the new segments for only one quarter. That is false as an evidence claim. On 28 October 2026 Microsoft recast fiscal 2024–2026 into Agents and Infra and Devices and Consumer. The exhibit explains the new structure and supplies three annual years of segment revenue, costs and operating income. [Microsoft, Exhibit 99.1 to Form 8-K, Operating Segments, lines 91–104, and Note 18, lines 2637–2723](https://www.sec.gov/Archives/edgar/data/789019/000119312526436149/msft-ex99_1.htm) (S; retrieved 26 November 2026).

| Segment | FY2024 revenue / operating income | FY2025 revenue / operating income | FY2026 revenue / operating income | TTM revenue / operating income |
|---|---:|---:|---:|---:|
| Agents and Infra | $186.910 / $94.462 (S) | $218.783 / $110.814 (S) | $268.127 / $136.365 (S) | $283.250 / $144.205 (D) |
| Devices and Consumer | $58.212 / $14.971 (S) | $62.941 / $17.714 (S) | $63.712 / $18.872 (S) | $63.195 / $18.986 (D) |
| Total | $245.122 / $109.433 (S) | $281.724 / $128.528 (S) | $331.839 / $155.237 (S) | $346.445 / $163.191 (D) |

TTM equals FY2026 plus Q1 FY2027 less Q1 FY2026. Q1 segment revenue and operating income were $76.795/$40.558 billion for Agents and Infra and $15.484/$5.357 billion for Devices and Consumer, versus $61.672/$32.718 billion and $16.001/$5.243 billion respectively. [Microsoft, Q1 FY2027 Form 10-Q, Note 18, lines 1553–1587](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (S; retrieved 26 November 2026).

The correction improves the historical evidence but does not alter forecast values. Period 1 was already built from current-quarter results and management’s segment guidance, and the recast does not contradict its direction or magnitude.

### R2 — The model omitted a pre-valuation $25 billion note issuance

Microsoft issued ten series of senior unsecured notes on 4 November 2026, after the 30 September balance sheet but before the valuation date. Contractual principal was $25.000 billion, with maturities from 2028 through 2066. [Microsoft, Form 8-K, Item 8.01, lines 100–110](https://www.sec.gov/Archives/edgar/data/789019/000119312526447173/d178557d8k.htm) (S; retrieved 26 November 2026).

The prospectus provides the more useful balance-sheet amount:

- Face principal: **$25.000 billion** (S).
- Proceeds before expenses: **$24.911915 billion** (D, sum of the ten disclosed tranches).
- Total debt as adjusted for the issuance: **$60.358 billion**, versus $35.481 billion actual, a **$24.877 billion carrying-value increase** (S/D).
- The capitalization table reflects issuance but not application of the proceeds. The corresponding **$24.877 billion is therefore the best disclosed net-cash proxy after discounts and issuance costs** (D).
- Use was described only as general corporate purposes; no source establishes how much remained unspent on 26 November. Treating the net proceeds as cash is therefore a valuation-date judgment, not a reported cash balance.

[Microsoft, Prospectus Supplement, note principal and coupons, lines 15–43; proceeds before expenses, lines 46–70; use of proceeds and pro-forma capitalization, lines 584–658](https://www.sec.gov/Archives/edgar/data/789019/000119312526442618/d150456d424b2.htm) (S; retrieved 26 November 2026).

The correction is:

| Item | Model | Corrected | Classification |
|---|---:|---:|---|
| Senior debt | $35.481 | $60.358 | S |
| Finance-lease debt | $70.973 | $70.973 | S |
| Total opening financing debt | $106.454 | **$131.331** | D |
| Excess assets | $82.7881 | **$107.6651** | D/J |
| Diluted shares | 7.446bn | 7.446bn | S; unchanged |
| Debt share `L` | 21.5417659% | 21.5417659% | D; unchanged by policy |

The debt share remains the ratio at the latest actual balance sheet, as required by the model policy. The model’s 5% blended interest assumption is also retained. The new fixed notes have coupons from 4.85% to 6.35%, two tranches float over SOFR, while the much larger existing finance-lease balance carried a 4.5% weighted-average discount rate; the evidence does not prove the company-wide 5% blended assumption wrong.

Adding net cash increases value, while interest on the additional opening debt reduces annual net income and terminal owner cash flow. The net weighted effect is **+$1.591720 per share**, rounded to **+$1.59**.

### R3 — O4 understated cloud remedies already implemented

The weigh stage correctly recognized binding Teams remedies and possible broader cloud intervention. It did not incorporate the CMA’s October 2026 evidence that Microsoft had already:

- Contractually reduced or eliminated certain switching and multicloud egress charges;
- Established an Azure interoperability-request process;
- Expanded cross-cloud management through Azure Arc;
- Begun work on direct cloud connections and common AI interoperability standards.

The CMA also reported that uptake remained limited, material switching barriers remained, and further IAM and Kubernetes-portability work was unresolved. [UK Competition and Markets Authority, *Update on Cloud Actions — Covering March–October 2026*, paragraphs 3–9, 23–26 and Annex 1, pages 3–14](https://assets.publishing.service.gov.uk/media/6ad1cb60e5db84746b4796d1/Update_on_cloud_actions_-_covering_March_to_October_2026.pdf) (S; retrieved 26 November 2026).

This strengthens the evidence for O4’s mechanism but does not create a new outcome: it is the same regulation-led reduction in switching barriers. Limited uptake and the absence of quantified revenue or margin effects do not support changing O4’s probability or value.

### R4 — Discounting and valuation arithmetic hold

I reconstructed the model from the stated drivers rather than importing its schedules. The calculation uses `[decimal]` throughout, starts with the control `100 / 4 = 25`, and builds discount factors by repeated division.

The audit found:

- `r = 0.0485 + 0.0441 = 0.0926` exactly.
- Probabilities sum to 1.00.
- Original per-share values reproduce within $0.000000000001 per share.
- All sixteen original sensitivities reproduce within $0.000000000001 per share.
- All forty projected operating balance sheets have zero imbalance.
- SBC remains an expense and is never added to owner cash flow.
- Interest is charged on opening debt.
- Terminal reinvestment is `(g/R) × period-11 NOPAT`.
- No equity floor binds.

The 4.85% Treasury component is the official 25 November 2026 nominal ten-year par yield. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, 25 November 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) (S; retrieved 26 November 2026). The 4.41% premium is Damodaran’s 1 November 2026 trailing-12-month adjusted-payout implied U.S. ERP. [Aswath Damodaran, *Equity Risk Premiums*, 1 November 2026 entry, line 13](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) (S; retrieved 26 November 2026).

The reproducible calculation and complete annual schedules are in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/MSFT/MSFT-20261127T021722Z-8d39/workings/04-refute-recompute.ps1) and its [output](/C:/Users/Dylan/projects/company-reports/MSFT/MSFT-20261127T021722Z-8d39/workings/04-refute-output.txt).

### R5 — Outcome structure and probabilities hold

The four outcomes have distinct causes:

- O1: integrated stack and existing moats reinforce one another.
- O2: AI demand succeeds, but compute becomes economically substitutable.
- O3: a rival or neutral agent layer displaces Microsoft as the enterprise interface.
- O4: regulatory action weakens bundling and switching barriers while Microsoft remains technologically competitive.

O1 and O2 are not merely high and low numerical cases: they assume different industry structures and surplus capture. O3 and O4 both weaken customer captivity, but through independent technology and regulatory causes. Macro shocks remain conditions inside outcomes.

A separate default, restructuring or liquidation outcome remains unsupported. Microsoft reported adequate liquidity and capital resources, management expected positive FY2027 free cash flow, and the November debt issuance demonstrates continued market access. [Microsoft, Q1 FY2027 Form 10-Q, liquidity discussion, lines 2151–2155](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm); [Microsoft, Q1 FY2027 earnings call, lines 264–298](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1) (S/management judgment; retrieved 26 November 2026).

No outcome is missing, nested as a numerical tail, or contradicted strongly enough to change a probability. Probabilities remain 0.40/0.30/0.15/0.15 (J).

### R6 — Moat and terminal-return gates hold, with limited direct duration evidence

The CMA found substantial sunk capital requirements, scale economies, service-breadth advantages and persistent market power in cloud infrastructure. It also found switching and Microsoft licensing barriers, while recognizing that competitors and technical changes could erode them. [UK Competition and Markets Authority, *Cloud Services Market Investigation — Summary of Final Decision*, paragraphs 17–20 and 23–29](https://assets.publishing.service.gov.uk/media/688b20e6ff8c05468cb7b120/summary_of_final_decision.pdf) (S; retrieved 26 November 2026).

The CMA’s proposed business-software decision similarly documents integration, bundling, compatibility and migration barriers, but its direct forward assessment concerns roughly five years and the decision remains proposed. [UK Competition and Markets Authority, *Proposed Decision: Microsoft’s Business Software Ecosystem*, paragraphs 1.6–1.23 and 2.2](https://assets.publishing.service.gov.uk/media/6ad250ed0f7b53973e02684b/Proposed_decision__1_.pdf) (S; retrieved 26 November 2026).

Therefore:

- The barriers exist today; they are not inferred merely from Microsoft’s size or spending.
- “Structural beyond period 10” remains a J, not a regulator-established fact.
- The relevant businesses are large enough to carry a terminal return premium: FY2026 Azure revenue was $101.938 billion, **30.72%** of company revenue, while Agents and Infra was **80.80%** (D).
- O1’s `R=18%` rests on enterprise captivity plus Azure scale.
- O2’s `R=12%` rests on retained enterprise captivity and scale despite compute commoditization.
- O3’s `R=10.5%` removes broad enterprise captivity and retains only a small premium for Azure scale and LinkedIn.
- O4’s `R=11%` removes much of the access advantage and retains scale and scarce-network benefits.

These returns are below Microsoft’s normalized TTM ROIC of 26.42% and, except O1, materially below Damodaran’s 22.95% normalized ten-year software-sector ROIC benchmark. [Aswath Damodaran, *Return on Capital by Sector*, January 2026, lines 95–97](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html) (benchmark; retrieved 26 November 2026). The evidence does not disprove any terminal `R`; uncertainty is already represented through the outcomes and discount-rate sensitivity.

### R7 — Baseline, period 1, margins, reinvestment and fade hold

The reported TTM baseline independently reproduces:

| Line | Recomputed TTM | Result |
|---|---:|---|
| Revenue | $346.445 | Ties |
| Operating income | $163.191 | Ties |
| GAAP net income | $142.631 | Ties |
| Less normalized OpenAI-related impact | $8.256 | Ties |
| Normalized net income | $134.375 | Ties |
| D&A | $42.500 | Ties |
| SBC | $12.556 | Ties |
| Cash capex | $135.921 | Ties |
| Finance-lease additions | $20.653 | Ties |
| Total infrastructure additions | $156.574 | Ties |
| Working-capital investment | $(6.874) | Ties; cash release |
| Acquisitions | $1.562 | Ties |
| Other investing/reinvestment | $26.601 | Ties |

The components come from Microsoft’s FY2026 income statement and cash-flow statement and Q1 FY2027 comparative statements. [Microsoft, FY2026 Form 10-K, income statement, lines 1957–1983; cash flows, lines 2127–2180; OpenAI item, lines 1667–1671](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm); [Microsoft, Q1 FY2027 Form 10-Q, income statement, lines 164–189; cash flows, lines 329–378; D&A and lease additions, lines 1051 and 1288–1290; OpenAI item, lines 2126–2130](https://www.sec.gov/Archives/edgar/data/789019/000119312526436133/msft-20260930.htm) (S inputs, D TTM figures; retrieved 26 November 2026).

Period 1 is consistent with the latest segment run rate:

| ID | P1 Agents and Infra growth vs TTM | P1 Devices and Consumer growth vs TTM | P1 total growth vs TTM |
|---|---:|---:|---:|
| O1 | 23.99% | (3.79%) | 18.92% |
| O2 | 20.74% | (4.26%) | 16.18% |
| O3 | 18.98% | (5.06%) | 14.59% |
| O4 | 19.68% | (5.06%) | 15.17% |

Management’s Q2 guidance was $80.1–$80.7 billion for Agents and Infra and $15.9–$16.4 billion for Devices and Consumer, following Q1 growth of approximately 25% and a 3% decline respectively. [Microsoft, Q1 FY2027 earnings call, lines 223–290](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1) (S/management judgment; retrieved 26 November 2026). O3 and O4 deliberately move below that immediate run rate as their outcome-specific causes develop.

Operating margin is reconstructed each year as gross margin less R&D, sales and marketing, and general and administrative expense ratios. It is not an independent plug.

| ID | P1 → P10 revenue | P1 → P10 operating margin | Incremental operating income per added revenue dollar | P10 growth / terminal `g` |
|---|---:|---:|---:|---:|
| O1 | $412.000 → $911.039 | 47.6% → 50.5% | 52.9% | 4.82% / 3.50% |
| O2 | $402.500 → $705.210 | 46.4% → 45.6% | 44.5% | 3.39% / 3.00% |
| O3 | $397.000 → $427.894 | 44.8% → 40.4% | (16.1%) | 3.00% / 2.50% |
| O4 | $399.000 → $552.227 | 45.4% → 45.2% | 44.7% | 3.00% / 3.00% |

O3’s negative incremental margin is intentional: operating income contracts as high-margin captivity fails even though total revenue eventually recovers modestly. Period-10 growth is within 1.32 percentage points of terminal growth in every outcome.

Period-10 capex/D&A ratios are 17.5%/10.5%, 19.0%/11.0%, 13.5%/7.0% and 17.5%/9.0% for O1–O4. The ratios remain judgments because Microsoft does not disclose accelerator-cohort utilization, economic lives or segment capital. The period-5 ratio-hold sensitivities quantify that uncertainty.

## Corrections

The corrected valuation keeps all original operating drivers, probabilities, `r`, `L`, share count, terminal growth rates and terminal returns. It changes only opening debt and excess assets for the November note issuance.

| ID | PV of P1–P10 owner cash flow | P11 NOPAT | `g/R` reinvestment share | P11 net investment | P11 owner cash flow | Terminal value | PV terminal | Corrected value/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $1,073.391 | $380.942 | 19.444% | $74.072 | $310.178 | $5,385.034 | $2,221.143 | $456.916 |
| O2 | $735.953 | $264.978 | 25.000% | $66.245 | $200.255 | $3,198.954 | $1,319.459 | $290.502 |
| O3 | $557.863 | $141.753 | 23.810% | $33.751 | $107.187 | $1,585.601 | $654.006 | $177.214 |
| O4 | $658.419 | $205.676 | 27.273% | $56.093 | $150.826 | $2,409.353 | $993.776 | $236.350 |

Each equity bridge adds corrected excess assets of $107.6651 billion and divides by 7.446 billion shares. All unfloored values are positive.

Remaining limitations are settled as follows:

- No public source reports how the proceeds were deployed between 4 and 26 November. The pro-forma net amount is carried as excess cash (J); later evidence should replace this proxy.
- The 5% blended financing rate remains a forecast judgment rather than a reconstruction of every note and lease coupon.
- Annual segment history is now available, but segment assets, capex, D&A and working capital remain undisclosed.
- Terminal values remain large—approximately 49.6% to 65.3% of corrected equity value—so `g`, `R` and moat durability remain the dominant sensitivities.
- The constant share count, latest-balance-sheet `L`, owners funding shortfalls and refinancing conventions are required model policies, not empirical management commitments.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | The claim that only one quarter of new-segment history existed was false; Microsoft supplied FY2024–FY2026 recast results in its 28 October 2026 Exhibit 99.1, lines 2637–2723. | Confirmed; applied | +$0.00 |
| R2 | Assumption | The model omitted the 4 November 2026 note issuance; Microsoft’s 8-K lines 100–110 and prospectus lines 594–658 show $25.000bn face principal and a $24.877bn increase in debt carrying value before valuation. | Confirmed; applied | **+$1.59** |
| R3 | Assumption | O4’s evidence omitted implemented Azure egress and interoperability actions documented by the CMA, although limited uptake and unresolved barriers prevent a probability or value change. | Partly confirmed; applied | +$0.00 |
| R4 | Calculation error | Independent decimal recomputation reproduced all original outcome values, sensitivities, discounting and terminal formulas, with zero balance-sheet imbalance. | Rejected | $0.00 |
| R5 | Assumption | The outcomes were alleged to overlap or omit a supported distress alternative; their causes are distinct and Microsoft’s liquidity, positive-FCF guidance and debt access do not support distress. | Rejected | $0.00 |
| R6 | Assumption | The terminal returns were alleged to lack a qualifying moat or rely on an immaterial segment; current regulator evidence and Azure/A&I scale support the gate, while duration remains explicitly judgmental. | Rejected | $0.00 |
| R7 | Assumption | Period 1, margin, reinvestment, SBC, working-capital and fade assumptions were alleged to be internally inconsistent; the run-rate and accounting checks did not reproduce such an inconsistency. | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $455.38 | $455.380240 |
| O2 | $288.89 | $288.889394 |
| O3 | $175.54 | $175.536232 |
| O4 | $234.74 | $234.737182 |
| **Probability-weighted** | **$330.36** | **$330.359926** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $562.81 | $382.81 | $434.72 | $437.58 |
| O2 | $350.28 | $247.43 | $270.16 | $279.73 |
| O3 | $206.13 | $155.75 | $167.85 | $166.20 |
| O4 | $281.79 | $203.51 | $219.92 | $229.17 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Stack Compounds | 0.40 | $456.92 |
| O2 | Compute Utility | 0.30 | $290.50 |
| O3 | Agent Displacement | 0.15 | $177.21 |
| O4 | Regulated Access | 0.15 | $236.35 |
| **Total / probability-weighted** |  | **1.00** | **$331.95** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R2 | O1 | 0.40 → 0.40 | $455.38 → $456.92 |
| R2 | O2 | 0.30 → 0.30 | $288.89 → $290.50 |
| R2 | O3 | 0.15 → 0.15 | $175.54 → $177.21 |
| R2 | O4 | 0.15 → 0.15 | $234.74 → $236.35 |