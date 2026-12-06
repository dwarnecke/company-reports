# Molina Healthcare, Inc. — refute stage

**Valuation date:** November 24, 2026, confirmed from PowerShell in America/Chicago.  
**Units:** USD millions except per-share values and ratios. **[S]** sourced, **[D]** derived, **[J]** judgment.

## Conclusion

Two findings survive refutation:

1. The forecast omitted changes in regulated operating cash and investments from working-capital investment even though those assets were included in the operating balance sheet. Correcting that inconsistency lowers probability-weighted value by **$44.27 per share**.
2. O2’s 12% terminal return rested on treating the D-SNP alignment rule as an exclusionary moat. CMS guidance shows that rival D-SNPs without an affiliated Medicaid MCO are unaffected by the rule. Setting O2’s terminal `R` equal to `r` lowers weighted value another **$2.55 per share**.

The corrected probability-weighted value is therefore **$187.76 per share**, down **$46.82** from $234.58. Outcomes and probabilities remain unchanged.

The reproducible independent calculation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/MOH/MOH-20261124T202006Z-de18/workings/04-refute-recompute.ps1). It uses `[decimal]` arithmetic and repeated division for discount factors. Its known check is `1 / 1.10 / 1.10 = 0.826446280992`.

## Findings and evidence

### R1 — omitted regulated operating-capital investment

The model classified subsidiary cash, investments and restricted investments—less the $311 million excess-asset allowance—as operating assets and grew them with premium revenue. It nevertheless calculated working-capital investment only from current operating assets less current operating liabilities. That allowed the growth in claims and government liabilities to increase owner cash flow while omitting the related cash and investment assets those liabilities finance.

That contradicts both the operating balance sheet and Molina’s economics:

- Molina held $4.479 billion of cash, $4.100 billion of current investments and $345 million of restricted investments at September 30, 2026 [S].
- Regulated subsidiaries generate cash from premiums received before related claims are paid, and invest cash above expected short-term obligations subject to state investment rules [S].
- Only $608 million was at the parent, subsidiaries required approximately $3.0 billion of statutory capital, and only approximately $170 million could be distributed without prior regulatory approval [S]. Thus most consolidated cash and investments are operating or trapped rather than freely distributable. [S1]

The correction defines working-capital investment as the change in all non-fixed operating capital:

`operating cash/investments + current operating assets + other operating assets – current operating liabilities – other operating liabilities`

Fixed and intangible assets remain captured through D&A, capex and other reinvestment.

O1 illustrates the reproduced error:

- Opening operating capital was **$5,422.00** [D].
- P1 target operating capital was **$5,887.21** [D].
- Correct investment was therefore **$465.21**, versus the model’s **negative $294.64** cash source.
- The $759.85 difference is partly debt-financed at `L`; P1 owner cash flow falls from **$533.54 to $145.21**.
- Repeating the correction through all periods changes debt, interest and terminal net income as well as annual owner cash flow.

This is an arithmetic/classification correction, not a rejection of the required operating-balance-sheet or debt-share conventions.

### R2 — O2’s terminal moat does not pass the stated test

CMS §422.514(h) does require D-SNPs with affiliated Medicaid MCOs to limit new enrollment beginning in 2027 to members enrolled or enrolling in that affiliated MCO. However, CMS Question 7 expressly says that D-SNP organizations without an affiliated Medicaid MCO serving full-benefit duals in the state are unaffected. CMS’s scenarios also allow a separate D-SNP outside the affiliated MCO footprint, subject to state approval. [S7]

The rule therefore links Molina’s own D-SNP enrollment to its Medicaid contracts; it does not exclude every rival D-SNP. Molina also reports that Medicaid contracts normally last three to five years, are competitively rebid and may be terminated, while dual-eligible Medicare contracts normally last one to three years. [S8]

O2 remains a legitimate operating outcome: aligned enrollment, product execution and repeated contract wins could still produce substantial growth. But the evidence does not establish a present barrier capable of supporting excess returns indefinitely. The moat test only changes terminal `R`; it does **not** change O2’s 3.78% period-10 operating margin or its probability.

