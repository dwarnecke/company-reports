# Caterpillar Inc. — Refute stage

Two reproduced calculation errors required correction. The material one understated Financial Products’ asset-linked funding by excluding leased-equipment growth. Correcting it raises the probability-weighted scenario value from **$417.71 to $430.50 per share**. Probabilities and outcome definitions remain unchanged.

Unless otherwise stated, sources were retrieved November 14, 2026, approximately 23:08–23:30 CST. Monetary amounts are USD millions except per-share values. “Sourced” means reported by Caterpillar or the cited authority; “derived” means reproduced arithmetic; “judgment” means an unresolved modeling assumption.

The complete decimal-arithmetic recomputation is [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/CAT/CAT-20261115T041726Z-3fca/workings/04-refute-recompute.ps1), SHA-256 `CFCB5E4513FABDB2B698FD08F16891AC953B77A9BB319C91F1B069813FDA2A9C`.

## Findings

### R1 — Leased-equipment funding was omitted

Confirmed calculation error; applied.

Stage 3 calculated Financial Products’ asset-funded share as:

\[
34{,}551/(45{,}029-827)=78.166146\%.
\]

The denominator includes Financial Products’ entire noncash asset base, including **$4.237 billion of net PP&E**, but the forecast applied the share only to finance-receivable growth and treated all leased-fleet growth as owner-funded.

