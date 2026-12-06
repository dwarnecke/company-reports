# NVIDIA Corporation (NVDA) — Equity Valuation Report

| Metadata | Value |
|---|---|
| Company and security | NVIDIA Corporation common stock, par value \$0.001, ticker NVDA, Nasdaq Global Select Market |
| Valuation date | October 29, 2026 |
| Quote date | October 29, 2026 regular-session close |
| Currency and units | U.S. dollars; financial statements in billions unless stated otherwise |
| Share basis | 24.242 billion point-estimate diluted shares, held constant with no buyback accretion |
| Forecast horizon | Ten successive twelve-month periods ending October 29, 2027 through October 29, 2036 |

## 1. Valuation Summary

The probability-weighted fair value is **\$158 per share**, calculated from the final reviewed outcome values and subjective probabilities below.

| Outcome | Probability | Per-share fair value |
|---|---:|---:|
| Platform Compounding | 35% | **\$278** |
| Workload Bifurcation | 33% | **\$150** |
| Open Compute | 16% | **\$49** |
| Demand Retrenchment | 15% | **\$23** |
| Corporate Restructuring | 1% | **\$0** |

The latest completed regular-session close was **\$214 USD on October 29, 2026**, according to StockAnalysis using S&P Global Market Intelligence data, at 4:00 p.m. EDT. [StockAnalysis, NVIDIA price history](https://stockanalysis.com/stocks/nvda/history/), retrieved October 29, 2026 at 18:53 CDT.

The quote is inside the modeled **\$0 to \$278** range, about **\$55** or **35%** above the full-precision weighted value. It exceeds the values of Workload Bifurcation, Open Compute, Demand Retrenchment and Corporate Restructuring, but is below Platform Compounding.

The gap could reflect market use of a different hurdle, a longer excess-return horizon, a different diluted-share path, buyback accretion or a different convention for funding shortfalls. This analysis uses a 9.18% hurdle, ten explicit years, 24.242 billion constant shares, no buyback accretion and direct owner funding of shortfalls at the hurdle. The quote is a comparison only and did not determine any outcome, probability, horizon or forecast.

The recorded joint review sensitivity is **\$160.85 to \$158.48, a -\$2.37 effect**, from setting the \$51.16 billion nonmarketable portfolio to zero and using 24.285 billion shares. It was calculated before the later two-point probability transfer from Platform Compounding to Workload Bifurcation and was not recomputed afterward. It is therefore a sensitivity on its stated base, not a replacement for the final \$158 weighted value. It excludes the **+\$0.01** guarantee upper bound and the unquantifiable other-reinvestment and Demand Retrenchment charge effects. The separately recorded nonmarketable-securities bound is -\$2.09 weighted.

The largest valuation drivers are:

- Durability of CUDA workflow switching costs and its complement network.
- Whether captive and specialized processors take routine inference and selected training.
- AI-service economics and customer financing.
- Gross-margin and reinvestment fades.
- The 9.18% common-equity hurdle.

Major limitations are that physical accelerator volumes and comparable system prices are not disclosed, the exact tax allocation to equity-security gains is unavailable, other-reinvestment lives and timing are judgmental, \$51.16 billion of nonmarketable securities enters at carrying value, and the exact October 29 diluted share count is unavailable.

If the market converges to the weighted value, an expected recognition horizon is **two to three years**. Workload Bifurcation satisfies its modeled test by P2, while Open Compute and Demand Retrenchment satisfy theirs by P3. Catalysts include reported custom-silicon workload share, broad portability and NVIDIA pricing evidence, FY2028 demand and margin delivery, working-capital normalization, and realized credit, lease, guarantee or commitment losses.

Platform Compounding can take longer to prove because much of its value rests on sustained P3–P10 cash generation and terminal moat durability. Corporate Restructuring is event-driven and may never occur. The horizon is invalidated if the observable tests remain unresolved beyond P3, disclosure no longer permits them, or an unmodeled structural change alters the business. Market convergence is not guaranteed.

## 2. Business Overview

NVIDIA sells accelerated-computing platforms spanning processors, networking, systems and software. Its disclosed revenue categories are Compute & Networking and Graphics, while Data Center is the dominant end market.

TTM revenue is **\$302.97 billion**:

- Compute & Networking: **\$275.41 billion**, or 90.90%.
- Graphics: **\$27.56 billion**, or 9.10%.

H1 FY2027 Data Center revenue was \$164.27 billion, including \$91.76 billion from Hyperscale and \$72.51 billion from AI Clouds, Industrial & Enterprise. Q2 Data Center revenue was \$89.02 billion. [NVIDIA Q2 FY2027 Form 10-Q, Notes 13 and MD&A, pp. 21–23 and 28–29](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm).

The economic engine is the combination of accelerator systems, networking and the CUDA software ecosystem. Blackwell Ultra drove the latest expansion, while Rubin is the next platform transition. Gaming, professional visualization, automotive and OEM revenue diversify the company but are much smaller than Data Center.

The analysis forecasts Compute and Graphics separately, using disclosed revenue plus volume and price/mix indices because NVIDIA does not disclose comparable accelerator unit volumes or system ASPs.

Demand is concentrated. Three direct customers represented 16%, 15% and 13% of H1 FY2027 revenue, and five customers represented 22%, 14%, 13%, 11% and 10% of receivables at July 26, 2026. This matters because several large customers simultaneously buy NVIDIA systems and develop Maia, MTIA, Trainium, TPU or other custom silicon.

Management’s recorded Q3 FY2027 guidance was revenue of **\$108.00 billion ±2%**, gross margin of **74.0% ±50 basis points**, GAAP operating expense of \$9.20 billion and an FY2027 tax rate of 16%–18%, with no China Data Center compute revenue assumed.

Management also described preliminary FY2028 growth of approximately 70%, Rubin supply constraints and FY2028 gross margins settling around 72%–73%. These statements bound near-term paths but were not adopted unconditionally. [NVIDIA Q2 FY2027 results, Outlook](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Second-Quarter-Fiscal-2027/); [Q2 FY2027 transcript, pp. 2 and 6–9](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf).

## 3. Competitive Moat

Only barriers already installed, issued or demonstrated qualify. Product speed, AI-market growth, revenue scale, margins, installed base, management capability, supplier access, partnerships and liquidity are not separate moats.

| Moat | Bucket | Benefit | Barrier | Durability class | End condition | Forecast effect |
|---|---|---|---|---|---|---|
| CUDA software and workflow lock-in | Switching costs and lock-in | Retained demand because customers avoid rewriting, validation, optimization, retraining and operating risk | Installed code and workflows tied to CUDA, supported by hundreds of libraries, APIs and SDKs across more than 6,000 applications and 7.5 million developers | **Structural**, conditional on portability remaining costly | Abstraction, translation or rival software makes migration and validation routine, or a technology change makes CUDA irrelevant | Supports P1–P10 retention, margins and terminal returns above 9.18% in Platform Compounding; survives more narrowly outside captive workloads in Workload Bifurcation |
| CUDA developer and complement ecosystem | Network effects | More developers, applications, libraries, systems and cloud availability raise value for other users and complements | A rival must reproduce a mutually reinforcing software, developer, server and cloud ecosystem rather than merely a fast chip | **Structural**, conditional on continued self-reinforcement | Complements become hardware-agnostic or routinely multihome, or activity shifts to another platform | Supports terminal excess returns in Platform Compounding and, more narrowly, Workload Bifurcation; contributes no terminal premium after the Open Compute end condition |
| Issued patents | Protected IP | Exclusive practice or licensing and delayed copying; the amount is not separately measured | Issued legal rights already in force | **Time-boxed**, right by right | Expiry, invalidation or design-around; disclosed portfolio expiries run from March 2026 through June 2045 | Supports only the protected explicit-period economics of particular rights; no terminal excess return is assigned to patents as a class |
| Protected trade secrets | Protected IP | Delayed imitation of non-public methods and know-how | Confidentiality controls, NDAs and non-public knowledge already in place | **Outcome-dependent** | Leakage, independent development or substitution | May support execution within outcomes but is not separately quantified and does not independently justify terminal excess return |

Evidence against durability attacks the two structural CUDA moats through identifiable erosion channels:

- **Rival entry and customer power:** Microsoft Maia, Meta MTIA, Amazon Trainium and Google TPU demonstrate that the largest buyers can direct routine workloads to captive silicon while retaining NVIDIA for other uses.
- **Substitution and technology change:** TorchNeuron, Modular’s hardware-neutral stack, AMD ROCm and open frameworks seek to reduce code-porting and validation costs. Current evidence demonstrates mechanisms and deployments, not CUDA-scale breadth.
- **Complement multihoming:** TPU availability through Oracle and heterogeneous deployments at Meta and Oracle make software and cloud complements less exclusive.
- **Regulation:** China export restrictions remove demand and encourage competing developer ecosystems.
- **Legal expiry and challenge:** patents expire, can be invalidated and can be designed around; this is why they are time-boxed rather than structural.

The classification drives the forecasts directly:

- Platform Compounding retains both structural CUDA barriers and supports terminal implied RONIC of 24.86%.
- Workload Bifurcation retains a narrower external-platform moat and supports 19.23%.
- Open Compute assumes the switching-cost and network-effect end conditions have occurred. No structural moat is established there, and terminal RONIC fades to 9.27%, near the 9.18% hurdle.
- Demand Retrenchment can retain technical switching costs, but weak customer economics limit terminal RONIC to 10.15%.
- Corporate Restructuring is valued through recovery, not moat-supported cash flow.

## 4. Financial Analysis

### Baseline and history

The TTM bridge is $\text{FY2026}+\text{H1 FY2027}-\text{H1 FY2026}$.

| Line | FY2026 | H1 FY2027 | H1 FY2026 | TTM |
|---|---:|---:|---:|---:|
| Revenue | \$215.94bn | \$177.84bn | \$90.81bn | **\$302.97bn** |
| Net income attributable to common | \$120.07bn | \$118.01bn | \$45.20bn | **\$192.88bn** |
| D&A | \$2.84bn | \$2.12bn | \$1.28bn | **\$3.69bn** |
| Capex | \$6.04bn | \$4.43bn | \$3.12bn | **\$7.35bn** |
| Working-capital investment | \$15.95bn | \$27.16bn | \$2.37bn | **\$40.75bn** |
| SBC, already expensed | \$6.39bn | \$3.95bn | \$3.10bn | **\$7.24bn** |

| Fiscal period | Revenue | Gross margin | Operating margin | Reported net margin | Capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| FY2022 | \$26.91bn | 64.93% | 37.31% | 36.23% | 3.63% | 4.36% | 12.50% | 7.45% |
| FY2023 | \$26.97bn | 56.93% | 15.66% | 16.19% | 6.80% | 5.72% | 8.18% | 10.04% |
| FY2024 | \$60.92bn | 72.72% | 54.12% | 48.85% | 1.75% | 2.48% | 6.11% | 5.83% |
| FY2025 | \$130.50bn | 74.99% | 62.42% | 55.85% | 2.48% | 1.43% | 7.19% | 3.63% |
| FY2026 | \$215.94bn | 71.07% | 60.38% | 55.60% | 2.80% | 1.32% | 7.39% | 2.96% |
| TTM July 2026 | \$302.97bn | 74.67% | 65.21% | 63.66% | 2.43% | 1.22% | 13.45% | 2.39% |

### Earnings quality and owner cash

Reported TTM net income contains **\$30.55 billion of pre-tax net equity-security gains**. The tax allocation is not disclosed. Applying the TTM effective tax rate of 16.0453% gives a provisional after-tax adjustment of \$25.65 billion and normalized net income of \$167.23 billion:

$$
\text{Provisional normalized NI}
=\$192.88\text{bn}-\$25.65\text{bn}
=\$167.23\text{bn}.
$$

The conventional owner-cash baseline is:

$$
\text{Owner cash}
=\text{normalized NI}+\text{D\&A}-\text{capex}-\Delta\text{working capital}.
$$

Using the TTM inputs gives **\$122.82 billion**, or 40.54% of revenue. After the recorded \$15.94 billion Groq payment, \$1.16 billion of other acquisitions and \$0.12 billion of financed-capex principal, the provisional amount is **\$105.60 billion**, or 34.85%.

The tax approximation and sustainability of these unusual reinvestments remain judgments. SBC is already an expense and is never added back.

### Reinvestment, debt and funding

Working-capital investment of **\$40.75 billion**, or 13.45% of revenue, is the largest conventional reinvestment claim and is driven mainly by receivables and inventory. It exceeds the 6.11%–8.18% range in FY2023–FY2025.

Capex is only 2.43% of TTM revenue, reflecting NVIDIA’s fabless structure, but the economic reinvestment burden also includes capacity advances, ecosystem spending, cloud agreements, leases and equity support.

At July 26, 2026, debt carrying value was **\$33.37 billion** and gross contractual principal was \$33.50 billion:

- \$1.00 billion due within one year.
- \$15.00 billion in years two through five.
- \$7.50 billion in years six through ten.
- \$10.00 billion thereafter.

Filed principal and effective rates imply annual interest of **\$1.48 billion** and a 4.4102% weighted effective cost. This replaced the earlier \$1.17 billion judgment. Debt is held constant with sustainable refinancing and zero net borrowing.

Identified cash and investments total \$155.48 billion. After excluding \$43.59 billion of tax-sensitive or sale-locked amounts and reserving a judgmental \$15.00 billion minimum operating balance, gross excess assets are **\$96.89 billion**. That amount includes **\$51.16 billion of nonmarketable securities** at carrying value, a material realization limitation.

Commitments create a second funding layer:

- \$279 billion of supply and capacity commitments.
- \$36 billion of AI-cloud agreements.
- \$20 billion of uncommenced third-party data-center leases.
- \$99 billion of equity investments.
- \$25 billion of additional investment commitments.
- A conditional OpenAI-related residual-value guarantee capped at \$105 billion.

These are not all present liabilities, but they make weak customer economics consequential. Under the valuation convention, owners fund any negative owner cash at 9.18% without dilution; Demand Retrenchment requires this in P3.

## 5. Outcome Formation

The outcomes were formed as distinct causal mechanisms before valuation, not as high, medium and low growth bands. Cross-cutting macroeconomic, cyber, export-control, antitrust, power, manufacturing, memory, Taiwan or international shocks are assigned through the same ordered rule rather than treated as separate outcomes.

### Partition rule

1. **Corporate Restructuring first:** assign O5 upon court-supervised restructuring or liquidation, uncured debt or guarantee default, out-of-court creditor impairment, or loss of going-concern status.
2. **Demand Retrenchment second:** absent O5, assign O4 after two consecutive period ends show broad AI-capacity demand or economics failure not primarily caused by migration to competing silicon, supported by at least two recorded corroborants such as falling utilization or pricing, broad cancellations, customer insolvency, guarantee or credit losses, or material inventory and commitment write-offs.
3. **Open Compute third:** with durable aggregate demand, assign O3 after two consecutive period ends show routine production portability across at least three major accelerator families or comparable rival reach, together with broad NVIDIA pricing or share loss across hyperscale and non-hyperscale markets. Captive-only loss is excluded.
4. **Workload Bifurcation fourth:** with durable demand and material external CUDA captivity, assign O2 when captive or specialized processors become primary for routine internal workloads at multiple hyperscalers or model companies while NVIDIA remains important for frontier training, flexible workloads, networking and external customers.
5. **Platform Compounding residual:** assign every remaining future to O1.

The order makes the set mutually exclusive and jointly exhaustive. O5 supersedes operations; O4 requires demand failure; O3 requires broad external portability and pricing/share loss; O2 requires surviving external CUDA captivity; O1 is the residual.

### Probability judgments

The initial probabilities were:

- Platform Compounding: 37%.
- Workload Bifurcation: 31%.
- Open Compute: 16%.
- Demand Retrenchment: 15%.
- Corporate Restructuring: 1%.

Current guidance, Rubin production, AWS’s two-million-GPU order and the installed CUDA ecosystem supported Platform Compounding. Custom processors already in production supported Workload Bifurcation. Open Compute received less weight because portability mechanisms exist but had not matched CUDA’s breadth. Financing, commitments and guarantees supported a material Demand Retrenchment probability, while current cash generation kept restructuring remote.

The external comparison found new primary evidence that Meta and Oracle were expanding NVIDIA systems while Meta also ran AMD systems and Oracle added Google TPU availability. This strengthens coexistence without satisfying Open Compute’s broad-portability and pricing-loss tests.

The final change moved two probability points from Platform Compounding to Workload Bifurcation: **35%, 33%, 16%, 15% and 1%**. Its included weighted effect is **-\$2.57 per share**.

Contrary evidence remains two-sided. Strong current utilization, formal guidance, AWS orders and CUDA deployment argue against near-term demand collapse or wholesale displacement. Customer concentration, captive silicon, portable software, China exclusion, memory-cost pressure, customer financing and large commitments argue against treating Platform Compounding as certain.

## 6. Valuation Approach

### Cash-flow basis and timing

The valuation discounts nominal U.S.-dollar cash attributable to common shareholders:

$$
\text{Owner cash}_t
=\text{normalized NI}_t+\text{D\&A}_t-\text{capex}_t-\Delta\text{WC}_t-\text{other reinvestment}_t.
$$

Net income is after interest, minority claims and SBC expense. SBC is not added back. Income earned by separately valued excess assets is removed.

P1 covers October 30, 2026 through October 29, 2027 and comprises the remaining Q4 FY2027 plus Q1–Q3 FY2028. Cash generated from July 27 through the valuation date is already elapsed and excluded; the July 26 balance sheet remains the latest filed opening balance.

Shares remain **24.242 billion**, derived from 24.147 billion outstanding plus 0.095 billion dilutive awards at July 26, 2026. Debt and shares remain constant; owners fund shortfalls at the hurdle without dilution. Excess assets are added once.

### Hurdle rate

The common-equity hurdle contains only the Treasury yield and implied equity-risk premium:

$$
r=0.0498+0.0420=0.0918=9.18\%.
$$

The components are:

- U.S. Treasury **4.98% nominal ten-year par yield observed October 29, 2026**.
- Damodaran **4.20% U.S. implied ERP observed October 1, 2026**, trailing-twelve-month adjusted-payout series.

Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value=2026); [Damodaran, implied ERP data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/implpr.html), retrieved October 29, 2026 at 18:19:53 CDT.