O2’s `R` is therefore corrected from **12.00% to 9.32%**, increasing period-11 reinvestment from the prior moat case and reducing O2 value from $369.78 after R1 to **$352.77**.

### Challenges that did not survive

**Baseline and normalization.** The reported TTM bridge was independently reproduced from FY2025 and the two nine-month periods. SBC remains an expense. Adding back only the $93 million impairment and $21 million termination-benefit category after 25.5% tax produces normalized net income of $36.93; acquisition costs and amortization were not automatically removed. [S1–S3]

| TTM line | Recomputed amount | Classification |
|---|---:|---|
| Revenue | $44,127 | [D] |
| Operating income | $172 | [D] |
| Net income | $(48) | [D] |
| D&A | $161 | [D] |
| Capex | $93 | [D] |
| Working-capital investment under the reported cash-flow convention | $(123) | [D] |
| SBC, retained as an expense | $105 | [D] |
| Acquisition cash | $0 | [D] |

Conventional derived owner cash flow was $143 before net borrowing and $993 after the $850 million November 2025 note issuance. Normalized owner cash flow was $227.93 before borrowing and $1,077.93 after borrowing. These are not sustainable run rates: the working-capital source principally reflects government settlement timing, and the borrowing was a financing transaction. [S1]

**Discount rate.** Treasury’s November 24, 2026 nominal ten-year par yield was 4.91%, and Damodaran’s November 1 trailing-12-month adjusted-payout ERP was 4.41%. Thus `r = 0.0491 + 0.0441 = 0.0932`, exactly as modeled. [S5–S6]

**Period 1.** The 37/365 FY2026 plus 328/365 FY2027 construction was reproduced. Molina’s latest primary disclosure reaffirmed approximately $42 billion of FY2026 premium revenue, at least $2.38 GAAP EPS and at least $5.25 adjusted EPS. The outcome-specific FY2027 segment run rates remain judgments, but no later primary evidence contradicts them. [S3–S4]

Corrected period-one calculations are:

| ID | Premium | Revenue | Operating income | Net income | Operating-capital investment | Net investment | Net borrowing | Owner cash flow |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 44,695.89 | 47,399.99 | 705.93 | 366.01 | 465.21 | 432.03 | 211.23 | 145.21 |
| O2 | 45,010.41 | 47,733.54 | 696.38 | 358.89 | 660.68 | 789.56 | 386.04 | (44.63) |
| O3 | 43,437.81 | 46,065.80 | 275.30 | 45.19 | 665.35 | 674.56 | 329.81 | (299.56) |
| O4 | 44,156.71 | 46,828.19 | 548.63 | 248.82 | 394.19 | 431.65 | 211.05 | 28.21 |
| O5 | 44,695.89 | 47,399.99 | (24.54) | (239.19) | 1,288.62 | 1,331.28 | 650.90 | (919.57) |

**Outcomes and probabilities.** The six causes remain distinct:

- O1 assumes rates catch a temporary cost lag.
- O5 assumes medical costs remain structurally ahead of rates.
- O2 requires aligned-dual growth and repeated paired-contract execution.
- O3 is caused by statutory eligibility and financing contraction.
- O4 is caused by procurement loss.
- O6 is the separately required default/restructuring outcome.

The weigh stage supplied evidence for and against each and resolution events. No contradiction requires changing their probabilities, which independently sum to 1.00.

**Margins and fade.** Period-10 margins remain within Molina’s reported historical range or below it. The period-10 growth rates are 4.00%–4.15%, close to the 4% terminal rate. The moat test does not cap sustainable margins, so correcting O2’s `R` does not require changing its margin.

**Terminal arithmetic.** After R2, all going-concern outcomes use `R=r=9.32%`; period-11 reinvestment is exactly `(g/R) × NOPAT`.

