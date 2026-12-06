# Honeywell Aerospace Inc. (Nasdaq: HONA) — Refute stage

The corrected probability-weighted scenario value is **$157.74 per diluted share**, versus **$153.77** modeled. Outcomes and probabilities remain unchanged.

Three supported corrections change value:

- Trademark payments were extended too far: **+$0.15 weighted per share**.
- The declared dividend was omitted from valuation-date excess cash: **−$0.40 weighted per share**.
- Restricted pension-plan assets were incorrectly included in operating invested capital used to derive `L`: **+$4.22 weighted per share** under the required financing convention.

A fourth error affected the debt roll presentation but not value. One material financing discrepancy remains unapplied because the policy mandates the mechanical `L` absent evidence for a specific lender-provided alternative.

Unless otherwise stated, amounts are USD millions. **[F]** denotes a sourced fact, **[D]** a reproduced calculation and **[J]** a judgment. Sources were retrieved November 15, 2026 at 02:52 Central Time.

## Principal evidence

- **S1 — SEC, Honeywell Aerospace Inc., Form 10-Q for the quarter ended September 26, 2026**, filed October 28, 2026: cover; statements pp. 4–7; related parties pp. 12–13; debt Note 9 pp. 17–19; pension Note 15 pp. 24–27; subsequent event Note 18 p. 32; liquidity pp. 49–50. [F] [SEC filing](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm).
- **S2 — SEC, Honeywell Aerospace Inc., final Information Statement**, dated June 15, 2026: audited statements pp. F-5–F-8; trademark discussion pp. 77–78 and 182–183. [F] [Information Statement](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm).
- **S3 — SEC, Trademark License Agreement**, Section 2.11(a), filed as Exhibit 10.2: monthly payments begin July 2026 and end no later than May 19, 2031. [F] [Trademark License Agreement](https://www.sec.gov/Archives/edgar/data/773840/000077384026000084/exhibit102-trademarklicens.htm).
- **S4 — U.S. Treasury, Daily Treasury Par Yield Curve Rates**, November 13, 2026 row, 10-year column. [F] [Treasury rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).
- **S5 — Aswath Damodaran, Implied Equity Risk Premium update**, November 1, 2026, trailing-12-month adjusted-payout ERP. [F] [Damodaran ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- **S6 — SEC, Honeywell Aerospace Inc., Form 10-Q for June 27, 2026**, statements pp. 4–7, used to isolate the latest quarter’s capex and D&A. [F] [Q2 Form 10-Q](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000021/hona-20260627.htm).
- **S7 — SEC, Honeywell Aerospace Inc., Form 8-K dated November 13, 2026**, Items 5.08 and 8.01. This only establishes 2027 annual-meeting deadlines and contains no financial or outcome evidence. [F] [November 13 Form 8-K](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000035/hona-20261113.htm).
- **S8 — S&P Global Ratings, “Honeywell Aerospace Inc. Ratings Affirmed Despite Supply Chain Challenges, Outlook Positive,” August 27, 2026.** This is an outside view, used only to identify the financing discrepancy, not to select assumptions. [S&P report](https://www.spglobal.com/ratings/en/regulatory/article/-/view/type/HTML/id/3618845).

## Findings

### R1 — Trademark schedule extended beyond the contract

The model charged `$225` in each of periods 1–5, totaling `$1.125 billion` after the November 15, 2026 valuation date.

The filed contract instead required the initial payment by July 4, 2026, followed by monthly payments from July 17, 2026 through May 19, 2031. Therefore, four monthly payments plus the initial payment preceded the valuation date, while the November 2026 installment remained future. The correct remaining schedule is:

| Period | Modeled fee | Correct fee |
|---|---:|---:|
| P1–P4, each | $225.00 | $225.00 |
| P5 | 225.00 | 131.25 |
| **Future total** | **1,125.00** | **1,031.25** |

The period-5 overcharge was `$93.75`; after the 21% modeled tax rate, the discounted correction is:

\[
93.75(1-0.21)/(1.0956)^5/317.7=\$0.14768
\]

This adds **$0.15 per share** to O1–O4 and **$0.15 weighted**. O5 remains floored at zero. [D] [S1, Note 3; S3, §2.11(a)]

### R2 — The valuation-date dividend liability was omitted

On October 28 the board declared `$0.40` per outstanding share, payable December 4 to November 13 record holders. At the November 15 valuation date, a purchaser of the stock no longer owned that cash entitlement, while HONA still owed the payment. [F] [S1, Note 18]

Using the latest exact outstanding count:

\[
317.031836 \times \$0.40=\$126.812734
\]

Accordingly, excess assets fall from `$558.0` to **$431.187 million**, reducing O1–O4 by **$0.39916 per diluted share** and weighted value by **$0.39517**. [D/J]

The exact November 13 record-date share count was not disclosed; the calculation uses the September 26 cover-page count. This is the best-supported estimate and does not change the rounded effect unless the count moved materially. O5 remains zero because its cash is consumed before restructuring. [S1, cover and Note 18]

### R3 — Pension surplus was included in operating invested capital

The model calculated invested capital as `$12.809 billion` and included HONA’s pension assets even though:

- The forecast removed pension income from operating earnings.
- The assets sit inside defined-benefit plans and are not available owner cash.
- The U.S. plans had `$9.060 billion` of assets, `$6.177 billion` of obligations and a **$2.883 billion net funded asset**.
- Expected 2026 contributions were immaterial. [F] [S1, Note 15]

Keeping the surplus in operating invested capital while removing its income and cash economics is internally inconsistent. The corrected operating-balance-sheet classification excludes the identifiable U.S. net pension asset without adding it to excess assets:

\[
IC=12{,}809-2{,}883=\$9{,}926
\]

\[
L=15{,}856/9{,}926=159.7421\%
\]

The modeled `L` was `15,856 / 12,809 = 123.7880%`. [D/J]

Under the policy-mandated financing convention, this correction adds:

- O1: **+$5.19**
- O2: **+$4.06**
- O3: **+$4.34**
- O4: **+$1.25**
- O5: **$0.00**
- Weighted: **+$4.22 per share**

Non-U.S. pension balances are described as immaterial but not separately quantified, so this correction excludes only the precisely disclosed U.S. net asset. [S1, Note 15]

### R4 — Principal and carrying debt were conflated in the roll-forward

The filing reports `$16.005 billion` principal debt and `$15.856 billion` carrying debt after `$149 million` of issuance costs. The model properly used principal for contractual interest but also used principal as the balance-sheet opening debt, while `L` was derived from carrying debt. [F/D] [S1, Note 9]

The corrected schedules maintain separate principal and carrying-debt rolls:

- Principal debt drives interest.
- Carrying debt enters the operating financing identity.
- Equity capital is the residual, so `invested capital = carrying debt + equity capital`.

All 40 corrected operating balance sheets balance with a zero residual. The separation changes presentation by `$149 million` at opening but has **$0.00 per-share valuation effect**, because the interest and net-borrowing cash flows were already calculated on their intended bases.

### R5 — The required financing share lacks direct lender support

The corrected `159.74%` financing share is a mechanical consequence of separation debt and negative operating equity, not an observed lender commitment. HONA says it expects to “service and repay” debt over time and warns that future financing might not remain available on acceptable terms. Its `$4 billion` facilities show liquidity capacity, not a commitment to finance 159.74% of every incremental investment. [F] [S1, MD&A pp. 49–50]

S&P’s outside view expected relatively stable debt and deleveraging toward 2.5×, reinforcing the discrepancy but not supplying an outcome-specific borrowing schedule. [Outside view] [S8]

The policy explicitly requires `L` unless evidence establishes the financing lenders would provide. No such schedule exists, so this finding is **not applied**. The corrected zero-net-borrowing sensitivity changes each outcome by O1 `−$23.05`, O2 `−$18.06`, O3 `−$19.29`, O4 `−$5.53`, O5 `$0`, and weighted value by `−$18.75`. These are illustrative effects, not an alternative valuation and are not combined with the corrected value. [D]

## Corrections and independent checks

### Rate, security and valuation constants

**Security:** Honeywell Aerospace Inc. common stock, `$0.01` par value, ticker HONA, Nasdaq; one outstanding common class. [F] [S1, cover]

**Valuation date:** November 15, 2026.

**Rate:**

\[
r=5.15\%\text{ Treasury at November 13, 2026}
+4.41\%\text{ ERP at November 1, 2026}
=\mathbf{9.56\%}
\]

No intermediate rounding was used. [D] [S4–S5]

**Diluted shares:** `317.7 million`; unchanged. [F/J] [S1, Note 13]

**Corrected excess assets:** `$431.187 million`.

**Corrected operating invested capital:** `$9.926 billion`.

**Corrected `L`:** `159.7421%`.

### TTM baseline recomputation

Every required TTM line reproduces the Research-stage result. No baseline correction is required.

| Line | FY2025 | 2026 YTD | 2025 YTD | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | $17,404 | $13,518 | $12,896 | **$18,026** |
| Net income attributable to common | 2,687 | 1,606 | 2,265 | **2,028** |
| D&A | 412 | 355 | 303 | **464** |
| Capex | 504 | 428 | 372 | **560** |
| Core working-capital investment | 193 | 612 | 781 | **24** |

The core-WC YTD inputs are:

- 2026: `231 AR + 323 inventory + 95 contract assets − 23 AP − 14 contract liabilities = 612`.
- 2025: `390 + 262 + 76 + 57 − 4 = 781`. [D]

The policy owner-cash baseline remains:

\[
2{,}028+464-560-24=\mathbf{\$1{,}908}
\]

before other identified reinvestment and net borrowing. SBC remains expensed. [D] [S1, statements pp. 4 and 7; S2, audited statements pp. F-5–F-8]

### Period-one test

The latest-quarter annualized comparators are revenue `$18.576 billion`, capex `$672 million`, D&A `$488 million`, and a reported effective tax rate of `18.2%`. [D] [S1, statements; S6, statements]

| ID | P1 revenue | Versus Q3 annualized | Normalized operating margin | Capex | D&A | Tax rate |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $20,025.4 | +7.8% | 22.1% | $761.0 | $540.7 | 19.0% |
| O2 | 19,653.7 | +5.8% | 21.7% | 707.5 | 511.0 | 19.0% |
| O3 | 19,066.6 | +2.6% | 15.2% | 762.7 | 514.8 | 19.0% |
| O4 | 18,401.9 | −0.9% | 10.2% | 460.0 | 515.3 | 19.0% |

The FY2026 guidance construction remains `$18.513 billion` at the 4.5% organic-growth midpoint. Period 1 contains only one-half of guided Q4 2026 and 319 days of 2027, so its total revenue is not a same-period comparison with FY2026 guidance. No outcome is more than 10% from the Q3 revenue run rate.

The previously supplied explanations for O1 D&A and O3 capex differences remain consistent with the modeled revenue base, supplier tooling and source-qualification mechanism. No new period-one defect was reproduced.

### Outcomes, probabilities and moat test

The outcomes remain causally distinct:

- O1 requires new-platform and upgrade conversion.
- O2 relies mainly on retained installed-base aftermarket conversion.
- O3 preserves demand but constrains production through suppliers.
- O4 loses demand, content or pricing through franchise erosion.
- O5 separately captures funding failure and restructuring.

Thus O3 and O4 do not overlap merely because both reduce earnings, and O5 remains separate from operating impairment. The probabilities sum exactly to `1.000000000`.

The moat classifications also survive review. ES avionics, E&PS engines/APUs and CS control systems each have an existing certification/integration switching barrier; they are not merely assigned to the whole company without segment support. The model’s O1–O3 terminal excess returns are carried by these segment switching-cost barriers, not by the outcome-dependent patent classification. Platform retirement, PMA/STC alternatives, competing MRO, OEM redesign and technology substitution remain the identified erosion channels. [F/J] [S2, Business and Competition sections pp. 81–100]

### Terminal and fade checks

| ID | Terminal owner cash | Implied `g/reinvestment` RONIC | NOPAT/P10 IC | Corrected value | P5 ratios held | Difference |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $6,120.3 | 42.25% | 45.43% | $209.02 | $224.58 | +$15.57 |
| O2 | 4,787.7 | 44.24% | 39.35% | 168.50 | 174.97 | +6.47 |
| O3 | 3,195.6 | 35.40% | 26.85% | 108.13 | 94.12 | −14.00 |
| O4 | 863.5 | 0.00% | 14.08% | 25.92 | 18.73 | −7.19 |

“P5 ratios held” keeps period-5 growth, segment margins, D&A, capex, working-capital and other-reinvestment ratios through periods 6–10. The sensitivity is material but does not itself establish that the fades are wrong. O1–O3 converge to 3% growth; O4 carries zero terminal growth.

Corrected terminal owner-cash bridges are:

| ID | NI common | + D&A | − Capex | − WC investment | − Other reinvestment | + Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $5,825.9 | $833.2 | $(1,066.5) | $(126.2) | $(133.3) | $787.2 | **$6,120.3** |
| O2 | 4,561.1 | 725.1 | (870.1) | (118.3) | (116.0) | 605.9 | **4,787.7** |
| O3 | 2,989.0 | 669.2 | (743.5) | (122.7) | (148.7) | 552.4 | **3,195.6** |
| O4 | 779.5 | 439.4 | (439.4) | — | (140.6) | 224.6 | **863.5** |

O5 independently reproduces owner funding of `−$1,137.5` and `−$975.0` in its first two periods. Its unfloored value is `−$5.8247` per share and remains **$0.00** after the common-equity floor. [D]

### Corrected valuation decomposition

| ID | PV explicit owner cash | PV terminal | Corrected excess assets | Equity value | Per share | No-net-borrowing value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $28,532.9 | $37,441.3 | $431.2 | $66,405.4 | **$209.02** | $185.97 |
| O2 | 23,813.6 | 29,288.9 | 431.2 | 53,533.7 | **168.50** | 150.45 |
| O3 | 14,371.7 | 19,549.1 | 431.2 | 34,352.0 | **108.13** | 88.84 |
| O4 | 4,180.4 | 3,624.7 | 431.2 | 8,236.3 | **25.92** | 20.39 |
| O5 | — | — | consumed | below zero | **0.00** | 0.00 |

The independent rebuild reproduced every original modeled value before applying corrections, confirming that the differences below arise from the identified findings rather than a different implementation.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The model charged five full future years of trademark fees. The filed agreement ends monthly payments May 19, 2031; from November 15, 2026, P5 contains seven installments, not twelve. Correct P5 from `$225` to `$131.25`. [S1, Note 3; S3, §2.11] | Confirmed | Yes | O1 `+$0.15`; O2 `+$0.15`; O3 `+$0.15`; O4 `+$0.15`; O5 `$0.00`; weighted `+$0.15` [exact to cent] |
| R2 | Assumption | The `$0.40` dividend was owed to November 13 record holders but omitted from November 15 excess assets. Reduce excess cash by an estimated `$126.813 million`. [S1, Note 18] | Confirmed | Yes | O1–O4 `−$0.40` each; O5 `$0.00`; weighted `−$0.40` [estimate] |
| R3 | Assumption | Operating invested capital included the `$2.883 billion` U.S. net pension asset despite removing pension income and contributions from operations. Exclude it from operating IC; `L` changes from 123.7880% to 159.7421%. [S1, Note 15] | Confirmed | Yes | O1 `+$5.19`; O2 `+$4.06`; O3 `+$4.34`; O4 `+$1.25`; O5 `$0.00`; weighted `+$4.22` [estimate] |
| R4 | Calculation error | The debt roll used `$16.005 billion` principal while `L` used `$15.856 billion` carrying debt. Separate principal for interest from carrying debt for the operating balance sheet. [S1, Note 9] | Confirmed | Yes | O1–O5 and weighted `$0.00`; presentation-only correction |
| R5 | Outside discrepancy | Mechanical `L=159.74%` is not a lender commitment and conflicts with management’s stated intent to repay debt and S&P’s stable-debt/deleveraging view. Policy nevertheless requires `L` because no lender-provided outcome path is established. [S1, MD&A; S8] | Confirmed | No | Illustrative zero-borrowing estimate: O1 `−$23.05`; O2 `−$18.06`; O3 `−$19.29`; O4 `−$5.53`; O5 `$0.00`; weighted effect `−$18.75`. Not combined with corrected value. |

## Workings

| Outcome | Modeled value | Independently recomputed and corrected value |
|---|---:|---:|
| O1 Platform compounding | $204.08 | **$209.02** |
| O2 Installed-base conversion | 164.69 | **168.50** |
| O3 Supplier trap | 104.04 | **108.13** |
| O4 Franchise erosion | 24.93 | **25.92** |
| O5 Debt restructuring | 0.00 | **0.00** |
| **Probability-weighted** | **$153.77** | **$157.74** |

The reproducible decimal-arithmetic script is `04-refute-audit.ps1`, SHA-256 `053E896BB0B442335F79B61501CE08BB931728B7D61CE84CE5B4EBE588F79E05`.

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | 25% | **$209.02** |
| O2 | Installed-base conversion | 49% | **$168.50** |
| O3 | Supplier trap | 20% | **$108.13** |
| O4 | Franchise erosion | 5% | **$25.92** |
| O5 | Debt restructuring | 1% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$157.74** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 25% → 25% | $204.08 → $204.23 |
| R1 | O2 | 49% → 49% | $164.69 → $164.84 |
| R1 | O3 | 20% → 20% | $104.04 → $104.18 |
| R1 | O4 | 5% → 5% | $24.93 → $25.08 |
| R1 | Weighted | 100% → 100% | $153.77 → $153.92 |
| R2 | O1 | 25% → 25% | $204.23 → $203.83 |
| R2 | O2 | 49% → 49% | $164.84 → $164.44 |
| R2 | O3 | 20% → 20% | $104.18 → $103.79 |
| R2 | O4 | 5% → 5% | $25.08 → $24.68 |
| R2 | Weighted | 100% → 100% | $153.92 → $153.52 |
| R3 | O1 | 25% → 25% | $203.83 → $209.02 |
| R3 | O2 | 49% → 49% | $164.44 → $168.50 |
| R3 | O3 | 20% → 20% | $103.79 → $108.13 |
| R3 | O4 | 5% → 5% | $24.68 → $25.92 |
| R3 | Weighted | 100% → 100% | $153.52 → $157.74 |
| R4 | O1–O5 and weighted | Unchanged | No valuation change |