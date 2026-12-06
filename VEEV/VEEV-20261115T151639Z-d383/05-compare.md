# VEEV — Compare

**Conclusion:** No outside disagreement met the standard for changing an outcome, probability, or DCF value. The corrected probability-weighted value remains **$181.43 per share**.

Accessible GAAP consensus is slightly below the model on period-1 and period-2 revenue but materially above it on net income. Most of the net-income difference is attributable to investment income that consensus includes but the DCF removes because the underlying cash and investments are valued separately. Outside fair values use materially different conventions—particularly SBC add-backs, goodwill additions, or undisclosed terminal assumptions—and none is supported as a correction under the stated policy.

All calculations are reproduced in [05-compare-diagnostics.ps1](C:/Users/Dylan/projects/company-reports/VEEV/VEEV-20261115T151639Z-d383/workings/05-compare-diagnostics.ps1). Monetary amounts are USD millions except per-share values.

## Outside-source coverage and quality

| Rank | Source | Quality and use |
|---:|---|---|
| 1 | Veeva SEC filings, Investor Day, and partner/customer announcements | Primary evidence. Used to settle facts and outcome mechanisms. |
| 2 | Morningstar analyst research | Professional independent research. Its $287 analyst fair value and wide-moat view are accessible, but the Veeva-specific DCF assumptions are not. |
| 3 | MarketScreener and S&P Global-derived aggregators | Medium-quality consensus aggregators. Useful for revenue and earnings diagnostics, but they do not disclose each contributor, detailed cash-flow bridges, or a precise estimate timestamp. |
| 4 | University of Iowa Henry Fund report | Transparent but student-produced research dated April 20, 2026. Useful for convention diagnostics, not assumption selection. |
| 5 | Blogs, news summaries, AI-generated pages, and practitioner forums | Low-quality leads. Used to identify questions, never to select assumptions without primary confirmation. |

Full reports from UBS, Wells Fargo, BMO, Canaccord, Truist, BTIG, and several other sell-side firms were inaccessible. Their ratings and targets were excluded. A November 6 blog summarized UBS as skeptical that the unchanged 2030 target captured the larger opportunity, but the underlying report and model were unavailable; the topic was therefore tested against management’s primary statements rather than the blog.

## Consensus alignment

### Available consensus

The latest accessible internally consistent GAAP series came from MarketScreener’s VEEV calendar page:

| Fiscal year ending January 31 | Revenue | GAAP net income | GAAP EPS |
|---|---:|---:|---:|
| FY2027 | 3,690 | 1,079 | 6.53 |
| FY2028 | 4,143 | 1,213 | 7.31 |
| FY2029 | 4,649 | 1,410 | 8.42 |