Caterpillar’s nine-month supplemental cash flow shows that Financial Products made **$1.207 billion of the consolidated $1.214 billion** of leased-equipment purchases and received **$725 million of the $773 million** of combined leased-asset and PP&E disposal proceeds. It is therefore inconsistent to classify Financial Products debt as asset-linked funding while excluding the modeled leased assets it predominantly finances. These are sourced facts from [Caterpillar, Q3 2026 earnings release, supplemental cash flow pp. 24–25, lines 1059–1066](https://www.sec.gov/Archives/edgar/data/18230/000001823026000052/ex991toformcat3q2026earnin.htm). The balance-sheet assets and debt are reported in the same release at pp. 22–23, lines 882–925.

The corrected formulas are:

\[
\begin{aligned}
\text{funding-eligible growth}
 &=\Delta\text{finance receivables}+\text{net leased investment},\\
\Delta\text{asset-linked funding}
 &=78.166146\%\times\text{funding-eligible growth},\\
\text{other reinvestment}
 &=\text{funding-eligible growth}-\Delta\text{asset-linked funding}.
\end{aligned}
\]

This increases owner cash, reduces MP&E net borrowing, and lowers later interest expense. It raises values by **$4.76–$19.96 per share**, depending on the outcome, and the weighted value by **$12.79**.

### R2 — Terminal returns used common NI instead of NOPAT

Confirmed calculation error; applied to the terminal-return test, with no DCF value effect.

Stage 3 calculated:

- owner reinvestment divided by common net income; and
- change in common net income divided by change in owner invested capital.

The required operating return is instead measured on NOPAT and total operating invested capital:

\[
\text{terminal reinvestment rate}
=\frac{\text{net operating investment}}{\text{NOPAT}},
\qquad
\text{return implied by growth}
=\frac{g}{\text{terminal reinvestment rate}}.
\]

The corrected terminal returns are lower, but all remain above the 9.56% hurdle:

| ID | Previously disclosed `g/reinvestment` | Corrected NOPAT `g/reinvestment` | Corrected balance-sheet incremental NOPAT return |
|---|---:|---:|---:|
| O1 | 31.39% | 26.14% | 20.11% |
| O2 | 32.42% | 27.69% | 20.64% |
| O3 | 33.10% | 28.28% | 18.70% |
| O4 | 26.69% | 22.20% | 32.07% |
| O5 | 19.02% | 16.00% | 15.61% |

Because these measures were disclosures rather than DCF inputs, the signed value effect is exactly zero.

For historical context, reported TTM operating profit is a derived **$14.254 billion**: $11.151 billion FY2025 + $11.594 billion 9M2026 − $8.491 billion 9M2025. Applying the modeled 23% tax rate produces a **$10.976 billion NOPAT proxy**, or **38.37% of $28.603 billion opening book invested capital**. That is an average historical-cost return, not a clean incremental return.

### R3 — The remaining Q4 revenue arithmetic was misstated

Confirmed calculation error; applied to the timing disclosure, with no schedule-value effect.

The 2026 revenue-guidance midpoint is:

\[
67{,}589\times1.17=79{,}079.13.
\]

After subtracting 9M2026 revenue of $58,640, implied Q4 revenue is $20,439.13. The November 15–December 31 portion is:

\[
20{,}439.13\times47/92=10{,}441.729,
\]

not $10,438 million. The $3.729 million discrepancy changes only the split between the guided Q4 component and the residual 2027 component; period-1 total revenue was a separately stated outcome input and therefore does not change.

Management’s guidance is sourced from [Caterpillar, Q3 2026 earnings-call transcript, pp. 12–15](https://s25.q4cdn.com/358376879/files/content_files/3Q2026-Transcript-FINAL_PM.pdf).

### R4 — Valuation-date excess assets remain unresolved

Confirmed limitation; not applied.

The $3.529 billion amount is a September 30 estimate:

\[
7{,}929\text{ cash}+1{,}600\text{ liquid securities}-6{,}000\text{ minimum liquidity}
=3{,}529.
\]

It is not a sourced November 14 balance. The Fabick acquisition closed November 2 without a disclosed purchase price or financing mix. Cat Financial then issued $1.0 billion of notes on November 13, but any contemporaneous commercial-paper repayment is undisclosed. The issuance is sourced from [Cat Financial, November 13, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/764764/000110465926126947/tm2629723d1_8k.htm).

No supported replacement exists. Removing the entire estimate would reduce O1–O5 by **$7.681856 per share each** and the weighted value by **$7.605038**, a downside bound rather than a point correction. O6 already assumes no separate excess-asset recovery.

### R5 — The 78.166146% funded share is an aggregate proxy

Unresolved; not applied.

The filing reports $45.029 billion of Financial Products assets, $827 million of cash and $34.551 billion of Financial Products debt, but does not disclose funding ratios separately for finance receivables, operating leases, insurance assets and other assets. Applying one share to forecast receivables and leased assets remains a judgment.

R1 corrects an internal inconsistency in that judgment; it does not prove 78.166146% is the true marginal funding ratio. No alternative can be sourced, so its signed effect cannot be computed without inventing an asset-class allocation.

### R6 — Segment capital is unavailable for the terminal-moat test

Unresolved; not applied.

The two accepted current barriers remain correctly classified:

- The installed worldwide dealer, parts and service infrastructure provides retained demand and service availability.
- Existing fleets impose parts, tooling, training, diagnostic and workflow switching costs.

Caterpillar reports 150 dealers serving 190 countries, but the dealers are independent, nonexclusive and generally terminable on 90 days’ notice. These facts and erosion channels are disclosed in [Caterpillar 2025 Form 10-K, Item 1, pp. 5–6](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm).

No new evidence shows that either barrier is absent, so no moat is reclassified. However, Caterpillar does not disclose segment capital, service profit or returns by installed-fleet cohort. Consequently, it is impossible to verify quantitatively that the moated operations alone carry each consolidated terminal return—particularly the P&E-heavy O1/O2 paths and the deliberately eroding O5 path. A signed effect cannot be computed without an unsupported terminal-return replacement.

### R7 — The outcomes do not have overlapping tails

Objection rejected; not applied.

The hierarchy makes the outcomes mutually exclusive:

1. Funding failure is O6.
2. Absent O6, structural service/distribution erosion is O5.
3. Absent O5–O6, power-capacity cancellation or delay is O4.
4. If power converts and both machine segments expand, the result is O2.
5. If power converts while the machine cycle resets, the result is O3.
6. The residual mixed-cycle conversion path is O1.

O5 may coexist economically with weak equipment demand, but the hierarchy assigns such a path to O5, preventing probability overlap. No filing through the valuation date contradicts an outcome mechanism or its rationale. The November 13 Cat Financial note issuance was already considered and supports current funding access rather than changing O6’s probability. Probabilities therefore remain unchanged.

## Reverification

### Rate and constants

The hurdle remains correct:

\[
r=0.051500+0.044100=0.095600.
\]

- **5.15% sourced fact:** November 13, 2026 nominal ten-year par yield, [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).
- **4.41% sourced fact:** November 1, 2026 trailing-12-month adjusted-payout implied U.S. ERP, [Damodaran, “Implied ERP,” 11/1/2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).
- Valuation date: **November 14, 2026**.
- Diluted shares: **459.394174 million**, derived from 457.594174 million September 30 shares plus the 1.8 million Q3 treasury-stock-method increment. The filing reports 459.1 million basic and 460.9 million diluted Q3 weighted-average shares. [Caterpillar Q3 release, p. 15, lines 478–483](https://www.sec.gov/Archives/edgar/data/18230/000001823026000052/ex991toformcat3q2026earnin.htm).
- Excess assets: **$3.529 billion September 30 estimate**, not a known valuation-date amount.
- `L`: **37.233857%**, derived as $10.650 billion MP&E debt ÷ $28.603 billion operating invested capital.
- Financial Products asset-funded share: **78.166146% aggregate judgment**.

### TTM baseline

The independent recomputation found no baseline error.

| Line | FY2025 | 9M2026 | 9M2025 | TTM result |
|---|---:|---:|---:|---:|
| Revenue | 67,589 sourced | 58,640 sourced | 48,456 sourced | **77,773 derived** |
| Net income attributable to common | 8,884 sourced | 9,429 sourced | 6,482 sourced | **11,831 derived** |
| D&A | 2,262 sourced | 1,826 sourced | 1,664 sourced | **2,424 derived** |
| Capex excluding leased equipment | 2,821 sourced | 2,012 sourced | 1,923 sourced | **2,910 derived** |
| Working-capital investment | 348 derived | 1,678 derived | 806 derived | **1,220 derived** |

FY2025 revenue and common profit appear in [Caterpillar 2025 Form 10-K, Statement 1, pp. 57–58, lines 2107–2149](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm); D&A and capex appear in Statement 5, pp. 62–63, lines 2365–2395. Interim inputs appear in [Caterpillar Q3 2026 release, pp. 15–17, lines 444–475 and 569–603](https://www.sec.gov/Archives/edgar/data/18230/000001823026000052/ex991toformcat3q2026earnin.htm).

Working-capital investment reverses the filing’s cash-flow signs for receivables, inventory, payables, accrued items, customer advances and other operating assets/liabilities. The TTM formula is FY2025 + 9M2026 − 9M2025 for every line.

### Period 1

The corrected Q4 future component is $10,441.729 million. Period-1 totals and operating assumptions otherwise remain unchanged:

| ID | Revenue | Operating margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| O1 | 85,720 | 18.72% | 3,943 | 2,572 | 23% |
| O2 | 89,140 | 19.25% | 4,457 | 2,674 | 23% |
| O3 | 78,880 | 13.07% | 2,840 | 2,524 | 23% |
| O4 | 79,440 | 11.40% | 3,654 | 2,701 | 23% |
| O5 | 84,240 | 17.02% | 3,454 | 2,611 | 23% |
| O6 | Approximately 38,000 before the event | 0%–6% envelope | Approximately 1,500 | Approximately 1,230 | No loss benefit |

Rechecked comparators are:

- 2026 guidance revenue midpoint: **$79,079.13 million**.
- Q3 annualized revenue: **$82,728 million**.
- Q3 adjusted operating margin: **20.6%**.
- Q3 annualized capex: **$2,788 million**.
- Q3 annualized D&A: **$2,460 million**.
- Normalized tax assumption: **23%**.

O1, O2 and O5 exceed the 2026 midpoint by more than 2%, but their period contains mostly 2027 and their causal mechanisms assume power-capacity conversion. O3 and O4 margins are more than 10% below the Q3 run rate because machine-cycle reset and installed-capacity underutilization are their defining mechanisms. No sourced contradiction warrants changing those assumptions.

September 30 remains the opening operating-balance proxy. October 1–November 14 cash, Fabick consideration and note-refinancing flows cannot be reconstructed and are not added as receipts.

## Corrected schedules

The bridge in every operating outcome is:

\[
\text{owner cash}
=\text{common NI}+\text{D\&A}-\text{capex}-\Delta WC
-\text{other reinvestment}+\text{net borrowing}.
\]

All rows below are derived. Revenue and operating margins are unchanged from Stage 3; common NI after period 1 changes slightly because corrected debt changes later interest expense. The balance sheet balances exactly in every row: maximum reproduced difference between operating invested capital and debt plus owner invested capital is **$0.000000000**.

### O1 — Power-led expansion

| T | End date | Revenue | Op. margin | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Owner IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 85,720 | 18.72% | 11,949 | 2,572 | 3,943 | 1,286 | 423 | 1,147 | 10,016 | 11,797 | 19,886 |
| 2 | 2028-11-14 | 92,714 | 19.47% | 13,436 | 2,874 | 4,450 | 1,669 | 435 | 1,370 | 11,126 | 13,167 | 22,196 |
| 3 | 2029-11-14 | 100,294 | 20.26% | 15,121 | 3,209 | 4,814 | 1,504 | 461 | 1,329 | 12,881 | 14,496 | 24,436 |
| 4 | 2030-11-14 | 107,327 | 20.65% | 16,477 | 3,649 | 5,044 | 1,288 | 462 | 1,171 | 14,503 | 15,667 | 26,411 |
| 5 | 2031-11-14 | 113,572 | 20.73% | 17,479 | 3,975 | 5,111 | 909 | 460 | 932 | 15,908 | 16,600 | 27,983 |
| 6 | 2032-11-14 | 119,093 | 20.57% | 18,159 | 4,168 | 5,240 | 834 | 454 | 879 | 16,679 | 17,478 | 29,463 |
| 7 | 2033-11-14 | 124,243 | 20.39% | 18,765 | 4,349 | 5,467 | 745 | 459 | 865 | 17,307 | 18,343 | 30,921 |
| 8 | 2034-11-14 | 129,251 | 20.23% | 19,356 | 4,524 | 5,687 | 776 | 462 | 894 | 17,849 | 19,237 | 32,428 |
| 9 | 2035-11-14 | 134,106 | 20.06% | 19,901 | 4,560 | 6,035 | 805 | 471 | 1,024 | 18,174 | 20,261 | 34,154 |
| 10 | 2036-11-14 | 139,006 | 19.89% | 20,431 | 4,726 | 6,255 | 834 | 488 | 1,062 | 18,641 | 21,322 | 35,944 |

### O2 — Synchronized buildout

| T | End date | Revenue | Op. margin | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Owner IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 89,140 | 19.25% | 12,803 | 2,674 | 4,457 | 1,961 | 738 | 1,669 | 9,990 | 12,319 | 20,766 |
| 2 | 2028-11-14 | 99,465 | 20.45% | 15,180 | 3,083 | 5,172 | 2,487 | 686 | 1,959 | 11,877 | 14,278 | 24,069 |
| 3 | 2029-11-14 | 109,745 | 21.48% | 17,583 | 3,512 | 5,707 | 2,195 | 743 | 1,911 | 14,362 | 16,189 | 27,291 |
| 4 | 2030-11-14 | 119,144 | 22.15% | 19,662 | 4,051 | 5,957 | 1,787 | 704 | 1,637 | 16,902 | 17,827 | 30,051 |
| 5 | 2031-11-14 | 127,157 | 22.37% | 21,158 | 4,451 | 5,976 | 1,526 | 647 | 1,377 | 18,837 | 19,204 | 32,372 |
| 6 | 2032-11-14 | 134,115 | 22.20% | 22,115 | 4,828 | 6,035 | 1,207 | 612 | 1,127 | 20,216 | 20,330 | 34,272 |
| 7 | 2033-11-14 | 140,353 | 22.02% | 22,932 | 5,053 | 6,176 | 1,123 | 569 | 1,048 | 21,165 | 21,379 | 36,038 |
| 8 | 2034-11-14 | 146,328 | 21.78% | 23,633 | 5,268 | 6,438 | 1,024 | 576 | 1,032 | 21,894 | 22,410 | 37,777 |
| 9 | 2035-11-14 | 151,979 | 21.54% | 24,258 | 5,319 | 6,839 | 1,064 | 580 | 1,178 | 22,273 | 23,588 | 39,763 |
| 10 | 2036-11-14 | 157,597 | 21.33% | 24,884 | 5,516 | 7,092 | 1,103 | 592 | 1,218 | 22,830 | 24,806 | 41,817 |

### O3 — Machine-cycle reset

| T | End date | Revenue | Op. margin | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Owner IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 78,880 | 13.07% | 7,489 | 2,524 | 2,840 | (789) | (252) | (270) | 7,944 | 10,380 | 17,498 |
| 2 | 2028-11-14 | 80,960 | 11.73% | 6,833 | 2,672 | 2,429 | (1,214) | (246) | (634) | 7,902 | 9,746 | 16,429 |
| 3 | 2029-11-14 | 85,045 | 13.32% | 8,272 | 2,806 | 2,381 | (425) | (138) | (368) | 8,893 | 9,377 | 15,808 |
| 4 | 2030-11-14 | 90,947 | 16.01% | 10,790 | 2,910 | 2,910 | 455 | 159 | 228 | 10,405 | 9,606 | 16,193 |
| 5 | 2031-11-14 | 96,826 | 18.34% | 13,255 | 3,098 | 3,679 | 775 | 329 | 627 | 12,198 | 10,233 | 17,250 |
| 6 | 2032-11-14 | 101,895 | 19.61% | 14,944 | 3,363 | 4,178 | 611 | 344 | 659 | 13,833 | 10,892 | 18,362 |
| 7 | 2033-11-14 | 106,460 | 19.87% | 15,823 | 3,620 | 4,365 | 532 | 358 | 609 | 14,796 | 11,501 | 19,388 |
| 8 | 2034-11-14 | 110,710 | 19.72% | 16,326 | 3,764 | 4,650 | 554 | 385 | 679 | 15,180 | 12,181 | 20,534 |
| 9 | 2035-11-14 | 114,801 | 19.53% | 16,749 | 3,903 | 4,936 | 574 | 388 | 743 | 15,497 | 12,924 | 21,786 |
| 10 | 2036-11-14 | 118,819 | 19.29% | 17,103 | 4,040 | 5,109 | 594 | 396 | 767 | 15,810 | 13,691 | 23,078 |

### O4 — Capacity overhang

| T | End date | Revenue | Op. margin | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Owner IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 79,440 | 11.40% | 6,484 | 2,701 | 3,654 | 397 | (99) | 466 | 5,699 | 11,116 | 18,738 |
| 2 | 2028-11-14 | 72,711 | 1.93% | 483 | 2,763 | 2,327 | (1,454) | (296) | (814) | 1,855 | 10,302 | 17,366 |
| 3 | 2029-11-14 | 69,937 | 1.19% | 84 | 2,797 | 1,748 | (699) | (232) | (737) | 1,328 | 9,564 | 16,123 |
| 4 | 2030-11-14 | 71,206 | 5.52% | 2,524 | 2,777 | 1,709 | — | — | (398) | 3,194 | 9,167 | 15,453 |
| 5 | 2031-11-14 | 74,017 | 9.85% | 5,157 | 2,739 | 2,221 | 222 | 200 | (36) | 5,217 | 9,131 | 15,392 |
| 6 | 2032-11-14 | 77,207 | 13.13% | 7,371 | 2,702 | 2,625 | 309 | 249 | 179 | 7,070 | 9,310 | 15,694 |
| 7 | 2033-11-14 | 80,312 | 14.89% | 8,780 | 2,731 | 3,052 | 321 | 276 | 342 | 8,204 | 9,652 | 16,270 |
| 8 | 2034-11-14 | 83,251 | 15.86% | 9,735 | 2,831 | 3,330 | 416 | 292 | 450 | 8,977 | 10,101 | 17,028 |
| 9 | 2035-11-14 | 85,996 | 16.40% | 10,423 | 2,924 | 3,612 | 430 | 291 | 524 | 9,539 | 10,626 | 17,912 |
| 10 | 2036-11-14 | 88,576 | 16.64% | 10,900 | 3,012 | 3,809 | 443 | 294 | 571 | 9,938 | 11,197 | 18,875 |

### O5 — Aftermarket erosion

| T | End date | Revenue | Op. margin | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Owner IC |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 84,240 | 17.02% | 10,588 | 2,611 | 3,454 | 1,011 | 248 | 782 | 9,269 | 11,432 | 19,272 |
| 2 | 2028-11-14 | 90,222 | 17.00% | 11,310 | 2,887 | 3,789 | 902 | 308 | 787 | 9,984 | 12,219 | 20,598 |
| 3 | 2029-11-14 | 95,989 | 16.63% | 11,745 | 3,168 | 3,936 | 768 | 301 | 684 | 10,592 | 12,903 | 21,751 |
| 4 | 2030-11-14 | 101,318 | 15.76% | 11,708 | 3,344 | 3,951 | 608 | 313 | 569 | 10,748 | 13,472 | 22,711 |
| 5 | 2031-11-14 | 105,910 | 14.98% | 11,596 | 3,495 | 3,919 | 530 | 302 | 467 | 10,809 | 13,939 | 23,498 |
| 6 | 2032-11-14 | 110,102 | 14.28% | 11,459 | 3,633 | 3,964 | 440 | 299 | 398 | 10,788 | 14,338 | 24,170 |
| 7 | 2033-11-14 | 113,841 | 13.77% | 11,405 | 3,757 | 4,212 | 455 | 302 | 451 | 10,644 | 14,789 | 24,931 |
| 8 | 2034-11-14 | 117,361 | 13.28% | 11,322 | 3,756 | 4,460 | 469 | 303 | 550 | 10,395 | 15,339 | 25,858 |
| 9 | 2035-11-14 | 120,630 | 12.90% | 11,277 | 3,860 | 4,705 | 603 | 305 | 652 | 10,177 | 15,992 | 26,958 |
| 10 | 2036-11-14 | 123,646 | 12.90% | 11,546 | 3,957 | 4,946 | 618 | 312 | 715 | 10,341 | 16,706 | 28,162 |

### O6 — Funding break

The mechanism is unchanged:

| Receipt | Amount |
|---|---:|
| Period-1 owner funding | (1,800) |
| Period-2 owner funding | (2,500) |
| Common recovery | — |
| Present value | **(3,725.680)** |
| Unfloored per-share value | **$(8.109985)** |
| Reported value after common-equity floor | **$0.00** |

## Corrected terminal economics and sensitivities

| ID | Terminal NOPAT | Net investment | NOPAT reinvestment rate | `g/reinvestment` | Balance-sheet NOPAT return | Terminal value |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 21,289.0 | 2,851.0 | 13.39% | 26.14% | 20.11% | 318,381 |
| O2 | 25,882.8 | 3,271.4 | 12.64% | 27.69% | 20.64% | 389,926 |
| O3 | 17,649.9 | 2,059.2 | 11.67% | 28.28% | 18.70% | 260,892 |
| O4 | 11,350.1 | 1,533.6 | 13.51% | 22.20% | 32.07% | 156,032 |
| O5 | 12,284.9 | 1,919.7 | 15.63% | 16.00% | 15.61% | 150,137 |

| ID | PV periods 1–10 | PV terminal | Value with net borrowing zero | `r − 100 bp` | Base | `r + 100 bp` | Pre-fade ratios held |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 91,197 | 127,770 | $462.06 | $581.26 | **$484.32** | $414.89 | $537.24 |
| O2 | 105,958 | 156,481 | $552.13 | $697.41 | **$578.95** | $494.18 | $636.71 |
| O3 | 71,823 | 104,699 | $379.66 | $469.43 | **$391.93** | $335.91 | $410.45 |
| O4 | 34,202 | 62,617 | $210.52 | $262.60 | **$218.44** | $186.24 | $207.25 |
| O5 | 64,626 | 60,251 | $266.64 | $322.24 | **$279.51** | $247.27 | $332.44 |
| O6, floored | — | — | $0.00 | $0.00 | **$0.00** | $0.00 | Not applicable |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The 78.166146% asset-linked funded share was applied to finance receivables but not leased-equipment growth, although Financial Products made $1.207 billion of $1.214 billion of 9M2026 leased-equipment purchases. Correct both asset classes consistently. | Confirmed | Yes | Exact: O1 **+$15.2261**; O2 **+$19.9637**; O3 **+$8.9683**; O4 **+$4.7576**; O5 **+$9.0677**; O6 **$0**; weighted **+$12.7881**. |
| R2 | Calculation error | Terminal returns were measured with common NI and owner IC rather than NOPAT and total operating invested capital. Corrected NOPAT returns remain above `r`. | Confirmed | Yes | Exact **$0** for every outcome and weighted value; disclosure correction only. |
| R3 | Calculation error | $20,439.13 × 47/92 is $10,441.729, not $10,438. Correct the period-1 component split. | Confirmed | Yes | Exact **$0** for every outcome and weighted value; total period-1 revenue inputs do not change. |
| R4 | Assumption | $3.529 billion is a September 30 excess-asset estimate, not a known November 14 balance; Fabick consideration and intervening cash/debt movements are undisclosed. Retain only as a labeled proxy. | Confirmed | No | Downside bound if removed: O1–O5 **−$7.681856 each**; O6 **$0**; weighted **−$7.605038**. |
| R5 | Assumption | The 78.166146% marginal funding share is derived from aggregate Financial Products assets and debt; asset-class funding is undisclosed. No sourced replacement exists. | Unresolved | No | Cannot compute without inventing the marginal funding allocation among receivables, leases and other assets. |
| R6 | Assumption | The accepted whole-company distribution and switching-cost moats exist, but segment capital and service profit are not disclosed, so their ability to carry each consolidated terminal return cannot be quantified. | Unresolved | No | Cannot compute without a supported segment-capital or terminal-return allocation. |
| R7 | Assumption | Suspected outcome overlap is prevented by the explicit O6→O5→O4→O2→O3→O1 hierarchy; no evidence contradicts the probability rationales. | Rejected | No | Exact **$0** for every outcome and weighted value. |

## Workings

| Outcome | Modeled value | Independently reproduced pre-correction | Corrected recomputed value |
|---|---:|---:|---:|
| O1 Power-led expansion | $469.097102 | $469.097102 | **$484.323195** |
| O2 Synchronized buildout | $558.990830 | $558.990830 | **$578.954488** |
| O3 Machine-cycle reset | $382.962269 | $382.962269 | **$391.930560** |
| O4 Capacity overhang | $213.678994 | $213.678994 | **$218.436608** |
| O5 Aftermarket erosion | $270.444148 | $270.444148 | **$279.511889** |
| O6 Funding break | $0.000000 | $0.000000 | **$0.000000** |
| **Probability-weighted** | **$417.714166** | **$417.714166** | **$430.502241** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Power-led expansion | 36% | **$484.32** |
| O2 | Synchronized buildout | 20% | **$578.95** |
| O3 | Machine-cycle reset | 25% | **$391.93** |
| O4 | Capacity overhang | 13% | **$218.44** |
| O5 | Aftermarket erosion | 5% | **$279.51** |
| O6 | Funding break | 1% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$430.50** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 36% → 36% | $469.10 → **$484.32** |
| R1 | O2 | 20% → 20% | $558.99 → **$578.95** |
| R1 | O3 | 25% → 25% | $382.96 → **$391.93** |
| R1 | O4 | 13% → 13% | $213.68 → **$218.44** |
| R1 | O5 | 5% → 5% | $270.44 → **$279.51** |
| R1 | O6 | 1% → 1% | $0.00 → **$0.00** |
| R1 | Weighted | 100% → 100% | $417.71 → **$430.50** |
| R2 | O1–O5 | Unchanged → unchanged | Unchanged; terminal-return disclosure corrected |
| R3 | O1–O5 | Unchanged → unchanged | Unchanged; period-1 component disclosure corrected |