# Honeywell Aerospace valuation review

**Weighted fair value is $152.14 per diluted share as of November 30, 2026.** The independent recomputation reproduced all four outcome values and the prior change logs. No fixes were required.

## Recompute

I rebuilt the forecasts from the original segment, cost, reinvestment, financing and recovery inputs. The filed trailing baseline reproduced **$18,026 million** in revenue, **$3,264 million** in operating income and **$2,028 million** in net income attributable to common. September operating capital, including the model’s cash buffer, was **$9,533 million**. [Honeywell Aerospace, Information Statement, pp. F-5 and F-7](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm), [Honeywell Aerospace, Q3 Form 10-Q, pp. 4 and 6 and Note 15](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm).

Each going-concern forecast starts with **$1,686.67 million** of December 2026 revenue plus its own January–November 2027 forecast. Period-one owner cash flow reproduced **$2,245.87 million**, **$2,155.97 million** and **$2,199.37 million** for A, B and C. All ten annual balance sheets balanced in each case. The discount rate was **9.34%**, from **4.93%** Treasury yield and **4.41%** equity risk premium. Repeated multiplication gave a ten-period discount divisor of **2.442253246330**. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, November 1 implied U.S. equity risk premium, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Period-11 investment reproduced **$1,126.72 million**, **$1,365.47 million** and **$912.86 million** for A, B and C using `(g / R) × NOPAT`. Their discounted terminal values were **$27,974.27 million**, **$34,496.29 million** and **$13,498.33 million**. After adding explicit cash flows and net nonoperating assets and dividing by **317.7 million** diluted shares, the values were **$165.15125944**, **$193.86602255** and **$95.18498028**. D’s **$1,320 million** of sustainable annual cash flow and recovery waterfall left a **$2,294.24 million** shortfall at the end of period three. Its discounted unfloored value was **−$5.52438562** per share, yielding **$0.00** for common. The rerun also reproduced all applicable sensitivities to the cent. [Review PowerShell calculation](/C:/Users/Dylan/projects/company-reports/HONA/HONA-20261130T210947Z-455d/workings/06-review-recompute.ps1), [Honeywell Aerospace, Q3 Form 10-Q, Note 12](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm).

## Applied findings checked

- **R1, refinancing timing.** The Form S-4 confirms March 16 maturities. For the **$1,250 million** 2028 tranche, applying the replacement spread of **2.20 percentage points** for **254/360** of the maturity year adds **$19.40 million** of P2 interest in A and B. Repricing all affected tranches reproduces the **−$0.18277438** weighted per-share effect. [Honeywell Aerospace, Form S-4, Description of Notes, Interest and Principal](https://www.sec.gov/Archives/edgar/data/2089271/000119312526296207/d132076ds4.htm).
- **R2, pension claim.** The filing supports a **$139 million** obligation with zero assets in the affected plans, and the separation agreement assigns the relevant supplemental liabilities to HONA. Deducting the claim once from **$1,081.19 million** of estimated excess cash gives **$942.19 million** of net nonoperating assets. The weighted effect reproduces **−$0.41564369** per share. D’s unfloored recovery falls from **−$5.19** to **−$5.52** per share. [Honeywell Aerospace, Q3 Form 10-Q, Note 15](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm), [Honeywell Aerospace, Employee Matters Agreement, supplemental retirement plan liabilities](https://www.sec.gov/Archives/edgar/data/2089271/000162828026045874/exhibit103-closing8xk.htm).
- **R3, historical operating capital.** Removing the disclosed parent financing balances and the separately identified FY2025 pension asset reproduces FY2024 and FY2025 operating capital of **$8,594 million** and **$8,251 million**. The resulting FY2025 and trailing ROIC proxies are **34.85%** and **30.01%**. This historical correction has a **$0.00** valuation effect. [Honeywell Aerospace, Information Statement, p. F-7 and Note 3](https://www.sec.gov/Archives/edgar/data/2089271/000162828026043193/exhibit991-informationstat.htm), [Honeywell Aerospace, Q3 Form 10-Q, p. 6](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm).
- **C5, export and procurement exposure.** The House report documents four C919 systems contracts, including two programs involving joint ventures. The introduced bill supports treating disclosure and potential procurement consequences as a condition within the existing outcomes. The recorded sources establish no quantified cash-flow change. The change log correctly records a **$0.00** valuation effect and the same probabilities. [House Select Committee on the CCP, aerospace investigation, Honeywell case study, pp. 11–13](https://chinaselectcommittee.house.gov/sites/evo-subsites/selectcommitteeontheccp.house.gov/files/evo-media-document/aerospace-report.pdf#page=12), [U.S. Government Publishing Office, H.R. 11047 as introduced, §3](https://www.govinfo.gov/content/pkg/BILLS-119hr11047ih/xhtml/BILLS-119hr11047ih.html).

Sources were retrieved November 30, 2026. The four probabilities sum to **1.0000000000** and are all in **0.05** increments. Weighting the values as printed gives **$152.141**, which rounds to **$152.14**. The JSON parsed as a four-object array, and each name, probability and per-share value matched the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Gradual Recovery | 0.60 | $165.15 |
| B | Fleet Upgrade Adoption | 0.20 | $193.87 |
| C | Aftermarket Access Widens | 0.15 | $95.18 |
| D | Forced Recapitalization | 0.05 | $0.00 |

**Weighted fair value** **$152.14 per share**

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
  {"name": "Gradual Recovery", "probability": 0.60, "fair_value": 165.15},
  {"name": "Fleet Upgrade Adoption", "probability": 0.20, "fair_value": 193.87},
  {"name": "Aftermarket Access Widens", "probability": 0.15, "fair_value": 95.18},
  {"name": "Forced Recapitalization", "probability": 0.05, "fair_value": 0.00}
]
```