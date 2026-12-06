# FICO — Review

**Valuation date:** November 24, 2026.  
**Review conclusion:** No valuation, probability, schedule, change-log or source errors were found. The final fair value remains **$499.37 per share**.

The independent review calculation is in [06-review-recompute.ps1](/C:/Users/Dylan/projects/company-reports/FICO/FICO-20261124T210010Z-85e8/workings/06-review-recompute.ps1). It reconstructs the fiscal and rolling forecasts without calling the Refute model functions, uses decimal arithmetic and repeated multiplication for discount denominators, and validates the final JSON by parsing it.

## Recalculation

All outcomes whose values Refute changed were recomputed from their segment growth, margins, reinvestment, tax, interest, debt and covenant drivers.

| Item | O1 Standard Endures | O2 Open Duopoly | O3 Score Displacement |
|---|---:|---:|---:|
| PV of periods 1–10 | 7,702.576112 | 3,317.093000 | (1,207.503557) |
| Period-11 NOPAT | 2,111.773066 | 1,061.858423 | 467.021333 |
| Period-11 net investment | 410.622541 | 265.464606 | 175.383548 |
| Period-11 owner cash flow | 1,671.621220 | 715.463185 | 207.329036 |
| Terminal value | 28,722.014082 | 12,293.181871 | 3,562.354570 |
| PV of terminal value | 11,781.990293 | 5,042.757415 | 1,461.305145 |
| Excess assets | 153.926000 | 153.926000 | 153.926000 |
| Independently recomputed value/share | 910.918521 | 394.905905 | 18.912175 |
| Earlier stage value/share | 910.92 | 394.91 | 18.91 |
| Result | Match | Match | Match |

The terminal investments independently equal `(3.5% / R) × period-11 NOPAT`, using `R=18%`, `14%` and `9.32%`, respectively. Discounting uses `r=9.32%`, and every corrected operating-capital roll-forward balances.

No schedules changed, so none are reprinted.

## Applied-finding audit

### R1 — Operating cash and lease classification

The 10-K reports $217.599 million of cash and a $9.107 million current operating-lease liability. The source therefore supports the balance-sheet inputs used by R1. [S1]

The review independently reproduced the cash-flow identity:

`Δ operating capital = capex − D&A + Δ noncash NWC + Δ operating cash + other reinvestment`.

Adding required operating-cash investment changed the probability-weighted value by **$(0.532334)**, which rounds to the reported **$(0.53)**. The lease-liability reclassification has no separate DCF effect. `[D]`

### R2 — Excess-asset deferred taxes

The tax note reports a $15.600 million deferred-tax asset for the proposed settlement and an $11.503 million deferred-tax liability for the investment-sale gain. [S1]

The review reproduced:

- Uncorrected excess assets: $149.829 million.
- Corrected excess assets: `$149.829 + $15.600 − $11.503 = $153.926 million`.
- Weighted effect: **+$0.180535 per share**, reported as **+$0.18**. `[D]`

### R3 — Covenant-consistent financing

The credit agreement defines EBITDA to add back interest, tax, D&A, qualifying noncash charges and SBC; defines total leverage as consolidated debt less cash and marketable securities divided by four-quarter EBITDA; and imposes a 3.5× ceiling from December 31, 2027. [S2]

The independent covenant calculation reproduced O2 and O3’s corrected debt and owner-contribution paths. Its probability-weighted effect is **$(9.547606)**, which rounds to the reported **$(9.55)**. `[D]`

### R4 — Restructuring recovery presentation

The 10-K reports $10.539162 billion of treasury stock at cost and a $3.873211 billion stockholders’ deficit. These accounting balances do not constitute a sale or court recovery valuation. [S1]

With no sourced recovery valuation, the $0.00 common-equity floor remains unchanged. R4’s effect correctly remains **$0.00**.

### C1 — Consensus accounting basis

FICO’s primary reconciliation reports FY2026 non-GAAP net income of $988.300 million and non-GAAP EPS of $42.99, including an adjustment for $185.457 million of SBC. The LSEG table displays the same $988.30 and $42.99 as its historical basis. [S3, S4]

C1 therefore correctly classifies the consensus series as adjusted/non-GAAP. It changes only the comparison diagnostic and has **$0.00** valuation effect.

## Integrity checks

- Probabilities total exactly `1.000000000000`, within the required `1e-9`.
- Every probability is a multiple of 0.05.
- All four outcomes have an ID, name, probability and per-share value.
- O1–O3 appear in Refute’s change log with every before-and-after value. O4 and C1 did not change an outcome probability or value.
- From the printed values:

  `0.35 × 910.92 + 0.45 × 394.91 + 0.15 × 18.91 + 0.05 × 0.00 = 499.368`, which rounds to **$499.37**.

- Weighting the unrounded independently recomputed values gives $499.365966, also **$499.37**.
- The final JSON parses as a bare four-object array. Each object has exactly `name`, `probability` and `fair_value`, in the same order and amounts as the outcome table.

## Sources reopened

**S1 — Fair Isaac Corporation, Form 10-K for the year ended September 30, 2026**, filed November 6, 2026. Locations: balance sheet, page 57, treasury stock and stockholders’ deficit; Note 3, page 66, cash and marketable securities; tax note, page 78, $15.600 million settlement DTA and $11.503 million investment-sale DTL; lease note, page 88, $9.107 million current operating-lease liability. Retrieved again November 24, 2026. [SEC filing](https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm).

**S2 — Fair Isaac Corporation, First Amendment to Third Amended and Restated Credit Agreement**, filed June 8, 2026. Locations: line 1001, EBITDA definition; line 1299, total-leverage definition; lines 1954–1962, covenant levels and effective dates. Retrieved again November 24, 2026. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/814547/000119312526260817/d140061dex101.htm).

**S3 — Fair Isaac Corporation, “FICO Announces Earnings of $8.12 per Share for Fourth Quarter Fiscal 2026,” Exhibit 99.1**, November 4, 2026. Locations: lines 181–210, GAAP/non-GAAP reconciliation, SBC and EPS. Retrieved again November 24, 2026. [SEC exhibit](https://www.sec.gov/Archives/edgar/data/814547/000081454726000037/exhibit991erq42026.htm).

**S4 — Fair Isaac Corporation, “Stock Information — Estimates,” supplied by LSEG.** Locations: lines 397–425, historical and forecast net income; lines 138–167, EPS basis. Retrieved again November 24, 2026. [FICO investor relations](https://fico.gcs-web.com/stock-information).

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Standard Endures | 0.35 | **$910.92** |
| O2 | Open Duopoly | 0.45 | **$394.91** |
| O3 | Score Displacement | 0.15 | **$18.91** |
| O4 | Leveraged Restructuring | 0.05 | **$0.00** |

**Weighted fair value: $499.37 per share**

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
  {"name": "Standard Endures", "probability": 0.35, "fair_value": 910.92},
  {"name": "Open Duopoly", "probability": 0.45, "fair_value": 394.91},
  {"name": "Score Displacement", "probability": 0.15, "fair_value": 18.91},
  {"name": "Leveraged Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```