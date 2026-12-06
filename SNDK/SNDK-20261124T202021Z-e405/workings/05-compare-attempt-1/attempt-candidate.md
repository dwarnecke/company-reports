# SNDK — Compare stage

## Conclusion

No outside discrepancy warrants changing the refute-stage valuation. The corrected probability-weighted fair value remains **$145.11 per post-split share**.

Current consensus expects materially higher revenue and adjusted earnings than both the probability-weighted model and W2, the most likely outcome. The disagreement is primarily the duration of peak NAND pricing and margins:

- Consensus implies the current earnings regime lasts through fiscal 2028 and broadly into fiscal 2029.
- W2 begins normalizing during period 2.
- W1 already represents sustained contract economics, while W4 represents a sharper company-specific deterioration.

Primary evidence supports the possibility of sustained results but does not establish it: management targets mid-to-high-teens fiscal 2028–2030 revenue growth and approximately 75% non-GAAP operating margins, while warning that these targets depend on estimates and assumptions. Contracts cover approximately half of fiscal 2027 bits and two-thirds of fiscal 2028 bits, but only about 20% of the $88.9 billion remaining performance obligations are expected within twelve months. ([Sandisk, 2026 Investor Day release, paragraphs 15–21](https://investor.sandisk.com/static-files/0b05c443-003c-4cdf-809c-925147f7a3c2); [Investor Day presentation, pp. 5–10 and 19–22](https://investor.sandisk.com/static-files/9023ed3e-9baf-44f1-944d-dbe81121ea31); [FY2027 Q1 Form 10-Q, Note 4, p. 14](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm))

Morningstar’s full DCF is the best documented outside valuation. Its $870 pre-split fair value equals **$108.75 post-split**. Morningstar uses no moat, a 10.7% WACC, a 15-year perpetuity point and a 50% stage-II investment rate. Changing those conventions sequentially takes this model from $145.11 to approximately $120.04 before Morningstar’s lower projected share count raises the diagnostic to $128.55. The remaining difference rests in Morningstar’s operating forecasts and an internally unreconciled share divisor, not in a reproduced model error.

All sources were retrieved November 24, 2026. Calculations are in [05-compare-outside.ps1](C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261124T202021Z-e405/workings/05-compare-outside.ps1).

## Source quality and alignment

The sources were ranked as follows:

1. **Primary SEC filings and company releases:** control fiscal dates, reported figures, debt, shares, guidance, contracts and the stock split.
2. **Morningstar analyst report:** highest-quality outside opinion found because it names the analyst and discloses forecasts, DCF stages, WACC, horizon, moat assessment and share count.
3. **Dated consensus aggregators:** useful for consensus diagnostics because they state dates, estimate counts and ranges, but individual analyst models and accounting bases are unavailable.
4. **Independent published research:** Equity Pulse and Beating The Bull disclose methods and assumptions but have less transparent authorship and review.
5. **Target-only articles, blogs, forums and AI summaries:** excluded because they do not disclose enough method to settle a discrepancy.

### Fiscal dates and share alignment

Sandisk’s fiscal 2027 ends July 2, 2027. Applying the company’s Friday-nearest-June-30 convention gives June 30, 2028 for fiscal 2028. Period 1 consensus therefore uses 220 days of FY2027 and 145 days of FY2028; period 2 uses 219 days of FY2028 and 147 days of FY2029. ([Sandisk FY2027 Q1 Form 10-Q, Basis of Presentation—Fiscal Year, p. 12](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm))

The filing reported:

- 144 million basic shares outstanding at October 2;
- 154 million Q1 diluted weighted-average shares;
- approximately 151 million guided Q2 diluted shares; and
- an 8-for-1 split effective November 19, with split-adjusted trading beginning November 20.

The run’s constant 1,208 million shares equals the guided 151 million multiplied by eight. Projected outside share counts of 141 million or 146.42 million pre-split assume future repurchases and are not current diluted shares. ([Sandisk Q1 earnings release, pp. 1–3 and 10](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068243/sndkq1-27ex991xpressrelease.htm); [Sandisk November 19 Form 8-K, Item 5.03](https://www.sec.gov/Archives/edgar/data/2023554/000162828026075127/sndk-20261119.htm))

The latest filing also confirms $5.136 billion of cash, no funded term debt and no revolver borrowing. The $1.5 billion revolver remained fully available. ([Sandisk FY2027 Q1 Form 10-Q, balance sheet p. 5 and Note 8 pp. 18–19](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm))

## Consensus comparison

The selected consensus observations were:

- FY2027 revenue $49.76 billion and adjusted EPS $28.36 post-split;
- FY2028 revenue $61.31 billion and adjusted EPS $36.23; and
- FY2029 revenue $62.64 billion and pre-split EPS $300.04, divided by eight to $37.505.

The first two are dated November 24 and include up to 16 analysts. A second aggregator reports FY2027/FY2028 revenue of $49.57/$61.32 billion and EPS of $28.44/$36.13, providing a close cross-check. The FY2029 estimate is less reliable: only ten analysts contribute, and its source had not split-adjusted the displayed EPS. ([Meqiri, “Sandisk Stock: Earnings Estimates,” rows 2027–2028](https://meqiri.com/en/stock/SNDK/estimates); [GNG Research, “Sandisk Stock Forecast,” annual-estimate table](https://www.gngresearch.com/stock/SNDK/forecast/); [DeltaScreener, “Sandisk Forecast,” 2027–2030 tables](https://deltascreener.com/stock/SNDK/forecast))

Because the consensus EPS series is adjusted and embeds varying projected share counts, annual consensus net income was derived as EPS multiplied by the run’s fixed 1,208 million shares. Annual values were then day-weighted onto the run’s periods. These are diagnostics and were not inserted into the DCF.

The probability-weighted figures give W5 zero operating revenue and income because that outcome is valued through a recovery waterfall.

### Net-income gap

Consensus adjusted net income exceeds W2 by:

- **$5.127 billion in period 1**; and
- **$16.537 billion in period 2**.

The basis component identifies only the minimum supported adjustment: W2’s after-tax SBC expense. Consensus providers do not disclose every analyst’s exclusions. Sandisk itself excludes SBC, equity-security gains and other items from non-GAAP income and says a complete forward reconciliation is unavailable. Q1 illustrates why the exact basis can change sign: GAAP net income was $8.101 billion versus $7.624 billion non-GAAP because the excluded $513 million Nanya gain exceeded SBC and other adjustments. ([Sandisk Q1 earnings release, reconciliation pp. 9–10](https://investor.sandisk.com/node/8476/pdf))

Consequently, the “margin” column is an arithmetic residual after the minimum identifiable basis and scale effects. It cannot be interpreted entirely as operating-margin difference because undisclosed Street-basis adjustments may remain within it.

## Outside fair values

### Morningstar

Morningstar’s October 30 report states:

- $870 pre-split fair value, or $108.75 post-split;
- no economic moat and very high uncertainty;
- 10.7% WACC;
- 3% stage-II growth;
- 50% stage-II investment rate;
- perpetuity in year 15; and
- projected diluted shares of 141 million pre-split.

It forecasts revenue of $50.057 billion, $64.869 billion and $65.442 billion in fiscal 2027–2029, with net income of $34.660 billion, $43.618 billion and $40.677 billion. Its thesis expects strong fiscal 2027–2028 results but a later return of NAND cyclicality. ([Morningstar, “SanDisk Corp Equity Analyst Report,” pp. 1, 7 and 14](https://foss-quote-hk-public-1321201288.cos.ap-hongkong.myqcloud.com/morningstar_rating_sync/prod/qualitative/86509231477310.pdf?_t=1793329244))

Morningstar’s no-moat conclusion supports refute finding R2 for HBF but does not disprove W1. W1 is explicitly conditional on renewal and extension of current contract and manufacturing barriers; W2 and W4 carry the failure paths.

The report’s per-share arithmetic does not fully reconcile. Reported equity value of $118.763 billion divided by 141 million pre-split shares gives $842.29 pre-split, or $105.29 post-split—not $870/$108.75. The stated fair value requires approximately 136.51 million pre-split shares. This limits the share-count bridge but is not evidence against the run’s share count.

### Equity Pulse

Equity Pulse’s October 9 report gives a $1,229 pre-split base DCF, or **$153.63 post-split**, using a 13.9% WACC, a five-year explicit forecast, 3% terminal growth, $4.56 billion net cash and 146.42 million pre-split shares. It forecasts 78% EBIT margins in FY2027–2028 before fading to 40% in FY2031. ([Equity Pulse, “Sandisk SNDK Research,” §§6a–6b](https://equity-pulse.org/wp-content/uploads/2026/10/sndk-equity-research-2026-10-09-v2.pdf))

Applying only its rate, horizon, shares and cash conventions to this run produces $105.17. The large residual reflects the report’s operating forecast and reinvestment assumptions. The report also predates Q1 actual results and the final stock split.

### Beating The Bull

Beating The Bull’s November 7 report gives a probability-weighted value of $1,106.25 pre-split, or **$138.28 post-split**. It values FY2028 non-GAAP EPS using:

- bull: $290 at 6.5 times, 20%;
- base: $230 at 5 times, 45%; and
- bear: $110 at 5.5 times, 35%.

([Beating The Bull, “Sandisk Corporation Equity Research Report,” pp. 4–5](https://beatingthebull.com/reports/SNDK_Sandisk_Report_7_November_2026.pdf))

Applying those multiple categories to this run’s period-2 GAAP EPS while preserving W1–W5 probabilities produces $119.72. The remaining difference combines different non-GAAP earnings, outcome definitions and probabilities, so it cannot be isolated as a valuation convention without violating the stage rules.

## Outcome and probability review

Outside views do not reveal a missing independent cause:

- Sustained NBM economics and management’s long-term model are contained in W1.
- A delayed but severe NAND downcycle is contained in W2.
- HBF adoption is contained in W3, without assuming a terminal moat.
- Qualification, customer, cost or Kioxia failure is contained in W4.
- Restructuring and common-equity recovery remain in W5.

Consensus levels are an upper tail of sustained pricing, not a separate outcome. Morningstar’s anticipated 2029–2030 downcycle is a timing variation within W2. Neither targets nor consensus determine the probability of those paths, so probabilities remain unchanged.

## Required tables

Dollar figures in the Consensus and Gaps tables are billions except EPS.

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | Current FY2027–FY2029 consensus—medium/low-quality dated aggregator data—implies materially higher period-1 and period-2 revenue and adjusted earnings than W2. ([Meqiri](https://meqiri.com/en/stock/SNDK/estimates); [DeltaScreener](https://deltascreener.com/stock/SNDK/forecast)) | Rejected; the difference is an unresolved future duration/timing judgment already represented by W1, W2 and W4, not a primary-source contradiction. | $0.00 |
| C2 | Outside discrepancy | Morningstar—highest-quality outside analyst report found—assigns no moat to the whole company, conflicting with W1’s conditional post-period-10 moat. ([Morningstar report, pp. 1, 7 and 14](https://foss-quote-hk-public-1321201288.cos.ap-hongkong.myqcloud.com/morningstar_rating_sync/prod/qualitative/86509231477310.pdf?_t=1793329244)) | Rejected; Morningstar’s cyclicality judgment does not prove W1’s expressly conditional renewal-and-extension outcome impossible. | $0.00 |
| C3 | Outside discrepancy | Morningstar uses 10.7% WACC and Equity Pulse uses 13.9%, versus the policy-prescribed 9.33% Treasury-plus-ERP rate. | Rejected; these are different discount-rate conventions, not evidence that the run misapplied its mandated rate. | $0.00 |
| C4 | Outside discrepancy | Morningstar, Equity Pulse and Beating The Bull use 141m, 146.42m and 144m pre-split shares, respectively, versus the run’s 151m diluted pre-split shares. | Rejected; 144m is basic outstanding, lower projected figures assume future repurchases, while primary Q2 guidance supports approximately 151m diluted shares. ([Sandisk Q1 release, p. 3](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068243/sndkq1-27ex991xpressrelease.htm)) | $0.00 |
| C5 | Outside discrepancy | Equity Pulse’s DCF and Beating The Bull’s forward-P/E valuation produce different fair values using higher near-term margins, different reinvestment and non-GAAP earnings. | Rejected; these are outside conventions and future assumptions, with no primary evidence proving the run’s outcome drivers wrong. | $0.00 |
| C6 | Outside discrepancy | Morningstar’s reported $118.763bn equity value and 141m projected pre-split shares imply $105.29 post-split, not its stated $108.75. | Rejected for application; the discrepancy limits the outside bridge but does not change the run. | $0.00 |
| C7 | Outside discrepancy | Outside research emphasizes a prolonged upcycle, later 2029–2030 downcycle and HBF optionality as possible paths. | Rejected as a missing-outcome claim; those causes already map to W1/W2, W4 and W3, respectively. | $0.00 |

### Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| Period 1, ending Nov. 24, 2027 | Probability-weighted model | $46.500 | $29.331 | $24.28 |
| Period 1, ending Nov. 24, 2027 | W2 Cycle Normalizes | $50.000 | $32.909 | $27.24 |
| Period 1, ending Nov. 24, 2027 | Rebased consensus, adjusted basis | $54.348 | $38.036 | $31.49 |
| Period 2, ending Nov. 24, 2028 | Probability-weighted model | $47.631 | $25.287 | $20.93 |
| Period 2, ending Nov. 24, 2028 | W2 Cycle Normalizes | $51.350 | $27.847 | $23.05 |
| Period 2, ending Nov. 24, 2028 | Rebased consensus, adjusted basis | $61.844 | $44.384 | $36.74 |

### Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| Period 1: consensus minus W2 | +$5.127 | +$0.514 minimum identifiable after-tax SBC; exact basis not computable | +$2.862 at W2’s net margin | +$1.751 residual; not separable from undisclosed Street exclusions |
| Period 2: consensus minus W2 | +$16.537 | +$0.524 minimum identifiable after-tax SBC; exact basis not computable | +$5.691 at W2’s net margin | +$10.323 residual; not separable from undisclosed Street exclusions |

### Bridge

Effects are incremental and diagnostic; none is applied to the model.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Morningstar DCF; stated post-split value $108.75 | Start from run’s probability-weighted value | $145.11 starting value | — |
| Morningstar DCF | Remove W1’s conditional terminal moat; cumulative $140.58 | $(4.53) | — |
| Morningstar DCF | Discount rate 9.33% → 10.70%; cumulative $123.93 | $(16.65) | — |
| Morningstar DCF | Perpetuity point year 10 → year 15, retaining identical post-year-10 economics; cumulative $123.93 | $0.00 | — |
| Morningstar DCF | Years 11–15 investment/NOPAT → 50%; cumulative $120.04 | $(3.89) | — |
| Morningstar DCF | Shares 1,208m → 1,128m, using reported 141m pre-split; cumulative $128.55 | +$8.51 | Reported equity value implies 136.51m rather than stated 141m shares at the published fair value. |
| Morningstar DCF | Excess assets $4.266bn → stated cash $4.762bn; cumulative $129.01 | +$0.47 | Detailed annual forecasts after FY2031 and the exact fair-value share divisor; remaining difference to $108.75 is $(20.26). |
| Equity Pulse DCF; stated post-split value $153.63 | Discount rate 9.33% → 13.90%; cumulative $98.18 | $(46.93) | — |
| Equity Pulse DCF | Explicit horizon 10 → 5 years, terminal at model period-5 economics; cumulative $101.61 | +$3.44 | — |
| Equity Pulse DCF | Shares 1,208m → 1,171.36m; cumulative $104.79 | +$3.18 | — |
| Equity Pulse DCF | Excess assets → $4.56bn net cash; cumulative $105.17 | +$0.38 | Its 78%-to-40% EBIT-margin path, reinvestment formula and fractional 0.75-year timing are entangled with the remaining difference. |
| Beating The Bull P/E; stated post-split value $138.28 | Replace DCF with its 6.5x/5.0x/5.5x categories applied to run period-2 GAAP EPS and probabilities; value $119.72 | $(25.38) | Its non-GAAP EPS cases and 20%/45%/35% probabilities cannot be substituted without changing outcomes and probabilities. |

### Sensitivities

No outcome was changed, so no sensitivity requires restatement.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| None | — | — | — | — |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Contracted Platform | 0.25 | $273.68 |
| W2 | Cycle Normalizes | 0.45 | $105.83 |
| W3 | HBF Platform | 0.10 | $252.85 |
| W4 | Moat Erosion | 0.15 | $25.18 |
| W5 | Financial Distress | 0.05 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$145.11** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| None adopted | — | No change | No change |