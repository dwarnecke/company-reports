# META — Compare stage

**Valuation date:** November 24, 2026  
**Units:** USD billions except shares and per-share amounts.  
**Classification:** **S** = sourced, **D** = derived, **J** = judgment.

## Conclusion

The outside check produced **no supported correction** to the refute-stage valuation. The probability-weighted fair value remains **$427.98 per share**.

Outside fair values range widely because they use different dates, cash-flow definitions, discount rates, terminal assumptions and share counts. Current consensus revenue is above the most likely outcome in both comparison periods, but its net income is only **$4.01 billion above O1 in Period 1** and **$1.28 billion below O1 in Period 2** after rebasing. Primary evidence cannot determine which future margin path will occur.

The principal outside arguments already map to existing outcomes:

- Morningstar’s advertising, compute-leasing and AI-monetization thesis is an O1 upside path, not a distinct cause.
- QSILabs’ prolonged negative free cash flow and Pershing Square’s high-capex consensus data are conditions within O1 or O2.
- A higher cloud-cost forecast drives O2.
- Financing pressure and capital retrenchment are already represented by O2, O5 and O6.
- None establishes a missing moat or a new causal outcome.

The latest primary filing remains Meta’s Class C litigation 8-K filed before the valuation date. No later primary evidence was available.

## Starting-point alignment

The run values **owner cash flow after interest and net borrowing** at a 9.32% equity discount rate over ten explicit periods, holds diluted shares at 2.642 billion, and assigns separate probabilities to six causal outcomes.

The outside methods are not directly comparable:

- **Morningstar:** FCFF discounted at WACC, with a separate Stage II fade and perpetuity in year 20.
- **QSILabs:** ten-year unlevered FCFF, 9.61% WACC and 2.5% perpetual growth.
- **Beating The Bull:** probability-weighted 2027 EPS multiples with legal deductions.
- **Pierce:** automated five-year DCF using an 8.7% WACC and 3.5% growth.
- **Tenet:** consensus aggregator rather than a valuation method.

The convention bridges below change one input at a time. They are diagnostics, are not additive, do not reproduce the outside fair values, and are not applied to the model.

## Source-quality ranking

| Rank | Source | Date aligned | Quality assessment |
|---:|---|---|---|
| 0 | Meta filings, prospectuses and earnings release | Through November 23, 2026 | Primary control source for reported figures, guidance, financing and share count. |
| 1 | Morningstar equity research | Current note October 21, 2026; underlying $850 estimate dated July 31, 2025 | High-quality secondary research, but the accessible valuation-driver table predates the 2026 financing and uses October 2025 inputs. |
| 2 | QSILabs, *Meta Stock Q3 2026* | Valuation October 30, 2026 | Transparent independent DCF with annual drivers, but it predates the November debt issues and option exercises. |
| 3 | Pershing Square portfolio summary | November 2026; Bloomberg consensus dated September 30 | Primary source for the investor’s opinion, but conflicted and its consensus snapshot predates Q3 results. |
| 4 | Beating The Bull equity report | November 7, 2026 | Current, detailed independent report, but self-published and based on forward P/E rather than owner cash flow. |
| 5 | Tenet Investing consensus | November 23, 2026 | Aggregator using Intrinio and Financial Modeling Prep; broad coverage, but accounting definitions and preferred-dividend treatment are not disclosed. |
| 6 | Pierce Research | Model run October 16, 2026 | Automated/AI-generated output whose own disclaimer warns that figures may hallucinate; lowest evidentiary weight. |

Publicly reported sell-side targets were not used because the original reports and complete valuation methods were unavailable. Targets do not determine outcomes, probabilities or model assumptions.

## Outside views tested

### Consensus

Tenet’s November 23 consensus reports:

- FY2026 revenue **$256.8 billion**, net income **$76.2 billion**, EPS **$29.09**.
- FY2027 revenue **$313.0 billion**, net income **$92.4 billion**, EPS **$34.14**.
- FY2028 revenue **$373.0 billion**, net income **$110.0 billion**, EPS **$39.94**.

These are panel averages rather than a single internally consistent forecast. Tenet derives its indicated shares from net income divided by EPS, producing approximately 2.62, 2.71 and 2.75 billion shares. I therefore did not use the published EPS directly; I rebased consensus net income onto the run’s constant **2.642 billion** shares.

