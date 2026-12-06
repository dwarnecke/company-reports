# 06 | PayPal Holdings, Inc. — Review

The final probability-weighted fair value is **$80.49 per Nasdaq common share as of November 30, 2026**. The independent rebuild reproduced all six published outcome values, the applicable sensitivities and the Refute and Compare change logs. No review fixes were needed.

I rebuilt revenue, operating costs, reinvestment and debt from the original drivers, then reapplied the accepted corrections in order. The rebuild used the November 30 annual payment dates, a 9.34% discount rate, 839.658298 million diluted shares and $7.640919 billion of modeled excess assets. It reproduced the annual balance-sheet rolls, period-11 reinvestment and terminal values for A–D, the period-2 sale proceeds for E, and the zero common recovery after the equity floor for F. Sources were rechecked November 30, 2026. [U.S. Treasury, November 30 nominal 10-year par yield](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) · [Aswath Damodaran, November 1 adjusted-payout implied premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?source=content_type%3Areact%7Cfirst_level_url%3Aarticle%7Csection%3Amain_content%7Cbutton%3Abody_link) · [PayPal, Q3 2026 Form 10-Q, cover, balance sheet and Notes 9 and 12](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm)

- **R1.** Filed capitalized software compensation of $134 million in FY2025 plus $90 million in nine months 2026 less $101 million in nine months 2025 gives $123 million trailing, or 0.3586529% of sales. The economic capex adjustment reduced weighted value by **$0.7543 per share**. [PayPal, FY2025 Form 10-K, stock-based compensation table](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm) · [PayPal, Q3 2026 Form 10-Q, cash-flow statement and Note 15](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm)
- **R2.** PayPal’s Venmo cohort comparison establishes higher debit spend among users who enabled direct deposit. The product terms confirm the switching mechanism, while the cohort disclosure leaves the scale of protected profits unverified. Setting C’s terminal return to 9.34% raises period-11 net investment from $1.512 billion to $1.862 billion and reduces weighted value by **$0.1140 per share**. [PayPal, 2025 Investor Day, note to slide 37](https://s205.q4cdn.com/901458612/files/doc_downloads/2025/03/19/Investor-Day-2025_Drive-Consumer-Selection-and-Monetization.pdf#page=48) · [Venmo, U.S. User Agreement, Direct Deposit and Direct Debits](https://venmo.com/legal/us-user-agreement)
- **R3.** PayPal’s amended filing places the $6 million CFO signing payment in period 1. Charging it once in A–E, with the existing judgment of zero incremental tax benefit, reduces weighted value by **$0.0065 per share**. [PayPal, November 24 Form 8-K/A, Item 5.02](https://www.sec.gov/Archives/edgar/data/1633917/000119312526476056/d182608d8ka.htm) · [26 U.S.C. §162(m), covered officers and deduction limit](https://uscode.house.gov/us/usc/119-124/t26/s162/)
- **R4 and C5.** Visa’s filed carrying debt, equity and tax inputs reproduce the corrected **38.79%** benchmark. Commerce’s prepared remarks confirm the potential white-label payments arrangement and its relevance to B and D. Both findings reproduce a **$0.00** numerical effect. [Visa, FY2026 Form 10-K, balance sheet, statement of operations and Note 10](https://www.sec.gov/Archives/edgar/data/1403161/000140316126000134/v-20260930.htm) · [Commerce, Q3 2026 prepared remarks, pp. 4 and 6](https://investors.bigcommerce.com/static-files/7e958220-8e97-474e-8d20-b9c7897bc03f)

The probabilities total exactly **1.00** and satisfy the required increments. The printed values produce **$80.4945** before rounding, and the full-precision rebuild produces **$80.49478153**. The JSON parses as a bare six-object array, and every name, probability and per-share value matches the table. The checks are reproducible in `workings/06-review-recompute.ps1`.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Checkout Holds | 0.30 | $115.87 |
| B | Merchant Services | 0.35 | $79.49 |
| C | Venmo Finance | 0.10 | $73.20 |
| D | Commodity Processing | 0.20 | $37.26 |
| E | Strategic Sale | 0.04 | $78.50 |
| F | Financial Distress | 0.01 | $0.00 |

**Weighted fair value $80.49 per share**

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
  {"name": "Checkout Holds", "probability": 0.30, "fair_value": 115.87},
  {"name": "Merchant Services", "probability": 0.35, "fair_value": 79.49},
  {"name": "Venmo Finance", "probability": 0.10, "fair_value": 73.20},
  {"name": "Commodity Processing", "probability": 0.20, "fair_value": 37.26},
  {"name": "Strategic Sale", "probability": 0.04, "fair_value": 78.50},
  {"name": "Financial Distress", "probability": 0.01, "fair_value": 0.00}
]
```