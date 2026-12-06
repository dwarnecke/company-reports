# ExxonMobil (XOM) — Refute stage

## Findings

The Model stage was wrong in two valuation-relevant places:

1. It used management’s cash-capex guidance as PP&E capex and then deducted investments and advances again as “other reinvestment.” Correcting that double count raises the weighted value by $0.46 per share.
2. O2’s terminal capital fade assumed a 29.77% return on new capital after the first correction, supported by a “process-power moat” that the Research stage had not established. Retaining the stated 8% PP&E-capex/revenue ratio lowers O2 by an estimated $7.80 and the weighted value by $0.94.

A third calculation error understated terminal RONIC by deducting noncontrolling interests from NOPAT, but it did not affect cash flow or per-share values.

Together, the applied findings change the probability-weighted value from $128.72 to **$128.24 per share**. Outcomes and probabilities are unchanged.

`[S]` denotes sourced fact, `[D]` a reproduced calculation, and `[J]` a judgment.

### R1 — Cash capex was counted twice

ExxonMobil defines cash capex as PP&E additions plus additional investments and advances plus other qualifying investing activities, less NCI project contributions. In 9M 2026, for example, $20.175 billion of PP&E additions plus the other components produced total cash capex of $19.976 billion. [ExxonMobil, Q3 2026 Form 10-Q, MD&A “Cash Capital Expenditures,” pp. 22–23](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0002115436-26-000020/xom-20260930.htm). The same definition and a $28.997 billion reconciliation appear in the [2025 Form 10-K, p. 35](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0000034088-26-000045/xom-20251231.htm).

The model instead:

- Used the $27–29 billion 2026 cash-capex guidance, or the $28–32 billion 2027–2030 cash-capex target, as the schedule’s PP&E capex; and
- Separately deducted modeled investments and advances.

That overstated owner-funded reinvestment. I corrected PP&E capex to `cash capex − other reinvestment`, while retaining the cash-capex totals and all operating assumptions.

[D] Per-share effects:

| Outcome | Original | After R1 | Effect |
|---|---:|---:|---:|
| O1 | $145.8375 | $146.1704 | **+$0.33** |
| O2 | 245.6451 | 246.5564 | **+0.91** |
| O3 | 98.2748 | 98.5671 | **+0.29** |
| O4 | 56.5449 | 57.1615 | **+0.62** |
| O5 | 29.8119 | 30.8382 | **+1.03** |
| Probability-weighted | 128.7234 | 129.1794 | **+$0.46** |

### R2 — O2’s terminal fade relied on an unestablished moat

Before correction, O2’s terminal incremental RONIC was 28.31%. Correctly measuring consolidated NOPAT and applying R1 raises it to 29.77%.

The Model stage justified that return partly with an “outcome-dependent process-power moat.” The Research-stage moat table did not establish such a moat. It classified the contiguous Permian acreage as an outcome-dependent cornered resource, while the technology benefit still required well-cohort validation.

