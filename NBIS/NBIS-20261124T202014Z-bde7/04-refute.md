# Nebius Group N.V. — Refutation

All monetary figures are USD millions except per-share amounts. `[S]` means sourced, `[D]` derived, and `[J]` judgment. All sources were retrieved November 24, 2026. The independent decimal-arithmetic audit is reproducible in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/NBIS/NBIS-20261124T202014Z-bde7/workings/04-refute-audit.ps1).

## Conclusion

Two errors are confirmed and corrected:

1. Period-1 capex for O1 and O2 used approximately a complete FY2027 midpoint even though period 1 covers November 25, 2026 through November 24, 2027. Correct capex is the remaining 37 days of FY2026 plus the first 328 days of FY2027.
2. The current diluted-share proxy omitted 10,795 RSUs granted November 18, 2026 and reported November 20.

The corrections reduce the exact probability-weighted value from **$10.715443 to $10.510760 per share [D]**, or **$10.72 to $10.51 rounded**. Outcomes and probabilities are unchanged.

No supported error was found in the outcome structure, discount rate, terminal reinvestment formula, balance-sheet roll-forward, recovery waterfall, or the decision to restrict `R > r` to O1.

## Independent numerical audit

### Trailing baseline

I recomputed TTM figures as FY2025 plus 9M2026 less 9M2025:

- Revenue: `$529.8 + $1,962.1 − $302.1 = $2,189.8 [D]`
- EBIT: `−$611.7 − $253.5 + $361.7 = −$503.5 [D]`
- Continuing net income: `$9.8 + $393.3 − $278.6 = $124.5 [D]`
- D&A: `$417.9 + $826.4 − $223.3 = $1,021.0 [D]`
- Capex: `$4,066.0 + $15,430.7 − $2,010.0 = $17,486.7 [D]`
- SBC: `$83.2 + $196.5 − $58.3 = $221.4 [D]`
- Reported working-capital investment: **−$4,172.1 [D]**, meaning a cash source, principally from customer advances.

These match research. The $124.5 million TTM net income is not normalized earnings because it includes the non-operating ClickHouse remeasurement gain; the DCF correctly excludes investment gains from operating net income. [N0][N1]

### Rate, probabilities and timing

- `r = 4.9100% + 4.4100% = 9.3200% [D]`. Treasury’s November 24 row reports 4.91% for the nominal 10-year par yield; Damodaran reports a November 1 trailing-12-month adjusted-payout ERP of 4.41%. [T1][T2]
- Probabilities recompute to `0.30 + 0.45 + 0.20 + 0.05 = 1.00 [D/J]`.
- The original O1 value independently recomputes to **$35.718144**, O2 to **−$120.620663 unfloored**, O3 to **−$109.432188 unfloored**, and O4 to **−$33.907556 unfloored**. This proves the prior schedules’ arithmetic before corrections.
- The repeated-multiplication check discounts $100 for two years at 10% to **$82.64462809917355 [D]**.
- Period-1 revenue remains correctly constructed. The guidance bridge is  
  `($3,000.0 − $1,962.1) × 37/92 + $12,500.0 × 328/365 = $11,650.293 [D]`.  
  O1 revenue is $11,666.4, O2 $11,009.7 and O3 $6,512.3. [N1][N2]

### Corrected owner-cash-flow valuation

| Outcome | P1 capex | P1 owner cash flow | PV periods 1–10 | PV terminal | Excess assets | Unfloored equity |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $42,844.651 | $(9,639.153) | $(16,136.049) | $20,167.705 | $7,298.900 | $11,330.556 |
| O2 | $42,844.651 | $(10,135.177) | $(29,411.882) | $(17,179.820) | $7,298.900 | $(39,292.802) |
| O3 | $22,499.910 | $(8,266.839) | $(24,313.184) | $(18,374.767) | $7,298.900 | $(35,389.051) |
| O4 | — | — | — | — | Gross recovery $19,266.805 less claims $30,232.100 | $(10,965.295) |

