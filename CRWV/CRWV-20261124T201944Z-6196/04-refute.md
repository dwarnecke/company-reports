# CRWV — Refute

The corrected probability-weighted fair value is **$23.02 per share**, down from $26.18. Two findings are applied: the valuation-date Treasury yield lowers `r` to 9.32%, while CoreWeave’s stated use of all unrestricted cash for working capital eliminates the modeled excess cash and reduces `L`. Outcomes and probabilities remain unchanged.

`[S]` = sourced; `[D]` = derived; `[J]` = judgment. Monetary figures are USD millions except per-share amounts.

## Findings

### 1. Discount rate

The model used the November 23 Treasury yield because that was then the newest observation. The Treasury table available at refute retrieval now includes November 24, 2026—the valuation date—with a 10-year par yield of **4.91% [S]**, versus 4.92% on November 23. Damodaran’s latest monthly trailing-12-month adjusted-payout ERP remains **4.41% [S]**. Therefore:

`r = 0.0491 + 0.0441 = 0.0932`, or **9.32% [D]**.

Applying this alone raises A from $98.9403 to $99.1278 and B from $3.6058 to $3.6191; C and D remain floored at zero. Weighted effect: **+$0.0522 per share [D]**. [Treasury, “Daily Treasury Par Yield Curve Rates,” table header and November 23–24 rows](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran Online, November 1 ERP](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm). Retrieved November 24, 2026.

### 2. Excess assets and debt share

The model treated $2,684 as excess assets: $4,122 cash plus $62 marketable securities less a judgmental $1,500 operating reserve. CoreWeave, however, explicitly says its entire $4.2 billion of cash, equivalents and securities is held for working-capital purposes. It also says it expects significant investment, that existing liquidity supports only the next year’s obligations and commitments, and that future investment may require significant debt or equity financing. [CoreWeave Q3 2026 Form 10-Q, Liquidity and Capital Resources, pp. 51–52, and Interest Rate Risk, p. 55](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm). Retrieved November 24, 2026.

The filing does not disclose a precise minimum cash balance, so zero excess is still a conservative judgment rather than a directly reported figure. It is nevertheless better supported than the unexplained $1,500 reserve:

- Excess assets: **$2,684 → $0 [J]**.
- Operating invested capital: `$47,522 debt + $4,025 equity − $0 excess = $51,547 [D]`.
- `L`: `$47,522 / $51,547 = 92.1916% [D]`, replacing 97.2556%.
- Other opening operating capital rises from $7,454 to $10,138 as operating cash enters the operating-capital reconciliation [D].
- TTM ROIC changes mechanically from −0.2106% to **−0.1987% [D]**; this does not drive the forecast.

At the corrected 9.32% rate, this finding reduces A from $99.1278 to $92.0905 and B from $3.6191 to zero. Its weighted effect is **−$3.2070 per share [D]**.

### 3. Independent numerical reconstruction

