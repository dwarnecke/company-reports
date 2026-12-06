# Bath & Body Works, Inc. — Refute stage

**Security and date:** Bath & Body Works, Inc. common stock, NYSE: BBWI; valuation date November 15, 2026.

## Findings

The valuation remains **$32.17 per share** after correction. I found two reproduced calculation errors, but neither changes a reported per-share value to the nearest cent:

1. The fiscal 2026 revenue-guidance midpoint was transcribed as $7,054.025 million. The exact midpoint is:

   `$7,291 × [(96.0% + 97.5%) / 2] = $7,054.0425 million`.

   Correcting it raises the unrounded weighted value by $0.000063 per share.

2. The model called 13.7% the guidance-derived operating-margin comparator without removing the approximately $80 million tariff refund included in merchandise margin. The normalized comparator is:

   `13.70% − $80 / $7,054.0425 = 12.5659%`.

   This materially changes how aggressive the period-one margins look, but not the DCF schedules: their outcome margins were independently specified and the forecasts already excluded the refund.

A third presentation defect is confirmed: the $4.139 billion balance described as “operating invested capital” is gross noncash operating assets before operating liabilities. The forward roll-forwards add algebraically, but they are not complete balance sheets and their book-return ratios are not true returns on net invested capital. This is corrected as a label and interpretation, with no cash-flow effect.

The most important unresolved weaknesses are the 87.3% incremental borrowing share, the valuation-date cash estimate, dollar-for-dollar recovery of the Easton assets, and zero common recovery in O5. The filings do not establish precise replacements, so changing them would substitute another unsupported judgment.