| ID | P10 operating margin | P11 NOPAT | `R` | P11 net investment | P11 owner cash flow | Terminal value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 3.07% | 1,699.03 | 9.32% | 729.20 | 1,103.97 | 20,751.29 |
| O2 | 3.78% | 2,364.35 | 9.32% | 1,014.74 | 1,571.12 | 29,532.34 |
| O3 | 1.88% | 781.27 | 9.32% | 335.31 | 416.11 | 7,821.57 |
| O4 | 2.55% | 1,126.41 | 9.32% | 483.44 | 683.79 | 12,853.20 |
| O5 | 0.86% | 476.28 | 9.32% | 204.41 | 115.53 | 2,171.56 |

**Balance sheets and totals.** Every recomputed annual operating balance sheet balances exactly. Because common equity is the balancing account, this establishes arithmetic consistency but is not independent evidence that the forecast asset ratios are economically correct.

The corrected valuation bridges are:

| ID | PV, periods 1–10 | Terminal PV | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|
| O1 | 5,022.47 | 8,512.34 | 311.00 | 13,845.81 | $263.73 |
| O2 | 6,094.90 | 12,114.39 | 311.00 | 18,520.29 | $352.77 |
| O3 | 1,137.49 | 3,208.47 | 311.00 | 4,656.96 | $88.70 |
| O4 | 2,840.85 | 5,272.48 | 311.00 | 8,424.33 | $160.46 |
| O5 | (2,266.83) | 890.79 | 311.00 | (1,065.04) | $0.00 floored |

O5’s unfloored value is **negative $20.29 per share**. O6 remains a zero common recovery.

**SBC, debt and excess assets.** SBC remains within G&A and is never added back. Interest is charged on opening debt. The $311 million excess-asset estimate remains conservative relative to $608 million held at the parent: it reserves $250 million for operations and approximately $47 million for the elapsed portion of the disclosed Florida implementation loss. Actual post-September parent cash and state-level surplus remain undisclosed, so there is no sourced correction. [S1, S3]

The debt-share convention creates cumulative incremental debt of approximately $1.55 billion in O1, $2.85 billion in O2 and $2.70 billion in O5, compared with the currently disclosed $1.25 billion undrawn revolving facility. Future debt-market capacity beyond that facility is not established, especially in O5. The convention is prescribed policy rather than a refutation-stage error; its effect is shown by the no-new-borrowing sensitivity.

**Information cutoff.** The latest substantive company disclosure found before the valuation cutoff was the November 6 Form 8-K reaffirming guidance. Because the valuation and retrieval dates are both November 24, 2026, there is no admissible post-valuation event.

## Source register

