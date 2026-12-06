# AMAT — Refute

## Conclusion

One valuation error is confirmed. The model classified approximately **$1.2 billion of refundable investment-tax-credit receivables as operating assets**, although the receivable is expected to be refunded in cash and its receipt was not included in forecast owner cash. Correcting the classification:

- Raises separately valued assets from **$11,095 million to approximately $12,295 million**.
- Lowers operating invested capital from **$21,543 million to $20,343 million**.
- Raises `L` from **30.3217% to 32.1093%**.
- Raises probability-weighted scenario value from **$247.22 to $249.05 per share**, an estimated **+$1.82**.

Before that correction, the independently rebuilt model reproduces every reported outcome value to the cent. I found no arithmetic errors in revenue construction, owner-cash bridges, discounting, terminal values, balance-sheet roll-forwards or probability addition.

No outcome probability changes. Financing descriptions, the BIS trigger description and historical ROIC comparisons are corrected without changing modeled operating assumptions.

Earlier Research was also factually imprecise about the patent count: Applied reports **more than 23,500 active patents, with additional applications pending**, not 23,500 combined patents and applications.

## Confirmed valuation correction

Applied’s July 2026 Form 10-Q reported approximately **$1.2 billion of investment-tax-credit receivables expected to be refunded**, within deferred income taxes and other assets. It separately said $41 million of current credits would offset FY2026 tax liabilities. The associated capital incentives had already reduced reported PP&E. [Applied Materials, Form 10-Q for July 26, 2026, Note 8, “Government Assistance,” pp. 18–19](https://www.sec.gov/Archives/edgar/data/6951/000162828026058235/amat-20260726.htm).

I infer that substantially all of the refundable receivable remained at fiscal year-end because:

- Deferred income taxes and other assets increased from **$3,365 million at July 26 to $3,437 million at October 25**.
- Q4 cash income-tax refunds were only **$13 million**.
- The unaudited FY2026 release does not identify a collection or write-off of the receivable.

[Applied Materials, FY2026 fourth-quarter results, balance sheet and cash-flow statement, pp. 9–11](https://www.sec.gov/Archives/edgar/data/6951/000162828026073360/exhibit991q42026earningsre.htm).

The $1.2 billion amount is rounded in the filing, so its valuation effects are estimates.

### Corrected balance-sheet classification

| Item | Calculation | Corrected amount |
|---|---:|---:|
| Cash and investments | 7,239 + 2,100 + 4,756 | 14,095 |
| Less operating cash |  | (3,000) |
| Original excess financial assets |  | 11,095 |
| Refundable investment-tax-credit receivable | Approximate filed amount | 1,200 |
| **Separately valued assets** |  | **12,295** |
| Original other net operating assets | 3,875 + 339 + 3,437 − 1,080 − 1,401 | 5,170 |
| Less refundable receivable |  | (1,200) |
| **Corrected other net operating assets** |  | **3,970** |
| Operating cash |  | 3,000 |
| Net working capital |  | 7,519 |
| PP&E |  | 5,854 |
| Other net operating assets |  | 3,970 |
| **Corrected operating invested capital** |  | **20,343** |
| Debt |  | 6,532 |
| **Corrected `L`** | 6,532 / 20,343 | **32.1093251%** |

The receivable is counted once: removed from operating invested capital and added to separately valued assets. Reported PP&E remains unchanged because it already reflects the government-assistance accounting.

## Baseline and rate re-performance

The trailing baseline is unchanged:

| Line | FY2025 | FY2026 current YTD | FY2025 prior YTD | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 28,368 | 34,446 | 28,368 | **34,446** |
| Net income attributable to common | 6,998 | 10,088 | 6,998 | **10,088** |
| D&A | 435 | 571 | 435 | **571** |
| Capital expenditures | 2,260 | 2,672 | 2,260 | **2,672** |
| Working-capital investment | 200 | 1,936 | 200 | **1,936** |

Reported, unnormalized TTM owner cash remains:

\[
10{,}088+571-2{,}672-1{,}936-(258-6)+0
=\mathbf{5{,}799}
\]

The common hurdle also rechecks:

\[
r=0.0515+0.0441=\mathbf{0.0956}
\]

The terms are the Treasury **5.15%** nominal 10-year par yield for November 13, 2026 and Damodaran’s **4.41%** November 1, 2026 implied ERP, trailing 12 months with adjusted payout. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, Equity Risk Premiums, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

Probabilities re-add to exactly **1.000000000**.

## Corrected schedules and valuations

USD millions except per-share amounts. Revenue, margins and reinvestment ratios are unchanged; period-1 owner cash and subsequent debt/interest change because corrected `L` is higher.

| ID | Period-1 owner cash | Explicit PV | PV of terminal value | Total equity value | Corrected per share | Zero-net-borrowing value | Terminal RONIC | Period-5 ratios held |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| W1 | 11,580.16 | 116,721.21 | 175,422.85 | 304,439.06 | **$381.50** | $373.22 | 48.00% | $2,145.44 |
| W2 | 10,189.17 | 79,411.85 | 94,121.25 | 185,828.10 | **$232.87** | $227.45 | 35.65% | $717.00 |
| W3 | 9,228.74 | 48,878.84 | 55,378.96 | 116,552.80 | **$146.06** | $142.48 | 32.01% | $107.31 |
| W4 | 9,726.65 | 40,837.14 | 35,611.47 | 88,743.61 | **$111.21** | $108.14 | 22.23% | $85.81 |
| W5 | 6,678.94 | 25,327.30 | 27,196.26 | 64,818.56 | **$81.23** | $78.69 | 17.79% | $90.25 |
| **Probability-weighted** |  |  |  |  | **$249.05** | **$243.34** |  |  |

The no-fade sensitivities confirm that W1 and W2 depend heavily on the modeled terminal fade. This is not itself an error: mechanically perpetuating their period-5 growth produces terminal growth close to the hurdle rate. W3 and W4 sensitivities move downward because their period-5 conditions are weaker than their eventual recovery paths.

Every corrected balance sheet balances, and debt remains exactly `L × invested capital` after each period’s reinvestment.

## Period-1 tests

The revenue, margin, capex, D&A and tax selections still pass the previously disclosed tests:

- W1 revenue is 1.38% above simple annualized Q1 guidance and 8.11% above the Q4 run rate. Its 36.5% operating margin is 2.86% above the derived Q1 guidance margin; the model already explained this using W1’s price/mix and operating-leverage mechanism.
- W2 revenue is within 1.15% of the Q4 run rate.
- W3 margin and capex are respectively 12.64% and 10.59% below their benchmarks, consistent with the localization mechanism.
- W4 D&A is 12.01% above the Q4 run rate because existing assets continue depreciating.
- W5 revenue, margin and capex are materially below guidance or run rate because the modeled exclusion occurs after the initially guided quarter.

Management’s source figures are Q1 revenue of $11.1 billion ± $0.5 billion, approximately 50.8% gross margin, $1.7 billion operating expense and a 13% tax rate. [Applied Materials, Q4 FY2026 prepared remarks, pp. 5–6](https://ir.appliedmaterials.com/static-files/14fd85ae-ff29-4756-879c-c899da301ae6).

## Historical ROIC correction

Research’s reported ROIC calculation removed all cash and investments, while the model treats $3 billion of cash as operating capital. That made the historical comparison inconsistent with the forecast balance sheet.

| Period | Previously reported ROIC | Same $3bn operating-cash definition as model |
|---|---:|---:|
| FY2025 | 46.22% | **37.84%** |
| FY2026 | 59.45% | **50.21%** |

Reclassifying the refundable credit from FY2026 ending operating capital moves the latter comparison to approximately **51.82%**. These remain unnormalized measures affected by tax items, utilization and government incentives.

The correction weakens the assertion that all terminal balance-sheet returns are below recent history. In particular, W1’s terminal NOPAT/average-invested-capital measure of 56.54% exceeds the corrected FY2026 comparison. It does not establish that W1 is wrong: W1 is expressly the outcome in which protected process positions and co-innovation design wins persist. There is no primary evidence supporting a different terminal reinvestment ratio, so no valuation change is imposed.

## Competitive-advantage challenge

The classifications substantially withstand review:

- The patent evidence is stronger than Research stated: Applied reports **more than 23,500 active patents**, with additional applications pending, and says the portfolio as a whole is significant. It also identifies know-how and trade secrets. [Applied Materials, FY2025 Form 10-K, Item 1, p. 7 and IP risk discussion p. 17](https://www.sec.gov/Archives/edgar/data/6951/000162828025056742/amat-20251026.htm).
- Semiconductor qualification remains properly time-boxed by the relevant tool and process generation. The model does not use this item alone to support perpetual excess returns.
- AGS remains properly assigned to Applied Global Services: the filing says customers buy services, spares and factory-automation software to optimize Applied’s installed equipment, delivered through its distribution system and trained field engineers near customer sites. [Applied Materials, FY2025 Form 10-K, Item 1, pp. 4–5](https://www.sec.gov/Archives/edgar/data/6951/000162828025056742/amat-20251026.htm).
- Semiconductor Systems plus AGS represent more than 96% of terminal revenue in every outcome, so the named segment moats are not too small to carry the modeled terminal return.
- The important erosion channels remain rival process wins, design-around, IP leakage, node transitions, customer second-sourcing, Chinese substitution, tool retirement, third-party service and export restrictions.

The high terminal returns remain assumptions, especially in W1, but the available evidence does not demonstrate that they are wrong.

## Outcome and probability challenge

The outcomes remain sufficiently distinct:

- W1 requires co-innovation-led share gains and substantial achievement of the 2030 targets.
- W2 preserves incumbency without the step-change in share and margins.
- W3 is China-specific regulatory and domestic-vendor displacement while the BIS denial remains suspended.
- W4 is global competitive displacement without compliance exclusion.
- W5 is the separate compliance-exclusion tail.

The W5 trigger wording required correction. The existing BIS order permits modification or revocation of the suspension if Applied fails to make payment or fails to timely complete and submit the required audits. Applied reported payment in full. An adverse audit finding or a new serious violation is not stated as an automatic activation trigger in the existing order, although it could support separate enforcement. The corrected W5 mechanism is therefore:

> Applied fails to timely complete and submit a required audit, allowing BIS to modify or revoke the suspended denial; or BIS separately imposes comparable exclusion following a new violation.

The audit reports remain due July 1, 2027 and July 1, 2028. [BIS, Applied Materials settlement and order, pp. 15–18](https://www.bis.gov/media/documents/2026.02.11-amat-settlement-documents-combined.pdf).

The conditional W5 economics remain usable if exclusion occurs. Its 2% probability is unchanged because the probability is a disclosed subjective judgment covering the narrower existing trigger plus separate new enforcement; primary evidence does not determine another number.

The earlier “no net borrowing” language in the Weigh outcome descriptions was also wrong. Under the mandated financing convention, every representative path uses debt equal to **32.1093% of net investment**. The Model calculations already used `L`, so correcting the descriptions has no separate value effect.

## Remaining unresolved issues

- The model excludes owner cash generated or spent during the 20 days from the October 25 balance-sheet date to the November 14 valuation date while retaining October 25 balances. No dated balance sheet, net distributions or completed Besi consideration is available for that stub. Its signed effect cannot be established.
- The filing says capital incentives had reduced gross PP&E by $1.8 billion and qualifying credits rose to 35%, but qualifying future capex and refund timing are undisclosed. Future credits could increase owner cash; no supported amount can be modeled.
- The 5.5% terminal debt rate lies within the 1.792%–5.879% effective-rate range on existing notes, but no primary evidence fixes future refinancing spreads. A replacement rate cannot be selected without introducing another unsupported judgment. [Applied Materials, July 2026 Form 10-Q, Note 9, pp. 20–21](https://www.sec.gov/Archives/edgar/data/6951/000162828026058235/amat-20260726.htm).
- Besi consideration, valuation-date option-by-option dilution and system-level unit economics remain unavailable.
- No AMAT filing, release or other primary document dated after the November 14, 2026 valuation date was available through the November 14, 2026, 23:21 CST research cutoff.

All calculations are reproduced in [04-refute-amat.ps1](C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261115T041720Z-95aa/workings/04-refute-amat.ps1:1). Primary sources were retrieved or rechecked November 14, 2026, 23:12–23:21 CST.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Assumption | Approximately $1.2bn of investment-tax-credit receivables expected to be refunded was embedded in operating assets and not separately valued. Q4 tax refunds were only $13m and the relevant asset line increased. Reclassify it once, reduce operating IC and recompute `L`. | **Confirmed** | **Yes** | **Estimate:** W1 **+$1.97**; W2 **+$1.81**; W3 **+$1.70**; W4 **+$1.67**; W5 **+$1.65**; weighted **+$1.82**. |
| **R2** | Calculation error | Historical ROIC removed all cash although the forecast retains $3bn of operating cash. Correct comparisons are 37.84% for FY2025 and 50.21% for FY2026 before the R1 asset reclassification, not 46.22% and 59.45%. Correct the terminal-economics discussion. | **Confirmed** | **Yes** | W1–W5 and weighted value: **$0.00 direct effect**; no forecast input was derived mechanically from historical ROIC. |
| **R3** | Assumption | Weigh described every path as having no net borrowing, while policy and Model use `L × net investment`. Model was correct; outcome financing descriptions were wrong. Correct all paths to the R1-adjusted 32.1093% debt share. | **Confirmed** | **Yes** | W1–W5 and weighted value: **$0.00**; the original DCF already used `L`, with R1 carrying the separate change in `L`. |
| **R4** | Assumption | W5 overstated the automatic BIS trigger. The existing order supports activation for failure to pay or timely complete/submit audits; payment is complete, and an adverse finding or new violation is not automatically an activation under that order. Correct the mechanism to audit-submission default or separate new enforcement. | **Confirmed** | **Yes** | W5 **$0.00**; probability remains 2% and conditional exclusion economics are unchanged. Weighted **$0.00**. |
| **R5** | Assumption | October 25 balances are used at November 14 while the first 20 days of cash flow are excluded. | **Unresolved** | No | Cannot compute: no balance sheet, net distributions, Besi payment or other stub cash data exists for those dates; sign is indeterminate. |
| **R6** | Assumption | Terminal RONIC of 17.79%–48.00% is high, and W1’s balance-sheet return exceeds corrected recent history. However, active IP and AGS access cover more than 96% of terminal revenue, and time-boxed switching costs are not used as the perpetual support. | **Partly confirmed** | No | Cannot compute a supported correction: primary evidence provides no replacement margin or reinvestment rate. |
| **R7** | Assumption | The refinancing path ends at 5.5%; existing effective rates span 1.792%–5.879%, but no filing supports the future spread or exact path. | **Unresolved** | No | Cannot compute a signed correction because no evidence-supported replacement rate path is available. |
| **R8** | Outside discrepancy | Existing capital incentives and refundable credits are verified, but future qualifying credits are omitted from owner cash. | **Unresolved** | No | Cannot compute: future qualifying basis, recognition, refunds and clawback conditions are undisclosed. Potential effect is upward before any clawback. |
| **R9** | Outside discrepancy | Research misstated the patent population. The filing says more than 23,500 active patents plus additional pending applications. Correct the moat evidence; this strengthens rather than weakens it. | **Confirmed** | **Yes** | W1–W5 and weighted value: **$0.00**. |
| **R10** | Assumption | Challenge to overlapping tails and probability addition: W5 is separated by the compliance trigger; W3 and W4 have different geographic/competitive mechanisms; W1 and W2 resolve on target achievement versus incumbency. Probabilities add to exactly 1.00. | **Rejected** | No | W1–W5 and weighted value: **$0.00**. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| W1 — Co-innovation leadership | $379.54 | **$381.50** |
| W2 — Durable incumbency | $231.06 | **$232.87** |
| W3 — China localization | $144.35 | **$146.06** |
| W4 — Global displacement | $109.53 | **$111.21** |
| W5 — Compliance exclusion | $79.58 | **$81.23** |
| **Probability-weighted** | **$247.22** | **$249.05** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **W1** | **Co-innovation leadership** | **28%** | **$381.50** |
| **W2** | **Durable incumbency** | **47%** | **$232.87** |
| **W3** | **China localization** | **16%** | **$146.06** |
| **W4** | **Global displacement** | **7%** | **$111.21** |
| **W5** | **Compliance exclusion** | **2%** | **$81.23** |
| **Probability-weighted** |  | **100%** | **$249.05** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| **R1** | W1 | 28% → 28% | **$379.54 → $381.50** |
| **R1** | W2 | 47% → 47% | **$231.06 → $232.87** |
| **R1** | W3 | 16% → 16% | **$144.35 → $146.06** |
| **R1** | W4 | 7% → 7% | **$109.53 → $111.21** |
| **R1** | W5 | 2% → 2% | **$79.58 → $81.23** |
| **R2** | W1–W5 | 28% / 47% / 16% / 7% / 2% → unchanged | R1-corrected values → unchanged |
| **R3** | W1–W5 | 28% / 47% / 16% / 7% / 2% → unchanged | R1-corrected values → unchanged |
| **R4** | W5 | 2% → 2% | $81.23 → $81.23 |
| **R9** | W1–W5 | 28% / 47% / 16% / 7% / 2% → unchanged | R1-corrected values → unchanged |