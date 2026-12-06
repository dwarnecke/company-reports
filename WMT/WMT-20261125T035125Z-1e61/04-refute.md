# Walmart Inc. (Nasdaq: WMT) — refute stage

The base valuation survives independent reconstruction: **probability-weighted fair value remains $36.57 per share**. One calculation error was reproduced and corrected: the pre-fade sensitivity held segment margins rather than consolidated operating margin, allowing changing segment mix to alter the company-wide margin. This affects only that sensitivity, not any base outcome, probability, or weighted value.

All amounts are USD millions except per-share figures and percentages. The valuation date is November 24, 2026. Figures are derived or judgments unless identified as sourced. All external sources were retrieved November 24, 2026.

## Sources checked

- **S1 — Walmart Inc., [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm):** Item 1 pp. 6–10; Item 1A pp. 13–25; income statement p. 52; cash-flow statement pp. 56–57; debt and liquidity pp. 43–44.
- **S2 — Walmart Inc., [Q3 FY2027 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm):** guidance p. 5; income statement pp. 7–8; balance sheet p. 9; cash flow p. 10; segment results pp. 11–14; ROI pp. 17–18.
- **S3 — Walmart Inc., [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm):** Note 4 pp. 9–10; liquidity, ratings and trapped-cash discussion pp. 24–26.
- **S4 — Walmart Inc., [Q3 FY2027 management-call transcript](https://stock.walmart.com/_assets/_6eff40d47b6de9e4a6d86158aa985c07/walmart/db/938/10001/transcript_management_call/Earnings_Transcript_%28FY27_Q3%29.pdf):** pp. 3, 6, 8–12 and 17–18.
- **S5 — U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve):** November 24, 2026 row and methodology note.
- **S6 — Aswath Damodaran, NYU Stern, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm):** November 1, 2026 trailing-12-month adjusted-payout implied premium.
- **S7 — Target Corp., [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/27419/000002741926000016/tgt-20260131.htm):** MD&A p. 26, especially store fulfillment.
- **S8 — Costco Wholesale Corp., [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm):** business p. 5 and membership-fee discussion p. 26.
- **S9 — Kroger Co., [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/56873/000110465926037723/kr-20260131x10k.htm):** MD&A pp. 25–26 and Note 19, including automated-fulfillment charges.
- **S10 — Symbotic Inc., [October 29, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1837240/000119312526437874/d182210d8k.htm):** Item 1.01, Walmart automation commitment.
- **S11 — Walmart Inc., [“Walmart’s Black Friday Deals Continue. Meta’s Muse Can Now Shop Them, Too.”](https://corporate.walmart.com/news/2026/11/black-friday-deals-with-meta-muse):** November 24, 2026 release, product description.
- **S12 — Costco, Target and Kroger filings above:** used only as operating analogs, not to set Walmart’s forecast values or probabilities.

Because the valuation and retrieval dates are the same, there is no later post-valuation period to investigate. S11 is the only same-day operating development found that directly touches a modeled driver.

## Independent numerical reconstruction

The independent calculation is recorded in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261125T035125Z-1e61/workings/04-refute-recompute.ps1). It does not source the model script. It uses `[decimal]` arithmetic, starts with a successful `2 + 2 = 4` check, builds discount factors by repeated division, independently rolls every operating balance sheet, and checks every balance-sheet difference at zero. The corrected model script is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/WMT/WMT-20261125T035125Z-1e61/workings/03-model-dcf.ps1).

### Discount rate and probability

The Treasury’s November 24 row reports a sourced nominal 10-year par yield of **4.91%**. Damodaran’s November 1 update reports a sourced trailing-12-month adjusted-payout implied U.S. equity-risk premium of **4.41%**. Their unrounded decimal sum is:

`r = 0.0491 + 0.0441 = 0.0932`, or **9.3200%**.

The outcome probabilities recompute to exactly:

`0.30 + 0.45 + 0.20 + 0.04 + 0.01 = 1.00`.

### Trailing baseline

The TTM bridge is FY2026 plus nine months ended October 31, 2026 less the comparable prior nine months, using S1 and S2.

