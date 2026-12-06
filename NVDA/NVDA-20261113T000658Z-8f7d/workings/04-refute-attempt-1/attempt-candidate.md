# NVIDIA Corporation — Refute stage

The audit found no arithmetic, discounting, debt, share-count, excess-asset or balance-sheet error in the completed DCF. It found one material unsupported assumption: operating working capital was faded below every comparable filed year without evidence of a structural change. Correcting that assumption reduces the probability-weighted scenario value from **$169.38 to $168.02 per share**, a **$1.36** decrease.

A second finding corrects the characterization of management’s FY2028 growth statement but does not change values or probabilities. The five outcomes remain mutually exclusive under the Weigh stage’s priority hierarchy, and their probabilities remain unchanged.

**Labels:** SF = sourced fact; D = derived amount; J = judgment. Monetary schedules are USD billions unless stated otherwise.

## Findings

### R1 — Working-capital fade lacks evidentiary support

The model starts with operating net working capital equal to 18.49% of TTM revenue but fades it to 7% in O1 and 8% in O2–O5. The cited filing evidence supports the starting balance, not the fade.

Using the model’s own definition—accounts receivable plus inventory plus current prepaids, less accounts payable and accrued current liabilities—the filed history is:

| Fiscal year | Operating NWC, $bn D | Revenue, $bn SF | NWC/revenue D |
|---|---:|---:|---:|
| FY2022 | 3.286 | 26.914 | 12.21% |
| FY2023 | 4.464 | 26.974 | 16.55% |
| FY2024 | 8.980 | 60.922 | 14.74% |
| FY2025 | 18.869 | 130.497 | 14.46% |
| FY2026 | 31.885 | 215.938 | 14.77% |
| July 2026 / TTM revenue | 56.024 | 302.970 | 18.49% |

The original terminal assumptions are below the five-year minimum despite expanding customer terms, inventory, prepaid capacity and supplier commitments. Research had also cautioned that the TTM working-capital investment—$40.745 billion, or 13.45% of revenue—should not be normalized downward without examining receivables, inventory and advances.

Correction: as a conservative J, each forecast-period NWC/revenue assumption below the filed five-year minimum is replaced with **12.2092591%**. Every other outcome driver is unchanged. This is not a claim that 12.21% is the uniquely correct future ratio; it removes an unsupported efficiency gain by using the lowest demonstrated full-year ratio.

| Outcome | Original terminal NWC/revenue | Corrected floor | Original value | Corrected value | Effect |
|---|---:|---:|---:|---:|---:|
| O1 | 7.0% | 12.2093% | $354.74 | **$351.92** | **-$2.82** |
| O2 | 8.0% | 12.2093% | 156.15 | **155.04** | **-1.11** |
| O3 | 8.0% | 12.2093% | 56.41 | **55.82** | **-0.59** |
| O4 | 8.0% | 12.2093% | 10.92 | **10.58** | **-0.35** |
| O5 | 8.0% | 12.2093% | 37.96 | **37.54** | **-0.42** |
| Probability-weighted | — | — | $169.38 | **$168.02** | **-$1.36** |

Sources: NVIDIA’s consolidated balance sheets and statements of income in its [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), pp. 52–53; [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581025000023/nvda-20250126.htm), pp. 53–54; [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581024000029/nvda-20240128.htm), pp. 51–52; [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581023000017/nvda-20230129.htm), pp. 55–56; and [July 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), balance sheet p. 5 and cash flows p. 8. Retrieved November 12, 2026, 19:37 CST.

### R2 — The “Period-1 management target” was not a management target

Management said preliminary **full-FY2028 revenue** could grow approximately 70%. It did not give quarterly phasing or a November-to-November Period-1 revenue target. The model’s $615.542 billion comparator additionally depended on:

- estimated FY2027 revenue of $402.836 billion;
- an unsourced $117 billion Q4 FY2027 assumption;
- assumed FY2028 quarterly revenue of $150 billion, $165 billion and $180 billion; and
- a back-solved fourth quarter.

