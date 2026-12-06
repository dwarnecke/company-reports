# AMD — Review

**Valuation and retrieval date: November 24, 2026.** Figures are USD millions except per-share amounts. **[S]** sourced, **[D]** derived, **[J]** judgment.

## Conclusion

One calculation error required correction. Treasury’s recorded November 24 yield-curve row reports a **4.91%** 10-year par yield, while the corrected model retained November 23’s 4.92%. Adding Damodaran’s November 1 adjusted-payout ERP of **4.41%** gives:

`r = 4.91% + 4.41% = 9.32%` **[S/D]**

The prior 9.33% rate was therefore one basis point too high. Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 24, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), and [Aswath Damodaran, “Equity Risk Premiums,” November 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), retrieved November 24, 2026.

Applying 9.32% increases probability-weighted fair value from **$232.07 to $232.49 per share**. Probabilities and operating forecasts are unchanged.

The independent PowerShell calculation used `[decimal]` arithmetic and repeated discount-factor division. Its preliminary known-value check reproduced `1 / 1.10³ = 0.751314800902`. Every annual operating balance sheet balanced exactly.

## Recomputed inputs

- Discount rate: **9.32% [S/D]**, corrected from 9.33%.
- Diluted shares: **1,661 million [S]**, unchanged.
- Excess assets: **$13,076 million [D/J]**, unchanged.
- Opening debt: **$7,125 million [S/D]**, unchanged.
- Debt share `L`: **12.192409049% [D]**, unchanged.
- Corrected valuation-date operating NWC: **$9,510.483516 million [D/J]**, unchanged.
- O4 terminal return on new capital: **9.32% [D]**, because the no-moat outcome requires `R = r`.

## Corrected schedules

Only discount factors, present values, and O4’s terminal reinvestment changed. The underlying operating forecasts and annual owner cash flows did not.

### O1 — Platform standard

| Period | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|
| 1 | $7,272.61 | 0.914745701 | $6,652.58 |
| 2 | 20,357.76 | 0.836759697 | 17,034.55 |
| 3 | 30,736.12 | 0.765422335 | 23,526.12 |
| 4 | 40,003.64 | 0.700166790 | 28,009.22 |
| 5 | 47,401.36 | 0.640474561 | 30,359.37 |
| 6 | 53,621.81 | 0.585871351 | 31,415.48 |
| 7 | 57,542.22 | 0.535923300 | 30,838.22 |
| 8 | 61,731.01 | 0.490233534 | 30,262.61 |
| 9 | 64,573.41 | 0.448439018 | 28,957.24 |
| 10 | 67,126.06 | 0.410207664 | 27,535.62 |

Period-11 NOPAT is **$75,984.48**, net investment is `(4% / 18%) × NOPAT = $16,885.44`, and owner cash flow is **$60,517.92 [D]**. Terminal value is **$1,137,554.98**, with present value **$466,633.77**.

`($254,591.01 forecast PV + $466,633.77 terminal PV + $13,076 excess assets) / 1,661 shares = $442.083553`, or **$442.08 per share**.

### O2 — Merchant challenger

| Period | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|
| 1 | $4,937.53 | 0.914745701 | $4,516.58 |
| 2 | 15,595.44 | 0.836759697 | 13,049.63 |
| 3 | 21,577.34 | 0.765422335 | 16,515.78 |
| 4 | 25,657.74 | 0.700166790 | 17,964.69 |
| 5 | 28,099.89 | 0.640474561 | 17,997.26 |
| 6 | 30,198.13 | 0.585871351 | 17,692.22 |
| 7 | 31,059.52 | 0.535923300 | 16,645.52 |
| 8 | 32,200.63 | 0.490233534 | 15,785.83 |
| 9 | 33,210.43 | 0.448439018 | 14,892.85 |
| 10 | 34,071.40 | 0.410207664 | 13,976.35 |

Period-11 NOPAT is **$38,749.10**, net investment is `(3.5% / 12%) × NOPAT = $11,301.82`, and owner cash flow is **$28,314.18 [D]**. Terminal value is **$486,497.88**, with present value **$199,565.16**.

