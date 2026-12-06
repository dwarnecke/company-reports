# Opendoor Technologies Inc. — Refute

The corrected probability-weighted scenario value is **$0.79 per OPEN share**, versus **$0.744** in the model stage. Outcomes and probabilities are unchanged.

I independently rebuilt the four operating DCFs from their stated transaction, price, margin, reinvestment, financing and terminal drivers. Before corrections, every per-share value matched the model exactly. I found three formula/classification errors, two supported assumption corrections, and three unresolved assumptions that remain outside the corrected value.

Unless noted otherwise, sources were retrieved November 9, 2026 at 16:44 CST.

## Findings

### R1 — TTM financing was classified inconsistently

The research bridge reported $1,588 million of working-capital investment and $358 million of net borrowing. That net borrowing included asset-backed facilities, although the model correctly treated financing that exists only because inventory exists as an operating liability.

The cash-flow statements show TTM asset-backed borrowing of:

`FY25 ($805m) + 9M26 $1,240m − 9M25 ($584m) = $1,019m`

Therefore:

- Net operating working-capital investment: `$1,588m − $1,019m = $569m`.
- Parent net borrowing: `$358m − $1,019m = ($661m)`.

The corrected bridge remains:

`($1,649m) + $35m − $16m − $569m − $10m − $661m = ($2,870m)`.

This is a classification correction with no valuation effect because the forward model already netted warehouse financing against inventory. The inputs are sourced facts from the [SEC, FY2025 Form 10-K, cash-flow statement pp. 80–81](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm) and [SEC, 3Q26 Form 10-Q, cash-flow statement p. 8](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm), particularly lines 525–569.

### R2 — Terminal taxes discarded NOLs still in the schedules

The model carried NOL balances through Period 10, then immediately charged the full 24% rate in the terminal year. Before the other corrections, the model itself showed remaining Period-10 NOLs of:

- O1: $1,497.5 million.
- O2: $656.0 million.
- O3: $3,649.0 million.

That contradicts the model’s own tax schedule. Opendoor reported $3.0 billion of federal NOLs at December 31, 2025, including $2.9 billion with unlimited carryforward; post-2017 NOL deductions are limited to 80% of taxable income. Prior ownership changes had not created a material limitation. These are sourced facts. [SEC, FY2025 Form 10-K, Note 14, pp. 109–110, lines 4098–4139](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000010/open-20251231.htm).

I corrected the terminal calculation by explicitly rolling pretax income, the 80% limitation, taxes, debt, invested capital and NOL usage until the NOL was exhausted, then applying the normal full-tax terminal value. This adds, sequentially:

- O1: **+$0.04/share**.
- O2: **+$0.04/share**.
- O3–O5: $0 reported effect because of the common-equity floor.
- Weighted value: **+$0.01/share**.

This remains conservative because the schedule omitted 2026 tax-loss additions and federal research credits.

### R3 — Operating cash earned no income

The model included $500 million of minimum operating cash in invested capital but forecast no income on it. It was correct to remove income earned on the separately added excess cash; it was not correct to remove the return on cash retained inside the operating business.

