# Intel Corporation — Refute stage

## Findings

The corrected probability-weighted value is **$16.34 per INTC share**, down from **$16.92**. Outcome probabilities remain unchanged.

Three findings are applied:

1. The model reported terminal return on new capital using after-interest common net income instead of NOPAT. Recalculation leaves DCF values unchanged but reveals that O2 and O3 imply terminal marginal returns of 16.34% and 19.07%, respectively, above the 9.56% hurdle.

2. The research’s Intel-specific “x86 switching-cost moat” does not support those excess returns. Intel’s own announcement says Intel and AMD are intentionally increasing compatibility, consistency and customer choice across their x86 products. The x86 ecosystem may impede Arm or new architectures, but it does not materially impede a customer from choosing AMD instead of Intel. It therefore belongs under **Support rivals can obtain**, entering product-outcome probabilities rather than terminal Intel-specific excess returns. O2 and O3 are corrected so marginal return on new capital equals `r`.

3. O5’s $9.36 billion period-1 capex conflicts with Intel’s $19.6 billion of enforceable capital commitments, a substantial majority of which is due within 12 months. I use the conservative lower bound of $9.8 billion. O5 remains worth zero because the common-equity floor already binds; its unfloored value declines by at least $0.07 per share.

Three important weaknesses remain unresolved rather than receiving invented corrections:

- O3’s $35.105 billion impairment is an unsupported one-third-of-PP&E judgment. Intel establishes that material impairment would occur, but not its amount.
- O5 lacks a liquidity-exhaustion bridge and a common-recovery waterfall capable of supporting an end-period-2 event and zero recovery.
- The flat 5.7% NCI assumption does not reflect the economics of Arizona SCIP, whose minority claim is tied to its factories rather than Intel-wide income. The necessary outcome-specific SCIP schedule is not disclosed.

All sources were retrieved November 15, 2026 at approximately 02:45 CST. Figures below are labeled **[S] sourced fact**, **[D] derived**, or **[J] judgment**.

## Sources rechecked