`($149,036.72 forecast PV + $199,565.16 terminal PV + $13,076 excess assets) / 1,661 shares = $217.747066`, or **$217.75 per share**.

### O3 — Capacity overreach

| Period | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|
| 1 | −$3,537.45 | 0.914745701 | −$3,235.87 |
| 2 | 5,825.20 | 0.836759697 | 4,874.29 |
| 3 | 5,304.69 | 0.765422335 | 4,060.33 |
| 4 | 5,432.90 | 0.700166790 | 3,803.94 |
| 5 | 6,950.69 | 0.640474561 | 4,451.74 |
| 6 | 8,537.46 | 0.585871351 | 5,001.85 |
| 7 | 8,918.79 | 0.535923300 | 4,779.79 |
| 8 | 9,849.93 | 0.490233534 | 4,828.77 |
| 9 | 10,875.25 | 0.448439018 | 4,876.89 |
| 10 | 11,162.98 | 0.410207664 | 4,579.14 |

Period-11 NOPAT is **$13,044.00**, net investment is `(3% / 11%) × NOPAT = $3,557.46`, and owner cash flow is **$9,576.89 [D]**. Terminal value is **$151,533.01**, with present value **$62,160.00**.

`($38,020.86 forecast PV + $62,160.00 terminal PV + $13,076 excess assets) / 1,661 shares = $68.185952`, or **$68.19 per share**.

### O4 — Architecture erosion

| Period | Owner cash flow | Discount factor | Present value |
|---:|---:|---:|---:|
| 1 | $683.30 | 0.914745701 | $625.05 |
| 2 | 7,850.28 | 0.836759697 | 6,568.79 |
| 3 | 6,153.15 | 0.765422335 | 4,709.76 |
| 4 | 4,214.63 | 0.700166790 | 2,950.95 |
| 5 | 4,080.23 | 0.640474561 | 2,613.28 |
| 6 | 3,527.48 | 0.585871351 | 2,066.65 |
| 7 | 3,602.05 | 0.535923300 | 1,930.42 |
| 8 | 3,779.13 | 0.490233534 | 1,852.65 |
| 9 | 4,023.55 | 0.448439018 | 1,804.32 |
| 10 | 3,861.40 | 0.410207664 | 1,583.98 |

Because O4 has no terminal moat, `R = r = 9.32%`. Period-11 NOPAT is **$4,753.87**, net investment is `(1% / 9.32%) × NOPAT = $510.07`, and owner cash flow is **$4,008.88 [D]**. Terminal value is **$48,183.63**, with present value **$19,765.30**.

`($26,705.84 forecast PV + $19,765.30 terminal PV + $13,076 excess assets) / 1,661 shares = $35.850175`, or **$35.85 per share**.

### O5 — Financial restructuring

The corrected recovery calculation remains:

- Recoverable assets: **$30,457.35 [D/J]**
- Recognized, triggered and administration claims: **$38,469.00 [D/J]**
- Unfloored common recovery: **−$8,011.65 [D]**
- Unfloored per share: **−$4.823390 [D]**
- Floored equity value: **$0.00 per share [D]**

No schedule changed.

## Applied-finding audit

- **R1—working-capital timing:** AMD’s balance sheet supports September NWC of `$9,209 + $11,463 + $3,023 − $7,756 − $6,231 − $499 = $9,209` and December NWC of `$7,814 million`. The November bridge to **$9,510.48 million** remains explicitly judgmental because AMD did not publish a November 24 balance sheet. At the corrected rate, its weighted effect independently reproduces as **+$0.153978**, or **+$0.15**. [AMD Q3 2026 Form 10-Q, Condensed Consolidated Balance Sheets, filing pp. 5–6](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), retrieved November 24, 2026.

- **R2—O4 rate sensitivities:** The earlier fixed-`R` counterfactual reproduces at **$39.45/$32.95**, while enforcing `R = r` at the former rate reproduces **$39.25/$33.06**. The finding holds. The newly corrected sensitivities appear below.

