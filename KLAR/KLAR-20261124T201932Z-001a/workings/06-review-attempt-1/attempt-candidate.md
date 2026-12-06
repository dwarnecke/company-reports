# KLAR — Stage 6: Review

No errors requiring correction were found. All outcome values, probabilities, sensitivities, change-log entries and the final JSON pass the review controls.

## Independent recomputation

The review reran the corrected operating drivers and DCF, then independently discounted the PriceRunner claim using `[decimal]` arithmetic and repeated division. The known control `100 / 1.10 = 90.909091` passed.

The PriceRunner calculation reproduced:

- Expected future receipt: `$1,970 × 0.50 × 0.50 = $492.500 million`.
- Three-year PV at 9.32%: **$376.970500 million**.
- Going-concern addition: **$0.976504 per share**.
- O4 pre-claim value: **$(0.256631) per share**.

Every compare-stage value reproduced with a zero difference at six decimals:

- O1: `$21.331584 + $0.976504 = $22.308088`.
- O2: `$5.972246 + $0.976504 = $6.948750`.
- O3: `$0.216933 + $0.976504 = $1.193437`.
- O4: `$(0.256631) + $0.976504 = $0.719873`.

The exact weighted value is:

`0.30 × 22.308088 + 0.45 × 6.948750 + 0.20 × 1.193437 + 0.05 × 0.719873 = $10.094045`

Using the outcome values as printed to cents gives **$10.094500**. Both round to **$10.09**.

## Applied-finding source audit

**R1 — discount rate:** Treasury’s 2026-11-24 row reports **4.91%** in the 10-year column, while Damodaran reports a **4.41%** adjusted-payout implied ERP for 2026-11-01. Their unrounded decimal sum remains **9.32%**. Sources: U.S. Treasury, [Daily Treasury Par Yield Curve Rates, 11/24/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); Damodaran/NYU Stern, [Equity Risk Premiums, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm); reopened 2026-11-24. R1 remains supported.

**R2 — O1 terminal return:** Klarna’s filing confirms that distribution involved 15,740,059 partner warrants, while the cited PayPal filing contains current-period accounting returns rather than a benchmark for incremental returns on new capital. No recorded source supplies the qualifying present moat or incremental-return evidence needed for `R > r`. Sources: Klarna, [Annual Report 2025, Note 22](https://www.sec.gov/Archives/edgar/data/2003292/000162828026038366/annualreport2025.htm); PayPal, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm); reopened 2026-11-24. R2 remains supported.

**C1 — PriceRunner:** The court record confirms the SEK 14.3 billion equivalent award. Klarna’s SEC filing states **$1.97 billion**, subject to appeal, sharing arrangements and tax. Note 18 confirms both parties appealed, the entitlement remains contingent and no accounting asset was recognized. Google independently recognized an approximately $2.1 billion charge and disclosed its appeal. Sources: Stockholm Patent and Market Court, [case PMT 1860-22](https://www.domstol.se/stockholms-tingsratt/nyheter/2026/07/google-is-to-pay-damages-to-pricerunner/); Klarna, [PriceRunner SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/2003292/000162828026046370/exhibitno991pricerunnerl.htm) and [Q2 2026 Interim Statements, Note 18](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm); Alphabet, [Q2 2026 Commitments and Contingencies](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000071/R19.htm); reopened 2026-11-24. C1 and its reproduced **+$0.963673** weighted effect remain supported.

## Final controls

- Probabilities sum to exactly **1.000000000000**, within 1e-9.
- Every probability is a multiple of 0.05.
- Every outcome has an ID, name, probability and value.
- C1’s change log includes all four changed outcomes with before-and-after values.
- The cent-rounded outcome table independently produces $10.09.
- The JSON parses as four objects, contains exactly `name`, `probability` and `fair_value`, and matches the table.
- No schedule, probability, value or sensitivity requires restatement.

Review calculations are reproducible in [06-review-audit.ps1](C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261124T201932Z-001a/workings/06-review-audit.ps1).

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Network compounds | 0.30 | $22.31 |
| O2 | Competitive utility | 0.45 | $6.95 |
| O3 | Credit retrenchment | 0.20 | $1.19 |
| O4 | Bank resolution | 0.05 | $0.72 |

## Weighted fair value

**$10.09 per share**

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
  {"name":"Network compounds","probability":0.30,"fair_value":22.31},
  {"name":"Competitive utility","probability":0.45,"fair_value":6.95},
  {"name":"Credit retrenchment","probability":0.20,"fair_value":1.19},
  {"name":"Bank resolution","probability":0.05,"fair_value":0.72}
]
```