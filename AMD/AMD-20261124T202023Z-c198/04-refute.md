# AMD — Stage 4: Refute

**Valuation date:** November 24, 2026  
**Units:** USD millions except per-share amounts and rates  
**Classification:** **[S]** sourced, **[D]** derived, **[J]** judgment

## Conclusion

The analysis largely holds. The outcome definitions and probabilities remain unchanged. I reproduced every original base value independently to the cent, but applied four findings:

1. Period 1 began on November 24 using September 26 working capital, improperly including 59 pre-valuation days. A transparent valuation-date bridge raises the probability-weighted value by **$0.15 per share**.
2. O4’s discount-rate sensitivities did not preserve the required equality `R = r` for a no-moat outcome.
3. O5’s recovery waterfall applied a 5% recovery to quoted long-term investments and omitted a recognized deferred-tax liability. Its unfloored recovery improves from **−$5.39 to −$4.82 per share**, but common equity remains zero.
4. The x86 moat combined two different barriers. The patent cross-license is finite and conditionally terminable; only the installed software ecosystem can support a beyond-period-10 moat, and its durability is outcome-dependent.

The corrected probability-weighted value is **$232.07 per share**, versus **$231.92** modeled.

The valuation date and retrieval date are the same, so there is no post-valuation interval to investigate. AMD’s latest primary materials found were its November 23 S-3 and the Exchange Act filings incorporated there through November 20. No later evidence affected an outcome.

## Findings and corrections

### R1 — Period-one working-capital timing

Period 1 runs from November 24, 2026 to November 24, 2027, but the model began with the September 26 balance-sheet NWC. It therefore charged cash flow for working-capital growth occurring during 59 days before the valuation date.

Reported operating NWC was:

- September 26, 2026: `9,209 + 11,463 + 3,023 − 7,756 − 6,231 − 499 = $9,209 million` **[D]**
- December 27, 2025: `6,315 + 7,920 + 2,160 − 2,929 − 5,250 − 402 = $7,814 million` **[D]**

The source amounts are in AMD’s September 2026 balance sheet, including the comparative December balance. [AMD Form 10-Q, Condensed Consolidated Balance Sheets, pp. 5–6](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), retrieved November 24, 2026.

Because AMD did not publish a November 24 balance sheet, I applied the latest reported daily change only as a transparent bridge:

`$9,209 + ($9,209 − $7,814) × 59 / 273 = $9,510.48 million` **[D/J]**

That reduces period-one working-capital investment by **$301.48 million**. It also reduces permitted borrowing by `12.1924% × $301.48 = $36.76 million`; period-one owner cash flow therefore rises by approximately **$264.72 million**, with smaller later interest effects. The exact valuation-date NWC remains unknown, so the timing problem is confirmed while the bridge amount is a judgment.

### R2 — No-moat sensitivity must keep `R = r`

O4 has no period-10 moat, so terminal `R` must equal `r`. The original sensitivities changed the discount rate to 8.33% and 10.33% but left `R` fixed at 9.33%.

After the R1 timing correction, a fixed-R calculation would produce $39.45 and $32.95. Enforcing `R = r` produces:

- `r = R = 8.33%`: **$39.25**
- `r = R = 10.33%`: **$33.06**

This changes sensitivities but not O4’s base value or weighted value.

### R3 — O5 recovery waterfall

AMD reported approximately **$1.3 billion of marketable equity securities** and a **$295 million deferred-tax liability** at September 26. The marketable securities were buried in “other assets” and assigned the residual 5% recovery, while the DTL was omitted from the stated recognized claims. [AMD Form 10-Q, Note 8 and Item 3, especially marketable investments at lines corresponding to pp. 15–16 and 34; balance sheet p. 5](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), retrieved November 24, 2026.

| O5 waterfall | Original | Corrected |
|---|---:|---:|
| Recoverable assets **[D/J]** | $29,222.35 | $30,457.35 |
| Recognized, triggered and administration claims **[D/J]** | $38,174.00 | $38,469.00 |
| Unfloored common recovery **[D]** | −$8,951.65 | −$8,011.65 |
| Unfloored per share **[D]** | −$5.39 | −$4.82 |
| Floored per share **[D]** | $0.00 | $0.00 |

The correction uses the model’s consistent 100% carrying-value treatment of quoted investments. Sale restrictions through October 2028 and market volatility mean actual distressed proceeds are uncertain. The equity floor makes the valuation effect zero.

### R4 — Split the x86 moat

The earlier work described the “x86 legal position and installed software ecosystem” together as structural. They are not the same barrier.

