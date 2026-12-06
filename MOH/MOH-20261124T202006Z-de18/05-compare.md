# Molina Healthcare, Inc. — compare stage

**Valuation date:** November 24, 2026.  
**Units:** USD millions except EPS and per-share values.  
**Starting valuation:** the refute-stage probability-weighted value of **$187.76 per share**.

## Conclusion

Outside estimates point to stronger near-term net margins than the model’s most likely outcome, but primary evidence does not establish that those margins will be earned. Period-one consensus revenue is almost identical to O1 revenue; virtually all of consensus’s $103 million net-income advantage is a margin assumption. Management’s supporting $9.50 adjusted-EPS “building blocks” were explicitly described as a starting point rather than guidance.

No outside discrepancy is adopted. The six outcomes, probabilities, sensitivities and probability-weighted value remain unchanged.

The calculations are reproducible in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/MOH/MOH-20261124T202006Z-de18/workings/05-compare-consensus.ps1).

## Source-quality ranking

1. **Primary filings and regulators:** Molina’s SEC filings, furnished releases and CMS rules. These decide reported facts and whether an outside thesis has evidentiary support.
2. **Signed institutional research:** Morningstar’s analyst work. This supplies a reasoned outside view, although the accessible Molina report does not disclose its detailed cash flows, discount rate or valuation bridge.
3. **Aggregated sell-side consensus:** S&P Global analyst submissions presented by Simply Wall St and StockAnalysis. Useful for identifying the market’s forecast, but not evidence that the forecast will occur.
4. **Individual sell-side estimates relayed by aggregators:** Bernstein, Mizuho, Wells Fargo, JPMorgan, Deutsche Bank and Zacks estimates. Their accessible summaries generally omit full valuation workings.
5. **Automated valuation and data sites:** Faircurve, Stocklytics, GoodMoat, QDD and similar services. Their methods are partially disclosed but often use market multiples, consolidated cash, historical free cash flow or stale earnings inputs inappropriate for Molina’s regulated-insurer economics.
6. **Blogs, videos and AI summaries:** treated only as leads and not used to settle a finding.

## Consensus alignment

