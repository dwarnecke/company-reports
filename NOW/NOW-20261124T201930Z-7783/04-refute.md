# Refute — ServiceNow, Inc. (NYSE: NOW)

Valuation date: November 24, 2026. Units are USD millions except per-share amounts and rates. `[S]` means sourced, `[D]` derived, and `[J]` judgment. All sources were retrieved November 24, 2026.

## Findings

Two reproducible calculation errors were found. Only the first changes valuation:

1. The model calculated `L` as debt divided by debt plus book equity, even though its stated invested-capital definition was debt plus equity less excess assets. Correcting `L` from 36.4888% to 60.5768% increases probability-weighted value by $1.44 per share, from $50.95 to $52.39.
2. Historical ROIC used December 31, 2025 as opening capital for a TTM period beginning October 1, 2025. Using September 30, 2025 raises derived historical ROIC from 14.42% to 15.68%, but does not change any terminal `R` or valuation.
3. The model omitted an explicit trailing owner-cash-flow check. Adding it shows normalized TTM owner cash flow of negative $2,525.5, principally because the period includes $10,263 of acquisitions and strategic investments. This does not alter a forward valuation that already treats the acquisition wave as exceptional.

The outcome set, probabilities, moat allocation, period-1 bridge, terminal margins, terminal reinvestment and other model mechanics survived the remaining challenges.

### R1 — Debt share

The September 2026 balance sheet reports:

- Financing debt: `$2,086 short-term + $5,438 long-term = $7,524` [S].
- Book equity: `$13,096` [S].
- Cash and investments: `$2,393 + $2,214 + $2,354 + $2,050 = $9,011` [S].
- Minimum operating cash: `5% × $16,232 FY2026 revenue = $811.6` [J/D].
- Excess assets: `$9,011 − $811.6 = $8,199.4` [D].

Thus:

```text
Invested capital = debt + equity − excess assets
                 = 7,524 + 13,096 − 8,199.4
                 = 12,420.6

Correct L = 7,524 / 12,420.6 = 60.5768%
Model L   = 7,524 / (7,524 + 13,096) = 36.4888%
```