- **S1 — SEC/Molina Healthcare, Inc., Form 10-Q for the quarter ended September 30, 2026**, filed October 22, 2026. Exact locations: balance sheet pp. 3–4; cash flows pp. 5–6; investments pp. 10–13; claims pp. 13–14; debt pp. 14–15; results pp. 24–30; liquidity, investment policy, regulatory capital and dividends pp. 30–33. Retrieved November 24, 2026. [Filing](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm)
- **S2 — SEC/Molina Healthcare, Inc., 2025 Form 10-K**, filed February 10, 2026. Exact locations: income statements p. 56; cash flows p. 59; debt and other financial-statement notes pp. 56–85. Retrieved November 24, 2026. [Filing](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm)
- **S3 — Molina Healthcare/SEC, “Molina Healthcare Reports Third Quarter 2026 Financial Results,” Exhibit 99.1**, furnished October 21, 2026. Exact locations: pp. 1–3 for results, guidance and Florida/MAPD losses; non-GAAP reconciliation pp. 9–10. Retrieved November 24, 2026. [Release](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000042/moh3q26_er.htm)
- **S4 — SEC/Molina Healthcare, Form 8-K**, November 6, 2026, Item 7.01, 2026 Outlook Affirmation. Retrieved November 24, 2026. [Filing](https://www.sec.gov/Archives/edgar/data/1179929/000143774926035576/moh20261106_8k.htm)
- **S5 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates,”** November 24, 2026 row, ten-year column: 4.91%. Retrieved November 24, 2026. [Treasury table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)
- **S6 — Aswath Damodaran, NYU Stern, “Equity Risk Premiums,”** November 1, 2026 update: 4.41%, trailing 12 months with adjusted payout. Retrieved November 24, 2026. [Damodaran](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)
- **S7 — Centers for Medicare & Medicaid Services, “Frequently Asked Questions and Enrollment Scenarios for §422.514(h),”** April 13, 2026, Questions 4, 7 and 14 and enrollment-scenarios table. Retrieved November 24, 2026. [CMS PDF](https://www.cms.gov/files/document/cy-2027-updates-514h-faqs-4-13-2026-clean.pdf)
- **S8 — SEC/Molina Healthcare, Form 10-Q for the quarter ended June 30, 2026**, p. 6, Medicaid and dual-contract terms and competitive rebidding. Retrieved November 24, 2026. [Filing](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000039/moh-20260630.htm)

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Forecast owner cash flow omitted changes in operating cash and investments while the balance sheet grew those assets; Molina’s filing shows they support claims, liquidity and regulated capital. [S1] | Confirmed, applied | **−$44.27** |
| R2 | Assumption | O2’s 12% terminal `R` treated §422.514(h) as a durable exclusionary moat, but CMS says D-SNPs without affiliated Medicaid MCOs are unaffected and Molina’s contracts remain finite and contestable. [S7–S8] | Confirmed, applied | **−$2.55** |
| R3 | Calculation error | Independent decimal recomputation reproduced the original discounting, values, probability sum, terminal formulas and balance-sheet totals before applying R1 and R2. [S1, S5–S6] | Rejected | $0.00 |
| R4 | Assumption | Period 1 uses the correct 37/365 and 328/365 timing and remains consistent with the latest $42 billion premium and EPS guidance; segment paths remain labeled judgments. [S3–S4] | Rejected | $0.00 |
| R5 | Assumption | The six outcomes have separate causes rather than being numerical tails of one cause; default remains separately required. [S1, S7–S8] | Rejected | $0.00 |
| R6 | Assumption | No primary evidence establishes that the $311 million excess-asset allowance is too high; post-September parent cash and subsidiary surplus are undisclosed. [S1, S3] | Rejected | $0.00 |
| R7 | Assumption | Period-10 margins remain within or below Molina’s reported historical range and growth fades to approximately `g`; the moat test does not require a margin correction. [S1–S2] | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Rate Reset | $320.55 | **$263.73** |
| O2 Dual Flywheel | $445.61 | **$352.77** |
| O3 Policy Retreat | $106.00 | **$88.70** |
| O4 Contract Erosion | $184.34 | **$160.46** |
| O5 Cost Trap | $34.54 | **$0.00**; unfloored $(20.29) |
| O6 Capital Break | $0.00 | **$0.00** |
| **Probability weighted** | **$234.58** | **$187.76** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $317.01 | $225.25 | $204.56 | $217.13 |
| O2 | $428.29 | $298.43 | $266.86 | $261.76 |
| O3 | $107.64 | $74.92 | $61.19 | $17.13 |
| O4 | $192.84 | $137.02 | $122.60 | $86.21 |
| O5 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Rate Reset | 0.40 | $263.73 |
| O2 | Dual Flywheel | 0.15 | $352.77 |
| O3 | Policy Retreat | 0.15 | $88.70 |
| O4 | Contract Erosion | 0.10 | $160.46 |
| O5 | Cost Trap | 0.15 | $0.00 |
| O6 | Capital Break | 0.05 | $0.00 |
| **Probability-weighted finding** | **All outcomes** | **1.00** | **$187.76** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 0.40 → 0.40 | $320.55 → $263.73 |
| R1 | O2 | 0.15 → 0.15 | $445.61 → $369.78 |
| R1 | O3 | 0.15 → 0.15 | $106.00 → $88.70 |
| R1 | O4 | 0.10 → 0.10 | $184.34 → $160.46 |
| R1 | O5 | 0.15 → 0.15 | $34.54 → $0.00 |
| R2 | O2 | 0.15 → 0.15 | $369.78 → $352.77 |