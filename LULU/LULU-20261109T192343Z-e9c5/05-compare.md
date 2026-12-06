# LULU compare stage

**Valuation date:** November 9, 2026  
**Evidence cutoff:** November 9, 2026, 14:52 CST  
**Units:** USD millions except per-share figures  
**Model compared:** refute-corrected $124.6206 probability-weighted scenario value.

## Conclusion

Outside research does not support a valuation, outcome, or probability change.

- The earlier litigation/regulation review was incomplete: it omitted the October 2026 resolution of Texas’s PFAS investigation. The primary agreement found no PFAS in the reviewed products or materials, requires three years of continued supplier testing and enforcement, and identifies only two missing vendor acknowledgments that were subsequently signed. No financial penalty was imposed. This is applied as finding **C1**, with no modeled cash-flow effect.
- Rebased consensus is more profitable than the probability-weighted model in P1–P2, but P1 net income is essentially the same as O2 while P2 net income is $73.1 million below O2. Consensus supplies no segment, reinvestment, owner-cash, or terminal schedule and therefore cannot replace an outcome.
- Morningstar’s $255 fair value assumes a narrow brand moat and eventual operating margins of at least 20%. That mechanism maps to O1 Product Renewal; it is not evidence that O1 is more probable. Current primary evidence still shows declining comparable demand, markdown pressure, limited exclusive product IP, and readily imitated products.
- Bearish sell-side commentary about domestic saturation, deep-rooted problems, and third-party market-share loss maps to O3 Managed Retreat. The reported operating weakness is confirmed, but the saturation threshold and market-share methodology cannot be verified in primary sources.
- The ordered partition remains mutually exclusive and exhaustive. Probabilities remain 30%/42%/26%/2%, and values remain $181.21/$130.37/$59.64/$0.

All calculations are reproduced in [05-compare-consensus.ps1](/C:/Users/Dylan/projects/company-reports/LULU/LULU-20261109T192343Z-e9c5/workings/05-compare-consensus.ps1:1).

## Primary-source correction: Texas PFAS matter

The earlier report’s litigation and regulation coverage was incomplete.

The Texas Assurance of Voluntary Compliance records that:

