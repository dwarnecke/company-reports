# ADNT — Stage 4: Refute

**Valuation date:** 24 November 2026  
**Security:** Adient plc ordinary shares, NYSE: ADNT  
**Units:** US$ millions except per-share amounts  
**Evidence labels:** **S** sourced, **D** derived, **J** judgment.

## Conclusion

The original $24.70 probability-weighted value recomputes exactly, but two corrections reduce it to **$23.34 per share**:

- Forecast adjusted EBITDA excluded SBC, yet the model never deducted forecast SBC in reaching net income. Correcting this reduces weighted value by **$2.60 per share**.
- The model then added a positive financing-fee charge equal to 0.10% of revenue on top of management’s interest/cash-interest midpoint, without offsetting interest income. Removing that unsupported net overlay adds back **$1.24 per share**.

Net effect: **−$1.36 per share**. Outcomes and probabilities remain unchanged at 0.60/0.35/0.05. Program renewal is worth **$38.90 per share**; the other two outcomes remain floored at zero.

The independent calculation is in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261124T210039Z-7cfa/workings/04-refute-recompute.ps1:1). All arithmetic uses `[decimal]` and repeated multiplication/division for discount factors. The script passed its 75.00 known-value test, reproduced the published valuation, and checked discounted cash-flow totals, terminal formulas, probabilities and every annual balance.

## Findings

### R1 — SBC was not expensed

Adient defines adjusted EBITDA as adjusted EBIT excluding depreciation and equity-based compensation. Its FY2026 reconciliation adds $286 of depreciation and $34 of equity compensation to $564 of adjusted EBIT to reach $884 of adjusted EBITDA. Therefore, a forecast beginning with segment adjusted-EBITDA margins must deduct both D&A and SBC before reaching operating income. [Adient, FY2026 earnings release, definitions pp.9–10 and reconciliation p.10](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf), 4 November 2026, retrieved 24 November 2026. **[S]**

The model calculated SBC at 0.22% of revenue and claimed that it was included in the operating margins, but the formula only deducted D&A. I deducted forecast SBC before tax in every period and in terminal NOPAT. **[D]**

Sequential effect:

- A: $41.17 → $36.84, **−$4.33**.
- B: floored value remains $0.00; unfloored value falls from $(12.04) to $(16.79).
- Weighted value: $24.70 → $22.10, **−$2.60**.

### R2 — Unsupported positive financing-fee overlay

Management’s FY2027 outlook gives both interest expense and cash interest of approximately $180–185. The model used the $182.5 midpoint to establish its opening borrowing rate, then separately deducted financing fees equal to 0.10% of revenue—$14.93 in A’s first period—without forecasting interest income. [Adient, FY2026 earnings release, FY2027 outlook p.3](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf), retrieved 24 November 2026. **[S/D]**

Adient reported banking fees and debt-issuance amortization of $20/$16/$18 in FY2026–24, but interest income of $24/$24/$28 more than offset those recurring amounts. The exceptional FY2026 refinancing premium, accelerated cost write-off and modification fees were separately identified. [Adient, FY2026 Form 10-K, Note 9 p.76](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), filed 13 November 2026, retrieved 24 November 2026. **[S]**

I therefore removed only the model’s unsupported **positive net overlay**. This does not assume that individual bank fees disappear; it treats ordinary bank fees and operating-cash interest as netting to zero while retaining the $182.5 interest/cash-interest midpoint and B’s later refinancing spreads. **[J]**

Sequential effect after R1:

- A: $36.84 → $38.90, **+$2.07**.
- B: floored value remains $0.00; unfloored value improves from $(16.79) to $(14.56).
- Weighted value: $22.10 → $23.34, **+$1.24**.

### R3 — Historical restructuring cash was $105, not $83

The 10-K’s restructuring-reserve roll-forward shows **$83** of cash utilization, but the company’s broader free-cash-flow bridge reports **$105** of total FY2026 restructuring cash. The difference reflects restructuring cash outside the reserve roll-forward. [Adient, FY2026 Form 10-K, Note 15 p.89](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm); [Adient, FY2026 earnings release, FCF bridge pp.14–15](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf), retrieved 24 November 2026. **[S]**

