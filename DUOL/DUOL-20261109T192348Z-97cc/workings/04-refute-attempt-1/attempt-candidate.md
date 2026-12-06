# Duolingo, Inc. — Refute stage

**Valuation date:** November 9, 2026  
**Security:** Duolingo, Inc. Class A common stock, ticker DUOL, Nasdaq  
**Result:** The corrected probability-weighted scenario value is **$118.07 per share**, versus **$117.29** modeled. Outcome probabilities remain unchanged.

Only one reproduced error changes valuation: the model retained $150 million of required operating cash but omitted the interest earned on it. Two additional errors correct the research baseline, and one corrects presentation; none changes forecast values.

Figures are sourced facts (“SF”), derived amounts (“D”), or judgments (“J”). No market quote, consensus estimate, price target, or reverse DCF entered this review.

## Findings

### 1. Required operating-cash income was omitted — applied

The research stage separately valued $1,331.197 million of excess assets and removed only the interest attributable to that pool. That left required operating cash of $150 million inside the operating balance sheet.

The model nevertheless set pretax income equal to operating income, thereby removing **all** interest income. Duolingo states that interest income is earned on cash, money-market funds, and marketable securities; TTM interest was $47.664 million. [September 2026 Form 10-Q, statement of operations and “Interest Income,” pp. 7 and 30](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm)

Holding the research-stage allocation fixed:

`$47.664m × (1 − $1,331.197m / $1,482.597m) × (1 − 24%) = $3.699192m`

This is annual after-tax income from the non-excess pool. Because operating cash is held constant, the income is valued as a level perpetuity, not at the outcome’s terminal growth rate:

`$3.699192m / 9.27% = $39.904980m`

`$39.904980m / 50.778260m shares = $0.785867/share`

Thus O1–O5 each increase by $0.79 per share; O6 remains zero. Weighted effect:

`$0.785867 × 99.5% = +$0.781938/share`

This correction is exact under the model’s existing $150 million operating-cash and interest-allocation judgments.

### 2. The owner-cash bridge omitted an identified noncurrent operating cash-flow line — applied to the baseline

The research bridge counted six current working-capital lines but omitted “Noncurrent assets and liabilities.” The filed figures were:

- FY2025: negative $4.031 million
- 9M2026: positive $4.722 million
- 9M2025: negative $1.513 million

Therefore:

`−$4.031m + $4.722m − (−$1.513m) = +$2.204m`

The TTM working-capital/other-operating cash release is consequently $78.108 million, not $75.904 million. The line may be classified as noncurrent operating working capital or other operating reinvestment; either treatment produces the same owner-cash total. [2025 Form 10-K, consolidated cash flows, pp. 84–85](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm); [September 2026 Form 10-Q, cash flows, p. 10](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm)

Corrected bridge:

`$145.737m NI + $16.526m D&A − $40.265m capex − (−$78.108m WC investment) − $5.006m acquisition reinvestment = $195.100m`

After the unchanged $32.525 million excess-interest adjustment, TTM owner cash is **$162.575 million**, versus $160.371 million previously.

This does not change DCF values because the forward schedules were not calculated from TTM owner cash. Their working-capital balances and investments were forecast separately.

The comparable corrected historical cash-release ratios are:

| Year | Current operating cash effect | Noncurrent line | Corrected investment | Corrected ratio |
|---|---:|---:|---:|---:|
| 2021 | $25.410m | $0.365m | $(25.775)m | (10.28)% |
| 2022 | 35.546 | (1.006) | (34.540) | (9.35)% |
| 2023 | 35.162 | (0.264) | (34.898) | (6.57)% |
| 2024 | 70.758 | 5.163 | (75.921) | (10.15)% |
| 2025 | 52.997 | (4.031) | (48.966) | (4.72)% |
| TTM | 75.904 | 2.204 | **(78.108)** | **(6.61)%** |