- Texas alleged that LULU had not retained signed Restricted Substances List acknowledgments from two vendors for one edition; the acknowledgments were subsequently signed.
- After reviewing LULU’s documents, the state did not identify PFAS in LULU products or materials.
- LULU must continue obtaining independent laboratory reports or accepted third-party certifications, monitor expiration, and use commercially reasonable contractual remedies.
- The assurance ends three years after entry, releases the investigated Texas claims, and requires each party to bear its own costs. [Texas Attorney General, *Assurance of Voluntary Compliance*, ¶¶24–36 and 48, pp. 3–8](https://www.texasattorneygeneral.gov/sites/default/files/images/press/Lulu%20AVC.pdf).
- LULU separately stated that the agreement carried no financial penalty and did not change its products or practices. [lululemon, “Reaffirms Product Safety Standards,” agreement summary](https://corporate.lululemon.com/newsroom/our-stories/2026/lululemon-reaffirms-product-safety-standards).

**Treatment:** sourced fact and applied topic correction. No penalty or incremental compliance expenditure is disclosed, so no new model amount can be established. The modeled effect is $0; that is not a claim that administrative compliance costs are literally zero.

The agreement creates no moat: the requirements are ordinary supplier-compliance practices available to competitors. It reduces this particular regulatory uncertainty but does not establish higher price, retained demand, or a barrier to entry.

## Outside-source quality and alignment

| Source | Quality | Date alignment and use |
|---|---|---|
| SEC filings, company releases, Texas AVC | Primary—highest weight | Used to resolve reported figures, guidance, legal status, and operating evidence. |
| Morningstar | Independent analyst research—high-quality secondary | October 9, 2026 fair value and operating thesis are current, but the detailed current DCF is inaccessible. Its public methodology uses FCFF, WACC, an explicit stage, moat-dependent fade, and perpetuity—not this run’s equity owner-cash convention. |
| Wells Fargo, Guggenheim and other sell-side work | Sell-side, but only secondary summaries were accessible | Original reports and complete models were inaccessible, a coverage gap. Their qualitative topics were checked against filings. Price targets were excluded. |
| QDD Research and Yahoo Finance | Data aggregators | Used only for consensus. QDD does not disclose the estimate normalization or underlying share-count path; Yahoo supplies the direct Q4 estimate. |
| MiniValuator | Automated/blog model—low quality | Its disclosed conventions allow partial diagnostics, but it uses trailing FCF per share, a five-year horizon and an unspecified exit-multiple metric. Its company description also contains stale Studio and 2022 store information. |

Morningstar’s current public article assigns a $255 fair value, a narrow moat, and expects sales recovery and operating margins of 20% or better through products and global expansion. [Morningstar, “Consumer Cyclicals: Amid Uncertainty, Product Innovation and Marketing Are a Winning Formula,” October 9, 2026, Lululemon subsection](https://www.morningstar.com/stocks/consumer-cyclicals-amid-uncertainty-product-innovation-marketing-are-winning-formula). Morningstar’s general methodology explicitly extends the fade period for moat businesses and values FCFF using WACC. [Morningstar Equity Analyst Report, “Research Methodology for Valuing Companies,” pp. 20–21](https://invest.firstrade.com/ms/equity_reports/sr/2025/0P00009C0X_20250612_RT.pdf).

That differs from this model in three material ways:

1. The current Morningstar thesis effectively follows an O1-like recovery. In this run, O1 reaches a 20.82% operating margin only by P10; O2 reaches 16.59%, and O3 reaches 6.46%.
2. Morningstar treats brand as a narrow structural moat. Research classified LULU’s brand benefit as outcome-dependent because the filing acknowledges limited exclusive product IP and the ability of competitors to offer similar products. [SEC, fiscal-2025 Form 10-K, Competition and intellectual-property risk factors, pp. 9 and 18–20](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).
3. The current Morningstar discount rate, stage lengths, terminal RONC, investment rate and share count are not publicly available. Its fair value cannot be reproduced or safely bridged by reverse engineering.

## Consensus construction

QDD’s annual estimates, relabeled to LULU fiscal years, are:

| Fiscal year | Ending | Revenue | EPS | Net income on 110.731025m shares |
|---|---|---:|---:|---:|
| FY2026 | January 2027 | $10,462 | $9.58 | $1,060.803 |
| FY2027 | January 2028 | 10,365 | 8.54 | 945.643 |
| FY2028 | January 2029 | 10,666 | 9.42 | 1,043.086 |

These are aggregator estimates, not facts. [QDD Research, “Consensus estimates and implied multiples” and “Estimate revisions,” 2027–2029 rows](https://www.qddresearch.com/us/lulu/). The FY2026 revenue and EPS estimates fall within management’s $10.350–$10.500 billion and $9.48–$9.73 guidance ranges, but management gave no FY2027–FY2028 targets. [lululemon, Q2 2026 earnings release, “2026 Outlook”](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000126/lulu-20260802xex991.htm).

The direct fiscal-Q4 consensus is $3.260 billion revenue and $4.04 EPS. [Yahoo Finance, LULU Analysis, next-quarter Revenue and Earnings Estimates](https://finance.yahoo.com/quote/LULU/analysis/). On the run’s share count, that EPS equals $447.353 million of net income. Using the direct quarter avoids carrying the $0.86 tariff-refund benefit recognized before the valuation date into future cash flows.

Future annual estimates were distributed using fiscal-2025 reported seasonality:

| Quarter | Revenue weight | Net-income weight |
|---|---:|---:|
| Q1 | 21.3523% | 19.9199% |
| Q2 | 22.7444% | 23.4871% |
| Q3 | 23.1110% | 19.4300% |
| Q4 | 32.7923% | 37.1630% |

The inputs were Q1–Q4 revenue of $2,370.660/$2,525.219/$2,565.920/$3,640.801 million and net income of $314.572/$370.905/$306.835/$586.871 million. [SEC, fiscal-Q2 2026 Form 10-Q, comparative statements, p. 4](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm); [SEC, fiscal-Q3 2025 Form 10-Q, statements and EPS note, pp. 4 and 14](https://www.sec.gov/Archives/edgar/data/1397187/000139718725000055/lulu-20251102.htm); [SEC, fiscal-2025 Form 10-K, Statements of Operations, p. 45](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm).

The temporal rebasing is:

\[
P1=\frac{84}{91}Q4_{FY26}+Q1_{FY27}+Q2_{FY27}+Q3_{FY27}+\frac7{91}Q4_{FY27}
\]

\[
P2=\frac{84}{91}Q4_{FY27}+Q1_{FY28}+Q2_{FY28}+Q3_{FY28}+\frac7{91}Q4_{FY28}
\]

Every EPS row below is net income divided by the model’s constant 110.731025 million diluted shares.

## Net-income gap attribution

The gap is defined as **consensus minus O2**, the highest-probability outcome.

The basis adjustment is the income on cash and investments that consensus GAAP earnings would ordinarily include but the DCF removes because excess assets are separately valued. Fiscal-Q2 reported $13.698 million of other income, including $4.1 million of tariff-refund interest. The normalized quarterly amount is therefore $9.598 million; annualized, $38.392 million pre-tax. [SEC, fiscal-Q2 2026 Form 10-Q, Statements of Operations and tariff-refund discussion, pp. 4 and 20](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm).

- P1 basis estimate: $38.392 × (1 − 30%) = **+$26.874 million**
- P2 basis estimate: $38.392 × (1 − 29.5%) = **+$27.066 million**

This is an estimate, not guidance. The consensus provider does not disclose its other-income normalization.

Scale is the revenue difference multiplied by O2’s modeled net margin: 9.7864% in P1 and 9.9423% in P2. Margin is the residual, so the three components add exactly to the gap.

P1’s $2.266 million net-income gap is not material. P2’s negative $73.132 million gap is primarily a margin discrepancy rather than scale.

## Outside fair-value diagnostics

MiniValuator’s October 22 model reports a $118.47 fair value using trailing FCF per share, a five-year projection, a 10% discount rate, 1.9% annual projected FCF growth, and an 8.26× exit multiple. [MiniValuator, “LULU base case valuation,” assumptions and methodology](https://minivaluator.com/dcf/LULU).

Only two isolated conventions can be reproduced:

- Changing `r` from 9.27% to 10%, leaving all operating schedules and the 3% perpetuity unchanged, reduces the weighted value by **$11.69 per share**.
- Moving the terminal date from P10 to P5 while retaining this model’s 3% perpetuity and P5 operating ratios increases the value by **$19.92 per share**. This is not MiniValuator’s complete method because its 8.26× exit metric is not identified.

Its 1.9% projected FCF growth is not a terminal-growth assumption and therefore cannot be substituted for this model’s `g`. Its trailing FCF basis also cannot be reconciled to the required owner-cash bridge without underlying statements.

## Partition and probability review

The new and outside topics do not require a fifth outcome:

1. O4 remains tested first for financial distress.
2. O1 captures durable product-led, full-price Americas renewal.
3. O2 is tested only after O1 fails and captures an international profit-engine substitution.
4. O3 remains every solvent residual.
5. PFAS compliance, tariffs, macro conditions, market-share changes and partnerships are assigned by their observable operating consequences.

The Texas agreement neither creates distress nor satisfies the renewal or pivot tests. Third-party market-share estimates and analyst saturation claims also do not create separate mechanisms. Thus every pair remains non-overlapping, and all futures remain covered.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | Earlier litigation/regulation coverage omitted the Texas PFAS investigation and October AVC. The filed agreement says two vendor acknowledgments were missing but later signed, Texas identified no PFAS, and existing testing/enforcement obligations continue for three years. LULU reports no financial penalty. **Quality: regulator/company primary evidence.** Add it as a resolved regulatory condition, not a moat or new outcome. | Confirmed | Yes | O1/O2/O3/O4 and weighted: **$0 modeled effect**. No penalty or incremental expenditure is disclosed; this is not a bound on administrative costs. |
| C2 | Outside discrepancy | QDD/Yahoo consensus re-bases to P1 revenue/net income of $10,236.8/$1,034.2m and P2 of $10,574.9/$1,009.7m. P1 net income is $2.3m above O2; P2 is $73.1m below O2. **Quality: aggregator.** Current-year estimates are within guidance, but future segment mix, owner cash, reinvestment and terminal assumptions are absent. | Partly confirmed | No | Cannot compute: annual revenue/EPS estimates do not define segment paths, owner cash, reinvestment, partition conditions or terminal economics. |
| C3 | Outside discrepancy | Morningstar assigns a narrow brand moat, $255 fair value, and eventual operating margins of at least 20%. **Quality: independent analyst research.** Brand premium is evidenced, but structural durability is not: current filings show declining comps, markdown pressure, limited exclusive IP and imitation risk. The thesis maps to O1 rather than proving O1’s probability. | Partly confirmed | No | Cannot compute: the current discount rate, stage lengths, terminal RONC, investment rate, share count and complete cash-flow schedule are inaccessible. |
| C4 | Outside discrepancy | Wells Fargo called the problems deep-rooted and requiring revenue rationalization and investment; Guggenheim cited a $3–$4bn U.S. saturation level; Reuters cited third-party share loss. **Quality: sell-side/media summaries; original models inaccessible.** Primary evidence confirms Americas revenue and comparable-sales deterioration but not the saturation threshold or third-party market-share denominator. [Wells Fargo summary](https://www.investing.com/news/stock-market-news/lululemon-stock-falls-as-wells-fargo-cuts-estimates-below-consensus-93CH-4803287); [Guggenheim summary](https://ca.investing.com/news/stock-market-news/guggenheim-reiterates-lululemon-stock-rating-amid-sales-concerns-93CH-4828985); [Reuters operating review](https://www.investing.com/news/stock-market-news/lululemon-cuts-annual-revenue-profit-forecast-4888492). | Partly confirmed | No | Cannot compute: no primary-source saturation level, market denominator, probability change or complete operating schedule is available. |
| C5 | Outside discrepancy | MiniValuator reports a $118.47 five-year FCF-based value using 10% discounting and an 8.26× exit multiple. **Quality: automated/blog model.** Its basis conflicts with owner cash, its exit metric and share count are undisclosed, and parts of its business description are stale. | Rejected | No | Isolated 10% rate diagnostic: O1 −$18.12; O2 −$12.70; O3 −$3.51; O4 $0; weighted −$11.69. Isolated five-year horizon diagnostic: O1 +$20.54; O2 +$10.43; O3 +$36.08; O4 $0; weighted +$19.92. Estimates; never combined. |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, ending 2027-11-09 | Rebased consensus | $10,236.762 | $1,034.189 | $9.340 |
| P1, ending 2027-11-09 | Probability-weighted model | 10,399.627 | 940.559 | 8.494 |
| P1, ending 2027-11-09 | O2 International Pivot | 10,544.487 | 1,031.923 | 9.319 |
| P2, ending 2028-11-09 | Rebased consensus | 10,574.888 | 1,009.659 | 9.118 |
| P2, ending 2028-11-09 | Probability-weighted model | 10,544.559 | 945.615 | 8.540 |
| P2, ending 2028-11-09 | O2 International Pivot | 10,890.807 | 1,082.791 | 9.779 |

## Gaps

Gap and components are consensus minus O2.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | **+$2.266** | +$26.874 estimated normalized other income | −$30.115 | +$5.506 residual |
| P2 | **−$73.132** | +$27.066 estimated normalized other income | −$31.409 | −$68.789 residual |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Product versus marketing as the demand problem | O1/O3 | Already weighed: filing reports lower traffic, conversion and AOV; management acknowledges inconsistent product response. | Successful differentiated product and full-price demand support O1; continued weakness supports O3. |
| Faster chase, new styles and “green shoots” | O1 | Already weighed; no disclosed sales or margin contribution. | Would raise O1 only after partition tests become observable. |
| Markdown intensity and full-price selling | O1/O3 | Already weighed in gross-margin and brand-health tests. | Durable margin recovery supports O1; persistent clearance supports O3. |
| Deep-rooted problems requiring rationalization and investment | O3, condition O1 | New sell-side emphasis; primary evidence confirms weakness but not duration or required investment amount. | Could shift weight toward O3 if later filings show continued negative organic demand and restructuring investment. |
| U.S. saturation and reported third-party share loss | O3 | **Missing/unresolved:** denominators and methodology are inaccessible; U.S.-only revenue is not separately filed. | If verified, would weaken O1 and support O3; no change now. |
| China slowdown, localization and promotional rivalry | O2/O3 | Already weighed: negative Q2 constant-currency comps despite profitable international operations. | Renewed existing-unit demand supports O2; continued international erosion supports O3. |
| Morningstar narrow moat and 20%+ margin recovery | O1 | **Outside disagreement:** historical brand premium is evidenced; structural durability is not. | Would favor O1 and a longer excess-return period if primary evidence established durable full-price demand. |
| Cost resizing, leases, stores and distribution commitments | O2/O3/O4 | Already weighed; lease liabilities and capex constrain rapid resizing. | Determines whether weakness remains solvent O3 or reaches O4. |
| Tariffs and additional refunds | All IDs | Already weighed; guidance includes received refunds but no further refund. | Assigned according to the operating result; no separate outcome. |
| New CEO and integrated product/brand leadership | O1 | Already weighed; appointments are effective but have no reported operating results. | Supports O1 only after product demand and margin tests pass. |
| Collaborations, Ventscape, NFL/Fanatics and digital checkout | O1/O2 | Already weighed; announcements disclose no revenue, backlog, exclusivity or return. | Product/distribution conditions only; not standalone outcomes or moats. |
| Texas PFAS agreement | All IDs | **Previously missing; now confirmed and applied.** No PFAS identified; three-year supplier-compliance obligations; no penalty. | No model or probability change; future noncompliance would be assigned through the existing outcomes. |
| Customer quality allegations | O1/O3 | Already weighed; anecdotes are not verified as a generalized defect. | Verified defect/return evidence would favor O3; current evidence remains insufficient. |
| Macro, cyber, supply-chain and other litigation shocks | All IDs | Already assigned as cross-cutting conditions. | O4 only if distress occurs; otherwise allocated by the ordered tests. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar current $255 fair value | Narrow-moat fade and 20%+ operating-margin thesis | — | Current stage lengths, discount rate, RONC, investment rate, complete cash-flow schedule and share count are unavailable. |
| Morningstar current method | FCFF/WACC rather than equity owner cash/`r` | — | Current WACC and financing weights are unavailable; changing cash-flow basis would violate this run’s policy. |
| MiniValuator $118.47 method | Discount rate 9.27% → 10%, all else held constant | **−$11.69 weighted** | This is only the rate convention, not its complete method. |
| MiniValuator $118.47 method | Explicit horizon P10 → P5, retaining this model’s 3% perpetuity and P5 ratios | **+$19.92 weighted** | Its 8.26× exit-multiple metric is unspecified, so the complete five-year method cannot be reproduced. |
| MiniValuator $118.47 method | Trailing FCF/share and 1.9% projected FCF growth | — | FCF components, share count, reinvestment schedule and the exit-multiple denominator are missing; 1.9% projected growth is not a terminal-growth rate. |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Product Renewal | 30.0% | **$181.21** |
| O2 | International Pivot | 42.0% | **$130.37** |
| O3 | Managed Retreat | 26.0% | **$59.64** |
| O4 | Financial Restructuring | 2.0% | **$0.00** |
|  | **Probability-weighted scenario value** | **100.0%** | **$124.62** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| C1 | O1 | 30.0% → 30.0% | $181.2057 → $181.2057 |
| C1 | O2 | 42.0% → 42.0% | $130.3653 → $130.3653 |
| C1 | O3 | 26.0% → 26.0% | $59.6364 → $59.6364 |
| C1 | O4 | 2.0% → 2.0% | $0.00 → $0.00 |
| C1 | Weighted | 100.0% → 100.0% | $124.6206 → $124.6206; regulatory-topic correction only |