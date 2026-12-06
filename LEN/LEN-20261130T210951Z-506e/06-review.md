# Stage 06 · Review · Lennar Class A (NYSE: LEN)

The final weighted fair value is **$105.00 per share as of November 30, 2026**. The four published outcome values weight to exactly **$104.995**, which rounds to $105.00. Refute and Compare reported $104.99 by rounding the full-precision model total of $104.9927248508. The correction applies to the published subtotal. All four outcome values, probabilities and sensitivities reproduced.

## Recalculation and source checks

I rebuilt the opening balances, annual cash flows and terminal values from the driver inputs without calling the prior valuation functions. The trailing revenue and common earnings reproduced at **$31,973.076m** and **$1,308.268m**. The revised opening bridge reproduced FY2026 estimated revenue of **$31,357.159m**, excess assets of **$1,653.484m**, and a debt share of **$4,290.351m / $25,731.227m = 16.67371323%**. Each annual operating balance sheet reconciled. I verified the **237.900239m** share denominator and the exact **9.34%** discount rate using the November 30 Treasury yield of 4.93% and Damodaran’s November 1 adjusted-payout premium of 4.41%. All sources were retrieved November 30, 2026. [Lennar, FY2025 Form 10-K, consolidated operations](https://www.sec.gov/Archives/edgar/data/920760/000162828026003870/len-20251130.htm), [Lennar, August 2026 Form 10-Q, cover, operations and balance sheet](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm), [U.S. Treasury, November par yield curve, November 30 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Damodaran, Equity Risk Premiums, November 1 entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

For A, B and C, cash flows run from November 30, 2027 through November 30, 2036. Applying `g / R × NOPAT` reproduced period-11 net investment of **$1,096.972m, $924.907m and $600.922m**, respectively. Discounting annual and terminal cash flows and adding excess assets yielded **$162.27796347**, **$92.87715644** and **$52.11003941** per share. D’s **$90.420345m** common residual discounted from November 30, 2028 yielded **$0.31791656** per share. All ten entries in Refute’s change log and all sixteen published sensitivity values reconciled. Compare adopted no discrepancies. [06-review-outcomes.ps1](<C:/Users/Dylan/projects/company-reports/LEN/LEN-20261130T210951Z-506e/workings/06-review-outcomes.ps1>)

- **R1** reproduced **−$0.186431** per weighted share. Note 2 reports $21,601.549m of consolidated home sales. The delivery footnote identifies 208 unconsolidated homes within 58,222 reported deliveries, supporting the correction to the sales-volume base. The forecast carries the filed mix forward as a judgment. [Lennar, August 2026 Form 10-Q, Note 2 and MD&A nine-month deliveries](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)
- **R2** reproduced **−$0.004750** per weighted share. The August balance sheet identifies $6.9m of nonrecourse VIE notes within the Homebuilding debt line, supporting the operating funding classification. The future balance and carrying rate are model judgments. [Lennar, August 2026 Form 10-Q, balance-sheet footnote 2 and Note 9](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)
- **R3** reproduced **+$0.015896** per weighted share. The filing identifies $920.8m of nonrecourse VIE claims and limits VIE assets to VIE obligations. Applying the existing recovery assumptions to the disclosed asset mix gives $692.333m of VIE proceeds, supporting the removal of the pooled VIE shortfall from the parent recovery. [Lennar, August 2026 Form 10-Q, balance-sheet footnotes 1–2 and Note 9](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)
- **R4** reproduced **−$0.123700** per weighted share. The filing identifies $29.6m of cash held inside consolidated VIEs within Homebuilding cash. Its exclusion from distributable assets follows Note 9’s restriction on those assets. The November bridge carries the August amount forward. [Lennar, August 2026 Form 10-Q, balance-sheet footnote 1 and Note 9](https://www.sec.gov/Archives/edgar/data/920760/000162828026064557/len-20260831.htm)

The probabilities sum to **1.000000000000**, all are in 0.05 steps, and every outcome has a unique ID and complete fields. The final JSON parsed as a bare four-object array, each with exactly the three requested fields, and reproduced the printed table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Land Advantage | 0.30 | $162.28 |
| B | Competitive Continuity | 0.55 | $92.88 |
| C | Land Network Reset | 0.10 | $52.11 |
| D | Credit Failure | 0.05 | $0.32 |

**Weighted fair value per share · $105.00**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | The Refute and Compare outcome tables displayed $104.99 from full-precision values, while the printed rows sum to $104.995 and round to $105.00. [Refute outcome table](<C:/Users/Dylan/projects/company-reports/LEN/LEN-20261130T210951Z-506e/04-refute.md>), [Compare outcome table](<C:/Users/Dylan/projects/company-reports/LEN/LEN-20261130T210951Z-506e/05-compare.md>) | Confirmed, applied | +$0.01 displayed |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Land Advantage", "probability": 0.30, "fair_value": 162.28},
  {"name": "Competitive Continuity", "probability": 0.55, "fair_value": 92.88},
  {"name": "Land Network Reset", "probability": 0.10, "fair_value": 52.11},
  {"name": "Credit Failure", "probability": 0.05, "fair_value": 0.32}
]
```