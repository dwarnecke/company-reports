# Shift4 Payments, Inc. (NYSE: FOUR) — Refutation

**Valuation date:** November 24, 2026  
**Corrected probability-weighted value:** **$52.29 per share**, versus **$51.75** modeled.  
**Change:** **+$0.54 per share**, entirely from correcting the timing of the $633 million 2027 convertible-note repayment. Outcome probabilities are unchanged.

Notation: **[S]** sourced; **[D]** derived; **[J]** judgment. Monetary figures are USD millions unless stated otherwise.

The independent decimal-arithmetic reproduction is in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/FOUR/FOUR-20261124T210018Z-c3f8/workings/04-refute-recompute.ps1). It imports nothing from the model script, builds discount factors by repeated division, and first verifies `100 × 1.10 × 1.10 = 121.00`.

## Sources checked

- **S1:** Shift4 Payments, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000010/four-20251231.htm), filed February 27, 2026: Consolidated Statements of Operations, pp. 81–82; Cash Flows, pp. 85–86; Debt, pp. 104–105; Preferred Stock, pp. 118–119; Competition and Risk Factors, pp. 9 and 19–22. Retrieved November 24, 2026.
- **S2:** Shift4 Payments, [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000051/four-20260930.htm), filed November 5, 2026: financial statements pp. 4–8; debt Note 5 pp. 12–13; D&A and SBC Notes 12–13 pp. 16–18; contingent consideration Note 15 pp. 19–20; Paramount disclosure p. 24; Liquidity pp. 33–35. Retrieved November 24, 2026.
- **S3:** Shift4 Payments, [Q3 2026 Shareholder Letter](https://www.sec.gov/Archives/edgar/data/1794669/000179466926000049/ex991q3.htm), pp. 4–5, 11–13 and 18–20, furnished November 5, 2026. Retrieved November 24, 2026.
- **S4:** U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 24, 2026 row. Retrieved November 24, 2026.
- **S5:** Aswath Damodaran, NYU Stern, [Implied Equity Risk Premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 trailing-12-month adjusted-payout estimate. Retrieved November 24, 2026.
- **S6:** Shift4, [“Shift4 Completes Acquisition of Paramount Commerce”](https://investors.shift4.com/news-events/press-releases/detail/312/shift4-completes-acquisition-of-paramount-commerce), released November 24, 2026; and [issuer press-release index](https://investors.shift4.com/news-events/press-releases), latest items through that date. Retrieved November 24, 2026.
- **S7:** Toast, [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1650164/000165016426000216/tost-20260930.htm), Consolidated Statements of Operations, p. 2. Retrieved November 24, 2026.
- **S8:** Global Payments, [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1123360/000112336026000093/gpn-20260930.htm), MD&A operating-margin tables, pp. 41–46. Retrieved November 24, 2026.
- **S9:** Adyen, [2025 Annual Report and Consolidated Financial Statements](https://investors.adyen.com/financials/2025), Consolidated Statements pp. 157–158 and income-tax note p. 178. Retrieved November 24, 2026.

## Findings and tests

### Trailing baseline

I independently rebuilt the TTM baseline as FY2025 plus nine months 2026 less nine months 2025. It agrees with research throughout. The underlying statements are S1 and S2.

| Line | Independent calculation | TTM result |
|---|---:|---:|
| Revenue | 4,180 + 3,735 − 2,991 | **4,924 [D]** |
| Operating income | 351 + 275 − 223 | **403 [D]** |
| Consolidated net income | 147 + 76 − 94 | **129 [D]** |
| Cash from operations | 634 + 418 − 410 | **642 [D]** |
| D&A | 432 + 403 − 298 | **537 [D]** |
| Equipment/PPE capex | 135 + 113 − 98 | **150 [D]** |
| Core working-capital investment | 6 + 40 − 18 | **28 [D]** |
| SBC | 82 + 66 − 57 | **91 [D]** |
| Capitalized software | 99 + 90 − 68 | **121 [D]** |
| Customer-acquisition costs | 61 + 56 − 41 | **76 [D]** |
| Residual buyouts | 27 + 4 − 20 | **11 [D]** |
| Acquisitions net of acquired cash | 2,745 − 42 − 2,568 | **135 [D]** |

The negative $42 million in the acquisition formula represents the 2026 cash inflow reported on that cash-flow line, substantially affected by acquired settlement cash; it is not evidence that acquisitions were economically free. [S/D, S2 Note 3 and Cash Flows.]

The 90.374997 million share count also reproduces: 74.943944 million October 31 common shares plus 2.897424 million unvested awards plus 12.533629 million shares from applying the maximum 1.2224 preferred conversion rate to 10.253296 million preferred shares. [D, S1 Preferred Stock; S2 cover and Note 13.] This remains a conservative gross-claims count rather than GAAP dilution, but the constant count is model policy.

### Discount rate and probability check

The November 24 nominal 10-year par yield was 4.91% [S, S4]. Damodaran’s November 1 trailing-12-month adjusted-payout U.S. ERP was 4.41% [S, S5]. Therefore:

`r = 0.0491 + 0.0441 = 0.0932`, or **9.32% [D]**.

No rounding or source error was found. Probabilities total `0.35 + 0.40 + 0.20 + 0.05 = 1.00 [D]`.

### Convertible-note timing

Research incorrectly described the note as having a 0% coupon. It actually bears a **0.50% cash coupon** and had a **0.90% effective interest rate**. It matures August 1, 2027. [S, S1 Debt Note pp. 104–105; S2 Note 5 pp. 12–13.] The model nevertheless used the correct 0.90% effective rate for its debt economics, so the copied coupon error did not affect its value.

A valuation error did arise because the model removed both the $633 million debt and $633 million of cash on November 24, even though:

- The September 30 filing still reported the full $633 million principal outstanding and due August 1, 2027.
- The new term-loan proceeds **could** be used for redemption or repayment; the filing did not say the convertible had already been repaid.
- The issuer’s releases through the valuation date disclosed Paramount’s closing but no convertible repayment. [S, S2 Note 5; S6.]

I corrected the timing as follows:

- Valuation-date nonoperating assets increase by $633 million: the corrected bridge is `1,242 cash − 143 Paramount − 400 minimum cash − 227 TRA − 15 existing earnouts − 87 Paramount earnout midpoint = 370 [D/J]`, versus negative $263 million originally.
- Period 1 begins with $5.539 billion principal.
- The continuing $4.906 billion debt incurs its normal effective cost for the full period.
- The convertible incurs `633 × 0.90% × 250/365 = 3.902 [D]` of effective interest until August 1, 2027.
- Period-1 net borrowing includes the $633 million maturity repayment. Following the annual-end convention, that payment is discounted at period end.
- Period-1 ending debt and every later period’s debt are consequently identical to the original model.

The correction is therefore not a new operating assumption. Its equity effect is the time value of retaining the cash until period 1, less the after-tax stub interest:

- O1: **+$0.5659 per share [D]**
- O2: **+$0.5651 per share [D]**
- O3: **+$0.5576 per share [D]**
- Weighted effect: **+$0.5356, rounded to +$0.54 per share [D]**

No interest income is forecast on the $633 million because the model removes income from nonoperating cash. This is conservative.

### Outcomes and probabilities

The outcomes survived challenge.

- **O1** is not merely a high-growth tail of O2: its cause is successful Global Blue/payment cross-selling reinforcing customer captivity, scale and regulated international access.
- **O2** assumes those assets remain useful but do not create excess long-run returns.
- **O3** is caused by acquisition and TFS economics failing, leading to retrenchment rather than simply slower O2 growth.
- **O4** requires an operational, regulatory or financing rupture and remains a separate restructuring outcome.

The evidence supports all four possibilities. Q3 payments-based GRLNF organic growth was 14%, while subscription organic revenue fell 8% and management reduced FY2026 GRLNF and adjusted-EBITDA guidance. [S, S3 pp. 4–6 and 18–20.] TFS merchant agreements generally last about three years and are nonexclusive; more than 35% of TFS refund locations are in airports; governments can eliminate or internalize VAT-refund schemes. [S, S1 Risk Factors pp. 19–22.] Conversely, Shift4 had $1.242 billion of reported cash, a $550 million undrawn revolver, covenant compliance and no default on senior securities. [S, S2 pp. 33–37.]

These facts support uncertainty but do not contradict the existing rationales or justify moving a probability. Broad travel, restaurant or recession shocks remain conditions within outcomes. No primary evidence supports a separate takeover, fraud or immediate-default outcome.

### Moat and terminal return

Research said no moat was demonstrated as structural across every future, but classified five barriers as outcome-dependent. That does not contradict O1: O1 is specifically the future in which the existing barriers reinforce and last beyond period 10, while O2 and O3 are the futures in which they do not.

The present barriers are real but contested:

- Hundreds of software integrations, workflow embedding, merchant training and migration costs support customer captivity and venue know-how. [S, S1 Business pp. 8–9.]
- Payments supplied approximately 80.9% of TTM revenue [D], so the relevant barrier sits in a segment large enough to carry consolidated economics.
- The company also competes against larger, well-funded processors and integrated platforms; merchant agreements are not exclusive; TFS contracts are short; and patents are not described as material on expiry. [S, S1 pp. 9 and 19–22.]

Adyen’s 2025 figures produce the cited approximate ROIC:

`€1,109.902 EBIT × (1 − 23.78% tax) / average[(12,256.849 − 6,787.358), (11,425.279 − 7,017.697)] = 17.13% [D]`.

Adyen is an aspirational proxy with a unified platform and more direct infrastructure, not proof Shift4 will earn the same return. Nevertheless, it supports O1’s **17% [J]** return on new capital conditional on the flywheel outcome. O2 and O3 correctly retain `R = r = 9.32%`. The objection to O1’s above-`r` return is therefore rejected rather than applied.

### Economics, period 1 and fade

Period-1 revenue independently recomputes to $5,688.27 million in O1, $5,462.71 million in O2 and $5,185.03 million in O3. [D] The Q3 annualized reported-revenue run rate was `1,319 × 4 = 5,276`, while management guided FY2026 volume to $240–250 billion, GRLNF to $2.45–2.46 billion and adjusted EBITDA to $1.11–1.13 billion. [S/D, S3 pp. 4–5 and 12.] Because the guidance measures are not total revenue, they do not produce a precise reported-revenue forecast. O1 is above the run rate for its distinct cross-selling cause, O2 is close to it, and O3 is below it. No period-1 contradiction was reproduced.

The period-10 operating margins—15% in O1, 10% in O2 and 6% in O3—also survive:

- Shift4’s Q3 GAAP operating margin was `130 / 1,319 = 9.86%`, while EBITDA/revenue was `261 / 1,319 = 19.79%`. [D, S2; S3.]
- O1’s period-10 15% EBIT margin plus 4% D&A ratio implies a 19% EBITDA-like margin, approximately the present Q3 level. The improvement in EBIT therefore depends largely on acquired-intangible amortization fading, not an expansion beyond current EBITDA economics.
- Toast reported an 8.33% Q3 operating margin, and Global Payments reported 7.4% for Q3 and 5.9% for nine months amid acquisition amortization and integration costs. [D, S7; S8.]
- O2’s 10% and O3’s 6% margins fall within this observed processor range. O1 remains a judgment tied to the flywheel outcome.

TTM equipment/PPE capex was 3.05% of revenue and software, customer-acquisition and residual-buyout investment was 4.22%. [D] Period-1 ratios of 2.5%–3.2% for capex and 3.0%–4.5% for other reinvestment therefore do not omit the known cash burden. SBC remains an expense in EBIT and is not added back to owner cash flow.

The terminal calculations reproduce exactly:

| Outcome | Period-10 margin | R | NOPAT reinvested, `g/R` | Period-11 NOPAT | Period-11 net investment | Period-11 owner cash flow | Terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 15.00% | 17.00% | 17.6471% | 1,185.57 | 209.22 | 892.60 | 14,123.44 |
| O2 | 10.00% | 9.32% | 32.1888% | 617.20 | 198.67 | 347.35 | 5,496.01 |
| O3 | 6.00% | 9.32% | 32.1888% | 283.68 | 91.31 | 76.83 | 1,215.74 |

All figures are derived. In each case, terminal net investment equals `(3% / R) × NOPAT`; it is not based on balance-sheet ROIC.

### Operating balance sheets

All 30 annual balance sheets independently balance with a maximum difference below $0.000001 [D]. Owner cash flow also reconciles to net income, investment and financing in every period.

The balance sheet remains a compressed valuation bridge: goodwill and selected other assets are held constant, settlement assets and liabilities are matched, and equity funding is the residual. It therefore verifies internal arithmetic but cannot independently validate foreign exchange, individual legal-entity taxes, merchant-settlement composition or the forecast ratios. That limitation is not evidence that the values are arithmetically wrong.

### Restructuring recovery

The original O4 calculation reproduces $1,294.85 million of recoverable assets, $7,145 million of claims and negative $5,850.15 million of common equity.

Two internally adopted claims were omitted:

- $15 million existing acquisition-contingent liabilities [S, S2 Note 15].
- The model’s $87 million midpoint for Paramount’s $0–174 million earnout [J, S2 p. 24].

Keeping the convertible and its corresponding cash until maturity adds $633 million to both O4 assets and claims, with no net effect. Adding the omitted contingent claims produces:

- Recoverable assets: **$1,927.85 million [D/J]**
- Claims: **$7,880.00 million [D/J]**
- Unfloored common equity: **negative $5,952.15 million [D/J]**
- Floored common value: **$0.00 per share [D]**

The $87 million midpoint and recovery haircuts remain judgments; even omitting them entirely would not give common shareholders a recovery.

### Post-valuation evidence and limitations

The shell date and valuation date are both November 24, 2026. Shift4’s release index showed the Paramount closing as its latest release, and its latest SEC financial filing remained the November 5 Q3 filing. [S, S6.] There was therefore no post-valuation period to search and no later disclosure affecting an outcome.

Unresolved factual limitations remain:

- Actual post-close Paramount cash, acquired assets, liabilities and earnout fair value were not disclosed. The $143 million initial cash term is sourced; the $87 million earnout midpoint is a judgment.
- The $400 million operating-cash minimum is a judgment.
- The dilution count deliberately uses all unvested awards and the maximum preferred conversion rate; actual dilution may be lower.
- Segment growth rates are forecast judgments rather than separate volume, price and churn models because Shift4 does not disclose merchant cohorts or segment operating income.
- The Adyen return is a proxy for O1, not direct evidence of Shift4’s prospective marginal return.
- O4 recovery haircuts are judgments. Common recovery remains zero across a very wide range of those assumptions.

## Corrections

1. Correct the 2027 convertible’s stated coupon from 0% to **0.50%**; retain the **0.90% effective rate** used for net-income forecasting.
2. Carry the $633 million cash and note at the valuation date, charge $3.902 million of period-1 effective interest and record the $633 million repayment in period 1.
3. Change the valuation-date nonoperating asset bridge from negative $263 million to positive $370 million, offset by the period-1 repayment.
4. Add the $15 million existing contingent liability and $87 million Paramount midpoint to O4 claims.
5. Retain the four outcomes, their probabilities, all operating paths, margins, terminal returns and the 90.374997 million share count.
6. Correct probability-weighted value from **$51.75 to $52.29 per share**.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Research copied the 2027 convertible coupon as 0%, but Shift4 reports a 0.50% coupon and 0.90% effective rate in S1, Debt Note pp. 104–105. | Confirmed—applied | +$0.00 |
| R2 | Assumption | The model treated the $633m convertible as repaid on the valuation date although S2 still reports an August 1, 2027 maturity and S6 disclosed no intervening repayment. | Confirmed—applied | **+$0.54** |
| R3 | Calculation error | O4 omitted the $15m existing contingent liability in S2 Note 15 and the model’s $87m Paramount earnout midpoint from its claims schedule. | Confirmed—applied | +$0.00 |
| R4 | Assumption | The four outcomes might be overlapping tails or omit a supported alternative, but S1–S3 support distinct platform, equilibrium, acquisition-failure and rupture causes and no separate current alternative. | Rejected | — |
| R5 | Assumption | O1’s 17% terminal return might fail the moat gate, but present payment-workflow barriers cover most revenue and O1 is the separately probability-weighted outcome in which those barriers endure, with S9 providing the return benchmark. | Rejected | — |
| R6 | Assumption | Period-10 margins might exceed sustainable processor economics, but Shift4’s current EBITDA/revenue and the GAAP margins in S7–S8 support the 6%–15% range once amortization fade is distinguished from operating leverage. | Rejected | — |
| R7 | Calculation error | A further error might exist in the baseline, discounting, terminal reinvestment, totals or balance sheets, but the independent decimal reconstruction reproduced the uncorrected values exactly and every balance check was zero. | Rejected | — |
| R8 | Assumption | A post-valuation disclosure might undermine an outcome, but the valuation and retrieval dates coincide and S6 shows Paramount’s already-incorporated closing as the latest issuer release. | Rejected | — |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Platform Flywheel | $99.34 | **$99.91** |
| O2 Processor Equilibrium | $40.48 | **$41.05** |
| O3 Roll-up Retrenchment | $3.95 | **$4.51** |
| O4 Financial Restructuring | $0.00; unfloored equity −$5,850.15m | **$0.00; unfloored equity −$5,952.15m** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $121.39 | $84.38 | $88.75 | $73.39 |
| O2 | $49.00 | $35.17 | $31.18 | $45.98 |
| O3 | $6.05 | $3.37 | $2.12 | $10.97 |
| O4 | N/A—recovery outcome | N/A—recovery outcome | N/A—recovery outcome | N/A—recovery outcome |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Flywheel | 0.35 | **$99.91** |
| O2 | Processor Equilibrium | 0.40 | **$41.05** |
| O3 | Roll-up Retrenchment | 0.20 | **$4.51** |
| O4 | Financial Restructuring | 0.05 | **$0.00** |
|  | **Probability-weighted value** | **1.00** | **$52.29** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R2 | O1 | 0.35 → 0.35 | $99.34 → **$99.91** |
| R2 | O2 | 0.40 → 0.40 | $40.48 → **$41.05** |
| R2 | O3 | 0.20 → 0.20 | $3.95 → **$4.51** |
| R3 | O4 | 0.05 → 0.05 | $0.00 → **$0.00**; unfloored −$5,850.15m → −$5,952.15m |