The historical FY2026 EPS shown alongside these forecasts is $5.44, matching Veeva’s GAAP series, so the forecast EPS and net-income series are treated as GAAP. [MarketScreener, VEEV annual results and forecasts, lines 796–889](https://ca.marketscreener.com/quote/stock/VEEVA-SYSTEMS-INC-14551091/calendar/), retrieved November 15, 2026 at 10:17 CST.

More current November 13 aggregator data reports adjusted EPS of $9.24, $10.24, and $11.48 for FY2027–FY2029. Its FY2026 “actual” of $8.10 matches Veeva’s non-GAAP—not GAAP—EPS, so that series is not used in the formal comparison. [QDD Research, VEEV consensus estimates, table “Consensus estimates and implied multiples”](https://www.qddresearch.com/us/veev/).

### Date and share-count rebasing

Period 1 ends November 15, 2027:

\[
P1 = \frac{77}{365}FY2027 + \frac{288}{365}FY2028
\]

Period 2 ends November 15, 2028:

\[
P2 = \frac{77}{365}FY2028 + \frac{289}{366}FY2029
\]

Consensus EPS is recalculated from consensus net income using this run’s constant **164.621850 million** diluted shares. No consensus share-count assumption is retained.

### Gap interpretation

Consensus revenue is only:

- $22.564 million, or 0.6%, below the probability-weighted model in period 1.
- $5.066 million, or 0.1%, below the probability-weighted model in period 2.
- $52.564 million and $105.066 million below O2 in periods 1 and 2.

Those differences do not establish that the segment forecasts are wrong, particularly because management’s current guidance ends in January 2027 and the $6 billion 2030 goal is expressly a goal rather than an annual forecast. At Investor Day, management said the goal was built from products existing when it was set and does not depend on Falcon, Vault AI, or Aspen. [Veeva Investor Day transcript, financial discussion and Q&A](https://stockanalysis.com/stocks/veev/transcripts/771292-investor-day-2026/).

The net-income difference is larger because the model removes investment income while consensus forecasts GAAP net income. Veeva’s latest filing reports TTM other income of $292.524 million, primarily interest and investment accretion, with some foreign-exchange results. [Veeva FY2027 Q2 Form 10-Q, Other Income, MD&A p.22](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm).

Consensus does not disclose its future interest-income assumptions. For the required gap decomposition, I used the Henry Fund report’s explicit other-income forecasts of $266 million, $270 million, and $274 million for FY2027–FY2029 solely as a labeled basis estimate. [Henry Fund VEEV report, forecast income statement, “Other income” row](https://henryfund.tippie.uiowa.edu/sites/henryfund.tippie.uiowa.edu/files/2026-04/VEEV-S26.pdf).

For O2:

- Period 1 consensus net income exceeds O2 by $234.025 million.
- Estimated after-tax investment/other-income basis accounts for $206.443 million.
- Lower consensus revenue reduces the gap by $12.189 million.
- The residual margin difference is $39.771 million.

Period 2 shows the same pattern, although the unexplained margin residual grows to $93.990 million. The basis amounts are estimates because they come from a different outside model rather than the consensus contributors themselves.

## Outside valuation disagreements

### Henry Fund DCF

The April 20, 2026 report provides enough detail for a one-convention-at-a-time diagnostic:

- GAAP DCF: $186.13 per share.
- SBC-adjusted DCF: $228.23.
- Cost of equity/WACC: 9.77%.
- Ten-year explicit horizon.
- Terminal growth: 2.5%.
- Terminal NOPLAT margin: 37.23%.
- Shares: 163.7 million.
- It adds $439.9 million of goodwill to equity value.

[Henry Fund VEEV report, DCF models and valuation summaries, pp.19–20](https://henryfund.tippie.uiowa.edu/sites/henryfund.tippie.uiowa.edu/files/2026-04/VEEV-S26.pdf).

Material issues:

- **SBC:** The adjusted DCF adds SBC back. That violates the accepted owner-cash policy because SBC is already an expense and shares are held constant. Applying that convention mechanically to this model adds an estimated $36.17 per share.
- **Goodwill:** The report adds goodwill after valuing operating cash flows. Goodwill is not a separately realizable excess asset; acquired-business cash flows are already in the forecast. Adding it would double count $2.67 per share.
- **Shares:** Its 163.7 million count predates the August filing and is not a valuation-date diluted count. Current primary evidence supports the model’s 164.621850 million proxy.
- **Rate:** Its 9.77% rate uses an April Treasury yield, beta, and 5% ERP. The policy requires the November 13 Treasury yield plus November 1 Damodaran ERP, producing 9.56%.
- **Terminal return:** The report shows a continuing-value ROIC of negative 585%, which is not an economically usable terminal-return convention and cannot be reconciled with its positive 37.23% NOPLAT margin and terminal growth.

Its reported GAAP value happens to lie $4.70 above this model, but that is only the net result of offsetting conventions and is not evidence that either forecast is correct.

### Morningstar

Morningstar’s August 27 analyst note assigns:

- Fair value: $287.
- Wide moat.
- High uncertainty.

It attributes the thesis to CRM wins, Development Cloud adoption, switching costs, and the possibility that AI strengthens rather than displaces Veeva. [Morningstar, “Veeva Earnings: Customer Wins and AI Progress Fuel Momentum,” August 27, 2026](https://www.morningstar.com/stocks/veeva-earnings-customer-wins-ai-progress-fuel-momentum).

The $105.57 difference from this run cannot be bridged because the accessible note does not disclose Veeva-specific discount rate, explicit horizon, terminal growth, terminal return, share count, or forecast cash flows. Morningstar’s broad “wide moat” conclusion is consistent with regulated-workflow switching costs but does not provide evidence for restoring the brand/reputation moat rejected in the refute stage.

Morningstar’s separate quantitative fair value of $304.19 as of November 11 is algorithmic and provides no Veeva-specific forecast schedule. It is therefore an inaccessible-method coverage gap, not a model input.

## Outside topics tested against the outcomes

### AI monetization and possible cannibalization

Analyst questions focused on whether agents reduce application seats and whether 10% Vault AI pricing constrains monetization. Management confirmed:

- Vault AI pricing is 10% of the related Vault subscription with unlimited use.
- Falcon is separately licensed by agent or capability.
- Falcon remains very early and is not expected to have a material short-term impact.
- Management is not yet providing a financial target for Falcon.
- The $6 billion goal does not require Falcon, Vault AI, or Aspen.

[Veeva Investor Day transcript, AI pricing and financial Q&A](https://stockanalysis.com/stocks/veev/transcripts/771292-investor-day-2026/).

This evidence validates the existing separation:

- O1 requires Falcon and AI to become material incremental businesses.
- O2 reaches the core operating path without material Falcon revenue.
- Seat cannibalization is a condition within O1 and O2, not a separate outcome.

No probability change is warranted.

### Salesforce competition and the CRM deadline

Outside research consistently treats Salesforce Life Sciences Cloud as the main downside mechanism. Primary evidence confirms that some large customers intend to move to Salesforce and that:

- The Salesforce agreement expired September 1, 2025.
- The wind-down ends September 1, 2030.
- Legacy Veeva CRM support is planned through December 31, 2029.
- Migration can create outages, delays, costs, and customer loss.

[Veeva FY2026 Form 10-K, Business p.7 and Risk Factors pp.18 and 25](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000014/veev-20260131.htm).

This is already the causal mechanism of O3 CRM displacement and a possible trigger inside O4 Trust fracture. It is not an omitted outcome.

The Henry Fund report additionally asserts $500 million of minimum Salesforce payments and a 156-basis-point subscription-margin benefit as those costs disappear. The current filings disclose Salesforce fees in subscription cost but do not disclose a remaining $500 million minimum-payment obligation or quantify the margin benefit. That outside assumption remains unresolved and unapplied.

### IQVIA partnership and CRO distribution

The outside discussion underweighted an important channel development. Primary evidence shows:

- IQVIA joined Veeva’s CRO Clinical Data, Technology, AI, and Services partner programs in 2025.
- On October 13, 2026, IQVIA selected Veeva CTMS, eTMF, Study Startup, and Site Connect as enterprise-standard applications across IQVIA clinical-development studies.
- Veeva’s Study Suite is intended to make clinical data products easier to distribute through CROs.
- Management described the CRO clinical-data opportunity as roughly $1 billion but emphasized that its size depends on trials, pricing, and service content.

[IQVIA, “IQVIA Selects Veeva Clinical Operations Applications,” October 13, 2026](https://www.iqvia.com/newsroom/2026/10/iqvia-selects-veeva-clinical-operations-applications); [IQVIA/Veeva long-term partnerships, August 18, 2025](https://www.iqvia.com/newsroom/2025/08/iqvia-and-veeva-announce-long-term-clinical-and-commercial-partnerships); [Veeva Investor Day transcript, CRO discussion](https://stockanalysis.com/stocks/veev/transcripts/771292-investor-day-2026/).

This supports Development Cloud growth in O1 and O2. However, neither announcement discloses contract value, timing, pricing, or incremental margin, so it cannot support a numerical path or probability change.

### UCB Vault CRM commitment

UCB committed to Vault CRM worldwide on November 4. [Veeva, “UCB Selects Veeva Vault CRM,” November 4, 2026](https://www.veeva.com/resources/ucb-selects-veeva-vault-crm/).

This is contrary evidence to a rapid CRM collapse and supports O1/O2 relative to O3, but the announcement does not disclose contract economics. It does not contradict the existing 20% O3 probability or justify changing it.

### Quality Cloud, LIMS, and networks

Management reports more than 600 Quality customers and a revenue run rate exceeding $600 million, with LIMS, environmental monitoring, and the Quality Network at earlier adoption stages. It expects Quality to reach approximately 20% of revenue by 2030. [Veeva 2026 Investor Day, slides 14–16 and 42](https://s206.q4cdn.com/200001835/files/doc_events/2026/Nov/05/2026-Veeva-Investor-Day.pdf).

This mechanism is already present in O1 and O2 R&D/Quality growth. The evidence does not distinguish those outcomes strongly enough to change probabilities.

### Aspen CRM and AI-native entrants

Aspen is a planned cross-industry CRM product. Management says the $6 billion target does not depend on it and has not supplied a financial target. It therefore remains contingent upside inside O1 rather than a separate outcome.

Analysts also asked whether foundation-model companies and AI-native entrants could compete with Falcon. Management currently sees model providers as suppliers rather than direct rivals, while the 10-Q warns that access to frontier models may be suspended or restricted. This remains a technology-change and supplier-risk condition inside all outcomes, not a separately valued outcome.

## Corrections

No discrepancy was adopted:

- Probabilities remain 25% / 50% / 20% / 5%.
- Per-share values remain $242.60 / $184.16 / $122.96 / $82.20.
- Probability-weighted value remains $181.43.
- Refute-stage moat and owner-cash corrections remain in force.
- Outside targets, quotes, and fair values do not enter the DCF.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | MarketScreener consensus, medium-quality aggregator, has P1/P2 revenue of $4,047m/$4,545m versus weighted model $4,070m/$4,550m and O2 $4,100m/$4,650m. Current primary guidance does not extend far enough to settle the difference. | Unresolved | No | Not computable without consensus segment mix, reinvestment, and later-year path |
| C2 | Outside discrepancy | MarketScreener GAAP consensus net income exceeds O2 by $234m in P1 and $278m in P2. Most is estimated investment-income basis; consensus supplies no owner-cash bridge. Retain the model’s removal of income on separately valued assets. | Rejected | No | Not computable as a DCF effect without a complete consensus owner-cash schedule |
| C3 | Outside discrepancy | Henry Fund report, transparent student research, adds SBC back in its adjusted DCF. Primary statements confirm SBC is an expense; constant shares make the add-back inconsistent with policy. | Rejected | No | O1 +$37.40; O2 +$35.65; O3 +$37.11; O4 +$31.47; weighted +$36.17, estimates |
| C4 | Outside discrepancy | Henry Fund adds $439.9m of goodwill after valuing operating cash flows. Goodwill is not an excess asset and this double counts acquired-business economics. | Rejected | No | O1/O2/O3/O4 and weighted +$2.67 if mechanically added, exact |
| C5 | Outside discrepancy | Henry Fund uses 163.7m shares; the newer filing supports the model’s 164.621850m diluted proxy. | Rejected | No | O1 +$1.37; O2 +$1.04; O3 +$0.69; O4 +$0.46; weighted +$1.02, exact diagnostics |
| C6 | Outside discrepancy | Henry Fund uses a 9.77% April beta-based WACC. The required current Treasury-plus-ERP calculation is 9.56%. | Rejected | No | O1 −$7.01; O2 −$4.72; O3 −$2.54; O4 −$1.17; weighted −$4.68, exact diagnostics |
| C7 | Outside discrepancy | Henry Fund uses one 2.5% terminal growth rate rather than outcome-specific 3.0%/2.75%/2.5%/1.5%. No primary evidence requires a common rate. | Unresolved | No | O1 −$9.47; O2 −$3.22; O3 $0.00; O4 +$3.32; weighted −$3.81, estimates |
| C8 | Outside discrepancy | Henry Fund uses a 37.23% terminal NOPLAT margin and reports −585% continuing-value ROIC. The ROIC is not economically interpretable, and the margin is unsupported for every outcome. | Unresolved | No | Margin-only: O1 −$16.39; O2 −$2.85; O3 +$10.62; O4 +$7.99; weighted −$3.00, estimates |
| C9 | Outside discrepancy | Morningstar professional research values VEEV at $287 with a wide moat and high uncertainty, but accessible material does not disclose the VeeV-specific DCF inputs needed to reproduce it. | Unresolved | No | Wholesale outside-value gap +$105.57; driver effects not computable |
| C10 | Outside discrepancy | Henry Fund asserts $500m of minimum Salesforce payments and 156 bp of margin benefit. Current filings disclose Salesforce fees and the wind-down but not those amounts. | Unresolved | No | Cannot compute without the contract payment schedule and affected revenue base |
| C11 | Outside discrepancy | Morningstar calls Veeva wide moat. Primary evidence supports regulated-workflow switching costs but not a separate measured brand premium; the refute-stage brand reclassification stands. | Partly confirmed | No | Cannot compute because Morningstar’s moat life and cash-flow attribution are undisclosed |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1: ending 2027-11-15 | Rebased GAAP consensus | 4,047.436 | 1,184.732 | 7.1967 |
| 1: ending 2027-11-15 | Probability-weighted model | 4,070.000 | 938.587 | 5.7015 |
| 1: ending 2027-11-15 | O2 Core compounding | 4,100.000 | 950.707 | 5.7751 |
| 2: ending 2028-11-15 | Rebased GAAP consensus | 4,544.934 | 1,369.254 | 8.3176 |
| 2: ending 2028-11-15 | Probability-weighted model | 4,550.000 | 1,041.009 | 6.3236 |
| 2: ending 2028-11-15 | O2 Core compounding | 4,650.000 | 1,090.825 | 6.6262 |

## Gaps

Net-income gap is consensus minus O2.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| 1 | 234.025 | 206.443 estimate: after-tax investment/other income included by outside forecasts but removed from the DCF | −12.189: lower consensus revenue at O2’s 23.19% net margin | 39.771 residual |
| 2 | 278.429 | 209.085 estimate: after-tax investment/other income included by outside forecasts but removed from the DCF | −24.647: lower consensus revenue at O2’s 23.46% net margin | 93.990 residual |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Falcon agentic labor | O1; condition in O2 | Already weighed; early adopters but no short-term material contribution or financial target | Material adoption drives O1; failure leaves O2 |
| Vault AI 10% pricing | O1/O2 | Already weighed; company-confirmed 10% of related Vault subscription with unlimited use | Raises application revenue but introduces token-cost and application-cannibalization risk |
| AI and seat cannibalization | O1/O2/O3 | Under-argued; analyst questions identify it, but management says pricing can move toward delivered value | Lower seat volumes would reduce application growth unless value-based pricing offsets them |
| $6bn goal excludes Falcon, Vault AI, Aspen | O1/O2 | Primary evidence; strengthens the distinction between O1 and O2 | Core products can support O2; AI becomes incremental O1 upside |
| Salesforce CRM competition | O3; condition in O4 | Already weighed and confirmed in filings | More enterprise defections drive O3; migration failures across Vault could condition O4 |
| Salesforce wind-down deadline | O3/O4 | Already weighed; agreement ends September 2030 and legacy support is planned through December 2029 | Makes CRM migrations observable before the terminal period |
| UCB Vault CRM commitment | O1/O2 versus O3 | Under-argued; primary announcement confirms selection but gives no economics | Contrary evidence to rapid CRM displacement; amount insufficient to change probability |
| IQVIA enterprise-standard selection | O1/O2 | Under-argued; primary partner announcement confirms CTMS, eTMF, Study Startup and Site Connect selection | Supports Development Cloud distribution; no disclosed amount for the operating path |
| CRO Study Suite channel | O1/O2 | Under-argued; management describes roughly $1bn opportunity but Spring 2027 product timing and economics remain uncertain | Strong adoption raises Development and services revenue; weak adoption stays within O2 |
| Quality Cloud and LIMS | O1/O2 | Already weighed; 600+ customers and $600m+ run rate, but newer products remain early | Continued suite adoption supports R&D/Quality growth |
| Aspen cross-industry CRM | O1 | Absent as a quantified driver; target excludes it and no financial target exists | Prospective upside only; belongs in O1 probability until adoption is demonstrated |
| AI-native/model-company competition | O1/O2/O4 condition | Under-argued; management sees models as suppliers, while filings identify provider-access and technology-change risks | Rival entry would reduce AI upside or raise costs; present evidence does not justify a separate outcome |
| Practitioner UX/site resistance | O3/O4 condition | Low-quality forum anecdotes; primary filings acknowledge implementation and migration complexity but do not verify broad dissatisfaction | Broad verified dissatisfaction would raise displacement or trust-fracture risk |
| Separate Quality reporting in FY2028 | All | Primary company statement; missing as a monitoring item, not an economic mechanism | Improves observability and will help resolve whether Quality is carrying R&D/Quality growth |

## Bridge

Each row changes only the stated convention from the $181.431775 weighted model.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Henry Fund GAAP DCF | Discount rate 9.56% → 9.77% | −$4.68; diagnostic value $176.75 | — |
| Henry Fund GAAP DCF | Explicit horizon 10 years → 10 years | $0.00 | — |
| Henry Fund GAAP DCF | Outcome terminal growth → common 2.5% | −$3.81; diagnostic value $177.62 | — |
| Henry Fund GAAP DCF | Outcome terminal margins → 37.23% | −$3.00; diagnostic value $178.43 | Its reported −585% terminal ROIC is not economically reproducible |
| Henry Fund GAAP DCF | Shares 164.621850m → 163.7m | +$1.02; diagnostic value $182.45 | — |
| Henry Fund GAAP DCF | Excess assets $6,492.947m → cash and investments $6,496.9m | +$0.02; diagnostic value $181.46 | — |
| Henry Fund GAAP DCF | Add $439.9m goodwill as non-operating asset | +$2.67; diagnostic value $184.10 | Rejected as double counting |
| Henry Fund adjusted DCF | Add back modeled SBC with constant shares | +$36.17; diagnostic value $217.60 | Tax-adjustment details differ; rejected by policy |
| Morningstar analyst DCF | Wholesale outside fair value of $287 | +$105.57 outside-value gap | Discount rate, horizon, growth, terminal return, share count, and cash flows unavailable |
| Morningstar quantitative model | Quantitative fair value of $304.19 | Not used | Veeva-specific algorithm and inputs unavailable |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agentic platform | 25% | **$242.60** |
| O2 | Core compounding | 50% | **$184.16** |
| O3 | CRM displacement | 20% | **$122.96** |
| O4 | Trust fracture | 5% | **$82.20** |
|  | **Probability-weighted scenario value** | **100%** | **$181.43** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| None adopted | — | No change | No change |