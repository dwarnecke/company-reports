# Intel Corporation (INTC) — Refute

**Valuation date:** November 24, 2026, read from the shell.  
**Security:** Intel Corporation common stock, Nasdaq Global Select Market.  
**Units:** USD millions except per-share amounts and percentages.

Two findings change value. Correcting the debt share adds **$0.0468 per share** to probability-weighted value; reducing O1’s unsupported terminal return on new capital subtracts **$0.2680**. The corrected probability-weighted value is **$22.4569 per share**, down an unrounded **$0.2213** from $22.6781. Outcomes and probabilities are unchanged.

All calculations were independently rebuilt with `[decimal]` arithmetic and repeated-division discount factors in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/INTC/INTC-20261124T202008Z-f284/workings/04-refute-recompute.ps1). The script begins with a successful `2 + 3 = 5` check.

## Findings

### Baseline and mechanical checks

The trailing baseline was independently re-derived as FY2025 plus 9M 2026 minus 9M 2025:

| Line | Recomputed TTM | Classification |
|---|---:|---|
| Revenue | 59,892 | Derived |
| Operating income | 1,762 | Derived |
| Net income attributable to Intel | (12,032) | Derived |
| D&A | 12,619 | Derived |
| Gross cash capex | 15,855 | Derived |
| Working-capital/other operating investment | 2,812 | Derived |
| SBC | 2,432 | Derived |

The sourced inputs agree with Intel’s FY2025 and 9M 2026 statements. [SEC/Intel, 2025 Form 10-K, financial statements pp. 60–63](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm) and [Q3 2026 Form 10-Q, statements pp. 3–7](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), retrieved November 24, 2026.

The discount rate also holds:

- **4.91% sourced:** Treasury’s November 24, 2026 nominal 10-year par yield, table row November 24 under “10 Yr.” [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), retrieved November 24, 2026.
- **4.41% sourced:** November 1, 2026 trailing-12-month adjusted-payout implied U.S. ERP. [Aswath Damodaran, Equity Risk Premiums, line “Implied ERP on November 1, 2026”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved November 24, 2026.
- **9.32% derived:** `4.91% + 4.41%`, without intermediate rounding.

Probabilities independently sum to **1.00**.

### Period 1

Intel guided to Q4 2026 revenue of $15.0–$16.0 billion. The model uses one month at the $15.5 billion midpoint and eleven months at an outcome-specific 2027 run rate. [SEC/Intel, Q3 2026 earnings release, Business Outlook lines 113–128](https://www.sec.gov/Archives/edgar/data/50863/000005086326000188/q326earningsrelease.htm), retrieved November 24, 2026.

| ID | Period-1 revenue | One month of Q4 midpoint | Implied annualized 2027 run rate |
|---|---:|---:|---:|
| O1 | 64,500 | 5,166.7 | 64,727.3 |
| O2 | 63,000 | 5,166.7 | 63,090.9 |
| O3 | 61,000 | 5,166.7 | 60,909.1 |
| O4 | 55,000 | 5,166.7 | 54,363.6 |

These are outcome judgments rather than management forecasts, but they are built from the remaining fiscal period as required and do not contradict Q4 guidance. The latest run rate therefore does not support a period-1 correction.

### Outcome challenge

The five outcomes remain distinct causes:

- O1 requires external leading-edge customer scale and an effective manufacturing barrier.
- O2 retains an internally loaded IDM without an external Foundry moat.
- O3 exits or sharply reduces owned leading-edge manufacturing while the products moat survives.
- O4 loses the products moat but remains a going concern.
- O5 combines product and Foundry failure with a creditor or government recapitalization, making it a separate recovery outcome as required.

A standalone “Foundry succeeds while Products collapses” outcome lacks current primary evidence of scaled external wafer demand and is better treated as a tail or transition condition, not a supported sixth cause. Likewise, a Foundry spin, government recapitalization or asset sale is an implementation mechanism within O3 or O5 unless it changes common-shareholder recovery.

The reported unnamed 18A-P customer remains unverified by Intel as to identity, volume, price or duration. The Weigh stage explicitly treated it as a secondary signal rather than proof, so removing that signal does not invalidate the probability rationale. Intel’s filed evidence still shows 14A customer evaluations, product commitments, and both upside and downside paths.

No probability rests on analyst targets, consensus estimates or the stock price. The 0.25/0.40/0.20/0.10/0.05 judgments therefore remain unchanged.

### Moat test

O1’s **15% terminal return on new capital does not pass the current-moat gate**.

Intel reported that substantially all Foundry activity still supports Intel Products. In 9M 2026, Foundry recorded $17.883 billion of segment revenue but only $878 million externally—principally because Altera became an external customer—and lost $6.379 billion. Q3’s $411 million external revenue was principally a nonrecurring contract. [Intel Q3 2026 Form 10-Q, MD&A pp. 34–35](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), retrieved November 24, 2026.

Intel’s 2025 filing states that:

- leading-edge economics require volume beyond Intel’s own products;
- Intel had not secured any significant external customer for any node;
- absent a significant 14A customer it might pause or discontinue 14A and successor nodes.

[SEC/Intel, 2025 Form 10-K, Business pp. 11–12 and Risk Factors pp. 39–40](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm), retrieved November 24, 2026.

TSMC shows what an existing foundry barrier looks like: 534 customers, 12,682 products and 305 process technologies in 2025, with a 58.7% Q3 2026 operating margin and 79% of wafer revenue from 7nm-or-better technologies. [TSMC, Q3 2026 Form 6-K Exhibit 99.1, lines 7–14 and 46–49](https://www.sec.gov/Archives/edgar/data/1046179/000104617926000726/a3q26e_withguidancexfinal.htm), retrieved November 24, 2026.

O1 can develop such a barrier in that outcome, but the Refute rule requires a moat to exist today before it can support `R > r`. The presently observable Intel Foundry evidence is technical capability, spending and capacity—not protected excess economics.

O1 still retains Intel’s current x86 ecosystem and customer-integration barrier, the same barrier supporting O2 and O3. Microsoft’s long-term agreement confirms multi-year Xeon supply and system-level collaboration, while NVIDIA’s multi-generation collaboration explicitly uses Intel x86 CPUs and the x86 ecosystem. [Microsoft and Intel, November 18, 2026, lines 15–25](https://news.microsoft.com/source/2026/11/18/microsoft-and-intel-deepen-collaboration-to-deliver-differentiated-azure-infrastructure) and [NVIDIA/Intel announcement, lines 56–67](https://www.intc.com/news-events/press-releases/detail/1750/nvidia-and-intel-to-develop-ai-infrastructure-and-personal), retrieved November 24, 2026.

Accordingly, O1’s `R` is corrected from **15% to 12%**, matching O2/O3. Its 20% period-10 margin is not changed: the moat test gates `R`, not margin.

O2 and O3 retain `R = 12%`. AMD’s 9M 2026 revenue of $35.166 billion and operating income of $6.298 billion produce a derived 17.91% operating margin, demonstrating that a fabless x86 competitor can sustain meaningful economics, though its dependence on TSMC also confirms O3’s supply risk. [AMD Q3 2026 Form 10-Q, statements lines 118–135 and manufacturing risks pp. 41–43](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), retrieved November 24, 2026.

### Economics and balance-sheet tests

The terminal formula was independently checked for every going concern:

| ID | Period-11 NOPAT | Corrected `R` | NOPAT reinvested | Period-11 net investment |
|---|---:|---:|---:|---:|
| O1 | 20,449.6 | 12.00% | 31.6667% | 6,475.7 |
| O2 | 8,779.1 | 12.00% | 31.6667% | 2,780.1 |
| O3 | 11,759.3 | 12.00% | 31.6667% | 3,723.8 |
| O4 | 1,613.2 | 9.32% | 40.7725% | 657.7 |

Every result exactly equals `(g / R) × period-11 NOPAT`. No terminal investment was calculated from balance-sheet ROIC.

One calculation error was reproduced in the debt share:

- Intel reported $50.134 billion of debt, $114.914 billion of common equity and $16.642 billion of NCI. [Intel Q3 2026 Form 10-Q, balance sheet p. 5 and liquidity table p. 43](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), retrieved November 24, 2026.
- The model adds $56.8138 billion of non-operating assets separately: cash of $21.846 billion, short-term investments of $32.159 billion and equity investments of $8.798 billion, less $5.9892 billion of minimum operating cash. Intel’s equity investments were $311 million marketable and $8.487 billion non-marketable. [Intel Q3 2026 Form 10-Q, Note 8 pp. 17–18](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), retrieved November 24, 2026.
- Nevertheless, original invested capital subtracted all cash and short-term investments, including operating cash, while leaving equity investments in invested capital.

That classification was internally inconsistent. The corrected calculation is:

`invested capital = $50,134 + $114,914 + $16,642 − $56,813.8 = $124,876.2`

`L = $50,134 / $124,876.2 = 40.14696155071983292252647022%`

The former `L` was 39.26381329051963817206406391%.

All operating balance-sheet equations still add to zero after correction. However, the model’s “other capital” is defined as operating assets minus debt, so that check is tautological rather than an independent roll of operating liabilities and equity. This is a confirmed presentation/control weakness but not a reproduced valuation error because the residual is not used in cash flow, borrowing or terminal value.

The other challenged economics do not support correction:

- **Margins:** O1’s 20% terminal margin is close to AMD’s current 17.91% consolidated margin and far below TSMC’s 58.7%; O2’s 12% is below AMD; O3’s 19% is close to AMD; and O4’s 4% is explicitly a judgment. None is disproved by its cited benchmark.
- **Working capital:** Starting and forecast working capital include the collection effect of existing current incentive receivables through the change in NWC. The timing is uncertain, but no contradictory amount was established.
- **Project funding:** Intel reported government-incentive proceeds and partner contributions, but not enough forward detail to prove the outcome-specific percentages wrong. They remain judgments.
- **Excess assets:** Most of the $8.798 billion of equity investments are non-marketable and the marketable portion is partly restricted, so carrying value may not be realizable promptly. The filing does not establish a different value; no unsupported haircut is substituted.
- **Share count:** Intel reported 5.310 billion issued and outstanding shares and 63 million Q3 incremental diluted shares. The resulting 5.373 billion proxy is conservative and imperfect, but no exact point-in-time diluted count exists. Conditional Foundry warrants were not exercisable, and the model’s constant denominator is policy. [Intel Q3 2026 Form 10-Q, Note 4 pp. 12–13](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm), retrieved November 24, 2026.
- **O5:** Gross recovery of $99.1139 billion, senior claims of $124.8854 billion and unfloored common recovery of negative $25.7715 billion, or negative $4.7965 per share, were reproduced. The zero floor remains binding.
- **O4 rate sensitivity:** Its terminal common owner cash flow remains negative. A lower discount rate therefore increases the present burden of that negative perpetuity and reduces value; the direction is not an arithmetic error.

### Post-valuation evidence

The valuation date and current date are both November 24, 2026, so no later period exists. The latest material operating filing remains the Q3 Form 10-Q filed October 30. Intel’s November 16 filing was an institutional-manager Form 13F, and the November 23 investor-relations release only scheduled conferences. Neither changes an outcome or valuation input. [SEC, Intel November 16 Form 13F filing detail](https://www.sec.gov/Archives/edgar/data/50863/000005086326000197/0000050863-26-000197-index.htm) and [Intel News & Events](https://www.intc.com/news-events), retrieved November 24, 2026.

## Corrections

### R1 — debt share

Replacing `L = 39.2638%` with **40.1470%** increases borrowing associated with net investment. Keeping all other inputs unchanged raises the weighted value from $22.6781 to $22.7249, an unrounded **+$0.0468 per share**.

### R2 — O1 terminal return on new capital

Replacing O1’s `R = 15%` with **12%** raises its period-11 reinvestment requirement from 25.3333% to 31.6667% of NOPAT. After the R1 correction, O1 falls from $39.4607 to $38.3885. Weighted effect: **−$0.2680 per share**.

### Corrected valuation components

| ID | P1 owner cash flow | P10 owner cash flow | PV periods 1–10 | P11 owner cash flow | Terminal value | PV terminal | Excess assets | Unfloored equity | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | (3,282.7) | 15,070.7 | 51,993.3 | 13,114.1 | 237,573.6 | 97,454.5 | 56,813.8 | 206,261.6 | $38.3885 |
| O2 | (3,954.8) | 4,752.4 | 11,857.0 | 4,166.0 | 75,470.3 | 30,958.5 | 56,813.8 | 99,629.3 | $18.5426 |
| O3 | (7,153.4) | 8,361.4 | 23,794.1 | 7,195.5 | 130,352.5 | 53,471.6 | 56,813.8 | 134,079.5 | $24.9543 |
| O4 | (12,525.4) | (1,179.3) | (23,916.7) | (1,160.1) | (21,015.6) | (8,620.8) | 56,813.8 | 24,276.3 | $4.5182 |
| O5 | N/A | N/A | N/A | N/A | N/A | N/A | N/A | (25,771.5) recovery | $0.0000 floored |

Using the unrounded schedules:

`0.25 × O1 + 0.40 × O2 + 0.20 × O3 + 0.10 × O4 + 0.05 × O5 = $22.4569 per share`.

The probabilities remain judgments. All values and sensitivities below are derived.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | `L` inconsistently retained equity investments in invested capital while adding them separately as excess assets and excluded cash labeled operating; Intel Q3 2026 Form 10-Q, balance sheet p. 5, Note 8 pp. 17–18 and liquidity p. 43. | Confirmed — applied | **+$0.0468/share** |
| R2 | Assumption | O1’s 15% `R` depended on a current Foundry moat, but Intel reported minimal external revenue, large Foundry losses and no disclosed significant 14A customer; Intel 2025 Form 10-K pp. 11–12 and 39–40 and Q3 2026 Form 10-Q pp. 34–35. | Confirmed — applied | **−$0.2680/share** |
| R3 | Calculation error | The original TTM baseline, owner cash flows, discounting, terminal formulas and O5 recovery might contain arithmetic errors; independent `[decimal]` recomputation reproduced all five original values. | Rejected | $0.0000 |
| R4 | Assumption | The outcome set might omit an independent cause or combine tails; Intel’s filed alternatives support separate external-Foundry, internal-IDM, manufacturing-exit, product-erosion and restructuring paths. | Rejected | $0.0000 |
| R5 | Assumption | Period 1 might contradict guidance or the latest run rate; each case uses one month at Intel’s sourced $15.5 billion Q4 midpoint and eleven months at an outcome-specific run rate. | Rejected | $0.0000 |
| R6 | Assumption | Period-10 margins and O2/O3 `R` might exceed their benchmarks; AMD’s derived 17.91% margin, current x86 customer commitments and the model’s lower 12% `R` do not disprove them. | Rejected | $0.0000 |
| R7 | Assumption | Full carrying value for equity investments and the project-funding ratios might be wrong; restrictions and illiquidity are confirmed, but the filings provide no alternative realizable value or complete forward funding schedule. | Rejected | $0.0000 |
| R8 | Assumption | The operating balance-sheet zero checks were presented as independent validation, but other capital is a residual equal to assets less debt; the limitation is now explicit and the residual is unused in valuation. | Confirmed — applied | $0.0000 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Foundry Breakout | $39.3828 | $39.3828 |
| O2 — Internal IDM | $18.4990 | $18.4990 |
| O3 — Fabless Pivot | $24.9088 | $24.9088 |
| O4 — Franchise Erosion | $4.5102 | $4.5102 |
| O5 — Financial Restructuring | $0.0000 | $0.0000 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $45.1631 | $33.6867 | $34.1302 | $40.3253 |
| O2 | $20.6730 | $17.0694 | $16.5633 | $17.2531 |
| O3 | $28.6747 | $22.3717 | $22.8866 | $24.4005 |
| O4 | $3.7948 | $5.0115 | $4.1530 | $2.9648 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Foundry Breakout | 0.25 | $38.3885 |
| O2 | Internal IDM | 0.40 | $18.5426 |
| O3 | Fabless Pivot | 0.20 | $24.9543 |
| O4 | Franchise Erosion | 0.10 | $4.5182 |
| O5 | Financial Restructuring | 0.05 | $0.0000 |
| **Probability-weighted** |  | **1.00** | **$22.4569** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.25 → 0.25 | $39.38 → $39.46 |
| R1 | O2 | 0.40 → 0.40 | $18.50 → $18.54 |
| R1 | O3 | 0.20 → 0.20 | $24.91 → $24.95 |
| R1 | O4 | 0.10 → 0.10 | $4.51 → $4.52 |
| R2 | O1 | 0.25 → 0.25 | $39.46 → $38.39 |