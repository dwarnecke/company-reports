# AMD — Compare stage

## Conclusion

No outside disagreement warrants a model correction. AMD’s primary evidence supports the direction of the higher 2027 revenue estimates, but not the outside assumptions for 2028 margins, cash conversion, warrant dilution or terminal value. The corrected Refute value therefore remains:

- O1 Open platform: **$329.14**
- O2 Co-designed supplier: **$165.45**
- O3 Subsidized scale: **$79.91**
- O4 Platform displacement: **$26.67**
- O5 Funding rupture: **$4.05**
- Probability-weighted value: **$185.68 per share**

The largest outside disagreement is earnings conversion. Rebased consensus net income exceeds O2 by **$7.719 billion in period 1** and **$16.282 billion in period 2**. Only $1.387 billion and $6.079 billion, respectively, are attributable to the revenue difference at O2’s modeled net margin. The consensus provider does not disclose enough of the net-income reconciliation to separate the remainder between accounting basis and true margin expectations.

No outcome, probability or value changes. No outside price target entered the DCF.

## Comparison anchor

| Item | Refute-stage model |
|---|---:|
| Valuation date | November 15, 2026 |
| Equity hurdle | 9.56% |
| Explicit horizon | Ten annual periods |
| Cash-flow basis | Policy owner cash to equity |
| Diluted shares | 1,665.087251 million, constant |
| Excess assets | $7.024 billion |
| Probability-weighted value | $185.68 per share |

All calculations were run with decimal arithmetic in [05-compare-diagnostics.ps1](C:/Users/Dylan/projects/company-reports/AMD/AMD-20261115T074401Z-3db1/workings/05-compare-diagnostics.ps1). The reproduced output is in [05-compare-output.txt](C:/Users/Dylan/projects/company-reports/AMD/AMD-20261115T074401Z-3db1/workings/05-compare-output.txt).

## Outside-research coverage and quality

| Rank | Source | Quality and use |
|---:|---|---|
| 1 | AMD, NVIDIA and Intel SEC filings and official earnings materials | Primary evidence; settles reported figures, share count, commitments, management guidance and competitor events. |
| 2 | Morningstar and FSM/iFAST | Professional analyst research. Useful for identifying disagreements, but current detailed DCF schedules were unavailable. Ratings and targets were excluded. |
| 3 | S&P Global Market Intelligence consensus through Simply Wall St; Visible Alpha | Data aggregators. Useful for periods 1–2 comparisons, but not authoritative for model assumptions. |
| 4 | MCH Analysis and Aardvark Labs | Practitioner/blog research with disclosed assumptions. Useful diagnostically; MCH’s current-dated report contains a stale financial base. |
| 5 | Fair Price Index, MarketFairValue and Trefis | Automated or composite valuation services. Methods are partly disclosed, but their cash-flow and terminal conventions differ materially from this run. |

Full current BofA, William Blair, RBC and Wedbush reports were inaccessible. Public summaries exposed topics and headline targets, but those targets were not used. Morningstar’s current AMD note provides its $570 fair value but not the current valuation schedule; the publicly available detailed PDF located during the search was an NVIDIA report that showed AMD only as a competitor.

## Alignment of outside methods

| Source | Date | Outside basis | Alignment problem |
|---|---|---|---|
| S&P Global consensus | Accessed Nov. 15, 2026 | Annual revenue and “earnings” forecasts from 50 analysts for 2027 and 39 for 2028 | Annual periods required day rebasing. Provider creates consensus on a common accounting basis but does not disclose the AMD reconciliation needed to align net income with this model’s normalization. |
| Morningstar | Nov. 4, 2026 | $570 proprietary fair value; narrow moat; very high uncertainty | Current discount rate, explicit horizon, share count and terminal assumptions unavailable. |
| MCH Analysis | Run Nov. 14, 2026 | Five-year FCFF, 10% WACC, 30× exit value, 1.63 billion shares; $244 DCF and $134 Gordon cross-check | Uses stale $37.5 billion TTM revenue and a $41 billion FY+1 path, a five-year horizon and FCFF rather than owner cash to equity. |
| FPI | Nov. 9, 2026 | $309.84 composite: 50% DCF, 30% relative value and 20% consensus | Component values and DCF assumptions are not disclosed sufficiently to reproduce the composite. |
| MarketFairValue | Nov. 6, 2026 | Ten-year FCF model, 18.3% discount rate, 25% annual FCF growth, 2.5% terminal growth and 15% safety haircut | No operating-statement or reinvestment bridge; its FCF growth cannot be mapped to AMD’s segment drivers. |
| Trefis | Accessed Nov. 15, 2026 | $257.40 FCFF DCF, 9.50% WACC and 3.0% terminal growth | FCFF/WACC differs from the required equity owner-cash/r convention. |
| Aardvark Labs | Nov. 2026 | FY2027 non-GAAP framework with about 1.74 billion diluted shares, including an assumed 60 million weighted warrant shares | Prospective warrant vesting is a judgment; AMD reported no Q4 share-count effect from customer warrants. |

