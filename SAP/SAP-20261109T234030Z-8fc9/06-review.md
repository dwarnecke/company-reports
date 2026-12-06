# SAP — Final review

Two small errors required correction:

1. The Treasury source now includes a November 9, 2026 observation of **4.88%**, superseding the November 6 value of 4.86%. The final hurdle rate is therefore **9.29% = 4.88% + 4.41%**.
2. Period-end labels were one day early. Periods now end each **November 9**, matching the November 9, 2026 valuation date.

No operating drivers, outcome definitions, probabilities, owner-cash flows, financing paths, or partition thresholds changed.

## Final constants and source check

- **Treasury term — sourced fact:** 4.88% nominal 10-year par yield on November 9, 2026. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” 11/09/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- **ERP term — sourced fact:** 4.41% on November 1, 2026, trailing 12-month adjusted payout. [Damodaran, “Equity Risk Premiums,” November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- **Hurdle rate — derived:** `r = 0.0488 + 0.0441 = 0.0929`, or **9.29%**. Rate sources were retrieved November 9, 2026 at 19:07 CST.
- **Diluted shares:** 1,157m ADS/ordinary shares.
- **Excess assets:** €13,337m.
- **Operating invested capital — derived:** `€46,461m equity + €8,550m debt − €6,763m excess liquidity − €6,574m equity securities = €41,674m`. SAP reported €46,461m total equity at September 30, 2026. [SAP, “Quarterly Statement Q3 2026,” p. 10, Consolidated Statements of Financial Position](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf). The €6,574m securities amount is from [SAP’s 2025 Form 20-F, Note D.6, Equity Investments, p. F-57](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).
- **Leverage — derived:** `L = €8,550m / €41,674m = 20.51638912%`.

## Independent recomputation

Every outcome was rebuilt from its driver arrays through revenue, income, owner cash, debt, invested capital, annual discount factors and terminal value. All operating balance sheets balanced exactly. Amounts below are €m except per-share values.

| Outcome | Post-Compare value | Review explicit PV | Terminal value | Terminal PV | Excess assets | Review value, exact | Final value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | €202.131881 | 83,575.155030 | 331,076.207797 | 136,183.255674 | 13,337 | €201.465351 | **€201.47** |
| O2 | €150.568152 | 69,300.130912 | 221,390.960534 | 91,065.866626 | 13,337 | €150.132236 | **€150.13** |
| O3 | €92.994033 | 43,175.751372 | 123,518.074803 | 50,807.316156 | 13,337 | €92.757189 | **€92.76** |
| O4 | €53.878780 | 32,233.005244 | 40,543.346309 | 16,676.900261 | 13,337 | €53.800264 | **€53.80** |
| O5 | €1.316507 | 1,523.727240 | — | — | — | €1.316964 | **€1.32** |

The higher rate slightly raises O5 because its adverse later owner cash is discounted more heavily; the common recovery remains zero.

The earlier terminal-return correction also reproduced without further change. Terminal NOPAT/period-10 invested capital remains **37.4942% for O1, 30.5387% for O2, 17.3174% for O3 and 9.6983% for O4**.

The reproducible calculation is in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/SAP/SAP-20261109T234030Z-8fc9/workings/06-review-final.ps1), with results in [06-review-final-output.txt](C:/Users/Dylan/projects/company-reports/SAP/SAP-20261109T234030Z-8fc9/workings/06-review-final-output.txt).

## Corrected schedule dates

Only the date labels changed; operating cash flows and annual discount exponents did not.

| Period | Correct end date |
|---:|---|
| 1 | 2027-11-09 |
| 2 | 2028-11-09 |
| 3 | 2029-11-09 |
| 4 | 2030-11-09 |
| 5 | 2031-11-09 |
| 6 | 2032-11-09 |
| 7 | 2033-11-09 |
| 8 | 2034-11-09 |
| 9 | 2035-11-09 |
| 10 | 2036-11-09 |

## Probability, partition and JSON checks

The probabilities sum to **1.0000000000**. The ordered partition remains:

1. Default, court-led restructuring or liquidation → O5.
2. Otherwise, qualifying agent-interface erosion → O4.
3. Otherwise, qualifying costly cloud conversion → O3.
4. Otherwise, qualifying paid-AI and retention evidence → O1.
5. Residual future → O2.

First-match assignment makes every pair exclusive, and O2’s residual rule makes the set exhaustive. Each representative schedule assigned to its own outcome under these tests. The rate and date corrections do not alter any tested operating variable.

The final JSON parses, contains five unique IDs, encodes probabilities and fair values as numbers, sums to probability 1, and matches the rounded outcome table. Its rounded-value weighted calculation is €140.6143; the unrounded schedules give €140.613756. Both round to **€140.61**.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | O1 | 0.24 → 0.24 | €202.13 → €201.47 |
| V1 | O2 | 0.47 → 0.47 | €150.57 → €150.13 |
| V1 | O3 | 0.17 → 0.17 | €92.99 → €92.76 |
| V1 | O4 | 0.11 → 0.11 | €53.88 → €53.80 |
| V1 | O5 | 0.01 → 0.01 | €1.32 → €1.32 |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Data Flywheel | 0.24 | €201.47 |
| O2 | Suite Migration Harvest | 0.47 | €150.13 |
| O3 | Costly Cloud Conversion | 0.17 | €92.76 |
| O4 | Agent Interface Erosion | 0.11 | €53.80 |
| O5 | Terminal Distress | 0.01 | €1.32 |

**Weighted fair value: €140.61 per ADS**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | At review retrieval, Treasury’s already-recorded daily-rate source contained a November 9, 2026 10-year par yield of 4.88%. The model’s mechanical “newest published” rule therefore requires `r = 4.88% + 4.41% = 9.29%`, not 9.27%. | Confirmed | Yes | Exact to shown precision: O1 **−€0.666530**; O2 **−€0.435916**; O3 **−€0.236845**; O4 **−€0.078516**; O5 **+€0.000457**; weighted **−€0.413743**. |
| V2 | Calculation error | Model and refute schedules labeled periods as ending November 8, although the policy requires each period to end exactly one through ten years after the November 9 valuation date. Labels were corrected to November 9, 2027–2036; cash timing exponents were already annual. | Confirmed | Yes | Exact: **€0.00** for every outcome and weighted value. |

```json
[
  {
    "id": "O1",
    "name": "AI Data Flywheel",
    "description": "Paid AI agents and Business Data Cloud become independent purchase drivers while retention and internal efficiencies support strong owner-cash conversion.",
    "probability": 0.24,
    "fair_value": 201.47
  },
  {
    "id": "O2",
    "name": "Suite Migration Harvest",
    "description": "Switching costs and maintenance deadlines drive cloud migration while AI remains mainly bundled and cloud subscriptions replace declining support.",
    "probability": 0.47,
    "fair_value": 150.13
  },
  {
    "id": "O3",
    "name": "Costly Cloud Conversion",
    "description": "Cloud demand persists, but infrastructure, AI compute, incentives, adoption support and acquisitions keep normalized owner-cash conversion structurally weak.",
    "probability": 0.17,
    "fair_value": 92.76
  },
  {
    "id": "O4",
    "name": "Agent Interface Erosion",
    "description": "External agents and specialist applications control material workflows, causing renewal and module losses while SAP retains only part of its record-system economics.",
    "probability": 0.11,
    "fair_value": 53.80
  },
  {
    "id": "O5",
    "name": "Terminal Distress",
    "description": "A catastrophic operating, cyber, legal or governance failure causes default, court-led restructuring or liquidation with no common recovery.",
    "probability": 0.01,
    "fair_value": 1.32
  }
]
```