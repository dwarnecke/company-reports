# FIS — Compare

**Conclusion:** No outside discrepancy warrants changing the Refute-stage outcomes, probabilities, assumptions, or values. The probability-weighted fair value remains **$63.641708 per share**.

The outside consensus emphasizes the stronger existing outcomes: its first-period adjusted EPS of $5.4566 lies on O1’s adjusted-basis path of $5.4586, while its second-period estimate lies between O1 and O2. Argus’s FY2027 forecast conflicts with FIS’s preliminary outlook. Automated fair values differ mainly because they use lower discount rates, historical free cash flow and exit multiples rather than this run’s owner-cash-flow conventions.

All amounts below are USD millions except per-share values. Calculations use `[decimal]` arithmetic in `05-compare-consensus-bridge.ps1`; the initial check, `1/1.10 + 1/1.10² = 1.735537190083`, passed.

## Starting point and source quality

The Refute-stage starting point is:

- Valuation date: November 24, 2026.
- Discount rate: 9.32%.
- Ten explicit annual periods followed by a reinvestment-aware perpetuity.
- Owner cash flow after SBC, with outcome-specific net borrowing.
- 517 million diluted shares held constant.
- Net excess assets: $267.167 million.
- Corrected probability-weighted value: $63.641708 per share.

Outside sources were ranked as follows:

1. **Primary:** FIS’s SEC filing, earnings release and presentation. These settle reported facts and management guidance.
2. **Named analyst research:** Argus and Morningstar. These are useful views, but forecasts remain opinions.
3. **Consensus aggregator:** QDD Research. It does not identify contributors, forecast vintages or the precise EPS definition.
4. **Automated valuation:** FinanceCharts. Its assumptions are explicit but mechanical and stale.
5. Blogs and AI-generated summaries were excluded from findings because their provenance and assumptions were insufficiently transparent.

## Facts settled before comparison

QDD reports approximately 515 million shares outstanding. That is a basic outstanding count, not the model’s diluted denominator. FIS reported 515,470,244 common shares outstanding on November 2 and 517 million weighted-average diluted shares in Q3 and the first nine months. The run therefore retains 517 million diluted shares. [SEC, *FIS Form 10-Q for the quarter ended September 30, 2026*, cover and p. 3, retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm).

FIS’s preliminary FY2027 framework called for:

- Pro-forma revenue growth of negative 0.5% to positive 1.0%.
- Banking growth of 0%–1.5% and Capital Markets growth of negative 1.5%–positive 0.5%.
- Adjusted EBITDA margin change of negative 100 basis points to flat.
- Adjusted EPS declining by high-single to low-double digits.
- D&A excluding purchase-accounting amortization of approximately 11.5% of revenue, a 12%–12.5% adjusted effective tax rate, and flat shares.

These are management forecasts rather than established future facts. [FIS, *Third Quarter 2026 Earnings Call*, slides 16–18, November 4, 2026, retrieved November 24, 2026](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418).