## Consensus rebasing

The S&P Global Market Intelligence figures displayed by Simply Wall St are:

| Fiscal year | Revenue | Net income/“earnings” |
|---|---:|---:|
| 2026 | $52.234bn | $10.133bn |
| 2027 | $95.880bn | $25.648bn |
| 2028 | $135.119bn | $39.545bn |

AMD’s filed 9M 2026 revenue and net income were $35.166 billion and $6.108 billion. Therefore the implied Q4 consensus amounts are $17.068 billion and $4.025 billion.

The exact-date rebasing is:

- Period 1 revenue:  
  `($52.234 − $35.166) × 41/91 + $95.880 × 324/364 = $93.033714bn`
- Period 1 net income:  
  `($10.133 − $6.108) × 41/91 + $25.648 × 324/364 = $24.643000bn`
- Period 2 revenue:  
  `$95.880 × 40/364 + $135.119 × 326/371 = $129.266167bn`
- Period 2 net income:  
  `$25.648 × 40/364 + $39.545 × 326/371 = $37.566898bn`

Consensus EPS below is derived using this run’s constant 1,665.087251 million shares. Published adjusted-EPS consensus was not substituted for net income.

The rebased period-1 revenue is directionally supported by AMD’s greater-than-80% FY2027 growth statement. It is not a binding contract and does not establish the period-2 path. Substituting consensus revenue into O2 for only periods 1 and 2, preserving O2 margins and restoring the original period-3 revenue, would add an estimated **$2.81 to O2** and **$1.21 to the weighted value**. This diagnostic is not applied because it combines an outside consensus with no new primary finding beyond evidence already weighed.

## Earnings and cash conversion

For O2, the consensus-minus-model net-income gaps are:

| Component | Period 1 | Period 2 |
|---|---:|---:|
| Total net-income gap | $7.719bn | $16.282bn |
| Revenue scale at O2 net margin | $1.387bn | $6.079bn |
| Accounting-basis plus margin remainder | $6.332bn | $10.203bn |

The remainder cannot be allocated reliably:

- The consensus provider says its estimates are collected on a common accounting basis, but does not identify the AMD-specific exclusions.
- AMD’s own headline EPS guidance and most analyst EPS reports are non-GAAP, excluding SBC, acquired-intangible amortization, warrant-liability remeasurement and acquisition items.
- The model expenses SBC, removes investment income and excess-asset earnings, and normalizes warrant remeasurement and discrete items.
- Share-count basis contributes zero to the displayed gap because consensus EPS was recomputed using the model’s shares.

Outside cash-flow research is also internally divided. FSM emphasizes the $3.4 billion working-capital build and possible negative Q4 free cash flow, consistent with O3. MarketScreener projects 2027 FCF of $17.214 billion and capex of $2.474 billion, but its conventional FCF measure is not the policy owner-cash bridge and lacks the model’s other reinvestment and borrowing treatment. Neither changes the model.

## Share-count disagreement

AMD’s Q3 earnings materials report 1,661 million Q3 diluted shares and an estimated 1,668 million for Q4, including expected acquisition shares. AMD explicitly says the Q4 estimate is not affected by customer warrants. This supports the model’s 1,665.087251 million valuation-date proxy.

Two outside alternatives were tested:

- MCH’s **1.63 billion** count is already below AMD’s reported diluted count. Substituting it would raise the weighted value by **$4.00**, but primary evidence rejects it.
- Aardvark’s **1.74 billion** FY2027 assumption includes 60 million assumed weighted warrant shares. Substituting it would reduce the weighted value by **$7.99**. Future vesting is possible, but no warrant shares had vested at September 26 and milestones remain uncertain. The run’s fixed-share policy therefore remains unchanged; warrant economics stay in revenue and operating assumptions.

## New and previously weighed topics

### NVIDIA leadership transition

NVIDIA’s November 12 Form 8-K confirms that its board accepted Jen-Hsun Huang’s immediate resignation and appointed CFO Colette Kress interim CEO while searching for a permanent successor. This event was absent from the Weigh outside-topic table.

The filing establishes succession uncertainty but no product delay, customer loss, capital constraint or changed roadmap. It therefore conditions O1, O2 and O4 but does not support a probability change. Any estimate of AMD’s benefit would currently be judgment rather than sourced evidence.

