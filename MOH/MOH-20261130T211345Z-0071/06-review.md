# Molina Healthcare | Review

The reviewed fair value is **$159.12 per NYSE common share as of November 30, 2026**. I corrected a one-cent display error in Funding Reset’s pre-Refute value. The final Funding Reset value is $59.13.

I rebuilt the four outcomes from the published drivers. The rebuild reproduced the trailing baseline, the November year-end cash-flow timing, and all 30 going-concern balance sheets. It used a 9.34% discount rate, from the November 30 Treasury yield of 4.93% and Damodaran’s November 1 equity risk premium of 4.41%. Terminal reinvestment reconciled to \((g/R)\times\mathrm{NOPAT}\). Financial Restructuring reproduced at −$6.1317 per share before the zero floor. [Review calculation](/C:/Users/Dylan/projects/company-reports/MOH/MOH-20261130T211345Z-0071/workings/06-review-outcomes.ps1), [U.S. Treasury, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, November 1 implied equity risk premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Molina September 2026 Form 10-Q, pp. 3–6](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm)

I reopened the evidence for the applied findings on November 30, 2026.

- **R1, +$3.3841 per weighted share.** Molina’s $1.5 billion fourth-quarter Florida Kids estimate and $6 billion annual run rate support the premium correction. The fourth-quarter claims blend recalculates to $8,283.75 million for Medicaid. The initial underwriting margin remains a forecast judgment. [Molina FY2025 Form 10-K, p. 40](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm), [Molina October 22 call, Florida Q&A](https://earningsapi.io/transcripts/molina-healthcare-inc_moh_earnings_call_transcript_2026-10-22)
- **R2, −$1.5269 per weighted share.** The five note coupons and maturity dates match the filing. Prorating interest at those dates reproduces the effect using the stated scenario refinancing rates. [Molina September 2026 Form 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm)
- **R3, −$0.0172 per weighted share.** Virginia’s 365-day out-of-network claims filing window and documented closeout support a lag between member transfer and capital release. The modeled $182.8 million hold in C through period 2 is a judgment. [Virginia DMAS, Cardinal Care transition FAQ, PDF p. 4](https://www.dmas.virginia.gov/media/am4elo0h/provider-general-implementation-faq.pdf#page=4), [Virginia DMAS, reprocurement implementation report, p. 5](https://rga.lis.virginia.gov/Published/2026/RD5/PDF#page=5)
- **C5–C7, $0.00 each.** The complaint supports a contingent Star Ratings recovery, the CMS proposal supports contingent Medicare audit exposure, and the congressional record supports a prospect of coverage relief. The sources establish no amounts to include in the midpoint cash flows or changes to the outcome probabilities. [Molina complaint, November 13, ¶¶9–16](https://litigationtracker.law.georgetown.edu/wp-content/uploads/2026/11/MOLINA_2026.11.13_COMPLAINT.pdf#page=6), [CMS CRUSH proposal, RADV section](https://www.cms.gov/newsroom/fact-sheets/comprehensive-regulations-uncover-suspicious-healthcare-crush-proposed-rule-cms-6098-p), [House Democratic Leader, November 25 healthcare agenda](https://democraticleader.house.gov/media/press-releases/speaker-designate-jeffries-meidas-touch-weve-promised-deliver-affordability), [Congressional Record, January 14, H.R. 1834 discussion](https://www.govinfo.gov/content/pkg/CREC-2026-01-14/html/CREC-2026-01-14-pt1-PgS186-2.htm)

The corrected historical R1 entry for B is **$60.83 → $60.68**. All other numerical change-log entries reconcile. The final probabilities sum to exactly 1.00 in 0.05 increments. The printed outcome values weight to $159.1230, which rounds to $159.12. The JSON parses and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Rate Realignment | 0.55 | $237.06 |
| B | Funding Reset | 0.25 | $59.13 |
| C | Contract Displacement | 0.15 | $93.05 |
| D | Financial Restructuring | 0.05 | $0.00 |

**Weighted fair value** — **$159.12 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Calculation error | Double-rounding Funding Reset’s pre-Refute value of $60.8349964 produced $60.84 in Model and Refute’s R1 change log; direct rounding gives $60.83. [Model](/C:/Users/Dylan/projects/company-reports/MOH/MOH-20261130T211345Z-0071/03-model.md), [Refute](/C:/Users/Dylan/projects/company-reports/MOH/MOH-20261130T211345Z-0071/04-refute.md) | Confirmed, applied | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Rate Realignment", "probability": 0.55, "fair_value": 237.06},
  {"name": "Funding Reset", "probability": 0.25, "fair_value": 59.13},
  {"name": "Contract Displacement", "probability": 0.15, "fair_value": 93.05},
  {"name": "Financial Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```