The 2021–2024 lines were rechecked against the [2024](https://www.sec.gov/Archives/edgar/data/1562088/000156208825000042/duol-20241231.htm), [2023](https://www.sec.gov/Archives/edgar/data/1562088/000156208824000050/duol-20231231.htm), [2022](https://www.sec.gov/Archives/edgar/data/1562088/000156208823000052/duol-20221231.htm), and [2021](https://www.sec.gov/Archives/edgar/data/1562088/000156208822000039/duol-20211231.htm) Forms 10-K, consolidated statements of cash flows.

### 3. The one-off inventory omitted the 2026 performance bonus — applied to research disclosure

Q3 operating expenses included an **$11.4 million company-wide performance bonus** tied to achieving at least 25% Q4 DAU growth. Management described it as previously excluded from outlook and said another accrual would occur in Q4. This specific 2026 target bonus should have appeared in the research-stage one-off inventory. [Q3 2026 shareholder letter, pp. 9–10](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm)

At the model’s 24% tax rate, its individual normalization effect is:

`$11.4m × 76% = +$8.664m`

The precise tax effect and whether similar incentive compensation recurs are uncertain. It was already removed from the model’s normalized Q3 run-rate comparison, so correcting the inventory does not change modeled values.

### 4. The purported segment-driver model is circular — confirmed, not applied

The model first forecast consolidated revenue, assigned fixed stream weights, and only afterward calculated subscriber and advertising yield indices needed to reconcile those assigned revenues. The yields are therefore outputs, not independent revenue drivers. See [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/DUOL/DUOL-20261109T192348Z-97cc/workings/03-model-dcf.ps1:177).

The filing discloses revenue by product type and says subscription growth was primarily due to average paid subscribers, but it does not disclose ARPU, payer cohorts, non-language revenue, subject-level engagement, or stream-level margins. [September 2026 Form 10-Q, Note 5 and MD&A, pp. 17 and 32–33](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm)

The defect is confirmed, but its effect cannot be computed without inventing missing volume and pricing inputs. The total-revenue assumptions remain explicit judgments, so no value is changed.

### 5. O4 tests the wrong engagement variable — confirmed, not applied

The partition rule requires two periods of declining **core-language usage** caused by external substitution. The schedule forecasts and tests aggregate engagement instead. Duolingo reports aggregate DAU and does not disclose core-language DAU separately.

O4’s external-AI causal mechanism remains distinct, and the ordered partition remains exhaustive, but the numerical schedule does not demonstrate the specified core-language test. No supported per-share correction or probability change is possible until subject-level engagement is disclosed.

### 6. Terminal margin and RONIC expansion remains weakly evidenced — unresolved, not applied

The reproduced terminal RONICs are 58.85% for O1, 55.31% for O2, 25.97% for O3, 8.38% for O4, and 14.72% for O5. O1 and O2 also reach 31% and 26% GAAP operating margins, versus a 12.36% TTM operating margin.

The brand and proprietary-data barriers exist now:

- Duolingo states that growth is primarily organic and word-of-mouth, evidencing preference and lower dependence on paid acquisition.
- Nearly two billion daily exercises supply proprietary first-party data used in experimentation and personalization.

However, the filing also explicitly identifies low switching costs, low entry barriers, and continuing new entrants. It provides no measured CAC advantage, price premium, or controlled incremental benefit from the data scale. [2025 Form 10-K, Business and Risk Factors](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm)

That evidence does not prove the terminal assumptions wrong, so the original moat classifications and terminal ratios are retained. The already-modeled P5-ratio hold gives the following non-applied effects:

| Outcome | Modeled value | P5 ratios held | Effect estimate |
|---|---:|---:|---:|
| O1 | $167.51 | $136.19 | $(31.32) |
| O2 | 135.98 | 117.22 | (18.76) |
| O3 | 84.86 | 77.70 | (7.15) |
| O4 | 34.06 | 28.56 | (5.50) |
| O5 | 39.10 | 34.62 | (4.49) |

The corresponding weighted effect is an estimated negative $16.95 per share. It is not applied because no primary evidence selects the P5-hold path over the submitted terminal paths.

### 7. O6’s zero recovery is unsupported but not demonstrably wrong — unresolved, not applied

At September 30, Duolingo reported $2.166 billion of assets, $684.566 million of liabilities, $1.482 billion of equity, no funded debt, and substantial liquid assets. No presently disclosed claim approaches the amount required to consume the entire liquid pool. [September 2026 Form 10-Q, balance sheet, pp. 5–6](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm)

Conversely, O6 applies only after bankruptcy, liquidation, coercive restructuring, a going-concern warning, or permanent cessation for lack of funding. The value of claims and common recovery following such an event cannot be inferred from today’s balance sheet.

Zero remains a conservative tail judgment rather than a sourced recovery estimate. There is insufficient evidence to replace it, and its signed effect cannot be computed.

### 8. “Cash tax” is a mislabeled book-tax provision — applied as presentation only

The forecast applies 24% to pretax income to derive net income. That is an income-tax provision assumption, not a cash-tax forecast. In 9M2026, Duolingo recorded $32.702 million of tax expense, including $23.727 million of deferred tax, while cash taxes paid were only $3.552 million. [September 2026 Form 10-Q, cash flows and Note 8, pp. 10–11 and 19](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm)

Because the required owner-cash policy starts from normalized net income and does not add deferred taxes, the calculation is retained and the row should be relabeled **income-tax expense**. There is no valuation effect.

## Source and rate verification

All sources were retrieved November 9, 2026, approximately 14:10–14:38 CST.

| Source | Precise locator and use |
|---|---|
| Duolingo, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm) | Items 1, 1A, 7, 8; statements of operations and cash flows; brand, data, switching-cost, interest, tax, SBC, and noncurrent operating-cash evidence |
| Duolingo, [September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm) | Cover; pp. 5–11; Notes 3, 5, 8; MD&A pp. 29–36; balance sheet, TTM inputs, interest, tax, working capital, fair value, and shares |
| Duolingo, [Q3 2026 shareholder letter](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm) | pp. 9–11; performance bonus, Q4/FY2026 guidance, repurchases, and diluted securities |
| Duolingo, [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000156208825000042/duol-20241231.htm) | Statements of operations and cash flows; 2022–2024 history |
| Duolingo, [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000156208824000050/duol-20231231.htm) | Statements of operations and cash flows; 2021–2023 history |
| Duolingo, [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000156208823000052/duol-20221231.htm) | Statements of operations and cash flows; 2020–2022 history |
| Duolingo, [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000156208822000039/duol-20211231.htm) | Statements of operations and cash flows; 2020–2021 history |
| U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | November 6, 2026 row, nominal 10-year par yield: 4.86% |
| Aswath Damodaran, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | November 1, 2026 update, trailing-12-month adjusted-payout implied ERP: 4.41% |

