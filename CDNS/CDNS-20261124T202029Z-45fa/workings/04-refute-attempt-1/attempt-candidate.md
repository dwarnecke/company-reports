# Cadence Design Systems, Inc. — refute stage

**Ticker:** CDNS  
**Valuation date:** November 24, 2026  
**Units:** USD millions except per-share amounts  
**Figure labels:** **S** = sourced, **D** = derived, **J** = judgment

## Conclusion

Two findings change the base valuation and one changes a sensitivity:

- The official Treasury table now contains a November 24, 2026 10-year par yield of **4.91% [S]**. With Damodaran’s November 1 premium of **4.41% [S]**, the required discount rate is **9.32% [D]**, not 9.33%.
- The model omitted **$91.193 million [S]** of current marketable investments from excess assets and included them in operating prepayments. Correct excess assets are **$1,381.645 million [D]**, and `L` is **32.401763% [D]**.
- “Without new borrowing” should prohibit positive borrowing while still permitting scheduled debt repayment when net investment is negative. The model instead set all net borrowing, including repayments, to zero.

The probability-weighted value rises from **$106.580403 to $106.873904 per share [D]**, or **$106.87** rounded. Outcomes, definitions and probabilities remain unchanged.

No Cadence financial filing or release after the valuation date was found. Cadence’s official release index showed November 10 as its latest corporate release and October 26 as its latest financial release at retrieval. The November 10 OrCAD announcement supports product integration but supplies no audited revenue, margin or retention evidence capable of changing an outcome. ([Cadence, press-release index](https://newsroom.cadence.com/press-releases/default.aspx), 2026 dated list; [Cadence, “OrCAD Xplore Design Platform”](https://newsroom.cadence.com/press-releases/press-release-details/2026/Cadence-OrCAD-Xplore-Design-Platform-Unifies-Design-Component-Intelligence-and-Procurement-to-Accelerate-Electronics-System-Development/default.aspx), November 10, 2026. Retrieved November 24, 2026.)

## Findings and tests

### Discount rate

Treasury’s table now reports **4.91% [S]** in the 10-year column for November 24, compared with 4.92% for November 23. Damodaran reports a **4.41% [S]** trailing-12-month adjusted-payout implied premium dated November 1. Therefore:

`r = 0.0491 + 0.0441 = 0.0932 [D]`

This is applied uniformly to every period and outcome. ([U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” table header and November 24 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, “Equity Risk Premiums,” November 1, 2026 line](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Retrieved November 24, 2026.)

### Trailing baseline and owner cash flow

The reported baseline re-derives correctly from FY2025 plus nine-month 2026 less nine-month 2025. The normalization removes investment and interest income by starting from operating income, but does not add back restructuring or SBC.

| Baseline item | Recomputed amount | Classification |
|---|---:|---|
| Revenue | $6,132.096 | D |
| Operating income | $1,773.695 | D |
| Reported net income | $1,380.619 | D |
| Interest expense | $126.564 | D |
| Normalized NI to common: `(1,773.695 − 126.564) × (1 − 27%)` | $1,202.406 | D/J tax |
| D&A | $384.718 | D |
| Capex | $204.295 | D |
| Working-capital investment | $311.745 | D |
| Acquisitions | $2,322.272 | D |
| Purchased intangibles | $6.975 | D |
| Other reinvestment | $2,329.247 | D |
| Net borrowing | $150.000 | D |
| SBC, retained as an expense | $543.000 | D |
| Net investment | $2,460.569 | D |
| Owner cash flow | **$(1,108.163)** | D |

The negative trailing owner cash flow is principally the Hexagon acquisition and is not a contradiction of positive reported operating cash flow. It does show why future acquisition reinvestment is a consequential judgment rather than a harmless normalization. ([Cadence FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), consolidated income statements pp. 58–59 and cash flows pp. 61–62; [Cadence Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), income statements pp. 2–3 and cash flows p. 6. Retrieved November 24, 2026.)

### Excess assets and invested capital

The model included only cash and the separately disclosed $145.037 million of long-term investments. Cadence also held:

- Marketable equity securities: **$10.530 million [S]**
- Mortgage- and asset-backed securities: **$80.663 million [S]**

Both are reported inside “prepaid expenses and other,” and their gains and interest are reported in other income, which the forecast excludes. They therefore qualify as excess investments under the model policy rather than operating working capital. ([Cadence Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), Note 12 “Investments,” marketable equity securities and available-for-sale debt securities, pp. 17–19; Note 14, long-term investments, p. 20. Retrieved November 24, 2026.)

The corrected calculations are:

- Minimum cash: `5% × $6,132.096 = $306.605 [D/J]`
- Excess assets: `$1,452.020 − $306.605 + $145.037 + $91.193 = $1,381.645 [D]`
- Invested capital: `$2,633.242 debt + $6,875.251 equity − $1,381.645 = $8,126.848 [D]`
- `L = $2,633.242 / $8,126.848 = 32.401763% [D]`
- Operating current assets: `$1,110.591 + $448.824 + ($342.452 − $91.193) = $1,810.674 [D]`
- Opening operating working capital: `$306.605 + $1,810.674 − $1,817.670 = $299.609 [D]`

The same correction to December 2025 investments produces prior invested capital of **$4,996.121 million [D]** and raises the historical ROIC benchmark from 19.37% to **19.733299% [D]**. This benchmark correction does not change any selected `R`.

### Outcomes and probabilities

The outcome set withstands challenge:

- The decision order makes regulatory retreat, core-moat failure, successful platform convergence and core-only persistence mutually exclusive.
- Platform convergence and core fortress are not numerical bull and bear cases of the same cause: they differ on whether a new cross-domain barrier forms.
- Workflow erosion is caused by failure of existing customer captivity and foundry/workflow barriers, rather than merely slower industry demand.
- Regulatory retreat is isolated when legal access becomes the dominant cause.
- Default or liquidation remains unsupported. Cadence had $1.452 billion cash, positive operating cash flow, a $1.25 billion revolver with only $150 million drawn, and covenant compliance. Its notes are laddered through 2027, 2029 and 2034. ([Cadence Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), balance sheet pp. 1–2, Note 5 “Debt” pp. 12–13, and liquidity pp. 34–35. Retrieved November 24, 2026.)

The 0.40/0.40 split between IDs 1 and 2 remains a judgment about undisclosed organic SD&A growth, acquired-business profitability and cross-domain retention. The 0.15 erosion and 0.05 regulatory probabilities have evidence both for and against. No rationale is absent or contradicted strongly enough to warrant a probability change.

### Moat and terminal-return test

The proposed silicon-to-systems moat remains unproven today; a product launch or portfolio breadth alone is not a moat. That does not invalidate ID 1’s `R = 18%`, because the outcome also assumes the existing structural Core EDA moat survives.

Cadence’s filing identifies present mechanisms rather than merely market share: two-to-three-year arrangements, foundry PDK development, manufacturing sign-off requirements and close optimization with foundries and IP providers. It also supplies counterevidence—major competitors, internal customer tools, foreign alternatives and nonexclusive foundry relationships. ([Cadence FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), Item 1 “Core EDA” and “Product Arrangements,” lines corresponding to pp. 4–6; Item 1 “Competition,” pp. 7–8; risk discussion of foundries and IP providers, pp. 14–15. Retrieved November 24, 2026.)

Core remains **64.72% [D]** of period-10 revenue in ID 1, **70.26% [D]** in ID 2 and **68.75% [D]** in ID 4. It is therefore large enough to carry the terminal excess-return assumption in those outcomes. Their selected `R` figures of 18%, 15% and 14% remain below corrected historical ROIC of 19.73%. ID 3 correctly sets `R = r = 9.32%` because its defining cause is failure of those barriers.

Category profitability is undisclosed, so the conclusion that Core can carry consolidated excess returns remains a labeled judgment. The evidence does not prove it wrong.

### Margins, taxes, reinvestment and fade

The period-10 margins remain within cited benchmarks:

- IDs 1, 2 and 4 use 31%, 30% and 29%, compared with Cadence’s FY2023 and FY2024 GAAP margins of 30.59% and 29.10%.
- ID 3 uses 21%, below Synopsys’s FY2024 pre-Ansys GAAP margin of 22.12% at comparable revenue scale.

These are not proof of future margins, but they are valid persistence benchmarks. ([Cadence FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), consolidated income statements p. 59; [Synopsys FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/883241/000088324124000024/snps-20241031.htm), FY2024 financial-performance table and consolidated income statement, revenue $6,127.4 million and operating income $1,355.7 million. Retrieved November 24, 2026.)

The modeled tax paths also survive. Cadence expects approximately 27% for FY2026; FY2025 and FY2024 effective rates were 27.1% and 24.4%. The terminal 24%–25% assumptions fall within the observed range, while available losses and credits are not large enough to prove a materially lower permanent rate. ([Cadence Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), MD&A “Income Taxes,” pp. 34–35; [Cadence FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm), Note 8 “Income Taxes,” pp. 82–85. Retrieved November 24, 2026.)

SBC remains inside operating expense and is not added back. D&A declines consistently with the finite acquired-intangible schedule, while other reinvestment separately represents future acquisitions and purchased intangibles. The declining long-run SBC and acquisition ratios remain judgments, but no source establishes that they are wrong.

The held-ratio rerun fixes period-3 margin, D&A, capex and working-capital ratios from period 4 onward. All values have been recomputed at corrected `r`, excess assets and `L`.

### Period 1 and terminal checks

FY2026 guidance midpoint is **$6,402 million revenue and 28.7% GAAP operating margin [D]**. Less nine-month actual results, implied Q4 is **$1,710.018 million revenue and 30.819208% operating margin [D]**. The model correctly uses 37/92 of Q4 and 328/365 of each FY2027 outcome. ([Cadence Q3 2026 CFO commentary, FY2026 outlook](https://www.sec.gov/Archives/edgar/data/813672/000081367226000116/cfocommentary10262026ex9902.htm), “FY 2026 Outlook”; [Cadence Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/813672/000081367226000121/cdns-20260930.htm), income statement pp. 2–3. Retrieved November 24, 2026.)

Corrected schedule checkpoints are:

| ID | P1 revenue | P1 margin | P1 owner CF | P10 revenue | P10 margin | P10 owner CF |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | $7,212.236 | 30.9828% | $1,444.087 | $14,347.995 | 31.0% | $3,194.060 |
| 2 | $7,014.907 | 29.6293% | $1,390.447 | $11,795.111 | 30.0% | $2,571.094 |
| 3 | $6,688.710 | 26.4955% | $1,110.079 | $7,195.248 | 21.0% | $1,052.231 |
| 4 | $6,408.538 | 25.6245% | $1,038.285 | $10,166.486 | 29.0% | $2,121.197 |

Each terminal year uses `period-11 net investment = (g/R) × period-11 NOPAT`:

| ID | g | R | P11 NOPAT | P11 net investment | NOPAT reinvested | P11 borrowing | P11 owner CF | Terminal value |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3.5% | 18.0% | $3,498.701 | $680.303 | 19.4444% | $220.430 | $2,933.116 | $50,397.185 |
| 2 | 3.0% | 15.0% | $2,769.964 | $553.993 | 20.0000% | $179.503 | $2,302.594 | $36,433.456 |
| 3 | 2.0% | 9.32% | $1,171.329 | $251.358 | 21.4592% | $81.444 | $911.844 | $12,456.887 |
| 4 | 2.5% | 14.0% | $2,266.491 | $404.731 | 17.8571% | $131.140 | $1,902.559 | $27,896.762 |

All ten annual balance sheets balance to zero at decimal precision. Because forecast operating liabilities are a plug to the selected working-capital ratio, this establishes arithmetic consistency, not independent evidence that the ratios will occur.

### Borrowing sensitivity

The base model correctly applies `L × net investment`, including negative borrowing when investment is negative. Its sensitivity did not: it forced net borrowing to zero in every period.

The corrected “without new borrowing” rule is:

`net borrowing = min(L × net investment, 0)`

Thus no positive funding is received, but debt is repaid when modeled net investment is negative. At otherwise corrected inputs:

- ID 1 remains $128.09 because all planned borrowing is positive.
- ID 2 changes from $100.90 to **$100.74**.
- ID 3 changes from $45.94 to **$45.66**.
- ID 4 changes from $80.47 to **$80.28**.

This correction reduces the probability-weighted no-new-borrowing sensitivity by **$0.116 per share [D]**, but has no effect on base values.

The independent calculation is reproducible in [04-refute-recompute.ps1](</C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261124T202029Z-45fa/workings/04-refute-recompute.ps1>). It uses decimal arithmetic and repeated discount-factor division; the known check gives `100 / 1.10 = 90.909090909091`.

## Corrections applied

1. `r`: **9.33% → 9.32%**.
2. Excess assets: **$1,290.452 → $1,381.645 million**.
3. Invested capital: **$8,218.041 → $8,126.848 million**.
4. `L`: **32.042211% → 32.401763%**.
5. Opening operating working capital: **$390.802 → $299.609 million**.
6. Historical ROIC benchmark: **19.371% → 19.733%**.
7. The no-new-borrowing sensitivity now permits debt repayment but prohibits positive borrowing.
8. Outcomes and probabilities are unchanged.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | The newest Treasury row is November 24 at 4.91%, making `r = 9.32%`; U.S. Treasury daily par-yield table, November 24 row, and Damodaran November 1 ERP. | Confirmed; applied | +$0.166/share |
| R2 | Calculation error | $91.193 million of marketable equity and debt investments reported inside current prepayments was omitted from excess assets and treated as operating; Cadence Q3 2026 10-Q, Note 12, pp. 17–19. | Confirmed; applied | +$0.128/share |
| R3 | Calculation error | The no-new-borrowing sensitivity set negative borrowing/debt repayment to zero at [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/CDNS/CDNS-20261124T202029Z-45fa/workings/03-model-dcf.ps1:215>) and terminal line 257. | Confirmed; applied | $0.000 base; −$0.116 in weighted stress |
| R4 | Assumption | The outcomes might overlap or omit distress, but the explicit decision order resolves overlap and current cash flow, liquidity and covenant compliance do not support a distress outcome; Cadence Q3 2026 10-Q, balance sheet, cash flows and Note 5. | Rejected | None |
| R5 | Assumption | `R > r` might rely on an unproven platform moat, but existing Core workflow/foundry barriers remain the dominant P10 revenue source in IDs 1, 2 and 4 and corrected historical ROIC exceeds each selected `R`; Cadence FY2025 10-K, Item 1 and risk factors. | Rejected | None |
| R6 | Assumption | Period-10 margins, tax and reinvestment fades might be economically inconsistent, but the margins remain within Cadence/Synopsys GAAP benchmarks, taxes remain within filed experience, terminal investment equals `(g/R) × NOPAT`, and all balance sheets balance. | Rejected | None |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| 1 — Platform convergence | $133.63 | **$134.00** |
| 2 — Core fortress | $104.73 | **$105.02** |
| 3 — Workflow erosion | $47.25 | **$47.40** |
| 4 — Regulatory retreat | $82.96 | **$83.19** |
| **Probability-weighted** | **$106.58** | **$106.87** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---:|---:|---:|---:|---:|
| 1 | $161.08 | $114.82 | $128.09 | $141.88 |
| 2 | $123.72 | $91.39 | $100.74 | $107.64 |
| 3 | $52.93 | $43.03 | $45.66 | $49.14 |
| 4 | $96.89 | $72.97 | $80.28 | $79.84 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---:|---|---:|---:|
| 1 | Platform convergence | 0.40 | **$134.00** |
| 2 | Core fortress | 0.40 | **$105.02** |
| 3 | Workflow erosion | 0.15 | **$47.40** |
| 4 | Regulatory retreat | 0.05 | **$83.19** |
| **Weighted** | **Probability-weighted fair value** | **1.00** | **$106.87** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---:|---:|---:|
| R1 | 1 | 0.40 → 0.40 | $133.63 → $133.85 |
| R1 | 2 | 0.40 → 0.40 | $104.73 → $104.89 |
| R1 | 3 | 0.15 → 0.15 | $47.25 → $47.30 |
| R1 | 4 | 0.05 → 0.05 | $82.96 → $83.08 |
| R2 | 1 | 0.40 → 0.40 | $133.85 → $134.00 |
| R2 | 2 | 0.40 → 0.40 | $104.89 → $105.02 |
| R2 | 3 | 0.15 → 0.15 | $47.30 → $47.40 |
| R2 | 4 | 0.05 → 0.05 | $83.08 → $83.19 |
| R3 | 1 | 0.40 → 0.40 | $134.00 → $134.00; no-borrow $128.09 → $128.09 |
| R3 | 2 | 0.40 → 0.40 | $105.02 → $105.02; no-borrow $100.90 → $100.74 |
| R3 | 3 | 0.15 → 0.15 | $47.40 → $47.40; no-borrow $45.94 → $45.66 |
| R3 | 4 | 0.05 → 0.05 | $83.19 → $83.19; no-borrow $80.47 → $80.28 |