# ADNT refute

The model largely survives challenge. I found two central-value calculation errors: the period-stub interest/tax inputs were not blended consistently, and terminal net income was grown mechanically instead of rebuilt from terminal operating inputs. They offset at the portfolio level:

- O1 changes from **$46.09 to $46.07**.
- O2 changes from **$20.36 to $20.38**.
- O3 and O4 remain **$0** after the common-equity floor.
- Probability-weighted value remains **$22.22 per share**; unrounded, it rises from $22.2185 to $22.2223.

I also corrected the terminal-return test. O1’s return on new capital is modestly above the 9.51% hurdle when properly measured using NOPAT, contrary to the model’s statement that it was below the hurdle. That does not change cash flows, but it means O1’s terminal economics require the structural installed-footprint moat to remain operative.

All monetary amounts are USD millions except per-share figures. **S** means sourced fact, **D** derived amount, and **J** judgment.

## Findings

### R1 — Period-stub interest and tax were not blended consistently

Each forecast period combines 322/365 of one Adient fiscal year and 43/365 of the next. Revenue, margins and reinvestment were blended, but the original calculation used the first fiscal year’s entire interest rate and tax floor.

I corrected each applicable input to:

\[
x_t=(322/365)x_{\mathrm{FY1}}+(43/365)x_{\mathrm{FY2}}
\]

This raises O1 and O2 approximately one cent per share each and raises the weighted value by one cent before the terminal correction. This is a reproduced calculation error, not an assumption change.

### R2 — Terminal net income was not independently rebuilt

The original terminal calculation multiplied period-10 common net income by \(1+g\). That does not reconcile terminal EBIT, opening debt, terminal interest, jurisdictional tax floors and noncontrolling interests.

The corrected terminal calculation is:

\[
\begin{aligned}
EBIT_T &= EBITDA_T-D\&A_T-SBC_T\\
Pretax_T &= EBIT_T-Interest_T\\
NI_T &= Pretax_T-Tax_T-NCI_T\\
OCF_T &= NI_T+D\&A_T-Capex_T-\Delta WC_T-Other_T+Borrowing_T
\end{aligned}
\]

This reduces O1 by $0.03 and increases O2 by less than half a cent. The weighted effect rounds to negative one cent, offsetting R1.

### R3 — Terminal return on new capital used the wrong earnings numerator

The model compared reinvestment with common net income after interest and NCI. The required operating return test uses NOPAT:

\[
NOPAT=EBIT(1-\text{operating tax rate})
\]

Corrected results:

| Outcome | Terminal NOPAT (D) | Net investment (D) | \(g/\) reinvestment rate (D) | Incremental NOPAT/net investment (D) | Hurdle |
|---|---:|---:|---:|---:|---:|
| O1 | $628.60 | $91.16 | 10.34% | 10.19% | 9.51% |
| O2 | 410.60 | 46.53 | 8.83% | 8.74% | 9.51% |
| O3 | 170.26 | 37.90 | 0% | 0% | 9.51% |

Thus O1 earns approximately 68–83 basis points above the hurdle, not below it. This does not itself change value because the cash-flow schedule is unchanged.

