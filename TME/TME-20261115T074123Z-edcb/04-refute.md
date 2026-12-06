# TME — Refute stage

The model largely survives refutation. I reproduced the TTM baseline, all four schedules, discounting, financing roll-forwards, probability total, and hurdle rate. I found one central-value calculation error: the terminal-value formula treats interest on RMB6,730 million of fixed debt as if that interest burden grows perpetually. Correcting it raises the probability-weighted value from **US$14.14 to US$14.17 per ADS**. Outcomes and probabilities remain unchanged.

Figures are RMB millions unless stated otherwise. `[F]` is a sourced fact, `[D]` a reproduced calculation, and `[J]` a judgment. Calculations are in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/TME/TME-20261115T074123Z-edcb/workings/04-refute-recompute.ps1).

## Findings

### R1 — Fixed debt was capitalized as a growing cost

The model sets:

```text
L = June debt / opening invested capital
  = 16,529 / 38,536
  = 42.89236039%
```

but starts interest-bearing debt at RMB23,259 million after the September notes. Consequently:

```text
Fixed debt overhang =
    23,259
  - 42.89236039% × 38,536
  = 6,730
```

Each subsequent period adds only `L × net investment`, so the RMB6,730 million difference remains fixed. Nevertheless, the original terminal formula capitalized the entire terminal owner cash flow at `1/(r-g)`, implicitly making the after-tax interest on this fixed principal grow at `g`.

The September prospectus independently confirms RMB16,529 million actual and RMB23,259 million as-adjusted debt in its capitalization table. [TME senior-notes prospectus, pp. S-25–S-26](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm).

For fixed after-tax common interest `F`, the corrected terminal formula is:

```text
Original TV  = OCF11 / (r - g)

Corrected TV =
    (OCF11 + F) / (r - g)
  - F / r

F = 6,730 × 4.5% × (1 - terminal tax rate) × (1 - 2.7% NCI share)
```

`F` is RMB235.738 million in O1/O2 and RMB229.845 million in O3/O4. The ten-year discount factor, built through repeated decimal multiplication, is `2.491840475097688974...`.

This reproduced calculation error is applied.

### R2 — The pre-fade sensitivity did not hold the stated ratios

The model described its sensitivity as holding P5 operating ratios, but its code held only:

- total-revenue growth; and
- aggregate owner-cash margin.

That is not equivalent to separately holding gross margin, opex, D&A, capex, working capital, tax, and other-reinvestment ratios while interest and debt roll forward. The central DCF is unaffected, but the sensitivity was incorrectly implemented.

The fully corrected P5-ratio sensitivities, including R1, are:

| Outcome | Original shortcut | Corrected ratio-hold value |
|---|---:|---:|
| O1 | $30.70 | **$30.91** |
| O2 | $15.71 | **$15.68** |
| O3 | $10.73 | **$10.68** |
| O4 | $9.14 | **$9.16** |
| Probability-weighted | $17.95 | **$17.97** |

Isolating R2 before the R1 terminal correction changes these sensitivities by +$0.0398, −$0.0634, −$0.0643, and −$0.0245 respectively; weighted effect −$0.0373.

### R3 — Operating licences are not a demonstrated company-specific moat

The Research stage classified TME’s PRC operating licences as “regulatory and reimbursement standing.” The legal ability to operate is real, but current evidence does not establish that these licences are scarce, exclusive, or unavailable to domestic rivals.

