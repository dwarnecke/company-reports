# QXO — Refute stage

## Findings

The model’s probability-weighted value increases from **$10.01 to $11.21 per share** after four corrections. Almost all of the increase comes from eliminating double-counted preferred claims: the model assumed preferred conversion in its 1,717.159 million-share denominator but continued deducting the same securities’ dividends.

Probabilities and outcome definitions remain unchanged. I found no arithmetic error in revenue schedules, discount factors, terminal-value formulas, owner-cash bridges or balance-sheet roll-forwards after correcting the items below.

Figures are labeled **F** sourced fact, **D** derived, and **E** estimate. Dollar amounts are millions unless stated otherwise. All linked sources were retrieved November 15, 2026, 02:56 CST. Calculations are reproduced in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/QXO/QXO-20261115T074403Z-76aa/workings/04-refute-recompute.ps1).

### R1 — Preferred claims were counted twice

The 1,717.159 million-share denominator includes:

- 219.0 million shares from the 9% convertible preferred;
- 34.8 million from the mandatory convertible preferred;
- 129.0 million from Series C; and
- warrants and stock awards.

Yet the model also deducted Series C and mandatory-convertible dividends in every outcome and the 9% preferred dividend in O4–O5. Under an assumed-conversion denominator, the corresponding preferred dividends must be removed from the numerator. QXO’s own EPS policy says both net income attributable to common and shares are adjusted for assumed dilutive potential shares. [QXO, Q3 2026 Form 10-Q, Note 8 “Earnings (Loss) Per Common Share,” pp. 32–33, lines 1271–1303](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm).

This is a calculation error within the research stage’s fixed share-count convention—not a claim that all securities would be dilutive under GAAP in every outcome. Correcting it adds **$1.1757 D** to weighted value.

### R2 — Forecast losses were not carried forward

