# PayPal Holdings, Inc. (NASDAQ: PYPL) — Compare

**Valuation date: 24 November 2026. Units: USD millions except per-share figures.**

## Conclusion

Outside research does not establish a correction to the refute-stage valuation. Probability-weighted fair value remains **$91.98 per share**.

The principal comparison findings are:

- Rebased consensus revenue is within $79 million of outcome B in both periods. Consensus therefore represents approximately the model’s most likely operating path, not a missing outcome.
- Consensus net income is $199 million above B in period 1 and $92 million below B in period 2. Most of the apparent difference comes from consensus’s more favorable EBIT-to-EBT bridge. After isolating that basis difference, consensus assumes lower operating profitability, particularly in period 2.
- Bearish sell-side views emphasize 1%–2% branded-checkout growth and greater 2027 investment. Those facts are confirmed by PayPal, but they already determine the distinction between outcomes B and C.
- Morningstar’s narrow-moat view fits the existing outcome set: A and B retain different barriers, while C values their failure.
- Outside DCFs beginning with CFO less capex materially overstate owner cash flow under this run’s policy because they do not fully deduct credit, working-capital and other reinvestment.
- Outside EPS-based values generally assume a shrinking share count. Rebased consensus EPS below uses this run’s constant 839.658 million shares, as required by the model policy.

All outside fair values and targets remain diagnostics and were not inserted into the DCF.

---

## Source-quality ranking

1. **PayPal filings and filed earnings releases — primary, highest quality.** These settle reported revenue, earnings, cash flows, debt, cash and investments, shares and company guidance.
2. **PayPal’s company-hosted earnings transcript — primary management evidence.** Reliable for what management said and planned, but not proof that the plan will succeed.
3. **Morningstar analyst research — high-quality outside opinion.** It identifies its analyst, moat classification and uncertainty assessment, although its full cash-flow schedule and discount-rate bridge are not public.
4. **S&P Global consensus displayed by MarketScreener and Simply Wall St — medium-high for aggregated estimates.** The underlying analyst models and individual accounting definitions are unavailable.
5. **Sell-side research summarized by Reuters, The Fly or Investing.com — medium.** The summaries identify the analyst’s thesis, but the full reports and calculation schedules were not available.
6. **Axios and other established financial press — medium for reported transaction events.** The takeover reporting relied on unnamed sources and was not confirmed in a PayPal filing.
7. **Independent research reports such as Moschovakis Capital — low to medium.** The method is stated, but some balance-sheet and share-count figures are incomplete or stale.
8. **Mechanical valuation aggregators and automated DCFs — low.** Their formulas are useful diagnostics, but reinvestment definitions, detailed forecast schedules and quality controls are incomplete.
9. **Blogs, forums and AI summaries — lowest.** None was used to settle a finding.

---

## Date and basis alignment

### Consensus source

S&P Global consensus, displayed as of 23–24 November 2026, was:

| Fiscal year | Revenue | EBIT | EBT | Net income |
|---|---:|---:|---:|---:|
| FY2026E | $34,534 | $6,133 | $5,506 | $4,444 |
| FY2027E | $35,910 | $5,969 | $5,817 | $4,621 |
| FY2028E | $37,529 | $5,934 | $5,894 | $4,642 |