### Terminal economics

For O1–O4:

$$
TV_{10}=\frac{\text{Owner cash}_{11}}{r-g}
$$

$$
\text{Equity value}
=\sum_{t=1}^{10}\frac{\text{Owner cash}_t}{(1+r)^t}
+\frac{TV_{10}}{(1+r)^{10}}
+\text{excess assets}.
$$

| Outcome | Terminal growth | P11 owner cash | Implied RONIC | Balance-sheet RONIC | Hurdle | Terminal share of equity |
|---|---:|---:|---:|---:|---:|---:|
| Platform Compounding | 3.0% | \$569.17bn | 24.86% | 24.14% | 9.18% | 56.69% |
| Workload Bifurcation | 2.5% | \$288.59bn | 19.23% | 18.76% | 9.18% | 49.35% |
| Open Compute | 2.5% | \$61.82bn | 9.27% | 9.04% | 9.18% | 32.24% |
| Demand Retrenchment | 2.5% | \$38.60bn | 10.15% | 9.90% | 9.18% | 43.24% |

Only the structural CUDA switching-cost and complement-network moats support returns materially above the hurdle in O1 and O2. O3 fades to approximately the hurdle after those barriers end. Patents do not support terminal excess returns.

| Outcome | PV explicit owner cash | PV terminal value | Excess assets | Equity value | Per-share value |
|---|---:|---:|---:|---:|---:|
| Platform Compounding | \$2,826.28bn | \$3,826.68bn | \$96.89bn | \$6,749.85bn | **\$278** |
| Workload Bifurcation | \$1,745.64bn | \$1,795.06bn | \$96.89bn | \$3,637.60bn | **\$150** |
| Open Compute | \$711.23bn | \$384.53bn | \$96.89bn | \$1,192.65bn | **\$49** |
| Demand Retrenchment | \$218.33bn | \$240.10bn | \$96.89bn | \$555.32bn | **\$23** |
| Corporate Restructuring | Not applicable | Not applicable | Recovery mechanism | \$0.00bn | **\$0** |

