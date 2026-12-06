# NVIDIA Corporation — Compare stage

**Result:** Outside research does not support changing the refuted **$250.36 probability-weighted value**, any outcome value, or any probability. One earlier omission is corrected: NVIDIA’s pending **$12.9 billion Hugging Face acquisition** belongs in the outside-topic register. It conditions O1–O3 but does not create a distinct outcome or presently quantify a cash-flow change.

Valuation date: **November 9, 2026**. Security: NVIDIA Corporation common stock, ticker **NVDA**, Nasdaq Global Select Market. Amounts are USD billions except per-share figures. S = sourced fact, D = derived amount, J = judgment.

Calculations are reproduced in [05-compare-consensus-bridge.ps1](/C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261109T213929Z-0dbd/workings/05-compare-consensus-bridge.ps1), SHA-256 `0DCABD8C55A82B1B87A636125F0B5273F74E5CC928A05F2EF2B1985E34EEBF29`. The decimal known-answer test returns `100 / 1.10 = 90.90909090909090909090909091`.

Sources were retrieved or rechecked November 9, 2026, 16:44–16:50 CST.

## Findings and corrections

### C1 — Consensus is materially above O2 in periods 1 and 2, but it does not correct O2

The public consensus expects:

- FY2027 revenue of **$409.9 billion**, EPS of **$9.29**, and Street-basis net income of **$225.6 billion**.
- FY2028 revenue of **$693.7 billion**, EPS of **$15.81**, and net income of **$380.0 billion**.
- FY2029 revenue of **$925.2 billion**, EPS of **$21.38**, and net income of **$499.6 billion**.

