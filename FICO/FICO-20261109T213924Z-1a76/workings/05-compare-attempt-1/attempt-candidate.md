# Fair Isaac Corporation — compare stage

The outside review identifies two supported omissions: FICO’s benchmark use has an outcome-dependent network effect, and bi-merge is a distinct score-volume risk. Both are incorporated without changing an outcome, probability, or DCF value. No outside forecast supplies primary evidence sufficient to alter the corrected $596.65 probability-weighted scenario value.

Valuation date: **November 9, 2026**. Security: **Fair Isaac Corporation common stock, NYSE: FICO**. All external sources were retrieved or access-confirmed November 9, 2026, at 16:52 CST.

Evidence labels:

- **S** — sourced fact.
- **D** — amount derived from sourced or previously modeled inputs.
- **J** — judgment.
- USD amounts are millions unless stated otherwise.

## Outside-research coverage and quality

| Rank | Source | Quality and use | Limitation |
|---:|---|---|---|
| 1 | SEC, FHFA, Fannie Mae and FICO filings, rules, guides and releases | Primary evidence; determines factual corrections and outcome treatment | Company statements remain interested evidence where forward-looking |
| 2 | LSEG estimates hosted on FICO’s investor site | Data aggregator of named sell-side coverage; best accessible consensus source | Analyst models and reports are not provided; estimate samples differ by series |
| 3 | Morningstar analysis reproduced by StockVane | Professional equity research, useful for explicit assumptions and contrary theses | Direct Morningstar report was inaccessible; reproduction prevents a complete audit |
| 4 | The Fair Value Journal | Detailed practitioner blog with disclosed inputs | Uses June 2026 data and predates the FY2026 10-K |
| 5 | MarketFairValue | Automated valuation aggregator | Stale inputs, internally inconsistent discount-rate presentation, no company-specific operating model |
| 6 | MCH Analysis | AI-drafted research with scenario disclosure | Report is explicitly suspended and superseded; not current evidence |

Current direct sell-side reports from the firms listed by FICO were inaccessible. This is a coverage gap: individual assumptions behind the LSEG means could not be inspected. Price targets, ratings, the market quote and valuation results were excluded from the DCF and probability judgments.

## Consensus comparison

### Source and basis

FICO’s investor site displays LSEG mean estimates for fiscal 2027–2029. The accessible series are:

| Fiscal year | Revenue | “Net income” | Published EPS |
|---|---:|---:|---:|
| FY2027 | 2,645.100 | 973.000 | $45.94 |
| FY2028 | 2,840.930 | 1,034.970 | $51.52 |
| FY2029 | 2,975.370 | 1,092.360 | $56.80 |

