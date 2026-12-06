# TELUS Corporation — Refute stage

**Conclusion:** Three valuation errors are confirmed and corrected. The probability-weighted scenario value falls from **C$20.51 to C$20.32 per share**. Outcomes and probabilities remain unchanged.

All monetary values are C$ millions unless stated otherwise. **S** = sourced fact, **D** = derived calculation, **J** = judgment. Sources were retrieved on **2026-11-15 at 03:46 CST**.

## Findings

### 1. Receivables securitization was incorrectly treated as ordinary debt

TELUS’s C$920 million securitization is secured by trade and customer-finance receivables, requires minimum advances of approximately C$920 million, and had remained at that level since year-end 2025. Under the prescribed financing policy it is operating funding tied to an operating asset, not ordinary debt. TELUS describes the arrangement in [Q3 2026 interim statements, Note 22, p. 43](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-1.htm).

Correction:

- General debt: C$31,360 S − C$920 S = **C$30,440 D**
- Operating invested capital: C$42,959 D − C$920 S = **C$42,039 D**
- `L`: C$30,440 / C$42,039 = **72.408954% D**, rather than 72.999837%
- The securitization cost is moved into operating expense and removed from financing interest. Because TELUS does not disclose its standalone rate, I use the same outcome interest rate for both classifications, making the opening pretax effect neutral J.

The lower `L` reduces future net borrowing and lowers weighted value by **C$0.019 per share D**.

### 2. The Gordon terminal formula did not match the modeled debt path

The model correctly forecast terminal net borrowing as `L × net investment`, but then assumed the entire P11 owner cash flow grew at `g = 2.5%`. Those statements cannot both hold unless P10 debt already equals `L × P11 net investment / g`.

With terminal investment growing at `g`, opening debt in later years is:

\[
D_n=D_{10}+L I_{11}\frac{(1+g)^{n-1}-1}{g}
\]

Interest and owner cash therefore contain both a growing component and a level component. Defining:

\[
A_{11}=EBIT_{11}(1-T)-NCI_{11}-(1-L)I_{11}
\]

\[
G_{11}=A_{11}-i(1-T)\frac{LI_{11}}{g}
\]

\[
H=-i(1-T)\left(D_{10}-\frac{LI_{11}}{g}\right)
\]

the exact terminal value is:

\[
TV_{10}=\frac{G_{11}}{r-g}+\frac{H}{r}
\]

The original model instead used `(G11 + H)/(r − g)`. Correcting this lowers weighted value by **C$0.143 per share D**, principally in O3.

| ID | P10 debt | P11 net investment | Terminal debt rate | P11 owner cash | Growing component | Level component | Original Gordon TV | Correct TV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 25,037.8 D | 936.1 D | 5.2% J | 3,385.7 D | 3,305.5 D | 80.2 D | 47,955.7 D | **47,658.7 D** |
| O2 | 27,335.3 D | 1,079.1 D | 5.4% J | 3,460.6 D | 3,303.3 D | 157.3 D | 49,016.6 D | **48,434.1 D** |
| O3 | 31,242.5 D | 1,677.1 D | 5.5% J | 3,881.4 D | 3,173.2 D | 708.3 D | 54,977.9 D | **52,354.5 D** |
| O4 | 28,599.5 D | 978.9 D | 6.0% J | 2,103.6 D | 2,114.6 D | (11.0) D | 29,795.9 D | **29,836.7 D** |

O4 rises slightly because its level component is negative; the other outcomes fall.

### 3. The diluted denominator used an outdated common-share count

The filing reported **1,592 million common shares and 23 million equity-settled RSUs/DSUs at October 31, 2026**, versus the model’s September 30 count of 1,590 million plus 22.920326 million RSUs. The corrected constant count is therefore:

\[
1,592+23=\mathbf{1,615\ million\ shares}
\]

Source: [TELUS Q3 2026 MD&A, §7.10, p. 40](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-2.htm).

The separately reported three million options are excluded because their weighted exercise price was C$20.69 and full inclusion would ignore exercise proceeds; TELUS permits net-equity settlement. Fully including them gives a conservative 1,618 million-share upper-bound denominator and would reduce the weighted value from C$20.32 to approximately **C$20.28**, but that is not applied. Option terms are in [Q3 2026 interim statements, Note 14(d), pp. 32–33](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-1.htm).

The applied denominator correction lowers weighted value by **C$0.026 per share D**.

### 4. The reported `L` constant contained a transcription error

