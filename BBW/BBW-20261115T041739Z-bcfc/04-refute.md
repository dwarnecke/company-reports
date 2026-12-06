# Build-A-Bear Workshop, Inc. (NYSE: BBW) — Refute stage

## Findings

The DCF arithmetic survives independent reconstruction. All four outcome values reproduce to the reported cent, the probability total is exactly 1.000000000, and the common 9.56% hurdle is correct. The probability-weighted scenario value remains **$41.25 per share**.

Three corrections are applied, none of which changes valuation:

1. The Research-stage TTM owner-cash bridge omitted disclosed operating-accrual and reinvestment adjustments netting to a **$0.342 million cash release**. Reported TTM owner cash is corrected from **$22.632 million to $22.974 million**; tariff-normalized owner cash rises from **$17.298 million to $17.640 million**.
2. The latest-quarter run-rate comparison removed the unusual SBC credit but replaced it with zero normal SBC expense. Replacing it with the five-year median SBC ratio lowers normalized Q2 pretax margin from **8.92% to an estimated 8.37%**. This was only a comparator, not a valuation input.
3. The model displayed invested capital but not the funding side of the operating balance sheet. Adding owner capital confirms that every period balances and that the omission did not affect cash flow or value.

The most important unsupported assumptions are the Q4 segment-seasonality split, the November 14 opening working-capital balance, the zero excess-assets judgment, and the exclusion of earnings on cash classified as operating. None can be corrected conclusively with evidence available by the valuation date. Their individual sensitivities remain unapplied.

No filing after the November 14, 2026 valuation cutoff was available. The latest company filing was the November 12 Form 8-K announcing the regular $0.23 dividend; it does not alter an outcome mechanism or model input. [SEC, Build-A-Bear November 11 dividend Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1113809/000143774926036316/bbw20261110_8k.htm), retrieved November 14, 2026, 23:12 CST.

All monetary amounts below are USD millions unless stated otherwise.

## Applied corrections

### 1. TTM owner-cash bridge

The original revenue, net-income, D&A, capex and selected working-capital calculations reproduce:

| Line | FY2025 | Current YTD | Prior-year YTD | TTM |
|---|---:|---:|---:|---:|
| Revenue | $529.832 | $240.561 | $252.642 | **$517.751** |
| Net income attributable to common | 52.203 | 27.059 | 27.686 | **51.576** |
| D&A | 14.952 | 8.114 | 7.368 | **15.698** |
| Capex | 25.545 | 15.421 | 6.328 | **34.638** |
| Selected working-capital investment | 4.828 | 8.477 | 3.301 | **10.004** |

The filings also disclose the following cash adjustments that were omitted from the bridge:

| Omitted TTM item | Cash-flow effect |
|---|---:|
| Operating-lease accrual adjustment | $(0.616) |
| Film costs and advances | (0.338) |
| Deferred-tax timing adjustment | 0.887 |
| Doubtful-account allowance adjustment | 0.410 |
| Disposal gain | (0.001) |
| **Net additional cash adjustment** | **$0.342** |

The annual inputs appear in the FY2025 cash-flow statement, including operating leases, film costs, deferred taxes and allowance adjustments. [SEC, FY2025 Form 10-K, consolidated cash-flow statement, p. 46](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm). The interim figures appear in the latest filing’s cash-flow statement. [SEC, Q2 FY2026 Form 10-Q, cash-flow statement, pp. 5–6](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm). Both were rechecked November 14, 2026, 23:12 CST.

Using the required owner-cash convention:

\[
\begin{aligned}
\text{Owner cash}
&=51.576+15.698-34.638-10.004-(-0.342)\\
&=\mathbf{22.974}
\end{aligned}
\]

The corrected bridge is:

| Owner-cash bridge | Reported TTM | Tariff-normalized TTM |
|---|---:|---:|
| Net income | $51.576 | $46.242 |
| Plus D&A | 15.698 | 15.698 |
| Less capex | (34.638) | (34.638) |
| Less selected working-capital investment | (10.004) | (10.004) |
| Other identified reinvestment—net release | **0.342** | **0.342** |
| Net borrowing | — | — |
| **Corrected owner cash** | **$22.974** | **$17.640** |

The tariff normalization still removes $7.0 million pretax at the reported 23.8% first-half tax rate, or $5.334 million after tax. The refund-related interest income remains unadjusted because the company says the increase was driven by refund interest but does not quantify the amount separately. [SEC, Q2 FY2026 Form 10-Q, Note 2 and MD&A, pp. 8 and 21–22](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm), retrieved November 14, 2026, 23:12 CST.