Sources: MarketScreener, [PayPal financial estimates](https://www.marketscreener.com/quote/stock/PAYPAL-HOLDINGS-INC-23377703/finances/), projected income statement; Simply Wall St, [PayPal future growth](https://simplywall.st/stocks/us/diversified-financials/nasdaq-pypl/paypal-holdings/future), “Actuals and forecasts”; retrieved 24 November 2026. These are outside sourced estimates.

Consensus headline EPS is often non-GAAP: Yahoo and StockAnalysis displayed $5.58 for FY2026 and approximately $5.90 for FY2027. Those figures are not comparable with the model’s GAAP, post-SBC net income and therefore were not used in the consensus table.

### Period rebasing

The model’s periods end on 24 November, while consensus uses calendar fiscal years. Consensus was rebased as:

\[
P1=\frac{37}{365}FY2026+\frac{328}{365}FY2027
\]

\[
P2=\frac{37}{365}FY2027+\frac{328}{365}FY2028
\]

EPS was then recomputed using the model’s constant **839.658 million diluted shares**, rather than consensus’s implicit declining share count.

The probability-weighted model includes:

- A at 0.25
- B and D at a combined 0.49 because D follows B before a transaction
- C at 0.25
- E at 0.01 with zero going-concern revenue and net income

The calculation uses decimal arithmetic and is reproducible in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/PYPL/PYPL-20261124T210034Z-cbe9/workings/05-compare-consensus.ps1). Its 37 + 328 = 365 period check and repeated-multiplication 1.10² = 1.21 check both passed.

---

## Consensus discrepancy

### Revenue

Rebased consensus revenue is:

- P1: **$35,770.52 million**, only $78.26 million below B.
- P2: **$37,364.88 million**, only $78.75 million below B.

This is immaterial relative to PayPal’s revenue base. Consensus therefore describes approximately the scale of outcome B.

The probability-weighted model is lower because it includes C’s contraction and the 1% distress probability:

- P1: **$35,273.74 million**
- P2: **$36,659.31 million**

### Net-income gap decomposition

The gap is defined as consensus net income minus B net income.

#### Basis

Consensus’s forecast EBIT-to-EBT bridge is substantially more favorable than the model’s debt-interest-only bridge:

- P1 consensus net non-operating result is approximately **-$200 million**, versus approximately **-$520 million** in B.
- P2 consensus net non-operating result is approximately **-$51 million**, versus approximately **-$563 million** in B.

After applying the model’s 21% tax rate, this contributes:

- P1: **+$252.60 million**
- P2: **+$404.32 million**

The source does not separately publish forecast interest income, strategic-investment gains or other non-operating items, so those components cannot be split further. PayPal reported $336 million of interest income, $375 million of interest expense and $181 million of strategic-investment losses during 9M2026, demonstrating why the EBIT-to-EBT line can vary materially.

Source: PayPal, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm), Note 7, “Other income (expense), net,” p.18; retrieved 24 November 2026.

#### Scale

The revenue gap multiplied by B’s net margin produces:

- P1: **-$9.61 million**
- P2: **-$9.95 million**

#### Margin

The residual margin component is:

- P1: **-$43.70 million**
- P2: **-$486.19 million**

Consensus therefore assumes slightly lower operating profitability in P1 and materially lower profitability in P2, offset by its more favorable non-operating bridge. That is a future judgment, not a reported fact.

PayPal’s primary evidence supports uncertainty in both directions:

- GAAP Q3 operating margin fell to 16.3%.
- Branded-checkout TPV remained in a 1%–2% range for four quarters.
- Management intends to increase transaction-margin and operating-expense investment in 2027.
- Management also reported double-digit Venmo and Braintree TPV growth, profitable Braintree wins, improving value-added-service attachment and cost savings.