Corporate Restructuring uses a recovery schedule. Full excess assets plus 30% operating-asset recovery, less on-balance claims, the full \$105 billion guarantee cap and a 10% supply-cancellation claim, produce a \$73.36 billion event deficit, \$67.19 billion present deficit and an unfloored value of -\$2.77 per share.

Limited liability floors reported common value at \$0. The recovery percentages and full guarantee call are judgments.

## 7. Outcome Distribution

| ID | Name | Meaning | Probability | Per-share value |
|---|---|---|---:|---:|
| O1 | Platform Compounding | AI demand compounds across training, inference, enterprise, sovereign and physical AI while CUDA switching costs and its complement network remain the general platform | 35% | **\$278** |
| O2 | Workload Bifurcation | AI demand remains strong, but captive and specialized processors take routine workloads while NVIDIA retains frontier, flexible, networking and external-platform demand | 33% | **\$150** |
| O3 | Open Compute | Hardware-neutral frameworks and rival ecosystems make production migration routine, causing broad NVIDIA share and pricing loss despite durable aggregate AI demand | 16% | **\$49** |
| O4 | Demand Retrenchment | AI-service economics and financing fail, triggering cancellations, credit and commitment losses before a smaller installed market stabilizes | 15% | **\$23** |
| O5 | Corporate Restructuring | Demand, guarantee, commitment or other shocks exhaust liquidity and cause restructuring or liquidation, leaving common equity with zero recovery on the representative path | 1% | **\$0** |