No later company financial filing available by the valuation date contradicted an outcome or probability.

## Independent recomputation

### Constants

`r = 4.8600% Treasury + 4.4100% ERP = 9.2700%`

The sum was recomputed without intermediate rounding. Other unchanged inputs are:

- Diluted shares: 50.778260 million
- Excess assets: $1,331.197 million
- Required operating cash: $150.000 million
- Funded debt and net borrowing: zero
- `L`: 0%
- Tax provision assumption: 24%
- Units: USD millions except shares, ratios, indices, and per-share values

The Treasury and ERP dates and values were confirmed against the official sources above.

### TTM baseline

| Line | FY2025 | 9M2026 | 9M2025 | Corrected TTM |
|---|---:|---:|---:|---:|
| Revenue | $1,037.589 | $899.428 | $754.721 | **$1,182.296** |
| Net income | 414.065 | 103.783 | 372.111 | **145.737** |
| D&A | 14.391 | 12.718 | 10.583 | **16.526** |
| Capex | 27.399 | 26.719 | 13.853 | **40.265** |
| Current WC cash effect | 52.997 | 62.040 | 39.133 | **75.904** |
| Noncurrent asset/liability cash effect | (4.031) | 4.722 | (1.513) | **2.204** |
| Total WC/other operating investment |  |  |  | **$(78.108)** |
| Other reinvestment: acquisition | — | 5.006 | — | **5.006** |
| Net borrowing | — | — | — | **—** |
| Owner cash before excess-interest adjustment |  |  |  | **$195.100** |
| Excess-asset interest adjustment |  |  |  | **(32.525)** |
| Owner cash after excess-interest adjustment |  |  |  | **$162.575** |

