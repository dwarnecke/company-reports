# Salesforce (CRM) — Compare

**Valuation date: 24 November 2026. Conclusion: no outside discrepancy warrants a model change.** The refute-stage probabilities and values remain intact, giving a probability-weighted fair value of **$210.17 per share**.

All calculations are in USD millions except per-share figures and are reproducible in [05-compare-consensus-bridge.ps1](C:/Users/Dylan/projects/company-reports/CRM/CRM-20261124T202012Z-0a32/workings/05-compare-consensus-bridge.ps1). The script uses `[decimal]` arithmetic, inherits the independently reproduced refute-stage valuation engine, passes the known check \(100/1.10/1.10=82.64\), and reconciles each consensus gap exactly.

## Comparison basis

The refuted model uses:

- Ten annual periods from 24 November 2026.
- Owner cash flow to common, including SBC as an expense.
- Constant diluted shares of **789.637 million**.
- A **9.32%** cost of equity and **3.50%** terminal growth.
- Outcome-specific terminal returns on new capital.
- A probability-weighted value of **$210.17 per share**.

Sources were ranked as follows:

1. **Primary evidence:** Salesforce SEC filings, earnings releases, and joint Salesforce/Microsoft product releases. These settle facts.
2. **Independent fundamental research:** Morningstar’s analyst report, with a stated DCF method, but its fair value and operating assumptions are stale relative to this valuation date.
3. **Sell-side research:** Stifel’s view, available only through a secondary Kiplinger quotation; the underlying report and model were unavailable.
4. **Transparent valuation/data aggregators:** Trefis for its disclosed method and MarketScreener for consensus.
5. **Blogs and AI-generated summaries:** screened only for leads and excluded where methods or source populations were opaque.

## Outside views and resolution

### Consensus

