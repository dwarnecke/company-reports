# Quantinuum Inc. (Nasdaq: QNT) — Refute

**Valuation date:** November 26, 2026  
**Currency and units:** U.S. dollars; financial amounts are USD millions except shares and per-share values.

Figure labels: **[S]** sourced, **[D]** derived, and **[J]** judgment.

## Conclusion

The corrected probability-weighted value is **$1.31 per share [D]**, down **$0.47** from the model-stage $1.78.

Three changes drive the result:

- O1’s 15% return on new capital was unsupported by a moat demonstrably in place today. Setting `R = r = 9.2600%` reduces weighted value by $0.4102 per share.
- Explicit-period zero cash tax improperly allowed primarily U.K. carried losses to shelter all modeled profit. Applying the statutory U.K. restriction reduces weighted value by another $0.0601.
- Excluding 122,791 options with a $60 exercise price increases weighted value by $0.0006 because no outcome’s intrinsic value reaches the strike.

The outcome definitions and probabilities survive challenge. The original model’s discount rate, period-one timing, owner-cash-flow mechanics, balance-sheet arithmetic, terminal formulas and probability total also reproduce. No outcome was added or redefined.

No operational filing or company release after the valuation date exists. The latest operational SEC filing was the November 10 Form 10-Q; November 13 and 16 filings were ownership amendments. The investor-relations release list likewise ends with the November 10 RIKEN announcement. [S9]

## Findings

### Trailing baseline and normalization

The trailing period is FY2025 plus nine months 2026 less nine months 2025. Recalculation produced:

- Revenue: `30.931 + 22.285 − 23.908 = $29.308m [D]`.
- Operating loss: `−199.295 − 764.992 + 133.841 = −$830.446m [D]`.
- Net loss: `−192.561 − 850.964 + 139.442 = −$904.083m [D]`.
- D&A: `29.775 + 27.868 − 22.442 = $35.201m [D]`.
- Capex: `65.077 + 64.705 − 61.021 = $68.761m [D]`.
- Working-capital investment: `$28.378m [D]`.
- Other reinvestment: `$69.952m [S]`, the acquired perpetual technology license. [S1][S2]

The research baseline copied the nine-month 2026 warrant loss rather than constructing its trailing amount:

`$2.900m FY2025 + $111.815m 9M26 − $9.900m 9M25 = $104.815m [D]`.

It also did not remove `$31.074m [D]` of trailing interest earned on the cash balance that is valued separately:

`$12.682m FY2025 + $23.807m 9M26 − $5.415m 9M25`.

Correct normalization is therefore:

- Normalized EBIT: `−830.446 + 431.700 IPO SBC + 8.200 settlement = −$390.546m [D]`.
- Normalized net income before excess-cash income: `−904.083 + 431.700 + 104.815 + 8.200 − 31.074 = −$390.442m [D]`.
- Normalized owner cash flow: `−390.442 + 35.201 − 68.761 − 28.378 − 69.952 + 59.952 = −$462.380m [D]`.
- Invested capital: `$1,147.648m [D]`; normalized trailing ROIC is therefore `−34.03% [D]`, rather than the model’s `−34.74%`.

These corrections do not alter forecast values because the forecast started from the latest-quarter cost lines and scenario drivers rather than the normalized trailing result. [S1][S2]

### Outcomes and probabilities

The five outcomes remain causally distinct:

- O1 requires Quantinuum to own the application and customer relationship.
- O2 assumes useful QCCD hardware but portable applications and customer control by cloud or hardware buyers.
- O3 is an industry-wide delay in commercial utility.
- O4 is QCCD-specific competitive or economic failure.
- O5 is failure to obtain sufficient financing before a viable business or pivot emerges.

O1 and O2 are therefore not merely optimistic and pessimistic versions of the same operating path: platform control versus portable compute changes the product, customer relationship and economics. O3 and O4 also have different causes—industry delay versus modality failure. O5 is properly separate under the restructuring rule.

The probabilities total `1.00 [D]`. Their rationales contain evidence for and against each outcome, and no primary-source development contradicts them. No probabilities are changed.

### Moat and terminal return

The model’s `R = 15%` for O1 fails the refute-stage moat test.