Consequently, the statement that O1 was only 0.7% above a “management-target proxy” understated its departure from observable guidance. O1’s $620 billion is actually 43.5% above annualized Q3 guidance and 61.1% above the latest-quarter revenue run rate.

Correction: the $615.542 billion amount is reclassified as a **model-generated illustration of the full-year statement**, not a period-specific management target or contract. No value changes because the outcome revenue paths were separately disclosed judgments, and the full-year statement remains relevant evidence for O1’s causal mechanism.

Source: NVIDIA, [corrected Q2 FY2027 earnings-call transcript](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf), prepared remarks discussing preliminary FY2028 revenue growth and FY2028 gross margin, pp. 6–13. Retrieved November 12, 2026, 19:37 CST.

### R3 — Cash between the latest balance sheet and valuation date remains unresolved

The latest filed balance sheet is dated July 26, 2026, while the valuation date is November 12, 2026. The model rolled operating invested capital forward through estimated Q3 and 18/98 of Q4 but did not add residual cash to excess assets, explicitly because repurchases, dividends and strategic investments during the unreported interval could not be established.

Using the model’s own bridge assumptions produces:

| Bridge item | Amount, $bn D/J |
|---|---:|
| Revenue | 129.490 |
| Estimated net income | 69.988 |
| Net operating investment | 19.164 |
| Net borrowing | 5.533 |
| Provisional owner cash | **56.356** |
| Per share if entirely retained | **$2.33** |

This is not applied. Q3 was unreported at the valuation date, and known dividends, possible repurchases and strategic transactions mean the amount remaining as November 12 excess cash cannot be established. The original omission is conservative but disclosed; $2.33 is only a conditional estimate if all provisional owner cash were retained.

Sources: NVIDIA [July 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), balance sheet p. 5, cash flows p. 8 and MD&A pp. 31–32; NVIDIA, [“NVIDIA Announces Financial Results for Second Quarter Fiscal 2027”](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Second-Quarter-Fiscal-2027/), “Outlook” and dividend sections. Retrieved November 12, 2026, 19:37 CST.

### R4 — Other reinvestment is material but cannot be independently pinned down

The outcomes deduct 3%–8% of revenue for ecosystem investments, licences, acquisitions, cloud commitments and guarantee support. The filings establish the need to model these uses: the TTM bridge included $15.944 billion of Groq licence cash and $1.156 billion of acquisition cash, and the July filing disclosed substantial supply, cloud and guarantee commitments.

The evidence does not establish that 3%–8% is the correct annual cash schedule, however. Contractual maximums are not expected cash payments, and investments or acquisitions may create separately valuable assets. A zero-reinvestment alternative would also be unsupported. The finding therefore remains unresolved and unapplied; a signed valuation effect cannot be computed without inventing a replacement timing and recovery schedule.

Source: NVIDIA [July 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), Note 10 and MD&A, “Material Cash Requirements and Other Obligations,” pp. 20–22 and 37–39. Retrieved November 12, 2026, 19:37 CST.

### R5 — Outcome-overlap objection rejected

O4 Capital Unwind and O5 Succession Breakdown could appear to share weak revenue and margins, but the Weigh stage defined a priority hierarchy:

- O5 applies only when demand and funding remain serviceable and succession disruption is the primary mechanism.
- Funding or monetization failure goes to O4.
- Customer migration to custom silicon goes to O3.
- Platform expansion goes to O1.
- The remainder goes to O2.

That hierarchy assigns a single primary causal mechanism and prevents overlapping tails. A separate default or liquidation outcome is not supported by the latest balance sheet, debt schedule or operating evidence: O4 is an operating impairment with owner-funded shortfalls, not a restructuring event. No outcome or probability change is warranted.

### R6 — CUDA moat and terminal-return objection rejected

The current evidence supports CUDA workflow compatibility and its complementary application ecosystem as a present whole-company switching-cost barrier:

- NVIDIA reported more than 7.5 million developers and over 6,000 applications built on CUDA.
- Porting, validation, retraining and operating-risk costs provide the barrier; developer and application counts alone are not treated as the cause.
- Both reportable segments use the common architecture and software ecosystem, supporting whole-company rather than single-segment placement.
- The end condition remains erosion through alternative software stacks, custom silicon, customer porting or technology change.

