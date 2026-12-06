# Anthropic, PBC — Class A Common Stock

**Security:** Anthropic, PBC Class A common stock, proposed for the Nasdaq Global Select Market under ticker ANT  
**Valuation date:** November 11, 2026  
**Quote date:** None—ANT had not begun regular-session trading  
**Currency:** U.S. dollars

Every outcome uses owner cash flow after stock-based compensation expense over ten annual periods, plus a terminal value where the company remains a going concern, discounted at the common discount rate set below with a constant diluted share count. Operating outcomes hold debt at its modeled share of invested capital; Capital Break instead uses the filed revolver and a restructuring recovery mechanism.

## 1. Valuation Summary

The probability-weighted fair value is **\$33 per Class A share**, calculated from the unrounded outcome values reviewed below.

| Outcome | Probability | Value per share | Resolved by |
|---|---:|---:|---|
| Frontier Platform | 22% | \$83 | Retention, releases and capacity utilization by P3–P5; final platform, cumulative owner-cash and margin tests at P10 |
| Enterprise Utility | 33% | \$39 | P10 residual test after Frontier Exit, Value Squeeze and Frontier Platform |
| Value Squeeze | 23% | \$7 | Utilization, channel economics and financing by P2–P5; cumulative owner cash and margin test at P10 |
| Frontier Exit | 14% | \$4.90 | Initial cessation or decline test at P5; retested at P10 |
| Capital Break | 8% | \$0.00 | Immediately upon default, coercive restructuring, creditor control, distress sale or liquidation |