Source: PayPal, [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000086/pypl3q-26earningsrelease.htm), pp.1–2; [Q3 2026 earnings transcript](https://s205.q4cdn.com/875401827/files/content_files/PYPL-3Q-26-Earnings-Transcript.pdf), pp.3–7 and 14–16; retrieved 24 November 2026.

The consensus discrepancy is rejected as a correction. Its operating path is already represented principally by B, with the more pessimistic margin view represented by C.

---

## Outside operating views

### Bearish sell-side research

Barclays downgraded PayPal after Q3, citing slowing online branded checkout, secular pressure from Apple Pay and Shop Pay, and transaction-margin pressure. Its reported estimate placed branded checkout at 1% growth and approximately flat excluding Venmo.

Monness Crespi’s reported FY2027 EPS estimate was 7% below consensus despite aggressive repurchase assumptions. It cited declines in PayPal product-and-service transaction revenue being offset by Braintree and Venmo and the increase in loans and interest receivable.

Sources: Investing.com, [“Barclays cuts PayPal stock rating on slowing checkout growth”](https://www.investing.com/news/analyst-ratings/barclays-cuts-paypal-stock-rating-on-slowing-checkout-growth-93CH-4981722), 29 October 2026; The Fly/TipRanks, [“Monness downgrades PayPal to Sell”](https://www.tipranks.com/news/the-fly/monness-downgrades-paypal-to-sell-sees-downside-to-street-estimates-thefly-news), November 2026; retrieved 24 November 2026. These are secondary summaries of sell-side opinions.

PayPal confirms the underlying operating facts: branded checkout remained at 1%–2%, Braintree and Venmo offset some weakness, and 2027 will require further investment. It does not confirm that the analysts’ exact earnings forecasts will occur.

These arguments already determine B versus C:

- Continued weak checkout with successful diversification drives B.
- Checkout and processing economics deteriorating faster than Venmo and financial services can compensate drives C.

No probability rationale is missing, so the discrepancy is rejected.

### Morningstar

Morningstar values PayPal at **$80 per share**, classifies it as a **narrow-moat** company and assigns **high uncertainty**. Its stated thesis is modest growth and stable long-run margins despite competitive pressure. Its $80 estimate is described as equivalent to approximately 14.9 times its projected 2026 adjusted EPS.

Sources: Morningstar, [“The Best Financial-Services Stocks to Buy”](https://www.morningstar.com/stocks/best-financial-services-stocks-buy), November 2026, PayPal section; [“PayPal: Stripe and Advent Reportedly Make an Offer”](https://www.morningstar.com/stocks/paypal-stripe-advent-reportedly-make-an-offer), 15 July 2026; retrieved 24 November 2026.

The moat view does not contradict the model:

- A assumes the checkout, data, regulatory and scale barriers remain effective.
- B assumes customer captivity weakens but licenses, integrations and processing scale retain a narrower barrier.
- C assumes those barriers cease protecting excess returns.

Morningstar does not disclose enough of its current annual cash-flow schedule, reinvestment, discount rate or moat life to reproduce a full bridge. Its value cannot change the model, and its moat opinion identifies no barrier omitted from research. The discrepancy is rejected.

### Independent earnings-multiple research

Moschovakis Capital published a **$72.50** fair value based on **13 times FY2026 non-GAAP EPS of $5.58**. Its longer scenario assumes 4.5% revenue growth, an 18%–19% operating margin, 3% annual share reduction and a 13-times terminal multiple.

Source: Moschovakis Capital, [“PayPal Holdings Equity Research Report”](https://moschovakiscapital.com/wp-content/uploads/2026/11/PYPL_research.pdf), 11 November 2026, pp.5–6 and 12; retrieved 24 November 2026.

The report’s operating assumptions resemble A/B, but its per-share growth depends materially on repurchases. The run’s policy requires constant shares and owners to fund shortfalls without issuance, so the multiple method is not adopted.

The report also used 837 million shares and $10.28 billion of cash while omitting part of PayPal’s investments. PayPal instead reported exactly 830.658 million basic shares on 21 October and $15.1 billion of cash, equivalents and investments at 30 September. Those outside balance-sheet figures are not used.

### Automated cash-flow valuations

Fundamentalytics reports an approximately **$130 DCF value**. Its starting point is $5.7 billion of “free cash flow after stock pay,” with after-tax interest added back. It forecasts five years of cash-flow growth, fades to 2.5%, and discounts FCFF at 8.5%.

Source: Fundamentalytics, [PayPal valuation](https://fundamentalytics.com/stocks/pypl/), “Valuation models” and “What moves the value,” updated 11 November 2026; retrieved 24 November 2026.

This differs from the run in two material ways:

1. Changing only the discount rate from 9.32% to 8.50%, while retaining the run’s cash flows and outcome probabilities, raises value from $91.98 to **$103.66**, not $130.
2. The outside starting cash flow is close to CFO less capex. Under the run’s owner-cash-flow policy, credit receivable investment, working capital and acquisitions must also be funded.

For the TTM period:

\[
NI + D\&A-capex-WC\ investment-credit\ investment-acquisitions
\]

\[
=4{,}727+969-794-(-951)-2{,}507-122
=\mathbf{3{,}224}
\]

Before permitted net borrowing, this is materially below the approximately $5.7–$6.3 billion outside FCF measures. The difference is not an arithmetic error in either presentation; it is a cash-flow-definition discrepancy. Owner cash flow is the required basis for this run, so the outside value is rejected.

ChartMill reports **$79.17**, using a 9.9% discount rate, 5.1% growth, a 37.5% ROIC, a 15-year model with a five-year fade and a calculated 13.87-times fair forward P/E. Changing only the model’s rate to 9.9% produces **$85.31**. The remaining difference comes from ChartMill’s single-path growth, ROIC and multiple conventions, which do not map to the probability-weighted owner-cash-flow model.

Source: ChartMill, [PayPal fair-multiple model](https://www.chartmill.com/stock/quote/PYPL/fair-multiple), inputs section; retrieved 24 November 2026.

Neither automated method supplies primary evidence that changes an operating outcome, probability or reinvestment requirement.

---

## Strategic transaction view

Axios and Bloomberg reported that Stripe and Advent ended a proposed acquisition effort after a reported $60.50-per-share offer. Morningstar also treated the deal as uncertain and retained its standalone value.

Source: Axios, [“Stripe and Advent end PayPal pursuit”](https://www.axios.com/2026/08/28/stripe-advent-end-paypal-pursuit), 28 August 2026; [“Why the PayPal takeover fell apart”](https://www.axios.com/2026/09/01/paypal-takeover-stripe-advent), 1 September 2026; retrieved 24 November 2026.

PayPal filed no definitive agreement or transaction terms. The weigh stage already knew the consortium had withdrawn and assigned only 0.04 to a future strategic sale. The reported price is not a valuation input. The discrepancy is rejected and D remains unchanged.

---

## Corrections

No outside discrepancy is adopted. Therefore:

- Outcome definitions are unchanged.
- Probabilities remain unchanged.
- Per-share values remain unchanged.
- No sensitivity needs to be rerun.
- Probability-weighted fair value remains **$91.98 per share**.

---

## Required tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | **Medium-high quality:** S&P Global consensus via MarketScreener and Simply Wall St places rebased revenue close to B but has different net income; primary PayPal evidence supports both investment pressure and diversified contribution. | Rejected | $0.00/share |
| C2 | Outside discrepancy | **Medium quality:** Barclays and Monness summaries argue checkout and FY2027 earnings will be weaker; PayPal confirms 1%–2% branded growth and 2027 investment, but these already distinguish B from C. | Rejected | $0.00/share |
| C3 | Outside discrepancy | **High outside quality:** Morningstar’s $80 narrow-moat, high-uncertainty view assumes modest growth and stable margins; it identifies no moat or operating cause absent from A–C. | Rejected | $0.00/share |
| C4 | Outside discrepancy | **Low quality/mechanical:** Fundamentalytics’ approximately $130 DCF starts with FCFF near CFO less capex and an 8.5% rate; primary cash flows show material credit, working-capital and other reinvestment omitted from that starting measure. | Rejected | $0.00/share |
| C5 | Outside discrepancy | **Low quality/mechanical:** ChartMill’s $79.17 fair-multiple value uses 9.9%, 5.1% growth, 37.5% ROIC and a 13.87-times forward multiple; these are different conventions, not primary evidence against the model. | Rejected | $0.00/share |
| C6 | Outside discrepancy | **Low-medium quality:** Moschovakis Capital’s $72.50 value uses 13 times non-GAAP EPS and continued share shrinkage; those conventions conflict with the run’s GAAP owner-cash-flow and constant-share policies. | Rejected | $0.00/share |
| C7 | Outside discrepancy | **Medium quality:** Axios/Bloomberg reported that a $60.50 transaction effort ended; no definitive agreement was filed, and D already reflects only a small future-transaction probability. | Rejected | $0.00/share |
| C8 | Outside discrepancy | **Mixed quality:** outside models use basic, weighted-average or forecast declining shares; the 10-Q establishes 830.658 million basic shares, while the run consistently uses its 839.658 million current diluted estimate and holds it constant by policy. | Rejected | $0.00/share |

### Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 24 Nov. 2027 | Consensus, rebased to run dates and shares | $35,770.52 | $4,603.06 | $5.48 |
| P1 ending 24 Nov. 2027 | Probability-weighted model | $35,273.74 | $4,301.45 | $5.12 |
| P1 ending 24 Nov. 2027 | B — most likely outcome | $35,848.78 | $4,403.77 | $5.24 |
| P2 ending 24 Nov. 2028 | Consensus, rebased to run dates and shares | $37,364.88 | $4,639.87 | $5.53 |
| P2 ending 24 Nov. 2028 | Probability-weighted model | $36,659.31 | $4,544.44 | $5.41 |
| P2 ending 24 Nov. 2028 | B — most likely outcome | $37,443.63 | $4,731.69 | $5.64 |

### Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1, consensus minus B | +$199.29 | +$252.60 | -$9.61 | -$43.70 |
| P2, consensus minus B | -$91.82 | +$404.32 | -$9.95 | -$486.19 |

### Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar — $80 | Replace the probability-weighted owner-cash-flow DCF with Morningstar’s narrow-moat standalone value, equivalent to about 14.9 times its projected adjusted FY2026 EPS. | -$11.98 | Morningstar’s current annual cash flows, discount rate, explicit horizon, reinvestment and moat-life assumptions are not public. |
| Moschovakis — $72.50 | Replace the DCF with 13 times FY2026 non-GAAP EPS of $5.58; published result is rounded. | -$19.48 | No owner-cash-flow or discount-rate bridge is supplied; the method also assumes declining shares. |
| Fundamentalytics — rate step | Change only the run’s discount rate from 9.32% to Fundamentalytics’ 8.50%; retain all run cash flows and outcomes. | +$11.68, to $103.66 | — |
| Fundamentalytics — remaining method | Replace owner cash flow and the ten-year outcome schedules with $5.7 billion FCFF, five-year growth of 4.2%, 4.6% and then about 5%, followed by 2.5% terminal growth; reported endpoint about $130. | Reported residual +$26.34; total +$38.02 | Exact annual FCFF, reinvestment, cash, debt and share schedules are not published. |
| ChartMill — rate step | Change only the discount rate from 9.32% to 9.90%; retain the run’s outcome cash flows. | -$6.67, to $85.31 | — |
| ChartMill — remaining method | Replace the outcome DCF with its 15-year fair-forward-P/E model using 5.1% growth, 37.5% ROIC and a five-year fade; reported endpoint $79.17. | Reported residual -$6.14; total -$12.81 | The proprietary mapping from growth, ROIC and risk inputs to 13.87 times forward earnings is not published. |
| Fair Price Index — $74.51 | Replace the DCF with a blend of 50% DCF, 30% relative valuation and 20% consensus. | -$17.47 | Component values and a complete cash-flow schedule are not disclosed; consensus and peer values are prohibited as DCF inputs in this run. |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| — | — | — | — | No outcome changed, so no sensitivity was restated. |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Checkout compounds | 0.25 | $133.38 |
| B | Platform adapts | 0.45 | $94.96 |
| C | Moat erodes | 0.25 | $48.41 |
| D | Ownership change | 0.04 | $94.96 |
| E | Financial distress | 0.01 | $0.00 |
| **Total / weighted value** |  | **1.00** | **$91.98** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| None adopted | — | 1.00 → 1.00 | $91.98 → $91.98 |