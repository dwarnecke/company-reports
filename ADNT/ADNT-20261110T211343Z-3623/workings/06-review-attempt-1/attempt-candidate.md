# ADNT — Final Review

The corrected model passes the final audit. No outcome, probability, central valuation, or partition rule changes.

One presentation error was fixed: weighting the previously displayed cent-rounded outcome values produces $24.99, while the underlying schedules produce $24.984972751487, or **$24.98**. The final table and JSON now carry twelve decimals so the weighted value reproduces correctly.

Calculations were independently rerun in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261110T211343Z-3623/workings/06-review-final.ps1), reviewed November 10, 2026 at 20:06 CST.

## Applied-finding verification

### R1 — Pre-fade terminal ratios

The original sensitivity held P5 ratios in explicit periods P6-P10 but reverted to P10 ratios in the terminal calculation. The conflict is visible between the explicit-period switch and terminal formulas in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261110T211343Z-3623/workings/03-model-dcf.ps1:210).

Independent recomputation confirms the Refute correction:

| Outcome | Before | Corrected | Effect |
|---|---:|---:|---:|
| W1 | $53.803065817071 | $53.119252543929 | −$0.683813273142 |
| W2 | $24.487005154751 | $24.648624166092 | +$0.161619011341 |
| W3 | $0.362625316795 | $0.747275562834 | +$0.384650246039 |

These are sensitivities only. Central outcome and weighted values remain unchanged.

### R2 — W5 period-5 timing

W5’s credit-event flag first becomes one at the end of P5, but the original valuation included only P1-P4 cash flows. The original cutoff is at [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/ADNT/ADNT-20261110T211343Z-3623/workings/03-model-dcf.ps1:336). Including P5 is therefore a reproduced timing correction and satisfies the policy’s change rule.

## Changed schedule: W5 Creditor Reset

USD millions except discount factors and per-share values.

| Period | End date | Revenue | Net income attributable | Owner cash | Discount factor | Present value | Credit event |
|---|---|---:|---:|---:|---:|---:|---:|
| P1 | 2027-11-10 | 14,267.269660 | −88.585042 | −83.361004 | 1.093900000000 | −76.205324 | 0 |
| P2 | 2028-11-10 | 12,956.200359 | −348.709023 | −335.655117 | 1.196617210000 | −280.503334 | 0 |
| P3 | 2029-11-10 | 11,585.917723 | −545.205580 | −493.814960 | 1.308979566019 | −377.251848 | 0 |
| P4 | 2030-11-10 | 10,478.107683 | −640.219295 | −574.619474 | 1.431892747268 | −401.300639 | 0 |
| P5 | 2031-11-10 | 9,954.202299 | −668.406241 | −582.438507 | 1.566347476237 | −371.845019 | 1 |

W5 reconciliation:

| Line | Before: P1-P4 | Corrected: P1-P5 |
|---|---:|---:|
| PV of pre-event owner cash | −1,135.261144955 | −1,507.106164200 |
| PV of common recovery | 0 | 0 |
| Excess cash | 286.000000000 | 286.000000000 |
| Equity value | −849.261144955 | −1,221.106164200 |
| Unfloored per share | −$11.159804796 | −$16.046073117 |
| Reported value after floor | $0.000000000 | $0.000000000 |

The reproduced unfloored correction is **−$4.886268321 per share**, matching R2. The common-equity floor continues to bind, so W5’s reported and weighted effects remain zero.

## Final validation

- Probabilities sum exactly to **1.00**, within the required `1e-9`.
- All five IDs are present and unique.
- Every outcome has a name, numeric probability, and numeric per-share value.
- R1 and R2 appear in Refute’s change log with unchanged central values and their corrected sensitivity or unfloored values.
- Compare adopted no discrepancies, so it required no additional outcome change-log rows.
- The exact weighted calculation is:

`0.23 × 53.251876567290 + 0.45 × 22.769947921371 + 0.21 × 3.185565441351 + 0.08 × 22.769947921371 + 0.03 × 0 = 24.984972751487`

- The JSON parses successfully; IDs are unique, probabilities and values are numbers, and its weighted value equals the outcome sum.
- The partition remains exclusive and exhaustive in the order W5, W4, W1, W3, then residual W2. The representative schedules pass their assigned tests: W1 passes both P9-P10 renewal tests, W3 both erosion tests, W2 neither, W4 is valued at its P4 transaction, and W5 triggers at P5.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Localized Renewal | 0.23 | $53.251876567290 |
| W2 | Incumbent Balance | 0.45 | $22.769947921371 |
| W3 | Footprint Erosion | 0.21 | $3.185565441351 |
| W4 | Strategic Combination | 0.08 | $22.769947921371 |
| W5 | Creditor Reset | 0.03 | $0.000000000000 |

**Weighted fair value: $24.98 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The Refute and Compare outcome tables displayed cent-rounded values but a weighted value calculated from unrounded schedules. Weighting the displayed values gives $24.985500, which rounds to $24.99; the exact schedules give $24.984972751487, which rounds to $24.98. The final table and JSON now retain twelve decimals. | Confirmed | Yes | W1-W5 **$0.00**; weighted model value **$0.00**. Presentation reconciliation: apparent $24.99 from rounded rows → correct $24.98 from schedule values. |

```json
{
  "valuation_date": "2026-11-10",
  "currency": "USD",
  "outcomes": [
    {
      "id": "W1",
      "name": "Localized Renewal",
      "probability": 0.23,
      "per_share_value": 53.251876567290
    },
    {
      "id": "W2",
      "name": "Incumbent Balance",
      "probability": 0.45,
      "per_share_value": 22.769947921371
    },
    {
      "id": "W3",
      "name": "Footprint Erosion",
      "probability": 0.21,
      "per_share_value": 3.185565441351
    },
    {
      "id": "W4",
      "name": "Strategic Combination",
      "probability": 0.08,
      "per_share_value": 22.769947921371
    },
    {
      "id": "W5",
      "name": "Creditor Reset",
      "probability": 0.03,
      "per_share_value": 0
    }
  ],
  "weighted_fair_value": 24.984972751487
}
```