The Intel–AMD agreement’s patent capture period ended no later than five years after its November 2009 effective date; the agreement lasts only until the last covered patent expires and can terminate for uncured breach, specified bankruptcy actions or change of control. It is therefore **time-boxed and condition-dependent**, not independently structural. [AMD–Intel Patent Cross License Agreement, §§1.11, 5.1 and 5.2](https://www.sec.gov/Archives/edgar/data/2488/000119312509236705/dex102.htm), retrieved November 24, 2026.

The installed ecosystem is a separate present barrier. Intel describes x86 as a four-decade platform with a deep software ecosystem, but also documents competition from Arm, RISC-V and hyperscaler custom silicon and Apple’s successful architecture substitution. [Intel 2025 Form 10-K, Item 1, “Revitalizing the x86 Ecosystem,” “Competition,” and Item 1A](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm), retrieved November 24, 2026.

Corrected moat treatment:

- **Legal cross-license:** time-boxed/outcome-dependent.
- **Installed x86 ecosystem:** outcome-dependent beyond period 10 in O2 and O3; fails in O4.
- **O1 platform moat:** outcome-dependent today but assumed to become structural inside O1.

This does not change `R`: O2 and O3 still assume the material installed ecosystem survives, while O1’s distinct platform moat is the cause defining that outcome.

## Independent numerical audit

The independent calculation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/AMD/AMD-20261124T202023Z-c198/workings/04-refute-recompute.ps1). It uses `[decimal]` arithmetic and repeated division for discount factors. The known check `1 / 1.10 / 1.10 = 0.8264462809917355371900826446` passed.

### Discount rate and probabilities

`r = 4.92% + 4.41% = 9.33%` **[D]**.

- Treasury 10-year nominal par yield: **4.92% on November 23, 2026** **[S]**. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 23 row and methodology](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), retrieved November 24, 2026.
- Adjusted-payout trailing-12-month U.S. ERP: **4.41% on November 1, 2026** **[S]**. [Aswath Damodaran, “Equity Risk Premiums,” November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), retrieved November 24, 2026.
- Probabilities: `0.25 + 0.50 + 0.15 + 0.08 + 0.02 = 1.00` **[D]**.
- Repeated discount factors for periods 1–10 are 0.914662, 0.836607, 0.765212, 0.699911, 0.640182, 0.585550, 0.535580, 0.489875, 0.448070 and 0.409833 **[D]**.

### Trailing baseline

The bridge is FY2025 plus nine months 2026 less nine months 2025. FY2025 figures come from AMD’s 2025 income statement and cash-flow statement; the interim figures come from the corresponding nine-month columns in the Q3 filing. [AMD 2025 Form 10-K, Item 8, consolidated statements and Note 17](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm); [AMD Q3 2026 Form 10-Q, statements of operations and cash flows](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), both retrieved November 24, 2026.

| Line | Recomputed TTM | Original baseline | Difference |
|---|---:|---:|---:|
| Revenue **[D]** | $45,436 | $45,436 | $0 |
| Operating income **[D]** | 8,050 | 8,050 | 0 |
| Net income **[D]** | 7,619 | 7,619 | 0 |
| D&A **[D]** | 3,046 | 3,046 | 0 |
| Capex **[D]** | 2,067 | 2,067 | 0 |
| Working-capital investment **[D]** | 4,164 | 4,164 | 0 |
| SBC **[D]** | 1,999 | 1,999 | 0 |
| Acquisitions **[D]** | 173 | 173 | 0 |
| Long-term investments **[D]** | 1,152 | 1,152 | 0 |

Working-capital investment independently reconciles as `$2,378 FY2025 + $3,631 9M26 − $1,845 9M25 = $4,164 million`. SBC remains an expense in operating income and is never added back.

### Capital structure and excess assets

- Diluted shares: **1,661 million** **[S]**, AMD’s Q3 three-month diluted weighted average. [AMD Q3 Form 10-Q, EPS Note 13 and statement of operations](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), retrieved November 24, 2026.
- Invested capital: `7,125 debt + 68,389 equity − 15,776 cash/short-term investments − 1,300 long-term marketable investments = $58,438 million` **[D]**.
- `L = 7,125 / 58,438 = 12.1924%` **[D]**.
- Excess assets: `15,776 + 1,300 − 1,000 Taalas cash − 3,000 minimum cash = $13,076 million` **[D/J]**.