The model’s denominator omitted the same excess assets that it had removed from invested capital for ROIC and separately added to equity value. That is a formula inconsistency, not a different supported capital definition. Balance-sheet inputs come from [ServiceNow, Q3 2026 Form 10-Q, condensed balance sheet p. 1 and Note 11 pp. 18–20](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

The correction raises value because the stage convention assigns a larger share of net investment to borrowing. Higher interest partly offsets that benefit, and negative net investment produces larger proportional debt repayment. It is not a claim that lenders would necessarily maintain 60.58% financing indefinitely; it is the result of applying the stage’s prescribed formula consistently.

### R2 — Historical ROIC timing

The TTM operating figures end September 30, 2026, so opening invested capital must be measured at September 30, 2025 rather than December 31, 2025.

At September 30, 2025:

- Debt was $1,491 [S].
- Equity was $11,301 [S].
- Cash and investments were `$2,725 + $2,686 + $4,266 + $1,508 = $11,185` [S].
- TTM revenue then was $12,667 [D], making minimum operating cash $633.35 [J/D].
- Opening excess assets were $10,551.65 [D].
- Opening invested capital was `$1,491 + $11,301 − $10,551.65 = $2,240.35` [D].

These balance-sheet amounts are from [ServiceNow, Q3 2025 Form 10-Q, condensed balance sheet p. 1](https://www.sec.gov/Archives/edgar/data/1373715/000137371525000309/now-20250930.htm).

```text
TTM NOPAT = $1,493 × (1 − 23%) = $1,149.61
Average invested capital = ($2,240.35 + $12,420.60) / 2 = $7,330.48
Correct historical ROIC = $1,149.61 / $7,330.48 = 15.6826%
```

The corrected figure remains distorted by acquisition timing: substantial Armis and Veza capital entered during the TTM period. It is a historical benchmark, not an assumed future return. O1’s 15% `R` remains just below it; O2’s 12% and O4’s 11% remain more conservative. No `R` changes.

### R3 — Trailing owner cash flow

The reported TTM baseline was independently reproduced as FY2025 plus nine months 2026 less nine months 2025:

| Line | Recomputed |
|---|---:|
| Revenue | $15,431 |
| Operating income | $1,493 |
| Net income | $1,445 |
| D&A | $1,267 |
| Capex | $584 |
| Working-capital investment | $428 |
| SBC expense | $2,340 |
| Operating cash flow | $5,334 |

The financial-statement inputs are in [ServiceNow, Q3 2026 Form 10-Q, income statement pp. 2–3 and cash-flow statement p. 6](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm) and [ServiceNow, FY2025 Form 10-K, financial statements pp. 71–74](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm).

A normalized-net-income check removes the $367 strategic-investment gain and adds back $218 of acquisition costs, $188 of severance and $37 of contract-termination costs at the model’s 23% tax rate. It does not add back SBC.

```text
Normalized NI = 1,445 − 367 × 77% + (218 + 188 + 37) × 77%
              = 1,503.52 [D/J]

Other reinvestment = 10,036 acquisitions + 227 strategic investments
                   = 10,263 [D]

Net borrowing = 3,943 + 3,991 − 4,000 + 4,529 − 2,484
              = 5,979 [D]

TTM owner cash flow
= 1,503.52 + 1,267 − 584 − 428 − 10,263 + 5,979
= negative $2,525.48 [D/J]
```

Using reported rather than normalized net income gives negative $2,584. The result establishes how acquisition- and financing-heavy the TTM period was; it is not a steady-state cash-flow estimate.

### Outcomes and probabilities

No outcome or probability change is supported.

- O1, O2 and O3 are separated by distinct moat states: the strategic control-plane position becomes durable, only present customer captivity survives, or switching costs themselves erode.
- O4 requires a separate legal cause—lasting federal procurement exclusion—not simply weaker operating numbers. ServiceNow disclosed a board finding of policy violations, a DOJ investigation and notification of the Army Suspension and Debarment Office, while a federal channel partner represented 12% of revenue. No charge, suspension or debarment was disclosed. [ServiceNow Q3 2026 Form 10-Q, Notes 2 and 18, pp. 8 and 27–28](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm). FAR 9.405 confirms that a listed contractor generally cannot receive federal contracts absent a compelling reason. [Federal Acquisition Regulation 9.405(a)–(b)](https://www.acquisition.gov/far/9.405).
- O5 requires failed refinancing or restructuring and remains separate under the stage rule even though severe moat erosion could precede it. Present operating cash generation, securities and staggered senior-note maturities contradict treating it as more than a remote tail.
- Recession, currency, pricing pressure, acquisition underperformance and isolated security events remain conditions within the outcomes rather than independent causes.

The probabilities still sum exactly to `0.35 + 0.40 + 0.20 + 0.04 + 0.01 = 1.00`.

Because the valuation date and retrieval date are both November 24, 2026, there is no post-valuation interval to search. The latest material periodic filing remained the October 28 Q3 Form 10-Q; no later evidence changes an outcome.

### Moat test

The terminal-moat allocation survives.

- **Customer captivity:** ServiceNow reported 98% renewal, typical three-year subscription duration and 680 customers with more than $5 million of ACV. The renewal definition does not capture ordinary downsells, limiting evidence of pricing power, but it does support low outright customer loss. [ServiceNow Q3 2026 Form 10-Q, MD&A “Renewal rate,” pp. 31–33](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).
- **Strategic position:** O1 is conditional on third-party agents repeatedly using ServiceNow’s workflow context, permissions and actions. Current evidence—$29.7 billion RPO, $13.65 billion cRPO, a $1.7 billion management AI-ACV target and announced integrations—supports the possibility but does not establish control of a standard. Its uncertainty is already isolated in O1’s 0.35 probability. [ServiceNow, “Third Quarter 2026 Financial Results,” Exhibit 99.1, pp. 1–3](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000095/erq3fy262.htm).
- **Competitive counterevidence:** ServiceNow describes the market as fragmented, rapidly evolving and having low entry barriers, and names Microsoft, Oracle, SAP, Salesforce and Workday among competitors. This supports O2 and O3 rather than disproving the outcome structure. [ServiceNow FY2025 Form 10-K, Item 1 “Competition” and Item 1A, pp. 18 and 24–31](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm).
- **Public-sector position:** O4 expressly removes the regulatory moat. Its terminal `R` rests only on surviving commercial customer captivity, not FedRAMP status.
- No cost-and-scale moat is used, and O3 correctly sets `R = r`.

The moats supporting O1 and O2 cover the whole platform; O4’s commercial installed base represents the large majority of the company after excluding the disclosed 12% federal channel concentration. They are therefore large enough to gate `R` above `r`.

### Economics and terminal checks

The discount rate is correct:

```text
r = 4.91% + 4.41% = 9.32%
```

The 4.91% input is the November 24, 2026 nominal ten-year par yield from the [U.S. Treasury daily curve, November 24 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve). The 4.41% input is Damodaran’s November 1, 2026 trailing-twelve-month adjusted-payout implied U.S. ERP from [“Equity Risk Premiums,” homepage ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The period-1 bridge also reproduces. Management guided to $15,780–$15,790 of FY2026 subscription revenue and $4,245–$4,255 for Q4; the model uses both midpoints. Professional-services revenue of $120 in Q4 is a judgment anchored to Q3’s $118. [ServiceNow Q3 2026 earnings release, guidance pp. 5–6](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000095/erq3fy262.htm). Period 1 comprises 37 days of Q4 2026 plus 328 days of FY2027.

The corrected valuation audit is:

| ID | P1 revenue | P1 owner CF | PV of P1–P10 owner CF | P11 NOPAT | P11 net investment | P11 owner CF | Terminal value | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $18,937.51 | $1,609.47 | $27,344.00 | $8,737.03 | $1,747.41 | $7,715.89 | $122,086.92 | $50,080.99 |
| O2 | $18,362.08 | $1,433.78 | $16,630.82 | $4,879.91 | $1,016.65 | $4,239.39 | $62,161.16 | $25,498.99 |
| O3 | $17,337.01 | $1,065.35 | $2,458.48 | $1,374.55 | $294.97 | $1,068.12 | $14,591.84 | $5,985.68 |
| O4 | $17,053.31 | $746.94 | $7,879.53 | $2,849.28 | $647.56 | $2,372.21 | $34,783.16 | $14,268.32 |

Every terminal investment was independently checked:

- O1: `3% / 15% × $8,737.03 = $1,747.41`.
- O2: `2.5% / 12% × $4,879.91 = $1,016.65`.
- O3: `2% / 9.32% × $1,374.55 = $294.97`.
- O4: `2.5% / 11% × $2,849.28 = $647.56`.

Period-10 revenue growth is 3.98%, 3.49%, 2.98% and 2.99%, respectively, each within one percentage point of its terminal `g`.

The margin benchmarks also hold as judgments:

- Salesforce reported a 20.5% Q2 FY2027 GAAP operating margin and guided to 20.1% for FY2027. [Salesforce, “Second Quarter Fiscal 2027 Results,” highlights and guidance](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm).
- Adobe reported FY2025 revenue of $23,769 and operating income of $8,706, a derived 36.63% GAAP margin. [Adobe FY2025 Form 10-K, consolidated statement of income p. 48](https://www.sec.gov/Archives/edgar/data/796343/000079634326000003/adbe-20251128.htm).

O1’s 26% terminal margin lies between those peers; O2’s 19% and O4’s 16% are below Salesforce; O3’s 10% is anchored to ServiceNow’s FY2026 GAAP guidance. A peer range does not prove the margins will occur, but it defeats the objection that they are outside demonstrated scaled-software economics.

All forty forecast balance sheets balance to less than $0.000001. Because other operating assets and equity are plugs, this confirms arithmetic consistency rather than independently validating those balances. SBC remains expensed, no SBC addback enters owner cash flow, investment income is excluded while excess investments are added separately, and shortfalls remain owner-funded without share issuance.

O5 was also reproduced: gross recovery of $11,303.7 less $1,130.4 of wind-down costs gives $10,173.3 against $18,734 of creditor claims, or negative $8,560.7 and negative $8.21 per share before the zero floor. The recovery rates remain judgments because no close listed-SaaS liquidation appraisal exists.

The complete independent calculation is in [04-refute-recompute.ps1](</C:/Users/Dylan/projects/company-reports/NOW/NOW-20261124T201930Z-7783/workings/04-refute-recompute.ps1>). It uses decimal arithmetic, repeated multiplication for discount factors, a known-value check of `$100 / 1.10 / 1.10 = $82.6446`, and no reverse DCF.

## Corrections

The following corrections are applied:

- `L` changes from 36.4888% to 60.5768%.
- Historical ROIC changes from 14.42% to 15.68%.
- O1 changes from $79.43 to $82.09.
- O2 changes from $47.05 to $48.25.
- O3 changes from $15.94 to $15.96.
- O4 changes from $28.45 to $29.10.
- O5 remains $0.00.
- Probability-weighted fair value changes from $50.95 to **$52.39 per share**.

No probability, outcome definition, terminal growth rate, margin, `R`, excess-asset amount or share count is changed. The 1,043.011 million share count remains a proxy: it is the latest reported quarterly weighted-average diluted count, not an exact November 24 count. The same filing reports 19.733 million potentially antidilutive securities and subsequent awards, but it does not supply enough information to derive an exact valuation-date diluted denominator without introducing an unsupported estimate. [ServiceNow Q3 2026 Form 10-Q, Note 16 pp. 25–26](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm).

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | `L` used debt/(debt+equity) although the model defined invested capital as debt+equity−excess assets; the September balance sheet supports `L = $7,524/$12,420.6 = 60.5768%` ([Q3 2026 10-Q, pp. 1 and 18–20](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)). | Confirmed—applied | **+$1.44/share** |
| R2 | Calculation error | The 14.42% historical ROIC used December 2025 opening capital for a TTM period beginning October 2025; matching September 2025 opening capital produces 15.68% ([Q3 2025 10-Q, p. 1](https://www.sec.gov/Archives/edgar/data/1373715/000137371525000309/now-20250930.htm)). | Confirmed—applied | +$0.00/share |
| R3 | Assumption | A trailing owner-cash-flow check was omitted; reported history produces negative $2,584 and the stated normalization produces negative $2,525.5 after $10,263 of other reinvestment ([Q3 2026 10-Q, cash-flow statement p. 6](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)). | Partly confirmed—applied by adding the check | +$0.00/share |
| R4 | Assumption | The objection that outcomes are missing or duplicate tails is not supported: O1–O3 have mutually exclusive moat causes, O4 has a separate procurement cause, and the stage rule requires restructuring to remain separate. | Rejected | +$0.00/share |
| R5 | Assumption | The objection that `R > r` lacks a qualifying moat is not supported because O1 and O2 retain companywide captivity, O1 conditionally adds strategic position, O4 retains the majority commercial base, and O3 has no moat and uses `R=r` ([Q3 2026 10-Q, pp. 31–33](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)). | Rejected | +$0.00/share |
| R6 | Assumption | The objection that terminal economics contradict benchmarks is not supported: all P11 investments equal `g/R × NOPAT`, P10 growth is near `g`, and margins lie within or below demonstrated Salesforce and Adobe GAAP margins. | Rejected | +$0.00/share |
| R7 | Assumption | The exact valuation-date diluted share count and post-September cash movement are unavailable, but no sourced replacement can be derived; the model already labels both limitations ([Q3 2026 10-Q, Note 16](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm)). | Rejected as a numeric correction | +$0.00/share |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Control Tower | $79.43 | **$82.09** |
| O2 — Captive Core | $47.05 | **$48.25** |
| O3 — Agent Bypass | $15.94 | **$15.96** |
| O4 — Federal Exclusion | $28.45 | **$29.10** |
| O5 — Debt Restructuring | $0.00 | **$0.00** |
| **Probability-weighted fair value** | **$50.95** | **$52.39** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $98.13 | $70.51 | $75.39 | $68.68 |
| O2 | $56.09 | $42.46 | $45.23 | $40.54 |
| O3 | $17.52 | $14.78 | $15.90 | $3.95 |
| O4 | $33.44 | $25.89 | $27.48 | $21.30 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Control Tower | 0.35 | $82.09 |
| O2 | Captive Core | 0.40 | $48.25 |
| O3 | Agent Bypass | 0.20 | $15.96 |
| O4 | Federal Exclusion | 0.04 | $29.10 |
| O5 | Debt Restructuring | 0.01 | $0.00 |
| **Total / probability-weighted fair value** |  | **1.00** | **$52.39** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.35 → 0.35 | $79.43 → $82.09 |
| R1 | O2 | 0.40 → 0.40 | $47.05 → $48.25 |
| R1 | O3 | 0.20 → 0.20 | $15.94 → $15.96 |
| R1 | O4 | 0.04 → 0.04 | $28.45 → $29.10 |