Only O1 and O2 assume terminal incremental returns above the 9.51% hurdle. After the working-capital correction, their balance-sheet NOPAT returns on new capital are 23.62% and 20.24%; O3–O5 remain below the hurdle. Those excess returns therefore still require, and are conditional on, the CUDA barrier persisting in O1 and O2. No value relies on expired patents or merely on market share.

| Outcome | Corrected terminal NOPAT return on new capital | Compared with `r` |
|---|---:|---|
| O1 | 23.62% | Above |
| O2 | 20.24% | Above |
| O3 | 8.02% | Below |
| O4 | 5.17% | Below |
| O5 | 8.57% | Below |

Source: NVIDIA [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), Business, pp. 4–9, including reportable segments, CUDA developer/application disclosures, competition and patent-expiry discussion. Retrieved November 12, 2026, 19:37 CST.

### R7 — Excess-asset double-exclusion objection rejected

The July balance sheet and Note 5 distinguish:

- $42.783 billion of current marketable equity securities;
- $36.900 billion of those current securities under short-term lockups;
- $5.883 billion unrestricted current equity, derived; and
- a separate $4.957 billion long-term locked amount in Other assets.

Thus the original excess assets are internally consistent:

`$56.586bn cash and debt securities − $10.000bn operating cash + $5.883bn unrestricted equity = $52.469bn`.

The $4.957 billion is not part of the $42.783 billion current balance, so it was not subtracted twice. No correction is made.

Source: NVIDIA [July 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), balance sheet p. 5 and Note 5, “Marketable and Non-Marketable Equity Securities,” p. 12. Retrieved November 12, 2026, 19:37 CST.

## Recomputations and corrections

### Constants

The security remains NVIDIA Corporation common stock, ticker NVDA, listed on the Nasdaq Global Select Market. The valuation date remains **November 12, 2026**, read from the shell.

