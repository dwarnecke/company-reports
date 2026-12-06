# 06 Review — Amazon.com, Inc. (NASDAQ: AMZN)

I reproduced the six outcome values and found no errors requiring correction. The **November 30, 2026 probability-weighted fair value is $218.92 per share**.

## Recalculation

I rebuilt the forecasts from Model’s operating drivers, applied Refute’s advertising correction and Compare’s calendar correction, and independently recalculated owner cash flow, discounting, terminal value and W6 recovery. The rebuild matched **2,500 annual fields** across the two corrected versions, including period dates, segment sales, reinvestment, borrowing and balance-sheet totals. It also reproduced all four sensitivities and verified the affected entries in both change logs. [Review calculation](<C:/Users/Dylan/projects/company-reports/AMZN/AMZN-20261130T211346Z-e199/workings/06-review-recompute.ps1>)

The filed baseline reproduced **$797.455bn trailing revenue, $104.366bn operating income, $134.779bn net income and $168.300bn operating cash flow**. September financing claims of **$204.553bn** divided by **$494.0672bn** of operating invested capital give a **41.4019%** financing share. The diluted denominator is **10.945138306bn shares**, derived from the October 21 cover count and the Q3 dilution increment. The discount rate is exactly **0.0934**, from Treasury’s **4.93%** November 30 ten-year par yield and Damodaran’s **4.41%** November 1 trailing adjusted-payout premium. Sources were reopened November 30, 2026. [Amazon, FY2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm), [Amazon, September 2026 Form 10-Q, cover, consolidated statements and Notes 1–5](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm), [U.S. Treasury, November 2026 daily nominal par curve, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, November 1 implied equity risk premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

The recalculation discounts annual cash flows at their November 30 year-ends. Period 11 reinvestment uses `g / R × NOPAT`. The derived amounts below are in USD billions except per-share values. Both reported value columns matched the recomputation to the cent.

| ID | Refute value | Compare value | Review value | P11 net investment | P1–P10 owner cash flow PV | Terminal PV |
|---|---:|---:|---:|---:|---:|---:|
| W1 | $200.98 | $220.37 | $220.37 | 71.284 | 507.614 | 1,636.844 |
| W2 | $299.54 | $329.23 | $329.23 | 96.622 | 639.315 | 2,684.509 |
| W3 | $124.85 | $136.56 | $136.56 | 51.620 | 329.717 | 915.796 |
| W4 | $142.32 | $157.14 | $157.14 | 49.171 | 252.763 | 1,199.661 |
| W5 | $128.41 | $141.58 | $141.58 | 51.476 | 294.703 | 1,090.291 |
| W6 | $0.00 | $0.00 | $0.00 | — | — | — |

W6’s period 3 recovery calculation gives **$583.334bn** in estate recoveries against **$688.399bn** in claims. Discounting the residual produces **negative $7.34 per share** before the common-equity floor. The floor gives **$0.00** in the base recovery and all four sensitivities. [Review recovery calculation](<C:/Users/Dylan/projects/company-reports/AMZN/AMZN-20261130T211346Z-e199/workings/06-review-recompute.ps1>)

## Applied findings verified

- **R1 added $0.91 per share.** Amazon’s high-teens Q4 advertising guidance supports the modeled **18%** point. The original store-category reconciliation yielded **13.06%**. Applying 18% to prior Q4 advertising of **$21.317bn** gives **$25.154bn**, with Q4 consolidated revenue and EBIT still at the guidance midpoints of **$243.500bn** and **$31.000bn**. [Amazon, September 2026 Form 10-Q, Note 8 and Fourth Quarter Guidance](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000040/amzn-20260930.htm), [Amazon, FY2025 Form 10-K, Note 11](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm)
- **R2–R3 changed the benchmarks.** Amazon’s filed equity-securities overlap and investment deferred taxes reproduce **20.02% FY2025 ROIC** and **19.49% matched trailing ROIC**. Microsoft’s filed **$76.843bn** cash and short-term investments reproduce **$436.084bn** closing operating capital and **32.319%** book ROIC under the model’s convention. Both corrections have **$0.00** effect on weighted value. [Amazon, FY2024 Form 10-K, Note 2](https://www.sec.gov/Archives/edgar/data/1018724/000101872425000004/amzn-20241231.htm), [Amazon, FY2025 Form 10-K, Note 9](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm), [Amazon, September 2025 Form 10-Q, balance sheet and Notes 2–5](https://www.sec.gov/Archives/edgar/data/1018724/000101872425000123/amzn-20250930.htm), [Microsoft, FY2026 Form 10-K, balance sheets and Note 15](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm)
- **R4–R5 changed the sensitivity and the court description.** Explicit reinvestment convergence starts in P6, so the P5 freeze reproduces the reported pre-fade sensitivity. The Ninth Circuit vacated the Perplexity preliminary injunction and remanded. Both corrections have **$0.00** effect on base weighted value. [Model forecast and fade](<C:/Users/Dylan/projects/company-reports/AMZN/AMZN-20261130T211346Z-e199/workings/03-model-dcf.ps1>), [Ninth Circuit, Amazon.com Services v. Perplexity AI, opinion and disposition](https://cdn.ca9.uscourts.gov/datastore/opinions/2026/08/04/26-1444.pdf)
- **C1 added $19.55 per share.** Amazon’s December fiscal year makes P1 equal to FY2027 plus December 2026 less December 2027. The inherited formula removed the complementary Q4 share. Removing the December share using the existing **38% Stores** and **34% AWS** seasonality judgments reproduced the correction across all five going-concern forecasts. [Amazon, FY2025 Form 10-K, cover and Item 7, Seasonality](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000004/amzn-20251231.htm), [MarketScreener, Amazon financial forecasts, annual and quarterly period headers](https://www.marketscreener.com/quote/stock/AMAZON-COM-INC-12864605/finances/)

The six names and probabilities match Weigh. The probabilities sum to exactly **1.00** and follow the prescribed increments. The printed values give a weighted sum of **$218.9212**, which rounds to the same cent as the unrounded calculation. The JSON parsed with six objects, exactly the three specified fields, and values matching the final table. [Weigh outcome table](<C:/Users/Dylan/projects/company-reports/AMZN/AMZN-20261130T211346Z-e199/02-weigh.md>), [Review table and JSON validation](<C:/Users/Dylan/projects/company-reports/AMZN/AMZN-20261130T211346Z-e199/workings/06-review-recompute.ps1>)

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Integrated Core | 0.50 | $220.37 |
| W2 | AI Platform Capture | 0.20 | $329.23 |
| W3 | Cloud Portability | 0.10 | $136.56 |
| W4 | Commerce Unbundling | 0.15 | $157.14 |
| W5 | Anchor Contract Failure | 0.04 | $141.58 |
| W6 | Capital Restructuring | 0.01 | $0.00 |

**Weighted fair value** **$218.92 per share**

```json
[
  {"name": "Integrated Core", "probability": 0.50, "fair_value": 220.37},
  {"name": "AI Platform Capture", "probability": 0.20, "fair_value": 329.23},
  {"name": "Cloud Portability", "probability": 0.10, "fair_value": 136.56},
  {"name": "Commerce Unbundling", "probability": 0.15, "fair_value": 157.14},
  {"name": "Anchor Contract Failure", "probability": 0.04, "fair_value": 141.58},
  {"name": "Capital Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```