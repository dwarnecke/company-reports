# Adobe Inc. — Refute Stage

**Valuation date:** November 24, 2026.

`[S]` denotes a sourced figure, `[D]` a derivation, and `[J]` a judgment. All online sources were retrieved November 24, 2026. Calculations use decimal arithmetic and repeated discount-factor division in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261124T201946Z-3ff8/workings/04-refute-recompute.ps1).

## Conclusion

One assumption finding is confirmed and applied. The explicit forecast allowed net investment to fall to approximately zero or below by period 10, immediately before the terminal formula required substantial continuing reinvestment. The terminal formula itself was correct; the fade into it was not economically continuous.

Correcting periods 6–10 so net investment converges to the terminal relationship reduces probability-weighted fair value from **$377.33 to $369.93 per share**. Using unrounded outcome values, the effect is **−$7.4054**, reported as **−$7.41 per share**. Outcomes, probabilities, revenue paths, margins, `r`, `g`, terminal `R`, shares and excess assets are unchanged.

No post-valuation evidence can exist within the review period because the retrieval date and valuation date are the same. An as-of-cutoff review of the [SEC Adobe filing index](https://www.sec.gov/edgar/browse/?CIK=796343&owner=exclude) and Adobe’s newsroom found no later-dated filing or issuer announcement requiring another change.

## Baseline reconstruction

The TTM bridge was independently rebuilt as:

`FY2025 + nine months FY2026 − nine months FY2025`.

The source statements are [Adobe FY2025 Form 10-K, Item 8, Consolidated Statements of Income and Cash Flows](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm) and [Adobe Q3 FY2026 Form 10-Q, Part I Item 1, Condensed Consolidated Statements of Income and Cash Flows](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm).

| Baseline line | Independently re-derived |
|---|---:|
| Revenue | $25,970 [D] |
| Operating income | $9,271 [D] |
| Normalized operating income | $9,458 [D] |
| Net income | $7,284 [D] |
| D&A | $766 [D] |
| Capex | $214 [D] |
| Operating working-capital investment | $(498) [D] |
| Other reinvestment | $1,558 [D] |
| SBC expense | $2,073 [D] |
| Cash from operations | $10,806 [D] |
| Net investment | $508 [D] |
| Owner cash flow before borrowing | $6,776 [D] |
| Model-convention net borrowing, `L × net investment` | $241.95 [D] |
| Owner cash flow with model-convention borrowing | $7,017.95 [D] |

Normalized operating income adds back the separately disclosed $92 loss contingency, $70 goodwill impairment and $25 acquisition expense. The relevant source is the [Q3 10-Q, Note 16, Segment Information, reconciliation of consolidated GAAP to management measures](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm). No normalized net-income figure is substituted because item-specific tax effects were not disclosed.

SBC remains inside operating expense and is never added back. The historical owner-cash-flow check uses reported net income for that reason.

## Constants and arithmetic checks

The discount rate remains correct:

- Nominal 10-year Treasury: **4.92% [S]**, November 23, 2026 row, 10-year column in the [U.S. Treasury Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- U.S. implied equity risk premium: **4.41% [S]**, November 1, 2026 trailing-12-month adjusted-payout entry in [Damodaran’s Implied Equity Risk Premium update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- `r = 0.0492 + 0.0441 = 0.0933`, or **9.33% [D]**, with no rounding in the addition.

The remaining constants also reproduce:

- Diluted shares: **389.0 million [J]**. Adobe reported 389.2 million actual shares outstanding and a 395.5 million latest-quarter diluted average, while management’s Q4 target used approximately 389 million. See [Q3 10-Q cover and Note 12](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm) and [Q3 earnings release, Q4 target assumptions](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm).
- Excess assets: `$5,639 cash and short-term investments − $340 Topaz consideration − $532.02 minimum operating cash = $4,766.98 [D]`. Balance-sheet cash is from the [Q3 10-Q, Part I Item 1, Condensed Consolidated Balance Sheets](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm); the approximate transaction price is from Note 13. The 2% minimum-cash assumption remains `[J]`.
- Opening debt: **$6,363 [S]**; book equity: **$11,764 [S]**.
- `L = $6,363 / ($6,363 + $11,764 − $4,766.98) = 47.627174% [D]`.
- Probabilities sum to **1.00 [D]** without rescaling.

The independent uncorrected reconstruction matched all four model values and all sixteen original sensitivities to the cent. It also confirmed:

- period-end cash-flow timing and ten successive discount factors;
- interest on opening debt;
- the owner-cash-flow formula;
- terminal discounting after period 10;
- the period-11 formula `(g/R) × NOPAT`;
- the debt and operating-equity roll in every year; and
- zero difference in every balance-sheet and equity-roll check.

Thus no arithmetic, copying, discounting or terminal-formula error was reproduced.

## Period 1 and forecast endpoints

Management’s FY2026 guidance midpoints—$26,601 total revenue, $18,257 Creative & Marketing Professionals, and $7,480 Business Professionals & Consumers—were correctly used as the launch base. See [Adobe Q3 FY2026 earnings release, Financial Targets, FY2026 and Q4 tables](https://www.sec.gov/Archives/edgar/data/796343/000079634326000147/adbeex991q326.htm).

| ID | Period-1 revenue | Growth from guidance base | Period-1 owner cash flow | Period-10 growth | Period-10 margin |
|---|---:|---:|---:|---:|---:|
| A | $30,188.5 [D] | 13.49% | $8,643.8 [D] | 4.95% | 38.0% |
| B | $28,809.6 [D] | 8.30% | $8,311.5 [D] | 3.92% | 34.0% |
| C | $28,360.8 [D] | 6.62% | $6,595.5 [D] | 4.23% | 28.0% |
| D | $25,794.6 [D] | (3.03%) | $5,610.7 [D] | 1.89% | 18.0% |

Outcome A starts from the latest 13% Creative & Marketing Professionals and 16% Business Professionals & Consumers growth rates. B and C deliberately assume weaker monetization or mix, while D’s decline is the defining consequence of workflow captivity failing. These are outcome assumptions, not unexplained departures from guidance.

Every period-10 growth rate is within two percentage points of `g = 3.5%`. The long-run growth judgment remains below the 4.04% compound cross-check from the Federal Reserve’s 2.0% long-run real growth and 2.0% inflation medians. See [Federal Reserve, September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm).

## Confirmed reinvestment-fade finding

The original period-11 terminal calculations correctly used:

`period-11 net investment = (g / R) × period-11 NOPAT`.

The defect arose immediately before that calculation. Period-10 net investment was negative in A and B and minimal in C and D, after which period-11 investment jumped by $1.1–$3.4 billion. That contradicts the stated objective of fading operating ratios toward a sustainable terminal state.

| ID | P5 other-reinvestment ratio | Original P10 ratio | Original P10 net investment | Corrected P10 ratio | Corrected P10 net investment | P11 net investment |
|---|---:|---:|---:|---:|---:|---:|
| A | 2.00% | 1.00% | $(84.2) | 5.6406% | $3,162.8 | $3,273.5 |
| B | 0.60% | 0.50% | $(488.6) | 7.7429% | $2,865.9 | $2,966.2 |
| C | 3.50% | 1.50% | $159.2 | 7.5389% | $3,063.5 | $3,170.7 |
| D | 1.00% | 0.50% | $65.0 | 5.4704% | $1,154.3 | $1,194.7 |

For each outcome, corrected period-10 net investment is set to:

`(g / R) × period-10 NOPAT`.

The period-10 other-reinvestment ratio is the residual needed after unchanged capex, D&A and working-capital investment. That ratio is approached linearly from the original period-5 ratio over periods 6–10. Consequently, period-11 investment is 3.5% above period 10 when revenue and NOPAT grow at `g`, eliminating the discontinuity.

This residual represents aggregate economic reinvestment—acquisitions, bought intangibles, contract assets, internally developed software or other capital needed to support terminal growth—not a prediction that Adobe will spend each amount solely on acquisitions. Adobe expenses most R&D and does not separately disclose interim additions to internally developed software or contract-acquisition assets, so the composition cannot be established from the filings. This is the principal limitation of the correction.

All revenue, margin, D&A, capex, working-capital, tax, `R`, financing, probability, share-count and excess-asset assumptions remain unchanged.

## Outcome and probability challenge

The four outcomes remain causally distinct:

- **A — Content Platform:** AI increases content volume and Adobe captures incremental value through editable assets, governance, workflow orchestration and measurement.
- **B — Professional Stronghold:** AI becomes a defensive standard feature, without creating a distinct incremental profit pool.
- **C — Enterprise Pivot:** creative pricing power weakens while enterprise data and orchestration become the company’s incremental economic center.
- **D — Workflow Unbundling:** both creative and enterprise workflow barriers fail as agents, free suites and interoperable tools disintermediate Adobe.

A and B are not merely optimistic and pessimistic estimates of the same cause: they differ on whether AI creates an incremental monetizable workflow layer. C changes the company’s economic center, and D requires the failure of the barriers assumed to hold in A–C.

Adobe’s November MAX architecture supports both sides: external models and agents can increase Adobe workflow usage or reduce Adobe’s control of the interface. See [Adobe, “Adobe Powers the New Era of Creativity and Marketing with AI,” November 10, 2026](https://news.adobe.com/news/2026/11/adobe-powers-new-era-of-creativity). Figma’s filing likewise identifies AI infrastructure cost, interoperability and easier file conversion as both growth opportunities and switching-cost threats. See [Figma Q3 FY2026 Form 10-Q, Part I Item 2, MD&A, and Part II risk-factor updates](https://www.sec.gov/Archives/edgar/data/1579878/000162828026070272/fig-20260930.htm).

Default, liquidation or restructuring remains an unsupported separate outcome. Adobe had $10,806 of TTM CFO, $5,639 of cash and short-term investments, approximately $761 of net debt at par before Topaz, and staggered note maturities. See [Adobe Q3 10-Q, cash-flow statement and Note 14, Debt](https://www.sec.gov/Archives/edgar/data/796343/000079634326000156/adbe-20260828.htm). Financial distress remains a remote severe tail of D rather than an independently evidenced cause.

The probability rationales contain evidence for and against each outcome and sum to one. No sourced contradiction supports changing them.

## Moat and persistence challenge

No terminal return above `r` rests solely on brand, scale, market size, spending or cash:

| ID | Terminal `R` | Moat gate tested | Size and benchmark test | Result |
|---|---:|---|---|---|
| A | 22.95% | End-to-end create/manage/measure workflow plus professional and document captivity | Spans the company’s main customer groups; equals, rather than exceeds, the sector benchmark | Holds within A |
| B | 15.00% | Professional creative captivity and Acrobat/PDF workflow position | Legacy Digital Media was 74.25% of FY2025 revenue; `R` is well below the sector benchmark | Holds within B |
| C | 12.00% | Enterprise implementation and integrated-data captivity | Digital Experience was 24.67% of FY2025 revenue; that share would need a 20.15% return if all other capital earned only `r` | Holds within C |
| D | 9.33% | None | Policy correctly sets `R = r` | Holds |

The segment-size inputs come from [Adobe FY2025 Form 10-K, Note 17, Segment and Geographic Information](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm). The 20.15% C calculation is below the cited 22.95% normalized ten-year system/application-software ROIC, and C assumes the enterprise share expands. See [Damodaran, Return on Capital by Sector, January 2026, Software (System & Application) row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html).

The period-10 margins also remain supportable as outcome judgments:

- A’s 38% is between the 32.98% software-sector margin and Microsoft’s 46.78%.
- B’s 34% is close to the software-sector benchmark.
- C’s 28% lies between Salesforce’s 20.06% and the sector benchmark.
- D’s 18% is below Salesforce and does not require a moat.

Sources are [Damodaran, Margins by Sector, Software (System & Application) row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/margin.html), [Microsoft FY2026 Form 10-K, Item 7, revenue and operating income](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm), and [Salesforce FY2026 Form 10-K, Item 7 and Consolidated Statements of Operations](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm).

Adobe itself warns that entry barriers can be limited, product cycles are short, and rivals can bundle or price aggressively. See [Adobe FY2025 Form 10-K, Item 1A, Competition](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm). That evidence is already represented by D and by the outcome-dependent classification of the A and C barriers. It does not prove that those barriers have already failed.

## Other economics and limitations

- The 2% minimum operating-cash assumption is not supported by a disclosed Adobe requirement. Adobe also does not disclose trapped cash or post-Q3 operating cash and repurchase movements. No primary source establishes a better replacement, so the objection is rejected rather than resolved with an invented amount.
- The approximately $340 Topaz adjustment is the only known post-quarter cash movement applied. Final consideration and purchase accounting were unavailable.
- Fixed shares follow the model-stage policy. They give no value to future repurchases despite Adobe’s large authorization, but also avoid assuming repurchases can occur without consuming cash.
- Working-capital ratios are driven heavily by deferred-revenue financing. Each outcome fades that benefit differently; the independent balance-sheet roll confirms the accounting identities, but the customer-level billing and retention data needed to validate those long-run ratios are not disclosed.
- Book and cash taxes remain approximated by 22.5% in period 1 and 22% thereafter. Adobe’s credit carryforwards, R&D tax treatment and geographic income mix could cause actual cash taxes to differ.
- The terminal values remain highly sensitive to `r`, moat persistence and the economic-reinvestment residual. The corrected sensitivity table retains that uncertainty.
- All corrected equity values are positive, so the zero floor does not bind; corrected values equal unfloored values.

## Corrected valuation mechanics

| ID | P11 net investment | P11 owner cash flow | Terminal value | PV periods 1–10 | PV terminal value | Excess assets | Corrected value/share |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | $3,273.5 | $19,461.5 | $333,817.3 | $89,278.6 | $136,809.2 | $4,766.98 | $593.46 |
| B | $2,966.2 | $10,890.4 | $186,799.1 | $61,123.6 | $76,556.4 | $4,766.98 | $366.19 |
| C | $3,170.7 | $8,820.0 | $151,287.0 | $45,816.1 | $62,002.4 | $4,766.98 | $289.42 |
| D | $1,194.7 | $2,254.2 | $38,665.4 | $18,888.4 | $15,846.3 | $4,766.98 | $101.55 |

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | Period-10 net investment of $(84.2), $(488.6), $159.2 and $65.0 did not converge toward the model’s own `(g/R) × NOPAT` terminal economics, producing an unsupported period-11 reinvestment cliff; independently reproduced from the model drivers in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/ADBE/ADBE-20261124T201946Z-3ff8/workings/04-refute-recompute.ps1). | Confirmed; applied | **$(7.41)** |
| R2 | Calculation error | A suspected baseline, owner-cash-flow, timing, discounting, terminal-formula or balance-sheet error was not reproduced: the independent decimal reconstruction matched all four original values and sixteen sensitivities to the cent and zeroed every balance and equity roll; Adobe filings, Treasury and Damodaran sources cited above. | Rejected | $0.00 |
| R3 | Assumption | A suspected overlap or missing outcome is not supported because A monetizes incremental AI workflow value, B treats AI as defensive, C changes Adobe’s economic center, D requires moat failure, and present liquidity leaves default as a severe tail of D; Adobe Q3 release, Q3 10-Q and MAX release cited above. | Rejected | $0.00 |
| R4 | Assumption | A suspected unsupported moat, margin or above-`r` terminal return is not established because A–C condition their returns on identified barriers, the relevant businesses are large enough to carry the returns, the margins fit cited peer ranges, and D correctly uses `R = r`; Adobe Note 17, Damodaran, Microsoft and Salesforce sources cited above. | Rejected | $0.00 |
| R5 | Assumption | The 2% minimum-cash rule may misstate excess assets, but Adobe discloses neither required nor trapped cash and no primary evidence establishes a replacement; Adobe Q3 10-Q, Part I Item 1 and liquidity discussion. | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Content Platform | $601.84 | $593.46 |
| B — Professional Stronghold | $375.07 | $366.19 |
| C — Enterprise Pivot | $297.21 | $289.42 |
| D — Workflow Unbundling | $104.61 | $101.55 |
| Probability-weighted fair value | $377.33 | **$369.93** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $719.04 | $504.75 | $564.69 | $618.32 |
| B | $437.22 | $315.83 | $340.60 | $371.61 |
| C | $346.61 | $248.96 | $258.43 | $284.63 |
| D | $114.68 | $91.75 | $88.95 | $90.22 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Content Platform | 0.30 | $593.46 |
| B | Professional Stronghold | 0.35 | $366.19 |
| C | Enterprise Pivot | 0.15 | $289.42 |
| D | Workflow Unbundling | 0.20 | $101.55 |
| — | Probability-weighted fair value | **1.00** | **$369.93** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.30 → 0.30 | $601.84 → $593.46 |
| R1 | B | 0.35 → 0.35 | $375.07 → $366.19 |
| R1 | C | 0.15 → 0.15 | $297.21 → $289.42 |
| R1 | D | 0.20 → 0.20 | $104.61 → $101.55 |