# Alibaba Group Holding Limited — Review

## Conclusion

No review-stage error was found. The corrected probability-weighted fair value remains **US$115.74 per BABA ADS** as of **24 November 2026**.

`[S]` denotes sourced information, `[D]` a derivation, and `[J]` a judgment. The independent review calculation is reproducible in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/BABA/BABA-20261124T201956Z-93b2/workings/06-review-final.ps1:1).

## Recalculation

Every going-concern outcome changed by Refute was recomputed from its segment growth, margin, reinvestment, tax, financing and terminal-value drivers using decimal arithmetic and repeated discounting.

| ID | Refute full-precision value | Review recomputation | Difference |
|---|---:|---:|---:|
| O1 | $241.534054 | $241.534054 | Less than $0.000001 |
| O2 | $133.262538 | $133.262538 | Less than $0.000001 |
| O3 | $40.618285 | $40.618285 | Less than $0.000001 |
| O4 | $40.171838 | $40.171838 | Less than $0.000001 |

All forty annual operating balance sheets balance with a zero residual. For every outcome, period-11 net investment independently equals `(g / R) × period-11 NOPAT`, and the discounted explicit and terminal cash flows reproduce the Refute values. None of the going-concern outcomes required the zero floor.

All sixteen previously restated sensitivities also reproduce within $0.000001 per ADS. Because Review changes no outcome, no schedule or sensitivity is reprinted below.

## Applied-finding checks

### R1 — Diluted shares

The source figures remain:

- 19,901,959,514 issued ordinary shares;
- 27,424,000 option shares;
- 192,264,069 RSU shares; and
- 3,947,118 newly granted, new-share-settled RSUs.

Dividing their sum by eight reproduces **2,515.699337625 million ADS equivalents `[D]`**. The grant is subject to acceptance and vesting, but its inclusion is consistent with the model’s full-overhang treatment of the other unvested awards. The weighted-value effect reproduces at **−$0.022832 per ADS `[D]`**. [Alibaba Group Holding Limited, *Monthly Return for October 2026*, pp. 2–6](https://www.hkexnews.hk/listedco/listconews/sehk/2026/1105/2026110501539.pdf); [Alibaba, Form 6-K Exhibit 99.1, *Grant of Awards*, pp. 1–2](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130757/tm2630460d1_ex99-1.htm). Retrieved 24 November 2026.

### R2 — Rate sensitivities

The original model visibly changed both `r` and `R` in its rate sensitivities. Refute correctly held independently benchmarked `R` fixed for O1, O2 and O4, while changing `R` with `r` for no-moat O3. The corrected sensitivity values reproduce exactly to six decimal places and have no base-value effect. [Model script, lines 355–358](C:/Users/Dylan/projects/company-reports/BABA/BABA-20261124T201956Z-93b2/workings/03-model-dcf.ps1:355).

### R3 — Historical ROIC

The sourced inputs reproduce:

- FY2026 NOPAT: `50,150 × (1 − 30,045 / 129,387) = RMB38,504.7m`;
- FY2025 invested capital: `196,852 + 1,009,858 − 374,313 = RMB832,397m`;
- FY2026 invested capital: `214,142 + 1,060,886 − 286,840 = RMB988,188m`;
- average invested capital: RMB910,292.5m; and
- historical ROIC: **4.2299% `[D]`**.

This supports Refute’s correction from 3.103% and has no valuation effect because outcome `R` is not mechanically derived from historical Alibaba ROIC. [Alibaba, FY2026 Form 20-F, consolidated balance sheets and income statements, pp. F-3–F-5; Notes 21–26, pp. F-65–F-72; VIE financial-information tables](https://www.sec.gov/Archives/edgar/data/1577552/000119312526231755/baba-20260331.htm). Retrieved 24 November 2026.

### R4 — O3 period-1 capex

The source still reports:

- September-quarter capex of RMB50,477m on RMB271,519m revenue, or **18.5906% `[D]`**; and
- six-month capex of RMB118,155m on RMB540,472m revenue, or **21.8614% `[D]`**.

O3’s corrected 20% period-1 capex ratio remains within that observed range and is consistent with its assumed 30% first-year cloud growth. Recalculation reproduces O3 at **$40.618285 per ADS**, and the weighted effect of the capex correction reproduces at **−$0.653236 per ADS `[D]`**. The precise 20% selection remains a judgment. [Alibaba, Form 6-K Exhibit 99.1, *September Quarter 2026 Results*, “Capital Expenditures” and “Capital Expenditure and Capital Commitment” sections](https://www.sec.gov/Archives/edgar/data/1577552/000110465926130115/tm2630263d1_ex99-1.htm). Retrieved 24 November 2026.

Compare adopted no findings, so it created no additional changes requiring source or calculation verification.

## Final-table checks

- Probabilities sum exactly to **1.00**, within the required `1e-9` tolerance.
- Every probability is a multiple of 0.05.
- Every outcome has an ID, name, probability and per-ADS value.
- Refute’s change log covers O1–O4 for R1 and O3 for R4; Compare made no changes.
- The unrounded schedule-weighted value is **$115.738936 `[D]`**.
- Recalculation from the values printed in the final table gives:

`0.20 × 241.53 + 0.40 × 133.26 + 0.15 × 40.62 + 0.20 × 40.17 + 0.05 × 0.00 = 115.737`

This rounds to **$115.74 per ADS**.

- The final JSON parses, contains exactly `name`, `probability` and `fair_value`, and matches the table row by row.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated AI | 0.20 | $241.53 |
| O2 | Durable Engines | 0.40 | $133.26 |
| O3 | Commerce Displacement | 0.15 | $40.62 |
| O4 | AI Capital Trap | 0.20 | $40.17 |
| O5 | Claim Fracture | 0.05 | $0.00 |

**Weighted fair value: US$115.74 per ADS**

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
  {"name": "Integrated AI", "probability": 0.20, "fair_value": 241.53},
  {"name": "Durable Engines", "probability": 0.40, "fair_value": 133.26},
  {"name": "Commerce Displacement", "probability": 0.15, "fair_value": 40.62},
  {"name": "AI Capital Trap", "probability": 0.20, "fair_value": 40.17},
  {"name": "Claim Fracture", "probability": 0.05, "fair_value": 0.00}
]
```