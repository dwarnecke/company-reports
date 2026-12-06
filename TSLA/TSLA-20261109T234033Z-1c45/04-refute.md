# Tesla, Inc. (TSLA) — refute stage

The corrected probability-weighted scenario value is **$39.87 per share**, down from **$40.76**. Three valuation findings were applied:

- Duplicate financing-asset reinvestment: **+$0.52** weighted.
- Omitted income on required operating cash: **+$0.98** weighted.
- Unsupported terminal excess returns in Physical AI and Energy Leader: **−$2.40** weighted.

The outcome definitions and probabilities remain unchanged. Formal partition exclusivity and coverage hold, although the residual Core outcome contains some edge paths that do not match its representative schedule.

`[S]` denotes sourced fact, `[D]` a reproduced calculation, and `[J]` a judgment. Primary sources were retrieved November 9, 2026, approximately 18:35–18:42 CST. The SEC’s latest-filings page showed no Tesla filing after the October 22, 2026 10-Q as of retrieval. [SEC, Tesla latest filings](https://www.sec.gov/edgar/browse/?CIK=1318605&owner=exclude), “Latest Filings.”

## Findings

### R1 — financing-asset reinvestment was charged twice

Confirmed calculation error.

The modeled `10% × change in revenue` working-capital assumption was derived from Tesla’s six cash-flow-statement changes in operating assets and liabilities. Those lines already include:

- operating-lease vehicles;
- accounts receivable;
- prepaid expenses and other assets, where Tesla reports financing receivables; and
- the related operating liabilities.

The model then separately deducted:

`5.25% × (1 − 3,299 / 5,440) = 2.06622243% × change in revenue`

as retained financing-asset reinvestment. This charges part of the same lease-vehicle and receivable growth in both working capital and other reinvestment. Tesla’s filing expressly places operating-lease vehicles in the operating cash-flow reconciliation and financing receivables in accounts receivable and other assets. [Tesla, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm), cash-flow statement p.9, “Changes in operating assets and liabilities”; Note 1 pp.10–13, “Financing Receivables.”

Correction: retain the conservative 10% working-capital factor and remove the separate 2.06622243% line. This avoids duplication without attempting an unsupported re-estimation of working capital by subcategory.

Sequential per-share effects are X **+$0.34**, A **+$1.48**, E **+$0.30**, C **+$0.34**, and weighted **+$0.52**. O’s unfloored value improves, but its equity floor still binds.

### R2 — the model removed income earned by operating cash

Partly confirmed assumption error; the omission is confirmed, while the allocation is an estimate.

Research classified `$15 billion` of liquidity as required operating cash and only the balance above it as an excess asset. The model nevertheless excluded all interest income. That is inconsistent: income on excess assets should be removed, but income on the retained operating balance belongs in common net income.

Tesla reported Q3 interest income of `$445 million`, `$45.447 billion` of cash and short-term investments, and stated that interest income was principally earned on that portfolio. [Tesla, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm), statement of operations p.5; Note 2 p.16, cash and short-term investment table; MD&A p.36, “Interest Income.”

The applied estimate allocates the current portfolio yield proportionately:

- Pre-tax annual operating-cash income:  
  `445 × 4 × 15,000 / 45,447 = $587.497525 million`.
- After the model’s 25% tax rate: `$440.623143 million`.
- Treated as a level, not growing, perpetuity:  
  `440.623143 / 9.29% = $4,742.983245 million`.
- Per share: **$1.194779**.

This adds **$1.19 per share** to X, A, E and C. The D and O floors still bind. Weighted effect: **+$0.98**.

### R3 — the Physical AI terminal return lacks a relevant structural moat

Confirmed assumption finding.

After correcting R1, Physical AI’s terminal reinvestment was `$23.253 billion` against `$79.644 billion` of terminal NOPAT, implying:

`3.5% / 29.1961% = 11.9879%`

versus the `9.29%` hurdle.

The model cited direct sales and Supercharger distribution as the structural barriers supporting this excess return. Those barriers protect vehicle distribution, software delivery to Tesla owners and charging access. They do not prevent robotaxi, autonomous-software or robotics entrants from competing with the AI profit pool that supplies most of A’s late gross-profit expansion. Research classified the directly relevant fleet-data barrier as outcome-dependent, not structural.

Tesla’s direct-sales advantage is explicitly tied to dealer laws and contracts, and is less protective against direct-selling entrants. Supercharger access is increasingly open to other makes. [Tesla, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm), Item 1, “Sales and Marketing,” and Item 1A discussion of direct sales; [Tesla Q3 2026 update](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066738/exhibit9914.htm), p.5, Supercharger network statistics.

Correction `[J]`: retain A’s explicit ten-year path and terminal growth, but require terminal reinvestment sufficient to reduce return on new capital to `r`:

- Reinvestment rate: `3.5% / 9.29% = 37.674919%`.
- Terminal net investment: `$30.006 billion`.
- Terminal capex: `$54.363 billion`, versus `$47.610 billion` before this correction.
- Terminal owner cash: `$51.599 billion`, versus `$57.675 billion`.

A declines **$10.87 per share**.

Removing R1 also moved Energy Leader’s terminal return marginally above `r`, to `9.3185%`, despite Research finding no structural energy moat. Its reinvestment rate is therefore also set to `2.75% / 9.29% = 29.601722%`. E declines **$0.02 per share**.

The weighted effect is **−$2.40**.

C/X retain a modest `10.07%` implied return. Their core vehicle, software-delivery and charging economics are causally related to the classified direct-sales and installed-distribution barriers. The excess over `r` is less than one percentage point and remains exposed to the end conditions identified in Research.

### R4 — the pre-fade sensitivity did not hold ratios through the fade

Confirmed calculation error affecting the reported sensitivity, not base values.

The model’s “P6-ratios” sensitivity changed only the terminal calculation. It left the P7–P10 faded margins, D&A and capex in the explicit schedule. Holding P6 ratios throughout P7–P10 and the terminal year produces:

| Outcome | Reported sensitivity | Correct full P6-hold sensitivity | Difference |
|---|---:|---:|---:|
| X | $19.16 | **$17.68** | $(1.48) |
| A | 36.09 | **22.94** | (13.15) |
| E | 15.90 | **14.17** | (1.73) |
| O | 0.00 | **0.00** | 0.00 |
| C | 19.16 | **17.68** | (1.48) |
| **Weighted** | **$18.85** | **$15.02** | **$(3.83)** |

No base outcome value changes from R4.

### R5 — average ROIC was presented as a balance-sheet return on new capital

Confirmed reporting calculation error.

The model’s “BS ROIC” divided terminal NOPAT by total P10 invested capital. That is average ROIC, not the balance-sheet return on new capital requested by the policy.

Before valuation corrections, the correct marginal balance-sheet returns, `ΔNOPAT / Δinvested capital`, were:

| Outcome | Model’s reported BS ROIC | Correct marginal return |
|---|---:|---:|
| X/C | 11.5% | **9.59%** |
| A | 25.5% | **11.43%** |
| E | 10.4% | **8.88%** |
| O | 0.8% | **4.27%** |

This is a metric correction only; no cash flow changes.

### R6 — the SpaceX Combination value remains an unverified placeholder

Unresolved and unapplied.

Tesla disclosed a special committee but no definitive transaction, exchange ratio, combined financial statements, minority claims or funding terms. [Tesla, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm), Part II, Item 5, p.41.

Consequently, X’s zero incremental transaction NPV and use of C’s legacy schedule are not evidenced fair value estimates. They are a transparent placeholder. No defensible signed effect can be calculated before transaction terms exist.

### R7 — zero common recovery in D cannot be verified before a distress event

Unresolved and unapplied.

The representative D path consumes liquidity and impairs common, but Tesla currently has substantial liquid assets, operating assets and unused facilities. Actual recovery would depend on the timing of distress, asset values, secured claims, executory contracts and restructuring terms. The current filing provides none of those future-event facts. The zero floor is permissible as a judgment, but a recovery effect cannot be computed.

### R8 — the 40-day balance-sheet stub remains unobservable

Unresolved and unapplied.

No balance sheet covers September 30 through the November 9 valuation date. The model’s `$0` stub is therefore a judgment, not a reproduced fact. A `$2 billion` error is approximately `$0.50` per share for an unfloored operating outcome; the weighted bound across X, A, E and C is about **±$0.41**. O remains well below its floor at that bound.

### R9 — the partition is exhaustive but the residual mechanism is broader than its schedule

Partly confirmed and unapplied.

The ordered rule is mutually exclusive: D overrides all, then X, A, E, O and residual C. It is jointly exhaustive because C receives every remaining future.

However, C can receive a future in which AI or energy is economically material but the associated positive-owner-cash test fails while cumulative owner cash remains positive. Such a future is not represented by C’s sub-material-AI core schedule and does not meet O’s cumulative-negative-cash test.

Correcting this would require either additional outcomes or new assignment rules and new unconditional probabilities. Primary evidence does not support that split, so no probability or value is changed.

## Corrections and verification

### Rate, security and common constants

The security remains Tesla, Inc. common stock, ticker TSLA, Nasdaq Global Select Market. The valuation date remains November 9, 2026.

The common hurdle is reproduced without intermediate rounding:

`r = 0.0488 + 0.0441 = 0.0929`, or **9.29%**.

- `[S]` Treasury nominal ten-year par yield: **4.88% on November 9, 2026**. [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), 11/09/2026 row, 10-year column.
- `[S]` Damodaran trailing-12-month adjusted-payout implied ERP: **4.41% on November 1, 2026**. [Aswath Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026.”

Other constants remain:

- Diluted shares: `3,969.757946 million`.
- Excess assets: `$34,043 million`.
- Financial debt: `$6,224 million`.
- Opening invested capital: `$62,070 million`.
- `L = 6,224 / 62,070 = 10.02738843%`.

### Independent TTM baseline reconstruction

USD millions. Every line was recomputed as FY2025 + 9M2026 − 9M2025.

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 94,827 | 78,669 | 69,926 | **103,570** |
| Net income attributable to common | 3,794 | 2,378 | 2,954 | **3,218** |
| D&A and impairment | 6,148 | 5,061 | 4,505 | **6,704** |
| Cash capex | 8,527 | 13,014 | 6,134 | **15,407** |
| Working-capital investment | (642) | (4,368) | (856) | **(4,154)** |
| SBC expense | 2,825 | 3,346 | 1,871 | **4,300** |
| Debt proceeds | 5,586 | 5,834 | 4,232 | **7,188** |
| Debt repayments | 5,546 | 4,954 | 4,798 | **5,702** |

Sources: [Tesla 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm), statements of operations and cash flows pp.50 and 53; [Tesla Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm), statements pp.5 and 9.

The owner-cash bridge is reproduced exactly:

| Owner-cash bridge | USD millions |
|---|---:|
| Common net income | 3,218 |
| Add D&A and impairment | 6,704 |
| Less cash capex and `$98m` finance-lease additions | (15,505) |
| Less working-capital investment | +4,154 |
| Add net debt and finance-lease borrowing | 1,502 |
| **TTM owner cash** | **73** |

SBC remains expensed and is not added back. No baseline arithmetic error was found.

The five annual histories were also checked against Tesla’s [2021](https://www.sec.gov/Archives/edgar/data/1318605/000095017022000796/tsla-20211231.htm), [2022](https://www.sec.gov/Archives/edgar/data/1318605/000095017023001409/tsla-20221231.htm), [2023](https://www.sec.gov/Archives/edgar/data/1318605/000162828024002390/tsla-20231231.htm), [2024](https://www.sec.gov/Archives/edgar/data/1318605/000162828025003063/tsla-20241231.htm) and [2025](https://www.sec.gov/Archives/edgar/data/1318605/000162828026003952/tsla-20251231.htm) Forms 10-K, consolidated statements, cash-flow statements and segment notes. No material transcription error was reproduced.

### Period-1 test

The normalized Q3 annualized reference remains:

- Revenue: `$113,540 million`.
- Operating margin: `0.95%`.
- Capex: `$18,928 million`.
- D&A: `$7,408 million`.
- Effective tax rate: `16%`.

| Outcome | P1 revenue | P1 operating margin | P1 capex | P1 D&A | Refute disposition |
|---|---:|---:|---:|---:|---|
| D | 80,000 | (10.0)% | 12,000 | 7,000 | Distress shock expressly explains deviations |
| X | 109,710 | 4.1% | 17,000 | 7,500 | Margin recovery and post-2026 capex prioritization disclosed |
| A | 112,750 | 3.6% | 24,000 | 8,000 | SI buildout explains capex; revenue remains near run rate |
| E | 108,500 | 4.8% | 20,000 | 7,800 | Energy utilization and mix are the stated mechanism |
| O | 98,770 | 0.3% | 25,000 | 8,000 | Demand erosion plus continued SI spending |
| C | 109,710 | 4.1% | 17,000 | 7,500 | Same legacy operating schedule as X |

Tesla’s `>$20 billion` capex guidance applies to calendar 2026, not P1 ending November 9, 2027. The model disclosed and justified every P1 item more than 10% from the run rate. No P1 correction is applied.

### Corrected terminal and balance-sheet tests

USD millions except margins and returns.

| ID | Terminal revenue | Operating margin | D&A | Capex | WC investment | Other reinvestment | Net investment | Owner cash | `g/reinvestment` | `ΔNOPAT/ΔIC` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| X | 178,831 | 10.18% | 12,270 | 14,929 | 394 | 0 | 3,052 | 10,777 | 10.07% | 9.85% |
| A | 448,924 | 23.65% | 25,875 | 54,363 | 1,518 | 0 | 30,006 | 51,599 | **9.29%** | 8.98% |
| E | 162,959 | 11.75% | 17,262 | 21,077 | 436 | 0 | 4,251 | 10,328 | **9.29%** | 9.04% |
| O | 77,990 | 2.16% | 14,070 | 14,171 | 39 | 0 | 139 | 421 | 4.54% | 4.52% |
| C | 178,831 | 10.18% | 12,270 | 14,929 | 394 | 0 | 3,052 | 10,777 | 10.07% | 9.85% |

Every operating balance sheet has a zero arithmetic residual:

- `invested capital = debt + owner/NCI capital`;
- `invested capital = NWC + long operating assets`; and
- debt remains `L × invested capital`.

### Partition tests after correction

- D still triggers distress in P2.
- X still triggers its transaction flag in P4.
- A still reaches the scale/materiality condition and has positive owner cash in all P8–P10 periods.
- E still satisfies the energy gross-profit and positive-owner-cash tests.
- O remains cumulatively owner-cash negative and has negative owner cash in P8 and P9; the operating-cash interest correction makes P10 modestly positive but does not change assignment.
- C still fails A, E and O and receives the residual.

Probabilities still sum exactly to `1.0000000000`. No sourced finding contradicts their stated rationales, so none is changed.

### Corrected valuation reconciliation

USD millions except per-share values.

| ID | Explicit-period PV | Terminal PV | Excess assets | Unfloored per share | Corrected value |
|---|---:|---:|---:|---:|---:|
| D | (14,130.75) | 0 | 0 | $(3.559600) | **$0.00** |
| X | 12,733.84 | 62,346.14 | 34,043 | 27.488573 | **27.49** |
| A | 27,290.11 | 365,395.09 | 34,043 | 107.494766 | **107.49** |
| E | 4,851.59 | 64,136.63 | 34,043 | 25.954031 | **25.95** |
| O | (77,471.11) | 1,859.81 | 34,043 | (10.471242) | **0.00** |
| C | 12,733.84 | 62,346.14 | 34,043 | 27.488573 | **27.49** |

The reproducible reconstruction is [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/TSLA/TSLA-20261109T234033Z-1c45/workings/04-refute-recompute.ps1). It uses repeated decimal discount factors and begins with the required `1 / 4 = 0.25` arithmetic check.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Working capital was calibrated from cash-flow lines that already include lease vehicles and financing receivables, then a separate 2.0662% financing-asset line was deducted. Remove the duplicate line. | Confirmed | Yes | D $0; X **+$0.34**; A **+$1.48**; E **+$0.30**; O $0 floor; C **+$0.34**; weighted **+$0.52 estimate** |
| R2 | Assumption | The `$15bn` operating-cash balance was retained in invested capital but all interest income was removed. Allocate the Q3 portfolio yield proportionately and value it as a level after-tax stream. | Partly confirmed | Yes | X/A/E/C **+$1.19** each; D/O $0 floors; weighted **+$0.98 estimate** |
| R3 | Assumption | A’s AI profit pool lacks a relevant structural barrier supporting an 11.99% perpetual return; E has no classified structural energy moat. Raise terminal reinvestment until return equals `r`. | Confirmed | Yes | A **−$10.87**; E **−$0.02**; others $0; weighted **−$2.40 estimate** |
| R4 | Calculation error | The P6-hold sensitivity changed only terminal ratios instead of holding them through P7–P10. Recompute the complete fade. | Confirmed | Yes | Base values $0; sensitivity: X/C **−$1.48**, A **−$13.15**, E **−$1.73**, D/O $0; weighted sensitivity **−$3.83 estimate** |
| R5 | Calculation error | Terminal NOPAT divided by total P10 invested capital is average ROIC, not return on new capital. Report `ΔNOPAT/ΔIC`. | Confirmed | Yes | All base values **$0**; reporting metric only |
| R6 | Assumption | X uses zero incremental transaction NPV despite no agreement, exchange ratio or combined statements. | Unresolved | No | Cannot compute without transaction terms |
| R7 | Assumption | D assumes zero common recovery without a future claim and asset schedule. | Unresolved | No | Cannot compute; any supported recovery would be positive for D and weighted at 2% |
| R8 | Assumption | The `$0` September 30–November 9 balance-sheet stub is unobservable. | Unresolved | No | X/A/E/C **±$0.50 bound** for a ±$2bn stub; O remains floored; weighted **±$0.41 bound** |
| R9 | Assumption | C is exhaustive but can absorb AI- or energy-material paths that do not match its representative core schedule. | Partly confirmed | No | Cannot compute without redefining outcomes and assigning new probabilities |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| D | $0.00 | **$0.00**; unfloored $(3.559600) |
| X | 25.96 | **25.957535** |
| A | 115.69 | **115.689060** |
| E | 24.48 | **24.475453** |
| O | 0.00 | **0.00**; unfloored $(11.754130) |
| C | 25.96 | **25.957535** |
| **Weighted** | **$40.76** | **$40.759339** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| D | Financial Distress | 2% | **$0.00** |
| X | SpaceX Combination | 6% | **$27.49** |
| A | Physical AI | 22% | **$107.49** |
| E | Energy Leader | 18% | **$25.95** |
| O | Strategic Overreach | 16% | **$0.00** |
| C | Core Electrification | 36% | **$27.49** |
| **Weighted** |  | **100%** | **$39.87** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | X | 6% → 6% | $25.96 → **$26.29** |
| R1 | A | 22% → 22% | $115.69 → **$117.17** |
| R1 | E | 18% → 18% | $24.48 → **$24.78** |
| R1 | O | 16% → 16% | $0.00 → **$0.00** |
| R1 | C | 36% → 36% | $25.96 → **$26.29** |
| R1 | Weighted | 100% → 100% | $40.76 → **$41.28** |
| R2 | X | 6% → 6% | $26.29 → **$27.49** |
| R2 | A | 22% → 22% | $117.17 → **$118.37** |
| R2 | E | 18% → 18% | $24.78 → **$25.97** |
| R2 | O | 16% → 16% | $0.00 → **$0.00** |
| R2 | C | 36% → 36% | $26.29 → **$27.49** |
| R2 | Weighted | 100% → 100% | $41.28 → **$42.26** |
| R3 | A | 22% → 22% | $118.37 → **$107.49** |
| R3 | E | 18% → 18% | $25.97 → **$25.95** |
| R3 | Weighted | 100% → 100% | $42.26 → **$39.87** |
| R4 | X | 6% → 6% | $27.49 → $27.49; P6-hold sensitivity $19.16 → **$17.68** |
| R4 | A | 22% → 22% | $107.49 → $107.49; P6-hold sensitivity $36.09 → **$22.94** |
| R4 | E | 18% → 18% | $25.95 → $25.95; P6-hold sensitivity $15.90 → **$14.17** |
| R4 | C | 36% → 36% | $27.49 → $27.49; P6-hold sensitivity $19.16 → **$17.68** |
| R4 | Weighted | 100% → 100% | $39.87 → $39.87; sensitivity $18.85 → **$15.02** |
| R5 | All | Unchanged | Base values unchanged; marginal invested-capital returns corrected |