Before the securitization correction, C$31,360 / C$42,959 equals **72.999837%**, not 73.000302%. The calculation script used the correct quotient, so this was a reporting error with no valuation effect. The final corrected `L` is 72.408954%.

### 5. The spectrum moat was too broadly classified as structural

The earlier research placed all licensed Canadian spectrum in one structural moat. ISED records show that some TELUS AWS-3 and initial 2500 MHz licences expire during 2035, inside P9, while later 2500 MHz, 600 MHz and 3500 MHz licences extend to 2038–2041.

The classification is corrected to:

- **Time-boxed:** issued AWS-3 and applicable 2500 MHz licences expiring in 2035.
- **Structural beyond P10:** issued bands with expiries after November 2036, including applicable 600 MHz and 3500 MHz licences.
- Each licence ends at expiry, revocation, reallocation or adverse renewal terms; a “high expectation” of renewal is not an already-issued renewal.

Evidence: [ISED, TELUS spectrum transfer records and 2035 expiries](https://ised-isde.canada.ca/site/spectrum-management-telecommunications/en/radiocommunications/spectrum-licensing/deemed-transfer-spectrum-licences-held-telus-communications-company), [ISED, 2500 MHz licensing consultation](https://ised-isde.canada.ca/site/spectrum-management-telecommunications/en/learn-more/key-documents/consultations/consultation-revisions-2500-2690-mhz-band-plan), and [ISED, 3500 MHz licence conditions](https://www.ised-isde.canada.ca/site/spectrum-management-telecommunications/en/licences-and-certificates/conditions-licence-appendices/l10-35-ghz-spectrum-licences-issued-2021-auction-or-transition-process).

No valuation changes: O1 and O2 terminal excess returns remain supported by the separately classified installed fibre, radio, backhaul and access-network efficient-scale moat and by spectrum licences extending beyond P10. Corrected terminal returns on new capital are:

| ID | Terminal NOPAT | Reinvestment rate | Return on new capital | Balance-sheet ROIC | Comparison with `r` |
|---|---:|---:|---:|---:|---|
| O1 | 4,633.9 D | 20.20% D | **12.38% D** | 12.80% D | Above 9.56% |
| O2 | 4,881.1 D | 22.11% D | **11.31% D** | 12.68% D | Above 9.56% |
| O3 | 5,650.6 D | 29.68% D | **8.42% D** | 12.79% D | New-capital return below `r` |
| O4 | 3,670.2 D | 26.67% D | **9.37% D** | 9.15% D | Below `r` |

### 6. D&A fade remains material but cannot be disproved

D&A/revenue was approximately 19%–20% throughout FY2021–FY2025 and 19.8% at the Q3 annualized run rate. The model fades it to 10.5%–11% by P10 without an asset-cohort roll-forward. TELUS reports long useful-life ranges—outside plant 17–40 years, inside plant 4–25 years, customer relationships 4–15 years and software 3–10 years—but does not disclose the age distribution necessary to re-derive future D&A. See [TELUS 2025 Annual Report, Note 1(h), estimated useful-life table](https://www.sec.gov/Archives/edgar/data/868675/000110465926013854/tu-20251231xex99d4.htm).

The evidence establishes uncertainty, not that the fade is wrong. I therefore leave it unapplied. Holding only D&A/revenue at its P5 level of 15% from P6 onward would change values by:

- O1: **−C$0.70 estimate**
- O2: **−C$0.84 estimate**
- O3: **−C$0.92 estimate**
- O4: **−C$0.49 estimate**
- Weighted: **−C$0.71 estimate**

This sensitivity is not included in the corrected value.

### 7. The O1 Health sale price remains unsupported

The C$2.6 billion Health recoverable amount is a Level 3 discounted-cash-flow estimate of fair value less disposal costs, not a signed bid. The filing also says a disposal group would be separately classified if a sale became highly probable; no such classification was reported. See [Q3 2026 interim statements, Note 18(b)–(c), pp. 38–40](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-1.htm).

Thus the model’s C$2.470 billion P2 proceeds remain a transparent but weak judgment. No correction is applied because the evidence does not establish the sale’s scope, price, retained stake, tax cost or lost cash flows. A one-variable sale-price sensitivity would not represent a complete outcome.

## Reverification and corrections

### Security, rate and latest information

The security remains **TELUS Corporation Common Shares, NYSE: TU**, valued on **2026-11-15**. The official TELUS newsroom shows no company release after November 6 and before the valuation date that changes the outcomes or supplies signed Health transaction terms. [TELUS Newsroom](https://www.telus.com/en/about/newsroom).

The common hurdle is confirmed:

- Treasury nominal ten-year par yield: **5.15% S**, November 13, 2026, [U.S. Treasury Daily Treasury Par Yield Curve Rates, 11/13/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Implied ERP: **4.41% S**, November 1, 2026, trailing 12-month adjusted payout, [Aswath Damodaran ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- `r = 0.0515 + 0.0441 = 0.0956`, or **9.56% D**.

### TTM re-derivation

TTM is FY2025 + 9M2026 − 9M2025. Primary sources are the [TELUS 2025 Annual Report, audited statements and Note 31](https://www.sec.gov/Archives/edgar/data/868675/000110465926013854/tu-20251231xex99d4.htm) and [TELUS Q3 2026 interim statements, statements of income/cash flows and Note 31](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-1.htm).

| Line | FY2025 | 9M2026 | 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Operating revenue | 20,346 S | 14,929 S | 15,116 S | **20,159 D** |
| Net income attributable to common | 1,113 S | (2,371) S | 821 S | **(2,079) D** |
| D&A | 4,059 S | 3,010 S | 3,007 S | **4,062 D** |
| Capex additions | 2,566 S | 2,030 S | 1,917 S | **2,679 D** |
| Working-capital investment | 105 S | (507) S | (68) S | **(334) D** |
| SBC expense | 144 S | 131 S | 121 S | **154 D** |

Raw owner-cash bridge:

| Component | Amount |
|---|---:|
| Net income attributable to common | (2,079) |
| Add D&A | 4,062 |
| Less capex | (2,679) |
| Less working-capital investment | +334 |
| Less other identified reinvestment | (587) |
| Add net borrowing | 198 |
| **Unnormalized owner cash** | **(751) D** |

The earlier TTM baseline and bridge therefore survive unchanged.

### Schedule and balance checks

The independent implementation reproduced every original model value to better than C$0.000001 per share before corrections. It also confirmed:

- Probability total: **1.000000000 D**
- P1 discount factor: **0.912741877 D**
- P10 discount factor: **0.401309799 D**
- Period 1 comprises 46 pre-year-end days plus 319 days of the next annual path.
- Each operating balance satisfies `closing invested capital = opening invested capital + net investment`.
- Each owner-cash bridge and P1–P10 present-value sum reproduces.
- O5’s unfloored value remains **negative C$6,496.0 D**, so its zero equity floor continues to bind.

O2 and O4 P1 capex were more than 10% below the Q3 annualized rate, but both remain close to the lower C$2.6 billion annual guidance: O2 reflects management’s stated capital-efficiency program, while O4 embeds demand erosion and lower deployment. This supports the assumptions sufficiently to leave them unchanged.

### Corrected valuation

| ID | PV of P1–P10 owner cash | PV of corrected terminal value | Excess assets | Equity value | Corrected per share | Net borrowing zero |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 15,461.9 D | 19,125.9 D | 1,331.0 | 35,918.8 D | **C$22.24** | C$22.48 |
| O2 | 16,070.3 D | 19,437.1 D | 1,331.0 | 36,838.4 D | **C$22.81** | C$22.16 |
| O3 | 17,174.0 D | 21,010.4 D | 1,331.0 | 39,515.3 D | **C$24.47** | C$22.13 |
| O4 | 7,542.4 D | 11,973.7 D | 1,331.0 | 20,847.1 D | **C$12.91** | C$12.12 |
| O5 | n/a | n/a | 1,331.0 | (6,496.0) D unfloored | **C$0.00** | C$0.00 |

Excess assets remain C$558 million excess cash plus C$773 million of Level 2 portfolio investments. The filing identifies those investments at fair value in [Q3 2026 interim statements, Note 20, p. 41](https://www.sec.gov/Archives/edgar/data/868675/000110465926123585/tm2624784d1_ex99-1.htm). No evidence established that they are restricted or trapped.

The complete decimal recomputation is in [04-refute-telus-audit.ps1](C:/Users/Dylan/projects/company-reports/TU/TU-20261115T074405Z-237d/workings/04-refute-telus-audit.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | C$920m of short-term borrowing is receivables securitization funding, not ordinary debt under the prescribed policy. TELUS Q3 2026 interim statements, Note 22, p. 43, identify the secured receivables, C$920m minimum advance and C$1.6bn facility. Reclassify debt 31,360→30,440, invested capital 42,959→42,039 and `L` 72.999837%→72.408954%. | Confirmed | Yes | Exact under the same-rate convention: O1 −0.016; O2 −0.019; O3 −0.037; O4 −0.020; O5 0.000; weighted −0.019. |
| R2 | Calculation error | The Gordon formula assumed all terminal owner cash grew at 2.5%, but debt equals P10 debt plus cumulative `L × investment`; after-tax interest therefore has growing and level components. Exact continuation is `G/(r−g)+H/r`, reproduced from each outcome’s P10 debt and P11 investment. | Confirmed | Yes | O1 −0.074; O2 −0.145; O3 −0.653; O4 +0.010; O5 0.000; weighted −0.143, exact. |
| R3 | Calculation error | The model retained 1,590m September common shares despite TELUS Q3 2026 MD&A §7.10, p. 40 reporting 1,592m common shares and 23m zero-cost RSUs/DSUs at October 31. Correct constant denominator is 1,615m. | Confirmed | Yes | O1 −0.029; O2 −0.029; O3 −0.032; O4 −0.017; O5 0.000; weighted −0.026, exact using filed rounded counts. |
| R4 | Calculation error | The constants line reported `31,360 / 42,959 = 73.000302%`; decimal division is 72.999837%. The underlying model script used the correct quotient. | Confirmed | Yes | O1–O5 and weighted C$0.000; disclosure-only correction, superseded by R1’s 72.408954%. |
| R5 | Assumption | “Licensed Canadian spectrum” cannot all be structural: ISED records show TELUS AWS-3 and applicable 2500 MHz licences expiring in 2035, while other bands extend beyond P10. Split the moat between time-boxed 2035 licences and structural post-2036 licences. Installed-network efficient scale remains separate support for O1/O2 terminal returns. | Partly confirmed | Yes | O1–O5 and weighted C$0.000; classification changes, but no modeled terminal return loses all qualifying support. |
| R6 | Assumption | D&A/revenue fades from approximately 19% to 10.5%–11% without an asset-cohort roll-forward. TELUS 2025 Annual Report Note 1(h) shows asset lives ranging from 3 to 40 years but not their age distribution, so the fade cannot be established or refuted. | Unresolved | No | P5 D&A ratio held from P6 estimate: O1 −0.696; O2 −0.836; O3 −0.920; O4 −0.492; O5 0.000; weighted −0.708. Not included in corrected value. |
| R7 | Assumption | O1’s C$2.470bn Health proceeds use 95% of the C$2.6bn Level 3 recoverable amount. TELUS Q3 2026 interim statements Note 18(b)–(c), pp. 38–40, show this is a DCF estimate and no disposal group was yet highly probable; no signed scope, price or closing date was disclosed. | Unresolved | No | Cannot compute without inventing transaction scope, retained ownership, taxes, proceeds and lost cash flows; no effect is included. |

## Workings

| Outcome | Modeled value | Independently reproduced model value | Corrected recomputed value |
|---|---:|---:|---:|
| O1 | C$22.36 | C$22.36 | **C$22.24** |
| O2 | C$23.00 | C$23.00 | **C$22.81** |
| O3 | C$25.19 | C$25.19 | **C$24.47** |
| O4 | C$12.94 | C$12.94 | **C$12.91** |
| O5 | C$0.00 | C$0.00 | **C$0.00** |
| **Probability-weighted** | **C$20.51** | **C$20.51** | **C$20.32** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1–O4 | Unchanged | O1 22.3593→22.3433; O2 23.0033→22.9845; O3 25.1891→25.1520; O4 12.9351→12.9150 |
| R2 | O1–O4 | Unchanged | O1 22.3433→22.2694; O2 22.9845→22.8396; O3 25.1520→24.4992; O4 12.9150→12.9251 |
| R3 | O1–O4 | Unchanged | O1 22.2694→22.2407; O2 22.8396→22.8102; O3 24.4992→24.4677; O4 12.9251→12.9084 |
| R4 | All | Unchanged | No valuation change; reported `L` arithmetic corrected |
| R5 | All | Unchanged | No valuation change; spectrum durability classification corrected |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Asset-led refocus | 36% | **C$22.24** |
| O2 | Cost-led repair | 32% | **C$22.81** |
| O3 | AI infrastructure scale | 11% | **C$24.47** |
| O4 | Competitive erosion | 18% | **C$12.91** |
| O5 | Funding restructuring | 3% | **C$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **C$20.32** |