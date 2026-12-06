# Micron Technology, Inc. (MU) — Refute stage

The corrected probability-weighted value is **$809.16 per share**, up **$5.28** from the model’s $803.88. Two reproduced valuation errors are corrected: opening working capital improperly included capital-related balances, and the discount rate used the prior day’s Treasury yield. A third error affected the operating-balance-sheet presentation but not value. Outcomes and probabilities remain unchanged.

Unless stated otherwise, units are USD millions except ratios and per-share values. **[S]** means sourced, **[D]** derived and **[J]** judgment. All linked sources were retrieved November 24, 2026.

The independent calculation is [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/MU/MU-20261124T202019Z-b360/workings/04-refute-recompute.ps1:1). It uses `[decimal]` arithmetic and repeated division, and verifies that $100 discounted twice at 10% equals $82.64462809917355371900826446.

## Findings and tests

### Trailing baseline

The reported TTM bridge is [D]:

`84,969 net income + 9,503 D&A − 27,367 net cash capex − (15,375 working-capital investment − 12,747 customer-deposit funding) − 316 other reinvestment = 64,161 owner cash flow before borrowing`.

Actual debt repayment of $10,043 produces **$54,118 after net borrowing**. Customer deposits are treated as operating funding under the model policy even though Micron presents their receipt in financing cash flow. SBC remains an expense: neither the $1,282 income-statement expense nor the $1,333 cash-flow addback is added to owner cash flow.

A normalized alternative removes excess-asset interest and equity-method income and adds back the discrete patent charge and debt-prepayment loss:

`84,969 + (500 + 511 − 1,084) × (1 − 14.8%) − 59 = 84,847.804 normalized net income` [D/J].