Meta reported nine-month 2026 revenue of **$181.712 billion** and net income of **$52.481 billion**. The implied consensus Q4 amounts are therefore **$75.088 billion revenue** and **$23.719 billion net income**. Q4 revenue falls within Meta’s **$73–76 billion** guidance. Meta expressly declined to give full-year 2027 revenue guidance, so primary evidence does not validate the annual consensus forecast. ([Meta Q3 2026 Form 10-Q, condensed income statement, p. 7](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm); [Meta Q3 results, CFO Outlook Commentary](https://investor.atmeta.com/investor-news/press-release-details/2026/Meta-Reports-Third-Quarter-2026-Results/default.aspx), retrieved 2026-11-24.)

The rebasing calculations are:

`P1 revenue = ($256.8 − $181.712) × 37/92 + $313.0 × 328/365 = $311.470 billion D`

`P1 net income = ($76.2 − $52.481) × 37/92 + $92.4 × 328/365 = $92.573 billion D`

`P2 revenue = $313.0 × 37/365 + $373.0 × 328/365 = $366.918 billion D`

`P2 net income = $92.4 × 37/365 + $110.0 × 328/365 = $108.216 billion D`

### Consensus earnings gap

The gap is defined as **consensus minus O1**.

The model excludes income earned by assets added separately to equity value. Meta reported quarterly interest income of **$0.934 billion**. I use its annualized after-tax amount as the only quantifiable basis proxy:

- Period 1: `$0.934 × 4 × (1 − 18%) = $3.064 billion D/J`.
- Period 2: `$0.934 × 4 × (1 − 21%) = $2.951 billion D/J`.

This is not a disclosed consensus forecast. Forecast investment gains or losses, treatment of preferred dividends, and any normalized-versus-GAAP adjustments are not computable from the aggregator. Consequently, the “margin” component is a residual and may include unreported basis differences. Meta’s filing shows why that qualification matters: nine-month interest and other expense included interest income, interest expense, foreign exchange and investment marks, including **$2.68 billion of unrealized marketable-equity losses**. ([Meta Q3 Form 10-Q, “Interest and other income (expense), net,” p. 47](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm), retrieved 2026-11-24.)

Scale is the revenue difference multiplied by O1’s period net margin:

- Period 1: `($311.470 − $299.403) × ($88.559 / $299.403) = $3.569 billion D`.
- Period 2: `($366.918 − $344.591) × ($109.491 / $344.591) = $7.094 billion D`.

The residual margin components are therefore **$(2.619) billion** and **$(11.320) billion**. All three numerical components add to each period’s gap.

### Spending and cash conversion

QSILabs forecasts capex of **$185 billion in 2027** and **$195 billion in 2028**, with unlevered free cash flow negative through 2029. Pershing Square’s September 30 Bloomberg consensus snapshot showed **$199 billion** and **$216 billion**, respectively. These are outside forecasts, not reported liabilities.

Primary evidence nevertheless supports a large, inflexible spending burden: Meta disclosed **$454.52 billion of non-cancelable contractual commitments**, including **$121.41 billion due in 2027**, plus $355.73 billion of not-yet-commenced leases. The commitments include cloud capacity, servers, energy, network infrastructure and hardware, so they cannot all be equated to capex or assigned to one forecast period as cash investment. ([Meta Q3 Form 10-Q, Note 10, pp. 20–21 and Liquidity, pp. 49–50](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm), retrieved 2026-11-24.)

That evidence supports the importance of O2 but does not prove its probability is understated. The existing model already forecasts Period-2 capex of **$172.296 billion in O1** and **$183.403 billion in O2**, with operating costs and depreciation separately reflected. No change is supported.

### AI monetization and the moat

Morningstar maintained an **$850** fair value estimate and wide-moat rating after Q3. Its August thesis forecast 22% five-year sales growth, a 36% operating margin by the end of the explicit forecast and **$40 billion of compute-leasing revenue by 2030**.

Meta says its AI investments are increasing engagement and advertising monetization and that it is pursuing new products, but it has not disclosed compute-leasing contracts, prices or revenue. Management also says emerging AI initiatives will take longer to generate returns. The $40 billion estimate is therefore an outside judgment rather than a current barrier or contracted cash flow. It is represented by O1 and does not justify a new outcome or a higher terminal `R`. ([Morningstar, *After Earnings, Is Meta Stock a Buy, a Sell, or Fairly Valued?*, “Fair Value Estimate,” August 6, 2026](https://global.morningstar.com/en-nd/stocks/after-earnings-is-meta-stock-buy-sell-or-fairly-valued-6); [Meta Q3 results, CFO Outlook Commentary](https://investor.atmeta.com/investor-news/press-release-details/2026/Meta-Reports-Third-Quarter-2026-Results/default.aspx), retrieved 2026-11-24.)

Pershing Square argues that consensus recognizes the cost of the build while assigning insufficient revenue to its output. This is an internally coherent investor thesis, but the future returns are not established by primary evidence. It is an O1 argument against O2, not a separate cause. ([Pershing Square USA, November 2026 Portfolio Summary, pp. 11–12](https://pershingsquareusa.com/wp-content/uploads/2026/11/PSUS-Portfolio-Summary.pdf), retrieved 2026-11-24.)

### Share count and financing

QSILabs used **2.633 billion** diluted shares: Q3 diluted shares plus 40 million forward shares and 20 million maximum preferred-conversion shares. That was appropriate to its October 30 date but is stale for November 24.

Meta subsequently confirmed:

- Q3 diluted shares: **2.573 billion**.
- Forward shares after the full option exercise: **46 million**.
- Preferred depositary shares: **287.5 million**, representing 14.375 million preferred shares and up to **23 million** common shares at the 1.6000 maximum conversion rate.

Thus:

`2.573 + 0.046 + 0.023 = 2.642 billion diluted shares D`

The outside count does not expose an error. ([Meta Q3 Form 10-Q, income statement and Note 3, pp. 7 and 14](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm); [Meta November 5 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450074/d166273d8k.htm); [Meta preferred offering Exhibit 5.1](https://www.sec.gov/Archives/edgar/data/1326801/000119312526438017/d183592dex51.htm), retrieved 2026-11-24.)

QSILabs also predates Meta’s $15 billion November dollar-note issue and €9 billion euro issue. Its balance-sheet bridge therefore cannot be substituted into the valuation-date model. ([Meta November 5 Form 8-K](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450074/d166273d8k.htm); [Meta euro-note prospectus, cover and Recent Developments](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450754/d44678d424b5.htm), retrieved 2026-11-24.)

## Fair-value method bridges

Morningstar’s accessible report uses an **8.9% WACC**, 2.599 billion projected shares and a perpetuity year of 20. Those valuation drivers are dated October 29, 2025, while the $850 estimate was maintained in October 2026. Changing only the run’s discount convention to 8.9% increases the weighted value by **$34.45**; changing only shares to 2.599 billion increases it by **$7.08**. Neither adjustment is valid for the current model because WACC is not the run’s owner-equity discount rate and the share count predates the financing. The Stage II RONIC fade cannot be reconstructed without its annual cash flows. ([Morningstar Equity Analyst Report, “Key Valuation Drivers” and “Discounted Cash Flow Valuation,” pp. 16–17](https://invest.firstrade.com/ms/equity_reports/sr/2026/0P0000W3KZ_20260128_RT.pdf), retrieved 2026-11-24.)

QSILabs’ **$520.34** value uses a ten-year unlevered DCF, 9.61% WACC, 2.5% growth and 2.633 billion shares. One-at-a-time effects are **$(21.01)** for the rate, **$(24.01)** for growth and **+$1.46** for shares. Its ten-year explicit horizon is already the run’s horizon. Its unlevered debt bridge cannot be substituted independently into a levered owner-cash-flow model. ([QSILabs, *Meta Stock Q3 2026*, “Method” and Figures 7–8](https://www.quantitativesuperintelligencelabs.com/research/meta-stock-q3-2026-earnings-muse-ai-capex/), retrieved 2026-11-24.)

Pierce’s automated **$798.51** result uses a five-year DCF, 8.7% WACC and 3.5% growth. Changing only the rate adds **$52.82**. Terminating the run after Period 5 and applying its terminal formula to the model’s Period-5 margin and capital return reduces value by **$51.52**. The two effects are not combined. ([Pierce Research, *META DCF Valuation and Intrinsic Value*, “DCF Parameters”](https://pierce.finance/research/stocks/meta/valuation), retrieved 2026-11-24.)

Beating The Bull’s **$627.82** weighted value applies 15×, 19× and 23× multiples to 2027 EPS and deducts scenario-specific legal cash. A P/E multiple embeds discount rate, growth, reinvestment and moat assumptions simultaneously, so no one-convention bridge is possible. ([Beating The Bull, *Meta Platforms Equity Research Report*, pp. 5 and 7](https://beatingthebull.com/reports/META_Meta_Platforms_Report_7_November_2026.pdf), retrieved 2026-11-24.)

## Corrections

No outside discrepancy was supported strongly enough to change a forecast assumption, outcome, probability or value. The corrected refute-stage outcome table is carried forward unchanged.

The calculations are reproducible in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/META/META-20261124T210026Z-5a15/workings/05-compare-consensus.ps1). Its required known-value check produced:

`100 / 1.10 / 1.10 = 82.644628099174`

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | Tenet consensus (**data aggregator; lower quality**) gives rebased P1/P2 revenue of $311.470/$366.918 billion versus O1’s $299.403/$344.591 billion, but Meta gives only Q4 guidance and no FY2027 revenue outlook; Tenet consensus table and Meta CFO Outlook. | Rejected | $0.00 |
| C2 | Outside discrepancy | QSILabs (**transparent independent research; medium quality**) and Pershing Square (**investor view; medium but conflicted**) forecast exceptionally high 2027–28 spending; Meta’s commitments confirm spending risk but do not establish their capex classifications or annual paths, and O2 already captures the causal risk. | Rejected | $0.00 |
| C3 | Outside discrepancy | QSILabs used 2.633 billion shares, but that October 30 count predates full option exercise; Q3 diluted shares plus 46 million forwards and 23 million maximum preferred-conversion shares support the run’s 2.642 billion. | Rejected | $0.00 |
| C4 | Outside discrepancy | Morningstar (**high-quality secondary, but stale accessible drivers**) assumes $40 billion of compute-leasing revenue by 2030; Meta has disclosed opportunity but no contracts, pricing or revenue, so the view remains within O1 and does not establish a new moat or outcome. | Rejected | $0.00 |
| C5 | Outside discrepancy | Pershing Square argues consensus understates returns from AI investment; the claim is a supported possibility but primary evidence cannot distinguish it from O1 versus O2, whose unchanged probabilities already carry that uncertainty. | Rejected | $0.00 |
| C6 | Outside discrepancy | Morningstar, QSILabs, Beating The Bull and Pierce report $850, $520.34, $627.82 and $798.51 values using different dates and methods; the convention bridges identify methodological effects but no primary-source error in the run. | Rejected | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-24 | Outside consensus, rebased | $311.470 | $92.573 | $35.04 |
| P1 ending 2027-11-24 | Probability-weighted model | 282.083 | 70.895 | 26.83 |
| P1 ending 2027-11-24 | O1 AI Reinforcement | 299.403 | 88.559 | 33.52 |
| P2 ending 2028-11-24 | Outside consensus, rebased | $366.918 | $108.216 | $40.96 |
| P2 ending 2028-11-24 | Probability-weighted model | 306.005 | 77.064 | 29.17 |
| P2 ending 2028-11-24 | O1 AI Reinforcement | 344.591 | 109.491 | 41.44 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 ending 2027-11-24 | $4.013 | $3.064 identifiable interest-income proxy; other normalization not computable | $3.569 | $(2.619) residual, including undisclosed basis |
| P2 ending 2028-11-24 | $(1.275) | $2.951 identifiable interest-income proxy; other normalization not computable | $7.094 | $(11.320) residual, including undisclosed basis |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar $850 | Discount convention 9.32% → 8.90% | +$34.45 | WACC is not economically identical to the run’s owner-equity rate. |
| Morningstar $850 | Shares 2.642bn → 2.599bn | +$7.08 | Outside count predates the 2026 financing. |
| Morningstar $850 | Stage II fade to perpetuity in year 20 | — | Current annual RONIC and cash-flow path not disclosed. |
| QSILabs $520.34 | Discount convention 9.32% → 9.61% | $(21.01) | WACC/FCFF versus owner-cash-flow basis remains different. |
| QSILabs $520.34 | Terminal growth 3.5% → 2.5% | $(24.01) | — |
| QSILabs $520.34 | Shares 2.642bn → 2.633bn | +$1.46 | Count predates the option exercises. |
| QSILabs $520.34 | Ten-year explicit horizon | $0.00 | Both methods already use ten years. |
| QSILabs $520.34 | Unlevered FCFF and debt/asset bridge | — | Cannot isolate without simultaneously changing interest, borrowing, debt and excess-asset treatment. |
| Pierce $798.51 | Discount convention 9.32% → 8.70% | +$52.82 | Automated WACC is not the owner-equity rate. |
| Pierce $798.51 | Ten-year → five-year explicit horizon | $(51.52) | Uses the run’s Period-5 margin and `R`; Pierce’s annual cash flows are undisclosed. |
| Pierce $798.51 | Terminal growth remains 3.5% | $0.00 | — |
| Beating The Bull $627.82 | Replace DCF with 2027 scenario P/E less legal cash | — | Multiples package discount rate, horizon, growth, reinvestment and moat into one number. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| — | No outcome changed | No outcome changed | No outcome changed | No outcome changed |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Reinforcement | 0.35 | **$698.03** |
| O2 | Capacity Glut | 0.30 | **$342.32** |
| O3 | Regulated Utility | 0.20 | **$285.12** |
| O4 | Platform Displacement | 0.10 | **$100.80** |
| O5 | Capital Reset | 0.04 | **$346.77** |
| O6 | Funding Failure | 0.01 | **$0.00** |
| — | **Probability-weighted fair value** | **1.00** | **$427.98** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| — | — | No changes | No changes |