The current consensus series uses Simply Wall St’s S&P Global analyst submissions, updated November 23, 2026. It reports GAAP “earnings” of $161 million, $504 million and $678 million for FY2026–FY2028; its FY2025 $472 million figure matches Molina’s reported GAAP net income. It reports revenue of $44.742 billion, $47.629 billion and $50.939 billion. Fifteen to sixteen analysts contributed. [Simply Wall St, “Molina Healthcare Future Growth,” forecast table and data-source section, updated November 23, 2026; retrieved November 24, 2026](https://simplywall.st/stocks/us/healthcare/nyse-moh/molina-healthcare/future)

Those revenue forecasts are directionally cross-checked by QDD’s $47.283 billion and $50.670 billion FY2027–FY2028 estimates and StockAnalysis’s $47.63 billion FY2027 estimate. The small provider difference does not explain the income disagreement. [QDD, consensus table, retrieved November 24, 2026](https://www.qddresearch.com/us/moh/); [StockAnalysis, financial forecast, updated November 24, 2026](https://stockanalysis.com/stocks/moh/forecast/)

The conversion is:

- Period 1: `37/365 × FY2026 + 328/365 × FY2027`.
- Period 2: `37/365 × FY2027 + 328/365 × FY2028`.
- EPS is recomputed as GAAP net income divided by the run’s constant 52.5 million shares.
- Published adjusted-EPS estimates are not used. This avoids mixing consensus adjusted EPS with the model’s GAAP net income.

Consensus is compared with both the unconditional probability-weighted model and O1 Rate Reset, the 0.40 most likely outcome. O6 contributes zero revenue and earnings to the unconditional probability-weighted series.

### Net-income gap

Period-one consensus revenue is only $64 million below O1, but consensus net income is $103 million higher. At displayed precision:

- Basis is zero because both series use GAAP net income to common and EPS is rebased to the same share count.
- Scale is the revenue difference multiplied by O1’s net margin.
- Margin is the residual and therefore includes differences in MCR, G&A, investment income, interest and tax.

The period-one discrepancy is consequently almost entirely a margin forecast: consensus implies a 0.99% net margin versus O1’s 0.77%. Period two implies approximately 1.31% versus O1’s 1.25%.

Management’s preliminary 2027 adjusted-EPS building blocks exceed $9.50 and its preliminary premium outlook was at least $45 billion, but management subsequently emphasized that the earnings bridge was a starting point, not formal guidance. The bridge assumes realization of embedded earnings, Marketplace breakeven and no deterioration in legacy MCR. [Molina UBS conference transcript, November 9, 2026, retrieved November 24, 2026](https://stockanalysis.com/stocks/moh/transcripts/796809-ubs-global-healthcare-conference/)

Primary reported evidence does not yet establish that margin:

- Q3 consolidated and Medicaid MCRs were 92.9% and 93.0%.
- Nine-month Medicaid MCR was 92.6%, 140 basis points worse year over year.
- Management described trend as plateauing but still elevated.
- The 2027 building blocks remain prospective rather than reported performance. [Molina/SEC, Q3 2026 earnings release, pp. 1–3, furnished October 21, 2026; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000042/moh3q26_er.htm)

The consensus margin discrepancy is therefore rejected. It remains uncertainty already divided among O1, O3, O4 and O5 rather than a reason to alter O1.

## Other outside disagreements

### Morningstar moat and fair value

Morningstar assigned Molina a narrow moat and a $262 fair-value estimate, with very high uncertainty. The $262 figure predates the valuation date and remains quoted by current secondary services, while the accessible November 5 analyst note does not expose its discount rate, detailed cash flows or terminal assumptions. [Morningstar, “7 New 5-Star Stocks This Week,” Molina section; retrieved November 24, 2026](https://www.morningstar.com/stocks/7-new-5-star-stocks-this-week); [Morningstar analyst note dated November 5, 2026](https://finance.yahoo.com/research/reports/MS_0P000003ON_AnalystReport_1793838007000/)

The narrow-moat conclusion conflicts with the refute finding that no barrier supports `R>r`:

- State Medicaid contracts normally last three to five years and are competitively rebid or terminable.
- Dual contracts normally last one to three years.
- CMS says D-SNPs without an affiliated Medicaid MCO are unaffected by §422.514(h)’s enrollment limitation. [Molina Q2 2026 Form 10-Q, p. 6](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000039/moh-20260630.htm); [CMS §422.514(h) FAQ, Questions 4, 7 and 14](https://www.cms.gov/files/document/cy-2027-updates-514h-faqs-4-13-2026-clean.pdf)

Morningstar’s accessible material does not identify a different present barrier that overcomes this evidence. The moat disagreement is rejected.

### Sell-side targets

Nineteen analysts’ November 24 targets ranged from $163 to $266, with a $219.53 average. Recent individual targets included Bernstein $266, Mizuho $255, Wells Fargo $220, JPMorgan $225 and Deutsche Bank $163. [StockAnalysis, “Latest Forecasts,” updated November 24, 2026](https://stockanalysis.com/stocks/moh/forecast/)

These are one-year price targets, not probability-weighted intrinsic values. The accessible entries do not disclose cash-flow basis, discount rate, terminal return, regulated-capital treatment or share count. The range is not imported into the valuation.

### Cash and debt presentation

QDD presents $8.579 billion of consolidated cash and investments against approximately $3.950 billion of debt, producing negative net debt of $4.629 billion. That treatment would materially overstate distributable assets if used in equity valuation. [QDD, balance-sheet summary, retrieved November 24, 2026](https://www.qddresearch.com/us/moh/)

Molina’s filing establishes that:

- Only $608 million was held at the parent.
- Regulated subsidiaries required approximately $3.0 billion of statutory capital.
- Only approximately $170 million could be distributed without prior regulatory approval.
- Subsidiary investments support short-term obligations, liquidity and regulatory capital. [Molina Q3 2026 Form 10-Q, pp. 30–33](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm)

The outside negative-net-debt presentation is therefore rejected. Refute’s $311 million excess-asset allowance and R1 operating-capital correction remain.

The outside legal share count of approximately 52.2 million is not a contradiction. That is the October 16 legal count; the model adds approximately 0.3 million of treasury-stock dilution to reach 52.5 million. Consensus EPS has been rebased to that model count.

### Political upside after the election

Morningstar and other outside commentators argued that Democratic control of Congress could encourage delays or flexibility in Medicaid work requirements, provider-tax restrictions and ACA changes. That is a relevant possibility but not a missing outcome.

The governing requirements remain in force, and CMS’s November hold-harmless measure is temporary. No enacted post-election change was found by the valuation cutoff. O3 already represents material statutory contraction, while O1 allows slower attrition and administrative relief. The political development therefore conditions those outcomes without requiring another outcome or probability change. [CMS, community-engagement interim final rule](https://www.cms.gov/newsroom/fact-sheets/medicaid-community-engagement-requirement-certain-individuals-interim-final-rule-comment-period-cms); [CMS, November 13, 2026 hold-harmless announcement](https://www.cms.gov/newsroom/press-releases/cms-announces-hold-harmless-period-strengthen-medicaid-work-requirement-systems-and-improve-beneficiary)

## Outside-method bridges

The bridges below are diagnostics only.

GoodMoat disclosed an $104.48 composite value using an 8% discount rate, a five-year projection, FY2025 EPS of $8.92 and three valuation methods. Moving only the run’s discount rate from 9.32% to 8.00% raises its probability-weighted value to $242.28. Shortening the explicit period to five years, terminating on period-five margins and retaining the run’s cash-flow and terminal-reinvestment rules, reduces that diagnostic to $214.84. GoodMoat’s remaining difference arises from its historical EPS, negative-growth and multi-model conventions and cannot be reproduced from its disclosed page. [GoodMoat, “MOH Fair Value Estimate,” refreshed October 1, 2026; retrieved November 24, 2026](https://goodmoat.com/tools/fair-value/moh)

Faircurve’s $207.31 value uses next-year EV/EBITDA, comparable-company inputs and 2,000 simulations. Its selected multiple and simulation inputs are not disclosed, and its value partly follows the stock’s own multiple. It cannot be bridged without importing market price into the valuation. [Faircurve, November 7, 2026 valuation](https://faircurve.io/research/MOH)

Stocklytics’ $382.01 value averages a ten-year DCF with an earnings value using next-12-month EPS times 24.8. The DCF discount rate, cash-flow series and exact next-12-month EPS are not disclosed. [Stocklytics, “MOH Fair Value & DCF,” retrieved November 24, 2026](https://stocklytics.com/stocks/moh/fair-value)

Nambase appropriately publishes no DCF result for Molina because its general methodology rejects reported-FCF DCFs for insurers. That supports the need to model operating policyholder assets and liabilities, but supplies no alternative fair value. [Nambase, Molina page and DCF methodology, retrieved November 24, 2026](https://www.nambase.com/stock/MOH)

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | S&P Global consensus via Simply Wall St, quality tier 3, has P1 GAAP net income $103.22m above O1 despite almost identical revenue; current MCR evidence and management’s “not guidance” qualification do not establish the higher margin. | Rejected | $0.00 |
| C2 | Outside discrepancy | Morningstar institutional research, quality tier 2, assigns a narrow moat and $262 fair value, but accessible research does not identify a durable barrier that overcomes finite contracts, competitive rebids and CMS’s nonexclusive rule. | Rejected | $0.00 |
| C3 | Outside discrepancy | QDD data aggregation, quality tier 4, presents negative net debt of $4.629bn by netting consolidated cash; Molina’s filing shows most subsidiary assets are operating or distribution-restricted. | Rejected | $0.00 |
| C4 | Outside discrepancy | Sell-side targets relayed by StockAnalysis, quality tier 4 because the underlying methods are unavailable, range from $163 to $266 and use a one-year price horizon rather than the run’s intrinsic-value conventions. | Rejected | $0.00 |
| C5 | Outside discrepancy | Morningstar’s post-election policy thesis, quality tier 2, argues for managed-care relief; no enacted change displaced the existing CMS requirements, and this possibility already conditions O1 and O3. | Rejected | $0.00 |
| C6 | Outside discrepancy | Faircurve, Stocklytics and GoodMoat automated valuations, quality tier 5, range from $104.48 to $382.01 using market multiples, historical EPS or generic FCF conventions that do not resolve Molina’s regulated operating capital. | Rejected | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending Nov. 24, 2027 | Outside GAAP consensus, rebased | $47,336.35 | $469.23 | $8.94 |
| P1 ending Nov. 24, 2027 | Probability-weighted model | $44,822.72 | $196.02 | $3.73 |
| P1 ending Nov. 24, 2027 | O1 Rate Reset, most likely | $47,399.99 | $366.01 | $6.97 |
| P2 ending Nov. 24, 2028 | Outside GAAP consensus, rebased | $50,603.47 | $660.36 | $12.58 |
| P2 ending Nov. 24, 2028 | Probability-weighted model | $46,176.69 | $316.22 | $6.02 |
| P2 ending Nov. 24, 2028 | O1 Rate Reset, most likely | $49,981.68 | $623.54 | $11.88 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1: consensus minus O1 | $103.22 | $0.00; both GAAP and same share count | $(0.49) | $103.71 |
| P2: consensus minus O1 | $36.82 | $0.00; both GAAP and same share count | $7.76 | $29.06 |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| GoodMoat, $104.48 composite | Discount rate 9.32% → 8.00%; ten-year run value $187.76 → $242.28 | +$54.52 | — |
| GoodMoat, $104.48 composite | Explicit horizon 10 years → 5 years after moving to 8%; $242.28 → $214.84 | $(27.44) | — |
| GoodMoat, $104.48 composite | Replace scenario owner cash flow with its historical-EPS/composite conventions | — | Starting cash flow, terminal convention and individual component weights |
| Faircurve, $207.31 | Replace owner-cash-flow DCF with simulated forward EV/EBITDA | — | Selected multiple and 2,000 simulation inputs |
| Stocklytics, $382.01 | Blend 50% ten-year DCF and 50% NTM EPS × 24.8 | — | DCF rate/cash flows and exact NTM EPS |
| Morningstar, $262.00 | Move toward Morningstar’s analyst DCF | — | Discount rate, explicit forecasts, terminal return and detailed moat life |
| Nambase | No fair value published for insurers | $0.00 | Its generic reported-FCF method deliberately does not value Molina |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| None — no outcome changed | — | — | — | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Rate Reset | 0.40 | $263.73 |
| O2 | Dual Flywheel | 0.15 | $352.77 |
| O3 | Policy Retreat | 0.15 | $88.70 |
| O4 | Contract Erosion | 0.10 | $160.46 |
| O5 | Cost Trap | 0.15 | $0.00 |
| O6 | Capital Break | 0.05 | $0.00 |
| **Probability-weighted finding** | **All outcomes** | **1.00** | **$187.76** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| None — no discrepancy adopted | — | — | — |