TME identifies the licences as regulatory requirements and operating risks, not exclusive grants. [TME 2025 Form 20-F, Item 4, pp.80–82](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm). NetEase states that Cloud Music operates under the same approvals, licences, permits, and registration regime. [NetEase 2025 Annual Report, pp.22–23](https://www.hkexnews.hk/listedco/listconews/sehk/2026/0415/2026041501212.pdf). Guangzhou’s public register also records many performance-licence renewals, including Kugou’s renewal through September 30, 2028. [Guangzhou regulator, row 59](https://wglj.gz.gov.cn/gkmlpt/content/11/11008/post_11008637.html).

Correct classification:

| Item | Classification | Where it enters |
|---|---|---|
| Current PRC operating licences | **Not a moat — support a licensed domestic rival can obtain / regulatory prerequisite** | Regulatory risk and the O4 mechanism |
| Tencent Business Cooperation Agreement | **Distribution and ecosystem control; time-boxed** | O1/O2/O3 through its 2028 end condition |

The Tencent agreement remains a valid time-boxed moat because it contractually provides social-graph assistance, technical terms, and non-compete protection. Its cooperation term ends five years after execution, with the settlement term ending June 30, 2028. [TME–Tencent Business Cooperation Agreement, §§2.1, 3.2–3.3 and 4.2](https://www.sec.gov/Archives/edgar/data/1744676/000095017024045593/tme-ex4_80.htm).

No model value changes: every terminal return on new capital is already below `r`, and no terminal excess return rests on the licence classification.

### R4 — The valuation-date balance sheet remains unresolved

The model includes the September notes in opening debt but freezes excess assets at June 30. That mismatch is real, but it cannot be corrected from available evidence.

The prospectus states approximately US$991.9 million of net proceeds, permitted uses including offshore-debt refinancing and repurchases, and investment in capital-preservation instruments pending use. It does not disclose the actual November 15 allocation. [TME prospectus, “Use of Proceeds,” p. S-25](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm).

TME’s latest non-insider SEC filing before the valuation date was the October 13 Q3-results notice. Q3 results were scheduled for November 17, after the valuation date. [TME Q3 publication notice](https://www.sec.gov/Archives/edgar/data/1744676/000095010326015462/dp254872_ex9902.htm).

Materiality illustrations, not corrections:

- If the full RMB6,730 million carrying increase remained as incremental excess cash: **+$0.64/ADS [D]**.
- July 1–November 15 normalized owner cash at `138/365 × RMB6,867m`: approximately **+$0.25/ADS [D/J]** if entirely retained.
- Combined gross-retention illustration: **+$0.89/ADS**, but this is not a bound because refinancing, repurchases, acquisitions, dividends, and other uses are unknown.

The finding remains unresolved and unapplied.

### R5 — Excess liquidity is an upper bound, not a verified distributable amount

The RMB36,222 million excess-liquidity component equals June liquidity of RMB44,222 million less an RMB8,000 million operating minimum. The Research stage correctly labeled this an upper bound: legal-entity location, PRC remittance restrictions, acquisition integration needs, and post-June uses remain incompletely disclosed.

The June filing supports RMB44,222 million of cash, deposits, and short-term investments, but not the conclusion that RMB36,222 million was immediately distributable. [TME H1 2026 interim statements, balance sheet and Notes 14–17, F-4 and F-15–F-17](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm).

Under the prescribed modeling policy, identified excess assets enter at their amount, so no correction is applied. The downside bound if none of the RMB36,222 million liquidity cushion qualified as excess is **−$3.4643/ADS** in every outcome and the weighted value.

### R6 — Membership “drivers” are accounting identities

The volume and price/mix indices were constructed so their product reproduces predetermined membership revenue. They are not independently estimated subscriber and ARPPU drivers because TME stopped providing comparable post-Ximalaya operating counts.

This is a confirmed presentation problem, not a valuation error. The indices are re-described as a bookkeeping decomposition. Outcome revenue totals and values are unchanged.

### R7 — The working-capital factor is not identified by history

The model applies working-capital investment equal to 10% of each revenue change. Historical working-capital investment was volatile and changed sign: approximately −1.83%, −7.84%, −2.83%, −5.48%, and +3.14% of revenue in 2021–2025, followed by approximately +3.43% for the TTM `[D]`. The filings do not establish a stable relationship to incremental revenue. [TME 2023 Form 20-F, Note 29, F-55–F-56](https://www.sec.gov/Archives/edgar/data/1744676/000095017024045593/tme-20231231.htm); [TME 2025 Form 20-F, Note 29, F-55–F-56](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm).

The 10% factor is therefore a smoothing judgment, not a history-derived estimate. No evidence-supported replacement coefficient exists, so the finding is unresolved and unapplied; a signed value effect cannot be computed without inventing an alternative.

### R8 — O4 timing remains unsupported

The NetEase proceeding, VIE exposure, licence dependence, and SAMR remedies establish an identifiable operating-restriction mechanism. They do not establish that a restriction becomes effective in P2 or define its remedy.

SAMR approved Ximalaya subject to enforceable conditions, including restrictions on pricing, exclusive audio licensing, creator lock-in, and automobile-channel tying. The conditions remain for at least five years unless SAMR releases them. [SAMR Ximalaya decision, §VI](https://www.samr.gov.cn/fldys/tzgg/ftj/art/2026/art_30fb31d419864948b9accee437c1b226.html).

P2 timing remains a disclosed judgment. Moving the event without evidence would also require inventing the remedy and recovery path, so no signed effect can be established. The finding is unresolved and unapplied.

## Corrections and independent checks

### Rate, quote convention, and probability

The newest pre-valuation-date Treasury observation remains the November 13, 2026 nominal 10-year par yield of 5.15%. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).

Damodaran’s November 1, 2026 trailing-12-month adjusted-payout ERP remains 4.41%. [Damodaran Online, “Equity Risk Premiums”](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).

```text
r = 0.0515 + 0.0441 = 0.0956 [D]
Probability total = 0.24 + 0.50 + 0.22 + 0.04 = 1.00 [D]
```

The RMB6.6760/US$ display conversion remains the Federal Reserve’s November 6 observation. [Federal Reserve H.10, November 9 release, China row](https://www.federalreserve.gov/releases/h10/Current/default.htm).

### TTM baseline recomputation

| Line | FY2025 | H1 2026 | H1 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 32,902 `[F]` | 16,828 `[F]` | 15,798 `[F]` | **33,932 `[D]`** |
| Common net income | 11,056 `[F]` | 4,562 `[F]` | 6,700 `[F]` | **8,918 `[D]`** |
| D&A | 1,375 `[F]` | 757 `[F]` | 667 `[F]` | **1,465 `[D]`** |
| Capex | 1,188 `[F]` | 432 `[F]` | 558 `[F]` | **1,062 `[D]`** |
| Approximate WC investment | 1,033 `[D]` | 1,150 `[D]` | 1,019 `[D]` | **1,164 `[D]`** |

Owner cash before net borrowing reproduces as:

```text
8,918 + 1,465 - 1,062 - 1,164 = RMB8,157m
```

Sources: [TME 2025 Form 20-F, F-2 and Note 29, F-55–F-56](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm); [TME H1 2026 interim information, F-2–F-7](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm); and [September prospectus, “Operating Activities,” pp. S-20–S-22](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm).

### Period-1 checks

Q2 annualized revenue is RMB35,720 million; Q2 core EBIT margin is 29.7101%; H1 annualized capex is RMB864 million; Q2 annualized D&A is RMB1,696 million; and the Q2 tax rate is 16.7590% `[D]`. [TME Q2 2026 results, financial review and tables](https://www.sec.gov/Archives/edgar/data/1744676/000095010326012141/dp251620_ex9901.htm).

| Outcome | Revenue vs run rate | Core-margin difference | Capex vs run rate | D&A vs run rate | Tax-rate difference |
|---|---:|---:|---:|---:|---:|
| O1 | +6.66% | +0.29 points | +85.21% | +7.83% | +0.24 points |
| O2 | +1.90% | −0.51 points | +60.09% | +3.02% | +0.24 points |
| O3 | −3.00% | −4.21 points | +20.31% | −1.93% | +0.24 points |
| O4 | +1.62% | −0.71 points | +59.65% | +2.74% | +0.24 points |

The high capex assumptions remain within or near the historical 3.6%–4.2% revenue range except O3’s deliberately reduced 3.0%. O3’s margin deviation follows its competitive-displacement mechanism. TME issued no quantified revenue, capex, D&A, tax, or operating-margin guidance against which a guidance-midpoint error could be reproduced.

Period 1 remains November 16, 2026–November 15, 2027. The two half-Q4 stubs plus Q1–Q3 seasonal weights sum to 1.00; no timing error was found.

### Independently rebuilt owner-cash bridges

| Outcome | Common NI | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 8,667.24 | 1,828.80 | (1,600.20) | (238.00) | (190.50) | 85.74 | **8,553.08** |
| O2 | 8,020.20 | 1,747.20 | (1,383.20) | (68.00) | (109.20) | (80.12) | **8,126.88** |
| O3 | 6,572.15 | 1,663.20 | (1,039.50) | **+107.00 release** | (69.30) | (283.69) | **6,949.86** |
| O4 | 7,937.99 | 1,742.40 | (1,379.40) | (58.00) | (108.90) | (84.11) | **8,049.98** |

Each ten-year operating balance sheet balances exactly in the decimal reconstruction. Debt in every period equals opening debt plus cumulative net borrowing, and invested capital equals opening invested capital plus cumulative net investment.

### Corrected terminal values

| Outcome | Terminal revenue | Terminal owner cash | Net investment | Original terminal value | Corrected terminal value |
|---|---:|---:|---:|---:|---:|
| O1 | 63,893.78 | 11,400.64 | 4,259.59 | 161,482.14 | **162,355.32** |
| O2 | 46,406.75 | 7,358.21 | 2,505.96 | 97,330.79 | **97,983.14** |
| O3 | 36,912.07 | 4,174.81 | 1,511.55 | 51,796.62 | **52,244.06** |
| O4 | 34,639.26 | 4,092.51 | 1,864.28 | 50,775.51 | **51,222.95** |

Terminal returns remain 9%, 8%, 6%, and 5%, all below `r = 9.56%`. Therefore neither the licence reclassification nor the expiry of the Tencent agreement requires another terminal-value correction.

## Sources and retrieval

All sources were retrieved November 15, 2026, approximately 2:43–2:49 a.m. CST.

| Publisher and document | Precise locator | Use |
|---|---|---|
| TME, [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm) | Item 4 pp.80–82; Item 5 pp.111–115; financial statements F-2 and F-55–F-56 | Business, licences, FY2025 financial inputs and cash-flow movements |
| TME, [H1 2026 interim information](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm) | F-2, F-4–F-7, Notes 12 and 14–22 | H1 inputs, liquidity, investments, debt and diluted shares |
| TME, [Q2 2026 results](https://www.sec.gov/Archives/edgar/data/1744676/000095010326012141/dp251620_ex9901.htm) | Financial highlights, financial review, income statement and balance sheet | Latest-quarter run rates |
| TME, [September 2026 notes prospectus](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm) | Cover; S-20–S-22; S-25–S-26 | Debt, proceeds, cash-flow details and capitalization |
| TME, [Q3 publication notice](https://www.sec.gov/Archives/edgar/data/1744676/000095010326015462/dp254872_ex9902.htm) | Full notice | Q3 results unavailable at valuation date |
| TME/Tencent, [Business Cooperation Agreement](https://www.sec.gov/Archives/edgar/data/1744676/000095017024045593/tme-ex4_80.htm) | §§2.1, 3.2–3.3 and 4.2 | Moat mechanism and end condition |
| NetEase, [2025 Annual Report](https://www.hkexnews.hk/listedco/listconews/sehk/2026/0415/2026041501212.pdf) | pp.22–23 | Comparable rival licensing regime |
| Guangzhou Culture Bureau, [performance-licence register](https://wglj.gz.gov.cn/gkmlpt/content/11/11008/post_11008637.html) | Row 59 | Kugou renewal and evidence licences are routinely renewed |
| SAMR, [Ximalaya acquisition decision](https://www.samr.gov.cn/fldys/tzgg/ftj/art/2026/art_30fb31d419864948b9accee437c1b226.html) | §§IV and VI | Competitive position and continuing remedies |
| U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) | November 13, 2026 row, 10-year column | Hurdle-rate risk-free term |
| Aswath Damodaran, [Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) | November 1, 2026 adjusted-payout ERP | Hurdle-rate ERP |
| Federal Reserve, [H.10 release](https://www.federalreserve.gov/releases/h10/Current/default.htm) | November 6 China row | Display FX conversion |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | RMB6,730m fixed debt overhang was included in interest but its after-tax interest burden was capitalized as though it grew at `g`. Prospectus capitalization and independent debt/IC roll-forward reproduce the error. Correct terminal formula separates the growing and fixed components. | **Confirmed** | **Yes** | Exact calculation: O1 **+$0.0335**, O2 **+$0.0250**, O3 **+$0.0172**, O4 **+$0.0172**; weighted **+$0.0250**. Rounded outcome effects +$0.03/+$0.03/+$0.02/+$0.02; weighted +$0.03. |
| **R2** | Calculation error | P5 sensitivity held total growth and aggregate owner-cash margin, not the individual P5 operating ratios claimed. Rebuilt ratio-by-ratio with the balance sheet and debt rolling forward. | **Confirmed** | **Yes — sensitivity only** | Central values: **$0.00** all outcomes and weighted. Isolated sensitivity effects: O1 +$0.0398, O2 −$0.0634, O3 −$0.0643, O4 −$0.0245; weighted −$0.0373. |
| **R3** | Assumption | PRC operating licences are regulatory prerequisites, not demonstrated company-specific barriers. TME and NetEase operate under the same licensing regime, and no scarcity or exclusive grant was established. Reclassify as “support rivals can obtain / regulatory risk.” | **Confirmed** | **Yes** | O1/O2/O3/O4 and weighted: **$0.00**; terminal returns were already below `r` and no schedule relied on licence exclusivity. |
| **R4** | Outside discrepancy | September debt is included, but the June excess-asset balance omits the subsequent proceeds and all intervening uses. The prospectus permits refinancing and repurchases; Q3 financials were not available on November 15. | **Unresolved** | No | Cannot compute: actual proceeds retained, debt repaid, repurchases and stub-period cash are unreported. Gross-retention illustration is +$0.89/ADS, but it is not a bound. |
| **R5** | Assumption | RMB36,222m excess liquidity was expressly an upper-bound judgment, not a verified distributable amount. Legal-entity cash location and remittance restrictions remain incomplete. | **Unresolved** | No | O1/O2/O3/O4 and weighted: **−$3.4643 to $0.00/ADS bound** for the liquidity component; policy requires identified excess assets at amount. |
| **R6** | Assumption | Membership volume and price/mix indices are identities constructed to reproduce predetermined membership revenue, not independent operating-driver forecasts. Re-describe them as bookkeeping decomposition. | **Confirmed** | **Yes — presentation only** | O1/O2/O3/O4 and weighted: **$0.00**; total revenue paths are unchanged. |
| **R7** | Assumption | Working-capital investment at 10% of revenue change is not identified by filed history, which is volatile and changes sign. | **Unresolved** | No | Cannot compute without inventing a sustainable working-capital coefficient unsupported by the filings. |
| **R8** | Assumption | O4’s P2 restriction date is unsupported. The live legal mechanisms establish O4 but not the date, remedy, or recovery path. | **Unresolved** | No | Cannot compute because event timing and remedy severity are jointly unobserved; changing timing alone would create an unsupported path. |

## Workings

| Outcome | Modeled value | Independently reproduced before correction | Corrected recomputed value |
|---|---:|---:|---:|
| O1 | $18.24 | $18.24 | **$18.28** |
| O2 | $14.11 | $14.11 | **$14.13** |
| O3 | $10.62 | $10.62 | **$10.63** |
| O4 | $9.44 | $9.44 | **$9.46** |
| **Probability-weighted** | **$14.14** | **$14.14** | **$14.17** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Ecosystem flywheel | 0.24 | **US$18.28** |
| O2 | Premium defense | 0.50 | **US$14.13** |
| O3 | Traffic displacement | 0.22 | **US$10.63** |
| O4 | Operating restriction | 0.04 | **US$9.46** |
| **Weighted** | Scenario value | **1.00** | **US$14.17** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.24 → 0.24 | $18.24 → **$18.28** |
| R1 | O2 | 0.50 → 0.50 | $14.11 → **$14.13** |
| R1 | O3 | 0.22 → 0.22 | $10.62 → **$10.63** |
| R1 | O4 | 0.04 → 0.04 | $9.44 → **$9.46** |
| R1 | Weighted | 1.00 → 1.00 | $14.14 → **$14.17** |
| R2 | O1–O4 | Unchanged | Central values unchanged; corrected P5-ratio sensitivity disclosed |
| R3 | O1–O4 | Unchanged | Values unchanged; licences reclassified from moat to regulatory prerequisite/risk |
| R6 | O1–O4 | Unchanged | Values unchanged; membership indices re-described as bookkeeping decomposition |