SBC remains an expense and is never added back. Net borrowing remains `L × net investment` under the required model convention.

### Terminal and balance-sheet checks

Period-11 net investment independently satisfies `(g / R) × NOPAT`:

| Outcome | P11 NOPAT | `R` | P11 net investment | P11 owner cash flow | Terminal value |
|---|---:|---:|---:|---:|---:|
| O1 | $6,925.418 | 15.0000% | $1,865.246 | $2,595.892 | $49,164.623 |
| O2 | $1,766.246 | 9.3200% | $765.626 | $(2,211.306) | $(41,880.788) |
| O3 | $206.037 | 9.3200% | $89.312 | $(2,365.113) | $(44,793.816) |

The maximum balance-sheet error over all 30 forecast periods is **$0.000000000000 [D]**. Every operating balance sheet therefore satisfies operating invested capital equals debt plus owners’ capital. The terminal reinvestment identity also has zero error.

## Corrections

### R1 — Period-1 capex timing

Management guided to approximately $27 billion of FY2026 capex and $40–45 billion in FY2027. Nine-month FY2026 cash capex was $15,430.7 million. [N1][N2]

Correct period-1 capex is:

- Remaining FY2026:  
  `($27,000.0 − $15,430.7) × 37/92 = $4,652.871 [D]`
- FY2027 portion:  
  `$42,500.0 × 328/365 = $38,191.781 [D]`
- Total: **$42,844.651 [D]**

The model instead used $42,500.604 for O1 and $42,497.346 for O2. Correcting it:

- reduces O1 by **$0.681106 per share**, before the share-count correction;
- changes O2’s unfloored value by **−$0.882943 per share**, while its floored value remains zero;
- reduces weighted value by **$0.204332 per share**.

O3 is not changed because its $22.5 billion capex is an outcome-specific retrenchment assumption rather than an implementation of management’s guidance.

### R2 — November RSU grant

The prior diluted proxy included 5,493,478 unvested RSUs reported at September 30. A November 20 Form 4 subsequently disclosed 10,795 additional RSUs granted November 18, each representing the right to one Class A share. [N1][N3]

The corrected proxy is:

`323.387949 + 0.010795 = 323.398744 million shares [D/J]`

This is still a valuation-date diluted proxy rather than a GAAP weighted-average share count. The correction reduces O1 by **$0.001170 per share** and weighted value by **$0.000351 per share**.

## Challenges that did not justify changes

### Outcomes and probabilities

O1 and O2 are not merely high and low versions of the same operating result. They split the expressly outcome-dependent moat question: O1 assumes platform integration, engineering and financing advantages become structural; O2 assumes they remain temporary or competitively replicable. O3 has a separate cause—persistent commissioning and financing failure—and restructuring is required to remain separate. Each probability has evidence for and against it, and their sum is correct.

No primary source established an active acquisition process or another omitted causal outcome.

### Moats and `R`

The durability evidence remains early, but this was already handled through separate outcomes rather than being assumed for the whole company.

- O1 alone assumes the existing integrated engineering, workflow-captivity and contract-financing mechanisms become structural.
- Nebius AI represented approximately 99% of Q3 revenue, so it is large enough to carry the company-wide terminal return if the O1 condition occurs. [N2]
- O1’s 15% `R` is below Microsoft’s derived company-wide FY2026 ROIC of 38.73%, while its 22% terminal margin is well below Microsoft Intelligent Cloud’s 41.35%. [M1]
- O2 and O3 correctly use `R = r` because no terminal moat survives.

The evidence does not prove O1 will occur; it also does not prove the conditional return assumption wrong. That uncertainty remains in O1’s 0.30 probability.

### Other economics

The terminal margins remain within the cited benchmarks: O2’s 8% lies between CoreWeave’s approximately 5.65% GAAP and 10.35% adjusted Q3 operating margins, while O3’s 3% is below them. [C1] Period-10 growth is within approximately two percentage points of `g` in every going-concern outcome.

