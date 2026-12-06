# Compare — Bloom Energy Corporation

**Valuation date:** November 24, 2026. **Units:** USD millions except per-share data; shares in millions. **Notation:** S = sourced, D = derived, J = judgment.

## Conclusion

The corrected probability-weighted fair value is **$40.31 per share**, up **$0.38** from Refute’s $39.93. The only applied correction restores the interest earned on the model’s required $450 million operating-cash balance. Income on the $2,036.702 million of excess cash remains excluded because that cash is separately added to equity value.

The five outcomes and their probabilities remain unchanged. Current consensus, Morningstar, Sonde and sell-side targets assume materially stronger revenue and margins, but primary evidence does not establish those paths. The November 5 NTT DATA agreement is material additional evidence for the high-growth tail, but its annual shipment schedule, pricing, cancellation rights and project economics are undisclosed. It therefore strengthens O1/O2 without distinguishing their causes or requiring a probability change.

All calculations are reproduced in [05-compare-consensus-bridge.ps1](</C:/Users/Dylan/projects/company-reports/BE/BE-20261124T210028Z-a1d6/workings/05-compare-consensus-bridge.ps1>).

## Source quality and alignment

The evidence was ranked as follows:

1. **Primary filings and counterparties:** Bloom’s Form 10-Q, earnings release and NTT DATA’s customer announcement. These settle reported figures and the existence—but not undisclosed economics—of agreements.
2. **Original named analyst research:** Morningstar. Its October 23 note supplies a $97 fair value, no-moat rating and Extreme uncertainty rating, but explicitly places the shares under review and says the estimate is expected to rise materially.
3. **Named data-provider consensus:** S&P Global Market Intelligence through Simply Wall St and StockAnalysis. These provide current aggregate estimates, but not constituent models or non-operating assumptions.
4. **Transparent independent research:** Sonde. Institutional provenance is lower, but its open DCF discloses cash flows, scenarios, rates, weights and share treatment, allowing a convention bridge.
5. **Secondhand sell-side summaries:** Investing.com’s account of Morgan Stanley. The original report was unavailable, and the summary contains an apparent misstatement of Bloom’s 2026 guidance growth, so it is not used for any model change.
6. Blogs, anonymous posts and AI summaries were not relied upon.

The S&P consensus was dated November 23–24, 2026. Morningstar’s $97 estimate was dated October 23 and under review. Sonde’s DCF was valued October 26. Sell-side price targets are one-year targets rather than present intrinsic values and generally do not disclose a reproducible cash-flow basis.

## Applied operating-cash correction

Bloom reported:

- $2,486.702 million cash and equivalents, including $2,367.804 million in money-market funds (S);
- $22.129 million Q3 interest income (S); and
- that interest income was earned on invested cash balances, primarily money-market funds (S).

[SEC, Bloom Energy 2026 Q3 Form 10-Q, balance sheet p.3, Note 4 p.15, statement of operations p.4 and MD&A “Interest Income” p.52, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm).

The model previously forecast no interest income while retaining $450 million as operating cash:

- Current cash yield: `($22.129 × 4) / $2,486.702 = 3.5596%` (D).
- Income on operating cash: `$450 × 3.5596% = $16.018 million` annually (D).
- Income still excluded with excess cash: `$2,036.702 × 3.5596% = $72.498 million` annually (D).

The $16.018 million was added to pretax income, passed through each outcome’s NOL and cash-tax schedule and subjected to the existing 0.8% NCI allocation. Because the $450 million operating minimum is fixed rather than growing, its terminal after-tax income is capitalized as a level perpetuity at `r`, not at `r-g`.

Allocating the reported money-market yield proportionally to operating and excess cash is a judgment. The correction would be smaller if the operational portion is held in non-interest-bearing accounts; Bloom does not disclose that allocation.

## Consensus comparison

### Basis and rebasing

The aggregate inputs are:

- FY2026 revenue $4,530 million and GAAP net income $830.68 million;
- FY2027 revenue $7,187 million and GAAP net income $1,498 million;
- FY2028 revenue $10,595 million and GAAP net income $2,197 million.