FIS defines adjusted net earnings to exclude purchase-price amortization and specified nonrecurring costs. In Q3, $320 million of purchase-accounting amortization was excluded; the nine-month amount was $931 million. Adjusted EPS was calculated using 517 million diluted shares. [FIS, *FIS Reports Third Quarter 2026 Results*, Exhibit G pp. 9–11, retrieved November 24, 2026](https://fisglobal.gcs-web.com/static-files/db16779e-ca53-421e-b2bb-7f415b3d5d3d).

The DCF does expense purchase-accounting amortization. Therefore, an adjusted-basis diagnostic adds modeled purchase amortization to model net income but does not change owner cash flow or value.

## Consensus comparison

QDD’s retrieved annual consensus was:

| Fiscal year | Revenue | EPS |
|---|---:|---:|
| 2026 | $13,474 | $5.87 |
| 2027 | $13,545 | $5.41 |
| 2028 | $13,989 | $5.94 |

Its FY2027 revenue growth of 0.5% and EPS decline of 7.8% fall within or near FIS’s preliminary framework. Its FY2028 figures are unsupported by equivalent company guidance and remain analyst judgments. [QDD Research, *Fidelity National Information Services — Estimates and Valuation*, rows 2026–2028, retrieved November 24, 2026](https://www.qddresearch.com/us/fis/).

Consensus was rebased onto the model’s dates:

- Period 1: `37/365 × FY2026 + 328/365 × FY2027`.
- Period 2: `37/365 × FY2027 + 328/365 × FY2028`.
- Consensus net income is derived as rebased consensus EPS multiplied by 517 million shares.

QDD labels historical EPS “basic, normalized” but does not state the exact forward EPS definition. Treating its forward EPS as comparable to FIS adjusted EPS is a judgment, supported by QDD’s $5.75 FY2025 actual equaling the normalized series.

The probability-weighted operational rows include O1–O4 at their stated probabilities and assign zero revenue and earnings to O5 because O5 was modeled only as a shareholder-recovery waterfall. Consequently, those rows are unconditional scenario contributions, not an operating forecast conditional on survival.

The adjusted-basis diagnostics add only modeled purchase-accounting amortization. They do not alter the valuation.

## Material outside views

### Consensus

Against most-likely O2, the rebased consensus has only $98.500 million more P1 revenue and $211.057 million more P2 revenue. Most of the much larger net-income gap is accounting basis:

- P1 modeled purchase amortization: $940.751 million.
- P2 modeled purchase amortization: $865.175 million.
- After that basis difference and the revenue-scale effect, the remaining margin gaps are $186.404 million in P1 and $371.958 million in P2.

Those residuals concern future profitability. They cannot be settled by reported evidence. The existing outcomes already contain them: consensus P1 adjusted EPS is $5.4566, O1 is $5.4586, O2 is $5.0722 and O3 is $4.1363. P2 consensus is between O1’s $6.1137 and O2’s $5.1139. Altering probabilities merely to reproduce consensus would violate the prohibition on using consensus to set outcomes or odds.

### Argus

Argus reduced its FY2026 adjusted EPS estimate to $5.89 but retained a FY2027 estimate of $6.51. That represents approximately 10.5% growth from its FY2026 estimate. Argus simultaneously recognized conversion delays, SaaS migration and additional technology and cybersecurity investment. [Argus Research, *Market Digest: FIS—Downgrading to Hold as Financial Guidance Is Again Lowered*, p. 2, November 6, 2026, retrieved November 24, 2026](https://public.fidelityresearch.com/NationalFinancialNet/Api/PDF?doctag=MD_100_20261106&feedID=1463&versionTag=48784MD).

The $6.51 forecast conflicts with FIS’s preliminary high-single- to low-double-digit FY2027 adjusted-EPS decline. No primary evidence establishes the rebound Argus requires. The forecast is therefore rejected and does not change the model.

### Morningstar

A secondary transcription dated November 9 reports a $61 Morningstar fair value. The official FIS-specific model inputs were not accessible, so the figure cannot be independently checked against Morningstar’s original report. [BeStock, *Fidelity National Information Services Stock Price & Forecast*, “Price forecast,” lines reporting Morningstar fair value, data dated November 9, 2026, retrieved November 24, 2026](https://www.bestock.tv/stocks/fis/).

Morningstar’s general method uses:

1. A five- to ten-year explicit FCFF forecast.
2. A separate moat-dependent fade period.
3. A perpetuity after return on new invested capital reaches WACC.
4. WACC rather than the run’s common-equity discount rate.

[Morningstar, *Equity Analyst Report—Research Methodology for Valuing Companies*, pp. 21–22, retrieved November 24, 2026](https://invest.firstrade.com/ms/equity_reports/sr/2026/0P000002H5_20260714_RT.pdf).

The FIS-specific WACC, forecast cash flows, fade duration, RONIC and projected diluted shares were unavailable. No reliable numerical bridge can therefore be constructed. The reported value is not evidence that any model driver is wrong.

### FinanceCharts

FinanceCharts published a $69.89 fair value on May 15, 2026 using:

- Starting three-year-average FCF per share: $3.86.
- Explicit growth: 3%.
- Explicit horizon: ten years.
- Discount rate: 7%.
- Terminal exit multiple: 14.57 times.

It describes the starting measure as conventional FCF/share and uses historical growth to forecast it. Its source date predates the Q3 guidance reset. [FinanceCharts, *FIS Fair Value Price with FCF*, assumptions, methodology and May 15, 2026 row, retrieved November 24, 2026](https://www.financecharts.com/stocks/FIS/dcf-calculator/fair-value-price-fcf).

Changing only this run’s discount rate from 9.32% to 7% raises the weighted value by $40.656923. Replacing the resulting Gordon terminal value with `14.57 × P10 owner cash flow` then reduces it by $32.434632, producing $71.864000. The remaining difference from FinanceCharts’ $69.89 cannot be recomputed without replacing the segmented outcome forecasts with its historical $3.86 FCF base and constant 3% growth.

This bridge demonstrates convention sensitivity only. FinanceCharts’ inputs are not applied to the valuation.

## Corrections

None.

No reported fact, primary guidance item, missing outcome or reproduced calculation error supports changing the Refute-stage analysis. The outcome probabilities continue to locate stronger earnings recovery in O1, slower repair in O2, moat failure in O3, perimeter change in O4 and creditor recovery in O5.

The principal limitations are:

- QDD does not disclose contributor identities, estimate timestamps or its exact forecast-EPS definition.
- FIS does not reconcile forward adjusted EPS to GAAP.
- FIS has not issued numerical FY2028 guidance.
- Morningstar’s FIS-specific DCF assumptions were unavailable, and its $61 value was only available through a secondary transcription.
- FinanceCharts’ model predates the most recent guidance and uses conventional reported FCF, which is not the run’s owner cash flow and may effectively add SBC through operating cash flow.
- O5 lacks an operating forecast, so probability-weighted revenue and earnings assign its 5% state zero.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | **Consensus aggregator:** QDD’s rebased adjusted EPS exceeds most-likely O2, but purchase amortization explains $940.751 million of the P1 gap and $865.175 million of P2; the remaining future-margin difference lies within existing O1–O3 paths. QDD estimates table; quality: aggregator. | Rejected | $0.00 |
| C2 | Outside discrepancy | **Named analyst:** Argus forecasts FY2027 EPS of $6.51 after $5.89 in FY2026, contrary to FIS’s preliminary high-single- to low-double-digit decline. Argus *Market Digest* p. 2 and FIS Q3 presentation slide 17; quality: named analyst checked against primary guidance. | Rejected | $0.00 |
| C3 | Outside discrepancy | **Analyst value, secondarily transcribed:** Morningstar’s reported $61 fair value cannot be bridged because the FIS-specific WACC, forecast, fade and projected shares are unavailable; BeStock November 9 transcription and Morningstar methodology. | Rejected | $0.00 |
| C4 | Outside discrepancy | **Automated model:** FinanceCharts’ $69.89 May valuation uses a 7% rate, historical FCF and a 14.57-times exit multiple; its convention bridge does not establish an error in the run’s 9.32% owner-cash-flow DCF. Quality: automated, stale model. | Rejected | $0.00 |
| C5 | Outside discrepancy | **Aggregator share basis:** QDD’s approximately 515 million shares are basic shares outstanding; the SEC filing reports 517 million diluted shares, which is the policy-required denominator. Quality: aggregator fact settled by primary filing. | Rejected | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending Nov. 24, 2027 | Outside consensus, adjusted | $13,537.803 | $2,821.078 | $5.4566 |
| P1 ending Nov. 24, 2027 | Probability-weighted model, normalized | $12,766.210 | $1,584.938 | $3.0656 |
| P1 ending Nov. 24, 2027 | Probability-weighted adjusted-basis diagnostic | $12,766.210 | $2,478.573 | $4.7941 |
| P1 ending Nov. 24, 2027 | O2 most likely, normalized | $13,439.303 | $1,681.597 | $3.2526 |
| P1 ending Nov. 24, 2027 | O2 adjusted-basis diagnostic | $13,439.303 | $2,622.348 | $5.0722 |
| P2 ending Nov. 24, 2028 | Outside consensus, adjusted | $13,943.992 | $3,043.204 | $5.8863 |
| P2 ending Nov. 24, 2028 | Probability-weighted model, normalized | $12,685.477 | $1,639.221 | $3.1706 |
| P2 ending Nov. 24, 2028 | Probability-weighted adjusted-basis diagnostic | $12,685.477 | $2,433.702 | $4.7074 |
| P2 ending Nov. 24, 2028 | O2 most likely, normalized | $13,732.935 | $1,778.734 | $3.4405 |
| P2 ending Nov. 24, 2028 | O2 adjusted-basis diagnostic | $13,732.935 | $2,643.909 | $5.1139 |

## Gaps

Positive amounts mean outside consensus exceeds O2 normalized net income.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | $1,139.480 | $940.751 purchase-amortization exclusion | $12.325 from $98.500 higher revenue at O2’s 12.5125% net margin | $186.404 residual |
| P2 | $1,264.470 | $865.175 purchase-amortization exclusion | $27.337 from $211.057 higher revenue at O2’s 12.9523% net margin | $371.958 residual |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Morningstar analyst DCF; $61 reported by BeStock | No reliable FIS-specific convention could be changed | — | FIS-specific WACC, Stage I cash flows, fade duration, RONIC and projected diluted shares |
| FinanceCharts May 15 DCF; published $69.89 | Start $63.641708; change `r` from 9.32% to 7.00% | +$40.656923 → $104.298632 | — |
| FinanceCharts May 15 DCF | At 7%, replace Gordon terminal value with `14.57 × P10 owner cash flow` | −$32.434632 → $71.864000 | — |
| FinanceCharts May 15 DCF | Ten-year explicit horizon | $0.000000 | Both methods already use ten periods |
| FinanceCharts May 15 DCF | Substitute $3.86 historical FCF/share growing 3% for the outcome forecasts | — | Would discard the model’s segment paths, SBC treatment, reinvestment, borrowing and O4 transaction mechanics |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| — | — | — | — | No outcome changed; no sensitivities require restatement |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Platform | 0.30 | $93.791553 |
| O2 | Captive Repair | 0.40 | $71.508337 |
| O3 | Modular Erosion | 0.15 | $8.294380 |
| O4 | Strategic Separation | 0.10 | $56.567506 |
| O5 | Financial Restructuring | 0.05 | $0.000000 |
| — | **Probability-weighted fair value** | **1.00** | **$63.641708** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| — | No adopted discrepancies | — | — |