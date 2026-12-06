# CRISPR Therapeutics AG — Refute Stage

**Valuation date:** November 24, 2026, confirmed from the shell at 15:25 CST.  
**Units:** USD millions except rates, shares, and per-share values.  
**Notation:** `[S]` sourced, `[D]` derived, `[J]` judgment. All linked sources were retrieved November 24, 2026.

The model reproduces exactly before corrections, but four supported corrections raise the probability-weighted value from **$21.836 to $22.263 per share**. The net increase is **$0.427 per share**. Probabilities do not change.

Corrected constants are `r = 9.32% = 4.91% Treasury + 4.41% ERP`, `g = 4.04%`, 98.982191 million diluted shares, $1,969.804 million excess assets, and `L = 26.2610%`.

## Findings

### R1 — the newest Treasury observation is now November 24

The model used the November 23 10-year par yield of 4.92%, which was the newest available during the earlier stage. Treasury has since published the November 24 curve, showing **4.91%** in the 10-year column. Under the prescribed “newest” convention, the rate becomes:

`r = 0.0491 + 0.0441 = 0.0932`

Treasury’s table identifies the columns at lines 562–568 and the November 24 row at line 793. Damodaran still reports a November 1 trailing-12-month adjusted-payout ERP of 4.41% at line 13. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, “Damodaran On-line Home Page”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

This is a source-date update, not an arithmetic failure. Its weighted effect is **+$0.035 per share**. CH and MR decline slightly when `r` falls because their large early losses receive greater present weight.

### R2 — existing-note cash interest used the carrying value and the wrong refinancing date

The model multiplied the 1.7308% cash coupon by the $586.934 million carrying value and charged 9.15% for all of period 5. The filing establishes instead that:

- Principal is **$600 million**.
- The 1.7308% cash coupon applies to principal.
- The $586.934 million balance is principal less $13.066 million of unamortized issuance costs.
- The notes mature on **March 1, 2031**, inside period 5 rather than at its opening.

