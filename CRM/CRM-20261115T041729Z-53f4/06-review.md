# Salesforce, Inc. (CRM) — Review

The final model remains **$191.80 per share**. Independent decimal recomputation reproduced every outcome to the cent, the probabilities total exactly 1.00, and the final JSON parses and matches the outcome table.

One small nonvaluation transcription was corrected: ServiceNow’s current FedRAMP authorization count is 101, not 100. One larger issue remains unapplied: the refute stage added acquisition-related RSUs gross to diluted shares, although Salesforce applies the treasury-stock method and the information required to calculate the incremental dilution is unavailable.

`F` denotes a sourced fact, `D` a derived amount and `J` a judgment. Sources were reopened November 14, 2026, 23:33–23:37 CST.

## Applied-finding audit

### R1 and R2 — Braze acquisition economics

Salesforce disclosed approximately $5.660 billion of enterprise value for Braze, while Braze reported $227.230 million of quarterly revenue. `F`

```text
Annualized revenue = $227.230 × 4 = $908.920 million
EV/revenue         = $5,660 / $908.920
                   = 6.227170708× D
```

Sources: [Salesforce/Braze SEC-filed announcement, opening “Transaction Details” disclosure](https://www.sec.gov/Archives/edgar/data/1676238/000095010326015851/dp255272_ex9902.htm); [Braze Q2 FY2027 Form 10-Q, statement of operations p. 6 and Note 3 p. 17](https://www.sec.gov/Archives/edgar/data/1676238/000167623826000040/brze-20260731.htm).

The corrected W3 revenue formula and effects reproduce:

| Finding | Before | After | W3 effect | Weighted effect |
|---|---:|---:|---:|---:|
| R1: price acquired growth at 6.22717× | $152.80 | $115.58 | $(37.22) | $(7.44) |
| R2: terminal acquisition RONIC | $115.58 | $92.43 | $(23.15) | $(4.63) |

R2’s continuing return also reproduces:

```text
Terminal RONIC
= 20.0% operating margin × (1 − 23.5% tax) / 6.227170708
= 2.456974558% D
```

The source evidence supports the transaction inputs and the applied findings meet the change rule. Future acquisition multiples and synergies remain uncertain, as the refute stage stated.

### R3 — diluted shares

The underlying award quantities are confirmed:

| Award | Primary-source locator | Shares |
|---|---|---:|
| Contentful RSUs | [S-8 filing-fee table, rows 2–3](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000195/exfilingfees_contentful.htm) | 136,513 + 19,809 |
| Fin RSUs | [S-8 explanatory note](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000204/forms-8xfinequityplan.htm) | 1,325,957 |
| Merlin RSUs and restricted stock | [S-8 explanatory note](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000233/forms-8xlistenlabsequitypl.htm) | 254,560 + 37,933 |
| m3ter/Fin inducement RSUs | [Salesforce award announcement](https://investor.salesforce.com/news/news-details/2026/Salesforce-Grants-Equity-Awards-to-m3ter-and-Fin-Under-Its-Inducement-Equity-Incentive-Plan/default.aspx) | 278,068 |
| **Total** |  | **2,052,840 F** |

The preceding denominator also reproduces from 823 million August cover shares, the $182 expected ASR price and one million latest-quarter dilutive shares:

```text
Pre-award shares
= 823 − [(25,000 / 182) − 103] + 1
= 789.637362637 million D

Refute-stage denominator
= 789.637362637 + 2.052840
= 791.690202637 million D
```

Sources: [Salesforce Q2 FY2027 Form 10-Q, cover p. 1 and Note 11 pp. 27–28](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm); [Salesforce 2026 Investor Day, slide 25](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm).

However, the S-8s describe shares that may be issued upon vesting, while Salesforce states that options and RSUs enter diluted EPS through the treasury-stock method. In Q2, approximately 40 million employee awards existed but only one million incremental shares entered diluted EPS. The post-cover awards’ unrecognized compensation and weighted timing are unavailable. Gross inclusion therefore cannot be independently supported. This larger assumption issue is left unchanged under the Review rules and recorded as V2.

### R7 and R8 — competitive advantages

R7 remains supported as a qualitative, outcome-dependent classification. ServiceNow’s migration product specifically targets the discovery and transfer of workflows, objects and integrations, but was only in controlled availability as of November 12. That supports an erosion channel without proving switching costs have disappeared. [ServiceNow, “Autonomous CRM Engine,” product description and Availability section](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-Autonomous-CRM-Engine-enables-fast-CRM-deployments-that-free-enterprises-from-legacy-platforms/default.aspx).

R8 also remains supported. Salesforce Government Cloud Plus had 67 authorizations, while ServiceNow’s competing certified offering had 101. Microsoft Dynamics, Oracle, Salesforce and ServiceNow all appear as certified choices at the same agency. Certification is therefore regulatory eligibility that rivals can obtain, not an exclusive moat. [Salesforce FedRAMP entry, Authorizations and Certification Profile](https://www.fedramp.gov/marketplace/products/FR2003061248/); [ServiceNow FedRAMP entry, same sections](https://www.fedramp.gov/marketplace/products/F1305072116/); [FedRAMP Bureau of the Fiscal Service authorization list](https://www.fedramp.gov/marketplace/agencies/22-027-03/).

The earlier ServiceNow count of 100 is corrected to 101. This has no valuation effect.

## Recomputed changed schedule

Only W3’s operating schedule changed in refute; W1, W2 and W4 retained their operating schedules and changed only through the share denominator.

Period 1 reproduces as:

```text
Remaining FY2027 revenue = 46,250 − 22,478 − 11,460 = 12,312

W3 period-1 revenue
= 12,312 × 78/92 + [46,250 × (1 + 8%)] × 287/365
= 49,714.2 D
```

### W3 — Acquisition Treadmill

USD millions. Working-capital investment is zero throughout.

| P | End date | Revenue | Growth | Operating margin | Net income | D&A | Capex | Other reinvestment | Net borrowing | Owner cash | PV | Closing IC | Closing debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 49,714.2 | 8.00% | 18.0% | 5,398.2 | 5,220.0 | 745.7 | 6,405.7 | 1,245.2 | 4,712.0 | 4,300.8 | 67,970.4 | 40,533.2 |
| 2 | 2028-11-14 | 51,201.8 | 2.99% | 18.0% | 5,438.1 | 5,376.2 | 768.0 | 3,840.1 | (495.2) | 5,711.0 | 4,757.8 | 67,202.4 | 40,038.1 |
| 3 | 2029-11-14 | 52,733.9 | 2.99% | 18.5% | 5,839.8 | 5,273.4 | 791.0 | 3,955.0 | (340.0) | 6,027.2 | 4,583.1 | 66,675.1 | 39,698.1 |
| 4 | 2030-11-14 | 54,356.0 | 3.08% | 19.0% | 6,260.7 | 5,163.8 | 815.3 | 4,348.5 | 0.0 | 6,260.7 | 4,345.3 | 66,675.1 | 39,698.1 |
| 5 | 2031-11-14 | 56,028.0 | 3.08% | 19.5% | 6,687.7 | 5,042.5 | 840.4 | 4,482.2 | 180.6 | 6,588.1 | 4,173.5 | 66,955.2 | 39,878.7 |
| 6 | 2032-11-14 | 57,514.9 | 2.65% | 20.0% | 7,121.9 | 4,888.8 | 862.7 | 4,888.8 | 556.2 | 6,815.4 | 3,940.7 | 67,817.9 | 40,434.9 |
| 7 | 2033-11-14 | 58,750.5 | 2.15% | 20.0% | 7,287.5 | 4,700.0 | 881.3 | 4,993.8 | 757.5 | 6,870.1 | 3,625.7 | 68,992.9 | 41,192.4 |
| 8 | 2034-11-14 | 60,061.3 | 2.23% | 20.0% | 7,456.2 | 4,504.6 | 900.9 | 5,405.5 | 1,161.7 | 6,816.0 | 3,283.3 | 70,794.8 | 42,354.1 |
| 9 | 2035-11-14 | 61,117.4 | 1.76% | 20.0% | 7,568.9 | 4,278.2 | 916.8 | 5,622.8 | 1,457.9 | 6,765.5 | 2,974.6 | 73,056.1 | 43,812.0 |
| 10 | 2036-11-14 | 61,912.8 | 1.30% | 20.0% | 7,629.3 | 3,714.8 | 928.7 | 5,881.7 | 1,995.8 | 6,529.4 | 2,620.3 | 76,151.8 | 45,807.8 |

Continuing year ending November 14, 2037:

| Line | Amount |
|---|---:|
| Revenue | $63,770.2 |
| Operating income | 12,754.0 |
| Interest | 2,519.4 |
| Net income | 7,829.5 |
| D&A | 3,826.2 |
| Capex | 956.6 |
| Other reinvestment | 14,435.9 |
| Net investment | 11,566.2 |
| Net borrowing | 7,456.9 |
| Owner cash | 3,720.1 |
| Terminal RONIC | 2.45697% |
| Terminal value | 56,708.9 |
| PV of terminal value | 22,757.8 |

```text
PV of periods 1–10       $38,605.1994
PV of terminal value      22,757.8344
Excess assets              11,627.0000
Equity value               72,990.0338
Diluted shares                791.690203
W3 value per share             $92.195197
Rounded table value             $92.20
```

## All-outcome arithmetic check

| Outcome | PV periods 1–10 | PV terminal | Excess assets | Equity value | Exact per-share value | Earlier value |
|---|---:|---:|---:|---:|---:|---:|
| W1 Agentic Platform | $88,562.0074 | $159,335.1185 | $11,627.0 | $259,524.1260 | $327.810203 | $327.81 |
| W2 Installed Harvest | 57,394.1415 | 76,409.9589 | 11,627.0 | 145,431.1004 | 183.696981 | 183.70 |
| W3 Acquisition Treadmill | 38,605.1994 | 22,757.8344 | 11,627.0 | 72,990.0338 | 92.195197 | 92.20 |
| W4 Workflow Displacement | 9,929.6950 | 107.8914 | 11,627.0 | 21,664.5864 | 27.364980 | 27.36 |

All operating-cash identities reproduced. Invested-capital and debt roll-forward residuals were below $0.000001 million.

```text
Probability total                    1.000000000
Weighted value from unrounded DCFs  $191.800634076
Weighted value from table values    $191.802500000
Both rounded results                $191.80
```

The prior change log contains every changed outcome: R1 and R2 show W3 before and after; R3 shows W1–W4 before and after; R7 and R8 record qualitative changes with no value change. Compare adopted no discrepancy.

The final JSON was parsed successfully, contains four objects, has exactly `name`, `probability` and `fair_value`, and matches the table. Calculations are reproducible in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/CRM/CRM-20261115T041729Z-53f4/workings/06-review-recompute.ps1).

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Agentic Platform | 27% | $327.81 |
| W2 | Installed Harvest | 45% | $183.70 |
| W3 | Acquisition Treadmill | 20% | $92.20 |
| W4 | Workflow Displacement | 8% | $27.36 |

**Weighted fair value: $191.80 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Outside discrepancy | R8 stated that ServiceNow Government Community Cloud had 100 authorizations. The reopened FedRAMP record, last updated November 13, shows 101. Corrected here; Salesforce remains at 67 and the non-moat conclusion is unchanged. | Confirmed | Yes | W1–W4 and weighted **$0.00** |
| V2 | Assumption | R3 added 2.052840 million acquisition-related RSUs and restricted shares gross to the current diluted denominator. The award quantities are confirmed, but Salesforce’s 10-Q says awards enter diluted shares through the treasury-stock method; the filings do not provide the unrecognized compensation and weighted timing needed to calculate incremental dilution. The Review rules require leaving this larger applied-assumption problem unchanged. | Confirmed as a methodology limitation; exact dilution unresolved | No | Full reversal bound: W1 **+$0.85**, W2 **+$0.48**, W3 **+$0.24**, W4 **+$0.07**, weighted **+$0.50**. Exact effect cannot be computed. |

```json
[
  {"name":"Agentic Platform","probability":0.27,"fair_value":327.81},
  {"name":"Installed Harvest","probability":0.45,"fair_value":183.70},
  {"name":"Acquisition Treadmill","probability":0.20,"fair_value":92.20},
  {"name":"Workflow Displacement","probability":0.08,"fair_value":27.36}
]
```