# Intel Corporation (INTC): refute-stage report

## Result

The DCF arithmetic, discounting, terminal values, financing formula, operating-balance-sheet roll-forwards, and partition tests independently reproduce. I found one applied valuation correction: Intel’s latest management guidance supports **5.440 billion diluted shares**, not the modeled 5.378 billion. Correcting the divisor reduces the probability-weighted scenario value from **$21.08 to $20.84 per share**.

Three non-valuation corrections also apply:

- TTM cash capital reinvestment omitted $953 million of finance-lease payments, changing mechanical owner cash from **$(12.896) billion to $(13.849) billion**.
- Period ends were labeled one day early; P1 ends **2027-11-11**, and P10 ends **2036-11-11**.
- The generic IP-portfolio moat did not meet the policy’s benefit-and-durability standard and is reclassified as not demonstrated. No modeled value relied on it.

Outcomes and probabilities remain unchanged. Figures marked **S** are sourced facts, **D** are reproduced calculations, and **J** are judgments.

## Findings

### R1 — diluted share count understated

**Confirmed and applied.** Research used 5.315 billion cover-page shares plus 63 million Q3 treasury-stock-method shares, producing 5.378 billion. Intel subsequently gave a **5.44 billion Q4 fully diluted share-count forecast**, explicitly reflecting a full quarter of the August issuance. Because the valuation date falls in Q4, that is the better-supported valuation-date proxy. [Intel, Q3 2026 prepared remarks, p. 6, “fully diluted share count,” retrieved 2026-11-11 01:16 CST](https://d1io3yog0oux5.cloudfront.net/_47986fe477a6ac84fe34efbcbf38dd13/intel/db/887/9273/prepared_remarks/Q3%2726_Prepared_Remarks.pdf)

This changes only the divisor:

| Outcome | Equity value D | 5.378bn shares | 5.440bn shares | Effect |
|---|---:|---:|---:|---:|
| O1 | 148,886.56 | $27.68 | **$27.37** | **$(0.32)** |
| O2 | 116,364.74 | $21.64 | **$21.39** | **$(0.25)** |
| O3 | 140,438.02 | $26.11 | **$25.82** | **$(0.30)** |
| O4 | 26,659.53 | $4.96 | **$4.90** | **$(0.06)** |
| O5 | 27,282.91 | $5.07 | **$5.02** | **$(0.06)** |
| Weighted | — | $21.08 | **$20.84** | **$(0.24)** |

### R2 — finance-lease cash reinvestment omitted from the baseline

**Confirmed and applied to the TTM baseline.** The original “gross cash capex” included PP&E additions reported in investing and financing activities but excluded finance-lease payments. Intel itself subtracts those payments separately in its adjusted-free-cash-flow reconciliation. Reported payments were $105 million in FY2025, $951 million in 9M2026, and $103 million in 9M2025:

\[
105+951-103=\mathbf{953}
\]

[Intel 2025 Form 10-K, MD&A “Adjustments to Cash from Operating Activities,” adjusted-FCF table](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm); [Intel Q3 2026 Form 10-Q, cash flows pp. 6–7](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm). Retrieved 2026-11-11 01:16 CST.

The corrected TTM bridge is:

\[
-12{,}032+12{,}619-16{,}808-1{,}032-596+4{,}000
=\mathbf{-13{,}849}
\]

TTM cash capital reinvestment/revenue becomes **28.06%**, and the mechanical owner-cash margin becomes **(23.12)%**.

I did not force this historical correction into future scenario capex. Interim filings do not disclose new finance-lease liabilities or a forward lease schedule sufficient to modify `L` or allocate future payments by outcome.

### R3 — period endpoints were one day early

**Confirmed and applied.** The governing rule says period `t` ends `t` years after the November 11, 2026 valuation date. The model labeled periods using `AddYears(t).AddDays(-1)`.

| Period | Correct end | Period | Correct end |
|---|---:|---|---:|
| P1 | 2027-11-11 | P6 | 2032-11-11 |
| P2 | 2028-11-11 | P7 | 2033-11-11 |
| P3 | 2029-11-11 | P8 | 2034-11-11 |
| P4 | 2030-11-11 | P9 | 2035-11-11 |
| P5 | 2031-11-11 | P10 | 2036-11-11 |

The discount factors already used exact annual periods `t=1…10`; therefore the correction changes labels and partition observation dates but has **$0.00** valuation effect.

### R4 — aggregate IP portfolio did not establish a moat

**Confirmed and applied, with no value effect.** Research grouped patents, copyrights, trade secrets, process recipes, and design libraries into one time-boxed protected-IP moat. Intel discloses that products can become obsolete before related patents expire, competitors can license some patents, and no single IP right is significant to the business. The filing does not identify the patent, protected economic benefit, expiry date, or measured cost/yield advantage needed by the policy. [Intel 2025 Form 10-K, Business, “Intellectual Property,” and Risk Factors, “We cannot always protect our IP,” retrieved 2026-11-11 01:16 CST](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm)

Correction:

- The general patent/copyright portfolio becomes **not a moat—legal protection without an isolated economic benefit**.
- Trade secrets and process recipes remain possible evidence for process power, but only when tied to demonstrated yield, cycle-time, quality, or cost results competitors have not matched.
- No DCF value changes because no outcome’s terminal return or schedule was justified by the generic IP row. All terminal incremental returns remain below `r`.

The narrower x86 switching-cost classification survives. AMD shares the x86 ecosystem, so it does not protect Intel against AMD, but platform validation and migration costs can still impede substitution to Arm or RISC-V. Research already classified it as outcome-dependent rather than structural. [Intel 2025 Form 10-K, Business pp. 6–8 and Risk Factors pp. 36–37](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm)

### R5 — non-marketable investments lack current fair-value evidence

**Unresolved and not applied.** The model adds all $8.798 billion of equity investments at carrying amount. Only $311 million was marketable; $8.487 billion was non-marketable, including the Altera interest. The filing does not provide a current realizable value for the full non-marketable portfolio. [Intel Q3 2026 Form 10-Q, Note 8, “Equity Investments,” pp. 17–18](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

The downside effect would be **$(1.56) per share** for every outcome and the weighted value if the entire non-marketable balance were unrecoverable:

\[
8{,}487/5{,}440=\$1.5601
\]

That is a bound, not an estimate. Carrying value could also understate realizable value, and the filing does not support a replacement amount.

### R6 — O1’s exact external-revenue path remains weakly supported

**Unresolved and not applied.** O1 grows recurring external Foundry revenue from $0.8 billion in P1 to $30 billion in P10. Primary evidence supports engagements and a possible successful-platform mechanism, but it does not disclose committed wafer volumes, pricing, take-or-pay protection, or a binding 14A anchor order. Q3 external revenue was $411 million and was primarily non-recurring. [Intel Q3 prepared remarks, pp. 1–2 and 5](https://d1io3yog0oux5.cloudfront.net/_47986fe477a6ac84fe34efbcbf38dd13/intel/db/887/9273/prepared_remarks/Q3%2726_Prepared_Remarks.pdf); [Intel Q3 2026 Form 10-Q, MD&A pp. 33–36](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm)

The exact effect cannot be computed without substituting another unsupported volume and price path. O1 remains a conditional success outcome, and its partition test requires actual production, recurring revenue, and profitability rather than announcements.

### R7 — valuation-date balance-sheet stub remains unobservable

**Unresolved and not applied.** The opening balance sheet is dated September 26, while future cash flows begin November 11. The model excludes September 27–November 10 operating cash flow and uses September balances as proxies. No primary filing reports an intervening balance sheet, so the signed per-share effect cannot be established.

## Corrections and independent model audit

### Corrected constants

`r = 9.39% = 4.98% Treasury 10-year par yield observed 2026-11-10 + 4.41% Damodaran TTM adjusted-payout ERP dated 2026-11-01; valuation date 2026-11-11; diluted shares 5,440 million J/S; excess assets $52,803 million J/D; debt $50,134 million S; opening invested capital $128,887 million D; L = 38.897639%; schedules in USD millions.`

The rate inputs independently verify. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 2026-11-10 row, retrieved 2026-11-11 01:16 CST](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=202611&type=daily_treasury_yield_curve); [Damodaran Online, November 1, 2026 implied ERP, retrieved 2026-11-11 01:16 CST](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

\[
0.0498+0.0441=0.0939
\]

Probabilities independently sum to exactly `1.000000000`.

### Corrected TTM baseline

| Line | FY2025 | 9M2026 | 9M2025 | Corrected TTM |
|---|---:|---:|---:|---:|
| Revenue S/D | 52,853 | 46,218 | 39,179 | **59,892** |
| Net loss attributable to Intel S/D | (267) | (11,441) | 324 | **(12,032)** |
| D&A S/D | 11,706 | 9,592 | 8,679 | **12,619** |
| PP&E cash additions D | 17,672 | 11,834 | 13,651 | **15,855** |
| Finance-lease capital payments S/D | 105 | 951 | 103 | **953** |
| Total cash capital reinvestment D | 17,777 | 12,785 | 13,754 | **16,808** |
| Working-capital investment D | (498) | 1,117 | (413) | **1,032** |
| Other identified reinvestment S/D | — | 596 | — | **596** |
| Term-debt net borrowing D | (3,750) | 4,000 | (3,750) | **4,000** |
| Mechanical owner cash D | — | — | — | **(13,849)** |

### Period-1 audit

The independent run reproduced:

- Remaining Q4 midpoint revenue: `15,500 × 46 / 91 = 7,835.16`.
- Q3 annualized revenue: **$66.052 billion**.
- Q3 annualized D&A: **$12.928 billion**.
- Q3 annualized PP&E cash capex: **$16.876 billion**.
- Separately annualized Q3 finance-lease payments: **$476 million**.

[Intel Q3 2026 release, Business Outlook and financial statements](https://www.intc.com/news-events/press-releases/detail/1786/intel-reports-third-quarter-2026-financial-results); [Intel Q2 and Q3 2026 Forms 10-Q, cash-flow statements](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm). Retrieved 2026-11-11 01:16 CST.

| ID | P1 revenue | GM | PP&E capex | D&A | Tax on positive pretax | Result |
|---|---:|---:|---:|---:|---:|---|
| O1 | 61,300 | 37.5% | 24,500 | 13,500 | 31% | Consistent with success-path 2027 capacity build |
| O2 | 61,300 | 37.5% | 21,000 | 13,500 | 31% | Consistent with near-term investment before retrenchment |
| O3 | 61,300 | 37.5% | 20,000 | 13,500 | 31% | Consistent before P2 capital-transfer event |
| O4 | 57,500 | 35.0% | 17,500 | 13,500 | 0% | Below guidance/run rate by outcome mechanism |
| O5 | 55,000 | 32.0% | 17,600 | 12,650 | 0% | Below guidance/run rate by distress mechanism |

No additional P1 correction is supported.

### DCF and operating-balance-sheet recomputation

The independent script rebuilt segment revenues from their growth drivers, income through NI attributable to common, owner cash, debt, PP&E and working capital, terminal cash flow, and discounting. It did not import model output.

| ID | PV P1–P10 owner cash | PV terminal | Equity value | Corrected per share | Zero borrowing | P5 ratios held | Terminal RONC: implied / balance sheet |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 11,877.98 | 84,205.58 | 148,886.56 | **$27.37** | $22.23 | $16.91 | 8.95% / 8.69% |
| O2 | 22,415.91 | 41,145.84 | 116,364.74 | **$21.39** | $19.98 | $24.83 | 8.10% / 7.94% |
| O3 | 27,891.87 | 59,743.15 | 140,438.02 | **$25.82** | $23.10 | $24.99 | 8.10% / 7.90% |
| O4 | (23,563.40) | (2,580.07) | 26,659.53 | **$4.90** | $4.87 | $1.96 | 0% / 0% |
| O5 | (25,520.09) | — | 27,282.91 | **$5.02** | $4.62 | n.m. | n.m. |

The operating-balance-sheet roll-forward error was zero at full decimal precision in every outcome:

\[
IC_t=IC_0+\sum_{j=1}^{t}
(\text{capex}-\text{D\&A}+\Delta WC+\text{other reinvestment})
\]

No terminal return exceeds `r`; therefore the model does not assume perpetual excess returns requiring a structural moat.

### Partition and probability audit

The partition remains mutually exclusive and exhaustive:

| Outcome | Reproduced test |
|---|---|
| O1 | Passes the external designs, two-year external-revenue, and Foundry-profit tests in P6 |
| O2 | Passes the product-profit, owner-cash, margin, and non-positive-borrowing tests at P10 |
| O3 | Qualifying separation/capital-transfer flag occurs in P2 and has precedence |
| O4 | Fails O1 and O2 and remains the integrated residual |
| O5 | Qualifying restructuring occurs in P4 and overrides every operating outcome |

The ordered precedence removes overlap. O4 covers all remaining retained-control futures. No omitted company-level mechanism is established by current primary evidence, and no filing or company announcement after the valuation date exists because the valuation date is today. Probabilities therefore remain 32%, 34%, 15%, 16%, and 3%.

Reproducible calculations are in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/INTC/INTC-20261111T060750Z-bd4b/workings/04-refute-recompute.ps1), SHA-256 `8F2EDEC8376C80489F3EC80AC4F538C765E99C874AC0557424D0C80DF37AC972`.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | Intel’s Q4 prepared remarks guide to 5.440bn fully diluted shares, versus the 5.378bn proxy. Recommend using the latest company diluted-count guidance. | Confirmed | Yes | O1 $(0.32); O2 $(0.25); O3 $(0.30); O4 $(0.06); O5 $(0.06); weighted **$(0.24)**, estimates |
| R2 | Calculation error | TTM gross cash reinvestment omitted $953m of finance-lease payments separately deducted in Intel’s adjusted-FCF presentation. Corrected TTM owner cash is $(13.849)bn. | Confirmed | Yes, baseline | Scenario effects cannot be computed because future lease additions and payments are undisclosed; no unsupported forward adjustment made |
| R3 | Calculation error | Period endpoints were labeled one day early; each must end on November 11. Discount exponents were already correct. | Confirmed | Yes | O1–O5 and weighted **$0.00**, exact |
| R4 | Assumption | The aggregated IP portfolio lacked a specific economic benefit, protected right, expiry, or rival-exclusion evidence. Reclassify it as undemonstrated; retain specific trade secrets only when linked to measured process results. | Confirmed | Yes | O1–O5 and weighted **$0.00**, exact, because no value relied on this row |
| R5 | Assumption | $8.487bn of the separately valued equity portfolio is non-marketable and lacks a current realizable-value disclosure. Retain carrying value pending better evidence. | Unresolved | No | O1–O5 and weighted **$(1.56) downside bound** if the entire non-marketable balance is unrecoverable; upside unquantified |
| R6 | Assumption | O1’s $30bn P10 external-revenue figure lacks disclosed committed volume or pricing. Retain as a conditional representative path, not a sourced contract amount. | Unresolved | No | Cannot compute without substituting another unsupported volume/pricing path |
| R7 | Assumption | September 26 balances are used at November 11, while intervening cash generation and investment are omitted. No intervening balance sheet exists. | Unresolved | No | Cannot compute from available primary evidence |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Foundry platform | $27.68 | **$27.37** |
| O2 Product-led IDM | $21.64 | **$21.39** |
| O3 Strategic separation | $26.11 | **$25.82** |
| O4 Integrated erosion | $4.96 | **$4.90** |
| O5 Financial restructuring | $5.07 | **$5.02** |
| **Probability-weighted scenario value** | **$21.08** | **$20.84** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Foundry platform | 32% | **$27.37** |
| O2 | Product-led IDM | 34% | **$21.39** |
| O3 | Strategic separation | 15% | **$25.82** |
| O4 | Integrated erosion | 16% | **$4.90** |
| O5 | Financial restructuring | 3% | **$5.02** |
| **Probability-weighted scenario value** |  | **100%** | **$20.84** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 32% → 32% | $27.68 → **$27.37** |
| R1 | O2 | 34% → 34% | $21.64 → **$21.39** |
| R1 | O3 | 15% → 15% | $26.11 → **$25.82** |
| R1 | O4 | 16% → 16% | $4.96 → **$4.90** |
| R1 | O5 | 3% → 3% | $5.07 → **$5.02** |
| R1 | Weighted | 100% → 100% | $21.08 → **$20.84** |
| R2 | Baseline | n.a. | TTM mechanical owner cash $(12.896)bn → **$(13.849)bn** |
| R3 | All | Unchanged | Values unchanged; period-end labels corrected |
| R4 | Research moat | n.a. | Generic IP portfolio moat → **not demonstrated; $0 valuation change** |