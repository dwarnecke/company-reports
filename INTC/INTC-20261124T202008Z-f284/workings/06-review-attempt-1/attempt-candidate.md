# Review — Intel Corporation

The corrected model recomputes without a driver, timing, discounting, terminal-value or per-share error. Refute’s and Compare’s applied changes both reproduce.

One presentation error required correction: the final JSON must contain cent-rounded outcome values and match the printed outcome table. Weighting those printed values produces **$21.97**, not the $21.96 obtained by rounding the unrounded $21.9633 portfolio value. No underlying outcome value, probability or sensitivity changes.

All sources were reopened and retrieved November 24, 2026.

## Independent recomputation

Inputs re-derived where prior changes touched them:

- TTM revenue: **$59,892 million**.
- Excess assets: **$56,813.8 million**.
- Corrected invested capital: **$124,876.2 million**.
- Debt share `L`: **40.14696155071983292252647022%**.
- Diluted shares: **5,440 million**.
- Discount rate `r`: **9.32%**; terminal growth `g`: **3.8%**.
- O1 and O2 period-1 gross capex: **$20,000 million**.
- Cash occurs at period end; discount factors were rebuilt by repeated decimal division.

| ID | Compare value | Review recomputation | PV periods 1–10 | Terminal value | PV terminal | Unfloored equity |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $37.6660 | $37.6660 | $50,861.1 | $237,021.8 | $97,228.2 | $204,903.1 |
| O2 | $17.9278 | $17.9278 | $10,103.6 | $74,619.9 | $30,609.6 | $97,527.1 |
| O3 | $24.6470 | $24.6470 | $23,794.1 | $130,352.5 | $53,471.6 | $134,079.5 |
| O4 | $4.4626 | $4.4626 | $(23,916.7) | $(21,015.6) | $(8,620.8) | $24,276.3 |
| O5 | $0.0000 | $0.0000 | N/A | N/A | N/A | Negative recovery, floored at zero |

For every going concern, terminal net investment exactly equals `(g / R) × period-11 NOPAT`. Every operating-balance-sheet residual recomputed to zero.

## Applied-finding audit

C1 is supported. Intel forecasts **5.44 billion Q4 fully diluted shares**, reflecting a full quarter of the August offering; FPI independently used 5.44 billion. [Intel, Q3 2026 prepared remarks, outlook lines 107–118](https://d1io3yog0oux5.cloudfront.net/_ae41de1e3c92a2d70014908a6d92f612/intel/db/887/9273/prepared_remarks/Q3%2726_Prepared_Remarks.pdf); [FPI, Intel report, lines 96 and 128](https://www.fairpriceindex.com/stock/INTC/reports/2026-11-02). Recomputing with 5,440 million rather than 5,373 million shares changes weighted value from $22.4569 to $22.1803, reproducing **−$0.2766**.

C2 is supported at the conservative floor applied. Intel says 2026 gross capex remains on track for **$20 billion** and 2027 gross capex will be “up strongly.” This supports replacing O1/O2’s respective $18.060 billion and $17.010 billion period-1 amounts with no less than $20 billion, but not FPI’s unsourced approximately $30 billion figure. [Intel, Q3 2026 prepared remarks, “Moving to CapEx,” lines 117–120](https://d1io3yog0oux5.cloudfront.net/_ae41de1e3c92a2d70014908a6d92f612/intel/db/887/9273/prepared_remarks/Q3%2726_Prepared_Remarks.pdf); [FPI, Intel report, lines 106–112](https://www.fairpriceindex.com/stock/INTC/reports/2026-11-02). Recomputing changes weighted value from $22.1803 to $21.9633, reproducing **−$0.2170**.

The 5.44 billion forecast is also consistent with the filing’s mechanics: Intel reported 5.315 billion outstanding shares on October 23, while diluted EPS incorporates employee awards, stock issuances and potentially dilutive escrow shares. [Intel, Q3 2026 Form 10-Q, cover page and Note 4 pp. 12–13](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm).

## Control checks

- Probabilities sum exactly to **1.00**, within `1e-9`.
- Every probability is in 0.05 increments.
- All outcomes have an ID, name, probability and value.
- C1 appears in Compare’s change log for O1–O4; C2 appears for O1 and O2.
- All Compare sensitivities independently reproduce.
- The final JSON parses and contains exactly `name`, `probability` and `fair_value`.
- Using the final printed cent values:

`0.25 × $37.67 + 0.40 × $17.93 + 0.20 × $24.65 + 0.10 × $4.46 + 0.05 × $0.00 = $21.9655`, which rounds to **$21.97**.

No schedules are reprinted because no outcome schedule was changed in Review.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Foundry Breakout | 0.25 | $37.67 |
| O2 | Internal IDM | 0.40 | $17.93 |
| O3 | Fabless Pivot | 0.20 | $24.65 |
| O4 | Franchise Erosion | 0.10 | $4.46 |
| O5 | Financial Restructuring | 0.05 | $0.00 |

## Weighted fair value

**$21.97 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Compare reported the unrounded portfolio value, but Review requires weighting the cent-rounded outcome values printed in the final table and JSON; decimal recomputation gives $21.9655. | Confirmed — weighted presentation corrected from $21.96 to $21.97; no outcome changed | **+$0.01/share** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Foundry Breakout","probability":0.25,"fair_value":37.67},
  {"name":"Internal IDM","probability":0.40,"fair_value":17.93},
  {"name":"Fabless Pivot","probability":0.20,"fair_value":24.65},
  {"name":"Franchise Erosion","probability":0.10,"fair_value":4.46},
  {"name":"Financial Restructuring","probability":0.05,"fair_value":0.00}
]
```