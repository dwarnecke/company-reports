# CRWV — Review

No errors require fixing. Refute’s two applied findings reproduce, compare applied no changes, and the final table and JSON pass all checks. No schedules are reprinted because no outcome changed.

The applied sources remain supportive:

- Treasury’s [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), header lines 562–568 and November 23–24 rows 792–793, reports 4.92% and 4.91%, respectively, for the 10-year yield. Retrieved November 24, 2026.
- CoreWeave’s [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm), lines 1834–1838 and 1942–1944, says cash and securities are held for working capital and future investment may require significant debt or equity financing. Retrieved November 24, 2026.

Independent recomputation produced:

- A: explicit PV $16,553.1097 plus terminal PV $40,002.0146 = $92.0905 per share.
- B: explicit PV $(4,581.9282) plus terminal PV $3,354.9572 = $(1.9979) unfloored, $0.00 floored.
- C: explicit PV $(27,133.4935) plus terminal PV $(12,159.3827) = $(63.9818) unfloored, $0.00 floored.
- D: unchanged zero recovery.
- R1 effect: +$0.0522 weighted.
- R2 effect: −$3.2070 weighted.
- Exact weighted value: $23.0226.
- Printed-table calculation: `0.25 × $92.09 = $23.0225`, which rounds to $23.02.
- Probabilities total exactly 1.000000000000, use permitted 0.05 steps, and all operating-balance checks equal zero.
- All four previously reported sensitivities reproduce.
- The final JSON parses and contains only `name`, `probability`, and `fair_value`.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Durable Platform | 0.25 | $92.09 |
| B | Contracted Operator | 0.40 | $0.00 |
| C | Capacity Reset | 0.25 | $0.00 |
| D | Creditor Restructuring | 0.10 | $0.00 |

**Weighted fair value: $23.02 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Durable Platform","probability":0.25,"fair_value":92.09},
  {"name":"Contracted Operator","probability":0.40,"fair_value":0.00},
  {"name":"Capacity Reset","probability":0.25,"fair_value":0.00},
  {"name":"Creditor Restructuring","probability":0.10,"fair_value":0.00}
]
```