Opendoor states that other income consists primarily of interest on cash, restricted cash and money-market funds. Q3 other income was $8 million, and management attributed its decline principally to lower average cash and restricted cash. [SEC, 3Q26 Form 10-Q, MD&A pp. 39–43, lines 2039–2045 and 2170–2173](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

The latest-quarter derived annual yield is:

`$8m × 4 / (($962m June cash + restricted cash + $1,008m September cash + restricted cash) / 2) = 3.248731%`

Applied only to the $500 million operating balance, this produces $16.244 million of annual interest income. No interest was added on the $410 million excess cash.

Holding that yield constant is a judgment, so the effects are estimates:

- O1: **+$0.17/share**.
- O2: **+$0.16/share**.
- O3: **+$0.15/share** before the later terminal correction.
- O4–O5: $0 because their equity floors continue to bind.
- Weighted value: **+$0.11/share**.

### R4 — The refinancing rate began before the notes mature

Period 4 runs from November 10, 2029 through November 9, 2030. The model charged the post-refinancing rate for all of Period 4, even though:

- $62 million principal of 2030-A notes matures May 15, 2030.
- $650 million principal of 2030-B notes matures August 15, 2030.

These are sourced facts from [SEC, 3Q26 Form 10-Q, Note 5 pp. 19–20, lines 1040–1070](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

Principal-weighted, 73.9695% of Period 4 remains under the existing-note rate and 26.0305% falls after the respective maturities. I blended the current 1.25% modeled effective rate with each outcome’s refinancing rate during Period 4; the full refinancing rate begins in Period 5.

Sequential effects:

- O1: **+$0.02/share**.
- O2: **+$0.02/share**.
- O3: **+$0.02/share**.
- O4–O5: $0 under the equity floor.
- Weighted value: **+$0.01/share**.

### R5 — “Competitive-capacity reinvestment” double-counted unsupported spending

The terminal model subtracted an additional $8.5 million in O1 and $10.7 million in O3 for “data, channel, risk-management, and operating advantages.” No forecast asset or historical cash-flow line supported those amounts.

The filing identifies internally developed software as the principal capitalized competitive investment. That investment is already captured in capex and D&A. Technology and development expense separately includes employees, contractors, software, hosting and IDSW amortization and is already reflected in operating margin. [SEC, 3Q26 Form 10-Q, Note 7 p. 23 and MD&A p. 39, lines 1294–1311 and 2024–2026](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

Simply removing the plug while retaining the original margin would create an unsupported return on new capital above the hurdle. I therefore removed the unidentified reinvestment and faded terminal NOPAT until the return funded by the observable balance-sheet reinvestment equaled the original model’s below-hurdle terminal-return constraint:

- O1: base net investment $6.791 million; terminal NOPAT $24.449 million; incremental RONIC 9.0%.
- O3: base net investment $1.215 million; terminal NOPAT $3.947 million; incremental RONIC 6.5%.
- O2 required no plug and remains at 8.97%.
- None exceeds the 9.29% hurdle.

Sequential estimated effects:

- O1: **−$0.23/share**.
- O2: $0.
- O3: **−$0.17/share**, causing the floor to bind again.
- O4–O5: $0.
- Weighted value: **−$0.09/share**.

This correction is consistent with the Research classification: the data, process and brand candidates were outcome-dependent, not structural moats capable of supporting terminal returns above `r`.

### R6 — The 7% refinancing assumption remains unresolved

O1–O3 assume 7% refinancing after the 2030 maturities. There is no signed refinancing commitment supporting that rate.

The existing notes provide conflicting evidence:

- 2030-A: 7.00% cash rate and 9.48% effective rate.
- 2030-B: 0% cash rate and 0.45% effective rate, but with valuable conversion rights.

Neither security establishes what lenders would provide in 2030 without an equity-linked feature. A 9.48% sensitivity after correcting Period-4 timing reduces:

- O1 by $0.10/share.
- O2 by $0.15/share.
- O3–O5 by $0 under their floors.
- Weighted value by $0.05/share.

This remains an unapplied sensitivity because no primary evidence establishes 9.48%, 7%, or another rate as the representative 2030 financing outcome.

### R7 — Full recovery of the Mainstay carrying value is unresolved

The $48 million Mainstay interest is nonmarketable and is measured at fair value only on a nonrecurring basis. Its carrying value was initially established at deconsolidation, and the filing reports no subsequent observable price change. Those facts do not establish an immediately realizable $48 million value. [SEC, 3Q26 Form 10-Q, Note 14 p. 28, lines 1572–1584](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000028/open-20260930.htm).

A complete write-off would reduce O1 and O2 by $0.05/share each. O3–O5 remain at zero because of their floors; the resulting weighted-value reduction is bounded at $0.02/share. There is no primary evidence for a specific haircut, so the original $48 million is retained and this bound is not combined with the corrected value.

### R8 — O5 used unsupported pre-event owner contributions

O5 deducted modeled owner contributions of $450 million, $300 million and $100 million before assigning zero common recovery. Those amounts were not derived from an operating schedule, covenant or restructuring term sheet.

I replaced this with the outcome’s direct mechanism: a qualifying restructuring event and zero common recovery. Excess cash is not separately added because it is consumed or transferred before the zero-recovery event. Reported O5 value remains **$0.00**, so the correction has no weighted effect.

## What held up

### Outcomes and probabilities

The partition remains mutually exclusive and exhaustive:

1. O5 is tested first and is absorbing.
2. O1 is tested next and requires majority asset-light transactions plus positive contribution and cash generation.
3. O2 is tested only after O1 fails and requires majority owned-risk transactions, scale and positive cash.
4. O3 is tested only after O1 and O2 fail and captures the remaining self-funded survivors.
5. O4 contains every other non-O5 survivor.

The ordering prevents overlaps even where a future could satisfy more than one unprioritized condition. The residual O4 rule provides coverage. Cross-cutting regulation, housing conditions and financing shocks remain conditions within the outcomes. No probability rationale contradicted the evidence, and probabilities still sum exactly to **1.00**.

EDGAR showed no company filing after the November 9 valuation date; the latest financial filing available was the November 5 Q3 package. [SEC, November 5, 2026 Form 8-K filing index, accession 0001801169-26-000027](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/0001801169-26-000027-index.html).

### Competitive-advantage classification

No moat reclassification is warranted. The three candidate advantages—proprietary evidence, process learning and seller trust—remain outcome-dependent because their economic benefit has not been demonstrated against matched rivals. Cash, scale, licenses, product speed, provider breadth and financing capacity remain funding, product-merit, capability or result measures rather than barriers.

Accordingly, none supports a terminal return above the hurdle.

## Corrections and recomputation

### Constants

- **Valuation date:** November 9, 2026.
- **Security:** Opendoor Technologies Inc. common stock, Nasdaq: OPEN.
- **Diluted shares:** 961.776919 million, unchanged.
- **Excess assets:** $458 million, comprising $410 million excess cash and the retained $48 million Mainstay carrying value.
- **Opening invested capital:** $832 million.
- **Parent debt:** $698 million.
- **`L`:** `$698m / $832m = 83.8942307692%`.
- **Schedule units:** USD millions except shares, transaction counts and per-share figures.

The rate recomputation is unchanged:

`r = 4.88% + 4.41% = 9.29%`

The Treasury component is the November 9 nominal ten-year par yield. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 9, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve). The ERP is the November 1 trailing-12-month adjusted-payout implied U.S. ERP. [Aswath Damodaran, Equity Risk Premiums, November 1, 2026 observation](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).

### Recomputed trailing baseline

All amounts are sourced facts except the TTM column, which is derived as FY2025 + 9M26 − 9M25.

| Line | FY2025 | 9M26 | 9M25 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 4,371 | 2,625 | 3,635 | **3,361** |
| Net income attributable to common | (1,300) | (553) | (204) | **(1,649)** |
| D&A | 44 | 24 | 33 | **35** |
| Capex | 12 | 13 | 9 | **16** |
| Gross working-capital investment | (1,155) | 1,698 | (1,045) | **1,588** |
| SBC, already expensed | 159 | 347 | 54 | **452** |
| Total net borrowing | (1,906) | 1,755 | (509) | **358** |

Corrected classification:

| Derived bridge item | TTM |
|---|---:|
| Asset-backed operating funding | 1,019 |
| Net operating working-capital investment | **569** |
| Parent net borrowing | **(661)** |
| Doma acquisition reinvestment | **10** |

Owner cash is therefore:

`Net income (1,649) + D&A 35 − capex 16 − operating-WC investment 569 − other reinvestment 10 + parent net borrowing (661) = (2,870)`.

SBC is not added back.

### Period-1 recheck

The operating corrections do not alter the original Period-1 revenue, cash operating margin, capex, D&A or tax anchors. Operating-cash interest enters below operating income.

Q4 guidance implies annualized revenue of at least $4,121.6 million; Q3 revenue annualized is $4,088 million. Q3 capex and cash-flow D&A annualize to $16 million and $32 million. The sourced guidance was at least 40% Q4 revenue growth, lower sequential contribution-profit dollars, adjusted EBITDA loss of $70–$85 million and approximately $90 million SBC. [SEC, Opendoor 3Q26 earnings release, “Selected Highlights” and “Q4 2026 Outlook”](https://www.sec.gov/Archives/edgar/data/1801169/000180116926000027/q32026formxex991earningsre.htm).

| Outcome | P1 revenue | Cash operating margin | Capex | D&A | Tax | Test conclusion |
|---|---:|---:|---:|---:|---:|---|
| O1 | 4,980.0 | (0.50)% | 19.9 | 34.9 | 0 | Above run rate and floor; supported as an outcome assumption by inventory and purchases, not guidance |
| O2 | 5,534.0 | 0.00% | 22.1 | 38.7 | 0 | Same; remains a high-uncertainty scale path |
| O3 | 4,128.0 | (1.00)% | 16.5 | 28.9 | 0 | Approximately matches the Q4 floor and Q3 run rate |
| O4 | 5,276.0 | (3.00)% | 26.4 | 36.9 | 0 | Volume expansion with persistently uneconomic operations |
| O5 | 4,500.0 | (5.00)% | 22.5 | 31.5 | 0 | Representative pre-event operating condition only |

The aggregate P1 construction remains weaker than a quarterly forecast because no 2027 company guidance exists, but each assumption and deviation was disclosed. No sourced replacement is available.

### Corrected DCF results

| Outcome | PV P1–P10 owner cash | Terminal value at P10 | PV terminal | Excess assets | Unfloored equity | Corrected/share |
|---|---:|---:|---:|---:|---:|---:|
| O1 Transaction Platform | 1,016.1 | 77.4 | 31.9 | 458.0 | 1,506.0 | **$1.566** |
| O2 Scaled Hybrid | 1,589.7 | 762.9 | 313.8 | 458.0 | 2,361.5 | **$2.455** |
| O3 Disciplined Niche | (440.1) | (226.5) | (93.2) | 458.0 | (75.3) | **$0.000** |
| O4 Dilutive Churn | (2,917.6) | (8,677.9) | (3,569.5) | 458.0 | (6,029.1) | **$0.000** |
| O5 Formal Restructuring | — | Zero recovery | — | Not separately recoverable | 0 | **$0.000** |

### Corrected terminal economics

| Outcome | P10 NOL | Terminal net investment | Terminal NOPAT | Incremental RONIC | Full-tax P11 owner cash | Tax-tail treatment |
|---|---:|---:|---:|---:|---:|---|
| O1 | 1,341.6 | 6.8 | 24.4 | 9.00% | 8.4 | NOL remains available; explicit tail until pretax eventually turns negative |
| O2 | 495.9 | 22.7 | 81.3 | 8.97% | 49.7 | NOL exhausted during the ninth terminal-tail year |
| O3 | 3,491.3 | 1.2 | 3.9 | 6.50% | (13.9) | No tax while losses persist |
| O4 | 7,707.5 | 16.2 | (440.9) | Negative | (674.0) | No tax while losses persist |

Owner cash in the stable tail is independently calculated as:

`pretax income − cash tax − (1 − L) × net investment`.

This is algebraically identical to the full owner-cash bridge after substituting `net borrowing = L × net investment`.

### Partition-rule schedule tests

| Outcome | Forecast test values | Result |
|---|---|---|
| O1 | P9/P10 asset-light share 92.44%/93.63%; P10 transactions 133,500 vs 18,000 in P1; fee contribution $435.0m; P8–P10 pre-financing cash $859.5m; P10 owner cash $126.9m | Passes O1 |
| O2 | P10 owned-risk share 67.03%; P10 transactions 45,500 vs 17,500 in P1; P8–P10 pre-financing cash $1,023.6m; P10 owner cash $211.5m | Fails O1, passes O2 |
| O3 | P10 transactions 12,700 vs 13,800 in P1, so it fails O2 scale; P8–P10 pre-financing cash $85.6m; P10 owner cash $26.7m | Fails O1/O2, passes O3 |
| O4 | P8–P10 pre-financing cash $(1,854.9)m; P10 owner cash $(664.1)m | Fails O1–O3; enters residual O4 |
| O5 | Qualifying restructuring is tested first and is absorbing | Passes O5 mechanism |

### Mechanical checks

- Probability sum: **1.000000000**.
- Independent pre-correction DCFs equal the original model to all displayed precision.
- Maximum annual operating-balance-sheet imbalance: **$0.00** for every outcome.
- Terminal balance-sheet imbalance: **$0.00**.
- Net borrowing equals `L × net investment` in every period.
- Parent interest is charged on opening debt.
- SBC remains expensed and is never added back.
- Shares remain constant.
- Excess assets enter once.

The independently reproduced “P7 ratios held” values are:

| Outcome | Model | Independent recomputation |
|---|---:|---:|
| O1 | 4.623203 | 4.623203 |
| O2 | 6.351096 | 6.351096 |
| O3 | 0.048407 | 0.048407 |
| O4 | 0 | 0 |
| O5 | 0 | 0 |
| Weighted | 2.150992 | 2.150992 |

This sensitivity is not applied: it preserves margins and capital economics that lack a structural terminal moat.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | TTM net borrowing included $1,019m of asset-backed operating funding despite the forecast policy netting such funding against inventory. Recast WC investment to $569m and parent borrowing to $(661)m; owner cash remains $(2,870)m. | Confirmed | Yes | O1–O5 $0.00; weighted $0.00 |
| R2 | Calculation error | Terminal tax reset to 24% despite modeled P10 NOLs and the sourced indefinite/80%-limited carryforward. Use an explicit finite NOL tail before full tax. | Confirmed | Yes | O1 +$0.04; O2 +$0.04; O3–O5 $0.00 under floors; weighted +$0.01 |
| R3 | Assumption | $500m of operating cash earned zero income although filings identify cash interest as the principal other-income source. Apply a 3.2487% Q3-derived yield only to operating cash. | Confirmed | Yes | O1 +$0.17 estimate; O2 +$0.16 estimate; O3 +$0.15 estimate; O4/O5 $0.00; weighted +$0.11 estimate |
| R4 | Calculation error | Full refinancing rate began at P4’s start although the notes mature during P4. Principal-weight the current and refinancing rates for P4. | Confirmed | Yes | O1 +$0.02; O2 +$0.02; O3 +$0.02; O4/O5 $0.00 under floors; weighted +$0.01 |
| R5 | Assumption | Terminal “competitive-capacity” reinvestment had no forecast asset and duplicated technology/process spending already in capex or operating expense. Remove it and fade NOPAT to the stated below-hurdle RONIC. | Confirmed | Yes | O1 −$0.23 estimate; O2 $0.00; O3 −$0.17 estimate; O4/O5 $0.00; weighted −$0.09 estimate |
| R6 | Assumption | The post-2030 7% parent refinancing rate has no commitment; 9.48% is observable only on the small 2030-A issue and 0.45% on the equity-linked 2030-B issue. Retain 7% pending better evidence. | Unresolved | No | At 9.48%: O1 −$0.10 estimate; O2 −$0.15 estimate; O3–O5 $0.00 under floors; weighted −$0.05 estimate |
| R7 | Assumption | Mainstay’s $48m carrying value is nonmarketable and based on nonrecurring valuation, but no evidence establishes a specific impairment. Retain carrying value. | Unresolved | No | Complete-loss bound: O1/O2 −$0.05 each; O3–O5 reported $0.00 under floors; weighted no worse than −$0.02 |
| R8 | Assumption | O5’s $850m pre-event owner contributions were unsupported. Value O5 directly from zero common recovery without separately adding excess assets. | Confirmed | Yes | O5 $0.00; weighted $0.00 |

## Workings

| Outcome | Modeled value | Independent pre-correction recomputation | Corrected recomputation |
|---|---:|---:|---:|
| O1 Transaction Platform | $1.571781 | $1.571781 | **$1.565813 ($1.57)** |
| O2 Scaled Hybrid | $2.240511 | $2.240511 | **$2.455385 ($2.46)** |
| O3 Disciplined Niche | $0.000000 | $0.000000 | **$0.000000** |
| O4 Dilutive Churn | $0.000000 | $0.000000 | **$0.000000** |
| O5 Formal Restructuring | $0.000000 | $0.000000 | **$0.000000** |
| **Probability-weighted** | **$0.744397** | **$0.744397** | **$0.790715 ($0.79)** |

Reproducible calculation file: [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/OPEN/OPEN-20261109T213930Z-590a/workings/04-refute-audit.ps1).

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Transaction Platform | 16% | **$1.57** |
| O2 | Scaled Hybrid | 22% | **$2.46** |
| O3 | Disciplined Niche | 29% | **$0.00** |
| O4 | Dilutive Churn | 21% | **$0.00** |
| O5 | Formal Restructuring | 12% | **$0.00** |
| **Weighted** | **Scenario value** | **100%** | **$0.79** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | All | Unchanged | Classification only; all outcome values unchanged |
| R1 | Weighted | 100% → 100% | $0.74 → $0.74 |
| R2 | O1 | 16% → 16% | $1.57 → $1.61 |
| R2 | O2 | 22% → 22% | $2.24 → $2.28 |
| R2 | Weighted | 100% → 100% | $0.74 → $0.76 |
| R3 | O1 | 16% → 16% | $1.61 → $1.78 |
| R3 | O2 | 22% → 22% | $2.28 → $2.44 |
| R3 | O3 | 29% → 29% | $0.00 → $0.15 |
| R3 | Weighted | 100% → 100% | $0.76 → $0.86 |
| R4 | O1 | 16% → 16% | $1.78 → $1.80 |
| R4 | O2 | 22% → 22% | $2.44 → $2.46 |
| R4 | O3 | 29% → 29% | $0.15 → $0.17 |
| R4 | Weighted | 100% → 100% | $0.86 → $0.88 |
| R5 | O1 | 16% → 16% | $1.80 → $1.57 |
| R5 | O3 | 29% → 29% | $0.17 → $0.00 |
| R5 | Weighted | 100% → 100% | $0.88 → $0.79 |
| R8 | O5 | 12% → 12% | $0.00 → $0.00 |
| R8 | Weighted | 100% → 100% | $0.79 → $0.79 |