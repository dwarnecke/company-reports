# JPMorgan Chase & Co. — Compare stage

**Conclusion:** No outside discrepancy warrants changing the corrected model, outcomes, or probabilities. The probability-weighted value remains **$291.04 per share**.

**Security:** JPMorgan Chase & Co. common stock, NYSE: JPM.  
**Valuation date:** November 15, 2026.  
**Comparison cutoff:** November 15, 2026, 03:04 CST.  
**Model constants:** `r = 9.56%`; diluted shares `2,660.009509m`; excess assets `$0`; corrected weighted value `$291.038316`.

Facts are identified as **sourced**, calculations as **derived**, and model choices as **judgments**. Calculations reproduce in [05-compare-consensus.ps1](</C:/Users/Dylan/projects/company-reports/JPM/JPM-20261115T074402Z-1e6b/workings/05-compare-consensus.ps1>).

## Outside-research coverage and quality

| Source | Quality and alignment | Use |
|---|---|---|
| JPM filings, earnings releases and transcripts | Primary evidence; highest weight. Current through 3Q26. | Settles factual disagreements and determines whether a change is allowed. |
| S&P Global consensus displayed by Simply Wall St | Data aggregator drawing on analyst research; medium quality for aggregate estimates, but analyst models and definitions are not available. Updated November 15, 2026. | Period-1 and period-2 consensus comparison. |
| Henry Fund, University of Iowa | Transparent academic analyst report; medium quality but dated April 2026, before 3Q26. Ten-year FCFE model. | Method bridge only. |
| Kaamos Research | Transparent independent blog; lower than sell-side, but discloses FCFE drivers and conventions. Dated July 18, 2026. | Topics and method bridge. |
| Vireo Capital Research | Independent report with detailed residual-income calculations; lower than institutional sell-side and dated August 14, 2026. | Terminal-return and method disagreement. |
| Fair Price Index | Low-quality hybrid: 50% DCF, 30% peer multiples and 20% analyst targets, with incomplete DCF schedules. Dated October 17, 2026. | Illustrates a method-driven disagreement; not evidence for model inputs. |
| Morningstar | The current detailed analyst report and its model assumptions were inaccessible. The public quote page did not expose a current fair value or method. | Disclosed coverage gap; no bridge possible. |
| Direct sell-side reports | The underlying reports used by consensus were not publicly accessible. | Coverage gap. Ratings and price targets were excluded in all cases. |