The rendered consensus pages round some figures. StockAnalysis provides the $4.53 billion FY2026 revenue figure, while Simply Wall St’s S&P-derived raw table supplies the later fiscal years and identifies its “earnings” series as GAAP net income through consistency with reported historical losses. Published adjusted EPS was not used. [StockAnalysis, “Bloom Energy Stock Forecast,” Financial Forecast and data-source notes, updated 2026-11-24](https://stockanalysis.com/stocks/be/forecast/); [Simply Wall St, “Bloom Energy: Future growth,” actuals and forecasts table, data as of 2026-11-23](https://simplywall.st/stocks/us/capital-goods/nyse-be/bloom-energy/future), both retrieved 2026-11-24.

The rebasing is:

- P1 revenue: `($4,530 − $3,052.256) × 37/92 + $7,187 × 328/365 = $7,052.8`.
- P2 revenue: `$7,187 × 37/365 + $10,595 × 329/366 = $10,252.5`.
- P1 net income: `($830.68 − $517.214) × 37/92 + $1,498 × 328/365 = $1,472.2`.
- P2 net income: `$1,498 × 37/365 + $2,197 × 329/366 = $2,126.8`.
- EPS is each rebased net-income figure divided by the run’s fixed 310.367 million shares.

This uses uniform daily allocation within fiscal periods. It cannot reproduce quarterly seasonality, project acceptance timing or the analysts’ own share-count assumptions.

### Interpretation

Consensus is materially above both the probability-weighted model and modal O2:

- Consensus P1 revenue exceeds O2 by $1,643.9 million and P2 by $4,045.5 million.
- Consensus GAAP net margins are approximately 20.9% and 20.7%, versus corrected O2 margins of 13.5% and 13.2%.
- Bloom has not issued 2027 guidance. Its latest primary guidance covers only FY2026: $4.4–$4.6 billion revenue and non-GAAP operating income of $960–$1,030 million. [Bloom Energy, “Third Quarter 2026 Financial Results,” guidance pp.2–3, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066890/ex991_q326financialresults.htm).

Primary evidence supports a large ramp but not the exact consensus path:

- Bloom had $5.8 billion of long-term supplier commitments, including $2.6 billion expected in 2027, but says purchases depend on production requirements and supplier timing. These are obligations and anticipated demand, not matched customer revenue. [Bloom Q3 2026 Form 10-Q, Note 13, pp.35–36, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm).
- NTT DATA announced an agreement covering 900 MW across multiple global projects with initial shipments beginning in 2027. No annual MW split, price, margin, financing structure or cancellation terms were disclosed. [NTT DATA, “Agreement with Bloom Energy for 900 MW,” opening announcement and forward-looking-statement section, November 5, 2026, retrieved 2026-11-24](https://www.nttdata.com/en-us/news/2026/ntt-data-announces-agreement-with-bloom-energy).

The faster consensus revenue path is therefore an upper tail of O1’s onsite-standard cause, not a separate outcome. The NTT agreement also fits O2 if Bloom remains one competitive equipment supplier. No probability is changed.

### Net-income gap

The identifiable basis difference is excess-cash interest excluded under valuation policy. It is estimated from the reported Q3 yield and tax-effected at O2’s modeled cash-tax rate. “Scale” applies O2’s corrected net margin to the revenue gap. “Margin” is the arithmetic remainder.

S&P does not disclose its forecast interest income, affiliate results, other income or taxes. Consequently, the margin residual includes those unknown items and is not a clean operating-margin estimate. Exact decomposition beyond the displayed basis estimate is not computable.

## New evidence and outcome completeness

The NTT agreement was absent from the earlier stages and is adopted as material evidence. It provides an independently identified international customer outside Oracle, AEP and the Brookfield financing affiliates. It does not yet establish deployment, repeat purchases, customer captivity, durable pricing or a moat.

No new outcome is needed:

- Faster NTT/Oracle/AEP deployment is a tail of O1.
- NTT deployments under competitive pricing fit O2.
- The agreement does not eliminate natural-gas permitting and emissions risk in O3.
- It is not evidence for the independent hydrogen cause in O4.
- Undisclosed cancellation and financing terms prevent it from disproving O5.

Morningstar’s no-moat rating likewise does not prove that the 25% O1 branch is invalid. The run already assigns no terminal moat to O2–O4 and zero recovery to O5; only O1 earns `R=16%`, conditional on a moat crystallizing. A 900-MW customer announcement is commercial evidence, not a barrier preventing entry or bargaining.

## Outside fair values and targets

### Morningstar

Morningstar reported a **$97 fair value**, **no economic moat** and **Extreme uncertainty** on October 23, but simultaneously placed the shares under review and said it expected to raise fair value materially. It highlighted more than $400 million growth in contract assets and uncertainty over collections. [Morningstar, Joshua Aguilar, “Bloom Energy Earnings: Revenue and Guidance Soar, While Cash Flow Conversion Is Lackluster,” Key Metrics and Bottom Line, October 23, 2026, retrieved 2026-11-24](https://www.morningstar.com/stocks/bloom-energy-earnings-revenue-guidance-soar-while-cash-flow-conversion-is-lackluster).

The working-capital concern is already represented: O2 invests $326.7 million in working capital in P1, with net operating working capital at 17% of revenue. The dated $97 estimate cannot be treated as a current post-review value.

Morningstar’s generic methodology uses FCFF and WACC, forecasts five explicit years, fades marginal ROIC toward WACC over a period tied to moat durability, and sets terminal return on new investment equal to WACC. [Morningstar, “Morningstar Rating for Stocks,” model stages and perpetuity, retrieved 2026-11-24](https://admainnew.morningstar.com/webhelp/glossary_definitions/stocks/stocksglossary_morningstar_rating_for_stocks.html). Company-specific WACC, forecasts, fade, balance-sheet adjustments and shares were unavailable, so only two generic conventions could be bridged.

### Sonde

Sonde published a **$131.33 probability-weighted value** and $130.24 modal base case as of October 26. Its model uses:

- 10% WACC and 3% terminal growth;
- a Q4 2026 stub and 2027–36 explicit forecast;
- mid-year FCFF discounting and an end-2036 terminal value;
- $6.8 billion 2027 and $9.9 billion 2028 base revenue;
- 23% long-run non-GAAP margin before 2.3% SBC;
- four going-concern scenarios weighted 25%/45%/25%/5%; and
- 301.73 million base shares when the 2030 notes remain debt.

[Sonde, “BE stock fair value: $108–164,” §§02–03, assumptions, cash-flow, equity-value and scenario tables, published October 26, 2026, retrieved 2026-11-24](https://sondemarkets.com/research/be/).

Changing only reproducible conventions takes this run from $40.31 to $30.77, not toward Sonde’s published figure. The remaining $100.56 difference is driven by operating paths, margins, cash taxes, reinvestment ratios, scenario definitions and the absence of a restructuring outcome—not by the disclosed discount-rate, timing or share conventions alone. This bridge is diagnostic and is not applied.

### Sell-side targets

S&P’s current one-year target aggregate was $282.69, ranging from $102 to $380 across 29 analysts. Morgan Stanley’s summarized target was $335 and its 2027–28 revenue estimates reportedly rose 25% and 20%, implying a 14.7× 2030 EV/EBITDA multiple. [StockAnalysis, forecast and latest analyst tables, updated November 24, 2026](https://stockanalysis.com/stocks/be/forecast/); [Investing.com, “Morgan Stanley raises Bloom Energy stock price target,” paragraphs 1–4, October 23, 2026, retrieved 2026-11-24](https://ca.investing.com/news/stock-market-news/morgan-stanley-raises-bloom-energy-stock-price-target-on-higher-shipment-forecasts-93CH-4899283).

These are one-year targets with undisclosed equity bridges and cannot be aligned to the run’s ten-year owner-cash-flow valuation. The secondary Morgan Stanley summary also describes FY2026 revenue growth as 11%, conflicting with Bloom’s reported 122% guidance-midpoint growth. No target or estimate is adopted.

### Share-count disagreement

Sonde uses 301.73 million base shares: October outstanding shares plus vested options and the 2029 notes, while excluding unvested awards because SBC is expensed. The run uses 310.367 million under its fixed-share policy.

The filing reports Q3 weighted basic shares of 294.757 million, 15.610 million dilutive options and awards, and 13.922 million convertible-note shares. Refute correctly removed the note shares because those notes remain debt in the model: `294.757 + 15.610 = 310.367`. [Bloom Q3 2026 Form 10-Q, Note 15 EPS table p.38, retrieved 2026-11-24](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm). Sonde’s alternative is shown in the bridge but does not override the stage’s fixed diluted-share convention.

## Final tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | **Primary SEC, highest quality:** the consensus-basis reconciliation exposed that the model excluded all interest income although only excess cash was separately valued; Bloom reported $22.129m Q3 interest on invested cash and $2,486.702m cash. [Q3 Form 10-Q, pp.3–4, 15 and 52](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm), retrieved 2026-11-24. | Confirmed | **+$0.38** |
| C2 | Outside discrepancy | **Primary customer release, highest quality:** NTT DATA announced a 900-MW global agreement with initial shipments in 2027, evidence omitted earlier; annual delivery and economics remain undisclosed. [NTT DATA release](https://www.nttdata.com/en-us/news/2026/ntt-data-announces-agreement-with-bloom-energy), November 5, retrieved 2026-11-24. | Confirmed | $0.00 |
| C3 | Outside discrepancy | **S&P Global aggregate through dated aggregators, medium quality:** rebased consensus revenue/net income materially exceed O2 and the weighted model, but no primary FY2027 guidance or contract economics establish those forecasts. [Simply Wall St](https://simplywall.st/stocks/us/capital-goods/nyse-be/bloom-energy/future); [StockAnalysis](https://stockanalysis.com/stocks/be/forecast/), retrieved 2026-11-24. | Rejected | $0.00 |
| C4 | Outside discrepancy | **Original named analyst research, high quality but under review:** Morningstar’s $97 fair value, no-moat and Extreme uncertainty views do not prove the conditional O1 moat probability wrong; the estimate was explicitly under review. [Morningstar October 23 note](https://www.morningstar.com/stocks/bloom-energy-earnings-revenue-guidance-soar-while-cash-flow-conversion-is-lackluster), retrieved 2026-11-24. | Rejected | $0.00 |
| C5 | Outside discrepancy | **Transparent independent DCF, lower institutional quality:** Sonde’s $131.33 weighted value mainly reflects higher revenue/margins and four going-concern cases; primary evidence does not establish those assumptions. [Sonde §§02–03](https://sondemarkets.com/research/be/), retrieved 2026-11-24. | Rejected | $0.00 |
| C6 | Outside discrepancy | **Independent DCF versus primary filing:** Sonde’s 301.73m share convention differs from the run’s 310.367m fixed diluted count; the filing supports 294.757m basic plus 15.610m awards after removing debt-note shares. [Form 10-Q, Note 15 p.38](https://www.sec.gov/Archives/edgar/data/1664703/000162828026066931/be-20260930.htm), retrieved 2026-11-24. | Rejected | $0.00 |
| C7 | Outside discrepancy | **Aggregator and secondhand sell-side summary, lower quality:** targets of $102–$380 and Morgan Stanley’s $335 target have different horizons and undisclosed bridges; the secondary summary also misstates company guidance growth. [StockAnalysis](https://stockanalysis.com/stocks/be/forecast/); [Investing.com](https://ca.investing.com/news/stock-market-news/morgan-stanley-raises-bloom-energy-stock-price-target-on-higher-shipment-forecasts-93CH-4899283), retrieved 2026-11-24. | Rejected | $0.00 |

### Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-24 | S&P consensus, rebased (D) | $7,052.8 | $1,472.2 | $4.74 |
| P1 ending 2027-11-24 | Probability-weighted corrected model (D) | $4,811.0 | $625.9 | $2.02 |
| P1 ending 2027-11-24 | O2 modal corrected model (D) | $5,408.9 | $732.6 | $2.36 |
| P2 ending 2028-11-24 | S&P consensus, rebased (D) | $10,252.5 | $2,126.8 | $6.85 |
| P2 ending 2028-11-24 | Probability-weighted corrected model (D) | $5,592.9 | $704.6 | $2.27 |
| P2 ending 2028-11-24 | O2 modal corrected model (D) | $6,207.0 | $821.4 | $2.65 |

### Gaps

*Gap is consensus GAAP net income minus corrected O2 net income.*

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 ending 2027-11-24 | $739.6 | $72.1 — excluded excess-cash interest estimate; exact consensus basis not computable | $222.7 — revenue gap × O2 net margin | $444.8 — residual; pure operating margin not computable |
| P2 ending 2028-11-24 | $1,305.3 | $70.6 — excluded excess-cash interest estimate; exact consensus basis not computable | $535.4 — revenue gap × O2 net margin | $699.3 — residual; pure operating margin not computable |

### Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Sonde probability-weighted DCF, published $131.33 | Start at corrected run | $0.00 → $40.31 | — |
| Sonde | Discount rate 9.32% → 10.00% | **−$3.43** → $36.88 | — |
| Sonde | Annual cash flow timing: period-end → mid-year; terminal remains at period 10 end | **+$0.67** → $37.55 | Exact Q4 stub/FY calendar reconstruction |
| Sonde | Owner cash flow → FCFF; deduct model debt and NCI | **−$8.61** → $28.94 | Asset-specific financing cash-flow reclassification |
| Sonde | Model net balance-sheet adjustment → Sonde’s published cash/debt/NCI convention | **+$0.97** → $29.91 | Unrounded outside balance-sheet inputs |
| Sonde | Fixed 310.367m shares → 301.73m base shares | **+$0.86** → $30.77 | Scenario-dependent conversion treatment |
| Sonde | Remaining difference to published $131.33 | — | **+$100.56 diagnostic gap:** revenue, margins, working capital, capex/D&A, cash taxes, scenario causes/weights and no restructuring outcome |
| Morningstar proprietary DCF, October 23 fair value $97 under review | Start at corrected run | $0.00 → $40.31 | — |
| Morningstar | Apply no-moat terminal convention: O1 `R` 16% → `r` | **−$0.88** → $39.43 | Full five-year no-moat fade path |
| Morningstar | Owner cash flow → FCFF at model `r`, period-end timing | **−$9.79** → $29.64 | Company WACC, explicit forecasts, fade, balance-sheet adjustments and share count; remaining $67.36 cannot be attributed |
| Sell-side price targets | No bridge applied: one-year targets are not disclosed intrinsic-value methods | — | Forecasts, target multiple selection, equity bridge, discounting and share count |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $103.69 | $74.84 | $77.63 | $81.94 |
| O2 | $37.67 | $30.02 | $28.60 | $35.33 |
| O3 | $7.61 | $7.71 | $7.08 | $3.94 |
| O4 | $57.45 | $41.98 | $38.51 | $25.68 |
| O5 | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Onsite Standard | 0.25 | $86.96 |
| O2 | Competitive Supplier | 0.45 | $33.32 |
| O3 | Gas Retreat | 0.15 | $7.68 |
| O4 | Hydrogen Pivot | 0.05 | $48.58 |
| O5 | Contract Restructuring | 0.10 | $0.00 |
| **Weighted** | **Probability-weighted fair value** | **1.00** | **$40.31** |

### Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---:|
| C1 | O1 | 0.25 -> 0.25 | $86.55 -> $86.96 |
| C1 | O2 | 0.45 -> 0.45 | $32.90 -> $33.32 |
| C1 | O3 | 0.15 -> 0.15 | $7.19 -> $7.68 |
| C1 | O4 | 0.05 -> 0.05 | $48.16 -> $48.58 |