- Treasury 10-year par yield: **5.10% SF**, November 12, 2026, [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 12 row, 10-year column.
- Implied U.S. ERP: **4.41% SF**, November 1, 2026, trailing-12-month adjusted payout, [Damodaran Online, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).
- Common equity hurdle: `0.0510 + 0.0441 = 0.0951`, or **9.51% D**.
- Diluted shares: **24.195 billion**; unchanged.
- Excess assets: **$52.469 billion**; unchanged.
- Debt principal: **$33.500 billion SF**.
- Operating invested capital: **$116.043 billion D**.
- Financing share: `$33.500bn / $116.043bn = 28.86860905% D`; unchanged.
- Rebuilt debt effective rate: **4.41022388% D**, agreeing with the model’s 4.4102%.

Treasury and Damodaran sources retrieved November 12, 2026, 19:37 CST. Debt and shares come from NVIDIA’s [July 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), cover, Note 3 and Note 9, pp. 10 and 17–18, retrieved at the same time.

### TTM baseline

Amounts below are USD millions. Every line was independently rebuilt as latest fiscal year plus current YTD less prior-year YTD.

| Line | FY2026 | Current H1 FY2027 | Prior H1 FY2026 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 215,938 | 177,837 | (90,805) | **302,970** |
| Net income attributable to common | 120,067 | 118,010 | (45,197) | **192,880** |
| D&A | 2,843 | 2,124 | (1,280) | **3,687** |
| Capex | 6,042 | 4,434 | (3,122) | **7,354** |
| Working-capital investment | 15,949 | 27,164 | (2,368) | **40,745** |

The owner-cash bridge also recomputes:

| Owner-cash line | USDm |
|---|---:|
| Net income attributable to common | 192,880 |
| Plus D&A | 3,687 |
| Less capex | (7,354) |
| Less working-capital investment | (40,745) |
| Less Groq licence cash | (15,944) |
| Less acquisition cash | (1,156) |
| Plus net borrowing | 24,896 |
| **Reported owner cash** | **156,264** |

Removing the $30.552 billion TTM equity-security gain and adding back $0.733 billion of acquisition costs, both at the model’s 17% tax J, produces **$131.514 billion normalized owner cash D/J**, or **43.41% of revenue**. This agrees with the prior analysis.

Sources: NVIDIA [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), consolidated statements and Notes 5 and 21; [July 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), statements of income and cash flows pp. 6–8 and Note 5 p. 12. Retrieved November 12, 2026, 19:37 CST.

### Period-1 tests

Common observable comparators are:

- Q3 guidance annualized: **$432.000 billion revenue**, **65.48% operating margin D**, and **17% tax midpoint**.
- Latest Q2 annualized, excluding the identified acquisition expense: **$384.884 billion revenue**, **66.47% operating margin**, **$10.708 billion capex**, **$4.508 billion D&A**, and **16.5% tax**.
- NVIDIA did not guide capex or D&A.

| Outcome | P1 revenue | Versus guidance | Versus run rate | Operating margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $620bn | +43.5% | +61.1% | 61% | $21.700bn | $8.060bn | 17% |
| O2 | 550 | +27.3% | +42.9% | 58% | 17.600 | 7.150 | 17% |
| O3 | 500 | +15.7% | +29.9% | 50% | 17.500 | 7.000 | 17% |
| O4 | 430 | -0.5% | +11.7% | 30% | 12.900 | 6.450 | 17% |
| O5 | 455 | +5.3% | +18.2% | 38% | 18.200 | 6.825 | 17% |

The numerical deviations were disclosed and align with the mechanisms assigned to the outcomes: platform acceleration in O1, partial capture in O2, later migration in O3, capital impairment after the guided period in O4 and succession disruption in O5. Evidence does not identify a transcription or arithmetic error in those representative paths. R2 nevertheless removes the inaccurate implication that a period-specific management target independently corroborated them.

Source: NVIDIA [Q2 FY2027 earnings release](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Second-Quarter-Fiscal-2027/), “Outlook”; [corrected earnings-call transcript](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf), pp. 6–13; and [July 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), statements and MD&A. Retrieved November 12, 2026, 19:37 CST.

### DCF and balance-sheet checks

The independent calculation did not read modeled outputs as inputs. It reconstructed segment revenue from the stated growth drivers, income through net income attributable to common, owner cash, debt, operating invested capital, discount factors and terminal value.

The following all passed:

- Compute & Networking plus Graphics equals total revenue in every period.
- Owner cash equals net income plus D&A less capex, working-capital investment and other reinvestment, plus net borrowing.
- Net borrowing equals `L × net investment`, subject to the zero-debt floor.
- Opening invested capital plus net investment equals closing invested capital in every period; maximum balancing error was exactly zero.
- SBC remains expensed and was never added back.
- Interest is charged to opening debt.
- The probability total is exactly **1.00**.
- Discount factors use only `r = 9.51%`.
- Each terminal value starts from Period 10 and carries terminal investment and borrowing.
- No equity floor binds in the modeled cases.

The required pre-fade test holds Period-5 financial ratios through Period 10 and the terminal while retaining the revenue paths:

| Outcome | Independently recomputed original value | Original pre-fade value | Corrected value | Corrected pre-fade value |
|---|---:|---:|---:|---:|
| O1 | $354.7448 | $379.8068 | **$351.9213** | $379.0880 |
| O2 | 156.1521 | 167.9453 | **155.0414** | 167.8823 |
| O3 | 56.4120 | 62.2922 | **55.8228** | 62.2582 |
| O4 | 10.9243 | -1.5253 unfloored; $0 floored | **10.5793** | -1.8136 unfloored; $0 floored |
| O5 | 37.9612 | 28.7244 | **37.5447** | 28.7005 |

The calculation is reproducible in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261113T000658Z-8f7d/workings/04-refute-recompute.ps1) with results in [04-refute-recompute-output.txt](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261113T000658Z-8f7d/workings/04-refute-recompute-output.txt). Script SHA-256: `7B9EF7A6A2F60B8E7C6EC8B36D77534264FE3B206F7A093F102A1A16B745E3AB`; output SHA-256: `DD0E79C8394BAADB09228B8391BB4C4BF1FD12C8F0F7C46CE6B33BF741EBFF42`. Decimal arithmetic sanity test: `7 / 2 = 3.5`. Executed November 12, 2026, 19:39 CST.