Revenue, net income, D&A, capex, SBC, and the six current working-capital figures all reproduced the earlier results. The noncurrent line is the correction.

### DCF arithmetic

The independent script re-entered revenue growth, operating margin, D&A, capex, working-capital, tax, terminal-growth, timing, share-count, and excess-asset inputs without importing the model script.

| Outcome | Explicit owner-cash PV | P10 owner cash | Terminal owner cash | Terminal value | Terminal PV | Mechanical per share | Corrected per share |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $2,476.471 | $695.494 | $714.844 | $11,401.023 | $4,698.231 | $167.510640 | **$168.296508** |
| O2 | 2,014.428 | 526.949 | 541.567 | 8,637.429 | 3,559.386 | 135.983601 | **136.769468** |
| O3 | 1,218.937 | 274.063 | 288.934 | 4,267.856 | 1,758.735 | 84.856572 | **85.642440** |
| O4 | 101.280 | 31.755 | 56.028 | 721.085 | 297.151 | 34.062369 | **34.848236** |
| O5 | 197.105 | 82.520 | 80.674 | 1,109.684 | 457.288 | 39.103164 | **39.889031** |
| O6 | — | — | — | — | — | 0.000000 | **0.000000** |

The reproduced period-10 discount factor is **2.426662790** for every outcome. The uncorrected calculations match the submitted model to rounding; the only applied DCF correction is the $39.904980 million operating-cash-income value.

### Period-one checks

The latest-quarter annualized comparators are $1,236.028 million revenue, approximately 12.39% normalized operating margin, $56.416 million capex, and $17.120 million D&A. Q4 guidance is $322 million revenue and FY2026 guidance is $1,221 million. [Q3 shareholder letter, pp. 9–10](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm)

| ID | P1 revenue | Versus run rate | P1 operating margin | Versus run rate | P1 capex deviation | P1 D&A deviation |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $1,417.518 | +14.68% | 14.0% | +12.96% | (4.52)% | +15.92% |
| O2 | 1,386.107 | +12.14% | 13.5% | +8.93% | (11.55)% | +13.35% |
| O3 | 1,333.754 | +7.91% | 12.5% | +0.86% | (19.62)% | +9.07% |
| O4 | 1,312.813 | +6.21% | 13.5% | +8.93% | (18.55)% | +7.36% |
| O5 | 1,281.402 | +3.67% | 12.0% | (3.17)% | (18.23)% | +4.79% |

The P1 revenue timing formula reproduced exactly:

`$322m × 52/92 + outcome FY2027 revenue × 313/365`

The model’s explanations for the greater-than-10% deviations are internally consistent: O1/O2 require their respective successful mechanisms, elevated D&A follows assumed capex, and lower O2–O5 capex follows normalization of Q3 office spending. These remain judgments, not calculation errors.

### Balance sheet, financing, and totals

For every outcome and period:

`change in invested capital = capex − D&A + working-capital investment`

The maximum reproduced difference was zero at twelve decimal places. Revenue less cost of revenue equals gross profit, functional expenses plus operating income equal gross profit, and every owner-cash bridge adds exactly.

There is no funded debt, net borrowing, interest expense, refinancing, acquisition forecast, or share-count change. SBC remains expensed and is never added back.

The $1.4 million SAFE is included in the filing’s $1,482.597 million fair-value table, so subtracting it before calculating liquid excess assets was correct rather than a double subtraction. [September 2026 Form 10-Q, Note 3, pp. 14–15](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm)