**Platform Compounding** reaches \$1.60 trillion of P10 revenue, a 66% gross margin and 34.8% owner-cash margin. Structural CUDA barriers support excess terminal returns.

**Workload Bifurcation** reaches \$1.18 trillion of P10 revenue, a 58% gross margin and 23.9% owner-cash margin. Captive silicon takes routine workloads, but external CUDA captivity survives.

**Open Compute** reaches \$630 billion of P10 revenue, a 46.5% gross margin and 10.0% owner-cash margin. Broad portability removes former CUDA excess returns.

**Demand Retrenchment** contracts in P2–P3, requires \$42.29 billion of owner funding in P3, and later stabilizes at \$424 billion of P10 revenue and an 8.7% owner-cash margin.

**Corporate Restructuring** is event-valued and floors equity at zero after an unfloored negative recovery.

## 8. Risks and Sensitivities

The core adverse evidence is customer concentration, production deployment of custom silicon, software portability, China exclusion, high working-capital needs, large supply and capacity commitments, customer credit support and the conditional guarantee.

Favorable contrary evidence is current utilization, formal guidance, Rubin production, the AWS order, strong present margins and substantial owner cash. Both sets are embedded in the distribution rather than appended as an undifferentiated risk premium.

### Review findings

| Finding | Disposition | Applied or not | Signed per-share effect |
|---|---|---|---:|
| F1 — Forecast interest used a judgmental \$1.17bn instead of the filed \$1.48bn effective cost | Replaced with filed principal-weighted effective interest in P1–P11 | **Applied; included in headline** | O1 -\$0.14; O2 -\$0.13; O3 -\$0.13; O4 -\$0.13; weighted **-\$0.13** |
| F2 — Terminal return used NI rather than NOPAT | Terminal-return disclosures corrected to NOPAT; cash flow unchanged | **Applied** | **\$0.00** |
| F3 — Patents were treated as structural through the horizon | Patents reclassified as time-boxed right by right; trade secrets outcome-dependent | **Applied** | **\$0.00** |
| F4 — \$51.16bn of nonmarketable securities enters excess assets at carrying value | Carrying value retained; zero-recovery downside disclosed | Not applied | **-\$2.09 weighted**, bound; -\$2.11 in O1–O4 |
| F5 — Other-reinvestment ratios and asset lives lack filed timing support | Retained as labeled judgments until contract timing and asset lives are available | Not applied | Not computable; timing, amortization and impairment make direction indeterminate |
| F6 — O4’s \$50bn, \$57bn, \$20bn and \$10bn charge schedule is not established by the filing | Retained as a representative-path judgment | Not applied | Positive if losses are smaller, noncash or recoverable; no evidence-based amount |
| F7 — The \$105bn guarantee is a conditional cap, not a certain restructuring claim | Zero recovery retained as representative; exclusion bound disclosed | Not applied | **+\$0.01 weighted**, upper bound; O5 +\$1.20 |
| F8 — 24.242bn shares is a point estimate; filed weighted-average diluted shares were 24.285bn | Point estimate retained; alternate-share sensitivity disclosed | Not applied | **-\$0.28 weighted** on the recorded pre-Compare probability base |
| Final arithmetic, timing, discounting, table and partition checks | All outcome values reproduced to materially less than one cent; probability sum is exactly 1.00 | No further change | **\$0.00** |