The suspected omission of the $13.2 million tariff receivable is rejected. The company recorded the receivable in Q1 and collected the refund during Q2; the six-month receivables line therefore reflects the net balance change. No separate ending investment remained to deduct. [SEC, Q2 FY2026 Form 10-Q, Note 2, p. 8; cash-flow statement, p. 6](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm).

### 2. Latest-quarter run-rate comparator

The model calculated normalized Q2 pretax as:

\[
11.631-0.552-0.800=10.279
\]

That removes interest income and the unusual $0.8 million SBC credit, but it leaves normal SBC at zero. The five annual filings show SBC/revenue between 0.43% and 0.64%, with a 0.55% median. Applying 0.55% to Q2 revenue gives estimated normal SBC of:

\[
115.291\times0.55\%=0.634
\]

The corrected comparator is therefore:

\[
11.631-0.552-0.800-0.634
=\mathbf{9.645}
\]

or **8.37% of revenue**, rather than 8.92%. This is a judgment based on reported history, not a sourced company adjustment. Q2 reported revenue, pretax income and interest income come from the latest statements. [SEC, Q2 FY2026 Form 10-Q, statement of operations and EBITDA reconciliation, pp. 5 and 22](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm), retrieved November 14, 2026, 23:12 CST.

This lowers the comparison base but does not alter the outcome margins, which are separately stated conditional paths.

### 3. Operating balance sheet

The valuation-date opening balance remains:

\[
13.601+71.686+79.458-5.751=\mathbf{158.994}
\]

representing operating cash, broad operating working capital, estimated net PP&E and net operating-lease position. Funded debt is zero, so \(L=0\%\).

The independent reconstruction added owner capital as the funding-side residual:

\[
\text{Owner capital}=\text{invested capital}-\text{debt}
\]

Each period then satisfies:

\[
\Delta\text{owner capital}
=\text{net income}-\text{owner cash}
=\text{capex}-\text{D\&A}+\Delta WC
\]

| Outcome | P1 invested capital | P1 owner capital | P10 invested capital | P10 owner capital |
|---|---:|---:|---:|---:|
| O1 | $174.006 | $174.006 | $288.214 | $288.214 |
| O2 | 166.571 | 166.571 | 215.313 | 215.313 |
| O3 | 161.470 | 161.470 | 210.309 | 210.309 |
| O4 | 165.737 | 165.737 | 165.352 | 165.352 |

Debt is zero throughout. Every balance sheet and owner-cash bridge balances to less than $0.000001 million. The correction is presentational and produces no valuation change.

## Assumptions tested but not changed

### Reported history

The five-year ratios independently reproduce the ranges used by the model:

| Fiscal year | Pretax margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|
| FY2021 | 12.32% | 2.98% | 1.98% | 4.40% | 0.64% |
| FY2022 | 13.23% | 2.67% | 2.91% | 1.64% | 0.55% |
| FY2023 | 13.64% | 2.81% | 3.76% | (0.90)% | 0.43% |
| FY2024 | 13.53% | 2.98% | 3.89% | 4.11% | 0.44% |
| FY2025 | 12.69% | 2.82% | 4.82% | 0.91% | 0.55% |

The history is sourced from the FY2021–FY2025 annual statements, with the latest comparative classifications used. The latest three annual statement values and FY2025 segment figures appear in the [SEC FY2025 Form 10-K, pp. 44–46 and Note 15, pp. 65–66](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), retrieved November 14, 2026, 23:12 CST.

The model’s D&A, capex and working-capital paths are therefore within, or explicitly fade from, reported history. O2’s terminal pretax margin exceeds the consolidated historical range because that outcome specifically assumes a larger capital-light commercial mix; O4’s margin is below history because it models brand erosion.

### Period 1

| Outcome | P1 revenue | P1 pretax margin | P1 capex | P1 D&A | Tax |
|---|---:|---:|---:|---:|---:|
| O1 Destination revival | $545.779 | 12.14% | $27.289 | $17.000 | 24.0% |
| O2 Partner platform | 520.344 | 11.41% | 20.814 | 17.000 | 24.0% |
| O3 Mature plateau | 506.454 | 10.69% | 20.258 | 17.000 | 24.0% |
| O4 Brand erosion | 485.720 | 2.49% | 25.000 | 17.000 | 24.0% |
| FY2026 guidance | $500–$525 | 10.10%–12.20% adjusted range | ≈$25.000 | ≈$17.000 | ≈24.0% |
| Corrected Q2 annualized comparator | $461.164 | **8.37%** | $34.208 | $16.448 | 24.7% |

