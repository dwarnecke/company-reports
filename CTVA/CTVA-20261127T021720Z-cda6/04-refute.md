# CTVA — Refute

**Valuation date:** November 26, 2026, read from the shell at 21:11 CST.  
**Units:** U.S. dollars; monetary schedules are USD millions except per-share amounts.  
**Classification:** S = sourced, D = derived, J = judgment.

## Conclusion

The original model’s valuation arithmetic reproduces, but three errors in the stated inputs and forecast transition require correction:

- Sustainable reinvestment was not faded into the explicit forecast, creating a sharp P10-to-P11 discontinuity and amortization without a remaining intangible-asset base.
- A $76 million nonoperating litigation-indemnification receivable was included in operating working capital even though it was also used to reduce the litigation deduction.
- The debt share used gross capitalization rather than the model’s own definition of invested capital net of cash.

The corrections reduce the probability-weighted value from **$13.38 to $12.88 per share D**, a net change of **$(0.50) per share**. Outcome definitions and probabilities remain unchanged.

## Evidence record

All sources were retrieved November 26, 2026.

- **S1 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates”:** November 25, 2026 row, 10-year column, 4.85%. [Treasury yield table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)
- **S2 — Aswath Damodaran, NYU Stern, “Equity Risk Premiums”:** homepage ERP banner, November 1, 2026 trailing-12-month adjusted-payout premium, 4.41%. [Damodaran ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)
- **S3 — U.S. SEC/Corteva, “New Corteva Unaudited Pro Forma Combined Financial Statements,” Exhibit 99.3 to the November 12, 2026 Form 8-K:** page 3 balance sheet; Note 2(b) on page 9; Notes 2(g) and 3(m) on pages 10–11. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000031/newcorteva-q32026proformaf.htm)
- **S4 — U.S. SEC/Corteva, “New Corteva Unaudited Interim Combined Financial Statements,” Exhibit 99.1 filed November 12, 2026:** pages 3, 5 and 6 statements; Note 8 on page 15; Note 12, particularly indemnification assets on pages 21–23, current litigation on page 23 and environmental balances on page 29. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000037/newcorteva-q326_25carvexou.htm)
- **S5 — U.S. SEC/Corteva, “New Corteva Combined Financial Statements,” Exhibit 99.1 filed October 1, 2026:** statements of operations and cash flows on pages 5 and 8. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000028/newcorteva-fy23xfy25carvex.htm)
- **S6 — U.S. SEC/Corteva, “Corteva Reports Third-Quarter 2026 Results; Updates FY 2026 Outlook,” Exhibit 99.1:** pages 1–2 for nine-month results, regional performance and guidance; company-hosted corrected earnings transcript, pages 3, 14 and 16–17, for approximately $2 billion Q4 revenue and $1.5 billion year-end cash commentary. [SEC earnings release](https://www.sec.gov/Archives/edgar/data/30554/000175567226000031/a3q_2026xearningsxnewsxr.htm), [company-hosted transcript](https://investors.corteva.com/static-files/bcc3844c-597f-40a0-836f-b915a3b1dbd3)
- **S7 — U.S. SEC, Corteva Form 10-Q for September 30, 2026:** balance sheet common-share line and Note 7, page 17, for issued and potentially dilutive shares. [SEC filing](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000035/ctva-20260930.htm)
- **S8 — Corteva, “Investor Day 2026,” September 15, 2026:** pages 21–23 on discovery platforms and pages 44–50 on manufacturing and commercial scale; pipeline values remain management estimates. [Investor presentation](https://investors.corteva.com/static-files/08b09a88-af5b-4c5e-9c0a-0b77dd6f45d1)
- **S9 — U.S. SEC, Corteva 2025 Form 10-K:** Item 1, pages 5–10, for competition, registrations, intellectual property, raw materials and Crop Protection operations. [SEC filing](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000004/ctva-20251231.htm)
- **S10 — Aswath Damodaran, NYU Stern, “Margin/ROIC by Sector (US)”:** January 2026 data, Chemical (Specialty) row: 10.76% after-tax operating margin and 11.89% return on capital. [Industry data](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html)
- **S11 — U.S. Federal Trade Commission, “Syngenta and Corteva, FTC v.”:** Corteva settlement and November 13, 2026 entry of the stipulated order, including its ten-year restrictions. [FTC case record](https://www.ftc.gov/legal-library/browse/cases-proceedings/191-0031-syngenta-corteva-ftc-v)
- **S12 — Corteva Investor Relations and SEC filing indexes:** the latest company release was November 11 and the latest material company filings used here were November 12; the FTC record was updated November 17. [Corteva releases](https://investors.corteva.com/news-events/news-releases), [November 12 SEC filing index](https://www.sec.gov/Archives/edgar/data/1755672/000175567226000031/0001755672-26-000031-index.htm)

## Findings

### R1 — Explicit reinvestment fade

The terminal formula itself was correct, but the explicit forecast did not approach it.

| ID | P10 net investment in model | Required P10 net investment | Missing P10 investment | Original P10 intangibles |
|---|---:|---:|---:|---:|
| A | $85.7 D | $332.1 D | $246.4 D | $0.0 D |
| B | $(26.3) D | $185.1 D | $211.4 D | $0.0 D |
| C | $(96.8) D | $67.2 D | $164.0 D | $0.0 D |
| D | $(1.3) D | $185.1 D | $186.4 D | $0.0 D |

Required P10 net investment is `(g/R) × P10 NOPAT D`. P10 growth already equals terminal growth, so P10 investment should be near its sustainable level. Instead, it abruptly rises in P11 to $342.1 million in A, $189.7 million in B and D, and $68.2 million in C.

The operating balance sheets independently confirm the problem: all four outcomes reach zero intangible assets by P10, while the income and cash-flow schedules continue to record amortization. This is a reproduced formula/fade error rather than uncertainty about future performance.

### R2 — Litigation-indemnification receivable

The pro forma balance sheet reports $4,106 million of accounts and notes receivable. Its adjustments are specifically identified as removal of $169 million of Vylor customer-financing receivables, an $18 million tax receivable increase, and a $65 million Vylor commercial-agreement reduction. None removes the litigation-indemnification receivable. [S3]

The interim filing says both that indemnification receivables are included in accounts and notes receivable and that a **$76 million current indemnification asset** related to the **$261 million current litigation accrual** was recorded there. [S4]

The model used the $76 million twice:

1. It included the receivable in opening operating working capital.
2. It also reduced the nonoperating litigation deduction from $261 million to $185 million.

Opening operating working capital therefore changes from:

`$4,106 AR + $2,661 inventory − $2,514 AP − $67 deferred revenue = $4,186 million D`

to:

`($4,106 − $76) + $2,661 − $2,514 − $67 = $4,110 million D`

The filing discloses other current and noncurrent indemnification assets, but it does not map every asset to the environmental, litigation and other liabilities used by the model. Only the explicitly identified $76 million can be corrected without inventing an allocation.

### R3 — Debt share

The model states invested capital of:

`$11,881 common equity + $239 NCI + $1,004 debt − $1,798 cash − $1 securities = $11,325 million D`

but used:

`L = $1,004 / ($1,004 + $11,881 + $239) = 7.6501% D`

That denominator is gross capitalization, not the stated invested capital. Under the model-stage policy, the corrected debt share is:

`L = $1,004 / $11,325 = 8.8653% D`

The correction modestly increases equity cash flow because lenders fund a larger share of positive net investment.

### Checks that did not produce a correction

**Baseline.** The independent TTM reconstruction is:

| Line | Recomputed TTM | Calculation |
|---|---:|---|
| Revenue | $7,530m D | $7,592m FY2025 pro forma + $5,357m 9M2026 − $5,419m 9M2025 |
| Operating income | $791m D | $743m + $547m − $499m |
| Income attributable to common | $288m D | $523m + $105m − $340m |
| D&A | $425m D | $422m + $314m − $311m |
| Capex | $236m D | $245m + $146m − $155m |
| Working-capital investment | $(46)m D | $219m FY2025 + $179m 9M2026 − $444m 9M2025 |

The source inputs agree with the Article 11, audited carve-out and interim statements. [S3][S4][S5]

**Discount rate and probabilities.** The latest available nominal Treasury yield before the valuation date is 4.85% on November 25, and the latest monthly trailing-12-month adjusted-payout ERP is 4.41% on November 1. Thus `r = 0.0485 + 0.0441 = 0.0926 D`, with no intermediate rounding. [S1][S2] Probabilities total exactly 1.00.

**Owner cash flow, discounting and terminal values.** Before correcting R1–R3, independent decimal arithmetic reproduces the modeled outcome values to four decimals. Discount factors were built through repeated division, after first confirming that repeated decimal multiplication gives `1.10 × 1.10 = 1.21`. SBC remains an expense, interest is charged on opening debt, and SBC is not added back. The distress waterfall also reproduces: $7,523.6 million recoverable assets less $8,208.0 million claims gives $(684.4) million to common, or $(1.0222) per share unfloored and zero after the required floor.

**Period 1.** The model’s $7,357 million FY2026 bridge equals $5,357 million reported nine-month revenue plus management’s approximately $2 billion Q4 indication. Corrected P1 revenue remains $7,677.3 million in A, $7,473.2 million in B and D, and $7,164.6 million in C. Those are outcome assumptions for a period ending November 26, 2027, not attempts to reproduce FY2026 guidance. The latest run rate supports both the downside from Brazil and mature-product pricing and the upside from differentiated products; it does not prove any P1 path wrong. [S6]

**Outcomes and probabilities.** A and B are not merely high and low numerical versions of one cause: A requires the discovery/formulation moat to produce compounding economics, while B assumes that innovation only replaces attrition and structural scale remains. The stage rules expressly require separate outcomes when a moat holds in one future and fails in another. C assumes scale and commercial barriers fail; D has the independent cause of legacy legal and remediation cash transfers; E is the required distress tail. D uses B-like operations as its conditional middle case, but the evidence does not supply a better conditional operating distribution or contradict its 0.08 probability. No probability rationale is missing or contradicted strongly enough to change the set.

**Moats and terminal return.** The FTC order is ten years long and directly weakens post-patent channel captivity, but the model does not use that channel mechanism as a terminal moat. Patents and the Vylor arrangements are also excluded from terminal moats. [S11] A relies on successful discovery/formulation know-how plus scale; B and D rely only on registration, sourcing and manufacturing scale across the company’s single operating segment. [S8][S9] The 11.89% benchmark is an industry average return on existing capital, not proven CTVA marginal economics, but it is an allowed benchmark and is only 2.63 percentage points above `r`. [S10] The evidence makes the assumption uncertain, not demonstrably wrong, so no `R` correction is justified.

**Margins, tax and reinvestment.** Historical results and the latest quarter support the model’s identified drivers—mature-product price pressure, Brazil inventory, differentiated-product growth, productivity and standalone costs—but cannot select among the outcome-specific margin paths. The 25% tax rate remains a reasonable normalized judgment against the 21% U.S. statutory rate and FY2025’s 24.7% effective rate. Cash timing, the $500 million operating-cash minimum, and D’s additional $1.2 billion legal burden remain clearly disclosed judgments; the filings do not establish contrary figures. [S4][S5][S6]

**Balance sheets.** All stated lines add and every year balances after correction, with a maximum arithmetic residual of zero. Because common equity is a balancing residual, this demonstrates internal addition rather than independently validating equity. The unidentified portions of current and noncurrent indemnification assets remain a classification limitation.

**Later evidence.** The November 13 FTC order was already incorporated by the weigh stage. The official company release and filing pages show no subsequent company result before the November 26 valuation date, and there can be no evidence after a valuation date that is also today. [S11][S12]

## Corrections

R1 is corrected by preserving every revenue, margin, tax, capex, D&A and working-capital driver, then adding other reinvestment from P6 through P10 at 20%, 40%, 60%, 80% and 100% of the P10 shortfall J. This is a transparent fade judgment; the aggregate P10 requirement is derived, but its precise timing is not disclosed. Corrected P10 intangible balances become $729.7 million in A, $304.2 million in B, $127.0 million in C and $229.2 million in D.

R2 removes $76 million from opening operating NWC. The net litigation deduction and excess assets remain unchanged, because the asset still properly offsets the related nonoperating liability once.

R3 substitutes `L = 8.8653%` for 7.6501%. All other model conventions remain unchanged, including 669.504 million diluted shares D, $(44.6) million excess assets D, constant shares, refinancing of existing debt, owners funding residual shortfalls, and the outcome probabilities.

Corrected P1 owner cash flows are:

| ID | Revenue | Net income to common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash flow |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A | $7,677.3 | $607.0 | $422.3 | $291.7 | $(271.3) | $151.8 | $(22.2) | $834.9 |
| B | 7,473.2 | 505.3 | 411.0 | 246.6 | (224.0) | 112.4 | (24.5) | 756.8 |
| C | 7,164.6 | 294.1 | 415.5 | 200.6 | 45.5 | 96.5 | (6.5) | 360.6 |
| D | 7,473.2 | 505.3 | 411.0 | 246.6 | (224.0) | 187.4 | (17.8) | 688.5 |

The corrected terminal and valuation bridge is:

| ID | P11 NOPAT | P11 net investment | P11 owner cash flow | Terminal value | PV explicit periods | PV terminal | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | $1,355.8 | $342.1 | $984.5 | $15,727.0 | $5,473.0 | $6,486.8 | $(44.6) | $11,915.2 | $17.7971 |
| B | 902.2 | 189.7 | 673.9 | 9,969.1 | 4,417.3 | 4,111.9 | (44.6) | 8,484.6 | 12.6729 |
| C | 421.0 | 68.2 | 307.9 | 3,967.4 | 2,475.8 | 1,636.4 | (44.6) | 4,067.6 | 6.0755 |
| D | 902.2 | 189.7 | 669.4 | 9,902.7 | 3,718.6 | 4,084.5 | (44.6) | 7,758.5 | 11.5884 |
| E | — | — | — | — | — | — | — | $0 floored | $0.0000 |

## Final tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | P10 net investment did not fade toward `(g/R) × NOPAT`, and the model continued amortization after its intangible balances reached zero; prior model schedules and independent recomputation. | Confirmed; applied | **$(0.42)/share** |
| R2 | Calculation error | The $76m litigation-indemnification receivable was included in operating AR while also reducing the nonoperating litigation claim; S3 pages 3 and 9–11 and S4 Notes 8 and 12. | Confirmed; applied | **$(0.10)/share** |
| R3 | Calculation error | The model used debt divided by gross capitalization despite stating invested capital net of cash, making `L` 7.6501% instead of 8.8653%; S3 page 3 and prior model invested-capital calculation. | Confirmed; applied | **+$0.02/share** |
| R4 | Calculation error | The trailing baseline, owner-cash-flow identities, discount factors, terminal formulas, distress waterfall and probability sum might not reproduce; S1–S7 and independent decimal recomputation. | Rejected | $0.00 |
| R5 | Assumption | The outcome set might omit alternatives or treat numerical tails as separate causes, but the moat-holds/moat-fails, legal-overhang and distress causes remain distinct under the weigh rules; S4, S6, S8, S9 and S11. | Rejected | $0.00 |
| R6 | Assumption | Terminal `R` might rest on time-boxed patents or channel captivity, but those mechanisms were excluded and A/B/D rely on company-wide know-how or scale with the disclosed industry benchmark; S8–S11. | Rejected | $0.00 |
| R7 | Assumption | P1 might conflict with guidance or the latest run rate, but its FY2026 bridge agrees with management’s Q4 indication and its later divergence is outcome-specific; S6. | Rejected | $0.00 |
| R8 | Assumption | Cash timing, legal payments, normalized tax and minimum operating cash might be wrong, but filings establish uncertainty rather than contrary values and the model identifies each as judgment; S3–S6. | Rejected | $0.00 |
| R9 | Assumption | Later filings or regulatory events might invalidate an outcome, but the November 13 FTC order was already included and no later company result precedes the valuation date; S11–S12. | Rejected | $0.00 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $18.36 | $18.3576 |
| B | $13.18 | $13.1842 |
| C | $6.51 | $6.5075 |
| D | $12.04 | $12.0432 |
| E | $0.00 | $0.0000 floored; $(1.0222) unfloored |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $21.15 | $15.37 | $17.48 | $16.81 |
| B | $14.73 | $11.14 | $12.53 | $12.53 |
| C | $6.78 | $5.51 | $6.07 | $5.28 |
| D | $13.59 | $10.10 | $11.41 | $11.45 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Innovation compounds | 0.30 J | $17.80 D |
| B | Scale replacement | 0.45 J | $12.67 D |
| C | Commercial erosion | 0.15 J | $6.08 D |
| D | Legacy overhang | 0.08 J | $11.59 D |
| E | Distress | 0.02 J | $0.00 D |
| **Weighted** | **Probability-weighted fair value** | **1.00** | **$12.88 D** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.30 → 0.30 | $18.36 → $17.85 |
| R1 | B | 0.45 → 0.45 | $13.18 → $12.75 |
| R1 | C | 0.15 → 0.15 | $6.51 → $6.18 |
| R1 | D | 0.08 → 0.08 | $12.04 → $11.66 |
| R2 | A | 0.30 → 0.30 | $17.85 → $17.75 |
| R2 | B | 0.45 → 0.45 | $12.75 → $12.65 |
| R2 | C | 0.15 → 0.15 | $6.18 → $6.08 |
| R2 | D | 0.08 → 0.08 | $11.66 → $11.56 |
| R3 | A | 0.30 → 0.30 | $17.75 → $17.80 |
| R3 | B | 0.45 → 0.45 | $12.65 → $12.67 |
| R3 | C | 0.15 → 0.15 | $6.08 → $6.08; unrounded change +$0.0002 |
| R3 | D | 0.08 → 0.08 | $11.56 → $11.59 |