The model charged no tax in loss years, but later taxed positive pretax income without carrying those forecast losses forward. QXO had $102.5 million of federal NOLs at December 31, 2025, all with indefinite carryforward, and no 2025 valuation allowance. Management subsequently stated that realization of the benefit from 2026 year-to-date losses was at least more likely than not. [QXO, 2025 Form 10-K, Note 14, pp. 68–69, lines 2387–2412](https://www.sec.gov/Archives/edgar/data/1236275/000162828026012601/qxo-20251231.htm); [QXO, Q3 2026 Form 10-Q, “Income Taxes,” pp. 49–50, lines 1832–1837](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm).

I conservatively began the forecast NOL balance at zero and carried only losses generated inside the model:

- O3’s period-1 loss offsets part of period-2 taxable income.
- O4’s losses accumulate through period 5 and offset later positive income.
- O1 and O2 remain taxable throughout, so their values do not change.

This adds **$0.0190 D** to weighted value. Taxable income can differ from book pretax income—particularly because acquired amortization can be nondeductible—so the correction is exact only within the model’s stated tax-rate convention.

### R3 — D&A fell below the acquired-amortization schedule

For the no-acquisition outcomes, D&A was modeled as a declining revenue percentage even though the filing fixes acquired-intangible amortization through 2030:

| Calendar period | Filed amortization |
|---|---:|
| Q4 2026 | $288 F |
| 2027 | $1,152 F |
| 2028 | $1,100 F |
| 2029 | $1,074 F |
| 2030 | $1,074 F |
| Thereafter | $6,078 F |

Q3 total depreciation was $83 million, including $17 million in cost of sales. [QXO, Q3 2026 Form 10-Q, Notes 5–6, pp. 13–14, lines 604–671](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm).

Using $83 × 4 = $332 million annual depreciation and time-weighting the filed amortization produces the following reference schedule:

| Period ending | Filed-amortization reference D&A |
|---|---:|
| November 15, 2027 | $1,482.8 D |
| November 15, 2028 | $1,438.9 D |
| November 15, 2029 | $1,408.9 D |
| November 15, 2030 | $1,406.0 D |

Comparison with the model:

| Outcome | P1 modeled | P2 modeled | P3 modeled | P4 modeled |
|---|---:|---:|---:|---:|
| O2 | $1,452.6 | $1,411.4 | $1,357.3 | $1,290.5 |
| O3 | $1,418.1 | $1,359.4 | $1,298.7 | $1,234.9 |
| O4 | $1,340.4 | $1,255.6 | $1,168.0 | $1,114.1 |

I substituted the filed reference through period 4 in O2–O5. O1 was left unchanged because its acquisition mechanism creates additional assets and D&A. The filing gives only an aggregate $6.078 billion thereafter, so periods 5–10 were not altered without an annual allocation.

This partial correction adds **$0.0152 E** to weighted value.

### R4 — The November 15 mandatory-preferred claim was omitted

The model reduced September 30 excess cash by the disclosed $23 million 9% preferred dividend paid after quarter-end but did not recognize the mandatory-convertible dividend due on the valuation date.

The quarterly economic claim is:

\[
11.5\text{m depositary shares}\times \$50\times 5.5\%/4
=\$7.90625\text{m}
\]

The preferred terms require dividends through May 2028 on February 15, May 15, August 15 and November 15. [QXO, Q3 2026 Form 10-Q, Note 7, pp. 27–29, lines 1172–1193](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm).

Corrected excess assets are therefore:

\[
\$228-\$23-\$7.90625=\$197.09375\text{m D}
\]

This reduces each positive outcome by **$0.0046 D per share** and weighted value by **$0.0045 D**.

## Findings not applied to valuation

### Excess-asset interest income

The interest path begins with normalized net interest expense:

\[
(\$163-\$15)\times4=\$592
\]

But the $163 million reported amount included $7 million of interest income. Because excess cash is separately added to equity value, income earned on that excess portion should also be removed. The filing does not identify how much of the $7 million was earned on the $228 million judged excess rather than operating cash, so no single correction is supportable. [QXO, Q3 2026 Form 10-Q, Note 5 “Interest Expense, Net,” lines 738–746 and MD&A lines 1818–1821](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm).

An upper bound assuming all $7 million quarterly income came from excess assets lowers weighted value by **$0.1581 per share**. This is not applied.

### Terminal returns exceed the demonstrated moat evidence

Terminal return on new capital remains:

| Outcome | Terminal RONIC | Hurdle |
|---|---:|---:|
| O1 | 33.71% | 9.56% |
| O2 | 41.72% | 9.56% |
| O3 | 35.86% | 9.56% |
| O4 | 42.57% | 9.56% |

The dense branch/fleet advantage is real but localized. Purchasing scale spans the company, but the research evidence described it as weak or absent relative to the largest national rivals. Neither establishes that company-wide incremental returns of 34%–43% remain available after period 10.

The evidence supports challenging the magnitude, but it does not supply a replacement reinvestment rate. A mechanical benchmark that raises terminal investment until RONIC equals the 9.56% hurdle would reduce value by:

| Outcome | Per-share effect |
|---|---:|
| O1 | $(3.03) E |
| O2 | $(1.97) E |
| O3 | $(1.45) E |
| O4 | $(1.14) E |
| Weighted | **$(1.82) E** |

This is a sensitivity, not an applied correction.

### Moat segment label corrected

Research assigned the dense local branch/fleet moat to “Roofing and waterproofing,” but that was a product category, not a reportable segment. At September 30, QXO still reported one consolidated operating segment and said the new segment structure would first appear in the 2026 Form 10-K. [QXO, Q3 2026 Form 10-Q, Note 14, lines 1097–1109](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm).

The corrected classification is:

| Item | Correct segment | Bucket | Durability |
|---|---|---|---|
| Dense local branch/fleet network | **Whole company; benefit localized to selected roofing and waterproofing operations** | Cost advantage | Structural but localized; ends market-by-market if rivals match density, suppliers bypass distribution, service erodes or direct substitution develops |

The bucket, benefit, barrier and end condition remain valid. This classification correction has no immediate cash-flow effect; its relevance is the terminal-return challenge above.

### Omitted CFO/M&A leadership change

The weigh-stage outside-topic table omitted a November 12 filing appointing Dev Ahuja CFO effective January 2027 and moving Ihsan Essaid to Vice Chairman overseeing acquisitions and capital raising. [QXO, Form 8-K dated November 12, 2026, Item 5.02](https://www.sec.gov/Archives/edgar/data/1236275/000110465926125578/tm2629649d1_8k.htm).

This reinforces that M&A and capital raising remain active organizational priorities, principally supporting O1’s mechanism. It does not establish acquisition volume, returns or financing availability and therefore does not justify a probability change.

There is no post-valuation-date interval to search: the valuation date and current date are both November 15, 2026.

### Gross diluted share count remains conservative

The filing calls the 635.2 million securities included in research’s denominator “potential dilutive securities not included” in reported diluted EPS because they were antidilutive or performance conditions were unmet. Warrants are cashless-exercise instruments, so fewer than the full 219 million shares would ordinarily be issued when the price exceeds the strike. [QXO, Q3 2026 Form 10-Q, Note 8, lines 1294–1303, and Note 7, lines 1156–1159](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm).

The model policy requires research’s fixed count, so it remains 1,717.159 million. The signed effect cannot be calculated without security-price paths, exercise timing and award-condition outcomes. R1 makes the preferred treatment internally consistent with that gross denominator.

## Independent recalculation

### TTM baseline

TTM equals FY2025 plus nine months 2026 less nine months 2025.

| Line | FY2025 | 9M 2026 | 9M 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | $6,842.2 F | $9,871.0 F | $4,648.0 F | **$12,065.2 D** |
| Consolidated net income | $(279.4) F | $(405.0) F | $(189.0) F | **$(495.4) D** |
| D&A | $423.1 F | $733.0 F | $265.0 F | **$891.1 D** |
| Capex | $78.2 F | $111.0 F | $50.0 F | **$139.2 D** |
| SBC | $144.5 F | $147.0 F | $116.0 F | **$175.5 D** |

These reproduce the research stage. The 9M2026 D&A includes $188 million total depreciation and $545 million amortization; the $169 million depreciation shown separately in the income statement excludes $19 million embedded in cost of sales. [QXO, 2025 Form 10-K, financial statements pp. 40–44](https://www.sec.gov/Archives/edgar/data/1236275/000162828026012601/qxo-20251231.htm); [QXO, Q3 2026 Form 10-Q, financial statements and Note 5, pp. 5, 10 and 13](https://www.sec.gov/Archives/edgar/data/1236275/000162828026073568/qxo-20260930.htm).

Owner-cash bridge:

| Line | Amount |
|---|---:|
| Net income attributable to common | $(676.3) D |
| Plus D&A | 891.1 D |
| Less capex | (139.2) D |
| Less working-capital investment | (456.4) D |
| Less acquisition reinvestment | (10,932.5) D |
| Plus net borrowing | 5,896.6 D |
| **TTM owner cash** | **$(5,416.7) D** |

### Rate and probability checks

The newest Treasury observation available before the valuation date was a 5.15% nominal ten-year par yield on November 13, 2026. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 2026 table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).

Damodaran’s November 1, 2026 trailing-12-month adjusted-payout ERP was 4.41%. [Aswath Damodaran, “Equity Risk Premiums,” November 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

\[
r=0.0515+0.0441=\mathbf{0.0956}
\]

The model’s **9.56% hurdle is correct**. Outcome probabilities total exactly **1.00**.

### Period-1 checks

The annualized Q3 reference is $19.580 billion revenue, 11.38% adjusted-EBITDA margin, 1.16% capex/revenue and 7.58% D&A/revenue.

| ID | P1 revenue | Versus run rate | Margin | Versus run rate | Capex/revenue | D&A/revenue |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $20,641.1 | +5.42% | 12.50% | +9.85% | 1.30% | 7.20% |
| O2 | $20,175.3 | +3.04% | 12.00% | +5.46% | 1.20% | 7.20% |
| O3 | $19,695.4 | +0.59% | 11.30% | −0.69% | 1.10% | 7.20% |
| O4 | $18,617.2 | −4.92% | 8.50% | −25.30% | 1.00% | 7.20% |
| O5 | $18,372.4 | −6.17% | 5.50% | −51.67% | 0.80% | 7.20% |

QXO did not provide line-item next-twelve-month revenue, margin, capex or D&A guidance. O1’s capex deviation is consistent with its acquisition/integration mechanism; O4–O5’s margin and capex deviations are defining conditions of those outcomes. No additional correction is supported.

### Discounting, terminal values and balance sheets

Before corrections, the independent script reproduced the model’s unrounded values:

| ID | Model reproduction |
|---|---:|
| O1 | $16.4355 |
| O2 | $11.6319 |
| O3 | $8.0085 |
| O4 | $3.4689 |
| O5 | $0.0000 |
| Weighted | $10.0094 |

Every annual discount factor was rebuilt by repeated decimal multiplication. Owner-cash bridge residuals and both operating-balance-sheet identities were zero in every period:

\[
IC=NWC+\text{long-lived operating assets}
\]

\[
IC=\text{debt}+\text{operating common equity}
\]

Holding period-4 ratios at the terminal date instead of allowing the modeled fade reproduced the original sensitivity:

| ID | Modeled value | Period-4 ratios held |
|---|---:|---:|
| O1 | $16.44 | $11.71 |
| O2 | $11.63 | $12.71 |
| O3 | $8.01 | $7.66 |
| O4 | $3.47 | $1.42 |

The large O1 and O4 differences confirm that terminal-fade assumptions materially drive those values, but no additional arithmetic error was found.

### Corrected cash-flow results

| ID | P1 owner cash | P10 owner cash | Terminal owner cash | PV explicit cash | PV terminal |
|---|---:|---:|---:|---:|---:|
| O1 | $(99.7) | $2,949.3 | $3,051.9 | $8,553.9 | $21,397.1 |
| O2 | $847.3 | $1,793.7 | $1,853.4 | $8,734.0 | $12,994.0 |
| O3 | $708.1 | $1,302.2 | $1,345.8 | $6,101.0 | $9,435.3 |
| O4 | $205.7 | $1,012.6 | $934.7 | $2,595.8 | $6,553.0 |
| O5 | $(292.2) | P2: $(481.1) | — | $(667.6) | — |

O5’s corrected unfloored value is **$(0.2740) per share**; the common-equity floor therefore remains binding at zero.

## Outcome and probability review

The outcomes remain causally distinct:

- O1 requires continued acquisitions and integration benefits.
- O2 generates integration benefits while prioritizing deleveraging.
- O3 preserves the acquired businesses without meaningful platform synergies.
- O4 represents operating deterioration while refinancing remains available.
- O5 separately requires financing impairment, asset sales, recapitalization or restructuring.

O4 and O5 therefore do not overlap: O4 expressly retains financing access, while its loss is an O5 condition. Housing, weather, tariffs, cyber and regulation remain cross-cutting conditions rather than separate tails. The CFO/M&A leadership change does not contradict any probability rationale. No probability changes are warranted.

## Limitations

- The D&A correction applies only through period 4 because the filing gives a single $6.078 billion “thereafter” amortization amount.
- Modeled pretax losses are only a proxy for taxable losses. QXO discloses nondeductible purchase-accounting basis differences but not a forecast tax-basis schedule.
- Interest income cannot be allocated between minimum operating cash and excess cash from the filing.
- QXO’s new segment structure will not be available until the 2026 Form 10-K.
- The gross diluted count is retained under policy even though it is more conservative than current GAAP dilution.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The 1,717.159m denominator includes assumed preferred conversions, while the model also deducted dividends belonging to those securities. Note 8 requires numerator and denominator adjustment under assumed conversion. Remove forecast preferred dividends while retaining the policy share count. | Confirmed | Yes | Exact: O1 **+$1.1260**; O2 **+$1.1260**; O3 **+$1.1260**; O4 **+$1.8217**; O5 **$0.00** after floor; weighted **+$1.1757**. |
| R2 | Calculation error | Forecast pretax losses were not carried against later positive income, despite disclosed indefinite NOLs and management’s conclusion that 2026 loss benefits are realizable. Carry forecast losses from a conservative zero opening balance. | Confirmed | Yes | Exact within the model’s tax convention: O1 $0; O2 $0; O3 **+$0.0052**; O4 **+$0.1462**; O5 $0; weighted **+$0.0190**. |
| R3 | Assumption | O2–O5 D&A fell below time-weighted filed amortization plus the current total-depreciation run rate through 2030. Substitute $1,482.8m, $1,438.9m, $1,408.9m and $1,406.0m in periods 1–4. | Confirmed | Yes | Estimate: O1 $0; O2 **+$0.0150**; O3 **+$0.0273**; O4 **+$0.0105**; O5 $0 after floor; weighted **+$0.0152**. |
| R4 | Calculation error | Excess assets omitted the $7.90625m mandatory-convertible claim due November 15, 2026. Reduce excess assets from $205m to $197.09375m. | Confirmed | Yes | Exact: O1–O4 **−$0.0046 each**; O5 $0 after floor; weighted **−$0.0045**. |
| R5 | Assumption | The forecast used net interest expense while separately valuing excess cash, but the filing does not allocate the $7m Q3 interest income between operating and excess cash. | Unresolved | No | Bound assuming zero to all interest income belongs to excess cash: O1 **$0 to −$0.16**; O2 **$0 to −$0.16**; O3 **$0 to −$0.16**; O4 **$0 to −$0.17**; O5 $0; weighted **$0 to −$0.16**. |
| R6 | Assumption | The dense-network moat was assigned to a product category even though QXO currently has one consolidated reportable segment. Reclassify it to Whole company while retaining that its demonstrated benefit is localized to selected roofing markets. | Confirmed | Yes | Exact classification-only effect: **$0.00 for every outcome and weighted value**. |
| R7 | Assumption | Terminal RONIC of 33.7%–42.6% exceeds the 9.56% hurdle without evidence that the localized logistics moat or purchasing advantage can carry that return company-wide beyond period 10. Evidence supports the challenge but not a replacement rate. | Partly confirmed | No | Hurdle-rate benchmark estimate: O1 **−$3.03**; O2 **−$1.97**; O3 **−$1.45**; O4 **−$1.14**; O5 $0; weighted **−$1.82**. |
| R8 | Outside discrepancy | The weigh stage omitted the November 12 CFO appointment and promotion of the former CFO to oversee M&A and capital raising. It supports continued acquisition intent but supplies no acquisition volume, return or financing outcome. | Confirmed | No | Cannot compute: no sourced change to operating economics or probability rationale. |
| R9 | Assumption | The 1,717.159m count is gross potential dilution, not the filing’s current GAAP diluted count; cashless warrants would issue fewer than their full 219m face amount. Policy requires holding research’s count constant. | Confirmed | No | Cannot compute without security-price paths, exercise timing and award-condition outcomes. Direction is upward if actual dilution is lower. |
| R10 | Calculation error | The apparent conflict between $66m and $83m Q3 depreciation is not an error: $66m was recorded as a separate operating expense and $17m was included in cost of sales, totaling $83m. | Rejected | No | Exact: **$0.00 for every outcome and weighted value**. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Tuck-in compounder | $16.44 | **$17.56** |
| O2 — Deleveraging integrator | $11.63 | **$12.77** |
| O3 — Standalone portfolio | $8.01 | **$9.16** |
| O4 — Integration erosion | $3.47 | **$5.44** |
| O5 — Leveraged recap | $0.00 | **$0.00** |
| **Probability-weighted** | **$10.01** | **$11.21** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Tuck-in compounder | 15% | **$17.56** |
| O2 | Deleveraging integrator | 42% | **$12.77** |
| O3 | Standalone portfolio | 28% | **$9.16** |
| O4 | Integration erosion | 12% | **$5.44** |
| O5 | Leveraged recap | 3% | **$0.00** |
| **Weighted** |  | **100%** | **$11.21** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | O1 | 15% → 15% | $16.4355 → $17.5615 |
| R1 | O2 | 42% → 42% | $11.6319 → $12.7579 |
| R1 | O3 | 28% → 28% | $8.0085 → $9.1345 |
| R1 | O4 | 12% → 12% | $3.4689 → $5.2906 |
| R1 | O5 | 3% → 3% | $0.0000 → $0.0000 |
| R2 | O3 | 28% → 28% | $9.1345 → $9.1397 |
| R2 | O4 | 12% → 12% | $5.2906 → $5.4368 |
| R3 | O2 | 42% → 42% | $12.7579 → $12.7728 |
| R3 | O3 | 28% → 28% | $9.1397 → $9.1670 |
| R3 | O4 | 12% → 12% | $5.4368 → $5.4473 |
| R4 | O1 | 15% → 15% | $17.5615 → $17.5569 |
| R4 | O2 | 42% → 42% | $12.7728 → $12.7682 |
| R4 | O3 | 28% → 28% | $9.1670 → $9.1624 |
| R4 | O4 | 12% → 12% | $5.4473 → $5.4427 |
| R6 | All | Unchanged | Classification corrected; weighted value $11.2148 → $11.2148 |