# Salesforce, Inc. (CRM) — Refute

The corrected probability-weighted value is **$191.80 per share**, down from **$204.37**. Probabilities and outcome definitions remain unchanged.

Three corrections drive the $12.57 reduction:

- W3’s acquisition growth was funded at implied purchase multiples of only about 1.1–2.1× revenue, versus 6.23× for the signed Braze transaction.
- W3’s terminal 9% return on acquisition capital was unsupported by its own acquisition mechanism; the current observable transaction supports 2.46% at the modeled terminal margin.
- The diluted-share estimate omitted 2.053 million post-cover-date restricted shares and RSUs disclosed in acquisition-related filings.

`F` denotes a sourced fact, `D` a derived figure, and `J` a judgment. Sources were retrieved November 14, 2026, between 22:55 and 23:17 CST.

## Findings

### 1. W3 acquired growth was not funded at evidenced purchase prices

The model assigned W3 4–6 percentage points of annual acquired growth while spending only 7.5–9.5% of revenue on all “other” reinvestment, including approximately 1.5% for capitalized commissions.

For example:

| Period | Acquired revenue increment | Maximum acquisition spend after commissions | Implied purchase multiple |
|---|---:|---:|---:|
| 2 | `6% × $49,714.2 = $2,982.9` | `(7.5% − 1.5%) × $53,691.3 = $3,221.5` | **1.08×** |
| 10 | `4% × $83,012.7 = $3,320.5` | `(9.5% − 1.5%) × $86,333.2 = $6,906.7` | **2.08×** |

These are favorable upper bounds because they treat every noncommission dollar as acquisition consideration, leaving nothing for replacement intangibles or other identified investment.

Braze’s disclosed enterprise value is $5.660 billion, while its latest quarterly revenue was $227.230 million. The current observable acquisition multiple is therefore:

`$5,660 / ($227.230 × 4) = 6.2271707× revenue.`

