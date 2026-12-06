# ServiceNow (NYSE: NOW) — Refute

**Conclusion:** The audit reduces the probability-weighted scenario value from **$88.98 to $87.99 per share [D]**, a **$0.99 decrease**. The reproduced errors are:

1. The terminal Gordon formula was applied before debt and interest reached steady-state growth.
2. The $224.91 million valuation-date cash roll-forward used an explicitly unnormalized owner-cash margin.
3. Federal restriction was modeled as a separate outcome even though it can coexist with every commercial outcome.

The TTM baseline, `r`, diluted shares, opening invested capital, leverage, explicit-period arithmetic, and core moat classification otherwise reconcile.

All source links were retrieved November 12, 2026 between 18:55 and 19:05 CST. **[F]** denotes a sourced fact, **[D]** a reproduced calculation, and **[J]** a judgment. Valuation date remains **November 12, 2026**.

## Findings

### R1 — Terminal Gordon formula begins before steady state

The model computed:

\[
TV_{10}=\frac{FCFE_{11}}{r-g}
\]

That formula requires FCFE to grow at `g = 3.75%` from Year 11 onward. But net borrowing equals `L × net investment`, while Year-11 net investment follows terminal revenue ratios. Consequently, Year-11 debt growth ranges from **2.79% to 7.36%**, not 3.75%. Interest and net income therefore do not initially grow at `g`.

I preserved every stated terminal operating ratio and recursively projected the transition until debt, invested capital, interest, and FCFE converged. Five hundred terminal periods left a residual below **$0.000000001/share [D]**.

| ID | Year-11 debt growth | Original Gordon TV at Year 10 | Recursive TV at Year 10 | Signed effect/share |
|---|---:|---:|---:|---:|
| O1 | 7.3644% | 213,873.20 | 210,811.21 | **$(1.18)** |
| O2 | 6.2498% | 156,708.16 | 154,940.69 | **$(0.68)** |
| O3 | 5.6087% | 64,640.79 | 62,971.58 | **$(0.64)** |
| O4 | 6.6919% | 89,970.60 | 87,525.54 | **$(0.94)** |
| O5 | 2.7906% | 71,719.90 | 72,297.25 | **+$0.22** |
| Probability weighted | — | — | — | **$(0.78)** |

This is a calculation error, not a changed growth, reinvestment, or margin assumption. O5 moves upward because its initial debt growth was below `g`; the other outcomes move downward because it was above `g`.

### R2 — The valuation-date cash roll-forward is not normalized

The model added:

\[
4{,}368\times\frac{43}{92}\times\frac{1{,}700}{15{,}431}
=224.9148
\]

to September 30 excess assets.

The research stage itself called the $1.700 billion input a **mechanical, unnormalized** owner-cash diagnostic. It includes income from assets already valued separately:

- TTM interest income was `451 + 227 − 346 = $332 million [D]`.
- TTM other income was `−14 + 357 − 11 = $332 million [D]`; the nine-month cash-flow statement separately removes a **$367 million unrealized strategic-investment gain [F]**.