The following remain limitations, but no sourced replacement figure exists:

- Tax losses are jurisdiction-specific, while the forecast is consolidated. The model’s NOL treatment cannot be independently validated without legal-entity profit allocation.
- The $1,603.9 million of non-marketable investments is carried at its reported measurement-alternative amount; exact ClickHouse ownership and preference rights remain undisclosed. [N1]
- The $1.5 billion minimum cash balance, working-capital paths, interest rates and period 4 selection as the “pre-fade” sensitivity year remain judgments.
- Management’s expected 75–85% capex coverage combines prepayments, asset-backed financing and the balance sheet; it does not establish the exact debt lenders would advance in each outcome. [N2]
- Recovery rates, claim priority and wind-down costs in O4 remain judgments. The common recovery deficit is nevertheless $10.965 billion before changing any midpoint haircut.
- The diluted-share proxy may omit non-public awards, ATM sales or option activity after September 30.
- The valuation and retrieval dates are both November 24, 2026, so there is no post-valuation interval to inspect. The latest operating release located through the cutoff was November 12; the November 20 RSU filing is incorporated in R2. [N3][N5]

## Source register

- **[N0] Nebius Group N.V., 2025 Form 20-F, filed April 30, 2026.** Financial statements pp. F-9–F-11; income taxes Note 10, pp. F-40–F-43; NOL amounts and utilization limits at HTML lines 4385–4389. [SEC filing](https://www.sec.gov/Archives/edgar/data/1513845/000110465926052948/nbis-20251231x20f.htm). Retrieved November 24, 2026.
- **[N1] Nebius Group N.V., unaudited condensed consolidated financial statements for the nine months ended September 30, 2026.** Balance sheet F-2; operations F-3; shareholders’ equity F-5; cash flows F-6–F-8, particularly cash capex at HTML line 341; investments Note 5, HTML lines 967–988; share compensation Note 13, F-35–F-37 and HTML lines 1474–1499. [SEC filing](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126238/nbis-ex99d2.htm). Retrieved November 24, 2026.
- **[N2] Nebius Group N.V., “Q3 2026 Letter to Shareholders,” November 12, 2026.** Revenue and operating evidence at HTML lines 80–95; financing and prepayments lines 95–100; FY2026 and FY2027 guidance lines 101–104. [SEC filing](https://www.sec.gov/Archives/edgar/data/1513845/000110465926126008/tm2629571d1_ex99-2.htm). Retrieved November 24, 2026.
- **[N3] Nebius Group N.V., Form 4 filed November 20, 2026.** November 18 transaction table and footnote 1: 10,795 RSUs, quarterly vesting beginning January 4, 2027, one Class A share per RSU. [SEC filing](https://www.sec.gov/Archives/edgar/data/1513845/000151384526000156/form4.xml). Retrieved November 24, 2026.
- **[N5] Nebius Group N.V., Investor Hub.** Latest operating release listed through the cutoff: Q3 results dated November 12, 2026. [Investor Hub](https://nebius.com/investor-hub). Retrieved November 24, 2026.
- **[T1] U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates.”** Table header lines 562–568 and November 24, 2026 row at line 793, 10-year column. [Treasury](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Retrieved November 24, 2026.
- **[T2] Aswath Damodaran, NYU Stern, “Equity Risk Premiums.”** Homepage line 13, November 1, 2026 implied ERP, trailing 12 months with adjusted payout. [NYU Stern](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Retrieved November 24, 2026.
- **[M1] Microsoft Corporation, 2026 Annual Report.** Segment results lines 503–524; balance sheet lines 836–876; debt lines 1466–1497; income-tax note lines 1514–1557. [Microsoft](https://www.microsoft.com/investor/reports/ar26/index.html). Retrieved November 24, 2026.
- **[C1] CoreWeave, Inc., “Third Quarter 2026 Results,” November 10, 2026.** Revenue and GAAP/adjusted operating results at lines 9–34. [SEC filing](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm). Retrieved November 24, 2026.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | O1/O2 period-1 capex used approximately a full FY2027 midpoint rather than the remaining FY2026 and first 328 days of FY2027 required by the forecast dates; FY2026/FY2027 guidance and 9M capex are in [N1] and [N2]. | **Confirmed — applied** | **−$0.20433/share [D]** |
| R2 | Calculation error | The 323.387949 million diluted proxy omitted the 10,795 RSUs granted November 18, 2026; [N1] Note 13 and [N3]. | **Confirmed — applied** | **−$0.00035/share [D]** |
| R3 | Assumption | The objection that O1/O2 are duplicate bull/bear cases is unsupported because they separate moat survival, while O3 has persistent delivery/financing failure and O4 is restructuring; [N1][N2]. | **Rejected** | $0.00 |
| R4 | Assumption | The objection to O1’s `R > r` is not established: the mechanisms exist today, durability is conditional only in O1, and the AI-cloud segment is large enough to carry it; [N2][M1]. | **Rejected** | $0.00 |
| R5 | Assumption | Period-10 margins, fade and terminal returns are not contradicted by the cited Microsoft and CoreWeave benchmarks, and terminal reinvestment recomputes exactly; [M1][C1]. | **Rejected** | $0.00 |
| R6 | Assumption | Tax-loss utilization is jurisdictionally uncertain, but the filings do not provide forecast legal-entity income with which to prove or quantify a replacement tax schedule; [N0]. | **Rejected** | $0.00 |
| R7 | Assumption | Carrying value may differ from realizable value for ClickHouse and other investments, but exact ownership and preference rights are undisclosed, leaving no supported correction; [N1], Note 5. | **Rejected** | $0.00 |
| R8 | Assumption | Working-capital and lender-funding paths remain judgments, but disclosed prepayments and financing do not contradict the model or establish a more precise alternative; [N1][N2]. | **Rejected** | $0.00 |
| R9 | Assumption | No omitted post-valuation operating event was found; the only relevant later-than-quarter filing through the same-day cutoff was the pre-valuation RSU grant applied in R2; [N3][N5]. | **Rejected** | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Integrated platform | $35.72 | **$35.04** |
| O2 — Capacity supplier | $0.00; $(120.62) unfloored | **$0.00; $(121.50) unfloored** |
| O3 — Buildout stumble | $0.00; $(109.43) unfloored | **$0.00; $(109.43) unfloored** |
| O4 — Restructuring | $0.00; $(33.91) unfloored | **$0.00; $(33.91) unfloored** |
| **Probability-weighted total** | **$10.72** | **$10.51** |

## Sensitivities

Floored per-share values after both corrections. O4 is a recovery waterfall and has no DCF sensitivity.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $56.73 | $20.85 | $0.00 | $0.00 |
| O2 | $0.00 | $0.00 | $0.00 | $0.00 |
| O3 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated platform | 0.30 | **$35.04** |
| O2 | Capacity supplier | 0.45 | **$0.00** |
| O3 | Buildout stumble | 0.20 | **$0.00** |
| O4 | Restructuring | 0.05 | **$0.00** |
| **Probability-weighted value** |  | **1.00** | **$10.51** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.30 → 0.30 | $35.72 → **$35.04** |
| R1 | O2 | 0.45 → 0.45 | $0.00 → $0.00; unfloored $(120.62) → $(121.50) |
| R1 | O3 | 0.20 → 0.20 | $0.00 → $0.00; not affected |
| R1 | O4 | 0.05 → 0.05 | $0.00 → $0.00; not affected |
| R2 | O1 | 0.30 → 0.30 | $35.04 → $35.04; exact change **−$0.00117** |
| R2 | O2 | 0.45 → 0.45 | $0.00 → $0.00; unfloored exact change +$0.00406 |
| R2 | O3 | 0.20 → 0.20 | $0.00 → $0.00; unfloored exact change +$0.00365 |
| R2 | O4 | 0.05 → 0.05 | $0.00 → $0.00; unfloored exact change +$0.00113 |