- **R3—O5 recovery:** The filing supports the **$1.3 billion** carrying value of marketable equity securities and **$295 million** deferred-tax liability. Recalculation reproduces the unfloored correction from **−$5.389314 to −$4.823390 per share**. The zero equity floor makes its weighted effect zero. [AMD Q3 2026 Form 10-Q, balance sheet p. 5, Note 8 pp. 15–16 and Item 3 p. 34](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), retrieved November 24, 2026.

- **R4—x86 moat split:** The agreement defines the capture period as ending by the fifth anniversary or a change of control, continues only until the last covered patent expires, and permits termination for uncured breach, specified bankruptcy events, or change of control. The legal license therefore remains time-boxed/outcome-dependent. [AMD–Intel Patent Cross License Agreement, §§1.11, 5.1 and 5.2](https://www.sec.gov/Archives/edgar/data/2488/000119312509236705/dex102.htm), retrieved November 24, 2026. Intel separately describes the deep installed x86 software ecosystem while identifying Arm, RISC-V and hyperscaler custom silicon as competitors, supporting the outcome-dependent treatment of that distinct barrier. [Intel 2025 Form 10-K, Item 1, “Revitalizing the x86 Ecosystem” and “Competition”](https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm), retrieved November 24, 2026.

- **C6—partner support:** AMD’s filing confirms **$6.2 billion** of cloud-capacity commitments, **$13.3 billion** of uncommenced leases expected to be assigned or subleased, and **$8.5 billion** of maximum guarantees. It also reports no partner default or guarantee payment and immaterial recorded guarantee fair values. The mapping to O3/O5 remains supported, but immaterial current fair values do not prove the tail risk is zero. [AMD Q3 2026 Form 10-Q, Note 8 pp. 16–17, Notes 10–11 pp. 19–20 and MD&A pp. 31–32](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm), retrieved November 24, 2026.

## Final checks

- Probabilities sum to **1.000000000000 [D]**.
- O1–O3 use 0.05 probability steps; the two outcomes below 0.10 use permitted 0.01 steps.
- Every outcome has an ID, name, probability and value.
- Every value changed by V1 appears in the change log.
- Weighted value from the printed rows is:

`0.25 × $442.08 + 0.50 × $217.75 + 0.15 × $68.19 + 0.08 × $35.85 + 0.02 × $0.00 = $232.4915`, rounded to **$232.49 [D]**.

- The final JSON parsed successfully, contains exactly `name`, `probability`, and `fair_value`, and matches the outcome table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform standard | 0.25 | $442.08 |
| O2 | Merchant challenger | 0.50 | $217.75 |
| O3 | Capacity overreach | 0.15 | $68.19 |
| O4 | Architecture erosion | 0.08 | $35.85 |
| O5 | Financial restructuring | 0.02 | $0.00 |

## Weighted fair value

**$232.49 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The model used Treasury’s November 23 10-year yield of 4.92%, but the recorded source’s November 24 valuation-date row reports 4.91%; with the November 1 ERP of 4.41%, `r` is 9.32%, not 9.33%. | Confirmed; applied | **+$0.42** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| V1 | O1 | 0.25 → 0.25 | $441.21 → **$442.08** |
| V1 | O2 | 0.50 → 0.50 | $217.38 → **$217.75** |
| V1 | O3 | 0.15 → 0.15 | $68.08 → **$68.19** |
| V1 | O4 | 0.08 → 0.08 | $35.82 → **$35.85** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $549.32 | $368.78 | $431.28 | $372.09 |
| O2 | 261.58 | 186.61 | 210.98 | 202.93 |
| O3 | 80.92 | 58.95 | 66.24 | 34.35 |
| O4 | 39.29 | 33.08 | 35.59 | 32.69 |

```json
[
  {"name": "Platform standard", "probability": 0.25, "fair_value": 442.08},
  {"name": "Merchant challenger", "probability": 0.50, "fair_value": 217.75},
  {"name": "Capacity overreach", "probability": 0.15, "fair_value": 68.19},
  {"name": "Architecture erosion", "probability": 0.08, "fair_value": 35.85},
  {"name": "Financial restructuring", "probability": 0.02, "fair_value": 0.00}
]
```