| Recomputed line | Amount | Status and bridge |
|---|---:|---|
| Revenue | 745,179 | Derived: 713,163 + 554,523 − 522,507 |
| Operating income | 33,354 | Derived: 29,825 + 24,646 − 21,117 |
| Net income to Walmart common | 20,878 | Derived: 21,893 + 16,641 − 17,656 |
| D&A | 15,504 | Derived: 14,203 + 11,763 − 10,462 |
| Capex | 30,636 | Derived: 26,642 + 22,621 − 18,627 |
| Working-capital investment | 1,106 | Derived from the filed cash-flow working-capital components |
| Cash acquisitions | 1,007 | Derived: 53 + 998 − 44 |
| Cash from operations | 43,549 | Derived: 41,565 + 29,436 − 27,452 |
| Net borrowing | 11,152 | Derived from short-term borrowing changes, debt issuance and repayments |
| Owner cash flow before borrowing | 3,633 | Derived: 20,878 + 15,504 − 30,636 − 1,106 − 1,007 |
| Owner cash flow after borrowing | 14,785 | Derived: 3,633 + 11,152 |

These reproduce the research baseline and the model’s starting history. TTM SBC cannot be independently reconstructed because S2 does not separately report nine-month SBC. In the forecast, SBC is a judgmental revenue ratio included in SG&A and is never added back to owner cash flow.

### Period 1

The common FY2027 bridge is **$754,819**, versus annualized latest-quarter revenue of `4 × $188,835 = $755,340`. Its implied estimated Q4 growth is **5.056%**, consistent with management’s sourced 4.9%–5.2% constant-currency FY2027 net-sales guidance. Management also guided to 8.0%–8.6% adjusted operating-income growth, a 23.5%–24.5% tax rate and capex near 4% of sales. [S2, p. 5.]

Period 1 is not FY2027: it runs from November 24, 2026 to November 24, 2027 and combines the remainder of FY2027 with most of FY2028. Therefore the outcome-specific period-1 revenue of $790,793 in O1, $781,104 in O2, $768,381 in O3 and $766,561 in O4 does not conflict with the FY2027 guidance bridge. Cash movements after October 31 are not invented; the opening balance sheet remains the October 31 balance sheet, with the following 24 days included in period 1.

### Owner cash flow, discounting and terminal value

| ID | P1 owner CF | P10 owner CF | PV of P1–P10 | PV of terminal value | Excess assets | Recomputed value/share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 14,940 | 35,941 | 153,567 | 257,868 | 4,445 | 52.2988 |
| O2 | 14,144 | 23,762 | 117,786 | 167,701 | 4,445 | 36.4603 |
| O3 | 10,287 | 14,929 | 60,242 | 83,647 | 4,445 | 18.6537 |
| O4 | 10,145 | 13,846 | 53,605 | 89,084 | 4,445 | 18.5027 |
| O5 | — | — | — | — | — | 0.0000 |

Each owner-cash-flow row was rebuilt as:

`net income to common + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

SBC remains in SG&A. Interest is charged on opening debt. Net borrowing is `L × net investment`, with `L = 37.5860%`. Cash flows are discounted from their annual period-end dates.

The terminal calculations also reproduce exactly:

| ID | P11 NOPAT | g | R | Required P11 net investment | Recomputed `(g/R) × NOPAT` |
|---|---:|---:|---:|---:|---:|
| O1 | 48,582 | 3.50% | 15.40% | 11,041.307 | 11,041.307 |
| O2 | 36,211 | 3.00% | 12.00% | 9,052.719 | 9,052.719 |
| O3 | 22,723 | 2.00% | 9.32% | 4,876.138 | 4,876.138 |
| O4 | 23,180 | 2.00% | 10.50% | 4,415.189 | 4,415.189 |

Every operating balance sheet balances to zero in every period, and the independently accumulated weighted value rounds to **$36.57**.

## Outcome challenge

O1, O2 and O3 are not merely bull, base and bear versions of one growth assumption. They turn on mutually exclusive economic states:

- O1 requires the customer–merchant–advertiser feedback loop and outcome-dependent network positions to become durable.
- O2 requires the core scale and membership moats to persist while the new ecosystem remains auxiliary.
- O3 requires automation, fulfillment or commerce-media economics to fail without destroying the going concern.
- O4 requires an external binding structural remedy affecting activities that would otherwise remain viable.
- O5 requires financing failure and a creditor restructuring; liquidation is already a tail within this branch.

This is sufficient causal separation. Recession, tariff pressure, claims expense and ordinary regulation remain conditions within the outcomes. The 0.01 restructuring probability is supported only as a remote terminal branch; Walmart’s current operating cash flow, ratings and capital-market access are strong counterevidence. No evidence supports deleting it or increasing it.

Walmart’s November 24 Meta Muse release is relevant to agentic-commerce risk. It establishes that a third-party AI agent can use Walmart’s Agent Gateway to search, build a basket and complete a purchase while Walmart controls product matching and checkout. It provides no adoption, retention, advertising, margin or return data. It therefore demonstrates a technical response but does not resolve whether agentic commerce strengthens O1, remains neutral in O2, or disintermediates advertising and customer access in O3. No probability change is justified.

## Moat and terminal-return challenge

The moat classifications also survive:

- Purchasing and distribution scale is already present across the whole company and can support consolidated economics.
- Target’s disclosure that most sales are fulfilled through stores and two-thirds of its digital sales use same-day options confirms that store fulfillment is replicable. This argues against making Walmart’s store network automatically structural, but research already classified it as outcome-dependent. [S7, p. 26.]
- Costco’s 92.3% U.S./Canada renewal rate and 75.2% executive-member share of sales demonstrate the potential strength of a membership model, but do not prove undisclosed Sam’s or Walmart+ retention. [S8, pp. 5 and 26.]
- Commerce media and customer data remain outcome-dependent because Walmart still does not disclose their contribution margin, retention or invested capital.

O1’s `R = 15.40%` uses Walmart’s current reported ROI only as a benchmark. Walmart explicitly defines that ROI as a non-GAAP return on average existing invested capital, not the incremental return on new capital. [S2, pp. 17–18.] That makes 15.40% uncertain, but not disproven: O1 specifically assumes the network and commerce-media positions become durable and large within Walmart U.S., while the whole-company scale barrier remains.

O2’s 12.00% and O4’s 10.50% rely on whole-company purchasing/distribution scale as well as membership—not on Sam’s alone. O3 correctly sets `R = r` because its outcome-dependent strategic positions fail. No above-`r` terminal return rests solely on a good product, market share, cash balance or spending.

## Economic challenge

Kroger’s sourced $2.5 billion fulfillment-network impairment proves that grocery automation can under-earn and supports O3. It does not establish that Walmart’s different, store-centered architecture will suffer the same result. Symbotic’s disclosed commitment establishes capital exposure but not Walmart’s project returns. The model properly places that uncertainty in O1–O3 instead of treating either success or failure as established. [S9, pp. 25–26; S10, Item 1.01.]

Explicit period-10 net investment is $9,716 in O1, $10,959 in O2, $4,285 in O3 and $7,153 in O4, while terminal net investment follows the required `g/R × NOPAT` formula. The resulting step into period 11 is economically material, especially in O4, but it is not an arithmetic error: the terminal formula governs terminal reinvestment. The held-ratio sensitivity exposes the consequence of extending pre-fade capex, D&A and working-capital ratios instead.

The $4,445 excess-asset figure remains a disclosed proxy rather than a verified October 31 carrying value. It starts with the sourced July 31 fair-value portfolio of $4,867, subtracts the subsequent-quarter investment loss of $349 and strategic-sale proceeds of $73. [S3, Note 4; S2, cash-flow and investment-gain tables.] Purchases, carrying values on sold assets and other non-cash changes are not separately available. No primary source establishes a better October value, so replacing the proxy would substitute one unsupported judgment for another. All opening cash remains treated as operating or potentially trapped, leaving excess cash at zero.

## Correction applied

The model’s original “ratios held at the pre-fade year” sensitivity froze each segment’s period-4 operating margin. As segment revenue mix continued changing, consolidated operating margin did not remain fixed. The instruction is singular and company-wide: hold “its margin” along with capex, D&A and working-capital ratios.

The corrected sensitivity therefore:

1. Stores consolidated period-4 operating margin.
2. Applies that margin to consolidated revenue in periods 5–10.
3. Continues to hold period-4 capex, D&A and working-capital ratios.
4. Leaves the other-reinvestment path and all base cases unchanged.

The correction changes the held-ratio sensitivities by **+$0.07 O1, +$0.04 O2, +$0.04 O3 and −$0.01 O4**. Since none of these sensitivity values enters the base probability-weighted valuation, its signed effect on weighted fair value is **$0.00 per share**.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The pre-fade test held segment margins, allowing consolidated margin to drift with mix; reproduced in the model script and corrected to hold period-4 consolidated margin. | **Confirmed — applied** | **$0.00/share** |
| R2 | Assumption | The outcomes might overlap or omit a separate recession/legal case; the weigh-stage definitions instead separate ecosystem state, binding remedy and creditor failure, while broad shocks are conditions. S1–S4. | **Rejected** | $0.00/share |
| R3 | Assumption | The November 24 Meta Muse launch might require probability changes; it establishes an agentic checkout connection but supplies no adoption or economic evidence. S11, product description. | **Rejected** | $0.00/share |
| R4 | Assumption | Above-`r` terminal returns might rest on unproven or undersized moats; O1–O4 with excess returns also rely on whole-company scale, while O3 uses `R = r`. Walmart’s ROI is only a benchmark and remains a disclosed limitation. S1 Item 1; S2 pp. 17–18; S7–S8. | **Rejected** | $0.00/share |
| R5 | Assumption | Period 1 might conflict with guidance or the latest run rate; the $754,819 FY2027 bridge implies 5.056% Q4 growth and is within 0.1% of latest-quarter annualized revenue. S2 pp. 5 and 7–8. | **Rejected** | $0.00/share |
| R6 | Assumption | The terminal reinvestment step might be a formula error; all outcomes exactly use `(g/R) × P11 NOPAT`, and the different explicit P10 investment reflects forecast-versus-terminal economics rather than miscalculation. | **Rejected** | $0.00/share |
| R7 | Assumption | Excess assets of $4,445 might be overstated or understated; it is an explicitly limited July-to-October proxy, and no filed October portfolio value supports a different figure. S2 cash-flow/investment tables; S3 Note 4. | **Rejected** | $0.00/share |
| R8 | Assumption | Owner cash flow might add SBC back, omit financing or fail to fund losses; reconstruction confirms SBC remains expensed, opening-debt interest is charged, borrowing follows `L`, and owners fund remaining shortfalls without share issuance. | **Rejected** | $0.00/share |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Flywheel compounds | $52.30 | $52.2988 → **$52.30** |
| O2 — Scale endures | $36.46 | $36.4603 → **$36.46** |
| O3 — Ecosystem stalls | $18.65 | $18.6537 → **$18.65** |
| O4 — Regulatory fracture | $18.50 | $18.5027 → **$18.50** |
| O5 — Balance restructuring | $0.00 | **$0.00** |
| **Probability-weighted** | **$36.57** | **$36.57** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $63.83 | $44.18 | $46.66 | **$47.17** |
| O2 | $43.58 | $31.30 | $31.67 | **$35.80** |
| O3 | $21.57 | $16.38 | $15.72 | **$13.71** |
| O4 | $21.91 | $15.94 | $15.44 | **$14.57** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Flywheel compounds | 0.30 | $52.30 |
| O2 | Scale endures | 0.45 | $36.46 |
| O3 | Ecosystem stalls | 0.20 | $18.65 |
| O4 | Regulatory fracture | 0.04 | $18.50 |
| O5 | Balance restructuring | 0.01 | $0.00 |
| **Total / weighted value** |  | **1.00** | **$36.57** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---|
| R1 | O1 | 0.30 → 0.30 | Base $52.30 → $52.30; held-ratio sensitivity **$47.10 → $47.17** |
| R1 | O2 | 0.45 → 0.45 | Base $36.46 → $36.46; held-ratio sensitivity **$35.76 → $35.80** |
| R1 | O3 | 0.20 → 0.20 | Base $18.65 → $18.65; held-ratio sensitivity **$13.67 → $13.71** |
| R1 | O4 | 0.04 → 0.04 | Base $18.50 → $18.50; held-ratio sensitivity **$14.58 → $14.57** |