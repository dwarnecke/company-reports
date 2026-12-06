# Compare — Shift4 Payments, Inc. (NYSE: FOUR)

Valuation date: **November 15, 2026**. This stage compares against the refute-stage value of **$85.44 per share** and its corrected diluted count of **89.122044 million shares**. All online sources were retrieved November 15, 2026 at approximately 10:31 CST.

Notation: **[S]** sourced fact; **[D]** derived amount; **[J]** judgment or estimate.

## Findings

### C1 — Operating-cash interest was omitted

The model carried **$500 million of minimum operating cash** in invested capital but forecast no interest income. That was wrong: only income on the separately valued **$742 million excess cash** should be removed.

Shift4 reported cash of $964 million, $473 million, $356 million and $1,242 million at year-end 2025 and the next three quarter-ends. It reported $20 million of interest income for the first nine months of 2026 and said that interest income primarily came from cash and equivalents. [Shift4 2026 Q1 Form 10-Q, balance sheet](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000020/four-20260331.htm); [Q2 Form 10-Q, balance sheet and MD&A “Interest income”](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000045/four-20260630.htm); [Q3 Form 10-Q, balance sheet, statement of operations and MD&A “Non-Operating Income & Expenses”](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm). **[S]**

The reproduced estimate is:

- Nine-month average cash: `(964 / 2 + 473 + 356 + 1,242 / 2) / 3 = $644m`. **[D]**
- Observed cash yield: `$20m / ($644m × 0.75) = 4.14078675%`. **[D]**
- Interest on operating cash: `$500m × 4.14078675% = $20.7039m annually`. **[D/J]**

This income was added before tax and NCI. Because the model holds operating cash at $500 million, its terminal continuation is a level perpetuity, not a growth perpetuity. The correction increases the weighted value by **$1.78 per share**, from **$85.44 to $87.22**. The estimated outcome effects are:

| Outcome | Before | After | Effect |
|---|---:|---:|---:|
| O1 | 158.39 | 160.18 | +1.78 |
| O2 | 92.16 | 93.94 | +1.78 |
| O3 | 45.40 | 47.30 | +1.89 |
| O4 | 19.62 | 21.60 | +1.98 |
| O5 | 0.00 | 0.00 | 0.00; floor still binds |
| **Weighted** | **85.44** | **87.22** | **+1.78** |

O3 and O4 gain slightly more because interest initially offsets modeled losses without a tax benefit being assumed on those losses.

### C2 — Consensus shows a period-1 earnings disagreement, not a supported model correction