### Intel server supply

Intel’s Q3 10-Q confirms that data-center CPU demand exceeded available supply and that substrate, memory and other constraints are expected to persist into 2027. It also reports strong demand, capacity expansion and higher premium-product ASPs.

This supports AMD’s near-term EPYC opportunity in O1 and O2, but does not settle the accelerator-platform distinction separating those outcomes. It was under-emphasized in the prior outside-topic table, but the model already includes EPYC share gains and AMD’s server-doubling target, so its incremental effect is zero.

### Existing topics

Outside research otherwise concentrated on topics already weighed:

- Greater-than-80% 2027 growth and secured supply.
- HBM, packaging and rack-integration constraints.
- Customer warrants and potential dilution.
- Working-capital conversion and ecosystem financing.
- Custom accelerators, CUDA and multi-vendor customer strategies.
- PC weakness.
- Taalas and World Labs integration.
- China controls and data-center regulation.

No omitted business mechanism was found.

## Source register

All sources below were retrieved November 15, 2026, approximately 03:02–03:10 CST.

| Publisher and document | Precise locator |
|---|---|
| [AMD, Q3 2026 Form 10-Q](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm) | Financial statements; Notes 5, 8–14; MD&A liquidity and operating activities |
| [AMD, Q3 2026 earnings release and slides](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000188/attachments/AMD_Q3_2026_Earnings_Slides_FINAL.pdf) | pp. 1, 10–13 and 24, including Share Count Overview |
| [AMD, Q3 2026 earnings-call transcript](https://newsroom.amd.com/documents/2026/11/84f4476b-f064-4f0f-957c-fe484853e178.pdf) | Prepared remarks pp. 5–9; 2027 outlook and Q4 share guidance |
| [Simply Wall St, AMD future estimates](https://simplywall.st/stocks/us/semiconductors/nasdaq-amd/advanced-micro-devices/future) | “Earnings and Revenue Growth Forecasts” table |
| [Simply Wall St, data-source methodology](https://support.simplywall.st/hc/en-us/articles/8908651462543-Where-do-you-source-financial-data) | “How is the future consensus estimate data collected?” |
| [Morningstar, “AMD Earnings: Strong Data Center Outlook Points to Upside for Stock”](https://global.morningstar.com/en-gb/stocks/amd-earnings-strong-data-center-outlook-points-upside-stock) | Key metrics and “What We Thought,” Nov. 4, 2026 |
| [S&P Global/Visible Alpha, “Data center strength powers AMD’s revenue in Q3”](https://www.spglobal.com/market-intelligence/en/news-insights/research/2026/10/data-center-strength-powers-amd-revenue-in-q3) | “Data center revenue expected to ramp further” |
| [FSM/iFAST, “AMD 3Q26: The Bar is Set High”](https://fsm.global/sg/article/rcms405900/amd-3q26-the-bar-is-set-high-maintain-neutral) | Earnings summary, management guidance and valuation |
| [MCH Analysis, AMD research](https://www.mchanalysis.com/research/amd-research-2026.html) | “DCF—line items,” “Assumption Register” and model appendix |
| [Aardvark Labs, AMD Q3 2026 recap](https://research.aardvarklabs.co/research/amd/earnings/2026-q3/amd-2026-q3-recap) | FY2027 framework and valuation impact |
| [Fair Price Index, AMD November 2026 report](https://www.fairpriceindex.com/stock/AMD/reports/2026-11-09) | “Why the model stops at $309.84” and model-method statement |
| [MarketFairValue, AMD fair value](https://marketfairvalue.com/stocks/amd-fair-value/) | “How Is AMD Fair Value Calculated?” and ten-year cash-flow table |
| [Trefis, AMD valuation](https://www.trefis.com/data/valuation/AMD) | Model type, discount rate and terminal-growth fields |
| [NVIDIA, November 12, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000082/nvda-20261111.htm) | Item 5.02 |
| [Intel, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm) | MD&A, “Market Trends” and “Industry Supply Constraints,” p. 31 |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | S&P Global consensus, a data aggregator, rebases to period-1/2 revenue of $93.034bn/$129.266bn versus O2’s $85.989bn/$100.550bn. AMD’s >80% 2027 statement supports the period-1 direction, but no primary quantitative 2028 path supports the period-2 estimate. Recommend retaining the outcome-specific path. | Partly confirmed | No | Two-period-only estimate with P3 restored: O2 **+$2.81**; weighted **+$1.21**; O1/O3/O4/O5 $0. |
| C2 | Outside discrepancy | Rebased S&P consensus net income of $24.643bn/$37.567bn exceeds O2 by $7.719bn/$16.282bn. Revenue scale explains only $1.387bn/$6.079bn; the provider does not disclose enough AMD-specific accounting detail to allocate the remaining basis and margin difference. | Unresolved | No | O1/O3/O4/O5 $0; O2 and weighted effect indeterminate because the accounting-basis and margin effects cannot be separated. |
| C3 | Outside discrepancy | MCH Analysis, a blog model dated Nov. 14, uses $37.5bn TTM revenue and a $41bn FY+1 path. AMD’s filings establish $45.436bn TTM revenue and approximately $52.166bn FY2026 revenue at guidance midpoint. Recommend rejecting the stale base. | Rejected | No | O1–O5 and weighted **$0**; the model already uses current primary figures. |
| C4 | Outside discrepancy | MCH uses 1.63bn shares. AMD reports 1.661bn Q3 diluted shares and estimates 1.668bn for Q4. Recommend retaining 1,665.087251m. | Rejected | No | Denominator-only estimate if adopted: O1 +$7.09; O2 +$3.56; O3 +$1.72; O4 +$0.57; O5 +$0.09; weighted **+$4.00**. |
| C5 | Outside discrepancy | Aardvark Labs, a practitioner blog, assumes 1.74bn FY2027 shares including 60m weighted customer-warrant shares. AMD says Q4 shares will not be affected by warrants; future vesting remains conditional. Recommend retaining the policy share count. | Unresolved | No | Denominator-only estimate: O1 −$14.17; O2 −$7.12; O3 −$3.44; O4 −$1.15; O5 −$0.17; weighted **−$7.99**. |
| C6 | Outside discrepancy | Morningstar, professional analyst research, reports $570 fair value but supplies no current discount rate, horizon, share count or terminal schedule in the accessible AMD note. Recommend treating it as an unreconciled coverage gap. | Unresolved | No | O1–O5 and weighted effect cannot be computed because the current valuation inputs are unavailable. |
| C7 | Outside discrepancy | MCH’s disclosed $244 exit-multiple DCF and $134 Gordon cross-check use five-year FCFF, 10% WACC, 1.63bn shares and a stale revenue base. Recommend using it only as a convention diagnostic. | Rejected | No | Full O1–O5 and weighted effect cannot be computed on the owner-cash basis; isolated rate and share effects appear in the Bridge table. |
| C8 | Outside discrepancy | FPI, an automated composite, reports $309.84 using 50% DCF, 30% peer valuation and 20% consensus. Component assumptions and values are not disclosed. | Unresolved | No | O1–O5 and weighted effect not computable because the three valuation legs cannot be separated. |
| C9 | Outside discrepancy | MarketFairValue, an automated model, reports a $98.75 DCF using 25% annual FCF growth, an 18.3% discount rate, 2.5% terminal growth and a 15% haircut. It provides no operating or reinvestment bridge. | Rejected | No | Full effect indeterminate; isolated rate, terminal-growth and haircut effects appear below. |

## Consensus

USD billions except EPS. Consensus EPS is derived using 1,665.087251 million shares. O5 contributes zero revenue and net income to the weighted operating-statement diagnostic because it uses an event/recovery valuation.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending Nov. 15, 2027 | S&P consensus, rebased | **93.034** | **24.643** | **$14.80** |
| P1 ending Nov. 15, 2027 | Probability-weighted model | 85.676 | 16.355 | $9.82 |
| P1 ending Nov. 15, 2027 | O2 Co-designed supplier | 85.989 | 16.924 | $10.16 |
| P2 ending Nov. 15, 2028 | S&P consensus, rebased | **129.266** | **37.567** | **$22.56** |
| P2 ending Nov. 15, 2028 | Probability-weighted model | 102.973 | 21.716 | $13.04 |
| P2 ending Nov. 15, 2028 | O2 Co-designed supplier | 100.550 | 21.285 | $12.78 |

## Gaps

Consensus minus O2, USD billions.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | **7.719** | Not computable; consensus reconciliation unavailable and share-count basis is $0 after rebasing | **1.387** | Not separately computable; basis plus margin remainder is **6.332** |
| P2 | **16.282** | Not computable; consensus reconciliation unavailable and share-count basis is $0 after rebasing | **6.079** | Not separately computable; basis plus margin remainder is **10.203** |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| >80% FY2027 growth and secured supply | O1–O3; failure supports O4 | Already weighed. AMD guidance, Q3 call and supply-chain commitments. | Raises near-term revenue paths, but does not determine platform durability or owner-cash conversion. |
| Consensus 2028 revenue and margin acceleration | O1/O2 | **Under-argued outside claim.** No primary quantitative 2028 company forecast. | Would raise O1/O2 early cash flows; not adopted without primary support. |
| Working-capital and ecosystem-financing burden | O3/O5 | Already weighed. AMD filing and FSM both identify inventory, receivables, commitments and weak Q3 FCF. | Higher O3/O5 probability only if collections, assignments, guarantees or partner credit deteriorate. |
| Customer-warrant dilution | O1–O3 | Already weighed. Up to 320m shares; none vested at the balance-sheet date; Q4 unaffected. | Future vesting would reduce per-share value; timing and quantity remain conditional. |
| HBM, packaging and rack integration | O1–O4 | Already weighed. AMD and outside research identify constraints and cost sharing. | Limits upside or compresses margins if supply cannot scale or costs cannot be passed through. |
| Custom accelerators and multi-vendor allocation | O2/O4; contrary to O1 | Already weighed through OpenAI, Meta, Anthropic and Alphabet primary disclosures. | More internal-silicon allocation reduces follow-on AMD demand. |
| Intel server CPU supply constraints | O1/O2 | **Under-emphasized.** Intel Q3 10-Q confirms demand exceeded supply and constraints may persist through 2027. | Supports EPYC share gains, but adds no separate accelerator-platform mechanism or probability change. |
| NVIDIA CEO transition | O1/O2/O4 | **Missing/new.** NVIDIA Nov. 12 8-K confirms Huang’s resignation and an interim CEO, but no operating impairment. | Would favor O1/O2 only if roadmap, customer or ecosystem disruption becomes observable; current effect indeterminate. |
| PC market contraction | All IDs | Already weighed. AMD and Intel expect 2027 weakness. | Reduces Client revenue across outcomes; does not create a distinct outcome. |
| Taalas and World Labs | O1–O4 | Already weighed; acquired revenue and cash returns remain undisclosed. | Successful integration supports platform execution; weak returns deepen O3 or create O4 impairments. |
| China controls and AI regulation | All IDs | Already weighed as cross-cutting conditions. | Changes geography, cost and accessible demand within each outcome; no standalone outcome. |

## Bridge

Effects are diagnostics from the unchanged $185.68 weighted value and are not applied.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar $570 fair value | None | — | Current rate, horizon, share count, terminal return and cash-flow schedule unavailable. |
| MCH $244 exit-multiple DCF / $134 Gordon | `r` 9.56% → 10.00% | **−$11.37**; diagnostic value $174.31 | Five-year 30× FCFF terminal cannot be mapped to equity owner cash without inventing a terminal cash-flow definition. |
| MCH | Shares 1,665.087m → 1,630m | **+$4.00**; diagnostic value $189.68 | MCH’s stale operating forecast remains unchanged in this isolated bridge. |
| Trefis $257.40 FCFF DCF | Rate 9.56% → 9.50% | **+$1.66**; diagnostic value $187.35 | Remaining FCFF/WACC and financing conventions do not align with the required equity owner-cash model. |
| Trefis | Terminal growth of every operating outcome → 3.00% | **+$8.46**; diagnostic value $194.15 | Trefis does not disclose a compatible terminal reinvestment or owner-cash bridge. |
| FPI $309.84 composite | None | — | 50% DCF, 30% relative and 20% consensus components cannot be separated or reproduced. |
| MarketFairValue $98.75 DCF | Rate 9.56% → 18.30% | **−$107.11**; diagnostic value $78.57 | Its 25% annual FCF growth lacks segment, margin and reinvestment drivers. |
| MarketFairValue | Terminal growth of every outcome → 2.50% | **+$0.72**; diagnostic value $186.40 | Only O3 changes materially; this does not reproduce the outside FCF path. |
| MarketFairValue | Apply 15% valuation haircut | **−$27.85**; diagnostic value $157.83 | A safety haircut is not a cash-flow convention and therefore is not part of fair value under this run. |
| Aardvark FY2027 framework | Shares 1,665.087m → 1,740m | **−$7.99**; diagnostic value $177.69 | Assumed 60m weighted warrant shares are not supported by vested shares or disclosed vesting timing. |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Open platform | 30% | **$329.14** |
| O2 | Co-designed supplier | 43% | **$165.45** |
| O3 | Subsidized scale | 17% | **$79.91** |
| O4 | Platform displacement | 8% | **$26.67** |
| O5 | Funding rupture | 2% | **$4.05** |
|  | **Probability-weighted value** | **100%** | **$185.68** |

## Change log

No outside discrepancy was adopted.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| None | O1–O5 | Unchanged | Unchanged; weighted value remains **$185.68** |