Management reports early recovery improvement of “about 20%” from lightweight proppant, but also frames the broader recovery goal as a prospective technology pipeline. [ExxonMobil, “ExxonMobil raises its 2030 Plan,” Upstream section, December 9, 2025](https://corporate.exxonmobil.com/news/news-releases/2025/1209-exxonmobil-raises-2030-plan-transformation). The 2025 10-K reports more than 8,000 active patents but says no segment depends materially on an individual patent, trade secret, licence or concession; it does not identify protection or expiry for the recovery technology. [ExxonMobil 2025 Form 10-K, Item 1, p. 2](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0000034088-26-000045/xom-20251231.htm).

[J] I therefore retained O2’s technology-breakout volumes and margins but removed the unsupported capital-efficiency fade. PP&E capex remains at the model’s stated pre-fade 8% of revenue through periods 8–10 and terminal year. This:

- Raises terminal PP&E capex from $49.188 billion originally to $54.435 billion after both corrections.
- Reduces terminal owner cash from $100.794 billion to $96.121 billion.
- Reduces terminal RONIC to 19.66%.
- Changes O2 from $246.56 after R1 to **$238.76**, an estimated **−$7.80** effect.
- Changes the weighted value by an estimated **−$0.94**.

The remaining 19.66% terminal RONIC can be assigned to the existing structural Upstream resource rights and installed integrated infrastructure. The correction no longer requires the prospective recovery technique itself to be a present moat.

### R3 — NOPAT incorrectly deducted noncontrolling interests

The original terminal-return diagnostic calculated operating NOPAT and then multiplied it by `1 − 3.8% NCI`. NCI is an ownership claim after operating profit, not an operating expense or tax. It should not be deducted when the denominator is consolidated invested capital including NCI funding.

[D] Corrected terminal RONIC after all valuation corrections is:

| Outcome | Model-stage reported RONIC | Corrected consolidated RONIC |
|---|---:|---:|
| O1 | 17.63% | **18.42%** |
| O2 | 28.31% | **19.66%** |
| O3 | 12.86% | **13.43%** |
| O4 | 8.06% | **8.47%** |
| O5 | Not meaningful | Not meaningful |

This diagnostic error did not enter owner cash, terminal value or per-share value, so its signed valuation effect is $0.00.

### R4 — Valuation-date balance-sheet roll-forward remains unsupported

The model used September 30 cash, debt and shares without adjustment through the November 15 valuation date. No later balance sheet or exact share count was filed. ExxonMobil nevertheless continued operating and had an active repurchase program during that 46-day interval; it also declared a dividend payable December 10 to holders of record November 16. [ExxonMobil Q3 2026 earnings release, pp. 1–2](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0002115436-26-000018/livef8k3q26991.htm).

This remains unresolved and unapplied. The exact intervening operating cash, working-capital movements, debt activity and repurchases are not available, so neither direction nor per-share effect can be established. The SEC filing index showed no post-valuation-date financial filing as of retrieval. [SEC EDGAR, ExxonMobil Holdings filing history](https://www.sec.gov/edgar/browse/?CIK=0002115436&owner=include).

### R5 — O2’s new-business contribution is not traceable

O2 requires at least one CCS, data-centre, Proxxima, carbon-material or lithium platform to become material. The schedule does not identify separate revenue, profit, capital or owner cash from such a platform. Low Carbon Solutions remains within Corporate and Financing, yet modeled corporate revenue remains below $1 billion in the terminal period.

Management’s $13 billion 2040 new-business earnings potential is expressly subject to further investment and market formation, while its CCS projects remain dependent on permits, policy and additional investment. [ExxonMobil 2030 Plan release, Low Carbon Solutions and “Growing beyond 2030” sections and footnotes 6–9](https://corporate.exxonmobil.com/news/news-releases/2025/1209-exxonmobil-raises-2030-plan-transformation).

The omission is partly confirmed, but no project-level economics support adding or removing a particular amount. It is therefore not applied, and its effect cannot be computed without inventing assumptions. The uncertainty remains represented by O2’s probability.

## Corrections and independent checks

### Constants and source cutoff

- [S] Valuation date: **November 15, 2026**.
- [S] Treasury 10-year nominal par yield: **5.15%**, November 13, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, row 11/13/2026, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).
- [S] Damodaran implied U.S. ERP, trailing-12-month adjusted payout: **4.41%**, November 1, 2026. [NYU Stern, Damodaran Online, “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).
- [D] `r = 0.0515 + 0.0441 = 0.0956`, or **9.56%**.
- [S] Diluted shares: **4,079.222444 million**, September 30 cover-page shares; basic and diluted EPS counts were identical. [Q3 2026 10-Q, cover and Note 2, pp. 1 and 8](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0002115436-26-000020/xom-20260930.htm).
- [S/D/J] Excess assets: **$4.153 billion = $12.153 billion cash − $8.000 billion minimum operating cash**.
- [D] Invested capital: **$302.617 billion = $34.250 billion debt + $272.520 billion total equity including NCI − $4.153 billion excess cash**.
- [D] `L = $34.250bn ÷ $302.617bn = 11.3179365336%`.

Sources were retrieved November 15, 2026, between 03:15 and 03:20 CST. ExxonMobil’s latest outcome-relevant release was the November 12 Longtail approval, which the prior stages had already incorporated. No later filing or company release was found.

### TTM baseline recheck

All amounts are USD millions. Each TTM value is `[D] FY 2025 + 9M 2026 − 9M 2025`.

| Line | FY 2025 | 9M 2026 | 9M 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue and other income | 332,238 | 314,319 | 249,930 | **396,627** |
| Net income attributable to common | 28,844 | 34,121 | 22,343 | **40,622** |
| D&A | 25,993 | 22,263 | 18,278 | **29,978** |
| PP&E additions | 28,358 | 20,175 | 20,908 | **27,625** |
| Cash capex | 28,997 | 19,976 | 21,134 | **27,839** |
| Working-capital investment | 7,728 | 1,641 | 5,000 | **4,369** |
| Other reinvestment | 639 | (199) | 226 | **214** |
| Net borrowing | 53 | (8,326) | (1,713) | **(6,560)** |

The owner-cash bridge independently remains:

\[
40{,}622+29{,}978-27{,}625-4{,}369-214-6{,}560
=\mathbf{31{,}832}
\]

The inputs agree with the [2025 10-K statements of income and cash flows, pp. 71 and 74](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0000034088-26-000045/xom-20251231.htm) and the [Q3 2026 10-Q statements, pp. 3 and 6](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0002115436-26-000020/xom-20260930.htm). No baseline correction is required.

### Reproduction before corrections

The independent calculation reproduced all five original DCF values before applying findings:

| Outcome | Model’s unrounded reproduction | Difference from displayed cents |
|---|---:|---:|
| O1 | $145.837478513 | Rounds to $145.84 |
| O2 | 245.645095220 | Rounds to $245.65 |
| O3 | 98.274846429 | Rounds to $98.27 |
| O4 | 56.544904770 | Rounds to $56.54 |
| O5 | 29.811947314 | Rounds to $29.81 |
| Probability-weighted | **128.723426020** | Rounds to **$128.72** |

The probabilities sum to exactly `1.000000000000`.

The independently rebuilt period 1–10 discount factors are:

`1.095600, 1.200339, 1.315092, 1.440815, 1.578556, 1.729466, 1.894803, 2.075947, 2.274407, 2.491840`.

The original pre-fade sensitivities were also reproduced: O1 $150.69, O2 $233.96, O3 $106.06, O4 $53.50 and O5 $33.59. Thus the original discounting and disclosed sensitivity arithmetic were sound.

### Corrected period-one check

Amounts are USD millions. “Cash capex” below is corrected PP&E capex plus other reinvestment.

| Outcome | Revenue | Common NI margin | PP&E capex | Other reinvestment | Cash capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 406,524 | 9.9520% | 27,593 | 407 | **28,000** | 29,000 | 26.0% |
| O2 | 421,175 | 10.5730% | 28,947 | 1,053 | **30,000** | 29,800 | 26.0% |
| O3 | 383,254 | 8.0025% | 26,617 | 383 | **27,000** | 28,500 | 26.0% |
| O4 | 365,024 | 5.3084% | 28,087 | 913 | **29,000** | 29,800 | 26.0% |
| O5 | 349,109 | 2.8491% | 24,254 | 1,746 | **26,000** | 29,800 | 26.0% |

The comparison benchmarks remain [D] Q3 annualized revenue $452.656 billion, adjusted earnings margin 15.469%, cash capex $28.008 billion, D&A $27.212 billion and [S] effective tax rate 26%. The company’s 2026 cash-capex guidance remained $27–29 billion. [Q3 2026 10-Q, MD&A pp. 23 and 35](https://investor.exxonmobil.com/sec-filings/all-sec-filings/content/0002115436-26-000020/xom-20260930.htm).

The original explanations for deviations from guidance and run rate remain adequate: P1 is predominantly 2027, the Q3 margin reflected unusually strong refining and gas conditions, and O5 expressly assumes a demand-driven investment reduction.

### Corrected annual owner cash

Each amount is [D] common NI + D&A − PP&E capex − working-capital investment − other reinvestment + net borrowing, USD millions.

| Period end | O1 | O2 | O3 | O4 | O5 |
|---|---:|---:|---:|---:|---:|
| 2027-11-15 | 41,010 | 42,947 | 32,861 | 17,435 | 15,803 |
| 2028-11-15 | 43,582 | 48,937 | 32,995 | 20,019 | 13,443 |
| 2029-11-15 | 46,425 | 54,500 | 34,267 | 19,763 | 13,183 |
| 2030-11-15 | 48,498 | 60,274 | 35,315 | 19,541 | 12,937 |
| 2031-11-15 | 49,873 | 66,181 | 36,103 | 19,444 | 12,810 |
| 2032-11-15 | 50,514 | 71,639 | 36,633 | 19,448 | 12,809 |
| 2033-11-15 | 50,770 | 76,821 | 36,917 | 19,495 | 12,924 |
| 2034-11-15 | 50,288 | 82,734 | 35,511 | 20,275 | 11,749 |
| 2035-11-15 | 50,355 | 88,334 | 34,334 | 21,225 | 10,658 |
| 2036-11-15 | 50,653 | 93,506 | 33,381 | 22,368 | 9,639 |

### Corrected terminal bridges and valuation

USD millions except per-share values.

| Item | O1 | O2 | O3 | O4 | O5 |
|---|---:|---:|---:|---:|---:|
| Terminal revenue | 555,060 | 680,439 | 479,578 | 401,384 | 281,592 |
| Common NI | 59,317 | 110,134 | 39,532 | 25,474 | 9,639 |
| D&A | 36,079 | 40,826 | 33,570 | 30,104 | 22,527 |
| PP&E capex | (43,528) | (54,435) | (39,058) | (32,633) | (21,964) |
| Working-capital investment | (338) | (492) | (216) | (119) | — |
| Other reinvestment | (555) | (1,701) | (480) | (602) | (563) |
| Net borrowing | 944 | 1,788 | 700 | 368 | — |
| **Terminal owner cash** | **51,919** | **96,121** | **34,049** | **22,591** | **9,639** |
| PV, periods 1–10 | 296,988 | 403,352 | 217,183 | 123,108 | 81,182 |
| PV, terminal | 295,121 | 566,433 | 180,741 | 105,913 | 40,461 |
| Excess assets | 4,153 | 4,153 | 4,153 | 4,153 | 4,153 |
| **Per-share value** | **$146.17** | **$238.76** | **$98.57** | **$57.16** | **$30.84** |

The operating balance sheet balances in every period to twelve displayed decimal places:

- `Invested capital = PP&E + operating NWC + other operating net`.
- `Invested capital = debt + operating equity`.
- Debt changes by `L × net investment`, preserving the specified lender-funded share.
- No equity floor binds.

The full decimal calculation and inputs are preserved in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261115T074405Z-b4ae/workings/04-refute-recompute.ps1).

## Outcomes and competitive advantages

No outcome or probability change is supported:

- O1, O2 and O3 remain distinct delivery, technology-commercialization and asset-maturation mechanisms.
- O4 requires company-specific correlated execution failures while demand remains adequate.
- O5 requires competent execution but a structural demand and capacity reset.
- Their tails therefore remain mutually exclusive as defined.
- The probability rationales cite both supporting and contrary evidence, and a valuation result is not evidence for changing them.

The moat review supports the following conclusions:

- Stabroek licences and installed developments remain an Upstream cornered-resource moat, ending through depletion, licence or fiscal change, territorial disruption or execution failure.
- Installed Gulf Coast integrated complexes remain a whole-company efficient-scale moat, eroded by substitution, obsolescence, regulation and rival capacity.
- Permian acreage rights remain an outcome-dependent cornered resource; the unverified recovery technique is not separately promoted to process power.
- The CO₂ network remains outcome-dependent distribution infrastructure because commercial returns and durable utilization are not disclosed.
- The broad patent estate remains time-boxed and cannot support a company-wide terminal premium without patent-specific protection and expiry evidence.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | Cash-capex guidance was entered as PP&E capex and investments/advances were deducted again. ExxonMobil’s filed definition already includes those investments. Correct PP&E capex to cash capex less other reinvestment. | Confirmed | Yes | O1 **+$0.33**, O2 **+$0.91**, O3 **+$0.29**, O4 **+$0.62**, O5 **+$1.03**; weighted **+$0.46**, reproduced calculation |
| **R2** | Assumption | O2’s capital fade produced 29.77% corrected terminal RONIC and relied on a process-power moat absent from Research’s classification. Early recovery data and a generic patent count do not establish an enduring barrier. Retain the stated 8% PP&E-capex/revenue ratio through terminal year. | Confirmed | Yes | O2 **−$7.80 estimate**; weighted **−$0.94 estimate** |
| **R3** | Calculation error | Terminal NOPAT deducted NCI even though NCI is an ownership claim and invested capital includes NCI funding. Corrected consolidated RONIC is 18.42%, 19.66%, 13.43% and 8.47% for O1–O4. | Confirmed | Yes | O1–O5 and weighted value **$0.00**, exact; diagnostic only |
| **R4** | Assumption | September 30 cash, debt and shares were used at November 15 without an evidenced roll-forward. Actual intervening cash generation, working capital, repurchases and debt activity are not filed. | Unresolved | No | Cannot compute: valuation-date cash, debt, working capital and share count are missing; direction is indeterminate |
| **R5** | Assumption | O2 requires a material new-business platform, but no separate revenue, capital or owner-cash contribution is traceable in the schedule; disclosed long-term potential remains conditional. | Partly confirmed | No | Cannot compute: project-level CCS, data-centre and other new-business economics are undisclosed |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Core delivery | $145.84 | **$146.17** |
| O2 — Technology breakout | 245.65 | **238.76** |
| O3 — Mature harvest | 98.27 | **98.57** |
| O4 — Execution drag | 56.54 | **57.16** |
| O5 — Demand reset | 29.81 | **30.84** |
| **Probability-weighted** | **$128.72** | **$128.24** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Core delivery | 44% | **$146.17** |
| O2 | Technology breakout | 12% | **$238.76** |
| O3 | Mature harvest | 27% | **$98.57** |
| O4 | Execution drag | 13% | **$57.16** |
| O5 | Demand reset | 4% | **$30.84** |
| **Probability-weighted** | 100% | **$128.24** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 — Remove double-counted other reinvestment from PP&E capex | O1 | 44% → 44% | $145.84 → **$146.17** |
| R1 — Remove double-counted other reinvestment from PP&E capex | O2 | 12% → 12% | $245.65 → **$246.56** |
| R1 — Remove double-counted other reinvestment from PP&E capex | O3 | 27% → 27% | $98.27 → **$98.57** |
| R1 — Remove double-counted other reinvestment from PP&E capex | O4 | 13% → 13% | $56.54 → **$57.16** |
| R1 — Remove double-counted other reinvestment from PP&E capex | O5 | 4% → 4% | $29.81 → **$30.84** |
| R2 — Remove O2’s unsupported terminal capital-efficiency fade | O2 | 12% → 12% | $246.56 → **$238.76** |
| R3 — Correct NOPAT/RONIC diagnostic; no cash-flow effect | O1 | 44% → 44% | $146.17 → **$146.17** |
| R3 — Correct NOPAT/RONIC diagnostic; no cash-flow effect | O2 | 12% → 12% | $238.76 → **$238.76** |
| R3 — Correct NOPAT/RONIC diagnostic; no cash-flow effect | O3 | 27% → 27% | $98.57 → **$98.57** |
| R3 — Correct NOPAT/RONIC diagnostic; no cash-flow effect | O4 | 13% → 13% | $57.16 → **$57.16** |