Sources: [Simply Wall St, “Earnings and Revenue Growth Forecasts,” 2026–2028 rows](https://simplywall.st/stocks/us/banks/nyse-jpm/jpmorgan-chase/future); [Henry Fund, *JPMorgan Chase*, pp. 16–17](https://henryfund.tippie.uiowa.edu/sites/henryfund.tippie.uiowa.edu/files/2026-04/JPM-S26.pdf); [Kaamos Research, §§5–6](https://www.kaamos-research.com/research/jpm/index.html); [Vireo Capital Research, Method 1 and price-target summary](https://www.vireocapitalresearch.com/reports/JPM_Model.pdf); [Fair Price Index, “Why the model gets to $434,” §§78–132](https://www.fairpriceindex.com/stock/JPM/reports/2026-10-17); [Morningstar JPM quote page](https://www.morningstar.com/stocks/xnys/jpm/quote.html). **Sourced facts concerning each outside method.**

## Consensus alignment

S&P Global consensus, as displayed by Simply Wall St, gives:

| Calendar year | Revenue | “Earnings” |
|---|---:|---:|
| 2026 | $207,754m | $67,197m |
| 2027 | $217,271m | $67,885m |
| 2028 | $227,177m | $70,292m |

The aggregator’s September 2026 trailing “earnings” figure is $64,527m, exactly matching the Refute-stage filed bridge to net income applicable to common stockholders. I therefore treat its forecast earnings as common-stockholder income. This is a **derived basis alignment**, not a guarantee that every contributing analyst uses identical definitions.

The model periods were aligned as follows:

- Period 1, November 16, 2026–November 15, 2027: `46/365 × CY2026 + 319/365 × CY2027`.
- Period 2, November 16, 2027–November 15, 2028: `46/366 × CY2027 + 320/366 × CY2028`.
- Consensus EPS is derived as rebased net income divided by the model’s constant `2,660.009509m` shares. Outside EPS estimates were not used because they embed different buyback and adjusted-earnings conventions.

This annual interpolation is necessarily approximate because complete quarterly consensus for 2027–2028 was inaccessible.

### One-off basis adjustment

The annual interpolation mechanically brings part of already-realized 2026 significant items into period 1:

- 2Q26 Visa gain: $3,443m after tax.
- 2Q26 equity-investment gains: $776m after tax.
- 3Q26 securities loss: $498m after tax.
- Net: `$3,721m`, estimated at `$3,704.8m` after the model’s participating-security allocation.
- Period-1 basis amount: `$3,704.8m × 46/365 = $466.9m`.

The related revenue basis is:

`($4,550m + $1,026m − $658m) × 46/365 = $619.8m`.

These items occurred before the valuation date and are excluded from the forward model. [JPMorgan Chase, SEC-filed 2Q26 earnings presentation, slide 1](https://www.sec.gov/Archives/edgar/data/19617/000162828026048086/a2q26_earningsxpresentat.htm); [3Q26 earnings release, significant-item footnote](https://www.sec.gov/Archives/edgar/data/19617/000162828026065582/a3q26erfexhibit991narrative.htm). **Sourced inputs; allocation and period weighting derived.**

## What the consensus gap means

Against O2, the highest-probability outcome:

- Period 1 consensus common income is $5,594.3m higher.
  - $466.9m is the calendar-interpolation basis artifact above.
  - $2,660.1m is additional revenue at O2’s 30.11% net margin.
  - $2,467.2m is the remaining margin difference.
- Period 2 consensus common income is $5,788.8m higher.
  - $3,337.4m is additional revenue at O2’s 29.89% margin.
  - $2,451.5m is the remaining margin difference.

Consensus is further above the probability-weighted model because the latter includes credit, controls, distribution, capital and resolution tails. That is a difference in distribution, not evidence that an individual outcome is wrong.

### 2027 expense check

Management said current Street consensus for 2027 noninterest expense was about $114bn and its preliminary view was “not too far” from that, while emphasizing that budgeting was unfinished. O2 contains calendar-2027 expense of **$112.562bn**, only $1.438bn or 1.3% below that preliminary reference. [JPMorgan Chase, 3Q26 earnings transcript, p. 4](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf). **Management statement and derived comparison.**

Forcing O2 to exactly $114bn for calendar 2027 would reduce its period-1 value by an estimated **$0.33 per share** and the weighted value by **$0.16**. I do not apply this because $114bn was neither formal guidance nor management’s exact estimate.

### 2027 NII check

Management’s preliminary central case is approximately **$107bn of 2027 NII excluding Markets**, compared with a $102bn annualized 4Q26 starting point. Management attributes roughly one quarter of the increase to the assumed yield curve and the remainder to deposit, loan and balance-sheet growth, while stressing above-normal uncertainty. [JPMorgan Chase, 3Q26 earnings transcript, pp. 1 and 3](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf). **Management target.**

The model’s total-revenue paths encompass this direction, but NII is not separately scheduled. That remains an **under-argued modeling limitation**, not a demonstrated numerical error.

## Outside valuation diagnostics

The outside fair values are not comparable without changing conventions:

- Henry Fund reports $347.16 using a ten-year FCFE model, 9.05% cost of equity, 3% terminal growth, 14.4% terminal ROE and a rounded 2.7bn shares.
- Kaamos reports a $319 FCFE value and publishes a $340 scenario value. Its FCFE uses four explicit years, 9.65% cost of equity, 2.5% terminal growth, $20bn of excess capital and 2.44bn terminal shares after assumed buybacks.
- Vireo reports a $325.28 residual-income result and $322.77 blended result, using 10.09% cost of equity, five explicit years, 4.5% terminal growth, 18.5% terminal ROTCE and 2.658bn shares.
- FPI reports $434.46, but only half is DCF; the rest is peer multiples and analyst consensus.

Changing one convention at a time shows why none is an independent check on the $291.04 model value. The effects are not additive and are not applied.

The largest conflicts are:

- Henry’s 51-basis-point lower hurdle adds $27.02, but its lower terminal-return convention removes $6.51.
- Kaamos’s assumed buybacks add $26.24 solely through a smaller denominator, contrary to the model policy requiring constant shares.
- Kaamos’s separately valued $20bn capital cushion adds $7.52, but JPM does not identify that amount as cash separable from regulatory and operating needs.
- Vireo’s 4.5% perpetual growth adds $20.31, while its 10.09% hurdle removes $23.65.
- FPI’s result cannot be reconstructed from disclosed cash flows and partly imports market targets prohibited by the policy.

## Findings and corrections

No finding is applied. Primary evidence confirms that the outside topics are real, but it does not establish that the corrected outcome paths or probabilities are wrong. The model value remains **$291.04**.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| C1 | Outside discrepancy | S&P Global consensus, via Simply Wall St, implies P1 revenue/common income of $216,071.6m/$67,798.3m and P2 of $225,932.0m/$69,989.5m, above O2. Primary guidance supports higher 2027 NII but does not provide total revenue, provisions or net income sufficient to validate consensus. | Unresolved | No | Cannot compute a DCF effect: consensus supplies no owner-cash reinvestment, financing or terminal path. |
| C2 | Outside discrepancy | Street 2027 expense is approximately $114bn; management’s preliminary view is “not too far.” O2 models $112.562bn, 1.3% lower. Management also says the budget is unfinished, so $114bn is not exact guidance. | Rejected | No | Estimate if forced literally: O2 −$0.33; weighted −$0.16; other outcomes not affected because $114bn is a central estimate. |
| C3 | Outside discrepancy | Henry Fund, medium-quality transparent academic report, values JPM at $347.16 using 9.05% cost of equity, ten years, 3% growth and 14.4% terminal ROE. Its report predates 3Q26 and uses different cash flows. | Rejected | No | Exact diagnostic gap: weighted +$56.12. O1–O7 effects cannot be allocated because it provides no matching outcomes. |
| C4 | Outside discrepancy | Kaamos, lower-quality independent research, reports $319 FCFE and publishes $340 after scenario/method adjustments. Primary evidence supports its topics—capital-markets cyclicality, capital retention and credit—but not its buyback denominator, $20bn excess-capital add-on or discretionary valuation cushion. | Partly confirmed | No | Exact diagnostic gaps: FCFE +$27.96; published value +$48.96. Outcome effects cannot be allocated. |
| C5 | Outside discrepancy | Vireo, lower-quality independent research, reports $325.28 from residual income and $322.77 blended. Its 18.5% terminal ROTCE is above management’s 17% through-cycle target, and its 4.5% perpetual growth materially exceeds most model outcomes. | Partly confirmed | No | Exact diagnostic gaps: residual-income +$34.24; blended +$31.73. No outcome allocation is available. |
| C6 | Outside discrepancy | FPI, low-quality hybrid research, reports $434.46 from 50% DCF, 30% peer valuation and 20% analyst consensus. The DCF schedules are undisclosed and the latter two legs are prohibited model inputs. | Rejected | No | Exact diagnostic gap: weighted +$143.42. Per-outcome effects cannot be computed. |
| C7 | Outside discrepancy | A current detailed Morningstar analyst report and valuation assumptions were inaccessible; the public quote page exposed neither. | Unresolved | No | Cannot compute because the current fair value, cash flows and conventions are unavailable. |
| C8 | Outside discrepancy | Kaamos and Vireo expect record Markets activity to normalize; O2 still grows aggregate CIB revenue. Primary 3Q26 evidence is mixed: Markets revenue rose 15%, Equities 49%, but Fixed Income fell 4% and management said activity moderated. [3Q26 release, CIB results](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/6c1f8114-1be4-4174-8292-f75bbb59bc21.pdf). | Unresolved | No | Cannot compute: outside sources do not separate Markets from other CIB revenue on the model’s dates through period 10. |

## Consensus

USD millions except EPS. Consensus EPS is derived on the model’s constant share count.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 ending 2027-11-15 | Consensus, rebased | 216,071.6 | 67,798.3 | $25.49 |
| P1 ending 2027-11-15 | Probability-weighted model | 204,642.3 | 57,300.9 | $21.54 |
| P1 ending 2027-11-15 | O2 Franchise Durability | 206,615.9 | 62,204.0 | $23.38 |
| P2 ending 2028-11-15 | Consensus, rebased | 225,932.0 | 69,989.5 | $26.31 |
| P2 ending 2028-11-15 | Probability-weighted model | 211,977.9 | 58,242.8 | $21.90 |
| P2 ending 2028-11-15 | O2 Franchise Durability | 214,767.7 | 64,200.6 | $24.14 |

## Gaps

Positive means consensus exceeds O2. Components add to the net-income gap.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 ending 2027-11-15 | +$5,594.3m | +$466.9m: pro-rata 2026 Visa/equity gains net of the securities loss | +$2,660.1m | +$2,467.2m |
| P2 ending 2028-11-15 | +$5,788.8m | $0 | +$3,337.4m | +$2,451.5m |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| 2027 NII ex-Markets around $107bn | O1, O2, O3 | **Under-argued:** primary management target was weighed, but the model does not expose NII separately. | Would require a revenue-component schedule; direction is consistent with O1/O2. |
| 2027 expense around $114bn | O1, O2, O3 | Weighed and checked. O2 is $112.562bn and management described $114bn only as preliminary consensus “not too far” from its view. | Literal adoption lowers O2 about $0.33 and weighted value about $0.16. |
| Capital-markets normalization | O1, O2, O6 | **Under-argued:** model forecasts aggregate CIB rather than Markets, IB, Payments and Securities Services separately. | A verified Markets decline would lower early O1/O2 CIB growth and could increase O6 probability, but current primary evidence is mixed. |
| Agentic-AI deposit and advice disintermediation | O4 | Fully weighed. Management identifies yield-seeking flows and fintech experience as real pressures but rejects an immediate cliff. [3Q26 transcript, pp. 2 and 11–12](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf). | Already defines O4; no new outcome. |
| AI productivity and investment cost | O1, O2, O4 | Fully weighed. Management says financial-statement benefits are not yet observable and expenses remain budget-sensitive. | Conditions margins and probabilities already assigned. |
| Reduced buybacks and organic capital deployment | O1, O3 | Fully weighed. Management says the reduction principally reflects attractive organic deployment and dry powder, not current capital distress. [3Q26 transcript, pp. 4–5](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf). | Already distinguishes compounding from capital constraint; no share-count accretion under model policy. |
| Credit tightening, PIK and weak covenants | O6 | Fully weighed. Management reports modest tightening because terms have weakened. [3Q26 transcript, p. 6](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf). | Already supports O6. |
| Basel, GSIB and liquidity rules | O3, O7 | Fully weighed. Management says liquidity can be nearer the binding constraint and final rules remain uncertain. [3Q26 transcript, pp. 13–14](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf). | Already defines O3 and conditions O7. |
| Apple Card migration | O1, O2, O6 | Fully weighed as a condition rather than a firmwide mechanism. | No separate outcome without evidence that migration results dominate the firm. |
| Management succession | O1, O2, O5 | Fully weighed as a cross-cutting execution condition; no transition date or operating break exists. | No separate outcome. |
| Controls and fair-access enforcement | O5 | Fully weighed; the prior OCC surveillance order was terminated, while newer SEC and fair-access matters support only a low-probability tail. | No new finding changes O5. |

## Bridge

Each row changes only the stated convention from the corrected $291.04 model. Effects are independent and not additive.

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---:|---|
| Henry Fund | Cost of equity 9.56% → 9.05% | +$27.02 | — |
| Henry Fund | Ten explicit periods | $0.00 by period count | Exact calendar timing differs from its fiscal-year schedule. |
| Henry Fund | Terminal growth → 3.0% | −$7.99 | — |
| Henry Fund | Translate terminal FCFE to 14.4% ROE | −$6.51 estimate | ROE and the model’s NOPAT/total-capital return are not identical measures. |
| Henry Fund | Shares 2,660.010m → rounded 2,700m | −$4.31 estimate | Outside denominator is rounded. |
| Henry Fund | Moat life | — | Not stated. |
| Kaamos | Cost of equity 9.56% → 9.65% | −$4.30 | — |
| Kaamos | Explicit horizon 10 → 4 periods | −$1.74 estimate | Assumes the next modeled cash flow becomes the first terminal receipt. |
| Kaamos | Terminal growth → 2.5% | −$14.75 | — |
| Kaamos | Shares 2,660.010m → 2,440m | +$26.24 | This is assumed FY2030 buyback accretion, prohibited in the base model. |
| Kaamos | Add $20bn excess capital | +$7.52 | JPM does not identify it as separable excess cash. |
| Kaamos | Terminal return/moat life | — | Complete compatible terminal balance sheet not disclosed. |
| Vireo | Cost of equity 9.56% → 10.09% | −$23.65 | — |
| Vireo | Explicit horizon 10 → 5 periods | +$0.11 estimate | Residual-income timing is not fully equivalent to owner cash. |
| Vireo | Terminal growth → 4.5% | +$20.31 | — |
| Vireo | Translate terminal FCFE to 18.5% ROTCE | +$4.79 estimate | Its residual-income TBV roll-forward is not fully reproducible in this model. |
| Vireo | Shares 2,660.010m → 2,658m | +$0.22 | — |
| FPI | 50% DCF / 30% peers / 20% analyst consensus | — | DCF cash flows are undisclosed; the other legs use prohibited market-relative inputs. |
| Morningstar | Current method | — | Current detailed report and assumptions inaccessible. |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Scale Compounding | 23.0% | $362.31 |
| O2 | Franchise Durability | 50.0% | $302.60 |
| O3 | Capital Constraint | 10.0% | $228.23 |
| O4 | Distribution Erosion | 7.5% | $200.91 |
| O5 | Controls Constraint | 2.0% | $187.26 |
| O6 | Credit Impairment | 7.0% | $210.99 |
| O7 | Resolution Event | 0.5% | $0.00 |
| **Weighted scenario value** |  | **100.0%** | **$291.04** |

## Change log

No outside discrepancy was adopted; therefore there are no change-log rows.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| — | O1–O7 | Unchanged | Unchanged |