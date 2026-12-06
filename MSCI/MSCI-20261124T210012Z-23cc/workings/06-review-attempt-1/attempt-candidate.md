# MSCI — Review

No errors requiring correction were found. The final probability-weighted fair value remains **$371.35 per share**.

## Independent recomputation

The review independently rebuilt each changed going-concern outcome from the segment drivers, reinvestment ratios, financing policy and period timing without calling the prior valuation function.

- **O1:** explicit-period PV $12,635.598 plus terminal PV $17,573.488 = $30,209.086 equity value; divided by 71.7 million shares = **$421.326167**, matching $421.33.
- **O2:** $13,436.832 plus $20,808.506 = $34,245.339; divided by 71.7 = **$477.619788**, matching $477.62.
- **O3:** $6,062.239 plus $8,311.673 = $14,373.912; divided by 71.7 = **$200.472969**, matching $200.47.
- **O4:** $2,291.519 plus $4,876.081 = $7,167.599; divided by 71.7 = **$99.966519**, matching $99.97.
- **O5:** unfloored recovery is −$7,114.7 million, or −$99.228731 per share; the zero equity floor gives **$0.00**.

For every going concern, the period-11 reinvestment independently equaled `(g / R) × NOPAT`, discount factors were constructed by repeated decimal division, and the terminal value used the corrected 9.32% discount rate. No schedule changed, so none is reprinted.

## Applied-finding audit

- **Discount rate:** Treasury’s November 24 row reports 4.91% for the 10-year nominal par yield, and Damodaran reports a 4.41% November 1 trailing-12-month adjusted-payout ERP. Their sum is 9.32%. The Compare-stage effect reproduces at **+$0.660018 per share weighted**. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, 11/24/2026 row and maturity order at lines 793 and 807](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, *Equity Risk Premiums*, line 13](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Retrieved November 24, 2026.

- **Diluted shares:** MSCI reported 71.5 million actual shares on October 13 and a latest-quarter 0.2 million dilutive effect. The derived 71.7 million count and its Refute-stage **+$3.076237 weighted effect** reproduce. [MSCI, *Q3 2026 Form 10-Q*, cover line 66 and Note 4 lines 701–719](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm). Retrieved November 24, 2026.

- **Working capital:** Including prepaid income taxes and income taxes payable independently reproduces TTM working-capital investment of **$55.071 million**. This corrected a baseline disclosure but had no forecast or valuation effect. [MSCI, *2025 Form 10-K*, cash-flow statement lines 2293–2323](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm); [MSCI, *Q3 2026 Form 10-Q*, cash-flow changes lines 506–515](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm). Retrieved November 24, 2026.

- **Sensitivities:** The independent implementation confirmed that “without new borrowing” removes positive borrowing but retains scheduled repayments, and that the pre-fade test holds operating margin, D&A, capex and working-capital ratios at period 3. All four sensitivities reproduce.

## Integrity checks

- Probabilities sum to **1.000000000**, within `1e-9`.
- Probabilities comply with the Weigh-stage increments.
- Every outcome has a unique ID, name, probability and value.
- Compare’s C1 change log contains all four outcomes whose values changed; O5 remained zero.
- The printed outcome values give:

`0.55×421.33 + 0.20×477.62 + 0.20×200.47 + 0.04×99.97 + 0.01×0.00 = 371.3483`, which rounds to **$371.35**.

- The final JSON parses as a bare array, contains exactly `name`, `probability` and `fair_value`, and matches the outcome table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Durable core | 0.55 | $421.33 |
| O2 | Data platform | 0.20 | $477.62 |
| O3 | Moat erosion | 0.20 | $200.47 |
| O4 | Trust fracture | 0.04 | $99.97 |
| O5 | Financial restructuring | 0.01 | $0.00 |

**Weighted fair value: $371.35 per share**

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
  {"name": "Durable core", "probability": 0.55, "fair_value": 421.33},
  {"name": "Data platform", "probability": 0.20, "fair_value": 477.62},
  {"name": "Moat erosion", "probability": 0.20, "fair_value": 200.47},
  {"name": "Trust fracture", "probability": 0.04, "fair_value": 99.97},
  {"name": "Financial restructuring", "probability": 0.01, "fair_value": 0.00}
]
```