Among quantified unapplied effects, the net direction is downward because the F4 and F8 downside bounds exceed F7’s upside bound. They cannot all be added mechanically: the recorded joint F4/F8 test already accounts for overlap, uses the pre-Compare probability base, and excludes the unquantifiable F5/F6 effects.

### Rate and fade sensitivities

The following ±100-basis-point values were recorded before the minor interest correction and are therefore approximate sensitivities rather than corrected headline values.

| Outcome | 8.18% hurdle | 9.18% base | 10.18% hurdle |
|---|---:|---:|---:|
| Platform Compounding | \$333 | \$278 | \$239 |
| Workload Bifurcation | \$175 | \$150 | \$132 |
| Open Compute | \$55 | \$49 | \$45 |
| Demand Retrenchment | \$26 | \$23 | \$21 |
| Corporate Restructuring | \$0 | \$0 | \$0 |

Holding P5 operating and reinvestment ratios into the terminal period, rather than completing the modeled fade, produces \$296, \$166, \$56 and \$23 for O1–O4. Relative to corrected values, the effects are approximately **+\$18, +\$16, +\$7 and +\$0.21**.

This demonstrates that moat life, margin fade and reinvestment are material, especially in O1 and O2.

The weighted value rises if evidence moves probability toward Platform Compounding, lowers the hurdle, extends excess-return duration or reduces reinvestment. It falls if coexistence broadens into Open Compute, customer economics trigger Demand Retrenchment, the hurdle rises, nonmarketable investments realize below carrying value, or diluted shares exceed the point estimate. A two-point move from O1 to O2 changed the weighted value by **-\$2.57**.

## 9. External Comparisons

Outside targets and consensus never entered the DCF. They were used only to identify topics and method differences.

| Source and quality | Disagreement | Decision | Evidence and effect | Applied? |
|---|---|---|---|---|
| NVIDIA/Meta, AMD/Meta, NVIDIA/Oracle and Google Cloud/Oracle — primary announcements | The analysis understated the speed of simultaneous NVIDIA and rival/custom deployments | **Adopt** as a probability change from O1 to O2 | Heterogeneous deployments support coexistence without satisfying O3; weighted effect **-\$2.57** | **Yes** |
| Morningstar September 3 — professional research | \$310 deterministic value, wide moat, strong FY2027–28 demand and long-run 70%-plus gross margin | **Reject as a correction** | Primary guidance supports near-term demand and 72%–73% FY2028 margins, not an indefinite 70%-plus margin or one deterministic path | No |
| October 29 Tenet consensus — aggregator | P1/P2 Street earnings exceed all modeled outcomes | **Unresolved diagnostic** | Street EPS is not GAAP; exact reconciliation and a defensible whole-path DCF effect are unavailable | No |
| S&P Visible Alpha — professional consensus research | Pre-Q2 consensus expected 44% FY2028 growth | **Reject as stale** | Primary management guidance of approximately 70% superseded it; incremental effect \$0 | No |
| Krause Fund — student research | \$207 DCF using 12.67%, nine years, 279.2% continuing ROIC and 24.3bn shares | **Reject as a factual comparator; retain as method diagnostic** | Predates June debt issuance, Q1/Q2 and FY2028 guidance; headline difference about +\$49 | No |
| Reddit five-year DCF — forum/blog | Approximately \$213 using 10%, five years and 3% terminal growth | **Reject** | Incomplete FCFF model and unaudited reinvestment; headline difference about +\$55 | No |
| Morningstar moat framework — professional methodology | Wide moat implies advantages beyond twenty years | **Reject as a model correction** | This analysis uses explicit probabilities for moat survival and erosion; no isolated effect is recomputable | No |

The consensus comparison, rebased only approximately onto the forecast dates and adjusted for after-tax SBC, put P1/P2 net income at \$351.53 billion and \$469.70 billion. O1 was 6%–7% below that proxy; other outcomes were lower by design. Exact matching-basis GAAP consensus was unavailable, so no schedule changed.

Method diagnostics each start from the **\$158** weighted value and are not sequential:

| Outside method | One convention changed | Diagnostic value | Effect | Applied? |
|---|---|---:|---:|---|
| Krause | Hurdle 9.18% to 12.67% | \$104 | -\$55 | No |
| Krause | Explicit horizon ten to nine years | \$161 | +\$2.80 | No |
| Krause | Terminal RONIC set to 279.2% | \$170 | +\$12 | No |
| Krause | Shares 24.242bn to 24.300bn | \$158 | -\$0.38 | No |
| Reddit | Hurdle 9.18% to 10.00% | \$141 | -\$18 | No |
| Reddit | Explicit horizon ten to five years | \$169 | +\$10 | No |
| Reddit | Terminal growth 3.0% in every outcome | \$161 | +\$2.37 | No |

## 10. Sources and Calculations

### Source register

