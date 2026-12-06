# 06 Review — Eli Lilly and Company (NYSE: LLY)

**Weighted fair value at November 30, 2026 is $671.27 per common share.** All six valuations changed in Refute reproduce to the cent, and the restructuring outcome reproduces at $0.00. Compare made no valuation changes. Review found no errors requiring a fix.

## Recalculation

I rebuilt the valuations from the product, cost, investment and financing drivers. The filed trailing baseline reproduces at **$86.462 billion revenue, $34.876 billion EBIT and $27.580 billion net income**. The FY2026 guidance midpoint less reported nine-month sales gives **$24.330 billion** for Q4. Period 1 includes **$8.198 billion** from December 2026 plus January–November 2027 sales, giving **$106.763 billion** in A, B, C, E and F and **$104.218 billion** in D. [Lilly FY2025 Form 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm), [Lilly September 2026 Form 10-Q, pp. 5 and 8](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Lilly Q3 results, 2026 Financial Guidance](https://investor.lilly.com/news-releases/news-release-details/lilly-reports-third-quarter-2026-financial-results-raises-full).

All 60 corrected annual operating balance sheets and owner cash flows reconcile. Treasury’s **4.93%** November 30 yield and Damodaran’s **4.62%** adjusted-payout premium yield **9.55%**. The premium was visible at the valuation cutoff and carries a December 1 label. The period-10 discount divisor is **2.489567002**. Terminal investment reproduces as `(g / R) × period-11 NOPAT` in each going-concern outcome. The recovery waterfall gives **−$38.39 per share** before the common equity floor. [U.S. Treasury, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran Online, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Review calculation](<C:/Users/Dylan/projects/company-reports/LLY/LLY-20261201T022936Z-4f5d/workings/06-review-recompute.ps1>).

## Applied corrections checked

The sources below were reopened November 30, 2026, U.S. Central time. All 18 Refute change-log entries reproduce at their printed precision.

- **R1, dividend reserve.** The $1.73 dividend applies to November 13 holders of outstanding common stock. The October 26 cover count less the 50 million benefit-trust shares gives **890.745031 million** external shares as the closest disclosed proxy. The trust’s dividends eliminate on consolidation. Removing the 1.5 million dilution proxy from the reserve reduces it by **$2.595 million**, raises excess assets to **$4.400148 billion**, and adds **$0.002879 per share** to weighted value. [Lilly dividend declaration, October 26](https://investor.lilly.com/news-releases/news-release-details/lilly-declares-fourth-quarter-2026-dividend), [Lilly September 2026 Form 10-Q, cover, p. 5 and liquidity discussion](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Lilly FY2025 Form 10-K, Note 13](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm).
- **R2, first-half rebate adjustment.** June Note 2 discloses prior-shipment adjustments of about **2%** of first-half U.S. revenue. Applying that percentage to **$26.532 billion** gives **$0.53064 billion**. The product split is estimated from filed U.S. sales. This first-half adjustment is distinct from the Q3 benefits and Jardiance milestones already removed. It brings the recurring FY2026 sales base to **$89.56936 billion** and reduces weighted value by **$2.920612 per share**. [Lilly June 2026 Form 10-Q, Note 2 and Item 2 U.S. sales and pricing](https://www.sec.gov/Archives/edgar/data/59478/000005947826000081/lly-20260630.htm), [Lilly September 2026 Form 10-Q, Notes 2–3](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm).
- **R3, Foundayo royalty.** Lilly discloses tiered royalties on worldwide net sales, from mid-single digits to low teens, recognized in cost of sales. Chugai confirms the worldwide license. The **8.5%** blended rate is a judgment within the disclosed range. Applying it to Foundayo sales above the opening revenue mix reproduces a weighted reduction of **$5.997211 per share**. [Lilly FY2025 Form 10-K, Note 3](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm), [Lilly September 2026 Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Chugai, *Lilly’s Announcement Regarding Oral GLP-1 Foundayo*, April 2](https://www.chugai-pharm.co.jp/english/news/detail/20260402083000_1238.html).

The probabilities sum to **1.000000000** and follow Weigh’s increments. Multiplying the printed values by their probabilities gives **$671.269100**, which rounds to **$671.27**. The final JSON parses as a seven-object array with the three requested fields and reproduces the same printed-value total.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Protected Franchise | 0.40 | $695.52 |
| B | Successor Franchise | 0.20 | $953.62 |
| C | Durable Coverage | 0.15 | $777.14 |
| D | Branded Displacement | 0.15 | $367.58 |
| E | Early Generics | 0.06 | $386.53 |
| F | Safety Fracture | 0.03 | $247.91 |
| G | Balance Sheet Restructuring | 0.01 | $0.00 |

**Weighted fair value — $671.27 per share**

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
  {"name": "Protected Franchise", "probability": 0.40, "fair_value": 695.52},
  {"name": "Successor Franchise", "probability": 0.20, "fair_value": 953.62},
  {"name": "Durable Coverage", "probability": 0.15, "fair_value": 777.14},
  {"name": "Branded Displacement", "probability": 0.15, "fair_value": 367.58},
  {"name": "Early Generics", "probability": 0.06, "fair_value": 386.53},
  {"name": "Safety Fracture", "probability": 0.03, "fair_value": 247.91},
  {"name": "Balance Sheet Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```