MarketScreener reports FY2027/FY2028/FY2029 revenue of **$46,295/$50,724/$55,649 million** and GAAP net income of **$8,757/$8,108/$9,640 million**. Its FY2026 historical net-income figure of $7,457 million matches the filed GAAP amount, supporting—but not proving—that its forecast “net income” series is GAAP. The provider does not disclose contributing analysts, share counts, or detailed normalization. These figures are sourced from the “Projected Income Statement,” lines 801-828, in [MarketScreener, “Salesforce: Financial Data Forecasts Estimates and Expectations”](https://www.marketscreener.com/quote/stock/SALESFORCE-INC-12180/finances/) (retrieved 24 November 2026).

The FY2027 revenue consensus sits inside management’s **$46.1-$46.4 billion** guidance. Management also guided to a **20.1% GAAP operating margin**, **$10.21-$10.25 GAAP diluted EPS**, and **838 million diluted shares**, with no assumed change in strategic-investment values after the second quarter. These are sourced from [Salesforce, “Second Quarter Fiscal 2027 Results,” guidance table and notes, lines 41-75 and 102-117](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm) (retrieved 24 November 2026).

The consensus/model differences are future judgments, not reported-fact errors:

- Consensus period-one revenue exceeds O2 by **$1,130.1 million**, but only **$144.5 million** of the net-income gap results from that scale difference at O2’s net margin.
- The model’s O2 operating margin is 20.5%, slightly above management’s 20.1% FY2027 GAAP guidance; the low modeled net income therefore does not arise from an understated near-term operating margin.
- Consensus embeds reported investment gains and future assumptions that the provider does not disclose. The model removes investment income from operations and values strategic investments separately as excess assets.
- Accordingly, consensus does not establish that the model’s normalized margin, interest, tax, or reinvestment assumptions are wrong.

### Trefis

Trefis publishes a **$263.29** estimate using **DCF of FCFF at WACC**, a first forecast year of FY2027, a **9.00% discount rate**, and **2.00% effective terminal growth**. It also discusses 18% AI/data-segment growth and a 31.5% “normalized” operating margin, while its detailed income statement is locked. These are sourced from [Trefis, “Salesforce (CRM) Valuation,” updated 17 September 2026](https://www.trefis.com/data/valuation/CRM) (retrieved 24 November 2026).

This is not directly comparable to the run:

- Trefis discounts FCFF at WACC; the run discounts owner cash flow to common at the cost of equity.
- Trefis does not expose enough of its detailed P&L, reinvestment, debt bridge, share count, or return on new capital to reproduce its estimate.
- Its 31.5% normalized margin is presented alongside non-GAAP results, whereas the run forecasts GAAP operating income with SBC expensed.

Changing only the disclosed conventions first raises the run from $210.17 to $221.83 at a 9.00% rate, then lowers it to $200.19 when terminal growth is reduced to 2.00%. The remaining difference cannot be attributed without Trefis’s detailed forecasts. Neither its fair value nor its assumptions constitute primary evidence, so no model input changes.

### Morningstar

The accessible Morningstar report gives a **$325 fair value**, but that estimate is dated **29 May 2025**; the report itself is dated 12 February 2026 and its valuation inputs are dated 3 December 2025. It uses a proprietary multistage DCF, **8.8% WACC**, **954 million diluted shares**, and a perpetuity beginning in year 20. It forecasts a 25.7% FY2030 GAAP operating margin and 14.5% ROIC. These are sourced from [Morningstar, “Equity Analyst Report: Salesforce,” pages 1 and 14-15](https://invest.firstrade.com/ms/equity_reports/sr/2026/0P000004T1_20260211_RT.pdf) (retrieved 24 November 2026).

Morningstar’s 25.7% long-run GAAP operating margin is close in definition to O2’s 25% period-ten margin, but that observation is not evidence for changing the forecast. Its lower WACC raises the run to $229.82; substituting its stale 954-million share count then lowers that diagnostic value to $190.23. Its year-20 horizon and FCFF framework cannot be reconstructed from the run’s ten-year schedules without inventing years 11-20.

Morningstar attributes a wide moat mainly to switching costs, with a secondary network effect, and cites roughly 92% retention and the difficulty of replacing mission-critical CRM systems. That is consistent with the mechanism already used in O1 and O2, but does not resolve whether the moat protects Salesforce’s user interface as AI assistants become the front door. See the same report, pages 2-5.

A separate Morningstar moat report expected large acquisitions to be over and ROIC to exceed WACC over 20 years. That assumption predates Informatica and the later acquisitions and is now factually stale. The model already addresses this through O4, Acquisition drag, rather than assuming acquisition discipline. Source: [Morningstar, “Software Moat Overview,” pages 35-37, dated 17 July 2024](https://www.morningstar.com/content/cs-assets/v3/assets/blt4eb669caa7dc65b2/blt149f85312e1ad1bd/Software_Moat_Report.pdf) (retrieved 24 November 2026).

### Stifel and the AI-growth view

Kiplinger relays Stifel analysts’ expectation for high-single- to low-double-digit growth, margin expansion, and more disciplined capital allocation. The actual Stifel report and model were unavailable; the quotation therefore ranks below a directly read sell-side report. Source: [Kiplinger, “Best AI Stocks to Buy,” Salesforce section, lines 225-243](https://www.kiplinger.com/investing/stocks/tech-stocks/604842/smart-artificial-intelligence-ai-stocks-to-buy) (retrieved 24 November 2026).

The view maps to O1 and O2 rather than adding an outcome. Management’s 11%-12% FY2027 growth guidance includes slightly above three percentage points from Informatica, so it does not independently establish sustained organic double-digit growth. No correction follows.

### Copilotforce and the missing-outcome test

The 17-19 November 2026 Copilotforce announcement is primary evidence relevant to the competing control-plane and interface-erosion views:

- Salesforce customer context and actions will be available inside Microsoft Copilot and Teams, making Microsoft a potential user-facing “front door.”
- Salesforce retains authenticated access, permissions, governance, and control of supported business actions.
- Salesforce in Copilot was only in public preview, while Sales Cloud in Teams was still a pilot.

Sources: [Salesforce, “Salesforce and Microsoft Announce Copilotforce,” lines 5-24 and availability section](https://www.salesforce.com/ap/news/press-releases/2026/11/19/ph-salesforce-and-microsoft-announce-copilotforce-bringing-salesforce-customer-context-and-sales-workflows-to-microsoft-copilot/) and [Microsoft, corresponding announcement, lines 21-50](https://news.microsoft.com/source/2026/11/17/microsoft-and-salesforce-announce-copilotforce-bringing-trusted-customer-context-and-action-into-microsoft-ai-experiences/) (both retrieved 24 November 2026).

This evidence cuts in both directions: distribution through Microsoft supports O1’s open control-plane path, while the Microsoft interface supports O3’s erosion mechanism. Because commercial adoption and economic ownership remain unsettled, the existing separate outcomes and probabilities are the proper place for the uncertainty. It is not a missing outcome and does not justify a probability change.

## Consensus rebase and gap construction

The sourced fiscal-year consensus was linearly rebased to the run’s dates:

- Period 1, ending 24 November 2027: \(68/365\) FY2027 plus \(297/365\) FY2028.
- Period 2, ending 24 November 2028: \(68/366\) FY2028 plus \(298/366\) FY2029.
- All EPS figures use the run’s constant **789.637 million** shares, not an outside provider’s share count.
- Probability-weighted model revenue and income include O5 at zero.

The period-one basis adjustment is:

\[
\$459.0 = \frac{68}{365}\times \$3,171 \times (1-22.3\%)
\]

The $3,171 million strategic-investment gain was reported during the six months ended 31 July 2026, while 22.3% was management’s FY2027 guided GAAP tax rate. Sources: [Salesforce FY2027 Q2 Form 10-Q, statement of operations lines 199-224 and investment note lines 862-868](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm) and the earnings-release tax note cited above (retrieved 24 November 2026).

This $459.0 million is a rebasing artifact rather than future cash: the gain occurred before the valuation date but a linear interpolation of annual consensus allocates part of FY2027’s net income to the remaining 68-day fiscal stub. It is therefore correctly classified as a basis difference.

Scale equals the consensus/O2 revenue difference multiplied by O2’s corresponding net margin. “Margin” is the arithmetic residual. It cannot be interpreted as pure operating margin because MarketScreener does not disclose forecast interest, tax, share count, investment gains, or other adjustments.

## Corrections

No discrepancy was adopted. There are therefore:

- No changed outcomes or probabilities.
- No changed per-share values.
- No sensitivities to restate.
- No applied change-log entries.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | MarketScreener consensus—data aggregator—has higher period-one and period-two revenue and GAAP net income than O2; primary guidance supports its near-term revenue range, but the income difference is substantially basis and unexplained margin/residual rather than a demonstrated model error. | Rejected | $0.00 |
| C2 | Outside discrepancy | Trefis—transparent valuation aggregator—values CRM at $263.29 using FCFF/WACC, 9.00% discounting and 2.00% terminal growth; its locked P&L, different cash-flow basis, and non-GAAP-oriented margin discussion do not establish an incorrect run input. | Rejected | $0.00 |
| C3 | Outside discrepancy | Morningstar—independent fundamental research—uses a wide moat and $325 DCF, but the fair value is dated May 2025 and its assumption that large M&A was over is contradicted by subsequent transactions already captured by O4. | Rejected | $0.00 |
| C4 | Outside discrepancy | Stifel’s high-single-/low-double-digit growth thesis—sell-side view available only through Kiplinger—maps to existing O1/O2 and supplies no primary evidence requiring a forecast or probability change. | Rejected | $0.00 |
| C5 | Outside discrepancy | The control-plane versus interface-erosion dispute is not a missing outcome: primary Copilotforce releases show Microsoft as a front door while Salesforce retains data/action governance, with products still in preview or pilot. | Rejected | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| Period 1 ending 24 Nov. 2027 | Date-rebased MarketScreener consensus | $49,898.9 | $8,228.9 | $10.42 |
| Period 1 ending 24 Nov. 2027 | Probability-weighted model | $47,759.2 | $5,877.4 | $7.44 |
| Period 1 ending 24 Nov. 2027 | Most likely outcome O2 | $48,768.8 | $6,238.0 | $7.90 |
| Period 2 ending 24 Nov. 2028 | Date-rebased MarketScreener consensus | $54,734.0 | $9,355.4 | $11.85 |
| Period 2 ending 24 Nov. 2028 | Probability-weighted model | $51,009.4 | $6,374.0 | $8.07 |
| Period 2 ending 24 Nov. 2028 | Most likely outcome O2 | $52,047.3 | $6,733.2 | $8.53 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| Period 1: consensus less O2 | $1,990.9 | $459.0 — derived pro-rata after-tax strategic gain; pre-valuation rebasing artifact | $144.5 — derived from $1,130.1 revenue gap at O2 net margin | $1,387.3 — residual; pure margin component not computable because consensus interest, tax and adjustments are undisclosed |
| Period 2: consensus less O2 | $2,622.2 | $0.0 identifiable; other basis differences not computable | $347.6 — derived from $2,686.7 revenue gap at O2 net margin | $2,274.6 — residual; pure margin component not computable because consensus details are undisclosed |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Trefis $263.29 DCF | Start from corrected probability-weighted model | $210.17 starting value | — |
| Trefis $263.29 DCF | Discount rate 9.32% → 9.00%, retaining model cash flows and 3.50% growth | **+$11.65 → $221.83** | FCFF/WACC versus owner cash flow/cost-of-equity basis |
| Trefis $263.29 DCF | Then terminal growth 3.50% → 2.00% | **−$21.64 → $200.19** | Detailed segment forecasts, reinvestment, debt bridge, return on new capital and share count |
| Morningstar $325 DCF, stale | Start from corrected probability-weighted model | $210.17 starting value | Fair value dated 29 May 2025 |
| Morningstar $325 DCF, stale | Discount rate 9.32% → 8.80% WACC, retaining model cash flows | **+$19.65 → $229.82** | FCFF/WACC versus owner cash flow/cost-of-equity basis |
| Morningstar $325 DCF, stale | Then shares 789.637 million → 954 million, holding total equity value constant | **−$39.60 → $190.23** | Years 11-20, Stage II investment/growth path, and subsequent acquisitions/ASR |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| None — no outcome changed | — | — | — | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agentic control plane | 0.25 | $355.88 |
| O2 | Durable incumbent | 0.40 | $211.93 |
| O3 | Interface erosion | 0.25 | $88.80 |
| O4 | Acquisition drag | 0.08 | $177.89 |
| O5 | Severe impairment | 0.02 | $0.00 |
| **Probability-weighted conclusion** |  | **1.00** | **$210.17** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| No applied findings | — | No change | No change |