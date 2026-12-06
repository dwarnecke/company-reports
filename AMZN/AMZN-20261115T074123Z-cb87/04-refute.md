# Amazon.com, Inc. — Refute stage

The audit found three valuation defects and two presentation/testing defects. Correcting them changes the probability-weighted scenario value from **$231.22 to $232.54 per share**. The trailing baseline, hurdle rate, probability total, discount arithmetic, and originally reported per-share calculations all reproduce.

No outcome or probability changes. The corrections affect timing, terminal working capital, and O3’s unsupported AWS return.

## Findings

### R1 — Rolling-period revenue timing is inconsistent

Period 1 correctly covers November 16, 2026–November 15, 2027 using half of Q4 2026 plus 319/365 of FY2027. Periods 2–10 then apply annual growth directly to the preceding rolling period.

That is inconsistent with the stated calendar-year drivers—most visibly the 2027 and 2028 AWS growth assumptions. Each later period should be:

\[
R_t=\frac{46}{365}R_{\text{preceding FY}}+\frac{319}{365}R_{\text{following FY}}.
\]

Reconstructing all periods from the calendar-year segment revenues changes values as follows:

| Outcome | Before | After timing correction | Effect |
|---|---:|---:|---:|
| O1 | $342.19 | $345.52 | **+$3.33** |
| O2 | 240.97 | 241.65 | **+0.68** |
| O3 | 141.99 | 141.16 | **−0.84** |
| O4 | 124.96 | 124.57 | **−0.39** |
| O5 | 99.06 | 95.93 | **−3.14** |
| Probability-weighted | 231.22 | 232.03 | **+0.81** |

The large O5 difference occurs because the original recursion carries the elevated Q4-2026 stub into later periods despite O5’s FY2027 AWS contraction.

### R2 — Terminal working-capital investment is not tied to terminal growth

Working-capital investment is the change in an operating balance. The model holds period-10 working-capital investment as a percentage of total revenue when growth falls to terminal `g`, changing the implied working-capital intensity without evidence.

The corrected terminal formula preserves period 10’s working-capital dollars per incremental revenue dollar:

\[
\Delta WC_{11}
=
\Delta WC_{10}
\times
\frac{R_{11}-R_{10}}{R_{10}-R_9}.
\]

| Outcome | Original terminal WC investment | Corrected terminal WC investment | Per-share effect |
|---|---:|---:|---:|
| O1 | $24,003m | $16,043m | **+$2.74** |
| O2 | 15,905 | 11,842 | **+1.40** |
| O3 | 7,478 | 6,865 | **+0.21** |
| O4 | 6,617 | 6,617 | **$0.00** |
| O5 | 6,573 | 5,966 | **+0.21** |
| Probability-weighted | — | — | **+$1.36** |

The correction affects only the terminal year. Explicit-period working-capital assumptions remain unchanged.

### R3 — O3’s terminal return is not supported by a surviving AWS moat

The research-stage moat table says AWS infrastructure scale ends through “persistent excess capacity, or service commoditization.” O3 is expressly the outcome in which commercial portability, multicloud use, and abstraction commoditize AWS economics. AWS workload lock-in was already excluded from the model’s O3 terminal justification.

Nevertheless, after the timing and working-capital corrections:

- AWS supplies **54.26%** of O3 period-10 operating income.
- AWS supplies **$2,698m** of terminal incremental NOPAT.
- The pre-correction terminal return on new capital is **22.785%**, versus `r = 9.56%`.
- The model has no segment invested-capital schedule demonstrating that the smaller retail segments can carry AWS’s excess return.

The correction leaves retail incremental NOPAT at the modeled 22.785% return but limits AWS incremental NOPAT to `r`:

\[
I_{\text{AWS}}=\frac{2{,}698}{9.56\%},
\]

increasing O3 terminal net investment by an estimated **$16,381m**, from approximately $21,821m to $38,202m. O3’s consolidated terminal incremental return becomes **13.01%**.

O3 falls from **$141.37 to $135.73**, an estimated **−$5.64 per share**; the weighted effect is **−$0.85**. This is not a probability change: it corrects the economics inside the existing outcome.

