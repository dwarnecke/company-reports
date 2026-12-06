# Intuit Inc. — Final Review

The corrected model passes the final review. No outcome, probability or per-share value changes.

## Recalculation results

All five outcomes were rebuilt from their period-1 segment timing, corrected growth paths, margins, reinvestment ratios, financing share, interest path and terminal assumptions.

| Outcome | Pre-Refute value | Refute value | Review recomputation | Refute effect |
|---|---:|---:|---:|---:|
| O1 Platform flywheel | $557.62 | $604.07 | **$604.07** | +$46.45 |
| O2 Business-led growth | $406.83 | $463.43 | **$463.43** | +$56.60 |
| O3 Consumer-led recovery | $372.43 | $389.75 | **$389.75** | +$17.32 |
| O4 Installed-base harvest | $311.70 | $353.32 | **$353.32** | +$41.62 |
| O5 Workflow displacement | $106.75 | $123.90 | **$123.90** | +$17.15 |
| **Probability-weighted** | **$392.61** | **$435.06** | **$435.06** | **+$42.45** |

The exact recomputed weighted value is $435.0575976202, which rounds to **$435.06**. Using the displayed two-decimal outcome values gives $435.0585, which also rounds to **$435.06**.

Additional checks:

- Probabilities sum exactly to 1.00, within the required \(10^{-9}\) tolerance.
- Periods end November 12 of 2027 through 2036.
- Every operating balance sheet balances within the script’s decimal tolerance.
- The corrected TTM bridge remains $6.587 billion of owner cash.
- The SPV-funded share independently recomputes to 54.7095%.
- Terminal cash reproduces at $14,217.69m, $10,725.23m, $9,159.94m, $8,710.33m and $2,667.07m for O1–O5.
- The final JSON parses, contains five objects, has exactly the required three fields and matches the rounded outcome table.

## Applied-finding audit

- **R1:** The corrected growth paths now implement the ranges defined in Weigh. The five per-share changes and weighted +$42.45 effect reproduce.
- **R2:** Intuit’s FY2026 10-K states that the lending SPV facilities are non-recourse and settle only from SPV assets. Reclassification leaves mechanical owner cash at $6.587 billion. ([FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/896878/000089687826000037/intu-20260731.htm), pp. 48 and 77.)
- **R3:** The same filing reports $1.5 billion of business loans, $94 million of consumer loans and $179 million of held-for-sale business loans against $970 million of SPV borrowing. The corrected approximate funded share remains 54.710%. (Form 10-K, pp. 73–77.)
- **R4:** The sensitivity correction’s individual and weighted effects add correctly; it has no main-value effect.
- **R5:** Outcome-dependent moat durability remains internally consistent: O1–O4 retain the barriers and O5 assumes erosion.
- **C1:** Intuit’s FY2027 guidance explicitly includes $2.020 billion of SBC in both GAAP and non-GAAP measures, supporting Compare’s use of GAAP consensus net income. ([Investor Day reconciliation](https://investors.intuit.com/news-events/press-releases/detail/1323/intuit-hosts-investor-day-reaffirms-first-quarter-and-fiscal-2027-guidance), Table 1.)
- **C4:** The Affirm announcement confirms a multi-year, exclusive QuickBooks Payments integration and that Affirm performs transaction underwriting. The absence of disclosed economics supports the zero valuation effect. ([Intuit–Affirm announcement](https://investors.intuit.com/news-events/press-releases/detail/1298/intuit-partners-with-affirm-to-provide-pay-over-time-offering-for-quickbooks-online), partnership and operating-description paragraphs.)

No changed schedule is reprinted because the review made no schedule change.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform flywheel | 25% | **$604.07** |
| O2 | Business-led growth | 30% | **$463.43** |
| O3 | Consumer-led recovery | 12% | **$389.75** |
| O4 | Installed-base harvest | 25% | **$353.32** |
| O5 | Workflow displacement | 8% | **$123.90** |

**Weighted fair value: $435.06 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **V1** | Calculation error | Compare’s P1 gap table displayed $13.91m total, $13.47m scale and $0.45m margin, which appear to sum to $13.92m because each component was rounded independently. Exact amounts are $13.9146m total = $13.4672m scale + $0.4474m margin. Correction: retain unrounded arithmetic or show four decimals. | **Confirmed** | **Yes—display precision corrected** | O1–O5 and weighted value: **$0.00 exact** |

```json
[
  {"name":"Platform flywheel","probability":0.25,"fair_value":604.07},
  {"name":"Business-led growth","probability":0.30,"fair_value":463.43},
  {"name":"Consumer-led recovery","probability":0.12,"fair_value":389.75},
  {"name":"Installed-base harvest","probability":0.25,"fair_value":353.32},
  {"name":"Workflow displacement","probability":0.08,"fair_value":123.90}
]
```