The discount rate is $r=9.39\%$, comprising the 4.98% November 10, 2026 U.S. Treasury nominal 10-year par yield and Damodaran’s 4.41% November 1, 2026 trailing-12-month adjusted-payout implied U.S. equity risk premium; it applies to every outcome. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [NYU Stern/Damodaran, *Equity Risk Premiums*](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

**Market-rate judgment:** Anthropic’s own cost of equity would more likely sit roughly one to three percentage points above $r$ because no structural moat is established, the business remains capital intensive, the offering is conditional and long-term obligations are large relative to current revenue. A blended debt-and-equity rate could be lower than that cost of equity but would probably remain above 9.39%. This judgment does not change the valuation; Section 6 shows the effect of a one-percentage-point movement.

No completed regular-session close could be established. The November 10 registration statement remained preliminary, while the ANT quote page reported “Previous Close: n/a” and an expected later listing date. The price comparison is therefore omitted. [SEC, *Form S-1/A Amendment No. 2*, cover](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm); [StockAnalysis, *Anthropic, PBC (ANT)*](https://stockanalysis.com/stocks/ant/), accessed November 11, 2026.

The valuation is driven primarily by four questions: whether current customer expansion survives policy enforcement and competition; whether contracted compute becomes a cost advantage or an underutilized liability; whether Anthropic controls the customer relationship or cedes economics to cloud and distribution partners; and whether its model, data and process advantages persist. Frontier Platform and Enterprise Utility produce substantial operating value, while Value Squeeze and Frontier Exit are supported principally by excess assets after weak operating cash flows. Capital Break assigns no common recovery. The largest limitation is capitalization uncertainty: the offering, concurrent placement and Amazon-note conversions had not closed. The analysis uses the filed fixed-conversion shares and removes the accounting fair-value liability, as corrected by R2, but final conversion schedules may differ.

## 2. Business Overview

Anthropic sells access to Claude through consumption-priced APIs, direct enterprise agreements, cloud marketplaces and fixed-price subscriptions. Consumption represented about 79% of trailing revenue and is driven by paid token or task volume, realized price and model mix. Subscription economics depend on seats, tier mix and incremental usage. Most subscription arrangements are no longer than twelve months, although some enterprise customers accept annual or multiyear minimum-spend commitments.

The few variables that determine owner cash are paid usage growth, price per task, inference cost, utilization of contracted compute, customer retention, cloud and marketplace fees, research expenditure needed to remain competitive, infrastructure prepayments and dilution. Serving gross margin alone is insufficient because substantial research and internal compute expense sits below gross profit.

Anthropic reported more than 11,900 customers producing at least \$100,000 of trailing revenue, including about 250 above \$10 million. Customer expansion has been exceptional, but the approximately 900% net-revenue-retention measure uses a three-month cohort, admits accounts with only \$1 of base-period revenue and excludes several fixed-price subscriptions. Five to seven percent of 9M2026 revenue also came from customers subsequently found to violate usage or commercial policies.

OpenAI and Google are the primary frontier-model rivals. Google combines enterprise distribution, proprietary hardware and profitable cloud operations; OpenAI has a large consumer, workplace and API footprint. Open-weight models add substitution pressure for routine work. Anthropic is distributed through AWS, Google Cloud and Azure, but those providers are simultaneously suppliers, financiers, channels and competitors.

Dario Amodei is co-founder and CEO, and Daniela Amodei is co-founder, President and board Chair. The governance structure sharply separates economics from control: the Founder LLC’s non-economic Class F share carries 50.1% of general voting power, while the non-economic Class T stock allows the Long-Term Benefit Trust to elect a board majority. As a public benefit corporation, Anthropic may prioritize safety or affected stakeholders over shareholder returns.

Material legal exposures include copyright actions, an FTC civil investigative demand, consumer claims and government-procurement restrictions. Except for the settled Bartz matter, most potential losses remain unquantified. Their valuation treatment depends on economic consequence: ordinary compliance remains in the operating outcomes, sustained frontier withdrawal becomes Frontier Exit, and a financing break becomes Capital Break.

## 3. Competitive Moat

| Bucket | Moat | Benefit | Barrier | Durability class | End condition |
|---|---|---|---|---|---|
| Protected IP | Hosted weights, training methods and technical IP | Can reduce copying and support pricing or unit economics | Hosted-only access, trade-secret controls, confidentiality agreements and issued patents | Outcome-dependent | Expiry, invalidation, leakage, distillation, design-around or obsolescence |
| Proprietary data | Realistic post-training task portfolio | May improve reliability and shorten post-training cycles | Installed proprietary tasks whose breadth and realism are difficult to observe and reproduce | Outcome-dependent | Rival datasets, synthetic substitutes, data diffusion or failure to show superior economics |
| Process power | Multi-chip training and inference orchestration | Prospective lower cost, broader supply and faster hardware adoption | Existing orchestration across AWS Trainium, Google TPUs, NVIDIA and AMD hardware | Outcome-dependent | Standardized runtimes, imitation, architecture change or loss of measured cost advantage |
| Efficient scale | Contracted compute and Anthropic Direct | Prospective availability and lower long-run cost than emergency capacity | Signed long-duration capacity, power and site commitments with high sunk investment | Outcome-dependent | Capacity abundance, underutilization, counterparty failure or inability to fund construction |
| Regulatory standing | FedRAMP High and sensitive-work clearance | Eligibility for otherwise inaccessible government workloads | Existing authorization, clearance and compliance systems | Outcome-dependent and narrow | Revocation, procurement action, rule change or displacement by another authorized supplier |

No structural moat extending beyond forecast year 10 is established.

The main erosion channels attack each identified barrier directly. Frontier rivals and open models threaten protected IP through independent development, distillation and substitution. Customers can use multiple providers, limiting the benefit of proprietary data and process advantages. Cloud, chip and power suppliers can capture scale economics before Anthropic does. Technology change can strand contracted capacity or make orchestration knowledge obsolete. Export controls, procurement action and safety policy can erode regulatory standing or restrict model availability. Execution failure is especially important: the contracted-capacity moat becomes a liability if demand does not absorb it.

Accordingly, terminal returns on new capital remain below the 9.39% discount rate in every going-concern outcome. Section 7 shows that no terminal value relies on a structural moat or a return above the discount rate.

## 4. Financial Analysis

Amounts in the following table are USD millions.

| Line | FY2025 | 9M2026 | 9M2025 | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | 4,585 | 33,242 | 2,545 | 35,282 |
| Net income attributable to common | (41,965) | (104,039) | (25,107) | (120,897) |
| D&A | 40 | 250 | 24 | 266 |
| Capital expenditure | 131 | 925 | 111 | 945 |
| Working-capital investment | (3,257) | (438) | (2,340) | (1,355) |
| Other identified reinvestment | 54 | 1,955 | 51 | 1,958 |
| Stock-based compensation | 1,165 | 3,255 | 591 | 3,829 |
| Net borrowing | 3,450 | (88) | 2,050 | 1,312 |

Reported trailing owner cash was negative \$120.87 billion. That figure contains \$108.53 billion of convertible and derivative fair-value expense and \$10.28 billion of other instrument fair-value expense. Removing those noncash financing movements while also removing \$2.55 billion of income earned on separately valued excess cash produces a provisional operating diagnostic of negative \$4.62 billion. This is not an alternative valuation input; it demonstrates the low quality of reported net income as a measure of current operations.

Working capital released cash during the trailing period, but early ratios are distorted by rapid growth and small historical revenue denominators. The forecasts therefore anchor operating working capital to ending balance-sheet levels rather than extrapolating the release.

Reported capex remained modest relative to revenue, while lease and equipment prepayments increased much more quickly. The forecast treats those prepayments and direct infrastructure construction as other reinvestment because the filing does not disclose a complete annual classification among expense, leases, prepayments and property.

SBC remains an operating expense and is never added back. The trailing expense was \$3.83 billion, with a further offering-effectiveness charge and large unrecognized compensation balance disclosed. The constant-share policy therefore does not create buyback accretion and may be conservative where continuing grants reduce earnings without increasing forecast shares.

September 30 cash and short-term investments were \$131.85 billion. Against a \$75.70 billion operating-liquidity judgment, actual excess assets were \$56.15 billion; preliminary post-offering excess assets were \$136.98 billion. The latter is used in solvent outcomes because the filed share capitalization is also conditional on the offering.

Amazon’s outstanding notes had \$6.20 billion of non-interest-bearing principal, while finance-lease liabilities were \$1.67 billion. The \$110.87 billion pro-forma note balance is an accounting fair value tied to conversion economics, not fixed cash debt; R2 replaces it with disclosed conversion shares. Anthropic also had \$14.80 billion of revolver capacity. Funding risk comes primarily from \$70.70 billion due within twelve months, \$451.60 billion expected before 2031 and \$900.90 billion of aggregate disclosed commitments.

## 5. Outcomes

The forecast periods run from November 11, 2026 through November 10, 2036. Assignment follows the first satisfied condition:

1. **Capital Break:** tested continuously and absorbing upon bankruptcy, uncured material default, cross-acceleration, coercive exchange, creditor control or forced distress sale.
2. **Frontier Exit:** tested at P5 and P10. A P5 assignment persists unless Capital Break later supersedes it.
3. **Value Squeeze:** tested at P10 when frontier relevance continues but cumulative owner cash is nonpositive, the owner-cash margin is no more than 5%, and a specified value-capture mechanism is present.
4. **Frontier Platform:** tested at P10 and requires continuing frontier releases, first-party applications, a partner ecosystem, positive cumulative owner cash, at least a 20% owner-cash margin before material borrowing and evidence of a named moat.
5. **Enterprise Utility:** receives every remaining solvent future.

Legal, regulatory, cyber, safety, macroeconomic and international shocks are assigned by the resulting economic mechanism. The ordering prevents overlap, while the Enterprise Utility residual ensures complete coverage.

### Frontier Platform — 22%

Anthropic remains a frontier provider and converts its protected models, post-training tasks, process knowledge and contracted capacity into an application and developer platform. Consumption grows despite price erosion, first-party subscriptions scale and capacity utilization lifts economics. The representative path reaches positive cumulative owner cash and a 21.2% P10 owner-cash margin.

Supporting evidence includes the October run rate, rapid customer expansion, continued model releases, multicloud distribution and existing outcome-dependent moats. The strongest contrary evidence is the absence of a structural moat, material price reductions, safety restrictions and competitors with stronger first-party distribution.

The path assumes the offering or equivalent equity financing closes and mature operations do not require material external borrowing. The common-equity floor does not bind.

### Enterprise Utility — 33%

Claude remains one of several important enterprise models. Customers use multiple providers, prices normalize and Anthropic retains meaningful workloads through direct APIs, cloud marketplaces, applications and integration partners. The representative path produces a 15.3% P10 owner-cash margin but does not meet the platform and moat conditions.

This is the largest outcome because current evidence supports durable enterprise demand more strongly than lasting model dominance. Falling cost per task and broad cloud availability support it. Weak switching costs, provider bundling and the scale of infrastructure commitments are the strongest objections.

Financing comes from the offering or equivalent funding, internal cash generation and ordinary capacity management. The path is the residual for every solvent future not classified elsewhere under R3.

### Value Squeeze — 23%

Claude remains commercially relevant and revenue continues growing, but common owners capture little operating cash. Compute suppliers, cloud marketplaces, distribution partners, licensing claimants, regulatory compliance and continuing frontier reinvestment absorb the surplus. Cumulative owner cash remains negative and the P10 margin is 1.7%.

The commitment stack, use-independent payments, channel concentration, disclosed price reductions and supplier conflicts support this outcome. Contrary evidence includes substantial liquidity, positive 9M2026 operating cash flow and contract termination rights.

Repeated equity, partner financing, ordinary borrowing or consensual contract changes keep the company solvent. The final positive equity value comes principally from excess assets after R2; it is not evidence that the operating path produces adequate returns. The common-equity floor no longer binds.

### Frontier Exit — 14%

Anthropic ceases sustained frontier-scale releases after competitive displacement, a prolonged safety withdrawal or binding regulation. Revenue contracts as customers migrate, and the company retrenches toward a niche, legacy or intellectual-property operation while remaining solvent. The representative path satisfies the persistent exit test by P5 and reaches only a 0.8% owner-cash margin by P10.

No structural moat, weak customer lock-in, open-weight substitution and powerful first-party rivals support this path. Current frontier performance, customer scale, proprietary tasks and multicloud distribution are the principal contrary evidence.

The outcome assumes an orderly contraction funded from existing assets rather than bankruptcy. As with Value Squeeze, its positive final equity value is largely an excess-asset result after R2.

### Capital Break — 8%

Financing or renegotiation fails before an operating outcome resolves. Underutilized infrastructure obligations, legal or regulatory losses, or a collapse in model relevance cause payment default, acceleration, coercive restructuring, creditor control, a distress sale or liquidation.

The outcome is supported by use-independent commitments, cross-default provisions and the fact that the offering had not closed. Large liquidity, revolver capacity, partner financing, positive recent operating cash flow and expected equity settlement of the Amazon notes are the strongest contrary evidence.

The company exhausts the specifically disclosed revolver before a P2 break. It is valued from pre-event receipts plus a zero common recovery judgment rather than from a terminal value. The common-equity floor binds.

### Decisive questions

| Question | How it was settled, and in which outcome |
|---|---|
| Does policy enforcement leave durable revenue? | Durable retention supports Frontier Platform or Enterprise Utility; lost economics maps to Value Squeeze or Frontier Exit |
| Is serving margin sustainable after all compute? | Strong all-in economics support Frontier Platform; moderate economics Enterprise Utility; persistent leakage Value Squeeze |
| Can demand absorb contracted capacity? | Utilization supports Frontier Platform or Enterprise Utility; underutilization leads to Value Squeeze or Capital Break |
| What is the final Amazon share and liability treatment? | R2 uses disclosed fixed-conversion shares in solvent outcomes; final closing allocation remains unresolved |
| Does enterprise embedding create lock-in? | Demonstrated protected retention supports Frontier Platform; ordinary multi-provider use remains Enterprise Utility |
| Is model performance durable? | Sustained protected leadership supports Frontier Platform; parity Enterprise Utility; sustained displacement Frontier Exit |
| What is the cash effect of litigation and regulation? | Allocated by consequence to Value Squeeze, Frontier Exit or Capital Break |
| Who captures supplier and marketplace economics? | Anthropic capture supports Frontier Platform; moderate sharing Enterprise Utility; external capture Value Squeeze |
| How does PBC control affect allocation? | Conditions every solvent outcome; it is not a separate operating mechanism |
| What is sustainable dilution? | R2 establishes the current conditional count; future SBC and benefit-fund issuance remain unsettled |

## 6. Risks and Findings

The principal risks and contrary evidence are:

- The October run rate is not GAAP guidance and includes revenue that may not recur after policy enforcement.
- The commitment stack may arrive faster than demand, converting scale into supplier value or distress.
- Cloud and chip partners control essential inputs and also distribute competing products.
- No current barrier is demonstrated to protect excess returns beyond P10.
- Safety policy, export restrictions or procurement action can delay or narrow releases.
- The Founder LLC, Long-Term Benefit Trust and PBC mandate limit ordinary Class A influence.
- The offering, concurrent placement and Amazon conversion schedules remain conditional.
- O3 and O4 cash taxes cannot be reconstructed from disclosed NOL and credit information.

### Findings ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The DCF charged 6.6% on \$6.20 billion of non-interest-bearing Amazon notes; 6.6% applies to the \$1.67 billion finance leases and modeled new borrowing. S-1/A pp. 172–173 and F-35. | Confirmed | Yes | Included: Frontier Platform +\$0.26; Enterprise Utility +\$0.26; Value Squeeze +\$0.23; Frontier Exit \$0.00 floored, +\$0.31 unfloored; weighted +\$0.20 |
| R2 | Assumption | The fixed \$110.87 billion Level 3 note fair value was deducted while 1.563617 billion disclosed rollover shares were omitted. The filing supports equity settlement and fixed conversion shares. | Confirmed | Yes | Included: Frontier Platform −\$1.16; Enterprise Utility +\$3.21; Value Squeeze +\$6.41; Frontier Exit +\$4.90; weighted +\$2.97 |
| R3 | Assumption | Enterprise Utility was called residual but excluded some solvent, inconclusively non-frontier paths. It is now every solvent residual after the ordered tests. | Confirmed | Yes | All outcomes and weighted value \$0.00; probabilities unchanged |
| R4 | Assumption | O3 and O4 terminal taxes lack an NOL, credit and Section 382 roll-forward. The filing does not supply enough data to reconstruct them. | Unresolved | No | Value Squeeze, Frontier Exit and weighted effects cannot be computed |
| C1 | Outside discrepancy | MarketScreener reports materially higher P1 and P2 revenue but provides no analyst count, forward income, margin or owner-cash bridge. Aggregator quality. | Unresolved | No | Not computable |
| C2 | Outside discrepancy | Canalyst provides a single high-growth model; AlphaSense expressly says no consensus is loaded, and primary evidence does not establish its future compute ratio. | Unresolved | No | Not computable |
| C3 | Outside discrepancy | Goldman estimates were available only through an anonymous-source Bloomberg relay without the underlying report or owner-cash model. | Unresolved | No | Not computable |
| C4 | Outside discrepancy | Morningstar’s narrow-moat thesis relies partly on switching costs and a network effect that primary evidence does not presently demonstrate. | Partly confirmed | No | External-mark diagnostic: weighted +\$66; not a correction |
| C5 | Outside discrepancy | Damodaran uses \$1 trillion ten-year revenue, 27.5% operating margin, 3× sales-to-capital, a 9.74% rate and separate failure probability; forward inputs remain judgments and his convertible treatment conflicts with R2. | Partly confirmed | No | Rate-only diagnostic: Frontier Platform −\$4.85; Enterprise Utility −\$1.97; Value Squeeze −\$0.10; Frontier Exit +\$0.02; weighted −\$1.74 |
| C6 | Outside discrepancy | Aardvark uses 2030 exit-P/E cases and predates the final amended filing rather than using a comparable owner-cash DCF. | Unresolved | No | Midpoint external-mark diagnostic: weighted +\$42 |
| C7 | Outside discrepancy | Longbridge predicts about \$120 billion of 2027 compute expense, but the filing discloses mixed payments among expense, leases, prepayments and capex rather than that expense amount. | Unresolved | No | Not computable |
| C8 | Outside discrepancy | New Constructs’ complete report was inaccessible and its reported value predates the completed S-1. | Unresolved | No | External-mark diagnostic: weighted −\$25 |

The review added no findings and required no correction.

### Sensitivities

| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing |
|---|---:|---:|---:|
| Frontier Platform | \$100 | \$70 | \$80 |
| Enterprise Utility | \$46 | \$34 | \$37 |
| Value Squeeze | \$7 | \$6 | \$6 |
| Frontier Exit | \$4.83 | \$4.97 | \$4.84 |
| Capital Break | \$0.00 | \$0.00 | \$0.00 |

Frontier Exit rises slightly when the discount rate rises because its negative early cash flows outweigh its small positive terminal value.

### Questions still unsettled

- Final offering proceeds, closing share count and post-closing Amazon conversion allocation.
- Cash generated or spent between September 30 and November 11, 2026.
- O3 and O4 usable tax attributes and Section 382 limitations.
- Annual classification of contracted capacity among expense, leases, prepayments and capex.
- Customer gross retention, contract duration, marketplace fees and model-level serving cost.
- The liquidation value available to common shareholders in Capital Break.
- An established multi-analyst revenue, net-income and EPS consensus.

Outside research included named work from Morningstar and Damodaran, a Canalyst single-company model, aggregator forecasts and smaller practitioner analyses. Morningstar and Damodaran provide explicit theses but not capitalization and cash-flow schedules fully aligned with this analysis. MarketScreener and Canalyst do not constitute an established consensus, while the Goldman and New Constructs reports were inaccessible. Primary evidence supported no outside discrepancy strongly enough to change an outcome, probability or value.

## 7. Sources and Calculations

### Source register

| Publisher/source | Title and URL | Precise locator | Retrieved | Use |
|---|---|---|---|---|
| Anthropic / SEC | [*Form S-1/A Amendment No. 2*](https://www.sec.gov/Archives/edgar/data/2130357/000162828026072484/anthropicpbc-sx1ax2.htm) | Cover; pp. 24–25, 69–74, 120, 129–181, 186–256; F-6–F-64 | Nov. 11, 2026, 10:39–10:58 a.m.; reopened 12:09–12:10 p.m. CT | Security, financial statements, shares, notes, commitments, risks |
| SEC | [Anthropic submissions record](https://data.sec.gov/submissions/CIK0002130357.json) | Latest filing row | Nov. 11, 2026, 11:38–11:48 a.m. CT | Filing cutoff and preliminary status |
| StockAnalysis | [*Anthropic, PBC (ANT)*](https://stockanalysis.com/stocks/ant/) | “Previous Close: n/a”; expected IPO date | Nov. 11, 2026 | Quote check |
| U.S. Treasury | [*Daily Treasury Par Yield Curve Rates*](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | Nov. 10, 2026 row, 10-year column | Nov. 11, 2026, 11:13 a.m. CT | 4.98% Treasury component |
| NYU Stern / Damodaran | [*Equity Risk Premiums*](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | Nov. 1, 2026 adjusted-payout trailing-12-month entry | Nov. 11, 2026, 11:13 a.m. CT | 4.41% equity risk premium |
| Alphabet / SEC | [*Form 10-Q, September 30, 2026*](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm) | Note 15, pp. 41–44 | Nov. 11, 2026, 10:55 a.m. CT | Competitor economics |
| Anthropic | [*Claude Fable 5.2 and Mythos 5.2*](https://www.anthropic.com/claude-fable-and-mythos-5-2) | Performance, efficiency, cybersecurity and availability | Nov. 11, 2026, 11:06 a.m. CT | Current model evidence |
| Anthropic | [Amazon compute partnership](https://www.anthropic.com/news/anthropic-amazon-compute); [Google/Broadcom partnership](https://www.anthropic.com/news/google-broadcom-partnership-compute); [Microsoft/NVIDIA partnership](https://www.anthropic.com/news/microsoft-nvidia-anthropic-announce-strategic-partnerships) | Partnership terms | Nov. 11, 2026, 11:05 a.m. CT | Compute, distribution and funding |
| AMD | [*AMD and Anthropic Announce Strategic Partnership*](https://newsroom.amd.com/news/amd-anthropic-strategic-partnership/) | News highlights and terms | Nov. 11, 2026, 11:05 a.m. CT | Hardware diversification |
| U.S. GSA | [*OneGov Agreement for Claude*](https://www.gsa.gov/about-gsa/newsroom/news-releases/gsa-anthropic-reach-onegov-agreement-on-discounted-consumptionbased-pricing-10272026) | Pricing and ordering terms | Nov. 11, 2026, 11:05 a.m. CT | Government distribution and buyer power |
| D.C. Circuit | [*Anthropic PBC v. United States Department of War*](https://media.cadc.uscourts.gov/opinions/docs/2026/09/26-1049-2194984.pdf) | Opinion p. 43 | Nov. 11, 2026, 11:05 a.m. CT | Defense-procurement risk |
| OpenAI | [*GPT-6 Astra*](https://openai.com/index/gpt-6-astra/); [*The Next Phase of Enterprise AI*](https://openai.com/index/next-phase-of-enterprise-ai/) | Availability, pricing and enterprise disclosures | Nov. 11, 2026, 11:05 a.m. CT | Competitor evidence |
| Menlo Ventures | [*2026: The State of Enterprise AI*](https://menlovc.com/perspective/2026-the-state-of-enterprise-ai/) | Key findings and methodology | Nov. 11, 2026, 10:56 a.m. CT | Outside industry-share lead |
| MarketScreener | [*Anthropic PBC—Forecast Income Statement*](https://it.marketscreener.com/quotazioni/azione/ANTHROPIC-PBC-209670355/finanza/) | Annual and quarterly tables | Nov. 11, 2026, 11:53 a.m.–12:01 p.m. CT | Aggregator comparison |
| AlphaSense / Canalyst | [Canalyst forecast model](https://www.alpha-sense.com/api/html-embed/file-4c88b5685d7120f5cdcdc99545773cca679d25fd-html/) | Quarterly and annual forecast; “no consensus loaded” | Nov. 11, 2026, 11:53 a.m.–12:01 p.m. CT | Single-model comparison |
| Bloomberg relay / Yahoo Finance | [*Goldman Analysts See Anthropic Revenue at \$685 Billion by 2030*](https://uk.finance.yahoo.com/news/goldman-analysts-see-anthropic-revenue-150124569.html) | Relayed revenue and cash-flow estimates | Nov. 11, 2026, 11:53 a.m.–12:01 p.m. CT | Inaccessible sell-side lead |
| Morningstar | [*Why Morningstar Thinks Anthropic Is Worth \$1.7 Trillion*](https://www.morningstar.com.au/stocks/why-morningstar-thinks-anthropic-is-worth-17-trillion) | Valuation and economic-moat sections | Nov. 11, 2026, 11:53 a.m.–12:01 p.m. CT | Outside moat and valuation thesis |
| Aswath Damodaran | [*The Anthropic Feedback Loop*](https://aswathdamodaran.substack.com/p/the-anthropic-feedback-loop-cost?r=1uglxj) | IPO valuation and value drivers | Nov. 11, 2026, 11:53 a.m.–12:01 p.m. CT | Outside DCF methodology |
| Aardvark Labs | [Anthropic S-1 analysis](https://research.aardvarklabs.co/research/ant/earnings/2026-s1/ant-2026-s1-analysis) | Scenarios and market context | Nov. 11, 2026, 11:53 a.m.–12:01 p.m. CT | Exit-multiple comparison |
| Longbridge / Dolphin Research | [Anthropic sell-side briefing](https://longbridge.com/dolphin/post/44975810) | Compute-efficiency discussion | Nov. 11, 2026, 11:53 a.m.–12:01 p.m. CT | Compute-spending discrepancy |
| The Next Web | [New Constructs bear-case summary](https://thenextweb.com/news/anthropic-ipo-valuation-new-constructs-144bn) | Reported outside value; complete report unavailable | Nov. 11, 2026, 11:53 a.m.–12:01 p.m. CT | Downside coverage gap |

### Valuation bridge

Amounts other than per-share values are USD billions. In solvent outcomes, excess assets comprise preliminary pro-forma excess cash plus option proceeds; the Amazon claim is represented through the corrected diluted share count.

| Outcome | PV of P1–P10 | PV terminal or recovery | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|
| Frontier Platform | \$356.05 | \$923.76 | \$142.15 | \$1,421.96 | \$83 |
| Enterprise Utility | 154.16 | 370.86 | 142.15 | 667.17 | \$39 |
| Value Squeeze | (53.09) | 25.39 | 142.15 | 114.44 | \$7 |
| Frontier Exit | (59.34) | 1.60 | 142.15 | 84.40 | \$4.90 |
| Capital Break | (81.53) pre-event | 0.00 common recovery | — | 0.00 after floor | \$0.00; unfloored approximately $(\$4.73) |

### Terminal economics

| Outcome | Terminal growth | Reinvestment rate | Return on new capital | Moat supporting return above $r$ |
|---|---:|---:|---:|---|
| Frontier Platform | 3.0% | 32.9% | 8.9% | None; return is below $r$ |
| Enterprise Utility | 3.0% | 33.9% | 8.6% | None; return is below $r$ |
| Value Squeeze | 3.0% | 93.8% | 3.1% | None |
| Frontier Exit | 3.0% | 83.9% | 3.5% | None |
| Capital Break | Not applicable | Not applicable | Not applicable | No terminal value |

### Key-year schedules

Amounts are USD billions except margins.

#### Frontier Platform

| Line | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | \$100.00 | \$361.79 | \$661.07 | \$680.90 |
| Owner-cash margin | (4.8%) | 17.6% | 21.2% | 21.3% |
| Owner cash flow | (4.76) | 63.57 | 140.42 | 144.82 |
| Present value | (4.35) | 40.59 | 57.24 | 923.76 |

#### Enterprise Utility

| Line | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | \$90.00 | \$243.17 | \$369.16 | \$380.23 |
| Owner-cash margin | (8.4%) | 13.6% | 15.3% | 15.3% |
| Owner cash flow | (7.54) | 33.12 | 56.33 | 58.14 |
| Present value | (6.90) | 21.15 | 22.96 | 370.86 |

#### Value Squeeze

| Line | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | \$82.00 | \$187.22 | \$236.60 | \$243.69 |
| Owner-cash margin | (16.7%) | (4.2%) | 1.7% | 1.6% |
| Owner cash flow | (13.67) | (7.89) | 3.96 | 3.98 |
| Present value | (12.50) | (5.04) | 1.61 | 25.39 |

#### Frontier Exit

| Line | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue | \$72.00 | \$45.78 | \$29.68 | \$30.57 |
| Owner-cash margin | (19.2%) | (16.9%) | 0.8% | 0.8% |
| Owner cash flow | (13.82) | (7.74) | 0.25 | 0.25 |
| Present value | (12.64) | (4.94) | 0.10 | 1.60 |

#### Capital Break

| Line | P1 | P5 | P10 | Terminal year |
|---|---:|---:|---:|---:|
| Revenue or receipts | \$75.00 | \$0.00 | \$0.00 | Not applicable |
| Owner-cash margin | (34.6%) | Not applicable | Not applicable | Not applicable |
| Owner cash flow | (25.92) | 0.00 | 0.00 | 0.00 |
| Present value | (23.70) | 0.00 | 0.00 | 0.00 |

The qualifying break occurs in P2; the valuation bridge includes both pre-event periods.

### Discount and terminal workings

Owner cash flow follows:

$$
OCF_t
=
NI_{\text{common},t}
+
D\&A_t
-
Capex_t
-
\Delta WC_t
-
OtherReinvestment_t
+
NetBorrowing_t
$$

For a going concern:

$$
PV_{\text{future}}
=
\sum_{t=1}^{10}\frac{OCF_t}{(1+r)^t}
+
\frac{OCF_{11}}{r-g}\frac{1}{(1+r)^{10}}
$$

The terminal value is:

$$
TV_{10}=\frac{OCF_{11}}{r-g}
$$

Using Frontier Platform as the worked example:

$$
PV_{\text{terminal}}
=
\frac{144{,}822.778330}{0.0939-0.0300}
\div
2.453444416313
=
923{,}761.362554
$$

$$
Equity
=
356{,}053.366836
+
923{,}761.362554
+
142{,}147.337237
=
1{,}421{,}962.066627
$$

$$
Value_{\text{per share}}
=
\frac{1{,}421{,}962.066627}{17{,}234.337057}
=
\$82.507500
$$

The diluted count is 17,234.337057 million shares: 15,670.719613 million conditional post-offering economic shares plus 1,563.617444 million fixed-conversion rollover-note shares. The components come from Anthropic’s November 10, 2026 S-1/A share table, risk factor, capitalization table and convertible-note disclosures, retrieved November 11, 2026.

### Calculation checks

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| Frontier Platform | \$83 | \$83 |
| Enterprise Utility | \$39 | \$39 |
| Value Squeeze | \$7 | \$7 |
| Frontier Exit | \$4.90 | \$4.90 |
| Capital Break | \$0.00 | \$0.00 |

The probability check is:

$$
0.22+0.33+0.23+0.14+0.08=1.000000000
$$

Using the reviewed unrounded outcome values:

$$
Weighted\ fair\ value=\sum_i p_iV_i=\$33\text{ per share}
$$

The complete annual schedules for every outcome are part of the valuation model and are not reprinted.