The TTM baseline was rebuilt as FY2025 plus nine months 2026 less nine months 2025. The annual inputs agree with CoreWeave’s audited statements, and the interim inputs agree with the September 2026 10-Q. [2025 Form 10-K, financial statements pp. 84–89](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [Q3 2026 Form 10-Q, statements pp. 6–12](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm). Retrieved November 24, 2026.

| TTM line | Recomputed amount |
|---|---:|
| Revenue | $9,886 |
| Operating loss | $(76) |
| Net loss | $(2,527) |
| D&A | $5,250 |
| Cash capex | $27,618 |
| Working-capital investment / (release) | $(2,846) |
| SBC | $635 |
| Cash acquisitions | $52 |
| R&D expense | $484 |
| JV/VIE and strategic investments | $1,098 |

The DCF was independently rebuilt in [04-refute-audit.ps1](</C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261124T201944Z-6196/workings/04-refute-audit.ps1>) using decimal arithmetic and repeated discount-factor division. Its known check values $100 discounted one year at 10% at $90.909090909091.

Using the model’s original inputs:

- Original period-1 owner cash flows reproduce at $(530.6), $(2,146.8) and $(6,134.5) for A–C [D].
- Original period-10 owner cash flows reproduce at $5,260.6, $519.3 and $(2,386.2) [D].
- Explicit and terminal present values reproduce exactly to displayed precision.
- Every annual operating balance sheet has a zero balance check.
- Period-11 net investment is exactly `(g / R) × NOPAT`.
- Discounting uses period-end timing.
- Probabilities sum to 1.00 without rescaling.
- SBC remains an expense and is not added back.

No arithmetic, copying, discount-timing or terminal-value error was reproduced.

### 4. Outcomes and probabilities

The four outcomes remain causally distinct:

- A requires scale and operating know-how to become a lasting barrier.
- B assumes contracts remain viable but customers and competitors capture excess returns.
- C assumes deployment or renewal economics fail while the operating company retrenches.
- D requires that funding or contract cash flows fail before retrenchment can protect common equity.

Thus B and C are not merely different numerical tails of A, and C differs from D by whether creditors take control. No unsupported fifth cause was found. The unchanged probabilities—0.25, 0.40, 0.25 and 0.10—remain judgments, but their rationales do not contradict the evidence.

The SEC company page showed the November 12 10-Q as the latest non-insider filing at retrieval. CoreWeave’s November 23 release only announced conference participation and supplied no new financial or operating evidence. [SEC CoreWeave filing page](https://www.sec.gov/edgar/browse/?CIK=1769628&owner=exclu); [CoreWeave, “CoreWeave to Participate in the 2026 UBS Global Technology and AI Conference”](https://investors.coreweave.com/news/news-details/2026/CoreWeave-to-Participate-in-the-2026-UBS-Global-Technology-and-AI-Conference/default.aspx). Retrieved November 24, 2026.

### 5. Moat and terminal return

The moat objection is rejected rather than applied.

Evidence for a current barrier includes more than 1.7 GW of active power, 4.6 GW contracted, rapid deployment of new hardware, and an integrated infrastructure, storage, orchestration and runtime stack. Evidence against durability is equally direct: CoreWeave says switching costs may be relatively low after committed contracts expire, and competitors have greater resources and can bundle competing services. [CoreWeave Q3 results, operating highlights](https://investors.coreweave.com/news/news-details/2026/CoreWeave-Reports-Strong-Third-Quarter-2026-Results/); [Q3 2026 Form 10-Q, platform description pp. 46–47 and risk factors pp. 71 and 76](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm). Retrieved November 24, 2026.

That tension was already represented correctly:

- The current barrier is outcome-dependent rather than universally structural.
- Only A assumes it becomes structural beyond period 10.
- B explicitly represents the same company without a persistent moat.
- CoreWeave has one reportable segment, so A’s assumed barrier is not confined to an immaterial segment.
- A’s `R = 15%` is close to Damodaran’s 14.92% normalized nonfinancial-market ROIC and well below the 37.44% Computer Services benchmark. [Damodaran, “Return on Capital by Sector (US),” January 2026 data, Computer Services and Total Market excluding financials](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html). Retrieved November 24, 2026.

Software-workflow captivity is not demonstrated today and cannot independently support `R > r`; however, A also rests on existing scale and operating know-how, with durability uncertainty isolated in A’s probability. Setting `R = r` in A would erase the outcome’s defining cause without evidence that the cause is impossible.

### 6. Margins, fade and reinvestment

The period-10 margins remain evidence-compatible judgments:

- A’s 22% is below CoreWeave’s illustrative mid-20% stabilized contribution margin and far below Google Cloud’s 36.21% Q3 2026 segment operating margin.
- B’s 14% is below DigitalOcean’s 17.42% and Equinix’s 20.05% FY2025 operating margins.
- C’s 6% approximates CoreWeave’s 5.65% Q3 2026 GAAP operating margin.

CoreWeave’s contribution margin is not the same as operating margin, so it is only directional support for A. [CoreWeave September 2026 investor presentation, slide 29](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000429/crwv2026convertpresentat.htm); [Alphabet Q3 2026 Form 10-Q, segment table](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm); [DigitalOcean 2025 Form 10-K, results of operations](https://www.sec.gov/Archives/edgar/data/1582961/000158296126000019/docn-20251231.htm); [Equinix 2025 Form 10-K, consolidated operations](https://www.sec.gov/Archives/edgar/data/1101239/000110123926000032/eqix-20251231.htm). Retrieved November 24, 2026.

Holding the period-3 operating margin, capex, D&A and NWC ratios thereafter materially reduces A but does not establish that the modeled fade is wrong. The final sensitivity is $32.24 for A and zero for B and C.

### 7. Shares, debt and funding limitations

The 614.125724 million share count remains unchanged. It consists of 556.125724 million October 30 basic shares plus the rounded September 30 disclosure of 23 million options, 31 million RSUs/RSAs and 4 million warrants. The 100 million convertible-note shares remain excluded because the associated principal stays in debt. [Q3 2026 Form 10-Q, cover p. 1 and Note 13 pp. 43–44](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm). Retrieved November 24, 2026.

The one-month date mismatch and lack of a treasury-stock adjustment are real limitations, but the filing does not provide an award roll-forward sufficient to prove a different count. No correction is made.

Opening financing debt of $47,522 correctly comprises $46,873 carrying debt and $649 finance leases; operating leases remain operating. Debt principal was $47,505, with $10,974 contractually due in 2027. [Q3 2026 Form 10-Q, Note 8 pp. 25–27 and Note 10 pp. 30–35](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm). Retrieved November 24, 2026.

Fixed shares, owners funding shortfalls and refinancing existing debt are mandated model conventions. They are economically demanding—especially in C—but are not refute-stage errors.

## Corrections

The final corrected constants are:

- Valuation date: November 24, 2026.
- `r`: **9.32% [D]** = 4.91% Treasury [S] + 4.41% ERP [S].
- Shares: **614.125724 million [D/J]**.
- Excess assets: **$0 [J]**.
- Opening debt: **$47,522 [D]**.
- Operating invested capital: **$51,547 [D]**.
- `L`: **92.1916% [D]**.
- Probabilities: unchanged [J].

Corrected DCF reconciliation:

- A: PV of periods 1–10 $16,553.1 plus PV of terminal value $40,002.0, with no excess assets, produces $56,555.1 of equity and **$92.0905 per share [D]**.
- B: PV of periods 1–10 $(4,581.9) plus PV of terminal value $3,355.0 produces $(1,226.9), or **$(1.9979) unfloored and $0.00 floored [D]**.
- C: PV of periods 1–10 $(27,133.5) plus PV of terminal value $(12,159.4) produces **$(63.9818) per share unfloored and $0.00 floored [D]**.
- D remains **$0.00 [J]** because no reliable collateral or reorganization evidence establishes recovery for common equity after secured and operating claims.

The total correction is **−$3.1548 per share**, taking the weighted value from $26.1774 to **$23.0226**, displayed as **$23.02 [D]**.

## Final tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | Treasury’s valuation-date row reports 4.91%, superseding the model’s November 23 4.92% input; Treasury daily par-yield table, November 23–24 rows, retrieved November 24, 2026. | Confirmed, applied | **+$0.05** |
| R2 | Assumption | The $2,684 excess-asset classification conflicts with CoreWeave’s statement that cash and securities are held for working capital and its disclosed financing needs; Q3 2026 10-Q pp. 51–55, retrieved November 24, 2026. | Partly confirmed, applied | **−$3.21** |
| R3 | Calculation error | Independent decimal reconstruction from the 2025 10-K and Q3 2026 10-Q reproduces the original owner cash flows, discounting, terminal values and per-share results, with zero balance-sheet differences. | Rejected | $0.00 |
| R4 | Assumption | A’s `R > r` is not disproved because existing scale and operating know-how are outcome-dependent barriers and only A assumes they become structural; Q3 results, 10-Q risk factors and Damodaran ROIC data. | Rejected | $0.00 |
| R5 | Assumption | Period-10 margins and fades remain within the cited CoreWeave, Google Cloud, DigitalOcean and Equinix benchmarks; the pre-fade test shows sensitivity but not contrary evidence. | Rejected | $0.00 |
| R6 | Assumption | The four outcomes have distinct causes, their probabilities sum to one, and no later filing or release resolves or contradicts them; SEC filing page and CoreWeave IR news through November 24, 2026. | Rejected | $0.00 |
| R7 | Assumption | The mixed-date diluted-share count is imprecise, but available equity-award disclosures do not establish a corrected count; Q3 2026 10-Q cover and Note 13. | Rejected | $0.00 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Durable Platform | $98.94 | $98.94 |
| B — Contracted Operator | $3.61 | $3.61 |
| C — Capacity Reset | $0.00, unfloored $(59.07) | $0.00, unfloored $(59.07) |
| D — Creditor Restructuring | $0.00 | $0.00 |
| **Probability-weighted** | **$26.18** | **$26.18** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $114.95 | $76.05 | $43.53 | $32.24 |
| B | $0.00 | $0.00 | $0.00 | $0.00 |
| C | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Durable Platform | 0.25 | $92.09 |
| B | Contracted Operator | 0.40 | $0.00 |
| C | Capacity Reset | 0.25 | $0.00 |
| D | Creditor Restructuring | 0.10 | $0.00 |
| — | **Probability-weighted fair value** | **1.00** | **$23.02** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.25 → 0.25 | $98.94 → $99.13 |
| R1 | B | 0.40 → 0.40 | $3.61 → $3.62 |
| R2 | A | 0.25 → 0.25 | $99.13 → $92.09 |
| R2 | B | 0.40 → 0.40 | $3.62 → $0.00 |