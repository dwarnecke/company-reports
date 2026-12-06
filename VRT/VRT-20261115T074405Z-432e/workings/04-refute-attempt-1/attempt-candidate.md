# VRT — Refute

The corrected probability-weighted scenario value is **$109.28 per share**, versus **$108.65** modeled. Two assumption corrections add $0.63 per share in aggregate:

- Gross debt should use the $2,955.2 million principal obligation rather than the $2,928.5 million carrying amount net of issuance costs: **+$0.03 weighted**.
- Estimated cash generated between September 30 and the November 15 valuation date was omitted: **+$0.60 weighted**.

No outcome or probability changes. The core DCF arithmetic independently reproduces exactly. The principal unresolved valuation-date item is the undisclosed consideration paid for King Environmental Services (“KES”); the corrected value therefore remains a central estimate before that unknown amount.

`[S]` means sourced fact, `[D]` derived amount, and `[J]` judgment. Amounts are USD millions unless stated otherwise.

## Findings

### 1. Excess assets omitted pre-valuation operating cash — confirmed and applied

The model reserved $750.0 million as minimum operating cash, then additionally assumed all cash generated from October 1 through November 15 was absorbed in that balance or operating accounts. No filing or company disclosure supports the second assumption.

Vertiv reported $2,230.3 million of adjusted free cash flow for the first nine months and guided to $2,600–$2,800 million for FY2026. Its reconciliation defines the reported nine-month amount as operating cash flow less physical capex and capitalized software, so it already reflects working-capital investment and capex. `[S]` ([Vertiv, Q3 2026 release, guidance table and adjusted-FCF reconciliation, lines 224–233 and 1349–1363](https://investors.vertiv.com/news/news-details/2026/Vertiv-Reports-Strong-Third-Quarter-2026-with-Net-Sales-Growth-of-61-Organic-Orders-Growth-over-100-and-Diluted-EPS-Growth-of-91-Adjusted-Diluted-EPS-Growth-of-78-Raises-Full-Year-2026-Guidance-Across-All-Key-Metrics/)).

The correction is:

| Calculation | Amount |
|---|---:|
| FY2026 adjusted-FCF guidance midpoint `[S]` | 2,700.00 |
| Less 9M2026 adjusted FCF `[S]` | (2,230.30) |
| Implied Q4 adjusted FCF `[D]` | 469.70 |
| October 1–November 15 fraction: 46/92 `[D]` | 50.00% |
| Estimated pre-valuation FCF `[D/J]` | **234.85** |
| Divided by 392.746774 million diluted shares `[D]` | **$0.597968/share** |

Corrected excess assets are therefore **$1,746.55 million `[D/J]`**, before the unknown KES consideration.

This is an estimate, not reported November 15 cash. It assumes Q4 cash generation is distributed evenly through the quarter. The same $0.597968 applies to every outcome because the omitted cash was generated before the outcome forecast begins.

### 2. Debt was measured net of issuance costs — confirmed and applied

The model treated $2,928.5 million as debt. The filing shows that this is the carrying amount after deducting $26.7 million of unamortized discount and issuance costs. Contractual principal is:

`850 + 600 + 500 + 500 + 500 + 5.2 = $2,955.2 million.`

The five principal note tranches, $5.2 million of smaller notes, and the $26.7 million deduction appear in Note 6. `[S]` ([Vertiv Form 10-Q, September 30, 2026, Note 6, lines 612–624](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm)).

Because `L` represents the share of investment lenders fund, principal is the better measure of lender-supplied capital:

| Input | Modeled | Corrected |
|---|---:|---:|
| Debt `[S]` | 2,928.5 carrying amount | 2,955.2 principal |
| Book equity `[S]` | 5,502.0 | 5,502.0 |
| Excess assets used in filed-date IC `[D/J]` | 1,511.7 | 1,511.7 |
| Operating invested capital `[D]` | 6,918.8 | 6,945.5 |
| `L` `[D]` | 42.326704% | **42.548413%** |

This correction also charges the modeled debt-rate path against gross opening principal. It has mixed effects: higher interest reduces owner cash, while the slightly higher lender share increases net borrowing. The resulting weighted effect is **+$0.0334 per share**.

The $234.85 million cash-timing estimate does not alter `L`: policy defines `L` from the latest balance sheet, and no November 15 operating balance sheet or retained-earnings/net-investment roll is public.

### 3. KES consideration is missing — unresolved and not applied

Vertiv completed the KES acquisition on October 26, before the valuation date. The earlier analysis did not deduct its consideration from excess assets or include a separately identifiable acquired-business forecast. Vertiv disclosed that the terms were not public and were not expected to be material to its financial results. `[S]` ([Vertiv, “Completes Acquisition of King Environmental Services,” lines 182–201](https://investors.vertiv.com/news/news-details/2026/Vertiv-Completes-Acquisition-of-King-Environmental-Services-Ltd--Expanding-Global-Fluid-Management-Services/)).

The signed per-share effect cannot be calculated because cash consideration, acquired cash, working capital, revenue and earnings are all undisclosed. Its cash effect would be negative, while its operating contribution would be positive. Deducting an invented purchase price without adding the acquired business would not be a supported correction.

### 4. The Infineon agreement was omitted but is not a moat — confirmed, not applied

On November 4, Vertiv announced a three-year semiconductor-supply agreement with Infineon. The agreement improves supply visibility, but Vertiv explicitly describes it as part of a broader **multi-supplier** strategy. No volume, price, minimum-purchase, exclusivity or earnings amount was disclosed. `[S]` ([Vertiv, “Vertiv and Infineon Deepen Strategic Partnership,” lines 182–199](https://investors.vertiv.com/news/news-details/2026/Vertiv-and-Infineon-Deepen-Strategic-Partnership-for-Critical-Power-Infrastructure/default.aspx)).

Disposition:

- It conditions supply execution in O1, O2 and O6.
- It is “support rivals can obtain,” not a cornered resource or protected distribution advantage.
- It does not justify a new outcome or probability change.
- Its per-share effect cannot be computed from the disclosed terms.

### 5. O1’s 11% terminal return is weakly calibrated, but not disproved

The service/distribution advantage remains properly assigned to the whole company: the network spans all three geographic segments. Vertiv reports more than 300 service centers, approximately 5,000 service engineers, roughly 3,000 salespeople and a company-reported emergency first-time-fix rate above 90%. It also names Schneider, Eaton, Legrand and Huawei as large global competitors. `[S]` ([Vertiv 2025 Form 10-K, Business, lines 337–359](https://www.sec.gov/Archives/edgar/data/1674101/000167410126000008/vrt-20251231.htm)).

The moat is therefore narrow:

- **Benefit:** higher-margin service and spares demand plus local response.
- **Barrier:** an installed global field-service, parts and channel organization that a new entrant cannot quickly reproduce.
- **End condition:** incumbent imitation, customer insourcing, open interfaces, service failures or asset replacement.
- **Durability:** structural principally against greenfield entry, not against established global incumbents.

A scale test gives:

| Service-moat test | Result `[D/J]` |
|---|---:|
| TTM service revenue share | 17.8133% |
| TTM product gross margin | 37.1611% |
| TTM service gross margin | 42.5166% |
| Consolidated service gross-margin premium | 0.9540% of revenue |
| O1 period-10 invested capital/revenue | 55.0782% |
| Premium after 23.5% tax divided by terminal capital | 1.3250 points |
| O1 terminal RONC above `r` | 1.4400 points |

The observed gross-margin premium is approximately large enough to carry most, but not all, of O1’s excess terminal return. However, it is not an incremental operating-profit measure and Vertiv still does not disclose service attachment, retention or standalone service operating profit. The 11% assumption remains unresolved rather than confirmed wrong.

Setting O1 terminal RONC to `r` would reduce O1 by **$4.659/share** and the weighted value by **$1.444/share**. That sensitivity is not applied.

### 6. The model does not contain a complete operating balance sheet — confirmed, not applied

The model rolls only aggregate invested capital and debt:

- `IC ending = IC opening + net investment`
- `debt ending = debt opening + net borrowing`

Those rolls balance exactly, but there are no separate receivable, inventory, payable, deferred-revenue, PP&E, intangible, tax or other operating-liability schedules. Therefore the model cannot independently test whether its working-capital percentages are compatible with component turns or the $4,120.5 million deferred-revenue balance. The omission is visible in the saved model’s aggregate roll at [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/VRT/VRT-20261115T074405Z-432e/workings/03-model-dcf.ps1:147).

No value correction is applied because no outcome-specific component turns or deferred-revenue conversion schedule is disclosed. The effect cannot be computed without substituting unsupported assumptions.

## Corrections and independent verification

Constants — `r = 9.56% = 5.15%` U.S. Treasury nominal 10-year par yield on 2026-11-13 `+ 4.41%` Damodaran trailing-12-month adjusted-payout ERP on 2026-11-01; valuation date `2026-11-15`; security `Vertiv Holdings Co Class A common stock, NYSE: VRT`; diluted shares `392.746774m`; corrected excess assets `$1,746.55m [D/J]` before undisclosed KES consideration; `L = 42.548413% = $2,955.2m / ($5,502.0m + $2,955.2m − $1,511.7m)`; schedules are USD millions except per-share figures and rates.

Treasury’s November 13 row reports 5.15% in the nominal 10-year column. `[S]` ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)). Damodaran reports 4.41% on November 1 for the specified ERP series. `[S]` ([Damodaran Online, Equity Risk Premiums, line 13](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)). Decimal addition reproduces 9.5600% with no intermediate rounding. `[D]`

### TTM baseline recheck

The FY2025 figures come from Vertiv’s 2025 Form 10-K, Item 8 statements of earnings and cash flows, particularly lines 1698–1730 and 1821–1855. The interim figures come from the Q3 Form 10-Q, statements of earnings and cash flows, pages 2 and 5, HTML lines 94–128 and 216–273. `[S]` ([2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1674101/000167410126000008/vrt-20251231.htm); [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm)).

| Line | FY2025 | 9M2026 | 9M2025 | TTM = FY2025 + 9M2026 − 9M2025 |
|---|---:|---:|---:|---:|
| Revenue `[S/D]` | 10,229.9 | 10,236.6 | 7,349.9 | **13,116.6** |
| Net income `[S/D]` | 1,332.8 | 1,652.4 | 887.2 | **2,098.0** |
| D&A `[S/D]` | 308.6 | 331.4 | 220.3 | **419.7** |
| Capex and software `[S/D]` | 226.4 | 430.3 | 131.4 | **525.3** |
| Working-capital investment; cash use positive `[D]` | (339.3) | (540.5) | 166.7 | **(1,046.5)** |
| Net cash acquisitions / other reinvestment `[S/D]` | 1,184.8 | 278.1 | 195.7 | **1,267.2** |
| Net borrowing `[D]` | (20.9) | 12.0 | (15.7) | **6.8** |
| SBC, already expensed `[S/D]` | 45.9 | 50.5 | 38.7 | **57.7** |

Mechanical owner cash:

`2,098.0 + 419.7 − 525.3 − (−1,046.5) − 1,267.2 + 6.8 = $1,778.5 million [D]`.

This exactly matches Research. No baseline correction is required.

### Schedule, bridge and discounting audit

An independently written calculation rebuilt each outcome from the stated regional growth, margin, reinvestment, tax, financing and terminal assumptions. It did not use the rounded schedule rows as forecast inputs.

Results:

- Every uncorrected per-share value matches the modeled result to at least eight decimal places.
- The period-by-period owner-cash identity has a maximum residual of zero.
- The aggregate invested-capital and debt rolls have a maximum residual of zero.
- Discount factors built by repeated decimal multiplication reproduce all present values.
- Period-11 owner cash, `TV = OCF11 / (r − g)`, and the period-10 terminal discount reproduce exactly.
- The six probabilities sum to `1.000000000`.
- No equity floor binds.

The reproducible audit is [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/VRT/VRT-20261115T074405Z-432e/workings/04-refute-recompute.ps1:1), SHA-256 `7FEFB4CDFACA61A414B17C7EDB2DFB6CDA21A41C3C61B4FC7E7EFCC0B45FC99A`.

### Period-1 and fade tests

Period-1 revenue still correctly includes only the 46 Q4 days and 319 FY2027 days after the valuation date. The material differences from the latest-quarter run rate remain tied to the outcomes’ causal mechanisms:

- O3 revenue is 18.9% below the Q3 annualized run rate because intended projects are delayed by power, permitting or construction.
- O6 is 24.1% below because Vertiv-specific execution failure causes lost or delayed work.
- O5 is 9.3% below and then falls further in period 2 because customer demand resets.
- Higher O1–O4 D&A remains a judgment reflecting the newly acquired asset base; no purchase-price allocation is yet available to verify it.
- O3 and O6 capex above the historical rate is consistent with committed capacity and remediation spending.

Holding period-5 margins and reinvestment ratios through periods 6–10 gives:

| Outcome | Recomputed modeled value | Year-5 ratios held | Difference |
|---|---:|---:|---:|
| O1 | 154.49 | 172.97 | +18.48 |
| O2 | 105.94 | 119.56 | +13.62 |
| O3 | 91.41 | 104.55 | +13.14 |
| O4 | 60.99 | 63.04 | +2.05 |
| O5 | 51.48 | 51.55 | +0.07 |
| O6 | 41.36 | 36.16 | −5.20 |

The fades are therefore generally conservative. O6 is the exception: its modeled recovery from period-5 economics raises value relative to holding those ratios. That recovery is part of O6’s defined solvent-repair mechanism, not an arithmetic error.

### Outcome and financing challenge

The outcome partition remains mutually exclusive under the stated dominant-cause hierarchy:

1. company-specific execution failure → O6;
2. broad customer investment contraction → O5;
3. projects proceed but Vertiv content falls → O4;
4. intended projects are physically deferred → O3;
5. Vertiv gains content and service attachment → O1;
6. otherwise competitive parity → O2.

KES and Infineon condition existing outcomes rather than create a new mechanism. No probability rationale is contradicted by the new evidence.

Using gross principal, maximum debt divided by EBIT plus D&A is:

| Outcome | Maximum | Period |
|---|---:|---:|
| O1 | 0.9577× | 10 |
| O2 | 1.0971× | 10 |
| O3 | 1.5096× | 2 |
| O4 | 1.3654× | 10 |
| O5 | 1.7902× | 3 |
| O6 | 3.5871× | 2 |

The revolver covenant is consolidated net debt/EBITDA of no more than 4.0×, temporarily 4.5× after a qualifying acquisition, and the company reported compliance and $2,484.0 million of availability. `[S]` ([Q3 Form 10-Q, Note 6, lines 651–655](https://www.sec.gov/Archives/edgar/data/1674101/000162828026067893/vrt-20260930.htm)). The audit measure is cruder but more conservative because it uses gross debt. It does not support adding a default or restructuring outcome.

### Remaining contingent consideration

UIG’s maximum $1,150.0 million earnout remains appropriately unresolved. Payment depends on undisclosed EBITDA targets over 12- and 24-month periods. `[S]` ([Vertiv, “Completes Acquisition of UtilityInnovation Group,” lines 182–217](https://investors.vertiv.com/news/news-details/2026/Vertiv-Completes-Acquisition-of-UtilityInnovation-Group/default.aspx)).

If the entire amount were paid at period 1:

- With `L` funding: **−$1.541/share `[D/bound]`**.
- With no borrowing: **−$2.673/share `[D/bound]`**.

Neither bound is applied because the thresholds and probability of payment remain undisclosed.

All linked primary sources were refreshed on **2026-11-15 at 02:51:59 CST**.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | Debt was modeled at its $2,928.5 carrying amount even though Note 6 shows $2,955.2 of principal and a separate $26.7 deduction for issuance costs. Use gross principal for opening debt and lender-supplied capital. | Confirmed | Yes | O1 +$0.062; O2 +$0.029; O3 +$0.034; O4 +$0.001; O5 −$0.008; O6 −$0.002; weighted **+$0.033**, estimates. |
| R2 | Assumption | The model assumed all October 1–November 15 operating cash was absorbed despite already reserving $750m of operating cash. FY guidance less 9M actual implies $469.7m Q4 FCF; 46/92 gives $234.85m or $0.598/share before KES. | Confirmed | Yes | O1–O6 **+$0.598 each**; weighted **+$0.598**, estimate. |
| R3 | Outside discrepancy | KES closed before valuation, but consideration and acquired economics were omitted. Vertiv says terms are undisclosed and not expected to be material to financial results. Obtain the purchase accounting before changing cash or forecasts. | Unresolved | No | Negative cash effect and positive operating effect for every outcome; **cannot compute** because consideration, acquired cash and earnings are undisclosed. |
| R4 | Outside discrepancy | The November 4 Infineon agreement was omitted. It improves three-year semiconductor visibility but is expressly part of a multi-supplier strategy and discloses no price or volume. Treat as an execution-risk condition, not a moat. | Confirmed | No | **Cannot compute** for any outcome or weighted value because no price, volume, exclusivity or shortfall reduction is disclosed. |
| R5 | Assumption | O1’s 11% terminal RONC exceeds `r` by 1.44 points. The service-margin scale check can explain about 1.33 points, but service attachment, retention and operating profit remain unavailable. Retain 11% pending contrary evidence; monitor the hurdle-rate sensitivity. | Unresolved | No | If terminal RONC is set to `r`: O1 **−$4.659**, O2–O6 $0; weighted **−$1.444**, estimate. |
| R6 | Assumption | The model’s aggregate IC/debt rolls balance, but it does not contain a component operating balance sheet. Build AR, inventory, AP, deferred revenue and operating-asset schedules when outcome-specific evidence becomes available. | Confirmed | No | **Cannot compute**: component turns and deferred-revenue conversion by outcome are not disclosed. |

## Workings

“Your recomputed value” includes applied R1 and R2. No unapplied finding is included.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Systems leader | $154.49 | **$155.15** |
| O2 Competitive parity | $105.94 | **$106.56** |
| O3 Power bottleneck | $91.41 | **$92.04** |
| O4 Buyer control | $60.99 | **$61.59** |
| O5 Demand reset | $51.48 | **$52.07** |
| O6 Execution fracture | $41.36 | **$41.95** |
| Probability-weighted | **$108.65** | **$109.28** |

## Change log

R1 is applied first; R2 is then applied to the R1-corrected values.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 31% → 31% | $154.49 → $154.55 |
| R1 | O2 | 38% → 38% | $105.94 → $105.96 |
| R1 | O3 | 11% → 11% | $91.41 → $91.45 |
| R1 | O4 | 8% → 8% | $60.99 → $61.00 |
| R1 | O5 | 6% → 6% | $51.48 → $51.47 |
| R1 | O6 | 6% → 6% | $41.36 → $41.36 |
| R1 | Weighted | 100% → 100% | $108.65 → $108.69 |
| R2 | O1 | 31% → 31% | $154.55 → $155.15 |
| R2 | O2 | 38% → 38% | $105.96 → $106.56 |
| R2 | O3 | 11% → 11% | $91.45 → $92.04 |
| R2 | O4 | 8% → 8% | $61.00 → $61.59 |
| R2 | O5 | 6% → 6% | $51.47 → $52.07 |
| R2 | O6 | 6% → 6% | $41.36 → $41.95 |
| R2 | Weighted | 100% → 100% | $108.69 → $109.28 |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Systems leader | 31% | **$155.15** |
| O2 | Competitive parity | 38% | **$106.56** |
| O3 | Power bottleneck | 11% | **$92.04** |
| O4 | Buyer control | 8% | **$61.59** |
| O5 | Demand reset | 6% | **$52.07** |
| O6 | Execution fracture | 6% | **$41.95** |