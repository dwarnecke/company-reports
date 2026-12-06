# 06 Review — lululemon athletica inc. (NASDAQ: LULU)

**The November 30, 2026 fair value remains $116.85 per share.** The independent rebuild reproduced every outcome value and all twelve going-concern sensitivities. Review corrected one explanation in refute’s regional guidance finding. The correction had a $0.00 per-share effect.

## Recalculation

I rebuilt A–C from their regional sales, cost, reinvestment and tax drivers. Period 1 uses the remaining 62 days of FY2026 and the first 303 days of FY2027, with the existing 65% holiday-quarter allocation after the November cutoff. The operating balances reconciled in every forecast year. Terminal net investment reproduced at **$397.073 million for A, $416.661 million for B and $163.109 million for C** using period-11 NOPAT and \(g/R\). The exact recomputed values were **$169.869570, $126.009501 and $80.477888**, respectively. D’s period-3 recovery recalculated to **−$2.417745 per share** before the common-equity floor and **$0.00** after it. All four values match refute and compare to the cent. External sources were reopened on November 30, 2026. [Lululemon, Q2 FY2026 Form 10-Q, consolidated balance sheet and Note 4](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm) · [Lululemon, September 3 Form 8-K, Exhibit 99.1, fiscal year dates and 2026 Outlook](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000126/lulu-20260802xex991.htm) · [Independent review calculation](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261130T211020Z-ee21/workings/06-review-valuation.ps1)

The discount rate reproduced at exactly **0.0934** from the November 30 Treasury par yield of **4.93%** and the November 1 adjusted-payout implied equity risk premium of **4.41%**. The share count reproduced at **110.731025 million** from the August 28 common and exchangeable shares plus the Q2 dilution proxy. The November cash bridge reproduced **$611.501 million** of estimated excess cash. [U.S. Treasury, November 2026 Daily Treasury Par Yield Curve, November 30 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [NYU Stern, Aswath Damodaran, November 1 implied equity risk premium, adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [Lululemon, Q2 FY2026 Form 10-Q, cover and Note 9](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm)

## Applied findings checked

- **R1 — Rate sensitivity.** The original PowerShell function treated `$r` and `$R` as the same variable, carrying the shocked rate into C’s explicit capex. On the original regional mix, the fix reproduced the move from **$89.72 to $89.98** at −100 bp and **$72.86 to $72.69** at +100 bp. Its effect on base value was **+$0.00**. The final sensitivities also reproduced after applying R2. [Original valuation function](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261130T211020Z-ee21/workings/03-model-dcf.ps1:266) · [Refute change log](C:/Users/Dylan/projects/company-reports/LULU/LULU-20261130T211020Z-ee21/04-refute.md)

- **R2 — Regional revenue.** The CFO gave Q3 growth of **3%–5%** for both international regions, then high-single-digit China Mainland growth and mid-single-digit Rest of World growth for FY2026. Applying refute’s **4%, 8% and 5%** modeling judgments reproduced the changes for A, B and C and added **$0.267093 per share** to weighted value, or **+$0.27**. Review corrected refute’s explanation for the weaker Americas residual. The filing lists the U.S., Canada and Mexico in Americas, and the CFO explicitly included Mexico in North America when discussing store openings. The Q3 residual of **−16.97%** comes from combining the selected guidance midpoints. The high end of consolidated guidance and the low end of both international ranges instead imply **−15.63%**. The source supports retaining the midpoint calculation as a modeling judgment. [Lululemon, September 3 Q2 FY2026 earnings call, Meghan Frank’s Q3 and full-year outlook](https://www.fool.com/earnings/call-transcripts/2026/09/09/lululemon-lulu-q2-2026-earnings-call-transcript/) · [Lululemon, Q3 FY2025 Form 10-Q, geographic revenue disaggregation](https://www.sec.gov/Archives/edgar/data/1397187/000139718725000055/lulu-20251102.htm)

- **C1 — Litigation.** The November 2 *Koronczi* complaint is separate from the earlier *Patel* case in the issuer’s Note 12. It seeks damages, interest and fees without specifying an amount. The qualitative update to the litigation condition is supported, and its **$0.00** effect reproduced across all four outcomes. [U.S. District Court, D.N.J., *Koronczi v. Lululemon Athletica Inc.*, No. 2:26-cv-14271, ECF No. 1, ¶1 and pp. 37–38](https://pomerantz.nyc3.digitaloceanspaces.com/complaints/LULU/lululemon%20athletica%20inc.%20-%20Complaint.pdf) · [Lululemon, Q2 FY2026 Form 10-Q, Note 12](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm)

Each outcome has an ID, name, probability and value. The probabilities sum to **1.00 exactly** and are all multiples of **0.05**. The prior change logs match their before-and-after values. The printed rows weight to **$116.8485**, which rounds to the same cent as the unrounded calculation of **$116.847405**. The final JSON parsed and matched the table’s names, probabilities and per-share values.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Core demand recovers | 0.35 | $169.87 |
| B | International demand compounds | 0.20 | $126.01 |
| C | Premium position erodes | 0.40 | $80.48 |
| D | Forced financial restructuring | 0.05 | $0.00 |

**Weighted fair value**  
**$116.85 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| V1 | Assumption | Refute’s R2 explanation used an unsupported geographic distinction to explain the Q3 Americas residual. [September 3 earnings call, FY2026 store outlook](https://www.fool.com/earnings/call-transcripts/2026/09/09/lululemon-lulu-q2-2026-earnings-call-transcript/) · [Q3 FY2025 Form 10-Q, geographic revenue](https://www.sec.gov/Archives/edgar/data/1397187/000139718725000055/lulu-20251102.htm) | Confirmed, applied to explanation | +$0.00 |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Core demand recovers", "probability": 0.35, "fair_value": 169.87},
  {"name": "International demand compounds", "probability": 0.20, "fair_value": 126.01},
  {"name": "Premium position erodes", "probability": 0.40, "fair_value": 80.48},
  {"name": "Forced financial restructuring", "probability": 0.05, "fair_value": 0.00}
]
```