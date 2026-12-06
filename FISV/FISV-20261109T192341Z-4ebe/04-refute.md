# Fiserv, Inc. (FISV) — Refute

## Findings

The review found three reproducible errors:

1. The terminal Gordon values assumed owner cash grew at `g`, but debt interest and advance-funding costs followed accumulated balance-sheet balances and therefore did not grow at `g`. Correcting the terminal calculation reduces the weighted scenario value from **$90.24 to $89.61 per share**.
2. The “net borrowing set to zero” sensitivity removed borrowing from owner cash but continued increasing or reducing debt as though borrowing still occurred. Its alternative values are corrected below; central outcome values are unaffected.
3. The normalized TTM earnings anchor omitted $95 million of disclosed after-tax investment-sale gains and $2.37 million from the TTM disposition-gain bridge. Normalized pre-financing owner cash falls from $3,447.26 million to **$3,349.89 million**, but the DCF values do not change because the schedules never referenced that normalized anchor.

`F` denotes a sourced filing fact, `D` a derived amount, and `J` a judgment. Forecast values are derived from judgmental assumptions.

### R1 — Terminal cash did not grow at the Gordon rate

The model calculated P11 owner cash and valued it as `OCF11 ÷ (r − g)`. That requires subsequent owner cash to grow at exactly `g`. It did not:

| Outcome | P11 owner cash D | P12 implied by Gordon D | P12 from rolled balance sheet D | Difference D |
|---|---:|---:|---:|---:|
| E1 | 8,628.13 | 8,930.11 | 8,923.72 | (6.39) |
| E2 | 6,366.14 | 6,557.12 | 6,545.81 | (11.32) |
| E3 | 3,744.96 | 3,838.59 | 3,837.10 | (1.49) |
| E4 | (517.26) | (517.26) | (521.74) | (4.48) |

The discrepancy arises because:

- interest is charged on opening debt;
- debt rolls by `L × net investment`;
- the advance-funding cost is charged on accumulated advance liabilities; and
- terminal advance investment, debt and operating reinvestment do not cause those opening balances to grow at the same rate as revenue.

I preserved the terminal revenue, margin, reinvestment, tax, funding and leverage assumptions and rolled the terminal balance sheet and owner-cash bridge forward for 500 periods. The remaining discounted tail is below $0.000001 million, so it is immaterial.

| Outcome | Terminal revenue D | NI common D | D&A D | Capex D | WC investment D | Other reinvestment D | Net investment D | Net borrowing D | Gordon terminal PV D | Rolled terminal PV D |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| E1 | 39,234.53 | 9,237.58 | 3,334.94 | 3,923.45 | 588.52 | 196.17 | 1,373.21 | 763.75 | 61,621.38 | 61,129.06 |
| E2 | 32,828.53 | 6,832.38 | 2,790.42 | 3,217.20 | 393.94 | 229.80 | 1,050.51 | 584.28 | 41,840.72 | 41,038.41 |
| E3 | 25,888.60 | 4,101.15 | 2,200.53 | 2,718.30 | 181.22 | 103.55 | 802.55 | 446.36 | 22,795.52 | 22,697.65 |
| E4 | 15,498.08 | (462.23) | 1,394.83 | 1,472.32 | — | 46.49 | 123.98 | 68.96 | (2,299.43) | (2,514.38) |

Terminal PVs are discounted to November 9, 2026. Explicit-period values are unchanged.

| Outcome | Explicit-period PV D | Corrected terminal PV D | Corrected equity value D | Corrected per share D | Change per share D |
|---|---:|---:|---:|---:|---:|
| E1 | 34,050.74 | 61,129.06 | 95,179.80 | **178.29** | **(0.92)** |
| E2 | 28,858.44 | 41,038.41 | 69,896.85 | **130.93** | **(1.50)** |
| E3 | 21,416.34 | 22,697.65 | 44,113.98 | **82.63** | **(0.18)** |
| E4 | 6,367.75 | (2,514.38) | 3,853.37 | **7.22** | **(0.40)** |
| E5 | (2,693.82) | — | Floored at zero | **0.00** | — |