This corrects the trailing owner-cash-flow baseline. It does not prove that FY2027 restructuring cash should differ from the model’s $83 judgment: the current plans continue through FY2028, but no company forecast gives annual restructuring cash. The outcome values are therefore unchanged. **[J]**

### Outcome challenge — rejected

B and C have related operating weakness, but they are not duplicative outcomes. B remains a going concern under the policy assumption that existing debt is refinanced and owners fund shortfalls. C requires an actual failure to refinance and changes creditor and equity claims. Default or restructuring is explicitly allowed as a separate outcome.

The distinction is economically observable: only $11 of principal is scheduled annually through FY2030, while $1.539 billion is due in FY2031. [Adient, FY2026 Form 10-K, Note 9 pp.75–76](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), retrieved 24 November 2026. **[S]** No probability change is supported.

No post-valuation interval existed because the retrieval and valuation dates are both 24 November 2026. The latest relevant current report located was the 20 November 2026 CFO-transition 8-K, which contains no operating or financing evidence requiring a scenario change. [Adient, Form 8-K dated 16 November 2026](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000145/adnt-20261116.htm), filed 20 November 2026, retrieved 24 November 2026. **[S]**

### Moat challenge — rejected

The awarded-program/JIT barrier exists today: complete seats must be supplied in large volume, often within less than 14 hours, requiring customer-proximate investment and logistics expertise. However, this protects the incumbent only during a live program. The European Commission found that long contracts become newly contestable when programs end and that suppliers’ success in new tenders is volatile. Its detailed switching analysis concerns thermal components, which limits direct transfer to complete-seat programs, but its JIT evidence covers seat manufacturers. [European Commission, Case M.10738 — Lear/IG Bauerhin, recitals 33–39 pp.7–9 and 88–92 pp.22–23](https://ec.europa.eu/competition/mergers/cases1/202329/M_10738_9302304_1005_3.pdf), 24 April 2023, retrieved 24 November 2026. **[S/limitation]**

The research-stage moat remains correctly classified as time-boxed. No outcome has a structural moat beyond period 10, so **`R = r = 9.32%`** remains correct. The moat test gates `R`, not the terminal margin.

### Margin and fade challenge — rejected

After expensing SBC, period-10 operating margins are 3.70% in A and 1.91% in B.

Lear’s latest Seating margin was 5.5%, including restructuring costs; new business added $172 of sales while lower platform volumes removed $193, and commercial recoveries were partly offset by price reductions. [Lear, Form 10-Q for quarter ended 3 October 2026, MD&A p.44](https://www.sec.gov/Archives/edgar/data/842162/000084216226000092/lear-20261003.htm), retrieved 24 November 2026. **[S]**

Magna’s Seating adjusted EBIT margin was 2.2% during a period affected by program end, replacement-program transition, price concessions and launch costs. [Magna, Third Quarter Report 2026, pp.13–14](https://www.magna.com/docs/default-source/financial-disclosures/2026/q3/magna_q3-2026-report.pdf?Status=Master), retrieved 24 November 2026. **[S]**

A’s corrected margin lies between these observations. B’s 1.91% is modestly below Magna’s transition-period result but is consistent with its more persistent buyer-squeeze cause. The comparability is imperfect because the peer measures differ in corporate allocation and adjustment definitions, but the evidence does not establish that either margin is unsustainable.

### Pension and excess-cash challenges — rejected, with limitations

Adient contributed $18 to defined-benefit plans in FY2026 and expects at least $8 in FY2027. Pension service cost was $7, while interest cost, expected asset return, actuarial movements and settlements produced volatile non-service results. [Adient, FY2026 Form 10-K, Note 14 pp.87–88](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), retrieved 24 November 2026. **[S]**

The model includes the $98 underfunded liability in financing capital but does not separately forecast contributions, service cost and non-service pension finance items. A standalone deduction of the $8 minimum would not be a supported correction because service cost is already embedded in adjusted EBITDA and the filing does not supply the remaining annual contribution or funded-status roll-forward. The convention remains an evidence limitation rather than a reproduced valuation error.

Cash of $886 less the $25 November note redemption and $1 premium produces $860 pro-forma cash. The $800 minimum operating balance—and therefore $60 excess—is a judgment, not a disclosed trapped-cash calculation. [Adient, FY2026 Form 10-K, balance sheet p.59 and Note 9 pp.75–76](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), retrieved 24 November 2026. **[S/D/J]** No primary evidence establishes a different minimum, so no correction is made.

## Corrections

### Re-derived trailing baseline

The corrected trailing baseline is FY2026 because no later financial quarter existed. Positive investment is a cash use; figures are **D** unless otherwise noted.

| Line | Re-derived amount | Derivation |
|---|---:|---|
| Revenue | $15,168 | Reported **[S]** |
| Rough normalized net income to common | $125 | Research normalization retaining SBC and amortization **[D/J]** |
| D&A | $333 | $286 depreciation + $47 amortization **[S/D]** |
| Capex | $311 | Reported **[S]** |
| Broad working-capital investment | $(83) | Cash-flow-statement operating-asset/liability movements **[D]** |
| SBC expense | $34 | Reported **[S]** |
| Acquisitions and affiliate investment | $17 | $11 acquisition + $6 affiliate investments **[S/D]** |
| Total restructuring cash | $105 | Company FCF bridge **[S]** |
| Other reinvestment | $122 | $17 + $105 **[D]** |
| Net investment | $17 | $311 − $333 − $83 + $122 **[D]** |
| Net borrowing at `L` | $9.41 | 55.37794% × $17 **[D]** |
| Normalized owner cash flow | **$117.41** | $125 + $333 − $311 − $(83) − $122 + $9.41 **[D/J]** |

Sources: [Adient FY2026 Form 10-K, statements pp.57–61 and Notes 9 and 15](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm) and [FY2026 earnings release, pp.10–15](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf), retrieved 24 November 2026.

### Constants and numerical checks

- **`r = 4.91% + 4.41% = 9.32% [S/D]`.** Treasury’s 24 November 2026 nominal ten-year par yield was 4.91%. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 24 November row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), retrieved 24 November 2026. Damodaran’s 1 November 2026 trailing-12-month adjusted-payout U.S. implied ERP was 4.41%. [NYU Stern, Damodaran data update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved 24 November 2026.
- **`g = 2.00% [J]`**, consistent with the Federal Reserve’s 2.0% longer-run PCE projection. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), retrieved 24 November 2026.
- **Shares = 76.300629 million [D/J]**, held constant by policy.
- **Excess assets = $60 [D/J]**.
- **`L = 55.377940% [D]`**.
- Probabilities sum to **1.00 [D]**.
- `g/R = 2.00%/9.32% = 21.4592% [D]`.
- Approximate normalized FY2026 ROIC remains **8.88% [D/J]**, below `r`.
- Every annual balance check was below $0.000001. Because common equity is the balancing residual, this proves arithmetic consistency but is not independent evidence that every forecast account is economically correct.

### Period 1

Management guided FY2027 revenue to $14.8–15.0 billion, adjusted EBITDA to $900–925, interest and cash interest to $180–185, cash taxes to $105–115, and capex to $300–325. Q4 annualized revenue and adjusted EBITDA were approximately $14.920 billion and $916. [Adient FY2026 earnings release, pp.1–3](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf), retrieved 24 November 2026. **[S/D]**

A’s period 1 revenue of $14,930 and adjusted EBITDA of $921 are consistent with both guidance and the Q4 rate. B’s revenue remains within guidance, while EBITDA of $885 is below it because B is the downside branch in which pricing, mix and program losses begin to overwhelm productivity. That is a scenario assumption, not an arithmetic contradiction. **[J]**

### Corrected A schedule — Program renewal

All figures are **D** from the unchanged model drivers after applying R1 and R2.

| P | Revenue | Adjusted EBITDA | Financing | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 14,930.25 | 921.29 | 182.50 | 189.29 | 327.49 | 313.36 | 60.07 | 101.14 | 81.45 | 123.65 | 113.11 |
| 2 | 15,122.29 | 974.35 | 188.80 | 234.90 | 335.90 | 332.05 | (33.87) | 73.15 | 19.62 | 219.09 | 183.33 |
| 3 | 15,403.21 | 1,020.20 | 190.32 | 272.79 | 341.47 | 345.52 | (25.75) | 43.10 | 11.85 | 263.25 | 201.49 |
| 4 | 15,697.18 | 1,038.92 | 191.24 | 285.13 | 344.75 | 343.88 | (3.15) | 33.25 | 16.19 | 272.08 | 190.50 |
| 5 | 16,002.74 | 1,051.60 | 192.49 | 293.19 | 347.59 | 340.02 | (3.27) | 33.40 | 12.50 | 283.12 | 181.33 |
| 6 | 16,317.00 | 1,058.79 | 193.46 | 298.16 | 349.50 | 337.19 | 4.71 | 33.56 | 14.38 | 286.57 | 167.89 |
| 7 | 16,639.71 | 1,059.65 | 194.57 | 298.36 | 351.35 | 339.02 | 4.84 | 33.72 | 14.52 | 286.65 | 153.62 |
| 8 | 16,970.76 | 1,056.24 | 195.70 | 294.51 | 351.90 | 340.05 | 4.97 | 34.09 | 15.07 | 282.37 | 138.43 |
| 9 | 17,310.18 | 1,049.54 | 196.86 | 288.90 | 351.50 | 341.08 | 5.09 | 34.47 | 16.14 | 275.90 | 123.72 |
| 10 | 17,656.38 | 1,046.40 | 198.11 | 282.06 | 353.91 | 342.86 | 5.19 | 34.86 | 16.06 | 269.12 | 110.40 |

### Corrected B schedule — Buyer squeeze

| P | Revenue | Adjusted EBITDA | Financing | NI common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 14,833.62 | 885.49 | 182.50 | 154.12 | 329.04 | 311.31 | 80.34 | 107.40 | 94.15 | 78.26 | 71.58 |
| 2 | 14,350.89 | 746.01 | 189.79 | 13.02 | 339.42 | 246.16 | 61.13 | 101.60 | 38.47 | (17.98) | (15.05) |
| 3 | 13,969.68 | 601.63 | 192.76 | (128.03) | 348.30 | 203.32 | 59.56 | 88.58 | 1.75 | (129.43) | (99.07) |
| 4 | 13,709.55 | 478.04 | 211.59 | (267.98) | 358.94 | 181.94 | 32.80 | 75.83 | (37.86) | (237.48) | (166.27) |
| 5 | 13,593.94 | 426.13 | 220.65 | (307.52) | 347.15 | 188.98 | (31.23) | 64.27 | (69.29) | (251.68) | (161.20) |
| 6 | 13,568.45 | 436.46 | 214.42 | (265.18) | 327.11 | 197.19 | (27.98) | 59.25 | (54.63) | (221.16) | (129.57) |
| 7 | 13,630.87 | 463.34 | 209.51 | (214.11) | 312.55 | 208.50 | (25.33) | 54.31 | (41.57) | (180.62) | (96.80) |
| 8 | 13,780.93 | 502.80 | 205.77 | (157.91) | 300.59 | 224.57 | (23.21) | 49.47 | (27.56) | (135.70) | (66.53) |
| 9 | 14,020.28 | 547.81 | 203.30 | (102.76) | 290.25 | 244.30 | (7.56) | 44.72 | (4.86) | (98.84) | (44.32) |
| 10 | 14,300.68 | 587.24 | 202.86 | (59.05) | 283.26 | 265.29 | (7.01) | 45.02 | 11.09 | (67.99) | (27.89) |

### Corrected terminal calculations and valuation bridge

| Component | A | B |
|---|---:|---:|
| Period-10 operating margin | 3.70% | 1.91% |
| Period-11 NOPAT | 520.30 | 214.73 |
| Reinvestment share `g/R` | 21.4592% | 21.4592% |
| Period-11 net investment | 111.65 | 46.08 |
| Period-11 NI common | 289.74 | (57.17) |
| Period-11 owner cash flow | 239.92 | (77.73) |
| Terminal value at P10 | 3,277.62 | (1,061.90) |
| PV of periods 1–10 | 1,563.84 | (735.11) |
| PV of terminal value | 1,344.50 | (435.60) |
| Excess assets | 60.00 | 60.00 |
| Unfloored equity value | 2,968.34 | (1,110.71) |
| Unfloored value/share | **$38.90** | **$(14.56)** |
| Floored value/share | **$38.90** | **$0.00** |

For both outcomes, terminal investment was independently checked as `(2.00% / 9.32%) × period-11 NOPAT`. Terminal value was independently checked as period-11 owner cash flow divided by `9.32% − 2.00%`.

C is unchanged: gross recovery of $3,908.60 is below $7,190 of operating, financing and NCI claims, producing a period-five residual of $(3,281.40), present value of $(2,101.65), and unfloored value of $(27.54) per share. Even recovering all reported assets other than goodwill and intangibles at book value would leave common below the stated claims before administrative or customer-disruption costs. **[D/J]**

## Evidence register

- **S1 — Adient plc, [Form 10-K for the year ended 30 September 2026](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000122/adnt-20260930.htm), filed 13 November 2026.** Relevant locations: financial statements pp.57–61; debt and financing Note 9 pp.74–76; stock compensation Note 12 pp.82–83; pension Note 14 pp.87–88; restructuring Note 15 pp.88–89; segments Note 17 pp.96–100. Retrieved 24 November 2026.
- **S2 — Adient plc, [“Adient reports fourth quarter and full-year 2026 results; Provides FY2027 outlook”](https://investors.adient.com/~/media/Files/A/Adient-IR/press-release/q4fy2026-earnings-release.pdf), 4 November 2026.** Relevant locations: results pp.1–2; outlook p.3; adjusted-EBITDA and adjusted-interest definitions/reconciliations pp.9–14; FCF bridge pp.14–15. Retrieved 24 November 2026.
- **S3 — U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).** Relevant location: 24 November 2026 row, ten-year column. Retrieved 24 November 2026.
- **S4 — Aswath Damodaran, NYU Stern, [Data Update and Implied Equity Risk Premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).** Relevant location: 1 November 2026 implied ERP, trailing 12 months with adjusted payout. Retrieved 24 November 2026.
- **S5 — European Commission, DG Competition, [Case M.10738 — Lear/IG Bauerhin](https://ec.europa.eu/competition/mergers/cases1/202329/M_10738_9302304_1005_3.pdf), decision C(2023) 2863 final, 24 April 2023.** Relevant locations: JIT requirements recitals 33–39 pp.7–9; contract and switching evidence recitals 88–92 pp.22–23. Retrieved 24 November 2026.
- **S6 — Lear Corporation, [Form 10-Q for quarter ended 3 October 2026](https://www.sec.gov/Archives/edgar/data/842162/000084216226000092/lear-20261003.htm).** Relevant location: Seating results, MD&A p.44. Retrieved 24 November 2026.
- **S7 — Magna International, [Third Quarter Report 2026](https://www.magna.com/docs/default-source/financial-disclosures/2026/q3/magna_q3-2026-report.pdf?Status=Master).** Relevant locations: Seating Systems pp.13–14. Retrieved 24 November 2026.
- **S8 — Federal Reserve, [September 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm).** Relevant location: Table 1, longer-run PCE inflation. Retrieved 24 November 2026.
- **S9 — Adient plc, [Form 8-K dated 16 November 2026](https://www.sec.gov/Archives/edgar/data/1670541/000167054126000145/adnt-20261116.htm), filed 20 November 2026.** Relevant location: Item 5.02, CFO transition. Retrieved 24 November 2026.

## Required tables

| Findings: ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Adjusted EBITDA excludes SBC, but the model calculated forecast SBC without deducting it from earnings; Adient FY2026 release pp.9–10 (S2). | **Confirmed; applied** | **−$2.60** |
| R2 | Assumption | The model added a positive 0.10%-of-revenue net financing charge after using management’s cash-interest midpoint, despite no supporting forecast and historical bank fees being offset by interest income; release p.3 and 10-K Note 9 p.76 (S1–S2). | **Confirmed; applied** | **+$1.24** |
| R3 | Calculation error | FY2026 restructuring-reserve cash utilization was $83, but total restructuring cash was $105; 10-K Note 15 p.89 and release FCF bridge pp.14–15 (S1–S2). | **Partly confirmed; applied to trailing baseline** | $0.00 |
| R4 | Assumption | B and C were challenged as overlapping, but C requires failed refinancing and a change of claims, while B remains a going concern; 10-K Note 9 pp.75–76 (S1). | Rejected | $0.00 |
| R5 | Assumption | JIT incumbency was challenged as a structural moat, but new programs are competitively tendered and switching occurs at program expiry; EC decision pp.7–9 and 22–23 (S5). | Rejected | $0.00 |
| R6 | Assumption | Corrected period-10 margins were challenged as unsupported, but A is bracketed by Lear and Magna and B is consistent with persistent transition pressure; Lear p.44 and Magna pp.13–14 (S6–S7). | Rejected | $0.00 |
| R7 | Assumption | A separate pension cash deduction was challenged, but public evidence does not provide the contribution, service-cost and financing roll-forward needed to avoid double counting; 10-K Note 14 pp.87–88 (S1). | Rejected; limitation retained | $0.00 |
| R8 | Assumption | The $60 excess-cash amount was challenged, but the filing supports $860 pro-forma cash and provides no contradictory minimum-cash or trapped-cash figure; 10-K p.59 and Note 9 (S1). | Rejected; limitation retained | $0.00 |

| Workings: Outcome | Modeled value | Independent recomputed value |
|---|---:|---:|
| A — Program renewal | $41.17 | $41.17 |
| B — Buyer squeeze | $0.00 *(unfloored $(12.04))* | $0.00 *(unfloored $(12.04))* |
| C — Financial restructuring | $0.00 *(unfloored $(27.54))* | $0.00 *(unfloored $(27.54))* |
| **Probability weighted** | **$24.70** | **$24.70** |

| Sensitivities: ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | **$44.11** | **$34.78** | **$33.80** | **$44.81** |
| B | $0.00 *(unfloored $(16.87))* | $0.00 *(unfloored $(12.81))* | $0.00 *(unfloored $(16.32))* | $0.00 *(unfloored $(25.11))* |
| C | $0.00 *(unfloored $(28.84))* | $0.00 *(unfloored $(26.32))* | Not applicable | Not applicable |

| Outcome table: ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Program renewal | 0.60 | **$38.90** |
| B | Buyer squeeze | 0.35 | **$0.00** |
| C | Financial restructuring | 0.05 | **$0.00** |
|  | **Probability-weighted fair value** | **1.00** | **$23.34** |

| Change log: Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.60 → 0.60 | $41.17 → $36.84 **(−$4.33)** |
| R1 | B | 0.35 → 0.35 | $0.00 → $0.00 *(unfloored $(12.04) → $(16.79))* |
| R1 | C | 0.05 → 0.05 | $0.00 → $0.00 |
| R2 | A | 0.60 → 0.60 | $36.84 → $38.90 **(+$2.07)** |
| R2 | B | 0.35 → 0.35 | $0.00 → $0.00 *(unfloored $(16.79) → $(14.56))* |
| R2 | C | 0.05 → 0.05 | $0.00 → $0.00 |