CRISPR Therapeutics AG, Q3 2026 Form 10-Q, accession 0001193125-26-443665, Note 8, pp. 15–16, lines 825–827 and 842–860: [SEC filing](https://www.sec.gov/Archives/edgar/data/1674416/000119312526443665/crsp-20260930.htm).

Period 5 runs November 24, 2030 through November 24, 2031. It therefore contains 97 days at 1.7308% and 268 days at 9.15%:

`P5 blended rate = (1.7308% × 97 + 9.15% × 268) / 365 = 7.178322%`

The debt share `L` remains based on the reported carrying value, as required; only the cash-interest and refinancing schedule uses principal. Weighted effect: **−$0.043 per share**.

### R3 — newly borrowed debt incorrectly received the legacy convertible-note coupon

The original formula applied 1.7308% to the entire opening debt balance through period 4, including debt borrowed under the model’s `L × net investment` rule. The 1.7308% coupon belongs only to the existing convertible notes. It is not available for later borrowings.

The model’s own refinancing benchmark is 9.15%. Intellia’s September 2026 facility bears the greater of 3% or one-month SOFR, plus 6.15%, implying a 9.15% minimum cash rate; its effective rate after costs was 11.1%. Intellia Therapeutics, Q3 2026 Form 10-Q, Note 10, pp. 14–15, lines 603–627: [SEC filing](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm).

The corrected schedule tracks the $600 million legacy note separately and charges 9.15% on incremental borrowing beginning in the period after it is raised. Weighted effect: **−$0.057 per share**.

### R4 — working capital was tied to revenue CRISPR does not recognize

The model applied the biotechnology noncash-working-capital ratio to total analytical revenue, including CRISPR’s grossed 40% share of CASGEVY system sales.

That treatment is not consistent with the operating arrangement:

- Vertex leads and controls CASGEVY development, manufacturing, and commercialization.
- CRISPR does not report CASGEVY product revenue, inventory, or product receivables.
- CRISPR records its net cost-sharing result in “collaboration expense, net.”

CRISPR Q3 2026 Form 10-Q, Note 6, lines 689–691 and 732–738: [SEC filing](https://www.sec.gov/Archives/edgar/data/1674416/000119312526443665/crsp-20260930.htm). The 13.36% benchmark is a product-company industry ratio containing receivables, inventory and payables; Damodaran, “Working Capital Ratios by Sector,” header at line 15 and Drugs (Biotechnology) row at line 39: [NYU Stern](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/wcdata.html).

The correction retains grossed CASGEVY economics for analytical revenue and margins but applies the working-capital ratio only to revenue controlled and recognized by CRISPR: follow-on product revenue plus other revenue. A separate Vertex-settlement working-capital schedule cannot be built because settlement timing is not disclosed.

Weighted effect: **+$0.493 per share**.

### R5 — the outcomes omitted strong CASGEVY plus one isolated follow-on success

The prior SR definition required CASGEVY to remain limited, while CH modeled no follow-on revenue and PF required several transferable successes. That left strong CASGEVY plus exactly one isolated follow-on success unassigned.

SR is redefined as **one viable follow-on asset without platform repeatability, regardless of whether CASGEVY is limited or commercially useful**. Its modeled middle case and 0.20 probability remain unchanged because the logical gap does not provide evidence for a different probability or middle-case value.

| ID | Corrected operating definition | Resolved by |
|---|---|---|
| SR | Exactly one follow-on asset becomes viable without a second independent success establishing transferable platform capability; CASGEVY may be strong or limited | Controlled pivotal evidence and an approvable filing for one follow-on program, without comparable validation from a second independent program |

### R6 — PF’s margin benchmark used a different accounting definition

PF’s 27.25% period-10 margin was described as matching the pharmaceutical benchmark. Damodaran’s table shows:

- Pre-tax **unadjusted** pharmaceutical operating margin: 29.54%.
- Pre-tax lease-and-R&D-adjusted margin: 27.25%.
- The model’s EBIT expenses R&D and leases rather than capitalizing them.

Damodaran, “Margins by Sector,” column definitions at line 1 and Drugs (Pharmaceutical) row at line 26: [NYU Stern](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/margin.htm).

The comparison label was wrong, but the 27.25% assumption is not contradicted: it is below the definitionally comparable 29.54% unadjusted benchmark. I therefore retain 27.25% and relabel it a conservative judgment below the comparable benchmark.

PF’s `R = 16.95%` remains supported by the separate lease-and-R&D-adjusted after-tax pharmaceutical ROIC benchmark. Damodaran, “Return on Capital by Sector,” definitions at line 0 and pharmaceutical row at line 25: [NYU Stern](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.htm).

### Other challenges rejected

**PF terminal moat.** Research correctly found no demonstrated company-wide structural moat today. That does not invalidate PF because PF is specifically the 0.20 outcome in which several independent programs have demonstrated transferable delivery, CMC, regulatory, and development capability before period 10. Follow-on products constitute 72.89% of PF period-10 economic revenue, so the segment is large enough to carry the terminal return. CH, SR and MR continue to use `R = r`.

**NOL treatment.** A potential correction would extend the model’s remaining $1 billion loss pool beyond period 10. The evidence cannot support that change: CRSP had no U.S. federal NOL, its Swiss and Zug losses begin expiring in 2027, utilization is jurisdiction-specific, and the company maintains full valuation allowances. The $1 billion usable pool is already a haircut judgment, and there is no defensible post-period-10 expiry schedule. CRISPR 2025 Form 10-K, Note 14, F-28–F-29, lines 5520–5540: [SEC filing](https://www.sec.gov/Archives/edgar/data/1674416/000119312526048957/crsp-20251231.htm).

**Period-1 bridge.** The earlier model did not literally divide period 1 into a 2026 stub and 2027 stub. That is a process weakness, but not evidence that the values are wrong. Vertex reported $99.2 million of Q3 CASGEVY revenue, a $396.8 million annualized run rate; modeled period-1 system sales range from $400 million to $600 million, and no issuer 2027 guidance was identified. Vertex Q3 2026 Form 10-Q, product-revenue table, lines 7–18: [SEC filing](https://www.sec.gov/Archives/edgar/data/875320/000087532026000291/R37.htm). The period-1 values remain labeled judgments.

**Subsequent information.** There is no calendar period after the November 24 valuation date. The same-day company release merely schedules investor conferences and contains no new operating or financial data. CRISPR Therapeutics, “CRISPR Therapeutics to Present at Upcoming Investor Conferences,” lines 42–57: [company release](https://ir.crisprtx.com/news-releases/news-release-details/crispr-therapeutics-present-upcoming-investor-conferences-4).

## Corrections and recomputation

The independent calculation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/CRSP/CRSP-20261124T201950Z-48b8/workings/04-refute-recompute.ps1). It repeats all inputs rather than importing the model script, uses `[decimal]` arithmetic, builds discount factors by repeated division, and prints every corrected annual schedule.

### Trailing baseline

Using FY2025 plus nine months 2026 less nine months 2025 reproduces:

| Line | Recomputed TTM | Classification |
|---|---:|---|
| Revenue | 25.172 | `[D]` |
| Operating loss | (532.326) | `[D]` |
| Net loss | (456.135) | `[D]` |
| D&A | 18.498 | `[D]` |
| Capex | 2.083 | `[D]` |
| Operating cash flow | (374.632) | `[D]` |
| Working-capital investment/(release) | (11.762) | `[D]` |
| SBC | 69.677 | `[D]` |

Sources are CRISPR’s FY2025 Form 10-K, financial statements F-3–F-6, and Q3 2026 Form 10-Q, financial statements pp. 2–6: [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1674416/000119312526048957/crsp-20251231.htm), [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1674416/000119312526443665/crsp-20260930.htm).

Narrowly normalized TTM net income is:

`(456.135) + 14.148 AIPR&D + 16.800 licensor contingency = (425.187)`

TTM owner cash flow before financing is:

`(425.187) + 18.498 − 2.083 − (−11.762) − 1.648 = (398.658)`

Including $585.4 million of net note proceeds gives **$186.742 million**, demonstrating that positive TTM owner cash flow after borrowing was a financing event rather than positive business economics. The $585.4 million proceeds and the debt’s issuance costs are disclosed in Note 8, lines 842–860 of the Q3 10-Q.

### Corrected valuation bridge

| Outcome | PV periods 1–10 owner cash flow | PV terminal value | Excess assets | Corrected equity | Corrected per share |
|---|---:|---:|---:|---:|---:|
| PF | (288.212) | 5,923.141 | 1,969.804 | 7,604.732 | 76.8293 |
| CH | (985.844) | (82.769) | 1,969.804 | 901.190 | 9.1046 |
| SR | (1,549.147) | 925.505 | 1,969.804 | 1,346.162 | 13.6000 |
| MR | (1,349.603) | (47.643) | 1,969.804 | 572.557 | 5.7844 |
| TF | Not applicable | Period-5 liquidation | — | Floored at zero | 0.0000 |

TF’s unfloored recovery is:

`2,219.804 liquid assets − 1,700 burn + 120 asset sale − 600 debt − 250 other claims = (210.196)`

Discounted to the valuation date, the unfloored recovery is **negative $1.360 per share**, and common equity remains floored at zero.

### Terminal and accounting checks

| Outcome | Period-10 margin | `R` | Period-11 NOPAT | Period-11 net investment | NOPAT reinvested |
|---|---:|---:|---:|---:|---:|
| PF | 27.25% | 16.95% | 1,015.671 | 242.083 | 23.8348% |
| CH | 10.8361% | 9.32% | 59.395 | 25.746 | 43.3476% |
| SR | 20.00% | 9.32% | 265.005 | 114.873 | 43.3476% |
| MR | 26.9231% | 9.32% | 64.161 | 27.812 | 43.3476% |

For every outcome, the recomputed terminal investment equals `(g / R) × period-11 NOPAT` exactly in decimal arithmetic. All 40 annual operating balance sheets balance with zero residual, probabilities total 1.00, and the uncorrected independent calculation reproduces every published model value to better than $0.0001 per share.

The $250 million minimum operating balance, $1 billion usable loss pool, 9.15% refinancing benchmark, CASGEVY contribution curves, and liquidation proceeds remain judgments. The evidence does not establish better point estimates, so they are not changed.

## Final tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | Treasury’s November 24 curve reports a 4.91% 10-year par yield, replacing the model’s November 23 4.92% observation; Treasury, “Daily Treasury Par Yield Curve Rates,” 11/24/26 row, retrieved 11/24/26 | Confirmed; applied | +$0.035 |
| R2 | Calculation error | Cash interest was charged on the $586.934 carrying value and refinancing began at P5 opening even though $600 principal bears 1.7308% until March 1, 2031; CRSP Q3 2026 10-Q, Note 8 pp. 15–16 | Confirmed; applied | −$0.043 |
| R3 | Calculation error | New model borrowing incorrectly received the legacy 1.7308% coupon before 2031 rather than the cited 9.15% lender rate; Intellia Q3 2026 10-Q, Note 10 pp. 14–15 | Confirmed; applied | −$0.057 |
| R4 | Assumption | The biotechnology working-capital ratio was applied to grossed CASGEVY revenue even though Vertex controls commercialization and CRSP reports net collaboration expense; CRSP Q3 2026 10-Q, Note 6, and Damodaran working-capital table | Partly confirmed; applied | +$0.493 |
| R5 | Assumption | Strong CASGEVY plus one isolated follow-on success was not clearly assigned; SR now covers one follow-on success regardless of CASGEVY strength | Partly confirmed; applied | +$0.000 |
| R6 | Assumption | PF’s 27.25% margin was compared with an R&D-adjusted benchmark despite forecast EBIT expensing R&D; Damodaran margin table, pharmaceutical row | Partly confirmed; applied | +$0.000 |
| R7 | Assumption | Objection that PF’s 16.95% `R` lacks a qualifying moat fails because PF requires multiple transferable successes and follow-on products represent 72.89% of P10 revenue | Rejected | — |
| R8 | Assumption | Objection that remaining NOLs should increase terminal value lacks a supportable jurisdictional and expiry schedule; CRSP 2025 10-K, Note 14 F-28–F-29 | Rejected | — |
| R9 | Assumption | Period 1 lacks a literal fiscal-stub build, but its CASGEVY range does not contradict the latest $396.8 million annualized run rate and no issuer guidance supplies a replacement | Partly confirmed; applied | +$0.000 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| PF | $75.7441 | $76.8293 |
| CH | $8.5909 | $9.1046 |
| SR | $13.3791 | $13.6000 |
| MR | $5.7360 | $5.7844 |
| TF | $0.0000 | $0.0000 |
| **Probability-weighted** | **$21.8359** | **$22.2634** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| PF | $98.61 | $62.30 | $72.50 | $32.50 |
| CH | $8.39 | $9.58 | $8.64 | $9.35 |
| SR | $15.50 | $12.23 | $11.57 | $0.00 |
| MR | $5.02 | $6.34 | $5.25 | $0.00 |
| TF | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| PF | Platform franchise | 0.20 | $76.83 |
| CH | CASGEVY harvest | 0.30 | $9.10 |
| SR | Single-asset renewal | 0.20 | $13.60 |
| MR | Managed retrenchment | 0.25 | $5.78 |
| TF | Terminal failure | 0.05 | $0.00 |
| **Total / probability-weighted value** |  | **1.00** | **$22.26** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | PF | 0.20 → 0.20 | $75.74 → $75.92 |
| R1 | CH | 0.30 → 0.30 | $8.59 → $8.58 |
| R1 | SR | 0.20 → 0.20 | $13.38 → $13.40 |
| R1 | MR | 0.25 → 0.25 | $5.74 → $5.73 |
| R2 | PF | 0.20 → 0.20 | $75.92 → $75.88 |
| R2 | CH | 0.30 → 0.30 | $8.58 → $8.54 |
| R2 | SR | 0.20 → 0.20 | $13.40 → $13.35 |
| R2 | MR | 0.25 → 0.25 | $5.73 → $5.68 |
| R3 | PF | 0.20 → 0.20 | $75.88 → $75.81 |
| R3 | CH | 0.30 → 0.30 | $8.54 → $8.48 |
| R3 | SR | 0.20 → 0.20 | $13.35 → $13.29 |
| R3 | MR | 0.25 → 0.25 | $5.68 → $5.63 |
| R4 | PF | 0.20 → 0.20 | $75.81 → $76.83 |
| R4 | CH | 0.30 → 0.30 | $8.48 → $9.10 |
| R4 | SR | 0.20 → 0.20 | $13.29 → $13.60 |
| R4 | MR | 0.25 → 0.25 | $5.63 → $5.78 |