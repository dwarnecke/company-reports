# AVGO comparison

The outside comparison produces **no correction** to the refute-stage valuation. The probability-weighted fair value remains **$301.257 per share D**.

Current consensus is materially above the model’s modal and probability-weighted P1–P2 earnings, but it is reported on Broadcom’s adjusted basis, uses a higher revenue path, and embeds higher margins. Primary evidence supports those as plausible upside assumptions, not facts that invalidate the outcome set. Morningstar’s $650 estimate is principally explained by an adjusted FY2028 earnings multiple rather than the run’s owner-cash-flow method.

`S` denotes sourced, `D` derived and `J` judgment. Calculations are reproduced in [05-compare-consensus-bridge.ps1](C:/Users/Dylan/projects/company-reports/AVGO/AVGO-20261124T202025Z-1389/workings/05-compare-consensus-bridge.ps1).

## Outside-source quality

| Rank | Source class | Sources used | Treatment |
|---:|---|---|---|
| 1 | Primary company and regulator records | Broadcom filings and earnings reconciliation; Anthropic prospectus; Marvell/Lumentum transaction filing | Controls factual questions such as GAAP basis, shares, debt, contracts, IPO funding and competitor transactions. |
| 2 | Identifiable sell-side research | BOCOM International, June 8, 2026 | Useful dated forecast with named analyst, but predates Broadcom’s Q3 results and subsequent financing disclosures. |
| 3 | Professional independent research | Morningstar Equity Research | Fair-value method and assumptions are partly disclosed; forecasts and moat ratings remain analyst judgments. |
| 4 | Consensus aggregators | PerpEquities/Kaplio, Tradytics and S&P-derived StockAnalysis data | Used for current consensus only; definitions and individual estimates are not fully visible. |
| 5 | Detailed independent publication | Beating The Bull, November 6, 2026 | Method is disclosed, but some financing conclusions were overtaken by Anthropic’s November 18 final prospectus. |
| 6 | Blogs, social media and AI summaries | Search leads only | Not relied upon where the underlying filing, report or official release was available. |

All sources were retrieved November 24, 2026.

## Date and basis alignment

### Consensus dates

Current annual consensus reported:

| Fiscal year | Revenue | Adjusted EPS | Coverage |
|---|---:|---:|---:|
| FY2027 | $174bn | $19.32 | 29 EPS estimates |
| FY2028 | $282bn | $30.71 | 17 EPS estimates |
| FY2029 | $389bn | $43.79 | 2 EPS estimates |

