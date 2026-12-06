# Eli Lilly and Company — refute stage

**Conclusion:** Three calculation errors were reproduced and corrected. The probability-weighted value changes from an unrounded **$689.66498 to $689.61571 per share [D]**, reported as **$689.62**. No outcome, probability, operating assumption, or moat classification changes because the challenges to them were not established by the evidence.

The valuation date remains **November 26, 2026**, confirmed from the shell. Figures are USD millions except per-share amounts and ratios. **[S]** means sourced, **[D]** derived, and **[J]** judgment. The independent calculation is [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/LLY/LLY-20261127T021726Z-084f/workings/04-refute-recompute.ps1); it uses decimal arithmetic, begins with a successful `2 + 3 = 5` check, and builds discount factors by repeated multiplication.

## Sources

All were retrieved November 26, 2026.

- **S1 — U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).** Exact location: November 25, 2026 row, 10-year nominal par-yield column, **4.85%**.
- **S2 — Aswath Damodaran/NYU Stern, [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).** Exact location: “Equity Risk Premiums,” November 1, 2026 estimate, trailing 12 months with adjusted payout, **4.41%**.
- **S3 — SEC/Eli Lilly, [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), accession 0000059478-26-000108.** Exact locations: consolidated balance sheets, p. 6; cash flows, p. 8; Note 1 rounding convention; Note 2 product-area revenue, pp. 9–11; Note 8 investments and debt, pp. 15–17; Note 9 litigation, pp. 18–20; Note 11 segment information; MD&A revenue, costs, liquidity and incretin sections.
- **S4 — SEC/Eli Lilly, [Q3 2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/59478/000005947826000104/q326lillysalesandearningsp.htm).** Exact locations: third-quarter highlights and expense discussion, pp. 1–3; 2026 guidance table, pp. 6–7; diluted shares and reported statements, p. 9.
- **S5 — SEC/Eli Lilly, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm), accession 0000059478-26-000013.** Exact locations: Item 1 patent-expiry table, pp. 12–14; manufacturing and supply discussion; Item 1A concentration, pricing, manufacturing and portfolio risks; consolidated statements; Notes 10–12, 15 and 17.
- **S6 — SEC/Novo Nordisk, [Q3 2026 Form 6-K financial report](https://www.sec.gov/Archives/edgar/data/353278/000162828026069805/caq32026.htm).** Exact locations: pp. 2–3 commercial, pipeline and impairment highlights; U.S. commercial and pricing discussion.
- **S7 — SEC/Amgen, [Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/318154/000031815426000153/amgn-20260930earningsrelea.htm).** Exact location: pp. 6–7, MariTide design and Phase 3 program, including monthly-to-quarterly dosing and switching studies.
- **S8 — FDA, [GLP-1/NAION Drug Safety Communication](https://www.fda.gov/drugs/drug-safety-communications/fda-requires-safety-labeling-changes-glucagon-peptide-1-receptor-agonists-glp-1-ras-due-potential), November 9, 2026, and [Zepbound prescribing information](https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/217806Orig1s041correctedlbl.pdf), revised August 2026.** Exact locations: communication sections “What Safety Concern” and “What is FDA Doing”; label boxed warning and §§5–6.
- **S9 — Novo Nordisk, [Annual Report 2025](https://www.novonordisk.com/content/dam/nncorp/global/en/investors/irmaterial/annual_report/2026/novo-nordisk-annual-report-2025.pdf.html).** Exact location: p. 117, ROIC definition and reconciliation, including 2025 ROIC of **39.3%**.
- **S10 — SEC, [Eli Lilly EDGAR entity page](https://www.sec.gov/edgar/browse/?CIK=59478).** Exact location: “Latest Filings,” showing the October 29, 2026 10-Q and earnings 8-K as the latest financial filings through the valuation date.

## Findings

### R1 — short-term investments were counted twice

The September balance sheet reports **$91 million [S]** of other current assets. Note 8 separately identifies **$74 million [S]** of short-term investments, but there is no separate short-term-investment line on the balance sheet. Because the current-asset total reconciles exactly, the $74 million is necessarily contained in other current assets. (S3, balance sheet and Note 8.)

The model:

- included all $91 million in operating working capital; and
- separately included the $74 million among liquid non-operating assets.

Correct operating other current assets are therefore **$17 million [D]**, and opening operating NWC is:

`22,089 + 3,142 + 18,194 + 16,862 + 17 - 5,793 - 2,292 - 24,170 - 12,224 = 15,825 [D]`

rather than **15,899**.

Opening invested capital does not change because the $74 million was already deducted as an excess asset. Opening long-term net operating assets increase by $74 million so the operating balance sheet remains balanced. Period-one working-capital investment rises by $74 million; borrowing rises by `L × 74 = 42.1316`; and period-one owner cash flow falls by `(1-L) × 74 = 31.8684`, followed by slightly higher interest.

In W7 the same correction moves $74 million from the 10%-recovery “prepaids and other current” category to the 50%-recovery investments category. Gross recovery rises **$29.6 million [D]**, from $51,435.8 million to $51,465.4 million, but unfloored common recovery remains negative at **$(63,739.2) million**, so floored value stays zero.

Applied weighted effect: **−$0.0557 per share**, reported as **−$0.06**.

### R2 — the product-area allocation did not reconcile to consolidated revenue

Nine-month product-area amounts were:

`53,877 + 7,437 + 4,055 + 1,254 + 546 = 67,169 [D]`

versus filed consolidated revenue of **$67,170 million [S]**. Lilly expressly states that its tables may not add because of rounding. (S3, Note 1 and Note 2.)

The model divided the $67,169 million of product-area amounts by $67,170 million, allocating only `67,169 / 67,170` of guidance. I assigned the **$1 million rounding residual [J]** to “Other” so the allocation reconciles to consolidated revenue without changing any major therapeutic-area figure. This adds approximately $1.4 million to period-one revenue and small subsequent amounts as the residual follows the Other growth path.

Applied weighted effect: **+$0.0065 per share**, reported as **+$0.01**.

### R3 — W1’s rate sensitivity incorrectly changed `R`

The instruction is to revalue at `r` plus or minus 100 basis points. W1’s `R` is a separately benchmarked **18% [J]** return supported by an outcome-dependent post-period-10 moat. The model instead changed W1’s `R` to 17% and 19% with `r`, preserving the spread.

That is inconsistent with treating 18% as the independently selected benchmark. W1’s corrected rate sensitivities hold `R=18%`. W2–W6 continue to set `R` equal to the changed `r` because those outcomes have no terminal moat.

This has **no effect on base or probability-weighted value**, but changes W1’s corrected sensitivities from $1,147.02/$822.44 after R1–R2 to **$1,150.55/$820.54**.

### Outcomes and probabilities

No outcome or probability change is supported.

- W1 and W2 are not simply optimistic and pessimistic versions of one cause. W1 assumes portfolio renewal and strategic position remain economically useful; W2 assumes concentrated buyers capture the surplus and defeat the access moat even while treatment volume grows. Lilly’s nine-month decomposition—**volume +59%, price −14% [S]**—supports both mechanisms. (S3, MD&A revenue table.)
- W3 has a distinct clinical/convenience cause. Novo reported oral uptake, CagriSema results and zenagamtide development, while Amgen has Phase 3 monthly-to-quarterly MariTide studies. These establish competitive mechanisms but not eventual superiority. (S6–S7.)
- W4 is the legal-moat failure. Lilly’s U.S. tirzepatide compound patent is estimated to expire in 2036, but multiple ANDAs and Delaware patent cases began in 2026. No adverse ruling establishes early entry. (S3, Note 9; S5, patent table.)
- W5 is failure of manufacturing cost and availability rather than ordinary quarterly supply variation. Lilly says adding or shifting pharmaceutical capacity takes substantial capital, regulatory approval and long lead times, and acknowledges both shortage and overcapacity risks. Novo’s DKK 4.1 billion manufacturing-network impairment shows the mechanism is real. (S5, manufacturing and risk sections; S6, pp. 2–3.)
- W6 requires a restriction materially worse than current labeling. FDA required a class-wide NAION warning, but described the event as rare and did not withdraw the products. (S8.)
- W7 is correctly separate under the stage rule that default or restructuring is its own outcome. Lilly reported $49.5 billion of debt but also $10.1 billion of unused committed facilities and no present liquidity warning. (S3, liquidity section.)

Acquisition underperformance and non-safety litigation were tested as possible missing outcomes. Lilly spent $18.2 billion on business development in nine months and reports litigation whose ultimate cost is often not estimable. Those risks are material conditions, but the evidence does not establish a distinct, mutually exclusive causal path: acquisition productivity already affects W1, W3, W5 and W7, while litigation can affect cash flow inside any outcome. (S3, cash flows, Note 9 and liquidity section.)

The valuation and retrieval dates are the same. Consequently, no event can yet exist after the valuation date. The latest SEC financial filings remain the October 29 Q3 filings. (S10.)

### Moats and terminal return

The original moat classification holds.

- **Legal protection** is real but time-boxed. It is not used to justify W1’s return after period 10, when the disclosed U.S. tirzepatide compound patent reaches its estimated expiry. W4 explicitly models its premature failure. (S3; S5.)
- **Manufacturing scale**, **incretin know-how**, and the **multi-format portfolio/access position** have barriers in place today—qualified processes, long regulatory lead times, accumulated clinical and manufacturing knowledge, and existing oral/injectable approvals—but are replicable or defeasible by well-funded rivals, quality failures, payer exclusion, or superior products. Outcome-dependent remains the appropriate durability class. (S5–S7.)
- Customer captivity remains unestablished. Current price declines and the role of formularies argue against adding it. (S3.)
- Cardiometabolic revenue was **$53,877 million, or 80.2% of nine-month revenue [S/D]**, and Mounjaro, Zepbound and Foundayo alone represented 66% of total revenue. The W1 terminal moat therefore sits in a segment large enough to carry consolidated economics. (S3, Note 2 and incretin section.)
- W1’s **18% `R` [J]** is below Lilly’s derived current ROIC and Novo’s reported 39.3% 2025 ROIC. Current total-company ROIC is not proof of an 18% incremental terminal return, especially after patent maturation. It is only a benchmark. That limitation creates uncertainty already captured in W1’s probability and sensitivity; it does not prove the assumption wrong. (S9.)

W2–W6 correctly receive no terminal moat and use `R=r`.

### Economics and numerical checks

The independently reconstructed trailing baseline equals the research stage:

| Line | Recomputed TTM |
|---|---:|
| Revenue | 86,462 |
| Operating income | 34,876 |
| Net income | 27,580 |
| D&A | 2,174 |
| Capex | 10,984 |
| Working-capital investment | 5,573 |
| SBC | 698 |
| Other reinvestment | 18,776 |

These are FY2025 plus nine months 2026 less nine months 2025 [D from S3 and S5]. Normalized core operating income remains **$44,315 million [D]**, adding back acquired IPR&D and special charges while deducting the related cash acquisitions and IPR&D purchases as other reinvestment. SBC remains in operating expense and is not added back.

The discount rate is correctly:

`r = 0.0485 + 0.0441 = 0.0926 [D]`

The probability sum is exactly **1.00 [D]**. (S1–S2.)

Period one is supportable. Annualizing Q3’s $24,397 million would give $97,588 million, but Q3 included approximately $900 million of milestone and rebate-estimate benefits. Management’s full-year guidance remained $91–$92 billion, so using its $91.5 billion midpoint rather than an unadjusted quarterly annualization is not an error. (S4, highlights and guidance.)

The following schedule is the corrected independent calculation:

| ID | P1 revenue | P1 owner CF | P11 NOPAT | P11 net investment | PV periods 1–10 | PV terminal | Unfloored equity | Value/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| W1 | 105,849.8 | 32,881.8 | 86,865.4 | 14,477.6 | 357,337.2 | 500,103.2 | 857,440.4 | $959.11 |
| W2 | 101,408.4 | 30,162.7 | 42,673.6 | 11,521.0 | 221,381.9 | 204,899.7 | 426,281.6 | $476.83 |
| W3 | 100,081.3 | 29,849.0 | 28,958.3 | 7,818.1 | 142,866.5 | 130,215.8 | 273,082.2 | $305.46 |
| W4 | 101,408.4 | 30,622.3 | 24,312.6 | 6,563.9 | 129,683.3 | 106,778.4 | 236,461.7 | $264.50 |
| W5 | 98,754.2 | 24,069.8 | 33,972.9 | 9,171.9 | 132,598.7 | 153,494.9 | 286,093.5 | $320.02 |
| W6 | 93,445.8 | 23,143.3 | 19,681.8 | 4,250.9 | 73,650.4 | 82,147.1 | 155,797.5 | $174.27 |

For every going concern:

- owner cash flow equals normalized net income plus D&A less capex, working-capital investment and other reinvestment plus permitted borrowing;
- each balance-sheet check equals zero in every period;
- terminal net investment independently equals `(g/R) × period-11 NOPAT` exactly;
- period-10 growth is 3.53% in W1, 2.59% in W2, 2.63% in W3, 2.65% in W4, 2.62% in W5 and 2.69% in W6, each within one percentage point of its terminal `g`;
- period-10 capex, D&A and NWC ratios are at the model’s stated sustainable levels; and
- period-5 is the last pre-fade/shock year in the schedules, so the ratio-held sensitivity uses the correct year.

The margin paths remain judgments because Lilly does not disclose product contribution margins. Nevertheless, they tie to explicit cost lines, start from a TTM normalized margin of 51.25%, and are consistent with Q3 gross margin of 83.9%, R&D at 17% of revenue, and management’s 52.0–52.5% 2026 performance-margin guidance. (S3–S4.)

Forecast borrowing is a required policy convention rather than evidence that lenders will provide every modeled dollar. The most demanding path, W1, ends period 10 with $119.7 billion of modeled debt. Current facilities support near-term liquidity, not that long-run amount. The corrected no-new-borrowing sensitivity shows the consequence without changing the base convention.

The zero excess-asset addition remains a conservative judgment. The model calculated $2,826.9 million of otherwise excess liquid assets but reserved all of it against Merida’s undisclosed upfront payment and subsequent cash movements. Lilly disclosed aggregate Merida consideration of up to $2.9 billion, including contingent payments, but neither the upfront amount nor post-September cash balance is public. The evidence cannot prove either a positive excess asset or that the zero balance is wrong. (S3, liquidity section.)

W7 recovery percentages also remain unsupported judgments because no Lilly restructuring exists. Apart from correcting the $74 million classification, the evidence supplies no better recovery schedule.

## Corrections

The corrections were applied sequentially:

1. **R1:** remove $74 million of short-term investments from operating NWC and reclassify it in W7.
2. **R2:** reconcile the $1 million product-area rounding residual to consolidated revenue.
3. **R3:** hold W1 terminal `R` at 18% in its rate sensitivities.

R1 reduces exact weighted value by **$0.055744**, R2 increases it by **$0.006475**, and R3 affects sensitivities only. The net exact change is **−$0.049269 per share**. Because the prior and corrected endpoints are separately rounded, the displayed weighted value moves from $689.66 to $689.62.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The model included all $91m of other current assets in operating NWC while Note 8 identifies $74m of short-term investments already treated as non-operating; S3 balance sheet and Note 8. | Confirmed, applied | −$0.06/share |
| R2 | Calculation error | Filed product-area amounts sum to $67,169m versus $67,170m consolidated, but the model left the rounding residual unallocated; S3 Note 1 and Note 2. | Confirmed, applied | +$0.01/share |
| R3 | Calculation error | W1’s rate sensitivity moved independently benchmarked `R` with `r` even though the sensitivity changes `r`; model specification and S9 benchmark. | Confirmed, applied | $0.00 base; sensitivities only |
| R4 | Assumption | Acquisition failure and general litigation were tested as omitted outcomes, but S3 supports treating them as conditions within existing paths rather than distinct mutually exclusive causes. | Rejected | $0.00 |
| R5 | Assumption | W1’s terminal moat was challenged as too small or expired, but cardiometabolic is 80.2% of revenue and W1 relies on outcome-dependent scale, know-how and portfolio barriers rather than the expiring legal moat; S3, S5–S7. | Rejected | $0.00 |
| R6 | Assumption | Period one was challenged for not annualizing Q3, but Q3 included about $900m of special revenue benefits and management retained $91–$92bn guidance; S4 highlights and guidance. | Rejected | $0.00 |
| R7 | Assumption | Margin and reinvestment paths were challenged as internally inconsistent, but cost lines reconcile, terminal growth is near `g`, terminal reinvestment follows `g/R × NOPAT`, and all balance sheets balance; S3–S5 and independent calculation. | Rejected | $0.00 |
| R8 | Assumption | Adding $2,826.9m of gross excess liquidity was tested, but Merida’s upfront payment and post-quarter cash movements are undisclosed; S3 liquidity and subsequent-events disclosures. | Rejected | $0.00 |
| R9 | Assumption | W7 recovery haircuts were tested, but no company-specific restructuring evidence establishes different recoveries; only the R1 asset classification can be proved. | Rejected | $0.00 |
| R10 | Assumption | Period 5 was challenged as the wrong pre-fade year, but each modeled fade or recovery begins in period 6 and the sensitivity correctly holds period-5 margin, capex, D&A and NWC ratios. | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| W1 | $959.15 | $959.11 |
| W2 | $476.88 | $476.83 |
| W3 | $305.51 | $305.46 |
| W4 | $264.55 | $264.50 |
| W5 | $320.07 | $320.02 |
| W6 | $174.33 | $174.27 |
| W7 | $0.00 | $0.00 |
| **Probability-weighted** | **$689.66** | **$689.62** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| W1 | $1,150.55 | $820.54 | $873.88 | $1,009.06 |
| W2 | $548.76 | $421.78 | $416.53 | $541.97 |
| W3 | $350.27 | $271.22 | $262.75 | $275.43 |
| W4 | $301.31 | $236.32 | $228.34 | $238.11 |
| W5 | $372.04 | $280.43 | $271.78 | $277.83 |
| W6 | $201.05 | $153.65 | $156.08 | $127.84 |
| W7 | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Platform compounds | 0.55 | $959.11 |
| W2 | Regulated volume | 0.20 | $476.83 |
| W3 | Competitive turnover | 0.10 | $305.46 |
| W4 | Patent breach | 0.05 | $264.50 |
| W5 | Capacity misfire | 0.05 | $320.02 |
| W6 | Safety restriction | 0.04 | $174.27 |
| W7 | Financial restructuring | 0.01 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$689.62** |

## Change log

R1–R3 are shown in application order; consequently R3’s “before” sensitivity already includes R1 and R2.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | W1 | 0.55 → 0.55 | $959.15 → $959.10 |
| R1 | W2 | 0.20 → 0.20 | $476.88 → $476.82 |
| R1 | W3 | 0.10 → 0.10 | $305.51 → $305.46 |
| R1 | W4 | 0.05 → 0.05 | $264.55 → $264.49 |
| R1 | W5 | 0.05 → 0.05 | $320.07 → $320.01 |
| R1 | W6 | 0.04 → 0.04 | $174.33 → $174.27 |
| R1 | W7 | 0.01 → 0.01 | $0.00 → $0.00; unfloored recovery $(63,768.80) → $(63,739.20) |
| R2 | W1 | 0.55 → 0.55 | $959.10 → $959.11 |
| R2 | W2 | 0.20 → 0.20 | $476.82 → $476.83 |
| R2 | W3 | 0.10 → 0.10 | $305.46 → $305.46 |
| R2 | W4 | 0.05 → 0.05 | $264.49 → $264.50 |
| R2 | W5 | 0.05 → 0.05 | $320.01 → $320.02 |
| R2 | W6 | 0.04 → 0.04 | $174.27 → $174.27 |
| R3 | W1 | 0.55 → 0.55 | Base $959.11 → $959.11; `r−100 bp` $1,147.02 → $1,150.55; `r+100 bp` $822.44 → $820.54 |