- **SEC, Intel Corporation, Form 10-Q for the quarter ended September 26, 2026**: financial statements pp. 3–7; Notes 2–4, 8, 11 and 14; MD&A pp. 38–43. [Filing](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)
- **SEC, Intel Corporation, 2025 Form 10-K**: strategy p. 4; MD&A; Risk Factors pp. 39–40; financial statements and manufacturing-asset notes. [Filing](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm)
- **SEC, Intel Corporation, Form 10-Q for the quarter ended June 27, 2026**: cash-flow statement pp. 6–7, used to isolate the latest quarter’s D&A and capex. [Filing](https://www.sec.gov/Archives/edgar/data/50863/000005086326000157/intc-20260627.htm)
- **Intel, Q3 2026 earnings release**: Q3 results and Q4 Business Outlook. [Release](https://www.sec.gov/Archives/edgar/data/50863/000005086326000188/q326earningsrelease.htm)
- **U.S. Treasury, Daily Treasury Par Yield Curve Rates**: November 13, 2026 row, 10-year column. [Treasury table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)
- **Aswath Damodaran, Equity Risk Premiums**: November 1, 2026 current update, trailing-12-month adjusted payout. [Damodaran update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)
- **Intel, “Intel and AMD Form x86 Ecosystem Advisory Group”**: compatibility, customer choice and standardized interfaces across Intel and AMD products, especially lines 30–50. [Intel announcement](https://www.intel.com/content/www/us/en/newsroom/news/october-2024-intel-news.html)
- **Intel, “Intel, RadixArk Collaborate to Advance Open AI Inference”**: November 12, 2026 announcement, lines 55–68. [Intel announcement](https://www.intc.com/news-events/press-releases/detail/1787/intel-radixark-collaborate-to-advance-open-ai-inference-on)

The independent calculations are in [04-refute-check.ps1](C:/Users/Dylan/projects/company-reports/INTC/INTC-20261115T074401Z-f01d/workings/04-refute-check.ps1). Its decimal test returned `0.1 + 0.2 = 0.3`.

## Rate, security and probability check

The valuation date remains **November 15, 2026**. The security is Intel Corporation common stock, par value $0.001, trading as **INTC on the Nasdaq Global Select Market** [S; latest 10-Q cover and October 29 Form 8-K].

`r = 5.15% Treasury + 4.41% implied ERP = 9.56%` exactly [S, D]. The independent discount-factor calculation gives:

`1.0956^10 = 2.491840475098`.

The 18% + 32% + 25% + 20% + 5% probabilities sum to exactly `1.000000000000`. The outcome partition remains mutually exclusive: default/restructuring first, then external Foundry scale, product-led IDM, prompt fab-lite reset, and residual capital drag. I found no primary evidence requiring an omitted sixth mechanism or a probability change.

## Trailing baseline recheck

USD millions. Each TTM amount is `FY2025 + YTD2026 − YTD2025`.

| Line | FY2025 | YTD2026 | YTD2025 | TTM | Status |
|---|---:|---:|---:|---:|---|
| Revenue | 52,853 | 46,218 | 39,179 | **59,892** | [D] confirmed |
| Net income attributable to Intel | (267) | (11,441) | 324 | **(12,032)** | [D] confirmed |
| Depreciation and amortization | 11,706 | 9,592 | 8,679 | **12,619** | [D] confirmed |
| Gross capex | 17,672 | 11,834 | 13,651 | **15,855** | [D] confirmed |
| Core working-capital investment | (498) | 1,117 | (413) | **1,032** | [D] confirmed |
| Tax working-capital investment | 995 | 405 | 1,196 | **204** | [D] confirmed |
| Other asset/liability investment | 1,250 | 1,749 | 1,423 | **1,576** | [D] confirmed |
| SBC expense | 2,434 | 1,894 | 1,896 | **2,432** | [D] confirmed |

The policy owner-cash bridge also reproduces:

`$(12,032) NI + $12,619 D&A − $15,855 capex − $1,032 core WC − $204 tax WC − $1,576 other investment + $4,000 net borrowing = $(14,080) million` [D].

SBC is already expensed in net income and is not added back. The TTM net loss includes substantial non-recurring items, notably the $3.9 billion Mobileye goodwill impairment and the escrow-share derivative loss; the forward schedules correctly do not perpetuate those non-operating/noncash items [S; 10-Q Notes 6, 10 and 13].

## Period-1 audit and corrected bridges

The latest-quarter annualized observations reproduce as follows [D]:

| Metric | Q4 guidance/comparable | Q3 annualized run rate |
|---|---:|---:|
| Revenue | $60–$64bn; midpoint $62bn | $66.052bn |
| Gross margin | 37.1% | 43.0% |
| Gross capex | None | $16.876bn |
| D&A | None | $12.928bn |
| Tax | 31% GAAP; 11% non-GAAP | 11.6% actual |

The model’s O1–O3 revenue paths exceed the Q4 annualized midpoint by more than 2%, but the cited DCAI demand, supply additions and outcome-specific product assumptions provide the required justification. O5 is more than 10% below the latest run rate, consistent with its customer caution and financing-failure mechanism.

The capex exception is O5. Intel states that capital commitments are enforceable and legally binding, total $19.6 billion, and have a substantial majority due within 12 months [S; 10-Q Note 14, p. 24]. Therefore period-1 capex cannot be only $9.36 billion before the modeled end-period-2 restructuring. The corrected evidence-backed lower bound is **at least $9.8 billion** [D]; “substantial majority” implies the actual minimum is higher.

| Outcome | NI common | D&A | Capex | ΔWC | Other reinvestment | Net borrowing | Period-1 owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 4.00 | 13.00 | (30.00) | (0.49) | (2.25) | 6.97 | **(8.78)** |
| O2 | 3.09 | 13.00 | (28.00) | (0.43) | (2.25) | 6.24 | **(8.35)** |
| O3 | 2.09 | 13.00 | (24.00) | **+0.40** | (4.00) | 5.15 | **(7.35)** |
| O4 | (0.09) | 13.00 | (30.00) | (0.66) | (3.00) | 7.29 | **(13.46)** |
| O5 corrected lower bound | (8.78) | 11.70 | **≤(9.80)** | — | (1.17) | — | **≤(8.05)** |

USD billions; [D]. O5’s original owner cash was $(7.61) billion.

## Competitive-advantage correction

| Item tested | Previous classification | Refute conclusion | Terminal implication |
|---|---|---|---|
| Intel client x86 compatibility and qualification | Structural switching-cost moat, CCPG | **Not a company-specific moat — Support rivals can obtain.** Intel and AMD jointly promote consistent, compatible implementations and customer choice across their x86 products. It remains evidence favoring x86 demand versus Arm, but not captivity to Intel. | Cannot support Intel-specific terminal RONIC above `r`. |
| Intel server x86 compatibility and qualification | Structural switching-cost moat, DCAI | **Same reclassification.** Migration from Intel to a different architecture may be costly, but migration to AMD retains the x86 ecosystem and is deliberately being made more consistent. | Cannot support O2/O3 excess returns. |
| Issued patents and trade secrets | Protected IP, time-boxed | Classification retained. The research did not establish a portfolio-wide expiry horizon beyond period 10. | Cannot be assumed to support perpetual excess returns. |
| Secure Enclave/RAMP-C | Regulatory/reimbursement standing, Foundry, time-boxed | Retained. It is funded/validated government standing rather than recurring commercial leading-edge scale. | Too time-boxed and segment-limited to support O2/O3 terminal excess returns. |
| Installed fabs and packaging | Efficient scale, Foundry, outcome-dependent | Retained only in O1 if external utilization becomes economic. | O1’s 7.61% marginal return is already below `r`; no correction needed. |

The November 12 RadixArk announcement adds open-source software optimization but discloses no price, purchase minimum, backlog or wafer commitment. It is product-merit evidence within O2, not a moat or a new outcome [S; Intel release, lines 55–68].

## Terminal-return correction

The model originally divided terminal net investment by common net income. The required measure is:

`terminal reinvestment rate = terminal net operating investment / terminal NOPAT`

`implied return on new capital = g / reinvestment rate`.

| Outcome | Terminal NOPAT | Net investment | Reinvestment rate | Implied RONIC | NOPAT / terminal ending IC | Original value | Corrected value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 23.644 | 7.771 | 32.868% | **7.606%** | 9.193% | 28.419 | **28.419** |
| O2 | 14.010 | 2.144 | 15.304% | **16.336%** | 6.910% | 21.892 | **20.853** |
| O3 | 10.863 | 1.424 | 13.109% | **19.071%** | 6.122% | 18.710 | **17.741** |
| O4 | 5.130 | 2.497 | 48.674% | **4.109%** | 2.226% | 0.590 | **0.590** |

USD billions except percentages and per-share values; [D].

Because no structural Intel-specific moat remains to support O2/O3 returns above 9.56%, terminal reinvestment is corrected to:

`required net investment = terminal NOPAT × g / r`.

| Outcome | Required net investment | Increment over model | Owners’ 64.704309% share | Signed per-share effect |
|---|---:|---:|---:|---:|
| O2 | 3.663606 | 1.519617 | 0.983258 | **$(1.039254)** |
| O3 | 2.840779 | 1.416741 | 0.916692 | **$(0.968898)** |

The owner share equals `1 − L`; the remaining 35.295691% is financed through terminal net borrowing. Each owner-cash reduction is capitalized at `r − g` and discounted by the period-10 factor of 2.491840475098 [D].

## Balance-sheet, financing and fade tests

Opening invested capital and financing reproduce exactly:

`$3.590bn NWC + $105.314bn PP&E + $33.136bn other net operating assets = $142.040bn invested capital`.

`L = $50.134bn debt / $142.040bn = 35.295691%` [D; 10-Q balance sheet p. 5 and Note 11].

For O1–O4, every annual balance-sheet roll-forward satisfies:

`ending IC = opening IC + cumulative net investment − cumulative impairment`

with a maximum computational residual below $0.001 million. O3 balances only after the $35.105 billion impairment is treated as a direct reduction of PP&E and book equity. The amount remains a judgment: Intel says a 14A exit would cause “significant material impairments,” but supplies no amount [S; 2025 10-K Risk Factors pp. 39–40].

Holding terminal ratios at period-5 levels produces:

| Outcome | Modeled terminal-fade value | Period-5-ratios value | Effect |
|---|---:|---:|---:|
| O1 | 28.42 | 22.94 | (5.48) |
| O2 | 21.89 | 18.83 | (3.06) |
| O3 | 18.71 | 17.64 | (1.07) |
| O4 | 0.59 | 0.00 | (0.59) |

These are large sensitivities, particularly O1, but the fades are disclosed and arithmetically correct. The correction instead removes only unsupported terminal excess returns in O2/O3.

## Ownership and distress limitations

Arizona SCIP is 49% minority owned. Intel reports that contributions and distributions generally follow proportional ownership, that the production contract requires minimum utilization, and that $14.7 billion of SCIP assets were in service at September 26 [S; 10-Q Note 3, pp. 11–12]. Q3 NCI attributable to Arizona SCIP was $197 million, compared with total quarterly NCI of $200 million.

The model instead assigns NCI as 5.7% of consolidated positive income and zero during consolidated losses. That relationship is not contractual and can fail when Arizona SCIP earns income while other Intel operations lose money. The direction is likely unfavorable to common owners in O4/O5, but the precise effect cannot be calculated without Arizona factory revenue, costs, depreciation, distributions and penalty terms by outcome. No unsupported replacement schedule is applied.

O5’s modeled first-two-period owner-cash deficit is $14.37 billion before the capex correction and at least $14.81 billion afterward. Intel reported $54.005 billion of cash and short-term investments, $15 billion of undrawn revolvers and no revolver borrowings [S; 10-Q Liquidity and Capital Resources, pp. 42–43]. The outcome can still occur if product losses and commitments worsen, but the model does not demonstrate why liquidity is exhausted precisely at the end of period 2 or why common recovery is zero despite $114.914 billion of filed common book equity. An explicit claim waterfall—asset haircuts, operating liabilities, debt, SCIP/NCI claims, incentive recapture, contract rejection costs and sale proceeds—is required to resolve the value. The current zero remains an unresolved judgment rather than a verified recovery calculation.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | Terminal reinvestment and RONIC used after-interest common NI rather than NOPAT. Recalculation gives O1 7.61%, O2 16.34%, O3 19.07% and O4 4.11%. Correct the displayed return metrics and use them for the moat test. | Confirmed | Yes | O1 $0.00; O2 $0.00; O3 $0.00; O4 $0.00; O5 $0.00; weighted $0.00. |
| **R2** | Assumption | The claimed Intel x86 switching moat is shared with AMD. Intel’s own x86 advisory-group announcement says the companies are increasing compatibility, standardized interfaces and customer choice across Intel and AMD products. Reclassify it as **Support rivals can obtain** and cap unsupported terminal marginal returns at `r`. | Confirmed | Yes | O1 $0.00; O2 **$(1.04) estimate**; O3 **$(0.97) estimate**; O4 $0.00; O5 $0.00; weighted **$(0.57) estimate**. |
| **R3** | Assumption | O3 writes down exactly one-third of opening PP&E, $35.105bn. Intel supports a material impairment on a 14A exit but supplies no amount. Retain only as a labeled balance-sheet judgment; do not treat the resulting book-return statistic as sourced. | Unresolved | No | O3 DCF $0.00 and weighted $0.00 because the noncash impairment is excluded from owner cash; the correct book-IC and book-return effect cannot be computed. |
| **R4** | Assumption | O5 period-1 capex of $9.36bn is below the minimum implied by $19.6bn of enforceable commitments with a substantial majority due within 12 months. Raise the period-1 lower bound to $9.8bn. | Confirmed | Yes | O5 reported value $0.00 because the floor binds; **unfloored effect ≤$(0.07), lower bound**; weighted reported effect $0.00. |
| **R5** | Assumption | O5 does not reconcile its end-period-2 event and zero recovery to current liquidity, revolvers, maturities, asset haircuts or senior claims. Recommend an explicit liquidity and recovery waterfall. | Unresolved | No | O5 and weighted effects cannot be computed without an event date and claim waterfall. |
| **R6** | Assumption | Flat NCI equal to 5.7% of positive consolidated NI does not reproduce Arizona SCIP’s asset- and contract-based minority claim and incorrectly forces NCI to zero during consolidated losses. | Partly confirmed | No | Direction likely negative in O4/O5; effects on O1–O5 and weighted value cannot be computed without an Arizona SCIP operating/distribution schedule. |
| **R7** | Outside discrepancy | The November 12 RadixArk collaboration was not separately modeled, but it discloses no purchase minimum, revenue, margin, backlog or Foundry commitment. Treat it as product-merit evidence inside O2, not a new outcome or valuation input. | Rejected | No | O1–O5 and weighted value $0.00. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 External scale | $28.418597 | **$28.418597** |
| O2 Product engine | $21.892361 | **$20.853107** |
| O3 Fab-lite reset | $18.710389 | **$17.741491** |
| O4 Capital drag | $0.589957 | **$0.589957** |
| O5 Forced restructuring | $0.000000; unfloored $(2.338029) | **$0.000000**; corrected unfloored **≤$(2.412705)** |
| **Probability-weighted** | **$16.916491** | **$16.341706** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | External scale | 18% | **$28.42** |
| O2 | Product engine | 32% | **$20.85** |
| O3 | Fab-lite reset | 25% | **$17.74** |
| O4 | Capital drag | 20% | **$0.59** |
| O5 | Forced restructuring | 5% | **$0.00** |
|  | **Probability-weighted value** | **100%** | **$16.34** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1–O4 | Unchanged | No value change; terminal RONIC disclosure corrected to NOPAT |
| R2 | O2 | 32% → 32% | **$21.89 → $20.85** |
| R2 | O3 | 25% → 25% | **$18.71 → $17.74** |
| R2 | Weighted | 100% → 100% | **$16.92 → $16.34** |
| R4 | O5 | 5% → 5% | **$0.00 → $0.00**; unfloored $(2.34) → ≤$(2.41) |