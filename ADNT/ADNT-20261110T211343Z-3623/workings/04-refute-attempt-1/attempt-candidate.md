# Adient plc — Refute stage

Two calculation/timing errors were reproduced and corrected. Neither changes the reported, floor-adjusted outcome values or probabilities, so the probability-weighted value remains **$24.984972751, or $24.98 per share**. The corrections do change the pre-fade sensitivities and W5’s unfloored value.

A material weakness remains in W1: the NCI forecast is calibrated to Asia EBITDA even though company evidence attributes NCI earnings to both Americas and Asia. Its numerical effect cannot be corrected from public data without inventing a geographic and ownership split.

Financial amounts are USD millions unless stated otherwise. “Fact” denotes a reported figure, “derived” a reproduced calculation, and “judgment” an assumption.

## Findings

### R1 — Pre-fade terminal ratios were not held constant

**Confirmed calculation error; applied.**

The model says the sensitivity holds period-5 segment margins, D&A, capex, tax, other-reinvestment and NCI ratios through period 10. The explicit-period loop does so, but the terminal formulas revert to period-10 D&A, capex, tax, NCI and other-reinvestment ratios. Compare the explicit-period switch at [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261110T211343Z-3623/workings/03-model-dcf.ps1:210) with the hard-coded terminal indices at [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261110T211343Z-3623/workings/03-model-dcf.ps1:287).

Correcting the terminal inputs produces:

| Outcome | Central value | Previously reported pre-fade value | Corrected pre-fade value | Correction to reported sensitivity |
|---|---:|---:|---:|---:|
| W1 | $53.2519 | $53.8031 | **$53.1193** | **−$0.6838** |
| W2 | $22.7699 | $24.4870 | **$24.6486** | **+$0.1616** |
| W3 | $3.1856 | $0.3626 | **$0.7473** | **+$0.3847** |

This correction affects only the reported sensitivity. The central outcome and weighted values are unchanged.

### R2 — W5 excluded period-5 cash flow despite an end-period-5 event

**Confirmed calculation/timing error; applied.**

The scenario defines a severe operating path followed by zero common recovery **at the end of period 5**, and its credit-event flag first becomes observable at the period-5 end. Nevertheless, the valuation includes owner cash only through period 4. See the event description at [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261110T211343Z-3623/workings/03-model-dcf.ps1:175) and the period-4 cutoff at [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261110T211343Z-3623/workings/03-model-dcf.ps1:336).

Under the model’s end-period cash convention, period-5 owner funding must be included before zero recovery:

- Period-5 owner cash: **−$582.438507** — derived.
- Present value at 9.39%: **−$371.845019** — derived.
- Unfloored per-share correction: **−$4.886268**.
- Unfloored W5 value: **−$11.159805 → −$16.046073**.
- Reported value after the common-equity floor: **$0.00 → $0.00**.
- Weighted-value effect: **$0.00**, because the floor continues to bind.

If the intended event were earlier within period 5, the model would need an event date and a prorated pre-event cash flow. Neither was supplied.

### R3 — The NCI driver is economically misspecified

**Confirmed assumption weakness; not numerically applied.**

The model sets FY2026 NCI income of $82 equal to 18.22% of Asia EBITDA of $450, then fades that ratio to 8% in W1. That reproduces the starting dollar amount, but it is not an evidenced economic driver:

- Adient says FY2025 NCI earnings reflected affiliate production in **Americas and Asia**, not Asia alone. [Adient FY2025 Form 10-K, Item 7, “Income Attributable to Noncontrolling Interests,” p. 38](https://www.sec.gov/Archives/edgar/data/1670541/000167054125000152/adnt-20250930.htm).
- China’s FY2025 sales structure was 21% wholly owned, 11% consolidated JVs and 68% unconsolidated JVs. Adient also formed another 49%-owned China JV in December 2025. [Adient, J.P. Morgan China Investor Meeting, slides 7 and 11](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000066/jpmorganchinasummit_adie.htm).
- FY2026 NCI income was $82 while Asia adjusted EBITDA was $450, but the filing does not allocate NCI earnings by geography or entity. [Adient FY2026 results, pp. 1 and 4](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000114/a11042026adientform8-kex991.htm).

The W1 fade therefore should be described as an unresolved proxy, not as a supported ownership-mix forecast. Holding the FY2026 proxy constant gives:

- W1 value: **$47.195973**, a **−$6.055904 estimate**.
- Weighted-value effect: **−$1.392858 estimate**.
- W1 period-9/10 owner-cash margins: 1.763%/1.719%, causing the path to fail W1’s partition test and fall into the W2 residual.

This is not applied because the company does not disclose the Americas/Asia NCI split, consolidated-JV earnings, or an evidenced future ownership mix. Applying the no-fade sensitivity as W1 would also violate the partition rule.

### R4 — W4’s consideration remains an unverifiable placeholder

**Unresolved assumption; not applied.**

W4 values a period-4 transaction at W2’s intrinsic continuation value, making W4 equal to W2 by construction. No binding perimeter, consideration, tax leakage, debt treatment, stranded costs or surviving-company terms existed at the valuation date.

The neutral continuation approach does not create a reproducible arithmetic error, but it is not an independently evidenced transaction value. A signed per-share correction cannot be established until transaction terms exist. No control premium or discount is introduced.

### R5 — The apparent missing $35 affiliate-dividend deduction is rejected

**Outside discrepancy rejected; not applied.**

FY2026 adjusted equity income was $83 and affiliate dividends were $110, so dividends exceeded earnings by **$27**. Management then guided to:

- FY2027 equity income of **$70–75**; and
- an approximately **$35 unfavorable year-over-year dividend-timing effect**.

[Adient Q4 FY2026 presentation, slides 13 and 17](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf).

Using those disclosed amounts, implied FY2027 dividends are approximately `$110 − $35 = $75`, versus $70–75 of guided equity income. Thus dividends less equity income are approximately **$0–5**, close to the model’s implicit zero-retention assumption. The $35 should not be deducted again from modeled owner cash.

Even if the entire $5 upper bound were a future period-1 receipt, its effect would be only **+$0.0601 per share** for W1–W4 and at most **+$0.0583 weighted**. Timing within FY2027 is undisclosed.

## Corrections and independent checks

### Trailing-twelve-month baseline

FY2025 remains the latest filed fiscal year; the FY2026 full-year release was preliminary and unaudited. The baseline was re-derived from the FY2025 Form 10-K and Q3 FY2026 Form 10-Q. [FY2025 Form 10-K, statements pp. 58–62](https://www.sec.gov/Archives/edgar/data/1670541/000167054125000152/adnt-20250930.htm); [Q3 FY2026 Form 10-Q, pp. 3 and 6](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000093/adnt-20260630.htm).

| Line | FY2025 fact | 9M FY2026 fact | 9M FY2025 fact | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 14,535 | 11,438 | 10,847 | **15,126** |
| Net income attributable to common | (281) | 30 | (299) | **48** |
| D&A | 325 | 246 | 242 | **329** |
| Capex | 245 | 205 | 166 | **284** |
| Working-capital investment | (37) | 36 | 10 | **(11)** |
| SBC expense | 32 | 26 | 20 | **38** |
| Net borrowing | (7) | (9) | (7) | **(9)** |

Mechanical owner cash before normalization and other identified reinvestment:

`$48 NI + $329 D&A − $284 capex − (−$11 WC investment) − $9 net borrowing = $95`.

SBC remains expensed and is not added back. The prior TTM baseline is correct.

### Rate, shares, excess assets and leverage

- Treasury 10-year nominal par yield: **4.98%** on November 10, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 10 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Damodaran TTM adjusted-payout implied U.S. ERP: **4.41%** on November 1, 2026. [Damodaran, Implied ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Derived hurdle: `0.0498 + 0.0441 = 0.0939`, exactly. No rate correction.
- Shares: 74.8 period-end shares plus 1.3 Q4 dilutive awards = **76.1 million**, a retained judgment. [FY2026 results, pp. 1 and 9](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000114/a11042026adientform8-kex991.htm).
- Excess assets: `$886 cash − $600 minimum operating cash judgment = $286`.
- Invested capital: `$8,818 assets − $286 excess cash − $3,058 AP/accruals − $656 other current liabilities − $737 other noncurrent liabilities = $4,081`.
- `L = $2,352 debt / $4,081 invested capital = 0.576329331046312`.
- The financing-side check also equals $4,081: `$2,352 debt + $1,634 Adient equity + $293 NCI + $88 redeemable NCI − $286 excess cash`.

The balance-sheet figures are sourced from [FY2026 results, p. 2 and net-debt table p. 12](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000114/a11042026adientform8-kex991.htm). The $600 operating-cash requirement remains a labeled judgment.

### Period-1 check

The company guided to FY2027 revenue of $14.8–15.0 billion, adjusted EBITDA of $900–925, capex of $300–325, cash interest of $180–185 and cash taxes of $105–115. Q4 annualized revenue was $14,920 and adjusted EBITDA margin was 6.139%. [Adient Q4 FY2026 presentation, slide 17](https://investors.adient.com/~/media/Files/A/Adient-IR/reports-and-presentations/q4fy26-earnings-presentation.pdf); [FY2026 results, pp. 1 and 4](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000114/a11042026adientform8-kex991.htm).

| Line | W1 | W2 | W3 | W4 | W5 | Company guide / Q4 run rate | Audit conclusion |
|---|---:|---:|---:|---:|---:|---|---|
| Revenue | 14,957.6 | 14,902.7 | 14,599.9 | 14,902.7 | 14,267.3 | 14,800–15,000 / 14,920 | W1/W2/W4 within guide; W3 and W5 deviations follow their documented contraction mechanisms |
| EBITDA margin | 6.160% | 5.902% | 5.446% | 5.902% | 4.433% | 6.124% guide midpoint / 6.139% Q4 | W3/W5 departures are consistent with fixed-cost underabsorption and restructuring |
| Capex | 314.1 | 313.0 | 277.4 | 313.0 | 256.8 | 300–325 / 424 annualized | W1/W2/W4 use guidance; contracting outcomes reduce investment |
| D&A | 329.1 | 327.9 | 321.2 | 327.9 | 313.9 | No guide / 348 annualized | Within historical range; no sourced contradiction |
| Accrual tax | 91.9 | 82.8 | 51.1 | 82.8 | 0 | Cash-tax guide 105–115 | Not directly comparable; no correction |

The first 41 days after September 30 and before the valuation date are excluded. The remaining-quarter/next-fiscal-year splice is judgmental, but no calculation or sourced contradiction was found.

### Owner-cash bridges and balance sheets

Representative bridges independently reproduced:

| Outcome | Recomputed bridge |
|---|---|
| W1 P1 | `94.9 + 329.1 − 314.1 − 5.5 − 37.4 + 16.1 = 83.1` |
| W2 P1 | `67.4 + 327.9 − 313.0 − 6.9 − 37.3 + 16.8 = 55.0` |
| W3 P1 | `5.0 + 321.2 − 277.4 − 14.7 − 21.9 − 4.1 = 8.0` |
| W4 P4 | `129.7 + 332.2 − 315.2 − (−4.6) − 38.4 + 9.7 = 122.5` |
| W5 P1 | `−88.6 + 313.9 − 256.8 − 23.3 − 21.4 − 7.1 = −83.4` |

For W1–W3, every period’s debt and invested-capital roll-forward reconciled. The maximum independent identity residual was approximately **$0.0000000000000000000000001 million**, a decimal-arithmetic residue. W4’s period-4 consideration independently reconciles to the W2 continuation value.

### Terminal economics and moat challenge

The central terminal calculations reproduce:

| Outcome | `g` | Implied return on new capital | Balance-sheet ROIC | Hurdle comparison |
|---|---:|---:|---:|---|
| W1 | 2.0% | 10.237% | 13.446% | Above 9.39% |
| W2 | 1.5% | 8.580% | 8.769% | Below 9.39% |
| W3 | 0% | n/m | 4.958% | Below 9.39% |

No moat reclassification is applied:

- Awarded and validated programs remain **time-boxed switching costs**, ending with cancellation, resourcing or platform expiry.
- The installed global JIT footprint remains a narrow **efficient-scale barrier against greenfield entry**, not a pricing moat over Lear, Forvia or other established suppliers.
- The China plant/JV network remains **outcome-dependent distribution access**, with partner conflict, local rivalry and affiliate cash leakage as explicit erosion channels.
- Patents, brand, automation, market size, program wins and liquidity remain correctly classified as non-moats.

W1’s modest terminal return above `r` rests only on the installed-scale barrier. The NCI fade is not treated as a moat; it remains the unsupported ownership-mix proxy identified in R3.

### Partition and probabilities

The partition remains mutually exclusive and exhaustive:

1. W5 creditor event has first priority.
2. A qualifying non-distressed transaction assigns W4.
3. W1 requires both period-9 and period-10 renewal tests.
4. W3 requires both period-9 and period-10 erosion tests.
5. Every other future is W2.

W1 and W3 use opposite margin, owner-cash and mechanism conditions; W4/W5 precede and exclude continuing-company outcomes. W2 is an explicit residual. No pair overlaps after applying the priority order, and all futures are covered.

The probabilities total exactly:

`0.23 + 0.45 + 0.21 + 0.08 + 0.03 = 1.00`.

No probability rationale is absent or contradicted strongly enough to warrant a change.

## Remaining limitations

- FY2026 figures remain preliminary and unaudited until the FY2026 Form 10-K is filed.
- NCI earnings, affiliate dividends and ownership economics are not disclosed by geography or entity.
- W4 lacks transaction terms, so its value remains a neutral placeholder.
- W5 lacks an actual restructuring proposal, event date or recovery instrument.
- The working-capital ratio and other-reinvestment percentages remain material judgments, but no primary evidence establishes a superior replacement.
- The valuation date and this review are both November 10, 2026. Issuer, SEC and rate materials were rechecked through approximately **19:45 CST**; there is no later calendar-date filing to incorporate.
- No market quotation, price target, consensus estimate or reverse DCF entered any correction.

The independent decimal calculations are in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261110T211343Z-3623/workings/04-refute-recompute.ps1), with captured results in [04-refute-output.txt](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261110T211343Z-3623/workings/04-refute-output.txt).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The pre-fade sensitivity holds P5 ratios during P6–P10 but reverts to P10 D&A, capex, tax, NCI and other-reinvestment ratios in the terminal calculation. Correct the terminal to P5 ratios. | Confirmed | Yes | Central W1–W5 and weighted value: **$0.00**. Reported sensitivity correction: W1 **−$0.68**, W2 **+$0.16**, W3 **+$0.38** |
| R2 | Calculation error | W5 says the creditor event occurs at the end of P5 but values only P1–P4 cash flow. Include P5 owner cash of −$582.44 before zero recovery. | Confirmed | Yes | W5 floored value **$0.00**; unfloored **−$4.89**. W1–W4 $0; weighted **$0.00** |
| R3 | Assumption | NCI is driven solely from Asia EBITDA even though the 10-K attributes NCI earnings to Americas and Asia; China remains predominantly JV-owned. Replace the claim with an entity/geographic model when disclosure permits. | Confirmed | No | Constant-proxy sensitivity: W1 **−$6.06 estimate**; W2–W5 $0; weighted **−$1.39 estimate**. Not a valid corrected W1 path because it fails W1’s partition test |
| R4 | Assumption | W4 consideration equals W2 continuation value because no binding perimeter, consideration, tax, debt or stranded-cost terms exist. Update only when transaction terms become observable. | Unresolved | No | W1–W3/W5 $0; W4 and weighted effect **cannot be computed from disclosed evidence** |
| R5 | Outside discrepancy | A proposed separate $35 FY2027 affiliate-dividend deduction is inconsistent with $75 implied dividends and $70–75 guided equity income. No $35 double deduction should be made. | Rejected | No | Possible affiliate cash mismatch bounded at **$0 to +$0.06** for W1–W4, W5 $0; weighted **$0 to +$0.06 bound** |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| W1 | $53.251876567 | **$53.251876567** |
| W2 | $22.769947921 | **$22.769947921** |
| W3 | $3.185565441 | **$3.185565441** |
| W4 | $22.769947921 | **$22.769947921** |
| W5 | $0.000000000 | **$0.000000000** |
| Weighted | $24.984972751 | **$24.984972751** |

W5’s independently recomputed **unfloored** value is **−$16.046073117**, versus the modeled −$11.159804796.

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Localized Renewal | 0.23 | **$53.25** |
| W2 | Incumbent Balance | 0.45 | **$22.77** |
| W3 | Footprint Erosion | 0.21 | **$3.19** |
| W4 | Strategic Combination | 0.08 | **$22.77** |
| W5 | Creditor Reset | 0.03 | **$0.00** |
| **Total / weighted value** | — | **1.00** | **$24.98** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | W1 | 0.23 → 0.23 | $53.25 → $53.25; pre-fade sensitivity **$53.80 → $53.12** |
| R1 | W2 | 0.45 → 0.45 | $22.77 → $22.77; pre-fade sensitivity **$24.49 → $24.65** |
| R1 | W3 | 0.21 → 0.21 | $3.19 → $3.19; pre-fade sensitivity **$0.36 → $0.75** |
| R2 | W5 | 0.03 → 0.03 | $0.00 → $0.00; unfloored value **−$11.16 → −$16.05** |