Salesforce’s announcement calls the $5.66 billion figure enterprise value; Braze reported $413.9 million of cash and securities. Using enterprise value as net operating reinvestment avoids separately counting acquired cash. [Salesforce/Braze transaction announcement, “Transaction Details”](https://www.sec.gov/Archives/edgar/data/1676238/000095010326015851/dp255272_ex9902.htm); [Braze Q2 FY2027 Form 10-Q, revenue table pp. 6 and 17 and liquidity p. 40](https://www.sec.gov/Archives/edgar/data/1676238/000167623826000040/brze-20260731.htm).

The corrected W3 formula for periods 2–10 is:

```text
Revenue_t
= Revenue_(t−1) × (1 + organic growth)
  / [1 − (other-reinvestment % − 1.5% commissions) / 6.2271707]
```

This still assumes acquisitions contribute a full year of revenue immediately, making the correction favorable rather than punitive.

W3 falls from $152.80 to $115.58 before correcting terminal returns: **−$37.22 per W3 share and −$7.44 weighted**.

### 2. W3 terminal return contradicted its acquisition mechanism

W3 reaches zero organic growth in period 10; its continuing 3% growth is therefore acquisition-driven. The model nevertheless assigned a 9% terminal return on new capital without acquisition evidence or a supporting moat. Research itself correctly classified acquisitions and acquisition access as not moats.

At the modeled 20% GAAP operating margin and 23.5% tax rate, the current transaction evidence implies:

```text
Terminal acquisition RONIC
= 20% × (1 − 23.5%) / 6.2271707
= 2.4569746%
```

The corresponding terminal reinvestment rate is:

`3% / 2.4569746% = 122.1014% of opening NOPAT.`

This is below the 9.56% equity hurdle and correctly represents value-destructive purchased growth. Replacing 9% with 2.45697% reduces W3 from $115.58 to $92.43 before the share correction: **−$23.15 per W3 share and −$4.63 weighted**.

### 3. The diluted-share estimate omitted acquisition awards

The model began with an exact estimated post-ASR count of:

```text
823 cover shares
− [(25,000 / 182 expected total ASR shares) − 103 initially delivered]
+ 1 latest-quarter dilution
= 789.637363 million
```

It used the rounded 789.64 million.

After the August 20 cover date, Salesforce disclosed:

| Award | Shares |
|---|---:|
| Contentful RSUs | 156,322 |
| Fin assumed RSUs | 1,325,957 |
| Listen Labs/Merlin RSUs and restricted shares | 292,493 |
| m3ter/Fin inducement RSUs | 278,068 |
| **Added restricted/RSU shares** | **2,052,840** |

Sources: [Contentful S-8, explanatory note and fee table](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000195/forms-8xcontentfulequitypl.htm); [Fin S-8, explanatory note](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000204/forms-8xfinequityplan.htm); [Listen Labs/Merlin S-8, explanatory note](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000233/forms-8xlistenlabsequitypl.htm); [Salesforce October 23 inducement-award announcement](https://investor.salesforce.com/news/news-details/2026/Salesforce-Grants-Equity-Awards-to-m3ter-and-Fin-Under-Its-Inducement-Equity-Incentive-Plan/default.aspx).

Corrected diluted count:

`789.637363 + 2.052840 = 791.690203 million shares D/J.`

A further 760,721 registered acquisition options remain excluded because the filings do not provide enough information to reproduce treasury-stock dilution without using a market quote. Full inclusion is a **−$0.18 weighted upper bound**.

### 4. Previously omitted acquisition announcements remain unquantifiable

The earlier work omitted several announcements available before the valuation date:

- Listen Labs and Loops closed November 2.
- Rune was expected to close in FY2027 Q4.
- Cresta was expected to close in FY2028 Q1.

The announcements do not disclose consideration, acquired cash, revenue or margin. Therefore:

- Listen Labs and Loops may reduce the stated $11.627 billion excess assets by an unknown amount.
- Rune and Cresta may require additional period-1 reinvestment.
- Their existence supports W3’s acquisition mechanism, but their undisclosed economics do not support changing W3’s probability or assigning acquired growth.

Sources: [Listen Labs announcement](https://www.salesforce.com/news/stories/salesforce-signs-definitive-agreement-to-acquire-listen-labs/), [Loops announcement](https://www.salesforce.com/news/stories/salesforce-signs-definitive-agreement-to-acquire-loops/), [Rune announcement](https://www.salesforce.com/news/stories/salesforce-signs-definitive-agreement-to-acquire-rune-technologies/), and [Cresta announcement](https://www.salesforce.com/news/stories/salesforce-signs-definitive-agreement-to-acquire-cresta/).

Trade reporting suggested potentially material private-company valuations, but Salesforce did not confirm those amounts. They therefore do not enter the valuation.

### 5. Favorable Coworker evidence does not establish incremental revenue

Salesforce’s November 4 announcement reported 185,000 Agentforce Coworker users, 21× usage growth over three months and a new $50-per-user monthly SKU. This is favorable evidence for W1.

It is not evidence that all 185,000 users pay $50: Salesforce’s own support documentation says Coworker was automatically enabled at no additional cost for customers holding certain unmetered AI seats. Paid-user mix, retention, incremental ARR and inference margin remain undisclosed. [Salesforce Coworker announcement](https://www.salesforce.com/news/stories/agentforce-coworker-surpasses-185k-users/); [Salesforce Help, “Automatic Enablement,” especially “Does it cost extra?”](https://help.salesforce.com/s/articleView?id=005388192&language=en_US&type=1).

The evidence conditions W1 but does not justify changing its probability or revenue path.

### 6. Competitive-advantage corrections

Two earlier classifications require correction.

| Item | Earlier classification | Correction | Valuation effect |
|---|---|---|---:|
| Customer switching costs and AppExchange complement network | Structural | **Outcome-dependent.** They remain operative beyond period 10 only in W1 and W2; W4 explicitly assumes their erosion. | $0.00; schedules already made returns outcome-dependent |
| Government Cloud Plus FedRAMP certification | Regulatory-standing moat | **Not a moat—regulatory eligibility/support rivals can obtain.** Microsoft Dynamics, Oracle and ServiceNow have competing certified offerings. | $0.00; no terminal return relied on it |

An earlier factual figure was also wrong: Government Cloud Plus had **67**, not 66, authorizations as of November 13. Its certification remains current, but ServiceNow’s comparable Government Community Cloud had 100 authorizations. [Salesforce FedRAMP Marketplace entry](https://www.fedramp.gov/marketplace/products/FR2003061248/); [ServiceNow Government Community Cloud](https://www.fedramp.gov/marketplace/products/F1305072116/); [FedRAMP agency list showing Salesforce, Dynamics, Oracle and ServiceNow](https://www.fedramp.gov/marketplace/agencies/22-032/).

ServiceNow’s migration product is evidence of an erosion channel, not proof that switching costs have disappeared. Its own announcement says the offering was only in controlled availability and describes future capabilities. Accordingly, the switching-cost bucket remains valid today but becomes outcome-dependent in durability. [ServiceNow Autonomous CRM Engine announcement, “Availability”](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-Autonomous-CRM-Engine-enables-fast-CRM-deployments-that-free-enterprises-from-legacy-platforms/default.aspx).

Practitioner discussion similarly identified data migration and integrations as the continuing bottleneck, while trade commentary questioned whether Coworker usage demonstrates paid adoption. These were treated only as leads and checked against the primary evidence above.

### 7. Outcome structure and probabilities hold

No evidence-supported overlap or omitted default outcome was found:

- W1 is platform-led profitable expansion.
- W2 is installed-base harvesting without a major new growth engine.
- W3 is reported growth sustained chiefly through purchased revenue.
- W4 is workflow substitution and operating impairment.

W3 and W4 remain distinct: W3 retains positive reported growth through acquisitions; W4 assumes organic contraction and ineffective acquisition support. Default or restructuring lacks primary support given covenant compliance, the undrawn $5 billion revolver and positive operating cash flow. Cross-cutting macro, regulatory and cyber risks remain conditions within the outcomes.

The probabilities remain **27% / 45% / 20% / 8%**, summing to exactly 1.00.

## Corrections and independent recomputation

### Rate

The latest pre-valuation Treasury row reports a 5.15% nominal 10-year par yield on November 13, 2026. Damodaran reports a 4.41% November 1 trailing-12-month adjusted-payout ERP.

```text
r = 0.0515 + 0.0441 = 0.0956
```

The original **9.56%** rate is correct. [U.S. Treasury, November 13 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran Online, November 1 implied ERP line](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

### TTM baseline

The filed bridge reproduced exactly. USD millions:

| Line | FY2026 | Six months July 2026 | Six months July 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 41,525 | 22,478 | 20,065 | **43,938** |
| Net income | 7,457 | 5,633 | 3,428 | **9,662** |
| D&A | 3,631 | 1,951 | 1,660 | **3,922** |
| Capex | 594 | 316 | 314 | **596** |
| Working-capital investment | (2,030) | (1,678) | (146) | **(3,562)** |
| SBC expense | 3,509 | 1,763 | 1,607 | **3,665** |
| Restructuring | 586 | 174 | 40 | **720** |
| Strategic-investment gain | 1,017 | 3,171 | (57) | **4,245** |
| Net commission reinvestment | 614 | (116) | (318) | **816** |
| Business-combination cash reinvestment | 9,268 | 1,504 | 54 | **10,718** |
| Net borrowing | 5,416 | 24,536 | (278) | **30,230** |

Sources: [Salesforce FY2026 Form 10-K, statements of operations and cash flows pp. 57–61](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm); [Salesforce Q2 FY2027 Form 10-Q, statements pp. 3–7 and cash-flow discussion p. 40](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm).

Raw policy bridge:

```text
9,662 NI
+ 3,922 D&A
− 596 capex
− (−3,562) WC investment
− 11,534 other reinvestment
+ 30,230 net borrowing
= 35,246 owner cash
```

Normalized net income and owner cash also reproduce:

```text
Normalized NI
= 9,662 − 4,245 × (1 − 23.5%)
= 6,414.575

Normalized owner cash excluding acquisitions, borrowing and unusual WC
= 6,414.575 + 3,922 − 596 − 816
= 8,924.575, or 20.31% of revenue
```

SBC remains expensed and is not added back.

### Period-1 tests

The original period-1 calculations reproduce:

| Outcome | Revenue | GAAP margin | Capex/revenue | D&A/revenue | Tax |
|---|---:|---:|---:|---:|---:|
| W1 | 51,350.7 | 22.0% | 1.5% | 9.5% | 22.3% |
| W2 | 49,168.7 | 21.0% | 1.5% | 9.5% | 22.3% |
| W3 | 49,714.2 | 18.0% | 1.5% | 10.5% | 23.5% |
| W4 | 46,259.4 | 14.0% | 1.4% | 9.5% | 22.3% |
| FY2027 guidance midpoint | 46,250.0 | 20.1% | approximately 1.5% | Not given | 22.3% |
| Latest-quarter annualized run rate | 45,380.0 | 21.38% | 1.51% | 8.51% | 21.25% |

The guidance comparison is not period-matched because 287 of the 365 forecast days fall in FY2028. The deviations and the original explanations therefore remain acceptable. Salesforce’s guidance is $46.1–$46.4 billion revenue, 20.1% GAAP operating margin and capex of approximately 1.5% of revenue. [Salesforce Q2 results, FY2027 guidance table](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm).

Braze’s close remains a timing uncertainty: “FY2028” permits closing after November 14, 2027. Moving the purchase outflow later raises present value, while delaying its revenue lowers it; no close date or post-close contribution permits a reliable net adjustment.

### Original arithmetic check

Before assumption corrections, independent decimal recomputation matched every modeled value and balance-sheet roll-forward:

| Outcome | Original modeled value | Independent unchanged-assumption value | Pre-fade sensitivity | IC/debt residual |
|---|---:|---:|---:|---:|
| W1 | 328.66 | 328.66 | 713.85 at 7.5% growth | 0.00 / 0.00 |
| W2 | 184.17 | 184.17 | 210.49 at 4.5% growth | 0.00 / 0.00 |
| W3 | 152.80 | 152.80 | 212.20 at 5.5% growth | 0.00 / 0.00 |
| W4 | 27.44 | 27.44 | 27.87 at −3.5% growth | 0.00 / 0.00 |

Probability-weighted value reproduced as $204.37. No arithmetic, discount-factor, owner-cash identity, terminal-value or balance-sheet error was found.

### Corrected W3 schedule

Period 1 is unchanged because already purchased Contentful, Fin and smaller businesses can contribute future revenue without new forecast-period consideration, but their stand-alone revenue is undisclosed. Periods 2–10 use the acquisition-price formula above.

USD millions; WC investment is zero throughout:

| P | Revenue | Growth | Op. margin | Net income | D&A | Capex | Other reinvestment | Net borrowing | Owner cash | PV | Closing IC | Closing debt |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 49,714.2 | 8.00% | 18.0% | 5,398.2 | 5,220.0 | 745.7 | 6,405.7 | 1,245.2 | 4,712.0 | 4,300.8 | 67,970.4 | 40,533.2 |
| 2 | 51,201.8 | 2.99% | 18.0% | 5,438.1 | 5,376.2 | 768.0 | 3,840.1 | (495.2) | 5,711.0 | 4,757.8 | 67,202.4 | 40,038.1 |
| 3 | 52,733.9 | 2.99% | 18.5% | 5,839.8 | 5,273.4 | 791.0 | 3,955.0 | (340.0) | 6,027.2 | 4,583.1 | 66,675.1 | 39,698.1 |
| 4 | 54,356.0 | 3.08% | 19.0% | 6,260.7 | 5,163.8 | 815.3 | 4,348.5 | 0.0 | 6,260.7 | 4,345.3 | 66,675.1 | 39,698.1 |
| 5 | 56,028.0 | 3.08% | 19.5% | 6,687.7 | 5,042.5 | 840.4 | 4,482.2 | 180.6 | 6,588.1 | 4,173.5 | 66,955.2 | 39,878.7 |
| 6 | 57,514.9 | 2.65% | 20.0% | 7,121.9 | 4,888.8 | 862.7 | 4,888.8 | 556.2 | 6,815.4 | 3,940.7 | 67,817.9 | 40,434.9 |
| 7 | 58,750.5 | 2.15% | 20.0% | 7,287.5 | 4,700.0 | 881.3 | 4,993.8 | 757.5 | 6,870.1 | 3,625.7 | 68,992.9 | 41,192.4 |
| 8 | 60,061.3 | 2.23% | 20.0% | 7,456.2 | 4,504.6 | 900.9 | 5,405.5 | 1,161.7 | 6,816.0 | 3,283.3 | 70,794.8 | 42,354.1 |
| 9 | 61,117.4 | 1.76% | 20.0% | 7,568.9 | 4,278.2 | 916.8 | 5,622.8 | 1,457.9 | 6,765.5 | 2,974.6 | 73,056.1 | 43,812.0 |
| 10 | 61,912.8 | 1.30% | 20.0% | 7,629.3 | 3,714.8 | 928.7 | 5,881.7 | 1,995.8 | 6,529.4 | 2,620.3 | 76,151.8 | 45,807.8 |

Corrected W3 continuing year:

| Line | Amount |
|---|---:|
| Revenue | 63,770.2 |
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
PV periods 1–10          38,605.2
PV terminal value        22,757.8
Excess assets             11,627.0
Equity value              72,990.0
÷ corrected shares      791.690203
Corrected W3/share           92.20
```

The other outcomes’ operating schedules remain unchanged; only their per-share denominators change.

## Primary evidence register

| Publisher and source | Precise locator and use | Retrieved |
|---|---|---|
| [Salesforce FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm) | Financial statements pp. 57–61; debt note; FY2026 revenue, income, D&A, capex, SBC and balance sheet | 2026-11-14, 22:55–23:17 CST |
| [Salesforce Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm) | Cover; financial statements pp. 3–7; debt Note 8 pp. 23–25; MD&A cash-flow discussion pp. 40–41 | Same |
| [Salesforce Q2 results](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm) | FY2027 guidance table, lines for revenue, margin, capex and ASR settlement | Same |
| [U.S. Treasury daily par rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | November 13, 2026 row; 10-year column | Same |
| [Damodaran Online](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | November 1, 2026 trailing-12-month adjusted-payout ERP | Same |
| [Salesforce/Braze announcement](https://www.sec.gov/Archives/edgar/data/1676238/000095010326015851/dp255272_ex9902.htm) | “Transaction Details”: $5.66bn enterprise value, $47.50 cash consideration, FY2028 close | Same |
| [Braze Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1676238/000167623826000040/brze-20260731.htm) | Revenue table pp. 6 and 17; liquidity p. 40 | Same |
| Salesforce acquisition S-8s and inducement announcement linked above | Explanatory notes specifying award types and share counts | Same |
| Salesforce Listen Labs, Loops, Rune and Cresta announcements linked above | Closing status, strategic purpose and expected closing periods; consideration omitted | Same |
| [Salesforce Coworker announcement](https://www.salesforce.com/news/stories/agentforce-coworker-surpasses-185k-users/) and [Help article](https://help.salesforce.com/s/articleView?id=005388192&language=en_US&type=1) | Users, usage growth, $50 SKU, automatic no-additional-cost eligibility | Same |
| [ServiceNow Autonomous CRM Engine announcement](https://newsroom.servicenow.com/press-releases/details/2026/ServiceNow-Autonomous-CRM-Engine-enables-fast-CRM-deployments-that-free-enterprises-from-legacy-platforms/default.aspx) | Product claims and controlled-availability status | Same |
| FedRAMP entries linked above | Certification status, class and authorization counts for Salesforce and rivals | Same |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Assumption | W3 periods 2–10 implied purchases at approximately 1.1–2.1× revenue, versus the signed Braze transaction at 6.227×. Recommendation: derive acquired revenue from available acquisition spending at the observable multiple, favorably assuming immediate full-year contribution. | Partly confirmed; future deal prices remain unknown, but the original assumption lacked primary support and contradicted the only disclosed current transaction | Yes | W3 **−$37.22 estimate**; W1/W2/W4 $0; weighted **−$7.44** |
| R2 | Assumption | W3’s 9% terminal RONIC was inconsistent with a terminal path whose growth is entirely acquired. At a 20% margin, 23.5% tax and 6.227× purchase multiple, current evidence supports 2.45697%. | Partly confirmed; future synergies remain uncertain, but no primary evidence supported 9% | Yes | W3 **−$23.15 estimate**; others $0; weighted **−$4.63** |
| R3 | Outside discrepancy | Post-cover-date filings disclosed 2.052840m restricted/RSU shares omitted from the denominator. Recommendation: increase diluted shares from exact pre-award estimate 789.637363m to 791.690203m. | Confirmed | Yes | W1 **−$0.85**; W2 **−$0.48**; W3 **−$0.24**; W4 **−$0.07**; weighted **−$0.50 estimate** |
| R4 | Outside discrepancy | Acquisition filings also registered 760,721 options. Treasury-stock dilution cannot be reproduced without the applicable average share price and exercise data. | Unresolved | No | Full-share upper bound: W1 −$0.31; W2 −$0.18; W3 −$0.09; W4 −$0.03; weighted **−$0.18 bound** |
| R5 | Assumption | W1 terminal RONIC of 20% exceeds the 12.13% rough historical goodwill-inclusive ROIC. Named switching-cost and ecosystem moats can support excess returns in W1, but no primary evidence fixes the return at 20%. Recommendation: retain but flag. | Unresolved | No | At 12.13% terminal RONIC: W1 **−$10.39 estimate**; weighted **−$2.81** |
| R6 | Assumption | W2 terminal RONIC of 15% similarly exceeds the rough historical 12.13%. Installed-base evidence supports some excess return, but not a precise 15%. | Unresolved | No | At 12.13% terminal RONIC: W2 **−$2.30 estimate**; weighted **−$1.03** |
| R7 | Assumption | Switching costs and AppExchange network effects were labeled structural across the company even though W4 assumes their erosion. Recommendation: classify durability as outcome-dependent—continuing in W1/W2 and eroding in W4. | Confirmed | Yes, qualitative | **$0.00** all outcomes and weighted; schedules were already outcome-conditional |
| R8 | Assumption | Government Cloud Plus certification was called a moat although Dynamics, Oracle and ServiceNow possess competing FedRAMP standing. The earlier 66-authorization figure was also wrong; current count was 67. Recommendation: move to “not moat—support rivals can obtain/regulatory eligibility.” | Confirmed | Yes, qualitative | **$0.00** all outcomes and weighted; no terminal return depended on it |
| R9 | Outside discrepancy | Listen Labs and Loops closed before valuation; Rune and Cresta were signed. The earlier stages omitted them, but consideration and stand-alone economics are undisclosed. Recommendation: deduct completed-deal spending and model pending consideration when filings provide it. | Confirmed omission; amount unresolved | No | Likely negative for excess assets/reinvestment, but **cannot be computed from primary disclosures** |
| R10 | Outside discrepancy | Salesforce reported 185,000 Coworker users and 21× usage growth, but its Help documentation confirms some users receive Coworker without incremental cost. Recommendation: treat as a W1 condition until paid users, retention, ARR and margin are disclosed. | Partly confirmed | No | **Cannot be computed**; paid mix and incremental revenue are absent |
| R11 | Assumption | Braze is expected to close sometime in FY2028, while the model assumes closing by November 14, 2027. Recommendation: retain as timing uncertainty until a definitive close date is filed. | Unresolved | No | **Cannot be computed**: later cash payment is positive to PV, while delayed revenue contribution is negative |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| W1 Agentic Platform | $328.66 | **$327.81** |
| W2 Installed Harvest | $184.17 | **$183.70** |
| W3 Acquisition Treadmill | $152.80 | **$92.20** |
| W4 Workflow Displacement | $27.44 | **$27.36** |
| **Probability-weighted** | **$204.37** | **$191.80** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Agentic Platform | 27% | **$327.81** |
| W2 | Installed Harvest | 45% | **$183.70** |
| W3 | Acquisition Treadmill | 20% | **$92.20** |
| W4 | Workflow Displacement | 8% | **$27.36** |
| **Weighted** | **Scenario value** | **100%** | **$191.80** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | W3 | 20% → 20% | $152.80 → $115.58 |
| R1 | Weighted | 100% → 100% | $204.37 → $196.93 |
| R2 | W3 | 20% → 20% | $115.58 → $92.43 |
| R2 | Weighted | 100% → 100% | $196.93 → $192.30 |
| R3 | W1 | 27% → 27% | $328.66 → $327.81 |
| R3 | W2 | 45% → 45% | $184.17 → $183.70 |
| R3 | W3 | 20% → 20% | $92.43 → $92.20 |
| R3 | W4 | 8% → 8% | $27.44 → $27.36 |
| R3 | Weighted | 100% → 100% | $192.30 → $191.80 |
| R7 | W1–W4 | Unchanged | No value change; moat durability reclassified |
| R8 | W1–W4 | Unchanged | No value change; FedRAMP item removed from moats |