The November 12 [Form 8-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000082/nvda-20261111.htm), Item 5.02, concerning Jensen Huang’s resignation and the interim leadership transition, was already incorporated into O5. No later filing existed as of the valuation-date retrieval.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | NWC/revenue fades to 7%–8%, below the consistently defined FY2022–FY2026 range of 12.21%–16.55% and July 2026’s 18.49%, without a sourced efficiency mechanism. Replace forecast ratios below the five-year minimum with 12.2093%; retain all other drivers. | Confirmed | Yes | Estimate: O1 -$2.82; O2 -$1.11; O3 -$0.59; O4 -$0.35; O5 -$0.42; weighted -$1.36. |
| R2 | Outside discrepancy | Management’s approximately 70% statement concerns full FY2028 revenue, not the model’s November-to-November Period 1. The $615.542bn comparator also embeds unsourced quarterly phasing. Relabel it as a model illustration, not a target or contract. | Confirmed | Yes | O1–O5 and weighted: $0.00; disclosure correction only. |
| R3 | Assumption | The July-to-November operating bridge omits residual cash from excess assets because Q3 cash generation, repurchases and strategic uses were unreported. The model’s assumptions imply $56.356bn, or +$2.33/share, if entirely retained, but the valuation-date amount cannot be established. | Unresolved | No | Conditional estimate: O1–O5 and weighted +$2.33 if fully retained; actual effect cannot be established. |
| R4 | Assumption | Other reinvestment of 3%–8% of revenue represents real licences, acquisitions, ecosystem and guarantee exposure, but filings do not determine its annual timing or recovery. No evidence-based replacement schedule is available. | Unresolved | No | Cannot be computed without inventing a replacement cash and recovery schedule. |
| R5 | Assumption | Potential overlap among migration, capital-unwind and succession outcomes is removed by the stated primary-cause hierarchy. Latest balance-sheet and debt evidence does not support adding a separate default/liquidation outcome. Retain outcomes and probabilities. | Rejected | No | O1–O5 and weighted: $0.00. |
| R6 | Assumption | CUDA workflow compatibility is an installed switching-cost barrier spanning both reported segments; only O1/O2 carry above-hurdle terminal returns, while their end conditions include rival stacks, porting and custom silicon. No moat reclassification is supported. | Rejected | No | O1–O5 and weighted: $0.00. |
| R7 | Calculation error | Tested whether $4.957bn of long-term locked equity had been subtracted twice. Note 5 shows it separately from $42.783bn of current marketable equity, leaving the original $5.883bn unrestricted current amount and $52.469bn excess assets correct. | Rejected | No | O1–O5 and weighted: $0.00. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $354.7448 | $354.74480379 |
| O2 | 156.1521 | 156.15213612 |
| O3 | 56.4120 | 56.41204341 |
| O4 | 10.9243 | 10.92425499 |
| O5 | 37.9612 | 37.96122659 |
| Probability-weighted | $169.3829 | $169.38292908 |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Expansion | 28% | **$351.92** |
| O2 | Merchant Leadership | 35% | **$155.04** |
| O3 | Custom Migration | 22% | **$55.82** |
| O4 | Capital Unwind | 10% | **$10.58** |
| O5 | Succession Breakdown | 5% | **$37.54** |
| **Weighted scenario value** |  | **100%** | **$168.02** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 28% → 28% | $354.74 → **$351.92** |
| R1 | O2 | 35% → 35% | $156.15 → **$155.04** |
| R1 | O3 | 22% → 22% | $56.41 → **$55.82** |
| R1 | O4 | 10% → 10% | $10.92 → **$10.58** |
| R1 | O5 | 5% → 5% | $37.96 → **$37.54** |
| R1 | Weighted | 100% → 100% | $169.38 → **$168.02** |
| R2 | O1–O5 | Unchanged | Unchanged; target characterization corrected |
| R2 | Weighted | 100% → 100% | $168.02 → **$168.02** |