The evidence still supports AWS scale as a moat in O1, O2, and O5. O4 targets legal unbundling rather than commercial commoditization, so the record does not establish that AWS scale disappears there. The CMA found both significant AWS market power and switching/interoperability barriers, while its 2026 actions sought to reduce those barriers. [UK CMA, Cloud services investigation, final decision and appendices](https://www.gov.uk/cma-cases/cloud-services-market-investigation), especially final report §§7–9 and Appendices H–J; [CMA, March–October 2026 cloud actions update](https://assets.publishing.service.gov.uk/media/6ad1cb60e5db84746b4796d1/Update_on_cloud_actions_-_covering_March_to_October_2026.pdf), pp. 2–3. Anthropic’s agreements across AWS, Google, Microsoft, and other providers confirm that multicloud procurement is an observable O3 mechanism. [Anthropic, Google and Broadcom compute agreement](https://www.anthropic.com/news/google-broadcom-partnership-compute), April 6, 2026; [Anthropic, Amazon compute collaboration](https://www.anthropic.com/news/anthropic-amazon-compute), April 20, 2026.

### R4 — The operating balance sheet mislabels total D&A as PP&E depreciation

The cash-flow D&A line includes property and equipment, capitalized content, operating-lease assets, and other items. The model subtracts that entire amount from “Net PP&E.”

For the TTM period:

- Cash-flow D&A: **$79,353m**.
- Approximate PP&E depreciation and amortization: **$53,998m**.
- Non-PP&E portion: approximately **$25,355m**.

Amazon expressly identifies the broader cash-flow definition and separately reports PP&E depreciation. [Amazon Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm), cash-flow statement p. 3 and Note 8 pp. 25–26; [Amazon 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm), cash-flow statement p. 36 and Note 3 p. 54.

The total invested-capital roll remains arithmetically correct because aggregate D&A is deducted once; only its allocation between PP&E and other operating assets is wrong. The correction is to report total operating invested capital rather than unsupported PP&E/other-asset components. Per-share effect: **$0.00**.

### R5 — The pre-fade sensitivity did not hold the pre-fade path

The model describes a sensitivity holding year-5 growth, margin, and reinvestment ratios, but its script changes only the terminal-year ratios. Years 6–10 remain on the base fade.

Holding all year-5 ratios through years 6–10 produces:

| Outcome | Previously disclosed partial test | Correct full-path test |
|---|---:|---:|
| O1 | $297.92 | **$399.58** |
| O2 | 214.46 | **267.82** |
| O3 | 139.49 | **142.23** |
| O4 | 123.94 | **134.18** |
| O5 | 82.95 | **82.95** |
| Probability-weighted | 206.87 | **257.68** |

The higher O1/O2 results are not evidence for their base values. They show that holding year-5 growth as well as year-5 capital intensity is an upside sensitivity. The prior calculation was not the stated test. This correction does not alter base outcome values.

### R6 — O5’s 50% private-asset recovery remains unsupported

O5 assumes 50% recovery on $294,595m of nonmarketable investments. Amazon reports these assets using fair value, observable-price adjustments, or impairment assessments, but neither Amazon nor Anthropic provides a recovery rate for a counterparty restructuring.

A zero-to-full-recovery bound around the 50% judgment is:

- O5: **−$13.46 to +$13.46 per share**.
- Probability-weighted: **−$1.08 to +$1.08**.

No primary evidence selects a better central recovery assumption, so this finding remains unresolved and unapplied. Anthropic’s non-cancelable AWS commitment and liquidity argue against zero recovery, while its approximately $900.9bn of aggregate infrastructure commitments prevent treating full recovery as established. [Anthropic preliminary prospectus](https://ipo.anthropic.com/documents/us/prospectus.pdf), pp. 142–143 and 170, 178–180.

## Corrections

### Valuation waterfall

| Outcome | Recomputed original | R1 timing | R2 terminal WC | R3 moat test | Corrected value |
|---|---:|---:|---:|---:|---:|
| O1 | $342.19 | +3.33 | +2.74 | — | **$348.26** |
| O2 | 240.97 | +0.68 | +1.40 | — | **243.05** |
| O3 | 141.99 | −0.84 | +0.21 | −5.64 | **135.73** |
| O4 | 124.96 | −0.39 | 0.00 | — | **124.57** |
| O5 | 99.06 | −3.14 | +0.21 | — | **96.14** |
| Probability-weighted | **231.22** | **+0.81** | **+1.36** | **−0.85** | **$232.54** |

All effects are derived with the original `r`, shares, excess assets, financing share, tax rate, and operating assumptions.

## Independent baseline reconstruction

USD millions. Working-capital investment is derived from the six reported operating-asset and liability movements.

| Line | FY2025 | 9M2026 | 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 716,924 | 584,069 | 503,538 | **797,455** |
| Net income | 77,670 | 113,587 | 56,478 | **134,779** |
| D&A | 65,756 | 59,882 | 46,285 | **79,353** |
| Gross cash capex | 131,819 | 175,670 | 92,297 | **215,192** |
| Working-capital investment | 19,969 | 42,307 | 29,239 | **33,037** |
| SBC expense | 19,467 | 15,476 | 15,070 | **19,873** |
| Operating income | 79,975 | 79,389 | 54,998 | **104,366** |
| Net borrowing | 9,661 | 111,848 | (2,630) | **124,139** |

The TTM owner-cash bridge reproduces:

\[
134{,}779+79{,}353-215{,}192-33{,}037+124{,}139
=90{,}042.
\]

After $65,156m of acquisitions, nonmarketable investments, and other identified reinvestment:

\[
90{,}042-65{,}156=\mathbf{24{,}886}.
\]

These are sourced facts and derived amounts from Amazon’s [2025 Form 10-K, pp. 36–37](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm) and [Q3 2026 Form 10-Q, pp. 3–4](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm). The 2021–2023 history was also rechecked against Amazon’s [2023 Form 10-K, financial statements and Note 10](https://www.sec.gov/Archives/edgar/data/1018724/000101872424000008/amzn-20231231.htm). No research-stage TTM figure changed.

## Rate, financing, shares, and arithmetic checks

- `r = 5.15% + 4.41% = 9.56%`, without intermediate rounding. Treasury’s November 13, 2026 row reports 5.15% in the 10-year column. [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 13 row. Damodaran reports a 4.41% November 1 trailing-12-month adjusted-payout ERP. [Damodaran, Implied ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Equity Risk Premiums,” November 1, 2026.
- Invested capital independently reproduces at **$476,768m** and `L = $205,488m / $476,768m = 43.100208%`.
- Diluted shares reproduce at **10,945.138m** using the model’s stated precision.
- Probabilities sum exactly to **1.000000000**.
- SBC remains expensed and is not added back.
- Interest is charged on opening debt.
- Net borrowing equals `L × net investment`.
- Excess assets are added once and their income is excluded.
- Every total invested-capital roll satisfies `ΔIC = capex − D&A + ΔWC + other reinvestment`; debt and operating equity add to invested capital.
- The period-1 revenue, margin, capex, D&A, and tax calculations reproduce. The 50% Q4 stub and zero stub working-capital movement remain disclosed judgments; no filing supplies November 15 balances with which to replace them.
- The original discount factors, terminal-value formula, and per-share divisions reproduce to the cent.

The SEC record through the valuation date contains no later substantive Amazon issuer filing than the October 30 Q3 Form 10-Q. A November 4 Form 144 concerns an insider sale notice and does not alter an outcome. [SEC, Amazon filing record](https://www.sec.gov/edgar/browse/?CIK=1018724&owner=exclude&action=getcompany). Sources retrieved November 15, 2026 at 02:51 CST.

## Original valuation recomputation

USD millions except per share. These figures reproduce the uncorrected model before applying R1–R3.

| Outcome | Explicit PV | Terminal cash | Terminal value at t10 | PV terminal | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,006,799 | 361,834 | 5,970,859 | 2,396,164 | 342,321 | 3,745,284 | **$342.19** |
| O2 | 697,011 | 241,324 | 3,982,244 | 1,598,114 | 342,321 | 2,637,445 | **240.97** |
| O3 | 421,292 | 119,375 | 1,969,889 | 790,536 | 342,321 | 1,554,149 | **141.99** |
| O4 | 366,073 | 99,561 | 1,642,924 | 659,321 | 342,321 | 1,367,715 | **124.96** |
| O5 | 239,224 | 98,157 | 1,619,750 | 650,022 | 195,024 | 1,084,270 | **99.06** |

The reproducible calculations are in `04-refute-baseline.ps1` and `04-refute-model.ps1`.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | Period 1 uses calendar components, but periods 2–10 recursively apply calendar growth rates to rolling periods. Reconstruct every period from 46/365 of the preceding fiscal year plus 319/365 of the following fiscal year. | Confirmed | Yes | Exact: O1 **+$3.33**; O2 **+$0.68**; O3 **−$0.84**; O4 **−$0.39**; O5 **−$3.14**; weighted **+$0.81**. |
| **R2** | Calculation error | Terminal working-capital investment remains a percentage of total sales even when growth fades. Preserve period-10 working-capital dollars per incremental revenue dollar. Amazon’s cash-flow statements identify WC as changes in operating assets and liabilities. | Confirmed | Yes | Exact: O1 **+$2.74**; O2 **+$1.40**; O3 **+$0.21**; O4 **$0.00**; O5 **+$0.21**; weighted **+$1.36**. |
| **R3** | Assumption | O3 realizes AWS infrastructure scale’s stated commoditization end condition, but AWS supplies 54.26% of terminal operating income and is assigned a 22.785% incremental return. Limit only AWS incremental NOPAT to `r`; retain retail’s modeled return. | Confirmed | Yes | Estimate: O1/O2/O4/O5 **$0.00**; O3 **−$5.64**; weighted **−$0.85**. |
| **R4** | Calculation error | The operating balance sheet subtracts total cash-flow D&A from PP&E although the filing says it also includes capitalized content, operating leases, and other assets. Report aggregate invested capital rather than unsupported component balances. | Confirmed | Yes | Exact base-value effect: O1–O5 **$0.00**; weighted **$0.00**, because aggregate invested capital and cash flow were not double-counted. |
| **R5** | Calculation error | The purported year-5-ratio sensitivity changes only the terminal year and leaves years 6–10 on the base fade. The corrected full-path sensitivity is O1 $399.58, O2 $267.82, O3 $142.23, O4 $134.18, O5 $82.95. | Confirmed | Yes | Exact base-value effect: O1–O5 **$0.00**; weighted **$0.00**. It corrects a sensitivity, not the representative paths. |
| **R6** | Assumption | O5’s 50% recovery on $294,595m of nonmarketable assets has no public recovery-rate support. Retain as a labeled judgment and disclose the zero-to-full bound until restructuring recoveries or impairments become observable. | Unresolved | No | Bound: O1–O4 **$0.00**; O5 **−$13.46 to +$13.46**; weighted **−$1.08 to +$1.08**. |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 | $342.19 | **$342.19** |
| O2 | 240.97 | **240.97** |
| O3 | 141.99 | **141.99** |
| O4 | 124.96 | **124.96** |
| O5 | 99.06 | **99.06** |
| Probability-weighted | $231.22 | **$231.22** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI platform scale | 30% | **$348.26** |
| O2 | Capacity digestion | 35% | **$243.05** |
| O3 | Cloud commoditization | 15% | **$135.73** |
| O4 | Regulatory unbundling | 12% | **$124.57** |
| O5 | Counterparty rupture | 8% | **$96.14** |
| **Probability-weighted scenario value** |  | **100%** | **$232.54** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 30% → 30% | $342.19 → **$345.52** |
| R1 | O2 | 35% → 35% | 240.97 → **241.65** |
| R1 | O3 | 15% → 15% | 141.99 → **141.16** |
| R1 | O4 | 12% → 12% | 124.96 → **124.57** |
| R1 | O5 | 8% → 8% | 99.06 → **95.93** |
| R2 | O1 | 30% → 30% | $345.52 → **$348.26** |
| R2 | O2 | 35% → 35% | 241.65 → **243.05** |
| R2 | O3 | 15% → 15% | 141.16 → **141.37** |
| R2 | O4 | 12% → 12% | 124.57 → **124.57** |
| R2 | O5 | 8% → 8% | 95.93 → **96.14** |
| R3 | O3 | 15% → 15% | $141.37 → **$135.73** |
| R4 | O1–O5 | Unchanged | **Unchanged** |
| R5 | O1–O5 | Unchanged | **Unchanged; sensitivity corrected** |