The guidance is confirmed by the company’s August 27 release. [SEC, Q2 FY2026 earnings release, “2026 Outlook” and supplemental statements](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029054/ex_1009466.htm), retrieved November 14, 2026, 23:12 CST.

The differences remain justified by the outcome mechanisms and by the period mismatch:

- P1 ends November 14, 2027, so it is not FY2026.
- O1 assumes DTC revival and continued location investment.
- O2 assumes partner-funded growth and therefore lower BBW capex.
- O3 assumes promotional pressure normalizes without renewed acceleration.
- O4 deliberately models severe contribution-margin erosion while initially retaining guided capex.

### Segment seasonality

The model said segment-level Q4 seasonality was unavailable and used 30% for DTC and 20% for third-party revenue. That source statement is wrong: annual segment revenue less the reported first 39 weeks derives Q4 revenue.

| Period | DTC Q4 share | Third-party Q4 share |
|---|---:|---:|
| FY2024 | 30.30% | 30.34% |
| FY2025 | 28.70% | 34.29% |
| Two-year average | **29.50%** | **32.32%** |
| Model | 30.00% | 20.00% |

Annual segment revenue comes from the [SEC FY2025 Form 10-K, statement of operations and Note 15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm). The 39-week figures come from the [SEC Q3 FY2025 Form 10-Q, statement of operations, pp. 5–6](https://www.sec.gov/Archives/edgar/data/1113809/000143774925037492/bbw20251101_10q.htm). Both were rechecked November 14, 2026, 23:12 CST.

Substituting the two-year reported averages changes values by O1 \(-$0.13\), O2 \(-$0.25\), O3 \(-$0.05\), O4 \(+$0.01\), and weighted value \(-$0.11\). This is not applied because current FY2026 Q3 information was unavailable and the effect is immaterial to the outcome decision.

### Opening working capital

The model held August 1 operating working capital constant through November 14. In the preceding year, the same broad measure increased from $63.894 million at August 2 to $67.085 million at November 1, a $3.191 million increase. Applying that movement to the current opening balance raises every outcome by **$0.24 per share**, because it reduces P1 investment relative to the balance already owned at the valuation date.

This remains unapplied: one prior-year quarter does not establish the missing November 2026 balance, especially after the current-year revenue slowdown and unusual tariff activity.

### Excess assets and interest income

The model carries no excess assets because unrestricted cash of $13.601 million was below management’s $20 million “excess cash” threshold in its non-GAAP ROIC calculation. That threshold is not evidence that $20 million is operationally required. Conversely, the Research-stage $10 million minimum was also a judgment rather than a disclosed company requirement. [Build-A-Bear, August 2026 Investor Overview, pp. 26–27](https://ir.buildabear.com/static-files/90ea7a19-ae7f-412d-bc57-07589d81e268), retrieved November 14, 2026, 23:12 CST.

Reinstating $3.601 million of excess cash would add exactly **$0.29 per share** to every outcome. The finding remains unresolved and unapplied.

There is also a downward-bias possibility: if all $13.601 million is operating cash, its recurring earnings should ordinarily remain in net income. The model removes all interest income as though the cash were excess. The filing does not separate ordinary cash yield from the tariff-refund interest, so a supportable value effect cannot be established.

### Competitive advantage and terminal returns

The brand classification survives the challenge. The 2022 company-sponsored survey reported approximately 80% aided awareness, approximately 80% “distinctive” responses and more than 60% planned store visits. Those measures establish current accumulated preference and familiarity, although the evidence is now dated. [Build-A-Bear, 2022 investor presentation, p. 8](https://www.sec.gov/Archives/edgar/data/1113809/000115752322000323/a52593921ex991.htm), retrieved November 14, 2026, 23:12 CST.

The moat remains:

- **Bucket:** brand, trust and reputation.
- **Segment:** whole company.
- **Benefit:** retained/planned demand and the ability to attract customers and partners.
- **Barrier:** accumulated familiarity, memories and a recognizable creation ritual that entrants cannot reproduce immediately.
- **End condition:** sustained awareness or planned-visit decline, safety or service failure, substitution, demand depletion or failure to refresh the experience.
- **Durability:** structural but low confidence.

No separate moat is credited to partner financing, store count, licensing access or historical margins.

The independently recomputed terminal returns are:

| Outcome | Terminal reinvestment rate | \(g/\)reinvestment rate | Balance-sheet RONIC | Hurdle |
|---|---:|---:|---:|---:|
| O1 | 14.51% | 20.68% | 20.07% | 9.56% |
| O2 | 8.09% | 30.89% | 30.14% | 9.56% |
| O3 | 18.46% | 10.84% | 10.62% | 9.56% |
| O4 | 17.27% | 5.79% | 5.73% | 9.56% |

Because funded debt and interest expense are zero, modeled net income equals NOPAT for this return test. O2 remains the most fragile terminal assumption, but the whole-company brand barrier is present in that outcome and its failure is represented by O4. No sourced evidence supports forcing O1–O3 terminal returns down to the hurdle.

### Outcomes and probabilities

The outcome structure remains acceptable:

- O1 is DTC-led destination and assortment revival.
- O2 is third-party/partner-led expansion.
- O3 is replacement of weak mature demand without acceleration.
- O4 is sustained brand and margin erosion.

The mechanisms can coexist at the margin but are mutually exclusive as dominant representative paths. Tariffs, macro conditions, licensing, cyber risk and leadership execution are conditions within the outcomes rather than separate overlapping tails.

A default or restructuring outcome remains unsupported. The latest balance sheet showed no funded debt, $39.5 million of revolver availability and positive owner cash even in modeled O4. [SEC, Q2 FY2026 Form 10-Q, Liquidity and Capital Resources, pp. 23–24](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm), retrieved November 14, 2026, 23:12 CST.

The probability rationales include both supporting and contrary evidence and do not contradict the retained mechanisms. No probability changes are warranted.

## Independent DCF recomputation

Constants used: \(r=5.15\%+4.41\%=9.56\%\); valuation date November 14, 2026; diluted shares 12.330489 million; excess assets $0; \(L=0\%\); tax 24%; schedules in USD millions. The Treasury input is the November 13 nominal 10-year par yield. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13, 2026](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). The ERP is Damodaran’s November 1 trailing-12-month adjusted-payout implied ERP. [NYU Stern, Damodaran Online, “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Both were rechecked November 14, 2026, 23:12 CST.

### Owner-cash schedules

| End date | O1 owner cash | O2 owner cash | O3 owner cash | O4 owner cash |
|---|---:|---:|---:|---:|
| 2027-11-14 | $35.356 | $37.546 | $38.682 | $2.441 |
| 2028-11-14 | 39.246 | 41.794 | 37.346 | 8.015 |
| 2029-11-14 | 42.443 | 44.591 | 37.048 | 9.398 |
| 2030-11-14 | 45.875 | 47.666 | 36.762 | 10.668 |
| 2031-11-14 | 49.557 | 51.057 | 36.489 | 11.831 |
| 2032-11-14 | 54.389 | 53.867 | 35.232 | 9.056 |
| 2033-11-14 | 56.867 | 55.832 | 34.320 | 9.184 |
| 2034-11-14 | 59.448 | 57.711 | 33.384 | 9.308 |
| 2035-11-14 | 62.139 | 59.472 | 32.424 | 9.429 |
| 2036-11-14 | 64.942 | 61.083 | 31.440 | 9.546 |

Each amount independently reproduces:

\[
\text{NI}+\text{D\&A}-\text{capex}-\Delta WC+\text{net borrowing}
\]

with other reinvestment and net borrowing equal to zero.

### Terminal and valuation check

| Outcome | P11 revenue | P11 owner cash | Terminal value at P10 | PV explicit | PV terminal | Equity value | Recomputed/share |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $807.901 | $66.317 | $1,010.924 | $303.954 | $405.694 | $709.647 | **$57.5523** |
| O2 | 621.586 | 61.976 | 877.847 | 307.497 | 352.289 | 659.785 | **53.5084** |
| O3 | 557.045 | 31.269 | 413.616 | 224.660 | 165.988 | 390.648 | **31.6815** |
| O4 | 401.245 | 7.955 | 92.937 | 53.494 | 37.297 | 90.790 | **7.3631** |

The common-equity floor does not bind.

### Rate and fade tests

| Outcome | \(r-100\) bp | Base | \(r+100\) bp | P6–P10 held at P5 ratios |
|---|---:|---:|---:|---:|
| O1 | $68.44 | $57.55 | $49.57 | $59.69 |
| O2 | 62.64 | 53.51 | 46.65 | 58.24 |
| O3 | 36.01 | 31.68 | 28.34 | 35.81 |
| O4 | 8.31 | 7.36 | 6.61 | 6.70 |

The fade sensitivity independently holds P5 segment growth, margins, overhead, D&A, capex and working-capital ratios through P10. Its direction is internally consistent: delaying favorable fade raises O1–O3 and extending O4’s P5 contraction lowers O4.

The reproducible decimal calculations and all annual balance-sheet tests are contained in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/BBW/BBW-20261115T041739Z-bcfc/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The Research TTM bridge omitted lease, film-cost, deferred-tax, allowance and disposal adjustments that net to a $0.342m cash release. Correct owner cash is $22.974m reported and $17.640m tariff-normalized. SEC FY2025 cash-flow statement p. 46 and Q2 FY2026 cash-flow statement p. 6. | Confirmed | Yes | O1 $0.00; O2 $0.00; O3 $0.00; O4 $0.00; weighted $0.00. Baseline was not a DCF input. |
| R2 | Assumption | The Q2 run-rate removed the unusual SBC credit but assumed zero normal SBC. Replacing it with the 0.55% five-year median lowers normalized pretax margin from 8.92% to an estimated 8.37%. | Confirmed | Yes | O1–O4 and weighted $0.00; this changes only the comparison table. |
| R3 | Assumption | The displayed operating balance sheet omitted owner capital and therefore did not visibly balance. Adding owner capital proves that each period balances and that \(\Delta\) owner capital equals NI minus owner cash. | Confirmed | Yes | O1 $0.00; O2 $0.00; O3 $0.00; O4 $0.00; weighted $0.00. |
| R4 | Outside discrepancy | The model said segment Q4 seasonality was unavailable, but annual less 39-week SEC revenue derives two years of Q4 shares: 29.50% DTC and 32.32% third-party averages versus 30% and 20% modeled. Current-year Q3 was unavailable. | Confirmed | No | Estimate: O1 −$0.13; O2 −$0.25; O3 −$0.05; O4 +$0.01; weighted −$0.11. Not applied because immaterial and current-year seasonality is unknown. |
| R5 | Assumption | August operating WC was held through November 14. Prior-year broad OWC increased $3.191m over the comparable quarter, but one year does not establish the missing current balance. | Unresolved | No | Estimate if repeated: O1 +$0.24; O2 +$0.24; O3 +$0.24; O4 +$0.24; weighted +$0.24. |
| R6 | Assumption | The $20m management ROIC threshold is not a disclosed operating-cash minimum; the earlier $10m minimum was also judgmental. Whether $3.601m is excess cannot be established. | Unresolved | No | Exact under the $10m-minimum premise: O1 +$0.29; O2 +$0.29; O3 +$0.29; O4 +$0.29; weighted +$0.29. |
| R7 | Assumption | The model classifies all cash as operating but removes all interest income. Ordinary operating-cash income would be owner cash, but the filing does not separate it from tariff-refund interest. | Partly confirmed | No | Cannot compute: recurring cash yield and refund-interest split are undisclosed. |
| R8 | Assumption | O1–O3 terminal returns exceed \(r\), especially O2 at 30.14%. The objection that no moat supports them is rejected: measured awareness, distinctiveness and planned visits support the existing whole-company brand barrier, although evidence is dated. | Rejected | No | Cannot compute a defensible alternative without selecting an unsupported replacement reinvestment path. |
| R9 | Outside discrepancy | The tariff-refund receivable was suspected to be missing from working capital. The Q2 filing shows it was collected during the quarter and the receivables cash-flow line already captures the net balance change. | Rejected | No | O1 $0.00; O2 $0.00; O3 $0.00; O4 $0.00; weighted $0.00. |
| R10 | Assumption | A separate default/restructuring outcome was tested. Zero funded debt, positive modeled owner cash and $39.5m reported revolver availability provide no evidence supporting it. The four retained mechanisms remain distinct as dominant paths. | Rejected | No | No supported alternative probability or recovery exists from which to compute an effect. |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 Destination revival | $57.55 | **$57.55** |
| O2 Partner platform | 53.51 | **53.51** |
| O3 Mature plateau | 31.68 | **31.68** |
| O4 Brand erosion | 7.36 | **7.36** |
| **Probability-weighted scenario value** | **$41.25** | **$41.25** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Destination revival | 28% | **$57.55** |
| O2 | Partner platform | 24% | **$53.51** |
| O3 | Mature plateau | 36% | **$31.68** |
| O4 | Brand erosion | 12% | **$7.36** |
|  | **Probability-weighted scenario value** | **100%** | **$41.25** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1–O4 | 28% / 24% / 36% / 12% → unchanged | $57.55 / $53.51 / $31.68 / $7.36 → unchanged; corrected baseline only |
| R2 | O1–O4 | 28% / 24% / 36% / 12% → unchanged | $57.55 / $53.51 / $31.68 / $7.36 → unchanged; corrected comparator only |
| R3 | O1–O4 | 28% / 24% / 36% / 12% → unchanged | $57.55 / $53.51 / $31.68 / $7.36 → unchanged; balance-sheet presentation corrected |