MarketScreener’s current annual consensus is gross revenue of $5,043 million, $5,518 million and $6,033 million and common net income of $106 million, $165.2 million and $205 million for 2026–2028. Its 2025 historical “net income” of $79 million matches Shift4’s filed common-stockholder result, supporting use of the forecast line as common net income. [MarketScreener, “Projected Income Statement,” “Forecast Financial Ratios,” fiscal 2026–2028](https://www.marketscreener.com/quote/stock/SHIFT4-PAYMENTS-INC-107863247/finances/). **[S/inference]**

The aggregator forecasts only **74.944 million shares**, effectively the reported common shares and not the refute-stage mandatory-preferred conversion treatment. I therefore discarded its published EPS and recalculated EPS on **89.122044 million shares**. **[D]**

After rebasing annual consensus to the model’s dates:

- Period 1 consensus common net income is **$157.74 million**, versus O2’s corrected **$87.46 million**.
- Period 2 consensus is **$200.05 million**, versus O2’s **$199.41 million**.

The period-1 difference chiefly resides in the residual operating-margin, depreciation, tax, preferred-dividend and attribution assumptions. The aggregator does not publish enough line-level reconciliation to determine which assumption is responsible. Consensus is an outside forecast, not primary evidence, so no operating assumption or probability changes.

### C3 — Outside free-cash-flow figures use an incompatible reinvestment definition

MarketScreener forecasts only $20.45 million of 2027 “CAPEX” and $19 million in 2028 while forecasting $514.9 million and $616.9 million of free cash flow. Its capex series appears to capture a narrow reported property-and-equipment line. [MarketScreener, “Cash Flow Forecast,” fiscal 2027–2028](https://www.marketscreener.com/quote/stock/SHIFT4-PAYMENTS-INC-107863247/finances/). **[S/J]**

Shift4’s filed first-nine-month 2026 investment included:

- Equipment acquired for lease: $96 million
- Capitalized software: $90 million
- Property and equipment: $17 million
- Sponsor-bank deposits: $13 million
- Residual-commission buyouts: $4 million

The first three total **$203 million of capex**, and the latter two are separately identified reinvestment under the owner-cash policy. [Shift4 Q3 2026 shareholder letter, cash-flow statement](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm), cash-flow table. **[S/D]**

Accordingly, the aggregator’s free cash flow and DCFs based on conventional reported FCF cannot replace the owner-cash bridge.

### C4 — TGM’s DCF difference is methodological

TGMCharts reports a two-stage DCF base value of $25.17 using 18% initial FCF growth, an 11% discount rate and 2.5% terminal growth. Its range is $12.68–$39.37. [TGMCharts, “Shift4 Payments DCF Model,” scenario table](https://tgmcharts.com/stocks/FOUR/dcf/). This is an aggregator/model-site source, below filings and full sell-side research in quality.

One-at-a-time diagnostics using this run’s owner-cash schedules produce:

- Change only `r` from 9.56% to 11%: **$68.07**, an effect of **−$19.15**.
- Change only terminal growth to 2.5%: **$75.09**, an effect of **−$12.13**.

These effects are not additive. TGM’s FCF basis and growth path cannot be aligned to the policy’s common-net-income owner-cash bridge from the disclosed information, so its $25.17 is not adopted.

### C5 — MCH’s current DCF uses an exit multiple and a different discount convention

MCH Analysis reports a $22.07 five-year DCF using a 9% WACC and an 8× exit multiple; it separately blends that DCF with market-multiple and simulated values. [MCH Analysis, “Shift4 Payments Inc — 2026 Research,” Valuation Triangulation, Sensitivity and Model Appendix](https://www.mchanalysis.com/research/four-research-2026.html). This is independent blog/automated-style research and ranks below sell-side work and primary evidence.

Changing only this run’s equity hurdle to 9% produces **$97.67**, an effect of **+$10.45**. The five-year 8× terminal cannot be reproduced reliably because the outside report does not establish whether the multiple applies to EBITDA, EBIT or another metric consistently with its DCF schedule. Neither convention is adopted.

### C6 — Simply Wall St is an unresolved coverage gap

Simply Wall St publishes a future-cash-flow value of **$29.49**, but its accessible company page does not disclose the company-specific discount rate, explicit forecast cash flows, terminal growth, terminal return or share count. [Simply Wall St, “Shift4 Payments Valuation,” Future Cash Flow Value](https://simplywall.st/stocks/us/diversified-financials/nyse-four/shift4-payments/valuation). It is therefore not bridgeable beyond noting that it uses a DCF.

Full B. Riley and William Blair models were also inaccessible. Secondary summaries identify reduced guidance, Global Blue strategy clarity and synergies as decisive issues, all of which were already tested against primary company evidence. [Investing.com summary of B. Riley’s post-Q3 note](https://www.investing.com/news/analyst-ratings/briley-cuts-shift4-payments-stock-price-target-on-lowered-guidance-93CH-5006998); [Payments Dive, “Shift4 signals caution”](https://www.paymentsdive.com/news/shift4-signals-caution-retail-restaurants-travel/873947/). Ratings and price targets were excluded.

### C7 — The outside-topic table missed the Bilt alliance

The earlier outside-topic table was incomplete. On November 10, before the valuation date, Shift4 and Bilt announced that Shift4’s payments, restaurant and venue products would connect with Bilt Neighborhood OS. Bilt reported more than 8 million members, 50,000 merchant partners and participation in one-quarter of U.S. apartment buildings. [Shift4, “Shift4 Joins the Bilt Neighborhood,” paragraphs under “Unlocking Neighborhood Spending Power”](https://investors.shift4.com/news-events/press-releases/detail/311/shift4-joins-the-bilt-neighborhood-to-connect-payments-and-loyalty-through-bilt-neighborhood-os-for-sports-teams-and-merchants). **[S]**

The announcement supplies no revenue, payment volume, pricing, minimum commitment, implementation schedule or exclusivity. Bilt’s broader announcement also names other payments and commerce participants, including Adyen, Clover and Verifone. [Bilt, “Introducing Bilt Neighborhood OS,” partner list](https://newsroom.biltrewards.com/introducing-bilt-neighborhood-os). **[S]**

The alliance is added as a condition inside O1 and O2, with **no probability or value change**. It is distribution evidence, not a demonstrated moat or signed economic contribution.

## Corrections and comparison

The applied corrections are:

1. Add interest on the $500 million operating-cash balance to every forecast period and as a level terminal stream.
2. Add the Bilt alliance to the outside-topic mapping without assigning unsupported economics.
3. Keep all five outcomes and probabilities unchanged.

The revised probability-weighted value is **$87.22 per share**. The external revenue and earnings forecasts, external DCF conventions and sell-side topics do not supply primary evidence warranting another model change.

### Consensus alignment method

The annual consensus was rebased as follows:

- Period 1, ending November 15, 2027: `46/365 × FY2026 + 319/365 × FY2027`.
- Period 2, ending November 15, 2028: `46/365 × FY2027 + 320/366 × FY2028`.
- EPS: rebased common net income divided by **89.122044 million corrected diluted shares**.

This is a calendar-day allocation; exact quarterly seasonality is unavailable for every required series. All consensus values are diagnostics.

The period-1 O2 gap decomposes as:

- Net-income gap: `$157.7392 − $87.4600 = $70.2792m`.
- Basis: **$3.4184m**, the after-tax/NCI difference between the consensus and O2 aggregate net non-operating financing lines.
- Scale: `(5,458.1370 − 5,352.9367) × O2 1.634% net margin = $1.7188m`.
- Margin/residual: `$70.2792 − $3.4184 − $1.7188 = $65.1420m`.

For period 2:

- Gap: **$0.6411m**
- Basis: **$5.4811m**
- Scale: **$8.1770m**
- Margin/residual: **−$13.0170m**

Preferred-dividend timing, forecast NCI, acquisition-accounting detail and the consensus tax bridge are not separately disclosed. Their effects are therefore not computable and remain inside the labeled margin residual.

The reproducible calculations are in [05-compare-reconcile.ps1](C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261115T151639Z-696f/workings/05-compare-reconcile.ps1), SHA-256 `97BF21A506282DFDC80F67ECA7DD75F781ADDCAAA015FAAAD79BBF8356967032`.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | The model carried $500m operating cash but no interest income. Shift4 reported $20m nine-month interest income, primarily from cash; quarter-end balances derive a 4.1408% yield and $20.7039m annual operating-cash income. Add it before tax/NCI and capitalize the terminal component as a level perpetuity. | **Confirmed** | **Yes** | O1 **+$1.78**; O2 **+$1.78**; O3 **+$1.89**; O4 **+$1.98**; O5 **$0.00 floor**; weighted **+$1.78**. Estimates based on observed yield |
| **C2** | Outside discrepancy | MarketScreener consensus, an aggregator source, implies period-1 revenue/common NI of $5,458.14m/$157.74m versus O2’s $5,352.94m/$87.46m, but period-2 common NI is $200.05m versus $199.41m. Its forecast share count is only 74.944m, so EPS was rebased to 89.122044m. | **Unresolved** | **No** | Cannot compute a valuation effect: the outside forecast supplies no complete owner-cash, reinvestment, financing or terminal path |
| **C3** | Outside discrepancy | MarketScreener forecasts only $20.45m/$19m capex in 2027/2028 and much higher conventional FCF. Shift4’s primary filing shows leased equipment, software, PP&E and other reinvestment far above that narrow capex series. Reject its FCF as a substitute for policy owner cash. | **Rejected** | **No** | Cannot compute: the outside FCF construction and omitted reinvestment schedule are undisclosed |
| **C4** | Outside discrepancy | TGMCharts’ aggregator DCF is $25.17 using 11% discount and 2.5% terminal growth on a different FCF basis. One-at-a-time model diagnostics are −$19.15 for 11% and −$12.13 for 2.5% terminal growth. | **Rejected** | **No** | No single effect; diagnostic effects are convention changes and cannot be combined with the undisclosed outside cash-flow basis |
| **C5** | Outside discrepancy | MCH’s lower-quality independent report uses a 9% WACC, five-year horizon and 8× exit multiple. A 9% rate alone changes this model by +$10.45, but the outside terminal metric is not sufficiently specified. | **Rejected** | **No** | No single effect; rate-only diagnostic **+$10.45**, while horizon/multiple effect is not computable |
| **C6** | Outside discrepancy | Simply Wall St publishes a $29.49 DCF but withholds the company-specific schedules and assumptions needed for a bridge; complete B. Riley and William Blair models were also inaccessible. | **Unresolved** | **No** | Cannot compute because discount, cash-flow, terminal and share conventions are unavailable |
| **C7** | Outside discrepancy | The November 10 Shift4–Bilt alliance was absent from the earlier topic table. Primary announcements establish the collaboration but disclose no economics or exclusivity. Add it as a condition of O1/O2, not a new outcome or moat. | **Confirmed** | **Yes** | O1 **$0.00**; O2 **$0.00**; O3–O5 **$0.00**; weighted **$0.00** |

## Consensus

USD millions except EPS; all EPS recalculated on 89.122044 million shares.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| **1 — 2027-11-15** | Consensus, rebased | 5,458.14 | 157.74 | 1.77 |
| **1 — 2027-11-15** | Probability-weighted model | 5,201.88 | (21.51) | (0.24) |
| **1 — 2027-11-15** | O2 Federated Durability | 5,352.94 | 87.46 | 0.98 |
| **2 — 2028-11-15** | Consensus, rebased | 5,970.17 | 200.05 | 2.24 |
| **2 — 2028-11-15** | Probability-weighted model | 5,550.81 | 94.92 | 1.07 |
| **2 — 2028-11-15** | O2 Federated Durability | 5,735.01 | 199.41 | 2.24 |

## Gaps

Consensus common net income minus O2 common net income; USD millions.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| **1 — 2027-11-15** | 70.28 | 3.42 from aggregate net financing lines; preferred/NCI detail not separately computable | 1.72 | 65.14 residual |
| **2 — 2028-11-15** | 0.64 | 5.48 from aggregate net financing lines; preferred/NCI detail not separately computable | 8.18 | (13.02) residual |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| 2026 guidance reduction and mid/high-single-digit 2027 organic framework | O2; conditions O1/O4 | Already weighed: Q3 letter and call | Already embedded; no change |
| Global Blue cross-sell, synergy definitions and strategy clarity | O1 versus O2; failure contributes to O3/O4 | Already weighed; outside criticism is consistent with the unreconciled $50m/$70m/$80m definitions | No additional change |
| Japan refund reform | O3; conditions O1/O2 | Already weighed against Japan NTA rules and management’s early implementation comments | No change before post-reform evidence |
| Travel disruption and weak restaurant same-store sales | Conditions O1–O5 | Already weighed; not a separate long-term mechanism | Persistent damage would shift evidence toward O3/O4 |
| Merchant incentives, subscription pricing and fee complaints | O4; conditions O1/O2 | Already weighed; company reports subscription/other revenue down 10%, while individual complaints remain unverified | Adoption of company-wide churn would lower O1/O2 and raise O4, but current evidence does not establish it |
| Toast, Square, Clover and other platform competition | O4; conditions O2 | Already weighed | No change while Shift4 organic payments growth remains positive |
| Enterprise wins and $32bn backlog | O1/O2 | Already weighed; contribution and cancellation economics remain absent | Realized owner cash would support O1 |
| Shift4 One rollout and Global Blue merchant conversion | O1 versus O2 | Already weighed; 15-country presence but no country economics | No change |
| Low-50s adjusted EBITDA-margin aspiration | O1 condition | Already weighed; non-GAAP margin is not owner-cash margin | No direct adoption |
| Paramount/A2A acquisition | Conditions O1/O2/O4 | Already weighed; no audited standalone cash flow | No value until contribution and purchase funding are measurable |
| Repurchases, leverage and 2032–2033 maturities | O5; conditions O1/O2 | Already weighed | No change; liquidity currently prevents raising O5 |
| Bilt Neighborhood OS alliance | O1/O2 | **Missing previously; now added.** Signed partnership but no volume, revenue, exclusivity or minimum commitment | Topic mapping only; $0 value and no probability change |
| Regulatory, interchange, cyber and network shocks | Conditions every outcome | Already weighed | No standalone outcome because consequences depend on persistence and affected business |
| CEO/CFO transition and capital-allocation discipline | Conditions O1/O2/O4 | Already weighed | No change absent execution evidence |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| **TGMCharts base DCF: $25.17** | Model `r` 9.56% → 11% | **−$19.15**, model diagnostic becomes **$68.07** | Outside FCF basis and full 18%-fade schedule |
| **TGMCharts base DCF: $25.17** | Outcome terminal growth → 2.5% | **−$12.13**, model diagnostic becomes **$75.09** | Interaction with its discount rate and outside FCF basis |
| **MCH five-year/8× DCF: $22.07** | Model `r` 9.56% → reported 9% WACC | **+$10.45**, model diagnostic becomes **$97.67** | Five-year truncation and 8× terminal because the applicable terminal metric is not established |
| **MCH blended value: $41.59** | None | — | Market-multiple, simulated and scenario anchors cannot be reproduced from this run’s owner-cash drivers |
| **Simply Wall St future-cash-flow value: $29.49** | None | — | Company-specific discount rate, forecast cash flows, horizon, terminal assumptions and share count are inaccessible |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | Integrated Flywheel | 23% | **$160.18** |
| **O2** | Federated Durability | 44% | **$93.94** |
| **O3** | TFS Reset | 10% | **$47.30** |
| **O4** | Core Erosion | 20% | **$21.60** |
| **O5** | Refinancing Break | 3% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$87.22** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| **C1** | O1 | 23% → 23% | $158.39 → **$160.18** |
| **C1** | O2 | 44% → 44% | $92.16 → **$93.94** |
| **C1** | O3 | 10% → 10% | $45.40 → **$47.30** |
| **C1** | O4 | 20% → 20% | $19.62 → **$21.60** |
| **C1** | O5 | 3% → 3% | $0.00 → **$0.00** |
| **C7** | O1 | 23% → 23% | $160.18 → **$160.18** |
| **C7** | O2 | 44% → 44% | $93.94 → **$93.94** |