Current Nexus evidence shows engagement, not captivity. Quantinuum reported more than 200 organizations and strong job growth, but its roadmap repeatedly describes intended future capabilities and the aim of carrying applications through future hardware generations. It discloses no paid retention, churn, price realization, renewal or switching-cost measure. [S3]

The Form 10-Q says Quantinuum still needs to increase platform use and reduce churn, while the company has limited reference points for adoption, pricing, usage and long-term performance. Oracle also intends to support open-source hybrid programming frameworks, which provides a portability route that argues against established captivity. [S1][S4]

Accordingly:

- Nexus remains a plausible future strategic position and still distinguishes O1 from O2.
- It is not a barrier shown to protect current pricing or retention.
- The software-sector return benchmark cited by the model is a comparator, not evidence that Quantinuum possesses the barrier.
- Under the refute-stage rule, the moat cannot support `R > r`.

O1 is corrected to `R = 9.2600%`. The operating-margin forecast is unchanged because the moat test gates `R`, not margin.

This raises O1 period-11 reinvestment from `$132.956m` to:

`(3.5% / 9.26%) × $569.813m NOPAT = $215.372m [D]`.

Its terminal value falls from `$7,542.059m` to `$6,190.930m`, and its per-share value falls from `$6.9865` to `$4.9355` before the tax and share-count corrections. Weighted effect: **−$0.4102 per share**.

### Cash taxes

The model assumed zero explicit-period cash tax whenever an accumulated tax-benefit pool existed. That does not fit the disclosed attributes.

Quantinuum reported a `$54.546m` deferred-tax asset primarily related to U.K. NOLs. [S2] HMRC limits carried-loss relief to a maximum £5 million group allowance plus 50% of remaining profit; profits above the allowance cannot be reduced to zero using carried losses. [S5]

The latest available Bank of England market spot rate was `$1.3062/£` on November 25, making the £5 million allowance `$6.531m [D]`. The Bank of England states that these are market reference rates rather than official rates. [S6]

The correction retains the model’s 24% composite tax rate and consolidated tax pool but caps each profitable year’s carried-loss offset at:

`$6.531m + 50% × (pretax profit − $6.531m)`.

That produces the following explicit cash taxes:

| Outcome and period | Pretax income | Corrected cash tax |
|---|---:|---:|
| O1 P7 | $13.955 | $0.891 |
| O1 P8 | $297.974 | $34.973 |
| O1 P9 | $544.311 | $64.534 |
| O1 P10 | $712.205 | $84.681 |
| O2 P10 | $80.948 | $8.930 |

This finding is only partly confirmed because Quantinuum does not disclose a geographic taxable-income forecast, group-relief availability or future TRA payments. The correction is a consistent application of U.K. limits to the model’s existing consolidated pool, not a claim that it exactly forecasts tax returns. O2’s unfloored value declines but remains below zero; O1’s value falls from `$4.9355` to `$4.6348`. Weighted effect: **−$0.0601 per share**.

### Diluted shares

The original denominator included all 122,791 outstanding options without an exercise-proceeds adjustment. The options have a `$60` exercise price, are unvested, and were excluded from reported diluted EPS as anti-dilutive. [S1]

No corrected outcome approaches the strike price, so the options would not be exercised under any outcome. Excluding them does not use QNT’s market price; it compares the strike with each outcome’s intrinsic value.

Corrected shares are:

`45,555,575 Class A + 220,260,482 paired Class B/Common Units + 5,584,728 2026-plan RSUs + 189,452 2023-plan RSUs = 271,590,237 [D]`.

The count remains constant through the forecast. Unmeasured future performance awards remain a limitation.

The denominator correction changes O1 from `$4.6348` to `$4.6369` and O4 from `$1.9202` to `$1.9210`. Weighted effect: **+$0.0006 per share**, which rounds to $0.00.

### Discounting, timing and sensitivity formulas

The discount rate is confirmed:

`4.8500% Treasury yield + 4.4100% implied ERP = 9.2600% [D]`.

Treasury’s November 25 row reports 4.85% for the nominal 10-year par yield, and Damodaran’s November 1 trailing-12-month adjusted-payout ERP is 4.41%. [S7][S8]