Sources: [Kaplio consensus, lines covering FY2026–FY2028](https://kaplio.com/ticker/AVGO/estimates) and [PerpEquities, consensus table under “Outlook,” including FY2029](https://perpequities.com/stocks/avgo-perp/financials), retrieved November 24, 2026.

The run’s periods end November 24 rather than Broadcom’s fiscal year-end near the start of November. I rebased each period as:

- P1: `342/365 × FY2027 + 23/365 × FY2028`
- P2: `342/365 × FY2028 + 23/365 × FY2029`

This smooth daily allocation is a judgment because the aggregators do not publish the full quarterly sequence needed for exact P2 rebasing. FY2029 has only two contributing estimates, but it affects only 23/365 of P2.

### Share count and earnings basis

Consensus EPS is adjusted. Broadcom’s official Q3 release reported:

- GAAP net income **$13.088bn S** and diluted EPS **$2.68 S**.
- Non-GAAP net income **$16.372bn S** and diluted EPS **$3.32 S**.
- GAAP diluted shares **4.887bn S** versus non-GAAP shares **4.937bn S**.

Broadcom says its non-GAAP results exclude acquisition-intangible amortization, SBC, restructuring, acquisition costs, tax reconciling adjustments and other items—and specifically warns that those measures are not substitutes for GAAP. Source: [Broadcom Q3 FY2026 results, highlights, non-GAAP discussion and reconciliation](https://investors.broadcom.com/news-releases/news-release-details/broadcom-inc-announces-third-quarter-fiscal-year-2026-financial), especially the financial highlights, lines 184–190 and reconciliation tables, retrieved November 24, 2026.

I therefore:

- Converted consensus adjusted EPS to net income using the run’s fixed **4.887bn J** shares.
- Kept the model’s GAAP-like earnings, including SBC and acquisition amortization.
- Did not import adjusted consensus earnings into owner cash flow.
- Retained refute finding R1’s corrected operating NWC and R2’s lease-amortization treatment.

## Consensus comparison

The probability-weighted series includes O6 at zero. The modal series is O2.

Consensus P1 revenue of **$180.805bn D** exceeds O2 by **$13.905bn D** and the probability-weighted model by **$22.705bn D**. P2 consensus revenue of **$288.742bn D** exceeds O2 by **$45.742bn D** and the weighted model by **$69.762bn D**.

This difference does not identify a missing outcome:

- O1 already reaches **$284bn J** of P2 revenue.
- O2 assumes existing design wins deploy but future awards remain contestable.
- Consensus does not distinguish between a temporary deployment surge and the new structural standard required by O1.
- Current customer agreements and supply commitments support the high-revenue possibility but do not establish deployment dates, customer payment performance, rack accounting or a durable moat.

### Net-income gap

Relative to O2, the adjusted-consensus net-income gaps are:

- P1: **$28.825bn D**
- P2: **$51.692bn D**

The separately identifiable basis component is:

- P1: `(SBC $8.345bn + acquisition amortization $6.980bn) × (1−16%) = $12.873bn D`
- P2: `(SBC $9.720bn + acquisition amortization $5.833bn) × (1−17%) = $12.909bn D`

The amortization schedule comes from Broadcom’s [Q3 FY2026 Form 10-Q, intangible-assets Note, p. 12](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm). SBC is the model’s revenue-ratio expense and remains an expense under the stage policy.

Broadcom also excludes restructuring, acquisition costs and tax adjustments, but the consensus aggregators provide no forecast reconciliation. Consequently, the reported “margin” residual below includes both a genuine margin difference and unquantified basis differences. Pure margin disagreement is **not separately computable**.

## Material outside views

### Morningstar

Morningstar retained a **$650 fair value**, wide-moat rating and high uncertainty rating as of September 30, 2026. It expected close to $200 billion of FY2028 AI-chip revenue, roughly 40% company revenue growth through FY2030, and described its valuation as approximately **26 times its FY2028 adjusted earnings estimate**. Sources: Morningstar, [“After Earnings, Is Broadcom Stock a Buy, a Sell, or Fairly Valued?”](https://www.morningstar.com/stocks/after-earnings-is-broadcom-stock-buy-sell-or-fairly-valued-9), “Fair Value Estimate” section, and [Q4 2026 North America Market Outlook, Broadcom section](https://arc2.morningstar.com.au/Document/Preview/291853), retrieved November 24, 2026.

The disagreement is not evidence of a DCF error:

- Applying 26 times the model’s probability-weighted P2 GAAP-like EPS of **$17.779 D** gives **$462.248 per share D**.
- Morningstar’s $650 value at 26 times implies **$25.00 adjusted EPS D**.
- Thus **$160.991 per share D** of the difference is the replacement of the owner-cash-flow DCF with a P2 earnings multiple, and **$187.752 D** is the adjusted-earnings/growth difference.

Morningstar’s wide-moat view is broader than the model’s outcome-dependent treatment of AI design wins. Primary evidence establishes multigeneration customer agreements and valuable reusable IP, but Marvell’s filings and customer concentration show that future generations remain contestable. The model already assigns O1 a 20% probability for the stronger cross-customer standard Morningstar effectively assumes.

### Beating The Bull

The November 6 report assigned a **$348 probability-weighted value**, with bull/base/bear probabilities of 20%/48%/32%. Its base current value was approximately **$336**, calculated from **$23.49 FY2028 EPS × 16**, discounted one year at 12%. Source: [Beating The Bull, Broadcom report dated November 6, 2026, valuation and scenario tables](https://beatingthebull.com/reports/AVGO_Broadcom_Report_6_November_2026.pdf), pp. 1, 5 and 9, retrieved November 24, 2026.

Its principal bear concern was that Anthropic’s offering or funding might be delayed, causing lease support and purchase commitments to be drawn. That date alignment matters: Anthropic’s November 18 final prospectus subsequently priced 980 million IPO shares at $83, expected delivery on November 20, disclosed approximately **$78.840bn S** of company proceeds before expenses, and described a concurrent **$26bn S** strategic private placement. Source: [Anthropic Form 424B4, cover lines 9–18, 65–92 and 120](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm), retrieved November 24, 2026.

That primary evidence rejects the report’s specific IPO-delay premise but does not eliminate Anthropic’s operating losses, compute commitments or Broadcom’s residual support. The model, which already used the final prospectus, retains O5 at 7% and O6 at 3%.

The report also discussed as much as $72 billion of Broadcom support by mechanically considering the earlier $29 billion and later $43 billion maxima. Broadcom has not reconciled them, but Anthropic’s prospectus describes the October assignment as modifying part of the existing arrangement rather than increasing aggregate rent. The model’s decision not to add the two maxima remains better supported.

### Current sell-side and aggregate targets

The current aggregate 12-month target was approximately **$512.67**, with a $350–$600 range, but it combines different dates, earnings definitions, horizons and methods. Source: [Kaplio consensus target and estimate page](https://kaplio.com/ticker/AVGO/estimates), retrieved November 24, 2026. Because no common valuation method is stated, it cannot be bridged or used to alter an outcome.

An identifiable June 8 BOCOM report forecast FY2027/FY2028 revenue of **$164.3bn/$213.3bn** and non-GAAP EPS of **$18.95/$24.59**. Source: [BOCOM International Broadcom report](https://files.bocomgroup.com/download/mexp-260608e.pdf), forecast summary, retrieved November 24, 2026. It predates Q3, the October financing arrangement and Anthropic’s IPO; after date alignment its FY2027 forecast is near O2 P1, while its FY2028 forecast is below current consensus. It supplies no contradiction requiring correction.

### Marvell/Lumentum

The November 2 Marvell–Lumentum transaction was not explicitly discussed in the weigh stage. The primary announcement says the combined company intends to offer custom silicon, lasers, transceivers and end-to-end optical connectivity, with more than $1 billion of anticipated synergies and an expected first-half 2028 close. Source: [Marvell/Lumentum transaction announcement filed with the SEC](https://www.sec.gov/Archives/edgar/data/1835632/000119312526442714/d81187dex991.htm), retrieved November 24, 2026.

This strengthens the evidence that Broadcom faces a credible integrated custom-silicon and optics rival. It does not establish that the transaction will close, integrate successfully or win a Broadcom customer generation. O3 already expressly covers a Marvell or alternative-vendor design loss and carries a 15% probability. The new fact strengthens O3’s existing rationale but does not demonstrate that 15% contradicts the evidence.

## Corrections

No outside discrepancy is adopted:

- No outcome is added, removed or redefined.
- Probabilities remain 0.20/0.45/0.15/0.10/0.07/0.03.
- No assumption or DCF value changes.
- The probability-weighted value remains **$301.257 per share D**.
- The bridges below are diagnostics and are not applied.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | Current adjusted consensus—data-aggregator quality—rebases to P1/P2 revenue of $180.805bn/$288.742bn, above O2’s $166.900bn/$243.000bn; Kaplio and PerpEquities. Contracts support the possibility but do not settle deployment timing or create O1’s new moat. | Rejected | — |
| C2 | Outside discrepancy | Consensus adjusted net income—data-aggregator quality—exceeds O2 by $28.825bn/$51.692bn, but Broadcom’s primary reconciliation shows adjusted earnings exclude SBC, acquisition amortization, restructuring and tax adjustments that the model retains. | Rejected | — |
| C3 | Outside discrepancy | Morningstar—professional independent research—values AVGO at $650 with a wide moat and approximately 26× FY2028 adjusted earnings; primary competitor and concentration evidence supports keeping the stronger platform moat outcome-dependent. | Rejected | — |
| C4 | Outside discrepancy | Beating The Bull—detailed independent research—assigned a 32% bear probability partly because Anthropic’s listing might be delayed; Anthropic’s later primary 424B4 priced the IPO and disclosed expected November 20 delivery and substantial proceeds. | Rejected | — |
| C5 | Outside discrepancy | Beating The Bull—detailed independent research—treated up to $72bn of Broadcom support as potentially additive; Broadcom does not reconcile the maxima, while Anthropic’s filing indicates the October assignment modified the existing arrangement. | Rejected | — |
| C6 | Outside discrepancy | Marvell/Lumentum—primary SEC-filed transaction evidence—strengthens a custom-silicon/optics rival, but O3 already covers that cause and no Broadcom design loss or completed integration is shown. | Rejected | — |
| C7 | Outside discrepancy | BOCOM—dated sell-side research—forecast FY2027/FY2028 revenue of $164.3bn/$213.3bn and adjusted EPS of $18.95/$24.59; it predates Q3 and subsequent financing evidence and does not contradict the outcome set after date alignment. | Rejected | — |
| C8 | Outside discrepancy | Aggregate analyst targets—data-aggregator quality—average about $512.67, but combine undisclosed methods, adjusted bases and a 12-month target horizon rather than November 24, 2026 intrinsic value. | Rejected | — |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-24 | Rebased outside consensus, adjusted | $180.805bn | $97.924bn | $20.038 |
| P1 ending 2027-11-24 | Probability-weighted model, GAAP-like | $158.100bn | $64.025bn | $13.101 |
| P1 ending 2027-11-24 | O2 modal outcome, GAAP-like | $166.900bn | $69.099bn | $14.139 |
| P2 ending 2028-11-24 | Rebased outside consensus, adjusted | $288.742bn | $154.108bn | $31.534 |
| P2 ending 2028-11-24 | Probability-weighted model, GAAP-like | $218.980bn | $86.885bn | $17.779 |
| P2 ending 2028-11-24 | O2 modal outcome, GAAP-like | $243.000bn | $102.415bn | $20.957 |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 consensus less O2 | $28.825bn | $12.873bn D: after-tax SBC and acquisition amortization excluded by adjusted consensus | $5.757bn D: $13.905bn revenue gap at O2’s 41.40% net margin | $10.195bn D residual; pure margin is not computable because consensus tax, restructuring and other adjustments are undisclosed |
| P2 consensus less O2 | $51.692bn | $12.909bn D: after-tax SBC and acquisition amortization excluded by adjusted consensus | $19.279bn D: $45.742bn revenue gap at O2’s 42.15% net margin | $19.505bn D residual; pure margin is not computable for the same reason |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Morningstar $650 | Start with probability-weighted DCF value | $301.257 starting value | — |
| Morningstar $650 | Replace DCF with 26× probability-weighted P2 GAAP-like EPS of $17.779 | +$160.991 → $462.248 | Exact Morningstar cash-flow horizon, discount rate and share count are not disclosed |
| Morningstar $650 | Replace run earnings with Morningstar-implied adjusted EPS of $25.00 | +$187.752 → $650.000 | Split between revenue, margin, tax and non-GAAP adjustments is not disclosed |
| Beating The Bull current base ≈$336 | Replace probability-weighted result with modal O2 DCF | +$17.273 → $318.530 | — |
| Beating The Bull current base ≈$336 | Replace O2 DCF with 16× O2 P2 EPS, discounted one year at 12% | −$19.149 → $299.381 | — |
| Beating The Bull current base ≈$336 | Replace O2 P2 EPS $20.957 with its $23.49 adjusted EPS | +$36.190 → $335.571 | Exact GAAP-to-adjusted reconciliation |
| Beating The Bull current base ≈$336 | Report rounding | +$0.429 → $336.000 | — |
| Beating The Bull weighted $348 | Three outside cases at 18×/16×/14× and 20%/48%/32% probabilities | — | One-at-a-time mapping to the run’s six cause-based outcomes is not available |
| Aggregate target $512.67 | No common valuation convention disclosed | — | Discount rate, cash-flow basis, horizon, probabilities and terminal method |

## Sensitivities

No outcome changed; independently recomputed sensitivities remain:

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $631.130 | $444.245 | $495.449 | $558.366 |
| O2 | $380.460 | $274.482 | $299.394 | $346.621 |
| O3 | $147.562 | $109.031 | $116.274 | $114.763 |
| O4 | $296.212 | $212.218 | $230.526 | $228.361 |
| O5 | $174.232 | $123.263 | $131.476 | $124.526 |
| O6 | $0.000 | $0.000 | $0.000 | $0.000 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Open Standard | 0.20 J | $521.735 D |
| O2 | Design-In Harvest | 0.45 J | $318.530 D |
| O3 | Silicon Displacement | 0.15 J | $125.045 D |
| O4 | Software Escape | 0.10 J | $247.077 D |
| O5 | Financing Unwind | 0.07 J | $144.385 D |
| O6 | Restructuring | 0.03 J | $0.000 D |
| **Probability-weighted** | **Fair value** | **1.00 D** | **$301.257 D** |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|
| None adopted | — | No change | No change |