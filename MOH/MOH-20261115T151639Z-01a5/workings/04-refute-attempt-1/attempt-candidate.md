# Molina Healthcare — Refute stage

## Findings

The central result survives the audit: the corrected probability-weighted scenario value remains **$98.06 per share [D]**. One calculation error was reproduced in O5, but the common-equity floor prevents it from changing the reported outcome value. The audit also corrects the D-SNP moat description and records four unresolved assumptions without forcing unsupported changes.

`[F]` sourced fact; `[D]` derived amount; `[J]` judgment. Unless noted otherwise, linked sources were retrieved November 15, 2026, 10:12–10:23 CST.

### R1 — O5 cash flow discounted to the wrong date

O5 says its second funding flow ends at the June 2028 restructuring event associated with the $800 million notes due June 15, 2028, but the model discounted the $925 million outflow to November 15, 2028. The maturity is confirmed in Molina’s debt table. [SEC, Molina September 2026 Form 10-Q, Note 7, pp. 14–15](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm).

Original calculation:

\[
[-1{,}735.52/1.0956-925/1.0956^2+208]/52.5=-\$40.8895
\]

Corrected June 15, 2028 timing, 19 months after valuation:

\[
[-1{,}735.52/1.0956-925/1.0956^{19/12}+208]/52.5=-\$41.4586
\]

The unfloored value falls **$0.57 per share [D]**, but the reported O5 value remains **$0.00**.

### R2 — O5 tax-benefit usability is unresolved

O5 credits tax benefits of $330.48 million and $255 million against losses before restructuring. Molina reported deferred-tax assets and says subsidiary NOL benefits are paid only to the extent used in consolidated tax returns. It also maintained a $19 million valuation allowance. [SEC, Molina 2025 Form 10-K, Note 12 pp. 79–80 and parent-company Note B p. 90](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm).

