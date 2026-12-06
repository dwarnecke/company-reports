# Meta Platforms review — November 30, 2026

All six outcome values reproduced to the cent. The review corrected one rounding error in Refute’s explanation of first-period borrowing. The calculation already used the full-precision amount, so the correction leaves the outcome values and probabilities unchanged.

I rebuilt the five going-concern valuations from their fiscal drivers, starting with December 2026 and January–November 2027. The rerun checked the affected opening balances, calendar tax allocation, owner cash flow, annual discounting, and period-11 reinvestment at `(g / R) × NOPAT`. All 50 annual balance sheets balanced, all four sensitivities reproduced for each going-concern outcome, and all 29 entries in the earlier change logs reconciled. Financial Restructuring reproduced $237.613 billion of recoveries against $271.497 billion of claims, or −$11.00 per share after two years of discounting and $0.00 after the common-equity floor. [Independent review calculations](<C:/Users/Dylan/projects/company-reports/META/META-20261130T211346Z-92c2/workings/06-review-meta-recompute.ps1>)

The discount rate reproduced at **9.34%**, from the November 30 10-year Treasury par yield of **4.93%** and Damodaran’s November 1 trailing-12-month adjusted-payout premium of **4.41%**. The **2.577241253 billion** diluted-share denominator reproduced from the October 20 Class A and B counts plus September-quarter incremental dilution. It remains a proxy for November 30. External sources below were reopened on November 30, 2026. [U.S. Treasury, November 30 daily par yield curve, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, November 1 implied U.S. equity risk premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Meta, November information statement, p. 69](https://www.sec.gov/Archives/edgar/data/1326801/000162828026068935/meta-20261102.htm), [Meta, September Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm)

## Applied findings checked

- **R1 and R2.** The prospectuses confirm the additional preferred issuance and the offering expenses and underwriter payments. The preferred option added an estimated $1.869 billion of proceeds and $1.875 billion of liquidation preference. The proceeds bridge reproduced $99.762835 billion of estimated cash and securities and $94.306835 billion of preferred-adjusted excess assets before legacy claims and the common forward. The signed weighted effects reproduced at −$0.002247 for R1 and −$0.016156 for R2. [Meta, USD notes prospectus, Recent Developments and Underwriting](https://www.sec.gov/Archives/edgar/data/1326801/000119312526448015/d135326d424b5.htm), [Meta, EUR notes prospectus, cover and Underwriting](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450754/d44678d424b5.htm), [Meta, preferred prospectus, cover and Underwriting](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436405/d133631d424b5.htm), [Meta, common forward prospectus, p. S-24](https://www.sec.gov/Archives/edgar/data/1326801/000119312526436410/d94886d424b5.htm), [ECB, November 30 USD reference rate](https://www.ecb.europa.eu/stats/policy_and_exchange_rates/euro_reference_exchange_rates/html/index.en.html)
- **R3 and R4.** Reallocating pretax earnings and opening interest between fiscal-year slices reproduced R3’s +$0.100171 weighted effect. Meta’s November 5 filing confirms 46 million forward shares, and the confirmations give the $622.91875 initial price. Using the model’s first-period settlement date reproduced $26.201996 billion of discounted proceeds and R4’s −$0.152123 weighted effect after dilution. [Model, normalized cash taxes](<C:/Users/Dylan/projects/company-reports/META/META-20261130T211346Z-92c2/03-model.md:124>), [Meta, November 5 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450074/d166273d8k.htm), [Morgan Stanley confirmation, Exhibit 10.1, General Terms](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450074/d166273dex101.htm), [Goldman Sachs confirmation, Exhibit 10.2, General Terms](https://www.sec.gov/Archives/edgar/data/1326801/000119312526450074/d166273dex102.htm)
- **R5 and R6.** The FY2025 lease table supports the $0.308 billion current portion of the finance-lease proxy and R5’s +$0.094278 weighted effect. Multiplying $0.308 billion by the debt share of `84.853 / 285.889` gives a $0.091415633340 billion reduction in first-period borrowing, or **$0.091416 billion** at the precision used in Refute’s explanation. The independent cost build also reproduced R6’s $30.7 billion of period-9 sales and marketing expense in E and its zero valuation effect. [Meta, FY2025 Form 10-K, Note 7, lease maturity table](https://www.sec.gov/Archives/edgar/data/1326801/000162828026003942/meta-20251231.htm), [Refute, corrections R5 and R6](<C:/Users/Dylan/projects/company-reports/META/META-20261130T211346Z-92c2/04-refute.md:66>)
- **C1 and C2.** Meta confirmed evaluating external offers for spare compute, which supports keeping compute sales as a possible revenue source in B. AMD’s filings confirm a purchase-linked warrant with vesting conditions and disclose its accounting figures jointly for Meta and OpenAI. The sources support retaining both prospects within their existing outcomes, with zero separately modeled proceeds and zero change in weighted value. [Meta, Q2 follow-up call, p. 5](https://s21.q4cdn.com/399680738/files/doc_financials/2026/q2/META-Q2-2026-Follow-Up-Call-Transcript.pdf#page=5), [AMD, Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/2488/000000248826000045/amd-20260223.htm), [AMD, September Form 10-Q, Note 14](https://ir.amd.com/financial-information/sec-filings/content/0000002488-26-000191/amd-20260926.htm), [AMD, November Form S-3ASR, Selling Stockholders, footnote 1](https://ir.amd.com/financial-information/sec-filings/content/0001193125-26-472370/0001193125-26-472370.pdf#page=20)

The probabilities sum to exactly **1.00** and follow the required increments. The values as printed give **$624.768300** per share before rounding. The final JSON parses as a bare array and matches the six names, probabilities and per-share values in the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Durable Ad Franchise | 0.50 | $770.90 |
| B | AI Commerce Platform | 0.20 | $776.44 |
| C | Ad Signal Loss | 0.15 | $345.68 |
| D | Attention Migration | 0.10 | $193.11 |
| E | Forced Separation | 0.03 | $428.91 |
| F | Financial Restructuring | 0.02 | $0.00 |

## Weighted fair value

**$624.77 per Class A share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Refute’s R5 explanation rounded the first-period borrowing reduction to $0.091415 billion instead of $0.091416 billion. [Refute, correction R5](<C:/Users/Dylan/projects/company-reports/META/META-20261130T211346Z-92c2/04-refute.md:66>) | Confirmed, applied | $0.000000 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---|---|---|---|

```json
[
  {"name": "Durable Ad Franchise", "probability": 0.50, "fair_value": 770.90},
  {"name": "AI Commerce Platform", "probability": 0.20, "fair_value": 776.44},
  {"name": "Ad Signal Loss", "probability": 0.15, "fair_value": 345.68},
  {"name": "Attention Migration", "probability": 0.10, "fair_value": 193.11},
  {"name": "Forced Separation", "probability": 0.03, "fair_value": 428.91},
  {"name": "Financial Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```