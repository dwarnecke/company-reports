# WMT — Review stage

The corrected model recomputes successfully. No outcome, probability, sensitivity, or per-share value needs changing.

One presentation error is fixed: the compare-stage outcome table included the probability-weighted conclusion as a fifth pseudo-outcome. That row is removed and the weighted value is stated separately, ensuring the outcome probabilities sum to 1 and the JSON contains exactly four outcomes.

## Applied-finding checks

- **R1 — discount rate:** Treasury’s November 24 row gives a 4.91% 10-year yield, versus 4.92% on November 23. With Damodaran’s November 1 adjusted-payout ERP of 4.41%, `r = 9.32%`. Recalculation changes the exact weighted value from $38.777598 to $38.841345, an effect of $0.063746 or **+$0.06 per share**. Sources reopened: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 23–24 rows](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value=2026), lines 792–793; and [Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1 update; retrieved November 24, 2026.
- **R2 — debt fraction:** Walmart’s October 31 balance sheet supports debt of $64,292 million; the retained January investment fair value is $5,675 million. The recomputed debt fraction is `64,292 / 151,946 = 0.4231240046`, exactly the fraction used in the schedules. The correction was only to the report’s displayed number, so its valuation effect remains zero. Sources reopened: [Walmart FY27 Q3 release, balance sheet lines 273–323](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm) and [Walmart FY2026 Form 10-K, Note 7 lines 2166–2182](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm); retrieved November 24, 2026.
- **R3 — ROIC timing:** Walmart’s disclosure states that averages use current and prior comparative-period endpoints. October 2025 and October 2026 invested capital under the model’s investment convention are $139,382 million and $151,946 million. Normalized NOPAT of $25,486.6 million produces ROIC of 17.4968%; removing the undisclosed investment offset from both endpoints produces 16.8407%. This was a historical benchmark correction and did not change any outcome’s terminal `R`. Source reopened: [Walmart FY27 Q3 release, ROI calculation lines 707–758](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm), retrieved November 24, 2026.
- Compare findings C1–C5 were all rejected, so there is no compare-stage change to recheck.

## Independent outcome recomputation

The separate review function rebuilt period-one timing, all ten periods’ revenue, income, reinvestment, borrowing and owner cash flow, repeated-multiplication discount factors, period-11 reinvestment, terminal value, excess assets and per-share value. No schedule changed, so no schedule is reprinted.

| ID | Explicit-period PV | Period-11 NOPAT | Period-11 net investment | Terminal value | Equity value | Earlier exact value | Review exact value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $143,333.182 | $45,822.885 | $11,913.950 | $559,552.047 | $380,795.035 | $47.886700 | $47.886700 |
| O2 | $122,587.964 | $34,355.605 | $9,815.887 | $386,536.661 | $289,077.580 | $36.352814 | $36.352814 |
| O3 | $71,123.332 | $16,479.037 | $3,536.274 | $152,541.092 | $141,626.172 | $17.810132 | $17.810132 |
| O4 | $82,857.842 | $27,373.740 | $6,517.557 | $290,696.538 | $210,033.105 | $26.412614 | $26.412614 |

The reusable calculation is [06-review-final.ps1](/C:/Users/Dylan/projects/company-reports/WMT/WMT-20261124T201952Z-165d/workings/06-review-final.ps1). It uses decimal arithmetic, passed `8 × 7 = 56`, and successfully constructed and parsed the final JSON.

## Final checks

- Probability sum: **1.0000000000**, within `1e-9`.
- Probability steps: every probability is a multiple of 0.05.
- All four outcomes have a name, probability and per-share value.
- Refute change log: O1–O4 all contain R1 before-and-after values matching the recomputation.
- Weighted value from exact values: **$38.841345**.
- Weighted value from the printed values:  
  `0.50×47.89 + 0.30×36.35 + 0.15×17.81 + 0.05×26.41 = 38.842`, which rounds to **$38.84**.
- JSON: parses as a bare four-object array; every object has exactly `name`, `probability`, and `fair_value`, matching the final outcome table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Flywheel | 0.50 | $47.89 |
| O2 | Scale Retailer | 0.30 | $36.35 |
| O3 | Channel Erosion | 0.15 | $17.81 |
| O4 | Forced Reset | 0.05 | $26.41 |

**Weighted fair value: $38.84 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The compare-stage Outcome table included its $38.84 weighted summary as a fifth `PW` outcome, which would make the table’s probabilities total 2.00 and prevent the required four-outcome JSON from matching; compare-stage Outcome table in `05-compare.md`. | Confirmed—applied; weighted value moved outside the outcome table | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Integrated Flywheel","probability":0.50,"fair_value":47.89},
  {"name":"Scale Retailer","probability":0.30,"fair_value":36.35},
  {"name":"Channel Erosion","probability":0.15,"fair_value":17.81},
  {"name":"Forced Reset","probability":0.05,"fair_value":26.41}
]
```