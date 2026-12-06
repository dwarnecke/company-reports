# FMC Corporation | Review | November 30, 2026

**The reviewed probability-weighted fair value is $12.43 per FMC common share.** The independent rebuild reproduced all four outcome values, the applied findings, the change logs and the published sensitivities. No review fixes were required.

## Recompute

I rebuilt the annual cash flows and operating balance sheets from the Model driver inputs and the applied corrections. Period 1 ends November 30, 2027, and period 10 ends November 30, 2036. The discount rate is **9.34%**, from the **4.93%** November 30 Treasury par yield and the **4.41%** November 1 implied equity risk premium. Repeated decimal multiplication gives discount factors of **0.8364536120** for period 2 and **0.4094579469** for period 10. The script verified that every explicit balance sheet balances. Sources were reopened November 30, 2026, Central Time. Dollar amounts below are derived and in USD millions except per share. [U.S. Treasury, November 30 daily par curve, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, Equity Risk Premiums, previous-month adjusted-payout observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/FMC/FMC-20261201T022936Z-05e8/workings/06-review-recompute.ps1)

- **A and B.** Recomputed period-1 revenue was **$3,537.04 and $3,388.12**, with owner cash of **$0.00 and $16.77**, respectively. Period-11 net investment was **$156.46 and $92.87**, from `g / R × NOPAT` at `R = 9.34%`. Rolling borrowing and opening-debt interest forward gave period-10 terminal values of **$7,628.83 and $3,671.16**, including the permit fees. Explicit and terminal present values were **$770.20 and $3,123.68** for A, and **$313.34 and $1,503.19** for B. Adding **$87.1** of excess cash and dividing by **156.0 million** diluted shares reproduced **$25.52 and $12.20**. [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/FMC/FMC-20261201T022936Z-05e8/workings/06-review-recompute.ps1)
- **C and D.** C’s November 30, 2028 sale yields **$6,412.08** enterprise value and **$1,913.90** to common after closing debt and other claims. The sale payment contributes **$1,600.89** of present value. With **$48.37** of pre-close owner cash in present value and **$87.1** of excess cash, C reproduces **$11.13 per share**. In D, the same event date discounts **$2,872.1** of estate proceeds less **$4,961.7** of claims to **–$11.20 per share** before the equity floor. The floored value is **$0.00**. [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/FMC/FMC-20261201T022936Z-05e8/workings/06-review-recompute.ps1)

## Applied findings checked

- **R1.** An independent 750-period sum charges interest on actual opening debt as each new draw rolls forward. It reproduced the terminal correction and its **–$1.03944** weighted effect per share. [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/FMC/FMC-20261201T022936Z-05e8/workings/06-review-recompute.ps1)
- **R2.** The annual filing confirms the **$1.5** Pocatello fee, **$75.0** undiscounted estimate and **$28.3** carrying reserve. The September filing confirms **$679.1** total net environmental reserves. Using the filed estimate for 50 modeled payments gives **$15.61** at period 10 for the remaining 40 payments and reproduces the **–$0.00114** weighted effect. The fee obligation continues while the waste remains buried. [FMC FY2025 Form 10-K, Note 10, Annual Tribal Waste Permit Fee](https://www.sec.gov/Archives/edgar/data/37785/000003778526000041/fmc-20251231.htm) · [FMC September Form 10-Q, Note 11 reserve roll-forward](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm)
- **R3.** Restoring **$43.7** of issuance costs and **$1.4** of discounts to **$4,177.7** of carrying debt gives **$4,222.8** of face principal. The exit adjustment reproduced the **–$0.01209** weighted effect. [FMC September Form 10-Q, balance sheet and Note 9, long-term debt table](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm)
- **C1.** The filing confirms that the **$12.6** October dividend was accrued at September 30. Clearing the payable raises opening net operating assets to **$4,100.1** and opening common equity to **–$106.5** in A–C. The cash bridge already reflects the payment, so the weighted effect is **$0.00**. [FMC September Form 10-Q, Note 13, Dividends and Share Repurchases](https://www.sec.gov/Archives/edgar/data/37785/000003778526000171/fmc-20260930.htm)

The probabilities are exact multiples of 0.05 and sum to **1.000000000**. Every prior change has a before-and-after entry. The printed outcome values give `0.25 × 25.52 + 0.45 × 12.20 + 0.05 × 11.13 + 0.25 × 0.00 = 12.4265`, which rounds to **$12.43**. The unrounded rebuild also rounds to **$12.43**. The JSON parses as a four-object array and matches the table. [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/FMC/FMC-20261201T022936Z-05e8/workings/06-review-recompute.ps1)

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Protected Renewal | 0.25 | $25.52 |
| B | Competitive Reset | 0.45 | $12.20 |
| C | Strategic Sale | 0.05 | $11.13 |
| D | Creditor Restructuring | 0.25 | $0.00 |

**Weighted fair value: $12.43 per share**

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

### Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---|---|

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Protected Renewal", "probability": 0.25, "fair_value": 25.52},
  {"name": "Competitive Reset", "probability": 0.45, "fair_value": 12.20},
  {"name": "Strategic Sale", "probability": 0.05, "fair_value": 11.13},
  {"name": "Creditor Restructuring", "probability": 0.25, "fair_value": 0.00}
]
```