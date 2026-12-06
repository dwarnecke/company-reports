# Johnson & Johnson | Review | November 30, 2026

**No corrections were needed.** The independent rebuild reproduced all four going-concern values, all 17 refute change-log entries and all 16 published sensitivities. Compare adopted no changes. The **$0.00** recovery in Parent Restructuring remains the model’s conditional recovery judgment. [06-review-valuation.ps1](C:/Users/Dylan/projects/company-reports/JNJ/JNJ-20261130T210929Z-9a0f/workings/06-review-valuation.ps1), [04-refute.md](C:/Users/Dylan/projects/company-reports/JNJ/JNJ-20261130T210929Z-9a0f/04-refute.md), [05-compare.md](C:/Users/Dylan/projects/company-reports/JNJ/JNJ-20261130T210929Z-9a0f/05-compare.md)

The rebuild starts from filed FY2025 and nine-month figures and reproduces trailing sales of **$99.335 billion**, net income of **$16.095 billion** and **2.446310266 billion** diluted shares. Period 1 covers **34 days of FY2026 Q4 and 331 days of FY2027**. I checked each annual operating balance sheet, recalculated period-11 reinvestment as \(g/R\) times NOPAT and discounted each cash flow at period-end. The sourced **4.93%** Treasury yield and **4.41%** equity risk premium give **9.34%**, with a period-10 discount factor of **0.4094579469**. [J&J FY2025 Form 10-K, consolidated statements and Note 1](https://www.sec.gov/Archives/edgar/data/200406/000020040626000016/jnj-20251228.htm), [J&J Q3 2026 Form 10-Q, cover, consolidated statements and Note 8](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), [U.S. Treasury, November 30 daily par yield curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Damodaran, November 1 trailing adjusted-payout premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

I reopened the sources for the five applied refute findings on November 30. Their signed effects on weighted value reproduced in order.

- **R1, +$0.0054.** The original formula applied FY2027 rates to the Q4 stub. Applying the existing **1.1%** corporate expense and **17.5%** tax assumptions to the stub reproduces the correction. The CFO’s full-year tax guidance was **17.0%–17.5%**. [03-model-owner-cash.ps1](C:/Users/Dylan/projects/company-reports/JNJ/JNJ-20261130T210929Z-9a0f/workings/03-model-owner-cash.ps1), [J&J CFO remarks, Notable Items on the P&L](https://www.jnj.com/media-center/press-releases/johnson-johnson-q3-2026-earnings-ceo-and-cfo-prepared-remarks)
- **R2, +$0.1505.** The cutoff bridge restores **$0.242 billion** of estimated noncash SBC and **$0.134 billion** of estimated after-tax cash interest for the elapsed 64 days. The filing and interest guidance support the treatment. The dollar amounts remain estimates of pre-valuation cash movement. The issuer confirms the **November 24** ex-dividend date. [J&J Q3 Form 10-Q, cash flows and issuer purchases](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), [J&J CFO remarks, interest outlook](https://www.jnj.com/media-center/press-releases/johnson-johnson-q3-2026-earnings-ceo-and-cfo-prepared-remarks), [J&J Q4 dividend declaration](https://www.jnj.com/media-center/press-releases/johnson-johnson-announces-quarterly-dividend-for-fourth-quarter-2026)
- **R3, +$0.3905.** The **$0.824 billion** Level 1 equity position is carried in noncurrent Other assets, separate from current marketable securities. Moving it to excess assets gives **$123.028 billion** of invested capital, **36.2934%** debt funding and **$12.313 billion** of estimated cutoff excess assets after R2 and R3. [J&J Q3 Form 10-Q, fair-value hierarchy and footnote 3](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm)
- **R4, +$0.1340.** The disclosed **$2.580 billion** Sail exercise price and **$2.200 billion** Ollin upfront amount reproduce the named cash outlays. Firefly’s approximately **$1 billion** acquisition cash was paid before the cutoff. The model uses its separate **$0.08** FY2027 adjusted EPS impact as a proxy for **$0.196 billion** of after-tax expense. [J&J Q3 Form 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/200406/000020040626000197/jnj-20260927.htm), [J&J Firefly completion, About the agreement](https://www.investor.jnj.com/investor-news/news-details/2026/Johnson--Johnson-Completes-Acquisition-of-Firefly-Bio-Inc--to-Advance-Next-Generation-Oncology-Innovation/default.aspx), [J&J Sail terms](https://www.jnj.com/media-center/press-releases/johnson-johnson-announces-collaboration-with-sail-biomedicines-to-advance-in-vivo-car-t-programs-and-transform-autoimmune-disease-through-immune-reset), [J&J Ollin transaction details](https://www.jnj.com/media-center/press-releases/johnson-johnson-to-acquire-ollin-biosciences-and-late-stage-bispecific-antibody-with-best-in-class-potential-in-ophthalmology)
- **R5, −$0.3134.** The Intuitive benchmark reproduces, and Legend’s filing confirms the geographic profit-sharing terms that limit J&J’s participation in CARVYKTI economics. Using the same **10.25%** terminal return in the two CARTO-retention paths reproduces A’s correction. That rate remains a benchmark-based judgment. [Intuitive Surgical FY2025 Form 10-K, consolidated earnings, balance sheets and Liquidity](https://www.sec.gov/Archives/edgar/data/1035267/000103526726000010/isrg-20251231.htm), [Legend Biotech FY2025 Form 20-F, Janssen Agreement](https://www.sec.gov/Archives/edgar/data/1801198/000180119826000008/legn-20251231.htm)

The probabilities sum to exactly **1.00** and meet the Weigh increments. The printed rows yield exactly **$122.205** before rounding. Decimal half-up rounding gives **$122.21**, the same cent as the full-precision result of **$122.205619**. The JSON parses as a bare array with the required fields and matches the outcome rows. [06-review-valuation.ps1](C:/Users/Dylan/projects/company-reports/JNJ/JNJ-20261130T210929Z-9a0f/workings/06-review-valuation.ps1)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Protected Renewal | 0.50 | $139.53 |
| B | Device Displacement | 0.20 | $129.00 |
| C | Drug Displacement | 0.20 | $97.80 |
| D | Dual Displacement | 0.08 | $88.50 |
| E | Parent Restructuring | 0.02 | $0.00 |

**Weighted fair value — $122.21 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Protected Renewal", "probability": 0.50, "fair_value": 139.53},
  {"name": "Device Displacement", "probability": 0.20, "fair_value": 129.00},
  {"name": "Drug Displacement", "probability": 0.20, "fair_value": 97.80},
  {"name": "Dual Displacement", "probability": 0.08, "fair_value": 88.50},
  {"name": "Parent Restructuring", "probability": 0.02, "fair_value": 0.00}
]
```