### R2 — “Net borrowing zero” did not set borrowing to zero

The prior sensitivity omitted net borrowing from owner cash but continued rolling debt by `L × net investment`. Consequently, future interest still reflected debt supposedly not borrowed or repaid.

The correction sets each period’s net borrowing to zero, holds the debt balance constant while applying the stated rate path, recalculates net income, and rolls the terminal tail consistently.

| Outcome | Previously reported D | Corrected zero-borrow value D | Change D |
|---|---:|---:|---:|
| E1 | 169.38 | **173.04** | +3.66 |
| E2 | 126.95 | **128.01** | +1.06 |
| E3 | 81.66 | **82.02** | +0.36 |
| E4 | 11.90 | **8.66** | (3.24) |
| E5 | 0.00 | **0.00** | — |

This changes only the requested financing sensitivity, not the central outcome values.

### R3 — Normalized TTM income omitted investment gains

The 2025 filing reports a $74 million gain on an equity-security sale. The earnings reconciliation also identifies a $51 million equity-method investment-sale gain and an aggregate $30 million tax provision associated with the investment gains. Their disclosed after-tax effect was therefore:

`$74 + $51 − $30 = $95 million D`.

The TTM business-disposition gain was $194 million—`$120m FY2025 + $191m 9M2026 − $117m 9M2025`—but the normalization deducted only $191 million. Applying its existing 21% tax assumption to the missing $3 million produces another $2.37 million adjustment.