This gives **$64,039.804 before borrowing and $53,996.804 after borrowing**. The difference from reported owner cash flow is immaterial to the forward model, which already excludes the discrete costs and investment income. Inputs come from Micron’s statement of operations, cash-flow statement and reconciliation. [Micron Technology, *FY2026 Form 10-K*, pp. 67–69](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm); [Micron, *FY2026 earnings release*, pp. 5–9](https://www.sec.gov/Archives/edgar/data/723125/000072312526000018/a2026q4ex991-pressrelease.htm).

### R1 — Opening working capital

The model used:

`36,197 receivables + 10,372 inventory + 1,067 other current assets − 22,605 AP/accruals − 4,386 other current liabilities − 12,895 customer deposits = 7,750`.

This mixes operating and capital-investment balances. Note 15 identifies **$3,319 of government-incentive receivables**, while Note 8 identifies **$8,618 of PP&E accounts payable** inside AP/accruals. The forecast capex input is already net cash capex, so subsequent settlement of those two balances belongs in capex cash flow, not working-capital investment. [Micron, *FY2026 Form 10-K*, Note 8 p. 77 and Note 15 p. 86](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

Corrected opening operating NWC is therefore [D]:

`(36,197 − 3,319) + 10,372 + 1,067 − (22,605 − 8,618) − 4,386 − 12,895 = 13,049`.

This changes period-1 working-capital investment as follows:

| ID | Model | Corrected |
|---|---:|---:|
| A | 5,750 | 451 |
| B | 5,000 | (299) |
| C | 4,350 | (949) |
| D | 4,625 | (674) |

The $5,299 reduction in period-1 investment increases owner cash flow, reduces `L × investment` borrowing and lowers later interest. Its probability-weighted effect is **+$4.08 per share**.

### R2 — Discount rate

Treasury’s valuation-date row now reports a **4.91%** nominal ten-year par yield for November 24, 2026; the model used November 23’s 4.92%. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, 11/24/26 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).

Damodaran’s November 1 trailing-12-month adjusted-payout implied U.S. equity premium remains **4.41%**. [Aswath Damodaran, *Damodaran Online*, “Equity Risk Premiums” banner](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The corrected rate is therefore:

`r = 0.0491 + 0.0441 = 0.0932` [D].

The one-basis-point decrease adds **$1.20 per share** to probability-weighted value after R1.

### R3 — Operating-balance-sheet roll

Although every displayed balance check was zero, owner capital was a plug and did not reconcile to cash flow. The required identity is:

`change in owner capital = net income − owner cash flow = net investment − net borrowing`.

The reproduced period-1 reconciliation gaps were $1,026 in A, $1,086 in B, $1,226 in C and $981 in D. They equal the $2,106 opening net noncurrent-liability position that was discarded when both other noncurrent assets and liabilities were reset to 4% of revenue, less period-1 other reinvestment. From period 2 onward, each gap equals the negative of other reinvestment because that spending was deducted from cash flow but never added to an operating asset.

The corrected analytical balance sheet:

- carries forward the opening net other-noncurrent-liability position;
- adds other reinvestment to net operating assets;
- rolls owner capital by `net income − owner cash flow`; and
- treats the displayed PP&E balance as an analytical cash-invested-capital account rather than GAAP PP&E.

That last distinction matters because Micron recognizes capital incentives as reductions in PP&E when earned, not necessarily when cash is received. FY2026 incentive recognition against PP&E was $6.43 billion, versus $3.316 billion of cash proceeds. [Micron, *FY2026 Form 10-K*, accounting policy pp. 70–71 and Note 15 p. 86](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

The corrected capital reconciliation balances in all periods. It has **no valuation effect** because owner cash flow already deducted other reinvestment and the valuation did not use the plugged owner-capital balance.

### Period 1 and guidance

The latest reported quarter was FQ4 FY2026: revenue was $54.229 billion and operating margin 80.7%. FQ1 FY2027 guidance was $61.5 billion ±$1.5 billion, approximately 85.95% gross margin and $2.31 billion of operating expenses, implying approximately 82.2% operating margin at the midpoint. [Micron, *FY2026 earnings release*, pp. 1–3](https://www.sec.gov/Archives/edgar/data/723125/000072312526000018/a2026q4ex991-pressrelease.htm).

Period 1 ends November 24, 2027, so it includes very little of guided FQ1 FY2027 and most of FQ1 FY2028. The model did not explicitly calendar-weight those five fiscal-quarter portions. That is a presentation and support weakness, but not a reproducible numerical error: no guidance exists for FQ2 FY2027 through FQ1 FY2028, and each period-1 total is expressly an outcome judgment. I therefore relabel period 1 as a twelve-month outcome-specific run-rate forecast rather than invent an unsupported quarterly bridge.

The revenue and margin paths remain consistent with their causes:

- A and B retain or improve on the current run rate.
- C and D include the strong guided quarter but assume deterioration later in the twelve-month period.
- Period-1 net capex of $55–62 billion remains above management’s stated FY2027 plan of more than $50 billion. [Micron, *FY2026 Form 10-K*, liquidity discussion pp. 59–60](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

### Outcomes and probabilities

The five outcomes remain mutually distinct:

- **A — Architectural memory:** qualification, co-design and process know-how become structural across product generations.
- **B — Contracted oligopoly:** current contracts moderate the cycle, but their captivity expires and products remain broadly substitutable.
- **C — Commodity reset:** industry supply outruns demand and contract bands reset lower.
- **D — Execution displacement:** industry economics remain healthy while Micron loses qualifications, share or yield execution.
- **E — Restructuring:** a compound operational and funding failure prevents Micron from financing recovery.

C is industry-wide; D is Micron-specific; E requires distress rather than merely worse D economics. A and B are separate moat-holds and moat-fades branches, as required by the weighing rules. Their probabilities sum to one without rescaling.

Current competitor evidence reinforces rather than contradicts this structure. Samsung is already commercially shipping HBM4 and expanding custom-HBM capacity, while SK hynix reports HBM4 shipments and long-term agreements covering more than half of 2027–2028 production. [Samsung Electronics, *Samsung Ships Industry-First Commercial HBM4*, lines describing mass production and capacity expansion](https://news.samsung.com/global/samsung-ships-industry-first-commercial-hbm4-with-ultimate-performance-for-ai-computing); [SK hynix, *3Q26 Financial Results*, product and LTA discussion](https://news.skhynix.com/en/q3-2026-business-results/). That evidence argues against treating A as certain, but it is already reflected in A’s 25% probability and the separate B–D branches.

No subsequent financial result was available. Micron’s latest substantive SEC filing after the 10-K was a November 5 director-retirement 8-K, and FQ1 results are scheduled for December 17. [SEC, *Micron EDGAR company page*, latest filings](https://www.sec.gov/edgar/browse/?CIK=723125&owner=exclude); [Micron, *Fiscal First Quarter Results Scheduled for December 17, 2026*](https://investors.micron.com/news/press-release/2026/Micron-Technology-to-Report-Fiscal-First-Quarter-Results-on-December-17-2026/default.aspx).

### Moats, margins and terminal return

Micron’s filing supports real present barriers in manufacturing scale, process learning, qualification and co-development, but also states that competitors may price aggressively, customers may switch after qualification and ASPs have ranged from approximately +200% to −50% over the last five years. [Micron, *FY2026 Form 10-K*, Business p. 11 and Risk Factors pp. 23–34](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).

The terminal treatment survives the challenge:

- A’s qualifying moat is explicitly the outcome’s cause, rather than an assumption applied to every future. CMBU and CDBU represented 60.6% of FY2026 revenue, so the affected segments are large enough to carry a company-level return advantage. [Micron, *FY2026 Form 10-K*, revenue and operating-income tables pp. 56–57](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm).
- B retains only structural cost and scale. The 12.5% `R` is approximately Micron’s FY2025 end-capital ROIC, while the contracts themselves are not treated as permanent.
- C and D receive no excess-return credit: corrected `R = r = 9.32%`.
- TSMC’s high-20s ROE is not return on new invested capital and remains an imperfect upper benchmark, as the model already disclosed. It does not prove A’s 18% `R`, but neither does primary evidence establish that 18% is false inside the structural-moat outcome. It remains a labeled judgment rather than a calculation error.
- Terminal margins of 32%, 25%, 18% and 20% remain anchored respectively to Micron’s FY2022 31.5%, FY2025 26.1%, and the lower historical recovery range. The moat test gates `R`, not margin.

### Terminal and valuation recomputation

Every segment path was rebuilt from the stated period-1 segment values and subsequent growth drivers. Interest uses opening debt, taxes use the stated rates and modeled NOLs, SBC remains inside operating expense, and terminal investment is exactly `(g / R) × period-11 NOPAT`.

| ID | P10 operating margin [J] | R [J/D] | P11 NOPAT [D] | P11 net investment [D] | Share of NOPAT [D] | P11 owner cash flow [D] | Terminal value [D] | PV explicit cash flow [D] | PV terminal value [D] |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 32.0% | 18.00% | 146,184.3 | 32,485.4 | 22.22% | 114,295.9 | 2,148,418.9 | 759,134.8 | 881,297.9 |
| B | 25.0% | 12.50% | 81,046.2 | 25,934.8 | 32.00% | 55,687.9 | 1,046,764.7 | 508,483.6 | 429,390.9 |
| C | 18.0% | 9.32% | 30,695.1 | 13,173.8 | 42.92% | 17,714.8 | 332,984.3 | 133,043.7 | 136,592.7 |
| D | 20.0% | 9.32% | 44,223.3 | 18,980.0 | 42.92% | 25,425.2 | 477,917.3 | 180,598.2 | 196,045.3 |

Each going-concern value adds unchanged excess assets of $48,706 and divides by 1,150 million shares. The $12 billion minimum cash reserve and the share count remain judgments, but no filing proves either wrong. The reserve already excludes refundable customer-deposit cash, and 1.15 billion is management’s FQ1 diluted-share assumption.

E’s waterfall independently recomputes to an unfloored **negative $19,847.3 million**:

`30,000 cash + 18,098.5 receivables + 2,074.4 inventory + 12,662 PP&E + 627.8 other assets − 57,510 recorded liabilities − 10,800 purchase obligations − 15,000 additional claims`.

Common equity therefore remains floored at zero.

## Corrections

The final corrections are:

1. Opening operating NWC increases from $7,750 to **$13,049**.
2. `r` decreases from 9.33% to **9.32%**.
3. The operating-capital schedule is reconciled through owner capital and accumulated other reinvestment; it is no longer represented as a GAAP PP&E forecast.
4. Period 1 is labeled a twelve-month outcome judgment rather than an explicitly calendar-weighted forecast.
5. Outcomes, probabilities, terminal margins, A and B’s `R`, excess assets, diluted shares, `L`, tax paths and restructuring recovery assumptions are unchanged.

The most important remaining limitations are factual gaps rather than unresolved refutation findings: no contract-level price floors, HBM product margins, project-level incremental returns, post-FQ1 guidance or exact current diluted share count are disclosed. Those uncertainties are already expressed through separate outcomes and sensitivities.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Opening NWC included a $3,319 capital-grant receivable and $8,618 PP&E payable even though capex is modeled on a cash basis; Micron FY2026 10-K, Notes 8 and 15 pp. 77 and 86. | Confirmed, applied | +$4.08 |
| R2 | Calculation error | The newest Treasury row on the valuation date is 4.91% on 11/24/26, not the model’s 4.92% on 11/23/26; Treasury daily par-yield table. | Confirmed, applied | +$1.20 |
| R3 | Calculation error | Owner capital did not roll by net income less owner cash flow because opening net other liabilities were reset and other reinvestment was not capitalized; reproduced from the model schedule. | Confirmed, applied | +$0.00 |
| R4 | Assumption | Period 1 was not explicitly calendar-weighted across the rest of FY2027 and start of FY2028; only FQ1 FY2027 guidance exists. | Partly confirmed, applied as disclosure | +$0.00 |
| R5 | Assumption | The outcomes were alleged to overlap or omit a material alternative, but their causes separate structural differentiation, contracted oligopoly, industry oversupply, Micron-specific execution and distress. | Rejected | — |
| R6 | Assumption | A/B terminal returns and margins were alleged to lack qualifying moats or segment scale; CMBU/CDBU are 60.6% of revenue and A is explicitly the structural-moat branch, while B relies on current scale. | Rejected | — |
| R7 | Assumption | Excess assets, constant shares, SBC, debt and owner funding were alleged to be mechanically wrong; they follow the required conventions, though the $12 billion cash reserve and 1.15 billion shares remain judgments. | Rejected | — |
| R8 | Assumption | A later financial disclosure was alleged to undermine the outcomes; EDGAR shows no post-10-K financial result and FQ1 reporting is scheduled for December 17. | Rejected | — |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $1,462.25 | $1,468.82 |
| B | $852.53 | $857.90 |
| C | $272.34 | $276.82 |
| D | $365.26 | $369.87 |
| E | $0.00 | $0.00 |

Before applying R1 and R2, the independent recomputation matched every modeled value to the available decimal precision.

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $1,766.38 | $1,264.01 | $1,453.84 | $2,298.24 |
| B | $1,006.55 | $754.64 | $846.86 | $1,247.57 |
| C | $310.21 | $250.56 | $271.66 | $0.00 |
| D | $417.30 | $332.60 | $362.62 | $299.15 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Architectural memory | 0.25 | $1,468.82 |
| B | Contracted oligopoly | 0.40 | $857.90 |
| C | Commodity reset | 0.25 | $276.82 |
| D | Execution displacement | 0.08 | $369.87 |
| E | Restructuring | 0.02 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$809.16** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | A | 0.25 → 0.25 | $1,462.25 → $1,466.40 |
| R1 | B | 0.40 → 0.40 | $852.53 → $856.68 |
| R1 | C | 0.25 → 0.25 | $272.34 → $276.53 |
| R1 | D | 0.08 → 0.08 | $365.26 → $369.45 |
| R2 | A | 0.25 → 0.25 | $1,466.40 → $1,468.82 |
| R2 | B | 0.40 → 0.40 | $856.68 → $857.90 |
| R2 | C | 0.25 → 0.25 | $276.53 → $276.82 |
| R2 | D | 0.08 → 0.08 | $369.45 → $369.87 |