# OPEN compare

**Conclusion:** No outside discrepancy survives primary-source testing, so no correction is applied. The probability-weighted fair value remains **$1.132 per share**.

All dollar figures are USD millions except per-share amounts. `S` = sourced, `D` = derived, and `J` = judgment. Sources were retrieved November 24, 2026. Calculations are reproducible in [05-compare-consensus.ps1](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261124T210030Z-d6bc/workings/05-compare-consensus.ps1).

## Findings and evidence

### Source quality and date alignment

The outside evidence ranks as follows:

1. **Primary:** Opendoor’s September 30, 2026 Form 10-Q and November 5 results release. These settle historical revenue, losses, shares, inventory, contribution margin and guidance.
2. **Direct sell-side reports:** None was publicly available in full. Analyst actions are therefore used only through lower-quality media or data-aggregator summaries.
3. **Consensus aggregators:** Simply Wall St’s eight-analyst forecast, confirmed November 15 and dated November 23, is used for the period comparison.
4. **Formulaic valuation services:** Simply Wall St’s narrative valuation and ValueInvesting.io’s automated DCF disclose some conventions but not enough operating detail to reproduce their results.
5. **Blogs, social media and AI summaries:** No new mechanism survived beyond possibilities already tested in the weigh stage.

Morningstar labels OPEN as not formally analyst-covered and generates its rating through statistical peer matching. Its fair value was paywalled, so there was no published number or operating model to test. Its quoted 930.24 million shares agrees with the filing’s approximately 930.239 million shares outstanding on October 29, but that is not comparable with the run’s conservative 1,168.966 million constant diluted denominator. Source: Morningstar, [“OPEN Stock Price (XNAS) & Analyst Rating”](https://www.morningstar.com/stocks/xnas/OPEN), “About Quantitative Ratings” and “Shares Outstanding,” rating dated November 13, 2026.

### C1 — Consensus revenue recovery

Simply Wall St’s consensus forecasts revenue of **$3,684 million in 2026, $6,806 million in 2027 and $8,971 million in 2028**. These are calendar-fiscal-year estimates and cannot be compared directly with November 24 forecast periods. Source quality: consensus aggregator, eight analysts. Source: Simply Wall St, [“Opendoor Technologies: Future Growth”](https://simplywall.st/stocks/us/real-estate-management-and-development/nasdaq-open/opendoor-technologies/future), “Future growth” table, data as of November 23, 2026.

Using reported nine-month 2026 revenue of $2,625 million:

- Consensus Q4 2026 revenue is `3,684 − 2,625 = $1,059 million` (D).
- P1 revenue is `1,059 × 37/92 + 6,806 × 328/365 = $6,541.979 million` (D).
- P2 revenue is `6,806 × 37/365 + 8,971 × 329/366 = $8,754.019 million` (D). The 329/366 weight reflects 2028 being a leap year.

That compares with:

- Probability-weighted model revenue of **$4,084.302 million in P1** and **$4,372.206 million in P2** (D), treating restructuring O4 as zero operating revenue.
- Most-likely O2 revenue of **$4,548.099 million** and **$4,921.579 million** (D).

Primary evidence supports a near-term volume ramp but does not establish the consensus’s full-year trajectory. Opendoor reported 4,865 purchases, 7,596 homes in inventory and signed-acquisition market share of 0.56%, while guiding Q4 revenue to grow at least 40% from Q4 2025, implying a floor of **$1,030.4 million**. The consensus Q4 figure of $1,059 million is therefore consistent with guidance. However, management gave no 2027 revenue guide, warned that resale demand and pricing could change quickly, and expected contribution-profit dollars to decline sequentially. Sources:

- SEC, [Opendoor Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm), statements of operations page 4 and MD&A operating metrics pages 32–33.
- Opendoor, [“Opendoor Reports Third Quarter 2026 Financial Results”](https://investor.opendoor.com/news-releases/news-release-details/opendoor-reports-third-quarter-2026-financial-results), “Selected Highlights,” “Third Quarter 2026 Key Highlights” and “Guide Posts.”

The unresolved growth disagreement is already represented by O1’s 0.25 probability versus O2’s 0.45 probability and O3’s 0.20 probability. Moving those probabilities because analysts forecast higher revenue would improperly make consensus an input. **Rejected; no change.**

### C2 — Consensus losses and margin improvement

The same consensus source forecasts net losses of **$722.4 million in 2026, $529.4 million in 2027 and $464.9 million in 2028** (S-outside). Using reported nine-month 2026 net loss of $553 million:

- Consensus Q4 loss is `722.4 − 553 = $169.4 million` (D).
- P1 net income is `−169.4 × 37/92 − 529.4 × 328/365 = −$543.863 million` (D).
- P2 net income is `−529.4 × 37/365 − 464.9 × 329/366 = −$471.567 million` (D).
- Rebased EPS is **$(0.465)** and **$(0.403)** using the run’s 1,168.966 million shares (D).

Most-likely O2 produces net income of **$(641.074) million in P1** and **$(398.541) million in P2**, or EPS of **$(0.548)** and **$(0.341)** (D). The consensus-minus-O2 gaps are therefore positive $97.211 million in P1 and negative $73.026 million in P2.

At O2’s net margins, consensus’s additional revenue would contribute:

- P1 scale effect: `(6,541.979 − 4,548.099) × −14.0954% = −$281.046 million`.
- P2 scale effect: `(8,754.019 − 4,921.579) × −8.0978% = −$310.344 million`.

Thus consensus requires combined basis-and-margin benefits of **$378.257 million in P1** and **$237.318 million in P2** merely to reach its bottom line.

Basis and margin cannot be separated from the available consensus disclosure. It does not provide forecast SBC, interest income, inventory adjustments or other reconciliation items. This matters because Opendoor’s Q3 GAAP loss was $218 million while adjusted net loss was $66 million; the reconciliation included ordinary and market-condition SBC, inventory valuation timing and other exclusions. The model counts SBC as an expense and removes income on excess cash. Source: SEC Form 10-Q, MD&A “Adjusted Net Loss and Adjusted EBITDA,” pages 36–38.

Management’s objective to exit 2026 with positive forward adjusted net income does not settle GAAP profitability: management said it was behind that goal, guided Q4 adjusted EBITDA to a **$70–$85 million loss**, and declined to reconcile the forecast to GAAP because relevant adjustments were uncertain. Source: Opendoor results release, “Guide Posts” and footnote 3.

The consensus therefore does not prove an error in O2’s margin path. **Rejected; no change.**

### C3 — Post-Q3 sell-side margin concern and targets

A secondary summary of Goldman Sachs’s November 6 view reports a Sell rating and $1 target, citing actual Q3 contribution margin of 3.3% versus Goldman’s 5.1% expectation and continued spring-cohort pressure. Source quality: media summary of sell-side research; the underlying report and valuation method were unavailable. Source: Investing.com, [“Goldman Sachs reiterates Opendoor stock Sell rating on margin pressure”](https://www.investing.com/news/analyst-ratings/goldman-sachs-reiterates-opendoor-stock-sell-rating-on-margin-pressure-93CH-5006860), paragraphs describing unit economics and Q4 guidance.

The operational facts are confirmed by the filing: contribution margin was 3.3%, 18% of listed homes had been on market more than 120 days, and Q4 contribution-profit dollars were expected to decline. Those facts were already reflected in O2 and the O4 funding-failure tail.

Other post-Q3 aggregator entries show Goldman at $1, UBS at $2, Morgan Stanley at $1.75 and BTIG without a target. Their methods, horizons, discount rates, share counts and cash-flow definitions were not disclosed. Source: StockAnalysis, [“Opendoor Analyst Ratings”](https://stockanalysis.com/stocks/open/ratings/), ratings history through November 13, 2026.

A twelve-month target without its method cannot identify a DCF error, and the margin concern is already modeled. **Rejected; no change.**

### C4 — Simply Wall St $4.27 narrative

Simply Wall St published a **$4.27** narrative value on October 25 using:

- A 10.10% discount rate;
- Approximately 53.8% revenue growth;
- A 5.8% long-term profit margin;
- 7% annual share-count expansion;
- $683 million of 2029 earnings; and
- A 9.9 times future P/E multiple.

Source quality: formulaic/community narrative using analyst forecasts. Source: Simply Wall St, [“Opendoor Technologies Is Back In Focus, But What Is The Market Weighing?”](https://simplywall.st/stocks/us/real-estate-management-and-development/nasdaq-open/opendoor-technologies/news/opendoor-technologies-open-is-back-in-focus-but-what-is-the/amp), October 25, 2026, “Most Popular Narrative.”

Changing only the run’s discount rate from 9.32% to 10.10% lowers weighted value from $1.132 to **$0.947**, and then applying 7% annual denominator growth for three years lowers it to **$0.773**. The $4.27 result therefore comes from the assumed 2029 earnings and exit multiple, not from discount-rate or dilution conventions.

That earnings path is the favorable O1 cause—scale and margin improvement—not a missing outcome. No primary source establishes $683 million of 2029 earnings or a 5.8% sustainable net margin. **Rejected; no change.**

Simply Wall St also displayed a **$14.36 DCF value**, but did not publish the underlying OPEN cash flows, terminal assumptions, debt treatment or share count. It cannot be bridged beyond identifying the missing inputs.

### C5 — ValueInvesting.io negative DCF

ValueInvesting.io reported a **$(26.57)** intrinsic value as of September 29, 2026 using a “Growth Exit 5Y” DCF, 8.60% WACC and 964.74 million shares. The page expressly warns that the result may be inaccurate because the DCF result is invalid. Source quality: automated formulaic valuation predating Q3 results. Source: ValueInvesting.io, [“OPEN Intrinsic Value”](https://valueinvesting.io/OPEN/valuation/intrinsic-value), valuation summary and key metrics.

The source’s WACC is inconsistent with the run’s owner-cash-flow-to-equity basis, which requires an equity discount rate. Its share count is also stale and excludes the run’s contingent diluted claims. A mechanical bridge nonetheless shows:

- Changing 9.32% to 8.60% raises weighted value by $0.227.
- Shortening the horizon to five years while retaining the run’s perpetuity convention reduces it by $0.632.
- Replacing 1,168.966 million shares with 964.74 million raises it by $0.154.

Those changes produce $0.880, not the published negative value. The remaining difference depends on the service’s negative starting cash flow and undisclosed exit multiple, neither of which can be reconciled to the run’s outcomes. **Rejected; no change.**

## Corrections

No finding is applied:

- Outcomes remain O1–O4.
- Probabilities remain 0.25, 0.45, 0.20 and 0.10, summing to 1.00.
- Values and refute-stage sensitivities remain unchanged.
- Corrected constant diluted shares remain 1,168.965919 million.
- Weighted fair value remains **$1.131976**, reported as **$1.132 per share**.
- No outcome was redefined, so no sensitivity restatement or resolved-by date is required.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | Simply Wall St consensus aggregator forecasts $6.806 billion FY2027 and $8.971 billion FY2028 revenue, materially above O2; Q4 guidance supports the starting quarter but no primary evidence supports the full-year path. | Rejected | $0.000 |
| C2 | Outside discrepancy | Simply Wall St consensus losses imply $378.257 million and $237.318 million of combined basis-and-margin improvement after the scale effect; the source provides no component forecast to establish a model error. | Rejected | $0.000 |
| C3 | Outside discrepancy | Goldman’s $1 target and other post-Q3 targets are available only through media/aggregators without valuation methods; the cited margin pressure is primary-source confirmed but already represented in O2/O4. | Rejected | $0.000 |
| C4 | Outside discrepancy | Simply Wall St’s $4.27 narrative assumes $683 million of 2029 earnings, 5.8% profit margin and a 9.9× exit P/E; this is O1’s favorable path, not primary evidence that its probability or value is wrong. | Rejected | $0.000 |
| C5 | Outside discrepancy | ValueInvesting.io’s automated $(26.57) five-year DCF uses 8.60% WACC and 964.74 million shares and is explicitly labeled invalid; it predates Q3 and is not methodologically comparable with owner cash flow. | Rejected | $0.000 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending Nov. 24, 2027 | Consensus, rebased | $6,541.979 | $(543.863) | $(0.465) |
| P1 ending Nov. 24, 2027 | Probability-weighted model | $4,084.302 | $(565.589) | $(0.484) |
| P1 ending Nov. 24, 2027 | Most likely O2 | $4,548.099 | $(641.074) | $(0.548) |
| P2 ending Nov. 24, 2028 | Consensus, rebased | $8,754.019 | $(471.567) | $(0.403) |
| P2 ending Nov. 24, 2028 | Probability-weighted model | $4,372.206 | $(321.773) | $(0.275) |
| P2 ending Nov. 24, 2028 | Most likely O2 | $4,921.579 | $(398.541) | $(0.341) |

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 ending Nov. 24, 2027 | +$97.211 | Not computable: consensus does not disclose interest income, SBC or inventory-adjustment forecasts. Combined basis-plus-margin residual is +$378.257. | $(281.046) | Not separately computable from basis. |
| P2 ending Nov. 24, 2028 | $(73.026) | Not computable: consensus does not disclose the relevant components. Combined basis-plus-margin residual is +$237.318. | $(310.344) | Not separately computable from basis. |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Simply Wall St narrative, $4.27 | Discount rate 9.32% → 10.10% | $(0.185) | — |
| Simply Wall St narrative, $4.27 | Then grow shares 7% annually for three years: 1,168.966 → 1,432.034 million | $(0.174) | — |
| Simply Wall St narrative, $4.27 | 2029 earnings and 9.9× exit P/E | — | Revenue/unit-cost path producing $683 million earnings; treatment of debt and excess assets |
| Simply Wall St DCF, $14.36 | Method identified only as future-cash-flow DCF | — | Forecast cash flows, discount rate, horizon, terminal value, debt and shares |
| ValueInvesting.io Growth Exit 5Y, $(26.57) | Discount rate 9.32% → 8.60% | +$0.227 | Its WACC is not conceptually matched to owner cash flow |
| ValueInvesting.io Growth Exit 5Y, $(26.57) | Then shorten explicit horizon from ten to five years, retaining this run’s perpetuity | $(0.632) | Exit multiple not disclosed |
| ValueInvesting.io Growth Exit 5Y, $(26.57) | Then change shares 1,168.966 → 964.74 million | +$0.154 | Treatment of options, awards, warrants and convertibles |
| ValueInvesting.io Growth Exit 5Y, $(26.57) | Negative starting cash flow and exit convention | — | Source labels the result invalid and does not disclose the complete calculation |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| — | No outcome changed | No outcome changed | No outcome changed | No outcome changed |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scaled platform | 0.25 | $4.482547 |
| O2 | Cyclical merchant | 0.45 | $0.000000 |
| O3 | Asset-light pivot | 0.20 | $0.056695 |
| O4 | Capital restructuring | 0.10 | $0.000000 |
| **Weighted** | **Probability-weighted fair value** | **1.00** | **$1.131976** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| — | — | No adopted discrepancies | No change |