| Publisher and document | Precise locator and use | Retrieval record |
|---|---|---|
| SEC / NVIDIA, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm) | Cover; statements pp. 51, 53 and 55; debt pp. 69–70; tax pp. 72–73; segments pp. 77–78; Intellectual Property and Risk Factors | October 29, 2026, 18:19:53 CDT |
| SEC / NVIDIA, FY2025 Form 10-K | Statements pp. 50 and 54 and segment history pp. 78–79; used with FY2026 filing for the five-year series | October 29, 2026, 18:19:53 CDT. The condensed research record retained the locator but not the URL; this is a source-register gap |
| SEC / NVIDIA, [Q1 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000052/nvda-20260426.htm) | Statements and cash flow pp. 3 and 7; quarter capex and D&A run rates | October 29, 2026, 18:34:42 CDT |
| SEC / NVIDIA, [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm) | Cover; statements pp. 3, 5 and 8; EPS p. 10; investments pp. 12–13; debt pp. 16–17; segments pp. 21–23 and 28; commitments and liquidity pp. 24–32; Risk Factors | October 29, 2026, 18:19:53 CDT; model-specific reread 18:34:42 CDT |
| NVIDIA Investor Relations, [Q2 FY2027 results](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Second-Quarter-Fiscal-2027/) | Q2 summary and Outlook; Q3 revenue, margin, opex and tax guidance | October 29, 2026, 18:25:47 CDT; model-specific reread 18:34:42 CDT |
| NVIDIA Investor Relations, [Q2 FY2027 corrected transcript](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf) | Management remarks pp. 2–6; Q&A pp. 7–14; FY2028 outlook, customer financing, custom silicon and margin pressure | October 29, 2026, 18:25:47 CDT; model-specific reread 18:34:42 CDT |
| SEC / NVIDIA, [August 17, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000069/nvda-20260817.htm) | Items 1.01 and 2.03, especially lines 60–74; \$105bn guarantee cap, triggers and duration | October 29, 2026, 18:25:47 CDT |
| SEC / NVIDIA, [September 2, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm) | Item 8.01, lines 59–75; pending Hugging Face purchase and open-platform commitment | October 29, 2026, 18:25:47 CDT |
| U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value=2026) | October 29, 2026 ten-year nominal par yield, 4.98% | October 29, 2026, 18:19:53 CDT |
| Aswath Damodaran, [Implied ERP data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/implpr.html) | October 1, 2026 U.S. implied ERP, trailing-twelve-month adjusted payout, 4.20% | October 29, 2026, 18:19:53 CDT |
| AWS and NVIDIA, [two-million-GPU partnership](https://press.aboutamazon.com/aws/2026/8/aws-and-nvidia-to-deliver-2-million-additional-gpus-and-next-generation-infrastructure-for-agentic-and-physical-ai) | Additional NVIDIA GPUs through Q2 FY2029; coexistence with Trainium | October 29, 2026, 18:25:47 CDT |
| Microsoft, [Azure Maia multi-gigawatt deployment](https://blogs.microsoft.com/blog/2026/10/12/microsoft-to-expand-azure-maia-system-to-multi-gigawatt-deployments/) | Maia 200 production and Maia 300 deployment sections | October 29, 2026, 18:25:47 CDT |
| Meta, [custom silicon for AI workloads](https://about.fb.com/news/2026/03/expanding-metas-custom-silicon-to-power-our-ai-workloads/amp/) | “Four Chips in Two Years,” “Inference-First Focus” and portfolio approach | October 29, 2026, 18:25:47 CDT |
| Google Cloud, [TPUs on Oracle Cloud](https://cloud.google.com/blog/products/infrastructure/bringing-google-tpus-to-oracle-cloud-infrastructure) | 2027 deployment timing and TPU silicon-to-software discussion | October 29, 2026, 18:25:47 CDT |
| Amazon, [custom-chip history](https://www.aboutamazon.com/news/aws/amazon-ai-chips-business-history) and [TorchNeuron](https://www.aboutamazon.com/news/innovation-at-amazon/torchneuron-pytorch-aws-trainium-chips-ai) | Custom-chip run rate; PyTorch portability and upstream contributions | October 29, 2026, 18:25:47 CDT |
| AMD, [Q2 2026 results](https://ir.amd.com/news-events/press-releases/detail/1295/amd-reports-second-quarter-2026-financial-results) and [Meta infrastructure announcement](https://newsroom.amd.com/news/meta-ai-infrastructure-update/) | Data Center revenue, customer deployments and ROCm/custom-GPU work | October 29, 2026, 18:25:47 CDT |
| Qualcomm, [Modular acquisition](https://www.qualcomm.com/news/releases/2026/06/qualcomm-to-acquire-modular) and Modular, [ModCon 2026](https://www.modular.com/blog/modcon-announcements) | Silicon-agnostic compute layer and supported hardware | October 29, 2026, 18:25:47 CDT |
| U.S. Bureau of Industry and Security, [semiconductor export review policy](https://www.bis.gov/press-release/department-commerce-revises-license-review-policy-semiconductors-exported-china) | January 13, 2026 H200 case-by-case licensing requirements | October 29, 2026, 18:25:47 CDT |
| NVIDIA/Meta, [expanded collaboration](https://nvidianews.nvidia.com/news/nvidia-and-meta-to-expand-collaboration-on-muse-and-muse-family-of-models-amid-robust-growth); AMD/Meta, [strategic partnership](https://ir.amd.com/news-events/press-releases/detail/1302/amd-and-meta-advance-strategic-partnership-to-power-metas-superintelligence-infrastructure); NVIDIA/Oracle, [Rubin expansion](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-and-Oracle-Expand-NVIDIA-Vera-Rubin-to-Multi-Gigawatt-Scale-and-Bring-NVIDIA-Vera-CPU-to-Oracle-Cloud-Infrastructure/default.aspx) | Simultaneous NVIDIA and rival/custom-system deployment that moved two probability points from O1 to O2 | October 29, 2026; exact retrieval time not retained |
| Morningstar, [September 3 valuation](https://www.morningstar.com/stocks/after-earnings-is-nvidia-stock-buy-sell-or-fairly-valued-7) and [moat definition](https://www.morningstar.com/investing-definitions/economic-moat) | Outside value, margin path and wide-moat convention | October 29, 2026; exact retrieval time not retained |
| Tenet, [NVDA consensus tables](https://tenetinvesting.com/stock/NVDA/analyst); S&P Visible Alpha, [post-Q2 outlook](https://www.spglobal.com/market-intelligence/en/news-insights/research/2026/09/nvidia-postq-growth-outlook-resets-expectations-well-above-preq-consensus) | P1/P2 Street earnings proxy and stale pre-guidance growth comparison | October 29, 2026; exact retrieval time not retained |
| Krause Fund, [NVIDIA report](https://students.tippie.uiowa.edu/sites/students.tippie.uiowa.edu/files/2026-04/s26-NVIDIA-Corp.pdf), pp. 1–8; Reddit, [five-year DCF](https://www.reddit.com/r/NvidiaStock/comments/1v8tubb/nvda_investment_thesis_current_valuation_fair/) | Outside DCF convention diagnostics | October 29, 2026; exact retrieval time not retained |
| StockAnalysis, [NVDA price history](https://stockanalysis.com/stocks/nvda/history/) | October 29, 2026 regular-session close, rounded to \$214, at 4:00 p.m. EDT; source identifies S&P Global Market Intelligence as data provider | October 29, 2026, 18:53 CDT |

### Corrected annual schedules

The schedules incorporate annual effective interest of \$1.477 billion. A negative working-capital investment is a release. Amounts are billions except discount factors.

Segment revenue drivers were unchanged by the interest correction:

| Period end | O1 Compute | O1 Graphics | O2 Compute | O2 Graphics | O3 Compute | O3 Graphics | O4 Compute | O4 Graphics |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-29 | \$580 | \$30 | \$540 | \$30 | \$470 | \$30 | \$430 | \$30 |
| 2028-10-29 | \$787 | \$33 | \$648 | \$32 | \$489 | \$31 | \$322 | \$28 |
| 2029-10-29 | \$954 | \$36 | \$726 | \$34 | \$468 | \$32 | \$254 | \$26 |
| 2030-10-29 | \$1,081 | \$39 | \$804 | \$36 | \$477 | \$33 | \$273 | \$27 |
| 2031-10-29 | \$1,198 | \$42 | \$887 | \$38 | \$496 | \$34 | \$302 | \$28 |
| 2032-10-29 | \$1,285 | \$45 | \$945 | \$40 | \$515 | \$35 | \$321 | \$29 |
| 2033-10-29 | \$1,362 | \$48 | \$993 | \$42 | \$534 | \$36 | \$340 | \$30 |
| 2034-10-29 | \$1,419 | \$51 | \$1,036 | \$44 | \$553 | \$37 | \$359 | \$31 |
| 2035-10-29 | \$1,471 | \$54 | \$1,079 | \$46 | \$572 | \$38 | \$376 | \$32 |
| 2036-10-29 | \$1,543 | \$57 | \$1,132 | \$48 | \$591 | \$39 | \$391 | \$33 |

#### Platform Compounding

| Period end | Revenue | NI | D&A | Capex | WC investment | Other reinvestment | Owner cash | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-29 | \$610.00 | \$317.74 | \$7.32 | \$21.35 | \$53.78 | \$24.40 | **\$225.54** | 1.091800 | \$206.57 |
| 2028-10-29 | \$820.00 | \$424.15 | \$11.48 | \$32.80 | \$29.60 | \$32.80 | **\$340.43** | 1.192027 | \$285.59 |
| 2029-10-29 | \$990.00 | \$497.00 | \$16.83 | \$39.60 | \$19.00 | \$39.60 | **\$415.63** | 1.301455 | \$319.36 |
| 2030-10-29 | \$1,120.00 | \$543.94 | \$22.40 | \$42.56 | \$9.60 | \$44.80 | **\$469.38** | 1.420929 | \$330.33 |
| 2031-10-29 | \$1,240.00 | \$578.36 | \$27.28 | \$44.64 | \$11.80 | \$49.60 | **\$499.60** | 1.551370 | \$322.04 |
| 2032-10-29 | \$1,330.00 | \$598.62 | \$30.59 | \$45.22 | \$6.40 | \$50.54 | **\$527.05** | 1.693786 | \$311.17 |
| 2033-10-29 | \$1,410.00 | \$611.57 | \$33.84 | \$45.12 | \$4.15 | \$52.17 | **\$543.97** | 1.849276 | \$294.16 |
| 2034-10-29 | \$1,470.00 | \$613.54 | \$35.28 | \$44.10 | \$0.75 | \$52.92 | **\$551.05** | 2.019039 | \$272.93 |
| 2035-10-29 | \$1,525.00 | \$617.79 | \$36.60 | \$44.23 | -\$0.48 | \$53.38 | **\$557.26** | 2.204387 | \$252.80 |
| 2036-10-29 | \$1,600.00 | \$628.55 | \$38.40 | \$48.00 | \$1.38 | \$60.80 | **\$556.77** | 2.406750 | \$231.34 |

#### Workload Bifurcation

| Period end | Revenue | NI | D&A | Capex | WC investment | Other reinvestment | Owner cash | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-29 | \$570.00 | \$287.36 | \$6.84 | \$19.95 | \$46.58 | \$22.80 | **\$204.88** | 1.091800 | \$187.65 |
| 2028-10-29 | \$680.00 | \$318.55 | \$10.20 | \$27.20 | \$13.00 | \$27.20 | **\$261.35** | 1.192027 | \$219.25 |
| 2029-10-29 | \$760.00 | \$329.08 | \$13.68 | \$30.40 | \$6.00 | \$28.88 | **\$277.48** | 1.301455 | \$213.21 |
| 2030-10-29 | \$840.00 | \$336.30 | \$17.64 | \$31.92 | \$4.40 | \$30.24 | **\$287.38** | 1.420929 | \$202.25 |
| 2031-10-29 | \$925.00 | \$338.04 | \$20.35 | \$32.38 | \$3.50 | \$31.45 | **\$291.06** | 1.551370 | \$187.62 |
| 2032-10-29 | \$985.00 | \$343.99 | \$22.66 | \$31.52 | -\$1.45 | \$32.51 | **\$304.07** | 1.693786 | \$179.52 |
| 2033-10-29 | \$1,035.00 | \$342.53 | \$23.81 | \$31.05 | \$1.33 | \$33.12 | **\$300.84** | 1.849276 | \$162.68 |
| 2034-10-29 | \$1,080.00 | \$335.60 | \$24.84 | \$30.24 | \$0.23 | \$33.48 | **\$296.50** | 2.019039 | \$146.85 |
| 2035-10-29 | \$1,125.00 | \$326.85 | \$25.88 | \$30.38 | \$3.15 | \$33.75 | **\$285.45** | 2.204387 | \$129.49 |
| 2036-10-29 | \$1,180.00 | \$323.78 | \$27.14 | \$30.68 | \$2.95 | \$35.40 | **\$281.89** | 2.406750 | \$117.12 |

#### Open Compute

| Period end | Revenue | NI | D&A | Capex | WC investment | Other reinvestment | Owner cash | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-29 | \$500.00 | \$239.47 | \$6.00 | \$16.00 | \$33.98 | \$17.50 | **\$178.00** | 1.091800 | \$163.03 |
| 2028-10-29 | \$520.00 | \$196.12 | \$7.80 | \$18.20 | -\$1.60 | \$18.20 | **\$169.12** | 1.192027 | \$141.88 |
| 2029-10-29 | \$500.00 | \$142.29 | \$9.00 | \$15.00 | -\$8.40 | \$16.00 | **\$128.69** | 1.301455 | \$98.88 |
| 2030-10-29 | \$510.00 | \$120.07 | \$10.20 | \$14.28 | -\$3.50 | \$15.30 | **\$104.19** | 1.420929 | \$73.32 |
| 2031-10-29 | \$530.00 | \$106.78 | \$11.66 | \$13.78 | -\$2.30 | \$13.25 | **\$93.71** | 1.551370 | \$60.41 |
| 2032-10-29 | \$550.00 | \$92.36 | \$12.65 | \$13.20 | -\$2.70 | \$14.85 | **\$79.66** | 1.693786 | \$47.03 |
| 2033-10-29 | \$570.00 | \$86.53 | \$13.11 | \$13.11 | -\$3.10 | \$16.53 | **\$73.10** | 1.849276 | \$39.53 |
| 2034-10-29 | \$590.00 | \$80.05 | \$13.57 | \$12.98 | -\$0.55 | \$18.29 | **\$62.90** | 2.019039 | \$31.15 |
| 2035-10-29 | \$610.00 | \$85.27 | \$14.03 | \$12.81 | -\$0.75 | \$21.35 | **\$65.89** | 2.204387 | \$29.89 |
| 2036-10-29 | \$630.00 | \$83.00 | \$14.49 | \$12.60 | -\$0.95 | \$23.00 | **\$62.85** | 2.406750 | \$26.11 |

#### Demand Retrenchment

| Period end | Revenue | NI | D&A | Capex | WC investment | Other reinvestment | Owner cash | Discount factor | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-10-29 | \$460.00 | \$204.95 | \$5.52 | \$13.80 | \$26.78 | \$23.00 | **\$146.89** | 1.091800 | \$134.54 |
| 2028-10-29 | \$350.00 | \$44.42 | \$5.60 | \$12.25 | -\$26.80 | \$42.00 | **\$22.57** | 1.192027 | \$18.94 |
| 2029-10-29 | \$280.00 | -\$33.05 | \$6.16 | \$7.00 | -\$19.60 | \$28.00 | **-\$42.29** | 1.301455 | -\$32.49 |
| 2030-10-29 | \$300.00 | \$9.45 | \$8.40 | \$6.00 | -\$0.40 | \$12.00 | **\$0.25** | 1.420929 | \$0.17 |
| 2031-10-29 | \$330.00 | \$28.13 | \$9.90 | \$7.26 | \$3.60 | \$8.25 | **\$18.92** | 1.551370 | \$12.19 |
| 2032-10-29 | \$350.00 | \$41.33 | \$10.50 | \$8.75 | \$2.40 | \$8.75 | **\$31.93** | 1.693786 | \$18.85 |
| 2033-10-29 | \$370.00 | \$43.76 | \$11.10 | \$10.36 | \$2.40 | \$9.25 | **\$32.85** | 1.849276 | \$17.76 |
| 2034-10-29 | \$390.00 | \$46.19 | \$11.70 | \$11.70 | \$2.40 | \$9.75 | **\$34.04** | 2.019039 | \$16.86 |
| 2035-10-29 | \$408.00 | \$48.38 | \$12.24 | \$12.65 | \$2.16 | \$10.20 | **\$35.61** | 2.204387 | \$16.15 |
| 2036-10-29 | \$424.00 | \$50.32 | \$12.72 | \$13.57 | \$1.92 | \$10.60 | **\$36.95** | 2.406750 | \$15.35 |

### Terminal workings

| Outcome | P11 revenue | P11 NI | P11 owner cash | Terminal value at P10 | PV terminal | PV explicit | Equity value |
|---|---:|---:|---:|---:|---:|---:|---:|
| Platform Compounding | \$1,648.00bn | \$647.44bn | \$569.17bn | \$9,209.86bn | \$3,826.68bn | \$2,826.28bn | \$6,749.85bn |
| Workload Bifurcation | \$1,209.50bn | \$331.90bn | \$288.59bn | \$4,320.26bn | \$1,795.06bn | \$1,745.64bn | \$3,637.60bn |
| Open Compute | \$645.75bn | \$85.11bn | \$61.82bn | \$925.47bn | \$384.53bn | \$711.23bn | \$1,192.65bn |
| Demand Retrenchment | \$434.60bn | \$51.61bn | \$38.60bn | \$577.86bn | \$240.10bn | \$218.33bn | \$555.32bn |

The restructuring recovery calculation is:

$$
\begin{aligned}
\text{Event common deficit}={}&\$96.89\text{bn}+30\%(\$179.79\text{bn})\\
&-\$91.29\text{bn}-\$105.00\text{bn}-10\%(\$279.00\text{bn})\\
={}&-\$73.36\text{bn}.
\end{aligned}
$$

Discounting one year gives a \$67.19 billion deficit and -\$2.77 per share unfloored; common equity is reported at \$0.

### Checks

- The TTM bridge reproduces revenue of \$302.97 billion, net income of \$192.88 billion, D&A of \$3.69 billion, capex of \$7.35 billion, working-capital investment of \$40.75 billion and SBC of \$7.24 billion.
- Annual effective interest is \$1.477 billion, derived from \$33.50 billion of principal and filed effective rates; the weighted effective rate is 4.4102%.
- All forty operating-balance checks equal zero. O4’s P3 shortfall is included and funded by owners under the stated convention.
- The probability check is $35\%+33\%+16\%+15\%+1\%=100\%$.
- The headline calculation is $\text{weighted fair value}=\sum_i p_iV_i=\$158$ per share, using unrounded outcome values internally.
- Recomputing from the displayed review values also rounds to \$158. The final outcome values reproduced to materially less than one cent, and no additional arithmetic, transcription, formula or partition correction was required.