**S:** [FICO/LSEG, *Stock Information*, “Analyst Forecasts—Sales,” annual September 2027–2029 rows](https://fico.gcs-web.com/stock-information); [“Analyst Forecasts—Net Income,” annual September 2027–2029 rows](https://fico.gcs-web.com/stock-information); [“Analyst Forecasts—Earnings Per Share,” annual September 2027–2029 rows](https://fico.gcs-web.com/stock-information).

The net-income series is adjusted rather than GAAP: its FY2026 “actual” is $988.300 million, exactly FICO’s FY2026 non-GAAP net income, versus $834.967 million GAAP. FICO’s reconciliation excludes $185.457 million of SBC plus restructuring, litigation, investment-sale and tax adjustments. **S:** [FICO, *Q4 FY2026 earnings release*, Non-GAAP Results table and “About Non-GAAP Financial Measures”](https://www.sec.gov/Archives/edgar/data/814547/000081454726000037/exhibit991erq42026.htm).

### Date and share-count re-basing

Each run period contains 326 days of one FICO fiscal year and 39 days of the next:

`326 / 365 = 0.893150685`

`39 / 365 = 0.106849315`

Thus:

`P1 consensus = 326/365 × FY2027 + 39/365 × FY2028`

`P2 consensus = 326/365 × FY2028 + 39/365 × FY2029`

EPS is recomputed as adjusted net income divided by this run’s constant **21.684871 million** diluted shares. It therefore differs from LSEG’s published EPS, which reflects varying analyst share-count assumptions and samples. **D**

### Net-income gap decomposition

The gap is adjusted consensus net income less O2 GAAP net income. The three parts are:

1. **Basis:** modeled SBC excluded by consensus, after the model’s 26% tax rate.
2. **Scale:** consensus revenue less O2 revenue, multiplied by O2’s GAAP net margin.
3. **Margin:** the exact residual, including operating-margin differences and any future non-GAAP tax or restructuring adjustments that consensus does not disclose.

Period 1:

`Basis = 2,501.008552 × 7.2% × (1 − 26%) = 133.253736`

`Scale = (2,666.024301 − 2,501.008552) × (756.857693 / 2,501.008552) = 49.937230`

`Margin = 222.763759 − 133.253736 − 49.937230 = 39.572793`

Period 2:

`Basis = 2,580.724415 × 7.0% × (1 − 26%) = 133.681525`

`Scale = (2,855.294822 − 2,580.724415) × (782.414905 / 2,580.724415) = 83.243285`

`Margin = 258.687178 − 133.681525 − 83.243285 = 41.762368`

The basis, scale and residual add exactly to each gap. **D** The residual cannot be interpreted solely as an operating-margin disagreement because LSEG does not disclose its forecast non-GAAP reconciliation.

## Supported outside disagreements

### Benchmark use is a network effect

Morningstar distinguishes FICO’s replaceable underwriting use from its benchmark role among originators, issuers, investors, analysts and regulators. It classifies the latter as a network effect. **Outside judgment:** [StockVane reproduction of Morningstar, *Fair Isaac—Economic moat*, benchmark and network-effect discussion](https://www.stockvane.com/quote/fico/valuation/).

Primary evidence supports that narrower classification:

- The SEC required exact credit scores because investors considered precise FICO measures important for risk analysis, independent due diligence and security pricing. [SEC, *Asset-Backed Securities Disclosure and Registration*, Release 33-9638, p. 133 and note 370](https://www.sec.gov/files/rules/final/2014/33-9638.pdf).
- FICO reports that an external study found FICO scores in more than 95% of 2022 ABS issuances across seven studied collateral classes. This is company-published evidence and is used only as a usage measurement. [FICO, *FICO Score Remains the Most Widely Used Credit Score in the Securitization Market*, study findings](https://investors.fico.com/news-releases/news-release-details/ficor-score-remains-most-widely-used-credit-score-securitization/).
- FICO’s 10-K describes the score as a consistent framework used across the credit lifecycle by lenders and investors. [FICO FY2026 Form 10-K, Business—Scores](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm).

The revised moat classification is:

- **Bucket:** Network effects.
- **Benefit:** retained benchmark demand and associated pricing even when a lender does not use FICO as its principal underwriting model.
- **Barrier:** each originator’s disclosure and historical performance record makes the same score more useful to investors, regulators and other market participants, which in turn makes it more useful to originators.
- **End condition:** VantageScore or another model obtains comparable disclosure coverage, historical evidence, investor acceptance and workflow support.
- **Durability:** outcome-dependent—operative in O1 and O2, materially eroded in O3 and O4.

Fannie Mae’s October 2026 MBS files now identify which of Classic FICO or VantageScore priced a loan and support multiple score models. That is a live erosion channel, not merely a prospective one. [Fannie Mae, *MBS Disclosure Enhancements to Support Multiple Credit Score Models*, Pricing Indicator and implementation paragraphs](https://capitalmarkets.fanniemae.com/mortgage-backed-securities/mbs-disclosure-enhancements-support-multiple-credit-score-models).

This corrects the research taxonomy but does not add a new economic mechanism to the DCF: installed benchmark use, workflow familiarity and their erosion were already embedded in O1–O4. The signed value effect is therefore $0.

### Bi-merge is a missing condition, not a new outcome

FHFA previously planned to allow reports from two rather than three nationwide repositories alongside the new-score transition. [FHFA, *Key Updates for Implementation of Enterprise Credit Score Requirements*, bi-merge paragraphs](https://www.fhfa.gov/news/news-release/fhfa-announces-key-updates-for-implementation-of-enterprise-credit-score-requirements).

That schedule has not been realized. Fannie Mae’s November 4, 2026 guide still requires lenders ordering a new report to request a score from all three repositories for either Classic FICO or VantageScore. [Fannie Mae Selling Guide B3-5.1-01, *General Requirements for Credit Scores*, “Credit Score Versions” and “DU Credit Score Requirements”](https://guide-selling.fanniemae.com/sel/b3-5.1-01/general-requirements-credit-scores).

Bi-merge could mechanically reduce repository-level score pulls by as much as one-third, before allowing for dual-model ordering, contract pricing, reuse, borrower counts or workflow changes. That is a **J downside bound on pulls, not a revenue estimate**.

It is added as a cross-cutting condition:

- O1 if direct licensing and expanded use overcome the reduced bureau-pull count.
- O2 if contracts preserve the outcome’s score-share and cash-flow tests.
- O3 or O4 if lower pulls contribute to the modeled Scores contraction.
- O5 only if the resulting impairment causes the defined financing event.

The partition therefore remains mutually exclusive and exhaustive, and no current implementation date or realized volume effect supports a probability change.

## Other outside assumptions

Morningstar’s reproduced forecast assumes approximately 5% annual Scores revenue growth through FY2031, compared with O2’s modeled 2.176% five-year CAGR. It also assumes a 36% Software segment margin in FY2031, which equals O2’s period-5 assumption. [StockVane/Morningstar, Fair value assumptions](https://www.stockvane.com/quote/fico/valuation/).

Applying 5% Scores growth only to O2’s first five periods, while retaining all other O2 inputs, raises O2 from $665.92 to $758.95 and the weighted value by $40.93. This is a diagnostic estimate, not an adoption: FICO withheld FY2027 guidance because pricing agreements and mortgage conditions remained unresolved. [FICO, *Q4 FY2026 earnings release*, Outlook](https://www.sec.gov/Archives/edgar/data/814547/000081454726000037/exhibit991erq42026.htm).

Morningstar’s 8.2% WACC is also not the required equity hurdle. Substitution would move the weighted model to $725.06, but policy fixes `r` at the Treasury yield plus implied ERP; a WACC cannot replace it.

The Fair Value Journal’s $630.51 DCF is methodologically transparent but uses June 2026 inputs: $5.646 billion debt, 21.6 million shares, a 9.78% starting cost of capital, and terminal growth equal to the then 4.98% Treasury yield. [The Fair Value Journal, *FICO—Q3 2026 Valuation*, Cost of Capital and DCF sections](https://thefairvaluejournal.com/fico-q3-2026-valuation/). The FY2026 10-K subsequently reports $5.259104 billion carrying debt. **S:** [FICO FY2026 Form 10-K, Note 7, debt table](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm). Its stale operating date and different funding, terminal-growth and share conventions prevent adopting its value.

MarketFairValue uses $774.4 million starting FCF and 25% annual growth, versus FICO’s subsequently filed FY2026 FCF of $1,034.375 million and the policy owner-cash baseline of $852.401 million before net borrowing. Its page also describes a 10% discount input while displaying 9.8% in the detailed control. [MarketFairValue, *FICO Fair Value*, DCF inputs and assumptions](https://marketfairvalue.com/stocks/fico-fair-value/). The 25% aggregate-FCF growth path cannot be reconciled with segment drivers, reinvestment or the required owner-cash bridge and is rejected.

All calculations below are reproduced in [05-compare-consensus.ps1](/C:/Users/Dylan/projects/company-reports/FICO/FICO-20261109T213924Z-1a76/workings/05-compare-consensus.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | **LSEG consensus, data aggregator hosted by FICO:** rebased adjusted NI exceeds O2 GAAP NI by $222.764m in P1 and $258.687m in P2. $133.254m/$133.682m is modeled after-tax SBC basis; scale is $49.937m/$83.243m; the remaining $39.573m/$41.762m is not fully identifiable because analyst reconciliations are unavailable. | Unresolved | No | O1–O5 and weighted value: not computable; two years of revenue and adjusted NI do not supply owner-cash, reinvestment or terminal paths. |
| C2 | Outside discrepancy | **Morningstar via StockVane, professional research accessed through a secondary reproduction:** 5% average Scores growth through FY2031 versus O2’s 2.176% modeled CAGR. No company target verifies the outside assumption. | Unresolved | No | O1 $0.00; O2 **+$93.03 estimate**; O3 $0.00; O4 $0.00; O5 $0.00; weighted **+$40.93 estimate** if only O2’s first-five-year Scores growth is changed. |
| C3 | Outside discrepancy | **Morningstar via StockVane:** 8.2% WACC versus the policy’s 9.29% equity hurdle. WACC is a different convention and cannot replace Treasury plus ERP. | Rejected | No | Diagnostic, model-exact: O1 +$235.61; O2 +$141.20; O3 +$118.28; O4 +$15.17; O5 $0.00; weighted +$128.41. |
| C4 | Outside discrepancy | **Morningstar moat classification, supported by SEC primary evidence:** benchmark use is a network effect because originator use increases investor and regulator usefulness, which reinforces originator demand. Reclassify benchmark use only; underwriting efficacy is not a network effect. | Confirmed | Yes | O1–O5 and weighted **$0.00**; this corrects the moat taxonomy but adds no mechanism absent from the schedules. |
| C5 | Outside discrepancy | **Morningstar bi-merge risk, verified through FHFA and current Fannie guidance:** bi-merge remains a pending risk; current Fannie requirements still call for three repositories. Add it as a condition within O1–O4, not as an independent outcome. | Confirmed | Yes | O1–O5 and weighted **$0.00**; no present implementation or realized loss supports a numerical change. |
| C6 | Outside discrepancy | **The Fair Value Journal, practitioner blog:** uses June 2026 debt of $5.646bn and 21.6m shares; the September 10-K reports $5.259104bn carrying debt and the run uses 21.684871m diluted shares. | Rejected | No | Share-count component, model-exact diagnostic: O1 +$4.18; O2 +$2.62; O3 +$2.09; O4 +$0.38; O5 $0.00; weighted +$2.34. Stale-debt effect is not separately computable without importing its different cash-flow and leverage method. |
| C7 | Outside discrepancy | **The Fair Value Journal:** sets terminal revenue growth to the then-current 4.98% Treasury yield. A current nominal bond yield is not primary evidence for perpetual company growth, and it conflicts with the model’s required fade. | Rejected | No | Model-exact diagnostic: O1 +$315.50; O2 +$190.04; O3 +$163.73; O4 +$40.02; O5 $0.00; weighted +$176.68. |
| C8 | Outside discrepancy | **MarketFairValue, automated aggregator:** uses stale $774.4m FCF and unsupported 25% growth, with inconsistent 10%/9.8% discount-rate presentation. The method does not follow the required owner-cash bridge. | Rejected | No | Full effect cannot be computed without discarding the model’s segment, reinvestment and financing schedules. Separable weighted diagnostics appear in the Bridge table. |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, ending 2027-11-08 | LSEG consensus, adjusted; date/share rebased | 2,666.024 | 979.621 | $45.175 |
| P1, ending 2027-11-08 | Probability-weighted model, GAAP | 2,422.725 | 678.901 | $31.308 |
| P1, ending 2027-11-08 | O2 Contracted durability, GAAP | 2,501.009 | 756.858 | $34.903 |
| P2, ending 2028-11-08 | LSEG consensus, adjusted; date/share rebased | 2,855.295 | 1,041.102 | $48.011 |
| P2, ending 2028-11-08 | Probability-weighted model, GAAP | 2,404.166 | 642.139 | $29.612 |
| P2, ending 2028-11-08 | O2 Contracted durability, GAAP | 2,580.724 | 782.415 | $36.081 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1: adjusted consensus less O2 GAAP | 222.764 | 133.254 after-tax SBC | 49.937 | 39.573 residual |
| P2: adjusted consensus less O2 GAAP | 258.687 | 133.682 after-tax SBC | 83.243 | 41.762 residual |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Bespoke mortgage pricing and Preferred contracts | O1/O2; adverse terms O3/O4 | Already weighed; Q4 call confirms variable terms, non-exclusivity and reduced future disclosure | Determines score price, retained share and O1/O2 tests; no new change |
| VantageScore lender choice and Rocket default placement | O2/O3/O4 | Already weighed; operational substitution exists, but FICO reported no meaningful Q4 competitive volume loss | Faster funded-loan substitution moves paths toward O3/O4 |
| **Bi-merge credit reports** | O1–O4 | **Absent previously; now added.** FHFA authorized the mechanism, while current Fannie guidance still requires three repositories | At most one-third mechanical reduction in bureau pulls before pricing and dual-model offsets; no current value change |
| Benchmark/secondary-market network effect | O1/O2; erosion in O3/O4 | **Under-argued previously; reclassified under C4.** SEC evidence supports common-benchmark value; multiple-model disclosures are the erosion channel | Supports retained benchmark demand only while alternative models lack equal investor acceptance |
| Direct licensing and performance pricing | O1; failure conditions O2/O3/O4 | Already weighed; reseller calculation and funded-loan economics remain incomplete | Completed approval and new payer/use classes drive O1 |
| FICO 10T adoption | O1/O2/O3 | Already weighed; approved for future use, but Fannie says delivery implementation remains pending | Adoption with monetization supports O1; bundled or delayed adoption supports O2/O3 |
| Nonmortgage B2B Scores softness | O2/O4 | Morningstar raised it; Q4 company evidence shows auto and other origination revenue growth but does not disclose the full nonmortgage bridge | Sustained weakness lowers O2 Scores growth or supports O4; one quarter is insufficient |
| Platform growth, AI and legacy migration | O1/O3; execution failure O4 | Already weighed; platform ARR +72%, non-platform ARR −18%, platform NRR 156% | Strong profitable replacement supports O3; migration without profit replacement supports O4 |
| Professional-services decline and restructuring | O1–O4 | Already weighed; management expects a significant services decline and says much of the savings will be reinvested | Changes Software mix and corporate cost, not a separate outcome |
| FY2027 guidance withheld | O1–O4 | Already weighed; pricing negotiations and mortgage uncertainty were management’s stated reasons | Raises uncertainty inside operating outcomes; does not identify a mechanism by itself |
| Mortgage volume and affordability | O1–O4; severe impairment can contribute to O5 | Already weighed | Cross-cutting volume condition, assigned by resulting score economics |
| Debt paydown, refinancing and resumed repurchases | O1/O2/O3/O4; failure O5 | Already weighed; $5.259bn carrying debt and material P1–P2 maturities remain | Ordinary refinancing stays within operating outcomes; defined creditor impairment assigns O5 |
| Antitrust settlement and score-price regulation | O3/O4; financing consequence O5 | Already weighed; current settlement identifies no price cap, while regulatory competition is active | A price restriction lowers Scores economics; qualifying financing failure assigns O5 |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar, reproduced by StockVane | `r` 9.29% → 8.20% WACC | **+$128.41**, weighted model becomes $725.06 | Exact Morningstar cash flows, horizon, share count and terminal reinvestment |
| Morningstar, reproduced by StockVane | O2 first-five-year Scores growth 2.176% → 5.00% | **+$40.93 weighted**; O2 becomes $758.95 | Interaction with Morningstar’s undisclosed mortgage/nonmortgage and cash-flow schedules |
| The Fair Value Journal | Constant `r` 9.29% → 9.78% | **−$44.25**, weighted model becomes $552.40 | Its disclosed rate fades toward 9%; exact annual fade is unavailable |
| The Fair Value Journal | Terminal growth → 4.98% in every operating outcome | **+$176.68**, weighted model becomes $773.33 | Its terminal cash flow and capital-return schedule |
| The Fair Value Journal | Shares 21.684871m → 21.6m | **+$2.34**, weighted model becomes $598.99 | — |
| The Fair Value Journal | Five-year EPS/multiple method and debt-paydown path | — | Not comparable to owner-cash DCF and no annual owner-cash schedule is published |
| MarketFairValue | `r` 9.29% → displayed 9.80% | **−$45.92**, weighted model becomes $550.73 | Page also describes the input as 10% |
| MarketFairValue | Terminal growth → 2.50% in every operating outcome | **−$26.51**, weighted model becomes $570.14 | — |
| MarketFairValue | Apply 15% post-valuation safety cushion | **−$89.50**, weighted model becomes $507.15 | This is a presentation haircut, not intrinsic-value evidence |
| MarketFairValue | Starting FCF $774.4m and 25% annual growth | — | Cannot be imposed without abandoning segment drivers, owner-cash reinvestment and financing schedules |
| Morningstar direct report | Full direct-method reconciliation | — | Access denied; secondary reproduction is the disclosed coverage gap |
| Current sell-side reports | Analyst-by-analyst model bridge | — | FICO lists analysts but does not distribute their reports |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Direct expansion | 18% | **$1,063.09** |
| O2 | Contracted durability | 44% | **$665.92** |
| O3 | Software pivot | 18% | **$532.24** |
| O4 | Core erosion | 17% | **$96.98** |
| O5 | Financing distress | 3% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$596.65** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| C4 | O1 | 18% → 18% | $1,063.09 → $1,063.09 |
| C4 | O2 | 44% → 44% | $665.92 → $665.92 |
| C4 | O3 | 18% → 18% | $532.24 → $532.24 |
| C4 | O4 | 17% → 17% | $96.98 → $96.98 |
| C4 | Weighted | 100% → 100% | $596.65 → $596.65; benchmark use reclassified as an outcome-dependent network effect |
| C5 | O1 | 18% → 18% | $1,063.09 → $1,063.09 |
| C5 | O2 | 44% → 44% | $665.92 → $665.92 |
| C5 | O3 | 18% → 18% | $532.24 → $532.24 |
| C5 | O4 | 17% → 17% | $96.98 → $96.98 |
| C5 | Weighted | 100% → 100% | $596.65 → $596.65; bi-merge added as a cross-cutting partition condition |