Coverage is 41/33 revenue/EPS contributors for FY2027, 42/32 for FY2028 and 38/20 for FY2029. These are aggregator figures sourced from Intrinio and Financial Modeling Prep, not accessible individual analyst reports. [Tenet Investing, “The full consensus, year by year,” FY2027–FY2029 table](https://tenetinvesting.com/stock/NVDA/analyst). Quarterly revenue and EPS were cross-checked against [TGMCharts, “Analyst Estimates,” quarterly and annual tables](https://tgmcharts.com/stocks/NVDA).

Rebased onto the model’s November-to-November periods, consensus revenue is **$614.8 billion in P1** and **$885.6 billion in P2**, compared with:

- Probability-weighted model: $537.6 billion and $661.3 billion.
- Highest-probability O2: $529.5 billion and $655.5 billion.

The P1 consensus is effectively an O1-scale near-term path. Primary evidence partly supports that scale: management preliminarily expected approximately 70% FY2028 revenue growth and described the forecast as supply constrained. However, that evidence was already the basis for O1; it does not invalidate O2’s distinct mechanism of faster multi-sourcing and a shortfall from management’s target. [NVIDIA, Q2 FY2027 corrected earnings-call transcript, pp. 3–8](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf).

Consensus therefore remains an outside diagnostic, not an input or probability-setting device.

### C2 — Consensus and the model use different earnings bases

The aggregator labels forecast earnings as “Street basis” and does not disclose each contributor’s adjustments. NVIDIA’s own latest reconciliation shows that its non-GAAP measure:

- includes SBC;
- excludes acquisition-related costs;
- excludes gains on equity securities; and
- retains a normalized other-income line.

For H1 FY2027, NVIDIA reported $469 million of adjustments to operating income, $23.707 billion of excluded security gains and $756 million of non-GAAP other income, net. [NVIDIA, Q2 FY2027 results, “Reconciliation of GAAP to Non-GAAP Measures,” especially operating income, other income and net income rows](https://nvidianews.nvidia.com/news/nvidia-announces-financial-results-for-second-quarter-fiscal-2027).

The model also includes SBC and removes income on separately valued assets, but it charges gross debt interest rather than forecasting net financial income. I therefore estimate the basis difference from:

- annualized acquisition adjustments: **$0.938 billion pretax**;
- annualized normalized other income: **$1.512 billion pretax**; and
- O2 modeled interest: **$1.472 billion in P1** and **$2.171 billion in P2**.

After 17% tax, the estimated basis components are **$3.255 billion in P1** and **$3.835 billion in P2**. This rebasing affects only the diagnostic comparison.

### C3 — Morningstar’s operating path is more favorable than the probability-weighted mix

Morningstar’s current fair-value estimate is **$310 per share**, with a wide-moat and very-high-uncertainty rating. Its disclosed operating thesis expects more than 70% gross margins, approximately 68% AI-accelerator share in 2030 and strong near-term Data Center growth. [Morningstar, “After Earnings, Is Nvidia Stock a Buy, a Sell, or Fairly Valued?”, “Fair Value Estimate for Nvidia”](https://global.morningstar.com/en-eu/stocks/after-earnings-is-nvidia-stock-buy-sell-or-fairly-valued-3); [Morningstar NVIDIA share overview, fair-value section](https://00215-prod-alb.eci0254d.eas.morningstar.com/uk/stockreport/default.aspx?ClientFund=0&CurrencyId=BAS&Id=0P000003RE&SecurityToken=0P000003RE%5D3%5D0%5DE0WWE%24%24ALL&tab=0&vw=sum).

Primary evidence supports present CUDA switching costs, strong current deployments and management’s near-term revenue target. It cannot establish Morningstar’s 2030 market share, continuing 70%-plus gross margins or the required owner-cash reinvestment. Morningstar’s full current cash-flow schedule and NVIDIA-specific WACC were unavailable publicly, so its $310 cannot be reconciled exactly to this model.

The **+$59.64** difference from this run’s weighted value is a diagnostic spread, not evidence for changing the DCF.

### C4 — Morningstar’s terminal convention is more conservative than this model’s O1/O2 terminal economics

Morningstar publicly describes a three-stage FCFF model:

1. five detailed forecast years;
2. a five- to 20-year competitive-advantage period, with 20 years for wide-moat companies; and
3. perpetuity after marginal ROIC reaches WACC.

[Morningstar, “Fair value,” first-, second- and third-stage methodology](https://admainnew.morningstar.com/webhelp/glossary_definitions/stocks/stocksglossary_Morningstar_Fair_Value.html).

This run’s O1 and O2 terminal returns on new capital are 93.96% and 64.54%, respectively, versus the 9.29% hurdle. Holding every P1–P10 flow and each outcome’s growth constant, but setting terminal marginal RONIC to 9.29%, changes terminal investment to:

\[
\text{terminal net investment}
=\frac{g}{r}\times\text{terminal NOPAT}.
\]

The probability-weighted value falls from **$250.36 to $225.17**, a **−$25.19** diagnostic effect. O3 and O4 rise slightly because their zero-growth terminal paths no longer require positive net growth investment.

This is not applied: terminal RONIC is a valuation convention, not a primary company fact, and Morningstar uses FCFF/WACC rather than the policy’s owner-cash/equity-hurdle convention.

### C5 — The earlier outside-topic table omitted Hugging Face

On September 2, NVIDIA agreed to acquire Hugging Face. Consideration comprises approximately **$11.9 billion for stockholders plus up to $1.0 billion of employee retention awards**. Closing is expected in the first half of 2027, subject to regulatory approvals. NVIDIA committed to keep the platform open and supporting other silicon vendors. [NVIDIA, September 2, 2026 Form 8-K, Item 8.01 “Other Events” and acquisition risk factors](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm).

This was available before the valuation date and should have appeared in the earlier outside-topic table.

Its mapping is:

- O1: potential distribution, developer and open-model ecosystem benefit.
- O2: an open platform that continues supporting multiple vendors.
- O3: possible mitigation of portability risk, offset by the contractual commitment to keep supporting competing silicon.

It does not satisfy any partition test by itself, and the filing gives no revenue, margin, customer-retention or owner-cash economics. Morningstar also described it as financially immaterial. Model policy excludes acquisitions as separate forecast lines. The correction therefore changes the topic register but not probabilities or values.

## Source quality and coverage

| Rank | Source | Quality and use |
|---:|---|---|
| 1 | SEC filings, NVIDIA releases and transcript | Primary evidence used to decide whether outside disagreements warrant adoption. |
| 2 | Morningstar Equity Research | Method-disclosed independent research; useful for operating and terminal-convention disagreement. The current full model and NVIDIA-specific WACC were inaccessible. |
| 3 | Tenet/FMP/Intrinio, TGMCharts/FMP and StockAnalysis/S&P Global | Data aggregators. Useful for dated consensus, contributor counts and ranges; adjustment definitions and individual analyst models are unavailable. |
| 4 | News, blogs and practitioner forums | Used only to identify financing, custom-silicon, leadership and AI-return topics; no forecast or probability was adopted from them. |

Direct current reports from major banks were not publicly accessible. This is a coverage gap. Price targets and market quotations were excluded.

The consensus page’s expected November 19 reporting date is stale: NVIDIA’s October 28 notice set the Q3 call for **November 17, 2026**. [NVIDIA, “Sets Conference Call for Third-Quarter Financial Results”](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Sets-Conference-Call-for-Third-Quarter-Financial-Results/default.aspx). This has no valuation effect.

## Consensus rebasing

P1 contains 83/98 of FY2027 Q4, FY2028 Q1–Q3 and 9/91 of FY2028 Q4. P2 contains the remaining 82/91 of FY2028 Q4, FY2029 Q1–Q3 and 9/91 of FY2029 Q4.

Available quarterly consensus supplied:

| Fiscal quarter | Revenue | EPS |
|---|---:|---:|
| FY2027 Q4 | $124.460bn | $2.74 |
| FY2028 Q1 | $142.880bn | $3.18 |
| FY2028 Q2 | $162.690bn | $3.65 |

FY2028 Q3 and Q4 were interpolated with equal sequential dollar/EPS increments constrained to the annual totals:

| Fiscal quarter | Revenue | EPS |
|---|---:|---:|
| FY2028 Q3 | $183.597bn D | $4.21 D |
| FY2028 Q4 | $204.503bn D | $4.77 D |

FY2029 quarters were allocated at constant sequential growth rates that reproduce its annual totals: **4.9864% revenue** and **4.6048% EPS** per quarter. Annual consensus net income was allocated to quarters in proportion to consensus EPS. Rebased EPS equals resulting net income divided by this run’s fixed **24.242 billion shares**.

O5 has no stable income-statement schedule. The probability-weighted accounting comparison assigns it zero revenue and net income; the resulting limitation applies to 0.5% of probability mass.

## Gap interpretation

Consensus exceeds O2 net income by **$57.407 billion in P1** and **$152.579 billion in P2**.

- Basis is the estimated Street/model convention difference described above.
- Scale applies O2’s net margin to the revenue difference.
- Margin is the exact remainder, encompassing the outside forecast’s higher operating profitability and any unidentified tax, financing or adjustment differences.

The components reproduce each gap exactly.

## Partition conclusion

The ordered rule remains O5 → O4 → O3 → O1 → residual O2. Hugging Face is cross-cutting and does not independently establish default, crystallized overbuild losses, sustained displacement or the O1 platform-revenue threshold. No overlap or coverage defect results, and all possible futures still reach exactly one outcome.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | Aggregator consensus, based on 41–42 revenue contributors, rebases to P1/P2 revenue of $614.8bn/$885.6bn versus O2’s $529.5bn/$655.5bn. Management’s approximately 70% FY2028 target partly supports the scale, but that primary evidence was already assigned to O1 and does not disprove O2’s multi-sourcing mechanism. | Partly confirmed | No | Cannot compute: two-year consensus supplies no outcome-specific reinvestment, financing, P3–P10 or terminal path. |
| C2 | Outside discrepancy | Street-basis consensus differs from the owner-cash model. NVIDIA’s H1 reconciliation confirms exclusion of investment gains and acquisition costs while retaining SBC and normalized other income. The diagnostic basis difference is estimated at $3.255bn in P1 and $3.835bn in P2. | Partly confirmed | No | O1–O5 and weighted value **$0.00 exact**; this corrects only the consensus comparison. |
| C3 | Outside discrepancy | Morningstar’s $310 fair value assumes a wide moat, continuing 70%-plus gross margins and about 68% accelerator share in 2030. Current deployments support the starting position, but primary evidence cannot establish those long-term figures and the full cash-flow schedule is unavailable. | Unresolved | No | Cannot compute from the published operating summary; the NVIDIA-specific WACC, reinvestment and full cash-flow schedule are missing. |
| C4 | Outside discrepancy | Morningstar’s published methodology fades marginal ROIC to WACC, unlike O1/O2’s perpetual terminal excess returns. Setting terminal RONIC to this run’s 9.29% hurdle is a method diagnostic, not company evidence. | Rejected as a correction | No | O1 **−$57.79**, O2 **−$16.40**, O3 **+$0.16**, O4 **+$0.04**, O5 **$0.00**; weighted **−$25.19 estimate**. |
| C5 | Outside discrepancy | The earlier outside-topic register omitted NVIDIA’s September 2 agreement to acquire Hugging Face for approximately $11.9bn plus up to $1.0bn of retention awards. Add it as an O1–O3 condition; the platform must remain open to competing silicon and no operating economics were disclosed. | Confirmed | Yes | O1, O2, O3 and weighted value **+$0.00 exact**; probabilities unchanged. |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending Nov. 9, 2027 | Outside consensus, rebased | **$614.802bn** | **$333.044bn** | **$13.74** |
| P1 ending Nov. 9, 2027 | Probability-weighted model | $537.618bn | $277.686bn | $11.45 |
| P1 ending Nov. 9, 2027 | O2 Contested standard | $529.468bn | $275.637bn | $11.37 |
| P2 ending Nov. 9, 2028 | Outside consensus, rebased | **$885.603bn** | **$482.652bn** | **$19.91** |
| P2 ending Nov. 9, 2028 | Probability-weighted model | $661.269bn | $327.643bn | $13.52 |
| P2 ending Nov. 9, 2028 | O2 Contested standard | $655.492bn | $330.074bn | $13.62 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1: consensus − O2 | **+$57.407bn** | +$3.255bn estimate | +$44.425bn D | +$9.727bn remainder |
| P2: consensus − O2 | **+$152.579bn** | +$3.835bn estimate | +$115.873bn D | +$32.871bn remainder |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| FY2028 approximately 70% growth and supply constraint | O1; conditions O2 | Already weighed; management transcript and current Rubin deployments | Raising O2 to this scale would increase P1/P2 revenue, but consensus supplies no complete cash-flow path. |
| Custom ASICs, TPU, Trainium, AMD and portability | O3; conditions O2 | Already weighed in customer and partner primary announcements | Faster majority deployment on alternatives raises O3 probability only when the partition’s deployment and economic-damage tests are supported. |
| Financing, guarantees and AI-customer return on capital | O4; tail O5 | Already weighed: $366bn commitments and $108.5bn maximum guarantees in Q2 10-Q Note 10 | Crystallized losses plus Data Center decline activate O4; default or restructuring activates O5. |
| Memory inflation and gross-margin reset | All operating outcomes | Already weighed: Q4 FY2027 71%–72% and FY2028 72%–73% management targets | Persistent inability to pass through costs lowers O1/O2 margins and can reinforce O4. |
| Hugging Face acquisition | O1, O2 and O3 | **Missing previously; now added.** SEC 8-K confirms price, pending close and continued multi-vendor support | Platform/developer benefit favors O1; openness preserves O2/O3. No quantified operating effect. |
| AWS and Oracle Rubin deployments | O1 and O2 | Already weighed; primary partner announcements show two million additional AWS GPUs and OCI general availability | Supports current adoption, but does not establish P3–P10 retention or platform-layer economics. |
| NVLink Fusion with custom processors | O1 and O2; mitigates O3 | Already weighed; MediaTek and Rebellions/SK Telecom announcements | May preserve networking/system revenue when custom accelerators gain share. Deployments remain prospective. |
| China export controls | O2–O4 | Already weighed; Q3 guidance assumes no China Data Center compute revenue | Lost access conditions O2; substitute ecosystems can reinforce O3; stranded commitments can reinforce O4. |
| CEO investigation and succession | O2; severe tail O5 | Already weighed; November 8 board statement reported an ongoing independent investigation and current confidence in Huang | No completed finding supports an outcome or probability change. |
| Sovereign, physical and agentic AI | O1 and O2 | Under-argued economically: announcements show deployments but no attributable owner cash | Adoption would raise ACIE/Edge revenue only when contracts, revenue and margins become observable. |
| Morningstar 68% 2030 share and 70%-plus margins | O1/O2 | Outside forecast; absent from primary long-term guidance | Would raise the central operating path, but cannot be adopted without primary market-share and margin evidence. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar fair value: **$310** | Reported outside value versus probability-weighted $250.36 | **+$59.64 diagnostic spread; not applied** | The spread is not itself a model convention. |
| Morningstar three-stage DCF | Terminal marginal RONIC changed to 9.29%, retaining this run’s P1–P10 flows, growth, leverage and hurdle | O1 −$57.79; O2 −$16.40; O3 +$0.16; O4 +$0.04; weighted **−$25.19**, producing $225.17 | Approximate because Morningstar discounts FCFF at WACC while this run discounts owner cash at the equity hurdle. |
| Morningstar three-stage DCF | Detailed horizon changed from ten years to five years | — | Not recomputable independently: Morningstar’s NVIDIA-specific year-five investment rate and year-six marginal ROIC are unavailable. |
| Morningstar wide-moat method | Five-to-20-year second-stage moat fade | — | Not recomputable: the current report does not disclose the exact fade length or annual NVIDIA cash flows. |
| Morningstar DCF | Discount rate changed from 9.29% equity hurdle to Morningstar WACC | — | Current NVIDIA-specific WACC is unavailable publicly. |
| Morningstar DCF | Share count changed to outside count | — | Current report does not state the valuation share count. |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounds | 32.0% | **$483.84** |
| O2 | Contested standard | 41.0% | **$205.40** |
| O3 | Open-stack displacement | 16.0% | **$50.18** |
| O4 | Financed overbuild | 10.5% | **$31.29** |
| O5 | Solvency break | 0.5% | **$0.00** |

Probability-weighted scenario value: **$250.36 per share**.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| C5 | O1 | 32.0% → 32.0% | $483.84 → $483.84 |
| C5 | O2 | 41.0% → 41.0% | $205.40 → $205.40 |
| C5 | O3 | 16.0% → 16.0% | $50.18 → $50.18 |