These facts appear in the [Fiserv 2025 Form 10-K, consolidated income and cash-flow statements, pp.47 and 52](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm), [Fiserv Q4 2025 earnings release, reconciliation pp.6–8, especially footnotes 4, 7 and 8](https://www.sec.gov/Archives/edgar/data/798354/000079835426000006/fisv4q25earningsrelease.htm), and [Fiserv Q3 2026 earnings release, income statement and cash-flow reconciliation](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm).

| Normalization bridge | Amount D |
|---|---:|
| Previously normalized NI common | 2,228.26 |
| Omitted investment gains, after disclosed tax | (95.00) |
| Missing disposition-gain adjustment, after assumed tax | (2.37) |
| **Corrected normalized NI common** | **2,130.89** |
| D&A | +3,369.00 |
| Capex | (1,880.00) |
| Working-capital investment | (270.00) |
| **Corrected normalized owner cash before financing** | **3,349.89** |
| Corrected margin | **16.11%** |

The prior margin was 16.57%; the correction is **−46.8 basis points**. It has no DCF effect because period-one income and all later schedules were built independently from segment revenue, margin, reinvestment and interest assumptions.

## Corrections and independent checks

### Constants and security

The security remains **Fiserv, Inc. common stock, ticker FISV, Nasdaq**. The valuation date remains **November 9, 2026**.

`r = 9.27% D = 4.86% + 4.41%`:

- 4.86% nominal ten-year par yield on November 6, 2026, the latest published observation available on the valuation date: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/06/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- 4.41% trailing-12-month adjusted-payout implied U.S. ERP dated November 1, 2026: [Damodaran Online, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Other unchanged constants are:

- diluted shares: **533.847720 million D**;
- excess assets: **$0 J**;
- financing debt: **$26,422 million D**;
- operating invested capital: **$47,506 million D**;
- `L = 55.6182377% D`;
- ten-period discount factor: **0.412088570438 D**.

### TTM baseline independently reproduced

| Line | FY2025 F | 9M2026 F | 9M2025 F | TTM D |
|---|---:|---:|---:|---:|
| Revenue | 21,193 | 15,515 | 15,909 | **20,799** |
| Net income attributable to common | 3,480 | (4,743) | 2,669 | **(3,932)** |
| D&A | 3,207 | 2,554 | 2,392 | **3,369** |
| Capex | 1,763 | 1,438 | 1,321 | **1,880** |
| Working-capital investment | 22 | 968 | 720 | **270** |
| Net borrowing | 2,179 | (2,066) | 3,570 | **(3,457)** |
| Unadjusted owner cash | — | — | — | **(6,170)** |

The bridge is:

`(3,932) + 3,369 − 1,880 − 270 − 3,457 = (6,170) D`.

Sources are the [Fiserv 2025 Form 10-K, financial statements pp.47–52](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm) and [Fiserv Q3 2026 Form 10-Q, statements pp.3–5](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).

### Explicit-period schedule and balance sheets

Before correcting the terminal method, the independent rebuild reproduced the original values to less than $0.000000001 per share. It also passed, for every forecast period:

- owner-cash bridge;
- invested-capital roll-forward;
- debt roll-forward; and
- `debt + operating equity = invested capital`.

There were 40 successful checks in each of E1–E4 and eight in E5 before its P3 restructuring trigger.

The calculation is in [04-refute-independent-dcf.ps1](C:/Users/Dylan/projects/company-reports/FISV/FISV-20261109T192341Z-4ebe/workings/04-refute-independent-dcf.ps1), SHA-256 `097AABAFFE7F53972064E5083584F961E23BCE142215C8AB1EB9219428530A5E`.

### Period-one check

Guidance midpoint was $20,981.07 million and the Q3 annualized run rate was $20,784 million. Capex and D&A run rates were $1,928 million and $3,412 million. These are derived from the [Q3 2026 release, outlook and reconciliation tables](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm) and [Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/798354/000079835426000031/fisv-20260630.htm).

| Outcome | Revenue D | vs. guidance midpoint | vs. run rate | Operating margin D | Capex vs. run rate | D&A vs. run rate |
|---|---:|---:|---:|---:|---:|---:|
| E1 | 21,840.99 | +4.10% | +5.09% | 22.26% | +5.35% | (0.78%) |
| E2 | 21,595.05 | +2.93% | +3.90% | 21.51% | +3.05% | (1.90%) |
| E3 | 21,136.57 | +0.74% | +1.70% | 21.01% | (1.33%) | (2.12%) |
| E4 | 20,436.73 | (2.59%) | (1.67%) | 18.89% | +0.70% | (4.17%) |
| E5 | 20,061.31 | (4.38%) | (3.48%) | 15.15% | +4.05% | (5.93%) |

No revenue, capex or D&A forecast violates the stated 10% run-rate test. E1/E2’s guidance deviations and E1/E5’s margin deviations were already explained by their outcome mechanisms. I found no additional period-one error.

### Fade test

The original “P7 ratios held” sensitivities were independently reproduced, but they inherited the faulty Gordon terminal treatment. Exact terminal roll-forward produces:

| Outcome | Reported P7-held value | Independently reproduced | Corrected terminal roll-forward |
|---|---:|---:|---:|
| E1 | 177.27 | 177.2739 | **178.40** |
| E2 | 132.51 | 132.5066 | **133.05** |
| E3 | 85.57 | 85.5650 | **87.96** |
| E4 | 15.58 | 15.5756 | **17.36** |

### Outcomes and partition

The probability total independently recomputes to **1.000000000**. The representative schedules pass their intended final assignment:

| Schedule | Final assignment | Result |
|---|---|---|
| E1 schedule | E1 | Pass |
| E2 schedule | E2 | Pass |
| E3 schedule | E3 residual | Pass |
| E4 schedule | E4 | Pass |
| E5 schedule | E5 at P3 | Pass |

The ordered E5 → E1 → E2 → E4 → residual E3 rule still resolves possible overlap, and residual E3 preserves joint exhaustiveness. No omitted mechanism or contradictory source supports changing an outcome or probability.

### Competitive advantages

The moat classification also survives challenge:

- Fiserv reports that 80% of 2025 revenue was processing and services revenue generated primarily under multi-year contracts with generally high renewal rates. It also reported $7.568 billion of fixed or minimum remaining performance obligations and $558 million of capitalized conversion or implementation costs. These support present switching costs and installed processing relationships. [Fiserv 2025 Form 10-K, Business and Note 3, pp.5 and 63–64](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).
- Contrary evidence remains material: the filing describes intensifying competition and direct digital comparison and purchasing, while WFMS demonstrates that alliances can terminate. These continue to attack switching costs and distribution durability rather than disprove the barriers entirely. [Fiserv 2025 Form 10-K, industry trends and WFMS discussion, pp.29–30 and 40](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm).
- Clover and alliance distribution remain time-boxed, and emerging AI, stablecoin and embedded-finance products remain contingent unless E1’s observable materiality tests are met.
- The modeled terminal returns—26.57%/24.66% in E1, 22.75%/20.27% in E2 and 16.02%/14.64% in E3 using the reinvestment-rate and balance-sheet methods—remain judgmental, but no primary evidence establishes that they are wrong. They continue to rest on the structural processing, network, regulatory and efficient-scale mechanisms rather than the time-boxed or unproven items.

### Evidence timing and limitations

Primary sources were re-retrieved November 9, 2026, approximately 14:40–14:47 CST. Because the valuation and review dates are the same, there is no post-valuation reporting period. No later Fiserv filing was available during the review.

Unresolved limitations remain product-level revenue disclosure, gross advance-originations data, post-September 30 transactions, the use of book invested capital containing acquisition goodwill, and the absence of an E5 restructuring balance sheet. None supplies evidence for a further correction.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Gordon terminal values assumed owner cash grew at `g`, while rolled debt interest and advance-funding costs did not. Recommendation: value the disclosed terminal ratios through a balance-sheet roll-forward. | Confirmed | Yes | Exact: E1 **−$0.92**; E2 **−$1.50**; E3 **−$0.18**; E4 **−$0.40**; E5 **$0.00**; weighted **−$0.63**. |
| R2 | Calculation error | The zero-borrow sensitivity removed borrowing cash but retained the corresponding debt roll. Recommendation: set borrowing and debt changes to zero together. | Confirmed | Yes | Central outcomes and weighted value **$0.00**. Zero-borrow sensitivity: E1 **+$3.66**; E2 **+$1.06**; E3 **+$0.36**; E4 **−$3.24**; E5 **$0.00**. |
| R3 | Calculation error | Normalized TTM income omitted $95m after-tax investment gains and $2.37m of the disposition bridge. Recommendation: reduce normalized NI and pre-financing owner cash by $97.37m. | Confirmed | Yes | Exact central effect: E1–E5 and weighted value **$0.00**, because the DCF schedules did not reference the normalization. Historical owner-cash margin effect: **−46.8 bp estimate**. |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| E1 | $179.21 | **$178.29** |
| E2 | $132.43 | **$130.93** |
| E3 | $82.82 | **$82.63** |
| E4 | $7.62 | **$7.22** |
| E5 | $0.00 | **$0.00** |
| Probability-weighted | $90.24 | **$89.61** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| E1 | Ecosystem breakout | 8% | **$178.29** |
| E2 | Integrated renewal | 27% | **$130.93** |
| E3 | Processing utility | 47% | **$82.63** |
| E4 | Client erosion | 16% | **$7.22** |
| E5 | Financial restructuring | 2% | **$0.00** |

**Corrected probability-weighted scenario value: $89.61 per share D.**

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | E1 | 8% → 8% | $179.21 → **$178.29** |
| R1 | E2 | 27% → 27% | $132.43 → **$130.93** |
| R1 | E3 | 47% → 47% | $82.82 → **$82.63** |
| R1 | E4 | 16% → 16% | $7.62 → **$7.22** |
| R1 | E5 | 2% → 2% | $0.00 → **$0.00** |
| R2 | E1–E5 | Unchanged | Central values unchanged; zero-borrow sensitivity corrected |
| R3 | E1–E5 | Unchanged | Central values unchanged; normalized TTM owner cash corrected |