Period one also reproduces. Management’s FY2026 guidance midpoint is `$32.5m`; less `$22.285m` nine-month revenue gives `$10.215m` for Q4. Period one uses exactly `35/92` of Q4 and `330/365` of FY2027. [S1][S10]

Resulting period-one revenue is:

| ID | Period-one revenue |
|---|---:|
| O1 | $68.078 |
| O2 | $62.653 |
| O3 | $56.324 |
| O4 | $43.667 |

The model’s rate sensitivities contained a formula error: in outcomes without a moat, `R` was stored at base `r` and did not change when the discount rate moved by 100 basis points. Correct sensitivities set `R` equal to the sensitized rate. The error did not change any base value and changes only O4’s third decimal at the published precision; O1’s sensitivity changes materially after removing its moat.

### Owner cash flow, terminal value and balance sheets

The owner-cash-flow formulas reproduce before correction. Corrected endpoint checks are:

| ID | P1 owner cash flow | P10 owner cash flow | PV of P1–P10 |
|---|---:|---:|---:|
| O1 | −$645.102 | $447.163 | −$3,051.186 |
| O2 | −$613.061 | $26.692 | −$3,233.098 |
| O3 | −$543.451 | −$1.400 | −$2,041.787 |
| O4 | −$498.344 | −$1.133 | −$1,231.345 |

For example, O1 P1 is:

`−$551.140 NI + $40.000 D&A − $100.000 capex − $19.504 working capital − $20.000 other reinvestment + $5.543 borrowing = −$645.102m [D]`.

All 40 annual operating-balance-sheet checks equal zero. That confirms the arithmetic, although owner capital is the balancing residual and therefore does not validate the underlying forecast assumptions.

Terminal reinvestment is correctly based on period-11 NOPAT:

| ID | g | Corrected R | P11 NOPAT | `(g/R) × NOPAT` | Terminal value |
|---|---:|---:|---:|---:|---:|
| O1 | 3.50% | 9.2600% | $569.813 | $215.372 | $6,190.930 |
| O2 | 3.00% | 9.2600% | $70.061 | $22.698 | $670.674 |
| O3 | 2.50% | 9.2600% | $7.845 | $2.118 | $27.709 |
| O4 | 2.00% | 9.2600% | $3.504 | $0.757 | −$9.439 |

O5 also reproduces: `$55.000m` recovery assets less `$405.926m` claims and wind-down costs equals `−$350.926m`; discounted at period four this is `−$246.247m`, or `−$0.9067` per corrected share before the limited-liability floor. Recovery remains `$0.00`.

### Cash, financing and fade

The cash and financing mechanics reproduce:

- Excess assets: `$1,936.114m` September cash less `$79.145m` estimated post-quarter burn and `$100m [J]` operating cash equals `$1,756.969m [D]`.
- Financing debt: `$63.926m [D]`, comprising the license payable and accrued interest.
- Invested capital: `$1,147.648m [D]`.
- Debt share `L`: `$63.926m / $1,147.648m = 5.5702% [D]`.

No later balance sheet establishes a different cash position. The `$100m` minimum operating balance and post-quarter burn remain judgments, but no evidence establishes a replacement figure. Operating leases remain operating liabilities; the license obligation remains financing debt.

The margin, capex, D&A and working-capital paths are highly uncertain but not proven wrong. Quantinuum does not disclose the unit costs, manufacturing yield, renewal economics or customer contribution margins needed to replace them. The P7 frozen-ratio sensitivity exposes this uncertainty: O1 and O2 fall to zero, O3 remains zero, and O4 falls to $0.60. No unsupported margin change is made.

## Corrections

The corrected constants are `r = 9.2600%`, `271.590237m` shares, `$1,756.969m` excess assets and `L = 5.5702%`.

Sequential weighted-value reconciliation:

| Step | Weighted value | Change |
|---|---:|---:|
| Model stage | $1.781339 | — |
| O1 `R` corrected to `r` | $1.371131 | −$0.410208 |
| U.K. loss-use restriction | $1.310986 | −$0.060145 |
| Option denominator correction | **$1.311579** | +$0.000593 |

Corrected valuation components:

| ID | PV explicit owner CF | Terminal value | PV terminal | Excess assets | Unfloored equity | Unfloored/share | Floored/share |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | −$3,051.186 | $6,190.930 | $2,553.547 | $1,756.969 | $1,259.330 | $4.6369 | **$4.6369** |
| O2 | −$3,233.098 | $670.674 | $276.630 | $1,756.969 | −$1,199.499 | −$4.4166 | **$0.0000** |
| O3 | −$2,041.787 | $27.709 | $11.429 | $1,756.969 | −$273.389 | −$1.0066 | **$0.0000** |
| O4 | −$1,231.345 | −$9.439 | −$3.893 | $1,756.969 | $521.730 | $1.9210 | **$1.9210** |
| O5 | Recovery calculation | — | −$246.247 | — | −$246.247 | −$0.9067 | **$0.0000** |

The independent calculation is reproducible in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/QNT/QNT-20261127T021714Z-69f5/workings/04-refute-recompute.ps1). It uses `[decimal]` arithmetic, repeated-multiplication discount factors and a known `3/4 = 0.75` check.

## Source notes

- **S1 — SEC, Quantinuum Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), filed November 10, 2026.** Exact locations: cover share count; financial statements pp. 3–6; warrant and cash-interest amounts pp. 4 and 6; service-provider settlement Notes 7 and 10, pp. 17 and 20; TRA Note 14, pp. 25–26; EPS Note 15, pp. 26–27; stock compensation and option terms Note 16, pp. 27–30; risk factors pp. 50–51. Retrieved November 26, 2026.
- **S2 — SEC, Quantinuum Inc., [Final IPO Prospectus, Form 424B4](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), filed June 5, 2026.** Exact locations: audited statements F-8–F-10; perpetual license Note 5; income taxes and `$54.546m` primarily U.K. NOL DTA, F-31–F-32. Retrieved November 26, 2026.
- **S3 — Quantinuum, [“Quantinuum Unveils Nexus Roadmap to Deliver the First Developer Platform Designed for the Fault-Tolerant Quantum Era”](https://www.quantinuum.com/press-releases/quantinuum-unveils-nexus-roadmap-to-deliver-the-first-developer-platform-designed-for-the-fault-tolerant-quantum-era), November 5, 2026.** Exact locations: opening roadmap bullets; “Building a Developer Platform,” “Building the Foundation Today,” organization/job counts, and forward-looking-statements section. Retrieved November 26, 2026.
- **S4 — Oracle, [“Quantinuum and Oracle Partner to Accelerate Hybrid Quantum Compute Adoption on Oracle Cloud Infrastructure”](https://www.oracle.com/news/announcement/quantinuum-and-oracle-partner-to-accelerate-hybrid-quantum-compute-adoption-on-oracle-cloud-infrastructure-2026-08-11/), August 11, 2026.** Exact locations: partnership and OCI-service paragraphs; open-source-framework paragraph; Future Product Disclaimer. Retrieved November 26, 2026.
- **S5 — HM Revenue & Customs, [“CTM05010—Corporation tax: restriction on relief for carried-forward losses”](https://www.gov.uk/hmrc-internal-manuals/company-taxation-manual/ctm05010), updated August 24, 2026.** Exact location: CTA10/PART7ZA introduction, £5 million allowance and 50% restriction paragraphs. Retrieved November 26, 2026.
- **S6 — Bank of England, [Daily spot exchange rates against Sterling](https://www.bankofengland.co.uk/boeapps/database/Rates.asp).** Exact location: November 25, 2026 U.S. dollar row, `$1.3062/£`, and the publisher’s qualification that the rates are market references rather than official rates. Retrieved November 26, 2026.
- **S7 — U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).** Exact location: November 25, 2026 row, 10-year column, 4.85%, and methodology immediately below the table. Retrieved November 26, 2026.
- **S8 — Aswath Damodaran, NYU Stern, [Damodaran On-line Home Page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).** Exact location: “Implied ERP on November 1, 2026,” trailing-12-month adjusted-payout value of 4.41%. Retrieved November 26, 2026.
- **S9 — SEC, [Quantinuum submission history](https://data.sec.gov/submissions/CIK0002110105.json), and Quantinuum Investor Relations, [Press Releases](https://ir.quantinuum.com/news-events/press-releases).** Exact locations: SEC `filingDate`, `form` and `primaryDocument` arrays; IR first-page release chronology through November 10. Retrieved November 26, 2026.
- **S10 — Quantinuum, [“Quantinuum Reports Third Quarter 2026 Results and Raises Full-Year Revenue Outlook”](https://www.quantinuum.com/press-releases/quantinuum-reports-third-quarter-2026-results-and-raises-full-year-revenue-outlook), November 5, 2026.** Exact locations: financial highlights and Financial Outlook—Q3 revenue `$9.1m`, September cash `$1.94bn`, and FY2026 revenue guidance `$31–34m`. Retrieved November 26, 2026.
- **S11 — SEC, Quantinuum Inc., [Form 10-Q for the quarter ended June 30, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026056743/qnt-20260630.htm), filed August 13, 2026.** Exact location: six-month cash-flow statement p. 6, used with S1 to derive third-quarter cash consumption. Retrieved November 26, 2026.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | TTM warrant loss was `$104.815m`, not `$111.815m`; `$31.074m` excess-cash interest and the `$8.2m` settlement also required normalization. [S1][S2] | Confirmed, applied | $0.00 |
| R2 | Assumption | O1’s 15% `R` rested on Nexus captivity that is not evidenced by current paid retention, pricing or switching-cost data, while filings identify churn and usage uncertainty. [S1][S3][S4] | Confirmed, applied | −$0.4102 |
| R3 | Assumption | Zero explicit tax allowed primarily U.K. NOLs to shelter all profit despite the £5m-plus-50% carried-loss restriction. [S2][S5][S6] | Partly confirmed, applied | −$0.0601 |
| R4 | Calculation error | Gross inclusion of 122,791 `$60` options overstated diluted shares when every outcome value is below the strike. [S1] | Confirmed, applied | +$0.0006 |
| R5 | Calculation error | No-moat rate sensitivities held `R` at base `r` instead of setting it equal to the sensitized discount rate. | Confirmed, applied | $0.00 base value |
| R6 | Calculation error | The challenged discount rate, probability total, P1 timing, owner-cash-flow formulas, terminal formulas, discounting and balance-sheet totals all reproduced. [S1][S7][S8][S10] | Rejected | No effect |
| R7 | Assumption | The outcome set was challenged for overlap or missing alternatives, but platform control, portable compute, industry delay, modality failure and capital failure remain separate causes with supported rationales. | Rejected | No effect |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Platform Standard | $6.9865 | $4.6369 |
| O2 Compute Leader | $0.0000 | $0.0000 |
| O3 Research Franchise | $0.0000 | $0.0000 |
| O4 Modality Eclipse | $1.9202 | $1.9210 |
| O5 Capital Failure | $0.0000 | $0.0000 |
| **Probability-weighted** | **$1.7813** | **$1.3116** |

## Sensitivities

Per-share values are floored at zero. The rate cases use `R = sensitized r` because no current moat qualifies. “Ratios held” freezes P7 operating margin, capex/revenue, D&A/revenue and NWC/revenue through P10 and terminal value.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $6.55 | $3.24 | $4.28 | $0.00 |
| O2 | $0.00 | $0.00 | $0.00 | $0.00 |
| O3 | $0.00 | $0.00 | $0.00 | $0.00 |
| O4 | $1.81 | $2.03 | $1.92 | $0.60 |
| O5 | $0.00 | $0.00 | $0.00 | Not applicable |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Standard | 0.20 | $4.64 |
| O2 | Compute Leader | 0.25 | $0.00 |
| O3 | Research Franchise | 0.30 | $0.00 |
| O4 | Modality Eclipse | 0.20 | $1.92 |
| O5 | Capital Failure | 0.05 | $0.00 |
| **Probability-weighted finding** |  | **1.00** | **$1.31** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R2 | O1 | 0.20 → 0.20 | $6.99 → $4.94 |
| R3 | O1 | 0.20 → 0.20 | $4.94 → $4.63 |
| R3 | O2 | 0.25 → 0.25 | $0.00 → $0.00; unfloored approximately −$4.40 → −$4.42 |
| R4 | O1 | 0.20 → 0.20 | $4.63 → $4.64 |
| R4 | O4 | 0.20 → 0.20 | $1.92 → $1.92; unrounded $1.9202 → $1.9210 |