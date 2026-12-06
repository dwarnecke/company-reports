# Duolingo, Inc. — review stage

**Valuation date:** November 24, 2026  
**Security:** Nasdaq Class A common stock, ticker DUOL  
**Units:** USD millions except per-share amounts  
**Notation:** **S** = sourced; **D** = derived; **J** = judgment

## Review conclusion

No review-stage errors were found. All four outcomes changed by refute independently recompute to the values subsequently carried through compare. Compare adopted no discrepancies, so it introduced no additional outcome changes.

Accordingly:

- No outcome, probability, value or sensitivity is changed.
- No schedule is reprinted because no schedule changed.
- The final probability-weighted fair value remains **$103.54 per share D**.
- No V-series finding or review-stage change-log row is required.

The complete decimal audit is reproducible in [06-review-final-check.ps1](/C:/Users/Dylan/projects/company-reports/DUOL/DUOL-20261124T202033Z-2259/workings/06-review-final-check.ps1). Two executions produced identical output.

## Recalculation

The review recomputed each changed outcome from the refute-stage drivers, including:

- The TTM baseline where affected.
- P1’s `37/92` residual-Q4 and `328/365` FY2027 timing.
- Every annual owner-cash-flow identity.
- Discount factors by repeated decimal multiplication.
- P1–P10 present value.
- P11 NOPAT and required reinvestment using `(g / R) × NOPAT`.
- Terminal value and its discounting.
- Residual deferred-tax-asset value.
- Excess assets, constant 50.8 million shares and per-share value.
- All four sensitivities previously printed for every outcome.

The known calculation, $100 discounted twice at 10%, returned **$82.64462809917355371900826446 D**.

The touched baseline reproduced revenue of **$1,182.296**, operating income of **$146.122**, owner cash flow of **$187.094**, excess assets of **$1,262.962**, a net opening DTA of **$203.363** and a **$0.618** current tax receivable, all **D** from the filed inputs.

Each outcome’s recomputed value rounded to the earlier table exactly:

- E1: $149.69
- E2: $112.23
- E3: $41.75
- E4: $33.14

## Applied-finding verification

**R1 — discount rate.** Treasury’s table identifies the relevant column as the 10-year nominal par yield and reports **4.91%** on November 24, 2026. Damodaran reports a **4.41%** trailing-12-month adjusted-payout ERP dated November 1, 2026. Thus `r = 4.91% + 4.41% = 9.32% S/D`. Revaluing the original schedules at 9.32% reproduces R1’s **+$0.14** weighted effect. Sources: U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, table header and November 24, 2026 row; Aswath Damodaran/NYU Stern, *Equity Risk Premiums*, November 1, 2026 entry; retrieved November 24, 2026. [Treasury](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).

**R2 — E4 loss-year taxes.** Duolingo’s policy recognizes deferred taxes for tax attributes and temporary differences at enacted rates and reports no valuation allowance after determining that its DTAs are realizable. Given the model’s explicit creation of DTAs in E4, the corresponding book-tax benefits are required internally. The corrected P1 and P2 book-income calculations reproduce, while cash taxes and owner cash flow remain unchanged; R2’s effect is therefore **$0.00 D**. Source: Duolingo, 2025 Form 10-K, deferred-tax policy and Note 9, pp. 78–79 and 105–106; retrieved November 24, 2026. [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm).

**R3 — operating-capital roll.** The September filing separately reports the ROU asset, long-term operating-lease liability and income-tax payable. The annual filing states that Duolingo has only operating leases, recognizes their expense in operations and classifies payments as operating cash flows. Recalculation confirms that the prior residual equity plug concealed unlinked movements, while the corrected core operating-capital roll balances to zero in every period without changing cash flow or value. R3’s effect remains **$0.00 D**. Sources: Duolingo, Q3 2026 Form 10-Q, balance sheet p. 6; 2025 Form 10-K, lease policy p. 94 and Note 8 pp. 103–104; retrieved November 24, 2026. [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm); [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012494/duol-20251231.htm).

**R4 — omitted tax balances.** The September balance sheet reports a **$0.618 million current income-tax receivable**, **$203.605 million net DTA** and separate **$0.242 million net DTL S**. Current classification supports recovery within P1. Recognizing that recovery and netting the DTL from the opening DTA pool reproduces R4’s **+$0.01** weighted effect. Source: Duolingo, Q3 2026 Form 10-Q, balance sheet p. 6; retrieved November 24, 2026. [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069692/duol-20260930.htm).

All applied changes therefore rest on reopened primary sources or reproduced calculations. Compare’s C1–C4 findings were rejected and changed nothing.

## Final checks

- Probabilities sum to exactly **1.00**, within `1e-9`.
- Every probability is a multiple of **0.05**.
- Every outcome has an ID, name, probability and per-share value.
- All four refute-changed outcomes appear in the refute change log.
- The final printed-table calculation is:

`0.25 × $149.69 + 0.50 × $112.23 + 0.20 × $41.75 + 0.05 × $33.14 = $103.5445`, which rounds to **$103.54 D**.

- The final JSON parses as an array of four objects, contains exactly `name`, `probability` and `fair_value`, and matches the outcome table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| E1 | Education Platform | 0.25 | $149.69 |
| E2 | Language Leader | 0.50 | $112.23 |
| E3 | AI Commoditization | 0.20 | $41.75 |
| E4 | Trust Break | 0.05 | $33.14 |

**Weighted fair value: $103.54 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Education Platform","probability":0.25,"fair_value":149.69},
  {"name":"Language Leader","probability":0.50,"fair_value":112.23},
  {"name":"AI Commoditization","probability":0.20,"fair_value":41.75},
  {"name":"Trust Break","probability":0.05,"fair_value":33.14}
]
```