The known post-quarter repurchase difference—$82.0 million through October 30 versus $76.455 million paid through September—creates an approximately $0.11-per-share downward cash movement before unknown operating generation. The model disclosed this timing uncertainty, so no new correction is applied.

## Outcome and moat challenge

The ordered partition remains mutually exclusive and exhaustive:

- O6 overrides every operating path.
- O5 and O4 are separated by company-specific versus external causation.
- O1 precedes O2, so O1’s simultaneous satisfaction of the language-compounding thresholds creates no overlap.
- O3 remains the explicit solvent residual.

The submitted schedules reproduce:

- O1 platform trigger at P6.
- O2 P1–P5 and P6–P10 booking blocks.
- O3 failure of all higher tests.
- O4 and O5 two-period impairment triggers at P3, subject to R5’s missing core-language variable.
- Probability total of exactly 1.000000000.

No outcome or probability changes. The rationales contain supporting and contrary evidence, and the residual outcome covers temporary macro, regulatory, disclosure, and ordinary-maturation futures.

No moat is reclassified:

- Low switching costs correctly prevent a switching-cost moat.
- Organic acquisition and accumulated recognition support the brand/preference classification.
- The existing first-party interaction history supports a proprietary-data barrier, though the incremental benefit is unquantified.
- DET institutional standing remains a narrow advantage and does not support consolidated terminal returns.
- Negative working capital, installed users, growth, rankings, AI features, liquidity, and partner access remain correctly classified as non-moats.

The principal remaining valuation risk is therefore not a reproduced formula error but the unverified magnitude and duration of terminal brand/data benefits.

## Reproducibility and limitations

The independent decimal-arithmetic script is [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/DUOL/DUOL-20261109T192348Z-97cc/workings/04-refute-audit.ps1:1), SHA-256 `72A939CB2F35B16FAB3C075453493E87AB98438065D62FF17742B728BBEFEB1A`. Its captured output is [04-refute-results.txt](C:/Users/Dylan/projects/company-reports/DUOL/DUOL-20261109T192348Z-97cc/workings/04-refute-results.txt:1), SHA-256 `7ABA886690C9D9F4BBA17D5C28AB77E2277979BC9771BA04281969CB9D3F47FE`.

The arithmetic smoke test was `10 / 4 = 2.5`; discount factors use repeated decimal multiplication.

Material limitations remain:

- The $150 million operating-cash reserve and interest allocation are judgments.
- The filing aggregates noncurrent operating asset/liability cash flows, so their precise composition is unavailable.
- ARPU, subscriber cohorts, subject-level engagement, non-language revenue, and stream-level invested capital are undisclosed.
- Terminal margin and RONIC paths remain assumption-sensitive.
- O6 recovery cannot be established from current claims or asset values.
- Post-September 30 operating cash generation is unavailable.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The DCF retained $150m of required operating cash but set pretax income equal to operating income, omitting the interest on that cash. Duolingo’s September 2026 Form 10-Q, pp. 7 and 30, states that interest income is earned on cash and investments. TTM residual after the existing excess-asset allocation is $3.699192m after tax; recommend adding its $39.904980m level-perpetuity value. | Confirmed | Yes | O1 +$0.79; O2 +$0.79; O3 +$0.79; O4 +$0.79; O5 +$0.79; O6 $0.00; weighted +$0.78. Exact under stated allocation |
| R2 | Calculation error | The research owner-cash bridge omitted the filed “Noncurrent assets and liabilities” cash-flow line: FY2025 $(4.031)m + 9M2026 $4.722m − 9M2025 $(1.513)m = $2.204m cash source. Recommend correcting TTM WC/other operating investment to $(78.108)m, owner cash to $195.100m, and excess-adjusted owner cash to $162.575m. | Confirmed | Yes | $0.00 for O1–O6 and weighted value; forward DCF did not use TTM owner cash mechanically |
| R3 | Outside discrepancy | The research one-off inventory omitted the $11.4m 2026 company-wide DAU performance bonus disclosed in Duolingo’s Q3 shareholder letter, pp. 9–10. Recommend adding it to the one-off inventory; its individual 24%-tax normalization is +$8.664m. | Confirmed | Yes | $0.00 for O1–O6 and weighted value; already excluded from the model’s normalized Q3 comparator |
| R4 | Assumption | The segment “drivers” are circular: total revenue is forecast first, streams receive fixed weights, and yield indices are back-solved afterward. The September 2026 Form 10-Q discloses no ARPU or subject revenue. Recommend rebuilding bottom-up when those data become available. | Confirmed | No | Cannot compute: independent volume, price, and subject-level inputs are undisclosed |
| R5 | Assumption | O4’s partition rule requires declining core-language usage, but the schedule tests aggregate engagement. Duolingo does not disclose core-language DAU separately. Recommend adding that variable when disclosed or explicitly labeling it an unobservable outcome condition. | Confirmed | No | Cannot compute: the missing variable prevents a supported schedule or probability adjustment |
| R6 | Assumption | O1/O2 terminal RONIC of 58.85%/55.31% and terminal margins of 31%/26% rely on brand/data benefits whose direction is evidenced but magnitude is not; the 2025 10-K also discloses low switching costs and low entry barriers. Recommend retaining as judgments, with the P5-ratio hold as the identified sensitivity. | Unresolved | No | Estimates: O1 $(31.32); O2 $(18.76); O3 $(7.15); O4 $(5.50); O5 $(4.49); O6 n/a; weighted $(16.95). Not applied |
| R7 | Assumption | O6 assumes zero common recovery although current assets substantially exceed liabilities and no disclosed claim consumes the liquid pool. Insolvency-path claims and realizable asset values are nevertheless unknown. Recommend retaining zero only as a conservative judgment, not a sourced recovery. | Unresolved | No | Cannot compute from current filings |
| R8 | Outside discrepancy | Forecast rows labeled “Cash tax” are actually a 24% book income-tax provision used to derive net income. The September 2026 Form 10-Q reports $32.702m tax expense, $23.727m deferred tax, and only $3.552m cash taxes paid for 9M2026. Recommend relabeling the row “Income-tax expense.” | Confirmed | Yes | $0.00 for O1–O6 and weighted value; presentation only |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Learning platform | $167.51 | **$168.30** |
| O2 Language compounder | 135.98 | **136.77** |
| O3 Mature utility | 84.86 | **85.64** |
| O4 AI substitution | 34.06 | **34.85** |
| O5 Trust fracture | 39.10 | **39.89** |
| O6 Solvency loss | 0.00 | **0.00** |
| **Probability-weighted** | **$117.29** | **$118.07** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Learning platform | 23.0% | **$168.30** |
| O2 | Language compounder | 39.0% | **$136.77** |
| O3 | Mature utility | 25.0% | **$85.64** |
| O4 | AI substitution | 7.5% | **$34.85** |
| O5 | Trust fracture | 5.0% | **$39.89** |
| O6 | Solvency loss | 0.5% | **$0.00** |
| **Probability-weighted scenario value** |  | **100.0%** | **$118.07** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 23.0% → 23.0% | $167.51 → **$168.30** |
| R1 | O2 | 39.0% → 39.0% | $135.98 → **$136.77** |
| R1 | O3 | 25.0% → 25.0% | $84.86 → **$85.64** |
| R1 | O4 | 7.5% → 7.5% | $34.06 → **$34.85** |
| R1 | O5 | 5.0% → 5.0% | $39.10 → **$39.89** |
| R1 | O6 | 0.5% → 0.5% | $0.00 → **$0.00** |
| R2 | O1–O6 | Unchanged | Unchanged; TTM baseline corrected |
| R3 | O1–O6 | Unchanged | Unchanged; one-off inventory corrected |
| R8 | O1–O6 | Unchanged | Unchanged; tax row relabeled |