Those amounts are visible in the [ServiceNow 2025 Form 10-K, consolidated income statement p.71 and cash-flow statement p.73](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm) and the [ServiceNow Q3 2026 Form 10-Q, income statement p.2 and cash-flow statement p.6](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

Using this margin as normalized operating cash contradicts the model’s removal of non-operating investment income and its separate valuation of the investments. No November 12 balance sheet establishes the actual intervening cash generation, acquisitions, repurchases, or working-capital movement. I therefore retain the last supportable balance:

\[
5{,}461\text{ excess liquid assets}+2{,}050\text{ strategic investments}
=\mathbf{7{,}511}
\]

rather than $7,735.91 million. The applied effect is **−$0.2150, rounded to −$0.22/share in every outcome [D]**. This is not a claim that no cash was generated after September 30; it removes an amount that cannot be established from the evidence.

### R3 — Federal restriction overlaps every commercial outcome

O5 was defined by a government restriction while “the core commercial business continues.” It did not establish whether that commercial business follows the Control Layer, Workflow Compounder, Suite Compression, or Acquisition Overreach mechanism. A federal restriction could coexist with any of them.

Primary evidence supports retaining the federal risk:

- The federal channel partner represented **12% of Q3 and nine-month revenue and 20% of receivables [F]**. [ServiceNow Q3 2026 Form 10-Q, Note 2 p.8](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)
- DOJ commenced an investigation, and the DoD Inspector General and Army Suspension and Debarment Office were notified; ServiceNow cannot predict the result. [ServiceNow Q3 2026 Form 10-Q, Note 18 pp.27–28](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)

The defect is classification, not the prior 3% judgment. I therefore:

- Retain a **3% federal-restriction condition inside every commercial outcome [J]**.
- Remove O5 as a separate outcome.
- Move its otherwise-unspecified commercial-core probability to O2, changing O2 from 48% to 51%. O2 is the prior default continuation mechanism; no valuation result informed this reassignment.
- Estimate the federal loss from the corrected O2–O5 difference:

\[
95.27-48.45=46.82
\]

\[
3\%\times46.82=\mathbf{1.40/share}
\]

This $1.40 conditional decrement is applied to O1–O4. The reclassification has a **$0.00 weighted effect [D]** because the former 3% O5 contribution is replaced algebraically by the same 3% condition.

### R4 — “Other reinvestment” may double-count operating expenses

The model deducts 1%–3% of revenue as other reinvestment for “product acquisition, integration, security, and platform reinvestment not in capex.” GAAP operating margins already include:

- R&D personnel, data-center capacity, outside development services, and infrastructure depreciation.
- Sales, marketing, legal, administrative, and transaction-related costs.
- Q3 business-combination costs and severance.

These classifications are described in the [Q3 2026 Form 10-Q, MD&A pp.34–35](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm); the release reports $153 million of nine-month business-combination costs inside GAAP operating income in its [GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000092/erq3fy26.htm).

Thus any expensed integration, security, or platform spending included again in “other reinvestment” is double-counted. However, the same model line also represents undisclosed future cash acquisitions, which are genuine additional reinvestment. ServiceNow does not disclose enough to separate the two. The finding is partly confirmed but not applied; its signed effect cannot be computed from available disclosures.

### R5 — Moat classification holds, but terminal-return magnitude remains unverified

No moat was reclassified:

- The sole reportable segment remains the whole company.
- Non-cancellable contracts, $29.7 billion RPO, configured enterprise workflows, and reimplementation costs support the switching-cost classification. ServiceNow says subscription arrangements generally last three years. [ServiceNow Q3 2026 Form 10-Q, Note 10 p.17 and MD&A pp.32–33](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)
- The reported 98% renewal rate excludes ordinary price, user, and most subscription reductions, so it does not establish unchanged dollar retention.
- Government authorization is correctly outcome-dependent. The National Security Cloud terms require IL5 authorization and annual third-party assessment. [ServiceNow, National Security Cloud Addendum, §3(b)](https://www.servicenow.com/content/dam/servicenow-assets/public/en-us/doc-type/legal/servicenow-national-security-cloud-addendum.pdf)

Correct recursive terminal RONIC remains:

| ID | Terminal incremental RONIC | `r` |
|---|---:|---:|
| O1 | 34.40% | 9.51% |
| O2 | 35.71% | 9.51% |
| O3 | 14.96% | 9.51% |
| O4 | 17.80% | 9.51% |
| O5, audited before removal | 44.14% | 9.51% |

The structural switching-cost moat satisfies the policy’s classification requirement, but product-level returns, dollar retention, and category profitability are not disclosed. The evidence therefore cannot verify the magnitude of these excess returns. This remains an unapplied uncertainty rather than evidence that the assumptions are wrong.

## Independent recomputation and corrections

### TTM baseline

The original TTM amounts reproduce correctly from the annual and interim statements:

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 13,278 | 11,863 | 9,710 | **15,431** |
| Net income attributable to common | 1,748 | 1,044 | 1,347 | **1,445** |
| D&A | 738 | 1,055 | 526 | **1,267** |
| Capex | 868 | 346 | 630 | **584** |
| Working-capital investment | (29) | 1,254 | 797 | **428** |

Sources: [ServiceNow 2025 Form 10-K, pp.71 and 73](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm); [ServiceNow Q3 2026 Form 10-Q, pp.2 and 6](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

The full owner-cash diagnostic also reconciles:

\[
1{,}445+1{,}267-584-428+5{,}979-10{,}036
=\mathbf{(2{,}357)}
\]

Here $5.979 billion is TTM net borrowing and $10.036 billion is identified acquisition reinvestment. SBC remains expensed inside net income.

### Rate, shares, leverage, and balance sheet

The rate is unchanged:

\[
r=5.10\%+4.41\%=\mathbf{9.51\%}
\]

The 5.10% is Treasury’s November 12, 2026 nominal ten-year par yield from the [Daily Treasury Par Yield Curve Rates, November 12 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). The 4.41% is Damodaran’s November 1 trailing-12-month adjusted-payout implied ERP from [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Other checks:

| Input | Recomputed result | Disposition |
|---|---:|---|
| Diluted shares | 1,037.917 + 8.069 = **1,045.986m** | Unchanged |
| Opening invested capital | (3,196) + 6,518 + 9,787 = **13,109m** | Unchanged |
| Debt carrying amount | 2,086 + 5,438 = **7,524m** | Unchanged |
| `L` | 7,524 / 13,109 = **57.40%** | Unchanged |
| Excess assets | 5,461 + 2,050 = **7,511m** | Corrected |
| Original probability total | **1.000000000** | Reconciles |
| Corrected probability total | **1.000000000** | Reconciles |

Balance-sheet facts come from the [Q3 2026 Form 10-Q, balance sheet p.1 and Debt Note pp.18–19](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm). Every modeled annual operating balance sheet balanced, and debt equaled `L × invested capital`, with maximum reproduced decimal error below `2×10⁻²⁴`.

### Period-1 checks

Q3 annualized revenue was $16,424 million. Normalized Q3 operating margin was:

\[
(385+87+35)/4{,}106=\mathbf{12.35\%}
\]

Q3 capex was 2.22% of revenue, D&A 9.50%, and the tax rate 25.14%. Management guided Q4 subscription revenue to $4,245–$4,255 million, Q4 GAAP operating margin to 12%, and FY2026 capex to 3% of revenue. [ServiceNow Q3 2026 results, Financial Outlook and GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000092/erq3fy26.htm).

| ID | P1 revenue | GAAP operating margin | Capex/revenue | D&A/revenue | Tax |
|---|---:|---:|---:|---:|---:|
| O1 | 19,207.11 | 17.83% | 3.00% | 8.00% | 25.00% |
| O2 | 18,824.83 | 14.80% | 3.00% | 8.00% | 25.00% |
| O3 | 17,911.68 | 14.04% | 4.00% | 7.50% | 25.00% |
| O4 | 18,094.58 | 8.88% | 3.50% | 9.00% | 25.00% |
| O5, audited before removal | 15,655.79 | 8.78% | 3.50% | 8.00% | 25.00% |

These figures reproduce the modeled schedules. The material deviations from guidance and run rate were disclosed and correspond to the outcome mechanisms; primary evidence does not establish that they are wrong.

### Fade tests

The corrected values below hold Year-4 growth and operating ratios through Year 10, then apply the recursively valued terminal transition:

| ID | Corrected central stand-alone value | Year-4 ratios held | Difference |
|---|---:|---:|---:|
| O1 | 125.93 | 149.06 | +23.13 |
| O2 | 95.27 | 114.55 | +19.28 |
| O3 | 45.00 | 43.36 | (1.63) |
| O4 | 56.91 | 52.45 | (4.45) |
| O5, audited before removal | 48.45 | 42.88 | (5.56) |

O3–O5 decline under the test because holding Year-4 margins and reinvestment ratios is less favorable than their modeled recovery. No further fade correction is supported.

### Corrected outcome definitions

The prior commercial mechanisms remain. The federal condition now sits inside each rather than forming an overlapping fifth outcome.

| ID | Corrected mechanism | Resolved by |
|---|---|---|
| O1 | AI control-layer adoption drives the commercial path; a federal restriction remains a 3% conditional impairment within it | FY2028–30 organic growth and AI conversion into total revenue and owner cash; DOJ and Army disposition for the federal condition |
| O2 | Installed workflow compounding remains the central commercial mechanism; includes the same federal condition | FY2027–30 organic subscription/cRPO growth, retention and expansion; DOJ and Army disposition |
| O3 | Bundled suites and easier AI-assisted migration compress commercial expansion; includes the same federal condition | Low-double-digit or weaker organic growth, downsell and observable replacements; DOJ and Army disposition |
| O4 | Acquisition integration and inadequate acquired-business returns dominate the shortfall; includes the same federal condition | Acquired-product revenue, retention, margins, integration costs and impairment evidence; DOJ and Army disposition |

No relevant filing or company announcement was published after the November 12 valuation date as of the 19:03 CST audit cutoff.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The Gordon formula assumed FCFE grew at 3.75% immediately, while Year-11 debt grew 2.79%–7.36%, causing interest and net income to follow a non-steady transition. Recommendation: retain all stated terminal ratios and value that transition recursively. | Confirmed | Yes | O1 $(1.18); O2 $(0.68); O3 $(0.64); O4 $(0.94); O5 +$0.22; weighted **$(0.78)**, exact to cents |
| R2 | Assumption | The $224.91m cash roll-forward used the research stage’s explicitly unnormalized $1.700bn owner-cash diagnostic, including income from separately valued assets. No valuation-date balance verifies it. Recommendation: use the last sourced $7.511bn excess-asset balance and disclose the missing intervening cash flows. | Confirmed | Yes | O1–O5 **$(0.22)** each; weighted **$(0.22)**, exact model effect |
| R3 | Assumption | O5’s federal restriction can coexist with every commercial outcome and therefore violates the cross-cutting-condition rule. Recommendation: retain its 3% evidence judgment inside O1–O4, assign the unspecified commercial core to O2, and remove O5. | Confirmed | Yes | O1–O4 **$(1.40)** each, estimate; O5 removed; weighted **$0.00** because this is an algebraic reclassification |
| R4 | Assumption | Other reinvestment combines genuine acquisition cash with integration, security and platform expenditures that may already be in GAAP operating expense. Recommendation: separate unexpensed acquisition outlays from operating costs. | Partly confirmed | No | Cannot compute: filings do not split forecast acquisition spending from already-expensed integration and platform costs |
| R5 | Assumption | Switching costs are a valid whole-company moat, but product-level evidence does not verify terminal incremental RONIC of 14.96%–44.14%. Recommendation: retain as an explicit uncertainty pending dollar retention and product-level profitability. | Unresolved | No | Cannot compute without category revenue, retention, operating profit and reinvestment disclosures |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Control Layer | 127.33 | **124.53** |
| O2 Workflow Compounder | 96.17 | **93.86** |
| O3 Suite Compression | 45.86 | **43.59** |
| O4 Acquisition Overreach | 58.06 | **55.50** |
| O5 Federal Restriction | 48.44 | **Eliminated; audited stand-alone value 48.45** |
| Probability-weighted scenario value | **88.98** | **87.99** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Control Layer | 0.22 | **$124.53** |
| O2 | Workflow Compounder | 0.51 | **$93.86** |
| O3 | Suite Compression | 0.19 | **$43.59** |
| O4 | Acquisition Overreach | 0.08 | **$55.50** |
| — | Probability-weighted scenario value | **1.00** | **$87.99** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | O1 | 0.22 → 0.22 | $127.33 → $126.14 |
| R1 | O2 | 0.48 → 0.48 | $96.17 → $95.48 |
| R1 | O3 | 0.19 → 0.19 | $45.86 → $45.21 |
| R1 | O4 | 0.08 → 0.08 | $58.06 → $57.12 |
| R1 | O5 | 0.03 → 0.03 | $48.44 → $48.66 |
| R1 | Weighted | — | $88.98 → $88.20 |
| R2 | O1 | 0.22 → 0.22 | $126.14 → $125.93 |
| R2 | O2 | 0.48 → 0.48 | $95.48 → $95.27 |
| R2 | O3 | 0.19 → 0.19 | $45.21 → $45.00 |
| R2 | O4 | 0.08 → 0.08 | $57.12 → $56.91 |
| R2 | O5 | 0.03 → 0.03 | $48.66 → $48.45 |
| R2 | Weighted | — | $88.20 → $87.99 |
| R3 | O1 | 0.22 → 0.22 | $125.93 → $124.53 |
| R3 | O2 | 0.48 → 0.51 | $95.27 → $93.86 |
| R3 | O3 | 0.19 → 0.19 | $45.00 → $43.59 |
| R3 | O4 | 0.08 → 0.08 | $56.91 → $55.50 |
| R3 | O5 | 0.03 → 0.00 | $48.45 → removed |
| R3 | Weighted | — | $87.99 → $87.99 |