The required supporting moat is the whole-company localized just-in-time footprint: Adient reports approximately 200 manufacturing/assembly facilities in 29 countries and describes customer-proximate, just-in-time production. The barrier is installed capacity, customer qualification and the disruption cost of duplicating a localized supply network; the benefit is retained eligibility and demand rather than material pricing power. Rival footprint expansion, program re-sourcing and OEM insourcing remain erosion channels. The modest O1 premium is supportable; a materially higher terminal return would not be supported by the evidence. [Adient 2025 Form 10-K, Business—Operations and Manufacturing, pp. 5–7](https://www.sec.gov/Archives/edgar/data/1670541/000167054125000152/adnt-20250930.htm).

The other classifications also survive:

- Awarded-program switching costs remain time-boxed because purchase orders do not commit customers to fixed quantities and contracts commonly include annual price reductions. They do not support terminal excess returns. [Adient 2025 Form 10-K, Customer contracts and revenue recognition, pp. 48 and 74](https://www.sec.gov/Archives/edgar/data/1670541/000167054125000152/adnt-20250930.htm).
- The Asia ecosystem item remains assigned to Asia and time-boxed rather than structural.
- Product quality, current market share, liquidity and management execution remain non-moats.

### R4 — The reported pre-fade sensitivity froze more variables than disclosed

The report said that the sensitivity held FY2032 growth, segment margins, capex, D&A, working capital and other-reinvestment ratios through period 10. The script additionally froze SBC, NCI, tax floors, tax rates and interest rates.

Holding only the disclosed operating ratios produces:

| Outcome | Corrected fade value | Correct disclosed hold-pre-fade sensitivity |
|---|---:|---:|
| O1 | $46.07 | $52.02 |
| O2 | 20.38 | 23.39 |
| O3 | 0 | 0 |
| Probability-weighted | **22.22** | **25.27** |

On a corrected common basis, the disclosure mismatch accounts for $0.46 of O1’s sensitivity and $0.12 of weighted sensitivity. The remaining difference from the originally reported $25.13 sensitivity comes from R1 and R2. Central outcome values are unaffected.

### R5 — Availability of the $86 million excess-cash amount remains unresolved

The arithmetic is correct: $886 million reported cash less the company’s approximate $800 million day-to-day operating requirement equals $86 million. [Adient FY2026 results, Appendix p. 2](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000114/a11042026adientform8-kex991.htm); [Adient FY2025 Q4 presentation, p. 24](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4-fy25-earnings-presentation-final.pdf).

The company does not disclose enough legal-entity detail to prove that all $86 million is immediately distributable. I did not remove it because there is also no primary evidence establishing that it is trapped or restricted. Removing the entire amount would reduce O1 and O2 by $1.13 each and weighted value by $0.85. This is a downside bound, not a supported correction.

### R6 — The 77.4 million alternative share count is not better supported

FY2026 adjusted EPS used 77.4 million weighted-average diluted shares, comprising 76.1 million basic weighted-average shares plus 1.3 million incremental dilution. That is an income-statement denominator covering the year, not the valuation-date count. [Adient FY2026 results, Appendix pp. 8–10](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000114/a11042026adientform8-kex991.htm).

The model’s 76.1 million valuation denominator—74.8 million period-end shares plus 1.3 million current dilution—remains the better date-matched estimate. Substituting 77.4 million would reduce O1 by $0.77, O2 by $0.34 and weighted value by $0.37, but the objection is rejected.

### R7 — O4’s event date is not precisely established

O4 stops cash flows at the beginning of period 5 although the narrative says restructuring occurs during that period. The ABL matures in October 2030, while other refinancing pressure extends into 2031, so the exact event date cannot be established from current evidence. The June 2026 filing reported $834 million of ABL availability and an October 2030 maturity; the August refinancing also replaced near-term notes, supporting uncertainty rather than an immediate default date. [Adient June 2026 Form 10-Q, Note 8—Debt](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000093/adnt-20260630.htm); [Adient August 20, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000100/adnt-20260820.htm).

As a test, assuming an event on January 31, 2031 includes 80 days of period-5 owner cash. Because that cash is negative, unfloored equity declines another $110.30 million, from negative $1,312.67 million to negative $1,422.97 million. Reported O4 value remains $0 after the floor. The timing issue therefore has no per-share valuation effect under the model’s policy and is left unapplied.

## Corrections and independent recomputation

### Security, date and constants

The security is Adient plc ordinary shares, listed on the NYSE under **ADNT**. The valuation date remains **November 12, 2026**.

- Treasury 10-year nominal par yield: **5.10% (S)** on November 12, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 12 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Damodaran implied U.S. ERP, trailing 12 months with adjusted payout: **4.41% (S)** on November 1, 2026. [Damodaran, Implied Equity Risk Premium data box](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Equity hurdle: **9.51% (D) = 5.10% + 4.41%**, without intermediate rounding.
- Diluted shares: **76.1 million (D)**.
- Excess assets: **$86 million (D/J)**.
- Opening debt: **$2,352 million (S)**.
- Operating invested capital: **$4,281 million (D)**.
- Financing share: **54.9404344779% (D) = $2,352/$4,281**.

Repeated decimal multiplication gives period-1 and period-10 discount factors of 1.0951 and 2.4804917653, respectively.

### TTM baseline

The research-stage baseline is mechanically correct under its stated filed-period convention: FY2025 plus the nine months ended June 2026 less the comparable nine months. It is a June 2026 TTM, not the subsequently furnished September 2026 full year.

| Line | FY2025 (S) | Current nine months (S) | Prior nine months (S) | TTM (D) |
|---|---:|---:|---:|---:|
| Revenue | $14,535 | $11,438 | $10,847 | **$15,126** |
| Net income attributable to Adient | (281) | 30 | (299) | **48** |
| D&A | 325 | 246 | 242 | **329** |
| Capital expenditures | 245 | 205 | 166 | **284** |
| Working-capital investment | 45 | (10) | 142 | **(107)** |

The source figures reconcile to the FY2025 annual financial statements and June 2026 interim statements. [Adient 2025 Form 10-K, consolidated statements and cash flows](https://www.sec.gov/Archives/edgar/data/1670541/000167054125000152/adnt-20250930.htm); [Adient June 2026 Form 10-Q, consolidated statements and cash flows](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000093/adnt-20260630.htm).

### Period-1 checks

FY2027 company guidance is $14.8–$15.0 billion revenue, $900–$925 million adjusted EBITDA, $300–$325 million capex and $105–$115 million cash taxes. The latest quarter’s annualized rates were $14.92 billion revenue, 6.14% adjusted EBITDA margin, $424 million capex, $348 million D&A and $92 million cash tax. [Adient FY2026 results, Appendix pp. 1, 3 and 11](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000114/a11042026adientform8-kex991.htm); [Adient FY2026 Q4 presentation, pp. 15–17](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf).

| Outcome | Revenue (D) | EBITDA margin (D) | Capex (D) | D&A (D) | Tax (D) | Interest (D) | Owner cash (D) |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $15,157.47 | 6.1711% | $318.31 | $333.10 | $109.41 | $182.28 | $148.91 |
| O2 | 15,030.44 | 5.8174% | 307.24 | 330.67 | 109.41 | 182.28 | 91.95 |
| O3 | 14,653.33 | 4.9609% | 270.27 | 322.37 | 88.23 | 188.85 | (6.57) |
| O4 | 14,286.99 | 4.0142% | 254.09 | 314.31 | 77.64 | 196.12 | (141.02) |

O1 and O2 remain consistent with guidance and run rates. The lower O3 and O4 figures are explained by their respective customer-loss and financing-failure mechanisms. The capex normalization away from the annualized fourth-quarter rate is supported by the $300–$325 million company guide.

The September 30 balance sheet is still carried to November 12 because no intervening balance sheet was filed. Cash flows from October 1 through November 12 precede the valuation date and are excluded; assuming no material intervening change in debt or excess cash remains a disclosed judgment rather than a newly discovered calculation error.

### Corrected terminal bridges

| Line | O1 | O2 | O3 |
|---|---:|---:|---:|
| Terminal revenue (D) | $18,898.51 | $16,476.78 | $12,632.44 |
| Terminal EBIT (D) | 838.14 | 570.28 | 227.02 |
| Interest (D) | (209.48) | (212.55) | (243.74) |
| Tax (D) | (157.17) | (100.17) | (50.00) |
| NCI (D) | (97.64) | (102.33) | (76.33) |
| Net income attributable to common (D) | **373.85** | **155.24** | **(143.06)** |
| D&A (D) | 396.87 | 362.49 | 277.91 |
| Capex (D) | (412.44) | (326.63) | (227.38) |
| Working-capital investment (D) | (18.90) | (16.48) | — |
| Other reinvestment (D) | (56.70) | (65.91) | (88.43) |
| Net borrowing (D) | 50.09 | 25.56 | 20.82 |
| Terminal owner cash (D) | **332.77** | **134.27** | **(160.13)** |
| Terminal growth (J) | 1.5% | 1.0% | 0% |
| Terminal value (D) | **$4,154.49** | **$1,577.81** | **$(1,683.82)** |

### Corrected valuation

| Component | O1 | O2 | O3 | O4 |
|---|---:|---:|---:|---:|
| PV explicit owner cash (D) | $1,745.41 | $828.79 | $(892.57) | $(1,398.67) |
| PV terminal value (D) | 1,674.87 | 636.09 | (678.83) | — |
| Excess assets (D/J) | 86.00 | 86.00 | 86.00 | 86.00 |
| Unfloored common equity (D) | **$3,506.27** | **$1,550.88** | **$(1,485.39)** | **$(1,312.67)** |
| Per share before floor (D) | $46.07 | $20.38 | $(19.52) | $(17.25) |
| Reported per share after floor (D) | **$46.07** | **$20.38** | **$0** | **$0** |

The owner-cash bridge, debt-share roll-forward and operating balance sheet independently reconcile in every period:

\[
Debt_t=Debt_{t-1}+L(Capex-D\&A+\Delta WC+Other)
\]

\[
IC_t=IC_{t-1}+Capex-D\&A+\Delta WC+Other
\]

No unexplained balancing amount was required. The probability total independently equals exactly 1.00.

The distinct outcome architecture also holds:

- O1 is a localization/program-renewal mechanism.
- O2 is continued operating stagnation despite financial survival.
- O3 is a customer-pricing and program-loss mechanism without assuming default.
- O4 separately captures refinancing failure and restructuring.

The survival condition in O3 prevents overlap with O4’s default tail. The recent refinancing and current liquidity are contrary evidence against O4, while the October 2030 ABL maturity, leverage and customer-contract risks support retaining a small separate default outcome. No probability rationale contradicts the primary evidence, so probabilities do not change.

The independent calculation is in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261113T000649Z-ed10/workings/04-refute-audit.ps1), SHA-256 `C9523D9288FFB62C756FB7235D314EA2F777582184570625E163AAB897B4282D`. It uses PowerShell decimal arithmetic and repeated decimal discount-factor multiplication.

Sources were retrieved or rechecked November 12, 2026, 18:58–19:07 CST. FY2026 results were furnished and unaudited; the FY2026 Form 10-K had not been filed by the valuation date.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The 322/365 and 43/365 period construction was applied to operating drivers but not to interest rates and tax floors. Recalculation blends every time-dependent input consistently. | Confirmed | Yes | O1 **+$0.01 exact**; O2 **+$0.01 exact**; O3/O4 $0 after floor; weighted **+$0.01 exact** |
| R2 | Calculation error | Terminal common NI was multiplied by \(1+g\) rather than rebuilt from terminal EBIT, opening debt interest, tax and NCI. | Confirmed | Yes | O1 **−$0.03 exact**; O2 **+$0.00 exact**; O3/O4 $0 after floor; weighted **−$0.01 exact** |
| R3 | Calculation error | Terminal return on new capital used common NI rather than NOPAT. Correct O1 returns are 10.34% and 10.19%, above the 9.51% hurdle; O2 remains below it. | Confirmed | Yes | O1–O4 and weighted value **$0 exact**; analytical disclosure corrected |
| R4 | Calculation error | The hold-pre-fade sensitivity also froze SBC, NCI, tax and interest despite describing only operating ratios. | Partly confirmed | Yes, sensitivity only | Central values $0; isolated sensitivity effect: O1 **+$0.46 exact**, O2/O3/O4 $0, weighted **+$0.12 exact** |
| R5 | Assumption | The $86 million excess-cash arithmetic is correct, but legal-entity mobility is undisclosed. Removing all $86 million is a downside bound, not a sourced central correction. | Unresolved | No | O1 **−$1.13 bound**; O2 **−$1.13 bound**; O3/O4 $0 after floor; weighted **−$0.85 bound** |
| R6 | Assumption | The alternative 77.4 million denominator is a full-year weighted average. It is less date-matched than 74.8 million period-end shares plus 1.3 million estimated dilution. | Rejected | No | O1 **−$0.77 estimate**; O2 **−$0.34 estimate**; O3/O4 $0; weighted **−$0.37 estimate** |
| R7 | Assumption | O4’s precise restructuring date is not established. Including 80 days of period-5 cash lowers unfloored equity by $110.30 million but does not penetrate the common-equity floor. | Unresolved | No | O4 **$0 after-floor bound**; other outcomes and weighted value $0 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Localized renewal | $46.09 | **$46.07** |
| O2 — Managed stagnation | 20.36 | **20.38** |
| O3 — Customer squeeze | 0 | **0** |
| O4 — Refinancing failure | 0 | **0** |
| Probability-weighted | **$22.22** | **$22.22** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Localized renewal | 27% | **$46.07** |
| O2 | Managed stagnation | 48% | **$20.38** |
| O3 | Customer squeeze | 22% | **$0.00** |
| O4 | Refinancing failure | 3% | **$0.00** |
| **Total / weighted** |  | **100%** | **$22.22** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 27% → 27% | $46.09 → $46.11 |
| R1 | O2 | 48% → 48% | $20.36 → $20.38 |
| R1 | Weighted | 100% → 100% | $22.22 → $22.23 |
| R2 | O1 | 27% → 27% | $46.11 → **$46.07** |
| R2 | O2 | 48% → 48% | $20.38 → **$20.38** |
| R2 | Weighted | 100% → 100% | $22.23 → **$22.22** |
| R3 | O1–O4 | Unchanged | Central values unchanged; terminal-return disclosure corrected |
| R4 | O1 | 27% → 27% | Central $46.07 → $46.07; hold-pre-fade sensitivity $51.55 → **$52.02** |
| R4 | O2 | 48% → 48% | Central $20.38 → $20.38; hold-pre-fade sensitivity $23.36 → **$23.39** |
| R4 | Weighted | 100% → 100% | Central $22.22 → $22.22; hold-pre-fade sensitivity $25.13 → **$25.27** |