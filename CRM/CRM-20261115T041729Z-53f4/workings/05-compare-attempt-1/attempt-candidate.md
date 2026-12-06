# Salesforce, Inc. (CRM) — Compare

No outside discrepancy met the policy’s standard for changing an outcome, probability, assumption, or value. The refute-stage result therefore remains **$191.80 per share**, with probabilities of **27% / 45% / 20% / 8%**.

The comparison did identify three important limitations:

- Consensus GAAP net income is materially above the model, principally from a higher implied margin after identifiable basis differences.
- Morningstar’s $280 fair value uses a different cash-flow basis, moat fade, and undisclosed current discount/share assumptions; it cannot be reproduced from the published article.
- Secondary reporting says S&P lowered Salesforce to A/stable after the debt-funded ASR and acquisitions. The primary November rating release was inaccessible, and neither the rating report nor the filing supplies an outcome-specific lender share that would replace the policy’s prescribed leverage rule.

`F` denotes a sourced fact, `D` a derived amount, and `J` a judgment. USD figures are millions unless stated otherwise. Sources were retrieved November 14, 2026, through 23:28 CST.

## Outside-source coverage and quality

| Rank | Source class | Coverage and treatment |
|---:|---|---|
| 1 | Primary filings and company, regulator, competitor, and rating-agency documents | Controlling evidence. Used for reported results, guidance, debt, product pricing, adoption disclosures, acquisition terms, and the earlier S&P downgrade conditions. |
| 2 | Named equity research with disclosed method | Morningstar’s September 2 analysis was the strongest accessible outside valuation. Its current detailed DCF was unavailable, so its fair value remained diagnostic. |
| 3 | Institutional consensus through an aggregator | Simply Wall St exposes S&P Global Market Intelligence’s forecast revenue and “earnings” series, analyst counts, update time, and underlying data source. Useful as an outside view, not primary evidence. |
| 4 | Sell-side conclusions relayed through news and trade press | Oppenheimer, KeyBanc, and TD Cowen notes were not directly accessible. Their customer and partner checks were treated as leads and tested against Salesforce disclosures. |
| 5 | Model aggregators, blogs, and AI summaries | Trefis disclosed selected valuation conventions but not the operating forecast. Other automated reports and price targets were given little or no weight. |

Full RBC, Evercore, KeyBanc, TD Cowen, Oppenheimer, and current Morningstar model schedules were inaccessible coverage gaps. Outside price targets and the market quotation were excluded entirely.

## Consensus comparison

### Source and re-basing

S&P Global Market Intelligence consensus surfaced by Simply Wall St reports:

| Fiscal year ending January | Revenue | GAAP “earnings” | Average analysts |
|---|---:|---:|---:|
| 2027 | $46,295 | $8,755 | 46 |
| 2028 | $50,781 | $8,072 | 47 |
| 2029 | $55,668 | $9,646 | 31 |