IRS guidance generally prohibits post-2020 corporate NOL carrybacks but retains an exception for non-life insurance companies. The filings do not establish how much of the modeled consolidated loss would qualify, be carried back, or remain realizable after restructuring. [IRS, *Instructions for Form 1139*, “Repeal of the NOL carryback” and “Insurance Loss”](https://www.irs.gov/instructions/i1139).

No correction is applied. If none of the modeled benefit were usable, O5’s unfloored value would fall another **$9.95 per share [D/J]**, while its reported value and weighted contribution would remain zero because of the equity floor.

### R3 — The $208 million excess-asset estimate is not directly observable

The filed fact is $608 million of parent cash and investments. Molina says that balance changed because of corporate-payment timing and subsidiary dividends and contributions; parent liquidity also funds debt service, administrative costs, capital contributions, capex and growth. Only $170 million of ordinary subsidiary dividends was available without prior regulatory approval. [SEC, September 2026 Form 10-Q, Liquidity and Regulatory Capital, pp. 30–32](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm).

The $400 million minimum operating balance—and therefore $208 million excess—is a disclosed judgment, not a filed amount. Evidence does not establish a superior number, so it remains unchanged. If none were excess, the bound is **negative $3.96 per share for O1–O4 and negative $3.88 weighted [D]**; O5 remains at zero.

### R4 — The D-SNP benefit was overstated as “captive”

CMS restricts an affiliated D-SNP’s new enrollment beginning in 2027 to individuals enrolled in or joining its Medicaid MCO. That creates a regulatory channel advantage, but does not demonstrate captive demand in every Molina configuration: members can later change Medicaid MCOs, while directly capitated single-plan arrangements can be more restrictive. The 2030 transition ends legacy unaligned enrollment; it does not itself end the barrier. [CMS, *Frequently Asked Questions and Enrollment Scenarios for §422.514(h)*, Questions 2 and 4, pp. 1–4](https://www.cms.gov/files/document/cy-2027-updates-514hfaqs.pdf).

The moat remains in the Medicare segment, under regulatory and reimbursement standing, and remains time-boxed by the underlying contracts. Its benefit and end condition are corrected below. No modeled value changes because the DCF already eliminated all related excess returns by period ten.

### R5 — The valuation-date opening balance remains unobservable

The operating balance sheet starts from September 30 although the valuation date is November 15. Molina began the Florida contract on October 1, while the filing warns that premium timing and corporate payments can materially move reported cash. No November 15 balance sheet, debt draw or plan-level statutory-capital statement exists. [SEC, September 2026 Form 10-Q, pp. 27 and 30–34](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm).

The model disclosed its assumption that intervening cash movements were absorbed in operating balances. The effect cannot be sourced or computed reliably, so it remains unapplied.

### R6 — Part of the period-one capex explanation is invalid

The model partly explained below-run-rate capex by excluding acquisitions. Filed capex, however, is purchases of property, equipment and capitalized software; business combinations are a separate cash-flow line. The Q3 annualized $148 million capex run rate therefore already excludes acquisitions. [SEC, Q3 2026 earnings release, cash-flow statement p. 6](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000042/moh3q26_er.htm).

The forecast amounts are not proved wrong because software capitalization can vary and total invested capital is separately constrained. No replacement capex forecast is supported, so no correction is applied.

## Corrections

### Corrected O5 timing

| Event | Owner funding | Timing from valuation | Discount treatment |
|---|---:|---:|---|
| Through November 15, 2027 | $(1,735.52) [D] | 1 year | Divide by 1.0956 |
| To June 15, 2028 event | $(925.00) [D] | 19 months | Divide by \(1.0956^{19/12}\) |
| Recovery | $0 [J] | Event date | $0 |
| Excess assets | $208 [D/J] | Valuation date | Undiscounted |
| **Corrected unfloored value** |  |  | **$(41.46) per share [D]** |
| **Reported value after floor** |  |  | **$0.00 per share [D]** |

### Corrected D-SNP moat row

| Item | Segment | Bucket | Benefit | Barrier | End condition | Durability |
|---|---|---|---|---|---|---|
| Integrated D-SNP standing where Molina holds the affiliated Medicaid MCO contract | Medicare | Regulatory and reimbursement standing | Access to an aligned eligible pool and a cross-program retention opportunity; captive demand only where a specific directly capitated arrangement establishes it | Existing CMS/state D-SNP and Medicaid MCO contracts plus CMS restrictions on new unaligned enrollment | Loss, expiry or non-renewal of either contract; quality or CMS sanction; rule or service-area change; or member movement to another Medicaid MCO—not completion of the 2030 transition itself | Time-boxed |

## Independent recomputation

The independent implementation is reproducible in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/MOH/MOH-20261115T151639Z-01a5/workings/04-refute-recompute.ps1).

### TTM baseline

| Line | FY2025 | 9M26 | 9M25 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 45,426 [F] | 32,752 [F] | 34,051 [F] | **44,127 [D]** |
| Premium | 43,052 [F] | 30,873 [F] | 32,337 [F] | **41,588 [D]** |
| Net income attributable to common | 472 [F] | 112 [F] | 632 [F] | **(48) [D]** |
| D&A | 195 [F] | 117 [F] | 151 [F] | **161 [D]** |
| Capex | 101 [F] | 94 [F] | 102 [F] | **93 [D]** |
| Working-capital investment | 1,289 [D] | (297) [D] | 1,082 [D] | **(90) [D]** |
| SBC, already expensed | 47 [F] | 85 [F] | 27 [F] | **105 [D]** |
| Business combinations | 245 [F] | — [F] | 245 [F] | **— [D]** |
| Net borrowing | 850 [D] | — [F] | 740 [D] | **110 [D]** |
| Owner cash flow | (118) [D] | 432 [D] | 94 [D] | **220 [D]** |

The TTM bridge rechecks as:

\[
-48+161-93-(-90)-0+110=\$220\text{ million}
\]

Sources: [SEC, Molina 2025 Form 10-K, financial statements pp. 56 and 59](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm) and [SEC, September 2026 Form 10-Q, pp. 3–7](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm).

### Rate and balance sheet

The rate is confirmed:

\[
r=5.15\%+4.41\%=9.56\%
\]

The first term is Treasury’s November 13, 2026 nominal ten-year par yield. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, November 13 row, ten-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). The second is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP. [Damodaran Online, *Equity Risk Premiums*, November 1 value](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

Opening operating invested capital also reproduces:

\[
4{,}912\ NWC+2{,}397\ fixed/intangibles+409\ other=7{,}718
\]

\[
L=3{,}771/7{,}718=48.85980824\%
\]

Every period satisfied:

- operating components = invested capital;
- debt + operating equity = invested capital;
- change in equity = net income − owner cash;
- maximum aggregate rounding error was \(1.1\times10^{-24}\) million [D].

### Period-one stress test

The filed Q3 annualized run rates are $44,328 million revenue, $41,828 million premium, 0.5% pretax margin, $152 million D&A and $148 million capex. [Molina, Q3 2026 earnings release, pp. 1 and 4–8](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000042/moh3q26_er.htm).

| Outcome | Revenue vs run rate | Premium vs run rate | Pretax margin | Capex vs run rate | D&A vs run rate |
|---|---:|---:|---:|---:|---:|
| O1 | +7.4% [D] | +7.4% [D] | 1.76% | −10.1% [D] | +12.5% [D] |
| O2 | +9.5% [D] | +9.5% [D] | 1.79% | −1.4% [D] | +15.1% [D] |
| O3 | +2.2% [D] | +2.2% [D] | 1.44% | −20.3% [D] | +7.2% [D] |
| O4 | +0.1% [D] | +0.1% [D] | (0.20)% | −27.7% [D] | +5.3% [D] |
| O5 | −2.5% total revenue [D] | Not separated | (3.00)% | −12.2% [D] | +5.3% [D] |

O1–O3 margin changes follow their stated rate-repair and policy mechanisms. The filing confirms Florida commenced October 1, Illinois and Wisconsin awards exist, Georgia and Texas remain delayed, and Marketplace premium is being reduced. [SEC, September 2026 Form 10-Q, pp. 26–28](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm). D&A remains a judgment: the filing reports runoff from fully amortized intangibles, while the model assumes implementation assets partly offset that decline.

### Terminal and fade tests

| Outcome | Terminal ROC on NOPAT | Terminal reinvestment rate | Pre-fade-ratios value |
|---|---:|---:|---:|
| O1 | 7.2208% [D] | 41.55% [D] | $206.68 [D] |
| O2 | 7.0987% [D] | 42.26% [D] | $348.30 [D] |
| O3 | 7.2063% [D] | 41.63% [D] | $133.30 [D] |
| O4 | 7.1683% [D] | 41.85% [D] | $0.00 [D] |

All terminal returns are below the 9.56% hurdle. No above-hurdle return depends on a time-boxed moat. The much higher pre-fade values confirm that the terminal fade is material, but do not demonstrate an error.

### Outcomes, probabilities and subsequent information

The outcomes remain mutually distinguishable:

- O1 is rate repair within the existing footprint.
- O2 requires awarded or scored contracts and aligned-dual growth.
- O3 is policy-driven membership contraction with adequate remaining economics.
- O4 is persistent medical-cost and implementation pressure without restructuring.
- O5 separately requires capital and refinancing failure.

Contract displacement, Marketplace morbidity, reserve deterioration and regulatory shocks are already conditions within O3–O5 rather than overlapping standalone tails. The probability rationales remain connected to primary evidence and total exactly 1.000000000000 [D].

No post-valuation company financial filing was available at the November 15 cutoff. Molina’s November 6 Form 8-K merely reaffirmed 2026 GAAP EPS of at least $2.38 and adjusted EPS of at least $5.25. [SEC, Molina Form 8-K, November 6, 2026, Item 7.01](https://www.sec.gov/Archives/edgar/data/1179929/000143774926035576/moh20261106_8k.htm).

## Required concluding tables

### Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | O5’s $925m June 2028 funding flow was discounted to November 2028. Correcting to the June 15 note maturity changes unfloored O5 from $(40.89) to $(41.46). | Confirmed | Yes | O1–O4: $0.00; O5 reported: $0.00 because floor, unfloored **−$0.57 [D]**; weighted: $0.00 |
| R2 | Assumption | O5 assumes 25.5% loss tax benefits are usable. Molina has deferred-tax assets and an intercompany tax arrangement, but the amount usable after the modeled failure cannot be established. | Unresolved | No | O1–O4: $0.00; O5 reported: $0.00 because floor, unfloored **−$9.95 estimate** if wholly unusable; weighted: $0.00 |
| R3 | Assumption | $208m excess assets depend on an unfiled $400m minimum parent balance. Filed parent cash was $608m but was affected by payment timing, contributions and regulated dividend limits. | Unresolved | No | O1–O4: **−$3.96 bound** if no amount is excess; O5: $0.00 because floor; weighted: **−$3.88 bound** |
| R4 | Assumption | D-SNP standing is a regulatory channel advantage, but “captive access” is not established across every Molina plan, and the 2030 alignment transition is not an end condition. Bucket, segment and time-boxed durability remain valid. | Partly confirmed | Yes | O1–O5 and weighted: **$0.00**; wording and end condition only |
| R5 | Assumption | September 30 balances are used at the November 15 valuation date. No intervening operating-capital, debt or statutory-capital balance is published. | Unresolved | No | Cannot compute for O1–O5 or weighted value without a valuation-date balance sheet |
| R6 | Assumption | Excluding acquisitions cannot explain below-run-rate capex because acquisitions and capex are separate filed cash-flow lines. The replacement software/equipment forecast is unavailable. | Partly confirmed | No | Cannot compute an economic correction; a line-only substitution while holding total invested capital fixed would be $0.00 |

### Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 Rate repair | $110.89 | **$110.89** |
| O2 Backlog compounding | $141.02 | **$141.02** |
| O3 Policy downsizing | $88.19 | **$88.19** |
| O4 Cost squeeze | $13.85 | **$13.85** |
| O5 Capital break | $0.00; unfloored $(40.89) | **$0.00; timing-corrected unfloored $(41.46)** |
| **Probability-weighted scenario value** | **$98.06** | **$98.06** |

### Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Rate repair | 44% | **$110.89** |
| O2 | Backlog compounding | 20% | **$141.02** |
| O3 | Policy downsizing | 22% | **$88.19** |
| O4 | Cost squeeze | 12% | **$13.85** |
| O5 | Capital break | 2% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$98.06** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O5 | 2% → 2% | $0.00 → $0.00; unfloored $(40.89) → $(41.46) |
| R4 | O1 | 44% → 44% | $110.89 → $110.89 |
| R4 | O2 | 20% → 20% | $141.02 → $141.02 |