The $1 billion Taalas cash component and $3 billion minimum operating cash remain labeled judgments. AMD disclosed a $2.9 billion cash-and-stock acquisition including up to $1.4 billion contingent consideration, but the closing S-3 discloses only the issued and contingent shares, not the final cash allocation. [AMD Q3 Form 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm); [AMD November 23 S-3, cover and “Selling Stockholders”](https://www.sec.gov/Archives/edgar/data/2488/000119312526472370/d171551ds3asr.htm), retrieved November 24, 2026. Each $1 billion error in excess assets changes a going-concern value by approximately **$0.60 per share** and the weighted value by approximately **$0.59**, but no primary evidence proves either judgment wrong.

### Period 1

AMD guided Q4 2026 revenue to **$17 billion ±3%**, following Q3 revenue of $13.377 billion. [AMD, “AMD Reports Third Quarter 2026 Financial Results,” GAAP results and Current Outlook](https://ir.amd.com/news-events/press-releases/detail/1303/amd-reports-third-quarter-2026-financial-results), retrieved November 24, 2026.

O1 broadly follows management’s stated ramp; O2 assumes some allocation loss; O3 and O4 deliberately depart from guidance because demand mismatch and architecture substitution are their respective causes. Those departures were disclosed and are not errors.

Corrected period-one owner cash flow:

| ID | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $96,000.00 | $18,899.66 | $4,608.00 | $(4,800.00) | $(7,769.52) | $(5,280.00) | $1,614.46 | **$7,272.61** |
| O2 | 91,000.00 | 15,524.06 | 4,368.00 | (4,095.00) | (7,779.52) | (4,550.00) | 1,469.98 | **4,937.53** |
| O3 | 69,000.00 | 6,893.66 | 3,450.00 | (2,760.00) | (9,119.52) | (3,450.00) | 1,448.40 | **(3,537.45)** |
| O4 | 72,000.00 | 9,086.06 | 3,600.00 | (2,520.00) | (7,769.52) | (2,880.00) | 1,166.75 | **683.30** |

All amounts are **[D/J]** from the retained scenario drivers. The O3 shortfall is funded by owners under the required constant-share convention.

### Terminal values

The terminal reinvestment formula was correctly applied in every outcome:

`Period-11 net investment = (g / R) × period-11 NOPAT`

| ID | `g` | `R` | P11 NOPAT | P11 net investment | P11 owner cash flow | Terminal value | PV periods 1–10 | PV terminal | Equity value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 4.00% | 18.00% | $75,984.48 | $16,885.44 | $60,517.92 | $1,135,420.73 | $254,448.59 | $465,332.45 | $732,857.04 |
| O2 | 3.50% | 12.00% | 38,749.10 | 11,301.82 | 28,314.18 | 485,663.40 | 148,957.64 | 199,040.70 | 361,074.35 |
| O3 | 3.00% | 11.00% | 13,044.00 | 3,557.46 | 9,576.89 | 151,293.63 | 37,998.19 | 62,005.06 | 113,079.25 |
| O4 | 1.00% | 9.33% | 4,753.87 | 509.52 | 4,009.36 | 48,131.55 | 26,694.36 | 19,725.88 | 59,496.24 |

All amounts are **[D]**. Equity values include the $13,076 million excess assets.

Period-10 growth is within one percentage point of `g` in every case. The terminal-growth assumptions are within, or deliberately below, CBO’s 2.7%–5.1% two-thirds range for average nominal growth by 2036. [Congressional Budget Office, “The Budget and Economic Outlook: 2026 to 2036,” Figure 2-8](https://www.cbo.gov/publication/62105), retrieved November 24, 2026.

The forecast-to-terminal reinvestment step is large in O1–O3. That is an assumption risk, but not a reproduced formula error: the mandated terminal formula is applied correctly, and the ratios-held sensitivities expose the effect of the forecast fade.

### Margins and returns

The persistence assumptions remain within their cited benchmarks:

- NVIDIA’s FY2026 GAAP operating margin was **60.4%**, above O1’s 36%. [NVIDIA FY2026 Form 10-K, Item 7, operating results](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), retrieved November 24, 2026.
- Intel Products’ 2025 CCG/DCAI operating margin was approximately **25.9%**, near O2’s 27%; O3 and O4 settle below it. [Intel 2025 Form 10-K, segment operating results](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm), retrieved November 24, 2026.
- Damodaran’s January 2026 semiconductor normalized ROIC benchmark was **20.53%**, above O1/O2/O3 terminal `R` of 18%, 12% and 11%. [Damodaran, “Return on Capital by Sector (US),” Semiconductor row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html), retrieved November 24, 2026.
- NVIDIA identifies a present platform mechanism—CUDA, domain libraries, unified architecture, installed base and more than 7.5 million developers—but AMD has not yet demonstrated an equivalent barrier. [NVIDIA FY2026 Form 10-K, Item 1, “Our Company” and “Business Strategies”](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), retrieved November 24, 2026.

Thus O1’s platform moat remains conditional on that outcome occurring; O2/O3’s lower `R` can be carried by the surviving x86 ecosystem; O4 correctly receives no excess return.

### Outcome challenge

The outcome set still complies with the weigh-stage rules:

- O1 and O2 are not numerical bull and base cases of the same cause: they differ on whether a durable platform moat forms.
- O3 is caused by capacity and contractual mismatch, not simply slower O2 growth.
- O4 is caused by architecture substitution and failure of the existing ecosystem barrier.
- O5 is the required restructuring outcome.
- Recession, export controls, memory inflation and geopolitical disruption properly remain conditions within outcomes.

The probability rationale remains internally consistent. O5’s low probability is supported by $15.8 billion of cash and short-term investments, a fully undrawn $5 billion revolver, no commercial paper outstanding, covenant compliance and no partner default or guarantee payment at quarter-end. Its nonzero probability remains justified by $48.8 billion of purchase commitments and substantial leases and guarantees. [AMD Q3 Form 10-Q, Notes 8–11 and “Liquidity and Capital Resources”](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), retrieved November 24, 2026.

Every modeled operating balance sheet balances to zero, although owners’ capital is the balancing residual; this verifies arithmetic, not the economic assumptions.

## Ending tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | Period 1 used September 26 NWC although cash flow begins November 24; AMD Q3 Form 10-Q, balance sheet pp. 5–6. | Partly confirmed; applied using disclosed daily NWC change as a judgmental bridge | **+$0.15** |
| R2 | Calculation error | O4’s rate sensitivities held `R` at 9.33% even though a no-moat outcome requires `R = r`; model terminal rule and recomputation script. | Confirmed; applied | **$0.00** |
| R3 | Calculation error | O5 buried $1.3bn of quoted investments at 5% recovery and omitted the $295m DTL; AMD Q3 Form 10-Q balance sheet, Note 8 and Item 3. | Confirmed; applied | **$0.00** |
| R4 | Assumption | The x86 cross-license was called structural despite a finite capture period, patent-expiry term and termination conditions; AMD–Intel agreement §§1.11 and 5.1–5.2. | Partly confirmed; applied by splitting the legal license from the installed ecosystem | **$0.00** |
| R5 | Calculation error | The TTM bridge, owner-cash-flow formula, discount factors, terminal formula, totals and balance sheets might contain arithmetic errors; AMD 2025 10-K, Q3 2026 10-Q and independent script. | Rejected; original base values reproduced to the cent before R1 | — |
| R6 | Assumption | The outcome set might omit an alternative or contain numerical tails presented as separate outcomes; Q3 filing, weigh-stage causes and outcome resolution tests. | Rejected; each outcome has a distinct moat, capacity, substitution or financing cause | — |
| R7 | Assumption | Period-one revenue might be incompatible with current information; AMD Q3 release, Current Outlook. | Rejected; O1 follows the guidance path and O2–O4 disclose the cause of each departure | — |
| R8 | Assumption | Period-10 margins, terminal growth and `R` might exceed durable benchmarks; NVIDIA and Intel 10-Ks, Damodaran semiconductor ROC and CBO outlook. | Rejected; all remain inside or below the cited ranges | — |
| R9 | Assumption | The $13.076bn excess-asset balance might be presented as established fact; AMD Q3 Form 10-Q Note 5 and November 23 S-3. | Rejected as an error because both disputed components were already labeled judgments; limitation retained | — |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Platform standard | $441.06 | **$441.21** |
| O2 Merchant challenger | 217.23 | **217.38** |
| O3 Capacity overreach | 67.92 | **68.08** |
| O4 Architecture erosion | 35.66 | **35.82** |
| O5 Financial restructuring | 0.00 | **0.00** *(unfloored −$4.82)* |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $548.01 | $368.17 | $430.44 | $371.37 |
| O2 | 261.05 | 186.35 | 210.63 | 202.60 |
| O3 | 80.77 | 58.87 | 66.13 | 34.31 |
| O4 | 39.25 | 33.06 | 35.56 | 32.66 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform standard | 0.25 | $441.21 |
| O2 | Merchant challenger | 0.50 | 217.38 |
| O3 | Capacity overreach | 0.15 | 68.08 |
| O4 | Architecture erosion | 0.08 | 35.82 |
| O5 | Financial restructuring | 0.02 | 0.00 |
|  | **Probability-weighted conclusion** | **1.00** | **$232.07** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 0.25 → 0.25 | $441.06 → **$441.21** |
| R1 | O2 | 0.50 → 0.50 | $217.23 → **$217.38** |
| R1 | O3 | 0.15 → 0.15 | $67.92 → **$68.08** |
| R1 | O4 | 0.08 → 0.08 | $35.66 → **$35.82** |
| R3 | O5 | 0.02 → 0.02 | $0.00 → **$0.00** *(unfloored −$5.39 → −$4.82)* |