These are sourced facts from [Simply Wall St, “Salesforce Future Growth,” forecast table and Data Sources/Analyst Sources sections](https://simplywall.st/stocks/us/software/nyse-crm/salesforce/future), particularly the forecast table dated January 31, 2027–2029 and the disclosure that S&P Global Market Intelligence supplies the normalized analyst estimates.

The run’s periods end November 14, while Salesforce’s fiscal year ends January 31. I therefore used a straight-line calendar re-base:

```text
Period 1 = 78/365 × FY2027 + 287/365 × FY2028
Period 2 = 78/365 × FY2028 + 287/365 × FY2029
```

This is a diagnostic approximation because quarterly consensus for all component quarters was inaccessible and Salesforce’s revenue is seasonal.

The aggregators’ separately displayed EPS consensus—approximately $16.75 for FY2027 and $16.03–$16.07 for FY2028—is adjusted EPS. StockAnalysis expressly identifies its EPS series as non-GAAP. It was not mixed with the model, which expenses SBC and acquired-intangible amortization. Comparable EPS below is instead GAAP consensus net income divided by the run’s 791.690203 million diluted shares.

### Net-income gap decomposition

Consensus exceeds W2 net income by $1,665.3 in period 1 and $2,172.4 in period 2.

The identifiable basis items are:

1. **Strategic-investment-gain leakage:** The calendar re-base assigns 78/365 of FY2027’s already-recognized $3,171 pretax H1 strategic-investment gain to period 1. After the model’s 22.3% tax rate, this is **$526.5 D**. It is not a future receipt and the associated asset is separately valued.

2. **Marketable-security income:** Salesforce reported $206 million of interest income in H1 FY2027 and says other income primarily consists of investment income. Annualizing and taxing it produces **$320.1 D** per period. The DCF excludes income from separately valued excess assets. The exact amount embedded in consensus is undisclosed, so this is an estimate rather than a sourced consensus component.

Salesforce’s filed figures appear in the [Q2 FY2027 Form 10-Q, statement of operations and Notes 3 and 8](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm): $3,171 million strategic gains in the six-month operations table; $206 million interest income in the marketable-securities note; and management’s explanation that other income primarily comprises investment income.

Scale is the consensus-minus-W2 revenue difference multiplied by W2’s modeled net margin. Margin is the residual required to make the bridge add.

| Period | Gap | Basis | Scale | Margin residual |
|---|---:|---:|---:|---:|
| P1 | $1,665.3 | $846.6: $526.5 strategic-gain leakage + $320.1 investment income | $87.1 | $731.5 |
| P2 | $2,172.4 | $320.1 investment income | $273.1 | $1,579.1 |

The residual is not proof that analysts forecast a particular operating-margin figure: inaccessible consensus line items may also contain different interest, restructuring, tax, amortization, and acquisition assumptions.

## Outside fair values

### Morningstar

Morningstar’s September 2 report gives Salesforce a **$280 fair value**, narrow moat, and high uncertainty. It models approximately **9% five-year revenue CAGR through FY2031** and non-GAAP operating margin rising to the upper-30% range. It sees switching costs as the primary moat and network effects as secondary, but supports excess returns only over roughly the next decade rather than indefinitely. [Morningstar, “After Earnings, Is Salesforce Stock a Buy, a Sell, or Fairly Valued?”, Fair Value, Economic Moat, and Risk sections](https://www.morningstar.com/stocks/after-earnings-is-salesforce-stock-buy-sell-or-fairly-valued-12).

Compared with the refute model:

- Morningstar’s 9% revenue CAGR is above the probability-weighted model’s **8.03% D** five-year CAGR from the $43,938 TTM baseline to weighted period-5 revenue of $64,637.9.
- Morningstar uses FCFF discounted at WACC and a multi-stage fade. This run uses policy owner cash to equity discounted at a 9.56% equity hurdle.
- Morningstar’s upper-30% non-GAAP operating margin excludes costs the model retains and therefore cannot replace a GAAP margin or owner-cash margin.
- The current article does not disclose the discount rate, projected diluted shares, annual reinvestment, Stage II duration, or current terminal cash flow.
- The article predates the Braze, Rune, Cresta, and other late-year acquisition announcements and the reported November credit action.

The direct $88.20 difference from the run’s $191.80 is therefore not an adoptable valuation effect.

Morningstar’s published methodology says marginal RONIC ultimately fades to WACC. Applying a hard year-10 convergence to the model’s W1 and W2 perpetuities—while changing nothing else—would reduce W1 by **$17.44**, W2 by **$5.51**, and the weighted value by **$7.19 D**. This is a diagnostic, not Morningstar’s model: Morningstar normally inserts a separate fade stage rather than forcing an immediate year-10 step.

### Trefis

Trefis displayed a **$263.29** FCFF valuation updated September 17, using a **9.00% WACC**, **2.00% effective terminal growth**, and a five-year explicit forecast. Its detailed P&L and FCFF schedule were paywalled. [Trefis, “Salesforce Valuation,” model-parameter card and valuation-method explanation](https://www.trefis.com/data/valuation/CRM).

Changing one convention at a time in the run gives:

- 9.00% discount rate instead of 9.56%: **+$19.13 per share D**.
- 2.00% terminal growth in every outcome: **−$20.56 per share D**.
- Five-year rather than ten-year explicit horizon: not reproducible without Trefis’s year-5 FCFF base, fade, and balance-sheet bridge.

These opposing diagnostics do not reconstruct Trefis’s $263.29 result.

## Major outside topics

### Agentforce adoption and data readiness

KeyBanc and TD Cowen checks, available only through secondary reports, described slow production scaling, immature implementations, pricing uncertainty, and poor customer data readiness. Oppenheimer reportedly found adequate near-term demand but little AI-driven demand inflection.

The underlying reports were inaccessible. The topics are nevertheless partly supported by primary evidence:

- Salesforce’s risk factors say AI offerings require implementation, customer education, privacy work, and acceptable pricing and packaging.
- On the Q2 call, management declined to disclose the total production-customer mix, said Headless monetization was still being developed, and reported 2,000 additional paying production customers and 50% refill bookings.
- The reported Agentforce ARR definition expanded to include Slackbot and Headless 360, limiting historical comparability.

These points were already central to W1’s 27%, W2’s 45%, and W4’s 8%. The outside checks add no verified fact requiring a probability change. [Salesforce Q2 FY2027 call transcript, production-versus-pilot and Headless-pricing Q&A](https://docs.publicnow.com/viewDoc?hash_primary=9A5BDC2A9FD85A2); [CIO, “Agentforce Product Maturity Questioned,” KeyBanc discussion](https://www.cio.com/article/4198127/salesforces-agentforce-product-maturity-questioned-as-keybanc-cites-weak-customer-traction.html).

### Coworker and new pricing

After the original weigh stage:

- Salesforce reported more than 185,000 Coworker users, 21-fold usage growth in three months, selected customer deployments, and a new $50-per-user monthly option.
- Salesforce introduced Core, Advanced, and Max editions at $195, $395, and $550 per user per month, including increasing pools of Flex Credits. Existing customers’ legacy-edition pricing was explicitly unchanged.

These are favorable W1/W2 conditions. They do not establish paid-user mix, incremental ARR, renewal, inference cost, or conversion of legacy customers. Some Coworker users were automatically enabled without added cost, as the refute stage established. No revenue or probability change is supported. [Salesforce, “Agentforce Coworker Surpasses 185,000 Users,” headline, Predictable Pricing, customer examples, and Availability sections](https://www.salesforce.com/news/stories/agentforce-coworker-surpasses-185k-users/); [Salesforce, “Salesforce Simplifies Editions,” pricing and existing-customer paragraphs](https://www.salesforce.com/news/stories/salesforce-simplifies-editions-2026/).

### Credit rating and financing

Secondary reporting says S&P lowered Salesforce from A+ to A with a stable outlook on November 4, citing debt-funded repurchases and acquisitions; it reportedly expected net leverage below 2.5×. [Investing.com, “S&P Cuts Salesforce to A,” lines discussing the action, leverage, and stable outlook](https://www.investing.com/news/stock-market-news/sp-cuts-salesforce-to-a-on-rising-acquisition-debt-and-buybacks-5001127).

The current primary rating release was inaccessible. S&P’s accessible March primary report had already:

- moved the outlook to negative;
- identified sustained adjusted leverage above 2× as a downgrade trigger;
- forecast $40.974 billion of FY2028 debt under aggressive repurchases; and
- still assessed liquidity as strong.

[S&P Global Ratings, “Salesforce Outlook Revised to Negative,” Rating Action, Base-Case Scenario, Outlook, and Liquidity sections](https://www.spglobal.com/ratings/en/regulatory/article/-/view/type/HTML/id/3528496).

The Salesforce filing shows $39.5 billion principal, no FY2027 or FY2028 maturities, a fully undrawn $5 billion revolver, covenant compliance, and rating-based revolver spreads of 0.50%–0.85%. It also warns that downgrades can increase refinancing cost or constrain financing. [Salesforce Q2 FY2027 10-Q, Debt Note and Risk Factors](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm).

The modeled gross-debt/EBITDA proxy falls in W1 and W2 but remains approximately 2.7–2.9× in W3 and becomes much higher under W4’s operating contraction. Those ratios are not directly comparable with S&P’s adjusted net-leverage definition. Neither source states a hard lender limit or an outcome-specific debt share. Consequently, no supported replacement for `L` can be calculated.

### Acquisitions

Morningstar’s September report said Salesforce appeared to have pulled back from larger acquisitions. Subsequent primary evidence superseded that view: Salesforce signed the $5.66 billion Braze agreement and announced or closed several additional transactions. The refute model already:

- prices W3 acquired growth at Braze’s 6.227× annualized-revenue multiple;
- uses a 2.457% terminal acquisition RONIC;
- includes Braze’s $5.66 billion period-1 reinvestment; and
- treats the undisclosed smaller transactions as unquantifiable.

The outside discrepancy is therefore rejected as stale rather than applied. [Salesforce/Braze SEC-filed announcement, Transaction Details](https://www.sec.gov/Archives/edgar/data/1676238/000095010326015851/dp255272_ex9902.htm).

## Outcome audit

No new complete outcome is required:

- Gradual AI adoption with resilient core demand remains W2, not a separate downside.
- Successful paid Coworker, pricing, and cross-interface monetization remain observable W1 conditions.
- Repeated debt-financed acquisitions and the rating pressure remain W3 conditions.
- AI-enabled migration, seat contraction, and weakening switching costs remain W4.
- The A/stable rating reports, positive operating cash flow, delayed maturities, and undrawn revolver do not support a separate default or restructuring outcome.

The four mechanisms remain mutually distinct, and their probabilities still total exactly 1.00.

The calculations are reproduced in [05-compare-consensus-bridge.ps1](C:/Users/Dylan/projects/company-reports/CRM/CRM-20261115T041729Z-53f4/workings/05-compare-consensus-bridge.ps1).

---

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | **S&P Global Market Intelligence consensus via Simply Wall St, data aggregator:** re-based GAAP consensus revenue/net income exceeds W2 by $654/$1,665 in P1 and $2,013/$2,172 in P2. Primary evidence identifies investment-gain and asset-income basis differences, but consensus operating assumptions are inaccessible. | Unresolved | No | Cannot compute: three annual revenue/earnings points do not provide owner-cash, reinvestment, financing, or terminal schedules. |
| C2 | Outside discrepancy | **StockAnalysis/Kaplio/S&P consensus, data aggregators:** published EPS is adjusted—about $16.75 FY2027 and $16.03–$16.07 FY2028—while the model is GAAP and expenses SBC and amortization. | Rejected as comparable evidence | No | $0; GAAP net income divided by 791.690 million shares is used instead. |
| C3 | Outside discrepancy | **Morningstar, named equity research:** $280 fair value versus $191.80, based on 9% five-year revenue CAGR, upper-30% non-GAAP margin, and a narrow moat. Current discount, shares, annual cash flows, and fade schedule are undisclosed. | Unresolved | No | Exact effect cannot be computed. Direct outside-value gap is +$88.20 but is not an adoptable effect. |
| C4 | Outside discrepancy | **Morningstar, named equity research:** narrow moat supports excess returns for approximately the next decade, while W1/W2 terminal RONIC remains above `r` indefinitely. Company evidence supports switching costs but does not settle post-year-10 durability. | Unresolved | No | Hard year-10 fade diagnostic: W1 −$17.44; W2 −$5.51; weighted −$7.19 estimate. |
| C5 | Outside discrepancy | **Trefis, model aggregator:** $263.29 FCFF value uses 9.00% WACC, 2.00% terminal growth, and five explicit years; detailed FCFF is inaccessible. | Unresolved | No | Convention diagnostics: discount rate +$19.13; terminal growth −$20.56. Exact combined effect cannot be computed. |
| C6 | Outside discrepancy | **KeyBanc, TD Cowen, and Oppenheimer through secondary media:** partner/customer checks indicate slow production scaling, data-readiness problems, and little current demand inflection. Salesforce’s filings and call partly confirm implementation and monetization uncertainty but also report paid production growth and refills. | Partly confirmed | No | $0 incremental; these contrary facts already constrain W1 and support W2/W4. |
| C7 | Outside discrepancy | **S&P rating action through secondary reporting:** rating reportedly fell from A+ to A/stable after debt-funded repurchases and acquisitions. The March primary S&P report confirms the trigger, and the filing confirms leverage, but the November primary release was inaccessible. | Unresolved | No | Cannot compute: no hard lender share, refinancing spread, or outcome-specific borrowing limit was disclosed. |
| C8 | Outside discrepancy | **Salesforce primary announcement:** new Core/Advanced/Max pricing and bundled Flex Credits were absent from the weigh table. Existing legacy pricing remains unchanged and adoption mix is undisclosed. | Partly confirmed | No | Cannot compute incremental revenue, margin, or weighted value without customer migration and paid-usage data. |
| C9 | Outside discrepancy | **Morningstar September acquisition view:** its statement that Salesforce had pulled back from larger deals was superseded by the signed $5.66 billion Braze transaction and later acquisitions. | Rejected as stale | No | $0; the refute-corrected W3 already incorporates Braze’s price and acquisition economics. |

## Consensus

USD millions except EPS; EPS uses 791.690203 million shares.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, ending 2027-11-14 | S&P consensus, GAAP re-based | $49,822.3 | $8,218.0 | $10.38 |
| P1, ending 2027-11-14 | Probability-weighted model | $49,634.2 | $6,286.4 | $7.94 |
| P1, ending 2027-11-14 | W2 Installed Harvest | $49,168.7 | $6,552.7 | $8.28 |
| P2, ending 2028-11-14 | S&P consensus, GAAP re-based | $54,623.7 | $9,309.6 | $11.76 |
| P2, ending 2028-11-14 | Probability-weighted model | $53,208.9 | $6,859.1 | $8.66 |
| P2, ending 2028-11-14 | W2 Installed Harvest | $52,610.5 | $7,137.3 | $9.02 |

## Gaps

Consensus net income less W2 net income; USD millions.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | $1,665.3 | $846.6 estimate: $526.5 strategic-gain re-base leakage + $320.1 excess-asset income | $87.1 | $731.5 residual |
| P2 | $2,172.4 | $320.1 estimated excess-asset income | $273.1 | $1,579.1 residual |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| Production adoption versus pilots | W1 / W2 | Already weighed; outside checks remain inaccessible, while Salesforce reports 2,000 added paying production customers but no total mix | Sustained production retention and paid consumption would raise W1; prolonged pilots favor W2 |
| Data readiness and implementation burden | W2 / W4 | Already weighed and confirmed as a company risk; partner checks add no primary fact | Slower deployments reduce near-term W1 organic growth; failure to produce ROI raises W4 |
| Core CRM demand resilience | W2 | Already weighed through low attrition, longer contracts, seat growth, and cRPO | Continued resilience without AI inflection favors W2 |
| Coworker users, usage, and $50 SKU | W1 / W2 | Refute-stage evidence; paid-user mix and incremental ARR remain missing | Verified paid conversion would increase W1 revenue; free or defensive usage favors W2 |
| Core/Advanced/Max repricing and bundled credits | W1 / W2 | **Under-argued/missing:** primary pricing is confirmed, but legacy customers are unchanged | New-customer price realization could lift ARPU; credit bundling could instead subsidize adoption |
| Headless and external-model distribution | W1 / W4 | Already weighed | Salesforce retaining data/workflow economics favors W1; interface and supplier capture favors W4 |
| Agentforce pricing predictability | W1 / W2 / W4 | Already weighed; new bundles and Coworker seat pricing address but do not settle the issue | Predictable realized pricing aids W1; continued confusion delays adoption or increases substitution |
| Braze and programmatic M&A | W3 / W1 | Already weighed and corrected in refute | Successful cross-sell favors W1; continued purchased growth and weak returns favor W3 |
| Listen Labs, Loops, Rune, and Cresta | W3 | Refute-stage omission identified; consideration and economics remain undisclosed | Material recurring purchase consideration would strengthen W3 |
| Credit downgrade and leverage | W3 / W4 | **Absent/coverage gap:** current primary rating release inaccessible; filing confirms debt and liquidity | Constrained incremental borrowing would lower W3/W4 owner cash; no lender share can be established |
| ServiceNow migration automation | W4 | Already weighed; announcement remains prospective | Verified migrations would increase W4 |
| Microsoft/Oracle AI bundling | W2 / W4 | Already weighed | Defensive matching favors W2; price and seat pressure favors W4 |
| FY2030 $63 billion target | W1 / W3 | Already weighed; target includes announced M&A | Organic delivery favors W1; acquisition-heavy delivery favors W3 |
| EU AI/privacy regulation | All | Already weighed as a cross-cutting condition | Compliance could delay usage or reinforce incumbent trust; not a separate outcome |

## Bridge

Diagnostics begin from $191.80 and change one convention at a time. None is applied.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar $280 | W1 and W2 terminal RONIC forced to 9.56% at year 10, approximating a hard narrow-moat fade | **−$7.19** weighted estimate; W1 −$17.44, W2 −$5.51 | Morningstar’s actual Stage II fade, current WACC, annual FCFF, and share count |
| Morningstar $280 | Every outcome’s terminal RONIC set to 9.56% | **−$2.46** | Not Morningstar’s scenario mix; W3/W4 increases offset part of W1/W2 reduction |
| Trefis $263.29 | Discount rate 9.00% instead of 9.56% | **+$19.13** | FCFF/WACC and FCFE/equity-hurdle conventions remain different |
| Trefis $263.29 | Terminal growth 2.00% in every outcome | **−$20.56** | Trefis terminal cash flow and return on new capital are unavailable |
| Trefis $263.29 | Five-year rather than ten-year explicit horizon | — | Year-5 FCFF, fade, continuing cash flow, and balance-sheet bridge unavailable |
| Both | Outside projected diluted shares | — | Current method-specific share counts were not disclosed |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Agentic Platform | 27% | $327.81 |
| W2 | Installed Harvest | 45% | $183.70 |
| W3 | Acquisition Treadmill | 20% | $92.20 |
| W4 | Workflow Displacement | 8% | $27.36 |
| **Weighted** | **Scenario value** | **100%** | **$191.80** |

## Change log

No outside discrepancy was adopted; there are no probability or value changes.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| None | All | Unchanged | Unchanged |