No filing or earnings release was published after the valuation date: the refutation was performed on the same date, and Q3 results were scheduled for November 19. [Bath & Body Works, “To Report Third Quarter Results,” November 5, 2026](https://investors.bbwinc.com/node/23396/pdf).

## Primary evidence rechecked

Unless otherwise noted, these documents were originally retrieved and read November 15, 2026 between approximately 1:58 and 2:20 a.m. CST and re-read for this refutation:

- Bath & Body Works, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), consolidated statements pp. 44–47, MD&A pp. 24–39, Notes 5, 7, 12, 13 and 15.
- Bath & Body Works, [Q2 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm), statements pp. 3–7, Note 1 pp. 8–9, Note 7 pp. 12–13, and MD&A pp. 15–31.
- Bath & Body Works, [Q2 earnings release and guidance](https://www.sec.gov/Archives/edgar/data/701985/000070198526000025/ex991bbwi-20262qearningsre.htm), “Second Quarter Results,” “2026 Guidance,” and adjusted reconciliation.
- Bath & Body Works, [Q2 investor presentation](https://investors.bbwinc.com/static-files/0d4702bf-5ad1-4561-a797-7e8f4e4c774e), pp. 22–32.
- Bath & Body Works, [Q1 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/701985/000070198526000014/bbwi-20260502.htm), pp. 6, 10 and MD&A pp. 16–18.
- Bath & Body Works, [Q3 FY2025 Form 10-Q](https://www.sec.gov/Archives/edgar/data/701985/000070198525000035/bbwi-20251101.htm), statements pp. 3–7 and MD&A pp. 21–22.
- Bath & Body Works, [September 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/701985/000119312526399454/d130416d8k.htm), Item 5.02, particularly lines 98–103.
- U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 13, 2026 row, 10-Year column.
- Aswath Damodaran, [Implied Equity Risk Premium update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), November 1, 2026 trailing-12-month adjusted-payout entry.

## Corrections and recomputation

### Trailing baseline

All amounts are USD millions. Each TTM amount is independently derived as FY2025 plus H1 FY2026 minus H1 FY2025.

| Line | FY2025 | H1 FY2026 | H1 FY2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 7,291 | 2,892 | 2,974 | **7,209** |
| Net income attributable to common | 649 | 301 | 169 | **781** |
| D&A | 254 | 120 | 128 | **246** |
| Capex | 237 | 98 | 93 | **242** |
| Working-capital cash effect | 173 | 32 | (9) | **214** |
| Working-capital investment | (173) | (32) | 9 | **(214)** |

Reported owner cash before net borrowing:

`$781 + $246 − $242 − (−$214) = $999 million`.

Supplier-finance obligations increased $118 million year over year, from $90 million to $208 million. Removing that financing-driven working-capital benefit produces a $96 million cash release and:

`$781 + $246 − $242 − (−$96) = $881 million`.

TTM net borrowing was negative $289 million, giving $710 million reported or $592 million supplier-finance-adjusted after net borrowing. These are derived historical amounts, not normalized forecasts. [Q2 10-Q, Note 1 pp. 8–9 and cash-flow statement pp. 6–7](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm).

### Rate, probability and discounting checks

The common hurdle remains correct:

`r = 5.15% + 4.41% = 9.56%`.

The 5.15% Treasury yield is the newest published observation before the Sunday valuation date; 4.41% is Damodaran’s November 1 implied ERP. Repeated decimal multiplication reproduced all discount factors and terminal values.

Probabilities sum exactly:

`25% + 44% + 21% + 8% + 2% = 100%`.

### Period-one checks

The clean Q2 annualized run rate is:

- Revenue: `$1,514 × 4 = $6,056 million`.
- Operating income: `$225 − $80 tariff refund = $145 million`.
- Operating margin: `$145 / $1,514 = 9.58%`.
- Capex: `($98 H1 − $49 Q1) × 4 = $196 million`.
- D&A: `($120 H1 − $61 Q1) × 4 = $236 million`.
- Tax: 28.0%.

The corrected full-year guidance comparator is 12.57%, not 13.70%.

| Outcome | P1 revenue | P1 margin | P1 capex | P1 D&A | Tax |
|---|---:|---:|---:|---:|---:|
| O1 Marketplace Renewal | 7,160.0 | 15.0% | 257.8 | 243.4 | 26.8% |
| O2 Cost-Led Plateau | 7,054.0 | 14.0% | 232.8 | 246.9 | 26.8% |
| O3 Channel Dilution | 6,913.0 | 12.0% | 200.5 | 255.8 | 26.8% |
| O4 Brand Rejection | 6,630.8 | 8.0% | 159.1 | 236.1 | 26.8% |
| O5 Debt Restructuring | 6,348.6 | 3.0% | 114.3 | 236.0 | 0.0% |

O1 and O2 margins are respectively 19.4% and 11.4% above the clean guidance comparator, not merely 9.5% and 2.2%. They remain outcome judgments rather than calculation errors: O1 assumes a consumer renewal and O2 assumes the remaining transformation savings carry into the next fiscal year. No quantitative FY2027 margin target supports either figure, so this uncertainty properly remains in the outcome probabilities.

Revenue above the Q2 annualized rate is explained by BBWI’s pronounced fourth-quarter seasonality. O1’s capex above both guidance and the Q2 run rate funds its renewal and terminal reinvestment. O4 and O5’s materially lower capex is tied to their closure/distress mechanisms. No unsupported period-one variance was silently treated as management guidance.

### Financing and operating-balance-sheet test

The schedules correctly roll:

- Debt: opening debt plus net borrowing.
- PP&E: opening PP&E plus capex less D&A.
- Working capital: opening balance plus working-capital investment.
- The selected gross operating asset base: opening balance plus total net investment.

But $4.139 billion is gross operating assets:

`154 AR + 883 inventory + 138 other current assets + 1,106 PP&E + 1,012 lease assets + 628 goodwill + 165 trade name + 53 other assets`.

It excludes accounts payable, accrued expenses, $1.130 billion of operating-lease liabilities and other operating liabilities. Accordingly, `3,614 / 4,139 = 87.3158%` is not debt divided by a conventional net invested-capital balance.

The filing proves BBWI’s existing debt and asset balances; it does not prove lenders would finance 87.3% of each future dollar of net investment. No precise correction can be sourced. Setting net borrowing to zero would reduce the weighted value by an estimated $2.71 per share, but zero is also not demonstrated as the lender-provided share.

### Terminal economics and moat challenge

| Outcome | Terminal growth | Reinvestment/NOPAT | `g / reinvestment` | Incremental NOPAT return | Result |
|---|---:|---:|---:|---:|---|
| O1 | 2.50% | 16.81% | 14.88% | 14.51% | Above `r` |
| O2 | 1.00% | 10.51% | 9.52% | 9.42% | At/below `r` |
| O3 | 1.00% | 15.03% | 6.66% | 6.59% | Below `r` |
| O4 | 0.00% | 0.00% | 0.00% | 0.00% | Below `r` |

O1 is the only outcome requiring excess terminal returns. The prior moat classification survives challenge, narrowly:

- **Benefit:** retained consumer demand and repeat purchasing.
- **Barrier:** accumulated scent associations, registered brand identifiers and approximately 40 million active loyalty relationships that cannot be recreated immediately.
- **End condition:** failure to restore transactions, substitution, promotion dependence, quality/relevance erosion, or rival acquisition of comparable preference.
- **Durability:** outcome-dependent and assigned only to O1.

The moat is not a switching-cost or proprietary-data moat, and it does not protect the other outcomes. Falling store transactions, flat-to-declining core categories and the 5.4% Q2 store-sales decline are direct erosion evidence. [FY2025 10-K, Item 1 pp. 1–4 and MD&A pp. 24–39](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm); [Q2 10-Q, MD&A pp. 17–19](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm).

Reducing O1 terminal growth from 2.5% to 1.5% without changing its explicit forecast lowers O1 by an estimated $3.60 and the weighted value by $0.90. The evidence does not establish 1.5% as the correct value, so this sensitivity is not applied.

Holding P6–P10 ratios at P5 independently reproduces $55.78 for O1, $32.44 for O2, $18.22 for O3 and $1.81 for O4. O1 rises because the central schedule deliberately increases capex to enforce credible terminal reinvestment.

### Outcomes and ownership

The outcome tails do not overlap materially:

- O3 preserves brand demand but shifts it into less profitable channels.
- O4 is broad demand rejection across channels and expressly assumes refinancing remains available.
- O5 begins only when operating deterioration becomes financing failure.

There is therefore no sourced defect requiring probability changes.

The 202.645313 million diluted count also remains the best-supported valuation-date estimate: 201.645313 million cover-page shares plus approximately one million incremental dilutive awards. The September CEO PSU is unearned and performance-contingent, and the policy holds shares constant. [September 2026 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/701985/000119312526399454/d130416d8k.htm).

### Excess assets and recovery

The $266 million consists of $151 million pro forma excess cash and $115 million of Easton assets at carrying amount.

Two limitations remain unresolved:

- Cash after the August 1 balance sheet assumes zero intervening operating cash flow after the known $253 million debt redemption and $40 million dividend. Historical comparable-quarter free cash flow ranged from negative $164 million to negative $1 million. Applying that historical range would reduce each non-restructuring outcome by an estimated $0.005–$0.809 and weighted value by $0.005–$0.793.
- The filing supports the Easton carrying amount, not its ultimate cash proceeds. Zero recovery would lower each non-restructuring outcome by a downside bound of $0.57 and weighted value by $0.56.

O5’s zero common recovery remains a labeled judgment. The modeled unfloored value is negative $5.04 per share, but establishing a nonzero recovery would require a secured-claim waterfall, lease-rejection analysis and asset appraisal that the filings do not provide.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | FY2026 revenue midpoint was transcribed as $7,054.025m; exact filed-guide midpoint is $7,054.0425m. Correct O2–O5 starting revenue. | Confirmed | Yes | O2 +$0.000102; O3 +$0.000072; O4 +$0.000040; O5 $0 after floor; weighted +$0.000063. All round to $0.00. |
| R2 | Calculation error | The 13.70% guidance-margin comparator retained the $80m Q2 tariff refund. Clean comparator is 12.5659%. | Confirmed | Yes | $0.00 for every outcome and weighted value; comparison and justification corrected, while scheduled margins were independently specified. |
| R3 | Assumption | The $4.139bn balance is gross operating assets, not net invested capital, and the displayed roll-forward is not a complete balancing operating balance sheet. | Confirmed | Yes | $0.00; label and interpretation corrected. |
| R4 | Assumption | The filing does not establish that lenders will provide 87.3158% of future net investment; the denominator is gross assets. No sourced replacement share exists. | Partly confirmed | No | Zero-borrowing estimate: O1 −$5.68; O2 −$2.10; O3 −$1.82; O4 +$0.15; O5 $0; weighted −$2.71. |
| R5 | Assumption | Valuation-date excess cash assumes zero operating cash flow from August 2 through November 15 because no current Q3 filing existed. | Unresolved | No | Historical-quarter estimate: O1–O4 −$0.005 to −$0.809 each; O5 $0 due floor; weighted −$0.005 to −$0.793. |
| R6 | Assumption | Easton assets enter at their $115m carrying amount, but realized proceeds are not disclosed. | Unresolved | No | Zero-recovery downside bound: O1–O4 −$0.57 each; O5 $0; weighted −$0.56. |
| R7 | Assumption | O1’s terminal excess return was challenged as lacking a durable moat. Filed loyalty and repeat-demand evidence plus the outcome-specific end condition support the classification, although weakly. | Rejected | No | Reducing O1 `g` to 1.5% would be an estimate of −$3.60 for O1 and −$0.90 weighted; no evidence selects that assumption. |
| R8 | Assumption | O3, O4 and O5 were tested for overlapping tails. Their channel-shift, broad-demand-loss and financing-failure mechanisms remain mutually distinguishable. | Rejected | No | Cannot compute without inventing an unsupported probability reallocation. |
| R9 | Assumption | O5 zero recovery lacks a liquidation appraisal, but the negative unfloored value and equity deficit support retaining it as a labeled judgment. | Unresolved | No | Potential upside cannot be computed without claim priority, lease and asset-sale evidence. |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 Marketplace Renewal | $53.013119 | **$53.013119** |
| O2 Cost-Led Plateau | $32.823828 | **$32.823929** |
| O3 Channel Dilution | $19.519850 | **$19.519922** |
| O4 Brand Rejection | $4.632718 | **$4.632759** |
| O5 Debt Restructuring | $0.00; unfloored $(5.041791) | **$0.00; unfloored $(5.041796)** |
| Probability-weighted | $32.165550 | **$32.165613**, or **$32.17** |

The complete decimal reconstruction is in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/BBWI/BBWI-20261115T074401Z-b515/workings/04-refute-audit.ps1).

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O2 | 44% → 44% | $32.82 → $32.82 |
| R1 | O3 | 21% → 21% | $19.52 → $19.52 |
| R1 | O4 | 8% → 8% | $4.63 → $4.63 |
| R1 | O5 | 2% → 2% | $0.00 → $0.00 |
| R2 | O1–O5 | Unchanged | Unchanged; clean guidance comparator corrected |
| R3 | O1–O4 | Unchanged | Unchanged; gross-asset roll-forward relabeled |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Marketplace Renewal | 25% | $53.01 |
| O2 | Cost-Led Plateau | 44% | $32.82 |
| O3 | Channel Dilution | 21% | $19.52 |
| O4 | Brand Rejection | 8% | $4.63 |
| O5 | Debt Restructuring | 2% | $0.00 |
| **Total/scenario value** |  | **100%** | **$32.17** |